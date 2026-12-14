local now, wallet, postage = 1760000000, 100000, 30
local openSend, attachedMoney, openedMail = false, 0, false
local timers, callbacks, frames, holds = {}, {}, {}, {}
function GetServerTime() return now end
function GetMoney() return wallet end
function GetSendMailPrice() return postage end
function GetSendMailMoney() return attachedMoney end
function GetSendMailCOD() return 0 end
function UnitName() return "Banker" end
function GetRealmName() return "Realm" end
function GetInboxNumItems() return 0, 0 end
local function noop() end
GetInboxHeaderInfo, GetInboxItem, GetInboxItemLink, TakeInboxItem = noop, noop, noop, noop
GetSendMailItem, GetSendMailItemLink, ClickSendMailItemButton = noop, noop, noop
hooksecurefunc = noop
C_EventUtils = {IsEventValid = function(event) return event ~= "CURSOR_UPDATE" end}
function CreateFrame()
    local frame = {events = {}}
    function frame:RegisterEvent(event)
        assert(C_EventUtils.IsEventValid(event), "registering an unsupported event")
        self.events[event] = true
    end
    function frame:UnregisterEvent(event)
        assert(C_EventUtils.IsEventValid(event), "unregistering an unsupported event")
        assert(self.events[event], "unregistering an inactive event")
        self.events[event] = nil
    end
    function frame:SetScript(key, fn) self[key] = fn end
    frames[#frames + 1] = frame
    return frame
end
C_Timer = {After = function(_, fn) timers[#timers + 1] = fn end}
local function drain()
    for _ = 1, 25 do
        if #timers == 0 then return end
        local pending = timers
        timers = {}
        for _, fn in ipairs(pending) do fn() end
    end
    error("Mailbox timer did not settle")
end
local address, subject, body = "", "", ""
SendMailFrame = {IsShown = function() return openSend end}
MailFrameTab2 = {IsShown = function() return true end}
OpenMailFrame = {IsShown = function() return openedMail end}
MailFrameTab_OnClick = function() openSend = true end
SendMailNameEditBox = {GetText = function() return address end, SetText = function(_, text) address = text end}
SendMailSubjectEditBox = {GetText = function() return subject end, SetText = function(_, text) subject = text end}
SendMailBodyEditBox = {GetText = function() return body end}
SendMailMoney, SendMailRadioButton_OnClick = {}, noop
MoneyInputFrame_SetCopper = function(_, value) attachedMoney = value end
MoneyInputFrame_GetCopper = function() return attachedMoney end
local banker = {id = "banker", key = "Banker-Realm", name = "Banker", current = true, roles = {gold = true},
    goldMinimum = 50000, goldAutoSend = true, priority = 1}
local alt = {id = "alt", key = "Alt-Realm", name = "Alt", roles = {}, priority = 0, money = 4000,
    goldSeenAt = now, goldAutoRequest = true, goldMinimum = 20000, goldMaximum = 25000}
local current, other = banker, alt
local Inventory = {
    GetCharacters = function() return {banker, alt} end,
    GetGoldRestockOptions = function() return current end,
    GetGoldRestockHold = function(key) return holds[key] end,
    SetGoldRestockHold = function(key, value) holds[key] = value end,
    GetOutgoingStacks = function() return {} end,
    GetCurrentCharacterID = function() return current.id end,
}
local storageContext = {
    target = "forever", L = {}, state = {db = {}, characterKey = "banker"},
    MailStorageTransfer = {
        Draft = function() return {} end,
        DraftReady = function() return address == "" and subject == "" and body == "" and attachedMoney == 0 end,
        HasMoney = function() return attachedMoney > 0 end,
    },
    MailStorageRecipients = {Capture = noop},
    MailStoragePacking = {},
    On = function(_, key, callback)
        callbacks[key] = callbacks[key] or {}
        table.insert(callbacks[key], callback)
    end,
    Emit = function(_, key)
        for _, callback in ipairs(callbacks[key] or {}) do callback() end
    end,
}
local ns = {
    Flux = {AccountInventory = Inventory, Mail = {FillDraft = function(to, title) address, subject = to, title; return true end}},
    MailStorageContext = storageContext,
}
local function load(path) assert(loadfile(path))("_FluxUI", ns) end
load("Mail/StorageLocale.lua")
load("Mail/MailStorage.lua")
local storage = ns.Flux.MailStorage
local lastActions, resume
FluxAuctionRestock = {Followup = {SetStorageRelayActions = function(actions, action) lastActions, resume = actions, action end}}
load("Mail/StoragePending.lua")
storage.Recipients = function() return {{normalEligible = true, address = other.name, name = other.name, profileKey = other.key}} end
storage.GetRelayActions = function() return {} end
storageContext:Emit("READY")
assert(lastActions[1].label == "Gold top-up for Alt" and not lastActions[1].canResume)
alt.goldBanker = "another-banker"
assert(not storage.GetPendingGoldRestock(), "a request assigned to another banker stays with that banker")
alt.goldBanker = banker.id
local frame = assert(frames[#frames])
local function event(key) frame:OnEvent(key) end
local issued = 0
SendMailMailButton = {
    IsEnabled = function() return true end,
    Click = function()
        issued = issued + 1
        storage.ObserveGoldRestockSend(address, subject)
        wallet = wallet - attachedMoney - postage
        attachedMoney, address, subject = 0, "", ""
        storage.ConfirmGoldRestockSend(true)
    end,
}
event("MAIL_SHOW")
assert(frame.events.BAG_UPDATE_DELAYED and not frame.events.CURSOR_UPDATE)
event("MAIL_INBOX_UPDATE")
drain()
assert(issued == 1 and wallet == 83970 and holds.alt.target == 20000)
assert(#lastActions == 0)
event("MAIL_CLOSED")
assert(not frame.events.BAG_UPDATE_DELAYED and frame.events.MAIL_SHOW)
openSend = false
event("MAIL_SHOW")
assert(frame.events.BAG_UPDATE_DELAYED and not frame.events.CURSOR_UPDATE,
    "valid visit subscriptions are restored when the cursor event is unavailable")
event("MAIL_INBOX_UPDATE")
drain()
assert(issued == 1, "an older destination wallet cannot duplicate an outstanding top-up")
alt.money = 20000
alt.goldRequest = 50000
alt.goldTemporary = {amount = 60000, expires = now + 3600}
event("MAIL_CLOSED")
openSend = false
event("MAIL_SHOW")
event("MAIL_INBOX_UPDATE")
drain()
assert(issued == 2 and holds.alt.target == 50000 and wallet == 53940)
event("MAIL_CLOSED")
banker.current, alt.current, current, other = false, true, alt, banker
wallet, openSend = 25500, false
assert(not storage.GetPendingGoldRestock(), "a temporary maximum keeps funds available")
now = now + 3601
local projected = assert(storage.GetPendingGoldRestock())
assert(projected.name == "Banker" and projected.amount == 500)
storageContext:Emit("GOLD_RESTOCK_CHANGED")
assert(lastActions[1].label == "Send excess gold to Banker")
wallet = 12000
storageContext:Emit("GOLD_RESTOCK_CHANGED")
assert(lastActions[1].label == "Check mailbox for your gold top-up" and not resume)
holds.alt = nil
storageContext:Emit("GOLD_RESTOCK_CHANGED")
assert(lastActions[1].label == "Gold requested from Banker")
wallet = 25500
event("MAIL_SHOW")
event("MAIL_INBOX_UPDATE")
drain()
assert(lastActions[1].canResume and issued == 2)
resume(lastActions[1].id)
assert(openSend and attachedMoney == 470 and issued == 2, "clicking Pending stages a reviewable draft with live postage")

alt.goldAutoSend = true
storageContext:Emit("GOLD_RESTOCK_CHANGED")
drain()
assert(issued == 3 and wallet == 25000 and attachedMoney == 0,
    "automatic sending resumes an already prepared, unchanged FluxUI gold draft")

event("MAIL_CLOSED")
openSend, wallet = false, 31030
holds["sweep:" .. alt.id] = nil
local checks = 0
SendMailMailButton.IsEnabled = function() checks = checks + 1; return checks > 2 end
event("MAIL_SHOW")
drain()
assert(issued == 4 and wallet == 25000 and checks == 3,
    "an empty mailbox can send before an inbox event and waits for its native Send button")

Inventory.GetGoldTrainingBudget = function(row, clock)
    local quote = row.goldTraining
    if quote and quote.expires > clock then return quote.total end
end
alt.goldAutoRequest, alt.goldRequest = nil, nil
alt.goldTraining = {total = 80000, wallet = 35000, observed = now, expires = now + 3600}
wallet = 35000
holds.alt, holds["sweep:" .. alt.id] = nil, nil
event("MAIL_CLOSED")
storageContext:Emit("GOLD_RESTOCK_CHANGED")
assert(lastActions[1].label == "Training gold requested from Banker" and #lastActions == 1,
    "training makes an automatic request and protects spendable gold above the regular maximum")
assert(not storage.GetPendingGoldRestock(), "training shortfalls do not sweep funds back to the banker")

banker.current, alt.current, current, other = true, false, banker, alt
wallet, openSend = 100000, false
alt.money, alt.goldSeenAt = 20000, now - 60
ns.Flux.Inventory = {PendingGold = {GetTransferredGold = function(id) return id == alt.id and 3000 or 0 end}}
event("MAIL_SHOW")
drain()
assert(issued == 5 and wallet == 57970 and holds.alt.target == 80000,
    "the banker sends the quoted shortfall after known mail, using the trainer's newer wallet reading")

print("Pending gold requests, auto sends, duplicate holds, temporary limits and native draft review passed.")
