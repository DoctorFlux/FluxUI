local now, player = 1760000000, "Player-1-00000001"
local buyerGUID, bankerGUID = player, "Player-1-00000002"
function UnitGUID() return player end
function GetCurrentRegion() return 1 end
function GetServerTime() return now end

local sync, draft, carried, hooks, events = {}, {}, {}, {}, {}
local boxes = {}
local unreadableSlot, unreadableItemID, unreadableHeader
MailFrame = {IsShown = function() return true end}
SendMailFrame = MailFrame
function hooksecurefunc(name, callback) hooks[name] = callback end
function GetInboxNumItems() return #boxes, #boxes end
function GetInboxHeaderInfo(index)
	local box = boxes[index]
	if index == unreadableHeader then return end
	if box then return nil, nil, box.sender, box.subject, 0, box.cod or 0, 29, #box.items, nil, box.returned end
end
function GetInboxItem(index, slot)
	if index == 1 and slot == unreadableSlot then return nil, unreadableItemID, 1, 1 end
	local item = boxes[index] and boxes[index].items[slot]
	if item then return "Dreamfoil", item.id, 1, item.quantity end
end
function GetInboxItemLink(index, slot)
	local item = boxes[index] and boxes[index].items[slot]
	return item and item.link
end
function TakeInboxItem(index, slot)
	if hooks.TakeInboxItem then hooks.TakeInboxItem(index, slot) end
end
function AutoLootMailItem(index)
	if hooks.AutoLootMailItem then hooks.AutoLootMailItem(index) end
end
local function Emit(name, ...)
	if events[name] then events[name](name, ...) end
end
local function Owner()
	local buyer = player == buyerGUID
	return buyer and "Buyer-Realm" or "Banker-Realm"
end
local default = "|Hitem:13463:0:0|h[Dreamfoil]|h"
local variant = "|Hitem:13463:0:9|h[Different variant]|h"
local identity = function(link) return link:match("|H([^|]+)|h") end
local stacks = {{itemID = 13463, hyperlink = default, stackCount = 3, isBound = false},
	{itemID = 13463, hyperlink = default, stackCount = 2, isBound = false}}
local account, cost, buyer, banker = {}
local Flux = {
	Client = {branch = "retail"}, AccountInventory = account,
	Inventory = {Store = {GetSyncDB = function() return sync end, GetCurrentCharacterName = Owner}},
	Item = {GetInfo = function(item) return "Dreamfoil", type(item) == "string" and item or default,
		nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 0 end},
	Container = {GetItemInfo = function(_, slot) return stacks[slot] end},
	Events = {
		Register = function(event, callback) events[event] = callback end,
		Unregister = function(event, callback) assert(events[event] == callback); events[event] = nil end,
	},
	Mail = {
		FillDraft = function(recipient, subject) draft.recipient, draft.subject = recipient, subject; return true end,
		AttachBagItem = function(_, slot)
			local stack = stacks[slot]
			draft[#draft + 1] = {identity = identity(stack.hyperlink), count = stack.stackCount}
			return true
		end,
	},
	MailStorage = {
		IsOpen = function() return true end, IsBusy = function() return false end,
		Recipients = function() return {{profileKey = "Banker-Realm", address = "Banker-Realm", eligible = true}} end,
		Transfer = {
			DraftReady = function() return next(draft) == nil end,
			Draft = function() return {draft[1], draft[2]} end,
			HasMoney = function() return false end,
			Identity = identity,
			BagStock = function(wanted)
				local result = {}
				for key in pairs(wanted) do result[key] = carried[key] end
				return result
			end,
		},
	},
}
local ns = {Flux = Flux}
local function Load(path) assert(loadfile(path))("_FluxUI", ns) end
Load("Inventory/AcquisitionCosts.lua")
cost = Flux.AcquisitionCosts
buyer, banker = cost.OwnerForGUID(buyerGUID), cost.OwnerForGUID(bankerGUID)
function account.GetCharacters() return {{id = Owner(), key = Owner(), current = true}} end
function account.GetStorageDestination()
	return {id = "Banker-Realm", key = "Banker-Realm", costOwner = banker}, "stockpile", 20, true
end
Load("Mail/AccountTransfer.lua")
Load("Mail/AccountTransferReceipts.lua")
local receipts = Flux.Mail.AccountTransferReceipts
local canonical, special = cost.GetIdentity(default), cost.GetIdentity(variant)
assert(cost.RecordAcquisition({id = "auction1", owner = buyer, identity = "item:13463", quantity = 5,
	copper = 17, at = now, confirmed = true, source = "auction"}))
assert(cost.RecordAcquisition({id = "auction2", owner = buyer, identity = special, quantity = 2,
	copper = 44, at = now, confirmed = true, source = "auction"}))
local rows = {}
for i, stack in ipairs(stacks) do
	rows[i] = {itemID = 13463, identity = canonical, owner = Owner(), source = "bags", container = 0,
		slot = i, quantity = stack.stackCount}
end
local plan = assert(account.PreviewStorageTransfer(rows))
assert(account.BeginStorageTransfer(plan) and account.StageNextStorageParcel(plan, 1) == 2)
local subject = draft.subject
assert(subject and not cost.GetMailTransfer(subject), "staging leaves ownership intact")
account.ObserveStorageTransferSend("Banker-Realm", subject)
account.ConfirmStorageTransferSend(false)
assert(not cost.GetMailTransfer(subject) and cost.GetSummary("item:13463", buyer).remainingCopper == 17
	and #account.GetStorageTransferHistory() == 0)
account.ObserveStorageTransferSend("Banker-Realm", subject)
account.ConfirmStorageTransferSend(true)
assert(cost.GetMailTransfer(subject).remaining == 5)
local sent = account.GetStorageSentHistory()[1]
assert(sent.stockpile[canonical] and cost.GetMailTransfer(subject).items[canonical].stockpile,
	"confirmation preserves the stockpile policy route in both sender history and receipt metadata")
assert(sent.costKnown == 5 and sent.costCopper == 17, "sent history shows the acquisition cost moved into transit")
assert(cost.GetPendingMailTransfers()[1].reference == subject and not cost.GetPendingMailTransfers()[1].receivedByCurrent)
assert(cost.GetSummary("item:13463", buyer).known == 0 and cost.GetSummary("item:13463", banker).known == 0)
assert(cost.GetSummary("item:13463").remainingCopper == 17)

local function Attachment(link, quantity) return {link = link, quantity = quantity, id = 13463} end
local box = {sender = "Buyer-Realm", subject = subject, items = {Attachment(default, 3), Attachment(default, 2)}}
boxes[1] = box
player = bankerGUID
Load("Inventory/AcquisitionCosts.lua")
cost = Flux.AcquisitionCosts
Load("Mail/AccountTransferReceipts.lua")
receipts = Flux.Mail.AccountTransferReceipts
assert(cost.GetMailTransfer(subject).remaining == 5, "the sent transfer survives a ledger reload on the banker")
assert(cost.GetPendingMailTransfers()[1].receivedByCurrent)
box.sender = "Unrelated-Realm"
receipts.Take(1, 1)
assert(not events.MAIL_SUCCESS)
box.sender = "Buyer-Realm"
box.cod = 200
receipts.Take(1, 1)
assert(not events.MAIL_SUCCESS)
box.cod = nil
box.items[1] = Attachment(variant, 3)
receipts.Take(1, 1)
assert(not events.MAIL_SUCCESS)
box.items[1] = Attachment(default, 3)
local wake
local firstTake = assert(receipts.Take(1, 1, function() wake = true end))
Emit("MAIL_FAILED", 13463)
assert(wake and firstTake.finished and not firstTake.settled)
assert(not events.MAIL_SUCCESS and cost.GetMailTransfer(subject).remaining == 5)
assert(#account.GetStorageTransferHistory() == 1, "failed collection records only the earlier confirmed send")
wake = nil
local secondTake = assert(receipts.Take(1, 1, function() wake = true end))
Emit("MAIL_SUCCESS", 14341)
table.remove(box.items, 1)
Emit("MAIL_INBOX_UPDATE")
assert(cost.GetMailTransfer(subject).remaining == 5, "an unrelated success and removed stack are insufficient")
Emit("MAIL_SUCCESS", 13463)
assert(not wake and not secondTake.finished and cost.GetMailTransfer(subject).remaining == 5,
	"attachment removal without carried gain cannot move cost or resume the worker")
assert(#account.GetStorageTransferHistory() == 1, "inbox-only evidence cannot create a receipt entry")
carried[canonical] = 3
Emit("BAG_UPDATE_DELAYED")
assert(wake and secondTake.settled and cost.GetMailTransfer(subject).remaining == 2)
assert(cost.GetSummary("item:13463", banker).remainingCopper == 10)
local receipt = account.GetStorageTransferHistory()[1]
assert(receipt.direction == "received" and receipt.reference == subject and receipt.quantity == 3
	and receipt.items[canonical] == 3 and receipt.costKnown == 3 and receipt.costCopper == 10
	and receipt.sender == "Buyer-Realm" and receipt.recipient == "Banker-Realm" and receipt.stockpile[canonical],
	"the verified receipt records exact items and their settled acquisition basis")
Emit("MAIL_SUCCESS", 13463)
assert(cost.GetSummary("item:13463", banker).known == 3, "a duplicate event cannot move the same cost twice")
assert(#account.GetStorageTransferHistory() == 2, "a duplicate event cannot append another receipt")
AutoLootMailItem(1)
boxes[1], carried[canonical] = nil, 5
Emit("MAIL_SUCCESS", nil)
assert(not cost.GetMailTransfer(subject))
assert(#cost.GetPendingMailTransfers() == 0)
assert(cost.GetSummary("item:13463", banker).remainingCopper == 17 and cost.GetSummary(special, buyer).remainingCopper == 44)
local secondReceipt = account.GetStorageTransferHistory()[1]
assert(secondReceipt.batch == receipt.batch and secondReceipt.quantity == 2 and secondReceipt.costCopper == 7
	and secondReceipt.stockpile[canonical],
	"both confirmed partial collections retain the same mail reference")

player = buyerGUID
local returned = "Flux Transfer 1760000000-2"
assert(cost.SendMailTransfer(returned, {sender = buyer, recipient = banker,
	senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm", items = {[special] = 2}}))
assert(cost.GetSummary(special, buyer).known == 0)
boxes[1] = {sender = "Banker-Realm", subject = "Returned: " .. returned, returned = true,
	items = {Attachment(variant, 2)}}
TakeInboxItem(1, 1)
carried[special] = 2
unreadableHeader = 1
Emit("MAIL_SUCCESS", 13463)
local stillInTransit = cost.GetMailTransfer(returned)
assert(stillInTransit and stillInTransit.remaining == 2, "a loaded but unreadable header cannot prove an envelope is gone")
unreadableHeader = nil
Emit("MAIL_INBOX_UPDATE")
assert(cost.GetMailTransfer(returned).remaining == 2, "reading the same envelope leaves the pending cost intact")
boxes[1] = nil
Emit("MAIL_INBOX_UPDATE")
assert(not cost.GetMailTransfer(returned) and cost.GetSummary(special, buyer).remainingCopper == 44)
Load("Mail/AccountTransfer.lua")
local returnedReceipt = account.GetStorageTransferHistory()[1]
assert(returnedReceipt.direction == "returned" and returnedReceipt.reference == returned and returnedReceipt.costCopper == 44
	and returnedReceipt.sender == "Banker-Realm" and returnedReceipt.recipient == "Buyer-Realm"
	and not returnedReceipt.stockpile and #account.GetStorageSentHistory() == 1,
	"older unmarked transfers retain their direction and are never attributed to a stockpile policy")

local opaque = "item:2665"
for _, acquisition in ipairs({{id = "donation", copper = 0}, {id = "unpriced"}}) do
	assert(cost.RecordAcquisition({id = acquisition.id, owner = buyer, identity = opaque, quantity = 1,
		copper = acquisition.copper, at = now, confirmed = true, source = "vendor"}))
end
local mixed = "Flux Transfer 1760000000-3"
assert(cost.SendMailTransfer(mixed, {sender = buyer, recipient = banker,
	senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm", items = {[opaque] = 2}}))
player = bankerGUID
assert(cost.ReceiveMailTransfer(mixed, banker, false, {[opaque] = {before = 2, quantity = 1}}))
assert(not cost.ReceiveMailTransfer(mixed, banker, false, {[opaque] = {before = 2, quantity = 1}}))
assert(cost.ReceiveMailTransfer(mixed, banker, false, {[opaque] = {before = 1, quantity = 1}}))
local mixedSummary = cost.GetSummary(opaque, banker)
assert(mixedSummary.known == 1 and mixedSummary.unknown == 1 and mixedSummary.remainingCopper == 0)

player = buyerGUID
local ordinaryLink = "|Hitem:777:0:0|h[Ordinary non-variant]|h"
local ordinary = cost.GetIdentity(ordinaryLink)
local previousGetInfo = Flux.Item.GetInfo
Flux.Item.GetInfo = function(id)
	if id == 777 then return "Ordinary non-variant", ordinaryLink end
	return previousGetInfo(id)
end
for i, lot in ipairs({{key = ordinary, quantity = 2, copper = 14}, {key = "item:777", quantity = 3, copper = 9}}) do
	assert(cost.RecordAcquisition({id = "alias-purchase" .. i, owner = buyer, identity = lot.key, quantity = lot.quantity,
		copper = lot.copper, at = now, confirmed = true, source = "auction"}))
end
local aliases = "Flux Transfer 1760000000-4"
local shipment = {sender = buyer, recipient = banker, senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm",
	items = {[ordinary] = 5}}
assert(cost.SendMailTransfer(aliases, shipment))
assert(cost.GetStockSummary(ordinary, buyer).known == 0 and cost.GetStockSummary(ordinary).remainingCopper == 23)
player = bankerGUID
assert(cost.ReceiveMailTransfer(aliases, banker, false, {[ordinary] = {before = 5, quantity = 3}}))
local partial = cost.GetStockSummary(ordinary, banker)
assert(partial.known == 3 and partial.remainingCopper == 17)
assert(cost.ReceiveMailTransfer(aliases, banker, false, {[ordinary] = {before = 2, quantity = 2}}))
local received = cost.GetStockSummary("item:777", banker)
assert(received.known == 5 and received.remainingCopper == 23 and received.acquired == 5)
player = buyerGUID
assert(not cost.SendMailTransfer(aliases, shipment), "a confirmed shipment reference is used only once")

local legacy = "Flux Transfer 1760000000-5"
local transit = "mail:" .. legacy .. ":" .. special
assert(cost.Reconcile({id = transit .. ":sent", owner = buyer, destination = transit, identity = special,
	quantity = 2, at = now, source = "account-mail", confirmed = true}))
sync.AcquisitionCosts.scopes["retail:1"].mailTransfers[legacy] = {sender = buyer, recipient = banker,
	items = {[special] = {source = special, remaining = 2, transit = transit}}, remaining = 2}
player = bankerGUID
assert(cost.ReceiveMailTransfer(legacy, banker, false, {[special] = {before = 2, quantity = 2}}))
assert(cost.GetStockSummary(special, banker).remainingCopper == 44)
do
	local entry = {world = "retail:1:realm:alliance", reference = "FL-NET-42-1", phase = "sent",
		sender = "Buyer-Realm", recipient = "Banker-Realm", orderID = 42, createdAt = now - 20,
		identity = ordinary, quantity = 2, at = now}
	assert(not account.RecordConfirmedLogisticsMail(entry), "a requested send is not history")
	entry.confirmed = true
	assert(account.RecordConfirmedLogisticsMail(entry) and not account.RecordConfirmedLogisticsMail(entry))
	entry.orderID, entry.quantity = 43, 3
	assert(account.RecordConfirmedLogisticsMail(entry), "another order in the same envelope is part of the same parcel")
	local parcel = account.GetStorageSentHistory()[1]
	assert(parcel.reference == entry.reference and parcel.items[ordinary] == 5 and parcel.quantity == 5
		and parcel.orders[42] and parcel.orders[43] and not parcel.direction)
	entry.phase, entry.costKnown, entry.costCopper = "received", 3, 0
	assert(account.RecordConfirmedLogisticsMail(entry), "a verified receipt has its own direction and cost")
	Load("Mail/AccountTransfer.lua")
	local sent, received
	for _, record in ipairs(account.GetStorageTransferHistory()) do
		if record.reference == entry.reference then
			if record.direction == "received" then received = record else sent = record end
		end
	end
	assert(received and received.quantity == 3 and received.costKnown == 3 and received.costCopper == 0
		and sent and sent.quantity == 5 and sent.orders[42],
		"both confirmed records survive module reload without changing the costs ledger")
end
do
	player = buyerGUID
	local previousLimit = ATTACHMENTS_MAX_SEND
	ATTACHMENTS_MAX_SEND = 1
	for index, lot in ipairs({
		{key = ordinary, quantity = 3, copper = 5},
		{key = ordinary, quantity = 2},
		{key = ordinary, quantity = 1, copper = 0},
		{key = "item:777", quantity = 4, copper = 400},
	}) do
		assert(cost.RecordAcquisition({id = "fifo-preview-" .. index, owner = buyer, identity = lot.key,
			quantity = lot.quantity, copper = lot.copper, at = now, confirmed = true, source = "auction"}))
	end
	local rows = {}
	for index, quantity in ipairs({1, 4, 3, 2}) do
		stacks[index] = {itemID = 777, hyperlink = ordinaryLink, stackCount = quantity, isBound = false}
		rows[index] = {itemID = 777, identity = ordinary, owner = Owner(), source = "bags",
			container = 0, slot = index, quantity = quantity}
	end
	local revision = cost.GetRevision()
	local plan = assert(account.PreviewStorageTransfer(rows))
	assert(#plan.parcels == 4 and plan.covered == 8 and plan.copper == 405)
	assert(cost.GetRevision() == revision and cost.GetStockSummary(ordinary, buyer).remainingCopper == 405,
		"preview never debits stock")
	local expected = {{1, 1}, {2, 4}, {3, 200}, {2, 200}}
	for index, parcel in ipairs(plan.parcels) do
		assert(parcel.covered == expected[index][1] and parcel.copper == expected[index][2],
			"preview keeps FIFO order, unknown and zero-cost lots, and the partial lot remainder")
		local sent, known, copper = cost.SendMailTransfer("fifo-preview-" .. index, {
			sender = buyer, recipient = banker, senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm",
			items = {[ordinary] = parcel.quantity},
		})
		assert(sent and known == parcel.covered and copper == parcel.copper,
			"each parcel preview agrees with the confirmed sender debit")
	end
	ATTACHMENTS_MAX_SEND = previousLimit
end
do
	local listeners, timers = {}, {}
	Flux.Events.Register = function(event, callback)
		listeners[event] = listeners[event] or {}
		table.insert(listeners[event], callback)
	end
	Flux.Events.Unregister = function(event, callback)
		for index, current in ipairs(listeners[event] or {}) do
			if current == callback then table.remove(listeners[event], index); break end
		end
	end
	Flux.Timer = {After = function(_, callback) table.insert(timers, callback) end}
	Flux.Mail.IsStorageMail = function() return false end
	Enum = {PlayerInteractionType = {MailInfo = 17, Banker = 8}}
	local function Fire(event, interaction)
		for _, callback in ipairs(listeners[event]) do callback(event, interaction) end
		while #timers > 0 do table.remove(timers, 1)() end
	end
	Load("Mail/Inbox.lua")
	Load("Mail/AccountTransfer.lua")
	player, draft, boxes = buyerGUID, {}, {}
	now = now + 60
	assert(cost.RecordAcquisition({id = "delivery-proof-lot", owner = buyer, identity = canonical, quantity = 4,
		copper = 41, at = now, confirmed = true, source = "auction"}))
	stacks[1] = {itemID = 13463, hyperlink = default, stackCount = 3, isBound = false}
	local selected = {itemID = 13463, identity = canonical, owner = Owner(), source = "bags",
		container = 0, slot = 1, quantity = 3}
	local plan = assert(account.PreviewStorageTransfer(selected))
	assert(account.BeginStorageTransfer(plan) and account.StageNextStorageParcel(plan, 1) == 1)
	local subject = assert(draft.subject)
	account.ObserveStorageTransferSend("Banker-Realm", subject)
	local saved = sync.AccountMailBatches.active["Buyer-Realm"]
	local expected = {id = 13463, link = default, quantity = 3}
	local exact = {sender = "Buyer-Realm", subject = subject, items = {expected}}
	boxes = {exact}
	Fire("MAIL_SHOW")
	assert(not saved.deliveryObservedAt and not Flux.Mail.Inbox.GetSnapshot(),
		"the sender does not start an inbox scan for a recipient's proof")
	Fire("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", Enum.PlayerInteractionType.MailInfo)
	assert(not select(7, account.GetStorageTransferPlan()), "closing a native visit keeps the issued send blocked")
	Fire("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", Enum.PlayerInteractionType.MailInfo)
	assert(select(7, account.GetStorageTransferPlan()), "native reopen offers review of the unresolved send")
	Fire("MAIL_CLOSED")
	player = bankerGUID
	local nativeCount = GetInboxNumItems
	GetInboxNumItems = function() return 1, 2 end
	Fire("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", Enum.PlayerInteractionType.Banker)
	assert(not Flux.Mail.Inbox.GetSnapshot(), "unrelated native interactions leave the proof observer inactive")
	Fire("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", Enum.PlayerInteractionType.MailInfo)
	assert(Flux.Mail.Inbox.GetSnapshot(), "native open registers the delivery observer")
	assert(not saved.deliveryObservedAt, "a partial inbox does not establish a unique envelope")
	local partial = Flux.Mail.Inbox.GetSnapshot()
	Fire("MAIL_SHOW")
	assert(Flux.Mail.Inbox.GetSnapshot() == partial, "duplicate open preserves the current proof scan")
	Fire("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", Enum.PlayerInteractionType.MailInfo)
	assert(not Flux.Mail.Inbox.GetSnapshot(), "native close clears the proof scan")
	Fire("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", Enum.PlayerInteractionType.MailInfo)
	GetInboxNumItems = nativeCount
	boxes = {exact, exact}
	Fire("MAIL_INBOX_UPDATE")
	assert(not saved.deliveryObservedAt, "duplicate subjects are ambiguous")
	for _, invalid in ipairs({
		{sender = "Other-Realm", subject = subject, items = {expected}},
		{sender = "Buyer-Realm", subject = subject, items = {{id = 13463, link = variant, quantity = 3}}},
		{sender = "Buyer-Realm", subject = subject, items = {{id = 13463, link = default, quantity = 2}}},
		{sender = "Buyer-Realm", subject = subject, cod = 1, items = {expected}},
	}) do
		boxes = {invalid}
		Fire("MAIL_INBOX_UPDATE")
		assert(not saved.deliveryObservedAt)
	end
	boxes = {exact}
	local revision = cost.GetRevision()
	Fire("MAIL_INBOX_UPDATE")
	assert(saved.deliveryObservedAt == now and cost.GetRevision() > revision and cost.GetMailTransfer(subject).remaining == 3
		and cost.GetSummary(canonical, buyer).remainingCopper == 11 and saved.costCopper == 30,
		"the exact recipient parcel puts the original FIFO cost into transit")
	revision = cost.GetRevision()
	now = now + 1
	Fire("MAIL_INBOX_UPDATE")
	assert(saved.deliveryObservedAt == now - 1 and not Flux.Mail.Inbox.GetSnapshot() and cost.GetRevision() == revision,
		"the observer detaches as soon as its final candidate is verified")
	local before = cost.GetStockSummary(canonical, banker)
	local attempt = assert(receipts.Take(1, 1))
	boxes = {}
	carried[canonical] = (carried[canonical] or 0) + 3
	Fire("MAIL_SUCCESS")
	assert(attempt.settled and not cost.GetMailTransfer(subject)
		and cost.GetStockSummary(canonical, banker).remainingCopper == (before.remainingCopper or 0) + 30,
		"paid basis reaches the recipient only after confirmed pickup")
	revision = cost.GetRevision()
	Fire("MAIL_CLOSED")
	player, draft = buyerGUID, {}
	Load("Mail/AccountTransfer.lua")
	local recovered, index, blocked, unresolved, _, reference, reviewable, observed = account.GetStorageTransferPlan()
	assert(blocked and unresolved and reviewable and reference == subject and observed == now - 1)
	assert(account.SkipUnverifiedStorageParcel(recovered, index))
	local archived
	for _, row in ipairs(account.GetStorageTransferHistory()) do
		if row.reference == subject then archived = row; break end
	end
	assert(archived and archived.unverified and archived.deliveryObservedAt == observed and not archived.sentAt
		and archived.costKnown == 3 and archived.costCopper == 30)
	local late = {}
	for key, value in pairs(archived) do late[key] = value end
	late.reference, late.deliveryObservedAt = "Flux Transfer 1760000000-999", nil
	table.insert(sync.AccountMailBatches.unverified, 1, late)
	exact.subject = late.reference
	boxes = {exact}
	player = bankerGUID
	Fire("MAIL_SHOW")
	assert(late.deliveryObservedAt == now and not cost.GetMailTransfer(late.reference)
		and cost.GetRevision() == revision, "delivery evidence can qualify after the sender skipped a parcel")
	Fire("MAIL_CLOSED")

	player, draft = buyerGUID, {}
	stacks[1].stackCount, selected.quantity = 1, 1
	plan = assert(account.PreviewStorageTransfer(selected))
	assert(account.BeginStorageTransfer(plan) and account.StageNextStorageParcel(plan, 1) == 1)
	local skippedSubject = assert(draft.subject)
	account.ObserveStorageTransferSend("Banker-Realm", skippedSubject)
	local submitted = sync.AccountMailBatches.active["Buyer-Realm"]
	assert(submitted.costProof)
	assert(not cost.ConfirmObservedMailTransfer(skippedSubject, {
		sender = buyer, recipient = banker, senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm",
		items = {[canonical] = 1},
	}, submitted.costProof), "the recovery entry point checks the active recipient identity")
	Load("Mail/AccountTransfer.lua")
	draft = {}
	recovered, index = account.GetStorageTransferPlan()
	assert(account.SkipUnverifiedStorageParcel(recovered, index))
	local skipped = sync.AccountMailBatches.unverified[1]
	assert(skipped.reference == skippedSubject and skipped.costProof and not skipped.deliveryObservedAt)
	boxes = {{sender = "Buyer-Realm", subject = skippedSubject, items = {{id = 13463, link = default, quantity = 1}}}}
	player = bankerGUID
	Fire("MAIL_SHOW")
	assert(skipped.deliveryObservedAt == now and skipped.costKnown == 1 and skipped.costCopper == 11
		and not skipped.costProof and cost.GetMailTransfer(skippedSubject).remaining == 1,
		"an exact delivery can reserve costs after manual recovery skipped the parcel")
	Fire("MAIL_CLOSED")

	player = buyerGUID
	local storageIdentity, storageReference = "item:1122:0:0", "storage-deposit:bulk-proof"
	assert(cost.RecordAcquisition({id = "storage-bulk-lot", owner = buyer, identity = storageIdentity, quantity = 3,
		copper = 31, at = now, confirmed = true, source = "auction"}))
	assert(cost.SendMailTransfer(storageReference, {sender = buyer, recipient = banker,
		senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm", items = {[storageIdentity] = 3}}))
	function Flux.MailStorage.GetCostParcel(sender, subject)
		if sender == "Buyer-Realm" and (subject == "Parcel one" or subject == "Parcel two") then
			return subject, storageReference
		end
	end
	player = bankerGUID
	local item = {id = 1122, link = "|Hitem:1122:0:0|h[Material]|h", quantity = 1}
	boxes = {
		{sender = "Buyer-Realm", subject = "Parcel one", items = {item, item}},
		{sender = "Buyer-Realm", subject = "Parcel two", items = {item}},
	}
	carried[storageIdentity] = 0
	AutoLootMailItem(1)
	Fire("MAIL_FAILED", 1122)
	table.remove(boxes[1].items)
	Fire("MAIL_SUCCESS")
	assert(cost.GetMailTransfer(storageReference).remaining == 3, "partial native pickup waits for its bag receipt")
	carried[storageIdentity] = 1
	unreadableSlot, unreadableItemID = 2, 1122
	Fire("BAG_UPDATE_DELAYED")
	assert(cost.GetMailTransfer(storageReference).remaining == 3, "an occupied slot with delayed metadata is not a collected stack")
	unreadableSlot = nil
	Fire("BAG_UPDATE_DELAYED")
	assert(cost.GetMailTransfer(storageReference).remaining == 2 and cost.GetSummary(storageIdentity, banker).remainingCopper == 10,
		"a verified partial pickup moves its cost after a sibling failure")
	Fire("MAIL_SUCCESS")
	assert(cost.GetMailTransfer(storageReference).remaining == 2, "duplicate native events do not post the partial pickup again")
	TakeInboxItem(1, 1)
	table.remove(boxes, 1)
	carried[storageIdentity] = 2
	Fire("MAIL_INBOX_UPDATE")
	assert(cost.GetMailTransfer(storageReference).remaining == 2, "a subsequent retry waits for its own success")
	Fire("MAIL_SUCCESS", 1122)
	assert(cost.GetMailTransfer(storageReference).remaining == 1 and #boxes == 1
		and cost.GetSummary(storageIdentity, banker).remainingCopper == 20,
		"the sibling parcel sharing the cost reference is unaffected")
	TakeInboxItem(1, 1)
	boxes, carried[storageIdentity] = {}, 3
	Fire("MAIL_SUCCESS")
	assert(not cost.GetMailTransfer(storageReference) and cost.GetSummary(storageIdentity, banker).remainingCopper == 31)
end
do
	player = buyerGUID
	local identity, reference = "item:98765", "storage-relay:proof-test"
	assert(cost.RecordAcquisition({id = "original-relay", owner = buyer, identity = identity, quantity = 2,
		copper = 17, at = now, confirmed = true, source = "auction"}))
	local shipment = {sender = buyer, recipient = buyer, senderAddress = "Buyer-Realm", recipientAddress = "Buyer-Realm",
		selfRelay = true, items = {[identity] = 1}}
	local proof = assert(cost.GetSelfRelayCostProof(reference, shipment.items))
	assert(cost.Reconcile({id = "later-consumption", owner = buyer, identity = identity, quantity = 1,
		at = now, confirmed = true, source = "craft"}))
	player = bankerGUID
	local revision = cost.GetRevision()
	assert(not cost.ConfirmObservedSelfRelay(reference, shipment, proof)
		and cost.GetRevision() == revision and not cost.GetMailTransfer(reference)
		and cost.GetSummary(identity, buyer).remainingCopper == 9,
		"recipient observation cannot debit a FIFO lot changed after submission")
end
do
	player = buyerGUID
	local base, full = "item:777", ordinary
	local amounts = {[base] = 1, [full] = 1}
	for index = 1, 3 do
		local acquisition = "mixed-identity-" .. index
		local priced = index == 3 and base or full
		assert(cost.RecordAcquisition({id = acquisition, owner = buyer, identity = priced, quantity = 1,
			copper = 37, at = now, confirmed = true, source = "auction"}))
		local reference = "Flux Transfer 1760000000-" .. (60 + index)
		local mixedShipment = {sender = buyer, recipient = banker,
			senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm", items = amounts}
		local quote = assert(cost.NewMailCostQuote())
		local previewKnown, previewCopper = quote(amounts)
		assert(previewKnown == 1 and previewCopper == 37)
		local sent, known, copper
		if index ~= 2 then
			sent, known, copper = cost.SendMailTransfer(reference, mixedShipment)
		else
			-- Older interrupted sends saved a proof that attributed this lot to
			-- the bare item ID. The original source lot can still be verified.
			local oldProof = string.format("%q:%q:1\n%q:1:37:%.0f", full,
				"mail:" .. reference .. ":" .. base, acquisition, now)
			player = bankerGUID
			assert(not cost.ConfirmObservedMailTransfer(reference, mixedShipment, oldProof .. "changed"))
			sent, known, copper = cost.ConfirmObservedMailTransfer(reference, mixedShipment, oldProof)
		end
		assert(sent and known == previewKnown and copper == previewCopper)
		player = bankerGUID
		local picked, attributed, value = cost.ReceiveMailTransfer(reference, banker, false,
			{[base] = {before = 1, quantity = 1}})
		if priced == base then
			assert(picked and attributed == 1 and value == 37, "the bare item ID retains its own lot")
		else
			assert(picked and attributed == 0 and value == nil,
				"the bare item ID cannot take the linked attachment's only cost lot")
		end
		picked, attributed, value = cost.ReceiveMailTransfer(reference, banker, false,
			{[full] = {before = 1, quantity = 1}})
		assert(picked and not cost.GetMailTransfer(reference))
		if priced == full then
			assert(attributed == 1 and value == 37, "the linked attachment retains its own lot")
		else
			assert(attributed == 0 and value == nil, "the linked attachment cannot take the bare ID's only cost lot")
		end
		player = buyerGUID
	end
end

print("Account mail cost custody, FIFO preview, recipient evidence, partial collection, replay and return passed.")
