local _, ns = ...
local Flux = ns.Flux
local Inv = Flux.Inventory
local Store = Inv.Store
local Account = { version = 1 }
Flux.AccountInventory = Account

local roles = {
	favorite = true, banker = true, gold = true, stockpile = true, crafter = true, disenchant = true,
	seller = true, buyer = true, mail = true, overflow = true, hidden = true,
	fisher = true, cook = true, firstAid = true,
}
local sources = { bags = true, bank = true, equipped = true, mail = true, void = true }
local containers = { bags = true, bank = true, void = true }
local fields = {
	identity = true, itemID = true, class = true, subclass = true,
	quality = true, expansion = true, profession = true, reagent = true,
}
local categoryListeners, categoryRevision = {}, 0
local metadata = {}
local metadataCount = 0
local reagentTypes = {}
local itemClass = Enum and Enum.ItemClass
local tradeGoods = itemClass and itemClass.Tradegoods or LE_ITEM_CLASS_TRADEGOODS
local reagentClass = itemClass and itemClass.Reagent or LE_ITEM_CLASS_REAGENT
local itemBind = Enum and Enum.ItemBind or {}
local bindOnAcquire = itemBind.OnAcquire or LE_ITEM_BIND_ON_ACQUIRE or 1
local bindOnEquip = itemBind.OnEquip or LE_ITEM_BIND_ON_EQUIP or 2
local accountBind = itemBind.ToWoWAccount or 7
local battleNetBind = itemBind.ToBnetAccount or 8
local warboundUntilEquipped = itemBind.ToBnetAccountUntilEquipped or 9

local function ProfessionIndex()
	local actions = Account.actions
	local index = actions and actions.GetStorageProfessionIndex and actions.GetStorageProfessionIndex()
	if index then return index end
	local professions = Inv.Professions
	return professions and professions.GetStorageProfessionIndex and professions.GetStorageProfessionIndex()
end

local function Text(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "string" and value ~= ""
end

local function Scope()
	local client = Flux.Client
	local region = GetCurrentRegion and GetCurrentRegion()
	local family = client.branch == "classic" and client.expansion or client.branch
	return family .. ":" .. (type(region) == "number" and region or "unknown")
end

local function DB()
	local root = Store.GetSyncDB()
	root.AccountInventory = root.AccountInventory or { version = 1, worlds = {} }
	local worlds = root.AccountInventory.worlds
	local scope = Scope()
	local db = worlds[scope] or { profiles = {}, categories = {}, overrides = {}, view = {}, manual = {} }
	db.manual = db.manual or {}
	worlds[scope] = db
	return db
end

function Account.GetViewPreferences(view)
	local db = DB()
	if type(db.view) ~= "table" then db.view = {} end
	if view == "mailbox" and type(db.mailboxView) ~= "table" then
		db.mailboxView = {sort = db.view.sort, showSoulbound = db.view.showSoulbound}
	end
	local prefs = view == "mailbox" and db.mailboxView or db.view
	if prefs.source == "auctions" then prefs.source = nil end
	return prefs
end

function Account.GetCarriedCostQuantity(identity)
	local costs, container, bags = Flux.AcquisitionCosts, Flux.Container, _G.FluxInv
	identity = costs.GetIdentity(identity)
	local itemID = identity and tonumber(identity:match("^item:(%d+)"))
	if not itemID or not container or not container.GetNumSlots or not container.GetItemInfo
		or not bags or not bags.GetCarriedBagIDs or InCombatLockdown and InCombatLockdown() then return end
	local total, foundBags = 0, bags.GetCarriedBagIDs()
	if type(foundBags) ~= "table" or #foundBags == 0 then return end
	for _, bag in ipairs(foundBags) do
		local slots = container.GetNumSlots(bag)
		if type(slots) ~= "number" or issecretvalue and issecretvalue(slots) then return end
		for slot = 1, slots do
			local info = container.GetItemInfo(bag, slot)
			if info then
				if issecretvalue and (issecretvalue(info.itemID) or issecretvalue(info.hyperlink) or issecretvalue(info.link)) then return end
				local key = costs.GetIdentity(info.hyperlink or info.link)
				local id = info.itemID or key and tonumber(key:match("^item:(%d+)"))
				if not id then return end
				if id == itemID then
					if not key then return end
					if key == identity then
						local quantity = info.stackCount or info.count
						if issecretvalue and (issecretvalue(info.isLocked) or issecretvalue(quantity))
							or info.isLocked or type(quantity) ~= "number" or quantity < 1 or quantity % 1 ~= 0 then return end
						total = total + quantity
					end
				end
			end
		end
	end
	return total
end

function Account.GetProviderPreference()
	return Store.GetSyncDB().AccountInventoryProvider or "automatic"
end

function Account.SetProviderPreference(preference)
	if preference ~= "automatic" and preference ~= "builtin" and preference ~= "syndicator" then return false end
	Store.GetSyncDB().AccountInventoryProvider = preference
	return true
end

local function FreeSlots(data, sizes, dense, live, tabbed)
	local free, observed = 0, false
	for bag, container in pairs(data or {}) do
		local slots = type(container) == "table" and (container.slots or not tabbed and container)
		if tabbed and type(slots) ~= "table" then return end
		if type(slots) == "table" then
			local capacity = tonumber(container.size) or sizes and sizes[bag]
			if not capacity and live and Flux.Container and Flux.Container.GetNumSlots then
				capacity = Flux.Container.GetNumSlots(bag)
			end
			local occupied, seen, last = 0, 0, 0
			for index, rec in pairs(slots) do
				if type(index) == "number" then
					seen, last = seen + 1, math.max(last, index)
					if type(rec) ~= "table" or next(rec) then occupied = occupied + 1 end
				end
			end
			if not capacity and dense and seen == last then capacity = last end
			if not capacity or capacity < last then return nil end
			free = free + capacity - occupied
			observed = observed or capacity > 0
		end
	end
	if observed then return free end
end

local function BankData(record)
	if type(record.bankTabs) == "table" and next(record.bankTabs) then return record.bankTabs, true end
	return record.bank
end

function Account.GetCharacterSpace(key)
	local record = Store.GetCharacter(key)
	if not record then return end
	local provider = Inv.GetSource()
	local bank, tabbed = BankData(record)
	if provider == "syndicator" then
		-- Syndicator keys containers by array position. Native capacity keys are bag IDs.
		return FreeSlots(record.bags, nil, true), FreeSlots(bank, nil, true, false, tabbed)
	end
	local root = Store.GetSyncDB()
	local sync = root.SyndicatorSync
	local sizes = sync and sync.capacities and sync.capacities[key]
	local active = key == Store.GetCurrentCharacterName()
	local bankLive = active and Inv.IsBankLive and Inv.IsBankLive()
	return FreeSlots(record.bags, sizes, false, active and provider == "builtin"),
		FreeSlots(bank, sizes, false, bankLive and provider == "builtin", tabbed)
end

function Account.NewRecordedMailStackCounter()
    local transit = Inv.MailTransit
    local mailbox = transit and transit.GetMailboxReader(Inv.GetSource())
    local now = GetServerTime and GetServerTime() or time and time()
    local byCharacter = {}
    return function(character)
        if not character or not character.key or character.manual or character.stockUnverified then return end
        local key = character.key
        if byCharacter[key] == nil then
            local record = character.provider or Store.GetCharacter(key)
            local rows = record and record.mail
            if mailbox then rows = mailbox(character, rows) end
            local count
            if type(rows) == "table" then
                count = 0
                for _, row in pairs(rows) do
                    if type(row) == "table" then
                        local id, link = row.itemID, row.itemLink or row.link
                        local expires, quantity = row.expirationTime or row.expiresAt, row.itemCount or row.count or row.quantity
                        if not (issecretvalue and (issecretvalue(id) or issecretvalue(quantity) or issecretvalue(expires)))
                            and (type(id) == "number" and id > 0 or Text(link))
                            and type(quantity) == "number" and quantity > 0
                            and (not now or type(expires) ~= "number" or expires <= 0 or expires > now) then
                            count = count + 1
                        end
                    end
                end
            end
            byCharacter[key] = count or false
        end
        return byCharacter[key] or nil
    end
end

local function ScopedCharacterIdentity(key, details, current)
	local identity, name, realm = Inv.Ledger.GetCharacterIdentity(key, details)
	if not identity then return end
	local world
	if Flux.Client.isForever then
		local ruleset = details.goldRuleset or details.ruleset or realm
		world = Inv.Ledger.FoldRealm(ruleset)
		if key == current then world = Inv.Ledger.FoldRealm(Inv.Ledger.GetCurrentRuleset()) end
		identity = identity .. "@" .. (world ~= "" and world or "unknown")
	end
	return Scope() .. ":" .. identity, name, realm, world
end

function Account.GetObservedCharacterID(key, details)
	return (ScopedCharacterIdentity(key, details or {}, Store.GetCurrentCharacterName()))
end

function Account.GetCurrentCharacterID()
	local key = Store.GetCurrentCharacterName() or Store.GetCharacterFullName()
	if not Text(key) then return end
	local record = Store.GetCharacter(key)
	return (ScopedCharacterIdentity(key, record and record.details or {}, key))
end

local function GearRegionStamp(record, source)
	local observed = record.details and record.details.observed
	local stamp = observed and observed[source]
	if type(stamp) == "number" and not (issecretvalue and issecretvalue(stamp)) then return stamp end
end

local function GearProviderSlots(data, source, bag, provider)
	if provider ~= "syndicator" then
		local slots = source == "equipped" and data or data[bag]
		return type(slots) == "table" and (slots.slots or slots), 0
	end
	local constants = _G.Syndicator and _G.Syndicator.Constants
	if not constants then return end
	if source == "equipped" then return data, constants.EquippedInventorySlotOffset or 1 end
	local indexes = source == "bags" and constants.AllBagIndexes or constants.AllBankIndexes
	for index, id in ipairs(indexes or {}) do
		if id == bag then
			local slots = data[index]
			return type(slots) == "table" and (slots.slots or slots), 0
		end
	end
end

function Account.RecordGearProtection(regions, observationKey)
	local id = Account.GetCurrentCharacterID()
	if not id then return end
	local db = DB()
	if not regions then
		if db.gearObservations then db.gearObservations[id] = nil end
		return
	end
	local key = Store.GetCurrentCharacterName()
	local record = key and Store.GetCharacter(key)
	local now = GetServerTime and GetServerTime()
	local provider = Inv.GetSource()
	if not record or (provider ~= "builtin" and provider ~= "syndicator") or not now then return end
	local guid = UnitGUID and UnitGUID("player")
	if not Text(guid) then guid = nil end
	local observations = db.gearObservations or {}
	db.gearObservations = observations
	local byProvider = observations[id] or {}
	for mode, past in pairs(byProvider) do
		if past.observationKey ~= observationKey or (past.guid and guid and past.guid ~= guid) then byProvider[mode] = nil end
	end
	local prior = byProvider[provider]
	local result = {key = key, guid = guid, provider = provider, observationKey = observationKey, regions = {}}
	if not regions.bank and prior and prior.key == key and prior.guid == guid
		and prior.provider == provider and prior.observationKey == observationKey then
		result.regions.bank = prior.regions.bank
	end
	for source, containers in pairs(regions) do
		local data = source == "bank" and BankData(record) or record[source]
		if type(data) == "table" then
			local observed = {at = now, stamp = GearRegionStamp(record, source), containers = {}}
			for bag, marks in pairs(containers) do
				local slots, offset = GearProviderSlots(data, source, bag, provider)
				if type(slots) == "table" then
					for slot, link in pairs(marks) do
						local fact = slots[slot + offset]
						local cached = type(fact) == "table" and (fact.link or fact.itemLink)
						if Text(cached) and link == cached then
							observed.containers[bag] = observed.containers[bag] or {}
							observed.containers[bag][slot] = link
						end
					end
				end
			end
			if next(observed.containers) then result.regions[source] = observed end
		end
	end
	byProvider[provider] = next(result.regions) and result or nil
	observations[id] = next(byProvider) and byProvider or nil
end

local function Character(key, record, current, profiles, nativeCharacters, imported)
	local details = record.details or {}
	local id, name, realm, world = ScopedCharacterIdentity(key, details, current)
	if not id then return end
	local native = nativeCharacters[key]
	local guid = details.guid or (key == current and UnitGUID and UnitGUID("player"))
	if native == record and imported and imported[key] then native = nil end
	local nativeDetails = native and native.details and not (imported and imported[key]) and native.details
	if not guid and nativeDetails then guid = nativeDetails.guid end
	local professionKey, level = nil, details.level
	if nativeDetails and (native == record or Text(guid) and Text(nativeDetails.guid) and guid == nativeDetails.guid) then
		professionKey = nativeDetails.professionKey
		if (issecretvalue and issecretvalue(level)) or type(level) ~= "number" or level <= 0 then level = nativeDetails.level end
	end
	local active = key == current
	local ledger = Inv.Ledger
	local money = ledger and ledger.GetDisplayWallet
		and ledger.GetDisplayWallet(id, record.money, active, nil, record.goldSeenAt) or record.money
	local configured = profiles[id] and profiles[id].roles or {}
	local effective = configured
	if configured.hidden == nil and details.show and details.show.inventory == false then
		effective = {}
		for role, enabled in pairs(configured) do effective[role] = enabled end
		effective.hidden = true
	end
	return {
		id = id, key = key, name = name, realm = realm, ruleset = world, faction = details.faction, class = details.class,
		level = level, money = money, lastObserved = details.lastObserved,
		selfFound = details.selfFound == true or nativeDetails and nativeDetails.selfFound == true,
		current = active, verified = active or native ~= nil and native == record,
		costOwner = Flux.AcquisitionCosts.OwnerForGUID(guid), guid = Text(guid) and guid or nil,
		professionKey = professionKey,
		roles = effective,
		group = profiles[id] and profiles[id].group,
		priority = profiles[id] and profiles[id].priority or 0,
		goldMinimum = profiles[id] and profiles[id].goldMinimum,
		goldMaximum = profiles[id] and profiles[id].goldMaximum,
		goldTemporary = profiles[id] and profiles[id].goldTemporary,
		goldAutoSend = profiles[id] and profiles[id].goldAutoSend,
		goldAutoRequest = profiles[id] and profiles[id].goldAutoRequest,
		goldAutoTraining = profiles[id] and profiles[id].goldAutoTraining,
		goldTraining = profiles[id] and profiles[id].goldTraining,
		goldRequest = profiles[id] and profiles[id].goldRequest,
		goldBanker = profiles[id] and profiles[id].goldBanker,
		goldSeenAt = native and native.goldSeenAt or record.goldSeenAt,
		provider = record,
	}
end

function Account.GetCharacters()
	local db, current = DB(), Store.GetCurrentCharacterName()
	local root = Store.GetSyncDB()
	local sync = root.SyndicatorSync
	local imported = sync and sync.data and sync.data.Characters
	local characters, byID = {}, {}
	for _, key in ipairs(Store.GetAllCharacters()) do
		local record = Store.GetCharacter(key)
		local row = record and Character(key, record, current, db.profiles, root.Characters, imported)
		if row then
			local previous = byID[row.id]
			if not previous or row.current or not previous.current and row.key < previous.key then
				byID[row.id] = row
			end
		end
	end
	for id, manual in pairs(db.manual) do
		local profile = db.profiles[id]
		if not byID[id] then
			byID[id] = { id = id, key = manual.key, name = manual.name, realm = manual.realm,
				faction = manual.faction, manual = true, verified = false, current = false,
				roles = profile and profile.roles or {}, group = profile and profile.group,
				priority = profile and profile.priority or 0 }
		end
	end
	for _, row in pairs(byID) do characters[#characters + 1] = row end
	table.sort(characters, function(a, b)
		if a.current ~= b.current then return a.current end
		if a.name ~= b.name then return a.name < b.name end
		return a.id < b.id
	end)
	return characters
end

function Account.CreateExchangePolicy()
	local context = ns.MailStorageContext
	local roster = context and context.MailStorageRecipients
	if not (roster and roster.ExchangePolicy) then
		if context and context.disabled then return function(row) return row.current or row.currentlyActive, false end end
		return
	end
	local _, _, realm = Store.GetCharacterFullName()
	local active = {realm = realm}
	roster.Capture(active)
	local exchange = roster.ExchangePolicy(active)
	return function(row)
		if row.current or row.currentlyActive then return true, true end
		if row.manual or row.stockUnverified or row.scopeVerified == false then return false, false end
		local details = row.provider and row.provider.details or {}
		if details.scopeVerified == false then return false, false end
		local sameAccount = row.sameAccount
		if sameAccount == nil then sameAccount = details.sameAccount end
		return exchange({
			client = row.client or details.client or active.client, region = row.region or details.region or active.region,
			realm = row.realm, ruleset = row.ruleset or row.realm, faction = row.faction,
			race = row.race or details.race, raceFile = details.raceFile, raceID = details.raceID,
			sameAccount = sameAccount ~= false, selfFound = row.selfFound == true,
		})
	end
end

function Account.GetReachableCharacters(includeAccountBound, exchange)
	exchange = exchange or Account.CreateExchangePolicy()
	local roster = Account.GetCharacters()
	if not exchange then return roster end
	local reachable = {}
	for _, row in ipairs(roster) do
		local ordinary, accountBound = exchange(row)
		if ordinary or includeAccountBound and accountBound then
			row.accountBoundOnly = not ordinary
			reachable[#reachable + 1] = row
		end
	end
	return reachable
end

function Account.ResolveMailRecipient(address, includeAccountBound)
	if not Text(address) then return end
	local resolve = Store.ResolveAccountRecipient
	local key = resolve and resolve(address)
	local normalized = not key and Store.NormalizeRecipient and Store.NormalizeRecipient(address)
	local match
	for _, row in ipairs(Account.GetReachableCharacters(includeAccountBound)) do
		if not row.current and not row.manual then
			if row.key == key then return row end
			if Text(normalized) and Text(row.key) and normalized:lower() == row.key:lower() then
				if match then return end
				match = row
			end
		end
	end
	return match
end

function Account.ResolveGoldMailRecipient(address)
	return Account.ResolveMailRecipient(address)
end

local function EnsureProfile(id)
	local db = DB()
	local profile = db.profiles[id] or { roles = {} }
	db.profiles[id] = profile
	return profile
end

local function Profile(id)
	for _, row in ipairs(Account.GetCharacters()) do
		if row.id == id then return EnsureProfile(id) end
	end
end

local function GoldRestockChanged()
	if ns.MailStorageContext and ns.MailStorageContext.Emit then ns.MailStorageContext:Emit("GOLD_RESTOCK_CHANGED") end
end

function Account.SetRole(id, role, enabled)
	local profile = roles[role] and Text(id) and Profile(id)
	if profile then
		profile.roles[role] = enabled == true
		if role == "gold" or role == "hidden" then GoldRestockChanged() end
		return true
	end
	return false
end

function Account.GetGoldRestockLimits()
	local profile = DB().profiles[Account.GetCurrentCharacterID()]
	if profile then return profile.goldMinimum, profile.goldMaximum end
end

function Account.GetGoldRestockOptions()
	return DB().profiles[Account.GetCurrentCharacterID()] or {}
end

function Account.SetGoldRestockOption(field, value)
	local id = Account.GetCurrentCharacterID()
	if not id then return false end
	local profile = EnsureProfile(id)
	if field == "goldAutoTraining" then
		value = value ~= false
		if not value then profile.goldTraining = nil end
	elseif field == "goldAutoSend" or field == "goldAutoRequest" then
		value = value == true or nil
	elseif field == "goldBanker" then
		if value ~= nil then
			if not Text(value) or value == id then return false end
			local banker = Profile(value)
			if not banker or not banker.roles.gold then return false end
		end
	elseif field == "goldRequest" or field == "goldTemporary" or field == "goldTemporaryHours" then
		if value ~= nil and (type(value) ~= "number" or value % 1 ~= 0 or value < 1
			or value > (field == "goldTemporaryHours" and 168 or 99999999999)) then return false end
		if field == "goldTemporary" and value and profile.goldMaximum and value <= profile.goldMaximum then return false end
		local now = GetServerTime and GetServerTime() or time and time()
		if field == "goldRequest" and value and profile.goldMaximum then
			local maximum, temporary = profile.goldMaximum, profile.goldTemporary
			if temporary and now and temporary.expires > now then maximum = math.max(maximum, temporary.amount) end
			if value > maximum then return false end
		end
		if field == "goldTemporary" then
			if value and not now then return false end
			value = value and {amount = value, expires = now + (profile.goldTemporaryHours or 2) * 3600}
		elseif field == "goldTemporaryHours" and now and profile.goldTemporary and profile.goldTemporary.expires > now then
			profile.goldTemporary.expires = now + (value or 2) * 3600
		end
	else
		return false
	end
	profile[field] = value
	GoldRestockChanged()
	return true
end

function Account.SetTrainerGoldQuote(trainer, costs, learned, wallet, now)
	local id = Account.GetCurrentCharacterID()
	if not id then return end
	local profile = EnsureProfile(id)
	if profile.goldAutoTraining == false then return end
	local training = profile.goldTraining or {quotes = {}}
	profile.goldTraining = training
	local prior, changed = training.quotes[trainer], false
	if prior then
		for spell, cost in pairs(prior.costs) do if costs[spell] ~= cost then changed = true; break end end
	end
	for spell, cost in pairs(costs) do
		if not prior or prior.costs[spell] ~= cost then changed = true; break end
	end
	for key, quote in pairs(training.quotes) do
		if quote.expires <= now then
			training.quotes[key] = nil
			changed = true
		elseif key ~= trainer then
			for spell in pairs(learned) do
				if quote.costs[spell] then quote.costs[spell], changed = nil, true end
			end
			if not next(quote.costs) then training.quotes[key] = nil end
		end
	end
	if next(costs) then
		training.quotes[trainer] = {costs = costs, expires = now + (profile.goldTemporaryHours or 2) * 3600}
	else
		training.quotes[trainer] = nil
	end
	if training.wallet ~= wallet and next(training.quotes) then changed = true end
	training.wallet, training.observed = wallet, now
	if not next(training.quotes) then profile.goldTraining = nil end
	if changed then GoldRestockChanged() end
end

function Account.GetGoldTrainingBudget(profile, now)
	local training = profile.goldAutoTraining ~= false and profile.goldTraining
	if not training then return end
	local prices, total = {}, 0
	for _, quote in pairs(training.quotes) do
		if quote.expires > now then
			for spell, cost in pairs(quote.costs) do prices[spell] = math.max(prices[spell] or 0, cost) end
		end
	end
	for _, cost in pairs(prices) do total = total + cost end
	if total > 0 then return total end
end

function Account.ObserveGoldRestockBalance(copper)
	if issecretvalue and issecretvalue(copper) or type(copper) ~= "number" then return end
	local profile = Account.GetGoldRestockOptions()
	if profile.goldRequest and copper >= profile.goldRequest then
		profile.goldRequest = nil
		GoldRestockChanged()
	end
end

function Account.SetGoldRestockLimit(field, amount)
	if field ~= "goldMinimum" and field ~= "goldMaximum" then return false end
	if amount ~= nil and (type(amount) ~= "number" or amount < 0 or amount % 1 ~= 0) then return false end
	local id = Account.GetCurrentCharacterID()
	if not id then return false end
	local profile = EnsureProfile(id)
	local minimum, maximum = profile.goldMinimum, profile.goldMaximum
	if field == "goldMinimum" then minimum = amount else maximum = amount end
	if minimum and maximum and minimum > maximum then return false end
	profile[field] = amount
	GoldRestockChanged()
	return true
end

function Account.GetGoldRestockHold(id)
	local holds = DB().goldRestockHolds
	return holds and holds[id]
end

function Account.SetGoldRestockHold(id, hold)
	local db = DB()
	db.goldRestockHolds = db.goldRestockHolds or {}
	db.goldRestockHolds[id] = hold
end

function Account.SetCharacterPreferences(id, group, priority)
	if group ~= nil and not Text(group) or type(priority) ~= "number" or priority % 1 ~= 0 then return false end
	local profile = Profile(id)
	if not profile then return false end
	profile.group = group
	profile.priority = priority
	return true
end

function Account.RegisterCharacter(key, faction)
	if not Text(key) then return end
	local name, realm = key:match("^(.+)%-(%S+)$")
	if not name then return end
	local identity, display, normalized = Inv.Ledger.GetCharacterIdentity(key, { character = name, realmNormalized = realm })
	if not identity or not normalized then return end
	if Flux.Client.isForever then
		local world = Inv.Ledger.FoldRealm(realm)
		if world ~= "pve" and world ~= "pvp" and world ~= "rp" and world ~= "rppvp" and world ~= "hc" then return end
		identity = identity .. "@" .. world
	end
	local id = Scope() .. ":" .. identity
	DB().manual[id] = { key = key, name = display, realm = normalized, faction = faction }
	return id
end

local function RemovalDependency(db, row)
	local id = row.id
	for _, target in pairs(db.overrides) do
		if id == target then return "destination" end
	end
	for _, category in pairs(db.categories) do
		for _, target in ipairs(category.destinations) do
			if id == target then return "destination" end
		end
	end
	if Account.HasStorageTransferDependency then
		if Account.HasStorageTransferDependency(id) then return "transfer" end
	elseif Account.GetStorageTransferPlan then
		local plan, index = Account.GetStorageTransferPlan()
		if plan then
			for i = index or 1, #plan.parcels do
				if plan.parcels[i].owner == id then return "transfer" end
			end
		end
	end
	local costs, storage = Flux.AcquisitionCosts, Flux.MailStorage
	if costs.HasPendingMailTransfer and costs.HasPendingMailTransfer(row.costOwner) then return "transfer" end
	if storage and storage.HasCharacterDependencies and storage.HasCharacterDependencies(row) then return "storage" end
	local actions = Account.actions
	if actions and actions.HasCharacterDependencies and actions.HasCharacterDependencies(id, row) then return "dependency" end
end

function Account.RemoveManualCharacter(id)
	local db = DB()
	if not db.manual[id] then return false, "observed" end
	for _, row in ipairs(Account.GetCharacters()) do
		if row.id == id then
			if not row.manual then return false, "observed" end
			local reason = RemovalDependency(db, row)
			if reason then return false, reason end
			break
		end
	end
	db.manual[id], db.profiles[id] = nil, nil
	return true
end

function Account.RemoveObservedCharacter(reviewed)
	if type(reviewed) ~= "table" or reviewed.manual or reviewed.current then return false, "current" end
	local current = Store.GetCurrentCharacterName()
	if not current then return false, "current" end
	local db, root = DB(), Store.GetSyncDB()
	local sync = root.SyndicatorSync
	local imported = sync and sync.data and sync.data.Characters
	local selected
	for _, key in ipairs(Store.GetAllCharacters()) do
		local record = Store.GetCharacter(key)
		local row = record and Character(key, record, current, db.profiles, root.Characters, imported)
		if row and row.id == reviewed.id then
			if row.current then return false, "current" end
			if selected then return false, "ambiguous" end
			selected = row
		end
	end
	if not selected or selected.key ~= reviewed.key or selected.provider ~= reviewed.provider
		or issecretvalue and (issecretvalue(selected.lastObserved) or issecretvalue(reviewed.lastObserved))
		or selected.lastObserved ~= reviewed.lastObserved then return false, "changed" end
	local reason = RemovalDependency(db, selected)
	if reason then return false, reason end
	if not Store.RemoveObservedCharacter then return false, "provider" end
	local removed, failure = Store.RemoveObservedCharacter(selected.key, selected.provider)
	if not removed then return false, failure end
	db.manual[reviewed.id], db.profiles[reviewed.id] = nil, nil
	if db.gearObservations then db.gearObservations[reviewed.id] = nil end
	Account.NotifyCategoryMetadataChanged()
	if Inv.Notify then Inv.Notify({bags = true, bank = true, equip = true, mail = true, auctions = true, currencies = true}) end
	return true
end

function Account.RegisterCategoryMetadataListener(key, listener)
	if not Text(key) or type(listener) ~= "function" then return false end
	categoryListeners[key] = listener
	return true
end

function Account.NotifyCategoryMetadataChanged()
	for _, listener in pairs(categoryListeners) do
		local ok, err = pcall(listener)
		if not ok then
			if geterrorhandler then geterrorhandler()(err) else error(err) end
		end
	end
end

function Account.RegisterActions(actions)
	if type(actions) ~= "table" or actions.version ~= 1 then return false end
	Account.actions = actions
	Account.NotifyCategoryMetadataChanged()
	return true
end

function Account.RegisterStockpileEditor(open, receive, minimumSize)
	if type(open) ~= "function" or receive ~= nil and type(receive) ~= "function" then return false end
	local width, height
	if type(minimumSize) == "table" then
		local w, h = minimumSize.width, minimumSize.height
		if type(w) == "number" and w > 0 and w < math.huge
			and type(h) == "number" and h > 0 and h < math.huge then
			width, height = w, h
		end
	end
	local editor = Account.stockpileEditor
	if editor and editor.open == open and editor.receive == receive
		and editor.width == width and editor.height == height then return true end
	Account.stockpileEditor = {open = open, receive = receive, width = width, height = height}
	Account.NotifyCategoryMetadataChanged()
	return true
end

local function SanitizeRule(rule)
	if type(rule) ~= "table" then return end
	local copy = {}
	for field, value in pairs(rule) do
		if field == "reagent" and type(value) == "boolean" then copy.reagent = value
		elseif field == "reagentType" and Text(value) and value:match("^%d+:%d+$") then copy.reagentType = value
		elseif fields[field] and (Text(value) or type(value) == "number") then copy[field] = value
		elseif field == "name" and Text(value) then copy.name = value:lower()
		else return end
	end
	if next(copy) then return copy end
end

local function CopyCategory(category)
	if type(category) ~= "table" or not Text(category.name) then return end
	local copy = { name = category.name, priority = tonumber(category.priority) or 0, include = {}, exclude = {}, destinations = {} }
	for _, key in ipairs({ "include", "exclude" }) do
		for _, rule in ipairs(category[key] or {}) do
			local result = SanitizeRule(rule)
			if not result then return end
			copy[key][#copy[key] + 1] = result
		end
	end
	for _, destination in ipairs(category.destinations or {}) do
		if not Text(destination) then return end
		copy.destinations[#copy.destinations + 1] = destination
	end
	if #copy.include > 0 then return copy end
end

function Account.GetCategorySettings(id)
	return CopyCategory(DB().categories[id])
end

function Account.ListCategories()
	local entries = {}
	for id, category in pairs(DB().categories) do
		entries[#entries + 1] = {id = id, name = category.name, priority = category.priority}
	end
	table.sort(entries, function(a, b)
		if a.name ~= b.name then return a.name < b.name end
		return a.id < b.id
	end)
	return entries
end

function Account.GetCharacterSummary(row, recipient)
	row = row or {}
	local level = row.current and UnitLevel and UnitLevel("player")
	if (issecretvalue and issecretvalue(level)) or type(level) ~= "number" or level <= 0 then level = row.level end
	local professions = Inv.Professions
	local key = row.current and professions and professions.GetCharacterKey and professions.GetCharacterKey()
	key = key or row.professionKey
	if not key and professions and professions.FindObservedCharacterKey and not row.manual
		and (row.verified or recipient and (recipient.eligible or recipient.normalEligible)) then
		local name, realm = row.name, recipient and recipient.realm or row.realm
		if Flux.Client.isForever then
			local names = Flux.PlayerName
			realm = names and names.GetRealmDisplay and names.GetRealmDisplay() or realm
			name = recipient and recipient.displayName or name
		end
		key = professions.FindObservedCharacterKey(name or recipient and recipient.displayName, realm)
	end
	if (issecretvalue and issecretvalue(level)) or type(level) ~= "number" or level <= 0 then
		level = key and professions and professions.GetObservedCharacterLevel and professions.GetObservedCharacterLevel(key)
	end
	if (issecretvalue and issecretvalue(level)) or type(level) ~= "number" or level <= 0 then level = nil end
	local primary, icons
	if not row.manual and key and professions and professions.ListPrimaryProfessions then
		primary, icons = professions.ListPrimaryProfessions(key)
	end
	return {level = level, professions = primary or {}, professionIcons = icons, professionsObserved = type(primary) == "table"}
end

function Account.GetCharacterDetails(row)
	local categories, professions = {}, {}
	local settings = DB().categories
	for _, entry in ipairs(Account.ListCategories()) do
		for _, id in ipairs(settings[entry.id].destinations) do
			if id == row.id then categories[#categories + 1] = entry.name; break end
		end
	end
	if not row.manual then
		local actions = Account.actions
		local source = actions and actions.GetCharacterProfessions and actions.GetCharacterProfessions(row.key, row.guid)
		local invProfessions = Inv.Professions
		local native = row.current and invProfessions and invProfessions.GetCharacterKey and invProfessions.GetCharacterKey()
		native = native or row.professionKey
		local cached = native and invProfessions and invProfessions.ListObservedProfessionNames
			and invProfessions.ListObservedProfessionNames(native)
		local seen = {}
		for _, rows in ipairs({source or {}, cached or {}}) do
			for _, entry in ipairs(rows) do
				if Text(entry.name) and not seen[entry.name] then
					seen[entry.name] = true
					professions[#professions + 1] = entry
				end
			end
		end
		table.sort(professions, function(left, right) return left.name < right.name end)
	end
	local bags, bank
	if not row.manual then bags, bank = Account.GetCharacterSpace(row.key) end
	local level = Account.GetCharacterSummary(row).level
	local provider = row.provider and row.provider.details
	return {categories = categories, professions = professions, bags = bags, bank = bank, level = level,
		class = row.class or provider and provider.className}
end

function Account.SetCategory(id, category)
	if not Text(id) then return false end
	local copy = CopyCategory(category)
	if not copy then return false end
	DB().categories[id] = copy
	categoryRevision = categoryRevision + 1
	Account.NotifyCategoryMetadataChanged()
	return true
end

function Account.GetItemDestination(identity)
	local exact = Flux.AcquisitionCosts.GetIdentity(identity)
	return exact and DB().overrides[exact]
end

function Account.SetItemDestination(identity, destination)
	identity = Flux.AcquisitionCosts.GetIdentity(identity)
	if not identity or destination ~= nil and not Text(destination) then return false end
	DB().overrides[identity] = destination
	return true
end

local function MatchesProfession(item, professions, value)
	if item.profession == value then return true end
	if not professions then return false end
	local id = tonumber(value)
	if id then return professions[id] ~= nil or professions[tostring(id)] ~= nil end
	if professions[value] then return true end
	-- Legacy scans can name a skill before its numeric ID is available.
	for _, name in pairs(professions) do if name == value then return true end end
	return false
end

local function Matches(item, rules, professions)
	for _, rule in ipairs(rules) do
		local matches = true
		for field, value in pairs(rule) do
			if field == "name" then
				if not Text(item.name) or not item.name:lower():find(value, 1, true) then matches = false; break end
			elseif field == "profession" then
				if not MatchesProfession(item, professions, value) then
					matches = false
					break
				end
			elseif item[field] ~= value then matches = false; break end
		end
		if matches then return true end
	end
end

local function FindCategory(item, categories, professions)
	local best, categoryID
	for id, category in pairs(categories) do
		if (not best or category.priority > best.priority or category.priority == best.priority and id < categoryID)
			and Matches(item, category.include, professions) and not Matches(item, category.exclude, professions) then
			best, categoryID = category, id
		end
	end
	if best then return categoryID, best.name end
end

function Account.GetCategory(item)
	local index = ProfessionIndex()
	return FindCategory(item, DB().categories, index and index[item.itemID])
end

local function StockpilePolicy(item)
	local actions = Account.actions
	if actions and actions.GetStockpilePolicy then return actions.GetStockpilePolicy(item) end
end

-- A route is an advisory destination. The existing mail owner still checks
-- actual attachment eligibility and a live draft before the player can send.
local storageRolePriority = {stockpile = 1, banker = 2, overflow = 3}

local function StorageDestination(item, eligible, mode, assigned, policy)
	local db, candidates, byID = DB(), {}, {}
	local bankerOnly, stockpileOnly = mode == "banker", mode == "stockpile"
	local categoryID = not bankerOnly and Account.GetCategory(item)
	local exact = not bankerOnly and item.identity and db.overrides[item.identity]
	local actions = Account.actions
	local preferred, overflow
	if policy then
		preferred, overflow = policy.destination, policy.overflow
	elseif not bankerOnly and actions then
		if actions.GetStockpilePolicy then
			policy = StockpilePolicy(item)
			if policy then preferred, overflow = policy.destination, policy.overflow end
		elseif actions.GetStockpileDestinations then
			preferred, overflow = actions.GetStockpileDestinations(item.itemID)
		end
	end
	for _, row in ipairs(Account.GetReachableCharacters()) do byID[row.id] = row end
	local origin = item.owner and byID[item.owner]
	local function MatchesPreset(id)
		local target = byID[id]
		return not stockpileOnly or target and target.roles.stockpile
	end
	if exact and MatchesPreset(exact) then
		candidates[#candidates + 1] = { id = exact, reason = "item", stockpile = stockpileOnly or nil }
	end
	if preferred then candidates[#candidates + 1] = { id = preferred, reason = "stockpile", stockpile = true } end
	if categoryID then
		for _, id in ipairs(db.categories[categoryID].destinations) do
			if MatchesPreset(id) then
				candidates[#candidates + 1] = { id = id, reason = categoryID, stockpile = stockpileOnly or nil }
			end
		end
	end
	if overflow then candidates[#candidates + 1] = { id = overflow, reason = "overflow", stockpile = true } end
	local preferStockpile = stockpileOnly or not bankerOnly and policy and policy.enabled ~= false
	local fallback = {}
	for id, row in pairs(byID) do
		local role
		if preferStockpile and row.roles.stockpile then
			role = "stockpile"
		elseif not stockpileOnly then
			if row.roles.banker then role = "banker"
			elseif not bankerOnly and row.roles.overflow then role = "overflow" end
		end
		if role then
			fallback[#fallback + 1] = {id = id, reason = role, priority = row.priority, stockpile = role == "stockpile" or nil}
		end
	end
	table.sort(fallback, function(a, b)
		if a.reason ~= b.reason then return storageRolePriority[a.reason] < storageRolePriority[b.reason] end
		if a.priority ~= b.priority then return a.priority > b.priority end
		return a.id < b.id
	end)
	for _, row in ipairs(fallback) do candidates[#candidates + 1] = row end
	for _, candidate in ipairs(candidates) do
		if origin and candidate.id == origin.id then return nil, "at-destination" end
		local target = byID[candidate.id]
		if target and not target.roles.hidden and not target.manual then
			if assigned then return target, candidate.reason end
			-- A banker's existing stock is never automatically routed onward
			-- through a fallback. Desired ownership is independent of origin.
			if origin and (origin.roles.banker or origin.roles.overflow or origin.roles.stockpile)
				and (candidate.reason == "banker" or candidate.reason == "overflow") then return nil, "already-stored" end
			local free = Account.GetCharacterSpace(target.key)
			if free ~= 0 and (not eligible or eligible(target)) then return target, candidate.reason, free, candidate.stockpile end
		end
	end
end

function Account.GetStorageDestination(item, eligible, mode)
	return StorageDestination(item, eligible, mode)
end

local function ItemData(link, id)
	local key = link or id
	if not key then return {} end
	local fields = metadata[key]
	if fields then return fields end
	local getter = C_Item and C_Item.GetItemInfo or GetItemInfo
	if not getter then return {} end
	local name, _, quality, _, _, className, subclassName, _, _, icon, _, class, subclass, bind, expansion, _, reagent = getter(key)
	if issecretvalue and issecretvalue(reagent) or type(reagent) ~= "boolean" then reagent = nil end
	if issecretvalue and issecretvalue(bind) or type(bind) ~= "number" then bind = nil end
	local reagentType
	if (reagent == true or tradeGoods or reagentClass) and not (issecretvalue and issecretvalue(class))
		and (reagent == true or class == tradeGoods or class == reagentClass)
		and not (issecretvalue and issecretvalue(subclass)) and type(class) == "number" and class >= 0 and class % 1 == 0
		and type(subclass) == "number" and subclass >= 0 and subclass % 1 == 0 then
		local types = reagentTypes[class]
		if not types then types = {}; reagentTypes[class] = types end
		reagentType = types[subclass]
		if not reagentType then
			reagentType = ("%d:%d"):format(class, subclass)
			types[subclass] = reagentType
		end
	end
	fields = { name = name, quality = quality, class = class, subclass = subclass, expansion = expansion, reagent = reagent,
		className = className, subclassName = subclassName, icon = icon, reagentType = reagentType, bind = bind }
	if Text(name) then
		if metadataCount >= 32768 then metadata, metadataCount = {}, 0 end
		metadata[key] = fields
		metadataCount = metadataCount + 1
	end
	return fields
end

local function CategoryItem(itemID, link, identity)
	local data = ItemData(link, itemID)
	return { itemID = itemID, identity = identity or Flux.AcquisitionCosts.GetIdentity(link),
		name = data.name, class = data.class, subclass = data.subclass,
		expansion = data.expansion, quality = data.quality, reagent = data.reagent, reagentType = data.reagentType }
end

function Account.ClassifyItem(itemID, link)
	return Account.GetCategory(CategoryItem(itemID, link))
end

-- Resolve configured ownership independently of a shipment's source or bag space.
function Account.GetAssignedStorageDestination(item, policy)
	local qualified = CategoryItem(item.itemID, item.link or item.identity, item.identity)
	return StorageDestination(qualified, nil, nil, true, policy)
end

local function ObservedSoulbound(fact, bind, source)
	local accountBound = fact.accountBound
	if bind == accountBind or bind == battleNetBind
		or not (issecretvalue and issecretvalue(accountBound)) and accountBound == true then return false end
	local bound = fact.isBound
	if not (issecretvalue and issecretvalue(bound)) and type(bound) == "boolean" then return bound end
	-- Older observations retain item links but may lack a slot binding flag.
	if bind == bindOnAcquire or source == "equipped" and (bind == bindOnEquip or bind == warboundUntilEquipped) then
		return true
	end
end

local function AccountMailable(fact, bind)
	if bind == accountBind or bind == battleNetBind then return true end
	local bound, accountBound = fact.isBound, fact.accountBound
	if issecretvalue and (issecretvalue(bound) or issecretvalue(accountBound)) then return false end
	if bind == warboundUntilEquipped then return bound == false or bound ~= true and accountBound == true end
	return accountBound == true
end

function Account.IsAccountMailableItem(fact)
	if type(fact) ~= "table" then return false end
	local link = fact.link or fact.itemLink
	if not Text(link) then return false end
	local itemID = tonumber(link:match("item:(%d+)"))
	return itemID ~= nil and AccountMailable(fact, ItemData(link, itemID).bind)
end

local expiringSources = { mail = true, storage = true, transit = true, incoming = true }

function Account.Snapshot(previous, changed)
	local exchange = Account.CreateExchangePolicy()
	local result = { version = Account.version, provider = Inv.GetSource(),
		characters = Account.GetReachableCharacters(true, exchange), items = {}, sources = {} }
	local eligibleGuilds = exchange and {}
	local categories = DB().categories
	local professions = ProfessionIndex()
	result.professionIndex, result.categoryRevision = professions, categoryRevision
	local now = GetServerTime and GetServerTime()
	local syndicator = result.provider == "syndicator" and _G.Syndicator
	local constants = syndicator and syndicator.Constants
	local ammoSlot = (_G.INVSLOT_AMMO or 0)
		+ (result.provider == "syndicator" and (constants and constants.EquippedInventorySlotOffset or 1) or 0)
	local bagIndexes = { bags = constants and constants.AllBagIndexes, bank = constants and constants.AllBankIndexes,
		warband = constants and constants.AllWarbandIndexes }
	result.bankSlotsQualified = result.provider ~= "syndicator" or bagIndexes.bank ~= nil
	result.warbandSlotsQualified = result.provider ~= "syndicator" or bagIndexes.warband ~= nil
	local function ContainerID(source, key)
		if result.provider ~= "syndicator" or not bagIndexes[source] then
			if source ~= "bags" or result.provider ~= "syndicator" then return key end
			return nil
		end
		return bagIndexes[source][key]
	end
	local scope = {}
	for _, character in ipairs(result.characters) do scope[character.id] = character.accountBoundOnly and "account" or "ordinary" end
	result.exchangeOwners = scope
	local incremental = previous and changed and previous.provider == result.provider and previous.exchangeOwners
		and previous.professionIndex == professions and previous.categoryRevision == categoryRevision
	if incremental then
		for id, mode in pairs(scope) do if previous.exchangeOwners[id] ~= mode then incremental = false; break end end
		if incremental then
			for id in pairs(previous.exchangeOwners) do if not scope[id] then incremental = false; break end end
		end
	end
	local expiryDue = previous and previous.nextItemExpiry and now and previous.nextItemExpiry <= now
	local function Refreshes(source)
		return not incremental or changed[source] or source == "equipped" and changed.equip
			or expiryDue and expiringSources[source]
			or (source == "mail" or source == "transit" or source == "incoming") and (changed.mail or changed.storage)
	end
	local function AddObservation(row)
		result.items[#result.items + 1] = row
		result.sources[row.source] = true
		if row.expiresAt and expiringSources[row.source] then
			result.nextItemExpiry = math.min(result.nextItemExpiry or row.expiresAt, row.expiresAt)
		end
	end
	if incremental then
		for _, row in ipairs(previous.items) do
			if row.source ~= "auctions" and not Refreshes(row.source) then
				AddObservation(row)
			end
		end
	end
	local function AddSlots(slots, source, owner, container, observedAt)
		for slot, fact in pairs(slots or {}) do
			if type(fact) == "table" and (source ~= "equipped" or slot ~= ammoSlot) then
				local link = fact.link or fact.itemLink
				if not Text(link) then link = nil end
				local id = fact.itemID
				if issecretvalue and issecretvalue(id) then id = nil end
				id = tonumber(id) or link and tonumber(link:match("item:(%d+)"))
				local quantity = fact.count or fact.itemCount or fact.quantity
				local expiry = fact.expiresAt or fact.expirationTime
				if issecretvalue and issecretvalue(expiry) or type(expiry) ~= "number"
					or expiry ~= expiry or expiry <= 0 or expiry >= math.huge then expiry = nil end
				local expired = expiringSources[source] and now and expiry and expiry <= now
				if type(id) == "number" and type(quantity) == "number"
					and not (issecretvalue and issecretvalue(quantity)) and quantity > 0 and not expired then
					local identity = Flux.AcquisitionCosts.GetIdentity(link)
					if source == "mail" and fact.auctionDelivery and fact.auctionCommodity == true then
						local getInfo = Flux.Item and Flux.Item.GetInfo
						local canonical = getInfo and Flux.AcquisitionCosts.GetIdentity(select(2, getInfo(id)))
						identity = canonical or identity or "item:" .. id
					end
					local data = ItemData(link, id)
					local soulbound = ObservedSoulbound(fact, data.bind, source)
					if not owner or not owner.accountBoundOnly or AccountMailable(fact, data.bind) and not soulbound then
						local location = source == "mail"
							and (fact.networkReference and "transit" or (fact.auctionDelivery or fact.providerPending) and "incoming")
							or source == "transit" and fact.arrived and "mail" or source
						local row = { itemID = id, identity = identity, link = link, quantity = quantity,
							owner = owner and owner.id, character = owner and owner.name, source = location,
							container = container, slot = slot, observedAt = observedAt, expiresAt = expiry,
							costReference = fact.storageCostReference or fact.networkReference,
							name = data.name, icon = fact.icon or fact.iconTexture or data.icon,
							quality = fact.quality or data.quality, bound = fact.isBound,
							soulbound = soulbound,
							class = data.class, subclass = data.subclass, expansion = data.expansion,
							className = data.className, subclassName = data.subclassName, reagent = data.reagent,
							reagentType = data.reagentType, professions = professions and professions[id] }
						row.categoryID, row.category = FindCategory(row, categories, row.professions)
						AddObservation(row)
					end
				end
			end
		end
	end
	local transit, storage = Inv.MailTransit, Flux.MailStorage
	local readTransit = transit and Refreshes("mail") and transit.GetReader()
	local readMailbox = transit and Refreshes("mail") and transit.GetMailboxReader(result.provider)
	local storedByOwner, storedParcels = {}, {}
	if storage and (Refreshes("storage") or transit and Refreshes("mail")) then
		local names, byID = {}, {}
		for _, character in ipairs(result.characters) do
			byID[character.id] = character
			local guid = character.guid or character.costOwner and character.costOwner:match("(Player%-.+)$")
			if guid then names[guid] = character end
			if character.key then names[character.key] = character end
		end
		for _, character in ipairs(exchange and storage.Characters and storage.Characters(true) or {}) do
			local ordinary, accountBound = exchange(character)
			if not names[character.key] and (ordinary or accountBound) then
				-- Syndicator can omit the GUID of a character with observed storage.
				local realm = character.ruleset or character.realm
				local id = character.sameAccount == true and Text(realm) and Text(character.name)
					and ScopedCharacterIdentity(character.key, {character = character.name,
						realmNormalized = realm, ruleset = character.ruleset}, nil)
				local known = id and byID[id]
				if known and known.faction == character.faction and (not known.guid or known.guid == character.key) then
					names[character.key] = known
				else
					names[character.key] = {id = character.key, name = character.name, accountBoundOnly = not ordinary}
				end
			end
		end
		for _, fact in ipairs(storage.Inventory(transit ~= nil)) do
			local owner = names[fact.owner]
			if not owner and not exchange then owner = {id = fact.owner, name = storage.GetCharacterName(fact.owner)} end
			if owner then
				local source = fact.relay and "transit" or "storage"
				if Refreshes(source) then AddSlots({ [fact.slot or 0] = fact }, source, owner, fact.parcelID) end
				if transit and Refreshes("mail") then
					local list = storedByOwner[owner.id]
					if not list then
						list, storedParcels[owner.id] = {}, {}
						storedByOwner[owner.id] = list
					end
					list[#list + 1] = fact
					if fact.parcelID then
						local parcels = storedParcels[owner.id]
						parcels[fact.parcelID] = parcels[fact.parcelID] or {}
						table.insert(parcels[fact.parcelID], fact)
					end
				end
			end
		end
	end
	local ledger = Inv.Ledger
	for _, character in ipairs(result.characters) do
		if character.current then result.currentOwner = character.id end
		local record = character.provider or {}
		character.wallet = {money = record.money, observedAt = record.goldSeenAt,
			identity = ledger and ledger.GetCharacterIdentity and ledger.GetCharacterIdentity(character.key, record.details)}
		local guild = record.details and record.details.guild
		if eligibleGuilds and not character.accountBoundOnly and Text(guild) then eligibleGuilds[guild] = true end
		for source in pairs(sources) do
			local data = source == "bank" and BankData(record) or record[source]
			local observedAt = GearRegionStamp(record, source)
			if transit and source == "mail" and Refreshes(source) then
				local completeAt
				data, completeAt = readMailbox(character, data)
				data = transit.WithoutStoredMail(data, storedByOwner[character.id],
					result.provider == "builtin" and Flux.Client.isForever)
				if readTransit then
					AddSlots(readTransit(character.id, data, storedParcels[character.id], completeAt), "transit", character)
				end
			end
			if Refreshes(source) and type(data) == "table" then
				if containers[source] then
					for container, slots in pairs(data) do
						if type(slots) == "table" then
							AddSlots(slots.slots or slots, source, character, ContainerID(source, container), observedAt)
						end
					end
				else
					AddSlots(data, source, character, nil, observedAt)
				end
			end
		end
		character.provider = nil
	end
	if Refreshes("warband") and Inv.HasWarband() then
		local warband = Store.GetWarband()
		for container, slots in pairs(warband and warband.bank or {}) do
			if type(slots) == "table" then AddSlots(slots.slots or slots, "warband", nil, ContainerID("warband", container)) end
		end
	end
	if Refreshes("guild") then
		for _, guild in ipairs(Store.GetAllGuilds()) do
			if not eligibleGuilds or eligibleGuilds[guild] then
				local record = Store.GetGuild(guild)
				for tab, items in pairs(record and record.bank or {}) do
					if type(items) == "table" and items.isViewable ~= false then
						AddSlots(items.slots or items, "guild", {name = guild}, tab)
					end
				end
			end
		end
	end
	return result
end

local stockSources = { bags = true, bank = true, warband = true }

local function StockpileSource(source)
	return stockSources[source] or source == "storage"
end
local statusTerms = { reserved = true, available = true, protected = true, expires = true, stockpile = true }

local function StockStatusQuery(query)
	local term, remainder = query:match("^is:(%a+)%s*(.*)$")
	if statusTerms[term] then return term, remainder end
	if statusTerms[query] then return query, query end
	return nil, query
end

function Account.GetStockStatusQuery(query)
	local status = StockStatusQuery((query or ""):lower())
	return status
end

local function StockScope(row)
	local source = row.source == "storage" and "mail" or row.source
	if source == "warband" then return "", source end
	if row.owner and (stockSources[source] or source == "mail") then return row.owner, source end
end

local function StockReader(snapshot, craftOnly)
	local actions = Account.actions
	local factory
	if actions then
		if craftOnly then factory = actions.GetCraftStockHolds else factory = actions.GetStockHolds end
	end
	local read = factory and factory()
	if not snapshot.stockRows then
		local index = {}
		for _, row in ipairs(snapshot.items) do
			if StockScope(row) then
				local rows = index[row.itemID]
				if not rows then rows = {}; index[row.itemID] = rows end
				rows[#rows + 1] = row
			end
		end
		snapshot.stockRows = index
	end
	local keys = {}
	for _, owner in ipairs(snapshot.characters) do keys[owner.id] = owner.key end
	return function(scope, location, id)
		if not actions then return 0, 0 end
		if read and (scope == "" or keys[scope]) then return read(keys[scope], location, id) end
	end
end

local function ReadStockQuantities(snapshot, group, read, details)
	local buckets, selected, touched = {}, {}, {}
	for _, row in ipairs(group.stacks) do
		selected[row] = true
		local scope = StockScope(row)
		if scope then touched[scope] = true end
	end
	for _, row in ipairs(snapshot.stockRows[group.item.itemID] or {}) do
		local scope, source = StockScope(row)
		if touched[scope] then
			local sources = buckets[scope]
			if not sources then sources = {}; buckets[scope] = sources end
			local count = sources[source]
			if not count then count = { total = 0, selected = 0 }; sources[source] = count end
			count.total = count.total + row.quantity
			if selected[row] then count.selected = count.selected + row.quantity end
		end
	end
	local reservedMin, reservedMax, supply, unknown = 0, 0, 0, false
	for scope, sources in pairs(buckets) do
		local shared, availableForMax, availableForMin, outsideSelection, knownContainers = 0, 0, 0, 0, 0
		for source, count in pairs(sources) do
			local direct, joint = read(scope, source, group.item.itemID)
			if count.selected > 0 then
				supply = supply + count.selected
				if direct == nil then unknown = true end
			end
			if direct ~= nil then
				local outside = count.total - count.selected
				local least = math.max(0, math.min(direct, count.total) - outside)
				local most = math.min(direct, count.selected)
				reservedMin = reservedMin + least
				reservedMax = reservedMax + most
				if source == "bags" or source == "bank" then
					shared = math.max(shared, joint or 0)
					availableForMax = availableForMax + count.selected - most
					availableForMin = availableForMin + count.selected - least
					outsideSelection = outsideSelection + math.max(0, outside - direct)
					knownContainers = knownContainers + 1
				end
			end
		end
		-- With both locations qualified, holds that cannot fit outside the
		-- selection must consume its remaining units.
		if knownContainers == 2 then
			reservedMin = reservedMin + math.min(availableForMin, math.max(0, shared - outsideSelection))
		end
		reservedMax = reservedMax + math.min(shared, availableForMax)
	end
	if supply > 0 then
		details.reservedMin = reservedMin
		if not unknown then
			details.reservedMax = reservedMax
			details.availableMin = supply - reservedMax
			details.availableMax = supply - reservedMin
		end
	end
end

function Account.GetCraftCommitment(snapshot, group)
	if not (Account.actions and Account.actions.GetCraftStockHolds) then return end
	local details = {}
	ReadStockQuantities(snapshot, group, StockReader(snapshot, true), details)
	return details.reservedMin, details.reservedMax
end

local function GearProtectionReader(snapshot)
	local respec = _G.FluxRespec
	local lock = respec and respec.GearSetLock
	local read = snapshot.currentOwner and lock and lock.GetObservedProtectionReader and lock.GetObservedProtectionReader()
	local saved = DB().gearObservations
	if not read and not saved then return end
	local offline = {}
	for _, owner in ipairs(saved and snapshot.characters or {}) do
		local entry = saved[owner.id] and saved[owner.id][snapshot.provider]
		if owner.id ~= snapshot.currentOwner and entry and entry.provider == snapshot.provider and entry.key == owner.key
			and (not entry.guid or not owner.guid or entry.guid == owner.guid) then offline[owner.id] = entry.regions end
	end
	local constants = snapshot.provider == "syndicator" and _G.Syndicator and _G.Syndicator.Constants
	local equippedOffset = snapshot.provider == "syndicator" and (constants and constants.EquippedInventorySlotOffset or 1) or 0
	return function(row)
		local source = row.source
		if source == "warband" and not snapshot.warbandSlotsQualified or source == "bank" and not snapshot.bankSlotsQualified
			or not Text(row.link) or type(row.slot) ~= "number"
			or (source ~= "equipped" and type(row.container) ~= "number") then return end
		local slot = source == "equipped" and row.slot - equippedOffset or row.slot
		if source == "warband" or row.owner == snapshot.currentOwner then
			return read and read(source, row.container, slot, row.link)
		end
		local regions = offline[row.owner]
		local observed = regions and regions[source]
		local slots = observed and observed.containers[source == "equipped" and 0 or row.container]
		if slots and observed.stamp == row.observedAt and slots[slot] == row.link then return observed.at end
	end
end

function Account.GetItemDetails(snapshot, group, read, gear)
	local item = group.item
	local policy = StockpilePolicy(item)
	local details = { policy = policy, stockpile = 0 }
	local junk, restock = _G.FluxJunk, Flux.RestockPolicy
	details.useful = junk and junk.IsExplicitUseful and junk.IsExplicitUseful(item.itemID)
	details.policyProtected = restock and restock.IsCraftMaterialProtected and restock.IsCraftMaterialProtected(item.itemID)
	if gear == nil then gear = GearProtectionReader(snapshot) end
	for _, row in ipairs(group.stacks) do
		if row.soulbound then details.soulbound = true end
		local gearStatus = gear and gear(row)
		if gearStatus == true then
			details.gearProtected = (details.gearProtected or 0) + row.quantity
		elseif gearStatus then
			details.gearProtectedObserved = (details.gearProtectedObserved or 0) + row.quantity
		end
		if expiringSources[row.source] and row.expiresAt
			and (not details.expiresAt or row.expiresAt < details.expiresAt) then details.expiresAt = row.expiresAt end
		if policy and StockpileSource(row.source) then details.stockpile = details.stockpile + row.quantity end
	end
	if read ~= false then ReadStockQuantities(snapshot, group, read or StockReader(snapshot), details) end
	return details
end

local function MatchesStatus(details, status)
	if status == "reserved" then return (details.reservedMin or 0) > 0 end
	if status == "available" then return (details.availableMin or 0) > 0 end
	if status == "protected" then
		return details.useful or details.policyProtected or details.soulbound or details.gearProtected or details.gearProtectedObserved
	end
	return status == "expires" and details.expiresAt ~= nil
end

local function MatchesStockpileDestination(owner, query)
	return owner and (Text(owner.name) and owner.name:lower():find(query, 1, true)
		or Text(owner.key) and owner.key:lower():find(query, 1, true))
end

function Account.GetObservedCostSummary(group, owners, cache)
	local identity = group.item.identity
	if not identity then return end
	local costs = Flux.AcquisitionCosts
	local known, unknown, copper = 0, 0, 0
	local seen = {}
	for _, row in ipairs(group.stacks) do
		local character = owners[row.owner]
		local owner = character and character.costOwner
		if row.source == "warband" then
			owner = costs.GetWarbandOwner()
		elseif row.source == "storage" or row.source == "transit" then
			owner = costs.GetMailCostOwner(row.costReference, identity, owner)
		elseif row.source ~= "bags" and row.source ~= "bank" and row.source ~= "equipped"
			and row.source ~= "mail" and row.source ~= "incoming" then
			owner = nil
		end
		if owner and not seen[owner] then
			seen[owner] = true
			local summary = cache and cache[owner]
			if summary == nil then
				summary = costs.GetStockSummary(identity, owner) or false
				if cache then cache[owner] = summary end
			end
			if summary then
				known, unknown = known + summary.known, unknown + summary.unknown
				copper = copper + (summary.remainingCopper or 0)
			end
		end
	end
	if known + unknown > 0 then
		return {known = known, unknown = unknown, remainingCopper = known > 0 and copper or nil,
			unitCopper = known > 0 and math.floor(copper / known) or nil}
	end
end

function Account.GetReachableCostSummary(snapshot, group)
	local costs = Flux.AcquisitionCosts
	local current, warband = costs.GetCurrentOwner(), costs.GetWarbandOwner()
	local scope, observed = {}, {}
	if current then scope[current] = true end
	if warband then scope[warband] = true end
	for _, row in ipairs(group.stacks) do
		if row.owner then observed[row.owner] = true end
	end
	for _, owner in ipairs(snapshot.characters) do
		if owner.costOwner and (not owner.accountBoundOnly or observed[owner.id]) then
			scope[owner.costOwner] = true
		end
	end
	if next(scope) then return costs.GetStockSummary(group.item.identity, scope) end
end

function Account.GetStockpileHistory(identity)
	local costs = Flux.AcquisitionCosts
	local matches = costs.CreateStockIdentityMatcher(identity)
	if not matches then return {} end
	local owners, addresses = {}, {}
	local warband = costs.GetWarbandOwner()
	if warband then owners[warband] = ACCOUNT_BANK_TAB_BANK_NAME or "Warband Bank" end
	for _, row in ipairs(Account.GetReachableCharacters(true)) do
		if row.costOwner and not row.accountBoundOnly then
			owners[row.costOwner] = row.key
			addresses[row.key:lower()] = row.key
		end
	end
	local rows = costs.GetStockHistory(matches, owners)
	local history = Account.GetStorageTransferHistory
	for _, parcel in ipairs(history and history() or {}) do
		local at = parcel.receivedAt or parcel.sentAt
		local sender, recipient
		if parcel.senderCostOwner then sender = owners[parcel.senderCostOwner]
		elseif Text(parcel.sender) then sender = addresses[parcel.sender:lower()] end
		if parcel.recipientCostOwner then recipient = owners[parcel.recipientCostOwner]
		elseif Text(parcel.recipient) then recipient = addresses[parcel.recipient:lower()] end
		if at and sender and recipient and not parcel.unverified then
			local quantity = 0
			for key, count in pairs(parcel.items or {}) do
				if matches(key) then quantity = quantity + count end
			end
			if quantity > 0 then
				rows[#rows + 1] = {at = at, kind = parcel.direction or "sent", owner = sender,
					destination = recipient, quantity = quantity}
			end
		end
	end
	table.sort(rows, function(a, b)
		if a.at ~= b.at then return a.at > b.at end
		return a.kind < b.kind
	end)
	return rows
end

function Account.Query(snapshot, filter)
	local result, groups, owners = {}, {}, {}
	local identities
	if not filter.physical then
		identities = {}
		for _, row in ipairs(snapshot.items) do
			if row.identity then
				local previous = identities[row.itemID]
				-- Linkless observations can join a single known variant. Keep
				-- their quantity separate if several variants are possible.
				if previous == nil or previous == row.identity then
					identities[row.itemID] = row.identity
				else
					identities[row.itemID] = false
				end
			end
		end
	end
	local query = (filter.query or ""):lower()
	local status, searchText = StockStatusQuery(query)
	local plainStatus = status ~= nil and searchText == query
	local stockpileStatus = status == "stockpile"
	local policies = (stockpileStatus or filter.source == "stockpile") and {}
	query = searchText
	for _, owner in ipairs(snapshot.characters) do owners[owner.id] = owner end
	for _, row in ipairs(snapshot.items) do
		local owner = owners[row.owner]
		local stockpile
		if policies then
			local key = row.identity or row.itemID
			stockpile = policies[key]
			if stockpile == nil then
				stockpile = StockpilePolicy(row) or false
				policies[key] = stockpile
			end
		end
		if (filter.showSoulbound == true or not row.soulbound)
			and (not filter.owner or filter.owner == row.owner) and (not filter.role or owner and owner.roles[filter.role])
			and (not owner or filter.role == "hidden" or not owner.roles.hidden or filter.owner == row.owner)
			and (not filter.source or filter.source == row.source
				or filter.source == "stockpile" and stockpile and StockpileSource(row.source))
			and (not stockpileStatus or plainStatus or stockpile)
			and (not filter.faction or owner and owner.faction == filter.faction)
			and (not filter.realm or owner and owner.realm == filter.realm)
			and (not filter.group or owner and owner.group == filter.group)
			and (not filter.category or filter.category == row.categoryID) then
			local search = row.search
			if not search and query ~= "" then
				local words = { row.name or "", tostring(row.itemID), row.category or "", row.className or "",
					row.subclassName or "", row.character or "", row.source, tostring(row.quality or ""),
					tostring(row.expansion or "") }
				if row.professions then
					for _, name in pairs(row.professions) do words[#words + 1] = name end
				end
				search = table.concat(words, " "):lower()
				row.search = search
			end
			local textMatch = query == "" or search:find(query, 1, true) ~= nil
			if stockpileStatus and stockpile and not textMatch then
				textMatch = MatchesStockpileDestination(owners[stockpile.destination], query)
					or MatchesStockpileDestination(owners[stockpile.overflow], query)
			end
			if textMatch or plainStatus and (not stockpileStatus or stockpile) then
				local key = identities and (row.identity or identities[row.itemID] or row.itemID)
				local group = key and groups[key]
				if not group then
					group = { item = row, quantity = 0, stacks = {}, index = #result + 1 }
					result[#result + 1] = group
					if key then groups[key] = group end
				elseif row.identity and not group.item.identity then
					group.item = row
				end
				group.quantity = group.quantity + row.quantity
				group.stacks[#group.stacks + 1] = row
				if plainStatus and textMatch then group.textMatch = true end
				if row.expiresAt and (not group.expiresAt or row.expiresAt < group.expiresAt) then
					group.expiresAt = row.expiresAt
				end
			end
		end
	end
	if status and not stockpileStatus then
		local read = (status == "available" or status == "reserved") and StockReader(snapshot) or false
		local gear = status == "protected" and GearProtectionReader(snapshot) or false
		local kept = 0
		for _, group in ipairs(result) do
			if group.textMatch or MatchesStatus(Account.GetItemDetails(snapshot, group, read, gear), status) then
				kept = kept + 1
				result[kept] = group
			end
		end
		for index = #result, kept + 1, -1 do result[index] = nil end
	end
	if filter.sort == "historical" or filter.sort == "market" then
		local cache = {}
		for _, group in ipairs(result) do
			local row = group.item
			local key = row.identity or row.itemID
			local estimate
			if filter.sort == "market" then
				estimate = cache[key]
				if estimate == nil then
					local actions = Account.actions
					estimate = actions and actions.GetMarketEstimate and actions.GetMarketEstimate(row)
					cache[key] = estimate or false
				end
			elseif row.identity then
				local byOwner = cache[key] or {}
				cache[key] = byOwner
				local costs = Account.GetObservedCostSummary(group, owners, byOwner)
				estimate = costs and costs.unitCopper
			end
			group.sortCost = estimate or nil
		end
	end
	table.sort(result, function(a, b)
		if filter.sort == "quantity" and a.quantity ~= b.quantity then return a.quantity > b.quantity end
		if filter.sort == "quality" and a.item.quality ~= b.item.quality then return (a.item.quality or -1) > (b.item.quality or -1) end
		if filter.sort == "expiration" then
			local expiryA = a.expiresAt or math.huge
			local expiryB = b.expiresAt or math.huge
			if expiryA ~= expiryB then return expiryA < expiryB end
		end
		if filter.sort == "category" and a.item.category ~= b.item.category then return (a.item.category or "") < (b.item.category or "") end
		if filter.sort == "character" and a.item.character ~= b.item.character then return (a.item.character or "") < (b.item.character or "") end
		if a.sortCost ~= b.sortCost then return (a.sortCost or -1) > (b.sortCost or -1) end
		local nameA, nameB = a.item.name or "", b.item.name or ""
		if nameA ~= nameB then return nameA < nameB end
		if a.item.itemID ~= b.item.itemID then return a.item.itemID < b.item.itemID end
		return a.index < b.index
	end)
	return result
end
