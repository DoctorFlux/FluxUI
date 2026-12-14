-- Collect only acknowledged auction-restock attachments through the mail worker.
local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail or {}
Flux.Mail = Mail
local opened, inboxUpdated, autoStopped = false, false, false
local spaceBlocked
local updating
local frame, scan, complete, generation = nil, nil, nil, 0
local failedGeneration
local suspending
local requested, active
local logisticsCollector, wanted
local observedMail, observedRevision, planRevision = nil, 0, 0
local Update, Start

local function Followup()
    local a = _G.FluxAuctionRestock
    return a and a.Followup
end
local function Combat() return InCombatLockdown and InCombatLockdown() end
local function Enabled() return not Mail.IsEnabled or Mail.IsEnabled("Restock") end
local function PositiveCount(value)
    return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
        and value > 0 and value < math.huge and value % 1 == 0
end
local function PaidItems(companion)
    local f = Followup()
    return f and f.GetMailItems and f.GetMailItems(companion) or {}
end
local function Items(companion)
    local paid = PaidItems(companion)
    if not companion or not (logisticsCollector and logisticsCollector.GetWanted) then return paid end
    if not wanted then
        local ok, current = pcall(logisticsCollector.GetWanted)
        wanted = ok and type(current) == "table" and current or {}
    end
    local items = {}
    for id, quantity in pairs(paid) do items[id] = quantity end
    for id, quantity in pairs(wanted) do
        if PositiveCount(id) and PositiveCount(quantity) then items[id] = math.max(items[id] or 0, quantity) end
    end
    return items
end
local function HasNewTargets(current, captured)
    for id, quantity in pairs(current) do
        if quantity > (captured[id] or 0) then return true end
    end
    return false
end
local function BuyerMail(index)
    local invoice = GetInboxInvoiceInfo and GetInboxInvoiceInfo(index)
    if issecretvalue and issecretvalue(invoice) or type(invoice) ~= "string" then return false, false end
    return invoice == "buyer", true
end
local function SetObservedMail(items)
    if observedMail == items or (observedMail and items and not HasNewTargets(observedMail, items)
        and not HasNewTargets(items, observedMail)) then return end
    observedMail, observedRevision = items, observedRevision + 1
    return true
end
function Mail.GetLogisticsObservedMail()
    return observedMail, observedRevision
end
function Mail.NoteLogisticsAttachmentTaken(id, quantity)
    if not observedMail or not observedMail[id] then return end
    local remaining = observedMail[id] - quantity
    local items = {}
    for itemID, count in pairs(observedMail) do
        if itemID ~= id then items[itemID] = count end
    end
    if remaining > 0 then items[id] = remaining end
    if SetObservedMail(items) then
        local f = Followup()
        if f and f.RefreshLogistics then f.RefreshLogistics() end
    end
end

local function StopScan()
    scan = nil
    if frame then frame:SetScript("OnUpdate", nil) end
end
local function Invalidate()
    generation, complete = generation + 1, nil
    failedGeneration = nil
    StopScan()
end
local function Busy()
    local owner = Flux.Disenchant
    return (owner and ((owner.IsExactMailCollectionActive and owner.IsExactMailCollectionActive())
        or (owner.IsShipmentCollectionActive and owner.IsShipmentCollectionActive())))
        or (C_Mail and C_Mail.IsCommandPending and C_Mail.IsCommandPending())
end
local function NativeOpenAll() return OpenAllMail and OpenAllMail.timeUntilNextRetrieval ~= nil end
local function KeepFreeSpace()
    return math.max(0, math.floor(tonumber(Mail.GetSetting("OpenAll", "KeepFreeSpace")) or 2))
end
local function FreeSpace()
    local free = Flux.Container and Flux.Container.GetTotalFreeBagSlots
    return not free or free() > KeepFreeSpace()
end
function Mail.RegisterLogisticsCollector(collector)
    if collector ~= nil and (type(collector) ~= "table" or type(collector.PlanMail) ~= "function"
        or type(collector.CanTakeMail) ~= "function"
        or collector.GetWanted ~= nil and type(collector.GetWanted) ~= "function") then return false end
    logisticsCollector, wanted = collector, nil
    SetObservedMail(nil)
    Invalidate()
    if opened and Update then Update(true) end
    return true
end
local function Automatic() return Mail.GetSetting("Restock", "AutoCollect") == true end
local function Clock() return debugprofilestop and debugprofilestop() or (GetTime and GetTime() * 1000 or 0) end
local function Match(row, index, header, id, quantity)
    row = row or { index = index, items = {}, header = header }
    row.items[id] = math.min(row.items[id] or quantity, quantity)
    return row
end
local function MatchAttachment(work, id, quantity, calls)
    if not work.eligible then return calls end
    local owner = quantity <= (work.owner[id] or 0)
    local companionLimit = work.companion[id] or 0
    if companionLimit > 0 and work.buyer == nil then
        local known
        work.buyer, known = BuyerMail(work.index)
        calls = calls + 1
        if not known and Mail.GetMailType and Mail.GetMailType(work.subject) == "AHWon" then
            work.waitingForInvoice = true
        end
    end
    local buyer = companionLimit > 0 and work.buyer
    if buyer then work.verified[id] = (work.verified[id] or 0) + quantity end
    local companion = buyer and quantity <= companionLimit
    if not owner and not companion then return calls end
    local header = work.header or {
        sender = work.sender or "", subject = work.subject or "", money = tonumber(work.money) or 0,
        cod = 0, items = work.attachments, gm = false,
    }
    work.header = header
    if owner then work.ownerRow = Match(work.ownerRow, work.index, header, id, quantity) end
    if companion then
        local row = Match(work.companionRow, work.index, header, id, quantity)
        row.attachments = row.attachments or {}
        local link
        if logisticsCollector and GetInboxItemLink then
            link = GetInboxItemLink(work.index, work.slot)
            calls = calls + 1
            if issecretvalue and issecretvalue(link) or type(link) ~= "string" then link = nil end
        end
        row.attachments[#row.attachments + 1] = {
            index = work.index, slot = work.slot, itemID = id, quantity = quantity, link = link,
        }
        work.companionRow = row
    end
    return calls
end
local function Slice()
    local work = scan
    if not work then return end
    if not opened or Combat() or not Enabled() then StopScan(); return end
    local now = GetTime and GetTime() or 0
    if now >= work.deadline then
        failedGeneration = generation; StopScan()
        if Mail.NotifyRestockSnapshotReady then Mail.NotifyRestockSnapshotReady() end
        return
    end
    if work.retryAt and now < work.retryAt then return end
    if Busy() or NativeOpenAll() then return end
    if work.done then
        complete = work
        StopScan()
        local changed = logisticsCollector and SetObservedMail(work.verified)
        local f = Followup()
        if changed and f and f.RefreshLogistics then f.RefreshLogistics() end
        if next(work.owner) and work.authoritative and f and f.MailSnapshotComplete then f.MailSnapshotComplete(work.counts) end
        Update(true)
        if Mail.NotifyRestockSnapshotReady then Mail.NotifyRestockSnapshotReady() end
        return
    end
    local calls, started = 0, Clock()
    local function Retry()
        work.index, work.slot, work.loaded, work.counts = 1, nil, nil, {}
        work.ownerList, work.companionList, work.verified = {}, {}, {}
        work.waitingForInvoice = nil
        work.retryAt = now + math.max(.3, tonumber(Mail.GetSetting("OpenSpeed")) or .5)
    end
    local callLimit = next(work.companion) and 46 or 48 -- a candidate may also read its invoice and link
    while scan == work and calls < callLimit and Clock() - started < 1 do
        if work.loaded == nil then
            local loaded, total = GetInboxNumItems(); calls = calls + 1
            if type(loaded) ~= "number" or loaded < 0 or type(total) == "number" and total < loaded then Retry(); return end
            work.loaded, work.authoritative = loaded, total == loaded
        elseif work.index > work.loaded then
            if work.waitingForInvoice and not next(work.verified) and #work.ownerList == 0 then Retry(); return end
            -- Publish/start on the next frame; queue preparation must not add a
            -- second full header traversal after this frame's scan budget.
            work.done = true
            return
        elseif not work.slot then
            local _, _, sender, subject, money, cod, _, attachments, _, returned, _, _, gm = GetInboxHeaderInfo(work.index)
            calls = calls + 1
            if not sender and not subject then Retry(); return end
            if (Mail.IsStorageMail and Mail.IsStorageMail(work.index, subject, sender, money, cod, returned, gm))
                or (Mail.IsDisenchantShipment and Mail.IsDisenchantShipment(subject)) then
                -- Each companion reconciles its managed parcels separately.
                work.index = work.index + 1
            else
                work.attachments, work.known = tonumber(attachments) or 0, 0
                work.ownerRow, work.companionRow, work.buyer, work.header = nil, nil, nil, nil
                local codAmount = work.attachments > 0 and not gm and (tonumber(cod) or 0)
                work.eligible = codAmount == 0
                work.sender, work.subject, work.money = sender, subject, money
                if work.attachments == 0 then work.index = work.index + 1 else work.slot = 1 end
            end
        else
            local _, id, _, quantity, _, _, currency = GetInboxItem(work.index, work.slot); calls = calls + 1
            if not (issecretvalue and issecretvalue(currency)) and currency == true then work.known = work.known + 1
            elseif PositiveCount(id) and PositiveCount(quantity) then
                work.known = work.known + 1
                work.counts[id] = (work.counts[id] or 0) + quantity
                calls = MatchAttachment(work, id, quantity, calls)
            end
            work.slot = work.slot + 1
            if work.slot > work.slots then
                if work.known ~= work.attachments then Retry(); return end
                if work.ownerRow then work.ownerList[#work.ownerList + 1] = work.ownerRow end
                if work.companionRow then work.companionList[#work.companionList + 1] = work.companionRow end
                work.index, work.slot = work.index + 1, nil
            end
        end
    end
end
local function Snapshot()
    if not opened or not inboxUpdated or Combat() or not Enabled() then StopScan(); return false end
    local owner, companion = Items(false), Items(true)
    if not next(owner) and not next(companion) then StopScan(); return false end
    local existing = complete or scan
    if existing and (HasNewTargets(owner, existing.owner) or HasNewTargets(companion, existing.companion)) then Invalidate() end
    if complete then return true end
    if failedGeneration == generation then return end
    if not (GetInboxNumItems and GetInboxHeaderInfo and GetInboxItem) then return false end
    if not scan then
        scan = { index = 1, counts = {}, verified = {}, owner = owner, companion = companion, ownerList = {}, companionList = {},
            deadline = (GetTime and GetTime() or 0) + 8,
            slots = math.max(tonumber(ATTACHMENTS_MAX_RECEIVE) or 0, tonumber(ATTACHMENTS_MAX) or 0, 12) }
        frame:SetScript("OnUpdate", Slice)
    end
    return false
end

local function Mode(companion) return companion and "logistics" or "owner" end
local function Matches(row, wanted)
    for id, quantity in pairs(row.items) do
        if quantity <= (wanted[id] or 0) then return true end
    end
    return false
end
local function Rows(companion) return companion and complete.companionList or complete.ownerList end

local function PlannedAttachments()
    if complete.planRevision == planRevision then return complete.planned, complete.evaluated end
    local added, attachments, wantedItems = {}, {}, Items(true)
    for _, row in ipairs(Rows(true)) do
        for _, attachment in ipairs(row.attachments or {}) do
            if attachment.quantity <= (wantedItems[attachment.itemID] or 0) then
                added[attachment] = true
                attachments[#attachments + 1] = attachment
            end
        end
    end
    local ok, planned = pcall(logisticsCollector.PlanMail, attachments, KeepFreeSpace())
    local selected, quantities = {}, {}
    if ok and type(planned) == "table" then
        for _, attachment in ipairs(planned) do
            if added[attachment] then
                local itemID = attachment.itemID
                local quantity = (quantities[itemID] or 0) + attachment.quantity
                if quantity <= (wantedItems[itemID] or 0) then
                    local row = selected[attachment.index] or {}
                    row[attachment.slot] = attachment
                    selected[attachment.index], quantities[itemID] = row, quantity
                    added[attachment] = nil
                end
            end
        end
    end
    complete.planRevision, complete.planned, complete.evaluated = planRevision, selected, ok and type(planned) == "table"
    return selected, complete.evaluated
end

local function CanTakePlanned(selected, index, slot, itemID, quantity)
    local attachment = selected[index] and selected[index][slot]
    if not logisticsCollector or not attachment or attachment.itemID ~= itemID
        or attachment.quantity ~= quantity then return false end
    local link = GetInboxItemLink and GetInboxItemLink(index, slot)
    local ok, allowed = pcall(logisticsCollector.CanTakeMail, itemID, quantity, link, KeepFreeSpace(), attachment)
    return ok and allowed == true
end

function Mail.ShouldCheckLogisticsMessage(index, subject)
    return logisticsCollector and next(Items(true))
        and (BuyerMail(index) or Mail.GetMailType and Mail.GetMailType(subject) == "AHWon")
end

function Mail.CheckLogisticsAttachment(index, slot, itemID, quantity, subject)
    if not logisticsCollector then return end
    local wanted = Items(true)[itemID]
    if not wanted then return end
    if not BuyerMail(index) then
        if Mail.GetMailType and Mail.GetMailType(subject) == "AHWon" then return false end
        return
    end
    if type(quantity) ~= "number" or quantity < 1 or quantity > wanted or not Snapshot() then return false end
    return CanTakePlanned(PlannedAttachments(), index, slot, itemID, quantity)
end

local carriedOnly = {bags=true, bank=false, warband=false, equipped=false, mail=false, void=false,
    auctions=false, guild=false, charges=false}
local function CarriedCount(id)
    local inventory = Flux.Inventory
    local count = inventory and inventory.GetLiveCount and inventory.GetLiveCount(id, carriedOnly)
    if PositiveCount(count) or (not (issecretvalue and issecretvalue(count)) and count == 0) then return count end
end

Start = function(companion, automatic)
    if not opened or not inboxUpdated or Combat() or not Enabled() or not Mail.ProcessRestockItems then return false end
    if active or NativeOpenAll() or Mail.GetJobGroup and Mail.GetJobGroup() then return false end
    if not (companion and logisticsCollector) and not FreeSpace() then spaceBlocked = true; return false end
    local f = Followup()
    if not f or not f.GetMailItems or (companion and not f.LogisticsMailTaken)
        or (not companion and not f.MailTakeStarted) then return false end
    if not Snapshot() or Busy() then return false end
    local wanted, list, began = Items(companion), {}, generation
    local planned = companion and logisticsCollector and PlannedAttachments()
    for _, row in ipairs(Rows(companion)) do
        if (not planned or planned[row.index]) and Matches(row, wanted) then list[#list + 1] = row end
    end
    if #list == 0 then return false end
    local mode = Mode(companion)
    local explicit = requested == mode
    if explicit then requested = nil end
    local session = { automatic = automatic, staged = planned ~= nil and planned ~= false }
    active = session
    local paidBefore, carriedBefore
    local function NoteCompanionTake(id, quantity)
        local paidQuantity = math.min(paidBefore or 0, quantity)
        if paidQuantity == 0 then return end
        local remaining = PaidItems(true)[id] or 0
        local credited = math.max(0, paidBefore - remaining)
        -- A bag observation can credit this take before the inbox confirms it.
        if credited < paidQuantity then f.LogisticsMailTaken(id, paidQuantity - credited) end
    end
    local started = Mail.ProcessRestockItems(wanted, {
        list = list,
        awaitReceipt = companion == true,
        GetItems = function() return Items(companion) end,
        GetReceiptItems = companion and function() return PaidItems(true) end or nil,
        HasCarriedReceipt = companion and function(id, quantity)
            local carried = carriedBefore and CarriedCount(id)
            return carried ~= nil and carried >= carriedBefore + quantity
        end or nil,
        OnObservedTake = companion and Mail.NoteLogisticsAttachmentTaken or nil,
        CanTake = planned and function(index, slot, id, quantity)
            return CanTakePlanned(planned, index, slot, id, quantity)
        end or nil,
        OnTake = function(id, quantity, index, slot)
            local accepted, verify
            if companion then
                accepted = quantity <= (Items(true)[id] or 0) and BuyerMail(index)
                paidBefore, carriedBefore = PaidItems(true)[id], accepted and CarriedCount(id) or nil
                if accepted and planned then
                    local row = planned[index]
                    local attachment = row and row[slot]
                    accepted = attachment ~= nil and attachment.itemID == id and attachment.quantity == quantity
                    if accepted and logisticsCollector.BeginMailReceipt then
                        local ok, result = pcall(logisticsCollector.BeginMailReceipt, id, quantity, attachment)
                        if ok and type(result) == "function" then verify = result
                        elseif not ok or result ~= nil then accepted = false end
                    end
                    -- A compacted envelope can move an identical stack into this position.
                    if accepted then row[slot] = nil end
                end
            else accepted = f.MailTakeStarted(id, quantity) end
            session.issued = accepted ~= false
            if companion or accepted ~= false then Invalidate() end
            return accepted, verify
        end,
        OnTaken = function(id, quantity)
            if companion then NoteCompanionTake(id, quantity)
            elseif f.MailTakeFinished then f.MailTakeFinished(id, quantity) end
        end,
        -- An inbox index may shift after a take. Retain the issued allowance
        -- until the queue sees the carried receipt, without claiming delivery.
        OnUnconfirmed = companion and NoteCompanionTake or nil,
        OnSnapshot = Snapshot,
        OnStop = function(message)
            active = nil
            local finished = message and message:find("Finished", 1, true)
            if not finished and not suspending then autoStopped = true end
            if not companion and f.MailTakeCancelled then f.MailTakeCancelled() end
            local continued = finished and not message:find("remain", 1, true)
                and generation ~= began
            local pausedForSpace = finished and not FreeSpace()
            if pausedForSpace then spaceBlocked = true end
            if explicit and (continued or pausedForSpace) and not requested and next(Items(companion)) then requested = mode end
            Update(continued)
        end,
    })
    if not started and active == session then
        active = nil
        if explicit then requested = mode end
    end
    return started and (active == session or session.issued) or false
end
-- The HUD can be pressed while the bounded native inbox snapshot is loading.
-- Retain that one request and let this existing worker start when it is ready.
function Mail.TakeRestockItems(companion)
    if not opened or Combat() or not Enabled() then return false end
    if not inboxUpdated and GetInboxNumItems then inboxUpdated = PositiveCount(GetInboxNumItems()) end
    if not inboxUpdated then return false end
    local mode = Mode(companion)
    requested = mode
    local started = Start(companion == true)
    return started or requested == mode
end
function Mail.IsRestockContextOpen()
    return opened and inboxUpdated and not Combat() and Enabled() or false
end
function Mail.IsRestockSpaceBlocked()
    return Mail.IsRestockContextOpen() and not FreeSpace()
end
function Mail.CanTakeRestockItems(companion)
    if not Mail.IsRestockContextOpen() or Busy() or requested or (Mail.GetJobGroup and Mail.GetJobGroup()) then return false end
    if not Snapshot() or NativeOpenAll() then return false end
    if companion and logisticsCollector then
        local selected = PlannedAttachments()
        return next(selected) ~= nil
    end
    if not FreeSpace() then return false end
    local wanted = Items(companion)
    for _, row in ipairs(Rows(companion)) do
        if Matches(row, wanted) then return true end
    end
    return false
end

function Mail.GetLogisticsRestockStage()
    if not opened or not logisticsCollector or not complete or active or Busy() or NativeOpenAll()
        or Mail.GetJobGroup and Mail.GetJobGroup() then return end
    local wanted = Items(true)
    for _, row in ipairs(Rows(true)) do
        if Matches(row, wanted) then
            local selected, evaluated = PlannedAttachments()
            if not evaluated then return end
            local amounts = {}
            for _, slots in pairs(selected) do
                for _, attachment in pairs(slots) do
                    local itemID = attachment.itemID
                    amounts[itemID] = (amounts[itemID] or 0) + attachment.quantity
                end
            end
            return amounts
        end
    end
end

function Mail.IsLogisticsRestockDeferred()
    local stage = Mail.GetLogisticsRestockStage()
    return stage ~= nil and not next(stage)
end

Update = function(automatic)
    if updating then return end
    updating = true
    if requested and not next(Items(requested == "logistics")) then requested = nil end
    if opened and not (active and active.staged) and Snapshot() then
        local started = requested and Start(requested == "logistics")
        if not started and automatic and not autoStopped and Automatic() then
            if not Start(false, true) then Start(true, true) end
        end
    end
    updating = nil
    local f = Followup()
    if f and f.Refresh then f.Refresh() end
end

function Mail.NotifyRestockTargetsChanged()
    wanted, planRevision = nil, planRevision + 1
    if not opened then return end
    if Mail.NotifyRestockSnapshotReady then Mail.NotifyRestockSnapshotReady() end
    Update(true)
end

local previous = Mail.OnJobStateChanged
Mail.OnJobStateChanged = function(running, group, message)
    if previous then previous(running, group, message) end
    Update(not running and group ~= "Restock")
end
if Mail.OnSettingsChanged then Mail.OnSettingsChanged(function(group, key)
    if group ~= "Restock" and group ~= "Modules" then return end
    if not Enabled() then
        requested = nil
        if Mail.StopRestockItems then Mail.StopRestockItems() end
    elseif not Automatic() and active and active.automatic then
        if Mail.StopRestockItems then Mail.StopRestockItems() end
    end
    if group == "Restock" and key == "AutoCollect" and Automatic() then autoStopped = false end
    Update(true)
end) end

frame = CreateFrame("Frame")
for _, event in ipairs({ "MAIL_SHOW", "MAIL_CLOSED", "MAIL_INBOX_UPDATE", "PLAYER_LEAVING_WORLD",
    "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_INTERACTION_MANAGER_FRAME_SHOW", "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" }) do frame:RegisterEvent(event) end
frame:SetScript("OnEvent", function(_, event, interaction)
    local mailType = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.MailInfo
    if event == "MAIL_SHOW" or mailType and event == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" and interaction == mailType then
        if not opened then
            local loaded = GetInboxNumItems and GetInboxNumItems()
            inboxUpdated, autoStopped, spaceBlocked = PositiveCount(loaded), false, not FreeSpace()
            Invalidate()
            frame:RegisterEvent("BAG_UPDATE_DELAYED")
        end
        opened = true
        Update(true)
    elseif event == "BAG_UPDATE_DELAYED" then
        if not opened then return end
        wanted, planRevision = nil, planRevision + 1
        if active and Mail.NotifyRestockSnapshotReady then Mail.NotifyRestockSnapshotReady() end
        local blocked = not FreeSpace()
        if blocked ~= spaceBlocked then
            spaceBlocked = blocked
            Update(not blocked)
        elseif logisticsCollector and next(Items(true)) then
            Update(true)
        end
    elseif event == "MAIL_INBOX_UPDATE" then
        if not opened then return end
        inboxUpdated = true
        Invalidate()
        Update(true)
    elseif event == "MAIL_CLOSED" or event == "PLAYER_LEAVING_WORLD"
        or mailType and event == "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" and interaction == mailType then
        if opened then frame:UnregisterEvent("BAG_UPDATE_DELAYED") end
        opened, inboxUpdated, spaceBlocked = false, false, nil
        requested = nil
        Invalidate()
        suspending = true
        if Mail.StopRestockItems then Mail.StopRestockItems() end
        suspending = nil
        Update(false)
    elseif event == "PLAYER_REGEN_DISABLED" then
        requested = nil
        Invalidate()
        Update(false)
    elseif event == "PLAYER_REGEN_ENABLED" then
        -- The follow-up HUD handles combat exit outside the mailbox.
        if not opened then return end
        Update(true)
        if Mail.NotifyRestockSnapshotReady then Mail.NotifyRestockSnapshotReady() end
    end
end)
