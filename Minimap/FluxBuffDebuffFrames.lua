-- FluxBuffDebuffFrames.lua
-- Use Blizzard's actual BuffFrame and DebuffFrame. Flux only places the two
-- system frames; all aura buttons, events, styling and behavior stay Blizzard's.
local _, ns = ...
local Flux = ns and ns.Flux
local M = FluxBuffDebuffFrames or {}
FluxBuffDebuffFrames = M

local GAP, TOP, DEBUFF_X, DEBUFF_Y = 10, -10, -15, -145
local hooked = setmetatable({}, { __mode = "k" })
local scheduled, editModeActive = false, false
local anchorHandler
local PLACE_NATIVE_AURA = [[
    local frame = self:GetFrameRef("aura")
    if frame then
        frame:ClearAllPoints()
        frame:SetPoint("TOPRIGHT", "$parent", "TOPRIGHT", self:GetAttribute("x"), self:GetAttribute("y"))
    end
]]

local function Blocked()
    return InCombatLockdown() or editModeActive or (FluxEditModeBusy and FluxEditModeBusy())
end

local function HasScreenAnchor(frame, x, y)
    local count = frame:GetNumPoints()
    if (issecretvalue and issecretvalue(count)) or count ~= 1 then return false end
    local point, parent, relative, dx, dy = frame:GetPoint(1)
    if issecretvalue and (issecretvalue(point) or issecretvalue(parent) or issecretvalue(relative)
        or issecretvalue(dx) or issecretvalue(dy) or issecretvalue(x) or issecretvalue(y)) then return false end
    return point == "TOPRIGHT" and parent == UIParent and relative == "TOPRIGHT"
        and type(dx) == "number" and type(dy) == "number"
        and math.abs(dx - x) < 0.0001 and math.abs(dy - y) < 0.0001
end

local function Place(frame, x, y)
    if not frame or (frame.IsForbidden and frame:IsForbidden()) then return end
    local scale = frame.GetScale and frame:GetScale() or 1
    if (issecretvalue and issecretvalue(scale)) or type(scale) ~= "number" or scale <= 0 then return end
    local offsetX, offsetY = x / scale, y / scale
    -- Check the live anchor. A native layout pass can move it between resets.
    local ok, matches = pcall(HasScreenAnchor, frame, offsetX, offsetY)
    if ok and matches then return end
    local client = Flux and Flux.Client
    if client and (client.isForever or client.isCamelot) then
        local restricted = Flux.Restricted
        if not (restricted and restricted.PagingWorks and restricted.ExecutePaging and restricted.PagingWorks()) then return end
        -- Forever's native aura frames are UIParent children. The restricted
        -- frame methods keep their edit-mode layout and aura scripts native.
        if not frame.GetParent or frame:GetParent() ~= UIParent then return end
        anchorHandler = anchorHandler or CreateFrame("Frame", nil, UIParent, "SecureHandlerBaseTemplate")
        if not pcall(anchorHandler.SetFrameRef, anchorHandler, "aura", frame) then return end
        anchorHandler:SetAttribute("x", offsetX)
        anchorHandler:SetAttribute("y", offsetY)
        restricted.ExecutePaging(anchorHandler, PLACE_NATIVE_AURA)
        return
    end
    -- Other clients use the saved widget methods to preserve Edit Mode data.
    local clear = frame.ClearAllPointsBase or frame.ClearAllPoints
    local point = frame.SetPointBase or frame.SetPoint
    clear(frame)
    point(frame, "TOPRIGHT", UIParent, "TOPRIGHT", offsetX, offsetY)
end

function M:PositionBuffFrames()
    if Blocked() then self._pending = true; return end
    local minimap = _G.FluxMinimap
    local width = minimap and minimap.GetNormalWidth and minimap:GetNormalWidth() or 190
    local buttons = _G.FluxMinimapButtons
    local offset = buttons and buttons.GetMinimapOffset and buttons:GetMinimapOffset() or 0
    -- Beside-map buttons reserve the same horizontal space for map and auras.
    local x = -(width + GAP) + offset
    -- Screen anchors, independent of Minimap and its embedded parent/size.
    -- Preserve Blizzard's 15px horizontal and 145px vertical row separation.
    Place(_G.BuffFrame, x, TOP)
    Place(_G.DebuffFrame, x + DEBUFF_X, TOP + DEBUFF_Y)
    self._pending = nil
end

local function Schedule()
    if scheduled then return end
    scheduled = true
    C_Timer.After(0, function()
        scheduled = false
        M:RefreshBlizzardAuraFrames()
    end)
end

function M:RefreshBlizzardAuraFrames()
    for _, frame in pairs({ _G.BuffFrame, _G.DebuffFrame }) do
        if frame.ApplySystemAnchor and not hooked[frame] then
            hooked[frame] = true
            -- Lua layout method only. Defer our placement until Blizzard's pass
            -- ends; never hook widget methods or call the native aura updater.
            hooksecurefunc(frame, "ApplySystemAnchor", Schedule)
        end
    end
    self:PositionBuffFrames()
end

function M:TryInstallBlizzardAuraSqueezeHooks()
end

function M:RefreshBlizzardBuffDebuffSqueeze()
end

function M:HookConsolidatedBuffs()
end

function M:InstallOnMinimap(minimap)
    if not minimap then
        return
    end
    minimap.RefreshBlizzardAuraFrames = function()
        M:RefreshBlizzardAuraFrames()
    end
    minimap.TryInstallBlizzardAuraSqueezeHooks = function()
        M:TryInstallBlizzardAuraSqueezeHooks()
    end
    minimap.RefreshBlizzardBuffDebuffSqueeze = function()
        M:RefreshBlizzardBuffDebuffSqueeze()
    end
    minimap.PositionBuffFrames = function()
        M:PositionBuffFrames()
    end
end

if FluxMinimap then
    M:InstallOnMinimap(FluxMinimap)
end

local watcher = CreateFrame("Frame")
for _, event in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "ADDON_LOADED", "EDIT_MODE_LAYOUT_APPLIED", "UI_SCALE_CHANGED", "DISPLAY_SIZE_CHANGED" }) do
    if not C_EventUtils or C_EventUtils.IsEventValid(event) then watcher:RegisterEvent(event) end
end
watcher:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" and name ~= "Blizzard_BuffFrame" then return end
    Schedule()
end)
if EventRegistry and EventRegistry.RegisterCallback then
    EventRegistry:RegisterCallback("EditMode.Enter", function()
        editModeActive = true
    end)
    EventRegistry:RegisterCallback("EditMode.Exit", function()
        editModeActive = false
        Schedule()
    end)
end

_G.FluxBuffDebuffFrames = M
