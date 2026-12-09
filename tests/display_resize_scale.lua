local name = (arg and arg[1]) or "FluxDefaultSettings.lua"
local file = assert(io.open(name, "rb"))
local source = file:read("*a")
file:close()
local first = assert(source:find("-- Initialize / Event Handler", 1, true))
local last = assert(source:find("-- Print debug info", first, true))
local code = "local lastDisplaySize\n" .. source:sub(first, last - 1)

local function Fixture()
    local frame = { RegisterEvent = function() end }
    function frame:SetScript(_, fn) self.handle = fn end
    local state = { now = 0, width = 1920, height = 1080, reads = 0, timers = 0, peak = 0, armed = 0 }
    local queue, requests, writes = {}, {}, {}
    local settings = { useUIScale = "1", uiScale = "1" }
    local env = setmetatable({
        CreateFrame = function() return frame end,
        FluxDefaultSettings = {},
        FluxUILayoutSqueeze = { RequestRefresh = function(reason)
            requests[reason] = (requests[reason] or 0) + 1
        end },
        GetPhysicalScreenSize = function() return state.width, state.height end,
        GetTime = function() return state.now end,
        InCombatLockdown = function() return state.combat end,
        GetOptimalUIScale = function()
            state.reads = state.reads + 1
            return tostring(state.height / 1080)
        end,
        GetCVar = function(cvar) return settings[cvar] end,
        FluxSetCVar = function(cvar, value)
            if cvar == "uiscale" then settings.uiScale = value end
            writes[#writes + 1] = { cvar, value }
        end,
        C_Timer = { After = function(delay, fn)
            queue[#queue + 1] = { due = state.now + delay, fn = fn }
            state.timers = state.timers + 1
            state.peak = math.max(state.peak, #queue)
        end },
        FluxArmPendingCombatFlush = function() state.armed = state.armed + 1 end,
        FluxDisarmPendingCombatFlushIfIdle = function() end,
    }, { __index = _G })
    if setfenv then
        setfenv(assert(loadstring(code, name)), env)()
    else
        assert(load(code, name, "t", env))()
    end
    local function Advance(at)
        while true do
            local index, due
            for i, timer in ipairs(queue) do
                if timer.due <= at and (not due or timer.due < due) then index, due = i, timer.due end
            end
            if not index then break end
            state.now = due
            table.remove(queue, index).fn()
        end
        state.now = at
    end
    return state, Advance, frame, requests, writes
end

do
    local state, advance, frame, requests, writes = Fixture()
    frame:handle("DISPLAY_SIZE_CHANGED")
    advance(0.25)
    frame:handle("DISPLAY_SIZE_CHANGED")
    frame:handle("UI_SCALE_CHANGED")
    advance(0.49)
    assert(state.reads == 0)
    advance(0.5)
    assert(state.reads == 1 and #writes == 0 and state.timers == 1)
    assert(requests.display_size == 2 and requests.ui_scale == 1 and requests.display_size_settled == 1)
end

do
    local state, advance, frame, requests, writes = Fixture()
    for i = 1, 40 do
        advance(i / 100)
        state.height = 1080 - i * 5
        frame:handle("DISPLAY_SIZE_CHANGED")
    end
    advance(1)
    assert(requests.display_size == 40 and #writes == 2 and writes[2][2] == tostring(880 / 1080))
    print(("display_resize_scale: 40 resize events, %d scale computations, %d timer registrations, %d pending peak")
        :format(state.reads, state.timers, state.peak))
    if not (arg and arg[2] == "parity-only") then
        assert(state.reads == 1 and requests.display_size_settled == 1, "repeat settled scale work")
        assert(state.timers == 2 and state.peak == 1, "expected one pending resize timer")
    end
end

do
    local state, advance, frame, requests, writes = Fixture()
    state.height, state.combat = 900, true
    frame:handle("DISPLAY_SIZE_CHANGED")
    advance(0.5)
    assert(state.armed == 1 and frame.pendingScaleUpdate and frame.pendingSqueezeRefresh)
    assert(state.reads == 0 and #writes == 0)
    state.combat = false
    frame:handle("PLAYER_REGEN_ENABLED")
    frame:handle("PLAYER_REGEN_ENABLED")
    assert(state.reads == 1 and #writes == 2 and requests.post_combat == 1)
    assert(not frame.pendingScaleUpdate and not frame.pendingSqueezeRefresh and not requests.display_size_settled)
end

if not (arg and arg[2] == "parity-only") then
    local state, advance, frame, requests, writes = Fixture()
    state.height, state.combat = 900, true
    frame:handle("DISPLAY_SIZE_CHANGED")
    advance(0.5)
    advance(0.6)
    state.height = 860
    frame:handle("DISPLAY_SIZE_CHANGED")
    advance(0.7)
    state.combat = false
    frame:handle("PLAYER_REGEN_ENABLED")
    assert(state.reads == 0 and #writes == 0 and requests.post_combat == 1)
    advance(1.11)
    assert(state.reads == 1 and #writes == 2 and writes[2][2] == tostring(860 / 1080))
end

print("display_resize_scale: isolated events, final dimensions and combat deferral passed")
