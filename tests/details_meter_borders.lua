-- Replay the two production docking paths and Details' native paint hooks.
local tintSource = arg[1] or "Battlezonemap/FluxDetailsWoWSkinTint.lua"
local layoutSource = arg[2] or "Battlezonemap/FluxDetails.lua"
local skinSource = arg[3] or "Battlezonemap/FluxMeterSkin.lua"
local checks = 0
local function check(value, message)
    checks = checks + 1
    assert(value, message)
end

local function region(shown)
    local part = {shown = shown, alpha = 1}
    function part:IsShown() return self.shown end
    function part:Show() self.shown = true end
    function part:Hide() self.shown = false end
    function part:SetAlpha(value) self.alpha = value end
    function part:SetVertexColor(...) self.color = {...} end
    return part
end

local header, rail, footer, fill, icon = region(true), region(true), region(false), region(true), region(true)
local base = {cabecalho = {top_bg = header, atributo_icon = icon}, rodape = {direita = footer},
    barra_direita = rail, Background = fill}
function base:ClearAllPoints() self.points = {} end
function base:SetPoint(...) self.points[#self.points + 1] = {...} end
function base:SetScale(value) self.scale = value end
local instance = {baseframe = base, color = {1, 1, 1, .8}}
local spare = {baseframe = {barra_direita = region(true)}}
local shown, applications, releases = {}, 0, 0
local available = true
local env = setmetatable({
    FluxDetails = {IsEmbedded = function() return true end},
    FluxBorder = {GetThemedVertexRGB = function() return .3, .5, .7 end},
    FluxMeterSkin = {
        HEADER_HEIGHT = 14,
        ApplyPaneBorder = function(_, frame, scale, top, parent, keepHeader)
            if not available then return false end
            applications = applications + 1
            shown[frame] = {scale = scale, top = top, parent = parent, keepHeader = keepHeader}
            return true
        end,
        HidePaneBorder = function(_, frame) shown[frame] = nil; releases = releases + 1 end,
    },
    Details = {
        tabela_instancias = {instance, spare},
        InstanceColor = function() rail:Show() end,
        StatusBarColor = function() footer:Show() end,
    },
    EnsureEmbeddedParentage = function(inst, parent) inst.baseframe.parent = parent end,
    WithEmbedAnchorWrite = function(_, action) action() end,
    CreateFrame = function() return {RegisterEvent = function() end, SetScript = function() end} end,
    hooksecurefunc = function(object, method, callback)
        local original = object[method]
        object[method] = function(...) original(...); callback(...) end
    end,
}, {__index = _G})
env._G = env

assert(loadfile(tintSource, "t", env))()
local tint = env.FluxDetailsWoWSkinTint
local input = assert(io.open(layoutSource))
local source = input:read("*a"); input:close()
local first = assert(source:find("local function ForceCorrectPosition(", 1, true))
local last = assert(source:find("local function ReassertEmbeddedInstance(", first, true))
local legacy, grid = assert(load(source:sub(first, last - 1) .. "return ForceCorrectPosition, ForceGridPosition",
    "@Details meter positioning", "t", env))()

local parent = {}
available = false
grid(instance, parent, 0, 1, 20, 0)
tint.ApplyToInstance(instance)
check(applications == 0 and rail:IsShown() and rail.alpha == .8, "Details keeps its own rails without the shared border")
available = true
tint.RefreshAllEmbeddedInstances()
check(applications == 0 and spare.baseframe.barra_direita:IsShown(), "appearance refresh cannot allocate borders on undocked instances")
grid(instance, parent, 0, 1, 20, 0)
tint.ApplyToInstance(instance)
check(applications == 1 and shown[base] and shown[base].scale == 1 and shown[base].top == 14
    and shown[base].keepHeader, "grid docking applies the shared border under the existing title plate")
check(base.parent == parent and base.points[1][5] == -20 and base.scale == 1, "the border leaves Details body geometry intact")
check(header:IsShown() and header.alpha == .8 and fill:IsShown() and fill.alpha == 1 and icon.alpha == .8,
    "the title fill, body fill and toolbar icon keep their Details behavior")
check(not rail:IsShown() and not footer:IsShown(), "Details sides and footer do not overlap the shared border")

tint.EnsureInstanceColorHook()
env.Details.InstanceColor(instance)
env.Details.StatusBarColor(instance)
check(not rail:IsShown() and not footer:IsShown() and header:IsShown(), "native repaint keeps only the old title plate visible")
check(applications == 1, "paint hooks do not reapply the border")

tint.HidePaneBorder(instance)
check(releases == 1 and not shown[base] and rail:IsShown() and not footer:IsShown() and header:IsShown(),
    "release restores each stock piece to its saved visibility")
legacy(instance, parent, 18, 0)
tint.ApplyToInstance(instance)
check(applications == 2 and shown[base] and shown[base].top == 14 and shown[base].keepHeader
    and base.points[1][5] == -18 and not rail:IsShown(), "legacy docking also follows the shared border")

local function productionFunction(name)
    local start = assert(source:find("local function " .. name .. "(", 1, true), name)
    local finish = assert(source:find("\nend", start, true), name)
    return source:sub(start, finish + 3)
end

local instances = {}
for i = 1, 6 do
    local frame = region(false)
    frame.ClearAllPoints, frame.SetPoint, frame.SetScale = base.ClearAllPoints, base.SetPoint, base.SetScale
    instances[i] = {baseframe = frame, meu_id = i}
end
env.Details.tabela_instancias = instances
local ensures, assigns, frameLevels, restoreHooks, instanceHooks = 0, 0, 0, 0, 0
env.EnsureNWindows = function() ensures = ensures + 1; return instances end
env.AssignSlot = function(_, _, plugins) assigns = assigns + 1; return plugins end
env.SetDetailsFrameLevels = function() frameLevels = frameLevels + 1 end
env.EnsureClassPositionRestoreHooks = function() restoreHooks = restoreHooks + 1 end
env.InstallEmbedPositionHooks = function() instanceHooks = instanceHooks + 1 end
env.ForceCorrectPosition, env.ForceGridPosition = legacy, grid
function parent:GetWidth() return 420 end
function parent:GetHeight() return 270 end

local neighbors = {}
function env.FluxMeterSkin:SetPaneNeighbors(frame, hasLeft, hasRight, gapAbove, hasBelow, perimeterInset, topInset)
    check(shown[frame] ~= nil, "Details applies the border before describing its neighbors")
    neighbors[#neighbors + 1] = {frame = frame, left = hasLeft, right = hasRight, gap = gapAbove,
        below = hasBelow, inset = perimeterInset, topInset = topInset}
end

local layoutChunk = {"local isEmbedded = true", "local embedLayoutByInstId = {}"}
for _, name in ipairs({"EMBED_TOP_ROW_FRAC_DEFAULT", "EMBED_TOP_ROW_FRAC_MIN", "EMBED_TOP_ROW_FRAC_MAX",
    "EMBED_DAMAGE_TOP_OFF", "EMBED_HEAL_TOP_OFF", "EMBED_ROW_GAP", "METER_GRID_LEFT_COL_FRAC"}) do
    layoutChunk[#layoutChunk + 1] = "local " .. name .. " = " .. assert(source:match("local " .. name .. " = ([%d%.]+)"), name)
end
for _, name in ipairs({"GetEmbedContainerWidth", "NormalizeColFracsEmbed", "PositionWindow", "PositionWindowGrid", "LayoutMeterGrid"}) do
    layoutChunk[#layoutChunk + 1] = productionFunction(name)
end
layoutChunk[#layoutChunk + 1] = "return LayoutMeterGrid, EMBED_ROW_GAP, embedLayoutByInstId"
local layout, rowGap, trackedPositions = assert(load(table.concat(layoutChunk, "\n"), "@Details meter grid seams", "t", env))()
local headerGap = rowGap - env.FluxMeterSkin.HEADER_HEIGHT
local function expectNeighbors(index, left, right, gap, below, label)
    local observed = neighbors[index]
    check(observed and observed.frame == instances[index].baseframe and observed.left == left and observed.right == right
        and observed.gap == gap and observed.below == below, label)
end

local slot = {kind = "attr", attribute = 1}
layout(parent, {topSlots = {slot}})
check(#neighbors == 1, "a one-pane layout describes one border")
expectNeighbors(1, false, false, nil, false, "a single pane owns all of its outside edges")
check(neighbors[1].inset == nil and neighbors[1].topInset == nil,
    "a floating layout receives no host perimeter or top inset")

neighbors = {}
layout(parent, {topSlots = {slot}, bottomSlots = {slot}})
check(#neighbors == 2, "stacked single panes describe each border")
expectNeighbors(1, false, false, nil, true, "the upper single-pane row shares only its bottom seam")
expectNeighbors(2, false, false, headerGap, false, "the lower single-pane row forwards the visible title gap")

neighbors = {}
layout(parent, {topSlots = {slot, slot}, bottomSlots = {slot, slot, slot},
    topColFracs = {.35, .65}, bottomColFracs = {.2, .45, .35}})
check(#neighbors == 5 and instances[1].baseframe.points[2][4] ~= instances[3].baseframe.points[2][4],
    "all frames in a staggered layout reach the border skin with unequal row splits")
expectNeighbors(1, false, true, nil, true, "upper left pane keeps the outside left edge")
expectNeighbors(2, true, false, nil, true, "upper right pane shares only its inner and bottom seams")
expectNeighbors(3, false, true, headerGap, false, "lower left pane keeps the outside left and bottom edges")
expectNeighbors(4, true, true, headerGap, false, "the lower middle pane shares both side seams")
expectNeighbors(5, true, false, headerGap, false, "lower right pane keeps the outside right and bottom edges")
check(trackedPositions[2] and trackedPositions[3] and trackedPositions[4] and trackedPositions[5],
    "the expanded grid records all positions before shrinking")

neighbors = {}
layout(parent, {bottomSlots = {slot}})
check(#neighbors == 1 and shown[instances[2].baseframe] == nil and shown[instances[5].baseframe] == nil,
    "after collapsing the grid, unused Details panes release their borders")
expectNeighbors(1, false, false, nil, false, "an authored empty upper row creates no stale adjacency")
check(trackedPositions[1] and trackedPositions[1].mode == "stack" and trackedPositions[2] == nil
    and trackedPositions[3] == nil and trackedPositions[4] == nil and trackedPositions[5] == nil,
    "structural shrink discards retired positions and keeps the remaining pane's new position")

-- Use the real shared pixel helpers with a fractional origin and a scaled host.
local pixelEnv = setmetatable({PixelUtil = {GetPixelToUIUnitFactor = function() return .75 end}}, {__index = _G})
pixelEnv._G = pixelEnv
assert(loadfile(skinSource, "t", pixelEnv))()
env.FluxMeterSkin.GetGridPixelCoordinates = pixelEnv.FluxMeterSkin.GetGridPixelCoordinates
env.FluxMeterSkin.SnapGridOffset = pixelEnv.FluxMeterSkin.SnapGridOffset
env.FluxWindowFrame = {frame = parent}
parent.FluxBorderFrame = {}
function parent:GetEffectiveScale() return 1.2 end
function parent:GetLeft() return 17.31 end
function parent:GetTop() return 290.19 end
local function near(a, b) return math.abs(a - b) < 1e-8 end
local function pixelAligned(value, pixel)
    local units = value / pixel
    return near(units, math.floor(units + .5))
end
local pixel = .75 / 1.2
local resized = {topSlots = {slot, slot}, bottomSlots = {slot}, topColFracs = {.46, .54}, topRowFrac = .60}
layout(parent, resized)
local leftFrame, rightFrame, bottomFrame = instances[1].baseframe, instances[2].baseframe, instances[3].baseframe
local oldSplit = rightFrame.points[1][4]
local oldDivider = leftFrame.points[2][5]
local originalEnsures, originalAssigns, originalLevels, originalClHooks, originalInstHooks =
    ensures, assigns, frameLevels, restoreHooks, instanceHooks

resized.topColFracs, resized.topRowFrac = {.351, .649}, .513
neighbors = {}
layout(parent, resized, true)
check(ensures == originalEnsures and assigns == originalAssigns and frameLevels == originalLevels
    and restoreHooks == originalClHooks and instanceHooks == originalInstHooks,
    "geometry-only reflow skips window creation, type assignment and full docking hooks")
check(not near(rightFrame.points[1][4], oldSplit) and not near(leftFrame.points[2][5], oldDivider),
    "geometry-only reflow moves existing grid and stack anchors")
check(#neighbors == 3 and neighbors[1].inset == 0 and neighbors[2].inset == 0 and neighbors[3].inset == 0
    and leftFrame.points[1][4] == 0 and rightFrame.points[2][4] == 0
    and bottomFrame.points[1][4] == 0 and bottomFrame.points[2][4] == 0,
    "grid and single-row bodies stay inside the host perimeter during reflow")
check(neighbors[1].topInset == 6 and neighbors[2].topInset == 6 and neighbors[3].topInset == nil,
    "only the upper row under the host frame forwards the six-unit top inset")
check(rowGap == env.FluxMeterSkin.HEADER_HEIGHT and neighbors[3].gap == 0,
    "the lower title meets the divider while its body reserves the full fourteen-unit header")
local split = rightFrame.points[1][4]
check(near(parent:GetWidth() + leftFrame.points[2][4], split)
    and pixelAligned(parent:GetLeft() + split, pixel) and not pixelAligned(split, pixel),
    "both column sides share one screen-space pixel at the fractional host origin")
local divider = parent:GetTop() - parent:GetHeight() + leftFrame.points[2][5]
local lowerBodyTop = parent:GetTop() + bottomFrame.points[1][5]
check(pixelAligned(divider, pixel) and near(divider - lowerBodyTop, rowGap)
    and not pixelAligned(divider - parent:GetTop(), pixel),
    "row positions derive from one screen-space pixel divider and retain the Details body gap")

neighbors = {}
layout(parent, {topSlots = {slot}})
check(#neighbors == 1 and neighbors[1].topInset == 6,
    "a single pane in the upper row also forwards the host top inset")

print(string.format("Details meter borders: %d checks passed", checks))
