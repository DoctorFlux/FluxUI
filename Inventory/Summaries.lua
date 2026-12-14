-- Inventory/Summaries.lua — pending item-location index for tooltips.
-- Rebuilds on tooltip show, not on every bag pulse.
local addonName, ns = ...
local Flux = ns.Flux
local Inv = Flux.Inventory
local Store = Inv.Store

local Summaries = {}
Inv.Summaries = Summaries

-- Saved rows can be edited in place. Validate both source fields on every use;
-- weak ownership releases the parsed key as soon as that source row is retired.
local itemKeys = setmetatable({}, { __mode = "k" })

local function EmptyLoc()
	return {
		bags = 0,
		bank = 0,
		mail = 0,
		equipped = 0,
		void = 0,
		auctions = 0,
	}
end

local function AddCount(summary, key, field, n)
	if not key or not n or n <= 0 then
		return
	end
	local row = summary[key]
	if not row then
		row = EmptyLoc()
		summary[key] = row
	end
	row[field] = (row[field] or 0) + n
end

local function WalkSlots(slots, summary, field)
	if type(slots) ~= "table" then
		return
	end
	for slot, rec in pairs(slots) do
		if type(rec) == "table" and (field ~= "equipped" or slot ~= (_G.INVSLOT_AMMO or 0)) then
			local link, id = rec.link or rec.itemLink, rec.itemID
			local cached = itemKeys[rec]
			local key
			if cached and cached.link == link and cached.itemID == id then
				key = cached.key
			else
				key = Store.GetItemKey(link, id)
				itemKeys[rec] = { link = link, itemID = id, key = key }
			end
			local n = tonumber(rec.count or rec.itemCount) or 0
			AddCount(summary, key, field, n)
		end
	end
end

local function WalkByBag(byBag, summary, field)
	if type(byBag) ~= "table" then
		return
	end
	for _, slots in pairs(byBag) do
		WalkSlots(slots, summary, field)
	end
end

local function GenerateCharacter(fullName, state)
	local char = Store.GetCharacter(fullName)
	if not char or not char.details then
		return
	end
	local db = Store.GetDB()
	if not db then
		return
	end
	local realm = char.details.realmNormalized
	local name = char.details.character
	if not realm or not name then
		return
	end
	db.Summaries.Characters.ByRealm[realm] = db.Summaries.Characters.ByRealm[realm] or {}
	local summary = {}
	if state == Store.PendingBags() then
		summary = db.Summaries.Characters.ByRealm[realm][name] or summary
		for _, row in pairs(summary) do
			if type(row) == "table" then
				row.bags = 0
			end
		end
	end
	WalkByBag(char.bags, summary, "bags")
	if state == Store.PendingBags() then
		-- Prune after repopulating bags so live rows keep their identity. Keep
		-- other location facts, including nonzero fields from a newer schema.
		for key, row in pairs(summary) do
			if type(row) == "table" then
				local empty = true
				for _, count in pairs(row) do
					if count ~= 0 then empty = false; break end
				end
				if empty then summary[key] = nil end
			end
		end
	else
		WalkByBag(char.bank, summary, "bank")
		WalkSlots(char.mail, summary, "mail")
		WalkSlots(char.equipped, summary, "equipped")
		WalkByBag(char.void, summary, "void")
		WalkSlots(char.auctions, summary, "auctions")
	end
	db.Summaries.Characters.ByRealm[realm][name] = summary
end

local function GenerateGuild(fullName)
	local guild = Store.GetGuild(fullName)
	if not guild or not guild.details then
		return
	end
	local db = Store.GetDB()
	if not db then
		return
	end
	local realm = guild.details.realm
	local name = guild.details.guild
	if not realm or not name then
		return
	end
	local summary = {}
	local bank = guild.bank
	if type(bank) == "table" then
		for _, tab in pairs(bank) do
			if type(tab) == "table" and tab.isViewable ~= false then
				WalkSlots(tab.slots or tab, summary, "bank")
			end
		end
	end
	db.Summaries.Guilds.ByRealm[realm] = db.Summaries.Guilds.ByRealm[realm] or {}
	db.Summaries.Guilds.ByRealm[realm][name] = summary
end

local function GenerateWarband()
	local db = Store.GetDB()
	if not db then
		return
	end
	local war = Store.GetWarband()
	local summary = {}
	local bank = war and war.bank
	if type(bank) == "table" then
		local _, first = next(bank)
		if type(first) == "table" and first.slots then
			for _, tab in pairs(bank) do
				WalkSlots(tab.slots, summary, "bank")
			end
		else
			WalkByBag(bank, summary, "bank")
		end
	end
	-- Flatten to key -> count (warband tooltip is a single number).
	local flat = {}
	for key, row in pairs(summary) do
		flat[key] = (type(row) == "table" and (row.bank or 0)) or (tonumber(row) or 0)
	end
	db.Summaries.Warband.Summary = flat
end

local function FlushPending(realmSet, faction)
	if Store.UsesSyndicator() then
		return
	end
	local chars = Store.TakeCharacterPending()
	for name, kind in pairs(chars) do
		local char = Store.GetCharacter(name)
		local details = char and char.details
		-- Filtering never needs this character's item index. Retain the exact
		-- pending scope so removing the filter/showing the character is current.
		local excluded = details and (not details.show or details.show.inventory == false
			or (realmSet and not realmSet[details.realmNormalized])
			or (faction and details.faction ~= faction))
		if excluded then
			Store.MarkPending(name, kind == Store.PendingBags() and "bags" or "all")
		else
			GenerateCharacter(name, kind)
		end
	end
	local guilds = Store.TakeGuildPending()
	for name in pairs(guilds) do
		GenerateGuild(name)
	end
	if Inv.HasWarband and Inv.HasWarband() and Store.TakeWarbandPending() then
		GenerateWarband()
	end
end

local function HasWarband()
	return Inv.HasWarband and Inv.HasWarband() == true
end

local function EmptyTooltipInfo()
	return { characters = {}, guilds = {}, warband = HasWarband() and { 0 } or nil }
end

local function WithoutUnsupportedWarband(info)
	if HasWarband() or type(info) ~= "table" or info.warband == nil then return info end
	local result = {}
	for key, value in pairs(info) do
		if key ~= "warband" then result[key] = value end
	end
	return result
end

local function SynTooltipByItemID(itemID, connected, faction)
	local api = rawget(_G, "Syndicator")
	api = api and api.API
	if not api or not api.GetInventoryInfoByItemID then
		return nil
	end
	local ok, info = pcall(api.GetInventoryInfoByItemID, itemID, connected == true, faction == true)
	if ok then
		return WithoutUnsupportedWarband(info)
	end
	return nil
end

local function SynTooltipByLink(link, connected, faction)
	local api = rawget(_G, "Syndicator")
	api = api and api.API
	if not api or not api.GetInventoryInfo then
		return nil
	end
	local ok, info = pcall(api.GetInventoryInfo, link, connected == true, faction == true)
	if ok then
		return WithoutUnsupportedWarband(info)
	end
	return nil
end

local function BuildAliasOwners(profiles)
	local owners = {}
	for fullName, character in pairs(profiles) do
		local details = character.details
		local name, realm = details and details.character, details and details.realmNormalized
		if name and realm then
			local key = name .. "-" .. realm
			if key ~= fullName and not profiles[key] then
				-- An old cache key is usable only if a single saved profile owns it.
				owners[key] = owners[key] == nil and fullName or false
			end
		end
	end
	return owners
end

function Summaries.GetTooltipInfo(key, connected, faction)
	if not key then
		return EmptyTooltipInfo()
	end
	if Store.UsesSyndicator() then
		local itemID = tonumber(tostring(key):match(":(%-?%d+)$"))
		if itemID then
			return SynTooltipByItemID(itemID, connected, faction)
				or EmptyTooltipInfo()
		end
		return EmptyTooltipInfo()
	end

	local realmSet
	if connected then
		local _, seen = Store.GetConnectedRealms()
		realmSet = seen
	end
	local currentFaction = faction and UnitFactionGroup and UnitFactionGroup("player") or nil
	FlushPending(realmSet, currentFaction)
	local db = Store.GetDB()
	if not db then
		return EmptyTooltipInfo()
	end
	local result = EmptyTooltipInfo()

	local profiles = db.Characters
	local summaries = db.Summaries.Characters.ByRealm
	local aliasOwners

	for fullName, character in pairs(profiles) do
		local details = character.details
		if details and details.show and details.show.inventory ~= false
			and (not faction or not currentFaction or details.faction == currentFaction) then
			local name, realm = details.character, details.realmNormalized
			local summary
			local detailKey = name and realm and (name .. "-" .. realm)
			if detailKey then
				local byChar = summaries[realm]
				summary = byChar and byChar[name]
				if summary and detailKey ~= fullName then
					if profiles[detailKey] then
						summary = nil
					else
						aliasOwners = aliasOwners or BuildAliasOwners(profiles)
						if aliasOwners[detailKey] ~= fullName then summary = nil end
					end
				end
			end
			if not summary then
				name, realm = fullName:match("^(.+)%-([^%-]+)$")
				local byChar = realm and summaries[realm]
				summary = byChar and byChar[name]
			end
			-- Resolve the whole summary first so an empty current bucket cannot
			-- revive an item from an older key for the same character.
			local byKey = summary and (not realmSet or realmSet[realm]) and summary[key]
			if byKey then
				result.characters[#result.characters + 1] = {
					character = details.character or name,
					realmNormalized = details.realmNormalized or realm,
					className = details.className,
					race = details.race,
					sex = details.sex,
					bags = byKey.bags or 0,
					bank = byKey.bank or 0,
					mail = byKey.mail or 0,
					equipped = byKey.equipped or 0,
					void = byKey.void or 0,
					auctions = byKey.auctions or 0,
				}
			end
		end
	end

	for realm, byGuild in pairs(db.Summaries.Guilds.ByRealm) do
		if not realmSet or realmSet[realm] then
			for guildName, summary in pairs(byGuild) do
				local byKey = summary[key]
				if byKey then
					local guild = Store.GetGuild(guildName .. "-" .. realm)
					local details = guild and guild.details
					if details and details.show and details.show.inventory ~= false
						and (not currentFaction or details.faction == currentFaction) then
						result.guilds[#result.guilds + 1] = {
							guild = details.guild or guildName,
							realmNormalized = realm,
							bank = byKey.bank or 0,
						}
					end
				end
			end
		end
	end

	local war = db.Summaries.Warband and db.Summaries.Warband.Summary
	if result.warband and type(war) == "table" then
		result.warband[1] = tonumber(war[key]) or 0
	end
	return result
end

function Summaries.GetTooltipInfoByItemID(itemID, connected, faction)
	itemID = tonumber(itemID)
	if not itemID then
		return EmptyTooltipInfo()
	end
	if Store.UsesSyndicator() then
		return SynTooltipByItemID(itemID, connected, faction)
			or EmptyTooltipInfo()
	end
	return Summaries.GetTooltipInfo(Store.GetItemKeyByItemID(itemID), connected, faction)
end

function Summaries.GetTooltipInfoByLink(link, connected, faction)
	if Store.UsesSyndicator() then
		return SynTooltipByLink(link, connected, faction)
			or EmptyTooltipInfo()
	end
	local key = Store.GetItemKey(link)
	return Summaries.GetTooltipInfo(key, connected, faction)
end

local syndicatorHook
local function HookSyndicatorSummary()
	local mixin = _G.SyndicatorItemSummariesMixin
	if syndicatorHook == mixin or not hooksecurefunc
		or type(mixin) ~= "table" or type(mixin.OnLoad) ~= "function" then return end
	syndicatorHook = mixin
	-- Syndicator's own tooltips and API read this same result. Filter the
	-- returned counts without editing its character data or summary cache.
	hooksecurefunc(mixin, "OnLoad", function(summary)
		local getInfo = summary.GetTooltipInfo
		if type(getInfo) ~= "function" then return end
		summary.GetTooltipInfo = function(self, key, ...)
			local info = getInfo(self, key, ...)
			local itemID = type(key) == "string" and tonumber(key:match("^item:(%d+)$"))
			local syn = _G.Syndicator
			local api = syn and syn.API
			if not itemID or not info or not api or not api.GetCharacter then return info end
			local offset = syn.Constants and syn.Constants.EquippedInventorySlotOffset or 1
			local slot = (_G.INVSLOT_AMMO or 0) + offset
			for _, row in ipairs(info.characters or {}) do
				if (row.equipped or 0) > 0 and row.character then
					local realm = row.realmNormalized
					local name = row.character .. (realm and realm ~= "" and "-" .. realm or "")
					local character = api.GetCharacter(name)
					local ammo = character and character.equipped and character.equipped[slot]
					if ammo and ammo.itemID == itemID then
						row.equipped = math.max(0, row.equipped - (tonumber(ammo.itemCount or ammo.count) or 1))
					end
				end
			end
			return info
		end
	end)
end

HookSyndicatorSummary()
if not syndicatorHook and Flux.Events and Flux.Events.Register then
	Flux.Events.Register("ADDON_LOADED", function(_, name)
		if name == "Syndicator" then HookSyndicatorSummary() end
	end)
end
