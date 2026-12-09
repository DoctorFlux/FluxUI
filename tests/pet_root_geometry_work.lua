
-- Replay the actual squeeze notifier, Pet Layout/Init, and stance layout together.
local function read(path)
    local f = assert(io.open(path, "rb"))
    local s = f:read("*a"):gsub("\r\n", "\n")
    f:close()
    return s
end
local loadChunk = loadstring or load
local text = read("tests/stance_regen_geometry_work.lua")
text = text:sub(1, assert(text:find("local function stripFixture", 1, true)) - 1)
local make = assert(loadChunk(text .. "\nreturn fixture", "@pet-root-existing-widget-fixture"))()
local code = read("FluxDefaultSettings.lua")
local first = assert(code:find("-- Squeeze callback bodies are shared across notifications.", 1, true))
local last = assert(code:find("local squeezeRefreshScheduled", first, true))
local notification = code:sub(first, last - 1)
local mode = arg[1] or "candidate"
local showTrace = arg[2] == "--trace"
local checks = 0

local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local function fixture(branch)
    local s = make()
    local env, flux = s.env, s.flux
    env.Flux = flux
    flux.Client = { isForever = branch == "forever", isCamelot = branch == "forever",
        isAnyClassic = branch == "classic" or branch == "era" or branch == "anniversary" }
    flux.Module = { Register = function() end }
    s.squeeze, s.attached, s.marker = .82, branch ~= "forever" and branch ~= "anniversary", {}
    local root = s.frame("petRoot", env.UIParent)
    env.FluxPetBar = root
    root.SetFrameStrata, root.SetFrameLevel, root.SetMovable = function() end, function() end, function() end
    -- Avoid transient mock tables in the root's setter counts.
    local anchor = {}
    function root:SetPoint(p, rel, rp, x, y)
        assert(not s.locked)
        self.writes.SetPoint = (self.writes.SetPoint or 0) + 1
        anchor[1], anchor[2], anchor[3], anchor[4], anchor[5] = p, rel, rp, x, y
        self.points[1] = anchor
    end
    function root:ClearAllPoints()
        assert(not s.locked)
        self.writes.ClearAllPoints = (self.writes.ClearAllPoints or 0) + 1
        for key in pairs(self.points) do self.points[key] = nil end
    end
    function root:SetScale(scale)
        assert(not s.locked)
        self.writes.SetScale = (self.writes.SetScale or 0) + 1
        self.scale = scale
    end
    local window = s.frame("window", env.UIParent)
    local status = s.frame("status", env.UIParent)
    env.FluxWindowFrame = { GetFrame = function() return window end }
    env.FluxStatusBarContainer = status
    local statusPosition = branch == "classic" or branch == "anniversary"
    env.FluxOptions = { GetStatusBarPosition = function() return statusPosition and 2 or 3 end }
    env.FluxBorder.ApplyTo = function(frame) s.petBorder = (s.petBorder or 0) + 1 end
    flux.EBS.Widget = { Create = function(parent, config)
        return { Widget = s.frame(config.name, parent) }
    end }
    flux.EBS.Style = { RefreshSqueezeChrome = function(btn, width, height)
        s.facePaints = (s.facePaints or 0) + 1
        btn.Widget._fluxLayoutW, btn.Widget._fluxLayoutH = width, height
    end }
    for _, path in ipairs({ "Bars/Pet/Init.lua", "Bars/Pet/Layout.lua" }) do
        assert(load(read(path), "@" .. path, "t", env))("_FluxUI", s.ns)
    end
    assert(load(notification, "@actual-squeeze-notifier", "t", env))()
    local pet = flux.Bars.Pet
    local position = pet.UpdatePosition
    function pet.UpdatePosition()
        s.rootUpdates = (s.rootUpdates or 0) + 1
        position()
    end
    check(pet.Start(), "pet bar and ten input faces created")
    s:drain()
    local expectedOwner = not s.attached and s.stanceFrame or statusPosition and status or window
    check(root.points[1][2] == expectedOwner and root.scale == pet.CONFIG.scale, "root attaches to the expected owner")
    local function step(i, crossing)
        if crossing then
            local owner = expectedOwner
            owner.offset = i % 2 == 0 and 0 or 20
        else
            s.squeeze = .75 + (i % 40) / 200
        end
        env.FluxUILayoutSqueeze.NotifyLayoutDependents(true, crossing)
        s:drain()
    end
    local function snapshot()
        local fields = {}
        local function add(frame)
            local p, anchorTo, rp, x, y = frame:GetPoint(1)
            for _, value in ipairs({ frame.width, frame.height, frame.scale, frame:GetNumPoints(), p,
                anchorTo.name, rp, x, y, tostring(frame.shown) }) do fields[#fields + 1] = value end
        end
        add(root)
        add(s.stanceFrame)
        for _, button in ipairs(pet.GetAllButtons()) do
            add(button.SlotFrame)
            add(button.Widget)
        end
        return table.concat(fields, "/")
    end
    local function operations()
        return { root.writes.SetScale or 0, root.writes.ClearAllPoints or 0,
            root.writes.SetPoint or 0, s.rootUpdates or 0, s.catalogs, s.paints,
            s.binds, s.commits, s.facePaints or 0, s.petBorder or 0 }
    end
    local function validate()
        root.scale = 5
        root.points = {
            { "BOTTOM", env.UIParent, "BOTTOM", 1, 7 },
            { "LEFT", env.UIParent, "LEFT", 5, 0 },
        }
        pet.UpdatePosition()
        check(root.scale == pet.CONFIG.scale and #root.points == 1 and root.points[1][2] == expectedOwner,
            "current root drift and a second anchor repaired immediately")
        local before = operations()
        root.modes.GetScale, root.modes.GetPoint = "private", "private"
        pet.UpdatePosition()
        root.modes.GetScale, root.modes.GetPoint = nil, nil
        local after = operations()
        check(after[1] == before[1] + 1 and after[2] == before[2] + 1 and after[3] == before[3] + 1,
            "private getters use the original safe writers")
        root.modes.GetScale, root.modes.GetNumPoints = "error", "error"
        pet.UpdatePosition()
        root.modes.GetScale, root.modes.GetNumPoints = nil, nil
        local repaired = operations()
        check(repaired[1] == after[1] + 1 and repaired[2] == after[2] + 1 and repaired[3] == after[3] + 1,
            "failed geometry getters preserve the original writers")
        s.locked = true
        root.points = {}
        pet.UpdatePosition()
        check(#root.points == 0, "locked update does not write protected anchors")
        s:regen()
        check(root.points[1][2] == expectedOwner, "the existing combat deferral restores current anchor")
        status:Hide()
        env.FluxWindowFrame = nil
        pet.UpdatePosition()
        check(root.points[1][2] == env.UIParent and root.points[1][4] == -22 and root.points[1][5] == -22,
            "fallback uses unchanged screen offsets")
    end
    return step, snapshot, operations, validate
end

for _, branch in ipairs({ "live", "forever", "classic", "era", "anniversary" }) do
    for _, crossing in ipairs({ false, true }) do
        local step, snapshot, operations, validate = fixture(branch)
        local before = operations()
        local label = branch .. (crossing and "-strip" or "-display")
        if mode == "timing" then
            collectgarbage("collect")
            collectgarbage("stop")
            local memory, now = collectgarbage("count"), os.clock()
            for i = 1, 180 do step(i, crossing) end
            local elapsed, paused = (os.clock() - now) * 1000, (collectgarbage("count") - memory) * 1024
            collectgarbage("restart")
            local after = operations()
            for i = 1, #after do after[i] = after[i] - before[i] end
            print("TIMING", label, elapsed, paused, table.concat(after, ","))
        else
            local traces = {}
            for i = 1, 48 do
                step(i, crossing)
                traces[i] = snapshot()
            end
            local after = operations()
            for i = 1, #after do after[i] = after[i] - before[i] end
            check(after[4] == (crossing and 48 or 96), "the existing pet root callback cadence stays intact")
            if mode == "candidate" then
                check(after[1] == 0 and after[2] == 0 and after[3] == 0, "settled pet root skips only redundant setters")
            end
            validate()
            traces[#traces + 1] = snapshot()
            if showTrace then
                print("OPS", label, table.concat(after, ","))
                print("TRACE", label, table.concat(traces, "|"))
            end
        end
    end
end
print("Pet root resize and strip", mode, checks)

