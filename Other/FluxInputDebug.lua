-- Opt-in input/taint snapshots. No native hooks, input writes or idle polling.
local _, ns = ...
local Debug = {}
ns.Flux.InputDebug = Debug
local function plain(value)
    if issecretvalue and issecretvalue(value) then return "secret" end
    local kind = type(value)
    if kind == "string" or kind == "boolean" then return value end
    if kind == "number" and value == value and value > -math.huge and value < math.huge then return value end
    return nil
end
local function ReadTaintLogMode()
    local getCVar = C_CVar and C_CVar.GetCVar or GetCVar
    if getCVar then
        local ok, value = pcall(getCVar, "taintLog")
        if ok then return plain(value) end
    end
end
local function call(frame, method, ...)
    if not frame or type(frame[method]) ~= "function" then return nil end
    local ok, value = pcall(frame[method], frame, ...)
    if ok then return plain(value) end
end
local function name(frame)
    return call(frame, "GetName") or call(frame, "GetDebugName") or "anonymous"
end
local function security(object,keys)
    local result={}
    if issecretvalue and issecretvalue(object) then return {restricted=true} end
    if not object or not issecurevariable then return result end
    for _,key in ipairs(keys) do
        local ok,secure,owner=pcall(issecurevariable,object,key)
        if ok then result[key]={secure=plain(secure),owner=plain(owner)} end
    end
    return result
end
local function state(frame)
    if not frame then return { missing = true } end
    local result = { name = name(frame), attributes = {}, security = {} }
    for key, method in pairs({ shown = "IsShown", shownBase = "IsShownBase", visible = "IsVisible", mouse = "IsMouseEnabled",
        clicks = "IsMouseClickEnabled", motion = "IsMouseMotionEnabled", alpha = "GetAlpha",
        width = "GetWidth", height = "GetHeight", level = "GetFrameLevel", strata = "GetFrameStrata",
        editActive = "IsEditModeActive", editLocked = "IsEditModeLocked" }) do
        result[key] = call(frame, method)
    end
    if frame.GetParent then
        local ok, parent = pcall(frame.GetParent, frame)
        if ok and parent then result.parent = name(parent) end
    end
    if frame.GetScript then
        local ok, handler = pcall(frame.GetScript, frame, "OnClick")
        if ok then
            result.unitClickHandler = handler == SecureUnitButton_OnClick
            result.clickHandlerPresent = handler ~= nil
        end
    end
    if frame.IsProtected then
        local ok, protected, explicit = pcall(frame.IsProtected, frame)
        if ok then result.protected, result.explicitProtected = plain(protected), plain(explicit) end
    end
    for _, key in ipairs({ "unit", "type", "type1", "*type1", "type2", "*type2", "useOnKeyDown", "unit1", "*unit1", "helpbutton1", "*helpbutton1", "downbutton1" }) do
        result.attributes[key] = call(frame, "GetAttribute", key)
    end
    if issecurevariable then
        for _, key in ipairs({ "OnEditModeEnter", "OnEditModeExit", "Show", "Hide", "SetPoint", "SetScale",
            "HighlightSystem", "ClearHighlight", "isSelected", "isHighlighted", "systemInfo", "editModeForceShow" }) do
            local ok, secure, owner = pcall(issecurevariable, frame, key)
            if ok then result.security[key] = { secure = plain(secure), owner = plain(owner) } end
        end
    end
    local clicks = frame.GetRegisteredClicks and { pcall(frame.GetRegisteredClicks, frame) }
    if clicks and clicks[1] then
        result.registeredClicks = {}
        for i = 2, #clicks do result.registeredClicks[#result.registeredClicks + 1] = plain(clicks[i]) end
    end
    return result
end
local names = { "FluxUnitFrame_player", "FluxUnitFrameOuter_player", "PlayerFrame", "TargetFrame", "FocusFrame",
    "FluxPlayerPortraitTransmogClick", "FluxPlayerPortraitHoverCatcher", "FluxPortraitOutfitCombatHider",
    "StanceBar", "PetActionBar", "PossessActionBar", "CompactPartyFrame", "PartyFrame", "GameMenuFrame", "EditModeManagerFrame" }
local gridNames={"MainActionBar","MultiBarBottomLeft","MultiBarBottomRight","MultiBarLeft","MultiBarRight","MultiBar5","MultiBar6","MultiBar7"}
local gridFields={"SetShown","SetShowGrid","GetShowGrid","HasAction","UpdateVisibility","UpdateShownButtons",
    "actionButtons","shownButtonContainers","numButtonsShowable","showAllButtons","noSpacers","index","showgrid","bar","container"}
local function captureGrids(snapshot)
    snapshot.nativeGrids={}
    for _,key in ipairs(gridNames) do
        local bar=_G[key]
        local record={frame=state(bar),security=security(bar,gridFields),buttons={}}
        snapshot.nativeGrids[key]=record
        local buttons=bar and bar.actionButtons
        if type(buttons)=="table" and not (issecretvalue and issecretvalue(buttons)) then
            for i=1,12 do
                local button=buttons[i]
                if button and not (issecretvalue and issecretvalue(button)) then
                    record.buttons[i]={name=name(button),security=security(button,gridFields),
                        entry=security(buttons,{i}),container=security(button.container,{"SetShown","Show","Hide"}),
                        statehidden=call(button,"GetAttribute","statehidden")}
                end
            end
        end
    end
    snapshot.gridGlobals=security(_G,{"MultiActionBar_ShowAllGrids","MultiActionBar_HideAllGrids","GetMultiActionBars","PlayerSpellsFrame"})
    snapshot.spellbookMixins={
        frame=security(_G.SpellBookFrameMixin,{"OnShow","UpdateSpells","ShouldDisplaySpellBookItem"}),
        item=security(_G.SpellBookItemMixin,{"UpdateVisuals","UpdateSubName","OnIconClick"})}
end
function Debug.Capture(includeGrids)
    local snapshot = { schema = 2, time = date and date("%Y-%m-%d %H:%M:%S"), frames = {}, foci = {},
        combat = InCombatLockdown and InCombatLockdown(), editBusy = FluxEditModeBusy and FluxEditModeBusy(),
        helpers = { api = type(FLUX_API), events = type(FluxSafeRegisterUnitEvent), atlas = type(FluxHasAtlas),
            microSize = type(FluxGetStandardMicroButtonSize) } }
    -- Retain partial evidence if a newly restricted native read fails later.
    FluxPerfCaptureDB = FluxPerfCaptureDB or {}
    FluxPerfCaptureDB.inputDebug = snapshot
    snapshot.taintLog = ReadTaintLogMode()
    if C_ClickBindings and C_ClickBindings.GetBindingType then
        snapshot.clickBindings = {}
        local mods = MakeModifiers and MakeModifiers() or 0
        for _, button in ipairs({ "LeftButton", "RightButton", "MiddleButton" }) do
            local ok, kind = pcall(C_ClickBindings.GetBindingType, button, mods)
            local row = { bindingType = ok and plain(kind) or "error" }
            if C_ClickBindings.GetEffectiveInteractionButton then
                local good, effective = pcall(C_ClickBindings.GetEffectiveInteractionButton, button, mods)
                if good then row.effective = plain(effective) end
            end
            snapshot.clickBindings[button] = row
        end
    end
    for _, key in ipairs(names) do
        local frame = _G[key]
        snapshot.frames[key] = state(frame)
        if frame and frame.Selection then snapshot.frames[key .. ".Selection"] = state(frame.Selection) end
    end
    local player = _G.PlayerFrame
    for _, key in ipairs({ "PlayerFrameContainer", "PlayerFrameContent" }) do
        snapshot.frames["PlayerFrame." .. key] = state(player and player[key])
    end
    local manager = _G.EditModeManagerFrame
    snapshot.frames.AccountSettings = state(manager and manager.AccountSettings)
    local account = manager and manager.AccountSettings
    local savedBars = account and account.oldActionBarSettings
    if savedBars and issecurevariable then
        snapshot.accountBarState = {}
        for _, key in ipairs({ "StanceBar", "PetActionBar", "PossessActionBar" }) do
            local bar = _G[key]
            local saved = bar and savedBars[bar]
            if saved then
                local ok, secure, owner = pcall(issecurevariable, saved, "isShown")
                if ok then snapshot.accountBarState[key] = { secure = plain(secure), owner = plain(owner), shown = plain(saved.isShown) } end
            end
        end
    end
    local foci = {}
    if GetMouseFoci then
        local ok, value = pcall(GetMouseFoci)
        if ok and type(value) == "table" then foci = value end
    elseif GetMouseFocus then
        local ok, value = pcall(GetMouseFocus)
        if ok and value then foci[1] = value end
    end
    for i = 1, math.min(#foci, 12) do
        local ancestry, frame = {}, foci[i]
        for _ = 1, 8 do
            if not frame then break end
            ancestry[#ancestry + 1] = state(frame)
            local ok, parent = false, nil
            if frame.GetParent then ok, parent = pcall(frame.GetParent, frame) end
            frame = ok and parent or nil
        end
        snapshot.foci[#snapshot.foci + 1] = ancestry
    end
    if includeGrids then captureGrids(snapshot) end
    snapshot.complete = true
    return snapshot
end
-- Metadata only: do not index native aura maps, sample health colors or call
-- native refresh/save methods. Keep the existing input/grid evidence separate.
function Debug.CaptureEditMode()
    local snapshot = { schema = 1, time = date and date("%Y-%m-%d %H:%M:%S"), frames = {},
        combat = InCombatLockdown and InCombatLockdown(), editBusy = FluxEditModeBusy and FluxEditModeBusy() }
    if GetBuildInfo then
        local version, build, _, interface = GetBuildInfo()
        snapshot.version, snapshot.build, snapshot.interface = plain(version), plain(build), plain(interface)
    end
    local manager = _G.EditModeManagerFrame
    snapshot.manager = security(manager, { "layoutInfo", "registeredSystemFrames", "editModeActive", "editModeSystemAnchorDirty",
        "layoutApplyInProgress", "OnEvent", "OnHide", "ExitEditMode", "SaveLayouts" })
    snapshot.account = security(manager and manager.AccountSettings,
        { "OnEditModeExit", "EditModeFrameReset", "ResetPartyFrames", "RefreshCooldownViewer", "oldActionBarSettings" })
    snapshot.nativeSpecEvent = call(manager, "IsEventRegistered", "PLAYER_SPECIALIZATION_CHANGED")
    local fields = { "unit", "displayedUnit", "optionTable", "flowSortFunc", "systemInfo", "isSelected", "isHighlighted",
        "isEditing", "OnEvent", "OnShow", "auraInstanceIDToItemFramesMap", "SetPoint", "SetPointBase" }
    for _, key in ipairs({ "CompactPartyFrame", "CompactPartyFrameMember1", "PartyFrame", "BuffIconCooldownViewer",
        "BuffBarCooldownViewer", "EssentialCooldownViewer", "UtilityCooldownViewer", "GameTooltipDefaultContainer" }) do
        local frame = _G[key]
        snapshot.frames[key] = { missing = frame == nil, security = security(frame, fields) }
    end
    snapshot.globals = security(_G, { "CompactUnitFrame_SetUpFrame", "CompactUnitFrame_UpdateHealthColor", "DefaultCompactUnitFrameSetup" })
    snapshot.viewerMixin = security(_G.CooldownViewerMixin, { "OnEvent", "OnUnitAura", "RegisterAuraInstanceIDItemFrame", "RefreshData" })
    snapshot.complete = true
    return snapshot
end

-- Observe item targeting without calling native bag refresh/click handlers.
-- A forbidden C item use does not identify its first tainted field.
local function readable(object)
    if type(object) ~= "table" or (issecretvalue and issecretvalue(object)) then return false end
    if canaccesstable then
        local ok, allowed = pcall(canaccesstable, object)
        if not ok or not allowed then return false end
    end
    return true
end
local bagButtonFields = { "bagID", "containerFrame", "GetBagID", "GetID", "OnClick", "OnModifiedClick",
    "OnAttributeChanged", "OnDragStart", "OnReceiveDrag", "UpdateTooltip", "SetBagID", "Initialize" }
local function bagButtonState(button)
    if not readable(button) then return { restricted = true } end
    return { name = name(button), bag = call(button, "GetBagID"), slot = call(button, "GetID"),
        bagAttribute = call(button, "GetAttribute", "bagid"), visible = call(button, "IsVisible"),
        security = security(button, bagButtonFields) }
end
function Debug.CaptureBags()
    local snapshot = { schema = 1, frames = {}, foci = {}, targeting = {},
        combat = InCombatLockdown and plain(InCombatLockdown()),
        time = date and date("%Y-%m-%d %H:%M:%S") }
    if GetBuildInfo then
        local version, build, _, interface = GetBuildInfo()
        snapshot.version, snapshot.build, snapshot.interface = plain(version), plain(build), plain(interface)
    end
    local queries = { spell = SpellIsTargeting, item = SpellCanTargetItem, itemID = SpellCanTargetItemID,
        enchanting = C_Spell and C_Spell.TargetSpellIsEnchanting, cursor = GetCursorInfo }
    for key, query in pairs(queries) do
        if type(query) == "function" then
            local ok, value = pcall(query)
            if ok then snapshot.targeting[key] = plain(value) end
        end
    end
    snapshot.taintLog = ReadTaintLogMode()
    snapshot.globals = security(_G, { "ContainerFrameItemButton_OnClick", "ContainerFrameItemButton_OnEnter",
        "MerchantFrame_ResetRefundItem", "BankUtil_IsAccountBankDepositRefundable", "SpellCanTargetItem", "SpellCanTargetItemID" })
    snapshot.containerAPI = security(C_Container, { "UseContainerItem", "GetContainerItemInfo" })
    snapshot.itemSelection = security(ItemButtonUtil, { "MarkItemSelectionFromBag", "ClearPendingItemSelectionSource" })
    snapshot.mixin = security(ContainerFrameItemButtonMixin, bagButtonFields)
    local bank = _G.BankFrame
    if readable(bank) then
        snapshot.bank = { shown = call(bank, "IsShown"), security = security(bank, { "GetActiveBankType", "BankPanel" }) }
        local panel = bank.BankPanel
        if readable(panel) then
            snapshot.bank.panel = { shown = call(panel, "IsShown"), security = security(panel, { "GetActiveBankType", "bankType" }) }
        end
    end
    local remaining = 256
    local function captureFrame(key)
        local frame = _G[key]
        if not readable(frame) then return end
        local record = { visible = call(frame, "IsVisible"), shown = call(frame, "IsShown"), buttons = {},
            security = security(frame, { "Items", "Update", "UpdateItems", "UpdateItemSlots", "UpdateItemLayout" }) }
        snapshot.frames[key] = record
        if not (record.visible == true or (record.visible == nil and record.shown == true)) then return end
        local items = frame.Items
        if not readable(items) then return end
        for i = 1, 256 do
            if remaining == 0 then record.truncated = true; break end
            local button = items[i]
            if button == nil then break end
            record.buttons[#record.buttons + 1] = bagButtonState(button)
            remaining = remaining - 1
        end
    end
    captureFrame("ContainerFrameCombinedBags")
    for i = 1, 13 do captureFrame("ContainerFrame" .. i) end
    local foci
    if GetMouseFoci then
        local ok, value = pcall(GetMouseFoci)
        if ok and readable(value) then foci = value end
    elseif GetMouseFocus then
        local ok, value = pcall(GetMouseFocus)
        if ok and readable(value) then foci = { value } end
    end
    for i = 1, math.min(foci and #foci or 0, 8) do
        snapshot.foci[i] = bagButtonState(foci[i])
    end
    snapshot.complete = true
    return snapshot
end

-- Opt-in tooltip provenance only. Never read tooltip line/color/unit data or
-- call tooltip methods: either operation can disturb the failure being traced.
local tooltipSecurityFields = {
    "ProcessInfo", "InternalProcessInfo", "ProcessLines", "ProcessLineData", "AddLineDataText",
    "ClearLines", "ClearHandlerInfo", "GetPrimaryTooltipInfo", "GetPrimaryTooltipData",
    "infoList", "processingInfo", "insertedFrames", "numMoneyFrames", "statusBarPool",
    "progressBarPool", "widgetContainer", "shoppingTooltips", "waitingForData",
    "updateTooltip", "updateTooltipTimer", "UpdateTooltip", "shouldRefreshData",
    "supportsDataRefresh", "suppressAutomaticCompareItem",
}
Debug.TooltipMessages = { enUS = {
    field = "Flux tooltip: %s%s = %s",
    summary = "Flux tooltip metadata: %d tainted fields; build %s. /reload to save the capture.",
    unavailable = "Flux tooltip security API is unavailable or unverified; metadata capture retained.",
    start = "Flux tooltip capture: hover the unit that fails within 3 seconds. Existing logging settings are retained.",
} }
local function TooltipMessage(key, ...)
    local catalog = Debug.TooltipMessages
    local locale = GetLocale and GetLocale() or "enUS"
    local text = catalog[locale] and catalog[locale][key] or catalog.enUS[key]
    return string.format(text, ...)
end
function Debug.CaptureTooltip()
    local snapshot = { schema = 1, source = "tooltip-visual-followup-20261113-r1",
        time = date and date("%Y-%m-%d %H:%M:%S"), frames = {},
        combat = InCombatLockdown and plain(InCombatLockdown()),
        securityAvailable = type(issecurevariable) == "function" }
    if GetBuildInfo then
        local version, build, _, interface = GetBuildInfo()
        snapshot.version, snapshot.build, snapshot.interface = plain(version), plain(build), plain(interface)
    end
    snapshot.taintLog = ReadTaintLogMode()
    -- Record the return convention on an addon-owned field; missing/changed
    -- diagnostic support is not interpreted as proof that native fields are clean.
    snapshot.calibration = security({ marker = true }, { "marker" })
    for _, key in ipairs({ "GameTooltip", "GameTooltipDefaultContainer", "SharedTooltipDefaultContainer",
        "GameTooltipStatusBar", "GameTooltipDataMixin", "TooltipDataHandlerMixin", "TooltipDataRules" }) do
        local object = _G[key]
        snapshot.frames[key] = { missing = object == nil, security = security(object, tooltipSecurityFields) }
    end
    snapshot.globals = security(_G, { "UnitPlayerControlled", "GameTooltip_UnitColor",
        "GameTooltip_AddColoredLine", "GameTooltip_AddColoredDoubleLine", "GameTooltip_SetDefaultAnchor",
        "GameTooltip_ClearMoney", "SharedTooltip_ClearInsertedFrames", "TooltipDataProcessor" })
    snapshot.complete = true
    return snapshot
end

local function PrintTooltipSecurity(snapshot)
    if not snapshot.securityAvailable or not snapshot.calibration.marker
        or snapshot.calibration.marker.secure ~= false then
        print(TooltipMessage("unavailable"))
        return
    end
    local count, shown = 0, 0
    local function report(prefix, fields)
        for key, entry in pairs(fields) do
            if type(entry) == "table" and entry.secure == false then
                count = count + 1
                if shown < 12 then
                    shown = shown + 1
                    print(TooltipMessage("field", prefix, key, entry.owner or "unknown writer"))
                end
            end
        end
    end
    report("_G.", snapshot.globals)
    for key, frame in pairs(snapshot.frames) do report(key .. ".", frame.security) end
    print(TooltipMessage("summary", count, snapshot.build or "unknown"))
end

local cooldownGlobals = { "ActionBarButtonEventsFrame", "ActionBarActionEventsFrame", "ActionButton_UpdateCooldown", "ActionButton_ApplyCooldown",
    "GameTooltip", "C_ActionBar", "C_Spell", "GamepadActionBarStandardButtonMixin", "GamepadActionBarButtonFlyoutMixin" }
local cooldownButtonFields = { "OnEvent", "action", "spellID", "enableLOCCooldown", "cooldown",
    "chargeCooldown", "lossOfControlCooldown", "SetTooltip", "OnActionBarSlotChanged", "Update", "UpdateAction",
    "actionButtonCastType", "hideCooldownFrame", "SpellCastAnimFrame", "ClearReticle" }
local gamepadCooldownMethods = { "OnEvent", "UpdateCooldown", "UpdateFlyoutActionInfo", "GetSingleSpellID" }
local gamepadCooldownFields = { "UpdateCooldown", "UpdateFlyoutActionInfo", "GetSingleSpellID", "isFlyoutAction", "flyoutID" }
local cooldownRegions = { "cooldown", "chargeCooldown", "lossOfControlCooldown" }

local function readableTable(value)
    return type(value) == "table" and not (issecretvalue and issecretvalue(value))
        and (not canaccesstable or canaccesstable(value))
end

local function CaptureActionEventCollector()
    local collector = _G.ActionBarActionEventsFrame
    if not readableTable(collector) then return end

    local result = {
        fields = security(collector, { "frames", "OnEvent", "IsSpellcastEvent", "RegisterFrame", "UnregisterFrame" }),
        lossOfControlAdded = call(collector, "IsEventRegistered", "LOSS_OF_CONTROL_ADDED"),
        lossOfControlUpdate = call(collector, "IsEventRegistered", "LOSS_OF_CONTROL_UPDATE"),
        buttons = {},
    }
    local frames = collector.frames
    if readableTable(frames) then
        -- This collector is keyed by frame. Persist names and provenance only.
        for key, button in pairs(frames) do
            if readableTable(key) and readableTable(button) then
                local row = { name = name(button), entry = security(frames, { key })[key],
                    fields = security(button, { "OnEvent", "action", "spellID", "MatchesActiveButtonSpellID" }) }
                result.buttons[#result.buttons + 1] = row
            end
        end
        result.complete = true
    end
    return result
end

function Debug.CaptureCooldown()
    local snapshot = { schema = 2, source = "action-cooldown-20261124",
        time = date and date("%Y-%m-%d %H:%M:%S"), buttons = {},
        combat = InCombatLockdown and plain(InCombatLockdown()), taintLog = ReadTaintLogMode() }
    if GetBuildInfo then
        local version, build, _, interface = GetBuildInfo()
        snapshot.version, snapshot.build, snapshot.interface = plain(version), plain(build), plain(interface)
    end
    local bars = ns.Flux.Bars
    snapshot.replacementsReady = bars and plain(bars.secureReady)
    snapshot.calibration = security({ marker = true }, { "marker" }).marker
    snapshot.globals = security(_G, cooldownGlobals)
    snapshot.tooltip = security(_G.GameTooltip, { "GetOwner", "SetAction" })
    snapshot.actionAPI = security(_G.C_ActionBar, { "GetActionCooldown", "GetActionCharges", "GetActionLossOfControlCooldownInfo" })
    snapshot.spellAPI = security(_G.C_Spell, { "GetSpellCooldown", "GetSpellCharges", "GetSpellLossOfControlCooldownInfo" })
    snapshot.gamepadMixins = {
        standard = security(_G.GamepadActionBarStandardButtonMixin, { "OnEvent" }),
        flyout = security(_G.GamepadActionBarButtonFlyoutMixin, gamepadCooldownMethods),
    }
    snapshot.actionCollector = CaptureActionEventCollector()

    local collector = _G.ActionBarButtonEventsFrame
    if not readableTable(collector) then return snapshot end
    snapshot.collector = security(collector, { "frames", "OnEvent", "RegisterFrame" })
    snapshot.eventRegistered = call(collector, "IsEventRegistered", "ACTIONBAR_UPDATE_COOLDOWN")
    snapshot.slotEventRegistered = call(collector, "IsEventRegistered", "ACTIONBAR_SLOT_CHANGED")
    local frames = collector.frames
    if not readableTable(frames) then return snapshot end

    -- This collector uses an array. Keep its sparse indices for dispatch
    -- provenance and record field ownership without reading any cooldown data.
    for index, button in pairs(frames) do
        if type(plain(index)) == "number" and readableTable(button) then
            local row = { name = name(button), entry = security(frames, { index })[index],
                fields = security(button, cooldownButtonFields) }
            -- Native gamepad buttons also register spell cooldown events on themselves.
            if row.name:match("^Gamepad") then
                row.gamepad = security(button, gamepadCooldownFields)
                row.spellCooldownEventRegistered = call(button, "IsEventRegistered", "SPELL_UPDATE_COOLDOWN")
            end
            for _, key in ipairs(cooldownRegions) do
                local cooldown = rawget(button, key)
                if readableTable(cooldown) then
                    row[key] = { name = name(cooldown), fields = security(cooldown, { "SetCooldown", "Clear" }) }
                end
            end
            local castAnimation = rawget(button, "SpellCastAnimFrame")
            if readableTable(castAnimation) then
                row.castAnimation = security(castAnimation, { "OnHide", "GetCooldownFrameAlpha" })
            end
            snapshot.buttons[index] = row
        end
    end
    snapshot.complete = true
    return snapshot
end

Debug.CooldownMessages = { enUS = {
    saved = "Flux cooldown metadata captured for build %s. /reload to save the capture.",
    partial = "Flux cooldown metadata is incomplete on this client. /reload to save the available fields.",
} }
local function SaveCooldownCapture()
    local snapshot = Debug.CaptureCooldown()
    FluxPerfCaptureDB = FluxPerfCaptureDB or {}
    local prior = FluxPerfCaptureDB.actionCooldownDebug
    FluxPerfCaptureDB.actionCooldownDebug = { latest = snapshot, previous = type(prior) == "table" and prior.latest or nil }
    local catalog = Debug.CooldownMessages
    local locale = GetLocale and GetLocale() or "enUS"
    local key = snapshot.complete and snapshot.calibration and snapshot.calibration.secure == false and "saved" or "partial"
    print(string.format(catalog[locale] and catalog[locale][key] or catalog.enUS[key], snapshot.build or "unknown"))
end

local blockedBarNames = { "MainActionBar", "MultiBarBottomLeft", "MultiBarBottomRight", "MultiBarLeft", "MultiBarRight",
    "MultiBar5", "MultiBar6", "MultiBar7", "PetActionBar", "PetActionBarFrame", "StanceBar", "PossessActionBar",
    "OverrideActionBar", "MultiCastActionBarFrame" }
local blockedBarFields = { "Update", "Show", "Hide", "SetShown", "ShowBase", "HideBase", "SetShownBase", "SetPointBase",
    "ClearAllPointsBase", "UpdateVisibility", "IsShown", "IsInDefaultPosition", "SetAttribute", "isShownExternal",
    "editModeForceShow", "visibility", "systemInfo", "UpdateShownButtons", "actionButtons", "shownButtonContainers",
    "numButtonsShowable", "noSpacers", "skipAutomaticPositioning", "GamepadModeVisibilityHandler" }
local blockedButtonFields = { "OnEvent", "UpdateAction", "CalculateAction", "OnActionBarSlotChanged",
    "UpdatePressAndHoldAction", "GetShowGrid", "HasAction", "index", "bar", "container", "SetShown", "SetAttribute",
    "SetPointBase", "ClearAllPointsBase", "SetShownBase", "ShowBase", "HideBase" }
local blockedMethods = { SetPointBase = true, ClearAllPointsBase = true, SetShown = true, SetShownBase = true,
    SetAttribute = true, HideBase = true, ShowBase = true }

local function CaptureBarSecurity()
    local snapshot = { time = date and date("%Y-%m-%d %H:%M:%S"), taintLog = ReadTaintLogMode(), bars = {}, buttons = {} }
    if GetBuildInfo then
        local _, build = GetBuildInfo()
        snapshot.build = plain(build)
    end
    snapshot.globals = security(_G, { "ActionBarButtonEventsFrame", "ActionBarController_UpdateAll", "ActionBarController_ResetToDefault",
        "ValidateActionBarTransition", "MultiActionBar_Update", "PetHasActionBar", "GetPetActionInfo", "EditModeManagerFrame", "InputUtil" })
    snapshot.input = security(_G.InputUtil, { "IsMKBUIEnabled", "IsGamepadUIEnabled" })
    local manager = _G.EditModeManagerFrame
    if readableTable(manager) then
        snapshot.editMode = security(manager, { "GetActiveLayoutInfo", "GetDefaultAnchor", "SetToLayoutAnchor", "UpdateActionBarLayout",
            "UpdateBottomActionBarPositions", "layoutApplyInProgress", "layoutInfo", "overrideLayoutInfo" })
    end
    snapshot.microMenu = security(_G.MicroMenuContainer, { "Layout", "OnEvent", "UpdateMicroButtons", "ApplySystemAnchor",
        "SetPointBase", "ClearAllPointsBase", "systemInfo" })
    for _, key in ipairs(blockedBarNames) do
        local bar = _G[key]
        if readableTable(bar) then
            snapshot.bars[key] = { fields = security(bar, blockedBarFields) }
            if readableTable(bar.systemInfo) then
                snapshot.bars[key].systemInfo = security(bar.systemInfo, { "isInDefaultPosition", "anchorInfo" })
                local anchor = bar.systemInfo.anchorInfo
                if readableTable(anchor) then
                    snapshot.bars[key].anchorInfo = security(anchor, { "point", "relativeTo", "relativePoint", "offsetX", "offsetY" })
                end
            end
        end
    end
    local collector = _G.ActionBarButtonEventsFrame
    if not readableTable(collector) then return snapshot end
    snapshot.collector = security(collector, { "frames", "OnEvent", "RegisterFrame" })
    local frames = collector.frames
    if not readableTable(frames) then return snapshot end
    for index, button in pairs(frames) do
        if type(plain(index)) == "number" and readableTable(button) then
            snapshot.buttons[index] = { name = name(button), entry = security(frames, { index })[index],
                fields = security(button, blockedButtonFields) }
        end
    end
    return snapshot
end

local barCaptureFrame, barCaptureTimer

local function IsBlockedBarFrame(frame)
    if frame:match("^ActionButton%d+$") or frame:match("^PetActionButton%d+$") then return true end
    -- Forever names its regular and Edit Mode gamepad buttons by page and anchor.
    if frame:match("^Gamepad[%w_]*ActionButton%d+$") then return true end
    for _, key in ipairs(blockedBarNames) do
        if frame == key or frame:find(key .. "Button", 1, true) == 1 then return true end
    end
    return false
end

local function StopBarCapture()
    barCaptureFrame:UnregisterEvent("ADDON_ACTION_BLOCKED")
    barCaptureFrame:SetScript("OnEvent", nil)
    if barCaptureTimer then barCaptureTimer:Cancel(); barCaptureTimer = nil end
end

local function StartBarCapture()
    if barCaptureTimer then
        StopBarCapture()
        print("Flux action-bar capture cancelled.")
        return
    end
    if not (issecurevariable and C_Timer and C_Timer.NewTimer and C_Timer.After) then
        print("Flux action-bar capture is unavailable on this client.")
        return
    end
    barCaptureFrame = barCaptureFrame or CreateFrame("Frame")
    local before = CaptureBarSecurity()
    before.actionCollector = CaptureActionEventCollector()
    barCaptureFrame:SetScript("OnEvent", function(_, _, addon, operation)
        if type(operation) ~= "string" or (issecretvalue and issecretvalue(operation))
            or (canaccessvalue and not canaccessvalue(operation)) then return end
        local frame, method = operation:match("^([%w_]+):([%w_]+)%(%s*%)$")
        if not blockedMethods[method] or not IsBlockedBarFrame(frame) then return end
        StopBarCapture()
        local receipt = { addon = plain(addon), operation = operation, before = before }
        FluxPerfCaptureDB = FluxPerfCaptureDB or {}
        local prior = FluxPerfCaptureDB.actionBarBlockedDebug
        FluxPerfCaptureDB.actionBarBlockedDebug = { latest = receipt, previous = type(prior) == "table" and prior.latest or nil }
        C_Timer.After(0, function()
            receipt.after = CaptureBarSecurity()
            receipt.cooldown = Debug.CaptureCooldown()
            local target = _G[frame]
            if readableTable(target) then
                receipt.target = { name = frame, fields = security(target, blockedButtonFields) }
            end
            print("Flux action-bar block captured. /reload out of combat to save it.")
        end)
    end)
    barCaptureFrame:RegisterEvent("ADDON_ACTION_BLOCKED")
    barCaptureTimer = C_Timer.NewTimer(900, function()
        barCaptureTimer = nil
        StopBarCapture()
        print("Flux action-bar capture expired.")
    end)
    print("Flux action-bar capture armed for 15 minutes. Run /fluxinput bars again to cancel.")
end

local pending = false
SLASH_FLUXINPUT1 = "/fluxinput"
SlashCmdList.FLUXINPUT = function(message)
    if type(message) == "string" and message:lower():match("^%s*bars%s*$") then
        StartBarCapture()
        return
    end
    if pending then return end
    if type(message) == "string" and message:lower():match("^%s*cooldown%s*$") then
        SaveCooldownCapture()
        return
    end
    if type(message) == "string" and message:lower():match("^%s*tooltip%s*$") then
        FluxPerfCaptureDB = FluxPerfCaptureDB or {}
        local prior = FluxPerfCaptureDB.tooltipDebug
        local previous = type(prior) == "table" and prior.latest or nil
        local before = Debug.CaptureTooltip()
        FluxPerfCaptureDB.tooltipDebug = { latest = before, previous = previous }
        print(TooltipMessage("start"))
        if C_Timer and C_Timer.After then
            pending = true
            C_Timer.After(3, function()
                pending = false
                local snapshot = Debug.CaptureTooltip()
                snapshot.before = before
                FluxPerfCaptureDB.tooltipDebug = { latest = snapshot, previous = previous }
                PrintTooltipSecurity(snapshot)
            end)
        else
            PrintTooltipSecurity(before)
        end
        return
    end
    if type(message) == "string" and message:lower():match("^%s*bags%s*$") then
        FluxPerfCaptureDB = FluxPerfCaptureDB or {}
        local prior = FluxPerfCaptureDB.bagInputDebug
        local previous = type(prior) == "table" and prior.latest or nil
        local before = Debug.CaptureBags()
        FluxPerfCaptureDB.bagInputDebug = { latest = before, previous = previous }
        print("Flux bag capture: use the item, then hover its target within 10 seconds. /reload afterward to save.")
        if C_Timer and C_Timer.After then
            pending = true
            C_Timer.After(10, function()
                pending = false
                local snapshot = Debug.CaptureBags()
                snapshot.before = before
                FluxPerfCaptureDB.bagInputDebug = { latest = snapshot, previous = previous }
                print("Flux bag targeting captured. /reload to save.")
            end)
        end
        return
    end
    if type(message) == "string" and message:lower():match("^%s*edit%s*$") then
        local snapshot = Debug.CaptureEditMode()
        FluxPerfCaptureDB = FluxPerfCaptureDB or {}
        local prior = FluxPerfCaptureDB.editModeDebug
        FluxPerfCaptureDB.editModeDebug = { latest = snapshot, previous = type(prior) == "table" and prior.latest or nil }
        print("Flux Edit Mode metadata captured; native spec event: " .. tostring(snapshot.nativeSpecEvent) .. ". /reload to save.")
        return
    end
    local grids=type(message)=="string" and message:lower():match("^%s*grid%s*$")~=nil
    local notice = grids and "Flux grid capture: reproduce the spellbook error now; /reload afterward to save."
        or "Flux input v2: hover the player frame for 3 seconds, then /reload to save the snapshot."
    if UIErrorsFrame and UIErrorsFrame.AddMessage then UIErrorsFrame:AddMessage(notice, 1, 1, 1) end
    local before=Debug.Capture(grids)
    if C_Timer and C_Timer.After then
        pending = true
        C_Timer.After(3, function()
            pending = false
            local snapshot = Debug.Capture(grids)
            if grids then snapshot.gridsBefore=before.nativeGrids end
            if UIErrorsFrame and UIErrorsFrame.AddMessage then
                UIErrorsFrame:AddMessage("Flux input captured " .. (snapshot.time or "now") .. ". /reload to save.", 1, 1, 1)
            end
        end)
    end
end
