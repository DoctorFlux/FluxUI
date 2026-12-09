-- FluxHUDTooltip.lua
-- Repositions the default GameTooltip to be above FluxWindowFrame
-- Keep native Edit Mode state intact while Flux owns the HUD tooltip position.
-- ---------------------------------------------------------------------------

local addonName, ns = ...

-- Store the reference to our anchor frame
local anchorFrame = nil

local function ReapplyTooltipContainer()
    if GameTooltipDefaultContainer then
        ns.ApplyHUDTooltipPosition(GameTooltipDefaultContainer)
    end
end

-- Function to get the anchor frame (FluxWindowFrame), initializing it if needed
local function GetAnchorFrame()
    if anchorFrame then return anchorFrame end
    
    if FluxWindowFrame then
        anchorFrame = FluxWindowFrame.frame
        if not anchorFrame and FluxWindowFrame.GetFrame and not (InCombatLockdown and InCombatLockdown()) then
            anchorFrame = FluxWindowFrame:GetFrame()
        end
    end
    
    return anchorFrame
end

local function PublicScale(value)
    if issecretvalue and issecretvalue(value) then return nil end
    if type(value) == "number" and value > 0 and value < math.huge then return value end
end

local function HasPublicFlag(frame, method, expected)
    local probe = frame[method]
    if not probe then return true end
    local result = probe(frame)
    return not (issecretvalue and issecretvalue(result)) and result == expected
end

local function CanPosition(frame, asRelativeFrame)
    if not frame or (FluxEditModeBusy and FluxEditModeBusy()) then return false end
    if not HasPublicFlag(frame, "IsForbidden", false)
        or not HasPublicFlag(frame, "IsAnchoringRestricted", false)
        or not HasPublicFlag(frame, "CanChangeProtectedState", true) then return false end
    return not (InCombatLockdown and InCombatLockdown())
        or ((asRelativeFrame or not frame.SetPointBase) and HasPublicFlag(frame, "IsProtected", false))
end

-- SetOwner/default anchoring does not reset a scale left by a previous hover
-- source. Restore the normal UIParent-relative size when taking HUD ownership.
-- Keep an explicitly configured TacoTip scale; never change its saved settings.
local function RestoreTooltipScale(tooltip)
    if tooltip ~= GameTooltip or not tooltip.GetScale or not tooltip.SetScale then return end
    if tooltip.IsForbidden and tooltip:IsForbidden() then return end
    if FluxEditModeBusy and FluxEditModeBusy() then return end
    if tooltip.IsProtected and tooltip:IsProtected() and InCombatLockdown and InCombatLockdown() then return end
    local scale = 1
    local config = _G.TacoTipConfig
    if type(config) == "table" then scale = PublicScale(config.tooltip_scale) or 1 end
    local parent = tooltip.GetParent and tooltip:GetParent()
    if parent and parent ~= UIParent and parent.GetEffectiveScale and UIParent and UIParent.GetEffectiveScale then
        local parentScale = PublicScale(parent:GetEffectiveScale())
        local uiScale = PublicScale(UIParent:GetEffectiveScale())
        if not parentScale or not uiScale then return end
        scale = PublicScale(scale * uiScale / parentScale)
        if not scale then return end
    end
    local current = PublicScale(tooltip:GetScale())
    if current and math.abs(current - scale) > 0.0001 then tooltip:SetScale(scale) end
end

local function PlaceAboveWindow(tooltip, frame)
    RestoreTooltipScale(tooltip)
    -- The saved widget methods avoid updating Edit Mode's snapping metadata.
    local clear = tooltip.ClearAllPointsBase or tooltip.ClearAllPoints
    local point = tooltip.SetPointBase or tooltip.SetPoint
    clear(tooltip)
    point(tooltip, "BOTTOMLEFT", frame, "TOPLEFT", 0, 30)
    return true
end

--- Position an explicit Flux tooltip or Blizzard's default tooltip container.
function ns.ApplyHUDTooltipPosition(tooltip)
    local t = tooltip or GameTooltipDefaultContainer or GameTooltip
    if not t then return false end
    if FluxEditModeBusy and FluxEditModeBusy() then
        if t == GameTooltipDefaultContainer and FluxAfterEditMode then
            FluxAfterEditMode(ReapplyTooltipContainer, "hud.tooltip.position")
        end
        return false
    end
    if t.SetPointBase and InCombatLockdown and InCombatLockdown() then
        local combat = ns.Flux and ns.Flux.Combat
        if combat and combat.Defer then combat.Defer("hud.tooltip.position", ReapplyTooltipContainer) end
        return false
    end
    if not CanPosition(t) then return false end
    local frame = GetAnchorFrame()
    if not CanPosition(frame, true) then return false end
    return PlaceAboveWindow(t, frame)
end

--- SetOwner(owner) for hide-on-leave / IsOwned, then place like the HUD tooltip.
--- An explicit Flux hover needs its own anchor after SetOwner(ANCHOR_NONE).
--- @return boolean true if HUD position was applied to the tooltip
function ns.SetHUDTooltipOwner(tooltip, owner)
    local t = tooltip or GameTooltip
    if not owner or not CanPosition(t) then return false end
    local frame = GetAnchorFrame()
    if not CanPosition(frame, true) then return false end
    t:SetOwner(owner, "ANCHOR_NONE")
    -- Sync container so UberTooltips / default-anchor paths stay consistent.
    if GameTooltipDefaultContainer and t ~= GameTooltipDefaultContainer then
        ns.ApplyHUDTooltipPosition(GameTooltipDefaultContainer)
    end
    return PlaceAboveWindow(t, frame)
end

-- LibActionButton and other non-ns chunks resolve via globals.
_G.FluxApplyHUDTooltipPosition = ns.ApplyHUDTooltipPosition
_G.FluxSetHUDTooltipOwner = ns.SetHUDTooltipOwner

local pendingWorldTooltip, pendingCursor, worldMoveQueued
local hookedTooltip

local function ApplyWorldPosition()
    local tooltip, cursor = pendingWorldTooltip, pendingCursor
    pendingWorldTooltip, pendingCursor, worldMoveQueued = nil, nil, false
    if not tooltip or tooltip ~= GameTooltip or not CanPosition(tooltip)
        or not tooltip.IsShown or not HasPublicFlag(tooltip, "IsShown", true) then return end
    local frame = GetAnchorFrame()
    if not CanPosition(frame, true) then return end
    if cursor then
        if not tooltip.SetAnchorType then return end
        tooltip:SetAnchorType("ANCHOR_NONE", 0, 0)
    end
    PlaceAboveWindow(tooltip, frame)
end

local function QueueWorldPosition(tooltip, cursor, expectedOwner)
    if tooltip.GetOwner then
        local owner = tooltip:GetOwner()
        if (issecretvalue and issecretvalue(owner)) or owner ~= expectedOwner then
            pendingWorldTooltip = nil
            return
        end
    end
    pendingWorldTooltip, pendingCursor = tooltip, cursor
    if worldMoveQueued then return end
    worldMoveQueued = true
    C_Timer.After(0, ApplyWorldPosition)
end

local function CancelWorldPosition()
    pendingWorldTooltip = nil
end

local function InstallWorldHooks()
    local tooltip = GameTooltip
    if hookedTooltip or not tooltip or not hooksecurefunc or not (C_Timer and C_Timer.After) then return end
    local mode = Enum and Enum.WorldCursorAnchorType
    local modern = tooltip.SetWorldCursor and mode
    if not modern and not GameTooltip_SetDefaultAnchor then return end
    hookedTooltip = tooltip
    -- A subsequent hover may reuse GameTooltip before the queued move runs.
    hooksecurefunc(tooltip, "SetOwner", CancelWorldPosition)
    if tooltip.HookScript then tooltip:HookScript("OnHide", CancelWorldPosition) end
    if modern then
        -- Queue only geometry after the native method has rendered its data.
        hooksecurefunc(tooltip, "SetWorldCursor", function(tip, anchorType, parent)
            if issecretvalue and (issecretvalue(anchorType) or issecretvalue(parent)) then CancelWorldPosition(); return end
            if anchorType == mode.Default or anchorType == mode.Cursor or anchorType == mode.Nameplate then
                local cursor = anchorType == mode.Cursor
                QueueWorldPosition(tip, cursor, cursor and UIParent or parent or UIParent)
            else
                CancelWorldPosition()
            end
        end)
    else
        -- The Classic world renderer supplies the owner before filling its data.
        hooksecurefunc("GameTooltip_SetDefaultAnchor", function(tip, owner)
            if tip ~= tooltip or (issecretvalue and issecretvalue(owner)) then return end
            if owner == UIParent or owner == WorldFrame or owner == nil then
                QueueWorldPosition(tip, false, owner)
            end
        end)
    end
end
InstallWorldHooks()

-- ---------------------------------------------------------------------------
-- 2. Edit Mode & Initialization (On LOGIN)
-- ---------------------------------------------------------------------------

local function SetupEditModeOverride()
    local tooltipFrame = GameTooltipDefaultContainer
    if not tooltipFrame then return end

    if FLUX_API and FLUX_API.hasEditMode then
        -- Reapply after the complete native save/close pass, including dialogs.
        -- Never change native movable, user-placed, event or layout metadata.
        if EventRegistry and EventRegistry.RegisterCallback then
            local function Reapply()
                if FluxAfterEditMode then
                    FluxAfterEditMode(ReapplyTooltipContainer, "hud.tooltip.position")
                elseif C_Timer and C_Timer.After then
                    C_Timer.After(0, ReapplyTooltipContainer)
                end
            end
            EventRegistry:RegisterCallback("EditMode.Exit", Reapply)
        end
    end
    
    -- Initial application
    ns.ApplyHUDTooltipPosition(tooltipFrame)
end

-- Startup event
local startupFrame = CreateFrame("Frame")
startupFrame:RegisterEvent("PLAYER_LOGIN")
startupFrame:SetScript("OnEvent", function()
    InstallWorldHooks()
    GetAnchorFrame()
    
    -- Setup Edit Mode overrides
    SetupEditModeOverride()
    
    -- Re-apply one more time after a short delay to fight other addons
    if GameTooltipDefaultContainer then C_Timer.After(2, ReapplyTooltipContainer) end
end)

