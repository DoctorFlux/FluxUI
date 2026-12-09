-- Exercise native carried classification through the tracked mail owner's live reads and attachment.
-- Run from the FluxUI root. The optional argument selects a Containers.lua candidate.
local containersSource = arg[1] or "Inventory/Containers.lua"
local function loadIn(path, env, ns)
    local file = assert(loadfile(path, "t", env))
    if setfenv then setfenv(file, env) end
    return file("_FluxUI", ns)
end

local function fixture(retail, slotCount, enumID, globalID, reagentID, equipped)
    local env = setmetatable({}, { __index = _G })
    env._G = env
    local counts = { [0] = 1, [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1 }
    local itemID, count, guid = 10998, 3, "Item-Carried"
    local link = "|Hitem:10998|h[Lesser Astral Essence]|h"
    local nativeBag, bankBag = reagentID, reagentID == 6 and 5 or 6
    local slotRows = {
        [bankBag] = { itemID = itemID, stackCount = 27, hyperlink = link, isBound = false, isLocked = false },
    }
    if equipped then
        slotRows[nativeBag] = { itemID = itemID, stackCount = count, hyperlink = link, isBound = false, isLocked = false }
    else
        counts[nativeBag] = 0
    end
    local flux = {
        Client = { isRetail = retail, isCamelot = not retail },
        Cap = {},
        Inventory = {},
        Mail = {},
        Container = {},
    }
    if retail then
        flux.Cap.HasUnifiedBankUI = function() return true end
        flux.Cap.EnumerateBankTabIDs = function() return { bankBag } end
    end
    local inv, ns = flux.Inventory, { Flux = flux }
    env.NUM_BAG_SLOTS, env.ITEM_INVENTORY_BANK_BAG_OFFSET = 4, 4
    env.NUM_REAGENTBAG_SLOTS, env.REAGENTBAG_CONTAINER, env.BACKPACK_CONTAINER = slotCount, globalID, 0
    env.Enum = { BagIndex = { ReagentBag = enumID, Bank = -1, Reagentbank = -3 }, BankType = { Character = 0 } }
    env.FluxSalvage = {
        NonDisenchantable = function() return true end,
        IsBagSlotProtected = function() return false end,
    }
    local function slotInfo(bag, slot) return slot == 1 and slotRows[bag] or nil end
    flux.Container.GetNumSlots = function(bag) return counts[bag] or 0 end
    flux.Container.GetItemInfo = slotInfo
    env.C_Container = {
        GetContainerNumSlots = flux.Container.GetNumSlots,
        GetContainerItemID = function(bag, slot)
            local row = slotInfo(bag, slot)
            return row and row.itemID
        end,
    }
    env.ItemLocation = {
        CreateFromBagAndSlot = function(_, bag, slot) return { bag = bag, slot = slot } end,
    }
    env.C_Item = {
        GetItemInfo = function()
            return "Lesser Astral Essence", link, 2, 10, nil, nil, nil, nil, "", 1234, 1, 7, 12, 0
        end,
        GetItemGUID = function(loc)
            if slotInfo(loc.bag, loc.slot) then return loc.bag == nativeBag and guid or "Bank Item" end
        end,
        IsBound = function() return false end,
    }
    inv.IsReady, inv.IsReliable = function() return true end, function() return true end
    inv.GetBagGeneration, inv.GetSource = function() return 41 end, function() return "builtin" end
    inv.ForEachLocation = function(visitor)
        for _, bag in ipairs(inv.Containers.GetCarriedBagIDs()) do
            local row = slotRows[bag]
            if row then visitor({ bag = bag, slot = 1, itemID = row.itemID, count = row.stackCount, link = row.hyperlink }) end
        end
    end
    local cursor, attached
    flux.Container.PickupItem = function(bag, slot)
        assert(bag == nativeBag and slot == 1, "tracked attach touched a different slot")
        cursor = true
    end
    env.SendMailFrame = { IsShown = function() return true end }
    env.InCombatLockdown = function() return false end
    env.CursorHasItem = function() return cursor end
    env.ClickSendMailItemButton = function()
        assert(cursor, "the attachment needs the reagent on the cursor")
        attached, cursor = true, false
    end
    local quickFrame
    env.CreateFrame = function()
        quickFrame = {
            RegisterEvent = function() end,
            SetScript = function(self, _, callback) self.dispatch = callback end,
        }
        return quickFrame
    end
    loadIn(containersSource, env, ns)
    loadIn("Mail/QuickAttach.lua", env, ns)
    loadIn("Salvage/FluxSalvage_Logistics.lua", env, ns)
    quickFrame:dispatch("MAIL_SHOW")
    return inv.Containers, flux.Disenchant, flux.Mail, function() return attached end, bankBag
end

local function verifyActive(retail, slotCount, enumID, globalID, needle, context)
    local containers, owner, mail, attached, bank = fixture(retail, slotCount, enumID, globalID, needle, true)
    assert(containers.IsCarriedBag(needle) and containers.GetReagentBagID() == needle, context .. " recognizes native reagent bag")
    assert(not containers.IsCarriedBag(bank), context .. " excludes the separate bank")
    assert(containers.IsCharacterBankContainer(bank) and not containers.IsCharacterBankContainer(needle),
        context .. " classifies the same container exactly once")
    local item = assert(owner.LiveItem(needle, 1), context .. " owner reads reagent")
    assert(item.transfer == "mailable" and item.guid == "Item-Carried" and item.count == 3)
    local list = assert(owner.Snapshot(), context .. " reliable carried snapshot").items
    assert(#list == 1 and list[1].bag == needle and list[1].count == 3)
    local all, matching = owner.GetMaterialReceiptCounts(10998, "item:10998")
    assert(all == 3 and matching == 3, context .. " live send proof excludes bank quantity")
    assert(mail.AttachBagItem(needle, 1, true) and attached(), context .. " attaches actual native bag slot")
    local restock = {}
    containers.GetSyndicatorBagIndexes = function() return {0, needle, bank, needle} end
    for _, bag in ipairs(containers.GetPlayerRestockBagIDs()) do restock[bag] = (restock[bag] or 0) + 1 end
    assert(restock[needle] == 1 and (retail or not restock[bank]), context .. " restock admits the native slot once")
end

verifyActive(true, nil, 5, nil, 5, "Retail enum fallback")
verifyActive(false, 1, 5, nil, 5, "advertised non-Retail enum slot")
verifyActive(false, 1, nil, 6, 6, "advertised non-Retail alternate native index")

local generic, owner, _, _, _ = fixture(false, 0, 5, 5, 5, true)
assert(not generic.IsCarriedBag(5) and not generic.GetReagentBagID() and not owner.LiveItem(5, 1),
    "a shared enum and globals alone cannot move a Classic bank bag into carried inventory")
local unequipped = fixture(false, 1, 5, nil, 5, false)
assert(unequipped.GetReagentBagID() == 5 and not unequipped.IsCarriedBag(5),
    "an advertised unequipped reagent bag has no carried slots")
local ambiguous = fixture(false, 1, nil, nil, 5, true)
assert(not ambiguous.IsCarriedBag(5), "non-Retail requires an explicit native index instead of guessing bag 5")
local specialty, specialtyOwner, specialtyMail, attached = fixture(false, 0, 5, nil, 3, true)
assert(specialty.IsCarriedBag(3) and specialtyOwner.LiveItem(3, 1),
    "an ordinary equipped bag with a reagent item remains part of the normal carried bags")
assert(specialtyMail.AttachBagItem(3, 1, true) and attached())
print("Reagent slot capability, owner snapshot, native proof and mail attachment passed")

