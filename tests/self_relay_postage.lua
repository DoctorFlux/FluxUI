local db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 750, Relay = 20}
local actor, frame, draft, carried, cursor, attached, relayID, storage
local timers, clock, log, sentGold = {}, 0, {}, nil
local holdGold, holdAcknowledgment, batchSize = true, false, 13
local knownRelayBalance, renewalRun = 20, false
local delayWalletUpdate, reportedWallet
local exerciseBatchHistory, holdBatchAcknowledgment, batchAccount, historyDB, historyAckFirst
local exerciseRelayCost, costLedger, exerciseNativeCost, nativeHooks, receiptEvents
local function emit(event, ...)
    frame.OnEvent(frame, event, ...)
    for _, handler in pairs(receiptEvents and receiptEvents[event] or {}) do handler(event, ...) end
end
local function pulse(count)
    for _ = 1, count or 50 do
        clock = clock + 0.10
        local work = timers
        timers = {}
        for _, task in ipairs(work) do
            if task.at <= clock then task.run() else timers[#timers + 1] = task end
        end
    end
end

function GetTime() return clock end
function GetServerTime() return 1760000000 + math.floor(clock) end
function GetNormalizedRealmName() return "TestRealm" end
function GetCurrentRegion() return 3 end
function UnitFactionGroup() return "Alliance" end
function UnitName() return actor end
function GetMoney() return reportedWallet or wallets[actor] end
function GetSendMailMoney() return attached end
function GetSendMailCOD() return 0 end
function SetSendMailMoney(value) attached = value end
function GetSendMailPrice()
    local count = 0
    for _ in pairs(draft) do count = count + 1 end
    return 30 * math.max(1, count)
end
function CreateFrame()
    frame = {events = {}, RegisterEvent = function(self, event) self.events[event] = true end,
        SetScript = function(self, key, fn) self[key] = fn end}
    return frame
end
C_Timer = {After = function(delay, run) timers[#timers + 1] = {at = clock + delay, run = run} end}
NUM_BAG_SLOTS = 0
local function link(id) return "|Hitem:" .. id .. ":0:0|h[Material]|h" end
C_Container = {
    GetContainerNumSlots = function() return 24 end,
    GetContainerNumFreeSlots = function()
        local free = 24
        for _ in pairs(carried) do free = free - 1 end
        return free, 0
    end,
    GetContainerItemInfo = function(_, slot)
        local stack = carried[slot]
        if stack then return {hyperlink = link(stack.id), stackCount = 1} end
    end,
    PickupContainerItem = function(_, slot) cursor, carried[slot] = carried[slot], nil end,
}
function GetCursorInfo() if cursor then return "item" end end
function ClickSendMailItemButton(slot)
    draft[slot], cursor = cursor, draft[slot]
end
function HasSendMailItem(slot) return draft[slot] ~= nil end
function GetSendMailItem(slot)
    if draft[slot] then return "Material", draft[slot].id, 123, 1 end
end
function GetSendMailItemLink(slot) if draft[slot] then return link(draft[slot].id) end end
function GetInboxNumItems() return #inbox[actor], #inbox[actor] end
function GetInboxHeaderInfo(index)
    local mail = inbox[actor][index]
    if not mail then return end
    local count = 0
    for _ in pairs(mail.items) do count = count + 1 end
    return nil, nil, mail.sender, mail.subject, mail.money, 0, mail.days or 29, count > 0 and count or nil,
        false, mail.returned == true
end
function InboxItemCanDelete(index) return inbox[actor][index].returned == true end
function ReturnInboxItem(index)
    local mail = table.remove(inbox[actor], index)
    local sender = mail.sender
    mail.sender, mail.subject, mail.days, mail.returned = actor, "Returned: " .. mail.subject, 30, true
    table.insert(inbox[sender], mail)
    log[#log + 1] = "return"
    emit("MAIL_INBOX_UPDATE")
end
function GetInboxItem(index, slot)
    local item = inbox[actor][index].items[slot]
    if item then return "Material", item.id, 123, 1 end
end
function GetInboxItemLink(index, slot)
    local item = inbox[actor][index].items[slot]
    if item then return link(item.id) end
end
function TakeInboxItem(index, slot)
    if nativeHooks and nativeHooks.TakeInboxItem then nativeHooks.TakeInboxItem(index, slot) end
    local mail = inbox[actor][index]
    assert(wallets[actor] > 0 and mail.money == 0, "funding has reached the wallet before any managed item moves")
    local free = 1
    while carried[free] do free = free + 1 end
    carried[free], mail.items[slot] = mail.items[slot], nil
    if not next(mail.items) then table.remove(inbox[actor], index) end
    log[#log + 1] = "take-item"
    emit("MAIL_SUCCESS")
    emit("MAIL_INBOX_UPDATE")
end
function TakeInboxMoney(index)
    local mail = table.remove(inbox[actor], index)
    assert(mail.sender == (renewalRun and "Relay" or "Home") and mail == sentGold,
        "only the exact postage envelope is opened")
    wallets[actor] = wallets[actor] + mail.money
    log[#log + 1] = "take-gold"
    emit("MAIL_SUCCESS")
    emit("MAIL_INBOX_UPDATE")
end
function SendMail(address, subject, body)
    assert(body == "")
    local alt = assert(address:match("^([^-]+)"))
    local charge = GetSendMailPrice() + attached
    assert(charge <= wallets[actor], "the live wallet covers the native command")
    if delayWalletUpdate and actor == "Home" then reportedWallet = wallets[actor] end
    wallets[actor] = wallets[actor] - charge
    local message = {sender = actor, subject = subject, money = attached, items = draft}
    if attached > 0 then
        assert(not next(draft) and not sentGold, "one gold-only envelope funds the whole batch")
        sentGold = message
        if not holdGold then table.insert(inbox[alt], message) end
    else
        if exerciseBatchHistory then
            batchAccount.ObserveStorageTransferSend(address, subject)
        elseif exerciseRelayCost and actor == "Home" and not relayID then
            relayID = assert(storage.LinkOutgoingBatch(subject, "relay-cost-fixture", 1))
        elseif not renewalRun and not exerciseRelayCost then
            local _, budgetID = storage.LinkOutgoingBatch(subject, "test-batch", relayID and 2 or 1)
            if actor == "Home" then relayID = assert(budgetID) end
        end
        table.insert(inbox[alt], message)
    end
    draft, attached = {}, 0
    if not (message.money > 0 and holdAcknowledgment
        or (exerciseBatchHistory or exerciseRelayCost) and holdBatchAcknowledgment) then
        if exerciseBatchHistory and historyAckFirst then batchAccount.ConfirmStorageTransferSend(true) end
        emit("MAIL_SEND_SUCCESS")
        if exerciseBatchHistory and not historyAckFirst then batchAccount.ConfirmStorageTransferSend(true) end
    end
end

local function login(name, open, onEmit, migrationRoot)
    actor, timers, draft, carried, cursor, attached = name, {}, {}, {}, nil, 0
    local callbacks = {}
    local context = {target = "retail", L = {}, state = {db = db, characterKey = "player-" .. name}}
    function context:On(event, fn) callbacks[event] = fn end
    function context:Emit(event)
        if onEmit then onEmit(event) end
    end
    local account = {
        ResolveGoldMailRecipient = function() return {money = knownRelayBalance} end,
        GetSelfRelayDraftSize = function(count) return relayID and count or batchSize, relayID end,
        GetCharacters = function() return {} end,
    }
    local ns = {MailStorageContext = context, Flux = {AccountInventory = account}}
    if migrationRoot then
        ns.Flux.Client = {isLiveMidnight = true}
        ns.Flux.AfterLogin = function(callback) callbacks.READY = callback end
        ns.Flux.Inventory = {Store = {
            GetSyncDB = function() return migrationRoot end,
            GetCharacterFullName = function() return "player-" .. name end,
        }}
        assert(loadfile("Mail/StorageContext.lua"))("_FluxUI", ns)
    end
    if exerciseRelayCost then
        UnitGUID = function() return actor == "Home" and "Player-1-0000FACE" or "Player-1-0000BEAD" end
        ns.Flux.Client = {branch = "retail"}
        ns.Flux.Inventory = {Store = {GetSyncDB = function() return historyDB end}}
        assert(loadfile("Inventory/AcquisitionCosts.lua"))("_FluxUI", ns)
        costLedger = ns.Flux.AcquisitionCosts
        account.ResolveMailRecipient = function(address)
            local character = address:match("^([^-]+)")
            local guid = character == "Home" and "Player-1-0000FACE" or character == "Relay" and "Player-1-0000BEAD"
            if guid then return {costOwner = costLedger.OwnerForGUID(guid)} end
        end
    end
    for _, file in ipairs({"StorageLocale", "MailStorageTransfer", "MailStorageRecipients", "MailStoragePacking",
        "MailStorageEnvelope", "MailStorageWire", "MailStorageRelayChoice", "MailStorage"}) do
        assert(loadfile("Mail/" .. file .. ".lua"))("_FluxUI", ns)
    end
    callbacks.READY()
    storage = ns.Flux.MailStorage
    if exerciseNativeCost then
        nativeHooks, receiptEvents = {}, {}
        function hooksecurefunc(name, callback) nativeHooks[name] = callback end
        ns.Flux.Events = {
            Register = function(event, handler)
                receiptEvents[event] = receiptEvents[event] or {}
                receiptEvents[event][handler] = handler
            end,
            Unregister = function(event, handler) receiptEvents[event][handler] = nil end,
        }
        account.GetCurrentCharacterID = function() return "player-" .. actor end
        ns.Flux.Inventory.Store.GetCurrentCharacterName = function() return actor .. "-TestRealm" end
        ns.Flux.Mail = {}
        MailFrame = {IsShown = function() return true end}
        assert(loadfile("Mail/AccountTransfer.lua"))("_FluxUI", ns)
        assert(loadfile("Mail/AccountTransferReceipts.lua"))("_FluxUI", ns)
        batchAccount = account
    end
    if exerciseBatchHistory then
        batchAccount = account
        account.GetCurrentCharacterID = function() return "player-" .. actor end
        ns.Flux.AcquisitionCosts = ns.Flux.AcquisitionCosts or {GetCurrentOwner = function() end}
        ns.Flux.Inventory = ns.Flux.Inventory or {Store = {GetSyncDB = function() return historyDB end}}
        ns.Flux.Inventory.Store.GetCurrentCharacterName = function() return actor .. "-TestRealm" end
        ns.Flux.Mail = {IsExpandedSendActive = function() return true end}
        SendMailFrame = {IsShown = function() return true end}
        assert(loadfile("Mail/AccountTransfer.lua"))("_FluxUI", ns)
    end
    if open then emit("MAIL_SHOW"); emit("MAIL_INBOX_UPDATE"); pulse() end
    return storage, account, ns.Flux
end
login("Relay", true)
emit("MAIL_CLOSED")
local home = login("Home", true)
for i = 1, 12 do draft[i] = {id = 100 + i} end
local ok, reason = home.DepositSelf()
assert(not ok and reason:find("every outgoing parcel", 1, true) and #draft == 12 and #inbox.Relay == 0,
    "sender shortfall leaves the entire draft in place")
wallets.Home = 790
holdAcknowledgment = true
assert(home.DepositSelf())
pulse(3)
assert(sentGold and sentGold.money == 370 and wallets.Home == 30, "13 return stacks cost 390 copper minus 20 on the alt")
emit("MAIL_CLOSED")
emit("MAIL_SEND_SUCCESS")
home = login("Home", true)
draft[1] = {id = 113}
assert(home.DepositSelf())
pulse()
assert(wallets.Home == 0 and #inbox.Relay == 2, "resume uses the budget from the first parcel")
emit("MAIL_CLOSED")

inbox.Relay[3] = {sender = "Stranger", subject = sentGold.subject, money = sentGold.money, items = {}}
local relay = login("Relay", true)
assert(#log == 0 and relay.GetRelayActions()[1].phase == "waiting", "funding that has not arrived gates all item collection")
table.insert(inbox.Relay, sentGold)
emit("MAIL_INBOX_UPDATE")
pulse(240)
assert(log[1] == "take-gold" and #log == 14 and #inbox.Home == 2 and wallets.Relay == 0,
    "the relay collects exact gold first and sends two return parcels without running short")
assert(#inbox.Relay == 1 and inbox.Relay[1].sender == "Stranger", "unrelated money mail stays untouched")

local function singleParcel(stacks, startingBalance, cachedBalance)
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = startingBalance}
    batchSize, knownRelayBalance, holdGold, holdAcknowledgment = stacks, cachedBalance, false, false
    log, sentGold, relayID = {}, nil, nil
    login("Relay", true)
    emit("MAIL_CLOSED")
    local home = login("Home", true)
    for i = 1, stacks do draft[i] = {id = 100 + i} end
    assert(home.DepositSelf())
    pulse()
    emit("MAIL_CLOSED")
end

singleParcel(12, 20, 20)
assert(sentGold.money == 340, "a full native parcel needs one 340 copper top-up at a 20 copper balance")
login("Relay", true)
pulse(240)
assert(log[1] == "take-gold" and #log == 13 and #inbox.Home == 1 and wallets.Relay == 0)
emit("MAIL_CLOSED")

singleParcel(3, 10, 10)
assert(sentGold.money == 80, "a partial native parcel is funded for its actual three stacks")
login("Relay", true)
pulse(100)
assert(log[1] == "take-gold" and #log == 4 and #inbox.Home == 1 and wallets.Relay == 0)
emit("MAIL_CLOSED")

singleParcel(1, 30, 30)
assert(not sentGold, "an adequately funded alt needs no extra letter")
login("Relay", true)
pulse(100)
assert(log[1] == "take-item" and #inbox.Home == 1 and wallets.Relay == 0)
emit("MAIL_CLOSED")

singleParcel(1, 0, 0)
local firstTopUp = sentGold
assert(firstTopUp and firstTopUp.money == 30)
local fundingRoot = assert(home.IsRelayPostageSubject(firstTopUp.subject))
local firstParcel = assert(db.mailStorage.parcels[fundingRoot])
home = login("Home", true)
draft[1] = {id = 102}
assert(home.DepositSelf(), "a later parcel shares the original funding route")
emit("MAIL_CLOSED")
-- Restore the journal after the first parcel and its funding have already settled.
firstParcel.relayPostage.collected = true
firstParcel.forwardedAt = GetServerTime()
db.mailStorage.relays[fundingRoot] = nil
for index = #inbox.Relay, 1, -1 do
    local envelope = inbox.Relay[index]
    if envelope == firstTopUp or envelope.items[1] and envelope.items[1].id == 101 then
        table.remove(inbox.Relay, index)
    end
end
sentGold = nil
login("Relay", true)
assert(#log == 0, "an observed new shortage after earlier funding leaves the attachment in mail")
emit("MAIL_CLOSED")
login("Home", true)
assert(sentGold and sentGold.money == 30 and sentGold.subject ~= firstTopUp.subject,
    "a second shortfall uses its own funding envelope")
emit("MAIL_CLOSED")
local fundedRelay = login("Relay", false)
fundedRelay.ConfirmRelayPostageReceipt(firstTopUp.subject, firstTopUp.money, "Home")
assert(not db.mailStorage.parcels[fundingRoot].relayPostage.collected,
    "an old receipt for the same amount cannot satisfy the new top-up")
emit("MAIL_SHOW"); emit("MAIL_INBOX_UPDATE"); pulse(100)
assert(log[1] == "take-gold" and log[2] == "take-item" and #inbox.Home == 1 and wallets.Relay == 0)
emit("MAIL_CLOSED")

singleParcel(1, 0, 30)
assert(not sentGold, "the initial send used the last known balance")
login("Relay", true)
assert(#log == 0, "when the real wallet is short the relay waits before touching the item")
emit("MAIL_CLOSED")
login("Home", true)
assert(sentGold and sentGold.money == 30, "the home character funds the observed shortfall on its next mailbox visit")
emit("MAIL_CLOSED")
login("Relay", true)
pulse(100)
assert(log[1] == "take-gold" and #log == 2 and #inbox.Home == 1)
emit("MAIL_CLOSED")

local function renewal(homeBalance, altBalance, stacks, manual, delayedFunding, deferLast)
    renewalRun, holdGold = true, delayedFunding == true
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = homeBalance + 30 * stacks, Relay = altBalance}
    log, sentGold, relayID, knownRelayBalance = {}, nil, nil, homeBalance
    login("Relay", true)
    emit("MAIL_CLOSED")
    local home = login("Home", true)
    local slot = 0
    for i = 1, stacks do
        slot = slot + 1
        draft[slot] = {id = 100 + i}
        if slot == 12 or i == stacks then
            assert(home.Deposit("Relay"))
            pulse()
            slot = 0
        end
    end
    emit("MAIL_CLOSED")
    for _, message in ipairs(inbox.Relay) do message.days = manual and 30 or 0.5 end
    if deferLast then inbox.Relay[#inbox.Relay].days = 29 end
    login("Relay", true)
    if manual then
        local parcel = storage.View().entries[1]
        assert(parcel and storage.Renew(parcel.id))
        pulse(80)
    end
    assert(#inbox.Relay == (deferLast and 1 or 0) and log[1] == "return")
    emit("MAIL_CLOSED")
end

renewal(20, 500, 13, false, true)
assert(log[2] == "return" and sentGold and sentGold.money == 370 and wallets.Relay == 100,
    "one top-up funds the combined 13 confirmed returned stacks minus available balance")
login("Relay", true)
pulse()
assert(wallets.Relay == 100, "reopening the returner's mailbox does not resend confirmed funding")
emit("MAIL_CLOSED")
local original = login("Home", true)
original.ConfirmRelayPostageReceipt(sentGold.subject, sentGold.money, "Stranger")
pulse()
assert(#log == 2 and #inbox.Home == 2, "the renewal waits for the actual funding envelope")
table.insert(inbox.Home, sentGold)
emit("MAIL_INBOX_UPDATE")
pulse(240)
assert(log[3] == "take-gold" and #log == 16 and #inbox.Relay == 2 and wallets.Home == 0,
    "the original sender collects funding first and renews all 13 stacks across two envelopes")
emit("MAIL_CLOSED")

renewal(30, 100, 1, true)
assert(not sentGold, "manual renewal requires no top-up when existing gold covers the resend")
login("Home", true)
pulse(100)
assert(log[2] == "take-item" and #inbox.Relay == 1 and wallets.Home == 0)
emit("MAIL_CLOSED")

for _, lateWallet in ipairs({false, true}) do
    renewal(360, 100, 13, false, false, true)
    assert(not sentGold and #inbox.Home == 1 and #inbox.Relay == 1)
    delayWalletUpdate = lateWallet
    login("Home", true)
    pulse(120)
    assert(#inbox.Home == 0 and #inbox.Relay == 2 and wallets.Home == 0,
        "the first return uses the original sender's existing postage")
    assert(GetMoney() == (lateWallet and 360 or 0))
    emit("MAIL_CLOSED")
    delayWalletUpdate, reportedWallet = nil, nil
    inbox.Relay[1].days = 0.5
    login("Relay", true)
    assert(sentGold and sentGold.money == 30 and wallets.Relay == 40,
        "a later return funds the remaining stack using the confirmed post-renewal wallet")
    emit("MAIL_CLOSED")
    login("Home", true)
    pulse(80)
    assert(log[#log - 1] == "take-gold" and log[#log] == "take-item" and #inbox.Home == 0,
        "late renewal funding is collected before its items")
    emit("MAIL_CLOSED")
end

renewal(0, 29, 1, true)
assert(not sentGold and wallets.Relay == 29, "a return completes when the funder cannot yet afford the top-up letter")
login("Home", true)
pulse()
assert(#log == 1, "a short wallet leaves the returned stack in the inbox")
emit("MAIL_CLOSED")
wallets.Relay = 60
login("Relay", true)
pulse()
assert(sentGold and sentGold.money == 30 and wallets.Relay == 0,
    "the next mailbox visit dispatches the same pending funding once the funder has enough")
emit("MAIL_CLOSED")
login("Home", true)
pulse(100)
assert(log[2] == "take-gold" and log[3] == "take-item" and #inbox.Relay == 1 and wallets.Home == 0)
emit("MAIL_CLOSED")

renewal(0, 0, 1, true)
wallets.Relay, wallets.Home, knownRelayBalance = 60, 30, 30
login("Relay", true)
pulse()
assert(not sentGold and wallets.Relay == 60, "an unsent funding plan is removed once the recipient has sufficient gold")
emit("MAIL_CLOSED")
login("Home", true)
pulse()
assert(#inbox.Home == 0 and #inbox.Relay == 1 and wallets.Home == 0)
emit("MAIL_CLOSED")
do
    exerciseBatchHistory, holdBatchAcknowledgment, historyDB = true, true, {}
    inbox, wallets = {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    home = login("Home", true)
    local function SendStorageParcel(id)
        draft[1] = {id = id}
        local address = "Relay-TestRealm"
        assert(batchAccount.BeginStorageTransfer({owner = "player-Home", parcels = {
            {recipient = address, direct = true, stacks = {}, quantity = 1},
        }}, nil, true))
        assert(batchAccount.SendQueuedToAlt(address, false, home.Deposit))
    end
    SendStorageParcel(456)
    assert(#inbox.Relay == 1 and #batchAccount.GetStorageTransferHistory() == 0)
    local envelope = inbox.Relay[1]
    emit("MAIL_CLOSED")
    inbox.Relay = {envelope, envelope}
    login("Relay", true)
    assert(#batchAccount.GetStorageTransferHistory() == 0, "a duplicated storage parcel cannot qualify")
    inbox.Relay = {envelope}
    envelope.items[1].id = 457
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(#batchAccount.GetStorageTransferHistory() == 0, "a changed attachment cannot qualify")
    envelope.items[1].id = 456
    local inboxCount = GetInboxNumItems
    GetInboxNumItems = function() return 1, 2 end
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(#batchAccount.GetStorageTransferHistory() == 0, "a partial inbox does not establish a unique parcel")
    GetInboxNumItems = inboxCount
    emit("MAIL_INBOX_UPDATE")
    pulse()
    local rows = batchAccount.GetStorageTransferHistory()
    assert(#rows == 1 and rows[1].unverified and rows[1].deliveryObservedAt and rows[1].delivery == "storage"
        and rows[1].items["item:456:0:0"] == 1 and rows[1].reference and not rows[1].sentAt)
    assert(#inbox.Relay == 1 and #batchAccount.GetStorageSentHistory() == 0,
        "delivery evidence preserves custody and does not become a confirmed sender receipt")
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(#batchAccount.GetStorageTransferHistory() == 1)
    emit("MAIL_CLOSED")
    holdBatchAcknowledgment = false
    home = login("Home", true)
    SendStorageParcel(458)
    pulse()
    assert(#batchAccount.GetStorageSentHistory() == 1)
    emit("MAIL_CLOSED")
    login("Relay", true)
    assert(#batchAccount.GetStorageTransferHistory() == 2,
        "a regular sender acknowledgement and recipient visit produce one record for the parcel")
end
emit("MAIL_CLOSED")
do
    exerciseBatchHistory, exerciseRelayCost = true, true
    for _, scenario in ipairs({"history-first", "ledger-first", "observed"}) do
        historyDB, db, inbox, wallets = {}, {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
        historyAckFirst, holdBatchAcknowledgment = scenario == "history-first", scenario == "observed"
        login("Relay", true)
        emit("MAIL_CLOSED")
        home = login("Home", true)
        local owner, identity = costLedger.GetCurrentOwner(), "item:459:0:0"
        assert(costLedger.RecordAcquisition({id = "known-stock", identity = identity, owner = owner,
            quantity = 1, copper = 67, at = GetServerTime(), confirmed = true, source = "auction"}))
        draft[1], draft[2] = {id = 459}, {id = 459}
        local address = "Relay-TestRealm"
        assert(batchAccount.BeginStorageTransfer({owner = "player-Home", parcels = {
            {recipient = address, direct = true, stacks = {}, quantity = 2},
        }}, nil, true))
        assert(batchAccount.SendQueuedToAlt(address, false, home.Deposit))
        pulse()
        if holdBatchAcknowledgment then
            assert(#batchAccount.GetStorageTransferHistory() == 0)
            emit("MAIL_CLOSED")
            login("Relay", true)
        end
        local history = batchAccount.GetStorageTransferHistory()
        assert(#history == 1 and history[1].quantity == 2 and history[1].costKnown == 1
            and history[1].costCopper == 67, "storage history shows exactly the settled historical basis: " .. scenario)
        assert((history[1].unverified == true) == holdBatchAcknowledgment)
        emit("MAIL_CLOSED")
    end
    historyAckFirst = nil
    exerciseBatchHistory, exerciseRelayCost, holdBatchAcknowledgment = false, true, true
    historyDB, db, inbox, wallets = {}, {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    batchSize, knownRelayBalance, renewalRun = 1, 1000, false
    sentGold, relayID = nil, nil
    login("Relay", true)
    local relayOwner = costLedger.GetCurrentOwner()
    emit("MAIL_CLOSED")
    home = login("Home", true)
    local homeOwner, identity = costLedger.GetCurrentOwner(), "item:459:0:0"
    assert(costLedger.RecordAcquisition({id = "original-relay-lot", owner = homeOwner, identity = identity,
        quantity = 2, copper = 81, at = GetServerTime(), confirmed = true, source = "auction"}))
    assert(costLedger.RecordAcquisition({id = "relay-alt-stock", owner = relayOwner, identity = identity,
        quantity = 1, copper = 900, at = GetServerTime(), confirmed = true, source = "auction"}))
    draft[1] = {id = 459}
    assert(home.DepositSelf() and relayID)
    local reference = "storage-relay:" .. relayID
    assert(not costLedger.GetMailTransfer(reference) and costLedger.GetSummary(identity, homeOwner).remainingCopper == 81)
    emit("MAIL_CLOSED")
    holdBatchAcknowledgment = false
    login("Relay", true)
    pulse(100)
    assert(#inbox.Home == 1 and costLedger.GetMailTransfer(reference).remaining == 1
        and costLedger.GetSummary(identity, homeOwner).remainingCopper == 41
        and costLedger.GetSummary(identity, relayOwner).remainingCopper == 900,
        "the exact relay delivery debits the original FIFO lot despite the lost acknowledgement")
    emit("MAIL_CLOSED")
    home = login("Home", true)
    local entry = assert(home.View().entries[1])
    assert(home.Take(entry.id, entry.items[1].slot))
    pulse()
    assert(not costLedger.GetMailTransfer(reference)
        and costLedger.GetSummary(identity, homeOwner).remainingCopper == 81
        and costLedger.GetSummary(identity, relayOwner).remainingCopper == 900,
        "confirmed return restores the original split cost after another reload")
end
emit("MAIL_CLOSED")
do
    exerciseNativeCost = true
    for _, scenario in ipairs({"confirmed", "observed", "partial"}) do
        local lostAck = scenario ~= "confirmed"
        historyDB, db, inbox, wallets = {}, {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
        holdBatchAcknowledgment, sentGold, relayID = lostAck, nil, nil
        login("Relay", true)
        local recipient = costLedger.GetCurrentOwner()
        emit("MAIL_CLOSED")
        home = login("Home", true)
        local sender, identity = costLedger.GetCurrentOwner(), "item:460:0:0"
        assert(costLedger.RecordAcquisition({id = "original-storage-stock", identity = identity, owner = sender,
            quantity = 4, copper = 81, at = GetServerTime(), confirmed = true, source = "auction"}))
        draft[1], draft[2] = {id = 460}, {id = 460}
        assert(home.Deposit("Relay"))
        pulse()
        local reference = "storage-deposit:" .. assert(relayID)
        if lostAck then
            assert(not costLedger.GetMailTransfer(reference) and costLedger.GetSummary(identity, sender).remainingCopper == 81)
        else
            assert(costLedger.GetMailTransfer(reference).remaining == 2
                and costLedger.GetSummary(identity, sender).remainingCopper == 41)
            assert(costLedger.Reconcile({id = "sender-used-remaining-stock", identity = identity, owner = sender,
                quantity = 2, at = GetServerTime(), confirmed = true, source = "craft"}))
            assert(costLedger.RecordAcquisition({id = "sender-restocked", identity = identity, owner = sender,
                quantity = 2, copper = 300, at = GetServerTime(), confirmed = true, source = "auction"}))
        end
        emit("MAIL_CLOSED")
        holdBatchAcknowledgment = false
        if scenario == "partial" then
            -- One stack was collected manually before the recipient's first qualified scan.
            table.remove(inbox.Relay[1].items, 2)
        end
        login("Relay", true)
        local entry = assert(storage.View().entries[1])
        if scenario == "partial" then
            assert(not costLedger.GetMailTransfer(reference))
        else
            assert(costLedger.GetMailTransfer(reference).remaining == 2)
            local exported = assert(storage.Inventory()[1])
            assert(exported.parcelID == entry.id and exported.storageCostReference == reference
                and costLedger.GetMailCostOwner(exported.storageCostReference, identity, recipient),
                "inventory exports the attributed parcel only after the recipient observes it")
            assert(storage.Take(entry.id, entry.items[1].slot))
            pulse()
            assert(costLedger.GetMailTransfer(reference).remaining == 1
                and costLedger.GetSummary(identity, recipient).remainingCopper == 20,
                "first confirmed storage pickup moves only its original basis")
            local receipts = batchAccount.GetStorageTransferHistory()
            assert(#receipts == 1 and receipts[1].delivery == "storage",
                "a native hook does not duplicate the managed pickup receipt")
            entry = assert(storage.View().entries[1])
        end
        assert(storage.Renew(entry.id))
        pulse()
        emit("MAIL_CLOSED")
        home = login("Home", true)
        pulse(80)
        local held = costLedger.GetMailTransfer(reference)
        assert(#inbox.Home == 0 and #inbox.Relay == 1, "the native renewal completes")
        if scenario == "partial" then
            assert(not held and costLedger.GetSummary(identity, sender).remainingCopper == 81,
                "a renewal acknowledgement cannot debit an unverified original deposit")
        else
            assert(held.remaining == 1, "renewal preserves uncollected cost custody")
        end
        emit("MAIL_CLOSED")
        login("Relay", true)
        entry = assert(storage.View().entries[1])
        TakeInboxItem(1, entry.items[1].slot)
        pulse()
        assert(not costLedger.GetMailTransfer(reference))
        if scenario == "partial" then
            assert(costLedger.GetSummary(identity, recipient).known == 0
                and costLedger.GetSummary(identity, sender).remainingCopper == 81,
                "an incomplete envelope does not attribute costs from current sender stock")
        else
            assert(costLedger.GetSummary(identity, recipient).remainingCopper == 40
                and costLedger.GetSummary(identity, sender).remainingCopper == (lostAck and 41 or 300),
                "the renewed stack still receives its original cost and leaves replacement stock alone")
            local receipts = batchAccount.GetStorageTransferHistory()
            assert(#receipts == 2 and receipts[1].delivery == "storage" and receipts[1].costCopper == 20,
                "a manual pickup of the renewed native mail posts its qualified receipt once")
        end
        emit("MAIL_CLOSED")
    end
end
do
    historyDB, db, inbox, wallets = {}, {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    batchSize, knownRelayBalance, renewalRun = 2, 1000, false
    holdBatchAcknowledgment, sentGold, relayID = false, nil, nil
    login("Relay", true)
    local relayOwner = costLedger.GetCurrentOwner()
    emit("MAIL_CLOSED")
    home = login("Home", true)
    local homeOwner, identity = costLedger.GetCurrentOwner(), "item:461:0:0"
    for index, value in ipairs({23, 59}) do
        assert(costLedger.RecordAcquisition({id = "repacked-source-" .. index, owner = homeOwner, identity = identity,
            quantity = 1, copper = value, at = GetServerTime(), confirmed = true, source = "auction"}))
    end
    assert(costLedger.RecordAcquisition({id = "unrelated-relay-stock", owner = relayOwner, identity = identity,
        quantity = 1, copper = 900, at = GetServerTime(), confirmed = true, source = "auction"}))
    for _ = 1, 2 do
        draft[1] = {id = 461}
        assert(home.DepositSelf())
        pulse()
    end
    local origins = {}
    for id, parcel in pairs(db.mailStorage.parcels) do
        if parcel.relay then origins[#origins + 1] = id end
    end
    table.sort(origins)
    assert(#origins == 2 and #inbox.Relay == 2)
    emit("MAIL_CLOSED")
    login("Relay", true)
    pulse(120)
    assert(#inbox.Home == 1, "the native relay repacks both original envelopes together")
    emit("MAIL_CLOSED")
    home = login("Home", true)
    local entry = assert(home.View().entries[1])
    assert(#entry.items == 2)
    TakeInboxItem(1, entry.items[1].slot)
    pulse()
    local first, second = "storage-relay:" .. origins[1], "storage-relay:" .. origins[2]
    assert(not costLedger.GetMailTransfer(first) and costLedger.GetMailTransfer(second).remaining == 1
        and costLedger.GetSummary(identity, homeOwner).remainingCopper == 23,
        "the native receipt restores only its earliest original relay source")
    entry = assert(home.View().entries[1])
    assert(home.Take(entry.id, entry.items[1].slot))
    pulse()
    assert(not costLedger.GetMailTransfer(second) and costLedger.GetSummary(identity, homeOwner).remainingCopper == 82
        and costLedger.GetSummary(identity, relayOwner).remainingCopper == 900,
        "the managed pickup shares the manifest and leaves the alt’s matching stock alone")
    local receipts = batchAccount.GetStorageTransferHistory()
    assert(#receipts == 2 and receipts[1].costCopper == 59 and receipts[2].costCopper == 23,
        "each verified pickup writes one receipt with its original value")
    emit("MAIL_CLOSED")
end
do
    exerciseRelayCost, exerciseNativeCost, exerciseBatchHistory = nil, nil, nil
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    login("Relay", true)
    emit("MAIL_CLOSED")
    local service, account, flux = login("Home", true)
    local address, enabled, valid, clicks = "", false, true, 0
    SendMailFrame = {IsShown = function() return true end}
    SendMailNameEditBox = {GetText = function() return address end, SetText = function(_, value) address = value end}
    SendMailMailButton = {IsEnabled = function() return enabled end, Click = function() clicks = clicks + 1 end}
    account.GetStorageSendGuard = function()
        return function(recipient) return valid and recipient == address end
    end
    draft[1] = {id = 461}
    local external = true
    flux.Mail = {HasExternalMailboxOwner = function() return external end}
    assert(not service.SendNormal("Relay") and address == "" and draft[1],
        "external ownership leaves the existing native draft untouched")
    external = false
    assert(service.SendNormal("Relay") and clicks == 0)
    external, enabled = true, true
    pulse()
    assert(clicks == 0 and draft[1], "the delayed native Send click yields to a newly visible owner")
    external, enabled = false, false
    assert(service.SendNormal("Relay") and clicks == 0)
    enabled, valid = true, false
    pulse()
    assert(clicks == 0 and draft[1], "the delayed native Send click respects the reviewed guard")
    enabled, valid = false, true
    assert(service.SendNormal("Relay"))
    enabled = true
    pulse()
    assert(clicks == 1, "an unchanged deferred reviewed send can still dispatch")
    SendMailFrame, SendMailNameEditBox, SendMailMailButton = nil, nil, nil
    emit("MAIL_CLOSED")
end
do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, holdGold = true, false
    log, sentGold, relayID = {}, nil, nil
    login("Relay", true)
    emit("MAIL_CLOSED")
    local sender = login("Home", true)
    for slot = 1, 2 do
        draft[1] = {id = 110 + slot}
        assert(sender.Deposit("Relay"))
        pulse()
    end
    emit("MAIL_CLOSED")
    db.mailStorage.autoRenew = false
    assert(#inbox.Relay == 2, "two deposits reached the storage mailbox")
    inbox.Relay[1].days, inbox.Relay[2].days = 10 / 86400, 25 / 86400
    local changes = 0
    local receiver = login("Relay", true, function(event)
        if event == "MAIL_STORAGE_CHANGED" then changes = changes + 1 end
    end)
    changes = 0
    local contents = receiver.View().entries
    assert(receiver.HasCurrentContents() and #contents == 2)
    pulse(100)
    assert(#receiver.View().entries == 1 and receiver.View().entries[1] == contents[2],
        "only the later parcel stays visible after the first deadline")
    pulse(120)
    assert(not receiver.HasCurrentContents() and #receiver.View().entries == 0,
        "the sidebar no longer offers Mail Storage after the last deadline")
    assert(changes == 2, "each expiry publishes one sidebar refresh")
    assert(#inbox.Relay == 2 and #log == 0, "time-only refresh sends and collects nothing")
    emit("MAIL_CLOSED")
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    login("Relay", true)
    emit("MAIL_CLOSED")
    local row = {name = "Relay", address = "Relay-TestRealm", realm = "TestRealm", source = "Alt",
        client = "retail", region = 3, faction = "Alliance", sameAccount = true}
    FluxUI_GetMailAlts = function() return {row} end
    local service = login("Home", true)
    draft[1] = {id = 111}
    assert(service.PreviewSelfRelay(), "the previously logged-in relay is eligible")
    local function blocked(reason)
        local recipient = service.Recipients({}, true)[1]
        assert(recipient and not recipient.eligible and not recipient.normalEligible, reason)
        assert(not service.PreviewSelfRelay() and not service.DepositSelf("Relay") and not service.SendNormal("Relay"),
            "restricted contacts cannot enter automatic or explicit send paths")
        assert(draft[1] and #inbox.Relay == 0, "blocking leaves the draft in place")
    end
    row.scopeVerified = false
    blocked("an unverified route is disabled even for a previously visited character")
    row.scopeVerified, row.selfFound = true, true
    blocked("a self-found contact is disabled")
    row.selfFound, row.sameAccount = false, false
    assert(service.PreviewSelfRelay(), "a provider without ownership data can use the prior login")
    row.ownershipDenied = true
    blocked("explicit account exclusion takes precedence over a prior login")
    FluxUI_GetMailAlts = nil
    emit("MAIL_CLOSED")
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    local function portable(id, kind, item)
        return {sender = "Home", subject = assert(wire.Encode(id, kind, "Home-TestRealm", "Relay-TestRealm")),
            money = 0, items = {{id = item}}}
    end
    local row = {name = "Home", address = "Home-TestRealm", realm = "TestRealm", source = "Alt",
        client = "retail", region = 3, faction = "Alliance", sameAccount = true}
    FluxUI_GetMailAlts = function() return {row} end
    inbox.Relay[1] = portable("1760000000-121", "S", 111)
    local service = login("Relay", true)
    assert(#service.View().entries == 1 and not service.View().entries[1].portableUnverified,
        "an eligible alt can restore an ordinary parcel without a local send record")
    row.scopeVerified = false
    inbox.Relay[2] = portable("1760000000-122", "R", 112)
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(service.View().entries[1].portableUnverified,
        "an existing imported parcel loses automation eligibility when the route becomes unverified")
    assert(#log == 0 and #inbox.Relay == 2 and #inbox.Home == 0,
        "a prior login cannot authorize taking and forwarding a newly imported relay")
    row.scopeVerified, row.sameAccount, row.ownershipDenied, row.guid = true, false, true, "Player-1-0000FADE"
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(#log == 0 and #inbox.Relay == 2 and #inbox.Home == 0, "an explicit account exclusion keeps both parcels parked")
    row.sameAccount, row.ownershipDenied, row.guid = true, nil, nil
    emit("MAIL_INBOX_UPDATE")
    pulse(200)
    assert(#log == 1 and log[1] == "take-item" and #inbox.Home == 1 and #inbox.Relay == 1,
        "restored eligibility forwards the relay once and leaves ordinary storage intact")
    assert(not service.View().entries[1].portableUnverified)
    FluxUI_GetMailAlts = nil
    emit("MAIL_CLOSED")
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    local id = "1760000000-131"
    local normal = assert(wire.Encode(id, "S", "Home-TestRealm", "Relay-TestRealm"))
    local wrongKind = assert(wire.Encode(id, "H", "Home-TestRealm", "Relay-TestRealm"))
    local wrongOwner = assert(wire.Encode(id, "S", "Stranger-TestRealm", "Relay-TestRealm"))
    local service = login("Relay", true)
    inbox.Relay[1] = {sender = "Home", subject = normal, money = 0, items = {{id = 111}}}
    emit("MAIL_INBOX_UPDATE")
    pulse()
    local parcel = db.mailStorage.parcels[id]
    assert(parcel and service.CanCollect(1), "the legitimate parcel is available before the conflict")
    table.insert(inbox.Relay, 1, {sender = "Home", subject = wrongKind, money = 0, items = {{id = 111}}})
    table.insert(inbox.Relay, 1, {sender = "Stranger", subject = wrongOwner, money = 0, items = {{id = 111}}})
    table.insert(inbox.Relay, 1, {sender = "Stranger", subject = normal, money = 0, items = {{id = 111}}})
    assert(service.IsStorageMail(2) and service.IsStorageMail(3) and service.IsStorageMail(4),
        "a valid portable envelope remains protected even when the journal has the same ID")
    assert(not service.IsStorageMail(1), "an unrelated sender cannot claim an existing subject")
    assert(not service.CanCollect(2) and not service.CanCollect(3) and service.CanCollect(4))
    assert(service.TakeForSupply({index = 2, slot = 1, count = 1}) == false)
    assert(service.TakeForSupply({index = 3, slot = 1, count = 1}) == false)
    assert(service.TakeForSupply({index = 1, slot = 1, count = 1}) == nil)
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(db.mailStorage.parcels[id] == parcel and #service.View().entries == 1 and #log == 0,
        "conflicting envelopes never enter the existing parcel journal")

    local frames, events = {}, {}
    local oldCreateFrame, oldMailFrame = CreateFrame, MailFrame
    CreateFrame = function()
        local eventFrame = {RegisterEvent = function() end, SetScript = function(self, key, fn) self[key] = fn end}
        frames[#frames + 1] = eventFrame
        return eventFrame
    end
    MailFrame = {IsShown = function() return true end}
    local ns = {Flux = {MailStorage = service, Mail = {IsEnabled = function() return true end,
        GetSetting = function() return true end}, Timer = C_Timer, Events = {
        Register = function(event, handler) events[event] = handler end,
    }}}
    for _, name in ipairs({"OpenAll", "Inbox", "Select"}) do
        assert(loadfile("Mail/" .. name .. ".lua"))("_FluxUI", ns)
    end
    for _, eventFrame in ipairs(frames) do eventFrame:OnEvent("MAIL_SHOW") end
    events.MAIL_SHOW()
    local mail, snapshot = ns.Flux.Mail
    mail.Inbox.Observe("test", function(value) snapshot = value end)
    pulse()
    assert(snapshot.envelopes[1].kind == "ordinary" and snapshot.envelopes[2].kind == "storage"
        and snapshot.envelopes[3].kind == "storage" and snapshot.envelopes[4].kind == "storage")
    assert(not mail.ProcessInboxSelection(snapshot, {[snapshot.envelopes[2]] = {[1] = true}},
        function() end), "Select cannot queue a protected envelope")
    local selected
    mail.ProcessSelected = function(_, rows) selected = rows end
    mail.OpenAll()
    assert(#selected == 1 and selected[1].index == 1, "Open All selects only the ordinary message")
    inbox.Relay[3], inbox.Relay[4] = inbox.Relay[4], inbox.Relay[3]
    assert(service.Take(id, 1), "managed pickup can relocate the legitimate parcel after an inbox shift")
    assert(#log == 1 and log[1] == "take-item" and #inbox.Relay == 3
        and inbox.Relay[2].subject == wrongOwner and inbox.Relay[3].subject == wrongKind,
        "an identical attachment on a conflicting envelope cannot satisfy physical pickup")
    CreateFrame, MailFrame = oldCreateFrame, oldMailFrame
    emit("MAIL_CLOSED")
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    login("Relay", false)
    local service, account = login("Home", false)
    local now = GetServerTime()
    local key = "player-Relay"
    local function record(id, expiresAt, items, relay, returned)
        return {id = id, expiresAt = expiresAt, items = items, relay = relay, returned = returned}
    end
    local linen, herb = {itemID = 111, count = 2}, {itemID = 112, count = 4}
    local saved = {
        expires = record("expires", now, {linen}),
        active = record("active", now + 30, {linen, herb}),
        unknown = record("unknown", nil, {linen}, nil, true),
        relay = record("relay", now + 60, {herb}, true),
        empty = record("empty", now + 70, {}),
    }
    db.mailStorage.mailboxes[key] = saved
    local cached = service.GetRememberedView(key)
    assert(#cached.entries == 2 and cached.totalItems == 8 and cached.earliest == now + 30,
        "offline storage includes active and unknown-expiry returned stock")
    account.CreateExchangePolicy = function()
        return function() return false, true end
    end
    account.IsAccountMailableItem = function(item) return item.itemID == 112 end
    cached = service.GetRememberedView(key)
    assert(#cached.entries == 1 and cached.totalItems == 4 and #service.GetStoredOwners() == 1)
    pulse(350)
    assert(#service.GetRememberedView(key).entries == 0 and #service.GetStoredOwners() == 0,
        "an account-bound owner disappears when the last eligible stored parcel expires")
    account.CreateExchangePolicy = nil
    assert(#service.GetStoredOwners() == 1 and service.GetRememberedView(key).totalItems == 2,
        "unknown deadline ordinary stock keeps the owner selectable")
    saved.unknown.expiresAt = now + 32
    assert(#service.GetStoredOwners() == 0 and #service.GetRememberedView(key).entries == 0
        and saved.expires and saved.relay and saved.active,
        "the display ignores expired and relay entries while keeping the saved observations")
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    login("Relay", true)
    emit("MAIL_CLOSED")
    local service = login("Home", true)
    local priorSubject, priorBody = SendMailSubjectEditBox, SendMailBodyEditBox
    SendMailSubjectEditBox = {GetText = function() return "Supplies" end}
    SendMailBodyEditBox = {GetInputText = function() return "For the next craft." end}
    attached = 40
    local composition = service.Transfer.ReadComposition()
    local items = {{link = link(111)}}
    assert(service.ValidateQueuedDeposit("Relay", items, true, nil, composition))
    assert(not service.ValidateQueuedDeposit("Relay", items, false, nil, composition),
        "Mail Storage cannot use the ordinary composition exception")
    attached = 41
    assert(not service.ValidateQueuedDeposit("Relay", items, true, nil, composition),
        "the live composition must match the reviewed amount")
    local priorRecipient = SendMailNameEditBox
    SendMailNameEditBox = {GetText = function() return "Unlisted-TestRealm" end}
    composition = service.Transfer.ReadComposition()
    assert(not service.ValidateQueuedDeposit("Unlisted", items, true, nil, composition))
    assert(service.ValidateQueuedDeposit("Unlisted-TestRealm", items, true, nil, composition, true),
        "typed ordinary recipients go through the native send rules even outside the Flux roster")
    assert(not service.ValidateQueuedDeposit("Unlisted-TestRealm", items, false, nil, composition, true))
    SendMailNameEditBox = priorRecipient
    attached = 0
    SendMailSubjectEditBox, SendMailBodyEditBox = priorSubject, priorBody
    emit("MAIL_CLOSED")
end

do
    local guid = UnitGUID
    UnitGUID = function() return "player-" .. actor end
    local legacy = {serial = 14, parcels = {saved = {id = "saved", expiresAt = GetServerTime() + 60}}}
    local layout, integration = {width = 400}, {version = 1}
    local function start()
        local ownerDB = {}
        db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
        local service = login("Home", false, nil, ownerDB)
        emit("MAIL_SHOW")
        local ok, status = service.AttachLogistics(legacy, layout, integration)
        assert(ok and status == "waiting-for-mailbox-close" and not ownerDB.MailStorage.imported
            and not ownerDB.MailStorage.data.parcels.saved, "late attachment defers migration during the open mailbox")
        return service, ownerDB.MailStorage
    end

    local service, ownerDB = start()
    local actions = #log
    emit("MAIL_CLOSED")
    assert(ownerDB.imported == 1 and service.migrationStatus == "imported"
        and ownerDB.data.parcels.saved.expiresAt == legacy.parcels.saved.expiresAt
        and ownerDB.data.parcels.saved ~= legacy.parcels.saved and ownerDB.data.layout.width == 400
        and #log == actions, "closing an unused mailbox retries migration without moving mail")
    ownerDB.data.parcels.saved.expiresAt = 123
    emit("MAIL_CLOSED")
    assert(service.AttachLogistics(legacy, layout, integration) and service.migrationStatus == "already-imported"
        and ownerDB.data.parcels.saved.expiresAt == 123 and #log == actions)

    service, ownerDB = start()
    ownerDB.data.mailboxes["player-Home"] = {localParcel = {id = "localParcel"}}
    emit("MAIL_CLOSED")
    assert(not ownerDB.imported and service.migrationStatus == "owner-storage-in-use"
        and ownerDB.data.mailboxes["player-Home"].localParcel and not ownerDB.data.parcels.saved,
        "an inbox observation during the wait keeps existing owner data and the old journal intact")
    assert(legacy.parcels.saved and #log == actions)
    UnitGUID = guid
end

do
    local oldEnum, changes = Enum, 0
    Enum = nil
    login("Home", false)
    assert(not frame.events.PLAYER_INTERACTION_MANAGER_FRAME_SHOW, "clients without MailInfo only register legacy mail events")
    Enum = {PlayerInteractionType = {MailInfo = 17}}
    local service = login("Home", false, function(name)
        if name == "GOLD_RESTOCK_CHANGED" then changes = changes + 1 end
    end)
    local prior = changes
    assert(frame.events.PLAYER_INTERACTION_MANAGER_FRAME_SHOW and frame.events.PLAYER_INTERACTION_MANAGER_FRAME_HIDE)
    emit("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", 18)
    assert(not service.IsOpen() and changes == prior, "other interactions cannot open Mail Storage")
    emit("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", 17)
    assert(service.IsOpen() and changes == prior + 1, "the native mail interaction opens storage once")
    emit("MAIL_SHOW")
    assert(service.IsOpen() and changes == prior + 1, "a duplicate opening signal keeps the existing session")
    emit("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", 17)
    assert(not service.IsOpen(), "interaction close ends the storage session")
    emit("MAIL_CLOSED")
    Enum = oldEnum
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    local subject = assert(wire.Encode("1760000000-141", "S", "Home-TestRealm", "Relay-TestRealm"))
    inbox.Relay[1] = {sender = "Home", subject = subject, money = 0, items = {{id = 111}, {id = 112}}}
    for index = 2, 21 do
        inbox.Relay[index] = {sender = "Home", subject = "Ordinary mail " .. index, money = 0, items = {}}
    end
    local service = login("Relay", true)
    local attachment = assert(service.FindCollectibleAttachment(111, 1))
    local take, readHeader = TakeInboxItem, GetInboxHeaderInfo
    local nativeIndex, nativeSlot, unrelatedReads, selectedReads
    TakeInboxItem = function(index, slot) nativeIndex, nativeSlot = index, slot end
    GetInboxHeaderInfo = function(index)
        if index > 1 then unrelatedReads = unrelatedReads + 1 end
        if index == 1 then selectedReads = selectedReads + 1 end
        return readHeader(index)
    end
    unrelatedReads, selectedReads = 0, 0
    assert(service.TakeForSupply(attachment) and nativeIndex == 1 and nativeSlot == 1)
    assert(selectedReads == 1, "dispatch qualifies the exact envelope once")
    for _ = 1, 3 do
        emit("MAIL_INBOX_UPDATE")
        pulse(2)
    end
    assert(service.IsBusy() and unrelatedReads == 0,
        "an unconfirmed supply pickup verifies only its own envelope")
    TakeInboxItem = take
    take(nativeIndex, nativeSlot)
    pulse()
    assert(not service.IsBusy() and unrelatedReads > 0 and not service.FindCollectibleAttachment(111, 1)
        and service.FindCollectibleAttachment(112, 1), "the settled pickup publishes the remaining stock")
    GetInboxHeaderInfo = readHeader
    local remaining = assert(service.FindCollectibleAttachment(112, 1))
    local parcel = inbox.Relay[1]
    local unrelated = {sender = "Home", subject = "A new message", money = 0, items = {[2] = {id = 112}}}
    table.insert(inbox.Relay, 1, unrelated)
    local nextID = "1760000000-142"
    local nextSubject = assert(wire.Encode(nextID, "S", "Home-TestRealm", "Relay-TestRealm"))
    inbox.Relay[#inbox.Relay + 1] = {sender = "Home", subject = nextSubject, money = 0, items = {{id = 112}}}
    local readLink = GetInboxItemLink
    GetInboxItemLink = function(index, slot)
        if inbox.Relay[index] == parcel and slot == 2 then return "|Hitem:112:0:77|h[Variant]|h" end
        return readLink(index, slot)
    end
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(service.TakeForSupply(remaining) == false and #log == 1,
        "a selected storage parcel cannot substitute a same-ID attachment variant")
    GetInboxItemLink = readLink
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(service.TakeForSupply(remaining), "a matching supply parcel can be collected after its inbox index changes")
    pulse()
    assert(#log == 2 and inbox.Relay[1] == unrelated and unrelated.items[2] and #inbox.Relay == 22,
        "the matching item at the previous index is untouched")
    local nextStack = assert(service.FindCollectibleAttachment(112, 1))
    assert(nextStack.storageID == nextID and service.TakeForSupply(nextStack))
    pulse()
    assert(#log == 3 and not service.FindCollectibleAttachment(112, 1) and unrelated.items[2],
        "the next parcel supplies the remaining stack without collecting unrelated mail")
    emit("MAIL_CLOSED")
end

do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    local function addParcel(id, count)
        local subject = assert(wire.Encode(id, "S", "Home-TestRealm", "Relay-TestRealm"))
        inbox.Relay[#inbox.Relay + 1] = {sender = "Home", subject = subject, money = 0, items = {{id = 111, count = count}}}
    end
    local big, small = "1760000000-151", "1760000000-152"
    addParcel(big, 10)
    addParcel(small, 3)
    local readItem, bagItem, itemInfo = GetInboxItem, C_Container.GetContainerItemInfo, GetItemInfo
    GetInboxItem = function(index, slot)
        local item = inbox[actor][index].items[slot]
        if item then return "Material", item.id, 123, item.count end
    end
    C_Container.GetContainerItemInfo = function(_, slot)
        local stack = carried[slot]
        if stack then return {hyperlink = link(stack.id), stackCount = stack.count} end
    end
    GetItemInfo = function() return "Material", nil, nil, nil, nil, nil, nil, 20 end
    local service = login("Relay", true)
    for slot = 1, 24 do carried[slot] = {id = 900, count = 20} end
    carried[1] = {id = 111, count = 17}
    local stack = assert(service.FindCollectibleAttachment(111, 10))
    assert(stack.storageID == small and stack.count == 3, "a full bag can collect the smaller stack that fits")
    carried[1].count = 18
    assert(not service.TakeForSupply(stack) and #log == 0, "dispatch rechecks the available merge room")
    assert(not service.FindCollectibleAttachment(111, 10), "the request waits if no stack fits")
    carried[2] = nil
    local craftFit = assert(service.FindCollectibleAttachment(111, 10, function(count, exactLink)
        return count == 3 and exactLink == link(111)
    end))
    assert(craftFit.storageID == small, "an available bag slot can stay reserved for the craft output")
    stack = assert(service.FindCollectibleAttachment(111, 10))
    assert(stack.storageID == big and service.TakeForSupply(stack), "opening a slot restores the larger stack as first choice")
    pulse()
    assert(#log == 1 and #inbox.Relay == 1 and inbox.Relay[1].items[1].count == 3)
    GetInboxItem, C_Container.GetContainerItemInfo, GetItemInfo = readItem, bagItem, itemInfo
    emit("MAIL_CLOSED")
end

for _, advertised in ipairs({0, 1, "unreadable"}) do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    local subject = assert(wire.Encode("1760000000-161", "R", "Home-TestRealm", "Relay-TestRealm"))
    local parcel = {sender = "Home", subject = subject, money = 0, items = {{id = 111}, {id = 112}, {id = 113}}}
    inbox.Relay[1] = parcel
    local readHeader, bulkLoot = GetInboxHeaderInfo, AutoLootMailItem
    local earlyEmpty, calls
    GetInboxHeaderInfo = function(index)
        if earlyEmpty and inbox.Relay[index] == parcel then
            if advertised == "unreadable" then return end
            return nil, nil, parcel.sender, parcel.subject, 0, 0, 29, advertised, false, false
        end
        return readHeader(index)
    end
    AutoLootMailItem = function(index)
        assert(inbox[actor][index] == parcel and not calls)
        calls = 1
        carried[1], parcel.items[1] = parcel.items[1], nil
        if advertised == 1 then carried[2] = {id = 113} end
        if advertised == "unreadable" then carried[2], carried[3] = {id = 112}, {id = 113} end
        earlyEmpty = true
        emit("MAIL_SUCCESS", 111)
        emit("MAIL_INBOX_UPDATE")
    end
    login("Relay", true)
    local transfer = assert(db.mailStorage.transfers["player-Relay"])
    assert(calls == 1 and #transfer.taken == 0 and transfer.envelopeWithdrawal and not transfer.envelopeWithdrawal.empty
        and parcel.items[2] and #inbox.Home == 0, "an undercounted header cannot certify a partial or empty relay envelope")
    if advertised == 1 then carried[2] = nil end
    if advertised == "unreadable" then carried[2], carried[3] = nil, nil end
    earlyEmpty, AutoLootMailItem = nil, nil
    emit("MAIL_INBOX_UPDATE")
    pulse()
    assert(#inbox.Home == 1 and #inbox.Home[1].items == 3 and #inbox.Relay == 0,
        "the relay forwards all verified stacks once the remaining slot can be collected")
    GetInboxHeaderInfo, AutoLootMailItem = readHeader, bulkLoot
    emit("MAIL_CLOSED")
end

for _, missingLink in ipairs({false, true}) do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 1000, Relay = 1000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    local subject = assert(wire.Encode("1760000000-162", "R", "Home-TestRealm", "Relay-TestRealm"))
    local parcel = {sender = "Home", subject = subject, money = 0, items = {{id = 111}}}
    inbox.Relay[1] = parcel
    local readHeader, readLink, take = GetInboxHeaderInfo, GetInboxItemLink, TakeInboxItem
    local waiting
    GetInboxHeaderInfo = function(index)
        if waiting and not missingLink and inbox.Relay[index] == parcel then
            return nil, nil, parcel.sender, parcel.subject, 0, 0, 29, 0, false, false
        end
        return readHeader(index)
    end
    GetInboxItemLink = function(index, slot)
        if waiting and missingLink and inbox.Relay[index] == parcel then return end
        return readLink(index, slot)
    end
    TakeInboxItem = function(index, slot)
        assert(inbox[actor][index] == parcel and slot == 1 and not waiting)
        carried[1], waiting = {id = 111}, true
        emit("MAIL_SUCCESS", 111)
        emit("MAIL_INBOX_UPDATE")
    end
    login("Relay", true)
    local transfer = db.mailStorage.transfers["player-Relay"]
    assert(waiting and transfer and #transfer.taken == 0 and transfer.withdrawal
        and parcel.items[1] and #inbox.Home == 0, "an occupied or unreadable slot cannot be credited as a withdrawal")
    waiting, carried[1] = nil, nil
    TakeInboxItem = take
    take(1, 1)
    pulse()
    assert(#inbox.Home == 1 and #inbox.Home[1].items == 1 and #inbox.Relay == 0,
        "the verified stack forwards only once")
    GetInboxHeaderInfo, GetInboxItemLink = readHeader, readLink
    emit("MAIL_CLOSED")
end

for _, bulk in ipairs({false, true}) do
    db, inbox, wallets = {}, {Home = {}, Relay = {}}, {Home = 10000, Relay = 10000}
    renewalRun, log = true, {}
    login("Home", true)
    emit("MAIL_CLOSED")
    local wire = assert(loadfile("Mail/MailStorageWire.lua"))("_FluxUI", {MailStorageContext = {}, Flux = {}})
    for first = 1, 200, 12 do
        local id = "1760000000-" .. (200 + first)
        local subject = assert(wire.Encode(id, "R", "Home-TestRealm", "Relay-TestRealm"))
        local items = {}
        for i = first, math.min(200, first + 11) do items[#items + 1] = {id = 700 + i} end
        inbox.Relay[#inbox.Relay + 1] = {sender = "Home", subject = subject, money = 0, items = items}
    end
    local previousBulk = AutoLootMailItem
    if bulk then
        AutoLootMailItem = function(index)
            local mail = table.remove(inbox[actor], index)
            for _, item in ipairs(mail.items) do
                local free = 1
                while carried[free] do free = free + 1 end
                assert(free <= 24, "whole-envelope pickup fits the relay's bags")
                carried[free] = item
            end
            log[#log + 1] = "take-envelope"
            emit("MAIL_SUCCESS")
            emit("MAIL_INBOX_UPDATE")
        end
    end
    login("Relay", true)
    pulse(1500)
    assert(#inbox.Relay == 0 and #inbox.Home == 17, "all 200 stacks forward in 17 native parcels")
    local seen = {}
    for _, mail in ipairs(inbox.Home) do
        assert(#mail.items <= 12)
        for _, item in ipairs(mail.items) do
            assert(not seen[item.id], "a relay stack forwards only once")
            seen[item.id] = true
        end
    end
    for i = 1, 200 do assert(seen[700 + i], "every source stack reaches the original sender") end
    assert(wallets.Relay == 4000, "the route charges for all 200 stacks exactly once")
    if bulk then
        assert(#log == 17 and log[1] == "take-envelope", "whole-envelope collection uses one native command per source parcel")
    else
        assert(#log == 200 and log[1] == "take-item", "fallback collects each source stack once")
    end
    emit("MAIL_CLOSED")
    login("Relay", true)
    assert(#inbox.Home == 17, "reopening the mailbox cannot resend a confirmed parcel")
    emit("MAIL_CLOSED")
    AutoLootMailItem = previousBulk
end

print("Self-relay, renewal postage, Mail Storage batch delivery, deferred migration and native pickup costs passed.")
