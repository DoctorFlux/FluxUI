local _, ns = ...
local Flux = ns.Flux
local Costs = { version = 1 }
Flux.AcquisitionCosts = Costs

local MAX_COPPER = 4503599627370495
local MAX_QUANTITY = 67108863
local HISTORY_DAYS = 90
local HISTORY_LIMIT = 10000
local HISTORY_TRIM_BATCH = 256
local historyDeferredAt = setmetatable({}, { __mode = "k" })
local revision = 0

local function Integer(value, minimum, maximum)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value >= minimum and value <= maximum and value % 1 == 0
end

local function Text(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "string" and value ~= ""
end

local function Now()
	return GetServerTime and GetServerTime() or time()
end

local function Scope()
	local client = Flux.Client
	local region = GetCurrentRegion and GetCurrentRegion()
	if not client or not Integer(region, 1, 1000) then return end
	local branch = client.branch == "classic" and client.expansion or client.branch
	return branch .. ":" .. region
end

local function DB(readOnly)
	local scope = Scope()
	if not scope then return end
	local root = Flux.Inventory.Store.GetSyncDB()
	local ledger = root.AcquisitionCosts
	if not ledger then
		if readOnly then return end
		ledger = { version = Costs.version, scopes = {} }
		root.AcquisitionCosts = ledger
	end
	if ledger.version ~= Costs.version then return end
	local db = ledger.scopes[scope]
	if not db then
		if readOnly then return end
		db = { version = 1, items = {}, receipts = {}, history = {}, serial = 0, closedThrough = 0 }
		ledger.scopes[scope] = db
	end
	if db.version == Costs.version then return db end
end

-- A linkless count does not establish a variant. Callers with positive
-- evidence of a fungible SKU can supply its explicit item identity.
function Costs.GetIdentity(link)
	if not Text(link) then return end
	local payload = link:match("|H(item:%d+[^|]*)|h") or link:match("^(item:%d+[%d:%-]*)$")
	if payload then
		-- As with the tracked mail variant, viewer level and specialization
		-- may change on another character without changing the item.
		return (payload:gsub("^(item:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*):[^:]*:[^:]*", "%1::"))
	end
end

function Costs.OwnerForGUID(guid)
	local scope = Scope()
	if scope and Text(guid) and guid:match("^Player%-%d+%-%x+$") then return scope .. ":" .. guid end
end

function Costs.GetCurrentOwner()
	return Costs.OwnerForGUID(UnitGUID and UnitGUID("player"))
end

function Costs.GetWarbandOwner()
	local scope = Scope()
	local inv = Flux.Inventory
	if scope and inv.HasWarband and inv.HasWarband() then return scope .. ":warband" end
end

function Costs.NewTransactionID()
	local owner = Costs.GetCurrentOwner()
	local db = owner and DB()
	if not db then return end
	db.serial = db.serial + 1
	return owner .. ":" .. db.serial
end

local function Validate(row, db)
	if not db or not Text(row.id) or not Text(row.owner) or not Costs.GetIdentity(row.identity)
		or not Integer(row.quantity, 1, MAX_QUANTITY)
		or not Integer(row.at, 1, Now())
		or row.at <= db.closedThrough or row.at <= Now() - HISTORY_DAYS * 86400 then return end
	return not db.receipts[row.id]
end

local function Remember(db, row)
	revision = revision + 1
	db.receipts[row.id] = true
	db.history[#db.history + 1] = row
	local now = Now()
	if historyDeferredAt[db] == now then return end
	local cutoff = now - HISTORY_DAYS * 86400
	local size = #db.history
	if size > HISTORY_LIMIT then
		table.sort(db.history, function(a, b)
			if a.at == b.at then return a.id < b.id end
			return a.at < b.at
		end)
		-- Leave room for the next burst while keeping the open server second
		-- eligible for late receipts. Active lots are independent of history.
		local trim = size - HISTORY_LIMIT + HISTORY_TRIM_BATCH
		cutoff = math.max(cutoff, math.min(now - 1, db.history[trim].at))
	end
	if cutoff <= db.closedThrough then
		if size > HISTORY_LIMIT then historyDeferredAt[db] = now end
		return
	end
	if size <= HISTORY_LIMIT and cutoff - db.closedThrough < 86400 then return end
	local write = 1
	for _, entry in ipairs(db.history) do
		if entry.at <= cutoff then
			db.receipts[entry.id] = nil
		else
			db.history[write] = entry
			write = write + 1
		end
	end
	for index = write, size do db.history[index] = nil end
	db.closedThrough = cutoff
	-- Any overflow now belongs to the current second. Check again when its
	-- receipts become eligible instead of sorting them for each new receipt.
	if write - 1 > HISTORY_LIMIT then historyDeferredAt[db] = now end
end

function Costs.GetRevision()
	return revision
end

local function RecordPrice(item, quantity, copper, at)
	local unit = math.floor(copper / quantity)
	if not item.lastAt or at >= item.lastAt then item.lastAt, item.lastUnitCopper = at, unit end
	item.lowUnitCopper = math.min(item.lowUnitCopper or unit, unit)
	item.highUnitCopper = math.max(item.highUnitCopper or unit, unit)
end

function Costs.RecordAcquisition(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true or not Text(receipt.source) then return false end
	local db = DB()
	local copper = receipt.copper
	if not Validate(receipt, db) or copper ~= nil and not Integer(copper, 0, MAX_COPPER) then return false end
	local identity = Costs.GetIdentity(receipt.identity)
	local item = db.items[identity]
	if not item then
		item = { owners = {}, acquired = 0, expenditure = 0 }
		db.items[identity] = item
	end
	local expenditure = item.expenditure + (copper or 0)
	if expenditure > MAX_COPPER or item.acquired + receipt.quantity > MAX_COPPER then return false end
	local lots = item.owners[receipt.owner] or {}
	item.owners[receipt.owner] = lots
	lots[#lots + 1] = { id = receipt.id, quantity = receipt.quantity, acquired = receipt.quantity,
		copper = copper, acquiredAt = receipt.at }
	item.acquired = item.acquired + receipt.quantity
	item.expenditure = expenditure
	if copper ~= nil then RecordPrice(item, receipt.quantity, copper, receipt.at) end
	Remember(db, {
		id = receipt.id, kind = "acquisition", at = receipt.at, owner = receipt.owner, identity = identity,
		quantity = receipt.quantity, copper = copper, source = receipt.source,
		market = receipt.market, policy = receipt.policy, job = receipt.job, evidence = receipt.evidence, confirmed = true,
	})
	return true
end

function Costs.CorrectAcquisition(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true or not Text(receipt.acquisitionID)
		or receipt.revision ~= nil and receipt.revision ~= revision
		or not Integer(receipt.copper, 0, MAX_COPPER) then return false end
	local db = DB()
	if not Validate(receipt, db) then return false end
	local identity = Costs.GetIdentity(receipt.identity)
	local item = db.items[identity]
	for _, lot in ipairs(item and item.owners[receipt.owner] or {}) do
		if lot.id == receipt.acquisitionID and lot.quantity == lot.acquired and lot.quantity == receipt.quantity then
			local original = lot.copper
			local expenditure = item.expenditure - (original or 0) + receipt.copper
			if expenditure < 0 or expenditure > MAX_COPPER or receipt.copper == original then return false end
			lot.copper = receipt.copper
			item.expenditure = expenditure
			if original == nil then RecordPrice(item, lot.quantity, receipt.copper, receipt.at) end
			Remember(db, { id = receipt.id, kind = "correction", at = receipt.at, owner = receipt.owner,
				acquisitionID = lot.acquisitionID or lot.id, basisID = lot.id, identity = identity,
				quantity = lot.quantity, previousCopper = original,
				copper = receipt.copper, source = "manual" })
			return true
		end
	end
	return false
end

-- Allocate a partial FIFO lot in whole copper. The remainder stays with the
-- source lot, so any sequence of transfers and consumptions conserves value.
local function Portion(copper, quantity, take)
	if copper == nil then return end
	local unit = math.floor(copper / quantity)
	return unit * take + math.floor((copper % quantity) * take / quantity)
end

local function CommodityKeys(identity)
	local base, itemID = identity:match("^(item:(%d+))")
	local getInfo = Flux.Item and Flux.Item.GetInfo
	local canonical = itemID and getInfo and Costs.GetIdentity(select(2, getInfo(tonumber(itemID))))
	if identity == base or identity == canonical then return base, canonical end
	return nil, canonical
end

local function ManualBuckets(db, identity, owner)
	local base = identity:match("^item:%d+")
	local keys, uncertain = {identity}, false
	if base and base ~= identity and db.items[base] then
		local qualified, canonical = CommodityKeys(identity)
		keys[2] = qualified
		uncertain = not canonical and db.items[base].owners[owner] ~= nil
	elseif identity == base then
		local _, canonical = CommodityKeys(identity)
		if canonical and canonical ~= base and db.items[canonical] then keys[2] = canonical end
	end
	local buckets = {}
	for _, key in ipairs(keys) do
		local item = db.items[key]
		buckets[#buckets + 1] = {identity = key, item = item, lots = item and item.owners[owner]}
	end
	return buckets, uncertain
end

local function Covered(buckets)
	local known, unknown = 0, 0
	for _, bucket in ipairs(buckets) do
		for _, lot in ipairs(bucket.lots or {}) do
			if lot.copper == nil then unknown = unknown + lot.quantity else known = known + lot.quantity end
		end
	end
	return known, unknown
end

function Costs.GetManualBasis(identity, physical)
	local db, owner = DB(), Costs.GetCurrentOwner()
	identity = Costs.GetIdentity(identity)
	if not db or not owner or not identity or not Integer(physical, 1, MAX_QUANTITY) then return end
	local buckets, uncertain = ManualBuckets(db, identity, owner)
	if uncertain then return end
	local known, unknown = Covered(buckets)
	local assignable = math.max(0, physical - known)
	local result = {owner = owner, physical = physical, revision = revision, assignable = assignable,
		unpriced = math.min(assignable, unknown), correctable = {}}
	if physical < known + unknown then return result end
	for _, bucket in ipairs(buckets) do
		local count, lots = 0, bucket.lots or {}
		for index = #lots, 1, -1 do
			local lot = lots[index]
			if lot.id and lot.quantity == lot.acquired and lot.copper ~= nil then
				result.correctable[#result.correctable + 1] = {id = lot.id, identity = bucket.identity,
					quantity = lot.quantity, copper = lot.copper, at = lot.acquiredAt}
				count = count + 1
				if count == 5 then break end
			end
		end
	end
	table.sort(result.correctable, function(a, b)
		if a.at ~= b.at then return a.at > b.at end
		return a.id < b.id
	end)
	return result
end

function Costs.AssignManualCost(receipt, physical)
	local db = DB()
	if type(receipt) ~= "table" or receipt.confirmed ~= true or receipt.revision ~= revision
		or receipt.owner ~= Costs.GetCurrentOwner() or not Integer(receipt.copper, 0, MAX_COPPER)
		or not Integer(physical, 1, MAX_QUANTITY) or not Validate(receipt, db) then return false end
	local identity = Costs.GetIdentity(receipt.identity)
	local buckets, uncertain = ManualBuckets(db, identity, receipt.owner)
	if uncertain then return false end
	local known = Covered(buckets)
	if receipt.quantity > physical - known then return false end
	local slices, allocated = {}, 0
	local function AddSlice(bucket, index, quantity)
		local previous = Portion(receipt.copper, receipt.quantity, allocated)
		allocated = allocated + quantity
		local copper = Portion(receipt.copper, receipt.quantity, allocated) - previous
		slices[#slices + 1] = {bucket = bucket, index = index, quantity = quantity, copper = copper}
		bucket.copper = (bucket.copper or 0) + copper
		bucket.assigned = (bucket.assigned or 0) + quantity
	end
	for _, bucket in ipairs(buckets) do
		for index, lot in ipairs(bucket.lots or {}) do
			if allocated == receipt.quantity then break end
			if lot.copper == nil then AddSlice(bucket, index, math.min(lot.quantity, receipt.quantity - allocated)) end
		end
	end
	local extra = receipt.quantity - allocated
	if extra > 0 then
		local bucket = not buckets[1].lots and buckets[2] and buckets[2].lots and buckets[2] or buckets[1]
		bucket.extra = extra
		AddSlice(bucket, nil, extra)
	end
	for _, bucket in ipairs(buckets) do
		if bucket.assigned then
			local item = bucket.item or {owners = {}, acquired = 0, expenditure = 0}
			if item.expenditure + bucket.copper > MAX_COPPER or item.acquired + (bucket.extra or 0) > MAX_COPPER then return false end
			bucket.item, bucket.lots = item, bucket.lots or {}
		end
	end
	for _, bucket in ipairs(buckets) do
		if bucket.assigned then
			local item = bucket.item
			db.items[bucket.identity], item.owners[receipt.owner] = item, bucket.lots
			item.expenditure = item.expenditure + bucket.copper
			item.acquired = item.acquired + (bucket.extra or 0)
			RecordPrice(item, bucket.assigned, bucket.copper, receipt.at)
		end
	end
	for index, slice in ipairs(slices) do
		local lots = slice.bucket.lots
		local lot = slice.index and lots[slice.index]
		local basisID = receipt.id .. ":" .. index
		local ownedSince = lot and (lot.ownedSince or lot.id and not lot.acquisitionID and lot.acquiredAt)
		if lot and lot.quantity == slice.quantity then
			lot.copper, lot.basisID, lot.ownedSince = slice.copper, basisID, ownedSince
			if not lot.id or lot.acquired ~= lot.quantity then
				lot.acquisitionID = lot.acquisitionID or lot.id
				lot.id, lot.acquired = basisID, lot.quantity
			end
		else
			local priced = {id = basisID, basisID = basisID, quantity = slice.quantity, acquired = slice.quantity,
				copper = slice.copper, acquiredAt = lot and lot.acquiredAt or receipt.at,
				ownedSince = ownedSince,
				acquisitionID = lot and (lot.acquisitionID or lot.id)}
			if lot then
				lot.quantity = lot.quantity - slice.quantity
				table.insert(lots, slice.index, priced)
			else lots[#lots + 1] = priced end
		end
	end
	Remember(db, {id = receipt.id, kind = "manual-basis", at = receipt.at, owner = receipt.owner,
		identity = identity, quantity = receipt.quantity, copper = receipt.copper, source = "manual",
		corrected = receipt.quantity - extra, recorded = extra})
	return true
end

function Costs.Reconcile(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true or not Text(receipt.source) then return false end
	local db = DB()
	if not Validate(receipt, db) then return false end
	local destination = receipt.destination
	if destination ~= nil and (not Text(destination) or destination == receipt.owner) then return false end
	local identity = Costs.GetIdentity(receipt.identity)
	local item = db.items[identity]
	local lots = item and item.owners[receipt.owner]
	local outstanding, count, known, copper = receipt.quantity, 0, 0, 0
	local moved = {}
	for _, lot in ipairs(lots or {}) do
		if outstanding == 0 then break end
		local take = math.min(outstanding, lot.quantity)
		local value = Portion(lot.copper, lot.quantity, take)
		if destination then
			moved[#moved + 1] = { quantity = take, copper = value, acquiredAt = lot.acquiredAt,
				ownedSince = receipt.at,
				acquisitionID = lot.acquisitionID or lot.id }
		end
		if value ~= nil then
			known, copper = known + take, copper + value
			lot.copper = lot.copper - value
		end
		lot.quantity = lot.quantity - take
		if lot.quantity == 0 then count = count + 1 end
		outstanding = outstanding - take
	end
	if lots and count > 0 then
		local length = #lots
		for index = 1, length - count do lots[index] = lots[index + count] end
		for index = length - count + 1, length do lots[index] = nil end
		if #lots == 0 then item.owners[receipt.owner] = nil end
	end
	if #moved > 0 then
		local target = item.owners[destination] or {}
		item.owners[destination] = target
		for _, lot in ipairs(moved) do target[#target + 1] = lot end
	end
	Remember(db, {
		id = receipt.id, kind = destination and "transfer" or "consumption", at = receipt.at,
		owner = receipt.owner, destination = destination, source = receipt.source, identity = identity,
		quantity = receipt.quantity, known = known, copper = known > 0 and copper or nil,
	})
	return true, known, known > 0 and copper or nil
end

local function ReconcileOwnedTransfer(receipt)
	local db = DB()
	if not Validate(receipt, db) then return false end
	local identity = Costs.GetIdentity(receipt.identity)
	local remaining, moves = receipt.quantity, {}
	for _, bucket in ipairs(ManualBuckets(db, identity, receipt.owner)) do
		local take = 0
		for _, lot in ipairs(bucket.lots or {}) do
			take = math.min(remaining, take + lot.quantity)
			if take == remaining then break end
		end
		if take > 0 then
			local id = #moves == 0 and receipt.id or receipt.id .. ":basis:" .. bucket.identity
			local move = {id = id, owner = receipt.owner, destination = receipt.destination, quantity = take,
				identity = bucket.identity, at = receipt.at, confirmed = true, source = receipt.source}
			if not Validate(move, db) then return false end
			moves[#moves + 1], remaining = move, remaining - take
			if remaining == 0 then break end
		end
	end
	if #moves == 0 then return false end
	local known, copper = 0, 0
	for _, move in ipairs(moves) do
		local _, movedKnown, movedCopper = Costs.Reconcile(move)
		known, copper = known + (movedKnown or 0), copper + (movedCopper or 0)
	end
	return true, known, known > 0 and copper or nil
end

function Costs.ReconcileShipment(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true or not Text(receipt.source)
		or not Text(receipt.destination) or receipt.destination ~= Costs.GetCurrentOwner()
		or receipt.destination == receipt.owner then return false end
	return ReconcileOwnedTransfer(receipt)
end

function Costs.RecordWarbandMove(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true then return false end
	local actor, warband = Costs.GetCurrentOwner(), Costs.GetWarbandOwner()
	if not actor or not warband or receipt.actor ~= actor then return false end
	if receipt.direction ~= "deposit" and receipt.direction ~= "withdraw" then return false end
	local deposit = receipt.direction == "deposit"
	return ReconcileOwnedTransfer({id = receipt.id, identity = receipt.identity, quantity = receipt.quantity,
		at = receipt.at, owner = deposit and actor or warband, destination = deposit and warband or actor,
		confirmed = true, source = "warband-bank"})
end

local function InStockScope(db, lotOwner, scope)
	if scope[lotOwner] then return true end
	local reference, identity = lotOwner:match("^mail:(.+):(item:%d+.*)$")
	local shipment = reference and db.mailTransfers and db.mailTransfers[reference]
	local item = shipment and shipment.items[identity]
	return item and item.transit == lotOwner and item.remaining > 0 and scope[shipment.recipient]
end

function Costs.GetSummary(identity, owner)
	local db = DB()
	local item = db and db.items[Costs.GetIdentity(identity)]
	if not item then return end
	local known, unknown, copper = 0, 0, 0
	-- A scope includes reachable owners and their verified outstanding shipments.
	local scope = type(owner) == "table" and owner
	local owners = (owner == nil or scope) and item.owners or {item.owners[owner]}
	for key, lots in pairs(owners) do
		if not scope or InStockScope(db, key, scope) then
			for _, lot in ipairs(lots) do
				if lot.copper == nil then
					unknown = unknown + lot.quantity
				else
					known = known + lot.quantity
					copper = copper + lot.copper
				end
			end
		end
	end
	return {
		known = known, unknown = unknown, remainingCopper = known > 0 and copper or nil,
		unitCopper = known > 0 and math.floor(copper / known) or nil, acquired = item.acquired,
		expenditure = item.expenditure, lastUnitCopper = item.lastUnitCopper, lastAt = item.lastAt,
		lowUnitCopper = item.lowUnitCopper, highUnitCopper = item.highUnitCopper,
	}
end

function Costs.GetStockSummary(identity, owner)
	identity = Costs.GetIdentity(identity)
	if not identity then return end
	local exact = Costs.GetSummary(identity, owner)
	local baseKey = identity:match("^item:%d+")
	local db = DB()
	if not exact and baseKey ~= identity and (not db or not db.items[baseKey]) then return nil, identity end
	local base, canonical = CommodityKeys(identity)
	if not base or not canonical or canonical == base then return exact, identity end
	local other = Costs.GetSummary(identity == base and canonical or base, owner)
	if not exact or not other then return exact or other, base end
	local known, unknown = exact.known + other.known, exact.unknown + other.unknown
	local copper = (exact.remainingCopper or 0) + (other.remainingCopper or 0)
	local lowA, lowB = exact.lowUnitCopper, other.lowUnitCopper
	local highA, highB = exact.highUnitCopper, other.highUnitCopper
	local last = (exact.lastAt or 0) >= (other.lastAt or 0) and exact or other
	return {known = known, unknown = unknown, remainingCopper = known > 0 and copper or nil,
		unitCopper = known > 0 and math.floor(copper / known) or nil,
		acquired = exact.acquired + other.acquired, expenditure = exact.expenditure + other.expenditure,
		lastUnitCopper = last.lastUnitCopper, lastAt = last.lastAt,
		lowUnitCopper = lowA and lowB and math.min(lowA, lowB) or lowA or lowB,
		highUnitCopper = highA and highB and math.max(highA, highB) or highA or highB}, base
end

function Costs.CreateStockIdentityMatcher(identity)
	identity = Costs.GetIdentity(identity)
	if not identity then return end
	local base, canonical = CommodityKeys(identity)
	return function(key)
		return key == identity or base ~= nil and (key == base or key == canonical)
	end
end

function Costs.GetStockHistory(matches, owners)
	local db = DB(true)
	local rows = {}
	for _, row in ipairs(db and db.history or {}) do
		local owner, destination = owners[row.owner], owners[row.destination]
		local purchase = row.kind == "acquisition"
			and (row.source == "auction" or row.source == "manual-auction" or row.source == "vendor")
		local bank = row.kind == "transfer" and row.source == "warband-bank" and destination
		if owner and (purchase or bank) and row.identity and matches(row.identity) then
			rows[#rows + 1] = {
				at = row.at, kind = purchase and "purchase" or "moved",
				source = row.source, owner = owner, destination = destination,
				quantity = row.quantity, copper = (purchase or row.known == row.quantity) and row.copper or nil,
				policy = purchase and Text(row.policy) and row.policy or nil,
			}
		end
	end
	return rows
end

function Costs.GetMailTransfer(reference)
	if not Text(reference) then return end
	local db = DB()
	return db and db.mailTransfers and db.mailTransfers[reference]
end

function Costs.GetMailCostOwner(reference, identity, actor)
	if not Text(actor) then return end
	local shipment = Costs.GetMailTransfer(reference)
	if not shipment or actor ~= shipment.recipient then return end
	local item = shipment.items[Costs.GetIdentity(identity)]
	if item and item.remaining > 0 then return item.transit end
end

function Costs.HasPendingMailTransfer(owner)
	if not Text(owner) then return false end
	local db = DB()
	for _, shipment in pairs(db and db.mailTransfers or {}) do
		if shipment.remaining > 0 and (shipment.sender == owner or shipment.recipient == owner) then return true end
	end
	return false
end

function Costs.GetPendingMailTransfers()
	local owner, db = Costs.GetCurrentOwner(), DB()
	local pending = {}
	if not owner or not db or not db.mailTransfers then return pending end
	for reference, transfer in pairs(db.mailTransfers) do
		if not transfer.selfRelay and (transfer.sender == owner or transfer.recipient == owner) then
			pending[#pending + 1] = {reference = reference, at = transfer.at, recipient = transfer.recipientAddress,
				remaining = transfer.remaining, receivedByCurrent = transfer.recipient == owner}
		end
	end
	table.sort(pending, function(a, b)
		if a.receivedByCurrent ~= b.receivedByCurrent then return a.receivedByCurrent end
		if a.at ~= b.at then return a.at > b.at end
		return a.reference < b.reference
	end)
	return pending
end

-- Claim exact lots for every item before borrowing from a compatible item-ID alias.
local function VisitCostBuckets(identities, items, getBuckets, take, legacyProofOrder)
	table.sort(identities)
	local remaining, fallback = {}, {}
	for _, identity in ipairs(identities) do
		local buckets = getBuckets(identity)
		local wanted = items[identity]
		for index, bucket in ipairs(buckets) do
			if index == 2 and not legacyProofOrder then
				fallback[#fallback + 1] = {identity = identity, bucket = bucket}
				remaining[identity] = wanted
				break
			end
			local used = take(identity, bucket, wanted)
			if not used then return false end
			wanted = wanted - used
			if wanted == 0 then break end
		end
	end
	for _, entry in ipairs(fallback) do
		if not take(entry.identity, entry.bucket, remaining[entry.identity]) then return false end
	end
	return true
end

-- Apply each parcel in send order to local cursors over the sender's FIFO lots.
function Costs.NewMailCostQuote()
	local owner, db = Costs.GetCurrentOwner(), DB(true)
	if not owner or not db then return end
	local sources, cursors = {}, {}
	local function getBuckets(identity)
		if not sources[identity] then sources[identity] = ManualBuckets(db, identity, owner) end
		return sources[identity]
	end
	return function(items)
		local identities, known, copper = {}, 0, 0
		for identity in pairs(items) do identities[#identities + 1] = identity end
		VisitCostBuckets(identities, items, getBuckets, function(_, bucket, wanted)
			local cursor = cursors[bucket.identity]
			if not cursor then
				cursor = { index = 1 }
				cursors[bucket.identity] = cursor
			end
			local lots, taken = bucket.lots, 0
			while taken < wanted and lots and lots[cursor.index] do
				local lot = lots[cursor.index]
				local quantity = cursor.quantity or lot.quantity
				local value = cursor.quantity and cursor.copper or lot.copper
				local amount = math.min(wanted - taken, quantity)
				local portion = Portion(value, quantity, amount)
				if portion ~= nil then known, copper = known + amount, copper + portion end
				taken = taken + amount
				if amount == quantity then
					cursor.index, cursor.quantity, cursor.copper = cursor.index + 1, nil, nil
				else
					cursor.quantity, cursor.copper = quantity - amount, value and value - portion
				end
			end
			return taken
		end)
		return known, copper
	end
end

local function PlanMailTransfer(db, reference, shipment, at, legacyProofOrder)
	local items, total, identities = {}, 0, {}
	for identity, quantity in pairs(shipment.items) do
		if identity ~= Costs.GetIdentity(identity) or not Integer(quantity, 1, MAX_QUANTITY) then return false end
		identities[#identities + 1] = identity
		total = total + quantity
		local item = {remaining = quantity, transit = "mail:" .. reference .. ":" .. identity, sources = {}}
		if type(shipment.stockpile) == "table" and shipment.stockpile[identity] == true then item.stockpile = true end
		if db.receipts[item.transit .. ":sent"] then return false end
		items[identity] = item
	end
	if #identities == 0 or #identities > 96 then return false end
	local sentID = "mail:" .. reference .. ":confirmed"
	if db.receipts[sentID] or at <= db.closedThrough then return false end
	local moves, availability = {}, {}
	local function getBuckets(identity)
		return ManualBuckets(db, identity, shipment.sender)
	end
	local function take(identity, bucket, wanted)
		local key, item = bucket.identity, items[identity]
		if availability[key] == nil then
			local count = 0
			for _, lot in ipairs(bucket.lots or {}) do
				count = count + lot.quantity
				if count >= total then break end
			end
			availability[key] = count
		end
		local quantity = math.min(wanted, availability[key])
		if quantity > 0 then
			local receipt = {id = item.transit .. ":sent:" .. key, owner = shipment.sender,
				destination = item.transit, identity = key, quantity = quantity, at = at,
				source = "account-mail", confirmed = true}
			if not Validate(receipt, db) then return end
			moves[#moves + 1] = receipt
			item.sources[#item.sources + 1] = {identity = key, remaining = quantity}
			availability[key] = availability[key] - quantity
		end
		return quantity
	end
	if not VisitCostBuckets(identities, shipment.items, getBuckets, take, legacyProofOrder)
		or shipment.selfRelay and #moves == 0 then return false end
	return moves, items, total, sentID
end

local function MailLotProof(db, moves)
	local parts, totals = {}, {}
	for _, move in ipairs(moves) do
		local identity = move.identity
		parts[#parts + 1] = string.format("%q:%q:%.0f", identity, move.destination, move.quantity)
		totals[identity] = (totals[identity] or 0) + move.quantity
	end
	for _, move in ipairs(moves) do
		local identity = move.identity
		local wanted = totals[identity]
		if wanted then
			totals[identity] = nil
			for _, lot in ipairs(db.items[identity].owners[move.owner]) do
				local lotID = lot.id or lot.acquisitionID
				if not Text(lotID) then return end
				local copper = lot.copper ~= nil and string.format("%.0f", lot.copper) or "?"
				parts[#parts + 1] = string.format("%q:%.0f:%s:%.0f", lotID, lot.quantity, copper,
					lot.ownedSince or lot.acquiredAt or 0)
				wanted = wanted - lot.quantity
				if wanted <= 0 then break end
			end
		end
	end
	return table.concat(parts, "\n")
end

function Costs.GetMailCostProof(reference, items)
	local owner, db = Costs.GetCurrentOwner(), DB(true)
	if not owner or not db or not Text(reference) or type(items) ~= "table" then return end
	local moves = PlanMailTransfer(db, reference, {sender = owner, items = items}, Now())
	if moves and #moves > 0 then return MailLotProof(db, moves) end
end
Costs.GetSelfRelayCostProof = Costs.GetMailCostProof

local function SendMailTransfer(reference, shipment, observedProof)
	local db = DB()
	if not db or not Text(reference) or type(shipment) ~= "table" or type(shipment.items) ~= "table"
		or not Text(shipment.sender) or not Text(shipment.recipient)
		or (shipment.sender == shipment.recipient) ~= (shipment.selfRelay == true)
		or not Text(shipment.senderAddress) or not Text(shipment.recipientAddress)
		or Costs.GetMailTransfer(reference) then return false end
	if observedProof then
		local guid = shipment.sender:match("(Player%-%d+%-%x+)$")
		if Costs.OwnerForGUID(guid) ~= shipment.sender then return false end
		if shipment.selfRelay then
			if not reference:match("^storage%-relay:") then return false end
		elseif shipment.recipient ~= Costs.GetCurrentOwner()
			or not (reference:match("^Flux Transfer %d+%-%d+$") or reference:match("^storage%-deposit:[%w%-]+$")
				or reference:match("^FL%-NET%-%d+%-%d+$")) then
			return false
		end
	elseif shipment.sender ~= Costs.GetCurrentOwner() then return false end
	local at = Now()
	local moves, items, total, sentID = PlanMailTransfer(db, reference, shipment, at)
	if not moves then return false end
	if observedProof and MailLotProof(db, moves) ~= observedProof then
		-- An interrupted send can carry a proof saved before linked
		-- attachments had priority. Verify the same lots in the old order.
		local legacyMoves = PlanMailTransfer(db, reference, shipment, at, true)
		if not legacyMoves or MailLotProof(db, legacyMoves) ~= observedProof then return false end
	end
	local known, copper = 0, 0
	for _, receipt in ipairs(moves) do
		local _, movedKnown, movedCopper = Costs.Reconcile(receipt)
		known, copper = known + (movedKnown or 0), copper + (movedCopper or 0)
	end
	local transfers = db.mailTransfers or {}
	db.mailTransfers = transfers
	transfers[reference] = {sender = shipment.sender, recipient = shipment.recipient, at = at,
		senderAddress = shipment.senderAddress, recipientAddress = shipment.recipientAddress, items = items, remaining = total,
		selfRelay = shipment.selfRelay}
	Remember(db, {id = sentID, kind = "mail-shipment", at = at, owner = shipment.sender,
		destination = shipment.recipient, quantity = total, source = "account-mail"})
	return true, known, known > 0 and copper or nil
end

function Costs.SendMailTransfer(reference, shipment)
	return SendMailTransfer(reference, shipment)
end

function Costs.ConfirmObservedSelfRelay(reference, shipment, proof)
	if not Text(proof) or type(shipment) ~= "table" or shipment.selfRelay ~= true then return false end
	return SendMailTransfer(reference, shipment, proof)
end

function Costs.ConfirmObservedMailTransfer(reference, shipment, proof)
	if not Text(proof) or type(shipment) ~= "table" or shipment.selfRelay then return false end
	return SendMailTransfer(reference, shipment, proof)
end

function Costs.ReceiveMailTransfer(reference, recipient, returned, picks)
	local shipment = Costs.GetMailTransfer(reference)
	if not shipment or not recipient or recipient ~= Costs.GetCurrentOwner()
		or recipient ~= (returned and shipment.sender or shipment.recipient)
		or type(picks) ~= "table" or not next(picks) then return false end
	local at, db = Now(), DB()
	local moves = {}
	for identity, pick in pairs(picks) do
		local item = shipment.items[identity]
		if not item or pick.before ~= item.remaining or not Integer(pick.quantity, 1, item.remaining) then return false end
		local wanted = pick.quantity
		local sources = item.sources or {{identity = item.source, remaining = item.remaining}}
		for _, source in ipairs(sources) do
			local quantity = math.min(wanted, source.remaining)
			if quantity > 0 then
				local suffix = item.sources and ":" .. source.identity or ""
				local receipt = {id = item.transit .. ":take:" .. pick.before .. suffix, owner = item.transit,
					destination = recipient, identity = source.identity, quantity = quantity, at = at,
					source = returned and "account-mail-return" or "account-mail", confirmed = true}
				if not Validate(receipt, db) then return false end
				moves[#moves + 1] = {receipt = receipt, source = source}
				wanted = wanted - quantity
			end
			if wanted == 0 then break end
		end
	end
	local known, copper = 0, 0
	for _, move in ipairs(moves) do
		local _, movedKnown, movedCopper = Costs.Reconcile(move.receipt)
		known, copper = known + (movedKnown or 0), copper + (movedCopper or 0)
		move.source.remaining = move.source.remaining - move.receipt.quantity
	end
	for identity, pick in pairs(picks) do
		local item = shipment.items[identity]
		item.remaining = item.remaining - pick.quantity
		shipment.remaining = shipment.remaining - pick.quantity
	end
	if shipment.remaining == 0 then db.mailTransfers[reference] = nil end
	return true, known, known > 0 and copper or nil
end

local function DebitPlan(db, receipt, source)
	if receipt.inputs == nil then return {}, nil end
	if type(receipt.inputs) ~= "table" then return end
	local identities, needed = {}, 0
	for identity, quantity in pairs(receipt.inputs) do
		if identity ~= Costs.GetIdentity(identity) or not Integer(quantity, 0, MAX_QUANTITY) then return end
		if quantity > 0 then identities[#identities + 1], needed = identity, needed + quantity end
	end
	local debits = {}
	local function getBuckets(identity)
		return ManualBuckets(db, identity, receipt.owner)
	end
	VisitCostBuckets(identities, receipt.inputs, getBuckets, function(_, bucket, wanted)
		local debit = debits[bucket.identity]
		if not debit then
			local capacity = 0
			for _, lot in ipairs(bucket.lots or {}) do
				capacity = capacity + lot.quantity
				if capacity >= needed then break end
			end
			debit = {lots = bucket.lots, capacity = capacity, quantity = 0}
			debits[bucket.identity] = debit
		end
		local taken = math.min(wanted, debit.capacity - debit.quantity)
		debit.quantity = debit.quantity + taken
		return taken
	end)
	local moves, priced, copper = {}, 0, 0
	for identity, debit in pairs(debits) do
		if debit.quantity > 0 then
			local move = {id = receipt.id .. ":input:" .. identity, owner = receipt.owner, at = receipt.at,
				identity = identity, quantity = debit.quantity, confirmed = true, source = source}
			if not Validate(move, db) then return end
			moves[#moves + 1] = move
			local remaining = debit.quantity
			for _, lot in ipairs(debit.lots) do
				local taken = math.min(remaining, lot.quantity)
				local value = Portion(lot.copper, lot.quantity, taken)
				if value ~= nil then priced, copper = priced + taken, copper + value end
				remaining = remaining - taken
				if remaining == 0 then break end
			end
		end
	end
	return moves, priced == needed and copper <= MAX_COPPER and copper or nil
end

function Costs.RecordCraftResult(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true or not Text(receipt.id)
		or not Text(receipt.owner) or receipt.owner ~= Costs.GetCurrentOwner() then return false end
	local db = DB()
	local at = receipt.at
	if not db or not Integer(at, 1, Now()) or at <= db.closedThrough
		or at <= Now() - HISTORY_DAYS * 86400 or db.receipts[receipt.id] then return false end
	local moves, copper = DebitPlan(db, receipt, "craft")
	if not moves then return false end
	local product, output = receipt.output
	if product ~= nil then
		if type(product) ~= "table" or product.identity ~= Costs.GetIdentity(product.identity) then return false end
		output = {id = receipt.id .. ":output", owner = receipt.owner, identity = product.identity,
			quantity = product.quantity, at = at, confirmed = true, source = "craft", job = receipt.job,
			evidence = receipt.id, copper = copper}
		if not Validate(output, db) then return false end
		local item = db.items[output.identity]
		if item and (item.acquired + output.quantity > MAX_COPPER
			or item.expenditure + (copper or 0) > MAX_COPPER) then return false end
	end
	if not output and #moves == 0 then return false end
	table.sort(moves, function(a, b) return a.id < b.id end)
	for _, move in ipairs(moves) do Costs.Reconcile(move) end
	if output then Costs.RecordAcquisition(output) end
	Remember(db, {id = receipt.id, kind = "craft-result", owner = receipt.owner, at = at, source = "craft",
		job = receipt.job, identity = output and output.identity, quantity = output and output.quantity,
		copper = copper, verifiedInputs = receipt.inputs ~= nil})
	return true
end

function Costs.RecordDisposition(receipt)
	if type(receipt) ~= "table" or receipt.confirmed ~= true or not Text(receipt.source)
		or receipt.owner ~= Costs.GetCurrentOwner() then return false end
	local db = DB()
	if not Validate(receipt, db) then return false end
	local identity = Costs.GetIdentity(receipt.identity)
	local moves, copper = DebitPlan(db, {id = receipt.id, owner = receipt.owner, at = receipt.at,
		inputs = {[identity] = receipt.quantity}}, receipt.source)
	if not moves then return false end
	for _, move in ipairs(moves) do Costs.Reconcile(move) end
	Remember(db, {id = receipt.id, kind = "disposition", owner = receipt.owner, at = receipt.at,
		identity = identity, quantity = receipt.quantity, source = receipt.source, copper = copper,
		market = receipt.market})
	return true
end

local LEGACY_PAYOUT_DELAY, LEGACY_INVOICE_TOLERANCE = 3600, 60

local function LegacySaleContext(invoice)
	if type(invoice) ~= "table" or not Text(invoice.name) or not Text(invoice.signature)
		or not Integer(invoice.quantity, 1, MAX_QUANTITY) or not Integer(invoice.payoutCopper, 1, MAX_COPPER) then return end
	local now, received = Now(), invoice.receivedAt
	if issecretvalue and issecretvalue(received) or type(received) ~= "number"
		or not (received <= now and received >= now - 30 * 86400) then return end
	local db, owner = DB(), Costs.GetCurrentOwner()
	if not db or not owner or received - LEGACY_INVOICE_TOLERANCE <= db.closedThrough then return end
	for _, row in ipairs(db.history) do
		if row.kind == "legacy-auction-sale" and row.owner == owner and row.evidence == invoice.signature
			and math.abs(row.receivedAt - received) <= LEGACY_INVOICE_TOLERANCE then return end
	end
	return db, owner, received - LEGACY_PAYOUT_DELAY - LEGACY_INVOICE_TOLERANCE
end

local function LegacySaleCandidate(db, owner, invoice, cutoff, identity)
	local item = db.items[identity]
	local lots = item and item.owners[owner]
	if not lots then return end
	local quantity = 0
	for _, lot in ipairs(lots) do
		-- Reconciliation consumes a FIFO prefix. Leave later or undated lots intact.
		local owned = lot.ownedSince or lot.id and not lot.acquisitionID and lot.acquiredAt
		if not Integer(owned, 1, cutoff) then break end
		quantity = math.min(invoice.quantity, quantity + lot.quantity)
		if quantity == invoice.quantity then break end
	end
	if quantity == 0 then return end
	local getInfo = Flux.Item and Flux.Item.GetInfo
	if not getInfo then return end
	local name, link = getInfo(identity)
	if not Text(name) or name ~= invoice.name then return end
	local base = identity:match("^item:%d+$")
	if not base and Costs.GetIdentity(link) ~= identity then return end
	return {identity = identity, link = not base and link or nil, quantity = quantity}
end

function Costs.GetLegacySaleCandidates(invoice)
	local db, owner, cutoff = LegacySaleContext(invoice)
	local candidates = {}
	if db then
		for identity in pairs(db.items) do
			local candidate = LegacySaleCandidate(db, owner, invoice, cutoff, identity)
			if candidate then candidates[#candidates + 1] = candidate end
		end
	end
	table.sort(candidates, function(left, right) return left.identity < right.identity end)
	return candidates
end

function Costs.RecordLegacySale(invoice, reviewed)
	if type(reviewed) ~= "table" or reviewed.revision ~= revision then return false end
	local db, owner, cutoff = LegacySaleContext(invoice)
	if not db or owner ~= reviewed.owner or not Text(reviewed.identity) then return false end
	local candidate = LegacySaleCandidate(db, owner, invoice, cutoff, reviewed.identity)
	if not candidate or candidate.quantity ~= reviewed.quantity then return false end
	local id, at = Costs.NewTransactionID(), Now()
	local receipt = {id = id, owner = owner, at = at, identity = candidate.identity, quantity = candidate.quantity}
	if not Validate(receipt, db) then return false end
	local debited, known, copper = Costs.Reconcile({id = id .. ":input", owner = owner, at = at,
		identity = candidate.identity, quantity = candidate.quantity, confirmed = true, source = "manual-auction-sale"})
	if not debited then return false end
	Remember(db, {id = id, kind = "legacy-auction-sale", owner = owner, at = at, identity = candidate.identity,
		quantity = invoice.quantity, reconciled = candidate.quantity, known = known, copper = copper,
		payoutCopper = invoice.payoutCopper, source = "manual-auction-sale", evidence = invoice.signature,
		receivedAt = invoice.receivedAt})
	return true
end
