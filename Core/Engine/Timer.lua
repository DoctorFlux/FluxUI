-- Timer.lua — After / ticker. Never assign into _G.C_Timer.
local addonName, ns = ...
local Flux = ns.Flux

local Timer = {}
Flux.Timer = Timer
Flux.Engine = Flux.Engine or {}
Flux.Engine.Timer = Timer

local type = type
local tonumber = tonumber
local tinsert = table.insert
local tremove = table.remove
local pcall = pcall
local geterrorhandler = geterrorhandler

local _After = C_Timer and C_Timer.After
Timer.HasNativeAfter = type(_After) == "function"
local _NewTicker = C_Timer and C_Timer.NewTicker
-- Captured capability, unaffected by later legacy compatibility globals.
-- Frame observers retain their error/retry semantics when only a polyfill
-- (which reschedules after the callback) is available.
Timer.HasNativeTicker = type(_NewTicker) == "function"

-- Local polyfill only when C_Timer is missing. Self-disarming; never touches _G.C_Timer.
local waits = {}
local waitFrame
if not _After or not _NewTicker then
	waitFrame = CreateFrame("Frame")
	waitFrame:Hide()
	waitFrame:SetScript("OnUpdate", function(self, elapsed)
		-- A callback can enqueue another wait. Its clock starts on the next update.
		local remaining = #waits
		local i = 1
		while i <= remaining do
			local w = waits[i]
			w[1] = w[1] - elapsed
			if w[1] <= 0 then
				tremove(waits, i)
				remaining = remaining - 1
				local fn = w[2]
				if fn then
					local ok, err = pcall(fn)
					if not ok then
						local geh = geterrorhandler
						if geh then
							geh()(tostring(err))
						end
					end
				end
			else
				i = i + 1
			end
		end
		if #waits == 0 then
			self:Hide()
		end
	end)
end

local function PolyAfter(duration, callback)
	if type(callback) ~= "function" then
		return
	end
	local d = tonumber(duration) or 0
	if d < 0 then
		d = 0
	end
	tinsert(waits, { d, callback })
	waitFrame:Show()
end

local function PolyNewTicker(duration, callback, iterations)
	if type(callback) ~= "function" then
		return { Cancel = function() end }
	end
	local d = tonumber(duration) or 0
	if d <= 0 then
		d = 0.01
	end
	local remaining = iterations
	local cancelled = false
	local handle = {}
	local function tick()
		if cancelled then
			return
		end
		callback()
		if remaining then
			remaining = remaining - 1
			if remaining <= 0 then
				cancelled = true
				return
			end
		end
		PolyAfter(d, tick)
	end
	function handle.Cancel()
		cancelled = true
	end
	PolyAfter(d, tick)
	return handle
end

if not _After then
	_After = PolyAfter
end
if not _NewTicker then
	_NewTicker = PolyNewTicker
end

function Timer.After(duration, callback)
	if type(callback) ~= "function" then
		return
	end
	local startup = Flux.Startup
	if startup and startup.IsRecording() then
		return _After(duration, function()
			startup.Count("managed_timer_callbacks")
			callback()
		end)
	end
	return _After(duration, callback)
end

function Timer.NewTicker(duration, callback, iterations)
	if type(callback) ~= "function" then
		return { Cancel = function() end }
	end
	return _NewTicker(duration, callback, iterations)
end

function Timer.Defer(callback)
	return Timer.After(0, callback)
end

function Timer.HasPendingPolyfill()
	return #waits > 0 and waitFrame:IsShown()
end
