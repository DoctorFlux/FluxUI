-- Mail conveniences use the five-client GetInboxText position and native money editor.
local checks = 0
local function check(ok, label) checks = checks + 1; assert(ok, label) end
local frames = {}
local function widget(name, parent, template)
	local w = { shown = true, events = {}, name = name, parent = parent, template = template }
	function w:RegisterEvent(event) self.events[event] = true end
	function w:SetScript(kind, fn) self[kind] = fn end
	function w:HookScript(kind, fn)
		local key = "hook" .. kind
		local previous = self[key]
		self[key] = previous and function(...) previous(...); fn(...) end or fn
	end
	function w:SetSize(width, height) self.width, self.height = width, height end
	function w:SetPoint(...) self.point = { ... } end
	function w:ClearAllPoints() self.point = nil end
	function w:GetParent() return self.parent end
	function w:SetParent(value) self.parent = value end
	function w:SetNormalTexture() end
	function w:SetEnabled(value) self.enabled = value end
	function w:SetFrameStrata() end
	function w:EnableMouse() end
	function w:SetMovable() end
	function w:RegisterForDrag() end
	function w:CreateTexture() return widget() end
	function w:CreateFontString() return widget() end
	function w:SetAllPoints() end
	function w:SetColorTexture() end
	function w:SetText(text) self.text = text end
	function w:GetText() return self.text end
	function w:SetMultiLine() end
	function w:SetAutoFocus() end
	function w:SetFontObject() end
	function w:SetTextInsets() end
	function w:HighlightText() end
	function w:SetFocus() end
	function w:Show() self:SetShown(true) end
	function w:Hide() self:SetShown(false) end
	function w:IsShown() return self.shown end
	function w:IsVisible() return self.shown and (not self.parent or self.parent:IsVisible()) end
	function w:SetShown(show)
		if show == self.shown then return end
		self.shown = show
		local handler = self[show and "hookOnShow" or "hookOnHide"]
		if handler then handler(self) end
	end
	frames[#frames + 1] = w
	if name then _G[name] = w end
	return w
end
CreateFrame = function(_, name, parent, template) return widget(name, parent, template) end
UIParent = widget("UIParent")
OpenMailFrame = widget("OpenMailFrame")
InboxFrame = widget("InboxFrame")
InboxFrame.openMailID = 2
SendMailMoney = widget("SendMailMoney")
SendMailMoney.onValueChangedFunc = function() end
SendMailSubjectEditBox = widget("SendMailSubjectEditBox")
SendMailSubjectEditBox:SetText("")
ChatFontNormal = {}
FROM, MAIL_SUBJECT_LABEL = "From:", "Subject:"
local balance, copper, invoice = 1000, 12345, false
GetMoney = function() return balance end
GetCoinTextureString = function(amount) return tostring(amount) .. "c" end
MoneyInputFrame_GetCopper = function() return copper end
GetInboxHeaderInfo = function(index)
	if index == 2 then return nil, nil, "Friend", "Hello" end
end
GetInboxText = function(index)
	if index == 2 then return "The body", nil, nil, true, invoice end
end
GetInboxInvoiceInfo = function() return "seller", "Potion", "Buyer", 1000, 1200, 20, 30 end
local messages = {}
DEFAULT_CHAT_FRAME = { AddMessage = function(_, msg) messages[#messages + 1] = msg end }
local moneyHook
hooksecurefunc = function(object, method, callback)
	check(object == SendMailMoney and method == "onValueChangedFunc", "hooks native money change")
	moneyHook = callback
end
local ns = { Flux = {} }
assert(loadfile("Mail/Conveniences.lua"))("_FluxUI", ns)
local eventFrame
for _, f in ipairs(frames) do if f.events.MAIL_SHOW then eventFrame = f; break end end
local mail = ns.Flux.Mail

check(mail.MoneySubject(0) == "", "zero money leaves empty subject")
check(mail.MoneySubject(12345) == "[1g 23s 45c]", "gold formatting")
check(mail.MoneySubject(205) == "[2s 5c]", "silver formatting")
check(mail.MoneySubject(5) == "[5c]", "copper formatting")
check(mail.GetCopyText() == "From: Friend\nSubject: Hello\n\nThe body", "body from five-return API")
invoice = true
check(mail.GetCopyText():find("seller: Potion", 1, true) ~= nil, "invoice fifth return handled")
invoice = false

eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
check(FluxMailCopyButton and moneyHook, "mail controls installed")
check(not FluxMailDisenchantActions, "no launcher when no consumer registers")
moneyHook()
check(SendMailSubjectEditBox:GetText() == "[1g 23s 45c]", "money fills empty subject")
copper = 250
moneyHook()
check(SendMailSubjectEditBox:GetText() == "[2s 50c]", "generated subject updates")
SendMailSubjectEditBox:SetText("My subject")
copper = 300
moneyHook()
check(SendMailSubjectEditBox:GetText() == "My subject", "custom subject preserved")
FluxMailCopyButton.OnClick(FluxMailCopyButton)
check(FluxMailCopyFrame:IsShown(), "copy frame opens")
balance = 1750
eventFrame.OnEvent(eventFrame, "MAIL_CLOSED")
check(#messages == 1 and messages[1]:find("750c", 1, true), "positive mailbox gain reported")
check(not FluxMailCopyFrame:IsShown(), "copy frame closes with mailbox")

local function CloseMailboxVisit(gain)
	eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
	balance = balance + gain
	eventFrame.OnEvent(eventFrame, "MAIL_CLOSED")
	return messages[#messages]
end

local legacyCoinFormatter = GetCoinTextureString
local modernAmount
C_CurrencyInfo = { GetCoinTextureString = function(amount)
	modernAmount = amount
	return "modern coin textures"
end }
local moneyStringAmount
GetMoneyString = function(amount)
	moneyStringAmount = amount
	return "money frame coin textures"
end
check(CloseMailboxVisit(12345):find("modern coin textures", 1, true) and modernAmount == 12345,
	"namespaced native formatter receives the full mailbox gain and takes precedence")
C_CurrencyInfo = {}
check(CloseMailboxVisit(205):find("205c", 1, true) and moneyStringAmount == nil,
	"a legacy texture formatter takes precedence over the money frame fallback")
GetCoinTextureString = nil
check(CloseMailboxVisit(12008):find("money frame coin textures", 1, true) and moneyStringAmount == 12008,
	"money frame fallback receives the full mailbox gain")
GetMoneyString = nil
local coinText = CloseMailboxVisit(12345)
check(coinText:find("1|TInterface\\MoneyFrame\\UI-GoldIcon", 1, true)
	and coinText:find("23|TInterface\\MoneyFrame\\UI-SilverIcon", 1, true)
	and coinText:find("45|TInterface\\MoneyFrame\\UI-CopperIcon", 1, true),
	"local fallback shows all nonzero denominations as coin textures")
local goldOnly = CloseMailboxVisit(10000)
check(goldOnly:find("1|TInterface\\MoneyFrame\\UI-GoldIcon", 1, true)
	and not goldOnly:find("UI-SilverIcon", 1, true) and not goldOnly:find("UI-CopperIcon", 1, true),
	"local fallback omits zero denominations")
local visitMessages = #messages
CloseMailboxVisit(0)
CloseMailboxVisit(-250)
eventFrame.OnEvent(eventFrame, "MAIL_CLOSED")
check(#messages == visitMessages, "zero, negative, and duplicate mailbox closes do not report a gain")
C_CurrencyInfo = nil
GetCoinTextureString = legacyCoinFormatter

local mailInfo, merchant = 1, 2
Enum = { PlayerInteractionType = { MailInfo = mailInfo, Merchant = merchant } }
local stockLoaded = true
local modernChecks, legacyChecks = 0, 0
local function ModernIsAddOnLoaded(name)
	check(name == "Blizzard_MoneyReceipt", "checks the native receipt owner")
	modernChecks = modernChecks + 1
	return stockLoaded
end
IsAddOnLoaded = function(name)
	check(name == "Blizzard_MoneyReceipt", "legacy API checks the native receipt owner")
	legacyChecks = legacyChecks + 1
	return stockLoaded
end
C_AddOns = { IsAddOnLoaded = ModernIsAddOnLoaded }
local loadAddOnAPI = assert(loadfile("Core/API/AddOn.lua"))
loadAddOnAPI("_FluxUI", ns)
local function MailboxEvent(event, interaction)
	eventFrame.OnEvent(eventFrame, event, interaction)
end

local beforeNative = #messages
MailboxEvent("MAIL_SHOW")
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", mailInfo)
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", mailInfo)
balance = balance + 12345
MailboxEvent("MAIL_CLOSED")
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", mailInfo)
check(#messages == beforeNative and modernChecks > 0 and legacyChecks == 0,
	"loaded native receipt owns the payout when legacy close arrives first")

C_AddOns = nil
loadAddOnAPI("_FluxUI", ns)
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", mailInfo)
MailboxEvent("MAIL_SHOW")
balance = balance + 54321
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", mailInfo)
MailboxEvent("MAIL_CLOSED")
check(#messages == beforeNative and legacyChecks > 0,
	"legacy addon API confirms native receipt ownership when interaction close arrives first")

MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", merchant)
MailboxEvent("MAIL_SHOW")
balance = balance + 204
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", merchant)
check(#messages == beforeNative, "merchant interaction does not close the mailbox visit")
MailboxEvent("MAIL_CLOSED")
check(#messages == beforeNative + 1 and messages[#messages]:find("204c", 1, true),
	"unrelated interaction cannot suppress a legacy-only mailbox payout after a native visit")

C_AddOns = { IsAddOnLoaded = ModernIsAddOnLoaded }
loadAddOnAPI("_FluxUI", ns)
stockLoaded = false
local beforeLegacy = legacyChecks
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", mailInfo)
stockLoaded = true
balance = balance + 105
MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", mailInfo)
check(#messages == beforeNative + 2 and messages[#messages]:find("105c", 1, true) and legacyChecks == beforeLegacy,
	"owner absent at interaction open preserves fallback even if it loads before close")

MailboxEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", mailInfo)
balance = balance + 100
MailboxEvent("PLAYER_LEAVING_WORLD")
check(#messages == beforeNative + 2, "world exit clears the native visit without printing")
check(CloseMailboxVisit(106):find("106c", 1, true) and #messages == beforeNative + 3,
	"legacy-only mail visits keep the custom payout after native ownership clears")
Enum, C_AddOns, IsAddOnLoaded = nil, nil, nil

local callbacks, timer = {}, nil
local function open(direction, parent)
	callbacks[#callbacks + 1] = { direction, parent }
end
C_Timer = { After = function(_, callback) timer = callback end }
MailFrame = widget("MailFrame", UIParent)
SendMailFrame = widget("SendMailFrame", MailFrame)
InboxFrame:SetParent(MailFrame)
SendMailFrame:Hide()
OpenMailFrame:Hide()
check(not mail.RegisterDisenchantActions("invalid", "Send DE items", "Collect DE mail"), "reject invalid consumer")
check(mail.RegisterDisenchantActions(open, "Send DE items", "Collect DE mail"), "register consumer")
check(not FluxMailDisenchantActions, "registration alone does not create a launcher")
eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
check(not FluxMailDisenchantActions and timer, "defer when the native tab has not loaded")
MailFrameTab2 = widget("MailFrameTab2", MailFrame)
timer()
local launcher = FluxMailDisenchantActions
check(launcher and launcher.template == "UIPanelButtonTemplate" and launcher:GetParent() == MailFrame,
	"one native-looking launcher belongs to the mailbox")
check(launcher.point[1] == "LEFT" and launcher.point[2] == MailFrameTab2 and launcher.point[3] == "RIGHT"
	and launcher.point[4] == 8, "position uses the outside edge of the Send Mail tab")
check(launcher:IsVisible() and launcher.text == "Collect DE mail" and #callbacks == 0,
	"inbox opens ready for a player click only")
launcher:OnClick()
check(#callbacks == 1 and callbacks[1][1] == "collect" and callbacks[1][2] == MailFrame, "inbox click opens collection work")
OpenMailFrame:Show()
launcher:OnClick()
check(not launcher:IsVisible() and #callbacks == 1, "viewing a specific message hides the launcher and blocks stale clicks")
OpenMailFrame:Hide()
check(launcher:IsVisible(), "returning to the inbox restores collection work")
InboxFrame:Hide()
SendMailFrame:Show()
check(launcher:IsVisible() and launcher.text == "Send DE items", "native tab switch selects outgoing work")
launcher:OnClick()
check(#callbacks == 2 and callbacks[2][1] == "send" and callbacks[2][2] == MailFrame, "send tab click opens preparation work")
MailFrameTab2:Hide()
check(not launcher:IsVisible(), "launcher hides when the native anchor disappears")
MailFrameTab2 = widget("MailFrameTab2", MailFrame)
eventFrame.OnEvent(eventFrame, "MAIL_INBOX_UPDATE")
check(FluxMailDisenchantActions == launcher and launcher:IsVisible() and launcher.point[2] == MailFrameTab2,
	"native tab recreation reanchors the same launcher")
eventFrame.OnEvent(eventFrame, "MAIL_CLOSED")
launcher:OnClick()
check(not launcher:IsVisible() and #callbacks == 2, "mail close hides the launcher and blocks stale clicks")
Enum = { PlayerInteractionType = { MailInfo = 42 } }
eventFrame.OnEvent(eventFrame, "PLAYER_INTERACTION_MANAGER_FRAME_SHOW", 43)
check(not launcher:IsVisible(), "unrelated native interaction leaves the launcher closed")
eventFrame.OnEvent(eventFrame, "PLAYER_INTERACTION_MANAGER_FRAME_SHOW", 42)
check(launcher:IsVisible(), "native mail interaction open is supported")
eventFrame.OnEvent(eventFrame, "PLAYER_INTERACTION_MANAGER_FRAME_HIDE", 42)
check(not launcher:IsVisible(), "native mail interaction close hides the launcher")
eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
check(mail.RegisterDisenchantActions(nil) and not launcher:IsVisible(), "removing the consumer hides the button")

check(mail.RegisterDisenchantActions(open, "Send DE items"), "register send-only consumer")
check(launcher:IsVisible() and launcher.text == "Send DE items", "send-only registration preserves outgoing launcher")
SendMailFrame:Hide()
InboxFrame:Show()
launcher:OnClick()
check(not launcher:IsVisible() and #callbacks == 2, "send-only consumer has no inbox launcher or stale callback")

print("Flux mail conveniences: " .. checks .. " checks passed")
