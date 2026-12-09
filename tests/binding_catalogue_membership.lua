-- Exercise real catalog synthesis, rank keys, and placement expansion with
-- fixed learned spell and active placement inputs.
local source = arg[1] or "Binding/Core/SpellLibrary.lua"
local previous = arg[2]
local checks = 0
local function check(ok, message)
    checks = checks + 1
    assert(ok, message)
end

local function Fixture(client, path, scenario)
    local env = setmetatable({}, {__index = _G})
    env._G = env
    env.CreateFrame = function()
        return {RegisterEvent = function() end, SetScript = function() end}
    end
    local ranked = client == "classic_era" or client == "classic_anniversary" or client == "forever"
    env.FLUX_API = {supportsPerRankSpellBarFeatures = ranked}
    local calls, ready = 0, false
    local function SpellInfo(id)
        if id == 9001 and not ready then return end
        local name = id == 9001 and "Late spell" or "Spell " .. id
        return {name = name, iconID = 20000 + id, spellID = id}
    end
    env.C_Spell = {GetSpellInfo = SpellInfo, GetSpellTexture = function(id) return 20000 + id end}
    env.C_Item = {
        GetItemInfo = function(id)
            if scenario == "late" then ready = true end
            return "Item " .. id
        end,
        GetItemIconByID = function(id) return 30000 + id end,
    }
    local ns = {FluxBindingDB3 = {
        All = function() return {} end,
        IsRankSyncName = function(name) return name == "late spell" or name == "spell 1010" end,
    }}
    assert(loadfile("Binding/Core/Action.lua", "t", env))("_FluxUI", ns)
    assert(loadfile("Binding/Core/Placement.lua", "t", env))("_FluxUI", ns)
    assert(loadfile(path, "t", env))("_FluxUI", ns)
    local action, placement, library = ns.FluxBindingAction, ns.FluxBindingPlacement, ns.FluxBindingSpellLibrary
    local family = action.FamilyKey
    action.FamilyKey = function(desc)
        calls = calls + 1
        return family(desc)
    end
    local extra, stance, multi = {}, {}, {}
    local function Add(index, key, kind, name)
        index[key] = {{source = kind, placeId = kind .. ":" .. key, name = name, icon = 1, chord = "A"}}
    end
    if scenario == "dense" then
        for i = 1, 24 do Add(extra, "s" .. (1000 + i * 7), "extra", "Learned placement") end
        for i = 1, 12 do Add(stance, "s" .. (5000 + i), "stance", "Missing stance spell") end
        for i = 1, 23 do Add(multi, "i" .. (6000 + i), "multicast", "Missing item") end
        Add(multi, "slot:13", "multicast", "Trinket")
    elseif scenario == "single" then
        Add(extra, "s1001", "extra", "First learned placement")
    elseif scenario == "late" then
        Add(extra, "s9001", "extra", "Loading spell")
        Add(stance, "i7001", "stance", "Current item")
        Add(multi, "s9001", "multicast", "Late spell")
    end
    placement.IndexExtra = function() return extra end
    placement.IndexStance = function() return stance end
    placement.IndexMultiCast = function() return multi end
    library.GetSpellbookSpells = function()
        local spells = {}
        for id = 1001, 1240 do
            local desc = action.Spell(id)
            spells[#spells + 1] = {
                kind = "spell", spellID = id, action = desc, name = desc.name,
                icon = env.C_Spell.GetSpellTexture(id), tabName = "General", tabIcon = 1,
            }
        end
        return spells
    end
    library.GetPetSpellbookSpells = function() return {} end
    return function()
        ready, calls = false, 0
        local catalog = library.GetCatalog({bars = {slots = {}}})
        return catalog, calls
    end
end

local function Trace(catalog, sorted)
    local rows = {}
    for i, entry in ipairs(catalog) do
        local action, place = entry.action, entry.place
        rows[i] = table.concat({
            entry.kind, tostring(action.id or action.name), tostring(entry.name), tostring(entry.tabName),
            tostring(entry.icon), tostring(place and place.placeId), tostring(entry.hasBarKey),
        }, "|")
    end
    if sorted then table.sort(rows) end
    return table.concat(rows, "\n")
end

-- Membership must preserve row content and order even when a learned name arrives mid-build.
for _, client in ipairs({"live", "forever", "classic", "classic_era", "classic_anniversary"}) do
    for _, scenario in ipairs({"empty", "single", "dense", "late"}) do
        local catalog, count = Fixture(client, source, scenario)()
        if previous then
            local baseline = Fixture(client, previous, scenario)()
            check(Trace(baseline) == Trace(catalog), client .. " " .. scenario .. " exact catalog order and placement parity")
        end
        check(#catalog >= 240, client .. " " .. scenario .. " retains all learned spells")
        if scenario == "dense" then
            local slot, stance = 0, 0
            for _, entry in ipairs(catalog) do
                if entry.action.type == "slot" and entry.action.id == 13 then slot = slot + 1 end
                if entry.place and entry.place.source == "stance" then stance = stance + 1 end
            end
            check(slot == 1 and stance == 12, client .. " renders synthesized equipment and stance placements")
            check(count <= 1000, client .. " resolves catalog family keys once instead of rescanning")
        elseif scenario == "late" then
            local late, placed = 0, 0
            for _, entry in ipairs(catalog) do
                if entry.action.id == 9001 then
                    late = late + 1
                    if entry.place then placed = placed + 1 end
                end
            end
            local rankSync = client == "forever" or client == "classic_era" or client == "classic_anniversary"
            check(late == 2 and placed == (rankSync and 0 or 2),
                client .. " uses the current key after the pending name becomes available")
        end
    end
end
print("Binding catalog: " .. checks .. " checks passed")
