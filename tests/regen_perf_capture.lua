-- Use the production capture with explicitly ordered next-frame callbacks.
local timers, now = {}, 0
local flux = { AfterLoad = function() end, Timer = { After = function(_, fn) timers[#timers + 1] = fn end } }
local env = setmetatable({ debugprofilestop = function() return now end }, { __index = _G })
local path = os.getenv("FLUX_REGEN_PERF_SOURCE") or "Core/Engine/Perf.lua"
assert(loadfile(path, "t", env))("_FluxUI", { Flux = flux })
local regen = flux.Perf.Regen
local function runNext()
    table.remove(timers, 1)()
end
local function sample(name)
    regen.Time(name, function() now = now + 1 end)
end

regen.OnRegen()
regen.OnRegen()
local report = regen.Last()
runNext()
sample("tick")
assert(report.tick.tick and report.tick.tick.ms == 1 and report.tickWall == nil, "superseded first timer leaves the new event bucket alone")
runNext()
sample("nextFrame")
runNext()
assert(not regen.Active() and report.after0.nextFrame.ms == 1 and report.after0Wall == 1, "current timers retain both measurement phases")

regen.OnRegen()
runNext()
local staleSample = regen.Begin("old")
regen.Time("reentrant", function()
    regen.Reset()
    regen.OnRegen()
    sample("current")
end)
report = regen.Last()
staleSample()
runNext()
assert(regen.Active() and report.after0Wall == nil, "superseded closing timer leaves the newer report active")
assert(report.tick.current.ms == 1 and report.tick.old == nil and report.tick.reentrant == nil, "old callbacks cannot write into a replacement capture")
runNext()
runNext()
assert(not regen.Active() and report.after0Wall == 0, "replacement capture closes on its own boundary")
print("Combat exit timing ownership: 5 checks passed")
