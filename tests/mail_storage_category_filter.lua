-- Exercise the dedicated Mail Storage UI with a remembered mailbox and the shared category contract.
local frames, timers, storageListeners, categoryListeners = {}, {}, {}, {}
local function noOp() end
local methods = {}
for _, key in ipairs({"SetPoint", "SetClampedToScreen", "SetFrameStrata", "SetAutoFocus", "SetMaxLetters", "SetChecked", "SetAlpha",
    "SetResizeBounds", "SetResizable", "SetNormalTexture", "SetHighlightTexture", "SetPushedTexture", "SetOrientation",
    "SetMinMaxValues", "SetValueStep", "SetScrollChild", "SetJustifyH", "SetWordWrap", "EnableMouse", "EnableMouseWheel",
    "SetTexCoord", "SetColorTexture", "SetTextColor", "SetEnabled", "RegisterForClicks", "ClearFocus"}) do methods[key] = noOp end
function methods:SetScript(event, listener) self.scripts[event] = listener end
function methods:HookScript(event, listener)
    local previous = self.scripts[event]
    self.scripts[event] = function(...)
        if previous then previous(...) end
        listener(...)
    end
end
function methods:RegisterEvent(event) self.events[event] = true end
function methods:Show() self.shown = true end
function methods:Hide() self.shown = false end
function methods:SetShown(shown) self.shown = shown end
function methods:IsShown() return self.shown end
function methods:IsVisible() return self.shown and (not self.parent or self.parent:IsVisible()) end
function methods:SetAllPoints(parent) self.allPoints = parent end
function methods:ClearAllPoints() self.allPoints = nil end
function methods:SetParent(frame) self.parent = frame end
function methods:GetParent() return self.parent end
function methods:GetName() return self.name end
function methods:SetSize(width, height) self.width, self.height = width, height end
function methods:SetWidth(width) self.width = width end
function methods:SetHeight(height) self.height = height end
function methods:GetWidth() return self.width end
function methods:GetHeight() return self.height end
function methods:GetRight() return 500 end
function methods:GetLeft() return 50 end
function methods:GetSize()
    if self.allPoints then return self.allPoints:GetSize() end
    return self.width, self.height
end
function methods:SetText(text) self.text = text end
function methods:SetTexture(texture) self.texture = texture end
function methods:SetTextColor(r, g, b) self.color = {r, g, b} end
function methods:SetVertexColor(r, g, b) self.vertexColor = {r, g, b} end
function methods:SetHighlightTexture(texture, blend) self.highlight = {texture, blend} end
function methods:SetPoint(...) self.anchor = {...} end
function methods:SetChecked(value) self.checked = value end
function methods:GetText() return self.text or "" end
function methods:SetValue(value) self.value = value end
function methods:GetValue() return self.value end
function methods:CreateTexture() return CreateFrame("Texture", nil, self) end
function methods:CreateFontString() return CreateFrame("FontString", nil, self) end
function methods:SetThumbTexture() self.thumb = self:CreateTexture() end
function methods:GetThumbTexture() return self.thumb end
function methods:FluxSetText(text) self:SetText(text) end
function methods:FluxSetMenu(menu) self.menu = menu end

function CreateFrame(kind, name, parent, template)
    local frame = setmetatable({kind = kind, name = name, parent = parent, template = template, shown = true, scripts = {}, events = {}},
        {__index = methods})
    if name then _G[name] = frame end
    frames[#frames + 1] = frame
    return frame
end

UIParent, SlashCmdList, UISpecialFrames = CreateFrame("Frame"), {}, {}
UIParent:SetSize(1920, 1080)
C_Timer = {After = function(_, callback) timers[#timers + 1] = callback end}
local function drain()
    while #timers > 0 do
        local batch = timers
        timers = {}
        for _, fn in ipairs(batch) do fn() end
    end
end

local function item(itemID, name, count, slot)
    return {itemID = itemID, name = name, count = count, slot = slot, identity = "item:" .. itemID,
        link = ("|Hitem:%d|h[%s]|h"):format(itemID, name)}
end
local now = 100000
local alpha = {owner = "Alpha", offline = true, entries = {
    {id = 1, expiresAt = now + 3600, items = {item(5, "Silverleaf", 2, 1), item(7, "Linen", 1, 2)}},
    {id = 2, expiresAt = now + 90000, items = {item(5, "Silverleaf", 3, 1), item(9, "Dye", 4, 2)}},
}}
alpha.entries[1].items[1].quality = 2
function GetItemQualityColor(quality)
    if quality == 2 then return 0.12, 1, 0 end
    if quality == 3 then return 0, 0.44, 0.87 end
end
local beta = {owner = "Beta", offline = true, entries = {
    {id = 1, expiresAt = now + 94000, items = {item(7, "Linen", 6, 1)}},
}}
local mailboxOpen = false
local live = {entries = {{id = 3, expiresAt = now + 1800, items = {item(5, "Silverleaf", 7, 1)}}}}
local storage = {
    IsOpen = function() return mailboxOpen end, Now = function() return now end,
    View = function() return live end,
    GetRememberedView = function(owner) return owner == "Beta" and beta or alpha end,
    GetStoredOwners = function() return {{key = "Alpha", name = "Alpha"}, {key = "Beta", name = "Beta"}} end,
    Recipients = function() return {{name = "Banker", address = "Banker-Test", profileKey = "Banker-Test", eligible = false}} end,
    Withdraw = function() error("a view filter cannot withdraw attachments") end,
}
local categories = {{id = "herbs", name = "Herbs"}, {id = "cloth", name = "Cloth"}}
local association = {[5] = "herbs", [7] = "cloth"}
local reads = 0
local account = {
    GetCharacters = function() return {
        {id = "banker", key = "Banker-Test", money = 125099, roles = {banker = true, stockpile = true}},
        {id = "current", key = "Peach-Test", name = "Peach", class = "MAGE", current = true, roles = {}},
    } end,
    GetCharacterRolePresentation = function(row)
        if row.current then
            return {{label = "Main fisher", icon = 3, secondaryProfession = true},
                {label = "Main cook", icon = 4, secondaryProfession = true},
                {label = "Main first aid", icon = "Interface/Icons/Spell_Holy_SealOfSacrifice",
                    secondaryProfession = true, help = "Makes bandages for the account."}}
        end
        return {{label = "General banker", icon = 1, help = "Holds account supplies."}, {label = "Stockpile", icon = 2}}
    end,
    ListCategories = function() return categories end,
    GetCategorySettings = function(id)
        for _, category in ipairs(categories) do if category.id == id then return category end end
    end,
    RegisterCategoryMetadataListener = function(key, callback) categoryListeners[key] = callback end,
    ClassifyItem = function(itemID) reads = reads + 1; return association[itemID] end,
    Snapshot = function() error("Mail Storage must not enumerate the account inventory") end,
}
local ns = {
    Flux = {AccountInventory = account, Item = {GetQuality = function(item)
        if item:find("item:7|", 1, true) then return 3 end
    end}, ItemWindow = {
        Window = function(name, title, parent) return CreateFrame("Frame", name, parent) end,
        SetWindowTitle = noOp,
        CreateCharacterIcon = function(parent) return CreateFrame("Texture", nil, parent) end,
        SetCharacterIcon = noOp,
    }},
    FluxBlizzardDropdown = {Create = function(parent, name) return CreateFrame("Dropdown", name, parent) end},
    MailStorageContext = {MailStorage = storage, L = {}, state = {},
        On = function(_, event, callback) storageListeners[event] = callback end},
}
local function load(path) assert(loadfile(path))("_FluxUI", ns) end
local mockItemWindow = ns.Flux.ItemWindow
load("Inventory/ItemWindow.lua")
for key, value in pairs(mockItemWindow) do ns.Flux.ItemWindow[key] = value end
load("Mail/StorageLocale.lua")
load("Mail/MailStorageUI.lua")
assert(storage.Open())
local window = FluxLogisticsMailStorage
local function visible()
    local rows = {}
    for _, tile in ipairs(window.tiles) do
        if tile:IsShown() and tile.stack then rows[tile.stack.item.itemID] = (rows[tile.stack.item.itemID] or 0) + tile.stack.count end
    end
    return rows
end
local function choose(entries, label)
    for _, entry in ipairs(entries) do if entry.text == label then return entry end end
    error("Missing option " .. label)
end
local function selectCategory(label)
    local choice = choose(choose(window.owner.menu(), "Item category").submenu, label)
    choice.func()
    assert(choice.checked(), "the menu identifies the active category")
end
local function search(text)
    window.search:SetText(text)
    window.search.scripts.OnTextChanged(window.search)
end

assert(visible()[5] == 5 and visible()[7] == 1 and visible()[9] == 4 and reads == 0)
for _, tile in ipairs(window.tiles) do
    if tile:IsShown() then
        assert(tile.border.texture == "Interface\\Common\\WhiteIconFrame")
        assert(tile.highlight[1] == "Interface\\Buttons\\ButtonHilight-Square" and tile.highlight[2] == "ADD")
        local green = ({[5] = 1, [7] = 0.44, [9] = 0.37})[tile.stack.item.itemID]
        assert(tile.border.vertexColor[2] == green, "stored quality or item metadata sets the outline color")
    end
end
selectCategory("Herbs")
assert(visible()[5] == 5 and not visible()[7] and not visible()[9] and reads == 3)
assert(window.status:GetText():find("Herbs", 1, true))
selectCategory("Cloth")
assert(visible()[7] == 1 and not visible()[5] and reads == 3)
selectCategory("Herbs")
search("Linen")
assert(not next(visible()) and reads == 3, "search combines with the active category without rereading metadata")
search("Silverleaf")
assert(visible()[5] == 5 and reads == 3)
search("")

local function option(name) return choose(window.options.menu(), name) end
option("Group by parcel").func()
assert(option("Group by parcel").checked() and visible()[5] == 5 and not visible()[9])
option("Expiring only").func()
assert(option("Expiring only").checked() and visible()[5] == 5 and not visible()[9])
option("Expiring only").func()

selectCategory("Uncategorized")
assert(visible()[9] == 4 and not visible()[5] and not visible()[7])
local categoryChanged = assert(categoryListeners["mail-storage"])
association[9] = "cloth"
categoryChanged()
categoryChanged()
assert(#timers == 1)
drain()
assert(not next(visible()), "a rule change updates the filtered grid without replacing the mailbox's entry table")

selectCategory("Cloth")
assert(visible()[7] == 1 and visible()[9] == 4)
local metadataEvents
for _, frame in ipairs(frames) do if frame.events.GET_ITEM_INFO_RECEIVED then metadataEvents = frame end end
assert(metadataEvents)
metadataEvents.scripts.OnEvent(metadataEvents, "GET_ITEM_INFO_RECEIVED", 123456)
assert(#timers == 0, "an unrelated cache event does not redraw Mail Storage")
metadataEvents.scripts.OnEvent(metadataEvents, "GET_ITEM_INFO_RECEIVED", 9, false)
assert(#timers == 0, "failed metadata loads do not retry category classification")
association[9] = nil
metadataEvents.scripts.OnEvent(metadataEvents, "GET_ITEM_INFO_RECEIVED", 9, true)
drain()
assert(visible()[7] == 1 and not visible()[9])

choose(window.owner.menu(), "Beta").func()
assert(visible()[7] == 6 and not visible()[5], "changing owners keeps the category scoped to that owner's storage")
selectCategory("All item categories")
assert(visible()[7] == 6 and not visible()[5])
assert(not window.status:GetText():find("Cloth", 1, true), "clearing the filter also clears its status label")

-- Switch to the live mailbox while the saved owner view still has a different roster.
selectCategory("Herbs")
mailboxOpen = true
local fundingOption, fundingPopup, funded
MenuUtil = {CreateContextMenu = function(_, setup)
    setup(nil, {CreateButton = function(_, _, click) fundingOption = click end})
end}
StaticPopupDialogs = {}
StaticPopup_Show = function(_, text, _, data) fundingPopup = {text = text, data = data} end
storage.StagePostageFunding = function(address, amount)
    funded = {address, amount}
    return true
end
MailFrame = CreateFrame("Frame", nil, UIParent)
local host = CreateFrame("Frame", nil, MailFrame)
host:SetSize(711, 388)
host.filterHeader = CreateFrame("Frame", nil, host)
local requested = 0
storage.RegisterMailboxPage(function()
    requested = requested + 1
    host:Show()
    storage.ShowMailboxPage(host)
    return true
end)
GetInboxNumItems = function() error("the filter must never load ordinary inbox rows") end
assert(storage.Open() and requested == 1)
assert(window:GetParent() == host and visible()[5] == 7 and not visible()[7])
selectCategory("Cloth")
assert(not next(visible()), "live filters use the active storage owner and never merge remembered owners")
live.status = "Waiting for the parcel receipt."
storageListeners.MAIL_STORAGE_CHANGED()
assert(window.status:GetText() == live.status, "the category label gives way to pending-action information")
selectCategory("All item categories")
assert(visible()[5] == 7)
assert(window.owner.anchor[2] == host.filterHeader and window.options.anchor[2] == window.owner
    and window.search.anchor[3] == -3 and window.status:GetText() == live.status,
    "storage filters move into the mailbox header and search stays above the expanded grid")
live.status = nil
storageListeners.MAIL_STORAGE_CHANGED()
assert(window.status:GetText() == "", "storage omits the item and parcel summary")

local hovered, hyperlink, tooltipLines
GameTooltip = {SetOwner = function(_, tile) hovered = tile end, SetHyperlink = function(_, link)
    hyperlink, tooltipLines = link, {}
end, SetText = function() error("a stored item with an identity needs its native tooltip") end,
Show = noOp, Hide = noOp, IsOwned = function(_, tile) return hovered == tile end,
AddLine = function(_, line) tooltipLines[#tooltipLines + 1] = line end}
local tile = window.tiles[1]
tile.scripts.OnEnter(tile)
assert(hyperlink == live.entries[1].items[1].link and #tooltipLines == 2
    and tooltipLines[1]:find("left", 1, true) and tooltipLines[2]:find("parcel actions", 1, true),
    "the native item hyperlink populates the tooltip before storage details")
tile.scripts.OnLeave(tile)

local original = live.entries
local lots = {}
for index = 1, 49 do lots[index] = item(100 + index, "Stored " .. index, 1, index) end
live.entries = {{id = 4, items = lots}}
host:SetSize(260, 370)
storageListeners.MAIL_STORAGE_CHANGED()
local occupied = 0
for _, slot in ipairs(window.tiles) do if slot:IsShown() and slot.stack then occupied = occupied + 1 end end
assert(occupied == 48 and window.content:GetWidth() == 240, "compact storage fits six columns and eight rows")
live.entries = original
host:SetSize(711, 388)
storageListeners.MAIL_STORAGE_CHANGED()
GameTooltip = nil

assert(window:GetParent() == host and window:IsVisible() and not FluxLogisticsMailStorageWindow:IsShown())
assert(visible()[5] == 7 and not visible()[7], "embedding keeps the same live stored contents and controls")
host:Hide()
storageListeners.MAIL_STORAGE_CHANGED()
assert(not window:IsVisible() and not FluxLogisticsMailStorageWindow:IsShown(),
    "mail updates on other expanded pages do not open a second storage window")
host:Show()
storage.ShowMailboxPage(host)
assert(window:IsVisible() and visible()[5] == 7)
local sendHost = CreateFrame("Frame", nil, MailFrame)
sendHost:SetSize(270, 480)
RAID_CLASS_COLORS = {MAGE = {r = 0.25, g = 0.78, b = 0.92}}
SendMailFrame = CreateFrame("Frame", nil, MailFrame)
local assigned, submitted, eligible, storedMode, assignCalls
assignCalls = 0
storage.Recipients = function()
    return {{name = "Banker-PvP", address = "Banker-Test", profileKey = "Banker-Test",
        realm = "Test", ruleset = "PvP", faction = "Alliance", eligible = eligible, normalEligible = true}}
end
ns.Flux.Mail = {
    OpenCharacterAssignments = function(recipient) assigned = recipient; assignCalls = assignCalls + 1 end,
    IsExpandedSendActive = function() return true end,
    GetSetting = function(group, key) assert(group == "SendMail" and key == "UseMailStorage"); return storedMode end,
    SetSetting = function(group, key, value)
        assert(group == "SendMail" and key == "UseMailStorage")
        storedMode = value
    end,
}
storage.Deposit = function() error("opening assignments must not send a parcel") end
storage.SendNormal = storage.Deposit
storage.ShowMailboxSend(sendHost)
assert(FluxLogisticsMailActions:GetParent() == sendHost and FluxLogisticsStorageRecipients:GetParent() == sendHost,
    "the same deposit and recipient controls attach to the native Send page")
assert(not FluxLogisticsMailActions.toggle and FluxLogisticsStorageRecipients:IsVisible()
    and FluxLogisticsStorageRecipients:GetWidth() == 254
    and FluxLogisticsStorageRecipients.buttons[1].recipient.address == "Banker-Test",
    "Send Mail keeps recipient rows visible without a toggle")
local palette = FluxLogisticsStorageRecipients
account.GetCharacterSummary = function(row)
    if row then return {level = 60, professions = {"Alchemy", "Mining"},
        professionIcons = {Alchemy = 136240, Mining = 136248}} end
    return {professions = {}}
end
local builtSearch = palette.search
palette.search = nil
storage.ShowMailboxSend(sendHost, true)
palette.search = builtSearch
storage.ShowMailboxSend(sendHost, true)
assert(not palette.self and FluxLogisticsMailActions.anchor[2] == MailFrame,
    "the pinned current character is the embedded relay entry point")
assert(palette.assignCurrent:GetParent() == palette.list
    and palette.assignCurrent.nameText:GetText() == "Peach"
    and palette.assignCurrent.nameText.color[3] == RAID_CLASS_COLORS.MAGE.b
    and palette.assignCurrent:GetHeight() <= palette.buttons[1]:GetHeight()
    and palette.assignCurrent.anchor[2] == palette.buttons[1].anchor[2]
    and palette.search.anchor[2] == palette.assignCurrent.anchor[2]
    and palette.assignCurrent.anchor[3] - palette.search.anchor[3] <= -29
    and palette.assignCurrent.anchor[3] > palette.buttons[1].anchor[3],
    "the current character is pinned below a visible gap after the filters")
assert(palette.normalMail.active:IsShown() and not palette.storageMail.active:IsShown(), "Normal Mail is the default")
assert(palette.normalMail:GetParent() == FluxLogisticsMailActions
    and palette.storageMail:GetParent() == FluxLogisticsMailActions
    and palette.normalMail.template == "UIPanelButtonTemplate" and palette.storageMail.template == "UIPanelButtonTemplate"
    and palette.heading.anchor[1] == "TOP" and palette.heading.anchor[3] == 0
    and palette.search.anchor[3] == -15 and palette.heading.anchor[3] > palette.search.anchor[3],
    "native delivery buttons sit over the centered recipient heading and search")
assert(palette.buttons[1].nameText:GetText() == "Banker" and not palette.buttons[1].actorIcon
    and not palette.buttons[1].factionIcon and not palette.buttons[1].realmText
    and palette.buttons[1].level:GetText() == "Lv 60"
    and palette.buttons[1].professionBadges[1].art.texture == 136240
    and palette.buttons[1].professionBadges[2].art.texture == 136248
    and palette.assignCurrent.professionBadges[1]:IsShown(),
    "recipient cards show the class-colored name and known level and primary professions")
local primary = palette.assignCurrent.professionBadges[1]
local firstAid = palette.assignCurrent.professionBadges[5]
assert(palette.assignCurrent.professionBadges[3]:IsShown() and palette.assignCurrent.professionBadges[4]:IsShown()
    and firstAid:IsShown() and firstAid.art.texture == "Interface/Icons/Spell_Holy_SealOfSacrifice"
    and firstAid.anchor[3] == primary.anchor[3] and not palette.assignCurrent.roleIcons[1]:IsShown()
    and palette.assignCurrent:GetHeight() == 54, "secondary assignments share the primary skill row")
assert(palette:GetHeight() == 472 and palette.buttons[1]:GetHeight() <= 75,
    "the pane fills the host while the card uses only the space needed by its metadata")
assert(palette.buttons[1].roleIcons[1]:IsShown() and palette.buttons[1].roleIcons[2]:IsShown(),
    "linked alts show their assignment icons")
local lines, tooltipTitle = {}, nil
GameTooltip = {SetOwner = noOp, SetText = function(_, title)
    assert(type(title) == "string" and title ~= "")
    tooltipTitle = title
end, Show = noOp, AddLine = function(_, line) lines[#lines + 1] = line end}
palette.assignCurrent.scripts.OnEnter(palette.assignCurrent)
assert(tooltipTitle == "Peach", "the pinned card supplies its character name to the tooltip")
storage.PreviewSelfRelay = function() return {name = "Banker", address = "Banker-Test"} end
lines = {}
palette.assignCurrent.scripts.OnEnter(palette.assignCurrent)
assert(table.concat(lines, "\n"):find("Left-click to send yourself mail via Banker.", 1, true))
lines = {}
palette.buttons[1].scripts.OnEnter(palette.buttons[1])
local wallet = table.concat(lines, "\n")
assert(wallet:find("12|TInterface/MoneyFrame/UI-GoldIcon", 1, true) and not wallet:find("Last observed gold", 1, true)
    and wallet:find("50|TInterface/MoneyFrame/UI-SilverIcon", 1, true)
    and not wallet:find("UI-CopperIcon", 1, true))
local altRecord = palette.buttons[1].recipient
altRecord.balance = 10000099
lines = {}
palette.buttons[1].scripts.OnEnter(palette.buttons[1])
wallet = table.concat(lines, "\n")
assert(wallet:find("1000|TInterface/MoneyFrame/UI-GoldIcon", 1, true)
    and not wallet:find("UI-SilverIcon", 1, true) and not wallet:find("UI-CopperIcon", 1, true))
assert(not palette.funding:IsShown(), "there is no general Send gold action")
altRecord.balance = 20
account.EstimateQueuedPostage = function(_, count) return 30 * count end
account.actions = {GetPostageFundingStacks = function(providerKey) assert(providerKey == "Banker-Test"); return 2 end}
HasSendMailItem = function(slot) return slot == 1 end
palette.search.scripts.OnTextChanged(palette.search)
assert(palette.funding:IsShown() and palette.funding:GetText() == "Fund postage")
palette.funding.scripts.OnClick(palette.funding)
assert(fundingOption)
fundingOption()
assert(fundingPopup.data.recipient.address == "Banker-Test" and fundingPopup.data.amount == 40,
    "the manual funding suggestion covers qualified crafting shipments; self-relay funds its own postage")
HasSendMailItem = nil
StaticPopupDialogs.FLUX_MAIL_POSTAGE_FUNDING.OnAccept({}, fundingPopup.data)
assert(funded[1] == "Banker-Test" and funded[2] == 40)
account.actions = nil
palette.search.scripts.OnTextChanged(palette.search)
assert(not palette.funding:IsShown(), "the postage offer goes away when no shortfall remains")
local balancePlan = {name = "Banker", amount = 700}
storage.GetGoldRestockPlan = function() return balancePlan end
storage.StageGoldRestock = function(plan) assert(plan == balancePlan); funded = plan; return true end
palette.search.scripts.OnTextChanged(palette.search)
assert(palette.funding:IsShown() and palette.funding:GetText() == "Balance gold")
palette.funding.scripts.OnClick(palette.funding)
fundingOption()
StaticPopupDialogs.FLUX_MAIL_POSTAGE_FUNDING.OnAccept({}, fundingPopup.data)
assert(funded == balancePlan)
storage.GetGoldRestockPlan = nil
local icon = palette.buttons[1].roleIcons[1]
lines = {}
icon.scripts.OnEnter(icon)
assert(tooltipTitle:find("General banker", 1, true) and lines[1] == "Banker" and lines[2] == "Holds account supplies.",
    "hovering a role badge explains the focused assignment")
lines = {}
firstAid.scripts.OnEnter(firstAid)
assert(tooltipTitle:find("Main first aid", 1, true) and lines[1] == "Peach" and lines[2] == "Makes bandages for the account.")
lines = {}
local mining = palette.buttons[1].professionBadges[2]
mining.scripts.OnEnter(mining)
assert(tooltipTitle:find("Mining", 1, true) and lines[1] == "Banker", "profession icons retain the names on hover")
GameTooltip = nil
palette.storageMail.scripts.OnClick()
icon.scripts.OnClick(icon, "RightButton")
assert(assigned == palette.buttons[1].recipient, "a right-click picks the alt even while delivery is unavailable")
palette.normalMail.scripts.OnClick()
palette.assignCurrent.scripts.OnClick(palette.assignCurrent, "RightButton")
assert(assignCalls == 2 and assigned == nil, "right-click opens the current character's assignments")
palette.search:SetText("Mining")
palette.search.scripts.OnTextChanged(palette.search)
assert(palette.buttons[1]:IsShown() and not palette.empty:IsShown(), "recipient search matches primary professions")
palette.search:SetText("Missing alt")
palette.search.scripts.OnTextChanged(palette.search)
assert(not palette.buttons[1]:IsShown() and palette.empty:GetText() == "No recipients match your search."
    and palette.assignCurrent:IsVisible(), "recipient search leaves the assignments cell visible")
palette.search:SetText("")
palette.search.scripts.OnTextChanged(palette.search)
eligible = true
account.GetOutgoingStacks = function() return {{itemID = 5, quantity = 7}} end
account.SendVirtualQueueToAlt = function(recipient, ordinary, relay) submitted = {recipient, ordinary, relay}; return true end
storage.DepositSelf = function() error("a virtual relay must use the shared batch path") end
storage.ShowMailboxSend(sendHost, true)
palette.assignCurrent.scripts.OnClick(palette.assignCurrent, "LeftButton")
assert(submitted[1] == "Banker-Test" and submitted[2] == false and submitted[3] == true,
    "left-click routes the queued draft through the previewed relay alt")
palette.buttons[1].scripts.OnClick(palette.buttons[1], "LeftButton")
assert(submitted[1] == "Banker-Test" and submitted[2] == true, "left-click uses Normal Mail by default")
palette.storageMail.scripts.OnClick()
assert(storedMode and palette.storageMail.active:IsShown() and not palette.normalMail.active:IsShown())
storage.ShowMailboxSend(sendHost, true)
palette.buttons[1].scripts.OnClick(palette.buttons[1], "LeftButton")
assert(submitted[2] == false, "refreshing Send Mail uses the saved storage choice")
assert(palette:IsVisible(), "left-click submission keeps the inline Alt List visible")
local originalRecipients = storage.Recipients
storage.Recipients = function()
    local list = originalRecipients()
    for index = 2, 12 do
        list[index] = {name = "Alt " .. index, address = "Alt " .. index .. "-Test", eligible = true}
    end
    list[13] = {name = "Unavailable", address = "Unavailable-Test", eligible = false, normalEligible = false}
    return list
end
storage.ShowMailboxSend(sendHost, true)
assert(#palette.matches == 12, "recipients unavailable in both modes are omitted")
assert(not palette.buttons[2].professionBadges[1]:IsShown() and palette.buttons[2]:GetHeight() < palette.buttons[1]:GetHeight(),
    "no profession line is printed and an unadorned alt uses a shorter card")
local initialOffset = palette.scroll.maximumRow
palette.list.scripts.OnMouseWheel(palette.list, -20)
local last
for _, card in ipairs(palette.buttons) do if card:IsShown() then last = card end end
assert(last.recipient.address == "Alt 12-Test",
    "the redesigned panel scrolls to the end of a larger roster")
assert(palette.assignCurrent:IsVisible() and palette.assignCurrent.anchor[3] > palette.buttons[1].anchor[3],
    "scrolling leaves the assignments cell pinned above the visible alts")
sendHost:SetHeight(352)
sendHost.scripts.OnSizeChanged(sendHost)
assert(palette:GetHeight() == 344 and palette.scroll.maximumRow > initialOffset,
    "reducing the sidebar height repacks the visible cards and updates scroll range")
palette.search:SetText("Alt 8")
palette.search.scripts.OnTextChanged(palette.search)
assert(palette.buttons[1].recipient.address == "Alt 8-Test" and not palette.buttons[2]:IsShown(),
    "filtering a scrolled result resets to the first match")
sendHost:Hide()
mailboxOpen = false
assert(storage.Open() and requested == 1 and window:GetParent() == FluxLogisticsMailStorageWindow,
    "offline remembered storage remains available outside the mailbox")

do
    local wake
    C_Timer.NewTimer = function(delay, callback)
        wake = {at = now + delay, callback = callback, Cancel = function(self) self.cancelled = true end}
        return wake
    end
    local soon = {id = 41, expiresAt = now + 3, items = {item(5, "Silverleaf", 2, 1)}}
    local later = {id = 42, expiresAt = now + 7, items = {item(5, "Silverleaf", 3, 1)}}
    local other = {id = 43, items = {item(7, "Linen", 6, 1)}}
    local function remembered(owner)
        local result = {owner = owner, offline = true, entries = {}}
        local source = owner == "Alpha" and {soon, later} or owner == "Beta" and {other} or {}
        for _, entry in ipairs(source) do
            if not entry.expiresAt or entry.expiresAt > now then
                result.entries[#result.entries + 1] = entry
                result.earliest = result.earliest or entry.expiresAt
            end
        end
        return result
    end
    storage.GetRememberedView = remembered
    storage.GetStoredOwners = function()
        local result = {}
        for _, owner in ipairs({"Alpha", "Beta"}) do
            if #remembered(owner).entries > 0 then result[#result + 1] = {key = owner, name = owner} end
        end
        return result
    end
    assert(storage.Open() and visible()[5] == 5 and window.owner:GetText() == "Alpha")
    assert(wake and wake.at == soon.expiresAt, "one existing UI wake tracks the nearest offline deadline")
    now = wake.at
    wake.callback()
    assert(visible()[5] == 3 and not visible()[7] and wake.at == later.expiresAt,
        "expiring one parcel removes its quantity from the combined tile while the window stays open")
    now = wake.at
    wake.callback()
    assert(visible()[7] == 6 and not visible()[5] and window.owner:GetText() == "Beta",
        "expiry of the selected owner's last parcel selects the next stocked owner")

    soon.expiresAt = now + 3
    mailboxOpen = true
    assert(storage.Open() and window:GetParent() == host)
    choose(window.owner.menu(), "Alpha").func()
    assert(window.owner:GetText() == "Alpha" and visible()[5] == 2 and wake.at == soon.expiresAt)
    now = wake.at
    wake.callback()
    assert(window.owner:GetText() == "My Mail Storage" and visible()[5] == 7 and not visible()[7],
        "an expired alt view in the mailbox falls back to the current character")
    for _, option in ipairs(window.owner.menu()) do assert(option.text ~= "Alpha") end
end

print("Dedicated Mail Storage category, owner, search, parcel grouping, live scope and metadata refresh passed")
