--[[
    Restock/Vendor/FluxVendorBuy.lua

    Merchant session owner: the ONLY registrant of merchant events for the
    restock system.

      MERCHANT_SHOW    -> repair + sell junk immediately (no WarmMerchant wait);
                          build the item index for configured restock or a registered planner;
                          then buy restock once index is ready and sell is done.
                          WarmMerchant / inferior overlays run deferred after
                          automation. Holding Shift skips all automation.
      BAG_UPDATE_DELAYED (merchant open) -> continue sell/buy batches, refresh
                          the merchant UI data (debounced by the UI itself).
      MERCHANT_UPDATE  -> debounced index rebuild.
      PLAYER_MONEY     -> record personal spending while the vendor is open.
      MERCHANT_CLOSED  -> finish the batch and report gains and spending.

    Purchases: needs come from FluxVendorAuto.GetRestockTargetItems (bag counts
    are O(1) snapshot reads); stack math follows Restocker and caps by gold +
    alt currency so short funds still buy a partial amount; at most
    BUY_CALLS_PER_PASS BuyMerchantItem calls per pass, continued on the next
    bag pulse so large restocks never freeze a frame.
]]

FluxVendorBuy = FluxVendorBuy or {}
local Buy = FluxVendorBuy
local FV = FluxVendorAuto

local BUY_CALLS_PER_PASS = 8
local BUY_RECEIPT_WINDOW_SEC = 5
local INDEX_SYNC_LIMIT = 20
local INDEX_CHUNK = 16
local VENDOR_OPEN_STORM_SEC = 0.45
local vendorOpenStormGen = 0
local vendorOpenStormActive = false

local function Policy() return _G.Flux and _G.Flux.RestockPolicy end

local function LogisticsPolicy()
    local policy = Policy()
    if policy and policy.IsPlannerRegistered and policy.IsPlannerRegistered() then return policy end
end

local function PublishMerchantObservation()
    local policy = LogisticsPolicy()
    if policy and policy.NotifyChanged then policy.NotifyChanged("merchant") end
end

local function Inv() return _G.FluxRestock and _G.FluxRestock.Inv end
local function Tiers() return _G.FluxRestockTiers end
local function List() return _G.FluxRestockList end
local function Settings() return FluxRestockSettings.Get() end
local function MUI() return _G.FluxVendorAutoMerchantUI end
local function SellJunk() return _G.FluxSellJunk end

-- Midnight removed GetMerchantItemInfo. Classic/MoP still have the tuple API.
local function GetMerchantSlotInfo(slotIndex, preserveUnknownTerms)
    slotIndex = tonumber(slotIndex)
    if not slotIndex then
        return nil
    end
    if GetMerchantItemInfo then
        return GetMerchantItemInfo(slotIndex)
    end
    local getInfo = C_MerchantFrame and C_MerchantFrame.GetItemInfo
    if not getInfo then
        return nil
    end
    local info = getInfo(slotIndex)
    if type(info) ~= "table" then
        return nil
    end
    local price, stackCount = info.price, info.stackCount
    if not preserveUnknownTerms then price, stackCount = price or 0, stackCount or 0 end
    return info.name, info.texture, price, stackCount,
        info.numAvailable or 0, info.isPurchasable, info.isUsable,
        info.hasExtendedCost, info.currencyID, info.spellID
end
Buy.GetMerchantSlotInfo = GetMerchantSlotInfo

local function After(delay, fn)
    if FluxAPICompat and FluxAPICompat.After then
        FluxAPICompat.After(delay, fn)
    elseif C_Timer and C_Timer.After then
        C_Timer.After(delay, fn)
    else
        fn()
    end
end

local function IsMerchantOpen()
    return MerchantFrame and MerchantFrame.IsShown and MerchantFrame:IsShown() or false
end

-- ---------------------------------------------------------------------------
-- VENDOR MONEY REPORTER
-- ---------------------------------------------------------------------------

local batchState = {
    active = false,
    gained = 0,
    spent = 0,
}
local vendorVisit

local function FormatCopper(copper)
    if FV.FormatVendorMoney then
        return FV.FormatVendorMoney(copper)
    end
    -- Standalone vendor consumers may load without the junk/repair module.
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

local function ReportVendorMoney(gained, spent)
    local text
    if gained > 0 then text = "+" .. FormatCopper(gained) end
    if spent > 0 then
        local expense = "spent " .. FormatCopper(spent)
        text = text and (text .. ", " .. expense) or expense
    end
    if text then print("|cff00ffff[FluxUI]|r Vendor: " .. text) end
end

local function ObserveVendorSpend()
    if not vendorVisit then return end
    local balance = GetMoney and GetMoney()
    local previous = vendorVisit.balance
    if type(balance) ~= "number" or (issecretvalue and issecretvalue(balance)) then
        vendorVisit.balance = nil
        return
    end
    vendorVisit.balance = balance
    if previous and balance < previous then
        vendorVisit.spent = vendorVisit.spent + (previous - balance)
    end
end

function FV.AddBatchCopper(copper)
    copper = tonumber(copper) or 0
    if copper == 0 then return end
    -- The wallet is the source of personal charges while the merchant is open.
    if copper < 0 and vendorVisit then
        ObserveVendorSpend()
        return
    end
    local gained, spent = math.max(0, copper), math.max(0, -copper)
    if batchState.active then
        batchState.gained = batchState.gained + gained
        batchState.spent = batchState.spent + spent
        return
    end
    ReportVendorMoney(gained, spent)
end

local function BeginBatch()
    if batchState.active then return end
    batchState.active = true
    batchState.gained, batchState.spent = 0, 0
end

local function FinishBatch()
    local gained, spent = batchState.gained, batchState.spent
    if vendorVisit then
        spent = spent + vendorVisit.spent
        vendorVisit.spent = 0
    end
    batchState.active, batchState.gained, batchState.spent = false, 0, 0
    ReportVendorMoney(gained, spent)
end

-- ---------------------------------------------------------------------------
-- MERCHANT ITEM INDEX (itemID -> { slot, price, batchQty, unitPrice, maxStack })
-- ---------------------------------------------------------------------------

local merchantIndex = nil
local indexBuildPending = false
local indexGeneration = 0
local indexListeners = {}
local merchantAutoBatchPending = false
local merchantAutoBatchShiftSkipped = false
local postBurstUIScheduled = false
local postBurstGen = 0
local tierUpgradeRetryGen = 0
local tierUpgradeRetryCount = 0
local TIER_UPGRADE_RETRY_MAX = 20
local autoBatchInferiorWait = 0
local restockManualRetryGen = 0
local RESTOCK_MANUAL_RETRY_MAX = 12
local restockPendingSellAttempts = 0

local buyState = {
    active = false,
    manual = false,
    queue = nil,
    passes = 0,
    boughtAny = false,
    deferredBuy = nil,
    deferredSellAllJunk = nil,
    pendingStart = nil,
    flushUIAfterBuy = nil,
}

-- True once this merchant open already started auto-sell (skip re-sell in batch).
local fastAutoSellStarted = false
local fastAutoRepairStarted = false
local junkSellWasActive = false

local function RefreshJunkOverlaysAfterInferior()
    local overlay = _G.FluxJunkOverlay
    if overlay and overlay.ScheduleInferiorRepaintBurst then
        pcall(overlay.ScheduleInferiorRepaintBurst)
    elseif overlay and overlay.RepaintInferiorVisuals then
        pcall(overlay.RepaintInferiorVisuals)
    elseif overlay and overlay.FlushDeferredPaint then
        pcall(overlay.FlushDeferredPaint, true)
    end
    local fj = _G.FluxVendorJunk
    if fj and fj.NotifyVisualRefresh then
        pcall(fj.NotifyVisualRefresh)
    end
    local ui = MUI()
    if ui and ui.MarkJunkStatsDirty then
        pcall(ui.MarkJunkStatsDirty)
    end
    if ui and ui.ScheduleJunkUIRefresh then
        pcall(ui.ScheduleJunkUIRefresh, true)
    end
end

local function ScheduleJunkOverlaysAfterInferiorDeferred()
    local burstActive = FV and FV.IsVendorBurstActive and FV.IsVendorBurstActive()
    local inv = Inv()
    if burstActive or (inv and inv.IsAutomationQuiet and inv.IsAutomationQuiet()) then
        if inv and inv.OnQuietSettled then
            inv.OnQuietSettled(RefreshJunkOverlaysAfterInferior)
        else
            After(0.35, RefreshJunkOverlaysAfterInferior)
        end
        return
    end
    RefreshJunkOverlaysAfterInferior()
end

local function RefreshTierUIAfterReferenceChange()
    local TiersMod = Tiers()
    if TiersMod and TiersMod.InvalidateTooltipDisplayCache then
        pcall(TiersMod.InvalidateTooltipDisplayCache)
    elseif TiersMod and TiersMod.InvalidateTierQueryCache then
        pcall(TiersMod.InvalidateTierQueryCache)
    end
    local panel = _G.FluxVendorRestockPanel
    if panel and panel.RefreshCountsOnly then
        pcall(panel.RefreshCountsOnly)
    end
    local ui = MUI()
    if ui and ui.MarkRestockSettingsDirty then
        pcall(ui.MarkRestockSettingsDirty)
    end
end

local function FlushEbsButtonIdentityRefresh()
    local inv = Inv()
    if inv and inv.FlushExtraButtonIdentityRefresh then
        pcall(inv.FlushExtraButtonIdentityRefresh)
        return
    end
    local nc = _G.FluxNCItemDetection
    if nc and nc.ScheduleFoodWaterUpdate then
        pcall(nc.ScheduleFoodWaterUpdate, { changeKind = "identityChanged", force = true })
    end
    local TiersMod = Tiers()
    if TiersMod and TiersMod.FlushTierCountRefresh then
        pcall(TiersMod.FlushTierCountRefresh)
    end
    local combatModules = {
        _G.FluxCombatHealPotion,
        _G.FluxCombatManaPotion,
        _G.FluxCombatBandage,
    }
    for _, mod in ipairs(combatModules) do
        if mod then
            if mod.CheckAndUpdatePlaceholderStates then
                pcall(mod.CheckAndUpdatePlaceholderStates)
            elseif mod.Update then
                pcall(mod.Update)
            end
        end
    end
end

--- One coherent UI refresh: tier caches, Restock button, junk glow, EBS identities.
local flushVendorTierUIGen = 0
local function FlushVendorTierUI(opts)
    opts = opts or {}
    if not IsMerchantOpen() and not opts.force then
        return
    end
    flushVendorTierUIGen = flushVendorTierUIGen + 1
    local myGen = flushVendorTierUIGen

    local TiersMod = Tiers()
    if TiersMod then
        if TiersMod.InvalidateTierQueryCache then
            pcall(TiersMod.InvalidateTierQueryCache)
        end
        if TiersMod.InvalidateTooltipDisplayCache then
            pcall(TiersMod.InvalidateTooltipDisplayCache)
        end
        if TiersMod.NotifyTierReferenceUIRefresh then
            pcall(TiersMod.NotifyTierReferenceUIRefresh)
        else
            RefreshTierUIAfterReferenceChange()
        end
    else
        RefreshTierUIAfterReferenceChange()
    end

    RefreshJunkOverlaysAfterInferior()

    if _G.FluxRestockPanel_RefreshJunkLists then
        pcall(_G.FluxRestockPanel_RefreshJunkLists)
    elseif _G.FluxRestockPanel_RefreshMerchantAvailability then
        pcall(_G.FluxRestockPanel_RefreshMerchantAvailability)
    end

    local ui = MUI()
    if ui and IsMerchantOpen() then
        if ui.MarkRestockSettingsDirty then
            pcall(ui.MarkRestockSettingsDirty)
        end
        if ui.MarkJunkStatsDirty then
            pcall(ui.MarkJunkStatsDirty)
        end
        -- During the open-storm window, debounce instead of Immediate to avoid
        -- stacking merchant UI paints on top of classify/warm work.
        if not vendorOpenStormActive and ui.ScheduleMerchantUpdateImmediate then
            pcall(ui.ScheduleMerchantUpdateImmediate, "data")
        elseif ui.ScheduleMerchantUpdate then
            pcall(ui.ScheduleMerchantUpdate, "data")
        elseif ui.UpdateMerchantUI then
            pcall(ui.UpdateMerchantUI, "data")
        end
    end

    FlushEbsButtonIdentityRefresh()

    -- Coalesce late quiet-settled paints into the same generation.
    if opts.afterQuiet and myGen == flushVendorTierUIGen then
        local inv = Inv()
        if inv and inv.OnQuietSettled then
            inv.OnQuietSettled(function()
                if myGen ~= flushVendorTierUIGen or not IsMerchantOpen() then
                    return
                end
                RefreshJunkOverlaysAfterInferior()
                FlushEbsButtonIdentityRefresh()
            end)
        end
    end
end

Buy.FlushVendorTierUI = FlushVendorTierUI
FV.FlushVendorTierUI = FlushVendorTierUI

local function IsAutomationRunning()
    local sj = SellJunk()
    return (sj and sj.IsSelling and sj.IsSelling())
        or buyState.active
        or buyState.deferredBuy
        or buyState.deferredSellAllJunk
end

local function HasInferiorToSell(kindFilter)
    local fj = _G.FluxVendorJunk
    local sj = SellJunk()
    local TiersMod = Tiers()
    if sj and sj.HasRemaining and sj.HasRemaining("inferiorOnly") then
        return true
    end
    -- Live kind eval first (works even before inferiorSet publish).
    if kindFilter and next(kindFilter) then
        if TiersMod and TiersMod.BagsHaveInferiorForPendingKinds
            and TiersMod.BagsHaveInferiorForPendingKinds(kindFilter) then
            return true
        end
        if fj and fj.HasUpgradeInferiorForKinds and fj.HasUpgradeInferiorForKinds(kindFilter) then
            return true
        end
    end
    if fj and fj.GetUpgradeInferiorSlotCount and fj.GetUpgradeInferiorSlotCount() > 0 then
        return true
    end
    return false
end

local function GetPendingVendorUpgradeKinds()
    local TiersMod = Tiers()
    if not TiersMod or not TiersMod.GetVendorUpgradeKinds then
        return nil
    end
    return TiersMod.GetVendorUpgradeKinds()
end

--- Clear pending only when bags are settled and nothing inferior remains for those kinds.
local function ClearPendingIfNoInferiorLeft(kinds)
    local TiersMod = Tiers()
    if not TiersMod or not kinds or not next(kinds) then
        return
    end
    if TiersMod.IsInferiorPassComplete and not TiersMod.IsInferiorPassComplete() then
        return
    end
    if TiersMod.BagsHaveInferiorForPendingKinds
        and TiersMod.BagsHaveInferiorForPendingKinds(kinds) then
        return
    end
    if TiersMod.ClearPendingVendorUpgradeKinds then
        TiersMod.ClearPendingVendorUpgradeKinds(kinds)
    end
end

local function TrySellVendorUpgradeInferior(force)
    local kinds = GetPendingVendorUpgradeKinds()
    if not kinds or not next(kinds) then
        return false
    end
    local TiersMod = Tiers()
    -- Force sync marks so IterateUpgradeInferiorFast can sell Food_A etc.
    if TiersMod then
        if TiersMod.ClearVendorInferiorSnapshot then
            pcall(TiersMod.ClearVendorInferiorSnapshot)
        end
        if TiersMod.EnsureInferiorMarksForVendor then
            -- Sell path needs marks this frame.
            pcall(TiersMod.EnsureInferiorMarksForVendor, merchantIndex, { sync = true, force = true })
        end
        -- Guarantee pending-kind inferiors are in inferiorSet for the sell worklist.
        if TiersMod.ForcePublishInferiorForKinds then
            pcall(TiersMod.ForcePublishInferiorForKinds, kinds, merchantIndex)
        end
    end
    if not HasInferiorToSell(kinds) then
        -- Do not drop pending while marks/classify are still settling.
        ClearPendingIfNoInferiorLeft(kinds)
        return false
    end
    return FV.TrySellUpgradeInferiorItems(force, kinds)
end

local function CancelPostBurstMerchantUI()
    postBurstGen = postBurstGen + 1
    postBurstUIScheduled = false
end

local function SchedulePostBurstMerchantUI()
    if postBurstUIScheduled then
        return
    end
    postBurstUIScheduled = true
    postBurstGen = postBurstGen + 1
    local myGen = postBurstGen
    local function run()
        if myGen ~= postBurstGen then
            return
        end
        postBurstUIScheduled = false
        if not IsMerchantOpen() then
            return
        end
        local ui = MUI()
        if not ui then
            return
        end
        if ui.MarkJunkStatsDirty then
            ui.MarkJunkStatsDirty()
        end
        if ui.ScheduleJunkUIRefresh then
            ui.ScheduleJunkUIRefresh(true)
        end
        if ui.ScheduleMerchantUpdate then
            ui.ScheduleMerchantUpdate("data")
        end
    end
    local inv = Inv()
    if inv and inv.OnQuietSettled then
        inv.OnQuietSettled(run)
    else
        After(0.35, run)
    end
end

Buy.CancelPostBurstMerchantUI = CancelPostBurstMerchantUI

local TIER_KINDS = { "food", "water", "bandage", "healPotion", "manaPotion" }

local function NeedsVendorAutomation()
    local s = Settings()
    return s.autoRepair or s.autoSellGray or s.autoRestock
end

--- Pending upgrade must warm/inferior before sell-inferior + buy.
local function NeedsBlockingVendorTierPass()
    local TiersMod = Tiers()
    return TiersMod and TiersMod.HasPendingVendorUpgradeRestock
        and TiersMod.HasPendingVendorUpgradeRestock() or false
end

--- Legacy name: only pending upgrade blocks automation now.
local function NeedsFullVendorTierPass()
    return NeedsBlockingVendorTierPass()
end

local function NeedsMerchantSourceLearning()
    local tiers = Tiers()
    if tiers and tiers.GetTarget then
        for _, kind in ipairs(TIER_KINDS) do
            if tiers.IsTierEligible and tiers.IsTierEligible(kind) and (tiers.GetTarget(kind) or 0) > 0 then return true end
        end
    end
    -- Zero targets and already fulfilled targets still need vendor-source facts
    -- for auction planning. Read configured owners, without scanning bags/spells.
    for _, entry in pairs(Settings().restockItems or {}) do
        if type(entry) == "table" and entry.dismissed ~= true and tonumber(entry.targetQuantity) then return true end
    end
    local consumables = _G.FluxNCConsumables
    if consumables and consumables.GetRestockUIItemIDs then
        local ok, ids = pcall(consumables.GetRestockUIItemIDs)
        if ok and type(ids) == "table" and next(ids) then return true end
    end
    local inv = Inv()
    local spells = inv and inv.Spells
    if spells and spells.GetReagentItemIDSet then
        local ok, ids = pcall(spells.GetReagentItemIDSet)
        if ok and type(ids) == "table" and next(ids) then return true end
    end
    return false
end

--- Index supports configured restock source learning independently of automation.
local function NeedsMerchantIndexOnOpen()
    local s = Settings()
    if s.autoRestock or LogisticsPolicy() or (FV.HasTemporaryVendorTargets and FV.HasTemporaryVendorTargets()) then
        return true
    end
    return NeedsBlockingVendorTierPass() or NeedsMerchantSourceLearning()
end

--- After sell/buy: warm + inferior for overlays when tier features are configured.
local function ShouldDeferVendorTierPass()
    if NeedsBlockingVendorTierPass() then
        return false
    end
    local TiersMod = Tiers()
    if not TiersMod then
        return false
    end
    for _, kind in ipairs(TIER_KINDS) do
        if TiersMod.IsTierEligible and TiersMod.IsTierEligible(kind) then
            if TiersMod.IsMarkInferiorEnabled and TiersMod.IsMarkInferiorEnabled(kind) then
                return true
            end
            if TiersMod.GetTarget and (TiersMod.GetTarget(kind) or 0) > 0 then
                return true
            end
        end
    end
    return false
end

local function NeedsAutoVendorBatchAfterIndex()
    local s = Settings()
    if s.autoRestock then
        return true
    end
    return NeedsBlockingVendorTierPass()
end

local function ApplyVendorTierReferencesDeferred(TiersMod, inferiorChanged)
    if not TiersMod or not merchantIndex then
        return
    end
    After(0, function()
        if not IsMerchantOpen() or not merchantIndex then
            return
        end
        local refChanged, needsInferiorRecompute = false, false
        if TiersMod.RefreshTierReferences then
            refChanged, needsInferiorRecompute = TiersMod.RefreshTierReferences(merchantIndex)
            refChanged = refChanged or false
            needsInferiorRecompute = needsInferiorRecompute or false
        end
        if refChanged then
            RefreshTierUIAfterReferenceChange()
            if TiersMod.NotifyTierReferenceUIRefresh then
                pcall(TiersMod.NotifyTierReferenceUIRefresh)
            end
        end
        if needsInferiorRecompute and not inferiorChanged and TiersMod.EnsureInferiorMarksForVendor then
            pcall(TiersMod.EnsureInferiorMarksForVendor, merchantIndex)
        end
    end)
end

local function ApplyVendorTierUpgradesOnIndex()
    local TiersMod = Tiers()
    if not TiersMod or not merchantIndex then
        return true
    end
    local function retryLater()
        tierUpgradeRetryCount = tierUpgradeRetryCount + 1
        if tierUpgradeRetryCount > TIER_UPGRADE_RETRY_MAX then
            tierUpgradeRetryCount = 0
            -- Inferior still incomplete: allow auto-batch anyway so buy can proceed.
            Buy.MaybeRunAutoVendorBatch()
            return
        end
        tierUpgradeRetryGen = tierUpgradeRetryGen + 1
        local myGen = tierUpgradeRetryGen
        After(0.15, function()
            if myGen ~= tierUpgradeRetryGen then
                return
            end
            if not IsMerchantOpen() or not merchantIndex then
                tierUpgradeRetryCount = 0
                return
            end
            if ApplyVendorTierUpgradesOnIndex() then
                tierUpgradeRetryCount = 0
                Buy.MaybeRunAutoVendorBatch()
            end
        end)
    end
    -- Blocking upgrade path: sync warm so inferior marks are ready this frame.
    if TiersMod.WarmMerchantTierItems then
        pcall(TiersMod.WarmMerchantTierItems, merchantIndex, { sync = true })
    end
    if TiersMod.InvalidateTierQueryCache then
        pcall(TiersMod.InvalidateTierQueryCache)
    end
    local upgradeResult = nil
    local inferiorChanged = false
    if TiersMod.RunVendorTierAndInferiorPass then
        inferiorChanged, upgradeResult = TiersMod.RunVendorTierAndInferiorPass(merchantIndex)
        if upgradeResult and upgradeResult.deferred then
            retryLater()
            return false
        end
    elseif TiersMod.ApplyVendorTierUpgrades then
        upgradeResult = TiersMod.ApplyVendorTierUpgrades(merchantIndex)
        if upgradeResult and upgradeResult.deferred then
            retryLater()
            return false
        end
        if upgradeResult and upgradeResult.any and TiersMod.EnsureInferiorMarksForVendor then
            inferiorChanged = TiersMod.EnsureInferiorMarksForVendor(merchantIndex) or false
        end
        if TiersMod.IsInferiorPassComplete and not TiersMod.IsInferiorPassComplete() then
            retryLater()
            return false
        end
    end
    if upgradeResult and upgradeResult.any then
        if TiersMod.RequestRecompute then
            TiersMod.RequestRecompute({
                scope = "structure",
                force = true,
                ctx = { vendorTierUpgrade = true },
            })
        end
    end
    ApplyVendorTierReferencesDeferred(TiersMod, inferiorChanged)
    tierUpgradeRetryCount = 0
    -- Always one flush when the vendor tier pass completes (upgrade or not).
    FlushVendorTierUI({ afterQuiet = upgradeResult and upgradeResult.any })
    return true
end

local deferredTierPassGen = 0
local function ScheduleDeferredVendorTierPass()
    if not ShouldDeferVendorTierPass() or not merchantIndex then
        return
    end
    deferredTierPassGen = deferredTierPassGen + 1
    local myGen = deferredTierPassGen
    local function run()
        if myGen ~= deferredTierPassGen or not IsMerchantOpen() or not merchantIndex then
            return
        end
        if IsAutomationRunning() then
            After(0.15, run)
            return
        end
        local inv = Inv()
        if inv and inv.IsAutomationQuiet and inv.IsAutomationQuiet() then
            After(0.15, run)
            return
        end
        local TiersMod = Tiers()
        if not TiersMod then
            return
        end
        -- Chunked warm, then inferior marks + UI — never blocks sell/buy.
        local function afterWarm()
            if myGen ~= deferredTierPassGen or not IsMerchantOpen() then
                return
            end
            if TiersMod.EnsureInferiorMarksForVendor then
                pcall(TiersMod.EnsureInferiorMarksForVendor, merchantIndex)
            end
            if TiersMod.RefreshTierReferences then
                pcall(TiersMod.RefreshTierReferences, merchantIndex)
            end
            FlushVendorTierUI({ afterQuiet = true })
        end
        if TiersMod.WarmMerchantTierItems then
            pcall(TiersMod.WarmMerchantTierItems, merchantIndex, {
                sync = false,
                onComplete = afterWarm,
            })
        else
            afterWarm()
        end
    end
    After(0, run)
end

function Buy.MaybeRunAutoVendorBatch()
    if not merchantAutoBatchPending or merchantAutoBatchShiftSkipped then
        return
    end
    if not IsMerchantOpen() or indexBuildPending then
        return
    end
    if IsShiftKeyDown and IsShiftKeyDown() then
        merchantAutoBatchPending = false
        return
    end
    merchantAutoBatchPending = false
    FV.RunAutoVendorBatch()
end

local function ResolveMerchantSlotItemID(slotIndex)
    local itemID
    if GetMerchantItemID then
        itemID = GetMerchantItemID(slotIndex)
    end
    if not itemID and GetMerchantItemLink then
        local link = GetMerchantItemLink(slotIndex)
        if link then
            itemID = tonumber(link:match("item:(%d+)"))
        end
    end
    return tonumber(itemID)
end

local function IndexSlot(index, slotIndex)
    local itemID = ResolveMerchantSlotItemID(slotIndex)
    if not itemID then return end
    local _, _, price, quantity, numAvailable, isPurchasable, _, hasExtendedCost = GetMerchantSlotInfo(slotIndex)
    quantity = math.max(1, tonumber(quantity) or 1)
    local maxStack = tonumber(GetMerchantItemMaxStack and GetMerchantItemMaxStack(slotIndex))
    if quantity > 1 and numAvailable == -1 and (price or 0) > 0 and not hasExtendedCost
        and (not maxStack or maxStack < quantity) then
        -- A cap below the listed gold bundle is inconsistent. Use the item
        -- stack when known so the queue can fill the shortage in larger buys.
        local getStackSize = C_Item and C_Item.GetItemMaxStackSizeByID
        local stackSize = getStackSize and tonumber(getStackSize(itemID))
        if not stackSize or stackSize < quantity then
            local itemClass = _G.FluxItemClass
            local item = itemClass and itemClass.GetInfo and itemClass.GetInfo(itemID)
            stackSize = item and item.stackSize
        end
        maxStack = math.max(quantity, tonumber(stackSize) or 0)
    end
    local link = GetMerchantItemLink and GetMerchantItemLink(slotIndex) or nil
    index[itemID] = {
        slot = slotIndex,
        price = price or 0,
        batchQty = quantity,
        unitPrice = (price or 0) / quantity,
        maxStack = math.max(1, maxStack or quantity),
        numAvailable = numAvailable,
        hasExtendedCost = hasExtendedCost == true,
        isPurchasable = isPurchasable ~= false,
        link = link,
    }
end

local function RunVendorPostIndexWork()
    if not IsMerchantOpen() or not merchantIndex then
        return
    end

    After(0, function()
        if not IsMerchantOpen() or not merchantIndex then
            return
        end
        if List() and List().RecordMerchantPrices then
            pcall(List().RecordMerchantPrices, merchantIndex)
        end
        PublishMerchantObservation()
        local TiersMod = _G.FluxRestockTiers
        -- Bootstrap empty refs only (never raises an existing bar / steals upgrades).
        if TiersMod and TiersMod.SeedReferenceFromVendor then
            pcall(TiersMod.SeedReferenceFromVendor, merchantIndex)
        end

        if NeedsBlockingVendorTierPass() then
            -- Pending upgrade: warm/inferior must finish before sell-inferior + buy.
            if ApplyVendorTierUpgradesOnIndex() then
                Buy.MaybeRunAutoVendorBatch()
            end
        else
            if NeedsAutoVendorBatchAfterIndex() and not merchantAutoBatchShiftSkipped then
                Buy.MaybeRunAutoVendorBatch()
            else
                merchantAutoBatchPending = false
            end
            -- Overlays / mark-inferior: after sell/buy, never on the critical path.
            ScheduleDeferredVendorTierPass()
        end
    end)

    for _, fn in ipairs(indexListeners) do
        pcall(fn, merchantIndex)
    end
    Buy.OnIndexReady(NeedsVendorAutomation() and "data" or "layout")
end

local function NotifyIndexReady()
    After(0, RunVendorPostIndexWork)
end

local function BuildIndexSync()
    local index = {}
    local numItems = GetMerchantNumItems() or 0
    for i = 1, numItems do
        IndexSlot(index, i)
    end
    merchantIndex = index
    indexBuildPending = false
    NotifyIndexReady()
    return index
end

local function BuildIndexChunked()
    indexGeneration = indexGeneration + 1
    local myGen = indexGeneration
    local numItems = GetMerchantNumItems() or 0
    local index = {}
    local i = 1
    indexBuildPending = true
    local function step()
        if myGen ~= indexGeneration or not IsMerchantOpen() then
            if myGen == indexGeneration then
                indexBuildPending = false
            end
            return
        end
        local limit = math.min(i + INDEX_CHUNK - 1, numItems)
        while i <= limit do
            IndexSlot(index, i)
            i = i + 1
        end
        if i <= numItems then
            After(0, step)
            return
        end
        merchantIndex = index
        indexBuildPending = false
        NotifyIndexReady()
    end
    After(0, step)
end

function FV.GetMerchantIndexGeneration()
    return indexGeneration
end

function FV.GetMerchantItemIndex(forceRebuild)
    if not IsMerchantOpen() then
        return merchantIndex or {}
    end
    if merchantIndex and not forceRebuild then
        return merchantIndex
    end
    if indexBuildPending and not forceRebuild then
        return merchantIndex or {}
    end
    local numItems = GetMerchantNumItems() or 0
    if numItems <= INDEX_SYNC_LIMIT then
        return BuildIndexSync()
    end
    BuildIndexChunked()
    return merchantIndex or {}
end

FV.EnsureMerchantIndex = FV.GetMerchantItemIndex

function FV.IsMerchantIndexBuildPending()
    return indexBuildPending
end

function FV.InvalidateMerchantIndex()
    merchantIndex = nil
    indexGeneration = indexGeneration + 1
    indexBuildPending = false
end

function FV.RegisterMerchantIndexListener(fn)
    if type(fn) == "function" then
        indexListeners[#indexListeners + 1] = fn
    end
end

local function ResolveUnitPrice(meta)
    local unitPrice = tonumber(meta and meta.unitPrice) or 0
    if unitPrice <= 0 and meta then
        local batchQty = math.max(1, tonumber(meta.batchQty) or 1)
        local price = tonumber(meta.price) or 0
        if price > 0 then
            unitPrice = price / batchQty
        end
    end
    return unitPrice
end

local function GetCurrencyQuantity(currencyID, link, wallet)
    currencyID = tonumber(currencyID)
    if wallet and currencyID and wallet.currencies[currencyID] ~= nil then
        return wallet.currencies[currencyID]
    end
    local qty = 0
    if currencyID and C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo then
        local ok, info = pcall(C_CurrencyInfo.GetCurrencyInfo, currencyID)
        if ok and info then
            qty = tonumber(info.quantity) or 0
        end
    elseif link and GetCurrencyInfo then
        local ok, have = pcall(function()
            return select(2, GetCurrencyInfo(link))
        end)
        if ok then
            qty = tonumber(have) or 0
        end
    end
    if wallet and currencyID then
        wallet.currencies[currencyID] = qty
    end
    return qty
end

local function GetCostItemQuantity(itemID, wallet)
    itemID = tonumber(itemID)
    if not itemID then
        return 0
    end
    if wallet and wallet.items[itemID] ~= nil then
        return wallet.items[itemID]
    end
    local qty = 0
    if C_Item and C_Item.GetItemCount then
        local ok, n = pcall(C_Item.GetItemCount, itemID, true)
        if ok then
            qty = tonumber(n) or 0
        end
    elseif GetItemCount then
        local ok, n = pcall(GetItemCount, itemID, true)
        if ok then
            qty = tonumber(n) or 0
        end
    end
    if wallet then
        wallet.items[itemID] = qty
    end
    return qty
end

--- Max item count affordable from GetMerchantItemCostInfo costs (honor, badges,
--- reagent items, etc.). Returns nil when the merchant slot has no alt costs.
local function AffordableFromAltCosts(slot, batchQty, wallet)
    slot = tonumber(slot)
    if not slot or not GetMerchantItemCostInfo then
        return nil
    end
    local numCosts = GetMerchantItemCostInfo(slot) or 0
    if numCosts <= 0 then
        return nil
    end
    batchQty = math.max(1, tonumber(batchQty) or 1)
    local afford = math.huge
    for i = 1, numCosts do
        local _, costAmount, link = GetMerchantItemCostItem(slot, i)
        costAmount = tonumber(costAmount) or 0
        if costAmount > 0 and link then
            local have = 0
            local currencyID = tonumber(link:match("currency:(%d+)"))
            if currencyID or (link:find("currency", 1, true)) then
                have = GetCurrencyQuantity(currencyID, link, wallet)
            else
                local itemID = tonumber(link:match("item:(%d+)"))
                have = GetCostItemQuantity(itemID, wallet)
            end
            -- Cost is per merchant batch (quantity); scale to item count.
            local packs = math.floor(have / costAmount)
            afford = math.min(afford, packs * batchQty)
        end
    end
    if afford == math.huge then
        return nil
    end
    return math.max(0, math.floor(afford))
end

local function CanAffordFullListedPurchase(meta, playerMoney, wallet)
    if not meta then
        return false
    end
    local price = tonumber(meta.price) or 0
    local money = tonumber(playerMoney) or 0
    if price > 0 and money < price then
        return false
    end
    local altAfford = AffordableFromAltCosts(meta.slot, meta.batchQty, wallet)
    if altAfford ~= nil and altAfford < math.max(1, tonumber(meta.batchQty) or 1) then
        return false
    end
    return true
end

local function DeductPurchaseFromWallet(wallet, meta, buyQty)
    if not wallet or not meta or not buyQty or buyQty <= 0 then
        return
    end
    local unitPrice = ResolveUnitPrice(meta)
    if unitPrice > 0 then
        wallet.money = math.max(0, (wallet.money or 0) - unitPrice * buyQty)
    end
    local slot = tonumber(meta.slot)
    local batchQty = math.max(1, tonumber(meta.batchQty) or 1)
    if not slot or not GetMerchantItemCostInfo then
        return
    end
    local numCosts = GetMerchantItemCostInfo(slot) or 0
    if numCosts <= 0 then
        return
    end
    local packs = math.floor(buyQty / batchQty)
    if packs <= 0 then
        return
    end
    for i = 1, numCosts do
        local _, costAmount, link = GetMerchantItemCostItem(slot, i)
        costAmount = tonumber(costAmount) or 0
        if costAmount > 0 and link then
            local pay = costAmount * packs
            local currencyID = tonumber(link:match("currency:(%d+)"))
            if currencyID or (link:find("currency", 1, true)) then
                if currencyID then
                    local have = GetCurrencyQuantity(currencyID, link, wallet)
                    wallet.currencies[currencyID] = math.max(0, have - pay)
                end
            else
                local itemID = tonumber(link:match("item:(%d+)"))
                if itemID then
                    local have = GetCostItemQuantity(itemID, wallet)
                    wallet.items[itemID] = math.max(0, have - pay)
                end
            end
        end
    end
end

--- Purchase math (Restocker model): buy only the items still needed, even when
--- the merchant sells fixed batch sizes (e.g. need 1 from a 5-stack vendor).
--- Caps by gold and alt currency/item costs so short funds still buy a partial.
--- wallet (optional): { money, currencies={}, items={} } for multi-buy tracking.
function FV.ComputeRestockPurchaseQty(needed, meta, playerMoney, itemID, wallet)
    needed = math.floor(tonumber(needed) or 0)
    if needed <= 0 or not meta then
        return 0, 0
    end
    local maxStack = math.max(1, tonumber(meta.maxStack) or 1)
    local buyQty = math.min(needed, maxStack)

    if wallet and wallet.money ~= nil then
        playerMoney = wallet.money
    end

    local unitPrice = ResolveUnitPrice(meta)
    if unitPrice > 0 and playerMoney ~= nil then
        local money = tonumber(playerMoney) or 0
        local price, batchQty = tonumber(meta.price), tonumber(meta.batchQty)
        local affordable
        if price and price > 0 and price < math.huge and price % 1 == 0
            and batchQty and batchQty > 0 and batchQty < math.huge and batchQty % 1 == 0
            and price / batchQty == unitPrice then
            -- Keep exact merchant terms until after multiplication. Dividing
            -- 7 copper by the rounded 7/25 unit price otherwise affords 24.
            affordable = math.floor(money * batchQty / price)
        else affordable = math.floor(money / unitPrice) end
        buyQty = math.min(buyQty, math.max(0, affordable))
    end

    local altAfford = AffordableFromAltCosts(meta.slot, meta.batchQty, wallet)
    if altAfford ~= nil then
        buyQty = math.min(buyQty, altAfford)
        -- Alt costs are priced per merchant batch; request whole packs only.
        local batchQty = math.max(1, tonumber(meta.batchQty) or 1)
        if batchQty > 1 then
            buyQty = math.floor(buyQty / batchQty) * batchQty
        end
    end

    if meta.numAvailable and meta.numAvailable >= 0 then
        buyQty = math.min(buyQty, meta.numAvailable)
    end

    buyQty = math.floor(buyQty)
    if buyQty <= 0 then
        return 0, 0
    end
    return buyQty, buyQty
end

--- True when this merchant line should enter the buy queue. Blizzard sets
--- isPurchasable=false when funds are short of a full listed purchase; those
--- still queue when a partial qty is affordable. Reputation/level gates (funds
--- OK for a full purchase but still not purchasable) stay excluded.
local function AuctionBeatsMerchant(itemID, need, meta, compare)
    local price = meta.price
    return compare and not (issecretvalue and (issecretvalue(price) or issecretvalue(meta.batchQty)))
        and meta.hasExtendedCost ~= true and type(price) == "number" and price > 0
        and compare({ itemID = itemID, kind = "vendor", unit = "item", bundlePrice = meta.price,
            bundleSize = meta.batchQty, exactQuantity = true, itemLink = meta.link }, need)
end

local function ShouldQueueRestockBuy(meta, need, wallet, itemID, compare)
    if not meta or AuctionBeatsMerchant(itemID, need, meta, compare) then
        return false
    end
    if meta.isPurchasable then
        return true
    end
    local money = wallet and wallet.money or GetMoney()
    if CanAffordFullListedPurchase(meta, money, wallet) then
        return false
    end
    local qty = FV.ComputeRestockPurchaseQty(need, meta, money, nil, wallet)
    return qty > 0
end

-- ---------------------------------------------------------------------------
-- BUY QUEUE
-- ---------------------------------------------------------------------------

local function GetCarriedPurchaseCount(itemID)
    local flux = _G.Flux
    local getCount = flux and flux.Item and flux.Item.GetCount
        or C_Item and C_Item.GetItemCount or GetItemCount
    if getCount then return tonumber(getCount(itemID, false, false)) end
end

local function ClearBuyReceipts()
    buyState.awaitingNativePurchase = nil
    buyState.pendingReceipts = nil
    buyState.receiptDeadline = nil
end

local function TrackBuyReceipt(itemID, quantity)
    buyState.awaitingNativePurchase = true
    local receipts = buyState.pendingReceipts
    local count = receipts and receipts[itemID] or GetCarriedPurchaseCount(itemID)
    if not count then return end
    if not receipts then
        receipts = {}
        buyState.pendingReceipts = receipts
    end
    receipts[itemID] = count + quantity
    buyState.receiptDeadline = GetTime() + BUY_RECEIPT_WINDOW_SEC
end

local function HasPendingBuyReceipts()
    local receipts = buyState.pendingReceipts
    if not receipts then return false end
    if GetTime() < buyState.receiptDeadline then
        for itemID, expected in pairs(receipts) do
            local count = GetCarriedPurchaseCount(itemID)
            if count and count >= expected then receipts[itemID] = nil end
        end
        if next(receipts) then return true end
    end
    ClearBuyReceipts()
    -- A tier query can have cached the old count while the purchase was in flight.
    local tiers = Tiers()
    if tiers and tiers.InvalidateTierQueryCache then tiers.InvalidateTierQueryCache() end
    return false
end

local function PublicInteger(value, minimum, maximum)
    return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
        and value >= minimum and value <= (maximum or 2147483647) and value % 1 == 0
end

local function CurrentVendorGUID()
    local guid = UnitGUID and UnitGUID("npc")
    if not (issecretvalue and issecretvalue(guid)) and type(guid) == "string" and guid ~= "" then return guid end
end

local function OrdinaryPurchaseCopper(slot, quantity)
    local maxCopper = 4503599627370495
    local _, _, price, bundle, _, _, _, extended, currency, spell = GetMerchantSlotInfo(slot, true)
    if issecretvalue and (issecretvalue(extended) or issecretvalue(currency) or issecretvalue(spell)) then return end
    if extended ~= false or currency and currency ~= 0 or spell and spell ~= 0
        or not PublicInteger(price, 0, maxCopper) or not PublicInteger(bundle, 1) then return end
    if GetMerchantItemCostInfo and not PublicInteger(GetMerchantItemCostInfo(slot), 0, 0) then return end
    if price > maxCopper / quantity then return end
    local numerator = price * quantity
    -- Store the live quote only when it specifies an exact whole-copper charge.
    if numerator <= maxCopper and numerator % bundle == 0 then return numerator / bundle end
end

local function TrackOrdinaryPurchase(task, quantity)
    local purchases = buyState.costReceipts
    local claim = purchases and purchases[task.itemID]
    local flux = _G.Flux
    local ledger, transport = flux and flux.AcquisitionCosts, flux and flux.Disenchant
    if not (ledger and transport and transport.GetMaterialReceiptCounts and transport.GetMaterialBatchReceiptCounts
        and GetMerchantItemLink and GetServerTime) or InCombatLockdown and InCombatLockdown() then
        if claim then claim.invalid = true end
        return
    end

    local now, merchant, owner = GetTime(), CurrentVendorGUID(), ledger.GetCurrentOwner()
    local variant = ledger.GetIdentity(GetMerchantItemLink(task.slot))
    if claim and claim.deadline <= now then claim = nil end
    if claim and (claim.invalid or claim.variant ~= variant or claim.merchant ~= merchant or claim.owner ~= owner
        or claim.ledger ~= ledger or claim.transport ~= transport) then
        claim.invalid = true
        return
    end
    if not merchant or not owner or not variant or tonumber(variant:match("^item:(%d+)")) ~= task.itemID then return end
    if not claim then
        local all, exact = transport.GetMaterialReceiptCounts(task.itemID, variant)
        if not PublicInteger(all, 0) or not PublicInteger(exact, 0) or exact > all then return end
        claim = {itemID = task.itemID, variant = variant, merchant = merchant, owner = owner,
            ledger = ledger, transport = transport, beforeAll = all, beforeExact = exact, quantity = 0, copper = 0}
        if not purchases then
            purchases = {}
            buyState.costReceipts = purchases
        end
        purchases[task.itemID] = claim
    end
    local copper = OrdinaryPurchaseCopper(task.slot, quantity)
    claim.quantity = claim.quantity + quantity
    claim.copper = copper and claim.copper and claim.copper + copper or nil
    claim.deadline = now + BUY_RECEIPT_WINDOW_SEC
end

local function SettleOrdinaryPurchases(closing)
    local purchases = buyState.costReceipts
    if not purchases then return end
    local flux = _G.Flux
    local ledger, transport = flux and flux.AcquisitionCosts, flux and flux.Disenchant
    if not ledger or not transport or InCombatLockdown and InCombatLockdown() then
        buyState.costReceipts = nil
        return
    end
    local now, merchant, owner = GetTime(), CurrentVendorGUID(), ledger.GetCurrentOwner()
    local ready = {}
    for itemID, claim in pairs(purchases) do
        local changedMerchant = claim.merchant ~= merchant and (merchant ~= nil or not closing)
        if claim.invalid or claim.deadline <= now or changedMerchant or claim.owner ~= owner
            or claim.ledger ~= ledger or claim.transport ~= transport then
            purchases[itemID] = nil
        else
            ready[#ready + 1] = claim
        end
    end
    local amounts = #ready > 0 and transport.GetMaterialBatchReceiptCounts(ready)
    if amounts then
        for _, claim in ipairs(ready) do
            local counts = amounts[claim.itemID]
            local exact = counts and counts.variants[claim.variant]
            if exact then
                local gained, exactGained = counts.all - claim.beforeAll, exact - claim.beforeExact
                if gained ~= exactGained or gained < 0 or gained > claim.quantity then
                    purchases[claim.itemID] = nil
                elseif gained == claim.quantity then
                    purchases[claim.itemID] = nil
                    local id = ledger.NewTransactionID()
                    if id then
                        ledger.RecordAcquisition({id = id, owner = owner, identity = claim.variant, quantity = gained,
                            copper = claim.copper, at = GetServerTime(), source = "vendor",
                            market = "vendor:" .. claim.merchant, evidence = "carried-vendor-receipt", confirmed = true})
                    end
                end
            end
        end
    end
    if not next(purchases) then buyState.costReceipts = nil end
end

local function BuildBuyQueue(scope, passive)
    local index = FV.GetMerchantItemIndex(false)
    if not index or indexBuildPending then
        return nil
    end
    local entries = FV.GetRestockTargetItems and FV.GetRestockTargetItems({ merchantAware = true }) or {}
    local queue = {}
    local ListMod = List()
    local TiersMod = _G.FluxRestockTiers
    local wallet = { money = GetMoney(), currencies = {}, items = {} }
    local auction = _G.FluxAuctionRestock
    local compare = auction and auction.IsAuctionCheaperForVendor
    for _, entry in ipairs(entries) do
        if entry.isTierRestock and TiersMod then
            entry.bagCount = TiersMod.GetTierCount(entry.tierKind, index) or 0
            if entry.countBank then
                entry.bankCount = TiersMod.GetBankCountForKind(entry.tierKind, index) or 0
            end
        end
        local need = ListMod and ListMod.EntryNeed(entry) or 0
        local policy = Policy()
        if passive and policy and policy.IsPlannerRegistered() then
            local demand = entry.restockSource ~= "craftMaterial" and policy.DemandForEntry(entry)
            if not demand or not demand.passive then
                need = math.min(need, entry.craftNeed or entry.craftTarget or 0)
            end
        end
        if policy and policy.IsPlannerRegistered() then
            local itemID = entry.merchantItemID or entry.itemID
            local meta = itemID and index[itemID]
            if meta and meta.numAvailable and meta.numAvailable >= 0 then
                local reserved = policy.GetReservedSupply("vendor", itemID)
                if reserved > 0 then need = math.min(need, math.max(0, meta.numAvailable - reserved)) end
            end
        end
        if need > 0 and (not scope or not entry.isTierRestock and (scope[entry.itemID] or 0) > 0) then
            if entry.isTierRestock then
                -- Skip lower-tier-only vendors: never restock below threshold.
                if entry.vendorHasStock and entry.merchantSlot and entry.merchantItemID then
                    local meta = index[entry.merchantItemID]
                    if ShouldQueueRestockBuy(meta, need, wallet, entry.merchantItemID, compare) then
                        queue[#queue + 1] = {
                            itemID = entry.merchantItemID,
                            slot = entry.merchantSlot,
                            need = need,
                            meta = meta,
                            tierKind = entry.tierKind,
                        }
                    end
                end
            elseif entry.vendorSold and entry.itemID then
                local meta = index[entry.itemID]
                local baseNeed = math.max(0, (entry.craftBaseTarget or 0) - (entry.bagCount or 0)
                    - (entry.countBank and (entry.bankCount or 0) or 0))
                if entry.craftUnitsPerItem and entry.craftUnitsPerItem > 1 then
                    need = math.ceil(need / entry.craftUnitsPerItem)
                    baseNeed = math.ceil(baseNeed / entry.craftUnitsPerItem)
                end
                if entry.craftVendorLimit ~= nil and meta and ResolveUnitPrice(meta) > entry.craftVendorLimit then
                    need = scope and 0 or math.min(need, baseNeed)
                end
                if scope then need = math.min(need, scope[entry.itemID] or 0) end
                if need > 0 and ShouldQueueRestockBuy(meta, need, wallet, entry.itemID, compare) then
                    queue[#queue + 1] = {
                        itemID = entry.itemID,
                        slot = meta.slot,
                        need = need,
                        meta = meta,
                        craftVendorLimit = entry.craftVendorLimit,
                        craftBaseNeed = scope and 0 or baseNeed,
                    }
                end
            end
        end
    end
    return queue
end

local function RunRequestedCraftMaterials()
    if not buyState.craftMaterialsRequested or not IsMerchantOpen() or indexBuildPending
        or FV.IsAuctionFollowupBusy() then return end
    local policy = LogisticsPolicy()
    if not policy or not policy.BuyVendorRequirements then
        buyState.craftMaterialsRequested = nil
        return
    end
    if policy.IsWorkflowBusy and policy.IsWorkflowBusy() then return end
    buyState.craftMaterialsRequested = nil
    local started, reason = policy.BuyVendorRequirements()
    if not started and reason and policy.Report then policy.Report(reason) end
end

local function FinishBuySession()
    local wasManual = buyState.manual
    local boughtAny = buyState.boughtAny
    local rejectedFollowup = buyState.followupOnly and not buyState.followupIssued
    local flushAfter = buyState.flushUIAfterBuy
    buyState.active = false
    buyState.manual = false
    buyState.queue = nil
    buyState.passes = 0
    buyState.flushUIAfterBuy = nil
    buyState.followupOnly = nil
    if boughtAny then
        local TiersMod = Tiers()
        if TiersMod and TiersMod.InvalidateTierQueryCache then
            pcall(TiersMod.InvalidateTierQueryCache)
        end
        local nc = _G.FluxNCItemDetection
        if nc then
            if nc.InvalidateFoodWaterCache then nc.InvalidateFoodWaterCache() end
            if nc.ScheduleFoodWaterUpdate then
                nc.ScheduleFoodWaterUpdate({ changeKind = "identityChanged", force = true })
            end
        end
    end
    if flushAfter or wasManual or boughtAny then
        FlushVendorTierUI()
    else
        local ui = MUI()
        if ui and IsMerchantOpen() then
            if ui.MarkRestockSettingsDirty then ui.MarkRestockSettingsDirty() end
            if ui.ScheduleMerchantUpdate then ui.ScheduleMerchantUpdate("data") end
        end
    end
    if not batchState.active and buyState.boughtAny and wasManual then
        buyState.boughtAny = false
    end
    if rejectedFollowup then
        local auction = _G.FluxAuctionRestock
        local followup = auction and auction.Followup
        if followup and followup.OwnerRejected then followup.OwnerRejected("vendor") end
    end
    if buyState.craftMaterialsRequested then After(0, RunRequestedCraftMaterials) end
end

local function RunBuyPass()
    if not buyState.active then
        return
    end
    if not IsMerchantOpen() then
        FinishBuySession()
        return
    end
    buyState.passes = buyState.passes + 1
    if buyState.passes > 40 then
        FinishBuySession()
        return
    end
    local queue = buyState.queue
    if not queue or #queue == 0 then
        FinishBuySession()
        return
    end

    local inv = Inv()
    local auction = _G.FluxAuctionRestock
    local compare = auction and auction.IsAuctionCheaperForVendor
    local calls = 0
    local wallet = {
        money = GetMoney(),
        currencies = {},
        items = {},
    }
    local i = 1
    while i <= #queue and calls < BUY_CALLS_PER_PASS do
        local task = queue[i]
        -- Queued slots can change identity even after the index has refreshed.
        if task.need <= 0 or not task.meta
            or ResolveMerchantSlotItemID(task.slot) ~= task.itemID then
            table.remove(queue, i)
        else
            local meta, liveCompare = task.meta, compare
            if task.craftVendorLimit ~= nil or compare then
                local _, _, price, batchQty, stock, _, _, extended = GetMerchantSlotInfo(task.slot)
                if issecretvalue and (issecretvalue(price) or issecretvalue(batchQty) or issecretvalue(extended)) then
                    price, batchQty, extended = nil, nil, nil
                end
                local unit = tonumber(price) and tonumber(batchQty) and batchQty > 0 and price / batchQty
                if not unit then liveCompare = nil end
                if task.craftVendorLimit ~= nil and (not unit or extended or unit > task.craftVendorLimit) then
                    task.need = math.min(task.need, task.craftBaseNeed or 0)
                end
                if unit then meta.price, meta.batchQty, meta.unitPrice = price, batchQty, unit end
                if extended ~= nil then meta.hasExtendedCost = extended == true end
                if task.craftVendorLimit ~= nil and tonumber(stock) then meta.numAvailable = stock end
            end
            local buyQty, received = FV.ComputeRestockPurchaseQty(
                task.need, meta, wallet.money, task.itemID, wallet)
            if buyQty <= 0 or AuctionBeatsMerchant(task.itemID, task.need, meta, liveCompare)
                or received < task.need and AuctionBeatsMerchant(task.itemID, received, meta, liveCompare) then
                table.remove(queue, i)
            else
                if buyState.followupOnly then buyState.followupIssued = true end
                TrackBuyReceipt(task.itemID, received)
                TrackOrdinaryPurchase(task, received)
                BuyMerchantItem(task.slot, buyQty)
                -- Reserve finite stock across purchases sharing this index entry.
                if task.meta.numAvailable and task.meta.numAvailable > 0 then
                    task.meta.numAvailable = math.max(0, task.meta.numAvailable - received)
                end
                DeductPurchaseFromWallet(wallet, task.meta, received)
                local unitPrice = ResolveUnitPrice(task.meta)
                FV.AddBatchCopper(-math.floor(unitPrice * received + 0.5))
                task.need = task.need - received
                if task.craftBaseNeed then task.craftBaseNeed = math.max(0, task.craftBaseNeed - received) end
                buyState.boughtAny = true
                calls = calls + 1
                if inv then inv.NotifyAutomationPulse(0.5) end
                if task.need <= 0 then
                    table.remove(queue, i)
                end
            end
        end
    end

    if #queue == 0 then
        FinishBuySession()
    end
    -- Otherwise the next merchant bag pulse continues the queue.
end

local function StartBuySession(manual, followupOnly)
    local policy = Policy()
    -- The merchant toggle controls native auto buys. Activity mode controls
    -- automatic planner orders. Live ownership still prevents overlapping work.
    if policy and policy.IsPlannerRegistered() and policy.IsWorkflowBusy("vendor") then
        return false
    end
    if not IsMerchantOpen() then
        return false
    end
    if buyState.active or HasPendingBuyReceipts() then
        return true
    end
    if not manual and not followupOnly then
        if not Settings().autoRestock then return false end
        local sj = SellJunk()
        if sj and sj.IsSelling and sj.IsSelling() then
            buyState.deferredBuy = buyState.deferredBuy or "auto"
            return true
        end
    end
    -- Index not ready yet: arm pending start and kick a build if needed.
    if indexBuildPending or not merchantIndex then
        local wasPending = buyState.pendingStart ~= nil
        buyState.pendingStart = manual and "manual" or "auto"
        buyState.pendingFollowup = followupOnly == true and (not wasPending or buyState.pendingFollowup == true)
        if not merchantIndex and not indexBuildPending then
            FV.GetMerchantItemIndex(false)
        end
        return true
    end
    local scope
    if followupOnly then
        local auction = _G.FluxAuctionRestock
        local followup = auction and auction.Followup
        scope = followup and followup.GetVendorTargets and followup.GetVendorTargets() or {}
    end
    local queue = BuildBuyQueue(scope, not manual and not followupOnly)
    if not queue or #queue == 0 then
        return false
    end
    buyState.active = true
    buyState.manual = manual == true
    buyState.queue = queue
    buyState.passes = 0
    buyState.boughtAny = false
    buyState.followupOnly, buyState.followupIssued = followupOnly == true, false
    RunBuyPass()
    if followupOnly and not buyState.active and not buyState.followupIssued then return false end
    return true
end

local function ResumeVendorBuy(manual)
    buyState.deferredBuy = nil
    buyState.flushUIAfterBuy = true
    if not StartBuySession(manual) then
        buyState.flushUIAfterBuy = nil
        FlushVendorTierUI()
        FinishBatch()
    end
end

function Buy.OnIndexReady(mode)
    local ui = MUI()
    if ui and IsMerchantOpen() then
        if ui.ScheduleMerchantUpdate then
            ui.ScheduleMerchantUpdate(mode or "data")
        elseif ui.UpdateMerchantUI then
            ui.UpdateMerchantUI(mode or "data")
        end
    end
    if _G.FluxRestockPanel_IsActive and _G.FluxRestockPanel_IsActive()
        and _G.FluxRestockPanel_RefreshMerchantAvailability then
        pcall(_G.FluxRestockPanel_RefreshMerchantAvailability)
    end
    if buyState.pendingStart then
        local mode = buyState.pendingStart
        local followupOnly = buyState.pendingFollowup
        buyState.pendingStart = nil
        buyState.pendingFollowup = nil
        local started = StartBuySession(mode == "manual", followupOnly)
        if followupOnly and started == false then
            local auction = _G.FluxAuctionRestock
            local followup = auction and auction.Followup
            if followup and followup.OwnerRejected then followup.OwnerRejected("vendor") end
        end
    end
    local auction = _G.FluxAuctionRestock
    local followup = auction and auction.Followup
    if followup and followup.Refresh then followup.Refresh() end
    if buyState.craftMaterialsRequested then After(0, RunRequestedCraftMaterials) end
end

function FV.IsRestockBuyActive()
    return buyState.active
end
function FV.IsAuctionFollowupBusy()
    if buyState.receiptDeadline and GetTime() >= buyState.receiptDeadline then
        HasPendingBuyReceipts()
    end
    local junk = SellJunk()
    return buyState.active or buyState.pendingStart or buyState.deferredBuy or buyState.awaitingNativePurchase
        or buyState.autoStarting or merchantAutoBatchPending or (junk and junk.IsSelling and junk.IsSelling()) or false
end

function FV.DoAuctionFollowup(manual)
    if not IsMerchantOpen() then return false end
    if InCombatLockdown and InCombatLockdown() then return false end
    -- Never replace an ordinary auto/manual queue or reserve its stock twice.
    -- Followup retains a request and retries its remaining goals after it settles.
    if FV.IsAuctionFollowupBusy() then return "busy" end
    return StartBuySession(manual == true, true)
end
function FV.CanAuctionFollowup()
    if not IsMerchantOpen() or indexBuildPending then return false end
    local auction = _G.FluxAuctionRestock
    local followup = auction and auction.Followup
    local targets = followup and followup.GetVendorTargets and followup.GetVendorTargets() or {}
    if not next(targets) then return false end
    local queue = BuildBuyQueue(targets)
    return queue ~= nil and #queue > 0
end

function FV.IsVendorBurstActive()
    if vendorOpenStormActive then
        return true
    end
    local inv = Inv()
    if inv and inv.IsAutomationQuiet() then
        return true
    end
    return buyState.active or (FV.IsJunkSellActive and FV.IsJunkSellActive()) or false
end

local function NotifyVendorOpenStormSettled()
    local ui = MUI()
    if ui and ui.OnVendorOpenStormSettled then
        pcall(ui.OnVendorOpenStormSettled)
    end
    if MerchantFrame and MerchantFrame.IsShown and MerchantFrame:IsShown() and MerchantFrame_UpdateMerchantInfo then
        After(0, function()
            if IsMerchantOpen() then
                pcall(MerchantFrame_UpdateMerchantInfo)
            end
        end)
    end
end

local function BeginVendorOpenStorm()
    vendorOpenStormGen = vendorOpenStormGen + 1
    vendorOpenStormActive = true
    local gen = vendorOpenStormGen
    After(VENDOR_OPEN_STORM_SEC, function()
        if gen ~= vendorOpenStormGen then
            return
        end
        vendorOpenStormActive = false
        NotifyVendorOpenStormSettled()
    end)
end

local function CancelVendorOpenStorm()
    vendorOpenStormGen = vendorOpenStormGen + 1
    vendorOpenStormActive = false
end

function FV.SupportsExactLogisticsVendorQuantity()
    return type(BuyMerchantItem) == "function"
end

-- Only live, ordinary gold offers enter a FluxLogistics plan. The merchant
-- index locates the item; the slot is reread immediately before each action.
function FV.GetLogisticsOffer(itemID)
    if not IsMerchantOpen() or indexBuildPending or not merchantIndex then return nil end
    local vendor = UnitGUID and UnitGUID("npc")
    local meta = merchantIndex[itemID]
    if not vendor or issecretvalue and issecretvalue(vendor)
        or not meta or ResolveMerchantSlotItemID(meta.slot) ~= itemID then return nil end
    local _, _, price, bundle, stock, purchasable, _, extended = GetMerchantSlotInfo(meta.slot)
    if extended or purchasable ~= true or type(price) ~= "number" or price < 0 or price ~= math.floor(price)
        or type(bundle) ~= "number" or bundle < 1 or bundle ~= math.floor(bundle)
        or type(stock) ~= "number" or stock == 0 then return nil end
    local location = "vendor:" .. vendor
    local link = GetMerchantItemLink and GetMerchantItemLink(meta.slot)
    if issecretvalue and issecretvalue(link) or type(link) ~= "string" then link = nil end
    return {
        offerId = location .. ":" .. itemID, kind = "vendor", itemID = itemID, itemLink = link, slot = meta.slot,
        locationKey = location, marketContext = location, observedAt = GetTime and GetTime(),
        revision = table.concat({ location, meta.slot, price, bundle, stock }, "/"),
        qualified = true, unit = "item", bundleSize = bundle, bundlePrice = price,
        exactQuantity = FV.SupportsExactLogisticsVendorQuantity() or nil,
        maxPurchaseUnits = meta.maxStack,
        availableUnits = stock >= 0 and stock or nil,
    }
end

function FV.AllowsLogisticsAutomaticPurchase()
    return Settings().autoRestock == true and not merchantAutoBatchShiftSkipped
        and not (IsShiftKeyDown and IsShiftKeyDown())
end

function FV.BuyForLogistics(offer, requested, validate)
    local policy = Policy()
    if not policy then return false end
    local current = FV.GetLogisticsOffer(offer.itemID)
    if not current or not current.exactQuantity or current.offerId ~= offer.offerId
        or current.bundleSize ~= offer.bundleSize or current.bundlePrice ~= offer.bundlePrice
        or current.itemLink ~= offer.itemLink then
        return false, policy.Text.changed
    end
    local meta = merchantIndex[offer.itemID]
    local quantity = math.min(requested, meta.maxStack, current.availableUnits or requested)
    -- Ordinary gold prices are quoted per displayed stack. BuyMerchantItem
    -- takes a physical quantity, and the budget must cover whole copper.
    local price = math.ceil(quantity * current.bundlePrice / current.bundleSize)
    if quantity <= 0 or price > GetMoney() or not validate(offer, quantity, price) then
        return false, policy.Text.declined
    end
    -- The owner API takes physical units. A single action issues at most one
    -- capped native stack and the planner waits for a confirmed inventory delta.
    BuyMerchantItem(current.slot, quantity)
    local inv = Inv()
    if inv and inv.NotifyAutomationPulse then inv.NotifyAutomationPulse(0.5) end
    return true, nil, quantity
end

function FV.DoRestockManual()
    if not IsMerchantOpen() then return false end
    local policy = LogisticsPolicy()
    if policy and policy.CanBuyVendorRequirements and policy.CanBuyVendorRequirements() then
        buyState.craftMaterialsRequested = true
    end
    local TiersMod = Tiers()
    -- Re-detect vendor tier bumps using bag-owned (not vendor Best) so pending sell arms.
    if TiersMod and TiersMod.ApplyVendorTierUpgrades and merchantIndex then
        if TiersMod.WarmMerchantTierItems then
            pcall(TiersMod.WarmMerchantTierItems, merchantIndex, { sync = true })
        end
        pcall(TiersMod.ApplyVendorTierUpgrades, merchantIndex)
    end
    -- Wait for inferior publish so Food_A is marked before sell/buy.
    if TiersMod and TiersMod.IsInferiorPassComplete and not TiersMod.IsInferiorPassComplete() then
        if TiersMod.EnsureInferiorMarksForVendor then
            pcall(TiersMod.EnsureInferiorMarksForVendor, merchantIndex)
        end
        restockManualRetryGen = restockManualRetryGen + 1
        local myGen = restockManualRetryGen
        local attempt = 0
        local function retry()
            if myGen ~= restockManualRetryGen or not IsMerchantOpen() then
                return
            end
            attempt = attempt + 1
            if TiersMod.IsInferiorPassComplete and not TiersMod.IsInferiorPassComplete()
                and attempt < RESTOCK_MANUAL_RETRY_MAX then
                if TiersMod.EnsureInferiorMarksForVendor then
                    pcall(TiersMod.EnsureInferiorMarksForVendor, merchantIndex)
                end
                After(0.12, retry)
                return
            end
            FV.DoRestockManual()
        end
        After(0.12, retry)
        return true
    end

    BeginBatch()
    buyState.flushUIAfterBuy = true
    local sj = SellJunk()
    local selling = false
    if TrySellVendorUpgradeInferior(true) then
        selling = sj and sj.IsSelling and sj.IsSelling() or false
        if selling then
            restockPendingSellAttempts = 0
            buyState.deferredBuy = "manual"
            return true
        end
        -- Start returned true but finished immediately — treat as not selling.
        if sj and sj.IsSelling and sj.IsSelling() then
            restockPendingSellAttempts = 0
            buyState.deferredBuy = "manual"
            return true
        end
    end
    -- Pending upgrade sell still armed: do not buy until old kind stock is gone or cleared.
    local pending = GetPendingVendorUpgradeKinds()
    if pending and next(pending) then
        ClearPendingIfNoInferiorLeft(pending)
        pending = GetPendingVendorUpgradeKinds()
    end
    if pending and next(pending) then
        restockPendingSellAttempts = restockPendingSellAttempts + 1
        if restockPendingSellAttempts <= RESTOCK_MANUAL_RETRY_MAX then
            buyState.deferredBuy = "manual"
            restockManualRetryGen = restockManualRetryGen + 1
            local myGen = restockManualRetryGen
            After(0.15, function()
                if myGen ~= restockManualRetryGen or not IsMerchantOpen() then
                    return
                end
                buyState.deferredBuy = nil
                FV.DoRestockManual()
            end)
            return true
        end
        if Tiers() and Tiers().ClearPendingVendorUpgradeKinds then
            Tiers().ClearPendingVendorUpgradeKinds(pending)
        end
        restockPendingSellAttempts = 0
    else
        restockPendingSellAttempts = 0
    end
    local started = StartBuySession(true)
    if not started then
        FinishBatch()
        FlushVendorTierUI()
    end
    if buyState.craftMaterialsRequested then
        After(0, RunRequestedCraftMaterials)
        return true
    end
    return started
end

function FV.TriggerAutoRestock()
    if not IsMerchantOpen() then return end
    if not Settings().autoRestock then return end
    StartBuySession(false)
end

--- Repair + sell junk on the first open tick (no index / WarmMerchant wait).
local function StartFastAutoVendorActions()
    if merchantAutoBatchShiftSkipped or not IsMerchantOpen() then
        return
    end
    local settings = Settings()
    if not (settings.autoRepair or settings.autoSellGray or settings.autoRestock) then
        return
    end

    if not batchState.active then
        BeginBatch()
    end

    if settings.autoRepair and FV.TriggerAutoRepair then
        fastAutoRepairStarted = true
        FV.TriggerAutoRepair()
    end

    if settings.autoSellGray and FV.TrySellJunkItems then
        FV.TrySellJunkItems()
        fastAutoSellStarted = true
        local sj = SellJunk()
        local selling = sj and sj.IsSelling and sj.IsSelling() or false
        if selling then
            junkSellWasActive = true
        end
        if settings.autoRestock then
            buyState.deferredBuy = buyState.deferredBuy or "auto"
            buyState.flushUIAfterBuy = true
        end
        return
    end

    if settings.autoRestock then
        -- Index may not be ready yet; batch / deferred buy starts it after index.
        buyState.deferredBuy = buyState.deferredBuy or "auto"
        buyState.flushUIAfterBuy = true
    else
        -- Repair-only (sell already returned above when enabled).
        FinishBatch()
    end
end

function FV.RunAutoVendorBatch()
    if not IsMerchantOpen() then return end
    local settings = Settings()
    local TiersMod = Tiers()
    -- Prefer live pending kinds; Peek returns { any, kinds }.
    local upgradeSession = TiersMod and TiersMod.PeekVendorUpgradeSession and TiersMod.PeekVendorUpgradeSession()
    local upgraded = (upgradeSession and upgradeSession.any)
        or (TiersMod and TiersMod.HasPendingVendorUpgradeRestock and TiersMod.HasPendingVendorUpgradeRestock())

    -- Only block on inferior publish when an upgrade sell is pending.
    if upgraded and TiersMod and TiersMod.IsInferiorPassComplete
        and not TiersMod.IsInferiorPassComplete() then
        autoBatchInferiorWait = (autoBatchInferiorWait or 0) + 1
        if autoBatchInferiorWait <= TIER_UPGRADE_RETRY_MAX then
            if TiersMod.EnsureInferiorMarksForVendor then
                pcall(TiersMod.EnsureInferiorMarksForVendor, merchantIndex)
            end
            After(0.15, function()
                if IsMerchantOpen() then
                    FV.RunAutoVendorBatch()
                end
            end)
            return
        end
        autoBatchInferiorWait = 0
    else
        autoBatchInferiorWait = 0
    end

    if not batchState.active then
        BeginBatch()
    end
    -- Repair already handled in StartFastAutoVendorActions when possible.
    if settings.autoRepair and FV.TriggerAutoRepair and not fastAutoRepairStarted then
        fastAutoRepairStarted = true
        FV.TriggerAutoRepair()
    end

    local function runSellAndBuy()
        buyState.autoStarting = nil
        if not IsMerchantOpen() then
            return
        end
        local sj = SellJunk()
        local selling = sj and sj.IsSelling and sj.IsSelling() or false

        if upgraded and settings.autoRestock and TrySellVendorUpgradeInferior(true) then
            selling = sj and sj.IsSelling and sj.IsSelling() or false
            if selling then
                buyState.deferredBuy = buyState.deferredBuy or "auto"
                buyState.flushUIAfterBuy = true
                if settings.autoSellGray and not fastAutoSellStarted then
                    buyState.deferredSellAllJunk = true
                end
                return
            end
        elseif upgraded and settings.autoSellGray and not settings.autoRestock
            and TrySellVendorUpgradeInferior(true) then
            buyState.flushUIAfterBuy = true
            return
        end

        -- Regular junk sell: only if fast path did not already start it.
        if settings.autoSellGray and FV.TrySellJunkItems and not fastAutoSellStarted then
            if sj and sj.HasRemaining and sj.HasRemaining("all") then
                FV.TrySellJunkItems()
                selling = sj.IsSelling and sj.IsSelling() or false
            end
        elseif fastAutoSellStarted then
            selling = sj and sj.IsSelling and sj.IsSelling() or false
        end

        if settings.autoRestock then
            if selling then
                buyState.deferredBuy = buyState.deferredBuy or "auto"
                buyState.flushUIAfterBuy = true
            else
                ResumeVendorBuy(buyState.deferredBuy == "manual")
            end
        end
    end

    if settings.autoSellGray or settings.autoRestock or upgraded then
        buyState.autoStarting = true
        After(0, runSellAndBuy)
    else
        FinishBatch()
    end
end

-- ---------------------------------------------------------------------------
-- MERCHANT SESSION EVENTS
-- ---------------------------------------------------------------------------

local merchantUpdateTimer = nil
local merchantUpdateDebounceGen = 0

local function OnMerchantPulse()
    if not IsMerchantOpen() then return end
    SettleOrdinaryPurchases()
    if buyState.pendingReceipts then
        HasPendingBuyReceipts()
    else
        buyState.awaitingNativePurchase = nil
    end
    local ui = MUI()
    if ui and ui.MarkVendorBagPulseStart then
        ui.MarkVendorBagPulseStart()
    end
    local sj = SellJunk()
    local stillSelling = false
    if sj and sj.ContinueIfNeeded then
        stillSelling = sj.ContinueIfNeeded()
    end
    if junkSellWasActive and not stillSelling then
        FlushEbsButtonIdentityRefresh()
    end
    junkSellWasActive = stillSelling
    if not stillSelling then
        if buyState.deferredSellAllJunk then
            buyState.deferredSellAllJunk = nil
            local settings = Settings()
            if settings.autoSellGray and FV.TrySellJunkItems and sj and sj.HasRemaining
                and sj.HasRemaining("all") then
                FV.TrySellJunkItems()
                if sj.IsSelling and sj.IsSelling() then
                    junkSellWasActive = true
                end
            end
        end
        local deferredBuy = buyState.deferredBuy
        -- The initial index-ready batch owns the automatic buy until it starts.
        if deferredBuy and (deferredBuy == "manual" or not merchantAutoBatchPending)
            and not (sj and sj.IsSelling and sj.IsSelling()) then
            ResumeVendorBuy(deferredBuy == "manual")
        end
    end
    if buyState.active then
        RunBuyPass()
    end
    if buyState.craftMaterialsRequested then After(0, RunRequestedCraftMaterials) end
    if ui and ui.MarkVendorBagPulseDone then
        ui.MarkVendorBagPulseDone()
    end
    if IsAutomationRunning() then
        return
    end
    local inv = Inv()
    if inv and inv.IsAutomationQuiet and inv.IsAutomationQuiet() then
        SchedulePostBurstMerchantUI()
        return
    end
    local VSR = _G.FluxVendorSessionRefresh
    if VSR and VSR.RequestVendorRefresh then
        VSR.RequestVendorRefresh({ junk = true, restockData = true })
    elseif ui then
        if ui.ScheduleJunkUIRefresh then ui.ScheduleJunkUIRefresh(false) end
        if ui.ScheduleMerchantUpdate then ui.ScheduleMerchantUpdate("data") end
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("MERCHANT_SHOW")
frame:RegisterEvent("MERCHANT_UPDATE")
frame:RegisterEvent("MERCHANT_CLOSED")
pcall(function() frame:RegisterEvent("UI_ERROR_MESSAGE") end)

frame:SetScript("OnEvent", function(_, event, arg1, arg2)
    if event == "MERCHANT_SHOW" then
        if not vendorVisit then
            vendorVisit = { spent = 0 }
            ObserveVendorSpend()
            frame:RegisterEvent("PLAYER_MONEY")
        end
        local inv = Inv()
        if inv and inv.SetMerchantOpen then
            inv.SetMerchantOpen(true)
        end
        frame:RegisterEvent("BAG_UPDATE_DELAYED")
        BeginVendorOpenStorm()
        local VSR = _G.FluxVendorSessionRefresh
        if VSR and VSR.BeginVendorSession then
            VSR.BeginVendorSession()
        end
        FV.EnsureSettings()
        fastAutoSellStarted = false
        fastAutoRepairStarted = false
        deferredTierPassGen = deferredTierPassGen + 1
        if NeedsMerchantIndexOnOpen() then
            FV.InvalidateMerchantIndex()
        end
        merchantAutoBatchPending = NeedsAutoVendorBatchAfterIndex()
        merchantAutoBatchShiftSkipped = IsShiftKeyDown and IsShiftKeyDown() or false
        if merchantAutoBatchShiftSkipped then
            merchantAutoBatchPending = false
        end
        After(0, function()
            if not IsMerchantOpen() then
                return
            end
            local ui = MUI()
            local layoutMode = NeedsVendorAutomation() and "full" or "idle"
            if ui and ui.RunPipelineLayout then
                ui.RunPipelineLayout(layoutMode)
            elseif ui and ui.UpdateMerchantUI then
                ui.UpdateMerchantUI("layout")
            end
            -- Sell/repair first tick — do not wait for index or WarmMerchant.
            if not merchantAutoBatchShiftSkipped then
                StartFastAutoVendorActions()
            end
            if NeedsMerchantIndexOnOpen() then
                After(0, function()
                    if IsMerchantOpen() then
                        FV.GetMerchantItemIndex(false)
                    end
                end)
            else
                merchantAutoBatchPending = false
            end
        end)
        return
    end

    if event == "PLAYER_MONEY" then
        ObserveVendorSpend()
        return
    end

    if event == "MERCHANT_UPDATE" then
        if not IsMerchantOpen() then return end
        if merchantUpdateTimer then return end
        merchantUpdateTimer = true
        merchantUpdateDebounceGen = merchantUpdateDebounceGen + 1
        local myGen = merchantUpdateDebounceGen
        After(0.25, function()
            if myGen ~= merchantUpdateDebounceGen then
                return
            end
            merchantUpdateTimer = nil
            if IsMerchantOpen() then
                FV.GetMerchantItemIndex(true)
                local ui = MUI()
                if ui and ui.ScheduleMerchantUpdate then
                    ui.ScheduleMerchantUpdate("data")
                end
            end
        end)
        return
    end

    if event == "MERCHANT_CLOSED" then
        SettleOrdinaryPurchases(true)
        if vendorVisit then
            ObserveVendorSpend()
            frame:UnregisterEvent("PLAYER_MONEY")
        end
        local inv = Inv()
        if inv and inv.SetMerchantOpen then
            inv.SetMerchantOpen(false)
        end
        frame:UnregisterEvent("BAG_UPDATE_DELAYED")
        CancelVendorOpenStorm()
        merchantUpdateDebounceGen = merchantUpdateDebounceGen + 1
        merchantUpdateTimer = nil
        indexGeneration = indexGeneration + 1
        indexBuildPending = false
        CancelPostBurstMerchantUI()
        tierUpgradeRetryGen = tierUpgradeRetryGen + 1
        tierUpgradeRetryCount = 0
        local VSR = _G.FluxVendorSessionRefresh
        if VSR and VSR.EndVendorSession then
            VSR.EndVendorSession()
        end
        local TiersMod = Tiers()
        if TiersMod and TiersMod.CancelBackgroundWork then
            pcall(TiersMod.CancelBackgroundWork)
        elseif TiersMod and TiersMod.CancelPendingRecompute then
            pcall(TiersMod.CancelPendingRecompute)
        end
        if TiersMod and TiersMod.ClearMerchantWarmSet then
            pcall(TiersMod.ClearMerchantWarmSet)
        end
        if TiersMod and TiersMod.ClearVendorInferiorSnapshot then
            pcall(TiersMod.ClearVendorInferiorSnapshot)
        end
        merchantAutoBatchPending = false
        merchantAutoBatchShiftSkipped = false
        fastAutoSellStarted = false
        fastAutoRepairStarted = false
        deferredTierPassGen = deferredTierPassGen + 1
        junkSellWasActive = false
        local sj = SellJunk()
        if sj and sj.OnMerchantClosed then
            sj.OnMerchantClosed()
        end
        buyState.active = false
        buyState.queue = nil
        buyState.deferredBuy = nil
        buyState.deferredSellAllJunk = nil
        buyState.pendingStart = nil
        buyState.pendingFollowup = nil
        ClearBuyReceipts()
        buyState.costReceipts = nil
        buyState.autoStarting = nil
        buyState.craftMaterialsRequested = nil
        FV.InvalidateMerchantIndex()
        PublishMerchantObservation()
        FinishBatch()
        vendorVisit = nil
        local ui = MUI()
        if ui and ui.OnMerchantClosed then
            ui.OnMerchantClosed()
        end
        FlushEbsButtonIdentityRefresh()
        -- Only repaint junk overlays if bag frames are actually shown.
        local bagsVisible = false
        if _G.ContainerFrameCombinedBags and _G.ContainerFrameCombinedBags:IsShown() then
            bagsVisible = true
        else
            local i = 1
            local frame = _G["ContainerFrame" .. i]
            while frame do
                if frame:IsShown() then
                    bagsVisible = true
                    break
                end
                i = i + 1
                frame = _G["ContainerFrame" .. i]
            end
        end
        local overlay = _G.FluxJunkOverlay
        if overlay and overlay.CancelInferiorRepaintBurst then
            pcall(overlay.CancelInferiorRepaintBurst)
        end
        if bagsVisible then
            RefreshJunkOverlaysAfterInferior()
            if overlay and overlay.FlushDeferredPaint then
                pcall(overlay.FlushDeferredPaint, true)
            end
        end
        return
    end

    if event == "BAG_UPDATE_DELAYED" then
        if IsMerchantOpen() then
            OnMerchantPulse()
        end
        return
    end

    if event == "UI_ERROR_MESSAGE" then
        -- Bag full / too many of item: stop buying.
        local msg = tostring(arg2 or arg1 or "")
        if (buyState.active or buyState.awaitingNativePurchase) and (msg == ERR_INV_FULL or msg == ERR_ITEM_MAX_COUNT) then
            ClearBuyReceipts()
            buyState.costReceipts = nil
            buyState.craftMaterialsRequested = nil
            if buyState.active then FinishBuySession() end
        end
        -- Merchant sell flood: back off and retry remaining junk.
        local sj = SellJunk()
        local selling = (sj and sj.IsSelling and sj.IsSelling())
            or (FV.IsJunkSellActive and FV.IsJunkSellActive())
        if selling then
            local busy = (ERR_OBJECT_IS_BUSY and msg == ERR_OBJECT_IS_BUSY)
                or (type(msg) == "string" and msg:lower():find("busy", 1, true))
            if busy then
                if sj and sj.OnMerchantBusy then
                    sj.OnMerchantBusy()
                elseif FV.OnJunkSellBusy then
                    FV.OnJunkSellBusy()
                end
            end
        end
        return
    end
end)

-- ---------------------------------------------------------------------------
-- COMPAT: FluxVendorOpenPipeline (kept UI files poke it defensively)
-- ---------------------------------------------------------------------------

FluxVendorOpenPipeline = {
    IsVendorStormSilenceActive = function() return vendorOpenStormActive end,
    IsBusy = function() return vendorOpenStormActive end,
    IsVendorOpenBurstActive = function() return FV.IsVendorBurstActive() end,
    WhenPostOpenSettled = function(fn)
        if type(fn) ~= "function" then
            return
        end
        if not vendorOpenStormActive then
            After(0, fn)
            return
        end
        After(VENDOR_OPEN_STORM_SEC, fn)
    end,
    WhenReady = function(_, fn)
        if type(fn) == "function" then
            After(0, fn)
        end
    end,
    OnMerchantShow = function() end,
    EnqueueOpen = function() end,
    RunPhaseLayout = function()
        local ui = MUI()
        if ui and ui.RunPipelineLayout then
            ui.RunPipelineLayout(NeedsVendorAutomation() and "full" or "idle")
        elseif ui and ui.UpdateMerchantUI then
            ui.UpdateMerchantUI("layout")
        end
    end,
    RequestFullTierScan = function(_, doneCb)
        if type(doneCb) == "function" then doneCb() end
    end,
}

_G.FluxVendorBuy = Buy
_G.FluxVendorOpenPipeline = FluxVendorOpenPipeline
return Buy
