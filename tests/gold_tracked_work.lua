-- Replay the actual gold-strip update, tracked-item renderer, and listener.
local root = arg[1] or "StatusBars"
local mode = arg[3] or "parity"
local rounds = tonumber(arg[4]) or 240
local function read(path)
    local f=assert(io.open(path,"rb"));local s=f:read("*a"):gsub("\r\n","\n");f:close();return s
end
local function loadIn(text,label,env)
    if setfenv then return setfenv(assert(loadstring(text,label)),env) end
    return assert(load(text,label,"t",env))
end
local status=read(root.."/FluxStatusBar.lua")
local tracker=read(root.."/FluxItemCurrencyTracking.lua")
local start=assert(status:find("local function GetGoldItemTrackSignature()",1,true))
local stop=assert(status:find("-- Gold Bar Interaction:",start,true))
local goldBlock=status:sub(start,stop-1):gsub("local function UpdateGoldBar", "function UpdateGoldBar", 1)
local function fixture(count)
    local calls={}
    local function hit(key)
        calls[key]=(calls[key] or 0)+1
    end
    local images, named, counts, slots={}, {}, {}, {}
    local s={money=73456, events={}, calls=calls, readsDigest=1, phase=0, drop=0, tooltips=0, count=count}
    local e=setmetatable({}, {__index=_G})
    e._G=e
    local methods={}
    local function widget(parent,name)
        local f=setmetatable({parent=parent,name=name,shown=true,width=0,height=0,scripts={}}, {__index=methods})
        if name then named[name]=f end
        return f
    end
    function methods:SetWidth(w)self.width=w;hit("size")end
    function methods:GetWidth()return self.width end
    function methods:GetSize()return self.width,self.height end
    function methods:GetHeight()return self.height end
    function methods:SetSize(w,h)self.width,self.height=w,h;hit("size")end
    function methods:ClearAllPoints()self.point=nil;hit("points")end
    function methods:SetPoint(point,relative,anchor,x,y)
        self.point={point,relative,anchor,x,y};hit("points")
    end
    function methods:GetFrameLevel()return self.level or 1 end
    function methods:SetFrameLevel(level)self.level=level;hit("level")end
    function methods:SetFrameStrata(strata)self.strata=strata end
    function methods:Hide()self.shown=false;hit("hide")end
    function methods:Show()self.shown=true;hit("show")end
    function methods:IsShown()return self.shown end
    function methods:SetParent(parent)self.parent=parent end
    function methods:SetFont(font,size,flags)self.font,self.size,self.flags=font,size,flags;hit("font")end
    function methods:GetFont()return self.font,self.size,self.flags end
    function methods:SetTextColor(r,g,b,a)self.color=r+g+b+a;hit("color")end
    function methods:SetJustifyV(v)self.justifyV=v end
    function methods:SetJustifyH(v)self.justifyH=v end
    function methods:SetText(text)self.text=text;hit("text")end
    function methods:GetText()return self.text end
    function methods:GetStringWidth()return #(self.text or "")*6 end
    function methods:EnableMouse()end
    function methods:EnableMouseWheel()end
    function methods:SetToplevel()end
    function methods:RegisterForClicks()end
    function methods:RegisterForDrag()end
    function methods:SetScrollChild(child)self.child=child end
    function methods:SetHorizontalScroll(n)self.xScroll=n;hit("scroll")end
    function methods:GetHorizontalScroll()return self.xScroll or 0 end
    function methods:GetHorizontalScrollRange()return math.max(0,self.child.width-self.width)end
    function methods:SetScript(name,fn)self.scripts[name]=fn end
    function methods:RegisterEvent(name)s.events[name]=self end
    function methods:SetTexture(texture)self.texture=texture;hit("icon")end
    function methods:SetTexCoord()end
    function methods:CreateTexture()return widget(self)end
    function methods:CreateFontString()return widget(self)end
    function methods:SetStatusBarColor()hit("fill")end
    function methods:SetValue(value)self.value=value;hit("fill")end
    e.UIParent=widget()
    e.CreateFrame=function(_,name,parent)hit("frames");return widget(parent,name)end
    local bar=widget(e.UIParent,"FixtureGold")
    bar.width,bar.height,bar.level=380,19,4
    bar.text=widget(bar);bar.text:SetFont("Fixture",11,"OUTLINE")
    bar.suffixText=widget(bar)
    e.GoldBar=bar
    e.Utility=widget(e.UIParent)
    e.GameTooltip=e.Utility
    function e.GameTooltip:SetOwner(owner,anchor)self.owner,self.anchor=owner,anchor end
    function e.GameTooltip:SetItemByID(id)self.id=id;s.tooltips=s.tooltips+1 end
    function e.GameTooltip:AddLine()end
    e.GetCursorInfo=function()return "item", 8989 end
    e.FluxStatusBarOnGoldItemDrop=function()s.drop=s.drop+1 end
    local db={enabled=true,slots=slots}
    for i=1,count do
        slots[i]={itemId=7000+i,show=false}
        counts[7000+i]=1500+i*10
        images[7000+i]=5000+i
    end
    e.FluxOptions={GetItemCurrencyDB=function()hit("db");return db end}
    e.GetMoney=function()hit("money");return s.money end
    e.ApplyGoldBarBackgroundColor=function()hit("background")end
    e.FormatMoneyFull=function(n)return "M"..n end
    e.FormatMoneyCompact=function(n)return "C"..n end
    e.FormatNumber=function(n)return "Q"..n end
    e.PositionGoldBarRegionHits=function()hit("regions")end
    e.FluxGoldLedger={OnAfterGoldBarUpdate=function()hit("ledger")end}
    local currency={currencyTypesID=25,quantity=42,iconFileID=801}
    e.C_CurrencyInfo={GetBackpackCurrencyInfo=function(i)
        hit("currency")
        if i==1 then return currency end
    end}
    e.C_Item={GetItemIconByID=function(id)
        hit("itemIcon")
        return images[id]
    end, RequestLoadItemDataByID=function(id)
        s.requested=id
        hit("requests")
    end}
    e.string=setmetatable({format=function(fmt,...)
        if fmt=="%.1fM" or fmt=="%.0fK" or fmt=="%.1fK" then hit("formats") end
        return string.format(fmt,...)
    end},{__index=string})
    local function getCount(id,opts,kind)
        if kind=="modern" then
            assert(opts.bags and opts.equipped and opts.charges and opts.includeBank==false)
        elseif kind=="snapshot" then
            assert(opts.bags and opts.equipped and opts.charges and not opts.bank and not opts.warband)
        end
        hit("countReads")
        s.readsDigest=(s.readsDigest*31+id)%1000000007
        return counts[id] or 0
    end
    local first
    e.FluxInv={
        RegisterListener=function(name,fn,opts)
            assert(name=="FluxItemCurrencyTracking" and opts.tier=="instant" and opts.regions[1]=="bags" and opts.regions[2]=="equip")
            first=fn
        end,
        GetLiveCount=function(id,opts)return getCount(id,opts,"modern")end,
        UnregisterListener=function(name)assert(name=="FluxStatusBar_GoldBar")end,
    }
    loadIn(tracker,"@exact-tracked-currency",e)("_FluxUI",{})
    s.signature=loadIn(goldBlock.."\nreturn GetGoldItemTrackSignature","@exact-gold-bar",e)()
    assert(first,"production tracked-item listener registered")
    local known, unrelated={changedItemIDs={[7001]=true}},{changedItemIDs={[123]=true}}
    function s:pulse(ctx)first(ctx or known)end
    function s:other()first(unrelated)end
    function s:setProviderFallback()
        e.FluxInv.GetLiveCount=nil
        e.FluxInv.GetCount=function(id,opts)return getCount(id,opts,"snapshot")end
    end
    s.bar,s.named,s.counts,s.db,s.api,s.env=bar,named,counts,db,e.FluxItemCurrencyTracking,e
    return s
end
local function digest(s)
    local out={}
    local scroll=s.bar._fluxICItemScroll
    local pane=s.bar._fluxICItemContent
    if not pane then return "-" end
    for _,button in ipairs(pane._itemBtns) do if button.shown then
        local x=assert(button.point)[4]
        out[#out+1]=table.concat({button.name,button._itemId,button._slotIdx,
            button.countStr.text,button._icon.texture,button.width,x,button.level},":")
    end end
    out[#out+1]=table.concat({s.bar.text.text,s.bar.suffixText.text,pane.width,scroll.width,scroll:GetHorizontalScroll(),s.bar.text.point[4]},":")
    return table.concat(out,"|")
end
if mode=="parity" then
    local s=fixture(4)
    s.db.slots[2].itemId=0
    s.db.slots[3].itemId="7003"
    s.counts[7001],s.counts[7003],s.counts[7004]=1501,11111,2000000
    assert(s.signature()=="7001=1501;7003=11111;7004=2000000;","ordered signature and sparse configured slots")
    s:pulse()
    assert(s.calls.formats==3,"each tracked total is formatted once")
    local first,second,third=s.named.FluxGBarIt1,s.named.FluxGBarIt2,s.named.FluxGBarIt3
    assert(first._slotIdx==1 and second._slotIdx==3 and third._slotIdx==4)
    assert(first.countStr.text=="1.5K" and second.countStr.text=="11K" and third.countStr.text=="2.0M")
    assert(first.width==70 and second.width==62 and third.width==70)
    local firstDigest=digest(s)
    local firstLayouts=s.calls.regions
    s:pulse();s:other()
    assert(digest(s)==firstDigest and s.calls.regions==firstLayouts,"unchanged and unrelated publications preserve layout")
    second.scripts.OnEnter(second)
    assert(s.env.GameTooltip.id==7003 and s.tooltips==1,"tooltip routes to the current item")
    second.scripts.OnLeave(second);assert(not s.env.GameTooltip.shown)
    second.scripts.OnMouseUp(second,"LeftButton")
    assert(s.drop==1,"left item drop keeps its normal target")
    second.scripts.OnMouseUp(second,"RightButton")
    assert(s.db.slots[3].itemId==0 and s.named.FluxGBarIt2._slotIdx==4 and not third.shown,"right-click clears the source slot and reuses buttons")
    s:setProviderFallback();s.counts[7004]=2100000;s:pulse()
    assert(s.named.FluxGBarIt2.countStr.text=="2.1M","fallback count provider updates and preserves options")
    local before=s.calls.requests or 0
    local fallback=s.api.GetItemIcon(9998,{requestLoad=false})
    assert(type(fallback)=="string" and (s.calls.requests or 0)==before,"explicit no icon load remains in force")
    assert(s.api.GetItemIcon(9998)==fallback and s.calls.requests==before+1 and s.requested==9998,"missing options still requests the icon")
    s.db.enabled=false;s:pulse()
    assert(s.signature()=="off" and not first.shown and not s.bar._fluxICItemScroll.shown,"disable clears visible item controls")
    print("Gold tracked-work PASS; signature, formats, slot actions, provider options and delayed icon policy")
    return
end
local n=mode=="single" and 1 or 36
local s=fixture(n)
s:pulse()
for key in pairs(s.calls) do s.calls[key]=nil end
s.readsDigest=1
local function heap()return math.floor(collectgarbage("count")*1024+.5)end
collectgarbage("collect");local warm=heap();collectgarbage("stop")
local started=os.clock()
for i=1,rounds do
    if mode~="unchanged" then s.counts[7001]=1500+i*7 end
    s:pulse()
end
local elapsed=(os.clock()-started)*1000
local growth=heap()-warm
collectgarbage("restart");collectgarbage("collect")
local retained=heap()-warm
local trace=1
for value in digest(s):gmatch(".") do trace=(trace*31+value:byte())%1000000007 end
local c=s.calls
print(("%s mode=%s elapsedMs=%.3f pausedGrowth=%d retained=%d formats=%d countReads=%d readDigest=%d goldPaints=%d moneyReads=%d itemIcons=%d textWrites=%d pointWrites=%d sizeWrites=%d fontWrites=%d hide=%d show=%d digest=%d")
    :format(_VERSION,mode,elapsed,growth,retained,c.formats or 0,c.countReads or 0,s.readsDigest,c.regions or 0,
        c.money or 0,c.itemIcon or 0,c.text or 0,c.points or 0,c.size or 0,c.font or 0,c.hide or 0,c.show or 0,trace))
