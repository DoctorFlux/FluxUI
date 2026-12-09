-- FluxBlizzardMeter.lua
-- Integration module for Blizzard's native Damage Meter.
-- Embeds the damage meter into FluxUI's window frame system.
-- Active when Blizzard_DamageMeter exists on this client and Details is not loaded.

local addonName, addonTable = ...

-- Create the public API
FluxBlizzardMeter = {}

-- State tracking
local embeddedParentFrame = nil
local isEmbedded = false
local explicitlyHidden = false
local damageMeterFrame = nil
local primarySessionWindow = nil
local secondarySessionWindow = nil
local pendingEmbed = nil
local pendingUserLayoutApply = false -- One explicit choice waiting for native UI readiness.
local visibilityHooked = false
local visibilityShowHooked = false
local ownsNativeVisibility = nil -- nil until initial claim; false after explicit Cleanup.
local InstallNativeVisibility
local pendingStartup = false
local pendingNativeEnable = false
local pendingCleanup = false
local pendingRootShow = false
local startupTimer = nil
local startupGeneration = 0
local StartStartupEmbed
local embeddedNativePaneCount = nil
local embeddedThreatSelected = false
local threatEmbeddedParent = nil
local FLUX_THREAT_PLUGIN = "DETAILS_PLUGIN_FLUX_THREAT"
local selectedNativeWindows = {}
local missingNativeTypes = {}
local missingNativeWindows = 0
local lastConfigurationNotice = ""

local combatRestriction = Enum and Enum.AddOnRestrictionType and Enum.AddOnRestrictionType.Combat
local inactiveRestriction = Enum and Enum.AddOnRestrictionState and Enum.AddOnRestrictionState.Inactive
local getRestrictionState = C_RestrictedActions and C_RestrictedActions.GetAddOnRestrictionState

local function IsNativeMeterRestricted()
    if InCombatLockdown() or (UnitAffectingCombat and UnitAffectingCombat("player")) then return true end
    if getRestrictionState and combatRestriction ~= nil and inactiveRestriction ~= nil then
        return getRestrictionState(combatRestriction) ~= inactiveRestriction
    end
    return false
end

local function VisibilityHost()
    local window = FluxWindowFrame
    if not window or not window.GetActiveTab then return nil end
    if window.IsTabEnabled and not window:IsTabEnabled("Meter") then return nil end
    return embeddedParentFrame or (window.frame and window.frame.Content)
end

local function IsEmbeddedHostVisible()
    local host = VisibilityHost()
    local activeTab = FluxWindowFrame and FluxWindowFrame.GetActiveTab
        and FluxWindowFrame:GetActiveTab()
    return not explicitlyHidden and not pendingCleanup and host and host:IsVisible()
        and (not activeTab or activeTab == "Meter") and FluxBlizzardMeter:IsAvailable()
end

local function SyncThreatVisibility()
    local shown = isEmbedded and IsEmbeddedHostVisible() and true or false
    if FluxThreatMeter then
        if shown and embeddedThreatSelected then FluxThreatMeter:Show()
        else FluxThreatMeter:Hide() end
    end
end

local function HideUnusedNativeWindows(dmFrame)
    if not isEmbedded or not dmFrame or not dmFrame.ForEachSessionWindow then return end
    dmFrame:ForEachSessionWindow(function(window)
        if not selectedNativeWindows[window] and window:IsShown() then window:Hide() end
    end)
end

local function ShowEmbeddedRoot(dmFrame)
    local show = embeddedNativePaneCount ~= 0 and IsEmbeddedHostVisible()
    -- Edit Mode owns visibility. Writing it here taints later native combat timers.
    if show and dmFrame.ShouldBeShown then show = dmFrame:ShouldBeShown() end
    pendingRootShow = false
    if show then
        if not dmFrame:IsShown() then
            -- Showing the root runs each visible pane's native OnShow/Refresh.
            if IsNativeMeterRestricted() then pendingRootShow = true
            else dmFrame:Show() end
        end
    else
        dmFrame:Hide()
    end
    SyncThreatVisibility()
end

local function CancelStartupEmbed()
    startupGeneration = startupGeneration + 1
    if startupTimer and startupTimer.Cancel then startupTimer:Cancel() end
    startupTimer = nil
    pendingStartup = false
end

-- The outer Flux window is the same geometry reference used by FluxDetails.
-- Convert its body rectangles into the native root's .8-scale coordinates.
local METER_SCALE = 0.8
local METER_PADDING_LEFT = 0
local METER_PADDING_RIGHT = 0
local METER_PADDING_TOP = 0
local METER_PADDING_BOTTOM = 0
local EMBED_ROW_GAP = 14
local EMBED_TOP_PAD = 20
local PANE_HEADER_HEIGHT = 14
local BLIZZARD_MAX_PANES = 3

-- Forever gamepad: do not SetParent the meter onto the Flux window. That taints
-- its dropdown click into SetPreferredGamepadInteractTarget. Anchor it to the
-- Flux window instead so the panes stay inside and follow the window.
local function ForeverGamepadEmbed()
    local Flux = addonTable and addonTable.Flux or _G.Flux
    local cap = Flux and (Flux.Cap or Flux.Capabilities)
    return cap and cap.IsForeverGamepadUI and cap.IsForeverGamepadUI() == true
end

local function PlainNumber(value)
    return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
end

local function PlainScale(frame)
    if not frame or not frame.GetEffectiveScale then
        return nil
    end
    local ok, scale = pcall(frame.GetEffectiveScale, frame)
    if not ok or not PlainNumber(scale) or scale <= 0 then
        return nil
    end
    return scale
end

local function EmbedReferenceSize(host)
    local reference = host
    local outer = FluxWindowFrame and FluxWindowFrame.frame
    if outer and outer.Content == host and outer.GetWidth and outer.GetHeight then reference = outer end
    local width = reference and reference.GetWidth and reference:GetWidth()
    local height = reference and reference.GetHeight and reference:GetHeight()
    if not PlainNumber(width) or width < 80 then width = (FluxWindowFrame and FluxWindowFrame.WINDOW_WIDTH) or 400 end
    if not PlainNumber(height) or height < 80 then height = (FluxWindowFrame and FluxWindowFrame.WINDOW_HEIGHT) or 270 end
    return reference, width, height
end

-- Layout-driven embed state
local currentLayoutConfig = nil
local embedPaneLayouts = {} -- [windowIndex] = { left, right, top, bot }
local geometryHooks = {}
local geometryApplying = false
local geometryPending = false
local geometryWakePending = false
local geometryTimer = nil
local geometryGeneration = 0
local RepairEmbeddedGeometry
local nativeLayoutPending = false
local LayoutMeterGrid
local nativeLayoutHooked = false

local function CancelGeometryRepair()
    geometryGeneration = geometryGeneration + 1
    if geometryTimer and geometryTimer.Cancel then geometryTimer:Cancel() end
    geometryTimer, geometryWakePending, geometryPending = nil, false, false
end

local function RequestGeometryRepair()
    if geometryApplying or pendingCleanup or not isEmbedded or not embeddedParentFrame or not FluxBlizzardMeter:IsAvailable() then return end
    geometryPending = true
    if IsNativeMeterRestricted() or geometryWakePending then return end
    geometryWakePending = true
    local generation = geometryGeneration
    local function Run()
        if generation ~= geometryGeneration then return end
        geometryTimer, geometryWakePending = nil, false
        if IsNativeMeterRestricted() then return end
        geometryPending = false
        RepairEmbeddedGeometry()
    end
    if C_Timer.NewTimer then geometryTimer = C_Timer.NewTimer(0, Run)
    else C_Timer.After(0, Run) end
end

local function WatchGeometry(frame, root)
    if not frame or geometryHooks[frame] then return end
    geometryHooks[frame] = true
    local methods = root and { "SetPoint", "SetPointBase", "SetParent", "SetSize", "SetScale", "SetScaleBase" }
        or { "SetPoint", "SetScale", "SetSize" }
    for _, method in ipairs(methods) do
        if type(frame[method]) == "function" then hooksecurefunc(frame, method, RequestGeometryRepair) end
    end
end

local function HasBlizzardDamageMeterClient()
    if FluxMeterLayout and FluxMeterLayout.HasBlizzardDamageMeterClient then
        return FluxMeterLayout.HasBlizzardDamageMeterClient()
    end
    if not (C_DamageMeter and type(C_DamageMeter.IsDamageMeterAvailable) == "function") then
        return false
    end
    local dm = _G.DamageMeter
    return type(dm) == "table" and dm.GetPrimarySessionWindow ~= nil
end

local function IsDetailsAddonLoaded()
    if FluxMeterLayout and FluxMeterLayout.IsDetailsAddonLoaded then
        return FluxMeterLayout.IsDetailsAddonLoaded()
    end
    local loaded = false
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        local ok, v = pcall(C_AddOns.IsAddOnLoaded, "Details")
        loaded = ok and v and true or false
    elseif IsAddOnLoaded then
        local ok, v = pcall(IsAddOnLoaded, "Details")
        loaded = ok and v and true or false
    end
    return loaded and type(_G.Details) == "table"
end

-- ---------------------------------------------------------------------------
-- DETECTION & AVAILABILITY
-- ---------------------------------------------------------------------------

--- True when this client ships Blizzard_DamageMeter (live standard / Forever camelot).
function FluxBlizzardMeter:IsSupportedClient()
    return HasBlizzardDamageMeterClient()
end

--- Whether Battlezone should offer/embed the native meter.
-- Details takes the Meter tab when loaded (never both). Does not require
-- C_DamageMeter.IsDamageMeterAvailable(): that is a content/CVar gate.
function FluxBlizzardMeter:IsAvailable()
    if IsDetailsAddonLoaded() then
        return false
    end
    return self:IsSupportedClient()
end

local function EnsureNativeEnabled()
    if not FluxBlizzardMeter:IsAvailable() then return end
    local api = C_CVar
    if not api or not api.GetCVar or not api.SetCVar then return end
    local value = api.GetCVar("damageMeterEnabled")
    if value == nil or value == "1" or value == 1 then return end
    if api.GetCVarInfo then
        local _, _, _, _, locked, secure, readOnly = api.GetCVarInfo("damageMeterEnabled")
        if locked or secure or readOnly then return end
    end
    if IsNativeMeterRestricted() then pendingNativeEnable = true; return end
    pendingNativeEnable = false
    -- Match Blizzard's public settings checkbox. Its native CVAR_UPDATE refreshes
    -- cached visibility; never call that pipeline ourselves.
    api.SetCVar("damageMeterEnabled", "1")
end

function FluxBlizzardMeter:EnsureEnabled()
    if InstallNativeVisibility then InstallNativeVisibility() end
    EnsureNativeEnabled()
end

--- Current-zone content gate from Blizzard (diagnostic / empty-data hint).
-- @return boolean, string|nil
function FluxBlizzardMeter:IsContentAvailable()
    if not C_DamageMeter or not C_DamageMeter.IsDamageMeterAvailable then
        return false, "no C_DamageMeter"
    end
    local isAvailable, failureReason = C_DamageMeter.IsDamageMeterAvailable()
    return isAvailable == true, failureReason
end

--- Check if currently embedded
-- @return boolean - true if embedded, false otherwise
function FluxBlizzardMeter:IsEmbedded()
    -- Check if we have a parent frame set (more reliable than isEmbedded flag)
    return embeddedParentFrame ~= nil
end

--- Reset Blizzard native combat sessions (C_DamageMeter). Use with Details reset
--- so server-side meter data matches cleared Details segments.
--- @return boolean true if API ran without error
function FluxBlizzardMeter:ResetAllSessionsIfOutOfCombat()
    if InCombatLockdown() then
        return false
    end
    if UnitAffectingCombat and UnitAffectingCombat("player") then
        return false
    end
    if not self:IsSupportedClient() then
        return false
    end
    if not (C_DamageMeter and type(C_DamageMeter.ResetAllCombatSessions) == "function") then
        return false
    end
    -- Do not gate on IsDamageMeterAvailable: it can be false in some zones/UI states
    -- while reset is still valid; Blizzard's own menu calls ResetAllCombatSessions unconditionally.
    local ok = pcall(C_DamageMeter.ResetAllCombatSessions)
    if not ok then
        return false
    end
    -- Reset fires DAMAGE_METER_RESET; Blizzard session windows refresh themselves.
    -- Do not call Refresh from Flux (taints Init/UpdateName).
    return true
end

-- ---------------------------------------------------------------------------
-- ADDON LOADING & FRAME ACCESS
-- ---------------------------------------------------------------------------

-- Blizzard owns entry initialization, rendering and duration formatting. Replacing
-- those methods taints secure ScrollBox initialization before it reads meter data.
--- Use the Blizzard Damage Meter only when Blizzard already loaded it.
-- @return boolean - true if loaded successfully, false otherwise
local function LoadDamageMeterAddon()
    if not HasBlizzardDamageMeterClient() then
        return false
    end
    if _G["DamageMeter"] then
        return true
    end
    -- Never LoadAddOn Blizzard_DamageMeter from Flux. DamageMeter inherits
    -- EditModeDamageMeterSystemTemplate; OnSystemLoad RegisterSystemFrame then
    -- taints InitSystemAnchors → MainActionBar:SetPointBase on spec/level.
    return false
end

--- Get the main DamageMeter frame
-- @return Frame|nil - the DamageMeter frame or nil if not available
local function GetDamageMeterFrame()
    if not damageMeterFrame then
        damageMeterFrame = _G["DamageMeter"]
    end
    return damageMeterFrame
end

InstallNativeVisibility = function()
    local dmFrame = GetDamageMeterFrame()
    if not dmFrame or not FluxBlizzardMeter:IsSupportedClient() then return end
    if ownsNativeVisibility == nil and VisibilityHost() then ownsNativeVisibility = true end
    local function EnforceVisibility()
        if ownsNativeVisibility ~= true or not VisibilityHost() then return end
        if not isEmbedded or embeddedNativePaneCount == 0 or not IsEmbeddedHostVisible() then dmFrame:Hide() end
        HideUnusedNativeWindows(dmFrame)
        SyncThreatVisibility()
    end
    if not visibilityHooked and dmFrame.UpdateShownState then
        visibilityHooked = true
        hooksecurefunc(dmFrame, "UpdateShownState", EnforceVisibility)
    end
    if not visibilityShowHooked then
        visibilityShowHooked = true
        dmFrame:HookScript("OnShow", function()
            EnforceVisibility()
            if ownsNativeVisibility == true and dmFrame:IsShown() then RequestGeometryRepair() end
        end)
    end
    EnforceVisibility()
end

--- Check if the damage meter is fully ready for embedding
-- @return boolean - true if ready, false otherwise
local function IsMeterReady()
    -- Must be available
    if not FluxBlizzardMeter:IsAvailable() then
        return false
    end
    
    -- Must be loaded (this also loads dependencies)
    if not LoadDamageMeterAddon() then
        return false
    end
    
    -- Get the frame
    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then
        return false
    end
    
    -- Frame must have mixin methods (confirms initialization)
    if not dmFrame.GetPrimarySessionWindow then
        return false
    end
    
    -- Verify windowDataList has been initialized (confirms InitializeWindowDataList() has run)
    if not dmFrame.GetWindowDataList then
        return false
    end
    
    local windowDataList = dmFrame:GetWindowDataList()
    if not windowDataList then
        return false
    end
    
    -- Must be able to get primary window (confirms windowDataList initialized and primary window exists)
    local primary = dmFrame:GetPrimarySessionWindow()
    if not primary then
        return false
    end
    
    return true
end

-- Export as public method
FluxBlizzardMeter.IsMeterReady = IsMeterReady

local function CollectSessionWindows(dmFrame)
    local windows = {}
    local maxCount = dmFrame.GetMaxSessionWindowCount and dmFrame:GetMaxSessionWindowCount() or BLIZZARD_MAX_PANES
    for i = 1, maxCount do
        local win = dmFrame.GetSessionWindow and dmFrame:GetSessionWindow(i)
        if not win and i == 1 and dmFrame.GetPrimarySessionWindow then win = dmFrame:GetPrimarySessionWindow() end
        if win then windows[#windows + 1] = win end
    end
    return windows
end

-- ---------------------------------------------------------------------------
-- CONFIGURATION & STYLING
-- ---------------------------------------------------------------------------

-- PTR adds a minimize control on session windows; hide it while embedded in Flux (layout is fixed).
local function SlotToDamageMeterType(slot)
    local T = Enum and Enum.DamageMeterType
    local fallback = T and T.DamageDone or 0
    if type(slot) ~= "table" then
        return fallback
    end
    if slot.kind == "plugin" then return nil end
    if slot.kind == "blizzard" and slot.damageMeterType ~= nil then
        return tonumber(slot.damageMeterType) or fallback
    end
    -- Best-effort map from Details attr slots if a mixed layout sneaks through.
    if slot.kind == "attr" then
        local attr = tonumber(slot.attribute) or 1
        local sub = tonumber(slot.subAttribute) or 1
        if not T then return fallback end
        if attr == 1 then
            if sub == 2 then return T.Dps end
            return T.DamageDone
        end
        if attr == 2 then
            if sub == 2 then return T.Hps end
            return T.HealingDone
        end
        if attr == 4 then
            if sub == 3 then return T.Interrupts end
            if sub == 4 then return T.Dispels end
        end
    end
    return fallback
end

local function NormalizeColFracs(fracs, n)
    n = math.max(1, n or 1)
    if type(fracs) ~= "table" or #fracs ~= n then
        local each, out = 1 / n, {}
        for i = 1, n do out[i] = each end
        return out
    end
    local out, sum = {}, 0
    for i = 1, n do
        local v = tonumber(fracs[i]) or 0
        if v < 0.10 then v = 0.10 end
        out[i] = v
        sum = sum + v
    end
    if sum <= 0 then
        local each = 1 / n
        for i = 1, n do out[i] = each end
        return out
    end
    for i = 1, n do out[i] = out[i] / sum end
    return out
end

local function DefaultLayoutConfig()
    local T = Enum and Enum.DamageMeterType
    local dmg = T and T.DamageDone or 0
    local heal = T and T.HealingDone or 2
    return {
        topSlots = { { kind = "blizzard", damageMeterType = dmg } },
        bottomSlots = { { kind = "blizzard", damageMeterType = heal } },
        topColFracs = { 1 },
        bottomColFracs = { 1 },
        topRowFrac = 0.60,
    }
end

local function ResolveLayoutConfig(layoutConfig)
    if type(layoutConfig) == "table" and layoutConfig.topSlots then
        return layoutConfig
    end
    if FluxWindowFrame and FluxWindowFrame.GetMeterLayoutConfig then
        local cfg = FluxWindowFrame:GetMeterLayoutConfig()
        if type(cfg) == "table" and cfg.topSlots then
            return cfg
        end
    end
    if FluxMeterLayout and FluxMeterLayout.GetWorkingLayout then
        local cfg = FluxMeterLayout.GetWorkingLayout()
        if type(cfg) == "table" and cfg.topSlots then
            return cfg
        end
    end
    return DefaultLayoutConfig()
end

local function PlainSettingsTable(value)
    return type(value) == "table" and not (issecretvalue and issecretvalue(value))
        and (not canaccesstable or canaccesstable(value)) and getmetatable(value) == nil
end

local function GetNativeWindowSettings()
    local settings = DamageMeterPerCharacterSettings
    if not PlainSettingsTable(settings) then return end
    local rows = settings.windowDataList
    if not PlainSettingsTable(rows) then return end
    for index = 1, BLIZZARD_MAX_PANES do
        local row = rows[index]
        if issecretvalue and issecretvalue(row) then return end
        if row ~= nil and (not PlainSettingsTable(row) or not PlainNumber(row.damageMeterType)
            or (issecretvalue and issecretvalue(row.shown))) then return end
    end
    return settings, rows
end

local function CopySettingsFields(target, source)
    for key, value in pairs(source) do target[key] = value end
end

-- Only the persisted configuration changes during UI teardown. Blizzard
-- creates the native frames from these entries when its UI next starts.
local function SaveNativeLayoutForStartup()
    if pendingCleanup or not (currentLayoutConfig or pendingEmbed) or not VisibilityHost()
        or not FluxBlizzardMeter:IsAvailable() then return end
    local settings, rows = GetNativeWindowSettings()
    if not settings then return end

    local window = FluxWindowFrame
    local layout = window.GetMeterLayoutConfig and window:GetMeterLayoutConfig()
        or ResolveLayoutConfig(pendingEmbed and pendingEmbed.layout or currentLayoutConfig)
    if not (Enum and Enum.DamageMeterType) then return end
    local supported = {}
    for _, meterType in pairs(Enum.DamageMeterType) do
        if PlainNumber(meterType) then supported[meterType] = true end
    end
    local requested = {}
    for _, slots in ipairs({layout.topSlots or {}, layout.bottomSlots or {}}) do
        for _, slot in ipairs(slots) do
            local meterType = SlotToDamageMeterType(slot)
            if PlainNumber(meterType) and supported[meterType] and #requested < BLIZZARD_MAX_PANES then
                requested[#requested + 1] = meterType
            end
        end
    end

    local assigned, missing = {}, {}
    for _, meterType in ipairs(requested) do
        local match
        for index = 1, BLIZZARD_MAX_PANES do
            if not assigned[index] and rows[index] and rows[index].damageMeterType == meterType then
                match = index
                break
            end
        end
        if match then assigned[match] = meterType
        else missing[#missing + 1] = meterType end
    end

    -- Add free secondary entries first, then reuse unassigned secondary entries.
    -- The primary is the last candidate when it does not match the layout.
    local available = {}
    for index = 2, BLIZZARD_MAX_PANES do
        if not rows[index] then available[#available + 1] = index end
    end
    for index = 2, BLIZZARD_MAX_PANES do
        if rows[index] and not assigned[index] then available[#available + 1] = index end
    end
    if not assigned[1] then available[#available + 1] = 1 end
    for position, meterType in ipairs(missing) do assigned[available[position]] = meterType end

    local nextRows
    for index, meterType in pairs(assigned) do
        local row = rows[index]
        if not row or row.damageMeterType ~= meterType or (index > 1 and row.shown ~= true) then
            if not nextRows then
                nextRows = {}
                CopySettingsFields(nextRows, rows)
            end
            local updated = {}
            if row then CopySettingsFields(updated, row) end
            updated.damageMeterType = meterType
            updated.shown = true
            nextRows[index] = updated
        end
    end
    if nextRows then settings.windowDataList = nextRows end
end

--- Position a session window in the parent using pixel offsets (Details-style grid).
-- Session windows stay at scale 1; the DamageMeter root is scaled/expanded instead.
local function PositionSessionWindowGrid(sessionWindow, parentFrame, leftOff, rightOff, topOff, botOff)
    if not sessionWindow or not parentFrame then return end
    if InCombatLockdown() then return end
    local previous = geometryApplying; geometryApplying = true
    sessionWindow:ClearAllPoints()
    sessionWindow:SetPoint("TOPLEFT", parentFrame, "TOPLEFT", leftOff, -topOff)
    sessionWindow:SetPoint("BOTTOMRIGHT", parentFrame, "BOTTOMRIGHT", rightOff, botOff)
    if sessionWindow.SetScale then sessionWindow:SetScale(1) end
    geometryApplying = previous
end

--- Keep the scaled native canvas exactly over the outer Flux window.
local function ApplyRootScaleAndSize(parentFrame)
    if not parentFrame or IsNativeMeterRestricted() then return end
    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then return end

    local reference, pw, ph = EmbedReferenceSize(parentFrame)
    local layoutW, layoutH = pw / METER_SCALE, ph / METER_SCALE
    local previous = geometryApplying; geometryApplying = true
    -- Blizzard supplies these aliases to the original widget methods. Avoid
    -- its Edit Mode overrides writing snap/layout metadata from addon geometry.
    local setPoint = type(dmFrame.SetPointBase) == "function" and dmFrame.SetPointBase or dmFrame.SetPoint
    local clearPoints = type(dmFrame.ClearAllPointsBase) == "function" and dmFrame.ClearAllPointsBase or dmFrame.ClearAllPoints
    local setScale = type(dmFrame.SetScaleBase) == "function" and dmFrame.SetScaleBase or dmFrame.SetScale

    if ForeverGamepadEmbed() then
        local hostScale = PlainScale(reference)
        local holderScale = PlainScale(dmFrame:GetParent())
        if hostScale and holderScale then
            setScale(dmFrame, (hostScale * METER_SCALE) / holderScale)
        else
            setScale(dmFrame, METER_SCALE)
        end
        clearPoints(dmFrame)
        dmFrame:SetSize(layoutW, layoutH)
        setPoint(dmFrame, "CENTER", reference, "CENTER", 0, 0)
        if parentFrame.GetFrameStrata and dmFrame.SetFrameStrata then
            dmFrame:SetFrameStrata(parentFrame:GetFrameStrata())
        end
        if parentFrame.GetFrameLevel and dmFrame.SetFrameLevel then
            dmFrame:SetFrameLevel((parentFrame:GetFrameLevel() or 0) + 20)
        end
        geometryApplying = previous
        return
    end

    dmFrame:SetParent(parentFrame)
    setScale(dmFrame, METER_SCALE)
    clearPoints(dmFrame)
    dmFrame:SetSize(layoutW, layoutH)
    setPoint(dmFrame, "CENTER", reference, "CENTER", 0, 0)
    geometryApplying = previous
end

RepairEmbeddedGeometry = function()
    if not isEmbedded or not embeddedParentFrame or IsNativeMeterRestricted() or not FluxBlizzardMeter:IsAvailable() then return end
    if nativeLayoutPending and currentLayoutConfig then
        nativeLayoutPending = false
        LayoutMeterGrid(embeddedParentFrame, currentLayoutConfig)
        if FluxMeterLayout and FluxMeterLayout.OnNativeMeterTypeChanged then
            FluxMeterLayout.OnNativeMeterTypeChanged(currentLayoutConfig)
        end
        return
    end
    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then return end
    ApplyRootScaleAndSize(embeddedParentFrame)
    for index, pane in pairs(embedPaneLayouts) do
        local window = pane.window or (dmFrame.GetSessionWindow and dmFrame:GetSessionWindow(index))
        if window then PositionSessionWindowGrid(window, dmFrame, pane.left, pane.right, pane.top, pane.bot) end
    end
    if FluxMeterSkin and FluxMeterSkin.SyncNativeTimer then FluxMeterSkin:SyncNativeTimer() end
end

local function InstallNativeLayoutHooks(root)
    if nativeLayoutHooked then return end
    nativeLayoutHooked = true
    local function Changed()
        if not isEmbedded or pendingCleanup or not FluxBlizzardMeter:IsAvailable() then return end
        nativeLayoutPending = true
        RequestGeometryRepair()
    end
    if type(root.SetSessionWindowDamageMeterType) == "function" then
        hooksecurefunc(root, "SetSessionWindowDamageMeterType", function(_, window)
            if isEmbedded and not pendingCleanup and FluxBlizzardMeter:IsAvailable() and currentLayoutConfig and window then
                local meterType = window.GetDamageMeterType and window:GetDamageMeterType()
                if PlainNumber(meterType) then
                    for _, pane in ipairs(embedPaneLayouts) do
                        if pane.window == window and not pane.setupRequired and pane.row and pane.column then
                            local slots = pane.row == "top" and currentLayoutConfig.topSlots or currentLayoutConfig.bottomSlots
                            if slots and slots[pane.column] then
                                local previousType = slots[pane.column].damageMeterType
                                -- A configured pane can be edited through Blizzard's menu.
                                -- Setup panes retain the layout request until it is matched.
                                slots[pane.column] = { kind = "blizzard", damageMeterType = meterType }
                                if FluxMeterLayout and FluxMeterLayout.OnNativeMeterTypeChanged then
                                    FluxMeterLayout.OnNativeMeterTypeChanged(currentLayoutConfig, pane.row, pane.column, meterType, previousType)
                                end
                            end
                            break
                        end
                    end
                end
            end
            Changed()
        end)
    end
    if type(root.ShowNewSecondarySessionWindow) == "function" then hooksecurefunc(root, "ShowNewSecondarySessionWindow", Changed) end
end

-- Native dropdown generation stores menu/selection caches on Blizzard's controls.
-- Native controls must also own selection: Pick can synchronously refresh
-- secret meter rows and write addon provenance into native session state.
local function NewWindowInstructions()
    return "Click a visible Blizzard meter's settings button and choose "
        .. (DAMAGE_METER_SHOW_NEW_WINDOW or "New Window") .. "."
end

local function PendingSetupInstructions(needsWindow)
    if GetNativeWindowSettings() then return "FluxUI will set up the requested Blizzard panes on your next reload or login." end
    if needsWindow then return NewWindowInstructions() end
    return "Select the requested types using the visible Blizzard meter title menus."
end

function FluxBlizzardMeter:OpenNativeMenu(row, column, kind)
    if InCombatLockdown() then return false, "Meter settings are available outside combat." end
    if not isEmbedded or pendingCleanup or not self:IsAvailable() then return false, "Open the Meter tab first." end
    local slots = currentLayoutConfig and (row == "top" and currentLayoutConfig.topSlots or row == "bottom" and currentLayoutConfig.bottomSlots)
    local slot = slots and slots[column]
    if not slot or slot.kind == "plugin" then return false, "Select a Blizzard meter window first." end
    local field = ({ type = "DamageMeterTypeDropdown", session = "SessionDropdown", settings = "SettingsDropdown" })[kind]
    if not field then return false, "Unknown meter menu." end
    local window
    for _, pane in ipairs(embedPaneLayouts) do
        if pane.row == row and pane.column == column then window = pane.window; break end
    end
    if not window then return false, PendingSetupInstructions(true) end
    if not window[field] then return false, "This native meter menu is not available yet." end
    local instructions = {
        type = "Click this Blizzard meter's title dropdown to choose its type.",
        session = "Click this Blizzard meter's session dropdown to choose Current, Overall or history.",
        settings = "Click this Blizzard meter's settings button to change its options.",
    }
    return false, instructions[kind]
end

-- Blizzard generates these descriptions during its own dropdown initialization.
-- Read only that existing cache. GenerateMenu/RegisterMenu/OpenMenu would write
-- native state from Flux and are deliberately excluded from this selection path.
local function NativeField(object, key)
    return not (issecretvalue and issecretvalue(object)) and type(object) == "table" and type(issecurevariable) == "function"
        and issecurevariable(object, key) == true
end

local function NativeProxyMethod(proxy, key)
    if type(proxy) ~= "table" or (issecretvalue and issecretvalue(proxy)) then return end
    local owner = getmetatable(proxy)
    if type(owner) ~= "table" or not NativeField(owner, key) or not NativeField(proxy, key) then return end
    local method = owner[key]
    if type(method) == "function" and proxy[key] == method then return method end
end

local function NativeMenuDescription(button)
    if not NativeField(button, "menuDescription") then return end
    local description = button.menuDescription
    if NativeProxyMethod(description, "EnumerateElementDescriptions") then return description end
end

local function VisitNativeMenu(description, visit, depth)
    local enumerate = NativeProxyMethod(description, "EnumerateElementDescriptions")
    if not enumerate or (depth or 0) > 8 then return end
    for _, child in enumerate(description) do
        if visit(child) then return child end
        local found = VisitNativeMenu(child, visit, (depth or 0) + 1)
        if found then return found end
    end
end

local function NativeMenuData(description)
    local getData = NativeProxyMethod(description, "GetData")
    if getData and NativeField(description, "data") and NativeField(description, "responder") then
        return getData(description)
    end
end

local function NativeRadio(description)
    local isRadio = NativeProxyMethod(description, "IsRadio")
    return isRadio and NativeField(description, "isRadio") and isRadio(description) == true
end

local function NativeMenuText(description)
    if not NativeField(description, "text") or not (MenuUtil and NativeField(MenuUtil, "GetElementText")) then return end
    local value = MenuUtil.GetElementText(description)
    if not (issecretvalue and issecretvalue(value)) and type(value) == "string" then return value end
end

local function NativeWindowForSlot(row, column)
    for _, pane in ipairs(embedPaneLayouts) do
        if pane.row == row and pane.column == column then return pane.window end
    end
end

-- Read the current docked assignment only when it represents this editor slot.
function FluxBlizzardMeter:GetPaneDisplay(layoutId, row, column, requestedType)
    if not isEmbedded or explicitlyHidden or pendingCleanup or not layoutId
        or not currentLayoutConfig or currentLayoutConfig.id ~= layoutId then return end
    local slots = row == "top" and currentLayoutConfig.topSlots or currentLayoutConfig.bottomSlots
    local slot = slots and slots[column]
    if not slot or SlotToDamageMeterType(slot) ~= requestedType then return end
    for _, pane in ipairs(embedPaneLayouts) do
        if pane.row == row and pane.column == column then
            if pane.requestedType == requestedType then return true, pane.actualType end
            return
        end
    end
    return false, nil, GetNativeWindowSettings() ~= nil
end

local function NativeMenuWindow()
    local root = GetDamageMeterFrame()
    return (embedPaneLayouts[1] and embedPaneLayouts[1].window)
        or (root and root.GetPrimarySessionWindow and root:GetPrimarySessionWindow())
end

local function FindNativeType(button, meterType)
    return VisitNativeMenu(NativeMenuDescription(button), function(description)
        local data = NativeMenuData(description)
        return PlainNumber(data) and data == meterType and NativeRadio(description)
    end)
end

function FluxBlizzardMeter:GetNativeTypeChoices(row, column)
    if InCombatLockdown() or not self:IsAvailable() then return {} end
    local window = NativeWindowForSlot(row, column) or NativeMenuWindow()
    local description = NativeMenuDescription(window and window.DamageMeterTypeDropdown)
    local enumerate = NativeProxyMethod(description, "EnumerateElementDescriptions")
    local groups = {}
    if not enumerate then return groups end
    for _, category in enumerate(description) do
        local group = { label = NativeMenuText(category) or "Blizzard meter", items = {} }
        VisitNativeMenu(category, function(choice)
            local data, label = NativeMenuData(choice), NativeMenuText(choice)
            if PlainNumber(data) and label and NativeRadio(choice) then
                group.items[#group.items + 1] = { label = label, nativeType = data }
            end
        end)
        if #group.items > 0 then groups[#groups + 1] = group end
    end
    return groups
end

function FluxBlizzardMeter:SelectNativeType(row, column, meterType)
    if InCombatLockdown() then return false, "Meter settings are available outside combat." end
    if not isEmbedded or pendingCleanup or not self:IsAvailable() then return false, "Open the Meter tab first." end
    local slots = currentLayoutConfig and (row == "top" and currentLayoutConfig.topSlots or row == "bottom" and currentLayoutConfig.bottomSlots)
    local slot = slots and slots[column]
    if not slot or slot.kind == "plugin" then return false, "Select a Blizzard meter window first." end
    if not PlainNumber(meterType) then return false, "Invalid Blizzard meter type." end
    local window = NativeWindowForSlot(row, column)
    local actual = window and window.GetDamageMeterType and window:GetDamageMeterType()
    if PlainNumber(actual) and actual == meterType then return true end
    if GetNativeWindowSettings() then return true, nil, true end
    if not window then return true end -- The layout keeps the request until a native window is available.
    if not FindNativeType(window.DamageMeterTypeDropdown, meterType) then
        return false, "Check Blizzard's title dropdown for the requested meter type."
    end
    return self:OpenNativeMenu(row, column, "type")
end

-- Explicit choices set Flux's requested layout. Verify the native panes and
-- direct the player to Blizzard's controls when configuration is still needed.
function FluxBlizzardMeter:ApplyRequestedTypes()
    if InCombatLockdown() then return false, "Meter layout choices are available outside combat." end
    if not isEmbedded or pendingCleanup or not self:IsAvailable() or not currentLayoutConfig then return false, "Open the Meter tab first." end
    if #missingNativeTypes > 0 and GetNativeWindowSettings() then return true end
    for _, row in ipairs({ "top", "bottom" }) do
        local slots = row == "top" and currentLayoutConfig.topSlots or currentLayoutConfig.bottomSlots
        for column, slot in ipairs(slots or {}) do
            if slot.kind ~= "plugin" then
                local ok, reason = self:SelectNativeType(row, column, SlotToDamageMeterType(slot))
                if not ok then return false, reason end
            end
        end
    end
    return self:ApplyCurrentSegments()
end

function FluxBlizzardMeter:QueueUserLayoutApply()
    if InCombatLockdown() or not self:IsAvailable() then return false end
    pendingUserLayoutApply = true
    return true
end

function FluxBlizzardMeter:ApplyCurrentSegments()
    if InCombatLockdown() then return false, "Meter segment choices are available outside combat." end
    if not isEmbedded or pendingCleanup or not self:IsAvailable() then return false, "Open the Meter tab first." end
    local current = Enum and Enum.DamageMeterSessionType and Enum.DamageMeterSessionType.Current
    if current == nil then return false, "Blizzard's Current segment is unavailable." end
    for _, pane in ipairs(embedPaneLayouts) do
        local window = pane.window
        local selected = window.GetSessionType and window:GetSessionType()
        local sessionID = window.GetSessionID and window:GetSessionID()
        if not (PlainNumber(selected) and selected == current and window.GetSessionID
            and not (issecretvalue and issecretvalue(sessionID)) and sessionID == nil) then
            return false, "Choose Current in Blizzard's combat session dropdown."
        end
    end
    return true
end

local styledEntryWindows = {}
local skinnedWindows = {}

local function ApplyEmbeddedWindowSkin(window)
    if window and FluxMeterSkin and FluxMeterSkin.ApplyToWindow then
        FluxMeterSkin:ApplyToWindow(window, METER_SCALE)
        skinnedWindows[window] = true
    end
end

local function StyleEmbeddedEntryName(entry)
    if not entry or not entry.GetName then return end
    local isLocalPlayer = entry.isLocalPlayer
    if issecretvalue and issecretvalue(isLocalPlayer) then return end
    local name = entry:GetName()
    if not name or not name.SetTextColor then return end
    if isLocalPlayer == true then
        local color = GREEN_FONT_COLOR
        name:SetTextColor(color.r, color.g, color.b)
    else
        name:SetTextColor(1, 1, 1)
    end
    if FluxMeterSkin and FluxMeterSkin.ApplyToEntry then
        FluxMeterSkin:ApplyToEntry(entry, METER_SCALE)
    end
end

local function InstallEmbeddedEntryStyle(window)
    if not window or not window.InitEntry then return end
    -- Resolve installed artwork before the first pooled row uses it.
    if not skinnedWindows[window] then ApplyEmbeddedWindowSkin(window) end
    if styledEntryWindows[window] then return end
    styledEntryWindows[window] = true
    -- Preserve Flux's local-player tint after Blizzard finishes native Init.
    -- Secure posthooks keep entry functions and secret rendering under Blizzard.
    hooksecurefunc(window, "InitEntry", function(_, entry)
        if isEmbedded and FluxBlizzardMeter:IsAvailable() then StyleEmbeddedEntryName(entry) end
    end)
    if type(window.UpdateBackground) == "function" then
        hooksecurefunc(window, "UpdateBackground", function()
            if isEmbedded and skinnedWindows[window] and FluxBlizzardMeter:IsAvailable() then
                ApplyEmbeddedWindowSkin(window)
            end
        end)
    end
    if window.ForEachEntryFrame then
        window:ForEachEntryFrame(StyleEmbeddedEntryName)
    end
    if window.GetLocalPlayerEntry then
        StyleEmbeddedEntryName(window:GetLocalPlayerEntry())
    end
end

--- Configure chrome/type for an embedded session window (position applied separately).
local function ConfigureSessionWindowChrome(sessionWindow)
    if not sessionWindow then return end
    if IsNativeMeterRestricted() then return end

    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then return end
    WatchGeometry(sessionWindow)

    InstallEmbeddedEntryStyle(sessionWindow)
    local sourceWindow = sessionWindow.GetSourceWindow and sessionWindow:GetSourceWindow()
    InstallEmbeddedEntryStyle(sourceWindow)

    -- Native menus own type, session, row settings and display flags. Calling
    -- their Lua setters from addon code can taint secret-data refreshes.

    if sessionWindow.SetMovable then
        sessionWindow:SetMovable(false)
    end
    if sessionWindow.SetResizable then
        sessionWindow:SetResizable(false)
    end

    -- Do not replace SetupEntry / entry UpdateName|UpdateValue — that taints Blizzard's
    -- secret-safe Init path (sourceDisplayType comparisons in GetSourceTypeAtlasElement).

    ApplyEmbeddedWindowSkin(sessionWindow)
    ApplyEmbeddedWindowSkin(sourceWindow)
    if not sessionWindow:IsShown() then sessionWindow:Show() end
end

--- Apply layout grid to session windows inside parentFrame.
LayoutMeterGrid = function(parentFrame, layoutConfig)
    if not parentFrame or not layoutConfig or not isEmbedded then return end
    if not FluxBlizzardMeter:IsAvailable() then return end
    if IsNativeMeterRestricted() then
        nativeLayoutPending = true
        RequestGeometryRepair()
        return
    end

    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then return end

    CancelGeometryRepair()
    nativeLayoutPending = false
    local previous = geometryApplying; geometryApplying = true
    local hostParent = embeddedParentFrame or parentFrame
    local reference, frameW, frameH = EmbedReferenceSize(hostParent)
    local skin = FluxMeterSkin
    local pixel, gridLeft, gridTop
    if skin and skin.GetGridPixelCoordinates then
        pixel, gridLeft, gridTop = skin:GetGridPixelCoordinates(reference)
    end
    ApplyRootScaleAndSize(hostParent)
    parentFrame = dmFrame

    local nativePanes, threatPane = {}, nil
    local threatAvailable = FluxThreatMeter and FluxThreatMeter.IsAvailable and FluxThreatMeter:IsAvailable()
    local function takeSlots(list)
        local out = {}
        for column = 1, math.min(3, #(list or {})) do
            local slot = list[column]
            if type(slot) == "table" and slot.kind == "plugin" then
                if slot.plugin == FLUX_THREAT_PLUGIN and threatAvailable and not threatPane then
                    threatPane = { column = column }
                    out[#out + 1] = threatPane
                end
            elseif #nativePanes < BLIZZARD_MAX_PANES then
                local pane = { column = column, requestedType = SlotToDamageMeterType(slot), setupRequired = false }
                out[#out + 1] = pane
                nativePanes[#nativePanes + 1] = pane
            end
        end
        return out
    end
    local topSlots = takeSlots(layoutConfig.topSlots)
    local bottomSlots = takeSlots(layoutConfig.bottomSlots)
    if #(layoutConfig.topSlots or {}) + #(layoutConfig.bottomSlots or {}) == 0 then
        topSlots = takeSlots(DefaultLayoutConfig().topSlots)
    end
    embeddedNativePaneCount = 0
    embeddedThreatSelected = threatPane ~= nil
    if threatPane then
        local threatFrame = FluxThreatMeter:GetFrame()
        if not threatFrame or threatEmbeddedParent ~= hostParent then
            threatFrame = FluxThreatMeter:Embed(hostParent, METER_SCALE)
            threatEmbeddedParent = threatFrame and hostParent or nil
        end
        threatPane.window = threatFrame
    elseif FluxThreatMeter then FluxThreatMeter:Hide() end

    local windows = #nativePanes > 0 and CollectSessionWindows(dmFrame) or {}
    InstallNativeLayoutHooks(dmFrame)

    -- Reserve every exact match before assigning alternate views. An unmatched early
    -- slot must not take a Healing/Damage window needed by a later slot.
    local reserved, actualTypes = {}, {}
    for _, window in ipairs(windows) do
        local actual = window.GetDamageMeterType and window:GetDamageMeterType()
        if PlainNumber(actual) then actualTypes[window] = actual end
    end
    for _, pane in ipairs(nativePanes) do
        for _, candidate in ipairs(windows) do
            if not reserved[candidate] and actualTypes[candidate] == pane.requestedType then
                pane.window = candidate
                reserved[candidate] = true
                break
            end
        end
    end
    wipe(missingNativeTypes)
    missingNativeWindows = 0
    for _, pane in ipairs(nativePanes) do
        if not pane.window then
            for _, candidate in ipairs(windows) do
                if not reserved[candidate] then
                    pane.window, pane.setupRequired = candidate, true
                    reserved[candidate] = true
                    break
                end
            end
            missingNativeTypes[#missingNativeTypes + 1] = pane.requestedType
            if not pane.window then missingNativeWindows = missingNativeWindows + 1 end
        end
    end

    wipe(embedPaneLayouts)
    wipe(selectedNativeWindows)
    local outer = FluxWindowFrame and FluxWindowFrame.frame
    local perimeterInset = outer and reference == outer and outer.FluxBorderFrame and 0 or nil
    local outerLeft, outerRight = perimeterInset or -1, perimeterInset or 1

    local function VisibleRow(panes, colFracs, legacyLeft)
        local n = #panes
        if n == 2 and (not colFracs or #colFracs ~= n) then
            local left = legacyLeft or layoutConfig.leftColFracTop or layoutConfig.leftColFracBottom or .45
            colFracs = { left, 1 - left }
        end
        colFracs = NormalizeColFracs(colFracs, n)
        local visible, total = {}, 0
        -- Keep the saved columns and their relative weights. Only visible panes fill the canvas.
        for i, pane in ipairs(panes) do
            if pane.window then
                pane.weight = colFracs[i]
                total = total + pane.weight
                visible[#visible + 1] = pane
            end
        end
        return visible, #visible == n and 1 or total
    end

    local topPanes, topWidth = VisibleRow(topSlots, layoutConfig.topColFracs, layoutConfig.leftColFracTop)
    local bottomPanes, bottomWidth = VisibleRow(bottomSlots, layoutConfig.bottomColFracs, layoutConfig.leftColFracBottom)
    local topPad = EMBED_TOP_PAD
    local topRowBotOff, botRowTopOff = 0, topPad
    -- Keep an authored empty top row, and collapse a requested row with no available panes.
    if #bottomPanes > 0 and (#topPanes > 0 or #topSlots == 0) then
        local topRowFrac = math.max(.25, math.min(.75, tonumber(layoutConfig.topRowFrac) or .60))
        local usable = math.max(40, frameH - topPad - EMBED_ROW_GAP)
        local divider = topPad + usable * topRowFrac
        if pixel then divider = -skin:SnapGridOffset(-divider, pixel, gridTop) end
        topRowBotOff = frameH - divider
        botRowTopOff = divider + EMBED_ROW_GAP
    end

    local function PositionRow(panes, total, topOff, botOff, row)
        local gapAbove = row == "bottom" and #topPanes > 0 and (EMBED_ROW_GAP - PANE_HEADER_HEIGHT) or nil
        local hasBelow = row == "top" and #bottomPanes > 0
        local topInset = perimeterInset and topOff == topPad and (topOff - PANE_HEADER_HEIGHT) or nil
        local splitX = outerLeft
        local cum = 0
        for i, pane in ipairs(panes) do
            local win = pane.window
            local leftOff = splitX
            cum = cum + pane.weight / total
            local rightOff
            if i == #panes then
                rightOff = outerRight
            else
                splitX = outerLeft + (frameW * cum)
                if pixel then splitX = skin:SnapGridOffset(splitX, pixel, gridLeft) end
                rightOff = splitX - frameW
            end
            -- Details places its body frame below a separate 14-pixel title.
            -- Native panes and Threat include that header; convert once to canvas units.
            local canvasLeft, canvasRight = leftOff / METER_SCALE, rightOff / METER_SCALE
            local canvasTop, canvasBottom = (topOff - PANE_HEADER_HEIGHT) / METER_SCALE, botOff / METER_SCALE
            if pane == threatPane then
                -- Threat remains a Content child and follows the Meter tab.
                win:ClearAllPoints()
                win:SetPoint("TOPLEFT", parentFrame, "TOPLEFT", canvasLeft, -canvasTop)
                win:SetPoint("BOTTOMRIGHT", parentFrame, "BOTTOMRIGHT", canvasRight, canvasBottom)
                if FluxThreatMeter.RefreshLayout then FluxThreatMeter:RefreshLayout() end
            else
                selectedNativeWindows[win] = true
                ConfigureSessionWindowChrome(win)
                PositionSessionWindowGrid(win, parentFrame, canvasLeft, canvasRight, canvasTop, canvasBottom)
                embedPaneLayouts[#embedPaneLayouts + 1] = {
                    left = canvasLeft, right = canvasRight, top = canvasTop, bot = canvasBottom,
                    window = win, requestedType = pane.requestedType, setupRequired = pane.setupRequired,
                    actualType = actualTypes[win],
                    row = row, column = pane.column,
                }
            end
            if skin and skin.SetPaneNeighbors then
                skin:SetPaneNeighbors(win, i > 1, i < #panes, gapAbove, hasBelow, perimeterInset, topInset)
            end
        end
    end

    PositionRow(topPanes, topWidth, topPad, topRowBotOff, "top")
    PositionRow(bottomPanes, bottomWidth, botRowTopOff, 0, "bottom")
    embeddedNativePaneCount = #embedPaneLayouts
    if perimeterInset and FluxWindowFrame.SetMeterPerimeterLayer then
        FluxWindowFrame:SetMeterPerimeterLayer(embeddedNativePaneCount > 0 and dmFrame or nil)
    end
    HideUnusedNativeWindows(dmFrame)
    local notice = #missingNativeTypes > 0
        and (missingNativeWindows .. ":" .. table.concat(missingNativeTypes, ",")) or ""
    if notice ~= "" and notice ~= lastConfigurationNotice then
        local instructions = PendingSetupInstructions(missingNativeWindows > 0)
        print("|cff00ffff[FluxUI]|r " .. instructions .. " /fbm status lists the pending types.")
    end
    lastConfigurationNotice = notice
    ShowEmbeddedRoot(dmFrame)
    if FluxMeterSkin and FluxMeterSkin.SyncNativeTimer then FluxMeterSkin:SyncNativeTimer() end
    geometryApplying = previous

    -- Do not call sessionWindow:Refresh from Flux — that taints Init/UpdateName.
    -- Blizzard refreshes on its own events (DAMAGE_METER_*).
end

--- Configure a session window for embedding (legacy offset API; used by hooks).
local function ConfigureSessionWindow(sessionWindow, damageMeterType, topOffset, bottomOffset)
    ConfigureSessionWindowChrome(sessionWindow, damageMeterType)
    if embeddedParentFrame then
        PositionSessionWindowGrid(
            sessionWindow,
            embeddedParentFrame,
            -METER_PADDING_LEFT,
            METER_PADDING_RIGHT,
            topOffset + METER_PADDING_TOP,
            bottomOffset + METER_PADDING_BOTTOM
        )
    end
end

--- Force correct position (called on layout changes)
-- @param sessionWindow The session window to reposition
-- @param topOffset Offset from top of parent
-- @param bottomOffset Offset from bottom of parent
local function ForceCorrectPosition(sessionWindow, topOffset, bottomOffset)
    if not sessionWindow or not embeddedParentFrame then return end
    
    -- Prevent taint during combat
    if InCombatLockdown() then
        return
    end
    
    -- Get window frame dimensions to ensure we don't exceed them
    local frameHeight = embeddedParentFrame:GetHeight()
    local frameWidth = embeddedParentFrame:GetWidth()
    
    -- Calculate actual available height (accounting for scale)
    local scaledHeight = frameHeight / METER_SCALE
    
    -- Ensure offsets don't exceed frame bounds
    local actualTopOffset = math.min(topOffset, scaledHeight)
    local actualBottomOffset = math.min(bottomOffset, scaledHeight)
    
    sessionWindow:ClearAllPoints()
    sessionWindow:SetPoint("TOPLEFT", embeddedParentFrame, "TOPLEFT", 
        -METER_PADDING_LEFT, 
        -(actualTopOffset + METER_PADDING_TOP))
    sessionWindow:SetPoint("BOTTOMRIGHT", embeddedParentFrame, "BOTTOMRIGHT", 
        METER_PADDING_RIGHT, 
        actualBottomOffset + METER_PADDING_BOTTOM)
    
    -- Ensure scale is maintained
    sessionWindow:SetScale(METER_SCALE)
end

--- Hook session window functions to maintain embedding
-- @param sessionWindow The session window to hook
-- @param topOffset Offset from top of parent
-- @param bottomOffset Offset from bottom of parent
local function HookSessionWindow(sessionWindow, topOffset, bottomOffset)
    if not sessionWindow then return end
    if ForeverGamepadEmbed() then
        return
    end
    
    -- Hook OnSizeChanged to maintain position and enforce bounds
    if not sessionWindow.__FluxHooked then
        sessionWindow:HookScript("OnSizeChanged", function(self)
            if isEmbedded and embeddedParentFrame and not InCombatLockdown() then
                -- Get current size
                local currentWidth, currentHeight = self:GetSize()
                local frameWidth = embeddedParentFrame:GetWidth()
                local frameHeight = embeddedParentFrame:GetHeight()
                
                -- Constrain to frame bounds (accounting for scale)
                local maxWidth = (frameWidth + METER_PADDING_LEFT + METER_PADDING_RIGHT) / METER_SCALE
                local maxHeight = (frameHeight + METER_PADDING_TOP + METER_PADDING_BOTTOM) / METER_SCALE
                
                -- Force correct position (which will constrain it)
                ForceCorrectPosition(self, topOffset, bottomOffset)
            end
        end)
        
        sessionWindow.__FluxHooked = true
    end
end

-- ---------------------------------------------------------------------------
-- EMBEDDING & DISPLAY
-- ---------------------------------------------------------------------------

--- Embed the Blizzard Damage Meter into a parent frame
-- @param parentFrame The frame to embed into (usually FluxWindowFrame.Content)
-- @param layoutConfig optional layout table from FluxMeterLayout
-- @return boolean - true if successfully embedded, false otherwise
function FluxBlizzardMeter:Embed(parentFrame, layoutConfig)
    ownsNativeVisibility = true
    pendingCleanup = false -- A newer embed request owns the next out-of-combat transition.
    if not parentFrame then
        return false
    end
    explicitlyHidden = false
    if IsNativeMeterRestricted() then
        -- Keep only the latest requested structure; never poll until combat ends.
        pendingEmbed = { parent = parentFrame, layout = layoutConfig }
        return false
    end
    pendingEmbed = nil

    if not self:IsAvailable() then
        return false
    end
    EnsureNativeEnabled()

    if not LoadDamageMeterAddon() then
        return false
    end

    if not IsMeterReady() then
        return false
    end
    CancelStartupEmbed()

    local resolvedLayout = ResolveLayoutConfig(layoutConfig)
    currentLayoutConfig = resolvedLayout

    local function DoEmbed()
        if IsNativeMeterRestricted() then
            pendingEmbed = { parent = parentFrame, layout = layoutConfig }
            return
        end

        embeddedParentFrame = parentFrame
        isEmbedded = true

        local dmFrame = GetDamageMeterFrame()
        if not dmFrame then
            isEmbedded = false
            return
        end

        WatchGeometry(dmFrame, true)
        InstallNativeVisibility()

        -- Layout panes on the expanded canvas; root scale keeps visual over Content.
        LayoutMeterGrid(parentFrame, currentLayoutConfig or resolvedLayout)

        -- Size-change: reflow grid. OnShow/OnHide keep the unparented meter with the window.
        if not parentFrame.__FluxBlizzardMeterSizeHooked then
            parentFrame.__FluxBlizzardMeterSizeHooked = true
            parentFrame:HookScript("OnSizeChanged", function()
                if isEmbedded and embeddedParentFrame and not InCombatLockdown() and currentLayoutConfig then
                    LayoutMeterGrid(embeddedParentFrame, currentLayoutConfig)
                end
            end)
            if ForeverGamepadEmbed() then
                parentFrame:HookScript("OnHide", function()
                    if not isEmbedded then
                        return
                    end
                    local dm = GetDamageMeterFrame()
                    if dm then
                        dm:Hide()
                    end
                end)
                parentFrame:HookScript("OnShow", function()
                    if not isEmbedded or InCombatLockdown() then
                        return
                    end
                    local dm = GetDamageMeterFrame()
                    if dm then
                        ShowEmbeddedRoot(dm)
                        if currentLayoutConfig then
                            LayoutMeterGrid(embeddedParentFrame, currentLayoutConfig)
                        end
                    end
                end)
            end
        end
        if ForeverGamepadEmbed() and not parentFrame:IsShown() then
            dmFrame:Hide()
        end
    end

    DoEmbed()
    if pendingUserLayoutApply and isEmbedded and not IsNativeMeterRestricted() then
        pendingUserLayoutApply = false
        local ok, reason = self:ApplyRequestedTypes()
        if not ok and reason then print("|cff00ffff[FluxUI]|r " .. reason) end
    end
    return true
end

--- Push only geometry from a layout table (live splitter drag).
function FluxBlizzardMeter:SyncGeometryFromLayout(layout)
    if not isEmbedded or not embeddedParentFrame or not layout then
        return
    end
    if InCombatLockdown() then
        return
    end
    if currentLayoutConfig then
        currentLayoutConfig.topColFracs = layout.topColFracs or currentLayoutConfig.topColFracs
        currentLayoutConfig.bottomColFracs = layout.bottomColFracs or currentLayoutConfig.bottomColFracs
        if layout.topRowFrac then
            currentLayoutConfig.topRowFrac = layout.topRowFrac
        end
    else
        currentLayoutConfig = ResolveLayoutConfig(layout)
    end
    LayoutMeterGrid(embeddedParentFrame, currentLayoutConfig)
end

--- Re-apply the active layout after resize / type refresh.
function FluxBlizzardMeter:RefreshEmbeddedLayout()
    if not isEmbedded or not embeddedParentFrame or not currentLayoutConfig then
        return
    end
    if InCombatLockdown() then
        return
    end
    LayoutMeterGrid(embeddedParentFrame, currentLayoutConfig)
end

--- Report mapped native configuration without changing it or reading combat data.
function FluxBlizzardMeter:GetLayoutStatus()
    local missing = {}
    for i, value in ipairs(missingNativeTypes) do missing[i] = value end
    local sessions, nonCurrent, unavailable = {}, 0, 0
    local T = Enum and Enum.DamageMeterSessionType
    for i, pane in ipairs(embedPaneLayouts) do
        local window = pane.window
        local selection = "Unavailable"
        local sessionType = window.GetSessionType and window:GetSessionType()
        if T and PlainNumber(sessionType) then
            if sessionType == T.Current then selection = "Current"
            elseif sessionType == T.Overall then selection = "Overall"
            elseif sessionType == T.Expired then selection = "Historical" end
        elseif not (issecretvalue and issecretvalue(sessionType)) and sessionType == nil and window.GetSessionID then
            local sessionID = window:GetSessionID()
            if PlainNumber(sessionID) then selection = "Historical" end
        end
        if selection == "Unavailable" then unavailable = unavailable + 1
        elseif selection ~= "Current" then nonCurrent = nonCurrent + 1 end
        local meterType = window.GetDamageMeterType and window:GetDamageMeterType()
        sessions[i] = { pane = i, selection = selection,
            damageMeterType = PlainNumber(meterType) and meterType or nil,
            requestedDamageMeterType = pane.requestedType, setupRequired = pane.setupRequired }
    end
    return { configurationRequired = #missing > 0, missingTypes = missing,
        missingNativeWindows = missingNativeWindows,
        setupOnStartup = #missing > 0 and GetNativeWindowSettings() ~= nil,
        visibleNativePanes = embeddedNativePaneCount or 0, nativeSettingsOwnedByBlizzard = true,
        setupPanes = 0,
        sessionChoices = sessions, perFightSetupRequired = nonCurrent > 0,
        unavailableSessionChoices = unavailable }
end

--- Optional VM diagnostic. Only local scratch fields are written; no native UI.
function FluxBlizzardMeter:GetCallBoundaryStatus()
    if type(securecallfunction) ~= "function" or type(issecurevariable) ~= "function" or type(rawset) ~= "function" then
        return { available = false }
    end
    local function metadata(object, key)
        local value
        if key then value = issecurevariable(object, key) else value = issecurevariable(object) end
        if not (issecretvalue and issecretvalue(value)) and type(value) == "boolean" then return value end
    end
    local result = { available = false, rawsetSecure = metadata("rawset"), boundaryFunctionSecure = metadata("securecallfunction") }
    if result.rawsetSecure ~= true or result.boundaryFunctionSecure ~= true then return result end
    local scratch = {}
    scratch.direct = 1
    securecallfunction(rawset, scratch, "viaBoundary", 1)
    result.directSecure, result.boundarySecure = metadata(scratch, "direct"), metadata(scratch, "viaBoundary")
    result.boundaryWritten = rawget(scratch, "viaBoundary") == 1
    result.available = result.directSecure ~= nil and result.boundarySecure ~= nil
    if SecureTypes and type(SecureTypes.CreateSecureValue) == "function"
        and metadata(SecureTypes, "CreateSecureValue") == true then
        local direct, boundary = SecureTypes.CreateSecureValue(0), SecureTypes.CreateSecureValue(0)
        local methods = getmetatable(direct)
        local setter = type(methods) == "table" and rawget(methods, "SetValue")
        if type(methods) == "table" then result.luaFunctionSecure = metadata(methods, "SetValue") end
        if type(setter) == "function" and result.luaFunctionSecure == true then
            setter(direct, 1)
            securecallfunction(setter, boundary, 1)
            result.luaDirectSecure, result.luaBoundarySecure = metadata(direct, "value"), metadata(boundary, "value")
            result.luaBoundaryWritten = rawget(boundary, "value") == 1
        end
    end
    -- Configuration metadata is observed only; this is not permission to change it.
    if damageMeterFrame then result.nativeMethodSecure = metadata(damageMeterFrame, "SetSessionWindowSessionID") end
    result.nativePanes = {}
    for i, pane in ipairs(embedPaneLayouts) do
        result.nativePanes[i] = { pane = i, sessionSecure = metadata(pane.window, "sessionType"),
            typeSecure = metadata(pane.window, "damageMeterType") }
    end
    return result
end

-- Native testing on Forever 70790 showed that the original session setter
-- still taints pane/owner fields through securecallmethod. Keep the diagnostic
-- command read-only; never retry that operation or reset data to conceal it.
local function UnsupportedCurrentSelection()
    return { status = "UNSUPPORTED", attempted = false,
        reason = "legacy private-setter probe failed taint checks on Forever 70790; layout choices now use the native Current menu entry" }
end

function FluxBlizzardMeter:TestCurrentSelection()
    return UnsupportedCurrentSelection()
end

function FluxBlizzardMeter:GetCurrentSelectionTestStatus()
    return UnsupportedCurrentSelection()
end

local function PrintCurrentSelectionTest(result)
    print("|cff00ffff[FluxUI]|r Current selection: " .. result.status .. "; " .. result.reason)
    print("  No native operation attempted; the failed test path has been removed.")
end

--- Hide the embedded damage meter.
function FluxBlizzardMeter:Hide()
    if FluxWindowFrame and FluxWindowFrame.SetMeterPerimeterLayer then FluxWindowFrame:SetMeterPerimeterLayer() end
    pendingUserLayoutApply = false
    pendingRootShow = false
    -- Tab onHide runs before GetActiveTab changes; native callbacks must honor it.
    explicitlyHidden = true
    CancelGeometryRepair()
    SyncThreatVisibility()
    if IsDetailsAddonLoaded() and FluxMeterSkin and FluxMeterSkin.ReleaseAllNative then
        FluxMeterSkin:ReleaseAllNative()
        wipe(skinnedWindows)
    end
    pendingEmbed = nil
    pendingNativeEnable = false
    CancelStartupEmbed()
    -- Keep the embedded state so Show can resume, but also hide a native root
    -- loaded before the first Meter selection when Flux owns that tab.
    if embeddedParentFrame and not pendingCleanup and FluxWindowFrame and FluxWindowFrame.IsTabEnabled
        and not FluxWindowFrame:IsTabEnabled("Meter") then self:Cleanup(); return end
    if not embeddedParentFrame and (ownsNativeVisibility == false or not VisibilityHost()) then return end
    InstallNativeVisibility()

    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then
        return
    end
    
    -- Hide the main frame (but keep embedded state)
    dmFrame:Hide()
end

--- Show the embedded damage meter (if previously hidden)
function FluxBlizzardMeter:Show()
    if not self:IsAvailable() then self:Hide(); return end
    if not embeddedParentFrame then
        return
    end
    explicitlyHidden = false
    EnsureNativeEnabled()

    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then
        return
    end
    
    -- Ensure embedded state is set
    isEmbedded = true
    
    if not IsNativeMeterRestricted() then
        if currentLayoutConfig then
            LayoutMeterGrid(embeddedParentFrame, currentLayoutConfig)
        else
            ApplyRootScaleAndSize(embeddedParentFrame)
        end
    end
    
    ShowEmbeddedRoot(dmFrame)
end

-- ---------------------------------------------------------------------------
-- CLEANUP
-- ---------------------------------------------------------------------------

--- Clean up and reset the damage meter to normal state
function FluxBlizzardMeter:Cleanup()
    if FluxWindowFrame and FluxWindowFrame.SetMeterPerimeterLayer then FluxWindowFrame:SetMeterPerimeterLayer() end
    pendingUserLayoutApply = false
    pendingRootShow = false
    CancelGeometryRepair()
    nativeLayoutPending = false
    pendingEmbed = nil
    pendingNativeEnable = false
    CancelStartupEmbed()
    if IsNativeMeterRestricted() then
        pendingCleanup = true
        self:Hide()
        if FluxThreatMeter then FluxThreatMeter:Cleanup() end
        threatEmbeddedParent = nil
        if FluxMeterSkin and FluxMeterSkin.ReleaseAllNative then FluxMeterSkin:ReleaseAllNative() end
        wipe(skinnedWindows)
        return
    end
    pendingCleanup = false
    ownsNativeVisibility = false
    isEmbedded = false
    embeddedParentFrame = nil
    currentLayoutConfig = nil
    embeddedNativePaneCount = nil
    embeddedThreatSelected = false
    threatEmbeddedParent = nil
    if FluxThreatMeter then FluxThreatMeter:Cleanup() end
    if FluxMeterSkin and FluxMeterSkin.ReleaseAllNative then FluxMeterSkin:ReleaseAllNative() end
    wipe(skinnedWindows)
    wipe(embedPaneLayouts)
    wipe(selectedNativeWindows)
    wipe(missingNativeTypes)
    missingNativeWindows = 0
    lastConfigurationNotice = ""
    
    local dmFrame = GetDamageMeterFrame()
    if not dmFrame then
        return
    end
    
    -- Forever gamepad never changed the parent. SetParent here would taint the dropdowns.
    if not ForeverGamepadEmbed() then
        dmFrame:SetParent(UIParent)
    end
    local setScale = type(dmFrame.SetScaleBase) == "function" and dmFrame.SetScaleBase or dmFrame.SetScale
    if setScale then setScale(dmFrame, 1) end
    local clearPoints = type(dmFrame.ClearAllPointsBase) == "function" and dmFrame.ClearAllPointsBase or dmFrame.ClearAllPoints
    clearPoints(dmFrame)

    -- Unlock every session window (Forever allows up to 3).
    local function RestoreWindowChrome(sessionWindow)
        if not sessionWindow then
            return
        end
        if sessionWindow.SetMovable then
            sessionWindow:SetMovable(true)
        end
        if sessionWindow.SetResizable then
            sessionWindow:SetResizable(true)
        end
    end

    if dmFrame.ForEachSessionWindow then
        dmFrame:ForEachSessionWindow(RestoreWindowChrome)
    else
        RestoreWindowChrome(dmFrame:GetPrimarySessionWindow())
        if dmFrame.GetMaxSessionWindowCount and dmFrame.GetSessionWindow then
            for i = 2, dmFrame:GetMaxSessionWindowCount() do
                RestoreWindowChrome(dmFrame:GetSessionWindow(i))
            end
        elseif dmFrame.GetSessionWindow then
            RestoreWindowChrome(dmFrame:GetSessionWindow(2))
        end
    end
end

-- ---------------------------------------------------------------------------
-- INITIALIZATION
-- ---------------------------------------------------------------------------

-- Register for combat lockdown events to prevent taint
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_REGEN_DISABLED") -- Entering combat
frame:RegisterEvent("PLAYER_REGEN_ENABLED")  -- Leaving combat
if FluxBlizzardMeter:IsSupportedClient() then
    frame:RegisterEvent("EDIT_MODE_LAYOUTS_UPDATED")
    if getRestrictionState and combatRestriction ~= nil and inactiveRestriction ~= nil then
        frame:RegisterEvent("ADDON_RESTRICTION_STATE_CHANGED")
    end
end

frame:SetScript("OnEvent", function(self, event, restrictionType, restrictionState)
    if event == "EDIT_MODE_LAYOUTS_UPDATED" then
        RequestGeometryRepair()
    elseif event == "PLAYER_REGEN_DISABLED" then
        -- Entering combat - don't allow embedding changes
        -- This prevents taint issues
    elseif event == "PLAYER_REGEN_ENABLED" or (event == "ADDON_RESTRICTION_STATE_CHANGED"
        and restrictionType == combatRestriction and restrictionState == inactiveRestriction) then
        if IsNativeMeterRestricted() then return end
        if pendingCleanup then FluxBlizzardMeter:Cleanup() end
        if pendingNativeEnable then
            pendingNativeEnable = false
            EnsureNativeEnabled()
            if isEmbedded then FluxBlizzardMeter:Show() end
        end
        local embed = pendingEmbed
        pendingEmbed = nil
        if embed then FluxBlizzardMeter:Embed(embed.parent, embed.layout) end
        if pendingRootShow then
            local dmFrame = GetDamageMeterFrame()
            if dmFrame then ShowEmbeddedRoot(dmFrame) end
        end
        if pendingStartup and StartStartupEmbed then StartStartupEmbed() end
        if geometryPending then RequestGeometryRepair() end
        if FluxMeterSkin and FluxMeterSkin.RefreshHeaderControls then FluxMeterSkin:RefreshHeaderControls() end

    end
end)

-- ---------------------------------------------------------------------------
-- STARTUP EMBEDDING (handles login/reload with Meter tab active)
-- ---------------------------------------------------------------------------

-- Retry embedding on startup
local function TryStartupEmbed(attempt, generation)
    if generation ~= startupGeneration then return end
    startupTimer = nil
    if not FluxWindowFrame or not FluxWindowFrame.GetActiveTab
        or FluxWindowFrame:GetActiveTab() ~= "Meter" then return end
    if IsNativeMeterRestricted() then
        pendingStartup = true
        return
    end
    attempt = attempt or 1
    local maxAttempts = 20 -- Try for up to 4 seconds (20 * 0.2s)
    
    -- Enable the supported feature before checking its native UI readiness.
    EnsureNativeEnabled()
    -- Use the meter only if Blizzard already loaded it.
    LoadDamageMeterAddon()
    
    -- Check if meter is ready (IsMeterReady also calls LoadDamageMeterAddon, but we call it explicitly first)
    if IsMeterReady() then
        -- Meter is ready, try to embed
        if FluxWindowFrame and FluxWindowFrame.frame and FluxWindowFrame.frame.Content then
            local layoutConfig = FluxWindowFrame.GetMeterLayoutConfig and FluxWindowFrame:GetMeterLayoutConfig()
            local success = FluxBlizzardMeter:Embed(FluxWindowFrame.frame.Content, layoutConfig)
            if success then
                -- Success! Stop retrying
                return
            end
        end
    end
    
    -- Not ready yet or embed failed, retry
    if attempt < maxAttempts then
        local function Retry() TryStartupEmbed(attempt + 1, generation) end
        if C_Timer.NewTimer then startupTimer = C_Timer.NewTimer(0.2, Retry)
        else C_Timer.After(0.2, Retry) end
    end
end

StartStartupEmbed = function()
    CancelStartupEmbed()
    TryStartupEmbed(1, startupGeneration)
end

-- Startup embedding frame (handles login/reload with Meter tab active)
local startupFrame = CreateFrame("Frame")
startupFrame:RegisterEvent("ADDON_LOADED")
startupFrame:RegisterEvent("VARIABLES_LOADED")
startupFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
startupFrame:RegisterEvent("PLAYER_LOGOUT")

startupFrame:SetScript("OnEvent", function(self, event, arg1)
    if event == "PLAYER_LOGOUT" then
        SaveNativeLayoutForStartup()
        return
    end
    InstallNativeVisibility()
    -- IsAvailable is false when Details is loaded or Blizzard_DamageMeter is absent.
    if not FluxBlizzardMeter:IsAvailable() then
        return
    end

    -- Check if Meter tab was active before logout/reload
    local wasMeterActive = false
    if _FluxUI_CharSavedVars and _FluxUI_CharSavedVars.fluxWindowActiveTab == 2 then
        wasMeterActive = true
    end
    
    -- Meter tab was active, try to embed after initialization
    if event == "ADDON_LOADED" and arg1 == "_FluxUI" then
        -- Try to load addon early, even if tab wasn't active (might be needed later)
        -- Wait for VARIABLES_LOADED before trying to embed
        -- This ensures Blizzard_DamageMeter is fully initialized
    elseif event == "ADDON_LOADED" and arg1 == "Blizzard_DamageMeter" then
        if wasMeterActive then StartStartupEmbed() end
    elseif event == "VARIABLES_LOADED" then
        -- Variables loaded, try to embed now (if tab was active)
        if wasMeterActive then
            StartStartupEmbed()
        end
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- Final attempt after entering world (if tab was active)
        if wasMeterActive then
            StartStartupEmbed()
        end
    end
    -- Settle after native layout/position restoration in the same world-entry pass,
    -- including engine updates that do not call the Lua widget-method fields.
    if event == "PLAYER_ENTERING_WORLD" then RequestGeometryRepair() end
end)

-- Debug command for testing
SLASH_FLUXBLIZZMETER1 = "/fluxblizzmeter"
SLASH_FLUXBLIZZMETER2 = "/fbm"
SlashCmdList["FLUXBLIZZMETER"] = function(msg)
    if msg == "status" then
        local status = FluxBlizzardMeter:GetLayoutStatus()
        if status.configurationRequired then
            local labels = {}
            for _, meterType in ipairs(status.missingTypes) do
                local slot = { kind = "blizzard", damageMeterType = meterType }
                labels[#labels + 1] = FluxMeterLayout and FluxMeterLayout.SlotShortLabel
                    and FluxMeterLayout.SlotShortLabel(slot) or tostring(meterType)
            end
            print("|cff00ffff[FluxUI]|r Requested views needing native setup: " .. table.concat(labels, ", ") .. ".")
            if status.setupOnStartup then
                print("  " .. PendingSetupInstructions(false))
            else
                if status.missingNativeWindows > 0 then print("  " .. NewWindowInstructions()) end
                print("  Choose the requested types in the Blizzard meter title menus.")
            end
        else
            print("|cff00ffff[FluxUI]|r Displayed meter windows are configured.")
        end
        for _, choice in ipairs(status.sessionChoices) do
            local label = "Native pane " .. choice.pane
            if choice.damageMeterType ~= nil then
                local slot = { kind = "blizzard", damageMeterType = choice.damageMeterType }
                label = FluxMeterLayout and FluxMeterLayout.SlotShortLabel
                    and FluxMeterLayout.SlotShortLabel(slot) or label
            end
            print("  " .. label .. ": " .. choice.selection)
        end
        if status.perFightSetupRequired then
            -- Native Current rolls over each fight without erasing Overall/history.
            -- Its own menu must select it; addon-issued Lua setters taint refreshes.
            print("  To track each fight, select Current in Blizzard's session menu. Automatic Reset applies to new instances.")
        end
        print("  Row size, spacing, class colors, icons and combat-session choices use Blizzard's settings.")
    elseif msg == "currenttest" then
        PrintCurrentSelectionTest(FluxBlizzardMeter:TestCurrentSelection())
    elseif msg == "currentteststatus" then
        PrintCurrentSelectionTest(FluxBlizzardMeter:GetCurrentSelectionTestStatus())
    elseif msg == "callcontext" then
        local boundary = FluxBlizzardMeter:GetCallBoundaryStatus()
        if boundary.available then
            print("  Scratch taint probe: rawset secure=" .. tostring(boundary.rawsetSecure)
                .. "; direct secure=" .. tostring(boundary.directSecure)
                .. "; boundary secure=" .. tostring(boundary.boundarySecure)
                .. "; boundary wrote=" .. tostring(boundary.boundaryWritten) .. ".")
            if boundary.luaFunctionSecure == true then
                print("  Blizzard Lua scratch control: direct secure=" .. tostring(boundary.luaDirectSecure)
                    .. "; boundary secure=" .. tostring(boundary.luaBoundarySecure)
                    .. "; boundary wrote=" .. tostring(boundary.luaBoundaryWritten) .. ".")
            else print("  Blizzard Lua scratch control unavailable.") end
            print("  Native session setter metadata: " .. tostring(boundary.nativeMethodSecure))
            for _, pane in ipairs(boundary.nativePanes) do
                print("  Native pane " .. pane.pane .. " metadata: session secure=" .. tostring(pane.sessionSecure)
                    .. "; type secure=" .. tostring(pane.typeSecure) .. ".")
            end
            print("  This checks local scratch fields only; it does not certify native meter configuration.")
        else
            print("  Scratch taint probe unavailable; native meter configuration is unchanged.")
        end
    elseif msg == "available" then
        local available = FluxBlizzardMeter:IsAvailable()
        print("|cff00ffff[FluxBlizzardMeter]|r Available: " .. tostring(available))
        print("  SupportedClient: " .. tostring(FluxBlizzardMeter:IsSupportedClient()))
        if FluxMeterLayout and FluxMeterLayout.GetMeterBackend then
            print("  GetMeterBackend: " .. tostring(FluxMeterLayout.GetMeterBackend()))
        end
        local exists
        if C_AddOns and C_AddOns.DoesAddOnExist then
            exists = C_AddOns.DoesAddOnExist("Blizzard_DamageMeter")
        end
        print("  Blizzard_DamageMeter exists: " .. tostring(exists))
        print("  DamageMeter frame: " .. tostring(_G.DamageMeter ~= nil))
        print("  Details loaded: " .. tostring(IsDetailsAddonLoaded()))
        print("  C_DamageMeter: " .. tostring(C_DamageMeter ~= nil))
        if C_DamageMeter and C_DamageMeter.IsDamageMeterAvailable then
            local isAvail, reason = C_DamageMeter.IsDamageMeterAvailable()
            print("  IsDamageMeterAvailable: " .. tostring(isAvail))
            if reason then
                print("  Reason: " .. tostring(reason))
            end
        end
    elseif msg == "embed" then
        if FluxWindowFrame and FluxWindowFrame.frame and FluxWindowFrame.frame.Content then
            local layoutConfig = FluxWindowFrame.GetMeterLayoutConfig and FluxWindowFrame:GetMeterLayoutConfig()
            local success = FluxBlizzardMeter:Embed(FluxWindowFrame.frame.Content, layoutConfig)
            print("|cff00ffff[FluxBlizzardMeter]|r Embed: " .. tostring(success))
        else
            print("|cff00ffff[FluxBlizzardMeter]|r FluxWindowFrame not available")
        end
    elseif msg == "hide" then
        FluxBlizzardMeter:Hide()
        print("|cff00ffff[FluxBlizzardMeter]|r Hidden")
    elseif msg == "show" then
        FluxBlizzardMeter:Show()
        print("|cff00ffff[FluxBlizzardMeter]|r Shown")
    elseif msg == "cleanup" then
        FluxBlizzardMeter:Cleanup()
        print("|cff00ffff[FluxBlizzardMeter]|r Cleaned up")
    elseif msg == "api" then
        LoadDamageMeterAddon()
        local dm = _G["DamageMeter"]
        if not dm then
            print("|cff00ffff[FluxBlizzardMeter]|r api: DamageMeter frame not loaded")
        else
            local mode = "none"
            if dm.GetSessionWindow then mode = "existing native windows" end
            print("|cff00ffff[FluxBlizzardMeter]|r api: " .. mode)
            print("  HasMultiWindowSupport: " .. tostring(dm.GetSessionWindow ~= nil))
            print("  SetupSessionWindow: (windowDataIndex, windowData)")
            print("  MaxSessionWindows: " .. tostring(dm.GetMaxSessionWindowCount and dm:GetMaxSessionWindowCount()))
            print("  CurrentSessionWindows: " .. tostring(dm.GetCurrentSessionWindowCount and dm:GetCurrentSessionWindowCount()))
            local T = Enum and Enum.DamageMeterType
            if T then
                print("  DamageMeterType.EnemyDamageTaken: " .. tostring(T.EnemyDamageTaken)
                    .. " Deaths: " .. tostring(T.Deaths))
            end
        end
    else
        print("|cff00ffff[FluxBlizzardMeter]|r Commands:")
        print("  /fbm available - Check if damage meter is available")
        print("  /fbm callcontext - Inspect scratch-call and native configuration metadata without changing meter settings")
        print("  /fbm currenttest - Report native Current-selection support without changing settings")
        print("  /fbm currentteststatus - Report native Current-selection support without changing settings")
        print("  /fbm api - Show which Blizzard multi-window API is in use")
        print("  /fbm embed - Embed into FluxWindowFrame")
        print("  /fbm hide - Hide the meter")
        print("  /fbm show - Show the meter")
        print("  /fbm cleanup - Clean up and reset")
    end
end

