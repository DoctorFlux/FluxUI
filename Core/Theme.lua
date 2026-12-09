local _, ns = ...
local Flux = ns.Flux
local Theme = {}
Flux.Theme = Theme

local FONT = "Interface\\AddOns\\_FluxUI\\Texture\\Fonts\\PixelifySans-Regular.ttf"
local ART = "Interface\\AddOns\\_FluxUI\\Texture\\borders\\"
Theme.Slots = {
    normal = ART .. "VoxelSlot.tga", plate = ART .. "VoxelPlate.tga",
    pushed = ART .. "VoxelPressed.tga", hover = ART .. "VoxelHover.tga",
}
local locale = GetLocale and GetLocale()
local pixelAlphabet = locale ~= "zhCN" and locale ~= "zhTW" and locale ~= "koKR"
local ownedText = setmetatable({}, { __mode = "k" })
local pixelTypography = false
local countdowns = setmetatable({}, { __mode = "k" })
local countdownFontReady
local watchesCountdownSetting
local COUNTDOWN_CVAR = "countdownForCooldowns"
local COUNTDOWN_FONT = "FluxBlockCountdownFont"

function Theme.IsBlock()
    local border = _G.FluxBorder
    return border and border.GetBorderType and border:GetBorderType() == 3 or false
end

local function CurrentFont(region)
    local path, size, flags = region:GetFont()
    if issecretvalue and (issecretvalue(path) or issecretvalue(size) or issecretvalue(flags)) then return end
    if type(path) == "string" and type(size) == "number" and size > 0 then
        return path, size, flags
    end
end

local function SetFont(region, record, path, size, flags)
    record.applying = true
    local ok, applied = pcall(region.SetFont, region, path, size, flags)
    record.applying = nil
    return ok and applied ~= false
end

local function ApplyPixelFont(region)
    if not pixelTypography then return end
    local record = ownedText[region]
    if not record or record.applying then return end
    local path, size, flags = CurrentFont(region)
    if not path or path == FONT then return end
    record.path = path
    record.themed = SetFont(region, record, FONT, size, flags)
end

local function StartTracking(region, record)
    if hooksecurefunc and not record.hooked then
        hooksecurefunc(region, "SetFont", ApplyPixelFont)
        if region.SetFontObject then hooksecurefunc(region, "SetFontObject", ApplyPixelFont) end
        record.hooked = true
    end
    ApplyPixelFont(region)
end

function Theme.TrackText(region)
    if not region or ownedText[region] or not region.GetFont or not region.SetFont then return region end
    local record = {}
    ownedText[region] = record
    if pixelTypography then StartTracking(region, record) end
    return region
end

local function ApplyCountdownFont(cooldown, record)
    if pixelTypography then
        if record.originalFont or not cooldown.SetCountdownFont or not CreateFont then return end
        if not countdownFontReady then
            local font = _G[COUNTDOWN_FONT] or CreateFont(COUNTDOWN_FONT)
            if font:SetFont(FONT, 14, "OUTLINE") == false then return end
            font:SetTextColor(1, 1, 1, 1)
            countdownFontReady = true
        end
        local text = cooldown.GetCountdownFontString and cooldown:GetCountdownFontString()
        local original = text and text.GetFontObject and text:GetFontObject()
        local name = original and original.GetName and original:GetName()
        cooldown:SetCountdownFont(COUNTDOWN_FONT)
        record.originalFont = name and name ~= "" and name or "NumberFontNormal"
    elseif record.originalFont then
        cooldown:SetCountdownFont(record.originalFont)
        record.originalFont = nil
    end
end

local function ApplyCountdown(cooldown, record, setting)
    if cooldown.IsForbidden and cooldown:IsForbidden() then return end
    if record.followsSetting and setting ~= nil and cooldown.SetHideCountdownNumbers then
        local hide = setting ~= "1" and setting ~= 1 and setting ~= true
        if not cooldown.GetHideCountdownNumbers or cooldown:GetHideCountdownNumbers() ~= hide then
            cooldown:SetHideCountdownNumbers(hide)
        end
    end
    ApplyCountdownFont(cooldown, record)
end

local function ReadCountdownSetting()
    return Flux.CVar and Flux.CVar.Get(COUNTDOWN_CVAR)
end

local function RefreshCountdowns()
    if InCombatLockdown and InCombatLockdown() then
        if Flux.Combat and Flux.Combat.Defer then
            Flux.Combat.Defer("appearance.countdowns", RefreshCountdowns)
        end
        return
    end
    local setting = ReadCountdownSetting()
    for cooldown, record in pairs(countdowns) do
        ApplyCountdown(cooldown, record, setting)
    end
end

-- Only register the primary cooldown. The recharge edge and aura countdowns
-- keep their existing visibility and the client formats the native timer.
function Theme.TrackCountdown(cooldown, followsSetting)
    if not cooldown or countdowns[cooldown] then return end
    local record = { followsSetting = followsSetting and true or nil }
    countdowns[cooldown] = record
    if followsSetting and not watchesCountdownSetting and Flux.Events then
        watchesCountdownSetting = Flux.Events.Register("CVAR_UPDATE", function(_, name)
            if type(name) == "string" and name:lower() == "countdownforcooldowns" then
                RefreshCountdowns()
            end
        end)
    end
    if InCombatLockdown and InCombatLockdown() then
        RefreshCountdowns()
    else
        local setting
        if followsSetting then setting = ReadCountdownSetting() end
        ApplyCountdown(cooldown, record, setting)
    end
end

function Theme.RefreshTypography()
    local enable = pixelAlphabet and Theme.IsBlock()
    if pixelTypography == enable then return end
    pixelTypography = enable
    for region, record in pairs(ownedText) do
        if enable then
            StartTracking(region, record)
        elseif record.themed then
            local path, size, flags = CurrentFont(region)
            if path == FONT then SetFont(region, record, record.path, size, flags) end
            record.themed = nil
        end
    end
    RefreshCountdowns()
end

-- Called at construction sites. Native font objects shared by the game remain
-- outside this registry. Each region retains its own requested size and flags.
function FluxThemeText(owner, ...)
    return Theme.TrackText(owner:CreateFontString(...))
end

local function TrackRegion(region)
    if region.GetObjectType and region:GetObjectType() == "FontString" then
        Theme.TrackText(region)
    end
end

-- Leaf frames and single-region controls can be visited without a results table.
local function TrackRegions(first, second, ...)
    if first == nil then return end
    TrackRegion(first)
    if second == nil then return end
    TrackRegion(second)
    if ... ~= nil then
        for _, region in ipairs({...}) do TrackRegion(region) end
    end
end

local function TrackChildren(first, second, ...)
    if first == nil then return end
    Theme.TrackTree(first)
    if second == nil then return end
    Theme.TrackTree(second)
    if ... ~= nil then
        for _, child in ipairs({...}) do Theme.TrackTree(child) end
    end
end

function Theme.TrackTree(root)
    if root.GetRegions then TrackRegions(root:GetRegions()) end
    if root.GetChildren then TrackChildren(root:GetChildren()) end
end
