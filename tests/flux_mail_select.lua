-- Selected inbox collection: descending indexes, COD guard and native action confirmations.
local checks = 0
local function check(ok, label) checks = checks + 1; assert(ok, label) end
local frames, timers, hooks = {}, {}, {}
local now = 0
local function widget(name)
	local f = { events = {}, shown = true, checked = false }
	function f:RegisterEvent(event) self.events[event] = true end
	function f:SetScript(kind, fn) self[kind] = fn end
	function f:SetSize() end
	function f:SetWidth() end
	function f:GetWidth() return 280 end
	function f:SetPoint() end
	function f:GetPoint() return "TOPLEFT", InboxFrame, "TOPLEFT", 0, 0 end
	function f:ClearAllPoints() end
	function f:SetHitRectInsets() end
	function f:CreateFontString() return widget() end
	function f:SetText(text) self.text = text end
	function f:SetEnabled(on) self.enabled = on end
	function f:SetShown(on) self.shown = on end
	function f:IsShown() return self.shown end
	function f:SetChecked(on) self.checked = on end
	function f:GetChecked() return self.checked end
	frames[#frames + 1] = f
	if name then _G[name] = f end
	return f
end
CreateFrame = function(_, name) return widget(name) end
MailFrame = widget("MailFrame")
InboxFrame = widget("InboxFrame")
InboxFrame.pageNum = 1
for i = 1, 7 do widget("MailItem" .. i) end
INBOXITEMS_TO_DISPLAY = 7
C_Timer = { After = function(delay, fn) timers[#timers + 1] = { at = now + delay, fn = fn } end }
GetTime = function() return now end
local notices = {}
DEFAULT_CHAT_FRAME = { AddMessage = function(_, msg) notices[#notices + 1] = msg end }
hooksecurefunc = function(name, fn) hooks[name] = fn end
InboxFrame_Update = function() end
local inbox = {
	{ sender = "COD", subject = "Pay", money = 0, cod = 100, items = { 42 } },
	{ sender = "Friend", subject = "Gold", money = 250, cod = 0, items = {} },
	{ sender = "Alt", subject = "Potion", money = 0, cod = 0, items = { 17 } },
}
GetInboxNumItems = function() return #inbox, #inbox end
GetInboxHeaderInfo = function(i)
	local h = inbox[i]
	if not h then return end
	return nil, nil, h.sender, h.subject, h.money, h.cod, 20, h.count or #h.items, false, false, false, false, false
end
local delayedItem
GetInboxItem = function(i, slot)
	local h = inbox[i]
	if delayedItem and i == delayedItem.index and not delayedItem.ready then return end
	if h and h.items[slot] then return "Item", h.items[slot], nil, 1 end
end
local taken = {}
TakeInboxMoney = function(i)
	taken[#taken + 1] = "money:" .. i
	inbox[i].money = 0
end
TakeInboxItem = function(i, slot)
	taken[#taken + 1] = "item:" .. i
	if inbox[i].count then
		inbox[i].items[slot] = nil
		inbox[i].count = inbox[i].count - 1
	else
		table.remove(inbox[i].items, slot)
	end
	if inbox[i].money == 0 and (inbox[i].count or #inbox[i].items) == 0 then table.remove(inbox, i) end
end
ReturnInboxItem = function(i) taken[#taken + 1] = "return:" .. i; table.remove(inbox, i) end
DeleteInboxItem = function(i) taken[#taken + 1] = "delete:" .. i; table.remove(inbox, i) end
InboxItemCanDelete = function() return true end
local freeSlots = 4
local ns = { Flux = {
	Container = { GetTotalFreeBagSlots = function() return freeSlots end },
	Mail = { GetSetting = function(group, key)
		if group == "OpenSpeed" then return 0 end
		if group == "Select" and key == "KeepFreeSpace" then return 1 end
		if group == "Select" and key == "SpamChat" then return true end
	end },
} }
assert(loadfile("Mail/Select.lua"))("_FluxUI", ns)
local eventFrame
for _, f in ipairs(frames) do if f.events.MAIL_SHOW then eventFrame = f; break end end
local function Fire(event, ...)
	eventFrame.OnEvent(eventFrame, event, ...)
end
local function Pump(seconds)
	local untilTime = now + seconds
	for _ = 1, 40 do
		if #timers == 0 then break end
		table.sort(timers, function(a, b) return a.at < b.at end)
		if timers[1].at > untilTime then break end
		local nextTimer = table.remove(timers, 1)
		now = nextTimer.at
		nextTimer.fn()
	end
	now = untilTime
end
Fire("MAIL_SHOW")
check(FluxMailTakeSelected ~= nil and FluxMailSelect2 and FluxMailSelect3, "selection controls created")
check(not FluxMailTakeSelected.enabled, "take disabled before selection")
FluxMailSelect2:SetChecked(true); FluxMailSelect2.OnClick(FluxMailSelect2)
FluxMailSelect3:SetChecked(true); FluxMailSelect3.OnClick(FluxMailSelect3)
check(FluxMailTakeSelected.enabled, "take enabled after selection")
check(FluxMailTakeSelected.text == "Open", "Postal-style Open label")
ns.Flux.Mail.TakeSelected()
check(taken[1] == "item:3", "highest selected index first")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(taken[2] == "money:2", "next selected money taken")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(#taken == 2, "COD mail untouched")
check(#notices == 3 and notices[#notices]:find("Finished taking selected", 1, true), "verbose progress and completion reported")
check(not FluxMailTakeSelected.enabled, "selection cleared after collection")
FluxMailSelect1:SetChecked(true); FluxMailSelect1.OnClick(FluxMailSelect1)
FluxMailReturnSelected.OnClick(FluxMailReturnSelected)
check(taken[3] == "return:1", "returns selected COD mail when explicitly confirmed")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(#inbox == 1 and inbox[1].subject == "Gold", "return removes selected COD mail")
inbox[2] = { sender = "Alt", subject = "Reserved", money = 0, cod = 0, items = { 23 } }
freeSlots = 1
Fire("MAIL_INBOX_UPDATE")
FluxMailSelect2:SetChecked(true); FluxMailSelect2.OnClick(FluxMailSelect2)
ns.Flux.Mail.TakeSelected()
check(#taken == 3, "one-slot reserve prevents attachment take")
check(not FluxMailTakeSelected.enabled, "reserved item selection finishes without retry")
freeSlots = 4
inbox[3] = { sender = "Alt", subject = "Sparse slots", money = 0, cod = 0,
	items = { [4] = 31, [12] = 32 }, count = 2 }
Fire("MAIL_INBOX_UPDATE")
FluxMailSelect3:SetChecked(true); FluxMailSelect3.OnClick(FluxMailSelect3)
ns.Flux.Mail.TakeSelected()
check(taken[4] == "item:3" and inbox[3].items[12] == nil, "takes high attachment slot")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(taken[5] == "item:3" and inbox[3] == nil, "takes remaining sparse attachment")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(notices[#notices]:find("Finished taking selected", 1, true), "completion follows all attachments")
inbox[3] = { sender = "Alt", subject = "Loading item", money = 0, cod = 0, items = { 44 } }
delayedItem = { index = 3 }
Fire("MAIL_INBOX_UPDATE")
FluxMailSelect3:SetChecked(true); FluxMailSelect3.OnClick(FluxMailSelect3)
ns.Flux.Mail.TakeSelected()
check(#taken == 5, "waits for attachment metadata")
delayedItem.ready = true
Pump(0.4)
check(taken[6] == "item:3", "takes item once metadata arrives")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
delayedItem = nil
inbox[3] = { sender = "Alt", subject = "First", money = 0, cod = 0, items = {} }
inbox[4] = { sender = "Alt", subject = "Second", money = 0, cod = 0, items = {} }
inbox[5] = { sender = "Other", subject = "Third", money = 0, cod = 0, items = {} }
Fire("MAIL_INBOX_UPDATE")
FluxMailSelect3:SetChecked(true); FluxMailSelect3.OnClick(FluxMailSelect3)
IsControlKeyDown = function() return true end
FluxMailSelect4:SetChecked(true); FluxMailSelect4.OnClick(FluxMailSelect4)
check(FluxMailSelect3.checked and FluxMailSelect4.checked, "control selects same sender")
IsControlKeyDown = nil
IsShiftKeyDown = function() return true end
FluxMailSelect5:SetChecked(true); FluxMailSelect5.OnClick(FluxMailSelect5)
check(FluxMailSelect4.checked and FluxMailSelect5.checked, "shift selects inclusive range")
IsShiftKeyDown = nil
Fire("MAIL_CLOSED")
check(not FluxMailTakeSelected.enabled, "close leaves collection disabled")

local claim, resume
ns.Flux.Mail.AccountTransferReceipts = {
	IsTrackedSubject = function(subject) return subject == "Flux Transfer 100-1" end,
	Take = function(index, slot, wake)
		claim, resume = {}, wake
		TakeInboxItem(index, slot)
		return claim
	end,
}
inbox = {{ sender = "Alt", subject = "Flux Transfer 100-1", money = 0, cod = 0, items = { 17, 18 } }}
AutoLootMailItem = function() error("tracked transfers use exact attachments") end
C_Mail = { IsCommandPending = function() return false end }
Fire("MAIL_SHOW")
FluxMailSelect1:SetChecked(true); FluxMailSelect1.OnClick(FluxMailSelect1)
ns.Flux.Mail.TakeSelected()
check(#taken == 7 and #inbox[1].items == 1, "tracked transfer takes one attachment")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(#taken == 7, "mailbox updates alone cannot advance the cost receipt")
claim.finished, claim.settled = true, true
resume(); Pump(0.2)
check(#taken == 8 and #inbox == 0, "verified receipt wakes the next exact attachment")
Fire("MAIL_INBOX_UPDATE"); Pump(0.2)
check(ns.Flux.Mail.GetJobGroup() == "Select", "last attachment can disappear before cost is reconciled")
claim.finished, claim.settled = true, true
resume(); Pump(0.2)
check(not ns.Flux.Mail.GetJobGroup(), "completed cost receipt settles the mail job")

local observation = {}
local journalDB, character = {}, "Realm.Alt"
UnitGUID = function() return character end
ns.Flux.Inventory = { Store = {
	GetSyncDB = function() return journalDB end,
} }
ns.Flux.Events = {Register = function(event, callback) observation[event] = callback end}
ns.Flux.Timer = {After = C_Timer.After}
ns.Flux.Mail.IsStorageMail = function(_, subject) return subject == "Storage" end
GetInboxItemLink = function(index, slot)
	local h = inbox[index]
	return h and h.items[slot] and ("|Hitem:%d|h[Item]|h"):format(h.items[slot])
end
assert(loadfile("Mail/Inbox.lua"))("_FluxUI", ns)
local mail = ns.Flux.Mail
mail.Inbox.Observe("fixture", function() end)
observation.MAIL_SHOW()
local function Populate(rows)
	inbox = rows
	observation.MAIL_INBOX_UPDATE()
	Pump(0.2)
	return assert(mail.Inbox.GetSnapshot()).envelopes
end
local selected = Populate({
	{ sender = "Alt", subject = "Two stacks", money = 0, cod = 0, count = 2, items = { [4] = 31, [12] = 32 } },
	{ sender = "Alt", subject = "Gold and items", money = 45, cod = 0, items = { 17 } },
	{ sender = "Alt", subject = "COD", money = 0, cod = 25, items = { 20 } },
	{ sender = "Alt", subject = "Storage", money = 0, cod = 0, items = { 23 } },
})
local progress
check(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {
	[selected[1]] = {[4] = true}, [selected[2]] = {[0] = true},
	[selected[3]] = {[1] = true}, [selected[4]] = {[1] = true},
}, function(state, count, total) progress = {state, count, total} end), "starts collection from current snapshot")
mail.ControlInboxSelection("pause")
Fire("MAIL_INBOX_UPDATE"); observation.MAIL_INBOX_UPDATE(); Pump(0.2)
check(progress[1] == "paused" and progress[2] == 1 and progress[3] == 2, "pause follows settlement and excludes COD and storage")
check(inbox[1].items[4] and inbox[2].items[1] and inbox[2].money == 0, "gold-only leaves other attachments in their envelopes")
mail.ControlInboxSelection("pause")
check(inbox[1].items[4] == nil and inbox[1].items[12] == 32, "resume takes only the selected physical slot")
Fire("MAIL_INBOX_UPDATE"); observation.MAIL_INBOX_UPDATE(); Pump(0.2)
check(progress[1] == "done" and progress[2] == 2 and not mail.GetJobGroup(), "batch completes after both exact receipts")

selected = Populate({{ sender = "Alt", subject = "Changed slot", money = 0, cod = 0, items = { 30 } }})
local before = #taken
inbox[1].items[1] = 40
check(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[1] = true}}), "evaluates a selected slot")
check(#taken == before and not mail.GetJobGroup(), "changed item identity stops the queue before a native take")

freeSlots = 0
ns.Flux.Inventory.Containers = {GetCarriedBagIDs = function() return {0} end}
ns.Flux.Container.GetNumSlots = function() return 1 end
ns.Flux.Container.GetItemInfo = function() return {itemID = 30, stackCount = 8, hyperlink = "|Hitem:30|h[Item]|h"} end
ns.Flux.Item = {GetInfo = function() return "Item", nil, nil, nil, nil, nil, nil, 10 end}
ns.Flux.AcquisitionCosts = {GetIdentity = function(link) return link:match("|H(item:%d+)") end}
selected = Populate({
	{ sender = "Alt", subject = "Fits partial stack", money = 0, cod = 0, items = { 30 } },
	{ sender = "Alt", subject = "Does not fit", money = 0, cod = 0, items = { 31 } },
})
check(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[1] = true}, [selected[2]] = {[1] = true}}),
	"starts a batch with no empty slots")
check(#taken == before + 1 and inbox[1].items[1] == 31, "skips a blocked item and takes the one that fits the exact partial stack")
mail.ControlInboxSelection("cancel")
Fire("MAIL_INBOX_UPDATE"); observation.MAIL_INBOX_UPDATE(); Pump(0.2)
check(mail.GetJobGroup() == "Select", "disappearance alone does not settle a take")
Fire("MAIL_SUCCESS", 31); Pump(0.2)
check(mail.GetJobGroup() == "Select", "an unrelated item receipt does not settle the take")
Fire("MAIL_SUCCESS", 30); Pump(0.2)
check(not mail.GetJobGroup() and #taken == before + 1, "cancel waits for the issued collection before releasing the worker")
check(not mail.GetUnconfirmedInboxCollection(), "a settled take clears its journal entry")

freeSlots = 4
selected = Populate({{ sender = "Alt", subject = "Interrupted collection", money = 0, cod = 0, items = {30, 31} }})
local nativeTake, uncertainTakes = TakeInboxItem, 0
TakeInboxItem = function()
	uncertainTakes = uncertainTakes + 1
	check(journalDB.MailCollectionJournal.pending[character].slot == 2, "the submitted slot is recorded before the native call")
end
check(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[1] = true, [2] = true}}), "starts the interrupted job")
Fire("MAIL_CLOSED"); observation.MAIL_CLOSED()
local attempt = assert(mail.GetUnconfirmedInboxCollection())
check(attempt.subject == "Interrupted collection" and attempt.completed == 0 and attempt.total == 2 and attempt.link:find("item:31"),
	"the unresolved attempt retains the selected item and progress")
check(not mail.AcknowledgeInboxCollection(attempt), "a closed mailbox cannot acknowledge an attempt")
character = "Realm.Other"
check(not mail.GetUnconfirmedInboxCollection(), "an unresolved retrieval is scoped to its character")
character = "Realm.Alt"
assert(loadfile("Mail/Select.lua"))("_FluxUI", ns)
eventFrame = frames[#frames]
Fire("MAIL_SHOW")
observation.MAIL_SHOW()
selected = Populate(inbox)
check(mail.GetUnconfirmedInboxCollection() == attempt, "the saved attempt is visible to a reloaded worker")
check(not mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[2] = true}}) and uncertainTakes == 1,
	"reopening neither replays the interrupted command nor starts another exact batch")
check(mail.ReviewInboxCollection(attempt) == "present", "a complete live inbox still shows the recorded contents")
local originalTotal = GetInboxNumItems
GetInboxNumItems = function() return 1, 2 end
check(mail.ReviewInboxCollection(attempt) == "waiting", "an inbox page cannot prove uniqueness")
GetInboxNumItems = originalTotal
local identical = {sender = "Alt", subject = "Interrupted collection", money = 0, cod = 0, items = {30, 31}}
selected = Populate({identical, inbox[1]})
check(mail.ReviewInboxCollection(attempt) == "ambiguous", "duplicate envelopes cannot identify a unique match")
selected = Populate({
	{sender = "Elsewhere", subject = "Unrelated mail", money = 0, cod = 0, items = {70}},
	identical,
})
check(mail.ReviewInboxCollection(attempt) == "present", "a match can move to a new inbox index")
identical.items[2] = 33
check(mail.ReviewInboxCollection(attempt) == "missing", "a changed live slot invalidates the cached match")
identical.items[2] = nil
Populate({identical})
check(mail.ReviewInboxCollection(attempt) == "attachment-removed", "a unique remainder identifies the removed slot")
local readItem = GetInboxItem
GetInboxItem = function(index, slot)
	if index == 1 and slot == 2 then return nil, 31 end
	return readItem(index, slot)
end
check(mail.ReviewInboxCollection(attempt) == "missing", "an item ID in the live slot blocks a removed result even with delayed metadata")
GetInboxItem = readItem
Populate({identical, {sender = "Alt", subject = "Interrupted collection", money = 0, cod = 0, items = {30, 31}}})
check(mail.ReviewInboxCollection(attempt) == "ambiguous", "unchanged and changed envelopes cannot identify a unique outcome")
identical.items[2] = 33
Populate({identical})
check(mail.GetUnconfirmedInboxCollection() == attempt and uncertainTakes == 1,
	"missing evidence neither settles nor repeats the operation")
local savedEvidence = attempt.before
attempt.before = nil
check(mail.ReviewInboxCollection(attempt) == "legacy", "older journal entries remain reviewable")
attempt.before = savedEvidence
check(not mail.AcknowledgeInboxCollection({}) and mail.AcknowledgeInboxCollection(attempt) and not mail.GetUnconfirmedInboxCollection()
	and uncertainTakes == 1, "review clears only the displayed attempt without dispatching mail")
TakeInboxItem = nativeTake

do
	local nativeMoney, wallet = TakeInboxMoney, 1000
	GetMoney = function() return wallet end
	TakeInboxMoney = function() end
	local envelope = {sender = "Alt", subject = "Interrupted gold pickup", money = 35, cod = 0, items = {40}}
	local selected = Populate({envelope})
	assert(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[0] = true}}))
	local attempt = assert(journalDB.MailCollectionJournal.pending[character])
	check(attempt.walletBefore == 1000, "captures the sender's live wallet before the pickup")
	Fire("MAIL_CLOSED"); observation.MAIL_CLOSED()
	assert(loadfile("Mail/Select.lua"))("_FluxUI", ns)
	eventFrame = frames[#frames]
	Fire("MAIL_SHOW"); observation.MAIL_SHOW()
	envelope.money = 0
	Populate({envelope})
	check(mail.ReviewInboxCollection(attempt) == "money-removed", "an empty money slot alone is not a wallet receipt")
	wallet = 1035
	check(mail.ReviewInboxCollection(attempt) == "money-collected", "the unique remaining envelope and exact wallet gain verify pickup")
	check(mail.AcknowledgeInboxCollection(attempt), "the user can acknowledge the confirmed pickup without dispatch")
	TakeInboxMoney, GetMoney = nativeMoney, nil
end

do
	local nativeMoney = TakeInboxMoney
	local wallet, sends = 1000, 0
	GetMoney = function() return wallet end
	TakeInboxMoney = function() sends = sends + 1 end
	for _, duplicate in ipairs({false, true}) do
		wallet = 1000
		local moneyMail = {sender = "Alt", subject = "Final gold", money = 35, cod = 0, items = {}}
		local second = duplicate and moneyMail or {sender = "Peer", subject = "Other mail", money = 0, cod = 0, items = {40}}
		local selected = Populate({moneyMail, second})
		assert(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[0] = true}}))
		local attempt = assert(journalDB.MailCollectionJournal.pending[character])
		Fire("MAIL_CLOSED"); observation.MAIL_CLOSED()
		assert(loadfile("Mail/Select.lua"))("_FluxUI", ns)
		eventFrame = frames[#frames]
		Fire("MAIL_SHOW"); observation.MAIL_SHOW()
		Populate({{sender = "Peer", subject = "Other mail", money = 0, cod = 0, items = {40}}})
		check(mail.ReviewInboxCollection(attempt) == "missing", "a vanished envelope alone does not verify its gold")
		wallet = 1035
		local expected = duplicate and "missing" or "money-collected-envelope-removed"
		check(mail.ReviewInboxCollection(attempt) == expected, "gold on a vanished envelope needs a unique pre-pickup match")
		GetInboxNumItems = function() return 1, 2 end
		Populate(inbox)
		GetInboxNumItems = originalTotal
		check(mail.ReviewInboxCollection(attempt) == "waiting", "an older partial snapshot cannot certify a now-smaller inbox")
		check(mail.AcknowledgeInboxCollection(attempt), "the review remains separately acknowledged")
	end
	check(sends == 2, "reopening and review never repeat the pickup")
	TakeInboxMoney, GetMoney = nativeMoney, nil
end

do
	local nativeTake, issued = TakeInboxItem, 0
	local container = ns.Flux.Container
	local getBagItem = container.GetItemInfo
	local carried, suffix, unknown
	ns.Flux.MailStorage = {Transfer = {Identity = function(link) return link:match("|H(item:[^|]+)|h") end}}
	container.GetItemInfo = function()
		if unknown then return nil, false end
		return {itemID = 30, stackCount = carried, hyperlink = "|Hitem:30" .. suffix .. "|h[Item]|h"}
	end
	TakeInboxItem = function() issued = issued + 1 end
	for _, duplicate in ipairs({false, true}) do
		carried, suffix = 4, ""
		local itemMail = {sender = "Alt", subject = "Final attachment", money = 0, cod = 0, items = {30}}
		local second = duplicate and itemMail or {sender = "Peer", subject = "Other mail", money = 0, cod = 0, items = {40}}
		local selected = Populate({itemMail, second})
		assert(mail.ProcessInboxSelection(mail.Inbox.GetSnapshot(), {[selected[1]] = {[1] = true}}))
		local attempt = assert(journalDB.MailCollectionJournal.pending[character])
		check(attempt.bagCountBefore == (not duplicate and 4 or nil), "the bag baseline requires a unique original envelope")
		Fire("MAIL_CLOSED"); observation.MAIL_CLOSED()
		assert(loadfile("Mail/Select.lua"))("_FluxUI", ns)
		eventFrame = frames[#frames]
		Fire("MAIL_SHOW"); observation.MAIL_SHOW()
		Populate({second})
		check(mail.ReviewInboxCollection(attempt) ~= "attachment-collected-envelope-removed", "a disappearance alone is insufficient")
		carried, suffix = 5, ":1"
		check(mail.ReviewInboxCollection(attempt) ~= "attachment-collected-envelope-removed", "a different variant cannot prove collection")
		suffix, unknown = "", true
		check(mail.ReviewInboxCollection(attempt) ~= "attachment-collected-envelope-removed", "unreadable bags cannot prove collection")
		unknown = false
		if not duplicate then
			check(mail.ReviewInboxCollection(attempt) == "attachment-collected-envelope-removed", "the exact gain and disappearance verify pickup")
		else
			check(mail.ReviewInboxCollection(attempt) == "present", "a remaining identical envelope prevents confirmation")
		end
		check(mail.AcknowledgeInboxCollection(attempt), "verification still requires acknowledgement")
	end
	check(issued == 2, "review and acknowledgement do not repeat collection")
	TakeInboxItem, container.GetItemInfo, ns.Flux.MailStorage = nativeTake, getBagItem, nil
end

inbox = {{sender = "Alt", subject = "Final envelope", money = 0, cod = 0, items = {31, 32}, count = 2}}
C_Mail = nil
local requested = {}
local cachedItem = GetInboxItem
GetInboxItem = function(index, slot)
	if #requested == 1 and inbox[1] and inbox[1].count == 2 then return end
	local _, itemID, _, count = cachedItem(index, slot)
	return nil, itemID, nil, count
end
TakeInboxItem = function(index, slot)
	requested[#requested + 1] = slot
	C_Timer.After(0.6, function() nativeTake(index, slot) end)
end
mail.ProcessSelected("take", {{index = 1, header = {
	sender = "Alt", subject = "Final envelope", money = 0, cod = 0, items = 2,
}}}, "OpenAll")
Pump(0.45)
check(#requested == 1 and requested[1] == 2, "Open All accepts a known unnamed item and never retries a temporarily blank slot")
Pump(1.8)
check(#requested == 2 and requested[2] == 1 and #inbox == 0 and not mail.GetJobGroup(),
	"Open All finishes the last envelope when native updates arrive without another event")

do
	local readHeader, readTotal = GetInboxHeaderInfo, GetInboxNumItems
	local secret = {}
	function issecretvalue(value) return value == secret end
	local hidden = "header"
	GetInboxHeaderInfo = function(index)
		if hidden == "header" then return nil, nil, "Alt", secret, 0, 0, 20, 2 end
		return readHeader(index)
	end
	GetInboxNumItems = function()
		if hidden == "count" then return 1, secret end
		return readTotal()
	end
	GetInboxItem = function(index, slot)
		if hidden == "item" then return secret, secret, nil, secret, nil, nil, secret end
		return cachedItem(index, slot)
	end
	inbox = {{sender = "Alt", subject = "Readable later", money = 0, cod = 0, items = {31, 32}, count = 2}}
	requested = {}
	TakeInboxItem = function(_, slot) requested[#requested + 1] = slot end
	mail.ProcessSelected("take", {{index = 1, header = {
		sender = "Alt", subject = "Readable later", money = 0, cod = 0, items = 2,
	}}}, "OpenAll")
	Pump(0.35)
	check(#requested == 0 and mail.GetJobGroup() == "OpenAll", "Open All waits on an unreadable header")
	hidden = "count"
	Pump(0.35)
	check(#requested == 0, "Open All waits until the mailbox total can qualify a future receipt")
	hidden = "item"
	Pump(0.35)
	check(#requested == 0, "Open All leaves an unreadable attachment untouched")
	hidden = nil
	Pump(0.35)
	check(#requested == 1 and requested[1] == 2, "collection resumes as soon as the attachment is readable")
	for _, field in ipairs({"header", "count", "item"}) do
		hidden = field
		Fire("MAIL_INBOX_UPDATE"); Pump(0.3)
		check(#requested == 1 and mail.GetJobGroup() == "OpenAll", "an unreadable " .. field .. " cannot advance an issued take")
	end
	nativeTake(1, 2)
	hidden = nil
	Fire("MAIL_INBOX_UPDATE"); Pump(0.3)
	check(#requested == 2 and requested[2] == 1, "verified progress permits the remaining attachment")
	nativeTake(1, 1)
	Fire("MAIL_INBOX_UPDATE"); Pump(0.3)
	check(not mail.GetJobGroup() and #inbox == 0, "decreasing inbox total proves the final removal")
	GetInboxHeaderInfo, GetInboxNumItems, issecretvalue = readHeader, readTotal, nil
end
do
	local external, issued = true, 0
	local take = TakeInboxItem
	mail.HasExternalMailboxOwner = function() return external end
	inbox = {{sender = "Alt", subject = "Two stacks", money = 0, cod = 0, items = {31, 32}, count = 2}}
	local selection = {{index = 1, header = {sender = "Alt", subject = "Two stacks", money = 0, cod = 0, items = 2}}}
	TakeInboxItem = function() issued = issued + 1 end
	mail.ProcessSelected("take", selection, "OpenAll")
	check(not mail.GetJobGroup() and issued == 0, "an external owner blocks a new inbox collection")
	external = false
	mail.ProcessSelected("take", selection, "OpenAll")
	Pump(0.35)
	check(issued == 1, "Flux begins the collection after the external UI releases the mailbox")
	external = true
	inbox[1].items[2], inbox[1].count = nil, 1
	Fire("MAIL_INBOX_UPDATE")
	Pump(0.35)
	check(issued == 1 and not mail.GetJobGroup() and inbox[1].count == 1,
		"an external owner acquired mid-batch stops additional native commands")
	TakeInboxItem, mail.HasExternalMailboxOwner = take, nil
end
print("Flux mail select: " .. checks .. " checks passed")
