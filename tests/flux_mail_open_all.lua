-- Settings persistence, inbox footer geometry, and safe mail-type filtering.
local checks = 0
local function check(ok, label) checks = checks + 1; assert(ok, label) end
local frames = {}
local function widget(name)
	local f = { events = {}, shown = true, name = name }
	function f:RegisterEvent(event) self.events[event] = true end
	function f:SetScript(kind, fn) self[kind] = fn end
	function f:SetSize(w, h) self.width, self.height = w, h end
	function f:SetPoint(...) self.point = { ... } end
	function f:SetFrameLevel(level) self.frameLevel = level end
	function f:GetFrameLevel() return self.frameLevel or 0 end
	function f:EnableMouse() end
	function f:RegisterForClicks(button) self.clicks = button end
	function f:SetHitRectInsets() end
	function f:SetNormalTexture() end
	function f:SetHighlightTexture() end
	function f:SetDisabledTexture() end
	function f:SetPushedTexture() end
	function f:SetShown(on) self.shown = on; self.shownWrites = (self.shownWrites or 0) + 1 end
	function f:IsShown() return self.shown end
	function f:SetText(text) self.text = text; self.textWrites = (self.textWrites or 0) + 1 end
	function f:GetText() return self.text end
	function f:GetFontString() return nil end
	function f:GetName() return self.name end
	frames[#frames + 1] = f
	if name then _G[name] = f end
	return f
end
CreateFrame = function(_, name, parent, template)
	local frame = widget(name)
	frame.parent, frame.template = parent, template
	return frame
end
UIParent = widget("UIParent")
MailFrame = widget("MailFrame")
InboxFrame = widget("InboxFrame")
OpenAllMail = widget("OpenAllMail")
UIDropDownMenu_Initialize = function(frame, fill) frame.fill = fill end
UIDropDownMenu_CreateInfo = function() return {} end
local menuEntries = {}
UIDropDownMenu_AddButton = function(info) menuEntries[#menuEntries + 1] = info end
ToggleDropDownMenu = function(_, _, frame) frame.fill(frame, 1) end
local shifted = false
IsShiftKeyDown = function() return shifted end
AUCTION_SOLD_MAIL_SUBJECT = "Auction sold: %s"
local inbox = {
	{ sender = "COD", subject = "Pay", money = 0, cod = 50, items = 1 },
	{ sender = "Auction House", subject = "Auction sold: Sword", money = 100, cod = 0, items = 0 },
	{ sender = "Alt", subject = "Supplies", money = 0, cod = 0, items = 1 },
}
local extraMail = 0
GetInboxNumItems = function() return #inbox, #inbox + extraMail end
GetInboxHeaderInfo = function(i)
	local h = inbox[i]
	return nil, nil, h.sender, h.subject, h.money, h.cod, 20, h.items, false, false, false, false, false
end
local calls = {}
local ns = { Flux = { Mail = { ProcessSelected = function(mode, list, group, page)
	calls[#calls + 1] = { mode = mode, list = list, group = group, page = page }
end } } }
assert(loadfile("Mail/Settings.lua"))("_FluxUI", ns)
assert(loadfile(arg[1] or "Mail/OpenAll.lua"))("_FluxUI", ns)
local mail = ns.Flux.Mail
check(mail.GetSetting("OpenSpeed") == 0, "opening speed defaults to zero")
check(mail.GetSetting("SendMail", "UseMailStorage") == false, "alt delivery defaults to Normal Mail")
mail.SetSetting("SendMail", "UseMailStorage", true)
check(FluxMailDB.settings.SendMail.UseMailStorage == true and mail.GetSetting("SendMail", "UseMailStorage") == true,
	"the explicit storage choice is stored in the mail profile")
mail.SetSetting("SendMail", "UseMailStorage", false)
check(mail.GetSetting("OpenAll", "KeepFreeSpace") == 2, "two free bag slots by default")
mail.SetSetting("OpenSpeed", nil, 0.5)
mail.SetSetting("OpenAll", "KeepFreeSpace", 5)
check(mail.GetSetting("OpenSpeed") == 0.5, "explicit opening speed persists")
mail.SetSetting("OpenSpeed", nil, 0)
check(mail.GetSetting("OpenAll", "KeepFreeSpace") == 5, "bag reserve preference persists")
check(mail.GetMailType("Auction sold: Sword") == "AHSuccess", "auction subject classified")
check(mail.GetMailType("Supplies") == "NonAHMail", "ordinary subject classified")
for _, frame in ipairs(frames) do
	if frame.events.MAIL_SHOW and frame.OnEvent then frame.OnEvent(frame, "MAIL_SHOW") end
end
check(FluxMailSettingsButton and FluxMailSettingsButton.width == 76 and FluxMailSettingsButton.height == 22
	and FluxMailSettingsButton.template == "UIPanelButtonTemplate" and FluxMailSettingsButton.text == "Settings"
	and FluxMailSettingsButton.parent == MailFrame and FluxMailSettingsButton.frameLevel == 550,
	"top Settings uses a full labelled native button on the mailbox layer")
local settingsPoint = FluxMailSettingsButton.point
check(settingsPoint[1] == "TOPRIGHT" and settingsPoint[2] == MailFrame and settingsPoint[3] == "TOPRIGHT"
	and settingsPoint[4] == -38 and settingsPoint[5] == -1, "Settings has an inside title-bar fallback without Close")
check(FluxMailOpenAllButton and FluxMailOpenAllButton.width == 120, "Open All matches button width")
local anchor = FluxMailOpenAllButton.point
check(anchor[1] == "CENTER" and anchor[2] == OpenAllMail and anchor[3] == "CENTER" and (anchor[4] or 0) == 0,
	"Open All follows the native inbox footer center")
check(not OpenAllMail:IsShown(), "native Open All yields to Flux button")
menuEntries = {}
local arrow = FluxMailOpenAllMenuButton
check(arrow.clicks == "LeftButtonUp", "Open All arrow registers left release")
arrow.OnClick(arrow, "LeftButton", true)
arrow.OnClick(arrow, "RightButton", false)
check(#menuEntries == 0, "Open All arrow ignores the left press and right release")
arrow.OnClick(arrow, "LeftButton", false)
check(#menuEntries == 4 and menuEntries[1].text == "AH-related mail" and menuEntries[4].text == "Collect only",
	"Open All arrow opens its filters and one-time actions on left release")
mail.OpenAll()
check(#calls == 1 and #calls[1].list == 2 and calls[1].group == "OpenAll", "eligible mail selected for worker")
check(calls[1].list[1].index == 3 and calls[1].list[2].index == 2, "descending index order")
check(calls[1].page.overflow == false, "a complete inbox needs no overflow continuation")
mail.SetSetting("OpenAll", "AHSuccess", false)
mail.OpenAll()
check(#calls[2].list == 1 and calls[2].list[1].index == 3, "auction filter applied")
shifted = true
mail.OpenAll()
check(#calls[3].list == 2, "shift overrides filter but not COD guard")
mail.SetSetting("Modules", "OpenAll", false)
check(OpenAllMail:IsShown() and not FluxMailOpenAllButton:IsShown(), "module switch restores native button")

menuEntries = {}
FluxMailSettingsButton.OnClick(FluxMailSettingsButton)
check(#menuEntries > 10 and menuEntries[1].text == "Flux Mail", "settings menu has modules")
menuEntries = {}
UIDROPDOWNMENU_MENU_VALUE = "OpenAllKeepFree"
FluxMailSettingsDropdown.fill(FluxMailSettingsDropdown, 4)
check(#menuEntries == 10 and menuEntries[5].text == "5" and menuEntries[5].checked,
	"keep-free submenu exposes selected five-slot reserve")
menuEntries = {}
UIDROPDOWNMENU_MENU_VALUE = "OpenSpeed"
FluxMailSettingsDropdown.fill(FluxMailSettingsDropdown, 2)
check(#menuEntries == 24 and menuEntries[1].checked and menuEntries[1].text == "0.00",
	"opening-speed submenu includes zero delay")

FluxLogistics_IsStorageMail = function(index) return index == 3 end
for _, frame in ipairs(frames) do
	if frame.events.ADDON_LOADED and frame.OnEvent then frame.OnEvent(frame, "ADDON_LOADED", "FluxLogistics") end
end
check(FluxMailOpenAllButton:IsShown() and not OpenAllMail:IsShown() and not arrow:IsShown(),
	"disabled-module fallback routes through the guarded button")
shifted = false
mail.OpenAll()
check(#calls[4].list == 1 and calls[4].list[1].index == 2,
	"fallback opens ordinary mail and leaves managed storage untouched")
mail.SetSetting("Modules", "OpenAll", true)
mail.OpenAll()
check(#calls == 4, "filtered Open All leaves a storage-only eligible inbox untouched")
shifted = true
mail.OpenAll()
check(#calls[5].list == 1 and calls[5].list[1].index == 2,
	"shift override opens ordinary mail and leaves managed storage untouched")

local headerReads, classifications = 0, 0
for index = 1, 100 do
	local managed = index % 2 == 0
	inbox[index] = { sender = managed and "Alt" or "Friend", subject = "Mail " .. index, money = index * 100,
		cod = managed and index or 0, items = 1, returned = index % 3 == 0, gm = managed }
end
GetInboxHeaderInfo = function(index)
	headerReads = headerReads + 1
	local h = inbox[index]
	return nil, nil, h.sender, h.subject, h.money, h.cod, 20, h.items, false, h.returned, false, false, h.gm
end
FluxLogistics_IsStorageMail = function(index, subject, sender, money, cod, returned, gm)
	classifications = classifications + 1
	local h = inbox[index]
	assert(subject == h.subject and sender == h.sender and money == h.money and cod == h.cod
		and returned == h.returned and gm == h.gm, "classifier receives the live header already read by Open All")
	return index % 2 == 0
end
mail.OpenAll()
check(headerReads == 100 and classifications == 100 and #calls[6].list == 50,
	"100-message Open All reads and classifies each header once")

local function Emit(event)
	for _, frame in ipairs(frames) do
		if frame.events[event] and frame.OnEvent then frame.OnEvent(frame, event) end
	end
end
local function FooterWrites()
	return (FluxMailOpenAllButton.shownWrites or 0) + (FluxMailOpenAllButton.textWrites or 0)
		+ (FluxMailOpenAllMenuButton.shownWrites or 0) + (OpenAllMail.shownWrites or 0)
end
local before = FooterWrites()
for _ = 1, 80 do Emit("MAIL_INBOX_UPDATE") end
check(FooterWrites() == before, "unchanged inbox updates leave the footer untouched")
OpenAllMail:SetShown(true)
Emit("MAIL_INBOX_UPDATE")
check(not OpenAllMail:IsShown(), "an inbox update restores ownership if the native button was shown")
mail.OnJobStateChanged(true, "OpenAll")
check(FluxMailOpenAllButton:GetText() == "In Progress", "job start still updates the label")
do
	local phase, command = "running"
	mail.GetOpenAllProgress = function() return phase, 1, 3 end
	mail.ControlOpenAll = function(action)
		command = action
		phase = action == "resume" and "running" or action == "pause" and "paused" or nil
		mail.OnJobStateChanged(phase ~= nil, "OpenAll")
	end
	local function openActions()
		menuEntries = {}
		arrow.OnClick(arrow, "LeftButton", false)
		check(menuEntries[1].text == "1 / 3 loaded messages checked", "menu reports the checked rows")
		return menuEntries[2]
	end
	local pause = openActions()
	check(pause.text == "Pause Open All", "running menu offers Pause")
	pause.func()
	check(command == "pause" and FluxMailOpenAllButton:GetText() == "Paused", "pause has a distinct footer label")
	local resume = openActions()
	check(resume.text == "Resume Open All", "paused menu offers Resume")
	resume.func()
	check(command == "resume" and FluxMailOpenAllButton:GetText() == "In Progress", "resume restores the running state")
	mail.OpenAll()
	check(command == "cancel" and FluxMailOpenAllButton:GetText() == "Open All", "the primary button cancels the active job")
	mail.GetOpenAllProgress, mail.ControlOpenAll = nil, nil
	mail.OnJobStateChanged(true, "OpenAll")
end
before = FooterWrites()
for _ = 1, 30 do Emit("MAIL_INBOX_UPDATE") end
check(FooterWrites() == before, "an unchanged running label does not repaint")
mail.OnJobStateChanged(false, "OpenAll")
check(FluxMailOpenAllButton:GetText() == "Open All", "job completion restores the label")
Emit("MAIL_CLOSED")
check(not FluxMailOpenAllButton:IsShown() and not FluxMailOpenAllMenuButton:IsShown() and not OpenAllMail:IsShown(),
	"mail close hides the native and Flux footer")
before = FooterWrites()
Emit("MAIL_INBOX_UPDATE")
check(FooterWrites() == before, "late closed-mailbox update leaves the hidden state intact")

local previousTemplate, find = AUCTION_SOLD_MAIL_SUBJECT, string.find
local parses = 0
AUCTION_SOLD_MAIL_SUBJECT = "Auction [sold]: %s / %s (paid)"
string.find = function(value, pattern, ...)
	if value == AUCTION_SOLD_MAIL_SUBJECT and pattern == "%s" then parses = parses + 1 end
	return find(value, pattern, ...)
end
local subject = "Auction [sold]: Sword / Buyer (paid)"
check(mail.GetMailType(subject) == "AHSuccess", "changed localized template preserves multiple wildcards and punctuation")
check(parses == 3, "new template scans its three literal segments")
local classified = 0
for _ = 1, 64 do
	if mail.GetMailType(subject) == "AHSuccess" then classified = classified + 1 end
end
string.find = find
check(classified == 64 and parses == 3, "stable localized template reuses the parsed segments")
check(mail.GetMailType("Prefix " .. subject) == "NonAHMail", "literal leading text anchors the template")
check(mail.GetMailType(subject .. " later") == "NonAHMail", "literal ending text anchors the template")
AUCTION_SOLD_MAIL_SUBJECT = previousTemplate
check(mail.GetMailType("Auction sold: Sword") == "AHSuccess", "restoring a template uses its current value")
do
	local secret = {}
	function issecretvalue(value) return value == secret end
	inbox = {
		{sender = "Alt", subject = secret, money = 0, cod = 0, items = 1},
		{sender = "Alt", subject = "COD unavailable", money = 0, cod = secret, items = 1},
		{sender = nil, subject = "Incomplete header", money = 0, cod = 0, items = 1},
		{sender = "Alt", subject = "Ordinary mail", money = 0, cod = 0, items = 1},
	}
	local before, readCount = #calls, GetInboxNumItems
	FluxLogistics_IsStorageMail = function(index) assert(index == 4); return false end
	Emit("MAIL_SHOW")
	GetInboxNumItems = function() return secret end
	mail.OpenAll()
	check(#calls == before, "Open All leaves the inbox untouched when the message count is unreadable")
	GetInboxNumItems = readCount
	mail.OpenAll()
	check(#calls == before + 1 and #calls[#calls].list == 1 and calls[#calls].list[1].index == 4,
		"Open All only selects the readable envelope even with shift held")
	issecretvalue = nil
end
mail.SetSetting("Modules", "OpenAll", true)
FluxLogistics_IsStorageMail = nil
extraMail = 4
mail.OpenAll()
local page = calls[#calls].page
check(page and page.shown == #inbox and page.removed == 0, "an overflow inbox captures a continuation")
local previousClassifier = mail.IsStorageMail
mail.IsStorageMail = function(_, subject) return subject == "Stored parcel" end
inbox = {
    {sender = "Alt", subject = "Loaded supplies", money = 0, cod = 0, items = 1},
    {sender = "Alt", subject = "Stored parcel", money = 0, cod = 0, items = 1},
    {sender = "Alt", subject = "C.O.D.", money = 0, cod = 50, items = 1},
}
local eligible = page.build(3)
check(#eligible == 1 and eligible[1].index == 1, "newly visible mail reuses storage and C.O.D. filters")
inbox[1].items = 0
HasInboxItem = function(index, slot) return index == 1 and slot == 1 end
eligible = page.build(3, {sender = "Alt", subject = "Loaded supplies"})
check(#eligible == 1 and eligible[1].tookAttachment,
	"resuming partial collection keeps the remaining slot when the header is already empty")
mail.IsStorageMail = previousClassifier
do
	AUCTION_WON_MAIL_SUBJECT = "Auction won: %s"
	AUCTION_REMOVED_MAIL_SUBJECT = "Auction cancelled: %s"
	AUCTION_EXPIRED_MAIL_SUBJECT = "Auction expired: %s"
	AUCTION_OUTBID_MAIL_SUBJECT = "Outbid on: %s"
	inbox = {
		{sender = "Alt", subject = "Mixed", money = 10, cod = 0, items = 1},
		{sender = "Auction House", subject = "Proceeds invoice", money = 20, cod = 0, items = 1, invoice = "seller"},
		{sender = "Auction House", subject = "Purchase invoice", money = 0, cod = 0, items = 1, invoice = "buyer"},
		{sender = "Auction House", subject = "Auction cancelled: Sword", money = 0, cod = 0, items = 1},
		{sender = "Auction House", subject = "Auction expired: Wool", money = 0, cod = 0, items = 1},
		{sender = "Auction House", subject = "Outbid on: Linen", money = 30, cod = 0, items = 0},
		{sender = "Alt", subject = "Stored", money = 20, cod = 0, items = 1, invoice = "buyer"},
		{sender = "Alt", subject = "Auction won: COD", money = 0, cod = 50, items = 1},
		{sender = "GM", subject = "Auction sold: GM", money = 100, cod = 0, items = 1, gm = true},
		{sender = "Alt", subject = "Disenchant", money = 10, cod = 0, items = 1},
	}
	mail.IsStorageMail = function(_, subject) return subject == "Stored" end
	mail.IsDisenchantShipment = function(subject) return subject == "Disenchant" end
	GetInboxInvoiceInfo = function(index) return inbox[index].invoice end
	menuEntries = {}
	UIDROPDOWNMENU_MENU_VALUE = "OpenAllCollect"
	FluxMailOpenAllDropdown.fill(FluxMailOpenAllDropdown, 2)
	check(#menuEntries == 5 and menuEntries[5].text == "Expires within 3 days",
		"Collect only offers the four content actions and expiring mail")
	local expected = {{6, 2, 1}, {2}, {3}, {5, 4}}
	for index, indices in ipairs(expected) do
		local entry = menuEntries[index]
		local before = #calls
		entry.func()
		local job = calls[#calls]
		check(#calls == before + 1 and #job.list == #indices and job.group == "OpenAll",
			entry.text .. " starts one scoped job and excludes protected mail")
		check(job.page.contents == (index <= 2 and "money" or "items"), entry.text .. " constrains worker contents")
		local rebuilt = job.page.build(#inbox)
		for position, envelope in ipairs(indices) do
			check(job.list[position].index == envelope and rebuilt[position].index == envelope,
				entry.text .. " preserves scope after rebuilding")
		end
	end
	check(mail.GetSetting("OpenAll", "AHSuccess") == false, "one-time actions leave saved Open All filters intact")
	local secret = {}
	issecretvalue = function(value) return value == secret end
	local days = {3, 0.1, 3.01, 0, -1, secret, 1, 1, 1, 1}
	GetInboxHeaderInfo = function(index)
		local h = inbox[index]
		return nil, nil, h.sender, h.subject, h.money, h.cod, days[index], h.items, nil, nil, nil, nil, h.gm
	end
	menuEntries[5].func()
	local job = calls[#calls]
	check(job.page.readExpiry and job.page.contents == nil and #job.list == 2
		and job.list[1].index == 2 and job.list[2].index == 1,
		"expiring collection includes both money and items through day three and excludes protected or unreadable mail")
	days[2] = nil
	check(not job.page.matches(2, {daysLeft = days[2]}) and #job.page.build(#inbox) == 1,
		"an unavailable expiry is skipped both in a rebuilt list and before pickup")
	days[3] = 2
	local rebuilt = job.page.build(#inbox)
	check(#rebuilt == 2 and rebuilt[1].index == 3, "newly expiring mail qualifies after a refresh")
	inbox[1].money, inbox[1].items = 0, 0
	local partial = job.page.build(#inbox, {sender = "Alt", subject = "Mixed"})
	check(#partial == 2 and partial[2].tookAttachment, "expiring collection resumes after an early zero count")
	issecretvalue = nil
	local count = #calls
	mail.GetJobGroup = function() return "Restock" end
	menuEntries[1].func()
	check(#calls == count, "a scoped collection leaves the active mail worker alone")
	local trackedCalls = 0
	mail.RegisterTrackedDeliveryCollector(function() trackedCalls = trackedCalls + 1; return true end)
	menuEntries = {}
	FluxMailOpenAllDropdown.fill(FluxMailOpenAllDropdown, 2)
	check(#menuEntries == 6 and menuEntries[6].text == "Tracked logistics deliveries",
		"the tracked delivery action appears when the companion registers")
	local collectTracked = menuEntries[6].func
	collectTracked()
	check(trackedCalls == 0, "the tracked collection does not interrupt a Flux pickup")
	mail.GetJobGroup = nil
	FluxUI_IsInboxBatchActive = function() return true end
	collectTracked()
	check(trackedCalls == 0, "the tracked collection does not interrupt the native batch")
	FluxUI_IsInboxBatchActive = nil
	check(collectTracked() and trackedCalls == 1 and #calls == count,
		"the menu dispatches only through the tracked delivery collector")
	Emit("MAIL_CLOSED")
	collectTracked()
	check(trackedCalls == 1, "a stale menu action after closing the mailbox does not dispatch")
end
do
	local external = true
	mail.HasExternalMailboxOwner = function() return external end
	for _, frame in ipairs(frames) do
		if frame.events.MAIL_SHOW and frame.OnEvent then frame.OnEvent(frame, "MAIL_SHOW") end
	end
	local count = #calls
	local tracked = 0
	mail.RegisterTrackedDeliveryCollector(function() tracked = tracked + 1 end)
	mail.OpenAll()
	mail.CollectOpenAll("ordinary")
	mail.CollectTrackedDeliveries()
	check(#calls == count and tracked == 0 and not FluxMailOpenAllButton:IsShown() and OpenAllMail:IsShown(),
		"an external owner suppresses Flux Open All and scoped collection without hiding the native control")
	external = false
	mail.RefreshOpenAllControls()
	mail.CollectTrackedDeliveries()
	check(tracked == 1 and FluxMailOpenAllButton:IsShown(), "releasing the external mailbox restores Flux controls")
end
print("Flux mail open all: " .. checks .. " checks passed")
