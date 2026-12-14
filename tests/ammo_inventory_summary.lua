local arrows, bow = 2512, 2504
local equipped = {[0] = {itemID = arrows, count = 1600}, [18] = {itemID = bow, count = 1}}
local snapshots = {equip = {bySlot = {}, counts = {}}, bags = {byBag = {}, counts = {}}}
local inventory = {Builtin = {}, snapshots = snapshots, Store = {}}
local ns = {Flux = {Inventory = inventory}}

function GetInventoryItemID(_, slot) return equipped[slot] and equipped[slot].itemID end
function GetInventoryItemCount(_, slot) return equipped[slot] and equipped[slot].count end
assert(loadfile("Inventory/Builtin/Equip.lua"))("_FluxUI", ns)
inventory.Builtin.Equip.Refresh()
assert(snapshots.equip.bySlot[0].itemID == arrows)
assert(snapshots.equip.counts[arrows] == nil and snapshots.equip.counts[bow] == 1)

local record = {equipped = {[2] = equipped[0], [20] = equipped[18]}}
Syndicator = {
	Constants = {EquippedInventorySlotOffset = 2},
	API = {GetCharacter = function(name) return name == "Hunter-Realm" and record or nil end},
}
local function Result(_, key)
	local isAmmo = key == "item:2512"
	return {characters = {{character = "Hunter", realmNormalized = "Realm",
		bags = isAmmo and 1600 or 0, bank = isAmmo and 398 or 0, equipped = isAmmo and 1600 or 1}}}
end
SyndicatorItemSummariesMixin = {OnLoad = function() end, GetTooltipInfo = Result}
function hooksecurefunc(object, method, callback)
	local original = object[method]
	object[method] = function(self, ...) original(self, ...); callback(self, ...) end
end
assert(loadfile("Inventory/Summaries.lua"))("_FluxUI", ns)
local summary = {}
for key, value in pairs(SyndicatorItemSummariesMixin) do summary[key] = value end
summary:OnLoad()
local arrowInfo = summary:GetTooltipInfo("item:2512").characters[1]
assert(arrowInfo.bags + arrowInfo.bank + arrowInfo.equipped == 1998)
assert(summary:GetTooltipInfo("item:2504").characters[1].equipped == 1)
assert(record.equipped[2].count == 1600, "Syndicator's source data is untouched")
print("Ammo summaries count physical stock once and retain the ranged weapon.")
