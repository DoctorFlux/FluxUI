-- Full resize keeps immutable public group/item identities during solving.
-- The optional prior runtime supplies an exact before/after raster oracle.
local function read(path)
    local file=assert(io.open(path,"rb"))
    local source=file:read("*a"):gsub("\r\n","\n")
    file:close()
    return source
end
local prefix=assert(read("tests/border_locality.lua"):match("^(.-)if arg%[1%]=='%-%-work' then"))
local function fixture(path)
    local code,n=prefix:gsub("local corePath='Core/BorderJunctions.lua'",
        function() return "local corePath="..string.format("%q",path) end,1)
    assert(n==1)
    return assert(load(code.."\nreturn {model=model,box=box,compare=compare,fields=fields,indexes=indexes}",
        "@full-border-cuts-fixture","t",_G))()
end
local candidate=fixture(arg[1] or "Core/BorderJunctions.lua")
local baseline=arg[2] and fixture(arg[2])
local function setup(f)
    local groups={}
    for i=1,3 do
        groups[i]=f.box(10,25,205,94,"coincident outline "..i,nil,i*5)
        groups[i].color={i/4,.7-i/10,.9-i/10,.85}
    end
    groups[4]=f.box(400,96,180,90,"unrelated outline")
    local m=f.model(groups,1,1)
    assert(m.j.stats.localMode and m.j.stats.operations>0)
    local prepare=m.j._PreparePlan
    m.j._PreparePlan=function(j,segments,...)
        m.prepared=segments
        local cuts=segments.availabilityCuts
        local count,maxOwners=0,0
        local byItem={}
        local function countCuts(item)
            if byItem[item] then return end
            byItem[item]=true
            local list=cuts and cuts[item] or item.availabilityCuts
            if list then
                count=count+#list
                maxOwners=math.max(maxOwners,#list)
            end
        end
        for _,s in ipairs(segments) do
            for _,item in ipairs(s.group.pieces) do countCuts(item) end
        end
        m.cutCount,m.maxOwners=count,maxOwners
        return prepare(j,segments,...)
    end
    return m
end
local a=setup(candidate)
local b=baseline and setup(baseline)
local function refresh(m,global)
    if global then
        for _,object in ipairs(m.objects) do if object.OnEvent then
            object:OnEvent("DISPLAY_SIZE_CHANGED")
            object:OnEvent("UI_SCALE_CHANGED")
            m.flush()
            return
        end end
        error("production resize handler missing")
    else
        m.j:Invalidate(nil,m.sources[4][5]);m.flush()
    end
end
local function move(m,offset)
    for _,t in ipairs(m.sources[4]) do t.rect[1]=t.rect[1]+offset end
end
local function both(callback)
    callback(a)
    if b then callback(b) end
end
local function compare(label)
    candidate.indexes(a)
    if b then
        baseline.indexes(b)
        assert(a.j.stats.operations==b.j.stats.operations and a.j.stats.localMode==b.j.stats.localMode
            and a.j.stats.fragments==b.j.stats.fragments and a.j.stats.triangles==b.j.stats.triangles
            and a.cutCount==b.cutCount and a.maxOwners==b.maxOwners,label)
        candidate.compare(a,b,{{11,30},{65,117},{185,31},{205,47},{420,101}},1)
        assert(#candidate.fields(a)==#baseline.fields(b),label..": same visible native-field count")
    end
end
both(function(m) move(m,3);refresh(m,true) end)
assert(a.cutCount>0 and a.maxOwners>=2,"stacked parallel joins have real ordered visibility backup owners")
local raw=a.e.spatial.spatial.raw
local rawByTexture={}
for _,s in ipairs(raw) do rawByTexture[s.texture]=s end
for _,s in ipairs(a.prepared) do
    local immutable=rawByTexture[s.texture]
    assert(s~=immutable and s.group==immutable.group and s.item==immutable.item,
        "global solver copies its mutable segments and shares immutable source inputs")
    assert(not immutable.paintCuts and not immutable.item.availabilityCuts,
        "mutable solver data never reaches the retained raw snapshot")
end
assert(a.prepared.availabilityCuts==nil,"planning drops the transient visibility-cut overlay")
compare("full resize uses separate cut storage")
local function backupFields(m)
    local count=0
    for _,t in ipairs(m.objects) do
        if t._fallbackBlockers and t:IsVisible() and t:GetAlpha()>0 then count=count+1 end
    end
    return count
end
local before=backupFields(a)
both(function(m)
    m.sources[3][5]:Hide()
    m.sources[2][5]:Hide()
end)
assert(backupFields(a)>before,"removing upper active paint reveals the prepared parallel field")
compare("visible parallel backup ownership")
both(function(m)
    m.sources[2][5]:Show()
    m.sources[3][5]:Show()
    m.flush()
    move(m,-2);refresh(m,false)
end)
compare("local reflow following global publication")
both(function(m)
    local t=m.sources[3][5]
    t.maskCountOverride=1
    move(m,4);refresh(m,true)
    assert(not m.j.stats.localMode and t:GetAlpha()==.85,"masked source falls back to native artwork")
    t.maskCountOverride=nil
    move(m,-4);refresh(m,true)
    assert(m.j.stats.localMode,"public source resumes regional painting")
end)
compare("masked fallback and recovery")
print(("Full border solve visibility cuts PASS; %d ordered cuts, %d per outline item"):format(a.cutCount,a.maxOwners))
