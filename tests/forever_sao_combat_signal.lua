-- A Forever proc follows the actual pooled SAO screen display in combat.
local source = assert(loadfile((arg and arg[1]) or "Core/ButtonFX/Glow.lua"))
local before = arg and arg[2] == "--before"
local checks = 0
local function check(ok, why)
	checks = checks + 1
	assert(ok, why)
end

local inCombat, nativeGlow, auraReads = false, false, 0
local frames, handlers = {}, {}
local secret = {}
_G.issecretvalue = function(value) return value == secret end
_G.InCombatLockdown = function() return inCombat end
_G.SpellActivationOverlayLABBinder = {}
_G.SpellActivationOverlayDB = { glow = { enabled = true }, alert = { enabled = true } }
_G.C_SpellActivationOverlay = { IsSpellOverlayed = function() return nativeGlow end }
_G.C_UnitAuras = {
	GetPlayerAuraBySpellID = function()
		auraReads = auraReads + 1
		return secret
	end,
}
_G.C_Texture = { GetAtlasInfo = function() return {} end }
_G.C_Secrets = { GetSpellAuraSecrecy = function() return 1 end }
_G.C_CurveUtil = { EvaluateColorValueFromBoolean = function(value, left, right)
	assert(type(value) == "boolean", "legacy SAO frames return ordinary visibility")
	return value and left or right
end }

local function newFrame(parent)
	local f = { parent = parent, shown = true, alpha = 1, scripts = {} }
	function f:SetScript(kind, fn) self.scripts[kind] = fn end
	function f:HookScript(kind, fn) self.scripts[kind] = fn end
	function f:SetAlpha(alpha) self.alpha = alpha end
	function f:GetAlpha() return self.alpha end
	function f:GetEffectiveAlpha()
		return self.alpha * (self.parent and self.parent:GetEffectiveAlpha() or 1)
	end
	function f:Show()
		self.shown = true
		if self.scripts.OnShow then self.scripts.OnShow(self) end
	end
	function f:Hide() self.shown = false end
	function f:IsShown() return self.shown end
	function f:IsVisible() return self.shown and (not self.parent or self.parent:IsVisible()) end
	function f:SetPoint() assert(not inCombat, "proc region is anchored before combat") end
	function f:SetSize() assert(not inCombat, "proc region is resized before combat") end
	function f:SetFrameLevel() end
	function f:GetFrameLevel() return 1 end
	function f:GetSize() return 40, 40 end
	function f:EnableMouse() end
	function f:GetChildren() end
	return f
end

_G.CreateFrame = function(kind, _, parent, template)
	assert(kind == "Frame", "screen following does not create an aura watcher")
	assert(not inCombat, "the proc controller and animation are created before combat")
	local frame = newFrame(parent)
	if template == "ActionButtonSpellAlertTemplate" then
		local loop = { plays = 0, stops = 0 }
		function loop:Play()
			self.plays = self.plays + 1
			self.playing = true
		end
		function loop:Stop()
			self.stops = self.stops + 1
			self.playing = false
		end
		function loop:IsPlaying() return self.playing end
		frame.ProcLoop = loop
	end
	frames[#frames + 1] = frame
	return frame
end

local root = newFrame()
root.overlaysInUse = {}
_G.SpellActivationOverlayAddonFrame = root
_G.SpellActivationOverlayContainerFrame = root
_G.SpellActivationOverlay_ShowOverlay = function() end
_G.SpellActivationOverlayTexture_TerminateOverlay = function() end
_G.hooksecurefunc = function(owner, key, hook)
	if type(owner) == "string" then
		owner, key, hook = _G, owner, key
	end
	local original = assert(owner[key])
	owner[key] = function(...)
		original(...)
		hook(...)
	end
end

local Flux = {
	Client = { isForever = true },
	ButtonFX = {},
	Spell = { GetName = function(id)
		if id == 5143 or id == 5144 then return "Arcane Missiles" end
	end },
	Events = { Register = function(event, fn) handlers[event] = fn end },
}
source("_FluxUI", { Flux = Flux })
local glow = Flux.ButtonFX.Glow
glow.Start()

local function button(effect, spell)
	local widget = newFrame()
	widget.FluxButton = { SpellId = spell }
	glow.EnsureSecureAura(widget, { [effect] = true })
	glow.SyncSecureAura(widget, spell, true)
	local bridge = widget._fluxSaoScreenGlow
	check(bridge and bridge.frame and bridge.frame.parent == widget,
		"the screen-authoritative proc art belongs to the action button")
	return widget, bridge.frame
end

local function paint()
	for _, frame in ipairs(frames) do
		local update = frame.scripts.OnUpdate
		if frame.shown and update then update(frame, 1 / 60) end
	end
end

local buttonFrame, proc = button(400589, 5143)
local playingSamples = 0
for _ = 1, 4800 do
	paint()
	if proc.ProcLoop:IsPlaying() then playingSamples = playingSamples + 1 end
end
check(proc.alpha == 0 and playingSamples == (before and 4800 or 0),
	"4800 samples measure animation activity while the mapped button is fully transparent")
if before then
	print("Forever SAO baseline: " .. playingSamples .. " of 4800 transparent samples running the animation")
	return
end
inCombat = true

nativeGlow = true
handlers.SPELL_ACTIVATION_OVERLAY_GLOW_SHOW(nil, 5143)
if handlers.SPELL_ACTIVATION_OVERLAY_SHOW then
	handlers.SPELL_ACTIVATION_OVERLAY_SHOW(nil, 400589)
end
SpellActivationOverlay_ShowOverlay(root, 400589)
paint()
check(proc.alpha == 0 and not glow.Want(5143),
	"stale stock, SAO, and Blizzard show signals cannot light a mapped action with no screen art")
nativeGlow = false

local left, right = newFrame(root), newFrame(root)
root.overlaysInUse[400589] = { left, right }
paint()
check(proc.alpha > 0 and proc.ProcLoop:IsPlaying(),
	"the actual legacy overlay starts the mapped flipbook on the same sample in combat")
left:SetAlpha(0)
paint()
check(proc.alpha > 0 and proc.ProcLoop.plays == 1,
	"one visible half continues the same running animation")
proc.ProcLoop:Stop() -- ActionButtonSpellAlertMixin:OnHide can stop an owned child loop.
proc:Show()
paint()
check(proc.ProcLoop:IsPlaying() and proc.ProcLoop.plays == 2,
	"the next visible sample recovers a loop stopped by native visibility")
right:SetAlpha(0)
paint()
check(proc.alpha == 0 and not proc.ProcLoop:IsPlaying(),
	"the flipbook stops when both halves reach zero alpha during fading")

local readAlpha = right.GetEffectiveAlpha
right.GetEffectiveAlpha = function() return secret end
paint()
check(proc.alpha == secret and proc.ProcLoop:IsPlaying(),
	"opaque alpha still flows to the native setter and keeps the loop available")
right.GetEffectiveAlpha = readAlpha
paint()
check(proc.alpha == 0 and not proc.ProcLoop:IsPlaying(),
	"returning from an opaque sample to public zero stops the animation")

right:SetAlpha(1)
root:SetAlpha(0)
paint()
check(proc.alpha == 0, "a faded center frame cannot leave the mapped button glowing")
root:SetAlpha(1)
root:Hide()
paint()
check(proc.alpha == 0, "a hidden SAO center frame hides the matching button glow")
root:Show()
paint()
check(proc.alpha > 0, "a restored center frame can display the active proc again")

root.overlaysInUse[400589] = nil
root.overlaysInUse[1978] = { right }
paint()
check(proc.alpha == 0, "legacy pool reuse for a different effect clears the first action")
root.overlaysInUse[1978] = nil
root.overlaysInUse[400589] = { right }
paint()
check(proc.alpha > 0, "the same frame can be recycled back to its matching spell")

glow.SyncSecureAura(buttonFrame, 5144, true)
paint()
check(proc.alpha > 0, "the proper ranked action follows the same screen spell")
glow.SyncSecureAura(buttonFrame, 116, true)
paint()
check(proc.alpha == 0, "a replaced action face cannot inherit the prior spell glow")
glow.SyncSecureAura(buttonFrame, 5143, true)
paint()
check(proc.alpha > 0, "restoring the matching action displays the active screen effect")
glow.SyncSecureAura(buttonFrame, 5143, false)
paint()
check(proc.alpha == 0 and not proc.ProcLoop:IsPlaying(), "parking clears alpha and stops the owned loop")

inCombat = false
local legacyEffects = { 1495, 14251, 7384, 6572, 402927 }
for _, id in ipairs(legacyEffects) do
	local widget, frame = button(id, id)
	inCombat = true
	root.overlaysInUse[id] = { right }
	paint()
	check(frame.alpha > 0, "an authored counter alert lights its matching spell " .. id)
	root.overlaysInUse[id] = nil
	paint()
	check(frame.alpha == 0, "a counter without its actual alert clears the matching spell " .. id)
	glow.SyncSecureAura(widget, id, false)
	inCombat = false
end

local holyWidget, holyProc = button(53672, 635)
inCombat = true
root.overlaysInUse[437063] = { right }
paint()
check(holyProc.alpha == 0, "Infusion's equivalent aura ID does not act as the screen key")
root.overlaysInUse[53672] = { right }
paint()
check(holyProc.alpha > 0, "Holy Light follows Infusion's actual SAO display ID")
SpellActivationOverlayDB.classes = { PALADIN = { glow = { [53672] = { [635] = false } } } }
paint()
check(holyProc.alpha == 0, "the existing SAO button option gates a visible legacy alert")
glow.SyncSecureAura(holyWidget, 635, false)

nativeGlow = true
check(glow.Want(19306), "a button-only proc retains its normal native trigger")
for _, frame in ipairs(frames) do
	if frame.scripts.OnUpdate then
		check(not frame.shown, "the screen sampler stops when no relevant action remains")
	end
end
check(auraReads == 0, "exact screen following never queries a player aura")
print("Forever SAO combat signal: " .. checks .. " checks passed; transparent animation samples " .. playingSamples .. "/4800")
