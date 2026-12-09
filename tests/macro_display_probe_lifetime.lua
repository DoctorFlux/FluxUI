-- Replay production Action, ProgramFace and Ticker with modeled client states.
local actionPath = arg[1] or "ExtraButtonSystem/Engine/Action.lua"
local baseline = arg[2] == "--baseline"
local key = "ebs.macro.display"
local checks = 0

local function equal(actual, expected, label)
    checks = checks + 1
    assert(actual == expected, label .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

local function loadSource(path, env, flux)
    local chunk = assert(loadfile(path, "t", env))
    chunk("_FluxUI", { Flux = flux })
end

local function fixture(hertz, fallback)
    local s = {
        time = 1, frames = {}, events = {}, bodies = {}, states = {}, reads = {},
        flushes = 0, badgeVisibility = 0, combatRequests = 0, translations = 0,
    }
    local env = setmetatable({}, { __index = _G })
    env._G, env.FluxButton = env, {}
    env.GetTime = function() return s.time end
    env.geterrorhandler = function() return error end
    env.GetNumMacros = function() return s.macroBody and 1 or 0, 0 end
    env.GetMacroInfo = function(id)
        if id == 1 and s.macroBody then return "Sample", 123, s.macroBody end
    end
    env.CreateFrame = function()
        local frame = { shown = true }
        function frame:Hide() self.shown = false end
        function frame:Show() self.shown = true end
        function frame:IsShown() return self.shown end
        function frame:SetScript(script, fn) self[script] = fn end
        s.frames[#s.frames + 1] = frame
        return frame
    end
    for condition, global in pairs({
        flying = "IsFlying", mounted = "IsMounted", swimming = "IsSwimming",
        flyable = "IsFlyableArea", indoors = "IsIndoors",
    }) do
        env[global] = function()
            s.reads[condition] = (s.reads[condition] or 0) + 1
            return s.states[condition] or false
        end
    end
    local flux = {
        Bars = {
            SlotProgram = { GetAll = function() return s.bodies end },
            BadgeHost = {
                RefreshDisplays = function() s.flushes = s.flushes + 1 end,
                SyncShownFaces = function() s.badgeVisibility = s.badgeVisibility + 1 end,
            },
        },
        EBS = { buttons = {} },
        Events = { Register = function(event, callback) s.events[event] = callback end },
        Scheduler = { Request = function() end },
        AfterLoad = function(fn) fn() end,
    }
    loadSource("Core/Engine/Ticker.lua", env, flux)
    if fallback then
        flux.Bars.ProgramFace = { EachBody = function(fn)
            for _, body in pairs(s.bodies) do fn(body) end
        end }
    else
        loadSource("Bars/ProgramFace.lua", env, flux)
    end
    loadSource(actionPath, env, flux)
    local ticker, action, program = flux.Ticker, flux.EBS.Action, flux.Bars.ProgramFace
    local request = program.Request
    program.Request = function(kind)
        equal(kind, "combat", "probe requests combat condition refresh")
        s.combatRequests = s.combatRequests + 1
        if request then request(kind) end
    end
    action.TranslateMacro = function() s.translations = s.translations + 1 end

    function s:button()
        local attributes = {}
        local btn = setmetatable({ Widget = {
            SetAttribute = function(_, field, value) attributes[field] = value end,
            GetAttribute = function(_, field) return attributes[field] end,
        } }, { __index = env.FluxButton })
        table.insert(flux.EBS.buttons, btn)
        return btn
    end

    function s:step(count)
        for _ = 1, count do
            self.time = self.time + 1 / hertz
            for _, frame in ipairs(self.frames) do
                if frame.shown and frame.OnUpdate then frame:OnUpdate(1 / hertz) end
            end
        end
    end

    function s:overlay(body)
        self.bodies[1] = body
        if program.InvalidateIndex then program.InvalidateIndex() end
    end

    function s:armed()
        return ticker.GetSubscribers()[key] ~= nil
    end

    s.action, s.ticker, s.program = action, ticker, program
    return s
end

for _, hertz in ipairs({ 60, 144, 240 }) do
    for _, condition in ipairs({ "flying", "mounted", "swimming" }) do
        local s = fixture(hertz)
        local label = condition .. "/" .. hertz
        local body = "/cast [" .. condition .. "] Example"
        s.states[condition] = true
        s:overlay(body)
        s.action.RequestMacroDisplay()
        s:step(1)
        equal(s.flushes, 1, label .. " first dirty display frame")
        s:step(1)
        equal(s.flushes, 2, label .. " second dirty display frame")
        equal(s.badgeVisibility, 2, label .. " badge visibility follows dirty frames")
        local reads = s.reads[condition]
        s:step(hertz)
        equal(s.flushes, 2, label .. " stable active state leaves display alone")
        equal(s:armed(), true, label .. " active owner needs transition polling")
        assert(s.reads[condition] - reads >= 5 and s.reads[condition] - reads <= 7,
            label .. " active native probes remain throttled")

        s:overlay(nil)
        s.action.SyncMacroProbes()
        local ticks = s.ticker.Ticks()
        reads = s.reads[condition]
        s:step(hertz)
        s.states[condition] = false
        s:step(hertz)
        local idleTicks = s.ticker.Ticks() - ticks
        print(("METRIC|%s/no-owner|%.0f"):format(label, idleTicks))
        equal(idleTicks, baseline and 2 * hertz or 0, label .. " ticks after dropping final owner")
        equal(s.reads[condition], reads, label .. " removed state is no longer sampled")
        equal(s.flushes, 2, label .. " removing the owner adds no refresh")

        if not baseline then
            s:overlay(body)
            s.action.SyncMacroProbes()
            equal(s:armed(), false, label .. " re-added owner samples current false state")
            equal(s.reads[condition], reads + 1, label .. " re-added owner seeds a new sample")
            s:overlay(nil)
            s.action.SyncMacroProbes()
            s.states[condition] = true
            s:overlay(body)
            s.action.SyncMacroProbes()
            equal(s:armed(), true, label .. " re-added owner samples current true state")
            s.states[condition] = false
            s:step(hertz)
            equal(s.flushes, 3, label .. " active state exit refreshes once")
            equal(s.combatRequests, 1, label .. " active state exit reaches the program owner")
            equal(s:armed(), false, label .. " exits polling when shared state is inactive")
        end
    end
end

if baseline then
    print(("PASS macro display probe lifetime baseline (%d checks)"):format(checks))
    return
end

for _, fallback in ipairs({ false, true }) do
    local s = fixture(144, fallback)
    local btn = s:button()
    local body = "/cast [mounted] Example"
    s.action.SyncMacroProbes()
    s.states.mounted = true
    btn:SetAction("macrotext", body)
    s:step(2)
    equal(s:armed(), true, "button assignment publishes the active probe owner")
    equal(s.flushes, 2, "button assignment keeps both dirty display frames")
    equal(s.translations, 3, "immediate translation plus both display flushes")
    s:overlay(body)
    s.action.SyncMacroProbes()
    btn:ClearAction()
    equal(s:armed(), true, "clearing a button keeps the overlay's probe owner")
    s:overlay(nil)
    s.action.SyncMacroProbes()
    equal(s:armed(), false, "dropping the overlay's last owner stops the probe")

    btn:SetAction("macrotext", body)
    btn:ClearAction()
    equal(s:armed(), true, "clear leaves already queued display frames in place")
    s:step(1)
    equal(s.flushes, 3, "first queued refresh survives clear")
    s:step(1)
    equal(s.flushes, 4, "second queued refresh survives clear")
    equal(s:armed(), false, "clear stops after both pending refreshes")

    btn:SetAction("macrotext", body)
    s:step(2)
    btn:SetAction("item", 117)
    equal(s:armed(), false, "replacing a macro with an item removes its owner")
    equal(btn.Widget:GetAttribute("item"), "item:117", "replacement retains the item action")
    btn:SetAction("macrotext", body)
    s:step(2)
    btn:SetAction("outfit", 1)
    equal(s:armed(), false, "unsupported replacement follows the existing clear route")

    s.macroBody = body
    btn:SetAction("macro", 1)
    s:step(2)
    equal(s:armed(), true, "saved macro binds its active probe")
    s.macroBody = "/cast Example"
    s.action.OnMacrosUpdated()
    s.action.OnMacrosUpdated()
    s:step(2)
    equal(btn.MacroBody, s.macroBody, "saved macro edit updates the source body")
    equal(s:armed(), false, "saved macro edit releases the former probe")
end

do
    local s = fixture(144)
    s:overlay("/cast [mounted,indoors,flyable] Example")
    s.action.SyncMacroProbes()
    equal(s:armed(), false, "inactive states do not hold the ticker")
    s.states.indoors = true
    s.events.ZONE_CHANGED_INDOORS()
    equal(s.flushes, 1, "indoors still refreshes from its client event")
    equal(s:armed(), false, "indoors does not hold the ticker")
    s.states.flyable = true
    s.events.ZONE_CHANGED_NEW_AREA()
    equal(s:armed(), true, "flyable queues its existing follow-up frame")
    s:step(1)
    equal(s.flushes, 2, "flyable follow-up refreshes on the next frame")
    equal(s:armed(), false, "flyable does not hold the ticker")
    s.states.mounted = true
    s.events.PLAYER_MOUNT_DISPLAY_CHANGED()
    equal(s:armed(), true, "mount event still wakes polling from idle")
    equal(s.flushes, 3, "mount event still refreshes the display")
    s.states.mounted = false
    s.events.PLAYER_MOUNT_DISPLAY_CHANGED()
    equal(s:armed(), false, "dismount event stops polling")
    equal(s.flushes, 4, "dismount event still refreshes the display")
end

print(("PASS macro display probe lifetime (%d checks)"):format(checks))
