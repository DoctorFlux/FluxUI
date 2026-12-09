-- Focused Forever SAO bridge and renderer regression.
local source = assert(loadfile((arg and arg[1]) or "Core/ButtonFX/Glow.lua"))
local checks = 0
local function check(value, label)
	checks = checks + 1
	assert(value, label)
end

local calls = { show = 0, hide = 0, notify = 0, snap = 0 }
local inCombat = false
local function newOverlay()
	local overlay = { shown = true, out = false }
	function overlay:IsShown() return self.shown end
	function overlay:Hide() self.shown = false end
	overlay.animOut = {
		IsPlaying = function() return overlay.out end,
		Stop = function() overlay.out = false end,
		Play = function(self)
			overlay.out = true
			if self.finished then self.finished() end
		end,
		SetScript = function(self, name, fn)
			if name == "OnFinished" then self.finished = fn end
		end,
	}
	overlay.animIn = {
		IsPlaying = function() return true end,
		Stop = function() calls.snap = calls.snap + 1 end,
		Play = function() overlay.shown = true; overlay.out = false end,
		GetScript = function() return function() end end,
	}
	return overlay
end
local lbg = {
	ShowOverlayGlow = function(widget)
		if inCombat and widget.GetSize then
			error("cannot create or parent glow on secure button in combat")
		end
		calls.show = calls.show + 1
		widget.__LBGoverlay = widget.__LBGoverlay or newOverlay()
		widget.__LBGoverlay.out = false
	end,
	HideOverlayGlow = function(widget)
		calls.hide = calls.hide + 1
		if widget.__LBGoverlay then
			widget.__LBGoverlay.out = true
		end
	end,
}
_G.LibStub = function(name)
	if name == "LibButtonGlow-1.0" then return lbg end
end
local nativeResult = false
local secret = {}
_G.InCombatLockdown = function() return inCombat end
_G.issecretvalue = function(value) return value == secret end
_G.hooksecurefunc = function(tbl, key, hook)
	local original = assert(tbl[key])
	tbl[key] = function(...)
		original(...)
		hook(...)
	end
end
_G.C_SpellActivationOverlay = { IsSpellOverlayed = function() return nativeResult end }
local auraReads = 0
_G.C_UnitAuras = setmetatable({}, { __index = function()
	return function()
		auraReads = auraReads + 1
		return { spellId = 400589 }
	end
end })
_G.SpellActivationOverlayLABBinder = {}
_G.SpellActivationOverlayDB = { glow = { enabled = true }, alert = { enabled = true } }
local sao = {
	AddGlow = function() end,
	AddGlowNumber = function() end,
	RemoveGlow = function() end,
	ShowAllOverlays = function() end,
	HideOverlays = function() end,
	ApplyGlowingButtonsToggle = function(self)
		self.appliedGlowSetting = SpellActivationOverlayDB.glow.enabled
	end,
	ApplySpellAlertOpacity = function(self)
		self.appliedAlertSetting = SpellActivationOverlayDB.alert.enabled
	end,
}
_G.SpellActivationOverlayAddonFrame = {
	GetEffectiveAlpha = function() return 1 end,
	GetScript = function()
		local privateSAO = sao
		return function()
			if privateSAO then return end
		end
	end,
	HookScript = function() end,
}
local handlers = {}
local rankReady = false
local spellNames = {
	[400640] = "Eislanze", [30455] = "Eislanze", [1240047] = "Eislanze",
	[686] = "Shadow Bolt", [6353] = "Soul Fire", [635] = "Holy Light", [15237] = "Holy Nova",
	[11366] = "Pyroblast", [403] = "Lightning Bolt", [2912] = "Starfire", [1752] = "Sinister Strike",
	[19434] = "Aimed Shot", [3044] = "Arcane Shot", [1978] = "Serpent Sting",
}
local ns = { Flux = {
	Client = { isForever = true, isPreDF = false, isAnyClassic = false },
	Events = { Register = function(event, fn) handlers[event] = fn end },
	ButtonFX = {},
	Spell = { GetName = function(id)
		if id == 5143 or (id == 5144 and rankReady) then return "Arcane Missiles" end
		return spellNames[id]
	end, GetTexture = function(id)
		if id == 5143 then return secret end
		if id == 1337 then return 111 end
	end },
} }
source("_FluxUI", ns)
local glow = ns.Flux.ButtonFX.Glow
glow.OnChange(function() calls.notify = calls.notify + 1 end)
glow.Start()
local readiness = {}
glow.OnChange(function(reason)
	if reason == "sao.ready" then readiness[#readiness + 1] = sao.appliedGlowSetting end
end)
SpellActivationOverlayDB.glow.enabled = false
sao:ApplyGlowingButtonsToggle()
SpellActivationOverlayDB.glow.enabled = true
sao:ApplyGlowingButtonsToggle()
check(#readiness == 2 and readiness[1] == false and readiness[2] == true,
	"global SAO toggle refreshes readiness after applying either option state")
check(not glow.Want(1337), "inactive Forever spell stays dark")
check(not glow.Want(5143), "inactive Missile Barrage stays dark")
rankReady = true
check(glow.FaceShowsSpell(12345, 5143) == nil,
	"unreadable combat spell texture is unknown, not a mismatched icon")
check(glow.FaceShowsSpell(222, 1337) == false, "known different icon still rejects a stale face")
nativeResult = true
sao:AddGlowNumber(400589, 5143)
handlers.SPELL_ACTIVATION_OVERLAY_GLOW_SHOW(nil, 5143)
check(not glow.Want(5143) and not glow.Want(5144),
	"neither the native nor the ordinary SAO button path paints a mapped Forever spell or its rank")
inCombat = true
nativeResult = secret
check(not glow.Want(1337), "secret native result cannot create a false glow")
handlers.SPELL_ACTIVATION_OVERLAY_GLOW_SHOW(nil, secret)
check(not glow.Want(1337), "secret event ID cannot enter the glow set")
handlers.SPELL_ACTIVATION_OVERLAY_GLOW_SHOW(nil, 1337)
check(glow.Want(1337), "native glow event still works with secret API result")
handlers.SPELL_ACTIVATION_OVERLAY_GLOW_HIDE(nil, 1337)
check(not glow.Want(1337), "native hide clears a secret-backed glow")
nativeResult = false
inCombat = true
sao:AddGlowNumber(9001, 1337)
check(glow.Want(1337), "private Forever SAO AddGlowNumber reaches Flux")
check(calls.notify > 0, "unmapped SAO activation requests shared bar/EBS refresh")
inCombat = false

inCombat = true
for _, kind in ipairs({ "bar", "extra", "badge" }) do
	local widget = { kind = kind }
	if kind == "extra" then
		-- A pre-library template fallback must not mask the live LBG frame.
		widget._fluxProcAlert = {
			shown = true,
			IsShown = function(self) return self.shown end,
			Hide = function(self) self.shown = false end,
		}
	end
	glow.InstallSAO(widget)
	glow.Set(widget, true, false)
	check(widget.__LBGoverlay and glow.IsLive(widget), kind .. " uses SAO renderer")
	if kind == "extra" then
		check(not widget._fluxProcAlert.shown, "old empty template yields to SAO art")
	end
	check(widget._fluxForeverSaoGlow, kind .. " records LBG ownership")
	glow.Set(widget, false)
	check(widget.__LBGoverlay.out, kind .. " hides through LBG")
	glow.Set(widget, true, true)
	check(glow.IsLive(widget), kind .. " can reappear during fade out")
	check(calls.snap > 0, kind .. " skips birth when glow is already active")
end
inCombat = false
local from, to = {}, {}
glow.Set(from, true)
check(glow.Transfer(from, to), "paged face transfers the live LBG overlay")
check(from.__LBGoverlay == nil and to.__LBGoverlay ~= nil,
	"transfer moves the overlay reference")
check(not from._fluxForeverSaoGlow and to._fluxForeverSaoGlow,
	"transfer moves LBG lifecycle ownership")
glow.Set(to, false)
check(to.__LBGoverlay.out, "transferred overlay hides through LBG")
check(calls.show == 7 and calls.hide == 4, "one show and hide per transition")
local prepared = { GetSize = function() return 36, 36 end }
glow.InstallSAO(prepared)
check(prepared._fluxSaoPrepared and prepared.__LBGoverlay and not prepared.__LBGoverlay.shown,
	"Forever LBG art is prepared and hidden before combat")
local prewarmShows = calls.show
inCombat = true
glow.Set(prepared, true)
check(glow.IsLive(prepared), "prepared Classic glow starts in combat")
glow.Set(prepared, false)
check(not glow.IsLive(prepared) and prepared.__LBGoverlay ~= nil,
	"combat hide keeps the frame ready for the next proc")
glow.Set(prepared, true)
check(glow.IsLive(prepared) and calls.show == prewarmShows,
	"second combat proc reuses the prepared frame without LBG parenting")
check(not glow.Transfer(prepared, {}), "prepared glow is never reparented in combat")
inCombat = false
sao:RemoveGlow(9001)
-- This fixture's SAO stub does not maintain its private table; the hook still
-- proves notification, while production's RemoveGlow supplies the paired state.
check(calls.notify > 1, "SAO deactivation requests shared refresh")

local stockSpell = 111
local stock = { __sao = { GetGlowID = function() return stockSpell end } }
local sameSpell = { __sao = { GetGlowID = function() return 111 end } }
lbg.ShowOverlayGlow(stock)
check(glow.SaoMembership(111) and stock._fluxLbgGlowSpell == nil,
	"native button glow membership is tracked without writing a field to the button")
lbg.ShowOverlayGlow(stock)
lbg.ShowOverlayGlow(sameSpell)
stockSpell = 222
lbg.HideOverlayGlow(stock)
check(glow.SaoMembership(111) and not glow.SaoMembership(222) and stock._fluxLbgGlowSpell == nil,
	"hiding a changed face releases only its previously shown spell")
lbg.HideOverlayGlow(sameSpell)
check(not glow.SaoMembership(111), "duplicate shows do not leave a stale glow after both buttons hide")

local modernStarts = 0
_G.C_Texture = { GetAtlasInfo = function() return {} end }
local modernLib = { ProcGlow_Start = function(widget)
	if inCombat then error("modern frame cannot be anchored in combat") end
	modernStarts = modernStarts + 1
	local frame = { shown = true, alpha = 1 }
	function frame:Show()
		if inCombat then error("secure child Show blocked in combat") end
		self.shown = true
	end
	function frame:Hide() self.shown = false end
	function frame:IsShown() return self.shown end
	function frame:SetAlpha(alpha) self.alpha = alpha end
	function frame:GetScript(which)
		if which == "OnShow" then
			return function(self) self.playing = true end
		end
	end
	frame.ProcLoopAnim = { Play = function() end, Stop = function() end }
	widget._ProcGlow = frame
end }
_G.LibStub = function(name)
	if name == "LibCustomGlow-1.0" then return modernLib end
	if name == "LibButtonGlow-1.0" then return lbg end
end
local modernWidget = { GetSize = function() return 36, 36 end }
glow.InstallSAO(modernWidget)
check(modernWidget._fluxModernGlowPrepared and modernWidget._ProcGlow.shown
	and modernWidget._ProcGlow.alpha == 0,
	"Retail flipbook is acquired and transparent before combat")
local oldClassicShows = calls.show
inCombat = true
glow.Set(modernWidget, true)
check(glow.IsLive(modernWidget) and modernWidget._ProcGlow.startAnim
	and modernWidget._ProcGlow.alpha == 1,
	"Retail proc intro appears on the secure button in combat")
glow.Set(modernWidget, false)
check(not glow.IsLive(modernWidget) and modernWidget._ProcGlow.shown
	and modernWidget._ProcGlow.alpha == 0,
	"Retail proc clears through alpha without hiding secure child")
glow.Set(modernWidget, true, true)
check(glow.IsLive(modernWidget) and not modernWidget._ProcGlow.startAnim,
	"retained Retail flipbook resumes without its intro")
check(modernStarts == 1 and calls.show == oldClassicShows,
	"combat uses the prepared Retail frame without reanchoring or Classic art")
check(not glow.Transfer(modernWidget, {}), "prepared Retail frame stays on its secure button")
check(type(glow.Diagnostics()) == "string", "combat diagnostic reads plain counters")

-- The ordinary display path uses one prewarmed frame for the visible spell face.
inCombat = false
local driver
local screenBirths = 0
_G.C_CurveUtil = {
	EvaluateColorValueFromBoolean = function(value, whenTrue, whenFalse)
		return value and whenTrue or whenFalse
	end,
}
_G.CreateFrame = function(kind, _, parent, template)
	check(kind ~= "AuraContainer", "ordinary fixture has no registered native display rule")
	local frame = { scripts = {}, alpha = 1 }
	function frame:SetScript(key, handler) self.scripts[key] = handler end
	function frame:Show() self.shown = true end
	function frame:Hide() self.shown = false end
	function frame:IsShown() return self.shown end
	function frame:IsVisible() return self.shown end
	function frame:SetAlpha(alpha) self.alpha = alpha end
	function frame:SetPoint() end
	function frame:SetAllPoints() end
	function frame:SetSize() end
	function frame:EnableMouse() end
	if template == "ActionButtonSpellAlertTemplate" then
		assert(parent and not inCombat, "button alert is prepared on its widget outside combat")
		screenBirths = screenBirths + 1
		frame.ProcLoop = {
			Play = function(self) self.playing = true end,
			Stop = function(self) self.playing = false end,
			IsPlaying = function(self) return self.playing or false end,
		}
	elseif kind == "Frame" and not parent then
		driver = frame
	end
	return frame
end

local function spellWidget(id)
	return { FluxButton = { SpellId = id }, GetSize = function() return 36, 36 end }
end
local function expectAuras(spellID, ...)
	local auras = {}
	glow.CollectSecureAuraSpell(spellID, auras)
	local matches = true
	for _, auraID in ipairs({ ... }) do
		matches = matches and auras[auraID] == true
		auras[auraID] = nil
	end
	check(matches and not next(auras), ("action %d selects its exact SAO effect set"):format(spellID))
end
expectAuras(2912, 408255)
for _, shot in ipairs({ 19434, 3044, 409433, 1293020, 1218240, 409593, 2643, 19503, 1310687, 437123 }) do
	expectAuras(shot, 415407)
end
expectAuras(5143, 400589)
expectAuras(5144, 400589)
for _, rank in ipairs({ 30455, 400640, 1312002, 1240044, 1240045, 1240046, 1240047 }) do
	expectAuras(rank, 400670, 5276)
end
expectAuras(11366, 400625)
expectAuras(635, 53672)
expectAuras(15237, 1284536)
for _, skill in ipairs({ 1752, 53, 8676, 399960, 14278 }) do
	expectAuras(skill, 14143)
end
expectAuras(403, 16246, 408505)
for _, spell in ipairs({ 421, 8042, 8050, 8056, 408341, 408490 }) do
	expectAuras(spell, 16246)
end
expectAuras(686, 17941)
expectAuras(6353, 440873)
for _, counter in ipairs({ 1495, 14251, 7384, 6572, 402927 }) do
	expectAuras(counter, counter)
end
expectAuras(1337)
expectAuras(1978)

local macroAuras = {}
glow.CollectSecureAuraText("/cast [mod:ctrl] ARCANE MISSILES; [mod:shift] eislanze; Frostbolt", macroAuras)
check(macroAuras[400589] and macroAuras[400670] and macroAuras[5276] and not macroAuras[17941],
	"both inactive localized macro branches are recognized before combat")
local numericAuras = {}
glow.CollectSecureAuraText("/cast [mod] 400640; Frostbolt", numericAuras)
check(numericAuras[400670] and numericAuras[5276] and not numericAuras[400589],
	"numeric spell branch prepares only its own effects")
local slotAuras = {}
ns.Flux.ButtonFX.SpellIdFromAction = function(slot) if slot == 1 then return 30455 end end
ns.Flux.Bars = { SlotProgram = {
	GetIdle = function(slot) if slot == 1 then return "/cast [mod:ctrl] Arcane Missiles" end end,
	GetHover = function(slot) if slot == 1 then return "/cast Shadow Bolt" end end,
} }
glow.CollectSecureAuraSlot(1, slotAuras)
check(slotAuras[400670] and slotAuras[5276] and slotAuras[400589] and slotAuras[17941] and not slotAuras[440873],
	"slot preparation combines plain action, idle and hover macro identities")

local mini = spellWidget(1337)
glow.EnsureSecureAura(mini, macroAuras)
local art = assert(mini._fluxSaoScreenGlow and mini._fluxSaoScreenGlow.frame)
check(screenBirths == 1 and art.alpha == 0 and not (driver and driver.shown),
	"prewarming several overlay effects prepares one dark frame without active sampling")
local badge = spellWidget(1337)
glow.EnsureSecureAura(badge, numericAuras)
local badgeArt = assert(badge._fluxSaoScreenGlow and badge._fluxSaoScreenGlow.frame)
glow.EnsureSecureAura(badge, numericAuras)
check(screenBirths == 2 and badgeArt.alpha == 0, "each reachable face reuses its single prepared frame")

local function overlay()
	return { IsVisible = function() return true end, GetEffectiveAlpha = function() return 1 end }
end
SpellActivationOverlayAddonFrame.overlaysInUse = {
	[400589] = { overlay() },
	[400670] = { overlay() },
	[5276] = { overlay() },
}
local function tick()
	if driver and driver.shown and driver.scripts.OnUpdate then
		driver.scripts.OnUpdate(driver, 0.016)
	end
end
inCombat = true
glow.SyncSecureAura(mini, 400640, true)
tick()
check(art.alpha == 1 and badgeArt.alpha == 0 and screenBirths == 2,
	"combat shows the selected mapped spell using its prepared frame")
glow.SyncSecureAura(mini, 1337, true)
glow.SyncSecureAura(badge, 1240047, true)
tick()
check(art.alpha == 0 and badgeArt.alpha == 1,
	"ranked Ice Lance follows a reverse badge in combat")
glow.SyncSecureAura(badge, 1240047, false)
tick()
check(badgeArt.alpha == 0 and not driver.shown, "hiding the final mapped face parks the shared sampler")

glow.SyncSecureAura(mini, 5144, true)
tick()
check(art.alpha == 1, "prepared frame can switch to another mapped ranked spell")
SpellActivationOverlayDB.glow.enabled = false
glow.SyncSecureAura(mini, 5144, true)
tick()
check(art.alpha == 0, "the SAO button glow toggle masks the prepared frame")
SpellActivationOverlayDB.glow.enabled = true
glow.SyncSecureAura(mini, secret, true)
tick()
check(art.alpha == 0, "an opaque action spell cannot reveal a mapped glow")
check(auraReads == 0, "mapped glow neither reads player auras nor asks for native aura state")
check(screenBirths == 2, "combat handoffs create no additional frame")

inCombat = false
local retail = { Flux = { Client = {}, ButtonFX = {} } }
source("_FluxUI", retail)
local unrelatedWidget = spellWidget(400640)
retail.Flux.ButtonFX.Glow.EnsureSecureAura(unrelatedWidget, numericAuras)
check(not unrelatedWidget._fluxSaoScreenGlow and screenBirths == 2,
	"other clients do not prepare the Forever SAO screen bridge")
print("Forever SAO glow: " .. checks .. " checks passed")
