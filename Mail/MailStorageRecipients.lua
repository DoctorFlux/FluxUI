local _, ns = ...
local FC = ns.MailStorageContext
if FC.disabled then return end

local Recipients = {}
FC.MailStorageRecipients = Recipients

local clients = {retail = true, forever = true, classic = true, anniversary = true, era = true}
local rulesets = {pve = "PvE", pvp = "PvP", rp = "RP", rppvp = "RPPvP", hc = "HC"}
local fixedRaces = {
    human = 1, orc = 2, dwarf = 3, nightelf = 4, scourge = 5, undead = 5, tauren = 6, gnome = 7,
    troll = 8, goblin = 9, bloodelf = 10, draenei = 11, worgen = 22,
}

local function text(value)
    if issecretvalue and issecretvalue(value) or type(value) ~= "string" then return end
    local trimmed = value:match("^%s*(.-)%s*$")
    if trimmed ~= "" then return trimmed end
end

local function realmKey(value)
    local name = text(value)
    if name then
        local normalized = name:gsub("[%s%-]", ""):lower()
        if normalized ~= "" then return normalized end
    end
end

local function factionKey(value)
    local faction = text(value)
    faction = faction and faction:lower()
    if faction == "alliance" or faction == "horde" then return faction end
end

local function positiveID(value)
    if issecretvalue and issecretvalue(value) then return end
    if type(value) == "number" and value > 0 and value % 1 == 0 then return value end
end

local function profileFaction(profile, client)
    local explicit = text(profile.faction)
    local faction = factionKey(explicit)
    if faction or explicit and explicit:lower() == "neutral" then return faction end
    if client ~= "anniversary" and client ~= "era" and client ~= "classic" then return end
    local race = positiveID(profile.raceID) or fixedRaces[realmKey(profile.raceFile)] or fixedRaces[realmKey(profile.race)]
    local getFaction = C_CreatureInfo and C_CreatureInfo.GetFactionInfo
    local record = race and getFaction and getFaction(race)
    if type(record) == "table" then return factionKey(record.groupTag) end
end

local function currentRuleset()
    local inventory = _G.Flux and _G.Flux.Inventory
    local ledger = inventory and inventory.Ledger
    local current = ledger and ledger.GetCurrentRuleset and realmKey(ledger.GetCurrentRuleset())
    if rulesets[current] then return rulesets[current] end
    local rule = Enum and Enum.GameRule
    local active = C_GameRules and C_GameRules.IsGameRuleActive
    if not (active and rule and rule.PvPRuleset and rule.RPRuleset and rule.HardcoreRuleset) then return end
    local pvp, rp, hardcore = active(rule.PvPRuleset), active(rule.RPRuleset), active(rule.HardcoreRuleset)
    if issecretvalue and (issecretvalue(pvp) or issecretvalue(rp) or issecretvalue(hardcore))
        or type(pvp) ~= "boolean" or type(rp) ~= "boolean" or type(hardcore) ~= "boolean" then return end
    if pvp then return rp and "RPPvP" or "PvP" end
    if rp then return "RP" end
    if hardcore then return "HC" end
    return "PvE"
end

local function currentRegion()
    local stateActor = FC.state and FC.state.actor
    return GetCurrentRegion and positiveID(GetCurrentRegion()) or stateActor and positiveID(stateActor.region)
end

function Recipients.Capture(character)
    local client = FC.enchantingTarget or FC.target
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    character.client = clients[client] and client or nil
    character.faction = factionKey(faction) and faction or nil
    character.region = currentRegion()
    local restricted = C_PlayerInfo and C_PlayerInfo.IsSelfFoundActive and C_PlayerInfo.IsSelfFoundActive()
    if not (issecretvalue and issecretvalue(restricted)) then character.selfFound = restricted == true end
    character.ruleset = client == "forever" and currentRuleset() or nil
    if client == "forever" then character.networkRealm = character.ruleset end
end

local function legacyAlts(characters)
    local flux = _G.Flux
    local mail = flux and flux.Mail
    if not (mail and type(mail.GetRecipients) == "function") then return end
    local ok, pickerRows = pcall(mail.GetRecipients, true)
    local rows = {}
    if not ok or type(pickerRows) ~= "table" then return rows end

    local inventory = flux.Inventory
    local store = inventory and inventory.Store
    local native, imported
    if store and type(store.GetDB) == "function" then
        local gotDB, db = pcall(store.GetDB)
        -- GetDB returns nil while delegated. Preserve the provenance of any restored provider rows.
        if gotDB and type(db) == "table" and type(db.Characters) == "table" then
            native = db.Characters
            local sync = type(db.SyndicatorSync) == "table" and db.SyndicatorSync.data
            if type(sync) == "table" and type(sync.Characters) == "table" then imported = sync.Characters end
        end
    end
    local client, region = FC.enchantingTarget or FC.target, currentRegion()
    local logged = {}
    for key, character in pairs(type(characters) == "table" and characters or {}) do
        if type(key) == "string" and type(character) == "table" and character.client == client
            and positiveID(character.region) and not character.provisional and character.sameAccount ~= false then
            local address = text(character.address)
            if address then logged[address:lower()] = {key = key, character = character} end
        end
    end

    for _, row in ipairs(pickerRows) do
        if type(row) == "table" and row.source == "Alt" then
            local name, address = text(row.name), text(row.address)
            if name and address then
                local saved = logged[address:lower()] or logged[name:lower()]
                local profile = native and native[name]
                local details = type(profile) == "table" and profile.details
                local fromNative = type(details) == "table" and not (imported and imported[name] ~= nil)
                if not fromNative then details = saved and saved.character or row.details end
                if type(details) ~= "table" then details = {} end
                local physicalRealm = client ~= "forever" and address:match("^[^-]+%-(.+)$")
                rows[#rows + 1] = {
                    name = name, address = address, source = "Alt",
                    sameAccount = details.sameAccount ~= false and (fromNative or saved ~= nil),
                    ownershipDenied = details.sameAccount == false,
                    scopeVerified = details.scopeVerified ~= false,
                    guid = saved and saved.key:match("^Player%-") and saved.key or details.guid,
                    profileKey = fromNative and name or nil, selfFound = details.selfFound == true,
                    client = text(details.client) or client, region = positiveID(details.region) or region,
                    realm = physicalRealm or details.realmNormalized or details.realm,
                    faction = details.faction, ruleset = row.ruleset or details.goldRuleset or details.ruleset,
                    race = details.race, raceFile = details.raceFile, raceID = details.raceID,
                    class = details.className or details.class, label = row.label, routeHint = row.routeHint,
                }
            end
        end
    end
    return rows
end

function Recipients.FluxUIAlts(characters)
    local read = _G.FluxUI_GetMailAlts
    local rows
    if type(read) == "function" then
        local ok, result = pcall(read)
        if ok then rows = result end
    else
        rows = legacyAlts(characters)
        if rows == nil then return end
    end
    local alts = {}
    if type(rows) ~= "table" then return alts end
    local inventoryDB = _G.FluxUIInventoryDB
    local native = type(inventoryDB) == "table" and inventoryDB.Characters
    if type(native) ~= "table" then native = {} end
    for _, row in ipairs(rows) do
        if type(row) == "table" and type(row.sameAccount) == "boolean" and row.source == "Alt" then
            local name, address = text(row.name), text(row.address)
            if name and address then
                -- An exact native record can supply routing details, even when provider ownership is unverified.
                local profileKey = text(row.profileKey)
                local profile = native[address] or native[name] or (row.sameAccount and profileKey and native[profileKey])
                local details = type(profile) == "table" and profile.details
                if type(details) ~= "table" then details = {} end
                alts[#alts + 1] = {
                    key = text(row.key), profileKey = profileKey, guid = text(row.guid), name = name, address = address,
                    realm = text(row.realm) or text(details.realmNormalized) or text(details.realm),
                    faction = text(row.faction) or text(details.faction), region = positiveID(row.region),
                    client = text(row.client), ruleset = text(row.ruleset) or text(details.goldRuleset),
                    networkRealm = text(row.networkRealm), race = text(row.race) or text(details.race),
                    raceFile = text(row.raceFile) or text(details.raceFile),
                    raceID = positiveID(row.raceID) or positiveID(details.raceID),
                    label = text(row.label), routeHint = text(row.routeHint), source = "Alt",
                    class = row.class or details.className or details.class,
                    sameAccount = row.sameAccount and details.sameAccount ~= false,
                    ownershipDenied = row.ownershipDenied == true or details.sameAccount == false,
                    scopeVerified = row.scopeVerified ~= false and details.scopeVerified ~= false,
                    selfFound = row.selfFound == true or details.selfFound == true,
                }
            end
        end
    end
    return alts
end

local function connectedRealms()
    local connected = {}
    local inventory = _G.Flux and _G.Flux.Inventory
    local store = inventory and inventory.Store
    local getRealms = store and store.GetConnectedRealms
        or C_AutoComplete and C_AutoComplete.GetAutoCompleteRealms or GetAutoCompleteRealms
    if not getRealms then return connected end
    local ok, realms = pcall(getRealms)
    if ok and type(realms) == "table" then
        for _, name in ipairs(realms) do
            local key = realmKey(name)
            if key then connected[key] = true end
        end
    end
    return connected
end

local function accountBoundDraft(client, draft)
    if client ~= "retail" or type(draft) ~= "table" or not next(draft) then return false end
    local itemAPI = C_Item
    local itemInfo = itemAPI and itemAPI.GetItemInfo or GetItemInfo
    local untilEquipped = client == "retail" and itemAPI and itemAPI.IsItemBindToAccountUntilEquip
    local bind = Enum and Enum.ItemBind
    for _, item in pairs(draft) do
        local link = type(item) == "table" and text(item.link)
        if not link then return false end
        local warbound = untilEquipped and untilEquipped(link)
        if issecretvalue and issecretvalue(warbound) then return false end
        if warbound ~= true then
            local itemBind = itemInfo and select(14, itemInfo(link))
            if issecretvalue and issecretvalue(itemBind) then return false end
            if not (type(itemBind) == "number" and bind and (itemBind == bind.ToWoWAccount
                or itemBind == bind.ToBnetAccount or itemBind == bind.ToBnetAccountUntilEquipped)) then return false end
        end
    end
    return true
end

-- Ordinary stock and gold share a mail route. Retail account-bound items have
-- their own route and never qualify an otherwise unreachable wallet.
function Recipients.ExchangePolicy(active)
    local client, region = active.client, positiveID(active.region)
    local faction, realm = profileFaction(active, client), realmKey(active.realm)
    local ruleset = client == "forever" and rulesets[realmKey(active.ruleset)]
    local canSend = clients[client] and (client == "forever" and ruleset or client ~= "forever" and realm)
        and (client == "retail" or faction) and not active.selfFound
        and not (GameLimitedMode_IsActive and GameLimitedMode_IsActive())
    local connected
    return function(alt)
        if not canSend or alt.selfFound or alt.sameAccount == false or alt.scopeVerified == false
            or alt.client ~= client then return false, false end
        local altRealm, altRegion = realmKey(alt.realm), positiveID(alt.region)
        local sameRealm = realm ~= nil and realm == altRealm
        local sameRegion = region ~= nil and region == altRegion
        local localAlt = client ~= "forever" and sameRealm and alt.sameAccount == true and (not region or not altRegion)
        if not (sameRegion or localAlt) then return false, false end
        local sameFaction = faction ~= nil and faction == profileFaction(alt, client)
        if client == "forever" then
            return sameFaction and ruleset == rulesets[realmKey(alt.ruleset)], false
        end
        if client ~= "retail" then return sameRealm and sameFaction, false end
        if not altRealm then return false, false end
        if not sameRealm then connected = connected or connectedRealms() end
        return sameRealm or connected[altRealm] == true, sameRegion
    end
end

function Recipients.List(characters, actorKey, draftItems, includeDisabled)
    local recipients = {}
    if type(characters) ~= "table" then return recipients end
    local active = characters[actorKey]
    if type(active) ~= "table" then active = {} end
    local client = active.client
    local faction = profileFaction(active, client)
    local realm = realmKey(active.realm)
    local ruleset = client == "forever" and rulesets[realmKey(active.ruleset)]
    local exchange = Recipients.ExchangePolicy(active)
    local boundDraft
    for key, alt in pairs(characters) do
        if type(key) == "string" and key ~= actorKey and type(alt) == "table" then
            local address, name, altRealm = text(alt.address), text(alt.name), realmKey(alt.realm)
            local owned = alt.sameAccount == true or (alt.sameAccount == nil and alt.source ~= "Alt")
            local altFaction = owned and profileFaction(alt, client) or factionKey(alt.faction)
            if address and name then
                local normalEligible, accountEligible = false, false
                if owned then normalEligible, accountEligible = exchange(alt) end
                local eligible = normalEligible
                if not eligible and accountEligible then
                    if boundDraft == nil then boundDraft = accountBoundDraft(client, draftItems) end
                    eligible = boundDraft
                end
                local sameWorld = client == "forever" and ruleset == rulesets[realmKey(alt.ruleset)]
                    or client ~= "forever" and realm == altRealm
                local preferred = normalEligible and sameWorld and faction ~= nil and faction == altFaction
                if eligible or includeDisabled then
                    recipients[#recipients + 1] = {
                        key = key, name = name, address = address, realm = alt.realm,
                        faction = altFaction and (altFaction == "alliance" and "Alliance" or "Horde"),
                        client = alt.client, region = alt.region, ruleset = alt.ruleset, networkRealm = alt.networkRealm,
                        race = alt.race, raceFile = alt.raceFile, raceID = alt.raceID,
                        label = alt.label, routeHint = alt.routeHint, source = alt.source, class = alt.class,
                        profileKey = alt.profileKey, sameAccount = alt.sameAccount,
                        order = type(alt.order) == "number" and alt.order or nil,
                        eligible = eligible, normalEligible = normalEligible, itemsOnly = eligible and not normalEligible or nil,
                        preferred = preferred,
                    }
                end
            end
        end
    end
    table.sort(recipients, function(first, second)
        if includeDisabled and first.order ~= second.order then
            return (first.order or math.huge) < (second.order or math.huge)
        end
        if first.preferred ~= second.preferred then return first.preferred end
        if first.address ~= second.address then return first.address < second.address end
        return first.key < second.key
    end)
    return recipients
end

return Recipients
