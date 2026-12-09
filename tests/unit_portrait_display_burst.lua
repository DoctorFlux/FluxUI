-- Replay the actual display branch and portrait refresh with modeled frame timers.
-- An archived source path plus --measure records baseline work with the same input.
local sourcePath = arg[1] or "UnitFrames/FluxUnitFrames_Shared.lua"
local measure = arg[2] == "--measure"
local file = assert(io.open(sourcePath, "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()

local checks = 0
local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local function budget(value, why)
    if not measure then check(value, why) end
end

local function section(first, last)
    local start = assert(source:find(first, 1, true), first)
    local stop = assert(source:find(last, start + #first, true), last)
    return source:sub(start, stop - 1)
end

local refresh = section("function UF.RefreshPortraitAfterDisplayMetrics", "-- Spec Icon Detection")
local sourceQueue = "do\n    local nextFrame, settling, settleAt"
local queue = source:find(sourceQueue, 1, true) and section(sourceQueue, "local function OnEvent(self, event, unit, ...)") or ""
local handler = section("local function OnEvent(self, event, unit, ...)", "    -- Special case for player frame")
local script = refresh .. queue .. handler .. "end\nreturn OnEvent"

local function loadInEnvironment(code, env)
    if setfenv then
        return setfenv(assert(loadstring(code, "@portrait-display-source")), env)
    end
    return assert(load(code, "@portrait-display-source", "t", env))
end

local function fixture(focus)
    local state = {now = 0, metric = 1, timers = {}, errors = {}, frames = {}, portraits = {}, paint = 0, arms = 0}
    local UF = {}
    local env = setmetatable({UF = UF, HEALTH_LOSS_IDENTITY_EVENTS = {}, C_Timer = {}}, {__index = _G})
    env.GetTime = function() return state.now end
    env.ns = {Flux = {Safecall = function(fn, ...)
        local ok, err = pcall(fn, ...)
        if not ok then state.errors[#state.errors + 1] = err end
        return ok
    end}}
    env.C_Timer.After = function(delay, callback)
        state.arms = state.arms + 1
        state.timers[#state.timers + 1] = {due = state.now + (delay == 0 and 0.001 or delay), callback = callback}
    end

    function UF.SyncPortraitModelGeometry(frame)
        assert(frame.Portrait and frame.PortraitFrame, "layout tried to use a detached portrait")
        frame.geometry = state.metric
    end

    function UF.UpdatePortrait(frame, unit)
        assert(frame.geometry == state.metric, "portrait paint used stale layout metrics")
        assert(frame.unit == unit, "portraits must use the current unit")
        if frame.failPaint then error("modeled paint failure") end
        state.paint = state.paint + 1
        frame.paint = frame.paint + 1
        frame.lastUnit = unit
    end

    local onEvent = loadInEnvironment(script, env)()
    function state:add(unit, portrait)
        local frame = {unit = unit, partition = 0, paint = 0}
        if portrait then
            frame.Portrait, frame.PortraitFrame = {}, {}
            self.portraits[#self.portraits + 1] = frame
        end
        function frame:UpdatePartition()
            self.partition = self.partition + 1
        end
        self.frames[#self.frames + 1] = frame
        return frame
    end

    function state:emit(event)
        for _, frame in ipairs(self.frames) do onEvent(frame, event) end
    end

    function state:advance(to)
        local iterations = 0
        while true do
            local nextTimer
            for index, timer in ipairs(self.timers) do
                if timer.due <= to and (not nextTimer or timer.due < self.timers[nextTimer].due) then
                    nextTimer = index
                end
            end
            if not nextTimer then break end
            local timer = table.remove(self.timers, nextTimer)
            self.now = timer.due
            iterations = iterations + 1
            assert(iterations <= 10000, "timer fails to settle")
            env.ns.Flux.Safecall(timer.callback)
        end
        self.now = to
    end

    state:add("player", true)
    state:add("target", true)
    state:add("targettarget", false)
    state:add("pet", true)
    state:add("party1", true)
    if focus then
        state:add("focus", true)
        state:add("focustarget", false)
    end
    return state, env
end

local function replay(client, focus)
    local s, env = fixture(focus)
    local portraits = #s.portraits
    local first = s.portraits[1]
    s:emit("UI_SCALE_CHANGED")
    check(s.paint == portraits, "normal scale change repaints immediately")
    s.metric = 2
    s:advance(0.001)
    check(s.paint == 2 * portraits and first.geometry == 2, "zero-delay paint rereads geometry")
    s.metric = 3
    s:advance(0.049)
    check(s.paint == 2 * portraits, "settling paint does not run early")
    s:advance(0.051)
    check(s.paint == 3 * portraits and first.geometry == 3 and #s.timers == 0, "isolated change keeps its final paint")
    budget(s.arms == 2, "all portraits share two timer wakes")

    local drag = fixture(focus)
    for step = 1, 40 do
        drag:advance((step - 1) / 100)
        drag.metric = step
        drag:emit("DISPLAY_SIZE_CHANGED")
        drag:emit("UI_SCALE_CHANGED")
    end
    drag:advance(0.439)
    budget(drag.paint == 80 * portraits, "dual events should share each immediate and next-frame pass")
    budget(#drag.timers == 1, "one settling wake remains after the drag")
    drag.metric = 41
    drag.portraits[1].unit = "latest-unit"
    drag:advance(0.45)
    check(drag.portraits[1].geometry == 41 and drag.portraits[1].lastUnit == "latest-unit",
        "final paint uses the latest geometry and unit")
    check(#drag.timers == 0 and #drag.errors == 0, "the drag retires pending work")
    budget(drag.paint == 81 * portraits and drag.arms <= 52, "long drag work is bounded by rendered ticks")

    local burst = fixture(focus)
    for _ = 1, 100 do
        burst:emit("DISPLAY_SIZE_CHANGED")
        burst:emit("UI_SCALE_CHANGED")
    end
    burst:advance(0.1)
    budget(burst.paint == 3 * portraits and burst.arms == 2, "same-turn resize backlog spends one pass per phase")
    check(#burst.timers == 0 and #burst.errors == 0, "burst finishes without residual work")

    local recovery = fixture(focus)
    recovery:emit("DISPLAY_SIZE_CHANGED")
    recovery.portraits[1].failPaint = true
    recovery.portraits[2].Portrait = nil
    recovery:advance(0.1)
    check(#recovery.errors == 2 and recovery.errors[1]:find("modeled paint failure", 1, true), "deferred paint errors are reported")
    check(recovery.portraits[2].paint == 1 and recovery.portraits[3].paint == 3,
        "removed portraits are skipped and a paint error does not stop peers")
    recovery.portraits[1].failPaint = nil
    recovery:emit("UI_SCALE_CHANGED")
    recovery:advance(0.2)
    check(recovery.portraits[1].paint == 4 and #recovery.timers == 0, "the next event works after a paint failure")

    env.C_Timer = false
    local previous = s.paint
    s:emit("DISPLAY_SIZE_CHANGED")
    check(s.paint == previous + portraits and #s.timers == 0, "no-timer fallback still paints immediately")

    print(string.format("PORTRAIT_DISPLAY %s portraits=%d burstPaints=%d burstTimers=%d dragPaints=%d dragTimers=%d",
        client, portraits, burst.paint, burst.arms, drag.paint, drag.arms))
end

for _, client in ipairs({"retail", "forever", "classic", "era", "anniversary"}) do
    replay(client, client ~= "era" and client ~= "anniversary")
end
print(string.format("portrait display burst: %d checks passed%s", checks, measure and " (measurement)" or ""))
