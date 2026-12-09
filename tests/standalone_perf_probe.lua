local now, update, memoryRefreshes = 0, nil, 0
local onEvent, unsupported, declined = nil, nil, nil
local registered = {}
CreateFrame = function()
    return {
        SetScript = function(_, script, fn)
            if script == "OnUpdate" then update = fn
            else assert(script == "OnEvent"); onEvent = fn end
        end,
        RegisterEvent = function(_, event)
            if event == unsupported then error("event unsupported in this client") end
            if event == declined then return false end
            registered[event] = true
        end,
        UnregisterEvent = function(_, event) registered[event] = nil end,
    }
end
GetTime = function() return now end
time = function() return 1800000000 + math.floor(now) end
GetBuildInfo = function() return "1.60.1", "71309", "", 16001 end
GetFramerate = function() return 90 end
GetPhysicalScreenSize = function() return 1920, 1080 end
local cvars = { scriptProfile = "1", maxFPS = "120", maxFPSBk = "30", useMaxFPS = "1", useMaxFPSBk = "0" }
GetCVar = function(name) return cvars[name] end
UpdateAddOnMemoryUsage = function() memoryRefreshes = memoryRefreshes + 1 end
GetAddOnMemoryUsage = function(name) return name == "_FluxUI" and 64.25 or 4 end
UpdateAddOnCPUUsage = function() end
GetAddOnCPUUsage = function() return 2.5 end
WOW_PROJECT_ID = 101
SlashCmdList = {}
local names = { "_FluxUI", "FluxLogistics", "FluxPerfProbe" }
local loaded = { FluxPerfProbe = true, FluxLogistics = "loading" }
C_AddOns = {
    GetNumAddOns = function() return #names end,
    GetAddOnName = function(i) return names[i] end,
    IsAddOnLoaded = function(name) return loaded[name] ~= nil, loaded[name] == true end,
}
Enum = { AddOnProfilerMetric = { SessionAverageTime = 0, CountTimeOver5Ms = 6 } }
C_AddOnProfiler = {
    IsEnabled = function() return true end,
    GetApplicationMetric = function(metric) return metric == 0 and 5 or now * 2 end,
    GetOverallMetric = function(metric) return metric == 0 and 0.1 or now end,
    GetAddOnMetric = function(name, metric)
        assert(loaded[name] == true, "cannot profile an unloaded addon")
        return metric == 0 and 0.05 or now
    end,
}

assert(loadfile("tools/FluxPerfProbe/FluxPerfProbe.lua"))("FluxPerfProbe")
local command = assert(SlashCmdList.FLUXPERFPROBE)
assert(not update and not FluxPerfProbeDB)
command("bad 0")
assert(not update)
command("stock-idle 5")
assert(not onEvent and not next(registered))
command("ignored 10")
local function tick(elapsed)
    now = now + elapsed
    assert(update)(nil, elapsed)
end
tick(2)
tick(0.0105)
tick(0.0215)
tick(3)
assert(not update and memoryRefreshes == 2)
local record = assert(FluxPerfProbeDB[1])
assert(record.scenario == "stock-idle" and record.build == "71309")
assert(not record.runId and not record.startWallTime and not record.finishWallTime)
assert(record.frames == 3 and record.maxFrameMs == 3000 and record.frameMs[1000] == 1)
assert(record.frameMs[10] == 1 and record.frameMs[21] == 1)
assert(record.start.loadedAddons[1] == "FluxPerfProbe" and #record.start.loadedAddons == 1)
assert(record.start.addons.FluxLogistics.loaded == false and record.start.addons._FluxUI.luaBytes == nil)
assert(record.start.application.SessionAverageTime == 5 and record.samples[1].application.CountTimeOver5Ms == 4)
assert(record.finish.addons.FluxPerfProbe.luaBytes == 4096 and record.finish.addons.FluxPerfProbe.legacyCpuMs == 2.5)
assert(record.samples[1].addons.FluxPerfProbe.luaBytes == nil)
assert(record.start.maxFPS == "120" and record.start.maxFPSBk == "30")
assert(record.start.useMaxFPS == "1" and record.finish.useMaxFPSBk == "0")
assert(record.samples[1].useMaxFPS == nil and record.samples[1].useMaxFPSBk == nil)

loaded._FluxUI = true
cvars.useMaxFPSBk = nil
C_AddOnProfiler = nil
C_AddOns.IsAddOnLoaded = function(name) return loaded[name] == true end
command("solo 5 bad/id")
assert(not update)
command("solo 5 " .. string.rep("a", 81))
assert(not update)
local startedWall = time()
command("solo 5 run-02")
for _ = 1, 5 do tick(1.02) end
record = assert(FluxPerfProbeDB[2])
assert(record.runId == "run-02" and record.startWallTime == startedWall and record.finishWallTime == time())
assert(record.finish.application == nil and record.finish.addons._FluxUI.metrics == nil)
assert(record.finish.addons._FluxUI.luaBytes == 65792 and record.finish.loadedAddons[2] == "_FluxUI")
assert(record.start.useMaxFPSBk == nil and record.finish.useMaxFPSBk == nil)
command("cancelled 5")
command("cancel")
assert(not update and #FluxPerfProbeDB == 2)
assert(not onEvent and not next(registered))

FluxBorder = { Junctions = { version = "fixture-border", stats = { solves = 6, passes = 12 } } }
command("viewport 5 resize-run resize")
assert(registered.DISPLAY_SIZE_CHANGED and registered.UI_SCALE_CHANGED)
tick(0.5)
onEvent(nil, "DISPLAY_SIZE_CHANGED")
tick(1.0)
onEvent(nil, "DISPLAY_SIZE_CHANGED")
onEvent(nil, "UI_SCALE_CHANGED")
FluxBorder.Junctions.stats.solves = 9
FluxBorder.Junctions.stats.passes = 16
tick(3.6)
local resize = assert(FluxPerfProbeDB[3].resize)
assert(resize.borderStart.solves == 6 and resize.borderFinish.solves == 9)
assert(resize.borderStart.version == "fixture-border" and resize.borderFinish.passes == 16)
local display = resize.events.DISPLAY_SIZE_CHANGED
assert(display.supported and display.count == 2 and display.firstSeconds < display.lastSeconds)
assert(resize.events.UI_SCALE_CHANGED.count == 1)
assert(not update and not onEvent and not next(registered))

unsupported = "UI_SCALE_CHANGED"
loaded._FluxUI = false
command("viewport 5 resize-disabled resize")
tick(1)
tick(4.1)
resize = assert(FluxPerfProbeDB[4].resize)
assert(not resize.borderStart and not resize.borderFinish)
assert(resize.events.DISPLAY_SIZE_CHANGED.supported and resize.events.DISPLAY_SIZE_CHANGED.count == 0)
assert(not resize.events.UI_SCALE_CHANGED.supported and resize.events.UI_SCALE_CHANGED.count == 0)
assert(not onEvent and not next(registered))

command("viewport 5 resize-cancel resize")
command("cancel")
assert(not update and not onEvent and not next(registered) and #FluxPerfProbeDB == 4)

loaded._FluxUI = true
unsupported = nil
local junctions = FluxBorder.Junctions
local token, armed, stops, nextWallMs, wantPhases = {}, false, 0, nil, false
function junctions:StartResizeTiming(seconds, includePhases)
    assert(self == junctions and seconds == 5 and not armed)
    armed = true
    wantPhases = includePhases == true
    return token, wantPhases
end
function junctions:TakeResizeTiming(candidate, stop)
    assert(self == junctions and armed and candidate == token)
    if stop then armed, stops = false, stops + 1 end
    local elapsed = nextWallMs
    nextWallMs = nil
    if elapsed then
        local phases = wantPhases and { groups = 1, ms = { solve = elapsed / 2, other = elapsed / 2 } } or nil
        return 1, 1, 1, elapsed, elapsed, true, phases
    end
    return 0, 0, 0, 0, 0, true
end
command("timed-viewport 5 resize-timed resizecost")
assert(armed)
local start = now
tick(0.5)
now = now + 0.4
onEvent(nil, "DISPLAY_SIZE_CHANGED")
nextWallMs = 12.5
junctions.stats.passes = junctions.stats.passes + 1
update(nil, 0.4)
onEvent(nil, "DISPLAY_SIZE_CHANGED")
nextWallMs = 7
junctions.stats.passes = junctions.stats.passes + 1
tick(0.4)
while now - start < 5 do tick(0.1) end
resize = assert(FluxPerfProbeDB[5].resize)
local peak = assert(resize.peakFrame)
local displayWindow = peak.events.DISPLAY_SIZE_CHANGED
assert(peak.index == 1 and displayWindow.beforeCount == 1)
assert(displayWindow.beforeSeconds == peak.endSeconds and displayWindow.afterSeconds == peak.endSeconds)
assert(peak.borderTiming.groups == 1 and peak.borderTiming.totalMs == 12.5)
assert(resize.borderTiming.complete and resize.borderTiming.passes == 2 and resize.borderTiming.totalMs == 19.5)
assert(not armed and stops == 1 and not FluxPerfProbeDB[5].resizeSource)
command("timed-viewport 5 resize-timed-cancel resizecost")
command("cancel")
assert(not armed and stops == 2 and #FluxPerfProbeDB == 5)

loaded._FluxUI = false
command("timed-viewport 5 resize-timed-unloaded resizecost")
tick(0.5)
tick(5)
resize = assert(FluxPerfProbeDB[6].resize)
assert(resize.timingRequested and resize.peakFrame.index == 1 and not resize.borderTiming and not armed)

loaded._FluxUI = true
command("phased-viewport 5 phased-run resizephases")
assert(armed and wantPhases)
start = now
tick(0.5)
nextWallMs = 16
junctions.stats.passes = junctions.stats.passes + 1
tick(0.6)
nextWallMs = 4
junctions.stats.passes = junctions.stats.passes + 1
tick(0.2)
while now - start < 5 do tick(0.1) end
resize = assert(FluxPerfProbeDB[7].resize)
assert(resize.phaseRequested and resize.phaseTiming.complete and resize.phaseTiming.groups == 2)
assert(resize.phaseTiming.ms.solve == 10 and resize.phaseTiming.ms.other == 10)
assert(resize.peakFrame.phaseTiming.groups == 1 and resize.peakFrame.phaseTiming.ms.solve == 8)
assert(resize.borderTiming.totalMs == 20 and not armed and stops == 3)

command("stock-merchant 5 merchant")
assert(update and not onEvent and not next(registered))
command("cancel")
command("stock-merchant 5 merchant-actual merchant")
assert(registered.MERCHANT_SHOW and registered.MERCHANT_CLOSED)
assert(not registered.DISPLAY_SIZE_CHANGED and not registered.UI_SCALE_CHANGED)
tick(0.5)
onEvent(nil, "MERCHANT_SHOW")
onEvent(nil, "DISPLAY_SIZE_CHANGED")
tick(0.75)
onEvent(nil, "MERCHANT_CLOSED")
onEvent(nil, "MERCHANT_SHOW")
onEvent(nil, "MERCHANT_CLOSED")
tick(4)
record = assert(FluxPerfProbeDB[8])
local merchant = assert(record.merchant)
assert(record.runId == "merchant-actual" and not record.resize)
assert(merchant.support.MERCHANT_SHOW and merchant.support.MERCHANT_CLOSED and merchant.overflow == false)
assert(#merchant.events == 4 and merchant.events[1].event == "MERCHANT_SHOW" and merchant.events[1].elapsed == 0.5)
assert(merchant.events[2].event == "MERCHANT_CLOSED" and merchant.events[2].elapsed == 1.25)
assert(merchant.events[3].event == "MERCHANT_SHOW" and merchant.events[3].elapsed == 1.25)
assert(merchant.events[4].event == "MERCHANT_CLOSED" and merchant.events[4].elapsed == 1.25)
assert(not update and not onEvent and not next(registered))

command("stock-merchant 5 merchant-overflow merchant")
tick(1)
for _ = 1, 64 do
    onEvent(nil, "MERCHANT_SHOW")
    onEvent(nil, "MERCHANT_CLOSED")
end
onEvent(nil, "MERCHANT_SHOW")
onEvent(nil, "MERCHANT_CLOSED")
tick(4.25)
merchant = assert(FluxPerfProbeDB[9].merchant)
assert(merchant.overflow == true and #merchant.events == 128 and merchant.events[128].event == "MERCHANT_CLOSED")
assert(not update and not onEvent and not next(registered))

unsupported = "MERCHANT_SHOW"
command("stock-merchant 5 merchant-unsupported merchant")
assert(not registered.MERCHANT_SHOW and registered.MERCHANT_CLOSED)
tick(1)
onEvent(nil, "MERCHANT_SHOW")
onEvent(nil, "MERCHANT_CLOSED")
tick(4.25)
merchant = assert(FluxPerfProbeDB[10].merchant)
assert(merchant.support.MERCHANT_SHOW == false and merchant.support.MERCHANT_CLOSED == true)
assert(merchant.overflow == false and #merchant.events == 1 and merchant.events[1].event == "MERCHANT_CLOSED")
assert(not update and not onEvent and not next(registered))

unsupported, declined = nil, "MERCHANT_CLOSED"
command("stock-merchant 5 merchant-cancel merchant")
assert(registered.MERCHANT_SHOW and not registered.MERCHANT_CLOSED)
onEvent(nil, "MERCHANT_SHOW")
command("cancel")
assert(not update and not onEvent and not next(registered) and #FluxPerfProbeDB == 10)

local settingsShown, settingsReads = false, 0
local secret, denied = {}, {}
issecretvalue = function(value) return value == secret end
canaccessvalue = function(value) return value ~= denied end
local panel = { IsShown = function()
    settingsReads = settingsReads + 1
    return settingsShown
end }
SettingsPanel = panel
for _, arguments in ipairs({ "ordinary-settings 5 settings", "other-mode 5 run-id merchant", "other-mode 5 run-id resize" }) do
    command(arguments)
    tick(0.5)
    command("cancel")
end
assert(settingsReads == 0)

command("stock-settings 5 settings-actual settings")
assert(update and not onEvent and not next(registered) and settingsReads == 1)
settingsShown = true
tick(0.25)
tick(0.25)
settingsShown = false
tick(0.25)
settingsShown = true
tick(0.75)
settingsShown = false
tick(4)
record = assert(FluxPerfProbeDB[11])
local settings = assert(record.settings)
assert(record.runId == "settings-actual" and not record.resize and not record.merchant)
assert(settings.supported and settings.startShown == false and settings.finishShown == false and settings.overflow == false)
assert(settings.currentShown == nil and settingsReads == 6 and #settings.events == 4)
assert(settings.events[1].event == "shown" and settings.events[1].elapsed == 0.25)
assert(settings.events[2].event == "hidden" and settings.events[2].elapsed == 0.75)
assert(settings.events[3].event == "shown" and settings.events[3].elapsed == 1.5)
assert(settings.events[4].event == "hidden" and settings.events[4].elapsed == record.elapsed)
assert(not update and not onEvent and not next(registered))

command("stock-settings 5 settings-open-finish settings")
settingsShown = true
tick(0.5)
tick(5)
settings = assert(FluxPerfProbeDB[12].settings)
assert(settings.supported and settings.startShown == false and settings.finishShown == true and #settings.events == 1)

command("stock-settings 5 settings-open-start settings")
settingsShown = false
tick(0.5)
tick(5)
settings = assert(FluxPerfProbeDB[13].settings)
assert(settings.supported and settings.startShown == true and settings.finishShown == false and #settings.events == 1)

SettingsPanel = nil
command("stock-settings 5 settings-lazy settings")
SettingsPanel = panel
tick(0.5)
tick(5)
settings = assert(FluxPerfProbeDB[14].settings)
assert(settings.supported == false and settings.startShown == nil and settings.finishShown == false and #settings.events == 0)

for index, unknown in ipairs({
    function() SettingsPanel = secret end,
    function() SettingsPanel = denied end,
    function() SettingsPanel = { IsShown = function() error("cannot read visibility") end } end,
    function() settingsShown = secret end,
    function() settingsShown = denied end,
    function() settingsShown = "false" end,
}) do
    command("stock-settings 5 settings-unknown-" .. index .. " settings")
    unknown()
    tick(0.5)
    SettingsPanel, settingsShown = panel, false
    tick(5)
    settings = assert(FluxPerfProbeDB[14 + index].settings)
    assert(settings.supported == false and settings.startShown == false and settings.finishShown == false)
    assert(#settings.events == 0 and not update and not onEvent and not next(registered))
end

command("stock-settings 5 settings-overflow settings")
for index = 1, 130 do
    settingsShown = index % 2 == 1
    tick(0.01)
end
tick(5)
settings = assert(FluxPerfProbeDB[21].settings)
assert(settings.supported and settings.overflow == true and #settings.events == 128)
assert(settings.events[1].event == "shown" and settings.events[128].event == "hidden")

command("stock-settings 5 settings-cancel settings")
tick(1)
command("cancel")
assert(not update and not onEvent and not next(registered) and #FluxPerfProbeDB == 21)
assert(not FluxPerfProbeDB[8].actionFrames and not FluxPerfProbeDB[11].actionFrames)
assert(FluxPerfProbeDB[8].merchant.events[1].lastFrameIndex == nil)
assert(FluxPerfProbeDB[11].settings.events[1].lastFrameIndex == nil)

local function finishSpacedCapture()
    while update do tick(0.02) end
    assert(not onEvent and not next(registered))
end

settingsShown = false
command("stock-settings 5 settings-frame-trace settingsframes")
tick(0.3)
settingsShown = true
tick(0.112)
tick(0.04)
settingsShown = false
tick(0.045)
finishSpacedCapture()
record = assert(FluxPerfProbeDB[22])
local trace = assert(record.actionFrames)
local frames = trace.slow
assert(trace.version == 1 and trace.thresholdMs == 33 and trace.overflow == false)
assert(math.abs(trace.firstUpdateSeconds - 0.3) < 0.0001)
assert(trace.previousUpdateSeconds == nil and #frames == 3 and trace.peak ~= frames[1])
assert(trace.peak.index == 1 and trace.peak.ms == 112 and record.maxFrameMs == 112)
assert(trace.peak.previousUpdateSeconds == trace.firstUpdateSeconds)
assert(frames[1].endSeconds == frames[2].previousUpdateSeconds and frames[2].endSeconds == frames[3].previousUpdateSeconds)
assert(record.settings.events[1].lastFrameIndex == 1 and record.settings.events[1].elapsed == frames[1].endSeconds)
assert(record.settings.events[2].lastFrameIndex == 3 and record.settings.events[2].elapsed == frames[3].endSeconds)

declined = nil
command("stock-merchant 5 merchant-frame-trace merchantframes")
onEvent(nil, "MERCHANT_SHOW")
tick(0.25)
tick(0.012)
onEvent(nil, "MERCHANT_CLOSED")
tick(0.075)
finishSpacedCapture()
record = assert(FluxPerfProbeDB[23])
trace, merchant = assert(record.actionFrames), assert(record.merchant)
assert(#trace.slow == 1 and trace.peak.index == 2 and trace.peak.ms == 75)
assert(merchant.events[1].elapsed == 0 and merchant.events[1].lastFrameIndex == 0)
assert(merchant.events[2].lastFrameIndex == 1)
assert(merchant.events[2].elapsed == trace.peak.previousUpdateSeconds)

command("stock-settings 5 bounded-frame-trace settingsframes")
tick(0.01)
for _ = 1, 129 do tick(0.034) end
tick(0.1)
finishSpacedCapture()
trace = assert(FluxPerfProbeDB[24].actionFrames)
assert(trace.overflow and #trace.slow == 128 and trace.peak.index == 130 and trace.peak.ms == 100)

command("stock-merchant 5 frames-cancel merchantframes")
tick(0.05)
command("cancel")
assert(not update and not onEvent and not next(registered) and #FluxPerfProbeDB == 24)

local spellbookReads = 0
local parentShown, paneShown, legacyShown = true, false, true
local activeClassCategory = true
PlayerSpellsUtil = { SpellBookCategories = { Class = 1 } }
BOOKTYPE_SPELL = "spell"
local spellbookParent = {
    SpellBookFrame = {
        IsVisible = function()
            spellbookReads = spellbookReads + 1
            return parentShown and paneShown
        end,
        IsCategoryActive = function(_, category)
            assert(category == PlayerSpellsUtil.SpellBookCategories.Class)
            return activeClassCategory
        end,
    },
}
local legacySpellbook = { bookType = BOOKTYPE_SPELL, IsVisible = function() return legacyShown end }
PlayerSpellsFrame, SpellBookFrame = spellbookParent, legacySpellbook

command("stock-spellbook 5 spellbook-inactive")
assert(update and spellbookReads == 0)
tick(0.5)
command("cancel")
assert(not update and spellbookReads == 0)
command("stock-settings 5 spellbook-unrelated settings")
tick(5.1)
assert(spellbookReads == 0 and not FluxPerfProbeDB[25].spellbook)

command("stock-spellbook 5 embedded-book spellbookframes")
tick(0.25)
paneShown = true
tick(0.074)
parentShown = false
tick(0.045)
finishSpacedCapture()
record = assert(FluxPerfProbeDB[26])
local spellbook = assert(record.spellbook)
assert(spellbook.supported and spellbook.surface == "player-spells-pane")
assert(spellbook.startShown == false and spellbook.finishShown == false and spellbook.overflow == false)
assert(spellbook.currentShown == nil and record.panelPolicy == nil and not record.settings)
assert(#spellbook.events == 2 and spellbook.events[1].event == "shown" and spellbook.events[2].event == "hidden")
assert(spellbook.events[1].lastFrameIndex == 1 and spellbook.events[2].lastFrameIndex == 2)
assert(record.actionFrames.peak.ms == 74)

PlayerSpellsFrame, legacyShown = nil, false
command("stock-spellbook 5 classic-book spellbook")
legacyShown = true
tick(0.5)
legacyShown = false
tick(5)
record = assert(FluxPerfProbeDB[27])
spellbook = assert(record.spellbook)
assert(spellbook.supported and spellbook.surface == "spell-book-frame")
assert(spellbook.startShown == false and spellbook.finishShown == false and #spellbook.events == 2)
assert(not record.actionFrames and spellbook.events[1].lastFrameIndex == nil and spellbook.events[2].elapsed == record.elapsed)

for _, makeUnknown in ipairs({
    function() PlayerSpellsFrame = secret end,
    function() PlayerSpellsFrame = { SpellBookFrame = denied } end,
    function() PlayerSpellsFrame = {} end,
    function() PlayerSpellsFrame = { SpellBookFrame = { IsVisible = function() error("unreadable") end } } end,
    function() paneShown = secret end,
    function() paneShown = denied end,
    function() paneShown = "false" end,
    function() paneShown, activeClassCategory = true, false end,
    function() paneShown, activeClassCategory = true, denied end,
    function() PlayerSpellsFrame = nil end,
}) do
    PlayerSpellsFrame, parentShown, paneShown, activeClassCategory = spellbookParent, true, false, true
    command("stock-spellbook 5 invalid-spellbook spellbook")
    makeUnknown()
    tick(0.5)
    PlayerSpellsFrame, paneShown = spellbookParent, false
    tick(5)
    spellbook = assert(FluxPerfProbeDB[#FluxPerfProbeDB].spellbook)
    assert(spellbook.supported == false and spellbook.startShown == false and spellbook.finishShown == false)
    assert(#spellbook.events == 0 and not update and not onEvent and not next(registered))
end

PlayerSpellsFrame = nil
legacySpellbook.bookType = "pet"
command("stock-spellbook 5 pet-spellbook spellbook")
legacyShown = true
tick(0.5)
legacyShown = false
tick(5.1)
spellbook = assert(FluxPerfProbeDB[#FluxPerfProbeDB].spellbook)
assert(spellbook.supported == false and #spellbook.events == 0)

PlayerSpellsFrame, SpellBookFrame = nil, nil
command("stock-spellbook 5 cold-spellbook spellbook")
SpellBookFrame = legacySpellbook
tick(5.1)
spellbook = assert(FluxPerfProbeDB[#FluxPerfProbeDB].spellbook)
assert(spellbook.supported == false and spellbook.startShown == nil and spellbook.finishShown == false)
assert(not spellbook.surface and #spellbook.events == 0)

local backpackVisible, otherBackpackVisible, backpackReads = false, false, 0
local selectedBag = "Baganator_SingleViewBackpackViewFrameblizzard"
local otherBag = "Baganator_CategoryViewBackpackViewFrameblizzard"
local backpack = {
    IsShown = function() return true end,
    IsVisible = function() backpackReads = backpackReads + 1; return backpackVisible end,
}
local alternate = { IsVisible = function() return otherBackpackVisible end }
_G[selectedBag], _G[otherBag] = backpack, alternate
command("bags 5 missing-name bagsframes")
assert(not update)
command("bags 5 not-a-backpack bagsframes BankFrame")
assert(not update)
command("bags 5 skinned-region bagsframes " .. selectedBag .. "Bg")
assert(not update)
command("ordinary 5 no-bag-observer")
tick(5.1)
assert(backpackReads == 0 and not FluxPerfProbeDB[#FluxPerfProbeDB].bags)

for _, name in ipairs({ selectedBag, otherBag, "ContainerFrameCombinedBags", "FluxCombinedBags" }) do
    _G[selectedBag], _G[otherBag] = nil, nil
    _G[name] = backpack
    command("bags 5 backpack-visit bagsframes " .. name)
    tick(0.25)
    backpackVisible = true
    tick(0.074)
    backpackVisible = false
    tick(0.045)
    finishSpacedCapture()
    record = assert(FluxPerfProbeDB[#FluxPerfProbeDB])
    local bags = assert(record.bags)
    assert(bags.supported and bags.surface == name and not bags.startShown and not bags.finishShown)
    assert(bags.currentShown == nil and record.panelPolicy == nil and record.panelFrame == nil
        and record.panelAlternates == nil and record.panelTarget == nil)
    assert(#bags.events == 2 and bags.events[1].event == "shown" and bags.events[2].event == "hidden")
    assert(bags.events[1].lastFrameIndex == 1 and bags.events[2].lastFrameIndex == 2)
    assert(record.actionFrames.peak.ms == 74)
    _G[name] = nil
end

for _, interrupt in ipairs({
    function() _G[selectedBag] = alternate end,
    function() _G[selectedBag] = nil end,
    function() _G[selectedBag] = denied end,
    function() backpackVisible = secret end,
    function() backpackVisible = denied end,
    function() backpackVisible = "hidden" end,
    function() backpackVisible, otherBackpackVisible = false, true end,
}) do
    _G[selectedBag], _G[otherBag] = backpack, alternate
    backpackVisible, otherBackpackVisible = false, false
    command("bags 5 changed-backpack bagsframes " .. selectedBag)
    tick(0.25)
    backpackVisible = true
    tick(0.02)
    interrupt()
    tick(0.02)
    _G[selectedBag] = backpack
    backpackVisible, otherBackpackVisible = false, false
    tick(5.1)
    local bags = assert(FluxPerfProbeDB[#FluxPerfProbeDB].bags)
    assert(not bags.supported and #bags.events == 1 and bags.events[1].event == "shown")
end
_G[selectedBag] = nil
command("bags 5 uninitialized-backpack bagsframes " .. selectedBag)
_G[selectedBag] = backpack
tick(5.1)
local bags = assert(FluxPerfProbeDB[#FluxPerfProbeDB].bags)
assert(not bags.supported and bags.startShown == nil and bags.finishShown == nil and #bags.events == 0)

local memoryBefore, unexpectedMemoryReads = memoryRefreshes, 0
local refreshMemory, getMemory, heapCount = UpdateAddOnMemoryUsage, GetAddOnMemoryUsage, collectgarbage
local function unexpectedMemoryRead()
    unexpectedMemoryReads = unexpectedMemoryReads + 1
    error("nomemory read in-game memory")
end
UpdateAddOnMemoryUsage, GetAddOnMemoryUsage, collectgarbage = unexpectedMemoryRead, unexpectedMemoryRead, unexpectedMemoryRead
command("bags 5 no-memory-bag bagsframes BankFrame nomemory")
assert(not update)
command("bags 5 no-memory-bag bagsframes " .. selectedBag .. " nomemory ")
tick(0.25)
backpackVisible = true
tick(0.074)
backpackVisible = false
tick(0.045)
finishSpacedCapture()
record = assert(FluxPerfProbeDB[#FluxPerfProbeDB])
assert(record.omitAddonMemory == true and record.runId == "no-memory-bag")
assert(record.bags.surface == selectedBag and #record.bags.events == 2 and record.actionFrames.peak.ms == 74)
for _, endpoint in ipairs({ record.start, record.finish }) do
    assert(endpoint.luaHeapBytes == nil and endpoint.addons.FluxPerfProbe.luaBytes == nil)
    assert(endpoint.addons.FluxPerfProbe.legacyCpuMs == 2.5 and endpoint.width == 1920 and endpoint.height == 1080)
    assert(endpoint.scriptProfile == "1" and endpoint.maxFPS == "120" and #endpoint.loadedAddons > 0)
end
assert(unexpectedMemoryReads == 0 and not update and not onEvent)

UpdateAddOnMemoryUsage, GetAddOnMemoryUsage, collectgarbage = refreshMemory, getMemory, heapCount
command("ordinary 5 nomemory")
tick(5.1)
record = assert(FluxPerfProbeDB[#FluxPerfProbeDB])
assert(record.runId == "nomemory" and record.omitAddonMemory == nil)
assert(record.start.addons.FluxPerfProbe.luaBytes == 4096 and memoryRefreshes == memoryBefore + 2)

local windowVisible, paperDollVisible, windowParentHidden = false, false, false
local character = {
    IsVisible = function()
        if windowParentHidden then return false end
        return windowVisible
    end,
    IsShown = function() return windowVisible end,
}
local paperDoll = { IsVisible = function() return paperDollVisible end, IsShown = function() return true end }
CharacterFrame, PaperDollFrame = character, paperDoll
character.activeSubframe = "ReputationFrame"
memoryBefore = memoryRefreshes
command("paper-doll 5 character-visit characterframes nomemory")
tick(0.25)
character.activeSubframe, windowVisible, paperDollVisible = "PaperDollFrame", true, true
tick(0.074)
windowVisible, paperDollVisible = false, false
finishSpacedCapture()
record = assert(FluxPerfProbeDB[#FluxPerfProbeDB])
local visit = assert(record.character)
assert(record.omitAddonMemory == true and memoryRefreshes == memoryBefore)
assert(visit.supported and visit.surface == "paper-doll-frame" and not visit.startShown and not visit.finishShown)
assert(#visit.events == 2 and visit.events[1].event == "shown" and visit.events[2].event == "hidden")
assert(record.actionFrames.peak.ms == 74 and record.panelTarget == nil and record.panelFrame == nil)

character.activeSubframe = nil
command("paper-doll 5 legacy-character characterframes")
tick(0.25)
windowVisible, paperDollVisible = true, true
tick(0.03)
windowVisible, paperDollVisible = false, false
finishSpacedCapture()
visit = assert(FluxPerfProbeDB[#FluxPerfProbeDB].character)
assert(visit.supported and #visit.events == 2)

for _, invalidate in ipairs({
    function() character.activeSubframe = "ReputationFrame" end,
    function() character.activeSubframe = secret end,
    function() character.activeSubframe = denied end,
    function() windowVisible = secret end,
    function() windowParentHidden = true end,
    function() paperDollVisible = false end,
    function() character.activeSubframe, paperDollVisible = nil, false end,
    function() paperDollVisible = denied end,
    function() CharacterFrame = { IsVisible = character.IsVisible, activeSubframe = "PaperDollFrame" } end,
    function() PaperDollFrame = { IsVisible = paperDoll.IsVisible } end,
    function() PaperDollFrame = secret end,
}) do
    CharacterFrame, PaperDollFrame = character, paperDoll
    windowVisible, paperDollVisible, windowParentHidden = false, false, false
    command("paper-doll 5 interrupted-visit characterframes")
    tick(0.25)
    character.activeSubframe, windowVisible, paperDollVisible = "PaperDollFrame", true, true
    tick(0.03)
    invalidate()
    tick(0.03)
    CharacterFrame, PaperDollFrame = character, paperDoll
    windowVisible, paperDollVisible = false, false
    finishSpacedCapture()
    visit = assert(FluxPerfProbeDB[#FluxPerfProbeDB].character)
    assert(not visit.supported and visit.startShown == false and visit.finishShown == false and #visit.events == 1)
end

CharacterFrame, PaperDollFrame = nil, nil
command("paper-doll 5 cold-character characterframes")
CharacterFrame, PaperDollFrame = character, paperDoll
finishSpacedCapture()
visit = assert(FluxPerfProbeDB[#FluxPerfProbeDB].character)
assert(not visit.supported and visit.surface == nil and #visit.events == 0)
print("standalone_perf_probe: memory, load state, resize timing, merchant, panel visibility and action frame traces passed")
