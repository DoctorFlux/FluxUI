local source = arg[1] or "tools/FluxPerfProbe/FluxPerfProbe.lua"
local now, update, eventHandler, failRegistration = 0
local registered = {}
CreateFrame = function()
    return {
        SetScript = function(_, script, fn)
            if script == "OnUpdate" then update = fn
            else assert(script == "OnEvent"); eventHandler = fn end
        end,
        RegisterEvent = function(_, event)
            if failRegistration == event then error("unsupported") end
            registered[event] = true
        end,
        UnregisterEvent = function(_, event) registered[event] = nil end,
    }
end
GetTime = function() return now end
time = function() return 1800000000 + math.floor(now) end
GetBuildInfo = function() return "1.60.1", "71309", "", 16001 end
GetFramerate = function() return 60 end
GetPhysicalScreenSize = function() return 1890, 993 end
GetCVar = function(name)
    return ({ scriptProfile = "0", maxFPS = "120", maxFPSBk = "60", useMaxFPS = "1", useMaxFPSBk = "1" })[name]
end
WOW_PROJECT_ID = 18
SlashCmdList = {}
C_AddOns = {
    GetNumAddOns = function() return 1 end,
    GetAddOnName = function() return "FluxPerfProbe" end,
    IsAddOnLoaded = function(name) return name == "FluxPerfProbe" end,
}
assert(loadfile(source))("FluxPerfProbe")
local command = assert(SlashCmdList.FLUXPERFPROBE)
local cases = 0

local function arm(mode, flags)
    assert(not update and not eventHandler and not next(registered))
    now = 0
    command("boundary-fixture 5 test-id " .. (mode or "resizephases") .. " " .. (flags or "boundaries nomemory"))
    assert(update and eventHandler)
    cases = cases + 1
end

local function at(seconds, elapsed)
    local since = seconds - now
    now = seconds
    assert(update)(nil, elapsed or since)
end

local function event(seconds, typeName)
    now = seconds
    typeName = typeName or "DISPLAY_SIZE_CHANGED"
    assert(registered[typeName])
    assert(eventHandler)(nil, typeName)
end

local function last()
    assert(not update and not eventHandler and not next(registered))
    return FluxPerfProbeDB[#FluxPerfProbeDB]
end

local function boundary()
    local record = last()
    local result = assert(record.resize.boundaryFrames)
    assert(result.version == 1 and result.beforeSeconds == 0.25 and result.afterSeconds == 0.75)
    assert(result.recent == nil and result.evictedEndSeconds == nil)
    return result, record
end

arm()
at(0.125, 3) -- Always discarded.
at(0.5, 0.5) -- Counted but before the first window.
at(0.875, 0.25)
event(1, "UI_SCALE_CHANGED")
event(1)
at(1.125, 0.25) -- Exact tie keeps the earlier counted frame.
at(1.75, 0.07)
at(2.875, 0.1)
event(3)
event(3, "UI_SCALE_CHANGED")
at(3.125, 0.125)
at(4.125, 1) -- Frame interval covers the latter boundary's upper edge.
at(5.5, 1.375) -- Global peak lies outside both observed boundary windows.
local result, record = boundary()
local first, second = result.windows[1], result.windows[2]
assert(result.complete and result.supported and #result.windows == 2)
assert(first.beforeCovered and first.afterCovered and second.beforeCovered and second.afterCovered)
assert(first.eventSeconds == 1 and first.peak.index == 2 and first.peak.ms == 250)
assert(first.peak.previousUpdateSeconds == 0.5 and first.peak.endSeconds == 0.875)
assert(second.eventSeconds == 3 and second.peak.index == 7 and second.peak.ms == 1000)
assert(second.peak.previousUpdateSeconds == 3.125 and second.peak.endSeconds == 4.125)
assert(record.frames == 8 and record.maxFrameMs == 1375 and record.resize.peakFrame.index == 8)
assert(record.resize.events.DISPLAY_SIZE_CHANGED.count == 2 and record.resize.events.UI_SCALE_CHANGED.count == 2)
assert(record.omitAddonMemory and record.resize.phaseRequested and not record.resize.borderTiming)

arm("resize")
at(0.25)
event(1)
at(1.1)
event(1.5)
at(1.6)
at(2.25)
at(5)
result = boundary()
assert(result.complete)
assert(result.windows[1].peak.index == 3 and result.windows[2].peak.index == 3)

arm("resizecost", "boundaries")
at(0.2)
event(0.25)
at(1.1)
event(4.9)
at(5)
result, record = boundary()
assert(not result.complete and not result.windows[1].beforeCovered and not result.windows[2].afterCovered)
assert(not record.omitAddonMemory and record.resize.timingRequested and not record.resize.phaseRequested)

arm()
at(0.125)
event(1, "UI_SCALE_CHANGED")
at(5)
result = boundary()
assert(not result.complete and #result.windows == 0 and result.supported)

arm()
at(0.125)
event(0.5)
at(1.25)
event(2)
at(2.75)
event(3)
at(5)
result = boundary()
assert(not result.complete and result.extraDisplayEvent and #result.windows == 2)

arm()
at(0.125)
event(1)
event(1)
at(5)
result = boundary()
assert(not result.complete and result.invalidTiming and #result.windows == 1)

arm()
at(0.25)
at(0.3)
at(0.28, 0.01)
event(1)
at(2)
event(3)
at(4)
at(5)
result = boundary()
assert(not result.complete and result.invalidTiming)

arm()
at(0.25)
for i = 1, 257 do at(1 + i * 0.0001, 0.0001) end
event(1.1)
at(2)
event(3)
at(4)
at(5)
result = boundary()
assert(not result.complete and not result.windows[1].beforeCovered and result.windows[2].beforeCovered)

arm()
at(0.25)
for i = 1, 257 do at(1 + i * 0.0001, 0.0001) end
at(2)
event(2.1)
at(3)
event(3.1)
at(4)
at(5)
result = boundary()
assert(result.complete and result.windows[1].beforeCovered)

failRegistration = "DISPLAY_SIZE_CHANGED"
arm()
at(0.25)
event(1, "UI_SCALE_CHANGED")
at(5)
result = boundary()
assert(not result.complete and not result.supported and #result.windows == 0)
failRegistration = nil

arm()
at(0.25)
event(1)
local saved = #FluxPerfProbeDB
command("cancel")
assert(not update and not eventHandler and not next(registered) and #FluxPerfProbeDB == saved)
arm("resize", "nomemory")
at(0.2)
event(1)
at(5)
record = last()
assert(not record.resize.boundaryFrames and record.omitAddonMemory)

now = 0
command("boundary-fixture 5 test-id merchant boundaries nomemory")
assert(not update and not eventHandler and not next(registered))
assert(cases == 12)
print("resize boundary frames: " .. cases .. " cases passed")

