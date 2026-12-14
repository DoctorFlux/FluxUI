--[[
    Restock/Core/Tiers/FluxRestockTiers_Bank.lua
]]

local Tiers = FluxRestockTiers
local P = Tiers._Private

local bankKindStacksIndex = {
    gen = nil,
    references = {},
    byKind = {},
    strongest = {},
    pending = {},
}
local function StockpileRestockSupply(bank, itemID)
    local policy = _G.Flux and _G.Flux.RestockPolicy
    if policy and policy.GetStockpileBankSupply then return policy.GetStockpileBankSupply(bank, itemID) end
end

local awaitingItemData = {}
local refreshQueued = false

local function ItemDataPending(itemID, classifier, ic)
    return (classifier and classifier.IsPending and classifier.IsPending(itemID))
        or (ic and ic.IsLoaded and not ic.IsLoaded(itemID))
end

local function AwaitItemData(itemID, cls, classifier, ic)
    if classifier and classifier.IsRejected and classifier.IsRejected(itemID) then
        return false
    end
    local pending = ItemDataPending(itemID, classifier, ic)
    if pending or not cls or cls.restoreKnown == false then
        awaitingItemData[itemID] = true
    end
    return pending
end

local function SortBankStacks(out)
    table.sort(out, function(a, b)
        if a.count == b.count then
            if a.itemID == b.itemID then
                return (a.slot or 0) < (b.slot or 0)
            end
            return (a.itemID or 0) < (b.itemID or 0)
        end
        return a.count < b.count
    end)
end

function P.TrackBankRestockItemData(itemID, cls)
    AwaitItemData(itemID, cls, P.ClassifyMod(), P.IC())
end

--- One bank/warband slot walk builds kind→stacks for the current bank generation.
local function EnsureBankKindStacksIndex(requestedKind, reference)
    local inv = P.Inv()
    local bank = inv and inv.Bank
    if not bank or not bank.IsOpen or not bank.IsOpen() or not bank.IsLive or not bank.IsLive() then
        return nil
    end
    reference = reference or P.GetTierRestockThreshold(requestedKind)
    local bankGen = bank.GetGeneration and bank.GetGeneration() or 0
    local classifier, ic = P.ClassifyMod(), P.IC()
    if bankKindStacksIndex.gen == bankGen and bankKindStacksIndex.references[requestedKind] == reference then
        local resolved = false
        for itemID in pairs(bankKindStacksIndex.pending) do
            if not ItemDataPending(itemID, classifier, ic) then
                resolved = true
                break
            end
        end
        if not resolved then
            return bankKindStacksIndex.byKind, bankKindStacksIndex.strongest
        end
    end

    local byKind, references, strongest = {}, {}, {}
    for _, kind in ipairs(P.KINDS) do
        byKind[kind] = {}
        references[kind] = kind == requestedKind and reference or P.GetTierRestockThreshold(kind)
        strongest[kind] = 0
    end

    local pending = {}
    local matchCache = {}
    local function kindsForItem(itemID, itemLink)
        local cached = matchCache[itemID]
        if cached ~= nil then
            return cached
        end
        if StockpileRestockSupply(bank, itemID) == 0 then
            matchCache[itemID] = false
            return false
        end
        local matches, classification = {}, nil
        for _, kind in ipairs(P.KINDS) do
            local ref = references[kind]
            local cls = P.ClassificationForTierCount(kind, itemID, itemLink)
            classification = cls or classification
            local tier = P.GetBankRestockItemTier(kind, itemID, cls, ref)
            if tier > 0 then
                matches[kind] = tier
            end
        end
        if AwaitItemData(itemID, classification, classifier, ic) then
            pending[itemID] = true
        end
        if not next(matches) then
            matches = false
        end
        matchCache[itemID] = matches
        return matches
    end

    local function considerStack(bag, slot, rec)
        local itemID = tonumber(rec and rec.itemID)
        if not itemID or (tonumber(rec.count) or 0) <= 0 then
            return
        end
        local matches = kindsForItem(itemID, rec.link)
        if not matches then
            return
        end
        local entry = {
            bag = bag,
            slot = slot,
            count = rec.count,
            locked = rec.locked,
            itemID = itemID,
            tierPriority = 0,
        }
        for kind, tier in pairs(matches) do
            local list = byKind[kind]
            if references[kind] <= 0 and tier > strongest[kind] then
                strongest[kind] = tier
                wipe(list)
            end
            if references[kind] > 0 or tier == strongest[kind] then
                list[#list + 1] = entry
            end
        end
    end

    if inv.Bank.ForEachOpenStack then
        inv.Bank.ForEachOpenStack({ bank = true, warband = true }, considerStack)
    elseif inv.Bank.FindStacks then
        -- Fallback: unique IDs then FindStacks (older FluxInv without ForEachOpenStack).
        local seen = {}
        local function considerMap(counts)
            if type(counts) ~= "table" then
                return
            end
            for itemID, n in pairs(counts) do
                itemID = tonumber(itemID)
                if itemID and (tonumber(n) or 0) > 0 and not seen[itemID] then
                    seen[itemID] = true
                    local matches = kindsForItem(itemID)
                    if matches then
                        local stacks = inv.Bank.FindStacks(itemID, { bank = true, warband = true })
                        for i = 1, #stacks do
                            local st = stacks[i]
                            considerStack(st.bag, st.slot, {
                                itemID = itemID,
                                count = st.count,
                                locked = st.locked,
                            })
                        end
                    end
                end
            end
        end
        considerMap(inv.Bank.GetCharacterCounts and inv.Bank.GetCharacterCounts() or {})
        considerMap(inv.Bank.GetWarbandCounts and inv.Bank.GetWarbandCounts() or {})
    end

    for _, kind in ipairs(P.KINDS) do
        SortBankStacks(byKind[kind])
    end
    -- Item data can complete without a bank change.
    bankKindStacksIndex.gen = bankGen
    bankKindStacksIndex.references = references
    bankKindStacksIndex.byKind = byKind
    bankKindStacksIndex.strongest = strongest
    bankKindStacksIndex.pending = pending
    return byKind, strongest
end

function Tiers.InvalidateBankKindStacksIndex()
    bankKindStacksIndex.gen = nil
    wipe(bankKindStacksIndex.byKind)
end

function P.RefreshBankRestockAvailability()
    local inv = P.Inv()
    local bank = inv and inv.Bank
    Tiers.InvalidateBankKindStacksIndex()
    Tiers.InvalidateTierQueryCache()
    local registry = _G.FluxRestockItemRegistry
    if registry and registry.InvalidateBankTargetsCache then
        registry.InvalidateBankTargetsCache()
    end
    local bankRestock = _G.FluxBankRestock
    if bank and bank.IsOpen and bank.IsOpen() and bankRestock and bankRestock.InvalidateCanRunCache then
        bankRestock.InvalidateCanRunCache()
    end
    if refreshQueued then
        return
    end
    refreshQueued = true
    P.After(0, function()
        refreshQueued = false
        if Tiers.NotifyTierCountsOnly then Tiers.NotifyTierCountsOnly() end
        if bank and bank.IsOpen and bank.IsOpen() and bankRestock and bankRestock.ScheduleIdleButtonRefresh then
            bankRestock.ScheduleIdleButtonRefresh()
        end
    end)
end

function Tiers.OnBankItemDataLoaded(itemID)
    if not awaitingItemData[itemID] then
        return
    end
    awaitingItemData[itemID] = nil
    P.RefreshBankRestockAvailability()
end

function Tiers.FindBankStacksForKind(kind)
    local byKind = EnsureBankKindStacksIndex(kind)
    if not byKind then
        return {}
    end
    return byKind[kind] or {}
end

function P.GetLiveBankRestockFallbackTier(kind)
    local _, strongest = EnsureBankKindStacksIndex(kind, 0)
    return strongest and strongest[kind] or 0
end

function Tiers.SumBankStacksForKind(kind)
    local total = 0
    for _, st in ipairs(Tiers.FindBankStacksForKind(kind)) do
        total = total + (tonumber(st.count) or 0)
    end
    return total
end

function Tiers.GetBankRestockEntries()
    local inv = P.Inv()
    local ic = P.IC()
    if not inv or not inv.Bank then
        return {}
    end

    local bankItemsByID = {}
    local function addBankItem(itemID, n)
        itemID = tonumber(itemID)
        n = tonumber(n) or 0
        if itemID and n > 0 then
            bankItemsByID[itemID] = (bankItemsByID[itemID] or 0) + n
        end
    end
    local char = inv.Bank.GetCharacterCounts and inv.Bank.GetCharacterCounts({ allowCached = true }) or {}
    for itemID, n in pairs(char) do
        addBankItem(itemID, n)
    end
    if inv.Bank.GetWarbandCounts then
        for itemID, n in pairs(inv.Bank.GetWarbandCounts({ allowCached = true }) or {}) do
            addBankItem(itemID, n)
        end
    end
    for itemID, count in pairs(bankItemsByID) do
        local permitted = StockpileRestockSupply(inv.Bank, itemID)
        if permitted then bankItemsByID[itemID] = permitted > 0 and math.min(permitted, count) or nil end
    end

    local out = {}
    local positiveCounts
    local classifier = P.ClassifyMod()
    for _, kind in ipairs(P.KINDS) do
        local target = Tiers.GetTarget(kind)
        if target > 0 and Tiers.IsTierEligible(kind) then
            local have
            if P.GetBankTierBagTotal then
                positiveCounts = positiveCounts or {}
                have = P.GetBankTierBagTotal(kind, positiveCounts)
            else
                have = Tiers.GetTierBagTotalForBankRestock(kind)
            end
            local needed = target - have
            if needed > 0 then
                local ref = P.GetTierRestockThreshold(kind)
                local pick, strictTotal, strongest = nil, 0, 0
                for itemID, bankCount in pairs(bankItemsByID) do
                    local cls = P.ClassificationForTierCount(kind, itemID)
                    AwaitItemData(itemID, cls, classifier, ic)
                    local tier = P.GetBankRestockItemTier(kind, itemID, cls, ref)
                    if ref <= 0 and tier > strongest then
                        pick, strictTotal, strongest = nil, 0, tier
                    end
                    if tier > 0 and (ref > 0 or tier == strongest) then
                        strictTotal = strictTotal + bankCount
                        if not pick or bankCount < pick.bankCount
                            or (bankCount == pick.bankCount and tier > pick.tier) then
                            pick = { itemID = itemID, bankCount = bankCount, tier = tier }
                        end
                    end
                end
                if pick then
                    out[#out + 1] = {
                        itemID = pick.itemID,
                        target = target,
                        mode = "stack",
                        maxStack = ic and ic.GetStackSize and ic.GetStackSize(pick.itemID) or 20,
                        restock = true,
                        tierKind = kind,
                        isTierBankEntry = true,
                        tierWithdraw = math.min(needed, strictTotal),
                        tierBankCount = strictTotal,
                    }
                end
            end
        end
    end
    return out
end

_G.FluxRestockTiers = Tiers
return Tiers
