-- UnitFrames/FluxPowerCostOverlay.lua
-- Cast-cost segment (ManaCostPredictionBar) and BuilderSpender spend/gain flash.
-- HUD clients also support the native-value ghost path for restricted costs.
local addonName, ns = ...
ns.PowerCostOverlay = ns.PowerCostOverlay or {}
local PCO = ns.PowerCostOverlay
local API = ns.API
local UF = ns.UnitFrames

local TEXTURE_BAR = "Interface\\TargetingFrame\\UI-StatusBar"
local TEXTURE_GLOW = "Interface\\TargetingFrame\\UI-StatusBar-Glow"
local LOSS_TIME_END = 0.6
local LOSS_GLOW_FADE = 0.25
local LOSS_BAR_FADE = 0.4
local GAIN_TIME_END = 0.5
local PrepareBar, QueuePreparation

local function InCombat()
    return InCombatLockdown and InCombatLockdown()
end

local function UsesHud()
    return UF and UF.UsesHudUnitBars and UF.UsesHudUnitBars()
end

local function IsSecretValue(value)
    return API and API.IsSecretValue and API.IsSecretValue(value)
end

local function CanRead(value)
    if IsSecretValue(value) then return false end
    return not (API and API.CanAccessValue) or API.CanAccessValue(value)
end

local function ReadableNumber(value)
    if not CanRead(value) or type(value) ~= "number" then return nil end
    if value ~= value or value <= -math.huge or value >= math.huge then return nil end
    return value
end

local function ReadableGUID(unit)
    local guid = unit and UnitGUID and UnitGUID(unit)
    if not CanRead(guid) or type(guid) ~= "string" then return nil end
    return guid
end

local function CastMatchesUnit(bar, unit, guid)
    local cached = bar._fluxCastUnitGUID
    if not CanRead(cached) then return false end
    if guid and cached then return cached == guid end
    -- Unit-identity events clear this token before restoring a new cast.
    return bar._fluxCastUnit == unit
end

local _issecrettable = issecrettable

local function CostTableLength(t)
    return #t
end

local function SafeCostTableLength(t)
    if not t then return 0 end
    if _issecrettable and _issecrettable(t) then return 0 end
    if API.CanAccessValue and not API.CanAccessValue(t) then return 0 end
    local ok, n = pcall(CostTableLength, t)
    return ok and n or 0
end

local function SafeNumber(value)
    if not CanRead(value) then return 0 end
    return API.SafeGetNumber(value, 0)
end

local function TryLayoutWidth(region)
    if not region or not region.GetWidth then return nil end
    local w = ReadableNumber(region:GetWidth())
    if w and w > 0 then
        return math.min(w, 100000)
    end
    return nil
end

local function TryLayoutHeight(region)
    if not region or not region.GetHeight then return 1 end
    local h = ReadableNumber(region:GetHeight())
    if h and h > 0 then
        return math.max(1, h)
    end
    return 1
end

local function CVarEnabled(name)
    if not GetCVar then return true end
    local raw = GetCVar(name)
    if raw == nil or raw == "" then return true end
    if GetCVarBool then
        return GetCVarBool(name) and true or false
    end
    return raw == "1"
end

local function HasSpellCostAPI()
    return C_Spell and C_Spell.GetSpellPowerCost
end

local function AddZero(value)
    return value + 0
end

local function ReadCostRow(entry, checkAura, matchType, unit)
    if checkAura and not entry.hasRequiredAura then return nil end
    local want = matchType
    if want == nil then
        want = select(1, UnitPowerType(unit))
    end
    if entry.type ~= want then return nil end
    local cost = entry.cost
    if cost == nil then return nil end
    if IsSecretValue(cost) then return cost end
    local n = tonumber(cost)
    if type(n) ~= "number" then
        local ok, added = pcall(AddZero, cost)
        if ok and type(added) == "number" then
            n = added
        end
    end
    if type(n) == "number" and n > 0 then return n end
    return nil
end

local function CostFromTable(spellID, matchType, unit)
    if not HasSpellCostAPI() or not spellID or not unit then return 0 end
    if IsSecretValue(spellID) then return 0 end
    if API.CanAccessValue and not API.CanAccessValue(spellID) then return 0 end

    local ok, costTable = pcall(C_Spell.GetSpellPowerCost, spellID)
    if not ok or not costTable then return 0 end

    local tableLen = SafeCostTableLength(costTable)
    if tableLen == 0 then return 0 end

    local checkAura = tableLen > 1
    for _, entry in next, costTable do
        local okRow, costAmt = pcall(ReadCostRow, entry, checkAura, matchType, unit)
        if okRow and costAmt ~= nil and (IsSecretValue(costAmt) or (type(costAmt) == "number" and costAmt > 0)) then
            return costAmt
        end
    end
    return 0
end

local function GetSpellCost(spellID, unit)
    return CostFromTable(spellID, nil, unit)
end

local function GetSpellCostMana(spellID, unit)
    return CostFromTable(spellID, 0, unit)
end

-- ---------------------------------------------------------------------------
-- Prediction segment
-- ---------------------------------------------------------------------------
function PCO.CreateOverlay(powerBar)
    if not powerBar then return end
    if InCombat() and not powerBar._fluxPowerFeedbackPrepared then
        QueuePreparation(powerBar)
        return powerBar.CostOverlay
    end
    local seg = powerBar.CostOverlay
    if not seg then
        seg = powerBar:CreateTexture(nil, "OVERLAY", nil, 3)
        seg:SetTexture(TEXTURE_BAR)
        seg:SetWidth(1)
        seg:Hide()
        powerBar.CostOverlay = seg
    end
    if not FluxUnitFrames_IsFeatureEnabled or FluxUnitFrames_IsFeatureEnabled("powerCostOverlay") then
        PrepareBar(powerBar)
    end
    return seg
end

function PCO.ApplySegmentArt(bar)
    local seg = bar and bar.CostOverlay
    if not seg or not UF then return end
    local info = bar._fluxPowerInfo
    local atlas = UF.GetPowerStatusAtlas and UF.GetPowerStatusAtlas(info)
    local texture = atlas and UF.GetHudBarTexture and UF.GetHudBarTexture(atlas)
    if texture and texture ~= atlas then
        seg:SetTexture(texture)
        seg:SetTexCoord(0, 1, 0, 1)
    elseif atlas and seg.SetAtlas then
        seg:SetAtlas(atlas)
    else
        seg:SetTexture(TEXTURE_BAR)
    end
    if UF.GetPowerPredictionColor then
        local r, g, b, a = UF.GetPowerPredictionColor(info)
        seg:SetVertexColor(r, g, b, a or 1)
    end
end

function PCO.UpdateOverlayColor(powerBar, r, g, b)
    if not powerBar or not powerBar.CostOverlay then return end
    if r == 0.5 and g == 0.5 and b == 0.5 then
        powerBar.CostOverlay:SetVertexColor(0.5, 0.5, 0.5, 1)
        return
    end
    PCO.ApplySegmentArt(powerBar)
end

local function CostActive(cost)
    if type(cost) == "nil" then return false end
    if IsSecretValue(cost) then return true end
    return type(cost) == "number" and cost > 0
end

local function ImmediateInterp()
    return Enum and Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.Immediate
end

-- Hidden meter turns a secret cost into a pixel width via SetValue, with no Lua math.
local function EnsureCostMeter(bar)
    if bar._fluxCostMeter then return bar._fluxCostMeter end
    if InCombat() then QueuePreparation(bar); return end
    local meter = CreateFrame("StatusBar", nil, bar)
    meter:SetAllPoints(bar)
    meter:SetAlpha(0)
    meter:SetStatusBarTexture(TEXTURE_BAR)
    meter:Show()
    bar._fluxCostMeter = meter
    return meter
end

local function EnsurePowerGhost(bar)
    if bar.PowerGhost then return bar.PowerGhost end
    if InCombat() then QueuePreparation(bar); return end
    local parent = bar:GetParent() or bar
    local ghost = CreateFrame("StatusBar", nil, parent)
    ghost:SetAllPoints(bar)
    ghost:SetFrameLevel(math.max(0, (bar:GetFrameLevel() or 1) - 1))
    ghost:SetAlpha(0)
    ghost:SetStatusBarTexture(TEXTURE_BAR)
    ghost:Show()
    bar.PowerGhost = ghost
    return ghost
end

local function GhostArt(bar)
    if bar._fluxBarAtlas then
        local atlas = bar._fluxBarAtlas
        local resolver = UF.GetHudBarTexture
        local client = ns.Flux and ns.Flux.Client or rawget(_G, "FLUX_API")
        local forever = client and client.isForever
        if CanRead(atlas) and bar._fluxGhostTextureAtlas == atlas and bar._fluxGhostTextureResolver == resolver
            and bar._fluxGhostTextureClient == client and bar._fluxGhostTextureForever == forever then
            return bar._fluxGhostTexturePath, 1, 1, 1
        end
        local path = resolver and resolver(atlas) or atlas
        if CanRead(atlas) and CanRead(path) then
            bar._fluxGhostTextureAtlas, bar._fluxGhostTextureResolver = atlas, resolver
            bar._fluxGhostTextureClient, bar._fluxGhostTextureForever = client, forever
            bar._fluxGhostTexturePath = path
        end
        return path, 1, 1, 1
    else
        local r, g, b = bar:GetStatusBarColor()
        return TEXTURE_BAR, r or 1, g or 1, b or 1
    end
end

local function PublicArt(path, r, g, b)
    return CanRead(path) and ReadableNumber(r) ~= nil and ReadableNumber(g) ~= nil and ReadableNumber(b) ~= nil
end

local function GhostUnchanged(bar)
    local ghost = bar.PowerGhost
    if not ghost or not ghost._fluxGhostCommitted then return false end
    local value, maximum = ReadableNumber(bar._fluxGhostValue), ReadableNumber(bar._fluxGhostMax)
    if value == nil or maximum == nil then return false end
    local path, r, g, b = GhostArt(bar)
    return PublicArt(path, r, g, b) and ghost._fluxGhostValue == value and ghost._fluxGhostMaximum == maximum
        and ghost._fluxGhostPath == path and ghost._fluxGhostR == r and ghost._fluxGhostG == g and ghost._fluxGhostB == b
end

local function CommitPowerGhost(bar)
    local ghost = EnsurePowerGhost(bar)
    if not ghost then return false end
    local value = bar._fluxGhostValue
    local maxValue = bar._fluxGhostMax
    if type(value) == "nil" or type(maxValue) == "nil" then return false end
    if GhostUnchanged(bar) then return true end
    local path, r, g, b = GhostArt(bar)
    local textured = ghost:SetStatusBarTexture(path)
    ghost:SetStatusBarColor(r, g, b)
    local sized = pcall(ghost.SetMinMaxValues, ghost, 0, maxValue)
    local interp = ImmediateInterp()
    local applied
    if interp then
        applied = pcall(ghost.SetValue, ghost, value, interp)
    end
    if not applied then applied = pcall(ghost.SetValue, ghost, value) end
    if textured == true and sized and applied and ReadableNumber(value) ~= nil and ReadableNumber(maxValue) ~= nil and PublicArt(path, r, g, b) then
        ghost._fluxGhostCommitted = true
        ghost._fluxGhostValue, ghost._fluxGhostMaximum = value, maxValue
        ghost._fluxGhostPath, ghost._fluxGhostR, ghost._fluxGhostG, ghost._fluxGhostB = path, r, g, b
    else
        ghost._fluxGhostCommitted = nil
    end
    return sized and applied
end

local function HoldGhost(bar)
    bar._fluxGhostHolding = true
    bar._fluxGhostCommitPending = nil
    bar._fluxGhostSeq = (bar._fluxGhostSeq or 0) + 1
    local seq = bar._fluxGhostSeq
    if C_Timer and C_Timer.After then
        C_Timer.After(LOSS_TIME_END, function()
            if bar._fluxGhostSeq ~= seq then return end
            bar._fluxGhostHolding = false
            CommitPowerGhost(bar)
        end)
    else
        bar._fluxGhostHolding = false
        CommitPowerGhost(bar)
    end
end

local function CommitGhostLater(bar)
    if bar._fluxGhostHolding or bar._fluxGhostCommitPending then return end
    bar._fluxGhostSeq = (bar._fluxGhostSeq or 0) + 1
    local seq = bar._fluxGhostSeq
    if C_Timer and C_Timer.After then
        bar._fluxGhostCommitPending = true
        -- One deadline retains the latest values in this frame. Completion
        -- still observes the old ghost before the same next-frame boundary.
        C_Timer.After(0, function()
            if bar._fluxGhostSeq ~= seq then return end
            bar._fluxGhostCommitPending = nil
            if not bar._fluxGhostHolding then CommitPowerGhost(bar) end
        end)
    else
        CommitPowerGhost(bar)
    end
end

local function SyncFeedbackDriver(f)
    local active = f.updatingGain or f.updatingLoss or false
    if not active and not f.secretPlaying then
        -- The prepared Frame stays shown. Replace its old final Hide with
        -- equivalent effective visibility for every owned effect texture.
        if f.GainGlowTexture then f.GainGlowTexture:Hide() end
        if f.LossGlowTexture then f.LossGlowTexture:Hide() end
        if f.BarTexture then f.BarTexture:Hide() end
    end
    if f._fluxReadableDriver == active then return end
    f:SetScript("OnUpdate", active and f._fluxFeedbackOnUpdate or nil)
    f._fluxReadableDriver = active
end

local function StopBarFeedback(bar)
    if not bar then return end
    bar._fluxCastFinish = nil
    bar._fluxGhostHolding = false
    bar._fluxGhostSeq = (bar._fluxGhostSeq or 0) + 1
    bar._fluxGhostCommitPending = nil
    bar._fluxPrevFillW = nil
    local f = bar.FeedbackFrame
    if not f then return end
    f.updatingGain = false
    f.updatingLoss = false
    f.secretPlaying = false
    if f.SecretLossAnim and f.SecretLossAnim.Stop then
        pcall(function() f.SecretLossAnim:Stop() end)
    end
    if f.SecretBarAnim and f.SecretBarAnim.Stop then
        pcall(function() f.SecretBarAnim:Stop() end)
    end
    if f.GainGlowTexture then f.GainGlowTexture:Hide() end
    if f.LossGlowTexture then f.LossGlowTexture:Hide() end
    if f.BarTexture then f.BarTexture:Hide() end
    SyncFeedbackDriver(f)
end

function PCO.ResetIdentityForFrame(frame)
    if not frame then return end
    local function reset(bar)
        if not bar then return end
        StopBarFeedback(bar)
        bar._fluxGhostPrimed = nil
        bar._fluxGhostValue, bar._fluxGhostMax = nil, nil
        bar._fluxFeedbackGUID = nil
        bar._fluxFeedbackUnit = nil
        bar._fluxCastUnitGUID = nil
        bar._fluxCastUnit = nil
    end
    reset(frame.Power)
    reset(frame.AdditionalPower)
end

local function HideSegment(bar)
    if bar and bar.CostOverlay then
        bar.CostOverlay:Hide()
    end
    if bar then
        bar._fluxPredictedCost = nil
        bar._fluxPredictionShortened = false
    end
end

local function ClampCostWidth(bar, fill, width, shortened)
    local bw = TryLayoutWidth(bar)
    local fw = TryLayoutWidth(fill)
    width = ReadableNumber(width)
    if not width or width <= 0 then
        return nil
    end
    local cap = width
    if bw and bw > 0 then
        cap = math.min(cap, bw)
    end
    if shortened then
        if bw and fw and fw >= 0 then
            cap = math.min(cap, math.max(0, bw - fw))
        end
    elseif fw and fw > 0 then
        cap = math.min(cap, fw)
    end
    if cap < 1 then
        return nil
    end
    return cap
end

local function PlaceCostSegment(bar, seg, fill, width)
    local cap = ClampCostWidth(bar, fill, width, bar._fluxPredictionShortened)
    if not cap then
        seg:Hide()
        return
    end
    seg:ClearAllPoints()
    if bar._fluxPredictionShortened then
        seg:SetPoint("TOPLEFT", fill, "TOPRIGHT", 0, 0)
        seg:SetPoint("BOTTOMLEFT", fill, "BOTTOMRIGHT", 0, 0)
    else
        seg:SetPoint("TOPRIGHT", fill, "TOPRIGHT", 0, 0)
        seg:SetPoint("BOTTOMRIGHT", fill, "BOTTOMRIGHT", 0, 0)
    end
    seg:SetWidth(cap)
    seg:Show()
end

function PCO.RefreshPrediction(bar)
    local seg = bar and bar.CostOverlay
    if not seg then return end
    local cost = bar._fluxPredictedCost
    local maxPower = bar._fluxPredictMax
    if not CostActive(cost) or type(maxPower) == "nil" then
        seg:Hide()
        return
    end
    local fill = bar:GetStatusBarTexture()
    if not fill then
        seg:Hide()
        return
    end

    if CanRead(cost) and CanRead(maxPower) then
        local costN = (type(cost) == "number") and cost or SafeNumber(cost)
        local maxN = (type(maxPower) == "number") and maxPower or SafeNumber(maxPower)
        local bw = TryLayoutWidth(bar)
        if not bw or not maxN or maxN <= 0 or not costN or costN <= 0 then
            seg:Hide()
            return
        end
        if not UsesHud() then
            seg:SetTexture(TEXTURE_BAR)
        end
        PCO.ApplySegmentArt(bar)
        if not UsesHud() then
            local r, g, b = bar:GetStatusBarColor()
            r = (type(r) == "number") and r or 0.25
            g = (type(g) == "number") and g or 0.5
            b = (type(b) == "number") and b or 1
            if r > 0.95 and g > 0.95 and b > 0.95 and bar._fluxPowerInfo then
                r = bar._fluxPowerInfo.r or 0.25
                g = bar._fluxPowerInfo.g or 0.5
                b = bar._fluxPowerInfo.b or 1
            end
            seg:SetVertexColor(r * 0.35, g * 0.35, b * 0.35, 1)
        end
        PlaceCostSegment(bar, seg, fill, (costN / maxN) * bw)
        return
    end

    local meter = EnsureCostMeter(bar)
    if not meter then seg:Hide(); return end
    local width
    local sized = pcall(function()
        meter:SetMinMaxValues(0, maxPower)
        local interp = ImmediateInterp()
        if interp then
            meter:SetValue(cost, interp)
        else
            meter:SetValue(cost)
        end
        width = ReadableNumber(meter:GetStatusBarTexture():GetWidth())
    end)
    if not sized or type(width) ~= "number" then
        seg:Hide()
        return
    end
    PCO.ApplySegmentArt(bar)
    PlaceCostSegment(bar, seg, fill, width)
end

-- ---------------------------------------------------------------------------
-- BuilderSpender flash (loss 0.6s, gain 0.5s). 10% threshold is measured in fill width.
-- ---------------------------------------------------------------------------
local function EndFeedbackGain(f)
    f.GainGlowTexture:Hide()
    f.updatingGain = false
    SyncFeedbackDriver(f)
end

local function EndFeedbackLoss(f)
    f.LossGlowTexture:Hide()
    f.BarTexture:Hide()
    f.updatingLoss = false
    SyncFeedbackDriver(f)
end

local function FeedbackOnUpdate(f)
    if f.updatingGain then
        local elapsed = GetTime() - f.animGainStartTime
        if elapsed > GAIN_TIME_END then
            EndFeedbackGain(f)
        else
            local t = elapsed / GAIN_TIME_END
            local current = f.gainOld + (f.gainNew - f.gainOld) * t
            local width = f.gainNew - current
            if width < 0.5 then
                f.GainGlowTexture:Hide()
                f.updatingGain = false
            else
                local barW = math.max(f.barW or 1, 1)
                f.GainGlowTexture:ClearAllPoints()
                f.GainGlowTexture:SetPoint("TOPLEFT", f, "TOPLEFT", current, 0)
                f.GainGlowTexture:SetHeight(f.barH or 1)
                f.GainGlowTexture:SetWidth(width)
                f.GainGlowTexture:SetTexCoord(current / barW, f.gainNew / barW, 0, 1)
                f.GainGlowTexture:Show()
            end
        end
    end
    if f.updatingLoss then
        local elapsed = GetTime() - f.animLossStartTime
        if elapsed > LOSS_TIME_END then
            EndFeedbackLoss(f)
        else
            local glowAlpha
            if elapsed < LOSS_GLOW_FADE then
                glowAlpha = (elapsed / LOSS_GLOW_FADE) * 0.75
            else
                local span = LOSS_TIME_END - LOSS_GLOW_FADE
                glowAlpha = 0.75 * (1 - ((elapsed - LOSS_GLOW_FADE) / span))
            end
            f.LossGlowTexture:SetAlpha(glowAlpha)
            local barAlpha = 1
            if elapsed >= LOSS_BAR_FADE then
                barAlpha = 1 - ((elapsed - LOSS_BAR_FADE) / (LOSS_TIME_END - LOSS_BAR_FADE))
            end
            f.BarTexture:SetAlpha(barAlpha)
        end
    end
    SyncFeedbackDriver(f)
end

local function EnsureFeedback(bar)
    if bar.FeedbackFrame then return bar.FeedbackFrame end
    if InCombat() then QueuePreparation(bar); return end
    local f = CreateFrame("Frame", nil, bar)
    f:SetAllPoints(bar)
    -- Under the amount / percent text (TextOverlay is bar level + 20).
    f:SetFrameLevel(bar:GetFrameLevel() + 4)
    local barTex = f:CreateTexture(nil, "ARTWORK", nil, 0)
    barTex:SetTexture(TEXTURE_BAR)
    barTex:Hide()
    local loss = f:CreateTexture(nil, "ARTWORK", nil, 1)
    loss:SetTexture(TEXTURE_GLOW)
    loss:SetBlendMode("ADD")
    loss:Hide()
    local gain = f:CreateTexture(nil, "ARTWORK", nil, 1)
    gain:SetTexture(TEXTURE_GLOW)
    gain:SetBlendMode("ADD")
    gain:SetAlpha(0.75)
    gain:Hide()
    f.BarTexture = barTex
    f.LossGlowTexture = loss
    f.GainGlowTexture = gain
    f._fluxFeedbackOnUpdate = FeedbackOnUpdate
    f._fluxReadableDriver = false
    f:SetScript("OnUpdate", nil)
    f:Show()
    bar.FeedbackFrame = f
    return f
end

local function SyncFeedbackArt(bar, f)
    if bar._fluxBarAtlas and f.BarTexture.SetAtlas then
        f.BarTexture:SetAtlas(bar._fluxBarAtlas)
        f.BarTexture:SetVertexColor(1, 1, 1, 1)
    else
        f.BarTexture:SetTexture(TEXTURE_BAR)
        local r, g, b = bar:GetStatusBarColor()
        r = SafeNumber(r)
        g = SafeNumber(g)
        b = SafeNumber(b)
        if r == 0 and g == 0 and b == 0 then
            r, g, b = 1, 1, 1
        end
        f.BarTexture:SetVertexColor(r, g, b, 1)
    end
end

local function PlaceSlice(tex, parent, left, width, height, texMin, texMax, alpha)
    tex:ClearAllPoints()
    tex:SetPoint("TOPLEFT", parent, "TOPLEFT", left, 0)
    tex:SetWidth(math.max(width, 0.5))
    tex:SetHeight(height)
    tex:SetTexCoord(texMin, texMax, 0, 1)
    tex:SetAlpha(alpha)
    tex:Show()
end

local function StopSecretGlow(f)
    if not f then return end
    f.secretPlaying = false
    if f.SecretLossAnim and f.SecretLossAnim:IsPlaying() then
        f.SecretLossAnim:Stop()
    end
    if f.SecretBarAnim and f.SecretBarAnim:IsPlaying() then
        f.SecretBarAnim:Stop()
    end
end

local function SecretGlowFinished(f)
    if not f then return end
    if (f.SecretLossAnim and f.SecretLossAnim:IsPlaying()) or (f.SecretBarAnim and f.SecretBarAnim:IsPlaying()) then
        return
    end
    f.secretPlaying = false
    if f.LossGlowTexture then f.LossGlowTexture:Hide() end
    if f.BarTexture then f.BarTexture:Hide() end
    SyncFeedbackDriver(f)
end

local function EnsureSecretAnims(f)
    if f.SecretLossAnim then return end

    local function alpha(group, childKey, fromAlpha, toAlpha, duration, order)
        local anim = group:CreateAnimation("Alpha")
        anim:SetChildKey(childKey)
        anim:SetOrder(order)
        anim:SetDuration(duration)
        anim:SetFromAlpha(fromAlpha)
        anim:SetToAlpha(toAlpha)
        return anim
    end

    local lossAnim = f:CreateAnimationGroup()
    lossAnim:SetToFinalAlpha(true)
    alpha(lossAnim, "LossGlowTexture", 0, 0.75, 0.25, 1)
    alpha(lossAnim, "LossGlowTexture", 0.75, 0, 0.35, 2)
    lossAnim:SetScript("OnFinished", function()
        SecretGlowFinished(f)
    end)
    f.SecretLossAnim = lossAnim

    local barAnim = f:CreateAnimationGroup()
    barAnim:SetToFinalAlpha(true)
    alpha(barAnim, "BarTexture", 1, 1, 0.4, 1)
    alpha(barAnim, "BarTexture", 1, 0, 0.2, 2)
    barAnim:SetScript("OnFinished", function()
        SecretGlowFinished(f)
    end)
    f.SecretBarAnim = barAnim
end

PrepareBar = function(bar)
    if bar._fluxPowerFeedbackPrepared then return true end
    if InCombat() then QueuePreparation(bar); return false end
    EnsurePowerGhost(bar)
    EnsureCostMeter(bar)
    local feedback = EnsureFeedback(bar)
    EnsureSecretAnims(feedback)
    bar._fluxPowerFeedbackPrepared = true
    return true
end

QueuePreparation = function(bar, frame)
    if not bar or not UF or not UF.DeferProtected then return end
    if frame then bar._fluxPreparationInitializeOwner = frame end
    if bar._fluxPreparationPending then return end
    bar._fluxPreparationPending = true
    local seq = bar._fluxPreparationSeq or 0
    -- AdditionalPower is deliberately parented to UIParent. A bar owns its
    -- preparation; only an explicit Initialize request may install a watcher.
    UF.DeferProtected("powercost.prepare." .. tostring(bar), function()
        if (bar._fluxPreparationSeq or 0) ~= seq then return end
        bar._fluxPreparationPending = nil
        local owner = bar._fluxPreparationInitializeOwner
        bar._fluxPreparationInitializeOwner = nil
        if FluxUnitFrames_IsFeatureEnabled and not FluxUnitFrames_IsFeatureEnabled("powerCostOverlay") then return end
        if owner then PCO.Initialize(owner) else PCO.CreateOverlay(bar) end
        if type(bar._fluxGhostValue) ~= "nil" and type(bar._fluxGhostMax) ~= "nil" then
            bar._fluxGhostPrimed = CommitPowerGhost(bar) or nil
            PCO.RefreshPrediction(bar)
        end
    end)
end

local function AnchorSecretSlice(tex, fill, anchor)
    tex:ClearAllPoints()
    tex:SetPoint("TOPLEFT", fill, "TOPRIGHT", 0, 0)
    tex:SetPoint("BOTTOMLEFT", fill, "BOTTOMRIGHT", 0, 0)
    tex:SetPoint("RIGHT", anchor, "RIGHT", 0, 0)
end

local function StartFeedback(bar, oldW, newW, force, unit)
    local bw = TryLayoutWidth(bar)
    if not bw or bw <= 0 then return end
    local delta = math.abs(newW - oldW) / bw
    if delta < 0.004 then return end
    if not force and delta <= 0.1 then return end

    local gaining = newW > oldW
    local MP5 = ns.MP5Overlay
    if gaining and MP5 and MP5.SupportsClient and MP5.SupportsClient() then
        local parent = bar.GetParent and bar:GetParent()
        local powerType = unit and UnitPowerType(unit)
        local additionalMana = parent and parent.AdditionalPower == bar and not bar.isStaggerBar
        if additionalMana or (not IsSecretValue(powerType) and powerType == 0) then
            -- Mana ticks have their own indicator; omit the white gain flash.
            local feedback = bar.FeedbackFrame
            if feedback and feedback.updatingGain then
                EndFeedbackGain(feedback)
                SyncFeedbackDriver(feedback)
            end
            return
        end
    end
    if gaining and not CVarEnabled("showBuilderFeedback") then return end
    if not gaining and not CVarEnabled("showSpenderFeedback") then return end

    local f = EnsureFeedback(bar)
    if not f then return end
    StopSecretGlow(f)
    local height = TryLayoutHeight(bar)
    f.barW = bw
    f.barH = height
    SyncFeedbackArt(bar, f)

    if gaining then
        f.updatingGain = true
        f.gainOld = oldW
        f.gainNew = newW
        f.animGainStartTime = GetTime()
        f.GainGlowTexture:SetAlpha(0.75)
        SyncFeedbackDriver(f)
    else
        local left = newW
        local width = oldW - newW
        if width < 0.5 then return end
        local texMin = math.max(0, newW / bw)
        local texMax = math.min(1, oldW / bw)
        PlaceSlice(f.LossGlowTexture, f, left, width, height, texMin, texMax, 0)
        PlaceSlice(f.BarTexture, f, left, width, height, texMin, texMax, 1)
        f.updatingLoss = true
        f.animLossStartTime = GetTime()
        SyncFeedbackDriver(f)
    end
end

local function ShowSecretSpendBetween(bar)
    if not CVarEnabled("showSpenderFeedback") then return end
    local fill = bar:GetStatusBarTexture()
    local ghost = bar.PowerGhost
    local ghostFill = ghost and ghost:GetStatusBarTexture()
    if not fill or not ghostFill then return end

    local f = EnsureFeedback(bar)
    if not f then return end
    StopSecretGlow(f)
    f.updatingGain = false
    f.updatingLoss = false
    SyncFeedbackArt(bar, f)
    f.LossGlowTexture:SetTexture(TEXTURE_GLOW)
    f.LossGlowTexture:SetBlendMode("ADD")
    -- Spend: current fill is left of the previous fill. A gain collapses this region.
    AnchorSecretSlice(f.LossGlowTexture, fill, ghostFill)
    AnchorSecretSlice(f.BarTexture, fill, ghostFill)
    f.LossGlowTexture:SetAlpha(0)
    f.BarTexture:SetAlpha(1)
    f.LossGlowTexture:Show()
    f.BarTexture:Show()
    f.secretPlaying = true
    SyncFeedbackDriver(f)
    EnsureSecretAnims(f)
    f.SecretLossAnim:Play()
    f.SecretBarAnim:Play()
end

function PCO.AfterPowerApplied(bar, unit, displayValue, maxValue)
    if not bar then return end
    if bar.isStaggerBar then
        if UsesHud() then
            PCO.RefreshPrediction(bar)
        end
        return
    end
    local enabled = not FluxUnitFrames_IsFeatureEnabled or FluxUnitFrames_IsFeatureEnabled("powerCostOverlay")
    if not enabled then
        HideSegment(bar)
        bar._fluxSpendFlashUntil = nil
        return
    end

    local guid = ReadableGUID(unit)
    -- Losing GUID readability is not a unit swap; retain the last plain GUID.
    if unit then
        if not CanRead(bar._fluxFeedbackGUID)
            or (guid and bar._fluxFeedbackGUID and bar._fluxFeedbackGUID ~= guid)
            or (bar._fluxFeedbackUnit and bar._fluxFeedbackUnit ~= unit) then
            bar._fluxFeedbackGUID = guid
            bar._fluxPrevFillW = nil
            bar._fluxGhostPrimed = nil
            local sameCast = CastMatchesUnit(bar, unit, guid)
            local finished = sameCast and bar._fluxCastFinish
            StopBarFeedback(bar)
            if not sameCast then
                bar._fluxCastUnitGUID = nil
                bar._fluxCastUnit = nil
            end
            bar._fluxCastFinish = finished
        end
        if guid then bar._fluxFeedbackGUID = guid end
        bar._fluxFeedbackUnit = unit
    end

    if type(displayValue) ~= "nil" then bar._fluxGhostValue = displayValue end
    if type(maxValue) ~= "nil" then bar._fluxGhostMax = maxValue end

    local castFinish = bar._fluxCastFinish and CastMatchesUnit(bar, unit, guid)
    bar._fluxCastFinish = nil

    if not bar._fluxGhostPrimed then
        bar._fluxGhostPrimed = CommitPowerGhost(bar) or nil
        PCO.RefreshPrediction(bar)
        return
    end

    local fillW
    local fill = bar:GetStatusBarTexture()
    local w = fill and ReadableNumber(fill:GetWidth())
    if w and w >= 0 then
        fillW = w
    end

    local prev = ReadableNumber(bar._fluxPrevFillW)
    bar._fluxPrevFillW = fillW
    local readable = type(prev) == "number" and type(fillW) == "number"
    local bw = readable and TryLayoutWidth(bar) or nil
    local bigChange = bw and bw > 0 and math.abs(fillW - prev) / bw > 0.1

    local watchedUnit = unit == "target" or unit == "targettarget" or unit == "focus" or unit == "focustarget"
    if castFinish then
        -- Finished cast (instant or timed). Flash even if the texture width did not change much.
        if not UsesHud() then
            if readable and math.abs(fillW - prev) > 0.5 then
                StartFeedback(bar, prev, fillW, true, unit)
            end
            CommitGhostLater(bar)
        else
            if bigChange then
                StartFeedback(bar, prev, fillW, nil, unit)
            else
                ShowSecretSpendBetween(bar)
            end
            HoldGhost(bar)
        end
    elseif readable and bigChange and not watchedUnit then
        StartFeedback(bar, prev, fillW, nil, unit)
        CommitGhostLater(bar)
    else
        CommitGhostLater(bar)
    end
    PCO.RefreshPrediction(bar)
end

local function SafeRegisterUnit(watcher, event, unit)
    pcall(function() watcher:RegisterUnitEvent(event, unit) end)
end

function PCO.DisableForFrame(frame)
    if not frame then return end
    if frame.PowerCostWatcher then
        frame.PowerCostWatcher:UnregisterAllEvents()
        frame.PowerCostWatcher:SetScript("OnEvent", nil)
        frame.PowerCostWatcher.unit = nil
        frame.PowerCostWatcher.parentFrame = nil
    end
    PCO.ResetIdentityForFrame(frame)
    local function hideBar(bar)
        if not bar then return end
        bar._fluxPreparationSeq = (bar._fluxPreparationSeq or 0) + 1
        bar._fluxPreparationPending = nil
        bar._fluxPreparationInitializeOwner = nil
        HideSegment(bar)
        -- Invalidate queued ghost commits/holds as well as stopping the visible
        -- animation. Otherwise a callback can show the ghost after disable.
        -- Both helpers are alpha-zero native value meters. Their prepared
        -- protected visibility stays untouched during combat and disable.
    end
    hideBar(frame.Power)
    hideBar(frame.AdditionalPower)
end

local function ReadPendingCastSpell(unit)
    local name, _, _, startTime, endTime, _, _, _, sid = UnitCastingInfo(unit)
    if name and sid and startTime ~= endTime and not IsSecretValue(sid) then
        return sid
    end
    -- Active channels have already paid their startup cost. They are
    -- not pending casts and must not shorten the remaining mana fill.
    -- Empowered charging casts use UnitChannelInfo but pay on release.
    local cname, _, _, cs, ce, _, _, cid, _, stages = UnitChannelInfo(unit)
    if not IsSecretValue(stages) and type(stages) == "number" and stages > 0
        and cname and cid and cs ~= ce and not IsSecretValue(cid) then
        return cid
    end
end

function PCO.Initialize(frame)
    if not frame or not frame.Power or not frame.unit then return end
    local enabled = not FluxUnitFrames_IsFeatureEnabled or FluxUnitFrames_IsFeatureEnabled("powerCostOverlay")
    if not enabled then
        PCO.DisableForFrame(frame)
        return
    end
    if frame.PowerCostWatcher and frame.PowerCostWatcher.unit ~= frame.unit then PCO.ResetIdentityForFrame(frame) end
    if InCombat() and (not frame.Power._fluxPowerFeedbackPrepared
        or (frame.AdditionalPower and not frame.AdditionalPower._fluxPowerFeedbackPrepared)) then
        QueuePreparation(frame.Power, frame)
        return
    end

    PCO.CreateOverlay(frame.Power)
    if frame.AdditionalPower then
        PCO.CreateOverlay(frame.AdditionalPower)
    end

    local unit = frame.unit
    -- Options are reapplied to every existing unit frame. WoW cannot destroy
    -- the old event frame; retain it across rebinds and feature toggles instead
    -- of accumulating unregistered frames for the rest of the session.
    local watcher = frame.PowerCostWatcher
    if not watcher then
        watcher = CreateFrame("Frame")
        frame.PowerCostWatcher = watcher
    else
        watcher:UnregisterAllEvents()
        watcher:SetScript("OnEvent", nil)
    end
    watcher.unit = unit
    watcher.parentFrame = frame

    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_START", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_STOP", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_FAILED", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_INTERRUPTED", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_SUCCEEDED", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_CHANNEL_START", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_CHANNEL_STOP", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_EMPOWER_START", unit)
    SafeRegisterUnit(watcher, "UNIT_SPELLCAST_EMPOWER_STOP", unit)
    SafeRegisterUnit(watcher, "UNIT_POWER_UPDATE", unit)
    SafeRegisterUnit(watcher, "UNIT_DISPLAYPOWER", unit)

    local function CurrentCastSpell(which)
        which = which or unit
        if not which or not UnitExists(which) then return nil end
        local ok, spellID = pcall(ReadPendingCastSpell, which)
        if not ok then return nil end
        return spellID
    end

    local function ApplyCost(spellID, whichFrame, whichUnit)
        whichFrame = whichFrame or frame
        whichUnit = whichUnit or unit
        if not whichFrame then return end
        HideSegment(whichFrame.Power)
        if whichFrame.AdditionalPower then
            HideSegment(whichFrame.AdditionalPower)
        end
        if not spellID then return end

        local cost = GetSpellCost(spellID, whichUnit)
        local target = whichFrame.Power
        local powerType = 0
        pcall(function()
            powerType = select(1, UnitPowerType(whichUnit))
        end)

        -- Extra mana only on the player. Target, target of target, and focus
        -- only preview a cost that matches the bar's own power type.
        if whichUnit == "player" and not CostActive(cost) and powerType ~= 0 then
            local manaCost = GetSpellCostMana(spellID, whichUnit)
            if CostActive(manaCost) and whichFrame.AdditionalPower and not whichFrame.AdditionalPower.isStaggerBar then
                cost = manaCost
                target = whichFrame.AdditionalPower
                powerType = 0
            end
        end

        if not CostActive(cost) or not target or target.isStaggerBar then
            if UF.UpdatePower and whichFrame.Power then UF.UpdatePower(whichFrame, whichUnit) end
            if UF.UpdateAdditionalPower and whichFrame.AdditionalPower then
                UF.UpdateAdditionalPower(whichFrame, whichUnit)
            end
            return
        end

        local maxPower
        if target == whichFrame.AdditionalPower then
            maxPower = API.SafeUnitPowerMax(whichUnit, 0)
        else
            maxPower = API.SafeUnitPowerMax(whichUnit, powerType)
        end
        target._fluxPredictedCost = cost
        target._fluxPredictMax = maxPower
        target._fluxCastUnitGUID = ReadableGUID(whichUnit)
        target._fluxCastUnit = whichUnit
        PCO.ApplySegmentArt(target)

        if UF.UpdatePower and whichFrame.Power then UF.UpdatePower(whichFrame, whichUnit) end
        if UF.UpdateAdditionalPower and whichFrame.AdditionalPower then
            UF.UpdateAdditionalPower(whichFrame, whichUnit)
        end
    end

    local function ClearCost(skipActiveCast)
        local still = not skipActiveCast and CurrentCastSpell(unit)
        if still then
            ApplyCost(still)
            return
        end
        HideSegment(frame.Power)
        if frame.AdditionalPower then
            HideSegment(frame.AdditionalPower)
        end
        if UF.UpdatePower then UF.UpdatePower(frame, unit) end
        if UF.UpdateAdditionalPower then UF.UpdateAdditionalPower(frame, unit) end
    end

    if unit == "target" or unit == "targettarget" then
        watcher:RegisterEvent("PLAYER_TARGET_CHANGED")
    end
    if unit == "focus" or unit == "focustarget" then
        watcher:RegisterEvent("PLAYER_FOCUS_CHANGED")
    end
    if unit == "targettarget" then
        SafeRegisterUnit(watcher, "UNIT_TARGET", "target")
    end
    if unit == "focustarget" then
        SafeRegisterUnit(watcher, "UNIT_TARGET", "focus")
    end
    if unit == "pet" then
        SafeRegisterUnit(watcher, "UNIT_PET", "player")
    end

    local function FrameForUnit(name)
        if name == "player" then return ns.PlayerFrame end
        if name == "target" then return ns.TargetFrame end
        if name == "targettarget" then return ns.TargetOfTargetFrame end
        if name == "focus" then return ns.FocusFrame end
        if name == "focustarget" then return ns.FocusTargetFrame end
        if name == "pet" then return ns.PetFrame end
    end

    local function SyncNamedUnit(name)
        local fr = FrameForUnit(name)
        if not fr then return end
        PCO.ResetIdentityForFrame(fr)
        local sid = CurrentCastSpell(name)
        if sid then
            ApplyCost(sid, fr, name)
            return
        end
        StopBarFeedback(fr.Power)
        if fr.AdditionalPower then
            StopBarFeedback(fr.AdditionalPower)
        end
        HideSegment(fr.Power)
        if fr.AdditionalPower then
            HideSegment(fr.AdditionalPower)
        end
        if UF.UpdatePower and fr.Power then
            UF.UpdatePower(fr, fr.unit or name)
        end
        if UF.UpdateAdditionalPower and fr.AdditionalPower then
            UF.UpdateAdditionalPower(fr, fr.unit or name)
        end
    end

    watcher:SetScript("OnEvent", function(_, event, eventUnit, ...)
        if event == "PLAYER_TARGET_CHANGED" then
            SyncNamedUnit("target")
            SyncNamedUnit("targettarget")
            return
        end
        if event == "PLAYER_FOCUS_CHANGED" then
            SyncNamedUnit("focus")
            SyncNamedUnit("focustarget")
            return
        end
        if event == "UNIT_TARGET" then
            if unit == "targettarget" and eventUnit == "target" then
                SyncNamedUnit("targettarget")
            elseif unit == "focustarget" and eventUnit == "focus" then
                SyncNamedUnit("focustarget")
            end
            return
        end
        if event == "UNIT_PET" then
            if unit == "pet" and eventUnit == "player" then SyncNamedUnit("pet") end
            return
        end

        if eventUnit ~= unit then return end

        if event == "UNIT_SPELLCAST_CHANNEL_START" then
            ClearCost(true)
        elseif event == "UNIT_SPELLCAST_START" or event == "UNIT_SPELLCAST_EMPOWER_START" then
            local castGUID, spellID = ...
            if not spellID then
                spellID = castGUID
            end
            if IsSecretValue(spellID) then spellID = nil end
            if not spellID then
                spellID = CurrentCastSpell()
            end
            ApplyCost(spellID)
        elseif event == "UNIT_SPELLCAST_STOP" or event == "UNIT_SPELLCAST_SUCCEEDED"
            or event == "UNIT_SPELLCAST_CHANNEL_STOP" or event == "UNIT_SPELLCAST_EMPOWER_STOP" then
            local nowGUID = ReadableGUID(unit)
            local function markFinish(bar)
                if bar and CastMatchesUnit(bar, unit, nowGUID) then
                    bar._fluxCastFinish = true
                end
            end
            markFinish(frame.Power)
            if frame.AdditionalPower and not frame.AdditionalPower.isStaggerBar then
                markFinish(frame.AdditionalPower)
            end
            ClearCost()
        elseif event == "UNIT_SPELLCAST_FAILED" or event == "UNIT_SPELLCAST_INTERRUPTED" then
            ClearCost()
        elseif event == "UNIT_POWER_UPDATE" or event == "UNIT_DISPLAYPOWER" then
            local spellID = CurrentCastSpell()
            if spellID then
                ApplyCost(spellID)
            elseif frame.Power._fluxPredictedCost ~= nil
                or (frame.AdditionalPower and frame.AdditionalPower._fluxPredictedCost ~= nil) then
                ClearCost(true)
            end
        end
    end)

    frame.PowerCostWatcher = watcher
    local already = CurrentCastSpell(unit)
    if already then
        ApplyCost(already)
    else
        ClearCost(true)
    end
end
