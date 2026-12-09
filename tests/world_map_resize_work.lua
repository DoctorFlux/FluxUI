-- Reuse the production surface lifecycle fixture to measure the mounted resize path.
local source = arg[1] or "Battlezonemap/FluxBattlefieldWorldMap.lua"
local fixturePath = arg[2] or "tests/world_map_surface.lua"
local mode, client = arg[3] or "regression", arg[4] or "forever"
local ticks, shape = tonumber(arg[5]) or 40, arg[6] or "changing"
local fixtureEnv = setmetatable({arg = {source, "--fixture"}}, {__index = _G})
local loadFixture
if setfenv then loadFixture = setfenv(assert(loadfile(fixturePath)), fixtureEnv)
else loadFixture = assert(loadfile(fixturePath, "t", fixtureEnv)) end
local Runtime = loadFixture()
local env, state = Runtime(client)
local world = state.world
local canvasRefreshes = 0
function world:OnFrameSizeChanged() canvasRefreshes = canvasRefreshes + 1 end
state.bridge:Activate(state.battlefield)
state:Flush()
assert(state.bridge:IsEmbedded() and world:IsVisible(), "mount original World Map")
local viewport, scroll = world:GetParent(), world.ScrollContainer
local sceneWidth, sceneHeight = world:GetWidth(), world:GetHeight()
local draws, geometryReads, relativeReads, depth = 0, 0, 0, 0
local function wrap(frame, method)
    local original = frame[method]
    frame[method] = function(self)
        if depth == 0 then
            geometryReads = geometryReads + 1
            if method == "GetEffectiveScale" or method == "GetLeft" or method == "GetTop" then
                relativeReads = relativeReads + 1
            end
        end
        depth = depth + 1
        local value = original(self)
        depth = depth - 1
        return value
    end
end
if mode ~= "timing" then
    for _, frame in ipairs({world, scroll}) do
        for _, name in ipairs({"GetEffectiveScale", "GetLeft", "GetTop", "GetWidth", "GetHeight"}) do
            wrap(frame, name)
        end
    end
end
local function PaintViewport(i)
    if shape == "changing" then
        local target = state.battlefield.ScrollContainer
        target:SetSize(400 + i % 23, 268 + i % 17)
        viewport.scripts.OnSizeChanged(viewport)
        draws = draws + 1
    end
    state:DispatchEvent("DISPLAY_SIZE_CHANGED")
    state:DispatchEvent("UI_SCALE_CHANGED")
    state:Flush()
end
local function MatchScene()
    local scale = math.min(viewport:GetWidth()/sceneWidth, viewport:GetHeight()/sceneHeight)
    local _, relative, _, x, y = world:GetPoint(1)
    assert(world:GetParent() == viewport and relative == viewport and world:GetNumPoints() == 1,
        "outer world is still placed from the native viewport")
    assert(world:GetWidth() == sceneWidth and world:GetHeight() == sceneHeight
        and math.abs(world:GetScale() - scale) < .0001, "same logical scene and viewport scale")
    assert(math.abs(x - (viewport:GetWidth()/scale-sceneWidth)/2) < .01
        and math.abs(y + (viewport:GetHeight()/scale-sceneHeight)/2) < .01,
        "same centered attachment")
    assert(scroll:GetNumPoints() == 2, "native scroll retains both corners")
end
local function Writes()
    return (world.geometryWrites or 0) + (scroll.geometryWrites or 0)
end

local saves = {canvas = canvasRefreshes, writes = Writes(), timers = state.timerSchedules, map = state.mapWrites,
    hooks = #state.hooks, frames = #state.frames, scans = state.scans}
collectgarbage("collect")
local heap = collectgarbage("count")
collectgarbage("stop")
local start = os.clock()
for i = 1, ticks do PaintViewport(i) end
local ms = (os.clock() - start) * 1000
local bytes = math.floor((collectgarbage("count") - heap) * 1024 + .5)
collectgarbage("restart")
collectgarbage("collect")
collectgarbage("collect")
local retained = math.floor(collectgarbage("count") * 1024 + .5)
local reads, relatives = geometryReads, relativeReads
local writes, timers, maps = Writes() - saves.writes, state.timerSchedules - saves.timers, state.mapWrites - saves.map
MatchScene()
assert(canvasRefreshes == saves.canvas and state.scans == saves.scans and #state.hooks == saves.hooks
    and #state.frames == saves.frames and maps == 0 and timers == ticks and #state.timers == 0,
    "resize keeps native zoom, pins, map, frames, hook and wake ownership")

local function DigestGeometry()
    local info = state.bridge:GetDiagnostics()
    local fields = {info.root, info.viewport, info.scroll, info.canvas, info.sceneWidth, info.sceneHeight}
    local text = table.concat(fields, "\n")
    local digest = 0
    for index = 1, #text do digest = (digest * 33 + text:byte(index)) % 1000000007 end
    return digest
end
if mode == "timing" or mode == "operations" then
    print(("%s %.3f %d %d %d %d %d %d %d %d %d"):format(_VERSION, ms, bytes, retained,
        reads, relatives, writes, timers, draws, canvasRefreshes - saves.canvas, DigestGeometry()))
    return
end

if mode == "regression" then
    assert(relatives == 0, "mounted resize skips unused relative scene sampling")
end
local digest = DigestGeometry()
local timerCount = state.timerSchedules
world:SetSize(sceneWidth + 40, sceneHeight + 20)
assert(state.timerSchedules == timerCount + 1, "native root size still schedules a repair")
state:Flush()
MatchScene()
local nativeCanvasRefreshes = canvasRefreshes
timerCount = state.timerSchedules
scroll:SetSize(sceneWidth + 50, sceneHeight + 50)
assert(state.timerSchedules == timerCount + 1, "native scroll size still schedules a repair")
state:Flush()
assert(canvasRefreshes == nativeCanvasRefreshes, "anchored scroll size callback preserves logical canvas")
MatchScene()
local anchorWrites = Writes()
state.combat = true
state:DispatchEvent("DISPLAY_SIZE_CHANGED")
state:Flush()
assert(Writes() == anchorWrites, "native layout remains protected in combat")
state.combat = false
state:Event("PLAYER_REGEN_ENABLED")
MatchScene()

env.ToggleWorldMap()
state:Flush()
assert(not state.bridge:IsEmbedded() and world:GetParent() == env.UIParent and world:IsShown(),
    "native full-map handoff keeps the original map")
env.ToggleWorldMap()
state:Flush()
assert(state.bridge:IsEmbedded(), "closing the full map returns the same surface")
state.bridge:Deactivate()
state:Flush()
state:CheckRestored("resize replay")
assert(#state.timers == 0, "all queued work settles")
print(("World Map resize and handoff passed %s %d %d %d %d %d"):format(
    client, ticks, digest, writes, canvasRefreshes, state.timerSchedules))
