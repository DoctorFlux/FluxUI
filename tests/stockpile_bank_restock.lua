-- Exercise the ordinary bank mover with a Stockpile policy that can change after planning.
local path = "Inventory/Restock/Bank/FluxBankRestock"

local function fixture(counts, maxStack)
    local clock, frame, calls, done = 0, nil, {}, nil
    local itemID, bankBag = 501, 6
    local function noOp() end
    local function stacks()
        local result = {}
        for slot, count in ipairs(counts) do
            if count > 0 then result[#result + 1] = {bag = bankBag, slot = slot, itemID = itemID, count = count} end
        end
        return result
    end
    local function quantity(bag, slot)
        return bag == bankBag and counts[slot] or 0
    end
    local env = setmetatable({
        GetTime = function() return clock end,
        GetItemInfo = function() return nil, nil, nil, nil, nil, nil, nil, maxStack end,
        CreateFrame = function()
            frame = {Hide = noOp, Show = noOp, SetScript = function(self, script, fn) self[script] = fn end}
            return frame
        end,
        FluxRestock = {Inv = {
            GetBagContainerIDs = function() return {0} end,
            GetContainerNumSlots = function() return 5 end,
            GetContainerItemInfo = function(bag, slot)
                if quantity(bag, slot) > 0 then return {itemID = itemID, count = quantity(bag, slot)} end
            end,
            Bank = {IsLive = function() return true end, Refresh = noOp, FindStacks = stacks},
        }},
        FluxBankRestockMoveContext = {
            CursorHasItem = function() return false end, ClearCursor = noOp,
            IsSlotLocked = function() return false end, GetSlotQuantity = quantity,
            UseWhole = function(_, slot) calls[#calls + 1] = {slot = slot, quantity = counts[slot]}; return true end,
            TryBankSplitPlace = function(_, slot, _, _, amount)
                calls[#calls + 1] = {slot = slot, quantity = amount}
                counts[slot] = counts[slot] - amount
                return true
            end,
            SourceAcked = function(_, slot, remaining) return counts[slot] == remaining end,
        },
    }, {__index = _G})
    env._G = env
    for _, suffix in ipairs({"Need", "MovePlan", "MoveExec"}) do
        local chunk = assert(loadfile(path .. suffix .. ".lua", "t", env))
        if setfenv then setfenv(chunk, env) end
        chunk()
    end
    local task = {itemID = itemID, maxStack = maxStack, remaining = 20, entry = {itemID = itemID}}
    local options = {stacksForTask = stacks, stacksForCharge = stacks,
        playerSnapForTask = function() return {summary = {}, slots = {}} end,
        onDone = function(reason) done = reason end}
    local function start()
        local session = {tasks = {task}}
        return env.FluxBankRestockMoveExec.Start(session, options), session
    end
    local function tick(elapsed)
        clock = clock + (elapsed or 0.2)
        frame.OnUpdate()
    end
    return env, task, options, start, tick, calls, function() return done end
end

do
    local env, task, options = fixture({10}, 10)
    local needs = env.FluxBankRestockNeed.BuildFromTasks({task})
    options.stockpileSupply = function() return 3 end
    local plan = env.FluxBankRestockMovePlan.Build(needs, options)
    assert(#plan == 1 and plan[1].kind == "split_place" and plan[1].qty == 3 and plan[1].endQty == 7,
        "ordinary stockpile pulls split the eligible quantity from a larger stack")
    task.mode = "charge"
    needs = env.FluxBankRestockNeed.BuildFromTasks({task})
    assert(#env.FluxBankRestockMovePlan.Build(needs, options) == 0, "an indivisible charged stack respects physical units")
end

do
    local env, task, options = fixture({10}, 10)
    task.entry.isTierBankEntry, task.entry.tierKind = true, "food"
    options.stacksForTask = function()
        return {{bag = 6, slot = 1, itemID = 501, count = 10}, {bag = 6, slot = 2, itemID = 502, count = 5}}
    end
    options.stockpileSupply = function(_, id) if id == 501 then return 0 end end
    local plan = env.FluxBankRestockMovePlan.Build(env.FluxBankRestockNeed.BuildFromTasks({task}), options)
    assert(#plan == 1 and plan[1].itemID == 502 and plan[1].qty == 5, "tier requests still draw from eligible items")
end

do
    local env, task, options = fixture({10, 10}, 10)
    task.remaining = 4
    local competing = {itemID = task.itemID, maxStack = 10, remaining = 10, entry = task.entry}
    options.stockpileSupply = function() return 7 end
    local needs = env.FluxBankRestockNeed.BuildFromTasks({task, competing})
    local plan = env.FluxBankRestockMovePlan.Build(needs, options)
    assert(#plan == 2 and plan[1].fromSlot ~= plan[2].fromSlot and plan[1].qty == 4 and plan[2].qty == 3,
        "competing tasks share both the item limit and the source slots")
end

do
    local counts = {5, 5}
    local _, task, options, start, tick, calls, done = fixture(counts, 5)
    task.entry.stockpileCraftUnits = 10
    local reserve = 0
    options.stockpileSupply = function(_, _, live)
        if live then return counts[1] + counts[2] - reserve end
        return 10
    end
    assert(start())
    tick()
    assert(#calls == 1, "a protected whole withdrawal waits for its own acknowledgement")
    tick()
    assert(#calls == 1)
    counts[calls[1].slot] = 0
    tick()
    assert(task.bankItemsMoved == 5, "record the physical quantity only after native acknowledgement")
    reserve = 5
    tick()
    assert(#calls == 1 and done() == "stockpile_supply_changed", "raise the reserve between separately issued moves")
end

do
    local _, _, options, start, tick, calls, done = fixture({10}, 10)
    options.stockpileSupply = function(_, _, live) return live and 2 or 3 end
    assert(start())
    tick()
    tick()
    assert(#calls == 0 and done() == "stockpile_supply_changed", "recheck the live reserve immediately before a split")
end

do
    local _, _, options, start, tick, calls, done = fixture({5, 5}, 5)
    options.stockpileSupply = function() return 10 end
    assert(start())
    tick()
    tick(3.1)
    assert(#calls == 1 and done() == "withdraw_uncertain", "an unacknowledged protected move cannot spend stock twice")
end

do
    local _, _, _, start, tick, calls = fixture({5, 5}, 5)
    assert(start())
    tick()
    assert(#calls == 2, "unmanaged ordinary withdrawals keep the existing burst cadence")
end

do
    local _, _, options, start, tick, calls, done = fixture({5, 5}, 5)
    local permitted = false
    options.validate = function() return permitted end
    options.stockpileSupply = function() return 5 end
    local started, session = start()
    assert(started)
    tick()
    assert(#calls == 0 and not session.logisticsCommandAttempted and done() == "offer_changed",
        "a refusal before a scoped command can be witnessed as unissued")
    permitted = true
    started, session = start()
    assert(started)
    tick()
    assert(#calls == 1 and session.logisticsCommandAttempted, "an issued bank move retains its receipt journal")
end

do
    local env, task, options, start, tick = fixture({10}, 10)
    task.remaining = 4
    local ctx = env.FluxBankRestockMoveContext
    local quantity, info = ctx.GetSlotQuantity, env.FluxRestock.Inv.GetContainerItemInfo
    local function partial(bag, slot) return bag == 0 and slot == 1 end
    ctx.GetSlotQuantity = function(bag, slot) return partial(bag, slot) and 2 or quantity(bag, slot) end
    env.FluxRestock.Inv.GetContainerItemInfo = function(bag, slot)
        if partial(bag, slot) then return {itemID = 501, count = 2} end
        return info(bag, slot)
    end
    env.FluxRestock.Inv.FindBagStacks = function() return {{bag = 0, slot = 1, count = 2}} end
    local changed, destination
    task.matchesSlot = function(bag, slot) return not partial(bag, slot) or not changed end
    options.validate = function() return true end
    options.playerSnapForTask = function()
        return {slots = {["501"] = {{bag = 0, slot = 1, itemID = 501, count = 2}}}}
    end
    ctx.TryBankSplitPlace = function(_, _, bag, slot, amount)
        assert(bag == 0 and amount == 4)
        destination = slot
        return true
    end
    assert(start())
    changed = true
    tick()
    tick()
    assert(destination == 2, "physical placement skips a same-ID partial that changed variant after planning")
end

print("Stockpile bank restock limits, split revalidation and protected acknowledgements passed")
