-- Exercise live inventory tooltip hooks with the actual Store and Summaries.
-- Pass a replacement Tooltip.lua as arg[1] for before/after replay.
local tooltipSource = arg[1] or "Inventory/Tooltip.lua"
local checks = 0
local function check(condition, message)
    checks = checks + 1
    assert(condition, message)
end

local function run(retail)
    local env = setmetatable({}, {__index = _G})
    env._G = env
    local ns = {Flux = {Inventory = {HasWarband = function() return retail end},
        Client = {isRetail = retail}, Safecall = function(fn) return fn() end}}
    local inventory = ns.Flux.Inventory
    local options, playerFaction, normalizedRealm, shift = {}, "Alliance", "Realm", false
    local sortCalls, concatCalls, summaryReads, providerReads, showCalls = 0, 0, 0, 0, 0
    env.FluxOptions = {GetStatusBarSettingsDB = function() return options end}
    env.UnitName = function() return "Main" end
    env.UnitFactionGroup = function() return playerFaction end
    env.GetNormalizedRealmName = function() return normalizedRealm end
    env.GetAutoCompleteRealms = function() return {"Realm"} end
    env.IsShiftKeyDown = function() return shift end
    env.RAID_CLASS_COLORS = {MAGE = {colorStr = "ff00aaff"}}
    env.table = setmetatable({
        sort = function(rows, cmp)
            sortCalls = sortCalls + 1
            return table.sort(rows, cmp)
        end,
        concat = function(...)
            concatCalls = concatCalls + 1
            return table.concat(...)
        end,
    }, {__index = table})
    local tip = {lines = {}, hooks = {}}
    local link = "|Hitem:123:0|h[Stock item]|h"
    function tip:GetItem() return "Stock item", link end
    function tip:GetName() return "GameTooltip" end
    function tip:IsForbidden() return false end
    function tip:AddLine(left) self.lines[#self.lines + 1] = left end
    function tip:AddDoubleLine(left, right) self:AddLine(left .. " => " .. right) end
    function tip:Show() showCalls = showCalls + 1 end
    function tip:HookScript(hook, fn) check(self.hooks[hook] == nil, "one legacy hook per script"); self.hooks[hook] = fn end
    env.GameTooltip = tip
    local postCall
    if retail then
        env.C_TooltipInfo = {}
        env.Enum = {TooltipDataType = {Item = 0}}
        env.TooltipDataProcessor = {AddTooltipPostCall = function(kind, fn)
            check(kind == 0 and not postCall, "register native item postcall once")
            postCall = fn
        end}
        env.TooltipUtil = {GetDisplayedItem = function(tooltip) return tooltip:GetItem() end}
    end
    assert(loadfile("Inventory/Store.lua", "t", env))("_FluxUI", ns)
    assert(loadfile("Inventory/Summaries.lua", "t", env))("_FluxUI", ns)
    assert(loadfile(tooltipSource, "t", env))("_FluxUI", ns)
    inventory.Tooltip.Start()
    inventory.Tooltip.Start()
    local store, summaries = inventory.Store, inventory.Summaries
    local getTooltipInfoByLink = summaries.GetTooltipInfoByLink
    function summaries.GetTooltipInfoByLink(...)
        summaryReads = summaryReads + 1
        return getTooltipInfoByLink(...)
    end
    local function hover(lines)
        tip.lines = {}
        local previousShows = showCalls
        if retail then
            postCall(tip)
        else
            tip.hooks.OnTooltipCleared()
            tip.hooks.OnTooltipSetItem(tip)
            tip.hooks.OnTooltipSetItem(tip)
        end
        check(table.concat(tip.lines, "\n") == table.concat(lines, "\n"), "tooltip lines differ:\n" .. table.concat(tip.lines, "\n"))
        check(showCalls - previousShows == (not retail and #lines > 0 and 1 or 0), "client-specific Show cadence")
    end
    local function row(name, locations)
        return "  " .. name .. " => |cff66bbff" .. locations .. "|r"
    end
    local function total(count)
        return "Inventory => |cff66bbffTotal |cffffffff" .. count .. "|r|r"
    end
    local function loc(label, count)
        return label .. " |cffffffff" .. count .. "|r"
    end
    local function character(db, name, realm, faction, class, race)
        local char = {details = {character = name, realmNormalized = realm, faction = faction,
            show = {inventory = true}, className = class, race = race, sex = 3},
            bags = {}, bank = {}, mail = {}, equipped = {}, void = {}, auctions = {}}
        local key = name .. "-" .. realm
        db.Characters[key] = char
        db.Summaries.Characters.ByRealm[realm] = db.Summaries.Characters.ByRealm[realm] or {}
        local counts = {}
        db.Summaries.Characters.ByRealm[realm][name] = {["item:123"] = counts}
        return char, counts
    end
    local db = store.GetDB()
    local main, mainCounts = character(db, "Main", "Realm", "Alliance", "MAGE", "Highmountain Tauren")
    local alt, altCounts = character(db, "Alt", "Other", "Horde")
    local another, anotherCounts = character(db, "Another", "Realm", "Alliance")
    mainCounts.bags, mainCounts.bank, mainCounts.mail, mainCounts.equipped, mainCounts.void, mainCounts.auctions = 1, 2, 3, 5, 6, 8
    altCounts.bags, anotherCounts.bags = 25, 2
    local mainLabel = (retail and "|A:raceicon128" or "|A:raceicon") .. "-highmountain-female:13:13|a |cff00aaffMain-Realm|r"
    local mixed = loc("Bags", 1) .. ", " .. loc("Bank", 2) .. ", " .. loc("Mail", 3)
        .. ", " .. loc("Equipped", 5) .. ", " .. loc("Void", 6) .. ", " .. loc("Auctions", 8)
    hover({" ", total(52), row("Alt-Other", loc("Bags", 25)), row(mainLabel, mixed), row("Another-Realm", loc("Bags", 2))})
    options.invTipShowEquipped = false
    options.invTipRaceIcons = false
    mainCounts.mail, altCounts.bags = 0, 3
    hover({" ", total(22), row("|cff00aaffMain-Realm|r", loc("Bags", 1) .. ", " .. loc("Bank", 2)
        .. ", " .. loc("Void", 6) .. ", " .. loc("Auctions", 8)), row("Alt-Other", loc("Bags", 3)),
        row("Another-Realm", loc("Bags", 2))})
    check(mainCounts.equipped == 5, "filter does not overwrite the account-wide source")
    options.invTipFactionOnly = true
    playerFaction = "Horde"
    hover({" ", total(3), row("Alt-Other", loc("Bags", 3))})
    normalizedRealm = "Other"
    hover({" ", total(3), row("Alt", loc("Bags", 3))})
    options.invTipConnectedRealms = true
    normalizedRealm = "Realm"
    hover({})
    options = {invTipShiftOnly = true, invTipRaceIcons = false, invTipBlankLine = false}
    local previousReads = summaryReads
    hover({})
    check(summaryReads == previousReads, "shift gate leaves summary cold")
    shift = true
    main.details.show.inventory = false
    alt.details.show.inventory = false
    another.bags[0] = {{link = link, itemID = 123, count = 9}}
    store.MarkPending("Another-Realm", "bags")
    hover({total(9), row("Another", loc("Bags", 9))})

    db.Summaries.Warband.Summary["item:123"] = 4
    local warband = row("Warband", loc("Bank", 4))
    hover(retail and {total(13), row("Another", loc("Bags", 9)), warband}
        or {total(9), row("Another", loc("Bags", 9))})

    env.FluxUIInventoryDB = nil
    db = store.GetDB()
    local dense = {total(25)}
    for index = 1, 25 do
        local name = ("Character%02d"):format(index)
        local _, counts = character(db, name, "Realm", "Alliance")
        counts.bags = 1
        if index <= 20 then dense[#dense + 1] = row(name, loc("Bags", 1)) end
    end
    dense[#dense + 1] = "  ..."
    hover(dense)

    -- Switching providers after startup still reads live rows and flags on every call.
    options = {invTipRaceIcons = false, invTipBlankLine = false, invTipConnectedRealms = true, invTipFactionOnly = true}
    local delegateRows = {{character = "Delegate", bags = 1}, {character = "Zero"}}
    env.Syndicator = {API = {GetInventoryInfo = function(itemLink, connected, faction)
        providerReads = providerReads + 1
        check(itemLink == link and connected and faction, "provider called with current link and flags")
        return {characters = delegateRows, guilds = {{guild = "Zed", bank = 4}, {guild = "Ace", bank = 4}},
            warband = {7}}
    end}}
    store.SetUsesSyndicator(true)
    local guildAce, guildZed = row("Ace", loc("Bank", 4)), row("Zed", loc("Bank", 4))
    local warSeven = row("Warband", loc("Bank", 7))
    hover(retail and {total(16), row("Delegate", loc("Bags", 1)), guildAce, guildZed, warSeven}
        or {total(9), row("Delegate", loc("Bags", 1)), guildAce, guildZed})
    delegateRows[1].bags, options.invTipShowGuild = 3, false
    hover(retail and {total(10), row("Delegate", loc("Bags", 3)), warSeven}
        or {total(3), row("Delegate", loc("Bags", 3))})
    check(providerReads == 2, "provider kept live through successive hovers")
    env.Syndicator.API.GetInventoryInfo = function() return {} end
    hover({})
    store.SetUsesSyndicator(false)
    playerFaction = "Alliance"
    hover(dense)
    if arg[2] == "--operations" then
        print(("%s summaryReads=%d sorts=%d concatenations=%d shows=%d"):format(
            retail and "Retail" or "Classic", summaryReads, sortCalls, concatCalls, showCalls))
    end
end

run(true)
run(false)
print(("Inventory tooltip presentation passed %d checks"):format(checks))
