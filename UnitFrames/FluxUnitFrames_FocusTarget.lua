-- UnitFrames/FluxUnitFrames_FocusTarget.lua
-- Focus target-of-target: HP bar + atlas border only (matches focus bar width & health height)
local addonName, ns = ...
local UF = ns.UnitFrames
local function PublicNumber(value)
    local api = ns.API
    if api and api.IsSecretValue and api.IsSecretValue(value) then return nil end
    return type(value) == "number" and value == value and value or nil
end

-- Fallback if FocusFrame is not ready yet (matches FluxUnitFrames_Focus defaults).
local FOCUS_STYLE_WIDTH = 119
local FOCUS_STYLE_TOTAL_HEIGHT = 50
-- Nudge focus target upward vs focus BOTTOMLEFT (positive = up on screen)
local FOCUS_TARGET_ANCHOR_Y = 6

--- Full visual width of focus: bar column + portrait (same as outerBorder / atlas combined width).
local function GetFocusFullVisualWidth(ff)
    if not ff then return FOCUS_STYLE_WIDTH end
    if ff.outerBorderFrame and ff.outerBorderFrame.GetWidth then
        local ow = PublicNumber(ff.outerBorderFrame:GetWidth())
        if ow and ow > 1 then
            return ow
        end
    end
    local tw, ph
    if UF.GetFramePublicDimensions then tw, ph = UF.GetFramePublicDimensions(ff) end
    tw = tw or PublicNumber(ff:GetWidth()) or FOCUS_STYLE_WIDTH
    if ff.PortraitFrame and ff.PortraitFrame:IsShown() then
        ph = ph or PublicNumber(ff:GetHeight()) or FOCUS_STYLE_TOTAL_HEIGHT
        return tw + ph + 2 -- portrait square + gap (matches UpdateOuterBorder combinedWidth)
    end
    return tw
end

local function MatchFocusBarMetrics(frame)
    if InCombatLockdown() then
        UF.DeferProtected("focustarget.metrics", function() FluxUnitFrames_MatchFocusTargetToFocus() end)
        return
    end
    local ff = ns.FocusFrame
    if not ff or not ff.GetWidth or not ff.GetHeight then return end
    if ff._fluxCompactFocus then
        if not InCombatLockdown() then
            local db = FluxOptions and FluxOptions.GetRaidFrameDB and FluxOptions:GetRaidFrameDB() or {}
            local height
            if UF.GetFramePublicDimensions then local ignored; ignored, height = UF.GetFramePublicDimensions(ff) end
            height = PublicNumber(height) or PublicNumber(ff:GetHeight()) or 85
            local width = tonumber(db.partyTargetWidth) or 30
            frame._fluxLayoutBaseWidth = width
            height = height + (ff.outerBorderPadding or 36)
            if UF.RecordFrameDimensions then UF.RecordFrameDimensions(frame, width, height) end
            frame:SetSize(width, height)
        end
        if frame.UpdatePartition then frame:UpdatePartition() end
        return
    end
    local w = GetFocusFullVisualWidth(ff)
    local fh, ignoredWidth
    if UF.GetFramePublicDimensions then ignoredWidth, fh = UF.GetFramePublicDimensions(ff) end
    fh = fh or PublicNumber(ff:GetHeight()) or FOCUS_STYLE_TOTAL_HEIGHT
    local h = UF.GetFluxStylePartitionHealthHeight(fh, "focus") + 4 -- 2 top + 2 bottom border insets (CreateBaseFrame borderInsetY=2)
    if not InCombatLockdown() then
        if UF.RecordFrameDimensions then UF.RecordFrameDimensions(frame, w, h) end
        frame:SetSize(w, h)
    end
    if frame.UpdatePartition then
        frame:UpdatePartition()
    end
end

local function AnchorFocusTarget(frame, focus)
    frame:ClearAllPoints()
    if focus._fluxCompactFocus then
        frame:SetPoint("TOPLEFT", focus.outerBorderFrame, "TOPRIGHT", 0, 0)
    else frame:SetPoint("TOPLEFT", focus, "BOTTOMLEFT", 0, FOCUS_TARGET_ANCHOR_Y) end
end

local function RegisterFocusTargetUnitEvent(frame, event, unit)
    local ok, registered = pcall(frame.RegisterUnitEvent, frame, event, unit)
    if not ok or registered ~= true then
        frame:RegisterEvent(event)
    end
end

local ftInitialized = false

local function InitializeFocusTargetFrame()
    if ftInitialized then
        return
    end
    if FLUX_API and FLUX_API.RefreshFocusUnitCapability then
        FLUX_API.RefreshFocusUnitCapability()
    end
    if not FLUX_API or not FLUX_API.hasFocusUnit then
        return
    end
    if FluxUnitFrames_ShouldUseFlux and not FluxUnitFrames_ShouldUseFlux("focustarget") then
        ftInitialized = true
        return
    end
    if not ns.FocusFrame then
        return
    end

    local healthPix = UF.GetFluxStylePartitionHealthHeight(FOCUS_STYLE_TOTAL_HEIGHT, "focus")
    local frameHeight = healthPix + 4 -- 2px top + 2px bottom inside Border shell (matches UpdateFramePartition _fluxHealthBarOnly)

    local frame = UF.CreateBaseFrame("focustarget", UIParent, FOCUS_STYLE_WIDTH, frameHeight, 2) -- sized before Focus may exist; MatchFocusBarMetrics fixes
    frame._fluxHealthBarOnly = true
    frame._fluxVerticalFocusTarget = ns.FocusFrame._fluxCompactFocus or nil
    if frame._fluxVerticalFocusTarget then
        local partition = frame.UpdatePartition
        frame.UpdatePartition = function(self, ...)
            if InCombatLockdown() then
                UF.DeferProtected("focustarget.partition", function() self:UpdatePartition() end)
                return
            end
            if partition then return partition(self, ...) end
        end
    end
    frame.barAreaLeft = 2
    frame.barAreaRight = -2
    frame.portraitPosition = nil

    -- No outer-border chrome; main SecureUnitButton must receive clicks
    frame:EnableMouse(true)
    frame:SetMouseClickEnabled(true)

    if not InCombatLockdown() then
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", UIParent, "CENTER", 200, 0)
    end

    UF.CreateHealthBar(frame)
    if frame._fluxVerticalFocusTarget then
        UF.ConfigureVerticalTargetHealth(frame, frame.Health)
    end
    UF.CreatePowerBar(frame)
    if frame.Power then
        frame.Power:Hide()
    end

    if ns.HealthLossOverlay and ns.HealthLossOverlay.Initialize then
        ns.HealthLossOverlay.Initialize(frame)
    end
    if ns.PowerCostOverlay and ns.PowerCostOverlay.Initialize then
        ns.PowerCostOverlay.Initialize(frame)
    end

    if not frame._fluxVerticalFocusTarget then UF.CreateAtlasBorder(frame, 2) end -- match tight base frame border; avoids gap under HP bar vs atlas

    -- Action-bar style mouseover ring; uniform inset inside Border shell (above health fill)
    frame.mouseoverHighlight = UF.CreateMouseoverHighlight(frame, { left = 3, top = 3, right = 3, bottom = 3, outH = 0, outV = 0 }, 11)

    local function UpdatePosition()
        MatchFocusBarMetrics(frame)
        local ff = ns.FocusFrame
        if ff and not InCombatLockdown() then
            frame:ClearAllPoints()
            -- Full width aligns with focus outer edge; sit slightly under bar column, nudged up
            AnchorFocusTarget(frame, ff)
            return true
        end
        return false
    end

    if frame.UpdatePartition then
        frame:UpdatePartition()
    end

    UpdatePosition()
    C_Timer.After(0, function() MatchFocusBarMetrics(frame) end)
    C_Timer.After(0.5, UpdatePosition)
    C_Timer.After(1.0, UpdatePosition)
    C_Timer.After(2.0, UpdatePosition)

    UF.UpdateHealth(frame, "focustarget")
    if frame.UpdatePartition then frame:UpdatePartition() end

    frame:RegisterUnitEvent("UNIT_CONNECTION", "focustarget")
    frame:RegisterUnitEvent("UNIT_FLAGS", "focustarget")
    frame:RegisterEvent("PLAYER_FOCUS_CHANGED")
    RegisterFocusTargetUnitEvent(frame, "UNIT_TARGET", "focus")
    RegisterFocusTargetUnitEvent(frame, "UNIT_NAME_UPDATE", "focustarget")

    frame:SetScript("OnEvent", function(self, event, unit)
        if event == "PLAYER_FOCUS_CHANGED"
            or (event == "UNIT_TARGET" and unit == "focus")
            or (event == "UNIT_NAME_UPDATE" and unit == "focustarget") then
            if event == "PLAYER_FOCUS_CHANGED" or event == "UNIT_TARGET" then UF.ResetVerticalTargetHealth(self) end
            UpdatePosition()
            UF.UpdateHealth(self, "focustarget")
            if self.UpdatePartition then self:UpdatePartition() end
            if self.UpdateBorderColors then self:UpdateBorderColors() end

            self:RegisterUnitEvent("UNIT_HEALTH", "focustarget")
            self:RegisterUnitEvent("UNIT_MAXHEALTH", "focustarget")
        elseif event == "UNIT_HEALTH" or event == "UNIT_MAXHEALTH" or event == "UNIT_CONNECTION" or event == "UNIT_FLAGS"
            or event == "UNIT_ABSORB_AMOUNT_CHANGED" or event == "UNIT_HEAL_ABSORB_AMOUNT_CHANGED" then
            UF.UpdateHealth(self, "focustarget")
        elseif (event == "PLAYER_FLAGS_CHANGED" or event == "UNIT_FACTION") and unit == "focustarget" then
            UF.UpdateHealth(self, "focustarget")
        end
    end)

    frame:SetScript("OnEnter", function(self)
        if self.mouseoverHighlight and (not FluxUnitFrames_ShouldShowMouseover or FluxUnitFrames_ShouldShowMouseover(self.unit)) then
            self.mouseoverHighlight:Show()
        end
        UF.ShowUnitTooltip(self, "focustarget")
    end)
    frame:SetScript("OnLeave", function(self)
        if self.mouseoverHighlight then
            self.mouseoverHighlight:Hide()
        end
        UF.HideUnitTooltip(self)
    end)

    if FluxUnitFrames_SuppressBlizzardUnitFrame and FluxUnitFrames_ShouldUseFlux("focustarget") then
        FluxUnitFrames_SuppressBlizzardUnitFrame("focustarget")
    elseif FocusFrameToT then
        FocusFrameToT:UnregisterAllEvents()
        if not InCombatLockdown() and FocusFrameToT.SetAlpha then
            FocusFrameToT:SetAlpha(0)
        end
    end

    local blizzardFocusToTHideFrame = CreateFrame("Frame")
    blizzardFocusToTHideFrame:RegisterEvent("PLAYER_FOCUS_CHANGED")
    blizzardFocusToTHideFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
    blizzardFocusToTHideFrame:SetScript("OnEvent", function()
        if InCombatLockdown() then return end
        if FluxUnitFrames_ShouldUseFlux and FluxUnitFrames_ShouldUseFlux("focustarget") then
            if FluxUnitFrames_SuppressBlizzardUnitFrame then
                FluxUnitFrames_SuppressBlizzardUnitFrame("focustarget")
            elseif FocusFrameToT then
                if FocusFrameToT.SetAlpha then
                    FocusFrameToT:SetAlpha(0)
                end
            end
        end
    end)

    ns.FocusTargetFrame = frame
    _G.FluxFocusTargetFrame = frame

    ftInitialized = true
end

function FluxUnitFrames_ApplyRuntimeFocusTarget(wantFlux)
    if not FLUX_API or not FLUX_API.hasFocusUnit then
        return
    end
    if InCombatLockdown() then
        UF.DeferProtected("runtime.focustarget", function()
            FluxUnitFrames_ApplyRuntimeFocusTarget(wantFlux)
        end)
        return
    end

    local fft = _G.FocusFrameToT

    local function suppressBlizzardToT(ff)
        if FluxUnitFrames_SuppressBlizzardUnitFrame then
            FluxUnitFrames_SuppressBlizzardUnitFrame("focustarget")
            return
        end
        if not ff then
            return
        end
        ff:UnregisterAllEvents()
        if not InCombatLockdown() and ff.SetAlpha then
            ff:SetAlpha(0)
        end
    end

    local function restoreBlizzardToT(ff)
        if not ff then
            return
        end
        pcall(function()
            if TargetFrameMixin and TargetFrameMixin.OnLoad and FocusFrame_OpenMenu then
                TargetFrameMixin.OnLoad(ff, "focustarget", FocusFrame_OpenMenu)
            end
        end)
        if not InCombatLockdown() then
            if ff.SetAlpha then
                ff:SetAlpha(1)
            end
            ff:Show()
        end
        if ff.Update then
            pcall(function()
                ff:Update()
            end)
        end
    end

    if wantFlux then
        if fft then
            suppressBlizzardToT(fft)
        end
        if not ns.FocusFrame then
            return
        end
        if not ns.FocusTargetFrame then
            ftInitialized = false
            UF.RunInitializer("focustarget")
        else
            UF.SetFocusUnitWatch(ns.FocusTargetFrame, true)
            if UF.SyncWatchedUnitFrameVisibility then
                UF.SyncWatchedUnitFrameVisibility(ns.FocusTargetFrame)
            else
                ns.FocusTargetFrame:Show()
            end
            if ns.FocusTargetFrame.UpdatePartition then
                ns.FocusTargetFrame:UpdatePartition()
            end
        end
        return
    end

    if ns.FocusTargetFrame then
        UF.SetFocusUnitWatch(ns.FocusTargetFrame, false)
        ns.FocusTargetFrame:Hide()
    end
    if fft then
        restoreBlizzardToT(fft)
    end
end

--- Re-apply focus target-of-target size (from focus) + anchor; used when layout options change.
function FluxUnitFrames_MatchFocusTargetToFocus()
    local frame = ns.FocusTargetFrame
    if not frame then
        return
    end
    MatchFocusBarMetrics(frame)
    local ff = ns.FocusFrame
    if ff and not InCombatLockdown() then
        frame:ClearAllPoints()
        AnchorFocusTarget(frame, ff)
    end
    if frame.UpdatePartition then
        frame:UpdatePartition()
    end
    if frame.UpdateAtlasBorder then
        frame:UpdateAtlasBorder()
    end
end

UF.RegisterInitializer("focustarget", InitializeFocusTargetFrame, function() return ftInitialized end, 63)
