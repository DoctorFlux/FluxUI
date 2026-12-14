local _, ns = ...
local Grid = {}
ns.Flux.ItemWindow = Grid

function Grid.FormatCoins(copper, compact)
    if issecretvalue and issecretvalue(copper) or type(copper) ~= "number"
        or copper < 0 or copper % 1 ~= 0 then return end
    if compact then
        if copper >= 10000000 then copper = copper - copper % 10000
        elseif copper >= 100000 then copper = copper - copper % 100 end
    end
    local format = C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString or GetCoinTextureString
    if format then return format(copper) end
    local gold, silver, remainder = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    local text = {}
    if gold > 0 then text[#text + 1] = gold .. "|TInterface/MoneyFrame/UI-GoldIcon:12:12:2:0|t" end
    if silver > 0 then text[#text + 1] = silver .. "|TInterface/MoneyFrame/UI-SilverIcon:12:12:2:0|t" end
    if remainder > 0 or #text == 0 then text[#text + 1] = remainder .. "|TInterface/MoneyFrame/UI-CopperIcon:12:12:2:0|t" end
    return table.concat(text, " ")
end

local classicBorders = {
    "BotLeftCorner", "BotRightCorner", "BottomBorder", "LeftBorder",
    "RightBorder", "TopRightCorner", "TopLeftCorner", "TopBorder",
}
local skinnedWindows = setmetatable({}, {__mode = "k"})

function Grid.ApplyBaganatorSkin(window)
    if skinnedWindows[window] then return true end
    local skins = Baganator and Baganator.Skins
    if not skins or type(skins.AddFrame) ~= "function" then return false end
    if not (window.Bg and window.TopTileStreaks and window.CloseButton) then return false end
    local border = window.NineSlice
    if border and not border.GetRegions then return false end
    if not (border and border:GetRegions()) then
        if not (border or window.TitleBg) then return false end
        for _, key in ipairs(classicBorders) do
            if not window[key] then return false end
        end
    end
    -- The default Baganator skin reads the native ButtonFrame regions directly.
    -- The small frame fallback has a different structure and keeps its own art.
    skins.AddFrame("ButtonFrame", window)
    skinnedWindows[window] = true
    return true
end

function Grid.SetWindowTitle(window, title)
    if window.SetTitle then window:SetTitle(title)
    else window.stockTitle:SetText(title) end
end

function Grid.Window(name, title, parent)
    local buttonFrame = ButtonFrameTemplate_HidePortrait and ButtonFrameTemplate_HideButtonBar
    local template = buttonFrame and "ButtonFrameTemplate" or "BasicFrameTemplateWithInset"
    local window = CreateFrame("Frame", name, parent or UIParent, template)
    if buttonFrame then
        ButtonFrameTemplate_HidePortrait(window)
        ButtonFrameTemplate_HideButtonBar(window)
        if window.Inset then window.Inset:Hide() end
    end
    if not window.SetTitle then
        window.stockTitle = window.TitleText or window.TitleContainer and window.TitleContainer.TitleText
        if not window.stockTitle then
            window.stockTitle = window:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            window.stockTitle:SetPoint("TOPLEFT", 10, -7)
        end
    end
    if not window.CloseButton then
        local close = CreateFrame("Button", nil, window, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", 0, 0)
        close:SetScript("OnClick", function() window:Hide() end)
        window.CloseButton = close
    end
    Grid.SetWindowTitle(window, title or "")
    if window.HookScript then window:HookScript("OnShow", Grid.ApplyBaganatorSkin) end
    window:Hide()
    return window
end

local function public(value)
    return not (issecretvalue and issecretvalue(value))
end

function Grid.CreateItemSlotArt(tile)
    tile:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    tile.icon = tile:CreateTexture(nil, "ARTWORK")
    tile.icon:SetAllPoints()
    tile.border = tile:CreateTexture(nil, "OVERLAY")
    tile.border:SetAllPoints()
    tile.border:SetTexture("Interface\\Common\\WhiteIconFrame")
    tile.count = tile:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    tile.count:SetPoint("BOTTOMRIGHT", -2, 2)
    tile.count:SetJustifyH("RIGHT")
end

function Grid.SetItemSlotQuality(tile, quality, item)
    if not public(quality) or type(quality) ~= "number" or quality < 0 then
        local api = ns.Flux.Item
        local link = item and item.link
        local key = public(link) and type(link) == "string" and link or item and item.itemID
        quality = api and api.GetQuality and public(key)
            and (type(key) == "string" or type(key) == "number") and api.GetQuality(key)
    end
    local r, g, b
    if public(quality) and type(quality) == "number" and quality >= 0 and quality % 1 == 0 and GetItemQualityColor then
        r, g, b = GetItemQualityColor(quality)
    end
    tile.border:SetVertexColor(r or 0.37, g or 0.37, b or 0.37)
end

local PORTRAIT_SIZE = 13
local raceAtlasTokens = {
    earthendwarf = "earthen",
    harronir = "haranir",
    highmountaintauren = "highmountain",
    lightforgeddraenei = "lightforged",
    scourge = "undead",
    zandalaritroll = "zandalari",
}

local function portraitMarkup(atlas)
    return ("|A:%s:%d:%d|a"):format(atlas, PORTRAIT_SIZE, PORTRAIT_SIZE)
end

local function racePortrait(race, sex, getAtlasInfo)
    if not public(race) or not public(sex) or type(race) ~= "string" or race == ""
        or (sex ~= 2 and sex ~= 3) then return end

    local utilities = Syndicator and Syndicator.Utilities
    local getCharacterIcon = utilities and utilities.GetCharacterIcon
    if type(getCharacterIcon) == "function" then
        local portrait = getCharacterIcon(race, sex)
        if public(portrait) and type(portrait) == "string" and portrait ~= "" then
            local atlas = portrait:match("^|A:([^:]+):")
            if not atlas or not getAtlasInfo or getAtlasInfo(atlas) then return portrait end
        end
    end

    if not getAtlasInfo then return end
    local key = race:lower()
    local suffix = "-" .. (raceAtlasTokens[key] or key) .. (sex == 2 and "-male" or "-female")
    local retail = FC.target == "retail" or FC.enchantingTarget == "retail"
    local first = (retail and "raceicon128" or "raceicon") .. suffix
    if getAtlasInfo(first) then return portraitMarkup(first) end
    local second = (retail and "raceicon" or "raceicon128") .. suffix
    if getAtlasInfo(second) then return portraitMarkup(second) end
end

local function classPortrait(class, getAtlasInfo)
    if not public(class) or type(class) ~= "string" then return end
    local atlas = "classicon-" .. class:lower()
    if getAtlasInfo and getAtlasInfo(atlas) then return portraitMarkup(atlas) end
    local coords = CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[class:upper()]
    if coords and CreateTextureMarkup then
        return CreateTextureMarkup("Interface\\TargetingFrame\\UI-Classes-Circles", 256, 256,
            PORTRAIT_SIZE, PORTRAIT_SIZE, coords[1], coords[2], coords[3], coords[4])
    end
end

function Grid.CreateCharacterIcon(parent)
    local icon = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    icon:SetSize(16, 16)
    icon:SetJustifyH("CENTER")
    icon:SetJustifyV("MIDDLE")
    icon:Hide()
    return icon
end

function Grid.SetCharacterIcon(icon, actor)
    local getAtlasInfo = C_Texture and C_Texture.GetAtlasInfo or GetAtlasInfo
    local portrait = actor and (racePortrait(actor.race, actor.sex, getAtlasInfo) or classPortrait(actor.class, getAtlasInfo))
    icon:SetText(portrait or "")
    icon:SetShown(portrait ~= nil)
end

local function validIcon(icon)
    if not public(icon) then return false end
    if type(icon) == "number" then return icon > 0 and icon ~= 134400 end
    return type(icon) == "string" and icon ~= "" and icon ~= "0" and icon ~= "134400"
        and not icon:lower():find("inv_misc_questionmark", 1, true)
end

local itemTextures = {}

local function resolveItemTexture(itemID, savedTexture)
    if validIcon(savedTexture) then return savedTexture end
    if not public(itemID) or type(itemID) ~= "number"
        or itemID < 1 or itemID % 1 ~= 0 then return end
    if itemTextures[itemID] then return itemTextures[itemID] end

    local getIcon = C_Item and C_Item.GetItemIconByID or GetItemIcon
    local texture = getIcon and getIcon(itemID)
    if not validIcon(texture) then
        local getInfo = C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant
        if getInfo then texture = select(5, getInfo(itemID)) end
    end
    if validIcon(texture) then
        itemTextures[itemID] = texture
        return texture
    end
end

Grid.ResolveItemTexture = resolveItemTexture

