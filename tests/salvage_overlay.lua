-- lua tests/salvage_overlay.lua; exercises the real overlay with strict UI mocks.
local checks = 0
local function check(value, message)
    assert(value, message)
    checks = checks + 1
end
local function near(a, b) return type(a) == "number" and math.abs(a - b) < 0.00001 end
local noop = function() end
local unpackArgs = table.unpack or unpack
local function loadInEnvironment(code, name, env)
    if setfenv then return setfenv(assert(loadstring(code, name)), env) end
    return assert(load(code, name, "t", env))
end
local function loadFixtureFile(name, env)
    if setfenv then return setfenv(assert(loadfile(name)), env) end
    return assert(loadfile(name, "t", env))
end
local path = "Salvage/FluxSalvage_Overlay.lua"
local file = assert(io.open(path, "r"))
local source = file:read("*a")
file:close()

local function fixture(branch, options, code)
    options = options or {}
    local env = setmetatable({}, { __index = _G })
    env._G, env.frames, env.atlasCalls = env, {}, 0
    env.combat, env.drivers, env.shines = false, {}, {}
    env.unpack = unpackArgs
    env.WOW_PROJECT_MAINLINE, env.WOW_PROJECT_ID = 1, (branch == "live" or branch == "forever") and 1 or 2
    env.InCombatLockdown = function() return env.combat end
    env.CreateColor = function(r, g, b)
        return { GetRGB = function() return r, g, b end }
    end
    env.Flux = {
        Client = { isCamelot = branch == "forever", isForever = branch == "forever" },
        Restricted = { Works = function() return branch ~= "forever" end },
    }
    local function atlasInfo()
        if options.queryError then error("atlas metadata unavailable") end
        return options.atlas and { width = 256, height = 256 } or nil
    end
    if options.probe == "cap" then
        env.Flux.Cap = { HasAtlas = function() return options.atlas end }
    elseif options.probe == "legacy" then
        env.GetAtlasInfo = atlasInfo
    elseif options.probe ~= "none" then
        env.C_Texture = { GetAtlasInfo = atlasInfo }
    end
    local function texture()
        local t = { shown = true }
        function t:SetAllPoints(owner) self.allPoints = owner end
        function t:SetPoint(...) self.point = { ... } end
        function t:SetColorTexture(...) self.colorTexture = { ... } end
        function t:SetVertexColor(...) self.vertexColor = { ... } end
        function t:SetSize(w, h) self.width, self.height = w, h end
        function t:SetHeight(h) self.height = h end
        function t:SetWidth(w) self.width = w end
        function t:GetHeight() return self.height or 4 end
        function t:GetWidth() return self.width or 4 end
        function t:SetDesaturated(value) self.desaturated = value end
        function t:SetAtlas(atlas)
            env.atlasCalls = env.atlasCalls + 1
            if options.setAtlasError then error("atlas unavailable to texture") end
            self.atlas, self.painted = atlas, options.atlas
        end
        return t
    end
    env.CreateFrame = function(_, name, parent, template)
        local protected = template and template:find("Secure", 1, true)
        assert(not protected or not env.combat, "protected frame creation during combat")
        local f = { parent = parent, scripts = {}, hooks = {}, events = {}, attrs = {},
            textures = {}, animations = {}, shown = true, protected = protected, width = 32, height = 32 }
        local function mutate()
            assert(not protected or not env.combat, "protected frame mutation during combat")
        end
        function f:SetScript(event, callback) self.scripts[event] = callback end
        function f:HookScript(event, callback)
            self.hooks[event] = self.hooks[event] or {}
            self.hooks[event][#self.hooks[event] + 1] = callback
        end
        function f:RunScript(event, ...)
            if self.scripts[event] then self.scripts[event](self, ...) end
            for _, callback in ipairs(self.hooks[event] or {}) do callback(self, ...) end
        end
        function f:RegisterEvent(event) self.events[event] = true end
        function f:UnregisterAllEvents() self.events = {} end
        function f:SetAttribute(key, value)
            mutate()
            if self.attrs[key] ~= value then
                self.attrs[key] = value
                self:RunScript("OnAttributeChanged", key, value)
            end
        end
        function f:GetAttribute(key) return self.attrs[key] end
        function f:Show()
            mutate()
            if not self.shown then self.shown = true; self:RunScript("OnShow") end
        end
        function f:Hide()
            mutate()
            if self.shown then self.shown = false; self:RunScript("OnHide") end
        end
        function f:IsShown() return self.shown end
        function f:ClearAllPoints() mutate(); self.point = nil end
        function f:SetPoint(...) mutate(); self.point = { ... } end
        function f:SetSize(w, h) mutate(); self.width, self.height = w, h end
        function f:GetSize() return self.width, self.height end
        function f:GetScale() return 0.5 end
        function f:GetScaledRect() return 100, 50, 32, 32 end
        function f:GetFrameLevel() return 3 end
        function f:SetFrameLevel(level) mutate(); self.level = level end
        function f:EnableMouse(value) mutate(); self.mouse = value end
        function f:CreateTexture()
            local t = texture()
            self.textures[#self.textures + 1] = t
            return t
        end
        function f:CreateAnimationGroup()
            local group = { plays = 0, stops = 0, animations = {} }
            function group:SetLooping(value) self.looping = value end
            function group:Play() self.plays = self.plays + 1; self.playing = true end
            function group:Stop() self.stops = self.stops + 1; self.playing = false end
            function group:CreateAnimation(kind)
                local a = { kind = kind }
                function a:SetTarget(value) self.target = value end
                function a:SetDuration(value) self.duration = value end
                function a:SetFlipBookColumns(value) self.columns = value end
                function a:SetFlipBookRows(value) self.rows = value end
                function a:SetFlipBookFrames(value) self.frames = value end
                self.animations[#self.animations + 1] = a
                return a
            end
            self.animations[#self.animations + 1] = group
            return group
        end
        f.SetFrameStrata, f.SetToplevel, f.RegisterForClicks = noop, noop, noop
        if template and template:find("AutoCastShineTemplate", 1, true) then
            f.sparkles = { texture(), texture() }
        end
        env.frames[#env.frames + 1] = f
        if name then env[name] = f end
        return f
    end
    env.UIParent = env.CreateFrame("Frame")
    env.owner = env.CreateFrame("Button")
    env.GameTooltip = { GetOwner = function() return env.owner end }
    env.C_Spell = { GetSpellName = function(id) return "Spell " .. id end }
    env.RegisterAttributeDriver = function(frame, key, driver)
        assert(not env.combat, "attribute driver changed during combat")
        env.drivers[#env.drivers + 1] = { frame, key, driver }
    end
    if options.shine then
        env.AutoCastShine_AutoCastStart = function(frame, ...)
            env.shines[#env.shines + 1] = { ... }
            frame.shining = true
        end
        env.AutoCastShine_AutoCastStop = function(frame) frame.shining = false end
    end
    env.FluxSalvage = {
        GetModifier = function() return env.modifier or "ALT" end,
        ModifierActive = function() return true end,
        ModifierReleased = function() return false end,
        RegisterModifierCallback = function(callback) env.modifierCallback = callback end,
    }
    env.fire = function(event, ...)
        for _, f in ipairs(env.frames) do
            if f.events[event] then f:RunScript("OnEvent", event, ...) end
        end
    end
    loadInEnvironment(code or source, "@" .. path, env)()
    return env, env.FluxSalvage, env.FluxSalvage.Overlay
end

local function exercise(branch, options, code)
    local env, S, overlay = fixture(branch, options, code)
    local label = branch .. ": "
    local nativeShine = options.shine
    local atlas = not nativeShine and options.atlas and not options.setAtlasError
        and not options.queryError and options.probe ~= "none"
    check(not overlay:IsShown(), label .. "overlay starts hidden")
    check(#overlay.textures == (nativeShine and 0 or 1), label .. "one persistent custom texture")
    check(#overlay.animations == (atlas and 1 or 0), label .. "animate only a usable flipbook")
    if not nativeShine then
        local t = overlay.textures[1]
        if atlas then
            check(t.atlas == "UI-HUD-ActionBar-Proc-Loop-Flipbook" and t.painted and t.desaturated,
                label .. "preserve the available native proc atlas")
            local group, anim = overlay.animations[1], overlay.animations[1].animations[1]
            check(group.looping == "REPEAT" and anim.kind == "FlipBook" and anim.target == t
                and anim.duration == 1 and anim.columns == 5 and anim.rows == 6 and anim.frames == 30,
                label .. "preserve native animation timing")
        else
            check(t.allPoints == overlay and t.colorTexture and t.colorTexture[1] == 1
                and t.colorTexture[2] == 1 and t.colorTexture[3] == 1
                and t.colorTexture[4] > 0 and t.colorTexture[4] < 1,
                label .. "missing/unusable atlas has a visible, tintable translucent fill")
        end
        if not options.atlas or options.queryError or options.probe == "none" then
            check(env.atlasCalls == 0, label .. "do not assign an unverified atlas")
        end
    else
        check(overlay.sparkles[1]:GetWidth() == 12 and overlay.sparkles[1]:GetHeight() == 12,
            label .. "preserve native shine size")
    end
    for _, rgb in ipairs({ { 1, 0, 0 }, { 0, 1, 0 }, { 0.6, 0, 0.8 }, { 0, 0.5, 1 }, { 1, 1, 1 } }) do
        local color = env.CreateColor(unpackArgs(rgb))
        S.ApplySpellToBagSlot(0, 2, 1804, color, env.owner)
        check(overlay:IsShown() and overlay:GetAttribute("target-bag") == 0
            and overlay:GetAttribute("target-slot") == 2, label .. "bag-slot overlay remains interactive")
        check(overlay:GetAttribute("type1") == "spell" and overlay:GetAttribute("typerelease") == "spell"
            and overlay:GetAttribute("spell") == (branch == "forever" and "Spell 1804" or 1804),
            label .. "retain client-specific secure spell action")
        local paintedColor = nativeShine and env.shines[#env.shines] or overlay.textures[1].vertexColor
        check(paintedColor and near(paintedColor[1], rgb[1]) and near(paintedColor[2], rgb[2])
            and near(paintedColor[3], rgb[3]), label .. "retain salvage family color")
        check(overlay.point[1] == "BOTTOMLEFT" and overlay.point[4] == 200 and overlay.point[5] == 100
            and overlay.width == 64 and overlay.height == 64, label .. "preserve scaled item anchoring")
        if atlas then
            local t = overlay.textures[1]
            check(near(t.width, 64 * 1.4) and near(t.height, 64 * 1.4)
                and overlay.animations[1].playing, label .. "preserve glow extent/play state")
        elseif not nativeShine then
            check(overlay.textures[1].allPoints == overlay and not overlay.textures[1].width,
                label .. "fallback fill follows item bounds without oversizing")
        end
        S.SetOverlayColor(nil)
        S.HideOverlay()
        check(not overlay:IsShown() and overlay.scripts.OnUpdate == nil
            and overlay:GetAttribute("spell") == nil, label .. "hide clears active action/update")
        if atlas then check(not overlay.animations[1].playing, label .. "hidden flipbook stops") end
        if nativeShine then check(not overlay.shining, label .. "hidden native shine stops") end
    end
    check(#overlay.textures == (nativeShine and 0 or 1)
        and #overlay.animations == (atlas and 1 or 0), label .. "reuse artwork across repeated hovers")

    -- Appearance updates are legal in combat; secure setup and tooltip arming are not.
    env.combat = true
    S.SetOverlayColor(env.CreateColor(0.2, 0.4, 0.6))
    S.HandleTooltip({ IsForbidden = function() return false end })
    S.OnModifierChanged()
    check(not overlay:IsShown() and overlay:GetAttribute("spell") == nil, label .. "combat cannot arm salvage")
    local ran, drivers = 0, #env.drivers
    S.Defer(function() ran = ran + 1 end)
    env.modifier = "CTRL"
    env.modifierCallback()
    env.fire("PLAYER_REGEN_ENABLED")
    check(ran == 0 and #env.drivers == drivers, label .. "protected work waits through lockdown")
    env.combat = false
    env.fire("PLAYER_REGEN_ENABLED")
    env.fire("PLAYER_REGEN_ENABLED")
    check(ran == 1 and #env.drivers == drivers + (branch == "forever" and 0 or 1),
        label .. "deferred work flushes once; Forever retains its non-snippet route")
end

for _, branch in ipairs({ "live", "classic_era", "classic_anniversary", "classic", "forever" }) do
    exercise(branch, { atlas = true })
    exercise(branch, { atlas = false })
    exercise(branch, { atlas = true, setAtlasError = true })
    exercise(branch, { atlas = true, probe = "cap" })
    exercise(branch, { atlas = false, probe = "cap" })
    exercise(branch, { atlas = true, probe = "legacy" })
    exercise(branch, { atlas = false, probe = "legacy" })
    exercise(branch, { atlas = true, queryError = true })
    exercise(branch, { probe = "none" })
    exercise(branch, { shine = true })
end

for _, branch in ipairs({ "live", "forever" }) do
    local env, salvage = fixture(branch)
    local slots, incomplete = 0, false
    env.Enum = { SpellBookSpellBank = { Player = 0 } }
    env.C_SpellBook = {
        GetNumSpellBookSkillLines = function() return 1 end,
        GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = 2 } end,
        GetSpellBookItemInfo = function(slot)
            slots = slots + 1
            if incomplete and slots == 2 then return nil end
            return { name = "Spell " .. slot, spellID = slot }
        end,
    }
    env.IsPlayerSpell = function() return false end
    env.wipe = function(values)
        for key in pairs(values) do values[key] = nil end
    end
    salvage.Data, salvage.Colors = {}, {}
    local classifyPath = arg[1] or "Salvage/FluxSalvage_Classify.lua"
    loadFixtureFile(classifyPath, env)()
    salvage.ResolveItemID = function() return 5000 end
    salvage.ApplySpell = function() error("an ordinary item unexpectedly armed a spell") end
    local tooltip = { IsForbidden = function() return false end, NumLines = function() return 0 end }
    salvage.HandleTooltip(tooltip, {}, 0, 1, env.owner)
    check(slots == 2, branch .. ": complete spellbook sampled once per cold hover")
    salvage.HandleTooltip(tooltip, {}, 0, 1, env.owner)
    check(slots == 2, branch .. ": complete miss still caches across hovers")
    salvage.InvalidateClassifyCache()
    slots, incomplete = 0, true
    salvage.HandleTooltip(tooltip, {}, 0, 1, env.owner)
    check(slots == 4, branch .. ": an unavailable slot keeps the second lookup")
end


for _, branch in ipairs({ "live", "forever", "classic" }) do
    local env, salvage, overlay = fixture(branch)
    local itemID, reason, hint, message, gear, reserved = 5000, "stockpile"
    local color = env.CreateColor(1, 0, 0)
    local link = "item:5000:7"
    env.Flux.Container = { GetItemLink = function() return link end }
    env.Flux.RestockPolicy = { GetDisenchantProtection = function(id, actual)
        check(id == 5000 and actual == link, branch .. ": policy receives the current bag link")
        return reason
    end }
    env.C_Item = {}
    env.IsPlayerSpell = function() return true end
    env.UIErrorsFrame = { AddMessage = function(_, text) message = text end }
    salvage.ResolveItemID = function() return itemID end
    salvage.GetContainerItemID = function() return itemID end
    salvage.IsSalvageable = function() return 13262, color end
    salvage.NonDisenchantable = function() return false end
    salvage.IsBagSlotProtected = function() return gear end
    salvage.IsDisenchantReserved = function() return reserved end
    local tooltip = { IsForbidden = function() return false end, NumLines = function() return 0 end,
        AddLine = function(_, text) hint = text end }
    salvage.HandleTooltip(tooltip, {}, 0, 2, env.owner)
    check(not overlay:IsShown() and hint and hint:find("Stockpile", 1, true), branch .. ": explain protected hover")

    reason = nil
    salvage.HandleTooltip(tooltip, {}, 0, 2, env.owner)
    check(overlay:IsShown() and overlay:GetAttribute("type1"), branch .. ": allow an explicit exception")
    reason, link = "stockpile_reserve", "item:5000:8"
    overlay:RunScript("PreClick", "LeftButton", false)
    check(not overlay:IsShown() and overlay:GetAttribute("type1") == nil
        and message and message:find("minimum reserve", 1, true), branch .. ": recheck reserve on hardware click")

    reason = nil
    for _, lock in ipairs({ "gear", "reservation", "unreadable" }) do
        salvage.HandleTooltip(tooltip, {}, 0, 2, env.owner)
        check(overlay:IsShown(), branch .. ": prepare before " .. lock)
        gear, reserved = lock == "gear", lock == "reservation"
        if lock == "unreadable" then itemID = nil end
        overlay:RunScript("PreClick", "LeftButton", false)
        check(not overlay:IsShown() and overlay:GetAttribute("type1") == nil, branch .. ": reject " .. lock)
        gear, reserved, itemID = nil, nil, 5000
    end
end

do
    local env, salvage = fixture("live")
    local flux, calls = env.Flux, 0
    flux.Inventory = {IsReady = function() return true end, IsReliable = function() return true end}
    flux.RestockPolicy, flux.Mail = {}, {}
    local create = env.CreateFrame
    env.CreateFrame = function(...)
        local frame = create(...)
        frame.SetText = noop
        return frame
    end
    loadFixtureFile("Salvage/FluxSalvage_Logistics.lua", env)("_FluxUI", {Flux = flux})
    local owner = flux.Disenchant
    local target = {bag = 0, slot = 2, itemID = 5000, identity = "current-guid"}
    local live = {itemID = 5000, link = "item:5000:7", guid = "current-guid", protected = true, craftProtected = true}
    owner.LiveItem = function() return live end
    salvage.ConfigureDisenchantAction = function(button)
        button:SetAttribute("type", "spell")
        return true
    end
    local button = owner.CreateAction(env.owner, nil, "Disenchant", function() return target end,
        function() calls = calls + 1; return true end)

    button:RunScript("PreClick", "LeftButton", false)
    check(calls == 0, "a legacy generic protection still blocks the owner action")
    flux.RestockPolicy.GetDisenchantProtection = function(id, link)
        check(id == 5000 and link == live.link, "managed disenchant uses the live variant")
        return "stockpile"
    end
    button:RunScript("PreClick", "LeftButton", false)
    check(calls == 0, "denied owner action leaves the consumer journal untouched")
    flux.RestockPolicy.GetDisenchantProtection = function() end
    for _, field in ipairs({ "locked", "gearProtected", "noDisenchant" }) do
        live[field] = true
        button:RunScript("PreClick", "LeftButton", false)
        check(calls == 0, field .. " still blocks the independently authorized disenchant")
        live[field] = nil
    end
    button:RunScript("PreClick", "LeftButton", false)
    check(calls == 1 and button:GetAttribute("type") == "spell", "the authorized owner click journals and arms once")
    button:RunScript("PostClick")
    check(button:GetAttribute("type") == nil, "owner removes action attributes immediately after the click")
end

for _, branch in ipairs({ "live", "forever", "classic" }) do
    local env, salvage, overlay = fixture(branch)
    local flux, storage, timers, timersAtEnd = env.Flux, {}, {}, {}
    local itemLink, otherLink = "|Hitem:5000:0:1|h[Gear]|h", "|Hitem:5000:0:2|h[Gear]|h"
    local function gear(guid, link)
        return {guid = guid, hyperlink = link or itemLink, itemID = 5000, stackCount = 1, isLocked = false}
    end
    local items = {gear("Item-A"), gear("Item-B"), gear("Item-C", otherLink)}
    local player = "Player-1-00000001"
    env.UnitGUID = function() return player end
    env.GetServerTime = function() return 1760000000 end
    env.GetCurrentRegion = function() return 1 end
    env.C_Timer = {After = function(delay, callback)
        local queue = delay == 0 and timers or timersAtEnd
        queue[#queue + 1] = callback
    end}
    local function nextFrame()
        local callbacks = timers
        timers = {}
        for _, callback in ipairs(callbacks) do callback() end
    end
    flux.Client.branch, flux.Client.expansion = branch, "Mists"
    flux.Mail = {}
    flux.Inventory = {
        Store = {GetSyncDB = function() return storage end},
        Containers = {GetCarriedBagIDs = function() return {0} end},
    }
    flux.Container = {GetItemInfo = function(_, slot) return items[slot] end}
    env.C_Container = {GetContainerNumSlots = function() return 4 end,
        GetContainerItemID = function(_, slot) return items[slot] and items[slot].itemID end}
    env.ItemLocation = {CreateFromBagAndSlot = function(_, bag, slot) return {bag = bag, slot = slot} end}
    env.C_Item = {GetItemGUID = function(location) return items[location.slot].guid end}
    env.C_TradeSkillUI = {CraftSalvage = noop}
    salvage.IsCarriedBag = function(bag) return bag == 0 end
    salvage.IsBagSlotProtected = function() return false end
    salvage.GetContainerItemID = env.C_Container.GetContainerItemID
    loadFixtureFile("Inventory/AcquisitionCosts.lua", env)("_FluxUI", {Flux = flux})
    loadFixtureFile("Salvage/FluxSalvage_Logistics.lua", env)("_FluxUI", {Flux = flux})
    local costs = flux.AcquisitionCosts
    local exact, other = costs.GetIdentity(itemLink), costs.GetIdentity(otherLink)
    local owner = costs.GetCurrentOwner()
    for _, key in ipairs({exact, other}) do
        assert(costs.RecordAcquisition({id = "purchase:" .. key, owner = owner, identity = key, quantity = 2,
            copper = 13, confirmed = true, source = "manual", at = env.GetServerTime()}))
    end
    local function begin(guid)
        salvage.ApplySpellToBagSlot(0, 1, 13262, env.CreateColor(1, 1, 1), env.owner)
        overlay:RunScript("PreClick", "LeftButton", false)
        if guid then env.fire("UNIT_SPELLCAST_SENT", "player", "", guid, 13262) end
        overlay:RunScript("PostClick", "LeftButton", false)
    end
    local function success(guid)
        env.fire("UNIT_SPELLCAST_SUCCEEDED", "player", guid, 13262)
        nextFrame()
    end
    local function known() return costs.GetSummary(exact, owner).known end
    begin()
    env.fire("UNIT_SPELLCAST_SENT", "player", "", "late-cast", 13262)
    items[1] = nil
    success("late-cast")
    check(known() == 2, branch .. ": a cast after the overlay click leaves attributed cost intact")

    items[1] = gear("Item-A")
    begin("failed-cast")
    env.fire("UNIT_SPELLCAST_INTERRUPTED", "player", "failed-cast", 13262)
    items[1] = nil
    success("failed-cast")
    check(known() == 2, branch .. ": a cancelled cast leaves attributed cost intact")

    items[1] = gear("Item-A")
    begin("moved-item")
    items[4], items[1], items[2] = items[1], nil, nil
    success("moved-item")
    check(known() == 2, branch .. ": moving the selected GUID while losing another copy leaves cost intact")

    items[1], items[2], items[4] = gear("Item-A"), gear("Item-B"), nil
    begin("right-cast")
    success("wrong-cast")
    check(known() == 2, branch .. ": a different cast cannot acknowledge the receipt")
    success("right-cast")
    check(known() == 2, branch .. ": wait for the bag updates after cast success")
    items[1] = nil
    env.fire("BAG_UPDATE_DELAYED")
    local remaining = costs.GetSummary(exact, owner)
    check(remaining.known == 1 and remaining.remainingCopper == 7 and remaining.expenditure == 13,
        branch .. ": spend one exact lot unit and preserve expenditure and rounding")
    check(costs.GetSummary(other, owner).remainingCopper == 13, branch .. ": preserve other variants")
    env.fire("BAG_UPDATE_DELAYED")
    success("right-cast")
    check(not costs.RecordDisposition({id = "salvage:" .. owner .. ":right-cast", owner = owner,
        identity = exact, quantity = 1, confirmed = true, source = "salvage", at = env.GetServerTime()}),
        branch .. ": the companion observer shares the same deduplication key")
    check(known() == 1, branch .. ": replay cannot debit twice")

    items[1] = gear("Item-D")
    begin("expired")
    for _, callback in ipairs(timersAtEnd) do callback() end
    items[1] = nil
    success("expired")
    check(known() == 1, branch .. ": expiration drops the pending cast and its bag listeners")

    items[1], items[2] = gear("Item-E"), gear("Item-B")
    begin("two-lost")
    items[1], items[2] = nil, nil
    success("two-lost")
    check(known() == 1, branch .. ": an ambiguous quantity change cannot spend a lot")

    items[1] = gear("Item-F")
    begin("owner-change")
    player, items[1] = "Player-1-00000002", nil
    success("owner-change")
    check(known() == 1, branch .. ": a receipt cannot spend a previous character's lot")
end

-- Verify the behavioral checks catch regressions, including blank and miscolored fills.
local function rejectsMutation(label, old, replacement, expectedFailure)
    local first, last = source:find(old, 1, true)
    check(first ~= nil, "mutation target exists: " .. label)
    local mutated = source:sub(1, first - 1) .. replacement .. source:sub(last + 1)
    local ok, err = pcall(exercise, "forever", { atlas = false }, mutated)
    check(not ok and tostring(err):find(expectedFailure, 1, true),
        "coverage rejects mutation at the intended assertion: " .. label .. ": " .. tostring(err))
end
rejectsMutation("invisible fill", "OverlayFill:SetColorTexture(1, 1, 1, 0.2)", "OverlayFill:SetColorTexture(1, 1, 1, 0)",
    "missing/unusable atlas has a visible, tintable translucent fill")
rejectsMutation("lost family tint", "OverlayFill:SetVertexColor(color:GetRGB())", "OverlayFill:SetVertexColor(1, 1, 1)",
    "retain salvage family color")
rejectsMutation("unverified atlas", "HasProcAtlas(atlas) and Glow.SetAtlas", "Glow.SetAtlas",
    "animate only a usable flipbook")
print("salvage overlay: " .. checks .. " checks passed (five client fixtures, missing-atlas and mutation coverage)")
