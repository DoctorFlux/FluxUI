local function read(p)local f=assert(io.open(p,'rb'));local s=f:read('*a'):gsub('\r\n','\n');f:close();return s end
local base=arg[1]
local baseline=arg[2]=='--baseline'
local function source(name,path)return read(base and (base..'/'..name) or path)end
local aura=source('FluxUnitFrames_Auras.lua','UnitFrames/FluxUnitFrames_Auras.lua')
local engine=source('FluxUnitFrames_AurasEngine.lua','UnitFrames/FluxUnitFrames_AurasEngine.lua')
local bridge=source('FluxUnitFrames_OptionsBridge.lua','UnitFrames/FluxUnitFrames_OptionsBridge.lua')
local options=source('FluxOptionsUnitFrames.lua','AddonOptions/FluxOptionsUnitFrames.lua')
local raidOptions=source('FluxOptionsRaidFrame.lua','AddonOptions/FluxOptionsRaidFrame.lua')
local function part(s,a,b)local x=assert(s:find(a,1,true));return s:sub(x,assert(s:find(b,x+#a,true))-1)end
local checks=0;local function check(v,m)assert(v,m);checks=checks+1 end
local state={combat=false,now=100}
local db={auraTarget={},auraFocus={}}
local env=setmetatable({GetDB=function()return db end,AfterAuraOptionsChange=function()state.refreshed=true end,
 InCombatLockdown=function()return state.combat end,GetTime=function()return state.now end,
 ns={API={SafeGetNumber=function(v,d)return type(v)=='number' and v or d end}}},{__index=_G})
env.general={}
env.FluxOptions={GetUnitFrameDB=function()return db end}
local general=part(options,'    general.auraTimersUnderMinute =','    general.raidSettingsScope =')
assert(load(general,'general-option','t',env))()
local target=env.general.auraTimersUnderMinute
check(not target.get(),'missing saved general key retains all timers')
target.set(nil,true);check(target.get() and state.refreshed,'the general callback saves and refreshes the shared setting')
local original=db;db={auraTarget={},auraFocus={}};check(not target.get(),'character scope independent');db=original
local toggle=assert(load(part(options,'local function AuraToggle','local function AddTextAndBars')..'\nreturn AuraToggle','option','t',env))()
check(toggle('auraTarget','showBuffs','buffs',1).get(),'existing aura toggle defaults preserved')
local legacy=assert(load(part(aura,'local function UpdateCooldownDurationText','-- Function to apply duration text styling')..'\nreturn UpdateCooldownDurationText','legacy','t',env))()
local text={shown=true,SetText=function(s,v)s.text=v end,Show=function(s)s.shown=true end,Hide=function(s)s.shown=false end}
local c={_fluxAuraTimersUnderMinute=true}
local cd={durationText=text,_fluxAuraContainer=c,IsShown=function()return true end,GetCooldownTimes=function()return 1000,1000000 end}
for _,remaining in ipairs({86400,3600,90,61,60})do
 cd.GetCooldownTimes=function()return 1000,(state.now+remaining-1)*1000 end
 legacy(cd);check(not text.shown,'legacy hides long timer '..remaining)
end
cd.GetCooldownTimes=function()return 1000,(state.now+59-1)*1000 end
legacy(cd);check(text.shown and text.text=='59','legacy returns below threshold using milliseconds')
c._fluxAuraTimersUnderMinute=false
cd.GetCooldownTimes=function()return 1000,(state.now+90-1)*1000 end
legacy(cd);check(text.shown and text.text=='2m','toggle off preserves legacy formatting')
cd.GetCooldownTimes=function()return 1000,500 end;legacy(cd);check(not text.shown,'expired timer hidden')

local function replayLegacyRetry(modern)
    local client = modern and 'duration object fallback' or 'numeric legacy'
    local frames, timers = {}, {}
    local retries, scans = 0, 0
    local function makeTimer(delay, callback, repeats)
        assert(delay == 0.01, client .. ' retry stays at 10 ms')
        local timer = { callback = callback, repeats = repeats }
        function timer:Cancel() self.cancelled = true end
        timers[#timers + 1] = timer
        return timer
    end
    local function activeTimers()
        local active = 0
        for _, timer in ipairs(timers) do if not timer.cancelled then active = active + 1 end end
        return active
    end
    local function step()
        local count = #timers
        for i = 1, count do
            local timer = timers[i]
            if not timer.cancelled then
                if not timer.repeats then timer.cancelled = true end
                retries = retries + 1
                timer.callback()
            end
        end
    end
    local function createFrame(kind, name, parent)
        local frame = { parent = parent, shown = kind ~= 'Cooldown', hooks = {}, scripts = {} }
        frame.visible = frame.shown and (not parent or parent.visible)
        frames[#frames + 1] = frame
        function frame:IsVisible() return self.visible end
        function frame:IsShown() return self.shown end
        function frame:SetShown(shown)
            self.shown = shown
            for _, child in ipairs(frames) do
                local visible = child.shown and (not child.parent or child.parent.visible)
                if child.visible ~= visible then
                    child.visible = visible
                    local hook = child.hooks[visible and 'OnShow' or 'OnHide']
                    if hook then hook(child) end
                end
            end
        end
        function frame:Show() self:SetShown(true) end
        function frame:Hide() self:SetShown(false) end
        function frame:HookScript(script, callback) self.hooks[script] = callback end
        function frame:SetScript(script, callback) self.scripts[script] = callback end
        function frame:CreateTexture() return createFrame('Texture', nil, self) end
        function frame:CreateFontString() return createFrame('FontString', nil, self) end
        function frame:GetName() return name end
        function frame:GetFrameLevel() return 1 end
        function frame:GetRegions() scans = scans + 1; return self.font end
        function frame:GetCountdownFontString() error('native countdown creation is owned by Blizzard') end
        function frame:GetObjectType() return kind end
        function frame:SetFont(_, size) self.fontSize = size end
        function frame:SetText(value) self.label = value end
        function frame:SetCooldown(start, duration) self.start, self.duration = start * 1000, duration * 1000 end
        function frame:GetCooldownTimes() return self.start, self.duration end
        function frame:SetCooldownFromDurationObject(duration) self:SetCooldown(duration.start, duration.seconds) end
        for _, method in ipairs({ 'SetSize', 'SetFrameLevel', 'SetAllPoints', 'SetTexCoord', 'SetDrawEdge',
            'SetReverse', 'SetPoint', 'SetTextColor', 'SetShadowColor', 'SetShadowOffset', 'SetTexture',
            'SetBackdrop', 'SetBackdropBorderColor', 'SetBlendMode', 'EnableMouse', 'SetAlpha', 'ClearAllPoints' }) do
            frame[method] = function() end
        end
        return frame
    end

    local exists = true
    local e = setmetatable({ UF = {}, DEFAULT_AURA_SIZE = 35, CreateFrame = createFrame,
        IsSecretValue = function() return false end, UnitCanCooperate = function() return true end,
        UnitExists = function() return exists end, UnitAura = function() end, GetIsPreDF = function() return true end,
        ApplyAuraFitToBorderedContainer = function() end, PositionAurasInBorderedContainer = function() end,
        GetAuraButtonBaseDimensions = function() return 35, 35 end, GetTime = function() return 100 end,
        C_Timer = { After = function(delay, callback) makeTimer(delay, callback, false) end,
            NewTicker = function(delay, callback) return makeTimer(delay, callback, true) end },
    }, { __index = _G })
    e._G = e
    e.API = { isV12 = modern, SafeGetNumber = env.ns.API.SafeGetNumber,
        SafeGetAuraDuration = function(_, id)
            if id == 3 then
                return { start = 0, seconds = 0, HasSecretValues = function() return false end,
                    IsZero = function() return true end }
            end
            if id ~= 9 then return { start = 99, seconds = 61 } end
        end }
    e.ns = { API = e.API }
    local make, paint, paintPanel = assert(load(
        part(aura, '-- Function to find the duration text region in a cooldown frame', '-- Constants')
        .. part(aura, 'local function CreateAuraButton', '-- Aura container creation')
        .. part(aura, 'local function UpdateAuraButton', '-- Side-by-side player+target')
        .. '\nreturn CreateAuraButton, UpdateAuraButton, UpdateAuraContainer', 'legacy aura retry', 't', e))()

    local panel = createFrame('Frame', 'AuraPanel')
    panel.containerType, panel.unit, panel.maxAuras = 'Buff', 'target', 1
    local button = make(panel, 1)
    panel.buttons = { button }
    local cooldown = button.Cooldown
    local timed = { auraInstanceID = 1, duration = 61, expirationTime = 160 }
    for _ = 1, 4 do paint(button, timed, 'target', panel) end
    check(activeTimers() == (baseline and 4 or 1), client .. ' unchanged auras retain one retry')
    local retired = timers[1]
    paint(button, nil, 'target', panel)
    for _ = 1, 100 do step() end
    print(('METRIC legacy_aura_retry path=%s removed_callbacks=%d pending=%d'):format(client, retries, activeTimers()))
    check(retries == (baseline and 400 or 0) and activeTimers() == (baseline and 4 or 0),
        client .. ' removed aura retry lifetime')
    if baseline then return end

    panel:Hide()
    paint(button, timed, 'target', panel)
    check(activeTimers() == 0, client .. ' initial inherited hide parks retry')
    panel:Show()
    check(activeTimers() == 1, client .. ' inherited show wakes first attempt')
    local active = timers[#timers]
    local before = scans
    retired.callback()
    check(scans == before and activeTimers() == 1, client .. ' removed callback cannot touch a reused slot')
    paint(button, { auraInstanceID = 2, duration = 61, expirationTime = 160 }, 'focus', panel)
    check(activeTimers() == 1 and not active.cancelled, client .. ' live replacement uses the same layout retry')

    panel:Hide()
    check(activeTimers() == 0 and active.cancelled, client .. ' inherited hide cancels current retry')
    paint(button, timed, 'focus', panel)
    check(activeTimers() == 0, client .. ' hidden refresh does not arm another timer')
    panel:Show()
    before = scans
    active.callback()
    check(scans == before and activeTimers() == 1, client .. ' pre-hide callback cannot act after reshow')
    cooldown.font = createFrame('FontString', nil, cooldown)
    step()
    check(activeTimers() == 0 and cooldown.font.fontSize == 7 and cooldown.font.label == '1m',
        client .. ' late native region uses current unit and existing label styling')
    check(cooldown.font.shown and cooldown.durationText == cooldown.font, client .. ' late text becomes tracked')

    paint(button, nil, 'focus', panel)
    cooldown.font = nil
    paint(button, timed, 'target', panel)
    button:Hide()
    check(activeTimers() == 0, client .. ' owning button hide parks current retry')
    button:Show()
    check(activeTimers() == 1, client .. ' owning button reshow restores retry')
    paint(button, { auraInstanceID = 9 }, 'target', panel)
    check(activeTimers() == 0 and not cooldown.shown, client .. ' untimed replacement retires pending retry')

    paint(button, timed, 'target', panel)
    exists = false
    paintPanel(panel, 'target')
    button:Show()
    check(activeTimers() == 0, client .. ' missing-unit clear does not restart on later show')
    exists = true
    paint(button, timed, 'target', panel)
    paintPanel(panel, 'target')
    button:Show()
    check(activeTimers() == 0, client .. ' unused pooled slot does not restart on later show')

    if modern then
        paint(button, timed, 'target', panel)
        check(activeTimers() == 1, client .. ' timed aura waits for its missing font')
        paint(button, { auraInstanceID = 3 }, 'target', panel)
        check(cooldown.shown and activeTimers() == 0, client .. ' public zero retires the retry without hiding the cooldown')
        panel:Hide()
        panel:Show()
        before = scans
        for _ = 1, 120 do step() end
        check(scans == before and activeTimers() == 0, client .. ' public zero stays parked after panel show')
        paint(button, timed, 'target', panel)
        cooldown.font = createFrame('FontString', nil, cooldown)
        step()
        check(activeTimers() == 0 and cooldown.font.label == '1m', client .. ' timed replacement styles its late font')
    end
end

replayLegacyRetry(false)
replayLegacyRetry(true)

local creations=0
env.Enum={NumericRuleFormatRounding={Up=1,Down=2}}
env.C_StringUtil={CreateNumericRuleFormatter=function()
 creations=creations+1
 return {SetBreakpoints=function(s,r)s.rules=r end,Format=function(s,t)
  local rule=s.rules[1];for _,r in ipairs(s.rules)do if t>=r.threshold then rule=r end end
  if rule.format==''then return ''end
  local v=t/(rule.components and rule.components[1].div or 1)
  v=rule.rounding==1 and math.ceil(v) or math.floor(v)
  return string.format(rule.format,v)
 end}
end}
local formatter=assert(load(part(engine,'local function GetDurationFormatter','local function XSqueeze')..'\nreturn GetDurationFormatter','engine','t',env))()
local a={_fluxAuraTimersUnderMinute=true};local z={}
local f=formatter(a);local normal=formatter(z)
for _,t in ipairs({60,61,90,3600,86400})do check(f:Format(t)=='','engine blanks long duration '..t)end
check(f:Format(59)=='59' and f:Format(9.2)=='10','engine short labels unchanged')
check(normal:Format(90)=='1m','independent engine container keeps long timer')
a._fluxAuraTimersUnderMinute=false;check(formatter(a)==f and f:Format(90)=='1m','live option changes existing bound formatter')
check(creations==2,'formatter owners reused')
state.combat=true;a._fluxAuraTimersUnderMinute=true;formatter(a);check(f:Format(90)=='1m','combat defers formatter mutation')
state.combat=false;formatter(a);check(f:Format(90)=='','out of combat applies pending policy')
check(aura:find('container._fluxAuraTimersUnderMinute = extra.timersUnderMinute == true',1,true),'initial container receives policy')
check(bridge:find('timersUnderMinute = db and db.auraTimersUnderMinute == true or false',1,true)
 and aura:find('frame.BuffContainer._fluxAuraTimersUnderMinute = buffConfig.timersUnderMinute == true',1,true)
 and aura:find('frame.DebuffContainer._fluxAuraTimersUnderMinute = debuffConfig.timersUnderMinute == true',1,true),
 'initial and refreshed target/focus panels share the same policy for helpful and harmful auras')
check(aura:find('button.Cooldown._fluxAuraContainer = parent',1,true),'legacy cooldown linked to owner')
check(engine:find('GetDurationFormatter(container)',engine:find('function UF.SyncEngineAuras',1,true),true),'existing sync updates policy')
check(not options:find('target.targetAuraTimersUnderMinute',1,true) and not options:find('focus.focusAuraTimersUnderMinute',1,true),'per-target/focus duplicate options removed')
check(not raidOptions:find('auraTimersUnderMinute',1,true),'raid no longer declares or resets a second timer setting')

-- Drive the General toggle through the actual options bridge and verify the
-- production aura owners all bind the same group formatter for their client.
local fixtureSource=read('tests/raid_healer_auras.lua')
local boundary=assert(fixtureSource:find('for _,client in ipairs({"retail","forever"})do',1,true))
local fixture=assert(load(fixtureSource:sub(1,boundary-1)..'\nreturn Fixture','actual-party-aura-fixture','t',_G))()
local apply=part(bridge,'function FluxUnitFrames_ApplyAuraLayoutFromDB','function FluxUnitFrames_ApplyOptionsFromDB')
for _,client in ipairs({'live','forever','classic','classic_era','classic_anniversary'}) do
    local native=client=='live' or client=='forever'
    local e,module,party,_,_,_,createUnit=fixture(native,nil,nil,client)
    local compact,raid=createUnit('party2'),createUnit('raid1')
    local unitDb={auraTimersUnderMinute=false}
    e.FluxOptions.GetUnitFrameDB=function()return unitDb end
    e.raidDB.auraTimersUnderMinute=true
    e.Enum.NumericRuleFormatRounding=env.Enum.NumericRuleFormatRounding
    e.C_StringUtil=env.C_StringUtil
    e.ns=e.addonNS
    local deferred
    e.ns.UnitFrames={DeferProtected=function(_,callback)deferred=callback end}
    e.general={}
    e.GetDB=function()return unitDb end
    assert(load(apply,'actual-aura-refresh','t',e))()
    e.AfterAuraOptionsChange=e.FluxUnitFrames_ApplyAuraLayoutFromDB
    assert(load(general,'actual-general-control','t',e))()
    local control=e.general.auraTimersUnderMinute

    party._fluxPartyMember=true
    for _,frame in ipairs({party,compact,raid}) do check(module.Setup(frame),client..' group owner prepares') end
    local function bound(frame)
        if native then return frame._fluxNativeAuraButtons[1].durationOptions.textFormatter end
        return frame._fluxAuraCorners.buffs[1].Cooldown.countdownFormatter
    end
    local shared=bound(party)
    check(shared and bound(compact)==shared and bound(raid)==shared,client..' all group owners bind the same formatter')
    check(not control.get() and shared:Format(60)=='1m',client..' former raid value does not override General')
    e.restricted=true
    control.set(nil,true)
    check(control.get() and shared:Format(59)=='59' and shared:Format(60)==''
        and shared:Format(61)=='' and shared:Format(3600)=='',client..' one toggle hides every long group countdown')
    check(bound(party)==shared and bound(compact)==shared and bound(raid)==shared,client..' existing timer bindings stay attached')
    e.combat=true;control.set(nil,false)
    check(deferred and shared:Format(90)=='',client..' combat defers the shared formatter update')
    e.combat=false;deferred()
    check(shared:Format(90)=='1m',client..' deferred update restores longer timers')
end
print('PASS '..checks..' unit aura minute-policy checks; native rendering pending')
