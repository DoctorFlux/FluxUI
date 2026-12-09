-- Replay the actual viewport key and the actual unit frame display-event path.
local sourceRoot = (arg[1] or "."):gsub("\\", "/")
local scenario, count = arg[2] or "regression", tonumber(arg[3]) or 40
local function read(path)
    local file = assert(io.open(sourceRoot .. "/" .. path, "rb"))
    local text = file:read("*a"):gsub("\r\n", "\n")
    file:close()
    return text
end

local fixture = read("tests/unit_squeeze_combat_release.lua")
fixture = fixture:sub(1, assert(fixture:find("\nlocal work\n", 1, true)) - 1)
local fixtureEnv = setmetatable({arg = {sourceRoot .. "/UnitFrames/FluxUnitFrames_Shared.lua"}}, {__index = _G})
local state, UF, env = assert(load(fixture .. "\nreturn fixture", "@unit-squeeze-fixture", "t", fixtureEnv))()()
local settings = read("FluxDefaultSettings.lua")
local start = settings:find("local emulatedKey, emulatedKeyUI", 1, true)
    or assert(settings:find("--- Cache key for UI scale + resolution", 1, true))
local last = assert(settings:find("function FluxUILayoutSqueeze.GetEffectiveEmulatedDependentXFactorForUnitFrames()", start, true))
last = assert(settings:find("\nend", last, true)) + 3
assert(load(settings:sub(start, last), "@actual-viewport-key", "t", env))()
local viewport = env.FluxUILayoutSqueeze
local scale, width, height = "0.64", 1600.25, 1000
local native, conversions, computes = 0, 0, 0
env.GetCVar = function(name) assert(name == "uiScale"); native = native + 1; return scale end
env.GetScreenWidth = function() native = native + 1; return width end
env.GetScreenHeight = function() native = native + 1; return height end
viewport.ComputeEmulatedFullMainBarSqueezeFactors = function()
    computes = computes + 1
    return state.factor
end
if scenario ~= "timing" then
    env.tostring = function(value)
        if type(value) == "number" then conversions = conversions + 1 end
        return tostring(value)
    end
end

local function expected(keyScale, keyWidth, keyHeight)
    return tostring(keyScale or "") .. "\0" .. tostring(tonumber(keyWidth) or 0) .. "\0" .. tostring(tonumber(keyHeight) or 0)
end

local checks = 0
local function check(ok, label)
    checks = checks + 1
    assert(ok, label)
end

if scenario == "parity" or scenario == "regression" then
    for _, values in ipairs({
        {"0.64", 1600.25, 1000}, {"0.64", 1600.25, 1000}, {"0.65", 1600.25, 1000},
        {"0.65", 1600.25, 1000.0}, {"0.65", 1600.25, 1000}, {"0.65", 1600.25, -1 / math.huge},
        {"0.65", 1600.25, 0}, {nil, "1600.25", nil}, {nil, "bad", 0}, {nil, 0 / 0, math.huge},
        {0.64, 1900, 1100}, {0.64, 1900, 1100},
    }) do
        scale, width, height = values[1], values[2], values[3]
        check(viewport.GetEmulatedDependentCacheKey() == expected(scale, width, height),
            "canonical display signatures match for every observed input")
    end
    scale, width, height = "0.64", 1600.25, 1000
    check(viewport.GetEffectiveEmulatedDependentXFactorForUnitFrames() == state.factor, "initial factor")
    state.factor = .625
    check(viewport.GetEffectiveEmulatedDependentXFactorForUnitFrames() == .8125, "old factor remains until invalidation")
    viewport.InvalidateEmulatedDependentCache()
    check(viewport.GetEffectiveEmulatedDependentXFactorForUnitFrames() == .625, "explicit invalidation keeps following geometry")
    width, state.factor = 1599.75, .75
    check(viewport.GetEffectiveEmulatedDependentXFactorForUnitFrames() == .75, "native inputs refresh factor without explicit invalidation")
    height, state.factor = 1100, .875
    check(viewport.GetEffectiveEmulatedDependentXFactorForUnitFrames() == .875, "height is still part of the key")
    scale, state.factor = "0.70", .5
    check(viewport.GetEffectiveEmulatedDependentXFactorForUnitFrames() == .5, "scale is still part of the key")

    for _, unit in ipairs({"player", "target", "focus", "pet", "party1"}) do state:add(unit) end
    local changed, original = false, {}
    state:reset()
    for i, frame in ipairs(state.frames) do
        original[i] = frame.SetWidth
        frame.SetWidth = function(self, value)
            original[i](self, value)
            if not changed then
                changed = true
                width = width + .5
                state.factor = .25
            end
        end
    end
    state:fire("DISPLAY_SIZE_CHANGED")
    local originalFactorWidths, newFactorWidths = 0, 0
    for _, frame in ipairs(state.frames) do
        if frame.width == frame._fluxLayoutBaseWidth * .5 then originalFactorWidths = originalFactorWidths + 1 end
        if frame.width == frame._fluxLayoutBaseWidth * .25 then newFactorWidths = newFactorWidths + 1 end
    end
    check(originalFactorWidths == 1 and newFactorWidths == 4, "native width changes during earlier layout stay observable")
    check(state.partitions == 5 and state.atlas == 5 and state.outer == 5 and state.notifications == 1,
        "display layout and dependent cadence are unchanged")
    if scenario == "regression" then
        scale, width, height = "0.68", 1700.125, 1024
        native, conversions = 0, 0
        local key = expected(scale, width, height)
        for _ = 1, 10 do
            check(viewport.GetEmulatedDependentCacheKey() == key, "unchanged viewport key keeps its public spelling")
        end
        check(native == 30 and conversions == 2, "unchanged viewport key skips numeric formatting while retaining all input reads")
    end
    print(("Viewport key parity passed %d checks"):format(checks))
    return
end

for _, unit in ipairs({"player", "target", "focus", "pet", "party1"}) do state:add(unit) end
state:reset()
native, conversions, computes = 0, 0, 0
collectgarbage("collect")
local heap = collectgarbage("count")
collectgarbage("stop")
local began = os.clock()
local digest = 0
for i = 1, count do
    width = 1600.25 + i / 8
    state.factor = .75 + (i % 5) / 32
    state:fire("UI_SCALE_CHANGED")
    state:fire("DISPLAY_SIZE_CHANGED")
    digest = (digest * 31 + math.floor(state.frames[1].width * 1024 + .5)) % 1000000007
end
local cpu = (os.clock() - began) * 1000
local bytes = math.floor((collectgarbage("count") - heap) * 1024 + .5)
print(("%s %.3f %d %d %d %d %d %d %d %d %d %d"):format(_VERSION, cpu, bytes, native, conversions, computes,
    state.writes, state.partitions, state.atlas, state.outer, state.notifications, digest))
