-- Quick fixture for the real exact-mail owner with native cursor/slot operations mocked.
local ownerPath = arg[1] or "Salvage/FluxSalvage_Logistics.lua"

local function boot(classic)
    local env = setmetatable({}, {__index = _G})
    env._G = env
    local id, guid, variant = 10998, "big-stack", "item:10998"
    local link = "|Hitem:10998|h[Lesser Astral Essence]|h"
    local item = {bag=5, slot=1, itemID=id, guid=guid, count=200, variantKey=variant}
    local st = {remaining=200, moved=0, splits=0, drops=0, cleared=0, cursor=nil}
    local bagIDs = {0,1,2,5}
    local flux = {
        Inventory = {
            IsReady = function() return true end,
            IsReliable = function() return true end,
            Containers = {
                GetCarriedBagIDs = function() return bagIDs end,
                IsCarriedBag = function(bag) return bag == 0 or bag == 1 or bag == 2 or bag == 5 end,
            },
        },
        Container = {},
        Mail = {},
    }
    local function shown() return not st.closed end
    env.FluxSalvage = {}
    env.MailFrame, env.SendMailFrame = {IsShown=shown}, {IsShown=shown}
    env.InCombatLockdown = function() return st.combat end
    env.C_Mail = {IsCommandPending = function() return st.busy end}
    env.SendMailNameEditBox = {GetText = function() return st.to or "" end}
    env.SendMailSubjectEditBox = {GetText = function() return "" end}
    if classic then
        env.MailEditBox = {GetInputText = function() return st.body or "" end,
            GetText = function() error("Classic MailEditBox uses GetInputText") end}
    else
        env.SendMailBodyEditBox = {GetText = function() return st.body or "" end}
    end
    env.GetSendMailItem = function() end
    env.GetSendMailItemLink = function() end
    env.GetSendMailMoney, env.GetSendMailCOD = function() return 0 end, function() return 0 end
    env.GetCursorInfo = function()
        if st.cursor then return st.cursor.kind, st.cursor.id, st.cursor.link end
    end
    env.CursorHasItem = function() return st.cursor and st.cursor.kind == "item" end
    env.ClearCursor = function()
        st.cleared = st.cleared + 1
        st.remaining = st.remaining + (st.cursor and st.cursor.n or 0)
        st.cursor = nil
    end
    flux.Container.GetNumFreeSlots = function(bag)
        return 1, bag == 1 and 64 or 0
    end
    env.C_Container = {GetContainerItemID = function(bag, slot)
        if bag == 5 and slot == 1 then return id end
        if st.destinationOccupied or st.occupiedAfterSplit and st.splits > 0 then return 123 end
    end}
    env.FluxItemMover = {HasInFlightAction = function() return st.moving end, FindFirstEmptyBagSlot = function(ids)
        assert(ids[1] == 5 and ids[2] == 0 and ids[3] == 2 and #ids == 3,
            "only the source bag, backpack, and unrestricted bags are possible destinations")
        if not st.full then return st.otherBag and 0 or 5, 2 end
    end}
    flux.Container.SplitItem = function(bag, slot, amount)
        assert(bag==5 and slot==1 and amount==15)
        st.splits = st.splits + 1
        if st.rejectedSplit then return end
        st.remaining = st.remaining - amount
        st.cursor = {kind="item", id=not st.hiddenItemID and id or nil, link=link, n=amount}
    end
    flux.Container.PickupItem = function(bag, slot)
        assert((bag == 5 or st.otherBag and bag == 0) and slot == 2 and st.cursor.id == id)
        st.drops = st.drops + 1
        if st.rejectedDrop then return end
        st.moved, st.cursor = st.cursor.n, nil
    end
    local chunk = assert(loadfile(ownerPath, "t", env))
    if setfenv then setfenv(chunk, env) end
    chunk("_FluxUI", {Flux=flux})
    local owner = flux.Disenchant
    owner.LiveItem = function(bag, slot)
        if bag == 5 and slot == 1 then
            return {bag=5, slot=1, itemID=id, guid=st.guid or guid, count=st.remaining, variantKey=variant,
                protected=st.protected == true, transfer=st.transfer or "mailable"}
        end
    end
    assert(type(owner.SplitNetworkMaterial) == "function", "owner exposes carried split for tracked mail")
    return st, owner, item, id, variant
end

local st, owner, item, id, variant = boot()
local ok, reason, placement = owner.SplitNetworkMaterial(item, 15)
assert(ok and reason == nil and placement.bag == 5 and placement.slot == 2 and placement.quantity == 15)
assert(placement.sourceIdentity == "big-stack" and placement.sourceCount == 200
    and placement.itemID == id and placement.variantKey == variant)
assert(st.remaining == 185 and st.moved == 15 and st.splits == 1 and st.drops == 1 and not st.cursor)
assert(not owner.SplitNetworkMaterial(item, 15) and st.splits == 1, "stale oversized source cannot split again")

st, owner, item = boot(true)
st.body = "User's pending note"
ok, reason = owner.SplitNetworkMaterial(item, 15)
assert(not ok and reason == "mail-busy" and st.splits == 0, "Classic draft text prevents a split")
st.body = ""
ok, reason, placement = owner.SplitNetworkMaterial(item, 15)
assert(ok and not reason and placement.quantity == 15 and st.moved == 15,
    "Classic mail splits an exact quantity with only MailEditBox available")

for _, situation in ipairs({
    {key="guid",value="replaced",reason="mail-no-exact-stack"},
    {key="protected",value=true,reason="mail-no-exact-stack"},
    {key="transfer",value="bound",reason="mail-no-exact-stack"},
    {key="full",value=true,reason="mail-no-exact-stack"},
    {key="destinationOccupied",value=true,reason="mail-no-exact-stack"},
    {key="cursor",value={kind="spell"},reason="mail-busy"},
    {key="cursor",value={kind="item",id=1,n=1},reason="mail-busy"},
    {key="to",value="A user draft",reason="mail-busy"},
    {key="busy",value=true,reason="mail-busy"},
    {key="moving",value=true,reason="mail-busy"},
    {key="combat",value=true,reason="mail-unavailable"},
    {key="closed",value=true,reason="mail-unavailable"},
}) do
    st, owner, item = boot()
    st[situation.key] = situation.value
    ok, reason = owner.SplitNetworkMaterial(item, 15)
    assert(not ok and reason == situation.reason and st.splits == 0 and st.drops == 0 and st.cleared == 0, situation.key)
end

st, owner, item = boot()
st.otherBag = true
ok, _, placement = owner.SplitNetworkMaterial(item, 15)
assert(ok and placement.bag == 0 and st.moved == 15, "normal backpack also accepts the split")
st, owner, item = boot()
st.rejectedSplit = true
ok, reason = owner.SplitNetworkMaterial(item, 15)
assert(not ok and reason == "mail-split-unverified" and st.remaining == 200 and st.drops == 0 and st.cleared == 0)
st, owner, item = boot()
st.hiddenItemID = true
ok, reason = owner.SplitNetworkMaterial(item, 15)
assert(not ok and reason == "mail-split-unverified" and st.remaining == 200 and st.drops == 0 and st.cleared == 1)
st, owner, item = boot()
st.rejectedDrop = true
assert(not owner.SplitNetworkMaterial(item, 15) and st.remaining == 200 and st.cleared == 1 and not st.cursor)
st, owner, item = boot()
st.occupiedAfterSplit = true
assert(not owner.SplitNetworkMaterial(item, 15) and st.remaining == 200 and st.drops == 0 and st.cleared == 1,
    "the exact destination is checked again after splitting")
print("Tracked mail splits exact oversized reagent stacks and rejects unsafe or unverified moves")

