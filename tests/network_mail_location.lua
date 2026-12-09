-- Replays the native tracked sender and the standalone inventory post-hook together.
-- Run from the FluxUI root, passing candidate Mail.lua and FluxSalvage_Logistics.lua.
local mailPath = arg[1] or "Inventory/Builtin/Mail.lua"
local ownerPath = arg[2] or "Salvage/FluxSalvage_Logistics.lua"
local storePath = arg[3] or "Inventory/Store.lua"
local function fixture(attachmentsCleared, generic, manual, synchronous, tracked, classic)
    local env = setmetatable({}, {__index = _G})
    env._G = env
    local record = {guid = "Exact GUID", variantKey = "item:10998", count = 2, itemID = 10998, protected = false, transfer = "mailable"}
    local state = {frames = {}, timers = {}, reports = {}, hooks = {}, wasSent = 0, notifications = 0}
    local storeName = classic and "Bankalt-TestRealm" or "Bank Alt-PvP"
    local regionName = classic and "TestRealm" or "PvP"
    local characterName = classic and "Bankalt" or "Bank Alt"
    local mailbox = {IsShown = function() return true end}
    local button = {enabled = true}
    function button:IsEnabled() return self.enabled end
    function button:Disable() self.enabled = false end
    function button:Enable() self.enabled = true end
    function button:HookScript(event, callback) assert(event == "PreClick"); self.pre = callback end
    env.MailFrame, env.SendMailFrame, env.SendMailMailButton = mailbox, mailbox, button
    env.SendMailNameEditBox = {GetText = function() return state.recipient or "" end}
    env.SendMailSubjectEditBox = {GetText = function() return state.subject or "" end}
    if classic then
        env.MailEditBox = {GetInputText = function() return state.body or "" end,
            GetText = function() error("Classic MailEditBox uses GetInputText") end}
    else
        env.SendMailBodyEditBox = {GetText = function() return state.body or "" end}
    end
    env.GetSendMailMoney = function() return 0 end
    env.GetSendMailCOD = function() return 0 end
    env.GetSendMailPrice = function() return 30 end
    env.GetMoney = function() return 200 end
    env.InCombatLockdown = function() return false end
    env.GetNormalizedRealmName = function() return regionName end
    env.UnitName = function() return classic and "Current" or "Current Hero" end
    env.GetTime = function() return state.now or 0 end
    env.time = function() return 1000 end
    env.C_Timer = {After = function(_, callback) state.timers[#state.timers + 1] = callback end}
    env.GetSendMailItem = function(index)
        if state.attached and index == 1 then return "Lesser Astral Essence", record.itemID, 123, record.count, 2 end
    end
    env.GetSendMailItemLink = function(index)
        if state.attached and index == 1 then return "|Hitem:10998|h[Lesser Astral Essence]|h" end
    end
    env.CreateFrame = function()
        local frame = {events = {}, scripts = {}}
        function frame:RegisterEvent(name) self.events[name] = true end
        function frame:UnregisterEvent(name) self.events[name] = nil end
        function frame:SetScript(name, callback) self.scripts[name] = callback end
        state.frames[#state.frames + 1] = frame
        return frame
    end
    function state.emit(event)
        local limit = #state.frames
        for i = 1, limit do
            local frame = state.frames[i]
            if frame.events[event] then frame.scripts.OnEvent(frame, event) end
        end
    end
    env.hooksecurefunc = function(name, callback)
        assert(not state.hooks[name], "post-hook installed once")
        state.hooks[name] = callback
    end
    env.SendMail = function(recipient, subject, body)
        assert(recipient == state.recipient and subject == state.subject and body == "")
        state.wasSent = state.wasSent + 1
        if attachmentsCleared then state.attached = false end
        if state.failSynchronous then state.emit("MAIL_FAILED")
        elseif synchronous then state.emit("MAIL_SEND_SUCCESS") end
        local hook = state.hooks.SendMail
        if hook then hook(recipient, subject, body) end
    end

    local inv = {
        Builtin = {}, HasWarband = function() return false end,
        Containers = {NewItemSetLog = function() return {} end},
        Ledger = {
            GetCurrentRuleset = function() return "PvP" end,
            GetCharacterIdentity = function(name) return name end,
            IndexGoldCharacters = function() return {} end,
        },
        snapshots = {mail = {byIndex = {}, counts = {}, generation = 0}},
        Notify = function(change)
            assert(change.mail, "publish a mail change")
            state.notifications = state.notifications + 1
        end,
    }
    local flux = {Inventory = inv, PlayerName = {
        UsesRegionalUniqueNames = function() return not classic end,
        GetRealmToken = function() return "Forever" end,
    }, Mail = {
        FillDraft = function(recipient, subject, body)
            state.recipient, state.subject = recipient, subject
            return body == ""
        end,
        AttachBagItem = function(bag, slot, _, permit)
            assert(bag == 0 and slot == 1 and permit.guid == record.guid)
            state.attached = true
            return true
        end,
    }}
    local ns = {Flux = flux}
    flux.Events = {Register = function(event, callback) state["event" .. event] = callback end}
    for _, path in ipairs({storePath, "Inventory/Summaries.lua", mailPath, ownerPath}) do
        local chunk = assert(loadfile(path, "t", env))
        if setfenv then setfenv(chunk, env) end
        chunk("_FluxUI", ns)
    end
    local db = inv.Store.GetDB()
    local bagStack = {itemID = 10998, count = 1}
    local savedAlt = {
        details = {character = characterName, realmNormalized = regionName, show = {inventory = true}},
        bags = {[0] = {[1] = bagStack}}, mail = {},
    }
    db.Characters[storeName] = savedAlt
    assert(inv.Store.ResolveAccountRecipient(characterName) == storeName, "known alt resolves to the intended row")
    inv.Store.MarkPending(storeName, "all")
    local old = assert(inv.Summaries.GetTooltipInfoByItemID(10998).characters[1])
    assert(old.bags == 1 and old.mail == 0, "baseline tooltip has one independently observed bag unit")
    if generic then inv.Builtin.Mail.Start() end
    local owner = flux.Disenchant
    owner.LiveItem = function(bag, slot)
        if bag == 0 and slot == 1 and not state.attached then return record end
    end
    owner.Snapshot = function() return {items = state.attached and {} or {record}} end
    local shipment = {kind = "material", id = 42, reference = "FL-NET-42-1", sender = "current",
        senderName = "Current Hero", recipient = "bank-alt-pvp", recipientName = characterName,
        itemID = record.itemID, quantity = record.count, variant = record.variantKey, identity = record.guid,
        state = "staged"}
    function state.unacknowledgedGeneric()
        state.recipient, state.subject, state.attached = characterName, "An older draft", true
        env.SendMail(state.recipient, state.subject, "")
        state.attached = false
    end
    function state.send()
        if tracked then
            assert(owner.PrepareShipment(shipment, {{bag = 0, slot = 1, identity = record.guid, variantKey = record.variantKey}},
                function(id, event)
                    assert(id == shipment.id)
                    state.reports[#state.reports + 1] = event.kind
                    if event.kind == "send-rejected" then
                        assert(event.confirmed and event.exactDraft and event.reference == shipment.reference
                            and event.recipient == shipment.recipient and event.attachmentCount == 1
                            and event.itemID == shipment.itemID and event.quantity == shipment.quantity)
                    end
                    return true
                end))
            if not manual then
                if classic then
                    state.body = "User edited the draft"
                    local sent, reason = owner.SendPreparedShipment(shipment)
                    assert(not sent and reason == "mail-draft-unresolved" and state.wasSent == 0,
                        "Classic draft changes prevent automatic submission")
                    state.body = ""
                end
                assert(owner.SendPreparedShipment(shipment))
                return
            end
            button.pre()
        else
            state.recipient, state.subject, state.attached = characterName, shipment.reference, true
        end
        env.SendMail(state.recipient, state.subject, "")
    end
    function state.retry()
        assert(button:IsEnabled(), "the rejected send must leave the native Send button usable")
        if not manual then return owner.SendPreparedShipment(shipment) end
        button.pre()
        env.SendMail(state.recipient, state.subject, "")
        return true
    end
    function state.check(count, label)
        label = label or "current recipient stock"
        assert(savedAlt.bags[0][1] == bagStack and bagStack.count == 1, label .. " preserves the old bag unit")
        assert(#savedAlt.mail == (count == 0 and 0 or 1), label .. " expected exactly one outgoing mail row")
        if count > 0 then
            assert(savedAlt.mail[1].itemCount == count and savedAlt.mail[1].itemID == 10998, label .. " credits mail quantity")
            local cache = inv.Summaries.GetTooltipInfoByItemID(10998)
            local account = assert(cache.characters[1], label .. " has a summary entry")
            assert(account.bags == 1 and account.mail == count, label .. " tooltip shows Bags 1 and Mail " .. count)
        end
    end
    function state.takeover()
        inv.Store.SetUsesSyndicator(true)
    end
    function state.receive()
        assert(classic, "the fixture switches to the recipient using the native realm-qualified key")
        env.UnitName = function() return characterName end
        inv.Store.HydrateSnapshots()
        assert(not next(inv.snapshots.mail.counts), "forecast cannot hydrate physical inbox counts")
    end
    function state.inbox(subject, sender, quantity)
        local headers = subject and 1 or 0
        env.GetInboxNumItems = function() return headers, headers end
        env.GetInboxHeaderInfo = function()
            return nil, nil, sender, subject, 0, 0, 30, quantity and 1 or 0
        end
        env.GetInboxItem = function(_, index)
            if index == 1 and quantity then return "Lesser Astral Essence", 10998, 123, quantity, 2 end
        end
        state.eventMAIL_SHOW()
        state.eventMAIL_INBOX_UPDATE()
        state.now = (state.now or 0) + 1
        for _, frame in ipairs(state.frames) do
            if frame.scripts.OnUpdate then frame.scripts.OnUpdate(frame) end
        end
        return inv.snapshots.mail.counts[10998] or 0
    end
    function state.forget(subject, sender)
        return inv.Builtin.Mail.ForgetTrackedDelivery(subject, sender)
    end
    return state
end

local s = fixture(true, true, false, false, true)
s.send()
s.check(0, "before native acknowledgement")
s.emit("MAIL_SEND_SUCCESS")
s.check(2, "direct send whose native command clears attachment slots")
assert(s.wasSent == 1 and #s.reports == 1 and s.reports[1] == "sent")
s.emit("MAIL_SEND_SUCCESS")
s.check(2, "repeated acknowledgement")

for _, manual in ipairs({false, true}) do
    for _, clear in ipairs({false, true}) do
        for _, classic in ipairs({false, true}) do
            s = fixture(clear, true, manual, false, true, classic)
            s.send()
            s.emit("MAIL_SEND_SUCCESS")
            s.check(2, manual and "native click" or "direct command")
        end
    end
end
s = fixture(true, false, false, false, true)
s.send()
s.emit("MAIL_SEND_SUCCESS")
s.check(2, "exact owner without attachment post-hook")

s = fixture(false, true, false, true, true)
s.send()
s.check(2, "synchronous success")
s.emit("MAIL_SEND_SUCCESS")
s.check(2, "synchronous success after post-hook callback")

for _, manual in ipairs({false, true}) do
    s = fixture(false, true, manual, false, true)
    s.send()
    s.emit("MAIL_FAILED")
    s.emit("MAIL_SEND_SUCCESS")
    s.check(0, "late acknowledgement after an exact native rejection")
    assert(s.attached and s.wasSent == 1 and #s.reports == 1 and s.reports[1] == "send-rejected")
    assert(s.retry())
    s.emit("MAIL_SEND_SUCCESS")
    s.check(2, "one confirmed retry")
    assert(s.wasSent == 2 and #s.reports == 2 and s.reports[2] == "sent")
end

s = fixture(false, true, false, false, true)
s.send()
s.emit("MAIL_FAILED")
s.failSynchronous = true
local sent, reason = s.retry()
assert(not sent and reason == "mail-send-rejected" and s.reports[2] == "send-rejected")
s.failSynchronous = nil
assert(s.retry())
s.emit("MAIL_SEND_SUCCESS")
s.check(2, "retry after synchronous rejection")

s = fixture(true, true, false, false, true)
s.send()
s.emit("MAIL_FAILED")
s.emit("MAIL_SEND_SUCCESS")
s.check(0, "unverified failed send with missing attachments")
assert(#s.reports == 1 and s.reports[1] == "uncertain")

s = fixture(false, true, false, false, true)
s.send()
s.takeover()
s.emit("MAIL_SEND_SUCCESS")
s.check(0, "Syndicator takes ownership while the send is pending")
assert(#s.reports == 1 and s.reports[1] == "sent")

s = fixture(false, true, true, false, false)
s.send()
s.emit("MAIL_SEND_SUCCESS")
s.check(2, "unowned mail with the same-looking subject takes the generic path")
for _, attachment in ipairs({false, true}) do
    s = fixture(false, true, false, false, true, true)
    s.send()
    s.emit("MAIL_SEND_SUCCESS")
    s.check(2, "recipient initially has predicted mail")
    s.receive()
    assert(s.inbox() == 0)
    s.check(2, "empty inbox before arrival preserves projection")
    assert(s.inbox("FL-NET-42-1", "Other-TestRealm") == 0)
    s.check(2, "matching subject with different sender preserves projection")
    assert(not s.forget("FL-NET-42-1", "Other-TestRealm"), "different sender cannot retire prediction")
    local count = attachment and 2 or 0
    assert(s.inbox("FL-NET-42-1", "Current-TestRealm", attachment and count or nil) == count)
    s.check(count, "exact physical envelope supersedes projection")
    assert(s.inbox() == 0)
    s.check(0, "observed envelope disappears after pickup")
end

s = fixture(false, true, false, false, true, true)
s.send()
s.emit("MAIL_SEND_SUCCESS")
s.receive()
assert(s.forget("FL-NET-42-1", "Current-TestRealm"), "verified pickup retires prediction before native scanning")
s.check(0, "verified pickup retains the old bag observation")
print("FluxUI verified Network mail, standalone recipient Bags/Mail, native and direct sends, and single authority passed")
