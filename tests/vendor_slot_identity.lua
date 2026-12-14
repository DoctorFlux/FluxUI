-- Production merchant index/queue replay. Native purchases and timing are modeled.
local source, measure = "Inventory/Restock/Vendor/FluxVendorBuy.lua", false
local stockOnly, identityOnly, batchingOnly, receiptOnly = false, false, false, false
for i, value in ipairs(arg or {}) do
    if value == "--source" then source = assert(arg[i + 1]) end
    if value == "--measure" then measure = true end
    if value == "--stock-only" then stockOnly = true end
    if value == "--identity-only" then identityOnly = true end
    if value == "--batching-only" then batchingOnly = true end
    if value == "--receipt-only" then receiptOnly = true end
end
assert((stockOnly and 1 or 0) + (identityOnly and 1 or 0) + (batchingOnly and 1 or 0)
    + (receiptOnly and 1 or 0) <= 1,
    "choose one focused scenario group")
local checks, failures = 0, 0
local function check(value, label)
    checks = checks + 1
    if not value then failures = failures + 1; print("FAIL " .. label) end
end
local function boot(modern, links, size, tier, opts)
    opts = opts or {}
    local tierSlot = opts.tierSlot or 9
    local h = { now = 0, frames = {}, timers = {}, shop = {}, bags = {}, calls = {},
        money = 100000, wrong = 0, missing = 0, wrongCost = 0, idReads = 0, linkReads = 0,
        pulses = 0, merchant = true, open = false, reported = {}, size = size,
        rejected = 0, accounted = 0, infoReads = 0, tokens = opts.tokens or 0 }
    h.money = opts.money or h.money
    h.bags[100001] = opts.initialCarried
    for i = 1, size do h.shop[i] = { id = 100000 + i, price = opts.price or 5,
        stock = opts.stock, pack = opts.pack or 1 } end
    local env = setmetatable({}, { __index = _G }); env._G = env
    env.FluxVendorAuto = { EnsureSettings = function() end }
    env.FluxAuctionRestock = opts.auction
    env.FluxRestockSettings = { Get = function() return {
        autoRepair = false, autoSellGray = false, autoRestock = opts.autoRestock == true } end }
    env.FluxRestock = { Inv = {
        SetMerchantOpen = function(open) h.open = open end,
        IsAutomationQuiet = function() return false end,
        NotifyAutomationPulse = function() h.pulses = h.pulses + 1 end,
    } }
    env.FluxRestockList = { EntryNeed = function(entry)
        local carried = opts.delayedReceipt and entry.bagCount or h.bags[entry.itemID]
        return entry.target - (carried or 0)
    end }
    if tier then
        local cachedCount
        env.FluxRestockTiers = {
            GetTierCount = function()
                local count = h.bags[100000 + tierSlot] or 0
                if opts.delayedReceipt then
                    cachedCount = cachedCount or count
                    return cachedCount
                end
                return count
            end,
            InvalidateTierQueryCache = function() cachedCount = nil end,
        }
    end
    env.FluxVendorAuto.GetRestockTargetItems = function()
        local entries = {}
        local index = env.FluxVendorAuto.GetMerchantItemIndex(false)
        for i = 1, size do
            local id = 100000 + i
            local entry = { itemID = id, target = opts.target or 1, vendorSold = index[id] ~= nil }
            if tier and i == tierSlot then
                entry.isTierRestock, entry.tierKind = true, opts.tierKind or "food"
                entry.vendorHasStock = index[id] ~= nil
                entry.merchantSlot, entry.merchantItemID = index[id] and index[id].slot, id
            end
            entries[#entries + 1] = entry
            if opts.duplicate then entries[#entries + 1] = {
                itemID = id, target = opts.target or 1, vendorSold = index[id] ~= nil } end
        end
        return entries
    end
    env.GetMoney = function() return h.money end
    env.MerchantFrame = { IsShown = function() return h.merchant end }
    env.IsShiftKeyDown = function() return false end
    env.GetTime = function() return h.now end
    env.GetMerchantNumItems = function() return h.size end
    env.GetMerchantItemMaxStack = opts.merchantMaxStack or function() return opts.maxStack or 1 end
    if opts.itemMaxStack then env.C_Item = { GetItemMaxStackSizeByID = opts.itemMaxStack } end
    if opts.itemInfo then env.FluxItemClass = { GetInfo = opts.itemInfo } end
    env.GetMerchantItemLink = function(slot)
        h.linkReads = h.linkReads + 1
        local item = h.shop[slot]
        return item and (item.link or "item:" .. item.id)
    end
    if not links then
        env.GetMerchantItemID = function(slot)
            h.idReads = h.idReads + 1
            local item = h.shop[slot]
            return item and tostring(item.id)
        end
    end
    local function info(slot)
        h.infoReads = h.infoReads + 1
        local item = h.shop[slot]
        if item then return "Item", 1, item.price, item.pack or 1,
            item.stock == nil and -1 or item.stock, opts.purchasable ~= false, true, opts.alt ~= nil end
    end
    if modern then
        env.C_MerchantFrame = { GetItemInfo = function(slot)
            local name, texture, price, stackCount, numAvailable, isPurchasable, isUsable, hasExtendedCost = info(slot)
            if name then return { name = name, texture = texture, price = price, stackCount = stackCount,
                numAvailable = numAvailable, isPurchasable = isPurchasable, isUsable = isUsable,
                hasExtendedCost = hasExtendedCost } end
        end }
    else env.GetMerchantItemInfo = info end
    if opts.alt then
        env.GetMerchantItemCostInfo = function() return 1 end
        env.GetMerchantItemCostItem = function() return 1, 2, opts.alt .. ":77" end
        env.C_CurrencyInfo = { GetCurrencyInfo = function() return { quantity = h.tokens } end }
        env.GetItemCount = function() return h.tokens end
    end
    if opts.delayedReceipt then
        h.pendingReceipts = {}
        local function GetCarriedCount(itemID) return h.bags[itemID] or 0 end
        env.FluxRestock.Inv.GetLiveCount = GetCarriedCount
        if modern then
            env.C_Item = env.C_Item or {}
            env.C_Item.GetItemCount = GetCarriedCount
        else
            env.GetItemCount = GetCarriedCount
        end
        function h:receivePurchases(maxPerItem)
            for itemID, quantity in pairs(self.pendingReceipts) do
                local received = math.min(maxPerItem or quantity, quantity)
                self.bags[itemID] = (self.bags[itemID] or 0) + received
                self.pendingReceipts[itemID] = quantity > received and quantity - received or nil
            end
        end
    end
    env.BuyMerchantItem = function(slot, qty)
        local item = h.shop[slot]
        h.calls[#h.calls + 1] = { slot = slot, qty = qty, id = item and item.id }
        if not item then h.missing = h.missing + 1; return end
        if opts.rejectFirstPurchase and #h.calls == 1 then h.rejected = h.rejected + 1; return end
        local cost = (item.serverPrice or item.price) * qty / (item.pack or 1)
        local tokenCost = opts.alt and (2 * qty / item.pack) or 0
        if (item.stock and item.stock >= 0 and qty > item.stock)
            or cost > h.money or tokenCost > h.tokens then
            h.rejected = h.rejected + 1
            return
        end
        if item.id < 100001 or item.id > 100000 + size then
            h.wrong = h.wrong + 1; h.wrongCost = h.wrongCost + cost
        end
        h.money = h.money - cost
        h.tokens = h.tokens - tokenCost
        if item.stock and item.stock >= 0 then item.stock = item.stock - qty end
        local receipt = h.pendingReceipts or h.bags
        receipt[item.id] = (receipt[item.id] or 0) + qty
        if #h.calls == 1 and h.afterFirst then h.afterFirst() end
    end
    env.C_Timer = { After = function(delay, fn)
        h.timers[#h.timers + 1] = { at = h.now + math.max(delay, 0.001), fn = fn }
    end }
    env.CreateFrame = function()
        local f = { events = {} }
        function f:RegisterEvent(event) self.events[event] = true end
        function f:UnregisterEvent(event) self.events[event] = nil end
        function f:SetScript(_, fn) self.onEvent = fn end
        h.frames[#h.frames + 1] = f
        return f
    end
    env.print = function(value) h.reported[#h.reported + 1] = value end
    function h:event(event, ...)
        for _, f in ipairs(self.frames) do if f.events[event] then f.onEvent(f, event, ...) end end
    end
    function h:advance(seconds)
        local target = self.now + seconds
        for _ = 1, 1000 do
            local nextIndex, nextTimer
            for i, timer in ipairs(self.timers) do
                if timer.at <= target and (not nextTimer or timer.at < nextTimer.at) then nextIndex, nextTimer = i, timer end
            end
            if not nextTimer then self.now = target; return end
            table.remove(self.timers, nextIndex); self.now = nextTimer.at; nextTimer.fn()
        end
        error("timer queue did not settle")
    end
    local vendorChunk = assert(loadfile(source, "t", env))
    if setfenv then setfenv(vendorChunk, env) end
    vendorChunk("_FluxUI", {})
    h.fv, h.env = env.FluxVendorAuto, env
    local addCopper = h.fv.AddBatchCopper
    h.fv.AddBatchCopper = function(copper) h.accounted = h.accounted + copper; addCopper(copper) end
    if opts.startupBagPulse then
        h:event("MERCHANT_SHOW")
        h:advance(0.001)
        h:event("BAG_UPDATE_DELAYED")
        h:advance(0.1)
        return h
    end
    h:event("MERCHANT_SHOW"); h:advance(0.6)
    h.fv.GetMerchantItemIndex(false); h:advance(0.05)
    check(h.open and (opts.autoRestock or #h.calls == 0), "startup/index buys only when auto restock is enabled")
    return h
end

-- The vendor learning and tier tests extract the shared fixture up to here.
if not stockOnly then
if not batchingOnly and not receiptOnly then
for _, modern in ipairs({ false, true }) do
    for _, links in ipairs({ false, true }) do
        local label = (modern and "modern" or "legacy") .. (links and "_link" or "_id")
        if links then
            local h = boot(modern, links, 1, nil, {maxStack = 4, pack = 3, price = 12})
            h.env.UnitGUID = function(unit) if unit == "npc" then return "fixture-merchant" end end
            h.env.Flux = {RestockPolicy = {Text = {changed = "changed"}}}
            local offer = h.fv.GetLogisticsOffer(100001)
            check(offer and offer.maxPurchaseUnits == 4 and offer.bundleSize == 3,
                label .. " live quote includes the native purchase limit")
            if offer then
                local ok, _, issued = h.fv.BuyForLogistics(offer, 9, function(live, units, copper)
                    return live.itemLink == "item:100001" and units == offer.maxPurchaseUnits and copper == 16
                end)
                check(ok and issued == 4 and #h.calls == 1 and h.calls[1].qty == 4,
                    label .. " one native purchase uses the advertised limit")
            end
        end
        for _, rebuilt in ipairs({ false, true }) do
            for _, tier in ipairs({ false, true }) do
                local name = label .. (rebuilt and "_rebuilt" or "_debounced") .. (tier and "_tier" or "_manual")
                local h = boot(modern, links, 12, tier)
                h.fv.DoRestockManual()
                check(#h.calls == 8 and h.fv.IsRestockBuyActive(), name .. " first pass keeps eight-call budget")
                for i = 1, 8 do check(h.bags[100000 + i] == 1, name .. " initial target bought once " .. i) end
                h.shop[13], h.shop[9], h.shop[10] = h.shop[9], { id = 999999, price = 800 }, nil
                h.size = 13
                h:event("MERCHANT_UPDATE")
                if rebuilt then h:advance(0.3) end
                local calls, idReads, linkReads, money = #h.calls, h.idReads, h.linkReads, h.money
                h:event("BAG_UPDATE_DELAYED")
                print(("METRIC %s wrong=%d unavailable=%d wrong_cost=%d calls=%d id_reads=%d link_reads=%d spent=%d frames=%d")
                    :format(name, h.wrong, h.missing, h.wrongCost, #h.calls - calls,
                        h.idReads - idReads, h.linkReads - linkReads, money - h.money, #h.frames))
                check(h.wrong == 0 and h.bags[999999] == nil, name .. " replacement item never bought")
                check(h.missing == 0, name .. " missing listing never submitted")
                check(h.bags[100009] == nil and h.bags[100010] == nil, name .. " stale targets remain uncredited")
                check(h.bags[100011] == 1 and h.bags[100012] == 1, name .. " unaffected trailing tasks complete")
                check(not h.fv.IsRestockBuyActive(), name .. " stale task removal drains queue")
                h:advance(0.4)
                h.shop[10] = { id = 100010, price = 5 }
                h.fv.GetMerchantItemIndex(true); h:advance(0.05)
                h.fv.DoRestockManual()
                for i = 1, 12 do check(h.bags[100000 + i] == 1, name .. " fresh request restores target " .. i) end
                check(not h.fv.IsRestockBuyActive(), name .. " fresh request finishes")
                h:event("MERCHANT_CLOSED"); h.merchant = false
                local done = #h.calls; h:advance(1); h:event("BAG_UPDATE_DELAYED")
                check(#h.calls == done and not h.open, name .. " close cancels further purchases")
            end
        end
        -- A listing can also change during a synchronous purchase callback.
        do
            local h = boot(modern, links, 2)
            h.afterFirst = function() h.shop[2] = { id = 999999, price = 800 } end
            h.fv.DoRestockManual()
            check(h.wrong == 0 and h.bags[100001] == 1, label .. " each same-pass task rechecks identity")
        end
        -- Stable large queues retain cadence, budget and resource reuse.
        do
            local h = boot(modern, links, 40)
            local frameCount, idReads, linkReads = #h.frames, h.idReads, h.linkReads
            h.fv.DoRestockManual()
            local passes = 1
            while h.fv.IsRestockBuyActive() and passes < 10 do
                local before = #h.calls
                h:event("BAG_UPDATE_DELAYED"); passes = passes + 1
                check(#h.calls - before <= 8, label .. " stable pass budget")
            end
            check(#h.calls == 40 and passes == 5, label .. " stable queue keeps original five-pass cadence")
            for i = 1, 40 do check(h.bags[100000 + i] == 1, label .. " stable target bought once " .. i) end
            for _ = 1, 100 do h:event("BAG_UPDATE_DELAYED") end
            check(#h.calls == 40 and #h.frames == frameCount, label .. " settled pulses allocate no extra frame or purchase")
            print(("METRIC %s_stable calls=%d passes=%d id_reads=%d link_reads=%d frames=%d")
                :format(label, #h.calls, passes, h.idReads - idReads, h.linkReads - linkReads, #h.frames))
        end
    end
end
end
end

if not identityOnly and not batchingOnly and not receiptOnly then
    local cases = {
        { name = "sold_out", stock = 0, target = 10, maxStack = 2, expected = 0 },
        { name = "finite_same_pass", stock = 3, target = 10, maxStack = 2, expected = 3 },
        { name = "finite_across_passes", stock = 10, target = 12, maxStack = 1, expected = 10 },
        { name = "shared_stock", stock = 3, target = 6, maxStack = 2, duplicate = true, expected = 3 },
        { name = "sold_out_partial_gold", stock = 0, target = 6, maxStack = 20,
            pack = 5, price = 25, money = 10, purchasable = false, expected = 0 },
        { name = "finite_partial_gold", stock = 3, target = 10, maxStack = 20, money = 10, expected = 2 },
        { name = "unlimited", stock = -1, target = 40, maxStack = 1, expected = 40 },
        { name = "unlimited_partial_gold", stock = -1, target = 10, maxStack = 20, money = 10, expected = 2 },
        { name = "finite_currency", stock = 10, target = 20, maxStack = 20,
            pack = 5, price = 0, tokens = 4, alt = "currency", expected = 10 },
        { name = "finite_item_cost", stock = 10, target = 20, maxStack = 20,
            pack = 5, price = 0, tokens = 4, alt = "item", expected = 10 },
    }
    for _, modern in ipairs({ false, true }) do
        for _, case in ipairs(cases) do
            local label = (modern and "modern_" or "legacy_") .. case.name
            local h = boot(modern, false, 1, false, case)
            local initialMoney, frames, reads = h.money, #h.frames, h.infoReads
            h.fv.DoRestockManual()
            local passes = 1
            while h.fv.IsRestockBuyActive() and passes < 12 do
                local before = #h.calls
                h:event("BAG_UPDATE_DELAYED"); passes = passes + 1
                check(#h.calls - before <= 8, label .. " retains eight-call pass budget")
            end
            local bought = h.bags[100001] or 0
            print(("METRIC %s calls=%d rejected=%d bought=%d accounted=%d actual_spent=%d passes=%d info_reads=%d frames=%d")
                :format(label, #h.calls, h.rejected, bought, -h.accounted, initialMoney - h.money,
                    passes, h.infoReads - reads, #h.frames))
            check(h.rejected == 0, label .. " no request exceeds stock or funds")
            check(bought == case.expected, label .. " obtains exact available/affordable quantity")
            check(-h.accounted == initialMoney - h.money, label .. " accounting matches accepted purchases")
            check(not h.fv.IsRestockBuyActive(), label .. " queue terminates")
            local count = #h.calls
            for _ = 1, 100 do h:event("BAG_UPDATE_DELAYED") end
            check(#h.calls == count and #h.frames == frames, label .. " settled pulses retain frame/call counts")
            local meta = h.fv.GetMerchantItemIndex(false)[100001]
            if case.stock >= 0 then
                check(meta.numAvailable == math.max(0, case.stock - bought), label .. " shared index reserves submitted stock")
            else check(meta.numAvailable == -1, label .. " unlimited sentinel retained") end
            if case.name == "finite_same_pass" then
                h.shop[1].stock = 2
                h.fv.GetMerchantItemIndex(true); h:advance(0.05)
                h.fv.DoRestockManual()
                check(h.bags[100001] == 5, label .. " fresh index/request can buy replenished stock")
            end
            h:event("MERCHANT_CLOSED"); h.merchant = false
            local done = #h.calls; h:advance(1); h:event("BAG_UPDATE_DELAYED")
            check(#h.calls == done and not h.open, label .. " close prevents further purchases")
        end
    end
    -- Missing stock metadata keeps the existing uncapped helper contract.
    do
        local h = boot(false, false, 1)
        for _, stock in ipairs({ -1, 0, 2 }) do
            local quantity, received = h.fv.ComputeRestockPurchaseQty(5,
                { slot = 1, price = 5, batchQty = 1, maxStack = 20, numAvailable = stock }, 100)
            local expected = stock < 0 and 5 or stock
            check(quantity == expected and received == expected, "direct quantity helper honors stock " .. stock)
        end
        local quantity = h.fv.ComputeRestockPurchaseQty(5, { slot = 1, maxStack = 20 }, 100)
        check(quantity == 5, "nil stock metadata remains uncapped")
    end
end
if not stockOnly and not identityOnly and not receiptOnly then
    local function CheckBatch(h, label, expectedCalls, expectedCount, itemID, expectedCap)
        for _ = 1, 5 do
            if not h.fv.IsRestockBuyActive() then break end
            h:event("BAG_UPDATE_DELAYED")
        end
        local calls = {}
        for _, call in ipairs(h.calls) do
            calls[#calls + 1] = ("%d*%d"):format(call.slot, call.qty)
        end
        local submitted = table.concat(calls, ",")
        local meta = h.fv.GetMerchantItemIndex(false)[itemID]
        print(("METRIC %s calls=%s max_stack=%d"):format(label, submitted, meta.maxStack))
        check(meta.maxStack == expectedCap, label .. " indexes the expected native purchase limit")
        check(submitted == expectedCalls, label .. " submits exact merchant quantities")
        check((h.bags[itemID] or 0) == expectedCount and h.rejected == 0
            and not h.fv.IsRestockBuyActive(), label .. " buys the exact available quantity and finishes")
    end

    -- Both vendor listings have a five-unit priced batch. Only the food has
    -- a reported purchase maximum below one listed batch.
    do
        local h = boot(true, false, 2, false, {
            pack = 5, price = 3600, stock = -1,
            merchantMaxStack = function(slot) return slot == 1 and 1 or 20 end,
            itemMaxStack = function() return 20 end,
        })
        h.env.FluxRestockTiers = { GetTierCount = function() return 0 end }
        h.fv.GetRestockTargetItems = function()
            return {
                { itemID = 100001, target = 24, isTierRestock = true, tierKind = "food",
                    merchantItemID = 100001, merchantSlot = 1, vendorHasStock = true },
                { itemID = 100002, target = 20, isTierRestock = true, tierKind = "water",
                    merchantItemID = 100002, merchantSlot = 2, vendorHasStock = true },
            }
        end
        h.fv.DoRestockManual()
        CheckBatch(h, "food_and_water", "1*20,1*4,2*20", 24, 100001, 20)
        check(h.bags[100002] == 20 and h.fv.GetMerchantItemIndex(false)[100002].maxStack == 20,
            "water keeps its existing 20-unit purchase")
        check(-h.accounted == 44 * 720, "food and water purchase accounting uses the listed per-unit price")
    end

    local cases = {
        { name = "automatic_food_target", pack = 5, price = 3600, stock = -1, target = 20, maxStack = 1,
            itemMaxStack = function() return 20 end, cap = 20, calls = "1*20", count = 20,
            autoRestock = true, tierSlot = 1 },
        { name = "valid_native_cap", pack = 5, stock = -1, target = 24, maxStack = 10,
            itemMaxStack = function() return 20 end, cap = 10, calls = "1*10,1*10,1*4", count = 24 },
        { name = "true_singleton", pack = 1, stock = -1, target = 3, maxStack = 1,
            itemMaxStack = function() return 20 end, cap = 1, calls = "1*1,1*1,1*1", count = 3 },
        { name = "finite_stock", pack = 5, stock = 3, target = 6, maxStack = 1,
            itemMaxStack = function() return 20 end, cap = 1, calls = "1*1,1*1,1*1", count = 3 },
        { name = "extended_cost", pack = 5, stock = -1, target = 6, maxStack = 1,
            alt = "currency", tokens = 20, itemMaxStack = function() return 20 end,
            cap = 1, calls = "", count = 0 },
        { name = "unknown_item_stack", pack = 5, stock = -1, target = 12, maxStack = 0,
            cap = 5, calls = "1*5,1*5,1*2", count = 12 },
        { name = "legacy_missing_merchant_max", pack = 5, stock = -1, target = 12,
            merchantMaxStack = function() end, itemInfo = function() return { stackSize = 20 } end,
            cap = 20, calls = "1*12", count = 12, legacy = true },
    }
    for _, case in ipairs(cases) do
        local h = boot(not case.legacy, false, 1, case.tierSlot ~= nil, case)
        if not case.autoRestock then h.fv.DoRestockManual() end
        CheckBatch(h, case.name, case.calls, case.count, 100001, case.cap)
    end
end
if not stockOnly and not identityOnly and not batchingOnly then
    local function BootWaterRestock(modern, startupBagPulse, rejectFirstPurchase)
        return boot(modern, false, 1, true, {
            pack = 5, price = 3600, stock = -1, maxStack = 20,
            target = 40, initialCarried = 36, autoRestock = true, tierSlot = 1,
            tierKind = "water", delayedReceipt = true, startupBagPulse = startupBagPulse,
            rejectFirstPurchase = rejectFirstPurchase,
        })
    end

    for _, modern in ipairs({ false, true }) do
        local label = modern and "modern_delayed_receipt" or "legacy_delayed_receipt"
        local itemID = 100001
        local h = BootWaterRestock(modern)
        check(#h.calls == 1 and h.calls[1].qty == 4 and h.bags[itemID] == 36,
            label .. " automatic restock sends four units before the receipt")

        -- The vendor UI can warm a positive tier count before the receipt.
        h.env.FluxRestockTiers.GetTierCount("water")
        h.fv.DoRestockManual()
        local immediateCalls = #h.calls
        check(immediateCalls == 1, label .. " manual retrigger does not repeat the pending purchase")
        h.fv.TriggerAutoRestock()
        h:event("BAG_UPDATE_DELAYED")
        h.fv.TriggerAutoRestock()
        print(("METRIC %s immediate_calls=%d pre_receipt_calls=%d pending_units=%d")
            :format(label, immediateCalls, #h.calls, h.pendingReceipts[itemID] or 0))
        check(#h.calls == 1 and h.pendingReceipts[itemID] == 4,
            label .. " an unrelated bag event leaves the pending four protected")

        h:receivePurchases(2)
        h:event("BAG_UPDATE_DELAYED")
        h.fv.DoRestockManual()
        check(#h.calls == 1 and h.bags[itemID] == 38 and h.pendingReceipts[itemID] == 2,
            label .. " a partial receipt keeps the remaining two protected")

        h:receivePurchases()
        h:event("BAG_UPDATE_DELAYED")
        h.fv.DoRestockManual()
        check(#h.calls == 1 and h.bags[itemID] == 40,
            label .. " confirmed refill satisfies the target")

        h.bags[itemID] = h.bags[itemID] - 3
        h.env.FluxRestockTiers.InvalidateTierQueryCache()
        h:event("BAG_UPDATE_DELAYED")
        h.fv.DoRestockManual()
        check(#h.calls == 2 and h.calls[2].qty == 3,
            label .. " a new shortage can buy three in the same visit")

        h.merchant = false
        h:event("MERCHANT_CLOSED")
        h:receivePurchases()
        h:event("BAG_UPDATE_DELAYED")
        check(#h.calls == 2 and not h.open, label .. " late receipt does not resume a closed merchant")
        h.bags[itemID] = h.bags[itemID] - 2
        h.env.FluxRestockTiers.InvalidateTierQueryCache()
        h.merchant = true
        h:event("MERCHANT_SHOW")
        h:advance(0.6)
        check(#h.calls == 3 and h.calls[3].qty == 2,
            label .. " a new visit buys its current shortage")

        local startup = BootWaterRestock(modern, true)
        print(("METRIC %s_startup auto_calls=%d pending_units=%d")
            :format(label, #startup.calls, startup.pendingReceipts[itemID] or 0))
        check(#startup.calls == 1 and startup.calls[1].qty == 4,
            label .. " an early bag pulse and the index-ready batch share one automatic purchase")

        local rejected = BootWaterRestock(modern, false, true)
        check(#rejected.calls == 1 and rejected.rejected == 1 and rejected.bags[itemID] == 36,
            label .. " a denied native purchase leaves the shortage open")
        check(rejected.fv.IsAuctionFollowupBusy(), label .. " a pending receipt occupies the shared vendor owner")
        rejected.fv.DoRestockManual()
        check(#rejected.calls == 1, label .. " an unconfirmed purchase cannot immediately retry")
        rejected:advance(5)
        check(#rejected.calls == 1 and not rejected.fv.IsAuctionFollowupBusy(),
            label .. " expiration releases the shared owner without submitting an automatic retry")
        rejected.fv.DoRestockManual()
        check(#rejected.calls == 2 and rejected.calls[2].qty == 4 and rejected.pendingReceipts[itemID] == 4,
            label .. " an explicit retry can buy the missing four after the receipt window")
    end
end
if not stockOnly and not identityOnly and not batchingOnly and not receiptOnly then
    -- Real acquisition ledger and vendor runner, with the merchant and native
    -- carried-variant reader modeled independently of the button command.
    local variant = "item:100001:0:1"
    local function attachLedger(h)
        local env, db = h.env, {}
        local flux = {Client = {branch = "live"}, Inventory = {Store = {GetSyncDB = function() return db end}},
            RestockPolicy = {IsPlannerRegistered = function() return false end, Text = {changed = "changed"}}}
        env.Flux = flux
        env.GetCurrentRegion = function() return 1 end
        h.merchantGUID = "Creature-1-1"
        env.UnitGUID = function(unit) return unit == "player" and "Player-1-00000001" or h.merchantGUID end
        env.GetServerTime = function() return 1760000000 + math.floor(h.now) end
        local chunk = assert(loadfile("Inventory/AcquisitionCosts.lua", "t", env))
        if setfenv then setfenv(chunk, env) end
        chunk("_FluxUI", {Flux = flux})
        h.shop[1].link = variant
        h.baselineReads, h.receiptReads = 0, 0
        local function count(itemID, identity)
            local all = h.bags[itemID] or 0
            return all, identity == variant and all - (h.siblingCount or 0) or 0
        end
        flux.Disenchant = {
            GetMaterialReceiptCounts = function(...)
                h.baselineReads = h.baselineReads + 1
                return count(...)
            end,
            GetMaterialBatchReceiptCounts = function(claims)
                h.receiptReads = h.receiptReads + 1
                local result = {}
                for _, claim in ipairs(claims) do
                    local all, exact = count(claim.itemID, claim.variant)
                    result[claim.itemID] = {all = all, variants = {[claim.variant] = exact}}
                end
                return result
            end,
        }
        return function()
            return flux.AcquisitionCosts.GetSummary(variant, flux.AcquisitionCosts.GetCurrentOwner())
                or {known = 0, unknown = 0, expenditure = 0}
        end
    end

    for _, modern in ipairs({true, false}) do
        local h = boot(modern, true, 1, nil, {price = 7, target = 4, maxStack = 2, delayedReceipt = true})
        local summary = attachLedger(h)
        h:event("BAG_UPDATE_DELAYED")
        check(h.baselineReads == 0 and h.receiptReads == 0, "idle merchant does not scan for acquisition evidence")
        h.fv.DoRestockManual()
        check(#h.calls == 2 and h.baselineReads == 1 and summary().known == 0,
            "same-variant buyer captures one baseline and records nothing at command time")
        h:receivePurchases(2); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0, "partial bags do not confirm a larger vendor receipt")
        h:receivePurchases(); h:event("BAG_UPDATE_DELAYED"); h:event("BAG_UPDATE_DELAYED")
        local row = summary()
        check(row.known == 4 and row.unknown == 0 and row.expenditure == 28 and h.receiptReads == 2,
            "confirmed vendor bundles retain exact quantity and gold cost without replay")

        h = boot(modern, true, 1, nil, {price = 5, delayedReceipt = true})
        summary = attachLedger(h)
        h.fv.DoRestockManual()
        h.siblingCount, h.bags[100001] = 1, 1
        h:event("BAG_UPDATE_DELAYED")
        h:receivePurchases(); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 0, "a same-ID sibling cannot confirm an exact quote")

        h = boot(modern, true, 1, nil, {price = 0})
        summary = attachLedger(h)
        h.fv.DoRestockManual(); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 1 and summary().expenditure == 0, "a native free item records known zero")

        h = boot(modern, true, 1, nil, {price = 0, alt = "currency", tokens = 2})
        summary = attachLedger(h)
        h.fv.DoRestockManual(); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 1, "an alternate currency is separate from known zero")

        h = boot(modern, true, 1, nil, {price = 5})
        summary = attachLedger(h)
        h.shop[1].price, h.shop[1].serverPrice = nil, 5
        h.fv.DoRestockManual(); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 1, "an unreadable live price remains unknown")

        h = boot(modern, true, 1, nil, {price = 7, pack = 3, maxStack = 3})
        summary = attachLedger(h)
        h.fv.DoRestockManual(); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 1, "no fractional copper charge is inferred")

        h = boot(modern, true, 1, nil, {price = 5, delayedReceipt = true})
        summary = attachLedger(h)
        h.fv.DoRestockManual()
        h:advance(5); h:receivePurchases(); h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 0, "an expired command cannot claim a later receipt")

        h = boot(modern, true, 1, nil, {price = 5, delayedReceipt = true, rejectFirstPurchase = true})
        summary = attachLedger(h)
        h.env.ERR_INV_FULL = "Inventory is full"
        h.fv.DoRestockManual(); h:event("UI_ERROR_MESSAGE", 0, h.env.ERR_INV_FULL)
        h.bags[100001] = 1
        h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 0, "a denied buy cannot claim a later bag gain")

        h = boot(modern, true, 1, nil, {price = 5, delayedReceipt = true})
        summary = attachLedger(h)
        h.fv.DoRestockManual(); h:receivePurchases()
        h.merchantGUID = "Creature-1-2"
        h:event("BAG_UPDATE_DELAYED")
        check(summary().known == 0 and summary().unknown == 0, "a merchant change invalidates pending evidence")

        h = boot(modern, true, 1, nil, {price = 5})
        summary = attachLedger(h)
        h.fv.DoRestockManual()
        h.merchant, h.merchantGUID = false, nil
        h:event("MERCHANT_CLOSED")
        check(summary().known == 1 and summary().expenditure == 5,
            "merchant close can settle a receipt already present in native bags")

        h = boot(modern, true, 1, nil, {price = 5})
        summary = attachLedger(h)
        check(h.fv.BuyForLogistics(h.fv.GetLogisticsOffer(100001), 1, function() return true end),
            "companion buy still issues through the shared merchant provider")
        h:event("BAG_UPDATE_DELAYED")
        check(h.baselineReads == 0 and h.receiptReads == 0 and summary().known == 0,
            "companion buy owns its acquisition receipt")
    end

    for _, modern in ipairs({true, false}) do
        local auction = { IsAuctionCheaperForVendor = function(offer, need)
            check(need == 3 and offer.bundleSize == 1 and offer.unit == "item",
                "compares the full remaining need using the planner's vendor offer terms")
            return offer.itemID == 100001 or offer.itemID == 100003 and offer.bundlePrice > 5
        end }
        local h = boot(modern, false, 3, nil, { auction = auction, target = 3, maxStack = 3 })
        h.afterFirst = function() h.shop[3].price = 8 end
        h.fv.DoRestockManual()
        h:advance(1)
        check(#h.calls == 1 and h.calls[1].id == 100002 and h.calls[1].qty == 3,
            "the vendor skips an initially cheaper auction and a cheaper auction after live price changes")
        auction.IsAuctionCheaperForVendor = function(_, need) return need == 1 end
        local partial = boot(modern, false, 1, nil, { auction = auction, target = 3, maxStack = 1 })
        partial.fv.DoRestockManual()
        partial:advance(1)
        check(#partial.calls == 0, "a cheaper auction for the actual partial quantity stops the vendor buy")
    end
end

print(("Vendor slot/stock: %d checks, %d failures"):format(checks, failures))
if failures > 0 and not measure then os.exit(1) end
