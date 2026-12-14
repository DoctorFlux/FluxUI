local _, ns = ...
local Flux = ns.Flux
local Inv, Account = Flux.Inventory, Flux.AccountInventory
local L = {
	title = "Flux Account Inventory", accountGold = "Account gold", allOwners = "All characters", allSources = "All inventory", compactAllSources = "All items",
	launcher = "Account Inventory", previousPage = "Previous items", nextPage = "More items",
	search = "Search inventory", aggregate = "Aggregate", slots = "Physical slots", refresh = "Refresh",
	character = "Character", source = "Source", roles = "Roles", providers = "Provider",
	filters = "Options", sortBy = "Sort by", transfers = "Transfers",
	assignments = "Character assignments", assignmentShort = "Assignments", chooseCharacter = "Select a character", currentCharacter = "Current character",
	assignmentUnavailable = "This alt has no matching Account Inventory record.",
	primary = "Primary destination", fallback = "Fallback destination",
	assignmentCharacters = "Characters", assignmentTypeTab = "Stockpile",
	findCharacter = "Search characters", findItemType = "Search item types",
	assignmentPrimary = "Make primary", assignmentFallback = "Add fallback", assignmentRemove = "Remove",
	assignmentEarlier = "Move up", assignmentLater = "Move down",
	assignmentAssignedOnly = "Assigned only", assignmentFallbackRank = "Fallback %d of %d",
	assignmentChooseType = "Select an item type to see its route.", assignmentNoMatches = "No matches",
	assignmentNativeType = "%s (item type)",
	assignmentUnassigned = "Unassigned", assignmentPrimaryOwner = "Primary: %s", assignmentNoPrimary = "No primary destination",
	name = "Name", gold = "Gold", goldInclMail = "(incl. mail)", unknown = "Unknown",
	freeSpaces = "Free bags %s · Free bank %s", freeBankSlots = "Free bank slots %s",
	sort = { name = "Name", quantity = "Quantity", quality = "Quality", market = "Market value",
		historical = "Historical cost", expiration = "Expiration", category = "Storage category", character = "Character" },
	items = "%d item entries", empty = "No matching observations",
	providerChanged = "Inventory provider preference will apply on reload.",
	faction = "Faction", realm = "Realm", group = "Character group", category = "Storage category",
	clearFilter = "Clear filter", resetFilters = "Reset inventory filters",
	showSoulbound = "Show soulbound items",
	addCharacter = "Add known character",
	characterPrompt = "Enter the character's qualified name, such as Name-Realm. On Forever, use Name-Surname-Ruleset.",
	unverified = "Unverified",
	removeCharacter = "Remove this unverified character?",
	removeCachedCharacter = "Delete cached character",
	removeCachedPrompt = "Delete the cached inventory record for %s from %s?\nAcquisition history and completed orders remain available.",
	removeBlocked = {
		current = "Switch to another character before deleting this record.",
		changed = "The character observation changed. Reopen the character menu and review it again.",
		ambiguous = "This character has multiple matching provider records.",
		destination = "This character is assigned to an item or storage category.",
		transfer = "This character has an unfinished inventory transfer.",
		storage = "This character has an active Mail Storage parcel or transfer.",
		dependency = "This character is assigned to a Stockpile policy or an active Logistics order.",
		provider = "The inventory provider could not delete this record.",
	},
	editGroup = "Edit group and priority",
	groupAndPriority = "Group and priority",
	characterDetails = "Character details",
	itemDetails = "Item details", observedQuantity = "Observed quantity", latestObservation = "Latest observation",
	reserved = "Reserved supply", available = "Unreserved observed supply", atLeast = "At least %d",
	stockpileQuantity = "Observed stockpile", stockpileTarget = "Target / minimum reserve",
	stockpileDestination = "Stockpile destination", stockpileOverflow = "Stockpile overflow",
	costBasis = "Historical cost per item", costCoverage = "%d priced · %d unknown",
	marketUnit = "Market estimate per item", earliestExpiry = "Earliest expiry",
	protection = "Protection", protectionUseful = "Marked useful", protectionPolicy = "Crafting or Stockpile rule",
	protectionBound = "Soulbound", protectionGear = "Protected gear set (%d)",
	protectionGearObserved = "Last observed gear set (%d)",
	moreLocations = "… and %d more owner/location entries",
	characterName = "Name", characterClass = "Class", characterLevel = "Level",
	characterProfessions = "Observed professions", characterObserved = "Last observed",
	characterBags = "Free bag slots", characterBank = "Free bank slots",
	characterCategories = "Assigned storage categories", characterPriority = "Priority",
	characterVisibility = "Visibility", characterShown = "Shown", characterHidden = "Hidden",
	characterNoAssignments = "None", professionRank = "%s (%d / %d)",
	groupPrompt = "Enter the group and numeric priority as Group, 10. Leave the group empty to clear it.",
	categoryPrompt = "Enter a storage category name. This assigns the selected item to the selected character.",
	createCategory = "Assign selected item to a new category",
	editCategories = "Storage categories", categoryExists = "A category with that name already exists.",
	closeCategory = "Close category editing",
	categoryPriority = "Edit priority", priorityPrompt = "Enter the category priority. Higher numbers match first.",
	include = "Include", exclude = "Exclude", removeInclude = "Remove inclusion", removeExclude = "Remove exclusion",
	nameRule = "Name contains", nameRulePrompt = "Enter the item name text to match.",
	selectedRule = "Exact selected item", reagentRule = "Crafting reagent", reagentTypeRule = "Reagent type %s",
	preferDestination = "Use selected character first", appendDestination = "Add selected character last",
	removeDestination = "Remove destination", useItemDestination = "Use selected character for this item",
	clearItemDestination = "Clear this item's destination",
	categoryRule = {identity = "Item", itemID = "Item ID", class = "Class", subclass = "Subclass",
		quality = "Quality", expansion = "Expansion", reagent = "Crafting reagent", reagentType = "Reagent type",
		profession = "Profession", name = "Name contains"},
	request = "Request stock", craft = "Account recipes", stockpile = "Stockpile target",
	stockpileSettings = "Stockpile settings", stockpileLaunch = "Stockpile", inventoryBack = "Back to inventory",
	craftEntries = "%d craft entries", noCrafts = "No matching crafts",
	showCrafting = "Show crafting", craftBadge = "Craft", inventoryAndCrafts = "Items %d · Crafts %d",
	routing = "Preview transfer", partialTransfer = "Preview transfer by quantity", transfer = "Stage attachments",
	transferQuantity = "Enter the number of items to transfer.",
	transferPending = "Check that the requested attachments appeared in Send Mail before continuing.",
	transferPreview = "%d items in %d parcels · %d excluded stacks\nParcel %d of %d to %s · %s\nEstimated attributed cost %s across %d items",
	transferPostage = "Postage for this parcel: %s",
	transferPostageEstimate = "Estimated postage for this parcel: %s",
	transferRemainingPostage = "Estimated postage for all remaining parcels: %s",
	transferPostageUnknown = "Postage will be available in Send Mail.",
	transferMore = "%d more stacks listed in chat.",
	transferExcludedTitle = "Left out of this transfer",
	transferExcludedMore = "%d more item entries listed in chat.",
	transferExcludedUnknown = "Item %s",
	transferExcludedReasons = {
		carried = "Outside your carried bags", unavailable = "Item information unavailable",
		changed = "Bag slot changed", busy = "Item is locked", bound = "Bound item",
		gear = "Protected gear set", reserved = "Reserved for disenchanting", protected = "Marked as protected",
		reserve = "Protected or reserved quantity", retained = "Kept for restock",
		duplicate = "Already selected", destination = "No eligible destination",
	},
	transferGroup = "%s · %d items · %d parcels",
	transferGroupDetails = "Bag slots: up to %d · Last observed free: %s · Postage: %s",
	transferGroupCosts = "Attributed cost: %s across %d items",
	transferGroupItem = "%d × %s · %s",
	transferGroupMore = "%d more recipients listed in chat.",
	transferChangeRecipient = "Change recipient",
	transferChooseGroup = "Enter the number of the destination to change.\n%s",
	transferReplacement = "Enter the account character to receive the items for %s.",
	transferReplacementFailed = "The new recipient or the other routes could not be verified.",
	transferDirectRoute = "Selected recipient",
	transferRoute = {item = "Item assignment", stockpile = "Stockpile destination",
		banker = "General banker", overflow = "Overflow destination", manual = "Reviewed recipient"},
	resumeTransfer = "Review storage parcel %d of %d",
	waitingTransfer = "Waiting for storage parcel %d of %d",
	unresolvedTransfer = "Storage parcel %d of %d needs send confirmation",
	cancelTransfer = "Clear storage transfer plan",
	selectStacks = "Select carried stacks for transfer", deselectStacks = "Remove carried stacks from selection",
	previewSelection = "Preview selected stacks (%d)", clearSelection = "Clear transfer selection",
	selectedStacks = "%d stacks selected for transfer",
	assignCost = "Enter acquisition cost", correctCost = "Correct recorded cost",
	manualCostPrompt = "%s\nUp to %d carried items can be priced. Enter the quantity and total copper separated by a comma.",
	correctCostPrompt = "%s\nEnter the entry number and replacement total copper separated by a comma.\n%s",
	costNoBasis = "No carried items qualify for this cost entry.",
	costChanged = "The carried quantity or cost ledger changed. Review the cost entry again.",
	costInput = "Enter valid whole numbers for the requested fields.",
	costSaved = "Acquisition cost recorded.",
	legacySale = "Attribute open auction sale", legacySaleEmpty = "No eligible recorded variants",
	legacySaleVariant = "%s · %s · %d tracked",
	legacySalePrompt = "Confirm which variant you sold.\n%s\nInvoice quantity %d · Payout %s\nDebit %d tracked from this variant.",
	legacySaleSaved = "Auction sale attributed.", legacySaleChanged = "The open invoice or eligible cost lots changed.",
	activeTransfer = "Continue or clear the current storage transfer in Account Inventory options.",
	waitingTransfers = "Waiting transfers (%d)",
	waitingTransferRow = "%s · %d items · %d parcels",
	waitingTransferApproved = "Transfer approved. It will be ready after the earlier transfer finishes.",
	waitingTransferReserved = "Some selected stacks already belong to an approved transfer.",
	waitingTransferGone = "This transfer is no longer waiting. Check the current plan in Transfers.",
	waitingTransferDetails = "Waiting transfer %d · %d items in %d parcels",
	waitingTransferCancel = "Cancel this waiting transfer? Its reserved stacks will be released.\n\n%s",
	waitingTransferCancelled = "Waiting transfer canceled.",
	inspectWaitingTransfer = "Inspect",
	cancelWaitingTransfer = "Cancel waiting transfer",
	openMailForTransfer = "Open a blank Send Mail draft, then review the current storage parcel in Account Inventory options.",
	openMailForRecovery = "Open the expanded mailbox and select Transfers to review the remaining parcels.",
	transferChanged = "The bag slot, recipient or mail draft changed. Review the transfer again.",
	stockpileTransferUnavailable = "No eligible carried stock for this Stockpile transfer.",
	partialDraft = "%d of %d stacks were attached. Review the current draft before continuing.",
	categoryTransfer = "Preview category transfer",
	role = { favorite = "Favorite", banker = "General banker", gold = "Gold banker", stockpile = "Stockpile",
		disenchant = "Disenchanter", crafter = "Crafter", seller = "Auction seller", buyer = "Auction buyer", mail = "Mail Storage",
		overflow = "Overflow", hidden = "Hidden", fisher = "Main fisher", cook = "Main cook", firstAid = "Main first aid" },
	locations = { bags = "Bags", equipped = "Equipped", bank = "Character bank", warband = "Warband bank",
		mail = "Normal mail", storage = "Mail Storage", guild = "Guild bank",
		void = "Void storage", incoming = "Pending purchases", transit = "Sent / in transit", stockpile = "Stockpiled items",
		crafts = "Crafts" },
	provider = { automatic = "Automatic", builtin = "Flux native", syndicator = "Syndicator" },
}
local ROLE_ORDER = { "banker", "gold", "stockpile", "fisher", "cook", "firstAid", "overflow", "seller", "buyer",
	"crafter", "disenchant", "mail", "favorite", "hidden" }
local ROLE_ICONS = {
	banker = "Interface/Icons/INV_Misc_Bag_10",
	gold = "Interface/Icons/INV_Misc_Coin_01",
	stockpile = "Interface/Icons/INV_Crate_01",
	disenchant = "Interface/Icons/INV_Enchant_Disenchant",
	crafter = "Interface/Icons/Trade_BlackSmithing",
	seller = "Interface/Icons/INV_Misc_Coin_02",
	buyer = "Interface/Icons/INV_Misc_Coin_03",
	mail = "Interface/Icons/INV_Letter_15",
	overflow = "Interface/Icons/INV_Misc_Bag_08",
	favorite = "Interface/TargetingFrame/UI-RaidTargetingIcon_1",
	hidden = "Interface/Icons/Ability_Stealth",
	fisher = "Interface/Icons/Trade_Fishing",
	cook = "Interface/Icons/INV_Misc_Food_15",
	firstAid = "Interface/Icons/Spell_Holy_SealOfSacrifice",
}
local ROLE_HELP = {
	banker = "Stores general account supplies and gets first choice for Myself via an alt when eligible.",
	gold = "Marks a character that holds account gold.",
	stockpile = "Preferred storage for account Stockpile targets. Individual targets and categories can assign a different destination.",
	disenchant = "Marks the character you use to disenchant gear.",
	crafter = "Marks a character you use for crafting and profession work.",
	seller = "Marks a character you use to list and sell items on the Auction House.",
	buyer = "Marks a character you use to buy items on the Auction House.",
	mail = "Marks a character you use to hold Mail Storage parcels.",
	overflow = "Provides a fallback destination for supplies when the primary destination is unavailable.",
	favorite = "Marks a character you use often so you can find them with the Favorite filter.",
	hidden = "Hides this character's stock from the default Account Inventory view.",
	fisher = "Marks a character you use as your main fisher.",
	cook = "Marks a character you use as your main cook.",
	firstAid = "Marks a character you use for First Aid and bandages.",
}

function Account.GetCharacterRolePresentation(row)
	local active = {}
	for _, key in ipairs(ROLE_ORDER) do
		if row.roles[key] then
			active[#active + 1] = { label = L.role[key], icon = ROLE_ICONS[key], help = ROLE_HELP[key],
				secondaryProfession = key == "fisher" or key == "cook" or key == "firstAid" }
		end
	end
	return active
end
local SOURCES = { "bags", "equipped", "bank", "warband", "mail", "storage", "guild", "void", "incoming", "transit" }
local SORTS = { "name", "quantity", "quality", "market", "historical", "expiration", "category", "character" }
local STEP, SIZE, MAX_TILES = 43, 38, 72
local MAX_STANDALONE_TILES = 180
local COMPACT_STEP, COMPACT_SIZE = 39, 36
local function Button(parent, label, width, click)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetSize(width, 22)
	button:SetText(label)
	button:SetScript("OnClick", click)
	return button
end

local function StockpileEditor()
	local editor = Account.stockpileEditor
	if editor then return editor.open, editor.receive, editor.width, editor.height end
	local actions = Account.actions
	return actions and actions.OpenStockpile
end

local function Coin(amount, compact)
	return Flux.ItemWindow.FormatCoins(amount, compact) or L.unknown
end

local function ObservedTime(value)
	if date and not (issecretvalue and issecretvalue(value)) and type(value) == "number" and value > 0 then
		return date("%Y-%m-%d %H:%M", value)
	end
end

local function QuantityRange(minimum, maximum)
	if minimum == nil then return L.unknown end
	if maximum == nil then return minimum > 0 and L.atLeast:format(minimum) or L.unknown end
	return minimum == maximum and tostring(minimum) or ("%d–%d"):format(minimum, maximum)
end

local function Prompt(key, title, accept, initial, entry, detail, alternate)
	if not (StaticPopupDialogs and StaticPopup_Show) then return end
	if not StaticPopupDialogs[key] then
		StaticPopupDialogs[key] = { text = title, button1 = ACCEPT or "Accept", button2 = CANCEL or "Cancel",
			timeout = 0, whileDead = true, hideOnEscape = true, hasEditBox = entry == true,
			OnAccept = function(self, data)
				local edit = self.editBox or self.EditBox
				data.accept(edit and edit:GetText())
			end,
			OnAlt = function(_, data)
				if data.alternate then data.alternate() end
			end,
			OnShow = function(self, data)
				local edit = self.editBox or self.EditBox
				if edit then edit:SetText(data.initial or ""); edit:HighlightText(); edit:SetFocus() end
			end }
	end
	StaticPopupDialogs[key].button3 = alternate and L.transferChangeRecipient or nil
	StaticPopup_Show(key, detail, nil, { accept = accept, initial = initial, alternate = alternate })
end

local function EditCategory(id, change)
	local category = Account.GetCategorySettings(id)
	if category and change(category) then return Account.SetCategory(id, category) end
end

local function EditCharacterGroup(owner, changed)
	Prompt("FLUXUI_INVENTORY_CHARACTER_GROUP", L.groupPrompt, function(value)
		local group, level = (value or ""):match("^%s*(.-)%s*,%s*(-?%d+)%s*$")
		if level and Account.SetCharacterPreferences(owner.id, group ~= "" and group or nil, tonumber(level)) then changed() end
	end, (owner.group or "") .. ", " .. tostring(owner.priority or 0), true)
end

local function SetCategoryDestination(category, ownerID, position)
	local destinations = category.destinations
	local removed
	for index = #destinations, 1, -1 do
		if destinations[index] == ownerID then
			table.remove(destinations, index)
			removed = true
		end
	end
	if position then
		local index = type(position) == "number" and position or position == "primary" and 1 or #destinations + 1
		table.insert(destinations, index, ownerID)
	end
	return position ~= nil or removed
end

local function ShowCharacterDetails(row)
	if not (StaticPopupDialogs and StaticPopup_Show) then return end
	local details = Account.GetCharacterDetails(row)
	local lines = {}
	local function add(label, value)
		if issecretvalue and issecretvalue(value) or (type(value) ~= "string" and type(value) ~= "number")
			or value == "" then value = L.unknown end
		lines[#lines + 1] = label .. " · " .. value
	end
	local roles, professions = {}, {}
	for _, role in ipairs(ROLE_ORDER) do
		if row.roles[role] and role ~= "hidden" then roles[#roles + 1] = L.role[role] end
	end
	for _, profession in ipairs(details.professions) do
		local name, rank, maximum = profession.name, profession.rank, profession.maximum
		if not (issecretvalue and (issecretvalue(rank) or issecretvalue(maximum)))
			and type(rank) == "number" and type(maximum) == "number" then
			name = L.professionRank:format(name, rank, maximum)
		end
		professions[#professions + 1] = name
	end
	add(L.characterName, row.manual and (row.name .. " · " .. L.unverified) or row.name)
	add(L.realm, row.realm)
	add(L.faction, row.faction)
	add(L.characterClass, details.class)
	add(L.characterLevel, details.level)
	add(L.characterProfessions, #professions > 0 and table.concat(professions, ", ") or nil)
	add(L.gold, Coin(row.money))
	add(L.characterObserved, ObservedTime(row.lastObserved))
	add(L.characterBags, details.bags)
	add(L.characterBank, details.bank)
	add(L.roles, #roles > 0 and table.concat(roles, ", ") or L.characterNoAssignments)
	add(L.characterCategories, #details.categories > 0 and table.concat(details.categories, ", ") or L.characterNoAssignments)
	add(L.group, row.group or L.characterNoAssignments)
	add(L.characterPriority, row.priority)
	add(L.characterVisibility, row.roles.hidden and L.characterHidden or L.characterShown)
	if not StaticPopupDialogs.FLUXUI_CHARACTER_DETAILS then
		StaticPopupDialogs.FLUXUI_CHARACTER_DETAILS = {text = "%s", button1 = CLOSE or "Close",
			timeout = 0, whileDead = true, hideOnEscape = true}
	end
	StaticPopup_Show("FLUXUI_CHARACTER_DETAILS", table.concat(lines, "\n"))
end

local function TransferRouteLabel(reason, direct)
	local category = reason and Account.GetCategorySettings and Account.GetCategorySettings(reason)
	return direct and L.transferDirectRoute or L.transferRoute[reason] or category and category.name or reason or L.unknown
end

local function PreviewTransferGroups(groups, postage)
	if not groups or #groups == 0 then return end
	local stackCount = 0
	for _, group in ipairs(groups) do stackCount = stackCount + group.stacks end
	local perStack = postage == stackCount * 30 and 30 or nil
	local characters = {}
	for _, character in ipairs(Account.GetCharacters and Account.GetCharacters() or {}) do
		characters[character.id] = character
	end
	local labels = {}
	for index, group in ipairs(groups) do
		local character = characters[group.owner]
		local roles = character and character.roles or {}
		local role = roles.banker and L.transferRoute.banker or roles.stockpile and L.transferRoute.stockpile
			or roles.overflow and L.transferRoute.overflow
		local label = L.transferGroup:format(group.recipient, group.quantity, group.parcels)
		if role then label = label .. " · " .. role end
		local lines = {label, L.transferGroupDetails:format(group.stacks,
			group.space or L.unknown, Coin(perStack and perStack * group.stacks))}
		local backlog = Account.GetStorageTransferBacklogText
			and Account.GetStorageTransferBacklogText(group.stacks, group.space, group.recordedMailStacks)
		if backlog then lines[#lines + 1] = backlog end
		if group.covered > 0 then lines[#lines + 1] = L.transferGroupCosts:format(Coin(group.copper), group.covered) end
		for _, item in ipairs(group.items) do
			lines[#lines + 1] = L.transferGroupItem:format(item.quantity, item.link, TransferRouteLabel(item.reason, item.direct))
		end
		Flux.Print(table.concat(lines, "\n"))
		if index <= 3 then labels[#labels + 1] = label end
	end
	if #groups > #labels then labels[#labels + 1] = L.transferGroupMore:format(#groups - #labels) end
	return table.concat(labels, "\n")
end

local function ChangeTransferRecipient(groups, apply)
	local function Choose(group)
		Prompt("FLUXUI_STORAGE_TRANSFER_RECIPIENT", "%s", function(address)
			apply(group.recipient, address)
		end, group.recipient, true, L.transferReplacement:format(group.recipient))
	end
	if #groups == 1 then Choose(groups[1]); return end
	local choices = {}
	for index, group in ipairs(groups) do choices[index] = ("%d. %s"):format(index, group.recipient) end
	Prompt("FLUXUI_STORAGE_TRANSFER_GROUP", "%s", function(text)
		local group = groups[tonumber(text)]
		if group then Choose(group) else apply() end
	end, "1", true, L.transferChooseGroup:format(table.concat(choices, "\n")))
end

function Account.PrintStorageTransferExclusions(plan)
	local entries = plan and plan.exclusions
	if not entries or #entries == 0 then return end
	local lines = {L.transferExcludedTitle}
	for _, entry in ipairs(entries) do
		local label = entry.label or L.transferExcludedUnknown:format(entry.itemID or "?")
		local count = entry.quantity > 0 and ("%d × "):format(entry.quantity) or ""
		lines[#lines + 1] = count .. label .. " · " .. (L.transferExcludedReasons[entry.reason] or L.unknown)
	end
	Flux.Print(table.concat(lines, "\n"))
	local shown = math.min(#lines, 4)
	if #lines > shown then lines[shown + 1] = L.transferExcludedMore:format(#lines - shown) end
	return table.concat(lines, "\n", 1, math.min(#lines, shown + 1))
end

local function ShowTransfer(plan, index, accept)
	local current = Account.GetStorageTransferPlan()
	local resuming = current == plan
	index = index or 1
	local parcel = plan.parcels[index]
	local details = {}
	for index, stack in ipairs(parcel.stacks) do
		details[index] = ("%d × %s"):format(stack.quantity, stack.link)
	end
	local route = TransferRouteLabel(parcel.reason, parcel.direct)
	local summary = L.transferPreview:format(plan.quantity, #plan.parcels, plan.excluded,
		index, #plan.parcels, parcel.recipient, route,
		Coin(parcel.covered > 0 and parcel.copper or nil), parcel.covered)
	if Account.GetStorageTransferCapacityText then
		summary = summary .. "\n" .. Account.GetStorageTransferCapacityText(plan, index)
	end
	local postage, remaining, native
	if Account.GetStorageTransferPostage then postage, remaining, native = Account.GetStorageTransferPostage(plan, index) end
	summary = summary .. "\n" .. (postage and (native and L.transferPostage or L.transferPostageEstimate):format(Coin(postage))
		or L.transferPostageUnknown)
	if remaining and index < #plan.parcels then
		summary = summary .. "\n" .. L.transferRemainingPostage:format(Coin(remaining))
	end
	local groups = Account.GetStorageTransferGroups and Account.GetStorageTransferGroups(plan, index)
	Flux.Print(groups and summary or summary .. "\n" .. table.concat(details, "\n"))
	local routeReview = PreviewTransferGroups(groups, remaining or index == #plan.parcels and postage)
	local shown = math.min(#details, 8)
	local preview = summary .. "\n\n" .. table.concat(details, "\n", 1, shown)
	if #details > shown then preview = preview .. "\n" .. L.transferMore:format(#details - shown) end
	if routeReview and #groups > 1 then preview = preview .. "\n\n" .. routeReview end
	local exclusions = Account.PrintStorageTransferExclusions(plan)
	if exclusions then preview = preview .. "\n\n" .. exclusions end
	local alternative
	if not resuming and not parcel.direct and groups and #groups > 0 and Account.OverrideStorageTransferRecipient then
		alternative = function()
			ChangeTransferRecipient(groups, function(previous, recipient)
				local updated = previous and Account.OverrideStorageTransferRecipient(plan, previous, recipient)
				if not updated then Flux.Print(L.transferReplacementFailed) end
				ShowTransfer(updated or plan, index, accept)
			end)
		end
	end
	Prompt("FLUXUI_STORAGE_TRANSFER", "%s", function()
		if accept then accept(plan); return end
		local currentPlan = Account.GetStorageTransferPlan()
		if (resuming or index ~= 1) and currentPlan ~= plan then
			Flux.Print(L.transferChanged)
			return
		end
		if currentPlan ~= plan then
			local approved, result = Account.BeginStorageTransfer(plan)
			if not approved then
				Flux.Print(result == "reserved" and L.waitingTransferReserved
					or result == "selection" and L.transferChanged or L.activeTransfer)
				return
			end
			if result == "queued" then Flux.Print(L.waitingTransferApproved); return end
		end
		if not (SendMailFrame and SendMailFrame:IsShown()) then Flux.Print(L.openMailForTransfer); return end
		local attached, pending = Account.StageNextStorageParcel(plan, index)
		if pending then Flux.Print(L.transferPending)
		elseif attached == 0 then Flux.Print(L.transferChanged)
		elseif attached < #parcel.stacks then Flux.Print(L.partialDraft:format(attached, #parcel.stacks)) end
	end, nil, nil, preview, alternative)
end

Account.ShowStorageTransferPreview = ShowTransfer

local function QueuedTransferDetails(id)
	local plan = Account.GetQueuedStorageTransfer and Account.GetQueuedStorageTransfer(id)
	if not plan then return end
	local lines = { L.waitingTransferDetails:format(id, plan.quantity, #plan.parcels) }
	for _, group in ipairs(Account.GetStorageTransferGroups(plan, 1)) do
		lines[#lines + 1] = L.waitingTransferRow:format(group.recipient, group.quantity, group.parcels)
		for _, item in ipairs(group.items) do
			lines[#lines + 1] = ("  %d × %s"):format(item.quantity, item.link)
		end
	end
	return lines
end

local function CompactQueuedDetails(lines)
	if #lines <= 12 then return table.concat(lines, "\n") end
	Flux.Print(table.concat(lines, "\n"))
	return table.concat(lines, "\n", 1, 12) .. "\n" .. L.transferMore:format(#lines - 12)
end

function Account.InspectQueuedStorageTransfer(id)
	if not (StaticPopupDialogs and StaticPopup_Show) then return false end
	local lines = QueuedTransferDetails(id)
	if not lines then Flux.Print(L.waitingTransferGone); return false end
	local key = "FLUXUI_INSPECT_QUEUED_TRANSFER"
	if not StaticPopupDialogs[key] then
		StaticPopupDialogs[key] = { text = "%s", button1 = CLOSE or "Close",
			timeout = 0, whileDead = true, hideOnEscape = true }
	end
	StaticPopup_Show(key, CompactQueuedDetails(lines))
	return true
end

function Account.ReviewCancelQueuedStorageTransfer(id)
	if not (StaticPopupDialogs and StaticPopup_Show and Account.CancelQueuedStorageTransfer) then return false end
	local lines = QueuedTransferDetails(id)
	if not lines then Flux.Print(L.waitingTransferGone); return false end
	Prompt("FLUXUI_CANCEL_QUEUED_TRANSFER", L.waitingTransferCancel, function()
		if Account.CancelQueuedStorageTransfer(id) then Flux.Print(L.waitingTransferCancelled)
		else Flux.Print(L.waitingTransferGone) end
	end, nil, nil, CompactQueuedDetails(lines))
	return true
end

local feedbackView
local RefreshOtherStockDetails, UpdateItemExpiry

local function CreateInventoryView(name, compact)
	local view = {}
	local columns, visibleRows, columnStep, rowStep = 12, 6, STEP, STEP
	local window, standalone, prefs, snapshot, result, characterIndex, offset
	local stockDetailsQueued
	local selectedItem, craftCount = nil, 0
	local tiles = {}
	local chosenStacks, chosenCount = {}, 0

	local function ActiveSource()
		if prefs.source == "crafts" and not (Account.actions and Account.actions.ListCrafts) then return end
		return prefs.source
	end

	local function ClearInventoryFilters()
		prefs.owner, prefs.source, prefs.role = nil, nil, nil
		prefs.faction, prefs.realm, prefs.group, prefs.category = nil, nil, nil, nil
		offset = 0
	end

	local function ShowItemDetails(group)
		if not (snapshot and StaticPopupDialogs and StaticPopup_Show) then return end
		local item = group.item
		local details = Account.GetItemDetails(snapshot, group)
		local lines = { item.link or item.name or tostring(item.itemID) }
		local function add(label, value)
			lines[#lines + 1] = label .. " · " .. value
		end
		add(L.observedQuantity, group.quantity)
		if item.category then add(L.category, item.category) end
		add(L.reserved, QuantityRange(details.reservedMin, details.reservedMax))
		add(L.available, QuantityRange(details.availableMin, details.availableMax))
		if details.expiresAt then add(L.earliestExpiry, ObservedTime(details.expiresAt) or L.unknown) end

		local latest, locations = nil, {}
		for _, row in ipairs(group.stacks) do
			local location = L.locations[row.source] or row.source or L.unknown
			if #group.stacks == 1 and prefs.physical and row.container ~= nil and row.slot ~= nil then
				location = ("%s %s/%s"):format(location, row.container, row.slot)
			end
			local name = row.character and row.character .. " · " .. location or location
			locations[name] = (locations[name] or 0) + row.quantity
			local at = row.observedAt
			if not (issecretvalue and issecretvalue(at)) and type(at) == "number" and at > (latest or 0) then latest = at end
		end
		add(L.latestObservation, ObservedTime(latest) or L.unknown)
		local names = {}
		for name in pairs(locations) do names[#names + 1] = name end
		table.sort(names, function(a, b)
			if locations[a] ~= locations[b] then return locations[a] > locations[b] end
			return a < b
		end)
		for index = 1, math.min(5, #names) do
			local name = names[index]
			add(name, locations[name])
		end
		if #names > 5 then lines[#lines + 1] = L.moreLocations:format(#names - 5) end

		local protection = {}
		if details.useful then protection[#protection + 1] = L.protectionUseful end
		if details.policyProtected then protection[#protection + 1] = L.protectionPolicy end
		if details.soulbound then protection[#protection + 1] = L.protectionBound end
		if details.gearProtected then protection[#protection + 1] = L.protectionGear:format(details.gearProtected) end
		if details.gearProtectedObserved then protection[#protection + 1] = L.protectionGearObserved:format(details.gearProtectedObserved) end
		if #protection > 0 then add(L.protection, table.concat(protection, ", ")) end

		local policy = details.policy
		if policy then
			add(L.stockpileQuantity, details.stockpile)
			add(L.stockpileTarget, ("%s / %s"):format(policy.target or L.unknown, policy.minimumReserve or 0))
			local destination, overflow = characterIndex[policy.destination], characterIndex[policy.overflow]
			if destination then add(L.stockpileDestination, destination.key) end
			if overflow then add(L.stockpileOverflow, overflow.key) end
		end
		local costs = Account.GetObservedCostSummary(group, characterIndex)
		if costs and costs.known + costs.unknown > 0 then
			add(L.costBasis, Coin(costs.unitCopper) .. " · " .. L.costCoverage:format(costs.known, costs.unknown))
		else
			add(L.costBasis, L.unknown)
		end
		local actions = Account.actions
		local estimate = actions and actions.GetMarketEstimate and actions.GetMarketEstimate(item)
		if estimate then add(L.marketUnit, Coin(estimate)) end
		if not StaticPopupDialogs.FLUXUI_ACCOUNT_ITEM_DETAILS then
			StaticPopupDialogs.FLUXUI_ACCOUNT_ITEM_DETAILS = {text = "%s", button1 = CLOSE or "Close",
				timeout = 0, whileDead = true, hideOnEscape = true}
		end
		StaticPopup_Show("FLUXUI_ACCOUNT_ITEM_DETAILS", table.concat(lines, "\n"))
	end

	local function Tooltip(tile)
		local group = tile.group
		if not group or not GameTooltip then return end
		local item = group.item
		GameTooltip:SetOwner(tile, "ANCHOR_RIGHT")
		if item.link then GameTooltip:SetHyperlink(item.link)
		elseif item.itemID and GameTooltip.SetItemByID then GameTooltip:SetItemByID(item.itemID)
		else GameTooltip:SetText(item.name or tostring(item.itemID)) end
		if group.craft then
			if group.craft.crafterName then GameTooltip:AddLine(group.craft.crafterName, 1, 0.83, 0.35) end
			local actions = Account.actions
			if actions and actions.AddCraftCooldownTooltip then actions.AddCraftCooldownTooltip(GameTooltip, group.craft) end
		end
		GameTooltip:Show()
	end

	local goldExpiryTimer, goldExpiry
	local function CancelGoldExpiry()
		if goldExpiryTimer then goldExpiryTimer:Cancel() end
		goldExpiryTimer, goldExpiry = nil, nil
	end

	local function RenderGold()
		local chosen = characterIndex[prefs.owner]
		if chosen and chosen.accountBoundOnly then
			CancelGoldExpiry()
			window.gold:SetText("")
			return
		end
		local ledger = Inv.Ledger
		local current = ledger and ledger.ReadCurrentMoney and ledger.ReadCurrentMoney()
		local pending = Inv.PendingGold
		local amount, inMail, earliest = nil, 0, nil
		for _, row in ipairs(snapshot.characters) do
			if not row.accountBoundOnly and (not chosen or chosen == row) then
				local money = row.current and current or row.money
				local wallet = row.wallet
				if ledger and ledger.GetDisplayWallet then
					local cached = row.money
					if wallet then cached = wallet.money end
					money = ledger.GetDisplayWallet(row.id, cached, row.current, current, wallet and wallet.observedAt)
				end
				if not (issecretvalue and issecretvalue(money)) and type(money) == "number"
					and money >= 0 and money < math.huge then
					amount = (amount or 0) + money
				end
				if pending then
					local identity = wallet and wallet.identity or ledger and ledger.GetCharacterIdentity
						and ledger.GetCharacterIdentity(row.key)
					local mail, deadline = pending.GetObservedGold(row.id, identity)
					inMail = inMail + mail
					if mail > 0 and deadline then earliest = math.min(earliest or deadline, deadline) end
				end
			end
		end
		if inMail > 0 then amount = (amount or 0) + inMail end
		window.gold:SetText((chosen and L.gold or L.accountGold) .. "  " .. Coin(amount, true)
			.. (inMail > 0 and " " .. L.goldInclMail or ""))
		if earliest ~= goldExpiry then
			CancelGoldExpiry()
			if earliest and C_Timer and C_Timer.NewTimer and GetServerTime then
				goldExpiry = earliest
				goldExpiryTimer = C_Timer.NewTimer(math.max(earliest - GetServerTime(), 0.05), function()
					goldExpiryTimer, goldExpiry = nil, nil
					if view.GetVisibleSnapshot() then RenderGold() end
				end)
			end
		end
	end

	local function RenderRequests()
		local actions = Account.actions
		local read = actions and actions.GetStockRequestReader
			and actions.GetStockRequestReader(not prefs.physical and not characterIndex[prefs.owner], ActiveSource(), not prefs.physical)
		local craftReader
		for _, tile in ipairs(tiles) do
			local group = tile.group
			local pending = read and group and not group.craft and read(group.item, group.stacks)
			tile.request:SetText(pending and pending > 0 and tostring(pending) or "")
			if group and group.craft and craftReader == nil then
				craftReader = actions and actions.GetCraftQueueReader and actions.GetCraftQueueReader() or false
			end
			local queued = group and group.craft and craftReader and craftReader(group.craft)
			tile.craftCount:SetText(queued and queued > 0 and tostring(queued) or "")
		end
	end

	local function Render()
		local last = math.max(0, math.ceil(#result / columns) - visibleRows)
		offset = math.min(last, math.max(0, offset))
		local paging = not compact and last > 0
		window.previousPage:SetShown(paging)
		window.nextPage:SetShown(paging)
		if paging then
			window.previousPage:SetEnabled(offset > 0)
			window.nextPage:SetEnabled(offset < last)
		end
		if not compact then window.status:SetPoint("BOTTOMLEFT", paging and 74 or 14, 14) end
		local actions = Account.actions
		local paintCooldown = actions and actions.PaintCraftCooldown
		for index, tile in ipairs(tiles) do
			local group = index <= columns * visibleRows and result[offset * columns + index]
			local hadCraft = tile.group and tile.group.craft
			tile.group = group
			if group then
				local item = group.item
				local icon = Flux.ItemWindow.ResolveItemTexture(item.itemID, item.icon)
				tile.icon:SetTexture(icon or 134400)
				tile.count:SetText(group.quantity > 1 and group.quantity or "")
				tile.craftLabel:SetShown(group.craft ~= nil)
				tile.craftBackground:SetShown(group.craft ~= nil)
				Flux.ItemWindow.SetItemSlotQuality(tile, item.quality, item)
				tile:ClearAllPoints()
				local left, top = 18, 94
				if compact then left, top = 8, 31 end
				tile:SetPoint("TOPLEFT", left + (index - 1) % columns * columnStep, -top - math.floor((index - 1) / columns) * rowStep)
				tile:Show()
			else
				tile:Hide()
			end
			local craft = group and group.craft
			if paintCooldown and (craft or hadCraft) then paintCooldown(tile, craft) end
		end
		RenderRequests()
		RenderGold()
		local owner = characterIndex[prefs.owner]
		local text = ActiveSource() == "crafts" and (#result == 0 and L.noCrafts or L.craftEntries:format(#result))
			or (craftCount > 0 and L.inventoryAndCrafts:format(#result - craftCount, craftCount))
			or (#result == 0 and L.empty or L.items:format(#result))
		if compact and #result > 0 then text = "" end
		if owner then
			local space = prefs.source == "bank" and L.freeBankSlots:format(owner.bankFree or L.unknown)
				or L.freeSpaces:format(owner.bagFree or "?", owner.bankFree or "?")
			text = (text ~= "" and text .. "     " or "") .. space
		end
		if chosenCount > 0 then
			text = (text ~= "" and text .. (compact and "\n" or "     ") or "") .. L.selectedStacks:format(chosenCount)
		end
		window.status:SetText(text)
	end

	local function ShowCrafting()
		if prefs.showCrafting ~= nil then return prefs.showCrafting end
		return true
	end

	local function CraftRows(listCrafts)
		local owner = characterIndex[prefs.owner]
		local query = (prefs.query or ""):lower()
		local rows = {}
		for _, craft in ipairs(listCrafts(owner and owner.key) or {}) do
			local item = craft.item
			if item and item.name and (item.name:lower():find(query, 1, true) or tostring(item.itemID) == query
				or (craft.crafterName or ""):lower():find(query, 1, true)) then
				rows[#rows + 1] = {item = {itemID = item.itemID, name = item.name, link = item.link, icon = item.texture,
					quality = craft.quality}, quantity = 0, stacks = {}, craft = craft}
			end
		end
		table.sort(rows, function(a, b)
			if a.item.name ~= b.item.name then return a.item.name < b.item.name end
			if a.item.itemID ~= b.item.itemID then return a.item.itemID < b.item.itemID end
			return a.craft.key < b.craft.key
		end)
		return rows
	end

	local function MergeCrafts(stock, crafts)
		if #crafts == 0 then return stock end
		local mixed = {}
		if not prefs.sort or prefs.sort == "name" then
			local nextCraft = 1
			for _, group in ipairs(stock) do
				local name = group.item.name or ""
				while crafts[nextCraft] and crafts[nextCraft].item.name < name do
					mixed[#mixed + 1] = crafts[nextCraft]
					nextCraft = nextCraft + 1
				end
				mixed[#mixed + 1] = group
			end
			for index = nextCraft, #crafts do mixed[#mixed + 1] = crafts[index] end
			return mixed
		end
		local byItem = {}
		for _, recipe in ipairs(crafts) do
			local id = recipe.item.itemID
			if not byItem[id] then byItem[id] = {} end
			local sameItem = byItem[id]
			sameItem[#sameItem + 1] = recipe
		end
		for _, group in ipairs(stock) do
			mixed[#mixed + 1] = group
			local id = group.item.itemID
			local sameItem = byItem[id]
			if sameItem then
				for _, recipe in ipairs(sameItem) do mixed[#mixed + 1] = recipe end
				byItem[id] = nil
			end
		end
		for _, recipe in ipairs(crafts) do
			if byItem[recipe.item.itemID] then mixed[#mixed + 1] = recipe end
		end
		return mixed
	end

	local function ViewingOwnBank()
		local owner = characterIndex and characterIndex[prefs.owner]
		return not compact and prefs.source == "bank" and owner and owner.current
	end

	local function SelectedCharacterPreferences()
		local id = prefs.owner
		if id and characterIndex and characterIndex[id] then return Account.GetViewPreferences(), id end
	end

	local function ShowSoulbound()
		if ViewingOwnBank() then return prefs.showOwnBankSoulbound ~= false end
		local saved, id = SelectedCharacterPreferences()
		local overrides = saved and saved.characterSoulbound
		if type(overrides) == "table" then
			local value = overrides[id]
			if type(value) == "boolean" then return value end
		end
		return prefs.showSoulbound == true
	end

	local function Filter(reset)
		if reset then offset = 0 end
		selectedItem = nil
		if not snapshot then return end
		local actions = Account.actions
		local listCrafts = actions and actions.ListCrafts
		local source = ActiveSource()
		local owner = characterIndex[prefs.owner] and prefs.owner
		local craftsOnly = source == "crafts" and listCrafts
		local mixed = listCrafts and not source and not prefs.physical and not prefs.role
			and not prefs.category and not prefs.group and not prefs.realm and not prefs.faction
			and not Account.GetStockStatusQuery(prefs.query) and ShowCrafting()
		local crafts = (craftsOnly or mixed) and CraftRows(listCrafts)
		craftCount = crafts and #crafts or 0
		if craftsOnly then
			result = crafts
		else
			local filters, bound = prefs, ShowSoulbound()
			if bound ~= (prefs.showSoulbound == true) or source ~= prefs.source or owner ~= prefs.owner then
				filters = setmetatable({showSoulbound = bound, source = source or false, owner = owner or false}, {__index = prefs})
			end
			result = Account.Query(snapshot, filters)
			if mixed then result = MergeCrafts(result, crafts) end
		end
		Render()
	end

	function view.RefreshStockDetails()
		if not view.GetVisibleSnapshot() or stockDetailsQueued then return end
		stockDetailsQueued = true
		Flux.Timer.After(0, function()
			stockDetailsQueued = nil
			if not view.GetVisibleSnapshot() then return end
			local source = ActiveSource()
			if source == "stockpile" or source == "crafts" or Account.GetStockStatusQuery(prefs.query) then
				Filter()
			else
				RenderRequests()
			end
		end)
	end

	function view.RefreshProtection()
		if prefs and Account.GetStockStatusQuery(prefs.query) == "protected" then view.RefreshStockDetails() end
	end

	function view.SetSnapshot(data, deferExpiry)
		snapshot = data
		characterIndex = {}
		for _, row in ipairs(snapshot.characters) do characterIndex[row.id] = row end
		local selected = characterIndex[prefs.owner]
		if selected then selected.bagFree, selected.bankFree = Account.GetCharacterSpace(selected.key) end
		window.owner:FluxSetText(characterIndex[prefs.owner] and characterIndex[prefs.owner].name or L.allOwners)
		window.source:FluxSetText(L.locations[ActiveSource()] or (compact and L.compactAllSources or L.allSources))
		Filter()
		if not deferExpiry then UpdateItemExpiry() end
	end

	function view.GetVisibleSnapshot()
		if window and window:IsVisible() then return snapshot end
	end

	function view.RenderGold()
		if view.GetVisibleSnapshot() then RenderGold() end
	end

	local function Snapshot()
		view.SetSnapshot(Account.Snapshot())
	end

	local function LegacySaleMenu()
		local actions, costs = Account.actions, Flux.AcquisitionCosts
		if not (actions and actions.GetOpenLegacyInvoice and actions.RecheckLegacyInvoice
			and costs and costs.GetLegacySaleCandidates) then return end
		local invoice = actions.GetOpenLegacyInvoice()
		if not invoice then return end
		local children = {}
		for _, candidate in ipairs(costs.GetLegacySaleCandidates(invoice)) do
			local reviewed = {owner = costs.GetCurrentOwner(), identity = candidate.identity,
				quantity = candidate.quantity, revision = costs.GetRevision()}
			local description = L.legacySaleVariant:format(candidate.link or invoice.name, candidate.identity, candidate.quantity)
			children[#children + 1] = {text = description, func = function()
				local detail = L.legacySalePrompt:format(description, invoice.quantity, Coin(invoice.payoutCopper), reviewed.quantity)
				Prompt("FLUXUI_LEGACY_AUCTION_SALE", "%s", function()
					local live = actions.RecheckLegacyInvoice(invoice)
					local saved = live and costs.RecordLegacySale(live, reviewed)
					Flux.Print(saved and L.legacySaleSaved or L.legacySaleChanged)
					if saved and window and window:IsShown() then Snapshot() end
				end, nil, false, detail)
			end}
		end
		if #children == 0 then children[1] = {text = L.legacySaleEmpty, disabled = true} end
		return {text = L.legacySale, submenu = children}
	end

	local function RemoveCharacterMenu(row)
		local store = Inv.Store
		if not row.manual and (row.current or not store or not store.SupportsCharacterRemoval
			or not store.SupportsCharacterRemoval()) then return end
		local manual = row.manual
		local text = manual and L.removeCharacter or L.removeCachedCharacter
		return {text = text, func = function()
			local provider = Inv.GetSource and Inv.GetSource()
			local prompt = manual and L.removeCharacter
				or L.removeCachedPrompt:format(row.key, L.provider[provider] or L.provider.builtin)
			Prompt("FLUXUI_REMOVE_INVENTORY_CHARACTER", "%s", function()
				local removed, reason
				if manual then removed, reason = Account.RemoveManualCharacter(row.id)
				else removed, reason = Account.RemoveObservedCharacter(row) end
				if removed then
					if prefs.owner == row.id then prefs.owner = nil end
					Snapshot()
				else
					Flux.Print(L.removeBlocked[reason] or L.removeBlocked.changed)
				end
			end, nil, false, prompt)
		end}
	end

	local function RuleText(rule)
		local parts = {}
		for field, value in pairs(rule) do parts[#parts + 1] = (L.categoryRule[field] or field) .. " " .. tostring(value) end
		table.sort(parts)
		return table.concat(parts, " · ")
	end

	local function CategoryRuleMenu(id, kind, item)
		local function Add(rule)
			EditCategory(id, function(category)
				local rules, label = category[kind], RuleText(rule)
				for _, existing in ipairs(rules) do if RuleText(existing) == label then return end end
				rules[#rules + 1] = rule
				return true
			end)
		end
		local entries = { { text = L.nameRule, func = function()
			Prompt("FLUXUI_STORAGE_NAME_RULE", L.nameRulePrompt, function(value)
				local text = value and value:match("^%s*(.-)%s*$")
				if text and text ~= "" then Add({name = text:lower()}) end
			end, item and item.name or "", true)
		end } }
		if not item then return entries end
		local function AddChoice(label, rule)
			entries[#entries + 1] = { text = label, func = function() Add(rule) end }
		end
		if item.identity then AddChoice(L.selectedRule, {identity = item.identity}) end
		if item.class then
			AddChoice(item.className or RuleText({class = item.class}), {class = item.class})
			if item.subclass then
				local rule = {class = item.class, subclass = item.subclass}
				AddChoice(item.subclassName or RuleText(rule), rule)
			end
		end
		for _, field in ipairs({ "quality", "expansion", "profession" }) do
			if item[field] ~= nil then
				local rule = {[field] = item[field]}
				AddChoice(RuleText(rule), rule)
			end
		end
		if item.reagent == true then AddChoice(L.reagentRule, {reagent = true}) end
		if item.reagentType then
			local label = item.subclassName
			if (issecretvalue and issecretvalue(label)) or type(label) ~= "string" or label == "" then
				label = item.reagentType
			end
			AddChoice(L.reagentTypeRule:format(label), {reagentType = item.reagentType})
		end
		if item.professions then
			local ids = {}
			for id in pairs(item.professions) do ids[#ids + 1] = id end
			table.sort(ids)
			for _, id in ipairs(ids) do
				AddChoice(L.categoryRule.profession .. " " .. item.professions[id], {profession = id})
			end
		end
		return entries
	end

	local function CategoryMenu(id, owner, item)
		local category = Account.GetCategorySettings(id)
		if not category then return {} end
		local result = { { text = L.categoryPriority .. " (" .. tostring(category.priority) .. ")", func = function()
			Prompt("FLUXUI_STORAGE_CATEGORY_PRIORITY", L.priorityPrompt, function(text)
				local priority = tonumber(text)
				if not priority or priority % 1 ~= 0 then return end
				EditCategory(id, function(settings) settings.priority = priority; return true end)
			end, tostring(category.priority), true)
		end }, {text = L.include, submenu = CategoryRuleMenu(id, "include", item)},
			{text = L.exclude, submenu = CategoryRuleMenu(id, "exclude", item)} }
		for _, kind in ipairs({ "include", "exclude" }) do
			local key, remove = kind, {}
			if kind == "exclude" or #category[kind] > 1 then
				for i, rule in ipairs(category[kind]) do
					local index, label = i, RuleText(rule)
					remove[#remove + 1] = { text = label, func = function()
						EditCategory(id, function(settings)
							local rules = settings[key]
							if not rules[index] or RuleText(rules[index]) ~= label or key == "include" and #rules == 1 then return end
							table.remove(rules, index)
							return true
						end)
					end }
				end
			end
			if #remove > 0 then
				result[#result + 1] = {text = kind == "include" and L.removeInclude or L.removeExclude, submenu = remove}
			end
		end
		if owner then
			local function PlaceDestination(first)
				EditCategory(id, function(settings)
					return SetCategoryDestination(settings, owner.id, first and "primary" or "fallback")
				end)
			end
			result[#result + 1] = {text = L.preferDestination, func = function() PlaceDestination(true) end}
			result[#result + 1] = {text = L.appendDestination, func = function() PlaceDestination(false) end}
		end
		local destinations = {}
		for i, key in ipairs(category.destinations) do
			local index, character = i, characterIndex[key]
			destinations[#destinations + 1] = { text = ("%d. %s"):format(index, character and character.name or key), func = function()
				EditCategory(id, function(settings)
					if settings.destinations[index] ~= key then return end
					table.remove(settings.destinations, index)
					return true
				end)
			end }
		end
		if #destinations > 0 then result[#result + 1] = {text = L.removeDestination, submenu = destinations} end
		return result
	end


	local function SelectableStacks(stacks)
		local available, selected = {}, true
		for _, stack in ipairs(stacks) do
			local owner = characterIndex[stack.owner]
			local bag, slot = tonumber(stack.container), tonumber(stack.slot)
			if owner and owner.current and stack.source == "bags" and stack.identity and bag and slot then
				local key = bag .. ":" .. slot
				available[key] = stack
				local previous = chosenStacks[key]
				if not previous or previous.identity ~= stack.identity or previous.quantity ~= stack.quantity then selected = false end
			end
		end
		return available, selected
	end

	local function ReviewManualCost(item, correcting)
		local costs = Flux.AcquisitionCosts
		local physical = Account.GetCarriedCostQuantity(item.identity)
		local basis = costs.GetManualBasis(item.identity, physical)
		if not basis or correcting and #basis.correctable == 0 or not correcting and basis.assignable == 0 then
			Flux.Print(L.costNoBasis)
			return
		end
		local label = item.link or item.name or item.identity
		local detail, initial
		if correcting then
			local rows = {}
			for index = 1, math.min(5, #basis.correctable) do
				local entry = basis.correctable[index]
				local stamp = date and date("%Y-%m-%d %H:%M", entry.at) or tostring(entry.at)
				rows[index] = ("%d. %s · %d × %s"):format(index, stamp, entry.quantity, Coin(entry.copper))
			end
			detail, initial = L.correctCostPrompt:format(label, table.concat(rows, "\n")), "1, " .. basis.correctable[1].copper
		else
			detail, initial = L.manualCostPrompt:format(label, basis.assignable), ""
		end
		local key = correcting and "FLUXUI_CORRECT_ACCOUNT_COST" or "FLUXUI_ASSIGN_ACCOUNT_COST"
		Prompt(key, "%s", function(text)
			local first, copper = (text or ""):match("^%s*(%d+)%s*,%s*(%d+)%s*$")
			first, copper = tonumber(first), tonumber(copper)
			local lot = correcting and first and first <= 5 and basis.correctable[first]
			if not first or first < 1 or not copper or correcting and not lot then Flux.Print(L.costInput); return end
			if costs.GetRevision() ~= basis.revision or costs.GetCurrentOwner() ~= basis.owner
				or Account.GetCarriedCostQuantity(item.identity) ~= physical then
				Flux.Print(L.costChanged)
				return
			end
			local id = costs.NewTransactionID()
			if not id then return end
			local receipt = {id = id, owner = basis.owner, identity = lot and lot.identity or item.identity,
				quantity = lot and lot.quantity or first, copper = copper, confirmed = true,
				at = GetServerTime and GetServerTime() or time(), revision = basis.revision}
			local saved
			if lot then
				receipt.acquisitionID = lot.id
				saved = costs.CorrectAcquisition(receipt)
			else
				saved = costs.AssignManualCost(receipt, physical)
			end
			Flux.Print(saved and L.costSaved or L.costInput)
			if saved and window and window:IsShown() then Snapshot() end
		end, initial, true, detail)
	end

	local function ItemActions(tile, row)
		if not row then return end
		selectedItem = row
		local group = tile.group
		local entries = {}
		if StaticPopupDialogs and StaticPopup_Show then
			entries[1] = {text = L.itemDetails, action = function()
				if tile.group == group then ShowItemDetails(group) end
			end}
		end
		local actions = Account.actions
		if actions and actions.RequestStock then
			entries[#entries + 1] = { text = L.request, action = function() actions.RequestStock(row, tile) end }
		end
		if StockpileEditor() then
			entries[#entries + 1] = { text = L.stockpile, action = function() Account.OpenStockpile(row) end }
		end
		if actions and actions.OpenRecipes then
			entries[#entries + 1] = { text = L.craft, action = function() actions.OpenRecipes(row, tile) end }
		end
		local preview = Account.PreviewStorageTransfer(tile.group.stacks)
		if preview then
			entries[#entries + 1] = { text = L.routing, action = function() ShowTransfer(preview) end }
		end
		local stacks, carried = tile.group.stacks, 0
		local available, selected = SelectableStacks(stacks)
		if next(available) then
			local _, carriedItem = next(available)
			entries[#entries + 1] = {text = L.assignCost, action = function() ReviewManualCost(carriedItem, false) end}
			entries[#entries + 1] = {text = L.correctCost, action = function() ReviewManualCost(carriedItem, true) end}
			if compact and Account.IsOutgoingStackSelected then
				local queued = true
				for _, stack in pairs(available) do
					if not Account.IsOutgoingStackSelected(stack) then queued = false; break end
				end
				entries[#entries + 1] = {text = queued and "Remove from mail queue" or "Add to mail queue", action = function()
					for _, stack in pairs(available) do
						if Account.IsOutgoingStackSelected(stack) == queued then Account.ToggleOutgoingStack(stack) end
					end
				end}
			end
			entries[#entries + 1] = { text = selected and L.deselectStacks or L.selectStacks, action = function()
				for key, stack in pairs(available) do
					if selected then
						if chosenStacks[key] then chosenStacks[key], chosenCount = nil, chosenCount - 1 end
					else
						if not chosenStacks[key] then chosenCount = chosenCount + 1 end
						chosenStacks[key] = stack
					end
				end
				Render()
			end }
		end
		for _, stack in ipairs(stacks) do
			if stack.source == "bags" then carried = carried + stack.quantity end
		end
		if carried > 1 then
			entries[#entries + 1] = { text = L.partialTransfer, action = function()
				Prompt("FLUXUI_STORAGE_TRANSFER_QUANTITY", L.transferQuantity, function(text)
					local quantity = tonumber(text) or 0
					local plan, rejected = Account.PreviewStorageTransfer(stacks, quantity)
					if plan then ShowTransfer(plan) elseif not Account.PrintStorageTransferExclusions(rejected) then Flux.Print(L.transferChanged) end
				end, "", true)
			end }
		end
		if row.categoryID and snapshot then
			entries[#entries + 1] = { text = L.categoryTransfer, action = function()
				local rows = {}
				for _, item in ipairs(snapshot.items) do
					if item.categoryID == row.categoryID and item.source == "bags" and item.owner == row.owner then
						rows[#rows + 1] = item
					end
				end
				local plan, rejected = Account.PreviewStorageTransfer(rows)
				if plan then ShowTransfer(plan) elseif not Account.PrintStorageTransferExclusions(rejected) then Flux.Print(L.transferChanged) end
			end }
		end
		if MenuUtil and MenuUtil.CreateContextMenu and #entries > 0 then
			MenuUtil.CreateContextMenu(tile, function(_, menu)
				for _, entry in ipairs(entries) do menu:CreateButton(entry.text, entry.action) end
			end)
		elseif #entries > 0 and UIDropDownMenu_Initialize and UIDropDownMenu_CreateInfo and ToggleDropDownMenu then
			window.itemMenu = window.itemMenu or CreateFrame("Frame", name .. "Menu", window, "UIDropDownMenuTemplate")
			UIDropDownMenu_Initialize(window.itemMenu, function()
				for _, entry in ipairs(entries) do
					local info = UIDropDownMenu_CreateInfo()
					info.text, info.func, info.notCheckable = entry.text, entry.action, true
					UIDropDownMenu_AddButton(info)
				end
			end, "MENU")
			ToggleDropDownMenu(1, nil, window.itemMenu, tile, 0, 0)
		end
	end

	local function PlaceStockpileBeside(frame, auction)
		if not auction or auction == frame or not auction:IsVisible() then return end
		local left, right, top, bottom = auction:GetLeft(), auction:GetRight(), auction:GetTop(), auction:GetBottom()
		if not (left and right and top and bottom) then return end
		local parentScale = UIParent:GetEffectiveScale()
		local auctionScale, scale = auction:GetEffectiveScale() / parentScale, frame:GetEffectiveScale() / parentScale
		left, right, top, bottom = left * auctionScale, right * auctionScale, top * auctionScale, bottom * auctionScale
		local screenWidth, screenHeight = UIParent:GetSize()
		local width, height, gap = frame:GetWidth() * scale, frame:GetHeight() * scale, 10
		local x, y = nil, math.min(top, screenHeight)
		if right + gap + width <= screenWidth then
			x = right + gap
		elseif left - gap >= width then
			x = left - gap - width
		elseif bottom - gap >= height then
			x, y = left, bottom - gap
		elseif top + gap + height <= screenHeight then
			x, y = left, top + gap + height
		else
			return
		end
		if not frame.stockpilePreviousPoints then
			local points = {}
			for index = 1, frame:GetNumPoints() do
				points[index] = { frame:GetPoint(index) }
			end
			frame.stockpilePreviousPoints = points
		end
		-- An independent anchor keeps the window usable after the Auction House closes.
		frame:ClearAllPoints()
		frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT",
			math.max(0, math.min(x, screenWidth - width)) / scale, math.max(y, height) / scale)
	end

	local function CloseStockpile(frame)
		local size = frame.stockpileSize
		if not size then return end
		frame.stockpileSize = nil
		frame.stockpileDock:Hide()
		frame:SetSize(size.width, size.height)
		local points = frame.stockpilePreviousPoints
		if points then
			frame.stockpilePreviousPoints = nil
			frame:ClearAllPoints()
			for _, point in ipairs(points) do frame:SetPoint(unpack(point)) end
		end
		frame.stockpileBack:Hide()
		frame.inventoryAssignments:Show()
		frame.inventoryGrip:Show()
	end

	local function BuildStandalone()
		local placement = prefs
		local frame = Flux.ItemWindow.Window("FluxUIAccountInventoryWindow", L.title)
		local width = math.max(535, math.min(760, tonumber(placement.width) or 546))
		local height = math.max(268, math.min(585, tonumber(placement.height) or 390))
		frame:SetSize(width, height)
		frame:SetPoint("CENTER", UIParent, "CENTER", placement.x or 0, placement.y or 0)
		frame:SetClampedToScreen(true)
		frame:SetMovable(true)
		frame:EnableMouse(true)
		frame:SetResizable(true)
		if frame.SetResizeBounds then frame:SetResizeBounds(535, 268, 760, 585)
		elseif frame.SetMinResize and frame.SetMaxResize then
			frame:SetMinResize(535, 268)
			frame:SetMaxResize(760, 585)
		end
		local grip = CreateFrame("Button", nil, frame)
		frame.inventoryGrip = grip
		grip:SetSize(16, 16)
		grip:SetPoint("BOTTOMRIGHT", -5, 5)
		grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
		grip:SetScript("OnMouseDown", function(_, key) if key == "LeftButton" then frame:StartSizing("BOTTOMRIGHT") end end)
		grip:SetScript("OnMouseUp", function()
			frame:StopMovingOrSizing()
			placement.width, placement.height = frame:GetSize()
		end)
		if UISpecialFrames then UISpecialFrames[#UISpecialFrames + 1] = frame:GetName() end
		local inset = frame.Inset
		if inset then
			inset:ClearAllPoints()
			inset:SetPoint("TOPLEFT", 9, -87)
			inset:SetPoint("BOTTOMRIGHT", -9, 36)
			inset:Show()
		end
		local assignments = Button(frame, L.assignmentShort, 92, function()
			CloseStockpile(frame)
			if not frame.assignments then
				local area = CreateFrame("Frame", nil, frame)
				area:SetSize(274, 380)
				area:SetPoint("TOP", 0, -31)
				local back = Button(area, BACK or "Back", 58, function()
					area:Hide()
					Account.Open()
				end)
				back:SetPoint("TOPRIGHT")
				frame.assignments = area
			end
			if frame:GetHeight() < 414 then frame:SetHeight(414) end
			window:Hide()
			Account.ShowMailboxAssignments(frame.assignments)
			frame.assignments:Show()
		end)
		assignments:SetPoint("TOPRIGHT", -34, -1)
		frame.inventoryAssignments = assignments

		local function DropOnStockpile()
			local _, receive = StockpileEditor()
			local kind = receive and GetCursorInfo and GetCursorInfo()
			if issecretvalue and issecretvalue(kind) or kind ~= "item" then return false end
			if frame.stockpileSize or view.OpenStockpile() then receive() end
			return true
		end
		local stockpile = Button(frame, L.stockpileLaunch, 84, function()
			if not DropOnStockpile() then view.OpenStockpile() end
		end)
		stockpile:SetFrameLevel(frame:GetFrameLevel() + 5)
		stockpile:SetScript("OnReceiveDrag", DropOnStockpile)
		frame.stockpileButton = stockpile
		local back = Button(frame, L.inventoryBack, 126, function() view.OpenStandalone() end)
		back:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -34, -1)
		back:SetFrameLevel(frame:GetFrameLevel() + 6)
		back:Hide()
		frame.stockpileBack = back

		-- The full-size inventory body receives mouse input above the window frame.
		local drag = CreateFrame("Frame", nil, frame)
		drag:SetHeight(25)
		drag:SetFrameLevel(frame:GetFrameLevel() + 4)
		drag:EnableMouse(true)
		drag:RegisterForDrag("LeftButton")
		local dragging
		local function StopDragging()
			if not dragging then return end
			dragging = nil
			frame:StopMovingOrSizing()
			if frame.SetUserPlaced then frame:SetUserPlaced(false) end
			local x, y = frame:GetCenter()
			local cx, cy = UIParent:GetCenter()
			if x and y and cx and cy then placement.x, placement.y = x - cx, y - cy end
		end
		drag:SetScript("OnDragStart", function()
			frame.stockpilePreviousPoints = nil
			frame:StartMoving()
			dragging = true
		end)
		drag:SetScript("OnDragStop", StopDragging)
		frame:HookScript("OnHide", function()
			StopDragging()
			CloseStockpile(frame)
			if window and window:GetParent() == frame and window:IsShown() then window:Hide() end
		end)
		frame.inventoryDrag = drag
		return frame
	end

	local function SetFilterWidth(control, width)
		if control._fluxModern == false and UIDropDownMenu_SetWidth then
			UIDropDownMenu_SetWidth(control, math.max(1, width - 32))
		end
		control:SetWidth(width)
	end

	local function SizeCompactFilters(frame, width)
		local filterWidth = math.max(2, width - 22)
		local ownerWidth = math.floor(filterWidth * 0.54)
		SetFilterWidth(frame.owner, ownerWidth)
		SetFilterWidth(frame.source, filterWidth - ownerWidth)
	end

	local function SizeStandaloneFilters(frame, width)
		local filterWidth = width - 190
		local ownerWidth = math.floor(filterWidth * 0.53)
		SetFilterWidth(frame.owner, ownerWidth)
		SetFilterWidth(frame.source, filterWidth - ownerWidth)
	end

	local function SizeGrid(frame, width, height)
		local stride = compact and COMPACT_STEP or STEP
		local maximum = compact and MAX_TILES or MAX_STANDALONE_TILES
		local usableWidth, usableHeight = width - 36, height - 136
		local size = SIZE
		if compact then
			usableWidth, usableHeight = width - 16, height - 53
			size = COMPACT_SIZE
		end
		columns = math.max(1, math.min(maximum, math.floor((usableWidth + stride - size) / stride)))
		visibleRows = math.max(1, math.min(math.floor((usableHeight + stride - size) / stride), math.floor(maximum / columns)))
		columnStep, rowStep = stride, stride
		if columns > 1 then columnStep = (usableWidth - size) / (columns - 1) end
		if compact then
			if visibleRows > 1 then rowStep = math.min(STEP, (usableHeight - size) / (visibleRows - 1)) end
		end
		for index = #tiles + 1, columns * visibleRows do frame:AddTile(index) end
	end

	local function Build(parent)
		offset = 0
		local frame = CreateFrame("Frame", name, parent)
		frame:SetAllPoints(parent)
		frame:EnableMouse(true)
		frame:SetScript("OnSizeChanged", function(self, width, height)
			if not self.AddTile or width <= 0 or height <= 0 then return end
			SizeGrid(self, width, height)
			if compact then SizeCompactFilters(self, width) else SizeStandaloneFilters(self, width) end
			if result then Render() end
		end)
		frame:EnableMouseWheel(true)
		frame:SetScript("OnMouseWheel", function(_, delta)
			offset = offset - delta
			Render()
		end)
		local dropdown = ns.FluxBlizzardDropdown
		frame.owner = dropdown.Create(frame, name .. "Character", 180, { stretch = true })
		frame.owner:SetPoint("TOPLEFT", 12, -30)
		SetFilterWidth(frame.owner, 180)
		local function OwnerMenu()
			local entries = { { text = L.allOwners, checked = function() return not characterIndex[prefs.owner] end,
				func = function() prefs.owner = nil; Snapshot() end } }
			if not snapshot then return entries end
			for _, character in ipairs(snapshot.characters) do
				if not character.roles.hidden or character.id == prefs.owner or prefs.role == "hidden" then
					local row = character
					local label = row.name .. (row.realm and " · " .. row.realm or "")
					if row.manual then label = label .. " · " .. L.unverified end
					entries[#entries + 1] = { text = label, checked = function() return prefs.owner == row.id end,
						func = function() prefs.owner = row.id; prefs.role = nil; Snapshot() end }
				end
			end
			return entries
		end
		frame.source = dropdown.Create(frame, name .. "Source", 170, { stretch = true })
		frame.source:SetPoint("LEFT", frame.owner, "RIGHT", 3, 0)
		SetFilterWidth(frame.source, 170)
		local function SourceMenu()
			local function SourceEntry(label, source)
				return { text = label, checked = function() return ActiveSource() == source end,
					func = function() prefs.source = source; Snapshot() end }
			end
			local entries = { SourceEntry(compact and L.compactAllSources or L.allSources) }
			if not snapshot then return entries end
			for _, source in ipairs(SOURCES) do
				if snapshot.sources[source] then
					entries[#entries + 1] = SourceEntry(L.locations[source], source)
				end
			end
			local actions = Account.actions
			if actions and actions.HasStockpilePolicies and actions.HasStockpilePolicies() then
				entries[#entries + 1] = SourceEntry(L.locations.stockpile, "stockpile")
			end
			if actions and actions.ListCrafts then
				entries[#entries + 1] = SourceEntry(L.locations.crafts, "crafts")
			end
			return entries
		end
		local editingCategory
		local options = dropdown.Create(frame, name .. "Options", 150, { stretch = true })
		frame.options = options
		options:SetPoint("LEFT", frame.source, "RIGHT", 3, 0)
		SetFilterWidth(options, 150)
		options:FluxSetText(L.roles .. " / " .. L.providers)
		local function FilterTooltip(control, label)
			control:HookScript("OnEnter", function(self)
				if not compact or not GameTooltip then return end
				GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
				GameTooltip:SetText(label())
				GameTooltip:Show()
			end)
			control:HookScript("OnLeave", function()
				if compact and GameTooltip then GameTooltip:Hide() end
			end)
		end
		FilterTooltip(frame.owner, function()
			local row = characterIndex and characterIndex[prefs.owner]
			return row and (row.name .. (row.realm and " · " .. row.realm or "")) or L.allOwners
		end)
		FilterTooltip(frame.source, function() return L.locations[ActiveSource()] or L.allSources end)
		FilterTooltip(options, function() return L.filters end)
		local function SortMenu()
			local entries = {}
			for _, mode in ipairs(SORTS) do
				local key = mode
				entries[#entries + 1] = { text = L.sort[key], checked = function() return (prefs.sort or "name") == key end,
					func = function()
						prefs.sort = key
						frame.sort:FluxSetText(L.sort[key])
						Filter(true)
					end }
			end
			return entries
		end
		local function OptionsMenu()
			local entries = {}
			if not snapshot then return entries end
			local owner = characterIndex[prefs.owner]
			if compact then
				if prefs.owner or prefs.source or prefs.role or prefs.faction or prefs.realm or prefs.group or prefs.category then
					entries[#entries + 1] = { text = L.resetFilters, func = function()
						ClearInventoryFilters()
						Snapshot()
					end }
				end
				entries[#entries + 1] = { text = L.assignments, func = function()
					Flux.Mail.OpenCharacterAssignments()
				end }
				entries[#entries + 1] = { text = L.sortBy, submenuId = "sort", submenu = SortMenu }
				if StockpileEditor() then
					entries[#entries + 1] = { text = L.stockpileSettings, func = function() Account.OpenStockpile() end }
				end
				if Flux.Mail.OpenMailboxTransfers then
					entries[#entries + 1] = { text = L.transfers, func = Flux.Mail.OpenMailboxTransfers }
				end
				entries[#entries + 1] = { text = L.slots, checked = function() return prefs.physical == true end,
					func = function() prefs.physical = not prefs.physical; Filter(true) end }
				entries[#entries + 1] = { divider = true }
			end
			if Account.actions and Account.actions.ListCrafts and not prefs.source then
				entries[#entries + 1] = {text = L.showCrafting, checked = ShowCrafting,
					func = function() prefs.showCrafting = not ShowCrafting(); Filter(true) end}
			end
			entries[#entries + 1] = {text = L.showSoulbound, checked = ShowSoulbound, func = function()
				local shown = ShowSoulbound()
				local saved, id = SelectedCharacterPreferences()
				if ViewingOwnBank() then
					prefs.showOwnBankSoulbound = not shown
				elseif saved then
					if type(saved.characterSoulbound) ~= "table" then saved.characterSoulbound = {} end
					saved.characterSoulbound[id] = not shown
				else
					prefs.showSoulbound = not shown
				end
				Filter(true)
			end}
			local sale = LegacySaleMenu()
			if sale then entries[#entries + 1] = sale end
			local plan, index, sending, unresolved, _, _, reviewable = Account.GetStorageTransferPlan()
			if plan then
				local label = ((unresolved or reviewable) and L.unresolvedTransfer or sending and L.waitingTransfer or L.resumeTransfer)
					:format(index, #plan.parcels)
				entries[#entries + 1] = { text = label, disabled = sending and not reviewable, func = function()
					if reviewable or unresolved or Account.GetStorageTransferIssue and Account.GetStorageTransferIssue(plan, index) then
						Account.ReviewStorageTransferPlan()
					else
						ShowTransfer(plan, index)
					end
				end }
				if not sending then entries[#entries + 1] = { text = L.cancelTransfer, func = Account.CancelStorageTransfer } end
				entries[#entries + 1] = { divider = true }
			end
			local waiting = Account.ListQueuedStorageTransfers and Account.ListQueuedStorageTransfers()
			if waiting and #waiting > 0 then
				local choices = {}
				for _, row in ipairs(waiting) do
					local id = row.id
					choices[#choices + 1] = { text = L.waitingTransferRow:format(row.recipient, row.quantity, row.parcelCount),
						submenuId = id, submenu = {
							{ text = L.inspectWaitingTransfer, func = function() Account.InspectQueuedStorageTransfer(id) end },
							{ text = L.cancelWaitingTransfer, func = function() Account.ReviewCancelQueuedStorageTransfer(id) end },
						},
					}
				end
				entries[#entries + 1] = { text = L.waitingTransfers:format(#waiting), submenuId = "waiting-transfers", submenu = choices }
			end
			if chosenCount > 0 then
				entries[#entries + 1] = {text = L.previewSelection:format(chosenCount), func = function()
					local rows = {}
					for _, stack in pairs(chosenStacks) do rows[#rows + 1] = stack end
					table.sort(rows, function(a, b)
						local bagA, bagB = tonumber(a.container), tonumber(b.container)
						if bagA ~= bagB then return bagA < bagB end
						return tonumber(a.slot) < tonumber(b.slot)
					end)
					local plan, rejected = Account.PreviewStorageTransfer(rows)
					if plan then ShowTransfer(plan) elseif not Account.PrintStorageTransferExclusions(rejected) then Flux.Print(L.transferChanged) end
				end}
				entries[#entries + 1] = {text = L.clearSelection, func = function()
					chosenStacks, chosenCount = {}, 0
					Render()
				end}
			end
			entries[#entries + 1] = { text = L.addCharacter, func = function()
				Prompt("FLUXUI_ADD_INVENTORY_CHARACTER", L.characterPrompt, function(value)
					local id = Account.RegisterCharacter(value)
					if id then prefs.owner = id; Snapshot() end
				end, "", true)
			end }
			if owner then
				entries[#entries + 1] = {text = L.characterDetails, func = function() ShowCharacterDetails(owner) end}
				entries[#entries + 1] = { text = L.editGroup, func = function()
					EditCharacterGroup(owner, Snapshot)
				end }
				local remove = RemoveCharacterMenu(owner)
				if remove then entries[#entries + 1] = remove end
				if selectedItem and selectedItem.identity then
					local item = selectedItem
					entries[#entries + 1] = { text = L.createCategory, func = function()
						Prompt("FLUXUI_ADD_STORAGE_CATEGORY", L.categoryPrompt, function(value)
							local id = value and value:match("^%s*(.-)%s*$")
							if not id or id == "" then return end
							if Account.GetCategorySettings(id) then Flux.Print(L.categoryExists)
							else Account.SetCategory(id, { name = id, include = { { identity = item.identity } }, destinations = { owner.id } }) end
						end, "", true)
					end }
					if not owner.manual and not owner.roles.hidden then
						entries[#entries + 1] = { text = L.useItemDestination, func = function()
							if Account.SetItemDestination(item.identity, owner.id) then Snapshot() end
						end }
					end
				end
			end
			if selectedItem and selectedItem.identity and Account.GetItemDestination(selectedItem.identity) then
				local identity = selectedItem.identity
				entries[#entries + 1] = { text = L.clearItemDestination, func = function()
					if Account.SetItemDestination(identity, nil) then Snapshot() end
				end }
			end
			local categories = {}
			local editingName
			for _, entry in ipairs(Account.ListCategories()) do
				local id = entry.id
				if editingCategory == id then editingName = entry.name end
				categories[#categories + 1] = {text = entry.name, func = function() editingCategory = id end}
			end
			if #categories > 0 then
				local label = editingName and L.editCategories .. " · " .. editingName or L.editCategories
				entries[#entries + 1] = {text = label, submenuId = "categories", submenu = categories}
			end
			if editingName then
				for _, entry in ipairs(CategoryMenu(editingCategory, owner, selectedItem)) do entries[#entries + 1] = entry end
				entries[#entries + 1] = {text = L.closeCategory, func = function() editingCategory = nil end}
			end
			entries[#entries + 1] = { divider = true }
			for _, role in ipairs(ROLE_ORDER) do
				local key = role
				entries[#entries + 1] = { text = L.role[role], func = function()
					if owner then Account.SetRole(owner.id, key, not owner.roles[key]); Snapshot()
					else prefs.role = prefs.role ~= key and key or nil; Filter(true) end
				end, checked = function() return owner and owner.roles[key] == true or prefs.role == key end }
			end
			for _, field in ipairs({ "faction", "realm", "group", "category" }) do
				local key = field
				local values, choices = {}, {}
				if key == "category" then
					for _, item in ipairs(snapshot.items) do
						if item.categoryID then values[item.categoryID] = item.category or item.categoryID end
					end
				else
					for _, character in ipairs(snapshot.characters) do
						local value = character[key]
						if type(value) == "string" then values[value] = value end
					end
				end
				for value, label in pairs(values) do choices[#choices + 1] = { value = value, label = label } end
				table.sort(choices, function(a, b) return a.label < b.label end)
				if #choices > 0 then
					local children = { { text = L.clearFilter, func = function() prefs[key] = nil; Filter(true) end } }
					for _, choice in ipairs(choices) do
						local value = choice.value
						children[#children + 1] = { text = (prefs[key] == value and "✓ " or "") .. choice.label,
							func = function() prefs[key] = value; Filter(true) end }
					end
					entries[#entries + 1] = { text = L[key], submenuId = key, submenu = children }
				end
			end
			entries[#entries + 1] = { divider = true }
			for _, provider in ipairs({ "automatic", "builtin", "syndicator" }) do
				local key = provider
				entries[#entries + 1] = { text = L.provider[key], func = function()
					Account.SetProviderPreference(key)
					Flux.Print(L.providerChanged)
				end, checked = function() return Account.GetProviderPreference() == key end }
			end
			return entries
		end
		frame.search = CreateFrame("EditBox", nil, frame, "SearchBoxTemplate")
		frame.search:SetSize(228, 22)
		frame.search:SetPoint("TOPLEFT", 18, -62)
		frame.search:SetAutoFocus(false)
		frame.search:SetMaxLetters(80)
		frame.search:SetText(prefs.query or "")
		frame.search:HookScript("OnTextChanged", function(self)
			prefs.query = self:GetText():match("^%s*(.-)%s*$")
			if snapshot then Filter(true) end
		end)
		frame.search:SetScript("OnEscapePressed", frame.search.ClearFocus)
		frame.search:SetScript("OnEnterPressed", frame.search.ClearFocus)
		frame.mode = Button(frame, prefs.physical and L.slots or L.aggregate, 100, function(self)
			prefs.physical = not prefs.physical
			self:SetText(prefs.physical and L.slots or L.aggregate)
			Filter(true)
		end)
		frame.mode:SetPoint("LEFT", frame.search, "RIGHT", 8, 0)
		local sort = dropdown.Create(frame, name .. "Sort", 98, { stretch = true })
		frame.sort = sort
		sort:SetWidth(98)
		sort:FluxSetText(L.sort[prefs.sort] or L.name)
		sort:FluxSetMenu(SortMenu)
		sort:SetPoint("LEFT", frame.mode, "RIGHT", 5, 0)
		local refresh = Button(frame, L.refresh, 76, function() Snapshot() end)
		frame.refresh = refresh
		refresh:SetPoint("LEFT", sort, "RIGHT", 5, 0)
		local function PageButton(label, title, direction, x)
			local button = Button(frame, label, 26, function()
				offset = offset + direction * visibleRows
				Render()
			end)
			button:SetPoint("BOTTOMLEFT", x, 8)
			button:SetScript("OnEnter", function(self)
				if not GameTooltip then return end
				GameTooltip:SetOwner(self, "ANCHOR_TOP")
				GameTooltip:SetText(title)
				GameTooltip:Show()
			end)
			button:SetScript("OnLeave", function(self)
				if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
			end)
			button:Hide()
			return button
		end
		frame.previousPage = PageButton("<", L.previousPage, -1, 13)
		frame.nextPage = PageButton(">", L.nextPage, 1, 42)
		function frame:AddTile(index)
			local tile = CreateFrame("Button", nil, frame)
			tile:SetSize(SIZE, SIZE)
			tile:RegisterForClicks("LeftButtonUp", "RightButtonUp")
			Flux.ItemWindow.CreateItemSlotArt(tile)
			tile.request = tile:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
			tile.request:SetPoint("TOPRIGHT", -2, -2)
			tile.request:SetJustifyH("RIGHT")
			tile.request:SetTextColor(1, 0.82, 0)
			tile.craftLabel = tile:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
			tile.craftLabel:SetPoint("TOP", 0, -2)
			tile.craftLabel:SetText(L.craftBadge)
			tile.craftLabel:SetTextColor(1, 0.82, 0)
			tile.craftBackground = tile:CreateTexture(nil, "OVERLAY", nil, -1)
			tile.craftBackground:SetPoint("TOPLEFT", 2, -1)
			tile.craftBackground:SetPoint("BOTTOMRIGHT", tile, "TOPRIGHT", -2, -13)
			tile.craftBackground:SetColorTexture(0.1, 0.07, 0.02, 0.9)
			tile.craftCount = tile:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
			tile.craftCount:SetPoint("BOTTOMLEFT", 2, 2)
			tile.craftCount:SetTextColor(1, 0.82, 0)
			tile:SetScript("OnEnter", Tooltip)
			tile:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
			tile:SetScript("OnClick", function(self, key)
				local group = self.group
				if not group then return end
				local item, actions = group.item, Account.actions
				local menu = IsAltKeyDown and IsAltKeyDown()
				local stockClick = not group.craft and not menu and actions and actions.ClickStock
				local bulk = stockClick and IsShiftKeyDown and IsShiftKeyDown()
					and not (IsControlKeyDown and IsControlKeyDown())
				local modified = key == "LeftButton" and item.link and HandleModifiedItemClick and not menu
				if modified and not bulk and HandleModifiedItemClick(item.link) then return end
				feedbackView = view
				selectedItem = item
				if group.craft then
					if actions and actions.AdjustCraftQueue and not menu then
						local _, message = actions.AdjustCraftQueue(group.craft, key == "RightButton" and -1 or 1)
						if message then window.status:SetText(message) end
						RenderRequests()
						RefreshOtherStockDetails(view)
					elseif actions and actions.OpenCraft and key == "LeftButton" then
						actions.OpenCraft(group.craft, self)
					end
					return
				end
				if stockClick then
					local pooled = not prefs.physical and not characterIndex[prefs.owner]
					local units = bulk and 10 or 1
					local delta = key == "RightButton" and -units or units
					local handled, message = stockClick(item, key, self, pooled, ActiveSource(), group.stacks, delta, not prefs.physical)
					if message then window.status:SetText(message) end
					if handled then
						RenderRequests()
						RefreshOtherStockDetails(view)
						return
					end
				end
				if bulk and modified and HandleModifiedItemClick(item.link) then return end
				if key == "RightButton" or menu then ItemActions(self, item) end
			end)
			tiles[index] = tile
		end
		for index = 1, MAX_TILES do frame:AddTile(index) end
		frame.gold = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		frame.status = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		frame.status:SetPoint("BOTTOMLEFT", 18, 12)
		frame:SetScript("OnHide", function()
			CancelGoldExpiry()
			frame.search:ClearFocus()
			snapshot, result, characterIndex, selectedItem = nil, nil, nil, nil
			chosenStacks, chosenCount = {}, 0
			local actions = Account.actions
			local paintCooldown = actions and actions.PaintCraftCooldown
			for _, tile in ipairs(tiles) do
				if paintCooldown and tile.group and tile.group.craft then paintCooldown(tile) end
				tile.group = nil
			end
			UpdateItemExpiry()
		end)
		frame:SetScript("OnShow", function() UpdateItemExpiry() end)
		window = frame
		return function()
			frame.owner:FluxSetMenu(OwnerMenu)
			frame.source:FluxSetMenu(SourceMenu)
			options:FluxSetMenu(OptionsMenu)
		end
	end

	local function OpenView(parent, options)
		if InCombatLockdown and InCombatLockdown() then return false end
		local initializeMenus
		if not window then initializeMenus = Build(parent) end
		if window:GetParent() ~= parent then
			window:Hide()
			window:SetParent(parent)
			window:ClearAllPoints()
			window:SetAllPoints(parent)
		end
		local width, height = parent:GetSize()
		if width and height and width > 0 and height > 0 then SizeGrid(window, width, height) end
		local cellSize = compact and COMPACT_SIZE or SIZE
		for _, tile in ipairs(tiles) do
			if tile:GetWidth() ~= cellSize then tile:SetSize(cellSize, cellSize) end
		end
		if compact then
			SizeCompactFilters(window, width and width > 0 and width or 260)
			SetFilterWidth(window.options, 79)
		else
			SizeStandaloneFilters(window, width and width > 0 and width or 546)
			SetFilterWidth(window.options, 148)
		end
		window.options:FluxSetText(compact and L.filters or (L.roles .. " / " .. L.providers))
		local instructions = SEARCH or "Search"
		if window.search.SetInstructions then
			window.search:SetInstructions(instructions)
		elseif window.search.Instructions then
			window.search.Instructions:SetText(instructions)
		end
		window.mode:SetShown(not compact)
		window.mode:SetText(prefs.physical and L.slots or L.aggregate)
		window.sort:SetShown(not compact)
		window.sort:FluxSetText(L.sort[prefs.sort] or L.name)
		window.owner:ClearAllPoints()
		window.source:ClearAllPoints()
		window.mode:ClearAllPoints()
		window.options:ClearAllPoints()
		window.search:ClearAllPoints()
		window.sort:ClearAllPoints()
		window.refresh:ClearAllPoints()
		window.status:ClearAllPoints()
		window.gold:ClearAllPoints()
		window.gold:SetPoint("BOTTOMRIGHT", compact and -8 or -24, compact and 6 or 12)
		window.status:SetPoint("BOTTOMLEFT", 12, compact and 6 or 12)
		window.status:SetJustifyH("LEFT")
		if compact then
			window.owner:SetPoint("TOPLEFT", parent.filterHeader, "TOPLEFT", 8, 0)
			window.source:SetPoint("LEFT", window.owner, "RIGHT", 6, 0)
			window.options:SetPoint("TOPRIGHT", -8, -3)
			window.search:SetPoint("TOPLEFT", 8, -3)
			window.search:SetPoint("RIGHT", window.options, "LEFT", -8, 0)
			window.refresh:SetPoint("RIGHT", parent.refreshAnchor, "LEFT", -7, 0)
			window.status:SetPoint("BOTTOMRIGHT", window.gold, "BOTTOMLEFT", -8, 0)
		else
			window.owner:SetPoint("TOPLEFT", 14, -30)
			window.source:SetPoint("LEFT", window.owner, "RIGHT", 6, 0)
			window.options:SetPoint("LEFT", window.source, "RIGHT", 6, 0)
			window.refresh:SetPoint("TOPRIGHT", -16, -61)
			window.sort:SetPoint("RIGHT", window.refresh, "LEFT", -6, 0)
			window.mode:SetPoint("RIGHT", window.sort, "LEFT", -6, 0)
			window.search:SetPoint("TOPLEFT", 14, -61)
			window.search:SetPoint("RIGHT", window.mode, "LEFT", -8, 0)
			window.status:SetPoint("BOTTOMRIGHT", window.gold, "BOTTOMLEFT", -10, 0)
		end
		if options and options.all then ClearInventoryFilters() end
		if options and options.query then
			prefs.owner, prefs.role, prefs.source = nil, nil, nil
			prefs.query = tostring(options.query)
		end
		local query = prefs.query or ""
		if window.search:GetText() ~= query then window.search:SetText(query) end
		if options and options.source then prefs.source = options.source ~= "auctions" and options.source or nil end
		if options and options.ownerID then prefs.owner = options.ownerID end
		if options and options.current then
			for _, character in ipairs(Account.GetCharacters()) do
				if character.current then prefs.owner = character.id; break end
			end
		end
		if options and options.character then
			for _, character in ipairs(Account.GetCharacters()) do
				if character.key == options.character or character.id == options.character then
					prefs.owner = character.id
					break
				end
			end
		end
		Snapshot()
		if initializeMenus then initializeMenus() end
		window:Show()
		return true
	end

	function view.OpenStandalone(options)
		if InCombatLockdown and InCombatLockdown() then return false end
		prefs = Account.GetViewPreferences()
		if not standalone then standalone = BuildStandalone() end
		CloseStockpile(standalone)
		if standalone.assignments then standalone.assignments:Hide() end
		local shown = OpenView(standalone, options)
		if shown then
			view.UpdateStockpileButton()
			standalone:Show()
			UpdateItemExpiry()
			feedbackView = view
		end
		return shown
	end

	function view.UpdateStockpileButton()
		if not standalone then return end
		local available = type(StockpileEditor()) == "function"
		local drag, button = standalone.inventoryDrag, standalone.stockpileButton
		local editing = standalone.stockpileSize ~= nil
		standalone.stockpileBack:SetShown(editing)
		standalone.inventoryAssignments:SetShown(not editing)
		button:SetShown(available and not editing)
		if not editing then
			button:ClearAllPoints()
			if not window then
				button:SetPoint("TOPLEFT", 10, -1)
			else
				button:SetPoint("RIGHT", window.mode, "LEFT", -6, 0)
				window.search:ClearAllPoints()
				window.search:SetPoint("TOPLEFT", 14, -61)
				window.search:SetPoint("RIGHT", available and button or window.mode, "LEFT", -6, 0)
			end
		end
		drag:ClearAllPoints()
		drag:SetPoint("TOPLEFT", 7, -2)
		drag:SetPoint("TOPRIGHT", editing and standalone.stockpileBack or standalone.inventoryAssignments, "TOPLEFT", -4, -1)
	end

	function view.OpenStockpile(item, beside)
		local open, _, minimumWidth, minimumHeight = StockpileEditor()
		if type(open) ~= "function" or InCombatLockdown and InCombatLockdown() then
			return false
		end
		if (not standalone or not standalone:IsShown()) and not view.OpenStandalone() then return false end
		local frame = standalone
		if not frame.stockpileDock then
			local dock = CreateFrame("Frame", nil, frame)
			dock:SetPoint("TOPLEFT", 0, -23)
			dock:SetPoint("BOTTOMRIGHT")
			dock:Hide()
			frame.stockpileDock = dock
		end
		if not frame.stockpileSize then
			local width, height = frame:GetSize()
			frame.stockpileSize = {width = width, height = height}
			frame:SetSize(math.max(width, minimumWidth or 738),
				math.max(height, (minimumHeight or 410) + 23))
		end
		local dock = frame.stockpileDock
		dock:Show()
		if not open(item, dock, function()
			if frame:IsShown() and dock:IsShown() then view.OpenStandalone() end
		end) then
			view.OpenStandalone()
			return false
		end
		if frame.assignments then frame.assignments:Hide() end
		window:Hide()
		frame.inventoryGrip:Hide()
		view.UpdateStockpileButton()
		PlaceStockpileBeside(frame, beside)
		return true
	end

	function view.GetStandaloneWindow()
		if standalone and standalone:IsShown() then return standalone end
	end

	function view.OpenMailbox(host, options)
		if InCombatLockdown and InCombatLockdown() then return false end
		if window and window:GetParent() == host and window:IsShown() and not options then return true end
		prefs = Account.GetViewPreferences("mailbox")
		local shown = OpenView(host, options)
		if shown then feedbackView = view end
		return shown
	end

	function view.Hide()
		if window and window:IsShown() then window:Hide() end
	end

	function view.ResetMailbox()
		view.Hide()
		prefs = nil
		offset = 0
	end

	function view.ShowFeedback(message)
		if not window or not window:IsVisible() then return false end
		window.status:SetText(message or "")
		return true
	end

	view.ShowTransfer = ShowTransfer
	return view
end

local standaloneView = CreateInventoryView("FluxUIAccountInventory", false)
local mailboxView = CreateInventoryView("FluxUIMailboxAccountInventory", true)
local views = { standaloneView, mailboxView }

RefreshOtherStockDetails = function(view)
	local other = view == standaloneView and mailboxView or standaloneView
	other.RefreshStockDetails()
end

local queued, dirty = nil, {}
local function Schedule(context)
	local previous = standaloneView.GetVisibleSnapshot() or mailboxView.GetVisibleSnapshot()
	if not previous then return end
	local regions = context and context.regions
	if regions and regions.pendingGold and next(regions) == "pendingGold" and not next(regions, "pendingGold") then
		for _, view in ipairs(views) do view.RenderGold() end
		return
	end
	-- An unqualified notification requires a full refresh even when batched with a region update.
	if not regions or not next(regions) then dirty.full = true end
	for region in pairs(regions or {}) do dirty[region] = true end
	if queued then return end
	queued = true
	Flux.Timer.After(0.10, function()
		queued = nil
		local changed = dirty
		dirty = {}
		local standalone = standaloneView.GetVisibleSnapshot()
		local mailbox = mailboxView.GetVisibleSnapshot()
		local current = standalone or mailbox
		if not current then return end
		-- Views opened or refreshed at different times can have different baselines.
		if standalone and mailbox and standalone ~= mailbox then changed.full = true end
		if changed.full then changed = nil end
		local snapshot = Account.Snapshot(current, changed)
		if standalone then standaloneView.SetSnapshot(snapshot, true) end
		if mailbox then mailboxView.SetSnapshot(snapshot, true) end
		UpdateItemExpiry()
	end)
end

local itemExpiryTimer, itemExpiry
UpdateItemExpiry = function()
	local earliest
	for _, view in ipairs(views) do
		local snapshot = view.GetVisibleSnapshot()
		local expiry = snapshot and snapshot.nextItemExpiry
		if expiry then earliest = math.min(earliest or expiry, expiry) end
	end
	if earliest == itemExpiry then return end
	if itemExpiryTimer then itemExpiryTimer:Cancel() end
	itemExpiryTimer, itemExpiry = nil, nil
	if earliest and C_Timer and C_Timer.NewTimer and GetServerTime then
		itemExpiry = earliest
		itemExpiryTimer = C_Timer.NewTimer(math.max(earliest - GetServerTime(), 0.05), function()
			itemExpiryTimer, itemExpiry = nil, nil
			Schedule({regions = {mail = true, storage = true}})
		end)
	end
end

function Account.RefreshStockDetails()
	for _, view in ipairs(views) do view.RefreshStockDetails() end
end

function Account.Open(options)
	return standaloneView.OpenStandalone(options)
end

function Account.OpenStockpile(item, beside)
	return standaloneView.OpenStockpile(item, beside)
end

function Account.HasStockpileEditor()
	return type(StockpileEditor()) == "function"
end

function Account.ReviewStorageTransferPlan()
	local plan, index, sending, _, _, _, reviewable = Account.GetStorageTransferPlan()
	local mail = Flux.Mail
	if reviewable and mail and mail.ReviewUnverifiedStorageParcel then
		return mail.ReviewUnverifiedStorageParcel()
	end
	if not plan or sending then return end
	if Account.GetStorageTransferIssue and Account.GetStorageTransferIssue(plan, index) then
		if mail and mail.OpenMailboxTransfers and mail.OpenMailboxTransfers(true) then return true end
		Flux.Print(L.openMailForRecovery)
	elseif Account.Open() then
		standaloneView.ShowTransfer(plan, index)
		return true
	end
end

function Account.ReviewStockpileTransfer(item)
	if InCombatLockdown and InCombatLockdown() then return false end
	local plan, rejected, issue = Account.PreviewStockpileTransfer(Account.Snapshot(), item)
	if plan then
		Account.ShowStorageTransferPreview(plan, 1)
		return true
	end
	if issue == "busy" then
		Flux.Print(L.activeTransfer)
	elseif not Account.PrintStorageTransferExclusions(rejected) then
		Flux.Print(L.stockpileTransferUnavailable)
	end
	return false
end

function Account.OpenAll()
	return Account.Open({ all = true, query = "" })
end

function Account.OpenCharacter(character, source, query)
	if InCombatLockdown and InCombatLockdown() or issecretvalue and issecretvalue(character) then return false end
	local roster = Account.GetReachableCharacters or Account.GetCharacters
	for _, owner in ipairs(roster()) do
		if (character == nil and owner.current) or (character ~= nil and (owner.id == character or owner.key == character)) then
			return Account.Open({ all = true, query = query or "", source = source, ownerID = owner.id })
		end
	end
	return false
end

function Account.OpenBank(character)
	return Account.OpenCharacter(character, "bank")
end

function Account.OpenMail(character)
	return Account.OpenCharacter(character, "mail")
end

function Account.GetStandaloneWindow()
	return standaloneView.GetStandaloneWindow()
end

function Account.ShowFeedback(message)
	if feedbackView and feedbackView.ShowFeedback(message) then return true end
	return standaloneView.ShowFeedback(message) or mailboxView.ShowFeedback(message)
end

function Account.ShowMailboxInventory(host, options)
	return mailboxView.OpenMailbox(host, options)
end

function Account.HideMailboxInventory()
	mailboxView.Hide()
end

function Account.CreateOpenButton(parent, width, source)
	local button = Button(parent, L.title, width, function()
		if source == "bank" then Account.OpenBank()
		else Account.Open({ source = source }) end
	end)
	if not source and parent.FluxAccountInventoryHeader then button:Hide() end
	return button
end

function Account.SetNativeBagHeaderLauncher(parent, active)
	parent.FluxAccountInventoryHeader = active or nil
	local button = parent.FluxAccountInventoryButton
	if button then button:SetShown(not active) end
	if parent.FluxAccountInventoryBank then parent.FluxAccountInventoryBank:SetShown(not active) end
	if parent.FluxAccountInventoryMail then parent.FluxAccountInventoryMail:SetShown(not active) end
end
local ASSIGNMENT_TYPES = {
	{7, 5, "Cloth"}, {7, 6, "Leather"}, {7, 7, "Metal & Stone"}, {7, 8, "Cooking"},
	{7, 9, "Herbs"}, {7, 10, "Elemental"}, {7, 12, "Enchanting"}, {7, 16, "Inscription"},
	{0, 1, "Potions"}, {0, 2, "Elixirs"}, {0, 3, "Flasks"}, {0, 5, "Food & Drink"},
}

local function AssignmentText(parent, font, x, y)
	local text = parent:CreateFontString(nil, "OVERLAY", font)
	text:SetPoint("TOPLEFT", x, y)
	text:SetJustifyH("LEFT")
	return text
end

local function AssignmentList(parent, instructions, selectEntry)
	local list = CreateFrame("Frame", nil, parent)
	list:SetAllPoints()
	local search = CreateFrame("EditBox", nil, list, "SearchBoxTemplate")
	search:SetPoint("TOPLEFT", 9, 0)
	search:SetPoint("TOPRIGHT", -9, 0)
	search:SetHeight(22)
	search:SetAutoFocus(false)
	search:SetMaxLetters(80)
	if search.SetInstructions then search:SetInstructions(instructions)
	elseif search.Instructions and search.Instructions.SetText then search.Instructions:SetText(instructions) end
	search:SetScript("OnEnterPressed", search.ClearFocus)
	search:SetScript("OnEscapePressed", search.ClearFocus)
	list.search = search
	local rows, entries, marked, offset = {}, {}, nil, 0
	list.rows = rows
	local refresh
	local function Scroll(delta)
		offset = offset - delta
		refresh()
	end
	local previous = Button(list, "<", 26, function() Scroll(1) end)
	local following = Button(list, ">", 26, function() Scroll(-1) end)
	previous:SetPoint("TOPRIGHT", -39, -178)
	following:SetPoint("TOPRIGHT", -9, -178)
	local count = AssignmentText(list, "GameFontHighlightSmall", 11, -184)
	for index = 1, 6 do
		local row = CreateFrame("Button", nil, list)
		row:SetHeight(22)
		row:SetPoint("TOPLEFT", 9, -28 - (index - 1) * 24)
		row:SetPoint("TOPRIGHT", -9, -28 - (index - 1) * 24)
		row:SetHighlightTexture("Interface/QuestFrame/UI-QuestTitleHighlight", "ADD")
		row.background = row:CreateTexture(nil, "BACKGROUND")
		row.background:SetAllPoints()
		row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		row.label:SetPoint("LEFT", 7, 0)
		row.label:SetPoint("RIGHT", -7, 0)
		row.label:SetJustifyH("LEFT")
		row.label:SetWordWrap(false)
		row:SetScript("OnClick", function(self)
			if self.entry then selectEntry(self.entry) end
		end)
		row:EnableMouseWheel(true)
		row:SetScript("OnMouseWheel", function(_, delta) Scroll(delta) end)
		rows[index] = row
	end
	refresh = function()
		local query = search:GetText():match("^%s*(.-)%s*$"):lower()
		local filtered = entries
		if query ~= "" then
			filtered = {}
			for _, entry in ipairs(entries) do
				if entry.label:lower():find(query, 1, true) then filtered[#filtered + 1] = entry end
			end
		end
		local last = math.max(0, #filtered - #rows)
		offset = math.max(0, math.min(last, offset))
		for index, row in ipairs(rows) do
			local entry = filtered[offset + index]
			row.entry = entry
			if entry then
				row.label:SetText(entry.label)
				if entry.id == marked then row.background:SetColorTexture(0.39, 0.28, 0.12, 0.9)
				else row.background:SetColorTexture(0.14, 0.11, 0.08, 0.85) end
			end
			row:SetShown(entry ~= nil)
		end
		count:SetText(#filtered > 0 and ("%d–%d / %d"):format(offset + 1, math.min(offset + #rows, #filtered), #filtered)
			or L.assignmentNoMatches)
		previous:SetShown(last > 0)
		following:SetShown(last > 0)
		previous:SetEnabled(offset > 0)
		following:SetEnabled(offset < last)
	end
	search:HookScript("OnTextChanged", function()
		offset = 0
		refresh()
	end)
	list:EnableMouseWheel(true)
	list:SetScript("OnMouseWheel", function(_, delta) Scroll(delta) end)
	list:HookScript("OnHide", function() search:ClearFocus() end)
	function list:Display(items, selected, reset)
		entries, marked = items, selected
		if reset then offset = 0; search:SetText("") end
		refresh()
	end
	return list
end

local function AssignmentTypes(owner, assignedOnly)
	local entries, known, names = {}, {}, {}
	for _, entry in ipairs(Account.ListCategories()) do
		known[entry.id] = true
		names[entry.name:lower()] = true
		local settings = Account.GetCategorySettings(entry.id)
		if settings then
			local label = entry.name
			local rank
			for position, id in ipairs(settings.destinations) do
				if id == owner then
					rank = position
					label = label .. " · " .. (position == 1 and L.primary or L.fallback)
					break
				end
			end
			if rank or not assignedOnly then
				entries[#entries + 1] = { id = entry.id, label = label, name = entry.name, assigned = rank ~= nil }
			end
		end
	end
	if assignedOnly then return entries end
	local subclassName = C_Item and C_Item.GetItemSubClassInfo or GetItemSubClassInfo
	for _, item in ipairs(ASSIGNMENT_TYPES) do
		local class, subclass, label = item[1], item[2], item[3]
		local id = "mail-material-" .. class .. "-" .. subclass
		if not known[id] then
			local name = subclassName and subclassName(class, subclass) or label
			entries[#entries + 1] = { id = id,
				label = names[name:lower()] and L.assignmentNativeType:format(name) or name, name = name, preset = {
				name = name, priority = -100, include = { { class = class, subclass = subclass } }, destinations = {},
			} }
		end
	end
	table.sort(entries, function(a, b)
		local aAssigned, bAssigned = a.assigned == true, b.assigned == true
		if aAssigned ~= bAssigned then return aAssigned end
		if (a.preset == nil) ~= (b.preset == nil) then return a.preset == nil end
		return a.label < b.label
	end)
	return entries
end

local function BuildMailboxAssignments(host)
	local title = AssignmentText(host, "GameFontNormal", 12, -9)
	title:SetText(L.assignments)
	local heading = AssignmentText(host, "GameFontHighlight", 12, -34)
	heading:SetPoint("TOPRIGHT", -10, -34)
	heading:SetWordWrap(false)
	host.assignmentHeading = heading

	local area = CreateFrame("Frame", nil, host)
	area:SetPoint("TOPLEFT", 0, -85)
	area:SetPoint("BOTTOMRIGHT")

	local current, selectedType, mode, unavailable
	local roster = {}
	local views, tabs = {}, {}
	host.assignmentTabs = tabs
	local refresh, selectMode

	views.characters = AssignmentList(area, L.findCharacter, function(entry)
		current, unavailable, selectedType = entry.character, nil, nil
		selectMode("roles")
	end)
	host.assignmentRoster = views.characters

	local roles = CreateFrame("Frame", nil, area)
	roles:SetAllPoints()
	views.roles = roles
	roles.checks = {}
	host.assignmentRoles = roles
	local function ReloadCharacter(id)
		for _, row in ipairs(Account.GetCharacters()) do
			if row.id == id then
				if current and current.id == id then current = row end
				for key, prior in ipairs(roster) do
					if prior.id == id then roster[key] = row; break end
				end
				break
			end
		end
		refresh()
	end
	for index, key in ipairs(ROLE_ORDER) do
		local cell = CreateFrame("Frame", nil, roles)
		cell:SetSize(124, 27)
		cell:SetPoint("TOPLEFT", 9 + ((index - 1) % 2) * 129, -math.floor((index - 1) / 2) * 30)
		local border = cell:CreateTexture(nil, "BACKGROUND")
		border:SetAllPoints()
		local fill = cell:CreateTexture(nil, "BORDER")
		fill:SetPoint("TOPLEFT", 1, -1)
		fill:SetPoint("BOTTOMRIGHT", -1, 1)
		fill:SetColorTexture(0.12, 0.10, 0.078, 0.96)
		local icon = cell:CreateTexture(nil, "ARTWORK")
		icon:SetSize(17, 17)
		icon:SetPoint("LEFT", 5, 0)
		icon:SetTexture(ROLE_ICONS[key])
		local check = CreateFrame("CheckButton", nil, cell, "UICheckButtonTemplate")
		check:SetSize(20, 20)
		check:SetPoint("RIGHT", -3, 0)
		if check.SetHitRectInsets then check:SetHitRectInsets(-101, -3, -5, -5) end
		local text = cell:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		text:SetPoint("LEFT", icon, "RIGHT", 4, 0)
		text:SetPoint("RIGHT", check, "LEFT", -1, 0)
		text:SetJustifyH("LEFT")
		text:SetWordWrap(false)
		text:SetText(L.role[key])
		check.roleBorder = border
		check:SetScript("OnEnter", function(self)
			if not GameTooltip then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(L.role[key])
			GameTooltip:AddLine(ROLE_HELP[key], 1, 1, 1, true)
			GameTooltip:Show()
		end)
		check:SetScript("OnLeave", function(self)
			if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
		end)
		check:HookScript("OnHide", check:GetScript("OnLeave"))
		check:SetScript("OnClick", function()
			if current and Account.SetRole(current.id, key, not current.roles[key]) then
				ReloadCharacter(current.id)
			else
				refresh()
			end
		end)
		roles.checks[key] = check
	end
	roles.settings = AssignmentText(roles, "GameFontHighlightSmall", 12, -217)
	roles.settings:SetPoint("TOPRIGHT", -12, -217)
	roles.settings:SetWordWrap(true)
	roles.group = Button(roles, L.groupAndPriority, 125, function()
		local owner = current
		if owner then EditCharacterGroup(owner, function() ReloadCharacter(owner.id) end) end
	end)
	roles.group:SetPoint("TOPLEFT", 9, -250)
	local details = Button(roles, L.characterDetails, 123, function()
		if current then ShowCharacterDetails(current) end
	end)
	details:SetPoint("LEFT", roles.group, "RIGHT", 5, 0)

	views.types = AssignmentList(area, L.findItemType, function(entry)
		selectedType = entry
		refresh()
	end)
	local types = views.types
	host.assignmentTypes = types
	types.search:SetPoint("TOPRIGHT", -116, 0)
	local assignedOnly = CreateFrame("CheckButton", nil, types, "UICheckButtonTemplate")
	assignedOnly:SetSize(22, 22)
	assignedOnly:SetPoint("TOPRIGHT", -95, 0)
	local assignedLabel = assignedOnly:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	assignedLabel:SetPoint("LEFT", assignedOnly, "RIGHT", 1, 0)
	assignedLabel:SetText(L.assignmentAssignedOnly)
	local filterAssigned
	assignedOnly:SetScript("OnClick", function()
		filterAssigned = not filterAssigned
		selectedType = nil
		refresh()
	end)
	types.assignedOnly = assignedOnly
	local route = AssignmentText(types, "GameFontHighlightSmall", 11, -209)
	route:SetPoint("TOPRIGHT", -11, -209)
	route:SetWordWrap(true)
	local function ChangeRoute(position)
		local owner, entry = current, selectedType
		if not owner or not entry then return end
		local settings = Account.GetCategorySettings(entry.id) or entry.preset
		if not settings or not SetCategoryDestination(settings, owner.id, position)
			or not Account.SetCategory(entry.id, settings) then return end
		if filterAssigned and not position then selectedType = nil end
		if position and not owner.roles.stockpile and Account.SetRole(owner.id, "stockpile", true) then
			ReloadCharacter(owner.id)
		else
			refresh()
		end
	end
	types.primary = Button(types, L.assignmentPrimary, 86, function() ChangeRoute("primary") end)
	types.fallback = Button(types, L.assignmentFallback, 87, function() ChangeRoute("fallback") end)
	types.remove = Button(types, L.assignmentRemove, 68, function() ChangeRoute() end)
	types.primary:SetPoint("TOPLEFT", 9, -244)
	types.fallback:SetPoint("LEFT", types.primary, "RIGHT", 4, 0)
	types.remove:SetPoint("LEFT", types.fallback, "RIGHT", 4, 0)
	local function MoveDestination(delta)
		if not current or not selectedType then return end
		local settings = Account.GetCategorySettings(selectedType.id)
		local route = settings and settings.destinations or {}
		for rank, id in ipairs(route) do
			if id == current.id then
				local position = rank + delta
				if position >= 1 and position <= #route then ChangeRoute(position) end
				return
			end
		end
	end
	types.earlier = Button(types, L.assignmentEarlier, 86, function() MoveDestination(-1) end)
	types.later = Button(types, L.assignmentLater, 87, function() MoveDestination(1) end)
	types.earlier:SetPoint("TOPLEFT", 9, -270)
	types.later:SetPoint("LEFT", types.earlier, "RIGHT", 4, 0)

	refresh = function(reset)
		heading:SetText(current and (current.key .. (current.current and " · " .. L.currentCharacter or ""))
			or unavailable and L.assignmentUnavailable or L.chooseCharacter)
		for key, page in pairs(views) do
			page:SetShown(mode == key)
			tabs[key]:SetEnabled(mode ~= key and (current ~= nil or key == "characters"))
		end
		if mode == "characters" then
			local entries = {}
			for _, row in ipairs(roster) do
				entries[#entries + 1] = { id = row.id, character = row,
					label = row.key .. (row.current and " · " .. L.currentCharacter or "") }
			end
			views.characters:Display(entries, current and current.id, reset)
		elseif mode == "roles" then
			for key, check in pairs(roles.checks) do
				local active = current.roles[key] == true
				check:SetChecked(active)
				if active then
					check.roleBorder:SetColorTexture(0.51, 0.39, 0.2, 1)
				else
					check.roleBorder:SetColorTexture(0.26, 0.21, 0.15, 1)
				end
			end
			roles.settings:SetText(L.group .. " · " .. (current.group or L.characterNoAssignments)
				.. "\n" .. L.characterPriority .. " · " .. tostring(current.priority or 0))
		elseif mode == "types" then
			assignedOnly:SetChecked(not not filterAssigned)
			types:Display(AssignmentTypes(current.id, filterAssigned), selectedType and selectedType.id, reset)
			local settings = selectedType and Account.GetCategorySettings(selectedType.id)
			local destinations = settings and settings.destinations or {}
			local rank, primary = nil, destinations[1]
			for position, id in ipairs(destinations) do if id == current.id then rank = position; break end end
			types.primary:SetEnabled(selectedType ~= nil and rank ~= 1)
			types.fallback:SetEnabled(selectedType ~= nil and #destinations > (rank and 1 or 0)
				and rank ~= #destinations)
			types.remove:SetEnabled(rank ~= nil)
			types.earlier:SetEnabled(rank ~= nil and rank > 1)
			types.later:SetEnabled(rank ~= nil and rank < #destinations)
			if selectedType then
				local status = rank == 1 and L.primary or rank and L.assignmentFallbackRank:format(rank - 1, #destinations - 1)
					or L.assignmentUnassigned
				local label = selectedType.name .. " · " .. status
				if primary then
					for _, row in ipairs(roster) do if row.id == primary then primary = row.key; break end end
				end
				route:SetText(label .. "\n" .. (primary and L.assignmentPrimaryOwner:format(primary) or L.assignmentNoPrimary))
			else
				route:SetText(L.assignmentChooseType)
			end
		end
	end
	selectMode = function(nextMode)
		mode = current and nextMode or "characters"
		refresh(true)
	end
	local x = 9
	for _, option in ipairs({
		{"characters", L.assignmentCharacters, 82}, {"roles", L.roles, 64}, {"types", L.assignmentTypeTab, 90},
	}) do
		local key, label, width = option[1], option[2], option[3]
		tabs[key] = Button(host, label, width, function() selectMode(key) end)
		tabs[key]:SetPoint("TOPLEFT", x, -54)
		x = x + width + 4
	end

	function host:ShowAssignments(recipient)
		local characters = Account.GetReachableCharacters or Account.GetCharacters
		roster = characters()
		current, selectedType, unavailable = nil, nil, recipient ~= nil
		if recipient then
			local resolve = Inv.Store and Inv.Store.ResolveAccountRecipient
			local key = resolve and resolve(recipient.address) or recipient.profileKey
			for _, row in ipairs(roster) do
				if row.guid and row.guid == recipient.key then current = row; break end
			end
			if not current then
				for _, row in ipairs(roster) do if key and row.key == key then current = row; break end end
			end
		else
			for _, row in ipairs(roster) do if row.current then current = row; break end end
			current = current or roster[1]
		end
		selectMode("roles")
	end
end

function Account.ShowMailboxAssignments(host, recipient)
	if not host.ShowAssignments then BuildMailboxAssignments(host) end
	host:ShowAssignments(recipient)
end

Account.RegisterCategoryMetadataListener("account-inventory", function()
	standaloneView.UpdateStockpileButton()
	Schedule()
end)
if Flux.Events and Flux.Events.Register then
	Flux.Events.Register("PLAYER_MONEY", function()
		for _, view in ipairs(views) do view.RenderGold() end
	end)
end
Flux.Events.Register("MAIL_CLOSED", mailboxView.ResetMailbox)
Inv.Register("FluxAccountInventoryWindow", Schedule, { tier = "light" })
ns.MailStorageContext:On("MAIL_STORAGE_STOCK_CHANGED", function() Schedule({ regions = { storage = true } }) end)
Flux.Events.Register("GET_ITEM_INFO_RECEIVED", function()
	Schedule()
end)
SlashCmdList.FLUXACCOUNTINVENTORY = function(query)
	Account.Open(query and query ~= "" and { query = query } or nil)
end
SLASH_FLUXACCOUNTINVENTORY1 = "/fluxinventory"

function Account.AttachNativeBagSources(host, launcher)
	if host.FluxAccountInventoryMail then return end
	local bank = Button(host, BANK or "Bank", 46, function() Account.OpenBank() end)
	local mail = Button(host, MAIL_LABEL or "Mail", 46, function() Account.OpenMail() end)
	if host == _G.FluxCombinedBags then
		bank:SetPoint("LEFT", launcher, "RIGHT", 3, 0)
		mail:SetPoint("LEFT", bank, "RIGHT", 3, 0)
	else
		bank:SetPoint("RIGHT", launcher, "LEFT", -3, 0)
		mail:SetPoint("RIGHT", bank, "LEFT", -3, 0)
	end
	host.FluxAccountInventoryBank, host.FluxAccountInventoryMail = bank, mail
	Account.SetNativeBagHeaderLauncher(host, host.FluxAccountInventoryHeader)
end

local function AttachInventoryLauncher(host, source)
	if not host or host.FluxAccountInventoryButton then return end
	local button = Button(host, L.launcher, 142, function()
		if source == "bank" then Account.OpenBank()
		else Account.Open() end
	end)
	button:SetPoint("TOPRIGHT", host, "BOTTOMRIGHT", -8, -3)
	if not source and host.FluxAccountInventoryHeader then button:Hide() end
	host.FluxAccountInventoryButton = button
end

local nativeLaunchersDeferred
local function InstallNativeLaunchers()
	if InCombatLockdown and InCombatLockdown() then nativeLaunchersDeferred = true; return end
	nativeLaunchersDeferred = nil
	if not _G.FluxCombinedBags then
		AttachInventoryLauncher(_G.ContainerFrameCombinedBags)
		AttachInventoryLauncher(_G.ContainerFrame1)
	end
	for _, name in ipairs({"FluxCombinedBags", "ContainerFrameCombinedBags", "ContainerFrame1"}) do
		local bag = _G[name]
		if bag and bag.FluxAccountInventoryButton then Account.AttachNativeBagSources(bag, bag.FluxAccountInventoryButton) end
	end
	if not _G.FluxCombinedBank then
		AttachInventoryLauncher(_G.BankFrame or _G.BankPanel, "bank")
	end
end

local routedBaganatorHeaders = setmetatable({}, {__mode = "k"})
local function AttachBaganatorBackpack(host)
	local manager = host and host.ButtonsManager
	if not (manager and type(manager.Arrange) == "function" and hooksecurefunc) or routedBaganatorHeaders[manager] then return end
	local handlers = {
		allCharacters = Account.OpenAll,
		bank = function() Account.OpenBank(host.lastCharacter) end,
	}
	local function RouteButtons()
		if InCombatLockdown and InCombatLockdown() or type(manager.cache) ~= "table" then return end
		for key, handler in pairs(handlers) do
			local button = manager.cache[key]
			if button and button.SetScript and (not button.IsProtected or not button:IsProtected()) then
				button:SetScript("OnClick", handler)
				if key == "allCharacters" then button.tooltipText = L.title end
			end
		end
	end
	routedBaganatorHeaders[manager] = RouteButtons
	hooksecurefunc(manager, "Arrange", RouteButtons)
	RouteButtons()
end

local function AttachBaganatorView(details)
	if not details or details.regionType ~= "ButtonFrame" or not details.tags then return end
	for _, tag in ipairs(details.tags) do
		if tag == "backpack" then AttachBaganatorBackpack(details.region); return end
	end
end

local baganatorMail, watchingBaganatorViews
local function RegisterBaganator()
	local api = Baganator and Baganator.API
	if not api then return end
	local skins = api.Skins
	if not watchingBaganatorViews and skins and skins.GetAllFrames and skins.RegisterListener then
		watchingBaganatorViews = true
		skins.RegisterListener(AttachBaganatorView)
		for _, details in ipairs(skins.GetAllFrames() or {}) do AttachBaganatorView(details) end
	end
	local isLoaded = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded
	if not baganatorMail and api.RegisterRegion and isLoaded and not isLoaded("FluxLogistics") then
		-- FluxLogistics supplies the contextual header button when present.
		baganatorMail = Button(UIParent, MAIL_LABEL or "Mail", 50, function(self)
			local parent = self:GetParent()
			while parent and not parent.ButtonsManager do parent = parent:GetParent() end
			Account.OpenMail(parent and parent.lastCharacter)
		end)
		api.RegisterRegion(L.title, "FluxUIAccountInventoryMail", "backpack", "bottom_left", baganatorMail)
		if api.RequestLayoutUpdate then api.RequestLayoutUpdate() end
	end
	local standalone = Account.GetStandaloneWindow()
	if standalone then Flux.ItemWindow.ApplyBaganatorSkin(standalone) end
end
Flux.AfterLogin(RegisterBaganator)
Flux.AfterLogin(InstallNativeLaunchers)
Flux.Events.Register("BANKFRAME_OPENED", InstallNativeLaunchers)
Flux.Events.Register("PLAYER_REGEN_ENABLED", function()
	if nativeLaunchersDeferred then InstallNativeLaunchers() end
	for _, route in pairs(routedBaganatorHeaders) do route() end
end)
Flux.AfterLogin(function()
	local respec = _G.FluxRespec
	if not (respec and respec.On) then return end
	respec.On("GEAR_SET_LOCK_REFRESHED", function()
		for _, view in ipairs(views) do view.RefreshProtection() end
	end)
end)
Flux.Events.Register("ADDON_LOADED", function(_, addon)
	if addon == "Baganator" then Flux.Timer.After(0, RegisterBaganator) end
	if addon == "Blizzard_BankUI" or addon == "Blizzard_ContainerUI" or addon == "Blizzard_UIPanels_Game" then
		InstallNativeLaunchers()
	end
end)
