local handlers, timers, quotes = {}, {}, {}
local current, services, pet, filter, prof2, step
local wallet, clock, enabled, combat = 20000, 1760000000, true, false
function GetNumTrainerServices() return #services end
function GetTrainerServiceInfo(index)
    local row = services[index] or services.step
    if row.legacy then return row.name, row.rank, row.state end
    return row.name, row.state, 123, 30, row.rank
end
function GetTrainerServiceCost(index)
    local row = services[index] or services.step
    return row.copper, row.alternate, row.profession
end
function GetTrainerServiceTypeFilter() return filter end
function GetTrainerServiceStepIndex() return step end
function GetMoney() return wallet end
function GetServerTime() return clock end
function UnitGUID(unit) assert(unit == "npc"); return current end
function InCombatLockdown() return combat end
function GetProfessions() return 1, prof2 end
Enum = {TrainerType = {Pet = 2}}
C_Trainer = {GetTrainerType = function() return pet and 2 or 1 end}
C_Timer = {After = function(_, callback) timers[#timers + 1] = callback end}
local secret = {}
function issecretvalue(value) return value == secret end
local ns = {Flux = {Events = {Register = function(event, callback) handlers[event] = callback end},
    AccountInventory = {
        GetGoldRestockOptions = function() return {goldAutoTraining = enabled} end,
        SetTrainerGoldQuote = function(trainer, costs, learned, balance, observed)
            quotes[#quotes + 1] = {trainer = trainer, costs = costs, learned = learned, balance = balance, observed = observed}
        end,
    },
}}
assert(loadfile("Inventory/TrainerGold.lua"))("_FluxUI", ns)
local function flush()
    local batch = timers
    timers = {}
    for _, callback in ipairs(batch) do callback() end
end

current, filter, step = "Profession trainer", true, 6
services = {
    {name = "Alchemy", state = "available", copper = 6000, alternate = true},
    {name = "Fireball", state = "available", rank = "Rank 2", copper = 30000},
    {name = "Future recipe", state = "unavailable", copper = 99000},
    {name = "Known recipe", state = "used", copper = 50000, rank = "Rank 1", legacy = true},
    {name = "Unreadable offer", state = secret, copper = 200000},
    step = {name = "Expert Training", state = "available", copper = 45000, legacy = true},
}
handlers.TRAINER_SHOW()
handlers.TRAINER_UPDATE()
assert(#timers == 1, "trainer events share one deferred snapshot")
flush()
assert(quotes[1].trainer == current and quotes[1].balance == wallet and quotes[1].observed == clock)
assert(quotes[1].costs["Alchemy\031"] == 6000 and quotes[1].costs["Fireball\031Rank 2"] == 30000
    and quotes[1].costs["Expert Training\031"] == 45000)
assert(not quotes[1].costs["Future recipe\031"] and not quotes[1].costs["Unreadable offer\031"]
    and quotes[1].learned["Known recipe\031Rank 1"])
prof2 = 2
wallet = 50000
handlers.PLAYER_MONEY()
flush()
assert(quotes[2].balance == 50000 and not quotes[2].costs["Alchemy\031"], "a full profession roster excludes new primary professions")
for _, blocked in ipairs({"pet", "filter", "combat", "disabled"}) do
    pet, filter, combat, enabled = blocked == "pet", blocked ~= "filter", blocked == "combat", blocked ~= "disabled"
    handlers.TRAINER_UPDATE()
    flush()
    assert(#quotes == 2, "ignored trainer state " .. blocked)
end
handlers.TRAINER_CLOSED()
handlers.PLAYER_MONEY()
assert(#timers == 0, "wallet changes never scan a closed trainer")
print("Trainer gold detection, native formats, alternate costs, and event cadence passed.")
