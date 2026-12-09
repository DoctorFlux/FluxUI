
-- Native panels are mocked. Discovery, attachment, catalogue and resolver are production.
local function read(path)
    local f = assert(io.open(path, "rb"))
    local s = f:read("*a"):gsub("\r\n", "\n")
    f:close()
    return s
end
local loadChunk = loadstring or load
local source = read("tests/window_mover_disabled.lua")
source = source:sub(1, assert(source:find("-- Disabled at login", 1, true)) - 1)
source = source:gsub("    return h\nend", "    h.env, h.flux, h.frame = env, flux, frame\n    return h\nend")
source = source:gsub("function f:SetPoint%(%) end", "function f:SetHeight(value) self.height = value end\n        function f:SetPoint() end")
local boot = assert(loadChunk(source .. "\nreturn boot", "@window-mover-base-fixture"))()
local function functionBody(path, name)
    local text = read(path)
    local first = assert(text:find("function " .. name .. "(", 1, true))
    local last = assert(text:find("\nend", first, true)) + 3
    return text:sub(first, last)
end
local matches = functionBody("Core/Client.lua", "Client.Matches")
local inputStyle = functionBody("Core/Capabilities.lua", "Cap.IsGamepadUIEnabled")
local isGamepad = functionBody("Core/Capabilities.lua", "Cap.IsForeverGamepadUI")
local mode = arg[1] or "candidate"
local showTrace = arg[2] == "--trace"
local checks = 0
local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local loads = {
    { "Blizzard_FriendsFrame", "FriendsFrame" },
    { "Blizzard_Communities", "CommunitiesFrame" },
    { "Blizzard_GroupFinder", "PVEFrame" },
    { "Blizzard_LookingForGroupUI", "LFGParentFrame" },
    { "Blizzard_RolePoll", "RolePollPopup" },
    { "Blizzard_PVPUI", "PVPReadyDialog" },
    { "Blizzard_LFGList", "LFGListInviteDialog" },
    { "Blizzard_WorldMap", "WorldMapFrame" },
    { "Blizzard_Calendar", "CalendarFrame" },
}

local function fixture(branch)
    local h = boot(true)
    local env, flux, mover = h.env, h.flux, h.mover
    local modern = branch == "live" or branch == "forever"
    local client = flux.Client
    client.flavor = modern and "midnight" or branch
    client.isForever, client.isCamelot = branch == "forever", branch == "forever"
    flux.Cap = { hasGamepadUI = true }
    env.Enum = { InputDeviceInterfaceType = { Gamepad = 1 } }
    local counts = { policy = 0, style = 0, addons = 0, resolve = 0, catalog = 0 }
    env.C_InputInterfaceStyle = { GetCurrentStyle = function()
        counts.style = counts.style + 1
        return h.gamepad and 1 or 0
    end }
    assert(load("local Flux = ...\nlocal Cap, Client = Flux.Cap, Flux.Client\n"
        .. matches .. "\n" .. inputStyle .. "\n" .. isGamepad, "@actual-style-and-client", "t", env))(flux)
    local loaded = {}
    env.C_AddOns = { IsAddOnLoaded = function(name)
        counts.addons = counts.addons + 1
        return loaded[name] or false
    end }
    env.C_Widget = { IsWidget = function(value) return value.GetName ~= nil and value.SetPoint ~= nil end }
    env.strsplit = function(_, text)
        local fields = {}
        for word in text:gmatch("[^.]+") do fields[#fields + 1] = word end
        return (table.unpack or unpack)(fields)
    end
    env.CharacterFrame, env.PlayerSpellsFrame = h.character, h.panel
    assert(loadfile("WindowMover/Resolve.lua", "t", env))("_FluxUI", { Flux = flux })
    local shouldSkip, resolve, catalogue = mover.ShouldSkip, mover.Resolve, mover.Catalog
    mover.ShouldSkip = function(entry) counts.policy = counts.policy + 1; return shouldSkip(entry) end
    mover.Resolve = function(name) counts.resolve = counts.resolve + 1; return resolve(name) end
    mover.Catalog = function() counts.catalog = counts.catalog + 1; return catalogue() end
    local size = #mover.Catalog()
    local panels = {}
    local function stage(name)
        local panel = h.frame(name)
        local scale = 1 + (#panels + 1) / 100
        h.db.frames[name] = { scale = scale }
        env[name], panels[#panels + 1] = panel, panel
        return panel
    end
    local function event(addon)
        loaded[addon] = true
        h:event("ADDON_LOADED", addon)
    end
    local function trace()
        local fields = { mover.AttachedCount(), h.hooks, h.writes, #h.frames }
        for _, panel in ipairs(panels) do
            fields[#fields + 1] = panel.name .. ":" .. panel:GetScale() .. ":" .. tostring(panel.scripts.OnShow ~= nil)
        end
        return table.concat(fields, "/")
    end
    local function reset()
        for key in pairs(counts) do counts[key] = 0 end
    end
    h.module.OnEnable()
    return h, stage, event, trace, reset, counts, loaded, size, modern
end

for _, branch in ipairs({ "live", "forever", "classic", "era", "anniversary" }) do
    local h, stage, event, trace, reset, counts, loaded, size, modern = fixture(branch)
    local output = {}
    loaded.Leatrix_Maps = true
    for _, step in ipairs(loads) do
        stage(step[2])
        event(step[1])
        if mode ~= "timing" then output[#output + 1] = trace() end
    end
    check(h.env.FriendsFrame.scripts.OnShow and h.env.FriendsFrame:GetScale() == h.db.frames.FriendsFrame.scale,
        "late Friends load attaches and restores the saved scale")
    check(h.env.PVEFrame.scripts.OnShow and h.env.RolePollPopup.scripts.OnShow,
        "late Group Finder and role poll attach")
    check((h.env.CommunitiesFrame.scripts.OnShow ~= nil) == modern, "client gates still choose the Communities panel")
    check(not h.env.WorldMapFrame.scripts.OnShow, "Map provider prevents native attachment")
    loaded.Leatrix_Maps = false
    event("AfterMapProviderChange")
    check(h.env.WorldMapFrame.scripts.OnShow ~= nil, "World Map attaches once its current provider permits it")
    local liveTotal = h.mover.AttachedCount()
    if branch == "forever" then
        local hooks = h.hooks
        h.gamepad = true
        event("GamepadStyleLoad")
        check(h.mover.AttachedCount() == 0 and h.hooks == hooks, "Forever controller mode suppresses prior attachments")
        h.gamepad = false
        event("KeyboardStyleLoad")
        check(h.mover.AttachedCount() == liveTotal and h.hooks == hooks, "keyboard mode restores eligibility without hooks")
    end
    local direct = stage("ProbeDirectPanel")
    local policies = counts.policy
    check(not h.mover.Attach({ name = direct.name, requireAddon = "UnloadedProvider" }, true), "direct Attach cannot bypass the provider policy")
    check(counts.policy == policies + 1 and not direct.scripts.OnShow, "direct Attach runs its own policy")
    reset()
    if mode == "timing" then
        collectgarbage("collect")
        collectgarbage("stop")
        local before, now = collectgarbage("count"), os.clock()
        for _ = 1, 150 do
            for _, step in ipairs(loads) do event(step[1]) end
        end
        local elapsed, paused = (os.clock() - now) * 1000, (collectgarbage("count") - before) * 1024
        collectgarbage("restart")
        print("TIMING", branch, elapsed, paused, counts.policy, counts.style, counts.addons, counts.resolve, counts.catalog)
    else
        local hooks, writes = h.hooks, h.writes
        for _ = 1, 8 do
            for _, step in ipairs(loads) do event(step[1]); output[#output + 1] = trace() end
        end
        check(h.hooks == hooks and h.writes == writes, "already attached panels keep existing hooks and geometry")
        check(counts.catalog == #loads * 8 and counts.resolve > 0, "LOD events still probe unavailable catalogue windows")
        if mode == "candidate" then
            check(counts.policy == size * #loads * 8, "catalogue sweep checks each entry's policy once")
        end
        if showTrace then
            print("OPS", branch, counts.policy, counts.style, counts.addons, counts.resolve, counts.catalog)
            print("TRACE", branch, table.concat(output, "|"))
        end
    end
end
print("Window mover discovery", mode, checks)

