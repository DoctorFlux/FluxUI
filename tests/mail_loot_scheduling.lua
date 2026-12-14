-- Real selected/OpenAll worker; native mail actions, frames and timers mocked.
-- Optional argument: alternate Mail/Select.lua for baseline replay.
-- Client/provider labels exercise the shared worker, not native client support.
local source = arg[1] or "Mail/Select.lua"
local checks, failures = 0, 0
local burstCreates, burstReads = 0, 0
local function check(ok, label)
    checks = checks + 1
    if not ok then failures = failures + 1; print("FAIL " .. label) end
end

local function fixture(client, provider, cancellable)
    local label = client .. "/" .. provider .. "/" .. (cancellable and "NewTimer" or "After")
    local e = setmetatable({}, {__index = _G}); e._G = e
    local s = {now = 0, timers = {}, creates = 0, cancels = 0, headers = 0, actions = {}, notices = {}}
    local function widget(name)
        local w = {shown = true, events = {}}
        function w:RegisterEvent(event) self.events[event] = true end
        function w:SetScript(event, fn) self[event] = fn end
        function w:SetSize() end
        function w:SetPoint() end
        function w:SetShown(value) self.shown = value end
        function w:IsShown() return self.shown end
        function w:SetEnabled(value) self.enabled = value end
        function w:SetText(value) self.text = value end
        if name then e[name] = w end
        return w
    end
    local eventFrame
    e.CreateFrame = function(_, name)
        local frame = widget(name)
        if not name then eventFrame = frame end
        return frame
    end
    e.MailFrame, e.InboxFrame = widget(), widget()
    e.GetTime = function() return s.now end
    e.C_Timer = {}
    local function timer(delay, fn)
        local t = {at = s.now + delay, fn = fn}
        s.creates = s.creates + 1; s.timers[#s.timers + 1] = t
        function t:Cancel() if not self.cancelled then s.cancels = s.cancels + 1 end; self.cancelled = true end
        return t
    end
    e.C_Timer.After = function(delay, fn) timer(delay, fn) end
    if cancellable then e.C_Timer.NewTimer = timer end
    local function advance(seconds)
        local deadline, limit = s.now + seconds, 20000
        while #s.timers > 0 do
            table.sort(s.timers, function(a,b) return a.at < b.at end)
            if s.timers[1].at > deadline + 1e-8 then break end
            local t = table.remove(s.timers, 1)
            s.now = t.at
            if not t.cancelled then
                limit = limit - 1; assert(limit > 0, "bounded mail timer fixture")
                t.fn()
            end
        end
        s.now = deadline
    end
    local function activeTimers()
        local n = 0
        for _, t in ipairs(s.timers) do if not t.cancelled then n = n + 1 end end
        return n
    end
    local inbox = {}
    for i=1,3 do
        local h = {sender="Alt",subject="Supplies"..i,money=0,cod=0,items={}}
        for slot=1,12 do h.items[slot] = 100 + slot end
        inbox[i] = h
    end
    e.GetInboxNumItems = function() return math.min(s.visible or #inbox, #inbox), #inbox end
    e.GetInboxHeaderInfo = function(index)
        s.headers = s.headers + 1
        local h = inbox[index]
		if h then return nil,nil,h.sender,h.subject,h.money,h.cod,h.days or 20,h.reportedItems or #h.items,false,false,false,false,h.gm end
    end
    e.GetInboxItem = function(index,slot)
        local h = inbox[index]
        if h and h.items[slot] then return "Item",h.items[slot],nil,1 end
    end
    local function issue(index, action, slot)
        check(not s.nativePending, label .. " one unconfirmed native action")
        local request = {at=s.now,index=index,action=action,slot=slot}
        s.actions[#s.actions+1] = request; s.nativePending = request
    end
    e.TakeInboxItem = function(index, slot) issue(index, "item", slot) end
    e.TakeInboxMoney = function(index) issue(index, "money") end
    e.AutoLootMailItem = function(index) issue(index, "mail") end
    local function updateInbox(partial)
        local p = s.nativePending
        if not p then return end
        local h = inbox[p.index]
        if h then
            if p.action == "money" then
                h.money = 0
            elseif p.action == "mail" and not partial then
                h.items, h.money = {}, 0
            else
                table.remove(h.items, p.slot or #h.items)
            end
            if #h.items == 0 and h.money == 0 and not h.keepEmpty then table.remove(inbox,p.index) end
        end
    end
    local function ack(partial)
        updateInbox(partial)
        s.nativePending = nil
    end
    local speed = .5
    local freeSlots, reserve = 30, 1
    local ns = {Flux={Client={branch=client},Container={GetTotalFreeBagSlots=function()return freeSlots end},
        Mail={GetSetting=function(group,key)
            if group=="OpenSpeed" then return speed end
            if key=="KeepFreeSpace" then return reserve end
            if key=="SpamChat" then return false end
        end,Print=function(msg)s.notices[#s.notices+1]=msg end}}}
    if provider:find("syndicator",1,true) then e.Syndicator={} end
    if provider:find("baganator",1,true) then e.Baganator={} end
    assert(loadfile(source,"t",e))("_FluxUI",ns)
    local mail = ns.Flux.Mail
    local function event(name, itemID) eventFrame.OnEvent(eventFrame, name, itemID) end
    local function start(onlyIndex)
        local list={}
        for index,h in ipairs(inbox) do
            if not onlyIndex or index == onlyIndex then
                list[#list+1]={index=index,header={sender=h.sender,subject=h.subject,cod=h.cod,money=h.money,items=#h.items}}
            end
        end
        mail.ProcessSelected("take",list,"OpenAll")
    end
    event("MAIL_SHOW"); start()
    check(#s.actions==1,label.." first loot action remains immediate")
    local created=s.creates
    for i=1,100 do event("MAIL_INBOX_UPDATE") end
    local burst=s.creates-created
    burstCreates=burstCreates+burst
    check(burst==1,label.." inbox burst coalesces one progress timer")
    check(activeTimers()<=2,label.." one progress wake and one watchdog")
    local headers=s.headers
    advance(.5)
    local reads=s.headers-headers; burstReads=burstReads+reads
    check(reads==1,label.." duplicate wakes do not repeat pending header checks")
    check(#s.actions==1,label.." unconfirmed item never advances")
    ack(); event("MAIL_INBOX_UPDATE")
    advance(.49)
    check(#s.actions==1,label.." configured OpenSpeed delay remains intact")
    advance(.01)
    check(#s.actions==2,label.." confirmed loot progresses at configured delay")

    -- This spans old 8s action watchdogs. A previous action's timeout must not
    -- accelerate a later action after its confirmation event.
    for i=1,20 do
        local actions=#s.actions
        advance(.25); ack(); event("MAIL_INBOX_UPDATE")
        local confirmed=s.now
        advance(.49)
        check(#s.actions==actions,label.." old watchdog preserves later-action cadence")
        advance(.01)
        check(#s.actions==actions+1 and s.actions[#s.actions].at>=confirmed+.5-1e-8,
            label.." only current action wake advances loot")
    end
    e.MailFrame.shown=false; event("MAIL_CLOSED")
    if cancellable then check(activeTimers()==0,label.." close cancels native timer handles") end
    local actions,reads=#s.actions,s.headers
    advance(20)
    check(#s.actions==actions and s.headers==reads,label.." closed mailbox performs no stale work")
    s.nativePending=nil

    -- No confirmation still times out, and restarting after close must not let
    -- callbacks from a previous job operate on the new pending action.
    inbox={{sender="Alt",subject="Timeout",money=0,cod=0,items={101}}}
    e.MailFrame.shown=true; event("MAIL_SHOW"); start()
    local before=#s.actions
    advance(8)
    check(#s.actions==before and not e.FluxMailTakeSelected.enabled
        and s.notices[#s.notices]:find("not confirmed",1,true),label.." existing timeout still stops unconfirmed action")
    s.nativePending=nil
    inbox={{sender="Alt",subject="Reopen",money=0,cod=0,items={102}}}
    start(); ack(); event("MAIL_INBOX_UPDATE")
    event("MAIL_CLOSED"); event("MAIL_SHOW"); s.nativePending=nil
    start(); local reopened=#s.actions
    advance(.5)
    check(#s.actions==reopened,label.." prior close/reopen callbacks cannot advance new job")
    event("MAIL_CLOSED")
    s.nativePending=nil
    inbox={{sender="Alt",subject="Speed change",money=0,cod=0,items={103,104}}}
    event("MAIL_SHOW"); start(); ack(); event("MAIL_INBOX_UPDATE")
    advance(.05); speed=.1; event("MAIL_INBOX_UPDATE")
    local changed=#s.actions
    advance(.09)
    check(#s.actions==changed,label.." changed speed still waits for its requested deadline")
    advance(.01)
    check(#s.actions==changed+1,label.." earlier OpenSpeed preference supersedes later wake")
    event("MAIL_CLOSED")

    local gateCleared = false
    e.C_Mail = {IsCommandPending = function() return s.nativePending ~= nil and not gateCleared end}
    local function envelope(subject, money, ...)
        return {sender="Alt",subject=subject,money=money,cod=0,items={...}}
    end
    local function openInbox(messages, available, interval, visible)
        s.nativePending = nil
        s.visible = visible
        gateCleared = false
        inbox, freeSlots, speed, reserve = messages, available, interval, 2
        event("MAIL_SHOW")
        return #s.actions
    end
    local function issued(after, action, index)
        local request = s.actions[after+1]
        return #s.actions == after+1 and request.action == action and (not index or request.index == index)
    end

    local mixed = envelope("Mixed money and items", 200, 101, 102)
    local function collect(contents, matches, readExpiry)
        local header = {sender = mixed.sender, subject = mixed.subject, cod = 0, money = mixed.money, items = #mixed.items}
        mail.ProcessSelected("take", {{index = 1, header = header}}, "OpenAll",
            {overflow = false, contents = contents, matches = matches, readExpiry = readExpiry})
    end
    local scoped = openInbox({mixed}, 30, 0)
    collect("money")
    check(issued(scoped, "money", 1), label.." gold-only collection uses the money action even when bulk pickup is available")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#s.actions == scoped + 1 and #mixed.items == 2 and not mail.GetJobGroup(),
        label.." gold-only collection leaves both items attached")
    event("MAIL_CLOSED")

    mixed.money = 200
    scoped = openInbox({mixed}, 0, 0)
    collect("money")
    check(issued(scoped, "money", 1), label.." gold-only collection works with a full bag")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    event("MAIL_CLOSED")

    mixed.money = 200
    scoped = openInbox({mixed}, 30, 0)
    collect("items", function() return false end)
    check(#s.actions == scoped and not mail.GetJobGroup(), label.." a changed auction category prevents pickup")
    collect("items")
    check(issued(scoped, "item", 1), label.." item-only collection leaves cash even when bulk pickup is available")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(scoped + 1, "item", 1), label.." the next attachment stays in scope")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#s.actions == scoped + 2 and mixed.money == 200 and not mail.GetJobGroup(),
        label.." item-only collection leaves the gold attached")
    event("MAIL_CLOSED")

    local function expiring(_, header) return header.daysLeft and header.daysLeft <= 3 end
    mixed.items, mixed.days = {101, 102}, 4
    scoped = openInbox({mixed}, 30, 0)
    collect(nil, expiring, true)
    check(#s.actions == scoped and not mail.GetJobGroup(), label.." a live expiration beyond the cutoff prevents pickup")
    mixed.days = 3
    collect(nil, expiring, true)
    check(issued(scoped, "mail", 1), label.." verified expiry allows whole-mail pickup")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#mixed.items == 0 and mixed.money == 0 and not mail.GetJobGroup(),
        label.." expiring collection can take both attachments and money")
    event("MAIL_CLOSED")

    local after = openInbox({envelope("Earlier", 200, 101, 102), envelope("Later", 100, 103, 104)}, 30, 0)
    start()
    check(issued(after, "mail", 2), label.." zero-speed Open All sends one whole-envelope request")
    gateCleared = true
    event("MAIL_SUCCESS"); advance(0)
    check(#s.actions == after+1, label.." success and a clear native gate still require inbox proof")
    gateCleared = false
    updateInbox(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#s.actions == after+1, label.." inbox proof alone does not bypass the native command gate")
    s.nativePending = nil
    event("MAIL_SUCCESS"); advance(0)
    check(issued(after+1, "mail", 1), label.." zero-speed Open All advances on the next ready wake")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(not mail.GetJobGroup(), label.." whole-envelope collection finishes after the final receipt")
    event("MAIL_CLOSED")

    local firstPage = {envelope("Loaded", 200), envelope("Waiting", 100), envelope("After waiting", 100)}
    after = openInbox(firstPage, 30, 0, 1)
    local builds = 0
    local function build(shown)
        builds = builds + 1
        local list = {}
        for index = shown, 1, -1 do
            local h = inbox[index]
            list[#list + 1] = {index = index, header = h}
        end
        return list
    end
    mail.ProcessSelected("take", {{index = 1, header = firstPage[1]}}, "OpenAll",
        {shown = 1, removed = 0, build = build})
    check(issued(after, "money", 1), label.." overflow still starts with the loaded envelope")
    ack()
    s.visible = 0
    e.C_Mail.CanCheckInbox = function() return false, 10 end
    event("MAIL_INBOX_UPDATE"); advance(0)
    check(#s.actions == after + 1 and mail.GetJobGroup() == "OpenAll" and builds == 0,
        label.." overflow waits for Blizzard to publish the next page")
    advance(9)
    check(#s.actions == after + 1 and mail.GetJobGroup() == "OpenAll" and builds == 0,
        label.." the native refresh cooldown extends the wait without repeated scans")
    s.visible = 2
    event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after + 1, "money", 2) and builds == 1,
        label.." the update rebuilds the list with the newly readable indexes")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after + 2, "money", 1), label.." the newly loaded page drains in descending order")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(not mail.GetJobGroup() and #inbox == 0 and builds == 1, label.." all pages finish once")
    event("MAIL_CLOSED")
    e.C_Mail.CanCheckInbox = nil

    after = openInbox({envelope("Waiting at startup", 100)}, 30, 0, 0)
    mail.ProcessSelected("take", {}, "OpenAll", {shown = 0, removed = 0, build = build})
    advance(8)
    check(not mail.GetJobGroup() and #s.actions == after and builds == 1,
        label.." a page that never loads stops at the deadline without native commands")
    event("MAIL_CLOSED")

    local pausedPage = {envelope("Remaining", 40), envelope("Issued", 30)}
    after = openInbox(pausedPage, 30, 0)
    local function filtered(shown)
        local list = {}
        for index = shown, 1, -1 do
            local row = inbox[index]
            if row.cod == 0 then list[#list + 1] = {index = index, header = row} end
        end
        return list
    end
    mail.ProcessSelected("take", filtered(2), "OpenAll", {overflow = false, build = filtered})
    local hasControls = type(mail.ControlOpenAll) == "function"
    check(hasControls and mail.ControlOpenAll("pause"), label.." Open All can pause with a native command pending")
    if hasControls then
        ack(); event("MAIL_INBOX_UPDATE"); advance(0)
        local phase, checked, total = mail.GetOpenAllProgress()
        check(phase == "paused" and checked == 1 and total == 2 and #s.actions == after + 1,
            label.." receipt completes during pause without issuing the next take")
        advance(20)
        check(mail.GetOpenAllProgress() == "paused" and activeTimers() == 0, label.." settled pause does no background work")
        inbox[2] = inbox[1]
        inbox[1] = {sender = "Alt", subject = "COD", money = 0, cod = 100, items = {101}}
        event("MAIL_INBOX_UPDATE")
        check(mail.ControlOpenAll("resume"), label.." the paused job can resume explicitly")
        advance(0)
        check(issued(after + 1, "money", 2), label.." resume rebuilds indexes and skips the newly inserted COD")
        check(mail.ControlOpenAll("cancel") and not mail.GetOpenAllProgress(),
            label.." cancel immediately clears the batch controls")
        ack(); event("MAIL_INBOX_UPDATE"); advance(0)
        check(not mail.GetJobGroup() and #s.actions == after + 2 and #inbox == 1,
            label.." cancel completes without touching the skipped envelope")
    end
    event("MAIL_CLOSED")

    for _, visible in ipairs({2, 3}) do
        after = openInbox({envelope("Duplicate", 0, 101, 102), envelope("Duplicate", 0, 103),
            envelope("Different", 0, 104)}, 30, 0, visible)
        start(1)
        local wholeEnvelopeIssued = issued(after, "mail", 1)
        ack(); event("MAIL_INBOX_UPDATE"); advance(0)
        check(wholeEnvelopeIssued and #s.actions == after+1 and #inbox == 2 and inbox[1].items[1] == 103
            and not mail.GetJobGroup(), label.." shifted unselected duplicate remains untouched with shown limit "..visible)
        event("MAIL_CLOSED")
    end

    after = openInbox({envelope("Partial", 100, 101, 102)}, 30, 0)
    start(); ack(true); event("MAIL_INBOX_UPDATE"); advance(0)
    check(s.actions[after+1] and s.actions[after+1].action == "mail" and issued(after+1, "money"),
        label.." partial whole-envelope result falls back to the individual money request")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+2, "item"), label.." partial whole-envelope result also drains the remaining item")
    event("MAIL_CLOSED")

    after = openInbox({envelope("Failed", 0, 101, 102)}, 30, 0)
    start(); event("MAIL_FAILED"); advance(0)
    check(issued(after, "mail"), label.." failed whole-envelope request still waits for the native gate")
    s.nativePending = nil
    event("MAIL_INBOX_UPDATE"); advance(.1)
    check(issued(after+1, "item"), label.." failed whole-envelope request falls back to an individual take")
    event("MAIL_CLOSED")

    local rejected = envelope("Rejected stack", 0, 101, 102)
    after = openInbox({envelope("Following mail", 0, 104), rejected}, 30, .2)
    start()
    check(issued(after, "item", 2) and s.actions[after+1].slot == 2, label.." rejected stack was the issued slot")
    event("MAIL_FAILED", 999); advance(.2)
    check(#s.actions == after + 1, label.." an unrelated failure cannot settle the issued item")
    event("MAIL_FAILED", 102); advance(.2)
    check(#s.actions == after + 1, label.." a matching failure still waits for the native command gate")
    s.nativePending = nil
    event("MAIL_INBOX_UPDATE"); advance(.2)
    check(issued(after+1, "item", 2) and s.actions[after+2].slot == 1,
        label.." a confirmed failure skips only the rejected item and continues the envelope")
    ack(); event("MAIL_INBOX_UPDATE"); advance(.2)
    check(issued(after+2, "item", 1) and #rejected.items == 1 and rejected.items[1] == 102,
        label.." Open All advances without repeating the rejected item after compaction")
    ack(); event("MAIL_INBOX_UPDATE"); advance(.2)
    check(not mail.GetJobGroup() and #rejected.items == 1, label.." the rejected stack stays in mail")
    event("MAIL_CLOSED")

    local secondRejected = envelope("Same item in another mail", 0, 102, 105)
    local bulkRejected = envelope("Bulk rejection", 0, 101, 102, 108)
    after = openInbox({envelope("Unrelated whole mail", 0, 106, 107), secondRejected,
        bulkRejected}, 30, 0)
    start()
    check(issued(after, "mail", 3), label.." a whole-envelope request can reject one attachment")
    event("MAIL_FAILED", 102)
    event("MAIL_FAILED", 108)
    s.nativePending = nil
    event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+1, "item", 3) and s.actions[after+2].slot == 1,
        label.." a qualified bulk failure falls back to the unaffected slot")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+2, "item", 2) and s.actions[after+3].slot == 2 and #bulkRejected.items == 2,
        label.." Open All skips both rejected stacks and cannot bulk-retry the same item on another mail")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+3, "mail", 1) and #secondRejected.items == 1 and secondRejected.items[1] == 102,
        label.." unrelated envelopes still use the fast whole-mail command")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(not mail.GetJobGroup(), label.." a bulk item rejection does not stall the rest of the batch")
    event("MAIL_CLOSED")

    after = openInbox({envelope("Reserve", 0, 101, 102)}, 3, 0)
    start()
    check(issued(after, "item"), label.." insufficient headroom for a whole envelope uses individual checks")
    event("MAIL_CLOSED")

    after = openInbox({envelope("Custom speed", 0, 101, 102)}, 30, .25)
    start()
    check(issued(after, "item"), label.." custom positive speed uses individual takes")
    event("MAIL_CLOSED")

    local final = envelope("Final envelope", 0, 101, 102, 103)
    final.reportedItems, final.keepEmpty = 3, true
    e.HasInboxItem = function(index,slot) return inbox[index] ~= nil and inbox[index].items[slot] ~= nil end
    after = openInbox({final, envelope("Later envelope", 0, 104)}, 30, 0)
    start(); ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(s.actions[after+2] and s.actions[after+2].action == "mail", label.." the final multi-item envelope starts")
    ack(true); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+2, "item", 1), label.." a partial take progresses while the header count is stale")
    local normalGetInboxItem = e.GetInboxItem
    e.GetInboxItem = function() end
    gateCleared = true
    event("MAIL_SUCCESS"); advance(.25)
    check(#s.actions == after+3, label.." the occupied slot prevents retry during a blank attachment cache")
    e.GetInboxItem = normalGetInboxItem
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+3, "item", 1), label.." Open All requests the last attachment after slot confirmation")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#final.items == 0 and not mail.GetJobGroup(), label.." an empty retained header does not stall the worker")
    event("MAIL_CLOSED")

    final = envelope("Early zero header", 0, 101, 102, 103)
    final.reportedItems, final.keepEmpty = 3, true
    after = openInbox({final}, 30, 0)
    start()
    check(issued(after, "mail"), label.." early-zero fixture starts with a native whole-envelope command")
    final.reportedItems = 0
    gateCleared = true
    event("MAIL_SUCCESS"); advance(.25)
    check(#s.actions == after + 1 and mail.GetJobGroup() == "OpenAll",
        label.." a zero header alone cannot settle when all proven native slots are still occupied")
    ack(true); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after + 1, "item", 1), label.." a zero header does not hide the two remaining native slots")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after + 2, "item", 1), label.." Open All still requests the final attachment")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#final.items == 0 and not mail.GetJobGroup(), label.." a confirmed empty envelope finishes once")
    event("MAIL_CLOSED")

    local capContainer = ns.Flux.Container
    ns.Flux.Inventory = {Containers = {GetCarriedBagIDs = function() return {0} end}}
    ns.Flux.AcquisitionCosts = {GetIdentity = function(link) return link end}
    ns.Flux.Item = {GetInfo = function() return nil,nil,nil,nil,nil,nil,nil,20 end}
    capContainer.GetNumSlots = function() return 1 end
    capContainer.GetItemInfo = function() return {itemID=101,hyperlink="item:101",stackCount=17} end
    e.GetInboxItemLink = function(index,slot)
        local itemID = inbox[index] and inbox[index].items[slot]
        return itemID and "item:" .. itemID
    end
    after = openInbox({envelope("Needs a slot", 0, 102), envelope("Fits existing stack", 0, 101, 101)}, 2, 0)
    start()
    check(issued(after, "item", 2), label.." a stack can merge without spending a reserved slot")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(issued(after+1, "item", 2), label.." the second matching stack is also collected")
    ack(); event("MAIL_INBOX_UPDATE"); advance(0)
    check(#s.actions == after+2 and #inbox == 1 and inbox[1].items[1] == 102,
        label.." an item needing a new bag slot still respects the free-slot reserve")
    event("MAIL_CLOSED")

    after = openInbox({envelope("Restock", 100, 101, 102)}, 30, 0)
    local wanted = {[101]=1}
    mail.ProcessRestockItems(wanted, {GetItems=function() return wanted end, OnTake=function() end})
    check(issued(after, "item") and s.actions[after+1].slot == 1, label.." targeted Restock takes only the wanted item")
    event("MAIL_CLOSED")
end

for _,client in ipairs({"retail","forever","era","anniversary","mists"}) do
    for _,provider in ipairs({"builtin","syndicator","baganator","baganator+syndicator"}) do
        fixture(client,provider,false)
        fixture(client,provider,true)
    end
end
print(string.format("mail loot scheduling: %d checks, %d failures; burst timers=%d pending header reads=%d",
    checks,failures,burstCreates,burstReads))
if failures>0 then os.exit(1) end
