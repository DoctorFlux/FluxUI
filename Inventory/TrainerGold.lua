local _, ns = ...
local Flux = ns.Flux
local Account = Flux.AccountInventory
if not (Flux.Events and Account and GetNumTrainerServices and GetTrainerServiceInfo and GetTrainerServiceCost and GetMoney) then return end

local states = {available = true, unavailable = true, used = true}
local trainer, queued, sawServices

local function Public(value, kind)
	return type(value) == kind and not (issecretvalue and issecretvalue(value))
end

local function Whole(value)
	return Public(value, "number") and value >= 0 and value % 1 == 0
end

local function TrainerKey()
	local guid = UnitGUID and UnitGUID("npc")
	if Public(guid, "string") and guid ~= "" then return guid end
	local name = UnitName and UnitName("npc")
	if Public(name, "string") and name ~= "" then return name end
	return "trainer"
end

local function ReadService(index, costs, learned, noProfessionSlot)
	local name, second, third, _, subtitle = GetTrainerServiceInfo(index)
	if not Public(name, "string") or name == "" then return end
	local state, rank = second, subtitle
	if not Public(state, "string") or not states[state] then state, rank = third, second end
	if not Public(state, "string") or not states[state] then return end
	local key = name .. "\031" .. (Public(rank, "string") and rank or "")
	if state == "used" then learned[key] = true; return end
	if state ~= "available" then return end
	local copper, alternate, profession = GetTrainerServiceCost(index)
	if not Whole(copper) or copper == 0 then return end
	if Public(alternate, "number") and alternate > 0 then return end
	local newProfession = Public(alternate, "boolean") and alternate
		or Public(profession, "number") and profession > 0
	if not (noProfessionSlot and newProfession) then costs[key] = math.max(costs[key] or 0, copper) end
end

local function Scan()
	queued = nil
	if not trainer or InCombatLockdown and InCombatLockdown() or Account.GetGoldRestockOptions().goldAutoTraining == false then return end
	local trainerType = C_Trainer and C_Trainer.GetTrainerType and C_Trainer.GetTrainerType()
	local pet = Enum and Enum.TrainerType and Enum.TrainerType.Pet
	local legacyPet = IsPetTrainer and IsPetTrainer()
	if pet and Public(trainerType, "number") and trainerType == pet
		or Public(legacyPet, "boolean") and legacyPet then return end
	local filter = GetTrainerServiceTypeFilter and GetTrainerServiceTypeFilter("available")
	if Public(filter, "boolean") and not filter or Public(filter, "number") and filter == 0 then return end
	local wallet, count = GetMoney(), GetNumTrainerServices()
	local now = GetServerTime and GetServerTime() or time and time()
	if not (Whole(wallet) and Whole(count) and Whole(now)) then return end
	local step = GetTrainerServiceStepIndex and GetTrainerServiceStepIndex()
	if count == 0 and not sawServices and not (Whole(step) and step > 0) then return end
	sawServices = true
	local costs, learned = {}, {}
	local secondProfession = GetProfessions and select(2, GetProfessions())
	local noProfessionSlot = Whole(secondProfession) and secondProfession > 0
	for index = 1, count do ReadService(index, costs, learned, noProfessionSlot) end
	if Whole(step) and step > count then ReadService(step, costs, learned, noProfessionSlot) end
	Account.SetTrainerGoldQuote(trainer, costs, learned, wallet, now)
end

local function Schedule()
	if not trainer or queued then return end
	queued = true
	if C_Timer and C_Timer.After then C_Timer.After(0, Scan) else Scan() end
end

Flux.Events.Register("TRAINER_SHOW", function()
	trainer, sawServices = TrainerKey(), nil
	Schedule()
end)
Flux.Events.Register("TRAINER_UPDATE", Schedule)
Flux.Events.Register("PLAYER_MONEY", Schedule)
Flux.Events.Register("TRAINER_CLOSED", function()
	if queued then Scan() end
	trainer, sawServices = nil, nil
end)
