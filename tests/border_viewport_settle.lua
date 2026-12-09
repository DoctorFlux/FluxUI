-- Exercise real viewport notifications, deferred UI scale, and border wake ownership.
local function read(path)
    local file=assert(io.open(path,"rb"))
    local body=file:read("*a"):gsub("\r\n","\n")
    file:close()
    return body
end
local core, settings, arm=arg[1] or "Core/BorderJunctions.lua",arg[2] or "FluxDefaultSettings.lua",arg[3] or "candidate"
local template=read("tests/border_wake_ownership.lua")
local prefix=template:sub(1,assert(template:find("local records={}",1,true))-1)
local env=setmetatable({arg={core}},{__index=_G})
local model=assert(load(prefix.."\nreturn fixture","@production border wake model","t",env))()
local source=read(settings)
local function slice(a,b)
    local start=assert(source:find(a,1,true))
    local finish=assert(source:find(b,start+#a,true))
    return source:sub(start, finish-1)
end
local settle=slice("local function FluxSettleDisplayResize()","local function FluxFinishLoginBindingSeed")
local handler=slice('    elseif event == "DISPLAY_SIZE_CHANGED" then',"    -- UPDATE_BINDINGS")
handler=handler:gsub('    elseif',"    if",1)
local function scene(style)
    local c=model(style); c:warm()
    local width,height=1890,993
    local e=c.e
    e.GetPhysicalScreenSize=function()return width,height end
    local scaler=setmetatable({frame={}, FluxBorder={Junctions=c.j}, FluxArmPendingCombatFlush=function()end,
        FluxApplyOptimalDisplayScale=function() c:move();c.j:CommitLayout() end,
        FluxUILayoutSqueeze={RequestRefresh=function()end},
    },{__index=e})
    scaler._G=scaler
    local onDisplay=assert(load(settle.."\nreturn function(self,event)\n"..handler.."\nend\nend",
        "@production viewport settle callback","t",scaler))()
    function c:display(when, size)
        c:runAt(when)
        width=size
        c:move()
        onDisplay(scaler.frame,"DISPLAY_SIZE_CHANGED")
        for _, item in ipairs(c.objects) do if item.OnEvent then item:OnEvent("DISPLAY_SIZE_CHANGED") end end
        c.j:CommitLayout()
        c:move()
        for _, item in ipairs(c.objects) do if item.OnEvent then item:OnEvent("UI_SCALE_CHANGED") end end
        c.j:CommitLayout()
    end
    return c
end
for _,style in ipairs({1,2}) do
    local c=scene(style)
    local before=c.j.stats.solves
    for index=1,6 do c:display(index*.08,1890-index*2) end
    c:runAt(.979)
    if arm=="candidate" then assert(c.j.stats.solves==before,"no solve while the viewport is changing") end
    c:runAt(.981)
    if arm=="candidate" then assert(c.j.stats.solves==before,"settled scale and layout run before the border") end
    c:runAt(1.031)
    local first=c.j.stats.solves-before
    for index=1,6 do c:display(1.8+index*.08,1878+index*2) end
    c:runAt(2.781)
    c:runAt(2.831)
    local solves=c.j.stats.solves-before
    if arm=="candidate" then assert(first==1 and solves==2,"each settled viewport burst gets one solve") end
    assert(not c:state().dirty,"final layout consumes the viewport wake")
    local mesh=c:mesh()
    c.time=3
    c:move()
    c.j:CommitLayout()
    assert(c.j.stats.solves-before==solves+1,"ordinary outside-resize commits remain synchronous")
    c:display(4,1870)
    if arm=="candidate" then
        local beforeForce=c.j.stats.solves
        c.j:Invalidate(true)
        c.j:CommitLayout()
        assert(c.j.stats.solves==beforeForce+1,"an explicit style refresh is not held")
    end
    print(string.format("COUNTS %d %d %d %d",style,first,solves,#mesh))
    if arg[3] then print("MESH "..(mesh:gsub("\n","|"))) end
end
