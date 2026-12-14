local frames, events, listeners, timers = {}, {}, {}, {}
local afterLogin = {}
local noop = function() end
local methods = {}
for _, key in ipairs({ "SetAllPoints", "SetMovable",
	"EnableMouse", "EnableMouseWheel", "SetPassThroughButtons", "RegisterEvent", "UnregisterEvent", "RegisterForDrag", "RegisterForClicks",
	"SetResizable", "SetResizeBounds",
	"SetNormalTexture", "SetHighlightTexture", "SetAutoFocus", "SetMaxLetters", "SetVertexColor",
	"SetColorTexture", "SetTexCoord", "SetJustifyH", "SetWordWrap", "SetMultiLine", "SetFontObject",
	"StopMovingOrSizing", "StartMoving", "StartSizing" }) do methods[key] = noop end
function methods:SetScript(event, callback) self.scripts[event] = callback end
function methods:SetHighlightTexture(texture, blend) self.highlight = {texture, blend} end
function methods:SetVertexColor(r, g, b) self.vertexColor = {r, g, b} end
function methods:GetScript(event) return self.scripts[event] end
methods.HookScript = methods.SetScript
function methods:Show()
	local wasShown = self.shown
	self.shown = true
	if not wasShown and self.scripts.OnShow then self.scripts.OnShow(self) end
end
function methods:Hide()
	self.shown = false
	if self.scripts.OnHide then self.scripts.OnHide(self) end
end
function methods:GetName() return self.name end
function methods:GetID() return self.index end
function methods:GetParent() return self.parent end
function methods:SetParent(parent) self.parent = parent end
function methods:IsShown() return self.shown end
function methods:IsVisible()
	return self.shown and (not self.parent or not self.parent.IsVisible or self.parent:IsVisible())
end
function methods:SetShown(shown) self.shown = shown end
function methods:SetPoint(...)
	self.anchor = {...}
	self.points[#self.points + 1] = self.anchor
end
function methods:ClearAllPoints() self.points, self.anchor = {}, nil end
function methods:GetNumPoints() return #self.points end
function methods:GetPoint(i)
	local point = self.points[i or 1]
	if not point then return end
	return point[1], point[2], point[3], point[4], point[5]
end
function methods:GetLeft() return self.left or 0 end
function methods:GetTop() return self.top or 0 end
function methods:GetBottom() return self.bottom end
function methods:SetAlpha(value) self.alpha = value end
function methods:GetAlpha() return self.alpha or 1 end
function methods:SetClampedToScreen(clamped) self.clamped = clamped end
function methods:SetFrameStrata(strata) self.strata = strata end
function methods:GetFrameStrata() return self.strata or "MEDIUM" end
function methods:SetFrameLevel(level) self.frameLevel = level end
function methods:GetFrameLevel() return self.frameLevel or 1 end
function methods:SetScale(scale) self.scale = scale end
function methods:GetScale() return self.scale or 1 end
function methods:SetClipsChildren(clips) self.clips = clips end
function methods:ClearFocus() self.focusCleared = true end
function methods:SetEnabled(enabled) self.enabled = enabled end
function methods:SetChecked(checked) self.checked = checked end
function methods:SetSize(w, h) self.width, self.height = w, h end
function methods:SetWidth(w) self.width = w end
function methods:SetHeight(h) self.height = h end
function methods:GetWidth() return self.width end
function methods:GetHeight() return self.height end
function methods:GetSize() return self.width, self.height end
function methods:SetText(text) self.text = text end
function methods:SetInstructions(text) self.instructions = text end
function methods:GetText() return self.text or "" end
function methods:GetFontString()
	if self.template ~= "UIPanelButtonTemplate" then return end
	return {GetStringWidth = function() return #self:GetText() * 7 end}
end
function methods:SetTexCoord(...) self.texCoord = {...} end
function methods:SetTexture(texture) self.texture = texture end
function methods:GetTexCoord() return (unpack or table.unpack)(self.texCoord or {0, 1, 0, 1}) end
function methods:CreateTexture() return CreateFrame("Texture", nil, self) end
function methods:CreateFontString(_, _, font) return CreateFrame("FontString", nil, self, font) end
function methods:SetTextColor(...) self.textColor = {...} end
function methods:FluxSetText(value) self.text = value end
function methods:FluxSetMenu(value)
	self.menu = value
	self.initialEntries = value()
end
function CreateFrame(kind, name, parent, template)
	local f = setmetatable({ kind = kind, name = name, parent = parent, template = template, scripts = {}, points = {}, shown = true },
		{ __index = methods })
	frames[#frames + 1] = f
	if name then _G[name] = f end
	return f
end
UIParent, SlashCmdList, UISpecialFrames = CreateFrame("Frame", nil), {}, {}
local function drain()
	while #timers > 0 do
		local batch = timers
		timers = {}
		for _, callback in ipairs(batch) do callback() end
	end
end

local items = {}
for index = 1, 12000 do items[index] = { itemID = index, name = "Item " .. index, quantity = 1, source = "bags" } end
local preferences, mailboxPreferences, scopes, characters = {}, {}, {}, {}
local owner = { version = 1,
	RegisterCategoryMetadataListener = function(key, callback) listeners[key] = callback end,
	GetViewPreferences = function(view) return view == "mailbox" and mailboxPreferences or preferences end,
	GetStorageTransferPlan = noop,
	ListCategories = function() return {} end,
	GetProviderPreference = function() return "builtin" end,
	GetStockStatusQuery = function(query) return query == "is:protected" and "protected" or nil end,
	Snapshot = function(_, changed)
		scopes[#scopes + 1] = changed or {}
		return {items = items, characters = characters, sources = {bags = true}}
	end,
	Query = function(snapshot, filters)
		local rows = {}
		for _, item in ipairs(snapshot.items) do
			if (filters.showSoulbound or not item.soulbound) and (not filters.category or filters.category == item.categoryID)
				and (not filters.query or item.name:find(filters.query, 1, true)) then
				rows[#rows + 1] = { item = item, quantity = item.quantity, stacks = { item } }
			end
		end
		return rows
	end,
}
local ns = {
	Flux = {
		AccountInventory = owner,
		Inventory = {Register = function(_, callback) listeners.inventory = callback end},
		Mail = {IsStorageMail = function(_, subject) return subject == "Flux managed parcel" end},
		MailStorage = { Close = noop, Open = noop },
		Events = { Register = function(event, callback)
			local previous = events[event]
			if previous then
				events[event] = function(...) previous(...); callback(...) end
			else
				events[event] = callback
			end
		end },
		Timer = { After = function(_, callback) timers[#timers + 1] = callback end },
		AfterLogin = function(callback) afterLogin[#afterLogin + 1] = callback end,
	},
	FluxBlizzardDropdown = { Create = function(parent, name) return CreateFrame("Dropdown", name, parent) end },
	MailStorageContext = { On = function(_, event, callback) listeners[event] = callback end },
}
local function Load(path) return assert(loadfile(path))("_FluxUI", ns) end
Load("Inventory/ItemWindow.lua")
Load("Inventory/AccountInventoryUI.lua")
local gearRefreshed
FluxRespec = {On = function(event, listener)
	assert(event == "GEAR_SET_LOCK_REFRESHED")
	gearRefreshed = listener
end}
for _, login in ipairs(afterLogin) do login() end
characters[1] = {id = "banker", key = "Banker-World", name = "Banker", roles = {}}
characters[2] = {id = "overflow", key = "Overflow-OtherRealm", name = "Overflow", roles = {}}
assert(owner.Open())
local ui = FluxUIAccountInventory
assert(#ui.owner.initialEntries >= 1 and #ui.source.initialEntries >= 2
	and FluxUIAccountInventoryOptions.initialEntries[1].text == "Show soulbound items",
	"eager menu setup has a snapshot, source options and the filter")
local itemButtons = 0
for _, f in ipairs(frames) do
	if f.parent == ui and f.icon then
		itemButtons = itemButtons + 1
		assert(f.border.texture == "Interface\\Common\\WhiteIconFrame"
			and f.highlight[1] == "Interface\\Buttons\\ButtonHilight-Square" and f.highlight[2] == "ADD")
	end
end
assert(itemButtons == 72, "the viewer uses a fixed frame pool for 12,000 rows")
assert(ui.nextPage:IsShown() and ui.nextPage.enabled and not ui.previousPage.enabled)
ui.nextPage.scripts.OnClick()
assert(ui.previousPage.enabled and ui.nextPage.enabled, "the bag viewer pages forward through the shared grid")
ui.previousPage.scripts.OnClick()
assert(not ui.previousPage.enabled)
local count = #frames
ui.scripts.OnMouseWheel(ui, -8)
ui.search:SetText("Item 9999")
ui.search.scripts.OnTextChanged(ui.search)
assert(#frames == count and ui.status:GetText() == "1 item entries")
assert(not ui.nextPage:IsShown() and not ui.previousPage:IsShown(), "a single result needs no paging controls")
do
	local tile, tooltipOwner, tooltipText, tooltipLink, tooltipID, visible
	for _, candidate in ipairs(frames) do
		if candidate.parent == ui and candidate.group then tile = candidate; break end
	end
	assert(tile and tile.group.item == items[9999])
	GameTooltip = {
		SetOwner = function(_, owner) tooltipOwner = owner end,
		SetText = function(_, name) tooltipText = name end,
		SetHyperlink = function(_, link) tooltipLink = link end,
		Show = function() visible = true end,
		IsOwned = function(_, owner) return tooltipOwner == owner end,
		Hide = function() visible = false end,
	}
	local previousLink = tile.group.item.link
	tile.group.item.link = nil
	tile.scripts.OnEnter(tile)
	assert(tooltipOwner == tile and tooltipText == "Item 9999" and visible, "unlinked items display their name")
	tile.scripts.OnLeave(tile)
	assert(not visible)
	GameTooltip.SetItemByID = function(_, id) tooltipID = id end
	tooltipText = nil
	tile.scripts.OnEnter(tile)
	assert(tooltipID == 9999 and not tooltipText and visible, "unlinked items use the native item-ID tooltip")
	tile.scripts.OnLeave(tile)
	tile.group.item.link, tooltipText = "item:9999", nil
	tile.scripts.OnEnter(tile)
	assert(tooltipLink == "item:9999" and not tooltipText and visible, "linked items use the unadorned standard tooltip")
	tile.scripts.OnLeave(tile)
	tile.group.item.link, GameTooltip = previousLink, nil
	characters[1], characters[2] = nil, nil
end
listeners.inventory({regions = {bags = true}})
listeners.inventory({regions = {bank = true}})
assert(#timers == 1, "inventory events coalesce")
drain()
assert(scopes[2].bags and scopes[2].bank and #frames == count)
gearRefreshed()
assert(#timers == 0, "an ordinary text search does not react to gear lock refreshes")
ui.search:SetText("is:protected")
ui.search.scripts.OnTextChanged(ui.search)
gearRefreshed()
gearRefreshed()
assert(#timers == 1, "an open protected search coalesces gear lock refreshes")
drain()
assert(#scopes == 2, "refreshing protection filters the existing inventory snapshot")
ui.search:SetText("Item 9999")
ui.search.scripts.OnTextChanged(ui.search)
FluxRespec = nil
local menu, popup, reviewed, accepted, staged = {}
local mailShown = false
SendMailFrame = { IsShown = function() return mailShown end }
MenuUtil = {CreateContextMenu = function(_, build)
	build(nil, {CreateButton = function(_, text, click) menu[text] = click end})
end}
StaticPopupDialogs = {}
function StaticPopup_Show(key, body, _, data) popup = {key = key, data = data, body = body} end
ns.Flux.Print = noop
items[9999].quantity = 5
owner.PreviewStorageTransfer = function(stacks, quantity)
	assert(stacks[1] == items[9999])
	if not quantity then return end
	assert(quantity == 2)
	reviewed = {quantity = 2, recipient = "Banker", reason = "herbs", covered = 0,
		stacks = {{quantity = 2, link = "|Hitem:9999|h[Test item]|h"}}}
	return {quantity = 2, parcels = {reviewed}, excluded = 0, covered = 0}
end
owner.GetStorageTransferPlan = function() return accepted, 1 end
owner.GetStorageTransferCapacityText = function(plan, index)
	assert(plan.parcels[index] == reviewed)
	return "Collecting this batch may need 1 bag slot. Free slots unknown."
end
owner.BeginStorageTransfer = function(plan) accepted = plan; return true end
owner.StageNextStorageParcel = function(plan, index)
	assert(plan == accepted and index == 1 and plan.parcels[index] == reviewed)
	staged = true
	return 1
end
ui.search.scripts.OnTextChanged(ui.search)
for _, f in ipairs(frames) do
	if f.parent == ui and f.group then
		f.scripts.OnClick(f, "RightButton")
		break
	end
end
do
	local item, priorCosts, priorDetails = items[9999], owner.GetObservedCostSummary, owner.GetItemDetails
	item.identity, item.character, item.source = "item:9999", "Farmer-World", "bags"
	owner.GetItemDetails = function(_, group)
		assert(group.item == item)
		return {reservedMin = 1, reservedMax = 2, availableMin = 3, availableMax = 4,
			useful = true, gearProtected = 1}
	end
	owner.GetObservedCostSummary = function(group)
		assert(group.item == item)
		return {known = 2, unknown = 3, unitCopper = 0}
	end
	assert(menu["Item details"])()
	assert(popup.key == "FLUXUI_ACCOUNT_ITEM_DETAILS" and popup.body:find("Reserved supply · 1–2", 1, true)
		and popup.body:find("Unreserved observed supply · 3–4", 1, true)
		and popup.body:find("Farmer-World · Bags · 5", 1, true)
		and popup.body:find("Protected gear set (1)", 1, true)
		and popup.body:find("2 priced · 3 unknown", 1, true), "opening details shows stock facts and cost coverage")
	item.identity, item.character = nil, nil
	owner.GetObservedCostSummary, owner.GetItemDetails = priorCosts, priorDetails
end
assert(menu["Preview transfer by quantity"])()
assert(StaticPopupDialogs[popup.key].hasEditBox)
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "2" end}}, popup.data)
assert(reviewed and not staged)
assert(popup.key == "FLUXUI_STORAGE_TRANSFER" and popup.body:find("Test item", 1, true)
	and popup.body:find("Collecting this batch may need 1 bag slot.", 1, true)
	and popup.body:find("Postage will be available in Send Mail.", 1, true),
	"the transfer confirmation includes the upcoming stacks and postage availability")
StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
assert(accepted and not staged, "approval keeps the plan while Send Mail is closed")
owner.GetStorageTransferCapacityText = nil

local category = { name = "Herbs", priority = 5, include = { {subclass = 9} }, exclude = {}, destinations = {} }
owner.GetCategorySettings = function(id) assert(id == "herbs"); return category end
owner.SetCategory = function(id, settings)
	assert(id == "herbs" and settings == category)
	listeners["account-inventory"]()
	return true
end
owner.ListCategories = function() return {{id = "herbs", name = category.name}} end
owner.GetItemDestination = noop
local function menuEntry(entries, label)
	for _, entry in ipairs(entries) do if entry.text == label then return entry end end
	error("Missing menu option " .. label)
end
local options = FluxUIAccountInventoryOptions
do
	items[9999].soulbound = true
	assert(owner.Open({query = "Item 9999"}))
	assert(ui.status:GetText() == "No matching observations")
	local toggle = menuEntry(options.menu(), "Show soulbound items")
	assert(not toggle.checked())
	toggle.func()
	assert(toggle.checked() and preferences.showSoulbound and ui.status:GetText() == "1 item entries")
	ui:Hide()
	assert(#ui.owner.menu() == 1 and #ui.source.menu() == 1 and #options.menu() == 0,
		"menu refresh after the window releases its snapshot is safe")
	assert(owner.Open() and toggle.checked() and ui.status:GetText() == "1 item entries")
	toggle.func()
	assert(not toggle.checked() and ui.status:GetText() == "No matching observations")
	items[9999].soulbound = nil
	assert(owner.Open({query = "Item 9999"}))
end
do
	local row = {id = "profile", key = "Player-World", name = "Player", realm = "World", faction = "Alliance",
		class = "Mage", money = 0, lastObserved = 1760000000, roles = {banker = true, hidden = true},
		priority = 8, group = "Storage"}
	characters[1], preferences.owner = row, row.id
	owner.GetCharacterSpace = function() return 0, nil end
	owner.GetCharacterDetails = function(selected)
		assert(selected == row)
		return {categories = {"Herbs"}, professions = {{name = "Alchemy", rank = 280, maximum = 300}},
			bags = 0, level = 60, class = row.class}
	end
	local oldDate = date
	date = function(_, at) assert(at == row.lastObserved); return "2025-10-09 08:53" end
	assert(owner.Open())
	menuEntry(options.menu(), "Character details").func()
	assert(popup.key == "FLUXUI_CHARACTER_DETAILS" and not StaticPopupDialogs[popup.key].hasEditBox)
	for _, line in ipairs({"Name · Player", "Realm · World", "Class · Mage", "Faction · Alliance", "Level · 60",
		"Observed professions · Alchemy (280 / 300)", "Gold · 0", "Free bag slots · 0",
		"Last observed · 2025-10-09 08:53", "Free bank slots · Unknown", "Roles · General banker",
		"Assigned storage categories · Herbs", "Priority · 8", "Visibility · Hidden"}) do
		assert(popup.body:find(line, 1, true), line)
	end
	ns.Flux.Inventory.Store = {SupportsCharacterRemoval = function() return true end}
	local keep, removals = true, 0
	owner.RemoveObservedCharacter = function(expected)
		assert(expected == row)
		if keep then return false, "transfer" end
		removals = removals + 1
		characters[1] = nil
		return true
	end
	local oldPrint, notice = ns.Flux.Print
	ns.Flux.Print = function(message) notice = message end
	menuEntry(options.menu(), "Delete cached character").func()
	assert(removals == 0 and popup.body:find("Player%-World"))
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(removals == 0 and notice:find("unfinished", 1, true) and preferences.owner == row.id)
	keep = false
	menuEntry(options.menu(), "Delete cached character").func()
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(removals == 1 and not preferences.owner)
	ns.Flux.Print, ns.Flux.Inventory.Store = oldPrint, nil
	date, characters[1], preferences.owner = oldDate, nil, nil
	assert(owner.Open())
end
mailShown = true
menuEntry(options.menu(), "Review storage parcel 1 of 1").func()
StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
assert(staged)
menuEntry(options.menu(), "Storage categories").submenu[1].func()
menuEntry(menuEntry(options.menu(), "Exclude").submenu, "Name contains").func()
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "  Black Lotus  " end}}, popup.data)
assert(category.exclude[1].name == "black lotus")
menuEntry(options.menu(), "Remove exclusion").submenu[1].func()
assert(#category.exclude == 0)
menuEntry(options.menu(), "Edit priority (5)").func()
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "12" end}}, popup.data)
assert(category.priority == 12)

do
	items[9999].reagentType, items[9999].subclassName = "7:9", "Herb"
	items[9999].professions = {[171] = "Alchemy", [197] = "Tailoring"}
	local function selectItem()
		assert(owner.Open({query = "Item 9999"}))
		for _, f in ipairs(frames) do
			if f.parent == ui and f.group then
				f.scripts.OnClick(f, "RightButton")
				return
			end
		end
		error("Expected the filtered item in the inventory pool")
	end
	selectItem()
	menuEntry(menuEntry(options.menu(), "Include").submenu, "Profession Alchemy").func()
	assert(category.include[#category.include].profession == 171)
	selectItem()
	menuEntry(menuEntry(options.menu(), "Exclude").submenu, "Reagent type Herb").func()
	assert(category.exclude[#category.exclude].reagentType == "7:9")
	drain()
	local before = #scopes
	listeners["account-inventory"]()
	listeners["account-inventory"]()
	drain()
	assert(#scopes == before + 1, "catalog changes share the existing inventory refresh debounce")

	items[9999].categoryID, items[9999].category = "herbs", "Herbs"
	assert(owner.Open({query = "Item 999"}))
	menuEntry(menuEntry(options.menu(), "Storage category").submenu, "Herbs").func()
	assert(preferences.category == "herbs" and ui.status:GetText():find("1 item entries", 1, true))
	menuEntry(menuEntry(options.menu(), "Storage category").submenu, "Clear filter").func()
	assert(preferences.category == nil)
end

characters[1] = {id = "Current", name = "Current", current = true, roles = {}}
local previewedRows
owner.PreviewStorageTransfer = function(stacks)
	if #stacks > 1 then previewedRows = stacks end
end
accepted = nil
for _, id in ipairs({9999, 9998}) do
	local item = items[id]
	item.owner, item.container, item.slot, item.identity = "Current", 0, id - 9997, "item:" .. id
	assert(owner.Open({query = "Item " .. id}))
	for _, f in ipairs(frames) do
		if f.parent == ui and f.group then
			f.scripts.OnClick(f, "RightButton")
			break
		end
	end
	assert(menu["Select carried stacks for transfer"])()
end
assert(ui.status:GetText():find("2 stacks selected for transfer", 1, true))
menuEntry(options.menu(), "Preview selected stacks (2)").func()
assert(previewedRows[1] == items[9998] and previewedRows[2] == items[9999])
menuEntry(options.menu(), "Clear transfer selection").func()
assert(not ui.status:GetText():find("selected for transfer", 1, true))

local carried, costRevision, manualCalls, notice = 5, 1, 0, nil
function owner.GetCarriedCostQuantity(item) assert(item == "item:9998"); return carried end
ns.Flux.Print = function(message) notice = message end
ns.Flux.AcquisitionCosts = {
	GetManualBasis = function(item, physical)
		assert(item == "item:9998" and physical == carried)
		return {owner = "Current", revision = costRevision, assignable = 5,
			correctable = {{id = "prior", identity = item, quantity = 2, copper = 13, at = 1760000000}}}
	end,
	GetRevision = function() return costRevision end,
	GetCurrentOwner = function() return "Current" end,
	NewTransactionID = function() return "manual:" .. costRevision end,
	AssignManualCost = function(receipt, physical)
		assert(receipt.quantity == 2 and receipt.copper == 0 and physical == 5)
		manualCalls, costRevision = manualCalls + 1, costRevision + 1
		return true
	end,
	CorrectAcquisition = function(receipt)
		assert(receipt.acquisitionID == "prior" and receipt.quantity == 2 and receipt.copper == 15)
		manualCalls = manualCalls + 1
		return true
	end,
}
GetServerTime = function() return 1760000000 end
assert(menu["Enter acquisition cost"])()
assert(StaticPopupDialogs[popup.key].hasEditBox and popup.body:find("Up to 5", 1, true))
carried = 4
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "2, 0" end}}, popup.data)
assert(manualCalls == 0 and notice:find("changed", 1, true))
carried = 5
menu["Enter acquisition cost"]()
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "2, 0" end}}, popup.data)
assert(manualCalls == 1 and notice:find("recorded", 1, true))
assert(menu["Correct recorded cost"])()
assert(popup.data.initial == "1, 13")
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "1, 15" end}}, popup.data)
assert(manualCalls == 2)

do
	local costs, actions = ns.Flux.AcquisitionCosts, owner.actions or {}
	owner.actions = actions
	local invoice = {name = "Legacy Ore", quantity = 3, payoutCopper = 3900}
	local open, writes = true, 0
	actions.GetOpenLegacyInvoice = function() return open and invoice or nil end
	actions.RecheckLegacyInvoice = function(reviewed) return open and reviewed == invoice and invoice or nil end
	costs.GetLegacySaleCandidates = function(reviewed)
		assert(reviewed == invoice)
		return {{identity = "item:600000:0:1", link = "|Hitem:600000:0:1|h[Legacy Ore]|h", quantity = 2},
			{identity = "item:600000:0:2", quantity = 3}}
	end
	costs.RecordLegacySale = function(current, reviewed)
		assert(current == invoice and reviewed.owner == "Current" and reviewed.identity == "item:600000:0:1"
			and reviewed.quantity == 2 and reviewed.revision == costRevision)
		writes = writes + 1
		return true
	end
	local function choose()
		local entry = menuEntry(options.menu(), "Attribute open auction sale").submenu[1]
		assert(entry.text:find("item:600000:0:1", 1, true))
		entry.func()
		assert(popup.body:find("Invoice quantity 3", 1, true) and not StaticPopupDialogs[popup.key].hasEditBox)
	end
	choose()
	assert(writes == 0, "building the review must never spend a lot")
	open = false
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(writes == 0 and notice:find("changed", 1, true))
	open = true
	choose()
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(writes == 1 and notice:find("attributed", 1, true))
	costs.GetLegacySaleCandidates, costs.RecordLegacySale = nil, nil
	actions.GetOpenLegacyInvoice, actions.RecheckLegacyInvoice = nil, nil
end

MailFrame = CreateFrame("Frame", "MailFrame")
MailFrame:SetSize(338, 458)
do
	local baseHook = hooksecurefunc
	function hooksecurefunc(target, method, callback)
		if target ~= MailFrame then
			if baseHook then return baseHook(target, method, callback) end
			return
		end
		local original = target[method]
		target[method] = function(...)
			original(...)
			callback(...)
		end
	end
end
MailFrameTab1 = CreateFrame("Button", nil, MailFrame)
MailFrameTab2 = CreateFrame("Button", nil, MailFrame)
local panelWidth, panelPositions = 338, 0
function MailFrame:GetAttribute(key) return key == "UIPanelLayout-width" and panelWidth or nil end
function SetUIPanelAttribute(frame, key, width)
	assert(frame == MailFrame and key == "width")
	panelWidth = width
end
function UpdateUIPanelPositions(frame)
	assert(frame == MailFrame)
	panelPositions = panelPositions + 1
end
InboxFrame = CreateFrame("Frame", nil, MailFrame)
InboxFrame:SetAlpha(0.9)
InboxFrame:SetSize(338, 458)
InboxFrame:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", 0, 0)
InboxFrame:SetPoint("BOTTOMRIGHT", MailFrame, "BOTTOMRIGHT", 0, 0)
SendMailFrame = CreateFrame("Frame", nil, MailFrame)
SendMailFrame:SetSize(334, 454)
SendMailFrame:SetPoint("TOPLEFT", MailFrame, "TOPLEFT", 2, -2)
SendMailFrame:SetPoint("BOTTOMRIGHT", MailFrame, "BOTTOMRIGHT", -2, 2)
SendMailFrame.bottom = 100
SendMailFrame:Hide()
SendMailNameEditBox = CreateFrame("EditBox", nil, SendMailFrame)
SendMailNameEditBox:SetPoint("TOPLEFT", SendMailFrame, "TOPLEFT", 90, -30)
SendMailNameEditBox.top = -30
SendMailMailButton = CreateFrame("Button", "SendMailMailButton", SendMailFrame, "UIPanelButtonTemplate")
SendMailMailButton:SetText("Send")
SendMailMailButton:SetAlpha(0.85)
SendMailCostMoneyFrame = CreateFrame("Frame", nil, SendMailFrame)
SendMailCostMoneyFrame:SetPoint("TOPRIGHT", SendMailFrame, "TOPRIGHT", -4, -34)
SendMailScrollFrame = CreateFrame("ScrollFrame", nil, SendMailFrame)
SendMailScrollFrame.top = 500
SendMailScrollFrame:SetHeight(248)
SendMailScrollChildFrame = CreateFrame("Frame", nil, SendMailScrollFrame)
SendMailScrollChildFrame:SetHeight(248)
SendMailHorizontalBarLeft = SendMailFrame:CreateTexture()
SendMailHorizontalBarLeft:SetPoint("TOPLEFT", SendMailFrame, "TOPLEFT", 2, -337)
SendMailHorizontalBarLeft2 = SendMailFrame:CreateTexture()
SendStationeryBackgroundLeft = SendMailScrollFrame:CreateTexture()
SendStationeryBackgroundRight = SendMailScrollFrame:CreateTexture()
SendStationeryBackgroundLeft:SetHeight(256)
SendStationeryBackgroundRight:SetHeight(255)
SendStationeryBackgroundRight:SetTexCoord(0.125, 0.875, 0.125, 0.875)
local nativeSendUpdates
function SendMailFrame_Update()
	if nativeSendUpdates then
		assert(MailFrame:GetWidth() == 338 and SendMailFrame.points[2][3] == "BOTTOMRIGHT")
		nativeSendUpdates = nativeSendUpdates + 1
	end
end
for index = 1, 12 do
	local slot = CreateFrame("Button", "SendMailAttachment" .. index, SendMailFrame)
	slot.index = index
	slot:SetPoint("TOPLEFT", 12, -252)
end
OpenMailFrame = CreateFrame("Frame", nil, UIParent)
OpenMailFrame:SetSize(338, 458)
OpenMailFrame:SetPoint("TOPLEFT", MailFrame, "TOPRIGHT", 46, 0)
OpenMailFrame.activeAttachmentButtons = {}
OpenMailScrollFrame = CreateFrame("ScrollFrame", nil, OpenMailFrame)
OpenMailScrollFrame:SetSize(296, 257)
OpenMailScrollFrame:SetPoint("TOPLEFT", OpenMailFrame, "TOPLEFT", 10, -83)
OpenMailScrollChildFrame = CreateFrame("Frame", nil, OpenMailScrollFrame)
OpenMailScrollChildFrame:SetSize(296, 255)
OpenMailBodyText = CreateFrame("SimpleHTML", nil, OpenMailScrollChildFrame)
OpenMailBodyText:SetWidth(276)
OpenMailFrame:Hide()
function OpenMailFrame:Update() self.updated = true end
function ShowUIPanel(frame) frame:Show() end
function HideUIPanel(frame) frame:Hide() end
function MailFrameTab_OnClick(_, tab)
	if tab == 2 then
		InboxFrame:Hide()
		SendMailFrame:Show()
	else
		SendMailFrame:Hide()
		InboxFrame:Show()
	end
end
local messages = {
	{ sender = "Friend", subject = "Some cloth", link = "|Hitem:1:0:1|h[Cloth]|h", cod = 100, quantity = 2, read = false },
	{ sender = "Friend", subject = "Flux managed parcel", link = "|Hitem:1:0:1|h[Cloth]|h", cod = 0, quantity = 2 },
	{ sender = "Auction", subject = "Sale", money = 250, cod = 0, read = true },
	{ sender = "Friend", subject = "A letter", read = true },
}
local headers, links, storageLinks, itemReads, overflow = 0, 0, 0, 0, 1
function GetInboxNumItems() return #messages, #messages + overflow end
function GetInboxHeaderInfo(index)
	headers = headers + 1
	local m = messages[index]
	if m then return nil, nil, m.sender, m.subject, m.money, m.cod, m.days or 5, m.link and 1 or 0, m.read,
		false, nil, nil, false end
end
function GetInboxItem(index, slot)
	itemReads = itemReads + 1
	local m = messages[index]
	if m and slot == (m.slot or 1) and m.link then return "Cloth", 1, 134400, m.quantity, 1 end
	if m and slot == 3 and m.otherLink then return "Thread", 2, 135000, 1, 1 end
end
function GetInboxItemLink(index, slot)
	links = links + 1
	if messages[index] and messages[index].subject == "Flux managed parcel" then storageLinks = storageLinks + 1 end
	local m = messages[index]
	if m and slot == (m.slot or 1) then return m.link end
	if m and slot == 3 then return m.otherLink end
end
function TakeInboxItem() error("retrieval must stay in the native envelope") end
function TakeInboxMoney() error("money retrieval must stay in the native envelope") end
ns.Flux.Mail.GetMailType = function(subject) return subject == "Sale" and "AHSuccess" end
local openedAll = 0
ns.Flux.Mail.IsOpenAllAvailable = function() return true end
ns.Flux.Mail.OpenAll = function() openedAll = openedAll + 1 end
local native
ns.Flux.Mail.GetSetting = function() return native end
ns.Flux.Mail.SetSetting = function(group, key, value)
	assert(group == "InboxView" and key == "UseNative")
	native = value
end
Load("Mail/Inbox.lua")
Load("Mail/AttachmentBrowser.lua")
local hasCurrentStorage = true
ns.Flux.MailStorage.HasCurrentContents = function() return hasCurrentStorage end
do
	local oldEnum = Enum
	Enum = {PlayerInteractionType = {MailInfo = 17}}
	events.PLAYER_INTERACTION_MANAGER_FRAME_SHOW(nil, 18)
	assert(not FluxUIAttachmentBrowser, "unrelated interaction leaves the mailbox alone")
	events.PLAYER_INTERACTION_MANAGER_FRAME_SHOW(nil, 17)
	Enum = oldEnum
end
drain()
local mail = FluxUIAttachmentBrowser
assert(mail and mail:IsShown() and mail.parent == MailFrame and not mail.template and not mail.CloseButton
	and mail.points[1][3] == "TOPLEFT" and mail.points[1][4] == 340 and InboxFrame:GetAlpha() == 0.9
	and MailFrame:GetWidth() == 630 and MailFrame:GetHeight() == 512, "the native Inbox shares Send Mail's compact frame size")
assert(mail.divider:GetWidth() == 4 and mail.divider:GetParent() == mail, "the sidebar divider belongs to the expanded presentation")
assert(MailFrameTab1:IsShown() and MailFrameTab2:IsShown() and mail.pages.storage:IsShown(),
	"Blizzard owns both bottom tabs and storage opens on the side")
hasCurrentStorage = false
listeners.MAIL_STORAGE_CHANGED()
local mailboxUI = assert(FluxUIMailboxAccountInventory)
assert(mail.pages.inventory:IsShown() and mailboxUI.search.instructions == (SEARCH or "Search")
	and not mail.pages.storage:IsShown() and not mail.tabs.storage:IsShown() and not mail.tabs.storage.enabled,
	"an empty current Mail Storage defaults to the labeled Account Inventory page")
hasCurrentStorage = true
listeners.MAIL_STORAGE_CHANGED()
assert(mail.pages.storage:IsShown() and not mail.pages.inventory:IsShown() and mail.tabs.storage:IsShown(),
	"verified storage contents select Mail Storage on the default Inbox sidebar")
assert(SendMailAttachment1:GetAlpha() == 0)
assert(SendMailFrame:GetWidth() == 334 and SendMailFrame.points[2][3] == "TOPLEFT"
	and SendMailFrame.points[2][5] == -486,
	"the native composer keeps its width and moves its bottom-anchored controls down")
assert(panelWidth == 630 and panelPositions == 1, "the native panel manager reserves the expanded width")
assert(not mail.openAll:IsShown() and headers == 0, "the native Inbox keeps its controls and avoids a second scan")
local launcher
for _, f in ipairs(frames) do
	if f.parent == MailFrame and f.text == "Back to Flux Mail" then launcher = f; break end
end
assert(launcher and not launcher:IsShown() and launcher.anchor[2] == MailFrame
	and launcher.anchor[3] == "TOPRIGHT" and launcher.anchor[4] > 0
	and launcher.clamped and launcher.strata == "DIALOG" and launcher:GetFrameLevel() > MailFrame:GetFrameLevel(),
	"return control sits beside the native frame above its controls")
local nativeButton = mail.nativeToggle
assert(nativeButton and nativeButton:IsShown() and nativeButton:GetParent() == MailFrame
	and nativeButton:GetWidth() >= 94 and mail.nav:GetWidth() <= 292
	and mail.tabs.storage:GetWidth() >= 94 and mail.tabs.inventory:GetWidth() >= 78 and mail.tabs.send:GetWidth() >= 70,
	"the title houses the mode switch and the footer gives every label space")
for _, tab in ipairs({mail.tabs.storage, mail.tabs.inventory, mail.tabs.send, nativeButton}) do
	assert(tab:GetWidth() >= tab:GetFontString():GetStringWidth() + 22)
end
MailFrame:SetSize(629.75, 511.75)
panelWidth = 629
nativeButton.scripts.OnClick()
assert(native and launcher:IsShown() and not mail:IsShown() and panelWidth == 338 and MailFrame:GetWidth() == 338
	and MailFrame:GetHeight() == 458 and InboxFrame:GetAlpha() == 0.9 and SendMailFrame.points[2][3] == "BOTTOMRIGHT")
assert(not nativeButton:IsShown() and not mail.nav:IsShown(), "Native Mail hides all Flux navigation except Back to Flux Mail")
assert(MailFrameTab1:IsShown() and MailFrameTab2:IsShown(), "Native Mail restores the original tabs")
assert(SendMailAttachment1:GetAlpha() == 1, "Native Mail restores the stock attachment strip")
assert(SendMailNameEditBox.anchor[2] == SendMailFrame and SendMailNameEditBox.anchor[4] == 90
	and SendMailCostMoneyFrame.anchor[3] == "TOPRIGHT", "Native Mail restores the stock header anchors")
events.MAIL_CLOSED()
assert(not launcher:IsShown())
events.MAIL_SHOW()
drain()
assert(launcher:IsShown() and not mail:IsShown(), "the native preference survives reopening the mailbox")
MailFrameTab_OnClick(nil, 2)
launcher.scripts.OnClick()
drain()
assert(not native and not launcher:IsShown() and mail:IsShown() and SendMailFrame:IsShown()
	and mail.pages.send:IsShown() and not SendMailNameEditBox.focusCleared and panelWidth == 630 and MailFrame:GetHeight() == 512
	and mail.points[1][3] == "TOPLEFT" and mail.points[1][4] == 340 and not mail.headerShield:IsShown(),
	"expanding native Send keeps its visible composer and keyboard focus")
assert(SendMailNameEditBox.anchor[2] == MailFrame and SendMailNameEditBox.anchor[3] == "TOPLEFT"
	and SendMailNameEditBox.anchor[4] == 86 and SendMailCostMoneyFrame.anchor[2] == MailFrame
	and SendMailCostMoneyFrame.anchor[3] == "TOPLEFT" and SendMailCostMoneyFrame.anchor[4] == 328,
	"the recipient, subject and postage stay in the native half of the compose header")
assert(SendMailScrollFrame:GetHeight() == 211 and SendMailScrollChildFrame:GetHeight() == 211
	and SendMailHorizontalBarLeft2.anchor[5] == 192 and SendMailHorizontalBarLeft.anchor[5] == 93,
	"the stationery and dividers reserve two rows of attachment space in an empty draft")
nativeButton.scripts.OnClick()
nativeSendUpdates = 0
drain()
assert(SendMailScrollFrame:GetHeight() == 248 and SendMailHorizontalBarLeft.anchor[5] == -337
	and SendMailHorizontalBarLeft2:GetNumPoints() == 0
	and SendStationeryBackgroundLeft:GetHeight() == 256 and SendStationeryBackgroundRight:GetHeight() == 255
	and select(1, SendStationeryBackgroundRight:GetTexCoord()) == 0.125,
	"switching to Native Mail restores exact stationery geometry and divider anchors")
assert(nativeSendUpdates == 1, "Blizzard refreshes attachment spacing after the native width and anchors return")
launcher.scripts.OnClick()
drain()
assert(SendMailScrollFrame:GetHeight() == 211 and SendMailFrame:IsShown() and mail.pages.send:IsShown(),
	"repeated switching keeps native Send selected and reserves both attachment rows again")
nativeButton.scripts.OnClick()
MailFrameTab_OnClick(nil, 1)
launcher.scripts.OnClick()
drain()
assert(InboxFrame:IsShown() and not mail.pages.send:IsShown() and MailFrame:GetWidth() == 630,
	"returning to Flux after switching tabs in Native Mail follows the visible Inbox")
MailFrameTab_OnClick(nil, 1)
drain()
assert(MailFrame:GetWidth() == 630 and MailFrame:GetHeight() == 512, "switching tabs keeps the expanded dimensions")
nativeButton.scripts.OnClick()
OpenMailFrame:Show()
assert(launcher:IsShown())
launcher.scripts.OnClick()
drain()
assert(not native and OpenMailFrame:IsShown() and not launcher:IsShown() and mail:IsShown()
	and InboxFrame:IsShown() and not mail.pages.inventory:IsShown() and not mail.pages.storage:IsShown()
	and OpenMailFrame:GetParent() == MailFrame and OpenMailFrame.anchor[3] == "TOPLEFT"
	and OpenMailFrame:GetAlpha() == 0 and mail.reader:IsShown()
	and OpenMailScrollFrame:GetParent() == mail.reader.body and mail.reader.body.clips
	and OpenMailBodyText:GetWidth() == 276 and 316 * OpenMailScrollFrame:GetScale() <= 248
	and mail.reader.body.points[2][2] == mail.reader.tray,
	"the custom reader fits and clips the complete native body without narrowing invoice columns")
nativeButton.scripts.OnClick()
assert(native and OpenMailFrame:IsShown() and OpenMailFrame:GetParent() == UIParent
	and OpenMailFrame.anchor[3] == "TOPRIGHT" and OpenMailFrame.anchor[4] == 46 and OpenMailFrame:GetScale() == 1
	and OpenMailFrame:GetAlpha() == 1 and not mail.reader:IsShown()
	and OpenMailScrollFrame:GetParent() == OpenMailFrame and OpenMailScrollFrame:GetScale() == 1
	and OpenMailBodyText:GetWidth() == 276,
	"Native Mail restores the open message without closing it")
OpenMailFrame:Hide()
events.MAIL_CLOSED()
SlashCmdList.FLUXMAILVIEW()
assert(SLASH_FLUXMAILVIEW1 == "/fluxmail" and not native and not mail:IsShown(),
	"the slash command can restore the preference with the mailbox closed")
events.MAIL_SHOW()
drain()
assert(mail:IsShown() and not launcher:IsShown())
local inbox = ns.Flux.Mail.Inbox
assert(not mail.attachmentPage, "the native Inbox has no separate Attachments launcher")
SlashCmdList.FLUXMAILVIEW("attachments")
drain()
local count, linkCount = headers, links
local shared
inbox.Observe("fixture", function(snapshot) shared = snapshot end)
assert(inbox.GetSnapshot() == shared and #shared.envelopes == 4 and headers == count and links == linkCount,
	"another mailbox consumer reuses the same snapshot")
assert(mail.status:GetText() == "2 attachments · 4 of 5 messages loaded" and headers == count and storageLinks == 0,
	"the optional attachment browser shares the snapshot and skips storage")
local function choose(label)
	for _, entry in ipairs(FluxUIAttachmentKinds.menu()) do
		if entry.text == label then entry.func(); return end
	end
	error("Missing filter " .. label)
end
choose("Auction sale")
assert(mail.status:GetText() == "1 attachments · 4 of 5 messages loaded")
choose("Cash on delivery")
assert(mail.status:GetText() == "1 attachments · 4 of 5 messages loaded")
choose("All mail")
mail.tabs.grouped.scripts.OnClick()
assert(mail.status:GetText() == "2 item entries · 4 of 5 messages loaded")
mail.tabs.items.scripts.OnClick()
assert(headers == count)
local tile
for _, f in ipairs(frames) do
	if f.parent == mail and f.row and f.row.slot == 1 then tile = f; break end
end
assert(tile and tile.row.cod == 100)
local requested, reportProgress
ns.Flux.Mail.ProcessInboxSelection = function(snapshot, targets, progress)
	assert(snapshot == inbox.GetSnapshot())
	requested = targets
	reportProgress = progress
	progress("running", 0, 1)
	return true
end
tile.scripts.OnClick(tile, "RightButton")
assert(not mail.receive.take.enabled, "COD items cannot be marked in the sidebar")
local saleTile
for _, f in ipairs(frames) do
	if f.parent == mail and f.row and f.row.subject == "Sale" then saleTile = f; break end
end
assert(saleTile)
local saleEnvelope = saleTile.row.envelope
mail.receive.mark.scripts.OnClick()
assert(mail.receive.take.enabled)
mail.receive.mark.scripts.OnClick()
assert(not mail.receive.take.enabled, "marking a complete result a second time clears the eligible marks")
saleTile.scripts.OnClick(saleTile, "RightButton")
mail.receive.take.scripts.OnClick()
assert(requested[saleEnvelope][0] and mail.receive.pause:IsShown(), "the sidebar submits the marked money slot")
local unresolved = {subject = "Sale", sender = "Auction House", money = 250, completed = 1, total = 3}
ns.Flux.Mail.GetUnconfirmedInboxCollection = function() return unresolved end
ns.Flux.Mail.AcknowledgeInboxCollection = function(reviewed)
	assert(reviewed == unresolved)
	unresolved = nil
	return true
end
reportProgress("done", 1, 3)
assert(mail.receive.take:GetText() == "Review collection" and mail.receive.take.enabled)
mail.receive.take.scripts.OnClick()
assert(popup.data == unresolved and popup.body:find("250 copper", 1, true) and popup.body:find("1 / 3", 1, true)
	and popup.body:find("before inbox comparison was available", 1, true))
ns.Flux.Mail.ReviewInboxCollection = function(attempt)
	assert(attempt == unresolved)
	return "present"
end
mail.receive.take.scripts.OnClick()
assert(popup.data == unresolved and popup.body:find("still matches the contents", 1, true),
	"the popup gives the saved collection comparison before acknowledgement")
StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
assert(mail.receive.take:GetText() == "Collect marked" and not mail.receive.take.enabled)
messages[1].quantity = 3
tile.scripts.OnClick(tile)
assert(not OpenMailFrame.updated, "changed attachments cannot open the previously reviewed envelope")
drain()
tile.scripts.OnClick(tile)
assert(OpenMailFrame.updated and InboxFrame.openMailID == 1 and mail:IsShown()
	and OpenMailFrame:GetParent() == MailFrame and MailFrame:GetWidth() == 630)
local nativeAttachment = CreateFrame("Button", nil, OpenMailFrame)
nativeAttachment.index = 1
local openedAttachment
function nativeAttachment:Click(button) openedAttachment = button end
OpenMailFrame.activeAttachmentButtons = nil
events.MAIL_INBOX_UPDATE()
drain()
assert(OpenMailFrame:IsShown() and OpenMailFrame:GetParent() == UIParent and launcher:IsShown() and not mail:IsShown(),
	"the letter stays open in native layout while its native attachment controls are unavailable")
OpenMailFrame.activeAttachmentButtons = {nativeAttachment}
events.MAIL_INBOX_UPDATE()
drain()
assert(not native and InboxFrame.openMailID == 1 and OpenMailFrame:IsShown()
	and OpenMailFrame:GetParent() == MailFrame and mail.reader:IsShown() and not launcher:IsShown(),
	"the next native inbox update restores the embedded view of the same letter")
assert(mail.reader.subjectText:GetText() == "Some cloth" and mail.reader.senderText:GetText() == "From Friend"
	and mail.reader.summary:GetText():find("Cash on delivery", 1, true)
	and mail.reader.slots[1]:IsShown() and mail.reader.slots[1].count:GetText() == 3,
	"the custom reader shows the selected mail, attachment quantity and COD")
mail.reader.slots[1].scripts.OnClick(mail.reader.slots[1])
assert(openedAttachment == "LeftButton", "an attachment uses Blizzard's existing COD-capable button")
openedAttachment = nil
local selectedLink = messages[1].link
messages[1].link = "|Hitem:1:0:2|h[Different cloth]|h"
mail.reader.slots[1].scripts.OnClick(mail.reader.slots[1])
assert(openedAttachment == nil, "a changed attachment cannot dispatch a stale action")
messages[1].link = selectedLink
local trailingAttachment = CreateFrame("Button", nil, OpenMailFrame)
trailingAttachment.index = 3
function trailingAttachment:Click() openedAttachment = self:GetID() end
local uncachedAttachment = CreateFrame("Button", nil, OpenMailFrame)
uncachedAttachment.index = 7
messages[1].otherLink = "|Hitem:2|h[Thread]|h"
local uncachedPresent = true
function HasInboxItem(index, slot)
	local m = messages[index]
	return m and (slot == 1 and m.link ~= nil or slot == 3 and m.otherLink ~= nil or slot == 7 and uncachedPresent)
end
OpenMailFrame.activeAttachmentButtons = {nativeAttachment, trailingAttachment, uncachedAttachment}
events.MAIL_INBOX_UPDATE()
drain()
assert(mail.reader.slots[3]:IsShown() and mail.reader.slots[3].icon.texture == 134400,
	"a native slot with a real uncached item still gets a placeholder")
messages[1].link = nil
mail.reader.slots[1].scripts.OnClick(mail.reader.slots[1])
assert(openedAttachment == nil, "a collected item cannot dispatch even before the native tray refreshes")
events.MAIL_INBOX_UPDATE()
drain()
assert(mail.reader.slots[1].native == trailingAttachment and mail.reader.slots[1].icon.texture == 135000
	and mail.reader.slots[2].native == uncachedAttachment and not mail.reader.slots[3]:IsShown()
	and mail.reader.summary:GetText():find("Attachments (2)", 1, true),
	"collected slots disappear even when their Blizzard buttons remain in the active array")
mail.reader.slots[1].scripts.OnClick(mail.reader.slots[1])
assert(openedAttachment == 3, "a compacted tile still clicks the original native slot")
messages[1].otherLink, uncachedPresent = nil, false
HasInboxItem = nil
events.MAIL_INBOX_UPDATE()
drain()
assert(not mail.reader.slots[1]:IsShown() and not mail.reader.slots[1].native
	and mail.reader.tray:GetHeight() == 22 and mail.reader.summary:GetText():find("No attachments", 1, true),
	"collecting the last attachment clears the tray and its count")
messages[1].link = selectedLink
OpenMailFrame.activeAttachmentButtons = {nativeAttachment}
OpenMailFrame:Hide()
drain()
assert(OpenMailFrame:GetParent() == UIParent and OpenMailFrame:GetScale() == 1
	and OpenMailFrame.anchor[3] == "TOPRIGHT" and mail:IsShown(),
	"closing the reader restores its native anchors and returns the mailbox pane")
OpenMailFrame:Show()
mail.tabs.inventory.scripts.OnClick()
drain()
assert(not OpenMailFrame:IsShown() and mail.pages.inventory:IsShown(),
	"switching to Inventory closes the opened message and shows the chosen page")
OpenMailFrame.IsProtected = function() return true end
OpenMailFrame:Show()
assert(OpenMailFrame:GetParent() == UIParent and not mail:IsShown() and launcher:IsShown(),
	"a protected reader stays under the game's native presentation")
OpenMailFrame:Hide()
OpenMailFrame.IsProtected = nil
drain()
assert(mail:IsShown(), "the embedded view returns after the native envelope closes")
SlashCmdList.FLUXMAILVIEW("attachments")
drain()
events.MAIL_CLOSED()
assert(not inbox.GetSnapshot() and not inbox.Verify(shared, shared.envelopes[1], shared.envelopes[1].attachments[1]))
inbox.Observe("fixture", nil)
overflow = 0
messages = {
	{ sender = "Friend", subject = "Some cloth", link = "|Hitem:1:0:1|h[Cloth]|h", cod = 100, quantity = 2 },
	{ sender = "Other", subject = "More cloth", link = "|Hitem:1:0:1|h[Cloth]|h", quantity = 3, slot = 7 },
	{ sender = "Other", subject = "A variant", link = "|Hitem:1:0:2|h[Cloth]|h", quantity = 4 },
}
for index = 4, 60 do messages[index] = { sender = "Friend", subject = "A letter" } end
events.MAIL_SHOW()
table.remove(timers, 1)()
local nativeCalls = headers + links + itemReads
table.remove(timers, 1)()
assert(not inbox.GetSnapshot() and headers + links + itemReads - nativeCalls <= 24, "the scan yields between native reads")
events.MAIL_INBOX_UPDATE()
events.MAIL_INBOX_UPDATE()
drain()
assert(#inbox.GetSnapshot().envelopes == 60 and mail.status:GetText() == "3 attachments")
local old = inbox.GetSnapshot()
events.MAIL_INBOX_UPDATE()
assert(not inbox.Verify(old, old.envelopes[1], old.envelopes[1].attachments[1]),
	"an inbox event invalidates a reviewed attachment before the next scan can finish")
drain()
mail.tabs.grouped.scripts.OnClick()
assert(mail.status:GetText() == "2 item entries", "the other exact item variant keeps a separate cell")
local grouped
for _, f in ipairs(frames) do
	if f.parent == mail and f.row and f.row.groupKey and f.row.quantity == 5 then grouped = f; break end
end
assert(grouped and grouped.row.attachments == 2, "two mail envelopes contribute to the same exact variant")
grouped.scripts.OnClick(grouped)
assert(mail:IsShown() and mail.status:GetText() == "2 attachments", "selecting a group shows its physical attachments")
do
	local picked
	ns.Flux.Mail.ProcessInboxSelection = function(snapshot, targets)
		assert(snapshot == inbox.GetSnapshot())
		picked = targets
		return true
	end
	assert(mail.receive.take.enabled and mail.receive.take:GetText() == "Collect this item")
	mail.receive.take.scripts.OnClick()
	local envelopes = inbox.GetSnapshot().envelopes
	assert(picked[envelopes[2]][7] and not picked[envelopes[1]] and not picked[envelopes[3]],
		"direct exact-item collection skips COD and different variants")
end
local cloth = {id = "cloth", name = "Cloth"}
local categories = {cloth}
local learned, classifyCalls = false, 0
owner.ListCategories = function() return categories end
owner.GetCategorySettings = function(id) return categories[1] and id == cloth.id and cloth or nil end
owner.ClassifyItem = function(itemID, link)
	assert(itemID == 1 and link)
	classifyCalls = classifyCalls + 1
	if link == messages[1].link or learned then return "cloth" end
end
local function chooseCategory()
	for _, entry in ipairs(FluxUIAttachmentKinds.menu()) do
		if entry.submenuId == "attachment-category" then entry.submenu[1].func(); return end
	end
	error("Missing attachment category menu")
end
local readsBeforeFilter = headers + links + itemReads
chooseCategory()
assert(classifyCalls == 2 and mail.status:GetText() == "2 attachments",
	"category views classify each exact variant once using the existing inbox snapshot")
mail.receive.mark.scripts.OnClick()
assert(mail.receive.take.enabled)
events.GET_ITEM_INFO_RECEIVED(99, true)
drain()
assert(classifyCalls == 2 and mail.receive.take.enabled, "unrelated item metadata leaves the category selection alone")
learned = true
events.GET_ITEM_INFO_RECEIVED(1, true)
events.GET_ITEM_INFO_RECEIVED(1, true)
drain()
assert(classifyCalls == 4 and mail.status:GetText() == "3 attachments" and mail.receive.take:GetText() == "Collect category",
	"late item data updates the matching variant and clears the old marks in one pass")
mail.receive.mark.scripts.OnClick()
mail.search:SetText("variant")
mail.search.scripts.OnTextChanged()
assert(classifyCalls == 4 and mail.status:GetText() == "1 attachments" and mail.receive.take:GetText() == "Collect category",
	"search narrows the category and clears previous marks without classifying the inbox again")
mail.search:SetText("")
mail.search.scripts.OnTextChanged()
local categoryTargets
ns.Flux.Mail.ProcessInboxSelection = function(snapshot, targets)
	assert(snapshot == inbox.GetSnapshot())
	categoryTargets = targets
	return true
end
assert(mail.receive.take.enabled and mail.receive.take:GetText() == "Collect category")
mail.receive.take.scripts.OnClick()
local envelopes = inbox.GetSnapshot().envelopes
assert(categoryTargets[envelopes[2]][7] and categoryTargets[envelopes[3]][1] and not categoryTargets[envelopes[1]],
	"direct category collection submits the eligible matching slots and skips COD")
for _, f in ipairs(frames) do
	if f.parent == mail and f.row and f.row.index == 2 then f.scripts.OnClick(f, "RightButton"); break end
end
assert(mail.receive.take:GetText() == "Collect marked")
mail.receive.take.scripts.OnClick()
assert(categoryTargets[envelopes[2]][7] and not categoryTargets[envelopes[3]], "manual marks take priority over the category")
mail.search:SetText("some cloth")
mail.search.scripts.OnTextChanged()
assert(not mail.receive.take.enabled, "a COD-only result cannot start direct collection")
mail.search:SetText("")
mail.search.scripts.OnTextChanged()
categories = {}
listeners["mail-attachments"]()
do
	local previousTargets = categoryTargets
	mail.receive.take.scripts.OnClick()
	assert(categoryTargets == previousTargets, "category invalidation blocks pickup before the refreshed results render")
end
drain()
assert(FluxUIAttachmentKinds:GetText() == "All mail" and headers + links + itemReads == readsBeforeFilter,
	"removing the category clears the filter without rescanning the inbox")
local nativeSlots = {}
HasSendMailItem = function(slot) return nativeSlots[slot] ~= nil end
GetSendMailItem = function(slot)
	if nativeSlots[slot] then return "Cloth", 5, 134400, 5, 1 end
end
local selectedStacks, parcels = {}, {}
owner.GetOutgoingStacks = function() return selectedStacks end
GetSendMailPrice = function()
	local count = 0
	for _ in pairs(nativeSlots) do count = count + 1 end
	return math.max(count, 1) * 30
end
MoneyFrame_Update = function(name, value)
	assert(name == "SendMailCostMoneyFrame")
	SendMailCostMoneyFrame.postage = value
end
owner.EstimateQueuedPostage = function(nativeCount, queuedCount) return (nativeCount + queuedCount) * 30 end
ns.Flux.Mail.FillDraft = function() error("Flux navigation must not replace the live draft") end
SendMail = function() error("opening a draft must not send") end
MailFrameTab_OnClick(nil, 2)
drain()
assert(mail.pages.send:IsShown() and not mail.search:IsShown() and SendMailFrame:IsShown()
	and not mail.openAll:IsShown() and SendMailFrame:GetParent() == MailFrame and mail:IsShown())
local firstSlot
for _, f in ipairs(frames) do
	assert(f.parent ~= mail.pages.send or f.kind ~= "EditBox", "native fields retain all compose behavior")
	if f.nativeSlot == 1 then firstSlot = f; break end
end
assert(firstSlot and firstSlot.count:GetText() == "")
do
	local dispatched, errors = 0, nil
	local nativeSendClick = function() error("displaying the queue cannot dispatch native Send") end
	SendMailMailButton:SetScript("OnClick", nativeSendClick)
	local priorErrors = UIErrorsFrame
	UIErrorsFrame = {AddMessage = function(_, message) errors = message end}
	owner.SendVirtualQueueToRecipient = function()
		dispatched = dispatched + 1
		assert(SendMailNameEditBox:GetText() == "Typed-Realm")
		return false, "The postage quote changed."
	end
	selectedStacks[1] = {quantity = 5, itemID = 5, link = "|Hitem:5|h[Cloth]|h"}
	events.MAIL_SEND_INFO_UPDATE()
	drain()
	local queued = assert(FluxUIQueuedMailSendButton, "a virtual-only draft supplies a Send control")
	assert(queued:IsShown() and not queued.enabled and SendMailMailButton:GetAlpha() == 0)
	SendMailNameEditBox:SetText("Typed-Realm")
	SendMailNameEditBox.scripts.OnTextChanged(SendMailNameEditBox)
	assert(queued.enabled and dispatched == 0, "typing an address only enables the control")
	queued.scripts.OnClick()
	assert(dispatched == 1 and #selectedStacks == 1 and errors == "The postage quote changed.")
	nativeSlots[1] = true
	queued.scripts.OnClick()
	assert(dispatched == 1, "an attachment arriving before repaint invalidates the queued-only action")
	events.MAIL_SEND_INFO_UPDATE()
	drain()
	assert(not queued:IsShown() and SendMailMailButton:GetAlpha() == 0.85
		and SendMailMailButton:GetScript("OnClick") == nativeSendClick)
	local nativeCalls, affordable = 0, false
	SendMailMailButton.IsEnabled = function() return true end
	SendMailMailButton.Click = function() nativeCalls = nativeCalls + 1 end
	owner.CanFundQueuedDraft = function(count)
		assert(count == 1)
		return affordable, "The whole batch costs more than the wallet."
	end
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(queued:IsShown() and queued.enabled, "the mixed queue uses the same visible Send action")
	queued.scripts.OnClick()
	assert(nativeCalls == 0 and #selectedStacks == 1 and errors == "The whole batch costs more than the wallet.",
		"known insufficient postage keeps the native draft and overflow intact")
	affordable = true
	queued.scripts.OnClick()
	assert(nativeCalls == 1 and SendMailMailButton:GetScript("OnClick") == nativeSendClick,
		"an affordable mixed queue delegates to native Send exactly once")
	owner.CanFundQueuedDraft, SendMailMailButton.IsEnabled, SendMailMailButton.Click = nil, nil, nil
	nativeSlots[1] = nil
	events.MAIL_SEND_INFO_UPDATE()
	drain()
	assert(queued:IsShown())
	nativeButton.scripts.OnClick()
	drain()
	assert(not queued:IsShown() and SendMailMailButton:GetAlpha() == 0.85,
		"Native Mail immediately restores the original Send control")
	launcher.scripts.OnClick()
	drain()
	assert(queued:IsShown() and SendMailMailButton:GetAlpha() == 0)
	MailFrameTab_OnClick(nil, 1)
	drain()
	assert(not queued:IsShown() and SendMailMailButton:GetAlpha() == 0.85,
		"leaving Send Mail returns control to the unchanged native button")
	selectedStacks[1], UIErrorsFrame, owner.SendVirtualQueueToRecipient = nil, priorErrors, nil
	SendMailNameEditBox:SetText("")
	MailFrameTab_OnClick(nil, 2)
	drain()
end
local firstSlotAnchor = firstSlot.anchor
nativeSlots[1] = "Item attached by the modeled native bag click"
events.MAIL_SEND_INFO_UPDATE()
drain()
assert(tonumber(firstSlot.count:GetText()) == 5 and firstSlot.anchor == firstSlotAnchor,
	"the native attachment updates in place without moving its slot")
local delegated
SendMailAttachmentButton_OnClick = function(frame, key) delegated = {frame, key} end
firstSlot.scripts.OnClick(firstSlot, "RightButton")
assert(delegated[1] == SendMailAttachment1 and delegated[2] == "RightButton", "the displayed slot routes clicks to its Blizzard slot")
MailFrameTab_OnClick(nil, 1)
drain()
assert(InboxFrame:IsShown() and mail.pages.storage:IsShown() and not mail.pages.send:IsShown(),
	"the native Inbox switches the sidebar back to storage")
MailFrameTab_OnClick(nil, 2)
drain()
assert(mail.pages.send:IsShown() and tonumber(firstSlot.count:GetText()) == 5)
nativeSlots[1] = nil
events.MAIL_SEND_SUCCESS()
drain()
assert(firstSlot.count:GetText() == "")
local overflowBag, overflowSlot
owner.QueueOverflowBagStack = function(bag, slot)
	overflowBag, overflowSlot = bag, slot
	selectedStacks[#selectedStacks + 1] = {itemID = 5, quantity = 5, texture = 134400}
	return true
end
assert(not ns.Flux.Mail.QueueFullDraftClick(0, 13))
local bagButton = CreateFrame("Button", nil, UIParent)
bagButton.IsProtected = function() return true end
GetMouseFoci = function() return {bagButton} end
Load("Mail/QuickAttach.lua")
local bagEvents = frames[#frames]
bagEvents.scripts.OnEvent(bagEvents, "MAIL_SHOW")
local bulkCalls = 0
owner.AddMatchingOutgoingStacks = function(bag, slot)
	assert(bag == 0 and slot == 13)
	bulkCalls = bulkCalls + 1
	nativeSlots[1] = true
	return 1
end
ns.Flux.MailStorage.IsBusy = function() return true end
assert(not ns.Flux.Mail.AddMatchingOutgoingStacks(0, 13) and bulkCalls == 0)
ns.Flux.MailStorage.IsBusy = nil
assert(ns.Flux.Mail.AddMatchingOutgoingStacks(0, 13) and bulkCalls == 1
	and tonumber(firstSlot.count:GetText()) == 5, "the bulk action refreshes the normal attachment strip")
nativeSlots[1] = nil
owner.AddMatchingOutgoingStacks = nil
local held, restoredQuantity
local dropStack = "|Hitem:5:0:1|h[Cloth]|h"
ns.Flux.Inventory.Containers = {IsCarriedBag = function(bag) return bag == 0 end}
ns.Flux.Container = {
	GetItemInfo = function() return {hyperlink = dropStack, stackCount = held and 5 or restoredQuantity} end,
}
CursorHasItem = function() return held end
ClearCursor = function() held = false end
C_Cursor = {GetCursorItem = function()
	return {IsBagAndSlot = function() return true end, GetBagAndSlot = function() return 0, 13 end}
end}
for slot = 1, 12 do nativeSlots[slot] = true end
events.MAIL_SEND_INFO_UPDATE()
drain()
for _, frame in ipairs(frames) do
	if frame.parent == firstSlot.parent and frame.text == "v" and frame:IsShown() then frame.scripts.OnClick(); break end
end
local dropTarget
for _, frame in ipairs(frames) do
	if frame.parent == firstSlot.parent and frame.dropSlot and frame:IsShown() then dropTarget = frame; break end
end
assert(dropTarget, "a full draft shows a new empty slot in the attachment strip")
held, restoredQuantity = true, 6
dropTarget.scripts.OnReceiveDrag(dropTarget)
drain()
assert(not held and #selectedStacks == 0, "a changed or split stack stays out of the queue")
do
	local queueOverflow, nativeErrors, message = owner.QueueOverflowBagStack, UIErrorsFrame
	owner.QueueOverflowBagStack = function() return false, "reserve" end
	UIErrorsFrame = {AddMessage = function(_, text) message = text end}
	held, restoredQuantity = true, 5
	dropTarget.scripts.OnReceiveDrag(dropTarget)
	drain()
	assert(not held and #selectedStacks == 0 and message and message:find("reserved stock", 1, true),
		"a protected overflow drop shows the reason for rejecting it")
	owner.QueueOverflowBagStack, UIErrorsFrame = queueOverflow, nativeErrors
end
held, restoredQuantity = true, 5
dropTarget.scripts.OnReceiveDrag(dropTarget)
drain()
assert(not held and overflowBag == 0 and overflowSlot == 13 and #selectedStacks == 1,
	"dropping on the empty slot queues the same carried stack at position 13")
bagButton.BGR = {itemLocation = {bagID = 0, slotIndex = 13}}
bagEvents.scripts.OnEvent(bagEvents, "MAIL_SEND_INFO_UPDATE")
local clickTarget = frames[#frames]
assert(clickTarget.parent == bagButton and clickTarget:IsShown(), "a full draft intercepts the protected Baganator button")
GetMouseFoci = function() return {clickTarget} end
for slot = 14, 24 do
	bagButton.BGR.itemLocation.slotIndex = slot
	bagEvents.scripts.OnUpdate(bagEvents, 0.06)
	clickTarget.scripts.OnMouseUp(clickTarget, "RightButton")
end
bagEvents.scripts.OnEvent(bagEvents, "MAIL_CLOSED")
GetMouseFoci = nil
C_Cursor, CursorHasItem, ClearCursor = nil, nil, nil
assert(overflowBag == 0 and overflowSlot == 24)
firstSlot.parent.scripts.OnMouseWheel(firstSlot.parent, 4)
local occupiedSlots = 0
for _, frame in ipairs(frames) do
	if frame.parent == firstSlot.parent and frame.count and frame:IsShown() and tonumber(frame.count:GetText()) == 5 then
		occupiedSlots = occupiedSlots + 1
	end
end
assert(occupiedSlots == 24 and firstSlot.parent.anchor[2] == SendMailFrame
	and firstSlot.parent.anchor[5] == 93 and firstSlot:GetWidth() == 23,
	"the slot grid compacts before scrolling and stays above the native money controls")
for index = 13, 16 do selectedStacks[index] = {itemID = 5, quantity = 5, texture = 134400} end
mail.pages.send:RefreshQueue()
assert(SendMailCostMoneyFrame.postage == 840 and GetSendMailPrice() == 360,
	"the native header shows all 840 copper while the live first parcel still costs 360")
do
	local wallet, attachedGold, cod = 1000, 300, 0
	GetMoney = function() return wallet end
	SetMoneyFrameColor = function(name, color)
		assert(name == "SendMailCostMoneyFrame")
		SendMailCostMoneyFrame.postageColor = color
	end
	ns.Flux.MailStorage.Transfer = { ReadDraftMoney = function() return attachedGold, cod end }
	mail.pages.send:RefreshQueue()
	assert(SendMailCostMoneyFrame.postageColor == "red" and SendMailCostMoneyFrame.postage == 840,
		"postage stays separate while affordability includes the attached gold")
	wallet = 1140
	events.PLAYER_MONEY()
	assert(SendMailCostMoneyFrame.postageColor == "white", "wallet changes refresh affordability without changing the quote")
	wallet, attachedGold, cod = 1000, 0, 300
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(SendMailCostMoneyFrame.postageColor == "white", "requested COD is not money leaving the sender")
	ns.Flux.MailStorage.Transfer, GetMoney, SetMoneyFrameColor = nil, nil, nil
end
for _, frame in ipairs(frames) do
	assert(frame.parent ~= mail.pages.send or frame.text ~= "Review batch", "Send uses the native button for queue overflow")
end
MailFrameTab_OnClick(nil, 1)
drain()
assert(SendMailCostMoneyFrame.postage == 360, "leaving Send Mail restores the native postage display")
MailFrameTab_OnClick(nil, 2)
drain()
for index = 13, 16 do selectedStacks[index] = nil end
mail.pages.send:RefreshQueue()
local virtualSlot
for _, frame in ipairs(frames) do
	if frame.parent == firstSlot.parent and frame:IsShown() and frame.stack == selectedStacks[1] then virtualSlot = frame; break end
end
owner.ToggleOutgoingStack = function(stack)
	assert(stack == selectedStacks[1])
	table.remove(selectedStacks, 1)
	return true
end
assert(virtualSlot)
virtualSlot.scripts.OnClick(virtualSlot, "RightButton")
assert(#selectedStacks == 11, "right-clicking an overflow slot removes it")
SendMailAttachmentButton_OnClick = function(frame) nativeSlots[frame.index] = nil end
local promoted
owner.PromoteOutgoingStack = function() promoted = true; return true end
for _, frame in ipairs(frames) do
	if frame.parent == firstSlot.parent and frame.text == "^" then
		for _ = 1, 4 do frame.scripts.OnClick() end
	end
end
assert(firstSlot.nativeSlot == 1)
firstSlot.scripts.OnClick(firstSlot, "RightButton")
assert(promoted, "right-clicking a native attachment offers its freed slot to the queue")
do
	local promotions = 0
	owner.PromoteOutgoingStack = function() promotions = promotions + 1; return true end
	SendMailAttachmentButton_OnClick = function() end
	nativeSlots[1] = true
	mail.pages.send:RefreshQueue()
	firstSlot.scripts.OnClick(firstSlot, "RightButton")
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(promotions == 0, "a pending removal cannot replace an occupied native slot")
	nativeSlots[1] = nil
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(promotions == 1, "a delayed native removal promotes the next queued stack")
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(promotions == 1, "duplicate send-info events cannot promote another stack")
	nativeSlots[1] = true
	mail.pages.send:RefreshQueue()
	firstSlot.scripts.OnClick(firstSlot, "RightButton")
	nativeSlots[1] = nil
	events.MAIL_SEND_SUCCESS(); drain()
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(promotions == 1, "a send clearing the draft cannot settle a pending removal")
	nativeSlots[1] = true
	mail.pages.send:RefreshQueue()
	firstSlot.scripts.OnClick(firstSlot, "RightButton")
	events.MAIL_FAILED()
	nativeSlots[1] = nil
	events.MAIL_SEND_INFO_UPDATE(); drain()
	assert(promotions == 1, "failed mail commands clear pending replacement")
end
nativeSlots = {}
selectedStacks = {}
for index = 1, 38 do
	local stack = {itemID = 5, quantity = 1, texture = 134400}
	selectedStacks[index] = stack
	local mailNumber = math.ceil(index / 12)
	parcels[mailNumber] = parcels[mailNumber] or {stacks = {}, recipient = "Friend-Realm", quantity = 1}
	table.insert(parcels[mailNumber].stacks, {row = stack, quantity = 1})
end
local activeTransfer = {parcels = parcels, quantity = 38, excluded = 0}
owner.GetStorageTransferPlan = function() return activeTransfer, 1 end
SendMailNameEditBox:SetText("Friend-Realm")
mail.pages.send:RefreshQueue()
local scroll
for _, frame in ipairs(frames) do
	if frame.parent == firstSlot.parent and frame.text == "v" then scroll = frame end
end
assert(scroll)
for _ = 1, 8 do scroll.scripts.OnClick() end
local lastParcel
for _, frame in ipairs(frames) do
	if frame.mail == 4 and frame.slot == 2 and frame:IsShown() then lastParcel = frame end
end
assert(lastParcel, "the queue scrolls across all planned mails")
mail.tabs.storage.scripts.OnClick()
assert(ns.Flux.Mail.OpenMailboxTransfers())
assert(mail.pages.transfers:IsShown())
owner.GetStorageTransferCapacityText = function(plan, index)
	assert(plan == activeTransfer and index == 1)
	return "Collecting this batch may need 38 bag slots. Last observed free: 20."
end
local stagedStorage, sentStorage
owner.GetStorageTransferPlan = function() return activeTransfer, 1, nil, nil, "storage" end
owner.IsStorageParcelInDraft = function(plan, index) return plan == activeTransfer and index == 1 and stagedStorage end
owner.StageNextStorageParcel = function(plan, index)
	assert(plan == activeTransfer and index == 1)
	stagedStorage = true
	return 12
end
owner.SendPreparedStorageParcel = function(plan, index)
	assert(plan == activeTransfer and index == 1 and stagedStorage)
	sentStorage = true
	return true
end
mail.pages.transfers:Refresh()
local capacityShown
for _, frame in ipairs(frames) do
	if frame.parent == mail.pages.transfers and frame.text and frame.text:find("38 bag slots", 1, true) then
		capacityShown = true
	end
end
assert(capacityShown, "mailbox Transfers shows the whole batch collection estimate")
local prepareStorage
for _, frame in ipairs(frames) do
	if frame.parent == mail.pages.transfers and frame.text == "Prepare parcel" then prepareStorage = frame; break end
end
assert(prepareStorage)
prepareStorage.scripts.OnClick()
assert(mail.pages.transfers:IsShown() and prepareStorage.text == "Send storage parcel" and not sentStorage)
prepareStorage.scripts.OnClick()
assert(sentStorage, "recovering Mail Storage requires its explicit delivery action")
do
    owner.GetStorageTransferIssue = function(plan, index)
        assert(plan == activeTransfer and index == 1)
        return "reserve"
    end
    mail.pages.transfers:Refresh()
    local state, cancel
    for _, frame in ipairs(frames) do
        if frame.parent == mail.pages.transfers then
            if frame.text and frame.text:find("Stockpile reserve increased", 1, true) then state = frame end
            if frame.text == "Cancel batch" then cancel = frame end
        end
    end
    assert(state and cancel and prepareStorage.text == "Send storage parcel",
        "the staged reserve issue stays visible and leaves the retry action available")
    owner.CancelStorageTransfer = function() return false, "draft" end
    cancel.scripts.OnClick()
    assert(state.text:find("Return the draft attachments", 1, true),
        "a blocked cancellation tells the player how to release the batch")
    local rereviewed
    owner.ReviewRemainingStorageTransfer = function(plan, index)
        assert(plan == activeTransfer and index == 1 and not stagedStorage)
        rereviewed = true
        owner.GetStorageTransferIssue = nil
        return plan
    end
    stagedStorage = false
    mail.pages.transfers:Refresh()
    assert(prepareStorage.text == "Review remaining")
    mail.tabs.inventory.scripts.OnClick()
    assert(owner.ReviewStorageTransferPlan() and mail.pages.transfers:IsShown() and not rereviewed,
        "the account review action opens Transfers and leaves the re-review explicit")
    nativeButton.scripts.OnClick()
    assert(native and not mail:IsShown())
    MailFrameTab_OnClick(nil, 2)
    assert(owner.ReviewStorageTransferPlan() and mail.pages.transfers:IsShown() and not rereviewed,
        "review from Native Mail opens Transfers without reviewing or sending")
    drain()
    assert(native and mail.pages.transfers:IsShown() and not launcher:IsShown(),
        "a native tab notification leaves Transfers visible and preserves the saved mode")
    events.MAIL_CLOSED()
    assert(not ns.Flux.Mail.OpenMailboxTransfers(true), "review cannot open a closed mailbox")
    events.MAIL_SHOW()
    drain()
    assert(native and launcher:IsShown() and not mail:IsShown(),
        "the next mailbox visit uses the saved native preference")
    assert(owner.ReviewStorageTransferPlan() and mail.pages.transfers:IsShown() and not rereviewed)
    nativeButton.scripts.OnClick()
    launcher.scripts.OnClick()
    prepareStorage.scripts.OnClick()
    assert(rereviewed and state.text:find("Review the updated parcels", 1, true)
        and prepareStorage.text == "Prepare parcel")
    owner.StageNextStorageParcel = function()
        owner.GetStorageTransferIssue = function() return "selection" end
        return 0
    end
    prepareStorage.scripts.OnClick()
    assert(prepareStorage.text == "Review remaining"
        and state.text:find("Bag stacks, routing or reserves changed", 1, true),
        "a validation failure before staging offers review without a draft")
    owner.CancelStorageTransfer, owner.GetStorageTransferIssue, owner.ReviewRemainingStorageTransfer = nil, nil, nil
end
local skippedTransfer
owner.GetStorageTransferPlan = function() return activeTransfer, 1, true, true, nil, "Flux Transfer 4-2", true end
owner.SkipUnverifiedStorageParcel = function(plan, index)
	assert(plan == activeTransfer and index == 1)
	skippedTransfer = true
	return true
end
mail.pages.transfers:Refresh()
assert(prepareStorage.text == "Review send")
prepareStorage.scripts.OnClick()
assert(popup.key == "FLUXUI_SKIP_UNVERIFIED_TRANSFER" and popup.body:find("Flux Transfer 4-2", 1, true)
	and not skippedTransfer)
StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
assert(skippedTransfer)
owner.GetStorageTransferPlan = function() return activeTransfer, 1, true, true, nil, "Flux Transfer 4-2", true, 123 end
prepareStorage.scripts.OnClick()
assert(popup.body:find("An exact match for parcel 1 of 4 was seen", 1, true)
	and popup.body:find("Any remaining parcels can be prepared separately.", 1, true))
owner.SkipUnverifiedStorageParcel = nil
owner.GetStorageTransferPlan = function() end
owner.GetStorageTransferCapacityText = nil

do
	local previousPreview, previousBegin, previousStage = owner.PreviewStorageTransfer, owner.BeginStorageTransfer, owner.StageNextStorageParcel
	local previousPlan, previousCancel, previousGroups = owner.GetStorageTransferPlan, owner.CancelStorageTransfer, owner.GetStorageTransferGroups
	local previousQuote, previousPrint, previousClear = owner.GetStorageTransferPostage, ns.Flux.Print, owner.ClearOutgoingStacks
	local previousOverride = owner.OverrideStorageTransferRecipient
	local routed, stages, stageReady, messages = nil, 0, false, {}
	local first = {quantity = 4, itemID = 5, link = "|Hitem:5|h[Cloth]|h"}
	local second = {quantity = 3, itemID = 6, link = "|Hitem:6|h[Herb]|h"}
	local exclusions = {{itemID = 8, label = "Protected test item", reason = "gear", quantity = 2}}
	local routing = {quantity = 7, excluded = 1, exclusions = exclusions, parcels = {
		{recipient = "Clothbank-Realm", reason = "banker", covered = 4, copper = 13, stacks = {first}},
		{recipient = "Herbbank-Realm", reason = "stockpile", covered = 0, copper = 0, stacks = {second}},
	}}
	local replacement = {quantity = routing.quantity, excluded = routing.excluded, exclusions = exclusions, parcels = {
		routing.parcels[1], {recipient = "Overflow-Realm", reason = "manual", covered = 0, copper = 0, stacks = {second}},
	}}
	owner.OverrideStorageTransferRecipient = function(plan, source, address)
		assert(plan == routing and source == "Herbbank-Realm" and address == "Overflow-Realm")
		return replacement
	end
	local previousSelection = selectedStacks
	selectedStacks = {first, second}
	local allExcluded
	owner.GetStorageTransferPlan = function() return routed, 1 end
	owner.PreviewStorageTransfer = function(stacks, count, recipient)
		assert(stacks[1] == first and stacks[2] == second and not count and not recipient)
		if allExcluded then return nil, {exclusions = exclusions} end
		return routing
	end
	owner.GetStorageTransferGroups = function(plan)
		assert(plan == routing or plan == replacement)
		return {
			{recipient = "Clothbank-Realm", quantity = 4, stacks = 1, parcels = 1, space = 9,
				covered = 4, copper = 13, items = {{link = first.link, quantity = 4, reason = "banker"}}},
			{recipient = plan.parcels[2].recipient, quantity = 3, stacks = 1, parcels = 1,
				covered = 0, copper = 0, items = {{link = second.link, quantity = 3, reason = plan.parcels[2].reason}}},
		}
	end
	owner.GetStorageTransferPostage = function(plan) assert(plan == routing or plan == replacement); return 30, 60 end
	ns.Flux.Print = function(message) messages[#messages + 1] = message end
	owner.BeginStorageTransfer = function(plan, mode, queued)
		assert((plan == routing or plan == replacement) and mode == nil and queued)
		routed = plan
		return true
	end
	owner.CancelStorageTransfer = function() routed = nil; return true end
	owner.StageNextStorageParcel = function(plan, index)
		assert((plan == routing or plan == replacement) and index == 1 and SendMailFrame:IsShown())
		stages = stages + 1
		return stageReady and 1 or 0
	end
	owner.ClearOutgoingStacks = function() selectedStacks[1], selectedStacks[2] = nil, nil end
	mail.pages.transfers:Refresh()
	local route
	for _, frame in ipairs(frames) do
		if frame.parent == mail.pages.transfers and frame.text == "Route queued stacks" then route = frame; break end
	end
	assert(route and route:IsShown())
	local checkedExcess, checkedMode
	owner.PreviewExcessStorageTransfer = function(stacks)
		assert(stacks[1] == first and stacks[2] == second)
		checkedExcess = true
	end
	owner.PreviewRoutedStorageTransfer = function(stacks, mode)
		assert(stacks[1] == first and stacks[2] == second)
		checkedMode = mode
	end
	mail.pages.transfers:Refresh()
	assert(FluxMailRouteOptions:IsShown() and FluxMailRouteOptions:GetText() == "Route options")
	menuEntry(FluxMailRouteOptions.menu(), "General banker").func()
	assert(checkedMode == "banker" and #selectedStacks == 2 and not routed)
	menuEntry(FluxMailRouteOptions.menu(), "Stockpile").func()
	assert(checkedMode == "stockpile" and #selectedStacks == 2 and not routed)
	menuEntry(FluxMailRouteOptions.menu(), "Send excess").func()
	assert(checkedExcess and #selectedStacks == 2 and not routed,
		"an empty preset preview leaves the selected stacks available")
	owner.PreviewExcessStorageTransfer, owner.PreviewRoutedStorageTransfer = nil, nil
	allExcluded = true
	local previousPopup = popup
	route.scripts.OnClick()
	assert(popup == previousPopup and not routed and stages == 0 and #selectedStacks == 2
		and messages[1]:find("Protected gear set", 1, true),
		"a fully rejected selection explains the exclusion and creates no review action")
	allExcluded, messages = nil, {}
	route.scripts.OnClick()
	assert(popup.key == "FLUXUI_STORAGE_TRANSFER" and popup.body:find("Herbbank-Realm", 1, true) and #messages == 4)
	assert(popup.body:find("2 × Protected test item", 1, true) and popup.body:find("Protected gear set", 1, true)
		and messages[4]:find("Left out of this transfer", 1, true),
		"explicit routing can review the eligible stacks and names the excluded gear before approval")
	assert(messages[2]:find("Last observed free: 9", 1, true) and messages[2]:find("General banker", 1, true)
		and messages[3]:find("Stockpile destination", 1, true), "the preview lists both recipients and the route details")
	selectedStacks[2] = nil
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(stages == 0 and not routed and selectedStacks[1] == first, "changed selections cannot accept an old preview")
	selectedStacks[2] = second
	route.scripts.OnClick()
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(stages == 1 and not routed and #selectedStacks == 2, "a staging failure leaves both queued stacks available")
	stageReady = true
	route.scripts.OnClick()
	assert(StaticPopupDialogs[popup.key].button3 == "Change recipient")
	StaticPopupDialogs[popup.key].OnAlt({}, popup.data)
	assert(popup.key == "FLUXUI_STORAGE_TRANSFER_GROUP" and popup.body:find("2. Herbbank-Realm", 1, true))
	StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "2" end}}, popup.data)
	assert(popup.key == "FLUXUI_STORAGE_TRANSFER_RECIPIENT" and popup.data.initial == "Herbbank-Realm")
	StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "Overflow-Realm" end}}, popup.data)
	assert(popup.key == "FLUXUI_STORAGE_TRANSFER" and popup.body:find("Overflow-Realm", 1, true)
		and popup.body:find("Clothbank-Realm", 1, true) and stages == 1 and not routed)
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(stages == 2 and routed == replacement and #selectedStacks == 0,
		"approval stages the revised plan through the common planner")
	owner.OverrideStorageTransferRecipient = previousOverride
	owner.PreviewStorageTransfer, owner.BeginStorageTransfer, owner.StageNextStorageParcel = previousPreview, previousBegin, previousStage
	owner.GetStorageTransferPlan, owner.CancelStorageTransfer, owner.GetStorageTransferGroups = previousPlan, previousCancel, previousGroups
	owner.GetStorageTransferPostage, ns.Flux.Print, owner.ClearOutgoingStacks = previousQuote, previousPrint, previousClear
	selectedStacks = previousSelection
end
local sentHistory = {
	{recipient = "Banker", quantity = 20},
	{recipient = "Other", quantity = 12, postage = 360, batch = 4, parcel = 2},
	{sender = "Crafter", recipient = "Other", quantity = 10, postage = 300, batch = 4, parcel = 1,
		delivery = "ordinary", items = {["item:5:0:1"] = 10}, stockpile = {["item:5:0:1"] = true},
		orderWorld = "forever:3:realm:alliance", orders = {[42] = 100}},
	{sender = "Crafter", recipient = "Banker", quantity = 3, direction = "received",
		batch = "received:Flux Transfer 4-1", costKnown = 3, costCopper = 0},
	{sender = "Crafter", recipient = "Banker", quantity = 12, unverified = true, parcel = 1, reference = "Flux Transfer 4-2"},
	{sender = "Crafter", recipient = "Banker", quantity = 6, unverified = true, deliveryObservedAt = 123},
}
for index = 1, 15 do sentHistory[#sentHistory + 1] = {recipient = "Older " .. index, quantity = 1} end
owner.GetStorageTransferHistory = function() return sentHistory end
mail.tabs.history.scripts.OnClick()
local function historyRow(label)
	for _, frame in ipairs(frames) do
		if frame.parent == mail.pages.history and frame.historyRow and frame:IsShown() and frame.label:GetText() == label then return frame end
	end
end
assert(historyRow("Banker · 20 items sent") and not historyRow("    Other · 12 items sent · 360c postage"),
	"history shows older single parcels while a multi-mail batch starts collapsed")
assert(historyRow("Banker · 12 items · Unverified"), "skipped sends are labeled separately in History")
do
	local previous = owner.GetStorageTransferHistory
	owner.GetStorageTransferHistory = function()
		return {{recipient = "Uncached-Realm", unverified = true, postage = 30}}
	end
	mail.pages.history:Refresh()
	assert(historyRow("Uncached-Realm · Unverified · 30c postage"),
		"an interrupted receipt with unreadable quantities can still be displayed")
	owner.GetStorageTransferHistory = previous
	mail.pages.history:Refresh()
end
assert(historyRow("Banker · 6 items · Seen in inbox"), "inbox evidence has a distinct History label")
local group = assert(historyRow("+ Other · 2 mails sent"))
group.scripts.OnClick(group)
assert(historyRow("    Other · 12 items sent · 360c postage"), "expanding the batch shows the second parcel and its postage")
local firstParcel = assert(historyRow("    Other · 10 items sent · 300c postage"))
local historyActions, openedPolicy, hasPolicy = owner.actions, nil, true
owner.actions = {
	GetStockpilePolicy = function(row) return hasPolicy and row.identity == "item:5:0:1" end,
	OpenStockpile = function(row) openedPolicy = row end,
	GetHistoryOrder = function(world, id, stamp)
		assert(world == "forever:3:realm:alliance" and id == 42 and stamp == 100)
		return {itemID = 5, quantity = 10, receivedQuantity = 4, status = "Ready to send"}
	end,
}
firstParcel.scripts.OnClick(firstParcel)
assert(historyRow("Mail 1") and historyRow("From Crafter") and historyRow("To Other") and historyRow("item:5:0:1 × 10"),
	"opening a parcel shows its captured sender and exact item variant")
local policyRow = assert(historyRow("Open stockpile policy · item:5:0:1"))
policyRow.scripts.OnClick(policyRow)
assert(openedPolicy.itemID == 5 and openedPolicy.identity == "item:5:0:1", "the history opens the policy for the exact routed variant")
hasPolicy, openedPolicy = false, nil
policyRow.scripts.OnClick(policyRow)
assert(not openedPolicy, "removed policies cannot be reopened through stale history actions")
do
	local linked = assert(historyRow("Open logistics order #42"))
	linked.scripts.OnClick(linked)
	assert(historyRow("Logistics order #42") and historyRow("Ready to send") and historyRow("4 received"),
		"the linked order opens inside the existing mailbox History panel")
	for _, frame in ipairs(frames) do
		if frame.parent == mail.pages.history and frame:GetText() == (BACK or "Back") then frame.scripts.OnClick(); break end
	end
	assert(historyRow("Mail 1"), "Back returns to the original parcel")
end
owner.actions = historyActions
mail.pages.history:Refresh()
assert(historyRow("Stockpile policy · item:5:0:1") and historyRow("Logistics order #42"),
	"recorded policies and orders stay visible without the optional integration")
for _, frame in ipairs(frames) do
	if frame.parent == mail.pages.history and frame:GetText() == (BACK or "Back") then frame.scripts.OnClick(); break end
end
assert(historyRow("− Other · 2 mails sent"), "returning from details preserves the expanded batch")
local receiptRow = assert(historyRow("Crafter · 3 items received"))
receiptRow.scripts.OnClick(receiptRow)
assert(historyRow("Received") and historyRow("0c cost basis · 3 priced items"),
	"a confirmed receipt uses its own direction and shows known zero acquisition cost")
for _, frame in ipairs(frames) do
	if frame.parent == mail.pages.history and frame:GetText() == (BACK or "Back") then frame.scripts.OnClick(); break end
end
mail.pages.history.scripts.OnMouseWheel(mail.pages.history, -30)
assert(historyRow("Older 15 · 1 items sent"), "the pooled list can reach older entries")
local historyDate, historyTime, historyItem = date, GetServerTime, ns.Flux.Item
local historyNow = 1700000000
date, GetServerTime = os.date, function() return historyNow end
ns.Flux.Item = {GetInfo = function(identity) if identity == "item:5:0:1" then return "Bright Cloth" end end}
sentHistory[3].sentAt = historyNow - 86400
sentHistory[4].receivedAt, sentHistory[4].delivery = historyNow - 14 * 86400, "transfer"
sentHistory[#sentHistory + 1] = {sender = "Banker", recipient = "Crafter", quantity = 1,
	direction = "returned", delivery = "storage", receivedAt = historyNow - 3600}
local function searchHistory(text)
	local search = mail.pages.history.search
	search:SetText(text)
	search.scripts.OnTextChanged(search)
end
local function historyFilter(label)
	for _, entry in ipairs(FluxMailHistoryFilters.menu()) do
		if entry.text == label then entry.func(); return end
	end
	error("History filter missing: " .. label)
end
searchHistory("Bright Cloth")
assert(historyRow("Other · 10 items sent · 300c postage") and not historyRow("Banker · 20 items sent"),
	"item-name search filters individual confirmed parcels inside a batch")
searchHistory("item:5:0:1")
assert(historyRow("Other · 10 items sent · 300c postage"))
searchHistory("Crafter Bright Cloth")
assert(historyRow("Other · 10 items sent · 300c postage"), "search terms can combine participants and items")
searchHistory(date("%Y-%m-%d", sentHistory[3].sentAt))
assert(historyRow("Other · 10 items sent · 300c postage"), "the full recorded date is searchable")
searchHistory("crafter")
assert(historyRow("Crafter · 3 items received") and historyRow("Banker · 1 items returned"),
	"search matches both sender and recipient")
historyFilter("Received")
historyFilter("Account transfer")
historyFilter("Last 7 days")
assert(historyRow("No matching mail records.") and FluxMailHistoryFilters:GetText() == "Filters (3)",
	"status, delivery and recent-date filters combine")
historyFilter("Last 30 days")
assert(historyRow("Crafter · 3 items received") and not historyRow("Banker · 1 items returned"))
historyFilter("Returned")
historyFilter("Mail Storage")
assert(historyRow("Banker · 1 items returned") and not historyRow("Crafter · 3 items received"))
historyFilter("All statuses")
historyFilter("All delivery types")
historyFilter("Any date")
searchHistory("")
assert(historyRow("− Other · 2 mails sent") and FluxMailHistoryFilters:GetText() == "Filters",
	"clearing filters restores the original expanded batch")
date, GetServerTime, ns.Flux.Item = historyDate, historyTime, historyItem
local storageHost
ns.Flux.MailStorage.ShowMailboxPage = function(host) storageHost = host end
mail.tabs.storage.scripts.OnClick()
assert(storageHost == mail.pages.storage and storageHost:GetParent() == mail and mail:IsShown(),
	"the storage owner receives a host inside the expanded MailFrame")
assert(mail.pages.storage.filterHeader.anchor[2] == MailFrame and mail.pages.storage.filterHeader.anchor[5] == -25)
hasCurrentStorage = false
listeners.MAIL_STORAGE_CHANGED()
assert(not mail.tabs.storage:IsShown() and mail.pages.inventory:IsShown() and not mail.pages.storage:IsShown()
	and mail.tabs.inventory.anchor[4] == 0,
	"collecting the last storage parcel hides the page and removes its footer button and spacing")
local availableTransfers
for _, entry in ipairs(mailboxUI.options.menu()) do if entry.text == "Transfers" then availableTransfers = entry end end
assert(availableTransfers and availableTransfers.func() and mail.pages.transfers:IsShown(),
	"transfers stay accessible from Inventory when the current character has no storage")
hasCurrentStorage = true
listeners.MAIL_STORAGE_CHANGED()
preferences.owner, preferences.source, preferences.query = "remembered", "bank", "Item 1"
mail.tabs.inventory.scripts.OnClick()
assert(mailboxUI:IsVisible() and mailboxUI:GetParent() == mail.pages.inventory
	and ui:IsVisible() and ui:GetParent() == FluxUIAccountInventoryWindow,
	"the Inventory tab is visible alongside the standalone viewer")
assert(mailboxUI.owner:GetWidth() > 120 and mailboxUI.source:GetWidth() >= 105 and mailboxUI.options:GetWidth() == 79
	and mailboxUI.owner.anchor[2] == mail.pages.inventory.filterHeader
	and mailboxUI.owner.anchor[4] == 8 and mailboxUI.source.anchor[2] == mailboxUI.owner and mailboxUI.source.anchor[4] == 6
	and mail.pages.inventory.filterHeader.anchor[2] == MailFrame
	and mail.pages.inventory.filterHeader.anchor[5] == -25
	and mailboxUI.options.anchor[1] == "TOPRIGHT" and mailboxUI.options.anchor[2] == -8 and mailboxUI.options:GetText() == "Options"
	and not mailboxUI.mode:IsShown() and not mailboxUI.sort:IsShown()
	and mailboxUI.search.points[1][3] == -3 and mailboxUI.search.points[2][2] == mailboxUI.options and mailboxUI.refresh.anchor[1] == "RIGHT"
	and mailboxUI.refresh.anchor[2] == mail.nav and mailboxUI.refresh.anchor[3] == "LEFT",
	"the two scope menus use the native header, and the search stretches up to the named Options menu")
assert(mailboxUI.owner:GetText() == "All characters" and mailboxUI.source:GetText() == "All items"
	and mailboxUI.search:GetText() == "" and preferences.owner == "remembered" and preferences.source == "bank"
	and preferences.query == "Item 1", "mailbox inventory starts unfiltered without overwriting standalone preferences")
local ownerEntries, sourceEntries = mailboxUI.owner.menu(), mailboxUI.source.menu()
assert(ownerEntries[1].checked() and sourceEntries[1].checked())
ownerEntries[2].func()
sourceEntries[2].func()
assert(ownerEntries[2].checked() and sourceEntries[2].checked())
local reset = mailboxUI.options.menu()[1]
assert(reset.text == "Reset inventory filters")
reset.func()
local compactOptions = mailboxUI.options.menu()
assert(ownerEntries[1].checked() and sourceEntries[1].checked() and compactOptions[2].submenuId == "sort",
	"Reset clears the scope and compact sorting remains accessible to legacy menus")
assert(compactOptions[1].text == "Character assignments",
	"the compact options offer a direct route to assignments without a second button beside search")
do
	assert(owner.Open({query = "Item 9999"}) and mailboxUI:IsVisible() and ui:IsVisible(),
		"opening the standalone inventory leaves the mailbox inventory visible")
	local function firstItem(view)
		for _, tile in ipairs(frames) do
			if tile.parent == view and tile.group then return tile.group.item.name end
		end
	end
	mailboxUI.search:SetText("Item 12")
	mailboxUI.search.scripts.OnTextChanged(mailboxUI.search)
	assert(firstItem(ui) == "Item 9999" and firstItem(mailboxUI) == "Item 12")
	mailboxUI.scripts.OnMouseWheel(mailboxUI, -2)
	local scrolled = firstItem(mailboxUI)
	assert(scrolled ~= "Item 12" and firstItem(ui) == "Item 9999",
		"scrolling the mailbox grid leaves the standalone rows in place")
	drain()
	local reads = #scopes
	listeners.inventory({regions = {bags = true}})
	listeners.inventory({regions = {mail = true}})
	assert(#timers == 1, "both visible grids share the deferred inventory refresh")
	drain()
	assert(#scopes == reads + 1 and firstItem(mailboxUI) == scrolled and firstItem(ui) == "Item 9999",
		"one snapshot refresh preserves both filters and the mailbox scroll position")
	FluxUIAccountInventoryWindow:Hide()
	assert(mailboxUI:IsVisible() and firstItem(mailboxUI) == scrolled,
		"closing the standalone viewer leaves the mailbox view intact")
	assert(owner.Open() and mailboxUI:IsVisible() and firstItem(ui) == "Item 9999")
	mailboxUI.search:SetText("")
	mailboxUI.search.scripts.OnTextChanged(mailboxUI.search)
end
do
	local actions, getProvider, baganator = owner.actions, owner.GetProviderPreference, Baganator
	local mounted, release, opened
	owner.actions = {OpenStockpile = function(item, host, onRelease)
		assert(host:IsShown() and host:GetParent() == FluxUIAccountInventoryWindow)
		mounted, release, opened = host, onRelease, item
		return true
	end}
	local host = FluxUIAccountInventoryWindow
	local previousOptions, buildVendorOptions = FluxOptions
	FluxOptions = {RegisterModuleOptions = function(_, _, build) buildVendorOptions = build end}
	Load("AddonOptions/FluxOptionsVendor.lua")
	local stockpileOption = buildVendorOptions().args.restock.args.accountStockpile
	FluxOptions = previousOptions
	assert(not stockpileOption.hidden(), "Restock links to the registered Stockpile editor")
	for _, withBaganator in ipairs({false, true}) do
		Baganator = withBaganator and {} or nil
		for _, provider in ipairs({"builtin", "syndicator"}) do
			owner.GetProviderPreference = function() return provider end
			assert(owner.Open({query = "Item 9999"}))
			local width, height = host:GetSize()
			assert(host.stockpileButton:IsShown())
			host.stockpileButton.scripts.OnClick()
			assert(not ui:IsShown() and mounted:IsVisible() and host:GetWidth() >= 738 and host:GetHeight() >= 433)
			assert(not host.stockpileButton:IsShown() and not host.inventoryAssignments:IsShown()
				and host.stockpileBack:IsVisible() and host.stockpileBack:GetText() == "Back to inventory"
				and host.stockpileBack.anchor[1] == "TOPRIGHT" and host.stockpileBack.anchor[2] == host
				and host.inventoryDrag.anchor[2] == host.stockpileBack,
				"the return action is visible on the right side of the Stockpile header")
			host.stockpileBack.scripts.OnClick()
			assert(ui:IsVisible() and not mounted:IsShown() and host:GetWidth() == width and host:GetHeight() == height)
			assert(host.stockpileButton:IsVisible() and host.inventoryAssignments:IsVisible() and not host.stockpileBack:IsShown())
			assert(ui.search:GetText() == "Item 9999", "the editor preserves Inventory filters for either provider")
		end
	end
	menuEntry(mailboxUI.options.menu(), "Stockpile settings").func()
	assert(not ui:IsShown() and mailboxUI:IsVisible() and mounted:IsVisible(), "the mailbox link opens the same editor in Account Inventory")
	release()
	assert(ui:IsVisible() and not mounted:IsShown(), "opening the standalone editor can release the embedded host")
	local item = items[9999]
	assert(owner.OpenStockpile(item) and opened == item)
	owner.actions.OpenStockpile = function() return false end
	assert(not owner.OpenStockpile(item) and ui:IsVisible() and not mounted:IsShown(),
		"a rejected item selection restores the inventory view")
	owner.actions.OpenStockpile = function(_, dock)
		mounted = dock
		return true
	end
	assert(owner.OpenStockpile(item))
	host:Hide()
	assert(not mounted:IsShown() and not ui:IsShown(), "closing Account Inventory cleans up the embedded view")
	owner.actions, owner.GetProviderPreference, Baganator = actions, getProvider, baganator
	assert(owner.Open() and not host.stockpileButton:IsShown(), "the Stockpile launcher is hidden without its companion")
	assert(stockpileOption.hidden(), "Restock omits the shortcut if the editor is unavailable")
	local previousEditor, previousCursor = owner.stockpileEditor, GetCursorInfo
	local cursorKind, cursorItem = "spell", nil
	local received
	GetCursorInfo = function() return cursorKind, 9999, cursorItem end
	owner.stockpileEditor = {
		width = 600, height = 370,
		open = function(_, dock) mounted = dock; return true end,
		receive = function() received = cursorItem; return true end,
	}
	listeners["account-inventory"]()
	local width, height = host:GetSize()
	assert(not stockpileOption.hidden())
	stockpileOption.func()
	assert(mounted:IsVisible() and host:GetWidth() == math.max(width, 600)
		and host:GetHeight() == math.max(height, 393), "the Restock shortcut opens the same compact Stockpile editor")
	host.stockpileBack.scripts.OnClick()
	assert(ui:IsVisible() and host:GetWidth() == width and host:GetHeight() == height)
	do
		local screenWidth, screenHeight = UIParent:GetSize()
		local savedPoint = host.anchor
		UIParent:SetSize(1600, 900)
		UIParent.GetEffectiveScale = UIParent.GetScale
		host.GetEffectiveScale = host.GetScale
		local auction = CreateFrame("Frame", nil, UIParent)
		auction.GetRight = function(self) return self.right end
		auction.GetEffectiveScale = auction.GetScale
		auction.left, auction.right, auction.top, auction.bottom = 100, 1000, 950, 200
		auction:SetScale(0.8)
		assert(owner.OpenStockpile(nil, auction) and mounted:IsVisible() and host:GetParent() == UIParent)
		assert(host.anchor[2] == UIParent and host.anchor[4] == 810 and host.anchor[5] == 760,
			"Stockpile opens beside the scaled Auction House and keeps its own parent")
		auction:Hide()
		assert(mounted:IsVisible() and host.anchor[4] == 810, "closing Auction House leaves Stockpile in place")
		host.stockpileBack.scripts.OnClick()
		assert(host.anchor[1] == savedPoint[1] and host.anchor[2] == savedPoint[2]
			and host.anchor[4] == savedPoint[4] and host.anchor[5] == savedPoint[5] and ui:IsVisible(),
			"returning to Inventory restores its normal position")
		auction:Show()
		auction.left, auction.right = 800, 1700
		assert(owner.OpenStockpile(nil, auction) and host.anchor[4] == 30, "Stockpile can fit to the left of Auction House")
		host:Hide()
		assert(owner.Open() and host.anchor[1] == savedPoint[1], "closing Stockpile restores the Inventory anchor")
		UIParent:SetSize(screenWidth, screenHeight)
	end
	assert(host.stockpileButton:IsShown() and host.stockpileButton:GetText() == "Stockpile"
		and host.stockpileButton.anchor[2] == ui.mode and ui.search.anchor[2] == host.stockpileButton,
		"the Stockpile bridge installs the visible toolbar button independently of logistics actions")
	host.stockpileButton.scripts.OnReceiveDrag()
	assert(ui:IsVisible() and not received, "a non-item drag leaves Account Inventory and the cursor alone")
	cursorKind, cursorItem = "item", "|Hitem:9999:0:1|h[Exact item]|h"
	host.stockpileButton.scripts.OnReceiveDrag()
	assert(received == cursorItem and mounted:IsVisible() and host.stockpileBack:IsVisible(),
		"dropping on the Stockpile toolbar enters the embedded editor with the exact selected item")
	GetCursorInfo, owner.stockpileEditor = previousCursor, previousEditor
	host.stockpileBack.scripts.OnClick()
	assert(ui:IsVisible() and not host.stockpileButton:IsShown())
end
mail.tabs.storage.scripts.OnClick()
assert(not mailboxUI:IsShown() and ui:IsVisible(), "leaving the Inventory page hides only its own contents")
local alt = { id = "alt-profile", key = "Farmer-World", guid = "Player-1-2", roles = {} }
local other = { id = "second-profile", key = "Other-World", guid = "Player-1-3", roles = {} }
local current = characters[1]
current.key = "Current-World"
characters[2], characters[3] = alt, other
owner.GetCharacters = function() return characters end
local categorySettings = { herbs = category }
owner.GetCategorySettings = function(id) return categorySettings[id] end
owner.ListCategories = function()
	local entries = {}
	for id, settings in pairs(categorySettings) do entries[#entries + 1] = { id = id, name = settings.name } end
	return entries
end
owner.SetCategory = function(id, settings) categorySettings[id] = settings; return true end
owner.SetRole = function(id, role, enabled)
	assert(id == alt.id or id == other.id or id == current.id)
	local row = id == alt.id and alt or id == other.id and other or current
	row.roles[role] = enabled
	return true
end
assert(ns.Flux.Mail.OpenCharacterAssignments())
local assignments = mail.pages.assignments
local tabs, roles, roster, itemTypes = assignments.assignmentTabs, assignments.assignmentRoles,
	assignments.assignmentRoster, assignments.assignmentTypes
local function assignmentRow(list, id)
	for _, row in ipairs(list.rows) do
		if row:IsShown() and row.entry.id == id then row.scripts.OnClick(row); return end
	end
	error("Missing assignment row " .. id)
end
assert(assignments:IsShown() and assignments.assignmentHeading:GetText() == "Current-World · Current character",
	"Mail Storage opens the current character's visible role editor")
roles.checks.crafter.scripts.OnClick()
roles.checks.disenchant.scripts.OnClick()
assert(current.roles.crafter and not alt.roles.crafter)
assert(current.roles.disenchant and roles.checks.disenchant.checked
	and owner.GetCharacterRolePresentation(current)[2].label == "Disenchanter")
local secondaryRoles = owner.GetCharacterRolePresentation({roles = {fisher = true, cook = true, firstAid = true}})
assert(#secondaryRoles == 3 and secondaryRoles[1].secondaryProfession and secondaryRoles[2].secondaryProfession
	and secondaryRoles[3].secondaryProfession and secondaryRoles[3].icon == "Interface/Icons/Spell_Holy_SealOfSacrifice")
local roleTitle, roleHelp, roleTooltipOwner
GameTooltip = {
	SetOwner = function(_, frame) roleTooltipOwner = frame end,
	SetText = function(_, value) roleTitle = value end,
	AddLine = function(_, value) roleHelp = value end,
	Show = noop,
	IsOwned = function(_, frame) return roleTooltipOwner == frame end,
	Hide = function() roleTooltipOwner = nil end,
}
local bankerCheck = roles.checks.banker
bankerCheck.scripts.OnEnter(bankerCheck)
assert(bankerCheck:GetParent():GetWidth() == 124 and roleTitle == "General banker"
	and roleHelp:find("Myself via an alt", 1, true))
bankerCheck.scripts.OnLeave(bankerCheck)
assert(roleTooltipOwner == nil)
roles.checks.disenchant.scripts.OnEnter(roles.checks.disenchant)
assert(roleTitle == "Disenchanter" and roleHelp:find("disenchant gear", 1, true))
roles.checks.disenchant.scripts.OnHide(roles.checks.disenchant)
assert(roleTooltipOwner == nil)
GameTooltip = nil
owner.SetCharacterPreferences = function(id, group, priority)
	assert(id == current.id)
	current.group, current.priority = group, priority
	return true
end
roles.group.scripts.OnClick()
StaticPopupDialogs[popup.key].OnAccept({editBox = {GetText = function() return "Materials, 8" end}}, popup.data)
assert(current.group == "Materials" and current.priority == 8)
tabs.characters.scripts.OnClick()
roster.search:SetText("Farmer")
roster.search.scripts.OnTextChanged(roster.search)
assert(roster.rows[1].entry.id == alt.id and not roster.rows[2]:IsShown())
assignmentRow(roster, alt.id)
roles.checks.banker.scripts.OnClick()
roles.checks.gold.scripts.OnClick()
roles.checks.seller.scripts.OnClick()
roles.checks.buyer.scripts.OnClick()
assert(alt.roles.seller and alt.roles.buyer, "buyer and seller are independent selectable roles")
tabs.types.scripts.OnClick()
assignmentRow(itemTypes, "herbs")
assert(itemTypes.primary.enabled and not itemTypes.fallback.enabled, "an empty route can only start with a primary")
itemTypes.primary.scripts.OnClick()
assert(alt.roles.banker and alt.roles.gold and alt.roles.stockpile and category.destinations[1] == alt.id)
tabs.characters.scripts.OnClick()
assignmentRow(roster, other.id)
tabs.types.scripts.OnClick()
assignmentRow(itemTypes, "herbs")
assert(itemTypes.fallback.enabled)
itemTypes.fallback.scripts.OnClick()
assert(other.roles.stockpile and category.destinations[1] == alt.id and category.destinations[2] == other.id)
assert(itemTypes.earlier.enabled and not itemTypes.later.enabled)
itemTypes.earlier.scripts.OnClick()
assert(category.destinations[1] == other.id and itemTypes.later.enabled)
itemTypes.later.scripts.OnClick()
assert(category.destinations[1] == alt.id and category.destinations[2] == other.id)
itemTypes.assignedOnly.scripts.OnClick()
assert(itemTypes.rows[1]:IsShown() and itemTypes.rows[1].entry.id == "herbs" and not itemTypes.rows[2]:IsShown(),
	"the Stockpile editor can show only categories assigned to the selected character")
itemTypes.assignedOnly.scripts.OnClick()
assignmentRow(itemTypes, "mail-material-7-5")
itemTypes.primary.scripts.OnClick()
assert(categorySettings["mail-material-7-5"].include[1].subclass == 5)
MailFrameTab_OnClick(nil, 1)
drain()
MailFrameTab_OnClick(nil, 2)
drain()
local reopenedAltList
ns.Flux.MailStorage.ShowMailboxSend = function(_, reopen) if reopen then reopenedAltList = true end end
assert(ns.Flux.Mail.OpenCharacterAssignments({ key = alt.guid, address = "Farmer-World" }))
assert(assignments.assignmentHeading:GetText() == alt.key)
tabs.types.scripts.OnClick()
assignmentRow(itemTypes, "herbs")
itemTypes.remove.scripts.OnClick()
assert(#category.destinations == 1 and category.destinations[1] == other.id)
for _, frame in ipairs(frames) do
	if frame.parent == mail.pages.assignments and frame:GetText() == (BACK or "Back") then
		frame.scripts.OnClick()
		break
	end
end
assert(mail.pages.send:IsShown() and reopenedAltList, "Back returns directly to the Send Mail alt list")
assert(mail.tabs.send:GetText() == "Alt List" and mail.tabs.send:GetParent() == mail.nav)
local suspensions = 0
owner.SuspendStorageTransferContinuation = function() suspensions = suspensions + 1 end
mail.tabs.inventory.scripts.OnClick()
assert(suspensions == 1, "switching the sidebar tab stops automatic sending")
MailFrameTab_OnClick(nil, 1)
assert(suspensions == 2, "hiding the native Send tab stops automatic sending before deferred UI updates")
drain()
mail.tabs.send.scripts.OnClick()
drain()
assert(SendMailFrame:IsShown() and mail.pages.send:IsShown(), "the footer Alt List button opens native Send Mail and its recipients")
assert(ns.Flux.Mail.OpenCharacterAssignments({ address = "Stranger" }))
assert(not roles:IsShown() and roster:IsShown(), "an unmatched alt opens the character list without selecting another character")
mail.tabs.inventory.scripts.OnClick()
mailboxUI.options.menu()[1].func()
assert(assignments:IsShown() and not mailboxUI:IsShown(), "inventory options open the existing assignments page")
for _, frame in ipairs(frames) do
	if frame.parent == assignments and frame:GetText() == (BACK or "Back") then
		frame.scripts.OnClick()
		break
	end
end
assert(mail.pages.inventory:IsShown() and mailboxUI:IsShown(), "Back returns to the inventory that opened assignments")
events.MAIL_CLOSED()
assert(panelWidth == 338 and not mailboxUI:IsShown() and ui:IsVisible(),
	"closing the mailbox restores its native width and leaves the standalone viewer visible")

local registered, layouts, launcherOpens = 0, 0, 0
local skinListener, bagaMail
local existingBagaBank = CreateFrame("Frame")
local existingBankDetails = {regionType = "ButtonFrame", region = existingBagaBank, tags = {"bank"}}
local bagaBackpack = CreateFrame("Frame")
local bagaAll = CreateFrame("Button", nil, bagaBackpack)
local bagaBank = CreateFrame("Button", nil, bagaBackpack)
bagaBackpack.ButtonsManager = {cache = {allCharacters = bagaAll, bank = bagaBank}, Arrange = function()
	bagaAll:SetScript("OnClick", function() error("legacy Baganator selector") end)
	bagaBank:SetScript("OnClick", function() error("legacy Baganator bank") end)
end}
local previousSecureHook = hooksecurefunc
function hooksecurefunc(target, method, callback)
	if target ~= bagaBackpack.ButtonsManager then
		if previousSecureHook then return previousSecureHook(target, method, callback) end
		return
	end
	local original = target[method]
	target[method] = function(...)
		original(...)
		callback(...)
	end
end
Baganator = {API = {
	RegisterRegion = function(_, id, view, position, button)
		assert(id == "FluxUIAccountInventoryMail" and view == "backpack" and position == "bottom_left")
		bagaMail = button
		registered = registered + 1
	end,
	RequestLayoutUpdate = function() layouts = layouts + 1 end,
	Skins = {
		GetAllFrames = function()
			return {existingBankDetails, {regionType = "ButtonFrame", region = bagaBackpack, tags = {"backpack"}}}
		end,
		RegisterListener = function(listener) assert(not skinListener); skinListener = listener end,
	},
}}
C_AddOns = {IsAddOnLoaded = function(addon) return addon == "FluxLogistics" end}
do
	local skins = Baganator.API.Skins
	Baganator.API.Skins = nil
	events.ADDON_LOADED(nil, "Baganator")
	drain()
	assert(registered == 0 and layouts == 0, "an unavailable header API never adds a redundant inventory footer")
	Baganator.API.Skins = skins
end
events.ADDON_LOADED(nil, "Baganator")
events.ADDON_LOADED(nil, "Baganator")
drain()
hooksecurefunc = previousSecureHook
assert(registered == 0 and layouts == 0, "native Baganator header buttons replace the extra Account Inventory region")
C_AddOns.IsAddOnLoaded = function() return false end
events.ADDON_LOADED(nil, "Baganator")
drain()
assert(registered == 1 and layouts == 1 and bagaMail, "FluxUI supplies Mail in Baganator without FluxLogistics")
bagaBackpack.ButtonsManager:Arrange()
assert(not existingBagaBank.FluxAccountInventoryButton, "the existing Baganator bank has no extra inventory launcher")
skinListener(existingBankDetails)
assert(not existingBagaBank.FluxAccountInventoryButton, "observing the same Baganator bank keeps the footer clear")
local newBagaBank = CreateFrame("Frame")
skinListener({regionType = "ButtonFrame", region = newBagaBank, tags = {"bank"}})
assert(not newBagaBank.FluxAccountInventoryButton, "Baganator banks created after login have no extra inventory launcher")
local originalOpen = owner.Open
owner.Open = function(...)
	launcherOpens = launcherOpens + 1
	return originalOpen(...)
end
for _, provider in ipairs({"builtin", "syndicator"}) do
	owner.GetProviderPreference = function() return provider end
	bagaAll.scripts.OnClick()
	assert(ui:IsShown() and ui:GetParent() ~= mail.pages.inventory,
		"the Baganator All Characters button opens the standalone viewer through the provider facade")
end
assert(launcherOpens == 2, "Baganator uses the same opener with either provider preference")
bagaBackpack.lastCharacter = alt.key
bagaMail:SetParent(bagaBackpack)
bagaMail.scripts.OnClick(bagaMail)
assert(preferences.owner == alt.id and preferences.source == "mail", "Baganator Mail opens the displayed character's inbox inventory")
bagaBank.scripts.OnClick()
assert(preferences.owner == alt.id and preferences.source == "bank", "the Baganator header Bank button opens its selected character")
bagaBackpack.lastCharacter = current.key
bagaBank.scripts.OnClick()
assert(ui:IsShown() and ui:GetParent() == FluxUIAccountInventoryWindow and preferences.source == "bank"
	and preferences.owner == current.id, "the Baganator header Bank button also opens the current character")
preferences.source = nil
local skinned = 0
local bagHost = FluxUIAccountInventoryWindow
bagHost.Bg, bagHost.TopTileStreaks = {}, {}
bagHost.NineSlice = {GetRegions = function() return {} end}
Baganator.Skins = {AddFrame = function(kind, frame)
	assert(kind == "ButtonFrame" and frame == bagHost)
	skinned = skinned + 1
end}
events.ADDON_LOADED(nil, "Baganator")
drain()
assert(skinned == 1, "the shared bag viewer hands compatible chrome to the Baganator skin")

local requestedStock, openedCraft, menuOpens = 0, nil, 0
local existingMenu = MenuUtil.CreateContextMenu
MenuUtil.CreateContextMenu = function(...)
	menuOpens = menuOpens + 1
	return existingMenu(...)
end
local craft = {key = "potion:banker", crafterName = "Banker-World",
	item = {itemID = 9999, name = "Fixture potion", texture = 134400}}
owner.actions = {
	GetStockRequestReader = function(pooled, source)
		if pooled and not source then
			return function(row) return row == items[9999] and requestedStock or nil end
		end
	end,
	ClickStock = function(row, _, _, pooled, source, _, delta)
		assert(row == items[9999] and pooled and source == nil)
		requestedStock = math.max(0, requestedStock + delta)
		return true, "Request updated"
	end,
	ListCrafts = function() return {craft} end,
	OpenCraft = function(entry) openedCraft = entry end,
}
assert(owner.Open({query = "Item 9999"}))
local function displayedTile(view)
	for _, tile in ipairs(frames) do
		if tile.parent == (view or ui) and tile.group then return tile end
	end
end
local stockTile = assert(displayedTile())
stockTile.scripts.OnClick(stockTile, "LeftButton")
stockTile.scripts.OnClick(stockTile, "LeftButton")
assert(requestedStock == 2 and ui.status:GetText() == "Request updated")
assert(stockTile.request:GetText() == "2" and stockTile.request.anchor[1] == "TOPRIGHT"
	and stockTile.request.template == "NumberFontNormal" and stockTile.request.textColor[1] == 1 and stockTile.request.textColor[2] == 0.82
	and stockTile.count.template == "NumberFontNormalSmall", "the gold badge and the smaller stock count are separate")
stockTile.scripts.OnClick(stockTile, "RightButton")
assert(requestedStock == 1 and stockTile.request:GetText() == "1", "right-click removes one requested item")
stockTile.scripts.OnClick(stockTile, "RightButton")
assert(requestedStock == 0 and menuOpens == 0 and stockTile.request:GetText() == "")
requestedStock = 3
owner.RefreshStockDetails()
drain()
assert(stockTile.request:GetText() == "3", "an external order refreshes the visible badge")
events.MAIL_SHOW()
drain()
mail.tabs.inventory.scripts.OnClick()
assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "Item 9999"}))
stockTile = assert(displayedTile(mailboxUI))
assert(stockTile:GetWidth() == 36 and stockTile.request:GetText() == "3", "the mailbox uses larger icons and the same pending request")
IsShiftKeyDown = function() return true end
local originalLink, originalModified = stockTile.group.item.link, HandleModifiedItemClick
stockTile.group.item.link = "item:9999"
HandleModifiedItemClick = function() error("shift-click requests stock before the default chat link handler") end
stockTile.scripts.OnClick(stockTile, "LeftButton")
assert(requestedStock == 13 and stockTile.request:GetText() == "13", "Shift-left-click adds ten")
stockTile.scripts.OnClick(stockTile, "RightButton")
assert(requestedStock == 3 and stockTile.request:GetText() == "3", "Shift-right-click subtracts ten")
stockTile.group.item.link, HandleModifiedItemClick = originalLink, originalModified
stockTile.scripts.OnClick(stockTile, "RightButton")
IsShiftKeyDown = nil
assert(requestedStock == 0 and stockTile.request:GetText() == "", "subtracting below zero clears the shared request")
drain()
assert(displayedTile().request:GetText() == "", "the standalone badge updates without reopening either viewer")
assert(owner.Open({query = "Item 9999"}))
stockTile = assert(displayedTile())
assert(stockTile.request:GetText() == "")
IsAltKeyDown = function() return true end
stockTile.scripts.OnClick(stockTile, "RightButton")
IsAltKeyDown = nil
assert(menuOpens == 1, "Alt-right-click retains the item actions menu")
for _, choice in ipairs(ui.source.menu()) do if choice.text == "Crafts" then choice.func(); break end end
ui.search:SetText("Fixture potion")
ui.search.scripts.OnTextChanged(ui.search)
local craftTile = assert(displayedTile())
assert(craftTile.group.craft == craft and craftTile.group.quantity == 0
	and craftTile.request:GetText() == "" and ui.status:GetText() == "1 craft entries")
craftTile.scripts.OnClick(craftTile, "LeftButton")
assert(openedCraft == craft and requestedStock == 0, "a craft tile opens its recipe without placing a stock request")
local stockedCraft = {key = "stocked:banker", crafterName = "Banker-World",
	item = {itemID = 9999, name = "Item 9999", texture = 134400}}
local craftOnly = {key = "unstocked:banker", crafterName = "Banker-World",
	item = {itemID = 23001, name = "Fixture craft-only item", texture = 134400}}
owner.actions.ListCrafts = function() return {stockedCraft, craftOnly} end
local tooltips = 0
owner.actions.PaintCraftCooldown = function(tile, entry)
	tile.paintedCooldown = entry == stockedCraft and entry or nil
end
owner.actions.AddCraftCooldownTooltip = function(_, entry)
	assert(entry == stockedCraft)
	tooltips = tooltips + 1
end
local function tileFor(craftEntry, view)
	for _, tile in ipairs(frames) do
		if tile.parent == (view or ui) and tile.group and tile.group.craft == craftEntry then return tile end
	end
end
local queuedCrafts = 2
owner.actions.GetCraftQueueReader = function()
	return function(entry) return entry == stockedCraft and queuedCrafts or nil end
end
owner.actions.AdjustCraftQueue = function(entry, delta)
	assert(entry == stockedCraft)
	queuedCrafts = math.max(0, queuedCrafts + delta)
	return true
end
local withBaganator = Baganator
for _, provider in ipairs({"builtin", "syndicator"}) do
	Baganator = provider == "syndicator" and withBaganator or nil
	owner.GetProviderPreference = function() return provider end
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "Item 9999"}))
	local stocked, recipe = assert(tileFor(nil, mailboxUI)), assert(tileFor(stockedCraft, mailboxUI))
	assert(stocked.group.item == items[9999] and not stocked.craftLabel:IsShown())
	assert(recipe.craftLabel:IsShown() and recipe.craftLabel:GetText() == "Craft" and recipe.request:GetText() == "")
	assert(recipe.paintedCooldown == stockedCraft and not stocked.paintedCooldown)
	GameTooltip = {SetOwner = noop, SetText = noop, AddLine = noop, Show = noop}
	recipe.scripts.OnEnter(recipe)
	GameTooltip = nil
	assert(recipe.craftLabel.anchor[1] == "TOP" and recipe.craftBackground:IsShown()
		and not stocked.craftBackground:IsShown(), "craft badges match Account stock")
	assert(stocked.anchor[3] == -31 and mailboxUI.status:GetText() == "",
		"the grid starts just below search and the mailbox omits item and craft totals")
	queuedCrafts = 2
	owner.RefreshStockDetails()
	drain()
	assert(recipe.craftCount:GetText() == "2")
	recipe.scripts.OnClick(recipe, "LeftButton")
	assert(recipe.craftCount:GetText() == "3" and requestedStock == 0)
	for _ = 1, 3 do recipe.scripts.OnClick(recipe, "RightButton") end
	assert(queuedCrafts == 0 and recipe.craftCount:GetText() == "", "zero clears the queued craft badge")
	IsAltKeyDown = function() return true end
	recipe.scripts.OnClick(recipe, "LeftButton")
	IsAltKeyDown = nil
	assert(openedCraft == stockedCraft and requestedStock == 0, "Alt-click opens the existing recipe planner")
	assert(mailboxUI.gold:GetText():find("Account gold", 1, true))
	mailboxUI.search:SetText("craft-only")
	mailboxUI.search.scripts.OnTextChanged(mailboxUI.search)
	assert(not tileFor(nil, mailboxUI) and tileFor(craftOnly, mailboxUI), "search includes known recipes with zero inventory")
	assert(not recipe.paintedCooldown, "filtering clears cooldowns on reused and hidden tiles")
end
assert(tooltips == 2, "both bag-provider paths include the cooldown details")
do
	local formerName = craftOnly.item.name
	craftOnly.item.name = "A Item 9999"
	local function sortBy(label)
		for _, option in ipairs(mailboxUI.options.menu()) do
			if option.text == "Sort by" then
				for _, sort in ipairs(option.submenu()) do
					if sort.text == label then sort.func(); return end
				end
			end
		end
	end
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "Item 9999"}))
	sortBy("Name")
	local before = assert(tileFor(stockedCraft, mailboxUI))
	assert(before.paintedCooldown == stockedCraft)
	sortBy("Quantity")
	local after = assert(tileFor(stockedCraft, mailboxUI))
	assert(after ~= before and not before.paintedCooldown and after.paintedCooldown == stockedCraft,
		"sorting transfers the cooldown to the tile displaying the recipe and clears the previous tile")
	sortBy("Name")
	craftOnly.item.name = formerName
end
for _, provider in ipairs({"builtin", "syndicator"}) do
	Baganator = provider == "syndicator" and withBaganator or nil
	owner.GetProviderPreference = function() return provider end
	assert(owner.Open({query = "Item 9999"}))
	local recipe = assert(tileFor(stockedCraft), "standalone includes crafts by default")
	assert(recipe.paintedCooldown == stockedCraft)
	recipe.scripts.OnClick(recipe, "LeftButton")
	assert(recipe.craftCount:GetText() == "1")
	recipe.scripts.OnClick(recipe, "RightButton")
	assert(recipe.craftCount:GetText() == "")
end
assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "craft-only"}))
local showCrafting
for _, entry in ipairs(mailboxUI.options.menu()) do if entry.text == "Show crafting" then showCrafting = entry; break end end
assert(showCrafting and showCrafting.checked())
showCrafting.func()
assert(not showCrafting.checked() and not tileFor(craftOnly, mailboxUI))
showCrafting.func()
assert(tileFor(craftOnly, mailboxUI), "the option changes the mixed view without changing the source")
owner.actions = nil
characters[1].money, characters[2].money, characters[3].money = 30000, 20000, 10000
ns.Flux.Inventory.Ledger = {ReadCurrentMoney = function() return 40000 end}
assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = ""}))
assert(mailboxUI.gold:GetText():find("Account gold  7|TInterface/MoneyFrame/UI-GoldIcon", 1, true),
	"the account total uses current money and each observed alt")
local coin = ns.Flux.ItemWindow.FormatCoins
assert(coin(99999, true):find("99|TInterface/MoneyFrame/UI-CopperIcon", 1, true))
assert(not coin(100999, true):find("UI-CopperIcon", 1, true))
assert(coin(9999999, true):find("99|TInterface/MoneyFrame/UI-SilverIcon", 1, true))
assert(not coin(10009999, true):find("UI-SilverIcon", 1, true))
mailboxUI.scripts.OnSizeChanged(mailboxUI, 260, 370)
assert(mailboxUI.owner:GetWidth() + mailboxUI.source:GetWidth() + 6 == 244,
	"the two scope menus adapt to the same padded width as the item grid")
local visibleTiles, rightmost, lowest = 0, 0, 0
for _, tile in ipairs(frames) do
	if tile.parent == mailboxUI and tile.group then
		visibleTiles = visibleTiles + 1
		assert(tile:GetWidth() == 36 and tile:GetHeight() == 36)
		rightmost = math.max(rightmost, tile.anchor[2] + tile:GetWidth())
		lowest = math.max(lowest, -tile.anchor[3] + tile:GetHeight())
	end
end
assert(visibleTiles == 48 and math.abs(rightmost - 252) < 0.1 and math.abs(lowest - 348) < 0.1,
	"a 260-by-370 mailbox pane fills six by eight tiles with matching side padding and balance space")
assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "Item 9999", character = alt.key}))
assert(mailboxUI.gold:GetText():find("Gold  2|TInterface/MoneyFrame/UI-GoldIcon", 1, true),
	"selecting one character shows that character's balance")
ns.Flux.Inventory.PendingGold = {GetObservedGold = function(id) return id == alt.id and 50000 or 0 end}
listeners.inventory({regions = {pendingGold = true}})
assert(mailboxUI.gold:GetText():find("Gold  7|TInterface/MoneyFrame/UI-GoldIcon", 1, true)
	and mailboxUI.gold:GetText():find("(incl. mail)", 1, true) and alt.money == 20000,
	"confirmed mail changes the selected balance display without replacing its stored wallet")
assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = ""}))
assert(mailboxUI.gold:GetText():find("Account gold  12|TInterface/MoneyFrame/UI-GoldIcon", 1, true),
	"the account total retains gold that is in the mail")
do
	local ledger = ns.Flux.Inventory.Ledger
	ledger.GetDisplayWallet = function(_, cached, active, live) return active and live - 7030 or cached end
	ns.Flux.Inventory.PendingGold.GetObservedGold = function(id) return id == alt.id and 7000 or 0 end
	assert(owner.OpenAll())
	listeners.inventory({regions = {pendingGold = true}})
	local expected = "Account gold  " .. coin(69970, true) .. " (incl. mail)"
	assert(mailboxUI.gold:GetText() == expected and ui.gold:GetText() == expected,
		"both inventory windows apply the sender debit and recipient credit together")
	ns.Flux.Inventory.PendingGold.GetObservedGold = function() return 0 end
	listeners.inventory({regions = {pendingGold = true}})
	expected = "Account gold  " .. coin(62970, true)
	assert(mailboxUI.gold:GetText() == expected and ui.gold:GetText() == expected,
		"both views debit the sender before the gold is observed in the recipient's inbox")
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "", character = alt.key}))
	assert(mailboxUI.gold:GetText() == "Gold  " .. coin(20000, true), "selected balances exclude undelivered gold")
	alt.wallet = {money = 20000, observedAt = 101, identity = "mail-alias"}
	alt.money = 13000
	ledger.GetDisplayWallet = function(id, cached, active, live, observedAt)
		if id == alt.id and (not observedAt or observedAt <= 100) then return math.min(cached, 13000) end
		return active and live or cached
	end
	ledger.GetCharacterIdentity = function(key) return key end
	ns.Flux.Inventory.PendingGold.GetObservedGold = function(_, id) return id == "mail-alias" and 1000 or 0 end
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "", character = alt.key}))
	assert(mailboxUI.gold:GetText() == "Gold  " .. coin(21000, true) .. " (incl. mail)",
		"the latest provider wallet and matching observed mailbox cash override a stale debit")
	assert(owner.OpenAll())
	assert(ui.gold:GetText() == "Account gold  " .. coin(71000, true) .. " (incl. mail)",
		"the standalone inventory uses the same wallet observation")
	alt.wallet, alt.money = nil, 20000
	ledger.GetDisplayWallet, ledger.GetCharacterIdentity = nil, nil
end
do
	local originalTimers, originalTime = C_Timer, GetServerTime
	local now, expirations = 100, {}
	GetServerTime = function() return now end
	C_Timer = {NewTimer = function(delay, callback)
		local timer = {at = now + delay, callback = callback, Cancel = function(self) self.cancelled = true end}
		expirations[#expirations + 1] = timer
		return timer
	end}
	ns.Flux.Inventory.PendingGold.GetObservedGold = function(id)
		if id == alt.id and now < 105 then return 10000, 105 end
		if id == current.id and now < 110 then return 20000, 110 end
		return 0
	end
	assert(owner.OpenAll() and owner.ShowMailboxInventory(mail.pages.inventory, {query = ""}))
	assert(#expirations == 2 and expirations[1].at == 105 and expirations[2].at == 105,
		"each visible inventory schedules one refresh at its earliest inbox gold expiry")
	listeners.inventory({regions = {pendingGold = true}})
	assert(#expirations == 2, "an unchanged expiry does not rearm the views")
	owner.GetStandaloneWindow():Hide()
	assert(expirations[1].cancelled and not expirations[2].cancelled, "closing a view cancels only its own expiry")
	local snapshots = #scopes
	now = 105
	expirations[2].callback()
	assert(#scopes == snapshots and #expirations == 3 and expirations[3].at == 110,
		"expiration repaints the gold and schedules the next deadline without a new inventory snapshot")
	assert(mailboxUI.gold:GetText() == "Account gold  " .. coin(90000, true) .. " (incl. mail)")
	now = 110
	expirations[3].callback()
	assert(#expirations == 3 and mailboxUI.gold:GetText() == "Account gold  " .. coin(70000, true),
		"an open view removes expired inbox gold and clears the mail suffix")
	C_Timer, GetServerTime = originalTimers, originalTime
	assert(owner.OpenAll())
end
ns.Flux.Inventory.PendingGold = nil
do
	local originalTimers, originalTime, originalSnapshot = C_Timer, GetServerTime, owner.Snapshot
	local now, deadlines = 100, {}
	GetServerTime = function() return now end
	C_Timer = {NewTimer = function(delay, callback)
		local entry = {at = now + delay, callback = callback, Cancel = function(self) self.cancelled = true end}
		deadlines[#deadlines + 1] = entry
		return entry
	end}
	owner.Snapshot = function(_, changed)
		scopes[#scopes + 1] = changed or {}
		local rows = {}
		if now < 105 then rows[#rows + 1] = {itemID = 800, name = "Expires first", source = "mail", quantity = 1} end
		if now < 110 then rows[#rows + 1] = {itemID = 801, name = "Expires second", source = "storage", quantity = 1} end
		return {items = rows, characters = characters, sources = {mail = true, storage = true},
			nextItemExpiry = now < 105 and 105 or now < 110 and 110 or nil}
	end
	assert(owner.OpenAll() and owner.ShowMailboxInventory(mail.pages.inventory, {query = ""}))
	assert(#deadlines == 1 and deadlines[1].at == 105, "both visible views share one attachment expiry timer")
	listeners.inventory({regions = {bags = true}})
	drain()
	assert(#deadlines == 1, "an unchanged attachment deadline is retained")
	local before = #scopes
	now = 105
	deadlines[1].callback()
	drain()
	assert(#scopes == before + 1 and scopes[#scopes].mail and scopes[#scopes].storage
		and displayedTile().group.item.itemID == 801 and displayedTile(mailboxUI).group.item.itemID == 801,
		"one incremental observation removes expired attachments from both views")
	assert(#deadlines == 2 and deadlines[2].at == 110)
	owner.GetStandaloneWindow():Hide()
	assert(not deadlines[2].cancelled, "the mailbox view keeps the remaining expiry wake")
	owner.HideMailboxInventory()
	assert(deadlines[2].cancelled, "closing the last view cancels the shared wake")
	C_Timer, GetServerTime, owner.Snapshot = originalTimers, originalTime, originalSnapshot
	assert(owner.OpenAll() and owner.ShowMailboxInventory(mail.pages.inventory, {query = ""}))
end
assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "Item 9999", character = alt.key}))
assert(tileFor(nil, mailboxUI) and not tileFor(stockedCraft, mailboxUI), "inventory continues to work independently of FluxLogistics")
Baganator = nil
ContainerFrameCombinedBags = CreateFrame("Frame", "ContainerFrameCombinedBags")
ContainerFrame1 = CreateFrame("Frame", "ContainerFrame1")
BankFrame = CreateFrame("Frame", "BankFrame")
events.ADDON_LOADED(nil, "Blizzard_UIPanels_Game")
local nativeBagButton = assert(ContainerFrameCombinedBags.FluxAccountInventoryButton)
local nativeBankButton = assert(BankFrame.FluxAccountInventoryButton)
local nativeBagBank = assert(ContainerFrameCombinedBags.FluxAccountInventoryBank)
local nativeBagMail = assert(ContainerFrameCombinedBags.FluxAccountInventoryMail)
nativeBagBank.scripts.OnClick()
assert(preferences.owner == current.id and preferences.source == "bank")
nativeBagMail.scripts.OnClick()
assert(preferences.owner == current.id and preferences.source == "mail")
assert(ContainerFrame1.FluxAccountInventoryButton and nativeBagButton:GetParent() == ContainerFrameCombinedBags)
owner.SetNativeBagHeaderLauncher(ContainerFrameCombinedBags, true)
assert(not nativeBagButton:IsShown() and not nativeBagBank:IsShown() and not nativeBagMail:IsShown()
	and nativeBankButton:IsShown(), "the integrated bag header replaces the fallback bag launchers")
owner.SetNativeBagHeaderLauncher(ContainerFrameCombinedBags, false)
assert(nativeBagButton:IsShown(), "removing the header launcher restores the fallback")
local lateBag = CreateFrame("Frame")
owner.SetNativeBagHeaderLauncher(lateBag, true)
assert(not owner.CreateOpenButton(lateBag, 162):IsShown(), "a late combined-bag button honors an installed header icon")
events.BANKFRAME_OPENED()
assert(BankFrame.FluxAccountInventoryButton == nativeBankButton,
	"native combined bags, separate backpack and bank expose one launcher per host")
local getSpace, queryInventory = owner.GetCharacterSpace, owner.Query
local bankFlags = {}
local boundBankItem = {itemID = 21000, name = "Bound bank item", source = "bank", quantity = 1, soulbound = true}
owner.GetCharacterSpace = function(key)
	if key == other.key then return end
	return 4, key == current.key and 0 or 12
end
owner.Query = function(snapshot, filters)
	if filters.source == "bank" then
		bankFlags[#bankFlags + 1] = filters.showSoulbound == true
		return queryInventory({items = {boundBankItem}}, filters)
	end
	return queryInventory(snapshot, filters)
end
preferences.showSoulbound, preferences.source, preferences.query = false, "bags", "old search"
nativeBankButton.scripts.OnClick()
assert(ui:IsShown() and ui:GetParent() == bagHost and preferences.source == "bank" and preferences.owner == current.id
	and ui.search:GetText() == "" and ui.status:GetText():find("Free bank slots 0", 1, true)
	and bankFlags[#bankFlags] and preferences.showSoulbound == false,
	"the current bank displays its free slots and defaults to including soulbound items only in that view")
assert(tileFor(nil) and tileFor(nil).group.item == boundBankItem, "bound bank stock is shown in the current character's grid")
for _, choice in ipairs(ui.options.menu()) do
	if choice.text == "Show soulbound items" then
		assert(choice.checked())
		choice.func()
		assert(not choice.checked() and not tileFor(nil))
		choice.func()
		break
	end
end
assert(owner.OpenBank(alt.key) and preferences.owner == alt.id and preferences.source == "bank"
	and ui.status:GetText():find("Free bank slots 12", 1, true) and not bankFlags[#bankFlags] and not tileFor(nil),
	"an explicit alt opens that bank and preserves the normal soulbound filter")
assert(not owner.OpenBank("Unknown-Realm") and preferences.owner == alt.id,
	"unknown characters leave the selected bank unchanged")
do
	local toggle = menuEntry(ui.options.menu(), "Show soulbound items")
	toggle.func()
	assert(toggle.checked() and tileFor(nil) and preferences.characterSoulbound[alt.id] == true
		and preferences.showSoulbound == false, "the selected character's toggle does not change the account default")
	assert(owner.OpenBank(other.key) and not tileFor(nil), "another character still uses the default")
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {character = alt.key, source = "bank", query = ""})
		and tileFor(nil, mailboxUI),
		"the same character's choice follows the inventory into the mailbox")
	assert(owner.OpenBank(alt.key) and tileFor(nil), "returning to the standalone character view keeps its choice")
	menuEntry(ui.options.menu(), "Show soulbound items").func()
	assert(owner.OpenAll())
	menuEntry(ui.options.menu(), "Show soulbound items").func()
	assert(preferences.showSoulbound == true and owner.OpenBank(alt.key) and not tileFor(nil),
		"an explicit per-character hide overrides the account-wide show preference")
	preferences.showSoulbound = false
end
assert(owner.OpenBank(other.key) and ui.status:GetText():find("Free bank slots Unknown", 1, true),
	"an unopened bank with no observed capacity is not shown as full")
owner.GetCharacterSpace, owner.Query = getSpace, queryInventory
preferences.source = nil
nativeBagButton.scripts.OnClick()
local standaloneHost = ui:GetParent()
local assignmentsButton
for _, frame in ipairs(frames) do
	if frame:GetParent() == standaloneHost and frame:GetText() == "Assignments" then assignmentsButton = frame; break end
end
assert(assignmentsButton and ui:IsShown(), "the native bag launcher opens the shared standalone viewer")
assignmentsButton.scripts.OnClick()
assert(standaloneHost.assignments:IsShown() and not ui:IsShown()
	and standaloneHost.assignments.assignmentHeading:GetText() == "Current-World · Current character")
assert(owner.Open() and ui:IsShown() and not standaloneHost.assignments:IsShown())
preferences.owner, preferences.source, preferences.query = "banker", "bank", "saved search"
preferences.faction, preferences.realm, preferences.group, preferences.category, preferences.role =
	"Alliance", "Realm", "Group", "herbs", "banker"
assert(owner.OpenAll() and ui.owner:GetText() == "All characters" and ui.source:GetText() == "All inventory"
	and ui.search:GetText() == "" and not preferences.faction and not preferences.realm and not preferences.group
	and not preferences.category and not preferences.role, "the All Characters launcher opens the whole account inventory")
assert(owner.Open({query = ""}))
ui.scripts.OnSizeChanged(ui, 760, 585)
local resizedTiles = 0
for _, tile in ipairs(frames) do
	if tile.parent == ui and tile.group then resizedTiles = resizedTiles + 1 end
end
assert(resizedTiles > 72 and resizedTiles <= 180, "enlarging the bag viewer uses the available space for more items")
local resizedFrames = #frames
ui.scripts.OnSizeChanged(ui, 535, 268)
ui.scripts.OnSizeChanged(ui, 760, 585)
assert(#frames == resizedFrames, "repeated resizes reuse the expanded bounded tile pool")
local dragHandle
for _, frame in ipairs(frames) do
	if frame:GetParent() == standaloneHost and frame.scripts.OnDragStart then dragHandle = frame; break end
end
assert(dragHandle and dragHandle:GetFrameLevel() > ui:GetFrameLevel()
	and dragHandle.points[2][2] == assignmentsButton, "the title drag handle sits above the body and stops before Assignments")
local moving, dragX, dragY
function standaloneHost:StartMoving() moving = true end
function standaloneHost:StopMovingOrSizing() moving = false end
function standaloneHost:GetCenter() return dragX, dragY end
function UIParent:GetCenter() return 900, 500 end
dragHandle.scripts.OnDragStart(dragHandle)
assert(moving)
dragX, dragY = 940, 470
dragHandle.scripts.OnDragStop(dragHandle)
assert(not moving and preferences.x == 40 and preferences.y == -30, "releasing the title saves the position")
dragHandle.scripts.OnDragStart(dragHandle)
dragX, dragY = 850, 560
standaloneHost:Hide()
assert(not moving and not ui:IsShown() and preferences.x == -50 and preferences.y == 60,
	"closing the window during a drag stops movement and saves the position")
Baganator = withBaganator
do (function()
	local originalQuery = owner.Query
	local group = {item = {itemID = 100, name = "Fixture postal bundle"}, quantity = 18, stacks = {
		{source = "mail", quantity = 3}, {source = "storage", quantity = 4}, {source = "transit", quantity = 11},
	}}
	owner.Query = function() return {group} end
	assert(owner.OpenAll())
	local tile
	for _, frame in ipairs(frames) do
		if frame.parent == ui and frame.group == group then tile = frame; break end
	end
	assert(tile and tonumber(tile.count:GetText()) == 18 and not tile.mailTag,
		"normal mail, storage and in-transit stock share the standard item tile")
	local lines = {}
	GameTooltip = {SetOwner = noop, SetText = noop, Show = noop,
		AddLine = function(_, line) lines[#lines + 1] = line end}
	tile.scripts.OnEnter(tile)
	assert(#lines == 0, "mail and transit stock use the standard item tooltip without extra source lines")
	group.quantity, group.stacks = 4, {{source = "storage", quantity = 4}}
	assert(owner.OpenAll() and tonumber(tile.count:GetText()) == 4 and not tile.mailTag,
		"storage still contributes stock without an item badge")
	lines = {}
	tile.scripts.OnEnter(tile)
	assert(#lines == 0, "storage-only items use the standard item tooltip")
	GameTooltip, owner.Query = nil, originalQuery
end)() end
do (function()
	local actions = owner.actions
	local previousName = alt.name
	alt.name = "Farmer"
	owner.actions = {ListCrafts = function() return {} end}
	events.MAIL_SHOW()
	drain()
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {all = true, query = ""}))
	local function option(label)
		for _, entry in ipairs(mailboxUI.options.menu()) do if entry.text == label then return entry end end
	end
	for _, entry in ipairs(option("Sort by").submenu()) do
		if entry.text == "Quality" then entry.func(); break end
	end
	if not option("Physical slots").checked() then option("Physical slots").func() end
	if option("Show crafting").checked() then option("Show crafting").func() end
	if not option("Show soulbound items").checked() then option("Show soulbound items").func() end
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {query = "Item 9999", character = alt.key, source = "bank"}))
	if not option("Show soulbound items").checked() then option("Show soulbound items").func() end
	assert(mailboxPreferences.sort == "quality" and mailboxPreferences.physical and not mailboxPreferences.showCrafting,
		"the compact controls update saved preferences directly")
	events.MAIL_CLOSED()
	events.MAIL_SHOW()
	drain()
	assert(owner.ShowMailboxInventory(mail.pages.inventory))
	assert(mailboxUI.sort:GetText() == "Quality" and option("Physical slots").checked()
		and option("Show soulbound items").checked()
		and mailboxUI.owner:GetText() == alt.name and mailboxUI.source:GetText() == "Character bank"
		and mailboxUI.search:GetText() == "Item 9999", "reopening the mailbox restores the view and its filters")
	assert(preferences.sort ~= "quality", "the mailbox sort stays independent of the standalone view")
	assert(owner.ShowMailboxInventory(mail.pages.inventory, {all = true, query = "", source = "crafts"}))
	events.MAIL_CLOSED()
	owner.actions = nil
	events.MAIL_SHOW()
	drain()
	assert(owner.ShowMailboxInventory(mail.pages.inventory)
		and mailboxPreferences.source == "crafts" and mailboxUI.source:GetText() == "All items",
		"temporarily missing crafting support does not erase the saved source")
	owner.actions, alt.name = actions, previousName
end)() end
do
	local oldEnum = Enum
	Enum = {PlayerInteractionType = {MailInfo = 17}}
	events.MAIL_CLOSED()
	ns.Flux.Mail.Inbox.Observe("session-check", noop)
	events.PLAYER_INTERACTION_MANAGER_FRAME_SHOW(nil, 17)
	events.PLAYER_INTERACTION_MANAGER_FRAME_HIDE(nil, 17)
	local before = headers
	drain()
	assert(not mail:IsShown() and not ns.Flux.Mail.Inbox.GetSnapshot() and headers == before,
		"interaction close cancels the queued inbox scan and hides the expanded view")
	ns.Flux.Mail.Inbox.Observe("session-check", nil)
	Enum = oldEnum
end
do (function()
	local showing, polls, stopped, woke = false, 0, 0, 0
	local ticker
	ns.Flux.Timer.NewTicker = function(delay, tick)
		assert(not ticker and delay > 0.1)
		ticker = {Tick = tick, Cancel = function(self) self.cancelled = true end}
		return ticker
	end
	TSM_API = {IsUIVisible = function(kind)
		assert(kind == "MAILING")
		polls = polls + 1
		return showing
	end}
	owner.SuspendStorageTransferContinuation = function() stopped = stopped + 1 end
	ns.Flux.MailStorage.WakeSupplyCollection = function() woke = woke + 1 end
	events.MAIL_SHOW()
	drain()
	assert(ticker and not ticker.cancelled and mail:IsShown() and MailFrame:GetWidth() == 630,
		"loading TSM leaves Flux Mail expanded when TSM's own mailing UI is hidden")
	MailFrameTab_OnClick(nil, 2)
	drain()
	assert(ns.Flux.Mail.IsExpandedSendActive(), "an inactive TSM surface allows normal Flux compose dispatch")
	local beforeHandoff = stopped
	showing = true
	assert(not ns.Flux.Mail.IsExpandedSendActive(), "dispatch checks the live owner before the next timer pulse")
	ticker.Tick()
	drain()
	assert(not mail:IsShown() and not launcher:IsShown() and not native and stopped == beforeHandoff + 1
		and MailFrame:GetWidth() == 338 and MailFrameTab1:IsShown() and MailFrameTab2:IsShown(),
		"visible TSM restores the native layout without changing the saved preference or tabs")
	assert(not ns.Flux.Mail.OpenMailboxTransfers(true))
	SlashCmdList.FLUXMAILVIEW()
	assert(not mail:IsShown() and not native, "manual entry points yield while TSM is visible")
	ticker.Tick()
	assert(stopped == beforeHandoff + 1, "the owner transition suspends dispatch once")
	showing = false
	ticker.Tick()
	drain()
	assert(mail:IsShown() and not native and woke == 1,
		"releasing TSM returns to the saved expanded view and wakes deferred stock collection")
	nativeButton.scripts.OnClick()
	showing = true
	ticker.Tick()
	assert(not launcher:IsShown() and native)
	showing = false
	ticker.Tick()
	assert(launcher:IsShown() and native and not mail:IsShown(), "TSM also respects a saved Native Mail preference")
	events.MAIL_CLOSED()
	assert(ticker.cancelled and not launcher:IsShown() and polls > 0, "closing the mailbox ends ownership polling")
	TSM_API = nil
	ns.Flux.Timer.NewTicker = nil
end)() end
do (function()
	local function FindButton(parent, text)
		for _, frame in ipairs(frames) do
			if frame.parent == parent and frame:GetText() == text and frame.scripts.OnClick then return frame end
		end
	end
	native = false
	events.MAIL_SHOW()
	drain()
	assert(ns.Flux.Mail.OpenMailboxTransfers())
	local button = assert(FindButton(mail.pages.transfers, "Logistics"))
	assert(not button:IsShown() and not mail.pages.logistics:IsShown(),
		"the Transfers page has no logistics entry before the optional bridge supplies work")

	local rows, seen = {}, nil
	local previousActions, bridge = owner.actions, {}
	owner.actions = bridge
	bridge.ListMailboxLogisticsActions = function() return rows end
	bridge.ProcessMailboxLogisticsAction = function(row)
		seen = row
		if row ~= rows[1] then return false, "The order changed.", "action-changed" end
		MailFrameTab_OnClick(nil, 2)
		return true, "Draft prepared."
	end
	local first = {phase = "prepare-mail", orderID = 29, itemID = 1, quantity = 5, recipient = "Buyer-Realm"}
	rows[1] = first
	local pending = #timers
	ns.Flux.Mail.NotifyLogisticsOrdersChanged()
	ns.Flux.Mail.NotifyLogisticsOrdersChanged()
	assert(#timers == pending + 1, "order updates coalesce while the Transfers pane is visible")
	drain()
	assert(button:IsShown())
	button.scripts.OnClick()
	local page = mail.pages.logistics
	assert(page:IsShown())
	local prepare, label, feedback
	for _, frame in ipairs(frames) do
		if frame.parent and frame.parent.parent == page and frame:GetText() == "Prepare" then prepare = frame end
		if frame.parent and frame.parent.parent == page and frame:GetText() == "5 × Item 1" then label = frame end
	end
	assert(prepare and label, "the current actor's tracked quantity and action appear in the same mailbox")
	rows[1] = {phase = "prepare-mail", orderID = 29, itemID = 1, quantity = 4, recipient = "Buyer-Realm"}
	prepare.scripts.OnClick()
	for _, frame in ipairs(frames) do
		if frame.parent == page and frame:GetText() == "The order changed." then feedback = frame end
	end
	assert(seen == first and feedback, "an older displayed row is passed intact for live validation")
	prepare.scripts.OnClick()
	drain()
	assert(seen == rows[1] and feedback:GetText() == "Draft prepared." and SendMailFrame:IsShown() and page:IsShown(),
		"staging opens Blizzard Send Mail and keeps the selected logistics page accessible")
	rows = {}
	ns.Flux.Mail.NotifyLogisticsOrdersChanged()
	drain()
	assert(not prepare.parent:IsShown())
	assert(FindButton(page, BACK or "Back")).scripts.OnClick()
	assert(not button:IsShown(), "finished orders leave no empty logistics entry in Transfers")
	owner.actions = previousActions
	events.MAIL_CLOSED()
end)() end
do (function()
	local previous = {
		plan = owner.GetStorageTransferPlan, begin = owner.BeginStorageTransfer, stage = owner.StageNextStorageParcel,
		groups = owner.GetStorageTransferGroups, print = ns.Flux.Print,
	}
	local active = {parcels = {{recipient = "Firstbank", quantity = 1, stacks = {}}}}
	local plan = {quantity = 4, excluded = 0, covered = 0, copper = 0, parcels = {
		{recipient = "Nextbank", direct = true, quantity = 4, covered = 0, copper = 0,
			stacks = {{link = "Reviewed reagent", quantity = 4}}},
	}}
	local savedID, printed
	owner.GetStorageTransferPlan = function() return active, 1 end
	owner.BeginStorageTransfer = function(approved)
		assert(approved == plan)
		savedID = 42
		return true, "queued"
	end
	owner.StageNextStorageParcel = function() error("waiting transfer attempted to stage") end
	owner.GetStorageTransferGroups = function(candidate)
		assert(candidate == plan)
		return {{recipient = "Nextbank", quantity = 4, parcels = 1, stacks = 1, covered = 0,
			items = {{link = "Reviewed reagent", quantity = 4}}}}
	end
	ns.Flux.Print = function(message) printed = message end
	owner.ShowStorageTransferPreview(plan, 1)
	assert(popup.key == "FLUXUI_STORAGE_TRANSFER" and popup.body:find("Nextbank", 1, true))
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	assert(savedID == 42 and printed:find("earlier transfer", 1, true) and owner.GetStorageTransferPlan() == active)
	owner.GetQueuedStorageTransferCount = function() return savedID and 1 or 0 end
	owner.ListQueuedStorageTransfers = function()
		return savedID and {{id = savedID, recipient = "Nextbank", recipientCount = 1, quantity = 4, parcelCount = 1}} or {}
	end
	owner.GetQueuedStorageTransfer = function(id) if savedID == id then return plan end end
	owner.CancelQueuedStorageTransfer = function(id)
		assert(id == savedID)
		savedID = nil
		return true
	end
	native = false
	events.MAIL_SHOW()
	drain()
	assert(ns.Flux.Mail.OpenMailboxTransfers())
	local waiting = assert(FluxMailWaitingTransfers)
	assert(waiting:IsShown() and waiting:GetText() == "Waiting transfers (1)")
	local entry = waiting.menu()[1]
	assert(entry.submenuId == 42 and entry.text:find("Nextbank", 1, true))
	entry.submenu[1].func()
	assert(popup.key == "FLUXUI_INSPECT_QUEUED_TRANSFER" and popup.body:find("Reviewed reagent", 1, true)
		and owner.GetStorageTransferPlan() == active)
	entry.submenu[2].func()
	assert(popup.key == "FLUXUI_CANCEL_QUEUED_TRANSFER" and savedID == 42)
	StaticPopupDialogs[popup.key].OnAccept({}, popup.data)
	mail.pages.transfers:Refresh()
	assert(not waiting:IsShown() and owner.GetStorageTransferPlan() == active)
	owner.GetQueuedStorageTransferCount, owner.ListQueuedStorageTransfers = nil, nil
	owner.GetQueuedStorageTransfer, owner.CancelQueuedStorageTransfer = nil, nil
	owner.GetStorageTransferPlan, owner.BeginStorageTransfer, owner.StageNextStorageParcel = previous.plan, previous.begin, previous.stage
	owner.GetStorageTransferGroups, ns.Flux.Print = previous.groups, previous.print
	events.MAIL_CLOSED()
end)() end
do (function()
	local previousErrors = UIErrorsFrame
	local errors, nativeCalls = 0, 0
	UIErrorsFrame = {AddMessage = function(_, message)
		assert(message == "Increase the available screen space to send queued attachments.")
		errors = errors + 1
	end}
	UIParent:SetSize(900, 700)
	UIParent.bottom = 0
	UIParent.GetEffectiveScale = UIParent.GetScale
	MailFrame.GetEffectiveScale = MailFrame.GetScale
	function MailFrame:GetLeft() return self.left / self:GetScale() end
	function MailFrame:GetTop() return self.top / self:GetScale() end
	MailFrame.left, MailFrame.top = 40, 650
	nativeSlots, selectedStacks = {}, {}
	native = false
	events.MAIL_SHOW()
	drain()
	MailFrameTab_OnClick(nil, 2)
	drain()
	local queued = assert(FluxUIQueuedMailSendButton)
	SendMailMailButton.IsEnabled = function() return true end
	SendMailMailButton.Click = function() nativeCalls = nativeCalls + 1 end
	owner.CanFundQueuedDraft = function(count) return count == 1 end
	SendMailNameEditBox:SetText("Typed-Realm")
	nativeSlots[1] = "Native attachment"
	selectedStacks[1] = {quantity = 5, itemID = 5, link = "|Hitem:5|h[Cloth]|h"}
	events.MAIL_SEND_INFO_UPDATE()
	drain()
	assert(mail:IsShown() and queued:IsShown() and MailFrame:GetWidth() == 630)

	UIParent:SetSize(610, 700)
	local pending = #timers
	events.DISPLAY_SIZE_CHANGED()
	events.UI_SCALE_CHANGED()
	assert(#timers == pending + 1, "display and scale changes share a single pending mailbox update")
	drain()
	assert(mail:IsShown() and queued:IsShown() and not native and MailFrame:GetScale() == 0.893
		and MailFrame:GetWidth() == 630 and MailFrame:GetHeight() == 512 and panelWidth == 630
		and nativeSlots[1] and #selectedStacks == 1 and nativeCalls == 0,
		"a moderate width reduction fits the same expanded layout without losing or sending the draft")
	queued.scripts.OnClick()
	assert(nativeCalls == 1, "typed-recipient Send remains available at the fitted scale")

	UIParent:SetSize(520, 700)
	events.DISPLAY_SIZE_CHANGED()
	drain()
	assert(not mail:IsShown() and not launcher:IsShown() and not native
		and MailFrame:GetWidth() == 338 and MailFrame:GetHeight() == 458 and MailFrame:GetScale() == 1 and panelWidth == 338
		and SendMailFrame:IsShown() and MailFrameTab1:IsShown() and MailFrameTab2:IsShown(),
		"a viewport below the readable bound restores the original native size, scale and tabs")
	queued.scripts.OnClick()
	assert(queued:IsShown() and queued.enabled and errors == 1 and nativeCalls == 1
		and nativeSlots[1] and #selectedStacks == 1,
		"a temporary fallback preserves native attachments and blocks a partial send of the larger queue")

	local tsmVisible = true
	TSM_API = {IsUIVisible = function(kind) return tsmVisible and kind == "MAILING" end}
	events.ADDON_LOADED(nil, "TradeSkillMaster")
	assert(not queued:IsShown() and SendMailMailButton:GetAlpha() == 0.85 and not mail:IsShown(),
		"an external owner takes precedence over the viewport fallback")
	tsmVisible = false
	events.DISPLAY_SIZE_CHANGED()
	drain()
	assert(queued:IsShown() and not mail:IsShown() and not native,
		"when the external owner yields, the narrow viewport still protects the queued draft")
	TSM_API = nil

	UIParent:SetSize(900, 700)
	events.DISPLAY_SIZE_CHANGED()
	drain()
	assert(mail:IsShown() and queued:IsShown() and MailFrame:GetWidth() == 630 and MailFrame:GetHeight() == 512
		and MailFrame:GetScale() == 1 and SendMailNameEditBox:GetText() == "Typed-Realm" and #selectedStacks == 1)
	queued.scripts.OnClick()
	assert(nativeCalls == 2, "the intact queued draft can use the normal Send action when expanded fits again")

	-- A saved WindowMover scale remains authoritative for Native Mail. Its
	-- SetPoint and SetScale hooks run during panel positioning in this fixture.
	local previousOptions, previousPosition = FluxOptions, UpdateUIPanelPositions
	local moverDB = {enabled = true, scaleEnabled = true, saveScale = true, frames = {MailFrame = {scale = 1.15}}}
	FluxOptions = { GetWindowMoverDB = function() return moverDB end }
	ns.Flux.WindowMover = {
		IsFrame = function(frame) return frame == MailFrame end,
		IsBlacklisted = function() return false end,
		FindDragHandles = function() return {} end,
		ShouldSkip = function() return false end,
		Resolve = function() return MailFrame end,
	}
	Load("WindowMover/Engine.lua")
	assert(ns.Flux.WindowMover.Attach({name = "MailFrame", drag = "frame"}))
	function UpdateUIPanelPositions(frame)
		previousPosition(frame)
		frame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", frame:GetLeft(), 0)
	end
	UIParent:SetSize(610, 700)
	events.DISPLAY_SIZE_CHANGED()
	drain()
	assert(mail:IsShown() and MailFrame:GetScale() == 0.893 and moverDB.frames.MailFrame.scale == 1.15,
		"the temporary fit and panel offset coexist with the saved mover scale")
	MailFrameTab_OnClick(nil, 1)
	drain()
	assert(mail:IsShown() and MailFrame:GetWidth() == 630 and MailFrame:GetHeight() == 512 and MailFrame:GetScale() == 0.893,
		"Inbox and Send Mail use the same fitted dimensions")
	MailFrameTab_OnClick(nil, 2)
	drain()
	nativeButton.scripts.OnClick()
	assert(native and launcher:IsShown() and MailFrame:GetScale() == 1.15,
		"switching to Native restores the saved scale without overwriting it")

	launcher.scripts.OnClick()
	drain()
	MailFrame.left = 300
	MailFrame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 300, 0)
	drain()
	assert(not mail:IsShown() and not native and MailFrame:GetScale() == 1.15,
		"moving toward the screen edge rechecks fit and leaves the preference intact")
	selectedStacks[1] = nil
	events.MAIL_SEND_INFO_UPDATE()
	drain()
	assert(not queued:IsShown() and SendMailMailButton:GetAlpha() == 0.85,
		"an ordinary draft uses Blizzard's Send button in temporary fallback")
	MailFrame.left = 40
	UIParent:SetSize(900, 700)
	MailFrame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, 0)
	drain()
	assert(mail:IsShown() and MailFrame:GetScale() == 1.15, "space restores Expanded Mail at the preferred scale")
	MailFrame.top = 500
	events.DISPLAY_SIZE_CHANGED()
	drain()
	assert(mail:IsShown() and MailFrame:GetScale() == 0.919, "top clearance fits the tabs as well as the frame")
	function MailFrame:CanChangeProtectedState() return false end
	nativeButton.scripts.OnClick()
	assert(native and not mail:IsShown() and MailFrame:GetScale() == 0.919,
		"a denied native scale restore retains the owned value until mutations are available")
	MailFrame.CanChangeProtectedState = nil
	events.PLAYER_REGEN_ENABLED()
	assert(MailFrame:GetScale() == 1.15, "native scale restoration is retried when protected state is available")
	UIParent:SetSize(620, 560)
	events.DISPLAY_SIZE_CHANGED()
	drain()
	assert(native and launcher:IsShown() and not mail:IsShown() and MailFrame:GetScale() == 1.15,
		"resizing preserves an explicitly chosen native mode and its scale")
	events.MAIL_CLOSED()
	native, MailFrame.top = false, 650
	UIParent:SetSize(610, 700)
	local closeDuringPlacement = true
	function UpdateUIPanelPositions(frame)
		previousPosition(frame)
		if closeDuringPlacement then
			closeDuringPlacement = false
			events.MAIL_CLOSED()
		end
	end
	events.MAIL_SHOW()
	drain()
	assert(not closeDuringPlacement and not mail:IsShown() and not launcher:IsShown()
		and MailFrame:GetSize() == 338 and MailFrame:GetScale() == 1.15 and panelWidth == 338,
		"a close during native placement exits without reviving the expansion or losing its scale")
	UIErrorsFrame = previousErrors
	FluxOptions, UpdateUIPanelPositions = previousOptions, previousPosition
end)() end
print("Account inventory stock, crafting, preferences, pooling and notifications, mail storage, money, and COD rows passed.")
