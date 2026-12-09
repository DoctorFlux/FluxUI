-- Whole CharacterInfo stat owners with a simulated native event dispatcher.
local sourceRoot = (arg[0]:match("^(.*)[/\\]") or ".") .. "/../"
local baseline = arg[1] == "--baseline"
local cycles = tonumber(arg[2]) or 1000
local checks = 0
local function check(value, label)
    assert(value, label)
    checks = checks + 1
end

local statEvents = { "UNIT_DAMAGE", "UNIT_ATTACK_SPEED", "UNIT_RANGEDDAMAGE", "UNIT_ATTACK",
    "UNIT_RESISTANCES", "UNIT_STATS", "UNIT_MAXHEALTH", "UNIT_ATTACK_POWER", "UNIT_RANGED_ATTACK_POWER" }
local clients = {
    { "Era", { isEra = true, isClassic = true } },
    { "Anniversary", { isAnniversary = true, isTBC = true, isClassic = true } },
    { "MoP", { isClassic = true, majorVersion = 5 } },
    { "Retail", { isRetail = true, majorVersion = 12 } },
    { "Forever", { isCamelot = true, isForever = true, majorVersion = 1 } },
}

local function boot(client, mode)
    local s = { frames = {}, deliveries = 0, lfgReads = 0, timers = 0, hud = 0, panel = 0, side = 0 }
    local env = setmetatable({}, { __index = _G }); env._G = env
    local ns = { Flux = { Client = client } }
    for _, name in ipairs({ "BASE_STATS", "DEFENSES", "MELEE_COMBAT", "RANGED_COMBAT", "SPELL_COMBAT" }) do
        env["PLAYERSTAT_" .. name] = name
    end
    env.CreateFrame = function()
        local frame = { events = {}, scripts = {} }
        function frame:RegisterEvent(event) self.events[event] = true end
        if mode ~= "missing" then
            function frame:RegisterUnitEvent(event, unit)
                if mode == "mixed" then
                    if event == "UNIT_DAMAGE" then return false end
                    if event == "UNIT_ATTACK" then return nil end
                    if event == "UNIT_STATS" then error("unit registration unavailable") end
                end
                self.events[event] = unit
                return true
            end
        end
        function frame:SetScript(name, callback) self.scripts[name] = callback end
        function frame:SetOwner() end
        s.frames[#s.frames + 1] = frame
        return frame
    end
    env.LFGListingFrame = { IsVisible = function() s.lfgReads = s.lfgReads + 1; return s.lfgListing end }
    env.LFGListFrame = { IsVisible = function() s.lfgReads = s.lfgReads + 1; return s.lfgList end }
    env.C_Timer = { After = function(delay, callback)
        check(delay == 0 and not s.pending, "player stats share one queued next-frame refresh")
        s.pending = callback
        s.timers = s.timers + 1
    end }
    env.FluxInfoFrame = { _FlushPlayerStatRefresh = function() s.hud = s.hud + 1 end }
    for _, name in ipairs({ "Shared", "StatsProgression", "StatsEra" }) do
        local path = sourceRoot .. "CharacterInfo/" .. name .. ".lua"
        local chunk
        if setfenv then
            chunk = assert(loadfile(path))
            setfenv(chunk, env)
        else
            chunk = assert(loadfile(path, "t", env))
        end
        chunk("_FluxUI", ns)
    end
    local ui = ns.CharacterStats.core.UIConfig or {}
    ns.CharacterStats.core.UIConfig = ui
    ui.CharacterStatsPanel = { IsVisible = function() return s.panelVisible end }
    ui.UpdateStats = function() s.panel = s.panel + 1 end
    ui.UpdateSideStats = function() s.side = s.side + 1 end
    function s:emit(event, unit, ...)
        for i = 1, #self.frames do
            local frame = self.frames[i]
            local scoped = frame.events[event]
            if scoped and (scoped == true or scoped == unit) then
                self.deliveries = self.deliveries + 1
                frame.scripts.OnEvent(frame, event, unit, ...)
            end
        end
    end
    function s:flush()
        local callback = assert(self.pending, "missing player stat refresh")
        self.pending = nil
        callback()
    end
    for i = 1, #s.frames do
        local frame = s.frames[i]
        if frame.events.UNIT_STATS then s.statFrame = frame end
    end
    return s
end

for i, entry in ipairs(clients) do
    local name, client = entry[1], entry[2]
    local s = boot(client)
    local active = i <= 2
    check((s.statFrame ~= nil) == active, name .. " keeps the original character stat owner gate")
    local units = { "target", "focus", "party1", "raid12", "nameplate7", "pet" }
    local before = os.clock()
    for n = 1, cycles do
        local unit = units[(n - 1) % #units + 1]
        for _, event in ipairs(statEvents) do s:emit(event, unit) end
    end
    local elapsed = os.clock() - before
    local foreign = active and baseline and cycles * #statEvents or 0
    check(s.deliveries == foreign, name .. " unrelated unit updates reach no scoped stat owner")
    check(s.lfgReads == (i == 1 and foreign * 2 or 0), name .. " foreign traffic does not read LFG frames")
    check(s.timers == 0 and s.hud == 0, name .. " unrelated unit updates schedule nothing")
    print(("%s foreign=%d callbacks=%d LFG=%d CPU=%.6f"):format(name, cycles * #statEvents,
        s.deliveries, s.lfgReads, elapsed))
    if active then
        check(s.statFrame.events.UNIT_AURA == "player", name .. " existing aura subscription remains scoped")
        s.panelVisible = true
        for _, event in ipairs(statEvents) do
            s:emit(event, "player")
            s:flush()
        end
        check(s.hud == #statEvents and s.panel == #statEvents, name .. " all nine player events reach panel and HUD")
        for _, event in ipairs(statEvents) do s:emit(event, "player") end
        check(s.timers == #statEvents + 1, name .. " mixed player stat burst still queues one refresh")
        s:flush()
        s.lfgListing = true
        s:emit("UNIT_AURA", "player")
        if i == 1 then
            check(s.pending == nil, "Era Listing gate still stops a player aura refresh")
        else
            s:flush()
            check(s.hud == #statEvents + 2 and s.panel == #statEvents + 1, "Anniversary HUD still refreshes during LFG")
        end
        s.lfgListing, s.lfgList = false, true
        s:emit("UNIT_STATS", "player")
        if i == 1 then check(s.pending == nil, "Era List gate still stops a player stat refresh") else s:flush() end
        s.lfgList, s.panelVisible = false, false
        local panel = s.panel
        s:emit("COMBAT_RATING_UPDATE")
        s:emit("PLAYER_DAMAGE_DONE_MODS")
        s:flush()
        check(s.panel == panel, name .. " unrelated stat event routes remain coalesced with the panel hidden")
        s:emit("VARIABLES_LOADED")
        check(s.panel == panel + 1 and s.side == (i == 2 and 1 or 0), name .. " startup refreshes remain immediate")

        for _, mode in ipairs({ "missing", "mixed" }) do
            local fallback = boot(client, mode)
            local scoped = 0
            for _, event in ipairs(statEvents) do
                if fallback.statFrame.events[event] == "player" then scoped = scoped + 1 end
                fallback:emit(event, "raid5", "player")
                fallback:emit(event, nil, "player")
                check(not fallback.pending, name .. " fallback checks only the first unit argument")
                fallback:emit(event, "player")
                fallback:flush()
            end
            local expected = mode == "mixed" and not baseline and 6 or 0
            check(scoped == expected, name .. " mixed native registration preserves each supported subscription")
            check(fallback.hud == #statEvents, name .. " legacy registration failures still deliver every player event")
        end
    end
end
print(("character stats unit events: %d checks passed"):format(checks))
