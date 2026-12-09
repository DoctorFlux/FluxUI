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
GetInboxNumItems = function() return #inbox, #inbox end
GetInboxHeaderInfo = function(i)
	local h = inbox[i]
	return nil, nil, h.sender, h.subject, h.money, h.cod, 20, h.items, false, false, false, false, false
end
local calls = {}
local ns = { Flux = { Mail = { ProcessSelected = function(mode, list, group)
	calls[#calls + 1] = { mode = mode, list = list, group = group }
end } } }
assert(loadfile("Mail/Settings.lua"))("_FluxUI", ns)
assert(loadfile(arg[1] or "Mail/OpenAll.lua"))("_FluxUI", ns)
local mail = ns.Flux.Mail
check(mail.GetSetting("OpenSpeed") == 0, "opening speed defaults to zero")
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
check(#menuEntries == 3 and menuEntries[1].text == "AH-related mail", "Open All arrow opens its filters on left release")
mail.OpenAll()
check(#calls == 1 and #calls[1].list == 2 and calls[1].group == "OpenAll", "eligible mail selected for worker")
check(calls[1].list[1].index == 3 and calls[1].list[2].index == 2, "descending index order")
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
print("Flux mail open all: " .. checks .. " checks passed")
