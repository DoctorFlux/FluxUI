local _, ns = ...
local Flux = ns.Flux
local Mail, Costs = Flux.Mail, Flux.AcquisitionCosts
local Receipts = {}
Mail.AccountTransferReceipts = Receipts
local pending, workerTake

local function Reference(subject, returned)
	if issecretvalue and issecretvalue(subject) or type(subject) ~= "string" then return end
	if not subject:find("Flux Transfer ", 1, true) then return end
	local reference = subject:match("(Flux Transfer %d+%-%d+)$")
	if reference and (returned or reference == subject) then return reference end
end

function Receipts.IsTrackedSubject(subject)
	local reference = Reference(subject, true)
	return reference ~= nil and Costs.GetMailTransfer(reference) ~= nil
end

local function SameAddress(sender, expected)
	if issecretvalue and issecretvalue(sender) or type(sender) ~= "string" then return false end
	if sender == expected then return true end
	local resolve = Flux.Inventory.Store.ResolveAccountRecipient
	local name = resolve and resolve(sender)
	return name ~= nil and name == resolve(expected)
end

function Receipts.MatchesDeliveryEvidence(inbox, snapshot, row, expected)
	if row.returned or row.gm or row.money ~= 0 or row.cod ~= 0 or not row.complete
		or row.items ~= expected.stackCount or not SameAddress(row.sender, expected.sender) then return false end
	local counts = {}
	for _, attachment in ipairs(row.attachments) do
		local identity = Costs.GetIdentity(attachment.link)
		local itemID = identity and tonumber(identity:match("^item:(%d+)"))
		local quantity = attachment.quantity
		if not itemID or attachment.itemID ~= nil and attachment.itemID ~= itemID
			or type(quantity) ~= "number" or quantity < 1 or quantity % 1 ~= 0 then return false end
		counts[identity] = (counts[identity] or 0) + quantity
	end
	for identity, quantity in pairs(expected.items) do
		if counts[identity] ~= quantity then return false end
		counts[identity] = nil
	end
	return not next(counts) and inbox.Verify(snapshot, row)
end

local function Header(index)
	local _, _, sender, subject, money, cod, _, count, _, returned, _, _, gm = GetInboxHeaderInfo(index)
	if issecretvalue and (issecretvalue(sender) or issecretvalue(subject) or issecretvalue(returned) or issecretvalue(money)
		or issecretvalue(cod) or issecretvalue(count) or issecretvalue(gm)) then return false end
	-- A loaded index can still have no readable header while the inbox updates.
	if type(subject) ~= "string" then return false end
	local reference = Reference(subject, returned == true)
	local storage, parcelID, relay = Flux.MailStorage
	if not reference and storage and storage.GetCostParcel then
		parcelID, reference, relay = storage.GetCostParcel(sender, subject, money, cod, returned, gm)
	end
	if relay then return nil, nil, count or 0, false, Costs.GetCurrentOwner(), parcelID, relay end
	if not reference then return end
	if gm or (money or 0) ~= 0 or (cod or 0) ~= 0 then return nil, reference, nil, nil, nil, parcelID end
	local shipment = Costs.GetMailTransfer(reference)
	if not shipment then return nil, reference, nil, nil, nil, parcelID end
	local owner = Costs.GetCurrentOwner()
	local recipient = returned and shipment.sender or shipment.recipient
	local origin = returned and shipment.recipientAddress or shipment.senderAddress
	if owner ~= recipient or not parcelID and not SameAddress(sender, origin) then
		return nil, reference, nil, nil, nil, parcelID
	end
	return shipment, reference, count or 0, returned == true, recipient, parcelID
end

local function Counts(index, expectedSlots, normalize)
	local totals, slots, count = {}, {}, 0
	for i = 1, ATTACHMENTS_MAX_RECEIVE or 12 do
		local name, itemID, texture, quantity, _, _, currency = GetInboxItem(index, i)
		local link = GetInboxItemLink(index, i)
		if issecretvalue and (issecretvalue(link) or issecretvalue(name) or issecretvalue(currency)
			or issecretvalue(itemID) or issecretvalue(texture) or issecretvalue(quantity)) then return end
		if link then
			if normalize then link = normalize(link) end
			local identity = Costs.GetIdentity(link)
			if not identity or currency or type(quantity) ~= "number" or quantity < 1 or quantity % 1 ~= 0 then return end
			local linkID = tonumber(identity:match("^item:(%d+)"))
			if not linkID or itemID ~= nil and itemID ~= linkID then return end
			slots[i] = {identity = identity, quantity = quantity, itemID = linkID}
			totals[identity] = (totals[identity] or 0) + quantity
			count = count + 1
		elseif name or itemID or texture or currency or type(quantity) == "number" and quantity > 0 then
			return
		elseif HasInboxItem then
			local present = HasInboxItem(index, i)
			if issecretvalue and issecretvalue(present) or present == true then return end
		end
	end
	if count == expectedSlots then return totals, slots end
end

local function CurrentCounts(attempt)
	if not MailFrame or not MailFrame:IsShown() then return end
	local shown, total = GetInboxNumItems()
	if issecretvalue and (issecretvalue(shown) or issecretvalue(total)) or type(shown) ~= "number" then return end
	local index, slots
	for i = 1, shown do
		local shipment, reference, count, returned, _, parcelID, relay = Header(i)
		if shipment == false then return end
		if (parcelID or reference) == attempt.envelopeKey then
			if index or shipment ~= attempt.shipment or relay ~= attempt.relay or returned ~= attempt.returned then return end
			index, slots = i, count
		end
	end
	if index then return Counts(index, slots, attempt.normalize) end
	if total == shown then return {} end
end

local function NotifySettlement()
	local context = ns.MailStorageContext
	if not (context and context.Emit) then return end
	local function Publish() context:Emit("ACCOUNT_STORAGE_TRANSFER_CHANGED") end
	if Flux.Timer and Flux.Timer.After then Flux.Timer.After(0, Publish) else Publish() end
end

local function Finish(settled)
	if not pending then return end
	local attempt = pending
	pending = nil
	if attempt.timer then attempt.timer:Cancel() end
	for event, handler in pairs(attempt.events) do Flux.Events.Unregister(event, handler) end
	attempt.finished, attempt.settled = true, settled == true
	if settled then NotifySettlement() end
	if attempt.resume then attempt.resume() end
end

local function Cancel()
	Finish(false)
end

local function Settle()
	local attempt = pending
	if not attempt or not attempt.success then return end
	local after = CurrentCounts(attempt)
	if not after then return end
	for identity in pairs(after) do
		if not attempt.envelopeBefore[identity] then return end
	end
	local received, picks, complete = {}, {}, true
	for identity, quantity in pairs(attempt.envelopeBefore) do
		local pick = attempt.picks[identity]
		local taken, expected = quantity - (after[identity] or 0), pick and pick.quantity or 0
		if taken < 0 or taken > expected or not attempt.bulkStorage and taken ~= expected then return end
		if taken < expected then complete = false end
		if taken > 0 then
			received[identity] = taken
			picks[identity] = {before = pick.before, quantity = taken}
		end
	end
	if not next(received) then return end
	local bags = attempt.transfer.BagStock(received, nil, Costs.GetIdentity)
	for key, quantity in pairs(received) do
		if (bags[key] or 0) < (attempt.before[key] or 0) + quantity then return end
	end
	local settled
	if attempt.relay then
		settled = Flux.MailStorage.RecordRelayCostPickup(attempt.envelopeKey, attempt.recipient, received)
	else
		local known, copper
		settled, known, copper = Costs.ReceiveMailTransfer(attempt.reference, attempt.recipient, attempt.returned, picks)
		local account = Flux.AccountInventory
		if settled and account and account.RecordStorageTransferReceipt then
			account.RecordStorageTransferReceipt({reference = attempt.reference, shipment = attempt.shipment,
				returned = attempt.returned, delivery = attempt.delivery, bags = received}, known, copper)
		end
	end
	if complete or not settled then
		Finish(settled)
	else
		for identity, quantity in pairs(received) do
			local pick = attempt.picks[identity]
			attempt.envelopeBefore[identity] = attempt.envelopeBefore[identity] - quantity
			attempt.before[identity] = (attempt.before[identity] or 0) + quantity
			pick.before, pick.quantity = pick.before - quantity, pick.quantity - quantity
		end
		NotifySettlement()
	end
end

local function Success(_, itemID)
	if pending and (not issecretvalue or not issecretvalue(itemID))
		and (itemID == nil or pending.itemIDs[itemID]) then
		pending.success = true
		Settle()
	end
end

local function Failed(_, itemID)
	if pending and (not issecretvalue or not issecretvalue(itemID))
		and (itemID == nil or pending.itemIDs[itemID]) then
		if pending.bulkStorage then
			-- A rejected attachment can precede the success and updates for its siblings.
			pending.failed = true
			Settle()
		else
			Cancel()
		end
	end
end

local function ObserveTake(index, slot, resume)
	if issecretvalue and (issecretvalue(index) or issecretvalue(slot)) or type(index) ~= "number" or index < 1 then return end
	if not (GetInboxHeaderInfo and GetInboxItem and GetInboxItemLink and GetInboxNumItems) then return end
	if pending then Settle() end
	if pending and pending.failed and not (C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending()) then
		Cancel()
	end
	if pending then return end
	local shipment, reference, slots, returned, recipient, parcelID, relay = Header(index)
	if not recipient or not (shipment or relay) then return end
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	if not transfer or not transfer.BagStock or not Flux.Events or not Flux.Events.Unregister
		or parcelID and storage.IsBusy and storage.IsBusy()
		or relay and not storage.RecordRelayCostPickup then return end
	local normalize = parcelID and transfer.Identity
	if parcelID and not normalize then return end
	local before, attachments = Counts(index, slots, normalize)
	if not before or slot and not attachments[slot] then return end
	if shipment and not parcelID then
		for identity, item in pairs(shipment.items) do
			if (before[identity] or 0) ~= item.remaining then return end
		end
	end
	for identity, quantity in pairs(before) do
		if shipment then
			local item = shipment.items[identity]
			if not item or quantity > item.remaining then return end
		elseif type(relay[identity]) == "table" then
			local available = 0
			for _, count in pairs(relay[identity]) do available = available + count end
			if quantity > available then return end
		end
	end
	local picks, bags, itemIDs = {}, {}, {}
	for i, attachment in pairs(attachments) do
		if not slot or slot == i then
			local identity, quantity = attachment.identity, attachment.quantity
			local pick = picks[identity] or {before = shipment and shipment.items[identity].remaining or before[identity], quantity = 0}
			picks[identity], pick.quantity = pick, pick.quantity + quantity
			bags[identity] = (bags[identity] or 0) + quantity
			if attachment.itemID then itemIDs[attachment.itemID] = true end
		end
	end
	if not next(picks) then return end
	local attempt = {shipment = shipment, relay = relay, reference = reference, returned = returned, recipient = recipient,
		delivery = parcelID and "storage" or nil, envelopeKey = parcelID or reference, envelopeBefore = before, normalize = normalize,
		bulkStorage = parcelID ~= nil and slot == nil,
		picks = picks, bags = bags, before = transfer.BagStock(bags, nil, Costs.GetIdentity), itemIDs = itemIDs, transfer = transfer,
		resume = resume,
		events = {MAIL_SUCCESS = Success, MAIL_FAILED = Failed, MAIL_INBOX_UPDATE = Settle,
			BAG_UPDATE_DELAYED = Settle, MAIL_CLOSED = Cancel}}
	pending = attempt
	for event, handler in pairs(attempt.events) do Flux.Events.Register(event, handler) end
	if C_Timer and C_Timer.NewTimer then
		attempt.timer = C_Timer.NewTimer(10, function() if pending == attempt then Cancel() end end)
	end
	return attempt
end

function Receipts.Take(index, slot, resume)
	local attempt = ObserveTake(index, slot, resume)
	if not attempt then return end
	workerTake = true
	TakeInboxItem(index, slot)
	workerTake = nil
	return attempt
end

if hooksecurefunc then
	if TakeInboxItem then hooksecurefunc("TakeInboxItem", function(index, slot)
		if not workerTake then ObserveTake(index, slot) end
	end) end
	if AutoLootMailItem then hooksecurefunc("AutoLootMailItem", function(index) ObserveTake(index) end) end
end
