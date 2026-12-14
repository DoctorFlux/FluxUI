local live, draft, destination, stages = {}, {}, "Banker", 0
ATTACHMENTS_MAX_SEND = 2
SendMailFrame = { IsShown = function() return true end }
local allowAttach, splitPending, historyCost = true, false, 70
local link, cursor = "|Hitem:5|h[Test item]|h"
C_Container = {
	GetContainerItemInfo = function(_, slot) return live[slot] end,
	PickupContainerItem = function() error("Expected the existing stack splitter") end,
	SplitContainerItem = function(_, slot, count)
		assert(live[slot].stackCount == 3 and count == 1)
		live[slot].stackCount = live[slot].stackCount - count
		cursor = {slot = slot, count = count}
	end,
}
function GetCursorInfo() if cursor then return "item" end end
function ClickSendMailItemButton(slot)
	assert(cursor and slot == #draft + 1)
	if not splitPending then draft[slot] = cursor end
	cursor = nil
end
function HasSendMailItem(slot) return draft[slot] ~= nil end
function GetSendMailItem(slot)
	local entry = draft[slot]
	return "Test item", nil, 1, type(entry) == "number" and live[entry].stackCount or entry.count
end
function GetSendMailItemLink() return link end
local row = { id = "buyer", key = "Buyer-Realm", current = true }
local saved = {}
local currentPlayer = "Buyer-Realm"
local account = {
	GetCharacters = function() return { row } end,
	GetStorageDestination = function() return { id = destination, key = destination .. "-Realm" }, "category", 20 end,
}
local ns = { MailStorageContext = {}, Flux = {
	AccountInventory = account,
	Inventory = { Store = { GetCurrentCharacterName = function() return currentPlayer end, GetSyncDB = function() return saved end } },
	Container = { GetItemInfo = function(_, slot) return live[slot] end },
	Item = { GetInfo = function() return function() end, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 0 end },
	RestockPolicy = { IsProtectedForTransfer = function(_, quantity) return quantity > 9 end },
	AcquisitionCosts = {
		GetIdentity = function(value) return value:match("|H(item:%d+)|h") end,
		GetCurrentOwner = function() return "buyer" end,
		NewMailCostQuote = function()
			local quantity, copper = 7, historyCost
			return function(items)
				local take = math.min(items["item:5"], quantity)
				local value = quantity > 0 and math.floor(copper * take / quantity) or 0
				quantity, copper = quantity - take, copper - value
				return take, value
			end
		end,
	},
	MailStorage = {
		Recipients = function() return { { address = destination, profileKey = destination .. "-Realm", eligible = true } } end,
		IsOpen = function() return true end,
		IsBusy = function() return false end,
		Transfer = {},
	},
	Mail = {
		FillDraft = function(recipient) draft.recipient = recipient; return true end,
		AttachBagItem = function(_, slot)
			if not allowAttach and stages > 0 then return false end
			stages = stages + 1
			draft[#draft + 1] = slot
			return true
		end,
	},
} }
assert(loadfile("Mail/MailStorageTransfer.lua"))("_FluxUI", ns)
ns.Flux.MailStorage.Transfer = ns.MailStorageContext.MailStorageTransfer
local nativeDraftReady = ns.Flux.MailStorage.Transfer.DraftReady
ns.Flux.MailStorage.Transfer.DraftReady = function() return next(draft) == nil end
assert(loadfile("Mail/AccountTransfer.lua"))("_FluxUI", ns)
local rows = {}
for index = 1, 4 do
	live[index] = { hyperlink = link, stackCount = 3, isBound = false }
	rows[index] = { owner = row.id, container = 0, slot = index, source = "bags",
		itemID = 5, quantity = 3, identity = "item:5" }
end
do
	local inventory = ns.Flux.Inventory
	local reliable, allowance = true, 7
	inventory.Containers = {IsCarriedBag = function(bag) return bag == 0 end}
	inventory.IsReliable = function() return reliable end
	account.GetItemDetails = function(_, group)
		local total = 0
		for _, stack in ipairs(group.stacks) do total = total + stack.quantity end
		return {availableMin = math.min(total, allowance)}
	end
	local snapshot = {currentOwner = row.id, items = rows}
	local group = {item = rows[1], stacks = {rows[1], rows[2], rows[3], rows[4], rows[1]}}
	assert(account.GetTransferableCarriedQuantity(snapshot, group) == 7, "the view uses conservative reservation coverage")
	allowance = 12
	assert(account.GetTransferableCarriedQuantity(snapshot, group) == 9, "the count respects the shared minimum reserve check")
	assert(account.ToggleOutgoingStack(rows[4]))
	live[3].isBound, live[2].isLocked = true, true
	assert(account.GetTransferableCarriedQuantity(snapshot, group) == 3, "queued, locked and bound bags are ineligible")
	local blocked, _, reason = account.PreviewStockpileTransfer(snapshot, rows[1])
	assert(not blocked and reason == "busy" and not next(draft), "the Stockpile shortcut cannot replace a queued draft")
	live[1].stackCount = 2
	assert(account.GetTransferableCarriedQuantity(snapshot, group) == nil, "changed bag observations are unknown")
	live[1].stackCount, live[2].isLocked, live[3].isBound = 3, nil, false
	reliable = false
	assert(account.GetTransferableCarriedQuantity(snapshot, group) == nil and not next(draft))
	account.ClearOutgoingStacks()
	account.GetItemDetails = nil
	inventory.Containers, inventory.IsReliable = nil, nil
end
do
	local policy = ns.Flux.RestockPolicy
	local ledger = ns.Flux.AcquisitionCosts
	local identity, quote = ledger.GetIdentity, ledger.NewMailCostQuote
	ledger.GetIdentity = function(value) return value:match("|H(item:[%d:]+)|h") end
	ledger.NewMailCostQuote = nil
	local variant = "item:5:4"
	for index = 2, 4 do
		rows[index].identity = variant
		live[index].hyperlink = "|H" .. variant .. "|h[Variant]|h"
	end
	policy.NewTransferProtection = function(liveAllowance)
		return function(id, total, exact, variantTotal)
			assert(id == 5 and total >= variantTotal)
			return exact == variant and variantTotal > (liveAllowance and 0 or 3)
		end
	end
	local preview = assert(account.PreviewStorageTransfer(rows))
	assert(preview.quantity == 6 and preview.excluded == 2,
		"the staged plan totals the two identities separately for reserve checks")
	assert(account.StageStorageTransfer(preview.parcels[1]) == 0 and not next(draft),
		"a lower exact reserve allowance at staging blocks the entire reviewed parcel")
	policy.NewTransferProtection = nil
	for index = 2, 4 do rows[index].identity, live[index].hyperlink = "item:5", link end
	ledger.GetIdentity, ledger.NewMailCostQuote = identity, quote
end
local plan = assert(account.PreviewStorageTransfer(rows))
assert(#plan.parcels == 2 and #plan.parcels[1].stacks == 2 and #plan.parcels[2].stacks == 1)
assert(plan.quantity == 9 and plan.excluded == 1 and plan.covered == 7 and plan.copper == 70)
assert(#plan.exclusions == 1 and plan.exclusions[1].reason == "reserve"
	and plan.exclusions[1].quantity == 3 and plan.exclusions[1].stacks == 1,
	"the omitted stack is reported as protected by the reservation")
do
	live[1].isBound, live[2].isLocked = true, true
	local admitted, rejected = account.PreviewStorageTransfer({rows[1], rows[2]})
	assert(not admitted and rejected.excluded == 2 and #rejected.exclusions == 2)
	assert(rejected.exclusions[1].reason == "bound" and rejected.exclusions[2].reason == "busy",
		"fully rejected selections describe both reasons without a sendable plan")
	live[1].isBound, live[2].isLocked = false, nil
end
assert(account.GetStorageTransferCapacityText(plan, 1):find("up to 3. Last observed free · 20", 1, true))
assert(account.GetStorageTransferCapacityText(plan, 2) == account.GetStorageTransferCapacityText(plan, 1),
	"reviewing later parcels retains the collection size of the whole batch")
do
	local resolveCalls = 0
	account.ResolveMailRecipient = function(address, includeAccountBound)
		assert(includeAccountBound)
		resolveCalls = resolveCalls + 1
		if address == "Banker" then return {key = "Banker-Realm"} end
	end
	account.GetCharacterSpace = function(key) assert(key == "Banker-Realm"); return 0 end
	account.NewRecordedMailStackCounter = function()
		return function(character)
			if character then assert(character.key == "Banker-Realm"); return 2 end
		end
	end
	local known = assert(account.PreviewStorageTransfer(rows, nil, "Banker"))
	local unknown = assert(account.PreviewStorageTransfer(rows[1], nil, "Unknown"))
	assert(resolveCalls == 2 and #known.parcels == 2 and known.parcels[1].space == 0,
		"an explicit recipient with no observed free slots can still receive mail")
	assert(account.GetStorageTransferCapacityText(known, 1):find("up to 3. Last observed free · 0", 1, true))
	local capacity = account.GetStorageTransferCapacityText(known, 1)
	assert(capacity:find("Recorded mail stacks · 2.", 1, true)
		and capacity:find("Up to 5 more slots", 1, true),
		"the estimated shortfall includes the recipient's recorded attachment stacks")
	assert(account.GetStorageTransferGroups(known, 1)[1].recordedMailStacks == 2)
	assert(account.GetStorageTransferBacklogText(3, nil, 2) == "Recorded mail stacks · 2."
		and account.GetStorageTransferBacklogText(3, 5, 2) == "Recorded mail stacks · 2.",
		"unknown free space and sufficient observed room do not report a shortfall")
	assert(account.GetStorageTransferCapacityText(unknown, 1):find("up to 1. Free slots unknown", 1, true))
	known.parcels[2].recipient = "Another-Realm"
	assert(account.GetStorageTransferCapacityText(known, 1):find("up to 2.", 1, true),
		"stacks sent to different recipients use separate capacity estimates")
	account.GetCharacterSpace, account.ResolveMailRecipient, account.NewRecordedMailStackCounter = nil, nil, nil
end
do
	local groups = account.GetStorageTransferGroups({
		parcels = {
			{recipient = "Bank-Realm", owner = "Bank", space = 8, quantity = 7, covered = 6, copper = 31, stacks = {
				{row = {identity = "item:5"}, link = link, quantity = 3, reason = "herbs"},
				{row = {identity = "item:5:4"}, link = "|Hitem:5:4|h[Variant]|h", quantity = 4, reason = "stockpile"},
			}},
			{recipient = "Other-Realm", owner = "Other", reason = "banker", quantity = 1, stacks = {
				{row = {identity = "item:5"}, link = link, quantity = 1},
			}},
			{recipient = "Bank-Realm", owner = "Bank", space = 8, quantity = 2, covered = 2, copper = 13, stacks = {
				{row = {identity = "item:5"}, link = link, quantity = 2, reason = "herbs"},
			}},
		},
	}, 1)
	assert(#groups == 2 and groups[1].recipient == "Bank-Realm" and groups[1].parcels == 2
		and groups[1].stacks == 3 and groups[1].quantity == 9 and groups[1].space == 8
		and groups[1].covered == 8 and groups[1].copper == 44)
	assert(#groups[1].items == 2 and groups[1].items[1].quantity == 5 and groups[1].items[1].reason == "herbs"
		and groups[1].items[2].quantity == 4 and groups[1].items[2].reason == "stockpile"
		and groups[2].items[1].reason == "banker" and groups[2].space == nil,
		"recipient groups preserve exact variants, capacity, and mixed routes across interleaved parcels")
end
GetSendMailPrice = function() return 30 end
local quote, remaining, native = account.GetStorageTransferPostage(plan, 1)
assert(quote == 60 and remaining == 90 and not native)
quote, remaining = account.GetStorageTransferPostage(plan, 2)
assert(quote == 30 and remaining == 30)
GetSendMailPrice = function() return 50 end
assert(account.GetStorageTransferPostage(plan, 1) == nil, "custom postage is not extrapolated")
GetSendMailPrice = nil
assert(next(draft) == nil and stages == 0)
do
	local policy = ns.Flux.RestockPolicy
	local carried, retained = 7, 3
	policy.NewMailRetentionCheck = function(staged)
		local remaining = carried - retained - (staged and staged[5] or 0)
		return function(itemID) assert(itemID == 5); return remaining end,
			function(_, quantity) remaining = remaining - quantity end
	end
	local plan = assert(account.PreviewExcessStorageTransfer(rows))
	assert(plan.excess and plan.quantity == 4 and plan.excluded == 2 and #plan.parcels == 1
		and plan.parcels[1].stacks[1].quantity == 3 and plan.parcels[1].stacks[2].quantity == 1,
		"Send Excess keeps the target and can split the last selected stack")
	assert(account.BeginStorageTransfer(plan, nil, true))
	retained = 4
	assert(account.StageNextStorageParcel(plan, 1) == 0 and not next(draft),
		"a target increase requires review before attachments move")
	retained = 3
	assert(account.StageNextStorageParcel(plan, 1) == 2 and #draft == 2 and draft[2].count == 1)
	local guard = assert(account.GetStorageSendGuard())
	carried, live[1].isLocked = 6, true
	assert(guard(plan.parcels[1].recipient), "visible locked attachments count once when checking retained stock")
	carried = 5
	assert(not guard(plan.parcels[1].recipient) and account.GetStorageTransferIssue(plan, 1) == "retention",
		"consuming more retained stock while staged blocks managed dispatch")
	draft, stages, live[1].isLocked = {}, 0, nil
	live[2].stackCount = 3
	assert(account.CancelStorageTransfer())
	policy.NewMailRetentionCheck = nil
end
do
	local inventoryRoute, roster, resolve = account.GetStorageDestination, ns.Flux.MailStorage.Recipients, account.ResolveMailRecipient
	local enabled, redirected = true, nil
	local other = {id = "other", key = "Other-Realm", costOwner = "cost:Other"}
	local alternate = {id = "alt", key = "Alt-Realm", costOwner = "cost:Alt"}
	account.GetStorageDestination = function(item)
		if item.slot == 3 then return other, "banker", 6 end
		return {id = "banker", key = "Banker-Realm", costOwner = "cost:Banker"}, "stockpile", 10, true
	end
	account.ResolveMailRecipient = function(address) if address == "Alt-Realm" then return alternate end end
	account.GetCharacterSpace = function(key) assert(key == alternate.key); return 5 end
	ns.Flux.MailStorage.Recipients = function()
		return {
			{address = "Banker-Realm", profileKey = "Banker-Realm", eligible = true},
			{address = "Other-Realm", profileKey = "Other-Realm", eligible = true},
			{address = "Alt-Realm", profileKey = "Alt-Realm", eligible = enabled},
		}
	end
	local ledger, coldLink = ns.Flux.AcquisitionCosts, live[3].hyperlink
	local oldQuote = ledger.NewMailCostQuote
	ledger.NewMailCostQuote = nil
	live[3].hyperlink = "|Hitem:6|h[Herb]|h"
	local third = {owner = row.id, container = 0, slot = 3, source = "bags",
		itemID = 6, quantity = 3, identity = "item:6"}
	local original = assert(account.PreviewStorageTransfer({rows[1], rows[2], third}))
	assert(#original.parcels == 2 and original.parcels[1].recipient == "Banker-Realm")
	assert(not account.OverrideStorageTransferRecipient(original, "Banker-Realm", "Unknown-Realm"))
	redirected = assert(account.OverrideStorageTransferRecipient(original, "Banker-Realm", "Alt-Realm"))
	assert(original.parcels[1].recipient == "Banker-Realm" and redirected.parcels[1].recipient == "Alt-Realm"
		and redirected.parcels[1].costOwner == "cost:Alt" and redirected.parcels[1].space == 5
		and redirected.parcels[1].stacks[1].reason == "manual" and not redirected.parcels[1].stacks[1].stockpile
		and redirected.parcels[2].recipient == "Other-Realm" and redirected.quantity == original.quantity,
		"an override updates one group and its cost destination without changing the original review")
	account.GetStorageDestination = function() return other, "banker", 6 end
	assert(not account.OverrideStorageTransferRecipient(original, "Other-Realm", "Alt-Realm"),
		"an unrelated changed route requires a fresh review")
	enabled = false
	assert(account.StageStorageTransfer(redirected.parcels[1]) == 0 and not next(draft),
		"an override loses eligibility without falling back to the automatic route")
	enabled = true
	assert(account.BeginStorageTransfer(redirected, nil, true))
	assert(account.StageNextStorageParcel(redirected, 1) == 2 and draft.recipient == "Alt-Realm")
	local guard = assert(account.GetStorageSendGuard())
	assert(guard("Alt-Realm"))
	enabled = false
	assert(not guard("Alt-Realm") and account.GetStorageTransferIssue(redirected, 1) == "destination",
		"a staged override is checked again before dispatch")
	draft, stages = {}, 0
	assert(account.CancelStorageTransfer())
	account.GetStorageDestination, ns.Flux.MailStorage.Recipients, account.ResolveMailRecipient = inventoryRoute, roster, resolve
	account.GetCharacterSpace = nil
	ledger.NewMailCostQuote, live[3].hyperlink = oldQuote, coldLink
end
live[2].stackCount = 2
assert(account.StageStorageTransfer(plan.parcels[1]) == 0 and next(draft) == nil)
live[2].stackCount = 3
destination = "DifferentBanker"
assert(account.StageStorageTransfer(plan.parcels[1]) == 0 and next(draft) == nil)
destination = "Banker"
allowAttach = false
assert(account.StageStorageTransfer(plan.parcels[1]) == 1 and draft.recipient == "Banker" and draft[1] == 1)
assert(account.StageStorageTransfer(plan.parcels[2]) == 0, "an existing draft blocks the next parcel")
draft, allowAttach = {}, true
assert(account.StageStorageTransfer(plan.parcels[2]) == 1 and draft[1] == 3)
draft, historyCost = {}, 71
assert(not account.PreviewStorageTransfer(rows, 10), "the exact request cannot consume the reserve")
assert(not account.PreviewStorageTransfer(rows, 4.5))
local partial = assert(account.PreviewStorageTransfer(rows, 4))
assert(partial.covered == 4 and partial.copper == 40 and partial.excluded == 0)
assert(partial.parcels[1].stacks[1].quantity == 3 and partial.parcels[1].stacks[2].quantity == 1
	and partial.parcels[1].stacks[2].stackQuantity == 3)
local seven = assert(account.PreviewStorageTransfer(rows, 7))
assert(seven.covered == 7 and seven.copper == 71, "split parcels retain the rounding remainder")
assert(account.StageStorageTransfer(partial.parcels[1]) == 2 and draft[1] == 1 and draft[2].slot == 2
	and draft[2].count == 1 and live[2].stackCount == 2)
draft, splitPending = {}, true
local one = assert(account.PreviewStorageTransfer(rows[1], 1))
local attached, pending = account.StageStorageTransfer(one.parcels[1])
assert(attached == 0 and pending and draft.recipient == "Banker", "late native attachment keeps the draft intact")
draft, splitPending = {}, false
live[1].stackCount, live[2].stackCount = 3, 3
local inventory = ns.Flux.Inventory
inventory.Containers = {IsCarriedBag = function(bag) return bag == 0 end}
inventory.IsReliable = function() return true end
account.GetItemDetails = function() return {availableMin = 7} end
local sequence = assert(account.PreviewStockpileTransfer({currentOwner = row.id, items = rows}, rows[1]))
assert(sequence.routeMode == "stockpile" and sequence.quantity == 7 and not next(draft),
	"the Stockpile preview uses verified free units and leaves the draft unchanged")
account.GetItemDetails = nil
inventory.Containers, inventory.IsReliable = nil, nil
assert(sequence.parcels[1].covered == 6 and sequence.parcels[1].copper == 60 and sequence.parcels[2].copper == 11)
local events, projected, resume, opened = {}, {}
local context = ns.MailStorageContext
context.On = function(_, event, handler) events[event] = handler end
context.Emit = function(_, event) events[event]() end
context.MailStorage = {GetRelayActions = function()
	return {{ phase = "visit-alt", alt = "RelayAlt", home = "Buyer", confirmedSent = true }}
end}
context.L = {mailStorageRelayFollowup = {visit = "Visit %s", visitHelp = "Visit %s for %s"}}
FluxAuctionRestock = {Followup = {SetStorageRelayActions = function(actions, action)
	projected, resume = actions, action
end}}
account.ReviewStorageTransferPlan = function() opened = true end
ns.Flux.AcquisitionCosts.GetPendingMailTransfers = function()
	return {{recipient = "Banker", remaining = 6, reference = "test-transfer"}}
end
assert(loadfile("Mail/StoragePending.lua"))("_FluxUI", ns)
events.READY()
assert(#projected == 1 and projected[1].label == "Visit RelayAlt",
	"a sent transfer in the cost ledger does not add a mailbox reminder to Pending")
assert(account.BeginStorageTransfer(sequence))
assert(#projected == 2 and projected[2].label == "Storage parcel 1 of 2 to Banker" and projected[2].canResume)
resume(projected[2].id)
assert(opened and not account.BeginStorageTransfer(sequence))
assert(account.StageNextStorageParcel(sequence, 2) == 0)
assert(account.StageNextStorageParcel(sequence, 1) == 2)
account.ConfirmStorageTransferSend(true)
assert(select(2, account.GetStorageTransferPlan()) == 1, "an unrelated success cannot advance the plan")
account.ObserveStorageTransferSend("DifferentBanker")
account.ConfirmStorageTransferSend(true)
assert(select(2, account.GetStorageTransferPlan()) == 1)
draft[2] = {slot = 2, count = 2}
account.ObserveStorageTransferSend("Banker")
account.ConfirmStorageTransferSend(true)
assert(select(2, account.GetStorageTransferPlan()) == 1, "edited quantity cannot advance the plan")
draft[2] = 2
account.ObserveStorageTransferSend("Banker")
assert(select(3, account.GetStorageTransferPlan()) and not account.CancelStorageTransfer())
assert(not projected[2].canResume)
account.ConfirmStorageTransferSend(false)
assert(select(2, account.GetStorageTransferPlan()) == 1 and not select(3, account.GetStorageTransferPlan()))
account.ObserveStorageTransferSend("Banker")
account.ConfirmStorageTransferSend(true)
assert(select(2, account.GetStorageTransferPlan()) == 2 and projected[2].label == "Storage parcel 2 of 2 to Banker")
account.ConfirmStorageTransferSend(true)
assert(#account.GetStorageSentHistory() == 1 and account.GetStorageSentHistory()[1].quantity == 6,
	"only a qualified send acknowledgement adds its confirmed parcel to history")
assert(account.StageNextStorageParcel(sequence, 1) == 0 and account.StageNextStorageParcel(sequence, 2) == 0)
draft = {}
destination = "DifferentBanker"
assert(account.StageNextStorageParcel(sequence, 2) == 0 and not next(draft), "the following parcel rechecks its destination")
destination = "Banker"
do
	local policy = ns.Flux.RestockPolicy
	local original = policy.IsProtectedForTransfer
	policy.IsProtectedForTransfer = function(_, quantity, liveAllowance)
		assert(type(liveAllowance) == "table" and quantity == 1)
		return true
	end
	assert(account.StageNextStorageParcel(sequence, 2) == 0 and not next(draft) and cursor == nil,
		"a new live reserve leaves the approved parcel and draft untouched")
	policy.IsProtectedForTransfer = original
end
assert(account.StageNextStorageParcel(sequence, 2) == 1 and draft[1].count == 1 and live[3].stackCount == 2)
account.ObserveStorageTransferSend("Banker")
account.ConfirmStorageTransferSend(true)
assert(not account.GetStorageTransferPlan() and #projected == 1 and projected[1].label == "Visit RelayAlt")

local function reloadTransfer()
	assert(loadfile("Mail/AccountTransfer.lua"))("_FluxUI", ns)
end
draft = {}
do
	local original, beforeStages = account.GetStorageDestination, stages
	local banker, observed = true, nil
	account.GetStorageDestination = function(item, eligible, mode)
		observed = mode
		if mode ~= "banker" or banker then return original(item, eligible) end
	end
	assert(not account.PreviewRoutedStorageTransfer(rows, "unrecognized"))
	local plan = assert(account.PreviewRoutedStorageTransfer({rows[1], rows[2]}, "banker"))
	assert(plan.routeMode == "banker" and plan.parcels[1].routeMode == "banker" and observed == "banker")
	assert(account.BeginStorageTransfer(plan))
	reloadTransfer()
	local restored, index = account.GetStorageTransferPlan()
	assert(restored.routeMode == "banker" and restored.parcels[index].routeMode == "banker")
	banker = false
	assert(account.StageNextStorageParcel(restored, index) == 0 and not next(draft) and observed == "banker",
		"a saved preset still refuses the unqualified route after reload")
	banker = true
	assert(account.StageNextStorageParcel(restored, index) == 2)
	local guard = assert(account.GetStorageSendGuard())
	assert(guard(restored.parcels[index].recipient))
	banker = false
	assert(not guard(restored.parcels[index].recipient) and account.GetStorageTransferIssue(restored, index) == "destination",
		"dispatch cannot fall back to another mode after a role changes")
	draft, stages = {}, beforeStages
	assert(account.CancelStorageTransfer())
	account.GetStorageDestination = original
end
ATTACHMENTS_MAX_SEND = 1
local persisted = assert(account.PreviewStorageTransfer(rows, 7))
assert(#persisted.parcels == 3 and account.BeginStorageTransfer(persisted) and account.StageNextStorageParcel(persisted, 1) == 1)
assert(not account.CancelStorageTransfer(), "cancel cannot discard ownership of a live staged draft")
account.ObserveStorageTransferSend("Banker")
account.ConfirmStorageTransferSend(true)
draft = {}
reloadTransfer()
currentPlayer = "Another-Realm"
assert(not account.GetStorageTransferPlan(), "another character cannot see the active sender plan")
assert(account.HasStorageTransferDependency("buyer") and account.HasStorageTransferDependency("Banker"),
	"offline senders and remaining recipients are both dependencies of the saved plan")
currentPlayer = "Buyer-Realm"
local restored, nextParcel, busy = account.GetStorageTransferPlan()
assert(restored ~= persisted and nextParcel == 2 and not busy)
assert(saved.AccountMailBatches.active.buyer.confirmed[1])
assert(account.StageNextStorageParcel(restored, 1) == 0 and account.StageNextStorageParcel(restored, 2) == 1)
account.ObserveStorageTransferSend("Banker")
draft = {}
reloadTransfer()
local unresolved
restored, nextParcel, busy, unresolved = account.GetStorageTransferPlan()
assert(nextParcel == 2 and busy and unresolved and saved.AccountMailBatches.active.buyer.confirmed[1])
account.ConfirmStorageTransferSend(true)
assert(account.StageNextStorageParcel(restored, 2) == 0 and not account.CancelStorageTransfer()
	and select(4, account.GetStorageTransferPlan()), "an uncorrelated success cannot settle or retry the prior session's send")
events.READY()
assert(projected[2].canResume, "Pending offers explicit review for an unresolved send")
local confirmedCount = #account.GetStorageSentHistory()
draft[1] = 2
assert(not account.SkipUnverifiedStorageParcel(restored, 2), "recovery leaves an occupied draft alone")
draft = {}
assert(not account.SkipUnverifiedStorageParcel(restored, 1), "an earlier approval cannot change the active parcel")
assert(account.SkipUnverifiedStorageParcel(restored, 2) and not account.SkipUnverifiedStorageParcel(restored, 2))
local skipped
for _, record in ipairs(account.GetStorageTransferHistory()) do
	if record.unverified then skipped = record end
end
assert(skipped and skipped.recipient == "Banker" and skipped.parcel == 2 and skipped.quantity == 3
	and skipped.items["item:5"] == 3 and not skipped.sentAt and #account.GetStorageSentHistory() == confirmedCount,
	"skipping keeps evidence separate from confirmed send history")
assert(select(2, account.GetStorageTransferPlan()) == 3 and next(draft) == nil,
	"recovery advances to the next parcel without preparing it")
reloadTransfer()
restored, nextParcel, busy, unresolved = account.GetStorageTransferPlan()
assert(nextParcel == 3 and not busy and not unresolved and account.StageNextStorageParcel(restored, 3) == 1)
account.ObserveStorageTransferSend("Banker")
account.ConfirmStorageTransferSend(true)
assert(not account.GetStorageTransferPlan())

do
	local beforeStore, beforeStages = saved, stages
	saved, draft = {}, {}
	local first = assert(account.PreviewStorageTransfer({rows[1]}))
	assert(account.BeginStorageTransfer(first))
	local journal = saved.AccountMailBatches
	local original = journal.active.buyer
	original.approved = nil
	reloadTransfer()
	local loaded, index = account.GetStorageTransferPlan()
	assert(loaded ~= first and index == 1 and journal.active.buyer == original,
		"the version-one active plan loads with its original saved identity and index")
	assert(account.StageNextStorageParcel(loaded, 1) == 1)
	account.ObserveStorageTransferSend("Banker")
	assert(original.submitted and select(3, account.GetStorageTransferPlan()))

	destination = "SecondBanker"
	local second = assert(account.PreviewStorageTransfer({rows[2]}))
	local accepted, result = account.BeginStorageTransfer(second)
	assert(accepted and result == "queued" and journal.active.buyer == original and #draft == 1)
	local firstWaiting = assert(account.ListQueuedStorageTransfers()[1])
	assert(firstWaiting.recipient == "SecondBanker" and firstWaiting.parcelCount == 1 and firstWaiting.quantity == 3)
	local detached = assert(account.GetQueuedStorageTransfer(firstWaiting.id))
	detached.parcels[1].recipient = "Changed locally"
	assert(account.GetQueuedStorageTransfer(firstWaiting.id).parcels[1].recipient == "SecondBanker")
	local serial = journal.serial
	local duplicate, issue = account.BeginStorageTransfer(second)
	assert(not duplicate and issue == "reserved" and journal.serial == serial,
		"repeated approval cannot reserve the same stack or advance the stored serial")
	live[4].stackCount = 2
	local old = rows[4].quantity
	rows[4].quantity = 2
	local stale = assert(account.PreviewStorageTransfer({rows[4]}))
	rows[4].quantity, live[4].stackCount = old, old
	local valid, changed = account.BeginStorageTransfer(stale)
	assert(not valid and changed == "selection" and journal.serial == serial)

	destination = "ThirdBanker"
	local third = assert(account.PreviewStorageTransfer({rows[4]}))
	assert(account.BeginStorageTransfer(third))
	local list = account.ListQueuedStorageTransfers()
	assert(#list == 2 and list[1].id == firstWaiting.id and list[2].recipient == "ThirdBanker"
		and account.HasStorageTransferDependency("ThirdBanker") and account.IsOutgoingBagSlot(0, 4))
	assert(account.StageNextStorageParcel(second, 1) == 0 and account.GetStorageTransferPlan() == loaded)
	assert(projected[2].label:find("2 waiting", 1, true))
	currentPlayer = "Another-Realm"
	assert(account.GetQueuedStorageTransferCount() == 0 and not account.CancelQueuedStorageTransfer(list[2].id)
		and account.HasStorageTransferDependency("ThirdBanker"))
	currentPlayer = "Buyer-Realm"
	assert(account.CancelQueuedStorageTransfer(list[2].id)
		and not account.HasStorageTransferDependency("ThirdBanker") and not account.IsOutgoingBagSlot(0, 4))
	assert(account.GetQueuedStorageTransferCount() == 1 and original.submitted)

	ns.Flux.Inventory.Containers = {IsCarriedBag = function(bag) return bag == 0 end}
	ns.Flux.Inventory.IsReliable = function() return true end
	account.GetItemDetails = function() return {availableMin = 9} end
	local snapshot = {currentOwner = row.id, items = {rows[1], rows[2], rows[4]}}
	local stagedInfo = live[1]
	live[1] = nil
	local waitingPreview = assert(account.PreviewStockpileTransfer(snapshot, rows[1]))
	live[1] = stagedInfo
	assert(waitingPreview.quantity == 3 and waitingPreview.parcels[1].stacks[1].slot == 4,
		"the Stockpile shortcut can approve other carried stock while ignoring both reserved slots")
	ns.Flux.Inventory.Containers, ns.Flux.Inventory.IsReliable, account.GetItemDetails = nil, nil, nil

	draft = {}
	reloadTransfer()
	loaded, index = account.GetStorageTransferPlan()
	assert(journal.active.buyer == original and select(4, account.GetStorageTransferPlan())
		and account.GetQueuedStorageTransferCount() == 1)
	account.ConfirmStorageTransferSend(true)
	assert(journal.active.buyer == original and #account.GetStorageSentHistory() == 0,
		"an unrelated acknowledgement after reload cannot advance either batch")
	assert(account.SkipUnverifiedStorageParcel(loaded, index))
	local nextPlan = assert(account.GetStorageTransferPlan())
	assert(journal.active.buyer.id == firstWaiting.id and nextPlan.parcels[1].recipient == "SecondBanker"
		and not next(draft) and #account.ListQueuedStorageTransfers() == 0,
		"reconciliation exposes the oldest waiting plan without preparing it")
	assert(not account.CancelQueuedStorageTransfer(firstWaiting.id), "an earlier cancellation prompt cannot cancel the newly current plan")
	destination = "SecondBanker"
	assert(account.StageNextStorageParcel(nextPlan, 1) == 1)
	account.ObserveStorageTransferSend("SecondBanker")
	account.ConfirmStorageTransferSend(true)
	assert(not account.GetStorageTransferPlan() and account.GetStorageSentHistory()[1].batch == firstWaiting.id)
	draft, saved, stages, destination = {}, beforeStore, beforeStages, "Banker"
	reloadTransfer()
end

do
	local beforeStore = saved
	saved, draft = {}, {}
	local transient = assert(account.PreviewStorageTransfer({rows[1]}))
	local approved = assert(account.PreviewStorageTransfer({rows[2]}))
	assert(account.BeginStorageTransfer(transient, nil, true))
	local accepted, result = account.BeginStorageTransfer(approved)
	assert(accepted and result == "queued" and not next(saved.AccountMailBatches.active)
		and account.GetStorageTransferPlan() == transient)
	local durableID = assert(account.ListQueuedStorageTransfers()[1]).id
	reloadTransfer()
	local restored = assert(account.GetStorageTransferPlan())
	assert(restored ~= transient and saved.AccountMailBatches.active.buyer.id == durableID
		and restored.parcels[1].stacks[1].slot == 2 and not next(draft),
		"reload discards the ordinary composer while recovering the explicitly approved waiting transfer")
	assert(account.CancelStorageTransfer())
	saved = beforeStore
	reloadTransfer()
end

ns.Flux.RestockPolicy = nil
local selected = {}
for slot = 1, 200 do
	live[slot] = {hyperlink = link, stackCount = 1, isBound = false}
	selected[slot] = {owner = row.id, container = 0, slot = slot, source = "bags",
		itemID = 5, quantity = 1, identity = "item:5"}
end
for _, size in ipairs({1, 12, 13, 24, 25, 100, 200}) do
	ATTACHMENTS_MAX_SEND = 12
	local batch = assert(account.PreviewStorageTransfer(selected, size))
	assert(batch.quantity == size and #batch.parcels == math.ceil(size / 12))
end
ATTACHMENTS_MAX_SEND = 1
local single = assert(account.PreviewStorageTransfer(selected, 13))
assert(single.quantity == 13 and #single.parcels == 13)

saved, draft = {}, {}
reloadTransfer()
ATTACHMENTS_MAX_SEND = 12
ns.Flux.Inventory.Containers = {
	GetCarriedBagIDs = function() return {0} end,
	IsCarriedBag = function(bag) return bag == 0 end,
}
ns.Flux.Container.GetNumSlots = function() return 200 end
for slot = 1, 200 do live[slot].itemID = 5 end
do
	local originalNumSlots, originalAttach = ns.Flux.Container.GetNumSlots, ns.Flux.Mail.AttachBagItem
	ns.Flux.Container.GetNumSlots = function() return 19 end
	ns.Flux.Mail.AttachBagItem = function(bag, slot)
		if not originalAttach(bag, slot) then return false end
		live[slot].isLocked = true
		return true
	end
	live[17].hyperlink = "|Hitem:6|h[Other item]|h"
	live[18].isBound = true
	live[19].isLocked = true
	live[200].isLocked = true
	draft = {200}
	assert(account.AddMatchingOutgoingStacks(0, 1) == 16)
	assert(#draft == 12 and draft[1] == 200 and #account.GetOutgoingStacks() == 5,
		"matching stacks fill the available native slots and overflow into the same queue")
	assert(account.IsOutgoingBagSlot(0, 16) and not account.IsOutgoingBagSlot(0, 17)
		and not account.IsOutgoingBagSlot(0, 18) and not account.IsOutgoingBagSlot(0, 19))
	assert(account.AddMatchingOutgoingStacks(0, 1) == 0 and #account.GetOutgoingStacks() == 5,
		"repeat clicks do not duplicate attached or queued stacks")
	account.ClearOutgoingStacks()
	draft = {}
	for index = 1, 19 do live[index].isLocked = false end
	live[17].hyperlink, live[18].isBound, live[200].isLocked = link, false, false
	ns.Flux.RestockPolicy = {IsProtectedForTransfer = function(_, total) return total > 2 end}
	ATTACHMENTS_MAX_SEND = 1
	assert(account.AddMatchingOutgoingStacks(0, 1) == 2 and #draft == 1 and #account.GetOutgoingStacks() == 1,
		"bulk selection honors the client slot limit and the cumulative reserve")
	account.ClearOutgoingStacks()
	draft, live[1].isLocked, ATTACHMENTS_MAX_SEND = {}, false, 12
	ns.Flux.RestockPolicy = nil
	ns.Flux.Container.GetNumSlots = function() return 5 end
	local attempts = 0
	ns.Flux.Mail.AttachBagItem = function(bag, slot)
		attempts = attempts + 1
		if slot == 2 then return false end
		return originalAttach(bag, slot)
	end
	local added, problem = account.AddMatchingOutgoingStacks(0, 1)
	assert(added == 5 and problem == "attach" and attempts == 2 and #draft == 1
		and #account.GetOutgoingStacks() == 4 and account.IsOutgoingBagSlot(0, 2)
		and account.IsOutgoingBagSlot(0, 5),
		"a rejected native attachment falls back to the queue and keeps the remaining matching stacks")
	account.ClearOutgoingStacks()
	draft, attempts = {}, 0
	ns.Flux.Mail.AttachBagItem = function()
		attempts = attempts + 1
		return true
	end
	added, problem = account.AddMatchingOutgoingStacks(0, 1)
	assert(added == 4 and problem == "attach" and attempts == 1 and #draft == 0
		and not account.IsOutgoingBagSlot(0, 1) and account.IsOutgoingBagSlot(0, 5),
		"an attachment still awaiting a native slot is not duplicated into the queue")
	account.ClearOutgoingStacks()
	ns.Flux.Container.GetNumSlots, ns.Flux.Mail.AttachBagItem = originalNumSlots, originalAttach
end
assert(account.QueueOverflowBagStack(0, 13) and account.IsOutgoingBagSlot(0, 13),
	"the physical slot queues with the shipped split between bag topology and item lookup")
account.ClearOutgoingStacks()
do
	local respec = _G.FluxRespec
	_G.FluxRespec = {GearSetLock = {IsSlotProtected = function(_, slot) return slot == 1 end}}
	local accepted, reason = account.QueueOverflowBagStack(0, 1)
	assert(not accepted and reason == "protected" and not account.IsOutgoingBagSlot(0, 1),
		"a protected gear-set stack never enters or grays out in overflow")
	_G.FluxRespec = respec
	ns.Flux.RestockPolicy = {IsProtectedForTransfer = function(_, quantity) return quantity > 2 end}
	assert(account.QueueOverflowBagStack(0, 1))
	assert(account.ToggleOutgoingStack(account.GetMailBagStacks()[2]))
	accepted, reason = account.QueueOverflowBagStack(0, 3)
	assert(not accepted and reason == "reserve" and #account.GetOutgoingStacks() == 2,
		"manual overflow uses the cumulative outgoing quantity when checking a stockpile reserve")
	assert(account.ToggleOutgoingStack(account.GetMailBagStacks()[1]) and account.QueueOverflowBagStack(0, 3),
		"removing a queued stack immediately releases its share of the allowed quantity")
	ns.Flux.RestockPolicy = nil
	account.ClearOutgoingStacks()
end
local bags = account.GetMailBagStacks()
do
	local previous = ns.Flux.Disenchant
	ns.Flux.Disenchant = {IsManagedOutgoingDraft = function() return true end}
	local added, issue = account.ToggleOutgoingStack(bags[1])
	assert(not added and issue == "managedDraft" and #account.GetOutgoingStacks() == 0)
	local matches, reason = account.AddMatchingOutgoingStacks(0, 1)
	assert(matches == 0 and reason == "managedDraft" and #draft == 0,
		"an owned tracked draft prevents virtual and native mass-attachment additions")
	ns.Flux.Disenchant = previous
end
GetSendMailPrice = function() return 360 end
assert(account.EstimateQueuedPostage(12, 1) == 390 and account.EstimateQueuedPostage(12, 12) == 720)
GetSendMailPrice = function() return 300 end
assert(account.EstimateQueuedPostage(12, 1) == nil, "a different native postage quote is not extrapolated")
GetSendMailPrice = nil
assert(#bags == 200 and account.ToggleOutgoingStack(bags[1]) and account.IsOutgoingStackSelected(bags[1]))
assert(account.ToggleOutgoingStack(bags[1]) and #account.GetOutgoingStacks() == 0)
live[12].isLocked = true
assert(not account.QueueOverflowBagStack(0, 12), "a slot already attached to the native draft does not enter the queue")
local current = live[13]
current.isLocked = false
local liveLink = current.hyperlink
current.hyperlink = nil
ns.Flux.Container.GetItemLink = function(bag, slot) if bag == 0 and slot == 13 then return liveLink end end
assert(account.QueueOverflowBagStack(0, 13) and account.QueueOverflowBagStack(0, 13) and #account.GetOutgoingStacks() == 1)
assert(not account.QueueOverflowBagStack(6, 13), "overflow capture only accepts carried bags")
assert(account.IsOutgoingBagSlot(0, 13))
assert(account.PromoteOutgoingStack() and draft[1] == 13 and not account.IsOutgoingBagSlot(0, 13),
	"a freed native slot takes the first qualified stack and releases its queue marker")
current.hyperlink = liveLink
draft = {}
do
	local attach = ns.Flux.Mail.AttachBagItem
	assert(account.QueueOverflowBagStack(0, 13) and account.QueueOverflowBagStack(0, 14))
	ns.Flux.Mail.AttachBagItem = function() return false end
	assert(not account.PromoteOutgoingStack() and #account.GetOutgoingStacks() == 2,
		"native rejection keeps the queued stack available")
	ns.Flux.Mail.AttachBagItem = function(bag, slot)
		assert(bag == 0 and slot == 13)
		return true
	end
	assert(account.PromoteOutgoingStack() and not HasSendMailItem(1) and not account.IsOutgoingBagSlot(0, 13)
		and account.IsOutgoingBagSlot(0, 14),
		"a native attachment still settling leaves the virtual queue exactly once")
	draft[1] = 13
	assert(#account.GetOutgoingStacks() == 1, "late native slot visibility keeps only the second stack queued")
	ns.Flux.Mail.AttachBagItem = attach
	draft = {}
end
account.ClearOutgoingStacks()
live[12].isLocked = false
do
	local transfer = ns.Flux.MailStorage.Transfer
	local originalMoney = transfer.ReadDraftMoney
	local previousWallet, previousPrice = GetMoney, GetSendMailPrice
	local wallet, postage, calls = 109, 30, 0
	GetMoney = function() return wallet end
	GetSendMailPrice = function() return postage end
	transfer.ReadDraftMoney = function() return 50, 0 end
	assert(account.QueueOverflowBagStack(0, 13))
	draft[1] = 1
	local function StartSend()
		calls = calls + 1
		return true
	end
	assert(not account.CanFundQueuedDraft(1) and not account.SendQueuedToAlt("Banker", true, StartSend)
		and calls == 0 and draft[1] == 1 and #account.GetOutgoingStacks() == 1,
		"one copper short of the entire mixed queue stops an alt send before submission")
	wallet = 110
	ns.Flux.Mail.HasExternalMailboxOwner = function() return true end
	assert(not account.SendQueuedToAlt("Banker", true, StartSend) and calls == 0
		and draft[1] == 1 and #account.GetOutgoingStacks() == 1,
		"an external mailbox owner cannot submit or discard the current queue")
	ns.Flux.Mail.HasExternalMailboxOwner = nil
	assert(account.CanFundQueuedDraft(1) and account.SendQueuedToAlt("Banker", true, StartSend) and calls == 1,
		"the exact wallet balance allows mixed queue dispatch")
	transfer.ReadDraftMoney = function() return 0, 0 end
	wallet = 59
	assert(not account.SendQueuedToAlt("Banker", false, StartSend) and calls == 1 and #account.GetOutgoingStacks() == 1,
		"an underfunded mixed Mail Storage deposit leaves the first parcel and queue untouched")
	wallet = 60
	assert(account.SendQueuedToAlt("Banker", false, StartSend) and calls == 2,
		"exact postage covers a mixed Mail Storage deposit")
	postage, wallet = 22, 1
	assert(account.CanFundQueuedDraft(1), "an unfamiliar postage quote stays subject to native validation")
	transfer.ReadDraftMoney, GetMoney, GetSendMailPrice = originalMoney, previousWallet, previousPrice
	draft = {}
	account.ClearOutgoingStacks()
end
for slot = 1, 200 do assert(account.ToggleOutgoingStack(bags[slot])) end
for slot = 201, 300 do
	live[slot] = {itemID = 5, hyperlink = link, stackCount = 1, isBound = false}
	if slot % 2 == 0 then
		assert(account.QueueOverflowBagStack(0, slot))
	else
		assert(account.ToggleOutgoingStack({owner = row.id, container = 0, slot = slot, source = "bags",
			itemID = 5, quantity = 1, identity = "item:5"}))
	end
end
local queued = account.GetOutgoingStacks()
local fullBagPlan = assert(account.PreviewStorageTransfer(queued, nil, "Friend-Realm"))
assert(#queued == 300 and fullBagPlan.excluded == 0 and fullBagPlan.quantity == 300 and #fullBagPlan.parcels == 25,
	"both queue entry points hold more than 240 stacks and every stack is packed into a native-sized parcel")
for _, size in ipairs({13, 30, 100, 200, 300}) do
	local batch = assert(account.PreviewStorageTransfer(queued, size, "Friend-Realm"))
	assert(#batch.parcels == math.ceil(size / 12) and batch.quantity == size
		and batch.parcels[1].recipient == "Friend-Realm" and batch.parcels[1].direct)
end
do
	local reads = 0
	for _, parcel in ipairs(fullBagPlan.parcels) do
		local stacks = parcel.stacks
		parcel.stacks = nil
		setmetatable(parcel, {__index = function(_, key)
			if key == "stacks" then reads = reads + 1; return stacks end
		end})
	end
	assert(account.BeginStorageTransfer(fullBagPlan))
	account.ClearOutgoingStacks()
	reads = 0
	for slot = 1, 300 do assert(account.IsOutgoingBagSlot(0, slot)) end
	assert(not account.IsOutgoingBagSlot(0, 301) and reads <= #fullBagPlan.parcels,
		"one bag sweep indexes each parcel once across all 300 stacks")
	live[300].stackCount = 2
	assert(not account.IsOutgoingBagSlot(0, 300), "a changed live stack loses its marker")
	live[300].stackCount = 1
	assert(account.StageNextStorageParcel(fullBagPlan, 1) == 12)
	account.ObserveStorageTransferSend("Friend-Realm")
	account.ConfirmStorageTransferSend(true)
	draft, reads = {}, 0
	for slot = 1, 12 do assert(not account.IsOutgoingBagSlot(0, slot)) end
	assert(account.IsOutgoingBagSlot(0, 13) and account.IsOutgoingBagSlot(0, 300) and reads == 0,
		"confirming the first parcel releases only its markers without walking the plan again")
	assert(account.CancelStorageTransfer())
end
local direct = assert(account.PreviewStorageTransfer(queued, 13, "Friend-Realm"))
assert(account.BeginStorageTransfer(direct) and account.StageNextStorageParcel(direct, 1) == 12)
assert(account.IsStorageParcelInDraft(direct, 1) and not account.IsStorageParcelInDraft(direct, 2),
	"only the verified staged parcel is already represented by the native attachment slots")
GetSendMailPrice = function() return 360 end
local stagedQuote, stagedRemaining, stagedNative = account.GetStorageTransferPostage(direct, 1)
assert(stagedQuote == 360 and stagedRemaining == 390 and stagedNative)
assert(account.GetStorageTransferPostage(direct, 2) == nil, "an unrelated occupied draft is not a quote source")
GetSendMailPrice = function() return 300 end
stagedQuote, stagedRemaining, stagedNative = account.GetStorageTransferPostage(direct, 1)
assert(stagedQuote == 300 and stagedRemaining == nil and stagedNative, "only this parcel can use its custom native quote")
GetSendMailPrice = nil
account.ObserveStorageTransferSend("Friend-Realm")
account.ConfirmStorageTransferSend(true)
draft = {}
reloadTransfer()
local resumed, second = account.GetStorageTransferPlan()
assert(second == 2 and resumed.parcels[second].direct and account.StageNextStorageParcel(resumed, second) == 1)
account.ObserveStorageTransferSend("Friend-Realm")
account.ConfirmStorageTransferSend(true)
assert(not account.GetStorageTransferPlan())

local function testAutomaticDelivery(alt, closeWhileWaiting, clearBeforeHook, clearFirstBeforeHook, changedDraft)
	saved, draft = {}, {}
	reloadTransfer()
	local timers, address, sent, enabled = {}, "", 0, true
	local subjectText, bodyText = "", ""
	local cod = changedDraft == "cod" and 90 or 0
	local previousCOD, previousSubject, previousBody = GetSendMailCOD, SendMailSubjectEditBox, SendMailBodyEditBox
	GetSendMailCOD = function() return cod end
	if changedDraft and changedDraft ~= "cod" then
		SendMailSubjectEditBox = {GetText = function() return subjectText end}
		SendMailBodyEditBox = {GetInputText = function() return bodyText end}
	end
	local function restoreDraftFields()
		GetSendMailCOD, SendMailSubjectEditBox, SendMailBodyEditBox = previousCOD, previousSubject, previousBody
	end
	local mail, storage = ns.Flux.Mail, ns.Flux.MailStorage
	ns.Flux.Timer = { After = function(delay, callback)
		if delay == 0 then callback() else timers[#timers + 1] = callback end
	end }
	mail.IsExpandedSendActive = function() return true end
	mail.FillDraft = function(recipient, subject)
		address, draft.recipient, subjectText = recipient, recipient, subject or ""
		return true
	end
	SendMailNameEditBox = {GetText = function() return address end}
	local recipient = "Friend-Realm"
	SendMailMailButton = {
		IsEnabled = function() return enabled end,
		Click = function()
			assert(not alt and #draft == (sent == 0 and 12 or 1))
			sent = sent + 1
			if clearBeforeHook then
				account.PrepareNativeStorageTransferSend(recipient, clearBeforeHook == "mismatch" and "Other subject" or "Items")
				draft = {}
			end
			account.ObserveStorageTransferSend(recipient, "Items")
		end,
	}
	storage.Deposit = function(to)
		assert(alt and to == recipient and #draft == (sent == 0 and 12 or 1))
		sent = sent + 1
		account.ObserveStorageTransferSend(recipient, "Storage subject")
		return true
	end
	storage.LinkOutgoingBatch = function(subject, _, number)
		assert(alt and subject:find("storage", 1, true) or alt and subject:find("Storage", 1, true))
		return "storage-parcel-" .. number
	end
	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	for slot = 1, 12 do draft[slot] = 13 + slot end
	local openingMoney = cod > 0 and 0 or 40
	local expectedMoney, expectedCOD = openingMoney, cod
	GetSendMailPrice = function() return #draft * 30 end
	GetSendMailMoney = function() return openingMoney end
	if alt then
		assert(account.SendQueuedToAlt(recipient, false, function()
			account.ObserveStorageTransferSend(recipient, "Initial storage subject")
			return true
		end))
	else
		if clearFirstBeforeHook then
			local subject = clearFirstBeforeHook == "mismatch" and "Other subject" or "Initial subject"
			account.PrepareNativeStorageTransferSend(recipient, subject)
			draft, openingMoney, cod = {}, 0, 0
		end
		account.ObserveStorageTransferSend(recipient, "Initial subject")
	end
	assert(sent == 0 and not next(timers) and #account.GetOutgoingStacks() == 0)
	assert(#account.GetStorageSentHistory() == 0, "an unconfirmed submission stays out of confirmed history")
	draft, address, openingMoney = {}, "", 0
	account.ConfirmStorageTransferSend(true)
	local first = assert(account.GetStorageSentHistory()[1])
	if clearFirstBeforeHook == "mismatch" then
		assert(not first.items and first.money == 0,
			"an unrelated pre-click cannot supply the first parcel's attachments or gold")
		restoreDraftFields()
		return
	end
	assert(first.parcel == 1 and first.quantity == 12 and first.postage == 360 and first.money == expectedMoney
		and first.cod == expectedCOD
		and first.recipient == recipient and first.delivery == (alt and "storage" or "ordinary") and next(first.items),
		"the initial native parcel retains the observed draft facts after the frame is cleared")
	if alt then assert(first.reference == "storage-parcel-1", "the logical batch retains the original storage parcel identity") end
	if changedDraft == "cod" then
		local waiting, index = account.GetStorageTransferPlan()
		assert(waiting and #timers == 0 and account.GetStorageTransferIssue(waiting, index) == "cod",
			"the initial COD parcel is recorded and the remaining parcel waits for an explicit review")
		restoreDraftFields()
		return
	end
	account.ConfirmStorageTransferSend(true)
	assert(#account.GetStorageSentHistory() == 1, "an extra success before the next submission does not duplicate history")
	assert(#timers == 1 and select(2, account.GetStorageTransferPlan()) == 1)
	live[1].isLocked = true
	table.remove(timers, 1)()
	assert(sent == 0 and not next(draft) and #timers == 1, "an unchanged locked stack waits before staging")
	live[1].isLocked = false
	if closeWhileWaiting then
		account.SuspendStorageTransferContinuation()
		table.remove(timers, 1)()
		assert(sent == 0 and #timers == 0 and select(2, account.GetStorageTransferPlan()) == 1,
			"switching tabs leaves the parcel available for explicit action during the mailbox visit")
		if alt then
			local restored, index, blocked, _, mode = account.GetStorageTransferPlan()
			assert(mode == "storage" and index == 1 and not blocked)
			assert(not account.SendPreparedStorageParcel(restored, index), "the recovery action requires a qualified draft")
			assert(account.StageNextStorageParcel(restored, index) == 12)
			address = "Other-Realm"
			assert(not account.SendPreparedStorageParcel(restored, index), "the recovery action refuses a mismatched recipient")
			address = recipient
			assert(account.SendPreparedStorageParcel(restored, index) and sent == 1)
			assert(not account.SendPreparedStorageParcel(restored, index), "a submitted parcel cannot be issued again")
			draft, address = {}, ""
			account.ConfirmStorageTransferSend(true)
			local resumed = account.GetStorageSentHistory()[1]
			assert(resumed.delivery == "storage" and resumed.reference == "storage-parcel-2"
				and resumed.batch == first.batch and resumed.parcel == 2,
				"recovery sends as storage under the original logical batch")
		end
		restoreDraftFields()
		return
	end
	if not alt then
		enabled = false
		table.remove(timers, 1)()
		assert(sent == 0 and #draft == 12 and #timers == 1, "a disabled Send waits with the qualified parcel intact")
		enabled = true
	end
	if changedDraft == "subject" then subjectText = "Edited subject" end
	if changedDraft == "body" then bodyText = "A new message" end
	table.remove(timers, 1)()
	if changedDraft then
		local waiting, index = account.GetStorageTransferPlan()
		assert(waiting and #draft == 12 and sent == 0 and #timers == 0
			and account.GetStorageTransferIssue(waiting, index) == "composition",
			"editing a follow-up stops automation and leaves the staged draft available")
		SendMailMailButton:Click()
		assert(sent == 1 and select(3, account.GetStorageTransferPlan()),
			"an explicit native Send can still submit the reviewed draft")
		account.ConfirmStorageTransferSend(true)
		restoreDraftFields()
		return
	end
	if clearBeforeHook == "mismatch" then
		assert(sent == 1 and not select(3, account.GetStorageTransferPlan()))
		account.ConfirmStorageTransferSend(true)
		assert(#account.GetStorageSentHistory() == 1 and select(2, account.GetStorageTransferPlan()) == 1,
			"an emptied draft with a different submit subject cannot advance the batch")
		restoreDraftFields()
		return
	end
	assert(sent == 1 and #timers == 0 and select(3, account.GetStorageTransferPlan()))
	draft, address = {}, ""
	account.ConfirmStorageTransferSend(true)
	local history = account.GetStorageSentHistory()
	assert(#history == 2 and history[1].parcel == 2 and history[1].batch == first.batch and history[1].postage == 360
		and history[1].quantity == 12 and history[1].stackCount == 12
		and history[1].money == 0 and history[1].cod == 0,
		"the first follow-up shares the batch and increments its parcel number without duplicating money")
	table.remove(timers, 1)()
	assert(sent == 2 and select(2, account.GetStorageTransferPlan()) == 2)
	account.ConfirmStorageTransferSend(false)
	assert(#timers == 0 and select(2, account.GetStorageTransferPlan()) == 2 and #account.GetStorageSentHistory() == 2,
		"a rejected send preserves its parcel and stops automatic continuation")
	restoreDraftFields()
end
testAutomaticDelivery(false)
testAutomaticDelivery(false, false, false, true)
testAutomaticDelivery(false, false, false, "mismatch")
testAutomaticDelivery(false, false, true)
testAutomaticDelivery(false, false, "mismatch")
testAutomaticDelivery(true)
testAutomaticDelivery(false, true)
testAutomaticDelivery(true, true)
testAutomaticDelivery(false, false, false, true, "cod")
testAutomaticDelivery(false, false, false, false, "subject")
testAutomaticDelivery(false, false, false, false, "body")

do
	saved, draft = {}, {}
	reloadTransfer()
	local timers, address, sent = {}, "", 0
	local mail, storage = ns.Flux.Mail, ns.Flux.MailStorage
	local recipient = "Friend-Realm"
	local routeAllowed, attachLimit = false, 0
	ns.Flux.Timer = { After = function(delay, callback)
		if delay == 0 then callback() else timers[#timers + 1] = callback end
	end }
	mail.FillDraft = function(to) address, draft.recipient = to, to; return true end
	SendMailNameEditBox = {GetText = function() return address end, SetText = function(value) address = value end}
	mail.AttachBagItem = function(_, slot)
		if #draft >= attachLimit then return false end
		draft[#draft + 1] = slot
		return true
	end
	storage.ValidateQueuedDeposit = function(to, items)
		assert(to == recipient and #items == 80 and not next(draft))
		for _, item in ipairs(items) do assert(item.link == link) end
		return routeAllowed, "unavailable"
	end
	storage.Deposit = function(to)
		assert(to == recipient and #draft == (sent < 6 and 12 or 8))
		sent = sent + 1
		account.ObserveStorageTransferSend(to, "storage:" .. sent)
		return true
	end
	storage.LinkOutgoingBatch = function(subject, _, number)
		assert(subject == "storage:" .. number and sent == number)
		return subject
	end
	for slot = 1, 80 do assert(account.ToggleOutgoingStack(bags[slot])) end
	assert(not account.SendVirtualQueueToAlt(recipient) and #account.GetOutgoingStacks() == 80
		and not next(draft) and not account.GetStorageTransferPlan(), "an unavailable destination keeps the virtual queue intact")
	routeAllowed = true
	assert(not account.SendVirtualQueueToAlt(recipient) and #account.GetOutgoingStacks() == 80
		and not account.GetStorageTransferPlan(), "a failure before attaching a stack releases the empty plan")
	draft, address, attachLimit = {}, "", 3
	assert(not account.SendVirtualQueueToAlt(recipient) and #draft == 3 and sent == 0)
	local partial, index = account.GetStorageTransferPlan()
	assert(not account.SendPreparedStorageParcel(partial, index)
		and not account.SendQueuedToAlt(recipient, false, storage.Deposit),
		"a partial draft cannot be sent through either storage action")
	draft, address, attachLimit = {}, "", 12
	assert(account.CancelStorageTransfer())
	for slot = 1, 80 do assert(account.ToggleOutgoingStack(bags[slot])) end
	local previousWallet, previousPrice = GetMoney, GetSendMailPrice
	local wallet = 2399
	GetMoney = function() return wallet end
	GetSendMailPrice = function() return math.max(1, #draft) * 30 end
	assert(not account.SendVirtualQueueToAlt(recipient) and #account.GetOutgoingStacks() == 80
		and not next(draft) and not account.GetStorageTransferPlan() and sent == 0,
		"an underfunded virtual Mail Storage deposit keeps all eighty stacks queued")
	wallet = 2400
	assert(account.SendVirtualQueueToAlt(recipient) and sent == 1, "an eligible alt sends the first full parcel immediately")
	GetMoney, GetSendMailPrice = previousWallet, previousPrice
	local plan, first, _, _, mode = account.GetStorageTransferPlan()
	assert(first == 1 and mode == "storage" and plan.quantity == 80 and #plan.parcels == 7 and #account.GetOutgoingStacks() == 0)
	for parcel = 1, 7 do
		assert(sent == parcel)
		assert(not account.SendPreparedStorageParcel(plan, parcel), "one native send remains in flight")
		draft, address = {}, ""
		account.ConfirmStorageTransferSend(true)
		if parcel < 7 then assert(#timers == 1); table.remove(timers, 1)() end
	end
	assert(#timers == 0 and not account.GetStorageTransferPlan())
	local history = account.GetStorageSentHistory()
	assert(#history == 7)
	for position, receipt in ipairs(history) do
		local parcel = 8 - position
		assert(receipt.parcel == parcel and receipt.reference == "storage:" .. parcel
			and receipt.batch == history[1].batch and receipt.delivery == "storage")
	end
	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	storage.ValidateQueuedDeposit = function(to, items, ordinary)
		assert(to == recipient and #items == 13 and not ordinary)
		return true
	end
	local relaySends = 0
	storage.DepositSelf = function(to)
		assert(to == recipient and #draft == (relaySends == 0 and 12 or 1))
		relaySends = relaySends + 1
		account.ObserveStorageTransferSend(to, "relay:" .. relaySends)
		return true
	end
	storage.LinkOutgoingBatch = function(subject) return subject end
	assert(account.SendVirtualQueueToAlt(recipient, false, true) and relaySends == 1)
	draft, address = {}, ""
	account.ConfirmStorageTransferSend(true)
	assert(#timers == 1)
	table.remove(timers, 1)()
	assert(relaySends == 2 and sent == 7, "the overflow parcel keeps the same alt and the relay delivery action")
	draft, address = {}, ""
	account.ConfirmStorageTransferSend(true)
	assert(not account.GetStorageTransferPlan())
	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	storage.ValidateQueuedDeposit = function(to, items, ordinary)
		assert(to == recipient and #items == 13 and ordinary)
		return true
	end
	local ordinarySent = 0
	storage.SendNormal = function(to)
		assert(to == recipient and #draft == 12)
		ordinarySent = ordinarySent + 1
		account.ObserveStorageTransferSend(to, "Ordinary mail")
		return true
	end
	SendMailMailButton.IsEnabled = function() return true end
	assert(account.SendVirtualQueueToAlt(recipient, true) and ordinarySent == 1,
		"an empty draft also sends immediately in Normal Mail mode")
	account.SuspendStorageTransferContinuation()
	draft, address = {}, ""
	account.ConfirmStorageTransferSend(true)
	local interrupted, nextIndex = account.GetStorageTransferPlan()
	assert(interrupted and nextIndex == 2 and #timers == 0 and ordinarySent == 1,
		"leaving the send tab stops the queue after the in-flight confirmation")

	saved, draft, address = {}, {}, ""
	reloadTransfer()
	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	local readDraft = storage.Transfer.Draft
	local metadataReady
	storage.Transfer.Draft = function() return metadataReady and readDraft() or {} end
	assert(account.SendVirtualQueueToAlt(recipient, true) and #draft == 12 and #timers == 1 and ordinarySent == 1)
	account.SuspendStorageTransferContinuation()
	metadataReady = true
	table.remove(timers, 1)()
	assert(ordinarySent == 1 and #timers == 0 and select(2, account.GetStorageTransferPlan()) == 1,
		"a tab change also stops a first send that was waiting for native attachment data")
	storage.Transfer.Draft = readDraft
	account.DiscardMailboxQueue()
	assert(not account.GetStorageTransferPlan() and #account.GetOutgoingStacks() == 0)
	reloadTransfer()
	assert(not account.GetStorageTransferPlan() and not next(saved.AccountMailBatches.active),
		"an ad hoc queue has no SavedVariables entry to restore")

	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	draft, address = {}, ""
	assert(account.SendVirtualQueueToAlt(recipient, true) and ordinarySent == 2)
	assert(not next(saved.AccountMailBatches.active), "an active inline batch keeps its unsent plan in memory only")
	account.DiscardMailboxQueue()
	account.DiscardMailboxQueue()
	assert(not account.GetStorageTransferPlan() and #account.GetOutgoingStacks() == 0)
	local waiting = account.GetStorageTransferHistory()
	assert(#waiting == 1 and waiting[1].unverified and waiting[1].quantity == 12
		and #account.GetStorageSentHistory() == 0,
		"the submitted parcel remains reviewable until its late acknowledgement")
	draft, address = {}, ""
	account.ConfirmStorageTransferSend(true)
	assert(#timers == 0 and ordinarySent == 2 and #account.GetStorageSentHistory() == 1
		and #account.GetStorageTransferHistory() == 1 and not account.GetStorageTransferHistory()[1].unverified,
		"the late acknowledgement promotes the same receipt and leaves unsent parcels discarded")
	assert(account.ToggleOutgoingStack(bags[1]))
	account.DiscardMailboxQueue()
	assert(#account.GetOutgoingStacks() == 0 and #account.GetStorageTransferHistory() == 1,
		"closing an unsent draft creates no additional history")

	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	assert(account.SendVirtualQueueToAlt(recipient, true) and ordinarySent == 3)
	account.DiscardMailboxQueue()
	account.ConfirmStorageTransferSend(false)
	assert(#account.GetStorageTransferHistory() == 1, "an explicit native failure removes the abandoned receipt")

	draft, address = {}, ""
	local lifecycle, previousEvents = {}, ns.Flux.Events
	ns.Flux.Events = {Register = function(event, handler) lifecycle[event] = handler end}
	reloadTransfer()
	for slot = 1, 13 do assert(account.ToggleOutgoingStack(bags[slot])) end
	assert(account.SendVirtualQueueToAlt(recipient, true) and ordinarySent == 4)
	assert(type(lifecycle.PLAYER_LOGOUT) == "function")
	lifecycle.PLAYER_LOGOUT()
	reloadTransfer()
	local history = account.GetStorageTransferHistory()
	assert(not account.GetStorageTransferPlan() and #account.GetOutgoingStacks() == 0 and not next(saved.AccountMailBatches.active)
		and #history == 2 and history[1].unverified and #account.GetStorageSentHistory() == 1,
		"reload keeps only the submitted receipt and cannot resume or resend the rest of the draft")
	ns.Flux.Events = previousEvents
end
do
	saved, draft = {}, {}
	reloadTransfer()
	local mail, storage, policy = ns.Flux.Mail, ns.Flux.MailStorage, {}
	ns.Flux.RestockPolicy = policy
	local address, sends, reserve = "", 0, 1
	destination = "Banker"
	SendMailNameEditBox = {GetText = function() return address end}
	mail.FillDraft = function(to) address, draft.recipient = to, to; return true end
	mail.AttachBagItem = function(_, slot) draft[#draft + 1] = slot; return true end
	storage.Deposit = function(to)
		assert(to == "Banker")
		sends = sends + 1
		return true
	end
	storage.Recipients = function() return {{address = destination, profileKey = destination .. "-Realm", eligible = true}} end
	policy.GetStockpileRestockProtection = function() return true, reserve end
	local plan = assert(account.PreviewStorageTransfer({bags[1]}))
	assert(account.BeginStorageTransfer(plan, "storage") and account.StageNextStorageParcel(plan, 1) == 1)
	reserve = 2
	assert(not account.SendPreparedStorageParcel(plan, 1) and sends == 0 and #draft == 1,
		"a stronger reserve leaves the draft and plan intact")
	assert(account.GetStorageTransferIssue(plan, 1) == "reserve")
	reloadTransfer()
	plan = assert(account.GetStorageTransferPlan())
	assert(account.GetStorageTransferIssue(plan, 1) == "reserve", "blocked parcel retains its issue on reload")
	assert(not account.SendPreparedStorageParcel(plan, 1) and sends == 0,
		"restored staging evidence still rejects a higher reserve")
	local guard = assert(account.GetStorageSendGuard())
	assert(not guard(address), "a deferred send also sees the reserve change")
	reserve = 1
	destination = "OtherBanker"
	assert(not account.SendPreparedStorageParcel(plan, 1) and sends == 0 and #draft == 1,
		"a changed automatic destination does not send the staged draft")
	assert(account.GetStorageTransferIssue(plan, 1) == "destination")
	destination = "Banker"
	assert(guard(address) and account.SendPreparedStorageParcel(plan, 1) and sends == 1,
		"the original destination and reserve can still dispatch the reviewed draft")
	assert(not account.GetStorageTransferIssue(plan, 1))
	saved.AccountMailBatches.active.buyer.stagedReserves = nil
	reserve = 1
	reloadTransfer()
	plan = assert(account.GetStorageTransferPlan())
	assert(not account.SendPreparedStorageParcel(plan, 1) and sends == 1,
		"legacy staged parcels with an unknown reserve baseline require review")
	local cancelled, reason = account.CancelStorageTransfer()
	assert(not cancelled and reason == "draft")
	draft = {}
	storage.Transfer.DraftReady = function() return false end
	C_Mail = {IsCommandPending = function() return true end}
	cancelled, reason = account.CancelStorageTransfer()
	assert(not cancelled and reason == "busy")
	C_Mail = nil
	assert(account.CancelStorageTransfer() and not guard(address) and address == "Banker",
		"an attachment-free draft can keep its recipient text after releasing the plan")
end
do
	saved, draft = {}, {}
	reloadTransfer()
	local mail, storage, ledger = ns.Flux.Mail, ns.Flux.MailStorage, ns.Flux.AcquisitionCosts
	local address, sends = "", 0
	local other = "|Hitem:5:4|h[Variant]|h"
	ATTACHMENTS_MAX_SEND, destination = 1, "Banker"
	ns.Flux.RestockPolicy = nil
	ns.Flux.Container.GetNumSlots = function() return 8 end
	ledger.GetIdentity = function(value) return value:match("|H(item:[%d:]+)|h") end
	ledger.NewMailCostQuote = nil
	storage.Transfer.DraftReady = function() return not next(draft) and address == "" end
	SendMailNameEditBox = {GetText = function() return address end}
	mail.FillDraft = function(to) address, draft.recipient = to, to; return true end
	mail.AttachBagItem = function(_, slot) draft[#draft + 1] = slot; return true end
	storage.LinkOutgoingBatch = nil
	storage.Deposit = function(to)
		sends = sends + 1
		account.ObserveStorageTransferSend(to, "Stored materials")
		return true
	end
	live = {
		{itemID = 5, hyperlink = link, stackCount = 1, isBound = false},
		{itemID = 5, hyperlink = link, stackCount = 2, isBound = false},
		{itemID = 5, hyperlink = other, stackCount = 3, isBound = false},
	}
	local before = assert(account.PreviewStorageTransfer(account.GetMailBagStacks()))
	assert(account.BeginStorageTransfer(before, "storage") and account.StageNextStorageParcel(before, 1) == 1)
	assert(account.SendPreparedStorageParcel(before, 1))
	draft, address, live[1] = {}, "", nil
	account.ConfirmStorageTransferSend(true)
	assert(account.StageNextStorageParcel(before, 2) == 1)
	assert(account.IsOutgoingBagSlot(0, 3), "the old plan's bag marker is available before re-review")
	destination = "OtherBanker"
	assert(not account.SendPreparedStorageParcel(before, 2))
	assert(not account.ReviewRemainingStorageTransfer(before, 2), "the staged draft must be cleared first")
	draft = {}
	live = {
		[5] = {itemID = 5, hyperlink = link, stackCount = 10, isBound = false},
		[7] = {itemID = 5, hyperlink = other, stackCount = 2, isBound = false},
		[8] = {itemID = 5, hyperlink = "|Hitem:5:9|h[Other]|h", stackCount = 20, isBound = false},
	}
	assert(not account.ReviewRemainingStorageTransfer(before, 2) and account.GetStorageTransferPlan() == before,
		"a missing variant quantity keeps the old plan and does not substitute other copies")
	live[7].stackCount = 3
	local after = assert(account.ReviewRemainingStorageTransfer(before, 2))
	local current, index = account.GetStorageTransferPlan()
	assert(after == current and index == 2 and after.quantity == 6 and #after.parcels == 3)
	assert(after.parcels[1].recipient == "Banker" and after.parcels[2].recipient == "OtherBanker"
		and after.parcels[3].recipient == "OtherBanker" and #account.GetStorageSentHistory() == 1)
	assert(after.parcels[2].stacks[1].slot == 5 and after.parcels[2].quantity == 2
		and after.parcels[3].stacks[1].slot == 7 and after.parcels[3].quantity == 3,
		"the fresh review uses current slots and preserves exact unsent variant quantities")
	assert(account.IsOutgoingBagSlot(0, 5) and account.IsOutgoingBagSlot(0, 7) and not account.IsOutgoingBagSlot(0, 3),
		"replacing the plan indexes the re-reviewed bag slots")
	assert(sends == 1 and not next(draft) and address == "Banker", "re-review only updates the plan")

	saved, draft, address = {}, {}, ""
	reloadTransfer()
	live = {[2] = {itemID = 5, hyperlink = link, stackCount = 2, isBound = false}}
	local unstaged = assert(account.PreviewStorageTransfer(account.GetMailBagStacks()))
	assert(account.BeginStorageTransfer(unstaged, "storage"))
	local previousOpen = storage.IsOpen
	storage.IsOpen = function() return false end
	assert(account.StageNextStorageParcel(unstaged, 1) == 0 and not account.GetStorageTransferIssue(unstaged, 1),
		"a temporary staging block keeps the original preparation action")
	storage.IsOpen = previousOpen
	live[6], live[2] = live[2], nil
	destination = "Overflow"
	assert(account.StageNextStorageParcel(unstaged, 1) == 0 and not next(draft)
		and account.GetStorageTransferIssue(unstaged, 1) == "selection",
		"old stack coordinates require re-review before any draft is created")
	reloadTransfer()
	unstaged = assert(account.GetStorageTransferPlan())
	assert(account.GetStorageTransferIssue(unstaged, 1) == "selection",
		"a batch blocked before staging is still ready for review after reload")
	local atMailbox = false
	context.MailStorage.IsOpen = function() return atMailbox end
	mail.GetStorageTransferIssueText = function(issue)
		assert(issue == "selection")
		return "The bag stacks changed."
	end
	events.GOLD_RESTOCK_CHANGED()
	assert(projected[2].label == "Review remaining parcels to OtherBanker" and not projected[2].canResume
		and projected[2].help:find("Visit a mailbox", 1, true) and not resume,
		"Pending shows the outstanding review while away from the mailbox")
	atMailbox, opened = true, false
	events.GOLD_RESTOCK_CHANGED()
	assert(projected[2].canResume and projected[2].help == "The bag stacks changed.")
	resume(projected[2].id)
	assert(opened and not next(draft) and sends == 1, "Pending opens review without staging or sending")
	local recovered = assert(account.ReviewRemainingStorageTransfer(unstaged, 1))
	assert(projected[2].label == "Storage parcel 1 of 1 to Overflow",
		"the recovery entry returns to the ordinary parcel entry after re-review")
	assert(recovered.parcels[1].recipient == "Overflow" and recovered.parcels[1].stacks[1].slot == 6
		and recovered.quantity == 2 and not account.GetStorageTransferIssue(recovered, 1)
		and address == "" and sends == 1, "an unstaged recovery preserves quantity and leaves the draft empty")
end
do
	local lifecycle = {MAIL_CLOSED = function() end, MAIL_SHOW = function() end}
	ns.Flux.Events = {Register = function(event, handler) lifecycle[event] = handler end}
	local function StartSend()
		saved, draft = {}, {}
		reloadTransfer()
		destination = "Banker"
		local storage = ns.Flux.MailStorage
		storage.Transfer.DraftReady = function() return not next(draft) end
		local plan = assert(account.PreviewStorageTransfer(account.GetMailBagStacks()))
		assert(#plan.parcels == 1 and account.BeginStorageTransfer(plan) and account.StageNextStorageParcel(plan, 1) == 1)
		account.ObserveStorageTransferSend("Banker")
		assert(select(3, account.GetStorageTransferPlan()) and not select(7, account.GetStorageTransferPlan()))
		draft = {}
		return plan
	end
	local plan = StartSend()
	lifecycle.MAIL_CLOSED()
	assert(not select(7, account.GetStorageTransferPlan()))
	lifecycle.MAIL_SHOW()
	assert(select(7, account.GetStorageTransferPlan()) and projected[2].canResume,
		"Pending offers review when an unconfirmed persistent send survives a mailbox visit")
	assert(account.StageNextStorageParcel(plan, 1) == 0 and not account.CancelStorageTransfer())
	C_Mail = {IsCommandPending = function() return true end}
	assert(not account.SkipUnverifiedStorageParcel(plan, 1), "review cannot advance while a native send may still be pending")
	C_Mail = nil
	account.ConfirmStorageTransferSend(true)
	assert(not account.GetStorageTransferPlan() and #account.GetStorageSentHistory() == 1
		and not account.SkipUnverifiedStorageParcel(plan, 1), "a late confirmation wins before the recovery is accepted")

	plan = StartSend()
	lifecycle.MAIL_CLOSED()
	lifecycle.MAIL_SHOW()
	assert(account.SkipUnverifiedStorageParcel(plan, 1))
	account.ConfirmStorageTransferSend(true)
	assert(not account.GetStorageTransferPlan() and #account.GetStorageSentHistory() == 0
		and account.GetStorageTransferHistory()[1].unverified and not next(draft),
		"accepting recovery records only the unconfirmed parcel and sends nothing")
end
do
	saved, draft = {}, {}
	reloadTransfer()
	local costs, mail = ns.Flux.AcquisitionCosts, ns.Flux.Mail
	local getID, getProof, settle = costs.NewTransactionID, costs.GetMailCostProof, costs.SendMailTransfer
	local previousFill, originalDestination = mail.FillDraft, account.GetStorageDestination
	local recipient, subject, settled = "Banker", nil, 0
	local clock = GetServerTime
	GetServerTime = function() return 1760000000 end
	destination = recipient
	costs.NewTransactionID = function() return "fixture:47" end
	costs.GetMailCostProof = function() return "receipt-cost-proof" end
	costs.SendMailTransfer = function(reference, shipment)
		assert(reference == subject and shipment.sender == "buyer" and shipment.recipient == "cost-banker"
			and shipment.senderAddress == "Buyer-Realm" and shipment.recipientAddress == recipient
			and shipment.items["item:5"] == 2)
		settled = settled + 1
		return true, 2, 19
	end
	mail.FillDraft = function(to, title) subject, draft.recipient = title, to; return true end
	account.GetStorageDestination = function(item, eligible)
		local target, reason, space = originalDestination(item, eligible)
		target.costOwner = "cost-banker"
		return target, reason, space
	end
	local plan = assert(account.PreviewStorageTransfer(account.GetMailBagStacks()))
	assert(account.BeginStorageTransfer(plan, nil, true) and account.StageNextStorageParcel(plan, 1) == 1)
	assert(subject and subject:match("^Flux Transfer %d+%-47$"))
	account.ObserveStorageTransferSend(recipient, subject)
	account.DiscardMailboxQueue()
	local record = account.GetStorageTransferHistory()[1]
	assert(record.unverified and record.reference == subject and record.costProof == "receipt-cost-proof"
		and record.recipientCostOwner == "cost-banker" and settled == 0,
		"an interrupted routed send saves its association and lot proof without moving costs")
	draft = {}
	account.ConfirmStorageTransferSend(true)
	account.ConfirmStorageTransferSend(true)
	record = account.GetStorageSentHistory()[1]
	assert(settled == 1 and #account.GetStorageTransferHistory() == 1 and record.costKnown == 2
		and record.costCopper == 19 and not record.unverified and not record.costProof,
		"one late acknowledgement moves the actual attributed cost and promotes the receipt once")
	costs.NewTransactionID, costs.GetMailCostProof, costs.SendMailTransfer = getID, getProof, settle
	mail.FillDraft, account.GetStorageDestination = previousFill, originalDestination
	GetServerTime = clock
end
do
	local storage = ns.Flux.MailStorage
	local result = {items = {["item:5"] = 2}, quantity = 2, stackCount = 1}
	for _, deliveryOrder in ipairs({"before-reload", "before-review", "after-review"}) do
		saved, draft = {}, {}
		reloadTransfer()
		local reference = "storage-parcel-1"
		storage.LinkOutgoingBatch = function(_, batch, index)
			assert(batch == 1 and index == 1)
			return reference
		end
		storage.Deposit = function(to)
			account.ObserveStorageTransferSend(to, "Stored materials")
			return true
		end
		local plan = assert(account.PreviewStorageTransfer(account.GetMailBagStacks()))
		assert(account.BeginStorageTransfer(plan, "storage") and account.StageNextStorageParcel(plan, 1) == 1)
		assert(account.SendPreparedStorageParcel(plan, 1))
		draft = {}
		local function Observe()
			assert(account.RecordObservedStorageBatch(reference, 1, "Buyer-Realm", "Banker", result, 10, 1))
		end
		if deliveryOrder == "before-reload" then
			Observe()
			account.ConfirmStorageTransferSend(false)
			assert(account.RecordObservedStorageBatch(reference, 1, "Buyer-Realm", "Banker", result, 15, 1))
			local active, index, busy, unresolved, _, activeRef, reviewable, observed = account.GetStorageTransferPlan()
			assert(active and index == 1 and busy and unresolved and activeRef == reference and reviewable and observed == 10,
				"a late native failure does not invalidate already observed delivery")
			assert(account.StageNextStorageParcel(active, 1) == 0 and not account.SendPreparedStorageParcel(active, 1),
				"an already observed parcel remains blocked from resend")
		end
		reloadTransfer()
		local active, _, _, _, _, activeRef = account.GetStorageTransferPlan()
		assert(activeRef == reference, "the native wire reference survives a dropped acknowledgement and reload")
		if deliveryOrder == "before-review" then
			Observe()
			assert(select(8, account.GetStorageTransferPlan()) == 10 and #account.GetStorageTransferHistory() == 0,
				"delivery evidence updates the active parcel")
		end
		assert(account.SkipUnverifiedStorageParcel(active, 1))
		Observe()
		local history = account.GetStorageTransferHistory()
		assert(#history == 1 and history[1].batch == 1 and history[1].parcel == 1
			and history[1].reference == reference and history[1].deliveryObservedAt == 10
			and history[1].unverified and #account.GetStorageSentHistory() == 0,
			"receipt and explicit recovery produce one wire-keyed history row in either order")
	end
	saved, draft = {}, {}
	reloadTransfer()
	local plan = assert(account.PreviewStorageTransfer(account.GetMailBagStacks()))
	assert(account.BeginStorageTransfer(plan, "storage", true) and account.StageNextStorageParcel(plan, 1) == 1)
	assert(account.SendPreparedStorageParcel(plan, 1))
	account.DiscardMailboxQueue()
	draft = {}
	reloadTransfer()
	assert(account.RecordObservedStorageBatch("storage-parcel-1", 1, "Buyer-Realm", "Banker", result, 10, 1))
	local observed = account.GetStorageTransferHistory()
	assert(#observed == 1 and observed[1].deliveryObservedAt == 10 and observed[1].unverified
		and #account.GetStorageSentHistory() == 0 and not account.GetStorageTransferPlan(),
		"recipient evidence updates the retained receipt after reload without returning the abandoned queue")
end
do
	saved, draft = {}, {}
	reloadTransfer()
	ATTACHMENTS_MAX_SEND = 12
	local recipient, address, subject, body, gold, cod, wallet = "Friend-Realm", "", "Supplies", "For the next craft.", 40, 0, 1000
	local previousMoney, previousCOD, previousWallet, previousPrice = GetSendMailMoney, GetSendMailCOD, GetMoney, GetSendMailPrice
	local previousSubject, previousBody = SendMailSubjectEditBox, SendMailBodyEditBox
	local mail, storage = ns.Flux.Mail, ns.Flux.MailStorage
	local timers, sends = {}, {}
	GetSendMailMoney = function() return gold end
	GetSendMailCOD = function() return cod end
	GetSendMailPrice = function() return math.max(1, #draft) * 30 end
	GetMoney = function() return wallet end
	SendMailNameEditBox = {GetText = function() return address end, SetText = function(_, value) address = value end}
	SendMailSubjectEditBox = {GetText = function() return subject end, SetText = function(_, value) subject = value end}
	SendMailBodyEditBox = {GetInputText = function() return body end}
	ns.Flux.Timer = {After = function(delay, callback)
		if delay == 0 then callback() else timers[#timers + 1] = callback end
	end}
	mail.IsExpandedSendActive = function() return true end
	mail.FillDraft = function(to, title, message)
		assert(address == "" and subject == "" and body == "")
		address, subject, body = to, title or "", message or ""
		return true
	end
	mail.AttachBagItem = function(_, slot) draft[#draft + 1] = slot; return true end
	storage.Transfer.DraftReady = nativeDraftReady
	local typedDispatch
	storage.ValidateQueuedDeposit = function(to, _, ordinary, _, composition, typedRecipient)
		assert(ordinary)
		typedDispatch = typedRecipient
		return storage.Transfer.DraftReady({}, to, composition)
	end
	local function send()
		assert(address == recipient)
		sends[#sends + 1] = {subject = subject, body = body, gold = gold, stacks = #draft}
		account.PrepareNativeStorageTransferSend(address, subject)
		local sentSubject = subject
		draft, address, subject, body, gold = {}, "", "", "", 0
		account.ObserveStorageTransferSend(recipient, sentSubject)
		return true
	end
	local enabled = false
	SendMailMailButton = {IsEnabled = function() return enabled end, Click = send}
	storage.SendNormal = send
	ns.Flux.RestockPolicy = {}
	live = {}
	for slot = 1, 13 do live[slot] = {itemID = 5, hyperlink = link, stackCount = 1, isBound = false} end
	ns.Flux.Container.GetNumSlots = function() return 13 end
	local fresh = account.GetMailBagStacks()
	for slot = 1, 13 do assert(account.ToggleOutgoingStack(fresh[slot])) end
	cod = 70
	assert(not account.SendVirtualQueueToAlt(recipient, true) and #account.GetOutgoingStacks() == 13 and #draft == 0,
		"a completely virtual composition with COD is left intact for an explicit native draft")
	local typedCOD = GetSendMailCOD
	local priorMoneyFrame, priorInput, priorCODButton = SendMailMoney, MoneyInputFrame_GetCopper, SendMailCODButton
	GetSendMailCOD, SendMailMoney = nil, {}
	MoneyInputFrame_GetCopper = function() return cod end
	SendMailCODButton = {GetChecked = function() return true end}
	assert(not account.SendVirtualQueueToAlt(recipient, true) and #draft == 0,
		"the native C.O.D. selection also blocks staging on a client without a COD getter")
	GetSendMailCOD = typedCOD
	SendMailMoney, MoneyInputFrame_GetCopper, SendMailCODButton = priorMoneyFrame, priorInput, priorCODButton
	cod, wallet = 0, 400
	assert(not account.SendVirtualQueueToAlt(recipient, true) and #account.GetOutgoingStacks() == 13 and #draft == 0,
		"a known shortfall includes the gold and postage for both parcels")
	wallet, address = 1000, "Other-Realm"
	assert(not account.SendVirtualQueueToAlt(recipient, true) and #account.GetOutgoingStacks() == 13 and #draft == 0,
		"selecting an alt cannot silently redirect existing composition")
	address = ""
	assert(account.SendVirtualQueueToAlt(recipient, true) and #draft == 12 and #sends == 0,
		"the first staged parcel preserves the authored subject, body and gold while Send is unavailable")
	assert(address == recipient and subject == "Supplies" and body == "For the next craft." and gold == 40)
	enabled = true
	table.remove(timers, 1)()
	assert(#sends == 1 and sends[1].gold == 40 and sends[1].body == "For the next craft."
		and sends[1].subject == "Supplies" and sends[1].stacks == 12)
	account.ConfirmStorageTransferSend(true)
	table.remove(timers, 1)()
	assert(#sends == 2 and sends[2].subject == "Supplies" and sends[2].body == "" and sends[2].gold == 0
		and sends[2].stacks == 1, "the second parcel repeats the subject alone")
	account.ConfirmStorageTransferSend(true)
	assert(#account.GetStorageSentHistory() == 2 and not account.GetStorageTransferPlan())
	recipient, address, subject, body, gold = "OutsideRoster-Other", "", "Typed subject", "Typed body", 20
	assert(account.ToggleOutgoingStack(fresh[13]) and not account.SendVirtualQueueToRecipient() and #sends == 2,
		"the typed-recipient action requires an address")
	address = recipient
	storage.SendNormal = function() error("typed recipients use the native send control") end
	assert(account.SendVirtualQueueToRecipient() and typedDispatch and #sends == 3 and sends[3].stacks == 1
		and sends[3].gold == 20 and sends[3].body == "Typed body",
		"the typed-recipient path uses the same composition and native send without redirecting the draft")
	account.ConfirmStorageTransferSend(true)
	assert(#account.GetStorageSentHistory() == 3 and not account.GetStorageTransferPlan())
	GetSendMailMoney, GetSendMailCOD, GetMoney, GetSendMailPrice = previousMoney, previousCOD, previousWallet, previousPrice
	SendMailSubjectEditBox, SendMailBodyEditBox = previousSubject, previousBody
end

print("Account transfer batching, reserves, split quantities, historical cost, and confirmed parcel progression passed.")
