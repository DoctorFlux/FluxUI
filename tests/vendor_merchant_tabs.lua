-- Replay the bundled SecureTabs merchant lifecycle with the pinned template contracts.
local source = arg and arg[1] or "libs/SecureTabs-2.0/SecureTabs-2.0.lua"
local restockSource = arg and arg[2] or "Inventory/Restock/Vendor/FluxVendorRestockPanel.lua"
local checks = 0

local function check(value, label)
    assert(value, label)
    checks = checks + 1
end

local function boot(project)
    local env = setmetatable({}, { __index = _G })
    env._G = env
    env.WOW_PROJECT_MAINLINE = 1
    env.WOW_PROJECT_CLASSIC = 2
    env.WOW_PROJECT_BURNING_CRUSADE_CLASSIC = 5
    env.WOW_PROJECT_MISTS_CLASSIC = 19
    env.WOW_PROJECT_CAMELOT = 20
    env.WOW_PROJECT_ID = project
    local classic = project == 2 or project == 5 or project == 19
    local nativeTemplate = classic and "CharacterFrameTabButtonTemplate" or "PanelTabButtonTemplate"
    local lib = {}
    env.LibStub = { NewLibrary = function() return lib end }
    env.tinsert = table.insert
    env.SOUNDKIT = { IG_CHARACTER_INFO_TAB = 1 }
    env.PlaySound = function() end
    env.CallErrorHandler = error
    env.hooksecurefunc = function(name, hook)
        local original = env[name]
        env[name] = function(...)
            original(...)
            hook(...)
        end
    end

    local methods = {}
    function methods:GetName() return self.name end
    function methods:GetParent() return self.parent end
    function methods:SetParent(parent)
        if self.parent then self.parent.children[self] = nil end
        self.parent = parent
        if parent then parent.children[self] = true end
    end
    function methods:GetFrameLevel() return self.level end
    function methods:SetFrameLevel(level) self.level = level end
    function methods:SetPoint(...) self.anchor = { ... } end
    function methods:SetAllPoints(target) self.fill = target end
    function methods:EnableMouse(enabled) self.mouse = enabled end
    function methods:SetText(label) self.label = label end
    function methods:GetText() return self.label end
    function methods:IsEnabled() return self.enabled end
    function methods:SetScript(event, script) self[event] = script end
    function methods:IsShown() return self.shown end
    function methods:IsVisible()
        return self.shown == true and (not self.parent or self.parent:IsVisible())
    end
    local function NotifyVisibility(frame, visible)
        local callback = frame[visible and "OnShow" or "OnHide"]
        if callback then callback(frame) end
        for child in pairs(frame.children) do
            if child.shown then NotifyVisibility(child, visible) end
        end
    end
    function methods:SetShown(shown)
        local wasVisible = self:IsVisible()
        self.shown = not not shown
        local visible = self:IsVisible()
        if visible ~= wasVisible then NotifyVisibility(self, visible) end
    end
    function methods:Show() self:SetShown(true) end
    function methods:Hide() self:SetShown(false) end
    function methods:Click()
        if self.enabled and self.OnClick then self:OnClick() end
    end
    function methods:RegisterEvent(event) self.events[event] = true end
    function methods:UnregisterEvent(event) self.events[event] = nil end
    function methods:GetWidth() return self.width or 300 end
    function methods:SetWidth(width) self.width = width end
    function methods:SetHeight(height) self.height = height end
    local function noop() end
    for _, method in ipairs({ "RegisterForDrag", "SetSize", "SetScrollChild", "SetVerticalScroll", "SetWordWrap",
        "SetNonSpaceWrap", "SetJustifyH" }) do
        methods[method] = noop
    end
    function methods:CreateFontString() return env.CreateFrame("FontString", nil, self) end

    env.CreateFrame = function(_, name, parent, template)
        name = name and parent and name:gsub("^%$parent", parent.name) or name
        local frame = setmetatable({
            name = name, template = template, level = 20, enabled = true, events = {}, children = {},
        }, { __index = methods })
        frame:SetParent(parent)
        if not name then return frame end
        env[name] = frame
        local active = classic and "Disabled" or "Active"
        for _, piece in ipairs({ "Left", "Middle", "Right" }) do
            local texture = { SetShown = function(self, state) self.shown = state end }
            if classic then env[name .. piece .. active] = texture else frame[piece .. active] = texture end
        end
        return frame
    end
    local function setSelection(tab, selected)
        tab.enabled = not selected
        local active = classic and "Disabled" or "Active"
        for _, piece in ipairs({ "Left", "Middle", "Right" }) do
            local texture = env[tab.name .. piece .. active] or tab[piece .. active]
            texture:SetShown(selected)
        end
    end
    env.PanelTemplates_SelectTab = function(tab) setSelection(tab, true) end
    env.PanelTemplates_DeselectTab = function(tab) setSelection(tab, false) end
    env.PanelTemplates_TabResize = function(tab, _, _, minWidth, maxWidth)
        tab.sizedLabel = tab.label
        tab.minWidth, tab.maxWidth = minWidth, maxWidth
    end
    env.PanelTemplates_SetTab = function(panel, id)
        panel.selectedTab = id
        for i = 1, panel.numTabs do setSelection(env[panel.name .. "Tab" .. i], i == id) end
    end

    local merchant = env.CreateFrame("Frame", "MerchantFrame")
    env.MerchantFrame = merchant
    merchant:Show()
    merchant.numTabs = 2
    local buy = env.CreateFrame("Button", "MerchantFrameTab1", merchant, nativeTemplate)
    local buyback = env.CreateFrame("Button", "MerchantFrameTab2", merchant, nativeTemplate)
    buy:SetText("Merchant")
    buyback:SetText("Buyback")
    local nativeClicks = 0
    for i, button in ipairs({ buy, buyback }) do
        button:SetScript("OnClick", function()
            env.PanelTemplates_SetTab(merchant, i)
            nativeClicks = nativeClicks + 1
        end)
    end
    env.PanelTemplates_SetTab(merchant, 1)

    local chunk
    if setfenv then
        chunk = assert(loadfile(source))
        setfenv(chunk, env)
    else
        chunk = assert(loadfile(source, "t", env))
    end
    chunk()

    local restock = env.CreateFrame("Frame", "RestockPanel", merchant)
    local junk = env.CreateFrame("Frame", "JunkPanel", merchant)
    for _, frame in ipairs({ restock, junk }) do
        frame:SetScript("OnShow", function(self)
            self.fillAtShow = self.fill
            self.levelAtShow = self.level
        end)
    end
    local junkTab = lib:Add(merchant, junk, "Junk")
    local restockTab = lib:Add(merchant, restock, "Restock")
    local cover = lib.covers[merchant]

    local label = "project " .. project .. ": "
    check(restockTab.template == nativeTemplate and junkTab.template == nativeTemplate, label .. "native tab template")
    check(junkTab.anchor[2] == "MerchantFrameTab2" and restockTab.anchor[2] == "MerchantFrameSecureTab0",
        label .. "one anchored tab row")
    check(restockTab.enabled and junkTab.enabled and not restock.shown and not junk.shown,
        label .. "initial state")
    if classic then
        check(not cover, label .. "no duplicate tab cover")
        check(restockTab.anchor[4] == -16 and junkTab.anchor[4] == -16, label .. "native spacing")
        check(restockTab.sizedLabel == "Restock" and junkTab.sizedLabel == "Junk"
            and restockTab.minWidth == 36 and junkTab.maxWidth == 88, label .. "label-driven sizing")
    else
        check(cover.template == nativeTemplate and restockTab.anchor[4] == 3, label .. "modern tab layout")
    end

    restockTab:Click()
    check(restock.shown and not junk.shown and not restockTab.enabled and junkTab.enabled, label .. "Restock selected")
    junkTab:Click()
    check(junk.shown and not restock.shown and not junkTab.enabled and restockTab.enabled, label .. "Junk selected")
    if classic then
        check(restock.fillAtShow == merchant and junk.fillAtShow == merchant
            and junk.levelAtShow == 620, label .. "panel geometry ready on first show")
        check(buy.enabled and buyback.enabled and not env.MerchantFrameTab1LeftDisabled.shown,
            label .. "native tabs available while overlay is selected")
        buy:Click()
        check(nativeClicks == 1 and not buy.enabled and not junk.shown, label .. "return via native Merchant click")
    else
        check(cover.shown and cover.parent == buy and cover.label == buy.label, label .. "modern native-tab cover")
        cover:Click()
        check(not cover.shown and not junk.shown, label .. "modern return via cover")
    end
    restockTab:Click()
    buyback:Click()
    check(not restock.shown and not buyback.enabled and merchant.selectedTab == 2, label .. "switch to native Buyback")
    junkTab:Click()
    env.PanelTemplates_SetTab(merchant, 1)
    check(not junk.shown and not buy.enabled and buyback.enabled and merchant.selectedTab == 1,
        label .. "native reopen resets selection")

    local timers, queries, countPaints, delivered = {}, 0, 0, 0
    local stock, observedStock = 1, nil
    local notifyPolicy, settleStorm, stormActive
    env.C_Timer = { After = function(delay, callback) timers[#timers + 1] = { delay, callback } end }
    env.Flux = { RestockPolicy = { Subscribe = function(_, callback) notifyPolicy = callback end } }
    env.FluxVendorSession = {
        ShouldDeferHeavyBagWork = function() return stormActive end,
        OnPurchaseStormSettled = function(callback) settleStorm = callback end,
    }
    env.FluxVendorAuto = { GetRestockTargetItems = function()
        queries = queries + 1
        observedStock = stock
        return {}
    end }
    env.LibStub = function() return lib end
    local panelChunk = assert(loadfile(restockSource, "t", env))
    if setfenv then setfenv(panelChunk, env) end
    panelChunk("_FluxUI", {})
    local panel = env.FluxVendorRestockPanel
    panel.RefreshList = noop
    panel.RefreshCountsOnly = function() countPaints = countPaints + 1 end
    panel:Init()

    local realRestock = env.FluxVendorRestockPanelFrame
    local realRestockTab = lib.tabs[merchant][3]
    local function SendBagEvents(count)
        for _ = 1, count do
            if realRestock.events.BAG_UPDATE_DELAYED then
                delivered = delivered + 1
                realRestock:OnEvent("BAG_UPDATE_DELAYED")
            end
        end
    end
    local function FlushTimer(delay)
        local timer = assert(table.remove(timers, 1), "expected a Restock timer")
        check(timer[1] == delay, label .. "expected Restock timer delay")
        timer[2]()
    end

    SendBagEvents(100)
    check(delivered == 0 and #timers == 0, label .. "unselected Restock receives no bag callbacks")
    realRestockTab:Click()
    check(realRestock:IsVisible() and realRestock.events.BAG_UPDATE_DELAYED and #timers == 1,
        label .. "real Restock tab registers and coalesces its first refresh")
    FlushTimer(0)
    check(queries == 1 and observedStock == 1, label .. "first viewing reads current stock")
    SendBagEvents(3)
    check(delivered == 3 and #timers == 1, label .. "visible inventory burst keeps one count refresh")
    FlushTimer(0.2)
    check(countPaints == 1, label .. "visible bag refresh still runs")

    SendBagEvents(1)
    merchant:Hide()
    check(realRestock:IsShown() and not realRestock:IsVisible() and not realRestock.events.BAG_UPDATE_DELAYED,
        label .. "closing the parent releases the listener even while the selected child is shown")
    SendBagEvents(100)
    notifyPolicy(nil, "inventory")
    check(delivered == 4 and #timers == 1, label .. "closed merchant receives no bag callbacks and starts no policy refresh")
    FlushTimer(0.2)
    check(countPaints == 1 and queries == 1, label .. "a queued refresh leaves the closed view alone")

    merchant:SetScript("OnShow", function() env.PanelTemplates_SetTab(merchant, 1) end)
    merchant:Show()
    check(not realRestock:IsShown() and not realRestock.events.BAG_UPDATE_DELAYED,
        label .. "native Merchant selection owns reopening and resets Restock")
    stock = 2
    realRestockTab:Click()
    FlushTimer(0)
    check(queries == 2 and observedStock == 2, label .. "reselection reads stock changed while hidden")
    stormActive = true
    SendBagEvents(1)
    check(settleStorm and #timers == 0, label .. "visible purchase burst defers the ordinary count refresh")
    merchant:Hide()
    stormActive = false
    settleStorm()
    check(countPaints == 1 and #timers == 0, label .. "settled purchase burst skips the closed view")
end

for _, project in ipairs({ 2, 5, 19, 20, 1 }) do boot(project) end
print(("Vendor merchant tabs: %d checks passed"):format(checks))
