-- BlizzardSettings/Nameplates.lua — Flux's Blizzard nameplate CVar pack (all clients).
-- Applied on the first account apply, /fluxdefaults, and when FluxDefaultSettings
-- queues it after Options Defaults. The full pack does not re-apply at login.
-- Missing CVars are skipped, so one table covers Era, Anniversary, Forever, and Live.
-- nameplateSize 2 is Medium on every client.
local addonName, ns = ...
local BS = ns.Flux.BlizzardSettings
local Write = BS.Write

local Nameplates = {}
BS.Nameplates = Nameplates

--- Enemy plates on, friendly plates and offscreen display off.
--- Size 2, 100% aura scale, Block style and zero debuff padding.
Nameplates.SCALARS = {
	nameplateShowAll = "1",
	nameplateShowEnemies = "1",
	nameplateShowEnemyMinions = "1",
	nameplateShowEnemyMinus = "1",
	nameplateShowFriendlyPlayers = "0",
	nameplateShowFriendlyPlayerMinions = "0",
	nameplateShowOnlyNameForFriendlyPlayerUnits = "0",
	nameplateUseClassColorForFriendlyPlayerUnitNames = "1",
	nameplateShowFriendlyNpcs = "0",
	nameplateShowSelf = "0",
	nameplateShowOffscreen = "0",
	nameplateSize = "2",
	nameplateAuraScale = "1",
	nameplateStyle = "2",
	nameplateDebuffPadding = "0",
}
if ns.Flux.Client and ns.Flux.Client.isAnyClassic then
	Nameplates.SCALARS.nameplateMaxDistance = "41"
end

--- Class colors on enemy players only.
Nameplates.CLASS_COLOR = {
	nameplateShowClassColor = "1",
	nameplateShowFriendlyClassColor = "0",
}

--- NPC Names dropdown = All (Blizzard PROXY_NPC_NAMES value 4).
Nameplates.NPC_NAMES = {
	UnitNameFriendlySpecialNPCName = "0",
	UnitNameHostleNPC = "0",
	UnitNameInteractiveNPC = "0",
	UnitNameNPC = "1",
	ShowQuestUnitCircles = "1",
	UnitNameNonCombatCreatureName = "1",
}

--- Multi-select CVars. `enable` lists the Enum keys switched on; every other key is off.
Nameplates.BITFIELDS = {
	{ cvar = "nameplateInfoDisplay", enum = "NamePlateInfoDisplay",
		enable = { "CurrentHealthPercent", "CurrentHealthValue", "RarityIcon" } },
	{ cvar = "nameplateCastBarDisplay", enum = "NamePlateCastBarDisplay",
		enable = { "SpellName", "SpellIcon", "SpellTarget", "HighlightImportantCasts", "HighlightWhenCastTarget" } },
	{ cvar = "nameplateThreatDisplay", enum = "NamePlateThreatDisplay",
		enable = { "Progressive", "Flash", "HealthBarColor" } },
	{ cvar = "nameplateEnemyNpcAuraDisplay", enum = "NamePlateEnemyNpcAuraDisplay",
		enable = { "Buffs", "Debuffs", "CrowdControl" } },
	{ cvar = "nameplateEnemyPlayerAuraDisplay", enum = "NamePlateEnemyPlayerAuraDisplay",
		enable = { "Buffs", "Debuffs", "LossOfControl" } },
	{ cvar = "nameplateFriendlyPlayerAuraDisplay", enum = "NamePlateFriendlyPlayerAuraDisplay",
		enable = { "Buffs", "Debuffs", "LossOfControl" } },
	{ cvar = "nameplateSimplifiedTypes", enum = "NamePlateSimplifiedType",
		enable = { "Minion", "MinusMob" } },
	{ cvar = "nameplateStackingTypes", enum = "NamePlateStackType",
		enable = { "Enemy" } },
}

--- Settings variables refreshed after a write (Era / Anniversary only; see Write.Notify).
local NOTIFY = {
	"PROXY_NPC_NAMES",
	"UnitNameNonCombatCreatureName",
	"nameplateShowAll",
	"nameplateShowEnemies",
	"nameplateShowEnemyMinions",
	"nameplateShowEnemyMinus",
	"nameplateShowFriendlyPlayers",
	"nameplateShowFriendlyPlayerMinions",
	"nameplateShowOnlyNameForFriendlyPlayerUnits",
	"nameplateUseClassColorForFriendlyPlayerUnitNames",
	"nameplateShowFriendlyNpcs",
	"nameplateShowSelf",
	"nameplateShowOffscreen",
	"nameplateSize",
	"nameplateAuraScale",
	"nameplateStyle",
	"nameplateDebuffPadding",
	"nameplateMaxDistance",
	"nameplateShowClassColor",
	"nameplateShowFriendlyClassColor",
	"UNIT_NAMEPLATES_CLASS_COLOR",
	"UNIT_NAMEPLATES_INFO_DISPLAY",
	"UNIT_NAMEPLATES_CAST_BAR_DISPLAY",
	"UNIT_NAMEPLATES_THREAT_DISPLAY",
	"UNIT_NAMEPLATES_ENEMY_NPC_AURA_DISPLAY",
	"UNIT_NAMEPLATES_ENEMY_PLAYER_AURA_DISPLAY",
	"UNIT_NAMEPLATES_FRIENDLY_PLAYER_AURA_DISPLAY",
	"UNIT_NAMEPLATES_SIMPLIFIED",
	"UNIT_NAMEPLATES_ENABLE_STACKING",
}

local function ApplyMap(map, force, includeCVar)
	local wrote = false
	for cvar, value in pairs(map) do
		if (not includeCVar or includeCVar(cvar)) and Write.CVar(cvar, value, force) then
			wrote = true
		end
	end
	return wrote
end

local function GetHealthTextPreferences()
	local saved = _G.FluxUI_DB
	local appearance = type(saved) == "table" and saved.nameplateAppearance
	return type(appearance) == "table" and type(appearance.healthText) == "table" and appearance.healthText
end

-- Explicit native defaults also clear the matching Flux options so a
-- subsequent world entry inherits the same native health display defaults.
function Nameplates.ResetHealthTextPreferences()
	local choices = GetHealthTextPreferences()
	if choices and Write.Exists("nameplateInfoDisplay") then
		choices.CurrentHealthPercent = nil
		choices.CurrentHealthValue = nil
	end
end

local function EachBit(entry, fn)
	local group = Enum and Enum[entry.enum]
	if type(group) ~= "table" or not Write.Exists(entry.cvar) then
		return
	end
	local enabled = {}
	for _, key in ipairs(entry.enable) do
		enabled[key] = true
	end
	local healthText = entry.cvar == "nameplateInfoDisplay" and GetHealthTextPreferences()
	if healthText then
		enabled.CurrentHealthPercent = healthText.CurrentHealthPercent ~= false
		enabled.CurrentHealthValue = healthText.CurrentHealthValue ~= false
	end
	for key, index in pairs(group) do
		if type(key) == "string" and key ~= "None" and type(index) == "number" and index > 0 then
			fn(index, enabled[key] == true)
		end
	end
end

function Nameplates.ApplyScalars(force, includeCVar)
	return ApplyMap(Nameplates.SCALARS, force, includeCVar)
end

function Nameplates.ApplyClassColor(force, includeCVar)
	return ApplyMap(Nameplates.CLASS_COLOR, force, includeCVar)
end

function Nameplates.ApplyNpcNames(force, includeCVar)
	return ApplyMap(Nameplates.NPC_NAMES, force, includeCVar)
end

function Nameplates.ApplyBitfields(force, includeCVar)
	local wrote = false
	for _, entry in ipairs(Nameplates.BITFIELDS) do
		if not includeCVar or includeCVar(entry.cvar) then
			EachBit(entry, function(index, on)
				if Write.Bit(entry.cvar, index, on, force) then
					wrote = true
				end
			end)
		end
	end
	return wrote
end

function Nameplates.FindMismatch(includeCVar)
	for _, map in ipairs({ Nameplates.SCALARS, Nameplates.CLASS_COLOR, Nameplates.NPC_NAMES }) do
		for cvar, value in pairs(map) do
			if (not includeCVar or includeCVar(cvar)) and not Write.Matches(cvar, value) then
				return cvar
			end
		end
	end
	local getBit = (C_CVar and C_CVar.GetCVarBitfield) or GetCVarBitfield
	if not getBit then return end
	for _, entry in ipairs(Nameplates.BITFIELDS) do
		if not includeCVar or includeCVar(entry.cvar) then
			local differs = false
			EachBit(entry, function(index, on)
				local ok, cur = pcall(getBit, entry.cvar, index)
				if ok and (not issecretvalue or not issecretvalue(cur))
					and (not canaccessvalue or canaccessvalue(cur)) and cur ~= nil
					and (cur and true or false) ~= on then
					differs = true
				end
			end)
			if differs then return entry.cvar end
		end
	end
end

function Nameplates.Differs()
	return Nameplates.FindMismatch() ~= nil
end

function Nameplates.ApplyNow(force, includeCVar)
	local wrote = false
	if Nameplates.ApplyNpcNames(force, includeCVar) then
		wrote = true
	end
	if Nameplates.ApplyScalars(force, includeCVar) then
		wrote = true
	end
	if Nameplates.ApplyBitfields(force, includeCVar) then
		wrote = true
	end
	if Nameplates.ApplyClassColor(force, includeCVar) then
		wrote = true
	end
	if wrote and not includeCVar then
		Write.Notify(NOTIFY)
	end
	return wrote
end

--- Health amount and percent. Any client with Enum.NamePlateInfoDisplay.
--- A secret current value is written through; it is not compared.
function Nameplates.ApplyHealthText()
	local info = Enum and Enum.NamePlateInfoDisplay
	if not info then
		return false
	end
	local chosen = GetHealthTextPreferences()
	local wrote = false
	for _, key in ipairs({ "CurrentHealthPercent", "CurrentHealthValue" }) do
		local enabled = not chosen or chosen[key] ~= false
		if type(info[key]) == "number" and Write.Bit("nameplateInfoDisplay", info[key], enabled, false) then
			wrote = true
		end
	end
	return wrote
end

function Nameplates.Apply(force)
	return Write.Run("nameplates", function()
		local wrote = Nameplates.ApplyNow(force)
		return wrote
	end)
end

local zoomSettings = {
	"nameplateSelectedScale", "nameplateMinScale", "nameplateMaxScale", "nameplateLargerScale",
	"nameplateOccludedAlphaMult", "nameplateTargetRadialPosition", "clampTargetNameplateToScreen",
}
local visibilitySettings = { "nameplateShowEnemies", "nameplateShowFriends" }

local function RestoreSetting(cvar, applied, original)
	local current = Write.Get(cvar)
	if issecretvalue and issecretvalue(current) then return false end
	if current == nil or not Write.Matches(cvar, applied) or Write.Matches(cvar, original) then return true end
	return Write.CVar(cvar, original)
end

-- Older addon-owned plates temporarily acquired these client settings.
-- Restore a value only while the previous applied value is still present.
local function RestoreNameplateSettings()
	local saved = _G.FluxUI_DB
	local appearance = type(saved) == "table" and saved.nameplateAppearance
	if type(appearance) ~= "table" then return end
	local zoom, visibility = appearance.nameplateZoomBackup, appearance.combatVisibilityOwned
	if type(zoom) ~= "table" and type(visibility) ~= "table" then return end
	Write.Run("restoreNameplateSettings", function()
		if type(zoom) == "table" then
			for _, cvar in ipairs(zoomSettings) do
				local backup = zoom[cvar]
				if type(backup) == "table" and type(backup.applied) == "string"
					and (type(backup.original) == "string" or type(backup.original) == "number")
					and RestoreSetting(cvar, backup.applied, backup.original) then
					zoom[cvar] = nil
				end
			end
			if not next(zoom) then appearance.nameplateZoomBackup = nil end
		end
		if type(visibility) == "table" then
			for _, cvar in ipairs(visibilitySettings) do
				if visibility[cvar] and RestoreSetting(cvar, "1", "0") then visibility[cvar] = nil end
			end
			if not next(visibility) then appearance.combatVisibilityOwned = nil end
		end
	end)
end

--- Zone loads can clear the health readout bits. Re-apply on every client that has them.
local healthBits = CreateFrame("Frame")
healthBits:RegisterEvent("PLAYER_LOGIN")
healthBits:RegisterEvent("PLAYER_ENTERING_WORLD")
healthBits:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_LOGIN" then
		self:UnregisterEvent(event)
		RestoreNameplateSettings()
		return
	end
	Write.Run("nameplateHealthText", function()
		Nameplates.ApplyHealthText()
	end)
end)
