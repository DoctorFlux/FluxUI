local _, ns = ...
local FC = ns.MailStorageContext
if FC.disabled then return end

local Storage = {}
FC.MailStorage = Storage
ns.Flux.MailStorage = Storage
Storage.version = 1
local Transfer = FC.MailStorageTransfer
Storage.Transfer = Transfer
local Roster = FC.MailStorageRecipients
local Packing = FC.MailStoragePacking
local RelayChoice = FC.MailStorageRelayChoice
local Envelope = FC.MailStorageEnvelope
local Wire = FC.MailStorageWire

local SUBJECT = "Flux Storage "
local DAY = 86400
local RENEW_BEFORE = DAY
local SEND_LIMIT = 12
local RECEIVE_LIMIT = 16
local HEADERS_PER_SLICE = 40
local ATTACHMENT_PARCELS_PER_SLICE = 4
local CONTACT_KEY = "FluxUI-mail-alt:"
local store, actor, open, ready, pending, status, nextAction, unreadOrdinary
local entries, bankEntries, byID, positions = {}, {}, {}, {}
local bankEntriesExpiry
local collectible, collectibleUntil = {}, 0
local loaded, total = 0, 0
local scanState, hasReturned, hasRelay, hasIncomplete, renewalCount
local mailboxWork, mailboxLanes, mailboxPlanEntries, completedWork, advanceMailboxWork
local EMPTY = {}
local POSTAGE_PREFIX = "Flux Relay Postage "
local POSTAGE_PER_STACK = 30
local postageInInbox, postageAttempts
local matchRelayPostage
local deferredLegacyStorage

local function relayPostage(parcel)
    if not parcel then return end
    local original = parcel.postageID and store.parcels[parcel.postageID] or parcel
    return original and original.relayPostage
end

local function postageRoute(id)
    local renewal = store.renewalPostage[id]
    if renewal then return renewal, renewal.sender, renewal.recipient end
    local original = id:match("^([%d%-]+)%-%-%d+$") or id
    local parcel = store.parcels[original]
    local funding = parcel and parcel.relayPostage
    if funding and (funding.id or original) == id then return funding, parcel.sender, parcel.recipient end
end

function Storage.IsRelayPostageSubject(subject)
    return not (issecretvalue and issecretvalue(subject)) and type(subject) == "string"
        and subject:match("^" .. POSTAGE_PREFIX .. "([%d%-]+)$")
end

local function includesSource(transfer, id)
    return transfer and (transfer.source == id or transfer.sources and transfer.sources[id] ~= nil
        or transfer.pickupSources and transfer.pickupSources[id] ~= nil)
end

local function setRenewing(parcel, value)
    if parcel.renewing ~= value then
        parcel.renewing = value
        renewalCount = nil
    end
end

function Storage.Now()
    return GetServerTime and GetServerTime() or (time and time()) or (os and os.time and os.time()) or 0
end

local function recordFreeSlots(character)
    if not Transfer.FreeBagSlots then return end
    local slots = Transfer.FreeBagSlots()
    if type(slots) == "number" then character.relayFreeSlots = slots end
end

local function address(name, realm)
    if type(name) ~= "string" or name == "" then return end
    local player, suffix = name:match("^([^-]+)%-(.+)$")
    player, suffix = player or name, suffix or realm
    if not suffix or suffix == "" then return end
    return player .. "-" .. suffix:gsub("%s", "")
end

local function sameAddress(first, second)
    return type(first) == "string" and type(second) == "string" and first:lower() == second:lower()
end

local function mailboxAddress(name, realm)
    if FC.target == "forever" then
        if type(name) == "string" and name ~= "" then return name end
        return
    end
    return address(name, realm)
end

local function mailboxName(first, second)
    if FC.target ~= "forever" then return first end
    local names = _G.Flux and _G.Flux.PlayerName
    if names and names.GetFullName then
        local full = names.GetFullName("player")
        if full and full ~= "" then return full end
    end
    if RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled() and type(second) == "string" and second ~= "" then
        local separator = Constants and Constants.CharacterNameSeparatorConsts
        separator = separator and separator.CHARACTERNAME_SURNAME_SEPARATOR or "-"
        if first and not first:find(separator, 1, true) then return first .. separator .. second end
    end
    return first
end

function Storage.Characters(includeSelf)
    local list = {}
    if not store then return list end
    for key, character in pairs(store.characters) do
        if character.sameAccount ~= false and (includeSelf or key ~= actor) then
            list[#list + 1] = {
                key = key, name = character.name, address = character.address,
                realm = character.realm, networkRealm = character.networkRealm, faction = character.faction,
                client = character.client, region = character.region, ruleset = character.ruleset,
                sameAccount = character.sameAccount, current = key == actor, selfFound = character.selfFound,
            }
        end
    end
    table.sort(list, function(a, b) return a.address < b.address end)
    return list
end

local function knownProfiles()
    local contacts = Roster.FluxUIAlts and Roster.FluxUIAlts(store.characters)
    if not contacts then return store.characters end
    local current = store.characters[actor]
    local profiles, byAddress = { [actor] = current }, {}
    for key, character in pairs(store.characters) do
        if type(character.address) == "string" and (not character.client or character.client == current.client)
            and (not character.region or character.region == current.region) then
            local spelling = character.address:lower()
            local existing = byAddress[spelling]
            if not existing or (store.characters[existing].provisional and not character.provisional) then
                byAddress[spelling] = key
            end
        end
    end
    for index, row in ipairs(contacts) do
        local providedRealm = row.realm
        if not providedRealm and current.client ~= "forever" then
            providedRealm = row.address:match("^[^-]+%-(.+)$")
        end
        local fullAddress = mailboxAddress(row.address, providedRealm or (row.sameRealm and current.realm))
        if fullAddress and not sameAddress(fullAddress, current.address) then
            local known = byAddress[fullAddress:lower()]
            local captured = known and store.characters[known]
            local previouslyConfirmed = captured and not captured.provisional and captured.sameAccount ~= false
                and (not row.guid or row.guid == known)
            local prior = store.characters[row.guid or known] or EMPTY
            local realm, client = providedRealm or prior.realm or (row.sameRealm and current.realm), row.client or current.client
            local region, ruleset = row.region or prior.region or current.region, row.ruleset or prior.ruleset
            local key = row.guid or known or table.concat({
                CONTACT_KEY, client or "", tostring(region or ""), ruleset or "", fullAddress:lower(),
            }, "|")
            if key ~= actor then
                profiles[key] = {
                    name = row.name, address = fullAddress, realm = realm, faction = row.faction or prior.faction,
                    client = client, region = region, ruleset = ruleset,
                    networkRealm = ruleset or prior.networkRealm, order = index,
                    class = row.class, label = row.label, source = row.source,
                    profileKey = row.profileKey, routeHint = row.routeHint,
                    sameAccount = not row.ownershipDenied and (row.sameAccount == true or previouslyConfirmed == true),
                    scopeVerified = row.scopeVerified ~= false and prior.scopeVerified ~= false,
                    selfFound = row.selfFound == true or prior.selfFound == true,
                    race = row.race or prior.race, raceFile = row.raceFile or prior.raceFile,
                    raceID = row.raceID or prior.raceID,
                }
            end
        end
    end
    return profiles
end

function Storage.Recipients(draft, includeDisabled)
    if not store or not Roster or not store.characters[actor] then return {} end
    if not draft and open and GetSendMailItem and GetSendMailItemLink then draft = Transfer.Draft() end
    return Roster.List(knownProfiles(), actor, draft, includeDisabled)
end

local function notify()
    FC:Emit("MAIL_STORAGE_CHANGED")
end

local function notifyRelay()
    FC:Emit("MAIL_STORAGE_RELAY_CHANGED")
end

local function relayOrigins(parcel)
    if not parcel.relaySources and parcel.relaySource then
        parcel.relaySources, parcel.relaySource = { parcel.relaySource }, nil
    end
    return parcel.relaySources or EMPTY
end

local function relayDelivery(parcel)
    return parcel.relayDelivery or parcel.relaySources ~= nil or parcel.relaySource ~= nil
end

local function relayCostReference(id)
    return "storage-relay:" .. id
end

function Storage.GetOutgoingBatchCost(id)
    local parcel = store and store.parcels[id]
    if parcel and parcel.batch then return parcel.batchCostKnown, parcel.batchCostCopper end
end

local function holdDepositCost(parcel, id, observed)
    local field = parcel.relay and "relayCostDraft" or "storageCostDraft"
    local ledger, draft = ns.Flux.AcquisitionCosts, parcel[field]
    if not draft or not ledger or not observed and ledger.GetCurrentOwner() ~= draft.owner then return end
    local sender = store.characters[parcel.sender]
    local receiver = parcel.relay and sender or store.characters[parcel.recipient]
    if sender and receiver then
        local reference = parcel.relay and relayCostReference(id) or parcel.storageCostReference
        local shipment = {sender = draft.owner, recipient = draft.recipient or draft.owner, senderAddress = sender.address,
            recipientAddress = receiver.address, items = draft.items, selfRelay = parcel.relay == true}
        local settle = ledger.SendMailTransfer
        if observed then settle = parcel.relay and ledger.ConfirmObservedSelfRelay or ledger.ConfirmObservedMailTransfer end
        if settle then
            local settled, known, copper = settle(reference, shipment, draft.proof)
            if settled and parcel.batch and known and known > 0 and copper ~= nil then
                parcel.batchCostKnown, parcel.batchCostCopper = known, copper
                local account = ns.Flux.AccountInventory
                if account and account.RecordStorageBatchCost then account.RecordStorageBatchCost(id, known, copper) end
            end
        end
    end
    parcel[field] = nil
end

local function recordRenewalReturn(id, sender, recipient, stacks, expiresAt)
    local renewal = store.renewalReturns[id] or {}
    renewal.sender, renewal.recipient, renewal.stacks, renewal.expiresAt = sender, recipient, stacks, expiresAt
    store.renewalReturns[id] = renewal
end

local function recordSend(parcel, id, stamp, transfer)
    store.renewalReturns[id] = nil
    parcel.sentAt = stamp
    parcel.batchExpected = nil
    if not transfer then holdDepositCost(parcel, id) end
    parcel.expiresAt, parcel.expectedReturnAt, parcel.returnedAt, parcel.returnExpiresAt = nil, nil, nil, nil
    setRenewing(parcel, nil)
    if transfer and transfer.followOn then transfer.followOn.verifiedBaseline = transfer.verifiedBaseline end
    local transit = ns.Flux.Inventory and ns.Flux.Inventory.MailTransit
    if transit then transit.Confirm(true, id) end
    for sourceID, exhausted in pairs(transfer and transfer.sources or EMPTY) do
        local source = exhausted and sourceID ~= id and store.parcels[sourceID]
        if source and transit then transit.RetireStorage(sourceID) end
        if source and not source.relay then
            store.renewalReturns[sourceID] = nil
            setRenewing(source, nil)
            source.renewedTo = id
        end
    end
    local changed = parcel.relay and store.relays[id]
    for _, relayID in ipairs(relayOrigins(parcel)) do
        local relay = store.parcels[relayID]
        if relay and store.relays[relayID] then
            relay.forwardedAt = stamp
            changed = true
        end
    end
    return changed
end

function Storage.GetParcelTiming(id)
    local parcel = store and store.parcels[id]
    if not parcel then return end
    return {
        expiresAt = parcel.expiresAt, expectedReturnAt = parcel.expectedReturnAt,
        returnedAt = parcel.returnedAt, returnExpiresAt = parcel.returnExpiresAt,
        renewedTo = parcel.renewedTo,
        awaitingReturn = not parcel.returnedAt and parcel.expectedReturnAt ~= nil
            and parcel.expectedReturnAt <= Storage.Now(),
    }
end

local function transferWaitReason(transfer)
    if transfer.sending then return FC.L.mailStorageDeliveryPending end
    if transfer.envelopeWithdrawal or transfer.withdrawal then return FC.L.mailStorageReceiptPending end
    local reason = transfer.pauseReason
    if reason == "mailStorageResumeFailed" or reason == "mailStorageNoMoney" or reason == "mailStorageBagLocked"
        or reason == "mailStorageDraftBusy" or reason == "mailStorageNoBagRoom" then return FC.L[reason] end
    return FC.L.mailStorageContinueAutomatically
end

function Storage.GetRelayActions()
    local actions = {}
    if not store or not store.relays or not next(store.relays) then return actions end
    local now = Storage.Now()
    local transfer = store.transfers[actor]
    for id in pairs(store.relays) do
        local parcel = store.parcels[id]
        if parcel and not parcel.forwardedAt and (parcel.sender == actor or parcel.recipient == actor) then
            local home, alt = store.characters[parcel.sender], store.characters[parcel.recipient]
            local viewerIsHome = parcel.sender == actor
            local phase, waitReason
            local funding = relayPostage(parcel)
            if parcel.portableUnverified then
                local other = viewerIsHome and alt or home
                local hint = FC.L.mailStorageConfirmAlt
                phase, waitReason = "waiting", other and hint and hint:format(other.address)
            elseif includesSource(transfer, id) and transfer.paused then
                phase, waitReason = "waiting", transferWaitReason(transfer)
            elseif includesSource(transfer, id) and transfer.attaching and status == FC.L.mailStorageDraftVerifying then
                phase, waitReason = "waiting", status
            elseif pending and pending.transfer == transfer and includesSource(transfer, id)
                and status == FC.L.mailStorageNativeBusy then
                phase, waitReason = "waiting", status
            elseif open and hasRelay and status == FC.L.mailStorageNoBagRoom and status then
                phase, waitReason = "waiting", status
            elseif parcel.returnedAt then
                phase = viewerIsHome and "resend" or "return-expected"
            elseif parcel.expectedReturnAt and parcel.expectedReturnAt <= now then
                phase = "return-expected"
            elseif funding and funding.amount > 0 and not funding.collected
                and (not viewerIsHome or funding.state ~= "sent") then
                phase = "waiting"
                waitReason = FC.L[not viewerIsHome and "mailStorageRelayPostageWaiting"
                    or funding.state == "unresolved" and not (pending and pending.kind == "postage-send"
                        and pending.id == (funding.id or parcel.postageID or id)) and "mailStorageRelayPostageUnresolved"
                    or "mailStorageRelayPostageSendWaiting"]
            else
                phase = viewerIsHome and "visit-alt" or "relay"
            end
            if home and alt then
                actions[#actions + 1] = {
                    id = id, phase = phase, home = home.address, alt = alt.address,
                    viewerIsHome = viewerIsHome, expiresAt = parcel.expectedReturnAt,
                    active = open == true, startedAt = parcel.createdAt, confirmedSent = parcel.sentAt ~= nil,
                    waitReason = waitReason,
                }
            end
        end
    end
    table.sort(actions, function(a, b)
        if a.startedAt == b.startedAt then return a.id < b.id end
        return (a.startedAt or 0) < (b.startedAt or 0)
    end)
    return actions
end

local function reagentRank(link)
    local api = C_TradeSkillUI and C_TradeSkillUI.GetItemReagentQualityByItemInfo
    return api and link and api(link) or nil
end

local function portableContacts(context)
    if context.owned then return context.owned end
    local owned, current = {}, store.characters[actor]
    local function add(key, profile)
        if key ~= actor and not current.selfFound and type(profile.address) == "string"
            and (not profile.client or profile.client == current.client)
            and (not profile.region or profile.region == current.region)
            and (FC.target ~= "forever" or not profile.ruleset or sameAddress(profile.ruleset, current.ruleset)) then
            local spelling = profile.address:lower()
            if profile.sameAccount == false or profile.scopeVerified == false or profile.selfFound then
                owned[spelling] = false
            elseif owned[spelling] == nil then
                owned[spelling] = { key = key, profile = profile }
            end
        end
    end
    local profiles = Roster and knownProfiles() or EMPTY
    if profiles == store.characters then profiles = EMPTY end
    for key, profile in pairs(profiles) do add(key, profile) end
    for key, profile in pairs(store.characters) do
        -- A current roster row takes precedence over a previously captured login.
        if not profiles[key] and (profile.sameAccount == true or not profile.provisional and profile.sameAccount ~= false) then
            add(key, profile)
        end
    end
    context.owned = owned
    return owned
end

local function importPortable(wire, actual, returned, context, parcel)
    local addressKey = actual:lower()
    local known = portableContacts(context)[addressKey]
    if parcel and not known then
        if not parcel.portableUnverified then
            parcel.portableUnverified = true
            context.importedRelay = context.importedRelay or parcel.relay == true
        end
        return parcel
    end
    if parcel and not parcel.portableUnverified then return parcel end
    local current = store.characters[actor]
    local name, realm = actual, current.realm
    if FC.target ~= "forever" then name, realm = actual:match("^([^-]+)%-(.+)$") end
    local key = known and known.key or table.concat({
        CONTACT_KEY, current.client or "", tostring(current.region or ""), current.ruleset or "", addressKey,
    }, "|")
    if not store.characters[key] then
        local profile = known and known.profile or EMPTY
        store.characters[key] = {
            address = actual, name = name, realm = realm, faction = profile.faction,
            client = current.client, region = current.region, ruleset = profile.ruleset or current.ruleset,
            networkRealm = profile.networkRealm, sameAccount = known ~= nil,
            provisional = not known or key:find(CONTACT_KEY, 1, true) == 1 or nil,
        }
    elseif known then
        store.characters[key].sameAccount = true
    end
    local sender, recipient = actor, key
    if not returned then sender, recipient = key, actor end
    if not parcel then
        local created = tonumber(wire.id:match("^(%d+)"))
        parcel = { createdAt = created, sentAt = created, relay = wire.kind == "R" or nil,
            relayDelivery = wire.kind == "H" or nil, portableImported = true }
        store.parcels[wire.id] = parcel
    elseif parcel.portableUnverified and known then
        context.importedRelay = context.importedRelay or parcel.relay == true
    end
    parcel.sender, parcel.recipient = sender, recipient
    parcel.portableUnverified = not known or nil
    return parcel
end

local function classify(sender, subject, money, cod, returned, gm, recovery)
    if not store or not actor or not store.characters[actor] then return end
    if issecretvalue and (issecretvalue(sender) or issecretvalue(subject) or issecretvalue(money)
        or issecretvalue(cod) or issecretvalue(returned) or issecretvalue(gm)) then return end
    if not sender or type(subject) ~= "string" or gm or (money or 0) ~= 0 or (cod or 0) ~= 0 then return end
    local start = subject:find(SUBJECT, 1, true)
    if not start and not (Wire and Wire.MaybeSubject and Wire.MaybeSubject(subject)) then return end
    local wire = Wire and Wire.Decode(subject, returned == true)
    if not wire and (not start or (start ~= 1 and not returned)) then return end
    local current = store.characters[actor]
    local actual = mailboxAddress(sender, current.realm)
    if wire then
        if not actual or sameAddress(actual, current.address) then return end
        local originalSender = returned and current.address or actual
        local originalRecipient = returned and actual or current.address
        if not Wire.Matches(wire, originalSender, originalRecipient) then return end
    end
    local id = wire and wire.id or subject:match(SUBJECT .. "([%w%-]+)$", start)
    local parcel = id and store.parcels[id]
    if not parcel then
        if not wire then return end
        if recovery then parcel = importPortable(wire, actual, returned, recovery) end
        return id, parcel, wire
    end
    -- A valid portable envelope remains protected when it conflicts with a journal row.
    -- Returning its ID without a parcel keeps it out of both ordinary and managed collection.
    local protectedID = wire and id or nil
    if wire then
        local expectedKind = parcel.relay and "R" or relayDelivery(parcel) and "H" or "S"
        if wire.kind ~= expectedKind then return protectedID end
    elseif parcel.portableImported or (not returned and subject ~= SUBJECT .. id) then
        return
    end
    local recipient, origin = parcel.recipient, parcel.sender
    if returned then recipient, origin = origin, recipient end
    if recipient ~= actor or not store.characters[origin] then return protectedID end
    local expected, realm = store.characters[origin], current.realm
    if not sameAddress(actual, expected.address) then
        if FC.target ~= "forever" or not sameAddress(address(sender, realm), expected.legacyAddress or expected.address) then
            return protectedID
        end
    end
    if wire and recovery and parcel.portableImported then
        parcel = importPortable(wire, actual, returned, recovery, parcel)
    end
    return id, parcel, wire
end

local function header(index)
    if not GetInboxHeaderInfo then return end
    local _, _, sender, subject, money, cod, _, attachments, _, returned, _, _, gm = GetInboxHeaderInfo(index)
    if issecretvalue and (issecretvalue(sender) or issecretvalue(subject) or issecretvalue(money)
        or issecretvalue(cod) or issecretvalue(returned) or issecretvalue(gm)) then return end
    if type(sender) ~= "string" or type(subject) ~= "string" then return end
    local id, parcel = classify(sender, subject, money, cod, returned, gm)
    return id, parcel, returned == true, attachments, true
end

function Storage.GetCostParcel(sender, subject, money, cod, returned, gm)
    if not open then return end
    local id, parcel = classify(sender, subject, money, cod, returned, gm)
    if not parcel or parcel.portableUnverified then return end
    if parcel.storageCostReference then return id, parcel.storageCostReference end
    if not returned and relayDelivery(parcel) and type(parcel.relayCostSources) == "table" then
        return id, nil, parcel.relayCostSources
    end
end

function Storage.IsStorageMail(index, knownSubject, knownSender, money, cod, returned, gm)
    if issecretvalue and (issecretvalue(knownSubject) or issecretvalue(knownSender) or issecretvalue(index)) then return false end
    if knownSender then return classify(knownSender, knownSubject, money, cod, returned, gm) ~= nil end
    if type(knownSubject) == "string" and not knownSubject:find(SUBJECT, 1, true)
        and not (Wire and Wire.MaybeSubject and Wire.MaybeSubject(knownSubject)) then return false end
    return type(index) == "number" and header(index) ~= nil or false
end
_G.FluxLogistics_IsStorageMail = Storage.IsStorageMail

function Storage.HasUnreadOrdinaryMail()
    return unreadOrdinary
end
_G.FluxLogistics_HasUnreadOrdinaryMail = Storage.HasUnreadOrdinaryMail

local function setUnreadOrdinary(value)
    if unreadOrdinary == value then return end
    unreadOrdinary = value
    if type(FluxUI_RefreshMailIndicator) == "function" then FluxUI_RefreshMailIndicator() end
end

local function collectibleEntry(id, parcel, returned)
    local entry = id and byID[id]
    if entry and parcel and not parcel.portableUnverified and not entry.relay and not returned and not parcel.renewing
        and entry.expiresAt and entry.expiresAt > Storage.Now() then return entry end
end

function Storage.CanCollect(index)
    if not open or not ready or pending then return false end
    return collectibleEntry(header(index)) ~= nil
end

local function collect(index, id, parcel, days, count, returned, now, prior, sender, ranks)
    local expiresAt = type(days) == "number" and now + math.floor(days * DAY + 0.5) or nil
    count = count or 0
    if prior and prior.returned == returned then
        if expiresAt and prior.expiresAt and math.abs(expiresAt - prior.expiresAt) <= 2 then
            expiresAt = prior.expiresAt
        end
        -- Delivered attachments only change when an item is withdrawn or the parcel is resent.
        if prior.complete and prior.relay ~= nil and prior.count == count
            and prior.portableUnverified == parcel.portableUnverified
            and prior.expiresAt == expiresAt and prior.senderName == sender then
            return prior
        end
    end
    local entry = {
        id = id, owner = actor, sender = returned and parcel.recipient or parcel.sender,
        senderName = sender, expiresAt = expiresAt, returned = returned,
        relay = parcel.relay == true, items = {}, complete = true, count = count,
        portableUnverified = parcel.portableUnverified,
    }
    if not returned and count > 0 and InboxItemCanDelete and not InboxItemCanDelete(index) then
        entry.expectedReturnAt = expiresAt
    end
    for slot = 1, count > 0 and RECEIVE_LIMIT or 0 do
        local name, itemID, texture, quantity, quality = GetInboxItem(index, slot)
        if name or itemID or texture then
            local link = GetInboxItemLink(index, slot)
            itemID = tonumber(itemID) or (link and tonumber(link:match("item:(%d+)")))
            local identity = Transfer.Identity(link)
            if not (itemID and identity and quantity and quantity > 0) then entry.complete = false end
            if identity and ranks[identity] == nil then ranks[identity] = reagentRank(link) or false end
            local rarity = (not issecretvalue or not issecretvalue(quality))
                and type(quality) == "number" and quality >= 0 and quality or nil
            entry.items[#entry.items + 1] = {
                slot = slot, itemID = itemID, name = name, texture = texture, count = quantity,
                link = link, identity = identity, rank = ranks[identity] or nil, quality = rarity,
            }
            if #entry.items == count then break end
        end
    end
    if #entry.items < entry.count then entry.complete = false end
    return entry
end

local function stocked(entry)
    return entry and not entry.relay and not entry.returned and entry.expiresAt and #entry.items > 0
end

local function refreshBankEntries(now)
    local visible = {}
    bankEntriesExpiry = nil
    for _, entry in ipairs(entries) do
        local expiresAt = entry.expiresAt
        if not entry.relay and entry.count > 0 and (not expiresAt or expiresAt > now) then
            visible[#visible + 1] = entry
            -- The underlying entries are already sorted by expiry.
            bankEntriesExpiry = bankEntriesExpiry or expiresAt
        end
    end
    local changed = #visible ~= #bankEntries
    if not changed then
        for index, entry in ipairs(visible) do
            if bankEntries[index] ~= entry then changed = true; break end
        end
    end
    if changed then bankEntries = visible end
    return changed
end

local function rebuildCollectible()
    collectible, collectibleUntil = {}, 0
    for _, entry in ipairs(entries) do
        if stocked(entry) and not entry.portableUnverified then
            for _, item in ipairs(entry.items) do
                if item.itemID and item.identity and item.count and item.count > 0 then
                    local rows = collectible[item.itemID]
                    if not rows then
                        rows = { untilTime = 0 }
                        collectible[item.itemID] = rows
                    end
                    rows[#rows + 1] = { entry = entry, item = item }
                    rows.untilTime = math.max(rows.untilTime, entry.expiresAt)
                    collectibleUntil = math.max(collectibleUntil, entry.expiresAt)
                end
            end
        end
    end
end

function Storage.HasCollectibleStock(itemID)
    if not open or not ready then return false end
    if itemID then
        local rows = collectible[itemID]
        return rows ~= nil and rows.untilTime > Storage.Now()
    end
    return collectibleUntil > 0 and collectibleUntil > Storage.Now()
end

local function confirmPortableReceipt(wire, parcel, entry)
    if not wire or not Wire.MatchReceipt or parcel.receiptApplied or parcel.portableUnverified or not next(store.relays) then return end
    local sender = store.characters[entry.sender]
    if not sender then return end
    local function sameRoute(original)
        local destination = original and original.recipient and store.characters[original.recipient]
        return original and original.relay and original.sender == actor
            and destination and sameAddress(destination.address, sender.address)
    end
    local candidates = {}
    for id, original in pairs(store.parcels) do
        if sameRoute(original) then candidates[#candidates + 1] = id end
    end
    local matched = Wire.MatchReceipt(wire, candidates)
    if not matched then return end
    parcel.receiptApplied = true
    local changed
    for _, id in ipairs(matched) do
        local original = store.parcels[id]
        if store.relays[id] and sameRoute(original) then
            original.forwardedAt = original.forwardedAt or Storage.Now()
            store.relays[id] = nil
            changed = true
        end
    end
    return changed
end

local function matchesDelivery(parcel, entry, index, now, expected, stackCount)
    if parcel.portableUnverified or not entry.complete or entry.count ~= stackCount then return end
    local id, current, returned, count = header(index)
    if id ~= entry.id or current ~= parcel or returned or count ~= stackCount then return end
    local live = collect(index, id, parcel, nil, count, false, now, nil, entry.senderName, {})
    if not live.complete then return end
    local totals = {}
    for _, item in ipairs(live.items) do
        if not item.identity or issecretvalue and issecretvalue(item.count)
            or type(item.count) ~= "number" or item.count < 1 or item.count % 1 ~= 0 then return end
        totals[item.identity] = (totals[item.identity] or 0) + item.count
    end
    for identity, quantity in pairs(expected) do
        if totals[identity] ~= quantity then return end
        totals[identity] = nil
    end
    return not next(totals)
end

local function confirmBatchDelivery(parcel, entry, index, now)
    local expected, account = parcel.batchExpected, ns.Flux.AccountInventory
    if not expected or parcel.sentAt or not (account and account.RecordObservedStorageBatch)
        or not matchesDelivery(parcel, entry, index, now, expected.items, expected.stackCount) then return end
    local sender, recipient = store.characters[parcel.sender], store.characters[parcel.recipient]
    if sender and recipient and account.RecordObservedStorageBatch(entry.id, parcel.batchParcel,
        sender.address, recipient.address, expected, now, parcel.batch) then
        parcel.batchExpected = nil
    end
end

local function scan()
    local state = scanState
    if not state then
        local count, all = GetInboxNumItems()
        count, all = count or 0, all or count or 0
        state = {
            loaded = count, total = all, now = Storage.Now(), index = 1,
            previous = store.mailboxes[actor] or {}, remembered = {},
            live = {}, found = {}, positions = {}, ranks = {}, postage = {}, known = count == all,
        }
        scanState = state
        if all > count then
            for id, entry in pairs(state.previous) do
                if entry.expiresAt and entry.expiresAt > state.now then state.remembered[id] = entry end
            end
        end
    end
    local now, previous, remembered = state.now, state.previous, state.remembered
    local live, found, visiblePositions, ranks = state.live, state.found, state.positions, state.ranks
    local attachmentParcels = 0
    for index = state.index, math.min(state.loaded, state.index + HEADERS_PER_SLICE - 1) do
        state.index = index + 1
        local _, _, sender, subject, money, cod, days, count, read, returned, _, _, gm = GetInboxHeaderInfo(index)
        local postageID = matchRelayPostage(sender, subject, money, cod, count, returned, gm)
        if postageID then state.postage[postageID] = index end
        local recover = type(count) == "number" and count > 0 and count <= SEND_LIMIT and state or nil
        local id, parcel, wire = classify(sender, subject, money, cod, returned, gm, recover)
        if not sender then
            state.known = false
        elseif not read then
            if id then state.storageUnread = true else state.regularUnread = true end
        end
        if id and parcel and found[id] and (parcel.batchExpected or parcel.relayCostDraft or parcel.storageCostDraft) then
            state.duplicateParcels = state.duplicateParcels or {}
            state.duplicateParcels[id] = true
        end
        if id and parcel and not found[id] then
            if wire and wire.kind == "H" then parcel.relayDelivery = true end
            if parcel.portableImported and parcel.relay and not parcel.forwardedAt
                and not store.relays[id] and type(count) == "number" and count > 0 then
                store.relays[id], state.importedRelay = true, true
            end
            local entry = collect(index, id, parcel, days, count, returned == true, now, previous[id], sender, ranks)
            remembered[id] = entry
            live[#live + 1], found[id], visiblePositions[id] = entry, entry, index
            if wire and wire.kind == "H" and wire.receipt and not returned then
                state.possibleReceipts = state.possibleReceipts or {}
                state.possibleReceipts[id] = wire
            end
            state.returned = state.returned or entry.returned and entry.count > 0
            state.relay = state.relay or entry.relay and entry.count > 0
            state.incomplete = state.incomplete or not entry.complete
            if entry ~= previous[id] and count and count > 0 then
                attachmentParcels = attachmentParcels + 1
                if attachmentParcels >= ATTACHMENT_PARCELS_PER_SLICE then break end
            end
        end
    end
    if state.index <= state.loaded then return false end
    scanState = nil
    postageInInbox = state.postage
    local oldLoaded, oldTotal, oldRelay = loaded, total, hasRelay
    loaded, total, hasReturned, hasRelay, hasIncomplete =
        state.loaded, state.total, state.returned, state.relay, state.incomplete
    local changedStock, changedRenewals, changedRelays = false, false, state.importedRelay == true
    for _, entry in ipairs(live) do
        local parcel = store.parcels[entry.id]
        if entry.returned then
            if not parcel.returnedAt then
                parcel.returnedAt = now
                changedRelays = changedRelays or parcel.relay == true
            end
            parcel.returnExpiresAt = entry.expiresAt
            if (parcel.renewing or store.autoRenew ~= false) and not parcel.relay and not parcel.portableUnverified
                and entry.complete and #entry.items > 0 and not includesSource(store.transfers[actor], entry.id) then
                recordRenewalReturn(entry.id, parcel.recipient, actor, #entry.items, entry.expiresAt)
            end
        else
            if state.known and not (state.duplicateParcels and state.duplicateParcels[entry.id]) then
                local index = visiblePositions[entry.id]
                local draft = parcel.relayCostDraft or parcel.storageCostDraft
                if draft and draft.proof
                    and matchesDelivery(parcel, entry, index, now, draft.wireItems, draft.stackCount) then
                    holdDepositCost(parcel, entry.id, true)
                end
                if parcel.batchExpected then confirmBatchDelivery(parcel, entry, index, now) end
            end
            if state.possibleReceipts then
                changedRelays = confirmPortableReceipt(state.possibleReceipts[entry.id], parcel, entry) or changedRelays
            end
            local shipment = store.transfers[entry.sender]
            if shipment and (shipment.outgoing or shipment.source) == entry.id and shipment.sending then
                store.transfers[entry.sender] = shipment.followOn
                changedRelays = recordSend(parcel, entry.id, now, shipment) or changedRelays
                changedRenewals = true
            end
            if parcel.relay and parcel.expectedReturnAt ~= entry.expectedReturnAt then changedRelays = true end
            parcel.expiresAt, parcel.expectedReturnAt = entry.expiresAt, entry.expectedReturnAt
            for _, relayID in ipairs(relayOrigins(parcel)) do
                if store.relays[relayID] then
                    store.relays[relayID] = nil
                    changedRelays = true
                end
            end
            if parcel.relay and not parcel.sentAt then
                parcel.sentAt = now
                changedRelays = true
            end
        end
        local other = store.mailboxes[entry.sender]
        if other and other[entry.id] then
            changedStock = changedStock or stocked(other[entry.id])
            other[entry.id] = nil
        end
    end
    local character = store.characters[actor]
    if not character.networkRealm and #live > 0 then
        local inventory = FC.logistics
        local current = inventory and inventory.GetCurrentActor and inventory.GetCurrentActor()
        if current and current.scopeVerified and current.realm then
            character.networkRealm = current.realm
            changedStock = true
        end
    end
    for id, entry in pairs(previous) do
        if stocked(entry) and remembered[id] ~= entry then changedStock = true; break end
    end
    for id, entry in pairs(remembered) do
        if stocked(entry) and (previous[id] ~= entry or (byID[id] ~= nil) ~= (found[id] ~= nil)) then
            changedStock = true
            break
        end
    end
    local changedEntries = #entries ~= #live
    if not changedEntries then
        for _, entry in ipairs(entries) do
            if found[entry.id] ~= entry then changedEntries = true; break end
        end
    end
    if changedEntries then
        table.sort(live, function(a, b)
            if a.expiresAt == b.expiresAt then return a.id < b.id end
            return (a.expiresAt or math.huge) < (b.expiresAt or math.huge)
        end)
        entries = live
        refreshBankEntries(Storage.Now())
        rebuildCollectible()
    end
    byID, positions, store.mailboxes[actor] = found, visiblePositions, remembered
    local transit = ns.Flux.Inventory and ns.Flux.Inventory.MailTransit
    if transit then transit.ObserveStorageInbox(live, state.known) end
    if transit and changedEntries and (oldRelay or hasRelay) and ns.Flux.Inventory.Notify then
        ns.Flux.Inventory.Notify({ mail = true, tier = "light" })
    end
    if state.regularUnread then
        setUnreadOrdinary(true)
    elseif state.storageUnread and state.known then
        setUnreadOrdinary(false)
    else
        setUnreadOrdinary(nil)
    end
    if changedStock then FC:Emit("MAIL_STORAGE_STOCK_CHANGED") end
    if changedRelays then notifyRelay() end
    if changedEntries or changedRenewals or oldLoaded ~= loaded or oldTotal ~= total then notify() end
    return true, state.itemInfoUpdated and state.incomplete
end

local function find(id)
    local saved = positions[id]
    local readable
    if saved then
        local known, parcel, returned, attachments, complete = header(saved)
        if known == id and parcel then return saved, attachments, parcel, returned end
        readable = complete
    end
    local count, totalCount = GetInboxNumItems()
    if issecretvalue and (issecretvalue(count) or issecretvalue(totalCount)) or type(count) ~= "number" then return end
    local unknown = saved and saved <= count and not readable
    for index = 1, count do
        if index ~= saved then
            local known, parcel, returned, attachments, complete = header(index)
            if known == id and parcel then
                positions[id] = index
                return index, attachments, parcel, returned
            end
            if not complete then unknown = true end
        end
    end
    positions[id] = nil
    if not unknown then
        return nil, nil, nil, nil, (totalCount == nil or count == totalCount) and "complete" or "loaded"
    end
end

local function confirmsAbsence(coverage, witnessed)
    return coverage == "complete" or coverage == "loaded" and witnessed
end

function Storage.IsOpen()
    return open == true
end

function Storage.HasCurrentContents()
    return open == true and next(bankEntries) ~= nil
end

local function displayStatus()
    if status or not store or not store.relays or not next(store.relays) then return status end
    local followup = _G.FluxAuctionRestock and _G.FluxAuctionRestock.Followup
    if followup and followup.SetStorageRelayActions then return end
    local instruction = FC.L.mailStorageRelayVisitAlt
    if not instruction then return end
    for _, action in ipairs(Storage.GetRelayActions()) do
        if action.phase == "visit-alt" and action.confirmedSent then return instruction:format(action.alt) end
    end
end

function Storage.View()
    if renewalCount == nil then
        renewalCount = 0
        for _, parcel in pairs(store and store.parcels or {}) do
            if parcel.renewing and (parcel.sender == actor or parcel.recipient == actor) then
                renewalCount = renewalCount + 1
            end
        end
    end
    local transfer = store and store.transfers[actor]
    local waiting = status == FC.L.mailStorageNoBagRoom or status == FC.L.mailStorageNativeBusy
        or status == FC.L.mailStorageDraftVerifying
        or transfer and (transfer.paused or status == FC.L.mailStorageDraftBusy or status == FC.L.mailStorageBagLocked)
    local viewStatus = displayStatus()
    if transfer and transfer.paused and (not status or status == FC.L.mailStorageResumeFailed
        or status == FC.L.mailStoragePickupFailed or status == FC.L.mailStorageSendFailed) then
        viewStatus = transferWaitReason(transfer)
    end
    return {
        entries = bankEntries, loaded = loaded, total = total, renewals = renewalCount,
        autoRenew = store and store.autoRenew ~= false, status = viewStatus, busy = pending ~= nil,
        waiting = waiting == true,
    }
end

local function sameItem(item, itemID, rank)
    return item.itemID == itemID and item.count and item.count > 0
        and (not rank or tonumber(rank) == item.rank)
end

local function storedOwnerPolicy()
    local account = ns.Flux.AccountInventory
    local exchange = account and account.CreateExchangePolicy and account.CreateExchangePolicy()
    return function(key)
        if key == actor or not exchange then return true end
        local owner = store and store.characters[key]
        if owner then
            local ordinary, accountBound = exchange(owner)
            if ordinary then return true end
            if accountBound then return false, account.IsAccountMailableItem end
        end
        return false
    end
end

function Storage.Inventory(includeRelays)
    local list = {}
    if not store then return list end
    local now, scope = Storage.Now(), storedOwnerPolicy()
    for owner, mailbox in pairs(store.mailboxes) do
        local ordinary, allowedItem = scope(owner)
        for id, entry in pairs(mailbox) do
            local parcel = store.parcels[id]
            local relay = includeRelays and entry.relay and not entry.returned and store.relays[id]
                and parcel and not parcel.forwardedAt
            if (ordinary or allowedItem) and (stocked(entry) or relay)
                and not entry.portableUnverified and entry.expiresAt and entry.expiresAt > now then
                for _, item in ipairs(entry.items) do
                    if item.itemID and item.count and item.identity and (ordinary or allowedItem(item)) then
                        list[#list + 1] = {
                            owner = owner, itemID = item.itemID, rank = item.rank, count = item.count,
                            expiresAt = entry.expiresAt, link = item.link, itemLink = item.link,
                            parcelID = entry.id, slot = item.slot,
                            storageCostReference = parcel and parcel.storageCostReference,
                            relay = relay or nil,
                            live = owner == actor and open and ready and byID[entry.id] ~= nil or false,
                        }
                    end
                end
            end
        end
    end
    return list
end

function Storage.Count(itemID, rank)
    local count = 0
    for _, item in ipairs(Storage.Inventory()) do
        if sameItem(item, itemID, rank) then count = count + item.count end
    end
    return count
end

function Storage.GetCharacterName(key)
    local row = store and store.characters[key]
    return row and row.name
end

local function hasRememberedStock(entry, now)
    return not entry.relay and (not entry.expiresAt or entry.expiresAt > now)
        and type(entry.items) == "table" and #entry.items > 0
end

function Storage.GetStoredOwners()
    local owners, scope, now = {}, storedOwnerPolicy(), Storage.Now()
    for key, mailbox in pairs(store and store.mailboxes or {}) do
        local ordinary, allowedItem = scope(key)
        if ordinary or allowedItem then
            local hasStock
            for _, entry in pairs(mailbox) do
                if hasRememberedStock(entry, now) then
                    if ordinary then hasStock = true; break end
                    for _, item in ipairs(entry.items) do
                        if allowedItem(item) then hasStock = true; break end
                    end
                    if hasStock then break end
                end
            end
            if hasStock then owners[#owners + 1] = {key = key, name = Storage.GetCharacterName(key) or key} end
        end
    end
    table.sort(owners, function(a, b)
        if a.name ~= b.name then return a.name < b.name end
        return a.key < b.key
    end)
    return owners
end

function Storage.HasCharacterDependencies(row)
    if not store or not row then return false end
    local keys = {}
    if row.guid then keys[row.guid] = true end
    local regional = FC.target == "forever"
    local target = mailboxAddress(row.name, row.realm)
    if regional and target then target = target:gsub("%s+", "-") end
    for key, character in pairs(store.characters) do
        local sameWorld = not regional or sameAddress(character.ruleset, row.ruleset or row.realm)
        local knownAddress = character.address
        if regional and type(knownAddress) == "string" then knownAddress = knownAddress:gsub("%s+", "-") end
        if sameWorld and (not row.guid or not key:match("^Player%-%d+%-%x+$"))
            and (row.key and character.profileKey == row.key or sameAddress(knownAddress, target)) then keys[key] = true end
    end
    local now = Storage.Now()
    for owner, mailbox in pairs(store.mailboxes) do
        for _, entry in pairs(mailbox) do
            if (keys[owner] or keys[entry.sender]) and (not entry.expiresAt or entry.expiresAt > now) then return true end
        end
    end
    local function usesCharacter(parcel)
        return parcel and (keys[parcel.sender] or keys[parcel.recipient])
    end
    for owner, transfer in pairs(store.transfers) do
        if keys[owner] or usesCharacter(store.parcels[transfer.source]) or usesCharacter(store.parcels[transfer.outgoing]) then
            return true
        end
    end
    for id, parcel in pairs(store.parcels) do
        local inTransit = (not parcel.expiresAt and not parcel.returnExpiresAt) or parcel.renewing or store.relays[id]
        if usesCharacter(parcel) and inTransit and not parcel.renewedTo and not parcel.forwardedAt then
            -- A sent parcel with no current inbox observation can still be returned.
            local stamp = parcel.sentAt or parcel.createdAt
            local endAt = parcel.returnExpiresAt or stamp and stamp + (parcel.sentAt and 60 or 1) * DAY
            if not endAt or endAt > now then return true end
        end
    end
    return false
end

function Storage.GetRememberedView(key)
    local rows, totalItems, earliest = {}, 0, nil
    local now, scope = Storage.Now(), storedOwnerPolicy()
    local ordinary, allowedItem = scope(key)
    for _, entry in pairs((ordinary or allowedItem) and store and store.mailboxes[key] or {}) do
        if hasRememberedStock(entry, now) then
            local items, display = entry.items, entry
            if allowedItem then
                items, display = {}, {}
                for _, item in ipairs(entry.items) do if allowedItem(item) then items[#items + 1] = item end end
                for field, value in pairs(entry) do display[field] = value end
                display.items = items
            end
            if #items > 0 then
                rows[#rows + 1] = display
                for _, item in ipairs(items) do totalItems = totalItems + (item.count or 0) end
                if entry.expiresAt and (not earliest or entry.expiresAt < earliest) then earliest = entry.expiresAt end
            end
        end
    end
    return { entries = rows, totalItems = totalItems, offline = true,
        owner = Storage.GetCharacterName(key), earliest = earliest }
end

local function nextID()
    store.serial = store.serial + 1
    return ("%d-%d-%d"):format(Storage.Now(), store.serial, math.random(100000, 999999))
end

local process
local scanNeeded, ordersDirty, retryRequested
local unlockDeadline, retryNotBefore
local retryDelays = { 0.20, 0.50, 1, 2 }
local wakeTimer, wakeAt, wakeGeneration = nil, nil, 0

local function cancelWake()
    wakeGeneration = wakeGeneration + 1
    if wakeTimer then wakeTimer:Cancel() end
    wakeTimer, wakeAt = nil, nil
end

local function enqueue(delay)
    if not open or not C_Timer then return end
    delay = math.max(0, delay or 0.15)
    local due = (GetTime and GetTime() or Storage.Now()) + delay
    if wakeAt and wakeAt <= due then return end
    cancelWake()
    wakeAt = due
    local generation = wakeGeneration
    local function run()
        if not open or generation ~= wakeGeneration then return end
        wakeTimer, wakeAt = nil, nil
        process()
    end
    if C_Timer.NewTimer then
        wakeTimer = C_Timer.NewTimer(delay, run)
    elseif C_Timer.After then
        C_Timer.After(delay, run)
    end
end

local function waitForPickup()
    local mail = ns.Flux.Mail
    local delay = mail and mail.GetPickupDelay and mail.GetPickupDelay() or 0
    if delay <= 0 then return false end
    enqueue(delay)
    return true
end

function Storage.WakeSupplyCollection()
    if not open or not ready then return end
    ordersDirty = true
    enqueue(0)
end

function Storage.SetAutoRenew(enabled)
    if not store then return end
    store.autoRenew = enabled == true
    notify()
    enqueue()
end

local function report(key)
    status = key and FC.L[key] or nil
    notify()
    return false, status
end

local function commandPending()
    return C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending()
end

local function batchActive()
    local native = OpenAllMail or (InboxFrame and (InboxFrame.OpenAllMail or InboxFrame.OpenAllMailButton))
    if native and native.timeUntilNextRetrieval then return true end
    if C_Mail and C_Mail.IsOpeningAll and C_Mail.IsOpeningAll() then return true end
    return type(FluxUI_IsInboxBatchActive) == "function" and FluxUI_IsInboxBatchActive()
end

local function externalMailboxOwner()
    local mail = ns.Flux.Mail
    return mail and mail.HasExternalMailboxOwner and mail.HasExternalMailboxOwner()
end

local function canAct()
    return open and ready and store and not pending and not commandPending() and not batchActive()
        and not externalMailboxOwner()
        and (not InCombatLockdown or not InCombatLockdown())
end

local function networkBusy()
    local followup = FC.logistics
    return followup and ((followup.HasPendingMailPreparation and followup.HasPendingMailPreparation())
        or (followup.IsLocalMailPickupPending and followup.IsLocalMailPickupPending()))
end

local function begin(command, action, ...)
    command.deadline = Storage.Now() + 8
    pending = command
    local mail = ns.Flux.Mail
    if mail and mail.NotePickup and (command.kind == "take" or command.kind == "take-envelope"
        or command.kind == "postage-take" or command.kind == "send" and command.transfer) then mail.NotePickup() end
    local ok, result = pcall(action, ...)
    if not ok or result == false then pending = nil else notify() end
    enqueue(0.06)
    return pending ~= nil
end

local function outgoingCommand(command)
    return command.kind == "send" or command.kind == "postage-send"
end

local function send(id, transfer, renewalWallet, renewalPostage)
    local parcel = store.parcels[id]
    local sender, recipient = store.characters[parcel.sender], store.characters[parcel.recipient]
    local origins = relayOrigins(parcel)
    local kind = parcel.relay and "R" or relayDelivery(parcel) and "H" or "S"
    local subject = Wire and sender and Wire.Encode(id, kind, sender.address, recipient.address, origins)
    subject = subject or SUBJECT .. id
    local address = FC.target == "forever" and not recipient.client and recipient.name or recipient.address
    local transit = ns.Flux.Inventory and ns.Flux.Inventory.MailTransit
    if transit then transit.ObserveSend(address, subject, id) end
    local started = begin({ kind = "send", id = id, transfer = transfer, subject = subject,
        renewalWallet = renewalWallet, renewalPostage = renewalPostage }, SendMail, address, subject, "")
    if not started and transit then transit.Confirm(false, id) end
    return started
end

function Storage.LinkOutgoingBatch(subject, batch, number, captured)
    if not pending or pending.kind ~= "send" or pending.transfer or pending.subject ~= subject then return end
    local parcel = store.parcels[pending.id]
    if not parcel or parcel.batch and (parcel.batch ~= batch or parcel.batchParcel ~= number) then return end
    parcel.batch, parcel.batchParcel = batch, number
    if captured and not parcel.relay and not parcel.batchExpected and type(captured.items) == "table"
        and type(captured.stackCount) == "number" and captured.stackCount > 0 then
        parcel.batchExpected = {items = captured.items, quantity = captured.quantity, stackCount = captured.stackCount}
    end
    return pending.id, parcel.relay and (parcel.postageID or parcel.relayPostage and pending.id)
end

local function relayRoleLookup()
    local account, inventory = ns.Flux.AccountInventory, ns.Flux.Inventory
    if not (account and account.GetCharacters) then return end
    local byGUID, byKey = {}, {}
    for _, row in ipairs(account.GetCharacters()) do
        byKey[row.key] = row
        if row.guid then byGUID[row.guid] = row end
    end
    local resolve = inventory and inventory.Store and inventory.Store.ResolveAccountRecipient
    return function(recipient)
        local row = byGUID[recipient.key] or byKey[recipient.profileKey]
        if not row and resolve then row = byKey[resolve(recipient.address)] end
        return row and row.roles
    end
end

local function depositRecipient(recipient, items, relay, stackCount)
    local recipients = Storage.Recipients(items)
    if relay and not recipient then
        local selected = RelayChoice and RelayChoice.Choose(recipients, store.characters, store.mailboxLocations,
            stackCount, relayRoleLookup())
        return selected, #recipients
    end
    local actual = mailboxAddress(recipient, store.characters[actor].realm)
    for _, character in ipairs(recipients) do
        if sameAddress(actual, character.address) then return character, #recipients end
    end
    return nil, #recipients
end

function Storage.PreviewSelfRelay(queued)
    if not open then return end
    local items, count = Transfer.Draft(), 0
    local draft = {}
    for _, item in pairs(items) do
        draft[#draft + 1], count = item, count + 1
    end
    for _, item in ipairs(queued or EMPTY) do
        draft[#draft + 1], count = {link = item.link}, count + 1
    end
    return depositRecipient(nil, draft, true, count)
end

local function normalRecipient(recipient, draft)
    local sender = store.characters[actor]
    if not sender then return end
    local address = mailboxAddress(recipient, sender.realm)
    for _, character in ipairs(Storage.Recipients(draft or {}, true)) do
        if (character.normalEligible or draft and character.eligible) and sameAddress(address, character.address) then return character end
    end
end

local function copperAmount(value)
    return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
        and value >= 0 and value % 1 == 0
end

matchRelayPostage = function(sender, subject, money, cod, count, returned, gm)
    local id = Storage.IsRelayPostageSubject(subject)
    local funding, senderKey, recipient
    if id then funding, senderKey, recipient = postageRoute(id) end
    if not (funding and recipient == actor and not funding.collected and funding.amount > 0
        and copperAmount(money) and money == funding.amount and copperAmount(cod) and cod == 0
        and (count == nil or copperAmount(count) and count == 0)
        and not (issecretvalue and (issecretvalue(sender) or issecretvalue(returned) or issecretvalue(gm)))
        and not returned and not gm) then return end
    local home, alt = store.characters[senderKey], store.characters[actor]
    if home and alt and sameAddress(mailboxAddress(sender, alt.realm), home.address) then return id end
end

local function confirmPostage(funding)
    if funding.collected then return end
    funding.collected = true
    local transfer = store.transfers[actor]
    if transfer and transfer.pauseReason == "mailStorageNoMoney" then retryRequested = true end
    scanNeeded = true
    notifyRelay()
    enqueue(0)
end

function Storage.ConfirmRelayPostageReceipt(subject, amount, sender)
    local id = Storage.IsRelayPostageSubject(subject)
    if not (store and id and type(sender) == "string") then return end
    local funding, senderKey, recipient = postageRoute(id)
    local home, alt = store.characters[senderKey], store.characters[actor]
    local address = alt and mailboxAddress(sender, alt.realm)
    if funding and recipient == actor and home and address
        and sameAddress(address:gsub("%s+", ""), home.address:gsub("%s+", ""))
        and copperAmount(amount) and amount == funding.amount then
        confirmPostage(funding)
    end
end

local function selfRelayBudget(selected, draftCount, queuedSize)
    -- Older clients without a readable money API still use the native send check.
    if not GetMoney or not GetSendMailPrice then return end
    local account = ns.Flux.AccountInventory
    local stacks, existing = queuedSize or draftCount
    if not queuedSize and account and account.GetSelfRelayDraftSize then
        stacks, existing = account.GetSelfRelayDraftSize(draftCount)
    end
    local previous = existing and store.parcels[existing]
    if previous and previous.recipient == selected.key and previous.sender == actor and previous.relayPostage then
        return nil, existing
    end
    local price, money = GetSendMailPrice(), GetMoney()
    if not copperAmount(price) or price ~= POSTAGE_PER_STACK * math.max(1, draftCount) or not copperAmount(money) then
        return nil, nil, "mailStorageRelayPostageUnavailable"
    end
    local row = account and account.ResolveGoldMailRecipient and account.ResolveGoldMailRecipient(selected.address)
    local balance = row and row.money
    if not copperAmount(balance) then balance = 0 end
    local reserved = {}
    for id in pairs(store.relays) do
        local parcel = store.parcels[id]
        if parcel and parcel.recipient == selected.key and not parcel.forwardedAt and not parcel.returnedAt then
            local original = parcel.postageID or id
            local funding = relayPostage(parcel)
            if funding and not reserved[original] then
                balance = balance - (funding.required - (not funding.collected and funding.amount or 0))
                reserved[original] = true
            end
        end
    end
    local required = POSTAGE_PER_STACK * stacks
    local amount = math.max(0, required - math.max(0, balance))
    if amount > 0 and (selected.normalEligible == false or not SetSendMailMoney or not TakeInboxMoney) then
        return nil, nil, "mailStorageRelayPostageUnavailable"
    end
    if money < required + (amount > 0 and amount + POSTAGE_PER_STACK or 0) then
        return nil, nil, "mailStorageRelayPostageBudget"
    end
    return { required = required, amount = amount }
end

local function requestRelayPostage(id, required, wallet)
    local parcel = store.parcels[id]
    local funding = relayPostage(parcel)
    if not (parcel and parcel.relay and parcel.recipient == actor and not parcel.returnedAt
        and (not funding or funding.amount == 0 or funding.collected) and SetSendMailMoney and TakeInboxMoney
        and copperAmount(required) and copperAmount(wallet) and wallet < required) then return end
    local originalID = parcel.postageID and store.parcels[parcel.postageID] and parcel.postageID or id
    local additionalID
    if funding and funding.collected then
        -- A previous envelope or receipt must never satisfy a new shortfall.
        store.serial = store.serial + 1
        additionalID = originalID .. "--" .. store.serial
    end
    store.parcels[originalID].relayPostage = {id = additionalID, required = required, amount = required - wallet}
    report("mailStorageRelayPostageWaiting")
    notifyRelay()
end

local function canSendGold()
    return open and store and not pending and not commandPending() and not batchActive() and not networkBusy()
        and not externalMailboxOwner()
        and (not InCombatLockdown or not InCombatLockdown())
        and (not MailFrame or MailFrame:IsShown())
end

local function stageGoldDraft(address, copper, subject)
    if not copperAmount(copper) or copper <= 0 or issecretvalue and issecretvalue(address)
        or type(address) ~= "string" or address == "" then return false, FC.L.mailStorageInvalidGold end
    local mail, account = ns.Flux.Mail, ns.Flux.AccountInventory
    if not (canSendGold() and SendMailFrame and SendMailFrame:IsShown()
        and GetMoney and GetSendMailPrice and SendMailMoney and MoneyInputFrame_SetCopper
        and MoneyInputFrame_GetCopper and SendMailRadioButton_OnClick and mail and mail.FillDraft) then
        return false, FC.L.mailStorageUnavailable
    end
    if not Transfer.DraftReady({}, "")
        or account and account.GetOutgoingStacks and #account.GetOutgoingStacks() > 0 then
        return false, FC.L.mailStorageDraftBusy
    end
    local recipient = normalRecipient(address)
    if not recipient then return false, FC.L.mailStorageUnknownCharacter end
    local funds, postage = GetMoney(), GetSendMailPrice()
    if not copperAmount(funds) or not copperAmount(postage) or funds - postage < copper then
        return false, FC.L.mailStorageFundingNoMoney
    end
    if not mail.FillDraft(recipient.address, subject) then
        return false, FC.L.mailStorageDraftBusy
    end
    SendMailRadioButton_OnClick(1)
    MoneyInputFrame_SetCopper(SendMailMoney, copper)
    local amount = MoneyInputFrame_GetCopper(SendMailMoney)
    if not copperAmount(amount) or amount ~= copper then
        MoneyInputFrame_SetCopper(SendMailMoney, 0)
        SendMailNameEditBox:SetText("")
        SendMailSubjectEditBox:SetText("")
        return false, FC.L.mailStorageInvalidGold
    end
    return true
end

function Storage.StagePostageFunding(address, copper)
    return stageGoldDraft(address, copper, FC.L.mailStoragePostageSubject)
end

local goldDraft, submittedGold, autoGoldAttempted, autoGoldChecks

local function goldMaximum(row, training, now)
    local maximum, temporary = row.goldMaximum, row.goldTemporary
    if not maximum then return end
    if temporary and temporary.expires > now then maximum = math.max(maximum, temporary.amount) end
    return math.max(maximum, training or 0)
end

local function goldDemand(row, automatic, training, now)
    local target = row.goldRequest
    if target then
        local maximum = goldMaximum(row, training, now)
        if maximum then target = math.min(target, maximum) end
    end
    local minimum = (not automatic or row.goldAutoRequest) and row.goldMinimum
    if minimum or training then target = math.max(target or 0, minimum or 0, training or 0) end
    return target
end

local function renewalGoldReserve()
    local reserve = 0
    local now = Storage.Now()
    for _, renewal in pairs(store.renewalReturns) do
        if renewal.recipient == actor and renewal.expiresAt > now then
            reserve = reserve + renewal.stacks * POSTAGE_PER_STACK
        end
    end
    for _, funding in pairs(store.renewalPostage) do
        if funding.sender == actor and funding.expiresAt > now and not funding.collected and funding.state ~= "sent" then
            reserve = reserve + funding.amount + POSTAGE_PER_STACK
        end
    end
    return reserve
end

local function relayGoldReserve()
    local amount = 0
    local counted = {}
    for id in pairs(store.relays) do
        local parcel = store.parcels[id]
        if parcel and not parcel.forwardedAt and not parcel.returnedAt
            and (parcel.sender == actor or parcel.recipient == actor) then
            local key = parcel.postageID or id
            local funding = relayPostage(parcel)
            if funding and not counted[key] then
                if parcel.recipient == actor then
                    amount = amount + funding.required
                elseif funding.amount > 0 and not funding.collected and funding.state ~= "sent" then
                    amount = amount + funding.amount + POSTAGE_PER_STACK
                end
                counted[key] = true
            end
        end
    end
    return amount + renewalGoldReserve()
end

local function planGoldRestock(postage, autoOnly)
    local account, inventory = ns.Flux.AccountInventory, ns.Flux.Inventory
    if not (store and account and account.GetGoldRestockHold and GetMoney and copperAmount(postage)) then return end
    local money = GetMoney()
    if not copperAmount(money) then return end
    local current, profiles = nil, {}
    for _, row in ipairs(account.GetCharacters()) do
        if row.current then current = row end
        profiles[row.key] = row
        if row.guid then profiles[row.guid] = row end
    end
    if not current or autoOnly and not current.goldAutoSend then return end
    local now = Storage.Now()
    local banker = current.roles.gold
    local training = account.GetGoldTrainingBudget
    local trainingBudget = training and training(current, now)
    local maximum, reserve = goldMaximum(current, trainingBudget, now), current.goldMinimum or 0
    local relayReserve = relayGoldReserve()
    reserve = reserve + relayReserve
    if maximum then maximum = math.max(maximum, relayReserve) end
    local waitingForGold = not banker and goldDemand(current, true, trainingBudget, now)
    waitingForGold = waitingForGold and waitingForGold > money
    local sweepHold = not banker and account.GetGoldRestockHold("sweep:" .. current.id)
    local sweep = not banker and maximum and money - postage > maximum
        and not (sweepHold and sweepHold.expires > now and money > sweepHold.target)
    if banker and money <= reserve + postage or not banker and not waitingForGold and not sweep then return end
    local resolve = inventory and inventory.Store and inventory.Store.ResolveAccountRecipient
    local best, donor
    for _, recipient in ipairs(Storage.Recipients({}, true)) do
        local row = profiles[recipient.profileKey] or profiles[recipient.key]
            or resolve and profiles[resolve(recipient.address)]
        if recipient.normalEligible and row and not row.current and not row.manual and not row.roles.hidden then
            local amount, target
            if not banker and row.roles.gold and (not current.goldBanker or current.goldBanker == row.id) then
                if waitingForGold and (not donor or row.priority > donor.priority
                    or row.priority == donor.priority and row.id < donor.id) then donor = row end
                if sweep then amount = money - postage - maximum end
            elseif banker and not row.roles.gold and (not row.goldBanker or row.goldBanker == current.id) then
                local budget = training and training(row, now)
                local demand = goldDemand(row, autoOnly, budget, now)
                local observed, wallet = row.goldSeenAt, row.money
                local quote = budget and row.goldTraining
                if quote and copperAmount(quote.observed) and copperAmount(quote.wallet)
                    and (not copperAmount(observed) or quote.observed > observed) then
                    observed, wallet = quote.observed, quote.wallet
                end
                if demand and copperAmount(wallet) and (not autoOnly or copperAmount(observed) and observed > 0) then
                    local hold = account.GetGoldRestockHold(row.id)
                    local blocked = hold and hold.expires > now and wallet < hold.target
                    if not blocked then
                        local journal = inventory and inventory.PendingGold
                        local incoming = journal and journal.GetTransferredGold(row.id) or 0
                        amount = math.min(demand - wallet - incoming, money - reserve - postage)
                        target = wallet + incoming + amount
                    end
                end
            end
            if amount and amount > 0 and money > postage
                and (not best or row.priority > best.priority or row.priority == best.priority and row.id < best.owner) then
                best = {address = recipient.address, name = recipient.name, owner = row.id, priority = row.priority,
                    amount = amount, target = target, sender = current.id, sweepTarget = not banker and maximum or nil}
            end
        end
    end
    return best, waitingForGold, donor, trainingBudget and trainingBudget > money
end

function Storage.GetPendingGoldRestock()
    local account = ns.Flux.AccountInventory
    local options = account and account.GetGoldRestockOptions and account.GetGoldRestockOptions()
    if options and not (options.goldMaximum or options.goldRequest or options.goldAutoRequest
        or options.goldTraining or options.roles and options.roles.gold) then return end
    local plan, waiting, donor, training = planGoldRestock(0)
    local owner = waiting and account.GetCurrentCharacterID and account.GetCurrentCharacterID()
    local hold = owner and account.GetGoldRestockHold(owner)
    return plan, waiting, donor and donor.name, hold and hold.confirmed and hold.expires > Storage.Now(), training
end

function Storage.GetGoldRestockPlan(autoOnly)
    if not (open and GetSendMailPrice and SendMailFrame and SendMailFrame:IsShown()
        and Transfer.DraftReady({}, "")) then return end
    return planGoldRestock(GetSendMailPrice(), autoOnly)
end

local function sameGoldPlan(current, plan)
    return current and plan and current.sender == plan.sender and current.owner == plan.owner
        and current.address == plan.address and current.amount == plan.amount and current.target == plan.target
        and current.sweepTarget == plan.sweepTarget
end

function Storage.StageGoldRestock(plan, autoOnly)
    local current = Storage.GetGoldRestockPlan(autoOnly)
    if not sameGoldPlan(current, plan) then
        return false, FC.L.mailStorageGoldPlanChanged
    end
    local ok, reason = stageGoldDraft(current.address, current.amount, FC.L.mailStorageGoldRestockSubject)
    if ok then goldDraft = current end
    return ok, reason
end

function Storage.OpenGoldRestock()
    if not (canSendGold() and SendMailFrame and Transfer.DraftReady({}, "")) then return end
    if not SendMailFrame:IsShown() then
        if not (MailFrameTab_OnClick and MailFrameTab2 and MailFrameTab2:IsShown())
            or OpenMailFrame and OpenMailFrame:IsShown() then return end
        MailFrameTab_OnClick(MailFrameTab2, 2)
    end
    return SendMailFrame:IsShown()
end

function Storage.PreparePendingGoldRestock()
    if goldDraft then return Storage.TryAutoGoldRestock() end
    if not Storage.OpenGoldRestock() then return end
    local plan = Storage.GetGoldRestockPlan()
    if not plan then return end
    local ok, reason = Storage.StageGoldRestock(plan)
    if ok then Storage.TryAutoGoldRestock() end
    return ok, reason
end

local function sameGoldDraft(plan)
    local name = SendMailNameEditBox and SendMailNameEditBox:GetText()
    local subject = SendMailSubjectEditBox and SendMailSubjectEditBox:GetText()
    local body = SendMailBodyEditBox and SendMailBodyEditBox:GetText()
    local copper = SendMailMoney and MoneyInputFrame_GetCopper and MoneyInputFrame_GetCopper(SendMailMoney)
    local cod = SendMailCODButton and SendMailCODButton:GetChecked()
    if issecretvalue and (issecretvalue(name) or issecretvalue(subject) or issecretvalue(body) or issecretvalue(cod)) then return end
    return name == plan.address and subject == FC.L.mailStorageGoldRestockSubject
        and (not body or body == "") and not cod and copperAmount(copper) and copper == plan.amount
        and not next(Transfer.Draft())
end

function Storage.TryAutoGoldRestock()
    local account = ns.Flux.AccountInventory
    if autoGoldAttempted or submittedGold or not (account and account.GetGoldRestockOptions
        and account.GetGoldRestockOptions().goldAutoSend and canSendGold()
        and GetSendMailMoney and GetSendMailCOD and GetSendMailPrice and hooksecurefunc) then return end
    if account.GetStorageTransferPlan and account.GetStorageTransferPlan()
        or account.GetOutgoingStacks and #account.GetOutgoingStacks() > 0 then return end
    local transfer = store.transfers[actor]
    if transfer and not transfer.paused then return end
    if not goldDraft then
        if not planGoldRestock(0, true) or not Storage.OpenGoldRestock() then return end
        local plan = Storage.GetGoldRestockPlan(true)
        if not plan or not Storage.StageGoldRestock(plan, true) then return end
    end
    if not (SendMailFrame:IsShown() and SendMailFrame.sendMode ~= "reply" and sameGoldDraft(goldDraft)
        and sameGoldPlan(planGoldRestock(GetSendMailPrice(), true), goldDraft)) then return end
    local button = SendMailMailButton or SendMailFrame.SendButton
    if not (button and button.Click and button.IsEnabled) then return end
    if SendMailFrame_CanSend then SendMailFrame_CanSend() end
    if not button:IsEnabled() then
        autoGoldChecks = (autoGoldChecks or 0) + 1
        if autoGoldChecks <= 5 then enqueue(0.10) end
        return
    end
    autoGoldAttempted = true
    local ok = pcall(button.Click, button, "LeftButton")
    if not ok then report("mailStorageSendFailed") end
    FC:Emit("GOLD_RESTOCK_CHANGED")
    return ok
end

function Storage.ObserveGoldRestockSend(address, subject)
    local account = ns.Flux.AccountInventory
    local draft = goldDraft
    goldDraft = nil
    if not draft then return end
    local money = GetSendMailMoney and GetSendMailMoney()
    local cod = GetSendMailCOD and GetSendMailCOD()
    if not (account and account.GetCurrentCharacterID() == draft.sender
        and (not issecretvalue or not issecretvalue(address) and not issecretvalue(subject))
        and address == draft.address and subject == FC.L.mailStorageGoldRestockSubject
        and copperAmount(money) and money == draft.amount and copperAmount(cod) and cod == 0
        and not next(Transfer.Draft())) then return end
    local owner, target, lifetime = draft.owner, draft.target, DAY * 30
    if not target then
        owner, target, lifetime = "sweep:" .. draft.sender, draft.sweepTarget, 300
    end
    local hold = {target = target, expires = Storage.Now() + lifetime}
    account.SetGoldRestockHold(owner, hold)
    submittedGold = {owner = owner, hold = hold}
    FC:Emit("GOLD_RESTOCK_CHANGED")
end

function Storage.ConfirmGoldRestockSend(success)
    local pending = submittedGold
    submittedGold = nil
    if not pending then return end
    local account = ns.Flux.AccountInventory
    if account.GetGoldRestockHold(pending.owner) == pending.hold then
        if success then pending.hold.confirmed = true
        else account.SetGoldRestockHold(pending.owner) end
    end
    FC:Emit("GOLD_RESTOCK_CHANGED")
end

function Storage.ClearGoldRestockDraft()
    goldDraft, submittedGold = nil, nil
end

function Storage.ValidateQueuedDeposit(recipient, items, ordinary, relay, composition, typedRecipient)
    if not canAct() or networkBusy() or not SendMail then return false, FC.L.mailStorageUnavailable end
    if ordinary and composition and composition.cod ~= 0 then return false, FC.L.mailStorageBatchCOD end
    if not Transfer.DraftReady({}, recipient, ordinary and composition) then return false, FC.L.mailStorageDraftBusy end
    if ordinary then
        local address = typedRecipient and SendMailNameEditBox and SendMailNameEditBox:GetText()
        if type(address) == "string" and not (issecretvalue and issecretvalue(address)) and address == recipient then
            return true
        end
        local draftItems = (not composition or composition.money == 0) and items or nil
        if normalRecipient(recipient, draftItems) then return true end
        return false, FC.L.mailStorageUnknownCharacter
    end
    local selected, count = depositRecipient(recipient, items)
    if not selected then
        return false, count == 0 and FC.L.mailStorageNoEligibleAlt or FC.L.mailStorageUnknownCharacter
    end
    if relay then
        local _, _, problem = selfRelayBudget(selected, 0, #items)
        if problem then return false, FC.L[problem] end
    end
    return true
end

local function deposit(recipient, relay)
    if not canAct() or networkBusy() or not SendMail then return report("mailStorageUnavailable") end
    if Transfer.HasMoney() then return report("mailStorageBankOnly") end
    if not Transfer.CanAfford() then return report("mailStorageNoMoney") end
    local items = Transfer.Draft()
    if not next(items) then return report("mailStorageMissingAttachments") end
    local stackCount = 0
    for _, item in pairs(items) do
        if not item.identity or not item.count or item.count < 1 then
            return report("mailStorageAwaitingRefresh")
        end
        stackCount = stackCount + 1
    end
    local selected, count = depositRecipient(recipient, items, relay, stackCount)
    if not selected then
        return report((count == 0 or relay and not recipient) and "mailStorageNoEligibleAlt" or "mailStorageUnknownCharacter")
    end
    local funding, postageID, problem
    if relay then
        funding, postageID, problem = selfRelayBudget(selected, stackCount)
        if problem then return report(problem) end
    end
    local target = selected.key
    local endpoint = store.characters[target] or {}
    endpoint.name, endpoint.address, endpoint.realm = selected.name, selected.address, selected.realm
    endpoint.client, endpoint.region, endpoint.faction = selected.client, selected.region, selected.faction
    endpoint.ruleset, endpoint.networkRealm = selected.ruleset, selected.networkRealm
    endpoint.sameAccount = true
    endpoint.provisional = target:find(CONTACT_KEY, 1, true) == 1 or nil
    store.characters[target] = endpoint
    local id = nextID()
    local ledger = ns.Flux.AcquisitionCosts
    local owner = ledger and ledger.GetCurrentOwner and ledger.GetCurrentOwner()
    local recipientOwner = not relay and owner and ledger.OwnerForGUID and ledger.OwnerForGUID(target)
    if not relay and owner and not recipientOwner then
        local account = ns.Flux.AccountInventory
        local targetRow = account and account.ResolveMailRecipient and account.ResolveMailRecipient(selected.address, true)
        recipientOwner = targetRow and targetRow.costOwner
    end
    local storageCostReference = recipientOwner and recipientOwner ~= owner and "storage-deposit:" .. id
    local costDraft
    if owner and (relay or storageCostReference) then
        local amounts, wireItems = {}, {}
        for _, item in pairs(items) do
            local identity = ledger.GetIdentity(item.identity)
            if identity then amounts[identity] = (amounts[identity] or 0) + item.count end
            wireItems[item.identity] = (wireItems[item.identity] or 0) + item.count
        end
        if next(amounts) then
            local reference = relay and relayCostReference(id) or storageCostReference
            local proof = ledger.GetMailCostProof and ledger.GetMailCostProof(reference, amounts)
            costDraft = {owner = owner, recipient = recipientOwner, items = amounts, proof = proof}
            if proof then costDraft.wireItems, costDraft.stackCount = wireItems, stackCount end
        end
    end
    store.parcels[id] = { sender = actor, recipient = target, createdAt = Storage.Now(), relay = relay or nil,
        relayCostDraft = relay and costDraft or nil, storageCostDraft = not relay and costDraft or nil,
        storageCostReference = storageCostReference or nil,
        relayPostage = funding, postageID = postageID }
    if relay then store.relays[id] = true end
    if not send(id) then
        store.parcels[id] = nil
        store.relays[id] = nil
        return report("mailStorageSendFailed")
    end
    report("mailStorageSending")
    return true
end

function Storage.Deposit(recipient) return deposit(recipient, false) end
function Storage.DepositSelf(relayRecipient) return deposit(relayRecipient, true) end

local normalSendRequest

function Storage.CancelNormalSend()
    if normalSendRequest and normalSendRequest.timer then normalSendRequest.timer:Cancel() end
    normalSendRequest = nil
end

local function normalDraft()
    return {
        subject = SendMailSubjectEditBox and SendMailSubjectEditBox:GetText(),
        body = SendMailBodyEditBox and SendMailBodyEditBox:GetText(),
        money = SendMailMoney and MoneyInputFrame_GetCopper and MoneyInputFrame_GetCopper(SendMailMoney),
        cod = SendMailCODButton and SendMailCODButton:GetChecked(),
        items = Transfer.Draft(),
    }
end

local function sameNormalDraft(draft)
    local live = normalDraft()
    for _, key in ipairs({ "subject", "body", "money", "cod" }) do
        if issecretvalue and (issecretvalue(live[key]) or issecretvalue(draft[key])) or live[key] ~= draft[key] then return false end
    end
    for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
        local item, expected = live.items[slot], draft.items[slot]
        if item and expected then
            if not item.identity or issecretvalue and (issecretvalue(item.count) or issecretvalue(expected.count))
                or item.identity ~= expected.identity or item.count ~= expected.count then return false end
        elseif item or expected then
            return false
        end
    end
    return true
end

function Storage.SendNormal(recipient)
    if not (open and store and SendMailFrame and SendMailFrame:IsShown() and SendMailNameEditBox
        and type(recipient) == "string") or pending or commandPending() or networkBusy()
        or externalMailboxOwner() or InCombatLockdown and InCombatLockdown() then return false end
    local draftItems = not Transfer.HasMoney() and Transfer.Draft()
    local character = normalRecipient(recipient, draftItems)
    if not character then return report("mailStorageUnknownCharacter") end
    local address = character.address
    if normalSendRequest and normalSendRequest.address == address then return true end
    Storage.CancelNormalSend()
    SendMailNameEditBox:SetText(address)
    local draft = normalDraft()
    if not ((not (issecretvalue and issecretvalue(draft.subject)) and draft.subject and draft.subject ~= "")
        or (not (issecretvalue and issecretvalue(draft.body)) and draft.body and draft.body ~= "")
        or Transfer.HasMoney() or next(draft.items)) then return true end
    local button = SendMailMailButton
    if not button then return false, FC.L.mailStorageSendFailed end
    if type(SendMailFrame_CanSend) == "function" then SendMailFrame_CanSend() end
    if button:IsEnabled() then
        button:Click()
        return true
    end
    if not (C_Timer and (C_Timer.NewTimer or C_Timer.After) and SendMailNameEditBox.GetText) then return true end
    draft.address = address
    local account = ns.Flux.AccountInventory
    local reviewed = account and account.GetStorageSendGuard and account.GetStorageSendGuard()
    normalSendRequest = draft
    local checks = 0
    local function schedule(delay, callback)
        if C_Timer.NewTimer then draft.timer = C_Timer.NewTimer(delay, callback)
        else C_Timer.After(delay, callback) end
    end
    local function trySend()
        if normalSendRequest ~= draft then return end
        draft.timer = nil
        local current = SendMailNameEditBox and SendMailNameEditBox.GetText and SendMailNameEditBox:GetText()
        if not (open and SendMailFrame and SendMailFrame:IsShown() and SendMailMailButton == button
            and not (issecretvalue and issecretvalue(current)) and current == address and sameNormalDraft(draft))
            or pending or networkBusy() or externalMailboxOwner() or InCombatLockdown and InCombatLockdown() then
            Storage.CancelNormalSend()
            return
        end
        if not commandPending() and button:IsEnabled() then
            Storage.CancelNormalSend()
            if reviewed and not reviewed(address) then report("mailStorageQueueChanged"); return end
            button:Click()
        else
            checks = checks + 1
            if checks < 5 then schedule(0.10, trySend)
            else Storage.CancelNormalSend(); report("mailStorageSendFailed") end
        end
    end
    schedule(0, trySend)
    return true
end

function Storage.CreateRequestSubject(recipient)
    if not (open and store and Wire and type(recipient) == "string") then return end
    local sender = store.characters[actor]
    if not sender then return end
    local address = mailboxAddress(recipient, sender.realm)
    if not address then return end
    for _, character in ipairs(Storage.Recipients({})) do
        if sameAddress(address, character.address) then
            return Wire.Encode(nextID(), "S", sender.address, character.address)
        end
    end
end

local function observedAttachment(index, slot)
    local name, itemID, texture, count = GetInboxItem(index, slot)
    if issecretvalue and (issecretvalue(name) or issecretvalue(itemID)
        or issecretvalue(texture) or issecretvalue(count)) then return end
    if name or itemID or texture or type(count) == "number" and count > 0 then
        local link = GetInboxItemLink(index, slot)
        local identity = Transfer.Identity(link)
        if identity and type(count) == "number" and count >= 1 and count % 1 == 0 then
            return true, identity, count, itemID, link
        end
        return
    end
    if HasInboxItem then
        local present = HasInboxItem(index, slot)
        if issecretvalue and issecretvalue(present) or present == true then return end
    end
    return false
end

local function liveAttachment(id, slot)
    local index, attachments, _, _, coverage = find(id)
    if not index then return nil, nil, nil, nil, coverage end
    if issecretvalue and issecretvalue(attachments) then return index end
    local occupied, identity, count = observedAttachment(index, slot)
    return index, identity, count, attachments, nil, occupied
end

local function attachmentChanged(item, identity, count, before, after, occupied)
    -- Only a verified unchanged slot allows a failed attempt to be reissued.
    if occupied == false then return true end
    if not occupied or issecretvalue and issecretvalue(after) then return end
    local hasCount = type(after) == "number"
    local decreased = type(before) == "number" and hasCount and after < before
    if identity ~= item.identity and decreased then return true end
    if identity == item.identity and count == item.count and not decreased
        and (hasCount or type(before) ~= "number") then return false end
end

local function readEnvelope(id, witnessed, requireEmpty)
    local index, attachments, _, _, coverage = find(id)
    if not index then
        if confirmsAbsence(coverage, witnessed) then return EMPTY end
        return
    end
    if issecretvalue and issecretvalue(attachments) then return end
    if attachments ~= nil and (type(attachments) ~= "number" or attachments < 0 or attachments > RECEIVE_LIMIT) then return end
    if requireEmpty and attachments and attachments > 0 then return end
    local items = {}
    local expected = attachments or 0
    for slot = 1, RECEIVE_LIMIT do
        local occupied, identity, count, itemID, link = observedAttachment(index, slot)
        if occupied == nil then return end
        if occupied then
            -- A header can report fewer attachments while its slots are still updating.
            if #items >= expected then return end
            items[#items + 1] = {
                parcelID = id, slot = slot, itemID = itemID, identity = identity, link = link, count = count,
            }
        end
    end
    if #items == expected then return expected == 0 and EMPTY or items, index end
end

function Storage.FindCollectibleAttachment(itemID, needed, accepts)
    if not open or not ready or pending then return end
    local now, rows = Storage.Now(), collectible[itemID]
    if not rows or rows.untilTime <= now then return end
    needed = tonumber(needed) or 0
    local candidates, largest, capacity = {}, {}, {}
    for _, row in ipairs(rows) do
        local entry, item = row.entry, row.item
        local index = positions[entry.id]
        local parcel = store.parcels[entry.id]
        if index and entry.expiresAt > now and parcel and not parcel.portableUnverified and not parcel.renewing then
            candidates[#candidates + 1] = row
            largest[item.identity] = math.max(largest[item.identity] or 0, item.count)
        end
    end
    local best, score, position
    for _, row in ipairs(candidates) do
        local item, index = row.item, positions[row.entry.id]
        local value = item.count <= needed and item.count or -item.count
        if not best or value > score or (value == score and (index < position
            or (index == position and item.slot < best.item.slot))) then
            if capacity[item.identity] == nil then
                capacity[item.identity] = Transfer.StackCapacity(item, largest[item.identity]) or false
            end
            if (not capacity[item.identity] or item.count <= capacity[item.identity])
                and (not accepts or accepts(item.count, item.link)) then
                best, score, position = row, value, index
            end
        end
    end
    if not best then return end
    local item = best.item
    local index, identity, count = liveAttachment(best.entry.id, item.slot)
    if index and identity == item.identity and count == item.count then
        return { index = index, slot = item.slot, count = count, storageID = best.entry.id, identity = identity,
            link = item.link }
    end
    scanNeeded = true
    enqueue()
end

local function take(id, item, transfer, index, attachments)
    if not index then index, attachments = find(id) end
    if not index or issecretvalue and issecretvalue(attachments) then return end
    local _, identity, count = observedAttachment(index, item.slot)
    if not index or identity ~= item.identity or count ~= item.count then return end
    local command = {
        kind = "take", id = id, slot = item.slot, item = item, attachments = attachments, transfer = transfer,
    }
    if not transfer then
        local ledger, parcel = ns.Flux.AcquisitionCosts, store.parcels[id]
        if ledger and parcel then
            local receiver = ledger.GetCurrentOwner()
            local costIdentity = ledger.GetIdentity(item.identity)
            if relayDelivery(parcel) then
                local manifest = parcel.relayCostSources and parcel.relayCostSources[costIdentity]
                if receiver and manifest and parcel.recipient == actor then
                    command.cost = {receiver = receiver, before = Transfer.BagCount(item.identity),
                        relay = true, identity = costIdentity}
                end
            elseif parcel.storageCostReference then
                local shipment = ledger.GetMailTransfer(parcel.storageCostReference)
                local origin = shipment and shipment.items[costIdentity]
                local returned = byID[id] and byID[id].returned == true
                if receiver and origin and origin.remaining >= item.count
                    and receiver == (returned and shipment.sender or shipment.recipient) then
                    command.cost = {receiver = receiver, before = Transfer.BagCount(item.identity),
                        reference = parcel.storageCostReference, shipment = shipment, returned = returned,
                        identity = costIdentity, remaining = origin.remaining}
                end
            else
                local sender = ledger.OwnerForGUID(parcel.sender)
                if receiver and sender and receiver ~= sender then
                    local summary = ledger.GetStockSummary(item.identity, sender)
                    if summary and summary.known + summary.unknown > 0 then
                        command.cost = {sender = sender, receiver = receiver, before = Transfer.BagCount(item.identity)}
                    end
                end
            end
        end
    end
    if transfer then
        transfer.withdrawal = {
            parcelID = id, item = item, attachments = attachments, before = Transfer.BagCount(item.identity),
        }
    end
    if begin(command, TakeInboxItem, index, item.slot) then return true end
    if transfer then transfer.withdrawal = nil end
end

local function remainingSourceItems(transfer, id)
    local planned, wanted = {}, {}
    local first = #transfer.taken + 1
    for index = first, #transfer.items do
        local candidate = transfer.items[index]
        if candidate.parcelID ~= id then break end
        planned[#planned + 1], wanted[candidate.identity] = candidate, true
    end
    return planned, first, wanted
end

local function lootEnvelope(transfer, item)
    local id = item.parcelID
    local sources = transfer.pickupSources or transfer.sources
    if not (Envelope and AutoLootMailItem and Transfer.FreeBagSlots and id
        and sources and (sources[id] or transfer.pickupAll and sources[id] ~= nil)
        and not (transfer.singleOnly and transfer.singleOnly[id])) then return end
    local planned, first, wanted = remainingSourceItems(transfer, id)
    if #planned < 2 then return end
    if (Transfer.FreeBagSlots() or 0) < #planned
        and (not Transfer.FitStacks or Transfer.FitStacks(planned) ~= #planned) then return end
    local remaining, index = readEnvelope(id)
    local removed = remaining and Envelope.Compare(planned, remaining)
    if not index or not removed or #removed > 0 then return end
    transfer.envelopeWithdrawal = {
        id = id, first = first, items = planned, before = Transfer.BagStock(wanted),
    }
    if begin({ kind = "take-envelope", id = id, transfer = transfer }, AutoLootMailItem, index) then return true end
    transfer.envelopeWithdrawal = nil
end

function Storage.Take(id, slot)
    if not canAct() or networkBusy() then return report("mailStorageUnavailable") end
    local entry = byID[id]
    local active = store.transfers[actor]
    if not entry or entry.relay or includesSource(active, id) then return false end
    for _, item in ipairs(entry.items) do
        if item.slot == slot and item.identity and item.count then
            if take(id, item) then return true end
            return report("mailStoragePickupFailed")
        end
    end
    return false
end

-- Nil leaves an ordinary attachment for the calling worker. False means
-- a managed attachment was selected but its live proof changed.
function Storage.TakeForSupply(attachment)
    local id, parcel, returned = attachment.storageID
    local index, attachments = attachment.index
    if id then
        if not canAct() then return false end
        index, attachments, parcel, returned = find(id)
        if not index then return false end
    else
        id, parcel, returned, attachments = header(index)
        if not id then return nil end
        if not canAct() then return false end
    end
    if includesSource(store.transfers[actor], id) then return false end
    local entry = collectibleEntry(id, parcel, returned)
    if not entry then return false end
    for _, item in ipairs(entry.items) do
        if item.slot == attachment.slot and item.count == attachment.count and item.identity
            and (not attachment.identity or item.identity == attachment.identity) then
            local capacity = Transfer.StackCapacity(item, item.count)
            if capacity and item.count > capacity then return false end
            return take(id, item, nil, index, attachments) == true
        end
    end
    return false
end

local function returnable(index)
    return ReturnInboxItem and InboxItemCanDelete and not InboxItemCanDelete(index)
end

local function startReturn(entry, requested)
    if store.parcels[entry.id].portableUnverified then return false end
    local index, attachments = find(entry.id)
    if not index or not returnable(index) then return end
    if attachments ~= #entry.items then
        scanNeeded = true
        enqueue(0)
        return
    end
    if begin({ kind = "return", id = entry.id, stacks = attachments }, ReturnInboxItem, index) then
        setRenewing(store.parcels[entry.id], requested and "manual" or true)
        return true
    end
end

local bagWaitItems
local function waitForBagMetadata(item)
    local id = item.itemID
    if not id and type(item.identity) == "string" then id = tonumber(item.identity:match("^item:(%d+)")) end
    if type(id) ~= "number" or id <= 0 then return end
    bagWaitItems = bagWaitItems or {}
    bagWaitItems[id] = true
end

local function stackCounts(items)
    local quantities = {}
    for _, item in ipairs(items) do quantities[item.identity] = (quantities[item.identity] or 0) + item.count end
    return quantities
end

local function newShipment(recipient, sources, forward, rows)
    local id = nextID()
    local relaySources
    if forward then
        relaySources = {}
        for sourceID, exhausted in pairs(sources) do
            if exhausted then relaySources[#relaySources + 1] = sourceID end
        end
    end
    local ledger = forward and ns.Flux.AcquisitionCosts
    local manifest
    if ledger then
        manifest = {}
        for _, item in ipairs(rows) do
            local identity = ledger.GetIdentity(item.identity)
            if identity then
                local group = manifest[identity] or {}
                manifest[identity] = group
                local source = item.parcelID
                group[source] = (group[source] or 0) + item.count
            end
        end
    end
    local sourceParcel = not forward and rows[1] and store.parcels[rows[1].parcelID]
    store.parcels[id] = { sender = actor, recipient = recipient, createdAt = Storage.Now(),
        relaySources = relaySources, relayCostSources = manifest,
        storageCostReference = sourceParcel and sourceParcel.storageCostReference or nil }
    return id
end

local function nativePickupRows(drafts, last)
    local byParcel, order, items, sources = {}, {}, {}, {}
    for index = 1, last do
        for _, row in ipairs(drafts[index]) do
            local id = row.parcelID
            if not byParcel[id] then
                byParcel[id] = {}
                order[#order + 1] = id
            end
            local group = byParcel[id]
            group[#group + 1] = row
        end
    end
    for _, id in ipairs(order) do
        local group, entry = byParcel[id], byID[id]
        if not entry then return end
        table.sort(group, function(a, b) return a.slot > b.slot end)
        sources[id] = #group == #entry.items
        for _, row in ipairs(group) do items[#items + 1] = row end
    end
    return items, sources
end

local function bulkDraftPrefix(drafts)
    local left, closed, incomplete = {}, {}, 0
    for index, draft in ipairs(drafts) do
        for _, row in ipairs(draft) do
            local id = row.parcelID
            if left[id] == nil then
                local entry = byID[id]
                if not entry then return end
                left[id] = #entry.items
                incomplete = incomplete + 1
            end
            left[id] = left[id] - 1
            if left[id] == 0 then incomplete = incomplete - 1 end
            if left[id] < 0 then return end
        end
        if index > 1 and incomplete == 0 then closed[#closed + 1] = index end
    end
    -- A closed prefix contains every row of each touched source, so every pickup can be native bulk.
    local low, high, best, pickup, sources = 1, #closed
    while low <= high do
        local middle = math.floor((low + high) / 2)
        local rows, manifest = nativePickupRows(drafts, closed[middle])
        if rows and Transfer.FitStacks(rows) == #rows then
            best, pickup, sources, low = closed[middle], rows, manifest, middle + 1
        else
            high = middle - 1
        end
    end
    return pickup, sources, best
end

local function copyAmounts(amounts)
    local copy = {}
    for identity, quantity in pairs(amounts) do copy[identity] = quantity end
    return copy
end

local function describeDrafts(drafts, last, pickup)
    local held, left, result = stackCounts(pickup), {}, {}
    for _, row in ipairs(pickup) do left[row.parcelID] = (left[row.parcelID] or 0) + 1 end
    for index = 1, last do
        local rows, sources = drafts[index], {}
        result[index] = { rows = rows, sources = sources, carried = index > 1 and copyAmounts(held) or nil }
        for _, row in ipairs(rows) do
            local id, identity = row.parcelID, row.identity
            left[id] = left[id] - 1
            sources[id] = left[id] == 0
            local quantity = held[identity] - row.count
            held[identity] = quantity > 0 and quantity or nil
        end
    end
    return result
end

local function queueCarriedDrafts(transfer, drafts, recipient, forward)
    for index = 2, #drafts do
        local draft = drafts[index]
        local shipment = {
            source = draft.rows[1].parcelID, sources = draft.sources, items = draft.rows, taken = draft.rows,
            carried = draft.carried, baseline = transfer.baseline,
            outgoing = newShipment(recipient, draft.sources, forward, draft.rows),
        }
        transfer.followOn = shipment
        transfer = shipment
    end
end

local function sameDraftAmounts(first, second)
    local wanted, offered = stackCounts(first), stackCounts(second)
    for identity, count in pairs(wanted) do
        if offered[identity] ~= count then return false end
        offered[identity] = nil
    end
    return not next(offered)
end

local function renewalWaiting(id)
    local renewal = store.renewalReturns[id]
    local funding = renewal and store.renewalPostage[renewal.funding]
    return funding and funding.state and not funding.collected and funding.expiresAt > Storage.Now()
end

local function observeRenewalWallet(wallet)
    local character = store.characters[actor]
    character.renewalWallet, character.renewalWalletAt = wallet, Storage.Now()
end

local function noteRenewalShortfall(wallet)
    observeRenewalWallet(wallet)
    for _, renewal in pairs(store.renewalReturns) do
        if renewal.recipient == actor then
            local funding = store.renewalPostage[renewal.funding]
            if funding and funding.collected then renewal.funding = nil end
        end
    end
end

local function startTransfer(entry, forward, reusePlan, fixedSource, routePlanning)
    local candidates = mailboxLanes and mailboxLanes[entry.id] or entries
    local now = Storage.Now()
    local sourceParcel = store.parcels[entry.id]
    local returningRelay = not forward and relayDelivery(sourceParcel)
    local returningStoredCosts = not forward and sourceParcel and sourceParcel.storageCostReference ~= nil
    local function eligible(candidate)
        local relay = store.parcels[candidate.id]
        if not relay or relay.portableUnverified or completedWork and completedWork[candidate.id] then return false end
        if not forward then
            if returningRelay and candidate.id ~= entry.id or not returningRelay and relayDelivery(relay) then return false end
            if returningStoredCosts and candidate.id ~= entry.id
                or not returningStoredCosts and relay.storageCostReference then return false end
            return not renewalWaiting(candidate.id)
        end
        local funding = relayPostage(relay)
        if funding and funding.amount > 0 and not funding.collected then return false end
        return store.relays[candidate.id] and not relay.forwardedAt
    end
    if not eligible(entry) then
        if renewalWaiting(entry.id) and status ~= FC.L.mailStorageRenewalPostageWaiting then
            report("mailStorageRenewalPostageWaiting")
        end
        return false
    end
    local sortBatch = not fixedSource and (forward or entry.returned and not entry.relay)
    local plan = sortBatch and Packing.PlanRoute and Packing.PlanRoute(entry, candidates, SEND_LIMIT, now, eligible, routePlanning)
    local items, sources
    if plan and #plan > 0 then
        items, sources = nativePickupRows(plan, 1)
    else
        items, sources = Packing.Plan(entry, candidates, SEND_LIMIT, now, eligible, sortBatch)
    end
    if not items or #items == 0 then return false end
    local originalWidth = #items
    local fit = Transfer.FitStacks and Transfer.FitStacks(items)
    if fit == 0 or (entry.relay and entry.returned or returningRelay) and fit and fit < #items then
        local affected = fit == 0 and 1 or #items
        for index = 1, affected do waitForBagMetadata(items[index]) end
        if status ~= FC.L.mailStorageNoBagRoom then
            report("mailStorageNoBagRoom")
            if entry.relay then notifyRelay() end
        end
        return false
    elseif fit and fit < #items then
        local remainingSources = {}
        for index = 1, fit do
            local id = items[index].parcelID
            remainingSources[id] = sources[id]
        end
        for index = #items, fit + 1, -1 do
            local id = items[index].parcelID
            if remainingSources[id] ~= nil then remainingSources[id] = false end
            items[index] = nil
        end
        sources = remainingSources
    end
    local bulk, planned, pickupSources
    if sortBatch and AutoLootMailItem and Envelope and Transfer.FitStacks then
        if plan and #items == originalWidth then
            local last
            bulk, pickupSources, last = bulkDraftPrefix(plan)
            if bulk then
                planned = describeDrafts(plan, last, bulk)
                items, sources = planned[1].rows, planned[1].sources
            end
        end
        if not bulk and Packing.FastWholePlan and Packing.GroupingScore then
            local score = Packing.GroupingScore(items)
            local commands, bulkSources = 0, {}
            for _, item in ipairs(items) do
                local id = item.parcelID
                if not sources[id] or not bulkSources[id] then commands = commands + 1 end
                if sources[id] then bulkSources[id] = true end
            end
            if commands > 1 then
                local head = byID[items[1].parcelID] or entry
                local fast, fastSources, fastCommands = Packing.FastWholePlan(head, candidates, #items, now, eligible, score)
                if fast and #fast == #items and fastCommands < commands
                    and Packing.GroupingScore(fast) >= score and (not plan or sameDraftAmounts(items, fast))
                    and Transfer.FitStacks(fast) == #fast then
                    items, sources = fast, fastSources
                end
            end
        end
    end
    if reusePlan then
        for id in pairs(pickupSources or sources) do
            local index, attachments = find(id)
            if not index or not byID[id] or attachments ~= byID[id].count then return false, true end
        end
    end
    local renewal = entry.returned and not entry.relay and GetSendMailPrice and GetSendMailPrice() == POSTAGE_PER_STACK
    local wallet = (forward or renewal) and GetMoney and GetMoney()
    local postage = POSTAGE_PER_STACK * #(bulk or items)
    if copperAmount(wallet) and wallet < postage then
        if renewal then
            noteRenewalShortfall(wallet)
            if status ~= FC.L.mailStorageRenewalPostageWaiting then report("mailStorageRenewalPostageWaiting") end
        else
            requestRelayPostage(entry.id, postage, wallet)
            if status ~= FC.L.mailStorageNoMoney and status ~= FC.L.mailStorageRelayPostageWaiting then
                report("mailStorageNoMoney")
                notifyRelay()
            end
        end
        return false
    end
    local transfer = { source = items[1].parcelID or entry.id, sources = sources, items = items, taken = {} }
    if forward or #items ~= #entry.items or sources[entry.id] ~= true then
        transfer.outgoing = newShipment(entry.sender, sources, forward, items)
    end
    if bulk then
        -- Collect complete source parcels, then stage the verified stacks in sorted drafts.
        transfer.items, transfer.pickupAll, transfer.draftTarget = bulk, true, stackCounts(items)
        transfer.pickupSources = pickupSources
    end
    transfer.baseline = Transfer.BagStock(stackCounts(transfer.items))
    if planned then queueCarriedDrafts(transfer, planned, entry.sender, forward) end
    if not entry.relay then
        for id in pairs(pickupSources or sources) do setRenewing(store.parcels[id], true) end
    end
    store.transfers[actor], bagWaitItems = transfer, nil
    report(nil)
    enqueue(0)
    return true
end

function Storage.Renew(id)
    if not canAct() or networkBusy() then return report("mailStorageUnavailable") end
    if store.parcels[id] and store.parcels[id].portableUnverified then return report("mailStorageVerifyAlt") end
    local entry = byID[id]
    if not entry or entry.relay or not entry.complete or #entry.items == 0 or #entry.items > SEND_LIMIT then
        return report("mailStorageAwaitingRefresh")
    end
    if entry.returned then
        if store.transfers[actor] or not Transfer.DraftReady({}) then return report("mailStorageDraftBusy") end
        local parcel = store.parcels[id]
        setRenewing(parcel, "manual")
        recordRenewalReturn(id, parcel.recipient, actor, #entry.items, entry.expiresAt)
        if startTransfer(entry, nil, nil, true) then return true end
        if status == FC.L.mailStorageRenewalPostageWaiting then return false, status end
        return report("mailStorageParcelExpired")
    end
    if startReturn(entry, true) then return true end
    return report("mailStorageUnavailable")
end

local staged = {}
local stagedOwner, reopeningDraft, attachmentDeadline
local postSendStock, postSendDeadline
function Storage.IsBusy()
    local transfer = store and store.transfers[actor]
    return open == true and (pending ~= nil or (#staged > 0 and transfer and not transfer.paused)) or false
end
_G.FluxLogistics_IsStorageMailBusy = Storage.IsBusy

local function pauseTransfer(transfer, reason, keepDraft)
    if not keepDraft then
        Transfer.Unstage(staged)
        staged = {}
        transfer.staged, transfer.attaching = nil, nil
        transfer.postSendStock = nil
        stagedOwner, reopeningDraft, attachmentDeadline = nil, nil, nil
    end
    transfer.paused, transfer.pauseReason = true, reason
    retryRequested, unlockDeadline, retryNotBefore = nil, nil, nil
    local transient = reason == "mailStoragePickupFailed" and not transfer.withdrawal or reason == "mailStorageSendFailed"
    if transient and not transfer.sending then
        local attempt = (tonumber(transfer.retriedNoChange) or 0) + 1
        local delay = retryDelays[attempt]
        if delay then
            transfer.retriedNoChange = attempt
            retryRequested = true
            retryNotBefore = (GetTime and GetTime() or Storage.Now()) + delay
            enqueue(delay)
        end
    end
    report(reason)
    if store.relays[transfer.source] then notifyRelay() end
end

local function recordReceipts(transfer, items, before)
    local alreadyTaken = stackCounts(transfer.taken)
    local verified = transfer.verifiedBaseline or {}
    transfer.verifiedBaseline = verified
    for _, item in ipairs(items) do
        local identity = item.identity
        if not alreadyTaken[identity] and verified[identity] == nil then
            verified[identity] = before[identity] or 0
        end
        transfer.taken[#transfer.taken + 1] = { identity = identity, count = item.count }
    end
end

local function reconcileWithdrawal(transfer, witnessed, removed)
    local withdrawal = transfer.withdrawal
    if not withdrawal then return true end
    local item = withdrawal.item
    if not removed then
        local index, identity, count, attachments, coverage, occupied =
            liveAttachment(withdrawal.parcelID or transfer.source, item.slot)
        if index and not attachmentChanged(item, identity, count, withdrawal.attachments, attachments, occupied) then return false end
        if not index and not confirmsAbsence(coverage, witnessed) then return false end
    end
    if Transfer.BagCount(item.identity) - withdrawal.before < item.count then return false end
    recordReceipts(transfer, {item}, {[item.identity] = withdrawal.before})
    transfer.withdrawal = nil
    return true
end

local function reconcileEnvelope(transfer, witnessed, allowPartial, requireProgress)
    local proof = transfer.envelopeWithdrawal
    if not proof then return true end
    local live = proof.empty and EMPTY or readEnvelope(proof.id, witnessed, not allowPartial)
    if not (live and Envelope) then return false end
    if #live == 0 then proof.empty = true end
    local removed, remaining = Envelope.Compare(proof.items, live)
    if not removed or (#remaining > 0 and (not allowPartial or requireProgress and #removed == 0)) then return false end
    local expected = stackCounts(removed)
    if next(expected) then
        local carried = Transfer.BagStock(expected)
        for identity, count in pairs(expected) do
            if (carried[identity] or 0) - (proof.before[identity] or 0) < count then return false end
        end
    end
    local items = {}
    for index = 1, proof.first - 1 do items[index] = transfer.items[index] end
    for _, item in ipairs(removed) do
        items[#items + 1] = item
    end
    if #removed > 0 then recordReceipts(transfer, removed, proof.before) end
    for _, item in ipairs(remaining) do items[#items + 1] = item end
    for index = proof.first + #proof.items, #transfer.items do items[#items + 1] = transfer.items[index] end
    if #remaining > 0 and #removed == 0 then
        -- Fall back to individual attachments only when a bulk attempt made no progress.
        transfer.singleOnly = transfer.singleOnly or {}
        transfer.singleOnly[proof.id] = true
    end
    transfer.items, transfer.envelopeWithdrawal = items, nil
    return true
end

local function recoverInterruptedEnvelope(transfer, item)
    local id = item.parcelID
    -- Older versions could discard a bulk receipt before the client exposed the pickup.
    -- Only recover an attempted, unexpired source when its exact missing stacks are in the bags.
    if not (id and Envelope and transfer.baseline and transfer.singleOnly and transfer.singleOnly[id]) then return end
    local parcel = store.parcels[id]
    local expiresAt = parcel and (parcel.returnedAt and parcel.returnExpiresAt or parcel.expectedReturnAt)
    if not expiresAt or expiresAt <= Storage.Now() then return end
    local planned, first, wanted = remainingSourceItems(transfer, id)
    local before, collected = {}, stackCounts(transfer.taken)
    for identity in pairs(wanted) do
        before[identity] = (transfer.baseline[identity] or 0) + (collected[identity] or 0)
    end
    transfer.envelopeWithdrawal = { id = id, first = first, items = planned, before = before }
    if reconcileEnvelope(transfer, false, true, true) then
        transfer.singleOnly[id] = nil
        return true
    end
    transfer.envelopeWithdrawal = nil
end

local function repairLegacyBaseline(transfer)
    -- Older relays could plan their next batch while the bag API still included a just-sent draft.
    -- Only rebase an intact, fully verified batch created immediately after a confirmed shipment.
    if transfer.verifiedBaseline or transfer.pauseReason ~= "mailStorageResumeFailed"
        or transfer.sending or transfer.attaching or transfer.withdrawal or transfer.envelopeWithdrawal
        or #transfer.taken == 0 or #transfer.taken ~= #transfer.items
        or not store.relays[transfer.source] or not Transfer.DraftReady(EMPTY) then return end
    local outgoing = transfer.outgoing
    local shipment = outgoing and store.parcels[outgoing]
    if not shipment or shipment.sender ~= actor or type(shipment.createdAt) ~= "number" then return end
    local taken, planned = stackCounts(transfer.taken), stackCounts(transfer.items)
    local carried = Transfer.BagStock(taken)
    local corrected, neededRepair = {}, false
    for identity, quantity in pairs(taken) do
        local extra = (carried[identity] or 0) - quantity
        if planned[identity] ~= quantity or extra < 0 then return end
        local baseline = transfer.baseline and transfer.baseline[identity] or 0
        corrected[identity] = math.min(baseline, extra)
        neededRepair = neededRepair or corrected[identity] < baseline
    end
    for identity in pairs(planned) do if not taken[identity] then return end end
    if not neededRepair then return end
    for id, parcel in pairs(store.parcels) do
        if id ~= outgoing and parcel.sender == actor and parcel.recipient == shipment.recipient
            and type(parcel.relaySources) == "table" and type(parcel.sentAt) == "number"
            and parcel.sentAt <= shipment.createdAt and shipment.createdAt - parcel.sentAt <= 5 then
            transfer.verifiedBaseline = corrected
            return
        end
    end
end

local function verifyBags(transfer, draft)
    local needed = stackCounts(transfer.taken)
    local draftTarget = transfer.draftTarget
    if transfer.carried then
        -- Later drafts keep quantity totals for the reserved stock without duplicating source rows.
        draftTarget = needed
        needed = copyAmounts(transfer.carried)
    end
    local outgoing = draftTarget and {}
    if outgoing then
        for identity, count in pairs(draftTarget) do outgoing[identity] = count end
    end
    for _, item in ipairs(draft or staged) do
        if not needed[item.identity] then return end
        needed[item.identity] = needed[item.identity] - item.count
        if outgoing then
            local quantity = outgoing[item.identity]
            if not quantity or quantity < item.count then return end
            outgoing[item.identity] = quantity - item.count
        end
    end
    local carried, slots = Transfer.BagStock(needed, true)
    for identity, count in pairs(needed) do
        local baseline = transfer.verifiedBaseline and transfer.verifiedBaseline[identity]
        if baseline == nil then baseline = transfer.baseline and transfer.baseline[identity] or 0 end
        if count < 0 or (carried[identity] or 0) < count + baseline then return end
    end
    return outgoing or needed, slots, carried
end

local function settleDraft(transfer)
    if stagedOwner ~= transfer then
        staged = transfer.staged or {}
        stagedOwner, transfer.staged = transfer, staged
        reopeningDraft, attachmentDeadline = #staged > 0 or transfer.attaching ~= nil, nil
    end
    if reopeningDraft and Transfer.DraftReady(EMPTY) and verifyBags(transfer, EMPTY) then
        -- Closing the mailbox may return an owned draft to the bags.
        staged, reopeningDraft, attachmentDeadline = {}, nil, nil
        transfer.staged, transfer.attaching = staged, nil
    end
    local intent = transfer.attaching
    if not intent then
        if reopeningDraft and Transfer.DraftReady(staged) then reopeningDraft = nil end
        return true
    end
    local confirmed = Transfer.ConfirmAttachment(staged, intent)
    if confirmed then
        transfer.attaching, reopeningDraft, attachmentDeadline = nil, nil, nil
        if status == FC.L.mailStorageDraftVerifying then
            report(nil)
            if store.relays[transfer.source] then notifyRelay() end
        end
        return true
    end
    if confirmed == false then
        pauseTransfer(transfer, "mailStorageDraftBusy", true)
        return false
    end
    local now = GetTime and GetTime() or Storage.Now()
    attachmentDeadline = attachmentDeadline or now + 1
    if now >= attachmentDeadline and Transfer.DraftReady(staged) and verifyBags(transfer) then
        transfer.attaching, reopeningDraft, attachmentDeadline = nil, nil, nil
        return true
    end
    if status ~= FC.L.mailStorageDraftVerifying then
        report("mailStorageDraftVerifying")
        if store.relays[transfer.source] then notifyRelay() end
    end
    if transfer.paused then retryRequested = true end
    enqueue(now < attachmentDeadline and 0.06 or 0.5)
    return false
end

local function readyToAttach(needed, slots)
    for identity, count in pairs(needed) do
        local unlocked = 0
        for _, slot in ipairs(slots[identity] or EMPTY) do unlocked = unlocked + slot.count end
        if unlocked < count then return false end
    end
    return true
end

local function continueTransfer(transfer)
    if not settleDraft(transfer) then return end
    if waitForPickup() then return end
    if not Transfer.DraftReady(staged) then
        if status ~= FC.L.mailStorageDraftBusy then report("mailStorageDraftBusy") end
        return
    end
    if transfer.withdrawal and not reconcileWithdrawal(transfer) then
        pauseTransfer(transfer, "mailStorageResumeFailed")
        return
    end
    if transfer.envelopeWithdrawal and not reconcileEnvelope(transfer, false, true) then
        pauseTransfer(transfer, "mailStoragePickupFailed")
        return
    end
    local item = transfer.items[#transfer.taken + 1]
    if item then
        if lootEnvelope(transfer, item) then return end
        if not take(item.parcelID or transfer.source, item, transfer) then
            if recoverInterruptedEnvelope(transfer, item) then
                enqueue(0)
            else
                pauseTransfer(transfer, "mailStoragePickupFailed")
            end
        end
        return
    end
    local needed, slots, carried = verifyBags(transfer)
    if not needed then pauseTransfer(transfer, "mailStorageResumeFailed"); return end
    if not readyToAttach(needed, slots) then
        local clock = GetTime and GetTime() or Storage.Now()
        unlockDeadline = unlockDeadline or clock + 2
        if clock < unlockDeadline then
            if status ~= FC.L.mailStorageBagLocked then report("mailStorageBagLocked") end
            enqueue(0.06)
        else
            pauseTransfer(transfer, "mailStorageBagLocked")
        end
        return
    end
    unlockDeadline = nil
    if not transfer.postSendStock then
        transfer.postSendStock = {}
        for identity, quantity in pairs(needed) do
            transfer.postSendStock[identity] = (carried[identity] or 0) - quantity
        end
    end
    local identities = {}
    for identity in pairs(needed) do identities[#identities + 1] = identity end
    table.sort(identities)
    for _, identity in ipairs(identities) do
        local count = needed[identity]
        while count > 0 do
            local attached, awaiting = Transfer.Attach(staged, { identity = identity, count = count }, slots[identity], transfer)
            if awaiting then enqueue(0); return end
            if not attached then pauseTransfer(transfer, "mailStorageResumeFailed"); return end
            count = count - attached
        end
    end
    if not Transfer.DraftReady(staged) then pauseTransfer(transfer, "mailStorageDraftBusy"); return end
    if not Transfer.CanAfford() then
        transfer.postage = GetSendMailPrice and GetSendMailPrice()
        local wallet = GetMoney and GetMoney()
        if store.renewalReturns[transfer.source] and copperAmount(wallet) then noteRenewalShortfall(wallet) end
        requestRelayPostage(transfer.source, transfer.postage, wallet)
        pauseTransfer(transfer, "mailStorageNoMoney")
        return
    end
    local renewalWallet, renewalPostage
    if store.renewalReturns[transfer.source] and GetMoney and GetSendMailPrice then
        local wallet, postage = GetMoney(), GetSendMailPrice()
        if copperAmount(wallet) and copperAmount(postage) and postage > 0 and wallet >= postage then
            renewalWallet, renewalPostage = wallet, postage
        end
    end
    if send(transfer.outgoing or transfer.source, transfer, renewalWallet, renewalPostage) then
        transfer.sending = true
        report(store.relays[transfer.source] and transfer.outgoing and "mailStorageRelayForwarding" or "mailStorageSending")
    else
        pauseTransfer(transfer, "mailStorageSendFailed")
    end
end

local function resumeTransfer(transfer)
    if not settleDraft(transfer) then return false end
    if not Transfer.DraftReady(staged) then return report("mailStorageDraftBusy") end
    local funding = relayPostage(store.parcels[transfer.source])
    if funding and funding.amount > 0 and not funding.collected then return false end
    if transfer.pauseReason == "mailStorageNoMoney" and transfer.postage and GetMoney and GetMoney() < transfer.postage then
        requestRelayPostage(transfer.source, transfer.postage, GetMoney())
        return false
    end
    if transfer.withdrawal then
        local item = transfer.withdrawal.item
        local index, identity, count, attachments, _, occupied = liveAttachment(transfer.withdrawal.parcelID or transfer.source, item.slot)
        if index and attachmentChanged(item, identity, count, transfer.withdrawal.attachments, attachments, occupied) == false then
            transfer.withdrawal = nil
        elseif not reconcileWithdrawal(transfer) then
            return false
        end
    end
    if transfer.envelopeWithdrawal and not reconcileEnvelope(transfer, false, true) then return false end
    repairLegacyBaseline(transfer)
    local item = transfer.items[#transfer.taken + 1]
    if item and recoverInterruptedEnvelope(transfer, item) then item = transfer.items[#transfer.taken + 1] end
    if item and Transfer.FitStacks and Transfer.FitStacks({item}) == 0 then
        waitForBagMetadata(item)
        return report("mailStorageNoBagRoom")
    end
    bagWaitItems = nil
    transfer.paused, transfer.pauseReason, transfer.postage, nextAction = nil, nil, nil, nil
    report(nil)
    if store.relays[transfer.source] then notifyRelay() end
    continueTransfer(transfer)
    return true
end

function Storage.Resume()
    if not canAct() or networkBusy() then return report("mailStorageUnavailable") end
    local transfer = store.transfers[actor]
    if not transfer or not transfer.paused or transfer.sending then return report("mailStorageResumeFailed") end
    return resumeTransfer(transfer)
end

function Storage.ResumeRelay(id)
    local transfer = store and store.transfers[actor]
    if not includesSource(transfer, id) or not store.relays[id] then return false end
    return Storage.Resume()
end

function Storage.RecordRelayCostPickup(parcelID, receiver, items)
    local ledger = ns.Flux.AcquisitionCosts
    local parcel = store and store.parcels[parcelID]
    if not (ledger and receiver and parcel and parcel.recipient == actor and not parcel.portableUnverified
        and relayDelivery(parcel) and type(parcel.relayCostSources) == "table"
        and ledger.GetCurrentOwner() == receiver) then return false end
    local known, copper, credited = 0, 0, {}
    for identity, left in pairs(items) do
        local sources = parcel.relayCostSources[identity]
        if type(sources) == "table" then
            local origins = {}
            for id, quantity in pairs(sources) do
                if quantity > 0 then origins[#origins + 1] = id end
            end
            table.sort(origins)
            for _, id in ipairs(origins) do
                local take = math.min(left, sources[id])
                local reference = relayCostReference(id)
                local shipment = ledger.GetMailTransfer(reference)
                local origin = shipment and shipment.selfRelay and shipment.items[identity]
                if origin and origin.remaining >= take then
                    local moved, amount, value = ledger.ReceiveMailTransfer(reference, receiver, false, {
                        [identity] = {before = origin.remaining, quantity = take},
                    })
                    if moved then
                        credited[identity] = (credited[identity] or 0) + take
                        known, copper = known + (amount or 0), copper + (value or 0)
                    end
                end
                sources[id], left = sources[id] - take, left - take
                if left == 0 then break end
            end
        end
    end
    local account = ns.Flux.AccountInventory
    if next(credited) and account and account.RecordStorageTransferReceipt then
        local sender, recipient = store.characters[parcel.sender], store.characters[parcel.recipient]
        account.RecordStorageTransferReceipt({reference = parcelID, delivery = "storage", bags = credited,
            shipment = {senderAddress = sender and sender.address, recipientAddress = recipient and recipient.address}},
            known, known > 0 and copper or nil)
    end
    return true
end

local function resolve()
    if not pending or commandPending() and not (not open and outgoingCommand(pending) and pending.success) then return end
    local command = pending
    local now = Storage.Now()
    local failed = now >= command.deadline or command.failed
        and (not command.failedAt or (GetTime and GetTime() or now) - command.failedAt >= 0.25)
    if command.kind == "postage-send" then
        local funding = postageRoute(command.id)
        if not funding then pending = nil; return end
        local wallet, attached = GetMoney(), GetSendMailMoney()
        local sent = command.success or command.succeeded and not command.failed and copperAmount(wallet)
            and wallet <= command.before - funding.amount - command.price and copperAmount(attached) and attached == 0
        if not sent and not failed then return end
        pending = nil
        if sent then
            funding.state = "sent"
            report(nil)
        else
            funding.state = not command.failed and "unresolved" or nil
            local money = GetSendMailMoney and GetSendMailMoney()
            if command.failed and copperAmount(money) and money == funding.amount then SetSendMailMoney(0) end
            report(command.failed and "mailStorageRelayPostageSendWaiting" or "mailStorageRelayPostageUnresolved")
        end
        notifyRelay()
    elseif command.kind == "postage-take" then
        local money = GetMoney()
        local _, _, sender, subject, amount, cod, _, count, _, returned, _, _, gm = GetInboxHeaderInfo(command.index)
        local stillPresent = matchRelayPostage(sender, subject, amount, cod, count, returned, gm) == command.id
        local funding = postageRoute(command.id)
        if not funding then pending = nil; return end
        if funding.collected or command.succeeded and not stillPresent and copperAmount(money)
            and money >= command.before + funding.amount then
            pending = nil
            confirmPostage(funding)
            report(nil)
        elseif failed then
            pending = nil
            report("mailStorageRelayPostageWaiting")
        end
    elseif command.kind == "take-envelope" then
        if reconcileEnvelope(command.transfer, command.succeeded, command.succeeded or command.failed or failed, not failed) then
            pending, command.transfer.retriedNoChange = nil, nil
            report(nil)
        elseif failed then
            pending = nil
            pauseTransfer(command.transfer, "mailStoragePickupFailed")
        end
    elseif command.kind == "take" then
        local index, identity, count, attachments, coverage, occupied = liveAttachment(command.id, command.slot)
        local removed = index and attachmentChanged(command.item, identity, count, command.attachments, attachments, occupied)
            or not index and confirmsAbsence(coverage, command.succeeded)
        if removed and (not command.transfer or reconcileWithdrawal(command.transfer, command.succeeded, true)) then
            local cost = command.cost
            if cost and not command.failed then
                if command.succeeded and cost.before
                    and Transfer.BagCount(command.item.identity) >= cost.before + command.item.count then
                    if cost.relay then
                        Storage.RecordRelayCostPickup(command.id, cost.receiver, {[cost.identity] = command.item.count})
                    elseif cost.reference then
                        local quantity = command.item.count
                        local settled, known, copper = ns.Flux.AcquisitionCosts.ReceiveMailTransfer(
                            cost.reference, cost.receiver, cost.returned,
                            {[cost.identity] = {before = cost.remaining, quantity = quantity}})
                        local account = ns.Flux.AccountInventory
                        if settled and account and account.RecordStorageTransferReceipt then
                            account.RecordStorageTransferReceipt({reference = cost.reference, shipment = cost.shipment,
                                returned = cost.returned, bags = {[cost.identity] = quantity}, delivery = "storage"}, known, copper)
                        end
                    else
                        ns.Flux.AcquisitionCosts.ReconcileShipment({
                            id = "storage:" .. command.id .. ":" .. command.slot, at = now,
                            confirmed = true, source = "mail-storage", owner = cost.sender,
                            destination = cost.receiver, identity = command.item.identity, quantity = command.item.count,
                        })
                    end
                elseif not failed then
                    return
                end
            end
            pending = nil
            if command.transfer then command.transfer.retriedNoChange = nil end
            report(nil)
        elseif failed then
            pending = nil
            if command.transfer then
                if not removed then command.transfer.withdrawal = nil end
                pauseTransfer(command.transfer, "mailStoragePickupFailed")
            else
                report("mailStoragePickupFailed")
                nextAction = Storage.Now() + 15
            end
        end
    elseif command.kind == "return" then
        local index, _, _, _, coverage = find(command.id)
        if not index and confirmsAbsence(coverage, command.succeeded) then
            if store.mailboxes[actor] then store.mailboxes[actor][command.id] = nil end
            local parcel = store.parcels[command.id]
            recordRenewalReturn(command.id, actor, parcel.sender, command.stacks, now + 30 * DAY)
            if completedWork then completedWork[command.id], advanceMailboxWork = true, true end
            pending = nil
            scanNeeded = true
            enqueue(0)
            report("mailStorageReturned")
        elseif failed then
            setRenewing(store.parcels[command.id], nil)
            pending = nil
            nextAction = Storage.Now() + 15
            report("mailStorageUnavailable")
        end
    else
        local sent = command.success or open and command.succeeded and not command.failed and not next(Transfer.Draft())
        if not sent and not failed then return end
        local transfer = command.transfer
        pending = nil
        if sent then
            if command.renewalWallet then
                local wallet = GetMoney()
                -- Send confirmation can precede the wallet update.
                if not copperAmount(wallet) or wallet == command.renewalWallet then
                    wallet = command.renewalWallet - command.renewalPostage
                end
                observeRenewalWallet(wallet)
            end
            local parcel = store.parcels[command.id]
            local relayChanged = recordSend(parcel, command.id, Storage.Now(), transfer)
            recordFreeSlots(store.characters[actor])
            if transfer then
                store.transfers[actor], staged = transfer.followOn, {}
                stagedOwner, reopeningDraft, attachmentDeadline = nil, nil, nil
                postSendStock = transfer.postSendStock
                postSendDeadline = (GetTime and GetTime() or Storage.Now()) + 0.75
                if completedWork then
                    advanceMailboxWork = not transfer.followOn
                    for sourceID, exhausted in pairs(transfer.sources or {[transfer.source] = true}) do
                        if exhausted then
                            completedWork[sourceID] = true
                        else
                            advanceMailboxWork = false
                        end
                    end
                end
                scanNeeded = true
                enqueue(0)
                if open and SetSendMailShowing and (not SendMailFrame or not SendMailFrame:IsShown()) then
                    SetSendMailShowing(false)
                end
            end
            report(nil)
            if relayChanged then notifyRelay() end
        elseif transfer then
            -- An intact outgoing draft or an explicit failure confirms it is safe to retry.
            -- Otherwise the recipient's next scan confirms delivery.
            if command.failed or (#staged > 0 and Transfer.DraftReady(staged)) then transfer.sending = nil end
            pauseTransfer(transfer, "mailStorageSendFailed", transfer.sending)
        else
            local relayChanged = store.relays[command.id]
            if command.failed then
                store.parcels[command.id], store.relays[command.id] = nil, nil
            end
            report("mailStorageSendFailed")
            if relayChanged then notifyRelay() end
        end
    end
end

local function collectRelayPostage()
    if not (postageInInbox and TakeInboxMoney and GetMoney and canAct() and not networkBusy()) then return end
    for id, index in pairs(postageInInbox) do
        if not postageAttempts["take:" .. id] then
            local _, _, sender, subject, money, cod, _, count, _, returned, _, _, gm = GetInboxHeaderInfo(index)
            local before = GetMoney()
            if matchRelayPostage(sender, subject, money, cod, count, returned, gm) == id and copperAmount(before) then
                postageAttempts["take:" .. id] = true
                if begin({ kind = "postage-take", id = id, index = index, before = before }, TakeInboxMoney, index) then
                    return true
                end
            end
        end
    end
end

local function issuePostage(id, funding, recipientKey, wallet, price)
    if not funding or funding.amount <= 0 or funding.state or funding.collected or postageAttempts[id] then return end
    local alt = store.characters[recipientKey]
    local recipient = alt and normalRecipient(alt.address)
    if not recipient or wallet < funding.amount + price then return end
    postageAttempts[id] = true
    SetSendMailMoney(funding.amount)
    local attached = GetSendMailMoney()
    if copperAmount(attached) and attached == funding.amount then
        -- An unknown outcome remains reserved across reloads.
        funding.state = "unresolved"
        if begin({kind = "postage-send", id = id, before = wallet, price = price},
            SendMail, recipient.address, POSTAGE_PREFIX .. id, "") then return true end
        funding.state = nil
    end
    SetSendMailMoney(0)
    report("mailStorageRelayPostageSendWaiting")
end

local function planRenewalPostage(account, now)
    local needed, reserved, assigned = {}, {}, {}
    for id, renewal in pairs(store.renewalReturns) do
        if renewal.expiresAt <= now then
            store.renewalReturns[id] = nil
        else
            local funding = store.renewalPostage[renewal.funding]
            local recipient = renewal.recipient
            local planned = funding and funding.expiresAt > now
            if renewal.sender == actor and (not planned or not funding.state and not funding.collected) then
                local group = needed[recipient]
                if not group then group = { stacks = 0, parcels = {} }; needed[recipient] = group end
                group.stacks = group.stacks + renewal.stacks
                group.parcels[#group.parcels + 1] = renewal
                if planned then group.id = group.id or renewal.funding end
                renewal.funding = nil
            elseif planned then
                reserved[recipient] = (reserved[recipient] or 0) + renewal.stacks * POSTAGE_PER_STACK
                if not assigned[renewal.funding] and not funding.collected then
                    reserved[recipient] = reserved[recipient] - funding.amount
                end
                assigned[renewal.funding] = true
            end
        end
    end
    for id, funding in pairs(store.renewalPostage) do
        if not assigned[id] and (funding.collected or funding.expiresAt <= now or not funding.state) then
            store.renewalPostage[id] = nil
        end
    end
    for key, group in pairs(needed) do
        local alt = store.characters[key]
        local row = alt and account and account.ResolveGoldMailRecipient and account.ResolveGoldMailRecipient(alt.address)
        local balance = row and row.money
        if alt and alt.renewalWalletAt and (not row or (row.goldSeenAt or 0) <= alt.renewalWalletAt) then
            balance = alt.renewalWallet
        end
        if alt and normalRecipient(alt.address) then
            local required = group.stacks * POSTAGE_PER_STACK
            local available = (copperAmount(balance) and balance or 0) - (reserved[key] or 0)
            local amount = math.max(0, required - math.max(0, available))
            if amount > 0 then
                local id = group.id or nextID()
                local expiresAt = 0
                for _, renewal in ipairs(group.parcels) do
                    renewal.funding = id
                    expiresAt = math.max(expiresAt, renewal.expiresAt)
                end
                store.renewalPostage[id] = { sender = actor, recipient = key, amount = amount, expiresAt = expiresAt }
            end
        end
    end
end

local function sendRelayPostage(planRenewals)
    if not (SetSendMailMoney and GetSendMailMoney and GetMoney and GetSendMailPrice and SendMail
        and canSendGold() and Transfer.DraftReady(EMPTY) and not store.transfers[actor]) then return end
    local account = ns.Flux.AccountInventory
    if account and account.GetOutgoingStacks and #account.GetOutgoingStacks() > 0 then return end
    local wallet, price = GetMoney(), GetSendMailPrice()
    if not copperAmount(wallet) or not copperAmount(price) or price ~= POSTAGE_PER_STACK then return end
    for id in pairs(store.relays) do
        local parcel = store.parcels[id]
        if parcel and parcel.sender == actor and parcel.sentAt and not parcel.returnedAt and not parcel.forwardedAt then
            local funding = relayPostage(parcel)
            if funding and issuePostage(funding.id or parcel.postageID or id, funding, parcel.recipient, wallet, price) then return true end
        end
    end
    if not planRenewals or not (next(store.renewalReturns) or next(store.renewalPostage)) then return end
    local now = Storage.Now()
    planRenewalPostage(account, now)
    for id, funding in pairs(store.renewalPostage) do
        if funding.sender == actor and funding.expiresAt > now
            and issuePostage(id, funding, funding.recipient, wallet, price) then return true end
    end
end

local function awaitMail()
    if not pending then return false end
    local remaining = pending.deadline + 2 - Storage.Now()
    if remaining <= 0 and status ~= FC.L.mailStorageNativeBusy then
        local transfer = pending.transfer
        report("mailStorageNativeBusy")
        if transfer and store.relays[transfer.source] then notifyRelay() end
    end
    enqueue(remaining > 8 and 0.06 or remaining > 0 and 0.15 or 0.5)
    return true
end

local function awaitPostSendBags()
    if not postSendStock then return false end
    local clock = GetTime and GetTime() or Storage.Now()
    if clock < postSendDeadline then
        local observed = Transfer.BagStock(postSendStock)
        for identity, expected in pairs(postSendStock) do
            if (observed[identity] or 0) > expected then enqueue(0.06); return true end
        end
    end
    postSendStock, postSendDeadline = nil, nil
    return false
end

process = function()
    if not open then return end
    local external = externalMailboxOwner()
    local transfer = store.transfers[actor]
    if not ready then
        -- A money-only send does not need an inbox scan. Existing relay work
        -- still gets its inbox opportunity before we touch the composer.
        resolve()
        if not awaitMail() and not sendRelayPostage() and not transfer and not next(store.relays) then
            Storage.TryAutoGoldRestock()
        end
        return
    end
    if bankEntriesExpiry then
        local now = Storage.Now()
        if bankEntriesExpiry <= now and refreshBankEntries(now) then notify() end
        if bankEntriesExpiry then enqueue(bankEntriesExpiry - now) end
    end
    -- In-flight work verifies its live envelope and bag delta. Rebuild the
    -- rest of the inbox after this batch yields or finishes.
    if transfer and not transfer.paused and (not transfer.sending or pending and pending.transfer == transfer) then
        resolve()
        if awaitMail() or awaitPostSendBags() then return end
        transfer = store.transfers[actor]
        if transfer and not transfer.paused and not transfer.sending then
            if canAct() and not networkBusy() then
                continueTransfer(transfer)
            elseif not external and (not InCombatLockdown or not InCombatLockdown()) then
                enqueue(0.15)
            end
            return
        end
    end
    if transfer and transfer.paused and not transfer.sending and retryRequested then
        local remaining = retryNotBefore and retryNotBefore - (GetTime and GetTime() or Storage.Now())
        if remaining and remaining > 0 then
            enqueue(remaining)
        elseif canAct() and not networkBusy() then
            retryRequested, retryNotBefore = nil, nil
            if resumeTransfer(transfer) then return end
        elseif not external and (not InCombatLockdown or not InCombatLockdown()) then
            enqueue(0.15)
        end
    end
    if awaitPostSendBags() then return end
    if pending and pending.kind == "take" then
        -- A single pickup can verify its live slot while the native inbox settles.
        resolve()
        if awaitMail() then return end
    end
    local reusePlan = advanceMailboxWork and scanNeeded and not transfer and not pending and not ordersDirty
        and canAct() and not networkBusy()
    advanceMailboxWork = nil
    local restartScan = scanNeeded and not reusePlan
    if restartScan then scanNeeded, scanState = nil, nil end
    if restartScan or scanState then
        local finished, refreshItems = scan()
        if not finished then enqueue(0); return end
        if bankEntriesExpiry then enqueue(bankEntriesExpiry - Storage.Now()) end
        if Packing.BuildMailboxPlan then
            if mailboxPlanEntries ~= entries then
                mailboxWork, mailboxLanes = Packing.BuildMailboxPlan(entries)
                mailboxPlanEntries = entries
            end
            completedWork = {}
        end
        if refreshItems then scanNeeded = true; enqueue() end
        local followup = FC.logistics
        ordersDirty = Storage.HasCollectibleStock()
            or followup and followup.IsLocalMailPickupPending and followup.IsLocalMailPickupPending()
    end
    resolve()
    if awaitMail() or awaitPostSendBags() then return end
    if postageInInbox and next(postageInInbox) and waitForPickup() then return end
    if collectRelayPostage() or sendRelayPostage() then return end
    local now = Storage.Now()
    transfer = store.transfers[actor]
    if not transfer and #entries == 0 and not ordersDirty then
        if not sendRelayPostage(true) then Storage.TryAutoGoldRestock() end
        return
    end
    if nextAction and nextAction > now then enqueue(nextAction - now); return end
    if not canAct() then
        if not external and (not InCombatLockdown or not InCombatLockdown()) then enqueue(0.75) end
        return
    end
    local orders = FC.logistics
    if ordersDirty then
        if waitForPickup() then return end
        ordersDirty = nil
        if orders and orders.CollectStorageSupply and orders.CollectStorageSupply() then
            ordersDirty = true
            if orders.IsLocalMailPickupPending and not orders.IsLocalMailPickupPending() then enqueue(0)
            else enqueue(0.5) end
            return
        end
    end
    if networkBusy() then
        if transfer or #entries > 0 then enqueue(1) end
        return
    end
    if transfer and not transfer.paused and not transfer.sending then
        continueTransfer(transfer)
        return
    end
    local autoRenew = store.autoRenew ~= false
    local nextRenewal, routePlanning
    if not transfer then bagWaitItems = nil end
    for _, entry in ipairs(mailboxWork or entries) do
        if (not completedWork or not completedWork[entry.id]) and entry.complete and #entry.items > 0 and #entry.items <= SEND_LIMIT
            and entry.expiresAt and entry.expiresAt > now then
            if entry.returned then
                local requested = store.parcels[entry.id].renewing == "manual"
                if (autoRenew or requested or store.relays[entry.id]) and not transfer and Transfer.DraftReady({}) then
                    if not requested and not entry.relay and not routePlanning then routePlanning = {} end
                    local started, stale = startTransfer(entry, nil, reusePlan, requested, routePlanning)
                    if started then return end
                    if stale then enqueue(0); return end
                end
            elseif entry.relay then
                if store.relays[entry.id] and not transfer and Transfer.DraftReady({}) then
                    if not routePlanning then routePlanning = {} end
                    local started, stale = startTransfer(entry, true, reusePlan, nil, routePlanning)
                    if started then return end
                    if stale then enqueue(0); return end
                end
            elseif autoRenew then
                local waiting = entry.expiresAt - RENEW_BEFORE - now
                if waiting <= 0 then
                    if reusePlan then
                        local index, attachments = find(entry.id)
                        if not index or attachments ~= entry.count then enqueue(0); return end
                    end
                    if startReturn(entry) then return end
                elseif not nextRenewal or waiting < nextRenewal then
                    nextRenewal = waiting
                end
            end
        end
    end
    if not transfer then
        if sendRelayPostage(true) then return end
        Storage.TryAutoGoldRestock()
    end
    if reusePlan then enqueue(0)
    elseif nextRenewal then enqueue(math.min(nextRenewal, DAY)) end
end

local openOnlyEvents = {
    "BAG_UPDATE_DELAYED", "ITEM_LOCK_CHANGED", "CURSOR_UPDATE", "GET_ITEM_INFO_RECEIVED",
    "PLAYER_REGEN_ENABLED", "PLAYER_MONEY",
}

local function relayIsExpected()
    for id in pairs(store.relays) do
        local parcel = store.parcels[id]
        if parcel and not parcel.forwardedAt and (parcel.sender == actor or parcel.recipient == actor) then return true end
    end
end

local function wakeTransfer(trigger)
    if not open or not ready then return end
    local transfer = store.transfers[actor]
    if transfer and transfer.paused and not transfer.sending then
        local reason = transfer.pauseReason
        if not reason or reason == "mailStoragePickupFailed" and (trigger == "BAG_UPDATE_DELAYED"
                or trigger == "ITEM_LOCK_CHANGED" or trigger == "PLAYER_REGEN_ENABLED")
            or reason == "mailStorageNoMoney" and trigger == "PLAYER_MONEY"
            or reason == "mailStorageBagLocked" and (trigger == "ITEM_LOCK_CHANGED" or trigger == "BAG_UPDATE_DELAYED")
            or reason == "mailStorageResumeFailed" and (trigger == "draft" or trigger == "CURSOR_UPDATE"
                or trigger == "BAG_UPDATE_DELAYED" or trigger == "ITEM_LOCK_CHANGED" or trigger == "MAIL_SEND_INFO_UPDATE")
            or reason == "mailStorageSendFailed" and (trigger == "draft" or trigger == "PLAYER_MONEY"
                or trigger == "PLAYER_REGEN_ENABLED" or trigger == "BAG_UPDATE_DELAYED")
            or reason == "mailStorageDraftBusy" then
            retryRequested = true
        end
    end
    if transfer or hasReturned or hasRelay
        or (trigger == "draft" or trigger == "PLAYER_MONEY" or trigger == "MAIL_SEND_INFO_UPDATE"
            or trigger == "PLAYER_REGEN_ENABLED") and (relayIsExpected() or next(store.renewalReturns))
        or goldDraft and not autoGoldAttempted and trigger == "MAIL_SEND_INFO_UPDATE" then enqueue(0) end
end

local hookedDraftFields = false
local function watchDraftFields()
    if hookedDraftFields or not SendMailNameEditBox or not SendMailNameEditBox.HookScript then return end
    hookedDraftFields = true
    for _, box in pairs({ SendMailNameEditBox, SendMailSubjectEditBox, SendMailBodyEditBox }) do
        if box.HookScript then box:HookScript("OnTextChanged", function() wakeTransfer("draft") end) end
    end
end

local function registerEvent(frame, eventName)
    if ns.Flux.Events and ns.Flux.Events.SafeRegister then
        return ns.Flux.Events.SafeRegister(frame, eventName)
    end
    if not C_EventUtils or not C_EventUtils.IsEventValid or C_EventUtils.IsEventValid(eventName) then
        frame:RegisterEvent(eventName)
        return true
    end
end

local function importLogisticsStorage(legacy, layout, closing)
    local imported, status = FC.ImportLegacy(legacy, layout)
    if status == "mailbox-open" then
        deferredLegacyStorage = {legacy = legacy, layout = layout}
        Storage.migrationStatus = "waiting-for-mailbox-close"
        return true, Storage.migrationStatus
    end
    deferredLegacyStorage = nil
    Storage.migrationStatus = status
    if status == "imported" and store then
        renewalCount = nil
        FC:Emit("MAIL_STORAGE_STOCK_CHANGED")
        if not closing then notifyRelay() end
    end
    return imported, status
end

local function event(frame, eventName, itemID, itemSuccess)
    if not store or not store.characters[actor] then return end
    if eventName == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" or eventName == "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" then
        local types = Enum and Enum.PlayerInteractionType
        if not types or types.MailInfo == nil or itemID ~= types.MailInfo then return end
        eventName = eventName == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" and "MAIL_SHOW" or "MAIL_CLOSED"
    end
    if pending and outgoingCommand(pending) then
        if eventName == "MAIL_SEND_SUCCESS" then
            pending.success = true
            if not open then resolve(); return end
            enqueue(0)
        elseif eventName == "MAIL_FAILED" and not open and itemID == nil then
            pending.failed = true
            resolve()
            return
        end
    end
    if eventName == "PLAYER_LOGOUT" then
        recordFreeSlots(store.characters[actor])
        if RelayChoice then RelayChoice.RecordLogout(store.characters[actor], open == true, Storage.Now()) end
    elseif eventName == "UPDATE_PENDING_MAIL" then
        if scanState then scanState.known = false end
        setUnreadOrdinary(nil)
    elseif eventName == "MAIL_SHOW" then
        if open then watchDraftFields(); return end
        autoGoldAttempted, autoGoldChecks = nil, nil
        postageAttempts, postageInInbox = {}, nil
        cancelWake()
        open, ready, status = true, false, nil
        scanNeeded, scanState, ordersDirty, bagWaitItems = nil, nil, nil, nil
        local transfer = store.transfers[actor]
        retryRequested = transfer ~= nil
        if transfer then transfer.retriedNoChange = nil end
        local proof = transfer and transfer.envelopeWithdrawal
        if pending and outgoingCommand(pending)
            or transfer and not transfer.sending and not transfer.withdrawal
                and (proof and proof.empty or not proof and #transfer.taken == #transfer.items) then
            -- A settled inbox can have no update to deliver. Recheck the bags for saved pickups.
            ready = true
            enqueue(0)
        end
        if relayIsExpected() then enqueue(0) end
        watchDraftFields()
        recordFreeSlots(store.characters[actor])
        if RelayChoice then RelayChoice.RecordMailbox(store.characters[actor], store.mailboxLocations, Storage.Now()) end
        local registered = {}
        for _, name in ipairs(openOnlyEvents) do
            if registerEvent(frame, name) then registered[#registered + 1] = name end
        end
        frame.fluxOpenEvents = registered
        notify()
        FC:Emit("GOLD_RESTOCK_CHANGED")
        if next(store.relays) then notifyRelay() end
    elseif eventName == "MAIL_CLOSED" then
        if not open then return end
        Storage.CancelNormalSend()
        open, ready = false, false
        recordFreeSlots(store.characters[actor])
        cancelWake()
        if frame.fluxOpenEvents and frame.UnregisterEvent then
            for _, name in ipairs(frame.fluxOpenEvents) do frame:UnregisterEvent(name) end
        end
        frame.fluxOpenEvents = nil
        if pending and outgoingCommand(pending) and pending.success then resolve() end
        if pending and not outgoingCommand(pending) then pending = nil end
        staged, nextAction = {}, nil
        stagedOwner, reopeningDraft, attachmentDeadline = nil, nil, nil
        postSendStock, postSendDeadline = nil, nil
        scanNeeded, scanState, ordersDirty, retryRequested, unlockDeadline, bagWaitItems = nil, nil, nil, nil, nil, nil
        retryNotBefore = nil
        hasReturned, hasRelay, hasIncomplete = nil, nil, nil
        entries, bankEntries, byID, positions, loaded, total = {}, {}, {}, {}, 0, 0
        bankEntriesExpiry = nil
        mailboxWork, mailboxLanes, mailboxPlanEntries, completedWork, advanceMailboxWork = nil, nil, nil, nil, nil
        local wasCollectible = collectibleUntil > 0
        rebuildCollectible()
        if wasCollectible then FC:Emit("MAIL_STORAGE_STOCK_CHANGED") end
        if deferredLegacyStorage and not pending then
            importLogisticsStorage(deferredLegacyStorage.legacy, deferredLegacyStorage.layout, true)
        end
        notify()
        FC:Emit("GOLD_RESTOCK_CHANGED")
        if next(store.relays) then notifyRelay() end
    elseif open and eventName == "MAIL_INBOX_UPDATE" then
        local first = not ready
        ready, scanNeeded = true, true
        local transfer = store.transfers[actor]
        if transfer and transfer.paused and not transfer.sending
            and (transfer.withdrawal or transfer.envelopeWithdrawal or transfer.pauseReason == "mailStoragePickupFailed") then
            retryRequested = true
        end
        if first or pending or transfer or ordersDirty or relayIsExpected() then enqueue(0) else enqueue() end
    elseif open and ready and eventName == "GET_ITEM_INFO_RECEIVED" then
        if scanState then
            scanState.itemInfoUpdated = true
        elseif hasIncomplete then
            scanNeeded = true
            enqueue()
        end
        if itemSuccess ~= false and type(itemID) == "number" and bagWaitItems and bagWaitItems[itemID] then
            bagWaitItems[itemID] = nil
            if not next(bagWaitItems) then bagWaitItems = nil end
            local transfer = store.transfers[actor]
            if transfer and transfer.paused and not transfer.sending then retryRequested = true end
            wakeTransfer(eventName)
        end
    elseif open and ready then
        if eventName == "MAIL_FAILED" and pending then
            pending.failed = true
            if pending.kind == "take" or pending.kind == "take-envelope" then
                -- A per-item refusal can arrive before a bulk pickup's other bag and inbox updates.
                pending.failedAt = pending.failedAt or (GetTime and GetTime() or Storage.Now())
            end
        end
        if eventName == "MAIL_SUCCESS" and pending then
            pending.succeeded = true
            if pending.kind ~= "send" then scanNeeded = true end
        end
        if eventName == "BAG_UPDATE_DELAYED" and Storage.HasCollectibleStock() then
            ordersDirty = true
        end
        if eventName == "BAG_UPDATE_DELAYED" or eventName == "MAIL_SEND_INFO_UPDATE" or eventName == "MAIL_SEND_SUCCESS"
            or eventName == "CURSOR_UPDATE" or eventName == "PLAYER_MONEY" or eventName == "PLAYER_REGEN_ENABLED"
            or eventName == "ITEM_LOCK_CHANGED" then
            wakeTransfer(eventName)
        end
        if pending or ordersDirty or eventName == "PLAYER_REGEN_ENABLED" then enqueue(0) end
    end
end

local function identifyConfirmedAlt(character)
    for key, contact in pairs(store.characters) do
        if key ~= actor and contact.provisional and sameAddress(contact.address, character.address)
            and contact.client == character.client and contact.region == character.region
            and (character.client ~= "forever" or sameAddress(contact.ruleset, character.ruleset)
                or not contact.ruleset and not character.ruleset) then
            -- The named contact was usable before login. Give its existing parcels the verified player key.
            for _, parcel in pairs(store.parcels) do
                if parcel.sender == key then parcel.sender = actor end
                if parcel.recipient == key then parcel.recipient = actor end
            end
            store.characters[key] = nil
        end
    end
end

FC:On("READY", function()
    local db = FC.state.db
    db.mailStorage = type(db.mailStorage) == "table" and db.mailStorage or {}
    store, actor = db.mailStorage, FC.state.characterKey
    renewalCount = nil
    for _, key in ipairs({ "characters", "parcels", "mailboxes", "transfers", "relays", "mailboxLocations",
        "renewalReturns", "renewalPostage" }) do
        store[key] = type(store[key]) == "table" and store[key] or {}
    end
    store.serial = tonumber(store.serial) or 0
    local first, second
    if UnitName then first, second = UnitName("player") end
    local name = mailboxName(first, second)
    local realm = GetNormalizedRealmName and GetNormalizedRealmName()
    if not realm or realm == "" then realm = GetRealmName and GetRealmName() end
    local fullName = mailboxAddress(name, realm)
    if not fullName then return end
    local character = store.characters[actor]
    if not character then
        character = {}
    elseif not sameAddress(fullName, character.address) then
        if FC.target == "forever" and sameAddress(address(first, realm), character.address) then
            character.legacyAddress = character.address
        else
            character = {}
        end
    end
    character.address, character.name, character.realm = fullName, name, realm
    character.sameAccount, character.provisional = true, nil
    if Roster then Roster.Capture(character) end
    if RelayChoice then RelayChoice.RecordLogin(character, Storage.Now()) end
    recordFreeSlots(character)
    store.characters[actor] = character
    identifyConfirmedAlt(character)
    if not (GetInboxNumItems and GetInboxHeaderInfo and GetInboxItem and GetInboxItemLink and TakeInboxItem
        and GetSendMailItem and GetSendMailItemLink and ClickSendMailItemButton) then return end
    local frame = CreateFrame("Frame")
    for _, eventName in ipairs({
        "MAIL_SHOW", "MAIL_CLOSED", "MAIL_INBOX_UPDATE", "MAIL_SUCCESS", "MAIL_FAILED",
        "MAIL_SEND_INFO_UPDATE", "MAIL_SEND_SUCCESS", "UPDATE_PENDING_MAIL",
    }) do
        registerEvent(frame, eventName)
    end
    local interactionTypes = Enum and Enum.PlayerInteractionType
    if interactionTypes and interactionTypes.MailInfo ~= nil then
        registerEvent(frame, "PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
        registerEvent(frame, "PLAYER_INTERACTION_MANAGER_FRAME_HIDE")
    end
    if RelayChoice then registerEvent(frame, "PLAYER_LOGOUT") end
    frame:SetScript("OnEvent", event)
    if next(store.mailboxes) then FC:Emit("MAIL_STORAGE_STOCK_CHANGED") end
    if next(store.relays) then notifyRelay() end
end)

FC:On("NETWORK_ORDERS_CHANGED", function()
    if Storage.HasCollectibleStock() then
        Storage.WakeSupplyCollection()
    end
end)

if ns.Flux.Mail and ns.Flux.Mail.OnSettingsChanged then
    ns.Flux.Mail.OnSettingsChanged(function(group)
        if group == "OpenSpeed" and (ordersDirty or open and store and store.transfers[actor]) then enqueue(0) end
    end)
end

FC:On("GOLD_RESTOCK_CHANGED", function()
    if open then enqueue() end
end)

function Storage.AttachLogistics(legacy, layout, integration)
    if type(integration) ~= "table" or integration.version ~= 1 then return false, "integration-version" end
    FC.logistics = integration
    return importLogisticsStorage(legacy, layout)
end

function Storage.NotifyOrders()
    FC:Emit("NETWORK_ORDERS_CHANGED")
end
