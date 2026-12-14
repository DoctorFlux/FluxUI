--[[
    Restock/Junk/FluxSellJunk.lua

    Junk selling + repair at the merchant (Scrap sell-loop model).

    * Sells at most SELL_BATCH_SIZE unlocked junk stacks per pass via
      UseContainerItem. Continues on BAG_UPDATE_DELAYED and a self-driving
      timer so merchant "object is busy" stalls still drain remaining junk.
    * filters.safe=false sells everything in one pass instead.
    * filters.destroy deletes ONE unsellable junk item per pass (engine limit).
    * Repair: personal/guild priority, same rules as before.

    Attaches its public surface to the FluxVendorAuto facade table.
]]

FluxSellJunk = FluxSellJunk or {}
local SJ = FluxSellJunk
local FV = FluxVendorAuto

-- Chat amounts use the same coin art on clients without GetCoinTextureString.
function FV.FormatVendorMoney(copper)
    copper = math.floor(math.abs(tonumber(copper) or 0))
    local gold = math.floor(copper / 10000)
    local silver = math.floor(copper % 10000 / 100)
    local remainder = copper % 100
    local parts = {}
    if gold > 0 then
        parts[#parts + 1] = gold .. "|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t"
    end
    if silver > 0 or gold > 0 then
        parts[#parts + 1] = silver .. "|TInterface\\MoneyFrame\\UI-SilverIcon:0:0:2:0|t"
    end
    parts[#parts + 1] = remainder .. "|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t"
    return table.concat(parts, " ")
end

local SELL_BATCH_SIZE = 6
local CLICK_BURST_SIZE = 40
local CONTINUE_DELAY = 0.15
local BUSY_BACKOFF = 0.4
local PENDING_RETRY_DELAY = 2
local SALE_PROOF_TIMEOUT = 4

local sellState = {
    active = false,
    mode = nil,          -- "all" | "inferiorOnly"
    kindFilter = nil,    -- upgraded tier kinds to sell (inferiorOnly)
    saleTotal = 0,       -- copper accumulated this sell session
    passes = 0,
    stallPasses = 0,
    removedItemIDs = {},
    pendingSells = {},   -- [bag_slot] = { bag, slot, itemID, price, count }
    busyUntil = 0,
    continueGen = 0,
    moneyAtStart = nil,
    allowClickBurst = false,
}
local costSales, costSaleCheck

local function Session() return _G.FluxRestockSession end

local function Inv() return _G.FluxRestock and _G.FluxRestock.Inv end
local function IC() return _G.FluxItemClass end
local function FJ() return _G.FluxVendorJunk end
local function Settings() return FluxRestockSettings.Get() end

local function After(delay, fn)
    if _G.FluxAPICompat and _G.FluxAPICompat.After then
        _G.FluxAPICompat.After(delay, fn)
    elseif C_Timer and C_Timer.After then
        C_Timer.After(delay, fn)
    else
        fn()
    end
end

local function FilterActuallyRemoved(idSet)
    local inv = Inv()
    local out = {}
    if type(idSet) ~= "table" then
        return out
    end
    for itemID in pairs(idSet) do
        itemID = tonumber(itemID)
        if not itemID then
            -- skip
        elseif not inv or not inv.ItemExistsInInventory then
            out[itemID] = true
        elseif not inv.ItemExistsInInventory(itemID) then
            out[itemID] = true
        end
    end
    return out
end

local function IsMerchantOpen()
    local inv = Inv()
    return inv and inv.IsMerchantOpen() or (MerchantFrame and MerchantFrame:IsShown()) or false
end

local function SameItemID(a, b)
    a, b = tonumber(a), tonumber(b)
    return a ~= nil and a == b
end

local function ReadableCount(value, minimum, maximum)
    return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
        and value >= minimum and value <= maximum and value % 1 == 0
end

local function SaleKey(identity, count, copper)
    return identity .. "/" .. count .. "/" .. copper
end

local function BuybackCounts(ledger)
    if not (GetNumBuybackItems and GetBuybackItemInfo and GetBuybackItemLink) then return end
    local rows = GetNumBuybackItems()
    if not ReadableCount(rows, 0, 64) then return end
    local entries = {}
    for index = 1, rows do
        local _, _, copper, count = GetBuybackItemInfo(index)
        local identity = ledger.GetIdentity(GetBuybackItemLink(index))
        if not identity or not ReadableCount(count, 1, 10000)
            or not ReadableCount(copper, 0, 2147483647) then return end
        local key = SaleKey(identity, count, copper)
        entries[key] = (entries[key] or 0) + 1
    end
    return entries
end

local function CurrentMerchant()
    local guid = UnitGUID and UnitGUID("npc")
    if not (issecretvalue and issecretvalue(guid)) and type(guid) == "string" and guid ~= "" then return guid end
end

local function SaleReachedBuyback(sale, buyback, inv)
    for key, quantity in pairs(sale.expected) do
        if (buyback[key] or 0) - (sale.buyback[key] or 0) ~= quantity then return false end
    end
    for _, slot in pairs(sale.slots) do
        local live = inv.GetContainerItemInfo(slot.bag, slot.slot)
        if live and issecretvalue and issecretvalue(live.itemID) then return false end
        if live and SameItemID(live.itemID, sale.itemID) then
            local identity = sale.ledger.GetIdentity(live.hyperlink or live.link)
            if not identity or identity == sale.variant then return false end
        end
    end
    return true
end

local function CheckCostSales()
    local flux, inv = _G.Flux, Inv()
    local ledger, transport = flux and flux.AcquisitionCosts, flux and flux.Disenchant
    if not inv or not ledger or not transport or not IsMerchantOpen()
        or InCombatLockdown and InCombatLockdown() then
        costSales = nil
        return
    end
    local now, merchant, owner, buyback = GetTime(), CurrentMerchant(), ledger.GetCurrentOwner(), BuybackCounts(ledger)
    local ready = {}
    for variant, sale in pairs(costSales) do
        if sale.ledger ~= ledger or sale.merchant ~= merchant or sale.owner ~= owner or now > sale.deadline then
            costSales[variant] = nil
        elseif buyback and SaleReachedBuyback(sale, buyback, inv) then
            ready[#ready + 1] = sale
        end
    end
    local amounts = #ready > 0 and transport.GetMaterialBatchReceiptCounts(ready)
    if amounts then
        for _, sale in ipairs(ready) do
            local item = amounts[sale.itemID]
            if item and item.variants[sale.variant] == sale.before - sale.quantity then
                costSales[sale.variant] = nil
                ledger.RecordDisposition({id = sale.id, owner = owner, identity = sale.variant,
                    quantity = sale.quantity, at = sale.at, source = "vendor-sale", market = merchant, confirmed = true})
            end
        end
    end
    if not next(costSales) then costSales = nil end
end

local function ScheduleCostSaleCheck()
    if costSaleCheck or not costSales or not next(costSales) then return end
    local token = {}
    costSaleCheck = token
    C_Timer.After(CONTINUE_DELAY, function()
        if costSaleCheck ~= token then return end
        costSaleCheck = nil
        CheckCostSales()
        ScheduleCostSaleCheck()
    end)
end

local function ExpectCostSale(slotKey, pending, live)
    local flux = _G.Flux
    local ledger, transport = flux and flux.AcquisitionCosts, flux and flux.Disenchant
    if (InCombatLockdown and InCombatLockdown())
        or not (ledger and ledger.RecordDisposition and ledger.GetIdentity and ledger.GetStockSummary and ledger.NewTransactionID
        and ledger.GetCurrentOwner and transport and transport.GetMaterialBatchReceiptCounts
        and transport.GetMaterialReceiptCounts and C_Timer and C_Timer.After and GetServerTime
        and GetNumBuybackItems and GetBuybackItemInfo and GetBuybackItemLink
        and ReadableCount(pending.count, 1, 10000) and ReadableCount(pending.price, 1, 2147483647)) then return end
    local variant = ledger.GetIdentity(live.hyperlink or live.link)
    if not variant or tonumber(variant:match("^item:(%d+)")) ~= pending.itemID then return end
    local sale = costSales and costSales[variant]
    if sale and sale.slots[slotKey] then
        -- An unresolved command was retried against this coordinate.
        costSales[variant] = nil
        return
    end
    if not sale then
        local owner, merchant = ledger.GetCurrentOwner(), CurrentMerchant()
        if not owner or not merchant then return end
        local basis = ledger.GetStockSummary(variant, owner)
        if not basis or basis.known + basis.unknown <= 0 then return end
        local buyback = BuybackCounts(ledger)
        if not buyback then return end
        local _, before = transport.GetMaterialReceiptCounts(pending.itemID, variant)
        if not ReadableCount(before, pending.count, 2147483647) then return end
        local id = ledger.NewTransactionID()
        if not id then return end
        sale = {id = id, at = GetServerTime(), ledger = ledger, merchant = merchant, owner = owner,
            itemID = pending.itemID, variant = variant, before = before, quantity = 0, buyback = buyback,
            expected = {}, slots = {}, deadline = GetTime() + SALE_PROOF_TIMEOUT}
        costSales = costSales or {}
        costSales[variant] = sale
    end
    local key = SaleKey(variant, pending.count, pending.price * pending.count)
    sale.expected[key] = (sale.expected[key] or 0) + 1
    sale.quantity = sale.quantity + pending.count
    sale.slots[slotKey] = pending
    ScheduleCostSaleCheck()
end

local function SellContainerSlot(inv, bag, slot)
    -- The inventory facade chooses the supported modern/legacy API. Bag
    -- updates are asynchronous: unchanged slot data does not mean failure.
    -- Never submit a second sale or move the stack to the cursor here.
    inv.UseContainerItem(bag, slot)
end

-- ---------------------------------------------------------------------------
-- SELL LOOP
-- ---------------------------------------------------------------------------

local function CancelContinue()
    sellState.continueGen = sellState.continueGen + 1
end

local function ScheduleContinue(delay)
    if not sellState.active then
        return
    end
    sellState.continueGen = sellState.continueGen + 1
    local gen = sellState.continueGen
    After(delay or CONTINUE_DELAY, function()
        if gen ~= sellState.continueGen or not sellState.active then
            return
        end
        SJ.ContinueIfNeeded()
    end)
end

function SJ.RunBatch(mode)
    local inv = Inv()
    local ic = IC()
    local filters = Settings().junkFilters
    if not inv or not IsMerchantOpen() then
        return 0, 0, 0
    end
    if CursorHasItem and CursorHasItem() then return 0, 0, 1 end
    if GetTime() < (sellState.busyUntil or 0) then
        local remaining = 0
        if next(sellState.pendingSells) then
            remaining = remaining + 1
        end
        local fj = FJ()
        if fj and fj.HasJunkWorklistRemaining and fj.HasJunkWorklistRemaining(mode) then
            remaining = remaining + 1
        end
        return 0, 0, remaining
    end

    local batchLimit = SELL_BATCH_SIZE
    if filters.safe == false then
        batchLimit = math.huge
    elseif sellState.allowClickBurst then
        batchLimit = CLICK_BURST_SIZE
    end
    sellState.allowClickBurst = false
    local sold, destroyed, remaining = 0, 0, 0
    local fj = FJ()

    for key, pending in pairs(sellState.pendingSells) do
        local live = inv.GetContainerItemInfo(pending.bag, pending.slot)
        if not live or not SameItemID(live.itemID, pending.itemID) then
            sellState.removedItemIDs[pending.itemID] = true
            sellState.saleTotal = sellState.saleTotal + (pending.price or 0) * (pending.count or 1)
            sold = sold + 1
            sellState.pendingSells[key] = nil
            if fj and fj.RemoveJunkSlotFromWorklist then
                fj.RemoveJunkSlotFromWorklist(pending.bag, pending.slot, mode)
            end
        end
    end

    local prof = _G.FluxBagLagProf
    local iterFn = fj and fj.IterateJunkWorklist
    if not iterFn then
        return sold, destroyed, remaining
    end

    local attempted = 0
    for bag, slot, itemID in iterFn(mode) do
        if not sellState.active or not IsMerchantOpen() then break end
        if GetTime() < sellState.busyUntil then
            remaining = remaining + 1
            break
        end
        local live = inv.GetContainerItemInfo(bag, slot)
        if not live or not SameItemID(live.itemID, itemID) then
            if fj and fj.RemoveJunkSlotFromWorklist then
                fj.RemoveJunkSlotFromWorklist(bag, slot, mode)
            end
        elseif not live.locked then
            if (fj.IsSlotProtectedFromSell and fj.IsSlotProtectedFromSell(bag, slot))
                or (fj.IsJunk and not fj.IsJunk(itemID, live))
                or (mode == "inferiorOnly" and fj.IsUpgradeInferior and not fj.IsUpgradeInferior(itemID)) then
                fj.RemoveJunkSlotFromWorklist(bag, slot, mode)
            else
                local price = ic and ic.GetSellPrice(itemID) or 0
                local knownNoValue = live.noValue == true
                if live.noValue == nil and price == 0 and ic and ic.GetInfo then
                    local info = ic.GetInfo(itemID)
                    knownNoValue = info and info.sellPrice == 0 or false
                end
                -- A zero cached price can mean item data has not loaded.
                -- Sell using explicit slot metadata; never guess at a legacy
                -- client's missing vendor-value flag or delete an unknown item.
                if price > 0 or live.noValue == false then
                    local slotKey = bag .. "_" .. slot
                    if sellState.pendingSells[slotKey] then
                        remaining = remaining + 1
                    elseif attempted < batchLimit then
                        sellState.pendingSells[slotKey] = {
                            bag = bag,
                            slot = slot,
                            itemID = itemID,
                            price = price,
                            count = live.count or 1,
                            sentAt = GetTime(),
                        }
                        ExpectCostSale(slotKey, sellState.pendingSells[slotKey], live)
                        SellContainerSlot(inv, bag, slot)
                        attempted = attempted + 1
                        inv.NotifyAutomationPulse(0.4)
                    else
                        remaining = remaining + 1
                    end
                elseif knownNoValue and filters.destroy ~= false and destroyed == 0 and mode ~= "inferiorOnly" then
                    if not (InCombatLockdown and InCombatLockdown()) and DeleteCursorItem then
                        inv.PickupContainerItem(bag, slot)
                        DeleteCursorItem()
                        if CursorHasItem and CursorHasItem() then
                            if ClearCursor then
                                ClearCursor()
                            end
                            remaining = remaining + 1
                        else
                            sellState.removedItemIDs[itemID] = true
                            destroyed = destroyed + 1
                            if fj and fj.RemoveJunkSlotFromWorklist then
                                fj.RemoveJunkSlotFromWorklist(bag, slot, mode)
                            end
                            inv.NotifyAutomationPulse(0.4)
                        end
                    else
                        remaining = remaining + 1
                    end
                else
                    remaining = remaining + 1
                end
            end
        else
            remaining = remaining + 1
        end
    end

    if prof and prof.Inc then
        prof.Inc("sell:batch", 1)
    end
    return sold, destroyed, remaining
end

function SJ.HasRemaining(mode)
    mode = mode or "all"
    if sellState.active and sellState.mode == mode then
        if next(sellState.pendingSells) then
            return true
        end
        local fj = FJ()
        if fj and fj.HasJunkWorklistRemaining then
            return fj.HasJunkWorklistRemaining(mode)
        end
    end
    local fj = FJ()
    if not fj then
        return false
    end
    if mode == "inferiorOnly" then
        local fj = FJ()
        if fj and fj.HasUpgradeInferiorForKinds then
            return fj.HasUpgradeInferiorForKinds(sellState.kindFilter)
        end
        return fj and fj.GetUpgradeInferiorSlotCount() > 0
    end
    return fj.GetJunkSlotCountFast() > 0
end

local function FinishSellSession(announce, skipUI)
    CancelContinue()
    local total = sellState.saleTotal
    if sellState.moneyAtStart then
        local delta = GetMoney() - sellState.moneyAtStart
        if delta > total then
            total = delta
        end
        sellState.moneyAtStart = nil
    end
    local removed = FilterActuallyRemoved(sellState.removedItemIDs)
    local wasInferiorOnly = sellState.mode == "inferiorOnly"
    local clearedKinds = sellState.kindFilter
    sellState.active = false
    sellState.mode = nil
    sellState.kindFilter = nil
    sellState.saleTotal = 0
    sellState.passes = 0
    sellState.stallPasses = 0
    sellState.busyUntil = 0
    sellState.rebuildWorklist = nil
    sellState.allowClickBurst = false
    wipe(sellState.removedItemIDs)
    wipe(sellState.pendingSells)
    local fj = FJ()
    if fj and fj.ClearUpgradeInferiorKindFilter then
        fj.ClearUpgradeInferiorKindFilter()
    end
    if wasInferiorOnly and clearedKinds and next(clearedKinds) then
        local Tiers = _G.FluxRestockTiers
        -- Keep pending if bags still hold inferior for those kinds (failed/partial sell).
        local stillHave = Tiers and Tiers.BagsHaveInferiorForPendingKinds
            and Tiers.BagsHaveInferiorForPendingKinds(clearedKinds)
        if not stillHave and Tiers and Tiers.ClearPendingVendorUpgradeKinds then
            pcall(Tiers.ClearPendingVendorUpgradeKinds, clearedKinds)
        end
    end
    local session = Session()
    if session and session.NotifyItemsRemoved and next(removed) then
        session.NotifyItemsRemoved(removed)
    end
    if next(removed) then
        local fj = FJ()
        if fj and fj.InvalidateJunkSlotCount then
            fj.InvalidateJunkSlotCount()
        elseif fj and fj.InvalidateJunkWorklist then
            fj.InvalidateJunkWorklist()
        end
        if fj and fj.NotifyVisualRefresh then
            fj.NotifyVisualRefresh()
        end
    end
    if announce and total > 0 then
        if FV.AddBatchCopper then
            FV.AddBatchCopper(total)
        else
            local text = FV.FormatVendorMoney(total)
            print("|cff00ffff[FluxUI]|r Sold junk for " .. text .. ".")
        end
    end
    if not skipUI then
        local ui = _G.FluxVendorAutoMerchantUI
        if ui then
            if ui.MarkJunkStatsDirty then ui.MarkJunkStatsDirty() end
            if ui.ScheduleJunkUIRefresh then ui.ScheduleJunkUIRefresh(true) end
        end
    end
end

--- Start (or restart) a sell session. mode: "all" (default) | "inferiorOnly".
--- opts.kinds: when inferiorOnly, sell only items inferior for these tier kinds.
--- Re-clicking while already selling forces another pass (stuck-session resume).
function SJ.Start(mode, opts)
    if not IsMerchantOpen() then
        return false
    end
    opts = type(opts) == "table" and opts or {}
    mode = mode or "all"
    if sellState.active and sellState.mode == "all" and mode == "inferiorOnly" then
        return true -- the full queue already includes inferior items
    end
    local fj = FJ()
    if mode == "inferiorOnly" and fj and fj.SetUpgradeInferiorKindFilter then
        fj.SetUpgradeInferiorKindFilter(opts.kinds)
    elseif fj and fj.ClearUpgradeInferiorKindFilter then
        fj.ClearUpgradeInferiorKindFilter()
    end
    sellState.kindFilter = mode == "inferiorOnly" and opts.kinds or nil
    if sellState.active and sellState.mode == mode and mode ~= "inferiorOnly" then
        -- A repeated click may speed up the next batch, but must not resubmit
        -- requests that the merchant has not acknowledged yet.
        sellState.stallPasses = 0
        sellState.allowClickBurst = true
        local still = SJ.ContinueIfNeeded()
        if still then
            ScheduleContinue(CONTINUE_DELAY)
        end
        return still
    end
    if not sellState.active then
        sellState.saleTotal = 0
        sellState.passes = 0
        sellState.stallPasses = 0
        sellState.busyUntil = 0
        wipe(sellState.removedItemIDs)
        wipe(sellState.pendingSells)
        sellState.moneyAtStart = GetMoney()
    end
    -- Upgrading an inferior-only pass to Sell All preserves its in-flight
    -- requests and proceeds with the larger worklist.
    sellState.active = true
    sellState.mode = mode
    sellState.rebuildWorklist = nil
    -- One queue handles marked items and gray junk on every client. Running
    -- SellAllJunkItems alongside it races its pending per-slot requests and
    -- bypasses Flux's useful/restock/gear-set protections.
    sellState.allowClickBurst = true
    if fj and fj.InvalidateJunkWorklist then
        fj.InvalidateJunkWorklist(true)
    end
    if fj and fj.EnsureJunkWorklist then
        fj.EnsureJunkWorklist(mode)
    end
    local ui = _G.FluxVendorAutoMerchantUI
    if ui and ui.MarkJunkStatsDirty then
        ui.MarkJunkStatsDirty()
    end
    local still = SJ.ContinueIfNeeded()
    if still then
        ScheduleContinue(CONTINUE_DELAY)
    end
    return still
end

--- Run the next pass if a session is active. Called from the merchant bag
--- pulse (BAG_UPDATE_DELAYED) and from the self-driving continue timer.
function SJ.ContinueIfNeeded()
    if not sellState.active then
        return false
    end
    if not IsMerchantOpen() then
        FinishSellSession(false, true)
        return false
    end
    if GetTime() < (sellState.busyUntil or 0) then
        ScheduleContinue(math.max(0.05, sellState.busyUntil - GetTime()))
        return true
    end
    if sellState.rebuildWorklist then
        sellState.rebuildWorklist = nil
        local fj = FJ()
        if fj and fj.InvalidateJunkWorklist then
            fj.InvalidateJunkWorklist()
        end
        if fj and fj.EnsureJunkWorklist then
            fj.EnsureJunkWorklist(sellState.mode)
        end
    end
    sellState.passes = sellState.passes + 1
    if sellState.passes > 120 then
        FinishSellSession(true)
        return false
    end
    local inv = Inv()
    for key, pending in pairs(sellState.pendingSells) do
        local live = inv and inv.GetContainerItemInfo(pending.bag, pending.slot)
        if live and SameItemID(live.itemID, pending.itemID) and not live.locked
            and GetTime() - pending.sentAt >= PENDING_RETRY_DELAY then
            sellState.pendingSells[key] = nil
        end
    end
    local sold, destroyed, remaining = SJ.RunBatch(sellState.mode)
    if sold > 0 or destroyed > 0 then sellState.passes = 0 end
    if remaining == 0 and not next(sellState.pendingSells) and not SJ.HasRemaining(sellState.mode) then
        -- Sorting/equipping bags can move a queued stack. Verify the live bag
        -- contents once the queue drains, rather than leaving relocated junk.
        local fj = FJ()
        if fj and fj.InvalidateJunkWorklist then fj.InvalidateJunkWorklist(true) end
        if fj and fj.EnsureJunkWorklist then fj.EnsureJunkWorklist(sellState.mode) end
        if not SJ.HasRemaining(sellState.mode) then
            FinishSellSession(true)
            return false
        end
    end
    if sold == 0 and destroyed == 0 and not next(sellState.pendingSells) then
        sellState.stallPasses = sellState.stallPasses + 1
        if sellState.stallPasses >= 20 then
            FinishSellSession(true)
            return false
        end
        ScheduleContinue(CONTINUE_DELAY)
        return true
    end
    sellState.stallPasses = 0
    ScheduleContinue(CONTINUE_DELAY)
    return true
end

function SJ.IsSelling()
    return sellState.active
end

--- Merchant returned ERR_OBJECT_IS_BUSY. Keep other requests pending while
--- backing off; an error for one stack does not cancel earlier requests.
function SJ.OnMerchantBusy()
    if not sellState.active then
        return
    end
    sellState.busyUntil = GetTime() + BUSY_BACKOFF
    sellState.stallPasses = 0
    ScheduleContinue(BUSY_BACKOFF)
end

function SJ.OnMerchantClosed()
    CancelContinue()
    costSales, costSaleCheck = nil, nil
    if sellState.active then
        FinishSellSession(false, true)
    elseif next(sellState.removedItemIDs) or next(sellState.pendingSells) then
        local session = Session()
        local removed = FilterActuallyRemoved(sellState.removedItemIDs)
        if session and session.NotifyItemsRemoved and next(removed) then
            session.NotifyItemsRemoved(removed)
        end
        wipe(sellState.removedItemIDs)
        wipe(sellState.pendingSells)
    end
end

-- ---------------------------------------------------------------------------
-- REPAIR
-- ---------------------------------------------------------------------------

local function ClientHasGuildBankFeature()
    return type(CanGuildBankRepair) == "function"
        and type(GetGuildBankWithdrawMoney) == "function"
end

function SJ.TryRepair(personalOnly)
    if not CanMerchantRepair or not CanMerchantRepair() then
        return false
    end
    local repairCost, canRepair = GetRepairAllCost()
    if not canRepair or repairCost == 0 then
        return false
    end

    local settings = Settings()
    local playerMoney = GetMoney()
    local canGuildRepair = CanGuildBankRepair and CanGuildBankRepair()
    local guildAffordable = false
    if canGuildRepair then
        local withdrawLimit = GetGuildBankWithdrawMoney and GetGuildBankWithdrawMoney() or 0
        local guildBankMoney = GetGuildBankMoney and GetGuildBankMoney() or 0
        guildAffordable = guildBankMoney >= repairCost and (withdrawLimit == -1 or withdrawLimit >= repairCost)
    end
    local personalAffordable = playerMoney >= repairCost

    local priority = settings.repairPriority or "personal"
    local useGuildBank
    if priority == "personal" then
        if personalAffordable then
            useGuildBank = false
        elseif guildAffordable then
            useGuildBank = true
        else
            return false
        end
    else
        if guildAffordable then
            useGuildBank = true
        elseif personalAffordable then
            useGuildBank = false
        else
            return false
        end
    end

    if personalOnly and useGuildBank then
        return false
    end

    RepairAllItems(useGuildBank)
    return true, useGuildBank, repairCost
end

-- ---------------------------------------------------------------------------
-- FluxVendorAuto FACADE
-- ---------------------------------------------------------------------------

function FV.IsJunkSellActive()
    return sellState.active
end

function FV.TrySellJunkItems()
    return SJ.Start("all")
end

function FV.TrySellUpgradeInferiorItems(force, kindFilter)
    local settings = Settings()
    if not force and not settings.autoSellGray then
        return false
    end
    local fj = FJ()
    if fj and fj.InvalidateJunkWorklist then
        fj.InvalidateJunkWorklist()
    end
    return SJ.Start("inferiorOnly", { kinds = kindFilter })
end

function FV.ContinueJunkSellIfNeeded()
    return SJ.ContinueIfNeeded()
end

function FV.OnJunkSellBusy()
    return SJ.OnMerchantBusy()
end

function FV.SellGrayManual()
    if not IsMerchantOpen() then return end
    SJ.Start("all")
end

function FV.TriggerAutoSellGray()
    if not IsMerchantOpen() then return end
    local settings = Settings()
    if settings.autoSellGray then
        SJ.Start("all")
    end
end

function FV.CountSellableJunkItems()
    local fj = FJ()
    return fj and fj.GetJunkSlotCountFast and fj.GetJunkSlotCountFast() or 0
end

FV.CountSellableGrayItems = FV.CountSellableJunkItems

function FV.ShouldShowGuildRepairPriorityOption()
    return ClientHasGuildBankFeature()
end

function FV.RepairManual()
    local moneyBefore = GetMoney()
    local repaired, usedGuild, repairCost = SJ.TryRepair(true)
    if repaired and not usedGuild and repairCost and repairCost > 0 then
        FV.ReportManualRepairDelta(moneyBefore)
    end
    return repaired
end

function FV.TriggerAutoRepair()
    if not IsMerchantOpen() then return end
    local settings = Settings()
    if not settings.autoRepair then return end
    local repaired, usedGuild, repairCost = SJ.TryRepair(false)
    if repaired and not usedGuild and repairCost and repairCost > 0 and FV.AddBatchCopper then
        FV.AddBatchCopper(-repairCost)
    end
    return repaired
end

function FV.ReportManualRepairDelta(moneyBefore)
    moneyBefore = tonumber(moneyBefore)
    if not moneyBefore then return end
    local run = function()
        local delta = GetMoney() - moneyBefore
        if delta < 0 then
            local text = FV.FormatVendorMoney(-delta)
            print("|cff00ffff[FluxUI]|r Repaired for " .. text .. ".")
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(0.1, run)
    else
        run()
    end
end

_G.FluxSellJunk = SJ
return SJ
