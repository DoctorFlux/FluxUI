-- Flux-owned contacts and recent recipients. The native mail autocomplete stays intact.
local _, ns = ...
local Flux = ns.Flux
local Mail = Flux.Mail or {}
Flux.Mail = Mail

local frame = CreateFrame("Frame")
local picker, popup, rows, dropdown
local offset = 0
local pendingRecipient
local pendingDraft
local MAX_RECENT = 20
local PAGE_SIZE = 8
local POPUP_WIDTH = 280
local regionalRulesets = { pve = "PvE", pvp = "PvP", rp = "RP", rppvp = "RPPvP", hc = "HC" }

local function DB()
	if type(FluxMailDB) ~= "table" then FluxMailDB = {} end
	local db = FluxMailDB
	if type(db.contacts) ~= "table" then db.contacts = {} end
	if type(db.recent) ~= "table" then db.recent = {} end
	if type(db.alts) ~= "table" then db.alts = {} end
	return db
end

local function CleanName(name)
	if type(name) ~= "string" then return nil end
	name = name:match("^%s*(.-)%s*$")
	if name == "" or #name > 77 or name:find("[%c|]", 1) then return nil end
	return name
end

local function Key(name)
	return name:lower()
end

local function RealmToken(value)
	local realm = CleanName(value)
	return realm and CleanName((realm:gsub("[%s%-]+", "")))
end

local function Ruleset(value)
	local rule = CleanName(value)
	return rule and regionalRulesets[Key(rule)]
end

local function RecipientContext()
	local names = Flux.PlayerName
	local ledger = Flux.Inventory and Flux.Inventory.Ledger
	local realm = names and names.GetRealmToken and names.GetRealmToken()
	realm = RealmToken(realm or (GetNormalizedRealmName and GetNormalizedRealmName()))
	local regional = names and names.UsesRegionalUniqueNames and names.UsesRegionalUniqueNames()
	local currentRule = regional and ledger and ledger.GetCurrentRuleset and Ruleset(ledger.GetCurrentRuleset())
	return {
		realm = realm and Key(realm),
		regional = regional,
		ruleset = currentRule,
		separator = regional and names.GetSurnameSeparator and names.GetSurnameSeparator() or " ",
	}
end

local function RegionalParts(value, context)
	local character, suffix = value:match("^(.+)%-([^%-]+)$")
	if character then
		local scope = Ruleset(suffix)
		local legacy = Key(suffix) == "forever" or Key(suffix) == context.realm
		if scope or legacy then
			local first, last = character:match("^([^%s%-]+)[%s%-]+([^%s%-]+)$")
			if first then
				local rank = scope and (character:find(" ", 1, true) and 3 or 2) or 1
				return first, last, scope, rank
			end
		end
	end
	-- A final segment can itself be the surname, including "PvP".
	return value:match("^([^%s%-]+)[%s%-]+([^%s%-]+)$")
end

local function DetailsRuleset(details)
	return details and (Ruleset(details.goldRuleset) or Ruleset(details.realmNormalized))
end

local function RecipientIdentity(context)
	if not context.regional then return Key end
	return function(value, details)
		local first, last, scope, rank = RegionalParts(value, context)
		if first then
			local rule = scope or DetailsRuleset(details)
			-- When this build cannot identify the sender's ruleset, match aliases
			-- by the region-unique name so the current character stays excluded.
			local identityScope = context.ruleset and Key(rule or context.ruleset) or ""
			return Key(first .. "-" .. last) .. "@" .. identityScope, rank or 1, rule
		end
		return Key(value)
	end
end

local function CurrentRecipient()
	return SendMailNameEditBox and CleanName(SendMailNameEditBox:GetText())
end

local function SelfIdentity(identity)
	local store = Flux.Inventory and Flux.Inventory.Store
	local name = store and store.GetCharacterFullName and CleanName(store.GetCharacterFullName())
	return name and identity(name)
end

local function IsSelf(name)
	local identity = RecipientIdentity(RecipientContext())
	return identity(name) == SelfIdentity(identity)
end

function Mail.AddContact(name)
	name = CleanName(name)
	if not name or IsSelf(name) then return false end
	DB().contacts[Key(name)] = name
	return true
end

function Mail.RemoveContact(name)
	name = CleanName(name)
	if not name then return false end
	DB().contacts[Key(name)] = nil
	return true
end

function Mail.RecordRecipient(name)
	name = CleanName(name)
	if not name then return false end
	local recent = DB().recent
	for i = #recent, 1, -1 do
		if type(recent[i]) ~= "string" or Key(recent[i]) == Key(name) then
			table.remove(recent, i)
		end
	end
	table.insert(recent, 1, name)
	while #recent > MAX_RECENT do table.remove(recent) end
	return true
end

local function RestoredCharacterProfiles()
	local inventory = rawget(_G, "FluxUIInventoryDB")
	local sync = type(inventory) == "table" and inventory.SyndicatorSync
	local snapshot = type(sync) == "table" and sync.data
	local characters = type(snapshot) == "table" and snapshot.Characters
	return type(characters) == "table" and characters or nil
end

local function KnownAlts(identity, self, readOnly)
	local names, owned
	if readOnly then
		names = {}
		local db = type(FluxMailDB) == "table" and FluxMailDB
		local saved = db and db.alts
		owned = db and type(db.ownedAlts) == "table" and db.ownedAlts
		if type(saved) == "table" then
			for key, name in pairs(saved) do names[key] = name end
		end
	else
		names = DB().alts
	end
	local store = Flux.Inventory and Flux.Inventory.Store
	local delegated = readOnly and store and store.UsesSyndicator and store.UsesSyndicator()
	local restored = readOnly and not delegated and RestoredCharacterProfiles()
	if store and store.GetAllCharacters then
		local known = store.GetAllCharacters() or {}
		for i = 1, #known do
			local name = CleanName(known[i])
			if name then names[Key(name)] = name end
		end
	end
	local alts, preferred = {}, {}
	for _, saved in pairs(names) do
		local name = CleanName(saved)
		if name then
			local record = store and store.GetCharacter and store.GetCharacter(name)
			local details = type(record) == "table" and type(record.details) == "table" and record.details or nil
			local id, rank, scope = identity(name, details)
			rank = rank or 0
			if id ~= self then
				local alt = preferred[id]
				if not alt then
					alt = { id = id, name = name, rank = rank, ruleset = scope }
					preferred[id] = alt
					alts[#alts + 1] = alt
				elseif rank > alt.rank or (rank == alt.rank and name < alt.name) then
					alt.name, alt.rank = name, rank
					alt.ruleset = scope or alt.ruleset
				end
				alt.ruleset = alt.ruleset or scope
				if readOnly and not alt.sameAccount then
					-- The native ledger can retain imported profiles after delegation ends.
					local localProfile = not delegated and type(record) == "table"
						and not (restored and restored[name] ~= nil)
					alt.sameAccount = localProfile or (owned and owned[id] == true)
				end
				if details then
					local scope = DetailsRuleset(details)
					local mailScope = id:match("@([^@]+)$")
					local sex = tonumber(details.sex)
					local score = rank + ((details.className or details.class) and 4 or 0)
						+ (details.race and (sex == 2 or sex == 3) and 4 or 0)
					if (not scope or not mailScope or Key(scope) == mailScope)
						and (not alt.detailsScore or score > alt.detailsScore
							or (score == alt.detailsScore and name < alt.detailsName)) then
						alt.details, alt.detailsScore, alt.detailsName = details, score, name
						alt.guid = record.guid or details.guid
					end
				end
			end
		end
	end
	table.sort(alts, function(a, b) return a.name < b.name end)
	return alts, preferred
end

local function SetRecipientAddress(entry, context, alt)
	local address, scope = entry.name
	local hint
	if context.regional then
		local first, last, explicitRule = RegionalParts(address, context)
		if first then
			local join = NameUtil and NameUtil.GetFullNameWithoutRealm
			address = (join and join(first, last)) or first .. context.separator .. last
			scope = explicitRule or (alt and alt.ruleset)
			if scope then
				hint = scope
				if context.ruleset and scope ~= context.ruleset then hint = hint .. ", other ruleset" end
			elseif alt then
				hint = "Ruleset unknown"
			end
		elseif alt or address:find("[%s%-]") then
			hint = "Check address"
		end
	else
		local first, realm = address:match("^([^%s%-]+)%-(.+)$")
		realm = RealmToken(realm)
		if realm then address = first .. "-" .. realm end
		local realmKey = realm and Key(realm)
		if alt and context.realm and realmKey then
			if realmKey == context.realm then
				hint = "Same realm"
			elseif context.connected[realmKey] then
				hint = "Connected realm"
			else
				hint = "Other realm"
				if context.accountBoundAcrossRealms then hint = hint .. ", account-bound items" end
			end
		end
	end
	local faction = entry.details and CleanName(entry.details.faction)
	if faction and context.faction and Key(faction) ~= context.faction then
		hint = hint and (hint .. ", Other faction") or "Other faction"
	end
	entry.address, entry.ruleset, entry.routeHint = address, scope, hint
end

local function RecipientRows(byCategory, altsOnly)
	local db = not altsOnly and DB()
	local result, seen = {}, {}
	local context = RecipientContext()
	local faction = UnitFactionGroup and UnitFactionGroup("player")
	local secrets = Flux.Secrets
	local canAccess = (secrets and secrets.CanAccessValue) or canaccessvalue
	if (not canAccess or canAccess(faction)) and not (issecretvalue and issecretvalue(faction)) then
		faction = CleanName(faction)
		context.faction = faction and Key(faction)
	end
	if not context.regional then
		local store = Flux.Inventory and Flux.Inventory.Store
		local realms, _, realmListAvailable
		if store and store.GetConnectedRealms then
			realms, _, realmListAvailable = store.GetConnectedRealms()
		end
		context.connected = {}
		for _, name in ipairs(realms or {}) do
			local realm = RealmToken(name)
			if realm then context.connected[Key(realm)] = true end
		end
		local client = Flux.Client
		context.accountBoundAcrossRealms = realmListAvailable and client
			and ((client.isRetail and not client.isForever) or client.isMists)
	end
	local identity = RecipientIdentity(context)
	local self = SelfIdentity(identity)
	local alts, preferred = KnownAlts(identity, self, altsOnly)
	local function Add(name, source, alt)
		-- KnownAlts only publishes names it has already normalized.
		if not alt then
			name = CleanName(name)
			if not name then return end
		end
		local id = alt and alt.id or identity(name)
		if id == self then return end
		if seen[id] then return end
		alt = alt or preferred[id]
		local entry = { name = name, source = source, details = alt and alt.details }
		if altsOnly then
			entry.altKey, entry.profileKey, entry.guid = id, alt.detailsName, alt.guid
			entry.sameAccount = alt.sameAccount == true
		end
		SetRecipientAddress(entry, context, alt)
		seen[id] = entry
		result[#result + 1] = entry
	end
	if not altsOnly then
		for i = 1, #db.recent do Add(db.recent[i], "Recent") end
		if byCategory then seen = {} end
		local contacts = {}
		for _, name in pairs(db.contacts) do contacts[#contacts + 1] = name end
		table.sort(contacts)
		for i = 1, #contacts do Add(contacts[i], "Contact") end
		if byCategory then seen = {} end
	end
	for i = 1, #alts do Add(alts[i].name, "Alt", alts[i]) end
	return result, context.regional
end

function Mail.GetRecipients(byCategory)
	local entries = RecipientRows(byCategory)
	local storage = Flux.MailStorage
	if not (storage and storage.IsOpen and storage.IsOpen() and storage.Recipients and FluxUI_GetMailAlts) then return entries end
	local transfer = storage.Transfer
	local carriesMoney = transfer and transfer.HasMoney and transfer.HasMoney()
	local eligible = {}
	for _, row in ipairs(storage.Recipients(carriesMoney and {} or nil, true)) do
		if row.normalEligible or row.eligible and not carriesMoney then eligible[Key(row.address)] = true end
	end
	for index = #entries, 1, -1 do
		local row = entries[index]
		if row.source == "Alt" and not eligible[Key(row.address)] then table.remove(entries, index) end
	end
	return entries
end

local function StyledRecipientName(entry)
	local details = entry.details
	if not details then return entry.address end
	local classFile = CleanName(details.className)
	classFile = classFile and classFile:upper()
	local className = CleanName(details.class)
	local sex = tonumber(details.sex)
	if not classFile and type(details.class) == "number" then
		if C_CreatureInfo and C_CreatureInfo.GetClassInfo then
			local info = C_CreatureInfo.GetClassInfo(details.class)
			if info then className, classFile = info.className, info.classFile end
		elseif GetClassInfo then
			className, classFile = GetClassInfo(details.class)
		end
	end
	local names = sex == 3 and LOCALIZED_CLASS_NAMES_FEMALE or LOCALIZED_CLASS_NAMES_MALE
	className = classFile and (names and names[classFile]
		or LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[classFile]) or className
	local label = className and (entry.address .. " (" .. className .. ")") or entry.address
	local style = Flux.Inventory and Flux.Inventory.Tooltip
	if not style then return label end
	label = style.ClassColorName(label, classFile)
	local atlas = (sex == 2 or sex == 3) and style.GetCharacterRaceAtlas(CleanName(details.race), sex)
	if atlas and (not ns.API or not ns.API.GetAtlasInfo or ns.API.GetAtlasInfo(atlas)) then
		label = "|A:" .. atlas .. ":13:13|a " .. label
	end
	return label
end

local function RecipientLabel(entry)
	local label = StyledRecipientName(entry)
	if entry.routeHint then label = label .. " [" .. entry.routeHint .. "]" end
	return label
end

local function RosterClient()
	local client = Flux.Client
	if not client then return end
	if client.isForever then return "forever" end
	if client.isClassicEra or client.isEra then return "era" end
	if client.isAnniversary then return "anniversary" end
	if client.isMists or client.isClassic then return "classic" end
	if client.isRetail then return "retail" end
end

local function PositiveInteger(value)
	if not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value > 0 and value % 1 == 0 then return value end
end

local function CachedProfileDetails(characters, entry)
	if type(characters) ~= "table" then return end
	local profile = characters[entry.profileKey] or characters[entry.name] or characters[entry.address]
	if type(profile) == "table" and type(profile.details) == "table" then return profile.details end
end

-- Account-owned Alts use the same address, deduplication and labels as BlackBook.
-- The snapshot contains scalar copies and never adds observations to the mail ledger.
function FluxUI_GetMailAlts()
	local entries, regional = RecipientRows(true, true)
	local client = RosterClient()
	local region = PositiveInteger(GetCurrentRegion and GetCurrentRegion())
	local inventory = rawget(_G, "FluxUIInventoryDB")
	local cachedProfiles = type(inventory) == "table" and inventory.Characters
	for i, entry in ipairs(entries) do
		local details = entry.details
		local cached = CachedProfileDetails(cachedProfiles, entry)
		local profile = cached or details
		local observedClient = details and CleanName(details.client) or cached and CleanName(cached.client)
		local observedRegion = details and PositiveInteger(details.region) or cached and PositiveInteger(cached.region)
		local unowned = details and details.sameAccount == false or cached and cached.sameAccount == false
		local unverified = details and details.scopeVerified == false or cached and cached.scopeVerified == false
		local realm = profile and (CleanName(profile.realm) or CleanName(profile.realmNormalized))
		if regional then realm = realm or entry.ruleset
		else realm = entry.address:match("^[^%s%-]+%-(.+)$") or realm end
		local faction = cached and CleanName(cached.faction) or details and CleanName(details.faction)
		faction = faction and Key(faction)
		faction = faction == "alliance" and "Alliance" or faction == "horde" and "Horde" or nil
		local guid = CleanName(entry.guid)
		entries[i] = {
			key = entry.altKey, profileKey = entry.profileKey,
			guid = guid and guid:match("^Player%-%d+%-%x+$") and guid or nil,
			sameAccount = entry.sameAccount and not unowned, ownershipDenied = unowned == true,
			source = entry.source, name = entry.name, address = entry.address,
			client = observedClient or client, region = observedRegion or region,
			scopeVerified = not unverified,
			selfFound = (cached and cached.selfFound == true or details and details.selfFound == true) == true,
			realm = realm, ruleset = entry.ruleset, faction = faction,
			race = profile and (CleanName(profile.race) or CleanName(profile.raceName)),
			raceFile = (cached and CleanName(cached.raceFile)) or (details and CleanName(details.raceFile)),
			raceID = (cached and PositiveInteger(cached.raceID)) or (details and PositiveInteger(details.raceID)),
			class = details and (CleanName(details.className) or CleanName(details.class)),
			className = details and (CleanName(details.classDisplayName) or CleanName(details.classLocalized)
				or CleanName(details.class)), label = RecipientLabel(entry), routeHint = entry.routeHint,
		}
	end
	return entries
end

local function SelectRecipient(name)
	if not SendMailNameEditBox then return end
	SendMailNameEditBox:SetText(name)
	SendMailNameEditBox:SetCursorPosition(#name)
	if popup then popup:Hide() end
	if SendMailSubjectEditBox then SendMailSubjectEditBox:SetFocus() end
end

local function BodyField()
	return SendMailBodyEditBox or MailEditBox
end

local function BodyText()
	local field = BodyField()
	if not field then return "" end
	if field.GetInputText then return field:GetInputText() or "" end
	return field:GetText() or ""
end

function Mail.FillDraft(recipient, subject, body)
	if not SendMailNameEditBox or not SendMailSubjectEditBox or not BodyField() then return false end
	if SendMailNameEditBox:GetText() ~= "" or SendMailSubjectEditBox:GetText() ~= "" or BodyText() ~= "" then
		return false
	end
	if recipient then SendMailNameEditBox:SetText(recipient) end
	SendMailSubjectEditBox:SetText(subject or "")
	BodyField():SetText(body or "")
	if SendMailNameEditBox.SetFocus then SendMailNameEditBox:SetFocus() end
	return true
end

local function RefreshPopup()
	if not popup or not popup:IsShown() then return end
	local entries = Mail.GetRecipients()
	local current = CurrentRecipient()
	local db = DB()
	local actions = {}
	if db.lastSend and type(db.lastSend) == "table" then
		actions[#actions + 1] = { text = "Use last sent text", action = function()
			if Mail.FillDraft(db.lastSend.recipient, db.lastSend.subject, db.lastSend.body) then
				popup:Hide()
			end
		end }
	end
	if current and not IsSelf(current) then
		if db.contacts[Key(current)] then
			actions[#actions + 1] = { text = "Remove contact: " .. current, action = function() Mail.RemoveContact(current); RefreshPopup() end }
		else
			actions[#actions + 1] = { text = "Save contact: " .. current, action = function() Mail.AddContact(current); RefreshPopup() end }
		end
	end
	local actionCount = #actions
	local total = actionCount + #entries
	local maxOffset = math.max(0, total - PAGE_SIZE)
	if offset > maxOffset then offset = maxOffset end
	-- Plan the visible page before changing buttons. A fresh roster can
	-- change scroll bounds without requiring labels or callbacks for hidden rows.
	local page = {}
	for i = 1, PAGE_SIZE do
		local index = i + offset
		local action = actions[index]
		if not action then
			local entry = entries[index - actionCount]
			if entry then
				action = { text = entry.source .. ": " .. RecipientLabel(entry),
					action = function() SelectRecipient(entry.address) end }
			end
		end
		page[i] = action
	end
	for i = 1, PAGE_SIZE do
		local row = rows[i]
		local entry = page[i]
		if entry then
			row:SetText(entry.text)
			row.action = entry.action
			row:Show()
		else
			row.action = nil
			row:Hide()
		end
	end
	popup.total = total
	popup:SetHeight(math.max(1, math.min(PAGE_SIZE, total)) * 21 + 12)
end

local function FillPicker(add, source, recipients)
	if source then
		local found = false
		for _, entry in ipairs(recipients or Mail.GetRecipients(true)) do
			if entry.source == source then
				local name = entry.address
				add(RecipientLabel(entry), nil, function() SelectRecipient(name) end)
				found = true
			end
		end
		if not found then add(EMPTY or "Empty", nil, nil, true) end
		return
	end
	add("BlackBook", nil, nil, true)
	local name = CurrentRecipient()
	if name and not IsSelf(name) then
		if DB().contacts[Key(name)] then
			add("Remove contact: " .. name, nil, function() Mail.RemoveContact(name) end)
		else
			add("Save contact: " .. name, nil, function() Mail.AddContact(name) end)
		end
	end
	add("Contacts", "Contact")
	add("Recently Mailed", "Recent")
	add("Alts", "Alt")
	add(CLOSE or "Close", nil, function()
		if dropdown and UIDROPDOWNMENU_OPEN_MENU == dropdown and CloseDropDownMenus then CloseDropDownMenus() end
	end)
end

local function FillNativePicker(menu, source, recipients)
	FillPicker(function(text, childSource, action, title)
		if title then
			menu:CreateTitle(text)
		else
			local row = menu:CreateButton(text, action)
			if childSource then FillNativePicker(row, childSource, recipients) end
		end
	end, source, recipients)
end

local function ClosePicker()
	if dropdown and UIDROPDOWNMENU_OPEN_MENU == dropdown and CloseDropDownMenus then CloseDropDownMenus() end
	if popup then popup:Hide() end
end

local function CreatePicker()
	if picker or not SendMailFrame or not SendMailNameEditBox then return end
	picker = CreateFrame("Button", "FluxMailContactsButton", SendMailFrame)
	picker:SetSize(25, 25)
	picker:SetPoint("LEFT", SendMailNameEditBox, "RIGHT", 2, 0)
	picker:SetFrameLevel(SendMailNameEditBox:GetFrameLevel() + 1)
	picker:EnableMouse(true)
	picker:RegisterForClicks("LeftButtonUp")
	picker:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
	picker:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Round")
	picker:SetDisabledTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Disabled")
	picker:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
	if UIDropDownMenu_Initialize then
		dropdown = CreateFrame("Frame", "FluxMailContactsDropdown", UIParent, "UIDropDownMenuTemplate")
		dropdown.displayMode = "MENU"
		UIDropDownMenu_Initialize(dropdown, function(_, level)
			if level ~= 1 and level ~= 2 then return end
			FillPicker(function(text, value, action, title)
				local info = UIDropDownMenu_CreateInfo()
				info.text, info.value, info.func = text, value, action
				info.notCheckable, info.hasArrow, info.isTitle = true, value ~= nil, title
				UIDropDownMenu_AddButton(info, level)
			end, level == 2 and UIDROPDOWNMENU_MENU_VALUE or nil)
		end, "MENU")
	end
	picker:SetScript("OnClick", function(self, mouseButton, down)
		if down or (mouseButton and mouseButton ~= "LeftButton") then return end
		if Mail.OpenContextMenu and Mail.OpenContextMenu(self, function(_, menu)
			FillNativePicker(menu, nil, Mail.GetRecipients(true))
		end, "TOPRIGHT", 2, 0, mouseButton) then
			return
		end
		if dropdown and ToggleDropDownMenu then
			ToggleDropDownMenu(1, nil, dropdown, self:GetName(), 0, 0)
		elseif popup:IsShown() then popup:Hide() else offset = 0; popup:Show(); RefreshPopup() end
	end)
	picker:SetScript("OnHide", ClosePicker)
	picker:SetScript("OnEnter", function(self)
		if not GameTooltip then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText("Recent recipients, saved contacts and known alts")
		GameTooltip:Show()
	end)
	picker:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

	popup = CreateFrame("Frame", "FluxMailContactsPopup", SendMailFrame)
	popup:SetSize(POPUP_WIDTH, 180)
	popup:SetPoint("TOPLEFT", picker, "TOPRIGHT", 2, 0)
	popup:SetFrameStrata("DIALOG")
	popup:EnableMouse(true)
	popup:EnableMouseWheel(true)
	local background = popup:CreateTexture(nil, "BACKGROUND")
	background:SetAllPoints()
	background:SetColorTexture(0.06, 0.07, 0.09, 0.96)
	rows = {}
	for i = 1, PAGE_SIZE do
		local row = CreateFrame("Button", nil, popup)
		row:SetSize(POPUP_WIDTH - 8, 20)
		row:SetPoint("TOPLEFT", popup, "TOPLEFT", 4, -6 - (i - 1) * 21)
		row:SetNormalFontObject(GameFontNormalSmall)
		row:SetHighlightFontObject(GameFontHighlightSmall)
		row:SetScript("OnClick", function(self) if self.action then self.action() end end)
		rows[i] = row
	end
	popup:SetScript("OnMouseWheel", function(_, delta)
		offset = math.max(0, math.min(math.max(0, (popup.total or 0) - PAGE_SIZE), offset - delta))
		RefreshPopup()
	end)
	popup:Hide()
	picker:SetShown(not Mail.IsEnabled or Mail.IsEnabled("BlackBook"))
end

if Mail.OnSettingsChanged then
	Mail.OnSettingsChanged(function(group, key)
		if picker and group == "Modules" and key == "BlackBook" then picker:SetShown(Mail.IsEnabled("BlackBook")) end
	end)
end

frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("MAIL_SHOW")
frame:RegisterEvent("MAIL_CLOSED")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE")
frame:RegisterEvent("MAIL_SEND_SUCCESS")
frame:RegisterEvent("MAIL_SUCCESS")
frame:RegisterEvent("MAIL_FAILED")
frame:SetScript("OnEvent", function(_, event, interactionType)
	local account, storage = Flux.AccountInventory, Flux.MailStorage
	local pendingGold = Flux.Inventory and Flux.Inventory.PendingGold
	if pendingGold then
		if event == "MAIL_SEND_SUCCESS" then pendingGold.ConfirmGoldSend(true)
		elseif event == "MAIL_FAILED" and interactionType == nil then pendingGold.ConfirmGoldSend(false) end
	end
	local transit = Flux.Inventory and Flux.Inventory.MailTransit
	if transit then
		if event == "MAIL_SEND_SUCCESS" then transit.Confirm(true)
		elseif event == "MAIL_SUCCESS" then transit.ConfirmGeneric()
		elseif event == "MAIL_FAILED" and interactionType == nil then transit.Confirm(false) end
	end
	if storage and storage.ConfirmGoldRestockSend then
		if event == "MAIL_SEND_SUCCESS" then storage.ConfirmGoldRestockSend(true)
		elseif event == "MAIL_FAILED" and interactionType == nil then storage.ConfirmGoldRestockSend(false)
		elseif event == "MAIL_CLOSED" then storage.ClearGoldRestockDraft() end
	end
	if account and account.ConfirmStorageTransferSend then
		if event == "MAIL_SEND_SUCCESS" then account.ConfirmStorageTransferSend(true)
		elseif event == "MAIL_FAILED" and interactionType == nil then account.ConfirmStorageTransferSend(false) end
	end
	if event == "PLAYER_LOGIN" then
		local store = Flux.Inventory and Flux.Inventory.Store
		local name = store and store.GetCharacterFullName and store.GetCharacterFullName()
		name = CleanName(name)
		if name then
			local db = DB()
			db.alts[Key(name)] = name
			if type(db.ownedAlts) ~= "table" then db.ownedAlts = {} end
			db.ownedAlts[RecipientIdentity(RecipientContext())(name)] = true
		end
	elseif event == "MAIL_SHOW" or (event == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW"
		and Enum and Enum.PlayerInteractionType and interactionType == Enum.PlayerInteractionType.MailInfo) then
		CreatePicker()
		if not picker and C_Timer and C_Timer.After then C_Timer.After(0, CreatePicker) end
	elseif event == "MAIL_CLOSED" or event == "MAIL_FAILED" or
		(event == "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" and Enum and Enum.PlayerInteractionType
			and interactionType == Enum.PlayerInteractionType.MailInfo) then
		if event ~= "MAIL_FAILED" and account and account.DiscardMailboxQueue then
			account.DiscardMailboxQueue()
		end
		pendingRecipient = nil
		pendingDraft = nil
		ClosePicker()
	elseif event == "MAIL_SEND_SUCCESS" then
		if pendingRecipient then Mail.RecordRecipient(pendingRecipient) end
		if pendingDraft then DB().lastSend = pendingDraft end
		pendingRecipient = nil
		pendingDraft = nil
		if popup then RefreshPopup() end
	end
end)

-- Capture the actual send argument before Blizzard clears the edit box on success.
if hooksecurefunc then
	hooksecurefunc("SendMail", function(recipient, subject, body)
		local pendingGold = Flux.Inventory and Flux.Inventory.PendingGold
		if pendingGold then pendingGold.ObserveGoldSend(recipient, subject) end
		local transit = Flux.Inventory and Flux.Inventory.MailTransit
		if transit then transit.ObserveSend(recipient, subject) end
		local account = Flux.AccountInventory
		if account and account.ObserveStorageTransferSend then account.ObserveStorageTransferSend(recipient, subject) end
		local storage = Flux.MailStorage
		if storage and storage.ObserveGoldRestockSend then storage.ObserveGoldRestockSend(recipient, subject) end
		pendingRecipient = CleanName(recipient)
		pendingDraft = pendingRecipient and { recipient = pendingRecipient,
			subject = type(subject) == "string" and subject or "",
			body = type(body) == "string" and body or "" } or nil
	end)
end
