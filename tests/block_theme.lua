-- Exercise the actual font theme with addon-owned and native template regions.
local file = assert(io.open("Core/Theme.lua", "rb"))
local code = file:read("*a")
file:close()

local function model(locale)
    local env = setmetatable({}, { __index = _G })
    env._G = env
    env.GetLocale = function() return locale end
    env.hooksecurefunc = function(object, method, fn)
        local original = object[method]
        object[method] = function(self, ...)
            local result = original(self, ...)
            fn(self, ...)
            return result
        end
    end
    local style = 1
    env.FluxBorder = { GetBorderType = function() return style end }
    local flux = {}
    assert(load(code, "@actual typography theme", "t", env))("_FluxUI", { Flux = flux })
    local function font(path, size, flags)
        local region = { writes = 0 }
        function region:GetObjectType() return "FontString" end
        function region:GetFont() return path, size, flags end
        function region:SetFont(file, height, outline)
            self.writes = self.writes + 1
            path, size, flags = file, height, outline
            return true
        end
        function region:SetFontObject(object)
            path, size, flags = object:GetFont()
        end
        return region
    end
    local function selectStyle(value)
        style = value
        flux.Theme.RefreshTypography()
    end
    return flux.Theme, env, font, selectStyle, flux
end

local theme, env, font, selectStyle = model("enUS")
local native = font("Native.ttf", 14, "OUTLINE")
local existing = font("Unit.ttf", 12, "OUTLINE")
local late = font(nil)
local parent = { CreateFontString = function() return existing end }
assert(env.FluxThemeText(parent) == existing and existing.writes == 0)
theme.TrackText(late)
selectStyle(3)
local path, size, flags = existing:GetFont()
assert(path:find("PixelifySans-Regular.ttf", 1, true) and size == 12 and flags == "OUTLINE")
assert(native:GetFont() == "Native.ttf" and native.writes == 0)
late:SetFont("Hotkey.ttf", 10, "")
assert(late:GetFont() == path and select(2, late:GetFont()) == 10)
existing:SetFontObject(native)
assert(existing:GetFont() == path and select(2, existing:GetFont()) == 14)
local menu = font("Menu.ttf", 16, "")
theme.TrackTree({ GetRegions = function() return menu end })
assert(menu:GetFont() == path)
local writes = existing.writes
selectStyle(3)
assert(existing.writes == writes, "unchanged style must not reapply the font")
selectStyle(2)
assert(existing:GetFont() == "Native.ttf" and select(2, existing:GetFont()) == 14)
assert(late:GetFont() == "Hotkey.ttf" and menu:GetFont() == "Menu.ttf")
late:SetFont("NewHotkey.ttf", 11, "THICKOUTLINE")
selectStyle(3)
assert(late:GetFont() == path and select(2, late:GetFont()) == 11)
selectStyle(1)
assert(late:GetFont() == "NewHotkey.ttf" and select(3, late:GetFont()) == "THICKOUTLINE")

for _, locale in ipairs({ "koKR", "zhCN", "zhTW" }) do
    local localeTheme, _, localeFont, pick = model(locale)
    local text = localeTheme.TrackText(localeFont("Readable.ttf", 11, ""))
    pick(3)
    assert(localeTheme.IsBlock() and text:GetFont() == "Readable.ttf" and text.writes == 0)
end

local cdTheme, cdEnv, makeFont, pick, flux = model("enUS")
local event, pending, setting, combat = nil, nil, "0", false
flux.CVar = { Get = function(key) assert(key == "countdownForCooldowns"); return setting end }
flux.Events = { Register = function(name, handler)
    assert(name == "CVAR_UPDATE" and not event)
    event = handler
    return true
end }
flux.Combat = { Defer = function(key, callback)
    assert(key == "appearance.countdowns" and combat)
    pending = callback
end }
cdEnv.InCombatLockdown = function() return combat end
local made = 0
cdEnv.CreateFont = function(name)
    assert(name == "FluxBlockCountdownFont" and not combat)
    made = made + 1
    local font = makeFont(nil)
    function font:SetTextColor(r, g, b, a) assert(r == 1 and g == 1 and b == 1 and a == 1) end
    cdEnv[name] = font
    return font
end
local function cooldown(original, hidden)
    local cd = { font = original, hidden = hidden, fontWrites = 0, hideWrites = 0 }
    function cd:SetCountdownFont(name)
        assert(not combat)
        self.font = name
        self.fontWrites = self.fontWrites + 1
    end
    function cd:GetCountdownFontString()
        if self.font then
            local name = self.font
            return { GetFontObject = function() return { GetName = function() return name end } end }
        end
    end
    function cd:GetHideCountdownNumbers() return self.hidden end
    function cd:SetHideCountdownNumbers(hide)
        assert(not combat)
        self.hidden = hide
        self.hideWrites = self.hideWrites + 1
    end
    return cd
end

local strip = cooldown("NativeActionDigits", false)
local extra = cooldown(nil, false)
local aura = cooldown("NativeAuraDigits", true)
cdTheme.TrackCountdown(strip, true)
cdTheme.TrackCountdown(extra)
cdTheme.TrackCountdown(aura)
assert(strip.hidden and strip.hideWrites == 1 and extra.hideWrites == 0)
assert(aura.hidden and made == 0 and strip.fontWrites == 0)
setting = "1"
event("CVAR_UPDATE", "soundSFX")
assert(strip.hidden and strip.hideWrites == 1)
event("CVAR_UPDATE", "COUNTDOWNFORCOOLDOWNS")
assert(not strip.hidden and strip.hideWrites == 2)
pick(3)
local blockDigits = "FluxBlockCountdownFont"
assert(strip.font == blockDigits and extra.font == blockDigits and aura.font == blockDigits)
assert(cdEnv[blockDigits]:GetFont() == path and made == 1)
assert(not strip.hidden and not extra.hidden and aura.hidden and aura.hideWrites == 0)
cdTheme.TrackCountdown(strip, true)
pick(3)
assert(strip.fontWrites == 1 and extra.fontWrites == 1)

combat = true
local lateCooldown = cooldown("NativeLateDigits", true)
cdTheme.TrackCountdown(lateCooldown, true)
assert(lateCooldown.font == "NativeLateDigits" and lateCooldown.hidden)
combat = false
pending()
assert(lateCooldown.font == blockDigits and not lateCooldown.hidden and made == 1)
combat = true
setting = "0"
event("CVAR_UPDATE", "countdownForCooldowns")
pick(2)
assert(strip.font == blockDigits and not strip.hidden)
combat = false
pending()
assert(strip.font == "NativeActionDigits" and strip.hidden and strip.hideWrites == 3)
assert(extra.font == "NumberFontNormal" and extra.hideWrites == 0)
assert(aura.font == "NativeAuraDigits" and aura.hidden and aura.hideWrites == 0)
assert(lateCooldown.font == "NativeLateDigits" and lateCooldown.hidden)
print("Block typography: native cooldown digits, late creation, CVar, combat deferral, reversible text and CJK fallback passed")
