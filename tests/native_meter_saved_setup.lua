-- Verify the shutdown transaction and, optionally, replay Blizzard's pinned
-- startup loader. This fixture does not emulate native serialization or taint.
local source = arg[1] or "Battlezonemap/FluxBlizzardMeter.lua"
local nativeSource = arg[2]
local originalArgs = arg
arg = {source, "--harness"}
local harness = assert(loadfile("tests/native_meter_ownership.lua"))()
arg = originalArgs

local checks = 0
local function check(value, label)
    checks = checks + 1
    assert(value, label)
end

local function native(typeID)
    return {kind = "blizzard", damageMeterType = typeID}
end

local function split(first, ...)
    local bottom = {}
    for _, typeID in ipairs({...}) do bottom[#bottom + 1] = native(typeID) end
    return {
        id = "test",
        topSlots = {{kind = "plugin", plugin = "DETAILS_PLUGIN_FLUX_THREAT"}, native(first)},
        bottomSlots = bottom,
    }
end

local function replayNativeLoader(settings)
    if not nativeSource then return end
    local file = assert(io.open(nativeSource, "rb"))
    local text = file:read("*a")
    file:close()
    local first = assert(text:find("local MAX_DAMAGE_METER_SESSION_WINDOWS", 1, true))
    local last = assert(text:find("DamageMeterMixin = {}", first, true))
    local loader = assert(text:find("function DamageMeterMixin:LoadSavedWindowDataList()", last, true))
    local after = assert(text:find("\nfunction DamageMeterMixin:GetSessionWindowData(", loader, true))
    local state = setmetatable({DamageMeterPerCharacterSettings = settings}, {__index = _G})
    local chunk = text:sub(first, last - 1) .. "local DamageMeterMixin = {}\n"
        .. text:sub(loader, after - 1) .. "\nreturn DamageMeterMixin"
    local mixin = assert(load(chunk, "@pinned Blizzard saved-window loader", "t", state))()
    local windows = {}
    local root = {windowDataList = {}}
    function root:GetMaxSessionWindowCount() return 3 end
    function root:GetSessionType() return 0 end
    function root:SetupSessionWindow(index, row) windows[index] = row end
    mixin.LoadSavedWindowDataList(root)
    check(windows[1].damageMeterType == 0 and windows[2].damageMeterType == 2 and windows[3].damageMeterType == 3,
        "Blizzard's original startup loader creates the three requested native windows")
    check(windows[1].sessionType == 1 and windows[2].sessionType == 0,
        "Blizzard restores the existing session and supplies its own default for a new window")
end

local function boot(gamepad, rows)
    local env, state = harness(gamepad)
    local meter = env.FluxBlizzardMeter
    env.Enum.DamageMeterType.Dispels = 6
    env.Enum.DamageMeterType.Interrupts = 5
    env.ReloadUI = function() error("FluxUI requested an automatic reload") end
    env.C_UI = {Reload = env.ReloadUI}
    env.C_DamageMeter = {GetCombatSessionFromType = function() error("FluxUI inspected live meter data") end}
    env.DamageMeterPerCharacterSettings = {windowDataList = rows, otherSetting = "keep"}
    return env, state, meter
end

for _, gamepad in ipairs({false, true}) do
    local primary = {damageMeterType = 0, shown = true, sessionType = 1, locked = true}
    local original = {primary}
    local env, state, meter = boot(gamepad, original)
    table.remove(state.windows):Hide()
    local requested = split(0, 2, 3)
    function env.FluxWindowFrame:GetMeterLayoutConfig() return requested end
    env._FluxUI_CharSavedVars = {fluxWindowActiveTab = 2}
    state.event("VARIABLES_LOADED"); state.event("PLAYER_ENTERING_WORLD"); state.drain()
    local status = meter:GetLayoutStatus()
    check(status.missingNativeWindows == 2 and status.setupOnStartup,
        "the first active Meter layout queues Healing Done and HPS for the next startup")
    local shown, _, pending = meter:GetPaneDisplay(requested.id, "bottom", 1, 2)
    check(shown == false and pending, "the preview reports pending automatic setup")
    check(meter:ApplyRequestedTypes(), "selecting the layout accepts automatic setup without a native menu command")
    local accepted, _, setupOnStartup = meter:SelectNativeType("bottom", 2, 3)
    check(accepted and setupOnStartup, "the type picker accepts an absent pane for automatic startup setup")
    check(env.DamageMeterPerCharacterSettings.windowDataList == original and #state.windows == 1,
        "the running UI keeps the original persisted and live windows")

    state.event("PLAYER_LOGOUT")
    local rows = env.DamageMeterPerCharacterSettings.windowDataList
    check(rows ~= original and #rows == 3 and rows[2].damageMeterType == 2 and rows[3].damageMeterType == 3,
        "shutdown saves Healing Done and HPS in the two free secondary slots")
    check(rows[2].shown and rows[3].shown and rows[2].sessionType == nil,
        "new windows are enabled and Blizzard chooses their default session")
    check(rows[1] == primary and primary.sessionType == 1 and primary.locked
        and env.DamageMeterPerCharacterSettings.otherSetting == "keep",
        "the matching Damage window and other native preferences retain their identities and values")
    check(#original == 1 and #state.windows == 1 and state.typeCalls == 0 and state.sessionCalls == 0,
        "the shutdown write leaves old saved rows and all live native windows untouched")
    state.event("PLAYER_LOGOUT")
    check(env.DamageMeterPerCharacterSettings.windowDataList == rows, "repeated shutdown leaves satisfied settings alone")
    replayNativeLoader(env.DamageMeterPerCharacterSettings)

    requested = split(0, 6, 2)
    state.activeTab = "Map"; meter:Hide()
    state.event("PLAYER_LOGOUT")
    local updated = env.DamageMeterPerCharacterSettings.windowDataList
    check(updated[1] == primary and updated[2] == rows[2] and updated[3].damageMeterType == 6,
        "a newer saved layout preserves matching Damage and Healing and reuses the remaining native slot")
    check(rows[3].damageMeterType == 3, "reusing a stock slot copies its native settings before changing the type")
end

local hidden = {damageMeterType = 2, sessionType = 1, shown = false, nonInteractive = true}
local original = {{damageMeterType = 0, shown = true}, hidden}
local env, state, meter = boot(false, original)
meter:Embed(state.host, split(0, 2, 2)); state.drain()
state.event("PLAYER_LOGOUT")
local rows = env.DamageMeterPerCharacterSettings.windowDataList
check(rows[2].shown and rows[2].sessionType == 1 and rows[2].nonInteractive and rows[3].damageMeterType == 2,
    "a saved hidden Healing window reopens and a duplicate type gets a separate native window")
check(not hidden.shown, "the original hidden settings remain intact during the transaction")
env.DamageMeterPerCharacterSettings.windowDataList = original
state.details = true
state.event("PLAYER_LOGOUT")
check(env.DamageMeterPerCharacterSettings.windowDataList == original, "Details priority prevents native provisioning")
state.details = false
function env.FluxWindowFrame:IsTabEnabled() return false end
state.event("PLAYER_LOGOUT")
check(env.DamageMeterPerCharacterSettings.windowDataList == original, "a disabled Meter tab prevents native provisioning")
function env.FluxWindowFrame:IsTabEnabled() return true end
meter:Cleanup()
state.event("PLAYER_LOGOUT")
check(env.DamageMeterPerCharacterSettings.windowDataList == original, "cleanup cancels pending provisioning")

local opaque = setmetatable({}, {__index = function() error("opaque record was inspected") end})
env, state, meter = boot(false, {[1] = {damageMeterType = 0, shown = true}, [2] = opaque})
env.issecretvalue = function(value) return rawequal(value, opaque) end
meter:Embed(state.host, split(0, 2)); state.drain()
state.event("PLAYER_LOGOUT")
check(env.DamageMeterPerCharacterSettings.windowDataList[2] == opaque,
    "unexpected or opaque saved settings remain untouched")

print(("native meter saved setup: %d checks passed; pinned startup loader=%s"):format(checks, tostring(nativeSource ~= nil)))
