local now, updating, sampleMemory, client, interface = 0, nil, 0, "1.60.1", 16001
local frames, events = 0, 0
CreateFrame = function()
    frames = frames + 1
    return {
        SetScript = function(_, script, fn)
            if script == "OnUpdate" then updating = fn else assert(not fn) end
        end,
        RegisterEvent = function() events = events + 1; error("profession mode registers no events") end,
    }
end
GetTime = function() return now end
time = function() return 1800000000 + math.floor(now) end
GetBuildInfo = function() return client, "71309", "", interface end
GetFramerate = function() return 60 end
GetPhysicalScreenSize = function() return 1890, 993 end
GetCVar = function() return "0" end
UpdateAddOnMemoryUsage = function() sampleMemory = sampleMemory + 1 end
SlashCmdList = {}
WOW_PROJECT_ID = 101
local state = 0
local addons = {"_FluxUI", "FluxLogistics", "FluxPerfProbe"}
C_AddOns = {
    GetNumAddOns = function() return #addons end,
    GetAddOnName = function(i) return addons[i] end,
    IsAddOnLoaded = function(name)
        return name == "FluxPerfProbe" or name == "_FluxUI" and state >= 1 or name == "FluxLogistics" and state == 2
    end,
}
local secret = {}
canaccessvalue = function(value) return value ~= secret end
issecretvalue = function(value) return value == secret end
local function mockFrame(parent, shown)
    local frame = {parent = parent, shown = shown}
    function frame:IsVisible()
        if self.denied then return secret end
        return self.shown and (not self.parent or self.parent:IsVisible())
    end
    function frame:IsShown() return self.shown end
    return frame
end
local function setup(surface)
    local ancestor = mockFrame(nil, true)
    local owner = mockFrame(ancestor, false)
    local alternate
    ProfessionsFrame, TradeSkillFrame, CraftFrame = nil, nil, nil
    if surface == "modern-crafting" then
        local page = mockFrame(owner, true)
        page.RecipeList = mockFrame(page, true)
        owner.CraftingPage, ProfessionsFrame = page, owner
    else
        alternate = mockFrame(ancestor, false)
        if surface == "classic-craft" then CraftFrame, TradeSkillFrame = owner, alternate
        else TradeSkillFrame, CraftFrame = owner, alternate end
    end
    return owner, alternate
end
local source = arg[1] or "tools/FluxPerfProbe/FluxPerfProbe.lua"
assert(loadfile(source))("FluxPerfProbe")
local command = assert(SlashCmdList.FLUXPERFPROBE)
local cases, rejected = 0, 0
local function tick(seconds)
    now = now + seconds
    assert(updating)(nil, seconds)
end
local function start(surface)
    command("profession 8 run-id professionframes " .. surface .. " nomemory")
end
local function done()
    assert(not updating and sampleMemory == 0 and events == 0 and frames == 1)
    local result = FluxPerfProbeDB[#FluxPerfProbeDB]
    assert(result.panelPolicy == nil and result.panelTarget == nil and result.panelFrame == nil)
    return result
end
local function assertSnapshot(sample)
    assert(sample.addons._FluxUI.loaded == (state >= 1))
    assert(sample.addons.FluxLogistics.loaded == (state == 2))
end
local native = {{"12.1.5",120105,"modern-crafting"},{"12.1.7",120107,"modern-crafting"},
    {"1.60.1",16001,"modern-crafting"},{"5.5.4",50504,"classic-tradeskill"},
    {"5.5.4",50504,"classic-craft"},
    {"2.5.6",20506,"classic-tradeskill"},{"2.5.6",20506,"classic-craft"},
    {"1.15.9",11509,"classic-tradeskill"},{"1.15.9",11509,"classic-craft"}}
for stateIndex = 0, 2 do
    state = stateIndex
    for _, shape in ipairs(native) do
        client, interface = shape[1], shape[2]
        local surface = shape[3]
        local owner = setup(surface)
        start(surface)
        tick(1)
        owner.shown = true
        tick(1)
        tick(2)
        owner.shown = false
        tick(1)
        tick(3)
        local record = done()
        assertSnapshot(record.start)
        assertSnapshot(record.finish)
        local action = assert(record.profession)
        assert(action.surface == surface and action.supported and action.startShown == false and action.finishShown == false)
        assert(#action.events == 2 and action.events[1].event == "shown" and action.events[1].elapsed == 2)
        assert(action.events[2].event == "hidden" and action.events[2].elapsed == 5)
        assert(action.events[1].lastFrameIndex == 1 and action.events[2].lastFrameIndex == 3 and record.actionFrames)
        cases = cases + 1
    end
end
client, interface = "1.60.1", 16001
local function refuses(surface, configure)
    local before = #FluxPerfProbeDB
    configure()
    start(surface)
    assert(not updating and #FluxPerfProbeDB == before and events == 0 and sampleMemory == 0)
    rejected = rejected + 1
end
refuses("modern-crafting", function() ProfessionsFrame = nil end)
refuses("classic-tradeskill", function() setup("classic-tradeskill") end)
refuses("unknown", function() setup("modern-crafting") end)
refuses("modern-crafting", function() local owner = setup("modern-crafting"); owner.shown = true end)
refuses("modern-crafting", function() local owner = setup("modern-crafting"); owner.shown, owner.parent.shown = true, false end)
refuses("modern-crafting", function() local owner = setup("modern-crafting"); owner.denied = true end)
local function invalidates(surface, change)
    local owner, alternate = setup(surface)
    start(surface)
    tick(1)
    owner.shown = true
    tick(1)
    change(owner, alternate)
    tick(1)
    owner.shown = false
    tick(5)
    local result = done()
    assert(result.profession.supported == false)
    rejected = rejected + 1
end
invalidates("modern-crafting", function(owner) owner.CraftingPage.shown = false end)
invalidates("modern-crafting", function(owner) owner.CraftingPage.RecipeList = mockFrame(owner.CraftingPage, true) end)
invalidates("modern-crafting", function() ProfessionsFrame = mockFrame(nil, false) end)
invalidates("modern-crafting", function(owner) owner.CraftingPage.RecipeList.denied = true end)
invalidates("modern-crafting", function(owner) owner.parent.shown = false end)
client, interface = "1.15.9", 11509
invalidates("classic-craft", function(_, alternate) alternate.shown = true end)
invalidates("classic-tradeskill", function(_, alternate) alternate.denied = true end)
invalidates("classic-tradeskill", function() CraftFrame = mockFrame(nil, false) end)
refuses("classic-craft", function() local _, alternate = setup("classic-craft"); alternate.shown = true end)
print(cases .. " profession visibility captures, " .. rejected .. " excluded owner/visibility controls")
