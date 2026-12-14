local ownerPath = arg[1] or "Salvage/FluxSalvage_Logistics.lua"
local function fixture(kind, deferred)
    local env = setmetatable({}, {__index = _G})
    env._G = env
    local rows, attached, expected, items = {[0] = {}, [1] = {}}, {}, {}, {}
    local capacities, bags = {[0] = 16, [1] = 16}, {0, 1}
    local reads, sends, report, mailEvents, pending, selected = 0, 0
    local retries = {}
    local name, subject, body = "", "", ""
    local mailbox = {IsShown = function() return true end}
    local button = {enabled = true}
    function button:IsEnabled() return self.enabled end
    function button:Disable() self.enabled = false end
    function button:Enable() self.enabled = true end
    function button:HookScript() end
    env.MailFrame, env.SendMailFrame, env.SendMailMailButton = mailbox, mailbox, button
    env.ATTACHMENTS_MAX_SEND = 12
    env.InCombatLockdown = function() return false end
    env.SendMailNameEditBox = {GetText = function() return name end}
    env.SendMailSubjectEditBox = {GetText = function() return subject end}
    if kind == "classic" then
        env.MailEditBox = {GetInputText = function() return body end}
    else
        env.SendMailBodyEditBox = {GetText = function() return body end}
    end
    env.GetSendMailMoney, env.GetSendMailCOD = function() return 0 end, function() return 0 end
    env.GetSendMailPrice, env.GetMoney = function() return 360 end, function() return 10000 end
    env.GetSendMailItem = function(index)
        local row = attached[index]
        if row then
            local itemID
            if kind ~= "classic" then itemID = row.itemID end
            return "Material", itemID, 1, row.stackCount
        end
    end
    env.GetSendMailItemLink = function(index)
        return attached[index] and attached[index].hyperlink
    end
    env.GetNormalizedRealmName = function() return "TestRealm" end
    env.C_Timer = {After = function(delay, callback) retries[#retries + 1] = {delay, callback} end}
    env.SendMail = function(recipient, reference, content)
        assert(recipient == "Mariosuper-TestRealm" and reference == "FL-NET-42-1" and content == "")
        sends = sends + 1
    end
    env.CreateFrame = function()
        mailEvents = {RegisterEvent = function() end, SetScript = function(self, _, handler) self.dispatch = handler end}
        return mailEvents
    end

    for i = 1, 12 do
        local bag = math.floor((i - 1) / 6)
        local slot = (i - 1) % 6 + 1
        local itemID = (i % 3 == 0) and 10998 or 13465
        local quantity = (i % 4 == 0) and 5 or 2
        local variant = "item:" .. itemID
        local link = "|H" .. variant .. "|h[Material]|h"
        local guid = "Item-" .. i
        rows[bag][slot] = {itemID = itemID, stackCount = quantity, hyperlink = link, guid = guid}
        expected[i] = {id = 41 + i, itemID = itemID, quantity = quantity, variant = variant, identity = guid}
        items[i] = {id = 41 + i, itemID = itemID, quantity = quantity, variantKey = variant,
            identity = guid, bag = bag, slot = slot}
    end
    local lead = expected[1]
    local shipment = {kind = "material", state = "staged", reference = "FL-NET-42-1",
        sender = "drflux", senderName = "Drflux-TestRealm", recipient = "mariosuper",
        recipientName = "Mariosuper-TestRealm", attachments = expected,
        id = lead.id, itemID = lead.itemID, quantity = lead.quantity, variant = lead.variant, identity = lead.identity}

    local function getRow(bag, slot) return rows[bag] and rows[bag][slot] end
    env.C_Container = {
        GetContainerNumSlots = function(bag) return capacities[bag] end,
        GetContainerItemID = function(bag, slot)
            reads = reads + 1
            local row = getRow(bag, slot)
            return row and row.itemID
        end,
    }
    if kind == "classic" then
        env.GetContainerNumSlots, env.GetContainerItemID = env.C_Container.GetContainerNumSlots, env.C_Container.GetContainerItemID
        env.C_Container = nil
    end
    env.ItemLocation = {CreateFromBagAndSlot = function(_, bag, slot) return {bag = bag, slot = slot} end}
    env.C_Item = {GetItemGUID = function(location)
        local row = getRow(location.bag, location.slot)
        return row and row.guid
    end}
    local queueBusy = true
    local flux = {
        AccountInventory = {HasOutgoingBagMarks = function() return queueBusy end},
        Container = {GetItemInfo = getRow},
        Inventory = {Containers = {GetCarriedBagIDs = function() return bags end}},
        Mail = {
            FillDraft = function(recipient, reference, content)
                name, subject, body = recipient, reference, content
                return true
            end,
            AttachBagItem = function(bag, slot)
                local row = assert(getRow(bag, slot))
                assert(not pending, "wait for the previous attachment before touching the cursor")
                local attachment = {itemID = row.itemID, stackCount = row.stackCount, hyperlink = row.hyperlink}
                if deferred then pending = attachment else attached[#attached + 1] = attachment end
                selected = (selected or 0) + 1
                if selected % 2 == 0 then
                    rows[bag][slot] = nil
                else
                    row.isLocked = true
                end
                return true
            end,
        },
    }
    local chunk = assert(loadfile(ownerPath, "t", env))
    if setfenv then setfenv(chunk, env) end
    chunk("_FluxUI", {Flux = flux})
    local owner = flux.Disenchant
    owner.LiveItem = function(bag, slot)
        local row = getRow(bag, slot)
        if not row then return end
        return {guid = row.guid, count = row.stackCount, itemID = row.itemID, locked = false,
            transfer = "mailable", protected = false, variantKey = "item:" .. row.itemID}
    end
    local staged, stagingIssue = owner.PrepareShipment(shipment, items, function() error("unexpected receipt") end)
    assert(not staged and stagingIssue == "mail-draft-occupied" and name == "" and #attached == 0,
        "ordinary virtual work owns the composer before a tracked shipment is prepared")
    queueBusy = false
    assert(owner.PrepareShipment(shipment, items, function(id, evidence)
        assert(id == 42)
        if evidence.kind == "sent" then
            assert(evidence.attachmentCount == 12 and evidence.exactDraft and evidence.recipient == "mariosuper")
        else
            assert(evidence.kind == "uncertain" and evidence.reason == "mail-draft-unresolved")
        end
        report = evidence
        return true
    end, function() return true end))
    queueBusy = true
    local sent, sendIssue = owner.SendPreparedShipment(shipment)
    assert(not sent and sendIssue == "mail-draft-occupied" and sends == 0 and owner.IsManagedOutgoingDraft(),
        "an ordinary queue prevents submission without changing the existing tracked draft")
    queueBusy = false
    return {
        send = function() return owner.SendPreparedShipment(shipment) end,
        success = function() mailEvents:dispatch("MAIL_SEND_SUCCESS") end,
        observed = function() return reads, sends, report, selected end,
        tamperRecipient = function() name = "AnotherCharacter-TestRealm" end,
        advance = function()
            attached[#attached + 1] = assert(pending, "there is one in-flight attachment")
            pending = nil
            mailEvents:dispatch("MAIL_SEND_INFO_UPDATE")
            local events = retries
            retries = {}
            for _, retry in ipairs(events) do
                if retry[1] == 0 then retry[2]() else retries[#retries + 1] = retry end
            end
        end,
        rows = rows,
        bags = bags,
        capacities = capacities,
    }
end

for _, client in ipairs({"modern", "classic"}) do
    local good = fixture(client)
    assert(good.send(), "12 exact attachments submit in one native request")
    local reads, sends, proof = good.observed()
    assert(reads == 32 and sends == 1 and not proof, "one full slot walk precedes the native receipt")
    good.success()
    local _, _, acknowledged = good.observed()
    assert(acknowledged, "only the native success event reports the verified delivery")

    local stale = fixture(client)
    stale.rows[0][16] = stale.rows[0][1]
    assert(not stale.send(), "a retained attachment GUID cannot also occupy a different slot")
    local altered = fixture(client)
    altered.rows[0][1].stackCount = 99
    assert(not altered.send(), "a retained attachment cannot have changed quantity")
    local moved = fixture(client)
    moved.rows[0][1].isLocked = false
    assert(not moved.send(), "an unlocked selected GUID does not prove a native attachment")
    local missing = fixture(client)
    missing.bags[2] = nil
    assert(not missing.send(), "every original attachment bag must still be readable")
    local shrunk = fixture(client)
    shrunk.capacities[1] = 5
    assert(not shrunk.send(), "each original slot must be in the actual native bag")
end

local delayed = fixture("classic", true)
for i = 1, 12 do
    local issued, reason = delayed.send()
    assert(not issued and reason == "mail-send-waiting", "never send before native attachment acknowledgement")
    local _, sends, proof, selected = delayed.observed()
    assert(sends == 0 and not proof and selected == i)
    delayed.advance()
end
assert(delayed.send(), "one send follows all twelve acknowledged attachments")
delayed.success()

local changed = fixture("classic", true)
changed.tamperRecipient()
changed.advance()
local _, sends, proof, selected = changed.observed()
assert(not changed.send() and sends == 0 and proof.kind == "uncertain" and selected == 1,
    "a changed draft stops before attaching another reserved stack")

print("Verified synchronous and deferred exact 12-attachment Classic and modern native drafts.")

for _, returning in ipairs({false, true}) do
    local env = setmetatable({}, {__index = _G})
    env._G = env
    local before, events, preClick = {}, {}, {}
    local pending, modified, carried, proven = false, false, false
    local reference = "FL-NET-42-1"
    local first = {id = 42, itemID = 13465, quantity = 5, variant = "item:13465", identity = "first"}
    local second = {id = 43, itemID = 13465, quantity = 5, variant = "item:13465", identity = "second"}
    local slots = {first, second}
    local shipment = {id = first.id, itemID = first.itemID, quantity = first.quantity, variant = first.variant,
        identity = first.identity, kind = "material", state = returning and "returned" or "inbox", reference = reference,
        sender = "sender", senderName = "Sender-TestRealm", recipient = "recipient", recipientName = "Recipient-TestRealm",
        attachments = {first, second}}
    local correspondent = returning and shipment.recipientName or shipment.senderName
    local correspondentKey = returning and shipment.recipient or shipment.sender
    local function shown() return true end
    env.MailFrame, env.InboxFrame = {IsShown = shown}, {IsShown = shown}
    env.MailItem1Button = {IsShown = shown, index = 1, HookScript = function(_, script, hook)
        assert(script == "PreClick" and preClick.hook == nil)
        preClick.hook = hook
    end}
    env.ATTACHMENTS_MAX_RECEIVE, env.INBOXITEMS_TO_DISPLAY = 2, 1
    env.IsModifiedClick = function(key) return key == "MAILAUTOLOOTTOGGLE" and modified end
    env.InCombatLockdown = function() return false end
    env.C_Mail = {IsCommandPending = function() return pending end}
    env.C_Timer = {After = function() end}
    env.GetInboxNumItems = function() return 1, 1 end
    env.GetInboxHeaderInfo = function()
        return nil, nil, correspondent, reference, 0, 0, 3, #slots, nil, returning, nil, nil, false
    end
    env.GetInboxItem = function(_, slot)
        local item = slots[slot]
        if item then return "Herb", item.itemID, nil, item.quantity end
    end
    env.GetInboxItemLink = function(_, slot) return slots[slot] and "|H" .. slots[slot].variant .. "|h[Herb]|h" end
    env.InboxFrame_OnModifiedClick = function() end
    env.AutoLootMailItem = function() error("the receipt observer never dispatches a pickup") end
    env.CreateFrame = function()
        return {RegisterEvent = function() end, UnregisterEvent = function() end,
            SetScript = function(_, _, callback) events[#events + 1] = callback end}
    end
    local flux = {Mail = {}}
    assert(loadfile(ownerPath, "t", env))("_FluxUI", {Flux = flux})
    local owner = flux.Disenchant
    local captures, receipts = 0, 0
    owner.RegisterNativeNetworkMail(function(ref, returned, itemID)
        assert(ref == reference and returned == returning and itemID == nil)
        return {shipment = shipment, correspondent = correspondent, batch = true,
            capture = function(lead) assert(lead == first.id); captures = captures + 1; return before end,
            report = function(lead, evidence)
                assert(lead == first.id and evidence.before == before and evidence.sender == correspondentKey
                    and evidence.kind == (returning and "batch-return-collected" or "batch-collected")
                    and #evidence.collectedIDs == 1 and evidence.collectedIDs[1] == first.id)
                receipts = receipts + 1
                proven = carried
                return carried
            end}
    end)
    preClick.hook(env.MailItem1Button, "LeftButton", false)
    modified = true
    preClick.hook(env.MailItem1Button, "LeftButton", true)
    assert(captures == 0, "ordinary clicks and mouse-down do not bind a receipt")
    slots[2] = {itemID = 13465, quantity = 3, variant = "item:13465"}
    preClick.hook(env.MailItem1Button, "LeftButton", false)
    assert(captures == 0, "a different stack quantity cannot bind the parcel")
    slots[2] = second
    preClick.hook(env.MailItem1Button, "LeftButton", false)
    assert(captures == 1 and owner.IsShipmentCollectionActive(), "native whole-mail click captures the verified batch once")
    local event = events[#events]
    pending = true
    table.remove(slots, 1)
    event(nil, "MAIL_INBOX_UPDATE")
    event(nil, "MAIL_SUCCESS", first.itemID)
    assert(receipts == 0, "no receipt while the native command is pending")
    pending = false
    event(nil, "MAIL_INBOX_UPDATE")
    assert(receipts == 1 and not proven and owner.IsShipmentCollectionActive(), "wait for the exact carried gain")
    carried = true
    event(nil, "BAG_UPDATE_DELAYED")
    event(nil, "BAG_UPDATE_DELAYED")
    assert(proven and receipts == 2 and not owner.IsShipmentCollectionActive(),
        "only the removed attachment settles and a repeated event does not credit it again")

    local namedHook, bindCount, singleProof = nil, 0, nil
    env.OpenMailFrame = {IsShown = shown}
    env.OpenMailAttachment_OnClick = function() end
    env.InboxFrame.openMailID = 1
    local button = {IsShown = shown, GetID = function() return 1 end,
        HookScript = function(_, script, hook)
            assert(script == "PreClick")
            namedHook, bindCount = hook, bindCount + 1
        end}
    env.OpenMailAttachmentButton1 = button
    events[1](nil, "ADDON_LOADED", "UnrelatedAddon")
    assert(bindCount == 0, "an unrelated addon load does not discover mailbox controls")
    events[1](nil, "ADDON_LOADED", "Blizzard_MailFrame")
    assert(bindCount == 1, "late Blizzard MailFrame loading finds a named attachment without a parent array")
    env.OpenMailFrame.OpenMailAttachments = {button}
    events[1](nil, "MAIL_SHOW")
    assert(bindCount == 1, "reopening the mailbox leaves the existing attachment hook in place")

    shipment.id, shipment.identity, shipment.attachments = second.id, second.identity, {second}
    owner.RegisterNativeNetworkMail(function(ref, returned, itemID, variant, quantity)
        assert(ref == reference and returned == returning and itemID == second.itemID
            and variant == second.variant and quantity == second.quantity)
        return {shipment = shipment, correspondent = correspondent,
            capture = function(lead) assert(lead == second.id); return before end,
            report = function(lead, evidence)
                assert(lead == second.id and evidence.before == before and evidence.sender == correspondentKey
                    and evidence.kind == (returning and "return-collected" or "collected"))
                singleProof = evidence
                return true
            end}
    end)
    namedHook(button, "RightButton", false)
    assert(owner.IsShipmentCollectionActive() and not singleProof)
    table.remove(slots, 1)
    event(nil, "MAIL_INBOX_UPDATE")
    event(nil, "MAIL_SUCCESS", second.itemID)
    assert(singleProof and singleProof.quantity == second.quantity and not owner.IsShipmentCollectionActive(),
        "the named attachment button uses the same native receipt path")
end
