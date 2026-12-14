-- Desktop regression for preset bank stock and restore amounts.
local source = arg and arg[1] or "."
local tierDir = source .. "/Inventory/Restock/Core/Tiers/"
local kinds = { "food", "water", "bandage", "healPotion", "manaPotion" }
local checks, errors = 0, {}

local function equal(actual, expected, label)
    checks = checks + 1
    if actual ~= expected then
        errors[#errors + 1] = ("%s expected %s, got %s"):format(label, tostring(expected), tostring(actual))
    end
end

_G.wipe = _G.wipe or function(t)
    for k in pairs(t) do t[k] = nil end
    return t
end

local function exercise(useIterator, coldFood)
    local ns, settings = {}, {}
    local classifications, unusable, pending = {}, {}, {}
    local character, warband, slots, carried = {}, {}, {}, {}
    local revision, generation = 0, 7
    local closedOptions = coldFood == "closed options"
    local open, nativeUsable = not closedOptions, true
    local mode = useIterator and "iterator" or "find stacks"
    local unresolvedOnly = coldFood == "event" or coldFood == "provisional" or closedOptions

    local function add(bag, itemID, count, kind, restore, disabled, wellFed)
        local mana = kind == "water" or kind == "manaPotion"
        classifications[itemID] = {
            kind = kind, effective = restore, wellFed = wellFed,
            health = mana and 0 or restore, mana = mana and restore or 0,
        }
        unusable[itemID] = disabled
        local counts = bag == 6 and character or warband
        counts[itemID] = (counts[itemID] or 0) + count
        slots[#slots + 1] = { bag = bag, slot = #slots + 1, itemID = itemID, count = count }
    end

    for index, kind in ipairs(kinds) do
        if kind ~= "food" or not unresolvedOnly then
            local itemID = index * 10
            add(6, itemID, 2, kind, 300)
            add(13, itemID + 1, 4, kind, 300)
            add(6, itemID + 2, 3, kind, 150)
            add(13, itemID + 3, 8, kind, 900, true)
        end
    end
    add(13, 90, 10, "food", 800, false, true)
    if not unresolvedOnly then
        add(6, 91, 10, "food", 100)
        classifications[91].mana = 800
    end
    if coldFood then
        add(6, 92, 5, "food", 450)
        pending[92] = true
        if coldFood == "provisional" then classifications[92].restoreKnown = false end
    end

    local bank = {
        IsOpen = function() return open end,
        IsLive = function() return open end,
        GetGeneration = function() return generation end,
        GetCharacterCounts = function() return character end,
        GetWarbandCounts = function() return warband end,
        GetCount = function(itemID) return (character[itemID] or 0) + (warband[itemID] or 0) end,
        FindStacks = function(itemID)
            local found = {}
            for _, stack in ipairs(slots) do
                if stack.itemID == itemID then found[#found + 1] = stack end
            end
            return found
        end,
    }
    if useIterator then
        bank.ForEachOpenStack = function(_, visit)
            for _, stack in ipairs(slots) do visit(stack.bag, stack.slot, stack) end
        end
    end

    _G.FluxRestockTiers = nil
    _G.FluxRestock = { Inv = {
        Bank = bank,
        Bags = { GetUniqueItems = function() return carried end },
    } }
    _G.FluxRestockSettings = { Get = function() return settings end }
    _G.FluxConsumableBest = { Score = {
        IsUsable = function(itemID) return nativeUsable and not unusable[itemID] end,
        IsKnownUnusable = function(itemID) return unusable[itemID] == true end,
    } }
    _G.FluxConsumableClassify = {
        Classify = function(itemID)
            if not pending[itemID] or coldFood == "provisional" then return classifications[itemID] end
        end,
        IsPending = function(itemID) return pending[itemID] == true end,
        GetInvalidationRevision = function() return revision end,
    }
    _G.FluxItemClass = {
        GetStackSize = function() return 20 end,
        IsLoaded = function(itemID) return classifications[itemID] ~= nil and not pending[itemID] end,
    }

    local tiers = assert(loadfile(tierDir .. "FluxRestockTiers_Init.lua"))("_FluxUI", ns)
    assert(loadfile(tierDir .. "FluxRestockTiers_Match.lua"))("_FluxUI", ns)
    assert(loadfile(tierDir .. "FluxRestockTiers_Bank.lua"))("_FluxUI", ns)
    assert(loadfile(tierDir .. "FluxRestockTiers_Vendor.lua"))("_FluxUI", ns)
    local private = tiers._Private
    tiers.GetTarget = function() return 12 end
    tiers.IsTierEligible = function() return true end
    tiers.IsMarkInferiorEnabled = function() return false end
    private.GetVendorBestTier = function() return 0 end

    local function presetBankCount(kind)
        local read = tiers.GetPresetBankCountForKind or tiers.GetBankCountForKind
        return read(kind)
    end

    local function tooltipTiers(kind, preset)
        local reference, owned, axis = 0
        local tooltip = {}
        function tooltip:AddLine(line)
            local restore, unit = line:match("restores ~(%d+) (%a+)")
            if restore then reference, axis = tonumber(restore), unit end
            if line:find("Restock target:", 1, true) then owned = tonumber(line:match("~(%d+)")) end
        end
        tiers.AppendTierReferenceLines(tooltip, kind, preset)
        return reference, owned, axis
    end

    local function checkPresetTooltip(kind, expectedRef, expectedOwned, label)
        local reference, owned
        if tiers.GetPresetTooltipTiers then
            reference, owned = tiers.GetPresetTooltipTiers(kind)
        else
            reference, owned = tiers.GetCachedTooltipReferenceTier(kind), tiers.GetBagOwnedTier(kind)
        end
        equal(reference, expectedRef, label .. " preset reference for " .. kind)
        equal(owned, expectedOwned, label .. " preset ownership for " .. kind)

        local displayRef, displayOwned, axis = tooltipTiers(kind, true)
        equal(displayRef, expectedRef, label .. " tooltip reference for " .. kind)
        equal(displayOwned, expectedOwned, label .. " tooltip best owned for " .. kind)
        if expectedRef > 0 then
            local mana = kind == "water" or kind == "manaPotion"
            equal(axis, mana and "mana" or "health", label .. " tooltip axis for " .. kind)
        end
    end

    local function entriesByKind()
        local entries = {}
        for _, entry in ipairs(tiers.GetBankRestockEntries()) do entries[entry.tierKind] = entry end
        return entries
    end

    local function checkKind(entries, kind, expected, expectedStacks, label)
        label = mode .. " " .. label .. " " .. kind
        local entry = entries[kind]
        equal(entry and entry.tierBankCount, expected, label .. " preset stock")
        equal(entry and entry.tierWithdraw, expected, label .. " preset withdrawal")
        equal(tiers.GetBankCountForKind(kind, nil, nil, true), expected, label .. " strict count")
        local stacks = tiers.FindBankStacksForKind(kind)
        equal(#stacks, expectedStacks, label .. " stack count")
        local quantity = 0
        for _, stack in ipairs(stacks) do quantity = quantity + stack.count end
        equal(quantity, expected, label .. " withdrawable stock")
    end

    if coldFood then
        -- Prime the queries while item metadata is still pending.
        local before = open and entriesByKind() or {}
        local beforeCount = open and tiers.GetBankCountForKind("food", nil, nil, true) or presetBankCount("food")
        local beforeStacks = open and tiers.FindBankStacksForKind("food") or {}
        if closedOptions then checkPresetTooltip("food", 0, 0, "closed bank before item data") end
        if coldFood == "reopen" then
            open = false
            equal(#tiers.FindBankStacksForKind("food"), 0, "closed bank offers no live stacks")
        end
        pending[92] = nil
        classifications[92].restoreKnown = true
        if useIterator then revision = revision + 1 end
        open = not closedOptions
        if unresolvedOnly then
            local label = coldFood .. " unresolved food"
            equal(beforeCount, 0, label .. " stays out of bank count")
            if open then
                equal(before.food, nil, label .. " stays out of preset entries")
                equal(#beforeStacks, 0, label .. " stays out of withdrawal stacks")
            end
        end
        if coldFood == "event" or closedOptions then
            local scheduled, targetsInvalidated, canRunInvalidated, refreshes, optionsRefreshes = {}, 0, 0, 0, 0
            private.After = function(_, callback) scheduled[#scheduled + 1] = callback end
            tiers.NotifyTierCountsOnly = function() optionsRefreshes = optionsRefreshes + 1 end
            _G.FluxRestockItemRegistry = {
                InvalidateBankTargetsCache = function() targetsInvalidated = targetsInvalidated + 1 end,
            }
            _G.FluxBankRestock = {
                InvalidateCanRunCache = function() canRunInvalidated = canRunInvalidated + 1 end,
                ScheduleIdleButtonRefresh = function() refreshes = refreshes + 1 end,
            }
            local onItemLoaded = tiers.OnBankItemDataLoaded or function() end
            onItemLoaded(12345)
            equal(#scheduled + optionsRefreshes, 0, "unrelated item data leaves restock UI alone")
            onItemLoaded(92)
            if open then equal(#scheduled, 1, "bank item data schedules a refresh") end
            for _, callback in ipairs(scheduled) do callback() end
            _G.FluxRestockItemRegistry, _G.FluxBankRestock = nil, nil
            if closedOptions then
                equal(optionsRefreshes, 1, "cached bank item data refreshes Options")
                equal(refreshes, 0, "closed bank button does not refresh")
                equal(presetBankCount("food"), 5, "Options sees the newly classified cached stock")
                checkPresetTooltip("food", 450, 450, "closed bank after item data")
                return
            end
            equal(targetsInvalidated, 1, "bank item data invalidates preset targets")
            equal(canRunInvalidated, 1, "bank item data invalidates button eligibility")
            equal(refreshes, 1, "bank item data refreshes the open bank button")
        end
        checkKind(entriesByKind(), "food", 5, 1, "resolved at same bank generation")
        equal(private.GetSavedTier("food"), 0, mode .. " late bank tier leaves saved tier unchanged")
        return
    end

    -- The native item-use query can report false for stock carried only in the bank.
    nativeUsable = not useIterator
    local entries = entriesByKind()
    for index, kind in ipairs(kinds) do
        equal(tiers.GetEffectiveReferenceTier(kind), 0, mode .. " first effective tier " .. kind)
        checkKind(entries, kind, 6, 2, "bank-only best")
        equal(presetBankCount(kind), 6, mode .. " preset Options best count " .. kind)
        if not useIterator then
            equal(tiers.GetBankCountForKind(kind), kind == "food" and 19 or 9, "general bank count includes weaker " .. kind)
        end
        equal(tiers.StackMatchesBankRestockKind(kind, index * 10), true, mode .. " matches best " .. kind)
        equal(tiers.StackMatchesBankRestockKind(kind, index * 10 + 2), false, mode .. " excludes weaker " .. kind)
        checkPresetTooltip(kind, 300, 300, mode .. " bank-only best")
        equal(private.GetSavedTier(kind), 0, mode .. " bank tier leaves saved tier unchanged " .. kind)
    end
    local oldFlux = _G.Flux
    local secondFoodSupply = 1
    _G.Flux = {RestockPolicy = {GetStockpileBankSupply = function(_, itemID)
        if itemID == 10 then return 0 end
        if itemID == 11 then return secondFoodSupply end
    end}}
    tiers.InvalidateBankKindStacksIndex()
    local food = entriesByKind().food
    equal(food.itemID, 11, mode .. " only the eligible best food remains")
    equal(food.tierWithdraw, 1, mode .. " the menu accounts for the protected reserve")
    equal(#tiers.FindBankStacksForKind("food"), 1, mode .. " the bank planner excludes the blocked item")
    secondFoodSupply = 0
    tiers.InvalidateBankKindStacksIndex()
    food = entriesByKind().food
    equal(food.itemID, 12, mode .. " no-reference restock can use the next eligible tier")
    equal(tiers.FindBankStacksForKind("food")[1].itemID, 12, mode .. " picker and withdrawal use the same fallback")
    _G.Flux = oldFlux
    tiers.InvalidateBankKindStacksIndex()

    nativeUsable = true
    for _, kind in ipairs(kinds) do private.SetSavedTier(kind, 150) end
    tiers.InvalidateTierQueryCache()
    entries = entriesByKind()
    for _, kind in ipairs(kinds) do
        checkKind(entries, kind, 9, 3, "saved threshold")
        checkPresetTooltip(kind, 150, 300, mode .. " stronger bank tier")
        local vendorRef, vendorOwned = tooltipTiers(kind)
        equal(vendorRef, 150, mode .. " vendor reference for " .. kind)
        equal(vendorOwned, 0, mode .. " vendor ownership excludes bank for " .. kind)
    end

    wipe(character)
    wipe(warband)
    wipe(slots)
    generation = generation + 1
    for index, kind in ipairs(kinds) do
        local itemID = index * 10 + 2
        carried[itemID] = { itemID = itemID, count = 1 }
        private.SetSavedTier(kind, 0)
    end
    tiers.InvalidateTierQueryCache()
    for _, kind in ipairs(kinds) do checkPresetTooltip(kind, 150, 150, mode .. " bags only") end
end

exercise(true, false)
exercise(false, false)
exercise(true, true)
exercise(false, true)
exercise(true, "event")
exercise(true, "provisional")
exercise(false, "reopen")
exercise(true, "closed options")

assert(#errors == 0, ("%d/%d bank tier checks failed:\n%s"):format(#errors, checks, table.concat(errors, "\n")))
print(("bank restock cold tiers PASS (%d checks)"):format(checks))
