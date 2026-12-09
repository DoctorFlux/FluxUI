-- ButtonFX/Click.lua — ButtonForge secure click contract, verbatim.
--
-- Addon buttons reach SecureActionButton_OnClick with isSecureAction nil, so
-- isSecureMousePress is false and pressAndHoldAction keeps useOnKeyDown true.
-- Mouse-down is swallowed by the wrap; mouse-up falls through and resolves as
-- the hold-release path, which reads `typerelease` (mirrored onto `type`).
--
-- The wrap must not write useOnKeyDown or pressAndHoldAction. Classic strip
-- keys return a message so the post-body can clear their temporary selectors.
--
-- Forever has no WrapScript. Stock OnClick cannot pass isSecureAction, so
-- mouse and keys share one useOnKeyDown gate. Do not SetScript OnClick —
-- calling SecureActionButton_OnClick from addon Lua taints UseAction.
-- Ordinary hosts register AnyUp with useOnKeyDown false (mouse on release).
-- HUD hosts explicitly opt into AnyDown with useOnKeyDown true for mouse/keys.
-- Forever strip keys click a hidden AnyDown proxy with the live action bundle.
local addonName, ns = ...
local Flux = ns.Flux

local ButtonFX = Flux.ButtonFX or {}
Flux.ButtonFX = ButtonFX

local Click = {}
ButtonFX.Click = Click

local wrapFrame

-- KeyBind remaps to LeftButton per CVar. ConjureBind remaps to RightButton.
-- Extra window: mouse-down is swallowed. Mouse-up falls through so the secure
-- handler runs the release path (typerelease / typerelease2 / typerelease3).
-- HUD grids / trinkets (opts.onDown): mouse, use and conjure keys always fire
-- on press, independently of the action-bar CVar. Swallow up to avoid reuse.
-- The empower gate follows the same modifier paging the click does: Bars.State
-- stamps shift-IsEmpowerSpell* / ctrl-IsEmpowerSpell* next to shift-action* /
-- ctrl-action*, and IsShiftKeyDown / IsControlKeyDown are both in the
-- restricted environment. Reading only the bare attribute gated an empowered
-- spell on a mini row against whatever sat on the main row. Widgets without the
-- prefixed twins (Extra window, grids) fall back to the bare attribute.
local CLICK_SNIPPET = [[
	local utility = button and button ~= "LeftButton" and button ~= "RightButton" and self:GetAttribute("flux-utility-key-" .. button)
	if (button == "KeyBind" or utility) then
		local liveKeySelection = button == "KeyBind" and self:GetAttribute("flux-live-key-selection")
		local IsEmpowerSpell
		if liveKeySelection then
			IsEmpowerSpell = self:GetAttribute("IsEmpowerSpell")
		elseif (IsShiftKeyDown()) then
			IsEmpowerSpell = self:GetAttribute("shift-IsEmpowerSpell*")
		elseif (IsControlKeyDown()) then
			IsEmpowerSpell = self:GetAttribute("ctrl-IsEmpowerSpell*")
		else
			IsEmpowerSpell = self:GetAttribute("IsEmpowerSpell*")
		end
		if (IsEmpowerSpell == nil) then
			IsEmpowerSpell = self:GetAttribute("IsEmpowerSpell")
		end
		if down then
			if not (ActionButtonUseKeyDown or IsEmpowerSpell) then return false end
		elseif (ActionButtonUseKeyDown or IsEmpowerSpell) and (not IsEmpowerSpell or empowerTapControls) then
			return false
		end
		if liveKeySelection then
			-- A bound chord can hide its modifiers from the native click. Use the
			-- secure main row's live selection and keep LeftButton on this host.
			self:SetAttribute("*action1", self:GetAttribute("action"))
			self:SetAttribute("*type1", self:GetAttribute("type"))
			self:SetAttribute("*typerelease1", self:GetAttribute("typerelease"))
			self:SetAttribute("*macrotext1", self:GetAttribute("macrotext") or "")
			self:SetAttribute("*clickbutton1", self:GetAttribute("clickbutton") or "")
			self:SetAttribute("*checkmouseovercast1", self:GetAttribute("checkmouseovercast") or "")
			return "LeftButton", true
		end
		return utility and button or "LeftButton"
	elseif (button == "ConjureBind") then
		local IsEmpowerSpell = self:GetAttribute("IsEmpowerSpell")
		if (down) then
			if (ActionButtonUseKeyDown or IsEmpowerSpell) then
				return "RightButton"
			else
				return false
			end
		else
			if ((not ActionButtonUseKeyDown and not IsEmpowerSpell) or (IsEmpowerSpell and not empowerTapControls)) then
				return "RightButton"
			else
				return false
			end
		end
	elseif (down) then
		return false
	end
]]

local CLEAR_LIVE_KEY_SELECTION = [[
	self:SetAttribute("*action1", nil)
	self:SetAttribute("*type1", nil)
	self:SetAttribute("*typerelease1", nil)
	self:SetAttribute("*macrotext1", nil)
	self:SetAttribute("*clickbutton1", nil)
	self:SetAttribute("*checkmouseovercast1", nil)
]]

local CLICK_SNIPPET_ON_DOWN = [[
	local utility = button and button ~= "LeftButton" and button ~= "RightButton" and self:GetAttribute("flux-utility-key-" .. button)
	if (not down) then
		return false
	elseif (button == "KeyBind" or utility) then
		return utility and button or "LeftButton"
	elseif (button == "ConjureBind") then
		return "RightButton"
	end
]]

local function InLockdown()
	return InCombatLockdown and InCombatLockdown()
end

local function EnsureWrap()
	if wrapFrame then
		return wrapFrame
	end
	if InLockdown() then return nil end
	local ok, frame = pcall(CreateFrame, "Frame", "FluxButtonFXClickWrap", UIParent, "SecureHandlerBaseTemplate")
	if ok and frame then
		wrapFrame = frame
		wrapFrame:Hide()
		Click.SyncCVars()
	end
	return wrapFrame
end

function Click.SyncCVars()
	local wrap = EnsureWrap()
	if not wrap or InLockdown() then
		return false
	end
	local keyDown = false
	if Flux.CVar and Flux.CVar.GetBool then
		keyDown = Flux.CVar.GetBool("ActionButtonUseKeyDown") and true or false
	elseif GetCVarBool then
		keyDown = GetCVarBool("ActionButtonUseKeyDown") and true or false
	end
	local empower = false
	if GetCVarBool then
		empower = GetCVarBool("empowerTapControls") and true or false
	end
	wrap:SetAttribute("CVar_ActionButtonUseKeyDown", keyDown)
	wrap:SetAttribute("CVar_empowerTapControls", empower)
	if wrap.Execute then
		local Restricted = Flux.Restricted
		if Restricted and Restricted.Execute then
			return Restricted.Execute(wrap, [[
			ActionButtonUseKeyDown = owner:GetAttribute("CVar_ActionButtonUseKeyDown")
			empowerTapControls = owner:GetAttribute("CVar_empowerTapControls")
		]])
		else
			wrap:Execute([[
			ActionButtonUseKeyDown = owner:GetAttribute("CVar_ActionButtonUseKeyDown")
			empowerTapControls = owner:GetAttribute("CVar_empowerTapControls")
		]])
		end
	end
	return true
end

--- Mirror type* onto typerelease* (ButtonForge). Hold-release reads typerelease,
--- typerelease2, typerelease3 — not type / type2 / type3. Action slots use
--- "action" (UseAction), never "actionrelease".
local RELEASE_TYPE_KEYS = {
	"type",
	"type1",
	"type2",
	"type3",
	-- Strip modifier paging: Bars.State writes these wildcard sets so
	-- CalculateAction resolves nomod / SHIFT / CTRL from the live modifier state
	-- at press time. Without the release mirror a held SHIFT would cast on down
	-- and never resolve the hold-release path.
	"type*",
	"shift-type*",
	"ctrl-type*",
	"shift-type1",
	"ctrl-type1",
	"alt-type1",
	"alt-ctrl-type1",
	"alt-shift-type1",
	"ctrl-shift-type1",
	"alt-ctrl-shift-type1",
	"shift-type2",
	"ctrl-type2",
	"alt-type2",
	"shift-type3",
	"ctrl-type3",
	"alt-type3",
}

function Click.MirrorTypeRelease(widget)
	if not widget or not widget.GetAttribute then
		return false
	end
	for i = 1, #RELEASE_TYPE_KEYS do
		local key = RELEASE_TYPE_KEYS[i]
		local actionType = widget:GetAttribute(key)
		if type(actionType) == "string" and actionType ~= "" then
			local releaseKey = key:gsub("type", "typerelease", 1)
			if not pcall(widget.SetAttribute, widget, releaseKey, actionType) then return false end
		end
	end
	return true
end

--- Wrap clients can WrapScript OnClick. Forever/camelot cannot (Restricted.Works
--- is false); Click.Apply then uses mouse-up on the widget and leaves key-down
--- to a hidden proxy (Bars.Clicks).
function Click.UsesWrap()
	local Restricted = Flux.Restricted
	if Restricted and Restricted.Works then
		return Restricted.Works() and true or false
	end
	return true
end

function Click.Apply(widget, opts)
	if not widget or InLockdown() then
		return false
	end
	opts = opts or {}
	if widget.EnableMouse then
		if not pcall(widget.EnableMouse, widget, true) then return false end
	end
	local Restricted = Flux.Restricted
	local usesWrap = Click.UsesWrap()
	local liveKeySelection = usesWrap and opts.liveKeySelection and not opts.onDown and true or nil
	if widget:GetAttribute("flux-live-key-selection") ~= liveKeySelection then
		widget:SetAttribute("flux-live-key-selection", liveKeySelection)
	end
	if not usesWrap then
		-- Keep the template OnClick (secure). Addon OnClick taints UseAction.
		widget:RegisterForClicks(opts.onDown and "AnyDown" or "AnyUp")
		if not pcall(widget.SetAttribute, widget, "useOnKeyDown", opts.onDown and true or false) then return false end
		return pcall(widget.SetAttribute, widget, "pressAndHoldAction", false)
	end
	local wrap = EnsureWrap()
	if not wrap or not wrap.WrapScript then return false end
	pcall(wrap.UnwrapScript, wrap, widget, "OnClick")
	if not pcall(widget.SetAttribute, widget, "pressAndHoldAction", true) then return false end
	-- ButtonForge never sets useOnKeyDown; nil defers to the CVar.
	if not pcall(widget.SetAttribute, widget, "useOnKeyDown", nil) then return false end
	if not Click.MirrorTypeRelease(widget) then return false end
	if opts.empower then
		if not pcall(widget.SetAttribute, widget, "IsEmpowerSpell", true) then return false end
	end
	widget:RegisterForClicks("AnyUp", "AnyDown")
	local snippet = (opts.onDown and CLICK_SNIPPET_ON_DOWN) or CLICK_SNIPPET
	local postSnippet = liveKeySelection and CLEAR_LIVE_KEY_SELECTION or nil
	local ok
	if Restricted and Restricted.WrapScript then
		ok = Restricted.WrapScript(wrap, widget, "OnClick", snippet, postSnippet)
	else
		ok = pcall(wrap.WrapScript, wrap, widget, "OnClick", snippet, postSnippet)
	end
	if not ok then return false end
	return Click.SyncCVars()
end
