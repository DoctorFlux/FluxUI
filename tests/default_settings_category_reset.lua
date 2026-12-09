-- lua tests/default_settings_category_reset.lua
-- The production defaults callbacks and writer run against mock Settings categories.
local root = (arg[0]:match("^(.*)[/\\]") or ".") .. "/../"
local function loadModule(path, env, ns)
    local file = assert(io.open(root .. path, "rb"))
    local source = file:read("*a")
    file:close()
    local chunk
    if setfenv then
        chunk = setfenv(assert(loadstring(source, "@" .. path)), env)
    else
        chunk = assert(load(source, "@" .. path, "t", env))
    end
    chunk("_FluxUI", ns)
end

local checks = 0
local function check(condition, message)
    assert(condition, message)
    checks = checks + 1
end

local function fixture(client)
    local state = { callbacks = {}, frames = {}, timers = {}, combat = false, shown = false,
        bindingResets = 0, nativeBindingResets = 0, allResets = 0, writes = {} }
    local blizzardDefaults = {
        autoclearafk = "0", autolootdefault = "0", camerawatercollision = "1", autodismountflying = "1",
        showtutorials = "1", chatbubblesparty = "0", statustextdisplay = "NONE",
        outline = "0", raidframesdispelindicatortype = "0", raidframesdispelindicatoroverlay = "0",
        statustext = "0", raidframesdisplaypowerbars = "0", profanityfilter = "1", showtimestamps = "%H:%M",
        showtargetoftarget = "0", assistedcombathighlight = "1",
        findyourselfanywhere = "1", findyourselfmodecircle = "1", findyourselfmodeicon = "1",
        findyourselfmodeoutline = "1",
        nameplateinfodisplay = "0", nameplatecastbardisplay = "0",
        nameplatestackingtypes = "0", nameplatesimplifiedtypes = "0",
        nameplateshowall = "0", nameplateshowenemies = "0",
        nameplateshowenemyminions = "0", nameplateshowenemyminus = "0",
        nameplateshowfriendlyplayers = "1", nameplateshowfriendlyplayerminions = "1",
        nameplateshowfriendlynpcs = "1", nameplateshowoffscreen = "1",
        nameplateshowonlynameforfriendlyplayerunits = "1", nameplateuseclasscolorforfriendlyplayerunitnames = "0",
        nameplatesize = "1", nameplateaurascale = "1.2", nameplatestyle = "1", nameplatedebuffpadding = "8",
        nameplatemaxdistance = "20",
        nameplateshowclasscolor = "0", nameplateshowfriendlyclasscolor = "1",
    }
    local values = {}
    for variable, value in pairs(blizzardDefaults) do values[variable] = value end
    state.values = values
    state.bits = {
        nameplateinfodisplay = {}, nameplatecastbardisplay = {},
        nameplatestackingtypes = { [2] = true },
        nameplatesimplifiedtypes = { [3] = true, [4] = true },
    }

    local classic = client == "classic" or client == "classic_era" or client == "classic_anniversary"
    state.classic = classic
    state.hasClassColorRow = client == "forever" or client == "classic_era" or client == "classic_anniversary"
    state.hasAutoDismount = client == "live" or client == "classic" or client == "classic_anniversary"
    state.hasClassicDispelRows = client == "classic_era" or client == "classic_anniversary"
    state.gearVisibility = { helm = false, cloak = false }
    state.modifiedClicks = { AUTOLOOTTOGGLE = "ALT", PICKUPACTION = "CTRL", MOUSEOVERCAST = "ALT" }
    if classic then values.findyourselfmodeoutline = nil end
    local details = { key = client, isAnyClassic = classic, isRetail = not classic,
        isPostDF = not classic, isCamelot = client == "forever", isForever = client == "forever" }
    local env = setmetatable({
        FLUX_API = details, SlashCmdList = {}, print = function() end,
        geterrorhandler = function() return error end,
        InCombatLockdown = function() return state.combat end,
        GetCurrentBindingSet = function() return 1 end,
        GetModifiedClick = function(action) return state.modifiedClicks[action] end,
        SetModifiedClick = function(action, key) state.modifiedClicks[action] = key end,
        ShowingHelm = function() return state.gearVisibility.helm end,
        ShowingCloak = function() return state.gearVisibility.cloak end,
        ShowHelm = function(value) state.gearVisibility.helm = value end,
        ShowCloak = function(value) state.gearVisibility.cloak = value end,
        GetPhysicalScreenSize = function() return 1920, 1080 end,
        UnitName = function() return "Fixture" end,
        GetRealmName = function() return "Realm" end,
        FluxUI_DB = {
            accountDefaultsApplied = true, characters = { ["Fixture-Realm"] = true },
            nameplateAppearance = { healthText = { CurrentHealthPercent = false, CurrentHealthValue = false } },
        },
        Enum = {
            BindingSet = { Default = 0, Account = 1, Character = 2 },
            NamePlateInfoDisplay = { CurrentHealthPercent = 1, CurrentHealthValue = 2, RarityIcon = 3 },
            NamePlateCastBarDisplay = { SpellName = 1 },
            NamePlateStackType = { Enemy = 1, Friendly = 2 },
            NamePlateSimplifiedType = { Minion = 1, MinusMob = 2, FriendlyPlayer = 3, FriendlyNpc = 4 },
            RaidDispelDisplayType = { Disabled = 0, DispellableByMe = 1, DisplayAll = 2 },
        },
        EventRegistry = {},
    }, { __index = _G })
    env._G = env
    env.C_Timer = { After = function(_, fn) state.timers[#state.timers + 1] = fn end }
    env.CreateFrame = function()
        local frame = { events = {}, scripts = {}, shown = true }
        function frame:RegisterEvent(event) self.events[event] = true end
        function frame:UnregisterEvent(event) self.events[event] = nil end
        function frame:SetScript(script, fn) self.scripts[script] = fn end
        function frame:GetScript(script) return self.scripts[script] end
        function frame:IsShown() return self.shown end
        function frame:Show() self.shown = true end
        function frame:Hide() self.shown = false end
        state.frames[#state.frames + 1] = frame
        return frame
    end
    function env.EventRegistry:RegisterCallback(event, fn, owner)
        state.callbacks[event] = { fn = fn, owner = owner }
    end
    env.KeybindListener = {
        ResetBindingsToDefault = function()
            state.nativeBindingResets = state.nativeBindingResets + 1
        end,
    }
    env.hooksecurefunc = function(owner, method, callback)
        assert(owner == env.KeybindListener and method == "ResetBindingsToDefault",
            "only the native keybinding reset method should be hooked")
        local original = owner[method]
        owner[method] = function(...)
            original(...)
            callback(...)
        end
    end

    local function getCVar(variable) return values[variable:lower()] end
    local function setCVar(variable, value)
        local key = variable:lower()
        if values[key] == nil then return false end
        assert(not state.combat, "CVar write during combat")
        values[key] = tostring(value)
        state.writes[key] = (state.writes[key] or 0) + 1
        return true
    end
    env.C_CVar = {
        GetCVar = getCVar, SetCVar = setCVar,
        GetCVarBitfield = function(variable, index) return state.bits[variable:lower()][index] or false end,
        SetCVarBitfield = function(variable, index, enabled)
            assert(not state.combat, "bitfield write during combat")
            state.bits[variable:lower()][index] = enabled
        end,
    }
    env.GetCVar, env.FluxGetCVar = getCVar, getCVar
    env.SetCVar, env.FluxSetCVar = setCVar, setCVar

    local panel = { settings = {}, hideHooks = {} }
    env.SettingsPanel = panel
    function panel:IsShown() return state.shown end
    function panel:GetCurrentCategory() return state.currentCategory end
    function panel:HookScript(script, fn)
        assert(script == "OnHide")
        self.hideHooks[#self.hideHooks + 1] = fn
    end
    local settings, categories = {}, {}
    env.Settings = { CategorySet = { Game = 1, AddOns = 2 } }
    function env.Settings.GetCategory(name) return categories[name] end
    function env.Settings.GetSetting(variable) return settings[variable] end
    function env.Settings.SetValue(variable, value)
        settings[variable]:SetValue(value)
    end
    local settingGetters = {
        PROXY_SHOW_HELM = env.ShowingHelm,
        PROXY_SHOW_CLOAK = env.ShowingCloak,
    }
    local settingSetters = {
        PROXY_SHOW_HELM = env.ShowHelm,
        PROXY_SHOW_CLOAK = env.ShowCloak,
        AUTOLOOTTOGGLE = function(value) env.SetModifiedClick("AUTOLOOTTOGGLE", value) end,
        PICKUPACTION = function(value) env.SetModifiedClick("PICKUPACTION", value) end,
    }
    local function category(id, name, parent, addon)
        local result = {
            GetID = function() return id end,
            GetName = function() return name end,
            GetParentCategory = function() return parent end,
            GetCategorySet = function() return addon and env.Settings.CategorySet.AddOns or env.Settings.CategorySet.Game end,
        }
        categories[name] = result
        return result
    end
    local function register(owner, ...)
        for i = 1, select("#", ...) do
            local variable = select(i, ...)
            local setting = {
                GetVariable = function() return variable end,
                ConvertValueInternal = function(_, value) return value end,
            }
            local getValue = settingGetters[variable]
            local setValue = settingSetters[variable]
            if getValue then setting.GetValue = getValue end
            if setValue then setting.SetValue = function(_, value) setValue(value) end end
            settings[variable] = setting
            panel.settings[setting] = owner
        end
    end

    env.CONTROLS_LABEL = "Steuerung"
    env.INTERFACE_LABEL = "Benutzeroberfläche"
    env.SOCIAL_LABEL = "Kontakte"
    env.COMBAT_LABEL = "Kampf"
    env.ACTIONBARS_LABEL = "Aktionsleisten"
    env.NAMEPLATE_OPTIONS_LABEL = "Namensplaketten"
    state.controls = category(10, env.CONTROLS_LABEL)
    state.interface = category(20, env.INTERFACE_LABEL)
    state.social = category(30, env.SOCIAL_LABEL)
    state.combatCategory = category(40, env.COMBAT_LABEL)
    state.advanced = category(41, "Erweitert", state.combatCategory)
    state.bindings = category(50, "Tastaturbelegung")
    state.addon = category(60, "Drittanbieter-Optionen", nil, true)
    state.nameplates = category(70, env.NAMEPLATE_OPTIONS_LABEL)
    state.actionBars = category(80, env.ACTIONBARS_LABEL)
    panel.keybindingsCategory = state.bindings
    env.Settings.INTERFACE_CATEGORY_ID = state.interface:GetID()
    env.Settings.SOCIAL_CATEGORY_ID = state.social:GetID()
    if not classic then env.Settings.NAMEPLATE_OPTIONS_CATEGORY_ID = state.nameplates:GetID() end
    env.Settings.ACTION_BAR_CATEGORY_ID = state.actionBars:GetID()
    register(state.controls, "autoClearAFK", "autoLootDefault", "cameraWaterCollision", "AUTOLOOTTOGGLE")
    if state.hasAutoDismount then register(state.controls, "autoDismountFlying") end
    register(state.interface, "showTutorials", "chatBubblesParty", "PROXY_STATUS_TEXT",
        "raidFramesDisplayPowerBars", "Outline")
    if classic then register(state.interface, "PROXY_SHOW_HELM", "PROXY_SHOW_CLOAK") end
    if state.hasClassicDispelRows or not classic then
        register(state.interface, "raidFramesDispelIndicatorType", "raidFramesDispelIndicatorOverlay")
    end
    register(state.social, "profanityFilter", "showTimestamps")
    register(state.combatCategory, "showTargetOfTarget", "PROXY_SELF_HIGHLIGHT", "MOUSEOVERCAST")
    register(state.actionBars, "PICKUPACTION")
    register(state.advanced, "assistedCombatHighlight")
    register(state.nameplates, "UNIT_NAMEPLATES_INFO_DISPLAY", "UNIT_NAMEPLATES_ENABLE_STACKING",
        "UNIT_NAMEPLATES_SIMPLIFIED", "nameplateShowAll", "nameplateShowEnemies",
        "nameplateShowEnemyMinions", "nameplateShowEnemyMinus", "nameplateShowFriendlyPlayers",
        "nameplateShowFriendlyPlayerMinions", "nameplateShowFriendlyNpcs", "nameplateShowOffscreen",
        "nameplateSize", "nameplateAuraScale", "nameplateStyle", "nameplateDebuffPadding")
    if not classic then
        register(state.nameplates, "nameplateShowOnlyNameForFriendlyPlayerUnits",
            "nameplateUseClassColorForFriendlyPlayerUnitNames")
    else
        register(state.nameplates, "nameplateMaxDistance")
    end
    if state.hasClassColorRow then
        register(state.nameplates, "UNIT_NAMEPLATES_CLASS_COLOR")
    end

    function state.event(event)
        for _, frame in ipairs(state.frames) do
            local handler = frame.scripts.OnEvent
            if handler and frame.events[event] then handler(frame, event) end
        end
    end
    function state.tick()
        local timers = state.timers
        state.timers = {}
        for _, callback in ipairs(timers) do callback() end
        for _, frame in ipairs(state.frames) do
            if frame.shown and frame.scripts.OnUpdate then frame.scripts.OnUpdate(frame) end
        end
    end
    function state.activeUpdateFrames()
        local count = 0
        for _, frame in ipairs(state.frames) do
            if frame.shown and frame.scripts.OnUpdate then count = count + 1 end
        end
        return count
    end
    function state.hide()
        state.shown = false
        for _, fn in ipairs(panel.hideHooks) do fn(panel) end
        state.tick()
        state.tick()
    end
    function state.reset(owner)
        state.currentCategory = owner
        for setting, settingOwner in pairs(panel.settings) do
            if settingOwner == owner then
                local variable = setting:GetVariable():lower()
                values[variable] = blizzardDefaults[variable]
                if variable == "proxy_status_text" then
                    values.statustextdisplay, values.statustext = "NONE", "0"
                end
            end
        end
        local event = assert(state.callbacks["Settings.CategoryDefaulted"])
        event.fn(event.owner, owner)
    end
    function state.resetAll()
        local event = assert(state.callbacks["Settings.Defaulted"])
        event.fn(event.owner)
    end
    function state.resetBindings()
        env.KeybindListener:ResetBindingsToDefault()
    end

    local ns = { Flux = { Client = details } }
    env.Flux = ns.Flux
    loadModule("BlizzardSettings/Write.lua", env, ns)
    loadModule("BlizzardSettings/Raid.lua", env, ns)
    loadModule("BlizzardSettings/Nameplates.lua", env, ns)
    loadModule("FluxDefaultSettings.lua", env, ns)
    local defaults = env.FluxDefaultSettings
    defaults.PrepareAccountBindingBootstrap = function() return false end
    defaults.VerifyPostLoginDefaults = function() end
    defaults.ApplyKeybinds = function(onComplete)
        assert(not state.combat, "binding reset during combat")
        state.bindingResets = state.bindingResets + 1
        if type(onComplete) == "function" then onComplete(true, 1) end
        return true
    end
    defaults.ApplyCVarsOnly = function()
        state.allResets = state.allResets + 1
        return true
    end
    defaults.ApplyChatSettings = function() end
    state.event("PLAYER_LOGIN")
    state.tick()
    return state
end

for _, client in ipairs({ "live", "forever", "classic", "classic_era", "classic_anniversary" }) do
    local s = fixture(client)
    local cv = s.values

    s.reset(s.controls)
    check(cv.autoclearafk == "0", client .. ": writes wait for the native reset callback to finish")
    s.tick()
    check(cv.autoclearafk == "1" and cv.autolootdefault == "1" and cv.camerawatercollision == "0",
        client .. ": Controls resets its registered options")
    check(cv.showtutorials == "1" and cv.profanityfilter == "1" and s.bindingResets == 0 and s.allResets == 0,
        client .. ": Controls preserves other categories and bindings")
    check(cv.autodismountflying == (s.hasAutoDismount and "0" or "1"),
        client .. ": Controls disables auto dismount only where the client registers it")
    check(s.modifiedClicks.AUTOLOOTTOGGLE == "SHIFT" and s.modifiedClicks.PICKUPACTION == "CTRL"
        and not s.gearVisibility.helm and not s.gearVisibility.cloak,
        client .. ": Controls restores only its registered modified click")

    s.reset(s.interface)
    s.reset(s.social)
    s.tick()
    check(cv.showtutorials == "0" and cv.chatbubblesparty == "1",
        client .. ": Interface restores its direct options")
    check(cv.statustextdisplay == "BOTH" and cv.statustext == "1",
        client .. ": Interface restores both backing values of the status-text proxy")
    check(cv.raidframesdisplaypowerbars == (s.classic and "1" or "0"),
        client .. ": registered raid defaults respect the protected CVar policy")
    check(cv.outline == "2" and s.gearVisibility.helm == s.classic and s.gearVisibility.cloak == s.classic,
        client .. ": Interface restores Outline and the supported native character display proxies")
    check(cv.raidframesdispelindicatortype == (s.hasClassicDispelRows and "1" or "0")
        and cv.raidframesdispelindicatoroverlay == (s.hasClassicDispelRows and "1" or "0"),
        client .. ": Interface restores the registered Classic dispel indicator and overlay")
    check(cv.findyourselfanywhere == "1" and s.modifiedClicks.PICKUPACTION == "CTRL",
        client .. ": Interface leaves the Combat proxy and Action Bars modifier alone")
    check(cv.profanityfilter == "0" and cv.showtimestamps == "none" and s.allResets == 0,
        client .. ": rapid Social reset keeps its own scoped work")

    s.reset(s.combatCategory)
    s.tick()
    check(cv.showtargetoftarget == "1" and cv.assistedcombathighlight == "1",
        client .. ": parent category preserves the registered child option")
    check(cv.findyourselfanywhere == "0" and cv.findyourselfmodecircle == "0"
        and cv.findyourselfmodeicon == "0" and (s.classic or cv.findyourselfmodeoutline == "0")
        and s.modifiedClicks.MOUSEOVERCAST == "ALT",
        client .. ": Combat restores the active self-highlight backing values and preserves mouseover casting")
    s.reset(s.advanced)
    s.tick()
    check(cv.assistedcombathighlight == "0",
        client .. ": child category restores its own registered option")

    s.reset(s.actionBars)
    s.tick()
    check(s.modifiedClicks.PICKUPACTION == "SHIFT" and s.modifiedClicks.AUTOLOOTTOGGLE == "SHIFT"
        and s.modifiedClicks.MOUSEOVERCAST == "ALT",
        client .. ": Action Bars restores only its own modified click")

    cv.nameplateshowself = "1"
    s.shown = true
    s.reset(s.nameplates)
    s.tick()
    check(cv.nameplateaurascale == "1.2" and cv.nameplateshowoffscreen == "1"
        and not s.bits.nameplateinfodisplay[1] and s.bits.nameplatestackingtypes[2],
        client .. ": Nameplates waits for the native Settings preview to close")
    s.hide()
    check(cv.nameplateshowall == "1" and cv.nameplateshowenemies == "1"
        and cv.nameplateshowenemyminions == "1" and cv.nameplateshowenemyminus == "1",
        client .. ": Nameplates shows all selected enemy types")
    check(cv.nameplateshowfriendlyplayers == "0" and cv.nameplateshowfriendlyplayerminions == "0"
        and cv.nameplateshowfriendlynpcs == "0" and cv.nameplateshowoffscreen == "0",
        client .. ": Nameplates hides friendly and offscreen units")
    check(cv.nameplateshowonlynameforfriendlyplayerunits == (s.classic and "1" or "0")
        and cv.nameplateuseclasscolorforfriendlyplayerunitnames == (s.classic and "0" or "1"),
        client .. ": Nameplates applies friendly name settings when the client registers them")
    check(cv.nameplatesize == "2" and tonumber(cv.nameplateaurascale) == 1
        and cv.nameplatestyle == "2" and cv.nameplatedebuffpadding == "0",
        client .. ": Nameplates applies Medium, 100 percent, Block and zero padding")
    check(cv.nameplatemaxdistance == (s.classic and "41" or "20"),
        client .. ": Nameplates applies 41 yards only to the Classic distance control")
    check(s.bits.nameplatestackingtypes[1] and not s.bits.nameplatestackingtypes[2]
        and s.bits.nameplatesimplifiedtypes[1] and s.bits.nameplatesimplifiedtypes[2]
        and not s.bits.nameplatesimplifiedtypes[3] and not s.bits.nameplatesimplifiedtypes[4],
        client .. ": Nameplates stacks only enemies and simplifies only minions and minor enemies")
    check(cv.nameplateshowclasscolor == (s.hasClassColorRow and "1" or "0")
        and cv.nameplateshowfriendlyclasscolor == (s.hasClassColorRow and "0" or "1"),
        client .. ": Nameplates restores enemy-only bar colors when the client registers that control")
    check(s.bits.nameplateinfodisplay[1] and s.bits.nameplateinfodisplay[2]
        and s.bits.nameplateinfodisplay[3] and s.bits.nameplatecastbardisplay[1] == nil,
        client .. ": Nameplates restores saved-off health fields and preserves the unregistered cast mask")
    check(cv.nameplateshowself == "1" and cv.showtargetoftarget == "1" and cv.profanityfilter == "0",
        client .. ": Nameplates preserves personal resource display, Combat and Social")
    s.event("PLAYER_ENTERING_WORLD")
    s.tick()
    check(s.bits.nameplateinfodisplay[1] and s.bits.nameplateinfodisplay[2],
        client .. ": the next zone retains the restored health text defaults")

    local writes = s.writes.profanityfilter
    s.reset(s.addon)
    s.tick()
    check(s.allResets == 0 and s.bindingResets == 0 and s.writes.profanityfilter == writes,
        client .. ": unrelated addon reset never triggers a global fallback")

    s.shown = true
    s.reset(s.bindings)
    check(s.bindingResets == 0, client .. ": Keybindings waits for Blizzard's reset callback to finish")
    s.tick()
    check(s.shown and s.bindingResets == 1 and s.allResets == 0,
        client .. ": Keybindings restores the template while Options is open")

    s.combat = true
    s.reset(s.bindings)
    s.tick()
    check(s.bindingResets == 1, client .. ": explicit binding reset defers through combat")
    s.combat = false
    s.event("PLAYER_REGEN_ENABLED")
    s.tick()
    check(s.shown and s.bindingResets == 2 and s.allResets == 0,
        client .. ": combat exit restores the Keybindings template while Options stays open")

    s.event("UPDATE_BINDINGS")
    s.tick()
    check(s.bindingResets == 2, client .. ": an ordinary binding update never reapplies defaults")

    s.resetBindings()
    check(s.nativeBindingResets == 1 and s.bindingResets == 2,
        client .. ": the dedicated native binding reset finishes before Flux reapplies")
    s.tick()
    check(s.shown and s.bindingResets == 3 and s.allResets == 0,
        client .. ": the dedicated keybinding confirmation restores the template while Options is open")

    s.resetAll()
    check(s.bindingResets == 3 and s.allResets == 0,
        client .. ": All Settings waits for Blizzard's full reset callback to finish")
    s.tick()
    check(s.shown and s.bindingResets == 4 and s.allResets == 0,
        client .. ": All Settings restores bindings immediately and defers CVar writes")
    s.hide()
    check(s.bindingResets == 4 and s.allResets == 1,
        client .. ": closing after All Settings flushes CVars without replaying bindings")
end

for _, client in ipairs({ "live", "forever" }) do
    local s = fixture(client)
    local idleUpdateFrames = s.activeUpdateFrames()
    s.shown = true
    s.reset(s.controls)
    s.reset(s.social)
    s.tick()
    check(s.values.autolootdefault == "0" and s.values.profanityfilter == "1",
        client .. ": writes wait while Settings previews are open")
    s.combat = true
    s.hide()
    check(s.values.autolootdefault == "0" and s.values.profanityfilter == "1",
        client .. ": closing Settings during combat leaves both writes queued")
    s.combat = false
    s.event("PLAYER_REGEN_ENABLED")
    s.tick()
    check(s.values.autolootdefault == "1" and s.values.profanityfilter == "0",
        client .. ": panel close and combat exit flush both category requests")
    check(s.activeUpdateFrames() == idleUpdateFrames,
        client .. ": the completed reset adds no idle frame updates")

    s.shown = true
    s.reset(s.social)
    s.tick()
    s.hide()
    check(s.values.profanityfilter == "0" and s.activeUpdateFrames() == idleUpdateFrames,
        client .. ": an ordinary panel close flushes the reset without a combat event")
end

print(("Default settings category resets: %d checks passed"):format(checks))
