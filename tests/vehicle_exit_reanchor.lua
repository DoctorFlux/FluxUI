local function noop() end
local function texture()
    return { SetTexture = noop, SetAllPoints = noop, SetTexCoord = noop, SetBlendMode = noop }
end
local points, writes, shown, locked, queued, login = {}, 0, false, false
local button = {
    EnableMouse = noop, RegisterForClicks = noop, SetSize = noop, SetFrameStrata = noop, SetFrameLevel = noop,
    CreateTexture = texture, SetNormalTexture = noop, SetPushedTexture = noop, SetHighlightTexture = noop,
    GetNormalTexture = noop, GetPushedTexture = noop, GetHighlightTexture = noop,
    RegisterEvent = noop, Enable = noop,
    Hide = function() shown = false end, Show = function() shown = true end, IsShown = function() return shown end,
    GetNumPoints = function() return #points end,
    GetPoint = function(_, i) return table.unpack(points[i]) end,
    ClearAllPoints = function() assert(not locked); points = {}; writes = writes + 1 end,
    SetPoint = function(_, ...) assert(not locked); points[1] = { ... }; writes = writes + 1 end,
}
function button:SetScript(event, fn) self[event] = fn end

local env = setmetatable({
    FLUX_API = { isRetail = true }, UIParent = {},
    CreateFrame = function() return button end,
    InCombatLockdown = function() return locked end,
    UnitOnTaxi = function() return false end,
}, { __index = _G })
local fx = { AfterLogin = function(fn) login = fn end, Combat = { Defer = function(_, fn) queued = fn end } }
local first, replacement, secret = {}, {}, {}
env.issecretvalue = function(value) return value == secret end
local ns = { Flux = fx, PlayerFrame = { outerBorderFrame = first } }
local source = os.getenv("FLUX_VEHICLE_EXIT_SOURCE") or "Other/FluxVehicleExitButton.lua"
assert(loadfile(source, "t", env))("_FluxUI", ns)
login()

local before = writes
for _ = 1, 30 do button:OnEvent("PLAYER_REGEN_ENABLED") end
print("Stable vehicle-exit anchor writes across 30 exits: " .. (writes - before))
assert(writes == before and points[1][2] == first, "matching anchor remains in place")

points[2] = { "TOP", first, "BOTTOM", 0, 0 }
button:OnEvent("PLAYER_REGEN_ENABLED")
assert(#points == 1 and writes == before + 2, "extra anchors are repaired")
points[1][5] = secret
button:OnEvent("PLAYER_REGEN_ENABLED")
assert(points[1][5] == 2 and writes == before + 4, "opaque offsets preserve the native repair path")

locked = true
ns.PlayerFrame.outerBorderFrame = replacement
button:OnEvent("PLAYER_REGEN_ENABLED")
assert(queued and points[1][2] == first, "combat defers a required reanchor")
locked = false
queued()
button:OnEvent("PLAYER_REGEN_ENABLED")
assert(points[1][2] == replacement and writes == before + 6, "frame replacement triggers exactly one repair")
print("Vehicle exit anchor: 5 checks passed")
