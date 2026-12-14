local now = 1760000000
local region = 1
function GetServerTime() return now end
function GetCurrentRegion() return region end
function UnitGUID() return "Player-1-00000001" end
Enum = {ItemClass = {Tradegoods = 7, Reagent = 5}}
local db = { Characters = {} }
local selected = db.Characters
local provider = "builtin"
local characterKeys = { "Buyer-Realm", "Banker-Realm" }
local function link(id, variant)
	return ("|Hitem:%d:0:%d|h[Material %d]|h"):format(id, variant or 0, id)
end
function GetItemInfo(query)
	local id = type(query) == "number" and query or tonumber(query:match("item:(%d+)"))
	return "Material " .. id, nil, 2, nil, nil, "Trade Goods", "Herb", nil, nil, 1, nil, 7, 9, nil, 0, nil, id == 6
end
local ns = { Flux = {
	Client = { branch = "live", expansion = "Midnight", isLiveMidnight = true },
} }
ns.Flux.AfterLogin = function(callback) ns.login = callback end
local Flux = ns.Flux
Flux.Inventory = {
	Store = {
		GetSyncDB = function() return db end,
		GetCharacter = function(key) return selected[key] end,
		GetCurrentCharacterName = function() return "Buyer-Realm" end,
		GetCharacterFullName = function() return "Buyer-Realm" end,
		GetAllCharacters = function() return characterKeys end,
		GetWarband = function() return { bank = { { slots = { { itemID = 5, count = 8, link = link(5) } } } } } end,
		GetAllGuilds = function() return {} end,
	},
	GetSource = function() return provider end,
	HasWarband = function() return true end,
	Ledger = { GetCharacterIdentity = function(key) return key, key:match("^[^-]+"), "Realm" end },
}
local function Load(path) return assert(loadfile(path))("_FluxUI", ns) end
Load("Inventory/AcquisitionCosts.lua")
Load("Inventory/AccountInventory.lua")
Load("Mail/StorageContext.lua")
local costs, account, storage = Flux.AcquisitionCosts, Flux.AccountInventory, ns.MailStorageContext
do
	local buyer, banker = costs.GetCurrentOwner(), costs.OwnerForGUID("Player-1-00000002")
	local unscoped = costs.OwnerForGUID("Player-2-00000003")
	local canonical, other = "item:600207:0:1", "item:600207:0:2"
	local previousItem = Flux.Item
	Flux.Item = {GetInfo = function() return "Material", canonical end}
	local function purchase(owner, identity, amount, source, tag, policy)
		assert(costs.RecordAcquisition({id = "history-test:" .. tag, owner = owner, identity = identity,
			at = now, quantity = 5, copper = amount, source = source, policy = policy, confirmed = true}))
	end
	purchase(buyer, canonical, 0, "vendor", "vendor")
	purchase(banker, "item:600207", 15, "auction", "commodity", "stockpile/600207/2")
	purchase(buyer, canonical, nil, "manual-auction", "manual-auction")
	purchase(banker, other, 30, "auction", "variant")
	purchase(unscoped, canonical, 61, "auction", "unreachable")
	purchase(buyer, canonical, 100, "manual", "manual")
	assert(costs.RecordWarbandMove({id = "history-test:deposit", actor = buyer, identity = canonical,
		direction = "deposit", at = now, quantity = 1, confirmed = true}))
	local oldRoster, oldHistory = account.GetReachableCharacters, account.GetStorageTransferHistory
	account.GetReachableCharacters = function()
		return {{key = "Buyer-Realm", costOwner = buyer}, {key = "Banker-Realm", costOwner = banker}}
	end
	account.GetStorageTransferHistory = function()
		return {
			{sentAt = now + 1, sender = "Buyer-Realm", recipient = "Banker-Realm",
				items = {[canonical] = 4, [other] = 9}},
			{receivedAt = now + 2, sender = "Buyer", recipient = "Banker",
				senderCostOwner = buyer, recipientCostOwner = banker,
				direction = "received", items = {[canonical] = 2}},
			{sentAt = now + 3, sender = "Buyer-Realm", recipient = "Banker-Realm",
				recipientCostOwner = unscoped,
				items = {[canonical] = 10}},
			{sentAt = now + 4, sender = "Buyer-Realm", recipient = "Banker-Realm",
				unverified = true, items = {[canonical] = 10}},
		}
	end
	local rows = account.GetStockpileHistory(canonical)
	assert(#rows == 6 and rows[1].kind == "received" and rows[1].quantity == 2
		and rows[2].kind == "sent" and rows[2].quantity == 4
		and rows[3].kind == "moved" and rows[3].quantity == 1)
	local paid = {}
	for _, row in ipairs(rows) do if row.kind == "purchase" then paid[row.source] = row end end
	assert(paid.vendor.copper == 0 and paid.auction.copper == 15 and paid.auction.policy == "stockpile/600207/2"
		and paid["manual-auction"].copper == nil and paid["manual-auction"].policy == nil,
		"tagged Stockpile receipts and manual purchases with unknown costs stay distinct")
	assert(#account.GetStockpileHistory(other) == 2, "an exact variant sees its own purchase and parcel units")
	account.GetReachableCharacters, account.GetStorageTransferHistory, Flux.Item = oldRoster, oldHistory, previousItem
end
do
	local lookup, providerCalls = Flux.Inventory.MailTransit, 0
	local character = {key = "Banker-Realm", provider = {mail = {{itemID = 5, itemCount = 100}}}}
	for _, source in ipairs({"builtin", "syndicator"}) do
		provider = source
		Flux.Inventory.MailTransit = {GetMailboxReader = function(active)
			assert(active == source)
			return function(owner, primary)
				assert(owner == character and primary == character.provider.mail)
				providerCalls = providerCalls + 1
				return {
					{itemID = 5, itemCount = 20, expirationTime = now + 60},
					{itemID = 5, itemCount = 20, expirationTime = now + 60},
					{itemLink = link(5), count = 600},
					{itemID = 5, itemCount = 3, expirationTime = now - 1},
					{itemID = 5, itemCount = 0},
					{money = 750},
				}
			end
		end}
		local count = account.NewRecordedMailStackCounter()
		assert(count(character) == 3 and count(character) == 3,
			"a qualified cache contributes one slot estimate per unexpired attachment, not per item quantity")
	end
	assert(providerCalls == 2, "one cache read per recipient per preview")
	Flux.Inventory.MailTransit, provider = lookup, "builtin"
	local count = account.NewRecordedMailStackCounter()
	assert(count({key = "Unknown-Realm", provider = {}}) == nil)
	assert(count({key = "Empty-Realm", provider = {mail = {}}}) == 0)
end
do
	local standalone = account.GetViewPreferences()
	standalone.sort, standalone.showSoulbound = "quantity", true
	local mailbox = account.GetViewPreferences("mailbox")
	assert(mailbox ~= standalone and mailbox.sort == "quantity" and mailbox.showSoulbound)
	mailbox.sort, mailbox.physical, mailbox.showCrafting = "quality", true, false
	standalone.source, mailbox.source = "auctions", "auctions"
	provider = "syndicator"
	assert(account.GetViewPreferences("mailbox") == mailbox and account.GetViewPreferences().sort == "quantity"
		and mailbox.source == nil and standalone.source == nil and mailbox.sort == "quality",
		"both retired source selections fall back to all items and retain their own sorts")
	provider = "builtin"
	standalone.sort, standalone.showSoulbound = nil, nil
end
local knownKeys = characterKeys
characterKeys = {}
assert(account.GetCurrentCharacterID() == "live:1:Buyer-Realm", "live mail ownership survives a provider temporarily publishing no character list")
characterKeys = knownKeys

do
	local owner = account.GetCurrentCharacterID()
	assert(account.SetGoldRestockLimit("goldMinimum", 50000))
	assert(account.SetGoldRestockLimit("goldMaximum", 120000))
	assert(not account.SetGoldRestockLimit("goldMaximum", 40000))
	assert(not account.SetGoldRestockLimit("unknown", 60000))
	local minimum, maximum = account.GetGoldRestockLimits()
	assert(minimum == 50000 and maximum == 120000)
	assert(account.SetGoldRestockOption("goldAutoSend", true))
	assert(account.SetGoldRestockOption("goldAutoRequest", true))
	assert(not account.SetGoldRestockOption("goldRequest", 200000))
	assert(not account.SetGoldRestockOption("goldTemporary", 100000))
	assert(account.SetGoldRestockOption("goldTemporaryHours", 3))
	assert(account.SetGoldRestockOption("goldTemporary", 250000))
	assert(account.GetGoldRestockOptions().goldTemporary.expires == now + 10800)
	assert(account.SetGoldRestockOption("goldRequest", 200000))
	account.ObserveGoldRestockBalance(199999)
	assert(account.GetGoldRestockOptions().goldRequest == 200000)
	account.ObserveGoldRestockBalance(200000)
	assert(not account.GetGoldRestockOptions().goldRequest)
	assert(account.SetGoldRestockOption("goldTemporary"))
	assert(account.SetGoldRestockOption("goldAutoSend", false))
	assert(account.SetGoldRestockOption("goldAutoRequest", false))
	account.SetTrainerGoldQuote("Mage", {fire = 80000, ice = 30000}, {}, 11000, now)
	account.SetTrainerGoldQuote("Apprentice", {fire = 90000, herb = 5000}, {}, 11000, now)
	assert(account.GetGoldTrainingBudget(account.GetGoldRestockOptions(), now) == 125000,
		"trainer budgets merge distinct lessons and deduplicate overlapping lessons")
	account.SetTrainerGoldQuote("Mage", {ice = 30000}, {fire = true}, 5000, now)
	assert(account.GetGoldTrainingBudget(account.GetGoldRestockOptions(), now) == 35000,
		"learning a lesson at one trainer removes its reserve from previous trainers")
	assert(not account.GetGoldTrainingBudget(account.GetGoldRestockOptions(), now + 10801))
	assert(account.SetGoldRestockOption("goldAutoTraining", false))
	assert(not account.GetGoldRestockOptions().goldTraining)
	local hold = {target = 50000, expires = now + 30}
	account.SetGoldRestockHold(owner, hold)
	assert(account.GetGoldRestockHold(owner) == hold)
	region = 2
	assert(not account.GetGoldRestockLimits() and not account.GetGoldRestockHold(owner))
	region = 1
	assert(account.SetGoldRestockLimit("goldMinimum") and account.SetGoldRestockLimit("goldMaximum"))
	account.SetGoldRestockHold(owner)
end
local buyer = costs.GetCurrentOwner()
local banker = "live:1:Player-1-00000002"
local identity = costs.GetIdentity(link(5))
local function Buy(id, owner, quantity, amount, itemIdentity)
	return costs.RecordAcquisition({ id = id, owner = owner, quantity = quantity, copper = amount,
		identity = itemIdentity or identity, source = "auction", confirmed = true, at = now })
end
assert(Buy("one", buyer, 100, 800000))
assert(Buy("two", buyer, 200, 2400000))
assert(not Buy("one", buyer, 100, 800000))
local cost = costs.GetSummary(identity, buyer)
assert(cost.known == 300 and cost.expenditure == 3200000 and cost.unitCopper == 10666)
assert(Buy("zero", banker, 8, 0))
assert(Buy("unknown", banker, 4))
cost = costs.GetSummary(identity, banker)
assert(cost.known == 8 and cost.unknown == 4 and cost.unitCopper == 0)
local move = { id = "mail", owner = buyer, destination = banker, quantity = 50,
	identity = identity, source = "tracked mail", confirmed = true, at = now }
local ok, known, copper = costs.Reconcile(move)
assert(ok and known == 50 and copper == 400000)
assert(not costs.Reconcile(move))
assert(costs.GetSummary(identity).known == 308 and costs.GetSummary(identity).remainingCopper == 3200000)
assert(costs.Reconcile({ id = "craft", owner = buyer, quantity = 25,
	identity = identity, source = "craft", confirmed = true, at = now }))
assert(costs.GetSummary(identity).remainingCopper == 3000000)
assert(costs.GetIdentity(link(5, 1)) ~= identity)
region = 2
assert(costs.GetSummary(identity) == nil)
region = 1

local herb, base, quality = costs.GetIdentity(link(6)), "item:6", costs.GetIdentity(link(6, 1))
Flux.Item = {GetInfo = function(id) return "Material", link(id) end}
do
	local normal, baseItem, rare = costs.GetIdentity(link(210)), "item:210", costs.GetIdentity(link(210, 1))
	assert(Buy("shipped-normal", banker, 2, 7, normal))
	assert(Buy("shipped-base", banker, 4, 13, baseItem))
	assert(Buy("shipped-variant", banker, 1, 200, rare))
	local receipt = {id = "legacy-shipment", owner = banker, destination = buyer,
		identity = normal, quantity = 5, at = now, confirmed = true, source = "tracked-mail"}
	local settled, units, value = costs.ReconcileShipment(receipt)
	assert(settled and units == 5 and value == 16, "exact and qualified ordinary lots cover one shipment")
	assert(costs.GetSummary(baseItem, banker).remainingCopper == 4 and costs.GetSummary(rare, banker).remainingCopper == 200)
	assert(costs.GetStockSummary(normal, buyer).remainingCopper == 16)
	assert(not costs.ReconcileShipment(receipt), "a repeated receipt cannot spend the source remainder")
	assert(Buy("unqualified-base", banker, 3, 5, baseItem))
	receipt.id, receipt.identity, receipt.quantity = "legacy-variant-shipment", costs.GetIdentity(link(210, 2)), 1
	assert(not costs.ReconcileShipment(receipt) and costs.GetSummary(baseItem, banker).remainingCopper == 9,
		"an unrelated variant cannot borrow the ordinary cost lot")
end
local function Receipt(id, key, quantity, copper)
	return {id = id, owner = buyer, identity = key, quantity = quantity, copper = copper, confirmed = true,
		at = now, source = "vendor", revision = costs.GetRevision()}
end
assert(costs.RecordAcquisition(Receipt("manual-covered", base, 2, 5)))
assert(costs.RecordAcquisition(Receipt("manual-unpriced", base, 4)))
assert(costs.RecordAcquisition(Receipt("manual-variant", quality, 1, 200)))
local carried = { {itemID = 6, stackCount = 7, hyperlink = link(6)}, {itemID = 6, stackCount = 1, hyperlink = link(6, 1)} }
FluxInv = {GetCarriedBagIDs = function() return {0} end}
Flux.Container = {GetNumSlots = function() return #carried end, GetItemInfo = function(_, slot) return carried[slot] end}
assert(account.GetCarriedCostQuantity(herb) == 7 and account.GetCarriedCostQuantity(quality) == 1)
local itemAPI = Flux.Item
Flux.Item = nil
assert(not costs.GetManualBasis(herb, 7) and not costs.AssignManualCost(Receipt("basis-uncertain", herb, 1, 4), 7))
Flux.Item = itemAPI
carried[1].isLocked = true
assert(not account.GetCarriedCostQuantity(herb))
carried[1].isLocked = false
local basis = assert(costs.GetManualBasis(herb, 7))
assert(basis.assignable == 5 and basis.unpriced == 4 and #basis.correctable == 1)
local firstBasis = Receipt("basis-one", herb, 2, 0)
assert(costs.AssignManualCost(firstBasis, 7))
assert(not costs.AssignManualCost(firstBasis, 7))
local after = costs.GetSummary(base, buyer)
assert(after.known == 4 and after.unknown == 2 and after.remainingCopper == 5 and after.acquired == 6)
assert(not costs.AssignManualCost(Receipt("basis-too-many", herb, 4, 17), 7))
assert(costs.AssignManualCost(Receipt("basis-two", herb, 3, 17), 7))
after = costs.GetSummary(base, buyer)
assert(after.known == 7 and after.unknown == 0 and after.acquired == 7 and after.expenditure == 22)
assert(after.remainingCopper == 22 and costs.GetSummary(quality, buyer).remainingCopper == 200)
assert(costs.GetManualBasis(herb, 7).assignable == 0)
local entries = costs.GetManualBasis(herb, 7).correctable
assert(#entries == 4 and #costs.GetManualBasis(herb, 4).correctable == 0)
local correction = Receipt("basis-correction", base, 2, 7)
correction.acquisitionID = "manual-covered"
assert(costs.CorrectAcquisition(correction))
assert(not costs.CorrectAcquisition(correction))
after = costs.GetSummary(base, buyer)
assert(after.expenditure == 24 and after.remainingCopper == 24 and after.acquired == 7)
local history = db.AcquisitionCosts.scopes["live:1"].history
local assigned, corrected = history[#history - 1], history[#history]
assert(assigned.kind == "manual-basis" and assigned.corrected == 2 and assigned.recorded == 1)
assert(corrected.kind == "correction" and corrected.acquisitionID == "manual-covered"
	and corrected.previousCopper == 5 and corrected.copper == 7)
assert(costs.RecordAcquisition(Receipt("manual-canonical", herb, 1, 3)))
local total, stockKey = costs.GetStockSummary(herb, buyer)
assert(stockKey == base and total.known == 8 and total.remainingCopper == 27 and total.expenditure == 27)
assert(costs.GetStockSummary(base, buyer).known == 8)
assert(costs.GetStockSummary(quality, buyer).remainingCopper == 200)
FluxInv, Flux.Container, Flux.Item = nil, nil, nil

assert(costs.RecordAcquisition(Receipt("craft-mat-paid", "item:18", 5, 23)))
assert(costs.RecordAcquisition(Receipt("craft-mat-unknown", "item:19", 1)))
local crafted = {id = "verified-craft-one", owner = buyer, at = now, confirmed = true,
	inputs = {["item:18"] = 2}, output = {identity = "item:25", quantity = 1}}
assert(costs.RecordCraftResult(crafted) and not costs.RecordCraftResult(crafted))
assert(costs.GetSummary("item:18", buyer).known == 3 and costs.GetSummary("item:18", buyer).remainingCopper == 14)
assert(costs.GetSummary("item:25", buyer).remainingCopper == 9)
local unknownCraft = {id = "verified-craft-two", owner = buyer, at = now, confirmed = true,
	inputs = {["item:18"] = 1, ["item:19"] = 1}, output = {identity = "item:25", quantity = 2}}
assert(costs.RecordCraftResult(unknownCraft))
local products = costs.GetSummary("item:25", buyer)
assert(products.known == 1 and products.unknown == 2 and products.remainingCopper == 9)
assert(costs.GetSummary("item:18", buyer).remainingCopper == 10 and costs.GetSummary("item:19", buyer).unknown == 0)
assert(not costs.RecordCraftResult({id = "cancelled-craft", owner = buyer, at = now, confirmed = false,
	inputs = {["item:18"] = 1}, output = {identity = "item:25", quantity = 1}}))
assert(costs.GetSummary("item:18", buyer).remainingCopper == 10)
assert(costs.RecordCraftResult({id = "full-native-return", owner = buyer, at = now, confirmed = true,
	inputs = {["item:18"] = 0}, output = {identity = "item:26", quantity = 1}}))
assert(costs.GetSummary("item:26", buyer).known == 1 and costs.GetSummary("item:26", buyer).remainingCopper == 0)
do
	local base, canonical, variant, output = "item:53018", "item:53018:0:0", "item:53018:0:1", "item:53019"
	local itemAPI = Flux.Item
	Flux.Item = {GetInfo = function(id) if id == 53018 then return "Reagent", canonical end end}
	assert(costs.RecordAcquisition(Receipt("mixed-craft-base", base, 3, 30)))
	assert(costs.RecordAcquisition(Receipt("mixed-craft-canonical", canonical, 1, 7)))
	assert(costs.RecordAcquisition(Receipt("mixed-craft-variant", variant, 3, 15)))
	local receipt = {id = "confirmed-mixed-variant-craft", owner = buyer, at = now, confirmed = true,
		inputs = {[base] = 2, [canonical] = 2, [variant] = 1}, output = {identity = output, quantity = 1}}
	assert(costs.RecordCraftResult(receipt) and not costs.RecordCraftResult(receipt),
		"a verified craft can consume sibling variants of the same item")
	assert(costs.GetSummary(output, buyer).remainingCopper == 42)
	assert(costs.GetSummary(base, buyer).known == 0 and costs.GetSummary(canonical, buyer).known == 0)
	assert(costs.GetSummary(variant, buyer).known == 2 and costs.GetSummary(variant, buyer).remainingCopper == 10,
		"the craft claims each exact lot first and debits a shared alias once")
	Flux.Item = itemAPI
end

local sale = {id = "auction-paid-craft", owner = buyer, at = now, confirmed = true,
	identity = "item:25", quantity = 1, source = "auction-sale", market = 505}
assert(costs.RecordDisposition(sale) and not costs.RecordDisposition(sale))
products = costs.GetSummary("item:25", buyer)
assert(products.known == 0 and products.unknown == 2 and products.acquired == 3)
local saleAudit = db.AcquisitionCosts.scopes["live:1"].history
assert(saleAudit[#saleAudit].kind == "disposition" and saleAudit[#saleAudit].market == 505
	and saleAudit[#saleAudit].copper == 9)

local legacy = { serial = 13, characters = { [buyer] = { name = "Buyer" } },
	parcels = { x = { expiresAt = now + 60 } }, transfers = { [buyer] = { sending = true } },
	relays = { x = true }, mailboxes = { [buyer] = { x = { expiresAt = now + 60 } } },
	mailboxLocations = { [buyer] = { known = true } }, autoRenew = false,
}
assert(storage.ImportLegacy(legacy, { width = 400, height = 300 }))
local migrated = db.MailStorage.data
assert(db.MailStorage.imported == 1 and migrated.serial == 13 and migrated.autoRenew == false)
assert(migrated.parcels.x.expiresAt == now + 60 and migrated.transfers[buyer].sending)
assert(migrated.relays.x == true and migrated.mailboxLocations[buyer].known and migrated.layout.width == 400)
migrated.parcels.x.expiresAt = now + 120
assert(legacy.parcels.x.expiresAt == now + 60)
assert(storage.ImportLegacy(legacy))
assert(migrated.parcels.x.expiresAt == now + 120)
ns.login()
assert(storage.state.db.mailStorage == migrated and storage.state.characterKey == UnitGUID())
local saved = db.MailStorage
db.MailStorage = nil
assert(not storage.ImportLegacy({ serial = -1 }))
for _, invalid in ipairs({true, {items = true}, {items = {true}}, {expiresAt = "tomorrow"},
	{items = {{itemID = 5, count = "five"}}}}) do
	local accepted, reason = storage.ImportLegacy({mailboxes = {[buyer] = {x = invalid}}})
	assert(not accepted and reason == "legacy-schema" and not next(db.MailStorage.data)
		and not db.MailStorage.imported, "malformed saved attachment data leaves the owner unchanged")
end
assert(not db.MailStorage.imported)
assert(storage.ImportLegacy(legacy))
assert(#db.MailStorage.data.mailboxes[buyer].x.items == 0 and not legacy.mailboxes[buyer].x.items,
	"an old envelope without attachment metadata is preserved without mutating its legacy journal")
assert(db.MailStorage.imported == 1)
assert(db.MailStorage.data.relays.x == true and db.MailStorage.data.transfers[buyer].sending)
db.MailStorage = { version = 1, data = { serial = 1 } }
local imported, status = storage.ImportLegacy(legacy)
assert(not imported and status == "owner-storage-in-use" and db.MailStorage.data.serial == 1)
db.MailStorage = saved

local function character(slots)
	return { bags = { [0] = slots }, bank = {}, details = {} }
end
db.Characters["Buyer-Realm"] = character({
	{ itemID = 5, count = 4, link = link(5) },
	{ itemID = 5, count = 6, link = link(5, 1) },
})
db.Characters["Banker-Realm"] = character({ { itemID = 5, count = 7, link = link(5) } })
do
	local record, ledger = db.Characters["Banker-Realm"], Flux.Inventory.Ledger
	local originalIdentity = ledger.GetCharacterIdentity
	record.money, record.goldSeenAt = 20000, now
	ledger.GetCharacterIdentity = function(key, details)
		if key == "Banker-Realm" and details == record.details then return "mail-banker", "Banker", "Realm" end
		return originalIdentity(key)
	end
	ledger.GetDisplayWallet = function(_, money) return money and money - 7000 end
	local row
	for _, character in ipairs(account.Snapshot().characters) do
		if character.key == "Banker-Realm" then row = character; break end
	end
	assert(row and not row.provider and row.money == 13000 and row.wallet.money == 20000
		and row.wallet.observedAt == now and row.wallet.identity == "mail-banker",
		"inventory retains raw wallet evidence separately from its projected character balance")
	ledger.GetCharacterIdentity, ledger.GetDisplayWallet = originalIdentity, nil
	record.money, record.goldSeenAt = nil, nil
end
local rows = account.GetCharacters()
local bankID = rows[2].id
assert(account.SetRole(bankID, "banker", true))
assert(account.SetRole(bankID, "stockpile", true))
assert(account.SetRole(bankID, "disenchant", true) and account.GetCharacters()[2].roles.disenchant,
	"the shared character registry persists the Disenchanter role")
assert(account.SetRole(bankID, "seller", true) and account.SetRole(bankID, "buyer", true))
assert(account.SetRole(bankID, "seller", false) and account.GetCharacters()[2].roles.buyer,
	"the Auction buyer assignment is independent of Auction seller")
assert(account.SetRole(bankID, "fisher", true) and account.SetRole(bankID, "cook", true)
	and account.SetRole(bankID, "firstAid", true))
local secondaryRoles = account.GetCharacters()[2].roles
assert(secondaryRoles.fisher and secondaryRoles.cook and secondaryRoles.firstAid,
	"secondary profession assignments are stored independently from the primary profession roster")
assert(account.SetCategory("herbs", { name = "Herbs", priority = 10, include = { { subclass = 9 } }, destinations = { bankID } }))
assert(account.SetCategory("excluded", { name = "Excluded", priority = 11, include = { { class = 7 } }, exclude = { { itemID = 5 } } }))
do
	local nativeBanker = db.Characters["Banker-Realm"]
	nativeBanker.details.professionKey, nativeBanker.details.level = "Realm-Banker", 60
	Flux.Inventory.Professions = {
		GetCharacterKey = function() return "Realm-Buyer" end,
		ListObservedProfessionNames = function(key) return {{name = key == "Realm-Banker" and "Alchemy" or "Mining"}} end,
		ListPrimaryProfessions = function(key) return {key == "Realm-Banker" and "Alchemy" or "Mining"} end,
	}
	assert(account.RegisterActions({version = 1, GetCharacterProfessions = function(key)
		assert(key == "Banker-Realm")
		return {{name = "Alchemy", rank = 280, maximum = 300}, {name = "Tailoring"}}
	end}))
	local character = account.GetCharacters()[2]
	local summary = account.GetCharacterSummary(character)
	assert(summary.level == 60 and table.concat(summary.professions, ", ") == "Alchemy")
	Flux.Inventory.Professions.FindObservedCharacterKey = function(name, realm)
		assert(realm == "Realm")
		if name == "Detached" then return "Realm-Detached" end
	end
	Flux.Inventory.Professions.GetObservedCharacterLevel = function(key) return key == "Realm-Detached" and 42 or nil end
	local mailOnly = account.GetCharacterSummary(nil, {eligible = true, displayName = "Detached", realm = "Realm"})
	assert(mailOnly.level == 42 and #mailOnly.professions == 1, "an eligible mail alt can use its own saved card without an inventory row")
	assert(account.GetCharacterSummary(nil, {eligible = false, displayName = "Detached", realm = "Realm"}).level == nil)
	local details = account.GetCharacterDetails(character)
	assert(details.categories[1] == "Herbs" and #details.categories == 1 and details.level == 60)
	assert(#details.professions == 2 and details.professions[1].name == "Alchemy" and details.professions[1].rank == 280
		and details.professions[2].name == "Tailoring", "linked and native professions merge without duplicates")
	local unverified = account.GetCharacterDetails({id = "test", manual = true, key = character.key})
	assert(#unverified.professions == 0 and not unverified.bags, "manual rows cannot borrow matching provider metadata")
	assert(account.RegisterActions({version = 1}))
	assert(account.GetCharacterDetails(character).professions[1].name == "Alchemy",
		"previously observed native professions work without the companion")
	assert(account.GetCharacterDetails(account.GetCharacters()[1]).professions[1].name == "Mining")
	local detached = {details = {guid = "Player-1-00000002"}}
	nativeBanker.details.guid = detached.details.guid
	selected = {["Buyer-Realm"] = db.Characters["Buyer-Realm"], ["Banker-Realm"] = detached}
	assert(account.GetCharacterDetails(account.GetCharacters()[2]).professions[1].name == "Alchemy",
		"a detached provider can use the native cache when both records identify the same character")
	detached.details.guid = "Player-1-00000003"
	assert(#account.GetCharacterDetails(account.GetCharacters()[2]).professions == 0,
		"a provider record with a conflicting GUID cannot borrow the previous character's profession cache")
	selected, nativeBanker.details.guid = db.Characters, nil
	Flux.Inventory.Professions = nil
end
local snapshot = account.Snapshot()
assert(snapshot.provider == "builtin" and not snapshot.sources.bank)
assert(snapshot.currentOwner == rows[1].id and snapshot.bankSlotsQualified and snapshot.warbandSlotsQualified)
do
	local source, records, sync = provider, selected, db.SyndicatorSync
	provider = "syndicator"
	local record = {bags = {{{itemID = 5}, {}, {}}}, bank = {{{itemID = 6}, {}, {}, {}}, {}}}
	selected = {["Buyer-Realm"] = record}
	-- Native bag ID 1 is unrelated to both provider array indices 1.
	db.SyndicatorSync = {capacities = {["Buyer-Realm"] = {[1] = 18}}}
	local bags, bank = account.GetCharacterSpace("Buyer-Realm")
	assert(bags == 2 and bank == 3, "provider bank and bag arrays do not use native bag ID capacities")
	record.bankTabs = {{slots = {{itemID = 5}, {itemID = 6}}}}
	_, bank = account.GetCharacterSpace("Buyer-Realm")
	assert(bank == 0, "a full observed bank tab has zero free slots")
	record.bankTabs[2] = {name = "Unobserved tab"}
	_, bank = account.GetCharacterSpace("Buyer-Realm")
	assert(bank == nil, "tab metadata cannot stand in for observed slots")
	record.bankTabs, record.bank = nil, {{}}
	_, bank = account.GetCharacterSpace("Buyer-Realm")
	assert(bank == nil, "an empty placeholder cannot prove the capacity of an unvisited bank")
	provider = "builtin"
	record.bags, record.bank = {[1] = {{itemID = 5}}}, {[-1] = {{itemID = 6}}}
	db.SyndicatorSync.capacities["Buyer-Realm"][-1] = 4
	bags, bank = account.GetCharacterSpace("Buyer-Realm")
	assert(bags == 17 and bank == 3, "standalone counts use the known capacity of each actual native container")
	provider, selected, db.SyndicatorSync = source, records, sync
end
do
	local record = db.Characters["Buyer-Realm"]
	local previousMail = record.mail
	record.mail = {
		{itemID = 5, itemCount = 3, auctionDelivery = true, auctionCommodity = true},
		{itemID = 5, itemCount = 2, auctionDelivery = true},
		{itemID = 5, itemCount = 1, auctionDelivery = true, itemLink = link(5, 1)},
		{itemID = 5, itemCount = 4, providerPending = true, itemLink = link(5)},
	}
	local function incomingIdentities()
		local identities = {}
		for _, row in ipairs(account.Snapshot().items) do
			if row.itemID == 5 and row.source == "incoming" then identities[row.quantity] = row.identity or false end
		end
		return identities
	end
	local identities = incomingIdentities()
	local itemAPI = Flux.Item
	Flux.Item = {GetInfo = function(id) return "Material", link(id) end}
	local resolved = incomingIdentities()
	Flux.Item = itemAPI
	record.mail = previousMail
	assert(identities[3] == "item:5" and identities[2] == false and identities[1] == costs.GetIdentity(link(5, 1)),
		"only confirmed commodities qualify as their base item without an attachment link")
	assert(resolved[3] == costs.GetIdentity(link(5)) and resolved[2] == false and resolved[1] == identities[1]
		and resolved[4] == resolved[3],
		"a priced commodity uses its canonical link identity when available")
end
local groups = account.Query(snapshot, { query = "herbs", sort = "quantity" })
assert(#groups == 2 and groups[1].quantity == 19 and groups[2].quantity == 6)
assert(#account.Query(snapshot, { query = "5", physical = true }) == 4)
do
	local first, second, shipped = "item:708001", "item:708002", "item:708003"
	local hidden = "live:1:Player-1-00000007"
	local shared = costs.GetWarbandOwner()
	assert(Buy("cost-sort-first", buyer, 2, 20, first))
	assert(Buy("cost-sort-second", buyer, 2, 120, second))
	assert(Buy("cost-sort-hidden", hidden, 200, 200000, first))
	assert(Buy("cost-sort-alt", banker, 8, 320, first))
	assert(Buy("cost-sort-shared-first", shared, 2, 240, first))
	assert(Buy("cost-sort-shared-second", shared, 2, 20, second))
	assert(Buy("cost-sort-parcel", buyer, 4, 100, shipped))
	local reference = "storage-deposit:cost-sort-shipment"
	assert(costs.SendMailTransfer(reference, {sender = buyer, recipient = banker,
		senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm", items = {[shipped] = 4}}))
	local roster = {
		a = {id = "a", roles = {}, costOwner = buyer},
		b = {id = "b", roles = {}, costOwner = banker},
		c = {id = "c", roles = {}, costOwner = hidden},
	}
	local data = {characters = {roster.a, roster.b, roster.c}, items = {
		{itemID = 708001, identity = first, owner = "a", source = "bags", quantity = 1, name = "First"},
		{itemID = 708001, identity = first, owner = "a", source = "bank", quantity = 1, name = "First"},
		{itemID = 708001, identity = first, owner = "b", source = "bank", quantity = 8, name = "First"},
		{itemID = 708002, identity = second, owner = "a", source = "bank", quantity = 2, name = "Second"},
		{itemID = 708001, identity = first, source = "warband", quantity = 2, name = "First"},
		{itemID = 708002, identity = second, source = "warband", quantity = 2, name = "Second"},
		{itemID = 708003, identity = shipped, owner = "b", source = "storage", quantity = 2,
			name = "Parcel", costReference = reference},
		{itemID = 708003, identity = shipped, owner = "b", source = "storage", quantity = 2,
			name = "Parcel", costReference = reference},
		{itemID = 708003, identity = shipped, owner = "c", source = "storage", quantity = 4,
			name = "Unverified", costReference = reference},
	}}
	local character = account.Query(data, {owner = "a", sort = "historical"})
	assert(character[1].item.identity == second and character[1].sortCost == 60 and character[2].sortCost == 10)
	assert(account.GetObservedCostSummary(character[2], roster).known == 2, "one ledger lot pool per owner")
	local warband = account.Query(data, {source = "warband", sort = "historical"})
	assert(warband[1].item.identity == first and warband[1].sortCost == 120 and warband[2].sortCost == 10)
	local bank = account.Query(data, {source = "bank", sort = "historical"})
	assert(bank[1].item.identity == second and bank[2].sortCost == 34, "blend only observed bank owners")
	local parcels = account.Query(data, {source = "storage", sort = "historical"})
	assert(parcels[1].sortCost == 25 and account.GetObservedCostSummary(parcels[1], roster).known == 4,
		"a tracked storage shipment is priced once across matching stacks")
	local wrongOwner = account.Query(data, {owner = "c", sort = "historical"})
	assert(not wrongOwner[1].sortCost and not account.GetObservedCostSummary(wrongOwner[1], roster))
	local reachable = {characters = {roster.a, roster.b}}
	local cost = account.GetReachableCostSummary(reachable, bank[2])
	assert(cost.remainingCopper == 580 and cost.known == 12,
		"budget retains reachable banks and the Warband while excluding an unrelated character")
	local beforeInbox = {item = {identity = shipped}, stacks = {}}
	assert(account.GetReachableCostSummary(reachable, beforeInbox).remainingCopper == 100,
		"a paid parcel reserves budget before the recipient observes the inbox")
	roster.b.accountBoundOnly = true
	assert(not account.GetReachableCostSummary(reachable, beforeInbox).remainingCopper,
		"an account-bound-only recipient requires a qualified item observation")
	assert(account.GetReachableCostSummary(reachable, parcels[1]).remainingCopper == 100)
end
do
	local known = {itemID = 2512, link = link(2512), identity = "item:2512", quantity = 1600}
	local linkless = {itemID = 2512, quantity = 398}
	local data = {characters = {}, items = {linkless, known}}
	local aggregate = account.Query(data, {})
	assert(#aggregate == 1 and aggregate[1].quantity == 1998 and aggregate[1].item == known)
	assert(#aggregate[1].stacks == 2 and #account.Query(data, {physical = true}) == 2)
	data.items[3] = {itemID = 2512, identity = "item:2512:1", quantity = 1}
	assert(#account.Query(data, {}) == 3, "an ambiguous linkless stack stays separate from known variants")

	local originalSelected, originalProvider, originalSyndicator = selected, provider, Syndicator
	for _, source in ipairs({"builtin", "syndicator"}) do
		local offset = source == "builtin" and 0 or 1
		provider = source
		Syndicator = {Constants = {EquippedInventorySlotOffset = 1}}
		selected = {["Buyer-Realm"] = {details = {}, bags = {{known}}, bank = {{linkless}},
			equipped = {[offset] = {itemID = 2512, count = 1600},
				[18 + offset] = {itemID = 2504, count = 1, link = link(2504)}}}}
		local observed = account.Snapshot()
		local arrows, ranged = 0, 0
		for _, row in ipairs(observed.items) do
			if row.itemID == 2512 then arrows = arrows + row.quantity end
			if row.itemID == 2504 and row.source == "equipped" then ranged = ranged + row.quantity end
		end
		assert(arrows == 1998 and ranged == 1, source .. " counts bag and bank ammo once and keeps the ranged weapon")
	end
	selected, provider, Syndicator = originalSelected, originalProvider, originalSyndicator
end
do
	local function stack(identity, source, quantity, expiresAt)
		return {itemID = 5, name = "Test herbs", identity = identity, owner = "owner",
			source = source, quantity = quantity, expiresAt = expiresAt}
	end
	local data = {characters = {{id = "owner", key = "Owner-Realm", roles = {}},
		{id = "herb-banker", key = "Herb Banker-Realm", name = "Herb Banker", roles = {}},
		{id = "overflow", key = "Overflow-OtherRealm", name = "Overflow", roles = {}}}, items = {
		stack("herb", "bags", 7), stack("other herb", "bags", 3), stack("herb", "bank", 4),
		stack("herb", "mail", 2, 200), stack("herb", "mail", 1, 100),
		stack("other herb", "mail", 1, 150),
	}}
	local reserved, reads, policyReads, mailReserved = 8, 0, 0, nil
	local sharedHold, bankHold = 2, 0
	local policy = {target = 10, destination = "herb-banker", overflow = "overflow"}
	local oldActions = account.actions
	account.actions = nil
	local function details(filter)
		local item = assert(account.Query(data, filter)[1])
		return account.GetItemDetails(data, item)
	end
	local native = details({source = "bags", sort = "quantity"})
	assert(native.reservedMin == 0 and native.reservedMax == 0 and native.availableMin == 7)
	assert(account.RegisterActions({version = 1,
		GetStockHolds = function()
			reads = reads + 1
			return function(key, source, id)
				assert(key == "Owner-Realm" and id == 5)
				if source == "bags" then return reserved, sharedHold end
				if source == "bank" then return bankHold, sharedHold end
				if source == "mail" then return mailReserved end
				error("unexpected reservation pool " .. source)
			end
		end,
		GetCraftStockHolds = function()
			return function(key, source, id)
				assert(key == "Owner-Realm" and id == 5)
				if source == "bags" then return 6, 0 end
				if source == "bank" then return 0, 0 end
			end
		end,
		GetStockpilePolicy = function(row)
			policyReads = policyReads + 1
			return row.identity == "herb" and policy or nil
		end,
	}))
	local oldRestock = Flux.RestockPolicy
	Flux.RestockPolicy = {IsCraftMaterialProtected = function(id) return id == 5 end}
	assert(#account.Query(data, {query = "test herbs"}) == 2 and reads == 0, "plain queries do not read reservations")
	assert(policyReads == 0, "plain item text does not probe Stockpile policies")
	local craftMin, craftMax = account.GetCraftCommitment(data,
		assert(account.Query(data, {source = "bags", sort = "quantity"})[1]))
	assert(craftMin == 3 and craftMax == 6 and reads == 0,
		"craft commitments use their own hold evidence and preserve variant uncertainty")
	local carried = details({source = "bags", sort = "quantity"})
	assert(carried.reservedMin == 5 and carried.reservedMax == 7 and carried.availableMin == 0
		and carried.availableMax == 2 and carried.stockpile == 7 and carried.policyProtected)
	local bank = details({source = "bank"})
	assert(bank.reservedMin == 0 and bank.reservedMax == 2 and bank.availableMin == 2 and bank.availableMax == 4)
	sharedHold = 5
	local sharedBags = details({source = "bags", sort = "quantity"})
	local sharedBank = details({source = "bank"})
	assert(sharedBags.reservedMin == 6 and sharedBags.reservedMax == 7 and sharedBags.availableMax == 1,
		"shared reservations that cannot fit in the bank reduce bag availability")
	assert(sharedBank.reservedMin == 3 and sharedBank.reservedMax == 4 and sharedBank.availableMax == 1,
		"direct bag holds reduce where a shared reservation can fit")
	bankHold = nil
	assert(details({source = "bags", sort = "quantity"}).reservedMin == 5,
		"unqualified bank holds do not support additional guaranteed attribution")
	sharedHold, bankHold = 2, 0
	local mixed = details({sort = "quantity"})
	assert(mixed.reservedMin == 7 and mixed.reservedMax == nil and mixed.availableMin == nil and mixed.expiresAt == 100)
	assert(#account.Query(data, {source = "bags", query = "is:reserved herbs"}) == 2)
	assert(#account.Query(data, {source = "bank", query = "is:available herbs"}) == 1)
	assert(#account.Query(data, {query = "is:protected herbs"}) == 2)
	assert(#account.Query(data, {query = "is:stockpile herbs"}) == 1)
	policyReads = 0
	local assigned = account.Query(data, {query = "is:stockpile HERB BANKER"})
	assert(#assigned == 1 and assigned[1].item.identity == "herb" and assigned[1].quantity == 14 and policyReads == 2,
		"an assignment matches only its exact variant and probes once per identity")
	assert(#account.Query(data, {query = "is:stockpile overflow-otherrealm", source = "bags", physical = true}) == 1)
	assert(#account.Query(data, {query = "is:stockpile owner-realm"}) == 0,
		"the physical character key is separate from the configured destinations")
	policy.destination = "overflow"
	assert(#account.Query(data, {query = "is:stockpile herb banker"}) == 0,
		"assignment changes apply to the existing inventory snapshot")
	local expiring = account.Query(data, {query = "is:expires herbs", sort = "expiration"})
	assert(#expiring == 2 and expiring[1].item.identity == "herb" and expiring[1].expiresAt == 100)
	reserved = 0
	assert(#account.Query(data, {source = "bags", query = "is:reserved herbs"}) == 0,
		"status reflects current holds on the same inventory snapshot")
	data.items[#data.items + 1] = stack("herb", "storage", 6, 250)
	data.stockRows, mailReserved = nil, 8
	local stored = details({source = "storage"})
	assert(stored.reservedMin == 4 and stored.reservedMax == 6 and stored.availableMin == 0
		and stored.availableMax == 2, "Mail Storage shares the owner's mail holds")
	local ordinary = details({source = "mail", sort = "quantity"})
	assert(ordinary.reservedMin == 1 and ordinary.reservedMax == 3,
		"ordinary mail allows the remaining holds to be allocated to Mail Storage")
	assert(#account.Query(data, {source = "storage", query = "is:reserved herbs"}) == 1)
	local stockpileRows = account.Query(data, {source = "stockpile"})
	assert(#stockpileRows == 1 and stockpileRows[1].quantity == 17
		and account.GetItemDetails(data, stockpileRows[1]).stockpile == 17,
		"the Stockpile filter and item details include Mail Storage alongside bags and bank")
	Flux.RestockPolicy, account.actions = oldRestock, oldActions
end
do
	local old = {FluxRespec = FluxRespec, Flux = _G.Flux, wipe = wipe,
		CreateFrame = CreateFrame, GetInventoryItemLink = GetInventoryItemLink}
	local fresh, bankLive, allocated, equippedMatches = true, true, true, true
	local settings = {protectGearSetItems = true}
	local callbacks = {}
	local relic, replacement = link(610005, 1), link(610005, 2)
	local carried, equipped = relic, relic
	FluxRespec = {
		GetStore = function() return {settings = settings} end,
		Fire = function(event) callbacks[event] = (callbacks[event] or 0) + 1 end,
		Inv = {IsBankLive = function() return bankLive end},
		GearSetIndex = {
			AreAllocationsFresh = function() return fresh end,
			IsBagSlotInSavedGearSet = function() return true end,
			IsInventorySlotInSavedGearSet = function() return true end,
			IsInventorySlotAllocatedForGearSet = function(slot) return slot == 1 end,
			IsBagSlotAllocatedForGearSet = function() return allocated end,
			GetMatchingIdentityKeyForInventorySlot = function() return equippedMatches and relic end,
			ForEachAllocatedBagSlot = function(add) add(0, 1); add(6, 1); add(13, 1) end,
		},
	}
	_G.Flux = Flux
	Flux.Container = {GetItemLink = function(bag) return bag == 0 and carried or relic end}
	function CreateFrame() return {RegisterEvent = function() end, SetScript = function() end} end
	function wipe(values) for key in pairs(values) do values[key] = nil end end
	function GetInventoryItemLink(unit) assert(unit == "player"); return equipped end
	Load("Respec/FluxRespec_GearSetLock.lua")
	local lock = FluxRespec.GearSetLock
	lock.Rebuild()
	lock.Rebuild()
	assert(callbacks.GEAR_SET_LOCK_CHANGED == 1 and callbacks.GEAR_SET_LOCK_REFRESHED == 2,
		"a refresh of the same slots reaches the viewer without invalidating gear locks again")
	local function stack(source, owner, bag)
		return {itemID = 610005, name = "Relic", identity = costs.GetIdentity(relic), link = relic,
			source = source, quantity = 1, slot = 1, owner = owner, container = bag}
	end
	local data = {
		currentOwner = "buyer", bankSlotsQualified = true, warbandSlotsQualified = true,
		characters = {{id = "buyer", roles = {}}, {id = "banker", roles = {}}},
		items = {stack("bags", "buyer", 0), stack("bags", "banker", 0), stack("equipped", "buyer"),
			stack("bank", "buyer", 6), stack("warband", nil, 13)},
	}
	local function matches(filter)
		filter.query = "is:protected Relic"
		return account.Query(data, filter)
	end
	local groups = matches({})
	assert(#groups == 1 and groups[1].quantity == 5 and account.GetItemDetails(data, groups[1]).gearProtected == 4)
	assert(#matches({owner = "banker", physical = true}) == 0,
		"an offline copy with the same link and slot cannot use the player's lock")
	assert(#matches({source = "bags", physical = true}) == 1 and #matches({source = "equipped"}) == 1)
	carried = replacement
	assert(#matches({source = "bags"}) == 0, "a different exact link in a stale locked slot is unqualified")
	carried, allocated = relic, false
	assert(#matches({source = "bags"}) == 0, "a lock from a previous allocation cannot qualify the current slot")
	allocated, equippedMatches = true, false
	assert(#matches({source = "equipped"}) == 0, "equipped observations must still match a saved set")
	bankLive = false
	assert(#matches({source = "bank"}) == 0 and #matches({source = "warband"}) == 0)
	bankLive, data.bankSlotsQualified, data.warbandSlotsQualified = true, false, false
	assert(#matches({source = "bank"}) == 0 and #matches({source = "warband"}) == 0,
		"external storage indexes need a physical mapping")
	data.bankSlotsQualified, data.warbandSlotsQualified, fresh = true, true, false
	assert(#matches({}) == 0, "a stale allocation is unqualified")
	fresh = true
	lock.SetEnabled(false)
	assert(#matches({}) == 0, "turning off the lock clears gear protection from the same observation")
	do
		local oldProvider, oldRecords, oldSyndicator = provider, selected, Syndicator
		local oldContainers = Flux.Inventory.Containers
		local signature = "gear-set"
		FluxRespec.GearSetIndex.GetObservationKey = function() return signature end
		Flux.Inventory.Containers = {
			IsCarriedBag = function(bag) return bag == 0 end,
			IsCharacterBankContainer = function(bag) return bag == 6 end,
		}
		Syndicator = { Constants = { AllBagIndexes = {0}, AllBankIndexes = {6}, EquippedInventorySlotOffset = 1 } }
		for _, mode in ipairs({"builtin", "syndicator"}) do
			provider = mode
			local item = {itemID = 610005, link = relic, count = 1}
			local isNative = mode == "builtin"
			local record = {details = {observed = {bags = now, bank = now, equipped = now}},
				bags = {[isNative and 0 or 1] = {item}}, bank = {[isNative and 6 or 1] = {item}},
				equipped = {[isNative and 1 or 2] = item}}
			selected = {["Buyer-Realm"] = record}
			equippedMatches, bankLive = true, true
			lock.SetEnabled(true)
			local id = account.GetCurrentCharacterID()
			local bagged, worn, banked = stack("bags", id, 0), stack("equipped", id), stack("bank", id, 6)
			local duplicate = stack("bags", "third-character", 0)
			for _, row in ipairs({bagged, worn, banked, duplicate}) do row.observedAt = now end
			if not isNative then worn.slot = 2 end
			local offline = {provider = mode, bankSlotsQualified = true, currentOwner = "different-character",
				characters = {{id = id, key = "Buyer-Realm", roles = {}}, {id = "third-character", roles = {}}},
				items = {bagged, worn, banked, duplicate}}
			local function offlineCount()
				local groups = account.Query(offline, {query = "is:protected Relic", physical = true, owner = id})
				if #groups > 0 then
					local details = account.GetItemDetails(offline, groups[1])
					assert(details.gearProtectedObserved == 1 and not details.gearProtected)
				end
				return #groups
			end
			assert(offlineCount() == 3, "the viewer preserves the owner's matching bag, bank and equipped marks")
			assert(#account.Query(offline, {query = "is:protected Relic", physical = true, owner = "third-character"}) == 0)
			bagged.link = replacement
			assert(offlineCount() == 2, "another variant in the same slot fails observation matching")
			bagged.link, banked.observedAt = relic, now + 1
			assert(offlineCount() == 2, "a newer bank snapshot invalidates the older mark")
			banked.observedAt, offline.provider = now, "other-provider"
			assert(offlineCount() == 0, "switching provider cannot reuse another provider's slot evidence")
			offline.provider, bankLive = mode, false
			lock.Rebuild()
			assert(offlineCount() == 3, "closing the bank retains its last qualified observation")
			signature = signature .. "-changed"
			lock.Rebuild()
			assert(offlineCount() == 2, "a changed gear set retires the closed-bank observation")
			lock.SetEnabled(false)
			assert(offlineCount() == 0, "disabling protection removes the cached report for that owner")
		end
		provider, selected, Syndicator = oldProvider, oldRecords, oldSyndicator
		Flux.Inventory.Containers = oldContainers
	end
	do
		local saved, previousIndex = _G._FluxUI_CharSavedVars, _G.FluxRespec_GearSetIndex
		local first = {equipment = {[1] = {itemID = 610005}}}
		local another = {equipment = {[3] = {itemID = 610006}}}
		local profiles = {One = first, Two = another}
		_G._FluxUI_CharSavedVars = {respec = {profiles = profiles}}
		FluxRespec.GearSetIndex = {}
		local index = Load("Respec/FluxRespec_GearSetIndex.lua")
		index.Rebuild()
		local original = index.GetObservationKey()
		profiles.One, profiles.Duplicate = nil, first
		index.Rebuild()
		assert(index.GetObservationKey() == original, "renaming a set preserves its observation key")
		another.equipment[2], another.equipment[3] = another.equipment[3], nil
		index.Rebuild()
		assert(index.GetObservationKey() ~= original, "changing a set slot invalidates its observation key")
		_G._FluxUI_CharSavedVars, _G.FluxRespec_GearSetIndex = saved, previousIndex
	end
	Flux.Container = nil
	FluxRespec, _G.Flux, wipe, CreateFrame, GetInventoryItemLink =
		old.FluxRespec, old.Flux, old.wipe, old.CreateFrame, old.GetInventoryItemLink
end
assert(account.GetStorageDestination({ itemID = 5, subclass = 9 }).id == bankID)
local stopped, reason = account.GetStorageDestination({ itemID = 5, owner = bankID, subclass = 9 })
assert(stopped == nil and reason == "at-destination")
do
	local old = account.actions
	account.actions = {
		GetStockpilePolicy = function(item)
			return item.identity == identity and {destination = rows[1].id} or nil
		end,
		GetStockpileDestinations = function() error("ID-only routing cannot override a variant policy") end,
	}
	local destination, source, _, stockpile = account.GetStorageDestination({itemID = 5, identity = identity, subclass = 9})
	assert(destination.id == rows[1].id and source == "stockpile" and stockpile == true)
	local bankerOnly = {itemID = 5, identity = identity, subclass = 9}
	destination, source, _, stockpile = account.GetStorageDestination(bankerOnly, nil, "banker")
	assert(destination.id == bankID and source == "banker" and not stockpile,
		"the General banker preset excludes an otherwise higher-priority Stockpile policy")
	assert(not account.GetStorageDestination(bankerOnly, function() return false end, "banker"),
		"the General banker preset has no eligible fallback once the assigned bankers are excluded")
	local categorized = {itemID = 6, identity = "item:6", subclass = 9}
	destination, source, _, stockpile = account.GetStorageDestination(categorized, nil, "stockpile")
	assert(destination.id == bankID and source == "herbs" and stockpile,
		"the Stockpile preset accepts an assigned category stockpiler without a companion policy")
	assert(account.SetItemDestination(categorized.identity, rows[1].id))
	assert(account.GetStorageDestination(categorized, nil, "stockpile").id == bankID,
		"a direct item assignment to a character without the Stockpile role does not take this preset")
	assert(account.SetItemDestination(categorized.identity, nil))
	local policy = account.actions.GetStockpilePolicy
	account.actions.GetStockpilePolicy = function(item)
		if item.identity == identity then return {destination = rows[1].id, overflow = bankID} end
	end
	destination, source, _, stockpile = account.GetStorageDestination({itemID = 5, identity = identity},
		function(candidate) return candidate.id == bankID end, "stockpile")
	assert(destination.id == bankID and source == "overflow" and stockpile == true,
		"the Stockpile preset can use its configured overflow destination")
	account.actions.GetStockpilePolicy = policy
	local uncategorized = {itemID = 600001, identity = "item:600001"}
	destination, source, _, stockpile = account.GetStorageDestination(uncategorized, nil, "stockpile")
	assert(destination.id == bankID and source == "stockpile" and stockpile,
		"the Stockpile preset can use the Stockpile role without a per-item destination")
	assert(account.SetRole(bankID, "stockpile", false))
	assert(not account.GetStorageDestination(uncategorized, nil, "stockpile"),
		"the Stockpile preset cannot fall back to an unassigned general banker")
	assert(account.SetRole(rows[1].id, "stockpile", true))
	account.actions.GetStockpilePolicy = function(item)
		if item.identity == uncategorized.identity then return {enabled = true, target = 20} end
	end
	local assigned, reason = account.GetAssignedStorageDestination(uncategorized, {enabled = true, target = 20})
	assert(assigned.id == rows[1].id and reason == "stockpile",
		"an account target resolves to the assigned Stockpile character before the General banker")
	destination, source, _, stockpile = account.GetStorageDestination(uncategorized)
	assert(destination.id == assigned.id and source == "stockpile" and stockpile,
		"transfers and crafting see the same default owner for a destination-less account target")
	assert(account.SetRole(rows[1].id, "stockpile", false))
	assert(account.SetRole(bankID, "stockpile", true))
	account.actions.GetStockpilePolicy = policy
	destination, source, _, stockpile = account.GetStorageDestination({itemID = 5, identity = identity, subclass = 9},
		function(candidate) return candidate.id == bankID end)
	assert(destination.id == bankID and source == "herbs" and not stockpile,
		"a mail-ineligible stockpile destination yields to the category without attributing the route to a policy")
	local getSpace = account.GetCharacterSpace
	account.GetCharacterSpace = function(key)
		if key == rows[1].key then return 0 end
		return getSpace(key)
	end
	destination, source, _, stockpile = account.GetStorageDestination({itemID = 5, identity = identity, subclass = 9})
	assert(destination.id == bankID and source == "herbs" and not stockpile,
		"a known full stockpile destination yields to its qualified fallback")
	destination, source = account.GetAssignedStorageDestination({itemID = 5, identity = identity})
	assert(destination.id == rows[1].id and source == "stockpile",
		"the configured owner does not change just because its bags are full")
	local emptyItem = {itemID = 5, identity = costs.GetIdentity(link(5, 1))}
	destination, source = account.GetAssignedStorageDestination(emptyItem)
	assert(destination.id == bankID and source == "herbs",
		"an item with no observed stock uses its native category")
	assert(account.SetItemDestination(emptyItem.identity, rows[1].id))
	destination, source = account.GetAssignedStorageDestination(emptyItem, {destination = bankID})
	assert(destination.id == rows[1].id and source == "item",
		"the exact FluxUI override outranks an explicit Stockpile policy")
	destination, source = account.GetAssignedStorageDestination(
		{itemID = 5, identity = costs.GetIdentity(link(5, 2))}, {destination = bankID})
	assert(destination.id == bankID and source == "stockpile",
		"a sibling variant still follows the policy supplied by its editor")
	assert(account.SetItemDestination(emptyItem.identity, nil))
	account.GetCharacterSpace = function() end
	local free
	destination, source, free, stockpile = account.GetStorageDestination({itemID = 5, identity = identity, subclass = 9})
	assert(destination.id == rows[1].id and source == "stockpile" and free == nil and stockpile,
		"unknown capacity is kept distinct from a full destination")
	account.GetCharacterSpace = getSpace
	assert(not account.GetStorageDestination({itemID = 5, identity = identity, subclass = 9}, function() return false end))
	destination, source = account.GetStorageDestination({itemID = 5, identity = costs.GetIdentity(link(5, 1)), subclass = 9})
	assert(destination.id == bankID and source == "herbs", "a different variant uses its category route")
	account.actions = {
		GetStockpileDestinations = function() return rows[1].id end,
	}
	destination, source = account.GetStorageDestination({itemID = 5, identity = identity, subclass = 9})
	assert(destination.id == rows[1].id and source == "stockpile", "legacy assignment callbacks still route")
	account.actions = old
end
local settings = account.GetCategorySettings("herbs")
assert(settings.priority == 10 and settings.destinations[1] == bankID)
settings.include[1].subclass = 99
assert(account.GetCategorySettings("herbs").include[1].subclass == 9)
assert(account.ListCategories()[1].name == "Excluded")
assert(account.SetCategory("reagents", {name = "Reagents", priority = 12, include = {{reagent = true}},
	destinations = {bankID, rows[1].id}}))
assert(account.ClassifyItem(6, link(6)) == "reagents")
assert(account.ClassifyItem(5, link(5)) == "herbs")
do
	local index = {[5] = {[171] = "Alchemy", [197] = "Tailoring"}}
	local notifications = 0
	assert(account.RegisterCategoryMetadataListener("fixture", function() notifications = notifications + 1 end))
	assert(account.RegisterActions({version = 1, GetStorageProfessionIndex = function() return index end}))
	assert(notifications == 1)
	assert(account.SetCategory("alchemy", {name = "Alchemy materials", priority = 15,
		include = {{profession = "171", reagentType = "7:9"}}, exclude = {{profession = 197}}, destinations = {bankID}}))
	assert(account.SetCategory("tailoring", {name = "Tailoring materials", priority = 14,
		include = {{profession = 197}}, destinations = {bankID}}))
	assert(not account.SetCategory("invalid-reagent-type", {name = "Invalid", include = {{reagentType = "Herb"}}}))
	local old = account.Snapshot()
	local oldMatch = assert(account.Query(old, {source = "warband", query = "Tailoring"})[1]).item
	assert(oldMatch.categoryID == "tailoring" and oldMatch.reagentType == "7:9")
	assert(account.ClassifyItem(5, link(5)) == "tailoring", "a shared reagent respects the excluded profession")

	index = {[5] = {[171] = "Alchemy"}}
	account.NotifyCategoryMetadataChanged()
	assert(notifications == 4)
	local updated = account.Snapshot(old, {bags = true})
	assert(#account.Query(updated, {source = "warband", query = "Tailoring"}) == 0)
	local newMatch = assert(account.Query(updated, {source = "warband", category = "alchemy"})[1]).item
	assert(newMatch ~= oldMatch and newMatch.categoryID == "alchemy",
		"metadata revisions also reclassify regions outside an incremental inventory update")
	assert(account.GetCategory(oldMatch) == "alchemy", "a stale row routes against current profession observations")
	local destination, matched = account.GetStorageDestination(newMatch)
	assert(destination.id == bankID and matched == "alchemy")
	assert(account.SetCategory("native-herbs", {name = "Native herbs", priority = 13,
		include = {{reagentType = "7:9"}}, destinations = {bankID}}))
	assert(account.RegisterActions({version = 1}) and account.ClassifyItem(5, link(5)) == "native-herbs",
		"the native subtype remains usable without the companion and missing association stays unknown")
	local revised = account.GetCategorySettings("native-herbs")
	local beforeRuleEdit = account.Snapshot()
	revised.exclude = {{itemID = 5}}
	assert(account.SetCategory("native-herbs", revised))
	local reclassified = account.Snapshot(beforeRuleEdit, {bags = true})
	assert(account.Query(reclassified, {source = "warband"})[1].item.categoryID == "herbs",
		"a shared rule edit reclassifies retained regions even when a bag update arrives alongside it")
end
assert(account.SetItemDestination(identity, rows[1].id))
assert(account.GetItemDestination(identity) == rows[1].id)
assert(account.GetStorageDestination({ itemID = 5, identity = identity, subclass = 9 }).id == rows[1].id)
assert(account.SetProviderPreference("syndicator"))
provider, selected = "syndicator", { ["Buyer-Realm"] = character({ { itemID = 5, count = 3, link = link(5) } }),
	["Banker-Realm"] = character({}) }
snapshot = account.Snapshot()
assert(snapshot.provider == "syndicator" and account.GetCharacters()[2].roles.banker
	and account.GetCharacters()[2].roles.disenchant, "the assigned roles survive an inventory provider change")
groups = account.Query(snapshot, { query = "5" })
assert(#groups == 1 and groups[1].quantity == 11)

selected["Buyer-Realm"] = character({})
for group = 1, 36 do
	local key, slots = "Storage" .. group .. "-Realm", {}
	for index = 1, group <= 12 and 334 or 333 do
		local itemID = group * 1000 + index
		slots[index] = { itemID = itemID, count = 1, link = link(itemID) }
	end
	characterKeys[#characterKeys + 1] = key
	selected[key] = character(slots)
end
local start = os.clock()
snapshot = account.Snapshot()
local census = os.clock() - start
start = os.clock()
groups = account.Query(snapshot, { query = "material" })
assert(#groups == 12001)
print(("Account inventory, storage migration and cost ledger passed. 12,001 observations in %.3fs, item search in %.3fs.")
	:format(census, os.clock() - start))

local index, associated, indexReads = {}, 0, 0
for _, row in ipairs(snapshot.items) do
	if row.itemID % 4 == 0 then
		index[row.itemID] = {[171] = "Alchemy", [197] = "Tailoring"}
		associated = associated + 1
	end
end
assert(associated > 2800)
assert(account.RegisterActions({version = 1, GetStorageProfessionIndex = function()
	indexReads = indexReads + 1
	return index
end}))
start = os.clock()
snapshot = account.Snapshot()
local enrichedCensus = os.clock() - start
start = os.clock()
groups = account.Query(snapshot, {query = "Tailoring"})
assert(indexReads == 1 and #groups == associated, "large inventory uses one profession index and searches its labels")
print(("Profession routing fixture: %d associated items, %.3fs snapshot, %.3fs search.")
	:format(associated, enrichedCensus, os.clock() - start))

do
	local previousProvider, previousSelected, previousInfo = provider, selected, GetItemInfo
	local rules = {[605001] = 2, [605002] = 3, [605003] = 1, [605004] = 7, [605005] = 9}
	function GetItemInfo(query)
		local id = type(query) == "number" and query or tonumber(query:match("item:(%d+)"))
		if not rules[id] then return previousInfo(query) end
		return "Binding test " .. id, nil, 2, nil, nil, "Armor", nil, nil, nil, nil, nil, 4, 0, rules[id]
	end
	local function slot(id, bound)
		return {itemID = id, count = 1, link = link(id), isBound = bound}
	end
	local carried = character({slot(605001, true), slot(605001, false), slot(605002, true),
		slot(605003), slot(605004, true), slot(605005, false), slot(605002)})
	selected = {["Buyer-Realm"] = carried, ["Banker-Realm"] = character({slot(605001, true), slot(605002, false)})}
	for _, source in ipairs({"builtin", "syndicator"}) do
		provider = source
		local offset = source == "builtin" and 0 or 1
		carried.equipped = {[1 + offset] = slot(605001), [2 + offset] = slot(605005)}
		local all = account.Snapshot()
		local physical = account.Query(all, {query = "binding test", physical = true})
		assert(#physical == 5, "bound BoE and BoU plus known pickup and equipped binding are hidden across providers")
		assert(#account.Query(all, {query = "binding test", physical = true, showSoulbound = true}) == 11)
		local grouped = account.Query(all, {query = "605001"})
		assert(#grouped == 1 and grouped[1].quantity == 1, "same-link unbound copies survive without their bound copies")
		assert(#account.Query(all, {query = "605004"}) == 1 and #account.Query(all, {query = "605005"}) == 1,
			"account-bound and not-yet-equipped Warbound copies stay visible")
	end
	provider, selected, GetItemInfo = previousProvider, previousSelected, previousInfo
	print("Soulbound filtering keeps unbound and account-bound copies and supports a saved override.")
end

do
	provider, selected = "builtin", db.Characters
	local key = "Retired-Realm"
	characterKeys[#characterKeys + 1] = key
	local record = character({})
	record.details.guid, record.details.lastObserved = "Player-1-0000000A", now - 60
	db.Characters[key] = record
	local function review()
		for _, row in ipairs(account.GetCharacters()) do if row.key == key then return row end end
	end
	local reviewed = assert(review())
	local cuts, notified = 0, 0
	Flux.Inventory.Store.RemoveObservedCharacter = function(expectedKey, expected)
		assert(expectedKey == key and expected == record)
		db.Characters[key], cuts = nil, cuts + 1
		return true
	end
	Flux.Inventory.Notify = function(context) assert(context.bags and context.mail); notified = notified + 1 end
	local function rejected(expectedReason, row)
		local removed, reason = account.RemoveObservedCharacter(row or reviewed)
		assert(not removed and reason == expectedReason and cuts == 0, tostring(reason))
	end
	rejected("current", account.GetCharacters()[1])
	record.details.lastObserved = now
	rejected("changed")
	reviewed = assert(review())
	local makeCategory = function(destinations)
		assert(account.SetCategory("retire-target", {name = "Retire test", include = {{itemID = 57}},
			destinations = destinations}))
	end
	makeCategory({reviewed.id})
	rejected("destination")
	makeCategory({})
	local plan = {parcels = {{owner = reviewed.id}}}
	account.GetStorageTransferPlan = function() return plan, 1 end
	rejected("transfer")
	account.GetStorageTransferPlan = nil
	assert(Buy("retired-history", reviewed.costOwner, 2, 15, "item:600005"))
	assert(costs.SendMailTransfer("retired-custody", {sender = buyer, recipient = reviewed.costOwner,
		senderAddress = "Buyer-Realm", recipientAddress = key, items = {["item:600005"] = 1}}))
	rejected("transfer")
	local UnitGUIDBefore = UnitGUID
	UnitGUID = function() return record.details.guid end
	assert(costs.ReceiveMailTransfer("retired-custody", reviewed.costOwner, false, {["item:600005"] = {before = 1, quantity = 1}}))
	UnitGUID = UnitGUIDBefore
	Flux.MailStorage = {HasCharacterDependencies = function(row) return row.key == key end}
	rejected("storage")
	Flux.MailStorage = nil
	assert(account.RegisterActions({version = 1, HasCharacterDependencies = function(id) return id == reviewed.id end}))
	rejected("dependency")
	assert(account.RegisterActions({version = 1}))
	assert(account.SetRole(reviewed.id, "crafter", true))
	assert(account.RemoveObservedCharacter(reviewed) and not review() and cuts == 1 and notified == 1)
	assert(costs.GetSummary("item:600005", reviewed.costOwner).remainingCopper == 15,
		"deleting stale inventory preserves acquisition lots and history")
	assert(account.SetRole(reviewed.id, "crafter", false) == false)
	print("Cached character removal rechecks the owner and preserves cost history and active routes.")
end

do
	local oldItem, originalTime = Flux.Item, now
	local exact, alternate = "item:600000:0:1", "item:600000:0:2"
	local recent, transferred = "item:600000:0:3", "item:600000:0:4"
	Flux.Item = {GetInfo = function(key)
		if type(key) == "string" and key:match("^item:600000:") then return "Legacy Ore", "|H" .. key .. "|h[Legacy Ore]|h" end
	end}
	local invoice = {name = "Legacy Ore", quantity = 3, receivedAt = now - 60, payoutCopper = 3900,
		signature = "Legacy Ore:3:3900"}
	now = originalTime - 4000
	assert(Buy("legacy-exact", buyer, 2, 13, exact))
	assert(Buy("legacy-alternate", buyer, 2, 22, alternate))
	assert(Buy("legacy-transfer-source", banker, 2, 30, transferred))
	now = originalTime
	assert(Buy("legacy-recent", buyer, 2, 55, exact))
	assert(Buy("legacy-recent-only", buyer, 2, 31, recent))
	assert(costs.Reconcile({id = "legacy-recent-transfer", owner = banker, destination = buyer,
		identity = transferred, quantity = 2, confirmed = true, source = "mail", at = now}))
	local candidates = costs.GetLegacySaleCandidates(invoice)
	assert(#candidates == 2 and candidates[1].identity == exact and candidates[1].quantity == 2
		and candidates[2].identity == alternate, "only exact variants with a pre-sale owned FIFO prefix are reviewable")
	local reviewed = {owner = buyer, identity = exact, quantity = 2, revision = costs.GetRevision()}
	assert(not costs.RecordLegacySale(invoice, {owner = buyer, identity = exact, quantity = 3, revision = reviewed.revision}))
	assert(not costs.RecordLegacySale(invoice, {owner = banker, identity = exact, quantity = 2, revision = reviewed.revision}))
	assert(not costs.RecordLegacySale(invoice, {owner = buyer, identity = exact, quantity = 2, revision = reviewed.revision - 1}))
	assert(costs.RecordLegacySale(invoice, reviewed))
	assert(costs.GetSummary(exact, buyer).remainingCopper == 55 and costs.GetSummary(exact, buyer).expenditure == 68)
	assert(costs.GetSummary(alternate, buyer).remainingCopper == 22 and costs.GetSummary(transferred, buyer).remainingCopper == 30)
	local ledger = db.AcquisitionCosts.scopes["live:1"]
	local history = ledger.history[#ledger.history]
	assert(history.kind == "legacy-auction-sale" and history.known == 2 and history.copper == 13
		and history.quantity == 3 and history.reconciled == 2 and history.payoutCopper == 3900)
	invoice.receivedAt = invoice.receivedAt + 30
	assert(#costs.GetLegacySaleCandidates(invoice) == 0)
	assert(not costs.RecordLegacySale(invoice, {owner = buyer, identity = alternate, quantity = 2, revision = costs.GetRevision()}),
		"the same invoice cannot debit another variant after reopening")
	Flux.Item, now = oldItem, originalTime
	print("Legacy seller attribution charged the reviewed FIFO prefix once and retained later purchases and transfers.")
end

do
	local originalTime, originalRegion, originalSort = now, region, table.sort
	local sorts = 0
	table.sort = function(rows, ...)
		local ledger = db.AcquisitionCosts and db.AcquisitionCosts.scopes["live:" .. region]
		if ledger and rows == ledger.history then sorts = sorts + 1 end
		return originalSort(rows, ...)
	end
	local identity = "item:600010"
	local function purchase(index, at, owner)
		return costs.RecordAcquisition({confirmed = true, source = "auction", id = "retention-" .. index,
			identity = identity, owner = owner, quantity = 1, copper = 4, at = at})
	end

	region = 982
	local owner = costs.GetCurrentOwner()
	local firstAt = now
	for index = 1, 12000 do
		assert(purchase(index, now, owner))
		now = now + 1
	end
	local ledger = db.AcquisitionCosts.scopes["live:982"]
	assert(sorts <= 8 and #ledger.history <= 10000 and #ledger.history >= 9744,
		"steady receipts must leave enough room for a batch between sorts")
	assert(not ledger.receipts["retention-1"] and not purchase(1, firstAt, owner))
	assert(costs.GetSummary(identity, owner).remainingCopper == 48000,
		"history compaction preserves all still-active lots")

	region, sorts = 983, 0
	owner = costs.GetCurrentOwner()
	local destination = costs.OwnerForGUID("Player-1-00000002")
	local burstAt = now
	for index = 1, 12000 do assert(purchase(index, now, owner)) end
	ledger = db.AcquisitionCosts.scopes["live:983"]
	assert(sorts == 1 and #ledger.history == 12000 and not purchase(6000, now, owner),
		"the current server second keeps unique receipts without repeated sorts")
	assert(costs.SendMailTransfer("open-retention-transfer", {sender = owner, recipient = destination,
		senderAddress = "Buyer-Realm", recipientAddress = "Banker-Realm", items = {[identity] = 1}}))
	now = now + 1
	assert(purchase(12001, now, owner) and sorts == 2 and #ledger.history == 1
		and not purchase(6000, burstAt, owner) and not purchase(12001, now, owner))
	assert(costs.GetMailTransfer("open-retention-transfer")
		and costs.GetSummary(identity, owner).remainingCopper == 48000,
		"closing the prior second preserves unresolved custody and the remaining lot value")
	for index = 12002, 24000 do assert(purchase(index, now, owner)) end
	assert(sorts == 3 and #ledger.history == 12000,
		"overflow stays deferred even when the previous second was already closed")
	table.sort, now, region = originalSort, originalTime, originalRegion
	print("Acquisition history batches steady compaction and defers same-second overflow without losing active custody.")
end
