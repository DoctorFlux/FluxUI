-- Run the real display, width-preparation and aura refresh coordinators.
-- An archived source path plus --measure records work without budget assertions.
local path = arg[1] or "UnitFrames/FluxUnitFrames_Auras.lua"
local measure = arg[2] == "--measure"
local file = assert(io.open(path, "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()

local function section(first, last)
    local start = assert(source:find(first, 1, true), first)
    local stop = last and assert(source:find(last, start + #first, true), last)
    return source:sub(start, stop and stop - 1)
end

local body = section("function UF.UpdateAuraPosition(frame)", "local function SweepContainerCooldownDurations")
    .. section("local function CancelAuraDebounce(frame)", "-- Leading throttle")
    .. section("function UF.UpdateAuras(frame)", "-- Cleanup function")
    .. section("local function FluxRefreshAllEnabledUnitAuras()")

local function loadInEnvironment(code, env)
    if setfenv then
        return setfenv(assert(loadstring(code, "@aura-display-source")), env)
    end
    return assert(load(code, "@aura-display-source", "t", env))
end

local checks = 0
local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local function budget(value, why)
    if not measure then check(value, why) end
end

local function fixture(engine, hasFocus, legacyAuraAPI)
    local state = {width = 210, now = 1, layouts = 0, paints = 0, invalidations = 0, anchors = 0, repositions = 0,
        renewals = 0, cancelled = 0, pending = {}}
    local function newFrame(unit)
        local frame = {unit = unit, layouts = 0, paints = 0, BuffContainer = {}, DebuffContainer = {}}
        frame.BuffContainer.owner, frame.DebuffContainer.owner = frame, frame
        return frame
    end
    local target, focus, pet = newFrame("target"), hasFocus and newFrame("focus"), newFrame("pet")
    local cache = {[target] = true, [pet] = true}
    if focus then cache[focus] = true end
    local frame = {RegisterEvent = function() end}
    function frame:SetScript(name, callback)
        assert(name == "OnEvent")
        self.emit = callback
    end

    local function paint(container)
        local owner = container.owner
        assert(owner.preparedWidth == state.width, "aura paint must follow current width preparation")
        state.paints, owner.paints = state.paints + 1, owner.paints + 1
    end

    local env = setmetatable({
        UF = {
            FrameUsesEngineAuras = function() return engine end,
            SyncEngineAuras = paint,
        },
        AuraOwn = {BuildPlayerDebuffInstanceSet = function()
            state.renewals = state.renewals + 1
            return {}
        end},
        Flux = {Combat = {Defer = function(key, callback) state.pending[key] = callback end}},
        FluxUILayoutSqueeze = {InvalidateEmulatedDependentCache = function()
            state.invalidations = state.invalidations + 1
        end},
        ns = {TargetFrame = target, FocusFrame = focus},
        auraCache = cache,
        playerDebuffInstanceIDs = {},
        DEFAULT_MAX_DEBUFFS = 12,
        UpdateAuraContainer = paint,
        GetIsPreDF = function() return legacyAuraAPI end,
        GetTime = function() return state.now end,
        InCombatLockdown = function() return state.combat end,
        CreateFrame = function() return frame end,
        UnitExists = function() return true end,
        RefreshBorderedAuraLayoutsForFrame = function(owner)
            state.layouts, owner.layouts = state.layouts + 1, owner.layouts + 1
            owner.preparedWidth = state.width
        end,
        ShouldAurasAnchorAboveUnit = function() return state.above end,
        GetAuraPanelAnchorFrame = function(owner) return owner end,
        GetAuraPanelAnchorOffsets = function() return 1, 2, 3 end,
        PositionAurasInBorderedContainer = function(container)
            assert(container.owner.preparedWidth == state.width and container.anchorPoint,
                "icon position must follow current width and anchoring")
        end,
        SetAuraPanelAnchor = function(container, point)
            state.anchors = state.anchors + 1
            container.anchorPoint = point
        end,
        FluxUnitFrames_GetPlayerTargetPlacement = function() return state.placement end,
        FluxUIPositionFocusFrameDefault = function() state.repositions = state.repositions + 1 end,
    }, {__index = _G})
    env._G = env
    loadInEnvironment(body, env)()
    return state, frame, target, focus, pet, env
end

local function replay(client, engine, hasFocus)
    local state, frame, target, focus, pet, env = fixture(engine, hasFocus)
    target._fluxAuraDebounceUnit = "old-target"
    target._fluxAuraDebounceHandle = {Cancel = function() state.cancelled = state.cancelled + 1 end}
    state.placement = hasFocus and 2 or 1
    frame:emit("DISPLAY_SIZE_CHANGED")
    check(target.preparedWidth == 210 and target._fluxAuraLastRefresh == 1, "first display notification refreshes immediately")
    check(state.cancelled == 1 and not target._fluxAuraDebounceHandle and not target._fluxAuraDebounceUnit,
        "force refresh retires outstanding target aura work")
    state.width, state.now, state.above = 235, 2, true
    frame:emit("UI_SCALE_CHANGED")
    check(target.preparedWidth == 235 and pet.preparedWidth == 235 and state.invalidations == 2,
        "settled scale notification sees changed geometry immediately")
    if focus then
        check(focus.preparedWidth == 235 and focus.BuffContainer.anchorPoint == "BOTTOMLEFT"
            and focus.DebuffContainer.anchorPoint == "BOTTOMRIGHT" and state.repositions == 2,
            "focus retains final aura direction and raid layout callbacks")
    end
    budget(target.paints == 4 and target.layouts == 2, "cached target gets one layout and paint per notification")
    budget(state.layouts == (hasFocus and 10 or 4) and state.paints == (hasFocus and 16 or 8),
        "display size and scale visits avoid duplicate geometry and target row work")
    budget(state.renewals == (engine and 0 or state.paints / 2), "each packed aura repaint prepares one debuff set")
    print(string.format("AURA_DISPLAY %s layouts=%d panelPaints=%d targetLayouts=%d targetPanelPaints=%d packedDebuffScans=%d",
        client, state.layouts, state.paints, target.layouts, target.paints, state.renewals))

    env.auraCache[target] = nil
    local paints = target.paints
    frame:emit("DISPLAY_SIZE_CHANGED")
    check(target.paints == paints + 2, "uncached target still receives a fallback repaint")
    if focus then
        env.UF.UpdateAuraPosition = nil
        env.auraCache[focus] = nil
        paints = focus.paints
        frame:emit("UI_SCALE_CHANGED")
        check(focus.paints == paints + 2, "absent focus position owner preserves the fallback repaint")
    end

    state.combat, paints = true, state.paints
    frame:emit("DISPLAY_SIZE_CHANGED")
    frame:emit("UI_SCALE_CHANGED")
    check(state.paints == paints and state.pending["layout.aura.squeeze"], "combat defers the named aura layout owner")
    state.combat, state.width = false, 260
    state.pending["layout.aura.squeeze"]()
    check(target.preparedWidth == 260 and (not focus or focus.preparedWidth == 260), "combat release refreshes final width")
end

replay("retail", true, true)
replay("forever", true, true)
replay("classic", false, true)
replay("era", false, false)
replay("anniversary", false, false)

local legacy, frame = fixture(false, false, true)
frame:emit("DISPLAY_SIZE_CHANGED")
check(legacy.renewals == 0 and legacy.paints > 0, "legacy UnitAura route still repaints without a packed debuff scan")
print(string.format("unit aura display work: %d checks passed%s", checks, measure and " (measurement)" or ""))
