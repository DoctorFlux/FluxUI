-- A protected Blizzard aura widget becomes unreadable while auras are secret.
-- Only the simulated native engine below may interpret aura identity/stack data.
local source = assert(loadfile((arg and arg[1]) or "Core/ButtonFX/Glow.lua"))
local baseline = arg and arg[2] == "--baseline"
local checks = 0
local function check(ok, why)
	checks = checks + 1
	assert(ok, why)
end

local inCombat, forbiddenReads, foreignGetterCalls = false, 0, 0
local function forbiddenRead()
	forbiddenReads = forbiddenReads + 1
	error("calling 'IsVisible' on bad self (Attempt to access forbidden object from code tainted by an AddOn - Usage: local isVisible = self:IsVisible())")
end

local secretValues = {}
local function secret(value)
	local token = {}
	secretValues[token] = value
	return token
end

local function valueOf(value)
	if type(value) == "table" then
		local decoded = secretValues[value]
		assert(decoded ~= nil, "test graphics API expected an opaque alpha")
		return decoded
	end
	return value
end

_G.issecretvalue = function(value) return secretValues[value] ~= nil end
_G.InCombatLockdown = function() return inCombat end
_G.SpellActivationOverlayLABBinder = {}
_G.SpellActivationOverlayDB = { alert = { enabled = true }, glow = { enabled = true } }
_G.C_Texture = { GetAtlasInfo = function() return {} end }
_G.C_Secrets = {
	GetSpellAuraSecrecy = function() return 2 end,
	ShouldAurasBeSecret = function() return inCombat end,
}
_G.C_AddOns = {
	IsAddOnLoaded = function() return true end,
	LoadAddOn = function() return true end,
}
_G.C_SpellActivationOverlay = { IsSpellOverlayed = function() return true end }
_G.C_UnitAuras = setmetatable({}, { __index = function()
	error("Flux must leave aura-data inspection to Blizzard")
end })
_G.C_CurveUtil = { EvaluateColorValueFromBoolean = function(visible, ifShown, ifHidden)
	return valueOf(visible) and ifShown or ifHidden
end }
_G.hooksecurefunc = function(tbl, key, hook)
	local original = assert(tbl[key])
	tbl[key] = function(...)
		original(...)
		hook(...)
	end
end

local drivers, containers, created = {}, {}, 0
local blockedScripts = 0
local blockedTargets = 0
local function newFrame(kind, parent, template)
	local frame = { kind = kind, parent = parent, template = template, shown = true, alpha = 1 }
	frame.restricted = kind == "AuraButton" or (parent and parent.restricted)
	if frame.restricted and template == "ActionButtonSpellAlertTemplate" then
		blockedScripts = blockedScripts + 2
	end
	function frame:SetPoint() end
	function frame:ClearAllPoints() end
	function frame:SetSize(width, height) self.width, self.height = width, height end
	function frame:SetAllPoints() end
	function frame:EnableMouse() end
	function frame:SetFrameLevel() end
	function frame:SetFrameStrata() end
	function frame:SetIgnoreParentAlpha() end
	function frame:SetAlpha(alpha) self.alpha = valueOf(alpha) end
	function frame:GetAlpha() return self.alpha end
	function frame:GetEffectiveAlpha() return self.alpha end
	function frame:Show() self.shown = true end
	function frame:Hide() self.shown = false end
	function frame:IsShown() return self.shown end
	function frame:IsVisible() return self.shown end
	function frame:SetShown(visible) self.shown = visible end
	function frame:SetScript(kind, fn)
		assert(not self.restricted, "blocked by secret aspects")
		if kind == "OnUpdate" then
			self.sample = fn
			if fn then drivers[self] = true end
		end
	end
	frame.ProcLoop = {
		Play = function(self) self.playing = true end,
		Stop = function(self) self.playing = false end,
		IsPlaying = function(self) return self.playing end,
	}
	function frame:CreateTexture()
		return {
			parent = self,
			SetAtlas = function(self, atlas) self.atlas = atlas end,
			SetAlpha = function(self, alpha) self.alpha = alpha end,
			SetAllPoints = function() end,
		}
	end
	function frame:CreateAnimationGroup()
		local group = self.ProcLoop
		group.parent = self
		function group:SetLooping(looping) self.looping = looping end
		function group:CreateAnimation(kind)
			local animation = setmetatable({}, { __index = function(_, setter)
				return function(self, value) self[setter:sub(4)] = value end
			end })
			function animation:GetTarget()
				if rawget(self, "ChildKey") then
					blockedTargets = blockedTargets + 1
					error("GetForbiddenObjectTable: tainted animation target lookup")
				end
				return rawget(self, "Target")
			end
			self[kind] = animation
			return animation
		end
		return group
	end
	return frame
end

local playerAuras = {}
local targets = { frozen = { [122] = 0 }, unfrozen = {}, otherFrozen = { [865] = 0 } }
local currentTarget = "unfrozen"

local function applyAuraSlot(container, slot)
	local button = slot.button
	local auras = container.unit == "player" and playerAuras or targets[currentTarget]
	local stacks
	if container.enabled and slot.enabled and auras then
		for spellID in pairs(slot.options.candidateFilters.includeSpellIDs) do
			if auras[spellID] ~= nil then
				stacks = auras[spellID]
				break
			end
		end
	end
	button.shown = stacks ~= nil
	if button.applicationBar then
		button.applicationBar.shown = (stacks or 0) >= button.barOptions.minApplications
	end
	for _, animation in ipairs(button.shownAnimations) do
		if button.shown then
			animation:Play()
		else
			animation:Stop()
		end
	end
end

_G.CreateFrame = function(kind, _, parent, template)
	assert(not inCombat, "display bridge must prepare art and its native rules outside combat")
	created = created + 1
	local frame = newFrame(kind, parent, template)
	if kind == "StatusBar" then
		-- The secure engine changes the application bar; add-on code may not
		-- poll its visibility as an indirect view of the aura assignment.
		frame.IsShown = forbiddenRead
		frame.IsVisible = forbiddenRead
		function frame:SetFillStyle() end
	end
	if kind ~= "AuraContainer" then
		return frame
	end

	assert(template == "CustomAuraContainerTemplate", "use Blizzard's public setup template")
	containers[#containers + 1] = frame
	frame.enabled = true
	frame.slots = {}
	frame.rebuilds = 0
	function frame:SetEditModePreviewEnabled() end
	function frame:SetUnit(unit) self.unit = unit end
	function frame:SetEnabled(enabled) self.enabled = enabled end
	function frame:IsEnabled() return self.enabled end
	function frame:SetAuraSlotEnabled(key, enabled) self.slots[key].enabled = enabled end
	function frame:SetAuraSlotCandidateFilters(key, filters) self.slots[key].options.candidateFilters = filters end
	function frame:IsAuraSlotEnabled(key) return self.slots[key].enabled end
	function frame:GetUnit() return self.unit end
	function frame:UpdateAllAuras()
		self.rebuilds = self.rebuilds + 1
		for _, slot in pairs(self.slots) do
			applyAuraSlot(self, slot)
		end
	end
	function frame:AddAuraSlot(key, filter, options)
		assert(not self.slots[key], "each native rule needs a distinct slot key")
		local button = newFrame("AuraButton", self)
		button.IsVisible = forbiddenRead
		button.IsShown = forbiddenRead
		button.shownAnimations = {}
		function button:SetApplicationBar(bar, barOptions)
			assert(bar.kind == "StatusBar", "stack thresholds belong to the native application bar")
			self.applicationBar, self.barOptions = bar, barOptions
		end
		function button:AddAuraShownAnimation(animation)
			for _, regionAnimation in ipairs({ animation.Alpha, animation.FlipBook }) do
				local target = assert(regionAnimation:GetTarget(), "native adoption needs a target region")
				assert(target.parent == animation.parent, "animation target belongs to its proc display")
			end
			self.shownAnimations[#self.shownAnimations + 1] = animation
		end
		if options.initializeFrame then options.initializeFrame(button) end
		self.slots[key] = { filter = filter, options = options, button = button, enabled = true }
		applyAuraSlot(self, self.slots[key])
		return button
	end
	return frame
end

local function sample()
	for driver in pairs(drivers) do
		if driver.shown and driver.sample then driver.sample(driver, 1 / 60) end
	end
end

local function engineMakesAuraChanges(unit)
	for _, container in ipairs(containers) do
		if container.unit == unit then
			for _, slot in pairs(container.slots) do
				applyAuraSlot(container, slot)
			end
		end
	end
end

local function effectiveAlpha(frame)
	local value = 1
	while frame do
		if frame.shown == false then return 0 end
		value = value * (frame.alpha or 1)
		frame = frame.parent
	end
	return value
end

local function spellWidget(spellID)
	return {
		FluxButton = { SpellId = spellID },
		GetSize = function() return 44, 44 end,
		GetFrameLevel = function() return 2 end,
		GetAlpha = function() return 1 end,
		GetEffectiveAlpha = function() return 1 end,
		IsVisible = function() return true end,
		IsShown = function() return true end,
	}
end

local function loadGlow()
	local handlers = {}
	local flux = {
		Client = { isForever = true },
		ButtonFX = {},
		Spell = { GetName = function(id)
			return ({ [400640] = "Ice Lance", [11366] = "Pyroblast", [116] = "Frostbolt" })[id]
		end },
		Events = {
			Register = function(event, fn) handlers[event] = fn end,
			RegisterUnit = function(event, unit, fn) handlers[event] = fn end,
		},
	}
	source("_FluxUI", { Flux = flux })
	local glow = flux.ButtonFX.Glow
	glow.Start()
	return glow, handlers
end

local centerRoot = { alpha = secret(0.65), shown = true }
function centerRoot:GetEffectiveAlpha() return self.alpha end
function centerRoot:GetAlpha() return self.alpha end
function centerRoot:IsVisible() return self.shown end
function centerRoot:IsShown() return self.shown end
_G.SpellActivationOverlayContainerFrame = centerRoot
_G.SpellActivationOverlayAddonFrame = centerRoot

local function item(effectID, unit, filter, stackHash, spells)
	local foreignBar = { IsVisible = forbiddenRead, IsShown = forbiddenRead, GetEffectiveAlpha = forbiddenRead }
	local key = "item_container:" .. unit .. "_nomacro_spell:" .. effectID .. "_hash:" .. stackHash .. "_pos:Top_index_1"
	local sourceOptions = { minApplications = stackHash, maxApplications = stackHash == 0 and 1 or stackHash }
	local result = {
		id = key, spellID = effectID, unit = unit, filter = filter, includeSpellIDs = spells,
		internallyEnabled = true, slotKeys = { key },
		auraButtons = { { GetApplicationBar = function()
			foreignGetterCalls = foreignGetterCalls + 1
			return foreignBar, sourceOptions
		end } },
	}
	result.container = { IsAuraSlotEnabled = function() return result.internallyEnabled end }
	return result
end

local freeze = item(5276, "target", "HARMFUL|PLAYER", 0, { [5276] = true, [122] = true, [865] = true })
local frost = item(400670, "player", "HELPFUL", 0, { [400670] = true, [400671] = true })
local heatOne = item(400625, "player", "HELPFUL", 1, { [400625] = true })
local heatThree = item(400625, "player", "HELPFUL", 3, { [400625] = true })
_G.SpellActivationOverlayAddon = {
	Frame = centerRoot,
	AddGlow = function() end,
	AddGlowNumber = function() end,
	RemoveGlow = function() end,
	Hash = { new = function(_, hash)
		return { getAuraStacks = function() return hash end }
	end },
	AuraContainer = { items = { freeze = freeze, frost = frost, heatOne = heatOne, heatThree = heatThree } },
}

local iceLance = spellWidget(400640)
local glow, handlers = loadGlow()
glow.EnsureSecureAura(iceLance, { [5276] = true, [400670] = true })
check(blockedScripts == 0, "restricted proc displays do not load the Blizzard alert's frame scripts")
check(blockedTargets == 0, "native adoption never resolves a tainted child key")
glow.SyncSecureAura(iceLance, 400640, true)
inCombat = true
-- Regress the original call before asserting details of the replacement.
sample()
inCombat = false

local function findDriver(widget, effectID, minimum)
	local record = assert(widget._fluxSaoScreenGlow, "button has no display owner")
	for rule, binding in pairs(assert(record.secure, "button has no native slot bindings")) do
		if rule.effectID == effectID and (minimum == nil or rule.minimum == minimum) then
			local _, slot = next(binding.container.slots)
			assert(slot, "native binding is missing its slot")
			local _, animation = next(slot.button.shownAnimations)
			assert(animation, "native rule is missing its animation")
			local art = assert(animation.parent, "native loop must be owned by the proc display")
			assert(art.parent == (slot.button.applicationBar or slot.button), "loop follows the aura or stack gate")
			local texture = animation.FlipBook:GetTarget()
			assert(texture == animation.Alpha:GetTarget() and texture.atlas == "UI-HUD-ActionBar-Proc-Loop-Flipbook"
				and texture.alpha == 0 and math.abs(art.width - 61.6) < 0.001,
				"retain the dark base texture, Blizzard atlas and button-relative size")
			assert(animation.looping == "REPEAT" and animation.FlipBook.Duration == 1
				and animation.FlipBook.FlipBookRows == 6 and animation.FlipBook.FlipBookColumns == 5
				and animation.FlipBook.FlipBookFrames == 30 and animation.Alpha.ToAlpha == 1,
				"retain the one-second Blizzard flipbook and its active alpha")
			return binding, slot, animation
		end
	end
	error("could not find native display rule for " .. effectID)
end

local function glowAlpha(binding, slot, animation)
	if not animation.playing then return 0 end
	return effectiveAlpha(slot.button.applicationBar or slot.button)
end

local freezeDriver, freezeSlot, freezeLoop = findDriver(iceLance, 5276, 0)
local frostDriver, frostSlot, frostLoop = findDriver(iceLance, 400670, 0)
local function freezeAlpha() return glowAlpha(freezeDriver, freezeSlot, freezeLoop) end
local function frostAlpha() return glowAlpha(frostDriver, frostSlot, frostLoop) end

check(freezeDriver.holder.parent == iceLance and frostDriver.holder.parent == iceLance,
	"native glow holders inherit the movement and visibility of their own action face")
check(freezeDriver.container.unit == "target" and freezeSlot.filter == "HARMFUL|PLAYER"
	and freezeSlot.options.candidateFilters.includeSpellIDs[122],
	"Freeze uses SAO target token, exact filter, and registered aliases")
check(frostDriver.container.unit == "player" and frostSlot.filter == "HELPFUL"
	and frostSlot.options.candidateFilters.includeSpellIDs[400671],
	"Fingers of Frost uses SAO's independent player rule")
check(not glow.Want(400640), "native activation cannot independently light a mapped proc")
check(glow.Want(116), "a spell without an SAO screen mapping still uses its native signal")
check(freezeAlpha() == 0 and frostAlpha() == 0, "absent aura assignments leave the prepared displays dark")

inCombat = true
local prepared = created
local function retarget(target)
	currentTarget = target
	-- Deliberately no UNIT_AURA for either the old or new target.
	assert(handlers.PLAYER_TARGET_CHANGED)("PLAYER_TARGET_CHANGED")
	sample()
end
retarget("frozen")
check(freezeAlpha() == 0.65, "an already frozen target lights Ice Lance on target change")
retarget("unfrozen")
check(freezeAlpha() == 0, "a target switch discards the previous native assignment")
retarget("otherFrozen")
check(freezeAlpha() == 0.65, "a different registered Freeze alias can light Ice Lance")
retarget(nil)
check(freezeAlpha() == 0, "clearing target removes the native Freeze glow")
playerAuras[400671] = 1
engineMakesAuraChanges("player")
sample()
check(frostAlpha() == 0.65 and freezeAlpha() == 0, "player proc survives independently")
centerRoot.alpha = secret(0)
sample()
check(frostAlpha() == 0, "a fully faded center overlay masks the native glow")
centerRoot.alpha = secret(0.5)
sample()
check(frostAlpha() == 0.5, "the native glow follows the changed center alpha")
centerRoot.shown = false
sample()
check(frostAlpha() == 0, "a hidden center frame masks the native glow even with nonzero alpha")
centerRoot.shown = true
sample()
check(frostAlpha() == 0.5, "the same native assignment can show again with the center frame")
SpellActivationOverlayDB.alert.enabled = false
sample()
check(frostAlpha() == 0, "disabling center alerts masks live native buttons")
SpellActivationOverlayDB.alert.enabled = true
sample()
check(frostAlpha() == 0.5, "reenabling center alerts restores the active display")
frost.internallyEnabled = false
sample()
check(frostAlpha() == 0, "disabling the particular SAO slot masks only its source")
frost.internallyEnabled = true
sample()
check(frostAlpha() == 0.5, "the source setting can reenable its native glow")
glow.SyncSecureAura(iceLance, 116, true)
sample()
check(frostAlpha() == 0 and created == prepared, "paging masks the old glow without creating frames in combat")
glow.SyncSecureAura(iceLance, 400640, true)
sample()
check(frostAlpha() == 0.5, "paging back uses Blizzard's existing native assignment")
glow.SyncSecureAura(iceLance, 400640, false)
sample()
check(frostAlpha() == 0, "parking the face clears its glow")

inCombat = false
local pyro = spellWidget(11366)
glow.EnsureSecureAura(pyro, { [400625] = true })
glow.SyncSecureAura(pyro, 11366, true)
local lowDriver, lowSlot, lowLoop = findDriver(pyro, 400625, 1)
local highDriver, highSlot, highLoop = findDriver(pyro, 400625, 3)
local function lowAlpha() return glowAlpha(lowDriver, lowSlot, lowLoop) end
local function highAlpha() return glowAlpha(highDriver, highSlot, highLoop) end
check(lowSlot.button.barOptions.minApplications == 1 and highSlot.button.barOptions.minApplications == 3,
	"each source's threshold is delegated to Blizzard's application bar")
inCombat = true
playerAuras[400625] = 1
engineMakesAuraChanges("player")
sample()
check(lowAlpha() == 0.5 and highAlpha() == 0, "a visible one-stack tier can light Pyroblast")
playerAuras[400625] = 3
engineMakesAuraChanges("player")
sample()
check(lowAlpha() == 0.5 and highAlpha() == 0, "stack variants share one lowest enabled glow")
heatOne.internallyEnabled = false
sample()
check(lowAlpha() == 0 and highAlpha() == 0.5, "the next enabled stack tier can take over")
playerAuras[400625] = 2
engineMakesAuraChanges("player")
sample()
check(lowAlpha() == 0 and highAlpha() == 0, "the disabled low tier cannot light the button early")
playerAuras[400625] = nil
engineMakesAuraChanges("player")
sample()
check(lowAlpha() == 0 and highAlpha() == 0, "the glow clears on native aura removal")

-- Keep the root visible as SAO does after its out-of-combat alpha fade.
inCombat = false
local counter = spellWidget(1495)
glow.EnsureSecureAura(counter, { [1495] = true })
glow.SyncSecureAura(counter, 1495, true)
local counterState = assert(counter._fluxSaoScreenGlow)
centerRoot.overlaysInUse = { [1495] = { {
	IsVisible = function() return centerRoot.shown end,
	GetEffectiveAlpha = function() return centerRoot.alpha end,
} } }

local originalPairs, readRootAlpha = pairs, centerRoot.GetEffectiveAlpha
local watched = { [pyro._fluxSaoScreenGlow.secure] = true, [counterState.secure] = true }
local traversals, rootReads = 0, 0
_G.pairs = function(value)
	if watched[value] then traversals = traversals + 1 end
	return originalPairs(value)
end
function centerRoot:GetEffectiveAlpha()
	rootReads = rootReads + 1
	return readRootAlpha(self)
end

inCombat = true
playerAuras[400625] = 3
engineMakesAuraChanges("player")
centerRoot.alpha = secret(0.75)
sample()
check(highAlpha() == 0.75 and counterState.frame.alpha == 0.75,
	"secure and ordinary routes both show for an opaque active root")
centerRoot.alpha = 0
sample()
check(highAlpha() == 0 and counterState.frame.alpha == 0 and not counterState.frame.ProcLoop:IsPlaying(),
	"the first readable zero clears both routes and stops the ordinary loop")
local beforeReads, beforeTraversals = rootReads, traversals
for _ = 1, 4800 do sample() end
local settledReads, settledTraversals = rootReads - beforeReads, traversals - beforeTraversals
print(("METRIC settled zero root_reads=%d face_traversals=%d"):format(settledReads, settledTraversals))
check(settledReads == 4800 and settledTraversals == (baseline and 9600 or 0),
	"each frame still samples the root while settled face traversal stops")

inCombat = false
local newLance = spellWidget(400640)
glow.EnsureSecureAura(newLance, { [400670] = true })
glow.SyncSecureAura(newLance, 400640, true)
local newDriver, newSlot, newLoop = findDriver(newLance, 400670, 0)
inCombat = true
playerAuras[400671] = 2
engineMakesAuraChanges("player")
sample()
check(newDriver.holder.alpha == 0 and glowAlpha(newDriver, newSlot, newLoop) == 0,
	"newly prepared secure arms stay dark when a native aura arrives while the root is zero")

centerRoot.shown, centerRoot.alpha = false, 0.6
sample()
check(highAlpha() == 0 and counterState.frame.alpha == 0,
	"positive alpha under an invisible root cannot wake either route")
centerRoot.shown, centerRoot.alpha = true, secret(0.6)
sample()
check(highAlpha() == 0.6 and counterState.frame.alpha == 0.6 and newDriver.holder.alpha == 0.6,
	"the first opaque sample after showing restores all current matches")
centerRoot.alpha = secret(0)
sample()
check(counterState.frame.ProcLoop:IsPlaying(), "an opaque zero stays on the existing secret-safe path")
centerRoot.alpha = 0
sample()
check(not counterState.frame.ProcLoop:IsPlaying(), "a readable zero clears the prior opaque output")
centerRoot.alpha = 0.4
sample()
check(highAlpha() == 0.4 and counterState.frame.alpha == 0.4,
	"a positive alpha wake needs no visibility event")
SpellActivationOverlayDB.alert.enabled = false
sample()
check(highAlpha() == 0 and counterState.frame.alpha == 0, "disabled alerts still clear both routes")
SpellActivationOverlayDB.alert.enabled = true
centerRoot.alpha = 0.5
sample()
check(highAlpha() == 0.5 and counterState.frame.alpha == 0.5, "reenabling wakes on the first sampled frame")

_G.pairs, centerRoot.GetEffectiveAlpha = originalPairs, readRootAlpha
centerRoot.overlaysInUse = nil

-- If namespace capture isn't available, use the documented declarations of
-- the verified installed package. The fallback still uses only native slots.
inCombat = false
_G.SpellActivationOverlayAddon = nil
local packagedVersion = "3.0.0"
C_AddOns.GetAddOnMetadata = function(addon, field)
	if addon == "SpellActivationOverlay" and field == "Version" then return packagedVersion end
end
local packagedGlow, packagedHandlers = loadGlow()
local packagedLance = spellWidget(400640)
packagedGlow.EnsureSecureAura(packagedLance, { [5276] = true })
packagedGlow.SyncSecureAura(packagedLance, 400640, true)
local packagedFreeze, packagedSlot, packagedLoop = findDriver(packagedLance, 5276, 0)
check(packagedFreeze.container.unit == "target" and packagedSlot.filter == "HARMFUL"
	and packagedSlot.options.candidateFilters.includeSpellIDs[122],
	"the exact package fallback uses the documented target filter and aliases")
inCombat = true
currentTarget = "frozen"
packagedHandlers.PLAYER_TARGET_CHANGED("PLAYER_TARGET_CHANGED")
sample()
check(glowAlpha(packagedFreeze, packagedSlot, packagedLoop) == 0.5,
	"the installed package fallback still renders through native combat assignment")
inCombat = false
packagedVersion = "3.0.1"
local unknownGlow = loadGlow()
local unknownLance = spellWidget(400640)
unknownGlow.EnsureSecureAura(unknownLance, { [5276] = true })
check(not next(assert(unknownLance._fluxSaoScreenGlow).secure),
	"unrecognized package versions do not inherit static rules from the 3.0.0 fallback")
check(forbiddenReads == 0 and foreignGetterCalls == 0,
	"neither foreign visual properties nor foreign application-bar metadata was sampled")

print("Forever SAO AuraContainer: " .. checks .. " checks passed")
