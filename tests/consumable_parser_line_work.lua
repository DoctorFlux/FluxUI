-- Actual installed parser; deterministic output and private per-line work only.
-- `before` records the pre-optimization work contract for the dated baseline.
local mode = arg[1] or "after"
assert(mode == "before" or mode == "after", "fixed before/after work contract")
local checks = 0
local function check(value, label) checks = checks + 1; assert(value, label) end
local function eq(actual, expected, label)
    check(actual == expected, label .. ": " .. tostring(actual) .. " ~= " .. tostring(expected))
end
local function compile(text, name, env)
    if setfenv then local fn = assert(loadstring(text, name)); setfenv(fn, env); return fn end
    return assert(load(text, name, "t", env))
end
local env = setmetatable({}, {__index = _G}); env._G = env
env.Flux = {Client = {isRetail = true}}
env.GetLocale = function() return "enUS" end
env.UnitHealthMax = function() return 1000 end
env.UnitPowerMax = function() return 2000 end
env.FluxAPICompat = false
env.wipe = function(t) for key in pairs(t) do t[key] = nil end end
env.FluxItemClass = {GetStatic = function() return {classID = 0, subClassID = 5} end}
local file = assert(io.open(arg[2] or "Inventory/FluxConsumableClassify.lua", "rb"))
local source = file:read("*a"); file:close()
compile(source, "@actual-ConsumableClassify", env)()
local parse = env.FluxConsumableClassify.ParseFoodWaterRestore
local function private(fn, wanted, seen)
    seen = seen or {}; if seen[fn] then return end; seen[fn] = true
    local children = {}
    for i = 1, math.huge do
        local name, value = debug.getupvalue(fn, i)
        if not name then break end
        if name == wanted then return value end
        if type(value) == "function" then children[#children + 1] = value end
    end
    for i = 1, #children do local found = private(children[i], wanted, seen); if found then return found end end
end
local normalize = assert(private(parse, "NormalizeLine"))
local percentAxis = assert(private(parse, "ParseLinePercentAxis"))
local percentCombo = assert(private(parse, "ParseLineComboPercent"))
local function encode(value)
    if type(value) ~= "table" then return type(value) .. ":" .. tostring(value) end
    local keys, parts = {}, {}
    for key in pairs(value) do keys[#keys + 1] = key end
    table.sort(keys)
    for i = 1, #keys do local key = keys[i]; parts[i] = key .. "=" .. encode(value[key]) end
    return "{" .. table.concat(parts, ";") .. "}"
end
local nbsp = string.char(194, 160)
local cases = {
    {"flat-health", "Use: Restores 120 health over 30 sec. Must remain seated while eating.", 120, 0, 0},
    {"flat-thousands-colour", "|cffffffffUse: Restores up to 1,200 mana over 30 sec.|r\nMust remain seated while drinking.", 0, 1200, 0},
    {"percent-combo", "Restores 50% health and 100% mana over 20 sec.\nMust remain seated while eating and drinking.", 500, 2000, 3},
    {"percent-rate", "Restores 2% of your health every second over 10 sec.\nMust remain seated while eating.", 200, 0, 1},
    {"mixed-lines", "Requires Level 35\nRestores 25% of your maximum health over 10 sec.\nRestores 100 mana over 10 sec.", 250, 100, 1},
    {"partial-nbsp", "Unresolved" .. nbsp .. "tooltip\nRequires Level 35", 0, 0, 0},
    {"maximum-buff", "Increases your maximum health by 10%.", 0, 0, 1},
    {"flat-combo", "Restores 120 health and 240 mana over 20 sec. Must remain seated while eating.", 120, 240, 0},
}
local totalNormalize, totalPercent, totalLines = 0, 0, 0
for i = 1, #cases do
    local case, calls, lines = cases[i], {normalize = 0, percent = 0}, 0
    for _ in case[2]:gmatch("[^\n]+") do
        lines = lines + 1
    end
    debug.sethook(function(event)
        if event == "call" then
            local fn = debug.getinfo(2, "f").func
            if fn == normalize then calls.normalize = calls.normalize + 1 end
            if fn == percentAxis or fn == percentCombo then calls.percent = calls.percent + 1 end
        end
    end, "c")
    local ok, result = pcall(parse, case[2], "item:117", "Food")
    debug.sethook()
    check(ok, case[1] .. " parse succeeds")
    eq(result.effectiveH, case[3], case[1] .. " health")
    eq(result.effectiveM, case[4], case[1] .. " mana")
    eq(calls.normalize, lines * (mode == "before" and 5 or 1), case[1] .. " normalizations")
    -- The current dispatcher enters only workers for the resources on that line.
    eq(calls.percent, mode == "before" and 3 * lines or case[5], case[1] .. " percent worker entries")
    local second = parse(case[2], "item:117", "Food")
    eq(encode(second), encode(result), case[1] .. " repeat full return values")
    check(second ~= result and second.health ~= result.health and second.mana ~= result.mana,
        case[1] .. " result and axes remain fresh")
    print("RESULT " .. case[1] .. " " .. encode(result))
    totalNormalize = totalNormalize + calls.normalize
    totalPercent = totalPercent + calls.percent
    totalLines = totalLines + lines
end
print(("Parser line work: %d checks PASS; cases=%d lines=%d normalizations=%d percentWorkers=%d mode=%s; actual parser, no timing/native claim")
    :format(checks, #cases, totalLines, totalNormalize, totalPercent, mode))

if mode == "after" then
    local classifier = env.FluxConsumableClassify
    local sagefish, potion, invisibility = 21217, 3387, 3823
    local restore = "Use: Restores 530 health over 24 sec. Must remain seated while eating."
    local buff = " If you spend at least 10 sec eating, you will become well fed and gain 7 Spell Damage for 15 min."
    local immunity = "Use: Imbiber is immune to physical attacks for the next 6 sec. (2 Min Cooldown)"
    local profiles = {
        { "forever", true, 5 }, { "retail", true, 5 }, { "mists", false, 5 },
        { "era", false, 4 }, { "anniversary", false, 4 },
    }
    local before = checks
    for _, profile in ipairs(profiles) do
        local name, modern, foodSubclass = profile[1], profile[2], profile[3]
        local items = {
            [sagefish] = { name = "Sagefish Delight", text = restore .. buff, spell = 1249507, loaded = true, subclass = foodSubclass },
            [potion] = { name = "Limited Invulnerability Potion", text = immunity, spell = 3169, loaded = true, subclass = 1 },
            [invisibility] = { name = "Lesser Invisibility Potion",
                text = "Use: Gives the imbiber lesser invisibility for 15 sec. (10 Min Cooldown)",
                spell = 3680, loaded = true, subclass = 1 },
        }
        local textReads = 0
        env.Flux.Client.isRetail = modern
        env.Flux.Item = { GetSpell = function(id) return items[id].name, items[id].spell end }
        env.FluxItemClass = {
            GetStatic = function(id) return { classID = 0, subClassID = items[id].subclass } end,
            GetName = function(id) return items[id].name end,
            IsLoaded = function(id) return items[id].loaded end,
            GetTooltipText = function(id) textReads = textReads + 1; return items[id].text end,
        }
        classifier.InvalidateCache()
        classifier.ResetParseBudget()
        for _, id in ipairs({ sagefish, potion, invisibility }) do
            local reads = textReads
            check(classifier.Classify(id) == nil and classifier.IsRejected(id) and not classifier.IsPending(id),
                name .. " complete excluded item settles immediately " .. id)
            for _ = 1, 10 do check(classifier.Classify(id) == nil, name .. " excluded item remains absent " .. id) end
            eq(textReads, reads + 1, name .. " settled exclusion avoids further tooltip reads " .. id)
        end
        check(env.FluxNCItemDetection.ItemGrantsWellFed(sagefish), name .. " Well Fed remains available to its own consumer")
        local parsed = classifier.ParseFoodWaterRestore(items[sagefish].text, "item:21217", items[sagefish].name)
        check(parsed.isWellFed and parsed.effectiveH == 530, name .. " excluded buff food keeps its actual parsed restore")

        classifier.InvalidateCache(sagefish)
        items[sagefish].text = "Must remain seated while eating." .. buff
        check(not classifier.Classify(sagefish) and classifier.IsPending(sagefish) and not classifier.IsRejected(sagefish),
            name .. " Well Fed alone does not settle a missing restore line")
        items[sagefish].text = restore .. " If you spend at least 10 sec eating, you will become well fed"
        check(not classifier.Classify(sagefish) and classifier.IsPending(sagefish) and not classifier.IsRejected(sagefish),
            name .. " an incomplete buff effect stays pending")
        items[sagefish].text = restore
        local food = classifier.Classify(sagefish)
        check(food and food.kind == "food" and food.effective == 530 and not classifier.IsPending(sagefish),
            name .. " ordinary restore promotes on later tooltip readiness without invalidation")

        classifier.InvalidateCache(sagefish)
        items[sagefish].text, items[sagefish].loaded = restore .. buff, false
        check(not classifier.Classify(sagefish) and classifier.IsPending(sagefish), name .. " cold buff food retains normal retry")
        items[sagefish].loaded = true
        check(not classifier.Classify(sagefish) and classifier.IsRejected(sagefish), name .. " complete loaded buff food settles")

        for _, id in ipairs({ potion, invisibility }) do
            local item = items[id]
            local spell = item.spell
            classifier.InvalidateCache(id)
            item.spell = nil
            check(not classifier.Classify(id) and classifier.IsPending(id), name .. " missing use-spell evidence stays pending " .. id)
            item.spell = 9999
            check(not classifier.Classify(id) and classifier.IsPending(id),
                name .. " different use spell stays on existing classification path " .. id)
            item.spell, item.loaded = spell, false
            check(not classifier.Classify(id) and classifier.IsPending(id), name .. " cold potion retains the data wait " .. id)
            item.loaded = true
            check(not classifier.Classify(id) and classifier.IsRejected(id), name .. " matching loaded potion settles " .. id)
        end
    end
    print(("Terminal consumable exclusions: %d checks PASS across five client models"):format(checks - before))
end
