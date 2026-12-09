-- Mail settings: default speed and reserves, native and legacy menus, and profile isolation.
local checks = 0
local function check(value, label) checks = checks + 1; assert(value, label) end
local frames = {}
local function frame(name)
	local f = { name = name, events = {} }
	function f:RegisterEvent(event) self.events[event] = true end
	function f:UnregisterEvent(event) self.events[event] = nil end
	function f:SetScript(kind, callback) self[kind] = callback end
	function f:SetSize(width, height) self.width, self.height = width, height end
	function f:SetPoint(...) self.point = {...} end
	function f:GetFrameLevel() return self.frameLevel or 1 end
	function f:SetFrameLevel(level) self.frameLevel = level end
	function f:EnableMouse(value) self.mouseEnabled = value end
	function f:RegisterForClicks(value) self.clicks = value end
	function f:SetHitRectInsets(...) self.hitInsets = {...} end
	function f:SetText(value) self.text = value end
	function f:GetFontString()
		if self.text and self.text == SETTINGS then
			return {GetStringWidth = function() return 86.5 end}
		end
	end
	function f:GetName() return self.name end
	function f:IsMouseOver() return self.mouseOver == true end
	function f:SetClosedCallback(callback) self.closed = callback end
	frames[#frames + 1] = f
	if name then _G[name] = f end
	return f
end
CreateFrame = function(_, name, parent, template)
	local widget = frame(name)
	widget.parent, widget.template = parent, template
	return widget
end
UIParent, MailFrame = frame("UIParent"), frame("MailFrame")
MailFrameCloseButton = frame("MailFrameCloseButton")
MailFrame.CloseButton = frame()
MailFrame:SetFrameLevel(610)
MailFrame.CloseButton:SetFrameLevel(634)
SETTINGS = "Localized settings"
UIDropDownMenu_CreateInfo = function() return {} end
local entries = {}
UIDropDownMenu_AddButton = function(info, level) entries[#entries + 1] = { text = info.text, level = level,
	value = info.value, func = info.func, checked = info.checked } end
local menuFills = {}
UIDropDownMenu_Initialize = function(menu, callback) menuFills[menu.name] = callback end
local openedMenu
ToggleDropDownMenu = function(_, _, menu) openedMenu = menu end
local ns = { Flux = { Client = { isEra = true } } }
assert(loadfile("Mail/Settings.lua"))("_FluxUI", ns)
local mail = ns.Flux.Mail
local eventFrame
for _, f in ipairs(frames) do if f.events.MAIL_SHOW then eventFrame = f end end
eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
local arrow = FluxMailSettingsButton
check(arrow.mouseEnabled and arrow.clicks == "LeftButtonUp" and arrow.frameLevel == 642,
	"Settings uses left release above mailbox drag and close layers")
check(arrow.template == "UIPanelButtonTemplate" and arrow.parent == MailFrame and arrow.text == SETTINGS,
	"Settings uses a visible localized native button within the mailbox")
check(arrow.width == 107 and arrow.height == 22 and arrow.hitInsets[1] == 0 and arrow.hitInsets[2] == 0
	and arrow.hitInsets[3] == 0 and arrow.hitInsets[4] == 0, "Settings fits the label and uses the full native hit target")
check(arrow.point[1] == "RIGHT" and arrow.point[2] == MailFrame.CloseButton and arrow.point[3] == "LEFT"
	and arrow.point[4] == -7 and arrow.point[5] == 0, "Settings sits left of Close and inside the title bar")
local function Main(level, value)
	entries = {}; UIDROPDOWNMENU_MENU_VALUE = value
	menuFills.FluxMailSettingsDropdown(FluxMailSettingsDropdown, level)
end
local function OpenAll(level, value)
	entries = {}; UIDROPDOWNMENU_MENU_VALUE = value
	menuFills.FluxMailOpenAllDropdown(FluxMailOpenAllDropdown, level)
end
check(mail.GetSetting("OpenSpeed") == 0, "default opens without added delay")
check(mail.GetSetting("Select", "KeepFreeSpace") == 2, "Select reserve default")
check(mail.GetSetting("OpenAll", "KeepFreeSpace") == 2, "Open All reserve default")
check(mail.IsEnabled("OpenAll"), "module default enabled")
mail.SetSetting("OpenSpeed", nil, 0.5)
check(mail.GetSetting("OpenSpeed") == 0.5, "selected speed persists")
mail.SetSetting("Select", "KeepFreeSpace", 5)
check(mail.GetSetting("Select", "KeepFreeSpace") == 5, "Select reserve persists")
check(mail.GetSetting("OpenAll", "KeepFreeSpace") == 2, "reserves remain independent")
mail.SwitchProfile("Fast")
check(mail.GetSetting("OpenSpeed") == 0, "new profile gets default speed")
mail.SetSetting("OpenSpeed", nil, 0)
mail.SwitchProfile("Default")
check(mail.GetSetting("Select", "KeepFreeSpace") == 5, "old profile restored")
check(mail.GetSetting("OpenSpeed") == 0.5, "previously selected speed survives profile switching")
mail.SetSetting("OpenSpeed", nil, 2)
mail.CopyProfile("Fast")
check(mail.GetSetting("OpenSpeed") == 0, "profile copy replaces settings")
mail.ResetProfile()
check(mail.GetSetting("OpenSpeed") == 0, "profile reset uses defaults")
mail.SetSetting("Modules", "OpenAll", false)
check(not mail.IsEnabled("OpenAll"), "module toggle persists")
Main(1)
local function has(label) for _, item in ipairs(entries) do if item.text == label then return true end end end
check(has("Opening Speed") and has("Profile") and has("QuickAttach"), "main menu entries")
check(has("Restock"), "mail settings retain the Restock submenu without a mailbox restock panel")
Main(2, "Restock")
check(#entries == 1 and entries[1].text == "Automatically collect auction-restock items" and entries[1].checked,
    "Restock submenu retains the saved automatic collection setting")
entries[1].func()
check(not mail.GetSetting("Restock", "AutoCollect"), "settings menu can disable automatic restock collection")
Main(2, "Restock"); entries[1].func()
check(mail.GetSetting("Restock", "AutoCollect"), "settings menu can reenable automatic restock collection")
Main(2, "OpenSpeed")
check(#entries == 24, "Postal speed choices")
check(entries[1].text == "0.00" and entries[#entries].text == "5.00", "speed extrema")
Main(3, "SelectKeepFree")
check(entries[1].text == "0" and entries[#entries].text == "30", "bag reserve menu")
Main(2, "BlackBook")
check(has("Name auto-completion options"), "BlackBook options")
Main(2, "QuickAttach")
check(has("Enable for backpack") and not has("Enable for reagent bag"), "Era bags")
arrow.OnClick(arrow, "LeftButton", true)
arrow.OnClick(arrow, "RightButton", false)
check(openedMenu == nil, "settings arrow ignores the left press and right release")
arrow.OnClick(arrow, "LeftButton", false)
check(openedMenu == FluxMailSettingsDropdown, "top arrow opens main menu on left release")
mail.OpenModuleMenu(FluxMailSettingsButton, "OpenAll")
check(openedMenu == FluxMailOpenAllDropdown, "Open All arrow opens separate dropdown")
OpenAll(1)
check(has("AH-related mail") and has("Non-AH related mail") and has("Other options"), "Open All root choices")
OpenAll(2, "AHMail")
check(has("Open all Auction cancelled mail") and has("Open all Auction won mail"), "Open All auction filters")
OpenAll(2, "NonAHMail")
check(has("Open all mail with attachments"), "Open All attachment filter")
OpenAll(2, "OpenAllOther")
check(has("Keep free space") and has("Verbose mode"), "Open All other submenu")
OpenAll(3, "OpenAllKeepFree")
check(#entries == 10 and entries[#entries].text == "30", "Open All reserve submenu")
Main(2, "OpenAll")
check(has("AH-related mail") and has("Other options"), "main menu Open All branch")
Main(3, "AHMail")
check(has("Open all Auction successful mail"), "main menu nested auction filters")

local function Description()
	local node = { children = {} }
	local function Add(self, text, kind, checked, action)
		local row = Description()
		row.kind, row.checked, row.action = kind, checked, action
		self.children[text] = row
		return row
	end
	function node:CreateTitle(text) return Add(self, text, "title") end
	function node:CreateButton(text, action) return Add(self, text, "button", nil, action) end
	function node:CreateCheckbox(text, checked, action) return Add(self, text, "checkbox", checked, action) end
	function node:CreateRadio(text, checked, action) return Add(self, text, "radio", checked, action) end
	return node
end
local nativeRoot, nativeMenu
MenuUtil = { CreateContextMenu = function(owner, generate)
	nativeRoot, nativeMenu = Description(), frame()
	generate(owner, nativeRoot)
	return nativeMenu
end }
FluxMailSettingsButton.OnClick(FluxMailSettingsButton)
check(nativeMenu.point[1] == "TOPLEFT" and nativeMenu.point[2] == FluxMailSettingsButton
	and nativeMenu.point[3] == "BOTTOMLEFT", "native gear menu is tied to the clicked button")
local fastest = nativeRoot.children["Opening Speed"].children["0.00"]
check(fastest.kind == "radio" and fastest.checked(), "native menu shows default speed selected")
local openAll = nativeRoot.children.OpenAll
check(openAll.kind == "checkbox" and not openAll.checked(), "module checkbox reflects saved state")
openAll.action()
check(openAll.checked() and mail.IsEnabled("OpenAll"), "module checkbox updates saved state")
local reserve = openAll.children["Other options"].children["Keep free space"]
check(reserve.children["2"].checked(), "native menu reaches fourth-level reserve default")
reserve.children["5"].action()
check(reserve.children["5"].checked() and mail.GetSetting("OpenAll", "KeepFreeSpace") == 5,
	"native reserve control updates saved state and selection")
mail.OpenModuleMenu(FluxMailSettingsButton, "OpenAll")
check(nativeRoot.children["AH-related mail"].children["Open all Auction won mail"].checked(),
	"Open All arrow builds its own native filter menu")

local leftHeld, afterRelease = false, nil
IsMouseButtonDown = function(mouseButton) return mouseButton == "LeftButton" and leftHeld end
C_Timer = { After = function(_, callback) afterRelease = callback end }
arrow.mouseOver = true
arrow.OnClick(arrow, "LeftButton", false)
local firstMenu = nativeMenu
leftHeld = true
firstMenu.closed()
check(eventFrame.events.GLOBAL_MOUSE_UP, "native dismissal presses watch for the matching release")
leftHeld = false
eventFrame.OnEvent(eventFrame, "GLOBAL_MOUSE_UP", "LeftButton")
arrow.OnClick(arrow, "LeftButton", false)
check(nativeMenu == firstMenu and not eventFrame.events.GLOBAL_MOUSE_UP, "native re-click dismisses without reopening on release")
afterRelease()
arrow.OnClick(arrow, "LeftButton", false)
check(nativeMenu ~= firstMenu, "next left release can open the settings menu again")

local secondMenu = nativeMenu
leftHeld = true
secondMenu.closed()
leftHeld = false
arrow.OnClick(arrow, "LeftButton", false)
check(nativeMenu == secondMenu and not eventFrame.events.GLOBAL_MOUSE_UP,
	"click-first release ordering also consumes the native dismissal press")
arrow.OnClick(arrow, "LeftButton", false)

local thirdMenu = nativeMenu
leftHeld = true
thirdMenu.closed()
arrow.mouseOver = false
leftHeld = false
eventFrame.OnEvent(eventFrame, "GLOBAL_MOUSE_UP", "LeftButton")
afterRelease()
check(not eventFrame.events.GLOBAL_MOUSE_UP, "release away from the title arrow clears the pending dismissal")
arrow.OnClick(arrow, "LeftButton", false)
check(nativeMenu ~= thirdMenu, "a canceled arrow click does not block the next open")

local createNativeMenu = MenuUtil.CreateContextMenu
MenuUtil.CreateContextMenu = function() return nil end
openedMenu = nil
FluxMailSettingsButton.OnClick(FluxMailSettingsButton)
check(openedMenu == FluxMailSettingsDropdown, "gear opens its legacy menu when Blizzard returns no native menu")
MenuUtil.CreateContextMenu = createNativeMenu
ns.FluxBlizzardDropdown = { UseClassicMenu = function() return true end }
openedMenu = nil
FluxMailSettingsButton.OnClick(FluxMailSettingsButton)
check(openedMenu == FluxMailSettingsDropdown, "Forever gamepad keeps the legacy menu route")

local retry, nativeAPI = nil, MenuUtil
local previousButton = FluxMailSettingsButton
MenuUtil, UIDropDownMenu_Initialize = nil, nil
MailFrame.CloseButton = nil
SETTINGS = nil
C_Timer = { After = function(delay, callback) if delay == 0 then retry = callback end end }
assert(loadfile("Mail/Settings.lua"))("_FluxUI", { Flux = {} })
local lateFrame = frames[#frames]
lateFrame.OnEvent(lateFrame, "MAIL_SHOW")
check(FluxMailSettingsButton == previousButton and retry, "waits for a menu API before installing the arrow")
MenuUtil = nativeAPI
retry()
check(FluxMailSettingsButton ~= previousButton, "delayed native menu data installs the arrow without legacy APIs")
check(FluxMailSettingsButton.point[2] == MailFrameCloseButton and FluxMailSettingsButton.text == "Settings"
	and FluxMailSettingsButton.frameLevel == MailFrame:GetFrameLevel() + 8,
	"named close button anchors Settings above a raised drag strip with the fallback label")
FluxMailSettingsButton.OnClick(FluxMailSettingsButton)
check(nativeMenu.point[2] == FluxMailSettingsButton and nativeRoot.children.OpenAll,
	"native-only gear arrow reaches the settings menu")
print("Flux mail settings: " .. checks .. " checks passed")
