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

local function Readable(value, kind)
	return type(value) == kind and not (issecretvalue and issecretvalue(value))
end

local function Number(value)
	return Readable(value, "number") and value >= 0 and value < math.huge
end

local function Positive(value)
	return Number(value) and value > 0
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

local function Classify(char, now)
	local mail, incoming, nextAt, mailEstimate, incomingEstimate = 0, 0
	local function Deadline(at)
		if not nextAt or at < nextAt then nextAt = at end
	end
	for _, row in ipairs(char and char.mail or {}) do
		if row.expires > now then
			mail = mail + row.copper
			mailEstimate = mailEstimate or char.partial
			Deadline(row.expires)
		end
	end
	local function AddSale(row)
		if not row.copper or row.expires <= now then return end
		if row.due > now then
			incoming = incoming + row.copper
			incomingEstimate = incomingEstimate or row.estimate
			Deadline(row.due)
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
	return mail, incoming, nextAt, mailEstimate, incomingEstimate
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
	local _, _, _, _, copper, cod, days = GetInboxHeaderInfo(index)
	if not Readable(days, "number") or days ~= days or days >= math.huge
		or not Number(copper) or not Number(cod) then return false end
	if days <= 0 then return true end
	local expires = job.now + math.floor(days * DAY)
	if copper > 0 and cod == 0 then
		job.mail[#job.mail + 1] = { copper = copper, expires = expires }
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

local function CompleteMail(job)
	local char = Character(job.id, true)
	if not char then return end
	local mailBefore, incomingBefore, deadlineBefore, mailEstimateBefore, incomingEstimateBefore = Classify(char, job.now)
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
	local mail, incoming, deadline, mailEstimate, incomingEstimate = Classify(char, job.now)
	if mail ~= mailBefore or incoming ~= incomingBefore or deadline ~= deadlineBefore
		or mailEstimate ~= mailEstimateBefore or incomingEstimate ~= incomingEstimateBefore then Publish() end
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

local function QueueMail()
	if not mailboxOpen then return end
	mailScan = nil
	if mailTimer then return end
	local function Prepare()
		mailTimer = nil
		if not mailboxOpen then return end
		local count, total = GetInboxNumItems()
		local id = CurrentIdentity()
		if id and Number(count) and Number(total) and count <= total and (count > 0 or total == 0) then
			mailScan = { id = id, count = count, index = 1, now = Now(), partial = count < total,
				mail = {}, invoices = {}, deliveries = {} }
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
		local function OpenMailbox() mailboxOpen = true end
		local function CloseMailbox()
			mailboxOpen, mailScan = false, nil
			if mailTimer then mailTimer:Cancel(); mailTimer = nil end
			Park()
		end
		register("MAIL_SHOW", OpenMailbox)
		register("MAIL_INBOX_UPDATE", QueueMail)
		register("MAIL_CLOSED", CloseMailbox)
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
