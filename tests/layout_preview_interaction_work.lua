-- Replay the actual pooled Layout Settings preview, including its native resize script.
-- Args: alternate source, mode (regression/parity/measure), client, resize count, initial selection.
local source = arg[1] or "AddonOptions/FluxLayoutPreviewUI.lua"
local mode, branch = arg[2] or "regression", arg[3] or "retail"
local count = tonumber(arg[4]) or 40
local selection = arg[5] ~= "-" and arg[5] or nil
local frames, timers, tickerDelay = {}, {}, nil
local stats = { draw = 0, binds = 0, geom = 0, nativeRects = 0, creates = 0, refreshes = 0, notified = 0 }
local db = {microMenuPosition = 2, statusBarPosition = 3, playerTargetPlacement = 2,
    stanceBarPlacement = 1, microMenuBesideChatColumns = 2, infoFramePlacement = "actionStrip"}
local env = setmetatable({}, {__index = _G})
env._G, env.unpack = env, table.unpack or unpack
local noop = function() end
local methods = {}
local function widget(kind, name, parent)
    local f = setmetatable({kind = kind, name = name, parent = parent, id = #frames + 1,
        w = 1, h = 1, x = 0, y = 0, level = 1, shown = true, scripts = {}}, {__index = methods})
    frames[#frames + 1] = f
    stats.creates = stats.creates + 1
    if name then env[name] = f end
    return f
end
function methods:GetName() return self.name end
function methods:GetParent() return self.parent end
function methods:SetParent(parent) self.parent = parent end
function methods:Show() self.shown = true end
function methods:Hide() self.shown = false end
function methods:IsShown() return self.shown end
function methods:IsVisible() return self.shown and (not self.parent or self.parent:IsVisible()) end
function methods:GetHeight() return self.h end
function methods:GetWidth() return self.w end
function methods:GetScaledRect()
    stats.nativeRects = stats.nativeRects + 1
    if self.unavailable then return end
    return self.x, self.y, self.w, self.h
end
function methods:SetSize(w, h) self.w, self.h = w, h; stats.geom = stats.geom + 1 end
function methods:SetHeight(h) self.h = h end
function methods:SetWidth(w) self.w = w end
function methods:ClearAllPoints() self.point = nil; stats.geom = stats.geom + 1 end
function methods:SetPoint(p, rel, rp, x, y)
    self.point = {p, type(rel) == "table" and rel.id or rel, rp, x, y}
    stats.geom = stats.geom + 1
end
function methods:SetAllPoints() self.point = nil end
function methods:SetFrameLevel(level) self.level = level end
function methods:GetFrameLevel() return self.level end
function methods:SetText(text) self.text = text end
function methods:SetFont(path, size, flags) self.font = size end
function methods:SetColorTexture(r, g, b, a) self.r, self.g, self.b, self.a = r, g, b, a end
function methods:SetTextColor(r, g, b, a) self.r, self.g, self.b, self.a = r, g, b, a end
function methods:SetAlpha(a) self.a = a end
function methods:SetHitRectInsets(l, r, t, b) self.inset = l end
function methods:SetValue(value)
    if self.value == value then return end
    self.value = value
    if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self, value) end
end
function methods:SetScript(event, handler)
    if self.kind == "Button" then stats.binds = stats.binds + 1 end
    self.scripts[event] = handler
end
function methods:CreateTexture() return widget("Texture", nil, self) end
function methods:CreateFontString() return widget("FontString", nil, self) end
for _, method in ipairs({"SetJustifyH", "SetJustifyV", "EnableMouse", "SetMinMaxValues",
        "SetValueStep", "SetObeyStepOnDrag", "SetWordWrap"}) do methods[method] = noop end
env.CreateFrame = widget
env.UIParent = widget("Frame", "UIParent")
env.UIParent.w, env.UIParent.h = 1600, 900
local function live(name, x, y, w, h)
    local f = widget("Frame", name, env.UIParent)
    f.x, f.y, f.w, f.h = x, y, w, h
    return f
end
live("Minimap", 1440, 730, 150, 150)
live("ChatFrame1", 15, 55, 330, 210)
live("FluxRaidContainer", 15, 290, 350, 190)
live("FluxFocusFrame", 400, 280, 150, 45)
live("FluxMainActionBar", 280, 15, 720, 48)
live("FluxMicroMenu", 5, 65, 92, 175)
live("FluxStatusBarContainer", 40, 35, 205, 15)
live("FluxPetBar", 1010, 95, 190, 32)
live("UIWidgetTopCenterContainerFrame", 650, 735, 270, 120)
local fluxWindow = live("FluxWindowFrameModel", 1240, 25, 300, 240)
env.FluxWindowFrame = {GetFrame = function() return fluxWindow end}
local info = live("FluxInfoFrameModel", 820, 72, 230, 29)
env.FluxInfoFrame = {GetFrame = function() return info end}
env.FluxNonCombatAPI = {DefaultGrid = {Frame = live("NonCombatGridModel", 192, 29, 160, 45)}}
env.FluxCombatManager = {Grid = {Frame = live("CombatGridModel", 940, 29, 160, 45)}}
env.FluxTrinketMenu = {Frame = live("TrinketMenuModel", 1100, 29, 100, 45)}
env.FluxUI_DB = {unitFrames = {showFocus = true}}
local tooltip = {lines = {}}
function tooltip:SetOwner(owner) self.owner, self.lines = owner, {} end
function tooltip:AddLine(line) self.lines[#self.lines + 1] = line end
function tooltip:Show() self.shown = true end
function tooltip:Hide() self.shown = false end
env.GameTooltip = tooltip
local reenter
env.FluxOptions = {
    GetLayoutDB = function() return db end,
    RefreshLayoutDependents = function()
        stats.refreshes = stats.refreshes + 1
        if reenter then local resume = reenter; reenter = nil; resume() end
    end,
}
env.LibStub = function()
    return {NotifyChange = function() stats.notified = stats.notified + 1 end}
end
env.C_Timer = {
    After = function(delay, fn) timers[#timers + 1] = {delay = delay, fn = fn} end,
    NewTicker = function(delay, fn)
        tickerDelay = delay
        return {callback = fn, Cancel = function(self) self.cancelled = true end}
    end,
}
assert(loadfile(source, "t", env))("_FluxUI", {Flux = {Cap = {hasTalkingHead = branch == "retail"}}})
local UI = env.FluxLayoutPreviewUI
local draw = UI.DrawPreview
function UI:DrawPreview()
    stats.draw = stats.draw + 1
    return draw(self)
end
local holder = live("FixtureOptions", 1, 1, 700, 500)
local widgetOwner = {frame = holder}
UI:AttachToAceWidget(widgetOwner)
for _, timer in ipairs(timers) do timer.fn() end
local canvas = UI.canvas
local function resize(index)
    env.UIParent.w = 1595 + index % 67
    holder.w, holder.h = 700 + index % 25, 500 - index % 12
    canvas.w, canvas.h = holder.w - 20, holder.h - 85
    fluxWindow.x = 1240 + index % 31
    holder.scripts.OnSizeChanged(holder, holder.w, holder.h)
end
local function summary()
    local items = {}
    for _, f in ipairs(frames) do
        if f.kind == "Button" and f:IsVisible() then
            local p, label = f.point, f.label
            items[#items + 1] = table.concat({
                f.id, label.text, p[1], p[2], p[3], ("%0.10f"):format(p[4]), ("%0.10f"):format(p[5]),
                ("%0.10f"):format(f.w), ("%0.10f"):format(f.h), f.level, f.inset or 0, label.font, label.a,
                f.bg.r, f.bg.g, f.bg.b, f.bg.a, f.border.r, f.border.g, f.border.b, f.border.a,
            }, "|")
        end
    end
    return table.concat(items, "\n")
end
local function findLabel(label)
    for _, f in ipairs(frames) do
        if f.kind == "Button" and f:IsVisible() and f.label.text == label then return f end
    end
    error("missing " .. label)
end
local function findGhost()
    for _, f in ipairs(frames) do
        if f.kind == "Button" and f:IsVisible() and f.level == canvas.level + 26 then return f end
    end
    error("missing ghost")
end
local function enter(f)
    f.scripts.OnEnter(f)
    assert(tooltip.shown and tooltip.owner == f, "visible tile keeps its tooltip owner")
    return table.concat(tooltip.lines, "|")
end
local function click(f) f.scripts.OnClick(f, "LeftButton") end

if mode == "regression" or mode == "parity" then
    local output = {}
    local function record()
        output[#output + 1] = tostring(UI.selectedElement) .. "\n" .. summary()
    end
    assert(#timers == 2 and timers[1].delay == 0 and timers[2].delay == .05 and tickerDelay == 1)
    local micro = findLabel("Micro\nMenu")
    local map = findLabel("Minimap")
    output[#output + 1] = enter(map)
    assert(tooltip.lines[1] == "Minimap" and tooltip.lines[3]:find("Live position", 1, true))
    map.scripts.OnLeave(map)
    assert(not tooltip.shown)
    output[#output + 1] = enter(micro)
    assert(tooltip.lines[1] == "Micro Menu" and tooltip.lines[2] == "Vertical strip left of chat.")
    local before = stats.binds
    for i = 1, count do resize(i) end
    record()
    if mode == "regression" then assert(stats.binds == before, "settled viewport paints retain the pooled tile scripts") end
    click(micro)
    assert(UI.selectedElement == "microMenu")
    record()
    local ghost = findGhost()
    output[#output + 1] = enter(ghost)
    assert(tooltip.lines[1] == "Move here")
    local previousPosition = db.microMenuPosition
    reenter = function() UI.selectedElement = "playerTarget"; UI:DrawPreview() end
    click(ghost)
    assert(db.microMenuPosition ~= previousPosition and UI.selectedElement == nil,
        "reentrant redraw during a placement keeps the original click action")
    record()
    local player = findLabel("Player")
    local target = findLabel("Target")
    click(player)
    assert(UI.selectedElement == "playerTarget")
    local sameTarget = findLabel("Target")
    output[#output + 1] = enter(sameTarget)
    click(sameTarget)
    assert(UI.selectedElement == nil)
    target = findLabel("Target")
    click(target)
    assert(UI.selectedElement == "playerTarget")
    click(findLabel("Player"))
    assert(UI.selectedElement == nil)
    record()
    click(findLabel("Info\nFPS"))
    assert(UI.selectedElement == "infoFrame")
    local infoGhost = findLabel("Top left")
    output[#output + 1] = enter(infoGhost)
    click(infoGhost)
    assert(db.infoFramePlacement == "screenTopLeft" and UI.selectedElement == nil)
    record()
    local tick = UI._liveTicker
    local draws = stats.draw
    holder:Hide(); tick.callback()
    assert(stats.draw == draws, "hidden preview preserves the original ticker gate")
    holder:Show(); tick.callback()
    assert(stats.draw == draws + 1, "visible preview preserves original ticker cadence")
    local mouseDown = canvas.scripts.OnMouseDown
    click(findLabel("Status Bar"))
    assert(UI.selectedElement == "statusBar")
    mouseDown(canvas, "RightButton")
    assert(UI.selectedElement == nil)
    UI:DetachFromAceWidget(widgetOwner)
    assert(tick.cancelled and not holder.scripts.OnSizeChanged and not canvas:IsVisible())
    local replacement = {frame = live("SecondOptionsHolder", 1, 1, 680, 490)}
    UI:AttachToAceWidget(replacement)
    record()
    assert(UI.selectedElement == nil and UI.aceWidget == replacement and canvas:GetParent() == replacement.frame
        and not holder.scripts.OnSizeChanged and replacement.frame.scripts.OnSizeChanged and canvas:IsVisible())
    if arg[6] == "--trace" then print(table.concat(output, "\n")) end
    print(("preview interactions passed, redraws=%d refreshes=%d notified=%d"):format(stats.draw, stats.refreshes, stats.notified))
    return
end

UI.selectedElement = selection
UI:DrawPreview()
for _, field in ipairs({"draw","binds","geom","nativeRects","creates","refreshes","notified"}) do stats[field] = 0 end
collectgarbage("collect")
local heap = collectgarbage("count")
collectgarbage("stop")
local start = os.clock()
for i = 1, count do resize(i) end
local elapsed = (os.clock() - start) * 1000
local bytes = math.floor((collectgarbage("count") - heap) * 1024 + 0.5)
collectgarbage("restart")
collectgarbage("collect")
collectgarbage("collect")
local retained = math.floor(collectgarbage("count") * 1024 + 0.5)
local geometry = summary()
local checksum = 0
for i = 1, #geometry do checksum = (checksum * 33 + geometry:byte(i)) % 1000000007 end
print(("%s %.3f %d %d %d %d %d %d %d %d %d %d"):format(_VERSION, elapsed, bytes, retained, stats.draw, stats.binds,
    stats.geom, stats.nativeRects, stats.creates, stats.refreshes, stats.notified, checksum))
