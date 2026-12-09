-- Execute the real unit-frame polling and portrait lifecycle, including rejected
-- mutants. Operation counts describe mocked API work, not in-game frame rates.
local root = (arg[0]:match("^(.*)[/\\]") or ".") .. "/../"
local file = assert(io.open(arg[1] or root .. "UnitFrames/FluxUnitFrames_Shared.lua", "r"))
local baseline = arg[2] == "--baseline"
local numericBaseline = baseline or arg[2] == "--numeric-baseline"
local source = file:read("*a"); file:close()
local checks = 0
local mutationChecks = 0
local function check(value, message)
    checks = checks + 1
    assert(value, message)
end
local function slice(text, first, last)
    local a = assert(text:find(first, 1, true), first)
    local b = assert(text:find(last, a + #first, true), last)
    return text:sub(a, b - 1)
end
local function boot(branch, text, noTimers, initialCombat)
    local env = setmetatable({}, { __index = _G }); env._G = env
    local state = { frames = {}, locked = initialCombat or false, exists = false, visible = true, use3D = true,
        health = 100, maxHealth = 100, power = 70, maxPower = 100, powerType = 0,
        healthUpdates = 0, powerUpdates = 0, additional = 0, threat = 0,
        clear = 0, keep = 0, alpha = 0, chrome = 0, portraitPaints = 0, modelHides = 0, modelShownReads = 0, protected = 0,
        now = 0, timers = {}, callbacks = 0, frameCallbacks = 0,
        reads = 0, converts = 0, secretChecks = 0, accessChecks = 0 }
    local ns = { UnitFrames = {}, API = {}, Flux = { Client = { isForever = branch == "forever",
        isRetail = branch == "live", isAnyClassic = branch ~= "forever" and branch ~= "live" } } }
    env.InCombatLockdown = function() return state.locked end
    env.UnitHealth = function() state.reads = state.reads + 1; return state.health end
    env.UnitHealthMax = function() state.reads = state.reads + 1; return state.maxHealth end
    env.UnitPowerType = function() state.reads = state.reads + 1; return state.powerType end
    env.UnitPower = function() state.reads = state.reads + 1; return state.power end
    env.UnitPowerMax = function() state.reads = state.reads + 1; return state.maxPower end
    env.UnitName = function() return "Watched" end
    local function isSecret(value)
        return (state.privateNumber ~= nil and value == state.privateNumber) or type(value) == "table" and value.secret
    end
    ns.API.IsSecretValue = function(value) state.secretChecks = state.secretChecks + 1; return isSecret(value) end
    ns.API.CanAccessValue = function(value)
        state.accessChecks = state.accessChecks + 1
        return not isSecret(value) and (state.deniedNumber == nil or value ~= state.deniedNumber)
    end
    env.tonumber = function(value, ...)
        state.converts = state.converts + 1
        if state.conversionDenied ~= nil and value == state.conversionDenied then error("conversion denied") end
        return tonumber(value, ...)
    end
    env.issecretvalue = ns.API.IsSecretValue
    env.CreateFrame = function()
        local frame = { scripts = {}, shown = true, events = {} }
        function frame:SetScript(name, fn) self.scripts[name] = fn end
        function frame:Show() self.shown = true end
        function frame:Hide() self.shown = false end
        function frame:RegisterEvent(event) self.events[event] = true end
        state.frames[#state.frames + 1] = frame
        return frame
    end
    if not noTimers then
        ns.Flux.Timer = { NewTicker = function(interval, callback)
            local timer = { interval = interval, callback = callback, deadline = state.now + interval }
            function timer:Cancel() self.cancelled = true end
            state.timers[#state.timers + 1] = timer
            return timer
        end }
    end
    local UF = ns.UnitFrames
    assert(load(slice(text, "-- UnitFrames/FluxUnitFrames_Shared.lua", "-- Replaced by"),
        "@UnitFrames/FluxUnitFrames_Shared.lua:poll", "t", env))("_FluxUI", ns)
    UF.UpdateHealth = function() state.healthUpdates = state.healthUpdates + 1 end
    UF.UpdatePower = function() state.powerUpdates = state.powerUpdates + 1 end
    UF.UpdateAdditionalPower = function() state.additional = state.additional + 1 end
    UF.UpdateThreatBar = function() state.threat = state.threat + 1 end
    env.UF = UF
    local helpers = [[
local UF = UF
local function PortraitUnitExists() return state.exists end
local function PortraitFrameIsVisuallyShown() return state.visible end
local function PortraitShouldShowOutOfRangeMark() return state.outOfRange end
local function ShowBlizzardPortraitFallback(portrait, owner) portrait:Hide(); owner.Portrait2D:Show() end
local function BindPortraitUnit() end
local function SetPortraitUnit(portrait) portrait:SetUnit("watched") end
local function ApplyPortraitCamera() end
local function SchedulePortraitCameraRefresh() end
]]
    env.state = state
    env.FluxUnitFrames_ShouldUse3DPortrait = function() return state.use3D end
    env.SetPortraitTexture = function() state.portraitPaints = state.portraitPaints + 1 end
    local visibility = slice(text, "local function SetWatchedFrameAlpha", "--- Empty-target outline:")
    local portraitStart=text:find("-- Protected portrait paint callback:",1,true)and"-- Protected portrait paint callback:"or"function UF.UpdatePortrait(self, unit)"
    local portrait = slice(text, portraitStart, "--- Resize the PlayerModel")
    local watched = assert(load(helpers .. visibility .. portrait .. [[
return { alpha = SetWatchedFrameAlpha, chrome = ApplyWatchedUnitChrome }
]], "@UnitFrames/FluxUnitFrames_Shared.lua:portrait", "t", env))()
    state.setWatchedAlpha = watched.alpha
    local modelLoaded = slice(text, '    pcall(function()\n        model:SetScript("OnModelLoaded"',
        '    pcall(function()\n        model:SetScript("OnAnimStarted"')
    local installModelLoaded = assert(load(helpers .. "\nlocal model = ...\n" .. modelLoaded,
        "@UnitFrames/FluxUnitFrames_Shared.lua:model-loaded", "t", env))
    local function region(model)
        local result = { shown = true, alpha = 1, model = model, scripts = {} }
        function result:SetScript(event, callback) self.scripts[event] = callback end
        function result:IsShown()
            if model then state.modelShownReads = state.modelShownReads + 1 end
            return self.shown
        end
        function result:Show() self.shown = true end
        function result:Hide()
            if model then state.modelHides = state.modelHides + 1 end
            self.shown = false
        end
        function result:SetShown(value) self.shown = value; state.chrome = state.chrome + 1 end
        function result:GetAlpha() return self.alpha end
        function result:SetAlpha(value) self.alpha = value; state.alpha = state.alpha + 1 end
        function result:SetKeepModelOnHide(value) state.keep = state.keep + 1; self.keep = value end
        function result:ClearModel()
            state.clear = state.clear + 1
            if state.failClear then error("transient model clear") end
            self.model = nil
        end
        function result:SetModel(value) self.model = value end
        function result:SetUnit(value) self.model = value end
        return result
    end
    state.region, state.api = region, ns.API
    state.installModelLoaded = installModelLoaded
    state.tick = function(elapsed)
        state.now = state.now + elapsed
        local poll = env.UF_UnitFramePollFrame
        if poll.shown then
            state.frameCallbacks = state.frameCallbacks + 1
            poll.scripts.OnUpdate(poll, elapsed)
        end
        for _, timer in ipairs(state.timers) do
            if not timer.cancelled and timer.deadline <= state.now + 1e-9 then
                timer.deadline = state.now + timer.interval
                state.callbacks = state.callbacks + 1
                timer.callback()
            end
        end
    end
    state.poll = env.UF_UnitFramePollFrame
    for _, f in ipairs(state.frames) do
        if f.events.PLAYER_REGEN_DISABLED then state.combatEvents = f end
    end
    function state.activeTimers()
        local count = 0
        for _, timer in ipairs(state.timers) do if not timer.cancelled then count = count + 1 end end
        return count
    end
    return state, UF, env
end

local finalClear, finalHides, finalReads
local function exercise(branch, noTimers, text)
    local s, UF, env = boot(branch, text, noTimers)
    local watchedAlpha = s.region()
    for _ = 1, 300 do s.setWatchedAlpha(watchedAlpha, 1) end
    check(s.alpha == 0, branch .. " matching watched opacity does not wake the border observer")
    watchedAlpha.alpha = .5
    s.setWatchedAlpha(watchedAlpha, 1)
    check(s.alpha == 1 and watchedAlpha.alpha == 1, branch .. " actual opacity drift still repairs")
    watchedAlpha.GetAlpha = function() error("restricted geometry") end
    s.setWatchedAlpha(watchedAlpha, 0)
    check(s.alpha == 2 and watchedAlpha.alpha == 0, branch .. " a restricted opacity read still permits guarded repair")
    s.alpha = 0
    local frame = { unit = "player", Health = {}, Power = {}, AdditionalPower = {} }
    UF.RegisterUnitFramePoll(frame, { health = true, power = true })
    UF.RegisterUnitFramePoll(frame, { health = true, power = true })
    check(s.activeTimers() == (noTimers and 0 or 1), branch .. " registration does not duplicate timers")
    check(env.FluxUI_GetUnitFramePollStats().active, branch .. " diagnostics report active timer work")
    check(s.poll.shown == noTimers, branch .. " native timers park per-frame fallback")
    -- Keep the existing 0.2s health/power and 0.5s combat threat cadences.
    s.tick(0.199); check(s.healthUpdates == 0 and s.powerUpdates == 0, branch .. " no early sample")
    s.tick(0.001); check(s.healthUpdates == 1 and s.powerUpdates == 1, branch .. " initial sample")
    for i = 1, 100 do s.tick(0.2) end
    check(s.healthUpdates == 1 and s.powerUpdates == 1, branch .. " unchanged values skip painting")
    s.health = 99; s.power = 60; s.tick(0.2)
    check(s.healthUpdates == 2 and s.powerUpdates == 2 and s.additional == 2, branch .. " changed values paint")
    s.powerType = 3; s.tick(0.2)
    check(s.powerUpdates == 3, branch .. " power type wakes repaint")
    local secret = { secret = true }
    s.health = secret; s.power = secret
    s.tick(0.2); s.tick(0.2)
    check(s.healthUpdates == 4 and s.powerUpdates == 5, branch .. " secrets always paint")
    check(frame._fluxPollHealth == nil and frame._fluxPollPower == nil, branch .. " secrets never cached")
    s.health = 98; s.power = 40; s.tick(0.2)
    check(s.healthUpdates == 5 and s.powerUpdates == 6, branch .. " readable recovery")
    s.powerType = secret; s.tick(0.2)
    check(frame._fluxPollPowerType == nil, branch .. " secret power type never compared or cached")
    s.powerType = 0; s.tick(0.2)
    check(frame._fluxPollPowerType == 0, branch .. " power type readable recovery")
    UF.UnregisterUnitFramePoll("player")
    check(not s.poll.shown and s.activeTimers() == 0, branch .. " no poll work parks driver")
    local lastHealth, lastPower = s.healthUpdates, s.powerUpdates
    s.tick(1)
    check(s.healthUpdates == lastHealth and s.powerUpdates == lastPower, branch .. " unsubscribe stops callbacks")
    local enemy = { unit = "target" }
    UF.RegisterUnitFramePoll(enemy, { threat = true })
    check(not s.poll.shown and s.activeTimers() == 0, branch .. " idle threat remains parked")
    s.locked = true; s.combatEvents.scripts.OnEvent(s.combatEvents, "PLAYER_REGEN_DISABLED")
    s.tick(0.499); check(s.threat == 0, branch .. " threat cadence unchanged")
    s.tick(0.001); check(s.threat == 1, branch .. " combat wakes threat")
    s.locked = false; s.combatEvents.scripts.OnEvent(s.combatEvents, "PLAYER_REGEN_ENABLED")
    check(not s.poll.shown and s.activeTimers() == 0, branch .. " combat end parks threat")
    s.tick(2); check(s.threat == 1, branch .. " canceled combat timer stays idle")

    local visibilityCalls, borders = 0, 0
    s.unitVisible = true
    UF.SyncWatchedUnitFrameVisibility = function()
        visibilityCalls = visibilityCalls + 1
        return s.unitVisible
    end
    for _, unit in ipairs({ "target", "focus", "targettarget", "focustarget" }) do
        UF.RegisterUnitFramePoll({ unit = unit, Health = {}, Power = {}, AdditionalPower = {},
            UpdateOuterBorder = function() borders = borders + 1 end }, { health = true })
    end
    local hp, pp, ap = s.healthUpdates, s.powerUpdates, s.additional
    s.tick(0.2)
    check(visibilityCalls == 4 and s.healthUpdates == hp + 2 and s.powerUpdates == pp + 2,
        branch .. " watched visibility and ToT polling retain cadence")
    check(s.additional == ap + 2 and borders == 2, branch .. " ToT additional power and name border preserved")
    s.tick(0.2)
    check(s.healthUpdates == hp + 2 and s.powerUpdates == pp + 2 and borders == 2,
        branch .. " unchanged ToT samples skip only redundant paint")
    env.UnitName = function() return "Changed" end
    s.tick(0.2); check(borders == 4, branch .. " ToT name change wakes border")
    s.unitVisible = false; s.health = 2; s.tick(0.2)
    check(s.healthUpdates == hp + 2, branch .. " absent ToT leaves no stale health repaint")
    for _, unit in ipairs({ "target", "focus", "targettarget", "focustarget" }) do
        UF.UnregisterUnitFramePoll(unit)
    end

    -- Four absent watched frames over one minute at the existing 5Hz poll.
    local watched = {}
    for i, unit in ipairs({ "target", "focus", "targettarget", "focustarget" }) do
        watched[i] = { unit = unit, Portrait = s.region("old"), Portrait2D = s.region() }
    end
    local before, beforeHides, beforeReads = s.clear, s.modelHides, s.modelShownReads
    for i = 1, 300 do for _, f in ipairs(watched) do UF.HideEmptyUnitPortrait(f) end end
    local clears = s.clear - before
    check(clears == 4, branch .. " idle missing units clear each model once")
    local modelHides = s.modelHides - beforeHides
    check(modelHides == (baseline and 1200 or 4), branch .. " four empty models need no repeat hide")
    local modelReads = s.modelShownReads - beforeReads
    for _, f in ipairs(watched) do
        check(not f.Portrait.shown and not f.Portrait2D.shown and f.Portrait.model == nil,
            branch .. " absent units leave no portrait")
        s.exists = true
        UF.UpdatePortrait(f, f.unit)
        check(f.Portrait.shown and f.Portrait.model ~= nil, branch .. " portrait immediately resumes")
        f.Portrait:Hide() -- The parent can disappear before the next missing-unit check.
        s.exists = false
        UF.HideEmptyUnitPortrait(f)
        check(f.Portrait.model == nil and not f.Portrait.shown, branch .. " new model cleared")
        local count = s.clear
        UF.HideEmptyUnitPortrait(f)
        check(s.clear == count, branch .. " new absence remains idle")
    end
    local f = watched[1]
    f.Portrait = s.region("replacement")
    beforeHides = s.modelHides
    UF.HideEmptyUnitPortrait(f)
    check(f.Portrait.model == nil and s.modelHides == beforeHides + 1, branch .. " replacement model cleared")
    f.Portrait = s.region("retry")
    beforeHides = s.modelHides
    s.failClear = true; UF.HideEmptyUnitPortrait(f)
    s.failClear = false; UF.HideEmptyUnitPortrait(f)
    check(f.Portrait.model == nil and s.modelHides == beforeHides + 2, branch .. " failed clear remains retryable")
    -- A shown model is reconciled even if another caller bypasses the normal paint.
    beforeHides = s.modelHides
    f.Portrait.model = "external"; f.Portrait:Show(); UF.HideEmptyUnitPortrait(f)
    check(f.Portrait.model == nil and not f.Portrait.shown and s.modelHides == beforeHides + 1,
        branch .. " external show clears again")
    local getter = f.Portrait.IsShown
    f.Portrait.IsShown = nil
    beforeHides = s.modelHides
    UF.HideEmptyUnitPortrait(f)
    check(s.modelHides == beforeHides + 1, branch .. " missing shown getter retains the hide")
    f.Portrait.IsShown = getter
    s.installModelLoaded(f.Portrait)
    f.Portrait.model = "late hidden load"
    f.Portrait.scripts.OnModelLoaded(f.Portrait)
    UF.HideEmptyUnitPortrait(f)
    check(f.Portrait.model == nil and not f.Portrait.shown, branch .. " delayed hidden model load clears again")
    s.exists = true; s.outOfRange = true; UF.UpdatePortrait(f, f.unit)
    check(f.Portrait2D.shown and not f.Portrait.shown, branch .. " native portrait fallback preserved")
    s.exists = false; UF.HideEmptyUnitPortrait(f)
    check(f.Portrait.model == nil, branch .. " question mark clear invalidates")
    s.exists = true; s.use3D = false; UF.UpdatePortrait(f, f.unit)
    check(f.Portrait2D.shown and not f.Portrait.shown, branch .. " flat portrait preserved")
    s.exists = false; UF.HideEmptyUnitPortrait(f)
    check(not f.Portrait2D.shown, branch .. " flat portrait hides immediately")
    check(modelReads == 1196, branch .. " model shown reads retain their original count")
    if branch == "forever" then finalClear, finalHides, finalReads = clears, modelHides, modelReads end
end

local function exerciseNumeric(branch, noTimers, text)
    local s, UF = boot(branch, text, noTimers)
    local player = { unit = "player", Health = {}, Power = {}, AdditionalPower = {} }
    UF.RegisterUnitFramePoll(player, { health = true, power = true })
    s.tick(0.2)
    local reads, converts, secretChecks, accessChecks = s.reads, s.converts, s.secretChecks, s.accessChecks
    for _ = 1, 100 do s.tick(0.2) end
    local native, conversions = s.reads - reads, s.converts - converts
    local secret, accessible = s.secretChecks - secretChecks, s.accessChecks - accessChecks
    check(native == 500 and s.healthUpdates == 1 and s.powerUpdates == 1, branch .. " native samples and repaint cadence retained")
    check(conversions == (numericBaseline and 400 or 0), branch .. " readable numbers skip conversion")
    check(secret == (numericBaseline and 1400 or 1000) and accessible == secret,
        branch .. " redundant classification removed only for readable numbers")
    print(("METRIC unit_poll_numeric client=%s native_timer=%s reads=%d converts=%d secret=%d access=%d")
        :format(branch, tostring(not noTimers), native, conversions, secret, accessible))

    s.health, s.power = "0", "75"
    s.tick(0.2)
    check(player._fluxPollHealth == 0 and player._fluxPollPower == 75, branch .. " strings keep numeric conversion")
    s.health, s.power, s.privateNumber = 42, 42, 42
    s.tick(0.2)
    check(player._fluxPollHealth == nil and player._fluxPollPower == nil, branch .. " private numeric samples drop stale cache")
    s.privateNumber, s.health, s.power, s.deniedNumber = nil, 42, 43, 43
    s.tick(0.2)
    check(player._fluxPollHealth == 42 and player._fluxPollPower == nil, branch .. " inaccessible numeric sample fails closed")
    s.power = "43"
    s.tick(0.2)
    check(player._fluxPollPower == nil, branch .. " string conversion still validates the returned number")
    s.deniedNumber = nil
    s.tick(0.2)
    check(player._fluxPollPower == 43, branch .. " cache recovers on a readable sample")
    s.power = "invalid"
    s.tick(0.2)
    check(player._fluxPollPower == nil, branch .. " invalid strings remain unreadable")

    for _, name in ipairs({ "IsSecretValue", "CanAccessValue" }) do
        local classify = s.api[name]
        s.api[name] = nil
        s.health, s.conversionDenied = 55, 55
        s.tick(0.2)
        check(player._fluxPollHealth == nil, branch .. " incomplete helpers keep protected conversion " .. name)
        s.api[name], s.conversionDenied = classify, nil
        s.tick(0.2)
        check(player._fluxPollHealth == 55, branch .. " restored helpers recover after conversion denial " .. name)
    end
end

for _, noTimers in ipairs({ false, true }) do
    for _, branch in ipairs({ "live", "classic_era", "classic_anniversary", "classic", "forever" }) do
        exercise(branch, noTimers, source)
        exerciseNumeric(branch, noTimers, source)
        local s, UF, env = boot(branch, source, noTimers, true)
        local player = { unit = "player", Health = {}, Power = {} }
        local target = { unit = "target" }
        UF.RegisterUnitFramePoll(player, { health = true })
        UF.RegisterUnitFramePoll(target, { threat = true })
        s.tick(0.2)
        check(s.healthUpdates == 1 and s.threat == 0, branch .. " load already in combat retains health cadence")
        s.tick(0.299); check(s.threat == 0, branch .. " initial combat threat waits correct deadline")
        s.tick(0.001); check(s.threat == 1, branch .. " initial combat threat ready")
        UF.UnregisterUnitFramePoll("player"); UF.UnregisterUnitFramePoll("target")
        UF.RegisterUnitFramePoll(player, { health = true })
        UF.RegisterUnitFramePoll(target, { threat = true })
        UF.RegisterUnitFramePoll(player, { health = true })
        UF.RegisterUnitFramePoll(target, { threat = true })
        check(s.activeTimers() == (noTimers and 0 or 2), branch .. " rapid re-register has two independent deadlines")
        s.locked = false; s.combatEvents.scripts.OnEvent(s.combatEvents, "PLAYER_REGEN_ENABLED")
        check(s.activeTimers() == (noTimers and 0 or 1), branch .. " combat end preserves health deadline")
        local oldThreat = s.threat
        s.tick(0.5); check(s.threat == oldThreat, branch .. " combat end cancels only threat")
        UF.UnregisterUnitFramePoll("player"); UF.UnregisterUnitFramePoll("target")
        check(not env.FluxUI_GetUnitFramePollStats().active and s.activeTimers() == 0,
            branch .. " no subscribers park every source")
    end
end

local function replace(text, from, to)
    local first, last = text:find(from, 1, true)
    assert(first, "mutation target missing: " .. from)
    return text:sub(1, first - 1) .. to .. text:sub(last + 1)
end
local clearedTest = baseline and "portrait._fluxEmptyCleared" or "cleared"
local shownTest = baseline and "(portrait.IsShown and portrait:IsShown())" or "shown"
local clearGuard = "if not " .. clearedTest .. " or " .. shownTest .. " then"
do
    local mutations = {
        { "empty model guard", clearGuard, "if true then", "idle missing units clear each model once" },
        { "portrait invalidation", "self.Portrait._fluxEmptyCleared = nil", "-- omitted", "new model cleared" },
        { "failed clear retry", "portrait._fluxEmptyCleared = ok or nil", "portrait._fluxEmptyCleared = true", "failed clear remains retryable" },
        { "external model show", clearGuard, "if not " .. clearedTest .. " then", "external show clears again" },
        { "late model load", "self._fluxEmptyCleared = nil", "-- omitted", "delayed hidden model load clears again" },
        { "power type secret", "or PollValueUnusable(powerType)", "", "secret power type never compared or cached" },
        { "duplicate health timers", "if not pollHealthTimer then", "if true then", "registration does not duplicate timers" },
        { "health timer cancellation", "pollHealthTimer:Cancel()", "-- omitted", "no poll work parks driver" },
        { "threat timer cancellation", "pollThreatTimer:Cancel()", "-- omitted", "combat end parks threat" },
        { "health cadence", "local POLL_HEALTH_INTERVAL = 0.2", "local POLL_HEALTH_INTERVAL = 0.25", "initial sample" },
        { "threat cadence", "local POLL_THREAT_INTERVAL = 0.5", "local POLL_THREAT_INTERVAL = 0.6", "combat wakes threat" },
    }
    for _, mutation in ipairs(mutations) do
        local mutant = replace(source, mutation[2], mutation[3])
        local ok, err = pcall(exercise, "forever", false, mutant)
        check(not ok and type(err) == "string" and err:find(mutation[4], 1, true),
            "production mutation rejected for intended reason: " .. mutation[1] .. " (" .. tostring(err) .. ")")
        mutationChecks = mutationChecks + 1
    end
end

local function sample(noTimers)
    local s, UF = boot("forever", source, noTimers)
    UF.RegisterUnitFramePoll({ unit = "player", Health = {}, Power = {} }, { health = true })
    for i = 1, 4800 do s.tick(1 / 240) end
    return { frameCallbacks = s.frameCallbacks, timerCallbacks = s.callbacks }
end
local oldDispatch, newDispatch = sample(true), sample(false)
check(oldDispatch.frameCallbacks == 4800 and newDispatch.frameCallbacks == 0
    and newDispatch.timerCallbacks == 100, "deadline driver retains 100 samples while removing 4800 frame callbacks")
local function missingClears(text)
    local s, UF = boot("forever", text)
    local frames = {}
    for i = 1, 4 do frames[i] = { Portrait = s.region("old"), Portrait2D = s.region() } end
    for i = 1, 300 do for _, frame in ipairs(frames) do UF.HideEmptyUnitPortrait(frame) end end
    return s.clear
end
-- Reproduce the pre-change unconditional clear path as a negative control.
local oldClears = missingClears(replace(source, clearGuard, "if true then"))
check(oldClears == 1200 and missingClears(source) == 4, "unconditional clear control reproduces pre-change API work")

local closureControl = replace(source,
    "if frame._fluxPollHealth == h and frame._fluxPollHealthMax == m then",
    "local ok, same = pcall(function() return frame._fluxPollHealth == h and frame._fluxPollHealthMax == m end)\n    if ok and same then")
closureControl = replace(closureControl,
    "if frame._fluxPollPower == p and frame._fluxPollPowerMax == m and frame._fluxPollPowerType == powerType then",
    "local ok, same = pcall(function() return frame._fluxPollPower == p and frame._fluxPollPowerMax == m and frame._fluxPollPowerType == powerType end)\n    if ok and same then")
local function pollingAllocations(text)
    local s, UF = boot("forever", text)
    UF.RegisterUnitFramePoll({ unit = "player", Health = {}, Power = {} }, { health = true })
    s.tick(0.2) -- Warm the plain-number cache before measuring unchanged samples.
    collectgarbage("collect"); collectgarbage("stop")
    local before = collectgarbage("count")
    for i = 1, 3000 do s.tick(0.2) end
    local allocated = collectgarbage("count") - before
    collectgarbage("restart")
    return allocated
end
local oldKB, newKB = pollingAllocations(closureControl), pollingAllocations(source)
check(oldKB > newKB + 250, "plain-number polling removes allocations from the pre-change closure control")

local petPath = "UnitFrames/FluxUnitFrames_Pet.lua"
local petFile = assert(io.open(root .. petPath, "r"))
local petSource = petFile:read("*a")
petFile:close()

local function restoreStockPet(text, hasPet, usesPetFrame, vehicleHidesPet, editMode, nativeVisibility)
    local env = setmetatable({}, { __index = _G })
    env._G = env
    env.InCombatLockdown = function() return false end
    local frame = { alpha = 0, loads = 0, updates = 0 }
    function frame:SetAlpha(value) self.alpha = value end
    function frame:Show()
        assert(not nativeVisibility, "addon forced stock PetFrame OnShow")
        self.shown = true
    end
    if nativeVisibility then
        function frame:UpdateShownState()
            self.shown = editMode or (hasPet and usesPetFrame and not vehicleHidesPet)
        end
        function frame:Update()
            self.updates = self.updates + 1
            self:UpdateShownState()
        end
    end
    env.PetFrame = frame
    env.PetFrameMixin = { OnLoad = function(self) self.loads = self.loads + 1 end }
    local chunk = assert(load("local ns = {}\nlocal UF = {}\n"
        .. slice(text, "function FluxUnitFrames_ApplyRuntimePet", "-- Loader"),
        "@" .. petPath, "t", env))
    chunk()
    env.FluxUnitFrames_ApplyRuntimePet(false)
    return frame
end

for _, mode in ipairs({
    { false, true, false, false, false },
    { true, true, false, false, true },
    { true, false, false, false, false },
    { true, true, true, false, false },
    { false, true, false, true, true },
}) do
    local frame = restoreStockPet(petSource, mode[1], mode[2], mode[3], mode[4], true)
    check(frame.shown == mode[5] and frame.alpha == 1 and frame.loads == 1 and frame.updates == 1,
        "the stock pet restore keeps the native load, refresh and visibility policy")
end
local legacyPet = restoreStockPet(petSource, true, true, false, false, false)
check(legacyPet.shown and legacyPet.alpha == 1 and legacyPet.loads == 1,
    "the older pet frame without a native visibility owner still shows")

local forcedShow = replace(petSource, "if not (pf.Update and pf.UpdateShownState) then", "if true then")
local ok, err = pcall(restoreStockPet, forcedShow, false, true, false, false, true)
check(not ok and tostring(err):find("addon forced stock PetFrame OnShow", 1, true),
    "the original unconditional Show triggers the pet restoration regression")
mutationChecks = mutationChecks + 1

print(string.format("idle units: %d checks; missing-unit ClearModel calls/minute = %d -> %d", checks, oldClears, finalClear))
print(string.format("  four missing units, 300 polls: PlayerModel Hide calls=%d, IsShown calls=%d", finalHides, finalReads))
print(string.format("  20s/240Hz dispatch: fallback=%d frame callbacks, native=%d frame callbacks + %d health timer callbacks; %d mutations rejected",
    oldDispatch.frameCallbacks, newDispatch.frameCallbacks, newDispatch.timerCallbacks, mutationChecks))
print(string.format("  3000 unchanged samples, Lua heap allocated with GC paused: closure control=%.2fKB, candidate=%.2fKB", oldKB, newKB))
