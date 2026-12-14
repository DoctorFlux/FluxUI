-- Account gold exercises the production ledger, provider bridge and tooltip.
local checks = 0
local function expect(actual, expected, description)
    checks = checks + 1
    assert(actual == expected, description .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

local function copy(value)
    if type(value) ~= "table" then return value end
    local out = {}
    for key, child in pairs(value) do out[key] = copy(child) end
    return out
end

local function count(map)
    local result = 0
    for _ in pairs(map) do result = result + 1 end
    return result
end

local constants = { AllBagIndexes = {}, AllBankIndexes = {}, AllWarbandIndexes = {} }
local function char(name, realm, money, class, visible)
    return { money = money, details = { character = name, realm = realm, realmNormalized = realm,
        class = class, className = "MAGE", faction = "Alliance", show = { gold = visible } } }
end

local function boot(forever, db, settings, data, currentKey, player, bagSetup)
    local env = setmetatable({}, { __index = _G })
    env._G = env
    env.FLUX_API = { useAccountWideGoldLedger = not forever }
    env.FluxUIInventoryDB, env.FluxUIGoldLedger = db, settings
    local nativeMoney
    if bagSetup then
        local function hookScript(self, event, callback) self[event] = callback end
        local function addonLoaded(name) return bagSetup[name] == true end
        nativeMoney = { HookScript = hookScript }
        env.ContainerFrameCombinedBags = { MoneyFrame = nativeMoney, HookScript = hookScript }
        env.FluxUI_UsesAlternativeBagUI = function() return true end
        env.FluxUI_IsForeverGamepadUI = function() return bagSetup.gamepad == true end
        if bagSetup.legacy then
            env.IsAddOnLoaded = addonLoaded
        else
            env.C_AddOns = { IsAddOnLoaded = addonLoaded }
        end
        if bagSetup.Syndicator then
            env.Syndicator = { API = {} }
            env.Baganator = { API = {} }
        end
        if bagSetup.Bagnon then env.Bagnon = {} end
        if bagSetup.Bagnonium then env.Bagnonium = {} end
    end
    env.GetRealmName = function() return forever and "Forever" or "A Realm" end
    env.GetNormalizedRealmName = function() return forever and "Forever" or "ARealm" end
    env.GetAutoCompleteRealms = function() return {} end
    env.RegionalUniqueNamesEnabled = function() return forever end
    env.Constants = { CharacterNameSeparatorConsts = { CHARACTERNAME_SURNAME_SEPARATOR = " " } }
    env.Enum = { GameRule = { PvPRuleset = 1, RPRuleset = 2, HardcoreRuleset = 3 } }
    env.C_GameRules = { IsGameRuleActive = function(rule) return rule == 1 end }
    env.UnitName = function() return player:match("^(%S+) ?(.*)$") end
    env.UnitFactionGroup = function() return "Alliance" end
    env.UnitClass = function() return "Mage", "MAGE" end
    env.UnitRace = function() return "Human", "Human" end
    env.UnitSex = function() return 2 end
    local money, time = 50, 1000
    env.GetMoney = function() return money end
    env.GetServerTime = function() return time end
    env.GetMoneyString = function(value) return tostring(value) end
    local timers, pending, pendingReads = {}, {}, 0
    env.C_Timer = { NewTimer = function(delay, callback)
        local timer = { at = time + delay, callback = callback }
        function timer:Cancel() self.cancelled = true end
        timers[#timers + 1] = timer
        return timer
    end }
    local tooltip, frame, callback = {}, nil, nil
    function tooltip:SetOwner(owner) self.owner = owner end
    function tooltip:IsOwned(owner) return self.owner == owner end
    function tooltip:ClearLines() self.lines = {} end
    function tooltip:SetText(text) self.title = text end
    function tooltip:AddLine() end
    function tooltip:AddDoubleLine(label, amount) self.lines[#self.lines + 1] = { label, amount } end
    function tooltip:Show() self.shown = true end
    function tooltip:IsShown() return self.shown end
    function tooltip:HookScript(event, handler) self[event] = handler end
    function tooltip:Hide()
        self.shown = false
        if self.OnHide then self:OnHide() end
    end
    env.GameTooltip = tooltip
    env.CreateFrame = function()
        frame = { RegisterEvent = function() end, SetScript = function(self, _, f) self.onEvent = f end }
        return frame
    end
    local inv = { Syndicator = {}, HasWarband = function() return not forever end,
        Register = function(_, f) callback = f end }
    local transfers = {}
    inv.PendingGold = {GetObservedGold = function(owner, id)
        if id then pendingReads = pendingReads + 1 end
        local row, sent = pending[id], transfers[owner]
        local mail = row and (not row[3] or time < row[3]) and row[1] or 0
        local delivered = sent and math.max(0, sent[1] - (sent[3] or 0)) or 0
        if sent and sent[2] and time >= sent[2] then delivered = 0 end
        local mailDeadline = mail > 0 and row[3]
        local sentDeadline = delivered > 0 and sent[2]
        local deadline = mailDeadline and sentDeadline and math.min(mailDeadline, sentDeadline)
            or mailDeadline or sentDeadline or nil
        return mail + delivered, deadline, mail > 0 and row[4] or nil
    end}
    local ns = { Flux = { Inventory = inv } }
    for _, file in ipairs({ "Core/API/Name.lua", "Inventory/Store.lua", "Inventory/Syndicator/Sync.lua",
        "Inventory/Ledger.lua", "StatusBars/FluxGoldLedger.lua" }) do
        local chunk
        if setfenv then chunk = setfenv(assert(loadfile(file)), env)
        else chunk = assert(loadfile(file, "t", env)) end
        chunk("_FluxUI", ns)
    end
    local store = inv.Store
    local rosterReads, getAllCharacters = 0, store.GetAllCharacters
    store.GetAllCharacters = function()
        rosterReads = rosterReads + 1
        return getAllCharacters()
    end
    local localDB = store.GetSyncDB()
    inv.Ledger.ImportLegacyGold(localDB)
    store.EnsureCurrentCharacter()
    if data then
        env.Syndicator = { API = {
            GetAllCharacters = function()
                local names = {}
                for key in pairs(data.Characters) do names[#names + 1] = key end
                return names
            end,
            GetCharacter = function(key) return data.Characters[key] end,
            GetCurrentCharacter = function() return currentKey end,
            GetWarband = function() return data.Warband[1] end,
        } }
        expect(inv.Syndicator.Sync.Bind(localDB, data, constants, currentKey), true, "provider binds")
        store.SetUsesSyndicator(true)
    end
    frame.onEvent(frame, "PLAYER_ENTERING_WORLD", true, false)
    return { ledger = inv.Ledger, gold = env.FluxGoldLedger, store = store, db = localDB, tooltip = tooltip, nativeMoney = nativeMoney,
        settings = env.FluxUIGoldLedger, publish = callback, rosterReads = function() return rosterReads end,
        pending = pending, timers = timers, pendingReads = function() return pendingReads end,
        sentGold = function(entries)
            ns.Flux.AccountInventory = {GetObservedCharacterID = function(key) return key end}
            transfers = entries
        end,
        advance = function(value)
            time = value
            for i = 1, #timers do
                local timer = timers[i]
                if not timer.cancelled and not timer.fired and timer.at <= time then
                    timer.fired = true
                    timer.callback()
                end
            end
        end,
        money = function(value)
            money, time = value, time + 1
            store.SetCurrentMoney(value)
            env.FluxGoldLedger:OnAfterGoldBarUpdate(value)
        end }
end

local function rows(h)
    local indexed = {}
    for _, row in ipairs(h.gold:GetConfigLedgerIndex()) do
        expect(indexed[row.k], nil, "one config row per character")
        indexed[row.k] = row
    end
    return indexed
end

local function displayedAmount(tooltip, name)
    for _, line in ipairs(tooltip.lines) do
        if line[1]:find(name, 1, true) then return line[2] end
    end
end

local localDB = { Characters = {
    ["Mara-Fern-Forever"] = char("Mara-Fern", "Forever", 3500, "Mage"),
    ["Kira-Branch-Forever"] = char("Kira-Branch", "Forever", 9000, "Mage"),
    ["Rin-Unknown-Forever"] = char("Rin-Unknown", "Forever", 30, "Mage"),
    ["Tess-Frost-Forever"] = char("Tess-Frost", "Forever", 65, "Mage"),
} }
localDB.Characters["Tess-Frost-Forever"].details.goldRuleset = "PvP"
local settings = { deleted = { ["Mara-Fern-PvP"] = true, ["Kira Branch-PvP"] = true }, chars = {
    ["Kira-Branch-Forever"] = { name = "Kira-Branch", realmN = "Forever", m = 9000, t = 9999 },
} }
local provider = { Version = 2, Guilds = {}, Warband = { { money = 0 } }, Characters = {
    ["Mara Fern-PvP"] = char("Mara Fern", "PvP", 20, 8),
    ["Mara-Fern-PvP"] = char("Mara-Fern", "PvP", 2500),
    ["Mara-Fern-Forever"] = char("Mara-Fern", "Forever", 3500),
    ["Mara Birch-PvP"] = char("Mara Birch", "PvP", 60, 8),
    ["Mara-PvP"] = char("Mara", "PvP", 7000),
    ["Kira Branch-PvP"] = char("Kira Branch", "PvP", 35, 8, false),
    ["Kira-Branch-PvP"] = char("Kira-Branch", "PvP", 7000),
} }
local first = boot(true, localDB, settings, provider, "Mara Fern-PvP", "Mara Fern")
local beforePulses = first.rosterReads()
for money = 51, 150 do first.money(money) end
expect(first.rosterReads(), beforePulses, "closed tooltip leaves roster untouched over 100 balance events")
first.money(50)
local index = rows(first)
expect(count(index), 5, "Forever aliases collapse and distinct surnames survive")
expect(index["mara-fern"].m, 50, "current money replaces Syndicator and Flux balances")
expect(index["mara-birch"].m, 60, "another character with the same given name survives")
expect(index["kira-branch"].m, 35, "provider's real lower balance wins over stale aliases")
expect(index["kira-branch"].hidden, true, "legacy hide remains visible in settings only")
expect(first.gold:RestoreLedgerEntryByKey("kira-branch"), true, "legacy hidden row can be restored")
expect(provider.Characters["Kira Branch-PvP"].details.show.gold, false, "restore is local to FluxUI")
expect(first.gold:GetSummedContext(), 240, "visible totals sum each identity exactly once")
expect(count(provider.Characters), 8, "only the known-ruleset local alt is published")
expect(provider.Characters["Tess Frost-PvP"].money, 65, "local-only alt exports with provider identity")
expect(provider.Characters["Kira-Branch-Forever"], nil, "sync does not create a second alt identity")
expect(provider.Characters["Rin-Unknown-Forever"], nil, "unknown ruleset stays in the local ledger")
first.gold:ShowAccountGoldTooltip({})
expect(first.tooltip.lines[#first.tooltip.lines][2], "240", "tooltip renders account total")
first.money(0)
expect(rows(first)["mara-fern"].m, 0, "real zero overrides both snapshots")
expect(first.tooltip.lines[#first.tooltip.lines][2], "190", "visible tooltip reacts to live spending")
first.pending["mara-birch"] = { 0, 70, 2000 }
first.publish({ regions = { pendingGold = true } })
expect(displayedAmount(first.tooltip, "Mara Birch"), "60", "pending auctions stay out of Syndicator-backed wallet totals")
expect(first.tooltip.lines[#first.tooltip.lines][2], "190", "the Syndicator tooltip omits unobserved payouts")
first.pending["mara-birch"] = {70, 0, 2000}
first.publish({ regions = { pendingGold = true } })
expect(displayedAmount(first.tooltip, "Mara Birch"), "130  Mail", "a verified payout in the inbox appears in the shared gold view")
expect(provider.Characters["Mara Birch-PvP"].money, 60, "tooltip arithmetic keeps the provider's recorded wallet")
expect(first.gold:DeleteLedgerEntryByKey("mara-birch"), true, "hide uses stable canonical identity")

local solo = boot(true, copy(first.db), copy(first.settings), nil, nil, "Kira Branch")
expect(rows(solo)["rin-unknown"].m, 30, "unqualified legacy money survives provider removal")
expect(rows(solo)["mara-birch"].hidden, true, "hide survives switching providers")
expect(solo.store.GetCurrentCharacterName(), "Kira Branch-PvP", "standalone reuses restored identity")
solo.money(0)
expect(solo.db.Characters["Kira Branch-PvP"].money, 0, "standalone persists the exact current balance")
expect(solo.db.Characters["Kira-Branch-Forever"], nil, "standalone does not create a new alias")
expect(solo.store.GetCharacter("Kira-Branch-Forever"), solo.db.Characters["Kira Branch-PvP"],
    "inventory consumers can still read the current character by the native key")
local providerAgain = copy(provider)
local resumed = boot(true, copy(solo.db), copy(solo.settings), providerAgain, "Mara Fern-PvP", "Mara Fern")
expect(providerAgain.Characters["Kira Branch-PvP"].money, 0, "reenabling syncs an offline spend to zero")
expect(rows(resumed)["kira-branch"].m, 0, "provider selection keeps the reconciled zero")

local retailDB = { Characters = { ["Jay-ARealm"] = char("Jay", "A Realm", 0),
    ["Jay-BRealm"] = char("Jay", "BRealm", 100) }, Warband = { { money = 300 } } }
local retailSettings = { chars = { ["Jay-BRealm"] = { m = 900 } }, c = {
    ["Legacy@ARealm"] = { name = "Legacy", m = 125, t = 2 },
    ["LEGACY-ARealm"] = { name = "LEGACY", m = 500, t = 1 },
} }
local retail = boot(false, retailDB, retailSettings, nil, nil, "Jay")
expect(rows(retail)["jay@brealm"].m, 100, "Retail preserves same name on another realm")
expect(rows(retail)["legacy@arealm"].m, 125, "legacy migration selects latest observation")
expect(retailDB.Characters["Legacy-ARealm"].details.show.inventory, true,
    "legacy gold stub has the visibility fields needed by inventory providers")
local bag = { HookScript = function(self, key, fn) self[key] = fn end }
retail.gold:AttachBagMoneyTooltip(bag)
bag:OnEnter()
expect(retail.tooltip.lines[#retail.tooltip.lines - 1][1], "Warband bank", "bag tooltip includes a single bank row")
expect(retail.tooltip.lines[#retail.tooltip.lines][2], "575", "bank counted once in account total")
for i = 1, 15 do retailDB.Characters["Extra" .. i .. "-ARealm"] = char("Extra" .. i, "ARealm", 1) end
retail.gold:ShowAccountGoldTooltip({})
expect(#retail.tooltip.lines, 15, "tooltip limits displayed characters while retaining totals")
expect(retail.tooltip.lines[13][2], "6", "overflow includes all undisplayed characters")
expect(retail.tooltip.lines[15][2], "590", "account total includes overflow and bank")
retail.store.SetWarbandMoney(100)
retail.publish()
expect(retail.tooltip.lines[15][2], "390", "open tooltip refreshes after an account bank update")
retailDB.Characters["Remainder-ARealm"] = char("Remainder", "ARealm", 0)
retail.pending["remainder@arealm"] = { 1, 0, nil, true }
bag:OnEnter()
expect(retail.tooltip.lines[13][2], "~7", "bag tooltip overflow sums projected amounts and carries their estimate")
expect(retail.tooltip.lines[15][2], "~391", "the account tooltip total includes overflow, estimates and the bank once")

local settlements = boot(false, { Characters = { ["Alt-ARealm"] = char("Alt", "A Realm", 0) } },
    nil, nil, nil, "Jay")
settlements.pending["alt@arealm"] = { 0, 250, 1100, false, true }
settlements.pending["jay@arealm"] = { 100, 200, 1050 }
expect(settlements.gold:GetSummedContext(), 50, "non-tooltip totals use carried gold")
local walletRows, walletTotal = settlements.gold:GetSortedRowsInScope()
expect(walletRows[1].m, 50, "non-tooltip rows use carried gold")
expect(walletTotal, 50, "non-tooltip sorted rows return the carried total")
expect(settlements.pendingReads(), 0, "non-tooltip readers skip pending money")
settlements.gold:ShowAccountGoldTooltip({})
local shown = settlements.tooltip
expect(shown.lines[1][2], "150  Mail", "the character row adds wallet and observed inbox gold")
expect(shown.lines[#shown.lines][2], "150", "the total omits unobserved auction proceeds")
expect(#settlements.timers, 1, "the tooltip uses one expiry timer")
expect(settlements.timers[1].at, 1050, "observed inbox gold owns the deadline")
settlements.publish({ regions = { pendingGold = true } })
expect(#settlements.timers, 1, "an unchanged deadline is reused on refresh")
settlements.advance(1050)
expect(shown.lines[1][2], "50", "expired mail drops out even with a pending auction")
settlements.pending["jay@arealm"] = {300, 0, 1200}
settlements.pending["alt@arealm"] = {250, 0, 1200, true}
settlements.publish({ regions = { pendingGold = true } })
expect(shown.lines[1][2], "350  Mail", "a verified inbox adds the actual proceeds")
expect(shown.lines[2][2], "~250  Mail", "a partial inbox marks its observed cash")
expect(settlements.timers[2].at, 1200, "the observed mail owns the next deadline")
shown:Hide()
expect(settlements.timers[2].cancelled, true, "hiding the tooltip cancels the deadline")
local reads = settlements.pendingReads()
settlements.advance(1100)
settlements.publish({ regions = { pendingGold = true } })
expect(settlements.pendingReads(), reads, "closed tooltips do no roster work on deadlines or mail updates")
settlements.gold:ShowAccountGoldTooltip({})
expect(shown.lines[2][2], "~250  Mail", "reopening derives current delivery state and preserves the estimate marker")
settlements.pending["alt@arealm"] = nil
settlements.publish({ regions = { pendingGold = true } })
expect(#shown.lines, 3, "mail collection immediately removes the zero-wallet row")
expect(shown.lines[#shown.lines][2], "350", "collecting the estimated gold clears the estimate from the total")
settlements.pending["jay@arealm"] = nil
settlements.money(350)
settlements.publish({ regions = { pendingGold = true } })
expect(shown.lines[1][2], "350", "collecting the owner's mail preserves the amount and removes its suffix")
local goldMail = boot(false, {Characters = {["Alt-ARealm"] = char("Alt", "A Realm", 200)}},
    nil, nil, nil, "Jay")
goldMail.sentGold({["Alt-ARealm"] = {500, 1400}})
expect(goldMail.gold:GetSummedContext(), 750, "confirmed gold remains in the nonspecialized account total")
goldMail.gold:ShowAccountGoldTooltip({})
expect(displayedAmount(goldMail.tooltip, "Alt"), "700  Mail", "the recipient gets its own confirmed incoming gold")
expect(goldMail.timers[1].at, 1400, "the native gold tooltip refreshes when the tracked mail expires")
goldMail.sentGold({["Alt-ARealm"] = {500, 1400, 500}})
goldMail.publish({regions = {pendingGold = true}})
expect(displayedAmount(goldMail.tooltip, "Alt"), "200", "undelivered transfers leave the recipient total unchanged")
expect(goldMail.tooltip.lines[#goldMail.tooltip.lines][2], "250", "the visible account total excludes transit")
expect(goldMail.gold:GetSummedContext(), 250, "the summary excludes transit")
local trackedRows, trackedTotal = goldMail.gold:GetSortedRowsInScope()
expect(trackedRows[1].m, 200, "sorted gold rows exclude in-transit gold")
expect(trackedTotal, 250, "sorted account total excludes in-transit gold")
expect(goldMail.timers[1].cancelled, true, "transit alone schedules no tooltip expiry")
goldMail.sentGold({["Alt-ARealm"] = {500, 1400, 150}})
goldMail.publish({regions = {pendingGold = true}})
expect(displayedAmount(goldMail.tooltip, "Alt"), "550  Mail", "only the delivered portion is counted")
for _, legacy in ipairs({ false, true }) do
    local fallback = boot(true, nil, nil, nil, nil, "Jay Tester", { Baganator = true, legacy = legacy })
    expect(type(fallback.nativeMoney.OnEnter), "function", "native money hover attaches when only Baganator is marked loaded")
    fallback.pending["jay-tester"] = { 100, 200, 1050 }
    fallback.nativeMoney:OnEnter()
    expect(displayedAmount(fallback.tooltip, "Jay-Tester"), "150  Mail", "native bag fallback renders wallet and observed inbox cash")
end

local bagOwners = {
    { Baganator = true, Syndicator = true },
    { Baganator = true, Bagnon = true },
    { Baganator = true, Bagnonium = true },
    { Baganator = true, gamepad = true },
    {},
}
for _, owner in ipairs(bagOwners) do
    local existingOwner = boot(true, nil, nil, nil, nil, "Jay Tester", owner)
    expect(existingOwner.nativeMoney.OnEnter, nil, "an alternate or gamepad owner keeps its bag hover")
end

print("account_gold_ledger: " .. checks .. " checks passed")
