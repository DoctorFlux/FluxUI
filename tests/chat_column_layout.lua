-- Run production Classic native-strip and modern-holder paths on all five clients.
local columnSource, socialSource, measure = "Other/FluxChatCopyPaste.lua", "Other/FluxChatFrame.lua", false
for i, value in ipairs(arg or {}) do
    if value == "--source" then socialSource = assert(arg[i + 1]) end
    if value == "--column-source" then columnSource = assert(arg[i + 1]) end
    if value == "--measure" then measure = true end
end
local f = assert(io.open(columnSource, "rb"))
local source = f:read("*a"):gsub("\r\n", "\n"); f:close()
local a = assert(source:find("local COLUMN_BUTTON_NAMES =", 1, true))
local b = assert(source:find("function FluxCCP:UpdateColumnButtons()", a, true))
local production = source:sub(a, b - 1)
local checks = 0
local function check(ok, message) assert(ok, message); checks = checks + 1 end
local function fixture(branch, side, body)
    local env = setmetatable({}, { __index = _G }); env._G = env
    local state = { combat = false, writes = 0, illegal = 0, created = 0, frames = {}, cycles = 0, points = 0 }
    env.WOW_PROJECT_CLASSIC, env.WOW_PROJECT_BURNING_CRUSADE_CLASSIC, env.WOW_PROJECT_MAINLINE = 2, 5, 1
    env.WOW_PROJECT_ID = branch == "classic_era" and 2 or branch == "classic_anniversary" and 5 or branch == "classic" and 19 or 1
    local client = { isEra = branch == "classic_era", isAnniversary = branch == "classic_anniversary", isForever = branch == "forever",
        isPreDF = branch == "classic_era" or branch == "classic_anniversary" or branch == "classic" }
    env.Flux = { Client = client }; env.FluxCCP = {}
    env.FLUX_API = { isPreDF = branch ~= "live" } -- A stale legacy flag must not opt Forever into Classic fitting.
    env.InCombatLockdown = function() return state.combat end
    env.FCF_GetButtonSide = function() return side end
    env.hooksecurefunc = function() end
    env.NUM_CHAT_WINDOWS = 1
    local function mutate()
        state.writes = state.writes + 1
        if state.combat then state.illegal = state.illegal + 1; error("combat layout attempted") end
    end
    local function dependsOn(region, target, seen)
        if not region then return false end
        if region == target then return true end
        if seen[region] then return false end
        seen[region] = true
        return dependsOn(region.parent, target, seen) or
            dependsOn(region.anchor and region.anchor.target, target, seen)
    end
    function state.dependsOn(region, target) return dependsOn(region, target, {}) end
    local function frame(name, parent, height)
        local r = { name = name, parent = parent, height = height or 27, top = 0, children = {}, events = {}, scripts = {} }
        if parent and parent.children then parent.children[#parent.children + 1] = r end
        function r:GetName() return self.name end
        function r:GetID() return self.id or 1 end
        function r:IsVisible()
            if self.hidden then return false end
            return not self.parent or not self.parent.IsVisible or self.parent:IsVisible()
        end
        function r:GetParent() return self.parent end
        function r:GetEffectiveScale()
            return self.scale or (self.parent and self.parent.GetEffectiveScale and self.parent:GetEffectiveScale()) or 1
        end
        function r:SetParent(value) mutate(); self.parent = value; value.children[#value.children + 1] = self end
        function r:GetTop()
            if self.anchor then
                local p = self.anchor
                local edge = p.relative:match("^BOTTOM") and p.target:GetBottom() or p.target:GetTop()
                return edge * p.target:GetEffectiveScale() / self:GetEffectiveScale()
                    + p.y + (self.point:match("^BOTTOM") and self.height or 0)
            end
            return self.top
        end
        function r:GetBottom() return self:GetTop() - self.height end
        function r:GetHeight() return self.height end
        function r:GetLeft() return 100 end
        function r:GetRight() return 500 end
        function r:GetObjectType() return "Frame" end
        function r:IsProtected() return true end
        function r:ClearAllPoints() mutate(); self.top = self:GetTop(); self.anchor = nil end
        function r:SetPoint(point, target, relative, x, y)
            state.points = state.points + 1
            if dependsOn(target, self, {}) then
                state.cycles = state.cycles + 1
                error("Cannot anchor to a region dependent on it")
            end
            mutate(); self.point = point; self.target = target
            self.anchor = { target = target, relative = relative, y = y }
        end
        function r:SetSize(_, h) mutate(); self.height = h end
        function r:SetFrameStrata() mutate() end
        function r:SetAlpha() mutate() end
        function r:Hide() mutate(); self.hidden = true end
        function r:Show() mutate(); self.hidden = false end
        function r:HookScript() end
        function r:RegisterEvent(event) self.events[event] = true end
        function r:UnregisterEvent(event) self.events[event] = nil end
        function r:SetScript(event, fn) self.scripts[event] = fn end
        state.frames[#state.frames + 1] = r
        return r
    end
    env.CreateFrame = function(_, name, parent)
        state.created = state.created + 1
        local r = frame(name, parent)
        if name then env[name] = r end
        return r
    end
    env.UIParent = frame("UIParent")
    function env.UIParent:IsVisible() return true end
    local chat = frame("ChatFrame1", env.UIParent, 240); chat.top = 370
    env.ChatFrame1EditBox = { GetHeight = function() return 32 end }
    local bg = frame("Background", chat); bg.top = 373
    function bg:GetObjectType() return "Texture" end
    chat.Background = bg
    local bf = frame("ChatFrame1ButtonFrame", chat)
    chat.buttonFrame = bf; env.ChatFrame1 = chat
    bf.upButton, bf.downButton, bf.bottomButton = frame("up", bf), frame("down", bf), frame("bottom", bf)
    function bf:Layout()
        mutate()
        local list, seen = {}, {}
        for _, child in ipairs(self.children) do
            if not seen[child] and child.parent == self and not child.ignoreInLayout then
                list[#list + 1] = child; seen[child] = true
            end
        end
        table.sort(list, function(x, y) return (x.layoutIndex or 100) < (y.layoutIndex or 100) end)
        local top = self:GetTop()
        for _, child in ipairs(list) do
            child:SetPoint("TOP", self, "TOP", 0, top - self:GetTop())
            top = top - child.height - (child.bottomPadding or 0)
        end
        self.height = self:GetTop() - top
    end
    local names = { "FriendsMicroButton", "ChatFrameChannelButton", "FluxCCPChatGuildButton", "FluxCCPChatBagButton",
        "FluxCCPChatDurabilityButton", "FluxCCPChatCopyButton", "ChatFrameMenuButton", "FluxCCPChatSettingsButton" }
    for i, name in ipairs(names) do
        env[name] = frame(name, bf, name == "FluxCCPChatBagButton" and 37 or 27)
        env[name].layoutIndex = i + 3
        env[name].click = function() return name end
    end
    env.GENERAL_CHAT_DOCK = { selected = chat }
    env.FCFDock_GetSelectedWindow = function(dock) return dock.selected end
    local windows = { chat }
    for i = 2, 4 do
        local cf = frame("ChatFrame" .. i, env.UIParent, 180 + i * 15)
        cf.top, cf.hidden, cf.id, cf.scale = 370 + i * 45, true, i, 0.8 + i * 0.1
        cf.buttonFrame = frame("ChatFrame" .. i .. "ButtonFrame", cf)
        env[cf.name] = cf; windows[i] = cf
    end
    function state.select(index)
        env.GENERAL_CHAT_DOCK.selected = windows[index]
        -- Native FCFDock_UpdateTabs may hide/show windows in combat. This
        -- changes inherited visibility without an addon protected-frame write.
        for i, cf in ipairs(windows) do cf.hidden = i ~= index end
    end
    state.topOffset = assert(load("local _, ns = ...\n" .. (body or production) .. "\nreturn ColumnTopOffset",
        "@production-chat-column", "t", env))("_FluxUI", { Flux = env.Flux })
    function state.regen()
        for _, r in ipairs(state.frames) do
            if r.events.PLAYER_REGEN_ENABLED then r.scripts.OnEvent(r, "PLAYER_REGEN_ENABLED") end
        end
    end
    return state, chat, bf, env, names
end
local function exercise(branch, side, body)
    local state, chat, bf, env, names = fixture(branch, side, body)
    env.FluxCCP.PlaceColumnButtons()
    check(env.FriendsMicroButton:GetTop() == 369, branch .. ": first button matches modern background-top alignment")
    for _, name in ipairs(names) do
        local button = env[name]
        check(button.click() == name and not button.hidden, branch .. ": button action and visibility retained: " .. name)
        check(button:GetParent() == ((branch == "classic_era" or branch == "classic_anniversary") and bf or env.FluxCCPChatColumn),
            branch .. ": native strip or holder ownership retained: " .. name)
    end
    chat.top, chat.Background.top = 400, 403
    env.FluxCCP.PlaceColumnButtons()
    check(env.FriendsMicroButton:GetTop() == 399, branch .. ": column follows chat after layout change")
    local before = state.created
    for _ = 1, 100 do env.FluxCCP.PlaceColumnButtons() end
    check(state.created == before, branch .. ": repeated layouts reuse holder")
    for _ = 1, 3 do
        state.combat = true
        local writes = state.writes
        for _ = 1, 20 do env.FluxCCP.PlaceColumnButtons(); env.FluxCCP.PinClassicButtonFrame(chat) end
        check(state.writes == writes and state.illegal == 0, branch .. ": combat layout performs no protected writes")
        state.combat = false; state.regen()
        local after = state.writes; state.regen()
        check(state.writes == after, branch .. ": combat reconciliation runs once")
    end
    check(state.created == before + 1, branch .. ": combat cycles reuse one waiter")
    chat.Background = nil
    env.FluxCCP.PlaceColumnButtons()
    check(env.FriendsMicroButton:GetTop() == 399, branch .. ": missing background has matching safe fallback")
    check((branch ~= "classic_era" and branch ~= "classic_anniversary") or bf.target == chat,
        branch .. ": secure strip is anchored through a frame, never a texture")
    env.FluxCCPChatBagButton.height = 100
    env.FluxCCP.PlaceColumnButtons()
    if branch == "classic_era" or branch == "classic_anniversary" or branch == "classic" then
        check(env.FluxCCPChatSettingsButton:GetBottom() >= chat:GetBottom() - 32 - .01,
            branch .. ": tall Classic stack keeps every button above edit-box floor")
    else
        check(env.FriendsMicroButton:GetTop() == 399, branch .. ": modern layout stays unchanged despite stale legacy flag")
    end
    env.FluxCCPChatBagButton.height = 37
    env.FluxCCP.PlaceColumnButtons()
    check(env.FriendsMicroButton:GetTop() == 399, branch .. ": shorter stack returns to shared top alignment")
end
for _, branch in ipairs({ "live", "classic_era", "classic_anniversary", "classic", "forever" }) do
    exercise(branch, "left"); exercise(branch, "right")
end
for _, branch in ipairs({ "live", "classic_era", "classic_anniversary", "classic", "forever" }) do
    for _, side in ipairs({ "left", "right" }) do
        local s, chat, bf, env, names = fixture(branch, side)
        -- Modern Social uses QuickJoin, whose original parent is General's
        -- button frame even though its anchor already follows Channel.
        if branch == "live" or branch == "forever" then
            env.FriendsMicroButton = nil
            names[1] = "QuickJoinToastButton"
            local qj = env.CreateFrame("Button", "QuickJoinToastButton", bf)
            function qj:IsVisible() return not self.hidden and self.parent:IsVisible() end
        end
        env.FluxCCP.PlaceColumnButtons()
        local start = assert(source:find("local function SelectedChatWindowId()", 1, true))
        local selected = source:sub(start)
        selected = selected:sub(1, assert(selected:find("\nlocal function SetStateArt", 1, true)) - 1)
        local getCopyWindow = assert(load(selected .. "\nreturn SelectedChatWindowId", "@copy-chat-selection", "t", env))()
        for _, combat in ipairs({ false, true }) do
            s.combat = combat
            for _, tab in ipairs({ 2, 3, 1, 3, 2 }) do
                s.select(tab)
                local writes = s.writes
                env.FluxCCP.PlaceColumnButtons()
                if combat then check(s.writes == writes, "combat tab selection needs no protected reparent or show") end
                for _, name in ipairs(names) do
                    check(env[name]:IsVisible(), branch .. ": " .. name .. " stays visible on tab " .. tab)
                end
                check(getCopyWindow() == tab, "Copy still reads the selected tab")
            end
        end
        s.combat = false; s.regen()
        env.FluxCCPChatCopyButton._fluxChatOptHidden = true
        env.FluxCCPChatCopyButton:Hide()
        s.select(1); env.FluxCCP.PlaceColumnButtons()
        check(not env.FluxCCPChatCopyButton:IsVisible(), "persistent column respects disabled button settings")
    end
end
local function replace(old, new)
    local at = assert(production:find(old, 1, true))
    return production:sub(1, at - 1) .. new .. production:sub(at + #old)
end
local mutations = {
    { replace(production:find("offset = bgTop - top - inset", 1, true) and "offset = bgTop - top - inset"
        or "offset = bgTop - top - 4", "offset = 55"), "classic_era", "first button matches modern" },
    { replace(production:find("ColumnTopOffset(chat, nil, holder)", 1, true)
        and "local x, y = 0, ColumnTopOffset(chat, nil, holder)" or "local x, y = 0, ColumnTopOffset(chat)",
        "local x, y = 0, 32"), "classic", "first button matches modern" },
    { production:gsub('if InCombatLockdown%(%) then', 'if false then'), "classic_era", "combat layout" },
    { replace("offset = math.max(offset, bottom - editHeight + contentHeight - top)", "offset = offset"),
        "classic_era", "tall Classic stack keeps every button above edit-box floor" },
}
for _, mutation in ipairs(mutations) do
    local ok, err = pcall(exercise, mutation[2], "left", mutation[1])
    check(not ok and tostring(err):find(mutation[3], 1, true), "column regression rejected: " .. mutation[3])
end
print("chat column: " .. checks .. " checks across five branches, both sides; " .. #mutations .. " regressions rejected")

local protectionBefore = checks
local upstreamNames = { "QuickJoinToastButton", "ChatFrameChannelButton", "FluxCCPChatGuildButton", "FluxCCPChatBagButton" }
local function screenEdge(frame, method) return frame[method](frame) * frame:GetEffectiveScale() end
for _, branch in ipairs({ "forever", "live" }) do
    for _, side in ipairs({ "left", "right" }) do
        for _, scale in ipairs({ .75, 1, 1.25 }) do
            for _, hidden in ipairs({ {}, { FluxCCPChatBagButton = true },
                { ChatFrameChannelButton = true, FluxCCPChatGuildButton = true, FluxCCPChatBagButton = true },
                { QuickJoinToastButton = true, FluxCCPChatBagButton = true } }) do
                local s, chat, bf, env = fixture(branch, side)
                env.UIParent.scale = scale
                local qj = env.CreateFrame("Button", "QuickJoinToastButton", env.UIParent)
                qj.height, qj.scale = 32, scale * 1.2
                env.ChatFrameChannelButton.scale = scale * .9
                env.FluxCCPChatBagButton.scale = scale * 1.1
                local durability = env.FluxCCPChatDurabilityButton
                durability.scale = scale * .8
                for name in pairs(hidden) do env[name]._fluxChatOptHidden = true; env[name]:Hide() end

                -- Pinned Blizzard anchors the alert container to the button
                -- strip, which in turn follows the Chat Background texture.
                bf:SetPoint("TOP", chat.Background, "TOP", 0, -3)
                local alert = env.CreateFrame("Frame", "ChatAlertFrame", env.UIParent)
                alert:SetPoint("BOTTOMLEFT", bf, "TOPLEFT", 0, 27)

                -- Lay out before the Forever child opener exists. Its deferred
                -- creation must be safe without another column layout pass.
                env.FluxCCP.PlaceColumnButtons()
                local opener = env.CreateFrame("Button", "FluxCCPChatCharacterOpener", durability)
                opener:SetPoint("TOP", durability, "TOP", 0, 0)
                local oldSetPoint = qj.SetPoint
                qj.SetPoint = function(self, point, target, relative, x, y)
                    assert(not (s.dependsOn(opener, self) and s.dependsOn(target, chat.Background)),
                        "Cannot anchor protected frames to regions")
                    oldSetPoint(self, point, target, relative, x, y)
                end
                local qjTop = screenEdge(qj, "GetTop")
                if not hidden.QuickJoinToastButton then
                    -- AlertFrameAutoAnchoredMixin:AdjustAnchors on visibility.
                    qj:ClearAllPoints()
                    local ok, err = pcall(qj.SetPoint, qj, "BOTTOMLEFT", alert, "BOTTOMLEFT", 0, 0)
                    check(ok, branch .. " native Quick Join alert can reanchor: " .. tostring(err))
                end
                env.FluxCCP.PlaceColumnButtons()
                local holder = env.FluxCCPChatColumn
                local previous = holder
                for _, name in ipairs(upstreamNames) do
                    if not hidden[name] then previous = env[name] end
                    check(not s.dependsOn(opener, env[name]), "secure opener has no incoming dependency on " .. name)
                end
                local expected = screenEdge(previous, previous == holder and "GetTop" or "GetBottom")
                check(math.abs(screenEdge(durability, "GetTop") - expected) < 1e-7,
                    "durability keeps its exact scaled offset with conditional preceding rows")
                check(durability.anchor.target == holder and s.dependsOn(opener, durability),
                    "secure opener follows the same durability button on an independent holder anchor")
                local copy = env.FluxCCPChatCopyButton
                local copyTop = screenEdge(durability, "GetBottom") - 8 * copy:GetEffectiveScale()
                check(math.abs(screenEdge(copy, "GetTop") - copyTop) < 1e-7,
                    "copy row follows the same scaled durability spacing")
                if not hidden.QuickJoinToastButton then
                    check(math.abs(screenEdge(qj, "GetTop") - qjTop) < 1e-7, "native anchor retry restores the same Quick Join row")
                end
            end
        end
    end
end
print("Quick Join protected anchor: " .. (checks - protectionBefore) .. " checks across both modern clients, sides, scales and row variants")


-- Run the real column and social callback together; isolated layouts miss the cycle.
local socialFile = assert(io.open(socialSource, "rb"))
local social = socialFile:read("*a"):gsub("\r\n", "\n"); socialFile:close()
local socialStart = assert(social:find("local quickJoinAnchorHooksDone = false", 1, true))
local socialEnd = assert(social:find("local function InitSocialButtonPositioning()", socialStart, true))
social = social:sub(socialStart, socialEnd - 1)
local socialChecks, failures = 0, 0
local function expect(value, message)
    socialChecks = socialChecks + 1
    if not value then failures = failures + 1; print("FAIL " .. message) end
end
local function socialFixture(branch, side)
    local s, chat, bf, env = fixture(branch, side)
    local db, timers, hooks = {}, {}, {}
    env.GetCCPDB = function() return db end
    env.FriendsMicroButton = nil
    local qj = env.CreateFrame("Button", "QuickJoinToastButton", bf)
    env.ChatAlertFrame = { UpdateAnchors = function() end }
    env.FCF_SetButtonSide, env.FCF_UpdateButtonSide = function() end, function() end
    env.FluxEditModeBusy = function() return s.busy end
    env.FluxAfterEditMode = function(fn) s.deferred = fn end
    env.C_Timer = { After = function(delay, fn) timers[#timers + 1] = { delay, fn } end }
    env.EventRegistry = { RegisterCallback = function(_, event, fn) hooks[event] = fn end }
    env.hooksecurefunc = function(owner, method, fn)
        if type(owner) == "string" then hooks[owner] = method else hooks[method] = fn end
    end
    local apply, direct, init = assert(load("local CHAT_SOCIAL_CLUSTER_NUDGE_DOWN = 14\n" .. social ..
        "\nreturn ApplyRetailChatChannelAndQuickJoin, ApplyQuickJoinAnchorToChannel, InitQuickJoinAnchorHooks",
        "@production-chat-social", "t", env))()
    local function invoke(fn, label)
        local ok, err = pcall(fn)
        expect(ok, branch .. "/" .. side .. " " .. label .. ": " .. tostring(err))
        return ok
    end
    return s, env, qj, env.ChatFrameChannelButton, db, timers, hooks, apply, direct, init, invoke
end
for _, branch in ipairs({ "live", "forever" }) do
    for _, side in ipairs({ "left", "right" }) do
        local s, env, qj, channel, db, timers, hooks, apply, direct, init, invoke = socialFixture(branch, side)
        env.FluxCCP.PlaceColumnButtons()
        local top, chTop, height = qj:GetTop(), channel:GetTop(), qj:GetHeight()
        expect(channel.anchor.target == qj, branch .. " native column establishes Channel below QuickJoin")
        invoke(apply, "existing column callback")
        expect(qj:GetTop() == top and channel:GetTop() == chTop and qj:GetHeight() == height,
            branch .. " shared callback retains column geometry")
        env.FluxCCP.PlaceColumnButtons()
        local frames = s.created
        init(); init()
        for _ = 1, 100 do
            hooks.FCF_SetButtonSide(env.ChatFrame1)
            hooks.FCF_UpdateButtonSide(env.ChatFrame1)
            hooks.UpdateAnchors()
        end
        local queued, cycleBefore = #timers, s.cycles
        expect(queued == 3, branch .. " native hook burst keeps original three retry deadlines")
        table.sort(timers, function(x, y) return x[1] < y[1] end)
        for _, timer in ipairs(timers) do invoke(timer[2], "queued native layout callback") end
        local burstCycles = s.cycles - cycleBefore
        local burstFrames = s.created - frames
        expect(s.created == frames, branch .. " repeated native callbacks reuse existing frames")
        env.FluxCCP.PlaceColumnButtons()
        -- Native reparenting can temporarily return one button to UIParent.
        qj:SetParent(env.UIParent)
        invoke(direct, "QuickJoin reparented while Channel remains owned")
        env.FluxCCP.PlaceColumnButtons()
        channel:SetParent(env.UIParent)
        invoke(direct, "Channel reparented while QuickJoin remains owned")
        env.FluxCCP.PlaceColumnButtons()
        channel._fluxChatOptHidden = true; channel:Hide()
        env.FluxCCP.PlaceColumnButtons()
        top = qj:GetTop()
        invoke(direct, "hidden Channel")
        expect(qj:GetTop() == top, branch .. " hidden Channel keeps social geometry")
        channel._fluxChatOptHidden = nil; channel:Show()
        env.FluxCCP.PlaceColumnButtons()
        db.chat_btn_social = false
        local points = s.points
        invoke(direct, "social disabled")
        expect(s.points == points, branch .. " disabled social callback writes no anchors")
        db.chat_btn_social = nil
        env.ChatFrameChannelButton = nil
        top = qj:GetTop()
        invoke(direct, "Channel unavailable")
        expect(qj:GetTop() == top, branch .. " missing Channel keeps owned social geometry")
        env.ChatFrameChannelButton = channel
        env.FluxCCP.PlaceColumnButtons()
        s.busy = true; points = s.points
        invoke(apply, "Edit Mode busy")
        expect(s.points == points and s.deferred == apply, branch .. " native Edit Mode defers geometry")
        s.busy = false; invoke(s.deferred, "Edit Mode exit")
        env.FluxCCP.PlaceColumnButtons()
        s.combat = true; local writes = s.writes
        invoke(apply, "combat callback")
        expect(s.writes == writes and s.illegal == 0, branch .. " owned column has no protected combat writes")
        s.combat = false; s.regen()
        local settled = s.created
        for _ = 1, 100 do invoke(apply, "settled callback") end
        expect(s.created == settled, branch .. " settled callbacks create no more frames")
        expect(s.created == frames + 1, branch .. " one reusable combat waiter handles owned layout")
        expect(qj:GetTop() == top and channel:GetTop() == chTop, branch .. " settled geometry unchanged")
        print(("METRIC %s_%s hook_timers=%d burst_cycles=%d burst_new_frames=%d combat_waiters=%d")
            :format(branch, side, queued, burstCycles, burstFrames, s.created - frames))
        -- Before column adoption, preserve the original native-anchor fallback.
        local fallback, native, button, ch, _, _, _, _, anchor = socialFixture(branch, side)
        invoke = function(fn) local ok = pcall(fn); expect(ok, branch .. " native fallback succeeds") end
        invoke(anchor)
        local expected = side == "left" and "BOTTOMLEFT" or "BOTTOMRIGHT"
        expect(button.point == expected and button.anchor.target == ch and
            button.anchor.relative == (side == "left" and "TOPLEFT" or "TOPRIGHT") and button.anchor.y == 0 and
            button:GetBottom() == ch:GetTop(),
            branch .. " unowned native fallback retains original points and zero gap")
        native.QuickJoinToastButton = nil; invoke(anchor)
    end
end
print(("QuickJoin column ownership: %d checks, %d failures"):format(socialChecks, failures))

-- The adjacent Micro Menu includes the tab row; Background starts below it.
local alignmentChecks, alignmentFailures = 0, 0
local function aligned(value, message)
    alignmentChecks = alignmentChecks + 1
    if not value then alignmentFailures = alignmentFailures + 1; print("FAIL " .. message) end
end
for _, branch in ipairs({ "live", "classic_era", "classic_anniversary", "classic", "forever" }) do
    for _, side in ipairs({ "left", "right" }) do
        local s, chat, bf, env = fixture(branch, side)
        local position, columnTop, tabHeight, reads = 2, 402, 32, 0
        env.FluxOptions = { GetMicroMenuLayoutPosition = function() return position end }
        env.FluxChatFrame_GetPrimaryChatTop = function() return columnTop end
        env.FluxChatFrame_GetPrimaryTabHeight = function() reads = reads + 1; return tabHeight end
        env.FluxCCP.PlaceColumnButtons()
        aligned(env.FriendsMicroButton:GetTop() == 394, branch .. ": beside-chat top matches reference inset")
        for _, tab in ipairs({ 2, 3, 4, 1 }) do
            s.select(tab); env.FluxCCP.PlaceColumnButtons()
            aligned(env.FriendsMicroButton:GetTop() == 394,
                branch .. ": Social keeps its primary-dock offset on tab " .. tab)
            aligned(env.FriendsMicroButton:IsVisible(), branch .. ": column stays visible on tab " .. tab)
        end
        columnTop, chat.top, chat.Background.top = 432, 400, 403
        env.FluxCCP.PlaceColumnButtons()
        aligned(env.FriendsMicroButton:GetTop() == 424, branch .. ": shared top follows layout resize")
        columnTop, chat.top, chat.Background.top = 402, 370, 373
        for _, pos in ipairs({ 1, 3 }) do
            position = pos; env.FluxCCP.PlaceColumnButtons()
            aligned(env.FriendsMicroButton:GetTop() == 369, branch .. ": other menu positions retain background alignment")
        end
        position = 2; tabHeight = nil; env.FluxCCP.PlaceColumnButtons()
        aligned(env.FriendsMicroButton:GetTop() == 369, branch .. ": late shared metric uses existing fallback")
        tabHeight = 32
        chat.top, chat.Background.top = 80, 83
        env.FluxCCP.PlaceColumnButtons()
        local startupPoints = s.points
        chat.top, chat.Background.top = 370, 373
        aligned(env.FriendsMicroButton:GetTop() == 394,
            branch .. ": late login chat pin settles without switching tabs")
        aligned(s.points == startupPoints, branch .. ": final chat pin needs no extra layout callback")
        local created, points = s.created, s.points
        reads = 0
        for _ = 1, 100 do env.FluxCCP.PlaceColumnButtons() end
        aligned(s.created == created, branch .. ": alignment introduces no recurring frames")
        -- Native offsets use the column owner's units, not saved ChatFrame scale.
        for _, scale in ipairs({ 0.65, 1, 1.4 }) do
            env.UIParent.scale, chat.scale = 0.75, scale
            chat.top = (columnTop - tabHeight) * 0.75 / scale
            local owner = (branch == "classic_era" or branch == "classic_anniversary") and bf or env.UIParent
            local offset = s.topOffset(chat, nil, owner)
            local physicalTop = chat:GetTop() * chat:GetEffectiveScale() + offset * owner:GetEffectiveScale()
            aligned(math.abs(physicalTop - (columnTop - 8) * 0.75) < 0.001,
                branch .. ": shared physical top survives saved chat scale " .. scale)
        end
        print(("ALIGN_METRIC %s_%s shared_tab_reads=%d layout_points=%d new_frames=%d")
            :format(branch, side, reads, s.points - points, s.created - created))
    end
end
print(("Chat column reference alignment: %d checks, %d failures"):format(alignmentChecks, alignmentFailures))
failures = failures + alignmentFailures
if failures > 0 and not measure then os.exit(1) end
