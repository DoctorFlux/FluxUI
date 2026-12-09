-- Read-only actual-module replay; native widgets/APIs are counted stubs.
-- Execute from FluxUI repository. Does not load game or modify addon source.
local base = arg[1] or '.'
local output = arg[2]
local measure = arg[3] == '--measure'
local full = arg[4] == '--full'
local roster = arg[5] == '--roster'
local rosterBursts = tonumber(arg[6]) or 1
local seconds = full and 60 or 2
local checks = 0
local function check(v,why) checks=checks+1;assert(v,why) end
local scenarios = {}
local sourcePaths = {'NamePlates/Core.lua','NamePlates/Level.lua','NamePlates/Threat.lua','NamePlates/Countdown.lua'}
local function SetupPointClassifiers(env, ns, hit, mode)
    local values = { opaque = {}, denied = {} }
    env.issecretvalue = function(value) return value == values.opaque end
    env.canaccessvalue = function(value) return value ~= values.denied end
    env.issecurevariable = function(name) return name ~= mode end
    env.hasanysecretvalues = function(...)
        hit('GroupedSecret')
        if values.bad == 'throws' then error('bulk secret predicate failed') end
        if values.bad == 'unknown' then return end
        for i = 1, select('#', ...) do
            local value = select(i, ...)
            assert(value ~= nil, 'the grouped API requires non-nil fields')
            if value == values.opaque then return true end
        end
        return false
    end
    if mode ~= 'missing' then
        env.canaccessallvalues = function(...)
            hit('GroupedAccess')
            if values.bad == 'access' then error('bulk accessibility predicate failed') end
            for i = 1, select('#', ...) do
                local value = select(i, ...)
                assert(value ~= nil, 'the grouped API requires non-nil fields')
                if value == values.denied then return false end
            end
            return true
        end
    end
    assert(loadfile(base..'/Core/API/Secrets.lua','t',env))('_FluxUI',ns)
    assert(loadfile(base..'/Core/API/Secrets_Midnight.lua','t',env))('_FluxUI',ns)
    return values
end

local function run(branch, count, fps, topology, churn, rankCase, pointMode)
    local calls, objects, native, now = {}, {}, {}, 0
    local function hit(name) calls[name] = (calls[name] or 0) + 1 end
    local function widget(parent, kind)
        local w = {parent=parent,shown=true,alpha=1,width=100,height=12,level=10,points={},children={},kind=kind or 'Frame'}
        objects[#objects+1]=w
        if parent then parent.children[#parent.children+1]=w end
        function w:GetParent() return self.parent end
        function w:SetParent(p) hit('SetParent');self.parent=p end
        function w:Hide() hit('Hide');self.shown=false end
        function w:Show() hit('Show');self.shown=true end
        function w:SetShown(v) if v then self:Show() else self:Hide() end end
        function w:IsShown() hit('IsShown');return self.shown end
        function w:IsVisible() return self.shown end
        function w:SetSize(x,y) hit('SetSize');self.width,self.height=x,y end
        function w:GetWidth() hit('GetWidth');return self.width end
        function w:SetPoint(p,r,rp,x,y) hit('SetPoint');self.points[p]={p,r,rp,x or 0,y or 0} end
        function w:ClearAllPoints() hit('ClearAllPoints');self.points={} end
        function w:GetNumPoints() hit('GetNumPoints');local n=0;for _ in pairs(self.points) do n=n+1 end;return n end
        function w:GetPoint(i) hit('GetPoint');if self.pointError then error('unavailable point') end;local n=0;for _,p in pairs(self.points) do n=n+1;if n==i then return table.unpack(p) end end end
        function w:SetFrameLevel(v) hit('SetFrameLevel');self.level=v end
        function w:GetFrameLevel() hit('GetFrameLevel');return self.level end
        function w:GetAlpha() hit('GetAlpha');return self.alpha end
        function w:SetAlpha(v) hit('SetAlpha');self.alpha=v end
        function w:SetFont(...) hit('SetFont');self.font={...} end
        function w:GetStringWidth() hit('GetStringWidth');return #(self.text or '')*6 end
        function w:SetText(v) hit('SetText');self.text=v end
        function w:GetText() hit('GetText');return self.text end
        function w:SetFormattedText(f,...) self:SetText(string.format(f,...)) end
        function w:SetTextColor() hit('SetTextColor') end
        function w:SetVertexColor() hit('SetVertexColor') end
        function w:SetTexture() hit('SetTexture') end
        function w:SetTexCoord() end
        function w:SetAtlas() end
        function w:SetTextureSliceMargins() end
        function w:EnableMouse() end
        function w:SetShadowColor() end
        function w:SetShadowOffset() end
        function w:SetJustifyH() end
        function w:SetJustifyV() end
        function w:SetWordWrap() end
        function w:SetTextHeight() hit('SetTextHeight') end
        function w:CreateTexture() hit('CreateTexture');return widget(self,'Texture') end
        function w:CreateFontString() hit('CreateFontString');return widget(self,'FontString') end
        function w:GetObjectType() return self.kind end
        function w:SetScript(s,f) self.scripts=self.scripts or {};self.scripts[s]=f end
        function w:HookScript(s,f) self.hooks=self.hooks or {};self.hooks[s]=self.hooks[s] or {};table.insert(self.hooks[s],f) end
        function w:RegisterEvent(e) self.events=self.events or {};self.events[e]=true end
        function w:GetChildren() hit('GetChildren');return table.unpack(self.children) end
        function w:IsTarget() return false end
        function w:IsFocus() return false end
        return w
    end
    local ui=widget()
    local Flux={Client={isRetail=branch=='retail',isLiveMidnight=branch=='retail',isForever=branch=='forever',isCamelot=branch=='forever',isAnyClassic=branch=='classic',majorVersion=branch=='retail' and 12 or 1}}
    Flux.Threat={IsVisibilityAllowed=function() return true end,IsNameplateThreatTarget=function() return true end,GetNumericDisplay=function() hit('ThreatDisplay');return 50,1,false end,
      GetForeverFrameDisplay=function() hit('ThreatDisplay');return 50,1,false end,ShouldShowThreat=function() return true end,
      GetPlayerRank=function() return 2 end,GetTintColor=function() return 1,1,0 end,
      SetRankPercentText=function(t,r,p) t:SetText('2 50%') end}
    local env=setmetatable({UIParent=ui,FluxUI_DB={nameplateThreat={questOverlayEnabled=false,visibilityMode='always'}},
      WOW_PROJECT_MAINLINE=1,WOW_PROJECT_ID=1,GetTime=function() return now end,
      SettingsPanel={IsShown=function() hit('SettingsIsShown');return false end},
      UnitLevel=function() hit('UnitLevel');return 70 end,UnitClassification=function() return 'normal' end,
      UnitCanAttack=function() return true end,UnitExists=function() return true end,UnitIsPlayer=function() return false end,
      UnitAffectingCombat=function() return true end,UnitIsUnit=function() return false end,
      NamePlateSetupOptions={levelFontHeight=10},issecretvalue=function() return false end,
      IsInGroup=function() return true end,IsInRaid=function() return false end,
      GetRelativeDifficultyColor=function() return {r=1,g=1,b=0} end,
      geterrorhandler=function() return function(err) error(err) end end,
      wipe=function(t) for k in pairs(t) do t[k]=nil end end,
    },{__index=_G});env._G=env
    env.CreateFrame=function(_,_,p) hit('CreateFrame');return widget(p) end
    env.C_NamePlate={GetNamePlateForUnit=function(unit) hit('GetNamePlateForUnit');return native[unit] end,GetNamePlates=function() return {} end}
    for i=1,count do
        local plate=widget(ui);plate.unitToken='nameplate'..i
        local uf=widget(plate);uf.unit=plate.unitToken;plate.UnitFrame=uf
        uf.HealthBarsContainer=widget(uf);local h=uf.HealthBarsContainer;h.healthBar=widget(h)
        h.healthBar.bgTexture=widget(h.healthBar);h.border=widget(h);h.healthBar.selectedBorder=widget(h.healthBar)
        uf.CastBarsContainer=widget(uf);uf.LevelFrame=widget(uf)
        uf.LevelFrame.LevelText=widget(uf.LevelFrame,'FontString');uf.LevelFrame.HighLevelTexture=widget(uf.LevelFrame,'Texture')
        uf.PlayerLevelDiffFrame=widget(uf)
        for _,key in ipairs({'playerLevelDiffText','playerLevelDiffIcon','highLevelTexture','selectedBorder'}) do uf.PlayerLevelDiffFrame[key]=widget(uf.PlayerLevelDiffFrame) end
        uf.AurasFrame=widget(uf);local a=uf.AurasFrame
        a.DebuffListFrame=widget(a);a.BuffListFrame=widget(a);a.CrowdControlListFrame=widget(a)
        local auraItems={}
        for j=1,4 do
            local item=widget(topology=='pool+list' and a.DebuffListFrame or a)
            item.Cooldown=widget(item);local cd=item.Cooldown;local digits=widget(cd,'FontString');digits.text='30'
            function cd:GetCountdownFontString() hit('GetCountdownFontString');return digits end
            auraItems[j]=item
        end
        a.auraItemFramePool={EnumerateActive=function() local j=0;return function() j=j+1;if auraItems[j] then return auraItems[j],true end end end}
        native[plate.unitToken]=plate
    end
    local ns={Flux=Flux}
    local pointValues = pointMode and SetupPointClassifiers(env, ns, hit, pointMode)
    local groupSize, tasks = 0, {}
    if rankCase then
        local function identity(unit)
            if unit=='player' then return 'member1' end
            if unit=='pet' then return 'pet1' end
            local raid = tonumber(unit:match('^raid(%d+)$'))
            if raid and groupSize==40 and raid<=groupSize then return 'member'..raid end
            local raidPet = tonumber(unit:match('^raidpet(%d+)$'))
            if raidPet and groupSize==40 and raidPet<=groupSize then return 'pet'..raidPet end
            local party = tonumber(unit:match('^party(%d+)$'))
            if party and groupSize==5 and party<groupSize then return 'member'..(party+1) end
            local partyPet = tonumber(unit:match('^partypet(%d+)$'))
            if partyPet and groupSize==5 and partyPet<groupSize then return 'pet'..(partyPet+1) end
            return native[unit] and unit or nil
        end
        env.UnitExists=function(unit) return identity(unit)~=nil end
        env.UnitGUID=function(unit) hit('GUID');return identity(unit) end
        env.IsInRaid=function() return groupSize==40 end
        env.IsInGroup=function() return groupSize>0 end
        env.GetNumGroupMembers=function() return groupSize end
        env.UnitIsUnit=function(first,second) return identity(first)==identity(second) end
        env.UnitThreatSituation=function() return 1 end
        env.UnitDetailedThreatSituation=function(unit,target)
            hit('Detailed')
            local id=identity(unit)
            if not id then return end
            local plateIndex=tonumber(target:match('%d+$')) or 1
            local rankValue=(tonumber(id:match('%d+$')) or 1)*5
            local tanking=rankCase=='raidTank' and unit=='player'
            return tanking, tanking and 3 or 1, 55, 50, unit=='player' and plateIndex*4 or rankValue
        end
        env.C_Timer={After=function(_, fn) tasks[#tasks+1]=fn end}
        assert(loadfile(base..'/Core/API/Threat.lua','t',env))('_FluxUI',ns)
    end
    for _,p in ipairs(sourcePaths) do assert(loadfile(base..'/'..p,'t',env))('_FluxUI',ns) end
    local eventFrame,driver
    for _,w in ipairs(objects) do
        if w.events and w.events.NAME_PLATE_UNIT_ADDED then eventFrame=w end
        if w.scripts and w.scripts.OnUpdate then driver=w end
    end
    assert(eventFrame and driver,'actual Core driver/event frame found')
    local function event(name,unit) eventFrame.scripts.OnEvent(eventFrame,name,unit) end
    if pointMode then
        event('NAME_PLATE_UNIT_ADDED','nameplate1')
        local health = native.nameplate1.UnitFrame.HealthBarsContainer
        local function paint()
            calls = {}
            driver.scripts.OnUpdate(driver,0)
            for _,fn in ipairs(driver.hooks and driver.hooks.OnUpdate or {}) do fn(driver,0) end
        end
        paint()
        paint()
        check(not calls.SetPoint, 'settled native point remains untouched')
        if pointMode ~= 'public' then
            check(not calls.GroupedSecret and not calls.GroupedAccess, pointMode..' retains the scalar policy')
            return
        end
        check(calls.GroupedSecret == calls.GetPoint and calls.GroupedAccess == calls.GetPoint,
            'each readable native point uses exactly two grouped predicates')
        local originalPoint = health.GetPoint
        for _,kind in ipairs({'opaque','denied','nil'}) do
            health.GetPoint = function(self, index)
                local p, r, rp, _, y = originalPoint(self, index)
                return p, r, rp, pointValues[kind], y
            end
            paint()
            check(calls.SetPoint == 1, kind..' takes the original write path')
        end
        health.GetPoint = originalPoint
        for _,kind in ipairs({'throws','unknown','access'}) do
            pointValues.bad = kind
            paint()
            check(not calls.SetPoint, kind..' in grouped classifier keeps the readable scalar policy')
        end
        pointValues.bad = nil
        local function CheckGetterOverride(owner, name, replacement)
            local original = owner[name]
            health.GetPoint = function(self, index)
                owner[name] = replacement
                return originalPoint(self, index)
            end
            paint()
            owner[name] = original
            check(not calls.GroupedSecret and not calls.GroupedAccess and not calls.SetPoint,
                name..' replaced from GetPoint keeps the readable scalar policy')
        end
        local function Public() return false end
        local function Accessible() return true end
        CheckGetterOverride(env, 'hasanysecretvalues', Public)
        CheckGetterOverride(env, 'canaccessallvalues', Accessible)
        CheckGetterOverride(env, 'issecretvalue', Public)
        CheckGetterOverride(env, 'canaccessvalue', Accessible)
        CheckGetterOverride(Flux.NamePlates, 'IsSecret', Public)
        CheckGetterOverride(Flux.NamePlates, 'IsUsable', Accessible)
        CheckGetterOverride(Flux.Secrets, 'IsSecretValue', Public)
        CheckGetterOverride(ns._secretsBackend, 'CanAccessValue', Accessible)
        health.GetPoint = originalPoint
        health.points.BOTTOMRIGHT[4] = 90
        paint()
        check(health.points.BOTTOMRIGHT[4] == 0 and calls.SetPoint == 1 and calls.GroupedAccess,
            'readable native point drift is still repaired with grouped checks')
        return
    end
    if rankCase then
        for i=1,count do event('NAME_PLATE_UNIT_ADDED','nameplate'..i) end
        local function membership(size)
            groupSize = size
            for _=1,20 do event('GROUP_ROSTER_UPDATE') end
            check(#tasks==1,'one flush per modeled roster burst')
            local nextTask=tasks[1];tasks[1]=nil;nextTask()
        end
        local started=os.clock()
        calls={}
        for _=1,rosterBursts do
            membership(0)
            membership(rankCase=='party' and 5 or 40)
        end
        local elapsed=(os.clock()-started)*1000
        local painted={}
        for _,obj in ipairs(objects) do
            local parent=obj.parent and obj.parent.parent
            if obj.kind=='FontString' and obj.parent.shown and parent and native[parent.unitToken]==parent
                and obj.text and obj.text:match('^%d+%s+%d+%%$') then
                local tint=assert(Flux.NamePlates.ThreatTint(parent.unitToken),'rank keeps its displayed threat tint')
                painted[#painted+1]=parent.unitToken..'='..obj.text:gsub(' ','.')..'@'..table.concat(tint,',')
            end
        end
        table.sort(painted)
        check(#painted==count,'every plate paints a threat rank and percent')
        local guids, details, lookups=calls.GUID,calls.Detailed,calls.GetNamePlateForUnit
        membership(0)
        for unit in pairs(native) do check(Flux.NamePlates.ThreatTint(unit)==nil,'leaving clears the group-only tint') end
        print(('ROSTER_RANK client=%s case=%s bursts=%d guid=%d detailed=%d lookup=%d ms=%.3f paint=%s'):format(
            branch,rankCase,rosterBursts,guids,details,lookups,elapsed,table.concat(painted,'/')))
        return
    end
    local row={branch=branch,plates=count,fps=fps,seconds=seconds,topology=topology,mode=churn and '1000-add-remove-cycles' or 'steady',stub_limitations='plain values; native widget costs not timed; four unchanging aura labels per plate; quest overlay disabled; threat always visible'}
    if churn then
        calls={};local before=#objects
        for _=1,1000 do event('NAME_PLATE_UNIT_ADDED','nameplate1');event('NAME_PLATE_UNIT_REMOVED','nameplate1') end
        row.objects_created=#objects-before
        row.frames_created=calls.CreateFrame or 0
        row.visible_units=next(Flux.NamePlates.activeUnits)==nil and 0 or 1
        if not measure then check(row.frames_created <= 8,'overlay lifecycle allocations must be bounded') end
        row.note='Retained stub objects model native widgets; frame persistence is a native contract, not measured memory bytes.'
    else
        for i=1,count do event('NAME_PLATE_UNIT_ADDED','nameplate'..i) end
        -- Settle periodic state, then count the next sixty simulated seconds.
        for i=1,fps do now=i/fps;driver.scripts.OnUpdate(driver,1/fps);for _,fn in ipairs(driver.hooks and driver.hooks.OnUpdate or {}) do fn(driver,1/fps) end end
        calls={}
        for i=1,seconds*fps do now=1+i/fps;driver.scripts.OnUpdate(driver,1/fps);for _,fn in ipairs(driver.hooks and driver.hooks.OnUpdate or {}) do fn(driver,1/fps) end end
    end
    row.calls=calls
    if not churn then
        if not measure then
            check((calls.GetNamePlateForUnit or 0)<=count,'settled lookup cache budget')
            check((calls.SetFont or 0)==0,'stable font budget')
            check((calls.SetPoint or 0)==0,'stable owned anchor budget')
            check((calls.SetFrameLevel or 0)<=6,'settled nameplate polling skips redundant frame-level writes')
        end
        row.behavior={}
        local function paint()
            driver.scripts.OnUpdate(driver,1/fps)
            for _,fn in ipairs(driver.hooks and driver.hooks.OnUpdate or {}) do fn(driver,1/fps) end
        end
        local plate=native.nameplate1;local uf=plate.UnitFrame
        if branch=='forever' then
            local health=uf.HealthBarsContainer
            for _,r in ipairs({uf.LevelFrame.LevelText,uf.LevelFrame.HighLevelTexture,
                uf.PlayerLevelDiffFrame.playerLevelDiffText,uf.PlayerLevelDiffFrame.playerLevelDiffIcon,
                uf.PlayerLevelDiffFrame.highLevelTexture,uf.PlayerLevelDiffFrame.selectedBorder}) do r.alpha=1 end
            health.points.BOTTOMRIGHT={'BOTTOMRIGHT',uf.CastBarsContainer,'TOPRIGHT',13,99}
            health.points.TOPLEFT={'TOPLEFT',plate,'TOPLEFT',0,0}
            paint()
            check(uf.LevelFrame.LevelText.alpha==0,'native alpha reset repaired next frame')
            check(health.points.BOTTOMRIGHT[4]==0 and health.points.BOTTOMRIGHT[5]==2,'native anchor reset repaired next frame')
            -- Failed getters keep repair behavior, even after an index was cached.
            health.pointError=true;health.points.BOTTOMRIGHT[4]=45;paint()
            check(health.points.BOTTOMRIGHT[4]==0,'failed getter repairs rather than trusts cached native geometry')
            health.pointError=false
            uf.LevelFrame.LevelText=widget(uf.LevelFrame,'FontString');paint()
            check(uf.LevelFrame.LevelText.alpha==0,'replacement native region fades next frame')
            row.behavior={alpha=uf.LevelFrame.LevelText.alpha,healthX=health.points.BOTTOMRIGHT[4],healthY=health.points.BOTTOMRIGHT[5]}
        else
            uf.LevelFrame.shown=true;uf.PlayerLevelDiffFrame.shown=true;paint()
            check(not uf.LevelFrame.shown and not uf.PlayerLevelDiffFrame.shown,'native visibility reset repaired next frame')
            row.behavior={levelShown=uf.LevelFrame.shown,diffShown=uf.PlayerLevelDiffFrame.shown}
        end
        -- Same-token repeated ADD + explicit style refresh must reconcile a new plate.
        local replacement=widget(ui);replacement.unitToken='nameplate1';replacement.UnitFrame=uf
        native.nameplate1=replacement
        event('NAME_PLATE_UNIT_ADDED','nameplate1');Flux.NamePlates.RefreshAll()
        check(Flux.NamePlates.GetPlate('nameplate1')==replacement,'same-token replacement reconciled')
        event('NAME_PLATE_UNIT_REMOVED','nameplate1')
        check(not Flux.NamePlates.activeUnits.nameplate1,'removal clears roster')
    end
    if not measure and not churn then
        calls={}
        local np=Flux.NamePlates
        if np.GetOwnedParts then
            local plate = native.nameplate1
            local nativeBar = plate.UnitFrame.HealthBarsContainer.healthBar
            local ownedFrame, ownedBar, badgeAnchor = widget(plate), widget(plate), widget(plate)
            local notifications = 0
            event('NAME_PLATE_UNIT_ADDED','nameplate1')
            local threatHost
            for _, frame in ipairs(objects) do
                if frame._fluxRole == 'threat' and frame.parent == plate then threatHost = frame; break end
            end
            check(threatHost and nativeBar.selectedBorder.shown, 'native threat tint is active before appearance claim')
            np.Appearance = {
                GetParts = function(unit)
                    if unit == 'nameplate1' then return plate, ownedFrame, ownedBar, badgeAnchor end
                end,
                ThreatChanged = function(unit)
                    if unit == 'nameplate1' then notifications = notifications + 1 end
                end,
            }
            np.ReanchorAppearance('nameplate1')
            check(not nativeBar.selectedBorder.shown and threatHost.points.CENTER[2] == badgeAnchor
                and np.IsThreatTextShown('nameplate1'), 'claimed plate moves its existing threat label and clears native tint')
            np.RefreshUnit('nameplate1')
            check(not nativeBar.selectedBorder.shown and notifications == 0,
                'stable owned threat keeps Blizzard chrome untouched and skips duplicate notifications')
            ownedBar = nil
            np.ReanchorAppearance('nameplate1')
            check(not np.IsThreatTextShown('nameplate1') and np.GetThreatPlateWidth('nameplate1') == 0
                and not np.ThreatTint('nameplate1') and notifications == 1, 'name-only claim clears visible Flux threat')
            np.Appearance.GetParts = function() end
            np.ReanchorAppearance('nameplate1')
            np.RefreshUnit('nameplate1')
            check(nativeBar.selectedBorder.shown and np.IsThreatTextShown('nameplate1') and notifications == 2,
                'native threat resumes when the custom plate is released')
            event('NAME_PLATE_UNIT_REMOVED','nameplate1')
            check(not np.IsThreatTextShown('nameplate1') and notifications == 3,
                'removed plate cannot leave a stale threat label or suppression state')
            np.Appearance = nil
        end
        calls={}
        local host,first,second=widget(ui),widget(ui),widget(ui)
        local wanted=first.level+np.FRAME_LEVEL_OFFSET+1
        check(np.AttachHost(host,first,1) and host.level==wanted and calls.SetFrameLevel==1,'new attachment sets the native level')
        check(np.AttachHost(host,first,1) and calls.SetFrameLevel==1,'matching native attachment keeps its level')
        host.level=wanted-1
        check(np.AttachHost(host,first,1) and host.level==wanted and calls.SetFrameLevel==2,'native level drift is repaired')
        local getLevel=host.GetFrameLevel
        local opaque={}
        env.issecretvalue=function(value) return rawequal(value,opaque) end
        host.GetFrameLevel=function() return opaque end
        check(np.AttachHost(host,first,1) and calls.SetFrameLevel==3,'private host level takes the existing writer')
        host.GetFrameLevel=function() error('host level unavailable') end
        check(np.AttachHost(host,first,1) and calls.SetFrameLevel==4,'denied host level takes the existing writer')
        host.GetFrameLevel=getLevel
        check(np.AttachHost(host,second,1) and host.parent==second and host.level==wanted and calls.SetFrameLevel==5,
            'replacement parent receives an explicit level even when the old level matches')
    end
    scenarios[#scenarios+1]=row
end
if roster then
    for _, branch in ipairs({'retail','forever','classic'}) do
        for _, case in ipairs({'party','raid','raidTank'}) do run(branch,32,144,'pool+list',false,case) end
    end
    print('Roster threat replay: '..checks..' checks; actual Core and NamePlates handlers.')
    return
end
if not measure then
    for _,mode in ipairs({'public','missing','hasanysecretvalues','canaccessallvalues','issecretvalue','canaccessvalue'}) do
        run('forever',1,60,'pool-only',false,nil,mode)
    end
end
for _,branch in ipairs({'retail','forever'}) do
    if full then
        for _,count in ipairs({1,20,40}) do
            for _,fps in ipairs({60,144,240}) do run(branch,count,fps,'pool-only',false) end
        end
    else run(branch,20,144,'pool-only',false) end
    run(branch,20,144,'pool+list',false)
    run(branch,1,60,'pool-only',true)
end
local function json(v)
    if type(v)=='string' then return '"'..v:gsub('\\','\\\\'):gsub('"','\\"'):gsub('\n','\\n')..'"' end
    if type(v)=='number' or type(v)=='boolean' then return tostring(v) end
    local array=true;local n=0;for k in pairs(v) do n=n+1;if type(k)~='number' then array=false end end
    local out={};if array then for i=1,n do out[#out+1]=json(v[i]) end;return '['..table.concat(out,',')..']' end
    local keys={};for k in pairs(v) do keys[#keys+1]=k end;table.sort(keys)
    for _,k in ipairs(keys) do out[#out+1]=json(k)..':'..json(v[k]) end
    return '{'..table.concat(out,',')..'}'
end
local result=json({scope='actual unchanged NamePlates Core/Level/Threat/Countdown operation replay',lua=_VERSION,source_paths=sourcePaths,scenarios=scenarios})
if output then local f=assert(io.open(output,'wb'));f:write(result,'\n');f:close() else print(result) end
print('PASS: '..#scenarios..' actual-module scenarios; '..checks..' checks; no native FPS or CPU measurement')
