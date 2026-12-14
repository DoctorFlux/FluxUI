-- Alt-click attachment uses the Flux container adapter and one hook per client family.
local checks = 0
local function check(ok, label) checks = checks + 1; assert(ok, label) end

local function Run(retail)
	local hooks = {}
	local eventFrame
	CreateFrame = function()
		if eventFrame then
			local catcher = {}
			function catcher:Hide() self.shown = false end
			function catcher:Show() self.shown = true end
			function catcher:SetParent(parent) self.parent = parent end
			function catcher:EnableMouse(enabled) self.mouse = enabled end
			function catcher:SetPropagateMouseMotion(propagate) self.motionPropagates = propagate end
			function catcher:SetPropagateMouseClicks(propagate) self.clickPropagates = propagate end
			function catcher:SetFrameStrata(strata) self.strata = strata end
			function catcher:SetFrameLevel(level) self.level = level end
			function catcher:SetPassThroughButtons(...) self.passed = {...} end
			function catcher:SetScript(event, handler) self[event] = handler end
			for _, name in ipairs({"RegisterForClicks",
				"ClearAllPoints", "SetAllPoints"}) do catcher[name] = function() end end
			eventFrame.catcher = catcher
			return catcher
		end
		eventFrame = { events = {} }
		function eventFrame:RegisterEvent(event) self.events[event] = true end
	function eventFrame:UnregisterEvent(event) self.events[event] = nil end
		function eventFrame:SetScript(event, fn)
			if event == "OnEvent" then self.onEvent = fn else self[event] = fn end
		end
		return eventFrame
	end
	hooksecurefunc = function(name, method, fn)
		if type(name) == "table" then hooks[method] = fn
		else hooks[name] = method end
	end
	C_Container = { UseContainerItem = function() end }
	HandleModifiedItemClick = function() end
	ContainerFrameItemButton_OnModifiedClick = function() end
	ContainerFrameItemButton_OnClick = function() end
	SendMailFrame = { IsShown = function() return true end }
	local alt, cursor, full, bound, locked, combat = true, false, false, false, false, false
	IsAltKeyDown = function() return alt end
	CursorHasItem = function() return cursor end
	InCombatLockdown = function() return combat end
	IsModifiedClick = function() return false end
	GetMouseButtonClicked = function() return "LeftButton" end
	HasSendMailItem = function(i) return full and i <= 12 end
	ATTACHMENTS_MAX_SEND = 12
	local attached, picked = 0, 0
	ClickSendMailItemButton = function() attached = attached + 1; cursor = false end
	ClearCursor = function() cursor = false end
	local ns = { Flux = {
		Client = { isRetail = retail },
		Timer = {After = function(_, callback) callback() end},
		Container = {
			GetItemInfo = function() return { itemID = 42, isBound = bound, isLocked = locked } end,
			PickupItem = function() picked = picked + 1; cursor = true end,
		},
	} }
	assert(loadfile("Mail/QuickAttach.lua"))("_FluxUI", ns)
	local mail = ns.Flux.Mail
	check(eventFrame.events.MAIL_SHOW and eventFrame.events.MAIL_CLOSED, "mail lifecycle registered")
	check(not mail.AttachBagItem(0, 1), "closed mailbox blocks attach")
	eventFrame.onEvent(eventFrame, "MAIL_SHOW")
	check(mail.AttachBagItem(0, 1), "attaches through Flux adapter")
	check(attached == 1 and picked == 1, "one pickup and one native attach")
	alt = false
	check(not mail.AttachBagItem(0, 1), "requires alt")
	alt = true; bound = true
	check(not mail.AttachBagItem(0, 1), "bound item skipped")
	bound = false; locked = true
	check(not mail.AttachBagItem(0, 1), "locked item skipped")
	locked = false; full = true
	check(not mail.AttachBagItem(0, 1), "full outgoing mail skipped")
	full = false; combat = true
	check(not mail.AttachBagItem(0, 1), "combat skipped")
	combat = false
	local location = { IsBagAndSlot = function() return true end, GetBagAndSlot = function() return 0, 1 end }
	local parent = { GetID = function() return 0 end }
	local button = { GetParent = function() return parent end, GetID = function() return 1 end }
	local before = attached
	hooks.HandleModifiedItemClick(nil, location)
	hooks.ContainerFrameItemButton_OnModifiedClick(button, "LeftButton")
	check(attached == before + 1, "only client-family hook acts")
	local pickedBefore = picked
	mail.HasExternalMailboxOwner = function() return true end
	hooks.HandleModifiedItemClick(nil, location)
	hooks.ContainerFrameItemButton_OnModifiedClick(button, "LeftButton")
	check(picked == pickedBefore and not mail.AttachBagItem(0, 1, true),
		"an external owner blocks both the modified-click and category attachment path")
	mail.HasExternalMailboxOwner = nil
	local overflow = 0
	mail.QueueFullDraftClick = function(bag, slot)
		assert(bag == 0 and slot == 1)
		overflow = overflow + 1
		return true
	end
	hooks.ContainerFrameItemButton_OnClick(button, "LeftButton")
	hooks.ContainerFrameItemButton_OnClick(button, "RightButton")
	check(overflow == 1 and attached == before + 1, "right-click offers overflow without another native attachment")
	hooks.UseContainerItem(0, 1)
	check(overflow == 1, "the container fallback ignores left-click")
	GetMouseButtonClicked = function() return "RightButton" end
	hooks.UseContainerItem(0, 1)
	check(overflow == 2, "the container fallback recognizes native right-click routes")
	button.GetBagID = function() return 0 end
	button.GetFrameStrata = function() return "MEDIUM" end
	button.GetFrameLevel = function() return 1 end
	GetMouseFoci = function() return {button} end
	mail.WantsOutgoingOverflow = function() return true end
	eventFrame.onEvent(eventFrame, "MAIL_SHOW")
	eventFrame.onEvent(eventFrame, "MAIL_SEND_INFO_UPDATE")
	local catcher = eventFrame.catcher
	check(catcher.shown and catcher.mouse and catcher.parent == button and catcher.passed[1] == "LeftButton",
		"the final native attachment arms a right-click catcher in the bag button hierarchy")
	check(catcher.strata == "TOOLTIP" and catcher.level == 51 and catcher.motionPropagates and catcher.clickPropagates == false,
		"the input guard propagates hover and stops the right click above the bag control")
	GetMouseFoci = function() return {catcher} end
	eventFrame.OnUpdate(eventFrame, 0.06)
	check(catcher.shown, "the catcher stays in place when it becomes the mouse click focus")
	catcher.OnMouseUp(catcher, "LeftButton")
	catcher.OnMouseUp(catcher, "RightButton")
	check(overflow == 3, "the catcher queues the slot without issuing a native use call")
	local nativeClicks = 0
	local script = function() nativeClicks = nativeClicks + 1 end
	local safeButton = {
		GetBagID = function() return 5 end, GetID = function() return 99 end,
		GetFrameLevel = button.GetFrameLevel,
		BGR = { itemLocation = { bagID = 0, slotIndex = 1 } },
		IsProtected = function() return false end,
		GetScript = function() return script end,
		SetScript = function(_, _, handler) script = handler end,
	}
	GetMouseFoci = function() return {safeButton} end
	eventFrame.OnUpdate(eventFrame, 0.06)
	check(catcher.shown and catcher.parent == safeButton,
		"the input guard stays active even if the native button accepts an OnClick wrapper")
	catcher.OnMouseUp(catcher, "RightButton")
	script(safeButton, "LeftButton")
	check(overflow == 4 and nativeClicks == 1,
		"the Baganator button uses its current bag and slot, and keeps native left-click")
	local queue, rejected = mail.QueueFullDraftClick, nil
	mail.QueueFullDraftClick = function() return false, "locked" end
	mail.ReportOverflowRejection = function(reason) rejected = reason end
	catcher.OnMouseUp(catcher, "RightButton")
	check(rejected == "locked" and nativeClicks == 1, "a rejected captured click reports why and never reaches the native draft")
	mail.QueueFullDraftClick = queue
	eventFrame.onEvent(eventFrame, "MAIL_CLOSED")
	hooks.ContainerFrameItemButton_OnClick(button, "RightButton")
	script(safeButton, "RightButton")
	check(overflow == 4 and nativeClicks == 2 and not catcher.shown, "closing the mailbox restores the bag handler")
	GetMouseFoci = nil
	check(not mail.AttachBagItem(0, 1), "close disarms attach")

	ns.Flux.Inventory = {Containers = {IsCarriedBag = function(bag) return bag == 0 end}}
	ns.Flux.Timer = {After = function(_, callback) callback() end}
	local nativeScript = function() nativeClicks = nativeClicks + 1 end
	local function NewBagButton()
		return { GetBagID = button.GetBagID, GetID = button.GetID,
			IsProtected = function() return false end, click = nativeScript,
			GetScript = function(self) return self.click end,
			SetScript = function(self, _, handler) self.click = handler end }
	end
	local native, baganator, pooled = NewBagButton(), NewBagButton(), NewBagButton()
	local shift, control, bulk = false, false, 0
	alt = false
	IsShiftKeyDown = function() return shift end
	IsControlKeyDown = function() return control end
	IsModifiedClick = function() return shift or control end
	mail.WantsMatchingOutgoingStacks = function() return true end
	mail.AddMatchingOutgoingStacks = function(bag, slot)
		assert(bag == 0 and slot == 1)
		bulk = bulk + 1
		return true
	end
	mail.WantsOutgoingOverflow = function() return false end
	EventRegistry = nil
	GetMouseFoci = function() return {button} end
	eventFrame.onEvent(eventFrame, "MAIL_SHOW")
	control = true
	eventFrame.onEvent(eventFrame, "MODIFIER_STATE_CHANGED")
	check(not catcher.shown, "a single modifier leaves the ordinary bag controls alone")
	shift = true
	eventFrame.onEvent(eventFrame, "MODIFIER_STATE_CHANGED")
	check(catcher.shown and catcher.parent == button, "the chord catches the click before native mail is full")
	catcher.OnMouseUp(catcher, "RightButton")
	hooks.ContainerFrameItemButton_OnClick(button, "RightButton")
	hooks.UseContainerItem(0, 1)
	check(bulk == 1, "post-hooks do not repeat or fall back to a single attachment for the chord")
	GetMouseFoci = function() return {safeButton} end
	eventFrame.OnUpdate(eventFrame, 0.06)
	catcher.OnMouseUp(catcher, "RightButton")
	check(bulk == 2, "Baganator's current physical slot uses the same bulk gesture")
	shift, control = false, false
	eventFrame.onEvent(eventFrame, "MODIFIER_STATE_CHANGED")
	check(not catcher.shown, "releasing the modifiers disarms the bulk capture")
	GetMouseFoci = nil
	mail.WantsOutgoingOverflow = function() return true end
	ContainerFrameCombinedBags = { IsShown = function() return true end,
		EnumerateValidItems = function() return ipairs({native}) end }
	ContainerFrameItemButtonMixin = {Initialize = function() end}
	FluxBaganatorCompat = { ForEachVisibleItemButton = function(visit) visit(baganator) end }
	eventFrame.onEvent(eventFrame, "MAIL_SHOW")
	eventFrame.onEvent(eventFrame, "MAIL_SEND_INFO_UPDATE")
	local beforeQueues, beforeNative = overflow, nativeClicks
	native.click(native, "RightButton")
	baganator.click(baganator, "RightButton")
	check(overflow == beforeQueues + 2 and nativeClicks == beforeNative,
		"visible native and Baganator slots intercept the first right-click without waiting for hover")
	baganator.click = nativeScript
	eventFrame.onEvent(eventFrame, "BAG_UPDATE_DELAYED")
	baganator.click(baganator, "RightButton")
	check(overflow == beforeQueues + 3 and nativeClicks == beforeNative, "a recycled bag script is rebound")
	hooks.Initialize(pooled)
	pooled.click(pooled, "RightButton")
	check(overflow == beforeQueues + 4 and nativeClicks == beforeNative, "the native mixin binds a newly initialized pooled button")
	for _, current in ipairs({native, baganator}) do
		current.icon = {GetTexture = function() return 123 end}
		current.HookScript = function() end
		current.CreateTexture = function(self)
			local shade = {}
			function shade:SetAllPoints() end
			function shade:SetTexture(texture) self.texture = texture end
			function shade:SetDesaturated(on) self.gray = on end
			function shade:SetVertexColor() end
			function shade:SetShown(on) self.shown = on end
			self.shade = shade
			return shade
		end
	end
	ns.Flux.AccountInventory = {
		HasOutgoingBagMarks = function() return true end,
		IsOutgoingBagSlot = function(bag, slot) return bag == 0 and slot == 1 end,
	}
	mail.RefreshOutgoingBags()
	check(native.shade.shown and native.shade.gray and baganator.shade.shown and baganator.shade.gray,
		"both visible bag views gray the same queued slot without hovering on either")
	ns.Flux.AccountInventory = nil
	local locked = true
	local link = "|Hitem:30|h[Test stack]|h"
	ns.Flux.Container.GetItemInfo = function() return { hyperlink = link, stackCount = 5, isLocked = locked } end
	HasSendMailItem = function(slot) return slot == 1 end
	GetSendMailItemLink = function() return link end
	GetSendMailItem = function() return "Test stack", 30, 123, 5 end
	eventFrame.onEvent(eventFrame, "MAIL_SEND_INFO_UPDATE")
	check(native.shade.shown and baganator.shade.shown, "both bag views gray a matching locked native attachment")
	locked = false
	eventFrame.onEvent(eventFrame, "MAIL_SEND_INFO_UPDATE")
	check(not native.shade.shown and not baganator.shade.shown, "an unlocked matching stack stays bright")
	eventFrame.onEvent(eventFrame, "MAIL_CLOSED")
	check(not native.shade.shown and not baganator.shade.shown, "closing clears both visible bag markers")
	check(native.click == nativeScript and baganator.click == nativeScript and pooled.click == nativeScript,
		"closing restores both bag implementations")
	ContainerFrameCombinedBags, ContainerFrameItemButtonMixin, FluxBaganatorCompat = nil, nil, nil
	GetSendMailItemLink, GetSendMailItem = nil, nil
end

Run(true)
Run(false)
print("Flux mail quick attach: " .. checks .. " checks passed")
