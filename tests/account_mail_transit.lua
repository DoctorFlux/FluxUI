local now, provider = 1760000000, "syndicator"
local day = 86400
local home, alt, opposite = "Mario-Super-PvP", "Peach-Priincess-PvP", "Other-Alt-PvP"
local current, draft = home, {}
local handlers, observer, notices = {}, nil, 0
local hooks, bagListener, observed, bagCounts = {}, nil, nil, {}
function TakeInboxItem() end
function AutoLootMailItem() end
function hooksecurefunc(name, callback) hooks[name] = callback end
local storageFacts = {}
local function link(id) return ("|Hitem:%d:0:0|h[Material %d]|h"):format(id, id) end
local function slot(id, count, expires)
	return {itemID = id, itemCount = count, itemLink = link(id), expirationTime = expires}
end
local profiles = {
	[home] = {details = {character = "Mario Super", faction = "Alliance", realmNormalized = "PvP",
		guid = "Player-1-00000001"}, mail = {}},
	[alt] = {details = {character = "Peach Priincess", faction = "Alliance", realmNormalized = "PvP",
		guid = "Player-1-00000002"}, mail = {slot(41, 5, now + 29 * day)}},
	[opposite] = {details = {character = "Other Alt", faction = "Horde", realmNormalized = "PvP",
		guid = "Player-1-00000003"}, mail = {}},
}
local db = {Characters = profiles}
function GetServerTime() return now end
function GetCurrentRegion() return 1 end
function UnitFactionGroup() return profiles[current].details.faction end
function UnitGUID() return profiles[current].details.guid end
function GetSendMailItem(index)
	local row = draft[index]
	if row then return "Material " .. row.itemID, nil, 700, row.itemCount, 1 end
end
function HasSendMailItem(index) return draft[index] ~= nil end
function GetSendMailItemLink(index) return draft[index] and draft[index].itemLink end
function GetItemInfo(query)
	local id = type(query) == "number" and query or tonumber(query:match("item:(%d+)"))
	return "Material " .. id, nil, 1, nil, nil, "Trade Goods", "Herb", nil, nil, 700, nil, 7, 9, 0
end
local inv = {
	GetSource = function() return provider end,
	HasWarband = function() return false end,
	Notify = function(context) assert(context.mail); notices = notices + 1 end,
	GetCount = function(id, opts) assert(opts.bags and opts.includeBank == false); return bagCounts[id] or 0 end,
	Register = function(_, handler) bagListener = handler end,
	Unregister = function() bagListener = nil end,
	Ledger = {
		GetCharacterIdentity = function(_, detail) return detail.character, detail.character, detail.realmNormalized end,
		GetCurrentRuleset = function() return "PvP" end,
		FoldRealm = function(value) return (value or ""):lower() end,
	},
	Store = {
		GetSyncDB = function() return db end,
		GetCharacter = function(key) return profiles[key] end,
		ResolveAccountRecipient = function(address) return address end,
		GetAllCharacters = function() return {home, alt, opposite} end,
		GetCurrentCharacterName = function() return current end,
		GetCharacterFullName = function() return current, profiles[current].details.character, "PvP" end,
		GetAllGuilds = function() return {} end,
	},
}
local flux = {
	Client = {isForever = true, branch = "forever"}, Inventory = inv,
	AcquisitionCosts = {OwnerForGUID = function() end, GetIdentity = function(value) return value and value:match("|H(item:%d+)") end},
	Events = {Register = function(event, callback) handlers[event] = callback end},
	Timer = {After = function() end},
	Mail = {Inbox = {
		Observe = function(_, callback) observer = callback end,
		GetSnapshot = function() return observed end,
		Verify = function(snap, envelope) return snap == observed and snap.envelopes[envelope.index] == envelope end,
	}},
	MailStorage = {Inventory = function(includeRelays)
		assert(includeRelays, "the account view asks for confirmed relay stock as well")
		return storageFacts
	end},
}
Flux = flux
local ns = {Flux = flux, MailStorageContext = {target = "forever"}}
local function load(path) return assert(loadfile(path))("_FluxUI", ns) end
load("Mail/MailStorageRecipients.lua")
load("Inventory/AccountInventory.lua")
local inboxFixture = flux.Mail.Inbox
load("Mail/Inbox.lua")
inboxFixture.RegisterMailboxEvents = flux.Mail.Inbox.RegisterMailboxEvents
flux.Mail.Inbox = inboxFixture
load("Inventory/MailTransit.lua")
local account, transit = flux.AccountInventory, inv.MailTransit
local altID = account.GetObservedCharacterID(alt, profiles[alt].details)
local homeID = account.GetObservedCharacterID(home, profiles[home].details)
local function owned(snapshot, owner, id, source)
	local total = 0
	for _, row in ipairs(snapshot.items) do
		if row.owner == owner and row.itemID == id and (not source or row.source == source) then total = total + row.quantity end
	end
	return total
end

do
	local id = 62541
	local original = flux.AcquisitionCosts.GetIdentity
	flux.AcquisitionCosts.GetIdentity = function(value) return value and value:match("|H([^|]+)|h") end
	local first, second = slot(id, 4), slot(id, 4)
	first.itemLink, second.itemLink = "|Hitem:62541:0:1|h[First]|h", "|Hitem:62541:0:2|h[Second]|h"
	draft = {first, second}
	transit.ObserveSend(alt, "Managed variants", "mixed-variant-deposit")
	transit.Confirm(true, "mixed-variant-deposit")
	local known = {owner = profiles[alt].details.guid, itemID = id, count = 4,
		expiresAt = now + 29 * day, parcelID = "mixed-variant-deposit", link = second.itemLink}
	storageFacts = {known}
	local pending = assert(transit.GetReader()(altID, {}, {[known.parcelID] = {known}}))
	assert(#pending == 1 and pending[1].itemLink == first.itemLink,
		"an observed storage variant covers only its own sent stack")
	local snapshot = account.Snapshot()
	assert(owned(snapshot, altID, id, "storage") == 4 and owned(snapshot, altID, id, "transit") == 4)
	known.link, known.count = nil, 2
	pending = assert(transit.GetReader()(altID, {}, {[known.parcelID] = {known}}))
	assert(#pending == 2 and pending[1].itemCount + pending[2].itemCount == 6,
		"an observation without a link covers only its reported quantity")
	known.expiresAt = now
	pending = assert(transit.GetReader()(altID, {}, {[known.parcelID] = {known}}))
	assert(#pending == 2 and pending[1].itemCount == 4 and pending[2].itemCount == 4,
		"an expired storage observation cannot hide still-pending stock")
	current = alt
	transit.RetireStorage("mixed-variant-deposit")
	current = home
	storageFacts, draft = {}, {}
	flux.AcquisitionCosts.GetIdentity = original
	notices = 0
end

do
	local id = 62542
	local original = flux.AcquisitionCosts.GetIdentity
	flux.AcquisitionCosts.GetIdentity = function(value) return value and value:match("|H([^|]+)|h") end
	local ordinary, stored = slot(id, 4), slot(id, 4)
	ordinary.itemLink, stored.itemLink = "|Hitem:62542:0:1|h[Ordinary]|h", "|Hitem:62542:0:2|h[Stored]|h"
	draft = {ordinary}
	transit.ObserveSend(alt, "Ordinary variant")
	transit.Confirm(true)
	draft = {stored}
	transit.ObserveSend(alt, "Stored variant", "parallel-storage")
	transit.Confirm(true, "parallel-storage")
	local read = transit.GetReader()
	local pending = read(altID, {stored})
	assert(#pending == 1 and pending[1].itemLink == ordinary.itemLink,
		"a concurrent managed parcel cannot spend provider evidence on another variant")
	assert(#read(altID, {stored}, nil, now + 91) == 0,
		"a fresh complete inbox showing only the managed variant retires the absent ordinary variant")
	local before, priorMail = now, profiles[alt].mail
	now = now + 91
	profiles[alt].mail = {{itemID = id, itemCount = 4}}
	transit.NoteSyndicatorInbox(alt)
	assert(#db.accountMailTransit[altID].parcels == 2, "a linkless inbox cannot disprove the ordinary variant")
	profiles[alt].mail = {stored}
	transit.NoteSyndicatorInbox(alt)
	local parcels = db.accountMailTransit[altID].parcels
	assert(#parcels == 1 and parcels[1].storageID == "parallel-storage",
		"provider publication retires only the qualified absent ordinary parcel from the saved journal")
	now, profiles[alt].mail = before, priorMail
	transit.InvalidateSyndicatorInbox(alt)
	db.accountMailTransit[altID] = nil
	draft = {}
	flux.AcquisitionCosts.GetIdentity = original
	notices = 0
end

draft[12] = slot(41, 7)
transit.ObserveSend(alt, "Supplies")
assert(owned(account.Snapshot(), altID, 41) == 5, "a draft is not stock")
transit.Confirm(false)
transit.ObserveSend(alt, "Supplies")
transit.Confirm(true)
transit.Confirm(true)
local snapshot = account.Snapshot()
assert(owned(snapshot, altID, 41) == 12 and owned(snapshot, altID, 41, "transit") == 7,
	"a confirmed send with only a link in the last slot reaches the alt without Syndicator predicting it")
assert(#profiles[alt].mail == 1 and notices == 1, "the provider's records stay unchanged")

load("Inventory/MailTransit.lua")
transit = inv.MailTransit
assert(owned(account.Snapshot(), altID, 41) == 12, "confirmed packages survive reload")
provider = "builtin"
assert(owned(account.Snapshot(), altID, 41) == 12, "a provider change preserves the forecast")
profiles[alt].mail[2] = slot(41, 7, now + 30 * day)
assert(owned(account.Snapshot(snapshot, {mail = true}), altID, 41) == 12
	and owned(account.Snapshot(), altID, 41, "transit") == 0, "a provider prediction replaces the overlay once")
draft, provider = {slot(41, 2)}, "syndicator"
transit.ObserveSend(alt, "Supplies")
transit.Confirm(true)
assert(owned(account.Snapshot(), altID, 41) == 14, "a second identical send stacks alongside the first one")

current = alt
handlers.MAIL_SHOW()
handlers.MAIL_INBOX_UPDATE()
assert(observer)
local function envelope(quantity)
	return {sender = "Mario Super", subject = "Supplies", days = 30, complete = true,
		attachments = quantity > 0 and {slot(41, quantity)} or {}}
end
observer({loaded = 1, total = 2, envelopes = {envelope(7)}})
assert(owned(account.Snapshot(), altID, 41) == 14, "a partial inbox does not discard the unseen second envelope")
profiles[alt].mail = {slot(41, 2, now + 30 * day)}
observer({loaded = 1, total = 1, envelopes = {envelope(2)}})
assert(owned(account.Snapshot(), altID, 41) == 2, "collection and removal of pre-existing stock reset the prediction baseline")
profiles[alt].mail = {}
observer({loaded = 0, total = 0, envelopes = {}})
assert(owned(account.Snapshot(), altID, 41) == 0)
handlers.MAIL_CLOSED()
assert(not observer)

for _, source in ipairs({"builtin", "syndicator"}) do
	provider, current = source, home
	local id = 43
	for _, quantity in ipairs({4, 10}) do
		draft = {slot(id, quantity)}
		transit.ObserveSend(alt, "Identical subject")
		transit.Confirm(true)
	end
	current = alt
	handlers.MAIL_SHOW()
	handlers.MAIL_INBOX_UPDATE()
	local function sameSubject(quantity)
		return {sender = "Mario Super", subject = "Identical subject", days = 30,
			complete = true, attachments = {slot(id, quantity)}}
	end
	observer({loaded = 1, total = 2, envelopes = {sameSubject(4)}})
	assert(owned(account.Snapshot(), altID, id) == 14 and owned(account.Snapshot(), altID, id, "transit") == 10,
		source .. " assigns the exact small envelope without reducing the larger unseen send")
	observer({loaded = 2, total = 2, envelopes = {sameSubject(4), sameSubject(10)}})
	assert(owned(account.Snapshot(), altID, id) == 14, source .. " keeps both quantities when the full inbox loads")
	observer({loaded = 2, total = 2, envelopes = {sameSubject(3), sameSubject(4)}})
	assert(owned(account.Snapshot(), altID, id) == 7,
		source .. " reserves the exact small match while the other parcel is partially collected")
	observer({loaded = 0, total = 0, envelopes = {}})
	handlers.MAIL_CLOSED()
end

for _, source in ipairs({"builtin", "syndicator"}) do
	provider, current = source, home
	local id = 45
	draft = {slot(id, 6)}
	transit.ObserveSend(alt, "Arrival publication")
	transit.Confirm(true)
	local before = account.Snapshot()
	assert(owned(before, altID, id, "transit") == 6)
	current = alt
	handlers.MAIL_SHOW()
	handlers.MAIL_INBOX_UPDATE()
	local item = slot(id, 6)
	item.iconTexture, item.quality = 700, 1
	local row = {sender = "Mario Super", subject = "Arrival publication", days = 30,
		complete = true, attachments = {item}}
	local publications = notices
	observer({loaded = 1, total = 2, envelopes = {row}})
	assert(notices == publications + 1, source .. " publishes arrival when the item and quantity stay the same")
	local refreshed = account.Snapshot(before, {mail = true})
	assert(owned(refreshed, altID, id, "mail") == 6 and owned(refreshed, altID, id, "transit") == 0,
		"the inventory refresh moves the same six items to ordinary mail")
	observer({loaded = 1, total = 2, envelopes = {row}})
	assert(notices == publications + 1, "an unchanged inbox does not notify twice")
	item.iconTexture = 701
	observer({loaded = 1, total = 2, envelopes = {row}})
	assert(notices == publications + 2, "new attachment metadata refreshes the observed parcel")
	observer({loaded = 0, total = 0, envelopes = {}})
	handlers.MAIL_CLOSED()
end

for _, source in ipairs({"builtin", "syndicator"}) do
	provider, current, draft = source, home, {slot(44, 9)}
	transit.ObserveSend(alt, "Supplies")
	transit.Confirm(true)
	current = alt
	if source == "syndicator" then
		Enum = {PlayerInteractionType = {MailInfo = 17}}
		handlers.PLAYER_INTERACTION_MANAGER_FRAME_SHOW(nil, 18)
		assert(not observer, "unrelated interactions do not open the transit observer")
		handlers.PLAYER_INTERACTION_MANAGER_FRAME_SHOW(nil, 17)
	else
		handlers.MAIL_SHOW()
	end
	handlers.MAIL_INBOX_UPDATE()
	local item = slot(44, 9)
	item.slot = 3
	local mail = {index = 1, sender = "Mario Super", subject = "Supplies", days = 30,
		complete = true, attachments = {item}}
	local other = {index = 1, sender = "Someone", subject = "Other", complete = true, attachments = {}}
	bagCounts[44] = 0
	observed = {loaded = 1, total = 55, envelopes = {mail}}
	observer(observed)
	handlers.MAIL_SHOW()
	hooks.TakeInboxItem(1, item.slot)
	assert(bagListener, "a verified manual last-stack take watches the existing bag publication")
	handlers.MAIL_FAILED()
	assert(not bagListener and transit.HasPendingCharacter(alt), "a failed take leaves the transfer in mail")
	hooks.AutoLootMailItem(1)
	observed = {loaded = 1, total = 54, envelopes = {other}}
	observer(observed)
	assert(transit.HasPendingCharacter(alt), "an inbox delta alone does not confirm the pickup")
	bagCounts[44] = 9
	bagListener()
	assert(not bagListener and not transit.HasPendingCharacter(alt), source .. " retires collected stock from a partial inbox")
	if source == "syndicator" then
		handlers.PLAYER_INTERACTION_MANAGER_FRAME_HIDE(nil, 17)
		assert(not observer, "the native interaction close releases transit observation")
		Enum = nil
	else
		handlers.MAIL_CLOSED()
	end
end

do
	local id = 53
	local function variant(suffix)
		return ("|Hitem:%d:0:%d|h[Material]|h"):format(id, suffix)
	end
	local original = flux.AcquisitionCosts.GetIdentity
	flux.AcquisitionCosts.GetIdentity = function(value) return value and value:match("|H([^|]+)|h") end
	local sent, unrelated = slot(id, 2), slot(id, 2)
	sent.itemLink, unrelated.itemLink, sent.slot, unrelated.slot = variant(1), variant(2), 1, 1
	current, draft = home, {sent}
	transit.ObserveSend(alt, "Matching subject")
	transit.Confirm(true)
	current = alt
	handlers.MAIL_SHOW()
	handlers.MAIL_INBOX_UPDATE()
	local row = {index = 1, sender = "Mario Super", subject = "Matching subject", days = 30,
		complete = true, attachments = {unrelated}}
	observed = {loaded = 1, total = 55, envelopes = {row}}
	observer(observed)
	local group = assert(account.Query(account.Snapshot(), {query = "53"})[1])
	assert(group.item.link == sent.itemLink and group.item.source == "transit",
		"a sibling variant with the same mail subject cannot overwrite the tracked shipment")
	hooks.TakeInboxItem(1, unrelated.slot)
	assert(not bagListener, "the unrelated attachment cannot provide pickup evidence for the tracked parcel")
	row.attachments = {sent}
	observed = {loaded = 1, total = 55, envelopes = {row}}
	observer(observed)
	hooks.TakeInboxItem(1, sent.slot)
	assert(bagListener, "the matching variant qualifies the native pickup")
	handlers.MAIL_FAILED()
	observer({loaded = 0, total = 0, envelopes = {}})
	handlers.MAIL_CLOSED()
	flux.AcquisitionCosts.GetIdentity = original
end

do
	local id = 54
	local original = flux.AcquisitionCosts.GetIdentity
	flux.AcquisitionCosts.GetIdentity = function(value) return value and value:match("|H([^|]+)|h") end
	local function variant(suffix, count)
		local row = slot(id, count, now + 29 * day)
		row.itemLink = ("|Hitem:%d:0:%d|h[Material]|h"):format(id, suffix)
		return row
	end
	local old = variant(2, 1)
	local mailboxBefore = profiles[alt].mail
	profiles[alt].mail = {old}
	current, provider, draft = home, "syndicator", {variant(1, 3)}
	transit.ObserveSend(alt, "Supplies by variant")
	transit.Confirm(true)
	profiles[alt].mail = {old, variant(2, 3)}
	local view = account.Snapshot()
	assert(owned(view, altID, id, "mail") == 4 and owned(view, altID, id, "transit") == 3,
		"a new provider row with the wrong variant cannot cover the outgoing attachment")
	load("Inventory/MailTransit.lua")
	transit = inv.MailTransit
	assert(owned(account.Snapshot(), altID, id, "transit") == 3,
		"the variant baseline survives a reload")
	local wallet = db.accountMailTransit[altID]
	local variantBase = wallet.variantBase
	wallet.variantBase = nil
	assert(owned(account.Snapshot(), altID, id, "transit") == 0,
		"an older saved journal retains its aggregate baseline")
	wallet.variantBase = variantBase
	profiles[alt].mail[3] = variant(1, 1)
	assert(owned(account.Snapshot(), altID, id, "transit") == 2,
		"an exact partial observation replaces only the represented quantity")
	profiles[alt].mail[3] = variant(1, 3)
	assert(owned(account.Snapshot(), altID, id, "transit") == 0,
		"the exact variant can replace all of its forecast")
	profiles[alt].mail[3] = {itemID = id, itemCount = 3}
	assert(owned(account.Snapshot(), altID, id, "transit") == 0,
		"linkless provider rows retain item-ID fallback")
	current = alt
	handlers.MAIL_SHOW()
	handlers.MAIL_INBOX_UPDATE()
	observer({loaded = 2, total = 2, envelopes = {
		{index = 1, sender = "Mario Super", subject = "Supplies by variant",
			days = 30, complete = true, attachments = {variant(1, 3)}},
		{index = 2, sender = "Someone", subject = "Separate stock",
			days = 30, complete = true, attachments = {variant(1, 1)}},
	}})
	profiles[alt].mail = {variant(1, 1)}
	assert(owned(account.Snapshot(), altID, id) == 4,
		"a complete native inbox rebases the exact pool around untracked copies")
	observer({loaded = 0, total = 0, envelopes = {}})
	assert(not db.accountMailTransit[altID], "an empty native inbox retires the observed envelope")
	handlers.MAIL_CLOSED()
	profiles[alt].mail = mailboxBefore
	flux.AcquisitionCosts.GetIdentity = original
end

current, draft = home, {slot(50, 20)}
transit.ObserveSend(opposite, "Off scope")
transit.Confirm(true)
assert(not transit.HasPendingCharacter(opposite), "normal items are never projected to an ineligible faction")
transit.ObserveSend(alt, "Flux Relay", "outbound")
transit.Confirm(true, "outbound")
assert(owned(account.Snapshot(), altID, 50, "transit") == 20, "a managed self-relay is visible immediately")
local relay = {owner = profiles[alt].details.guid, itemID = 50, count = 20, link = link(50),
	parcelID = "outbound", expiresAt = now + 30 * day, relay = true}
storageFacts[1] = relay
profiles[alt].mail[1] = slot(50, 20, relay.expiresAt)
current = alt
transit.ObserveStorageInbox({{id = "outbound", complete = true, expiresAt = relay.expiresAt,
	items = {slot(50, 20)}}}, true)
assert(owned(account.Snapshot(), altID, 50) == 20, "physical relay stock replaces both the forecast and matching provider rows")
storageFacts, profiles[alt].mail = {}, {}
transit.ObserveSend(home, "Flux Relay Home", "return")
transit.Confirm(true, "return")
transit.RetireStorage("outbound")
assert(owned(account.Snapshot(), altID, 50) == 0 and owned(account.Snapshot(), homeID, 50) == 20,
	"the return parcel transfers the ledger to the home character")

current = home
local preClick
SendMailFrame = {IsShown = function() return true end}
SendMailNameEditBox = {GetText = function() return alt end}
SendMailSubjectEditBox = {GetText = function() return "Native click" end}
SendMailMailButton = {HookScript = function(_, event, handler)
	assert(event == "PreClick")
	preClick = handler
end}
handlers.MAIL_SHOW()
draft[12] = slot(60, 9)
local preparedReviewedSend, preparedGoldSend
account.PrepareNativeStorageTransferSend = function(address, subject)
	preparedReviewedSend = address == alt and subject == "Native click"
end
inv.PendingGold = {PrepareGoldSend = function(address, subject)
	preparedGoldSend = address == alt and subject == "Native click"
end}
preClick()
assert(preparedReviewedSend, "the native pre-click also captures the reviewed batch parcel")
assert(preparedGoldSend, "the native pre-click also captures any eligible attached gold")
account.PrepareNativeStorageTransferSend = nil
inv.PendingGold = nil
draft = {}
transit.ObserveSend(alt, "Native click")
draft[1] = slot(60, 9)
transit.ConfirmGeneric()
assert(owned(account.Snapshot(), altID, 60) == 0, "generic success with an occupied draft does not publish items")
draft = {}
transit.ConfirmGeneric()
transit.Confirm(true)
assert(owned(account.Snapshot(), altID, 60) == 9, "a native pre-click captures attachments cleared before the send hook")

storageFacts = {{owner = profiles[alt].details.guid, itemID = 62, count = 4, link = link(62),
	parcelID = "stored", expiresAt = now + 29 * day}}
local all = account.Query(account.Snapshot(), {query = "62"})
assert(#all == 1 and all[1].quantity == 4 and all[1].item.source == "storage",
	"All items includes Mail Storage alongside inbox and sent stock")
assert(#account.Query(account.Snapshot(), {query = "62", source = "mail"}) == 0,
	"the Normal mail filter excludes Mail Storage")

provider = "builtin"
local alternate = {details = profiles[alt].details, mail = {slot(63, 3, now + 29 * day)}}
Syndicator = {API = {GetCharacter = function(key) if key == alt then return alternate end end}}
profiles[alt].mail = {}
assert(owned(account.Snapshot(), altID, 63, "mail") == 3,
	"the Syndicator inbox fills an unobserved native record")
profiles[alt].mailInboxObserved, profiles[alt].mailInboxObservedAt = true, now + 1
assert(owned(account.Snapshot(), altID, 63) == 0, "a verified empty native inbox wins over older provider rows")

provider = "syndicator"
db.Characters = {[alt] = {details = profiles[alt].details, mail = {slot(64, 6, now + 29 * day)},
	mailInboxObserved = true, mailInboxObservedAt = now + 1}}
assert(owned(account.Snapshot(), altID, 64, "mail") == 6,
	"a verified native inbox fills an unobserved Syndicator record")
now = now + 2
transit.NoteSyndicatorInbox(alt)
assert(owned(account.Snapshot(), altID, 64) == 0, "a newer verified Syndicator inbox supersedes the older native copy")
print("Confirmed alt item mail, provider handoff, collection, and relay return passed")

do
	local itemID = 5634
	local guid = profiles[alt].details.guid
	local providerMail, builtinMail = {}, {}
	storageFacts = {}
	flux.MailStorage.Characters = function()
		return {{key = guid, name = profiles[alt].details.character, ruleset = "PvP",
			faction = "Alliance", sameAccount = true}}
	end
	for index, parcel in ipairs({{0, 60}, {14, 60}, {29, 58}, {62, 15}}) do
		local expiry, total = now + 29 * day + parcel[1], parcel[2]
		while total > 0 do
			local count = math.min(total, 5)
			storageFacts[#storageFacts + 1] = {owner = guid, itemID = itemID, count = count,
				link = link(itemID), expiresAt = expiry, parcelID = "potion-" .. index, slot = #storageFacts + 1}
			providerMail[#providerMail + 1] = slot(itemID, count, expiry)
			builtinMail[#builtinMail + 1] = slot(itemID, count, expiry + 14)
			total = total - count
		end
	end
	provider, profiles[alt].details.guid, profiles[alt].mail = "syndicator", nil, providerMail
	local function checkPotions()
		local reported = account.Snapshot()
		local group = account.Query(reported, {query = "5634"})
		assert(#group == 1 and group[1].quantity == 193 and owned(reported, altID, itemID, "storage") == 193
			and owned(reported, altID, itemID, "mail") == 0,
			"the four recorded storage parcels supply 193 potions once in the eligible alt's inventory")
	end
	checkPotions()
	local ordinary = slot(itemID, 4, now + 28 * day)
	providerMail[#providerMail + 1] = ordinary
	local reported = account.Snapshot()
	assert(owned(reported, altID, itemID, "mail") == 4 and owned(reported, altID, itemID) == 197)
	providerMail[#providerMail] = nil

	provider, profiles[alt].details.guid, profiles[alt].mail = "builtin", guid, builtinMail
	profiles[alt].mailInboxObservedAt = now + 1
	checkPotions()
	assert(#builtinMail == 39 and #providerMail == 39, "the provider data is returned untouched")
	local knownAuction = slot(itemID, 2, builtinMail[1].expirationTime)
	knownAuction.auctionDelivery = true
	builtinMail[#builtinMail + 1] = knownAuction
	reported = account.Snapshot()
	assert(owned(reported, altID, itemID, "incoming") == 2 and owned(reported, altID, itemID) == 195,
		"a classified auction attachment at a coincident expiry remains separate")
	local isolated = slot(itemID, 5, now + 27 * day + 14)
	local nearby = {{itemID = itemID, count = 5, link = link(itemID), expiresAt = now + 27 * day}}
	assert(transit.WithoutStoredMail({isolated}, nearby, true)[1] == isolated,
		"a single nearby expiry cannot prove two observations overlap")
	print("Mail Storage and provider inbox snapshots count the four Forever potion parcels once.")
end

do
	local id, expiry = 71, now + 29 * day
	local original = flux.AcquisitionCosts.GetIdentity
	flux.AcquisitionCosts.GetIdentity = function(value) return value and value:match("|H([^|]+)|h") end
	local function variant(suffix)
		return ("|Hitem:%d:0:%d|h[Material]|h"):format(id, suffix)
	end
	local known = {itemID = id, itemCount = 5, itemLink = variant(1), expirationTime = expiry}
	local unidentified = {itemID = id, itemCount = 5, expirationTime = expiry}
	local ordinary = {itemID = id, itemCount = 5, itemLink = variant(3), expirationTime = expiry}
	local mailed = {unidentified, known, ordinary}
	local stored = {
		{itemID = id, count = 5, link = variant(1), expiresAt = expiry},
		{itemID = id, count = 5, link = variant(2), expiresAt = expiry},
	}
	local filtered = transit.WithoutStoredMail(mailed, stored)
	assert(not filtered[1] and not filtered[2] and filtered[3] == ordinary,
		"a linkless row cannot claim the exact storage match before the linked row is reconciled")
	assert(mailed[1] == unidentified and mailed[2] == known and stored[1].count == 5,
		"deduplication leaves both source observations intact")
	unidentified.itemCount = 7
	filtered = transit.WithoutStoredMail(mailed, stored)
	assert(filtered[1].itemCount == 2 and filtered[1].count == 2
		and not filtered[2] and filtered[3] == ordinary and unidentified.itemCount == 7,
		"only the available storage quantity is deducted from a larger linkless row")
	local shifted = {
		{itemID = id, itemCount = 5, itemLink = variant(2), expirationTime = expiry + 14},
		{itemID = id, itemCount = 5, itemLink = variant(1), expirationTime = expiry + 14},
		{itemID = id, itemCount = 8, itemLink = variant(1), expirationTime = expiry + 514},
	}
	stored[3] = {itemID = id, count = 8, link = variant(1), expiresAt = expiry + 500}
	assert(next(transit.WithoutStoredMail(shifted, stored, true)) == nil,
		"equal expiration and quantity do not force provider and storage variants to arrive in the same order")
	shifted[1].itemLink = nil
	assert(next(transit.WithoutStoredMail(shifted, stored, true)) == nil,
		"the shifted match reserves the linked stack before using a linkless row")
	shifted[1].itemLink = variant(3)
	assert(transit.WithoutStoredMail(shifted, stored, true) == shifted,
		"a conflicting linked variant prevents removing the shifted set")
	flux.AcquisitionCosts.GetIdentity = original
end

do
	local itemID = 5634
	local sent = now
	current, provider, storageFacts = home, "syndicator", {}
	profiles[alt].mail = {}
	profiles[alt].mailInboxObserved, profiles[alt].mailInboxObservedAt = nil, nil
	db.Characters = profiles
	for _ = 1, 3 do
		draft = {slot(itemID, 60)}
		transit.ObserveSend(alt, "Returned supplies")
		transit.Confirm(true)
	end
	profiles[home].auctions, profiles[alt].bags = {slot(itemID, 173), slot(987654, 20)}, {{slot(itemID, 13)}}
	local function displayed()
		return assert(account.Query(account.Snapshot(), {query = "5634"})[1]).quantity
	end
	assert(displayed() == 193, "active listings do not inflate mailed or carried stock")
	now = sent + 140
	db.accountMailSyndicatorSeen[altID] = sent + 20
	assert(displayed() == 193, "an older empty inbox alone cannot erase a recent send after time passes")
	db.accountMailSyndicatorSeen[altID] = now
	assert(displayed() == 13, "a persisted complete Forever inbox after the delivery allowance excludes collected mail")
	transit.InvalidateSyndicatorInbox(alt)
	assert(displayed() == 193, "an unverified replacement cannot reuse the previous inbox's completeness")

	provider = "builtin"
	profiles[alt].mailInboxObserved, profiles[alt].mailInboxObservedAt = true, now
	assert(displayed() == 13, "a complete built-in inbox excludes the same stale forecasts")
	profiles[alt].mail = {slot(itemID, 5, now + 30 * day)}
	assert(displayed() > 13, "a flat inbox with the same item cannot disprove the exact envelope")
	provider, profiles[alt].mail = "syndicator", {}
	transit.NoteSyndicatorInbox(alt)
	for _, parcel in ipairs(db.accountMailTransit[altID] and db.accountMailTransit[altID].parcels or {}) do
		assert(parcel.items[1].itemID ~= itemID, "a fresh complete inbox retires the persisted forecast")
	end
	assert(displayed() == 13)
	for _, source in ipairs({"builtin", "syndicator"}) do
		provider = source
		local snapshot = account.Snapshot()
		assert(not snapshot.sources.auctions and #account.Query(snapshot, {query = "987654", physical = true}) == 0,
			"an auction-only item is absent in both inventory modes")
		snapshot.items[#snapshot.items + 1] = {source = "auctions", itemID = 987654, quantity = 20}
		local refreshed = account.Snapshot(snapshot, {mail = true})
		assert(not refreshed.sources.auctions and #account.Query(refreshed, {query = "987654"}) == 0,
			"an incremental refresh discards a cached listing from the old viewer")
	end
	print("A complete Forever inbox retires collected parcels and the viewer counts only the 13 carried potions.")
end

do
	local id, mailExpiry, storageExpiry = 72, now + 5, now + 10
	provider = "builtin"
	profiles[alt].mail = {slot(id, 5, mailExpiry)}
	storageFacts = {{owner = profiles[alt].details.guid, itemID = id, count = 3,
		link = link(id), expiresAt = storageExpiry, parcelID = "expiring", slot = 1}}
	local snapshot = account.Snapshot()
	assert(snapshot.nextItemExpiry == mailExpiry and owned(snapshot, altID, id) == 8,
		"the snapshot exposes the earliest observed attachment expiry")
	now = mailExpiry
	snapshot = account.Snapshot(snapshot, {bags = true})
	assert(snapshot.nextItemExpiry == storageExpiry and owned(snapshot, altID, id, "mail") == 0
		and owned(snapshot, altID, id, "storage") == 3,
		"an unrelated inventory refresh also retires expired cached mail")
	now = storageExpiry
	snapshot = account.Snapshot(snapshot, {mail = true, storage = true})
	assert(snapshot.nextItemExpiry ~= storageExpiry and owned(snapshot, altID, id) == 0,
		"an expired storage observation is removed even if its provider still holds it")
end
