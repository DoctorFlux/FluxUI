-- Exercise the real HUD code against native world hover and default anchors.
-- Desktop checks cover geometry and lifecycle, while native taint is unmodeled.
local path = arg[1] or "Other/FluxHUDTooltip.lua"
local function read(file)
    local f = assert(io.open(file, "rb"))
    local result = f:read("*a"):gsub("\r\n", "\n")
    f:close()
    return result
end
local source = read(path)
local refs = "../__AddonsForRef/wow-ui-source-"
local anchorPath = "Blizzard_SharedXML/SharedTooltipTemplates.lua"
local worldPath = "Blizzard_GameTooltip/Mainline/GameTooltip.lua"
local function extract(file, declaration)
    return assert(read(file):match("function " .. declaration .. "%([^)]*%)\n.-\nend"), declaration)
end
local native = {}
for _, spec in ipairs({
    { "forever", arg[2], arg[3] },
    { "live", arg[4], arg[5] },
}) do
    local branch, anchor, world = spec[1], spec[2], spec[3]
    local root = refs .. branch .. "/Interface/AddOns/"
    native[branch] = {
        anchor = extract(anchor or root .. anchorPath, "GameTooltip_SetDefaultAnchor"),
        world = extract(world or root .. worldPath, "GameTooltipDataMixin:SetWorldCursor"),
    }
end
local legacyAnchors = {}
for _, spec in ipairs({
    { "classic", arg[6] },
    { "classic_era", arg[7] },
    { "classic_anniversary", arg[8] },
}) do
    local branch, file = spec[1], spec[2]
    legacyAnchors[branch] = extract(file or refs .. branch .. "/Interface/AddOns/Blizzard_GameTooltip/Classic/GameTooltip.lua",
        "GameTooltip_SetDefaultAnchor")
end
local checks = 0
local function check(ok, why) checks = checks + 1; assert(ok, why) end
for _, client in ipairs({ "live", "forever", "classic", "classic_era", "classic_anniversary" }) do
    local env = setmetatable({}, { __index = _G }); env._G = env
    local timers, frames = {}, {}
    local busy, forbidden, combat, protected, restricted = false, false, false, false, false
    local secret = setmetatable({}, { __lt = function() error("secret scale compared") end,
        __sub = function() error("secret scale subtracted") end })
    env.issecretvalue = function(v) return rawequal(v, secret) end
    -- WoW secret numeric values keep their numeric type; make the opaque token
    -- take that path so removing the secret guard reaches trapped arithmetic.
    env.type = function(v) if rawequal(v, secret) then return "number" end; return type(v) end
    local function frame(parent, scale)
        local w = { parent = parent, scale = scale or 1, writes = 0, pointWrites = 0,
            ownerWrites = 0, anchorWrites = 0, scripts = {}, shown = true }
        function w:GetParent() return self.parent end
        function w:GetScale() return self.scale end
        function w:GetEffectiveScale() return self.scale * (self.parent and self.parent:GetEffectiveScale() or 1) end
        function w:SetScale(v) self.scale = v; self.writes = self.writes + 1 end
        function w:IsForbidden() return forbidden end
        function w:IsProtected() return protected end
        function w:IsAnchoringRestricted() return restricted end
        function w:IsShown() return self.shown end
        function w:IsVisible() return self.shown end
        function w:Hide()
            local shown = self.shown
            self.shown = false
            if shown and self.scripts.OnHide then self.scripts.OnHide(self) end
        end
        function w:FadeOut() self:Hide() end
        function w:GetOwner() return self.owner end
        function w:SetOwner(owner, anchor)
            self.owner, self.anchor, self.point, self.shown = owner, anchor, nil, true
            self.ownerWrites = self.ownerWrites + 1
        end
        function w:GetAnchorType() return self.anchor end
        function w:SetAnchorType(anchor) self.anchor = anchor; self.anchorWrites = self.anchorWrites + 1 end
        function w:GetNumPoints() return self.point and 1 or 0 end
        function w:GetPoint() if self.point then return (table.unpack or unpack)(self.point) end end
        function w:ClearAllPoints() self.point = nil; self.pointWrites = self.pointWrites + 1 end
        function w:SetPoint(...) self.point = { ... }; self.pointWrites = self.pointWrites + 1 end
        function w:RegisterEvent() end
        function w:SetScript(k, fn) self.scripts[k] = fn end
        function w:HookScript(k, fn)
            local original = self.scripts[k]
            self.scripts[k] = function(...)
                if original then original(...) end
                fn(...)
            end
        end
        return w
    end
    env.UIParent = frame(nil, .64)
    env.WorldFrame = frame(env.UIParent, 1)
    env.GameTooltip = frame(env.UIParent, 1)
    local modern = native[client]
    if modern then env.GameTooltipDefaultContainer = frame(env.UIParent, .8) end
    local tip, container = env.GameTooltip, env.GameTooltipDefaultContainer
    local hud = frame(env.UIParent, .45)
    local owner = frame(env.UIParent, .5)
    env.FluxWindowFrame = { GetFrame = function() return hud end }
    env.CreateFrame = function() local w = frame(); frames[#frames + 1] = w; return w end
    env.C_Timer = { After = function(_, fn) timers[#timers + 1] = fn end }
    env.RunNextFrame = function(fn) timers[#timers + 1] = fn end
    env.FluxEditModeBusy = function() return busy end
    env.InCombatLockdown = function() return combat end
    local worldData, nestedOwner
    if modern then
        env.SharedTooltipDefaultContainer = container
        container.point = { "BOTTOMRIGHT", env.UIParent, "BOTTOMRIGHT", -16, 16 }
        env.GameTooltipDataMixin = {}
        env.Enum = { WorldCursorAnchorType = { None = 0, Default = 1, Cursor = 2, Nameplate = 3 } }
        env.C_TooltipInfo = { GetWorldCursor = function() return worldData end }
        env.securecallfunction = function(fn, ...) return fn(...) end
        assert(load(modern.anchor, "@native-" .. client .. "-default-anchor", "t", env))()
        assert(load(modern.world, "@native-" .. client .. "-world-cursor", "t", env))()
        tip.SetWorldCursor = env.GameTooltipDataMixin.SetWorldCursor
        function tip:GetPrimaryTooltipInfo() return self.testInfo end
        function tip:ProcessInfo(info)
            self.testInfo = info
            self.shown = true
            if nestedOwner then self:SetOwner(nestedOwner, "ANCHOR_RIGHT") end
        end
        function tip:ClearHandlerInfo() self.testInfo = nil end
        function tip:SetObjectTooltipPosition() self:SetPoint("LEFT", self.owner, "RIGHT", 12, 0) end
    else
        env.CONTAINER_OFFSET_X, env.CONTAINER_OFFSET_Y = 3, 16
        assert(load(legacyAnchors[client], "@native-" .. client .. "-default-anchor", "t", env))()
    end
    env.hooksecurefunc = function(object, method, hook)
        if type(object) == "string" then object, method, hook = env, object, method end
        local original = assert(object[method], method)
        object[method] = function(...)
            original(...)
            hook(...)
        end
    end
    local function defaultAnchor(t, parent)
        env.GameTooltip_SetDefaultAnchor(t, parent)
    end
    local function nextFrame()
        local batch = timers
        timers = {}
        for _, callback in ipairs(batch) do callback() end
    end
    local ns = { Flux = { Client = { isForever = client == "forever", isRetail = not not modern } } }
    assert(load(source, "@HUD-tooltip-scale", "t", env))("_FluxUI", ns)

    for _, leakedScale in ipairs({ .2, .35, .64, 1.8 }) do
        tip.scale = leakedScale
        check(ns.SetHUDTooltipOwner(tip, owner), client .. ": HUD placement remains available")
        check(math.abs(tip:GetEffectiveScale() - env.UIParent:GetEffectiveScale()) < 1e-8,
            client .. ": normal size restored after foreign tooltip scale " .. leakedScale)
        check(tip.owner == owner and tip.anchor == "ANCHOR_NONE", client .. ": real owner retained")
        check(tip.point[1] == "BOTTOMLEFT" and tip.point[2] == hud and tip.point[3] == "TOPLEFT"
            and tip.point[4] == 0 and tip.point[5] == 30, client .. ": exact HUD anchor retained")
        local writes = tip.writes
        ns.ApplyHUDTooltipPosition(tip)
        check(tip.writes == writes, client .. ": stable tooltips do not repeat scale writes")
    end
    env.TacoTipConfig = { tooltip_scale = 1.3 }
    tip.scale = .2; ns.ApplyHUDTooltipPosition(tip)
    check(tip.scale == 1.3, client .. ": explicit existing tooltip preference retained")
    env.TacoTipConfig.tooltip_scale = 1.1; ns.ApplyHUDTooltipPosition(tip)
    check(tip.scale == 1.1, client .. ": preference changes read live")
    for _, invalid in ipairs({ false, "small", 0, -1, math.huge, 0/0, secret }) do
        env.TacoTipConfig.tooltip_scale = invalid; tip.scale = .25
        ns.ApplyHUDTooltipPosition(tip)
        check(tip.scale == 1, client .. ": invalid or opaque setting cannot shrink tooltip")
    end
    env.TacoTipConfig = nil
    tip.parent = owner; tip.scale = .3; ns.ApplyHUDTooltipPosition(tip)
    check(math.abs(tip:GetEffectiveScale() - env.UIParent:GetEffectiveScale()) < 1e-8,
        client .. ": scaled parent cannot shrink HUD tooltip")
    tip.parent = env.UIParent
    env.UIParent.scale = .8; tip.scale = .3; ns.ApplyHUDTooltipPosition(tip)
    check(tip.scale == 1 and tip:GetEffectiveScale() == .8, client .. ": native UI scale retained")

    local function aboveWindow(t)
        local p = t.point
        if container and p and p[1] == "BOTTOMLEFT" and p[2] == container then p = container.point end
        return p and p[1] == "BOTTOMLEFT" and p[2] == hud and p[3] == "TOPLEFT"
            and p[4] == 0 and p[5] == 30
    end
    local function requestWorld(mode, parent, loot)
        if modern then
            worldData = { worldLootObjectInventoryType = loot and 1 or nil }
            tip:SetWorldCursor(env.Enum.WorldCursorAnchorType[mode], parent)
            check(tip.testInfo and tip.testInfo.tooltipData == worldData, client .. ": Blizzard filled the world tooltip")
        else
            defaultAnchor(tip, parent)
        end
    end

    tip.scale = .2
    defaultAnchor(tip, owner)
    check(#timers == 0 and tip.scale == .2 and tip.owner == owner,
        client .. ": frame-owned default tooltip stays outside the world geometry path")
    local modes = modern and { "Default", "Cursor", "Nameplate" } or { "Default" }
    for _, mode in ipairs(modes) do
        local parent = mode == "Nameplate" and owner or env.UIParent
        local expectedAnchor = mode == "Cursor" and "ANCHOR_CURSOR_RIGHT" or "ANCHOR_NONE"
        local originalOwnerWrites, originalAnchorWrites, originalScaleWrites = tip.ownerWrites, tip.anchorWrites, tip.writes
        local nativePoints = mode == "Cursor" and 0 or 1
        local originalPointWrites = tip.pointWrites
        requestWorld(mode, parent, true)
        check(#timers == 1 and tip.owner == parent and tip.anchor == expectedAnchor,
            client .. ": " .. mode .. " keeps Blizzard's anchor until next frame")
        check(tip.pointWrites == originalPointWrites + nativePoints and tip.anchorWrites == originalAnchorWrites
            and tip.writes == originalScaleWrites,
            client .. ": " .. mode .. " has no Flux geometry writes in Blizzard's call")
        local payload = tip.testInfo
        nextFrame()
        check(aboveWindow(tip) and tip.anchor == "ANCHOR_NONE", client .. ": " .. mode .. " moves above FluxWindow")
        check(tip.ownerWrites == originalOwnerWrites + 1 and tip.owner == parent and tip.testInfo == payload,
            client .. ": " .. mode .. " preserves owner and payload")
    end
    requestWorld(modern and "Cursor" or "Default", env.UIParent)
    requestWorld("Default", modern and env.UIParent or env.WorldFrame)
    check(#timers == 1, client .. ": world updates in one frame coalesce")
    nextFrame()
    check(aboveWindow(tip), client .. ": latest world update uses HUD placement")

    if modern then
        nestedOwner = owner
        requestWorld("Cursor", env.UIParent)
        check(tip.owner == owner and tip.anchor == "ANCHOR_RIGHT" and #timers == 0,
            client .. ": a native data callback can hand ownership to another tooltip")
        nestedOwner = nil
    end

    if not modern then
        requestWorld("Default", nil)
        nextFrame()
        check(aboveWindow(tip), client .. ": legacy nil parent still uses world placement")
    end

    requestWorld(modern and "Cursor" or "Default", env.UIParent)
    tip:SetOwner(owner, "ANCHOR_RIGHT")
    local untouched = tip.pointWrites
    nextFrame()
    check(tip.owner == owner and tip.anchor == "ANCHOR_RIGHT" and tip.pointWrites == untouched,
        client .. ": a newer frame-owned tooltip invalidates the pending world placement")

    requestWorld(modern and "Cursor" or "Default", env.UIParent)
    tip:SetOwner(env.UIParent, "ANCHOR_NONE")
    untouched = tip.pointWrites
    nextFrame()
    check(tip.pointWrites == untouched, client .. ": assigning the same owner starts a new tooltip")

    requestWorld(modern and "Cursor" or "Default", env.UIParent)
    tip:Hide()
    untouched = tip.pointWrites
    nextFrame()
    check(tip.pointWrites == untouched, client .. ": hidden tooltip is left alone")

    requestWorld(modern and "Cursor" or "Default", env.UIParent)
    tip:Hide()
    tip.shown = true
    untouched = tip.pointWrites
    nextFrame()
    check(tip.pointWrites == untouched, client .. ": hide invalidates pending placement even if the frame already reopened")

    combat = true
    requestWorld(modern and "Cursor" or "Default", env.UIParent)
    nextFrame()
    check(aboveWindow(tip), client .. ": ordinary live world hover remains positioned during combat")
    for _, barrier in ipairs({ "protected", "restricted", "forbidden", "edit mode" }) do
        requestWorld(modern and "Cursor" or "Default", env.UIParent)
        protected, restricted, forbidden, busy = barrier == "protected", barrier == "restricted",
            barrier == "forbidden", barrier == "edit mode"
        untouched = tip.pointWrites
        local anchors = tip.anchorWrites
        nextFrame()
        check(tip.pointWrites == untouched and tip.anchorWrites == anchors, client .. ": " .. barrier .. " blocks placement")
        protected, restricted, forbidden, busy = false, false, false, false
    end
    combat = false

    local foreign = frame(env.UIParent, .3)
    defaultAnchor(foreign, env.UIParent)
    check(foreign.scale == .3 and foreign.writes == 0, client .. ": unrelated tooltip scale untouched")
    if container then
        ns.ApplyHUDTooltipPosition(container)
        check(container.scale == .8 and container.writes == 0, client .. ": native Edit Mode container scale untouched")
    end
    busy = true; tip.scale = .2; local writes = tip.writes
    ns.ApplyHUDTooltipPosition(tip)
    check(tip.writes == writes and tip.scale == .2, client .. ": Edit Mode retains layout control")
    busy = false; forbidden = true
    ns.ApplyHUDTooltipPosition(tip)
    check(tip.writes == writes, client .. ": forbidden tooltip has no scale writes")
    forbidden = false
    tip.scale = secret; ns.ApplyHUDTooltipPosition(tip)
    check(tip.writes == writes, client .. ": opaque current scale neither compared nor overwritten")
    tip.scale = .2; combat = true; ns.SetHUDTooltipOwner(tip, owner)
    check(tip.scale == 1, client .. ": ordinary combat tooltip restores public scale")
    protected = true
    tip.scale = .2; writes = tip.writes
    ns.ApplyHUDTooltipPosition(tip)
    check(tip.writes == writes, client .. ": protected combat tooltip receives no scale write")
    protected = false
    check(#frames == 1 and #timers == 0, client .. ": deferred placement adds no frames or idle polling")
end
print("hud_tooltip_scale: " .. checks .. " checks PASS across five clients; native pixels/taint NOT RUN")
