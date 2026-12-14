local ruleset, client, provider = "PvP", "forever", "builtin"
local realm, faction, clock = "Home", "Alliance", 100
local member, otherFaction, otherWorld, unknown, selfFound
local records, keys = {}, {}
local current = "Current-Home"
function GetCurrentRegion() return 3 end
function GetServerTime() return clock end
function GetTime() return clock end
function UnitFactionGroup() return faction end
function GetNormalizedRealmName() return realm end
function GetRealmName() return realm end
function UnitName() return "Current" end
function GetBuildInfo() return "test", "1", "now", 16001 end
function GetMoney() return 17 end
C_AutoComplete = {GetAutoCompleteRealms = function() return {"Connected"} end}
Enum = {ItemBind = {ToWoWAccount = 7, ToBnetAccount = 8, ToBnetAccountUntilEquipped = 9}}
local function link(id) return ("|Hitem:%d|h[Item %d]|h"):format(id, id) end
C_Item = {GetItemInfo = function(value)
    local id = type(value) == "number" and value or tonumber(value:match("item:(%d+)"))
    return "Item " .. id, nil, 1, nil, nil, nil, nil, nil, nil, nil, nil, 7, 9, id == 55 and 8 or 0
end}
local function record(key, name, world, ownerFaction, id, gold, isSelfFound)
    keys[#keys + 1] = key
    records[key] = {details = {character = name, realmNormalized = world, faction = ownerFaction, selfFound = isSelfFound},
        money = gold, bags = {[0] = {{link = link(id), itemID = id, count = 1}}}}
    return key
end
local root = {Characters = records}
local localStore = {
    GetSyncDB = function() return root end,
    GetCurrentCharacterName = function() return current end,
    GetCharacterFullName = function() return current, "Current", realm end,
    GetAllCharacters = function() return keys end,
    GetCharacter = function(key) return records[key] end,
    GetConnectedRealms = C_AutoComplete.GetAutoCompleteRealms,
    GetAllGuilds = function() return {} end,
}
local ns = {MailStorageContext = {target = client}, Flux = {
    Client = {branch = "forever", isForever = true},
    Inventory = {Store = localStore, GetSource = function() return provider end,
        HasWarband = function() return false end, IsReliable = function() return true end,
        Ledger = {
            FoldRealm = function(value) return (value or ""):lower() end,
            GetCurrentRuleset = function() return ruleset end,
            GetCharacterIdentity = function(_, detail) return detail.character, detail.character, detail.realmNormalized end,
        }},
    AcquisitionCosts = {OwnerForGUID = function() end,
        GetIdentity = function(value) return value and value:match("|H(item:%d+)") end},
    PlayerName = {UsesRegionalUniqueNames = function() return client == "forever" end},
}}
Flux = ns.Flux
assert(loadfile("Inventory/AccountInventory.lua"))("_FluxUI", ns)
assert(loadfile("Mail/MailStorageRecipients.lua"))("_FluxUI", ns)
local account, recipients = Flux.AccountInventory, ns.MailStorageContext.MailStorageRecipients
local companionPath = arg[1] or "../FluxLogistics/FluxCraft/"
local companion = {target = client, L = {item = "Item %d"}}
assert(loadfile(companionPath .. "NetworkInventory.lua"))("FluxLogistics", companion)
assert(loadfile(companionPath .. "Network.lua"))("FluxLogistics", companion)

local function seed(localWorld, farWorld)
    for k in pairs(records) do records[k] = nil end
    for i = #keys, 1, -1 do keys[i] = nil end
    current = record("Current-" .. localWorld, "Current", localWorld, "Alliance", 11, 17)
    member = record("Member-" .. localWorld, "Member", localWorld, "Alliance", 12, 21)
    otherFaction = record("Enemy-" .. localWorld, "Enemy", localWorld, "Horde", 13, 30)
    otherWorld = record("Far-" .. farWorld, "Far", farWorld, "Alliance", 14, 99)
    unknown = record("Unknown-" .. localWorld, "Unknown", localWorld, nil, 15, 101)
    selfFound = record("Restricted-" .. localWorld, "Restricted", localWorld, "Alliance", 16, 200, true)
end
local function checkRestricted()
    local snapshot = account.Snapshot()
    assert(#snapshot.characters == 2 and #snapshot.items == 2)
    assert(#account.GetCharacters() == 6 and records[otherWorld].money == 99, "reachability leaves the source records intact")
    local stock = companion.NetworkInventory.Snapshot()
    assert(#stock.characters == 2 and stock.byItem[12] and not stock.byItem[13]
        and not stock.byItem[14] and not stock.byItem[16])
    local remoteKey = assert(companion.NetworkInventory.GetActorByProviderKey(otherWorld)).key
    local memberKey = assert(companion.NetworkInventory.GetActorByProviderKey(member)).key
    local data = companion.Network.BuildIndex(stock, {
        characters = {{key = remoteKey}, {key = memberKey}},
        byItem = {[30] = {{characterKey = remoteKey}}, [31] = {{characterKey = memberKey}}},
    })
    assert(not data.byCharacter[remoteKey] and not data.byItem[30] and #data.byItem[31].recipes == 1)
    return snapshot
end
seed("PvP", "PvE")
local initial = checkRestricted()
ruleset = "PvE"
local switched = account.Snapshot(initial, {money = true})
local observed = {}
for _, row in ipairs(switched.items) do observed[row.itemID] = true end
assert(observed[11] and observed[14] and not observed[12], "scope changes invalidate retained inventory regions")

for _, mode in ipairs({"era", "anniversary", "classic"}) do
    client, provider, clock = mode, mode == "classic" and "syndicator" or "builtin", clock + 10
    companion.target, ns.MailStorageContext.target = mode, mode
    Flux.Client = {branch = mode}
    seed("Home", "Connected")
    checkRestricted()
end

do
    local otherRegion = record("OtherRegion-Home", "OtherRegion", "Home", "Alliance", 41, 301)
    local otherClient = record("OtherClient-Home", "OtherClient", "Home", "Alliance", 42, 302)
    local differentAccount = record("DifferentAccount-Home", "DifferentAccount", "Home", "Alliance", 43, 303)
    local unverified = record("Unverified-Home", "Unverified", "Home", "Alliance", 44, 304)
    records[otherRegion].details.region = 2
    records[otherClient].details.client = "era"
    records[differentAccount].details.sameAccount = false
    records[unverified].details.scopeVerified = false
    clock = clock + 10
    local stock = companion.NetworkInventory.Snapshot()
    assert(#stock.characters == 2 and not stock.byItem[41] and not stock.byItem[42]
        and not stock.byItem[43] and not stock.byItem[44],
        "companion inventory keeps explicit provider restrictions instead of inferring the current scope")
    assert(not companion.NetworkInventory.GetActorByProviderKey(otherRegion)
        and not companion.NetworkInventory.GetActorByProviderKey(differentAccount),
        "an incompatible provider row cannot become a crafting order's source actor")
    local snap = account.Snapshot()
    assert(#snap.characters == 2 and #snap.items == 2 and #account.GetCharacters() == 10,
        "the account view preserves the observed records while excluding them from eligible stock and gold")
    local exchange = recipients.ExchangePolicy({client = "classic", region = 3, realm = "Home", faction = "Alliance"})
    assert(not exchange({client = "classic", region = 3, realm = "Home", faction = "Alliance", scopeVerified = false}),
        "known ownership alone does not qualify an explicitly unverified route")
end

client, provider, clock = "retail", "syndicator", clock + 10
companion.target, ns.MailStorageContext.target = client, client
Flux.Client = {branch = "live", isRetail = true}
seed("Home", "Distant")
record("Connected-Connected", "Connected", "Connected", "Horde", 50, 37)
local far = records[otherWorld].bags[0]
far[2] = {link = link(55), itemID = 55, count = 2}
local retail = account.Snapshot()
local counted = {}
for _, row in ipairs(retail.items) do counted[row.itemID] = true end
assert(counted[13] and counted[50] and counted[55] and not counted[14] and not counted[16])
local wallets = account.GetReachableCharacters()
local gold = 0
for _, row in ipairs(wallets) do gold = gold + row.money end
assert(gold == 206, "the connected realm and same-realm opposite faction count without a disconnected wallet")
local retailStock = companion.NetworkInventory.Snapshot()
assert(retailStock.byItem[55] and retailStock.byItem[50] and not retailStock.byItem[14])
localStore.UsesSyndicator = function() return false end
assert(loadfile("Inventory/Ledger.lua"))("_FluxUI", ns)
CreateFrame = function() return {RegisterEvent = function() end, SetScript = function() end} end
assert(loadfile("StatusBars/FluxGoldLedger.lua"))("_FluxUI", ns)
FLUX_API = {useAccountWideGoldLedger = true}
local displayTotal, displayCharacters = FluxGoldLedger:GetSummedContext()
assert(displayTotal == 206 and displayCharacters == 5,
    "the account-gold tooltip uses the exchange scope even with a legacy account-wide preference")
local exchange = recipients.ExchangePolicy({client = "anniversary", region = 3, realm = "Home", faction = "Alliance", selfFound = true})
assert(not exchange({client = "anniversary", region = 3, realm = "Home", faction = "Alliance"}))
print("Shared mailbox, account inventories, wallets, craft catalog and provider scope passed.")
