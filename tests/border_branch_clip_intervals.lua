-- Exercise the production local Emit with synthetic public native-source
-- fields. Capture it only in this test's source copy, without changing branches.
local core = arg[1] or "Core/BorderJunctions.lua"
local expected = arg[2] or "branch"
local function read(path)
    local f = assert(io.open(path, 'rb'))
    local bytes = f:read('*a')
    f:close()
    return (bytes:gsub('\r\n', '\n'))
end

local function insertAfter(text, needle, payload)
    local _, tail = text:find(needle, 1, true)
    assert(tail and not text:find(needle, tail + 1, true), needle)
    return text:sub(1, tail) .. payload .. text:sub(tail + 1)
end

local source = read(core)
source = insertAfter(source, 'local function ClipField(poly,axis,limit,keepAbove)\n',
    '    if J._BoundaryClipCalls then J._BoundaryClipCalls=J._BoundaryClipCalls+1 end\n')
source = insertAfter(source, '        return true\n    end\n    if op.auraTopCrest then\n        paintingCrest=true',
    '\n        -- The fixture calls Emit directly with aura disabled.')
local mark = '    if op.auraTopCrest then\n        paintingCrest=true\n'
local first = assert(source:find(mark, 1, true))
source = source:sub(1, first-1) .. '    J._BoundaryEmit, J._BoundaryResult=Emit,result\n' .. source:sub(first)

local function compile(text, name, env)
    if setfenv then return setfenv(assert(loadstring(text, name)), env) end
    return assert(load(text, name, 't', env))
end
local world = setmetatable({ table = setmetatable({unpack = table.unpack or unpack}, {__index = table}) },
    {__index=_G})
world.readCore = function() return source end
world.load = function(text, name, _, env) return compile(text, name, env) end
local prefix = assert(read('tests/border_junctions.lua'):match('^(.-)local J=fixture%(%)'))
prefix = prefix:gsub('read%("Core/BorderJunctions%.lua"%)', 'readCore()', 1)
local worldFixture = compile(prefix .. '\nreturn fixture', '@boundary-fixture', world)()
local j = worldFixture()

local epsilon = 2^-20
local op = {rect={0,0,10,10}, bits=0}
local segment = {texture = {}}
local uv = {.125,.28125,.1875,.71875,.6875,.21875,.65625,.75}
local nativeSource = {gutter=.5/208, uv=uv}
local prepped = {triangles={}, slices={}, sources={[segment.texture]=nativeSource}}
assert(j:BranchTriangles(op, {}, prepped))
local emit, result = assert(j._BoundaryEmit), assert(j._BoundaryResult)
local checks=0
local function check(ok, label)
    assert(ok, label)
    checks=checks+1
end
local function field(a,b,h)
    local function p(x,y) return {x/10, (10-y)/10, x, y} end
    if h then return {p(a,7),p(a,3),p(b,3),p(b,7)} end
    return {p(3,b),p(3,a),p(7,a),p(7,b)}
end
local function caps(a,b,h)
    if h then return {{a,2,b,5}} end
    return {{2,a,5,b}}
end
local function num(value) return ('%.17g'):format(value == 0 and 0 or value) end
local function test(label, a,b, h, cap, target, clear)
    for i=#result,1,-1 do result[i]=nil end
    op.protectedRects=cap
    j._BoundaryClipCalls=0
    local arm=h and 1 or 3
    assert(emit(arm,segment,field(a,b,h),nil,{a=a,b=b}))
    if clear ~= nil then
        local want = expected == 'baseline' and 4 or clear
        check(j._BoundaryClipCalls == want,
            label .. ' endpoint partition clip count ' .. j._BoundaryClipCalls .. ' != ' .. want)
    elseif cap then
        check(j._BoundaryClipCalls >= 6, label .. ' retains actual cap intersection clips')
    end
    local points, area = {}, 0
    for _,t in ipairs(result) do
        check(t.arm==arm and t.texture==segment.texture and t.source==nativeSource,
            label .. ' source ownership')
        area=area+math.abs((t.b[1]-t.a[1])*(t.c[2]-t.a[2])-(t.b[2]-t.a[2])*(t.c[1]-t.a[1]))/2
        for _,vertex in ipairs({t.a,t.b,t.c}) do
            for i=1,4 do points[#points+1]=num(vertex[i]) end
        end
    end
    check(math.abs(area-target) < 1e-14, label .. ' coverage '..num(area)..' != '..num(target))
    if arg[2] then
        print('MESH', h and 'H' or 'V',label,#result,num(area),table.concat(points,','))
    end
end
for _,h in ipairs({true,false}) do
    segment.rect = h and {2,1,8,9} or {1,2,9,8}
    for _,c in ipairs({
        {'before',.5,2-epsilon,0},
        {'touch low from before',.5,2,4},
        {'cross low from before',.5,2+epsilon,4},
        {'cross low',2-epsilon,5,4},
        {'touch low from inside',2,5,4},
        {'inside low +epsilon',2+epsilon,5,0},
        {'inside high -epsilon',5,8-epsilon,0},
        {'touch high from inside',5,8,4},
        {'cross high',5,8+epsilon,4},
        {'cross high from after',8-epsilon,9.5,4},
        {'touch high from after',8,9.5,4},
        {'after',8+epsilon,9.5,0},
    }) do
        test(c[1],c[2],c[3],h,nil,(c[3]-c[2])*4/100,c[4])
    end
    local full=(6-3)*4/100
    test('cap ends at d=epsilon outside',3,6,h,caps(2.5,3-epsilon,h),full,h and 0 or nil)
    test('cap exactly touching',3,6,h,caps(2.5,3,h),full)
    test('cap crosses by d=epsilon',3,6,h,caps(2.5,3+epsilon,h),full-epsilon*2/100)
    test('cap crossing into source',3,6,h,caps(2.5,4,h),full-2/100)
    test('cap crossing source endpoint',1,5,h,caps(1.5,2.5,h),(5-1)*4/100-2/100)
end
print('CHECKS', checks)
