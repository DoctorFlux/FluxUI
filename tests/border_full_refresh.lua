-- Exercise the full display/scale rebuild using production renderer and assets.
-- An optional exact prior source adds paired native-field state comparisons.
local candidatePath=arg[1] or "Core/BorderJunctions.lua"
local baselinePath=arg[2]
local function read(path)
    local file=assert(io.open(path,"rb"))
    local source=file:read("*a"):gsub("\r\n","\n")
    file:close()
    return source
end
local prefix=assert(read("tests/border_locality.lua"):match("^(.-)if arg%[1%]=='%-%-work' then"))
local function loadFixture(path)
    local configured,n=prefix:gsub("local corePath='Core/BorderJunctions.lua'",
        function() return "local corePath="..string.format("%q",path) end,1)
    assert(n==1)
    return assert(load(configured.."\nreturn {model=model,scenes=scenes,box=box,capture=capture,indexes=indexes,compare=compare,check=check}",
        "@full-border-refresh-fixture","t",_G))()
end
local candidate=loadFixture(candidatePath)
local baseline=baselinePath and loadFixture(baselinePath)
local function scene(f)
    local groups=f.scenes(1)[1].groups
    groups[#groups+1]=f.box(1900,525,180,90,"detached outline")
    return f.model(groups,1,1)
end
local current=scene(candidate)
local prior=baseline and scene(baseline)
local function forEach(callback)
    callback(current)
    if prior then callback(prior) end
end
local function flush(m)
    for _,object in ipairs(m.objects) do if object.OnEvent then
        object:OnEvent("DISPLAY_SIZE_CHANGED")
        object:OnEvent("UI_SCALE_CHANGED")
        m.flush()
        return
    end end
    error("missing production border event owner")
end
local function paints(f,m,exclude)
    local rows={}
    local function encode(value)
        if type(value)=="table" then
            local fields={}
            for i,v in ipairs(value) do fields[i]=encode(v) end
            return "["..table.concat(fields,",").."]"
        end
        if type(value)=="number" then return value==0 and "0" or string.format("%.12g",value) end
        return tostring(value)
    end
    for _,t in ipairs(m.objects) do
        if t~=exclude and t:IsVisible() and t:GetAlpha()>0 and type(t.path)=="string"
            and t.path:find("Texture\\borders\\",1,true) then
            local values=f.capture(t)
            if values then
                values[8]=t:GetParent():GetFrameStrata()
                values[9],values[10]=t.layer or "-",t.sublevel or -1
                values[11],values[12]=t.snap,t.snapBias
                rows[#rows+1]=encode(values)
            end
        end
    end
    table.sort(rows)
    return table.concat(rows,"\n")
end
-- A reparent discovered while scanning groups can add the source before or
-- after its destination was visited. Compare per-step counters after the
-- scheduled adoption work settles.
local counterBase={}
local function compare(label,excludeFirst)
    candidate.indexes(current)
    if not prior then return end
    baseline.indexes(prior)
    local a,b=paints(candidate,current,excludeFirst and current.sources[1][1]),
        paints(baseline,prior,excludeFirst and prior.sources[1][1])
    local function stats(m)
        local s=m.j.stats
        local start=counterBase[m] or {0,0,0}
        return table.concat({s.passes-start[1],s.solves-start[2],s.geometryReads-start[3],
            s.operations,s.fragments,s.triangles,tostring(s.fallback),tostring(s.localMode)},":")
    end
    if a~=b then
        local first,last={},{}
        for line in a:gmatch("[^\n]+") do first[line]=(first[line] or 0)+1 end
        for line in b:gmatch("[^\n]+") do last[line]=(last[line] or 0)+1 end
        for line,count in pairs(first) do if count~=last[line] then print("candidate",count,last[line],line);break end end
        for line,count in pairs(last) do if count~=first[line] then print("baseline",first[line],count,line);break end end
    end
    assert(a==b,label..": visible field path, geometry, UV, RGBA and layer parity")
    assert(stats(current)==stats(prior),label..": production event/solve/cell parity")
end
local function track(m)
    local hits={alpha=0,hide=0,show=0}
    local method=getmetatable(m.e.UIParent).__index
    local mappings={SetAlpha="alpha",Hide="hide",Show="show"}
    for key,tag in pairs(mappings) do
        local original=method[key]
        method[key]=function(self,...)
            if self.decorative or self==m.sources[1][1] then hits[tag]=hits[tag]+1 end
            return original(self,...)
        end
    end
    return hits
end
local function shift(t,x,y)
    t.rect[1]=t.rect[1]+x
    t.rect[2]=t.rect[2]+y
end
compare("initial")
local work=track(current)
local previous,oldCells={},{}
for _,t in ipairs(current.objects) do
    if t.decorative and t:IsShown() then previous[t]=true end
end
for key,cell in pairs(current.cells) do if cell.enabled then oldCells[key]=true end end
forEach(function(m)
    shift(m.sources[8][1],11,0)
    for _,t in ipairs(m.sources[#m.sources]) do shift(t,500,0) end
    flush(m)
    assert(m.j.stats.localMode)
end)
compare("moved outline and junction")
local reused,retired=0,0
for t in pairs(previous) do if t:IsShown() then reused=reused+1 end end
for key in pairs(oldCells) do
    local cell=current.cells[key]
    if not cell or not cell.enabled then retired=retired+1 end
end
assert(retired>0,"global rebuild must retire old absent tile keys")
assert(reused>0 and work.hide<=40 and work.show<=40 and work.alpha<=70,
    "full rebuild keeps unaffected native fields without redundant hide/show or alpha churn")
forEach(function(m)
    local source=m.sources[2][1]
    source:SetParent(m.parents[3])
    source.GetDrawLayer=function() return "BORDER",5 end
    m.parents[3]:SetFrameStrata("HIGH")
    m.parents[3]:SetFrameLevel(31)
    shift(source,1,0)
    flush(m)
    -- ReadLayout can register the new owner during this flush. Run the
    -- already-queued follow-up before observing the settled native paint.
    local settled
    for _=1,4 do
        local passes=m.j.stats.passes
        m.flush()
        if m.j.stats.passes==passes then settled=true;break end
    end
    assert(settled and m.records[2][1].junctionParent==m.parents[3],
        "queued adoption settles the moved source under its actual owner")
    local s=m.j.stats
    counterBase[m]={s.passes,s.solves,s.geometryReads}
end)
compare("changed physical parent draw layer and strata")
for _,mode in ipairs({"masked","missing UV","private UV"}) do
    local opaque={}
    forEach(function(m)
        local t=m.sources[1][1]
        if mode=="masked" then
            t.maskCountOverride=1
        elseif mode=="missing UV" then
            t.GetTexCoord=function() return nil end
        else
            m.e.issecretvalue=function(value) return rawequal(value,opaque) end
            t.GetTexCoord=function() return opaque,0,1,1 end
        end
        shift(m.sources[4][1],1,0)
        flush(m)
        assert(not m.j.stats.localMode and t:GetAlpha()==.85,"unusable source restores native artwork")
        assert(m.j.stats.skippedComponents>0,"unusable connected component fell back")
    end)
    compare(mode,true)
    forEach(function(m)
        local t=m.sources[1][1]
        t.maskCountOverride=nil;t.GetTexCoord=nil
        shift(m.sources[4][1],-1,0)
        flush(m)
        assert(m.j.stats.localMode and t:GetAlpha()==0,"public source recovers regional reflow")
    end)
    compare(mode.." recovery")
end
forEach(function(m)
    local spatial=m.e.spatial.spatial
    local attach=spatial.Attach
    local marker={}
    local calls=0
    spatial.Attach=function(...)
        calls=calls+1
        if calls==2 then error(marker,0) end
        return attach(...)
    end
    shift(m.sources[8][1],3,0)
    local ok,err=pcall(flush,m)
    assert(not ok and rawequal(err,marker) and calls==2,"exact partial commit error propagates")
    assert(not m.j.stats.localMode,"full commit failure retires regional ownership")
    for _,list in ipairs(m.sources) do for _,t in ipairs(list) do
        assert(t:GetAlpha()==.85,"rollback restores original source opacity")
    end end
    for _,t in ipairs(m.objects) do if t.decorative then
        assert(not t:IsShown() and not t._localPoolIndex,"rollback hides and unindexes staged and old fields")
    end end
    spatial.Attach=attach
    flush(m)
    assert(m.j.stats.localMode,"public retry after rollback recreates regional state")
end)
compare("partial full commit rollback recovery")
print(("Full border refresh PASS; %d native fields retained and %d absent cells retired")
    :format(reused,retired))
