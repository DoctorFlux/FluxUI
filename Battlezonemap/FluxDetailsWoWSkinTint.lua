-- FluxDetailsWoWSkinTint.lua
-- Embedded Details! header tint and perimeter appearance.

local addonName = ...

FluxDetailsWoWSkinTint = FluxDetailsWoWSkinTint or {}

local instanceColorHooked = false
local statusBarColorHooked = false
local eventFrame
local sharedBorders = setmetatable({}, { __mode = "k" })

local function GetAlpha(inst)
    if inst and inst.color and type(inst.color[4]) == "number" then
        return inst.color[4]
    end
    return 1
end

function FluxDetailsWoWSkinTint.GetPlayerClassRGB()
    if FluxBorder and FluxBorder.GetThemedVertexRGB then
        return FluxBorder:GetThemedVertexRGB()
    end
    local _, classFilename = UnitClass("player")
    local c = classFilename and RAID_CLASS_COLORS[classFilename]
    if c then
        return c.r, c.g, c.b
    end
    return 0.6, 0.6, 0.6
end

local function TintTexture(tex, r, g, b, a)
    if not tex or not tex.SetVertexColor then return end
    pcall(function()
        tex:SetVertexColor(r, g, b)
        tex:SetAlpha(a)
    end)
end

local function CollectBodyBorders(bf)
    local rod = bf.rodape
    return {
        bf.barra_esquerda,
        bf.barra_direita,
        bf.barra_fundo,
        rod and rod.esquerdo,
        rod and rod.direita,
        rod and rod.top_bg,
        rod and rod.esquerdo_nostatusbar,
        rod and rod.direita_nostatusbar,
    }
end

function FluxDetailsWoWSkinTint.HidePaneBorder(inst)
    local shared = sharedBorders[inst]
    if not shared then return end
    sharedBorders[inst] = nil
    if FluxMeterSkin and FluxMeterSkin.HidePaneBorder then FluxMeterSkin:HidePaneBorder(shared.frame) end
    for texture, shown in pairs(shared.visibility) do
        if shown then texture:Show() else texture:Hide() end
    end
end

function FluxDetailsWoWSkinTint.ApplyPaneBorder(inst)
    local frame = inst and inst.baseframe
    if not frame or not (FluxMeterSkin and FluxMeterSkin.ApplyPaneBorder) then return end
    local shared = sharedBorders[inst]
    if shared and shared.frame ~= frame then
        FluxDetailsWoWSkinTint.HidePaneBorder(inst)
        shared = nil
    end
    -- Details positions its title plate one header above the body's top anchor.
    if FluxMeterSkin:ApplyPaneBorder(frame, 1, FluxMeterSkin.HEADER_HEIGHT, nil, frame.cabecalho ~= nil) and not shared then
        sharedBorders[inst] = { frame = frame, visibility = {} }
    end
end

function FluxDetailsWoWSkinTint.ApplyToInstance(inst)
    if not inst or not inst.baseframe then return end

    local r, g, b = FluxDetailsWoWSkinTint.GetPlayerClassRGB()
    local a = GetAlpha(inst)
    local bf = inst.baseframe
    local cab = bf.cabecalho
    if cab then
        for _, tex in pairs({cab.ball_r, cab.ball, cab.emenda, cab.top_bg}) do TintTexture(tex, r, g, b, a) end
    end
    local shared = sharedBorders[inst]
    for _, tex in pairs(CollectBodyBorders(bf)) do
        if shared and tex.IsShown and tex.Hide and tex.Show then
            local shown = tex:IsShown()
            if shared.visibility[tex] == nil then shared.visibility[tex] = shown end
            if shown then tex:Hide() end
        elseif not shared then
            TintTexture(tex, r, g, b, a)
        end
    end

    if bf.UPFrame and bf.UPFrame.SetAlpha then
        pcall(function() bf.UPFrame:SetAlpha(a) end)
    end

    local D = _G.Details
    local skin = D and inst.skin and D.skins and D.skins[inst.skin]
    if cab and cab.atributo_icon and cab.atributo_icon.SetAlpha then
        if not (skin and skin.icon_ignore_alpha) then
            pcall(function() cab.atributo_icon:SetAlpha(a) end)
        end
    end
end

function FluxDetailsWoWSkinTint.RefreshAllEmbeddedInstances()
    if not _G.FluxDetails or not FluxDetails.IsEmbedded or not FluxDetails:IsEmbedded() then
        return
    end
    local D = _G.Details
    if not D or not D.tabela_instancias then return end
    for _, inst in ipairs(D.tabela_instancias) do
        FluxDetailsWoWSkinTint.ApplyToInstance(inst)
    end
end

function FluxDetailsWoWSkinTint.EnsureInstanceColorHook()
    local D = _G.Details
    if not D then return end

    if not instanceColorHooked and type(D.InstanceColor) == "function" then
        instanceColorHooked = true
        hooksecurefunc(D, "InstanceColor", function(inst)
            if not _G.FluxDetails or not FluxDetails.IsEmbedded or not FluxDetails:IsEmbedded() then
                return
            end
            if not inst or not inst.baseframe then return end
            FluxDetailsWoWSkinTint.ApplyToInstance(inst)
        end)
    end

    -- Rodape corners/rail use the same textures StatusBarColor paints; re-tint after Details updates them.
    if not statusBarColorHooked and type(D.StatusBarColor) == "function" then
        statusBarColorHooked = true
        hooksecurefunc(D, "StatusBarColor", function(inst)
            if not _G.FluxDetails or not FluxDetails.IsEmbedded or not FluxDetails:IsEmbedded() then
                return
            end
            if not inst or not inst.baseframe then return end
            FluxDetailsWoWSkinTint.ApplyToInstance(inst)
        end)
    end

    if not eventFrame then
        eventFrame = CreateFrame("Frame")
        eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
        eventFrame:SetScript("OnEvent", function()
            FluxDetailsWoWSkinTint.RefreshAllEmbeddedInstances()
        end)
    end
end
