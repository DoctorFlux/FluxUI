local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail
local Inbox = Mail.Inbox
local L = {
	title = "Mail attachments", storage = "Mail Storage", inbox = "Inbox", items = "Items", grouped = "Grouped",
	ordinary = "Player mail", shipment = "Tracked shipment", returned = "Returned mail", transfer = "Account transfer",
	won = "Auction purchase", sale = "Auction sale", auctionReturn = "Auction return", outbid = "Auction refund",
	all = "All mail", searchResult = "%d attachments", changed = "The inbox changed. Select the attachment again.",
	itemCategory = "Item category",
	cod = "Cash on delivery", expiry = "%.1f days remaining", open = "Click to open the original mail",
	quantity = "Quantity", expires = "Expiration", mailCount = "%d messages", oneMail = "1 message",
	unread = "Unread", gold = "Money attached", expiring = "Expires within 3 days",
	read = "Read", attachments = "Attachments", loaded = " · %d of %d messages loaded",
	groupCount = "%d item entries", inspect = "Click to see individual attachments",
	fluxInbox = "Flux Inbox", nativeInbox = "Native Inbox", loading = "Reading the inbox…",
	empty = "No matching mail", allEmpty = "Inbox is empty", nativeMail = "Native Mail",
	returnToFlux = "Back to Flux Mail",
	viewportQueue = "Increase the available screen space to send queued attachments.",
	logistics = "Logistics",
	logisticsEmpty = "No logistics mail is ready on this character.",
	logisticsChanged = "This logistics action has changed.",
	logisticsStack = "%d × %s",
	logisticsUnknownItem = "Item %d",
	logisticsPhase = {
		["prepare-mail"] = "Prepare", ["send-mail"] = "Send",
		["collect-mail"] = "Collect", ["check-mail"] = "Check", ["retrieve-mail"] = "Retrieve",
	},
	openMessage = "Open Mail", fromSender = "From %s", noAttachments = "No attachments",
	report = "Report", letter = "Letter", attachedMoney = "Attached money", attachmentCount = "Attachments (%d)",
	send = "Send Mail", altList = "Alt List", transfers = "Transfers", history = "History", assignments = "Assignments",
	emptyTransfers = "No active parcel batch for this character.",
	waitingTransfers = "Waiting transfers (%d)",
	emptyWaitingTransfers = "No waiting transfers.",
	waitingRecipientMore = "%s +%d",
	waitingRecipients = "Multiple recipients",
	waitingTransfer = "%s · %s · %s",
	waitingOneParcel = "1 parcel", waitingParcels = "%d parcels",
	waitingOneItem = "1 item", waitingItems = "%d items",
	inspectWaitingTransfer = "Inspect",
	cancelWaitingTransfer = "Cancel waiting transfer",
	transferLine = "Parcel %d of %d to %s · %d items", prepare = "Prepare parcel",
	unconfirmed = "The current parcel is awaiting confirmation.", reviewTransfer = "Review the parcel in the native draft.",
	unresolvedTransfer = "Delivery is unverified. Check the recipient’s inbox before continuing.",
	reviewUnverifiedSend = "Review send",
	skipUnverified = "Skip parcel",
	skipTransferConfirmation = "Parcel %d of %d to %s has no send confirmation. Check the recipient’s inbox before skipping it.\n\nSkipping records the parcel as unverified. Any remaining parcels can be prepared separately.",
	reviewObservedDelivery = "An exact match for parcel %d of %d was seen in %s’s inbox. Any remaining parcels can be prepared separately.",
	skipTransferBlocked = "Clear the existing draft and review the current transfer before skipping.",
	sendStorageParcel = "Send storage parcel", reviewStorageParcel = "Review the draft, then send it as Mail Storage.",
	cannotStage = "Review bag slots, recipient and draft before staging this parcel.",
	transferReserveChanged = "The Stockpile reserve increased. Return the attachments to your bags to review the remaining parcels.",
	transferDestinationChanged = "The storage destination changed. Return the attachments to your bags to review the remaining parcels.",
	reviewRemaining = "Review remaining",
	transferCODReview = "The first parcel carried C.O.D. Review the remaining parcels before sending them separately.",
	transferCompositionChanged = "The subject or message changed. Review the draft, then use Send to continue.",
	reviewRemainingFailed = "The remaining quantities cannot be prepared. Check bags, destinations and reserves.",
	reviewRemainingReady = "Review the updated parcels. Clear any old draft text before preparing the next parcel.",
	transferDraftChanged = "The staged draft changed. Check its recipient and attachments before sending.",
	transferSelectionChanged = "Bag stacks, routing or reserves changed. Review the remaining parcels.",
	cancelBatchDraft = "Return the draft attachments to your bags before cancelling the batch.",
	cancelBatchBusy = "Wait for the mailbox action to finish before cancelling the batch.",
	sentLine = "%s · %d items sent", emptyHistory = "No confirmed batch parcels recorded yet.",
	sentMail = "%s · Mail sent", sentPostage = " · %s postage",
	historyBatch = "%s · %d mails sent", historyBatchMultiple = "%d mails · Multiple recipients",
	historyReceipts = "%s · %d collections", historyReturns = "%s · %d return collections",
	historyReceived = "%s · %d items received", historyReturned = "%s · %d items returned",
	historyReceivedStatus = "Received", historyReturnedStatus = "Returned",
	historyUnverified = "Unverified",
	historyUnverifiedParcel = "%s · %d items · Unverified",
	historyUnverifiedMail = "%s · Unverified",
	historyDeliveryObserved = "Seen in recipient inbox",
	historyDeliveryObservedParcel = "%s · %d items · Seen in inbox",
	historyBasis = "%s cost basis · %d priced items",
	historyFrom = "From %s", historyTo = "To %s", historyParcel = "Mail %d",
	historyPostage = "%s postage", historyMoney = "%s sent", historyCOD = "%s C.O.D.",
	historyQuantity = "%d items",
	historyStorage = "Mail Storage", historyTransfer = "Account transfer", historyOrdinary = "Ordinary mail",
	historyItem = "%s × %d", historyBack = "Back",
	historyStockpile = "Stockpile policy · %s", historyOpenStockpile = "Open stockpile policy · %s",
	historyLogistics = "Logistics mail", historyOrder = "Logistics order #%d", historyOpenOrder = "Open logistics order #%d",
	historyOrderUnavailable = "The order is no longer available.", historyOrdered = "%d requested", historyDelivered = "%d received",
	historySearch = "Character, item or date", historyFilters = "Filters", historyActiveFilters = "Filters (%d)",
	historyAllStatuses = "All statuses", historySent = "Sent", historyAllDelivery = "All delivery types",
	historyAllDates = "Any date", historyLastWeek = "Last 7 days", historyLastMonth = "Last 30 days",
	historyNoMatches = "No matching mail records.",
	inventory = "Inventory", openAll = "Open All",
	cancelBatch = "Cancel batch",
	chooseBatchRecipient = "Enter the recipient in the To field before preparing queued stacks.",
	queueChanged = "No eligible stacks for this recipient. Check the bags and your protection rules.",
	routeQueue = "Route queued stacks",
	routeOptions = "Route options",
	routeBanker = "General banker",
	routeStockpile = "Stockpile",
	routeExcess = "Send excess",
	routeExcessUnavailable = "No queued stacks exceed your current restock targets and transfer protections.",
	routeExcludedOnly = "No stacks can be routed. See chat for details.",
	transferRetentionChanged = "Your retained stock changed. Return the attachments to your bags and review the excess again.",
	routeQueueChanged = "Some stacks have no eligible storage destination. Review the queue and assignments.",
	queueRemove = "Click to remove this stack from the queue",
	bulkAttach = "Ctrl+Shift+right-click a bag item to add all matching stacks.",
	queueDrop = "Drop a bag stack here to add it to the next mail.",
	queueDropChanged = "The bag stack changed. Pick up the stack again.",
	queueRejected = {
		managedDraft = "Finish the tracked shipment before adding more stacks.",
		owner = "Flux Mail could not identify this character.",
		slot = "Flux Mail could not read the carried item slot.",
		locked = "That stack is busy. Right-click it again when it unlocks.",
		bound = "That stack is bound to this character.",
		protected = "That stack is protected or its binding could not be verified.",
		reserve = "That stack would use reserved stock.",
		identity = "Flux Mail could not verify the stack link and quantity.",
		matching = "No matching stacks are available to mail.",
		attach = "A native attachment did not complete. Check the draft before trying again.",
	},
	parcelSlot = "Mail %d · slot %d",
	estimatePostage = "Batch postage est. %s", unavailablePostage = "Queued postage available when staged.",
	selectEnvelope = "Select a message", openEnvelope = "Open message", collectEnvelope = "Collect selected",
	collectMarked = "Collect marked", markResults = "Mark results", markMail = "Right-click to mark for collection",
	collectCategory = "Collect category", collectItem = "Collect this item",
	collectProgress = "%d / %d collected", pause = "Pause", resume = "Resume",
	reviewCollection = "Review collection", collectionUnconfirmed = "The last collection is unconfirmed.",
	collectionChecked = "Collection reviewed. Mark any items you still want to collect.",
	collectionDetails = "%s\nFrom %s\n%s\n%d / %d confirmed before this action.\n\n%s\n\nCheck your inbox, bags or gold before acknowledging.",
	collectionEvidence = {
		present = "One message in your inbox still matches the contents recorded before collection.",
		ambiguous = "More than one message matches the recorded contents.",
		missing = "The current inbox has no exact match. Check what reached your bags or gold.",
		["attachment-removed"] = "The matching message no longer contains the selected attachment. Check your bags.",
		["attachment-collected-envelope-removed"] = "The recorded message is gone, and your bags gained the recorded quantity of this attachment.",
		["money-removed"] = "The matching message no longer contains gold. Check your wallet.",
		["money-collected"] = "The matching message no longer contains gold, and your wallet increased by the recorded amount.",
		["money-collected-envelope-removed"] = "The recorded gold-only message is gone, and your wallet increased by the recorded amount.",
		waiting = "The inbox is still loading or a mailbox action is pending.",
		legacy = "This attempt was recorded before inbox comparison was available.",
	},
	collectionItem = "%s × %d (slot %d)", collectionMoney = "%d copper",
}
local COLUMNS, VISIBLE_ROWS, STEP = 7, 7, 39
local EXTRA_WIDTH, EXTRA_HEIGHT, SEND_DEPTH, FOOTER_HEIGHT = 292, 54, 32, 32
local COMPACT_MIN_SCALE = 0.80
local ATTACHMENT_BOTTOM, ATTACHMENT_ROWS, ATTACHMENT_STEP = 93, 2, 42
local COMPACT_SLOT_STEPS = { ATTACHMENT_STEP, 37, 32, 28 }
local panel, launcher, observed, selectedIdentity
local selectedEnvelope
local marked, receiving, receiveStatus = {}, nil, nil
local mailboxOpen, observing, nativeInbox, SyncView, WatchInbox, PlaceContents
local externalOwner, externalOwnerTicker
local viewportLimited, changingGeometry, pendingNativeScale
local layout, envelopeLayout, nativeWidth, queueRenderScheduled, readerRefreshScheduled
local offset, rows, filtered, tiles = 0, {}, {}, {}
local sortByQuantity, view = false, "inbox"
local categoryByItem, categoryItemIDs, categoryRefreshScheduled = {}, {}
local hasCollectibleResults

local function Collectible(row)
	local envelope = row.envelope
	return envelope.complete and envelope.cod == 0 and not envelope.gm and envelope.kind ~= "storage"
		and not (Mail.IsDisenchantShipment and Mail.IsDisenchantShipment(envelope.subject))
end

local function DirectCollectionLabel()
	if not receiving and not (panel.attachmentCategory and categoryRefreshScheduled)
		and observed and hasCollectibleResults and not next(marked) then
		if selectedIdentity then return L.collectItem end
		if panel.attachmentCategory then return L.collectCategory end
	end
end

local function LayoutTiles()
	local columns = view == "inbox" and 1 or COLUMNS
	for index, tile in ipairs(tiles) do
		local row = view == "inbox" and index <= VISIBLE_ROWS
		tile:ClearAllPoints()
		tile:SetSize(STEP - 4, STEP - 4)
		tile:SetPoint("TOPLEFT", 13 + (index - 1) % columns * STEP, -95 - math.floor((index - 1) / columns) * STEP)
		tile.icon:ClearAllPoints()
		if row then
			tile:SetSize(284, STEP - 4)
			tile.icon:SetSize(30, 30)
			tile.icon:SetPoint("LEFT", 2, 0)
		else
			tile.icon:SetAllPoints()
		end
		if tile.title then
			tile.title:SetShown(row)
			tile.detail:SetShown(row)
			tile.rowBackground:SetShown(row)
		end
	end
end

local function HasMailStorage()
	local storage = Flux.MailStorage
	return storage and storage.HasCurrentContents and storage.HasCurrentContents() or false
end

local function InboxSidebar(hasStorage)
	if hasStorage then return panel.pages.storage end
	local account = Flux.AccountInventory
	return account and account.ShowMailboxInventory and panel.pages.inventory
end

local function UpdateStorageTab(hasStorage)
	if panel.hasStorage == hasStorage then return end
	panel.hasStorage = hasStorage
	local left = 0
	for _, key in ipairs({ "storage", "inventory", "send" }) do
		local tab = panel.tabs[key]
		local shown = key ~= "storage" or hasStorage
		tab:SetShown(shown)
		if shown then
			tab:ClearAllPoints()
			tab:SetPoint("TOPLEFT", panel.nav, "TOPLEFT", left, 0)
			left = left + tab:GetWidth() + 6
		end
	end
	panel.nav:SetWidth(left - 6)
end

local function Render()
	local hasStorage = HasMailStorage()
	if view == "storage" and not hasStorage then view = "inventory" end
	UpdateStorageTab(hasStorage)
	panel.tabs.storage:SetEnabled(hasStorage and view ~= "storage")
	panel.tabs.inventory:SetEnabled(view ~= "inventory")
	local reading = envelopeLayout ~= nil and OpenMailFrame:IsShown()
	local page = not reading and (panel.pages[view] or (view == "inbox" and InboxSidebar(hasStorage)))
	local browse = not reading and not page
	local unconfirmed = browse and Mail.GetUnconfirmedInboxCollection and Mail.GetUnconfirmedInboxCollection()
	local direct = browse and DirectCollectionLabel()
	panel.receive.take:SetShown(browse and Mail.ProcessInboxSelection ~= nil)
	panel.receive.take:SetText(unconfirmed and L.reviewCollection or direct or L.collectMarked)
	panel.receive.take:SetEnabled(not receiving and (not not unconfirmed or not not direct or next(marked) ~= nil))
	panel.receive.mark:SetShown(browse and Mail.ProcessInboxSelection ~= nil)
	panel.receive.mark:SetEnabled(#filtered > 0 and not receiving)
	panel.receive.pause:SetShown(browse and receiving ~= nil)
	panel.receive.pause:SetText(receiving == "paused" and L.resume or L.pause)
	panel.receive.cancel:SetShown(browse and receiving ~= nil)
	panel.receive.status:SetShown(browse and (unconfirmed or receiveStatus ~= nil) and true or false)
	panel.receive.status:SetText(unconfirmed and L.collectionUnconfirmed or receiveStatus or "")
	panel.pages.send:ShowAttachmentStrip(SendMailFrame:IsShown())
	panel.inboxDetails:SetShown(false)
	local account = Flux.AccountInventory
	if page ~= panel.pages.inventory and account and account.HideMailboxInventory then account.HideMailboxInventory() end
	panel.openAll:SetShown(browse and view == "inbox" and Mail.IsOpenAllAvailable and Mail.IsOpenAllAvailable() or false)
	for _, control in ipairs(panel.browserControls) do control:SetShown(browse) end
	for _, candidate in pairs(panel.pages) do candidate:SetShown(candidate == page) end
	if not browse then
		for _, tile in ipairs(tiles) do tile.row = nil; tile:Hide() end
		if page and page.Refresh then page:Refresh() end
		return
	end
	local columns = view == "inbox" and 1 or COLUMNS
	local last = math.max(0, math.ceil(#filtered / columns) - VISIBLE_ROWS)
	offset = math.max(0, math.min(last, offset))
	for index, tile in ipairs(tiles) do
		local row = index <= VISIBLE_ROWS * columns and filtered[offset * columns + index]
		tile.row = row
		if row then
			tile.icon:SetTexture(row.texture or 134400)
			tile.count:SetText(row.quantity and row.quantity > 1 and row.quantity or "")
			local r, g, b = 0.4, 0.4, 0.4
			if row.quality and GetItemQualityColor then r, g, b = GetItemQualityColor(row.quality) end
			local selection = marked[row.envelope]
			local isMarked = selection and selection[row.slot]
			if row.members then
				for _, member in ipairs(row.members) do
					local slots = marked[member.envelope]
					if slots and slots[member.slot] then isMarked = true; break end
				end
			end
			if isMarked then r, g, b = 1, 0.80, 0.12 end
			tile.border:SetVertexColor(r, g, b)
			if view == "inbox" then
				tile.title:SetText(row.subject)
				tile.detail:SetText((row.sender or UNKNOWN or "") .. " · " .. row.kind)
				tile.title:SetAlpha(row.envelope.read and 0.70 or 1)
				tile.rowBackground:SetColorTexture(0.37, 0.19, 0.05, row == selectedEnvelope and 0.35 or 0.14)
			end
			tile:SetShown(true)
		else
			tile:Hide()
		end
	end
	local label = view == "inbox" and L.mailCount or view == "grouped" and L.groupCount or L.searchResult
	local status = view == "inbox" and #filtered == 1 and L.oneMail or label:format(#filtered)
	if observed and type(observed.total) == "number" and observed.total > observed.loaded then
		status = status .. L.loaded:format(observed.loaded, observed.total)
	end
	panel.status:SetText(status)
	panel.empty:SetText(not observed and L.loading or observed.loaded == 0 and L.allEmpty or L.empty)
	panel.empty:SetShown(#filtered == 0 and view ~= "inbox")
	panel.previous:SetEnabled(offset > 0)
	panel.next:SetEnabled(offset < last)
end

local function Matches(row, kind)
	local envelope = row.envelope
	if not kind then return true end
	if kind == "unread" then return envelope.read == false end
	if kind == "cod" then return envelope.cod > 0 end
	if kind == "gold" then return envelope.money > 0 end
	if kind == "expiring" then return envelope.days > 0 and envelope.days <= 3 end
	return envelope.kind == kind
end

local function ExactIdentity(row)
	if not row.link then return end
	local costs = Flux.AcquisitionCosts
	if costs and costs.GetIdentity then return costs.GetIdentity(row.link) end
	return row.link:match("|H(item:[^|]+)|h")
end

local function MatchesCategory(row, category)
	if not category then return true end
	local item = row.item
	local account = Flux.AccountInventory
	if not (item and account and account.ClassifyItem) then return false end
	local itemID = item.itemID
	if type(itemID) ~= "number" or itemID < 1 then itemID = nil end
	local key = item.link or itemID
	if not key then return false end
	if itemID then categoryItemIDs[itemID] = true end
	local assigned = categoryByItem[key]
	if assigned == nil then
		assigned = account.ClassifyItem(itemID, item.link) or false
		categoryByItem[key] = assigned
	end
	return assigned == category
end

local function Filter(reset)
	if reset then offset = 0 end
	local query = panel.search:GetText():lower()
	filtered, hasCollectibleResults = {}, false
	local groups = view == "grouped" and {} or nil
	for _, row in ipairs(rows) do
		if Matches(row, panel.attachmentKind) and row.search:find(query, 1, true)
			and MatchesCategory(row, panel.attachmentCategory) then
			local key = (groups or selectedIdentity) and ExactIdentity(row)
			if not hasCollectibleResults and (panel.attachmentCategory or selectedIdentity)
				and (not selectedIdentity or selectedIdentity == key) and Collectible(row) then
				hasCollectibleResults = true
			end
			if groups and key then
				local group = groups[key]
				if not group then
					group = { groupKey = key, name = row.name, texture = row.texture, quality = row.quality, members = {},
						link = row.link, quantity = 0, days = row.days, index = row.index, slot = row.slot, attachments = 0 }
					groups[key] = group
					filtered[#filtered + 1] = group
				end
				group.quantity = group.quantity + row.quantity
				group.attachments = group.attachments + 1
				group.members[#group.members + 1] = row
				group.days = math.min(group.days, row.days)
			elseif not selectedIdentity or selectedIdentity == key then
				filtered[#filtered + 1] = row
			end
		end
	end
	table.sort(filtered, function(a, b)
		if sortByQuantity and a.quantity ~= b.quantity then return a.quantity > b.quantity end
		if a.days ~= b.days then return a.days < b.days end
		if a.index ~= b.index then return a.index < b.index end
		return a.slot < b.slot
	end)
	Render()
end

local function AddRow(envelope, item, name, texture, quantity)
	local kind = L[envelope.kind]
	rows[#rows + 1] = { index = envelope.index, slot = item and item.slot or 0, envelope = envelope,
		item = item, name = name, texture = texture, quality = item and item.quality,
		quantity = quantity, link = item and item.link, money = envelope.money, cod = envelope.cod,
		sender = envelope.sender, subject = envelope.subject, days = envelope.days, kind = kind,
		search = table.concat({ name, envelope.sender or "", envelope.subject, kind }, " "):lower() }
end

local function Refresh(snapshot)
	if observed ~= snapshot then
		selectedEnvelope, marked = nil, {}
		categoryByItem, categoryItemIDs = {}, {}
	end
	observed, rows = snapshot, {}
	for _, envelope in ipairs(snapshot and snapshot.envelopes or {}) do
		if envelope.kind ~= "storage" then
			if view == "inbox" then
				AddRow(envelope, nil, envelope.subject, envelope.texture,
					type(envelope.items) == "number" and envelope.items or #envelope.attachments)
			else
				if envelope.money > 0 then AddRow(envelope, nil, MONEY or "Money", 133784, 1) end
				for _, item in ipairs(envelope.attachments) do AddRow(envelope, item, item.name, item.texture, item.quantity) end
			end
		end
	end
	Filter()
end

local function OpenEnvelope(row)
	if not row or InCombatLockdown and InCombatLockdown()
		or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending()
		or FluxUI_IsInboxBatchActive and FluxUI_IsInboxBatchActive() then return end
	if not Inbox.Verify(observed, row.envelope, row.item) then
		if UIErrorsFrame then UIErrorsFrame:AddMessage(L.changed, 1, 0.3, 0.3) end
		Inbox.Refresh()
		return
	end
	-- Opening the original envelope hands money, COD confirmation and all
	-- physical retrieval back to Blizzard's own mail controls.
	if not (InboxFrame and OpenMailFrame and MailFrameTab_OnClick and ShowUIPanel) then return end
	if not InboxFrame:IsShown() then MailFrameTab_OnClick(nil, 1) end
	InboxFrame.openMailID = row.index
	OpenMailFrame.updateButtonPositions = true
	if OpenMailFrame.Update then OpenMailFrame:Update()
	elseif OpenMail_Update then OpenMail_Update() else return end
	ShowUIPanel(OpenMailFrame)
	if InboxFrame.Update then InboxFrame:Update()
	elseif InboxFrame_Update then InboxFrame_Update() end
	SyncView()
end

local function CancelAttachmentRemoval()
	local send = panel and panel.pages and panel.pages.send
	if send and send.CancelAttachmentRemoval then send:CancelAttachmentRemoval() end
end

local function SuspendOutgoing()
	CancelAttachmentRemoval()
	local account = Flux.AccountInventory
	if account and account.SuspendStorageTransferContinuation then account.SuspendStorageTransferContinuation() end
	local storage = Flux.MailStorage
	if storage and storage.CancelNormalSend then storage.CancelNormalSend() end
end

local function SelectView(mode, identity)
	if mode == "storage" and not HasMailStorage() then mode = "inventory" end
	if envelopeLayout and OpenMailFrame:IsShown() and HideUIPanel then HideUIPanel(OpenMailFrame) end
	if mode ~= view then SuspendOutgoing() end
	if identity ~= selectedIdentity then marked = {} end
	view, selectedIdentity, offset = mode, identity, 0
	if MailFrameTab_OnClick and not (InCombatLockdown and InCombatLockdown()) then
		if mode == "send" and SendMailFrame and not SendMailFrame:IsShown() then
			MailFrameTab_OnClick(nil, 2)
		elseif mode == "inbox" and InboxFrame and not InboxFrame:IsShown() then
			MailFrameTab_OnClick(nil, 1)
		end
	end
	PlaceContents()
	for key, button in pairs(panel.tabs) do button:SetEnabled(key ~= mode or identity ~= nil) end
	if panel.pages[mode] or mode == "inbox" then
		if observing then Inbox.Observe(panel, nil); observing = nil end
	else
		WatchInbox()
	end
	LayoutTiles()
	Refresh(Inbox.GetSnapshot())
end

local transferIssues = {reserve = L.transferReserveChanged, destination = L.transferDestinationChanged,
	draft = L.transferDraftChanged, selection = L.transferSelectionChanged,
	cod = L.transferCODReview, composition = L.transferCompositionChanged, retention = L.transferRetentionChanged}

function Mail.GetStorageTransferIssueText(issue)
	return transferIssues[issue]
end

function Mail.ReviewUnverifiedStorageParcel()
	local account = Flux.AccountInventory
	if not (account and account.SkipUnverifiedStorageParcel and StaticPopupDialogs and StaticPopup_Show) then return end
	local plan, index, _, _, _, reference, reviewable, observed = account.GetStorageTransferPlan()
	if not plan or not reviewable then return end
	local key = "FLUXUI_SKIP_UNVERIFIED_TRANSFER"
	if not StaticPopupDialogs[key] then
		StaticPopupDialogs[key] = {text = "%s", button1 = L.skipUnverified, button2 = CANCEL or "Cancel",
			timeout = 0, whileDead = true, hideOnEscape = true,
			OnAccept = function(_, data)
				if not Flux.AccountInventory.SkipUnverifiedStorageParcel(data.plan, data.index) then
					Flux.Print(L.skipTransferBlocked)
				end
			end}
	end
	local message = (observed and L.reviewObservedDelivery or L.skipTransferConfirmation)
		:format(index, #plan.parcels, plan.parcels[index].recipient)
	if reference then message = message .. "\n" .. reference end
	StaticPopup_Show(key, message, nil, {plan = plan, index = index})
	return true
end

function Mail.OpenCharacterAssignments(recipient)
	local account = Flux.AccountInventory
	if not panel or not panel:IsShown() or not (account and account.ShowMailboxAssignments)
		or InCombatLockdown and InCombatLockdown() then return false end
	local page = panel.pages.assignments
	page.request, page.recipient = true, recipient
	page.returnView = (view == "send" or view == "inventory") and view or "storage"
	panel.pages.send.refreshRecipients = true
	SelectView("assignments")
	return true
end

local function OpenRow(row)
	if row and view == "inbox" then
		selectedEnvelope = row
		Render()
		return
	end
	if row and row.groupKey then
		SelectView("items", row.groupKey)
		return
	end
	OpenEnvelope(row)
end

local function Button(parent, label, width, click)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetSize(width, 22)
	button:SetText(label)
	button:SetScript("OnClick", click)
	return button
end

local function FitButton(button, minimum)
	local label = button.GetFontString and button:GetFontString()
	local width = label and label:GetStringWidth() or 0
	button:SetWidth(math.max(minimum, math.ceil(width) + 22))
	return button:GetWidth()
end

local function ForEachCollectible(results, visit)
	for _, row in ipairs(results) do
		if row.members then
			for _, member in ipairs(row.members) do
				if Collectible(member) then visit(member) end
			end
		elseif Collectible(row) then
			visit(row)
		end
	end
end

local function CollectTargets()
	if receiving then return end
	local attempt = Mail.GetUnconfirmedInboxCollection and Mail.GetUnconfirmedInboxCollection()
	if attempt then
		if not (StaticPopupDialogs and StaticPopup_Show) then return end
		local key = "FLUX_MAIL_REVIEW_COLLECTION"
		if not StaticPopupDialogs[key] then
			StaticPopupDialogs[key] = { text = "%s", button1 = ACCEPT or "Accept", button2 = CANCEL or "Cancel",
				timeout = 0, hideOnEscape = true,
				OnAccept = function(_, reviewed)
					if Mail.AcknowledgeInboxCollection(reviewed) then
						marked, receiveStatus = {}, L.collectionChecked
						if panel and panel:IsShown() then Render() end
					end
				end }
		end
		local contents = attempt.money and L.collectionMoney:format(attempt.money)
			or L.collectionItem:format(attempt.item, attempt.quantity, attempt.slot)
		local evidence = Mail.ReviewInboxCollection and Mail.ReviewInboxCollection(attempt)
		StaticPopup_Show(key, L.collectionDetails:format(attempt.subject, attempt.sender or UNKNOWN or "Unknown",
			contents, attempt.completed, attempt.total, L.collectionEvidence[evidence] or L.collectionEvidence.legacy), nil, attempt)
		return
	end
	if categoryRefreshScheduled and panel.attachmentCategory
		or not Mail.ProcessInboxSelection or not observed then return end
	local targets = marked
	if DirectCollectionLabel() then
		targets = {}
		ForEachCollectible(filtered, function(row)
			local slots = targets[row.envelope]
			if not slots then slots = {}; targets[row.envelope] = slots end
			slots[row.slot] = true
		end)
	end
	if not next(targets) then return end
	local function Progress(state, completed, total, message)
		receiving = state ~= "done" and state or nil
		receiveStatus = message or L.collectProgress:format(completed, total)
		if panel and panel:IsShown() then Render() end
	end
	if Mail.ProcessInboxSelection(observed, targets, Progress) then
		marked = {}
		Render()
	else
		receiveStatus = L.changed
		Render()
	end
end

local function MarkRows(results)
	if receiving or categoryRefreshScheduled and panel.attachmentCategory then return end
	local eligible = {}
	local allMarked = true
	ForEachCollectible(results, function(member)
		local envelope = member.envelope
		eligible[#eligible + 1] = member
		local slots = marked[envelope]
		if not slots or not slots[member.slot] then allMarked = false end
	end)
	for _, member in ipairs(eligible) do
		local slots = marked[member.envelope] or {}
		slots[member.slot] = not allMarked and true or nil
		marked[member.envelope] = next(slots) and slots or nil
	end
	Render()
end

local function BuildInboxDetails(parent)
	local details = CreateFrame("Frame", nil, parent)
	details:SetPoint("TOPLEFT", 314, -52)
	details:SetPoint("BOTTOMRIGHT", -14, 45)
	local title = details:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	title:SetPoint("TOPLEFT", 8, -8)
	title:SetPoint("TOPRIGHT", -7, -8)
	title:SetJustifyH("LEFT")
	title:SetTextColor(0.19, 0.10, 0.04)
	local summary = details:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	summary:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
	summary:SetPoint("RIGHT", -7, 0)
	summary:SetJustifyH("LEFT")
	summary:SetTextColor(0.27, 0.14, 0.07)
	local open = Button(details, L.openEnvelope, 114, function() OpenEnvelope(selectedEnvelope) end)
	open:SetPoint("BOTTOMLEFT", 7, 5)
	local collect = Button(details, L.collectEnvelope, 129, function()
		local row = selectedEnvelope
		if not row or not Mail.ProcessSelected or InCombatLockdown and InCombatLockdown()
			or FluxUI_IsInboxBatchActive and FluxUI_IsInboxBatchActive()
			or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending() then return end
		local envelope = row.envelope
		if envelope.cod ~= 0 or envelope.gm or not Inbox.Verify(observed, envelope) then return end
		local header = { sender = envelope.sender or "", subject = envelope.subject, cod = 0 }
		Mail.ProcessSelected("take", { { index = envelope.index, header = header } })
	end)
	collect:SetPoint("LEFT", open, "RIGHT", 6, 0)
	local slots = {}
	for index = 1, ATTACHMENTS_MAX_RECEIVE or 16 do
		local tile = CreateFrame("Button", nil, details)
		tile:SetSize(42, 42)
		tile:SetPoint("TOPLEFT", 7 + (index - 1) % 6 * 48, -77 - math.floor((index - 1) / 6) * 47)
		tile.icon = tile:CreateTexture(nil, "ARTWORK")
		tile.icon:SetAllPoints()
		tile.border = tile:CreateTexture(nil, "OVERLAY")
		tile.border:SetTexture("Interface\\Common\\WhiteIconFrame")
		tile.border:SetAllPoints()
		tile.count = tile:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
		tile.count:SetPoint("BOTTOMRIGHT", -1, 1)
		tile:SetScript("OnEnter", function(self)
			if not GameTooltip or not self.item or not self.item.link then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetHyperlink(self.item.link)
			GameTooltip:Show()
		end)
		tile:SetScript("OnLeave", function(self) if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
		slots[index] = tile
	end
	function details:Refresh()
		local row = selectedEnvelope
		local envelope = row and row.envelope
		title:SetText(row and row.subject or #filtered > 0 and L.selectEnvelope or not observed and L.loading
			or observed.loaded == 0 and L.allEmpty or L.empty)
		local text = row and ((row.sender or "") .. " · " .. L.expiry:format(row.days)) or ""
		if envelope and GetCoinTextureString then
			if envelope.money > 0 then text = text .. "\n" .. GetCoinTextureString(envelope.money) end
			if envelope.cod > 0 then text = text .. "\n" .. L.cod .. "  " .. GetCoinTextureString(envelope.cod) end
		end
		summary:SetText(text)
		open:SetShown(row ~= nil)
		collect:SetShown(envelope and not envelope.gm and envelope.cod == 0 and (envelope.money > 0 or #envelope.attachments > 0)
			and Mail.ProcessSelected ~= nil or false)
		for index, tile in ipairs(slots) do
			local item = envelope and envelope.attachments[index]
			tile.item = item
			if item then
				tile.icon:SetTexture(item.texture or 134400)
				tile.count:SetText(item.quantity > 1 and item.quantity or "")
				local r, g, b = 0.6, 0.5, 0.35
				if item.quality and GetItemQualityColor then r, g, b = GetItemQualityColor(item.quality) end
				tile.border:SetVertexColor(r, g, b)
			end
			tile:SetShown(item ~= nil)
		end
	end
	return details
end

local function SetNative(value)
	nativeInbox = value
	if Mail.SetSetting then Mail.SetSetting("InboxView", "UseNative", value) end
	SyncView()
end

function Mail.OpenMailboxTransfers(review)
	if not mailboxOpen or viewportLimited or not launcher or not MailFrame:IsShown()
		or Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner()
		or (InCombatLockdown and InCombatLockdown()) then return false end
	if review == true and nativeInbox then
		-- Open recovery for this visit. MAIL_SHOW reloads the saved mode next time.
		nativeInbox = false
		SyncView()
		if not panel or not panel:IsShown() then nativeInbox = true end
	end
	if not panel or not panel:IsShown() then return false end
	SelectView("transfers")
	return true
end

local function ReturnToFluxMail()
	if viewportLimited or Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner() then return end
	SetNative(false)
	if panel and panel:IsShown() and not envelopeLayout then
		SelectView(SendMailFrame and SendMailFrame:IsShown() and "send" or "inbox")
	end
end

SLASH_FLUXMAILVIEW1 = "/fluxmail"
SlashCmdList.FLUXMAILVIEW = function(command)
	ReturnToFluxMail()
	if command == "attachments" and panel and panel:IsShown() and InboxFrame:IsShown() then SelectView("items") end
end

WatchInbox = function()
	if observing or view == "inbox" or panel.pages[view] then return end
	observing = true
	Inbox.Observe(panel, Refresh)
end

local function DraftSlots()
	local count, limit = 0, ATTACHMENTS_MAX_SEND or 12
	for slot = 1, limit do
		local occupied = HasSendMailItem and HasSendMailItem(slot)
		if not HasSendMailItem and GetSendMailItem then occupied = GetSendMailItem(slot) end
		if not (issecretvalue and issecretvalue(occupied)) and occupied then count = count + 1 end
	end
	return count, limit
end

function Mail.IsExpandedSendActive()
	if viewportLimited or not (mailboxOpen and panel and panel:IsShown() and SendMailFrame and SendMailFrame:IsShown())
		or Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner()
		or InCombatLockdown and InCombatLockdown() then return false end
	return true
end

function Mail.WantsOutgoingOverflow()
	if not Mail.IsExpandedSendActive() then return false end
	local count, limit = DraftSlots()
	local account = Flux.AccountInventory
	return count >= limit and account and account.QueueOverflowBagStack and not account.GetStorageTransferPlan()
end

function Mail.QueueFullDraftClick(bag, slot)
	if not Mail.WantsOutgoingOverflow() then return false end
	local account = Flux.AccountInventory
	local queued, reason = account.QueueOverflowBagStack(bag, slot)
	if not queued then return false, reason end
	panel.pages.send:ShowOverflowQueue()
	if Mail.RefreshOutgoingBags then Mail.RefreshOutgoingBags() end
	return true
end

function Mail.WantsMatchingOutgoingStacks()
	if not (Mail.IsExpandedSendActive() and HasSendMailItem and Mail.AttachBagItem)
		or Mail.IsEnabled and not Mail.IsEnabled("QuickAttach") then return false end
	local account, storage = Flux.AccountInventory, Flux.MailStorage
	return account and account.AddMatchingOutgoingStacks and not account.GetStorageTransferPlan()
		and not (storage and storage.IsBusy and storage.IsBusy())
end

function Mail.AddMatchingOutgoingStacks(bag, slot)
	if not Mail.WantsMatchingOutgoingStacks() then return false end
	local added, reason = Flux.AccountInventory.AddMatchingOutgoingStacks(bag, slot)
	if added > 0 then
		local send = panel.pages.send
		if #Flux.AccountInventory.GetOutgoingStacks() > 0 then send:ShowOverflowQueue()
		else send:RefreshQueue() end
		if Mail.RefreshOutgoingBags then Mail.RefreshOutgoingBags() end
	end
	return true, reason
end

function Mail.ReportOverflowRejection(reason)
	if not Mail.IsExpandedSendActive() then return end
	local message = L.queueRejected[reason]
	if message and UIErrorsFrame then UIErrorsFrame:AddMessage(message, 1, 0.3, 0.3) end
end

local function QueueCursorStack()
	if not (Mail.WantsOutgoingOverflow() and CursorHasItem and CursorHasItem() and ClearCursor
		and C_Cursor and C_Cursor.GetCursorItem) then return end
	local location = C_Cursor.GetCursorItem()
	if not (location and location.IsBagAndSlot and location:IsBagAndSlot() and location.GetBagAndSlot) then return end
	local bag, slot = location:GetBagAndSlot()
	if issecretvalue and (issecretvalue(bag) or issecretvalue(slot)) then return end
	if type(bag) ~= "number" or type(slot) ~= "number" or slot < 1 then return end
	local container = Flux.Container
	local bags = Flux.Inventory and Flux.Inventory.Containers
	if not (container and container.GetItemInfo and bags and bags.IsCarriedBag(bag)) then return end
	local info = container.GetItemInfo(bag, slot)
	if not info then return end
	local link, quantity = info.hyperlink or info.link, info.stackCount or info.count
	if issecretvalue and (issecretvalue(link) or issecretvalue(quantity)) then return end
	if type(link) ~= "string" or type(quantity) ~= "number" or quantity < 1 then return end
	ClearCursor()
	Flux.Timer.After(0, function()
		if not Mail.WantsOutgoingOverflow() then return end
		local live = container.GetItemInfo(bag, slot)
		local liveLink, liveQuantity
		if live then liveLink, liveQuantity = live.hyperlink or live.link, live.stackCount or live.count end
		if not (issecretvalue and (issecretvalue(liveLink) or issecretvalue(liveQuantity)))
			and liveLink == link and liveQuantity == quantity then
			local queued, reason = Mail.QueueFullDraftClick(bag, slot)
			if queued then return end
			if reason then Mail.ReportOverflowRejection(reason); return end
		end
		if UIErrorsFrame then UIErrorsFrame:AddMessage(L.queueDropChanged, 1, 0.3, 0.3) end
	end)
end

local function BuildQueuedSendButton()
	local native = SendMailMailButton
	local recipient = SendMailNameEditBox
	if not (native and recipient and native.GetAlpha and native.SetAlpha)
		or native.IsForbidden and native:IsForbidden() then return end
	local button = CreateFrame("Button", "FluxUIQueuedMailSendButton", SendMailFrame, "UIPanelButtonTemplate")
	button:SetAllPoints(native)
	button:SetFrameLevel(native:GetFrameLevel() + 1)
	local label = native:GetText()
	button:SetText(label and label ~= "" and label or SEND_MAIL or "Send")
	button:Hide()

	local alpha
	-- The native composer only sees the physical parcel while the sidebar is hidden.
	local function ViewportQueue()
		if not viewportLimited or not SendMailFrame:IsShown() or not native:IsShown() then return false end
		local account = Flux.AccountInventory
		return account and account.GetOutgoingStacks and #account.GetOutgoingStacks() > 0
	end

	local function UpdateRecipient()
		local address = recipient:GetText()
		button:SetEnabled(ViewportQueue() or not (issecretvalue and issecretvalue(address))
			and type(address) == "string" and address:find("%S") ~= nil
			and (DraftSlots() == 0 or native:IsEnabled()))
	end
	recipient:HookScript("OnTextChanged", function()
		if button:IsShown() then UpdateRecipient() end
	end)

	local function QueuedDraftCount()
		local account = Flux.AccountInventory
		if not (Mail.IsExpandedSendActive() and native:IsShown() and account
			and #account.GetOutgoingStacks() > 0 and not account.GetStorageTransferPlan()) then return end
		local count = DraftSlots()
		if count == 0 and account.SendVirtualQueueToRecipient
			or count > 0 and account.CanFundQueuedDraft and native.Click and native.IsEnabled then return count end
	end

	button:SetScript("OnClick", function()
		if ViewportQueue() then
			if UIErrorsFrame then UIErrorsFrame:AddMessage(L.viewportQueue, 1, 0.3, 0.3) end
			return
		end
		local count = QueuedDraftCount()
		if not count then return end
		local account = Flux.AccountInventory
		local ok, reason
		if count == 0 then
			ok, reason = account.SendVirtualQueueToRecipient()
		elseif native:IsEnabled() then
			ok, reason = account.CanFundQueuedDraft(count)
			if ok then native:Click() end
		end
		if not ok and reason and UIErrorsFrame then UIErrorsFrame:AddMessage(reason, 1, 0.3, 0.3) end
	end)

	return function(visible)
		local limited = ViewportQueue()
		local show = limited or visible and QueuedDraftCount() ~= nil or false
		if show ~= button:IsShown() then
			if show then
				alpha = native:GetAlpha()
				native:SetAlpha(0)
			else
				if native:GetAlpha() == 0 then native:SetAlpha(alpha or 1) end
				alpha = nil
			end
			button:SetShown(show)
		end
		if show then UpdateRecipient() end
	end
end

local function BuildOutgoing(send)
	local updateQueuedSend = BuildQueuedSendButton()
	local columns, rows, step = 7, ATTACHMENT_ROWS, ATTACHMENT_STEP
	local offset, tiles, followTail = 0, {}
	local paintedColumns, paintedStep
	local renderedPlan, planSlots
	local displayedPostage
	local postage = send:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	postage:SetPoint("TOPLEFT", 17, -29)
	postage:SetPoint("RIGHT", -15, 0)
	postage:SetJustifyH("LEFT")
	local function UpdatePostageColor(amount)
		local storage = Flux.MailStorage
		local transfer = storage and storage.Transfer
		if not (SetMoneyFrameColor and GetMoney and transfer and transfer.ReadDraftMoney) then return end
		local carriedMoney = GetMoney()
		local attachedMoney = transfer.ReadDraftMoney()
		if not (issecretvalue and (issecretvalue(carriedMoney) or issecretvalue(attachedMoney)))
			and type(carriedMoney) == "number" and type(attachedMoney) == "number" then
			SetMoneyFrameColor("SendMailCostMoneyFrame", amount + attachedMoney > carriedMoney and "red" or "white")
		end
	end
	local function UpdatePostage(estimate)
		if not (SendMailCostMoneyFrame and MoneyFrame_Update and GetSendMailPrice) then return end
		if not estimate and not displayedPostage then return end
		local amount = estimate or GetSendMailPrice()
		if issecretvalue and issecretvalue(amount) or type(amount) ~= "number" then return end
		displayedPostage = estimate
		MoneyFrame_Update("SendMailCostMoneyFrame", amount)
		UpdatePostageColor(amount)
		return true
	end
	local grid = CreateFrame("Frame", nil, send:GetParent())
	grid:SetPoint("BOTTOMLEFT", SendMailFrame, "BOTTOMLEFT", 12, ATTACHMENT_BOTTOM)
	grid:SetSize(columns * step, rows * step)
	grid:EnableMouseWheel(true)
	grid:Hide()
	local refresh
	local function Scroll(delta)
		offset = offset - delta
		refresh()
	end
	grid:SetScript("OnMouseWheel", function(_, delta) Scroll(delta) end)
	local previous = Button(grid, "^", 24, function() Scroll(1) end)
	local nextPage = Button(grid, "v", 24, function() Scroll(-1) end)
	previous:SetPoint("TOPLEFT", grid, "TOPRIGHT", 2, -2)
	nextPage:SetPoint("BOTTOMLEFT", grid, "BOTTOMRIGHT", 2, 2)
	local pendingRemoval
	function send:CancelAttachmentRemoval()
		pendingRemoval = nil
	end
	function send:ConfirmAttachmentRemoval()
		local removal = pendingRemoval
		if not removal then return end
		local account = Flux.AccountInventory
		if account.GetStorageTransferPlan() then
			pendingRemoval = nil
			return
		end
		if HasSendMailItem(removal.slot) or SendMailFrameLockSendMail and SendMailFrameLockSendMail:IsShown()
			or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending() then return end
		pendingRemoval = nil
		if DraftSlots() == removal.count - 1 then account.PromoteOutgoingStack() end
	end
	local function ClickAttachment(tile, mouseButton)
		if tile.dropSlot then
			if mouseButton == "LeftButton" or mouseButton == nil then QueueCursorStack() end
			return
		end
		local physical = tile.nativeSlot and _G["SendMailAttachment" .. tile.nativeSlot]
		if physical then
			if physical.IsEnabled and not physical:IsEnabled()
				or SendMailFrameLockSendMail and SendMailFrameLockSendMail:IsShown() then return end
			local account = Flux.AccountInventory
			pendingRemoval = nil
			if mouseButton == "RightButton" and HasSendMailItem and HasSendMailItem(tile.nativeSlot)
				and account and account.PromoteOutgoingStack and not account.GetStorageTransferPlan()
				and #account.GetOutgoingStacks() > 0 then
				pendingRemoval = { slot = tile.nativeSlot, count = DraftSlots() }
			end
			if SendMailAttachmentButton_OnClick then SendMailAttachmentButton_OnClick(physical, mouseButton)
			elseif physical.Click then physical:Click(mouseButton) end
			send:ConfirmAttachmentRemoval()
		elseif mouseButton == "RightButton" and tile.stack then
			local account = Flux.AccountInventory
			if account.GetStorageTransferPlan() then return end
			account.ToggleOutgoingStack(tile.stack)
		end
		if Mail.RefreshOutgoingBags then Mail.RefreshOutgoingBags() end
		refresh()
	end
	for index = 1, 32 do
		local tile = CreateFrame("Button", nil, grid)
		tile:SetSize(37, 37)
		tile:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		tile:RegisterForDrag("LeftButton")
		local background = tile:CreateTexture(nil, "BACKGROUND")
		background:SetTexture("Interface\\Buttons\\UI-Slot-Background")
		background:SetTexCoord(0, 0.640625, 0, 0.640625)
		background:SetAllPoints()
		tile:EnableMouseWheel(true)
		tile:SetScript("OnMouseWheel", function(_, delta) Scroll(delta) end)
		tile.icon = tile:CreateTexture(nil, "ARTWORK")
		tile.icon:SetAllPoints()
		tile.border = tile:CreateTexture(nil, "OVERLAY")
		tile.border:SetTexture("Interface\\Common\\WhiteIconFrame")
		tile.border:SetAllPoints()
		tile.count = tile:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
		tile.count:SetPoint("BOTTOMRIGHT", -1, 1)
		tile:SetScript("OnClick", ClickAttachment)
		tile:SetScript("OnDragStart", function(self) if not self.dropSlot then ClickAttachment(self) end end)
		tile:SetScript("OnReceiveDrag", ClickAttachment)
		tile:SetScript("OnEnter", function(self)
			if not GameTooltip or not self.stack then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			if self.link then GameTooltip:SetHyperlink(self.link) end
			if self.dropSlot then
				GameTooltip:AddLine(L.queueDrop)
				if Mail.WantsMatchingOutgoingStacks() then GameTooltip:AddLine(L.bulkAttach, 1, 0.82, 0, true) end
			elseif self.mail and self.slot then GameTooltip:AddLine(L.parcelSlot:format(self.mail, self.slot))
			elseif not self.nativeSlot then GameTooltip:AddLine(L.queueRemove) end
			GameTooltip:Show()
		end)
		tile:SetScript("OnLeave", function(self) if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
		tiles[index] = tile
	end
	refresh = function()
		local account = Flux.AccountInventory
		if not (account and account.GetOutgoingStacks) then return end
		local selected = account.GetOutgoingStacks()
		local active, index = account.GetStorageTransferPlan()
		local draftCount, limit = DraftSlots()
		local ownsDraft = active and draftCount > 0 and account.IsStorageParcelInDraft and account.IsStorageParcelInDraft(active, index)
		if updateQueuedSend then
			updateQueuedSend(grid:IsShown() and not active and #selected > 0)
		end
		local entries = {}
		if active then
			if renderedPlan ~= active then
				renderedPlan, planSlots = active, {}
				for mail, parcel in ipairs(active.parcels) do
					for slot, stack in ipairs(parcel.stacks) do
						planSlots[#planSlots + 1] = {
							stack = stack.row, link = stack.link, quantity = stack.quantity, mail = mail, slot = slot,
						}
					end
				end
			end
			for _, slot in ipairs(planSlots) do
				if slot.mail >= index + (ownsDraft and 1 or 0) then
					entries[#entries + 1] = slot
				end
			end
		else
			renderedPlan, planSlots = nil, nil
			entries = selected
		end
		local queuedCount = #entries
		local combined = {}
		local stableSlots = queuedCount == 0
		for slot = 1, limit do
			local name, itemID, texture, count, quality
			if GetSendMailItem then name, itemID, texture, count, quality = GetSendMailItem(slot) end
			local occupied = HasSendMailItem and HasSendMailItem(slot) or name
			if not (issecretvalue and issecretvalue(occupied)) and occupied
				and not (issecretvalue and (issecretvalue(count) or issecretvalue(texture) or issecretvalue(quality))) then
				local link = GetSendMailItemLink and GetSendMailItemLink(slot)
				if issecretvalue and issecretvalue(link) then link = nil end
				combined[#combined + 1] = { nativeSlot = slot, link = link, quantity = count or 1,
					stack = {texture = texture, quality = quality} }
			elseif stableSlots then
				combined[#combined + 1] = { nativeSlot = slot, quantity = 0 }
			end
		end
		for _, entry in ipairs(entries) do combined[#combined + 1] = entry end
		if #combined < limit then
			for slot = 1, limit do
				if not (HasSendMailItem and HasSendMailItem(slot)) then
					combined[#combined + 1] = { nativeSlot = slot, quantity = 0 }
					if #combined == limit then break end
				end
			end
		end
		if draftCount >= limit and not active and C_Cursor and C_Cursor.GetCursorItem then
			combined[#combined + 1] = { dropSlot = true, quantity = 0 }
		end
		entries = combined
		local available = SendMailFrame:GetWidth() - 38
		for _, size in ipairs(COMPACT_SLOT_STEPS) do
			step = size
			rows = math.floor(ATTACHMENT_ROWS * ATTACHMENT_STEP / step)
			columns = math.max(1, math.min(math.floor(#tiles / rows), math.floor(available / step)))
			if columns * rows >= #entries then break end
		end
		local reflow = paintedColumns ~= columns or paintedStep ~= step
		if reflow then
			paintedColumns, paintedStep = columns, step
			grid:SetWidth(columns * step)
		end
		local estimate = queuedCount > 0 and account.EstimateQueuedPostage and account.EstimateQueuedPostage(draftCount, queuedCount)
		local inHeader = UpdatePostage(estimate or nil)
		postage:SetShown(queuedCount > 0 and (not estimate or not inHeader))
		if estimate and not inHeader then
			local coins = (C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString) or GetCoinTextureString
			postage:SetText(L.estimatePostage:format(coins and coins(estimate) or (estimate .. "c")))
		else
			postage:SetText(L.unavailablePostage)
		end
		local last = math.max(0, math.ceil(#entries / columns) - rows)
		offset = followTail and last or math.max(0, math.min(last, offset))
		followTail = nil
		previous:SetShown(last > 0)
		nextPage:SetShown(last > 0)
		previous:SetEnabled(offset > 0)
		nextPage:SetEnabled(offset < last)
		for slot, tile in ipairs(tiles) do
			local entry = slot <= columns * rows and entries[offset * columns + slot]
			if reflow then tile.positioned = nil end
			tile.stack, tile.mail, tile.slot = entry and (entry.stack or entry), entry and entry.mail, entry and entry.slot
			tile.nativeSlot = entry and entry.nativeSlot
			tile.dropSlot = entry and entry.dropSlot
			tile.link = entry and (entry.link or tile.stack.link)
			if entry then
				if not tile.positioned then
					tile.positioned = true
					tile:ClearAllPoints()
					tile:SetPoint("TOPLEFT", (slot - 1) % columns * step, -math.floor((slot - 1) / columns) * step)
					tile:SetSize(step - 5, step - 5)
				end
				local stack = tile.stack
				local texture = stack.texture
					or (stack.itemID and Flux.ItemWindow.ResolveItemTexture and Flux.ItemWindow.ResolveItemTexture(stack.itemID))
				if tile.texture ~= texture then
					tile.texture = texture
					tile.icon:SetTexture(texture)
				end
				if tile.quantity ~= entry.quantity then
					tile.quantity = entry.quantity
					tile.count:SetText(entry.quantity > 1 and entry.quantity or "")
					tile.border:SetShown(entry.quantity > 0)
				end
				local quality = stack.quality or false
				if tile.quality ~= quality then
					tile.quality = quality
					local r, g, b = 0.6, 0.5, 0.35
					if quality and GetItemQualityColor then r, g, b = GetItemQualityColor(quality) end
					tile.border:SetVertexColor(r, g, b)
				end
			end
			local shown = not not entry
			if tile:IsShown() ~= shown then tile:SetShown(shown) end
		end
	end
	function send:RefreshQueue()
		refresh()
	end
	function send:RefreshPostageColor()
		if displayedPostage then UpdatePostageColor(displayedPostage) end
	end
	function send:ShowAttachmentStrip(show)
		if grid:IsShown() ~= show then grid:SetShown(show) end
		if show then
			refresh()
		else
			self:CancelAttachmentRemoval()
			if updateQueuedSend then updateQueuedSend(false) end
			UpdatePostage()
		end
	end
	function send:ShowOverflowQueue()
		followTail = true
		refresh()
	end
end

local function BuildHistory(history)
	local groupExpanded, buttons, rows = {}, {}, {}
	local detail, listOffset, orderDetail, parcelOffset
	local offset, visible = 0, 12
	local terms, status, delivery, days = {}
	local function Coins(value)
		local format = (C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString) or GetCoinTextureString
		return format and format(value) or (value .. "c")
	end
	local function Row(label, record, group)
		rows[#rows + 1] = { label = label, record = record, group = group }
	end
	local function Parcel(record, indent)
		local label
		if record.unverified then
			local format = record.deliveryObservedAt and L.historyDeliveryObservedParcel or L.historyUnverifiedParcel
			label = record.quantity and format:format(record.recipient, record.quantity)
				or L.historyUnverifiedMail:format(record.recipient)
		elseif record.direction then
			local format = record.direction == "returned" and L.historyReturned or L.historyReceived
			label = format:format(record.sender or UNKNOWN or "Unknown", record.quantity)
		else
			label = record.quantity and L.sentLine:format(record.recipient, record.quantity) or L.sentMail:format(record.recipient)
		end
		if record.postage then label = label .. L.sentPostage:format(Coins(record.postage)) end
		Row(label, record)
		rows[#rows].indent = indent
	end
	local function ItemName(identity)
		local item = Flux.Item
		local name = item and item.GetInfo and item.GetInfo(identity)
		if not (issecretvalue and issecretvalue(name)) and type(name) == "string" then return name end
	end
	local function StockpileAction(identity, name)
		local item = { itemID = tonumber(identity:match("^item:(%d+)")), identity = identity, name = name }
		local function CurrentActions()
			local account = Flux.AccountInventory
			local actions = account and account.actions
			if item.itemID and actions and actions.OpenStockpile and actions.GetStockpilePolicy
				and actions.GetStockpilePolicy(item) then return actions end
		end
		local actions = CurrentActions()
		Row((actions and L.historyOpenStockpile or L.historyStockpile):format(name))
		if actions then
			rows[#rows].action = function()
				local available = CurrentActions()
				if available then available.OpenStockpile(item) end
			end
		end
	end
	local function GetRelatedOrder(record, id)
		local account = Flux.AccountInventory
		local actions = account and account.actions
		if actions and actions.GetHistoryOrder then return actions.GetHistoryOrder(record.orderWorld, id, record.orders[id]) end
	end
	local function OrderRows(record)
		if type(record.orders) ~= "table" then return end
		local ids = {}
		for id in pairs(record.orders) do ids[#ids + 1] = id end
		table.sort(ids)
		for _, id in ipairs(ids) do
			local order = GetRelatedOrder(record, id)
			Row((order and L.historyOpenOrder or L.historyOrder):format(id))
			if order then
				rows[#rows].action = function()
					orderDetail, parcelOffset, offset = id, offset, 0
					history:Refresh()
				end
			end
		end
	end
	local function Matches(record, cutoff, names)
		if status and status ~= (record.unverified and (record.deliveryObservedAt and "observed" or "unverified")
			or record.direction or "sent")
			or delivery and delivery ~= record.delivery then return false end
		local at = record.reviewedAt or record.receivedAt or record.sentAt
		if cutoff and (not at or at < cutoff) then return false end
		if #terms == 0 then return true end
		local fields = {record.sender or "", record.recipient or "", at and date and date("%Y-%m-%d", at) or ""}
		for identity in pairs(record.items or {}) do
			if names[identity] == nil then names[identity] = ItemName(identity) or false end
			fields[#fields + 1] = identity
			if names[identity] then fields[#fields + 1] = names[identity] end
		end
		local searchText = table.concat(fields, " "):lower()
		for _, term in ipairs(terms) do
			if not searchText:find(term, 1, true) then return false end
		end
		return true
	end
	local function BuildList(entries)
		local groups, ordered, known, names = {}, {}, {}, {}
		local now = days and (GetServerTime or time or os.time)()
		local cutoff = now and now - days * 86400
		for _, record in ipairs(entries) do
			if record.batch then known[record.batch] = true end
			if Matches(record, cutoff, names) then
				local group = record.batch and groups[record.batch]
				if not group then
					group = { id = record.batch, parcels = {} }
					if record.batch then groups[record.batch] = group end
					ordered[#ordered + 1] = group
				elseif group.parcels[1].recipient ~= record.recipient then
					group.multipleRecipients = true
				end
				group.parcels[#group.parcels + 1] = record
			end
		end
		for id in pairs(groupExpanded) do
			if not known[id] then groupExpanded[id] = nil end
		end
		for _, group in ipairs(ordered) do
			local parcels = group.parcels
			if #parcels == 1 then
				Parcel(parcels[1])
			else
				local expanded = groupExpanded[group.id]
				local label = group.multipleRecipients and L.historyBatchMultiple:format(#parcels)
					or L.historyBatch:format(parcels[1].recipient, #parcels)
				local first = parcels[1]
				if first.direction then
					local format = first.direction == "returned" and L.historyReturns or L.historyReceipts
					label = format:format(first.sender or UNKNOWN or "Unknown", #parcels)
				end
				Row((expanded and "− " or "+ ") .. label, nil, group.id)
				if expanded then
					for i = #parcels, 1, -1 do Parcel(parcels[i], true) end
				end
			end
		end
		if #rows == 0 then Row(#entries == 0 and L.emptyHistory or L.historyNoMatches) end
	end
	local function BuildDetails(record)
		if record.parcel then Row(L.historyParcel:format(record.parcel)) end
		if record.sender then Row(L.historyFrom:format(record.sender)) end
		if record.recipient then Row(L.historyTo:format(record.recipient)) end
		if record.unverified then
			Row(record.deliveryObservedAt and L.historyDeliveryObserved or L.historyUnverified)
		elseif record.direction then
			Row(record.direction == "returned" and L.historyReturnedStatus or L.historyReceivedStatus)
		end
		if record.delivery then
			Row(record.delivery == "storage" and L.historyStorage
				or record.delivery == "transfer" and L.historyTransfer
				or record.delivery == "logistics" and L.historyLogistics or L.historyOrdinary)
		end
		local at = record.reviewedAt or record.receivedAt or record.sentAt
		if at and date then Row(date("%x %X", at)) end
		if record.deliveryObservedAt and date and record.deliveryObservedAt ~= at then
			Row(L.historyDeliveryObserved .. " · " .. date("%x %X", record.deliveryObservedAt))
		end
		if record.postage then Row(L.historyPostage:format(Coins(record.postage))) end
		if record.money and record.money > 0 then Row(L.historyMoney:format(Coins(record.money))) end
		if record.cod and record.cod > 0 then Row(L.historyCOD:format(Coins(record.cod))) end
		if record.costCopper and record.costKnown then Row(L.historyBasis:format(Coins(record.costCopper), record.costKnown)) end
		if record.reference then Row(record.reference) end
		OrderRows(record)
		local identities = {}
		for identity in pairs(record.items or {}) do identities[#identities + 1] = identity end
		if #identities == 0 and record.quantity then Row(L.historyQuantity:format(record.quantity)) end
		table.sort(identities)
		for _, identity in ipairs(identities) do
			local name = ItemName(identity) or identity
			Row(L.historyItem:format(name, record.items[identity]))
			if type(record.stockpile) == "table" and record.stockpile[identity] == true then StockpileAction(identity, name) end
		end
	end
	local function BuildOrderDetails(record, id)
		Row(L.historyOrder:format(id))
		local order = GetRelatedOrder(record, id)
		if not order then Row(L.historyOrderUnavailable); return end
		if order.itemID then Row(ItemName(order.itemID) or ("item:" .. order.itemID)) end
		if order.status then Row(order.status) end
		if order.quantity then Row(L.historyOrdered:format(order.quantity)) end
		if order.receivedQuantity then Row(L.historyDelivered:format(order.receivedQuantity)) end
	end
	local Paint
	local function Scroll(delta)
		offset = offset + delta
		Paint()
	end
	local filters = ns.FluxBlizzardDropdown.Create(history, "FluxMailHistoryFilters", 92, { stretch = true })
	filters:SetWidth(92)
	if filters._fluxModern == false and UIDropDownMenu_SetWidth then UIDropDownMenu_SetWidth(filters, 60) end
	filters:SetPoint("TOPRIGHT", -10, -6)
	local search = CreateFrame("EditBox", nil, history, "SearchBoxTemplate")
	search:SetHeight(22)
	search:SetAutoFocus(false)
	search:SetMaxLetters(80)
	search:SetPoint("TOPLEFT", 12, -6)
	search:SetPoint("RIGHT", filters, "LEFT", -7, 0)
	if search.SetInstructions then search:SetInstructions(L.historySearch)
	elseif search.Instructions then search.Instructions:SetText(L.historySearch) end
	search:SetScript("OnEnterPressed", search.ClearFocus)
	search:SetScript("OnEscapePressed", search.ClearFocus)
	history:HookScript("OnHide", function() search:ClearFocus() end)
	local previous = Button(history, "<", 26, function() Scroll(-visible) end)
	local nextPage = Button(history, ">", 26, function() Scroll(visible) end)
	nextPage:SetPoint("BOTTOMRIGHT", -8, 8)
	previous:SetPoint("RIGHT", nextPage, "LEFT", -3, 0)
	local back = Button(history, BACK or L.historyBack, 78, function()
		if orderDetail then orderDetail, offset = nil, parcelOffset
		else detail, offset = nil, listOffset end
		history:Refresh()
	end)
	back:SetPoint("BOTTOMLEFT", 12, 8)
	history:EnableMouseWheel(true)
	history:SetScript("OnMouseWheel", function(_, delta) Scroll(-delta) end)
	for index = 1, visible do
		local button = CreateFrame("Button", nil, history)
		button:SetHeight(22)
		button:SetPoint("TOPLEFT", 12, -35 - (index - 1) * 24)
		button:SetPoint("RIGHT", -10, 0)
		button:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
		button.label = button:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		button.label:SetPoint("LEFT", 5, 0)
		button.label:SetPoint("RIGHT", -3, 0)
		button.label:SetJustifyH("LEFT")
		button.label:SetWordWrap(false)
		button:SetScript("OnClick", function(self)
			local row = self.historyRow
			if row and row.action then
				row.action()
				return
			elseif row and row.record then
				detail, listOffset, offset = row.record, offset, 0
			elseif row and row.group then
				groupExpanded[row.group] = not groupExpanded[row.group] or nil
			end
			history:Refresh()
		end)
		buttons[index] = button
	end
	Paint = function()
		local last = math.max(0, #rows - visible)
		offset = math.max(0, math.min(last, offset))
		for index, button in ipairs(buttons) do
			local row = rows[offset + index]
			button.historyRow = row
			button.label:SetText(row and ((row.indent and "    " or "") .. row.label) or "")
			button:SetShown(row ~= nil)
			button:EnableMouse(row ~= nil and (row.record ~= nil or row.group ~= nil or row.action ~= nil))
		end
		back:SetShown(detail ~= nil)
		search:SetShown(detail == nil)
		filters:SetShown(detail == nil)
		previous:SetEnabled(offset > 0)
		nextPage:SetEnabled(offset < last)
		previous:SetShown(last > 0)
		nextPage:SetShown(last > 0)
	end
	function history:Refresh()
		rows = {}
		if orderDetail then
			BuildOrderDetails(detail, orderDetail)
		elseif detail then
			BuildDetails(detail)
		else
			local account = Flux.AccountInventory
			local getHistory = account and (account.GetStorageTransferHistory or account.GetStorageSentHistory)
			BuildList(getHistory and getHistory() or {})
		end
		Paint()
	end
	local function ApplyFilters()
		local active = (status and 1 or 0) + (delivery and 1 or 0) + (days and 1 or 0)
		filters:FluxSetText(active > 0 and L.historyActiveFilters:format(active) or L.historyFilters)
		detail, orderDetail, offset = nil, nil, 0
		history:Refresh()
	end
	filters:FluxSetText(L.historyFilters)
	filters:FluxSetMenu(function()
		local function Choice(text, current, value, apply)
			return { text = text, checked = current == value, func = function() apply(value); ApplyFilters() end }
		end
		local function Status(value) status = value end
		local function Delivery(value) delivery = value end
		local function Days(value) days = value end
		return {
			Choice(L.historyAllStatuses, status, nil, Status), Choice(L.historySent, status, "sent", Status),
			Choice(L.historyReceivedStatus, status, "received", Status), Choice(L.historyReturnedStatus, status, "returned", Status),
			Choice(L.historyUnverified, status, "unverified", Status),
			Choice(L.historyDeliveryObserved, status, "observed", Status),
			{ divider = true },
			Choice(L.historyAllDelivery, delivery, nil, Delivery), Choice(L.historyOrdinary, delivery, "ordinary", Delivery),
			Choice(L.historyStorage, delivery, "storage", Delivery), Choice(L.historyTransfer, delivery, "transfer", Delivery),
			Choice(L.historyLogistics, delivery, "logistics", Delivery),
			{ divider = true },
			Choice(L.historyAllDates, days, nil, Days), Choice(L.historyLastWeek, days, 7, Days),
			Choice(L.historyLastMonth, days, 30, Days),
		}
	end)
	search:HookScript("OnTextChanged", function(self)
		terms = {}
		for term in self:GetText():lower():gmatch("%S+") do terms[#terms + 1] = term end
		ApplyFilters()
	end)
	history.search = search
end

local function MailLogisticsActions()
	local account = Flux.AccountInventory
	local actions = account and account.actions
	if actions and actions.ListMailboxLogisticsActions and actions.ProcessMailboxLogisticsAction then return actions end
end

local function BuildLogistics(page)
	local heading = page:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	heading:SetPoint("TOPLEFT", 10, -14)
	heading:SetText(L.logistics)
	local back = Button(page, BACK or "Back", 58, function() SelectView("transfers") end)
	back:SetPoint("TOPRIGHT", -8, -8)
	local feedback = page:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	feedback:SetPoint("BOTTOMLEFT", 10, 5)
	feedback:SetPoint("BOTTOMRIGHT", -8, 5)
	feedback:SetJustifyH("LEFT")
	local rows = {}
	for index = 1, 8 do
		local row = CreateFrame("Frame", nil, page)
		row:SetPoint("TOPLEFT", 10, -36 - (index - 1) * 34)
		row:SetPoint("TOPRIGHT", -8, -36 - (index - 1) * 34)
		row:SetHeight(31)
		local process = Button(row, "", 82, function()
			local actions = MailLogisticsActions()
			local order = row.order
			if not order or not mailboxOpen or not panel:IsShown() or not page:IsVisible()
				or Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner()
				or InCombatLockdown and InCombatLockdown() then return end
			local ok, message
			if actions then ok, message = actions.ProcessMailboxLogisticsAction(order) end
			page.feedback = message or (not ok and L.logisticsChanged) or nil
			page:Refresh()
		end)
		process:SetPoint("RIGHT", 0, 0)
		local label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		label:SetPoint("TOPLEFT", 0, -2)
		label:SetPoint("TOPRIGHT", process, "TOPLEFT", -5, 0)
		label:SetJustifyH("LEFT")
		label:SetWordWrap(false)
		local peer = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		peer:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -2)
		peer:SetPoint("TOPRIGHT", label, "BOTTOMRIGHT", 0, -2)
		peer:SetJustifyH("LEFT")
		peer:SetWordWrap(false)
		rows[index] = { frame = row, label = label, peer = peer, process = process }
	end
	function page:Refresh()
		local actions = MailLogisticsActions()
		local available = actions and actions.ListMailboxLogisticsActions() or {}
		for index, row in ipairs(rows) do
			local order = available[index]
			local phase = order and L.logisticsPhase[order.phase]
			row.frame.order = phase and order or nil
			row.frame:SetShown(phase ~= nil)
			if phase then
				local name = Flux.Item and Flux.Item.GetInfo and Flux.Item.GetInfo(order.requestedIdentity or order.itemID)
				if issecretvalue and issecretvalue(name) or type(name) ~= "string" then
					name = L.logisticsUnknownItem:format(order.itemID)
				end
				row.label:SetText(L.logisticsStack:format(order.quantity, name))
				row.peer:SetText(order.peerName or order.recipient or "")
				row.process:SetText(phase)
			end
		end
		feedback:SetText(self.feedback or (#available == 0 and L.logisticsEmpty or ""))
	end
end

local function Pages()
	local panes = {}
	for _, key in ipairs({ "send", "storage", "transfers", "history", "inventory", "assignments", "logistics" }) do
		local page = CreateFrame("Frame", nil, panel)
		page:SetPoint("TOPLEFT", 8, -9)
		page:SetPoint("BOTTOMRIGHT", -8, 8)
		page:Hide()
		panes[key] = page
	end
	local inventory = panes.inventory
	inventory.filterHeader = CreateFrame("Frame", nil, inventory)
	inventory.filterHeader:SetSize(266, 24)
	inventory.refreshAnchor = panel.nav
	panes.storage.filterHeader = CreateFrame("Frame", nil, panes.storage)
	panes.storage.filterHeader:SetSize(266, 24)

	local send = panes.send
	BuildOutgoing(send)
	function send:Refresh()
		local owner = Flux.MailStorage
		if owner and owner.ShowMailboxSend then owner.ShowMailboxSend(self, self.refreshRecipients) end
		self.refreshRecipients = nil
		self:RefreshQueue()
	end
	function panes.inventory:Refresh()
		local account = Flux.AccountInventory
		if account and account.ShowMailboxInventory then account.ShowMailboxInventory(self, self.options) end
		self.options = nil
	end

	local transfers = panes.transfers
	local line = transfers:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	line:SetPoint("TOPLEFT", 18, -42)
	line:SetPoint("TOPRIGHT", -15, -42)
	line:SetJustifyH("LEFT")
	local state = transfers:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	state:SetPoint("TOPLEFT", line, "BOTTOMLEFT", 0, -9)
	state:SetPoint("TOPRIGHT", line, "BOTTOMRIGHT", 0, -9)
	state:SetJustifyH("LEFT")
	local function IssueText(account, plan, index)
		local issue = account.GetStorageTransferIssue and account.GetStorageTransferIssue(plan, index)
		return Mail.GetStorageTransferIssueText(issue)
	end
	local function CanReviewRemaining(account, plan, index)
		return account.ReviewRemainingStorageTransfer and IssueText(account, plan, index)
			and not account.IsStorageParcelInDraft(plan, index)
	end
	local prepare = Button(transfers, L.prepare, 152, function()
		local account = Flux.AccountInventory
		if not account or not account.GetStorageTransferPlan then return end
		local plan, index, blocked, _, delivery, _, reviewable = account.GetStorageTransferPlan()
		if reviewable then Mail.ReviewUnverifiedStorageParcel(); return end
		if blocked or InCombatLockdown and InCombatLockdown() then return end
		if plan and CanReviewRemaining(account, plan, index) then
			local replacement, reason = account.ReviewRemainingStorageTransfer(plan, index)
			transfers:Refresh()
			state:SetText(replacement and L.reviewRemainingReady
				or reason == "draft" and L.cancelBatchDraft or reason == "busy" and L.cancelBatchBusy or L.reviewRemainingFailed)
			return
		end
		if not plan then
			local address = SendMailNameEditBox and SendMailNameEditBox:GetText()
			if issecretvalue and issecretvalue(address) or type(address) ~= "string" or address:match("^%s*$") then
				SelectView("send")
				return
			end
			plan = DraftSlots() == 0 and account.PreviewStorageTransfer(account.GetOutgoingStacks(), nil, address)
			if not plan or plan.excluded > 0 or not account.BeginStorageTransfer(plan, nil, true) then
				state:SetText(L.queueChanged)
				return
			end
			account.ClearOutgoingStacks()
			index = 1
		end
		SelectView("send")
		if not SendMailFrame or not SendMailFrame:IsShown() then
			SelectView("transfers")
			state:SetText(L.cannotStage)
			return
		end
		if delivery == "storage" and account.IsStorageParcelInDraft(plan, index) then
			SelectView("transfers")
			if not account.SendPreparedStorageParcel(plan, index) then state:SetText(IssueText(account, plan, index) or L.cannotStage) end
			return
		end
		local attached, pending = account.StageNextStorageParcel(plan, index)
		if delivery == "storage" or (attached == 0 and not pending) then
			SelectView("transfers")
			if attached == 0 and not pending then state:SetText(IssueText(account, plan, index) or L.cannotStage) end
		end
	end)
	prepare:SetPoint("TOPLEFT", state, "BOTTOMLEFT", 0, -12)
	local function ReviewRoute(mode)
		local account = Flux.AccountInventory
		if not account or account.GetStorageTransferPlan() or DraftSlots() ~= 0 then return end
		local queued = account.GetOutgoingStacks()
		local reviewed = {}
		for index, stack in ipairs(queued) do reviewed[index] = stack end
		local excess = mode == "excess"
		local plan, rejected
		if excess then
			plan, rejected = account.PreviewExcessStorageTransfer(reviewed)
		elseif mode then
			plan, rejected = account.PreviewRoutedStorageTransfer(reviewed, mode)
		else
			plan, rejected = account.PreviewStorageTransfer(reviewed)
		end
		if not plan then
			local details = account.PrintStorageTransferExclusions and account.PrintStorageTransferExclusions(rejected)
			state:SetText(details and L.routeExcludedOnly or excess and L.routeExcessUnavailable or L.routeQueueChanged)
			return
		end
		account.ShowStorageTransferPreview(plan, 1, function(approved)
			if not mailboxOpen or not panel:IsShown() or account.GetStorageTransferPlan() or DraftSlots() ~= 0
				or InCombatLockdown and InCombatLockdown() then return end
			local current = account.GetOutgoingStacks()
			local matches = #current == #reviewed
			for index, stack in ipairs(reviewed) do
				if current[index] ~= stack then matches = false; break end
			end
			if not matches then state:SetText(L.routeQueueChanged); return end
			SelectView("send")
			if not SendMailFrame or not SendMailFrame:IsShown() or not account.BeginStorageTransfer(approved, nil, true) then
				SelectView("transfers")
				state:SetText(L.cannotStage)
				return
			end
			local attached, pending = account.StageNextStorageParcel(approved, 1)
			if attached == 0 and not pending then
				account.CancelStorageTransfer()
				SelectView("transfers")
				state:SetText(L.cannotStage)
				return
			end
			account.ClearOutgoingStacks()
		end)
	end
	local route = Button(transfers, L.routeQueue, 152, function() ReviewRoute() end)
	route:SetPoint("TOPLEFT", prepare, "BOTTOMLEFT", 0, -6)
	local options = ns.FluxBlizzardDropdown.Create(transfers, "FluxMailRouteOptions", 152, { stretch = true })
	options:SetPoint("TOPLEFT", route, "BOTTOMLEFT", 0, -6)
	options:FluxSetText(L.routeOptions)
	options:FluxSetMenu(function()
		local account = Flux.AccountInventory
		local entries = {}
		if account and account.PreviewRoutedStorageTransfer then
			entries[#entries + 1] = {text = L.routeBanker, func = function() ReviewRoute("banker") end}
			entries[#entries + 1] = {text = L.routeStockpile, func = function() ReviewRoute("stockpile") end}
		end
		if account and account.PreviewExcessStorageTransfer then
			entries[#entries + 1] = {text = L.routeExcess, func = function() ReviewRoute("excess") end}
		end
		return entries
	end)
	local cancel = Button(transfers, L.cancelBatch, 92, function()
		local cancelled, reason = Flux.AccountInventory.CancelStorageTransfer()
		if cancelled then transfers:Refresh()
		elseif reason == "draft" then state:SetText(L.cancelBatchDraft)
		elseif reason == "busy" then state:SetText(L.cancelBatchBusy) end
	end)
	cancel:SetPoint("TOPLEFT", prepare, "BOTTOMLEFT", 0, -6)
	local waiting = ns.FluxBlizzardDropdown.Create(transfers, "FluxMailWaitingTransfers", 152, {stretch = true})
	waiting:SetPoint("BOTTOMLEFT", 18, 14)
	waiting:Hide()
	waiting:FluxSetMenu(function()
		local account = Flux.AccountInventory
		local rows = account and account.ListQueuedStorageTransfers and account.ListQueuedStorageTransfers()
		local entries = {}
		for _, row in ipairs(rows or {}) do
			local id, recipient = row.id, row.recipient or L.waitingRecipients
			if row.recipient and row.recipientCount and row.recipientCount > 1 then
				recipient = L.waitingRecipientMore:format(recipient, row.recipientCount - 1)
			end
			local parcels = row.parcelCount == 1 and L.waitingOneParcel or L.waitingParcels:format(row.parcelCount)
			local quantity = row.quantity == 1 and L.waitingOneItem or L.waitingItems:format(row.quantity)
			entries[#entries + 1] = {
				text = L.waitingTransfer:format(recipient, parcels, quantity),
				submenuId = id,
				submenu = {
					{text = L.inspectWaitingTransfer, disabled = not account.InspectQueuedStorageTransfer, func = function()
						if account.InspectQueuedStorageTransfer then account.InspectQueuedStorageTransfer(id) end
					end},
					{text = L.cancelWaitingTransfer, disabled = not account.ReviewCancelQueuedStorageTransfer, func = function()
						if account.ReviewCancelQueuedStorageTransfer then account.ReviewCancelQueuedStorageTransfer(id) end
					end},
				},
			}
		end
		if #entries == 0 then entries[1] = {text = L.emptyWaitingTransfers, disabled = true} end
		return entries
	end)
	local historyButton = Button(transfers, L.history, 82, function() SelectView("history") end)
	historyButton:SetPoint("TOPRIGHT", -15, -12)
	panel.tabs.history = historyButton
	local logistics = panes.logistics
	local logisticsButton = Button(transfers, L.logistics, 82, function()
		if not logistics.Refresh then BuildLogistics(logistics) end
		logistics.feedback = nil
		SelectView("logistics")
	end)
	logisticsButton:SetPoint("TOPLEFT", 18, -12)
	function transfers:Refresh()
		local account = Flux.AccountInventory
		local plan, index, blocked, unresolved, delivery, _, reviewable, observed
		if account and account.GetStorageTransferPlan then
			plan, index, blocked, unresolved, delivery, _, reviewable, observed = account.GetStorageTransferPlan()
		end
		local parcel = plan and plan.parcels[index]
		local outgoing = not parcel and account and account.GetOutgoingStacks and #account.GetOutgoingStacks() > 0
		local storageReady = parcel and delivery == "storage" and SendMailFrame and SendMailFrame:IsShown()
			and account.IsStorageParcelInDraft(plan, index)
		line:SetText(parcel and L.transferLine:format(index, #plan.parcels, parcel.recipient, parcel.quantity) or L.emptyTransfers)
		local status = parcel and ((unresolved or reviewable) and (observed and L.historyDeliveryObserved or L.unresolvedTransfer)
			or blocked and L.unconfirmed
			or IssueText(account, plan, index) or storageReady and L.reviewStorageParcel or L.reviewTransfer)
			or outgoing and L.chooseBatchRecipient or ""
		if parcel and not unresolved and not blocked and account.GetStorageTransferCapacityText then
			status = status .. "\n" .. account.GetStorageTransferCapacityText(plan, index)
		end
		state:SetText(status)
		local reviewing = parcel and not blocked and CanReviewRemaining(account, plan, index)
		prepare:SetText(reviewable and L.reviewUnverifiedSend or reviewing and L.reviewRemaining
			or storageReady and L.sendStorageParcel or L.prepare)
		prepare:SetShown(parcel ~= nil or outgoing == true)
		prepare:SetEnabled(reviewable or not blocked and (parcel ~= nil or outgoing == true))
		local canRoute = outgoing == true and account.ShowStorageTransferPreview ~= nil and DraftSlots() == 0
		route:SetShown(canRoute)
		options:SetShown(canRoute and (account.PreviewRoutedStorageTransfer ~= nil or account.PreviewExcessStorageTransfer ~= nil))
		cancel:SetShown(parcel ~= nil)
		cancel:SetEnabled(parcel ~= nil and not blocked)
		local waitingCount = account and account.GetQueuedStorageTransferCount and account.GetQueuedStorageTransferCount() or 0
		if waitingCount > 0 then waiting:FluxSetText(L.waitingTransfers:format(waitingCount)) end
		waiting:SetShown(waitingCount > 0)
		local actions = MailLogisticsActions()
		logisticsButton:SetShown(actions and #actions.ListMailboxLogisticsActions() > 0 or false)
	end

	local storage = panes.storage
	function storage:Refresh()
		local owner = Flux.MailStorage
		if owner and owner.ShowMailboxPage then owner.ShowMailboxPage(self) end
	end

	local assignments = panes.assignments
	local back = Button(assignments, BACK or "Back", 58, function()
		SelectView(assignments.returnView or "storage")
	end)
	back:SetPoint("TOPRIGHT", -10, -5)
	function assignments:Refresh()
		if not self.request then return end
		self.request = nil
		Flux.AccountInventory.ShowMailboxAssignments(self, self.recipient)
		self.recipient = nil
	end

	BuildHistory(panes.history)
	return panes
end

local function Build()
	panel = CreateFrame("Frame", "FluxUIAttachmentBrowser", MailFrame)
	panel:SetFrameLevel(MailFrame:GetFrameLevel() + 20)
	local shade = panel:CreateTexture(nil, "BACKGROUND")
	shade:SetAllPoints()
	shade:SetColorTexture(0.06, 0.045, 0.025, 0.42)
	panel.divider = panel:CreateTexture(nil, "BORDER")
	panel.divider:SetPoint("TOPLEFT", panel, "TOPLEFT")
	panel.divider:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT")
	panel.divider:SetWidth(4)
	panel.divider:SetColorTexture(0.19, 0.14, 0.095, 1)
	local dividerEdge = panel:CreateTexture(nil, "ARTWORK")
	dividerEdge:SetPoint("TOPLEFT", panel.divider, "TOPLEFT", 1, 0)
	dividerEdge:SetPoint("BOTTOMLEFT", panel.divider, "BOTTOMLEFT", 1, 0)
	dividerEdge:SetWidth(1)
	dividerEdge:SetColorTexture(0.67, 0.53, 0.34, 0.96)
	panel:Hide()
	panel.nav = CreateFrame("Frame", nil, MailFrame)
	panel.nav:SetFrameLevel(MailFrame:GetFrameLevel() + 21)
	panel.nav:SetPoint("BOTTOMRIGHT", -8, 8)
	panel.nav:SetHeight(22)
	panel.nav:Hide()
	panel.nativeToggle = Button(MailFrame, L.nativeMail, 94, function() SetNative(true) end)
	FitButton(panel.nativeToggle, 94)
	panel.nativeToggle:SetFrameLevel(math.max(550, MailFrame:GetFrameLevel() + 21))
	panel.nativeToggle:Hide()
	panel.headerShield = CreateFrame("Frame", nil, panel)
	panel.headerShield:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", 56, -23)
	panel.headerShield:SetPoint("BOTTOMRIGHT", panel, "TOPRIGHT")
	panel.headerShield:EnableMouse(true)
	local parchment = CreateFrame("Frame", nil, panel)
	parchment:SetFrameLevel(panel:GetFrameLevel())
	parchment:SetPoint("TOPLEFT", 10, -49)
	parchment:SetPoint("BOTTOMRIGHT", -10, 65)
	panel.parchment, panel.parchmentTiles = parchment, {}
	panel:EnableMouse(true)
	panel:EnableMouseWheel(true)
	panel:SetScript("OnMouseWheel", function(_, delta) offset = offset - delta; Render() end)
	panel.tabs = {}
	local tabLeft = 0
	local tabWidths = { 94, 78, 70 }
	for index, key in ipairs({ "storage", "inventory", "send" }) do
		local mode = key
		local tab = Button(panel.nav, mode == "send" and L.altList or L[mode], tabWidths[index], function() SelectView(mode) end)
		tab:SetPoint("TOPLEFT", tabLeft, 0)
		tabLeft = tabLeft + FitButton(tab, tabWidths[index]) + 6
		tab:SetEnabled(mode ~= view)
		panel.tabs[mode] = tab
	end
	panel.nav:SetWidth(tabLeft - 6)
	panel.search = CreateFrame("EditBox", nil, panel, "SearchBoxTemplate")
	panel.search:SetPoint("TOPLEFT", 13, -35)
	panel.search:SetSize(120, 22)
	panel.search:SetAutoFocus(false)
	panel.search:HookScript("OnTextChanged", function()
		if panel.attachmentCategory or selectedIdentity then marked = {} end
		Filter(true)
	end)
	panel.search:SetScript("OnEscapePressed", panel.search.ClearFocus)
	panel.search:SetScript("OnEnterPressed", panel.search.ClearFocus)
	local sort = Button(panel, L.expires, 108, function(self)
		sortByQuantity = not sortByQuantity
		self:SetText(sortByQuantity and L.quantity or L.expires)
		Filter(true)
	end)
	sort:SetPoint("BOTTOMRIGHT", -8, 24)
	local kind = ns.FluxBlizzardDropdown.Create(panel, "FluxUIAttachmentKinds", 143, { stretch = true })
	kind:SetPoint("LEFT", panel.search, "RIGHT", 7, 0)
	kind:SetWidth(143)
	kind:FluxSetText(L.all)
	panel.attachmentFilter = kind
	local function ChooseFilter(mailKind, category, label)
		if panel.attachmentCategory ~= category then marked, selectedIdentity = {}, nil end
		panel.attachmentKind, panel.attachmentCategory = mailKind, category
		kind:FluxSetText(label)
		Filter(true)
	end
	kind:FluxSetMenu(function()
		local entries = {}
		for _, key in ipairs({ "all", "unread", "ordinary", "won", "sale", "auctionReturn", "outbid",
			"cod", "gold", "transfer", "shipment", "returned", "expiring" }) do
			local choice = key
			entries[#entries + 1] = { text = L[choice], func = function()
				ChooseFilter(choice ~= "all" and choice or nil, nil, L[choice])
			end }
		end
		local account = Flux.AccountInventory
		if account and account.ListCategories and account.ClassifyItem then
			local children = {}
			for _, category in ipairs(account.ListCategories()) do
				local id, name = category.id, category.name
				children[#children + 1] = { text = name, checked = function() return panel.attachmentCategory == id end,
					func = function() ChooseFilter(nil, id, name) end }
			end
			if #children > 0 then
				entries[#entries + 1] = { divider = true }
				entries[#entries + 1] = { text = L.itemCategory, submenuId = "attachment-category", submenu = children }
			end
		end
		return entries
	end)
	local grouped = Button(panel, L.grouped, 74, function() SelectView("grouped") end)
	grouped:SetPoint("TOPRIGHT", -14, -63)
	local items = Button(panel, L.items, 47, function() SelectView("items") end)
	items:SetPoint("RIGHT", grouped, "LEFT", -3, 0)
	panel.tabs.items, panel.tabs.grouped = items, grouped
	local openAll = Button(panel, OPEN_ALL_MAIL_BUTTON or L.openAll, 112, function()
		if Mail.OpenAll then Mail.OpenAll() end
	end)
	openAll:SetPoint("BOTTOMLEFT", 14, 4)
	panel.previous = Button(panel, "<", 26, function() offset = offset - 1; Render() end)
	panel.next = Button(panel, ">", 26, function() offset = offset + 1; Render() end)
	panel.next:SetPoint("BOTTOMRIGHT", -12, 26)
	panel.previous:SetPoint("RIGHT", panel.next, "LEFT", -3, 0)
	for index = 1, COLUMNS * VISIBLE_ROWS do
		local tile = CreateFrame("Button", nil, panel)
		if index <= VISIBLE_ROWS then
			tile.rowBackground = tile:CreateTexture(nil, "BACKGROUND")
			tile.rowBackground:SetAllPoints()
			tile.rowBackground:SetColorTexture(0.37, 0.19, 0.05, 0.14)
			tile.title = tile:CreateFontString(nil, "OVERLAY", "GameFontNormal")
			tile.title:SetPoint("TOPLEFT", 38, -3)
			tile.title:SetPoint("TOPRIGHT", -5, -3)
			tile.title:SetJustifyH("LEFT")
			tile.title:SetWordWrap(false)
			tile.title:SetTextColor(0.19, 0.10, 0.04)
			tile.detail = tile:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			tile.detail:SetPoint("BOTTOMLEFT", 38, 4)
			tile.detail:SetPoint("BOTTOMRIGHT", -5, 4)
			tile.detail:SetJustifyH("LEFT")
			tile.detail:SetWordWrap(false)
			tile.detail:SetTextColor(0.27, 0.14, 0.07)
		end
		tile.icon = tile:CreateTexture(nil, "ARTWORK")
		tile.border = tile:CreateTexture(nil, "OVERLAY")
		tile.border:SetTexture("Interface\\Common\\WhiteIconFrame")
		tile.border:SetAllPoints(tile.icon)
		tile.count = tile:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
		tile.count:SetPoint("BOTTOMRIGHT", tile.icon, "BOTTOMRIGHT", -2, 1)
		tile:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		tile:SetScript("OnClick", function(self, key)
			if key == "RightButton" then
				if self.row then MarkRows({self.row}) end
			else OpenRow(self.row) end
		end)
		tile:SetScript("OnEnter", function(self)
			local row = self.row
			if not row or not GameTooltip then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			if row.link then GameTooltip:SetHyperlink(row.link) else GameTooltip:SetText(row.name) end
			if row.groupKey then
				GameTooltip:AddDoubleLine(L.quantity, tostring(row.quantity))
				GameTooltip:AddDoubleLine(L.attachments, tostring(row.attachments))
				GameTooltip:AddLine(L.expiry:format(row.days))
				GameTooltip:AddLine(L.inspect, 1, 1, 1)
				GameTooltip:AddLine(L.markMail)
				GameTooltip:Show()
				return
			end
			GameTooltip:AddDoubleLine(row.sender or "", row.kind)
			GameTooltip:AddLine(row.subject, 1, 1, 1, true)
			if view == "inbox" then
				GameTooltip:AddDoubleLine(L.attachments, tostring(row.quantity))
				if row.envelope.read ~= nil then GameTooltip:AddLine(row.envelope.read and L.read or L.unread) end
			end
			if row.money > 0 and GetCoinTextureString then GameTooltip:AddLine(GetCoinTextureString(row.money)) end
			if row.cod > 0 and GetCoinTextureString then GameTooltip:AddDoubleLine(L.cod, GetCoinTextureString(row.cod)) end
			GameTooltip:AddLine(L.expiry:format(row.days))
			GameTooltip:AddLine(L.open, 1, 1, 1)
			if row.cod == 0 then GameTooltip:AddLine(L.markMail) end
			GameTooltip:Show()
		end)
		tile:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
		tiles[index] = tile
	end
	LayoutTiles()
	panel.status = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	panel.status:SetPoint("BOTTOMLEFT", 9, 30)
	panel.status:SetPoint("RIGHT", sort, "LEFT", -4, 0)
	panel.status:SetJustifyH("LEFT")
	panel.empty = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	panel.empty:SetPoint("CENTER", 0, 0)
	panel.empty:SetTextColor(0.19, 0.10, 0.04)
	panel.browserControls = { parchment, panel.search, kind, sort, panel.status, panel.empty, panel.previous, panel.next, items, grouped }
	panel.openAll = openAll
	panel.receive = {
		take = Button(panel, L.collectMarked, 122, CollectTargets),
		mark = Button(panel, L.markResults, 92, function() MarkRows(filtered) end),
		pause = Button(panel, L.pause, 68, function() Mail.ControlInboxSelection("pause") end),
		cancel = Button(panel, CANCEL or "Cancel", 68, function() Mail.ControlInboxSelection("cancel") end),
		status = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"),
	}
	panel.receive.take:SetPoint("BOTTOMLEFT", 12, 4)
	panel.receive.mark:SetPoint("RIGHT", items, "LEFT", -5, 0)
	panel.receive.pause:SetPoint("LEFT", panel.receive.take, "RIGHT", 3, 0)
	panel.receive.cancel:SetPoint("LEFT", panel.receive.pause, "RIGHT", 3, 0)
	panel.receive.status:SetPoint("BOTTOMLEFT", 12, 49)
	panel.receive.status:SetPoint("RIGHT", -10, 0)
	panel.receive.status:SetJustifyH("LEFT")
	panel.inboxDetails = BuildInboxDetails(panel)
	panel.pages = Pages()
	panel:HookScript("OnShow", WatchInbox)
	panel:HookScript("OnHide", function()
		SuspendOutgoing()
		panel.pages.send:ShowAttachmentStrip(false)
		panel.nav:Hide()
		panel.nativeToggle:Hide()
		local account = Flux.AccountInventory
		if account and account.HideMailboxInventory then account.HideMailboxInventory() end
		observing = nil
		Inbox.Observe(panel, nil)
		if selectedIdentity then
			view, selectedIdentity = "grouped", nil
			for key, button in pairs(panel.tabs) do button:SetEnabled(key ~= view) end
		end
		panel.search:ClearFocus()
		observed, selectedEnvelope, rows, filtered, marked = nil, nil, {}, {}, {}
		categoryByItem, categoryItemIDs = {}, {}
		for _, tile in ipairs(tiles) do tile.row = nil end
	end)
end

local function InvalidateAttachmentCategories()
	categoryByItem = {}
	if not (panel and panel.attachmentCategory) or categoryRefreshScheduled then return end
	marked, categoryRefreshScheduled = {}, true
	Flux.Timer.After(0, function()
		categoryRefreshScheduled = nil
		if not panel.attachmentCategory then return end
		local account = Flux.AccountInventory
		local category = account and account.GetCategorySettings and account.GetCategorySettings(panel.attachmentCategory)
		if not category then panel.attachmentCategory = nil end
		panel.attachmentFilter:FluxSetText(category and category.name or L.all)
		if panel:IsShown() and observing then Filter() end
	end)
end

local account = Flux.AccountInventory
if account and account.RegisterCategoryMetadataListener then
	account.RegisterCategoryMetadataListener("mail-attachments", InvalidateAttachmentCategories)
end

Flux.Events.Register("GET_ITEM_INFO_RECEIVED", function(itemID, success)
	if issecretvalue and (issecretvalue(itemID) or issecretvalue(success)) then return end
	if success and categoryItemIDs[itemID] then InvalidateAttachmentCategories() end
end)

local function ReserveExpansionWidth(show)
	if not (MailFrame and MailFrame.GetAttribute and SetUIPanelAttribute)
		or InCombatLockdown and InCombatLockdown() then return end
	local width = MailFrame:GetAttribute("UIPanelLayout-width")
	if width == nil and not MailFrame:GetAttribute("UIPanelLayout-defined") then
		local definition = UIPanelWindows and UIPanelWindows.MailFrame
		width = definition and definition.width
	end
	if issecretvalue and issecretvalue(width) then return end
	local desired
	if show and not nativeWidth and type(width) == "number" then
		nativeWidth = width
		desired = width + EXTRA_WIDTH
	elseif not show and nativeWidth then
		desired, nativeWidth = nativeWidth, nil
	end
	if desired then
		SetUIPanelAttribute(MailFrame, "width", desired)
		return true
	end
end

local function ViewportNumber(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value == value and value > -math.huge and value < math.huge
end

local function SameScale(a, b)
	return ViewportNumber(a) and ViewportNumber(b) and math.abs(a - b) < 0.0001
end

local function ApplyMailboxGeometry(scale, widthChanged)
	local resize = scale and not SameScale(scale, MailFrame:GetScale())
	local reposition = (resize or widthChanged) and UpdateUIPanelPositions and MailFrame:IsShown()
		and not MailFrame.ignoreFramePositionManager
	if not resize and not reposition then return true end
	local function update()
		if resize then MailFrame:SetScale(scale) end
		if reposition then UpdateUIPanelPositions(MailFrame) end
	end
	local previous = changingGeometry
	changingGeometry = true
	local mover = Flux.WindowMover
	local ok, allowed
	if mover and mover.ApplyTransientLayout then
		ok, allowed = pcall(mover.ApplyTransientLayout, MailFrame, update)
	else
		ok, allowed = pcall(update)
		if ok then allowed = true end
	end
	changingGeometry = previous
	if not ok then error(allowed, 0) end
	return allowed and (not resize or SameScale(scale, MailFrame:GetScale()))
end

local function RestoreNativeScale(widthChanged)
	local saved = pendingNativeScale
	local scale = saved and SameScale(saved.fitted, MailFrame:GetScale()) and saved.preferred
	local restored = ApplyMailboxGeometry(scale, widthChanged)
	if pendingNativeScale == saved and (restored or not scale) then pendingNativeScale = nil end
	return restored
end

local function SavePoints(frame)
	if not (frame and frame.GetNumPoints) then return end
	local points = {}
	for index = 1, frame:GetNumPoints() do
		local anchor, relative, target, x, y = frame:GetPoint(index)
		points[index] = { anchor, relative, target, x, y }
	end
	return points
end

local function RestorePoints(frame, points)
	if not points then return end
	frame:ClearAllPoints()
	for _, point in ipairs(points) do frame:SetPoint(point[1], point[2], point[3], point[4], point[5]) end
end

local function ReaderNativeButton(field, globalName)
	return OpenMailFrame[field] or _G[globalName]
end

local function ReaderHeader(id)
	if issecretvalue and issecretvalue(id) or type(id) ~= "number" or id < 1 then return end
	local _, _, sender, subject, money, cod = GetInboxHeaderInfo(id)
	return sender, subject, money, cod
end

local function ClickReaderAction(reader, native)
	if not envelopeLayout or not OpenMailFrame:IsShown() or not native or not native.Click
		or native.IsEnabled and not native:IsEnabled() or native.IsShown and not native:IsShown()
		or InCombatLockdown and InCombatLockdown() then return end
	local id = InboxFrame.openMailID
	if not id or id ~= reader.mailID then return end
	local sender, subject = ReaderHeader(id)
	if issecretvalue and (issecretvalue(sender) or issecretvalue(subject)) then return end
	if sender == reader.sender and subject == reader.subject then native:Click("LeftButton") end
end

local function ReaderAttachment(native, id, money)
	if native.IsShown and not native:IsShown() then return end
	if native == _G.OpenMailMoneyButton then
		if not money or money <= 0 then return end
		local icon = C_CurrencyInfo and C_CurrencyInfo.GetCoinIcon and C_CurrencyInfo.GetCoinIcon(money)
		return L.attachedMoney, nil, icon or 133784
	end
	if native == _G.OpenMailLetterButton then return L.letter, nil, 134939 end

	local index = native:GetID()
	local present = HasInboxItem and HasInboxItem(id, index)
	if issecretvalue and issecretvalue(present) or HasInboxItem and not present then return end
	local name, itemID, icon, count, quality = GetInboxItem(id, index)
	local link = GetInboxItemLink(id, index)
	if issecretvalue and (issecretvalue(name) or issecretvalue(itemID) or issecretvalue(icon)
		or issecretvalue(count) or issecretvalue(quality) or issecretvalue(link)) then
		return present and L.attachments or nil
	end
	if not present and not (name or link or itemID and itemID > 0 or count and count > 0) then return end
	return name or L.attachments, link, icon, count, quality
end

local function BuildReader()
	local reader = CreateFrame("Frame", nil, panel)
	reader:SetPoint("TOPLEFT", 7, -4)
	reader:SetPoint("BOTTOMRIGHT", -7, 5)
	reader:SetFrameLevel(panel:GetFrameLevel() + 2)
	reader:EnableMouse(true)
	local border = reader:CreateTexture(nil, "BACKGROUND")
	border:SetAllPoints()
	border:SetColorTexture(0.35, 0.26, 0.15, 1)
	local background = reader:CreateTexture(nil, "BORDER")
	background:SetPoint("TOPLEFT", 1, -1)
	background:SetPoint("BOTTOMRIGHT", -1, 1)
	background:SetColorTexture(0.09, 0.072, 0.052, 1)
	local function line(font, y)
		local text = reader:CreateFontString(nil, "OVERLAY", font)
		text:SetPoint("TOPLEFT", 11, -y)
		text:SetPoint("TOPRIGHT", -11, -y)
		text:SetJustifyH("LEFT")
		text:SetWordWrap(false)
		return text
	end
	local emblem = reader:CreateTexture(nil, "ARTWORK")
	emblem:SetSize(17, 17)
	emblem:SetPoint("TOPLEFT", 10, -6)
	emblem:SetTexture("Interface\\MailFrame\\Mail-Icon")
	local title = line("GameFontNormal", 9)
	title:SetPoint("TOPLEFT", 32, -9)
	title:SetText(OPENMAIL or L.openMessage)
	reader.subjectText = line("GameFontHighlight", 28)
	reader.senderText = line("GameFontHighlightSmall", 47)
	local body = CreateFrame("Frame", nil, reader)
	body:SetPoint("TOPLEFT", 10, -68)
	if body.SetClipsChildren then body:SetClipsChildren(true) end
	reader.body = body
	local tray = CreateFrame("Frame", nil, reader)
	tray:SetPoint("BOTTOMLEFT", 9, 40)
	tray:SetPoint("BOTTOMRIGHT", -8, 40)
	reader.tray = tray
	body:SetPoint("BOTTOMRIGHT", tray, "TOPRIGHT", -2, 8)
	reader.summary = tray:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	reader.summary:SetPoint("TOPLEFT", 2, -2)
	reader.summary:SetPoint("TOPRIGHT", -3, -2)
	reader.summary:SetJustifyH("LEFT")
	reader.slots = {}
	for index = 1, (ATTACHMENTS_MAX_RECEIVE or 16) + 2 do
		local slot = CreateFrame("Button", nil, tray)
		slot:SetSize(36, 36)
		slot:SetPoint("TOPLEFT", 2 + (index - 1) % 6 * 42, -20 - math.floor((index - 1) / 6) * 41)
		slot:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
		slot.icon = slot:CreateTexture(nil, "ARTWORK")
		slot.icon:SetAllPoints()
		slot.border = slot:CreateTexture(nil, "OVERLAY")
		slot.border:SetTexture("Interface\\Common\\WhiteIconFrame")
		slot.border:SetAllPoints()
		slot.count = slot:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
		slot.count:SetPoint("BOTTOMRIGHT", -2, 1)
		slot:SetScript("OnClick", function(self)
			if not self.native or not reader.mailID or reader.mailID ~= InboxFrame.openMailID then return end
			local label, link = ReaderAttachment(self.native, reader.mailID, reader.money)
			if not label or link ~= self.link then return end
			ClickReaderAction(reader, self.native)
		end)
		slot:SetScript("OnEnter", function(self)
			if not GameTooltip then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			if self.link then GameTooltip:SetHyperlink(self.link) else GameTooltip:SetText(self.label) end
			GameTooltip:Show()
		end)
		slot:SetScript("OnLeave", function(self)
			if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
		end)
		reader.slots[index] = slot
	end
	local close = Button(reader, CLOSE or "Close", 62, function()
		if HideUIPanel then HideUIPanel(OpenMailFrame) end
	end)
	close:SetPoint("BOTTOMRIGHT", -8, 8)
	reader.actions = {}
	local previous = close
	for index, action in ipairs({
		{ DELETE or "Delete", "DeleteButton", "OpenMailDeleteButton" },
		{ REPLY_MESSAGE or "Reply", "ReplyButton", "OpenMailReplyButton" },
		{ "Forward", "ForwardButton", "FluxMailForwardTextButton" },
		{ L.report, "ReportSpamButton", "OpenMailReportSpamButton" },
	}) do
		local button = Button(reader, action[1], 61, function()
			ClickReaderAction(reader, ReaderNativeButton(action[2], action[3]))
		end)
		if index == 4 then button:SetPoint("TOPRIGHT", -8, -4)
		else
			button:SetPoint("RIGHT", previous, "LEFT", -3, 0)
			previous = button
		end
		reader.actions[index] = {button = button, field = action[2], global = action[3]}
	end
	panel.reader = reader
	return reader
end

local function RefreshReader(reader)
	local id = InboxFrame.openMailID
	if issecretvalue and issecretvalue(id) then return false end
	local sender, subject, money, cod = ReaderHeader(id)
	if issecretvalue and (issecretvalue(sender) or issecretvalue(subject)
		or issecretvalue(money) or issecretvalue(cod)) then return false end
	reader.mailID, reader.sender, reader.subject, reader.money = id, sender, subject, money
	reader.subjectText:SetText(subject or "")
	reader.senderText:SetText(sender and L.fromSender:format(sender) or "")
	local attachments = {}
	if sender then
		if type(OpenMailFrame.activeAttachmentButtons) ~= "table" then return false end
		attachments = OpenMailFrame.activeAttachmentButtons
	end
	local visible = 0
	-- The native list can still contain buttons for attachments that have just been collected.
	for _, native in ipairs(attachments) do
		local label, link, texture, count, quality = ReaderAttachment(native, id, money)
		if label then
			visible = visible + 1
			local slot = reader.slots[visible]
			if not slot then return false end
			if (slot.native ~= native or slot.link ~= link) and GameTooltip and GameTooltip:IsOwned(slot) then GameTooltip:Hide() end
			slot.native, slot.link, slot.label = native, link, label
			slot.icon:SetTexture(texture or 134400)
			slot.count:SetText(count and count > 1 and count or "")
			local r, g, b = 0.45, 0.36, 0.24
			if quality and GetItemQualityColor then r, g, b = GetItemQualityColor(quality) end
			slot.border:SetVertexColor(r, g, b)
			slot:Show()
		end
	end
	for index = visible + 1, #reader.slots do
		local slot = reader.slots[index]
		if slot.native and GameTooltip and GameTooltip:IsOwned(slot) then GameTooltip:Hide() end
		slot.native, slot.link, slot.label = nil, nil, nil
		slot:Hide()
	end
	local label = visible > 0 and L.attachmentCount:format(visible) or L.noAttachments
	if cod and cod > 0 then
		label = label .. " · " .. L.cod .. " " .. (GetCoinTextureString and GetCoinTextureString(cod) or cod)
	elseif money and money > 0 then
		label = label .. " · " .. L.attachedMoney .. " " .. (GetCoinTextureString and GetCoinTextureString(money) or money)
	end
	reader.summary:SetText(label)
	reader.tray:SetHeight(22 + math.ceil(visible / 6) * 41)
	for _, action in ipairs(reader.actions) do
		local native = ReaderNativeButton(action.field, action.global)
		local visible = native and (not native.IsShown or native:IsShown())
		action.button:SetShown(not not visible)
		if visible then
			action.button:SetEnabled(not native.IsEnabled or native:IsEnabled())
			if action.field == "DeleteButton" and native.GetText then action.button:SetText(native:GetText()) end
		end
	end
	return true
end

local function ReaderCanEmbed(frame)
	return frame and not (InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled())
		and not (frame.IsForbidden and frame:IsForbidden() or frame.IsProtected and frame:IsProtected())
end

local function ReaderNeedsRefresh()
	local frame = OpenMailFrame
	return mailboxOpen and not nativeInbox and frame and frame:IsShown() and (envelopeLayout or ReaderCanEmbed(frame))
end

local function ScheduleReaderRefresh()
	if readerRefreshScheduled or not ReaderNeedsRefresh() then return end
	readerRefreshScheduled = true
	Flux.Timer.After(0, function()
		readerRefreshScheduled = nil
		if ReaderNeedsRefresh() then SyncView() end
	end)
end

local function RestoreEnvelope()
	local saved = envelopeLayout
	if not saved then return end
	envelopeLayout = nil
	local frame = OpenMailFrame
	panel.reader:Hide()
	local scroll = OpenMailScrollFrame
	scroll:SetParent(saved.scrollParent)
	scroll:SetScale(saved.scrollScale)
	scroll:SetFrameLevel(saved.scrollLevel)
	RestorePoints(scroll, saved.scrollPoints)
	frame:SetParent(saved.parent)
	frame:SetAlpha(saved.alpha)
	frame:SetScale(saved.scale)
	frame:SetFrameLevel(saved.level)
	RestorePoints(frame, saved.points)
end

local function PlaceEnvelope()
	local frame = OpenMailFrame
	local scroll = OpenMailScrollFrame
	if not (ReaderCanEmbed(frame) and scroll and scroll.GetScale and scroll.SetScale and frame.GetScale and frame.SetScale
		and InboxFrame:IsShown()) then return false end
	local reader = panel.reader or BuildReader()
	if not RefreshReader(reader) then return false end
	local width, height = frame:GetSize()
	if width <= 0 or height <= 0 then return false end
	local saved = envelopeLayout
	local top = 56
	local scale = math.min(saved and saved.scale or frame:GetScale(), (EXTRA_WIDTH - 18) / width,
		(MailFrame:GetHeight() - top - FOOTER_HEIGHT - 6) / height)
	if scale <= 0 then return false end
	if not saved then
		saved = {parent = frame:GetParent(), alpha = frame:GetAlpha(), scale = frame:GetScale(), level = frame:GetFrameLevel(),
			points = SavePoints(frame), scrollParent = scroll:GetParent(), scrollLevel = scroll:GetFrameLevel(),
			scrollPoints = SavePoints(scroll), scrollScale = scroll:GetScale()}
		envelopeLayout = saved
		frame:SetParent(MailFrame)
		frame:SetFrameLevel(panel:GetFrameLevel() - 1)
		frame:SetAlpha(0)
		scroll:SetParent(reader.body)
		scroll:SetFrameLevel(reader:GetFrameLevel() + 1)
		-- Let the letter keep its full native layout, including invoice columns
		-- and the outside scrollbar. Fit that complete surface into the body.
		local bodyWidth = math.max(316, scroll:GetWidth() + 18)
		scroll:SetScale(math.min(saved.scrollScale, (EXTRA_WIDTH - 44) / bodyWidth))
		scroll:ClearAllPoints()
		scroll:SetPoint("TOPLEFT", reader.body, "TOPLEFT")
		scroll:SetPoint("BOTTOMLEFT", reader.body, "BOTTOMLEFT")
	end
	if frame:GetScale() ~= scale then frame:SetScale(scale) end
	local x, y = (layout.width + 10) / scale, -top / scale
	local point, relative, anchor, oldX, oldY = frame:GetPoint()
	if point ~= "TOPLEFT" or relative ~= MailFrame or anchor ~= "TOPLEFT" or oldX ~= x or oldY ~= y
		or frame:GetNumPoints() ~= 1 then
		frame:ClearAllPoints()
		frame:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", x, y)
	end
	reader:Show()
	return true
end

local function FixedBounds(frame, width, height, extraHeight)
	local points = SavePoints(frame)
	if not points or #points == 0 then return end
	local function offset(get)
		local first, second = frame[get](frame), MailFrame[get](MailFrame)
		return first and second and first - second or 0
	end
	local x, y = offset("GetLeft"), offset("GetTop")
	local w, h = frame:GetWidth(), frame:GetHeight()
	frame:ClearAllPoints()
	frame:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", x, y)
	frame:SetPoint("BOTTOMRIGHT", MailFrame, "TOPLEFT", x + (w > 0 and w or width), y - (h > 0 and h or height) - (extraHeight or 0))
	return points
end

local function FitComposerBody()
	local scroll, child = SendMailScrollFrame, SendMailScrollChildFrame
	local upper, lower = SendMailHorizontalBarLeft2, SendMailHorizontalBarLeft
	if not (layout and scroll and child and upper and lower and SendStationeryBackgroundLeft
		and SendStationeryBackgroundRight and SendMailFrame.GetBottom and scroll.GetTop) then return end
	local bottom, top = SendMailFrame:GetBottom(), scroll:GetTop()
	if not (bottom and top) then return end
	local divider = ATTACHMENT_BOTTOM + ATTACHMENT_ROWS * ATTACHMENT_STEP + 12
	local height = math.min(256, top - bottom - divider)
	if height <= 0 then return end
	if not layout.bodyHeight then
		layout.bodyHeight, layout.bodyChildHeight = scroll:GetHeight(), child:GetHeight()
		layout.upperBarPoints = SavePoints(upper)
		layout.stationery = {}
		for _, texture in ipairs({ SendStationeryBackgroundLeft, SendStationeryBackgroundRight }) do
			layout.stationery[texture] = { height = texture:GetHeight(), coords = { texture:GetTexCoord() } }
		end
	end
	if scroll:GetHeight() ~= height then
		scroll:SetHeight(height)
		child:SetHeight(height)
		for _, texture in ipairs({ SendStationeryBackgroundLeft, SendStationeryBackgroundRight }) do
			texture:SetHeight(height)
			texture:SetTexCoord(0, 1, 0, height / 256)
		end
	end
	local function PlaceDivider(region, desiredY)
		local point, relative, anchor, x, y = region:GetPoint()
		if point ~= "TOPLEFT" or relative ~= SendMailFrame or anchor ~= "BOTTOMLEFT" or x ~= 2 or y ~= desiredY then
			region:SetPoint("TOPLEFT", SendMailFrame, "BOTTOMLEFT", 2, desiredY)
		end
	end
	PlaceDivider(upper, divider + 3)
	PlaceDivider(lower, ATTACHMENT_BOTTOM)
end

local function SetExpanded(show)
	if show then
		if layout then return true end
		if not SendMailFrame or SendMailFrame.IsForbidden and SendMailFrame:IsForbidden() then return false end
		local width, height = MailFrame:GetSize()
		if width <= 0 or height <= 0 then return false end
		local points = FixedBounds(SendMailFrame, width, height, SEND_DEPTH)
		if not points then return false end
		local inboxPoints = FixedBounds(InboxFrame, width, height)
		layout = { width = width, height = height, points = points, inboxPoints = inboxPoints, slots = {},
			preferredScale = MailFrame:GetScale() }
		local name, postage = SendMailNameEditBox, SendMailCostMoneyFrame
		layout.namePoints, layout.postagePoints = SavePoints(name), SavePoints(postage)
		layout.lowerBarPoints = SavePoints(SendMailHorizontalBarLeft)
		if layout.namePoints then
			local top, frameTop = name:GetTop(), MailFrame:GetTop()
			name:ClearAllPoints()
			name:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", 86, top and frameTop and top - frameTop or -30)
		end
		if layout.namePoints and layout.postagePoints then
			local top, frameTop = postage:GetTop(), MailFrame:GetTop()
			postage:ClearAllPoints()
			postage:SetPoint("TOPRIGHT", MailFrame, "TOPLEFT", width - 10, top and frameTop and top - frameTop or -34)
		end
		for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
			local button = _G["SendMailAttachment" .. slot]
			if button and button.GetAlpha and button.SetAlpha then
				local state = { alpha = button:GetAlpha(), mouse = button.IsMouseEnabled and button:IsMouseEnabled() }
				layout.slots[button] = state
				button:SetAlpha(0)
				if state.mouse then button:EnableMouse(false) end
			end
		end
		MailFrame:SetSize(width + EXTRA_WIDTH, height + EXTRA_HEIGHT)
		return true, ReserveExpansionWidth(true)
	end
	if not layout then
		if pendingNativeScale then RestoreNativeScale() end
		return
	end
	local saved = layout
	layout = nil
	MailFrame:SetSize(saved.width, saved.height)
	RestorePoints(SendMailFrame, saved.points)
	RestorePoints(InboxFrame, saved.inboxPoints)
	RestorePoints(SendMailNameEditBox, saved.namePoints)
	RestorePoints(SendMailCostMoneyFrame, saved.postagePoints)
	RestorePoints(SendMailHorizontalBarLeft2, saved.upperBarPoints)
	RestorePoints(SendMailHorizontalBarLeft, saved.lowerBarPoints)
	if saved.bodyHeight then
		SendMailScrollFrame:SetHeight(saved.bodyHeight)
		SendMailScrollChildFrame:SetHeight(saved.bodyChildHeight)
		for texture, state in pairs(saved.stationery) do
			texture:SetHeight(state.height)
			texture:SetTexCoord((unpack or table.unpack)(state.coords))
		end
	end
	for button, state in pairs(saved.slots) do
		if button:GetAlpha() == 0 then button:SetAlpha(state.alpha) end
		if state.mouse and not button:IsMouseEnabled() then button:EnableMouse(true) end
	end
	if saved.fittedScale then pendingNativeScale = { fitted = saved.fittedScale, preferred = saved.preferredScale } end
	RestoreNativeScale(ReserveExpansionWidth(false))
	Flux.Timer.After(0, function()
		if not mailboxOpen or layout or not MailFrame:IsShown() then return end
		-- The native send updater computes attachment spacing from the restored frame width.
		if SendMailFrame:IsShown() and SendMailFrame_Update then
			SendMailFrame_Update()
		elseif InboxFrame:IsShown() then
			if InboxFrame.Update then InboxFrame:Update()
			elseif InboxFrame_Update then InboxFrame_Update() end
		end
	end)
end

PlaceContents = function()
	if not layout or not panel then return end
	panel:ClearAllPoints()
	local sending = SendMailFrame:IsShown()
	local left, top = layout.width + 2, sending and -83 or -53
	panel:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", left, top)
	panel:SetPoint("BOTTOMRIGHT", MailFrame, "BOTTOMRIGHT", -5, FOOTER_HEIGHT)
	for _, key in ipairs({ "inventory", "storage" }) do
		local filters = panel.pages[key].filterHeader
		filters:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", left + 8, -25)
	end
	panel.headerShield:Hide()
	if sending then
		FitComposerBody()
		return
	end
	local width = MailFrame:GetWidth() - left - 25
	local height = MailFrame:GetHeight() + top - 156
	if panel.parchmentWidth == width and panel.parchmentHeight == height then return end
	panel.parchmentWidth, panel.parchmentHeight = width, height
	local tileWidth, startX, startY = 300, 0.035, 0.035
	local count = math.ceil(width / tileWidth)
	for index = 1, count do
		local tile = panel.parchmentTiles[index]
		if not tile then
			tile = panel.parchment:CreateTexture(nil, "BACKGROUND")
			tile:SetTexture("Interface\\MailFrame\\UI-MailFrameBG")
			tile:SetPoint("TOPLEFT", (index - 1) * tileWidth, 0)
			panel.parchmentTiles[index] = tile
		end
		local visibleWidth = math.min(tileWidth, width - (index - 1) * tileWidth)
		local x0, x1 = startX, startX + visibleWidth / 512
		if index % 2 == 0 then x0, x1 = startX + tileWidth / 512, startX + (tileWidth - visibleWidth) / 512 end
		tile:SetSize(visibleWidth, math.min(height, 350))
		tile:SetTexCoord(x0, x1, startY, startY + math.min(height, 350) / 512)
		tile:Show()
	end
	for index = count + 1, #panel.parchmentTiles do panel.parchmentTiles[index]:Hide() end
end

local function TrackExternalOwnership()
	if not mailboxOpen or not Mail.HasExternalMailboxOwner then return end
	local active = Mail.HasExternalMailboxOwner()
	if active ~= nil and not externalOwnerTicker and Flux.Timer.NewTicker then
		externalOwnerTicker = Flux.Timer.NewTicker(0.20, function()
			if not mailboxOpen then return end
			local current = Mail.HasExternalMailboxOwner() == true
			if current ~= externalOwner then SyncView() end
		end)
	end
	active = active == true
	if active ~= externalOwner then
		externalOwner = active
		if active then
			-- The expanded panel already suspends its sender when hidden.
			if not panel or not panel:IsShown() or InCombatLockdown and InCombatLockdown() then SuspendOutgoing() end
		elseif Flux.MailStorage and Flux.MailStorage.WakeSupplyCollection then
			Flux.MailStorage.WakeSupplyCollection()
		end
		if Mail.RefreshOpenAllControls then Mail.RefreshOpenAllControls() end
	end
	return active
end

local function MailboxViewportScaleLimit()
	if not (UIParent and UIParent.GetSize and UIParent.GetEffectiveScale and MailFrame.GetEffectiveScale) then return end
	local screenWidth, screenHeight = UIParent:GetSize()
	local parentScale, mailScale = UIParent:GetEffectiveScale(), MailFrame:GetEffectiveScale()
	if not (ViewportNumber(screenWidth) and screenWidth > 0 and ViewportNumber(screenHeight) and screenHeight > 0
		and ViewportNumber(parentScale) and parentScale > 0 and ViewportNumber(mailScale) and mailScale > 0) then return end

	local width, height
	if layout then width, height = layout.width, layout.height else width, height = MailFrame:GetSize() end
	local scale = MailFrame:GetScale()
	if not (ViewportNumber(width) and width > 0 and ViewportNumber(height) and height > 0
		and ViewportNumber(scale) and scale > 0) then return end
	local ratio = parentScale / mailScale
	local roomWidth, roomHeight = screenWidth * ratio, screenHeight * ratio
	local left, top = MailFrame:GetLeft(), MailFrame:GetTop()
	local screenLeft, screenBottom = UIParent:GetLeft(), UIParent:GetBottom()
	if ViewportNumber(left) and ViewportNumber(screenLeft) then
		roomWidth = roomWidth - math.max(0, left - screenLeft * ratio)
	end
	if ViewportNumber(top) and ViewportNumber(screenBottom) and top > screenBottom * ratio then
		roomHeight = math.min(roomHeight, top - screenBottom * ratio)
	end
	-- Native bottom tabs extend below MailFrame.
	return scale * math.min(roomWidth / (width + EXTRA_WIDTH + 8), roomHeight / (height + EXTRA_HEIGHT + FOOTER_HEIGHT))
end

local function FittedMailboxScale()
	local current = MailFrame:GetScale()
	if not ViewportNumber(current) or current <= 0 then return end
	if layout and not SameScale(layout.fittedScale, current) then
		layout.preferredScale, layout.fittedScale = current, nil
	end
	local limit = MailboxViewportScaleLimit()
	if not limit then return end
	local preferred = layout and layout.preferredScale or current
	if limit >= preferred then return preferred end
	if limit < math.min(preferred, COMPACT_MIN_SCALE) then return false end
	return math.floor(limit * 1000) / 1000
end

local function FitExpandedMailbox(scale, widthChanged)
	local active = layout
	local function ApplyScale(target, changed)
		local previous = active.fittedScale
		if target then active.fittedScale = not SameScale(target, active.preferredScale) and target or nil end
		local applied = ApplyMailboxGeometry(target, changed)
		if layout ~= active then return false end
		if not applied and SameScale(previous, MailFrame:GetScale()) then active.fittedScale = previous end
		return applied
	end
	if not ApplyScale(scale, widthChanged) then return false end
	-- Reservation can move a native panel to a different anchor. Fit again
	-- from its new position before showing either child page.
	local refit = FittedMailboxScale()
	if refit == false then return false end
	if refit and refit < MailFrame:GetScale() - 0.0001 then
		if not ApplyScale(refit) then return false end
		local limit = MailboxViewportScaleLimit()
		if limit and refit > limit + 0.0001 then return false end
	end
	return true
end

SyncView = function()
	if not mailboxOpen or not launcher or not MailFrame:IsShown() then return end
	local foreign = TrackExternalOwnership()
	if InCombatLockdown and InCombatLockdown() then return end
	local restorePending = pendingNativeScale and not RestoreNativeScale()
	if not mailboxOpen then return end
	local scale
	if not foreign and not nativeInbox then
		if restorePending then scale = false else scale = FittedMailboxScale() end
	end
	viewportLimited = scale == false
	local reading = OpenMailFrame and OpenMailFrame:IsShown()
	if foreign or nativeInbox or viewportLimited or not reading then RestoreEnvelope() end
	local showFlux
	if not foreign and not nativeInbox and not viewportLimited then
		local widthChanged
		showFlux, widthChanged = SetExpanded(true)
		if showFlux then
			local active = layout
			local fitted = FitExpandedMailbox(scale, widthChanged)
			if not mailboxOpen or layout ~= active then return end
			if not fitted then viewportLimited, showFlux = true, false end
		end
	end
	if showFlux and not panel then Build() end
	if showFlux and reading and not PlaceEnvelope() then showFlux = false end
	if showFlux then
		launcher:Hide()
		PlaceContents()
		panel:Show()
		panel.nav:Show()
		local settings = _G.FluxMailSettingsButton
		panel.nativeToggle:ClearAllPoints()
		if settings then
			panel.nativeToggle:SetPoint("RIGHT", settings, "LEFT", -6, 0)
		else
			panel.nativeToggle:SetPoint("TOPRIGHT", MailFrame, "TOPRIGHT", -42, -1)
		end
		panel.nativeToggle:Show()
		WatchInbox()
		Render()
	else
		RestoreEnvelope()
		if panel and panel:IsShown() then panel:Hide()
		elseif panel then panel.pages.send:ShowAttachmentStrip(false) end
		SetExpanded(false)
		if mailboxOpen then launcher:SetShown(not foreign and not viewportLimited) end
	end
end

if Flux.MailStorage and Flux.MailStorage.RegisterMailboxPage then
	Flux.MailStorage.RegisterMailboxPage(function()
		if not mailboxOpen or viewportLimited or not HasMailStorage() then return false end
		if Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner() then return false end
		if OpenMailFrame and OpenMailFrame:IsShown() and HideUIPanel then HideUIPanel(OpenMailFrame) end
		SetNative(false)
		if not panel or not panel:IsShown() then return false end
		SelectView("storage")
		return true
	end)
end

local mailboxSyncQueued
local function QueueMailboxSync()
	if not mailboxOpen or mailboxSyncQueued or changingGeometry then return end
	mailboxSyncQueued = true
	Flux.Timer.After(0, function()
		mailboxSyncQueued = nil
		SyncView()
	end)
end

Inbox.RegisterMailboxEvents(function()
	if not mailboxOpen then
		mailboxOpen = true
		externalOwner = false
		nativeInbox = Mail.GetSetting and Mail.GetSetting("InboxView", "UseNative") == true or false
	end
	if not launcher and MailFrame and InboxFrame and Inbox.IsAvailable() then
		launcher = Button(MailFrame, L.returnToFlux, 132, ReturnToFluxMail)
		launcher:SetPoint("TOPLEFT", MailFrame, "TOPRIGHT", 8, -3)
		launcher:SetClampedToScreen(true)
		launcher:SetFrameStrata("DIALOG")
		launcher:SetFrameLevel(MailFrame:GetFrameLevel() + 21)
		launcher:Hide()
		InboxFrame:HookScript("OnShow", function()
			local wasExpanded = not nativeInbox
			Flux.Timer.After(0, function()
				if wasExpanded and mailboxOpen and not nativeInbox and panel and view ~= "inbox"
					and InboxFrame:IsShown() then SelectView("inbox") end
				SyncView()
			end)
		end)
		if SendMailFrame and SendMailFrame.HookScript then
			SendMailFrame:HookScript("OnHide", SuspendOutgoing)
			SendMailFrame:HookScript("OnShow", function()
				if nativeInbox then return end
				Flux.Timer.After(0, function()
					if mailboxOpen and not nativeInbox and panel and SendMailFrame:IsShown() then
						if view ~= "send" and view ~= "logistics" then SelectView("send") end
						if viewportLimited then panel.pages.send:ShowAttachmentStrip(false) end
					end
				end)
			end)
		end
		if OpenMailFrame then
			OpenMailFrame:HookScript("OnShow", SyncView)
			OpenMailFrame:HookScript("OnHide", function() Flux.Timer.After(0, SyncView) end)
			if hooksecurefunc then
				if type(OpenMailFrame.Update) == "function" then
					hooksecurefunc(OpenMailFrame, "Update", ScheduleReaderRefresh)
				elseif type(OpenMail_Update) == "function" then
					hooksecurefunc("OpenMail_Update", ScheduleReaderRefresh)
				end
			end
		end
		if hooksecurefunc and type(MailFrame.SetScale) == "function" then
			hooksecurefunc(MailFrame, "SetScale", QueueMailboxSync)
			hooksecurefunc(MailFrame, "SetPoint", QueueMailboxSync)
		end
	end
	QueueMailboxSync()
end, function()
	if not mailboxOpen then return end
	mailboxOpen, viewportLimited = nil, nil
	if externalOwnerTicker then externalOwnerTicker:Cancel(); externalOwnerTicker = nil end
	externalOwner = nil
	if launcher then launcher:Hide() end
	if panel and panel:IsShown() then panel:Hide()
	elseif panel then panel.pages.send:ShowAttachmentStrip(false) end
	if not (InCombatLockdown and InCombatLockdown()) then
		RestoreEnvelope()
		SetExpanded(false)
	end
end)
Flux.Events.Register("DISPLAY_SIZE_CHANGED", QueueMailboxSync)
Flux.Events.Register("UI_SCALE_CHANGED", QueueMailboxSync)
Flux.Events.Register("ADDON_LOADED", function(_, addon)
	if addon == "TradeSkillMaster" and mailboxOpen then SyncView() end
end)
Flux.Events.Register("PLAYER_REGEN_ENABLED", function()
	if mailboxOpen then SyncView() else RestoreEnvelope(); SetExpanded(false) end
end)

local logisticsRefreshQueued
function Mail.NotifyLogisticsOrdersChanged()
	if not mailboxOpen or not panel or not panel:IsShown()
		or (view ~= "transfers" and view ~= "logistics") or logisticsRefreshQueued then return end
	logisticsRefreshQueued = true
	Flux.Timer.After(0, function()
		logisticsRefreshQueued = nil
		if not mailboxOpen or not panel:IsShown() or (view ~= "transfers" and view ~= "logistics") then return end
		local page = panel.pages[view]
		if page:IsShown() then page:Refresh() end
	end)
end

local function RefreshDraft()
	if viewportLimited and panel and not (InCombatLockdown and InCombatLockdown()) then
		panel.pages.send:ShowAttachmentStrip(false)
		return
	end
	if not Mail.IsExpandedSendActive() then return end
	FitComposerBody()
	if not queueRenderScheduled then
		queueRenderScheduled = true
		Flux.Timer.After(0, function()
			queueRenderScheduled = nil
			if Mail.IsExpandedSendActive() then
				panel.pages.send:ConfirmAttachmentRemoval()
				panel.pages.send:RefreshQueue()
				if view == "transfers" then panel.pages.transfers:Refresh() end
				if Mail.RefreshOutgoingBags then Mail.RefreshOutgoingBags() end
			end
		end)
	end
end
Flux.Events.Register("MAIL_SEND_INFO_UPDATE", RefreshDraft)
Flux.Events.Register("MAIL_SEND_SUCCESS", function()
	CancelAttachmentRemoval()
	RefreshDraft()
end)
Flux.Events.Register("MAIL_FAILED", CancelAttachmentRemoval)
Flux.Events.Register("PLAYER_MONEY", function()
	if Mail.IsExpandedSendActive() then panel.pages.send:RefreshPostageColor() end
end)
Flux.Events.Register("MAIL_INBOX_UPDATE", ScheduleReaderRefresh)
if hooksecurefunc and type(SendMailFrame_Update) == "function" then
	hooksecurefunc("SendMailFrame_Update", RefreshDraft)
end
Flux.Events.Register("BAG_UPDATE_DELAYED", function()
	if panel and panel:IsShown() and view == "send" then panel.pages.send:RefreshQueue(true) end
end)
if ns.MailStorageContext and ns.MailStorageContext.On then
	ns.MailStorageContext:On("MAIL_STORAGE_CHANGED", function()
		if mailboxOpen and panel and panel:IsShown() and panel.hasStorage ~= HasMailStorage() then
			Render()
		end
	end)
	ns.MailStorageContext:On("ACCOUNT_STORAGE_TRANSFER_CHANGED", function()
		if panel and panel:IsShown() then
			if view == "send" then panel.pages.send:RefreshQueue()
			elseif view == "transfers" then panel.pages.transfers:Refresh()
			elseif view == "history" then panel.pages.history:Refresh() end
		end
	end)
end
