-- Preserve native menu callback ownership and protected-gear tooltip behavior.
local function read(path)
    local f = assert(io.open(path, "rb")); local s = f:read("*a"):gsub("\r\n", "\n"); f:close(); return s
end
local checks = 0
local function check(ok, message) assert(ok, message); checks = checks + 1 end
local micro = read(arg and arg[1] or "MicroMenu/FluxMicroMenu.lua")
local a = assert(micro:find("local fluxSkipUpdateMicroButtonsHook", 1, true))
local b = assert(micro:find("-- Public API to force a full rebuild", a, true))
local microHook = micro:sub(a, b - 1)
local function microCase(branch, source)
    local modern = branch == "live" or branch == "forever"
    local client = { isRetail = modern, isPostDF = modern, isForever = branch == "forever", isCamelot = branch == "forever" }
    local hooks = 0
    local env = { Flux = { Client = client }, FLUX_API = client, UpdateMicroButtons = function() end,
        hooksecurefunc = function() hooks = hooks + 1 end }
    assert(load(source or microHook, "@native-micro-hook", "t", env))()
    check(hooks == (modern and 0 or 1), branch .. ": native secure menu refresh is free of addon hooks on modern clients")
end

local stockMenuStart = assert(micro:find('local FluxHiddenParent = CreateFrame("Frame", "FluxHiddenParent"', 1, true))
local stockMenuEnd = assert(micro:find("-- 3. Dynamic Discovery", stockMenuStart, true))
local stockMenu = micro:sub(stockMenuStart, stockMenuEnd - 1)
local function stockMicroMenuCase(client, vmWorks)
    local lockdown, restricted, alpha, denyAlphaRead = true, false, 1, false
    local directWrites, restrictedWrites, unsubscribes, handlers = 0, 0, 0, 0
    local forever = client.isForever or client.isCamelot
    local container = { GetAlpha = function()
        if denyAlphaRead then error("alpha getter denied") end
        return alpha
    end }
    function container:UnregisterAllEvents() unsubscribes = unsubscribes + 1 end
    function container:SetAlpha(value)
        alpha = value
        if restricted then restrictedWrites = restrictedWrites + 1 else directWrites = directWrites + 1 end
    end
    local env = setmetatable({ BUTTONS_TO_HIDE = {}, FluxMicroMenu = {}, MicroMenuContainer = container,
        InCombatLockdown = function() return lockdown end,
        CreateFrame = function(_, _, _, template)
            if not template then return { Hide = function() end } end
            assert(template == "SecureHandlerBaseTemplate" and vmWorks and not lockdown)
            handlers = handlers + 1
            local refs = {}
            return { SetFrameRef = function(_, key, frame) refs[key] = frame end,
                GetFrameRef = function(_, key) return refs[key] end, Execute = function() end }
        end,
        Flux = { Client = client, Restricted = {
            PagingWorks = function() return vmWorks end,
            ExecutePaging = function(header, snippet)
                assert(not lockdown)
                restricted = true
                assert(load(snippet, "@stock-micro-menu-alpha", "t", { self = header }))()
                restricted = false
            end,
        } } }, { __index = _G })
    local hide = assert(load(stockMenu .. "\nreturn DisableBlizzardLayout", "@stock-micro-menu", "t", env))()
    hide()
    check(env.FluxMicroMenu.needsUpdate and restrictedWrites == 0 and directWrites == 0 and unsubscribes == 0,
        "stock micro menu waits until combat ends")
    lockdown = false
    hide()
    if forever then
        check(unsubscribes == 0 and directWrites == 0, "Forever keeps Blizzard's default anchor events and base setters")
        check(restrictedWrites == (vmWorks and 1 or 0) and alpha == (vmWorks and 0 or 1),
            "Forever only suppresses container alpha using the available restricted path")
        hide()
        check(restrictedWrites == (vmWorks and 1 or 0) and handlers == (vmWorks and 1 or 0),
            "a transparent Forever container reuses the existing presentation handler")
        alpha = 1
        hide()
        check(restrictedWrites == (vmWorks and 2 or 0) and handlers == (vmWorks and 1 or 0),
            "the same handler reapplies suppression if native presentation changes")
        if vmWorks then
            alpha, denyAlphaRead = 1, true
            hide()
            check(alpha == 0 and restrictedWrites == 3 and directWrites == 0,
                "a denied alpha getter still uses the restricted presentation writer")
        end
    else
        check(unsubscribes == 1 and directWrites == 1 and restrictedWrites == 0 and alpha == 0,
            "other clients retain the stock micro menu policy")
    end
end
stockMicroMenuCase({ isForever = true }, true)
stockMicroMenuCase({ isCamelot = true }, true)
stockMicroMenuCase({ isForever = true }, false)
stockMicroMenuCase({ isRetail = true }, true)
stockMicroMenuCase({ isAnyClassic = true }, false)

local tooltipSource = read("Respec/FluxRespec_GearSetTooltip.lua")
local function tooltipCase(processors)
    local env = setmetatable({}, { __index = _G }); env._G = env
    local hooks, pre, posts, nativeCalls, cleared, added = {}, {}, {}, 0, 0, 0
    local merchant, protected = true, true
    local tip = { IsForbidden = function() return false end, Show = function() end,
        AddLine = function() added = added + 1 end, HookScript = function() end }
    env.GameTooltip = tip
    env.GameTooltip_OnTooltipAddMoney = function() nativeCalls = nativeCalls + 1; return "native return" end
    local original = env.GameTooltip_OnTooltipAddMoney
    env.GameTooltip_ClearMoney = function() cleared = cleared + 1 end
    env.CreateColor = function() return { GetRGB = function() return 1, 0, 0 end } end
    env.CreateFrame = function() return { RegisterEvent = function() end, SetScript = function() end } end
    env.hooksecurefunc = function(name, fn) hooks[name] = fn end
    env.Enum = { TooltipDataLineType = { SellPrice = 1 }, TooltipDataType = { Item = 2 } }
    if processors then env.TooltipDataProcessor = {
        AddLinePreCall = function(kind, fn) pre[kind] = fn end,
        AddTooltipPostCall = function(kind, fn) posts[kind] = fn end,
    } end
    local lock = { MESSAGE = "Protected gear", ResolveBagSlotFromTooltip = function() return 0, 1 end,
        IsSlotProtected = function() return protected end, IsMerchantSellContext = function() return merchant end }
    env.FluxRespec = { GearSetLock = lock }
    assert(load(tooltipSource, "@gear-tooltip", "t", env))()
    lock.InstallTooltipHooks(); lock.InstallTooltipHooks()
    check(env.GameTooltip_OnTooltipAddMoney == original, "native money callback identity never replaced")
    if processors then
        check(pre[1] and posts[2] and not hooks.GameTooltip_OnTooltipAddMoney, "modern tooltip processors own filtering")
        check(pre[1](tip, {}) == true and added == 1, "protected merchant sell price replaced with protection line")
        protected = false; check(pre[1](tip, {}) == false, "unprotected gear keeps native sell-price line")
        protected, merchant = true, false; check(pre[1](tip, {}) == false, "non-merchant tooltip remains intact")
    else
        check(hooks.GameTooltip_OnTooltipAddMoney, "legacy money filtering remains available")
        check(original(tip, 25) == "native return", "native callback return preserved")
        hooks.GameTooltip_OnTooltipAddMoney(tip, 25)
        check(nativeCalls == 1 and cleared == 1 and added == 1, "legacy protected price removed after native display")
        protected = false; hooks.GameTooltip_OnTooltipAddMoney(tip, 25)
        check(cleared == 1 and added == 1, "legacy unprotected money remains unchanged")
    end
end
-- Exercise the real options Escape code. Registering an addon handler sorts
-- Blizzard's shared secure entries; even a late priority is unsafe there.
local shellSource = read("AddonOptions/FluxOptionsShell.lua")
local escapeStart = assert(shellSource:find("local escapeInstalled = false", 1, true))
local escapeEnd = assert(shellSource:find("function Shell:EnsureFrame()", escapeStart, true))
local escapeSource = shellSource:sub(escapeStart, escapeEnd - 1)
local function optionsEscapeCase(branch)
    local registrations, bindings, clears, hides, combat, menuOpen = 0, 0, 0, 0, false, false
    local frames = {}
    local frame = { shown = true }
    function frame:IsShown() return self.shown end
    local shell = { frame = frame }
    function shell:Hide() hides = hides + 1; self.frame.shown = false end
    local env = setmetatable({ Shell = shell, UISpecialFrames = {"OtherAddon", "FluxUIOptionsFrame"},
        GameMenuEscPriority = {AddOnPost2=10,World=11},
        RegisterGameMenuEscHandler = function() registrations = registrations + 1 end,
        InCombatLockdown = function() return combat end,
        SetOverrideBindingClick = function(owner, priority, key, button, click)
            check(not combat and owner == frame and priority and key == "ESCAPE"
                and button == "FluxUIOptionsEscapeButton" and click == "LeftButton", branch..": options-only Escape binding")
            bindings = bindings + 1
        end,
        ClearOverrideBindings = function(owner) check(owner == frame, "only options bindings cleared"); clears = clears + 1 end,
        Menu = {GetManager = function() return {HandleESC = function() local open=menuOpen;menuOpen=false;return open end} end},
        CreateFrame = function(kind, name, parent)
            local f = {events={},scripts={}}
            function f:SetSize() end; function f:SetPoint() end; function f:EnableMouse() end
            function f:SetScript(key, fn) self.scripts[key] = fn end
            function f:RegisterEvent(event) self.events[event] = true end
            function f:UnregisterEvent(event) self.events[event] = nil end
            frames[#frames+1] = f
            return f
        end,
    }, {__index=_G})
    env._G = env
    local install, arm, disarm = assert(load(escapeSource.."\nreturn InstallEscapeClose, ArmEscapeBinding, DisarmEscapeBinding", "@options-escape", "t", env))()
    install(frame); install(frame)
    check(registrations == 0, branch..": options never modifies Blizzard's Escape handler table")
    check(#frames == 1 and shell._escapeBinding, branch..": one reusable Escape button")
    check(#env.UISpecialFrames == 1 and env.UISpecialFrames[1] == "OtherAddon", branch..": unrelated special frames preserved")
    arm(frame)
    menuOpen = true; frames[1].scripts.OnClick()
    check(hides == 0 and not menuOpen, branch..": dropdown consumes first Escape")
    frames[1].scripts.OnClick();disarm(frame)
    check(hides == 1 and bindings == 1 and clears == 1, branch..": options closes and restores native Escape")
    combat = true;frame.shown = true;arm(frame)
    check(bindings == 1 and frames[2].events.PLAYER_REGEN_ENABLED, branch..": combat defers binding changes")
    combat = false;frames[2].scripts.OnEvent(frames[2])
    check(bindings == 2 and not frames[2].events.PLAYER_REGEN_ENABLED, branch..": deferred binding restored once")
    combat = true;arm(frame);frame.shown = false;disarm(frame)
    check(frames[2].events.PLAYER_REGEN_ENABLED, branch..": combat close retains pending cleanup")
    combat = false;frames[2].scripts.OnEvent(frames[2])
    check(bindings == 2 and clears == 2 and not frames[2].events.PLAYER_REGEN_ENABLED, branch..": hidden options clears Escape after combat")
end
for _, branch in ipairs({ "live", "classic_era", "classic_anniversary", "classic", "forever" }) do
    microCase(branch); tooltipCase(true); tooltipCase(false); optionsEscapeCase(branch)
end
local old = microHook:gsub('Flux.Client.isRetail and Flux.Client.isPostDF', 'Flux.Client.isForever')
    :gsub('FLUX_API.isRetail and FLUX_API.isPostDF', 'FLUX_API.isForever')
check(not pcall(microCase, "live", old), "negative control rejects Forever-only menu protection")
print("Native menu/input ownership: " .. checks .. " checks; five client models; negative control passed")
