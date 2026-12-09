
-- Replay native meter resize and its real skin together using desktop widget mocks.
local function read(path)
    local f = assert(io.open(path, "rb"))
    local result = f:read("*a"):gsub("\r\n", "\n")
    f:close()
    return result
end
local loadChunk = loadstring or load
local previousArg = arg
arg = { "Battlezonemap/FluxBlizzardMeter.lua", "--harness" }
local makeMeter = assert(loadfile("tests/native_meter_ownership.lua"))()
arg = previousArg
local skinTest = read("tests/native_meter_skin.lua")
skinTest = skinTest:sub(1, assert(skinTest:find("local h = boot(true)", 1, true)) - 1)
arg = {}
local makeMockSkin = assert(loadChunk(skinTest .. "\nreturn boot", "@meter-skin-widgets"))()
arg = previousArg
local mode = arg[1] or "candidate"
local showTrace = arg[2] == "--trace"
local checks = 0

local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local function fixture(gamepad, panes, instrument)
    local env, s = makeMeter(gamepad)
    local widgets = makeMockSkin(true)
    local seen, lists, iterations = {}, 0, 0
    if instrument then
        env.ipairs = function(values)
            if values[1] == "Background" and values[5] == "SessionName"
                or values[1] == "GetNormalTexture" and values[3] == "GetHighlightTexture" then
                iterations = iterations + 1
                if not seen[values] then seen[values] = true; lists = lists + 1 end
            end
            return ipairs(values)
        end
    end
    local isSecret = widgets.env.issecretvalue
    env.FluxBorder = widgets.env.FluxBorder
    env.STANDARD_TEXT_FONT = widgets.env.STANDARD_TEXT_FONT
    env.unpack = table.unpack or unpack
    env.UnitClass, env.RAID_CLASS_COLORS = widgets.env.UnitClass, widgets.env.RAID_CLASS_COLORS
    env.issecretvalue = isSecret
    assert(loadfile("Battlezonemap/FluxMeterSkin.lua", "t", env))()
    if panes == 3 then
        s.dm:ShowNewSecondarySessionWindow()
        s.windows[3].meterType = 1
    end
    local ids = { [s.dm] = "root", [s.host] = "host", [env.UIParent] = "screen" }
    local function box(region, width, height)
        region.width, region.height = width, height
        region.points = region.points or {}
        region.GetWidth = function(self) return self.width end
        region.GetHeight = function(self) return self.height end
        region.GetNumPoints = function(self) return #self.points end
        region.GetPoint = function(self, i) return (table.unpack or unpack)(self.points[i]) end
        region.SetSize = function(self, w, h) self.width, self.height = w, h end
        region.ClearAllPoints = function(self) self.points = {} end
        region.SetPoint = function(self, ...) self.points[#self.points + 1] = { ... } end
        region.IsShown = function(self) return self.shown ~= false end
        return region
    end
    local measured = {}
    local function measureObject(id, object)
        measured[#measured + 1] = object
        ids[object] = id
    end
    for i, win in ipairs(s.windows) do
        local chrome = widgets.window("session")
        win.Header, win.children = chrome.Header, chrome.children
        win.MinimizeContainer = chrome.MinimizeContainer
        win.CreateTexture, win.GetBackground = chrome.CreateTexture, chrome.GetBackground
        win.typeFont, win.sessionFont, win.timerFont = chrome.typeFont, chrome.sessionFont, chrome.timerFont
        win.GetDamageMeterTypeName, win.GetSessionName = chrome.GetDamageMeterTypeName, chrome.GetSessionName
        function win.timerFont:SetText(text) self.text = text end
        function win:GetTop() return 500 - i * 20 end
        function win:GetLeft() return 20 + i * 140 end
        win.typeFont.headingWidth = 100
        win.sourceWindow.children = {}
        win.sourceWindow.background = widgets.texture()
        win.sourceWindow.CreateTexture = chrome.CreateTexture
        measureObject("pane" .. i, win)
        measureObject("title" .. i, win.typeFont)
        for _, name in ipairs({ "CloseButton", "SettingsDropdown", "SessionDropdown", "DamageMeterTypeDropdown" }) do
            local control = box(chrome[name] or {}, 36, 22)
            win[name] = control
            measureObject(i .. name, control)
            control:SetPoint("TOPRIGHT",win,"TOPRIGHT",0,0)
            for _, key in ipairs({ "Background", "Icon", "Arrow", "Text" }) do
                local region = box(control[key] or widgets.texture(), 22, 14)
                control[key] = region
                region:SetPoint("CENTER",control,"CENTER",0,0)
                region.SetAtlas = function(self, atlas)
                    self.atlas = atlas
                    for _, callback in ipairs(s.hooks[self] and s.hooks[self].SetAtlas or {}) do callback(self) end
                end
                measureObject(i .. name .. key, region)
            end
            local normal = box(widgets.texture(), 12, 12)
            function control:GetNormalTexture() return normal end
            measureObject(i .. name .. "Normal", normal)
        end
    end
    local layout = { topSlots = {{ kind = "blizzard", damageMeterType = 0 }}, bottomSlots = {},
        topColFracs = { 1 }, bottomColFracs = { 1 }, topRowFrac = .6 }
    if panes >= 2 then layout.bottomSlots[1] = { kind = "blizzard", damageMeterType = 2 } end
    if panes == 3 then
        layout.topSlots[2] = { kind = "blizzard", damageMeterType = 1 }
        layout.topColFracs = { .4, .6 }
    end
    check(env.FluxBlizzardMeter:Embed(s.host, layout), "native owner embeds the selected pane grid")
    s.drain()
    check(#(s.host.hooks.OnSizeChanged or {}) == 1, "one host resize hook")
    seen, lists, iterations = {}, 0, 0
    local function snapshot()
        local result = { tostring(s.dm.width), tostring(s.dm.height), tostring(s.dm.scale),
            tostring(s.timerCreates), tostring(s.points), tostring(widgets.textures), tostring(widgets.fonts) }
        for _, obj in ipairs(measured) do
            result[#result + 1] = ids[obj] .. ":" .. tostring(obj.width) .. ":" .. tostring(obj.height)
                .. ":" .. tostring(obj.alpha) .. ":" .. tostring(obj.shown)
            for _, p in ipairs(obj.points or {}) do
                result[#result + 1] = table.concat({p[1], ids[p[2]] or "", p[3], tostring(p[4]), tostring(p[5])}, ",")
            end
        end
        for _, win in ipairs(s.windows) do result[#result + 1] = tostring(win.timerFont:GetAlpha()) end
        return table.concat(result, "/")
    end
    local function resize(i)
        s.host.width, s.host.height = 310 + (i % 60) * 2, 245 + i % 23
        s.host.scale = i % 2 == 0 and .9 or 1
        for _, cb in ipairs(s.host.hooks.OnSizeChanged) do cb(s.host) end
    end
    local function operations() return lists, iterations, s.points, s.timerCreates, s.typeCalls, s.sessionCalls end
    return env, s, resize, snapshot, operations
end

for _, gamepad in ipairs({ false, true }) do
    for panes = 1, 3 do
        local env, s, resize, snapshot, operations = fixture(gamepad, panes, mode ~= "timing")
        local label = (gamepad and "forever-gamepad-" or "keyboard-") .. panes
        if mode == "timing" then
            collectgarbage("collect")
            collectgarbage("stop")
            local before, now = collectgarbage("count"), os.clock()
            for i = 1, 380 do resize(i) end
            print("TIMING", label, (os.clock() - now) * 1000, (collectgarbage("count") - before) * 1024, operations())
            collectgarbage("restart")
        else
            local traces, timers = {}, s.timerCreates
            for i = 1, 64 do
                resize(i)
                check(s.dm.width == s.host.width / .8 and s.dm.height == s.host.height / .8,
                    "live root geometry follows each actual host resize")
                if i % 8 == 0 then traces[#traces + 1] = snapshot() end
            end
            check(s.timerCreates == timers, "host resize keeps the existing immediate path")
            local width = s.windows[1].SettingsDropdown.Icon:GetWidth()
            local icon = s.windows[1].SettingsDropdown.Icon
            icon:SetSize(77, 77)
            icon:SetAtlas("BlizzardReplacement")
            check(icon:GetWidth() == width, "existing atlas hook repairs drifted header regions")
            local points = s.points
            s.combat = true; resize(89)
            check(s.points == points, "combat hook avoids structural geometry")
            s.combat = false; resize(89)
            traces[#traces + 1] = snapshot()
            local lists, iterations = operations()
            check(iterations > 0, "resize really runs the header art passes")
            if mode == "candidate" then check(lists == 2, "header resize reuses the two art field lists") end
            env.FluxBlizzardMeter:Cleanup()
            check(icon:GetWidth() == 22, "cleanup restores the captured native child width")
            traces[#traces + 1] = snapshot()
            if showTrace then
                print("OPS", label, operations())
                print("TRACE", label, table.concat(traces, "|"))
            end
        end
    end
end
print("Native meter resize chrome", mode, checks)

