local _, ns = ...
local Flux = ns.Flux
local Inv = Flux.Inventory
local Ledger, Store = Inv.Ledger, Inv.Store
local Pending = {}
Inv.PendingGold = Pending

local DELIVERY = 3600
local MAIL_LIFETIME = 30 * 86400
local WOW_TOKEN_ITEM_ID = 122270
local MATCH_WINDOW = 90 -- invoice clock is only precise to a minute
local DAY = 86400
local SLICE_SIZE = 24
local SLICE_MS = 1
local mailboxOpen, auctionOpen, started, usingLegacy, tooltipReadOwned
local mailTimer, scanFrame, mailScan, ownedScan
local submittedGold, preparedGold, collectingGold, observedMoneySlots, mailboxWallet
local QueueMail
local SEND_CONFIRMATION_WINDOW = 30

local function Readable(value, kind)
	return type(value) == kind and not (issecretvalue and issecretvalue(value))
end

local function Number(value)
	return Readable(value, "number") and value >= 0 and value < math.huge
end

local function Positive(value)
	return Number(value) and value > 0
end

local function MailCopper(value)
	if issecretvalue and issecretvalue(value) then return end
	if value == nil then return 0 end
	if Number(value) then return value end
end

local function Now()
	local server = GetServerTime and GetServerTime()
	return Positive(server) and server or time()
end

local function Name(value)
	if Readable(value, "string") and value ~= "" then
		return (value:match("|h%[(.-)%]|h") or value):lower()
	end
end

local function CurrentIdentity()
	local key, name, realm = Store.GetCharacterFullName()
	return Ledger.GetCharacterIdentity(key, { character = name, realmNormalized = realm })
end

-- This cash ledger is owned by FluxUI in both inventory modes. Syndicator's
-- item and wallet records keep their own ownership and can change aliases.
local function Character(id, create)
	if not id then return end
	local root = _G.FluxUIGoldLedger
	if type(root) ~= "table" then
		if not create then return end
		root = {}
		_G.FluxUIGoldLedger = root
	end
	local all = root.pendingMoney
	if not all then
		if not create then return end
		all = {}
		root.pendingMoney = all
	end
	if not all[id] and create then all[id] = { sales = {} } end
	return all[id]
end

local function ObservedCash(char, now, collected)
	local amount, deadline = 0
	for _, row in ipairs(char and char.mail or {}) do
		if row ~= collected and row.expires > now then
			amount = amount + row.copper
			deadline = math.min(deadline or row.expires, row.expires)
		end
	end
	return amount, deadline, amount > 0 and char.partial or nil
end

local function Classify(char, now)
	local observed, observedDeadline, mailEstimate = ObservedCash(char, now)
	local mail, incoming, nextAt, incomingEstimate = observed, 0, observedDeadline
	local function Deadline(at)
		if not nextAt or at < nextAt then nextAt = at end
	end
	local function AddSale(row)
		if not row.copper or row.expires <= now then return end
		if row.due > now or char.inboxCheckedAt and char.inboxCheckedAt >= row.due then
			incoming = incoming + row.copper
			incomingEstimate = incomingEstimate or row.estimate
			Deadline(row.due > now and row.due or row.expires)
		else
			mail = mail + row.copper
			mailEstimate = mailEstimate or row.estimate
			Deadline(row.expires)
		end
	end
	if char then
		for _, row in ipairs(char.invoices or {}) do AddSale(row) end
		for _, row in pairs(char.sales) do AddSale(row) end
	end
	return mail, incoming, nextAt, mailEstimate, incomingEstimate, observed, observedDeadline
end

function Pending.Get(id)
	local char = Character(id)
	if not char then return 0, 0 end
	return Classify(char, Now())
end
Inv.GetCharacterPendingMoney = Pending.Get

local function Publish()
	if Inv.Notify then Inv.Notify({ pendingGold = true, tier = "light" }) end
end

local function Transfers(owner, create)
	if not owner then return end
	local root = _G.FluxUIGoldLedger
	if type(root) ~= "table" then
		if not create then return end
		root = {}
		_G.FluxUIGoldLedger = root
	end
	local all = root.goldTransfers
	if not all then
		if not create then return end
		all = {}
		root.goldTransfers = all
	end
	if not all[owner] and create then all[owner] = {} end
	return all[owner]
end

local function MailName(value)
	if not Readable(value, "string") or value == "" then return end
	return value:lower():gsub("%s+", "")
end

local function WalletCheckpoints(create, field)
	local root = _G.FluxUIGoldLedger
	if type(root) ~= "table" then
		if not create then return end
		root = {}
		_G.FluxUIGoldLedger = root
	end
	field = field or "goldWallets"
	if create and not root[field] then root[field] = {} end
	return root[field]
end

function Pending.NoteProviderWallet(money)
	if not Number(money) then return end
	local account = Flux.AccountInventory
	local owner = account and account.GetCurrentCharacterID and account.GetCurrentCharacterID()
	if not owner then return end
	local observations = WalletCheckpoints(false, "goldProviderWallets")
	local known = observations and observations[owner]
	if known and known.money == money then return end
	local live = Ledger.ReadCurrentMoney()
	if not Number(live) or live ~= money then return end
	local wallets = WalletCheckpoints()
	local debit = wallets and wallets[owner]
	local now = Now()
	if debit and debit.waiting and live > debit.after and now <= debit.confirmed + SEND_CONFIRMATION_WINDOW then return end
	observations = WalletCheckpoints(true, "goldProviderWallets")
	if observations then observations[owner] = {money = live, at = now} end
end

-- A confirmed send can arrive before PLAYER_MONEY or the provider's cache write.
-- Keep the transfer's debit visible until the corresponding wallet takes over.
function Pending.GetDisplayWallet(owner, money, live, observedAt)
	local wallets = WalletCheckpoints()
	local row = owner and wallets and wallets[owner]
	if not row or not Number(money) or row.expires <= Now() then return money end
	if not live and not Number(observedAt) then
		local observations = WalletCheckpoints(false, "goldProviderWallets")
		local known = observations and observations[owner]
		if known and known.money == money then observedAt = known.at end
	end
	if live then
		if row.waiting then return math.min(money, row.after) end
	elseif Number(observedAt) and observedAt < row.confirmed then
		return row.after
	elseif (not Number(observedAt) or observedAt <= row.confirmed)
		and (money == row.before or money == row.cached) then
		return math.min(money, row.after)
	end
	return money
end

local function ObserveWallet()
	local account, wallets = Flux.AccountInventory, WalletCheckpoints()
	local owner = account and account.GetCurrentCharacterID and account.GetCurrentCharacterID()
	local row = owner and wallets and wallets[owner]
	if not row then return end
	local wallet = Ledger.ReadCurrentMoney()
	if not Number(wallet) then return end
	if row.expires <= Now() then
		wallets[owner] = nil
	elseif row.waiting and wallet > row.after and Now() <= row.confirmed + SEND_CONFIRMATION_WINDOW then
		return
	elseif row.waiting or wallet ~= row.after then
		row.waiting, row.after = nil, wallet
		Publish()
	end
end

local function GoldRecipient(address)
	local account = Flux.AccountInventory
	return account and account.ResolveGoldMailRecipient and account.ResolveGoldMailRecipient(address)
end

local function ReadGoldDraft()
	return GetSendMailMoney and GetSendMailMoney(), GetSendMailCOD and GetSendMailCOD()
end

local function CaptureGoldSend(recipient, subject, copper, beforeClick)
	local account = Flux.AccountInventory
	local _, name, realm = Store.GetCharacterFullName()
	local sender = MailName(name)
	if not sender then return end
	local now = Now()
	local senderOwner = account.GetCurrentCharacterID and account.GetCurrentCharacterID()
	local wallet = Ledger.ReadCurrentMoney()
	local record = Store.GetCurrentCharacter and Store.GetCurrentCharacter()
	local cached = record and record.money
	local live = Number(wallet)
	if not live then wallet = cached end
	local price = GetSendMailPrice and GetSendMailPrice()
	local charge = copper + (Number(price) and price or 0)
	local before = Pending.GetDisplayWallet(senderOwner, wallet, live, record and record.goldSeenAt)
	-- A send hook can see the debit before its confirmation. For consecutive
	-- sends the recent checkpoint is stronger evidence than the provider cache.
	if not beforeClick then
		local wallets = WalletCheckpoints()
		local checkpoint = senderOwner and wallets and wallets[senderOwner]
		local baseline = cached
		if checkpoint and checkpoint.expires > now then
			baseline = now - checkpoint.confirmed <= SEND_CONFIRMATION_WINDOW and checkpoint.after or nil
		end
		if Number(before) and Number(baseline) and baseline - before == charge then before = baseline end
	end
	return {owner = recipient.id, sender = sender, realm = MailName(realm), subject = subject,
		copper = copper, expires = now + MAIL_LIFETIME, sent = now, senderOwner = senderOwner,
		before = Number(before) and before >= charge and before or nil, charge = charge,
		cached = Number(cached) and cached or nil}
end

function Pending.PrepareGoldSend(address, subject)
	preparedGold = nil
	local copper, cod = ReadGoldDraft()
	if not Positive(copper) or copper % 1 ~= 0 or not Number(cod) or cod ~= 0
		or not Readable(subject, "string") then return end
	local recipient = GoldRecipient(address)
	if recipient then preparedGold = CaptureGoldSend(recipient, subject, copper, true) end
end

function Pending.ObserveGoldSend(address, subject)
	local prepared = preparedGold
	preparedGold, submittedGold = nil, nil
	local copper, cod = ReadGoldDraft()
	if not Number(copper) or copper % 1 ~= 0 or not Number(cod) or cod ~= 0
		or not Readable(subject, "string") or copper == 0 and not prepared then return end
	local recipient = GoldRecipient(address)
	if not recipient then return end
	if prepared and prepared.owner == recipient.id and prepared.subject == subject
		and (copper == 0 or copper == prepared.copper) and Now() - prepared.sent <= 5 then
		submittedGold = prepared
	elseif copper > 0 then
		submittedGold = CaptureGoldSend(recipient, subject, copper)
	end
end

function Pending.ConfirmGoldSend(success)
	local transfer = submittedGold
	submittedGold, preparedGold = nil, nil
	if not success or not transfer or Now() - transfer.sent > SEND_CONFIRMATION_WINDOW then return end
	local rows = Transfers(transfer.owner, true)
	if not rows then return end
	if transfer.senderOwner and transfer.before then
		local wallet = Ledger.ReadCurrentMoney()
		local expected = transfer.before - transfer.charge
		local observed = Number(wallet) and wallet <= expected
		local wallets = WalletCheckpoints(true)
		wallets[transfer.senderOwner] = {before = transfer.before, cached = transfer.cached,
			after = observed and wallet or expected, waiting = not observed,
			confirmed = Now(), expires = transfer.expires}
	end
	for i = #rows, 1, -1 do if rows[i].expires <= transfer.sent then table.remove(rows, i) end end
	transfer.owner, transfer.senderOwner, transfer.before, transfer.cached, transfer.charge = nil, nil, nil, nil, nil
	rows[#rows + 1] = transfer
	Publish()
end

function Pending.GetTransferredGold(owner, observedOnly)
	local rows = Transfers(owner)
	if not rows or #rows == 0 then return 0 end
	local now, total, transit, deadline = Now(), 0, 0, nil
	local collecting = collectingGold
	local wallet = collecting and collecting.owner == owner and now - collecting.at <= SEND_CONFIRMATION_WINDOW
		and Ledger.ReadCurrentMoney()
	local inWallet = Number(wallet) and wallet >= collecting.wallet + collecting.mail.copper
	for _, row in ipairs(rows) do
		if not row.collected and (not observedOnly or row.observed) and row.expires > now
			and not (inWallet and collecting.row == row) then
			total = total + row.copper
			if not row.observed then transit = transit + row.copper end
			deadline = math.min(deadline or row.expires, row.expires)
		end
	end
	return total, deadline, transit
end

function Pending.GetObservedGold(owner, id)
	local transferred, transferDeadline = Pending.GetTransferredGold(owner, true)
	if not id then return transferred, transferDeadline end
	local now, collection = Now(), collectingGold
	local wallet = collection and collection.id == id and not collection.row
		and now - collection.at <= SEND_CONFIRMATION_WINDOW and Ledger.ReadCurrentMoney()
	local collected = Number(wallet) and wallet >= collection.wallet + collection.mail.copper and collection.observed
	local mail, deadline, estimate = ObservedCash(Character(id), now, collected)
	if transferDeadline then deadline = math.min(deadline or transferDeadline, transferDeadline) end
	return transferred + mail, deadline, estimate
end

local function SameSender(from, row)
	if not from then return false end
	if from == row.sender or row.realm and from == row.sender .. "-" .. row.realm then return true end
	-- Forever provider keys store surnames with a hyphen, while inbox names can use a space.
	local folded = from:gsub("-", "")
	local sender = row.sender:gsub("-", "")
	return folded == sender or row.realm and folded == sender .. row.realm:gsub("-", "")
end

local function ReceiptDistance(row, mail)
	if mail.copper ~= row.copper or mail.subject ~= row.subject or not SameSender(mail.sender, row) then return end
	local delta = math.abs(mail.expires - row.expires)
	if delta <= (row.observed and MATCH_WINDOW or DELIVERY + MATCH_WINDOW) then return delta end
end

local function SameCashMail(left, right)
	return left and right and left.copper == right.copper and left.sender == right.sender
		and left.subject == right.subject and math.abs(left.expires - right.expires) <= MATCH_WINDOW
end

local function ReconcileTransfers(job)
	local rows = Transfers(job.exchangeOwner)
	if not rows or #rows == 0 then return end
	local used, changed = {}, false
	local client = Flux.Client
	-- Forever gold mail between the qualified alts arrives promptly. Give
	-- the inbox time to settle, then let its complete result clear old credits.
	local arrivalGrace = client and (client.isForever or client.isCamelot) and MATCH_WINDOW or DELIVERY + MATCH_WINDOW
	-- Prefer a previously matched envelope over a new send with identical contents.
	for pass = 1, 3 do
		for i = 1, #rows do
			local row = rows[i]
			local rank = row and (row.collected and 3 or row.observed and 1 or 2)
			if rank == pass then
				local closest, distance
				if not row.collected or row.collected + SEND_CONFIRMATION_WINDOW >= job.now then
					for _, mail in ipairs(job.mail) do
						local delta = not used[mail] and ReceiptDistance(row, mail)
						if delta and (not distance or delta < distance) then closest, distance = mail, delta end
					end
				end
				if closest then
					used[closest] = true
					if not row.observed or math.abs(row.expires - closest.expires) > 2 then changed = true end
					row.observed, row.expires = true, closest.expires
				elseif row.collected and (not job.partial or row.collected + SEND_CONFIRMATION_WINDOW < job.now)
					or row.expires <= job.now or not job.partial
					and (row.observed or job.now >= row.sent + arrivalGrace) then
					rows[i] = false
					changed = true
				end
			end
		end
	end
	for i = #job.mail, 1, -1 do if used[job.mail[i]] then table.remove(job.mail, i) end end
	for i = #rows, 1, -1 do if not rows[i] then table.remove(rows, i) end end
	return changed
end

local function CashMail(sender, subject, copper, cod, days, now)
	if not Positive(copper) or not Number(cod) or cod ~= 0 or not Positive(days) then return end
	return {sender = MailName(sender), subject = Readable(subject, "string") and subject or nil,
		copper = copper, expires = now + math.floor(days * DAY)}
end

local function ReadCashMail(index, now)
	local _, _, sender, subject, copper, cod, days = GetInboxHeaderInfo(index)
	copper, cod = MailCopper(copper), MailCopper(cod)
	return CashMail(sender, subject, copper, cod, days, now), copper ~= nil and cod ~= nil and Readable(days, "number")
end

local function TrackGoldCollection(index)
	if not mailboxOpen or not Positive(index) then return end
	local now = Now()
	if collectingGold and now - collectingGold.at <= SEND_CONFIRMATION_WINDOW then return end
	local account = Flux.AccountInventory
	local owner = account and account.GetCurrentCharacterID and account.GetCurrentCharacterID()
	local rows = Transfers(owner)
	local visible = ReadCashMail(index, now)
	local cached = observedMoneySlots and observedMoneySlots[index]
	local wallet = Ledger.ReadCurrentMoney()
	if not Number(wallet) then return end
	local mail = visible
	local cleared
	if cached and Number(mailboxWallet) and wallet - mailboxWallet == cached.copper then
		-- A post-hook can run after the header and wallet have already changed.
		mail, wallet, cleared = cached, mailboxWallet, not SameCashMail(cached, visible)
	end
	if not mail then return end
	local _, total = GetInboxNumItems()
	local match, distance
	for _, row in ipairs(rows or {}) do
		local delta = not row.collected and ReceiptDistance(row, mail)
		if delta and (not distance or delta < distance) then match, distance = row, delta end
	end
	local id = CurrentIdentity()
	local observed
	if not match then
		local char = Character(id)
		for _, row in ipairs(char and char.mail or {}) do
			if row == cached then
				if SameCashMail(row, mail) then observed = row; break end
			elseif not observed and SameCashMail(row, mail) then
				observed = row
			end
		end
	end
	collectingGold = {row = match, owner = owner, id = id, mail = mail, observed = observed,
		index = index, inboxTotal = Number(total) and total or nil, wallet = wallet, at = now, cleared = cleared}
end

local function SettleGoldCollection()
	local pending = collectingGold
	if not pending then return end
	if Now() - pending.at > SEND_CONFIRMATION_WINDOW then collectingGold = nil; return end
	local wallet = Ledger.ReadCurrentMoney()
	if not Number(wallet) or wallet < pending.wallet + pending.mail.copper then return end
	if not pending.confirmed and not (pending.cleared and wallet == pending.wallet + pending.mail.copper) then return end
	collectingGold = nil
	if observedMoneySlots then observedMoneySlots[pending.index] = nil end
	if pending.row then
		-- Keep the collected identity long enough to absorb a late copy of
		-- the inbox header. Remaining transfers get first claim on duplicates.
		pending.row.collected = Now()
	else
		local char = Character(pending.id, true)
		local index
		for i, mail in ipairs(char and char.mail or {}) do
			if pending.observed == mail then index = i; break end
		end
		if index then table.remove(char.mail, index) end
		if char and pending.inboxTotal and not pending.cleared then
			local receipts = char.recentCashTakes or {}
			char.recentCashTakes = receipts
			receipts[pending.index] = {mail = pending.mail, total = pending.inboxTotal,
				expires = Now() + SEND_CONFIRMATION_WINDOW}
		end
		if mailboxOpen and SameCashMail(pending.mail, ReadCashMail(pending.index, Now())) then
			-- A successful native take can leave the old header readable until
			-- the next inbox update. Keep that stale scan from restoring cash.
			mailScan = nil
			if mailTimer then mailTimer:Cancel(); mailTimer = nil end
		end
	end
	local storage = Flux.MailStorage
	if storage and storage.ConfirmRelayPostageReceipt then
		storage.ConfirmRelayPostageReceipt(pending.mail.subject, pending.mail.copper, pending.mail.sender)
	end
	Publish()
end

local function Estimate(gross)
	-- The native owned list has no returned deposit or consignment. The
	-- invoice supplies both; before then the standard owner cut is provisional.
	return Positive(gross) and (gross - math.floor(gross / 20)) or nil
end

local function NewSale(name, quantity, gross, due, estimatedDue)
	return { name = name, quantity = quantity, copper = Estimate(gross),
		gross = Positive(gross) and gross or nil, estimatedDue = estimatedDue,
		due = due, expires = due + MAIL_LIFETIME, estimate = true }
end

local function TrimSales(sales, now)
	for id, row in pairs(sales) do
		if row.expires <= now or (not row.copper and row.due + MATCH_WINDOW < now) then
			sales[id] = nil
		end
	end
end

local function MakeSale(char, id, name, quantity, gross, due, now, estimatedDue, ownerScan)
	-- Owner scans use a fixed clock, and newly observed sales cannot expire
	-- within that snapshot. Direct notices still prune against their own time.
	if not ownerScan or not ownerScan.salesTrimmed then
		TrimSales(char.sales, now)
		if ownerScan then ownerScan.salesTrimmed = true end
	end
	if char.sales[id] then return false end
	char.sales[id] = NewSale(name, quantity, gross, due, estimatedDue)
	return true, char.sales[id].copper ~= nil
end

local function OwnedStatus()
	return Enum and Enum.AuctionStatus
end

local function ListingName(info)
	local name = Name(info.itemLink)
	if name then return name end
	local get = C_AuctionHouse and C_AuctionHouse.GetItemKeyInfo
	local key = info.itemKey
	local details = get and Readable(key, "table") and get(key)
	if Readable(details, "table") then return Name(details.itemName) end
end

local function WithinEstimatedDelivery(estimatedDue, invoiceDue)
	return invoiceDue and invoiceDue >= estimatedDue - DELIVERY - MATCH_WINDOW
		and invoiceDue <= estimatedDue + MATCH_WINDOW
end

local function ReconcileOwnedInvoice(char, id, name, quantity, due, gross, estimatedDue, signature, bid)
	if not name then return end
	local match, distance
	for _, row in ipairs(char.invoices or {}) do
		if row.auctionID == id then return true end
		if not row.auctionID and row.name == name and (not quantity or not row.quantity or row.quantity == quantity) then
			local delta = math.abs(row.due - due)
			local matchingPrice = Positive(row.gross) and (row.gross == gross or row.gross == bid)
			local compatiblePrice = matchingPrice or not (Positive(row.gross) and Positive(gross))
			local withinEstimate = estimatedDue and matchingPrice and WithinEstimatedDelivery(due, row.due)
			if compatiblePrice and (delta <= MATCH_WINDOW or withinEstimate) and (not distance or delta < distance) then
				match, distance = row, delta
			end
		end
	end
	if match then
		match.auctionID = id
		char.settled = char.settled or {}
		char.settled[id] = match.due + DELIVERY
		if signature and type(id) == "number" then
			char.settledSignatures = char.settledSignatures or {}
			char.settledSignatures[id] = signature
		end
		return true
	end
end

local function NativeAuctionID(id)
	if Readable(id, "number") and id ~= 0 and id > -math.huge and id < math.huge then return id end
end

local function Settled(char, key, now)
	local expiry = char.settled and char.settled[key]
	return expiry and expiry > now
end

local function EnrichesOwnerRow(prior, item, quantity, gross, bid)
	if not prior or not prior.signature or prior.observedItem == nil then return false end
	if prior.observedItem ~= "" and prior.observedItem ~= item then return false end
	if prior.quantity and prior.quantity ~= quantity then return false end
	return prior.gross == gross or (bid and prior.gross == bid and prior.bid == bid)
end

local function OwnedSaleKey(char, baseID, info, name, quantity, gross, bid, now, seen)
	local itemKey = info.itemKey
	local item = Readable(itemKey, "table") and Positive(itemKey.itemID) and itemKey.itemID or name or ""
	local signature = string.format("%.17g:%q:%s:%s", baseID or 0, tostring(item), tostring(quantity or 0), tostring(gross or 0))
	local occurrence = (seen[signature] or 0) + 1
	seen[signature] = occurrence
	local key = "owner:" .. signature .. ":" .. occurrence
	-- An existing observation keeps its identity when native rows reorder.
	if char.sales[key] or Settled(char, key, now) then return key, signature, item end
	if baseID and occurrence == 1 and not seen[baseID] then
		local prior = char.sales[baseID]
		local priorSignature = prior and prior.signature
			or Settled(char, baseID, now) and char.settledSignatures and char.settledSignatures[baseID]
		if not priorSignature or priorSignature == signature or EnrichesOwnerRow(prior, item, quantity, gross, bid) then
			seen[baseID] = true
			return baseID, signature, item
		end
	end
	return key, signature, item
end

local function CaptureOwned(info, char, now, seen, ownerScan)
	local status = OwnedStatus()
	if not status or not Readable(info, "table") or not Number(info.status) then return end
	local id = NativeAuctionID(info.auctionID)
	if status.Active ~= nil and info.status == status.Active then
		-- Active commodity lots can be partially filled. Cache only a price
		-- for a single unit. Sold rows still cover multi-unit proceeds.
		if not id or not Positive(info.quantity) or info.quantity ~= 1 or not Positive(info.buyoutAmount) then return end
		local gross = info.buyoutAmount
		local endsAt = Positive(info.timeLeftSeconds) and now + info.timeLeftSeconds or nil
		local active = char.active or {}
		char.active = active
		active[id] = { name = Name(info.itemLink), quantity = info.quantity, gross = gross,
			fixedPrice = Number(info.minBid) and info.minBid == gross,
			endsAt = endsAt, expires = (endsAt or now + 2 * DAY) + MATCH_WINDOW }
	elseif status.Sold ~= nil and info.status == status.Sold then
		local itemKey = info.itemKey
		if Readable(itemKey, "table") and Number(itemKey.itemID) and itemKey.itemID == WOW_TOKEN_ITEM_ID then return end
		local remaining = info.timeLeftSeconds
		local nativeDue = Positive(remaining) and remaining <= DELIVERY and now + remaining or nil
		local bid = Positive(info.bidAmount) and info.bidAmount or nil
		-- Use each sold row's total price, using the same buyout/bid priority as the native-price summary.
		local gross = Positive(info.buyoutAmount) and info.buyoutAmount or bid
		if not gross then return end
		local quantity = Positive(info.quantity) and info.quantity or nil
		local primary = id and char.sales[id]
		local name = Name(info.itemLink) or primary and primary.name or ListingName(info)
		local signature, observedItem
		id, signature, observedItem = OwnedSaleKey(char, id, info, name, quantity, gross, bid, now, seen)
		if Settled(char, id, now) then return end
		local existing = char.sales[id]
		-- A priced Sold row is usable even if the native countdown is absent.
		-- Anchor its fallback once so owner updates and reloads never restart it.
		local due = nativeDue or existing and existing.due or now + DELIVERY
		if existing then
			local copper = Estimate(gross)
			local changed = (copper and existing.copper ~= copper)
				or nativeDue and (existing.estimatedDue or math.abs(existing.due - due) > 2)
			existing.copper, existing.gross, existing.bid = copper, gross, bid
			existing.name, existing.quantity = name, quantity or existing.quantity
			existing.signature, existing.observedItem = signature, observedItem
			if changed then
				existing.due, existing.expires = due, due + MAIL_LIFETIME
				if nativeDue then existing.estimatedDue = nil end
				return existing.copper ~= nil
			end
		elseif not ReconcileOwnedInvoice(char, id, name, quantity, due, gross, not nativeDue, signature, bid) then
			local new, changed = MakeSale(char, id, name, quantity, gross, due, now, not nativeDue, ownerScan)
			if new then
				local sale = char.sales[id]
				sale.signature, sale.observedItem, sale.bid = signature, observedItem, bid
			end
			return changed
		end
	end
end

function Pending.CaptureOwned(info)
	local char = Character(CurrentIdentity(), true)
	if char and CaptureOwned(info, char, Now(), {}) then Publish() end
end

-- FluxLogistics' character-local cache can supply a known single-lot price
-- when it observed the listing before FluxUI did. Read it on a sale only.
local function CompanionListing(id, name, now)
	local listings = _G.FluxLogisticsAuctionSalesDB
	if type(listings) ~= "table" then return end
	local match
	for _, row in ipairs(listings) do
		if type(row) == "table" and Positive(row.expires) and row.expires >= now
			and (id and row.auctionID == id or not id and name and name == Name(row.name)) then
			if not id and match then return end
			match = row
			if id then break end
		end
	end
	return match
end

function Pending.RecordSale(id, item)
	if not NativeAuctionID(id) or id % 1 ~= 0 then return false end
	local char = Character(CurrentIdentity(), true)
	if not char then return false end
	local now, name = Now(), Name(item)
	if char.settled and char.settled[id] and char.settled[id] > now then return false end
	if char.sales[id] then return false end
	local listing = char.active and char.active[id]
	if listing and listing.expires < now then listing = nil end
	-- A single auction sold well before its observed expiry at its buyout.
	-- Near expiry use only a fixed price or a confirmed native sold row.
	local gross = listing and (listing.fixedPrice or listing.endsAt and listing.endsAt > now + MATCH_WINDOW)
		and listing.gross
	local other = not gross and CompanionListing(id, name, now)
	if not gross and other and not other.partial and not other.ceiling then gross = other.gross end
	local due = now + DELIVERY
	name = name or listing and listing.name or other and Name(other.name)
	local quantity = gross and (listing and listing.quantity or other and other.quantity)
	if ReconcileOwnedInvoice(char, id, name, quantity, due, gross, true) then return false end
	local new, changed = MakeSale(char, id, name, quantity, gross, due, now, true)
	if changed then Publish() end
	return new
end

local function Claim(rows, used, name, quantity, due, copper)
	local id, best, distance
	for key, row in pairs(rows or {}) do
		if not used[key] and name and row.name == name and (not quantity or not row.quantity or quantity == row.quantity)
			and (not copper or row.copper == copper) then
			local difference = due and math.abs(row.due - due) or 0
			if difference <= MATCH_WINDOW and (not best or difference < distance
				or difference == distance and (row.due < best.due or row.due == best.due and tostring(key) < tostring(id))) then
				id, best, distance = key, row, difference
			end
		end
	end
	if best then used[id] = true end
	return best, id
end

local function ClaimSale(sales, used, invoice)
	local sale, id = Claim(sales, used, invoice.name, invoice.quantity, invoice.due)
	if sale or not invoice.name or not Positive(invoice.gross) then return sale, id end
	-- An invoice may supply a much earlier deadline than the first observation.
	-- Only widen time matching when the confirmed sale price also agrees.
	for key, row in pairs(sales) do
		if not used[key] and row.estimatedDue and (row.gross == invoice.gross or row.bid == invoice.gross)
			and row.name == invoice.name
			and (not invoice.quantity or not row.quantity or invoice.quantity == row.quantity)
			and WithinEstimatedDelivery(row.due, invoice.due)
			and (not sale or row.due < sale.due or row.due == sale.due and tostring(key) < tostring(id)) then
			sale, id = row, key
		end
	end
	if sale then used[id] = true end
	return sale, id
end

local function InvoiceDue(hour, minute, now)
	if not Number(hour) or hour >= 24 or not Number(minute) or minute >= 60 or not GetGameTime then return end
	local currentHour, currentMinute = GetGameTime()
	if not Number(currentHour) or not Number(currentMinute) then return end
	local remaining = (hour * 60 + minute - (currentHour * 60 + currentMinute)) % 1440
	if remaining <= 60 then return now + remaining * 60 end
end

local function ReadMail(index, job)
	local _, _, sender, subject, copper, cod, days = GetInboxHeaderInfo(index)
	copper, cod = MailCopper(copper), MailCopper(cod)
	if not Readable(days, "number") or days ~= days or days >= math.huge
		or copper == nil or cod == nil then return false end
	if days <= 0 then return true end
	local expires = job.now + math.floor(days * DAY)
	local mail = CashMail(sender, subject, copper, cod, days, job.now)
	if mail then
		job.moneySlots[index] = mail
		job.mail[#job.mail + 1] = mail
	end
	if not GetInboxInvoiceInfo then return true end
	local kind, item, _, bid, _, deposit, cut, _, hour, minute, quantity = GetInboxInvoiceInfo(index)
	if not Readable(kind, "string") then return true end
	local name = Name(item)
	quantity = Positive(quantity) and quantity or nil
	if kind == "seller_temp_invoice" and Number(bid) and Number(deposit) and Number(cut) and bid + deposit > cut then
		job.invoices[#job.invoices + 1] = { name = name, quantity = quantity, copper = bid + deposit - cut, gross = bid,
			due = InvoiceDue(hour, minute, job.now) }
	elseif kind == "seller" and copper > 0 and cod == 0 then
		job.deliveries[#job.deliveries + 1] = { name = name, quantity = quantity, copper = copper,
			gross = Positive(bid) and bid or nil, due = expires - MAIL_LIFETIME }
	end
	return true
end

local function IsOwnedSaleKey(id)
	return type(id) == "number" or type(id) == "string" and id:sub(1, 6) == "owner:"
end

local function HideRecentlyCollectedCash(job, char)
	local receipts = char.recentCashTakes
	if not receipts then return end
	local hidden
	for index, receipt in pairs(receipts) do
		local live = job.moneySlots[index]
		if receipt.expires <= job.now or job.total ~= receipt.total
			or index <= job.count and not SameCashMail(receipt.mail, live) then
			receipts[index] = nil
		elseif live then
			hidden = hidden or {}
			hidden[live], job.moneySlots[index] = true, nil
		end
	end
	if not next(receipts) then char.recentCashTakes = nil end
	if hidden then
		for i = #job.mail, 1, -1 do
			if hidden[job.mail[i]] then table.remove(job.mail, i) end
		end
	end
end

local function PreserveUnseenCash(job, previous, collecting)
	local claimed = {}
	for _, old in ipairs(previous or {}) do
		if old.expires > job.now then
			local matched
			if old ~= collecting then
				for index, live in pairs(job.moneySlots) do
					if not claimed[index] and SameCashMail(old, live) then
						claimed[index], matched = true, true
						break
					end
				end
			end
			if not matched then job.mail[#job.mail + 1] = old end
		end
	end
end

local function CompleteMail(job)
	local char = Character(job.id, true)
	if not char then return end
	HideRecentlyCollectedCash(job, char)
	observedMoneySlots = job.moneySlots
	local mailBefore, incomingBefore, deadlineBefore, mailEstimateBefore, incomingEstimateBefore,
		observedBefore, observedDeadlineBefore = Classify(char, job.now)
	local changedTransfer = ReconcileTransfers(job)
	local collection = collectingGold
	local collecting
	if collection and collection.id == job.id and collection.observed then
		-- An unchanged native page can be rescanned between the wallet and
		-- mailbox events. Preserve the observed slot across that refresh.
		local slot = job.moneySlots[collection.index]
		if not collection.cleared and (job.partial or job.total == collection.inboxTotal)
			and SameCashMail(slot, collection.mail) then
			collection.observed = slot
		elseif job.partial then
			-- A partial page can lose the taken slot before the wallet updates.
			collecting = collection.observed
		else
			collection.observed = nil
		end
	end
	if job.partial then PreserveUnseenCash(job, char.mail, collecting) end
	local used, prior = {}, {}
	for _, invoice in ipairs(job.invoices) do
		local old = Claim(char.invoices, prior, invoice.name, invoice.quantity, invoice.due, invoice.copper)
		local sale, id = ClaimSale(char.sales, used, invoice)
		invoice.auctionID = old and old.auctionID or IsOwnedSaleKey(id) and id or nil
		invoice.due = old and old.due or sale and not sale.estimatedDue and sale.due
			or invoice.due or sale and sale.due or job.now + DELIVERY
		invoice.expires = invoice.due + MAIL_LIFETIME
	end
	for _, delivery in ipairs(job.deliveries) do
		ClaimSale(char.sales, used, delivery)
		Claim(char.invoices, prior, delivery.name, delivery.quantity, delivery.due, delivery.copper)
	end
	if job.partial then
		for i, old in ipairs(char.invoices or {}) do
			if not prior[i] and old.expires > job.now then job.invoices[#job.invoices + 1] = old end
		end
	end
	-- Keep unmatched recent sales while the server is still delivering them.
	-- A complete, later inbox supersedes a forecast past its delivery window.
	TrimSales(char.sales, job.now)
	local settled = char.settled or {}
	char.settled = settled
	for id, expiry in pairs(settled) do
		if expiry <= job.now then
			settled[id] = nil
			if char.settledSignatures then char.settledSignatures[id] = nil end
		end
	end
	for id, row in pairs(char.sales) do
		if used[id] or (not job.partial and row.due + MATCH_WINDOW < job.now) then
			if IsOwnedSaleKey(id) then
				settled[id] = row.due + DELIVERY
				if row.signature and type(id) == "number" then
					char.settledSignatures = char.settledSignatures or {}
					char.settledSignatures[id] = row.signature
				end
			end
			char.sales[id] = nil
		end
	end
	char.mail, char.invoices, char.partial = job.mail, job.invoices, job.partial
	if not job.partial then char.inboxCheckedAt = job.now end
	local mail, incoming, deadline, mailEstimate, incomingEstimate, observed, observedDeadline = Classify(char, job.now)
	if changedTransfer or mail ~= mailBefore or incoming ~= incomingBefore or deadline ~= deadlineBefore
		or mailEstimate ~= mailEstimateBefore or incomingEstimate ~= incomingEstimateBefore
		or observed ~= observedBefore or observedDeadline ~= observedDeadlineBefore then Publish() end
end

local function ReadLegacy(job)
	local index = job.index
	local name, _, quantity, _, _, _, _, minBid, _, buyout, bid, _, _, _, _, status = GetAuctionItemInfo("owner", index)
	name = Name(name)
	if not name or not Positive(quantity) then return end
	if Readable(status, "number") and status == 1 then
		local seconds = GetAuctionItemTimeLeft and GetAuctionItemTimeLeft("owner", index)
		if Positive(seconds) and seconds <= DELIVERY and Positive(bid) then
			job.sold[#job.sold + 1] = { name = name, quantity = quantity, gross = bid, due = job.now + seconds }
		end
	elseif Number(status) and status == 0 then
		local row = job.active[name]
		local gross = Positive(buyout) and Number(minBid) and minBid == buyout and buyout or nil
		job.active[name] = row == nil and { quantity = quantity, gross = gross, expires = job.now + 2 * DAY } or false
	end
end

local function CompleteLegacy(job)
	local char = Character(job.id, true)
	if not char then return end
	if not job.partial then char.legacyActive = job.active end
	local used = {}
	local changed
	for _, row in ipairs(job.sold) do
		local sale, id = Claim(char.sales, used, row.name, row.quantity, row.due)
		-- If the mailbox already supplied an exact pending invoice, avoid
		-- reconstructing the same legacy sale from a subsequent owner result.
		local invoice = Claim(char.invoices, job.claimedInvoices, row.name, row.quantity, row.due)
		if not invoice then
			local copper = Estimate(row.gross)
			if not sale then
				char.serial = (char.serial or 0) + 1
				id = "legacy:" .. char.serial
				char.sales[id] = NewSale(row.name, row.quantity, row.gross, row.due)
				char.sales[id].ownerObserved = true
				used[id], changed = true, true
			elseif sale.copper ~= copper or math.abs(sale.due - row.due) > 2 then
				sale.copper, sale.due, sale.expires = copper, row.due, row.due + MAIL_LIFETIME
				changed = true
			end
		end
	end
	TrimSales(char.sales, job.now)
	if changed then Publish() end
end

local function Step(self)
	local job = mailScan or ownedScan
	if not job then self:SetScript("OnUpdate", nil); return end
	local stop = job.index + SLICE_SIZE - 1
	local startedAt = debugprofilestop and debugprofilestop()
	while job.index <= job.count and job.index <= stop do
		if job == mailScan then
			local valid = ReadMail(job.index, job)
			if job ~= mailScan then break end
			if not valid then mailScan = nil; break end
		elseif job.legacy then
			ReadLegacy(job)
		else
			local row
			if job.rows then row = job.rows[job.index] else row = C_AuctionHouse.GetOwnedAuctionInfo(job.index) end
			if ownedScan ~= job then break end
			local changed = CaptureOwned(row, job.char, job.now, job.seen, job)
			job.changed = job.changed or changed
		end
		if job ~= mailScan and job ~= ownedScan then break end
		job.index = job.index + 1
		if startedAt and debugprofilestop() - startedAt >= SLICE_MS then break end
	end
	if job.index > job.count then
		if job == mailScan then
			mailScan = nil
			CompleteMail(job)
		elseif job == ownedScan then
			ownedScan = nil
			if job.legacy then CompleteLegacy(job)
			elseif job.changed then Publish() end
		end
	end
	if not mailScan and not ownedScan then self:SetScript("OnUpdate", nil) end
end

local function Arm()
	scanFrame = scanFrame or CreateFrame("Frame")
	scanFrame:SetScript("OnUpdate", Step)
end

local function Park()
	if scanFrame and not mailScan and not ownedScan then scanFrame:SetScript("OnUpdate", nil) end
end

QueueMail = function()
	if not mailboxOpen then return end
	mailScan = nil
	if mailTimer then return end
	local function Prepare()
		mailTimer = nil
		if not mailboxOpen then return end
		local count, total = GetInboxNumItems()
		local id = CurrentIdentity()
		if id and Number(count) and Number(total) and count <= total and (count > 0 or total == 0) then
			local account = Flux.AccountInventory
			local owner = account and account.GetCurrentCharacterID and account.GetCurrentCharacterID()
			mailScan = {id = id, exchangeOwner = owner, count = count, total = total, index = 1, now = Now(), partial = count < total,
				mail = {}, invoices = {}, deliveries = {}, moneySlots = {} }
			Arm()
		end
	end
	if C_Timer and C_Timer.NewTimer then mailTimer = C_Timer.NewTimer(0.1, Prepare) else Prepare() end
end

local function QueueOwned(legacy)
	if legacy and not auctionOpen then return end
	local id, count, total, rows = CurrentIdentity()
	if not id then return end
	if legacy then
		count, total = GetNumAuctionItems("owner")
		if not Number(count) or not Number(total) or count > total then return end
	else
		local api = C_AuctionHouse
		-- Capture Blizzard's owner result before the next close, sort, or result update.
		local snapshot = api.GetOwnedAuctions and api.GetOwnedAuctions()
		if Readable(snapshot, "table") and #snapshot > 0 then
			rows, count = snapshot, #snapshot
		elseif api.GetNumOwnedAuctions and api.GetOwnedAuctionInfo then
			count = api.GetNumOwnedAuctions()
		end
	end
	-- An empty modern update cannot erase confirmed rows already staged before close.
	if not Number(count) or (not legacy and count == 0) then return end
	ownedScan = { id = id, count = count, index = 1, now = Now(), legacy = legacy, rows = rows,
		char = Character(id, true), active = {}, sold = {}, claimedInvoices = {}, seen = {},
		partial = legacy and count < total }
	for auctionID, row in pairs(ownedScan.char.active or {}) do
		if row.expires < ownedScan.now then ownedScan.char.active[auctionID] = nil end
	end
	Arm()
end

function Pending.ObserveOwnedForTooltip()
	if not started or usingLegacy or not C_AuctionHouse or tooltipReadOwned or ownedScan then return end
	local frame = _G.AuctionHouseFrame
	if not (auctionOpen or frame and frame.IsShown and frame:IsShown()) then return end
	tooltipReadOwned = true
	QueueOwned(false)
end

local function LegacySale(message, pattern)
	if not Readable(message, "string") then return end
	local name = Name(message:match(pattern))
	if not name then return end
	local char = Character(CurrentIdentity(), true)
	if not char then return end
	local now = Now()
	local active = char.legacyActive
	local row = active and active[name]
	if active then active[name] = nil end
	-- A sold owner result can arrive just before its chat notice. Only use
	-- an unpaired row whose native countdown matches the fresh notice.
	local due = now + DELIVERY
	for _, sale in pairs(char.sales) do
		if sale.ownerObserved and not sale.noticeObserved and sale.name == name
			and math.abs(sale.due - due) <= MATCH_WINDOW then
			sale.noticeObserved = true
			return
		end
	end
	if row == nil or row and row.expires < now then row = CompanionListing(nil, name, now) end
	char.serial = (char.serial or 0) + 1
	local gross = row and not row.ceiling and not row.partial and row.gross
	local _, changed = MakeSale(char, "legacy:" .. char.serial, name, row and row.quantity, gross, due, now)
	if changed then Publish() end
end

function Pending.Start()
	if started or not Flux.Events or not Flux.Events.Register then return end
	started = true
	local register = Flux.Events.Register
	if GetInboxNumItems and GetInboxHeaderInfo then
		local function OpenMailbox()
			if mailboxOpen then return end
			mailboxOpen, mailboxWallet = true, Ledger.ReadCurrentMoney()
		end
		local function CloseMailbox()
			mailboxOpen, mailScan = false, nil
			observedMoneySlots, mailboxWallet, preparedGold = nil, nil, nil
			if mailTimer then mailTimer:Cancel(); mailTimer = nil end
			Park()
		end
		register("MAIL_SHOW", OpenMailbox)
		register("MAIL_INBOX_UPDATE", function()
			local pending = mailboxOpen and collectingGold
			if pending and not pending.cleared then
				local count, total = GetInboxNumItems()
				local live, readable = ReadCashMail(pending.index, Now())
				if Number(count) and pending.index > count or readable and not SameCashMail(pending.mail, live)
					or pending.inboxTotal and Number(total) and total == pending.inboxTotal - 1 then
					pending.cleared = true
				end
				SettleGoldCollection()
			end
			QueueMail()
		end)
		register("MAIL_CLOSED", CloseMailbox)
		if hooksecurefunc then
			for _, name in ipairs({"TakeInboxMoney", "AutoLootMailItem"}) do
				if type(_G[name]) == "function" then
					hooksecurefunc(name, function(index)
						TrackGoldCollection(index)
						SettleGoldCollection()
					end)
				end
			end
			register("MAIL_SUCCESS", function()
				if collectingGold then
					collectingGold.confirmed = true
					SettleGoldCollection()
				end
			end)
			register("PLAYER_MONEY", function()
				SettleGoldCollection()
				if mailboxOpen then mailboxWallet = Ledger.ReadCurrentMoney() end
			end)
			register("MAIL_FAILED", function() collectingGold = nil end)
		end
		register("PLAYER_MONEY", ObserveWallet)
		register("PLAYER_ENTERING_WORLD", ObserveWallet)
		local interaction = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.MailInfo
		if interaction then
			register("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", function(_, kind)
				if Number(kind) and kind == interaction then OpenMailbox() end
			end)
			register("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", function(_, kind)
				if Number(kind) and kind == interaction then CloseMailbox() end
			end)
		end
	end
	local legacy = Flux.Cap and Flux.Cap.hasLegacyAuctionHouse
	usingLegacy = legacy
	if legacy and GetNumAuctionItems and GetAuctionItemInfo or not legacy and C_AuctionHouse then
		local function OpenAuction() auctionOpen = true end
		local function CloseAuction()
			auctionOpen, tooltipReadOwned = false, nil
			if ownedScan and not ownedScan.rows then ownedScan = nil end
			Park()
		end
		register("AUCTION_HOUSE_SHOW", OpenAuction)
		register("AUCTION_HOUSE_CLOSED", CloseAuction)
		local interaction = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Auctioneer
		if interaction then
			register("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", function(_, kind)
				if Number(kind) and kind == interaction then OpenAuction() end
			end)
			register("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", function(_, kind)
				if Number(kind) and kind == interaction then CloseAuction() end
			end)
		end
		register(legacy and "AUCTION_OWNED_LIST_UPDATE" or "OWNED_AUCTIONS_UPDATED", function() QueueOwned(legacy) end)
	end
	if legacy then
		local format = ERR_AUCTION_SOLD_S
		if type(format) ~= "string" then return end
		local first, last = format:find("%s", 1, true)
		if not first then first, last = format:find("%1$s", 1, true) end
		if not first then return end
		local function Escape(value) return (value:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")) end
		local pattern = "^" .. Escape(format:sub(1, first - 1)) .. "(.+)" .. Escape(format:sub(last + 1)) .. "$"
		register("CHAT_MSG_SYSTEM", function(_, message) LegacySale(message, pattern) end)
	else
		local notifications = Enum and Enum.AuctionHouseNotification
		local sold = notifications and notifications.AuctionSold
		if sold ~= nil then
			register("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", function(_, notification, item, id)
				if Number(notification) and notification == sold then
					Pending.RecordSale(id, item)
					if C_AuctionHouse and not ownedScan then QueueOwned(false) end
				end
			end)
		end
	end
end

-- Listen before entering the world so an initial owner result cannot beat deferred inventory startup.
Pending.Start()
