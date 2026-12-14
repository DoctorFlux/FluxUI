local _, ns = ...
local Flux = ns.Flux
local Inv, Costs = Flux.Inventory, Flux.AcquisitionCosts
local listener = "FluxWarbandCostTransfer"
local openedGeneration, pending

local function Integer(value)
	return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
		and value > -math.huge and value < math.huge and value % 1 == 0
end

local function Region(bag)
	if not Integer(bag) then return end
	local containers = Inv.Containers
	if containers.IsCarriedBag(bag) then return "bags" end
	if containers.IsWarbandBankContainer(bag) then return "warband" end
end

local function Slot(snapshot, bag, slot)
	local slots = snapshot and snapshot.byBag and snapshot.byBag[bag]
	return slots and slots[slot]
end

local function ReadCount(snapshot, itemID, identity)
	if not snapshot or not snapshot.byBag or not snapshot.counts then return end
	local total, matched = 0, 0
	for _, slots in pairs(snapshot.byBag) do
		for _, row in pairs(slots) do
			if not Integer(row.itemID) then return end
			if row.itemID == itemID then
				local variant = Costs.GetIdentity(row.link)
				if not variant or not Integer(row.count) or row.count <= 0 then return end
				total = total + row.count
				if identity == variant then matched = matched + row.count end
			end
		end
	end
	local indexed = snapshot.counts[itemID]
	if issecretvalue and issecretvalue(indexed) then return end
	if indexed == nil then indexed = 0 end
	if Integer(indexed) and total == indexed then return matched end
end

local function ReadCounts(snapshot)
	if not snapshot or not snapshot.byBag or not snapshot.counts then return end
	local totals, variants = {}, {}
	for _, slots in pairs(snapshot.byBag) do
		for _, row in pairs(slots) do
			local variant = Costs.GetIdentity(row.link)
			if not Integer(row.itemID) or not variant or not Integer(row.count) or row.count <= 0 then return end
			totals[row.itemID] = (totals[row.itemID] or 0) + row.count
			variants[variant] = (variants[variant] or 0) + row.count
		end
	end
	for id, indexed in pairs(snapshot.counts) do
		if not Integer(id) or not Integer(indexed) or indexed ~= (totals[id] or 0) then return end
	end
	for id in pairs(totals) do
		if snapshot.counts[id] == nil then return end
	end
	return variants
end

local function CursorIs(expected)
	local cursor = GetCursorInfo()
	return not (issecretvalue and issecretvalue(cursor)) and cursor == expected
end

local function Clear()
	if pending then Inv.Unregister(listener) end
	pending = nil
end

local function CanObserve(closing)
	return openedGeneration and (closing or Inv.IsBankLive()) and Inv.IsReliable()
		and not (InCombatLockdown and InCombatLockdown())
end

local function RecordMove(move, identity, quantity)
	local id = Costs.NewTransactionID()
	if id then
		Costs.RecordWarbandMove({id = id, actor = move.actor, identity = identity,
			at = GetServerTime and GetServerTime() or time(), quantity = quantity, confirmed = true,
			direction = move.source == "warband" and "withdraw" or "deposit"})
	end
end

local function SettleBulk(move, source, destination)
	local left, arrived = ReadCounts(source), ReadCounts(destination)
	if not left or not arrived then Clear(); return end
	local matched = {}
	for identity, before in pairs(move.beforeSource) do
		local quantity = before - (left[identity] or 0)
		if quantity > 0 and quantity == (arrived[identity] or 0) - (move.beforeDestination[identity] or 0) then
			matched[#matched + 1] = identity
		end
	end
	table.sort(matched)
	Clear()
	for _, identity in ipairs(matched) do
		RecordMove(move, identity, move.beforeSource[identity] - (left[identity] or 0))
	end
end

local function Settle(finishBulk, closing)
	local move = pending
	if not move then return end
	if not CanObserve(closing) or (not move.bulk and GetTime() > move.expires) or Inv.GetSource() ~= move.provider
		or Costs.GetCurrentOwner() ~= move.actor then Clear(); return end
	if move.dragging or not CursorIs(nil) then return end
	local source, destination = Inv.snapshots[move.source], Inv.snapshots[move.destination]
	if source.generation <= move.sourceGeneration or destination.generation <= move.destinationGeneration then return end
	if move.bulk then
		if finishBulk == true then SettleBulk(move, source, destination) end
		return
	end
	local left = ReadCount(source, move.itemID, move.identity)
	local arrived = ReadCount(destination, move.itemID, move.identity)
	if left == nil or arrived == nil then Clear(); return end
	local quantity = move.beforeSource - left
	if quantity < 1 or quantity > move.limit or arrived - move.beforeDestination ~= quantity then return end
	local sourceSlot = Slot(source, move.bag, move.slot)
	local sourceRemainder = 0
	if sourceSlot then
		local remainingIdentity = Costs.GetIdentity(sourceSlot.link)
		if not remainingIdentity or not Integer(sourceSlot.count) or sourceSlot.count < 1 then return end
		if remainingIdentity == move.identity then sourceRemainder = sourceSlot.count end
	end
	if move.beforeSlot - sourceRemainder ~= quantity then return end
	if move.targetBag then
		local target = Slot(destination, move.targetBag, move.targetSlot)
		if not target or Costs.GetIdentity(target.link) ~= move.identity or not Integer(target.count)
			or target.count - move.beforeTarget ~= quantity then return end
	end
	Clear()
	RecordMove(move, move.identity, quantity)
end

local function CanBegin()
	if pending then Settle(true) end
	if pending then Clear(); return end
	if not CanObserve() then return end
	local warband = Inv.snapshots.warband
	return warband and warband.generation > openedGeneration and next(warband.byBag or {}) ~= nil
end

local function Watch(move)
	pending = move
	Inv.Register(listener, Settle, {tier = "light", regions = {"bags", "warband"}})
	Flux.Timer.After(2, function() if pending == move then Clear() end end)
end

local function Begin(region, bag, slot, amount, dragging)
	if not region or not Integer(slot) or slot < 1 or not CanBegin() then return end
	local other = region == "warband" and "bags" or "warband"
	local source, destination = Inv.snapshots[region], Inv.snapshots[other]
	local item = Slot(source, bag, slot)
	local identity = item and Costs.GetIdentity(item.link)
	if not identity or not Integer(item.itemID) or not Integer(item.count) or item.count < 1 then return end
	if amount ~= nil and (not Integer(amount) or amount < 1 or amount > item.count) then return end
	local actor = Costs.GetCurrentOwner()
	local from = ReadCount(source, item.itemID, identity)
	local to = ReadCount(destination, item.itemID, identity)
	if not actor or from == nil or to == nil then return end
	local move = {source = region, destination = other, actor = actor, provider = Inv.GetSource(),
		bag = bag, slot = slot, itemID = item.itemID, identity = identity, limit = amount or item.count,
		beforeSlot = item.count, beforeSource = from, beforeDestination = to,
		sourceGeneration = source.generation, destinationGeneration = destination.generation,
		dragging = dragging, expires = GetTime() + 2}
	if dragging then pending = move else Watch(move) end
end

local function OnBulkDeposit(bankType)
	if not Integer(bankType) or bankType ~= (Enum and Enum.BankType and Enum.BankType.Account)
		or not CursorIs(nil) or not CanBegin() then return end
	local source, destination = Inv.snapshots.bags, Inv.snapshots.warband
	local actor = Costs.GetCurrentOwner()
	local from, to = ReadCounts(source), ReadCounts(destination)
	if not actor or not from or not next(from) or not to then return end
	local move = {bulk = true, source = "bags", destination = "warband", actor = actor, provider = Inv.GetSource(),
		sourceGeneration = source.generation, destinationGeneration = destination.generation,
		beforeSource = from, beforeDestination = to}
	pending = move
	-- Bags and individual bank tabs can publish at different times for one click.
	Flux.Timer.After(2, function()
		if pending ~= move then return end
		Settle(true)
		if pending == move then Clear() end
	end)
end

local function OnPickup(bag, slot)
	if not CanObserve() then return end
	local region = Region(bag)
	if pending and pending.dragging then
		local move = pending
		if GetTime() > move.expires or region ~= move.destination or not CursorIs(nil) or not Integer(slot) or slot < 1 then
			Clear()
			return
		end
		local destination = Inv.snapshots[region]
		if destination.generation ~= move.destinationGeneration then Clear(); return end
		local target = Slot(destination, bag, slot)
		if target and (Costs.GetIdentity(target.link) ~= move.identity or not Integer(target.count)) then
			Clear()
			return
		end
		move.targetBag, move.targetSlot, move.beforeTarget = bag, slot, target and target.count or 0
		move.dragging, move.expires = nil, GetTime() + 2
		Watch(move)
	elseif CursorIs("item") then
		Begin(region, bag, slot, nil, true)
	end
end

Flux.AfterLogin(function()
	if not Inv.HasWarband() or not C_Container or not hooksecurefunc then return end
	Inv.RegisterBankStateListener(listener, function(open)
		if open and Inv.IsBankLive() then
			if not openedGeneration then
				openedGeneration = Inv.snapshots.warband.generation
			end
		elseif openedGeneration then
			-- The bank provider retains its last snapshot when access ends.
			-- Finish only movements whose observations already match.
			Settle(true, true)
			Clear()
			openedGeneration = nil
		end
	end)
	if C_Bank and C_Bank.AutoDepositItemsIntoBank then
		hooksecurefunc(C_Bank, "AutoDepositItemsIntoBank", OnBulkDeposit)
	end
	if C_Container.UseContainerItem then
		hooksecurefunc(C_Container, "UseContainerItem", function(bag, slot, _, bankType)
			if not CanObserve() or not CursorIs(nil) then return end
			if issecretvalue and issecretvalue(bankType) then return end
			local region = Region(bag)
			local accountBank = Enum and Enum.BankType and Enum.BankType.Account
			if region == "bags" and type(bankType) == "number" and bankType ~= accountBank then return end
			Begin(region, bag, slot)
		end)
	end
	if C_Container.PickupContainerItem then hooksecurefunc(C_Container, "PickupContainerItem", OnPickup) end
	if C_Container.SplitContainerItem then
		hooksecurefunc(C_Container, "SplitContainerItem", function(bag, slot, count)
			if CanObserve() and CursorIs("item") and Integer(count) and count > 0 then
				Begin(Region(bag), bag, slot, count, true)
			end
		end)
	end
end)
