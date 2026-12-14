-- Loaded mail module: persistence, send-success ownership, and recipient choices.
local checks = 0
local function check(ok, label)
	checks = checks + 1
	assert(ok, label)
end

local frames = {}
local function NewFrame(name, parent)
	local f = { name = name, parent = parent, shown = true, events = {} }
	function f:RegisterEvent(event) self.events[event] = true end
	function f:SetScript(kind, fn) self[kind] = fn end
	function f:SetSize() end
	function f:SetHeight() end
	function f:SetPoint(...) self.point = {...} end
	function f:GetName() return self.name end
	function f:GetFrameLevel() return self.frameLevel or 1 end
	function f:SetFrameLevel(level) self.frameLevel = level end
	function f:RegisterForClicks(button) self.clicks = button end
	function f:SetNormalTexture() end
	function f:SetHighlightTexture() end
	function f:SetDisabledTexture() end
	function f:SetPushedTexture() end
	function f:SetShown(show) self.shown = show end
	function f:SetText(text) self.text = text end
	function f:GetText() return self.text end
	function f:SetNormalFontObject() end
	function f:SetHighlightFontObject() end
	function f:SetFrameStrata() end
	function f:EnableMouse() end
	function f:EnableMouseWheel() end
	function f:SetAllPoints() end
	function f:SetColorTexture() end
	function f:SetOwner() end
	function f:Show() self.shown = true end
	function f:Hide() self.shown = false end
	function f:IsShown() return self.shown end
	function f:CreateTexture() return NewFrame() end
	function f:SetCursorPosition() end
	function f:SetFocus() self.focused = true end
	frames[#frames + 1] = f
	if name then _G[name] = f end
	return f
end
CreateFrame = function(_, name, parent) return NewFrame(name, parent) end
GameFontNormalSmall, GameFontHighlightSmall = {}, {}
SendMailFrame = NewFrame("SendMailFrame")
SendMailNameEditBox = NewFrame("SendMailNameEditBox")
SendMailSubjectEditBox = NewFrame("SendMailSubjectEditBox")
GameTooltip = NewFrame("GameTooltip")

local sendHook
hooksecurefunc = function(name, fn) check(name == "SendMail", "hooks actual send"); sendHook = fn end
local known = { "Other-Realm", "Me-Realm" }
local ns = { Flux = { Inventory = {} } }
assert(loadfile("Inventory/Store.lua"))("_FluxUI", ns)
local store = ns.Flux.Inventory.Store
store.GetCharacterFullName = function() return "Me-Realm" end
do
	local db = store.GetSyncDB()
	local key = "Retired-Realm"
	local record = { details = {character = "Retired", realmNormalized = "Realm", guid = "Player-1-00000001"} }
	db.Characters[key], db.Pending.Characters[key] = record, 1
	db.Summaries.Characters.ByRealm.Realm = {Retired = {items = 1}}
	db.AcquisitionCosts = {keep = true}
	check(not store.RemoveObservedCharacter(key, {}), "native deletion checks the reviewed provider row")
	check(store.RemoveObservedCharacter(key, record), "native deletion removes the observed row")
	check(not db.Characters[key] and not db.Pending.Characters[key]
		and not db.Summaries.Characters.ByRealm.Realm.Retired and db.AcquisitionCosts.keep,
		"native deletion clears inventory caches while retaining acquisition history")
	local remote = {[key] = record}
	local external = Syndicator
	Syndicator = {API = {
		GetCurrentCharacter = function() return "Me-Realm" end,
		GetCharacter = function(which) return remote[which] end,
	}}
	store.SetUsesSyndicator(true)
	check(not store.SupportsCharacterRemoval() and not store.RemoveObservedCharacter(key, record) and remote[key] == record,
		"delegation requires the provider's deletion API")
	Syndicator.API.DeleteCharacter = function(which)
		assert(which == key)
		remote[which] = nil
		error("one provider callback failed after removal")
	end
	db.Characters[key] = {details = {guid = record.details.guid}}
	check(store.SupportsCharacterRemoval() and store.RemoveObservedCharacter(key, record) and not remote[key]
		and not db.Characters[key] and db.AcquisitionCosts.keep,
		"delegated deletion confirms the provider result and clears the matching local shadow")
	store.SetUsesSyndicator(false)
	Syndicator = external
end
store.GetAllCharacters = function() return known end
store.GetCharacter = function() end
assert(loadfile("Inventory/Tooltip.lua"))("_FluxUI", ns)
local module = assert(loadfile("Mail/Contacts.lua"))
module("_FluxUI", ns)
local mail = ns.Flux.Mail
local eventFrame = frames[#frames - 1] -- frame before the hook does not create another frame
for _, f in ipairs(frames) do if f.events.PLAYER_LOGIN then eventFrame = f; break end end

check(eventFrame.events.MAIL_SEND_SUCCESS, "registers successful send")
check(eventFrame.events.MAIL_FAILED, "registers failed send")
eventFrame.OnEvent(eventFrame, "PLAYER_LOGIN")
check(FluxMailDB.alts["me-realm"] == "Me-Realm", "records current character")
check(mail.AddContact(" Friend-Realm "), "saves contact")
check(FluxMailDB.contacts["friend-realm"] == "Friend-Realm", "normalizes contact")
check(not mail.AddContact("Me-Realm"), "does not list self as contact")
check(not mail.AddContact("bad|name"), "rejects markup control")

eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
check(FluxMailContactsButton ~= nil and FluxMailContactsPopup ~= nil, "creates native mail picker")
local pickerPoint = FluxMailContactsButton.point
check(pickerPoint[1] == "LEFT" and pickerPoint[2] == SendMailNameEditBox and pickerPoint[3] == "RIGHT"
	and pickerPoint[4] >= 0, "picker is outside the editable recipient field")
check(FluxMailContactsButton:GetFrameLevel() > SendMailNameEditBox:GetFrameLevel()
	and FluxMailContactsButton.clicks == "LeftButtonUp", "picker owns an explicit clickable layer")
local popupPoint = FluxMailContactsPopup.point
check(popupPoint[1] == "TOPLEFT" and popupPoint[2] == FluxMailContactsButton and popupPoint[3] == "TOPRIGHT",
	"fallback list opens past the recipient picker")
SendMailNameEditBox:SetText("Friend-Realm")
local arrow = FluxMailContactsButton
arrow.OnClick(arrow, "LeftButton", true)
arrow.OnClick(arrow, "RightButton", false)
check(not FluxMailContactsPopup:IsShown(), "To arrow ignores the left press and right release")
arrow.OnClick(arrow, "LeftButton", false)
check(FluxMailContactsPopup:IsShown(), "To arrow opens contacts on left release")
local choices = mail.GetRecipients()
check(#choices == 2, "contact and known alt listed once")
check(choices[1].name == "Friend-Realm", "saved contact first")
check(choices[2].name == "Other-Realm", "known alt listed")

local function Description()
	local node = {children = {}}
	function node:CreateTitle(text) self.children[text] = { title = true } end
	function node:CreateButton(text, action)
		local row = Description()
		row.action = action
		self.children[text] = row
		return row
	end
	return node
end
local nativeRoot = Description()
FluxMailContactsPopup:Hide()
mail.OpenContextMenu = function(owner, generate, relativePoint, x, _, mouseButton)
	check(owner == FluxMailContactsButton and relativePoint == "TOPRIGHT" and x >= 0,
		"native list opens past the recipient picker")
	check(mouseButton == "LeftButton", "To arrow forwards its release to the native menu guard")
	generate(owner, nativeRoot)
	return true
end
arrow.OnClick(arrow, "LeftButton", false)
check(not FluxMailContactsPopup:IsShown(), "native path uses only one menu surface")
check(nativeRoot.children["Recently Mailed"].children.Empty.title, "empty recipient category renders a harmless message")
nativeRoot.children.Contacts.children["Friend-Realm"].action()
check(SendMailNameEditBox:GetText() == "Friend-Realm" and SendMailSubjectEditBox.focused,
	"native picker chooses a saved name and advances to the subject")

local sendName, acknowledgements, discarded
acknowledgements = {}
ns.Flux.AccountInventory = {
	ObserveStorageTransferSend = function(recipient) sendName = recipient end,
	ConfirmStorageTransferSend = function(success) acknowledgements[#acknowledgements + 1] = success end,
	DiscardMailboxQueue = function() discarded = true end,
}
local goldResults = {}
ns.Flux.Inventory.PendingGold = {
	ObserveGoldSend = function(recipient, subject) goldResults.recipient, goldResults.subject = recipient, subject end,
	ConfirmGoldSend = function(success) goldResults[#goldResults + 1] = success end,
}
sendHook("Failed-Realm", "Wallet")
eventFrame.OnEvent(eventFrame, "MAIL_FAILED", 13463)
check(#acknowledgements == 0, "an attachment failure cannot fail the transfer send")
eventFrame.OnEvent(eventFrame, "MAIL_FAILED")
eventFrame.OnEvent(eventFrame, "MAIL_SEND_SUCCESS")
check(sendName == "Failed-Realm" and acknowledgements[1] == false and acknowledgements[2] == true,
	"the existing native send hook and result events feed Account Inventory")
check(goldResults.recipient == "Failed-Realm" and goldResults.subject == "Wallet"
	and #goldResults == 2 and goldResults[1] == false and goldResults[2] == true,
	"the native send hook and result events feed the gold ledger without treating item errors as send failures")
ns.Flux.Inventory.PendingGold = nil
check(not discarded, "result events do not masquerade as the end of a mailbox visit")
eventFrame.OnEvent(eventFrame, "MAIL_CLOSED")
check(discarded, "closing the native mailbox discards the draft queue")
ns.Flux.AccountInventory = nil
check(#FluxMailDB.recent == 0, "failed send is not recorded")
sendHook("Friend-Realm")
eventFrame.OnEvent(eventFrame, "MAIL_SEND_SUCCESS")
check(FluxMailDB.recent[1] == "Friend-Realm", "confirmed send becomes recent")
sendHook("friend-realm")
eventFrame.OnEvent(eventFrame, "MAIL_SEND_SUCCESS")
check(#FluxMailDB.recent == 1 and FluxMailDB.recent[1] == "friend-realm", "recent deduplicates case")
for i = 1, 25 do
	sendHook("Person" .. i)
	eventFrame.OnEvent(eventFrame, "MAIL_SEND_SUCCESS")
end
check(#FluxMailDB.recent == 20, "recent list is bounded")
check(FluxMailDB.recent[1] == "Person25", "newest recipient first")
check(FluxMailDB.recent[20] == "Person6", "oldest recipient discarded")
check(mail.RemoveContact("Friend-Realm") and not FluxMailDB.contacts["friend-realm"], "removes contact")
eventFrame.OnEvent(eventFrame, "MAIL_CLOSED")
check(not FluxMailContactsPopup:IsShown(), "close hides picker")

ns.Flux.Client = { branch = "forever", isForever = true, isRetail = true }
local regionalNames, realmToken, surnameSeparator = true, "Forever", " "
ns.Flux.PlayerName = {
	UsesRegionalUniqueNames = function() return regionalNames end,
	GetRealmToken = function() return realmToken end,
	GetSurnameSeparator = function() return surnameSeparator end,
}
GetNormalizedRealmName = function() return realmToken end
UnitFactionGroup = function(unit)
	assert(unit == "player")
	return "Alliance"
end
ns.Flux.Inventory.Ledger = { GetCurrentRuleset = function() return "PvP" end }
store.GetCharacterFullName = function() return "Mario-Super-Forever", "Mario-Super", "Forever" end
known = {
	"Bank Flux-PvP", "Bank Flux-PvE", "Bank Flux-OtherRealm",
	"Hunter Isstupid-PvP", "Mario Super-PvP", "Mario Super-PvE", "Bank-PvP",
}
FluxMailDB.alts = {
	["bank-flux-forever"] = "Bank-Flux-Forever",
	["hunter-isstupid-forever"] = "Hunter-Isstupid-Forever",
	["mario-super-forever"] = "Mario-Super-Forever",
}
local function AltEntries()
	local entries = {}
	for _, entry in ipairs(mail.GetRecipients(true)) do
		if entry.source == "Alt" then entries[entry.name] = entry end
	end
	return entries
end
local alts = AltEntries()
check(alts["Bank Flux-PvP"] and not alts["Bank-Flux-Forever"], "Forever prefers the ruleset-qualified full name")
check(alts["Hunter Isstupid-PvP"] and not alts["Hunter-Isstupid-Forever"], "persisted Forever alias does not duplicate an alt")
check(not alts["Mario Super-PvP"] and not alts["Mario-Super-Forever"], "Forever excludes both current-player aliases")
check(not mail.AddContact("Mario Super-PvP"), "Forever disallows adding the current player through the ruleset alias")
check(alts["Bank Flux-PvE"] and alts["Bank Flux-OtherRealm"] and alts["Mario Super-PvE"] and alts["Bank-PvP"],
	"distinct rulesets, realms and full names remain selectable")
check(FluxMailDB.alts["bank-flux-forever"] == "Bank-Flux-Forever", "display deduplication preserves saved aliases")
ns.Flux.Client.isForever, regionalNames = false, false
alts = AltEntries()
check(alts["Bank Flux-PvP"] and alts["Bank-Flux-Forever"], "other clients retain realm-qualified name behavior")

ns.Flux.Client.isForever, regionalNames = true, true
FluxMailDB.recent = { "Bank-Flux-Forever" }
FluxMailDB.contacts = { ["bank flux-pvp"] = "Bank Flux-PvP" }
local records = {
	["Bank-Flux-Forever"] = { details = {
		character = "Bank-Flux", className = "MAGE", classDisplayName = "Mage",
		race = "Human", sex = 3, faction = "Alliance", goldRuleset = "PvP",
	} },
	["Bank Flux-PvE"] = { details = {
		character = "Bank Flux", className = "WARRIOR", classLocalized = "Warrior",
		race = "Orc", sex = 2, faction = "Horde", goldRuleset = "PvE",
	} },
}
store.GetCharacter = function(name) return records[name] end
RAID_CLASS_COLORS = { MAGE = { colorStr = "ffff00ff" }, WARRIOR = { colorStr = "ff00ff00" } }
LOCALIZED_CLASS_NAMES_MALE = { MAGE = "Mage", WARRIOR = "Warrior" }
LOCALIZED_CLASS_NAMES_FEMALE = LOCALIZED_CLASS_NAMES_MALE
C_Texture = { GetAtlasInfo = function() return { width = 13, height = 13 } end }

local function AliasAppearances(byCategory)
	local counts = { Recent = 0, Contact = 0, Alt = 0 }
	for _, entry in ipairs(mail.GetRecipients(byCategory)) do
		if entry.name == "Bank Flux-PvP" or entry.name == "Bank-Flux-Forever" then
			counts[entry.source] = counts[entry.source] + 1
		end
	end
	return counts
end
local counts = AliasAppearances(true)
check(counts.Recent == 1 and counts.Contact == 1 and counts.Alt == 1,
	"categorized recipients include a known alt once in each applicable menu")
counts = AliasAppearances()
check(counts.Recent == 1 and counts.Contact == 0 and counts.Alt == 0,
	"the flat recipient list keeps its existing single recent entry")

local function Contains(label, text)
	return label and label:lower():find(text:lower(), 1, true)
end
local function NativeRow(category, name, scope)
	for label, row in pairs(nativeRoot.children[category].children) do
		if row.action and Contains(label, name) and (not scope or Contains(label, scope)) then
			return label, row
		end
	end
end
local function HasAltLabel(label, race, name, className, color)
	return label and label:find(race, 1, true) and label:find(name, 1, true)
		and label:find("(" .. className .. ")", 1, true) and label:find("|c" .. color, 1, true)
end

nativeRoot = Description()
SendMailNameEditBox:SetText("")
eventFrame.OnEvent(eventFrame, "MAIL_SHOW")
arrow.OnClick(arrow, "LeftButton", false)
alts = AltEntries()
check(alts["Bank Flux-PvP"].address == "Bank Flux" and alts["Hunter Isstupid-PvP"].address == "Hunter Isstupid",
	"Forever strips the ruleset from known full-name addresses with and without character metadata")
check(alts["Bank-PvP"].address == "Bank PvP", "Forever retains PvP when it is the actual surname")
local label, nativeAlt = NativeRow("Alts", "Bank Flux", "PvP")
check(HasAltLabel(label, "human-female", "Bank Flux", "Mage", "ffff00ff") and not Contains(label, "Bank Flux-PvP"),
	"native Alt row shows the address and keeps ruleset outside the styled name")
nativeAlt.action()
check(SendMailNameEditBox:GetText() == "Bank Flux", "native Alt selects the Forever address")
local otherLabel, otherAlt = NativeRow("Alts", "Bank Flux", "Other ruleset")
check(Contains(otherLabel, "PvE") and Contains(otherLabel, "Other faction") and otherAlt.action,
	"different stored ruleset and faction are visible and stay selectable")
otherAlt.action()
check(SendMailNameEditBox:GetText() == "Bank Flux", "selecting a flagged recipient still uses the native address")
local plainLabel, plainAlt = NativeRow("Alts", "Bank Flux-OtherRealm", "Check address")
check(plainLabel and plainAlt.action, "an unknown three-part address is marked for review and stays selectable")
plainAlt.action()
check(SendMailNameEditBox:GetText() == "Bank Flux-OtherRealm", "the unknown row preserves the entered address")

surnameSeparator = "-"
local nativeJoins = 0
NameUtil = { GetFullNameWithoutRealm = function(first, last)
	nativeJoins = nativeJoins + 1
	return first .. surnameSeparator .. last
end }
alts = AltEntries()
check(nativeJoins > 0 and alts["Bank-PvP"].address == "Bank-PvP" and alts["Bank Flux-PvP"].address == "Bank-Flux",
	"regional addresses also use the client's native hyphen separator")
local rulesetAPI = ns.Flux.Inventory.Ledger.GetCurrentRuleset
ns.Flux.Inventory.Ledger.GetCurrentRuleset = nil
check(AltEntries()["Hunter Isstupid-PvP"].address == "Hunter-Isstupid",
	"native naming remains available without a current-ruleset reading")
ns.Flux.Inventory.Ledger.GetCurrentRuleset = rulesetAPI
NameUtil, surnameSeparator = nil, " "

mail.OpenContextMenu = nil
SendMailNameEditBox:SetText("")
arrow.OnClick(arrow, "LeftButton", false)
local popupAlt
for _, row in ipairs(frames) do
	if row.parent == FluxMailContactsPopup and row.action and Contains(row.text, "Bank Flux")
		and Contains(row.text, "Other ruleset") then
		popupAlt = row
	end
end
check(popupAlt and HasAltLabel(popupAlt.text, "orc-male", "Bank Flux", "Warrior", "ff00ff00"),
	"flat popup shows race and class styling for its unique Alt rows")
popupAlt.OnClick(popupAlt)
check(SendMailNameEditBox:GetText() == "Bank Flux", "flat popup selects the Forever address")

do
	local savedAlts, savedContacts, savedRecent = FluxMailDB.alts, FluxMailDB.contacts, FluxMailDB.recent
	local getAllCharacters, getCharacter = store.GetAllCharacters, store.GetCharacter
	local names = {}
	for i = 1, 14 do names[i] = "Viewport " .. string.char(64 + i) .. "-PvE" end
	FluxMailDB.alts, FluxMailDB.contacts, FluxMailDB.recent = {}, {}, {}
	store.GetAllCharacters = function() return names end
	store.GetCharacter = function() return records["Bank Flux-PvE"] end
	local style = ns.Flux.Inventory.Tooltip
	local classColorName, styled = style.ClassColorName, 0
	style.ClassColorName = function(...)
		styled = styled + 1
		return classColorName(...)
	end
	SendMailNameEditBox:SetText("")
	arrow.OnClick(arrow, "LeftButton", false)
	local firstPage = FluxMailDB.lastSend and 7 or 8
	check(styled == firstPage, "fallback opening styles only visible recipients")
	local popup = FluxMailContactsPopup
	popup.OnMouseWheel(popup, -100)
	check(styled - firstPage == 8, "fallback scrolling styles only the new visible page")
	arrow.OnClick(arrow, "LeftButton", false)
	SendMailNameEditBox:SetText("Bank Flux")
	style.ClassColorName = classColorName
	store.GetAllCharacters, store.GetCharacter = getAllCharacters, getCharacter
	FluxMailDB.alts, FluxMailDB.contacts, FluxMailDB.recent = savedAlts, savedContacts, savedRecent
end

local legacyRows = {}
UIParent = NewFrame("UIParent")
UIDropDownMenu_Initialize = function(dropdown, generate) dropdown.generate = generate end
UIDropDownMenu_CreateInfo = function() return {} end
UIDropDownMenu_AddButton = function(info, level)
	if level == 2 then legacyRows[#legacyRows + 1] = info end
end
ToggleDropDownMenu = function(_, _, dropdown, ownerName)
	check(ownerName == "FluxMailContactsButton", "legacy menu opens from the To control")
	UIDROPDOWNMENU_MENU_VALUE = "Alt"
	dropdown.generate(dropdown, 2)
	UIDROPDOWNMENU_MENU_VALUE = nil
end
local legacyFrameIndex = #frames + 1
module("_FluxUI", ns)
local legacyFrame = frames[legacyFrameIndex]
legacyFrame.OnEvent(legacyFrame, "MAIL_SHOW")
local legacyArrow = FluxMailContactsButton
legacyArrow.OnClick(legacyArrow, "LeftButton", false)
local legacyAlt, legacyCount = nil, 0
for _, row in ipairs(legacyRows) do
	if Contains(row.text, "Bank Flux") and Contains(row.text, "PvP") then
		legacyAlt, legacyCount = row, legacyCount + 1
	end
end
check(legacyCount == 1 and HasAltLabel(legacyAlt.text, "human-female", "Bank Flux", "Mage", "ffff00ff"),
	"legacy Alt menu shows the same styled recipient despite recent/contact overlap")
legacyAlt.func()
check(SendMailNameEditBox:GetText() == "Bank Flux", "legacy Alt selects the Forever address")

regionalNames, realmToken = false, "Home"
store.GetCharacterFullName = function() return "Me-Home", "Me", "Home" end
known = { "Scout-PvP", "Broker-Connected Realm", "Trader-Far Away-Lands", "Guard-Home", "Unknown" }
FluxMailDB.alts, FluxMailDB.contacts, FluxMailDB.recent = {}, {}, {}
local realmReads = 0
local function ConnectedRealms()
	realmReads = realmReads + 1
	return { "Home", "ConnectedRealm" }
end
records = {
	["Scout-PvP"] = { details = { character = "Scout", realm = "PvP" } },
	["Broker-Connected Realm"] = { details = { character = "Broker", realm = "Connected Realm" } },
	["Trader-Far Away-Lands"] = { details = { character = "Trader", realm = "Far Away-Lands" } },
	["Guard-Home"] = { details = { character = "Guard", realm = "Home", faction = "Horde" } },
}
mail.OpenContextMenu = function(owner, generate)
	generate(owner, nativeRoot)
	return true
end
for _, client in ipairs({
	{ branch = "live", isRetail = true },
	{ branch = "classic", isClassic = true, isMists = true, isAnyClassic = true },
	{ branch = "classic_era", isClassicEra = true, isEra = true, isAnyClassic = true },
	{ branch = "classic_anniversary", isAnniversary = true, isTBC = true, isAnyClassic = true },
}) do
	ns.Flux.Client = client
	if client.isRetail or client.isClassicEra then
		C_AutoComplete = { GetAutoCompleteRealms = ConnectedRealms }
		GetAutoCompleteRealms = nil
	else
		C_AutoComplete = nil
		GetAutoCompleteRealms = ConnectedRealms
	end
	local priorRealmReads = realmReads
	nativeRoot = Description()
	legacyArrow.OnClick(legacyArrow, "LeftButton", false)
	check(realmReads > priorRealmReads, "reads connected realms through the available native API")
	alts = AltEntries()
	check(alts["Scout-PvP"].address == "Scout-PvP", "realm-based clients keep a literal PvP realm suffix")
	check(alts["Broker-Connected Realm"].address == "Broker-ConnectedRealm"
		and alts["Trader-Far Away-Lands"].address == "Trader-FarAwayLands",
		"realm-based clients normalize spaces and hyphens inside the explicit realm")
	local connectedLabel, connectedAlt = NativeRow("Alts", "Broker-ConnectedRealm", "Connected realm")
	check(connectedLabel and connectedAlt.action, "known connected realm is visible")
	connectedAlt.action()
	check(SendMailNameEditBox:GetText() == "Broker-ConnectedRealm", "realm-based native picker selects the formatted address")
	local remoteLabel, remoteAlt = NativeRow("Alts", "Trader-FarAwayLands", "Other realm")
	check(remoteLabel and remoteAlt.action, "other realm is visible and remains selectable for native checks")
	check((Contains(remoteLabel, "account-bound items") ~= nil) == (client.isRetail or client.isMists or false),
		"only branches with established account-bound exceptions show the disconnected realm advisory")
	local factionLabel, factionAlt = NativeRow("Alts", "Guard-Home", "Other faction")
	check(factionLabel and factionAlt.action, "other faction stays selectable on the same realm")
	check(alts.Unknown.address == "Unknown" and not alts.Unknown.routeHint,
		"incomplete realm metadata leaves the address intact and does not claim a route")
end
ns.Flux.Client = { branch = "live", isRetail = true }
C_AutoComplete, GetAutoCompleteRealms = nil, nil
alts = AltEntries()
check(Contains(alts["Broker-Connected Realm"].routeHint, "Other realm")
	and not Contains(alts["Broker-Connected Realm"].routeHint, "account-bound items"),
	"without connected realm data Retail does not claim a parcel restriction")

do
	local ledger = { alts = {["stored-home"] = "Stored-Home"}, contacts = {peer = "Contact-Home"},
		recent = {"Recent-Home", "Roster-Realm"} }
	FluxMailDB = ledger
	ns.Flux.Client = {isRetail = true}
	ns.Flux.PlayerName.UsesRegionalUniqueNames = function() return false end
	GetCurrentRegion = function() return 3 end
	local store = ns.Flux.Inventory.Store
	store.GetCharacterFullName = function() return "Self-Home" end
	store.GetAllCharacters = function() return {"Self-Home", "Roster-Realm"} end
	store.GetCharacter = function(name)
		if name == "Roster-Realm" then
			return {details = {realm = "Realm", className = "MAGE", class = "Mage", faction = "alliance",
				race = "Human", raceFile = "Human", raceID = 1, guid = "Player-1234-ABCD1234"}}
		end
	end
	local exported = FluxUI_GetMailAlts()
	check(#exported == 2 and exported[1].name == "Roster-Realm" and exported[2].name == "Stored-Home",
		"public roster matches the sorted Alts source and excludes self, contacts and recent-only names")
	check(FluxMailDB == ledger and ledger.alts["roster-realm"] == nil and ledger.recent[2] == "Roster-Realm",
		"public roster reads discovery without writing mail history or the alt registry")
	local entry = exported[1]
	check(entry.source == "Alt" and entry.sameAccount and entry.key == "roster-realm"
		and entry.profileKey == "Roster-Realm" and entry.guid == "Player-1234-ABCD1234",
		"public roster carries owned character provenance and the existing profile identity")
	check(entry.address == "Roster-Realm" and entry.realm == "Realm" and entry.client == "retail"
		and entry.region == 3 and entry.faction == "Alliance" and entry.class == "MAGE"
		and entry.race == "Human" and entry.raceFile == "Human" and entry.raceID == 1 and entry.label:find("Mage", 1, true),
		"public roster preserves the native address and known route and class metadata")
	entry.address, entry.name, entry.label = "changed", "changed", "changed"
	local refreshed = FluxUI_GetMailAlts()
	check(refreshed[1].address == "Roster-Realm" and refreshed[1].name == "Roster-Realm",
		"public roster returns fresh rows instead of exposing stored character tables")
	local native = {}
	for _, recipient in ipairs(mail.GetRecipients(true)) do
		if recipient.source == "Alt" then native[#native + 1] = recipient end
	end
	check(#native == #refreshed and native[1].address == refreshed[1].address and native[2].address == refreshed[2].address,
		"public roster and grouped menu use the same live rows and address formatting")
	FluxMailDB = nil
	check(#FluxUI_GetMailAlts() == 1 and FluxMailDB == nil,
		"public roster works with inventory data before any mail saved variables exist")
	FluxMailDB = ledger
	ledger.ownedAlts = {["stored-home"] = true}
	store.UsesSyndicator = function() return true end
	local delegated = FluxUI_GetMailAlts()
	check(#delegated == 2 and delegated[1].sameAccount == false and delegated[2].sameAccount == true,
		"delegated-only rows stay visible without becoming sendable, while actual player observations establish ownership")
	check(delegated[1].ownershipDenied == false, "missing provider ownership is distinct from an explicit exclusion")
	store.GetCharacter = function(name)
		if name == "Roster-Realm" then return { details = { realm = "Realm" } } end
	end
	FluxUIInventoryDB = { Characters = {["Roster-Realm"] = {details = {faction = "Alliance", race = "Human"}}} }
	delegated = FluxUI_GetMailAlts()
	check(delegated[1].sameAccount == false and delegated[1].faction == "Alliance" and delegated[1].race == "Human",
		"exact native cached route metadata enriches a delegated row without changing its ownership")
	local knownDetails = FluxUIInventoryDB.Characters["Roster-Realm"].details
	knownDetails.sameAccount, knownDetails.selfFound = false, true
	local excluded = FluxUI_GetMailAlts()[1]
	check(excluded.ownershipDenied and excluded.selfFound, "the native cache can explicitly exclude a route")
	knownDetails.region, knownDetails.client, knownDetails.scopeVerified = 2, "classic", false
	delegated = FluxUI_GetMailAlts()
	check(delegated[1].region == 2 and delegated[1].client == "classic" and delegated[1].scopeVerified == false,
		"alt export retains client, region and verification evidence from a cached profile")
	store.UsesSyndicator = function() return false end
	FluxUIInventoryDB.SyndicatorSync = {data = {Characters = {["Roster-Realm"] = {}}}}
	local restored = FluxUI_GetMailAlts()
	check(restored[1].sameAccount == false and restored[1].faction == "Alliance" and restored[2].sameAccount,
		"disabling delegation does not turn restored third-party profiles into confirmed owned alts")
end
print("Flux mail contacts: " .. checks .. " checks passed")
