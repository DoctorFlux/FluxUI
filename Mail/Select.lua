-- Select visible inbox rows and take only their money/attachments, one server action at a time.
local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail or {}
Flux.Mail = Mail

local selected, checks = {}, {}
local lastCheck
local takeButton, returnButton, worker
local opened = false
local run = 0
local pendingWakes = {}
local lastPickup, lastPickupJob
local Step, Schedule
local MAX_WAIT = 8
local originalFirstPoint, originalWidths, originalExpiry = nil, {}, {}

local function Option(group, key, fallback)
	if group == "Restock" and (key == "KeepFreeSpace" or key == "SpamChat") then group = "OpenAll" end
	local value = Mail.GetSetting and Mail.GetSetting(group, key)
	return value == nil and fallback or value
end

local function OpenSpeed()
	local speed = tonumber(Mail.GetSetting and Mail.GetSetting("OpenSpeed"))
	return speed and speed >= 0 and speed < math.huge and speed or 0
end

function Mail.NotePickup(job)
	lastPickup, lastPickupJob = GetTime and GetTime() or 0, job
end

function Mail.GetPickupDelay()
	return lastPickup and math.max(0, lastPickup + OpenSpeed() - (GetTime and GetTime() or 0)) or 0
end

local function Header(index, readExpiry)
	if not GetInboxHeaderInfo then return nil end
	local _, _, sender, subject, money, cod, days, items, _, returned, _, _, isGM = GetInboxHeaderInfo(index)
	if issecretvalue and (issecretvalue(sender) or issecretvalue(subject) or issecretvalue(money)
		or issecretvalue(cod) or issecretvalue(items) or issecretvalue(returned) or issecretvalue(isGM)) then return nil, true end
	if not sender then return nil, subject ~= nil end
	if Mail.IsStorageMail and Mail.IsStorageMail(index, subject, sender, money, cod, returned, isGM) then return nil end
	local daysLeft
	if readExpiry and not (issecretvalue and issecretvalue(days)) and type(days) == "number" then daysLeft = days end
	return { sender = sender or "", subject = subject or "", money = tonumber(money) or 0,
		cod = tonumber(cod) or 0, items = tonumber(items) or 0, gm = isGM == true, daysLeft = daysLeft }
end

local function InboxCounts()
	if not GetInboxNumItems then return end
	local shown, total = GetInboxNumItems()
	if issecretvalue and (issecretvalue(shown) or issecretvalue(total)) or type(shown) ~= "number" then return end
	return shown, type(total) == "number" and total or shown
end

local function InboxAttachment(index, slot)
	local name, itemID, _, count, _, _, isCurrency = GetInboxItem(index, slot)
	if issecretvalue and (issecretvalue(name) or issecretvalue(itemID) or issecretvalue(count)
		or issecretvalue(isCurrency)) then return nil, nil, nil, nil, true end
	return name, itemID, count, isCurrency
end

local function JobEnabled(job)
	if job.unfilteredOpenAll then return Mail.IsOpenAllAvailable and Mail.IsOpenAllAvailable() end
	return not Mail.IsEnabled or Mail.IsEnabled(job.group)
end

local function Same(a, b)
	return a and b and a.sender == b.sender and a.subject == b.subject and a.cod == b.cod
end

local function Notice(message)
	if Mail.Print then Mail.Print(message); return end
	if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
		DEFAULT_CHAT_FRAME:AddMessage("|cff70d7ffFlux Mail:|r " .. message)
	end
end

local function RefreshRows()
	if not InboxFrame then return end
	local page = tonumber(InboxFrame.pageNum) or 1
	local count = InboxCounts() or 0
	for row = 1, #checks do
		local checkbox = checks[row]
		local nativeButton = _G["MailItem" .. row .. "Button"]
		local index
		if nativeButton then
			if nativeButton:IsShown() then index = nativeButton.index end
		else
			index = (page - 1) * (INBOXITEMS_TO_DISPLAY or 7) + row
		end
		local h = index and index <= count and Header(index) or nil
		checkbox.mailIndex = index
		checkbox:SetShown(h ~= nil and (not Mail.IsEnabled or Mail.IsEnabled("Select")))
		local old = selected[index]
		if old and not Same(old, h) then selected[index] = nil end
		if h then
			checkbox:SetChecked(selected[index] ~= nil)
			if checkbox.indexText then checkbox.indexText:SetText(index) end
		end
	end
	if takeButton then
		local visible = not Mail.IsEnabled or Mail.IsEnabled("Select")
		takeButton:SetShown(visible)
		if returnButton then returnButton:SetShown(visible) end
		local n = 0
		for _ in pairs(selected) do n = n + 1 end
		takeButton:SetText(worker and "In Progress" or "Open")
		takeButton:SetEnabled(opened and (worker ~= nil or n > 0))
		if returnButton then
			returnButton:SetText(worker and "In Progress" or "Return")
			returnButton:SetEnabled(opened and worker == nil and n > 0)
		end
	end
end

_G.FluxUI_RefreshMailSelectionRows = RefreshRows

local function ApplyLayout()
	if not InboxFrame or not originalFirstPoint then return end
	local enabled = not Mail.IsEnabled or Mail.IsEnabled("Select")
	local first = _G.MailItem1
	if first then
		first:ClearAllPoints()
		if enabled then first:SetPoint("TOPLEFT", InboxFrame, "TOPLEFT", 29, -68)
		else first:SetPoint(unpack(originalFirstPoint)) end
	end
	for i = 1, #originalWidths do
		local row = _G["MailItem" .. i]
		if row then row:SetWidth(enabled and 280 or originalWidths[i]) end
		local expiry = _G["MailItem" .. i .. "ExpireTime"]
		if expiry and originalExpiry[i] then
			expiry:ClearAllPoints()
			if enabled then expiry:SetPoint("TOPRIGHT", row, "TOPRIGHT", 10, -4)
			else expiry:SetPoint(unpack(originalExpiry[i])) end
		end
	end
end

local function ReportSelection(job, state, message)
	if job and job.onProgress then job.onProgress(state, job.completed, job.total, message) end
end

local function CollectionJournal(create)
	local store = Flux.Inventory and Flux.Inventory.Store
	local key = UnitGUID and UnitGUID("player")
	if issecretvalue and issecretvalue(key) or type(key) ~= "string" or key == "" then return end
	local db = store and store.GetSyncDB and store.GetSyncDB()
	if not db then return end
	if db.MailCollectionJournal == nil and create then db.MailCollectionJournal = { version = 1, pending = {} } end
	local journal = db.MailCollectionJournal
	if type(journal) == "table" and journal.version == 1 and type(journal.pending) == "table" then
		return journal.pending, key
	end
end

function Mail.GetUnconfirmedInboxCollection()
	if worker and worker.exact then return end
	local journal, key = CollectionJournal()
	return journal and journal[key]
end

function Mail.AcknowledgeInboxCollection(attempt)
	if not opened or not MailFrame or not MailFrame:IsShown() or not attempt or worker
		or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending() then return false end
	local journal, key = CollectionJournal()
	if not journal or journal[key] ~= attempt then return false end
	journal[key] = nil
	return true
end

local function FinishSelectionAttempt(job)
	if job.journal[job.owner] == job.pending.attempt then job.journal[job.owner] = nil end
end

local function CancelWakes()
	for key, wake in pairs(pendingWakes) do
		if wake.timer and wake.timer.Cancel then wake.timer:Cancel() end
		pendingWakes[key] = nil
	end
end

local function Stop(message, rejected)
	local stopped = worker
	local group = worker and worker.group or "Select"
	local callbacks = worker and worker.callbacks
	local pending = worker and worker.pending
	if pending and callbacks and callbacks.OnUnconfirmed and not pending.verifyReceipt and not rejected then
		callbacks.OnUnconfirmed(pending.itemID, pending.count)
	end
	if worker and lastPickupJob == worker then
		lastPickupJob = nil
		if not message or not message:find("Finished", 1, true) then lastPickup = nil end
	end
	CancelWakes()
	worker = nil
	run = run + 1
	RefreshRows()
	if Mail.OnJobStateChanged then Mail.OnJobStateChanged(false, group, message) end
	if callbacks and callbacks.OnStop then callbacks.OnStop(message) end
	ReportSelection(stopped, "done", message)
	if message and (Option(group, "SpamChat", true) or message:find("Stopped", 1, true)) then Notice(message) end
end

local RestockDelay = Mail.GetPickupDelay

if Mail.OnSettingsChanged then
	Mail.OnSettingsChanged(function(group, key)
		if worker and worker.items and (group == "OpenSpeed" or group == "Modules") and Schedule then
			Schedule(RestockDelay())
		end
		if group ~= "Modules" then return end
		if worker and not JobEnabled(worker) then
			Stop("Stopped: mail module disabled.")
		end
		if key == "Select" or key == nil then ApplyLayout(); RefreshRows() end
	end)
end

Schedule = function(delay, timeout)
	if not C_Timer or (not C_Timer.After and not C_Timer.NewTimer) then Stop("Mail timer unavailable."); return end
	if not worker then return end
	local key = timeout and "timeout" or "progress"
	local id, action = run, worker.pending
	local when = GetTime and (GetTime() + delay)
	local old = pendingWakes[key]
	if old and old.run == id and old.action == action
		and (not when or not old.when or old.when <= when) then return end
	if old and old.timer and old.timer.Cancel then old.timer:Cancel() end
	local wake = { run = id, action = action, when = when }
	pendingWakes[key] = wake
	local function Resume()
		if pendingWakes[key] ~= wake then return end
		pendingWakes[key] = nil
		-- Inbox updates can repeat, and an old action's watchdog can outlive it.
		-- Only its current action may resume at the originally requested delay.
		if worker and run == id and worker.pending == action then Step() end
	end
	if C_Timer.NewTimer then wake.timer = C_Timer.NewTimer(delay, Resume)
	else C_Timer.After(delay, Resume) end
end

local function KnownAttachment(itemID, quantity)
	return not (issecretvalue and (issecretvalue(itemID) or issecretvalue(quantity)))
		and type(itemID) == "number" and itemID > 0 and itemID % 1 == 0
		and type(quantity) == "number" and quantity > 0 and quantity % 1 == 0
end

local function InboxSlotPresent(index, slot)
	local present = HasInboxItem and HasInboxItem(index, slot)
	if not (issecretvalue and issecretvalue(present)) and type(present) == "boolean" then return present end
end

local function OpenAllSlots(index)
	if not HasInboxItem then return end
	local occupied = {}
	for slot = 1, ATTACHMENTS_MAX_RECEIVE or 12 do
		local present = InboxSlotPresent(index, slot)
		if present == nil then return end
		if present then occupied[slot] = true end
	end
	return occupied
end

local function InspectRejectedAttachments(index, occupied, rejected, confirmed)
	if not GetInboxItem then return false, 0 end
	local known, matched = 0, false
	for slot = 1, ATTACHMENTS_MAX_RECEIVE or 12 do
		if not occupied or occupied[slot] then
			local _, itemID, count, currency = InboxAttachment(index, slot)
			if currency or KnownAttachment(itemID, count) then
				known = known + 1
				if not currency and rejected[itemID] then
					if not confirmed then return true, known end
					confirmed[itemID], matched = true, true
				end
			end
		end
	end
	return matched, known
end

local function OpenAllAttachmentProgress(p)
	if not p.occupied then return end
	for slot in pairs(p.occupied) do
		if InboxSlotPresent(p.index, slot) == false then return true end
	end
end

local function FinishTrackedTake(p, paid)
	local callbacks = worker.callbacks
	worker.items[p.itemID] = math.max(0, (worker.items[p.itemID] or 0) - p.count)
	worker.pending = nil
	if callbacks.OnObservedTake then callbacks.OnObservedTake(p.itemID, p.count) end
	if not paid and callbacks.OnTaken then callbacks.OnTaken(p.itemID, p.count) end
end

local function WaitForReadableReceipt(p)
	local remaining = GetTime and MAX_WAIT - (GetTime() - p.started) or 0
	if remaining <= 0 then Stop("Stopped: mailbox data was unreadable. Check your inbox and bags.")
	else Schedule(math.min(remaining, math.max(0.25, OpenSpeed()))) end
end

local function RetryUnreadableRow(row)
	local attempts = (worker.unavailableAttempts[row.index] or 0) + 1
	worker.unavailableAttempts[row.index] = attempts
	if attempts < 20 then Schedule(math.max(0.3, OpenSpeed())); return true end
	worker.skippedUnavailable = true
end

local function ProgressPending()
	local p = worker and worker.pending
	if not p then return true end
	if p.transferReceipt and not p.transferReceipt.settled then
		if p.transferReceipt.finished or GetTime and GetTime() - p.started >= MAX_WAIT then
			Stop("Stopped: the storage transfer receipt could not be verified. Check your mailbox and bags.")
		end
		return false
	end
	local h, unreadable = Header(p.index)
	if unreadable then WaitForReadableReceipt(p); return false end
	local removedMail
	if p.inboxCount then
		local _, total = InboxCounts()
		if not total then WaitForReadableReceipt(p); return false end
		removedMail = total < p.inboxCount
		if not h and not removedMail then WaitForReadableReceipt(p); return false end
	end
	if worker.items and p.itemID then
		local callbacks = worker.callbacks
		local changedEnvelope = removedMail or not Same(h, p.header)
		if p.verifyReceipt then
			local advanced = changedEnvelope or h.items < p.header.items
			if not advanced then
				local _, id, count, _, unreadable = InboxAttachment(p.index, p.slot)
				advanced = not unreadable and KnownAttachment(id, count) and (id ~= p.itemID or count < p.count)
			end
			if advanced and p.verifyReceipt() then
				FinishTrackedTake(p)
				if changedEnvelope then Stop("Finished taking selected mail."); return false end
				return true
			end
			local remaining = GetTime and MAX_WAIT - (GetTime() - p.started) or 0
			if remaining > 0 then Schedule(remaining, true)
			else Stop("Stopped: the purchased item variant could not be verified in your bags.") end
			return false
		end
		local receiptItems = (callbacks.GetReceiptItems or callbacks.GetItems)()
		local before = p.receiptBefore or worker.items[p.itemID] or 0
		local remaining = receiptItems[p.itemID] or 0
		local paid = before >= p.count and remaining <= before - p.count
		local carried = not paid and callbacks.HasCarriedReceipt
			and (changedEnvelope or h.items < p.header.items)
			and callbacks.HasCarriedReceipt(p.itemID, p.count)
		if paid or carried then
			FinishTrackedTake(p, paid)
			if changedEnvelope then Stop("Finished taking selected mail."); return false end
			return true
		end
	end
	if removedMail or not Same(h, p.header) then
		if worker.items then
			-- A Classic auction envelope can disappear before its carried
			-- receipt arrives. Keep the one issued take until that receipt
			-- proves it, then discard the stale inbox indexes and rescan.
			if worker.callbacks.awaitReceipt and GetTime then
				local wait = MAX_WAIT - (GetTime() - p.started)
				if wait > 0 then Schedule(wait, true); return false end
			end
			Stop("Stopped: mailbox messages changed before the attachment was confirmed.")
			return false
		end
		if not p.rejectedItemID and p.observedItemID and Mail.NoteLogisticsAttachmentTaken then
			Mail.NoteLogisticsAttachmentTaken(p.observedItemID, p.count)
		end
		if removedMail and worker.page then worker.page.removed = worker.page.removed + 1 end
		selected[p.index] = nil
		worker.pending = nil
		worker.position = worker.position + 1
		return true
	end
	if p.action == "return" or p.action == "delete" then
		if GetTime and GetTime() - p.started >= MAX_WAIT then
			Stop("Stopped: the last mailbox action was not confirmed.")
		end
		return false
	end
	local rejected = p.rejectedItemID
	if rejected or p.rejectedBulkItems then
		local confirmed = worker.rejectedItems or {}
		local matched
		if rejected then confirmed[rejected], matched = true, true
		else matched = InspectRejectedAttachments(p.index, p.occupied, p.rejectedBulkItems, confirmed) end
		if matched then worker.rejectedItems, worker.skippedRejected = confirmed, true end
		if rejected then worker.pending = nil; return true end
	end
	-- A readable native slot has stronger evidence than an early header
	-- count, which can reach zero while the attachment command settles.
	local attachmentProgress = OpenAllAttachmentProgress(p)
		or not p.occupied and h.items < p.header.items
	if (p.action == "money" and h.money < p.header.money)
		or (p.action == "all" and (p.failed or attachmentProgress or h.money < p.header.money)) then
		if p.action == "all" and attachmentProgress then worker.list[worker.position].tookAttachment = true end
		worker.pending = nil
		return true
	end
	if p.action == "item" and GetInboxItem then
		local name, itemID, count, isCurrency, unreadable = InboxAttachment(p.index, p.slot)
		if unreadable and not attachmentProgress then WaitForReadableReceipt(p); return false end
		local removed
		if worker.group == "OpenAll" then
			-- A blank item cache alone is not proof of collection. The native slot can clear before its header count does.
			removed = attachmentProgress or KnownAttachment(itemID, count)
				and (p.attachmentID and itemID ~= p.attachmentID or count < p.count)
		elseif worker.items then removed = itemID ~= p.itemID or (tonumber(count) or 0) < p.count
		elseif p.observedItemID then
			removed = h.items < p.header.items or itemID ~= p.observedItemID or (tonumber(count) or 0) < p.count
		else
			removed = attachmentProgress or (not name and not isCurrency) or (tonumber(count) or 0) < p.count
		end
		if removed then
			if worker.items then FinishTrackedTake(p)
			else
				if worker.group == "OpenAll" then worker.list[worker.position].tookAttachment = true end
				worker.pending = nil
				if p.observedItemID and Mail.NoteLogisticsAttachmentTaken then
					Mail.NoteLogisticsAttachmentTaken(p.observedItemID, p.count)
				end
			end
			return true
		end
	end
	if GetTime then
		local remaining = MAX_WAIT - (GetTime() - p.started)
		if remaining <= 0 then Stop("Stopped: the last mailbox action was not confirmed. Check your bags.")
		elseif worker.items then Schedule(remaining, true)
		elseif worker.group == "OpenAll" and worker.position == #worker.list then
			Schedule(math.min(remaining, math.max(0.25, OpenSpeed())))
		end
	end
	return false
end

local function WaitForNativeCommand()
	if not (C_Mail and type(C_Mail.IsCommandPending) == "function" and C_Mail.IsCommandPending()) then
		if worker.nativeWaitStarted and not worker.pending then
			local wake = pendingWakes.timeout
			if wake and wake.action == nil then
				if wake.timer and wake.timer.Cancel then wake.timer:Cancel() end
				pendingWakes.timeout = nil
			end
		end
		worker.nativeWaitStarted = nil
		return false
	end
	local now = GetTime()
	local since = worker.pending and worker.pending.started or worker.nativeWaitStarted or now
	worker.nativeWaitStarted = since
	local remaining = MAX_WAIT - (now - since)
	if remaining <= 0 then
		Stop("Stopped: a mailbox command is still pending. Try again when it finishes.")
	else
		Schedule(math.min(0.1, remaining))
		Schedule(remaining, true)
	end
	return true
end

local function InboxTotal()
	local _, total = InboxCounts()
	return total
end

local function CollectionWallet()
	local amount = GetMoney and GetMoney()
	if not (issecretvalue and issecretvalue(amount)) and type(amount) == "number"
		and amount >= 0 and amount % 1 == 0 then return amount end
end

local function SameCollectionEnvelope(left, right)
	return left.sender == right.sender and left.subject == right.subject
		and left.cod == right.cod and left.returned == right.returned
		and left.gm == right.gm and left.kind == right.kind
end

local function UniqueCollectionEnvelope(inbox, row, total)
	local snapshot = inbox.GetSnapshot()
	if not snapshot or snapshot.total ~= total or snapshot.loaded ~= total or #snapshot.envelopes ~= total then return end
	local match
	for _, envelope in ipairs(snapshot.envelopes) do
		if SameCollectionEnvelope(envelope, row.envelope) and envelope.money == row.money
			and (envelope.items or 0) == row.count then
			if not envelope.complete then return end
			if inbox.MatchesEnvelope(envelope, row.money, row.count, row.attachments) then
				if match or envelope.index ~= row.envelope.index then return end
				match = envelope
			end
		end
	end
	if match and inbox.Verify(snapshot, match) then return total end
end

local function CollectionBagCount(link, itemID)
	local bags = Flux.Inventory and Flux.Inventory.Containers
	local container = Flux.Container
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	if not (bags and bags.GetCarriedBagIDs and container and container.GetNumSlots
		and container.GetItemInfo and transfer and transfer.Identity) then return end
	local identity = transfer.Identity(link)
	if not identity then return end
	local total = 0
	for _, bag in ipairs(bags.GetCarriedBagIDs()) do
		local slots = container.GetNumSlots(bag)
		if type(slots) ~= "number" or bag == 0 and slots == 0 then return end
		for slot = 1, slots do
			local item, empty = container.GetItemInfo(bag, slot)
			if item then
				local id = item.itemID
				if not KnownAttachment(id, 1) then return end
				if id == itemID then
					local link, count = item.hyperlink, item.stackCount
					if issecretvalue and (issecretvalue(link) or issecretvalue(count)) then return end
					local variant = transfer.Identity(link or item.link)
					count = count or item.count
					if not variant or not KnownAttachment(id, count) then return end
					if variant == identity then total = total + count end
				end
			elseif empty ~= true then
				return
			end
		end
	end
	return total
end

local function CollectionWalletMatches(attempt, money)
	if not attempt.walletBefore then return false end
	local wallet = CollectionWallet()
	return wallet and wallet == attempt.walletBefore + money
end

function Mail.ReviewInboxCollection(attempt)
	if not attempt or attempt ~= Mail.GetUnconfirmedInboxCollection() then return end
	local evidence = attempt.before
	if not evidence then return "legacy" end
	local inbox = Mail.Inbox
	local snapshot = inbox and inbox.GetSnapshot()
	local total = GetInboxNumItems and InboxTotal()
	if not opened or not snapshot or not total or snapshot.total ~= total or snapshot.loaded ~= total
		or #snapshot.envelopes ~= total
		or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending() then return "waiting" end
	local matched, remainder
	local afterMoney = attempt.slot == 0 and 0 or evidence.money
	local afterCount = evidence.count - (attempt.slot == 0 and 0 or 1)
	for _, envelope in ipairs(snapshot.envelopes) do
		if envelope.sender == attempt.sender and envelope.subject == attempt.subject
			and envelope.cod == evidence.cod and envelope.returned == evidence.returned
			and envelope.gm == evidence.gm and envelope.kind == evidence.kind then
			local money, count = envelope.money, envelope.items or 0
			local before = money == evidence.money and count == evidence.count
			local after = (afterMoney > 0 or afterCount > 0) and money == afterMoney and count == afterCount
			if (before or after) and not envelope.complete then return "waiting" end
			if before and inbox.MatchesEnvelope(envelope, money, count, evidence.attachments) then
				if matched or remainder then return "ambiguous" end
				matched = true
			elseif after and inbox.MatchesEnvelope(envelope, money, count, evidence.attachments, attempt.slot) then
				local name, itemID, quantity, currency, unreadable
				if attempt.slot > 0 then name, itemID, quantity, currency, unreadable = InboxAttachment(envelope.index, attempt.slot) end
				if unreadable then return "waiting" end
				local occupied = name or currency or type(itemID) == "number" and itemID > 0
					or type(quantity) == "number" and quantity > 0
				if not occupied then
					if matched or remainder then return "ambiguous" end
					remainder = true
				end
			end
		end
	end
	if remainder then
		if attempt.slot > 0 then return "attachment-removed" end
		return CollectionWalletMatches(attempt, evidence.money) and "money-collected" or "money-removed"
	end
	if not matched and attempt.uniqueInboxTotal and total == attempt.uniqueInboxTotal - 1 then
		if attempt.slot == 0 and CollectionWalletMatches(attempt, evidence.money) then
			return "money-collected-envelope-removed"
		elseif attempt.bagCountBefore and KnownAttachment(attempt.itemID, attempt.quantity)
			and CollectionBagCount(attempt.link, attempt.itemID) == attempt.bagCountBefore + attempt.quantity then
			return "attachment-collected-envelope-removed"
		end
	end
	return matched and "present" or "missing"
end

local function SettleSelection(job)
	local p = job.pending
	if not p then return true end
	local row = p.row
	local total = InboxTotal()
	local removed = total and total == job.inboxTotal - 1 and p.money == 0 and p.count == 0
	local matches = total == job.inboxTotal and Mail.Inbox.MatchesEnvelope(
		row.envelope, p.money, p.count, row.attachments, p.slot)
	local receipt = p.transferReceipt
	if (matches or removed and (p.succeeded or receipt and receipt.settled)) and (not receipt or receipt.settled) then
		FinishSelectionAttempt(job)
		if p.slot ~= 0 then row.attachments[p.slot] = nil end
		row.targets[p.slot] = nil
		row.money, row.count, job.inboxTotal = p.money, p.count, total
		job.pending, job.completed = nil, job.completed + 1
		if removed then job.position = job.position + 1 end
		if p.observedItemID and Mail.NoteLogisticsAttachmentTaken then
			Mail.NoteLogisticsAttachmentTaken(p.observedItemID, p.itemQuantity)
		end
		ReportSelection(job, job.paused and "paused" or "running")
		return true
	end
	if receipt and receipt.finished or total and total ~= job.inboxTotal and not removed or GetTime() - p.started >= MAX_WAIT then
		Stop("Stopped: the last collection could not be verified. Check your mailbox and bags.")
	end
	return false
end

local function PartialStackRoom(container)
	local costs, items = Flux.AcquisitionCosts, Flux.Item
	local bags = Flux.Inventory and Flux.Inventory.Containers
	local room, limits = {}, {}
	if not (bags and container and container.GetNumSlots and container.GetItemInfo
		and costs and costs.GetIdentity and items and items.GetInfo) then return room end
	for _, bag in ipairs(bags.GetCarriedBagIDs()) do
		for slot = 1, container.GetNumSlots(bag) or 0 do
			local item = container.GetItemInfo(bag, slot)
			if item and not (issecretvalue and (issecretvalue(item.isLocked) or issecretvalue(item.itemID))) and not item.isLocked then
				local link, quantity = item.hyperlink or item.link, item.stackCount or item.count
				local identity = costs.GetIdentity(link)
				if identity and KnownAttachment(item.itemID, quantity) then
					if limits[identity] == nil then
						local _, _, _, _, _, _, _, maximum = items.GetInfo(link)
						limits[identity] = not (issecretvalue and issecretvalue(maximum)) and type(maximum) == "number"
							and maximum > 1 and maximum or 0
					end
					local available = limits[identity] - quantity
					if available > 0 then room[identity] = (room[identity] or 0) + available end
				end
			end
		end
	end
	return room
end

local function FitsPartialStack(room, link, quantity)
	if issecretvalue and issecretvalue(link) then return end
	local costs = Flux.AcquisitionCosts
	local identity = link and costs and costs.GetIdentity and costs.GetIdentity(link)
	return identity and (room[identity] or 0) >= quantity
end

local function SelectionSlot(row, capacities)
	if row.targets[0] then return 0 end
	local container = Flux.Container
	local free = container and container.GetTotalFreeBagSlots
	local reserve = tonumber(Option("Select", "KeepFreeSpace", 2)) or 2
	local available = free and free()
	local hasRoom = not (issecretvalue and issecretvalue(available)) and type(available) == "number" and available > reserve
	local index, subject = row.envelope.index, row.envelope.subject
	local check = Mail.ShouldCheckLogisticsMessage and Mail.ShouldCheckLogisticsMessage(index, subject)
		and Mail.CheckLogisticsAttachment
	for slot = ATTACHMENTS_MAX_RECEIVE or 16, 1, -1 do
		if row.targets[slot] then
			local item = row.attachments[slot]
			local fits
			if check and item.itemID then fits = check(index, slot, item.itemID, item.quantity, subject) end
			local observedItemID = fits == true and item.itemID or nil
			if fits == nil and not hasRoom and item.link and Flux.AcquisitionCosts then
				if not capacities.room then capacities.room = PartialStackRoom(container) end
				fits = FitsPartialStack(capacities.room, item.link, item.quantity)
			end
			if fits == true or fits ~= false and hasRoom then return slot, observedItemID end
		end
	end
end

local function StepSelection(job)
	if not SettleSelection(job) then return end
	if job.cancelled then Stop("Collection cancelled."); return end
	if job.paused or InCombatLockdown and InCombatLockdown() then return end
	local delay = RestockDelay()
	if delay > 0 then Schedule(delay); return end
	if InboxTotal() ~= job.inboxTotal then Stop("Stopped: the inbox changed. Select the mail again."); return end
	local last = math.min(#job.list, job.position + 11)
	local capacities = {}
	while job.position <= last do
		local row = job.list[job.position]
		if next(row.targets) then
			if not Mail.Inbox.MatchesEnvelope(row.envelope, row.money, row.count, row.attachments) then
				Stop("Stopped: the selected mail changed. Review the inbox again.")
				return
			end
			local slot, itemID = SelectionSlot(row, capacities)
			if slot then
				local index = row.envelope.index
				local item = row.attachments[slot]
				local attempt = { sender = row.envelope.sender, subject = row.envelope.subject,
					slot = slot, item = item and item.name, link = item and item.link, quantity = item and item.quantity,
					itemID = item and item.itemID,
					money = slot == 0 and row.money or nil, completed = job.completed, total = job.total }
				if slot == 0 then
					attempt.walletBefore = CollectionWallet()
					if row.count == 0 and attempt.walletBefore then
						attempt.uniqueInboxTotal = UniqueCollectionEnvelope(Mail.Inbox, row, job.inboxTotal)
					end
				elseif row.count == 1 and row.money == 0 and item and item.link
					and KnownAttachment(item.itemID, item.quantity) then
					attempt.uniqueInboxTotal = UniqueCollectionEnvelope(Mail.Inbox, row, job.inboxTotal)
					if attempt.uniqueInboxTotal then attempt.bagCountBefore = CollectionBagCount(item.link, item.itemID) end
				end
				local envelope = row.envelope
				local evidence = {money = row.money, count = row.count, cod = envelope.cod,
					returned = envelope.returned, gm = envelope.gm, kind = envelope.kind, attachments = {}}
				for _, attachment in pairs(row.attachments) do
					evidence.attachments[#evidence.attachments + 1] = {
						slot = attachment.slot, name = attachment.name, itemID = attachment.itemID,
						quantity = attachment.quantity, link = attachment.link,
					}
				end
				attempt.before = evidence
				local pending = { row = row, slot = slot, started = GetTime(),
					money = slot == 0 and 0 or row.money, count = slot == 0 and row.count or row.count - 1,
					observedItemID = itemID, itemQuantity = item and item.quantity, itemID = item and item.itemID, attempt = attempt }
				job.pending = pending
				job.journal[job.owner] = attempt
				local receipts = Mail.AccountTransferReceipts
				Mail.NotePickup(job)
				if slot == 0 then
					TakeInboxMoney(index)
				elseif receipts and receipts.IsTrackedSubject(row.envelope.subject) then
					pending.transferReceipt = receipts.Take(index, slot, function()
						if worker == job and job.pending == pending then Schedule(OpenSpeed()) end
					end)
					if not pending.transferReceipt then
						FinishSelectionAttempt(job)
						Stop("Stopped: the account transfer attachment could not be verified.")
						return
					end
				else
					TakeInboxItem(index, slot)
				end
				Schedule(MAX_WAIT, true)
				return
			end
		end
		job.position = job.position + 1
	end
	if job.position <= #job.list then Schedule(0); return end
	Stop(job.completed < job.total and "Finished; some selected items did not fit." or "Finished collecting selected mail.")
end

local function ReadOpenAllCounts()
	local shown, total = InboxCounts()
	if shown and shown >= 0 and shown % 1 == 0 and total >= shown and total % 1 == 0 then return shown, total end
end

local function ResetOpenAllList(job, list, shown, total)
	CancelWakes()
	job.list, job.position, job.bulkPosition = list, 1, nil
	job.announced, job.unavailableAttempts, job.waitingForPage = {}, {}, nil
	job.page = total > shown and { shown = shown, removed = 0, build = job.build } or nil
end

local function ContinueOpenAllPage(job)
	local page = job.page
	local shown, total = ReadOpenAllCounts()
	local expected = math.max(0, page.shown - page.removed)
	if shown and shown > expected then
		local list = page.build(shown)
		if #list == 0 then return end
		ResetOpenAllList(job, list, shown, total)
		Schedule(0)
		return true
	end
	-- Blizzard refreshes the inbox when its visible page has room. Wait for
	-- that event without sending another refresh or reusing the old indexes.
	if (shown and total == shown) or (page.shown > 0 and page.removed == 0) then return end
	local now = GetTime()
	if not job.waitingForPage then
		local wait = MAX_WAIT
		if C_Mail and type(C_Mail.CanCheckInbox) == "function" then
			local ready, delay = C_Mail.CanCheckInbox()
			if not (issecretvalue and (issecretvalue(ready) or issecretvalue(delay)))
				and ready == false and type(delay) == "number" and delay > 0 and delay < math.huge then
				wait = wait + math.min(delay, 60)
			end
		end
		job.waitingForPage = now + wait
	end
	local remaining = job.waitingForPage - now
	if remaining <= 0 then Stop("Stopped: more mail is still waiting to load.")
	else Schedule(remaining, true) end
	return true
end

local function RefreshResumedOpenAll(job)
	local shown, total = ReadOpenAllCounts()
	if not shown then Stop("Stopped: mailbox data was unreadable. Open All can be restarted when it updates."); return false end
	job.rebuildOnResume = nil
	job.skippedFull, job.skippedUnavailable = nil, nil
	local row = job.list[job.position]
	local partial = row and row.tookAttachment and row.header
	local list = job.build(shown, partial)
	local page = job.page
	-- A pause during overflow can end before the next page arrives. Keep
	-- waiting on the same native refresh when there are no new targets.
	if page and #list == 0 and total > shown and job.position > #job.list then return true end
	ResetOpenAllList(job, list, shown, total)
	return true
end

Step = function()
	if not worker then return end
	if not opened or not MailFrame or not MailFrame:IsShown() then Stop(); return end
	if Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner() then
		if not worker.exact then Stop(); return end
		worker.cancelled = true
	end
	if not JobEnabled(worker) then Stop("Stopped: mail module disabled."); return end
	if worker.items and InCombatLockdown and InCombatLockdown() then return end
	if worker.items and OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil then Stop(); return end
	if not worker.exact and worker.paused and not worker.pending then return end
	-- Header/item updates can arrive before the client's command completes.
	-- Like native Open All, wait for its command gate before advancing the job.
	if WaitForNativeCommand() then return end
	if worker.exact then StepSelection(worker); return end
	if not ProgressPending() then return end
	if worker.paused then CancelWakes(); return end
	if worker.rebuildOnResume and not RefreshResumedOpenAll(worker) then return end
	if worker.items and not next(worker.callbacks.GetItems()) then Stop("Finished taking selected mail."); return end
	if worker.callbacks and worker.callbacks.OnSnapshot and not worker.snapshotReady then
		local ready = worker.callbacks.OnSnapshot()
		if ready == nil then Stop("Stopped: mailbox data was not available. Try again after it updates."); return end
		if ready == false then Schedule(MAX_WAIT, true); return end
		-- The initial list has a complete snapshot. Each later attachment keeps
		-- its live header/slot and receipt proof checks below; the background
		-- snapshot must not add a second opening interval to every proven take.
		worker.snapshotReady = true
	end
	while worker.position <= #worker.list do
		local row = worker.list[worker.position]
		local h, unreadable = Header(row.index, worker.readExpiry)
		if unreadable and RetryUnreadableRow(row) then return end
		if h and not worker.announced[row.index] and Option(worker.group, "SpamChat", true) then
			worker.announced[row.index] = true
			Notice("Processing Message " .. row.index .. ": " .. h.subject)
		end
		if Same(h, row.header) and not h.gm and worker.mode ~= "take" then
			local allowed = worker.mode == "return" and ReturnInboxItem
				or worker.mode == "delete" and DeleteInboxItem and h.money == 0 and h.items == 0
					and InboxItemCanDelete and InboxItemCanDelete(row.index)
			if allowed then
				worker.pending = { action = worker.mode, index = row.index, header = h,
					started = GetTime and GetTime() or 0 }
				if worker.mode == "return" then ReturnInboxItem(row.index) else DeleteInboxItem(row.index) end
				Schedule(MAX_WAIT, true)
				return
			end
			worker.skipped = true
		elseif worker.mode == "take" and Same(h, row.header) and not h.gm and h.cod == 0
			and not (Mail.IsDisenchantShipment and Mail.IsDisenchantShipment(h.subject))
			and (not worker.matches or worker.matches(row.index, h)) then
			local action, slot, count, observedItemID, attachmentID
			local free = Flux.Container and Flux.Container.GetTotalFreeBagSlots
			local reserve = tonumber(Option(worker.group, "KeepFreeSpace", 2)) or 2
			local freeSlots
			local checkLogistics = not worker.items and Mail.ShouldCheckLogisticsMessage
				and Mail.ShouldCheckLogisticsMessage(row.index, h.subject)
			local receipts = Mail.AccountTransferReceipts
			local trackedTransfer = receipts and receipts.IsTrackedSubject(h.subject)
			local openAll = worker.group == "OpenAll"
			local takeItems = worker.contents ~= "money"
			local occupied = takeItems and openAll and (h.items > 0 or row.tookAttachment) and OpenAllSlots(row.index)
			local hasItems = takeItems and (occupied and next(occupied) ~= nil
				or h.items > 0 and not (row.tookAttachment and occupied))
			-- Count every attachment as a separate slot before choosing the whole-mail command.
			-- After partial success, use the individual path for the rest of this message.
			if not worker.items and not checkLogistics and not trackedTransfer and worker.bulkPosition ~= worker.position
				and hasItems and (not occupied or next(occupied)) and (h.items > 1 or h.money > 0)
				and (worker.contents ~= "items" or h.money == 0)
				and type(AutoLootMailItem) == "function" and C_Mail and type(C_Mail.IsCommandPending) == "function"
				and free and OpenSpeed() == 0 then
				freeSlots = free()
			end
			local canLootWhole = freeSlots and freeSlots >= reserve + h.items
			if canLootWhole and worker.rejectedItems then
				local containsRejected, known = InspectRejectedAttachments(row.index, occupied, worker.rejectedItems)
				canLootWhole = not containsRejected and known >= h.items
			end
			if canLootWhole then
				action = "all"
				worker.bulkPosition = worker.position
			elseif h.money > 0 and not worker.items and worker.contents ~= "items" then
				action = "money"
			elseif hasItems and GetInboxItem then
				local hasRoom = not free or (freeSlots or free()) > reserve
				local check = worker.items and worker.callbacks.CanTake
					or checkLogistics and Mail.CheckLogisticsAttachment
				local partialRoom = openAll and not hasRoom and GetInboxItemLink and PartialStackRoom(Flux.Container)
				if hasRoom or check or partialRoom and next(partialRoom) then
					local wanted = worker.items and worker.callbacks.GetItems()
					local known, blocked = 0, false
					for i = (ATTACHMENTS_MAX_RECEIVE or 12), 1, -1 do
						local name, itemID, itemCount, isCurrency
						if not occupied or occupied[i] then name, itemID, itemCount, isCurrency = InboxAttachment(row.index, i) end
						local actual = not isCurrency and KnownAttachment(itemID, itemCount)
						if name or isCurrency or actual then known = known + 1 end
						local allowed = not worker.items or (actual and wanted
							and itemCount <= math.min(worker.items[itemID] or 0, wanted[itemID] or 0))
						if actual and worker.rejectedItems and worker.rejectedItems[itemID] then
							worker.skippedRejected, blocked = true, true
						elseif (name or isCurrency or actual) and allowed then
							local quantity = tonumber(itemCount) or 1
							local fits
							if check and actual then
								fits = check(row.index, i, itemID, tonumber(itemCount), h.subject)
							end
							if fits == nil and actual and partialRoom then
								fits = FitsPartialStack(partialRoom, GetInboxItemLink(row.index, i), quantity)
							end
							if fits == true or fits ~= false and hasRoom then
								action, slot, count = "item", i, quantity
								if actual then attachmentID = itemID end
								if checkLogistics and fits == true then observedItemID = itemID end
								break
							end
							worker.skippedFull, blocked = true, true
						end
					end
					local expected = h.items
					if not action and row.tookAttachment and occupied then
						expected = 0
						for _ in pairs(occupied) do expected = expected + 1 end
					end
					if not action and (known < expected or not worker.items and not blocked) then
						local attempts = (worker.unavailableAttempts[row.index] or 0) + 1
						worker.unavailableAttempts[row.index] = attempts
						if attempts < 20 then Schedule(math.max(0.3, OpenSpeed())); return end
						worker.skippedUnavailable = true
					end
				else
					worker.skippedFull = true
				end
			end
			local inboxCount
			if action and (not worker.items or worker.callbacks.awaitReceipt) then
				inboxCount = InboxTotal()
				if not inboxCount then
					if RetryUnreadableRow(row) then return end
					action = nil
				end
			end
			if action then
				if worker.items then
					local delay = RestockDelay()
					if delay > 0 then Schedule(delay); return end
				end
				worker.pending = { action = action, index = row.index, slot = slot,
					count = count, header = h, observedItemID = observedItemID, attachmentID = attachmentID,
					started = GetTime and GetTime() or 0 }
				if occupied then
					if action == "all" then worker.pending.occupied = occupied
					elseif action == "item" and occupied[slot] then worker.pending.occupied = {[slot] = true} end
				end
				-- An identical message can shift into this index after collection.
				worker.pending.inboxCount = inboxCount
				if worker.items then
					local itemID = attachmentID
					worker.pending.itemID = itemID
					if worker.callbacks.GetReceiptItems then
						worker.pending.receiptBefore = worker.callbacks.GetReceiptItems()[itemID] or 0
					end
					local accepted, verify = worker.callbacks.OnTake(itemID, count, row.index, slot)
					if accepted == false then worker.pending = nil; Stop(); return end
					if type(verify) == "function" then worker.pending.verifyReceipt = verify end
				end
				Mail.NotePickup(worker)
				if action == "all" then AutoLootMailItem(row.index)
				elseif action == "money" then TakeInboxMoney(row.index)
				elseif trackedTransfer then
					local action = worker.pending
					action.transferReceipt = receipts.Take(row.index, slot, function()
						if worker and worker.pending == action then Schedule(OpenSpeed()) end
					end)
					if not action.transferReceipt then
						Stop("Stopped: the storage transfer attachment could not be verified.")
						return
					end
				else TakeInboxItem(row.index, slot) end
				Schedule(MAX_WAIT, true)
				if worker and worker.group == "OpenAll" and worker.position == #worker.list then
					Schedule(math.max(0.25, OpenSpeed()))
				end
				return
			end
		end
		if not worker.items then selected[row.index] = nil end
		worker.position = worker.position + 1
	end
	if worker.page and ContinueOpenAllPage(worker) then return end
	local mode, skippedFull, skipped = worker.mode, worker.skippedFull, worker.skipped
	local skippedUnavailable = worker.skippedUnavailable
	if mode == "take" then
		Stop((skippedFull or skippedUnavailable or worker.skippedRejected) and
			"Finished; some selected items remain in the mailbox." or "Finished taking selected mail.")
	else
		local verb = mode == "return" and "returning" or "deleting"
		Stop("Finished " .. verb .. " selected mail." .. (skipped and " Some messages were not eligible." or ""))
	end
end

-- Restock shares the existing command owner and cadence, but never expands a
-- matched attachment into a whole-message money/item collection.
function Mail.GetJobGroup() return worker and worker.group end

function FluxUI_IsInboxBatchActive()
	return worker ~= nil or (OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil) or false
end

local function ExactCollectionActive()
	local storageBusy = _G.FluxLogistics_IsStorageMailBusy
	if type(storageBusy) == "function" and storageBusy() then return true end
	local owner = Flux.Disenchant
	return owner and ((owner.IsExactMailCollectionActive and owner.IsExactMailCollectionActive())
		or (owner.IsShipmentCollectionActive and owner.IsShipmentCollectionActive()))
end
function Mail.NotifyRestockSnapshotReady()
	-- Publish through the same command owner. Stop/close/action identity still
	-- invalidates stale wakes, and Step rechecks the native pending command.
	if worker and worker.items then Schedule(RestockDelay()) end
end
function Mail.StopRestockItems()
	if worker and worker.group == "Restock" then Stop() end
end
function Mail.ProcessRestockItems(items, callbacks)
	if worker or ExactCollectionActive() or not opened or not MailFrame or not MailFrame:IsShown() then return false end
	if Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner() then return false end
	if InCombatLockdown and InCombatLockdown() then return false end
	if OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil then return false end
	if Mail.IsEnabled and not Mail.IsEnabled("Restock") then return false end
	if type(items) ~= "table" or type(callbacks) ~= "table" or type(callbacks.GetItems) ~= "function"
		or type(callbacks.OnTake) ~= "function" or not GetInboxNumItems then return false end
	local subset, list = {}, callbacks.list or {}
	for id, quantity in pairs(items) do
		if type(id) == "number" and id > 0 and type(quantity) == "number" and quantity > 0 then subset[id] = math.floor(quantity) end
	end
	if not next(subset) then return false end
	if not callbacks.list then
		for index = InboxCounts() or 0, 1, -1 do
			local h = Header(index)
			if h and not h.gm and h.cod == 0 and h.items > 0 then list[#list + 1] = { index = index, header = h } end
		end
	end
	if #list == 0 then return false end
	table.sort(list, function(a, b) return a.index > b.index end)
	run = run + 1
	worker = { list = list, position = 1, mode = "take", group = "Restock", items = subset,
		callbacks = callbacks, announced = {}, unavailableAttempts = {} }
	RefreshRows()
	if Mail.OnJobStateChanged then Mail.OnJobStateChanged(true, "Restock") end
	Step()
	return true
end

function Mail.ProcessSelected(mode, providedList, group, options)
	if mode ~= "take" and mode ~= "return" and mode ~= "delete" then return end
	if Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner() then return end
	if worker then if not worker.exact then Stop("Stopped selected mail job.") end; return end
	if ExactCollectionActive() or not opened or not MailFrame or not MailFrame:IsShown() or not GetInboxNumItems then return end
	local list = providedList or {}
	if not providedList then
		local shown = InboxCounts() or 0
		for index, h in pairs(selected) do
			if index <= shown and Same(Header(index), h) then
				list[#list + 1] = { index = index, header = h }
			end
		end
	end
	local overflow = options and options.overflow ~= false
	if #list == 0 and not overflow then RefreshRows(); return end
	table.sort(list, function(a, b) return a.index > b.index end)
	run = run + 1
	local jobGroup = group or "Select"
	worker = { list = list, position = 1, mode = mode, group = jobGroup,
		unfilteredOpenAll = jobGroup == "OpenAll" and Mail.IsEnabled and not Mail.IsEnabled(jobGroup),
		announced = {}, unavailableAttempts = {}, page = overflow and options or nil,
		build = options and options.build, contents = options and options.contents, matches = options and options.matches,
		readExpiry = options and options.readExpiry }
	RefreshRows()
	if Mail.OnJobStateChanged then Mail.OnJobStateChanged(true, worker.group) end
	Step()
end

function Mail.GetOpenAllProgress()
	local job = worker
	if not job or job.group ~= "OpenAll" or not job.build then return end
	local phase = job.paused and "paused" or "running"
	return phase, math.min(job.position - 1, #job.list), #job.list
end

function Mail.ControlOpenAll(action)
	local job = worker
	if not job or job.group ~= "OpenAll" then return end
	if action == "cancel" then
		Stop("Stopped selected mail job.")
		return true
	elseif action == "pause" and job.build and not job.paused then
		job.paused, job.waitingForPage = true, nil
		if not job.pending then CancelWakes() end
	elseif action == "resume" and job.build and job.paused then
		job.paused, job.rebuildOnResume = nil, true
		Schedule(Mail.GetPickupDelay())
	else
		return
	end
	if Mail.OnJobStateChanged then Mail.OnJobStateChanged(true, "OpenAll") end
	return true
end

function Mail.ProcessInboxSelection(snapshot, targets, onProgress)
	local inbox = Mail.Inbox
	if not (inbox and snapshot and inbox.GetSnapshot() == snapshot and opened and MailFrame and MailFrame:IsShown()
		and GetTime and TakeInboxItem and TakeInboxMoney)
		or FluxUI_IsInboxBatchActive() or ExactCollectionActive()
		or Mail.HasExternalMailboxOwner and Mail.HasExternalMailboxOwner()
		or InCombatLockdown and InCombatLockdown() or Mail.IsEnabled and not Mail.IsEnabled("Select") then return false end
	local inboxTotal = InboxTotal()
	if type(inboxTotal) ~= "number" or inboxTotal ~= (snapshot.total or snapshot.loaded) then return false end
	local list, total = {}, 0
	for i = #snapshot.envelopes, 1, -1 do
		local envelope = snapshot.envelopes[i]
		local requested = targets[envelope]
		if requested and envelope.complete and not envelope.gm and envelope.cod == 0 and envelope.kind ~= "storage"
			and not (Mail.IsDisenchantShipment and Mail.IsDisenchantShipment(envelope.subject)) then
			local row = { envelope = envelope, money = envelope.money, count = #envelope.attachments, attachments = {}, targets = {} }
			if requested[0] and row.money > 0 then row.targets[0], total = true, total + 1 end
			for _, item in ipairs(envelope.attachments) do
				row.attachments[item.slot] = item
				if requested[item.slot] then row.targets[item.slot], total = true, total + 1 end
			end
			if next(row.targets) then list[#list + 1] = row end
		end
	end
	if total == 0 then return false end
	local journal, owner = CollectionJournal(true)
	if not journal or journal[owner] then return false end
	run = run + 1
	worker = { exact = true, group = "Select", mode = "take", list = list, position = 1,
		completed = 0, total = total, inboxTotal = inboxTotal, onProgress = onProgress, journal = journal, owner = owner }
	ReportSelection(worker, "running")
	RefreshRows()
	Step()
	return true
end

function Mail.ControlInboxSelection(action)
	local job = worker
	if not job or not job.exact then return end
	if action == "cancel" then
		job.cancelled = true
		if not job.pending then Stop("Collection cancelled.") end
	elseif action == "pause" and not job.cancelled then
		job.paused = not job.paused
		ReportSelection(job, job.paused and "paused" or "running")
		if not job.paused and not job.pending then Step() end
	end
end

function Mail.TakeSelected() Mail.ProcessSelected("take") end

local function Install()
	if takeButton or not InboxFrame then return end
	local first = _G.MailItem1
	if first then
		originalFirstPoint = { first:GetPoint() }
	end
	for i = 1, (INBOXITEMS_TO_DISPLAY or 7) do
		local row = _G["MailItem" .. i]
		if row then
			originalWidths[i] = row:GetWidth()
			local expiry = _G["MailItem" .. i .. "ExpireTime"]
			if expiry then
				originalExpiry[i] = { expiry:GetPoint() }
			end
			local checkbox = CreateFrame("CheckButton", "FluxMailSelect" .. i, row, "InterfaceOptionsCheckButtonTemplate")
			checkbox:SetSize(24, 24)
			checkbox:SetPoint("RIGHT", row, "LEFT", 1, -5)
			checkbox:SetHitRectInsets(0, 0, 0, 0)
			local text = (_G.FluxThemeText or checkbox.CreateFontString)(checkbox, nil, "BACKGROUND", "GameFontHighlightSmall")
			text:SetPoint("BOTTOM", checkbox, "TOP", 0, 0)
			checkbox.indexText = text
			checkbox:SetScript("OnClick", function(self)
				local index = self.mailIndex
				if not index then return end
				if lastCheck and IsShiftKeyDown and IsShiftKeyDown() then
					for current = math.min(lastCheck, index), math.max(lastCheck, index) do
						selected[current] = Header(current)
					end
				elseif IsControlKeyDown and IsControlKeyDown() then
					local header = Header(index)
					if header then
						for current = 1, (InboxCounts() or 0) do
							local candidate = Header(current)
							if candidate and candidate.sender == header.sender then
								selected[current] = self:GetChecked() and candidate or nil
							end
						end
					end
				elseif self:GetChecked() then selected[index] = Header(index); lastCheck = index
				else selected[index] = nil end
				RefreshRows()
			end)
			checks[i] = checkbox
		end
	end
	takeButton = CreateFrame("Button", "FluxMailTakeSelected", InboxFrame, "UIPanelButtonTemplate")
	takeButton:SetSize(120, 25)
	takeButton:SetPoint("RIGHT", InboxFrame, "TOP", 0, -42)
	takeButton:SetScript("OnClick", Mail.TakeSelected)
	returnButton = CreateFrame("Button", "FluxMailReturnSelected", InboxFrame, "UIPanelButtonTemplate")
	returnButton:SetSize(120, 25)
	returnButton:SetPoint("LEFT", InboxFrame, "TOP", 5, -42)
	returnButton:SetText("Return")
	returnButton:SetScript("OnClick", function() Mail.ProcessSelected("return") end)
	if hooksecurefunc then
		if type(InboxFrame_Update) == "function" then hooksecurefunc("InboxFrame_Update", RefreshRows) end
		if type(InboxFrame.Update) == "function" then hooksecurefunc(InboxFrame, "Update", RefreshRows) end
	end
	ApplyLayout()
	RefreshRows()
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("MAIL_SHOW")
frame:RegisterEvent("MAIL_CLOSED")
frame:RegisterEvent("MAIL_INBOX_UPDATE")
frame:RegisterEvent("MAIL_SUCCESS")
frame:RegisterEvent("MAIL_FAILED")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE")
frame:RegisterEvent("PLAYER_LEAVING_WORLD")
frame:SetScript("OnEvent", function(_, event, interactionType)
	local mailType = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.MailInfo
	if event == "MAIL_SHOW" or (mailType and event == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" and interactionType == mailType) then
		opened = true
		Install()
		if not takeButton and C_Timer and C_Timer.After then C_Timer.After(0, Install) end
	elseif event == "MAIL_CLOSED" or event == "PLAYER_LEAVING_WORLD" or
		(mailType and event == "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" and interactionType == mailType) then
		opened = false
		lastPickup, lastPickupJob = nil, nil
		lastCheck = nil
		for index in pairs(selected) do selected[index] = nil end
		Stop()
	elseif event == "MAIL_FAILED" then
		if worker and worker.exact and worker.pending then Stop("Stopped: the mailbox rejected the selected collection.", true)
		elseif worker and worker.items then Stop("Stopped: the mailbox rejected the attachment request.", true)
		elseif worker and worker.pending then
			local pending = worker.pending
			local itemID = worker.group == "OpenAll" and KnownAttachment(interactionType, 1) and interactionType
			if pending.action == "all" then
				pending.failed = true
				if itemID then
					pending.rejectedBulkItems = pending.rejectedBulkItems or {}
					pending.rejectedBulkItems[itemID] = true
				end
				Schedule(0)
			elseif pending.action == "item" and not pending.transferReceipt
				and itemID and itemID == pending.attachmentID then
				pending.rejectedItemID = itemID
				Schedule(OpenSpeed())
			end
		end
	elseif event == "PLAYER_REGEN_ENABLED" then
		if worker and worker.exact then Schedule(OpenSpeed()) end
	elseif event == "MAIL_INBOX_UPDATE" or event == "MAIL_SUCCESS" then
		if event == "MAIL_SUCCESS" and worker and worker.exact and worker.pending
			and not (issecretvalue and issecretvalue(interactionType)) then
			local pending = worker.pending
			if interactionType == nil or interactionType == pending.itemID then pending.succeeded = true end
		end
		if event == "MAIL_INBOX_UPDATE" then
			RefreshRows()
			if worker and worker.items then Schedule(RestockDelay())
			elseif worker and (worker.pending or worker.waitingForPage) then Schedule(OpenSpeed()) end
		elseif worker and worker.items and worker.pending then
			Schedule(RestockDelay())
		elseif worker and worker.mode == "take" and (worker.pending or worker.nativeWaitStarted) and OpenSpeed() == 0 then
			-- A command may clear after the inbox update. The success event can
			-- wake the same worker before its next native gate check.
			Schedule(0)
		end
	end
end)
