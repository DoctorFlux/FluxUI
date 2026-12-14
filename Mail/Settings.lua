-- Flux mail preferences and the mailbox dropdown. Uses Blizzard dropdown chrome.
local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail or {}
Flux.Mail = Mail

local defaults = {
	OpenSpeed = 0, ChatOutput = 1,
	Profile = { Default = false },
	SendMail = { UseMailStorage = false },
	Select = { KeepFreeSpace = 2, SpamChat = true },
	Restock = { AutoCollect = true },
	OpenAll = { KeepFreeSpace = 2, SpamChat = true, AHCancelled = true,
		AHExpired = true, AHOutbid = true, AHSuccess = true, AHWon = true,
		Postmaster = true, Attachments = true },
	Express = { EnableAltClick = true, AutoSend = true, BulkSend = true,
		MouseWheel = true, MultiItemTooltip = true },
	BlackBook = { AutoFill = true, UseAutoComplete = true,
		AutoCompleteAlts = true, AutoCompleteAllAlts = true,
		AutoCompleteRecent = true, AutoCompleteContacts = true,
		AutoCompleteFriends = true, AutoCompleteGuild = true,
		ExcludeRandoms = true, DisableBlizzardAutoComplete = false },
	QuickAttach = { EnableBag0 = true, EnableBag1 = true, EnableBag2 = true,
		EnableBag3 = true, EnableBag4 = true, EnableBag5 = true },
}
local modules = { "Express", "OpenAll", "Restock", "Wire", "Select", "TradeBlock", "Rake",
	"BlackBook", "DoNotWant", "CarbonCopy", "Forward", "QuickAttach" }
local keepFreeChoices = { 0, 1, 2, 3, 5, 10, 15, 20, 25, 30 }
local configurable = { Express = true, OpenAll = true, Restock = true, Select = true,
	BlackBook = true, QuickAttach = true }
local listeners = {}
local function CopyTable(source)
	local copy = {}
	if type(source) ~= "table" then return copy end
	for key, value in pairs(source) do
		copy[key] = type(value) == "table" and CopyTable(value) or value
	end
	return copy
end

local function NotifyProfile()
	for i = 1, #modules do
		for j = 1, #listeners do listeners[j]("Modules", modules[i]) end
	end
end

local function Root()
	if type(FluxMailDB) ~= "table" then FluxMailDB = {} end
	if type(FluxMailDB.settings) ~= "table" then FluxMailDB.settings = {} end
	if type(FluxMailDB.profiles) ~= "table" then FluxMailDB.profiles = {} end
	if type(FluxMailDB.profileName) ~= "string" then FluxMailDB.profileName = "Default" end
	return FluxMailDB
end

local function DB()
	return Root().settings
end

function Mail.GetProfileName() return Root().profileName end

function Mail.SwitchProfile(name)
	if type(name) ~= "string" or name == "" or #name > 50 then return false end
	local root = Root()
	if name == root.profileName then return true end
	root.profiles[root.profileName] = CopyTable(root.settings)
	root.settings = CopyTable(root.profiles[name])
	root.profileName = name
	NotifyProfile()
	return true
end

function Mail.CopyProfile(name)
	local root = Root()
	if name == root.profileName or type(root.profiles[name]) ~= "table" then return false end
	root.settings = CopyTable(root.profiles[name])
	NotifyProfile()
	return true
end

function Mail.ResetProfile()
	Root().settings = {}
	NotifyProfile()
end

function Mail.DeleteProfile(name)
	local root = Root()
	if name == root.profileName or name == "Default" or not root.profiles[name] then return false end
	root.profiles[name] = nil
	return true
end

function Mail.GetSetting(group, key)
	if group == "Profile" and key == "Default" then return Root().useDefaultProfile == true end
	local db = DB()
	if key == nil then
		if db[group] ~= nil then return db[group] end
		return defaults[group]
	end
	local saved = db[group]
	if type(saved) == "table" and saved[key] ~= nil then return saved[key] end
	return defaults[group] and defaults[group][key]
end

function Mail.SetSetting(group, key, value)
	if group == "Profile" and key == "Default" then
		Root().useDefaultProfile = value == true
		if value then Mail.SwitchProfile("Default") end
		for i = 1, #listeners do listeners[i](group, key, value) end
		return
	end
	local db = DB()
	if key == nil then
		db[group] = value
	else
		if type(db[group]) ~= "table" then db[group] = {} end
		db[group][key] = value
	end
	for i = 1, #listeners do listeners[i](group, key, value) end
end

function Mail.IsEnabled(module)
	return Mail.GetSetting("Modules", module) ~= false
end

function Mail.Print(message)
	local index = tonumber(Mail.GetSetting("ChatOutput")) or 1
	local chat = _G["ChatFrame" .. index] or DEFAULT_CHAT_FRAME
	if chat and chat.AddMessage then chat:AddMessage("|cff70d7ffFlux Mail:|r " .. tostring(message)) end
end

function Mail.OnSettingsChanged(fn)
	if type(fn) == "function" then listeners[#listeners + 1] = fn end
end

local button, dropdown, openAllDropdown, frame
local dismissedPress
local function AddLegacy(level, text, opts)
	local info = UIDropDownMenu_CreateInfo()
	info.text = text
	info.notCheckable = opts and opts.noCheck or nil
	info.isTitle = opts and opts.title or nil
	info.disabled = opts and opts.disabled or nil
	info.checked = opts and opts.checked and opts.checked() or nil
	info.isNotRadio = opts and opts.toggle or nil
	info.keepShownOnClick = opts and opts.keepOpen or nil
	info.hasArrow = opts and opts.submenu or nil
	info.value = opts and opts.value or nil
	info.func = opts and opts.func or nil
	UIDropDownMenu_AddButton(info, level)
end

local function Choice(add, group, key, value, text)
	add(text or tostring(value), { checked = function() return Mail.GetSetting(group, key) == value end,
		func = function() Mail.SetSetting(group, key, value) end, keepOpen = true })
end

local function Toggle(add, group, key, text)
	add(text, { checked = function() return Mail.GetSetting(group, key) == true end, toggle = true,
		keepOpen = true, func = function() Mail.SetSetting(group, key, not Mail.GetSetting(group, key)) end })
end

local function OpenAllCategories(add)
	local phase, checked, total
	if Mail.GetOpenAllProgress then phase, checked, total = Mail.GetOpenAllProgress() end
	if phase then
		if total > 0 then add(("%d / %d loaded messages checked"):format(checked, total), { title = true, noCheck = true }) end
		if Mail.ControlOpenAll then
			local action = phase == "paused" and "resume" or "pause"
			add(action == "resume" and "Resume Open All" or "Pause Open All",
				{ noCheck = true, func = function() Mail.ControlOpenAll(action) end })
			add("Cancel Open All", { noCheck = true, func = function() Mail.ControlOpenAll("cancel") end })
		end
	end
	add("AH-related mail", { noCheck = true, submenu = true, value = "AHMail" })
	add("Non-AH related mail", { noCheck = true, submenu = true, value = "NonAHMail" })
	add("Other options", { noCheck = true, submenu = true, value = "OpenAllOther" })
	if not phase and Mail.CollectOpenAll and Mail.IsEnabled("OpenAll") then
		add("Collect only", { noCheck = true, submenu = true, value = "OpenAllCollect" })
	end
end

local function OpenAllOptions(add, value)
	if value == "AHMail" then
		Toggle(add, "OpenAll", "AHCancelled", "Open all Auction cancelled mail")
		Toggle(add, "OpenAll", "AHExpired", "Open all Auction expired mail")
		Toggle(add, "OpenAll", "AHOutbid", "Open all Outbid on mail")
		Toggle(add, "OpenAll", "AHSuccess", "Open all Auction successful mail")
		Toggle(add, "OpenAll", "AHWon", "Open all Auction won mail")
	elseif value == "NonAHMail" then
		Toggle(add, "OpenAll", "Postmaster", "Open mail from the Postmaster")
		Toggle(add, "OpenAll", "Attachments", "Open all mail with attachments")
	elseif value == "OpenAllOther" then
		add("Keep free space", { noCheck = true, submenu = true, value = "OpenAllKeepFree" })
		Toggle(add, "OpenAll", "SpamChat", "Verbose mode")
	elseif value == "OpenAllCollect" then
		add("Gold", { noCheck = true, func = function() Mail.CollectOpenAll("gold") end })
		add("Auction sale proceeds", { noCheck = true, func = function() Mail.CollectOpenAll("proceeds") end })
		add("Auction purchases", { noCheck = true, func = function() Mail.CollectOpenAll("purchases") end })
		add("Auction returns", { noCheck = true, func = function() Mail.CollectOpenAll("returns") end })
		add("Expires within 3 days", { noCheck = true, func = function() Mail.CollectOpenAll("expiring") end })
		if Mail.HasTrackedDeliveryCollector and Mail.HasTrackedDeliveryCollector() then
			add("Tracked logistics deliveries", { noCheck = true, func = Mail.CollectTrackedDeliveries })
		end
	end
end

local function Fill(add, level, value, isOpenAll)
	if isOpenAll then
		if level == 1 then OpenAllCategories(add)
		elseif level == 2 then OpenAllOptions(add, value)
		elseif level == 3 and value == "OpenAllKeepFree" then
			for i = 1, #keepFreeChoices do Choice(add, "OpenAll", "KeepFreeSpace", keepFreeChoices[i]) end
		end
		return
	end
	if level == 1 then
		add("Flux Mail", { title = true, noCheck = true })
		for i = 1, #modules do
			local name = modules[i]
			add(name, { checked = function() return Mail.IsEnabled(name) end, toggle = true, keepOpen = true,
				submenu = configurable[name],
				value = name,
				func = function() Mail.SetSetting("Modules", name, not Mail.IsEnabled(name)) end })
		end
		add("Opening Speed", { noCheck = true, submenu = true, value = "OpenSpeed" })
		add("Chat Output", { noCheck = true, submenu = true, value = "ChatOutput" })
		add("Profile", { noCheck = true, submenu = true, value = "Profile" })
		add("Help", { noCheck = true, func = function()
			Mail.Print("See /fluxui and docs/MAIL_INTEGRATION.md")
		end })
		add(CLOSE or "Close", { noCheck = true, func = function() if CloseDropDownMenus then CloseDropDownMenus() end end })
	elseif level == 2 then
		if value == "OpenSpeed" then
			Choice(add, "OpenSpeed", nil, 0, "0.00")
			for i = 0, 13 do local n = 0.3 + i * 0.05; Choice(add, "OpenSpeed", nil, n, string.format("%.2f", n)) end
			for i = 0, 8 do local n = 1 + i * 0.5; Choice(add, "OpenSpeed", nil, n, string.format("%.2f", n)) end
		elseif value == "ChatOutput" then
			for i = 1, (NUM_CHAT_WINDOWS or 1) do
				local tab = _G["ChatFrame" .. i .. "Tab"]
				if tab and tab.GetText then Choice(add, "ChatOutput", nil, i, i .. ". " .. (tab:GetText() or "")) end
			end
		elseif value == "OpenAll" then
			OpenAllCategories(add)
		elseif value == "Select" then
			add("Keep free space", { noCheck = true, submenu = true, value = "SelectKeepFree" })
			Toggle(add, "Select", "SpamChat", "Verbose mode")
		elseif value == "Restock" then
			local l = ns.FluxOptionsLocale or {}
			Toggle(add, "Restock", "AutoCollect", l.MAIL_RESTOCK_AUTO_HELP or "Automatically collect auction-restock items")
		elseif value == "Express" then
			Toggle(add, "Express", "EnableAltClick", "Enable Alt-Click to send mail")
			Toggle(add, "Express", "AutoSend", "Auto-Send on Alt-Click")
			Toggle(add, "Express", "BulkSend", "Auto-Attach similar items on Control-Click")
			Toggle(add, "Express", "MultiItemTooltip", "Add multiple item mail tooltips")
		elseif value == "BlackBook" then
			Toggle(add, "BlackBook", "AutoFill", "Autofill last person mailed")
			add("Name auto-completion options", { noCheck = true, submenu = true, value = "AutoComplete" })
		elseif value == "QuickAttach" then
			for bag = 0, 5 do
				if bag < 5 or (Flux.Client and Flux.Client.isRetail) then
					Toggle(add, "QuickAttach", "EnableBag" .. bag,
						bag == 0 and "Enable for backpack" or (bag == 5 and "Enable for reagent bag"
							or "Enable for bag " .. ({ "one", "two", "three", "four" })[bag]))
				end
			end
		elseif value == "Profile" then
			add("Choose", { noCheck = true, submenu = true, value = "ProfileChoose" })
			add("Copy From", { noCheck = true, submenu = true, value = "ProfileCopy" })
			add("Delete", { noCheck = true, submenu = true, value = "ProfileDelete" })
			add("New Profile", { noCheck = true, func = function()
				if StaticPopup_Show then StaticPopup_Show("FLUX_MAIL_NEW_PROFILE") end
			end })
			add("Reset Profile", { noCheck = true, func = Mail.ResetProfile })
			Toggle(add, "Profile", "Default", "Default")
		end
	elseif level == 3 then
		if value == "SelectKeepFree" or value == "OpenAllKeepFree" then
			local group = value == "SelectKeepFree" and "Select" or "OpenAll"
			for i = 1, #keepFreeChoices do Choice(add, group, "KeepFreeSpace", keepFreeChoices[i]) end
	elseif value == "AHMail" or value == "NonAHMail" or value == "OpenAllOther" or value == "OpenAllCollect" then
			OpenAllOptions(add, value)
		elseif value == "AutoComplete" then
			Toggle(add, "BlackBook", "UseAutoComplete", "Use Postal's auto-complete")
			local entries = { {"AutoCompleteAlts", "Alts"}, {"AutoCompleteAllAlts", "All Alts"},
				{"AutoCompleteRecent", "Recently Mailed"}, {"AutoCompleteContacts", "Contacts"},
				{"AutoCompleteFriends", "Friends"}, {"AutoCompleteGuild", "Guild"},
				{"ExcludeRandoms", "Exclude randoms you interacted with"},
				{"DisableBlizzardAutoComplete", "Disable Blizzard's auto-completion popup menu"} }
			for i = 1, #entries do Toggle(add, "BlackBook", entries[i][1], entries[i][2]) end
		elseif value == "ProfileChoose" or value == "ProfileCopy" or value == "ProfileDelete" then
			local root = Root()
			local names = { "Default" }
			for name in pairs(root.profiles) do if name ~= "Default" then names[#names + 1] = name end end
			table.sort(names)
			for i = 1, #names do
				local name = names[i]
				if value == "ProfileChoose" or name ~= root.profileName then
					add(name, { checked = value == "ProfileChoose" and function() return name == root.profileName end or nil,
						func = function()
							if value == "ProfileChoose" then Mail.SwitchProfile(name)
							elseif value == "ProfileCopy" then Mail.CopyProfile(name)
							else Mail.DeleteProfile(name) end
						end })
				end
			end
		end
	elseif level == 4 and value == "OpenAllKeepFree" then
		for i = 1, #keepFreeChoices do Choice(add, "OpenAll", "KeepFreeSpace", keepFreeChoices[i]) end
	end
end

local function FillLegacy(self, level)
	Fill(function(text, opts) AddLegacy(level, text, opts) end, level, UIDROPDOWNMENU_MENU_VALUE, self == openAllDropdown)
end

local function FillNative(menu, level, value, isOpenAll)
	Fill(function(text, opts)
		local row
		if opts.title then
			row = menu:CreateTitle(text)
		elseif opts.toggle then
			row = menu:CreateCheckbox(text, opts.checked, opts.func)
		elseif opts.checked then
			row = menu:CreateRadio(text, opts.checked, opts.func)
		else
			row = menu:CreateButton(text, opts.func)
		end
		if opts.disabled then row:SetEnabled(false) end
		if opts.submenu then FillNative(row, level + 1, opts.value, isOpenAll) end
	end, level, value, isOpenAll)
end

local function NativeMenuAvailable()
	local dropdownService = ns.FluxBlizzardDropdown
	return MenuUtil and MenuUtil.CreateContextMenu
		and not (dropdownService and dropdownService.UseClassicMenu())
end

local function LegacyMenuAvailable()
	return UIDropDownMenu_Initialize and ToggleDropDownMenu
		and UIDropDownMenu_CreateInfo and UIDropDownMenu_AddButton
end

local function InstallLegacyMenus()
	if dropdown or not LegacyMenuAvailable() then return end
	dropdown = CreateFrame("Frame", "FluxMailSettingsDropdown", UIParent, "UIDropDownMenuTemplate")
	dropdown.displayMode = "MENU"
	UIDropDownMenu_Initialize(dropdown, FillLegacy, "MENU")
	openAllDropdown = CreateFrame("Frame", "FluxMailOpenAllDropdown", UIParent, "UIDropDownMenuTemplate")
	openAllDropdown.displayMode = "MENU"
	UIDropDownMenu_Initialize(openAllDropdown, FillLegacy, "MENU")
end

local function ClearDismissedPress()
	dismissedPress = nil
	frame:UnregisterEvent("GLOBAL_MOUSE_UP")
end

function Mail.OpenContextMenu(anchor, generate, relativePoint, x, y, mouseButton)
	if mouseButton == "LeftButton" and dismissedPress and dismissedPress.anchor == anchor then
		ClearDismissedPress()
		return true
	end
	if not anchor or not NativeMenuAvailable() then return false end
	local menu = MenuUtil.CreateContextMenu(anchor, generate)
	if not menu then return false end
	menu:SetPoint("TOPLEFT", anchor, relativePoint, x, y)
	if menu.SetClosedCallback and anchor.IsMouseOver and IsMouseButtonDown and C_Timer and C_Timer.After then
		menu:SetClosedCallback(function()
			-- Blizzard dismisses a context menu on outside press, before the owner's click on release.
			if anchor:IsMouseOver() and IsMouseButtonDown("LeftButton") then
				dismissedPress = { anchor = anchor }
				frame:RegisterEvent("GLOBAL_MOUSE_UP")
			end
		end)
	end
	return true
end

local function OpenSettingsDropdown(anchor, isOpenAll, mouseButton)
	if Mail.OpenContextMenu(anchor, function(_, menu) FillNative(menu, 1, nil, isOpenAll) end,
			"BOTTOMLEFT", 0, -2, mouseButton) then
		return
	end
	InstallLegacyMenus()
	if not (anchor and anchor.GetName and dropdown and ToggleDropDownMenu) then return end
	local selected = isOpenAll and openAllDropdown or dropdown
	local previous = isOpenAll and dropdown or openAllDropdown
	if UIDROPDOWNMENU_OPEN_MENU == previous and CloseDropDownMenus then CloseDropDownMenus() end
	ToggleDropDownMenu(1, nil, selected, anchor:GetName(), 0, 0)
end

function Mail.OpenSettingsMenu(anchor, mouseButton)
	OpenSettingsDropdown(anchor, false, mouseButton)
end

function Mail.OpenModuleMenu(anchor, module, mouseButton)
	if module == "OpenAll" then OpenSettingsDropdown(anchor, true, mouseButton) end
end

if StaticPopupDialogs then
	StaticPopupDialogs.FLUX_MAIL_NEW_PROFILE = {
		text = "New Profile Name:", button1 = ACCEPT or "Accept", button2 = CANCEL or "Cancel",
		hasEditBox = 1, maxLetters = 50, timeout = 0, hideOnEscape = 1,
		OnAccept = function(self)
			local edit = self.editBox or (self.GetName and _G[self:GetName() .. "EditBox"])
			if edit then Mail.SwitchProfile((edit:GetText() or ""):match("^%s*(.-)%s*$")) end
		end,
	}
end

local function Install()
	if button or not MailFrame then return end
	if not NativeMenuAvailable() and not LegacyMenuAvailable() then return end
	InstallLegacyMenus()
	button = CreateFrame("Button", "FluxMailSettingsButton", MailFrame, "UIPanelButtonTemplate")
	button:SetText(SETTINGS or "Settings")
	local label = button:GetFontString()
	local textWidth = label and label:GetStringWidth() or 0
	button:SetSize(math.max(76, math.ceil(textWidth) + 20), 22)
	local closeButton = MailFrame.CloseButton or MailFrameCloseButton
	if closeButton then
		button:SetPoint("RIGHT", closeButton, "LEFT", -7, 0)
	else
		button:SetPoint("TOPRIGHT", MailFrame, "TOPRIGHT", -38, -1)
	end
	-- Keep the mailbox's stratum and clear both its window drag strip and close control.
	local closeLevel = closeButton and closeButton.GetFrameLevel and closeButton:GetFrameLevel() or 0
	button:SetFrameLevel(math.max(550, MailFrame:GetFrameLevel() + 8, closeLevel + 8))
	button:EnableMouse(true)
	button:RegisterForClicks("LeftButtonUp")
	button:SetHitRectInsets(0, 0, 0, 0)
	button:SetScript("OnClick", function(self, mouseButton, down)
		if down or (mouseButton and mouseButton ~= "LeftButton") then return end
		Mail.OpenSettingsMenu(self, mouseButton)
	end)
end

frame = CreateFrame("Frame")
frame:RegisterEvent("MAIL_SHOW")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
frame:SetScript("OnEvent", function(_, event, detail)
	if event == "GLOBAL_MOUSE_UP" then
		if detail == "LeftButton" and dismissedPress then
			local press = dismissedPress
			-- A release off the arrow may never run its click handler.
			C_Timer.After(0, function()
				if dismissedPress == press then ClearDismissedPress() end
			end)
		end
		return
	end
	local mailType = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.MailInfo
	if event == "MAIL_SHOW" or (mailType and event == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" and detail == mailType) then
		Install()
		if not button and C_Timer and C_Timer.After then C_Timer.After(0, Install) end
	end
end)
