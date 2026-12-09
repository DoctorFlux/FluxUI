
-- Replay the actual per-frame mana spark owners with the existing mana fixture.
local file = assert(io.open("tests/mp5_mana_ticks.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
source = source:sub(1, assert(source:find("for _,branch in ipairs", 1, true)) - 1)
local loadChunk = loadstring or load
local make = assert(loadChunk(source .. "\nreturn fixture", "@mp5-spark-fixture"))()
local mode = arg[1] or "candidate"
local checks = 0

local function check(value, description)
    assert(value, description)
    checks = checks + 1
end

local function fixture(branch)
    local s, env, ns = make(branch, 60)
    s.Initialize()
    s.Flush()
    local stats = { clears = 0, sparkPoints = 0, overlayPoints = 0, power = 0, max = 0, value = 0 }
    local parentOf = { [s.tick.spark] = s.tick, [s.fsr.spark] = s.fsr }
    local methods = getmetatable(env.UIParent).__index
    local oldPoint, oldClear = methods.SetPoint, methods.ClearAllPoints
    for spark in pairs(parentOf) do
        spark.anchors = {}
        if spark.point then spark.anchors[spark.point[1]] = spark.point end
    end

    -- Native SetPoint replaces a point with the same own anchor name.
    -- Reuse mock anchor storage so timings do not count table creation in mocks.
    function methods:SetPoint(ownPoint, parent, targetPoint, x, y)
        if not parentOf[self] then
            stats.overlayPoints = stats.overlayPoints + 1
            oldPoint(self, ownPoint, parent, targetPoint, x, y)
            return
        end
        stats.sparkPoints = stats.sparkPoints + 1
        self.anchors[ownPoint] = self.anchorValues or {}
        self.anchorValues = self.anchors[ownPoint]
        self.anchorValues[1], self.anchorValues[2] = parent, targetPoint
        self.anchorValues[3], self.anchorValues[4] = x, y
    end
    function methods:ClearAllPoints()
        if not parentOf[self] then oldClear(self); return end
        stats.clears = stats.clears + 1
        for anchor in pairs(self.anchors) do self.anchors[anchor] = nil end
    end
    function methods:GetWidth()
        if self == s.tick or self == s.fsr then return self.point[2].width + 12 end
        return self.width
    end
    function methods:GetHeight()
        if self == s.tick or self == s.fsr then return self.point[2].height + 12 end
        return self.height
    end
    local setValue = methods.SetValue
    function methods:SetValue(value)
        stats.value = stats.value + 1
        setValue(self, value)
    end
    ns.API.SafeUnitPower = function()
        stats.power = stats.power + 1
        return s.mana
    end
    ns.API.SafeUnitPowerMax = function()
        stats.max = stats.max + 1
        return s.maximum
    end
    return s, env, ns, stats
end

local function play(s, env, rate, frames, capture)
    for i = 1, frames do
        if i == 2 * rate then
            s.combat = true
            s.mana = 55
            s.Event("UNIT_POWER_UPDATE", "player", "MANA")
            s.Event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast")
        elseif i == 8 * rate then
            s.powerType = 3
            s.player.isAdditionalPowerShown = true
            s.player.AdditionalPower.width = 318
            s.player.AdditionalPower.height = 21
            s.Event("UNIT_DISPLAYPOWER")
        elseif i == 10 * rate then
            s.player.AdditionalPower.width = 272
            s.player.AdditionalPower.height = 28
        elseif i == 12 * rate then
            s.powerType = 0
            s.player.isAdditionalPowerShown = false
            s.Event("UNIT_DISPLAYPOWER")
            s.Event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast")
            s.mana = 40
            s.Event("UNIT_POWER_UPDATE", "player", "MANA")
        elseif i == 18 * rate then
            s.mana = 100
            s.Event("UNIT_POWER_UPDATE", "player", "MANA")
        elseif i == 19 * rate then
            s.mana = 50
            s.Event("UNIT_POWER_UPDATE", "player", "MANA")
        end
        s.Advance(1 / rate)
        if capture then
            local bar = s.tick:IsShown() and s.tick or s.fsr:IsShown() and s.fsr
            if bar then
                local point = bar.spark.anchors.CENTER
                local width = bar:GetWidth()
                local expected = bar == s.tick and math.min(bar.value / 2 * width, width) - 2
                    or bar.value / 5 * width
                check(point and next(bar.spark.anchors) == "CENTER" and next(bar.spark.anchors, "CENTER") == nil, "active spark keeps exactly one anchor")
                check(point[1] == bar and point[2] == "LEFT" and point[4] == 0,
                    "spark stays centered on the overlay's left edge")
                check(math.abs(point[3] - expected) < 1e-8 and bar.spark.height == bar:GetHeight(),
                    "spark position and height follow the current countdown and mana geometry")
                capture[#capture + 1] = ("%s:%.12f:%.12f:%d"):format(bar == s.tick and "tick" or "fsr",
                    bar.value, point[3], bar.spark.height)
            else
                check(not env.FluxPerfMP5Armed, "no animation is armed while both overlays are hidden")
                capture[#capture + 1] = "parked"
            end
        end
    end
end

local branches = { "era", "anniversary", "tbc", "forever" }
local rates = { 60, 144, 240 }
for _, branch in ipairs(branches) do
    for _, rate in ipairs(rates) do
        local stats, output
        if mode == "timing" then
            local repeats = tonumber(arg[2]) or 5
            local fixtures = {}
            for i = 1, repeats do fixtures[i] = { fixture(branch) } end
            collectgarbage("collect")
            collectgarbage("stop")
            local before, at = collectgarbage("count"), os.clock()
            for _, f in ipairs(fixtures) do play(f[1], f[2], rate, 20 * rate) end
            print("TIMING", branch, rate, (os.clock() - at) * 1000, (collectgarbage("count") - before) * 1024)
            collectgarbage("restart")
        else
            local s, env, _, counters = fixture(branch)
            stats, output = counters, {}
            play(s, env, rate, 20 * rate, output)
            check(stats.sparkPoints == stats.value and stats.sparkPoints > 0, "each active update paints the original spark and countdown")
            if mode == "candidate" then
                check(stats.clears == 0, "active spark replaces its sole point without clearing")
            end
            print("OPS", branch, rate, stats.value, stats.sparkPoints, stats.overlayPoints, stats.power, stats.max, stats.clears)
            if arg[2] == "--trace" then
                print("TRACE", branch, rate, table.concat(output, ","))
            end
        end
    end
end
print("MP5 spark replay", mode, checks)

