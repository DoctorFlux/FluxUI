local _, ns = ...
local Flux = ns.Flux
local Account = Flux.AccountInventory
local activePlan, mailboxPlan, closedParcel, checkedBatchStore, noticeQueued, deliveryIntent, preparedSend
local selectedOwner, selected, bySlot = nil, {}, {}
local waitingBagMarks

local function Notify()
	if noticeQueued then return end
	local context = ns.MailStorageContext
	if not context or not context.Emit then return end
	local function Publish()
		noticeQueued = nil
		context:Emit("ACCOUNT_STORAGE_TRANSFER_CHANGED")
	end
	if Flux.Timer and Flux.Timer.After then
		noticeQueued = true
		Flux.Timer.After(0, Publish)
	else
		Publish()
	end
end

local function CurrentOwner()
	if Account.GetCurrentCharacterID then return Account.GetCurrentCharacterID() end
	local store = Flux.Inventory.Store
	local player = store.GetCurrentCharacterName()
	for _, character in ipairs(Account.GetCharacters()) do
		if character.current and character.key == player then return character.id end
	end
end

local function BatchStore(create)
	local store = Flux.Inventory.Store
	local root = store.GetSyncDB and store.GetSyncDB()
	if not root then return end
	if create and root.AccountMailBatches == nil then root.AccountMailBatches = { version = 1, serial = 0, active = {} } end
	local batches = root.AccountMailBatches
	if type(batches) ~= "table" or batches.version ~= 1 or type(batches.active) ~= "table" then return end
	if checkedBatchStore ~= batches then
		checkedBatchStore = batches
		for owner, saved in pairs(batches.active) do
			local plan = type(saved) == "table" and saved.plan
			local parcel = type(plan) == "table" and type(plan.parcels) == "table" and plan.parcels[1]
			if type(parcel) == "table" and parcel.direct and not saved.approved and (saved.awaitingFirst or saved.firstConfirmed
				or saved.delivery == "ordinary" or saved.delivery == "storage") then
				batches.active[owner] = nil
			end
		end
	end
	return batches
end

local function TransferFields(source, fields)
	local result = {}
	for _, field in ipairs(fields) do
		local value = source[field]
		if not (issecretvalue and issecretvalue(value)) then
			local kind = type(value)
			if kind == "string" or kind == "number" or kind == "boolean" then result[field] = value end
		end
	end
	return result
end

local planFields = { "owner", "quantity", "excluded", "covered", "copper", "excess", "routeMode" }
local parcelFields = { "recipient", "owner", "costOwner", "reason", "space", "recordedMailStacks", "quantity", "covered", "copper", "direct", "excess", "routeMode" }
local stackFields = { "bag", "slot", "link", "quantity", "stackQuantity", "stockpile", "reason", "override" }
local exclusionFields = { "itemID", "label", "reason", "quantity", "stacks" }
local rowFields = { "owner", "source", "identity", "container", "slot", "itemID", "quantity",
	"name", "class", "subclass", "quality", "expansion", "profession", "reagent", "reagentType" }

local function SavedPlan(plan)
	local saved = TransferFields(plan, planFields)
	saved.parcels = {}
	for index, parcel in ipairs(plan.parcels) do
		local copy = TransferFields(parcel, parcelFields)
		copy.stacks = {}
		for slot, stack in ipairs(parcel.stacks) do
			local selected = TransferFields(stack, stackFields)
			selected.row = TransferFields(stack.row, rowFields)
			copy.stacks[slot] = selected
		end
		saved.parcels[index] = copy
	end
	if plan.exclusions then
		saved.exclusions = {}
		for index, entry in ipairs(plan.exclusions) do
			saved.exclusions[index] = TransferFields(entry, exclusionFields)
		end
	end
	return saved
end

local function WaitingList(store, owner, create)
	if not store or not owner then return end
	if create and store.waiting == nil then store.waiting = {} end
	if type(store.waiting) ~= "table" then return end
	if create and store.waiting[owner] == nil then store.waiting[owner] = {} end
	local waiting = store.waiting[owner]
	if type(waiting) == "table" then return waiting end
end

local function QualifiedSavedBatch(saved, owner)
	return type(saved) == "table" and type(saved.plan) == "table" and saved.plan.owner == owner
		and type(saved.confirmed) == "table" and type(saved.index) == "number"
		and type(saved.plan.parcels) == "table" and type(saved.plan.parcels[saved.index]) == "table"
		and (not saved.costOwner or saved.costOwner == Flux.AcquisitionCosts.GetCurrentOwner())
end

local function PromoteWaiting(store, owner)
	local waiting = WaitingList(store, owner)
	for index, saved in ipairs(waiting or {}) do
		if QualifiedSavedBatch(saved, owner) then
			table.remove(waiting, index)
			if #waiting == 0 then store.waiting[owner] = nil end
			store.active[owner] = saved
			waitingBagMarks = nil
			return saved
		end
	end
end

local function CurrentBatch()
	local store = BatchStore()
	if not store or (not mailboxPlan and not next(store.active) and not store.waiting) then return end
	local owner = CurrentOwner()
	if mailboxPlan and mailboxPlan.saved.plan.owner == owner then
		local costOwner = mailboxPlan.saved.costOwner
		if not costOwner or costOwner == Flux.AcquisitionCosts.GetCurrentOwner() then return mailboxPlan, store end
	end
	local saved = owner and store.active[owner]
	if not saved then saved = PromoteWaiting(store, owner) end
	if not QualifiedSavedBatch(saved, owner) then return end
	if not activePlan or activePlan.saved ~= saved then
		if saved.submitted then saved.unresolved, saved.submitted = true, nil end
		activePlan = { saved = saved, plan = saved.plan }
	end
	return activePlan, store
end

local function BagStackLink(info, bag, slot)
	local link = info.hyperlink or info.link
	local container = Flux.Container
	if issecretvalue and issecretvalue(link) then return end
	if not link and container and container.GetItemLink then return container.GetItemLink(bag, slot) end
	return link
end

local function LiveStack(row, current, observed)
	if not row or row.source ~= "bags" or not current or row.owner ~= current then
		return nil, nil, nil, nil, "carried"
	end
	if not row.identity then return nil, nil, nil, nil, "unavailable" end
	local bag, slot = tonumber(row.container), tonumber(row.slot)
	local container = Flux.Container
	local info = observed or (bag and slot and container and container.GetItemInfo(bag, slot))
	if not info then return nil, nil, nil, nil, "changed" end
	if issecretvalue and (issecretvalue(info.isLocked) or issecretvalue(info.isBound)) then
		return nil, nil, nil, nil, "unavailable"
	end
	if info.isLocked then return nil, nil, nil, nil, "busy" end
	if info.isBound == true then return nil, nil, nil, nil, "bound" end
	local link = BagStackLink(info, bag, slot)
	local quantity = info.stackCount or info.count
	if issecretvalue and issecretvalue(quantity) then return nil, nil, nil, nil, "unavailable" end
	local identity = Flux.AcquisitionCosts.GetIdentity(link)
	if row.identity ~= identity or row.quantity ~= quantity or type(quantity) ~= "number" or quantity <= 0 then
		return nil, nil, nil, nil, "changed"
	end
	local item = Flux.Item and Flux.Item.GetInfo
	local bind = item and select(14, item(link))
	if issecretvalue and issecretvalue(bind) or type(bind) ~= "number" then
		return nil, nil, nil, nil, "unavailable"
	end
	if bind == (LE_ITEM_BIND_ON_ACQUIRE or 1) or bind ~= 0 and info.isBound ~= false then
		return nil, nil, nil, nil, "bound"
	end
	local gear = _G.FluxRespec and _G.FluxRespec.GearSetLock
	if gear and gear.IsSlotProtected and gear.IsSlotProtected(bag, slot) then return nil, nil, nil, nil, "gear" end
	if Flux.Disenchant and Flux.Disenchant.IsReservedSlot and Flux.Disenchant.IsReservedSlot(bag, slot) then
		return nil, nil, nil, nil, "reserved"
	end
	local junk = _G.FluxVendorJunk
	if junk and junk.IsExplicitUseful and junk.IsExplicitUseful(row.itemID) then return nil, nil, nil, nil, "protected" end
	return bag, slot, link, quantity
end

local function Selection()
	local owner = CurrentOwner()
	if owner ~= selectedOwner then selectedOwner, selected, bySlot = owner, {}, {} end
	return owner
end

function Account.GetOutgoingStacks()
	Selection()
	return selected
end

function Account.HasOutgoingBagMarks()
	return #Account.GetOutgoingStacks() > 0 or CurrentBatch() ~= nil
end

function Account.EstimateQueuedPostage(draftCount, queuedCount)
	local cost = GetSendMailPrice and GetSendMailPrice()
	if issecretvalue and issecretvalue(cost) or type(cost) ~= "number" or cost < 0 then return end
	local base = 30
	if cost ~= base * math.max(1, draftCount) then return end
	return base * (draftCount + queuedCount)
end

function Account.GetSelfRelayDraftSize(draftCount)
	local current = deliveryIntent and deliveryIntent.relay and CurrentBatch()
	if not current then return draftCount + #Account.GetOutgoingStacks() end
	local saved = current.saved
	if saved.relayPostageID then return draftCount, saved.relayPostageID end
	local stacks = saved.staged and 0 or draftCount
	for index = saved.index, #current.plan.parcels do
		stacks = stacks + #current.plan.parcels[index].stacks
	end
	return stacks
end

function Account.GetMailBagStacks(matchIdentity)
	local owner, container = Selection(), Flux.Container
	local bags = Flux.Inventory.Containers
	local stacks = {}
	if not (owner and bags and container and container.GetNumSlots) then return stacks end
	for _, bag in ipairs(bags.GetCarriedBagIDs()) do
		for slot = 1, container.GetNumSlots(bag) or 0 do
			local info = container.GetItemInfo(bag, slot)
			if info and info.itemID then
				local link, quantity = BagStackLink(info, bag, slot), info.stackCount or info.count
				local identity = Flux.AcquisitionCosts.GetIdentity(link)
				if identity and (not matchIdentity or identity == matchIdentity)
					and not (issecretvalue and issecretvalue(quantity)) and type(quantity) == "number" and quantity >= 1 then
					local row = { owner = owner, container = bag, slot = slot, source = "bags", itemID = info.itemID,
						identity = identity, link = link, quantity = quantity, texture = info.iconFileID, quality = info.quality }
					if LiveStack(row, owner, info) then stacks[#stacks + 1] = row end
				end
			end
		end
	end
	return stacks
end

local function NewTransferProtection(liveAllowance)
	local policy = Flux.RestockPolicy
	if policy and policy.NewTransferProtection then return policy.NewTransferProtection(liveAllowance) end
	return function(itemID, quantity)
		return policy and policy.IsProtectedForTransfer and policy.IsProtectedForTransfer(itemID, quantity, liveAllowance)
	end
end

local function ManagedDraft()
	local owner = Flux.Disenchant
	return owner and owner.IsManagedOutgoingDraft and owner.IsManagedOutgoingDraft()
end

local function StoreOutgoingStack(row)
	if ManagedDraft() then return false, "managedDraft" end
	local key = row.container .. ":" .. row.slot
	local previous = bySlot[key]
	if previous then
		for index, stack in ipairs(selected) do
			if stack == previous then selected[index], bySlot[key] = row, row; return true end
		end
	end
	selected[#selected + 1], bySlot[key] = row, row
	return true
end

local function AddOutgoingStack(row, owner, info)
	if not LiveStack(row, owner, info) then return false, "protected" end
	if Flux.RestockPolicy then
		local previous = bySlot[row.container .. ":" .. row.slot]
		local total, variantTotal = row.quantity, row.quantity
		for _, stack in ipairs(selected) do
			if stack ~= previous and stack.itemID == row.itemID then
				total = total + stack.quantity
				if stack.identity == row.identity then variantTotal = variantTotal + stack.quantity end
			end
		end
		local protected = NewTransferProtection()
		if protected(row.itemID, total, row.identity, variantTotal) then return false, "reserve" end
	end
	return StoreOutgoingStack(row)
end

function Account.ToggleOutgoingStack(row)
	local owner = Selection()
	if not row or not owner or row.owner ~= owner then return false end
	local key = row.container .. ":" .. row.slot
	local previous = bySlot[key]
	if previous and previous.identity == row.identity and previous.quantity == row.quantity then
		for index, stack in ipairs(selected) do
			if stack == previous then table.remove(selected, index); break end
		end
		bySlot[key] = nil
		return true
	end
	return AddOutgoingStack(row, owner)
end

function Account.IsOutgoingStackSelected(row)
	Selection()
	local previous = bySlot[row.container .. ":" .. row.slot]
	return previous and previous.identity == row.identity and previous.quantity == row.quantity or false
end

local function PlannedBagRow(current, key)
	local marks = current.bagMarks
	local index = current.saved.index
	if not marks or marks.plan ~= current.plan then
		local parcels, slots = current.plan.parcels, {}
		for parcelIndex = #parcels, index, -1 do
			local stacks = parcels[parcelIndex].stacks
			for stackIndex = #stacks, 1, -1 do
				local stack = stacks[stackIndex]
				local position = stack.bag .. ":" .. stack.slot
				slots[position] = {row = stack.row, parcel = parcelIndex, following = slots[position]}
			end
		end
		marks = {plan = current.plan, slots = slots}
		current.bagMarks = marks
	end
	local entry = marks.slots[key]
	while entry and entry.parcel < index do entry = entry.following end
	marks.slots[key] = entry
	return entry and entry.row
end

local function WaitingBagSlots(owner)
	local waiting = WaitingList(BatchStore(), owner)
	if not waiting then return end
	local actor = Flux.AcquisitionCosts.GetCurrentOwner()
	if not waitingBagMarks or waitingBagMarks.list ~= waiting or waitingBagMarks.actor ~= actor then
		local slots = {}
		for _, saved in ipairs(waiting) do
			if QualifiedSavedBatch(saved, owner) then
				for index = saved.index, #saved.plan.parcels do
					for _, stack in ipairs(saved.plan.parcels[index].stacks) do
						if stack.bag and stack.slot and stack.row and stack.row.identity then
							local position = stack.bag .. ":" .. stack.slot
							local variants = slots[position]
							if not variants then variants = {}; slots[position] = variants end
							variants[stack.row.identity] = stack.row
						end
					end
				end
			end
		end
		waitingBagMarks = { list = waiting, actor = actor, slots = slots }
	end
	return waitingBagMarks.slots
end

local function WaitingBagRow(slots, key, identity)
	local variants = slots and slots[key]
	return variants and variants[identity]
end

function Account.GetTransferableCarriedQuantity(snapshot, group)
	local owner, inventory = Selection(), Flux.Inventory
	local bags = inventory.Containers
	if not owner or snapshot.currentOwner ~= owner or not inventory.IsReliable or not inventory.IsReliable()
		or not bags or not bags.IsCarriedBag or not Account.GetItemDetails then return end
	local item = group.item
	if not item.identity then return end
	local current, candidates, seen = CurrentBatch(), {}, {}
	local waiting = WaitingBagSlots(owner)
	local total = 0
	for _, row in ipairs(group.stacks) do
		if row.owner == owner and row.source == "bags" and row.identity == item.identity then
			local bag, slot = tonumber(row.container), tonumber(row.slot)
			if not bag or not slot or not bags.IsCarriedBag(bag) then return end
			local key = bag .. ":" .. slot
			if not seen[key] then
				seen[key] = true
				local mark = bySlot[key] or current and PlannedBagRow(current, key)
				if not (mark and mark.identity == item.identity)
					and not WaitingBagRow(waiting, key, item.identity) then
					local _, _, _, quantity, issue = LiveStack(row, owner)
					if issue == "changed" or issue == "unavailable" then return end
					if quantity then
						candidates[#candidates + 1] = row
						total = total + quantity
					end
				end
			end
		end
	end
	if total == 0 then return 0 end
	local available = Account.GetItemDetails(snapshot, {item = item, stacks = candidates}, nil, false).availableMin
	if issecretvalue and issecretvalue(available) or type(available) ~= "number"
		or available < 0 or available >= math.huge then return end
	local low, high = 0, math.floor(math.min(total, available))
	local protected = NewTransferProtection({})
	-- Exact-quantity previews allow splitting the final stack. The shared
	-- reserve check is a ceiling over quantities of this one verified variant.
	while low < high do
		local quantity = math.floor((low + high + 1) / 2)
		if protected(item.itemID, quantity, item.identity, quantity) then high = quantity - 1
		else low = quantity end
	end
	return low, candidates
end

function Account.IsOutgoingBagSlot(bag, slot)
	local owner = Selection()
	local key = bag .. ":" .. slot
	local row = bySlot[key]
	if not row then
		local current = CurrentBatch()
		if current then row = PlannedBagRow(current, key) end
	end
	local waiting = WaitingBagSlots(owner)
	if not row and not waiting then return false end
	local info = Flux.Container.GetItemInfo(bag, slot)
	local quantity = info and (info.stackCount or info.count)
	if not info or issecretvalue and issecretvalue(quantity) then return false end
	local identity = Flux.AcquisitionCosts.GetIdentity(BagStackLink(info, bag, slot))
	row = row and row.identity == identity and row or WaitingBagRow(waiting, key, identity)
	return row and quantity == row.quantity or false
end

function Account.PromoteOutgoingStack()
	if InCombatLockdown and InCombatLockdown() or not HasSendMailItem then return false end
	local owner = Selection()
	local mail = Flux.Mail
	if not mail or not mail.AttachBagItem then return false end
	local firstFree
	for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
		if not HasSendMailItem(slot) then firstFree = slot; break end
	end
	if not firstFree then return false end
	local protected = NewTransferProtection()
	for _, row in ipairs(selected) do
		local bag, slot = LiveStack(row, owner)
		if bag and not protected(row.itemID, row.quantity, row.identity, row.quantity) then
			-- A consumed cursor can precede the client publishing the attachment slot.
			if mail.AttachBagItem(bag, slot, true) then
				Account.ToggleOutgoingStack(row)
				return true
			end
			return false
		end
	end
	return false
end

function Account.ClearOutgoingStacks()
	selected, bySlot = {}, {}
end

function Account.QueueOverflowBagStack(bag, slot)
	local owner, container = Selection(), Flux.Container
	local bags = Flux.Inventory.Containers
	if not owner then return false, "owner" end
	if not (container and bags and type(bag) == "number" and type(slot) == "number" and bags.IsCarriedBag(bag)) then
		return false, "slot"
	end
	local info = container.GetItemInfo(bag, slot)
	if not info or issecretvalue and (issecretvalue(info.isLocked) or issecretvalue(info.isBound))
		or not info.itemID then return false, "slot" end
	if info.isLocked then return false, "locked" end
	if info.isBound == true then return false, "bound" end
	local link = BagStackLink(info, bag, slot)
	local row = { owner = owner, container = bag, slot = slot, source = "bags", itemID = info.itemID,
		identity = Flux.AcquisitionCosts.GetIdentity(link), link = link, quantity = info.stackCount or info.count,
		texture = info.iconFileID, quality = info.quality }
	if not row.identity or issecretvalue and issecretvalue(row.quantity) or type(row.quantity) ~= "number"
		or row.quantity < 1 then return false, "identity" end
	if Account.IsOutgoingStackSelected(row) then return true end
	return AddOutgoingStack(row, owner, info)
end

function Account.AddMatchingOutgoingStacks(bag, slot)
	if ManagedDraft() then return 0, "managedDraft" end
	local owner = Selection()
	local container, bags = Flux.Container, Flux.Inventory.Containers
	if not owner then return 0, "owner" end
	if not (container and bags and bags.IsCarriedBag(bag)) then return 0, "slot" end
	local item = container.GetItemInfo(bag, slot)
	if not item then return 0, "slot" end
	local identity = Flux.AcquisitionCosts.GetIdentity(BagStackLink(item, bag, slot))
	if not identity then return 0, "identity" end
	local mail, protected = Flux.Mail, NewTransferProtection()
	local candidates, quantity = {}, 0
	for _, row in ipairs(Account.GetMailBagStacks(identity)) do
		local total = quantity + row.quantity
		if not protected(row.itemID, total, row.identity, total) then
			candidates[#candidates + 1] = row
			quantity = total
		end
	end
	local limit = ATTACHMENTS_MAX_SEND or 12
	local nextSlot, added, nativeBlocked = 1, 0, false
	for _, row in ipairs(candidates) do
		local liveBag, liveSlot = LiveStack(row, owner)
		if liveBag then
			while nextSlot <= limit and HasSendMailItem(nextSlot) do nextSlot = nextSlot + 1 end
			local queue = nativeBlocked or nextSlot > limit
			if not queue then
				local attached = mail.AttachBagItem(liveBag, liveSlot, true)
				local occupied = HasSendMailItem(nextSlot)
				if attached or occupied then
					if Account.IsOutgoingStackSelected(row) then Account.ToggleOutgoingStack(row) end
				end
				if attached and occupied then
					added = added + 1
				else
					-- The native slot may still be settling. Queue untouched
					-- stacks without attempting another physical attachment.
					nativeBlocked = true
					queue = not attached and not occupied and LiveStack(row, owner) ~= nil
				end
			end
			if queue and not Account.IsOutgoingStackSelected(row) and StoreOutgoingStack(row) then
				added = added + 1
			end
		end
	end
	if #candidates == 0 then return 0, "matching" end
	return added, nativeBlocked and "attach" or nil
end

local function DirectRecipient(value)
	if issecretvalue and issecretvalue(value) or type(value) ~= "string" then return end
	value = value:match("^%s*(.-)%s*$")
	if value ~= "" and #value <= 77 and not value:find("[%c|]") then return value end
end

local function Route(row, link, override, routeMode)
	local storage = Flux.MailStorage
	if not storage then return end
	local eligible = storage.Recipients({ { link = link } })
	local function Match(target)
		local guid = target.costOwner and target.costOwner:match("(Player%-.+)$")
		for _, recipient in ipairs(eligible) do
			if recipient.eligible and (target.key and recipient.profileKey == target.key or guid and recipient.key == guid) then
				return recipient.address
			end
		end
	end
	if override then
		local destination = Account.ResolveMailRecipient and Account.ResolveMailRecipient(override, true)
		local address = destination and Match(destination)
		if address then
			return {recipient = address, owner = destination.id, costOwner = destination.costOwner,
				reason = "manual", space = Account.GetCharacterSpace(destination.key), override = address, character = destination}
		end
		return
	end
	local destination, reason, space, stockpile = Account.GetStorageDestination(row, Match, routeMode)
	local address = destination and Match(destination)
	if address then
		return { recipient = address, owner = destination.id, costOwner = destination.costOwner,
			reason = reason, space = space, stockpile = stockpile, character = destination }
	end
end

local function RecordExclusion(plan, groups, row, link, reason, quantity)
	row = row or {}
	local identity = row.identity or row.itemID or ""
	local key = identity .. "\n" .. reason
	local entry = groups[key]
	if not entry then
		entry = {itemID = row.itemID, label = link or row.link or row.name, reason = reason, quantity = 0, stacks = 0}
		plan.exclusions = plan.exclusions or {}
		plan.exclusions[#plan.exclusions + 1] = entry
		groups[key] = entry
	end
	entry.stacks = entry.stacks + 1
	if type(quantity) == "number" and quantity > 0 then entry.quantity = entry.quantity + quantity end
end

local function PreviewStorageTransfer(rows, exactQuantity, recipient, liveAllowance, variantLimits, reviewed, mode)
	if type(rows) ~= "table" then return end
	if exactQuantity ~= nil and (type(exactQuantity) ~= "number"
		or exactQuantity < 1 or exactQuantity % 1 ~= 0) then return end
	if rows.itemID then rows = { rows } end
	local limit = math.max(1, math.min(96, tonumber(ATTACHMENTS_MAX_SEND) or 12))
	local current = CurrentOwner()
	if not current then return end
	local address = recipient ~= nil and DirectRecipient(recipient)
	if recipient ~= nil and not address then return end
	local direct
	if address then
		local known = Account.ResolveMailRecipient and Account.ResolveMailRecipient(address, true)
		direct = { recipient = address, direct = true, space = known and Account.GetCharacterSpace(known.key), character = known }
	end
	local excess = mode == "excess" or nil
	local routeMode = not excess and mode or nil
	local plan = { parcels = {}, owner = current, excluded = 0, quantity = 0, copper = 0, covered = 0,
		excess = excess, routeMode = routeMode }
	local room, use
	if excess then
		local policy = Flux.RestockPolicy
		if policy and policy.NewMailRetentionCheck then room, use = policy.NewMailRetentionCheck() end
		if not room then return end
	end
	local byTarget, used, usedVariants, routes, seen, exclusions = {}, {}, {}, {}, {}, {}
	local recordedMail = Account.NewRecordedMailStackCounter and Account.NewRecordedMailStackCounter()
	local protected = NewTransferProtection(liveAllowance)
	for index = 1, #rows do
		if exactQuantity and plan.quantity == exactQuantity then break end
		local row = rows[index]
		local bag, slot, link, stackQuantity, issue = LiveStack(row, current)
		local quantity = stackQuantity
		if quantity and room then quantity = math.min(quantity, room(row.itemID)) end
		local retained = room and quantity and math.max(0, stackQuantity - math.max(0, quantity))
		if quantity and exactQuantity then quantity = math.min(quantity, exactQuantity - plan.quantity) end
		if quantity and variantLimits then
			quantity = math.min(quantity, (variantLimits[row.identity] or 0) - (usedVariants[row.identity] or 0))
		end
		local pinned = reviewed and reviewed[row]
		local override = pinned and pinned.override
		if pinned and pinned.quantity then
			if quantity and pinned.quantity <= quantity and link == pinned.link
				and bag == pinned.bag and slot == pinned.slot and stackQuantity == pinned.stackQuantity then
				quantity = pinned.quantity
			else
				quantity = nil
			end
		end
		local routeKey = bag and (override and row.identity .. "\n" .. override or row.identity)
		if not direct and routeKey and routes[routeKey] == nil then routes[routeKey] = Route(row, link, override, routeMode) or false end
		local route = routeKey and (direct or routes[routeKey])
		if route and pinned and pinned.recipient
			and (route.recipient ~= pinned.recipient or route.owner ~= pinned.owner or route.costOwner ~= pinned.costOwner) then
			route = nil
		end
		local key = bag and (bag .. ":" .. slot)
		local nextQuantity = quantity and (used[row.itemID] or 0) + quantity
		local variantQuantity = quantity and (usedVariants[row.identity] or 0) + quantity
		if not issue then
			if not quantity or quantity <= 0 then
				issue = retained and retained > 0 and "retained" or "changed"
			elseif seen[key] then
				issue = "duplicate"
			elseif protected(row.itemID, nextQuantity, row.identity, variantQuantity) then
				issue = "reserve"
			elseif not route then
				issue = "destination"
			end
		end
		if issue then
			plan.excluded = plan.excluded + 1
			RecordExclusion(plan, exclusions, row, link, issue, stackQuantity or row and row.quantity)
		else
			if retained and retained > 0 then RecordExclusion(plan, exclusions, row, link, "retained", retained) end
			seen[key], used[row.itemID], usedVariants[row.identity] = true, nextQuantity, variantQuantity
			if use then use(row.itemID, quantity) end
			local parcel = byTarget[route.recipient]
			if not parcel or #parcel.stacks >= limit then
				parcel = { recipient = route.recipient, owner = route.owner, costOwner = route.costOwner, reason = route.reason, direct = route.direct,
					space = route.space, recordedMailStacks = recordedMail and recordedMail(route.character),
					stacks = {}, quantity = 0, covered = 0, copper = 0, excess = excess, routeMode = routeMode }
				byTarget[route.recipient] = parcel
				plan.parcels[#plan.parcels + 1] = parcel
			end
			parcel.stacks[#parcel.stacks + 1] = { row = row, bag = bag, slot = slot, link = link,
				quantity = quantity, stackQuantity = stackQuantity, stockpile = route.stockpile, reason = route.reason,
				override = route.override }
			parcel.quantity, plan.quantity = parcel.quantity + quantity, plan.quantity + quantity
		end
	end
	if exactQuantity and plan.quantity ~= exactQuantity or #plan.parcels == 0 then return nil, plan end
	local ledger = Flux.AcquisitionCosts
	local quote = ledger.NewMailCostQuote and ledger.NewMailCostQuote()
	if quote then
		for _, parcel in ipairs(plan.parcels) do
			local items = {}
			for _, stack in ipairs(parcel.stacks) do
				local identity = stack.row.identity
				items[identity] = (items[identity] or 0) + stack.quantity
			end
			parcel.covered, parcel.copper = quote(items)
			plan.covered, plan.copper = plan.covered + parcel.covered, plan.copper + parcel.copper
		end
	end
	return plan
end
Account.PreviewStorageTransfer = PreviewStorageTransfer

function Account.PreviewRoutedStorageTransfer(rows, mode)
	if mode ~= "banker" and mode ~= "stockpile" then return end
	return PreviewStorageTransfer(rows, nil, nil, nil, nil, nil, mode)
end

function Account.PreviewStockpileTransfer(snapshot, item)
	if #Account.GetOutgoingStacks() > 0 then return nil, nil, "busy" end
	local quantity, candidates = Account.GetTransferableCarriedQuantity(snapshot, {item = item, stacks = snapshot.items})
	if quantity == nil or quantity == 0 then return end
	return PreviewStorageTransfer(candidates, quantity, nil, nil, nil, nil, "stockpile")
end

function Account.PreviewExcessStorageTransfer(rows)
	return PreviewStorageTransfer(rows, nil, nil, nil, nil, nil, "excess")
end

function Account.OverrideStorageTransferRecipient(plan, previous, recipient)
	recipient = DirectRecipient(recipient)
	if not recipient then return end
	local current = CurrentBatch()
	if current and current.plan == plan then return end
	local rows, reviewed, changed = {}, {}, false
	for _, parcel in ipairs(plan.parcels) do
		for _, stack in ipairs(parcel.stacks) do
			local pin = TransferFields(stack, stackFields)
			if parcel.recipient == previous then
				pin.override, changed = recipient, true
			else
				pin.recipient, pin.owner, pin.costOwner = parcel.recipient, parcel.owner, parcel.costOwner
			end
			rows[#rows + 1], reviewed[stack.row] = stack.row, pin
		end
	end
	if not changed then return end
	local replacement = PreviewStorageTransfer(rows, plan.quantity, nil, nil, nil, reviewed, plan.routeMode or plan.excess and "excess")
	if not replacement or replacement.excluded > 0 then return end
	replacement.excluded, replacement.exclusions = plan.excluded, plan.exclusions
	return replacement
end

function Account.GetStorageTransferGroups(plan, index)
	local groups, byRecipient = {}, {}
	for parcelIndex = index, #plan.parcels do
		local parcel = plan.parcels[parcelIndex]
		local route = byRecipient[parcel.recipient]
		if not route then
			local group = { recipient = parcel.recipient, owner = parcel.owner, space = parcel.space,
				recordedMailStacks = parcel.recordedMailStacks,
				quantity = 0, stacks = 0, parcels = 0, covered = 0, copper = 0, items = {} }
			route = { group = group, byItem = {} }
			byRecipient[parcel.recipient] = route
			groups[#groups + 1] = group
		end
		local group = route.group
		group.parcels, group.stacks = group.parcels + 1, group.stacks + #parcel.stacks
		group.quantity = group.quantity + parcel.quantity
		group.covered, group.copper = group.covered + (parcel.covered or 0), group.copper + (parcel.copper or 0)
		for _, stack in ipairs(parcel.stacks) do
			local identity = stack.row.identity
			local item = route.byItem[identity]
			if not item then
				item = { link = stack.link, quantity = 0, reason = stack.reason or parcel.reason, direct = parcel.direct }
				route.byItem[identity] = item
				group.items[#group.items + 1] = item
			end
			item.quantity = item.quantity + stack.quantity
		end
	end
	return groups
end

function Account.GetStorageTransferBacklogText(stacks, free, recorded)
    if not recorded or recorded <= 0 then return end
    local text = ("Recorded mail stacks · %d."):format(recorded)
    if free ~= nil then
        local shortfall = stacks + recorded - free
        if shortfall > 0 then
            text = text .. (" Up to %d more slots to collect both before stacking."):format(shortfall)
        end
    end
    return text
end

function Account.GetStorageTransferCapacityText(plan, index)
	local reviewed = plan.parcels[index]
	local stacks = 0
	for _, parcel in ipairs(plan.parcels) do
		if parcel.recipient == reviewed.recipient then stacks = stacks + #parcel.stacks end
	end
	local text
	if reviewed.space == nil then
		text = ("Bag slots to collect this batch · up to %d. Free slots unknown."):format(stacks)
	else
		text = ("Bag slots to collect this batch · up to %d. Last observed free · %d."):format(stacks, reviewed.space)
	end
	local backlog = Account.GetStorageTransferBacklogText(stacks, reviewed.space, reviewed.recordedMailStacks)
	return backlog and text .. "\n" .. backlog or text
end

function Account.StageStorageTransfer(preview, subject, composition)
	local storage = Flux.MailStorage
	if not preview or not storage or not storage.IsOpen() or storage.IsBusy()
		or (InCombatLockdown and InCombatLockdown())
		or not (SendMailFrame and SendMailFrame:IsShown()) then return 0 end
	local mail, transfer = Flux.Mail, storage.Transfer
	local expectedRecipient = preview.direct and preview.recipient or nil
	if not (mail and mail.AttachBagItem and mail.FillDraft and transfer.DraftReady({}, expectedRecipient, composition))
		or mail.HasExternalMailboxOwner and mail.HasExternalMailboxOwner()
		or mail.IsEnabled and not mail.IsEnabled("QuickAttach") then return 0 end
	local rows, reviewed, hasOverride = {}, {}, false
	for index, stack in ipairs(preview.stacks) do
		rows[index], reviewed[stack.row] = stack.row, stack
		hasOverride = hasOverride or stack.override ~= nil
	end
	local fresh = PreviewStorageTransfer(rows, preview.quantity, expectedRecipient, {}, nil,
		(hasOverride or preview.excess) and reviewed, preview.routeMode or preview.excess and "excess")
	local first = fresh and fresh.parcels[1]
	if not first or #fresh.parcels ~= 1 or fresh.excluded ~= 0 or first.owner ~= preview.owner
		or first.recipient ~= preview.recipient or first.costOwner ~= preview.costOwner
		or #first.stacks ~= #preview.stacks then return 0, nil, "selection" end
	for index, stack in ipairs(first.stacks) do
		local reviewed = preview.stacks[index]
		if stack.quantity ~= reviewed.quantity or stack.bag ~= reviewed.bag or stack.slot ~= reviewed.slot
			or stack.link ~= reviewed.link or stack.stackQuantity ~= reviewed.stackQuantity then return 0, nil, "selection" end
	end
	local field = _G.SendMailNameEditBox
	local existingRecipient = expectedRecipient and field and field:GetText() == expectedRecipient
	if not existingRecipient then
		if composition then
			if not (field and field.SetText) then return 0 end
			field:SetText(first.recipient)
		elseif not mail.FillDraft(first.recipient, subject) then
			return 0
		end
	end
	local attached, current, expected, pending = 0, CurrentOwner(), {}, nil
	for _, stack in ipairs(first.stacks) do
		local bag, slot, link, stackQuantity = LiveStack(stack.row, current)
		if bag ~= stack.bag or slot ~= stack.slot or link ~= stack.link or stackQuantity ~= stack.stackQuantity then break end
		if stack.quantity < stackQuantity then
			if not transfer.Identity or not transfer.Attach or GetCursorInfo and GetCursorInfo() then break end
			local identity = transfer.Identity(link)
			if not identity then break end
			local count
			count, pending = transfer.Attach(expected, {identity = identity, count = stack.quantity},
				{{bag = bag, slot = slot, count = stackQuantity}}, {})
			if count ~= stack.quantity then break end
		else
			if not mail.AttachBagItem(bag, slot, true) then break end
			expected[attached + 1] = {count = stackQuantity}
		end
		attached = attached + 1
	end
	-- A partial draft stays visible for the player to review.
	if attached == 0 and not pending and not existingRecipient then
		if field and field:GetText() == first.recipient then field:SetText("") end
		local subjectBox = _G.SendMailSubjectEditBox
		if not composition and subject and subjectBox and subjectBox:GetText() == subject then subjectBox:SetText("") end
	end
	return attached, pending
end

local function CanReviewUnconfirmed(current)
	local saved = current.saved
	return current ~= mailboxPlan and saved.staged and not saved.awaitingFirst
		and (saved.unresolved or current.reopenedWhileSending and saved.submitted)
end

function Account.GetStorageTransferPlan()
	local current = CurrentBatch()
	if current then
		local saved = current.saved
		local reviewable = CanReviewUnconfirmed(current)
		return current.plan, saved.index, current.sending or saved.unresolved, saved.unresolved,
			saved.delivery, saved.storageReference or saved.reference, reviewable, saved.deliveryObservedAt
	end
end

function Account.GetStorageSentHistory()
	local store = BatchStore()
	return store and store.sent or {}
end

function Account.GetStorageTransferHistory()
	local store = BatchStore()
	if not store then return {} end
	local sent, received, unverified = store.sent or {}, store.received or {}, store.unverified or {}
	local entries, outgoing, incoming, skipped = {}, 1, 1, 1
	while sent[outgoing] or received[incoming] or unverified[skipped] do
		local left, right, unknown = sent[outgoing], received[incoming], unverified[skipped]
		if unknown and (not left or (unknown.reviewedAt or 0) >= (left.sentAt or 0))
			and (not right or (unknown.reviewedAt or 0) >= (right.receivedAt or 0)) then
			entries[#entries + 1], skipped = unknown, skipped + 1
		elseif right and (not left or (right.receivedAt or 0) >= (left.sentAt or 0)) then
			entries[#entries + 1], incoming = right, incoming + 1
		else
			entries[#entries + 1], outgoing = left, outgoing + 1
		end
	end
	return entries
end

local function RememberHistory(store, field, entry)
	local list = store[field] or {}
	store[field] = list
	table.insert(list, 1, entry)
	if #list > 100 then list[101] = nil end
end

local function GetStorageBatchCost(reference)
	local storage = Flux.MailStorage
	if storage and storage.GetOutgoingBatchCost then return storage.GetOutgoingBatchCost(reference) end
end

function Account.RecordStorageBatchCost(reference, known, copper)
	local store = BatchStore()
	if not store then return end
	for _, field in ipairs({"sent", "unverified"}) do
		for _, record in ipairs(store[field] or {}) do
			if record.delivery == "storage" and record.reference == reference then
				record.costKnown, record.costCopper = known, copper
				Notify()
				return
			end
		end
	end
end

function Account.RecordObservedStorageBatch(reference, number, sender, recipient, expected, observedAt, batch)
	if type(reference) ~= "string" or reference == "" then return false end
	local store = BatchStore(true)
	if not store then return false end
	for _, field in ipairs({"sent", "unverified"}) do
		for _, record in ipairs(store[field] or {}) do
			if record.delivery == "storage" and record.reference == reference then
				if not record.deliveryObservedAt then
					record.deliveryObservedAt = observedAt
					Notify()
				end
				return true
			end
		end
	end
	local known, copper = GetStorageBatchCost(reference)
	for _, saved in pairs(store.active) do
		if type(saved) == "table" and saved.delivery == "storage" and saved.storageReference == reference
			and saved.id == batch and saved.index == number and (saved.submitted or saved.unresolved) then
			if not saved.deliveryObservedAt then
				saved.deliveryObservedAt = observedAt
				saved.costKnown, saved.costCopper = known, copper
				Notify()
			end
			return true
		end
	end
	RememberHistory(store, "unverified", {
		unverified = true, sender = sender, recipient = recipient, delivery = "storage",
		reference = reference, batch = batch, parcel = number, items = expected.items, quantity = expected.quantity,
		stackCount = expected.stackCount,
		deliveryObservedAt = observedAt, reviewedAt = observedAt, costKnown = known, costCopper = copper,
	})
	Notify()
	return true
end

local function ParcelItems(parcel)
	local items = {}
	for _, stack in ipairs(parcel.stacks) do
		local identity = stack.row.identity
		items[identity] = (items[identity] or 0) + stack.quantity
	end
	return items
end

local logisticsHistoryFields = { "world", "reference", "phase", "delivery", "sender", "recipient",
	"orderID", "createdAt", "identity", "quantity", "at", "costKnown", "costCopper" }

function Account.RecordConfirmedLogisticsMail(payload)
	if type(payload) ~= "table" or payload.confirmed ~= true then return false end
	local data = TransferFields(payload, logisticsHistoryFields)
	local function PositiveInteger(value)
		return type(value) == "number" and value >= 1 and value % 1 == 0
	end
	local sent = data.phase == "sent"
	if not sent and data.phase ~= "received" and data.phase ~= "returned" then return false end
	if type(data.world) ~= "string" or data.world == "" or type(data.reference) ~= "string"
		or not data.reference:match("^FL%-NET%-%d+%-%d+$") or type(data.sender) ~= "string" or data.sender == ""
		or type(data.recipient) ~= "string" or data.recipient == ""
		or not PositiveInteger(data.orderID) or not PositiveInteger(data.createdAt)
		or not PositiveInteger(data.quantity) or not PositiveInteger(data.at) then return false end
	local identity = Flux.AcquisitionCosts.GetIdentity(data.identity)
	if not identity then return false end
	local store = BatchStore(true)
	if not store then return false end
	local field = sent and "sent" or "received"
	local delivery = data.delivery == "storage" and "storage" or "logistics"
	local record
	for _, entry in ipairs(store[field] or {}) do
		if entry.reference == data.reference and entry.orderWorld == data.world
			and entry.direction == (not sent and data.phase or nil) then
			if entry.sender ~= data.sender or entry.recipient ~= data.recipient or entry.delivery ~= delivery
				or type(entry.orders) ~= "table" or type(entry.items) ~= "table" or entry.orders[data.orderID] then return false end
			record = entry
			break
		end
	end
	if not record then
		record = {sender = data.sender, recipient = data.recipient, direction = not sent and data.phase or nil,
			delivery = delivery, reference = data.reference, orderWorld = data.world, orders = {}, items = {}, quantity = 0}
		if sent then record.sentAt = data.at else record.receivedAt = data.at end
		RememberHistory(store, field, record)
	end
	record.orders[data.orderID] = data.createdAt
	record.items[identity] = (record.items[identity] or 0) + data.quantity
	record.quantity = record.quantity + data.quantity
	if PositiveInteger(data.costKnown) and data.costKnown <= data.quantity
		and type(data.costCopper) == "number" and data.costCopper >= 0 and data.costCopper % 1 == 0 then
		record.costKnown = (record.costKnown or 0) + data.costKnown
		record.costCopper = (record.costCopper or 0) + data.costCopper
	end
	Notify()
	return true
end

function Account.RecordStorageTransferReceipt(attempt, known, copper)
	local store = BatchStore(true)
	if not store then return end
	local shipment = attempt.shipment
	local direction = attempt.returned and "returned" or "received"
	local quantity, stockpile = 0, nil
	for identity, count in pairs(attempt.bags) do
		quantity = quantity + count
		local item = shipment.items and shipment.items[identity]
		if item and item.stockpile == true then
			stockpile = stockpile or {}
			stockpile[identity] = true
		end
	end
	RememberHistory(store, "received", {
		sender = attempt.returned and shipment.recipientAddress or shipment.senderAddress,
		recipient = attempt.returned and shipment.senderAddress or shipment.recipientAddress,
		senderCostOwner = attempt.returned and shipment.recipient or shipment.sender,
		recipientCostOwner = attempt.returned and shipment.sender or shipment.recipient,
		delivery = attempt.delivery or "transfer", direction = direction, reference = attempt.reference,
		batch = direction .. ":" .. attempt.reference, items = attempt.bags, quantity = quantity, stockpile = stockpile,
		costKnown = known, costCopper = copper, receivedAt = GetServerTime and GetServerTime(),
	})
	Notify()
end

function Account.HasStorageTransferDependency(id)
	local store = BatchStore()
	if not store then return false end
	if store.active[id] then return true end
	local function ContainsRecipient(batch)
		local plan = type(batch) == "table" and batch.plan
		if type(plan) == "table" and type(plan.parcels) == "table" and type(batch.index) == "number" then
			for index = batch.index, #plan.parcels do
				local parcel = plan.parcels[index]
				if type(parcel) == "table" and parcel.owner == id then return true end
			end
		end
	end
	for _, batch in pairs(store.active) do
		if ContainsRecipient(batch) then return true end
	end
	if type(store.waiting) == "table" then
		for owner, waiting in pairs(store.waiting) do
			if type(waiting) == "table" and #waiting > 0 then
				if owner == id then return true end
				for _, batch in ipairs(waiting) do
					if ContainsRecipient(batch) then return true end
				end
			end
		end
	end
	return false
end

local function ValidateQueuedPlan(plan, current)
	local owner = plan.owner
	local waiting = WaitingBagSlots(owner)
	for _, parcel in ipairs(plan.parcels) do
		for _, stack in ipairs(parcel.stacks) do
			local key = stack.bag .. ":" .. stack.slot
			local mark = current and PlannedBagRow(current, key)
			if mark and mark.identity == stack.row.identity or WaitingBagRow(waiting, key, stack.row.identity) then
				return false, "reserved"
			end
			local bag, slot, link, quantity = LiveStack(stack.row, owner)
			if bag ~= stack.bag or slot ~= stack.slot or link ~= stack.link or quantity ~= stack.stackQuantity then
				return false, "selection"
			end
		end
	end
	return true
end

function Account.BeginStorageTransfer(plan, delivery, fromMailboxQueue)
	local store = BatchStore(true)
	if not store or type(plan) ~= "table" or type(plan.parcels) ~= "table"
		or not plan.parcels[1] or not plan.owner or plan.owner ~= CurrentOwner() then return false end
	local current = CurrentBatch()
	if fromMailboxQueue and (current or mailboxPlan) or store.active[plan.owner] and not current then return false, "busy" end
	local waiting
	if current and not fromMailboxQueue then
		local ready, issue = ValidateQueuedPlan(plan, current)
		if not ready then return false, issue end
		waiting = WaitingList(store, plan.owner, true)
		if not waiting then return false, "busy" end
	end
	local persisted = SavedPlan(plan)
	store.serial = (tonumber(store.serial) or 0) + 1
	local saved = { id = store.serial, plan = persisted, index = 1, confirmed = {},
		approved = not fromMailboxQueue or nil,
		delivery = delivery, senderAddress = Flux.Inventory.Store.GetCurrentCharacterName(),
		costOwner = Flux.AcquisitionCosts.GetCurrentOwner(), createdAt = GetServerTime and GetServerTime() }
	if fromMailboxQueue then
		mailboxPlan = { plan = plan, saved = saved }
	elseif waiting then
		waiting[#waiting + 1] = saved
		waitingBagMarks = nil
	else
		store.active[plan.owner] = saved
		activePlan = { plan = plan, saved = saved }
	end
	Notify()
	return true, waiting and "queued" or nil
end

local function CurrentWaitingList()
	-- A completed or discarded head makes the first eligible plan current.
	-- Listing never attaches items or schedules a send.
	CurrentBatch()
	local owner = CurrentOwner()
	return WaitingList(BatchStore(), owner), owner
end

local function FindQueuedTransfer(id)
	if type(id) ~= "number" then return end
	local waiting, owner = CurrentWaitingList()
	for index, saved in ipairs(waiting or {}) do
		if QualifiedSavedBatch(saved, owner) and saved.id == id then return saved, index, waiting, owner end
	end
end

function Account.GetQueuedStorageTransfer(id)
	local saved = FindQueuedTransfer(id)
	if saved then return SavedPlan(saved.plan), saved.delivery, saved.createdAt end
end

function Account.GetQueuedStorageTransferCount()
	local waiting, owner = CurrentWaitingList()
	local count = 0
	for _, saved in ipairs(waiting or {}) do
		if QualifiedSavedBatch(saved, owner) then count = count + 1 end
	end
	return count
end

function Account.ListQueuedStorageTransfers()
	local waiting, owner = CurrentWaitingList()
	local result = {}
	for _, saved in ipairs(waiting or {}) do
		if QualifiedSavedBatch(saved, owner) then
			local plan = saved.plan
			local recipients, count = {}, 0
			for _, parcel in ipairs(plan.parcels) do
				if not recipients[parcel.recipient] then
					recipients[parcel.recipient], count = true, count + 1
				end
			end
			result[#result + 1] = { id = saved.id, recipient = plan.parcels[1].recipient,
				recipientCount = count, parcelCount = #plan.parcels, quantity = plan.quantity,
				delivery = saved.delivery, createdAt = saved.createdAt }
		end
	end
	return result
end

function Account.CancelQueuedStorageTransfer(id)
	local saved, index, waiting, owner = FindQueuedTransfer(id)
	if not saved then return false end
	table.remove(waiting, index)
	waitingBagMarks = nil
	if #waiting == 0 then BatchStore().waiting[owner] = nil end
	Notify()
	return true
end

local function RemoveBatch(current, store)
	if current == mailboxPlan then
		mailboxPlan = nil
	else
		store.active[current.saved.plan.owner] = nil
		activePlan = nil
	end
end

local function StagedReleaseIssue()
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	if C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending()
		or SendMailFrameLockSendMail and SendMailFrameLockSendMail:IsShown()
		or storage and storage.IsBusy and storage.IsBusy() then return "busy" end
	-- Recipient and subject text can remain after the player returns the
	-- parcel's attachments to the bags. Leave that draft alone.
	if GetCursorInfo and GetCursorInfo() or not (transfer and transfer.Draft)
		or next(transfer.Draft()) then return "draft" end
end

function Account.CancelStorageTransfer()
	local current, store = CurrentBatch()
	if not current or current.sending or current.saved.submitted or current.saved.unresolved then return false end
	local issue = current.saved.staged and StagedReleaseIssue()
	if issue then return false, issue end
	RemoveBatch(current, store)
	Notify()
	return true
end

function Account.ReviewRemainingStorageTransfer(plan, index)
	local current = CurrentBatch()
	if not current or current.plan ~= plan or current.sending then return end
	local saved = current.saved
	if saved.index ~= index or saved.submitted or saved.unresolved or saved.awaitingFirst
		or not saved.reviewIssue then return end
	local issue = StagedReleaseIssue()
	if issue then return nil, issue end

	local parcels = saved.plan.parcels
	local first = parcels[index]
	local recipient = first.direct and first.recipient or nil
	local wanted, examples, overrides, total = {}, {}, {}, 0
	for parcelIndex = index, #parcels do
		local parcel = parcels[parcelIndex]
		if (parcel.direct and parcel.recipient or nil) ~= recipient then return end
		for _, stack in ipairs(parcel.stacks) do
			local identity = stack.row.identity
			local override = stack.override or false
			if overrides[identity] ~= nil and overrides[identity] ~= override then return end
			overrides[identity] = override
			wanted[identity] = (wanted[identity] or 0) + stack.quantity
			examples[identity] = stack.row
			total = total + stack.quantity
		end
	end
	local rows, reviewed = {}, {}
	local waiting = WaitingBagSlots(CurrentOwner())
	for _, stack in ipairs(Account.GetMailBagStacks()) do
		local example = examples[stack.identity]
		if example and not WaitingBagRow(waiting, stack.container .. ":" .. stack.slot, stack.identity) then
			-- Returned splits can merge or move. Keep classification evidence
			-- from the reviewed identity and use the new physical coordinates.
			local row = TransferFields(example, rowFields)
			row.container, row.slot, row.quantity = stack.container, stack.slot, stack.quantity
			rows[#rows + 1] = row
			if overrides[stack.identity] then reviewed[row] = {override = overrides[stack.identity]} end
		end
	end
	local replacement = PreviewStorageTransfer(rows, total, recipient, {}, wanted, reviewed, plan.routeMode or plan.excess and "excess")
	if not replacement then return end

	local combined = {}
	for prefix = 1, index - 1 do
		local parcel = parcels[prefix]
		combined[prefix] = parcel
		replacement.quantity = replacement.quantity + parcel.quantity
		replacement.copper = replacement.copper + (parcel.copper or 0)
		replacement.covered = replacement.covered + (parcel.covered or 0)
	end
	for _, parcel in ipairs(replacement.parcels) do combined[#combined + 1] = parcel end
	replacement.parcels, replacement.excluded, replacement.exclusions = combined, plan.excluded, plan.exclusions
	saved.plan, current.plan = SavedPlan(replacement), replacement
	saved.staged, saved.reference, saved.automatic = nil, nil, nil
	saved.stagedReserves, saved.reviewIssue, current.continuation = nil, nil, nil
	Notify()
	return replacement
end

function Account.SkipUnverifiedStorageParcel(plan, index)
	local current, store = CurrentBatch()
	if not current or current.plan ~= plan or current.saved.index ~= index or not CanReviewUnconfirmed(current) then
		return false
	end
	local saved = current.saved
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	if storage and storage.IsBusy() or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending()
		or SendMailFrameLockSendMail and SendMailFrameLockSendMail:IsShown()
		or SendMailFrame and SendMailFrame:IsShown()
		and not (transfer and transfer.DraftReady({})) then return false end
	local parcel = saved.plan.parcels[index]
	RememberHistory(store, "unverified", {
		unverified = true, sender = Flux.Inventory.Store.GetCurrentCharacterName(), recipient = parcel.recipient,
		delivery = saved.delivery == "storage" and "storage" or saved.reference and "transfer" or "ordinary",
		reference = saved.delivery ~= "storage" and saved.reference or saved.storageReference,
		batch = saved.id, parcel = index + (saved.firstConfirmed and 1 or 0),
		items = ParcelItems(parcel), quantity = parcel.quantity, stackCount = #parcel.stacks,
		recipientCostOwner = parcel.costOwner, deliveryObservedAt = saved.deliveryObservedAt,
		senderCostOwner = saved.costOwner, costProof = saved.costProof, stockpile = saved.costStockpile,
		costKnown = saved.costKnown, costCopper = saved.costCopper,
		reviewedAt = GetServerTime and GetServerTime(),
	})
	current.sending, current.sentParcel, current.tracked = nil, nil, nil
	current.closedWhileSending, current.reopenedWhileSending, saved.submitted = nil, nil, nil
	saved.unresolved, saved.reference, saved.staged, saved.automatic = nil, nil, nil, nil
	saved.stagedReserves, saved.reviewIssue = nil, nil
	saved.storageReference, saved.deliveryObservedAt = nil, nil
	saved.costProof, saved.costStockpile, saved.costKnown, saved.costCopper = nil, nil, nil, nil
	current.continuation = nil
	saved.index = index + 1
	if not saved.plan.parcels[saved.index] then RemoveBatch(current, store) end
	Notify()
	return true
end

local function ParcelReserves(parcel)
	local policy = Flux.RestockPolicy
	local read = policy and policy.GetStockpileRestockProtection
	local reserves = {}
	if read then
		for _, stack in ipairs(parcel.stacks) do
			local id = stack.row.itemID
			if reserves[id] == nil then
				local _, reserve = read(id)
				reserves[id] = (not issecretvalue or not issecretvalue(reserve)) and type(reserve) == "number"
					and reserve > 0 and reserve < math.huge and reserve or 0
			end
		end
	end
	return reserves
end

function Account.StageNextStorageParcel(plan, index)
	local current = CurrentBatch()
	if not current or current.plan ~= plan or current.saved.index ~= index or current.sending or current.saved.unresolved then return 0 end
	local saved, costs = current.saved, Flux.AcquisitionCosts
	local parcel = saved.plan.parcels[index]
	if not saved.reference and parcel.costOwner and costs.NewTransactionID then
		local id = costs.NewTransactionID()
		local serial = id and id:match(":(%d+)$")
		local stamp = GetServerTime and GetServerTime()
		if serial and stamp then saved.reference = "Flux Transfer " .. stamp .. "-" .. serial end
	end
	local reserves = ParcelReserves(parcel)
	local attached, pending, issue = Account.StageStorageTransfer(parcel, saved.reference or saved.messageSubject,
		saved.firstComposition)
	if attached > 0 or pending then
		saved.staged, saved.stagedReserves, saved.reviewIssue = true, reserves, nil
	elseif issue then
		saved.reviewIssue, current.continuation, saved.automatic = issue, nil, nil
		Notify()
	end
	return attached, pending
end

local function SameDraft(parcel, transfer, composition)
	if not transfer or not transfer.Draft then return false end
	if composition then
		local money, cod = transfer.ReadDraftMoney()
		if money ~= composition.money or cod ~= 0 then return false end
	elseif transfer.HasMoney() then
		return false
	end
	local expected = {}
	for _, stack in ipairs(parcel.stacks) do
		local identity = transfer.Identity(stack.link)
		if not identity then return false end
		local key = identity .. "/" .. stack.quantity
		expected[key] = (expected[key] or 0) + 1
	end
	for _, attachment in pairs(transfer.Draft()) do
		if not attachment.identity or issecretvalue and issecretvalue(attachment.count)
			or type(attachment.count) ~= "number" then return false end
		local key = attachment.identity .. "/" .. attachment.count
		if not expected[key] then return false end
		expected[key] = expected[key] > 1 and expected[key] - 1 or nil
	end
	return next(expected) == nil
end

function Account.IsStorageParcelInDraft(plan, index)
	local current = CurrentBatch()
	local storage = Flux.MailStorage
	return current and current.plan == plan and current.saved.index == index and current.saved.staged
		and SameDraft(plan.parcels[index], storage and storage.Transfer, current.saved.firstComposition) or false
end

local function ReviewedSend(current, recipient)
	local saved = current.saved
	if not saved.staged or issecretvalue and issecretvalue(recipient) or type(recipient) ~= "string" then return end
	local parcel = saved.plan.parcels[saved.index]
	if recipient ~= parcel.recipient then
		local resolve = Flux.Inventory.Store.ResolveAccountRecipient
		local actual = resolve and resolve(recipient)
		if not actual or actual ~= resolve(parcel.recipient) then return end
	end
	local storage = Flux.MailStorage
	return SameDraft(parcel, storage and storage.Transfer, saved.firstComposition)
end

local function MeetsMailRetention(parcel)
	local policy = Flux.RestockPolicy
	if not (policy and policy.NewMailRetentionCheck) then return false end
	local staged, items = {}, {}
	for _, stack in ipairs(parcel.stacks) do
		local itemID = stack.row.itemID
		items[itemID] = true
		-- Some clients still report the original carried slot while mail locks it.
		local info = Flux.Container.GetItemInfo(stack.bag, stack.slot)
		if info and not (issecretvalue and issecretvalue(info.isLocked)) and info.isLocked then
			local count = info.stackCount or info.count
			if not (issecretvalue and issecretvalue(count)) and count == stack.stackQuantity
				and BagStackLink(info, stack.bag, stack.slot) == stack.link then
				staged[itemID] = (staged[itemID] or 0) + stack.quantity
			end
		end
	end
	local room = policy.NewMailRetentionCheck(staged)
	if not room then return false end
	for itemID in pairs(items) do if room(itemID) < 0 then return false end end
	return true
end

local function DispatchIssue(current, recipient)
	if not ReviewedSend(current, recipient) then return "draft" end
	local parcel = current.saved.plan.parcels[current.saved.index]
	if parcel.excess and not MeetsMailRetention(parcel) then return "retention" end
	-- Older staged parcels lack a reserve snapshot. A positive reserve needs a fresh review.
	local stagedReserves = type(current.saved.stagedReserves) == "table" and current.saved.stagedReserves
	for id, reserve in pairs(ParcelReserves(parcel)) do
		if reserve > (stagedReserves and stagedReserves[id] or 0) then return "reserve" end
	end
	if parcel.direct then return end
	local checked = {}
	for _, stack in ipairs(parcel.stacks) do
		local identity = stack.row.identity
		local key = stack.override and identity .. "\n" .. stack.override or identity
		if not checked[key] then
			local route = Route(stack.row, stack.link, stack.override, parcel.routeMode)
			if not route or route.recipient ~= parcel.recipient or route.owner ~= parcel.owner
				or route.costOwner ~= parcel.costOwner then return "destination" end
			checked[key] = true
		end
	end
end

local function ReviewedDispatch(current, recipient)
	local issue = DispatchIssue(current, recipient)
	if current.saved.reviewIssue ~= issue then
		current.saved.reviewIssue = issue
		Notify()
	end
	return issue == nil
end

function Account.GetStorageTransferIssue(plan, index)
	local current = CurrentBatch()
	if current and current.plan == plan and current.saved.index == index then
		return current.saved.reviewIssue
	end
end

function Account.GetStorageSendGuard()
	local current = CurrentBatch()
	if not current or not current.saved.staged then return end
	local index = current.saved.index
	return function(recipient)
		return CurrentBatch() == current and current.saved.index == index
			and not current.sending and not current.saved.unresolved and ReviewedDispatch(current, recipient)
	end
end

local function ObservedCopper(value)
	if not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value >= 0 and value % 1 == 0 then return value end
end

local function CanFundPostage(draftCount, queuedCount, attachedMoney)
	local postage = Account.EstimateQueuedPostage(draftCount, queuedCount)
	local wallet = ObservedCopper(GetMoney and GetMoney())
	if postage and wallet and attachedMoney and wallet < postage + attachedMoney then
		local locale = ns.MailStorageContext and ns.MailStorageContext.L
		return false, locale and locale.mailStorageBatchFunds
	end
	return true
end

function Account.CanFundQueuedDraft(draftCount)
	local queued = #Account.GetOutgoingStacks()
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	if queued == 0 or not (transfer and transfer.ReadDraftMoney) then return true end
	if not draftCount then
		if not transfer.Draft then return true end
		draftCount = 0
		for _ in pairs(transfer.Draft()) do draftCount = draftCount + 1 end
	end
	return CanFundPostage(draftCount, queued, ObservedCopper(transfer.ReadDraftMoney()))
end

function Account.GetStorageTransferPostage(plan, index)
	local parcels = plan and plan.parcels
	if not (parcels and parcels[index] and SendMailFrame and SendMailFrame:IsShown() and GetSendMailPrice) then return end
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	if not (transfer and transfer.Draft) then return end
	local price = ObservedCopper(GetSendMailPrice())
	if not price then return end
	local staged = Account.IsStorageParcelInDraft(plan, index)
	local attached = 0
	for _ in pairs(transfer.Draft()) do attached = attached + 1 end
	if not staged and attached > 0 then return end
	if price ~= 30 * math.max(1, attached) then
		if staged then return price, index == #parcels and price or nil, true end
		return
	end
	local remaining = 0
	for parcelIndex = index, #parcels do
		remaining = remaining + #parcels[parcelIndex].stacks * 30
	end
	return staged and price or #parcels[index].stacks * 30, remaining, staged
end

local function CaptureDraftFacts(first)
	local storage = Flux.MailStorage
	local transfer = storage and storage.Transfer
	local money, cod
	if transfer and transfer.ReadDraftMoney then money, cod = transfer.ReadDraftMoney() end
	local captured = {
		postage = ObservedCopper(GetSendMailPrice and GetSendMailPrice()),
		money = ObservedCopper(money),
		cod = ObservedCopper(cod),
	}
	if not (transfer and transfer.Draft) then return captured end
	local items, quantity, stackCount = {}, 0, 0
	for _, attachment in pairs(transfer.Draft()) do
		local count, identity = attachment.count, attachment.identity
		if issecretvalue and (issecretvalue(count) or issecretvalue(identity)) or type(count) ~= "number"
			or count < 1 or count % 1 ~= 0 or type(identity) ~= "string" then return captured end
		items[identity] = (items[identity] or 0) + count
		quantity = quantity + count
		stackCount = stackCount + 1
	end
	if not first or next(items) then
		captured.items, captured.quantity, captured.stackCount = items, quantity, stackCount
	end
	return captured
end

local function CaptureSentParcel(current, recipient, first, facts)
	local saved = current.saved
	local captured = facts or CaptureDraftFacts(first)
	captured.sender, captured.recipient = Flux.Inventory.Store.GetCurrentCharacterName(), recipient
	captured.senderCostOwner = saved.costOwner
	local parcel = saved.plan.parcels[saved.index]
	if parcel.recipient == recipient then captured.recipientCostOwner = parcel.costOwner end
	captured.delivery = saved.delivery or (current.tracked and "transfer" or "ordinary")
	captured.batch, captured.parcel = saved.id, first and 1 or saved.index + (saved.firstConfirmed and 1 or 0)
	local items = captured.items
	if not first and items then
		for _, stack in ipairs(parcel.stacks) do
			local identity = stack.row.identity
			if stack.stockpile == true and items[identity] then
				captured.stockpile = captured.stockpile or {}
				captured.stockpile[identity] = true
			end
		end
	end
	return captured
end

local function SendClock()
	return GetTime and GetTime() or GetServerTime and GetServerTime() or 0
end

local function NativeFirstParcel(current, recipient, mail)
	if not (mail and mail.IsExpandedSendActive and mail.IsExpandedSendActive()) then return false end
	if not current then return #Account.GetOutgoingStacks() > 0 end
	if current ~= mailboxPlan then return false end
	local saved = current.saved
	local parcel = current.plan.parcels[saved.index]
	return saved.index == 1 and not saved.firstConfirmed and not saved.staged
		and parcel.direct and DirectRecipient(recipient) == parcel.recipient
end

function Account.PrepareNativeStorageTransferSend(recipient, subject)
	preparedSend = nil
	if issecretvalue and issecretvalue(subject) or type(subject) ~= "string" then return end
	local current = CurrentBatch()
	local first = NativeFirstParcel(current, recipient, Flux.Mail)
	if current and (current.sending or current.saved.unresolved or current.saved.delivery == "storage") then return end
	if not first and (not current or DispatchIssue(current, recipient)) then return end
	local address = DirectRecipient(recipient)
	if not address then return end
	local facts = CaptureDraftFacts(first)
	if not facts.items or not first and facts.stackCount ~= #current.plan.parcels[current.saved.index].stacks then return end
	preparedSend = {current = current, index = current and current.saved.index, recipient = address,
		subject = subject, at = SendClock(), first = first, facts = facts}
end

local function FactsFromClearedDraft(prepared, current, recipient, subject, first, storage)
	if not prepared or prepared.current ~= current or prepared.index ~= (current and current.saved.index)
		or prepared.first ~= first or issecretvalue and issecretvalue(subject) or prepared.subject ~= subject
		or SendClock() - prepared.at > 5 or prepared.recipient ~= DirectRecipient(recipient) then return end
	local draft = storage and storage.Transfer and storage.Transfer.Draft
	if draft and not next(draft()) then return prepared.facts end
end

local function RememberSentParcel(store, captured)
	if not captured then return end
	if captured.delivery == "storage" and captured.reference then
		captured.costKnown, captured.costCopper = GetStorageBatchCost(captured.reference)
		for index, record in ipairs(store.unverified or {}) do
			if record.delivery == "storage" and record.reference == captured.reference then
				captured.deliveryObservedAt = record.deliveryObservedAt
				table.remove(store.unverified, index)
				break
			end
		end
	end
	captured.sentAt = GetServerTime and GetServerTime()
	RememberHistory(store, "sent", captured)
end

local function LinkStorageParcel(captured, subject, saved)
	local storage = Flux.MailStorage
	if captured.delivery == "storage" and storage and storage.LinkOutgoingBatch
		and not (issecretvalue and issecretvalue(subject)) then
		local reference, relayPostageID = storage.LinkOutgoingBatch(subject, captured.batch, captured.parcel, captured)
		captured.reference, saved.storageReference = reference, reference
		if relayPostageID then saved.relayPostageID = relayPostageID end
	end
end

local function ExpectFirstSend(current, recipient, subject, facts)
	local saved = current.saved
	saved.awaitingFirst, saved.submitted, saved.automatic = true, true, true
	saved.delivery = deliveryIntent and deliveryIntent.mode
	saved.relay = deliveryIntent and deliveryIntent.relay or nil
	if not saved.delivery and type(subject) == "string" and not (issecretvalue and issecretvalue(subject)) then
		saved.messageSubject = subject
	end
	current.sending = true
	current.sentParcel = CaptureSentParcel(current, recipient, true, facts)
	LinkStorageParcel(current.sentParcel, subject, saved)
	Notify()
end

function Account.ObserveStorageTransferSend(recipient, subject)
	local prepared = preparedSend
	preparedSend = nil
	local storage = Flux.MailStorage
	if storage and storage.IsRelayPostageSubject and storage.IsRelayPostageSubject(subject) then return end
	closedParcel = nil
	local current = CurrentBatch()
	local mail = Flux.Mail
	if not current and NativeFirstParcel(nil, recipient, mail) then
		local address = deliveryIntent and deliveryIntent.recipient or recipient
		local plan = Account.PreviewStorageTransfer(Account.GetOutgoingStacks(), nil, address)
		if plan and plan.excluded == 0 and Account.BeginStorageTransfer(plan, nil, true) then
			local facts = FactsFromClearedDraft(prepared, nil, address, subject, true, storage)
			current = CurrentBatch()
			Account.ClearOutgoingStacks()
			ExpectFirstSend(current, current.plan.parcels[1].recipient, subject, facts)
			return
		end
	end
	if not current or current.saved.unresolved then return end
	local saved = current.saved
	-- A second send call can invalidate an unqualified acknowledgement.
	if current.sending then
		current.sending, current.tracked, current.sentParcel = nil, nil, nil
		saved.submitted, saved.unresolved = nil, true
		Notify()
		return
	end
	local address = deliveryIntent and deliveryIntent.recipient or recipient
	local parcel = current.plan.parcels[saved.index]
	if NativeFirstParcel(current, address, mail) then
		local facts = FactsFromClearedDraft(prepared, current, address, subject, true, storage)
		ExpectFirstSend(current, parcel.recipient, subject, facts)
		return
	end
	local facts
	if not ReviewedSend(current, address) then
		facts = FactsFromClearedDraft(prepared, current, address, subject, false, storage)
		if not facts then return end
	end
	if saved.delivery == "storage" and (not deliveryIntent or deliveryIntent.mode ~= "storage") then
		-- An ordinary native send cannot settle a storage parcel.
		saved.automatic, saved.unresolved = nil, true
		Notify()
		return
	end
	if parcel.direct and mail and mail.IsExpandedSendActive and mail.IsExpandedSendActive() then
		saved.automatic = true
	end
	current.tracked = saved.reference and not (issecretvalue and issecretvalue(subject)) and subject == saved.reference
	current.sending, saved.submitted = true, true
	current.sentParcel = CaptureSentParcel(current, parcel.recipient, false, facts)
	local costs = Flux.AcquisitionCosts
	if current.tracked and saved.delivery ~= "storage" and costs.GetMailCostProof then
		saved.costProof = costs.GetMailCostProof(saved.reference, ParcelItems(parcel))
		saved.costStockpile = current.sentParcel.stockpile
	end
	LinkStorageParcel(current.sentParcel, subject, saved)
	Notify()
end

local function SendWithIntent(recipient, ordinary, action, relay)
	deliveryIntent = { recipient = recipient, mode = not ordinary and "storage" or nil, relay = relay or nil }
	local ok, reason = action(recipient)
	deliveryIntent = nil
	return ok, reason
end

function Account.SendQueuedToAlt(recipient, ordinary, action, relay)
	local mail = Flux.Mail
	if mail and mail.HasExternalMailboxOwner and mail.HasExternalMailboxOwner() then return false end
	local current = CurrentBatch()
	if not current and not relay then
		local affordable, reason = Account.CanFundQueuedDraft()
		if not affordable then return false, reason end
	end
	if current and (current.saved.delivery == "storage" or current.saved.delivery == "ordinary") then
		local saved = current.saved
		if (saved.relay == true) ~= (relay == true) then return false end
		if saved.staged or saved.firstConfirmed or saved.index > 1 then
			local parcel = current.plan.parcels[saved.index]
			if current.sending or saved.unresolved or (not not ordinary) ~= (saved.delivery == "ordinary")
				or DirectRecipient(recipient) ~= parcel.recipient then return false end
			if saved.delivery == "storage" then return Account.SendPreparedStorageParcel(current.plan, saved.index) end
			if not ReviewedDispatch(current, SendMailNameEditBox and SendMailNameEditBox:GetText()) then return false end
		end
	end
	return SendWithIntent(recipient, ordinary, action, relay)
end

function Account.SendPreparedStorageParcel(plan, index)
	local current, storage, mail = CurrentBatch(), Flux.MailStorage, Flux.Mail
	if not current or current.plan ~= plan or current.saved.index ~= index or current.sending
		or current.saved.unresolved or current.saved.delivery ~= "storage" or not (storage and storage.Deposit
			and mail and mail.IsExpandedSendActive and mail.IsExpandedSendActive()) then return false end
	local address = SendMailNameEditBox and SendMailNameEditBox:GetText()
	if not ReviewedDispatch(current, address) then return false end
	local relay = current.saved.relay == true
	local action = relay and storage.DepositSelf or storage.Deposit
	if relay and not storage.DepositSelf then return false end
	return SendWithIntent(plan.parcels[index].recipient, false, action, relay)
end

local function PrepareVirtualQueue(recipient, ordinary, relay, typedRecipient)
	local storage, mail, context = Flux.MailStorage, Flux.Mail, ns.MailStorageContext
	local reason = context and context.L or {}
	if not (storage and storage.ValidateQueuedDeposit and mail and mail.IsExpandedSendActive
		and mail.IsExpandedSendActive()) then return false, reason.mailStorageUnavailable end
	if CurrentBatch() then return false, reason.mailStorageDraftBusy end
	local plan = Account.PreviewStorageTransfer(Account.GetOutgoingStacks(), nil, recipient)
	if not plan or plan.excluded > 0 then return false, reason.mailStorageQueueChanged end
	local items = {}
	for _, parcel in ipairs(plan.parcels) do
		for _, stack in ipairs(parcel.stacks) do items[#items + 1] = { link = stack.link } end
	end
	local composition
	if ordinary and storage.Transfer.ReadComposition then
		local draft = storage.Transfer.ReadComposition()
		if not draft then return false, reason.mailStorageDraftBusy end
		if draft.cod > 0 then return false, reason.mailStorageBatchCOD end
		if draft.money > 0 or draft.subject ~= "" or draft.body ~= "" then composition = draft end
	end
	if not relay then
		local affordable, problem = CanFundPostage(0, #items, composition and composition.money or 0)
		if not affordable then return false, problem end
	end
	local valid, problem = storage.ValidateQueuedDeposit(plan.parcels[1].recipient, items, ordinary, relay, composition, typedRecipient)
	if not valid then return false, problem end
	if not Account.BeginStorageTransfer(plan, ordinary and "ordinary" or "storage", true) then
		return false, reason.mailStorageUnavailable
	end
	local saved = CurrentBatch().saved
	if composition then
		saved.firstComposition, saved.messageSubject = composition, composition.subject
	end
	local attached, pending = Account.StageNextStorageParcel(plan, 1)
	if attached == 0 and not pending then
		Account.CancelStorageTransfer()
		return false, reason.mailStorageQueueChanged
	end
	Account.ClearOutgoingStacks()
	if attached < #plan.parcels[1].stacks and not pending then return false, reason.mailStoragePartialDraft end
	return true, nil, plan
end

function Account.SuspendStorageTransferContinuation()
	preparedSend = nil
	local current = CurrentBatch()
	if current then current.saved.automatic, current.continuation = nil, nil end
end

function Account.DiscardMailboxQueue()
	local queued = #selected > 0 or mailboxPlan ~= nil
	Account.ClearOutgoingStacks()
	Account.SuspendStorageTransferContinuation()
	if mailboxPlan and mailboxPlan.sending and mailboxPlan.sentParcel then
		local saved, record = mailboxPlan.saved, mailboxPlan.sentParcel
		local store = BatchStore()
		if store then
			if mailboxPlan.tracked and saved.delivery ~= "storage" then
				local parcel = saved.plan.parcels[saved.index]
				record.reference, record.senderCostOwner, record.recipientCostOwner =
					saved.reference, saved.costOwner, parcel.costOwner
				record.delivery, record.costProof = "transfer", saved.costProof
			end
			record.unverified, record.reviewedAt = true, GetServerTime and GetServerTime()
			RememberHistory(store, "unverified", record)
			closedParcel = { owner = saved.plan.owner, record = record }
		end
	end
	mailboxPlan = nil
	if queued then Notify() end
end

local function ParcelHasLockedStack(parcel)
	local container = Flux.Container
	for _, stack in ipairs(parcel.stacks) do
		local info = container.GetItemInfo(stack.bag, stack.slot)
		if info and not (issecretvalue and issecretvalue(info.isLocked)) and info.isLocked then
			local quantity = info.stackCount or info.count
			local link = BagStackLink(info, stack.bag, stack.slot)
			if not (issecretvalue and (issecretvalue(quantity) or issecretvalue(link)))
				and quantity == stack.stackQuantity and link == stack.link then return true end
		end
	end
	return false
end

local function PauseAutomaticDelivery(saved, issue)
	saved.automatic, saved.reviewIssue = nil, issue
	local mail = Flux.Mail
	local message = mail and mail.GetStorageTransferIssueText and mail.GetStorageTransferIssueText(issue)
	if message and mail.Print then mail.Print(message) end
end

local function ComposeMatches(saved, transfer)
	if saved.firstComposition then return transfer.CompositionMatches(saved.firstComposition) end
	local expectedSubject = saved.reference or saved.messageSubject
	if expectedSubject and expectedSubject ~= "" and SendMailSubjectEditBox then
		local subject = SendMailSubjectEditBox:GetText()
		if issecretvalue and issecretvalue(subject) or subject ~= expectedSubject then return false end
	end
	local field = SendMailBodyEditBox or MailEditBox
	if not field then return true end
	local body = field.GetInputText and field:GetInputText() or field:GetText()
	return not (issecretvalue and issecretvalue(body)) and (not body or body == "")
end

local function ContinueDelivery(current, waitForDraft)
	local mail = Flux.Mail
	local saved = current.saved
	if not saved.automatic or not (Flux.Timer and Flux.Timer.After and mail and mail.IsExpandedSendActive) then return end
	local index = saved.index
	local token = {}
	current.continuation = token
	local attempts = 0
	local Advance
	local function Wait()
		attempts = attempts + 1
		if attempts < 20 then Flux.Timer.After(0.15, Advance)
		else saved.automatic = nil end
	end
	Advance = function()
		if current.continuation ~= token or not saved.automatic or saved.index ~= index
			or CurrentBatch() ~= current or not mail.IsExpandedSendActive() then return end
		if current.sending or saved.unresolved or saved.awaitingFirst then return end
		local storage = Flux.MailStorage
		if not storage then return end
		if storage.IsBusy() or C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending()
			or SendMailFrameLockSendMail and SendMailFrameLockSendMail:IsShown() then
			Wait()
			return
		end
		local parcel = current.plan.parcels[index]
		if not parcel then return end
		if not saved.staged then
			if storage.Transfer.DraftReady({}, parcel.recipient, saved.firstComposition) and ParcelHasLockedStack(parcel) then Wait(); return end
			Account.StageNextStorageParcel(current.plan, index)
		end
		if not saved.staged then return end
		if not SameDraft(parcel, storage.Transfer, saved.firstComposition) then
			if waitForDraft then Wait() end
			return
		end
		if storage.Transfer.CanAfford and not storage.Transfer.CanAfford() then return end
		if saved.delivery == "storage" then
			Account.SendPreparedStorageParcel(current.plan, index)
		elseif not ComposeMatches(saved, storage.Transfer) then
			PauseAutomaticDelivery(saved, "composition")
			Notify()
		elseif SendMailMailButton and SendMailMailButton:IsEnabled() then
			if ReviewedDispatch(current, SendMailNameEditBox and SendMailNameEditBox:GetText()) then
				SendMailMailButton:Click()
			end
		elseif SendMailMailButton then
			Wait()
		end
	end
	Flux.Timer.After(0.15, Advance)
end

local function SendVirtualQueue(recipient, ordinary, relay, typedRecipient)
	local prepared, reason, plan = PrepareVirtualQueue(recipient, ordinary, relay, typedRecipient)
	if not prepared then return false, reason end
	local current, storage = CurrentBatch(), Flux.MailStorage
	current.saved.relay = relay or nil
	if Account.IsStorageParcelInDraft(plan, 1) then
		if not ordinary then return Account.SendPreparedStorageParcel(plan, 1) end
		if SendMailMailButton and SendMailMailButton:IsEnabled() and ComposeMatches(current.saved, storage.Transfer) then
			if not typedRecipient then return Account.SendQueuedToAlt(recipient, true, storage.SendNormal) end
			if ReviewedDispatch(current, recipient) then
				SendMailMailButton:Click()
				return true
			end
		end
	end
	current.saved.automatic = true
	ContinueDelivery(current, true)
	return true
end

function Account.SendVirtualQueueToAlt(recipient, ordinary, relay)
	return SendVirtualQueue(recipient, ordinary, relay)
end

function Account.SendVirtualQueueToRecipient()
	local recipient = SendMailNameEditBox and SendMailNameEditBox:GetText()
	if not DirectRecipient(recipient) then return false end
	return SendVirtualQueue(recipient, true, nil, true)
end

local function ConfirmClosedParcel(parcel, success)
	local store = BatchStore()
	if not store or CurrentOwner() ~= parcel.owner then return end
	local record = parcel.record
	if not success and record.deliveryObservedAt then return end
	for index, entry in ipairs(store.unverified or {}) do
		if entry == record then table.remove(store.unverified, index); break end
	end
	if success then
		local costs = Flux.AcquisitionCosts
		if record.delivery == "transfer" and record.reference and record.senderCostOwner and record.recipientCostOwner
			and record.items and costs.SendMailTransfer then
			local settled, known, copper = costs.SendMailTransfer(record.reference, {
				sender = record.senderCostOwner, recipient = record.recipientCostOwner,
				senderAddress = record.sender, recipientAddress = record.recipient,
				items = record.items, stockpile = record.stockpile,
			})
			if settled then record.costKnown, record.costCopper = known, copper end
		end
		record.unverified, record.reviewedAt, record.costProof = nil, nil, nil
		RememberSentParcel(store, record)
	end
	Notify()
end

function Account.ConfirmStorageTransferSend(success)
	if closedParcel then
		local parcel = closedParcel
		closedParcel = nil
		ConfirmClosedParcel(parcel, success)
		return
	end
	local current, store = CurrentBatch()
	if not current or not current.sending then return end
	local saved = current.saved
	local captured = current.sentParcel
	current.sending, current.sentParcel, saved.submitted = nil, nil, nil
	current.closedWhileSending, current.reopenedWhileSending = nil, nil
	if saved.awaitingFirst then
		saved.awaitingFirst = nil
		if success then
			saved.firstConfirmed = true
			RememberSentParcel(store, captured)
			if captured and captured.cod and captured.cod > 0 then
				PauseAutomaticDelivery(saved, "cod")
			else
				ContinueDelivery(current)
			end
		else
			saved.automatic = nil
		end
		Notify()
		return
	end
	if success then
		local costs = Flux.AcquisitionCosts
		local parcel = saved.plan.parcels[saved.index]
		if current.tracked and costs.SendMailTransfer then
			local settled, known, copper = costs.SendMailTransfer(saved.reference, {
				sender = costs.GetCurrentOwner(), recipient = parcel.costOwner,
				senderAddress = Flux.Inventory.Store.GetCurrentCharacterName(), recipientAddress = parcel.recipient,
				items = ParcelItems(parcel), stockpile = captured and captured.stockpile})
			if settled and captured then captured.costKnown, captured.costCopper = known, copper end
		end
		if captured then
			if current.tracked then captured.reference = saved.reference end
			captured.deliveryObservedAt = saved.deliveryObservedAt
		end
		saved.confirmed[saved.index] = { sentAt = GetServerTime and GetServerTime(),
			reference = (captured and captured.reference) or saved.reference }
		RememberSentParcel(store, captured)
		saved.staged, saved.reference, current.tracked = nil, nil, nil
		saved.firstComposition = nil
		saved.stagedReserves, saved.reviewIssue = nil, nil
		saved.storageReference, saved.deliveryObservedAt = nil, nil
		saved.costProof, saved.costStockpile = nil, nil
		saved.index = saved.index + 1
		if not saved.plan.parcels[saved.index] then
			RemoveBatch(current, store)
		else
			ContinueDelivery(current)
		end
	elseif saved.deliveryObservedAt then
		-- An exact recipient observation survives a conflicting native failure.
		current.tracked, saved.automatic, saved.unresolved = nil, nil, true
	else
		saved.automatic = nil
		saved.storageReference, saved.deliveryObservedAt = nil, nil
		saved.costProof, saved.costStockpile = nil, nil
	end
	Notify()
end

local inbox = Flux.Mail and Flux.Mail.Inbox
local function RegisterMailboxEvents(onOpen, onClose)
	if inbox and inbox.RegisterMailboxEvents then
		inbox.RegisterMailboxEvents(onOpen, onClose)
	else
		Flux.Events.Register("MAIL_SHOW", onOpen)
		Flux.Events.Register("MAIL_CLOSED", onClose)
	end
end

if Flux.Events then
	Flux.Events.Register("PLAYER_LOGOUT", Account.DiscardMailboxQueue)
	RegisterMailboxEvents(function()
		local current = CurrentBatch()
		if not current or not current.closedWhileSending then return end
		current.closedWhileSending, current.reopenedWhileSending = nil, true
		Notify()
	end, function()
		local current = CurrentBatch()
		if not current or current == mailboxPlan or not current.sending or current.closedWhileSending then return end
		current.closedWhileSending, current.reopenedWhileSending = true, nil
		Account.SuspendStorageTransferContinuation()
		Notify()
	end)
end

if inbox and Flux.Events then
	local observingDelivery
	local function StopObservingDelivery()
		if not observingDelivery then return end
		observingDelivery = nil
		inbox.Observe(Account, nil)
	end
	local function ObserveDeliveryEvidence()
		if observingDelivery then return end
		local costs = Flux.AcquisitionCosts
		local store, recipient = BatchStore(), costs.GetCurrentOwner()
		local receipts = Flux.Mail.AccountTransferReceipts
		if not store or not recipient or not receipts or not GetServerTime then return end
		local candidates, ambiguous = {}, {}
		local function AddCandidate(target, sender, address, reference, items, stackCount)
			if type(sender) ~= "string" or type(items) ~= "table" or type(stackCount) ~= "number" or stackCount < 1
				or type(reference) ~= "string"
				or not reference:match("^Flux Transfer %d+%-%d+$") then return end
			if candidates[reference] then ambiguous[reference] = true end
			candidates[reference] = {target = target, sender = sender, address = address, items = items, stackCount = stackCount}
		end
		for _, saved in pairs(store.active) do
			local plan = type(saved) == "table" and saved.plan
			local parcel = plan and plan.parcels and plan.parcels[saved.index]
			if type(parcel) == "table" and parcel.costOwner == recipient and saved.costOwner
				and saved.delivery ~= "storage" and saved.staged and not saved.awaitingFirst and not saved.deliveryObservedAt
				and (saved.submitted or saved.unresolved) then
				AddCandidate(saved, saved.senderAddress, parcel.recipient, saved.reference, ParcelItems(parcel), #parcel.stacks)
			end
		end
		for _, record in ipairs(store.unverified or {}) do
			if record.delivery == "transfer" and record.recipientCostOwner == recipient and not record.deliveryObservedAt then
				AddCandidate(record, record.sender, record.recipient, record.reference, record.items, record.stackCount)
			end
		end
		for reference in pairs(ambiguous) do candidates[reference] = nil end
		if not next(candidates) then return end
		observingDelivery = true
		inbox.Observe(Account, function(snapshot)
			if snapshot.loaded ~= snapshot.total or #snapshot.envelopes ~= snapshot.loaded then return end
			local matching, changed = {}, false
			for _, row in ipairs(snapshot.envelopes) do
				if candidates[row.subject] then
					if matching[row.subject] == nil then matching[row.subject] = row
					else matching[row.subject] = false end
				end
			end
			for reference, row in pairs(matching) do
				local candidate = candidates[reference]
				if row and receipts.MatchesDeliveryEvidence(inbox, snapshot, row, candidate) then
					local target = candidate.target
					target.deliveryObservedAt = GetServerTime()
					if target.costProof and costs.ConfirmObservedMailTransfer then
						local settled, known, copper = costs.ConfirmObservedMailTransfer(reference, {
							sender = target.senderCostOwner or target.costOwner, recipient = recipient,
							senderAddress = candidate.sender, recipientAddress = candidate.address,
							items = candidate.items, stockpile = target.stockpile or target.costStockpile,
						}, target.costProof)
						if settled then target.costKnown, target.costCopper = known, copper end
					end
					target.costProof = nil
					candidates[reference], changed = nil, true
				end
			end
			if not next(candidates) then StopObservingDelivery() end
			if changed then Notify() end
		end)
	end
	RegisterMailboxEvents(ObserveDeliveryEvidence, StopObservingDelivery)
end

if Flux.AfterLogin then Flux.AfterLogin(function() BatchStore() end) end
