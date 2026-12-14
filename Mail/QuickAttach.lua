-- Alt-left-click a bag item to attach it to the open native send-mail form.
local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail or {}
Flux.Mail = Mail

local mailboxOpen = false
local function CanAttach(category, verifiedShipment)
	if not SendMailFrame or not SendMailFrame:IsShown() then return false end
	if not mailboxOpen and not (verifiedShipment and MailFrame and MailFrame:IsShown()) then return false end
	if Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner() then return false end
	if InCombatLockdown and InCombatLockdown() then return false end
	if not verifiedShipment then
		if category then
			if Mail.IsEnabled and not Mail.IsEnabled("QuickAttach") then return false end
		else
			if Mail.IsEnabled and not Mail.IsEnabled("Express") then return false end
			if Mail.GetSetting and Mail.GetSetting("Express", "EnableAltClick") == false then return false end
			if not IsAltKeyDown or not IsAltKeyDown() then return false end
		end
	end
	if CursorHasItem and CursorHasItem() then return false end
	if not ClickSendMailItemButton then return false end
	if not category and IsModifiedClick and (IsModifiedClick("CHATLINK") or IsModifiedClick("DRESSUP")) then return false end
	local slots = ATTACHMENTS_MAX_SEND or 12
	if HasSendMailItem then
		for i = 1, slots do if not HasSendMailItem(i) then return true end end
		return false
	end
	return true
end

function Mail.AttachBagItem(bag, slot, category, shipmentPermit)
	local owner = Flux.Disenchant
	local verifiedShipment = owner and owner.CanAttachReservedSlot
		and owner.CanAttachReservedSlot(bag, slot, shipmentPermit)
	local verifiedNetwork = verifiedShipment and shipmentPermit.network == true
	if not CanAttach(category, verifiedNetwork) then return false end
	if owner and owner.IsReservedSlot and owner.IsReservedSlot(bag, slot) and not verifiedShipment then return false end
	local container = Flux.Container
	if not container or not container.GetItemInfo or not container.PickupItem then return false end
	local info = container.GetItemInfo(bag, slot)
	if not info or not info.itemID or info.isLocked or info.isBound and not verifiedNetwork then return false end
	container.PickupItem(bag, slot)
	if CursorHasItem and not CursorHasItem() then return false end
	ClickSendMailItemButton()
	if CursorHasItem and CursorHasItem() then
		if ClearCursor then ClearCursor() end
		return false
	end
	return true
end

local function FromItemLocation(_, location)
	if Flux.Client and not (Flux.Client.isRetail or Flux.Client.isCamelot) then return end
	if not location or not location.IsBagAndSlot or not location:IsBagAndSlot() then return end
	if GetMouseButtonClicked and GetMouseButtonClicked() ~= "LeftButton" then return end
	local bag, slot = location:GetBagAndSlot()
	if type(bag) == "number" and type(slot) == "number" then Mail.AttachBagItem(bag, slot) end
end

-- Old client container buttons pass their own frame instead of ItemLocation.
local function FromClassicButton(button, mouseButton)
	if Flux.Client and (Flux.Client.isRetail or Flux.Client.isCamelot) then return end
	if mouseButton ~= "LeftButton" or not button or not button.GetParent then return end
	local parent = button:GetParent()
	local bag = parent and parent.GetID and parent:GetID()
	local slot = button.GetID and button:GetID()
	if type(bag) == "number" and type(slot) == "number" then Mail.AttachBagItem(bag, slot) end
end

local dimmed = setmetatable({}, { __mode = "k" })
local nativeDraftStacks = {}
local VisitVisibleBagButtons
local function ButtonSlot(button)
	if not button or button.IsForbidden and button:IsForbidden() then return end
	local parent = button.GetParent and button:GetParent()
	local bag = button.GetBagID and button:GetBagID() or parent and parent.GetID and parent:GetID()
	local slot = button.GetID and button:GetID()
	local location = button.BGR and button.BGR.itemLocation
	if location and location.IsBagAndSlot and location:IsBagAndSlot() and location.GetBagAndSlot then
		bag, slot = location:GetBagAndSlot()
	elseif location and location.bagID ~= nil and location.slotIndex ~= nil then
		bag, slot = location.bagID, location.slotIndex
	end
	if issecretvalue and (issecretvalue(bag) or issecretvalue(slot)) then return end
	if type(bag) == "number" and type(slot) == "number" and slot > 0 then return bag, slot end
end

local function Paint(button)
	local shade = dimmed[button]
	local bag, slot = ButtonSlot(button)
	local account = Flux.AccountInventory
	local marked = mailboxOpen and bag and account and account.IsOutgoingBagSlot and account.IsOutgoingBagSlot(bag, slot)
	if not marked and mailboxOpen and bag and next(nativeDraftStacks) then
		local container = Flux.Container
		local item = container and container.GetItemInfo and container.GetItemInfo(bag, slot)
		if item and not (issecretvalue and issecretvalue(item.isLocked)) and item.isLocked then
			local link, count = item.hyperlink or item.link, item.stackCount or item.count
			if not (issecretvalue and (issecretvalue(link) or issecretvalue(count)))
				and type(link) == "string" and type(count) == "number" then
				local sizes = nativeDraftStacks[link]
				marked = sizes and sizes[count]
			end
		end
	end
	if marked and not shade and button.CreateTexture then
		shade = button:CreateTexture(nil, "ARTWORK", nil, 7)
		local icon = button.icon or button.Icon
		shade:SetAllPoints(icon and icon.GetTexture and icon or button)
		dimmed[button] = shade
		button:HookScript("OnHide", function() shade:Hide() end)
		button:HookScript("OnShow", function(self) Paint(self) end)
	end
	if not shade then return end
	if marked then
		local icon = button.icon or button.Icon
		local texture = icon and icon.GetTexture and icon:GetTexture()
		if not (issecretvalue and issecretvalue(texture)) and texture and shade.SetDesaturated then
			shade:SetTexture(texture)
			shade:SetDesaturated(true)
			shade:SetVertexColor(0.7, 0.7, 0.7)
		else
			shade:SetColorTexture(0.28, 0.28, 0.28, 0.78)
		end
	end
	shade:SetShown(not not marked)
end

function Mail.RefreshOutgoingBags()
	nativeDraftStacks = {}
	if mailboxOpen and HasSendMailItem and GetSendMailItemLink and GetSendMailItem then
		for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
			if HasSendMailItem(slot) then
				local link = GetSendMailItemLink(slot)
				local _, _, _, count = GetSendMailItem(slot)
				if not (issecretvalue and (issecretvalue(link) or issecretvalue(count)))
					and type(link) == "string" and type(count) == "number" then
					local sizes = nativeDraftStacks[link] or {}
					nativeDraftStacks[link], sizes[count] = sizes, true
				end
			end
		end
	end
	for button in pairs(dimmed) do Paint(button) end
	local account = Flux.AccountInventory
	if mailboxOpen and (next(nativeDraftStacks) or account and account.HasOutgoingBagMarks and account.HasOutgoingBagMarks()) then
		VisitVisibleBagButtons(function(button) if not dimmed[button] then Paint(button) end end)
	end
end

local function MatchingModifier()
	return IsControlKeyDown and IsControlKeyDown() and IsShiftKeyDown and IsShiftKeyDown()
		and not (IsAltKeyDown and IsAltKeyDown())
end

local function WantsMatching()
	return mailboxOpen and MatchingModifier() and Mail.WantsMatchingOutgoingStacks
		and Mail.WantsMatchingOutgoingStacks() and not (CursorHasItem and CursorHasItem())
end

local function FromFullDraftClick(button, mouseButton)
	if mouseButton ~= "RightButton" or not mailboxOpen or not Mail.QueueFullDraftClick
		or CursorHasItem and CursorHasItem() or MatchingModifier() or IsModifiedClick and IsModifiedClick() then return end
	local bag, slot = ButtonSlot(button)
	if bag then
		local queued, reason = Mail.QueueFullDraftClick(bag, slot)
		if queued then Paint(button); return true end
		return false, reason
	end
	return false, "slot"
end

local function FromContainerUse(bag, slot)
	if not mailboxOpen or not Mail.QueueFullDraftClick or not GetMouseButtonClicked
		or GetMouseButtonClicked() ~= "RightButton" or MatchingModifier() or IsModifiedClick and IsModifiedClick() then return end
	if issecretvalue and (issecretvalue(bag) or issecretvalue(slot)) then return end
	if Mail.QueueFullDraftClick(bag, slot) and GetMouseFoci then
		for _, button in ipairs(GetMouseFoci() or {}) do
			local actualBag, actualSlot = ButtonSlot(button)
			if actualBag == bag and actualSlot == slot then Paint(button); break end
		end
	end
end

local function FromBagClick(button, mouseButton)
	if mouseButton == "RightButton" and WantsMatching() then
		local bag, slot = ButtonSlot(button)
		local containers = Flux.Inventory and Flux.Inventory.Containers
		if not (bag and containers and containers.IsCarriedBag(bag)) then return end
		local handled, reason = Mail.AddMatchingOutgoingStacks(bag, slot)
		if reason and Mail.ReportOverflowRejection then Mail.ReportOverflowRejection(reason) end
		return handled
	end
	return FromFullDraftClick(button, mouseButton)
end

local overflowHooked, containerHooked
local function HookOverflow()
	if not overflowHooked and hooksecurefunc and type(ContainerFrameItemButton_OnClick) == "function" then
		hooksecurefunc("ContainerFrameItemButton_OnClick", FromFullDraftClick)
		overflowHooked = true
	end
	if not containerHooked and hooksecurefunc then
		if C_Container and type(C_Container.UseContainerItem) == "function" then
			hooksecurefunc(C_Container, "UseContainerItem", FromContainerUse)
			containerHooked = true
		elseif type(UseContainerItem) == "function" then
			hooksecurefunc("UseContainerItem", FromContainerUse)
			containerHooked = true
		end
	end
end

if hooksecurefunc then
	if type(HandleModifiedItemClick) == "function" then
		hooksecurefunc("HandleModifiedItemClick", FromItemLocation)
	end
	if type(ContainerFrameItemButton_OnModifiedClick) == "function" then
		hooksecurefunc("ContainerFrameItemButton_OnModifiedClick", FromClassicButton)
	end
end
HookOverflow()

local frame = CreateFrame("Frame")
local catcher, hovered, elapsed = nil, nil, 0
local intercepts = setmetatable({}, { __mode = "k" })
local visibleItems = setmetatable({}, { __mode = "k" })
local function TrackBagButton(button)
	if not (button.IsProtected and not button:IsProtected() and button.GetScript and button.SetScript)
		or InCombatLockdown and InCombatLockdown() then return end
	local original = button:GetScript("OnClick")
	if type(original) ~= "function" then return end
	local entry = intercepts[button]
	if entry and original == entry.click then return true end
	local function Click(self, key, ...)
		if FromBagClick(self, key) then return end
		return original(self, key, ...)
	end
	intercepts[button] = { original = original, click = Click }
	button:SetScript("OnClick", Click)
	return true
end

local function ArmOverflow(button)
	if button == hovered then
		if button then TrackBagButton(button) end
		return
	end
	hovered = button
	if not button then
		if catcher then catcher:Hide() end
		return
	end
	TrackBagButton(button)
	if not catcher then
		catcher = CreateFrame("Button", nil, UIParent)
		catcher:Hide()
		if not catcher.SetPassThroughButtons then return end
		catcher:EnableMouse(true)
		if catcher.SetPropagateMouseMotion then catcher:SetPropagateMouseMotion(true) end
		if catcher.SetPropagateMouseClicks then catcher:SetPropagateMouseClicks(false) end
		catcher:RegisterForClicks("RightButtonUp")
		catcher:SetPassThroughButtons("LeftButton", "MiddleButton", "Button4", "Button5")
		catcher:SetScript("OnMouseUp", function(_, key)
			if key ~= "RightButton" then return end
			local target = hovered
			if not target then return end
			local queued, reason = FromBagClick(target, key)
			if not queued and reason and Mail.ReportOverflowRejection then Mail.ReportOverflowRejection(reason) end
		end)
	end
	if catcher.SetPassThroughButtons then
		-- Share the bag button's scale, clipping and raised window hierarchy.
		catcher:SetParent(button)
		catcher:SetFrameStrata("TOOLTIP")
		catcher:SetFrameLevel(button:GetFrameLevel() + 50)
		catcher:ClearAllPoints()
		catcher:SetAllPoints(button)
		catcher:Show()
	end
end

local function WantsOverflow()
	return WantsMatching() or mailboxOpen and Mail.WantsOutgoingOverflow and Mail.WantsOutgoingOverflow()
		and not (CursorHasItem and CursorHasItem()) and not MatchingModifier()
		and not (IsModifiedClick and IsModifiedClick())
end

VisitVisibleBagButtons = function(visitButton)
	local bags = Flux.Inventory and Flux.Inventory.Containers
	if not bags then return end
	local function Visit(button)
		if button and (not button.IsVisible or button:IsVisible()) then
			local bag = ButtonSlot(button)
			if bag and bags.IsCarriedBag(bag) then visitButton(button) end
		end
	end
	local function VisitContainer(bags)
		if not (bags and bags:IsShown()) then return end
		if bags.EnumerateValidItems then
			for _, button in bags:EnumerateValidItems() do Visit(button) end
		else
			for _, button in ipairs(bags.Items or {}) do Visit(button) end
			local name = bags.GetName and bags:GetName()
			local index = 1
			while name and _G[name .. "Item" .. index] do
				Visit(_G[name .. "Item" .. index])
				index = index + 1
			end
		end
	end
	VisitContainer(ContainerFrameCombinedBags)
	VisitContainer(FluxCombinedBags)
	for index = 1, NUM_CONTAINER_FRAMES or 13 do VisitContainer(_G["ContainerFrame" .. index]) end
	local compat = _G.FluxBaganatorCompat
	if compat and compat.ForEachVisibleItemButton then
		compat.ForEachVisibleItemButton(Visit)
	else
		local skins = Baganator and Baganator.API and Baganator.API.Skins
		if skins and skins.GetAllFrames then
			for _, details in ipairs(skins.GetAllFrames() or {}) do
				if details.regionType == "ItemButton" and details.region and details.region.BGR
					and details.region.PreClickHook then Visit(details.region) end
			end
		end
	end
end

local function TrackVisibleBagButtons()
	if not WantsOverflow() then return end
	VisitVisibleBagButtons(function(button)
		visibleItems[button] = true
		TrackBagButton(button)
	end)
end

local fullDraft, bindingRefresh
local function RefreshVisibleBagButtons()
	if not mailboxOpen or bindingRefresh then return end
	bindingRefresh = true
	Flux.Timer.After(0, function()
		bindingRefresh = nil
		TrackVisibleBagButtons()
		Mail.RefreshOutgoingBags()
	end)
end

local initializeHooked, bagRegistry
local function WatchBagButtons()
	local mixin = ContainerFrameItemButtonMixin
	if not initializeHooked and mixin and type(mixin.Initialize) == "function" and hooksecurefunc then
		hooksecurefunc(mixin, "Initialize", function(button)
			if WantsOverflow() and ButtonSlot(button) then TrackBagButton(button) end
			if mailboxOpen then Paint(button) end
		end)
		initializeHooked = true
	end
	local registry = Baganator and Baganator.CallbackRegistry
	if not bagRegistry and registry and registry.RegisterCallback then
		registry:RegisterCallback("BagShow", RefreshVisibleBagButtons, frame)
		bagRegistry = registry
	end
end

local function CatchOverflow(_, delta)
	elapsed = elapsed + delta
	if elapsed < 0.05 then return end
	elapsed = 0
	local button
	local wants = WantsOverflow()
	if wants and not fullDraft then TrackVisibleBagButtons() end
	fullDraft = wants
	if wants then
		local candidates = GetMouseFoci and GetMouseFoci() or {GetMouseFocus and GetMouseFocus()}
		for _, candidate in ipairs(candidates) do
			-- A click-only child can itself be the current mouse focus.
			if candidate == catcher then candidate = hovered end
			while candidate and not candidate.GetBagID and not candidate.BGR and not visibleItems[candidate] do
				if candidate.IsForbidden and candidate:IsForbidden() then candidate = nil; break end
				candidate = candidate.GetParent and candidate:GetParent()
			end
			local bag = candidate and ButtonSlot(candidate)
			local containers = Flux.Inventory and Flux.Inventory.Containers
			if bag and (not containers or containers.IsCarriedBag(bag)) then button = candidate; break end
		end
	end
	ArmOverflow(button)
end

if EventRegistry and EventRegistry.RegisterCallback then
	EventRegistry:RegisterCallback("ContainerFrameItemButton.EnterButton", function(_, button)
		if WantsOverflow() and ButtonSlot(button) then ArmOverflow(button) end
	end, frame)
end

frame:RegisterEvent("MAIL_SHOW")
frame:RegisterEvent("MAIL_SEND_INFO_UPDATE")
frame:RegisterEvent("MAIL_CLOSED")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE")
frame:RegisterEvent("PLAYER_LEAVING_WORLD")
frame:RegisterEvent("BAG_UPDATE_DELAYED")
frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:SetScript("OnEvent", function(_, event, interactionType)
	local interaction = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.MailInfo
	if event == "MAIL_SHOW" or (interaction and event == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" and interactionType == interaction) then
		mailboxOpen = true
		frame:RegisterEvent("MODIFIER_STATE_CHANGED")
		HookOverflow()
		WatchBagButtons()
		if GetMouseFoci or GetMouseFocus then frame:SetScript("OnUpdate", CatchOverflow) end
	elseif event == "BAG_UPDATE_DELAYED" then
		Mail.RefreshOutgoingBags()
		RefreshVisibleBagButtons()
	elseif event == "MODIFIER_STATE_CHANGED" and mailboxOpen then
		CatchOverflow(frame, 0.05)
	elseif event == "MAIL_SEND_INFO_UPDATE" and mailboxOpen then
		CatchOverflow(frame, 0.05)
		RefreshVisibleBagButtons()
	elseif event == "PLAYER_REGEN_DISABLED" then
		hovered, fullDraft = nil, nil
		if catcher then catcher:Hide() end
	elseif event == "MAIL_CLOSED" or event == "PLAYER_LEAVING_WORLD" or
		(interaction and event == "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" and interactionType == interaction) then
		mailboxOpen = false
		frame:UnregisterEvent("MODIFIER_STATE_CHANGED")
		hovered, fullDraft = nil, nil
		if catcher then catcher:Hide() end
		if GetMouseFoci or GetMouseFocus then frame:SetScript("OnUpdate", nil) end
		if not (InCombatLockdown and InCombatLockdown()) then
			for button, entry in pairs(intercepts) do
				if not button:IsProtected() and button:GetScript("OnClick") == entry.click then button:SetScript("OnClick", entry.original) end
				intercepts[button] = nil
			end
		end
		Mail.RefreshOutgoingBags()
	end
end)
