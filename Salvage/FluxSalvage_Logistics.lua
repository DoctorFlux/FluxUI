-- FluxUI owns carried inventory, gear protection, and the secure salvage route.
local _, ns = ...
local Flux = ns.Flux
local Salvage = _G.FluxSalvage
local Owner = { version = 1 }
Flux.Disenchant = Owner

local source, epoch, registered = nil, 0, false
local isReserved, hasReservations, permittedAttachment

local function sourceEpoch()
    local inv = Flux.Inventory
    local nextSource = inv.GetSource()
    if source ~= nextSource then
        source, epoch = nextSource, epoch + 1
    end
    return source, epoch
end

local function reliable(inv)
    return inv and inv.IsReady and inv.IsReady() and inv.IsReliable and inv.IsReliable()
        and (not inv.IsScanPending or not inv.IsScanPending())
end

local function public(value, kind)
    if (not issecretvalue or not issecretvalue(value)) and type(value) == kind then return value end
end

local function slotGUID(bag, slot)
    if not (ItemLocation and C_Item and C_Item.GetItemGUID)
        or not public(bag, "number") or not public(slot, "number") then return end
    local location = ItemLocation:CreateFromBagAndSlot(bag, slot)
    return public(C_Item.GetItemGUID(location), "string")
end

function Owner.IsReservedSlot(bag, slot)
    if not isReserved or (hasReservations and not hasReservations()) then return false end
    local guid = slotGUID(bag, slot)
    return guid ~= nil and isReserved(guid) == true
end

function Owner.CanAttachReservedSlot(bag, slot, permit)
    return permit ~= nil and permit == permittedAttachment and permit.bag == bag and permit.slot == slot
        and slotGUID(bag, slot) == permit.guid
end

function Owner.RegisterReservation(callback, active)
    isReserved, hasReservations = callback, active
    Salvage.IsDisenchantReserved = Owner.IsReservedSlot
end

local function masked(value)
    return issecretvalue and issecretvalue(value) == true
end

local function variantKey(link)
    local value = public(link, "string")
    local variant = value and value:match("|H(item:[^|]+)|h")
    if variant then
        -- Viewer level and specialization can change across a transfer.
        return (variant:gsub("^(item:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*:[^:]*):[^:]*:[^:]*", "%1::"))
    end
end

function Owner.DescribeItem(itemID, link)
    local getInfo = C_Item and C_Item.GetItemInfo or GetItemInfo
    if not getInfo then return end
    local name, fullLink, quality, level, _, _, _, _, equipmentSlot, icon, vendor,
        class, subclass, bind, expansion = getInfo(link or itemID)
    if not public(name, "string") or not public(class, "number") or not public(quality, "number") then return end
    local itemLink = public(link, "string") or public(fullLink, "string")
    local cosmetic = C_Item and C_Item.IsCosmeticItem and public(C_Item.IsCosmeticItem(itemLink or itemID), "boolean")
    equipmentSlot = public(equipmentSlot, "string")
    return {
        itemID = itemID, itemLink = itemLink, name = name, icon = public(icon, "number"),
        variantKey = variantKey(itemLink),
        quality = quality, itemLevel = public(level, "number"), expansionID = public(expansion, "number"),
        classID = class, subclassID = public(subclass, "number"), bindType = public(bind, "number"),
        equipLocation = equipmentSlot, vendorValue = public(vendor, "number"),
        excluded = cosmetic == true or equipmentSlot == "INVTYPE_BODY" or equipmentSlot == "INVTYPE_TABARD",
        noDisenchant = Salvage.NonDisenchantable(itemID),
    }
end

local function nativeGearProtection()
    local api = C_EquipmentSet
    local empty = { slots = {}, ambiguousIDs = {} }
    if not api or not api.GetEquipmentSetIDs then return empty end
    local loaded, sets = pcall(api.GetEquipmentSetIDs)
    if not loaded or not public(sets, "table") then empty.unknown = true; return empty end
    for _, setID in ipairs(sets) do
        local readIDs, itemIDs = pcall(api.GetItemIDs, setID)
        if not readIDs or not public(itemIDs, "table") then empty.unknown = true; return empty end
        local readLocations, locations = pcall(api.GetItemLocations, setID)
        locations = readLocations and public(locations, "table") or nil
        for index, itemID in pairs(itemIDs) do
            if public(itemID, "number") and itemID > 1 then
                local packed = locations and public(locations[index], "number")
                local ok, data = false, nil
                if packed and packed >= 0 and EquipmentManager_GetLocationData then
                    ok, data = pcall(EquipmentManager_GetLocationData, packed)
                end
                if not ok or not public(data, "table") then
                    empty.ambiguousIDs[itemID] = true
                elseif data.isBags and data.bag and data.slot then
                    empty.slots[tostring(data.bag) .. ":" .. tostring(data.slot)] = true
                end
            end
        end
    end
    return empty
end

local function gearProtected(bag, slot, guid, item, native)
    if item.classID == 2 or item.classID == 4 or item.classID == 19 then
        native = native or nativeGearProtection()
        if native.unknown or native.ambiguousIDs[item.itemID] or native.slots[tostring(bag) .. ":" .. tostring(slot)] then return true end
    end
    local respec = _G.FluxRespec
    local index = respec and respec.GearSetIndex
    if index and index.AreAllocationsFresh and not index.AreAllocationsFresh() then
        if index.RefreshAllocations then index.RefreshAllocations() end
        if not index.AreAllocationsFresh() then return true end
    end
    if index and index.IsBagSlotAllocatedForGearSet and index.IsBagSlotAllocatedForGearSet(bag, slot) then
        return true
    end
    if guid and Flux.RestockPolicy and Flux.RestockPolicy.IsItemInstanceReserved
        and Flux.RestockPolicy.IsItemInstanceReserved(guid) then return true end
    return Salvage.IsBagSlotProtected(bag, slot)
end

function Owner.LiveItem(bag, slot, nativeGear)
    local inv, container = Flux.Inventory, Flux.Container
    if not container or not inv or not inv.Containers or not inv.Containers.IsCarriedBag(bag) then return end
    local live = container.GetItemInfo(bag, slot)
    local itemID = live and public(live.itemID, "number")
    if not itemID then return end
    local link = public(live.hyperlink, "string")
    local item = Owner.DescribeItem(itemID, link) or { itemID = itemID }
    local location = ItemLocation and ItemLocation:CreateFromBagAndSlot(bag, slot)
    local guid, bound
    if location and C_Item then
        if C_Item.GetItemGUID then guid = public(C_Item.GetItemGUID(location), "string") end
        if C_Item.IsBound then bound = public(C_Item.IsBound(location), "boolean") end
    end
    if bound == nil then bound = public(live.isBound, "boolean") end
    item.key, item.guid, item.identity, item.link = guid, guid, guid, link
    item.bag, item.slot, item.count = bag, slot, public(live.stackCount, "number")
    item.locked = public(live.isLocked, "boolean") ~= false
    local policy = Flux.RestockPolicy
    item.gearProtected = gearProtected(bag, slot, guid, item, nativeGear) == true
    item.craftProtected = policy and policy.IsCraftMaterialProtected and policy.IsCraftMaterialProtected(itemID) == true or false
    item.protected = item.locked or item.gearProtected or item.craftProtected
    local bindings = Enum and Enum.ItemBind
    local bind = item.bindType
    local accountBound = bindings and bind ~= nil and (bind == bindings.ToWoWAccount or bind == bindings.ToBnetAccount)
    if bindings and bind ~= nil and bind == bindings.ToBnetAccountUntilEquipped and location
        and C_Item and C_Item.IsBoundToAccountUntilEquip then
        accountBound = public(C_Item.IsBoundToAccountUntilEquip(location), "boolean") == true
    end
    if accountBound then
        item.transfer = "mailable"
    elseif bound == true then
        item.transfer = "bound"
    elseif bound == false and bind and (bind == 0 or bind == 2 or bind == 3) then
        item.transfer = "mailable"
    else
        item.transfer = "unknown"
    end
    return item
end

local Mail = Flux.Mail
local draft, sending, collecting, mailEvents
local submittingNetwork, batchCollectionRejected

Owner.SupportsManagedGearInbox = true
Owner.SupportsNetworkMaterialBatches = true
Owner.SupportsNetworkMaterialBagPreparation = true
Owner.SupportsStorageMail = true
function Owner.IsShipmentCollectionActive()
    return collecting ~= nil
end
local scopedBagUpdates
local MAIL_TIMEOUT, INBOX_LIMIT = 8, 100
local PREPARE_RETRIES = {0, 0.05, 0.2, 0.6, 1.2}

function Mail.IsDisenchantShipment(subject)
    local reference = public(subject, "string")
    return reference ~= nil and (reference:match("^FL%-DE%-%d+$") ~= nil
        or reference:match("^FL%-NET%-%d+%-%d+$") ~= nil)
end

local function isNetworkReference(value)
    return public(value, "string") and value:match("^FL%-NET%-%d+%-%d+$") ~= nil
end

local function shipmentSubject(shipment)
    local alternate = shipment.storageSubject
    if masked(alternate) then return end
    if alternate == nil then return public(shipment.reference, "string") end
    if shipment.kind ~= "material" or not isNetworkReference(shipment.reference)
        or not public(alternate, "string") or #alternate > 60 then return end
    local id, stamps = alternate:match("^Flux Storage 2S ([0-9][0-9%-]+[0-9]) ([0-9a-f]+)$")
    if id and #stamps == 16 and id:find("-", 1, true) and not id:find("--", 1, true) then
        return alternate, alternate
    end
end

local function sameName(left, right, shipment)
    if not public(left, "string") or not public(right, "string") or left == "" or right == "" then return false end
    local names = Flux.PlayerName
    if shipment and isNetworkReference(shipment.reference)
        and names and names.UsesRegionalUniqueNames and names.UsesRegionalUniqueNames() then
        local first, last = left:lower():match("^%s*([^%s%-]+)[%s%-]+([^%s%-]+)%s*$")
        local expectedFirst, expectedLast = right:lower():match("^%s*([^%s%-]+)[%s%-]+([^%s%-]+)%s*$")
        return first ~= nil and expectedFirst == first and expectedLast == last
    end
    local realm = GetNormalizedRealmName and GetNormalizedRealmName() or ""
    if realm == "" and (not left:find("-", 1, true) or not right:find("-", 1, true)) then return false end
    if not left:find("-", 1, true) then left = left .. "-" .. realm end
    if not right:find("-", 1, true) then right = right .. "-" .. realm end
    return left:lower():gsub("%s", "") == right:lower():gsub("%s", "")
end

function Owner.IsSendingTrackedNetworkMail(recipient, subject)
    local attempt = submittingNetwork or sending
    local shipment = attempt and attempt.record.shipment
    return shipment ~= nil and shipment.kind == "material" and isNetworkReference(shipment.reference)
        and public(subject, "string") == attempt.record.subject and sameName(recipient, shipment.recipientName, shipment)
end

local function inventoryMail()
    local inv = Flux.Inventory
    return inv and inv.Builtin and inv.Builtin.Mail
end

local function visible(frame)
    return frame and frame.IsShown and frame:IsShown()
end

local function boundedCount(value, maximum)
    return public(value, "number") and value >= 0 and value <= maximum and value % 1 == 0
end

local function mailBusy()
    return (C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending())
        or (Mail.GetJobGroup and Mail.GetJobGroup())
end

local function attachmentKey(variant, quantity)
    return variant .. "\030" .. quantity
end

-- A material batch carries one ledger attachment per member order. An exact
-- public manifest is required before there is any native mail action.
local function materialManifest(shipment)
    local members = public(shipment.attachments, "table")
    local limit = ATTACHMENTS_MAX_SEND or 12
    if not members or not boundedCount(limit, 32) or #members == 0 or #members > limit
        or shipment.kind ~= "material" or not isNetworkReference(shipment.reference) then return end
    local byID, identities, count = {}, {}, 0
    for index, member in pairs(members) do
        if not boundedCount(index, #members) or index == 0 or not public(member, "table")
            or not boundedCount(member.id, 2147483647) or member.id == 0 or byID[member.id]
            or not boundedCount(member.itemID, 2147483647) or member.itemID == 0
            or not boundedCount(member.quantity, 10000) or member.quantity == 0
            or not public(member.variant, "string") or tonumber(member.variant:match("^item:(%d+)")) ~= member.itemID
            or not public(member.identity, "string") or member.identity == "" or identities[member.identity] then return end
        byID[member.id], identities[member.identity], count = member, true, count + 1
    end
    local child = byID[shipment.id]
    if count ~= #members or not child or child.itemID ~= shipment.itemID or child.quantity ~= shipment.quantity
        or child.variant ~= shipment.variant or child.identity ~= shipment.identity then return end
    return byID
end

local function attachments()
    if not GetSendMailItemLink or not GetSendMailItem then return end
    local result = {}
    local limit = ATTACHMENTS_MAX_SEND or 12
    if not boundedCount(limit, 32) or limit == 0 then return end
    for slot = 1, limit do
        local name, itemID, _, count = GetSendMailItem(slot)
        if (HasSendMailItem and HasSendMailItem(slot)) or public(name, "string") then
            local variant = variantKey(GetSendMailItemLink(slot))
            local linkItemID = variant and tonumber(variant:match("^item:(%d+)"))
            if not linkItemID or not boundedCount(count, 10000) or count == 0
                or masked(itemID) or itemID ~= nil and public(itemID, "number") ~= linkItemID then return end
            result[#result + 1] = attachmentKey(variant, count)
        end
    end
    table.sort(result)
    return result
end

local function noMoney()
    return GetSendMailMoney and GetSendMailCOD
        and public(GetSendMailMoney(), "number") == 0 and public(GetSendMailCOD(), "number") == 0
        and (not SendMailMoney or MoneyInputFrame_GetCopper
            and public(MoneyInputFrame_GetCopper(SendMailMoney), "number") == 0)
end

local function draftBody()
    local edit = SendMailBodyEditBox or MailEditBox
    local read = edit and (edit.GetInputText or edit.GetText)
    if read then return public(read(edit), "string") end
end

local function report(record, kind, fields)
    fields.kind, fields.confirmed, fields.reference = kind, true, record.shipment.reference
    if record.before then fields.before = record.before end
    return record.report(record.shipment.id, fields)
end

local function matchesDraftHeader(record)
    return not InCombatLockdown() and not (CursorHasItem and CursorHasItem())
        and visible(SendMailFrame) and noMoney() and SendMailNameEditBox and SendMailSubjectEditBox
        and sameName(SendMailNameEditBox:GetText(), record.shipment.recipientName, record.shipment)
        and public(SendMailSubjectEditBox:GetText(), "string") == record.subject and draftBody() == ""
end

function Owner.IsManagedOutgoingDraft()
    return draft ~= nil and visible(SendMailFrame) and SendMailSubjectEditBox ~= nil
        and public(SendMailSubjectEditBox:GetText(), "string") == draft.subject
end

local function accountDraftBusy()
    local account = Flux.AccountInventory
    return account and account.HasOutgoingBagMarks and account.HasOutgoingBagMarks()
end

local function matchesAttachments(expected)
    local current = attachments()
    if not current or #current ~= #expected then return false end
    for index, variant in ipairs(expected) do if current[index] ~= variant then return false end end
    return true
end

local function matchesSendDraft()
    return draft and not draft.preparing and matchesDraftHeader(draft) and matchesAttachments(draft.expected)
end

local function walkNativeCarried(itemID, visit, origins)
    local itemIDs = type(itemID) == "table" and itemID
    local inv = Flux.Inventory
    local bags = inv and inv.Containers
    local getSlots = C_Container and C_Container.GetContainerNumSlots or GetContainerNumSlots
    local getItemID = C_Container and C_Container.GetContainerItemID or GetContainerItemID
    if not (bags and bags.GetCarriedBagIDs and type(getSlots) == "function"
        and type(getItemID) == "function") then return end
    local ids = public(bags.GetCarriedBagIDs(), "table")
    if not ids or #ids == 0 then return false end

    local sawBackpack = false
    local checkedOrigins = origins and {}
    for _, bag in ipairs(ids) do
        if not public(bag, "number") then return false end
        local counted, slots = pcall(getSlots, bag)
        if not counted or not boundedCount(slots, 512) then return false end
        if bag == (_G.BACKPACK_CONTAINER or 0) and slots > 0 then sawBackpack = true end
        if origins and origins[bag] then
            if origins[bag] > slots then return false end
            checkedOrigins[bag] = true
        end
        for slot = 1, slots do
            local read, nativeID = pcall(getItemID, bag, slot)
            if not read or masked(nativeID) or (nativeID ~= nil and not public(nativeID, "number")) then return false end
            if (nativeID == itemID or itemIDs and itemIDs[nativeID]) and not visit(bag, slot, nativeID) then return false end
        end
    end
    if origins then
        for bag in pairs(origins) do if not checkedOrigins[bag] then return false end end
    end
    return sawBackpack
end

local overlayCostEvents, overlayCost

local function captureDisenchantStock(attempt)
    local count, found = 0, false
    local complete = walkNativeCarried(attempt.itemID, function(bag, slot)
        local info = public(Flux.Container.GetItemInfo(bag, slot), "table")
        if not info or public(info.itemID, "number") ~= attempt.itemID then return false end
        local identity = attempt.ledger.GetIdentity(public(info.hyperlink, "string"))
        local guid = slotGUID(bag, slot)
        if not identity or not guid or guid == "" then return false end
        if guid == attempt.itemGUID then
            if found or identity ~= attempt.identity or public(info.stackCount, "number") ~= 1 then return false end
            if not attempt.before and (bag ~= attempt.bag or slot ~= attempt.slot) then return false end
            found = true
        end
        if identity ~= attempt.identity then return true end
        local quantity = public(info.stackCount, "number")
        if not boundedCount(quantity, 10000) or quantity == 0 then return false end
        count = count + quantity
        return true
    end)
    if complete then return count, found end
end

local function clearOverlayCost()
    overlayCost = nil
    overlayCostEvents:UnregisterAllEvents()
end

local function settleOverlayCost(attempt)
    if overlayCost ~= attempt or not attempt.succeeded then return end
    if InCombatLockdown() or attempt.owner ~= attempt.ledger.GetCurrentOwner() then
        clearOverlayCost()
        return
    end
    local count, found = captureDisenchantStock(attempt)
    if count == nil or found and count == attempt.before then return end
    clearOverlayCost()
    if not found and count == attempt.before - 1 then
        -- Use the same receipt key as the personal professions observer.
        attempt.ledger.RecordDisposition({id = "salvage:" .. attempt.owner .. ":" .. attempt.castGUID,
            owner = attempt.owner, identity = attempt.identity, quantity = 1, at = GetServerTime(),
            confirmed = true, source = "salvage"})
    end
end

local function overlayCostEvent(_, event, unit, first, second, third)
    local attempt = overlayCost
    if not attempt then return end
    if event == "BAG_UPDATE_DELAYED" then return settleOverlayCost(attempt) end
    if event == "PLAYER_REGEN_DISABLED" or event == "PLAYER_ENTERING_WORLD" then return clearOverlayCost() end
    if public(unit, "string") ~= "player" then return end
    if event == "UNIT_SPELLCAST_SENT" then
        local guid = public(second, "string")
        if not attempt.castGUID and guid and guid ~= "" and public(third, "number") == 13262 then
            attempt.castGUID = guid
        end
    elseif attempt.castGUID and public(first, "string") == attempt.castGUID and public(second, "number") == 13262 then
        if event == "UNIT_SPELLCAST_SUCCEEDED" then
            if attempt.succeeded then return end
            attempt.succeeded = true
            overlayCostEvents:RegisterEvent("BAG_UPDATE_DELAYED")
            C_Timer.After(0, function() settleOverlayCost(attempt) end)
        elseif not attempt.succeeded then
            clearOverlayCost()
        end
    end
end

function Owner.BeginOverlayDisenchantCost(bag, slot)
    local costs, container = Flux.AcquisitionCosts, Flux.Container
    if overlayCost or not (costs and container and C_Timer and C_Timer.After and GetServerTime
        and Salvage.IsCarriedBag(bag)) or InCombatLockdown() then return end
    local info = public(container.GetItemInfo(bag, slot), "table")
    if not info or public(info.isLocked, "boolean") ~= false or public(info.stackCount, "number") ~= 1 then return end
    local itemID, guid = public(info.itemID, "number"), slotGUID(bag, slot)
    local identity = costs.GetIdentity(public(info.hyperlink, "string"))
    local owner = costs.GetCurrentOwner()
    if not itemID or not guid or guid == "" or not identity or not owner then return end
    local attempt = {ledger = costs, owner = owner, bag = bag, slot = slot, itemID = itemID, itemGUID = guid,
        identity = identity}
    local count, found = captureDisenchantStock(attempt)
    if not found then return end
    attempt.before = count
    if not overlayCostEvents then
        overlayCostEvents = CreateFrame("Frame")
        overlayCostEvents:SetScript("OnEvent", overlayCostEvent)
    end
    overlayCost = attempt
    for _, event in ipairs({"UNIT_SPELLCAST_SENT", "UNIT_SPELLCAST_SUCCEEDED", "UNIT_SPELLCAST_FAILED",
        "UNIT_SPELLCAST_FAILED_QUIET", "UNIT_SPELLCAST_INTERRUPTED", "PLAYER_REGEN_DISABLED", "PLAYER_ENTERING_WORLD"}) do
        if not (overlayCostEvents.RegisterUnitEvent and event:find("^UNIT_SPELLCAST_")
            and overlayCostEvents:RegisterUnitEvent(event, "player")) then
            overlayCostEvents:RegisterEvent(event)
        end
    end
    C_Timer.After(5, function() if overlayCost == attempt then clearOverlayCost() end end)
end

function Owner.EndOverlayDisenchantClick()
    -- SENT is synchronous. Bind only the native cast emitted by this secure click.
    if overlayCost and not overlayCost.castGUID then clearOverlayCost() end
end

-- A bank withdrawal or split can reach native slots before the inventory provider.
function Owner.GetNetworkMaterialStacks(itemID)
    if not boundedCount(itemID, 2147483647) or itemID == 0
        or InCombatLockdown and InCombatLockdown() then return end
    local items, identities = {}, {}
    local complete = walkNativeCarried(itemID, function(bag, slot)
        local item = Owner.LiveItem(bag, slot)
        if not item or item.itemID ~= itemID or not boundedCount(item.count, 10000)
            or item.count == 0 or not item.variantKey or item.guid and identities[item.guid] then return false end
        items[#items + 1] = item
        if item.guid then identities[item.guid] = true end
        return true
    end)
    if complete then return items end
end

local function verifyNetworkSource(record)
    local shipment = record.shipment
    if shipment.kind ~= "material" or not isNetworkReference(shipment.reference) then return end
    local container = Flux.Container
    if not (container and container.GetItemInfo and ItemLocation and ItemLocation.CreateFromBagAndSlot
        and C_Item and C_Item.GetItemGUID) then return end

    local itemIDs, members, origins, retained = {}, {}, {}, {}
    for _, member in ipairs(shipment.attachments or {shipment}) do
        local origin = record.origin
        if shipment.attachments then origin = record.origins[member.id] end
        if not origin then return false end
        itemIDs[member.itemID] = true
        members[member.identity] = {member = member, origin = origin}
        origins[origin.bag] = math.max(origins[origin.bag] or 0, origin.slot)
    end

    -- Prove all native attachments with one fresh walk of the carried slots.
    return walkNativeCarried(itemIDs, function(bag, slot, itemID)
        local identified, guid = pcall(slotGUID, bag, slot)
        if not identified or not guid then return false end
        local entry = members[guid]
        if not entry then return true end
        local member, origin = entry.member, entry.origin
        if retained[guid] or itemID ~= member.itemID or bag ~= origin.bag or slot ~= origin.slot then return false end
        local live = public(container.GetItemInfo(bag, slot), "table")
        if not live or public(live.itemID, "number") ~= member.itemID
            or public(live.isLocked, "boolean") ~= true
            or public(live.stackCount, "number") ~= member.quantity
            or variantKey(live.hyperlink) ~= member.variant then return false end
        retained[guid] = true
        return true
    end, origins)
end

function Owner.GetMaterialBatchReceiptCounts(attachments)
    local container = Flux.Container
    if not container or type(container.GetItemInfo) ~= "function"
        or not public(attachments, "table") or #attachments == 0 then return end

    local amounts = {}
    for _, attachment in ipairs(attachments) do
        if not public(attachment, "table") then return end
        local id, variant = attachment.itemID, attachment.variant
        if not boundedCount(id, 2147483647) or id == 0 or not public(variant, "string")
            or tonumber(variant:match("^item:(%d+)")) ~= id then return end
        local counts = amounts[id] or {all = 0, variants = {}}
        counts.variants[variant], amounts[id] = 0, counts
    end
    local complete = walkNativeCarried(amounts, function(bag, slot, id)
        local read, live = pcall(container.GetItemInfo, bag, slot)
        if not read or not public(live, "table") or public(live.itemID, "number") ~= id then return false end
        local count = live.stackCount
        local variant = variantKey(live.hyperlink)
        if not boundedCount(count, 10000) or count == 0 or not variant
            or tonumber(variant:match("^item:(%d+)")) ~= id then return false end
        local counts = amounts[id]
        counts.all = counts.all + count
        if counts.variants[variant] then counts.variants[variant] = counts.variants[variant] + count end
        return true
    end)
    if complete then return amounts end
end

function Owner.GetMaterialReceiptCounts(itemID, variant)
    local amounts = Owner.GetMaterialBatchReceiptCounts({{itemID = itemID, variant = variant}})
    local counts = amounts and amounts[itemID]
    if counts then return counts.all, counts.variants[variant] end
end

local function captureVerifiedSend(postage)
    local verified = verifyNetworkSource(draft)
    if verified == false then return end
    if verified == nil then
        local snapshot = Owner.Snapshot()
        if not snapshot then return end
        for _, item in ipairs(snapshot.items) do if draft.identities[item.guid] then return end end
    end
    return { record = draft, postage = postage }
end

local function verifySend()
    if sending and sending.direct then return end
    sending = nil
    if mailBusy() or not matchesSendDraft() then return end
    sending = captureVerifiedSend(GetSendMailPrice and GetSendMailPrice())
end

local function findInbox(shipment, sender, expectReturned, expectedSubject)
    expectedSubject = expectedSubject or shipment.reference
    if not visible(MailFrame) or not GetInboxNumItems or not GetInboxHeaderInfo then return nil, "mail-unavailable" end
    local count, total = GetInboxNumItems()
    if not boundedCount(count, INBOX_LIMIT) then return nil, "mail-inbox-unverified" end
    local result, attachmentCount, daysRemaining
    for index = 1, count do
        local _, _, name, subject, money, cod, days, itemCount, _, returned, _, _, gm = GetInboxHeaderInfo(index)
        if public(subject, "string") == expectedSubject and sameName(name, sender, shipment) then
            if result then return nil, "mail-inbox-ambiguous" end
            if public(money, "number") ~= 0 or public(cod, "number") ~= 0
                or masked(gm) or masked(returned) or gm or (not not returned) ~= (expectReturned == true) then
                return nil, "mail-inbox-unverified"
            end
            result, attachmentCount, daysRemaining = index, itemCount, public(days, "number")
        end
    end
    if result then return result, nil, attachmentCount, daysRemaining end
    if boundedCount(total, INBOX_LIMIT) and total == count then return nil, "mail-not-found" end
    return nil, "mail-inbox-unverified"
end

local function inboxItems(row, count, allowStacks)
    local limit = ATTACHMENTS_MAX_RECEIVE or 16
    if not boundedCount(limit, 32) or limit == 0 then return end
    local items, quantities = {}, {}
    for slot = 1, limit do
        local name, itemID, _, quantity, _, _, isCurrency = GetInboxItem(row, slot)
        if (HasInboxItem and HasInboxItem(row, slot)) or public(name, "string") then
            local variant = variantKey(GetInboxItemLink(row, slot))
            if not variant or not boundedCount(quantity, 10000) or quantity == 0 or (not allowStacks and quantity ~= 1)
                or masked(isCurrency) or isCurrency
                or public(itemID, "number") ~= tonumber(variant:match("^item:(%d+)")) then return end
            items[#items + 1] = { slot = slot, itemID = itemID, variant = variant, quantity = quantity }
            quantities[variant] = (quantities[variant] or 0) + 1
        end
    end
    if (count == nil and #items == 0) or (boundedCount(count, limit) and count == #items) then
        return items, quantities
    end
end

function Owner.ObserveEquipmentShipment(shipment, correspondent, marks, returned)
    if shipment.kind == "material" or not GetInboxItem or not GetInboxItemLink or mailBusy()
        or collecting or draft or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive()) then
        return nil, "mail-unavailable"
    end
    local row, reason, count, daysRemaining = findInbox(shipment, correspondent, returned)
    if not row then return nil, reason end
    local items, quantities = inboxItems(row, count)
    if not items or #items ~= #marks or #marks == 0 then return nil, "mail-allocation-unverified" end
    for _, mark in ipairs(marks) do
        local available = mark.variant and quantities[mark.variant]
        if not available or available < 1 then return nil, "mail-allocation-unverified" end
        quantities[mark.variant] = available - 1
    end
    return { kind = returned and "returned" or "inbox", confirmed = true, reference = shipment.reference,
        sender = returned and shipment.recipient or shipment.sender, attachmentCount = #items,
        exactEnvelope = true, daysRemaining = daysRemaining }
end

function Owner.ObserveReturnedShipment(shipment, correspondent, marks)
    local observed, reason = Owner.ObserveEquipmentShipment(shipment, correspondent, marks, true)
    return observed, reason == "mail-allocation-unverified" and "mail-return-unverified" or reason
end

local function stackQuantities(items)
    local counts = {}
    for _, item in ipairs(items) do
        local key = attachmentKey(item.variant, item.quantity)
        counts[key] = (counts[key] or 0) + 1
    end
    return counts
end

local function materialInboxItem(shipment, items, quantities, slot)
    if not items then return end
    if shipment.attachments ~= nil then
        if not materialManifest(shipment) or #items ~= #shipment.attachments then return end
        quantities = stackQuantities(items)
        local remaining = {}
        for key, count in pairs(quantities) do remaining[key] = count end
        for _, member in ipairs(shipment.attachments) do
            local key = attachmentKey(member.variant, member.quantity)
            if not remaining[key] or remaining[key] == 0 then return end
            remaining[key] = remaining[key] - 1
        end
    elseif #items ~= 1 then return end
    for _, item in ipairs(items) do
        if (not slot or item.slot == slot) and item.itemID == shipment.itemID
            and item.variant == shipment.variant and item.quantity == shipment.quantity then
            return item, quantities
        end
    end
end

function Owner.ObserveMaterialShipment(shipment, correspondent, returned)
    if shipment.kind ~= "material" or not GetInboxItem or not GetInboxItemLink or mailBusy()
        or collecting or draft or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive()) then
        return nil, "mail-unavailable"
    end
    local subject, storageSubject = shipmentSubject(shipment)
    if not subject then return nil, "mail-allocation-unverified" end
    local row, reason, count, daysRemaining = findInbox(shipment, correspondent, returned, subject)
    if not row then return nil, reason end
    local items = inboxItems(row, count, true)
    local item = materialInboxItem(shipment, items)
    if not item then return nil, "mail-allocation-unverified" end
    return { kind = returned and "returned" or "inbox", confirmed = true, reference = shipment.reference,
        sender = returned and shipment.recipient or shipment.sender, attachmentCount = #items, exactEnvelope = true,
        itemID = item.itemID, variant = item.variant, quantity = item.quantity, daysRemaining = daysRemaining,
        storageSubject = storageSubject }
end

local function emptySendDraft()
    if InCombatLockdown() or not visible(SendMailFrame) or mailBusy() or (CursorHasItem and CursorHasItem())
        or draft or collecting or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive())
        or not SendMailNameEditBox or not SendMailSubjectEditBox
        or public(SendMailNameEditBox:GetText(), "string") ~= ""
        or public(SendMailSubjectEditBox:GetText(), "string") ~= ""
        or draftBody() ~= "" or not noMoney() then
        return false
    end
    local current = attachments()
    return current and #current == 0
end

function Owner.ObserveUnsentMaterialShipment(shipment)
    if shipment.kind ~= "material" or shipment.state ~= "uncertain" or shipment.sentAt or shipment.dispatchedObservedAt
        or not emptySendDraft() then return nil, "mail-draft-unresolved" end
    if shipment.attachments ~= nil and not materialManifest(shipment) then return nil, "mail-draft-unresolved" end
    local snapshot = Owner.Snapshot()
    local originals = {}
    for _, item in ipairs(snapshot and snapshot.items or {}) do
        if item.guid and not item.locked then originals[item.guid] = item end
    end
    for _, member in ipairs(shipment.attachments or {shipment}) do
        local item = originals[member.identity]
        if not item or item.itemID ~= member.itemID or item.count ~= member.quantity
            or item.variantKey ~= member.variant then return nil, "mail-draft-unresolved" end
    end
    return { kind = "failed", confirmed = true, reference = shipment.reference, identity = shipment.identity,
        itemID = shipment.itemID, quantity = shipment.quantity, variant = shipment.variant, originalStackCarried = true }
end

local function splitCursorEmpty()
    if not GetCursorInfo or not ClearCursor then return false, "mail-unavailable" end
    local cursor = GetCursorInfo()
    local isTargeting = C_Spell and C_Spell.IsSpellTargeting or SpellIsTargeting
    local targeting = isTargeting and isTargeting()
    if masked(cursor) or cursor ~= nil or masked(targeting) or targeting then return false, "mail-busy" end
    return true
end

function Owner.CanPrepareNetworkMaterialInBags()
    local inv, mover = Flux.Inventory, _G.FluxItemMover
    if InCombatLockdown() or not reliable(inv) or visible(MailFrame)
        or (inv.IsMailboxOpen and inv.IsMailboxOpen()) then
        return false, "mail-unavailable"
    end
    if draft or sending or collecting or mailBusy()
        or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive())
        or (mover and mover.HasInFlightAction and mover.HasInFlightAction())
        or (inv.IsBankOpen and inv.IsBankOpen()) or (inv.IsMerchantOpen and inv.IsMerchantOpen())
        or visible(BankFrame) or visible(MerchantFrame) or visible(TradeFrame)
        or visible(GuildBankFrame) or visible(VoidStorageFrame)
        or visible(AuctionHouseFrame) or visible(AuctionFrame) then
        return false, "mail-busy"
    end
    return splitCursorEmpty()
end

-- Split into a separate carried slot so the normal attachment can use the
-- new GUID after inventory settles.
function Owner.SplitNetworkMaterial(item, quantity, authorizeMaterial, prepareInBags)
    if prepareInBags == true then
        local ready, reason = Owner.CanPrepareNetworkMaterialInBags()
        if not ready then return false, reason end
        if type(authorizeMaterial) ~= "function" then return false, "mail-no-exact-stack" end
    else
        if not visible(MailFrame) or not visible(SendMailFrame) or InCombatLockdown() then
            return false, "mail-unavailable"
        end
        if draft or sending or collecting or not emptySendDraft() then return false, "mail-busy" end
        local empty, reason = splitCursorEmpty()
        if not empty then return false, reason end
    end

    local inv, container, mover = Flux.Inventory, Flux.Container, _G.FluxItemMover
    local bags = inv and inv.Containers
    local getID = C_Container and C_Container.GetContainerItemID or GetContainerItemID
    if mover and mover.HasInFlightAction and mover.HasInFlightAction() then return false, "mail-busy" end
    if not (reliable(inv) and bags and bags.GetCarriedBagIDs and container and container.SplitItem
        and container.PickupItem and container.GetNumFreeSlots and mover and mover.FindFirstEmptyBagSlot and getID) then
        return false, "mail-unavailable"
    end
    if not public(item, "table") or not boundedCount(quantity, 10000) or quantity <= 0
        or not public(item.bag, "number") or not boundedCount(item.slot, 512) or item.slot <= 0 then
        return false, "mail-no-exact-stack"
    end
    local guid = public(item.guid, "string") or public(item.identity, "string")
    local before = Owner.LiveItem(item.bag, item.slot)
    if not before or not guid or before.guid ~= guid or before.itemID ~= public(item.itemID, "number")
        or not before.variantKey or before.variantKey ~= public(item.variantKey, "string")
        or not boundedCount(before.count, 10000) or before.count ~= public(item.count, "number")
        or before.count <= quantity or before.transfer ~= "mailable" or before.locked then
        return false, "mail-no-exact-stack"
    end
    if before.protected and not (before.gearProtected == false and before.craftProtected == true) then
        return false, "mail-no-exact-stack"
    end
    if (prepareInBags == true or before.protected)
        and (type(authorizeMaterial) ~= "function" or authorizeMaterial(before) ~= true) then
        return false, "mail-no-exact-stack"
    end

    local destinationBags = {before.bag}
    for _, bag in ipairs(bags.GetCarriedBagIDs()) do
        if bag ~= before.bag then
            local free, family = container.GetNumFreeSlots(bag)
            if public(free, "number") and free > 0
                and (bag == (_G.BACKPACK_CONTAINER or 0) or public(family, "number") == 0) then
                destinationBags[#destinationBags + 1] = bag
            end
        end
    end
    local bag, slot = mover.FindFirstEmptyBagSlot(destinationBags)
    if not public(bag, "number") or not boundedCount(slot, 512) or slot <= 0 or not bags.IsCarriedBag(bag) then
        return false, "mail-no-exact-stack"
    end
    local function destinationIsEmpty()
        local itemID = getID(bag, slot)
        return not masked(itemID) and (itemID == nil or itemID == 0)
    end
    if not destinationIsEmpty() then return false, "mail-no-exact-stack" end

    container.SplitItem(before.bag, before.slot, quantity)
    local kind, cursorID, cursorLink = GetCursorInfo()
    if public(kind, "string") ~= "item" then return false, "mail-split-unverified" end
    local nativeID = public(cursorID, "number")
    if not nativeID or masked(cursorLink) then
        ClearCursor()
        return false, "mail-split-unverified"
    end
    if nativeID ~= before.itemID or cursorLink ~= nil and variantKey(cursorLink) ~= before.variantKey
        or not destinationIsEmpty() then
        ClearCursor()
        return false, "mail-no-exact-stack"
    end
    container.PickupItem(bag, slot)
    local remainingCursor = GetCursorInfo()
    if masked(remainingCursor) or remainingCursor ~= nil then
        ClearCursor()
        return false, "mail-no-exact-stack"
    end
    return true, nil, {
        bag = bag, slot = slot, itemID = before.itemID, variantKey = before.variantKey, quantity = quantity,
        sourceBag = before.bag, sourceSlot = before.slot, sourceIdentity = guid, sourceCount = before.count,
    }
end

function Owner.ObserveUnsentEquipmentShipment(shipment, marks)
    if shipment.kind == "material" or shipment.state ~= "uncertain" or shipment.sentAt or shipment.dispatchedObservedAt
        or not shipment.staged or #marks == 0 or #marks ~= #shipment.staged or not emptySendDraft() then
        return nil, "mail-draft-unresolved"
    end
    local snapshot = Owner.Snapshot()
    if not snapshot then return nil, "mail-draft-unresolved" end
    local carried = {}
    for _, item in ipairs(snapshot.items) do if item.guid then carried[item.guid] = item end end
    for _, mark in ipairs(marks) do
        local item = mark.identity and carried[mark.identity]
        if not item or item.itemID ~= mark.itemID or item.variantKey ~= mark.variant or item.count ~= 1 or item.locked then
            return nil, "mail-draft-unresolved"
        end
        carried[mark.identity] = nil
    end
    return { kind = "failed", confirmed = true, reference = shipment.reference, attachmentCount = #marks,
        originalDraftCarried = true }
end

local function inboxSettled(current)
    local row, reason, count = findInbox(current.shipment, current.sender, current.returned)
    if not row then return reason == "mail-not-found" and current.count == 1 and current.sawInboxUpdate end
    local items, quantities = inboxItems(row, count, current.shipment.kind == "material")
    if not items or #items ~= current.count - 1 then return false end
    if current.shipment.attachments then quantities = stackQuantities(items) end
    for variant, quantity in pairs(current.expected) do
        if (quantities[variant] or 0) ~= quantity then return false end
        quantities[variant] = nil
    end
    return not next(quantities)
end

local function removedBatchAttachments(current)
    if not current.sawInboxUpdate then return end
    local row, reason, count = findInbox(current.shipment, current.sender, current.returned)
    if not row and reason ~= "mail-not-found" then return end
    local items = row and inboxItems(row, count, true) or not row and {}
    if not items then return end
    local remaining = stackQuantities(items)
    for key, quantity in pairs(remaining) do
        if quantity > (current.expected[key] or 0) then return end
    end

    local removed = {}
    for key, quantity in pairs(current.expected) do removed[key] = quantity - (remaining[key] or 0) end
    local ids = {}
    for _, attachment in ipairs(current.shipment.attachments) do
        local key = attachmentKey(attachment.variant, attachment.quantity)
        if removed[key] > 0 then
            ids[#ids + 1] = attachment.id
            removed[key] = removed[key] - 1
        end
    end
    if #ids > 0 then return ids end
end

local function finishCollection(current)
    if collecting ~= current then return end
    collecting = nil
    if scopedBagUpdates then mailEvents:UnregisterEvent("BAG_UPDATE_DELAYED") end
    if Mail.NotifyRestockTargetsChanged then Mail.NotifyRestockTargetsChanged() end
end

local function abandonCollection(current)
    report(current, current.batch and "batch-uncertain" or "uncertain", { reason = "mail-receipt-unverified" })
    finishCollection(current)
end

local function verifyCollect(current)
    if collecting ~= current or current.dispatching or not current.acknowledged and not current.network or mailBusy() then return end
    if current.batch then
        if not current.acknowledged then return end
        local ids = current.closed and current.removedIDs or removedBatchAttachments(current)
        if not ids then return end
        current.removedIDs, current.inboxRemoved = ids, true
        local kind = current.returned and "batch-return-collected" or "batch-collected"
        local sender = current.returned and current.shipment.recipient or current.shipment.sender
        if report(current, kind, { sender = sender, collectedIDs = ids }) then
            finishCollection(current)
        end
        return
    end
    if not current.inboxRemoved then
        if not inboxSettled(current) then return end
        -- Keep only a positively observed change to the exact open inbox
        -- envelope. Closing the mailbox itself is never removal evidence.
        if current.network then current.inboxRemoved = true end
    end
    if not current.acknowledged then return end
    local builtin = current.network and not current.shipment.attachments and not current.returned and inventoryMail()
    if builtin and builtin.ForgetTrackedDelivery then
        builtin.ForgetTrackedDelivery(current.shipment.reference, current.sender)
    end
    if report(current, current.returned and "return-collected" or "collected", {
        sender = current.returned and current.shipment.recipient or current.shipment.sender, markID = current.markID,
        itemID = current.itemID, quantity = current.quantity,
    }) then
        finishCollection(current)
    end
end

local function deferCollectionCheck(current)
    if collecting ~= current or not current.network or current.checkQueued
        or not (C_Timer and C_Timer.After) then return end
    current.checkQueued = true
    C_Timer.After(0, function()
        current.checkQueued = nil
        verifyCollect(current)
    end)
end

local function restoreSendButton(attempt)
    if visible(SendMailFrame) and _G.SendMailMailButton == attempt.button then
        pcall(attempt.button.Enable, attempt.button)
    end
end

local function abandonVerifiedSend(attempt)
    if sending ~= attempt then return end
    report(attempt.record, "uncertain", { reason = "mail-send-unverified" })
    draft, sending = nil, nil
    if attempt.direct then restoreSendButton(attempt) end
end

local function rejectVerifiedSend(attempt)
    local record = draft
    if not record or not attempt or attempt.record ~= record then return end
    local shipment = record.shipment
    if not attempt.closed and shipment.kind == "material" and isNetworkReference(shipment.reference)
        and visible(MailFrame) and matchesSendDraft()
        and report(record, "send-rejected", {recipient = shipment.recipient, exactDraft = true,
            attachmentCount = #record.expected, itemID = shipment.itemID, quantity = shipment.quantity,
            reason = "mail-send-rejected"}) then
        attempt.rejected, record.sendRejected = true, true
        sending = nil
        if attempt.direct then restoreSendButton(attempt) end
        return true
    end
end

local function waitForClosedNetworkSend()
    local attempt = sending
    if not draft or not attempt or attempt.record ~= draft or draft.shipment.kind ~= "material"
        or not isNetworkReference(draft.shipment.reference)
        or not (C_Timer and C_Timer.After) then return false end
    if not attempt.closed then
        attempt.closed = true
        -- Direct sends already have a watchdog. A verified native click needs
        -- one when its mailbox closes before the server acknowledges the send.
        if not attempt.direct then
            C_Timer.After(MAIL_TIMEOUT, function() abandonVerifiedSend(attempt) end)
        end
    end
    return true
end

local function abandonPreparation(record)
    if draft ~= record then return end
    draft = nil
    report(record, "uncertain", {reason = "mail-draft-unresolved"})
end

local function queuePreparation(record, immediate)
    local step = record.preparing
    if not step or not (C_Timer and C_Timer.After) then return end
    if step.update and (not immediate or step.update.delay == 0) then return end
    local delay = immediate and 0 or PREPARE_RETRIES[step.retries + 1]
    if delay == nil then return end
    if not immediate then step.retries = step.retries + 1 end
    local update = {delay = delay}
    step.update = update
    C_Timer.After(delay, function()
        if draft ~= record or record.preparing ~= step or step.update ~= update then return end
        step.update = nil
        step.advance(record)
    end)
end

local function initMail()
    if mailEvents then return end
    mailEvents = CreateFrame("Frame")
    for _, event in ipairs({ "MAIL_SEND_SUCCESS", "MAIL_SUCCESS", "MAIL_FAILED", "MAIL_CLOSED", "MAIL_SHOW",
        "MAIL_INBOX_UPDATE", "MAIL_SEND_INFO_UPDATE" }) do
        mailEvents:RegisterEvent(event)
    end
    mailEvents:RegisterEvent("ADDON_ACTION_BLOCKED")
    mailEvents:RegisterEvent("ADDON_ACTION_FORBIDDEN")
    scopedBagUpdates = type(mailEvents.UnregisterEvent) == "function"
    if not scopedBagUpdates then mailEvents:RegisterEvent("BAG_UPDATE_DELAYED") end
    local sendButton = _G.SendMailMailButton
    if sendButton then sendButton:HookScript("PreClick", verifySend) end
    mailEvents:SetScript("OnEvent", function(_, event, itemID, actionName)
        if event == "ADDON_ACTION_BLOCKED" or event == "ADDON_ACTION_FORBIDDEN" then
            local attempt = sending
            local action = public(actionName, "string")
            local current = collecting
            if current and current.batch and current.dispatching
                and (action == "AutoLootMailItem" or action == "AutoLootMailItem()") then
                current.blocked = true
            end
            if attempt and attempt.direct and attempt.submitting and (action == "SendMail" or action == "SendMail()") then
                attempt.blocked = true
                if attempt.closed then
                    abandonVerifiedSend(attempt)
                else
                    sending = nil
                    restoreSendButton(attempt)
                end
            end
            return
        end
        if event == "MAIL_SEND_INFO_UPDATE" then
            if draft and draft.preparing then queuePreparation(draft, true) end
            return
        end
        if event == "MAIL_SEND_SUCCESS" and draft then
            -- A late acknowledgement cannot confirm a rejected attempt whose draft is still intact.
            if not sending and draft.sendRejected and matchesSendDraft() then return end
            local confirmed
            if sending and sending.record == draft then
                confirmed = draft.shipment
                report(draft, "sent", { recipient = confirmed.recipient, exactDraft = true,
                    attachmentCount = #draft.expected, postage = sending.postage,
                    itemID = confirmed.itemID, quantity = confirmed.quantity, storageSubject = draft.storageSubject })
            else
                report(draft, "uncertain", { reason = "mail-send-unverified" })
            end
            draft, sending = nil, nil
            local builtin = confirmed and confirmed.kind == "material" and not confirmed.attachments
                and not confirmed.storageSubject and isNetworkReference(confirmed.reference) and inventoryMail()
            if builtin and builtin.RecordTrackedDelivery then
                builtin.RecordTrackedDelivery(confirmed.recipientName, confirmed.itemID, confirmed.quantity, confirmed.reference)
            end
        elseif event == "MAIL_SHOW" then
            -- A new mailbox session may submit unrelated mail. Its success
            -- cannot acknowledge a verified send from a closed session.
            if sending and sending.closed then abandonVerifiedSend(sending) end
            if collecting and collecting.closed then abandonCollection(collecting) end
        elseif event == "MAIL_CLOSED" or event == "MAIL_FAILED" then
            local failedSend = event == "MAIL_FAILED" and sending and not public(itemID, "number")
            local rejected = failedSend and not masked(itemID) and itemID == nil and rejectVerifiedSend(sending)
            if draft and (event == "MAIL_CLOSED" and not waitForClosedNetworkSend() or failedSend and not rejected) then
                local attempt = sending
                report(draft, "uncertain", { reason = "mail-draft-unresolved" })
                draft, sending = nil, nil
                if attempt and attempt.direct then restoreSendButton(attempt) end
            end
            local current = collecting
            if current and event == "MAIL_CLOSED" and current.inboxRemoved then
                current.closed = true
                verifyCollect(current)
            elseif current and current.batch and event == "MAIL_FAILED" then
                -- The server can reject one attachment after taking another.
                -- Reconcile only the confirmed removals when the command settles.
                deferCollectionCheck(current)
            elseif current and (event == "MAIL_CLOSED" or not public(itemID, "number") or itemID == current.itemID) then
                abandonCollection(current)
            end
        elseif collecting then
            local current = collecting
            if event == "MAIL_SUCCESS" then
                if current.batch then
                    local id = public(itemID, "number")
                    if (id and not current.itemIDs[id]) or masked(itemID) or not id and itemID ~= nil then return end
                elseif public(itemID, "number") ~= current.itemID
                    and (not current.network or masked(itemID) or itemID ~= nil) then return end
                current.acknowledged = true
            end
            if event == "MAIL_INBOX_UPDATE" then current.sawInboxUpdate = true end
            verifyCollect(current)
            deferCollectionCheck(current)
        end
    end)
end

local function attachVerified(item, live, network)
    permittedAttachment = {bag = item.bag, slot = item.slot, guid = live.guid, network = network}
    local ok, attachedItem = pcall(Mail.AttachBagItem, item.bag, item.slot, true, permittedAttachment)
    permittedAttachment = nil
    return ok and attachedItem
end

local function advancePreparation(record)
    local step = record.preparing
    if draft ~= record or not step or step.advancing then return end
    step.advancing = true
    -- Wait for the native attachment to become readable. Some clients clear
    -- the cursor before the link and stack count are published.
    while draft == record and matchesDraftHeader(record) and not mailBusy()
        and matchesAttachments(step.expected) do
        local item = step.items[step.next]
        if not item then
            record.preparing = nil
            return true
        end
        local live = Owner.LiveItem(item.bag, item.slot)
        if not step.validate(live, item) or not attachVerified(item, live, true) then return false end
        step.attached[live.guid] = true
        step.expected[#step.expected + 1] = attachmentKey(live.variantKey, live.count)
        table.sort(step.expected)
        step.next, step.retries = step.next + 1, 0
    end
    step.advancing = nil
end

function Owner.PrepareShipment(shipment, items, onEvidence, authorizeMaterial)
    if accountDraftBusy() then return false, "mail-draft-occupied" end
    if InCombatLockdown() or mailBusy() or (CursorHasItem and CursorHasItem())
        or not visible(SendMailFrame) or not _G.SendMailMailButton or not noMoney()
        or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive())
        or not Mail.AttachBagItem or not Mail.FillDraft or #items == 0 or draft or collecting then
        return false, "mail-unavailable"
    end
    local existing = attachments()
    if not existing or #existing > 0 then return false, "mail-draft-occupied" end
    local material = shipment.kind == "material"
    local memberByID = material and materialManifest(shipment)
    if shipment.attachments ~= nil and (not memberByID or #items ~= #shipment.attachments)
        or material and not memberByID and #items ~= 1 then return false, "mail-allocation-unverified" end
    local attached = {}
    local function validate(live, item)
        local member = memberByID and memberByID[item.id] or not memberByID and material and shipment
        local quantity = member and member.quantity or 1
        if memberByID and not member or not boundedCount(quantity, 10000) or quantity == 0
            or not live or live.guid ~= item.identity or live.variantKey ~= item.variantKey or not live.variantKey
            or live.count ~= quantity or live.transfer ~= "mailable" then return false end
        if member then
            if live.itemID ~= member.itemID or live.variantKey ~= member.variant then return false end
            if memberByID then
                if live.guid ~= member.identity or live.locked ~= false or item.itemID ~= member.itemID
                    or item.quantity ~= quantity or live.protected ~= false and
                    not (live.gearProtected == false and live.craftProtected == true) then return false end
                return type(authorizeMaterial) == "function" and authorizeMaterial(live, item, attached) == true
            end
            if live.protected then
                return live.gearProtected == false and live.locked == false and live.craftProtected == true
                    and type(authorizeMaterial) == "function" and authorizeMaterial(live) == true
            end
            if isNetworkReference(shipment.reference) and type(authorizeMaterial) == "function"
                and authorizeMaterial(live) ~= true then return false end
        end
        return live.protected == false
    end

    local expected, identities, origins = {}, {}, {}
    for _, item in ipairs(items) do
        local live = Owner.LiveItem(item.bag, item.slot)
        if not validate(live, item) or identities[live.guid] then return false, "mail-allocation-unverified" end
        expected[#expected + 1], identities[live.guid] = attachmentKey(live.variantKey, live.count), true
        if memberByID then origins[item.id] = {bag = item.bag, slot = item.slot} end
    end
    local subject, storageSubject = shipmentSubject(shipment)
    if not subject then return false, "mail-draft-unresolved" end
    initMail()
    if not Mail.FillDraft(shipment.recipientName, subject, "") then return false, "mail-draft-occupied" end
    table.sort(expected)
    local first = items[1]
    local record = {shipment = shipment, subject = subject, storageSubject = storageSubject, expected = expected,
        identities = identities, report = onEvidence, origins = origins,
        origin = material and {bag = first.bag, slot = first.slot} or nil}
    if material and isNetworkReference(shipment.reference) and C_Timer and C_Timer.After then
        local function resume(current)
            local result = advancePreparation(current)
            if result == false or not matchesDraftHeader(current) then
                abandonPreparation(current)
            elseif result ~= true then
                queuePreparation(current)
            end
        end
        record.preparing = {items = items, validate = validate, attached = attached, expected = {}, next = 1,
            retries = 0, advance = resume}
        draft = record
        local ready = advancePreparation(record)
        if ready == false then
            draft = nil
            return nil, "mail-draft-unresolved"
        elseif not ready then
            queuePreparation(record)
            C_Timer.After(MAIL_TIMEOUT, function()
                if record.preparing then abandonPreparation(record) end
            end)
        end
    else
        for _, item in ipairs(items) do
            local live = Owner.LiveItem(item.bag, item.slot)
            if not validate(live, item) or not attachVerified(item, live, isNetworkReference(shipment.reference)) then
                return nil, "mail-draft-unresolved"
            end
            attached[live.guid] = true
        end
        if not matchesAttachments(expected) then return nil, "mail-draft-unresolved" end
        draft = record
    end
    return true
end

local networkShipmentFields = {"id", "reference", "sender", "senderName", "recipient", "recipientName",
    "itemID", "quantity", "variant", "identity"}

-- A verified draft can be submitted by the Network action or opt-in auto-send.
-- MAIL_SEND_SUCCESS acknowledges the dispatch.
function Owner.SendPreparedShipment(shipment)
    if accountDraftBusy() then return false, "mail-draft-occupied" end
    if not draft or sending or collecting or InCombatLockdown()
        or type(SendMail) ~= "function" or not (C_Timer and C_Timer.After) then return false, "mail-send-native" end
    local staged = draft.shipment
    local reference = type(shipment) == "table" and public(shipment.reference, "string")
    if not isNetworkReference(reference) or shipment.kind ~= "material"
        or staged.kind ~= "material" or shipment.state ~= "staged" then return false, "mail-draft-unresolved" end
    local subject = shipmentSubject(shipment)
    if not subject or subject ~= draft.subject then return false, "mail-draft-unresolved" end
    for _, field in ipairs(networkShipmentFields) do
        local value = shipment[field]
        if value == nil or masked(value) or value ~= staged[field] then return false, "mail-draft-unresolved" end
    end
    if not draft.identities[shipment.identity] then return false, "mail-draft-unresolved" end
    if shipment.attachments ~= nil or staged.attachments ~= nil then
        local requested = materialManifest(shipment)
        if not requested or not staged.attachments or #shipment.attachments ~= #staged.attachments then
            return false, "mail-draft-unresolved"
        end
        for _, member in ipairs(staged.attachments) do
            local candidate = requested[member.id]
            if not candidate or candidate.identity ~= member.identity or candidate.itemID ~= member.itemID
                or candidate.variant ~= member.variant or candidate.quantity ~= member.quantity then
                return false, "mail-draft-unresolved"
            end
        end
    end
    local button = _G.SendMailMailButton
    if not visible(MailFrame) or not visible(SendMailFrame) or not button or not button.IsEnabled
        or not button.Disable or not button.Enable
        or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive()) then return false, "mail-send-native" end
    if draft.preparing then
        local record = draft
        record.preparing.advance(record)
        if draft ~= record then return false, "mail-draft-unresolved" end
        if record.preparing then return false, "mail-send-waiting" end
    end
    if not matchesSendDraft() then return false, "mail-draft-unresolved" end

    local postage = GetSendMailPrice and public(GetSendMailPrice(), "number")
    local money = GetMoney and public(GetMoney(), "number")
    if not boundedCount(postage, 1000000000) or not boundedCount(money, 100000000000000) or postage > money then
        return false, "mail-send-native"
    end
    -- Attaching a stack or changing tabs can leave the native command pending.
    -- An exact intact draft may be retried once the client enables its Send button.
    if mailBusy() or not button:IsEnabled() then return false, "mail-send-waiting" end

    local attempt = captureVerifiedSend(postage)
    if not attempt then return false, "mail-send-waiting" end
    sending = attempt
    attempt.direct, attempt.submitting, attempt.button = true, true, button
    if not pcall(button.Disable, button) then
        sending = nil
        restoreSendButton(attempt)
        return false, "mail-send-native"
    end

    submittingNetwork = attempt
    local called, submitted = pcall(SendMail, staged.recipientName, subject, "")
    submittingNetwork, attempt.submitting = nil, nil
    if attempt.rejected then return false, "mail-send-rejected" end
    if attempt.blocked or called and submitted == false then
        if sending == attempt then
            if attempt.closed then
                abandonVerifiedSend(attempt)
            else
                sending = nil
                restoreSendButton(attempt)
            end
        end
        return false, "mail-send-native"
    end
    if not called then
        abandonVerifiedSend(attempt)
        return nil, "mail-send-unverified"
    end
    if sending == attempt then
        C_Timer.After(MAIL_TIMEOUT, function() abandonVerifiedSend(attempt) end)
    end
    return true
end

local function beginCollection(shipment, sender, markID, item, count, quantities, capture, onEvidence)
    initMail()
    local before = capture(shipment.id, markID)
    if not before then return end
    local key = shipment.attachments and attachmentKey(item.variant, item.quantity) or item.variant
    quantities[key] = quantities[key] - 1
    local current = { shipment = shipment, sender = sender, markID = markID, itemID = item.itemID,
        count = count, expected = quantities, returned = shipment.state == "returned", before = before,
        report = onEvidence, quantity = item.quantity,
        network = shipment.kind == "material" and isNetworkReference(shipment.reference) }
    collecting = current
    if scopedBagUpdates then mailEvents:RegisterEvent("BAG_UPDATE_DELAYED") end
    return current
end

local function watchCollection(current)
    if collecting ~= current then return end
    if current.network then
        -- Mail/bag events can precede the native command's pending flag.
        deferCollectionCheck(current)
        C_Timer.After(0.06, function() verifyCollect(current) end)
        C_Timer.After(0.15, function() verifyCollect(current) end)
    end
    C_Timer.After(0.5, function() verifyCollect(current) end)
    C_Timer.After(2, function() verifyCollect(current) end)
    C_Timer.After(MAIL_TIMEOUT, function()
        if collecting == current then abandonCollection(current) end
    end)
end

local function beginMaterialBatch(shipment, sender, expected, capture, onEvidence, dispatching)
    initMail()
    local before = capture(shipment.id)
    if not before then return end
    local current = {shipment = shipment, sender = sender, before = before, report = onEvidence,
        network = true, batch = true, expected = expected, itemIDs = {}, dispatching = dispatching,
        returned = shipment.state == "returned"}
    for _, attachment in ipairs(shipment.attachments) do current.itemIDs[attachment.itemID] = true end
    collecting = current
    if scopedBagUpdates then mailEvents:RegisterEvent("BAG_UPDATE_DELAYED") end
    if Mail.NotePickup then Mail.NotePickup() end
    return current
end

local nativeNetworkResolver, nativeMailHooks
local nativePickupButtons = setmetatable({}, { __mode = "k" })

local function canObserveNativePickup(button, down)
    return nativeNetworkResolver and down ~= true and not collecting and not draft and not InCombatLockdown()
        and not (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive())
        and not mailBusy() and not (OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil)
        and not (CursorHasItem and CursorHasItem()) and visible(MailFrame) and visible(button)
        and C_Timer and C_Timer.After and GetInboxHeaderInfo and GetInboxItem and GetInboxItemLink
end

local function observeNativePickup(row, slot)
    if not boundedCount(row, INBOX_LIMIT) or row == 0 then return end
    local _, _, _, reference, _, _, _, _, _, returned = GetInboxHeaderInfo(row)
    if not isNetworkReference(reference) or masked(returned) then return end
    local itemID, variant, quantity
    if slot then
        local _, id, _, size = GetInboxItem(row, slot)
        itemID, quantity = public(id, "number"), public(size, "number")
        variant = variantKey(GetInboxItemLink(row, slot))
        if not itemID or not quantity or not variant then return end
    end

    local ok, route = pcall(nativeNetworkResolver, reference, returned == true, itemID, variant, quantity)
    if not ok or type(route) ~= "table" or type(route.capture) ~= "function" or type(route.report) ~= "function" then return end
    local shipment = route.shipment
    if type(shipment) ~= "table" or shipment.kind ~= "material" or shipment.reference ~= reference
        or shipment.state ~= (returned and "returned" or "inbox") then return end
    local exactRow, _, count = findInbox(shipment, route.correspondent, returned == true)
    if exactRow ~= row or slot and InboxFrame.openMailID ~= row then return end
    local items, quantities = inboxItems(row, count, true)
    local item
    item, quantities = materialInboxItem(shipment, items, quantities, slot)
    if not item then return end

    -- Blizzard owns the actual click. Observe its exact tracked attachment.
    local current
    if shipment.attachments and not slot then
        if not route.batch or not (C_Mail and type(C_Mail.IsCommandPending) == "function") then return end
        current = beginMaterialBatch(shipment, route.correspondent, quantities, route.capture, route.report)
    else
        current = beginCollection(shipment, route.correspondent, shipment.id, item, #items, quantities,
            route.capture, route.report)
    end
    if current then watchCollection(current) end
end

local function observeNativeAttachment(button, _, down)
    if not visible(OpenMailFrame) or IsModifiedClick and IsModifiedClick()
        or not canObserveNativePickup(button, down) then return end
    local slot = button:GetID()
    if not boundedCount(slot, 32) or slot == 0 then return end
    observeNativePickup(InboxFrame and InboxFrame.openMailID, slot)
end

local function observeNativeInboxRow(button, _, down)
    -- This is the modifier checked by the native Inbox row's release click.
    if not visible(InboxFrame) or not IsModifiedClick("MAILAUTOLOOTTOGGLE")
        or not canObserveNativePickup(button, down) then return end
    observeNativePickup(button.index)
end

local function hookNativePickup(button, callback)
    if not button or type(button.HookScript) ~= "function" or nativePickupButtons[button] then return end
    local okay = pcall(button.HookScript, button, "PreClick", callback)
    if okay then nativePickupButtons[button] = true end
end

local function hookNativeMail(_, event, addon)
    if event == "ADDON_LOADED" and addon ~= "Blizzard_MailFrame" then return end
    local limit = ATTACHMENTS_MAX_RECEIVE or 16
    if OpenMailFrame and type(OpenMailAttachment_OnClick) == "function" and boundedCount(limit, 32) then
        local attachments = OpenMailFrame.OpenMailAttachments
        for index = 1, limit do
            local button = type(attachments) == "table" and attachments[index] or _G["OpenMailAttachmentButton" .. index]
            if button and type(button.GetID) == "function" then hookNativePickup(button, observeNativeAttachment) end
        end
    end
    local rows = INBOXITEMS_TO_DISPLAY or 7
    if type(InboxFrame_OnModifiedClick) == "function" and type(AutoLootMailItem) == "function"
        and type(IsModifiedClick) == "function" and boundedCount(rows, 32) then
        for index = 1, rows do hookNativePickup(_G["MailItem" .. index .. "Button"], observeNativeInboxRow) end
    end
end

function Owner.RegisterNativeNetworkMail(resolve)
    if type(resolve) ~= "function" then return false end
    nativeNetworkResolver = resolve
    if not nativeMailHooks then
        nativeMailHooks = CreateFrame("Frame")
        nativeMailHooks:RegisterEvent("MAIL_SHOW")
        nativeMailHooks:RegisterEvent("ADDON_LOADED")
        nativeMailHooks:SetScript("OnEvent", hookNativeMail)
    end
    hookNativeMail()
    return true
end

function Owner.CollectShipment(shipment, sender, mark, capture, onEvidence)
    if collecting or draft or InCombatLockdown() or not GetInboxItem or not GetInboxItemLink or not TakeInboxItem
        or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive())
        or mailBusy() or (OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil)
        or (CursorHasItem and CursorHasItem()) or not (C_Timer and C_Timer.After) then
        return false, "mail-unavailable"
    end
    local returned = shipment.state == "returned"
    local row, reason, count = findInbox(shipment, sender, returned)
    if not row then return false, reason end
    local material = shipment.kind == "material"
    local quantity = material and shipment.quantity or 1
    local items, quantities = inboxItems(row, count, material)
    if not items then return false, "mail-inbox-unverified" end
    local inventory = Flux.Inventory
    if not material and inventory and inventory.GetFirstFreeBagSlot and inventory.GetFirstFreeBagSlot() == nil then
        return false, "mail-bags-full"
    end
    local attachmentCount = #items
    if material then
        local selected
        selected, quantities = materialInboxItem(shipment, items, quantities)
        if not selected or mark.id ~= shipment.id then return false, "mail-allocation-unverified" end
        items = {selected}
    end
    for _, item in ipairs(items) do
        if item.itemID == mark.itemID and item.variant == mark.variant and item.quantity == quantity then
            local current = beginCollection(shipment, sender, mark.id, item, attachmentCount, quantities,
                capture, onEvidence)
            if not current then return false, "inventory-unavailable" end
            if Flux.Mail and Flux.Mail.NotePickup then Flux.Mail.NotePickup() end
            if not pcall(TakeInboxItem, row, item.slot) then
                report(current, "uncertain", { reason = "mail-receipt-unverified" })
                finishCollection(current)
                return nil, "mail-receipt-unverified"
            end
            watchCollection(current)
            return true
        end
    end
    return false, "mail-attachment-not-found"
end

-- One native request may collect the whole exact parcel. Keep the per-stack
-- path for clients or bag layouts that cannot safely issue a whole-mail request.
function Owner.CollectMaterialBatch(shipment, sender, capture, onEvidence)
    if batchCollectionRejected or collecting or draft or InCombatLockdown() or not (C_Mail and type(C_Mail.IsCommandPending) == "function"
        and type(AutoLootMailItem) == "function" and GetInboxItem and GetInboxItemLink and C_Timer and C_Timer.After)
        or (Owner.IsPurchaseCollectionActive and Owner.IsPurchaseCollectionActive()) or mailBusy()
        or (OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil) or (CursorHasItem and CursorHasItem())
        or not public(shipment, "table") or shipment.state ~= "inbox" or not materialManifest(shipment)
        or #shipment.attachments < 2 or type(capture) ~= "function" or type(onEvidence) ~= "function" then
        return false, "mail-batch-unavailable"
    end
    local freeSlots = Flux.Container and Flux.Container.GetTotalFreeBagSlots
    local free = freeSlots and freeSlots()
    if not boundedCount(free, 10000) or free < #shipment.attachments then return false, "mail-batch-unavailable" end
    local row, _, count = findInbox(shipment, sender, false)
    if not row then return false, "mail-batch-unavailable" end
    local items = inboxItems(row, count, true)
    local selected, expected = materialInboxItem(shipment, items)
    if not selected then return false, "mail-batch-unavailable" end

    local current = beginMaterialBatch(shipment, sender, expected, capture, onEvidence, true)
    if not current then return false, "mail-batch-unavailable" end
    local ok, result = pcall(AutoLootMailItem, row)
    current.dispatching = nil
    if ok and (result == false or current.blocked) and collecting == current
        and not current.acknowledged and not current.sawInboxUpdate and C_Mail.IsCommandPending() == false then
        local liveRow, _, remaining = findInbox(shipment, sender, false)
        local live = liveRow and inboxItems(liveRow, remaining, true)
        if materialInboxItem(shipment, live) then
            batchCollectionRejected = true
            finishCollection(current)
            return false, "mail-batch-unavailable"
        end
    end
    if not ok or result == false or current.blocked then
        if collecting == current then abandonCollection(current) end
        return nil, "mail-receipt-unverified"
    end
    verifyCollect(current)
    watchCollection(current)
    return true
end

function Owner.Snapshot()
    local inv = Flux.Inventory
    if not reliable(inv) or not inv.ForEachLocation or not inv.GetBagGeneration or not inv.GetSource then return end
    if not registered and inv.Register then
        inv.Register("FluxUI:DisenchantSource", sourceEpoch, { tier = "instant", sync = true })
        registered = true
    end
    local currentSource, currentEpoch = sourceEpoch()
    local generation = inv.GetBagGeneration()
    local nativeGear = nativeGearProtection()
    local items, slots, identities, coherent = {}, {}, {}, true
    inv.ForEachLocation(function(row)
        if not coherent then return end
        local item = Owner.LiveItem(row.bag, row.slot, nativeGear)
        local key = tostring(row.bag) .. ":" .. tostring(row.slot)
        if item and item.itemID == row.itemID and item.count == row.count
            and (not row.link or item.link == row.link) and not slots[key]
            and (not item.guid or not identities[item.guid]) then
            items[#items + 1] = item
            slots[key] = true
            if item.guid then identities[item.guid] = true end
        else
            coherent = false
        end
    end, { bags = true })
    if not coherent or generation ~= inv.GetBagGeneration() or currentSource ~= sourceEpoch() or currentEpoch ~= epoch
        or not reliable(inv) then return end
    return { items = items, reliable = true, source = currentSource, sourceGeneration = currentEpoch, generation = generation }
end

function Owner.IsStockpileOpen()
    local inv = Flux.Inventory
    local containers = inv and inv.Containers
    return inv and inv.IsBankLive and inv.IsBankLive() == true
        and inv.CanTakeFromBank and inv.CanTakeFromBank() == true
        and containers and containers.IsCharacterBankContainer and containers.IsBankReadable and containers.IsBankReadable() == true or false
end

function Owner.SnapshotStockpile(itemID)
    local inv, container, itemAPI = Flux.Inventory, Flux.Container, Flux.Item
    if not Owner.IsStockpileOpen() or not boundedCount(itemID, 2147483647) or itemID == 0
        or InCombatLockdown and InCombatLockdown() or not inv.GetSnapshotGeneration or not inv.GetCount
        or not container or not container.GetItemInfo or not itemAPI or not itemAPI.GetCount then return end
    local carried = Owner.Snapshot()
    if not carried then return end
    local bankOnly = { bags = false, bank = true, warband = false }
    local generation = inv.GetSnapshotGeneration("bank")
    if not boundedCount(generation, 1e12) or generation == 0 then return end
    local bank, slots, total, coherent = {}, {}, 0, true
    inv.ForEachLocation(function(row)
        if not coherent or row.itemID ~= itemID then return end
        local key = tostring(row.bag) .. ":" .. tostring(row.slot)
        local containers = inv.Containers
        if slots[key] or not containers.IsCharacterBankContainer(row.bag) then coherent = false; return end
        local live = container.GetItemInfo(row.bag, row.slot)
        local variant = live and variantKey(live.hyperlink)
        if not live or public(live.itemID, "number") ~= itemID or public(live.stackCount, "number") ~= row.count
            or not boundedCount(row.count, 100000) or row.count == 0 or not variant
            or row.link and variantKey(row.link) ~= variant then coherent = false; return end
        local ok, guid = pcall(slotGUID, row.bag, row.slot)
        bank[#bank + 1] = { itemID = itemID, bag = row.bag, slot = row.slot, count = row.count,
            variantKey = variant, guid = ok and guid or nil }
        slots[key], total = true, total + row.count
    end, bankOnly)
    -- The aggregate check catches cached scans which omit live rows. Native
    -- count calls only corroborate the selected owner's snapshot, never add stock.
    local bankCount = itemAPI.GetCount(itemID, true, false, true, false)
    local carriedCount = itemAPI.GetCount(itemID, false, false, false, false)
    if not coherent or inv.GetCount(itemID, bankOnly) ~= total or not boundedCount(bankCount, 1e12)
        or not boundedCount(carriedCount, 1e12) or bankCount - carriedCount ~= total
        or generation ~= inv.GetSnapshotGeneration("bank") or carried.generation ~= inv.GetBagGeneration()
        or carried.source ~= sourceEpoch() or carried.sourceGeneration ~= epoch or not Owner.IsStockpileOpen()
        or not reliable(inv) then return end
    return { carried = carried, bank = bank, generation = generation }
end

function Owner.WatchStockpile(callback)
    local inv = Flux.Inventory
    if not inv or not inv.Register or not Flux.Events or not Flux.Events.Register or type(callback) ~= "function" then return end
    inv.Register("FluxLogistics:Stockpile", function() callback("inventory") end,
        { tier = "light", regions = { "bags", "bank" } })
    if inv.RegisterBankStateListener then
        inv.RegisterBankStateListener("FluxLogistics:Stockpile", function(open)
            callback(open and "bank-open" or "bank-closed")
        end)
    end
    Flux.Events.Register("BANKFRAME_CLOSED", function() callback("bank-closed") end)
    Flux.Events.Register("PLAYER_LEAVING_WORLD", function() callback("world-leaving") end)
    return true
end

function Owner.IsReady()
    return reliable(Flux.Inventory) == true
end

function Owner.ObserveProfession(auraID)
    local knows = Salvage.KnowsSpell and Salvage.KnowsSpell(13262)
    local prof = Flux.Inventory and Flux.Inventory.Professions
    local spellName
    if C_Spell and C_Spell.GetSpellName then spellName = C_Spell.GetSpellName(7411) end
    if not spellName and GetSpellInfo then spellName = GetSpellInfo(7411) end
    local rank = prof and prof.GetProfessionRank and spellName and prof.GetProfessionRank(spellName)
    local aura, auraKnown
    if auraID and C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID and not InCombatLockdown() then
        local ok, value = pcall(C_UnitAuras.GetPlayerAuraBySpellID, auraID)
        if ok and (not issecretvalue or not issecretvalue(value)) then
            auraKnown = true
            aura = public(value, "table")
        end
    end
    return {
        canDisenchant = knows == true, rank = rank and rank > 0 and rank or nil,
        auraKnown = auraKnown, auraActive = aura ~= nil,
        auraID = aura and auraID or nil, auraExpires = aura and public(aura.expirationTime, "number"),
    }
end

-- Clear at both edges. The only present action attributes apply to the current
-- hardware click, after the selected item is re-read and the consumer journals it.
function Owner.CreateAction(parent, name, text, prepare, begin, finished)
    local button = CreateFrame("Button", name, parent, "UIPanelButtonTemplate,SecureActionButtonTemplate")
    button:SetText(text)
    button:RegisterForClicks("LeftButtonUp")
    button:SetAttribute("useOnKeyDown", false)
    local function clear(self)
        self:SetAttribute("type", nil)
        self:SetAttribute("spell", nil)
        self:SetAttribute("macrotext", nil)
        self:SetAttribute("target-bag", nil)
        self:SetAttribute("target-slot", nil)
    end
    button:HookScript("PreClick", function(self, mouseButton, down)
        if InCombatLockdown() then return end
        clear(self)
        if mouseButton ~= "LeftButton" or down or (SpellIsTargeting and SpellIsTargeting())
            or (CursorHasItem and CursorHasItem()) or (LootFrame and LootFrame:IsShown()) then return end
        local target = prepare()
        if not target or not Owner.IsReady() then return end
        local live = Owner.LiveItem(target.bag, target.slot)
        if not live or live.locked or live.gearProtected or live.noDisenchant or not live.guid
            or live.itemID ~= target.itemID or live.guid ~= target.identity then return end
        local policy = Flux.RestockPolicy
        if policy and policy.GetDisenchantProtection then
            if policy.GetDisenchantProtection(live.itemID, live.link) then return end
        elseif live.craftProtected then
            return
        end
        local configured, ready = pcall(Salvage.ConfigureDisenchantAction, self, target.bag, target.slot)
        if not configured or not ready then clear(self); return end
        local journaled, started = pcall(begin, target)
        if not journaled or not started then clear(self) end
    end)
    button:HookScript("PostClick", function(self)
        if not InCombatLockdown() then clear(self) end
        if finished then finished() end
    end)
    return button
end

local purchaseCollecting

function Owner.IsExactMailCollectionActive()
    return collecting ~= nil or purchaseCollecting ~= nil
end

function Owner.IsPurchaseCollectionActive()
    return purchaseCollecting ~= nil
end

local function findPurchase(purchase)
    local count, total = GetInboxNumItems()
    if not boundedCount(count, INBOX_LIMIT) or not boundedCount(total, INBOX_LIMIT) or count ~= total then return end
    local result, slot, expected = nil, nil, variantKey(purchase.itemLink)
    if not expected or not GetServerTime or not purchase.confirmedAt then return end
    local now = GetServerTime()
    if now < purchase.confirmedAt or now - purchase.confirmedAt > 3 * 86400 then return end
    for index = 1, count do
        local _, _, _, _, money, cod, days, attachments, _, returned, _, _, isGM = GetInboxHeaderInfo(index)
        local kind, _, party, bid, _, _, _, _, _, _, invoiceQuantity = GetInboxInvoiceInfo(index)
        if public(kind, "string") == "buyer" and public(money, "number") == 0 and public(cod, "number") == 0
            and not masked(isGM) and not isGM and not masked(returned) and not returned and public(attachments, "number") == 1
            and public(days, "number") and days > 0 and days <= 30
            and public(bid, "number") == purchase.totalCopper
            and not masked(invoiceQuantity) and (not invoiceQuantity or invoiceQuantity == purchase.quantity)
            and (not purchase.seller or sameName(public(party, "string"), purchase.seller)) then
            local receivedAt = now - (30 - days) * 86400
            if receivedAt + 30 >= purchase.confirmedAt then
                for candidate = 1, ATTACHMENTS_MAX_RECEIVE or 16 do
                    local _, itemID, _, units = GetInboxItem(index, candidate)
                    local link = GetInboxItemLink(index, candidate)
                    if public(itemID, "number") == purchase.itemID and public(units, "number") == purchase.quantity
                        and variantKey(public(link, "string")) == expected then
                        if result then return nil, nil, "purchase-receipt-ambiguous" end
                        result, slot = index, candidate
                    end
                end
            end
        end
    end
    if result then return result, slot end
    return nil, nil, "purchase-receipt-absent"
end

function Owner.CollectPurchase(purchase, capture, onEvidence)
    if purchaseCollecting or draft or collecting or InCombatLockdown() or mailBusy() or not visible(MailFrame)
        or (OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil)
        or (CursorHasItem and CursorHasItem()) or not GetInboxNumItems or not GetInboxHeaderInfo
        or not GetInboxInvoiceInfo or not GetInboxItem or not GetInboxItemLink or not TakeInboxItem
        or not C_Timer or not C_Timer.After then return false, "mail-unavailable" end
    local row, slot, blocker = findPurchase(purchase)
    if not row then return false, blocker or "purchase-receipt-unverified" end
    if Flux.Inventory.GetFirstFreeBagSlot and Flux.Inventory.GetFirstFreeBagSlot() == nil then return false, "bags-full" end
    local before = capture()
    if not before then return false, "inventory-unavailable" end
    local connection = CreateFrame("Frame")
    local operation = { inboxChanged = false }
    purchaseCollecting = operation
    local function finish(confirmed)
        if purchaseCollecting ~= operation then return end
        purchaseCollecting = nil
        connection:UnregisterAllEvents()
        onEvidence(confirmed, before)
        if Mail.NotifyRestockTargetsChanged then Mail.NotifyRestockTargetsChanged() end
    end
    local function reconcile()
        if purchaseCollecting ~= operation then return end
        if OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil then finish(false); return end
        if not operation.acknowledged or not operation.inboxChanged
            or not visible(MailFrame) or mailBusy() then return end
        local stillPresent, _, status = findPurchase(purchase)
        local snapshot = Owner.Snapshot()
        if status ~= "purchase-receipt-absent" or not snapshot or snapshot.source ~= before.source
            or snapshot.sourceGeneration ~= before.sourceGeneration then return end
        if not stillPresent and snapshot.generation ~= before.generation then
            local quantity = 0
            for _, item in ipairs(snapshot.items) do
                if item.itemID == purchase.itemID then quantity = quantity + (item.count or 0) end
            end
            if quantity - before.count == purchase.quantity then finish(true) end
        end
    end
    for _, event in ipairs({"MAIL_SUCCESS", "MAIL_FAILED", "MAIL_CLOSED", "MAIL_INBOX_UPDATE", "BAG_UPDATE_DELAYED"}) do
        connection:RegisterEvent(event)
    end
    connection:SetScript("OnEvent", function(_, event, itemID)
        if event == "MAIL_FAILED" or event == "MAIL_CLOSED" then finish(false); return end
        if event == "MAIL_SUCCESS" then
            if public(itemID, "number") ~= purchase.itemID then return end
            operation.acknowledged = true
        end
        if event == "MAIL_INBOX_UPDATE" then operation.inboxChanged = true end
        reconcile()
    end)
    local dispatched = pcall(TakeInboxItem, row, slot)
    if not dispatched then finish(false); return false, "purchase-receipt-unverified" end
    C_Timer.After(0.5, reconcile)
    C_Timer.After(2, reconcile)
    C_Timer.After(8, function() finish(false) end)
    return true
end
