-- Inventory/Ledger.lua — gold / currency across characters for status bars.
local addonName, ns = ...
local Flux = ns.Flux
local Inv = Flux.Inventory
local Store = Inv.Store

local Ledger = {}
Inv.Ledger = Ledger

local SHARED_CURRENCIES = {
	[2032] = true, -- Trader's Tender
	[3292] = true, -- Infinite Knowledge
}

local function SplitKey(key)
	if type(key) ~= "string" then
		return nil, nil
	end
	local PN = Flux and Flux.PlayerName
	if PN and PN.SplitCharKey then
		return PN.SplitCharKey(key)
	end
	return key:match("^(.+)%-([^-]+)$")
end

local function Text(value)
	if type(value) == "string" then
		local trimmed = value:match("^%s*(.-)%s*$")
		if trimmed ~= "" and trimmed ~= "?" then return trimmed end
	end
end

local function RegionalNames()
	local names = Flux.PlayerName
	return names and names.UsesRegionalUniqueNames and names.UsesRegionalUniqueNames()
end

function Ledger.FoldRealm(realm)
	return (Text(realm) or ""):gsub("[%s%-]+", ""):lower()
end

local function FoldName(name)
	return name:gsub("%s*%-%s*", "-"):gsub("%s+", "-"):lower()
end

local function CharacterIdentity(key, details, regional)
	details = details or {}
	local name = Text(details.character)
	local realm = Text(details.realmNormalized)
	if not name or not realm then
		local keyName, keyRealm = SplitKey(key)
		name = name or Text(keyName)
		realm = realm or Text(keyRealm) or Text(details.realm)
	end
	if not name then return nil end
	local foldedName = FoldName(name)
	if regional then return foldedName, name, realm end
	local foldedRealm = Ledger.FoldRealm(realm)
	if foldedRealm ~= "" then return foldedName .. "@" .. foldedRealm, name, realm end
end

function Ledger.GetCharacterIdentity(key, details)
	return CharacterIdentity(key, details, RegionalNames())
end

local rulesets = { pve = "PvE", pvp = "PvP", rp = "RP", rppvp = "RPPvP", hc = "HC" }

function Ledger.GetCurrentRuleset()
	if not RegionalNames() then return nil end
	local rule = Enum and Enum.GameRule
	local active = C_GameRules and C_GameRules.IsGameRuleActive
	if not (rule and active and rule.PvPRuleset and rule.RPRuleset and rule.HardcoreRuleset) then return nil end
	local pvp, rp, hardcore = active(rule.PvPRuleset), active(rule.RPRuleset), active(rule.HardcoreRuleset)
	if issecretvalue and (issecretvalue(pvp) or issecretvalue(rp) or issecretvalue(hardcore))
		or type(pvp) ~= "boolean" or type(rp) ~= "boolean" or type(hardcore) ~= "boolean" then return nil end
	if pvp then return rp and "RPPvP" or "PvP" end
	if rp then return "RP" end
	if hardcore then return "HC" end
	return "PvE"
end

local function ProviderKeyRank(key, details, regional, separator)
	if not regional then return 0 end
	local name, realm = SplitKey(key)
	local rank = rulesets[Ledger.FoldRealm(realm)] and 1 or 0
	if type(details.class) == "number" then rank = rank + 2 end
	if name and separator and name:find(separator, 1, true) then rank = rank + 1 end
	return rank
end

-- Used at provider handoff and on demand by the tooltip/options. Amount is
-- deliberately absent from the ranking: a recent zero or spend is valid.
function Ledger.IndexGoldCharacters(records, provider, currentKey, onlyIdentity)
	local keys, ranks, dates, aliases = {}, {}, {}, {}
	local regional = RegionalNames()
	local separator = regional and Flux.PlayerName.GetSurnameSeparator and Flux.PlayerName.GetSurnameSeparator()
	for key, record in pairs(records) do
		if type(record) == "table" and type(key) == "string" then
			local details = type(record.details) == "table" and record.details or {}
			local id = CharacterIdentity(key, details, regional)
			if id and (not onlyIdentity or id == onlyIdentity) then
				local rank = ProviderKeyRank(key, details, regional, separator)
				local date = not provider and tonumber(record.goldSeenAt) or 0
				local old = keys[id]
				if not old or key == currentKey or (old ~= currentKey and (date > dates[id]
					or (date == dates[id] and (rank > ranks[id] or (rank == ranks[id] and key < old))))) then
					keys[id], ranks[id], dates[id] = key, rank, date
				end
				local first = not onlyIdentity and regional and id:match("^([^-]+)-.+$")
				if first and aliases[first] ~= id then
					if aliases[first] == nil then aliases[first] = id else aliases[first] = false end
				end
			end
		end
	end
	return keys, aliases
end

function Ledger.GetProviderExportKey(key, record)
	local details = record.details or {}
	local _, name, realm = Ledger.GetCharacterIdentity(key, details)
	if not name then return key end
	if RegionalNames() then
		local _, keyRealm = SplitKey(key)
		local ruleset = rulesets[Ledger.FoldRealm(details.goldRuleset or realm)] or rulesets[Ledger.FoldRealm(keyRealm)]
		if not ruleset then return nil end
		local separator = Flux.PlayerName.GetSurnameSeparator and Flux.PlayerName.GetSurnameSeparator() or "-"
		name = name:gsub("%s*%-%s*", "-"):gsub("%s+", "-")
		return name:gsub("-", function() return separator end) .. "-" .. ruleset, ruleset
	end
	return key
end

local function GoldSettings()
	local db = _G.FluxUIGoldLedger
	if type(db) ~= "table" then
		db = {}
		_G.FluxUIGoldLedger = db
	end
	if type(db.hiddenIdentities) ~= "table" then db.hiddenIdentities = {} end
	return db
end

function Ledger.ImportLegacyGold(db)
	if db.LegacyGoldImported then return end
	local settings = GoldSettings()
	local keys, aliases = Ledger.IndexGoldCharacters(db.Characters, false)
	local previous = db.SyndicatorSync and db.SyndicatorSync.data
	local candidates = {}
	for _, field in ipairs({ "chars", "c" }) do
		for key, row in pairs(type(settings[field]) == "table" and settings[field] or {}) do
			if type(key) == "string" and type(row) == "table" then
				local name, realm = key:match("^([^@]+)@(.+)$")
				if not name then name, realm = key:match("^([^%z]+)%z([^%z]+)$") end
				local savedName = Text(row.name)
				if name and savedName and FoldName(name) ~= FoldName(savedName) and FoldName(realm) == FoldName(savedName) then
					name, realm = realm, name
				end
				local details = { character = row.name or name, realm = row.realm,
					realmNormalized = row.realmN or realm or row.realm, faction = row.faction,
					className = row.classFile, race = row.raceFile, sex = row.sex,
					show = { inventory = true, gold = true } }
				local id, display, normalized = Ledger.GetCharacterIdentity(key, details)
				local money = tonumber(row.m or row.money or row.copper or row.amount)
				local date = tonumber(row.t) or 0
				local deleted = type(settings.deleted) == "table" and settings.deleted[key]
				local old = id and candidates[id]
				if id and normalized and money and money >= 0 and not deleted
					and not keys[id] and aliases[id] == nil and not (previous and row.source == "Syndicator")
					and (not old or date > old.date or (date == old.date and key < old.legacyKey)) then
					details.character, details.realmNormalized = display, normalized
					details.realm = details.realm or normalized
					candidates[id] = { key = display:gsub("%s+", "-") .. "-" .. normalized, legacyKey = key,
						date = date, money = math.floor(money), details = details }
				end
			end
		end
	end
	for _, row in pairs(candidates) do
		if not db.Characters[row.key] then
			db.Characters[row.key] = { money = row.money, details = row.details }
		end
	end
	db.LegacyGoldImported = true
end

function Ledger.HideGoldCharacter(id)
	if type(id) ~= "string" or id == "" then return false end
	GoldSettings().hiddenIdentities[id] = true
	return true
end

function Ledger.ShowGoldCharacter(id)
	if type(id) ~= "string" or id == "" then return false end
	GoldSettings().hiddenIdentities[id] = false
	return true
end

local lastObservedID, lastObservedMoney
function Ledger.ObserveCurrentGold(money, enteringWorld)
	if money == nil then money = Ledger.ReadCurrentMoney() end
	if not Ledger.IsMoney(money) then return end
	local key, name, realm = Store.GetCharacterFullName()
	local id = Ledger.GetCharacterIdentity(key, { character = name, realmNormalized = realm })
	if not id or (not enteringWorld and id == lastObservedID and money == lastObservedMoney) then return end
	lastObservedID, lastObservedMoney = id, money
	local settings = GoldSettings()
	local current = Store.GetCurrentCharacter()
	local show = current and current.details and current.details.show
	local deleted = settings.deleted
	if settings.hiddenIdentities[id] or (show and show.gold == false)
		or (type(deleted) == "table" and (deleted[key] or deleted[Store.GetCurrentCharacterName()])) then
		settings.hiddenIdentities[id] = false
	end
	return true
end

function Ledger.GetGoldRows(includeHidden, exchange)
	local db = Store.GetSyncDB()
	Ledger.ImportLegacyGold(db)
	local provider = Store.UsesSyndicator()
	local currentKey = Store.GetCurrentCharacterName()
	local key, name, realm = Store.GetCharacterFullName()
	local currentID = Ledger.GetCharacterIdentity(key, { character = name, realmNormalized = realm })
	local records = {}
	for _, full in ipairs(Store.GetAllCharacters()) do records[full] = Store.GetCharacter(full) end
	if provider and db.SyndicatorSync and db.SyndicatorSync.deferredCharacters then
		local providerKeys = Ledger.IndexGoldCharacters(records, true, currentKey)
		for full in pairs(db.SyndicatorSync.deferredCharacters) do
			local record = db.Characters[full]
			local id = record and Ledger.GetCharacterIdentity(full, record.details)
			if id and not providerKeys[id] then records[full] = record end
		end
	end
	if currentID and not records[currentKey] then
		currentKey = currentKey or key
		local _, class = UnitClass("player")
		local _, race = UnitRace("player")
		records[currentKey] = { details = { character = name, realmNormalized = realm,
			realm = GetRealmName(), className = class, race = race, sex = UnitSex("player"),
			faction = UnitFactionGroup("player") } }
	end
	if exchange then
		for full, record in pairs(records) do
			local details = record.details or {}
			local _, _, physicalRealm = Ledger.GetCharacterIdentity(full, details)
			local allowed = exchange({
				current = full == currentKey, realm = physicalRealm, faction = details.faction,
				ruleset = details.goldRuleset or physicalRealm, selfFound = details.selfFound,
				provider = record,
			})
			if not allowed then records[full] = nil end
		end
	end
	local keys, aliases = Ledger.IndexGoldCharacters(records, provider, currentKey)
	local settings = GoldSettings()
	local deleted = type(settings.deleted) == "table" and settings.deleted or {}
	local liveMoney = Ledger.ReadCurrentMoney()
	local account, pending = Flux.AccountInventory, Inv.PendingGold
	local rows = {}
	for id, full in pairs(keys) do
		-- Old Forever data sometimes only recorded the given name.
		if aliases[id] == nil then
			local char = records[full]
			local details = char.details or {}
			local isCurrent = id == currentID
			local hidden = settings.hiddenIdentities[id]
			local visible = hidden == false or (hidden == nil and (isCurrent or
				(not deleted[full] and (not details.show or details.show.gold ~= false))))
			local exchangeID = account and account.GetObservedCharacterID and account.GetObservedCharacterID(full, details)
			local money = Ledger.GetDisplayWallet(exchangeID, char.money, isCurrent, liveMoney, char.goldSeenAt)
			local observedMail = not money and pending and pending.GetObservedGold(exchangeID, id)
			if (visible or includeHidden) and (money or observedMail and observedMail > 0) then
				local _, display, normalized = Ledger.GetCharacterIdentity(full, details)
				rows[#rows + 1] = { key = id, name = display, realm = details.realm or normalized,
					realmN = details.goldRuleset or normalized, faction = details.faction, classFile = details.className,
					raceFile = details.race, sex = details.sex, m = money or 0, exchangeID = exchangeID,
					isCurrent = isCurrent, hidden = not visible }
			end
		end
	end
	return rows
end

function Ledger.IsMoney(money)
	return type(money) == "number" and not (issecretvalue and issecretvalue(money)) and money >= 0 and money < math.huge
end

function Ledger.ReadCurrentMoney()
	if not GetMoney then return nil end
	local money = GetMoney()
	if Ledger.IsMoney(money) then return money end
end

function Ledger.GetDisplayWallet(owner, cached, current, live, observedAt)
	if current and live == nil then live = Ledger.ReadCurrentMoney() end
	if issecretvalue and issecretvalue(cached) then cached = nil end
	local hasLive = current and Ledger.IsMoney(live)
	local wallet = hasLive and live or tonumber(cached)
	if not Ledger.IsMoney(wallet) then return end
	local pending = Inv.PendingGold
	if pending and pending.GetDisplayWallet then return pending.GetDisplayWallet(owner, wallet, hasLive, observedAt) end
	return wallet
end

function Ledger.GetCurrentMoney()
	if GetMoney then
		local ok, n = pcall(GetMoney)
		if ok and type(n) == "number" then
			return n
		end
	end
	local snap = Inv.snapshots and Inv.snapshots.currencies
	return snap and tonumber(snap.money) or 0
end

function Ledger.GetWarbandMoney()
	local war = Store.GetWarband and Store.GetWarband()
	if war then
		return tonumber(war.money) or 0
	end
	local snap = Inv.snapshots and Inv.snapshots.currencies
	return snap and tonumber(snap.warbandMoney) or 0
end

function Ledger.GetCurrencyRows(currencyID, connected, faction)
	currencyID = tonumber(currencyID)
	local rows = {}
	if not currencyID or SHARED_CURRENCIES[currencyID] then
		return rows
	end
	if Store.UsesSyndicator() then
		local api = rawget(_G, "Syndicator")
		api = api and api.API
		if api and api.GetCurrencyInfo then
			local ok, info = pcall(api.GetCurrencyInfo, currencyID, connected == true, faction == true)
			if ok and type(info) == "table" then
				return info
			end
		end
		return rows
	end
	local realmSet
	if connected then
		local _, seen = Store.GetConnectedRealms()
		realmSet = seen
	end
	local currentFaction = UnitFactionGroup and UnitFactionGroup("player") or nil
	local names = Store.GetAllCharacters()
	for i = 1, #names do
		local full = names[i]
		local char = Store.GetCharacter(full)
		if char and type(char.currencies) == "table" then
			local qty = tonumber(char.currencies[currencyID]) or 0
			local details = char.details or {}
			local realmN = details.realmNormalized
			if qty > 0 and details.show and details.show.inventory ~= false then
				if (not realmSet or realmSet[realmN])
					and (not faction or not currentFaction or details.faction == currentFaction)
				then
					rows[#rows + 1] = {
						character = details.character,
						realmNormalized = realmN,
						className = details.className,
						race = details.race,
						sex = details.sex,
						quantity = qty,
					}
				end
			end
		end
	end
	return rows
end

Inv.GetMoney = Ledger.GetCurrentMoney
