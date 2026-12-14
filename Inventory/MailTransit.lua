local _, ns = ...
local Flux = ns.Flux
local Inv, Account = Flux.Inventory, Flux.AccountInventory
local Store = Inv.Store
local Transit = {}
Inv.MailTransit = Transit

local LIFETIME = 30 * 86400
local DELIVERY_GRACE = 2 * 3600
local EXPIRY_TOLERANCE = 120
local submitted, prepared, mailboxOpen, inboxReported, watching
local matchedEnvelopes, manualTake
local hookedSendButtons = setmetatable({}, {__mode = "k"})

local function Now()
	return GetServerTime and GetServerTime() or time()
end

local function Text(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "string" and value ~= ""
end

local function Number(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value > 0 and value < math.huge
end

local function ItemID(row)
	local id, link = row.itemID, row.itemLink or row.link
	return Number(id) and id or Text(link) and tonumber(link:match("item:(%d+)")) or nil
end

local function Quantity(row)
	local value = row.itemCount or row.count or row.quantity
	return Number(value) and value or 0
end

local function ItemVariant(row, identity)
	identity = identity or Flux.AcquisitionCosts and Flux.AcquisitionCosts.GetIdentity
	local link = row.itemLink or row.link
	local variant = identity and Text(link) and identity(link)
	-- A bare item ID does not carry variant evidence.
	return variant and variant:match("^item:%d+:") and variant or nil
end

local function Journal(owner, create)
	if not owner then return end
	local db = Store.GetSyncDB()
	if not db.accountMailTransit and create then db.accountMailTransit = {} end
	local owners = db.accountMailTransit
	if owners and not owners[owner] and create then owners[owner] = {base = {}, parcels = {}} end
	return owners and owners[owner]
end

local function Counts(items, now, variants, identity)
	local counts = {}
	for _, row in pairs(items or {}) do
		if type(row) == "table" and not row.providerPending then
			local id = ItemID(row)
			local expires = row.expirationTime or row.expiresAt
			if id and (not now or not Number(expires) or expires > now) then
				local quantity = Quantity(row)
				counts[id] = (counts[id] or 0) + quantity
				if variants and quantity > 0 then
					local rowCounts = variants[id]
					if not rowCounts then rowCounts = {}; variants[id] = rowCounts end
					local key = ItemVariant(row, identity) or 0
					rowCounts[key] = (rowCounts[key] or 0) + quantity
				end
			end
		end
	end
	return counts
end

local function MissingDeliveryGrace()
	local client = Flux.Client
	return client and (client.isForever or client.isCamelot) and 90 or DELIVERY_GRACE
end

local function AbsentFromInbox(parcel, counts, variants, observedAt)
	if parcel.storageID or not Number(observedAt) or not Number(parcel.sentAt)
		or observedAt <= parcel.sentAt + MissingDeliveryGrace() then return false end
	for _, row in ipairs(parcel.items) do
		if (counts[row.itemID] or 0) > 0 then
			local observed = variants[row.itemID]
			local variant = observed and ItemVariant(row)
			if not variant or observed[0] or observed[variant] then return false end
		end
	end
	return true
end

local function Capture(items)
	local rows = {}
	for _, row in pairs(items or {}) do
		local id, quantity = ItemID(row), Quantity(row)
		if id and quantity > 0 then
			local link = row.itemLink or row.link
			rows[#rows + 1] = {
				itemID = id, itemCount = quantity, itemLink = Text(link) and link or nil,
				iconTexture = Number(row.iconTexture or row.texture) and (row.iconTexture or row.texture) or nil,
				quality = Number(row.quality) and row.quality or nil,
				isBound = false,
			}
		end
	end
	return rows
end

local function SameParcelItems(previous, current)
	if type(previous) ~= "table" or #previous ~= #current then return false end
	for index, row in ipairs(current) do
		local before = previous[index]
		if type(before) ~= "table" or before.itemID ~= row.itemID or before.itemCount ~= row.itemCount
			or before.itemLink ~= row.itemLink or before.iconTexture ~= row.iconTexture or before.quality ~= row.quality then
			return false
		end
	end
	return true
end

local function Fold(name)
	return Text(name) and name:lower():gsub("[%s%-]", "") or nil
end

local function SameSender(parcel, name)
	local sender = Fold(name)
	return sender and (sender == parcel.sender or sender == parcel.fullSender)
end

local function Notify()
	if Inv.Notify then Inv.Notify({mail = true, tier = "light"}) end
end

function Transit.NoteSyndicatorInbox(character)
	local record = Store.GetCharacter(character)
	local owner = record and Account.GetObservedCharacterID(character, record.details)
	if not owner then return end
	local db = Store.GetSyncDB()
	db.accountMailSyndicatorSeen = db.accountMailSyndicatorSeen or {}
	local observedAt = Now()
	db.accountMailSyndicatorSeen[owner] = observedAt
	local wallet = type(record.mail) == "table" and Journal(owner)
	if not wallet then return end
	local variants = {}
	local counts = Counts(record.mail, observedAt, wallet.variantBase and variants)
	local changed = false
	for index = #wallet.parcels, 1, -1 do
		if AbsentFromInbox(wallet.parcels[index], counts, variants, observedAt) then
			table.remove(wallet.parcels, index)
			changed = true
		end
	end
	if #wallet.parcels == 0 then db.accountMailTransit[owner] = nil end
	if changed then Notify() end
end

function Transit.InvalidateSyndicatorInbox(character)
	local seen = Store.GetSyncDB().accountMailSyndicatorSeen
	if not seen then return end
	local record = Store.GetCharacter(character)
	local owner = record and Account.GetObservedCharacterID(character, record.details)
	if owner then seen[owner] = nil end
end

function Transit.GetMailboxReader(provider)
	local db = Store.GetSyncDB()
	local api = _G.Syndicator and _G.Syndicator.API
	local seen = db.accountMailSyndicatorSeen or {}
	local adapter = provider == "syndicator" and Inv.Syndicator
	local readAppends = adapter and adapter.ReadMailWithAppends
	return function(owner, primary)
		local missing = type(primary) ~= "table" or not next(primary)
		local syndicatorAt = seen[owner.id]
		if provider == "syndicator" then
			local native = db.Characters and db.Characters[owner.key]
			local at = native and native.mailInboxObservedAt
			if native and native.mailInboxObserved and type(native.mail) == "table"
				and (missing and not syndicatorAt or at and (not syndicatorAt and owner.current or syndicatorAt and at > syndicatorAt)) then
				local mail = readAppends and owner.current and readAppends(primary, native.mail, at) or native.mail
				return mail, at
			end
			if type(primary) == "table" then
				local mail = readAppends and owner.current and readAppends(primary, primary) or primary
				return mail, syndicatorAt
			end
		elseif api and api.GetCharacter then
			local native = owner.provider
			local at = native and native.mailInboxObservedAt
			if syndicatorAt and at and syndicatorAt > at or missing and not (native and native.mailInboxObserved) then
				local ok, cached = pcall(api.GetCharacter, owner.key)
				if ok and cached and type(cached.mail) == "table"
					and Account.GetObservedCharacterID(owner.key, cached.details) == owner.id then return cached.mail, syndicatorAt end
			end
		end
		local native = owner.provider
		if provider == "builtin" and native and native.mailInboxObserved and type(primary) == "table" then
			return primary, native.mailInboxObservedAt
		end
		return primary
	end
end

local function MatchesItems(parcel, envelope, requireExact)
	local actual = Counts(envelope.attachments)
	if not next(actual) then return not requireExact and parcel.observedExpiry ~= nil end
	local expected = Counts(parcel.items)
	for id, count in pairs(actual) do if count > (expected[id] or 0) then return false end end
	if requireExact then
		for id, count in pairs(expected) do if actual[id] ~= count then return false end end
	end
	local identity = Flux.AcquisitionCosts and Flux.AcquisitionCosts.GetIdentity
	if not identity then return true end
	local exact, unknown = {}, {}
	for _, row in ipairs(parcel.items) do
		local link = row.itemLink or row.link
		local variant = Text(link) and identity(link)
		if variant then exact[variant] = (exact[variant] or 0) + Quantity(row)
		else unknown[row.itemID] = (unknown[row.itemID] or 0) + Quantity(row) end
	end
	for _, row in pairs(envelope.attachments) do
		if type(row) == "table" then
			local id, link = ItemID(row), row.itemLink or row.link
			local variant = id and Text(link) and identity(link)
			if variant then
				local quantity, available = Quantity(row), exact[variant] or 0
				if quantity > available then
					local fallback = (unknown[id] or 0) - (quantity - available)
					if fallback < 0 then return false end
					unknown[id] = fallback
				end
				exact[variant] = math.max(0, available - quantity)
			end
		end
	end
	return true
end

local function FindEnvelope(parcel, entries, used, now, requireExact)
	local managed = parcel.storageID ~= nil
	local match, distance
	for _, row in ipairs(entries) do
		if not used[row] and (not requireExact or row.complete) then
			local expiry = row.expiresAt or Number(row.days) and now + row.days * 86400
			local delta = expiry and math.abs(expiry - (parcel.observedExpiry or parcel.expiresAt))
			local qualified = managed and row.id == parcel.storageID and not row.returned
				or not managed and (row.subject == parcel.subject or parcel.subject == "" and row.subject == parcel.defaultSubject)
					and not row.returned and SameSender(parcel, row.sender) and delta and delta <= (parcel.observedExpiry
						and EXPIRY_TOLERANCE or DELIVERY_GRACE) and MatchesItems(parcel, row, requireExact)
			if qualified and (not match or (delta or 0) < distance) then
				match, distance = row, delta or 0
				if distance == 0 then break end
			end
		end
	end
	return match
end

local function Reconcile(owner, kind, entries, complete, matches)
	local wallet = Journal(owner)
	if not wallet then return end
	local used, changed, now = {}, false, Now()
	local exact = {}
	if kind == "ordinary" then
		-- An observed smaller parcel can be a subset of a different send
		-- with the same subject. Reserve complete matches before partial ones.
		for i = #wallet.parcels, 1, -1 do
			local parcel = wallet.parcels[i]
			if not parcel.storageID and parcel.expiresAt > now then
				local row = FindEnvelope(parcel, entries, used, now, true)
				if row then exact[parcel], used[row] = row, true end
			end
		end
	end
	local observed, tracked, observedVariants, trackedVariants
	if complete and kind == "ordinary" then
		observed, tracked = {}, {}
		if wallet.variantBase then observedVariants, trackedVariants = {}, {} end
		for _, row in ipairs(entries) do
			for id, count in pairs(Counts(row.attachments, nil, observedVariants)) do
				observed[id] = (observed[id] or 0) + count
			end
		end
	end
	for i = #wallet.parcels, 1, -1 do
		local parcel = wallet.parcels[i]
		local managed = parcel.storageID ~= nil
		if parcel.expiresAt <= now then
			table.remove(wallet.parcels, i)
			changed = true
		elseif managed == (kind == "storage") then
			local match = exact[parcel] or FindEnvelope(parcel, entries, used, now)
			if match then
				used[match] = true
				if match.complete then
					local items = Capture(managed and match.items or match.attachments)
					if not next(items) then
						table.remove(wallet.parcels, i)
						changed = true
					else
						if not changed and (not managed and not parcel.observedExpiry or not SameParcelItems(parcel.items, items)) then
							changed = true
						end
						if tracked then
							for id, count in pairs(Counts(items, nil, trackedVariants)) do
								tracked[id] = (tracked[id] or 0) + count
							end
						end
						parcel.items = items
						parcel.observedExpiry = match.expiresAt or Number(match.days) and now + match.days * 86400 or parcel.expiresAt
						if matches then matches[match] = parcel end
					end
				end
			elseif complete and (parcel.observedExpiry
				or now > parcel.sentAt + (managed and DELIVERY_GRACE or MissingDeliveryGrace())) then
				table.remove(wallet.parcels, i)
				changed = true
			end
		end
	end
	local active = {}
	for _, parcel in ipairs(wallet.parcels) do
		for _, row in ipairs(parcel.items) do active[row.itemID] = true end
	end
	for id, before in pairs(wallet.base) do
		if not active[id] then wallet.base[id] = nil
		elseif observed then
			local base = math.max(0, (observed[id] or 0) - (tracked[id] or 0))
			if before ~= base then wallet.base[id], changed = base, true end
		end
	end
	for id, before in pairs(wallet.variantBase or {}) do
		if not active[id] then
			wallet.variantBase[id] = nil
		elseif observedVariants then
			local landed, trackedItems = observedVariants[id] or {}, trackedVariants[id] or {}
			local base = {}
			for variant, quantity in pairs(landed) do
				local untracked = quantity - (trackedItems[variant] or 0)
				if untracked > 0 then base[variant] = untracked end
			end
			for variant, quantity in pairs(base) do
				if before[variant] ~= quantity then changed = true; break end
			end
			for variant in pairs(before) do
				if not base[variant] then changed = true; break end
			end
			wallet.variantBase[id] = base
		end
	end
	if #wallet.parcels == 0 then Store.GetSyncDB().accountMailTransit[owner] = nil end
	if changed then Notify() end
end

local function CurrentOwner()
	return Account.GetCurrentCharacterID and Account.GetCurrentCharacterID()
end

local MANUAL_TAKE_LISTENER = "account-mail-transit-pickup"
local BAGS_ONLY = {bags = true, includeBank = false}
local function ClearManualTake()
	manualTake = nil
	if Inv.Unregister then Inv.Unregister(MANUAL_TAKE_LISTENER) end
end

local function SettleManualTake()
	local take = manualTake
	if not take or not take.inboxChanged then return end
	if Now() > take.untilTime or CurrentOwner() ~= take.owner or Inv.GetSource() ~= take.provider then
		ClearManualTake()
		return
	end
	if Inv.IsReliable and not Inv.IsReliable() then return end
	for id, before in pairs(take.before) do
		local count = Inv.GetCount(id, BAGS_ONLY)
		if not Number(count) or count < before + take.items[id] then return end
	end
	ClearManualTake()
	local wallet = Journal(take.owner)
	for i, parcel in ipairs(wallet and wallet.parcels or {}) do
		if parcel == take.parcel then
			table.remove(wallet.parcels, i)
			if #wallet.parcels == 0 then Store.GetSyncDB().accountMailTransit[take.owner] = nil end
			Notify()
			break
		end
	end
end

local function ObserveManualTake(index, slot)
	if not mailboxOpen or not matchedEnvelopes or not next(matchedEnvelopes) or manualTake
		or not Number(index) or slot ~= nil and not Number(slot) then return end
	local inbox = Flux.Mail.Inbox
	local snapshot = inbox.GetSnapshot and inbox.GetSnapshot()
	if not snapshot or snapshot.loaded == snapshot.total or not inbox.Verify
		or not (Inv.GetCount and Inv.GetSource and Inv.Register and Inv.Unregister and Flux.Timer and Flux.Timer.After) then return end
	if Inv.IsReliable and not Inv.IsReliable() then return end
	for envelope, parcel in pairs(matchedEnvelopes) do
		if envelope.index == index and not envelope.gm and (envelope.cod or 0) == 0
			and (slot == nil or #envelope.attachments == 1 and envelope.attachments[1].slot == slot)
			and inbox.Verify(snapshot, envelope) then
			local items, before = Counts(envelope.attachments), {}
			if not next(items) then return end
			for id in pairs(items) do
				local count = Inv.GetCount(id, BAGS_ONLY)
				if issecretvalue and issecretvalue(count) or not Number(count) and count ~= 0 then return end
				before[id] = count
			end
			local take = {owner = CurrentOwner(), provider = Inv.GetSource(), parcel = parcel, envelope = envelope,
				items = items, before = before, snapshot = snapshot, untilTime = Now() + 10}
			manualTake = take
			Inv.Register(MANUAL_TAKE_LISTENER, SettleManualTake, {tier = "light", regions = {"bags"}})
			Flux.Timer.After(10, function() if manualTake == take then ClearManualTake() end end)
			return
		end
	end
end

local function ObserveInbox(snapshot)
	if not inboxReported or not snapshot then return end
	local complete = snapshot.loaded == snapshot.total and #snapshot.envelopes == snapshot.loaded
	if complete then
		for _, row in ipairs(snapshot.envelopes) do
			if row.kind ~= "storage" and not row.complete then complete = false; break end
		end
	end
	local take = manualTake
	if take and take.snapshot ~= snapshot then
		local changed = #snapshot.envelopes == snapshot.loaded and Number(snapshot.total)
			and snapshot.total == take.snapshot.total - 1
			and snapshot.loaded >= math.min(take.snapshot.loaded, snapshot.total)
		for _, row in ipairs(snapshot.envelopes) do
			if row.kind ~= "storage" and not row.complete
				or row.subject == take.envelope.subject and SameSender(take.parcel, row.sender)
					and MatchesItems(take.parcel, row) then
				changed = false
				break
			end
		end
		take.inboxChanged = changed
		SettleManualTake()
	end
	matchedEnvelopes = Number(snapshot.total) and snapshot.loaded < snapshot.total and {} or nil
	Reconcile(CurrentOwner(), "ordinary", snapshot.envelopes, complete, matchedEnvelopes)
end

local function WatchInbox()
	local inbox = Flux.Mail and Flux.Mail.Inbox
	if not inbox or not inbox.Observe then return end
	local wallet = mailboxOpen and Journal(CurrentOwner())
	local needed = false
	for _, parcel in ipairs(wallet and wallet.parcels or {}) do
		if not parcel.storageID then needed = true; break end
	end
	if needed ~= watching then
		watching = needed
		inbox.Observe("account-mail-transit", needed and ObserveInbox or nil)
	end
end

function Transit.ObserveStorageInbox(entries, complete)
	Reconcile(CurrentOwner(), "storage", entries, complete)
end

function Transit.RetireStorage(id)
	local owner = CurrentOwner()
	local wallet = Journal(owner)
	if not wallet then return end
	for i = #wallet.parcels, 1, -1 do
		if wallet.parcels[i].storageID == id then
			table.remove(wallet.parcels, i)
			if #wallet.parcels == 0 then Store.GetSyncDB().accountMailTransit[owner] = nil end
			Notify()
			return
		end
	end
end

local function CaptureDraft()
	local draft, defaultSubject, occupiedCount = {}, nil, 0
	for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
		local occupied = not HasSendMailItem or HasSendMailItem(slot)
		if not (issecretvalue and issecretvalue(occupied)) and occupied then
			if HasSendMailItem then occupiedCount = occupiedCount + 1 end
			local name, id, icon, count, quality = GetSendMailItem(slot)
			local link = GetSendMailItemLink and GetSendMailItemLink(slot)
			if not defaultSubject and Text(name) then defaultSubject = name end
			draft[#draft + 1] = {itemID = id, itemLink = link, count = count, iconTexture = icon, quality = quality}
		end
	end
	return Capture(draft), defaultSubject, occupiedCount
end

local function PrepareNativeDraft()
	local address = SendMailNameEditBox and SendMailNameEditBox:GetText()
	local subject = SendMailSubjectEditBox and SendMailSubjectEditBox:GetText()
	local pendingGold = Inv.PendingGold
	if pendingGold and pendingGold.PrepareGoldSend then pendingGold.PrepareGoldSend(address, subject) end
	local dest = Fold(address)
	if not dest or not GetSendMailItem then prepared = nil; return end
	if issecretvalue and issecretvalue(subject) then prepared = nil; return end
	if Account.PrepareNativeStorageTransferSend then Account.PrepareNativeStorageTransferSend(address, subject or "") end
	local items, defaultSubject = CaptureDraft()
	prepared = {dest = dest, subject = subject or "", items = items, defaultSubject = defaultSubject, at = Now()}
end

local function WatchSendButton()
	local button = SendMailMailButton or SendMailFrame and SendMailFrame.SendButton
	if not button or not button.HookScript or hookedSendButtons[button]
		or InCombatLockdown and InCombatLockdown() then return end
	button:HookScript("PreClick", PrepareNativeDraft)
	hookedSendButtons[button] = true
end

function Transit.ObserveSend(address, subject, storageID)
	if issecretvalue and issecretvalue(subject) then return end
	if submitted and submitted.storageID and submitted.subject == subject and not storageID then return end
	local intent = prepared
	submitted, prepared = nil, nil
	if not (GetSendMailItem and Text(address) and (Text(subject) or subject == "")) then return end
	local items, defaultSubject, occupied = CaptureDraft()
	if not storageID and intent and intent.dest == Fold(address) and Now() - intent.at <= 5
		and (#items == 0 or #items < occupied and occupied == #intent.items)
		and (intent.subject == subject or intent.subject == "" and intent.defaultSubject == subject) then
		-- Some native sends clear the attachments before post-hooks can read them.
		items, defaultSubject = intent.items, intent.defaultSubject
	end
	if #items == 0 then return end
	local recipient = Account.ResolveMailRecipient and Account.ResolveMailRecipient(address, true)
	if not recipient then return end
	if recipient.accountBoundOnly then
		for _, row in ipairs(items) do if not Account.IsAccountMailableItem(row) then return end end
	end
	local _, name, realm = Store.GetCharacterFullName()
	local sender, realmKey = Fold(name), Fold(realm)
	if not sender then return end
	local now = Now()
	local readMailbox = Transit.GetMailboxReader(Inv.GetSource and Inv.GetSource())
	local priorMail = readMailbox(recipient, recipient.provider and recipient.provider.mail)
	local variants = {}
	submitted = {owner = recipient.id, sender = sender, fullSender = realmKey and sender .. realmKey,
		subject = subject, defaultSubject = defaultSubject, sentAt = now, expiresAt = now + LIFETIME,
		items = items, baseline = Counts(priorMail, now, variants), variantBaseline = variants,
		storageID = storageID}
end

function Transit.ConfirmGeneric()
	local client = Flux.Client
	if not (submitted and not submitted.storageID and client and (client.isForever or client.isCamelot)
		and SendMailFrame and SendMailFrame:IsShown() and GetSendMailItem and HasSendMailItem) then return end
	if C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending() then return end
	for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
		local occupied = HasSendMailItem(slot)
		if issecretvalue and issecretvalue(occupied) or occupied then return end
	end
	Transit.Confirm(true)
end

function Transit.Confirm(success, storageID)
	local parcel = submitted
	if not parcel or storageID and parcel.storageID ~= storageID then return end
	submitted = nil
	if not success or Now() - parcel.sentAt > 30 then return end
	local wallet = Journal(parcel.owner, true)
	wallet.variantBase = wallet.variantBase or {}
	local active = {}
	for i = #wallet.parcels, 1, -1 do
		local old = wallet.parcels[i]
		if old.expiresAt <= Now() then table.remove(wallet.parcels, i)
		else for _, row in ipairs(old.items) do active[row.itemID] = true end end
	end
	for _, row in ipairs(parcel.items) do
		local id = row.itemID
		if not active[id] then
			wallet.base[id] = parcel.baseline[id] or 0
			wallet.variantBase[id] = parcel.variantBaseline[id] or {}
		end
	end
	parcel.baseline, parcel.variantBaseline = nil, nil
	wallet.parcels[#wallet.parcels + 1] = parcel
	Notify()
	if Inv.GetSource and Inv.GetSource() == "builtin" and Flux.Scheduler then
		Flux.Scheduler.Request("inventory", "bags")
	end
end

local function StoredCoverage(items, observations, now)
	if not observations then return end
	local storage = Flux.MailStorage
	local identity = storage and storage.Transfer and storage.Transfer.Identity
	local variants, covered, expected = {}, {}, {}
	local totals = Counts(observations, now, variants, identity)
	for index, row in ipairs(items) do
		local variant, stock = ItemVariant(row, identity), variants[row.itemID]
		expected[index] = variant
		if variant and stock then
			local amount = math.min(row.itemCount, stock[variant] or 0)
			covered[index] = amount
			stock[variant] = (stock[variant] or 0) - amount
			totals[row.itemID] = totals[row.itemID] - amount
		end
	end
	-- Reserve exact matches before consuming unqualified observations.
	for index, row in ipairs(items) do
		local stock = variants[row.itemID]
		if expected[index] and stock and stock[0] then
			local amount = math.min(row.itemCount - covered[index], stock[0])
			covered[index] = covered[index] + amount
			stock[0], totals[row.itemID] = stock[0] - amount, totals[row.itemID] - amount
		end
	end
	for index, row in ipairs(items) do
		local remaining = totals[row.itemID]
		if not expected[index] and remaining and remaining > 0 then
			covered[index] = math.min(row.itemCount, remaining)
			totals[row.itemID] = remaining - covered[index]
		end
	end
	return covered
end

-- Keep provider rows intact. Use their growth since submission as evidence
-- that a confirmed attachment is already included in the offline listing.
local function GetMissing(wallet, providerMail, storedByParcel, observedAt)
	if not wallet then return end
	local pools, missing, now = {}, {}, Now()
	local providerVariants, exact = {}, {}
	local provider = Counts(providerMail, now, wallet.variantBase and providerVariants)
	for id, base in pairs(wallet.variantBase or {}) do
		local observed = providerVariants[id]
		if not base[0] and not (observed and observed[0]) then exact[id] = true end
	end
	-- Keep one pool per item when any pending attachment could be an
	-- unqualified variant. This prevents spending the same observation twice.
	for _, parcel in ipairs(wallet.parcels) do
		if parcel.expiresAt > now then
			for _, row in ipairs(parcel.items) do
				local id = row.itemID
				if exact[id] and not ItemVariant(row) then exact[id] = nil end
			end
		end
	end
	for _, parcel in ipairs(wallet.parcels) do
		if parcel.expiresAt > now and not AbsentFromInbox(parcel, provider, providerVariants, observedAt) then
			local stored = StoredCoverage(parcel.items, parcel.storageID and storedByParcel and storedByParcel[parcel.storageID], now)
			for index, row in ipairs(parcel.items) do
				local id = row.itemID
				local representedInStorage = stored and stored[index] or 0
				local expected = row.itemCount - representedInStorage
				local key = exact[id] and ItemVariant(row) or id
				local represented = pools[key]
				if represented == nil then
					if key == id then
						represented = math.max(0, (provider[id] or 0) - (wallet.base[id] or 0))
					else
						local observed = providerVariants[id]
						represented = math.max(0, (observed and observed[key] or 0) - (wallet.variantBase[id][key] or 0))
					end
				end
				local amount = math.max(0, expected - represented)
				pools[key] = math.max(0, represented - expected)
				if amount > 0 then
					missing[#missing + 1] = {itemID = id, itemCount = amount, itemLink = row.itemLink,
						iconTexture = row.iconTexture, quality = row.quality, isBound = false,
						expirationTime = parcel.observedExpiry or parcel.expiresAt,
						arrived = parcel.observedExpiry ~= nil and not parcel.storageID}
				end
			end
		end
	end
	return missing
end

function Transit.GetReader()
	local owners = Store.GetSyncDB().accountMailTransit
	if not owners or not next(owners) then return end
	return function(owner, providerMail, storedByParcel, observedAt)
		return GetMissing(owners[owner], providerMail, storedByParcel, observedAt)
	end
end

function Transit.HasPendingCharacter(character)
	local row = Store.GetCharacter(character)
	local owner = row and Account.GetObservedCharacterID(character, row.details)
	return owner and Journal(owner) ~= nil
end

local function UntypedMail(row)
	return type(row) == "table" and not row.auctionDelivery and not row.networkReference and not row.providerPending
end

local function SameStoredVariant(row, stored, identity)
	local link, storedLink = row.itemLink or row.link, stored.itemLink or stored.link
	if not Text(link) or not Text(storedLink) or link == storedLink then return true end
	local variant = identity and identity(link)
	return variant ~= nil and variant == identity(storedLink)
end

local function StorageVariant(row, identity)
	local link = row.itemLink or row.link
	if Text(link) then return identity and identity(link) or link end
end

local function MatchShiftedStacks(entries, expected, shift)
	local remaining = #entries
	-- Match exact variants first, then use linkless records for the remainder.
	for pass = 1, 3 do
		local stacks = {}
		for _, candidate in ipairs(expected) do
			if not candidate.used and (pass == 3 or (pass == 1) == (candidate.variant ~= nil)) then
				local groups = stacks[candidate.count]
				if not groups then groups = {}; stacks[candidate.count] = groups end
				local key = pass == 1 and candidate.variant or false
				local group = groups[key]
				if not group then group = {first = 1}; groups[key] = group end
				group[#group + 1] = candidate
			end
		end
		for _, entry in ipairs(entries) do
			if not entry.used and ((pass ~= 3) == (entry.variant ~= nil)) then
				local groups = stacks[entry.count]
				local group = groups and groups[pass == 1 and entry.variant or false]
				if group then
					local expiry = entry.expiry - shift
					local candidate = group[group.first]
					while candidate and candidate.expiry < expiry - 1 do
						group.first = group.first + 1
						candidate = group[group.first]
					end
					if candidate and candidate.expiry <= expiry + 1 then
						candidate.used, entry.used = true, true
						group.first = group.first + 1
						remaining = remaining - 1
					end
				end
			end
		end
		if remaining == 0 then return true end
	end
	return false
end

-- Older Forever inbox snapshots and storage scans can use different clocks.
-- Match a shifted set only when whole stacks at multiple distinct expiries
-- account for all of the item's unclassified inbox and storage stacks.
local function ShiftedStorageRows(mail, byItem, identity)
	local observed, matched = {}, {}
	for index, row in pairs(mail) do
		if UntypedMail(row) then
			local id, expiry = ItemID(row), row.expirationTime or row.expiresAt
			if id and byItem[id] then
				local entries = observed[id] or {}
				observed[id] = entries
				entries[#entries + 1] = {index = index, expiry = Number(expiry) and expiry or 0,
					count = Quantity(row), variant = StorageVariant(row, identity)}
			end
		end
	end
	local function order(left, right)
		if left.expiry ~= right.expiry then return left.expiry < right.expiry end
		return left.count < right.count
	end
	for id, entries in pairs(observed) do
		local expected = {}
		for _, candidate in ipairs(byItem[id]) do
			if candidate.remaining > 0 then
				local row = candidate.row
				expected[#expected + 1] = {expiry = Number(row.expiresAt) and row.expiresAt or 0,
					count = candidate.remaining, variant = StorageVariant(row, identity)}
			end
		end
		if #entries == #expected and #expected > 1 then
			table.sort(entries, order)
			table.sort(expected, order)
			local shift = entries[1].expiry - expected[1].expiry
			local valid = entries[1].expiry > 0 and expected[1].expiry > 0
				and math.abs(shift) > 3 and math.abs(shift) <= 30
				and expected[1].expiry ~= expected[#expected].expiry
			if valid and MatchShiftedStacks(entries, expected, shift) then
				for _, entry in ipairs(entries) do matched[entry.index] = true end
			end
		end
	end
	return matched
end

-- A physically observed storage stack can also appear in a flat provider
-- inbox. Deduct its exact attachment from that view without editing the cache.
function Transit.WithoutStoredMail(mail, storage, legacyClock)
	if type(mail) ~= "table" or type(storage) ~= "table" then return mail end
	local byItem = {}
	for _, row in ipairs(storage) do
		local candidates = byItem[row.itemID]
		if not candidates then candidates = {}; byItem[row.itemID] = candidates end
		candidates[#candidates + 1] = {row = row, remaining = Quantity(row)}
	end
	local filtered, overlaps = nil, {}
	local managed = Flux.MailStorage
	local identity = managed and managed.Transfer and managed.Transfer.Identity
		or Flux.AcquisitionCosts and Flux.AcquisitionCosts.GetIdentity
	local shifted = legacyClock and ShiftedStorageRows(mail, byItem, identity) or {}
	for index, row in pairs(mail) do
		if UntypedMail(row) then
			local id, expiry, quantity = ItemID(row), row.expirationTime or row.expiresAt, Quantity(row)
			local candidates = id and byItem[id]
			if candidates and Number(expiry) and quantity > 0 then
				overlaps[#overlaps + 1] = {index = index, row = row, candidates = candidates, expiresAt = expiry,
					quantity = quantity, remaining = shifted[index] and 0 or quantity}
			end
		end
	end
	-- A linkless row can match any compatible stack of this item. Reserve
	-- the linked matches first so that it cannot claim their quantity.
	for pass = 1, 2 do
		for _, entry in ipairs(overlaps) do
			if entry.remaining > 0 then
				local row = entry.row
				local linked = Text(row.itemLink or row.link)
				for _, candidate in ipairs(entry.candidates) do
					local stored = candidate.row
					local exact = linked and Text(stored.itemLink or stored.link)
					if (pass == 1) == exact and candidate.remaining > 0 and Number(stored.expiresAt)
						and math.abs(entry.expiresAt - stored.expiresAt) <= 3 and SameStoredVariant(row, stored, identity) then
						local matched = math.min(entry.remaining, candidate.remaining)
						candidate.remaining = candidate.remaining - matched
						entry.remaining = entry.remaining - matched
						if entry.remaining == 0 then break end
					end
				end
			end
		end
	end
	for _, entry in ipairs(overlaps) do
		local remaining, index = entry.remaining, entry.index
		if remaining < entry.quantity then
			if not filtered then
				filtered = {}
				for key, existing in pairs(mail) do filtered[key] = existing end
			end
			if remaining == 0 then filtered[index] = nil
			else
				local copy = {}
				for key, value in pairs(entry.row) do copy[key] = value end
				copy.itemCount, copy.count = remaining, remaining
				filtered[index] = copy
			end
		end
	end
	return filtered or mail
end

Flux.Mail.Inbox.RegisterMailboxEvents(function()
	if not mailboxOpen then
		mailboxOpen, inboxReported, matchedEnvelopes = true, false, nil
	end
	WatchSendButton()
	WatchInbox()
end, function()
	mailboxOpen, inboxReported, prepared, matchedEnvelopes = nil, nil, nil, nil
	if manualTake and not manualTake.inboxChanged then ClearManualTake() end
	WatchInbox()
end)
Flux.Events.Register("MAIL_INBOX_UPDATE", function()
	inboxReported = mailboxOpen
	if mailboxOpen then WatchInbox() end
end)
if hooksecurefunc then
	if type(TakeInboxItem) == "function" then hooksecurefunc("TakeInboxItem", ObserveManualTake) end
	if type(AutoLootMailItem) == "function" then
		hooksecurefunc("AutoLootMailItem", function(index) ObserveManualTake(index) end)
	end
end
Flux.Events.Register("MAIL_FAILED", function()
	if manualTake then ClearManualTake() end
end)
