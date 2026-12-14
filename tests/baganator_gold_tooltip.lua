local checks = 0
local function expect(actual, expected, message)
    checks = checks + 1
    assert(actual == expected, message .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

local env = setmetatable({}, { __index = _G })
env._G = env

local function Frame()
    local frame = { scripts = {}, hooks = {}, events = {} }
    function frame:SetScript(name, script)
        self.scripts[name] = script
        self.hooks[name] = nil
    end
    function frame:GetScript(name) return self.scripts[name] end
    function frame:HookScript(name, callback)
        local hooks = self.hooks[name] or {}
        self.hooks[name] = hooks
        hooks[#hooks + 1] = callback
    end
    function frame:RegisterEvent(event) self.events[event] = true end
    function frame:UnregisterEvent(event) self.events[event] = nil end
    function frame:IsEventRegistered(event) return self.events[event] end
    function frame:Run(name, ...)
        if self.scripts[name] then self.scripts[name](self, ...) end
        for _, fn in ipairs(self.hooks[name] or {}) do fn(self, ...) end
    end
    return frame
end

local function Cell(text)
    return {
        GetText = function(self) return self.text end,
        SetText = function(self, value) self.text = value end,
        IsShown = function(self) return self.text ~= nil end,
        text = text,
    }
end

local tooltip = { showCount = 0 }
function tooltip:GetName() return "GameTooltip" end
function tooltip:Show() self.showCount = self.showCount + 1; self.shown = true end
function tooltip:Hide() self.shown = false end
function tooltip:IsShown() return self.shown end
function tooltip:IsOwned(owner) return self.owner == owner end
function tooltip:NumLines() return self.lines end
function tooltip:Text(index) return env["GameTooltipTextRight" .. index]:GetText() end
function tooltip:AddDoubleLine(left, right)
    local index = self.lines + 1
    self.lines = index
    env["GameTooltipTextLeft" .. index] = Cell(left)
    env["GameTooltipTextRight" .. index] = Cell(right)
end
function tooltip:AddLine(left) self:AddDoubleLine(left) end
env.GameTooltip = tooltip

local guildIcon = "|A:communities-guildbanner-background:13:13|a"
local raceIcon = "|A:raceicon-human-male:13:13|a"
local function Character(name, realm, money, faction, hidden)
    return { money = money, details = { character = name, realm = realm, realmNormalized = realm, faction = faction,
        show = { gold = not hidden } } }
end
local records = {
    ["Mira-Local"] = Character("Mira", "Local", 500, "Alliance"),
    ["Drew-Local"] = Character("Drew", "Local", 100, "Alliance"),
    ["Drew-Connected"] = Character("Drew", "Connected", 200, "Alliance"),
    ["Rook-Local"] = Character("Rook", "Local", 400, "Alliance"),
    ["Rook-Distant"] = Character("Rook", "Distant", 900, "Alliance"),
    ["Mira-Connected"] = Character("Mira", "Connected", 700, "Horde"),
    ["Secret-Local"] = Character("Secret", "Local", 900, "Alliance", true),
}
local guilds = {
    ["Mira-Local"] = { money = 800, details = { realm = "Local", faction = "Alliance", show = { gold = true } } },
    ["Hidden-Local"] = { money = 100, details = { realm = "Local", faction = "Alliance", show = { gold = false } } },
    ["Remote-Distant"] = { money = 100, details = { realm = "Distant", faction = "Alliance", show = { gold = true } } },
    ["Other-Local"] = { money = 100, details = { realm = "Local", faction = "Horde", show = { gold = true } } },
}
local realmReads = 0
env.Syndicator = {
    API = {
        GetCurrentCharacter = function() return "Mira-Local" end,
        GetCharacter = function(key) return records[key] end,
        GetAllCharacters = function()
            local keys = {}
            for key in pairs(records) do keys[#keys + 1] = key end
            return keys
        end,
        GetAllGuilds = function()
            local keys = {}
            for key in pairs(guilds) do keys[#keys + 1] = key end
            return keys
        end,
        GetGuild = function(key) return guilds[key] end,
        GetWarband = function() return { money = 300 } end,
    },
    Utilities = {
        GetConnectedRealms = function() realmReads = realmReads + 1; return { "Local", "Connected" } end,
        GetGuildIcon = function() return guildIcon end,
    },
}

local shift = false
env.IsShiftKeyDown = function() return shift end
local function Widget()
    local widget = { Money = {}, MoneyButton = Frame(), modifier = Frame(), visible = true, nativeDraws = 0 }
    function widget:GetChildren() return self.MoneyButton, self.modifier end
    function widget:IsVisible() return self.visible end
    local function Draw()
        widget.nativeDraws = widget.nativeDraws + 1
        tooltip.owner = widget.Money
        local summary = widget.summary or tostring(records["Mira-Local"].money + 1500)
        local current = records["Mira-Local"].money
        local lines = shift and {
            { "Account gold", "|cffffffff" .. tostring(current + 3600) .. "|r" }, { " " },
            { "Warband", "300" }, { " ", "" }, { "Connected (2)", "900" },
            { "Distant (1)", "900" }, { "Local (3)", tostring(current + 500) }, { " ", "" },
            { "Mira-Local", "800" }, { "Remote-Distant", "100" }, { "Other-Local", "100" },
        } or {
            { "Realm gold", "|cffffffff" .. summary .. "|r" }, { " " },
            { raceIcon .. " |cffffffffMira|r", tostring(records["Mira-Local"].money) },
            { "Drew", "100" }, { "Drew-Connected", "200" }, { "Rook", "400" },
            { guildIcon .. " |cffffffffMira|r", "800" }, { "Secret", "900" }, { "Hold Shift" },
        }
        tooltip.lines = #lines
        for i, line in ipairs(lines) do
            env["GameTooltipTextLeft" .. i] = Cell(line[1])
            env["GameTooltipTextRight" .. i] = Cell(line[2])
        end
        tooltip:Show()
    end
    widget.MoneyButton:SetScript("OnEnter", function()
        Draw()
        widget.modifier:RegisterEvent("MODIFIER_STATE_CHANGED")
        widget.modifier:SetScript("OnEvent", Draw)
    end)
    widget.MoneyButton:SetScript("OnLeave", function()
        widget.modifier:UnregisterEvent("MODIFIER_STATE_CHANGED")
        tooltip:Hide()
    end)
    return widget
end

local pending = {
    ["Mira-Local"] = { 600, "Mail + AH", false, 100 },
    ["Drew-Local"] = { 100, "Mail", false, 200 },
    ["Drew-Connected"] = { 300, "AH", true, 110 },
    ["Rook-Local"] = { 100, "Mail", false, 120 },
    ["Rook-Distant"] = { 200, "AH", true, 130 },
    ["Secret-Local"] = { 300, "Mail", false, 140 },
}
local tracked

env.FluxGoldLedger = {
    ProjectCharacterMoney = function(_, carried, id, exchangeID)

        local row = pending[id]
        if row then return carried + row[1], row[2], row[3], row[4] end
        return carried
    end,
    FormatProjectedMoney = function(_, combined, label, estimate)
        return (estimate and "~" or "") .. combined .. (label and " " .. label or "")
    end,
    TrackTooltip = function(_, anchor, refresh, deadline)
        tracked = { anchor = anchor, refresh = refresh, deadline = deadline }
    end,
    StopTrackingTooltip = function(_, anchor)
        if tracked and tracked.anchor == anchor then tracked = nil end
    end,
}

local bag = Widget()
local registered
local entry = { regionType = "ButtonFrame", region = { CurrencyWidget = bag } }
env.Baganator = { Constants = { IsClassic = false }, API = { Skins = {
    GetAllFrames = function() return { entry } end,
    RegisterListener = function(listener) registered = listener end,
} } }
local ns = { Flux = { Client = { isForever = true }, Inventory = { Ledger = {
    GetCharacterIdentity = function(key) return key end,
    IndexGoldCharacters = function(characters)
        local keys = {}
        for key in pairs(characters) do keys[key] = key end
        return keys
    end,
    IsMoney = function(money) return type(money) == "number" and money >= 0 end,
} } } }
local file = "BaganatorCompat/FluxBaganator_Gold.lua"
local script
if setfenv then
    script = assert(loadfile(file))
    setfenv(script, env)
else
    script = assert(loadfile(file, "t", env))
end
local available = env.Baganator
local loadFrame
env.Baganator = nil
env.CreateFrame = function()
    loadFrame = Frame()
    return loadFrame
end
script("_FluxUI", ns)
expect(loadFrame:IsEventRegistered("ADDON_LOADED"), true, "the bridge waits for a late-loading Baganator")
env.Baganator = available
loadFrame:Run("OnEvent", "ADDON_LOADED", "Syndicator")
expect(registered, nil, "unrelated addon load does not activate the bridge")
loadFrame:Run("OnEvent", "ADDON_LOADED", "Baganator")
expect(loadFrame:IsEventRegistered("ADDON_LOADED"), nil, "the stock addon load retires the bridge listener")
env.FluxBaganatorCompat.InitGoldTooltip()
env.FluxBaganatorCompat.InitGoldTooltip()
registered(entry)
expect(#bag.MoneyButton.hooks.OnEnter, 1, "discovery only attaches one hook to the stock money button")
expect(realmReads, 0, "inactive buttons do no roster work")

bag.MoneyButton:Run("OnEnter")
expect(tooltip.owner, bag.Money, "currency widget's original owner is used")
expect(tooltip:Text(1), "|cffffffff~3000|r", "the checked summary adds the visible pending cash and keeps its native color")
expect(tooltip:Text(3), "1100 Mail + AH", "character carry and both sources are combined")
expect(tooltip:Text(4), "100", "an ambiguous character label is preserved")
expect(tooltip:Text(5), "~500 AH", "a qualified name resolves and shows its estimate")
expect(tooltip:Text(6), "500 Mail", "an out-of-scope alias cannot block a connected alias")
expect(tooltip:Text(7), "800", "an identical guild name keeps its own amount")
expect(tooltip:Text(8), "900", "a hidden provider character cannot accidentally match")
expect(tracked.anchor, bag.Money, "the native hover uses the shared tracker")
expect(tracked.deadline, 100, "the first visible transition owns the deadline")

bag.summary = "2575"
tracked.refresh(tracked.anchor)
expect(tooltip:Text(1), "|cffffffff2575|r", "an unverified stock total is preserved")
bag.summary = nil

shift = true
bag.modifier:Run("OnEvent", "MODIFIER_STATE_CHANGED")
expect(tooltip:Text(1), "|cffffffff~5400|r", "Shift adds account-wide pending gold once")
expect(tooltip:Text(3), "300", "native Warband balance is preserved")
expect(tooltip:Text(5), "~1200", "the sorted connected realm group adds its verified payout")
expect(tooltip:Text(6), "~1100", "the account view includes an out-of-scope normal realm")
expect(tooltip:Text(7), "1800", "the local realm group combines carried, incoming, and mail")
expect(tooltip:Text(9), "800", "native guild gold is preserved")
expect(tooltip:Text(13), "~500 AH", "account view appends a compact pending character line")
expect(tooltip:Text(15), "1100 Mail + AH", "account view reports the same character calculation")
expect(tooltip:NumLines(), 17, "only visible characters with pending gold receive detail rows")
expect(tracked.deadline, 100, "account view keeps the shared character wake-up active")
pending["Mira-Local"] = { 600, "Mail", false, 130 }
tracked.refresh(tracked.anchor)
expect(tooltip:Text(15), "1100 Mail", "account rollover refreshes compact sources without duplicating money")
expect(tooltip:NumLines(), 17, "stock refresh rebuilds the account detail rows once")
pending["Mira-Local"] = { 600, "Mail + AH", false, 100 }
shift = false
bag.modifier:Run("OnEvent", "MODIFIER_STATE_CHANGED")
expect(tooltip:Text(3), "1100 Mail + AH", "releasing Shift enhances the stock character view again")

pending["Mira-Local"] = { 600, "Mail", false, 130 }
tracked.refresh(tracked.anchor)
expect(tooltip:Text(3), "1100 Mail", "an elapsed payout updates the source without adding its value twice")
expect(tracked.deadline, 110, "the next account row owns the wake-up")
pending["Mira-Local"] = nil
records["Mira-Local"].money = 1100
tracked.refresh(tracked.anchor)
expect(tooltip:Text(3), "1100", "collection restores stock currency row rendering")
expect(#bag.modifier.hooks.OnEvent, 1, "refreshes reuse the native modifier hook")

local old = tracked
bag.MoneyButton:Run("OnLeave")
expect(tracked, nil, "leaving releases the account hover")
expect(bag.modifier:IsEventRegistered("MODIFIER_STATE_CHANGED"), nil, "leaving releases Baganator's native event")
expect(tooltip:IsShown(), false, "the existing leave handler hides the tooltip")
local draws = bag.nativeDraws
old.refresh(old.anchor)
expect(bag.nativeDraws, draws, "an old refresh cannot reopen the tooltip")

bag.MoneyButton:Run("OnEnter")
shift = true
bag.modifier:Run("OnEvent", "MODIFIER_STATE_CHANGED")
shift = false
bag.modifier:Run("OnEvent", "MODIFIER_STATE_CHANGED")
expect(tooltip:Text(5), "~500 AH", "the second hover restores its post-hook after the native modifier script changes")
expect(#bag.modifier.hooks.OnEvent, 1, "the second hover retains only one modifier hook")
bag.MoneyButton:Run("OnLeave")

local bank = Widget()
registered({ regionType = "ButtonFrame", region = { Character = { CurrencyWidget = bank } } })
bank.MoneyButton:Run("OnEnter")
expect(tooltip.owner, bank.Money, "new bank character widgets attach through skin registration")
expect(tooltip:Text(5), "~500 AH", "new widgets use the same presentation")
bank.MoneyButton:Run("OnHide")
expect(tracked, nil, "hiding the money button retires its tracker")

for key in pairs(pending) do pending[key] = nil end
ns.Flux.AccountInventory = {GetObservedCharacterID = function(key) return "exchange:" .. key end}
ns.Flux.Inventory.Ledger.GetDisplayWallet = function(id, money)
    return id == "exchange:Mira-Local" and money - 130 or money
end
local gold = env.FluxGoldLedger
local format, track, stop = gold.FormatProjectedMoney, gold.TrackTooltip, gold.StopTrackingTooltip
local observed = 0
ns.Flux.Inventory.PendingGold = {
    GetObservedGold = function(id) return id == "exchange:Rook-Local" and observed or 0 end,
}
local ledgerFile = "StatusBars/FluxGoldLedger.lua"
local loadLedger
if setfenv then loadLedger = setfenv(assert(loadfile(ledgerFile)), env)
else loadLedger = assert(loadfile(ledgerFile, "t", env)) end
loadLedger("_FluxUI", ns)
gold.FormatProjectedMoney, gold.TrackTooltip, gold.StopTrackingTooltip = format, track, stop
bag.MoneyButton:Run("OnEnter")
expect(tooltip:Text(3), "970", "the sender shows the debit while its Syndicator wallet is stale")
expect(tooltip:Text(6), "400", "the recipient wallet excludes undelivered gold")
expect(tooltip:Text(1), "|cffffffff2470|r", "the realm total excludes undelivered gold and postage")
shift = true
bag.modifier:Run("OnEvent", "MODIFIER_STATE_CHANGED")
expect(tooltip:Text(1), "|cffffffff4570|r", "the account-wide tooltip also excludes the transit")
observed = 100
tracked.refresh(tracked.anchor)
expect(tooltip:Text(1), "|cffffffff4670|r", "the account-wide total adds only the observed cash")
shift = false
bag.modifier:Run("OnEvent", "MODIFIER_STATE_CHANGED")
expect(tooltip:Text(6), "500 Mail", "the observed recipient cash is resolved by scoped identity")
expect(records["Mira-Local"].money, 1100, "the bridge never rewrites the Syndicator record")
print("baganator_gold_tooltip: " .. checks .. " checks passed")
