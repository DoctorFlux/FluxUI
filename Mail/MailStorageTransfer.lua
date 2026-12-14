local _, ns = ...
local FC = ns.MailStorageContext
if FC.disabled then return end

local Transfer = {}
FC.MailStorageTransfer = Transfer

function Transfer.Identity(link)
    if (issecretvalue and issecretvalue(link)) or type(link) ~= "string" then return end
    local identity = link:match("|H(item:[^|]+)|h")
    if identity and FC.target == "forever" then
        -- Forever's inbox omits the crafter GUID that bags can include on the same item.
        identity = identity:gsub("^(item:[^|]+:)Player%-%d+%-%x+(:%-?%d*)$", "%1%2")
    end
    return identity
end

local function draftItem(slot)
    local occupied = HasSendMailItem and HasSendMailItem(slot)
    if HasSendMailItem and not occupied then return end
    local name, _, texture, count = GetSendMailItem(slot)
    local link = GetSendMailItemLink(slot)
    if occupied or name or texture or link then
        return { identity = Transfer.Identity(link), count = count, link = link }
    end
end

function Transfer.Draft()
    local items = {}
    for slot = 1, ATTACHMENTS_MAX_SEND or 12 do items[slot] = draftItem(slot) end
    return items
end

function Transfer.HasMoney()
    return (GetSendMailMoney and GetSendMailMoney() or 0) > 0
        or (GetSendMailCOD and GetSendMailCOD() or 0) > 0
        or (MoneyInputFrame_GetCopper and SendMailMoney and MoneyInputFrame_GetCopper(SendMailMoney) or 0) > 0
end

local function hasText(box)
    return box and box.GetText and (box:GetText() or ""):find("%S") ~= nil
end

local function draftText(field)
    if not field then return "" end
    local get = field.GetInputText or field.GetText
    local text = get and get(field)
    if issecretvalue and issecretvalue(text) then return end
    return type(text) == "string" and text or ""
end

function Transfer.ReadDraftMoney()
    local money = GetSendMailMoney and GetSendMailMoney() or 0
    local cod = GetSendMailCOD and GetSendMailCOD() or 0
    local input = SendMailMoney and MoneyInputFrame_GetCopper and MoneyInputFrame_GetCopper(SendMailMoney) or 0
    if issecretvalue and (issecretvalue(money) or issecretvalue(cod) or issecretvalue(input)) then return end
    if type(money) ~= "number" or type(cod) ~= "number" or type(input) ~= "number" then return end
    if cod == 0 and input > 0 then
        local codMode = SendMailCODButton and SendMailCODButton.GetChecked and SendMailCODButton:GetChecked()
        if issecretvalue and issecretvalue(codMode) then return end
        if codMode then return 0, input end
        if money == 0 then money = input end
    end
    return money, cod
end

function Transfer.ReadComposition()
    local subject, body = draftText(SendMailSubjectEditBox), draftText(SendMailBodyEditBox or MailEditBox)
    local money, cod = Transfer.ReadDraftMoney()
    if not subject or not body or money == nil then return end
    return {subject = subject, body = body, money = money, cod = cod}
end

function Transfer.CompositionMatches(expected)
    local live = Transfer.ReadComposition()
    if not live or live.body ~= expected.body or live.money ~= expected.money or live.cod ~= expected.cod then return false end
    return live.subject == expected.subject or expected.subject == "" and SendMailFrame
        and live.subject == SendMailFrame.previousItem
end

function Transfer.DraftReady(staged, recipient, composition)
    if GetCursorInfo and GetCursorInfo() then return false end
    if hasText(SendMailNameEditBox) and SendMailNameEditBox:GetText() ~= recipient then return false end
    if composition then
        if not Transfer.CompositionMatches(composition) then return false end
    else
        local body = draftText(SendMailBodyEditBox or MailEditBox)
        if Transfer.HasMoney() or not body or body:find("%S") then return false end
        if hasText(SendMailSubjectEditBox) and (not SendMailFrame
            or SendMailSubjectEditBox:GetText() ~= SendMailFrame.previousItem) then return false end
    end
    for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
        local expected = staged[slot]
        local item = draftItem(slot)
        if expected then
            if not item or item.identity ~= expected.identity or item.count ~= expected.count then return false end
        elseif item then
            return false
        end
    end
    return true
end

local function bagItem(bag, slot)
    if C_Container and C_Container.GetContainerItemInfo then
        local item = C_Container.GetContainerItemInfo(bag, slot)
        if item then return item.hyperlink, item.stackCount, item.isLocked end
    elseif GetContainerItemInfo then
        local _, count, locked, _, _, _, link = GetContainerItemInfo(bag, slot)
        return link, count, locked
    end
end

local function reagentBag()
    return Enum and Enum.BagIndex and Enum.BagIndex.ReagentBag or REAGENTBAG_CONTAINER
end

local function lastBag()
    return math.max(NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4, reagentBag() or 0)
end

local function scanBags(visitor, sizes)
    local slots = C_Container and C_Container.GetContainerNumSlots or GetContainerNumSlots
    if not slots and not sizes then return end
    for bag = 0, lastBag() do
        local count = sizes and (sizes[bag] or 0) or (slots(bag) or 0)
        for slot = 1, count do
            local link, count, locked = bagItem(bag, slot)
            if link and count then
                local identity = Transfer.Identity(link)
                if identity then visitor(identity, bag, slot, count, locked) end
            end
        end
    end
end

function Transfer.BagCount(identity)
    local total = 0
    scanBags(function(observed, _, _, count)
        if observed == identity then total = total + count end
    end)
    return total
end

function Transfer.BagStock(wanted, includeSlots, normalize)
    local totals, slots = {}, {}
    scanBags(function(identity, bag, slot, count, locked)
        if normalize then identity = normalize(identity) end
        if not identity or wanted[identity] == nil then return end
        totals[identity] = (totals[identity] or 0) + count
        if includeSlots and not locked then
            local rows = slots[identity]
            if not rows then rows = {}; slots[identity] = rows end
            rows[#rows + 1] = { bag = bag, slot = slot, count = count }
        end
    end)
    return totals, slots
end

local function whole(value, minimum)
    if issecretvalue and issecretvalue(value) then return end
    if type(value) == "number" and value >= minimum and value < math.huge and value % 1 == 0 then return value end
end

local function bagSpace()
    local getSlots = C_Container and C_Container.GetContainerNumSlots or GetContainerNumSlots
    local getFree = C_Container and C_Container.GetContainerNumFreeSlots or GetContainerNumFreeSlots
    if not (getSlots and getFree) then return end
    local space = {generic = 0, genericKnown = true, reagent = 0, specialty = {}, sizes = {}}
    local reagent = reagentBag()
    for bag = 0, lastBag() do
        if bag <= (NUM_BAG_SLOTS or 4) or bag == reagent then
            local size = whole(getSlots(bag), 0)
            if not size then return end
            space.sizes[bag] = size
            if size > 0 then
                local free, family = getFree(bag)
                free, family = whole(free, 0), whole(family, 0)
                if not free or free > size then return end
                if bag == reagent then
                    space.reagent = free
                elseif bag == 0 or family == 0 then
                    space.generic = space.generic + free
                elseif free > 0 then
                    if family then
                        space.specialty[#space.specialty + 1] = {family = family, free = free}
                    else
                        space.genericKnown = false
                    end
                end
            end
        end
    end
    return space
end

function Transfer.FreeBagSlots()
    local space = bagSpace()
    if space and space.genericKnown then return space.generic end
end

local function itemSpace(item, space, band)
    local link = item.link
    local query = not (issecretvalue and issecretvalue(link)) and type(link) == "string" and link
        or whole(item.itemID, 1)
    if not query then return {} end
    local itemAPI = C_Item
    local getInfo = itemAPI and itemAPI.GetItemInfo or GetItemInfo
    local getMax = itemAPI and itemAPI.GetItemMaxStackSizeByID
    local maxStack, reagent
    if getInfo then
        local info = {getInfo(query)}
        maxStack = whole(info[8], 1)
        reagent = space.reagent > 0 and not (issecretvalue and issecretvalue(info[17])) and info[17] == true
    end
    if not maxStack and getMax then maxStack = whole(getMax(query), 1) end
    local getFamily = itemAPI and itemAPI.GetItemFamily or GetItemFamily
    local family = band and #space.specialty > 0 and getFamily and whole(getFamily(query), 1)
    return {max = maxStack, reagent = reagent, family = family}
end

local function spendSlots(space, info, needed, band)
    if info.family then
        for _, bag in ipairs(space.specialty) do
            if band(info.family, bag.family) ~= 0 then
                local used = math.min(bag.free, needed)
                bag.free, needed = bag.free - used, needed - used
                if needed == 0 then return true end
            end
        end
    end
    if info.reagent then
        local used = math.min(space.reagent, needed)
        space.reagent, needed = space.reagent - used, needed - used
    end
    if needed <= space.generic then
        space.generic = space.generic - needed
        return true
    end
end

local function stackRoom(space, profiles)
    local room = {}
    scanBags(function(identity, _, _, count, locked)
        local info = profiles[identity]
        if info and info.max and not (issecretvalue and issecretvalue(locked)) and not locked then
            local quantity = whole(count, 1)
            if quantity and quantity < info.max then
                room[identity] = (room[identity] or 0) + info.max - quantity
            end
        end
    end, space.sizes)
    return room
end

function Transfer.StackCapacity(item, target)
    local space = bagSpace()
    if not space or not space.genericKnown then return end
    local band = bit and bit.band or bit32 and bit32.band
    local info = itemSpace(item, space, band)
    if not info.max then return end
    local slots = space.generic + (info.reagent and space.reagent or 0)
    if info.family then
        for _, bag in ipairs(space.specialty) do
            if band(info.family, bag.family) ~= 0 then slots = slots + bag.free end
        end
    end
    local capacity = slots * info.max
    if capacity >= target or info.max == 1 then return capacity end
    if not (C_Container and C_Container.GetContainerItemInfo or GetContainerItemInfo) then return end
    return capacity + (stackRoom(space, {[item.identity] = info})[item.identity] or 0)
end

function Transfer.FitStacks(items)
    if type(items) ~= "table" then return end
    if #items == 0 then return 0 end
    local space = bagSpace()
    if not space or not (C_Container and C_Container.GetContainerItemInfo or GetContainerItemInfo) then return end
    local band = bit and bit.band or bit32 and bit32.band
    local profiles, prepared, unmerged = {}, {}, 0
    local haveStackRoom
    for _, item in ipairs(items) do
        local identity, count
        if type(item) == "table" then
            identity, count = item.identity, whole(item.count, 1)
        end
        if issecretvalue and issecretvalue(identity) or type(identity) ~= "string" or identity == "" or not count then break end
        local info = profiles[identity]
        if not info then
            info = itemSpace(item, space, band)
            profiles[identity] = info
        end
        prepared[#prepared + 1] = {identity = identity, count = count}
        -- An uncached native attachment is already one physical stack.
        unmerged = unmerged + (info.max and math.ceil(count / info.max) or 1)
        haveStackRoom = haveStackRoom or (info.max and info.max > 1)
    end
    if unmerged <= space.generic then return #prepared end

    local room = haveStackRoom and stackRoom(space, profiles) or {}
    local fitted = 0
    for _, item in ipairs(prepared) do
        local identity, count = item.identity, item.count
        local info, free = profiles[identity], room[identity] or 0
        local used = math.min(free, count)
        local remaining, maximum = count - used, info.max or count
        local needed = math.ceil(remaining / maximum)
        if needed > 0 and not spendSlots(space, info, needed, band) then break end
        room[identity] = free - used + needed * maximum - remaining
        fitted = fitted + 1
    end
    return fitted
end

local function candidate(rows, needed)
    local exact, larger, smaller
    for _, item in ipairs(rows or {}) do
        local count = item.count
        if count > 0 then
            if count == needed then exact = item; break end
            if count > needed then
                larger = larger or item
            elseif not smaller or count > smaller.count then
                smaller = item
            end
        end
    end
    return exact or larger or smaller
end

function Transfer.ConfirmAttachment(staged, intent)
    if not intent then return end
    local attached = draftItem(intent.slot)
    if not attached or not attached.identity or not whole(attached.count, 1) then return end
    if attached.identity ~= intent.identity or attached.count ~= intent.count then return false end
    staged[intent.slot] = { identity = intent.identity, count = intent.count }
    return true
end

function Transfer.Attach(staged, requirement, slots, transfer)
    if transfer and transfer.attaching then return nil, true end
    local item = candidate(slots, requirement.count)
    if not item or #staged >= (ATTACHMENTS_MAX_SEND or 12) then return end
    local link, quantity, locked = bagItem(item.bag, item.slot)
    if locked or quantity ~= item.count or Transfer.Identity(link) ~= requirement.identity then return end
    local pickup = C_Container and C_Container.PickupContainerItem or PickupContainerItem
    local split = C_Container and C_Container.SplitContainerItem or SplitContainerItem
    if not ClickSendMailItemButton or not pickup or (item.count > requirement.count and not split) then return end
    local slot = #staged + 1
    if transfer and draftItem(slot) then return end
    local count = math.min(item.count, requirement.count)
    if SetSendMailShowing and (slot == 1 or not transfer) then SetSendMailShowing(true) end
    if item.count > count then
        split(item.bag, item.slot, count)
    else
        pickup(item.bag, item.slot)
    end
    local intent
    if not GetCursorInfo or GetCursorInfo() == "item" then
        intent = { slot = slot, identity = requirement.identity, count = count }
        if transfer then transfer.attaching = intent end
        ClickSendMailItemButton(slot)
    end
    if GetCursorInfo and GetCursorInfo() == "item" and ClearCursor then ClearCursor() end
    if not intent then return end
    if not Transfer.ConfirmAttachment(staged, intent) then
        if transfer then return nil, true end
        return
    end
    if transfer then transfer.attaching = nil end
    item.count = 0
    return count
end

function Transfer.Unstage(staged)
    if not staged then return end
    for slot = #staged, 1, -1 do
        local item = draftItem(slot)
        if item and item.identity == staged[slot].identity and item.count == staged[slot].count then
            ClickSendMailItemButton(slot, true)
        end
    end
    if SetSendMailShowing and (not SendMailFrame or not SendMailFrame:IsShown()) then SetSendMailShowing(false) end
end

function Transfer.CanAfford()
    return not GetMoney or not GetSendMailPrice or GetMoney() >= (GetSendMailPrice() or 0)
end
