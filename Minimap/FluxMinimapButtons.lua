--[[
    Minimap/FluxMinimapButtons.lua

    Character-scoped actions shared by the embedded and optional screen-side strip.
    Extra Button widgets (EBS) — item counts come from Flux.Inventory via the engine.
]]

FluxMinimapButtons = FluxMinimapButtons or {}
local M = FluxMinimapButtons

local CONFIG = {
    NumButtons = 15,
    ButtonSize = 45,
    NativeSize = 44,
    ButtonSpacing = 0,
    ContainerPadding = 0,
    Scale = 1.13,
}

local containerFrame = nil
local buttonWidgets = {}
local isInitialized = false
local visibilityFrame
local sideBorderHost
local embeddedHost
local embeddedVisible = false
local layoutMode
local driverInstalled = false
local refreshPending = false
local refreshQueued = false
local hoverTicker
local boot
local SIDE_SCALE_BASIS = 0.85
local SIDE_SCALE_VERSION = 2
local GRID_FRAME_LEVEL = 25
local defaults = {
    count = 15,
    sideEnabled = false, sideScale = 100,
    sideStart = "below", hideInCombat = false,
    sideHideEmpty = false, autoGrow = false,
    sideVisibility = "always",
}
local ranges = {
    count = { 1, 120 },
    sideScale = { 10, 200 },
}

local function InCombat()
    return InCombatLockdown and InCombatLockdown() or false
end

local function Normalize(key, value)
    local range = ranges[key]
    if range then
        value = tonumber(value)
        if not value or value ~= value or value == math.huge or value == -math.huge then
            return defaults[key]
        end
        value = math.max(range[1], math.min(range[2], value))
        -- Legacy percentages need fractional new units to retain their size.
        return key == "sideScale" and value or math.floor(value + 0.5)
    end
    if key == "sideStart" then return value == "top" and "top" or "below" end
    if key == "sideVisibility" then return value == "mouseover" and "mouseover" or "always" end
    if type(defaults[key]) == "boolean" then
        if type(value) == "boolean" then return value end
        return defaults[key]
    end
    return defaults[key]
end

function M:GetSetting(key)
    local saved = _FluxUI_CharSavedVars and _FluxUI_CharSavedVars.minimapExtraLayout
    local value
    if type(saved) == "table" then value = saved[key] end
    if key == "sideScale" and value ~= nil and saved.sideScaleVersion ~= SIDE_SCALE_VERSION then
        value = tonumber(value)
        if value and value == value and value ~= math.huge and value ~= -math.huge then
            value = math.max(25, math.min(200, value)) / SIDE_SCALE_BASIS
        else
            value = nil
        end
    end
    return Normalize(key, value)
end

function M:SetSetting(key, value)
    if defaults[key] == nil then return end
    _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
    _FluxUI_CharSavedVars.minimapExtraLayout = _FluxUI_CharSavedVars.minimapExtraLayout or {}
    _FluxUI_CharSavedVars.minimapExtraLayout[key] = Normalize(key, value)
    if key == "sideScale" then
        _FluxUI_CharSavedVars.minimapExtraLayout.sideScaleVersion = SIDE_SCALE_VERSION
    end
    self:RequestRefresh()
end

function M:CanHideInCombat()
    local restricted = _G.Flux and Flux.Restricted
    return restricted and restricted.PagingWorks and restricted.PagingWorks()
        and type(restricted.RegisterPagingDriver) == "function"
        and type(restricted.UnregisterPagingDriver) == "function" or false
end

-- All geometry is expressed in UIParent points, including scaled windows/maps.
local function UIUnits(frame, method)
    if not (frame and frame[method]) then return nil end
    local value = frame[method](frame)
    if type(value) ~= "number" then return nil end
    local scale = frame.GetEffectiveScale and frame:GetEffectiveScale() or 1
    local uiScale = UIParent.GetEffectiveScale and UIParent:GetEffectiveScale() or 1
    return value * scale / uiScale
end

local function IsEmbedded()
    return FluxMinimap and FluxMinimap.IsEmbedded and FluxMinimap:IsEmbedded() or false
end

local function GetWindow()
    -- Do not force creation while the disabled side strip is idle.
    if not FluxWindowFrame then return nil end
    return FluxWindowFrame.frame or (FluxWindowFrame.GetFrame and FluxWindowFrame:GetFrame())
        or (FluxWindowFrame.GetTop and FluxWindowFrame)
end

local function LoadSavedVars()
    _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
    if not _FluxUI_CharSavedVars.minimapExtraButtons then
        _FluxUI_CharSavedVars.minimapExtraButtons = {}
    end
    for i = 1, CONFIG.NumButtons do
        if not _FluxUI_CharSavedVars.minimapExtraButtons[i] then
            _FluxUI_CharSavedVars.minimapExtraButtons[i] = {
                dataType = nil,
                data = nil,
            }
        end
    end
end

local function GetButtonData(slotIndex)
    LoadSavedVars()
    if not _FluxUI_CharSavedVars.minimapExtraButtons[slotIndex] then
        _FluxUI_CharSavedVars.minimapExtraButtons[slotIndex] = {}
    end
    return _FluxUI_CharSavedVars.minimapExtraButtons[slotIndex]
end

local function SaveButtonData(slotIndex, actionType, actionValue, btn)
    LoadSavedVars()
    if actionType == "macro" and actionValue and type(actionValue) == "string" then
        local maxAccount = MAX_ACCOUNT_MACROS or 120
        local maxChar = MAX_CHARACTER_MACROS or 18
        for i = 1, maxAccount + maxChar do
            local name = GetMacroInfo(i)
            if name and name == actionValue then
                actionValue = i
                break
            end
        end
    end
    if actionType == "macro" and btn then
        actionValue = btn.MacroIndex or actionValue
    end
    local rec = {
        dataType = actionType,
        data = actionValue,
        actionType = actionType,
        actionValue = actionValue,
    }
    if actionType == "macro" then
        rec.macroName = btn and btn.MacroName or nil
        rec.macroBody = btn and btn.MacroBody or nil
    end
    _FluxUI_CharSavedVars.minimapExtraButtons[slotIndex] = rec
end

local function ClearButtonData(slotIndex)
    LoadSavedVars()
    _FluxUI_CharSavedVars.minimapExtraButtons[slotIndex] = {
        dataType = nil,
        data = nil,
        actionType = nil,
        actionValue = nil,
        macroName = nil,
        macroBody = nil,
    }
end

local function Engine()
    return _G.Flux and _G.Flux.EBS
end

local function NativeSize()
    return CONFIG.NativeSize or 44
end

local function ApplySavedAction(btn, saved)
    local ebs = Engine()
    if not btn or not btn.Widget or not (ebs and ebs.Action and ebs.Action.SetAction) then
        return false
    end
    local aType = saved and (saved.dataType or saved.actionType)
    local aVal = saved and (saved.data or saved.actionValue)
    if not aType or aVal == nil then
        return false
    end
    if aType == "macro" then
        ebs.Action.SetAction(btn, "macro", {
            index = tonumber(aVal) or aVal,
            name = saved.macroName,
            body = saved.macroBody,
        })
        return true
    end
    ebs.Action.SetAction(btn, aType, aVal)
    return true
end

local function ApplyStyle(btn)
    local ebs = Engine()
    if ebs and ebs.Style and ebs.Style.Apply then
        ebs.Style.Apply(btn, "character")
    elseif FluxBtn and FluxBtn.ApplyStyle then
        FluxBtn.ApplyStyle(btn, "character")
    end
end

local function HasAssignment(index)
    local records = _FluxUI_CharSavedVars and _FluxUI_CharSavedVars.minimapExtraButtons
    local saved = records and records[index]
    return saved and (saved.dataType or saved.actionType)
        and (saved.data or saved.actionValue) ~= nil or false
end

-- The configured count is a floor in dynamic mode, never a growth counter.
-- Keep all assigned indices, fill to the floor, and offer one temporary spare
-- only while carrying an action and no existing empty slot can accept it.
-- Selection/packing never renumbers or deletes saved action records.
local function GetLayoutSlots()
    local collapse = not IsEmbedded() and M:GetSetting("sideHideEmpty")
    local dynamic = M:GetSetting("autoGrow")
    if not collapse and not dynamic then
        -- Every index through the configured count is present.
        return M:GetSetting("count")
    end

    local indices = {}
    local dragging = GetCursorInfo and GetCursorInfo() ~= nil
    local minimum = M:GetSetting("count")
    local maximum = dynamic and ranges.count[2] or minimum
    local selected
    if dynamic then
        selected = {}
        local total = 0
        for i = 1, maximum do
            if HasAssignment(i) then selected[i] = true; total = total + 1 end
        end
        local target = math.max(minimum, total)
        if dragging and total == target and target < maximum then target = target + 1 end
        for i = 1, maximum do
            if total >= target then break end
            if not selected[i] then selected[i] = true; total = total + 1 end
        end
    end
    local spare = collapse and dragging
    for i = 1, maximum do
        if not selected or selected[i] then
            if not collapse or HasAssignment(i) then
                indices[#indices + 1] = i
            elseif spare then
                indices[#indices + 1] = i
                spare = false
            end
        end
    end
    return #indices, indices
end

function M:QueueRefresh()
    if refreshQueued then return end
    refreshQueued = true
    local timer = _G.Flux and Flux.Timer or C_Timer
    local function refresh()
        refreshQueued = false
        M:RequestRefresh()
    end
    if timer and timer.After then timer.After(0, refresh) else refresh() end
end

function M:OnAssignmentChanged()
    if self:GetSetting("autoGrow") or (not IsEmbedded() and self:GetSetting("sideHideEmpty")) then
        self:QueueRefresh()
    end
end

local function SetFlyoutUp(btn)
    if not btn or not btn.Widget or InCombatLockdown() then
        return
    end
    btn.Widget._isMinimapButton = true
    btn.Widget:SetAttribute("flyoutDirection", "UP")
    local ebs = Engine()
    if ebs and ebs.Flyout and ebs.Flyout.BindHost then
        ebs.Flyout.BindHost(btn.Widget, { direction = "UP", visibilityParent = btn.SlotFrame })
    end
end

local function CreateButton(parent, slotIndex)
    local ebs = Engine()
    if not (ebs and ebs.Widget and ebs.Widget.Create) then
        return nil
    end

    local native = NativeSize()
    local visual = CONFIG.ButtonSize
    local slotFrame = CreateFrame("Frame", nil, parent)
    slotFrame:SetSize(visual, visual)
    slotFrame:EnableMouse(false)

    local btn = ebs.Widget.Create(slotFrame, {
        name = "FluxMinimapExtraButton" .. slotIndex,
        size = native,
        kind = "extra",
        clickBehavior = "AnyUp",
        showBorder = true,
        tooltip = true,
        macroText = true,
    })
    if not btn or not btn.Widget then
        return nil
    end
    btn.SlotFrame = slotFrame
    btn.Widget:ClearAllPoints()
    btn.Widget:SetPoint("CENTER", slotFrame, "CENTER", 0, 0)
    btn.Widget:SetSize(native, native)
    btn.Widget:SetScale(visual / native)

    ApplyStyle(btn)
    SetFlyoutUp(btn)

    btn.OnReceiveDragCallback = function(actionType, actionValue)
        SaveButtonData(slotIndex, actionType, actionValue, btn)
        ApplyStyle(btn)
        SetFlyoutUp(btn)
        M:OnAssignmentChanged()
    end

    btn.OnMacroRebound = function()
        SaveButtonData(slotIndex, "macro", btn.MacroIndex, btn)
    end

    btn.OnDelete = function()
        ClearButtonData(slotIndex)
        M:OnAssignmentChanged()
    end

    local saved = GetButtonData(slotIndex)
    if saved and ApplySavedAction(btn, saved) then
        SetFlyoutUp(btn)
    end

    return btn
end

-- A layout root and separate secure visibility gate keep geometry changes out of
-- the combat path. Popups/openers opt into the same gate through BindHost.
function M:CreateContainer()
    if containerFrame then return containerFrame end
    if InCombat() then return nil end
    containerFrame = CreateFrame("Frame", "FluxMinimapButtonsContainer", UIParent)
    containerFrame:SetFrameStrata("MEDIUM")
    containerFrame:SetFrameLevel(GRID_FRAME_LEVEL)
    containerFrame:SetSize(1, 1)
    containerFrame:Hide()
    visibilityFrame = CreateFrame("Frame", "FluxMinimapButtonsVisibility", containerFrame, "SecureHandlerStateTemplate")
    visibilityFrame:SetAllPoints(containerFrame)
    visibilityFrame:SetFrameStrata("MEDIUM")
    return containerFrame
end

function M:CreateButtons()
    if InCombat() then self:RequestRefresh(); return end
    if not visibilityFrame then return end
    -- Allocate up to the last selected saved index; holes stay hidden and retain
    -- their widget identities for later drops. Shrinking never destroys actions.
    local count, indices = GetLayoutSlots()
    local last = indices and (indices[count] or 0) or count
    for i = 1, last do
        if not buttonWidgets[i] then
            buttonWidgets[i] = CreateButton(visibilityFrame, i)
        end
    end
end

function M:RefreshButtons()
    if InCombat() then self:RequestRefresh(); return end
    local ebs = Engine()
    for i, btn in ipairs(buttonWidgets) do
        local saved = GetButtonData(i)
        if saved and ApplySavedAction(btn, saved) then
            -- restored
        elseif ebs and ebs.Action and ebs.Action.Clear then
            ebs.Action.Clear(btn)
        elseif btn.ClearAction then
            btn:ClearAction()
        end
        ApplyStyle(btn)
        SetFlyoutUp(btn)
    end
end

-- Choose the largest bounded square that fits every numbered slot. Ties keep
-- fewer columns; the callers retain their embedded/vertical assignment order.
local function FitGrid(count, width, height, maximumSize)
    width, height = math.max(0, width), math.max(0, height)
    local columns, rows, size = 1, count, 0
    for candidateColumns = 1, count do
        local candidateRows = math.ceil(count / candidateColumns)
        local candidateSize = math.min(maximumSize,
            width / candidateColumns, height / candidateRows)
        if candidateSize > size then
            columns, rows, size = candidateColumns, candidateRows, candidateSize
        end
    end
    return columns, rows, size
end

local function SideGeometry(count)
    local top
    if M:GetSetting("sideStart") == "below" then
        top = UIUnits(Minimap, "GetBottom")
    else
        top = UIUnits(UIParent, "GetTop") or UIParent:GetHeight()
    end
    top = top or UIParent:GetHeight()
    local window = GetWindow()
    local bottom = UIUnits(window, "GetTop") or 270
    local height = math.max(0, top - bottom)
    count = count or GetLayoutSlots()
    local pad = CONFIG.ContainerPadding
    local scale = M:GetSetting("sideScale") * SIDE_SCALE_BASIS / 100
    if count == 0 then return 0, 0, 0, top, height, scale end
    -- Keep short lists at their existing size. Once a column fills, fit its
    -- height exactly and shrink within two columns before adding a third.
    local fitHeight = math.max(0, height / scale - pad * 2)
    local nativeSize = NativeSize()
    local columns, rows, size = 1, count, nativeSize
    if count > math.floor(fitHeight / nativeSize + 0.00001) then
        rows = math.max(1, math.ceil(fitHeight / nativeSize - 0.00001), math.ceil(count / 2))
        size = fitHeight / rows
        -- Beyond half-size, preserve the established column-first order and
        -- add another column instead of continuing to make tiny controls.
        if size < nativeSize / 2 then
            rows = math.max(1, math.floor(fitHeight / (nativeSize / 2) + 0.00001))
            size = fitHeight / rows
        end
        columns = math.ceil(count / rows)
    end
    -- Very short remaining screen areas may not fit the density floor. Keep
    -- every slot on-screen rather than letting extra columns cross the edge.
    local fitWidth = math.max(0, UIParent:GetWidth() / scale - pad * 2)
    if columns * size > fitWidth then
        columns, rows, size = FitGrid(count, fitWidth, fitHeight, size)
        if size > 0 then
            rows = math.min(count, math.max(1, math.ceil(fitHeight / size - 0.00001)))
            size = math.min(size, fitHeight / rows)
            columns = math.ceil(count / rows)
        end
    end
    return columns, rows, size, top, height, scale
end

function M:GetSideWidth()
    if IsEmbedded() or not self:GetSetting("sideEnabled") then return 0 end
    local columns, rows, size, top, height, scale = SideGeometry()
    if size <= 0 then return 0 end
    return (columns * size + CONFIG.ContainerPadding * 2) * scale
end

function M:GetMinimapOffset()
    if self:GetSetting("sideVisibility") == "mouseover" then return 0 end
    if self:GetSetting("sideStart") == "top" then return -self:GetSideWidth() end
    return 0
end

function M:GetTrackerOffset()
    if self:GetSetting("sideVisibility") == "mouseover" then return 0 end
    if self:GetSetting("sideStart") == "below" then return -self:GetSideWidth() end
    return 0
end

-- Leave room for the strip when a square or tall host would otherwise let the
-- map consume its full width. Ordinary wide-window map sizing is unchanged.
function M:GetEmbeddedWidthReserve(width, inset)
    return math.min(width * 0.4, CONFIG.ButtonSize * CONFIG.Scale)
end

local function OverlappingMinimapLevel(frame, level, left, bottom, right, top, uiScale)
    if not frame then return level end
    local visible, strata = frame:IsVisible(), frame:GetFrameStrata()
    if (issecretvalue and (issecretvalue(visible) or issecretvalue(strata)))
        or not visible or strata ~= "MEDIUM" then return level end
    local x, y, w, h = frame:GetRect()
    local scale, frameLevel = frame:GetEffectiveScale(), frame:GetFrameLevel()
    if issecretvalue and (issecretvalue(x) or issecretvalue(y) or issecretvalue(w) or issecretvalue(h)
        or issecretvalue(scale) or issecretvalue(frameLevel)) then return level end
    if not x or not y or not w or not h or w <= 0 or h <= 0 then return level end
    scale = scale / uiScale
    if x * scale < right and (x + w) * scale > left and y * scale < top and (y + h) * scale > bottom then
        return math.max(level, frameLevel)
    end
    return level
end

local function SideGridLevel(width, height, top)
    -- Only the top mouseover layout shares space with the normal minimap.
    if M:GetSetting("sideStart") ~= "top" or M:GetSetting("sideVisibility") ~= "mouseover" then
        return GRID_FRAME_LEVEL
    end
    local right = UIUnits(UIParent, "GetRight") or UIParent:GetWidth()
    local left, bottom = right - width, top - height
    local uiScale = UIParent:GetEffectiveScale()
    local info = FluxMinimap and FluxMinimap.InfoBar
    local tracking = MinimapCluster and MinimapCluster.Tracking or MiniMapTracking or MiniMapTrackingButton
    local level = OverlappingMinimapLevel(MinimapCluster, GRID_FRAME_LEVEL, left, bottom, right, top, uiScale)
    level = OverlappingMinimapLevel(Minimap, level, left, bottom, right, top, uiScale)
    level = OverlappingMinimapLevel(tracking, level, left, bottom, right, top, uiScale)
    if info then
        level = OverlappingMinimapLevel(info.FluxBorderFrame or info, level, left, bottom, right, top, uiScale)
        level = OverlappingMinimapLevel(info.ZoneHit, level, left, bottom, right, top, uiScale)
        level = OverlappingMinimapLevel(info.ClockButton, level, left, bottom, right, top, uiScale)
    end
    return math.min(65530, level)
end

local function SetLayerLevel(frame, level)
    if frame:GetFrameLevel() ~= level then frame:SetFrameLevel(level) end
end

local function SetLayoutAnchor(frame, point, relative, relativePoint, x, y)
    if frame:GetNumPoints() == 1 then
        local current, parent, currentRelative, currentX, currentY = frame:GetPoint(1)
        if current == point and parent == relative and currentRelative == relativePoint
            and currentX == x and currentY == y then return end
    end
    frame:ClearAllPoints()
    frame:SetPoint(point, relative, relativePoint, x, y)
end

local function SetLayoutSize(frame, width, height)
    local currentWidth, currentHeight = frame:GetSize()
    if width ~= currentWidth or height ~= currentHeight then frame:SetSize(width, height) end
end

function M:LayoutSlots()
    if InCombat() then self:RequestRefresh(); return end
    if not containerFrame or not layoutMode then return end
    local count, indices = GetLayoutSlots()
    local pad = CONFIG.ContainerPadding
    local ebs = Engine()
    local flyout = ebs and ebs.Flyout
    local columns, rows, size, top, sideHeight, scale
    if layoutMode == "embedded" then
        local width = embeddedHost:GetWidth()
        local height = embeddedHost:GetHeight()
        local mapWidth = (Minimap and Minimap:GetWidth()) or 0
        local availableWidth = math.max(0, width - mapWidth)
        local innerWidth = math.max(0, availableWidth - pad * 2)
        local innerHeight = math.max(0, height - pad * 2)
        columns, rows, size = FitGrid(count, innerWidth, innerHeight, CONFIG.ButtonSize * CONFIG.Scale)
        if containerFrame:GetParent() ~= embeddedHost then containerFrame:SetParent(embeddedHost) end
        if containerFrame:GetScale() ~= 1 then containerFrame:SetScale(1) end
        SetLayoutAnchor(containerFrame, "RIGHT", embeddedHost, "LEFT", availableWidth, 0)
    else
        columns, rows, size, top, sideHeight, scale = SideGeometry(count)
        if containerFrame:GetParent() ~= UIParent then containerFrame:SetParent(UIParent) end
        if containerFrame:GetScale() ~= scale then containerFrame:SetScale(scale) end
        local screenTop = UIUnits(UIParent, "GetTop") or UIParent:GetHeight()
        SetLayoutAnchor(containerFrame, "TOPRIGHT", UIParent, "TOPRIGHT", 0, (top - screenTop) / scale)
    end
    local width, height = columns * size + pad * 2, rows * size + pad * 2
    SetLayoutSize(containerFrame, width, height)
    local level = layoutMode == "side" and SideGridLevel(width * scale, height * scale, top) or GRID_FRAME_LEVEL
    SetLayerLevel(containerFrame, level)
    SetLayerLevel(visibilityFrame, level + 1)
    self:UpdateSideBorder()
    local position, widgetScale = 1, size / NativeSize()
    for i, btn in ipairs(buttonWidgets) do
        local widget, slot = btn.Widget, btn.SlotFrame
        if position <= count and (not indices or indices[position] == i) and size > 0 then
            if slot:GetFrameStrata() ~= "MEDIUM" then slot:SetFrameStrata("MEDIUM") end
            if widget:GetFrameStrata() ~= "MEDIUM" then widget:SetFrameStrata("MEDIUM") end
            SetLayerLevel(slot, level + 2)
            SetLayerLevel(widget, level + 3)
            local col, row
            if layoutMode == "embedded" then
                col, row = (position - 1) % columns, math.floor((position - 1) / columns)
            else
                col, row = columns - 1 - math.floor((position - 1) / rows), (position - 1) % rows
            end
            SetLayoutSize(slot, size, size)
            SetLayoutAnchor(slot, "TOPLEFT", visibilityFrame, "TOPLEFT", pad + col * size, -pad - row * size)
            -- Side rings meet directly: the visual and hit rectangle fills the
            -- existing zero-spacing cell. Outer chrome owns perimeter padding.
            if widget:GetScale() ~= widgetScale then widget:SetScale(widgetScale) end
            position = position + 1
            slot:Show()
            widget:Show()
            if flyout and flyout.Arrow and flyout.Arrow.Update then
                local open = flyout.IsOpen and flyout.IsOpen(widget) or false
                flyout.Arrow.Update(widget, "UP", open)
            end
            -- A closed popup may next open securely during combat; prepare its
            -- scale now, while ordinary placement is still permitted.
            if flyout and flyout.PlacePopup then flyout.PlacePopup(widget) end
        else
            -- Do not discard the secure action or saved record for a hidden index.
            slot:Hide()
        end
    end
end

-- Decorative siblings of the slots: the secure gate hides border/background
-- together with every button, while the outer owner handles mouseover. Never
-- parent this chrome to UIParent or add an independent combat visibility path.
function M:UpdateSideBorder()
    if InCombat() then self:RequestRefresh(); return end
    local active = layoutMode == "side" and containerFrame:GetWidth() > 0
        and containerFrame:GetHeight() > 0
    if not active or not FluxBorder then
        if sideBorderHost then sideBorderHost:Hide() end
        return
    end
    if not sideBorderHost then
        sideBorderHost = CreateFrame("Frame", "FluxMinimapButtonsSideBorder", visibilityFrame)
        sideBorderHost:SetAllPoints(visibilityFrame)
        sideBorderHost:EnableMouse(false)
        sideBorderHost:SetFrameStrata("MEDIUM")
        local border = FluxBorder:ApplyTo(sideBorderHost)
        border._FluxBorderOwnLayer = true
        border:EnableMouse(false)
        border:SetFrameStrata("MEDIUM")
        if border.BackgroundFrame then
            -- FluxBorder's usual BACKGROUND tier would fall behind the map.
            local background = border.BackgroundFrame
            background:EnableMouse(false)
            background:SetFrameStrata("MEDIUM")
        end
    end
    local border, level = sideBorderHost.FluxBorderFrame, visibilityFrame:GetFrameLevel()
    SetLayerLevel(sideBorderHost, level)
    if border.BackgroundFrame then SetLayerLevel(border.BackgroundFrame, level) end
    -- Place the stroke directly over the button faces in this panel.
    SetLayerLevel(border, level + 3)
    FluxBorder:SetClassColor(sideBorderHost, 1, true)
    sideBorderHost:Show()
end

function M:RefreshAppearanceAccent()
    for _, btn in ipairs(buttonWidgets) do ApplyStyle(btn) end
    if sideBorderHost and FluxBorder then
        if InCombat() then self:RequestRefresh()
        else FluxBorder:SetClassColor(sideBorderHost, 1, true) end
    end
end

local function StopHoverTicker()
    if hoverTicker then hoverTicker:Cancel(); hoverTicker = nil end
end

local function UsesMouseover()
    return layoutMode == "side" and not IsEmbedded()
        and M:GetSetting("sideVisibility") == "mouseover"
end

local function PointerInside(frame, x, y)
    local left, bottom, width, height = frame:GetRect()
    local scale = frame:GetEffectiveScale()
    if issecretvalue and (issecretvalue(left) or issecretvalue(bottom) or issecretvalue(width)
        or issecretvalue(height) or issecretvalue(scale)) then return false end
    return left and bottom and width and height and width > 0 and height > 0 and scale and scale > 0
        and x >= left * scale and x <= (left + width) * scale
        and y >= bottom * scale and y <= (bottom + height) * scale
end

local function UpdateMouseover(deferBorderCommit)
    -- The outer layout root is the hover gate. The inner gate belongs to the
    -- secure combat driver, which must never undo the hover decision each tick.
    -- No transparent clickable buttons: hidden roots also close their flyouts.
    if InCombat() or not containerFrame or not UsesMouseover() then return end
    local wasShown = containerFrame:IsShown()
    local shown = true
    if GetCursorPosition then
        local x, y = GetCursorPosition()
        shown = PointerInside(containerFrame, x, y) and true or false
        -- Both the arrow and popup are parented to the slot's visibility gate.
        -- An already-hidden root cannot have a visible child to keep it open.
        if not shown and wasShown then
            local ebs = Engine()
            local flyout = ebs and ebs.Flyout
            if flyout and flyout.GetPopup then
                for _, btn in ipairs(buttonWidgets) do
                    local popup = flyout.GetPopup(btn.Widget)
                    local arrow = flyout.GetArrow and flyout.GetArrow(btn.Widget)
                    if (popup and popup:IsVisible() and PointerInside(popup, x, y))
                        or (arrow and arrow:IsVisible() and PointerInside(arrow, x, y)) then
                        shown = true
                        break
                    end
                end
            end
        end
    end
    if wasShown == shown then return end
    containerFrame:SetShown(shown)

    -- Commit after the parent visibility changes so the first visible frame
    -- uses the settled seam. Layout refreshes commit with their other anchors.
    local junctions = FluxBorder and FluxBorder.Junctions
    if sideBorderHost and junctions then
        junctions:Invalidate(nil, containerFrame, "side button mouseover")
        if deferBorderCommit ~= true then junctions:CommitLayout() end
    end
end

local function ApplyVisibility(deferBorderCommit)
    local restricted = _G.Flux and Flux.Restricted
    local wantDriver = not IsEmbedded() and layoutMode == "side"
        and M:GetSetting("hideInCombat") and M:CanHideInCombat()
    if wantDriver and not driverInstalled then
        driverInstalled = restricted.RegisterPagingDriver(visibilityFrame, "visibility", "[combat] hide; show") and true or false
    elseif not wantDriver and driverInstalled then
        if restricted.UnregisterPagingDriver(visibilityFrame, "visibility") then driverInstalled = false end
    end
    if not driverInstalled then visibilityFrame:Show() end
    if UsesMouseover() then
        UpdateMouseover(deferBorderCommit)
        local timer = _G.Flux and Flux.Timer or C_Timer
        if not hoverTicker and timer and timer.NewTicker then
            hoverTicker = timer.NewTicker(0.1, UpdateMouseover)
        end
    else
        StopHoverTicker()
        containerFrame:Show()
    end
end

function M:Show()
    if InCombat() then self:RequestRefresh(); return end
    if containerFrame then
        ApplyVisibility()
    end
end

function M:Hide()
    if InCombat() then self:RequestRefresh(); return end
    StopHoverTicker()
    if boot then boot:UnregisterEvent("CURSOR_CHANGED") end
    if containerFrame then containerFrame:Hide() end
    if driverInstalled then
        local restricted = _G.Flux and Flux.Restricted
        if restricted and restricted.UnregisterPagingDriver(visibilityFrame, "visibility") then
            driverInstalled = false
        end
    end
end

function M:IsShown()
    return containerFrame and containerFrame:IsShown() or false
end

function M:PositionInWindow(parentFrame)
    if type(parentFrame) == "table" and parentFrame.frame then parentFrame = parentFrame.frame end
    if not parentFrame or not parentFrame.SetPoint then return end
    embeddedHost, embeddedVisible = parentFrame, true
    self:RefreshLayout()
end

function M:OnEmbedStateChanged(shown)
    embeddedVisible = shown and true or false
    self:RefreshLayout()
end

function M:RefreshLayout()
    if InCombat() then self:RequestRefresh(); return end
    refreshPending = false
    if IsEmbedded() then
        layoutMode = embeddedHost and embeddedVisible and "embedded" or nil
    else
        layoutMode = self:GetSetting("sideEnabled") and "side" or nil
    end
    -- Auras have independent screen anchors; keep their reserved space in sync
    -- even when disabling the strip or returning to an embedded minimap.
    if FluxMinimap and FluxMinimap.PositionBuffFrames then FluxMinimap:PositionBuffFrames() end
    if not layoutMode then
        self:Hide()
        return
    end
    if self:GetSetting("autoGrow") or (layoutMode == "side" and self:GetSetting("sideHideEmpty")) then
        boot:RegisterEvent("CURSOR_CHANGED")
    else
        boot:UnregisterEvent("CURSOR_CHANGED")
    end
    self:CreateContainer()
    self:CreateButtons()
    self:LayoutSlots()
    ApplyVisibility(true)
end

function M:RequestRefresh()
    if InCombat() then
        refreshPending = true
        local combat = _G.Flux and Flux.Combat
        if combat and combat.Defer then
            combat.Defer("minimap.extra.layout", function() M:RequestRefresh() end)
        end
        return
    end
    refreshPending = false
    if FluxMinimap and FluxMinimap.RefreshEmbeddedLayout and IsEmbedded() then
        FluxMinimap:RefreshEmbeddedLayout()
    else
        self:RefreshLayout()
    end
    if FluxMinimap and FluxMinimap.EnforcePosition then FluxMinimap:EnforcePosition() end
    -- Map movement changes the below-map boundary; settle once with current geometry.
    if not IsEmbedded() and self:GetSetting("sideEnabled") then self:RefreshLayout() end
    if FluxMinimap and FluxMinimap.UpdateQuestTrackerPosition then FluxMinimap:UpdateQuestTrackerPosition() end
    if FluxMinimap and FluxMinimap.NotifyInfoFrameLayoutChanged then FluxMinimap.NotifyInfoFrameLayoutChanged() end
    if FluxBorder and FluxBorder.Junctions then FluxBorder.Junctions:CommitLayout() end
end

function M:Initialize()
    if isInitialized then return end
    isInitialized = true
    LoadSavedVars()
    self:RequestRefresh()
end

boot = CreateFrame("Frame")
boot:RegisterEvent("PLAYER_LOGIN")
boot:RegisterEvent("PLAYER_REGEN_DISABLED")
boot:RegisterEvent("PLAYER_REGEN_ENABLED")
boot:RegisterEvent("DISPLAY_SIZE_CHANGED")
boot:RegisterEvent("UI_SCALE_CHANGED")
boot:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then
        M:Initialize()
        M:RefreshButtons()
    elseif event == "PLAYER_REGEN_DISABLED" then
        StopHoverTicker()
    elseif event == "PLAYER_REGEN_ENABLED" then
        if refreshPending then M:RequestRefresh()
        elseif containerFrame and layoutMode then ApplyVisibility() end
    elseif event == "CURSOR_CHANGED" then
        -- ClearCursor can fire synchronously before EBS saves the accepted drop.
        -- Coalesce until the callback finishes, then reconcile the spare slot.
        M:QueueRefresh()
    elseif isInitialized then
        M:RequestRefresh()
    end
end)
if _G.Flux and Flux.AfterLogin then Flux.AfterLogin(function() M:Initialize() end) end
_G.FluxMinimapButtons = M
