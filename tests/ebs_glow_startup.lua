-- Actual Paint/Glow integration; desktop Lua does not model native taint or art.
-- Grid startup owners are real; inventory selection and grid geometry are fixtures.
local checks = 0
local function check(value, message)
	checks = checks + 1
	assert(value, message)
end
local noop = function() end
local paintPath = (arg and arg[1]) or "ExtraButtonSystem/Engine/Paint.lua"
local glowPath = (arg and arg[2]) or "Core/ButtonFX/Glow.lua"

local function fixture(profile)
	local env = setmetatable({}, { __index = _G })
	env._G, env.FluxButton = env, {}
	env.combat, env.proc = false, false
	env.frames, env.handlers, env.modules, env.login = {}, {}, {}, {}
	env.writes = { births = 0, screenFrames = 0, alpha = 0, forbidden = 0 }
	env.InCombatLockdown = function() return env.combat end
	local secret = {}
	env.issecretvalue = function(value) return value == secret end
	env.secret = secret
	env.C_Texture = { GetAtlasInfo = function()
		return profile.screen and {} or nil
	end }
	if not profile.classic then
		env.C_SpellActivationOverlay = { IsSpellOverlayed = function(id)
			return env.proc and id == 5143
		end }
	end
	if profile.forever then
		env.C_UnitAuras = setmetatable({}, { __index = function()
			return function()
				env.writes.auraReads = (env.writes.auraReads or 0) + 1
				error("SAO-supported button paint must not read aura data in addon Lua")
			end
		end })
	end
	if profile.community then
		env.SpellActivationOverlayLABBinder = {}
		env.SpellActivationOverlayDB = { glow = { enabled = true } }
		env.overlays = {}
		env.overlayAlpha = 1
		env.SpellActivationOverlayAddonFrame = {
			GetEffectiveAlpha = function() return env.overlayAlpha end,
			overlaysInUse = env.overlays,
		}
	end
	local nativeRecipe = profile.secureRecipe or profile.packagedVersion
	if nativeRecipe then
		env.writes.nativeContainers, env.writes.foreignReads = 0, 0
		env.targetAuras, env.playerAuras = {}, {}
		env.C_Secrets = { GetSpellAuraSecrecy = function() return 1 end }
		env.C_AddOns = {
			IsAddOnLoaded = function() return true end,
			GetAddOnMetadata = function(name, key)
				assert(name == "SpellActivationOverlay" and key == "Version")
				return profile.packagedVersion
			end,
		}
	end
	if profile.secureRecipe then
		local function forbiddenRead()
			env.writes.foreignReads = env.writes.foreignReads + 1
			error("forbidden foreign SAO display")
		end
		local function recipe(id, unit, filter, spellID)
			return {
				id = "item_" .. unit .. "_nomacro_spell:" .. id .. "_hash:123_pos:Left",
				spellID = id, unit = unit, filter = filter, includeSpellIDs = { [spellID] = true },
				internallyEnabled = true, auraButtons = { { GetApplicationBar = forbiddenRead } },
			}
		end
		env.freezeRecipe = recipe(5276, "target", "HARMFUL", 778002)
		env.fingersRecipe = recipe(400670, "player", "HELPFUL", 400670)
		env.SpellActivationOverlayAddon = {
			AddGlow = noop, AddGlowNumber = noop, RemoveGlow = noop,
			Hash = { new = function(_, hash)
				assert(hash == 123)
				return { getAuraStacks = function() return 0 end }
			end },
			AuraContainer = { items = { freeze = env.freezeRecipe, fingers = env.fingersRecipe } },
		}
	end
	if profile.screen then
		env.C_CurveUtil = {
			EvaluateColorValueFromBoolean = function(value, yes, no)
				return value and yes or no
			end,
		}
	end
	local function animation()
		return {
			Play = function(self) self.playing = true end,
			Stop = function(self) self.playing = false end,
			IsPlaying = function(self) return self.playing or false end,
			SetScript = function(self, key, fn) self[key] = fn end,
			GetScript = function(self, key) return self[key] end,
		}
	end
	local function outsideCombat(message)
		if env.combat then
			env.writes.forbidden = env.writes.forbidden + 1
			error(message or "protected operation in combat")
		end
	end
	local function frame(kind, name, parent, template)
		if kind == "AuraContainer" then
			assert(nativeRecipe, "ordinary fixture has no secure SAO descriptor")
			env.writes.nativeContainers = env.writes.nativeContainers + 1
		end
		if template then
			outsideCombat("native descendant created in combat")
		end
		local f = { parent = parent, shown = true, alpha = 1, scripts = {}, events = {} }
		function f:SetAllPoints() outsideCombat("anchor written in combat") end
		function f:SetPoint() outsideCombat("anchor written in combat") end
		function f:ClearAllPoints() outsideCombat("anchor cleared in combat") end
		function f:SetParent(value) outsideCombat(); self.parent = value end
		function f:GetParent() return self.parent end
		function f:SetSize(w, h) outsideCombat(); self.w, self.h = w, h end
		function f:GetSize() return self.w or 36, self.h or 36 end
		function f:GetWidth() return self.w or 36 end
		function f:GetHeight() return self.h or 36 end
		function f:SetAlpha(value) self.alpha = value; env.writes.alpha = env.writes.alpha + 1 end
		function f:IsShown() return self.shown end
		function f:IsVisible() return self.shown end
		function f:Show() self.shown = true end
		function f:Hide() self.shown = false end
		function f:SetShown(value) outsideCombat(); self.shown = value end
		function f:SetEnabled(value) outsideCombat(); self.enabled = value end
		function f:SetUnit(unit) outsideCombat(); self.unit = unit end
		function f:RegisterEvent(event) self.events[event] = true end
		function f:SetScript(key, fn) self.scripts[key] = fn end
		function f:GetScript(key) return self.scripts[key] end
		function f:GetEffectiveScale() return 1 end
		f.EnableMouse, f.SetEditModePreviewEnabled = noop, noop
		function f:CreateTexture()
			return { SetAllPoints = noop, SetAtlas = noop, SetAlpha = noop }
		end
		function f:CreateAnimationGroup()
			local group = animation()
			group.SetLooping = noop
			function group:CreateAnimation()
				return setmetatable({}, { __index = function() return noop end })
			end
			return group
		end
		if template == "ActionButtonSpellAlertTemplate" then
			env.writes.screenFrames = env.writes.screenFrames + 1
			f.ProcLoop, f.ProcStartAnim = animation(), animation()
			f.ProcLoopAnim = f.ProcLoop
		elseif kind == "AuraContainer" then
			function f:AddAuraSlot(_, filter, options)
				outsideCombat("secure slot created in combat")
				local auraButton = frame("Frame", nil, self)
				function auraButton:AddAuraShownAnimation(value) self.animation = value end
				function auraButton:SetApplicationBar(bar, gate) self.applicationBar, self.gate = bar, gate end
				self.auraButton = auraButton
				self.filter, self.ids = filter, options.candidateFilters.includeSpellIDs
				options.initializeFrame(auraButton)
				return auraButton
			end
			function f:UpdateAllAuras()
				self.rebuilds = (self.rebuilds or 0) + 1
				local auras = self.unit == "target" and env.targetAuras or env.playerAuras
				local matched
				for id in pairs(self.ids or {}) do
					if auras[id] then matched = true end
				end
				local animation = self.auraButton and self.auraButton.animation
				if animation then
					if matched then animation:Play() else animation:Stop() end
				end
			end
		elseif template == "AutoCastShineTemplate" then
			f.shown = false
		end
		env.frames[#env.frames + 1] = f
		env.writes.births = env.writes.births + 1
		if name then env[name] = f end
		return f
	end
	env.CreateFrame, env.UIParent = frame, frame("Frame")
	env.hooksecurefunc = function(tbl, key, hook)
		local original = assert(tbl[key])
		tbl[key] = function(...) original(...); hook(...) end
	end
	local lbg = {
		ShowOverlayGlow = function(widget)
			widget.__LBGoverlay = widget.__LBGoverlay or frame("Frame", nil, widget)
			widget.__LBGoverlay.shown = true
		end,
		HideOverlayGlow = function(widget)
			if widget.__LBGoverlay then widget.__LBGoverlay.shown = false end
		end,
	}
	env.LibStub = function(name)
		if name == "LibButtonGlow-1.0" then return lbg end
	end
	local Flux = {
		Client = { isForever = profile.forever or false,
			isPreDF = profile.classic or false, isAnyClassic = profile.classic or false },
		EBS = {}, ButtonFX = {}, securePhaseReady = true,
		Spell = {
			GetName = function(id)
				if id == 5143 then return "Arcane Missiles" end
				if id == 400640 or id == 1240047 then return "Ice Lance" end
				if id == 116 then return "Frostbolt" end
			end,
			GetTexture = function(id) return id and id + 10000 end,
		},
		Item = { GetSpell = function(id)
			if id == 123 then return "Arcane Missiles", 5143 end
		end },
		Events = { Register = function(event, fn) env.handlers[event] = fn end },
		Module = { Register = function(name, spec) env.modules[name] = spec end },
		AfterLogin = function(fn) env.login[#env.login + 1] = fn end,
	}
	env.Flux = Flux
	env.load = function(path)
		local chunk
		if setfenv then
			chunk = setfenv(assert(loadfile(path)), env)
		else
			chunk = assert(loadfile(path, "t", env))
		end
		return chunk("_FluxUI", { Flux = Flux })
	end
	env.load(glowPath)
	env.load(paintPath)
	env.glow, env.paint = Flux.ButtonFX.Glow, Flux.EBS.Paint
	env.glow.Start()
	env.setProc = function(value)
		env.proc = value
		local event = value and "SPELL_ACTIVATION_OVERLAY_GLOW_SHOW" or "SPELL_ACTIVATION_OVERLAY_GLOW_HIDE"
		assert(env.handlers[event])(nil, 5143)
	end
	env.setScreen = function(effect, visible)
		env.overlays[effect] = visible and { {
			IsVisible = function() return true end,
			GetEffectiveAlpha = function() return 1 end,
		} } or nil
	end
	env.tickGlow = function()
		for _, frame in ipairs(env.frames) do
			if frame.shown and frame.scripts.OnUpdate then
				frame.scripts.OnUpdate(frame, 0.016)
			end
		end
	end
	env.button = function(kind)
		local btn = { ActionType = kind, Texture = 15143, MacroMode = "" }
		if kind == "spell" then btn.SpellId, btn.ActionValue = 5143, 5143 end
		if kind == "item" then btn.ItemId, btn.ActionValue = 123, 123 end
		if kind == "macrotext" then
			btn.MacroMode, btn.SpellId, btn.MacroBody = "spell", 5143, "/cast Arcane Missiles"
		end
		btn.Widget = frame("Button")
		btn.Widget.FluxButton = btn
		return btn
	end
	return env
end

local profiles = {
	{ name = "Retail" },
	{ name = "Forever without community SAO", forever = true },
	{ name = "Forever with SAO, no screen capability", forever = true, community = true },
	{ name = "Forever with SAO screen sampling", forever = true, community = true, screen = true },
	{ name = "Classic Era capability set", classic = true },
	{ name = "Classic progression capability set", classic = true },
	{ name = "original Wrath capability set", classic = true },
}

for _, profile in ipairs(profiles) do
	local env = fixture(profile)
	local buttons = {}
	for _, kind in ipairs({ "", "spell", "item", "macrotext" }) do
		local btn = env.button(kind)
		buttons[#buttons + 1] = btn
		env.paint.UpdateGlow(btn)
		check(not btn._glowing, profile.name .. ": inactive " .. kind .. " startup")
	end
	check(env.writes.screenFrames == (profile.screen and 3 or 0),
		profile.name .. ": display frames prepare for eligible spell/item/macro faces")
	env.setProc(true)
	for _, combat in ipairs({ false, true }) do
		env.combat = combat
		for index, btn in ipairs(buttons) do
			env.paint.UpdateGlow(btn)
			local ordinary = index > 1 and not profile.community
			check(btn._glowing == ordinary, profile.name .. ": native proc routes only to ordinary faces")
			if ordinary then check(env.glow.IsLive(btn.Widget), profile.name .. ": requested glow rendered") end
		end
	end
	if profile.screen then
		env.tickGlow()
		check(buttons[2].Widget._fluxSaoScreenGlow.frame.alpha == 0,
			"active native signal alone cannot light a mapped spell")
		env.setScreen(400589, true)
		env.tickGlow()
		for index = 2, #buttons do
			check(buttons[index].Widget._fluxSaoScreenGlow.frame.alpha == 1,
				"SAO screen activates the mapped spell, item, or macro face")
		end
		env.setScreen(400589, false)
		env.tickGlow()
		check(buttons[2].Widget._fluxSaoScreenGlow.frame.alpha == 0,
			"removing the actual SAO display clears even while the native signal is active")
	end
	env.setProc(false)
	for _, btn in ipairs(buttons) do
		env.paint.UpdateGlow(btn)
		check(not btn._glowing and not env.glow.IsLive(btn.Widget), profile.name .. ": proc clears")
	end
	local births = env.writes.births
	for _ = 1, 20 do
		for _, btn in ipairs(buttons) do env.paint.UpdateGlow(btn) end
	end
	check(env.writes.births == births, profile.name .. ": settled combat refresh creates no frames")
	check(env.writes.forbidden == 0, profile.name .. ": no protected attempts concealed by pcall")
	env.combat = false
	-- Each real startup owner invokes real Paint/Glow via the inventory-module
	-- fixture. This catches failures previously hidden by a mocked Paint.Flush.
	local created = 0
	local function create()
		for _, kind in ipairs({ "", "spell", "item", "macrotext" }) do
			env.paint.UpdateGlow(env.button(kind))
		end
		created = created + 1
	end
	for _, name in ipairs({ "FluxCombatBandage", "FluxCombatHealPotion", "FluxCombatManaPotion",
		"FluxCombatManaGem", "FluxCombatHealthstone", "FluxCombatAmmo", "FluxNCHearthstone",
		"FluxNCMount", "FluxNCTeleportPortal", "FluxNCWater", "FluxNCFood", "FluxNCConsumables",
		"FluxNCUtilitySlotsManager" }) do
		env[name] = { Create = create, Register = create, OnNonCombatGridReady = create }
	end
	local function grid()
		return { Frame = env.CreateFrame("Frame"), BeginLayout = noop, EndLayout = noop,
			Relayout = noop, Show = noop }
	end
	env.FluxCombatGrid, env.FluxNonCombatGrid = { New = grid }, { New = grid }
	env.load("ExtraButtonSystem/CombatGrid/GridManager.lua")
	env.load("ExtraButtonSystem/NonCombatGrid/GridInit.lua")
	env.combat = true
	check(env.modules.CombatGrid.OnEnable() == false and env.modules.NonCombatGrid.OnEnable() == false,
		profile.name .. ": startup waits for combat end")
	check(created == 0, profile.name .. ": combat startup creates no buttons")
	env.combat = false
	check(env.modules.CombatGrid.OnEnable() and env.modules.NonCombatGrid.OnEnable(),
		profile.name .. ": both grid owners finish real Paint/Glow startup")
	check(created == 13, profile.name .. ": all combat/noncombat modules registered")
	check(env.FluxCombatManager._startupReady and env.FluxNonCombatAPI._startupReady,
		profile.name .. ": readiness published only after registrations")
	env.modules.CombatGrid.OnEnable(); env.modules.NonCombatGrid.OnEnable()
	check(created == 13, profile.name .. ": repeated enable does not register twice")
	check(not env.writes.auraReads, profile.name .. ": startup and proc paint never query unit auras")
	-- Paint accepts older implementations with no bridge. A prepared secure
	-- container still belongs to its own Glow module, so retain that module's
	-- internal Sync dependency while exercising optional Paint hooks.
	local ensureSecureAura = env.glow.EnsureSecureAura
	env.glow.EnsureSecureAura = nil
	env.glow.CollectSecureAuraSpell, env.glow.CollectSecureAuraText = nil, nil
	if not profile.screen then env.glow.SyncSecureAura = nil end
	env.setProc(true)
	for _, btn in ipairs(buttons) do env.paint.UpdateGlow(btn) end
	check(buttons[2]._glowing == not profile.community
		and env.glow.IsLive(buttons[2].Widget) == not profile.community,
		profile.name .. ": optional bridge absence preserves other glow routes")
	env.setProc(false)
	for _, btn in ipairs(buttons) do env.paint.UpdateGlow(btn) end
	-- Isolated early-load capability absence must also short-circuit safely.
	env.InCombatLockdown = nil
	env.glow.EnsureSecureAura = ensureSecureAura
	env.paint.UpdateGlow(env.button(""))
	check(true, profile.name .. ": absent combat API does not call nil")
end

local frostEnv = fixture({ forever = true, community = true, screen = true })
local frostMacro = frostEnv.button("macrotext")
frostMacro.SpellId = 116
frostMacro.MacroBody = "/cast [mod:shift] Ice Lance; Frostbolt"
frostEnv.paint.UpdateGlow(frostMacro)
local frostArt = assert(frostMacro.Widget._fluxSaoScreenGlow.frame)
check(frostEnv.writes.screenFrames == 1 and frostArt.alpha == 0,
	"EBS prewarms one display for the inactive Ice Lance branch")
local frostBirths = frostEnv.writes.births
frostEnv.combat = true
frostEnv.setScreen(5276, true)
frostEnv.tickGlow()
check(frostArt.alpha == 0, "Frostbolt stays dark while the Freeze overlay is visible")
frostMacro.SpellId = 1240047
frostEnv.paint.UpdateGlow(frostMacro)
frostEnv.tickGlow()
check(frostArt.alpha == 1 and frostArt.ProcLoop.playing,
	"EBS combat modifier reveals the displayed Freeze effect for selected Ice Lance")
frostEnv.setScreen(5276, false)
frostEnv.tickGlow()
check(frostArt.alpha == 0, "when SAO clears Freeze after a target change the current face goes dark")
frostEnv.setScreen(400670, true)
frostEnv.tickGlow()
check(frostArt.alpha == 1, "the Fingers of Frost center display can independently light Ice Lance")
frostMacro.SpellId = 116
frostEnv.paint.UpdateGlow(frostMacro)
frostEnv.tickGlow()
check(frostArt.alpha == 0 and not frostArt.ProcLoop.playing
	and frostEnv.writes.births == frostBirths and frostEnv.writes.forbidden == 0,
	"EBS combat modifier masks the former proc and parks its animation without protected operations")

local nativeEnv = fixture({ forever = true, community = true, screen = true, secureRecipe = true })
local nativeMacro = nativeEnv.button("macrotext")
nativeMacro.SpellId = 116
nativeMacro.MacroBody = "/cast [mod:shift] Ice Lance; Frostbolt"
nativeEnv.paint.UpdateGlow(nativeMacro)
local nativeState = assert(nativeMacro.Widget._fluxSaoScreenGlow)
local freeze, fingers
for rule, arm in pairs(nativeState.secure or {}) do
	if rule.effectID == 5276 then freeze = arm end
	if rule.effectID == 400670 then fingers = arm end
end
check(freeze and fingers and nativeEnv.writes.nativeContainers == 2,
	"the EBS macro prewarms one owned native container for each protected descriptor")
check(freeze.container.unit == "target" and freeze.container.filter == "HARMFUL"
	and freeze.container.ids[778002] and not freeze.container.ids[122],
	"owned target container uses the actual registered source ids")
check(fingers.container.unit == "player" and fingers.container.filter == "HELPFUL"
	and fingers.container.ids[400670], "Fingers of Frost uses the player descriptor")
check(freeze.holder.alpha == 0 and fingers.holder.alpha == 0,
	"the inactive Ice Lance macro face masks both protected sources")

local nativeBirths = nativeEnv.writes.births
nativeEnv.combat = true
nativeEnv.targetAuras = { [778002] = true }
nativeEnv.handlers.PLAYER_TARGET_CHANGED("PLAYER_TARGET_CHANGED")
nativeMacro.SpellId = 1240047
nativeEnv.paint.UpdateGlow(nativeMacro)
nativeEnv.tickGlow()
check(freeze.container.auraButton.animation.playing and freeze.holder.alpha == 1,
	"when Ice Lance is selected, the owned target assignment can light it in combat")
nativeEnv.targetAuras = {}
nativeEnv.handlers.PLAYER_TARGET_CHANGED("PLAYER_TARGET_CHANGED")
nativeEnv.tickGlow()
check(not freeze.container.auraButton.animation.playing,
	"a target swap clears the old protected Freeze without reading a foreign frame")
nativeEnv.playerAuras = { [400670] = true }
fingers.container:UpdateAllAuras()
nativeEnv.tickGlow()
check(fingers.container.auraButton.animation.playing and fingers.holder.alpha == 1,
	"a native player aura assignment can still light Ice Lance independently")
nativeEnv.overlayAlpha = 0
nativeEnv.tickGlow()
check(fingers.container.auraButton.animation.playing and fingers.holder.alpha == 0,
	"readable SAO opacity suppresses the effect without changing its secure assignment")
nativeEnv.overlayAlpha = 1
nativeEnv.fingersRecipe.internallyEnabled = false
nativeEnv.tickGlow()
check(fingers.holder.alpha == 0, "the registered SAO option can hide its owned holder")
nativeEnv.fingersRecipe.internallyEnabled = true
nativeEnv.tickGlow()
check(fingers.holder.alpha == 1, "restoring the registered SAO option restores the eligible holder")
check(nativeEnv.writes.births == nativeBirths and nativeEnv.writes.forbidden == 0
	and nativeEnv.writes.foreignReads == 0 and not nativeEnv.writes.auraReads,
	"EBS secure assignment created no combat frame and read neither foreign display nor aura data")

local function packageFixture(version)
	local env = fixture({ forever = true, community = true, screen = true, packagedVersion = version })
	local macro = env.button("macrotext")
	macro.SpellId, macro.MacroBody = 400640, "/cast Ice Lance"
	env.SpellActivationOverlayDB.classes = { MAGE = { alert = { [5276] = { [0] = false } } } }
	env.paint.UpdateGlow(macro)
	return env, macro.Widget._fluxSaoScreenGlow
end
local packageEnv, packageState = packageFixture("3.0.0")
local packageFreeze
for rule, arm in pairs(packageState.secure) do
	if rule.effectID == 5276 then packageFreeze = arm end
end
check(packageFreeze and packageFreeze.container.unit == "target" and packageFreeze.container.ids[122]
	and packageFreeze.container.ids[865], "pinned SAO package supplies its target recipe with no private namespace")
packageEnv.combat = true
packageEnv.targetAuras = { [122] = true }
packageEnv.handlers.PLAYER_TARGET_CHANGED("PLAYER_TARGET_CHANGED")
packageEnv.tickGlow()
check(packageFreeze.container.auraButton.animation.playing and packageFreeze.holder.alpha == 0,
	"the disabled Freeze option masks the packaged target recipe")
packageEnv.SpellActivationOverlayDB.classes.MAGE.alert[5276][0] = true
packageEnv.tickGlow()
check(packageFreeze.holder.alpha == 1, "enabled SAO Freeze option activates the packaged native display")
packageEnv.targetAuras = {}
packageEnv.handlers.PLAYER_TARGET_CHANGED("PLAYER_TARGET_CHANGED")
check(not packageFreeze.container.auraButton.animation.playing,
	"packaged target recipe also clears on target change")
local newPackageEnv, newPackageState = packageFixture("3.0.1")
check(not next(newPackageState.secure) and newPackageEnv.writes.nativeContainers == 0,
	"the pinned fallback is accepted only on its verified SAO version")
print("EBS Paint/Glow startup: " .. checks .. " checks passed")
