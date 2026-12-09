-- Exercise optional wall timing against the production border callback.
-- Run from the canonical FluxUI root, optionally passing a staged source path.
local function read(path)
    local file = assert(io.open(path, 'rb'))
    local data = file:read('*a')
    file:close()
    return data
end

local prefix = assert(read('tests/border_junctions.lua'):match('^(.-)local J=fixture%(%)'))
if arg[1] then
    local replaced
    prefix, replaced = prefix:gsub('read%("Core/BorderJunctions.lua"%)',
        function() return 'read(' .. string.format('%q', arg[1]) .. ')' end)
    assert(replaced == 1)
end
local compile = load
if _VERSION == 'Lua 5.1' then
    table.unpack = table.unpack or unpack
    local stockLoadString, stockSetfenv = loadstring, setfenv
    compile = function(source, name, _, env)
        local func, reason = stockLoadString(source, name)
        if func and env then stockSetfenv(func, env) end
        return func, reason
    end
end
local fixtureEnv = setmetatable({load=compile}, {__index=_G})
local makeFixture = assert(compile(prefix .. '\nreturn fixture', '@strict-border-timing-fixture',
    't', fixtureEnv))()

local checks = 0
local function check(condition, message)
    checks = checks + 1
    assert(condition, message)
end

local function scene(style)
    local j, new, piece, flush, objects, lock, choose, _, e = makeFixture()
    choose(style or 1, 'class')
    local clock = {profile=1e9, seconds=100, reads=0}
    local function step()
        clock.profile = clock.profile + 1
        clock.reads = clock.reads + 1
        return clock.profile
    end
    e.debugprofilestop = step
    e.GetTime = function() return clock.seconds end
    local root = new(e.UIParent)
    local h = piece(root, 'Top', {0,-9,100,17})
    piece(root, 'Left', {41,-40,16,80})
    flush()
    check(clock.reads == 0, 'default scene took no profile timestamps')
    check(j.stats.operations == 1 and h.alpha == 0, 'actual clipped layout ready')
    return {
        j=j, h=h, e=e, clock=clock, step=step, flush=flush, lock=lock, objects=objects,
        original=j.Flush,
        resize=function()
            h.rect[3]=h.rect[3]+1
            j:Invalidate(nil,h)
        end,
    }
end

local function begin(s)
    local token = assert(s.j:StartResizeTiming(8))
    check(s.j.Flush ~= s.original, 'an explicit lease installed the callback boundary')
    return token
end

local function expect(s, token, wantGroups, wantPasses, wantMeasured, wantTotal, wantPeak, message, stop)
    local groups, passes, measured, total, peak, coverage = s.j:TakeResizeTiming(token, stop)
    check(groups == wantGroups and passes == wantPasses and measured == wantMeasured,
        message .. ' groups/passes/measured were ' .. tostring(groups) .. '/' .. tostring(passes)
        .. '/' .. tostring(measured))
    check(total == wantTotal and peak == wantPeak,
        message .. ' total and peak were ' .. tostring(total) .. '/' .. tostring(peak))
    if not stop then check(coverage == true, message .. ' coverage stayed active') end
end

for _,style in ipairs({1,2}) do
    local s=scene(style)
    local token=begin(s)
    s.j:Flush()
    s.resize()
    s.flush()
    s.j:Invalidate(nil,s.h)
    s.flush()
    expect(s,token,2,2,2,2,1,'real reflow plus unchanged consumed preflight')
    expect(s,token,0,0,0,0,0,'drain clears the prior interval')
    s.resize()
    s.j:CommitLayout()
    s.flush()
    expect(s,token,1,1,1,1,1,'direct commit consumes its queued scheduler counterpart',true)
    check(s.j.Flush == s.original, 'stop restored the exact original method')
    local reads=s.clock.reads
    s.resize()
    s.flush()
    check(s.clock.reads == reads, 'stop restores zero clocks for a genuine resize')
end

do
    local s=scene()
    local token=begin(s)
    s.lock(true)
    s.resize()
    s.j:Flush()
    expect(s,token,0,0,0,0,0,'combat guard reports no consumed pass')
    s.lock(false)
    for _,object in ipairs(s.objects) do
        if object.OnEvent then object:OnEvent('PLAYER_REGEN_ENABLED') end
    end
    s.flush()
    expect(s,token,1,1,1,1,1,'combat exit preserves original scheduled reflow')
    local timers={}
    s.e.C_Timer={After=function(delay,call)timers[#timers+1]={delay=delay,call=call}end}
    s.resize()
    s.flush()
    s.resize()
    s.flush()
    expect(s,token,1,1,1,1,1,'throttle wake reports only work it consumed')
    check(#timers==1 and timers[1].delay>0, 'existing delayed wake preserved')
    s.clock.seconds=s.clock.seconds+.06
    timers[1].call()
    expect(s,token,1,1,1,1,1,'delayed native wake is measured on its execution',true)
end

do
    local s=scene()
    local token=begin(s)
    local private=setmetatable({}, {
        __lt=function()error('private clock compared',0)end,
        __le=function()error('private clock compared',0)end,
        __sub=function()error('private clock read',0)end,
        __tostring=function()error('private clock formatted',0)end,
    })
    s.e.issecretvalue=function(value)return rawequal(value,private)end
    s.e.type=function(value)if rawequal(value,private)then return 'number' end;return type(value) end
    local invalidClocks = {
        function() return private end,
        function() error(private,0) end,
        function() return 0/0 end,
        function() return math.huge end,
        function() return -1 end,
        function() return nil end,
        (function() local called=false;return function()
            if not called then called=true;return s.clock.profile+2 end
            return s.clock.profile+1
        end end)(),
    }
    for i,invalid in ipairs(invalidClocks) do
        s.e.debugprofilestop=invalid
        s.resize()
        local before=s.j.stats.passes
        check(pcall(s.flush) and s.j.stats.passes==before+1,
            'invalid timing did not interrupt native layout #'..i)
        s.e.debugprofilestop=s.step
        expect(s,token,1,1,0,0,0,'invalid clock creates an explicit missing span #'..i)
    end
    s.resize()
    s.flush()
    expect(s,token,1,1,1,1,1,'valid time recovers after invalid spans',true)
end

do
    local s=scene()
    local token=begin(s)
    local methods=getmetatable(s.h).__index
    local setUV,rawError=methods.SetTexCoord,{}
    methods.SetTexCoord=function(field,...)
        if field._junctionOwnerOp then error(rawError,0) end
        return setUV(field,...)
    end
    s.resize()
    local success,failure=pcall(s.flush)
    methods.SetTexCoord=setUV
    check(not success and rawequal(failure,rawError),'real draw failure preserves exact error identity')
    check(s.h.alpha==1, 'native renderer retained its rollback semantics')
    local groups, passes=s.j:TakeResizeTiming(token)
    check(groups==1 and passes==1, 'native error retains attribution to its consumed attempt')
    s.j:Invalidate(true)
    s.flush()
    expect(s,token,1,1,1,1,1,'render and timing recover after transactional rollback',true)
end

do
    local s=scene()
    local token=begin(s)
    local armed=true
    local refresh=s.j._RefreshObserverLinks
    s.j._RefreshObserverLinks=function()
        if armed then
            armed=false
            s.j:Invalidate(nil,s.h)
            s.j:Flush()
        end
        return refresh()
    end
    s.resize()
    s.flush()
    s.j._RefreshObserverLinks=refresh
    expect(s,token,1,2,1,1,1,'nested consumed preflight adds pass count without double wall accounting',true)
end

do
    local s=scene()
    local first=begin(s)
    local second
    local refresh=s.j._RefreshObserverLinks
    s.j._RefreshObserverLinks=function()
        if not second then
            s.j:TakeResizeTiming(first,true)
            second=begin(s)
        end
        return refresh()
    end
    s.resize()
    s.flush()
    s.j._RefreshObserverLinks=refresh
    expect(s,second,0,0,0,0,0,'first lease tail cannot land in a replacement')
    s.j:TakeResizeTiming(first,true)
    check(s.j.Flush~=s.original,'stale lease cannot release the active replacement')
    s.resize()
    s.flush()
    expect(s,second,1,1,1,1,1,'replacement owns the next actual layout',true)
end

do
    local s=scene()
    local token=begin(s)
    s.clock.seconds=s.clock.seconds+11
    s.clock.profile=s.clock.profile+11000
    s.resize()
    s.flush()
    local groups, passes, measured, total, peak, coverage=s.j:TakeResizeTiming(token)
    check(coverage~=true and (passes==nil or passes==0) and s.j.Flush==s.original,
        'expired lease leaves renderer enabled and restores exact baseline callback')
end

-- Additional opt-in ownership and deadline boundary checks.
do
    local s=scene()
    local inner, insideClock
    s.e.debugprofilestop=function()
        if not insideClock then
            insideClock=true
            inner=s.j:StartResizeTiming(8)
        end
        return s.step()
    end
    local outer=s.j:StartResizeTiming(8)
    s.e.debugprofilestop=s.step
    check(inner and not outer,'reentrant opening clock cannot overwrite a successful inner lease')
    s.resize()
    s.flush()
    expect(s,inner,1,1,1,1,1,'inner clock owner retains its measurement',true)
    check(s.j.Flush==s.original,'inner owner can restore the original entry point')
end

do
    local s=scene()
    local token=begin(s)
    s.clock.profile=s.clock.profile+8000
    local refresh=s.j._RefreshObserverLinks
    local applied
    s.j._RefreshObserverLinks=function()
        if not applied then
            applied=true
            s.clock.profile=s.clock.profile+3000
        end
        return refresh()
    end
    s.resize()
    s.flush()
    s.j._RefreshObserverLinks=refresh
    expect(s,token,1,1,1,3001,3001,'pass beginning before deadline keeps complete tail',true)
end

do
    local s=scene()
    local token=begin(s)
    local foreign=function(owner,...) return s.original(owner,...) end
    s.j.Flush=foreign
    local groups, passes, measured, total, peak, coverage=s.j:TakeResizeTiming(token,true)
    check(coverage==false and s.j.Flush==foreign and passes==0,
        'stop must preserve a replacement the lease never owned')
    check(not s.j:StartResizeTiming(8) and s.j.Flush==foreign,
        'start must not clobber foreign method ownership')
end

do
    local s=scene()
    local token=begin(s)
    local legacy={}
    s.e.Flux.PerfCapture={GetActiveWatchReport=function()return legacy end}
    s.resize()
    s.flush()
    local groups, passes, measured, total, peak, coverage=s.j:TakeResizeTiming(token,true)
    check(groups==1 and passes==1 and measured==1 and coverage,
        'standalone timing collects one interval with the legacy session active')
    check(legacy.borderLast and legacy.borderLast.total>0 and total>=legacy.borderLast.total and peak==total,
        'legacy inner phases and inclusive standalone total preserve separate scopes')
end

for _, watchActive in ipairs({false, true}) do
    local s=scene()
    local legacy={}
    if watchActive then s.e.Flux.PerfCapture={GetActiveWatchReport=function()return legacy end} end
    local token, ready=s.j:StartResizeTiming(8, true)
    check(token and ready, "the phase lease reports availability")
    s.j:Flush()
    local _,_,_,_,_,_,empty=s.j:TakeResizeTiming(token)
    check(empty==nil, "a clean flush publishes no phase work")
    s.resize()
    s.flush()
    local groups, passes, measured, total, _, coverage, phases=s.j:TakeResizeTiming(token,true)
    check(coverage and groups==1 and passes==1 and measured==1 and phases.groups==1,
        "the phase record covers the same consumed flush")
    local summed=0
    for _,ms in pairs(phases.ms) do summed=summed+ms end
    check(summed==total and phases.ms.preflight>0 and phases.ms.geometry>0 and phases.ms.commit>0,
        "phase intervals and the remainder partition the measured wall time")
    check(s.j.Flush==s.original and s.j._resizePhaseLease==nil, "stop clears the phase owner")
    check((legacy.borderLast~=nil)==watchActive, "phase capture does not publish a legacy report")
end

print('Resize border timing: '..checks..' checks passed')
