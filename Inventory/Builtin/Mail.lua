-- Inventory/Builtin/Mail.lua — inbox while mailbox is open; outgoing to known alts.
-- MAIL_INBOX_UPDATE is spammy (open, take, take-all). Scan once after it settles,
-- skip empty mails, and read links only for items with a linked auction receipt.
local addonName, ns = ...
local Flux = ns.Flux
local Inv = Flux.Inventory
local Builtin = Inv.Builtin
local Store = Inv.Store

local Mail = {}
Builtin.Mail = Mail

local started = false
local mailboxOpen, inboxReported = false, false
local pendingOutgoing
local pendingFrame
local lastByIndex, lastCount, lastCaptured
local hasCompleted = false
local predictedCounts
local variantMail, variantItems
local scanFrame
local scan, scanAt, firstQueued, scanFromMailbox
local scanTimer, timerAt
local retryCount = 0
local QUIET_TIME, MAX_WAIT = 0.15, 0.6
local MAX_CALLS_PER_FRAME, BUDGET_MS = 48, 1
local NewTimer = C_Timer and C_Timer.NewTimer

local MAIL_EXPIRY = 30 * 24 * 60 * 60
local MAX_SEND = tonumber(_G.ATTACHMENTS_MAX_SEND) or 12

local function MailTime()
	return GetServerTime and GetServerTime() or time and time() or 0
end

local function MaxReceiveSlots()
	local receive = tonumber(_G.ATTACHMENTS_MAX_RECEIVE)
	local attach = tonumber(_G.ATTACHMENTS_MAX)
	local n = 12
	if receive and receive > n then
		n = receive
	end
	if attach and attach > n then
		n = attach
	end
	return n
end

local function NumericID(value)
	local n = (not issecretvalue or not issecretvalue(value)) and tonumber(value)
	if n and n > 0 then
		return n
	end
	if Flux.Secrets and Flux.Secrets.SafeGetNumber then
		n = Flux.Secrets.SafeGetNumber(value, 0)
		if n and n > 0 then
			return n
		end
	end
	return nil
end

local function MailHasAttachments(hasItem)
	if hasItem == true then
		return true
	end
	local n = tonumber(hasItem)
	return n and n > 0
end

local function CancelScanTimer()
	if scanTimer then
		scanTimer:Cancel()
		scanTimer, timerAt = nil, nil
	end
end

local function DiscardProviderScan()
	scan, scanAt, firstQueued, scanFromMailbox = nil, nil, nil, nil
	lastByIndex, lastCount, lastCaptured, hasCompleted = nil, nil, nil, false
	retryCount = 0
	CancelScanTimer()
	if scanFrame then scanFrame:SetScript("OnUpdate", nil) end
end

local function IsCurrentScan(job)
	if scan ~= job then return false end
	if Store.UsesSyndicator() then
		DiscardProviderScan()
		return false
	end
	return true
end

local function SameCounts(left, right)
	for id, count in pairs(left) do if right[id] ~= count then return false end end
	for id in pairs(right) do if left[id] == nil then return false end end
	return true
end

local function SenderIdentity(value)
	if (issecretvalue and issecretvalue(value)) or type(value) ~= "string" or value == "" then return end
	local names = Flux.PlayerName
	if names and names.UsesRegionalUniqueNames and names.UsesRegionalUniqueNames() then
		local first, last = value:lower():match("^%s*([^%s%-]+)[%s%-]+([^%s%-]+)%s*$")
		if first then return first .. "-" .. last end
		return
	end
	local full = Store.NormalizeRecipient(value)
	return full and full:lower()
end

local function VisibleDelivery(row, now)
	return row.networkReference and type(row.networkSender) == "string"
		and type(row.expirationTime) == "number" and row.expirationTime > now
end

local function StoreMailList(char, job)
	if char.hasTrackedMail then
		local retained
		for _, row in ipairs(char.mail or {}) do
			if VisibleDelivery(row, job.now) and not (job.observedDeliveries and job.observedDeliveries[row]) then
				job.list[#job.list + 1] = row
				retained = true
			end
		end
		char.hasTrackedMail = retained
	end
	char.mail = job.list
end

local function ApplyList(job)
	local char = Store.EnsureCurrentCharacter()
	if not IsCurrentScan(job) then return false end
	local snap = Inv.snapshots.mail
	local observed = job.inboxComplete
	if observed == nil and snap and snap.observedSource == "builtin" then
		-- A provisional or forced read can retain proof for the same item counts.
		observed = SameCounts(snap.counts, job.counts)
	end
	if snap then
		-- No consumer caches the inner mail map. Publish completed maps together;
		-- normalized rows/counts have already been prepared within the scan budget.
		snap.byIndex, snap.counts = job.byIndex, job.counts
		snap.generation = (snap.generation or 0) + 1
		snap.observedSource = observed and "builtin" or nil
	end
	if char then
		StoreMailList(char, job)
		char.mailInboxObserved = observed or nil
		if job.inboxComplete then char.mailInboxObservedAt = job.now end
		Store.MarkPending(Store.GetCurrentCharacterName(), "all")
	end
	lastByIndex, lastCount, lastCaptured, hasCompleted = job.byIndex, #job.byIndex, job.list, true
	predictedCounts = {} -- an authoritative inbox replaces purchase predictions
	return true
end

local function PredictedCounts(char)
	if not predictedCounts then
		predictedCounts = {}
		for _, row in pairs(char and char.mail or {}) do
			if row.auctionDelivery and type(row.itemID) == "number" then
				predictedCounts[row.itemID] = (predictedCounts[row.itemID] or 0) + (row.itemCount or row.count or 0)
			end
		end
	end
	return predictedCounts
end

function Mail.GetPredictedCount(itemID)
	if Store.UsesSyndicator() then return 0 end
	local char = Store.GetCurrentCharacter()
	if not char then return 0 end
	return PredictedCounts(char)[itemID] or 0
end

-- A confirmed receipt publishes incoming mail immediately, without opening or
-- scanning the inbox, loading item data, or writing an external provider's table.
function Mail.RecordAuctionDelivery(itemID, quantity, link, commodity)
	if Store.UsesSyndicator() then return false end
	if issecretvalue and (issecretvalue(itemID) or issecretvalue(quantity)) then return false end
	if type(itemID) ~= "number" or itemID <= 0 or itemID % 1 ~= 0
		or type(quantity) ~= "number" or quantity <= 0 or quantity % 1 ~= 0 or quantity == math.huge then return false end
	local char = Store.EnsureCurrentCharacter()
	if not char or Store.UsesSyndicator() then return false end
	local predicted = PredictedCounts(char)
	char.mail = char.mail or {}
	local snap = Inv.snapshots and Inv.snapshots.mail
	if snap and (snap.generation or 0) == 0 then
		snap.byIndex, snap.counts = {}, {}
		for _, row in ipairs(char.mail) do
			local id, n = tonumber(row.itemID), tonumber(row.itemCount or row.count)
			if id and n and not row.networkReference then
				snap.byIndex[#snap.byIndex + 1] = { itemID = id, count = n, link = row.itemLink or row.link }
				snap.counts[id] = (snap.counts[id] or 0) + n
			end
		end
	end
	variantMail = nil
	char.mail[#char.mail + 1] = { itemID = itemID, itemCount = quantity,
		itemLink = link, expirationTime = MailTime() + MAIL_EXPIRY, auctionDelivery = true, auctionCommodity = commodity == true or nil }
	predicted[itemID] = (predicted[itemID] or 0) + quantity
	if snap then
		snap.byIndex[#snap.byIndex + 1] = { itemID = itemID, count = quantity, link = link }
		snap.counts[itemID] = (snap.counts[itemID] or 0) + quantity
		snap.generation = (snap.generation or 0) + 1
	end
	hasCompleted = false
	Store.MarkPending(Store.GetCurrentCharacterName(), "all")
	if Inv.Notify then Inv.Notify({ mail = true }) end
	return true
end

local function NotifyTrackedChange(character)
	Store.MarkPending(character, "all")
	local snap = Inv.snapshots and Inv.snapshots.mail
	if snap then snap.generation = (snap.generation or 0) + 1 end
	if Inv.Notify then Inv.Notify({ mail = true }) end
end

local function PositiveInteger(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value > 0 and value < math.huge and value % 1 == 0
end

-- A native acknowledgement has already proved this exact attachment left the sender.
-- Only the offline ledger forecasts it. The live snapshot still reflects the recipient's inbox.
function Mail.RecordTrackedDelivery(recipient, itemID, quantity, reference)
	if Store.UsesSyndicator() or not PositiveInteger(itemID) or not PositiveInteger(quantity)
		or (issecretvalue and issecretvalue(reference)) or type(reference) ~= "string"
		or not reference:match("^FL%-NET%-%d+%-%d+$") then return false end
	local names = Flux.PlayerName
	local sender = SenderIdentity(names and names.GetFullName and names.GetFullName("player")
		or UnitName and UnitName("player"))
	local fullname = sender and Store.ResolveAccountRecipient(recipient)
	local char = fullname and Store.GetCharacter(fullname)
	if not char or Store.UsesSyndicator() then return false end
	char.mail = char.mail or {}
	for _, row in ipairs(char.mail) do
		if row.networkReference == reference and row.networkSender == sender then
			return row.itemID == itemID and row.itemCount == quantity
		end
	end
	char.mail[#char.mail + 1] = {
		itemID = itemID, itemCount = quantity, networkReference = reference, networkSender = sender,
		expirationTime = MailTime() + MAIL_EXPIRY,
	}
	char.hasTrackedMail = true
	NotifyTrackedChange(fullname)
	return true
end

function Mail.ForgetTrackedDelivery(reference, sender)
	if Store.UsesSyndicator() or (issecretvalue and issecretvalue(reference))
		or type(reference) ~= "string" then return false end
	local key = SenderIdentity(sender)
	local char = key and Store.GetCurrentCharacter()
	for i, row in ipairs(char and char.mail or {}) do
		if row.networkReference == reference and row.networkSender == key then
			table.remove(char.mail, i)
			NotifyTrackedChange(Store.GetCurrentCharacterName())
			return true
		end
	end
	return false
end

local function WatchTrackedDeliveries(job)
	local char = Store.GetCurrentCharacter()
	if not char or not char.hasTrackedMail then return end
	for _, row in ipairs(char.mail or {}) do
		if VisibleDelivery(row, job.now) then
			job.deliveries = job.deliveries or {}
			local rows = job.deliveries[row.networkReference]
			if not rows then rows = {}; job.deliveries[row.networkReference] = rows end
			rows[row.networkSender] = row
		elseif row.networkReference then
			job.changed = true
		end
	end
end

local function DeliveryForHeader(job, sender, subject)
	if not job.deliveries or (issecretvalue and issecretvalue(subject)) or type(subject) ~= "string" then return end
	local rows = job.deliveries[subject]
	local key = rows and SenderIdentity(sender)
	return key and rows[key]
end

local function ObserveTrackedDelivery(job, delivery)
	job.observedDeliveries = job.observedDeliveries or {}
	job.observedDeliveries[delivery] = true
	job.changed = true
end

local function WatchedAuctionVariants()
	if not GetInboxItemLink then return end
	local char = Store.GetCurrentCharacter()
	local mail = char and char.mail
	if variantMail ~= mail then
		variantMail, variantItems = mail, nil
		for _, row in ipairs(mail or {}) do
			local link = row.itemLink
			if PositiveInteger(row.itemID) and (row.observeVariant or row.auctionDelivery
				and (not issecretvalue or not issecretvalue(link))
				and type(link) == "string" and link ~= "") then
				variantItems = variantItems or {}
				variantItems[row.itemID] = true
			end
		end
	end
	return variantItems
end

local function CaptureAttachment(into, mailIndex, attachIndex, expiration, job)
	if not GetInboxItem then
		return
	end
	local _, itemID, texture, count, quality = GetInboxItem(mailIndex, attachIndex)
	if job and not IsCurrentScan(job) then return nil, true end
	itemID = NumericID(itemID)
	if not itemID then
		return
	end
	-- The ordinary scan reads IDs only. For a watched purchase, use the
	-- attachment's link as evidence instead of borrowing the receipt's variant.
	local link, observeVariant
	if job and job.variantItems and job.variantItems[itemID] then
		observeVariant = true
		link = GetInboxItemLink(mailIndex, attachIndex)
		if not IsCurrentScan(job) then return nil, true end
		if (issecretvalue and issecretvalue(link)) or type(link) ~= "string"
			or tonumber(link:match("^item:(%d+)") or link:match("|Hitem:(%d+)")) ~= itemID then link = nil end
	end
	count = tonumber(count) or 1
	local index = #into + 1
	local previous = job and job.previousCaptured and index <= lastCount and job.previousCaptured[index]
	-- Capture rows are immutable after publication. Exact metadata equality can
	-- reuse them while retaining fresh metadata when a later real change commits.
	if previous and previous.itemID == itemID and previous.itemCount == count
		and previous.iconTexture == texture and previous.quality == quality
		and previous.expirationTime == expiration and previous.itemLink == link
		and previous.observeVariant == observeVariant then
		into[#into + 1] = previous
	else
		into[#into + 1] = {
			itemID = itemID,
			itemCount = count,
			iconTexture = texture,
			quality = quality,
			expirationTime = expiration,
			itemLink = link,
			observeVariant = observeVariant,
		}
	end
	return into[#into], nil, observeVariant
end

function Mail.IsOpen()
	return mailboxOpen and true or false
end

local function Now()
	return (GetTime and GetTime()) or 0
end

local ArmInboxScan
local function StepScan(self)
	-- Readiness can transfer ownership while this scan waits or spans frames.
	if Store.UsesSyndicator() then
		DiscardProviderScan()
		return
	end
	if not NewTimer and Now() < scanAt then return end
	if not scan then
		scan = { list = {}, byIndex = {}, counts = {}, previous = lastByIndex, previousCaptured = lastCaptured,
			changed = not hasCompleted, index = 1,
			maxAttach = MaxReceiveSlots(), now = MailTime() }
		firstQueued = nil
		local job = scan
		local n, total = GetInboxNumItems()
		if not IsCurrentScan(job) then return end
		if type(n) ~= "number" or (issecretvalue and (issecretvalue(n) or issecretvalue(total))) then
			self:SetScript("OnUpdate", nil)
			scan = nil
			return
		end
		local snap = Inv.snapshots.mail
		local hasTotal = type(total) == "number"
		local openingEmpty = scanFromMailbox and n == 0 and (not inboxReported or not hasTotal)
			and snap and next(snap.counts)
		if hasTotal and n < total or openingEmpty then
			-- Incomplete coverage cannot replace the last observed contents of the whole inbox.
			self:SetScript("OnUpdate", nil)
			scan = nil
			if snap and snap.observedSource == "builtin" then
				snap.observedSource = nil
				snap.generation = (snap.generation or 0) + 1
				local char = Store.GetCurrentCharacter()
				if char then
					char.mailInboxObserved = nil
					Store.MarkPending(Store.GetCurrentCharacterName(), "all")
				end
				Inv.Notify({ mail = true })
			end
			return
		end
		WatchTrackedDeliveries(job)
		job.variantItems = WatchedAuctionVariants()
		job.n = n
		if mailboxOpen and inboxReported and hasTotal then
			job.inboxComplete = n == total
		end
	end
	local job = scan
	local calls, startedAt = 0, debugprofilestop and debugprofilestop()
	while job.index <= job.n and calls < MAX_CALLS_PER_FRAME do
		if not job.attach then
			local daysLeft, hasItem
			if GetInboxHeaderInfo then
				local _, _, sender, subject, _, _, days, has = GetInboxHeaderInfo(job.index)
				if not IsCurrentScan(job) then return end
				daysLeft, hasItem = days, has
				job.delivery = DeliveryForHeader(job, sender, subject)
			end
			calls = calls + 1
			-- A loaded header has a lifetime even when it carries no items.
			if type(daysLeft) ~= "number" or (issecretvalue and issecretvalue(daysLeft)) then
				job.incomplete = true
				break
			end
			if MailHasAttachments(hasItem) then
				job.expiration = job.now + math.floor(daysLeft * 86400)
				job.attach, job.captured = 1, 0
				job.expected = tonumber(hasItem) or 1
			else
				if job.delivery and job.inboxComplete then ObserveTrackedDelivery(job, job.delivery) end
				job.index = job.index + 1
			end
		else
			if job.variantItems and calls == MAX_CALLS_PER_FRAME - 1 then break end
			local rec, interrupted, readVariant = CaptureAttachment(job.list, job.index, job.attach, job.expiration, job)
			if readVariant then calls = calls + 1 end
			if interrupted then return end
			if rec then
				local delivery = job.delivery
				if delivery and delivery.itemID == rec.itemID and delivery.itemCount == rec.itemCount then
					ObserveTrackedDelivery(job, delivery)
				end
				job.captured = job.captured + 1
				local index = #job.list
				local old = job.previous and job.previous[index]
				local matches = old and old.itemID == rec.itemID and old.count == rec.itemCount and old.link == rec.itemLink
				if not matches then job.changed = true end
				local row = old
				if not matches then
					row = { itemID = rec.itemID, count = rec.itemCount, link = rec.itemLink,
						observedVariant = rec.observeVariant }
				end
				job.byIndex[index] = row
				job.counts[rec.itemID] = (job.counts[rec.itemID] or 0) + rec.itemCount
			end
			calls = calls + 1
			job.attach = job.attach + 1
			if job.attach > job.maxAttach then
				if job.captured < math.min(job.expected, job.maxAttach) then job.incomplete = true end
				job.index, job.attach = job.index + 1, nil
			end
		end
		if startedAt and debugprofilestop() - startedAt >= BUDGET_MS then break end
	end
	if job.index <= job.n and not job.incomplete then return end
	self:SetScript("OnUpdate", nil)
	-- Never publish a partial inbox or recurse through Scheduler -> Refresh.
	-- Missing headers or attachments get at most two retries.
	if job.incomplete then
		scan = nil
		if mailboxOpen and retryCount < 2 then
			retryCount = retryCount + 1
			ArmInboxScan(nil, true)
		end
		return
	end
	local snap = Inv.snapshots.mail
	local observedSource = job.inboxComplete and "builtin" or nil
	local changed = job.changed or #job.list ~= lastCount
		or job.inboxComplete ~= nil and snap and snap.observedSource ~= observedSource
	if changed and not ApplyList(job) then return end
	scan = nil
	if changed then Inv.Notify({ mail = true }) end
end

local function ArmScan(now)
	if scanTimer then
		if timerAt <= scanAt then return end
		-- Fresh inbox data can bring an existing half-second retry forward.
		CancelScanTimer()
	end
	if NewTimer and now < scanAt then
		if scanFrame then scanFrame:SetScript("OnUpdate", nil) end
		local timer
		timerAt = scanAt
		timer = NewTimer(scanAt - now, function()
			if scanTimer ~= timer then return end
			scanTimer, timerAt = nil, nil
			if Store.UsesSyndicator() then DiscardProviderScan(); return end
			ArmScan(Now())
		end)
		scanTimer = timer
		return
	end
	scanFrame = scanFrame or CreateFrame("Frame")
	scanFrame:SetScript("OnUpdate", StepScan)
end

ArmInboxScan = function(force, retry)
	if Store.UsesSyndicator() then DiscardProviderScan(); return end
	if not GetInboxNumItems or (not mailboxOpen and not force) then return end
	local now = Now()
	firstQueued = firstQueued or now
	scanAt = retry and (now + 0.5) or math.min(now + QUIET_TIME, firstQueued + MAX_WAIT)
	-- An inbox event can shift every mail index. Discard an interrupted scan;
	-- only a complete view from one event generation may become the snapshot.
	scan = nil
	scanFromMailbox = mailboxOpen
	if not retry then retryCount = 0 end
	ArmScan(now)
end

--- Queue a bounded scan; publication notifies listeners after the snapshot lands.
function Mail.Refresh(opts)
	ArmInboxScan(type(opts) == "table" and opts.force)
	return false
end

local function PersistThenClose()
	if not mailboxOpen then
		return
	end
	-- Finish the last take, even if close arrives before the pending scan starts.
	ArmInboxScan(true)
	mailboxOpen = false
end

local function CaptureSendAttachments()
	local items = {}
	if not GetSendMailItem then
		return items
	end
	local expiration = MailTime() + MAIL_EXPIRY
	for index = 1, MAX_SEND do
		local _, itemID, icon, count, quality = GetSendMailItem(index)
		local link = GetSendMailItemLink and GetSendMailItemLink(index)
		if (issecretvalue and issecretvalue(link)) or type(link) ~= "string" then link = nil end
		itemID = NumericID(itemID) or link and tonumber(link:match("item:(%d+)"))
		if itemID then
			items[#items + 1] = {
				itemID = itemID,
				iconTexture = icon,
				itemCount = tonumber(count) or 1,
				quality = quality,
				itemLink = link,
				expirationTime = expiration,
			}
		end
	end
	return items
end

local function ClearPendingOutgoing()
	pendingOutgoing = nil
	if not pendingFrame then return end
	pendingFrame:UnregisterEvent("MAIL_SEND_SUCCESS")
	pendingFrame:UnregisterEvent("MAIL_FAILED")
	pendingFrame:UnregisterEvent("MAIL_SUCCESS")
end

local function EnsurePendingFrame()
	if pendingFrame then
		return pendingFrame
	end
	pendingFrame = CreateFrame("Frame")
	pendingFrame:SetScript("OnEvent", function(_, event)
		-- Completion can arrive after Ready makes Store return provider-owned data.
		if event == "MAIL_FAILED" or Store.UsesSyndicator() then
			ClearPendingOutgoing()
			return
		end
		if (event == "MAIL_SEND_SUCCESS" or event == "MAIL_SUCCESS") and pendingOutgoing then
			local dest = Store.GetCharacter(pendingOutgoing.recipient)
			if dest then
				dest.mail = dest.mail or {}
				for i = 1, #pendingOutgoing.items do
					dest.mail[#dest.mail + 1] = pendingOutgoing.items[i]
				end
				Store.MarkPending(pendingOutgoing.recipient, "all")
			end
			ClearPendingOutgoing()
		end
	end)
	return pendingFrame
end

function Mail.Start()
	if started or Store.UsesSyndicator() then
		return
	end
	started = true
	if Flux.Events and Flux.Events.Register then
		local function OnOpened()
			if not mailboxOpen then inboxReported = false end
			mailboxOpen = true
			ArmInboxScan()
		end
		Flux.Events.Register("MAIL_SHOW", OnOpened)
		Flux.Events.Register("MAIL_INBOX_UPDATE", function()
			if mailboxOpen then inboxReported = true end
			ArmInboxScan()
		end)
		Flux.Events.Register("MAIL_CLOSED", PersistThenClose)
		Flux.Events.Register("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", function(_, kind)
			local e = Enum and Enum.PlayerInteractionType
			if e and kind == e.MailInfo then OnOpened() end
		end)
		Flux.Events.Register("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", function(_, kind)
			local e = Enum and Enum.PlayerInteractionType
			if e and kind == e.MailInfo then
				PersistThenClose()
			end
		end)
	end

	local resolveRecipient = Store.ResolveAccountRecipient or Store.NormalizeRecipient
	if hooksecurefunc and SendMail then
		hooksecurefunc("SendMail", function(recipient, subject)
			if Store.UsesSyndicator() then
				return
			end
			local owner = Flux.Disenchant
			if owner and owner.IsSendingTrackedNetworkMail and owner.IsSendingTrackedNetworkMail(recipient, subject) then
				if pendingOutgoing then ClearPendingOutgoing() end
				return
			end
			local full = resolveRecipient(recipient)
			if not full or not Store.HasCharacter(full) then
				return
			end
			local items = CaptureSendAttachments()
			if #items == 0 then
				return
			end
			pendingOutgoing = { recipient = full, items = items }
			local f = EnsurePendingFrame()
			f:RegisterEvent("MAIL_SEND_SUCCESS")
			f:RegisterEvent("MAIL_FAILED")
		end)
	end
	if hooksecurefunc and ReturnInboxItem then
		hooksecurefunc("ReturnInboxItem", function(mailIndex)
			if Store.UsesSyndicator() or not GetInboxHeaderInfo then
				return
			end
			local _, _, recipient, _, _, _, daysLeft, hasItem = GetInboxHeaderInfo(mailIndex)
			local full = resolveRecipient(recipient)
			if not full or not Store.HasCharacter(full) then
				return
			end
			local items = {}
			if MailHasAttachments(hasItem) then
				local expiration = MailTime() + math.floor((tonumber(daysLeft) or 30) * 24 * 60 * 60)
				local maxAttach = MaxReceiveSlots()
				for attachIndex = 1, maxAttach do
					CaptureAttachment(items, mailIndex, attachIndex, expiration)
				end
			end
			if #items == 0 then
				return
			end
			pendingOutgoing = { recipient = full, items = items }
			local f = EnsurePendingFrame()
			f:RegisterEvent("MAIL_SUCCESS")
			f:RegisterEvent("MAIL_FAILED")
		end)
	end
end
