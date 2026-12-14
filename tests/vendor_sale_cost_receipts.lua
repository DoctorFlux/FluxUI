-- Real addon-managed vendor commands and ledger with a mocked merchant and client buffers.
local variant, sibling = "item:501:0:1", "item:501:0:2"
local function fixture(attributed, count)
    local clock, timers, db = 0, {}, {}
    local state = {bags = {}, buyback = {}, open = true, reads = 0, commands = 0, money = 0}
    local ns = {Flux = {Client = {branch = "live"}, Inventory = {Store = {GetSyncDB = function() return db end}}}}
    local env = setmetatable({Flux = ns.Flux, FluxVendorAuto = {AddBatchCopper = function() end}, GetTime = function() return clock end,
        GetCurrentRegion = function() return 1 end, GetServerTime = function() return 1760000000 + math.floor(clock) end,
        UnitGUID = function(unit) return unit == "player" and "Player-1-00000001" or "Creature-1-1" end,
        FluxRestockSettings = {Get = function() return {junkFilters = {safe = true}} end},
        CursorHasItem = function() return false end, GetMoney = function() return state.money end,
        GetNumBuybackItems = function() state.reads = state.reads + 1; return #state.buyback end,
        GetBuybackItemInfo = function(index)
            local row = state.buyback[index]
            return nil, nil, row.count * 7, row.count
        end,
        GetBuybackItemLink = function(index) return state.buyback[index].link end,
        FluxItemClass = {GetSellPrice = function() return 7 end},
        FluxRestock = {Inv = {
            IsMerchantOpen = function() return state.open end,
            GetContainerItemInfo = function(_, slot) return state.bags[slot] end,
            UseContainerItem = function(_, slot) state.commands = state.commands + 1; state.lastSlot = slot end,
            NotifyAutomationPulse = function() end,
        }},
        C_Timer = {After = function(delay, callback) timers[#timers + 1] = {clock + delay, callback} end},
        wipe = function(table) for key in pairs(table) do table[key] = nil end end,
    }, {__index = _G})
    env._G = env
    local stockReads = 0
    local function carried(identity)
        local all, exact = 0, 0
        for _, row in pairs(state.bags) do
            all = all + row.count
            if row.link == identity then exact = exact + row.count end
        end
        return all, exact
    end
    ns.Flux.Disenchant = {
        GetMaterialReceiptCounts = function(_, identity) stockReads = stockReads + 1; return carried(identity) end,
        GetMaterialBatchReceiptCounts = function(sales)
            stockReads = stockReads + 1
            local result = {}
            for _, sale in ipairs(sales) do
                local all, count = carried(sale.variant)
                local row = result[sale.itemID] or {all = all, variants = {}}
                row.variants[sale.variant], result[sale.itemID] = count, row
            end
            return result
        end,
    }
    env.FluxVendorJunk = {
        IterateJunkWorklist = function()
            local index = 0
            return function()
                repeat index = index + 1 until index > count or state.bags[index]
                if index <= count then return 0, index, state.bags[index].itemID end
            end
        end,
        GetJunkSlotCountFast = function()
            for index = 1, count do if state.bags[index] then return 1 end end
            return 0
        end,
    }
    local function loadSource(path)
        local chunk = assert(loadfile(path, "t", env))
        if setfenv then setfenv(chunk, env) end
        chunk("_FluxUI", ns)
    end
    loadSource("Inventory/AcquisitionCosts.lua")
    loadSource("Inventory/Restock/Junk/FluxSellJunk.lua")
    local ledger, sell = ns.Flux.AcquisitionCosts, env.FluxSellJunk
    local owner = ledger.GetCurrentOwner()
    for slot = 1, count do state.bags[slot] = {itemID = 501, count = 2, link = variant} end
    state.bags[9] = {itemID = 501, count = 4, link = sibling}
    if attributed then
        for _, identity in ipairs({variant, sibling}) do
            assert(ledger.RecordAcquisition({id = "seed:" .. identity, identity = identity, owner = owner,
                at = env.GetServerTime(), quantity = 4, copper = 40, source = "manual", confirmed = true}))
        end
    end
    function state.advance(elapsed)
        local finish = clock + elapsed
        while true do
            local earliest, index = finish, nil
            for i, timer in ipairs(timers) do
                if timer[1] <= earliest then earliest, index = timer[1], i end
            end
            if not index then break end
            local timer = table.remove(timers, index)
            clock = timer[1]
            timer[2]()
        end
        clock = finish
    end
    function state.readStock() return stockReads end
    function state.known(identity) return ledger.GetSummary(identity, owner).known end
    return state, sell
end

do
    local state, sell = fixture(true, 1)
    assert(sell.Start() and state.commands == 1)
    state.bags[1] = nil
    state.money = 99999
    state.advance(0.2)
    assert(state.known(variant) == 4, "slot removal and unrelated money are not sale evidence")
    state.buyback[1] = {link = sibling, count = 2}
    state.advance(0.2)
    assert(state.known(variant) == 4 and state.known(sibling) == 4, "a same-ID buyback cannot debit the wrong variant")
    state.buyback[2] = {link = variant, count = 2}
    state.advance(0.6)
    assert(state.known(variant) == 2 and state.known(sibling) == 4, "a late exact receipt debits once")
    state.advance(5)
    assert(state.known(variant) == 2)
end

do
    local state, sell = fixture(true, 1)
    local item = state.bags[1]
    assert(sell.Start())
    state.bags[1], state.bags[2] = nil, item
    state.buyback[1] = {link = variant, count = 2}
    state.advance(5)
    assert(state.known(variant) == 4, "a moved stack cannot be debited without a carried decrease")
end

do
    local state, sell = fixture(true, 2)
    state.buyback[1] = {link = variant, count = 2}
    assert(sell.Start() and state.commands == 2, "tracked sales preserve the existing batch size")
    state.bags[1], state.bags[2] = nil, nil
    state.buyback[2] = {link = variant, count = 2}
    state.advance(0.3)
    assert(state.known(variant) == 4, "an older identical buyback row supplies no proof")
    state.buyback[3] = {link = variant, count = 2}
    state.advance(0.5)
    assert(state.known(variant) == 0 and state.known(sibling) == 4)
    assert(state.readStock() == 2, "one before and one after carried scan serve the grouped sale")
end

do
    local state, sell = fixture(false, 1)
    assert(sell.Start() and state.commands == 1)
    state.bags[1] = nil
    state.advance(0.3)
    assert(state.readStock() == 0 and state.reads == 0, "selling untracked junk never reads receipt or carried buffers")
end

do
    local state, sell = fixture(true, 1)
    assert(sell.Start())
    state.open = false
    sell.OnMerchantClosed()
    state.open, state.bags[1] = true, nil
    state.buyback[1] = {link = variant, count = 2}
    state.advance(1)
    assert(state.known(variant) == 4, "a reopened merchant cannot settle the previous visit's pending sale")
end

print("Exact vendor sale cost receipts retain uncertainty and preserve the ordinary junk sale burst.")
