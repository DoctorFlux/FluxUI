-- Scheduler.lua — shared tiered refresh bus.
-- Tiers are orthogonal: a modifier/layout edge must not escalate into eval or inventory.
-- Coalesce to the next frame. One flush per tier per frame.
-- Combat defers structural work.
--
-- Order: layout → display → eval → structural → inventory.
-- layout    = secure paging / CHILDUPDATE only
-- display   = fingerprint-gated icon / usable / badge paint (never Binding Apply)
-- eval      = TranslateMacro / occupancy apply / Binding plan
-- Display never escalates into eval: requesting display does not request eval.
--
-- Eval (and display) requested while layout is paging is DEFERRED, never dropped:
-- the flush runs those buckets immediately after layout in the same frame.
-- Dropping eval is what forced every module to grow a private 50ms OnUpdate
-- settle driver to repaint what the scheduler had thrown away (form-change hitch).
-- No settle re-pass.
local addonName, ns = ...
local Flux = ns.Flux

local Scheduler = {}
Flux.Scheduler = Scheduler
Flux.Engine = Flux.Engine or {}
Flux.Engine.Scheduler = Scheduler

local type = type
local callbackOrigins = setmetatable({}, { __mode = "k" })
local function RememberOrigin(fn)
	if issecretvalue and issecretvalue(fn) then return end
	if callbackOrigins[fn] ~= nil then return end
	callbackOrigins[fn] = false
	if type(debugstack) ~= "function" then return end
	local ok, stack = pcall(debugstack, 2, 5, 0)
	if not ok or (issecretvalue and issecretvalue(stack)) or type(stack) ~= "string" then return end
	for line in stack:gmatch("[^\r\n]+") do
		local path = line:gsub("\\", "/")
		if path:match(":%d+") and not path:find("Core/Engine/Scheduler.lua", 1, true) then
			callbackOrigins[fn] = line:sub(1, 220); return
		end
	end
end
function Scheduler.GetCallbackOrigin(fn)
	if issecretvalue and issecretvalue(fn) then return end
	return callbackOrigins[fn] or nil
end

Scheduler.TIERS = {
	layout = 1,
	display = 2,
	eval = 3,
	structural = 4,
	inventory = 5,
}

local TIERS = Scheduler.TIERS
local ORDER = { "layout", "display", "eval", "structural", "inventory" }

local listeners = {
	layout = {},
	display = {},
	eval = {},
	structural = {},
	inventory = {},
}

local pending = {
	layout = nil,
	display = nil,
	eval = nil,
	structural = nil,
	inventory = nil,
}

local stats = {
	flushes = 0,
	tierFlushes = { layout = 0, display = 0, eval = 0, structural = 0, inventory = 0 },
	deferredEval = 0,
	deferredDisplay = 0,
	deferredStructural = 0,
	requests = { layout = 0, display = 0, eval = 0, structural = 0, inventory = 0 },
}

Scheduler.stats = stats

local flushScheduled = false
local flushing = false
local flushEpoch = 0
local pausedStructural
local paging = false
local INVENTORY_MAX_PER_FLUSH = 8
local profilestop = debugprofilestop
local timingObserver, timingToken

local function Clock()
	local value = profilestop and profilestop()
	if type(value) == "number" and not (issecretvalue and issecretvalue(value))
		and value == value and value ~= math.huge and value ~= -math.huge then return value end
end

function Scheduler.ObserveTiming(fn)
	if type(fn) ~= "function" then return nil, "timing observer must be a function" end
	if timingObserver then return nil, "timing observer already registered" end
	local token = {}
	timingObserver, timingToken = fn, token
	return function()
		if timingToken == token then timingObserver, timingToken = nil, nil end
	end
end

local function ObserveStop(observer, token, began, key, fn, ok, tokens)
	if began and observer == timingObserver and token == timingToken then
		local ended = Clock()
		if ended and ended >= began then
			local observed, err = pcall(observer, key, fn, ended - began, ok == false, tokens)
			if not observed then
				if timingObserver == observer and timingToken == token then timingObserver, timingToken = nil, nil end
				local geh = geterrorhandler
				if geh then geh()(tostring(err)) end
			end
		end
	end
end

local emptyCallbacks = {}
local function NewBucket()
	return { tokens = {}, fns = emptyCallbacks, reasons = {} }
end

local function ScheduleFlush()
	if flushScheduled then return end
	flushScheduled = true
	flushEpoch = flushEpoch + 1
	local epoch = flushEpoch
	Flux.Timer.After(0, function()
		-- A direct combat wake can consume a scheduled bucket before this
		-- callback runs. Its old timer must not drain the next batch as well.
		if flushScheduled and flushEpoch == epoch then Scheduler.Flush() end
	end)
end

local function Merge(tier, token, fn, reason)
	local bucket = pending[tier]
	if not bucket then
		bucket = NewBucket()
		pending[tier] = bucket
	end
	if token ~= nil then
		bucket.tokens[token] = true
	end
	if type(fn) == "function" then
		local fns = bucket.fns
		if fns == emptyCallbacks then
			bucket.fns = { fn }
		else
			fns[#fns + 1] = fn
		end
	end
	if reason then
		bucket.reasons[reason] = true
	end
end

function Scheduler.Register(tier, fn)
	if not TIERS[tier] or type(fn) ~= "function" then
		return
	end
	local list = listeners[tier]
	list[#list + 1] = fn
	RememberOrigin(fn)
end

function Scheduler.BeginPaging()
	paging = true
end

function Scheduler.EndPaging()
	paging = false
end

function Scheduler.IsPaging()
	return paging
end

--- Request work on a tier. token is a merge key (column, region, ...). fn runs at flush.
function Scheduler.Request(tier, token, fn, reason)
	if not TIERS[tier] then
		return
	end
	stats.requests[tier] = (stats.requests[tier] or 0) + 1

	if paging then
		if tier == "eval" then
			-- Keep it. Flush runs eval after layout (and display) in this frame.
			stats.deferredEval = stats.deferredEval + 1
		elseif tier == "display" then
			stats.deferredDisplay = stats.deferredDisplay + 1
		end
	end

	if tier == "layout" then
		paging = true
	end

	-- Retain every request in the shared bucket; a named combat callback must
	-- wake the bucket rather than replace the previous caller's closure.
	Merge(tier, token, fn, reason)
	if tier == "structural" and Flux.Combat and Flux.Combat.InLockdown() then
		stats.deferredStructural = stats.deferredStructural + 1
		Flux.Combat.Defer("scheduler.structural.flush", Scheduler.Flush)
		return
	end

	ScheduleFlush()
end

function Scheduler.HasPending(tier)
	if tier then return pending[tier] ~= nil or (tier == "structural" and pausedStructural ~= nil) end
	if pausedStructural then return true end
	for i = 1, #ORDER do
		if pending[ORDER[i]] then
			return true
		end
	end
	return false
end

local RunBucket
local function PauseStructural(bucket)
	if not (Flux.Combat and Flux.Combat.InLockdown()) then return false end
	-- Keep the detached older batch authoritative. New requests retain their
	-- own bucket and cannot overtake it through a differently keyed wake.
	pausedStructural = bucket
	Flux.Combat.Defer("scheduler.structural.flush", Scheduler.Flush)
	return true
end

RunBucket = function(tier, bucket)
	local structural = tier == "structural"
	stats.tierFlushes[tier] = (stats.tierFlushes[tier] or 0) + 1

	local fns = bucket.fns
	for i = bucket.nextFn or 1, #fns do
		if structural and PauseStructural(bucket) then return end
		local observer, token, began = timingObserver
		if observer then token, began = timingToken, Clock() end
		local fn = fns[i]
		local ok = Flux.Safecall(fn, bucket.tokens, bucket.reasons)
		if observer then ObserveStop(observer, token, began, tier .. ".callback", fn, ok, bucket.tokens) end
		if structural then bucket.nextFn = i + 1 end
	end

	local list = listeners[tier]
	for i = bucket.nextListener or 1, #list do
		if structural and PauseStructural(bucket) then return end
		local observer, token, began = timingObserver
		if observer then token, began = timingToken, Clock() end
		local fn = list[i]
		local ok = Flux.Safecall(fn, bucket.tokens, bucket.reasons)
		if observer then ObserveStop(observer, token, began, tier .. ".listener", fn, ok, bucket.tokens) end
		if structural then bucket.nextListener = i + 1 end
	end
end

local function RunInventory(bucket)
	if not bucket then return end
	stats.tierFlushes.inventory = stats.tierFlushes.inventory + 1
	local fns = bucket.fns
	local first = bucket.nextFn or 1
	local last = math.min(#fns, first + INVENTORY_MAX_PER_FLUSH - 1)
	for i = first, last do
		local fn = fns[i]
		-- Keep array shape for the cursor while releasing completed closures.
		fns[i] = false
		local observer, token, began = timingObserver
		if observer then token, began = timingToken, Clock() end
		local ok = Flux.Safecall(fn, bucket.tokens, bucket.reasons)
		if observer then ObserveStop(observer, token, began, "inventory.callback", fn, ok, bucket.tokens) end
	end
	bucket.nextFn = last + 1

	local list = listeners.inventory
	for i = 1, #list do
		local observer, token, began = timingObserver
		if observer then token, began = timingToken, Clock() end
		local fn = list[i]
		local ok = Flux.Safecall(fn, bucket.tokens, bucket.reasons)
		if observer then ObserveStop(observer, token, began, "inventory.listener", fn, ok, bucket.tokens) end
	end

	if bucket.nextFn <= #fns then
		-- A callback/listener may have queued fresh work while this bucket was
		-- detached. Append that work once, never overwrite it or copy old tails.
		local incoming = pending.inventory
		if incoming then
			for i = incoming.nextFn or 1, #incoming.fns do fns[#fns + 1] = incoming.fns[i] end
			for key in pairs(incoming.tokens) do bucket.tokens[key] = true end
			for key in pairs(incoming.reasons) do bucket.reasons[key] = true end
		end
		pending.inventory = bucket
		ScheduleFlush()
		return true
	end
	return false
end

function Scheduler.Flush()
	if flushing then return end
	flushing = true
	flushScheduled = false
	flushEpoch = flushEpoch + 1
	stats.flushes = stats.flushes + 1

	local layout = pending.layout
	pending.layout = nil
	if layout then
		RunBucket("layout", layout)
		paging = false
	end

	-- Display is icon/usable/badge paint. It must not become eval.
	local display = pending.display
	pending.display = nil
	if display then RunBucket("display", display) end

	-- Layout may dirty hosts as it runs; those land in pending.eval and are
	-- picked up here, so one form change is one layout plus one paint.
	local eval = pending.eval
	pending.eval = nil
	if eval then RunBucket("eval", eval) end

	local structural = pausedStructural or pending.structural
	if structural then
		if Flux.Combat and Flux.Combat.InLockdown() then
			stats.deferredStructural = stats.deferredStructural + 1
			Flux.Combat.Defer("scheduler.structural.flush", Scheduler.Flush)
		else
			if structural == pausedStructural then pausedStructural = nil
			else pending.structural = nil end
			RunBucket("structural", structural)
		end
	end

	local inventory = pending.inventory
	pending.inventory = nil
	if inventory then
		RunInventory(inventory)
	end
	flushing = false
	if pending.structural and not pausedStructural then
		if Flux.Combat and Flux.Combat.InLockdown() then
			Flux.Combat.Defer("scheduler.structural.flush", Scheduler.Flush)
		else ScheduleFlush() end
	end
end

function Scheduler.Stats()
	return stats
end
