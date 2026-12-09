-- Combat.lua â€” lockdown queue. Flush on PLAYER_REGEN_ENABLED.
-- Named Defer keys replace. RegenDefer is a list (mount/teleport/ammo) drained
-- next frame so icon scans do not pile onto the same-tick Relayout/Flush.
local addonName, ns = ...
local Flux = ns.Flux

local Combat = {}
Flux.Combat = Combat
Flux.Engine = Flux.Engine or {}
Flux.Engine.Combat = Combat

local pending = {}
local pendingOrder = {}

local lightQ = {}
local heavyQ = {}
local drainArmed = false
local flushing = false
local earlyRegenWake
local timingObserver,timingToken
local function Clock()
	if type(debugprofilestop)~="function" then return end
	local ok,value=pcall(debugprofilestop)
	if not ok then return end
	if not (issecretvalue and issecretvalue(value)) and type(value)=="number"
		and value==value and value>=0 and value<math.huge then return value end
end
function Combat.ObserveTiming(fn)
	if type(fn)~="function" then return nil,"timing observer must be a function" end
	if timingObserver then return nil,"timing observer already registered" end
	local token={};timingObserver,timingToken=fn,token
	return function()if timingToken==token then timingObserver,timingToken=nil,nil end end
end
local function RunOwned(key,fn)
	local observer,token,began=timingObserver
	if observer then token,began=timingToken,Clock() end
	local ok,result=Flux.Safecall(fn)
	if began and observer==timingObserver and token==timingToken then
		local ended=Clock()
		if ended and ended>=began then
			local observed,err=pcall(observer,key,fn,ended-began,ok==false)
			if not observed then
				if observer==timingObserver and token==timingToken then timingObserver,timingToken=nil,nil end
				local geh=geterrorhandler;if geh then geh()(tostring(err)) end
			end
		end
	end
	return ok,result
end

function Combat.InLockdown()
	return InCombatLockdown and InCombatLockdown() and true or false
end

local function After0(fn)
	if Flux.Timer and Flux.Timer.After then
		Flux.Timer.After(0, fn)
	elseif C_Timer and C_Timer.After then
		C_Timer.After(0, fn)
	else
		fn()
	end
end

local activeLight, activeHeavy
local lightIndex, heavyIndex = 1, 1
local REGEN_MAX_PER_FRAME = 16

local function DrainRegenQueues()
	drainArmed = false
	if Combat.InLockdown() then return end
	if not activeLight then
		activeLight, activeHeavy = lightQ, heavyQ
		lightQ, heavyQ = {}, {}
		lightIndex, heavyIndex = 1, 1
	end
	local function run()
		local count = 0
		while count < REGEN_MAX_PER_FRAME and not Combat.InLockdown() do
			local fn,key
			if lightIndex <= #activeLight then
				key="regen.light"
				fn = activeLight[lightIndex]; activeLight[lightIndex] = false; lightIndex = lightIndex + 1
			elseif heavyIndex <= #activeHeavy then
				key="regen.heavy"
				fn = activeHeavy[heavyIndex]; activeHeavy[heavyIndex] = false; heavyIndex = heavyIndex + 1
			else break end
			count = count + 1
			RunOwned(key,fn)
		end
	end
	local Regen = Flux.Perf and Flux.Perf.Regen
	if Regen and Regen.Time then Regen.Time("regen.deferDrain", run) else run() end
	if lightIndex > #activeLight and heavyIndex > #activeHeavy then
		activeLight, activeHeavy = nil, nil
	end
	if not Combat.InLockdown() then Combat.ScheduleRegenQueues() end
end

function Combat.ScheduleRegenQueues()
	if drainArmed then
		return
	end
	if not activeLight and #lightQ == 0 and #heavyQ == 0 then
		return
	end
	drainArmed = true
	After0(DrainRegenQueues)
end

--- Queue work off the regen tick. Same-key Defer cannot hold multiple fns.
-- heavy=true increments FluxNCRegenDeferHeavy (mount icon scans).
function Combat.RegenDefer(fn, heavy)
	if type(fn) ~= "function" then
		return
	end
	if heavy then
		_G.FluxNCRegenDeferHeavy = (_G.FluxNCRegenDeferHeavy or 0) + 1
		heavyQ[#heavyQ + 1] = fn
	else
		_G.FluxNCRegenDeferLight = (_G.FluxNCRegenDeferLight or 0) + 1
		lightQ[#lightQ + 1] = fn
	end
	if not Combat.InLockdown() then
		Combat.ScheduleRegenQueues()
	end
end

_G.FluxCombatRegenDeferQueue = function(fn)
	Combat.RegenDefer(fn, false)
end

_G.FluxRegenDeferHeavyQueue = function(fn)
	Combat.RegenDefer(fn, true)
end

--- Defer a named job until regen. Same key replaces the previous fn.
function Combat.Defer(key, fn)
	if type(fn) ~= "function" then
		return
	end
	key = key or tostring(fn)
	if not pending[key] then
		pendingOrder[#pendingOrder + 1] = key
		if Flux.Startup and Combat.InLockdown() then Flux.Startup.Count("combat_operations_deferred") end
	end
	pending[key] = fn
	if not Combat.InLockdown() then
		Combat.Flush()
	end
end

function Combat.Flush()
	if Combat.InLockdown() or flushing then
		return false
	end
	earlyRegenWake = nil
	if #pendingOrder == 0 then
		if Flux.Startup then Flux.Startup.CheckLayout() end
		return true
	end
	local Regen = Flux.Perf and Flux.Perf.Regen
	local order = pendingOrder
	local map = pending
	pending = {}
	pendingOrder = {}
	flushing = true
	local keysRan = {}
	for i = 1, #order do
		-- A callback can synchronously enter lockdown. Retain all unexecuted
		-- jobs; a newer same-key request remains authoritative.
		if Combat.InLockdown() then
			for j = i, #order do
				local key = order[j]
				if not pending[key] and map[key] then
					pendingOrder[#pendingOrder + 1] = key
					pending[key] = map[key]
				end
			end
			break
		end
		local key = order[i]
		-- An earlier callback can replace a later key in this detached batch.
		-- Keep the newer request for the next frame; never run its stale copy
		-- first and rebuild/configure the same structure twice.
		local fn = not pending[key] and map[key]
		if fn then
			keysRan[#keysRan + 1] = key
			if Regen and Regen.Time then
				Regen.Time("flush." .. key, function()
					RunOwned(key,fn)
				end)
			else
				RunOwned(key,fn)
			end
		end
	end
	flushing = false
	if Regen and Regen.NoteFlushKeys then
		Regen.NoteFlushKeys(keysRan)
	end
	-- Requests made by a running callback are drained on a new frame, not a
	-- recursive stack. Recheck lockdown when that frame arrives.
	if #pendingOrder > 0 and not Combat.InLockdown() then After0(Combat.Flush) end
	if Flux.Startup then Flux.Startup.CheckLayout() end
	return true
end

function Combat.HasPending()
	return #pendingOrder > 0
end

function Combat.PendingCount()
	return #pendingOrder
end

local function RetryEarlyRegen()
	if earlyRegenWake then return end
	local function wake()
		if earlyRegenWake ~= wake then return end
		earlyRegenWake = nil
		Combat.Flush()
		Combat.ScheduleRegenQueues()
	end
	earlyRegenWake = wake
	After0(wake)
end

-- File-scope frame.
local regen = CreateFrame("Frame")
regen:RegisterEvent("PLAYER_REGEN_ENABLED")
regen:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_REGEN_ENABLED" then
		local Regen = Flux.Perf and Flux.Perf.Regen
		if Regen and Regen.OnRegen then
			Regen.OnRegen()
		end
		-- Some clients can deliver regen before the protected-state flag clears.
		-- Retry once for work queued before or by later listeners on this edge.
		if not Combat.Flush() then RetryEarlyRegen() end
		Combat.ScheduleRegenQueues()
	end
end)
