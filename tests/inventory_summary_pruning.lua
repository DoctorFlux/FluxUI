-- Real Store/Summaries modules; saved data and native identity APIs isolated.
-- Optional argument: alternate Inventory/Summaries.lua for baseline replay.
local source = arg[1] or "Inventory/Summaries.lua"
local checks, failures = 0, 0
local function check(ok, label)
    checks = checks + 1
    if not ok then failures = failures + 1; print("FAIL " .. label) end
end

local function fixture(regional)
    local env = setmetatable({}, {__index = _G}); env._G = env
    local ns = {Flux = {Inventory = {snapshots = {}, HasWarband = function() return not regional end}}}
    env.UnitName = function() return "Main" end
    env.GetNormalizedRealmName = function() return "Realm" end
    local factionReads = 0
    env.UnitFactionGroup = function()
        factionReads = factionReads + 1
        return "Alliance"
    end
    env.GetAutoCompleteRealms = function() return {"Realm"} end
    local visits, profileWalks = 0, 0
    env.pairs = function(tbl)
        local db = env.FluxUIInventoryDB
        if db and tbl == db.Characters then profileWalks = profileWalks + 1 end
        local main = db and db.Summaries.Characters.ByRealm.Realm
        local summary = main and main.Main
        local iter, state, key = pairs(tbl)
        if tbl ~= summary then return iter, state, key end
        return function(st, previous)
            local k, value = iter(st, previous)
            if k ~= nil then visits = visits + 1 end
            return k, value
        end, state, key
    end
    if regional then
        ns.Flux.PlayerName = {
            UsesRegionalUniqueNames = function() return true end,
            GetFullName = function() return "Teller Example" end,
            GetRealmToken = function() return "Forever" end,
            GetSurnameSeparator = function() return " " end,
        }
        env.GetRealmName = function() return "Forever" end
    end
    assert(loadfile(arg[2] or "Inventory/Store.lua", "t", env))("_FluxUI", ns)
    if regional then assert(loadfile("Inventory/Ledger.lua", "t", env))("_FluxUI", ns) end
    assert(loadfile(source, "t", env))("_FluxUI", ns)
    local store, summaries = ns.Flux.Inventory.Store, ns.Flux.Inventory.Summaries
    local db = store.GetDB()
    local getGuild, guildReads = store.GetGuild, 0
    store.GetGuild = function(fullName)
        guildReads = guildReads + 1
        return getGuild(fullName)
    end
    local function character(name, realm, faction)
        local char = {details = {character = name, realmNormalized = realm,
            faction = faction or "Alliance", show = {inventory = true}},
            bags = {}, bank = {}, mail = {}, equipped = {}, void = {}, auctions = {}}
        db.Characters[name .. "-" .. realm] = char
        return char
    end
    local function item(id, count)
        return {itemID = id, link = "item:" .. id, count = count or 1}
    end
    local function generate(name, mode, id)
        store.MarkPending(name or "Main-Realm", mode or "bags")
        return summaries.GetTooltipInfoByItemID(id or 1)
    end
    local function rows(name, realm)
        local byRealm = db.Summaries.Characters.ByRealm[realm or "Realm"]
        return byRealm and byRealm[name or "Main"] or {}
    end
    return {env = env, store = store, summaries = summaries, db = db,
        character = character, item = item, generate = generate, rows = rows,
        visits = function() return visits end,
        tooltipWork = function() return profileWalks, guildReads, factionReads end}
end

local function rowCounts(rows)
    local retained, zero = 0, 0
    for _, row in pairs(rows) do
        retained = retained + 1
        local empty = true
        for _, count in pairs(row) do
            if count ~= 0 then empty = false; break end
        end
        if empty then zero = zero + 1 end
    end
    return retained, zero
end

-- One changing carried slot and a tooltip read after each real pending flush.
-- Count the production summary traversals, not assertions or fixture scans.
local burst = fixture()
local main = burst.character("Main", "Realm")
burst.db.Summaries.Characters.ByRealm.Realm = {Main = {}}
for id = 1, 2000 do
    main.bags[0] = {[1] = burst.item(id, id % 7 + 1)}
    local info = burst.generate(nil, "bags", id)
    if id % 100 == 0 then
        check(info.characters[1] and info.characters[1].bags == id % 7 + 1, "current replacement count " .. id)
        check(rowCounts(burst.rows()) == 1, "replacement history does not retain empty rows " .. id)
    end
end
local retained, zero = rowCounts(burst.rows())
local walks = burst.visits()
check(retained == 1 and zero == 0, "summary retains only currently represented item")
check(walks <= 6000, "replacement summary traversal remains linear")
local current = burst.rows()["item:2000"]
main.bags[0][1].count = 9
burst.generate(nil, "bags", 2000)
check(burst.rows()["item:2000"] == current and current.bags == 9, "count-only refresh preserves live row identity")
local missing = burst.summaries.GetTooltipInfoByItemID(1)
check(type(missing.characters) == "table" and #missing.characters == 0
    and type(missing.guilds) == "table" and #missing.guilds == 0
    and type(missing.warband) == "table" and missing.warband[1] == 0,
    "removed bag-only key has the same zero-result shape as a fresh absent key")
main.bags = {}
burst.generate(nil, "bags", 2000)
check(next(burst.rows()) == nil, "last carried item leaves no zero summary")
check(#burst.summaries.GetTooltipInfoByLink("item:2000").characters == 0, "link query removes stale owner after empty bags")

-- Preserve facts from every other character location through partial bag work.
local f = fixture()
main = f.character("Main", "Realm")
main.bags = {[0] = {[1] = f.item(10, 2), [2] = f.item(20, 1)}}
main.bank = {[-1] = {[1] = f.item(10, 3), [2] = f.item(21, 2)}}
main.mail = {[1] = f.item(10, 4), [2] = f.item(22, 3)}
main.equipped = {[1] = f.item(10, 5), [2] = f.item(23, 4)}
main.void = {[1] = {[1] = f.item(10, 6), [2] = f.item(24, 5)}}
main.auctions = {[1] = f.item(10, 7), [2] = f.item(25, 6)}
f.generate(nil, "all", 10)
local shared = f.rows()["item:10"]
for _, field in ipairs({"bags", "bank", "mail", "equipped", "void", "auctions"}) do
    check(shared[field] == ({bags=2,bank=3,mail=4,equipped=5,void=6,auctions=7})[field], "full summary populates " .. field)
end
main.bags = {[0] = {[1] = f.item(30, 8)}}
f.generate(nil, "bags", 10)
check(f.rows()["item:10"] == shared and shared.bags == 0, "partial refresh retains nonbag row identity")
for _, field in ipairs({"bank", "mail", "equipped", "void", "auctions"}) do
    check(shared[field] == ({bank=3,mail=4,equipped=5,void=6,auctions=7})[field], "partial refresh keeps " .. field)
end
for id = 21, 25 do check(f.rows()["item:"..id] ~= nil, "location-only key retained " .. id) end
check(f.rows()["item:20"] == nil and f.rows()["item:30"].bags == 8, "only vanished bag-only key is pruned")
f.rows()["item:31"] = {bags = 0, futureCount = 2}
main.bags = {}
f.generate(nil, "bags", 10)
check(f.rows()["item:31"].futureCount == 2, "unknown nonzero location fields are conservatively retained")
check(f.rows()["item:30"] == nil and f.rows()["item:10"].bank == 3, "empty bags preserve real nonbag facts")

-- Full rebuild still removes obsolete nonbag facts using current source data.
main.bank, main.mail, main.equipped, main.void, main.auctions = {}, {}, {}, {}, {}
main.bags = {[0] = {[1] = f.item(40, 2)}}
f.generate(nil, "all", 40)
check(rowCounts(f.rows()) == 1 and f.rows()["item:40"].bags == 2, "full refresh replaces all old location facts")

-- Another character, guild and warband records must not be pruned with Main.
local alt = f.character("Alt", "Realm")
alt.mail = {[1] = f.item(40, 11)}
f.generate("Alt-Realm", "all", 40)
local guild = {details = {guild = "Guild", realm = "Realm", faction = "Alliance", show = {inventory = true}},
    bank = {[1] = {isViewable = true, slots = {[1] = f.item(40, 12)}}}}
f.db.Guilds["Guild-Realm"] = guild
f.db.Warband[1].bank = {[1] = {slots = {[1] = f.item(40, 13)}}}
f.store.MarkGuildPending("Guild-Realm"); f.store.MarkWarbandPending()
local info = f.summaries.GetTooltipInfoByItemID(40)
check(#info.characters == 2 and #info.guilds == 1 and info.guilds[1].bank == 12
    and info.warband[1] == 13, "shared query includes character/guild/warband facts")
main.bags = {}; f.generate(nil, "bags", 40)
info = f.summaries.GetTooltipInfoByItemID(40)
check(#info.characters == 1 and info.characters[1].character == "Alt"
    and info.characters[1].mail == 11, "main empty refresh preserves offline character ownership")
check(info.guilds[1].bank == 12 and info.warband[1] == 13, "character pruning leaves guild and warband summaries intact")
check(f.rows("Alt")["item:40"].mail == 11, "offline cache unchanged")
alt.mail = {}; f.generate("Alt-Realm", "all", 40)
info = f.summaries.GetTooltipInfoByItemID(40)
check(#info.characters == 0 and #info.guilds == 1 and info.warband[1] == 13, "offline full refresh also preserves zero-result shape")

-- Existing filtering and optional external-provider handoff remain unchanged.
main.bags = {[0] = {[1] = f.item(50, 2)}}
alt.bags = {[0] = {[1] = f.item(50, 3)}}
alt.details.faction = "Horde"
local remote = f.character("Remote", "Other")
remote.bags = {[0] = {[1] = f.item(50, 4)}}
f.generate(nil, "all", 50); f.generate("Alt-Realm", "all", 50); f.generate("Remote-Other", "all", 50)
check(#f.summaries.GetTooltipInfoByItemID(50).characters == 3, "unfiltered ownership remains complete")
check(#f.summaries.GetTooltipInfoByItemID(50, true, false).characters == 2, "connected realm filter retained")
check(#f.summaries.GetTooltipInfoByItemID(50, false, true).characters == 2, "faction filter retained")
alt.details.show.inventory = false
check(#f.summaries.GetTooltipInfoByItemID(50).characters == 2, "hidden character setting retained")
local sentinel = {characters = {{character = "External", bags = 77}}, guilds = {}, warband = {0}}
local externalCalls = 0
f.env.Syndicator = {API = {GetInventoryInfoByItemID = function(id, connected, faction)
    externalCalls = externalCalls + 1
    check(id == 50 and connected and faction, "external query flags retained")
    return sentinel
end}}
main.bags = {[0] = {[1] = f.item(60, 6)}}
f.store.MarkPending("Main-Realm", "bags")
f.store.SetUsesSyndicator(true)
check(f.summaries.GetTooltipInfoByItemID(50, true, true) == sentinel and externalCalls == 1,
    "external provider owns query without rebuilding builtin summaries")
check(f.rows()["item:50"].bags == 2, "delegated query leaves builtin cache intact")
f.store.SetUsesSyndicator(false)
info = f.summaries.GetTooltipInfoByItemID(60)
check(f.rows()["item:50"] == nil and info.characters[1].bags == 6, "builtin handoff processes pending facts and prunes departed bags")
local empty = f.summaries.GetTooltipInfo(nil)
check(#empty.characters == 0 and #empty.guilds == 0 and empty.warband[1] == 0, "nil key keeps empty API result shape")

-- A tooltip over a populated account visits its ordinary owner list once.
-- Guilds whose summary has no matching item must not re-open the Store.
local roster = fixture()
local characterSummaries, guildSummaries = {}, {}
roster.db.Summaries.Characters.ByRealm.Realm = characterSummaries
roster.db.Summaries.Guilds.ByRealm.Realm = guildSummaries
for i = 1, 40 do
    local name = "Alt" .. i
    roster.character(name, "Realm")
    characterSummaries[name] = {["item:123"] = {bags = i}}
end
for i = 1, 24 do
    local name = "Guild" .. i
    roster.db.Guilds[name .. "-Realm"] = {
        details = {guild = name, realm = "Realm", faction = "Alliance", show = {inventory = true}},
    }
    guildSummaries[name] = {["item:" .. i] = {bank = i}}
end
guildSummaries.Guild15["item:123"] = {bank = 12}
local profilesBefore, guildsBefore, factionBefore = roster.tooltipWork()
for _ = 1, 50 do
    local hit = roster.summaries.GetTooltipInfoByLink("item:123")
    check(#hit.characters == 40 and #hit.guilds == 1 and hit.guilds[1].bank == 12,
        "tooltip preserves all matching character and guild records")
    local miss = roster.summaries.GetTooltipInfoByLink("item:124")
    check(#miss.characters == 0 and #miss.guilds == 0, "tooltip preserves an item with no owners")
end
local profilesAfter, guildsAfter, factionAfter = roster.tooltipWork()
check(profilesAfter - profilesBefore == 100, "each canonical tooltip traverses the profile map once")
check(guildsAfter - guildsBefore == 50, "only matching guild rows look up current guild details")
check(factionAfter == factionBefore, "the native faction reader runs only when faction filtering is enabled")
roster.db.Guilds["Guild15-Realm"].details.faction = "Horde"
check(#roster.summaries.GetTooltipInfoByLink("item:123", false, true).guilds == 0,
    "matching stored guild rows still respect the current faction filter")
roster.db.Guilds["Guild15-Realm"].details.show.inventory = false
check(#roster.summaries.GetTooltipInfoByLink("item:123").guilds == 0,
    "matching stored guild rows still respect current visibility")

-- A normalized legacy bucket is only valid for a unique physical owner.
-- Hiding one duplicate does not make the other compatible with that cache.
local alias = fixture()
local legacy = alias.character("Legacy", "Realm")
local mirror = alias.character("Mirror", "Realm")
legacy.details.character, mirror.details.character = "Resolved", "Resolved"
alias.db.Summaries.Characters.ByRealm.Realm = {
    Resolved = {["item:123"] = {bags = 91}},
    Legacy = {["item:123"] = {bags = 2}},
    Mirror = {["item:123"] = {bags = 3}},
}
local ambiguous = alias.summaries.GetTooltipInfoByItemID(123).characters
check(#ambiguous == 2 and ambiguous[1].bags + ambiguous[2].bags == 5,
    "ambiguous normalized bucket keeps separate physical-key counts")
mirror.details.show.inventory = false
local hiddenMirror = alias.summaries.GetTooltipInfoByItemID(123).characters
check(#hiddenMirror == 1 and hiddenMirror[1].bags == 2, "hidden aliases still reserve the shared key")
alias.db.Characters["Mirror-Realm"] = nil
local uniqueAlias = alias.summaries.GetTooltipInfoByItemID(123).characters
check(#uniqueAlias == 1 and uniqueAlias[1].bags == 91, "removing the other owner makes the normalized bucket usable")
alias.character("Resolved", "Realm")
local physicalOwner = alias.summaries.GetTooltipInfoByItemID(123).characters
check(#physicalOwner == 2 and physicalOwner[1].bags + physicalOwner[2].bags == 93,
    "physical owner reserves the normalized bucket for its own record")
alias.db.Characters["Resolved-Realm"] = nil
alias.db.Summaries.Characters.ByRealm.Realm.Resolved = {}
check(#alias.summaries.GetTooltipInfoByItemID(123).characters == 0,
    "an empty authoritative normalized bucket does not revive stale physical-key stock")

-- The built-in tracker can inherit a provider key and later write the same
-- active profile using the client's native display identity.
local forever = fixture(true)
local owner = forever.character("Teller Example", "PvP")
owner.goldSeenAt = 2
local otherRuleset = forever.character("Teller Example", "PvE")
otherRuleset.goldSeenAt = 1
local differentOwner = forever.character("Keeper Example", "PvP")
owner.bank = {[-1] = {[1] = forever.item(2512, 1998)}}
otherRuleset.bank = {[-1] = {[1] = forever.item(2512, 17)}}
differentOwner.bank = {[-1] = {[1] = forever.item(2512, 23)}}
forever.generate("Teller Example-PvP", "all", 2512)
forever.generate("Teller Example-PvE", "all", 2512)
forever.generate("Keeper Example-PvP", "all", 2512)
check(forever.store.EnsureCurrentCharacter() == owner, "regional login selects the provider-born PvP record")
check(forever.store.GetCharacter("Teller-Example-Forever") == owner,
    "native full key is a lookup alias for the selected physical record")
check(forever.db.Characters["Teller-Example-Forever"] == nil, "native alias has no second physical record")

local function checkRegionalRows(info, expectedRows, count, label)
    local total, otherCounts = 0, {}
    for _, row in ipairs(info.characters) do
        total = total + row.bank
        otherCounts[row.bank] = true
    end
    check(#info.characters == expectedRows and total == count and otherCounts[17] and otherCounts[23], label)
end

info = forever.generate("Teller Example-PvP", "all", 2512)
checkRegionalRows(info, 3, 2038, "shared regional record contributes its 1998 bank arrows only once")
owner.bank[-1][1].count = 1740
info = forever.generate("Teller Example-PvP", "all", 2512)
checkRegionalRows(info, 3, 1780, "active regional bank refresh beats a stale provider summary")
owner.bank = {}
info = forever.generate("Teller Example-PvP", "all", 2512)
checkRegionalRows(info, 2, 40, "an authoritative empty regional bank suppresses stale alias stock")
checkRegionalRows(forever.summaries.GetTooltipInfoByLink("item:2512"), 2, 40,
    "link tooltip preserves both independent profiles and omits departed stock")

forever.db.Summaries.Warband.Summary["item:2512"] = 99
local cached = forever.summaries.GetTooltipInfoByItemID(2512)
check(cached.warband == nil and forever.store.GetWarband() == nil,
    "Forever ignores saved Warband stock even while preserving normal character bank stock")
local providerInfo = {characters = cached.characters, guilds = {}, warband = {99}}
forever.env.Syndicator = {API = {
    GetInventoryInfo = function() return providerInfo end,
    GetInventoryInfoByItemID = function() return providerInfo end,
}}
forever.store.SetUsesSyndicator(true)
check(forever.summaries.GetTooltipInfoByLink("item:2512").warband == nil
    and forever.summaries.GetTooltipInfoByItemID(2512).warband == nil
    and providerInfo.warband[1] == 99,
    "unsupported provider rows are filtered without changing Syndicator's result")

print(string.format("inventory summary pruning: %d checks, %d failures; replacement rows=%d zero=%d row walks=%d",
    checks, failures, retained, zero, walks))
if failures > 0 then os.exit(1) end
