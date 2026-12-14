-- ButtonFX/Glow.lua — SPELL_ACTIVATION_OVERLAY proc glow (strip + Extra Buttons).
-- Hide+Show restarts ProcStart. Transfer reparents the live overlay so the
-- loop continues across main↔mini and same-widget macro identity changes.
-- Pre-DF membership follows SpellActivationOverlay (Era 2.7.9 does not export
-- GlowingSpells or _G.SAO). Read that table from OnEvent upvalues, or one OOC
-- setfenv proxy around SPELLS_CHANGED. Never assign _G.ipairs — that taints
-- every later ipairs (nameplate Layout GetScaledRect, collector Update).
-- Paint owns ActionButtonSpellAlertTemplate / LCG on _fluxProcAlert only —
-- never widget.SpellActivationAlert (that's the manager key leftover/override
-- UpdateSpellAlert uses). AutoCastShine if FlipBook/atlas is missing.
-- Never replace SAO.AddGlow / LibButtonGlow.ShowOverlayGlow: those run on every
-- stock button during a proc, so a Flux wrap taints OverrideActionBar
-- SetAttribute and leftover Update. hooksecurefunc after the original only.
-- Never ActionButtonSpellAlertManager:ShowAlert / HideAlert / activeAlerts.
-- Never ActionButton_ShowOverlayGlow. Never SAO.UpdateActionButton from Flux.
local addonName, ns = ...
local Flux = ns.Flux

local ButtonFX = Flux.ButtonFX or {}
Flux.ButtonFX = ButtonFX

local Glow = {}
ButtonFX.Glow = Glow

local overlayed = {}
local listeners = {}
local started = false
local diagnostics = { notify = 0, modernReady = 0, modernShow = 0,
	modernShowFailed = 0, modernHide = 0, classicShow = 0,
	screenReady = 0, screenDisplays = 0 }
local FollowsSaoScreen
local DiscoverSaoScreenDisplays

local function Notify(reason)
	diagnostics.notify = diagnostics.notify + 1
	for i = 1, #listeners do
		local fn = listeners[i]
		if fn then
			pcall(fn, reason)
		end
	end
end

function Glow.OnChange(fn)
	if type(fn) == "function" then
		listeners[#listeners + 1] = fn
	end
end

local function OverlayFrame(widget)
	if not widget then
		return nil
	end
	if widget._fluxModernGlowPrepared and widget._ProcGlow then
		return widget._ProcGlow
	end
	if (widget._fluxForeverSaoGlow or widget._fluxSaoPrepared) and widget.__LBGoverlay then
		return widget.__LBGoverlay
	end
	if widget._fluxAssistedCombat then
		local rot = widget.AssistedCombatRotationFrame
		if rot then
			return rot.SpellActivationAlert
		end
		local atlas = widget._fluxAssistantAtlas
		if atlas then
			return atlas.SpellActivationAlert
		end
		return nil
	end
	return widget._fluxProcAlert or widget._ProcGlow or widget._fluxProcShine
		or widget.__LBGoverlay or widget.overlay
end

local function OverlayShown(frame)
	if not frame or not frame.IsShown then
		return false
	end
	local ok, shown = pcall(frame.IsShown, frame)
	return ok and shown and true or false
end

function Glow.IsLive(widget)
	if widget and widget._fluxModernGlowPrepared then
		return widget._fluxModernGlowActive and OverlayShown(widget._ProcGlow) or false
	end
	local frame = OverlayFrame(widget)
	if not OverlayShown(frame) then
		return false
	end
	local animOut = frame.animOut
	if animOut and animOut.IsPlaying then
		local ok, playing = pcall(animOut.IsPlaying, animOut)
		if ok and playing then
			return false
		end
	end
	return true
end

local function AtlasExists(name)
	if type(name) ~= "string" or name == "" then
		return false
	end
	if C_Texture and C_Texture.GetAtlasInfo then
		local ok, info = pcall(C_Texture.GetAtlasInfo, name)
		return ok and info ~= nil
	end
	return true
end

local function OverlayLooksPainted(widget)
	if not Glow.IsLive(widget) then
		return false
	end
	local frame = OverlayFrame(widget)
	if not frame then
		return false
	end
	if frame.ants then
		return true
	end
	local flip = frame.ProcLoopFlipbook or frame.ProcLoop or frame.ProcStartFlipbook or frame.ProcStart
	if type(flip) == "table" then
		if flip.GetAtlas then
			local ok, atlas = pcall(flip.GetAtlas, flip)
			if ok and type(atlas) == "string" and atlas ~= "" then
				return AtlasExists(atlas)
			end
		end
		if flip.GetTexture then
			local ok, tex = pcall(flip.GetTexture, flip)
			if ok and tex then
				return true
			end
		end
	end
	return true
end

local function SnapClassicAnimIn(widget)
	local frame = OverlayFrame(widget)
	if not frame then
		return
	end
	local animIn = frame.animIn
	if not animIn then
		return
	end
	if animIn.IsPlaying then
		local ok, playing = pcall(animIn.IsPlaying, animIn)
		if ok and playing and animIn.Stop then
			pcall(animIn.Stop, animIn)
		end
	end
	if animIn.GetScript then
		local ok, finish = pcall(animIn.GetScript, animIn, "OnFinished")
		if ok and type(finish) == "function" then
			pcall(finish, animIn)
		end
	end
end

local function SnapRetailLoop(widget)
	local frame = OverlayFrame(widget)
	if not frame then
		return
	end
	if frame.ProcStartAnim and frame.ProcStartAnim.IsPlaying then
		local ok, playing = pcall(frame.ProcStartAnim.IsPlaying, frame.ProcStartAnim)
		if ok and playing and frame.ProcStartAnim.Stop then
			pcall(frame.ProcStartAnim.Stop, frame.ProcStartAnim)
		end
	end
	local loop = frame.ProcLoop or frame.ProcLoopAnim
	if loop and loop.Play then
		local playing = false
		if loop.IsPlaying then
			local ok, v = pcall(loop.IsPlaying, loop)
			playing = ok and v and true or false
		end
		if not playing then
			pcall(loop.Play, loop)
		end
	end
end

local function ProcGlowLib()
	if LibStub then
		local ok, lib = pcall(LibStub, "LibCustomGlow-1.0", true)
		if ok then
			return lib
		end
	end
	return nil
end

-- Retail's proc flipbook must be acquired and anchored before combat on
-- Forever secure buttons. Keep the frame attached through later hide calls.
local function PrepareForeverModernGlow(widget)
	if not (Flux.Client and Flux.Client.isForever) or (InCombatLockdown and InCombatLockdown()) then
		return nil
	end
	if widget._fluxModernGlowPrepared then
		return widget._ProcGlow
	end
	if not AtlasExists("UI-HUD-ActionBar-Proc-Loop-Flipbook")
		or not AtlasExists("UI-HUD-ActionBar-Proc-Start-Flipbook") then
		return nil
	end
	local lib = ProcGlowLib()
	if not (lib and lib.ProcGlow_Start) then
		return nil
	end
	local ok = pcall(lib.ProcGlow_Start, widget, { startAnim = false })
	local frame = ok and widget._ProcGlow
	if not (frame and frame.Show and frame.SetAlpha and frame.GetScript
		and frame.ProcLoopAnim) then
		return nil
	end
	-- Keep this child shown while its secure parent is in combat. Show/Hide on
	-- a protected descendant can be blocked even when creation was OOC.
	if frame.ProcStartAnim and frame.ProcStartAnim.Stop then
		pcall(frame.ProcStartAnim.Stop, frame.ProcStartAnim)
	end
	if frame.ProcLoopAnim.Stop then
		pcall(frame.ProcLoopAnim.Stop, frame.ProcLoopAnim)
	end
	pcall(frame.SetAlpha, frame, 0)
	widget._fluxModernGlowPrepared = true
	widget._fluxModernGlowActive = false
	diagnostics.modernReady = diagnostics.modernReady + 1
	return frame
end

local function ForeverSaoGlowLib()
	if not (Flux.Client and Flux.Client.isForever and LibStub) then
		return nil
	end
	local ok, lib = pcall(LibStub, "LibButtonGlow-1.0", true)
	if ok and lib and type(lib.ShowOverlayGlow) == "function"
		and type(lib.HideOverlayGlow) == "function" then
		return lib
	end
	return nil
end

local function AnchorOverlay(frame, host)
	if not frame or not host then
		return
	end
	pcall(frame.SetParent, frame, host)
	if frame.ClearAllPoints then
		frame:ClearAllPoints()
	end
	local w = (host.GetWidth and host:GetWidth()) or 36
	local h = (host.GetHeight and host:GetHeight()) or 36
	if not w or w < 1 then
		w = 36
	end
	if not h or h < 1 then
		h = 36
	end
	if frame.SetSize then
		pcall(frame.SetSize, frame, w * 1.4, h * 1.4)
	end
	if frame.ProcLoopFlipbook then
		pcall(frame.SetPoint, frame, "CENTER", host, "CENTER", 0, 0)
	else
		pcall(frame.SetPoint, frame, "TOPLEFT", host, "TOPLEFT", -w * 0.2, h * 0.2)
		pcall(frame.SetPoint, frame, "BOTTOMRIGHT", host, "BOTTOMRIGHT", w * 0.2, -h * 0.2)
	end
	if frame.SetFrameLevel and host.GetFrameLevel then
		pcall(frame.SetFrameLevel, frame, (host:GetFrameLevel() or 0) + 5)
	end
	if frame.EnableMouse then
		pcall(frame.EnableMouse, frame, false)
	end
end

local function AssignOverlay(widget, frame)
	if not widget then
		return
	end
	if frame and frame.ProcLoopFlipbook then
		widget._fluxProcAlert = frame
	elseif frame and frame.ProcLoopAnim then
		widget._ProcGlow = frame
	elseif frame then
		if widget.__LBGoverlay ~= nil or not widget.overlay then
			widget.__LBGoverlay = frame
		end
		widget.overlay = frame
	end
end

local function ClearOverlayRef(widget, frame)
	if not widget then
		return
	end
	if widget._fluxProcAlert == frame then
		widget._fluxProcAlert = nil
	end
	if widget.overlay == frame then
		widget.overlay = nil
	end
	if widget.__LBGoverlay == frame then
		widget.__LBGoverlay = nil
	end
	if widget._ProcGlow == frame then
		widget._ProcGlow = nil
	end
	if widget._fluxProcShine == frame then
		widget._fluxProcShine = nil
	end
end

local function FinishShow(widget, skipBirth)
	if skipBirth then
		SnapRetailLoop(widget)
	end
	local frame = OverlayFrame(widget)
	if frame and frame.EnableMouse then
		pcall(frame.EnableMouse, frame, false)
	end
	if OverlayShown(frame) then
		return true
	end
	return OverlayLooksPainted(widget)
end

--- skipBirth: play ProcLoop instead of ProcStart (transfer / already-glowing).
local function AssistantAlertHost(widget)
	if not widget then
		return nil
	end
	return widget.AssistedCombatRotationFrame or widget._fluxAssistantAtlas
end

local function PlayFlipbook(frame, skipBirth)
	if not frame then
		return
	end
	if frame.Show then
		pcall(frame.Show, frame)
	end
	frame.playingAnimation = true
	if skipBirth then
		if frame.ProcStartAnim and frame.ProcStartAnim.Stop then
			pcall(frame.ProcStartAnim.Stop, frame.ProcStartAnim)
		end
		if frame.ProcLoop and frame.ProcLoop.Play then
			pcall(frame.ProcLoop.Play, frame.ProcLoop)
		end
	elseif frame.ProcStartAnim and frame.ProcStartAnim.Play then
		pcall(frame.ProcStartAnim.Play, frame.ProcStartAnim)
	end
	if frame.EnableMouse then
		pcall(frame.EnableMouse, frame, false)
	end
end

local function StopFlipbook(frame)
	if not frame then
		return
	end
	if frame.Hide then
		pcall(frame.Hide, frame)
	end
	if frame.ProcStartAnim and frame.ProcStartAnim.Stop then
		pcall(frame.ProcStartAnim.Stop, frame.ProcStartAnim)
	end
	local loop = frame.ProcLoop or frame.ProcLoopAnim
	if loop and loop.Stop then
		pcall(loop.Stop, loop)
	end
	frame.playingAnimation = false
end

local function ShowAssistedRotationAlert(widget, skipBirth)
	local host = AssistantAlertHost(widget)
	if not host then
		return false
	end
	local frame = host.SpellActivationAlert
	if not frame then
		local ok, created = pcall(CreateFrame, "Frame", nil, host, "ActionButtonSpellAlertTemplate")
		if ok then
			frame = created
		end
		if not frame then
			return false
		end
		host.SpellActivationAlert = frame
		if frame.SetAllPoints then
			pcall(frame.SetAllPoints, frame, host)
		end
		if frame.ProcStartFlipbook and frame.ProcStartFlipbook.SetAtlas then
			pcall(frame.ProcStartFlipbook.SetAtlas, frame.ProcStartFlipbook, "OneButton_ProcStart_Flipbook")
		end
		if frame.ProcLoopFlipbook and frame.ProcLoopFlipbook.SetAtlas then
			pcall(frame.ProcLoopFlipbook.SetAtlas, frame.ProcLoopFlipbook, "OneButton_ProcLoop_Flipbook")
		end
	end
	PlayFlipbook(frame, skipBirth)
	return true
end

local function EnsureOwnAlert(widget)
	local frame = widget._fluxProcAlert
	if frame then
		AnchorOverlay(frame, widget)
		return frame
	end
	local ok, created = pcall(CreateFrame, "Frame", nil, widget, "ActionButtonSpellAlertTemplate")
	if not ok or not created then
		return nil
	end
	widget._fluxProcAlert = created
	AnchorOverlay(created, widget)
	return created
end

local function StopShine(widget)
	local shine = widget and widget._fluxProcShine
	if not shine then
		return
	end
	if AutoCastShine_AutoCastStop then
		pcall(AutoCastShine_AutoCastStop, shine)
	end
	if shine.Hide then
		pcall(shine.Hide, shine)
	end
end

local function StartShine(widget)
	if not widget then
		return false
	end
	local shine = widget._fluxProcShine
	if not shine then
		local ok, created = pcall(CreateFrame, "Frame", nil, widget, "AutoCastShineTemplate")
		if ok then
			shine = created
		end
		if not shine then
			return false
		end
		widget._fluxProcShine = shine
		if shine.SetAllPoints then
			pcall(shine.SetAllPoints, shine, widget)
		end
		if shine.EnableMouse then
			pcall(shine.EnableMouse, shine, false)
		end
	end
	if AutoCastShine_AutoCastStart then
		pcall(AutoCastShine_AutoCastStart, shine)
	end
	if shine.Show then
		pcall(shine.Show, shine)
	end
	return OverlayShown(shine) or AutoCastShine_AutoCastStart ~= nil
end

function Glow.Set(widget, on, skipBirth)
	if not widget then
		return
	end
	if on then
		local modern = widget._fluxModernGlowPrepared and widget._ProcGlow
		if modern then
			if not widget._fluxModernGlowActive then
				modern.startAnim = not skipBirth
				local okAlpha = pcall(modern.SetAlpha, modern, 1)
				local okScript, onShow = pcall(modern.GetScript, modern, "OnShow")
				local okAnim = okScript and type(onShow) == "function"
					and pcall(onShow, modern)
				widget._fluxModernGlowActive = okAlpha and okAnim and true or false
				diagnostics.modernShow = diagnostics.modernShow + 1
				if not widget._fluxModernGlowActive then
					diagnostics.modernShowFailed = diagnostics.modernShowFailed + 1
				end
			end
			return
		end
		local saoGlow = ForeverSaoGlowLib()
		if Glow.IsLive(widget) and (not saoGlow or widget._fluxForeverSaoGlow
			or widget.__LBGoverlay or not widget._fluxProcAlert) then
			return
		end
		if saoGlow and Glow.IsLive(widget) then
			StopFlipbook(widget._fluxProcAlert)
		end
		-- Forever SAO paints its own buttons through LibButtonGlow. Use that
		-- renderer for Flux surfaces too; its native alert template can exist
		-- without producing the classic SAO ants on these art-only widgets.
		if saoGlow then
			diagnostics.classicShow = diagnostics.classicShow + 1
			Glow.InstallSAO(widget)
			local prepared = widget._fluxSaoPrepared and widget.__LBGoverlay
			if prepared and prepared.animIn and prepared.animIn.Play then
				if prepared.animOut and prepared.animOut.Stop then
					pcall(prepared.animOut.Stop, prepared.animOut)
				end
				if pcall(prepared.animIn.Play, prepared.animIn) then
					widget._fluxForeverSaoGlow = true
					if skipBirth then
						SnapClassicAnimIn(widget)
					end
					return
				end
			end
			local ok = pcall(saoGlow.ShowOverlayGlow, widget)
			if ok and widget.__LBGoverlay then
				widget._fluxForeverSaoGlow = true
				if skipBirth then
					SnapClassicAnimIn(widget)
				end
				return
			end
		end
		if widget._fluxAssistedCombat then
			if ShowAssistedRotationAlert(widget, skipBirth and true or false) then
				if skipBirth then
					SnapRetailLoop(widget)
				end
				return
			end
		end
		local frame = EnsureOwnAlert(widget)
		if frame then
			PlayFlipbook(frame, skipBirth and true or false)
			if FinishShow(widget, skipBirth) then
				return
			end
			if not OverlayShown(frame) then
				StopFlipbook(frame)
			else
				return
			end
		end
		local LCG = ProcGlowLib()
		if LCG and LCG.ProcGlow_Start then
			pcall(LCG.ProcGlow_Start, widget, { startAnim = not skipBirth })
			if FinishShow(widget, skipBirth) then
				return
			end
			if not OverlayShown(OverlayFrame(widget)) then
				if LCG.ProcGlow_Stop then
					pcall(LCG.ProcGlow_Stop, widget)
				end
			else
				return
			end
		end
		StartShine(widget)
		return
	end
	local modern = widget._fluxModernGlowPrepared and widget._ProcGlow
	if modern then
		widget._fluxModernGlowActive = false
		pcall(modern.SetAlpha, modern, 0)
		if modern.ProcStartAnim and modern.ProcStartAnim.Stop then
			pcall(modern.ProcStartAnim.Stop, modern.ProcStartAnim)
		end
		if modern.ProcLoopAnim and modern.ProcLoopAnim.Stop then
			pcall(modern.ProcLoopAnim.Stop, modern.ProcLoopAnim)
		end
		diagnostics.modernHide = diagnostics.modernHide + 1
		return
	end
	if widget._fluxForeverSaoGlow then
		widget._fluxForeverSaoGlow = nil
		local prepared = widget._fluxSaoPrepared and widget.__LBGoverlay
		if prepared and prepared.animOut and prepared.animOut.Play then
			if prepared.animIn and prepared.animIn.Stop then
				pcall(prepared.animIn.Stop, prepared.animIn)
			end
			if pcall(prepared.animOut.Play, prepared.animOut) then
				return
			end
		end
		local saoGlow = ForeverSaoGlowLib()
		if saoGlow then
			if pcall(saoGlow.HideOverlayGlow, widget) then
				return
			end
		end
	end
	local host = AssistantAlertHost(widget)
	StopFlipbook(host and host.SpellActivationAlert)
	StopFlipbook(widget._fluxProcAlert)
	StopFlipbook(widget._ProcGlow)
	StopFlipbook(widget.overlay)
	StopFlipbook(widget.__LBGoverlay)
	StopShine(widget)
	local LCG = ProcGlowLib()
	if LCG and LCG.ProcGlow_Stop then
		pcall(LCG.ProcGlow_Stop, widget)
	end
end

function Glow.Transfer(from, to)
	if not from or not to or from == to then
		return false
	end
	-- A prepared Forever LBG frame is anchored to its secure button while
	-- out of combat. Each destination has its own frame; never reparent it.
	if from._fluxSaoPrepared or from._fluxModernGlowPrepared then
		return false
	end
	local frame = OverlayFrame(from)
	if not frame or not Glow.IsLive(from) then
		return false
	end
	if frame.startAnim ~= nil then
		frame.startAnim = false
	end
	if frame.ProcStartAnim and frame.ProcStartAnim.Stop then
		pcall(frame.ProcStartAnim.Stop, frame.ProcStartAnim)
	end
	local destOld = OverlayFrame(to)
	if destOld and destOld ~= frame then
		pcall(destOld.Hide, destOld)
		ClearOverlayRef(to, destOld)
	end
	AnchorOverlay(frame, to)
	if frame.GetParent then
		local ok, parent = pcall(frame.GetParent, frame)
		if ok and parent ~= to then
			AnchorOverlay(frame, from)
			return false
		end
	end
	ClearOverlayRef(from, frame)
	AssignOverlay(to, frame)
	if from._fluxForeverSaoGlow and to.overlay == frame then
		-- LibButtonGlow recycles its frame after fade-out; only its own
		-- __LBGoverlay reference may follow that pool lifecycle.
		to.overlay = nil
	end
	to._fluxForeverSaoGlow = from._fluxForeverSaoGlow
	from._fluxForeverSaoGlow = nil
	if frame.Show then
		pcall(frame.Show, frame)
	end
	local loop = frame.ProcLoop or frame.ProcLoopAnim
	if loop and loop.Play then
		local playing = false
		if loop.IsPlaying then
			local ok, v = pcall(loop.IsPlaying, loop)
			playing = ok and v and true or false
		end
		if not playing then
			pcall(loop.Play, loop)
		end
	end
	SnapClassicAnimIn(to)
	to._fluxGlowSpell = from._fluxGlowSpell
	to._fluxGlowBirthSpell = from._fluxGlowBirthSpell or from._fluxGlowSpell or to._fluxGlowBirthSpell
	from._fluxGlowSpell = nil
	return true
end

function Glow.ShouldSkipBirth(widget, spellId)
	if not widget or not spellId then
		return false
	end
	return widget._fluxGlowBirthSpell == spellId
end

function Glow.NoteShown(widget, spellId)
	if not widget then
		return
	end
	widget._fluxGlowSpell = spellId
	if spellId then
		widget._fluxGlowBirthSpell = spellId
	end
end

function Glow.NoteHidden(widget)
	if not widget then
		return
	end
	local birth = widget._fluxGlowBirthSpell
	widget._fluxGlowSpell = nil
	if birth and not Glow.Want(birth) then
		widget._fluxGlowBirthSpell = nil
	end
end

local function SpellTex(spellId)
	if not spellId then
		return nil
	end
	if Flux.Spell and Flux.Spell.GetTexture then
		local ok, tex = pcall(Flux.Spell.GetTexture, spellId)
		if ok and (not issecretvalue or not issecretvalue(tex)) and tex then
			return tex
		end
	end
	if GetSpellTexture then
		local ok, tex = pcall(GetSpellTexture, spellId)
		if ok and (not issecretvalue or not issecretvalue(tex)) then
			return tex
		end
	end
	return nil
end

--- True when the shown icon is still that spell. A different (or empty) face
--- is a real macro/target leave — do not keep the proc glow on it.
function Glow.FaceShowsSpell(texture, spellId)
	if issecretvalue and issecretvalue(texture) then
		return nil
	end
	if not texture or not spellId then
		return false
	end
	local spellTex = SpellTex(spellId)
	if spellTex == nil then
		return nil
	end
	return texture == spellTex
end

local function OverrideSpell(spellId)
	if not spellId then
		return nil
	end
	if Flux.Spell and Flux.Spell.GetOverrideSpell then
		local ok, ov = pcall(Flux.Spell.GetOverrideSpell, spellId)
		if ok and type(ov) == "number" and ov > 0 then
			return ov
		end
	elseif C_Spell and C_Spell.GetOverrideSpell then
		local ok, ov = pcall(C_Spell.GetOverrideSpell, spellId)
		if ok and type(ov) == "number" and ov > 0 then
			return ov
		end
	end
	return spellId
end

local function UseNativeOverlayAPI()
	local c = Flux.Client
	if c and (c.isPreDF or c.isAnyClassic) then
		return false
	end
	return true
end

-- Era SAO 2.7.9 keeps GlowingSpells file-local and never assigns _G.SAO.
local capturedSao
local glowingTriggers = {} -- glowID -> { triggerID = true }
local lbgCounts = {}
-- SAO also calls LibButtonGlow for Blizzard-owned action buttons.
local lbgSpellsByFrame = setmetatable({}, { __mode = "k" })
local onEventWrapped = false
local lbgHooked = false
local bindTries = 0
local bindTicker

local function SpellName(spellId)
	if type(spellId) ~= "number" then
		return nil
	end
	if Flux.Spell and Flux.Spell.GetName then
		local ok, name = pcall(Flux.Spell.GetName, spellId)
		if ok and (not issecretvalue or not issecretvalue(name))
			and type(name) == "string" and name ~= "" then
			return name
		end
	end
	if GetSpellInfo then
		local ok, name = pcall(GetSpellInfo, spellId)
		if ok and (not issecretvalue or not issecretvalue(name))
			and type(name) == "string" and name ~= "" then
			return name
		end
	end
	return nil
end

local function SaoAddon()
	if capturedSao then
		return capturedSao
	end
	local a = _G.SpellActivationOverlayAddon or _G.SAO
	if type(a) == "table" and type(a.AddGlow) == "function" then
		return a
	end
	return nil
end

local function IdInSet(set, spellId)
	if type(set) ~= "table" or type(spellId) ~= "number" then
		return false
	end
	if set[spellId] then
		return true
	end
	local ov = OverrideSpell(spellId)
	if ov and ov ~= spellId and set[ov] then
		return true
	end
	local name = SpellName(spellId)
	if not name then
		return false
	end
	for id in pairs(set) do
		if type(id) == "number" and SpellName(id) == name then
			return true
		end
	end
	return false
end

local function TableGlowingSpellsHas(spells, spellId)
	if type(spells) ~= "table" then
		return false
	end
	if IdInSet(spells, spellId) then
		return true
	end
	local ov = OverrideSpell(spellId)
	for gid, triggers in pairs(spells) do
		if gid == spellId or (ov and gid == ov) then
			return true
		end
		if type(triggers) == "table" then
			if triggers[spellId] or (ov and triggers[ov]) then
				return true
			end
		end
	end
	return false
end

local function ExportedGlowingSpellsHas(spellId)
	local captured = capturedSao
	if type(captured) == "table" and TableGlowingSpellsHas(captured.GlowingSpells, spellId) then
		return true
	end
	-- These globals may refer to the same addon. Compare the tables by identity.
	local addon = _G.SpellActivationOverlayAddon
	if type(addon) == "table" and not rawequal(addon, captured)
		and TableGlowingSpellsHas(addon.GlowingSpells, spellId) then
		return true
	end
	local sao = _G.SAO
	return type(sao) == "table" and not rawequal(sao, captured) and not rawequal(sao, addon)
		and TableGlowingSpellsHas(sao.GlowingSpells, spellId)
end

--- Live glow IDs from hooked AddGlowNumber, LBG on stock buttons, or exported GlowingSpells.
function Glow.SaoMembership(spellId)
	if type(spellId) ~= "number" then
		return false
	end
	if next(glowingTriggers) and IdInSet(glowingTriggers, spellId) then
		return true
	end
	if next(lbgCounts) and IdInSet(lbgCounts, spellId) then
		return true
	end
	return ExportedGlowingSpellsHas(spellId)
end

local function NativeOverlayed(spellId)
	local ISO = C_SpellActivationOverlay and C_SpellActivationOverlay.IsSpellOverlayed
	if type(ISO) ~= "function" then
		return nil
	end
	local ok, v = pcall(ISO, spellId)
	if not ok then
		return nil
	end
	-- Forever can return an opaque secret during restricted aura updates.
	-- A secret cannot be used as a Lua condition outside the protected call.
	if issecretvalue and issecretvalue(v) then
		return nil
	end
	return v and true or false
end

-- SHOW/HIDE is global, but HIDE is often missing on classic once SAO owns the
-- overlay (macro/target flips). overlayed[] must not pin Want forever on every
-- copy of that spell (macro, direct slot, Extra Buttons).
local function OverlayedRaw(spellId)
	if not spellId then
		return false
	end
	local native = NativeOverlayed(spellId)
	if native == true then
		return true
	end
	if Glow.SaoMembership(spellId) then
		return true
	end
	-- ISO can lag a frame behind GLOW_SHOW; do not wipe a live SHOW id.
	if next(overlayed) and (native == false or UseNativeOverlayAPI() or not capturedSao) then
		return overlayed[spellId] and true or IdInSet(overlayed, spellId)
	end
	return false
end

function Glow.Want(spellId)
	if issecretvalue and issecretvalue(spellId) then
		return false
	end
	if type(spellId) ~= "number" then
		return false
	end
	if FollowsSaoScreen and FollowsSaoScreen(spellId) then
		return false
	end
	if OverlayedRaw(spellId) then
		return true
	end
	local ov = OverrideSpell(spellId)
	if ov and ov ~= spellId
		and not (FollowsSaoScreen and FollowsSaoScreen(ov)) and OverlayedRaw(ov) then
		return true
	end
	return false
end

function Glow.AnyWanted()
	return next(overlayed) ~= nil
end

--- Drop mixin glow events. Do not replace UpdateSpellAlert / UpdateOverlayGlow:
-- a Flux closure on those methods taints ActionBarButtonEventsFrame:OnEvent
-- (ACTIONBAR_SLOT_CHANGED → Update → SetAttribute on OverrideActionBar).
-- Stay off the collector; Effects.SyncColumn / Glow.Set own paint.
function Glow.SilenceMixin(widget)
	if not widget then
		return
	end
	if widget.UnregisterEvent then
		pcall(widget.UnregisterEvent, widget, "SPELL_ACTIVATION_OVERLAY_GLOW_SHOW")
		pcall(widget.UnregisterEvent, widget, "SPELL_ACTIVATION_OVERLAY_GLOW_HIDE")
	end
end

local function ResolveGlowSpell(frame)
	if not frame then
		return nil
	end
	local btn = frame.FluxButton or frame.ParentButton
	if btn then
		local FX = Flux.ButtonFX
		if FX and FX.SpellIdFromEBS then
			local sid = FX.SpellIdFromEBS(btn)
			if type(sid) == "number" then
				return sid
			end
		end
		if type(btn.SpellId) == "number" then
			return btn.SpellId
		end
	end
	local slot
	if frame.GetAttribute then
		slot = tonumber(frame:GetAttribute("action"))
	end
	if not slot then
		local host = frame._fluxHost
		slot = host and host.slot
	end
	if slot then
		local FX = Flux.ButtonFX
		if FX and FX.SpellIdFromAction then
			return FX.SpellIdFromAction(slot)
		end
	end
	return nil
end

local function SpellFromGlowButton(frame)
	if not frame then
		return nil
	end
	if frame.__sao and frame.__sao.GetGlowID then
		local ok, id = pcall(frame.__sao.GetGlowID)
		if ok and type(id) == "number" and id > 0 then
			return id
		end
	end
	local action = frame.action
	if not action and frame.GetAttribute then
		action = frame:GetAttribute("action")
	end
	action = tonumber(action)
	if action then
		local FX = Flux.ButtonFX
		if FX and FX.SpellIdFromAction then
			local sid = FX.SpellIdFromAction(action)
			if type(sid) == "number" then
				return sid
			end
		end
		if GetActionInfo then
			local ok, actionType, id, subType = pcall(GetActionInfo, action)
			if ok and actionType == "spell" and type(id) == "number" then
				return id
			end
			if ok and actionType == "macro" and subType == "spell" and type(id) == "number" then
				return id
			end
		end
	end
	return ResolveGlowSpell(frame)
end

local function MarkGlow(glowID, triggerID)
	if type(glowID) ~= "number" then
		return
	end
	triggerID = triggerID or glowID
	local t = glowingTriggers[glowID]
	if not t then
		t = {}
		glowingTriggers[glowID] = t
	end
	t[triggerID] = true
end

local function UnmarkTrigger(sao, triggerID, glowIDs)
	if type(triggerID) ~= "number" then
		return
	end
	local onlyThese
	if type(glowIDs) == "table" then
		onlyThese = {}
		for i = 1, #glowIDs do
			local glowID = glowIDs[i]
			if type(glowID) == "number" then
				onlyThese[glowID] = true
			elseif type(glowID) == "string" and sao and sao.GetSpellIDsByName then
				local ok, ids = pcall(sao.GetSpellIDsByName, sao, glowID)
				if ok and type(ids) == "table" then
					for j = 1, #ids do
						local id = ids[j]
						if type(id) == "number" then
							onlyThese[id] = true
						end
					end
				end
			end
		end
	end
	for glowID, triggers in pairs(glowingTriggers) do
		if triggers[triggerID] and (not onlyThese or onlyThese[glowID]) then
			triggers[triggerID] = nil
			if not next(triggers) then
				glowingTriggers[glowID] = nil
				overlayed[glowID] = nil
			end
		end
	end
end

local function HookAfter(tbl, key, hook)
	if type(tbl) ~= "table" or type(key) ~= "string" or type(hook) ~= "function" then
		return false
	end
	if type(tbl[key]) ~= "function" then
		return false
	end
	-- WoW: original stays secure; hook runs after. Plain Lua smoke: orig then hook.
	if hooksecurefunc then
		return pcall(hooksecurefunc, tbl, key, hook)
	end
	local orig = tbl[key]
	tbl[key] = function(...)
		orig(...)
		hook(...)
	end
	return true
end

function Glow.Diagnostics()
	return "SAO displays=" .. diagnostics.screenDisplays .. " followers=" .. diagnostics.screenReady
		.. " notify=" .. diagnostics.notify
		.. " modern=" .. diagnostics.modernReady .. "/" .. diagnostics.modernShow
		.. "/" .. diagnostics.modernHide .. " failed=" .. diagnostics.modernShowFailed
		.. " classic=" .. diagnostics.classicShow
end

function Glow.DiagnosticsWanted()
	local ok, wanted = pcall(Glow.Want, 5143)
	if not ok then
		return "want5143=error"
	end
	return wanted and "want5143=1" or "want5143=0"
end

function Glow.DiagnosticsBars()
	local effects = Flux.Bars and Flux.Bars.Effects
	if not (effects and effects.GlowDiagnostics) then
		return "bars=unavailable"
	end
	local ok, result = pcall(effects.GlowDiagnostics)
	return ok and result or "bars=error"
end

local function BindSAO(SAO)
	if type(SAO) ~= "table" or type(SAO.AddGlow) ~= "function" then
		return
	end
	capturedSao = SAO
	if SAO._fluxGlowHooked then
		return
	end
	SAO._fluxGlowHooked = true
	HookAfter(SAO, "AddGlow", function()
		Notify("sao.glow")
	end)
	HookAfter(SAO, "AddGlowNumber", function(_, triggerID, glowID)
		MarkGlow(glowID, triggerID)
		Notify("sao.glow")
	end)
	HookAfter(SAO, "RemoveGlow", function(self, triggerID, glowIDs)
		UnmarkTrigger(self, triggerID, glowIDs)
		Notify("sao.glow")
	end)
	if Flux.Client and Flux.Client.isForever then
		HookAfter(SAO, "ApplyGlowingButtonsToggle", function()
			Notify("sao.ready")
		end)
		HookAfter(SAO, "ApplySpellAlertOpacity", function(_, enableChanged)
			if enableChanged then
				Notify("sao.ready")
			end
		end)
	end
	Notify()
end

local function InLockdown()
	if Flux.Combat and Flux.Combat.InLockdown then
		return Flux.Combat.InLockdown()
	end
	return InCombatLockdown and InCombatLockdown() or false
end

local function IsSaoTable(t)
	return type(t) == "table"
		and type(t.AddGlow) == "function"
		and type(t.AddGlowNumber) == "function"
		and type(t.RemoveGlow) == "function"
end

local function CommunitySaoLoaded()
	if _G.SpellActivationOverlayLABBinder or _G.SpellActivationOverlayDBLoader then
		return true
	end
	if C_AddOns and C_AddOns.IsAddOnLoaded then
		local ok, loaded = pcall(C_AddOns.IsAddOnLoaded, "SpellActivationOverlay")
		if ok and loaded then
			return true
		end
	end
	if IsAddOnLoaded then
		local ok, loaded = pcall(IsAddOnLoaded, "SpellActivationOverlay")
		if ok and loaded then
			return true
		end
	end
	return false
end

local function SaoFromUpvalues(fn)
	if type(fn) ~= "function" then
		return nil
	end
	local getu = debug and debug.getupvalue
	if type(getu) ~= "function" then
		return nil
	end
	for i = 1, 40 do
		local ok, name, val = pcall(getu, fn, i)
		if not ok or name == nil then
			break
		end
		if IsSaoTable(val) then
			return val
		end
	end
	return nil
end

local function ScriptOf(frame)
	if not (frame and frame.GetScript) then
		return nil
	end
	local ok, fn = pcall(frame.GetScript, frame, "OnEvent")
	if ok and type(fn) == "function" then
		return fn
	end
	return nil
end

-- Never write _G.ipairs (taints nameplate Layout / collector). Never invoke
-- Blizzard's SpellActivationOverlay_OnEvent. Community SAO only.
local function CaptureSao()
	if capturedSao then
		return true
	end
	local known = _G.SpellActivationOverlayAddon or _G.SAO or _G.SpellActivationOverlay
	if IsSaoTable(known) then
		BindSAO(known)
		return capturedSao ~= nil
	end
	local frame = _G.SpellActivationOverlayAddonFrame
	if frame and IsSaoTable(frame.SAO) then
		BindSAO(frame.SAO)
		return capturedSao ~= nil
	end
	local fns = {
		ScriptOf(frame),
		ScriptOf(_G.SpellActivationOverlayLABBinder),
		ScriptOf(_G.SpellActivationOverlayGlowEngineFrame),
		ScriptOf(_G.SpellActivationOverlayDBLoader),
	}
	if CommunitySaoLoaded() then
		fns[#fns + 1] = _G.SpellActivationOverlay_OnEvent
		fns[#fns + 1] = _G.SpellActivationOverlay_OnLoad
		fns[#fns + 1] = _G.SpellActivationOverlay_OnChangeGeometry
		fns[#fns + 1] = _G.SpellActivationOverlay_ShowAllOverlays
	end
	for i = 1, #fns do
		local sao = SaoFromUpvalues(fns[i])
		if sao then
			BindSAO(sao)
			return capturedSao ~= nil
		end
	end
	local orig = ScriptOf(frame)
	if type(orig) ~= "function" or not CommunitySaoLoaded() then
		return capturedSao ~= nil
	end
	if InLockdown() then
		return false
	end
	if type(setfenv) ~= "function" or type(getfenv) ~= "function" then
		return capturedSao ~= nil
	end
	local okEnv, savedEnv = pcall(getfenv, orig)
	if not okEnv then
		return capturedSao ~= nil
	end
	savedEnv = savedEnv or _G
	local restored = false
	local function restoreEnv()
		if restored then
			return
		end
		restored = true
		pcall(setfenv, orig, savedEnv)
	end
	local function capturingIpairs(t)
		restoreEnv()
		if type(t) ~= "table" then
			local raw = savedEnv.ipairs or ipairs
			return raw(t)
		end
		local n = 0
		return function()
			n = n + 1
			local fn = t[n]
			if fn == nil then
				return nil
			end
			return n, function(frameArg, sao, ev, ...)
				BindSAO(sao)
				return fn(frameArg, sao, ev, ...)
			end
		end
	end
	local proxy = { ipairs = capturingIpairs }
	setmetatable(proxy, { __index = savedEnv })
	if not pcall(setfenv, orig, proxy) then
		return capturedSao ~= nil
	end
	pcall(orig, frame, "SPELLS_CHANGED")
	if not capturedSao then
		pcall(orig, frame, "PLAYER_LOGIN")
	end
	restoreEnv()
	return capturedSao ~= nil
end

-- Bind when SAO's frame runs, after Blizzard/SAO code. Live OnEvent stays SAO.
local function WrapSaoOnEvent()
	if onEventWrapped then
		return true
	end
	local frame = _G.SpellActivationOverlayAddonFrame
	if not (frame and frame.HookScript) then
		return false
	end
	onEventWrapped = true
	pcall(frame.HookScript, frame, "OnEvent", function()
		local sao = SaoAddon()
		if sao then
			BindSAO(sao)
		end
	end)
	return true
end

local function HookLBG()
	if lbgHooked or not LibStub then
		return lbgHooked
	end
	local ok, lib = pcall(LibStub, "LibButtonGlow-1.0", true)
	if not ok or not lib or type(lib.ShowOverlayGlow) ~= "function" then
		return false
	end
	lbgHooked = true
	local function IncLbg(sid)
		if type(sid) ~= "number" then
			return
		end
		lbgCounts[sid] = (lbgCounts[sid] or 0) + 1
	end
	local function DecLbg(sid)
		if type(sid) ~= "number" or not lbgCounts[sid] then
			return
		end
		lbgCounts[sid] = lbgCounts[sid] - 1
		if lbgCounts[sid] <= 0 then
			lbgCounts[sid] = nil
		end
	end
	HookAfter(lib, "ShowOverlayGlow", function(frame)
		if frame and frame._fluxSaoPreparing then
			return
		end
		if frame and frame.__sao and frame.__sao._fluxEffectGlow then
			Notify()
			return
		end
		local sid = SpellFromGlowButton(frame)
		local stamped = frame and lbgSpellsByFrame[frame]
		if frame then
			if stamped and sid and stamped ~= sid then
				DecLbg(stamped)
				lbgSpellsByFrame[frame] = nil
				stamped = nil
			end
			if sid and not stamped then
				IncLbg(sid)
				lbgSpellsByFrame[frame] = sid
			end
		end
		Notify()
	end)
	HookAfter(lib, "HideOverlayGlow", function(frame)
		if not (frame and frame.__sao and frame.__sao._fluxEffectGlow) then
			local sid = frame and lbgSpellsByFrame[frame]
			if not sid then
				sid = SpellFromGlowButton(frame)
			end
			if frame then
				lbgSpellsByFrame[frame] = nil
			end
			DecLbg(sid)
		end
		Notify()
	end)
	return true
end

local function TryBind()
	CaptureSao()
	local sao = SaoAddon()
	if sao then
		BindSAO(sao)
	end
	local foundScreen = DiscoverSaoScreenDisplays(sao)
	WrapSaoOnEvent()
	HookLBG()
	return capturedSao ~= nil and (not (Flux.Client and Flux.Client.isForever)
		or foundScreen)
end

local function PulseBind()
	bindTries = bindTries + 1
	if TryBind() or bindTries >= 40 then
		if bindTicker and bindTicker.Cancel then
			bindTicker:Cancel()
		end
		bindTicker = nil
	end
end

local saoEnableDepth = 0

local function PrepareForeverSaoGlow(frame)
	if not (Flux.Client and Flux.Client.isForever) or InLockdown() then
		return
	end
	if frame._fluxSaoPrepared then
		local overlay = frame.__LBGoverlay
		if overlay and frame.GetSize then
			local ok, w, h = pcall(frame.GetSize, frame)
			if ok and (w ~= frame._fluxSaoWidth or h ~= frame._fluxSaoHeight) then
				AnchorOverlay(overlay, frame)
				frame._fluxSaoWidth, frame._fluxSaoHeight = w, h
			end
		end
		return
	end
	local lib = ForeverSaoGlowLib()
	if not lib or not frame.GetSize then
		return
	end
	-- The secure button and its glow must be parented and anchored before
	-- combat. Keep this LBG-created frame attached through later fade-outs.
	frame._fluxSaoPreparing = true
	local ok = pcall(lib.ShowOverlayGlow, frame)
	frame._fluxSaoPreparing = nil
	local overlay = ok and frame.__LBGoverlay
	if not (overlay and overlay.animIn and overlay.animOut
		and overlay.animOut.SetScript and overlay.Hide) then
		return
	end
	if overlay.animIn.Stop then
		pcall(overlay.animIn.Stop, overlay.animIn)
	end
	if overlay.animOut.Stop then
		pcall(overlay.animOut.Stop, overlay.animOut)
	end
	local ready = pcall(overlay.animOut.SetScript, overlay.animOut, "OnFinished", function()
		pcall(overlay.Hide, overlay)
	end)
	if not ready then
		return
	end
	pcall(overlay.Hide, overlay)
	frame._fluxSaoPrepared = true
	local okSize, w, h = pcall(frame.GetSize, frame)
	if okSize then
		frame._fluxSaoWidth, frame._fluxSaoHeight = w, h
	end
end

-- Spell associations use the effect IDs that SAO uses to render center-screen art.
local saoScreenEffects = Flux.Client and Flux.Client.isForever and {
	[408255] = { class = "DRUID", spells = { 2912 } }, -- Eclipse
	[1495] = { class = "HUNTER", spells = { 1495 } }, -- Mongoose Bite
	[415407] = { -- Rapid Killing applies to the next damaging Shot.
		class = "HUNTER", spells = { 19434, 3044, 409433, 1293020, 1218240, 409593,
			2643, 19503, 1310687, 437123 },
	},
	[400589] = { class = "MAGE", spells = { 5143 } }, -- Missile Barrage
	[400670] = { class = "MAGE", spells = { 400640 } }, -- Fingers of Frost
	[5276] = { class = "MAGE", spells = { 400640 } }, -- Freeze
	[400625] = { class = "MAGE", spells = { 11366 } }, -- Heating Up
	[53672] = { class = "PALADIN", spells = { 635 } }, -- Infusion of Light
	[1284536] = { class = "PRIEST", spells = { 15237 } }, -- Holy Purpose
	[14251] = { class = "ROGUE", spells = { 14251 } }, -- Riposte
	[14143] = { class = "ROGUE", spells = { 1752, 53, 8676, 399960, 14278 } }, -- Remorseless Attacks
	[16246] = { class = "SHAMAN", spells = { 403, 421, 8042, 8050, 8056, 408341, 408490 } }, -- Elemental Focus
	-- SAO uses the 408505 glow option for its Season of Discovery buttons.
	[408505] = { class = "SHAMAN", spells = { 403 }, optionAura = false }, -- Maelstrom Weapon
	[17941] = { class = "WARLOCK", spells = { 686 } }, -- Nightfall
	[440873] = { class = "WARLOCK", spells = { 6353 } }, -- Decimation
	[7384] = { class = "WARRIOR", spells = { 7384 } }, -- Overpower
	[6572] = { class = "WARRIOR", spells = { 6572 } }, -- Revenge
	[402927] = { class = "WARRIOR", spells = { 402927 } }, -- Victory Rush
}
local saoScreenEffectsBySpell = {}
local saoScreenEffectsByName = {}
local pendingProcSpellNames = {}
if saoScreenEffects then
	for auraID, proc in pairs(saoScreenEffects) do
		for _, spellID in ipairs(proc.spells) do
			local auras = saoScreenEffectsBySpell[spellID] or {}
			auras[auraID] = spellID
			saoScreenEffectsBySpell[spellID] = auras
			pendingProcSpellNames[spellID] = true
		end
	end
	-- Each Forever rank has its own spell record.
	for _, rank in ipairs({ 30455, 1312002, 1240044, 1240045, 1240046, 1240047 }) do
		saoScreenEffectsBySpell[rank] = saoScreenEffectsBySpell[400640]
	end
end

local function ResolveProcSpellNames()
	for spellID in pairs(pendingProcSpellNames) do
		local name = SpellName(spellID)
		if name then
			saoScreenEffectsByName[name:lower()] = saoScreenEffectsBySpell[spellID]
			pendingProcSpellNames[spellID] = nil
		end
	end
end

local function SaoScreenEffectsForSpell(spellID)
	if issecretvalue and issecretvalue(spellID) then
		return nil
	end
	if type(spellID) ~= "number" then
		return nil
	end
	local auras = saoScreenEffectsBySpell[spellID]
	if auras then
		return auras
	end
	local name = SpellName(spellID)
	if not name then
		return nil
	end
	auras = saoScreenEffectsByName[name:lower()]
	if not auras and next(pendingProcSpellNames) and not InLockdown() then
		ResolveProcSpellNames()
		auras = saoScreenEffectsByName[name:lower()]
	end
	saoScreenEffectsBySpell[spellID] = auras
	return auras
end

function Glow.CollectSecureAuraSpell(spellID, auras)
	if Flux.Client and Flux.Client.isForever then
		local matches = SaoScreenEffectsForSpell(spellID)
		if matches then
			for auraID in pairs(matches) do
				auras[auraID] = true
			end
		end
	end
end

function Glow.CanPrepareSecureAura()
	local settings = _G.SpellActivationOverlayDB
	return Flux.Client and Flux.Client.isForever
		and CommunitySaoLoaded()
		and C_CurveUtil and C_CurveUtil.EvaluateColorValueFromBoolean
		and not (settings and settings.glow and settings.glow.enabled == false)
		and AtlasExists("UI-HUD-ActionBar-Proc-Loop-Flipbook") and true or false
end

function Glow.CollectSecureAuraText(body, auras)
	if not (Flux.Client and Flux.Client.isForever) or type(body) ~= "string" then
		return
	end
	local lower = body:lower()
	ResolveProcSpellNames()
	for name, matches in pairs(saoScreenEffectsByName) do
		if lower:find(name, 1, true) then
			for auraID in pairs(matches) do
				auras[auraID] = true
			end
		end
	end
	-- An inactive macro branch may refer to a trained rank by numeric ID.
	for token in body:gmatch("%d+") do
		Glow.CollectSecureAuraSpell(tonumber(token), auras)
	end
end

function Glow.CollectSecureAuraSlot(slot, auras)
	if not (Flux.Client and Flux.Client.isForever) or type(slot) ~= "number" then
		return
	end
	local FX = Flux.ButtonFX
	if FX and FX.SpellIdFromAction then
		Glow.CollectSecureAuraSpell(FX.SpellIdFromAction(slot), auras)
	end
	local SP = Flux.Bars and Flux.Bars.SlotProgram
	if SP then
		Glow.CollectSecureAuraText(SP.Get and SP.Get(slot), auras)
		Glow.CollectSecureAuraText(SP.GetIdle and SP.GetIdle(slot), auras)
		Glow.CollectSecureAuraText(SP.GetHover and SP.GetHover(slot), auras)
	end
	if GetActionInfo then
		local ok, actionType, id = pcall(GetActionInfo, slot)
		if ok and actionType == "spell" then
			Glow.CollectSecureAuraSpell(id, auras)
		elseif ok and actionType == "macro" and GetMacroInfo then
			local okBody, _, _, body = pcall(GetMacroInfo, id)
			if okBody then
				Glow.CollectSecureAuraText(body, auras)
			end
		end
	end
end

-- Native aura buttons and their children deny addon access while auras are
-- secret. Keep only SAO's plain registration data for these effects.
local registeredSaoRules = {}
local packagedSaoRules
local activeScreenGlows = {}
local screenGlowDriver
local targetSaoContainers = setmetatable({}, { __mode = "k" })

-- The installed 3.0.0 declarations also cover clients where SAO's private
-- registry isn't accessible. Counters that use the ordinary renderer don't
-- need an aura rule.
local sao300Rules = saoScreenEffects and {
	[408255] = { minimum = 1, aliases = { 441260 } }, -- Eclipse
	[415407] = {}, -- Rapid Killing
	[400589] = {}, -- Missile Barrage
	[400670] = { minimum = 1 }, -- Fingers of Frost
	[5276] = {
		unit = "target", filter = "HARMFUL",
		aliases = { 12494, 122, 865, 6131, 10230, 27088, 42917, 3355, 14308,
			14309, 33395, 55080, 44572, 428739, 49203, 83301, 83302, 82691 },
	},
	[400625] = { minimum = 1 }, -- Heating Up
	[53672] = { aliases = { 437063 } }, -- Infusion of Light
	[1284536] = {}, -- Holy Purpose
	[14143] = {}, -- Remorseless Attacks
	[16246] = {}, -- Elemental Focus
	[408505] = { minimum = 1 }, -- Maelstrom Weapon
	[17941] = {}, -- Nightfall
	[440873] = {}, -- Decimation
}

local function GetPackagedSaoRules()
	if packagedSaoRules ~= nil then
		return packagedSaoRules or nil
	end
	local getMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
	if not sao300Rules or not getMetadata or getMetadata("SpellActivationOverlay", "Version") ~= "3.0.0" then
		packagedSaoRules = false
		return nil
	end
	packagedSaoRules = {}
	for effectID, entry in pairs(sao300Rules) do
		local spellIDs = { [effectID] = true }
		if entry.aliases then
			for _, id in ipairs(entry.aliases) do
				spellIDs[id] = true
			end
		end
		local minimum = entry.minimum or 0
		packagedSaoRules[effectID] = { [minimum] = {
			effectID = effectID, minimum = minimum, unit = entry.unit or "player",
			filter = entry.filter or "HELPFUL", spellIDs = spellIDs,
		} }
	end
	return packagedSaoRules
end

local function GetSaoRules(effectID)
	if registeredSaoRules[effectID] then
		return registeredSaoRules[effectID]
	end
	local rules = GetPackagedSaoRules()
	return rules and rules[effectID]
end

local function RememberSaoRule(sao, item)
	local effectID = item.spellID
	if not saoScreenEffects[effectID] or type(item.includeSpellIDs) ~= "table"
		or type(item.unit) ~= "string" or type(item.filter) ~= "string" then
		return false
	end
	local hash = type(item.id) == "string" and tonumber(item.id:match("_hash:(%-?%d+)_pos:"))
	if not hash then
		return false
	end
	local minimum = sao.Hash:new(hash):getAuraStacks()
	if type(minimum) ~= "number" or minimum < 0 then
		return false
	end
	local variants = registeredSaoRules[effectID] or {}
	registeredSaoRules[effectID] = variants
	local rule = variants[minimum]
	if not rule then
		rule = {
			effectID = effectID, minimum = minimum, unit = item.unit, filter = item.filter,
			spellIDs = item.includeSpellIDs, items = {},
		}
		variants[minimum] = rule
		diagnostics.screenDisplays = diagnostics.screenDisplays + 1
	end
	if not rule.items[item] then
		rule.items[item] = true
		return true
	end
	return false
end

DiscoverSaoScreenDisplays = function(sao)
	if not (Flux.Client and Flux.Client.isForever) or InLockdown() or not CommunitySaoLoaded() then
		return false
	end
	local items = sao and sao.AuraContainer and sao.AuraContainer.items
	local changed = false
	if items and sao.Hash and sao.Hash.new then
		for _, item in pairs(items) do
			if RememberSaoRule(sao, item) then
				changed = true
			end
		end
	end
	if changed then
		Notify("sao.ready")
	end
	return next(registeredSaoRules) ~= nil or GetPackagedSaoRules() ~= nil
end

local function RefreshSaoTargetContainers()
	for container in pairs(targetSaoContainers) do
		container:UpdateAllAuras()
	end
end

FollowsSaoScreen = function(spellID)
	return Flux.Client and Flux.Client.isForever and CommunitySaoLoaded()
		and SaoScreenEffectsForSpell(spellID) ~= nil
end

local function SaoEffectButtonEnabled(settings, effectID, optionSpell)
	local effect = saoScreenEffects[effectID]
	local class = settings and settings.classes and settings.classes[effect.class]
	if effect.optionAura == false or not (class and class.glow) then
		return true
	end
	local options = class.glow[effectID]
	return not options or options[optionSpell] ~= false
end

local screenSample = 0
local screenAlphaBySpells = {}
local screenCleared = false
local function SaoScreenEnabled(settings)
	return not (settings and ((settings.glow and settings.glow.enabled == false)
		or (settings.alert and settings.alert.enabled == false)))
end

local function ActiveSaoRule(settings, effectID)
	local variants = GetSaoRules(effectID)
	if not variants then
		return nil
	end
	local chosen
	for threshold, rule in pairs(variants) do
		if not chosen or threshold < chosen.minimum then
			if rule.items then
				for item in pairs(rule.items) do
					if item.internallyEnabled then
						chosen = rule
						break
					end
				end
			else
				local class = settings and settings.classes and settings.classes[saoScreenEffects[effectID].class]
				local options = class and class.alert and class.alert[effectID]
				if not options or options[0] ~= false then
					chosen = rule
				end
			end
		end
	end
	return chosen
end

local function SampleSaoScreen(matches, settings, root, alphaFromBoolean, cached)
	local alpha = 0
	local rules = cached.rules
	for effectID, optionSpell in pairs(matches) do
		rules[effectID] = nil
		if SaoEffectButtonEnabled(settings, effectID, optionSpell) then
			-- Only SAO's ordinary pooled frames are readable display objects.
			local overlays = root.overlaysInUse and root.overlaysInUse[effectID]
			local shown = false
			if type(overlays) == "table" then
				for _, overlay in ipairs(overlays) do
					local visibility = overlay:IsVisible()
					local effectiveAlpha = overlay:GetEffectiveAlpha()
					if issecretvalue and (issecretvalue(visibility) or issecretvalue(effectiveAlpha)) then
						alpha = alphaFromBoolean(visibility, effectiveAlpha, alpha)
						shown = true
					elseif visibility and effectiveAlpha > 0 then
						alpha = effectiveAlpha
						shown = true
					end
				end
			end
			if not shown then
				rules[effectID] = ActiveSaoRule(settings, effectID)
			end
		end
	end
	cached.alpha = alpha
end

local function ApplySaoScreenAlpha(state, alpha)
	local plain = not issecretvalue or not issecretvalue(alpha)
	if not plain or alpha ~= state.alpha then
		state.frame:SetAlpha(alpha)
		state.alpha = plain and alpha or nil
	end
	return not plain or alpha > 0
end

local function SyncSaoScreenLoop(state, active)
	if active and not state.screenLoopActive then
		state.frame.ProcLoop:Play()
		state.screenLoopActive = true
	elseif not active and state.screenLoopActive then
		state.frame.ProcLoop:Stop()
		state.screenLoopActive = nil
	end
end

local function ApplySaoSecureAlpha(state, rules, rootAlpha)
	for rule, arm in pairs(state.secure) do
		local alpha = 0
		if rules and rules[rule.effectID] == rule then
			alpha = rootAlpha
		end
		local plain = not issecretvalue or not issecretvalue(alpha)
		if not plain or alpha ~= arm.alpha then
			arm.holder:SetAlpha(alpha)
			arm.alpha = plain and alpha or nil
		end
	end
end

local function UpdateSaoScreenGlows()
	local settings = _G.SpellActivationOverlayDB
	local root = _G.SpellActivationOverlayAddonFrame
	local alphaFromBoolean = C_CurveUtil.EvaluateColorValueFromBoolean
	local rootAlpha = 0
	if root and root.GetEffectiveAlpha and SaoScreenEnabled(settings) then
		rootAlpha = root:GetEffectiveAlpha()
		if root.IsVisible then
			rootAlpha = alphaFromBoolean(root:IsVisible(), rootAlpha, 0)
		end
	end
	local sample = issecretvalue and issecretvalue(rootAlpha) or rootAlpha > 0
	-- Read the center each frame because it can fade back in without a
	-- visibility event. Once its output is cleared, no face needs another clear.
	if not sample and screenCleared then
		return
	end
	screenCleared = false
	screenSample = screenSample + 1
	for state, matches in pairs(activeScreenGlows) do
		local cached
		if sample then
			cached = screenAlphaBySpells[matches]
			if not cached then
				cached = { rules = {} }
				screenAlphaBySpells[matches] = cached
			end
			if cached.sample ~= screenSample then
				cached.sample = screenSample
				SampleSaoScreen(matches, settings, root, alphaFromBoolean, cached)
			end
		end
		local alpha = 0
		if cached then
			alpha = cached.alpha
		end
		-- Only the ordinary Flux alert follows this sample. Blizzard drives the
		-- separate secure animations directly from their assigned auras.
		SyncSaoScreenLoop(state, ApplySaoScreenAlpha(state, alpha))
		ApplySaoSecureAlpha(state, cached and cached.rules, rootAlpha)
	end
	screenCleared = not sample
end

function Glow.SyncSecureAura(widget, spellID, visible)
	local state = widget and widget._fluxSaoScreenGlow
	if not state then
		return false
	end
	local matches = visible and SaoScreenEnabled(_G.SpellActivationOverlayDB)
		and SaoScreenEffectsForSpell(spellID) or nil
	local previous = activeScreenGlows[state]
	if previous ~= matches then
		activeScreenGlows[state] = matches
		ApplySaoScreenAlpha(state, 0)
		ApplySaoSecureAlpha(state, nil, 0)
		if not matches then
			SyncSaoScreenLoop(state, false)
		end
		if next(activeScreenGlows) then
			screenGlowDriver:Show()
		else
			screenGlowDriver:Hide()
		end
	end
	return true
end

local function NewSaoAlert(parent, widget)
	local alert = CreateFrame("Frame", nil, parent, "ActionButtonSpellAlertTemplate")
	local width, height = widget:GetSize()
	alert:SetSize(width * 1.4, height * 1.4)
	alert:SetPoint("CENTER", widget, "CENTER")
	alert:EnableMouse(false)
	if alert.ProcStartFlipbook then
		alert.ProcStartFlipbook:SetAlpha(0)
	end
	alert:Show()
	return alert
end

local function NewSaoAuraLoop(parent, widget)
	-- The aura button owns visibility and drives this animation. A child of
	-- that button inherits secret aspects, so the Blizzard alert template's
	-- frame scripts cannot be installed here.
	local alert = CreateFrame("Frame", nil, parent)
	local width, height = widget:GetSize()
	alert:SetSize(width * 1.4, height * 1.4)
	alert:SetPoint("CENTER", widget, "CENTER")
	alert:EnableMouse(false)
	local texture = alert:CreateTexture(nil, "ARTWORK")
	texture:SetAllPoints()
	texture:SetAtlas("UI-HUD-ActionBar-Proc-Loop-Flipbook")
	texture:SetAlpha(0)

	local loop = alert:CreateAnimationGroup()
	loop:SetLooping("REPEAT")
	-- AuraContainer resolves targets from its restricted environment. Bind the
	-- region directly so it never has to resolve an addon-written child key.
	local alpha = loop:CreateAnimation("Alpha")
	alpha:SetTarget(texture)
	alpha:SetDuration(0.001)
	alpha:SetOrder(1)
	alpha:SetFromAlpha(1)
	alpha:SetToAlpha(1)
	local flipbook = loop:CreateAnimation("FlipBook")
	flipbook:SetTarget(texture)
	flipbook:SetDuration(1)
	flipbook:SetOrder(2)
	flipbook:SetFlipBookRows(6)
	flipbook:SetFlipBookColumns(5)
	flipbook:SetFlipBookFrames(30)
	flipbook:SetFlipBookFrameWidth(0)
	flipbook:SetFlipBookFrameHeight(0)
	alert:Show()
	return loop
end

local function CreateSaoSecureArm(widget, rule)
	if C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.LoadAddOn
		and not C_AddOns.IsAddOnLoaded("Blizzard_AuraContainer") then
		C_AddOns.LoadAddOn("Blizzard_AuraContainer")
	end
	local holder = CreateFrame("Frame", nil, widget)
	holder:SetAllPoints(widget)
	holder:EnableMouse(false)
	holder:SetAlpha(0)
	local ok, container = pcall(CreateFrame, "AuraContainer", nil, holder, "CustomAuraContainerTemplate")
	if not ok or not container then
		holder:Hide()
		return nil
	end
	local initialized = false
	local configured = pcall(function()
		container:SetAllPoints(holder)
		container:EnableMouse(false)
		container:SetEditModePreviewEnabled(false)
		container:AddAuraSlot("sao", rule.filter, {
			candidateFilters = { includeSpellIDs = rule.spellIDs },
			sortMethod = AuraContainerSortMethod and AuraContainerSortMethod.ExpirationOnly,
			sortDirection = AuraContainerSortDirection and AuraContainerSortDirection.Reverse,
			initializeFrame = function(auraButton)
				auraButton:SetAllPoints(holder)
				auraButton:EnableMouse(false)
				local parent = auraButton
				if rule.minimum > 0 then
					local stackBar = CreateFrame("StatusBar", nil, auraButton)
					stackBar:SetAllPoints(auraButton)
					stackBar:EnableMouse(false)
					auraButton:SetApplicationBar(stackBar, {
						minApplications = rule.minimum, maxApplications = rule.minimum,
					})
					parent = stackBar
				end
				auraButton:AddAuraShownAnimation(NewSaoAuraLoop(parent, widget))
				initialized = true
			end,
		})
		container:SetUnit(rule.unit)
		container:SetEnabled(true)
	end)
	if not configured or not initialized then
		holder:Hide()
		return nil
	end
	if rule.unit == "target" then
		targetSaoContainers[container] = true
	end
	return { holder = holder, container = container, alpha = 0 }
end

local function PrepareSaoSecureArms(widget, state, effects)
	if not effects then
		return
	end
	for effectID in pairs(effects) do
		local variants = GetSaoRules(effectID)
		if variants then
			for _, rule in pairs(variants) do
				if not state.secure[rule] then
					state.secure[rule] = CreateSaoSecureArm(widget, rule)
				end
			end
		end
	end
end

local function PrepareSaoScreenGlow(widget, candidates)
	if not (Flux.Client and Flux.Client.isForever) or InLockdown() then
		return
	end
	local spellID = ResolveGlowSpell(widget)
	if not widget._fluxSaoScreenGlow then
		if not (SaoScreenEffectsForSpell(spellID) or (candidates and next(candidates)))
			or not (CreateFrame and widget.GetSize and Glow.CanPrepareSecureAura()) then
			return
		end
		local ok, alert = pcall(NewSaoAlert, widget, widget)
		if not ok or not (alert and alert.ProcLoop) then
			return
		end
		alert:SetAlpha(0)
		local state = { frame = alert, alpha = 0, secure = {} }
		widget._fluxSaoScreenGlow = state
		if alert.HookScript then
			-- The template can stop its loop on hide, including inherited hides.
			-- Reconcile on show without querying animation progress in combat.
			alert:HookScript("OnShow", function() SyncSaoScreenLoop(state, false) end)
		end
		diagnostics.screenReady = diagnostics.screenReady + 1
		if not screenGlowDriver then
			ResolveProcSpellNames()
			screenGlowDriver = CreateFrame("Frame")
			screenGlowDriver:SetScript("OnUpdate", UpdateSaoScreenGlows)
			screenGlowDriver:Hide()
		end
	end
	local state = widget._fluxSaoScreenGlow
	PrepareSaoSecureArms(widget, state, SaoScreenEffectsForSpell(spellID))
	PrepareSaoSecureArms(widget, state, candidates)
	if not widget._fluxHost and not widget._fluxBadgeHost then
		Glow.SyncSecureAura(widget, spellID,
			not widget._fluxParked and not widget._fluxBadgeCombatVisHidden)
	end
end

function Glow.EnsureSecureAura(widget, candidates)
	if widget then
		PrepareSaoScreenGlow(widget, candidates)
	end
end

--- SAO __sao: membership + owner settle only. Flux owns glow paint.
function Glow.InstallSAO(frame)
	if not frame then
		return
	end
	frame.__sao = frame.__sao or {}
	frame.__sao._fluxEffectGlow = true
	frame.__sao.useExternalGlow = true
	frame.__sao.DoesIgnoreNative = function()
		return false
	end
	frame.__sao.GetGlowID = function()
		return ResolveGlowSpell(frame)
	end
	frame.__sao.EnableGlow = function()
		if saoEnableDepth > 0 then
			return
		end
		saoEnableDepth = saoEnableDepth + 1
		Notify()
		saoEnableDepth = saoEnableDepth - 1
	end
	frame.__sao.DisableGlow = function()
		if saoEnableDepth > 0 then
			return
		end
		saoEnableDepth = saoEnableDepth + 1
		Notify()
		saoEnableDepth = saoEnableDepth - 1
	end
	if not PrepareForeverModernGlow(frame) then
		PrepareForeverSaoGlow(frame)
	end
	PrepareSaoScreenGlow(frame)
end

function Glow.NotifySAO(frame)
	if not frame then
		return
	end
	Glow.InstallSAO(frame)
end

function Glow.Start()
	if started then
		return
	end
	started = true
	TryBind()
	local Ev = Flux.Events
	if Ev and Ev.Register then
		if Flux.Client and Flux.Client.isForever then
			Ev.Register("PLAYER_TARGET_CHANGED", RefreshSaoTargetContainers)
		end
		Ev.Register("SPELL_ACTIVATION_OVERLAY_GLOW_SHOW", function(_, spellId)
			if type(spellId) == "number" and (not issecretvalue or not issecretvalue(spellId)) then
				overlayed[spellId] = true
			end
			Notify("native.glow")
		end)
		Ev.Register("SPELL_ACTIVATION_OVERLAY_GLOW_HIDE", function(_, spellId)
			if type(spellId) == "number" and (not issecretvalue or not issecretvalue(spellId)) then
				overlayed[spellId] = nil
			end
			Notify("native.glow")
		end)
		Ev.Register("ADDON_LOADED", function(_, name)
			if name == "SpellActivationOverlay" then
				TryBind()
				Notify("sao.ready")
			end
		end)
		Ev.Register("PLAYER_LOGIN", function()
			TryBind()
			Notify()
		end)
		Ev.Register("PLAYER_REGEN_ENABLED", function()
			if not capturedSao or (Flux.Client and Flux.Client.isForever) then
				TryBind()
			end
			Notify()
		end)
	end
	if not capturedSao or (Flux.Client and Flux.Client.isForever) then
		local Timer = Flux.Timer
		if Timer and Timer.NewTicker then
			bindTicker = Timer.NewTicker(0.25, PulseBind, 40)
		end
	end
end

_G.FluxEffectGlow = Glow
