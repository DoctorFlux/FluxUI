-- SecureClickProxy.lua — secure Click() of a Blizzard button over a FluxUI frame.
-- A FluxUI click handler that opens a Blizzard panel runs it as addon code. On
-- Forever's gamepad UI that ends in the protected SetPreferredGamepadInteractTarget(),
-- and CharacterFrame:OnShow throws on secret health. A hardware click on a
-- SecureActionButton runs the Blizzard button's own OnClick untainted.
-- Parented to UIParent: a protected child or anchor would make the FluxUI
-- frame protected in combat. Docked item buttons can stay over their owners.
-- Preserve the template's OnClick. Hover is polled from a separate frame.
-- Only item-use proxies add PreClick and PostClick receipt hooks.
local addonName, ns = ...
local Flux = ns.Flux

local type = type
local pairs = pairs
local issecretvalue = issecretvalue
local InCombatLockdown = InCombatLockdown

local Proxy = {SupportsItemUse = true}
Flux.SecureClickProxy = Proxy

local entries = {}
local pending = {}
local EnsurePoll

local function Plain(value)
	if type(value) ~= "number" or (issecretvalue and issecretvalue(value)) then
		return nil
	end
	return value
end

local function HideProxy(entry)
	local button = entry.button
	if button and button:IsShown() and not InCombatLockdown() then
		button:Hide()
	end
end

local function Place(entry)
	local owner, button = entry.owner, entry.button
	local scale = Plain(owner:GetEffectiveScale())
	local parentScale = Plain(UIParent:GetEffectiveScale())
	local left, bottom, width, height = owner:GetRect()
	left, bottom, width, height = Plain(left), Plain(bottom), Plain(width), Plain(height)
	local originX, originY = Plain(UIParent:GetLeft()), Plain(UIParent:GetBottom())
	if not (scale and parentScale and parentScale > 0 and left and bottom and width and height and originX and originY)
		or width <= 0 or height <= 0 then return false end
	local k = scale / parentScale
	local x, y = left * k - originX, bottom * k - originY
	width, height = width * k, height * k
	local strata = entry.pinned and "FULLSCREEN_DIALOG" or owner:GetFrameStrata()
	local level = math.min(owner:GetFrameLevel() + 20, 10000)
	if entry.x ~= x or entry.y ~= y or entry.width ~= width or entry.height ~= height then
		button:ClearAllPoints()
		button:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x, y)
		button:SetSize(width, height)
		entry.x, entry.y, entry.width, entry.height = x, y, width, height
	end
	if entry.strata ~= strata then button:SetFrameStrata(strata); entry.strata = strata end
	if entry.level ~= level then button:SetFrameLevel(level); entry.level = level end
	return true
end

local function Arm(entry)
	local owner, button = entry.owner, entry.button
	if not button or InCombatLockdown() or not owner:IsVisible() or not entry.enabled() then
		if entry.spell or entry.item then HideProxy(entry) end
		return
	end
	local target, spell
	local item = entry.item and entry.item()
	if not item then entry.pinned = nil end
	if entry.spell or entry.item then
		spell = not item and entry.spell and Plain(entry.spell())
		if not item and (not spell or spell <= 0 or spell % 1 ~= 0) then HideProxy(entry); return end
	elseif not entry.macrotext then
		target = entry.target and entry.target()
		if not target then
			return
		end
	end
	if not Place(entry) then
		if spell or item then HideProxy(entry) end
		return
	end
	if entry.item then
		button:SetAttribute("type", item and "item" or "spell")
		button:SetAttribute("item", nil)
	end
	if item then
		button:SetAttribute("spell", nil)
	elseif spell then
		button:SetAttribute("spell", spell)
	elseif entry.macrotext then
		button:SetAttribute("macrotext", entry.macrotext)
	else
		button:SetAttribute("clickbutton", target)
	end
	button:Show()
	EnsurePoll()
end

local watcher
local polling = false

local function MouseOver(frame)
	return frame and frame.IsMouseOver and frame:IsMouseOver()
end

local function SetInside(entry, inside)
	if entry.inside == inside then
		return
	end
	entry.inside = inside
	local owner = entry.owner
	if inside then
		if owner.LockHighlight then
			owner:LockHighlight()
		end
		entry.onEnter(owner)
		return
	end
	if owner.UnlockHighlight then
		owner:UnlockHighlight()
	end
	entry.onLeave(owner)
	entry.seenOver = nil
	if not entry.pinned then HideProxy(entry) end
end

local PINNED_PLACE_INTERVAL = 0.10
local pinnedElapsed = 0

local function Poll(_, elapsed)
	local any = false
	local checkPinned = (elapsed == nil)
	if not checkPinned then
		pinnedElapsed = pinnedElapsed + elapsed
		if pinnedElapsed >= PINNED_PLACE_INTERVAL then
			pinnedElapsed = 0
			checkPinned = true
		end
	end
	for _, entry in pairs(entries) do
		local button = entry.button
		if entry.pinned and button and not InCombatLockdown() then
			local owner = entry.owner
			local disabled = owner.IsEnabled and not owner:IsEnabled()
			if not owner:IsVisible() or disabled or (checkPinned and not Place(entry)) then
				HideProxy(entry)
			end
		end
		if button and button:IsShown() then
			any = true
			local over = MouseOver(button) or MouseOver(entry.owner)
			if over then
				entry.seenOver = true
				SetInside(entry, true)
			elseif entry.seenOver then
				SetInside(entry, false)
			end
		elseif entry.inside then
			SetInside(entry, false)
		end
	end
	if not any and watcher then
		watcher:SetScript("OnUpdate", nil)
		polling = false
	end
end

function EnsurePoll()
	if polling then
		return
	end
	if not watcher then
		watcher = CreateFrame("Frame")
	end
	polling = true
	watcher:SetScript("OnUpdate", Poll)
end

local function Build(entry)
	if InCombatLockdown() then return false end
	if entry.button then return true end
	local dynamic = entry.spell or entry.item
	if dynamic and not RegisterStateDriver then return false end
	local template = dynamic and "SecureActionButtonTemplate,SecureHandlerStateTemplate" or "SecureActionButtonTemplate"
	local ok, button = pcall(CreateFrame, "Button", nil, UIParent, template)
	if not ok or not button then
		return
	end
	entry.button = button
	button:Hide()
	button:RegisterForClicks(entry.clicks)
	button:SetAttribute("useOnKeyDown", false)
	if dynamic then
		if entry.spell then button:SetAttribute("type", "spell") end
		button:SetAttribute("_onstate-fluxcombat", [[ if newstate == "locked" then self:Hide() end ]])
		RegisterStateDriver(button, "fluxcombat", "[combat] locked; ready")
	elseif entry.macrotext then
		button:SetAttribute("type", "macro")
		button:SetAttribute("macrotext", entry.macrotext)
	else
		button:SetAttribute("type", "click")
	end
	if entry.item then
		local finish
		-- The template keeps ownership of OnClick. Each hardware press
		-- rechecks the owner and arms a single exact bag slot.
		button:HookScript("PreClick", function(self, mouseButton, down)
			finish = nil
			if InCombatLockdown() then return end
			self:SetAttribute("item", nil)
			if not entry.owner:IsVisible() or not entry.enabled() then
				self:SetAttribute("type", nil)
				return
			end
			if self:GetAttribute("type") ~= "item" or mouseButton ~= "LeftButton" or down
				or not entry.item() then return end
			local item, receipt = entry.prepareItem()
			if type(item) == "string" and item:match("^%d+ %d+$") and type(receipt) == "function" then
				finish = receipt
				self:SetAttribute("item", item)
			end
		end)
		button:HookScript("PostClick", function(self)
			if not InCombatLockdown() then self:SetAttribute("item", nil) end
			local receipt = finish
			finish = nil
			if receipt then receipt() end
		end)
	end
end

local function OwnerScript(owner, scriptName)
	return function()
		local handler = owner:GetScript(scriptName)
		if handler then
			handler(owner)
		end
	end
end

--- opts.target(): Blizzard button to Click(). opts.macrotext: secure /slash.
--- opts.spell(): Current positive spell ID, or nil when the owner has another action.
--- opts.item(): Whether the owner currently shows an item-use action.
--- opts.prepareItem(): Verified "bag slot" and a receipt callback to run after the click.
--- opts.enabled(): checked on every hover.
--- opts.clicks: RegisterForClicks value, default "AnyUp".
--- opts.onEnter / opts.onLeave: tooltip handlers, default the owner's own scripts.
function Proxy.Attach(owner, opts)
	if not owner or not owner.HookScript or not opts or entries[owner] then
		return
	end
	local item = type(opts.item) == "function" and type(opts.prepareItem) == "function" and opts.item or nil
	if not opts.target and type(opts.macrotext) ~= "string" and type(opts.spell) ~= "function" and not item then
		return
	end
	local entry = {
		owner = owner,
		target = opts.target,
		spell = opts.spell,
		item = item,
		prepareItem = opts.prepareItem,
		macrotext = opts.macrotext,
		enabled = opts.enabled,
		clicks = opts.clicks or "AnyUp",
		onEnter = opts.onEnter or OwnerScript(owner, "OnEnter"),
		onLeave = opts.onLeave or OwnerScript(owner, "OnLeave"),
	}
	entries[owner] = entry
	owner:HookScript("OnEnter", function()
		Arm(entry)
	end)
	-- The proxy covers the owner, so the owner leaves as soon as it shows.
	owner:HookScript("OnLeave", function()
		C_Timer.After(0, function()
			local button = entry.button
			if not entry.pinned and button and not button:IsMouseOver() and not owner:IsMouseOver() then
				HideProxy(entry)
			end
		end)
	end)
	owner:HookScript("OnHide", function() HideProxy(entry) end)
	owner:HookScript("OnShow", function()
		if entry.pinned then Arm(entry) end
	end)
	if InCombatLockdown() then
		pending[#pending + 1] = entry
	else
		Build(entry)
	end
end

function Proxy.Refresh(owner, armItem)
	local entry = entries[owner]
	local button = entry and (entry.spell or entry.item) and entry.button
	if not button or InCombatLockdown() then return end
	local wasPinned = entry.pinned
	entry.pinned = armItem and entry.item and entry.item() and true or nil
	if wasPinned and not entry.pinned and not MouseOver(owner) then
		HideProxy(entry)
		return
	end
	if entry.pinned or button:IsShown() or MouseOver(owner) then
		Arm(entry)
	end
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_REGEN_ENABLED")
events:SetScript("OnEvent", function()
	for i = #pending, 1, -1 do
		if InCombatLockdown() then return end
		if Build(pending[i]) then
			pending[i] = nil
		end
	end
	for _, entry in pairs(entries) do
		local button = entry.button
		if entry.pinned then
			Arm(entry)
		elseif button and not button:IsMouseOver() then
			HideProxy(entry)
		end
	end
end)
