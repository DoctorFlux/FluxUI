local now, clock, actor = 1760000000, 0, "Player-1-00000001"
local cursor, open, watched, onBank
local installed, timers, db = {}, {}, {}
local provider = "builtin"
local enabled = true
local material = "|Hitem:101:0:1|h[Material]|h"
local owner, warband = "live:1:" .. actor, "live:1:warband"
local nextOwner = "live:1:Player-1-00000002"

function GetCurrentRegion() return 1 end
function GetServerTime() return now end
function GetTime() return clock end
function UnitGUID() return actor end
function GetCursorInfo() return cursor end
function hooksecurefunc(_, name, callback) installed[name] = callback end
Enum = {BankType = {Account = 2, Character = 1}}
C_Container = {UseContainerItem = function() end, PickupContainerItem = function() end, SplitContainerItem = function() end}
C_Bank = {AutoDepositItemsIntoBank = function() end}

local inv = {
	HasWarband = function() return enabled end,
	IsBankLive = function() return open end,
	IsReliable = function() return true end,
	GetSource = function() return provider end,
	Store = {GetSyncDB = function() return db end},
	Containers = {
		IsCarriedBag = function(bag) return bag == 0 end,
		IsWarbandBankContainer = function(bag) return bag == 12 end,
	},
	snapshots = {bags = {generation = 0}, warband = {generation = 0}},
	RegisterBankStateListener = function(_, callback) onBank = callback end,
	Register = function(_, callback) watched = callback end,
	Unregister = function() watched = nil end,
}
local flux = {Inventory = inv, Client = {branch = "live"}, AfterLogin = function(callback) callback() end,
	Timer = {After = function(_, callback) timers[#timers + 1] = callback end}}
local ns = {Flux = flux}
assert(loadfile("Inventory/AcquisitionCosts.lua"))("_FluxUI", ns)
local costs = flux.AcquisitionCosts
assert(loadfile("Inventory/WarbandCostTransfers.lua"))("_FluxUI", ns)
local identity = costs.GetIdentity(material)

local function publish(region, bag, count, link)
	local snapshot = inv.snapshots[region]
	snapshot.generation = snapshot.generation + 1
	snapshot.byBag = {[bag] = count > 0 and {{itemID = 101, count = count, link = link or material}} or {}}
	snapshot.counts = {[101] = count}
	if watched then watched() end
end
local function slotTotals(who, quantity, copper)
	local summary = assert(costs.GetSummary(identity, who))
	assert(summary.known == quantity and (summary.remainingCopper or 0) == copper)
end

local function publishSlots(region, bag, slots)
	local snapshot = inv.snapshots[region]
	local counts = {}
	for _, row in ipairs(slots) do counts[row.itemID] = (counts[row.itemID] or 0) + row.count end
	snapshot.generation = snapshot.generation + 1
	snapshot.byBag, snapshot.counts = {[bag] = slots}, counts
	if watched then watched() end
end
local function openBank()
	open = true
	onBank(true)
end

assert(costs.RecordAcquisition({id = "original-auction", owner = owner, identity = identity, quantity = 7,
	copper = 23, at = now, source = "auction", confirmed = true}))
openBank()
publish("bags", 0, 7)
installed.UseContainerItem(0, 1, nil, Enum.BankType.Account)
assert(not watched, "an unopened Warband snapshot cannot arm a receipt")
publish("warband", 12, 0)
cursor = "item"
installed.SplitContainerItem(0, 1, 3)
publish("bags", 0, 4)
slotTotals(owner, 7, 23)
cursor = nil
installed.PickupContainerItem(12, 1)
assert(watched)
publish("warband", 12, 3)
assert(not watched)
slotTotals(owner, 4, 14)
slotTotals(warband, 3, 9)

open = false
onBank(false)
actor, provider = "Player-1-00000002", "syndicator"
openBank()
publish("bags", 0, 0)
publish("warband", 12, 3)
installed.UseContainerItem(12, 1)
publish("bags", 0, 3)
slotTotals(warband, 3, 9)
local replay = watched
publish("warband", 12, 0)
replay()
slotTotals(nextOwner, 3, 9)
slotTotals(warband, 0, 0)
assert(costs.GetSummary(identity).acquired == 7 and costs.GetSummary(identity).expenditure == 23,
	"transfer never records an acquisition or increases historical spend")

installed.UseContainerItem(0, 1, nil, Enum.BankType.Character)
assert(not watched, "an explicit personal bank click does not start Warband custody")
installed.UseContainerItem(0, 1, nil, Enum.BankType.Account)
publish("warband", 12, 1, "|Hitem:101:0:2|h[Different variant]|h")
publish("bags", 0, 2)
timers[#timers]()
slotTotals(nextOwner, 3, 9)
slotTotals(warband, 0, 0)
assert(not watched, "a different variant cannot confirm the receipt")

publish("warband", 12, 0)
publish("bags", 0, 3)
installed.UseContainerItem(0, 1)
publish("bags", 0, 0)
slotTotals(nextOwner, 3, 9)
publish("warband", 12, 3)
slotTotals(nextOwner, 0, 0)
slotTotals(warband, 3, 9)
assert(not watched, "a confirmed quick deposit settles once")

publish("warband", 12, 0)
publish("bags", 0, 3)
slotTotals(warband, 3, 9)
assert(not watched, "an unpaired inventory update has no authority to assign costs")

local variants = {
	{itemID = 200, link = "|Hitem:200:0:1|h[First reagent]|h"},
	{itemID = 200, link = "|Hitem:200:0:2|h[Second reagent]|h"},
	{itemID = 201, link = "|Hitem:201:0:1|h[Third reagent]|h"},
}
local function setSlots(region, first, second, third)
	local rows = {}
	for index, count in ipairs({first, second, third}) do
		local item = variants[index]
		if count > 0 then rows[#rows + 1] = {itemID = item.itemID, link = item.link, count = count} end
	end
	publishSlots(region, region == "bags" and 0 or 12, rows)
end
for index, reagent in ipairs(variants) do
	assert(costs.RecordAcquisition({id = "bulk:" .. index, owner = nextOwner, identity = reagent.link,
		quantity = 10, copper = 11 * index, at = now, source = "auction", confirmed = true}))
end
setSlots("bags", 10, 10, 10)
setSlots("warband", 1, 0, 0)
local timerCount = #timers
installed.AutoDepositItemsIntoBank(Enum.BankType.Character)
assert(#timers == timerCount, "personal bulk deposit is ignored")
installed.AutoDepositItemsIntoBank(Enum.BankType.Account)
assert(#timers == timerCount + 1 and not watched)
local finishBulk = timers[#timers]
setSlots("bags", 6, 8, 5)
setSlots("warband", 5, 0, 0)
assert(costs.GetSummary(variants[1].link, nextOwner).known == 10, "a partial tab update is not the final batch")
setSlots("warband", 5, 2, 4)
finishBulk()
finishBulk()
local first = costs.GetSummary(variants[1].link, warband)
local second = costs.GetSummary(variants[2].link, warband)
assert(first.known == 4 and first.remainingCopper == 4)
assert(second.known == 2 and second.remainingCopper == 4)
assert(costs.GetSummary(variants[3].link, nextOwner).known == 10, "an unmatched decrease keeps the original costs")

installed.AutoDepositItemsIntoBank(Enum.BankType.Account)
setSlots("bags", 5, 8, 5)
setSlots("warband", 6, 2, 4)
inv.snapshots.warband.counts[200] = 9
timers[#timers]()
assert(costs.GetSummary(variants[1].link, warband).known == 4, "incoherent metadata does not prove a move")

setSlots("warband", 6, 2, 4)
installed.AutoDepositItemsIntoBank(Enum.BankType.Account)
local afterClose = timers[#timers]
onBank(true)
setSlots("bags", 3, 8, 5)
setSlots("warband", 8, 2, 4)
open = false
onBank(false)
assert(costs.GetSummary(variants[1].link, warband).known == 6, "closing commits the completed portion of the batch")
afterClose()
assert(costs.GetSummary(variants[1].link, warband).known == 6, "the old timer cannot replay a closed session")

openBank()
setSlots("warband", 8, 2, 4)
installed.AutoDepositItemsIntoBank(Enum.BankType.Account)
local interrupted = timers[#timers]
setSlots("bags", 3, 7, 5)
open = false
onBank(false)
openBank()
setSlots("warband", 8, 3, 4)
interrupted()
assert(costs.GetSummary(variants[2].link, warband).known == 2, "a later session cannot prove an earlier deposit")

installed.AutoDepositItemsIntoBank(Enum.BankType.Account)
setSlots("bags", 2, 7, 5)
setSlots("warband", 9, 3, 4)
provider = "builtin"
open = false
onBank(false)
assert(costs.GetSummary(variants[1].link, warband).known == 6, "a provider change invalidates pending cost proof")

openBank()
setSlots("warband", 9, 3, 4)
installed.AutoDepositItemsIntoBank(Enum.BankType.Account)
afterClose = timers[#timers]
setSlots("bags", 1, 7, 5)
setSlots("warband", 10, 3, 4)
installed.UseContainerItem(0, 1, nil, Enum.BankType.Account)
assert(costs.GetSummary(variants[1].link, warband).known == 7, "the next action settles the already paired deposit")
setSlots("bags", 0, 7, 5)
setSlots("warband", 11, 3, 4)
afterClose()
assert(costs.GetSummary(variants[1].link, warband).known == 8, "successive confirmed actions settle separately")
open = false
onBank(false)

actor, enabled = "Player-1-00000003", false
assert(not costs.RecordWarbandMove({id = "unsupported", actor = costs.GetCurrentOwner(), identity = identity,
	quantity = 1, at = now, direction = "withdraw", confirmed = true}))
print("Warband cost custody preserves partial lots, scope, variants and confirmed cross-character withdrawals.")
