local addonName = ...
local frame = CreateFrame("Frame")
local active
local addonNames = { "_FluxUI", "FluxLogistics", addonName }
local metrics = {
    "RecentAverageTime", "SessionAverageTime", "PeakTime", "CountTimeOver1Ms",
    "CountTimeOver5Ms", "CountTimeOver10Ms", "CountTimeOver50Ms",
    "CountTimeOver100Ms", "CountTimeOver500Ms", "CountTimeOver1000Ms",
}
local resizeEvents = { "DISPLAY_SIZE_CHANGED", "UI_SCALE_CHANGED" }
local merchantEvents = { "MERCHANT_SHOW", "MERCHANT_CLOSED" }
local actionEventLimit = 128
local actionSlowFrameMs = 33
local actionSlowFrameLimit = 128
local borderCounters = { "passes", "geometryReads", "solves", "fullInvalidations", "panelAlignments", "unchanged" }
local borderPhases = { "preflight", "align", "geometry", "solve", "plan", "commit", "other" }

local function Read(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, value, second = pcall(fn, ...)
    if ok and not (issecretvalue and issecretvalue(value)) then
        if issecretvalue and issecretvalue(second) then return value end
        return value, second
    end
end

local function Loaded(fn, name)
    local loadedOrLoading, loaded = Read(fn, name)
    if type(loaded) == "boolean" then return loaded end
    if type(loadedOrLoading) == "boolean" then return loadedOrLoading end
end

local function CallNumber(fn, ...)
    local value = Read(fn, ...)
    if type(value) == "number" then return value end
end

local function MetricSet(fn, name)
    local values = {}
    local enum = Enum and Enum.AddOnProfilerMetric
    for _, key in ipairs(metrics) do
        local metric = enum and enum[key]
        if metric then
            if name then
                values[key] = CallNumber(fn, name, metric)
            else
                values[key] = CallNumber(fn, metric)
            end
        end
    end
    return values
end

local function ReadSnapshot(endpoint, omitAddonMemory)
    local api = C_AddOns or _G
    local isLoaded = api.IsAddOnLoaded or IsAddOnLoaded
    local profiler = C_AddOnProfiler or {}
    local enabled = Read(profiler.IsEnabled)
    local legacyProfile = Read(GetCVar, "scriptProfile")
    local out = { profilerEnabled = enabled, fps = CallNumber(GetFramerate), addons = {}, wallTime = time() }
    if enabled then
        out.application = MetricSet(profiler.GetApplicationMetric)
        out.allAddons = MetricSet(profiler.GetOverallMetric)
    end
    for _, name in ipairs(addonNames) do
        local loaded = Loaded(isLoaded, name)
        out.addons[name] = { loaded = loaded }
        if loaded and enabled then out.addons[name].metrics = MetricSet(profiler.GetAddOnMetric, name) end
    end
    if endpoint then
        local legacyCPUReady = legacyProfile == "1" and type(UpdateAddOnCPUUsage) == "function"
            and pcall(UpdateAddOnCPUUsage)
        local memoryReady = not omitAddonMemory and type(UpdateAddOnMemoryUsage) == "function"
            and pcall(UpdateAddOnMemoryUsage)
        for _, name in ipairs(addonNames) do
            local row = out.addons[name]
            if row.loaded and legacyCPUReady then row.legacyCpuMs = CallNumber(GetAddOnCPUUsage, name) end
            if row.loaded and memoryReady then
                local kb = CallNumber(GetAddOnMemoryUsage, name)
                if kb then row.luaBytes = kb * 1024 end
            end
        end
        if not omitAddonMemory then
            local size = CallNumber(collectgarbage, "count")
            if size then out.luaHeapBytes = size * 1024 end
        end
        local width, height
        if GetPhysicalScreenSize then width, height = GetPhysicalScreenSize() end
        out.width, out.height = width, height
        out.scriptProfile = legacyProfile
        out.maxFPS = Read(GetCVar, "maxFPS")
        out.maxFPSBk = Read(GetCVar, "maxFPSBk")
        out.useMaxFPS = Read(GetCVar, "useMaxFPS")
        out.useMaxFPSBk = Read(GetCVar, "useMaxFPSBk")
        out.loadedAddons = {}
        local getName = api.GetAddOnName or api.GetAddOnInfo or GetAddOnInfo
        for i = 1, CallNumber(api.GetNumAddOns or GetNumAddOns) or 0 do
            local name = Read(getName, i)
            if type(name) == "string" and Loaded(isLoaded, name) then
                out.loadedAddons[#out.loadedAddons + 1] = name
            end
        end
        table.sort(out.loadedAddons)
    end
    return out
end

local function PublicTable(value)
    return type(value) == "table" and not (issecretvalue and issecretvalue(value))
end

local function ReadJunctions(addonLoaded)
    if not addonLoaded then return end
    local border = FluxBorder
    local junctions = PublicTable(border) and border.Junctions
    if PublicTable(junctions) then return junctions end
end

local function ReadBorderCounters(addonLoaded)
    local junctions = ReadJunctions(addonLoaded)
    if not junctions or not PublicTable(junctions.stats) then return end
    local result = {}
    local version = junctions.version
    if type(version) == "string" and not (issecretvalue and issecretvalue(version)) then result.version = version end
    for _, key in ipairs(borderCounters) do
        local value = junctions.stats[key]
        if type(value) == "number" and not (issecretvalue and issecretvalue(value))
            and value >= 0 and value < math.huge and value % 1 == 0 then
            result[key] = value
        end
    end
    return result
end

local function StartResizeTiming(record)
    local junctions = ReadJunctions(record.start.addons._FluxUI.loaded)
    if not junctions then return end
    local start, take = junctions.StartResizeTiming, junctions.TakeResizeTiming
    if (issecretvalue and (issecretvalue(start) or issecretvalue(take)))
        or type(start) ~= "function" or type(take) ~= "function" then return end
    local wantPhases = record.resize.phaseRequested == true
    local ok, token, phases = pcall(start, junctions, record.seconds, wantPhases)
    if not ok or not PublicTable(token) then return end
    record.resizeSource = { owner = junctions, token = token, take = take }
    record.resize.borderTiming = { groups = 0, passes = 0, measured = 0, totalMs = 0, maxMs = 0, complete = true }
    if wantPhases and not (issecretvalue and issecretvalue(phases)) and phases == true then
        record.resize.phaseTiming = { groups = 0, ms = {} }
    end
end

local function TimingNumber(value)
    return type(value) == "number" and not (issecretvalue and issecretvalue(value))
        and value >= 0 and value < math.huge
end

local function ReadResizePhases(aggregate, part, measured, totalMs)
    if not aggregate or not PublicTable(part) or not PublicTable(part.ms) then return end
    local groups = part.groups
    if not TimingNumber(groups) or groups == 0 or groups % 1 ~= 0 or groups > measured then return end
    local values, sum = {}, 0
    for _, name in ipairs(borderPhases) do
        local ms = part.ms[name]
        if type(ms) == "nil" then ms = 0 end
        if not TimingNumber(ms) then return end
        values[name], sum = ms, sum + ms
    end
    local tolerance = groups * 0.000001
    if sum > totalMs + tolerance or groups == measured and totalMs - sum > tolerance then return end
    aggregate.groups = aggregate.groups + groups
    for name, ms in pairs(values) do aggregate.ms[name] = (aggregate.ms[name] or 0) + ms end
    return { groups = groups, ms = values }
end

local function ReadResizeTiming(record, stop)
    local source = record.resizeSource
    if not source then return end
    local ok, groups, passes, measured, totalMs, maxMs, covered, phases = pcall(source.take, source.owner, source.token, stop)
    if stop then record.resizeSource = nil end
    local aggregate = record.resize.borderTiming
    if not ok or not (TimingNumber(groups) and TimingNumber(passes) and TimingNumber(measured)
        and TimingNumber(totalMs) and TimingNumber(maxMs)) or (issecretvalue and issecretvalue(covered))
        or type(covered) ~= "boolean" or groups % 1 ~= 0 or passes % 1 ~= 0 or measured % 1 ~= 0
        or measured > groups or groups > passes or maxMs > totalMs then
        aggregate.complete = false
        if not stop then
            pcall(source.take, source.owner, source.token, true)
            record.resizeSource = nil
        end
        return
    end
    aggregate.complete = aggregate.complete and covered and measured == groups
    aggregate.groups, aggregate.passes = aggregate.groups + groups, aggregate.passes + passes
    aggregate.measured = aggregate.measured + measured
    aggregate.totalMs, aggregate.maxMs = aggregate.totalMs + totalMs, math.max(aggregate.maxMs, maxMs)
    local currentPhases = ReadResizePhases(record.resize.phaseTiming, phases, measured, totalMs)
    return groups, passes, measured, totalMs, maxMs, currentPhases
end

local boundaryLookback, boundaryLookahead, boundaryRingSize = 0.25, 0.75, 256

local function KeepBoundaryPeak(window, index, previous, now, ms)
    local peak = window.peak
    if not peak or ms > peak.ms or (ms == peak.ms and index < peak.index) then
        peak = peak or {}
        peak.index, peak.previousUpdateSeconds, peak.endSeconds, peak.ms = index, previous, now, ms
        window.peak = peak
    end
end

local function StartResizeBoundary(trace, ordinal, elapsed)
    if ordinal > 2 then
        trace.extraDisplayEvent = true
        return
    end
    local first = trace.windows[1]
    if not TimingNumber(elapsed) or (trace.lastUpdateSeconds and elapsed < trace.lastUpdateSeconds)
        or (first and elapsed <= first.eventSeconds) then
        trace.invalidTiming = true
        return
    end
    local lower = elapsed - boundaryLookback
    local window = {
        eventSeconds = elapsed,
        beforeCovered = trace.firstUpdateSeconds ~= nil and trace.firstUpdateSeconds <= lower
            and (not trace.evictedEndSeconds or trace.evictedEndSeconds < lower),
        afterCovered = false,
    }
    trace.windows[ordinal] = window
    for _, row in ipairs(trace.recent) do
        if row.endSeconds >= lower then
            KeepBoundaryPeak(window, row.index, row.previousUpdateSeconds, row.endSeconds, row.ms)
        end
    end
    if ordinal == 2 then trace.recent = nil end
end

local function RecordResizeBoundaryFrame(trace, index, now, ms)
    local previous = trace.lastUpdateSeconds
    if not TimingNumber(now) or (previous and now < previous) or (ms and not TimingNumber(ms)) then
        trace.invalidTiming = true
        return
    end
    trace.lastUpdateSeconds = now
    trace.firstUpdateSeconds = trace.firstUpdateSeconds or now
    if not (ms and previous) then return end
    -- Observer-to-observer bracketing includes a long interval crossing the right edge.
    for _, window in pairs(trace.windows) do
        if not window.afterCovered then
            local lower, upper = window.eventSeconds - boundaryLookback, window.eventSeconds + boundaryLookahead
            if previous < upper and now >= lower then KeepBoundaryPeak(window, index, previous, now, ms) end
            if now >= upper then window.afterCovered = true end
        end
    end
    if trace.recent then
        local slot = (index - 1) % boundaryRingSize + 1
        local row = trace.recent[slot]
        if row then trace.evictedEndSeconds = row.endSeconds
        else
            row = {}
            trace.recent[slot] = row
        end
        row.index, row.previousUpdateSeconds, row.endSeconds, row.ms = index, previous, now, ms
    end
end

local function FinishResizeBoundaries(trace)
    local first, second = trace.windows[1], trace.windows[2]
    trace.complete = not not (trace.supported and not trace.invalidTiming and not trace.extraDisplayEvent
        and first and second and first.beforeCovered and first.afterCovered and first.peak
        and second.beforeCovered and second.afterCovered and second.peak)
    trace.recent, trace.evictedEndSeconds = nil, nil
end

local function CountResizeEvent(_, event)
    local resize = active and active.resize
    local row = resize and resize.events[event]
    if not row or not row.supported then return end
    local elapsed = GetTime() - active.started
    row.count = row.count + 1
    row.firstSeconds = row.firstSeconds or elapsed
    row.lastSeconds = elapsed
    if resize.boundaryFrames and event == "DISPLAY_SIZE_CHANGED" then
        StartResizeBoundary(resize.boundaryFrames, row.count, elapsed)
    end
    local peak = resize.peakFrame
    if peak then
        local eventWindow = peak.events[event]
        eventWindow.afterSeconds = eventWindow.afterSeconds or elapsed
    end
end

local function AppendActionEvent(record, action, event, elapsed)
    local events = action.events
    if #events >= actionEventLimit then
        action.overflow = true
        return
    end
    local row = { event = event, elapsed = elapsed or GetTime() - record.started }
    if record.actionFrames then row.lastFrameIndex = record.frames end
    events[#events + 1] = row
end

local function RecordMerchantEvent(_, event)
    local merchant = active and active.merchant
    if not merchant or not merchant.support[event] then return end
    AppendActionEvent(active, merchant, event)
end

local function QuerySettingsShown()
    local panel = SettingsPanel
    if (issecretvalue and issecretvalue(panel)) or (canaccessvalue and not canaccessvalue(panel)) or not panel then return end
    local shown = panel:IsShown()
    if not canaccessvalue or canaccessvalue(shown) then return shown end
end

local function CanReadObject(object)
    return not (issecretvalue and issecretvalue(object)) and (not canaccessvalue or canaccessvalue(object))
end

local function QuerySpellbookShown()
    local parent = PlayerSpellsFrame
    if not CanReadObject(parent) then return end
    local pane, surface
    if parent then
        pane, surface = parent.SpellBookFrame, "player-spells-pane"
    else
        pane, surface = SpellBookFrame, "spell-book-frame"
    end
    if not CanReadObject(pane) or not pane then return end
    local shown = pane:IsVisible()
    if not CanReadObject(shown) or type(shown) ~= "boolean" then return end
    if shown then
        local playerBook
        if parent then
            -- The same pane also hosts the general and pet spell lists.
            playerBook = pane:IsCategoryActive(PlayerSpellsUtil.SpellBookCategories.Class)
        else
            local bookType = pane.bookType
            playerBook = CanReadObject(bookType) and type(bookType) == "string" and bookType == BOOKTYPE_SPELL
        end
        if not CanReadObject(playerBook) or playerBook ~= true then return end
    end
    return shown, surface
end

local function QueryCharacterShown(initialParent, initialPane)
    local parent, pane = CharacterFrame, PaperDollFrame
    if not CanReadObject(parent) or not parent or parent ~= initialParent
        or not CanReadObject(pane) or not pane or pane ~= initialPane then return end

    local visible = parent:IsVisible()
    if not CanReadObject(visible) or type(visible) ~= "boolean" then return end
    if not visible then
        local shown = parent:IsShown()
        if CanReadObject(shown) and shown == false then return false, "paper-doll-frame" end
        return
    end

    -- Other Character window tabs must not look like the paper doll closed.
    local tab = parent.activeSubframe
    if issecretvalue and issecretvalue(tab) then return end
    if tab ~= nil and ((canaccessvalue and not canaccessvalue(tab)) or tab ~= "PaperDollFrame") then return end
    local shown = pane:IsVisible()
    if CanReadObject(shown) and shown == true then return true, "paper-doll-frame" end
end

local baganatorSkins = {
    blizzard = true, blizzard_black = true, dark = true, elvui = true,
    ellesmereui = true, gw2_ui = true, ndui = true,
}

local function IsBackpackSurface(name)
    if name == "ContainerFrameCombinedBags" or name == "FluxCombinedBags" then return true end
    local skin = name:match("^Baganator_SingleViewBackpackViewFrame([%w_]+)$")
        or name:match("^Baganator_CategoryViewBackpackViewFrame([%w_]+)$")
    return baganatorSkins[skin] == true
end

local function QueryBackpackShown(name, initialFrame)
    local pane = _G[name]
    if not CanReadObject(pane) or not pane or pane ~= initialFrame then return end
    local shown = pane:IsVisible()
    if CanReadObject(shown) and type(shown) == "boolean" then return shown, name end
end

local professionSurfaces = {
    ["modern-crafting"] = {owner = "ProfessionsFrame"},
    ["classic-tradeskill"] = {owner = "TradeSkillFrame", alternate = "CraftFrame"},
    ["classic-craft"] = {owner = "CraftFrame", alternate = "TradeSkillFrame"},
}

local function PinProfession(surface, interface)
    local spec = professionSurfaces[surface]
    local modern = interface == 16001 or interface == 120105 or interface == 120107
    local classic = interface == 50504 or interface == 20506 or interface == 11509
    if not spec or (surface == "modern-crafting" and not modern)
        or (surface ~= "modern-crafting" and not classic) then return end
    local owner = _G[spec.owner]
    if not CanReadObject(owner) or not owner then return end
    local pin = {spec = spec, owner = owner}
    if spec.alternate then
        local alternate = _G[spec.alternate]
        if not CanReadObject(alternate) then return end
        pin.alternate = alternate
    else
        local page = owner.CraftingPage
        if not CanReadObject(page) or not page then return end
        local list = page.RecipeList
        if not CanReadObject(list) or not list then return end
        pin.page, pin.list = page, list
    end
    return pin
end

local function QueryProfessionShown(surface, pin)
    local owner = _G[pin.spec.owner]
    if not CanReadObject(owner) or owner ~= pin.owner then return end
    if pin.spec.alternate then
        local alternate = _G[pin.spec.alternate]
        if not CanReadObject(alternate) or alternate ~= pin.alternate then return end
        if alternate then
            local shown, visible = alternate:IsShown(), alternate:IsVisible()
            if not CanReadObject(shown) or shown ~= false or not CanReadObject(visible) or visible ~= false then return end
        end
    else
        local page = owner.CraftingPage
        if not CanReadObject(page) or page ~= pin.page then return end
        local list = page.RecipeList
        if not CanReadObject(list) or list ~= pin.list then return end
    end
    local visible = owner:IsVisible()
    if not CanReadObject(visible) or type(visible) ~= "boolean" then return end
    if not visible then
        local shown = owner:IsShown()
        if CanReadObject(shown) and shown == false then return false, surface end
        return
    end
    if pin.page then
        local pageVisible, listVisible = pin.page:IsVisible(), pin.list:IsVisible()
        if not CanReadObject(pageVisible) or pageVisible ~= true
            or not CanReadObject(listVisible) or listVisible ~= true then return end
    end
    return true, surface
end

local panelQueries = {
    settings = QuerySettingsShown, spellbook = QuerySpellbookShown,
    bags = QueryBackpackShown, character = QueryCharacterShown,
    profession = QueryProfessionShown,
}

local function AlternateBackpackSurfaces(name)
    if name == "ContainerFrameCombinedBags" then return { "FluxCombinedBags" } end
    if name == "FluxCombinedBags" then return { "ContainerFrameCombinedBags" } end
    local names = {}
    for skin in pairs(baganatorSkins) do
        local single = "Baganator_SingleViewBackpackViewFrame" .. skin
        local category = "Baganator_CategoryViewBackpackViewFrame" .. skin
        if single ~= name then names[#names + 1] = single end
        if category ~= name then names[#names + 1] = category end
    end
    return names
end

local function ReadPanelShown(record, endpoint)
    local shown, surface = Read(panelQueries[record.panelPolicy], record.panelTarget, record.panelFrame)
    if type(shown) ~= "boolean" then return end
    if record.panelAlternates and (endpoint or shown ~= record.bags.currentShown) then
        -- A view switch can leave the old global allocated and hide it.
        for _, name in ipairs(record.panelAlternates) do
            local pane = _G[name]
            if not CanReadObject(pane) then return end
            if pane and Read(QueryBackpackShown, name, pane) ~= false then return end
        end
    end
    return shown, surface
end

local function RecordPanelVisibility(record, elapsed, endpoint)
    local panel = record[record.panelPolicy]
    local shown, surface = ReadPanelShown(record, endpoint)
    if shown == nil or panel.surface ~= surface then
        panel.supported = false
    elseif panel.supported and shown ~= panel.currentShown then
        panel.currentShown = shown
        AppendActionEvent(record, panel, shown and "shown" or "hidden", elapsed)
    end
    return shown
end

local function StopCapture()
    local record = active
    active = nil
    frame:SetScript("OnUpdate", nil)
    if record.resize then
        ReadResizeTiming(record, true)
        frame:SetScript("OnEvent", nil)
        for event, row in pairs(record.resize.events) do
            if row.supported then frame:UnregisterEvent(event) end
        end
    elseif record.merchant then
        frame:SetScript("OnEvent", nil)
        for event, supported in pairs(record.merchant.support) do
            if supported then frame:UnregisterEvent(event) end
        end
    end
end

local function Finish()
    local record = active
    if record.runId then record.finishWallTime = time() end
    StopCapture()
    record.elapsed = GetTime() - record.started
    if record.panelPolicy then
        local panel = record[record.panelPolicy]
        panel.finishShown = RecordPanelVisibility(record, record.elapsed, true)
        panel.currentShown = nil
        record.panelPolicy, record.panelTarget, record.panelFrame = nil, nil, nil
        record.panelAlternates = nil
    end
    if record.actionFrames then record.actionFrames.previousUpdateSeconds = nil end
    record.finish = ReadSnapshot(true, record.omitAddonMemory)
    if record.resize then
        local resize = record.resize
        if resize.boundaryFrames then FinishResizeBoundaries(resize.boundaryFrames) end
        resize.borderFinish = ReadBorderCounters(record.finish.addons._FluxUI.loaded)
        local timing, first, last = resize.borderTiming, resize.borderStart, resize.borderFinish
        if timing then
            timing.complete = timing.complete and first ~= nil and last ~= nil
                and first.passes ~= nil and last.passes ~= nil and last.passes - first.passes == timing.passes
            if resize.phaseTiming then
                resize.phaseTiming.complete = timing.complete and resize.phaseTiming.groups == timing.measured
            end
        end
    end
    if type(FluxPerfProbeDB) ~= "table" then FluxPerfProbeDB = {} end
    if #FluxPerfProbeDB >= 40 then table.remove(FluxPerfProbeDB, 1) end
    FluxPerfProbeDB[#FluxPerfProbeDB + 1] = record
    print("Flux Performance Probe saved " .. record.scenario .. " (" .. record.frames .. " frames).")
end

local function RecordResizePeak(record, now, groups, passes, measured, totalMs, maxMs, phases)
    local resize = record.resize
    local peak = resize.peakFrame
    if not peak then
        peak = { events = {} }
        resize.peakFrame = peak
        for _, event in ipairs(resizeEvents) do peak.events[event] = {} end
    end
    peak.index, peak.endSeconds = record.frames, now
    peak.phaseTiming = phases
    for _, event in ipairs(resizeEvents) do
        local source, target = resize.events[event], peak.events[event]
        target.beforeCount, target.beforeSeconds, target.afterSeconds = source.count, source.lastSeconds, nil
    end
    if groups then
        local timing = peak.borderTiming or {}
        timing.groups, timing.passes, timing.measured = groups, passes, measured
        timing.totalMs, timing.maxMs = totalMs, maxMs
        peak.borderTiming = timing
    else
        peak.borderTiming = nil
    end
end

local function RecordActionFrame(trace, index, now, ms, peak)
    local previous = trace.previousUpdateSeconds
    trace.previousUpdateSeconds = now
    if not previous then
        trace.firstUpdateSeconds = now
        return
    end
    local slow = ms >= actionSlowFrameMs
    if slow and #trace.slow >= actionSlowFrameLimit then
        trace.overflow = true
        slow = false
    end
    if not (slow or peak) then return end
    if slow then
        trace.slow[#trace.slow + 1] = { index = index, previousUpdateSeconds = previous, endSeconds = now, ms = ms }
    end
    if peak then
        local highest = trace.peak
        highest.index, highest.previousUpdateSeconds, highest.endSeconds, highest.ms = index, previous, now, ms
    end
end

local function Update(_, elapsed)
    local record = active
    local now = GetTime() - record.started
    local groups, passes, measured, totalMs, maxMs, phases
    if record.resizeSource then groups, passes, measured, totalMs, maxMs, phases = ReadResizeTiming(record) end
    local ms, peak
    -- The first OnUpdate can include work from the frame before the capture began.
    if record.firstFrame then
        record.firstFrame = false
    else
        ms = elapsed * 1000
        local bin = math.min(math.floor(ms), 1000)
        record.frameMs[bin] = (record.frameMs[bin] or 0) + 1
        record.frames = record.frames + 1
        peak = record.frames == 1 or ms > record.maxFrameMs
        if peak then
            record.maxFrameMs = ms
            if record.resize then RecordResizePeak(record, now, groups, passes, measured, totalMs, maxMs, phases) end
        end
    end
    if record.resize and record.resize.boundaryFrames then
        RecordResizeBoundaryFrame(record.resize.boundaryFrames, record.frames, now, ms)
    end
    if record.actionFrames then RecordActionFrame(record.actionFrames, record.frames, now, ms, peak) end
    if now >= record.seconds then
        Finish()
        return
    end
    if record.panelPolicy then RecordPanelVisibility(record, now) end
    if now >= record.nextSample then
        local sample = ReadSnapshot(false)
        sample.elapsed = now
        record.samples[#record.samples + 1] = sample
        record.nextSample = now + 1
    end
end

SLASH_FLUXPERFPROBE1 = "/fluxab"
SlashCmdList.FLUXPERFPROBE = function(message)
    if message == "cancel" and active then
        StopCapture()
        print("Flux Performance Probe canceled.")
        return
    end
    if active then
        print("Flux Performance Probe is running. Use /fluxab cancel to discard it.")
        return
    end
    local timingCommand = message:match("^(%s*[%w_.-]+%s+%d+%s+[%w_.-]+.-)%s+nomemory%s*$")
    local omitAddonMemory = timingCommand ~= nil
    message = timingCommand or message
    local boundaryCommand = message:match("^(%s*[%w_.-]+%s+%d+%s+[%w_.-]+%s+resize%a*)%s+boundaries%s*$")
    message = boundaryCommand or message
    local scenario, seconds, runId, panelTarget =
        message:match("^%s*([%w_.-]+)%s+(%d+)%s+([%w_.-]+)%s+professionframes%s+([%w-]+)%s*$")
    local mode
    if panelTarget and professionSurfaces[panelTarget] then
        mode = "professionframes"
    else
        scenario, seconds, runId, panelTarget =
            message:match("^%s*([%w_.-]+)%s+(%d+)%s+([%w_.-]+)%s+bagsframes%s+([%w_]+)%s*$")
        if panelTarget and IsBackpackSurface(panelTarget) then
            mode = "bagsframes"
        else
            scenario, seconds, runId, mode = message:match("^%s*([%w_.-]+)%s+(%d+)%s+([%w_.-]+)%s+(%a+)%s*$")
            panelTarget = nil
        end
    end
    local trackPhase = mode == "resizephases"
    local trackCost = trackPhase or mode == "resizecost"
    local trackResize = trackCost or mode == "resize"
    local trackActionFrames = mode == "merchantframes" or mode == "settingsframes"
        or mode == "spellbookframes" or mode == "characterframes" or mode == "professionframes"
        or (mode == "bagsframes" and panelTarget ~= nil)
    local trackMerchant = mode == "merchant" or mode == "merchantframes"
    local panelPolicy
    if mode == "settings" or mode == "settingsframes" then panelPolicy = "settings"
    elseif mode == "spellbook" or mode == "spellbookframes" then panelPolicy = "spellbook"
    elseif mode == "characterframes" then panelPolicy = "character"
    elseif mode == "bagsframes" and panelTarget then panelPolicy = "bags"
    elseif mode == "professionframes" then panelPolicy = "profession" end
    if not (trackResize or trackMerchant or panelPolicy) then
        scenario, seconds, runId = message:match("^%s*([%w_.-]+)%s+(%d+)%s+([%w_.-]+)%s*$")
    end
    if not scenario then
        scenario, seconds = message:match("^%s*([%w_.-]+)%s+(%d+)%s*$")
    end
    seconds = tonumber(seconds)
    if not scenario or #scenario > 80 or (runId and #runId > 80) or not seconds or seconds < 5 or seconds > 180 then
        print("Usage: /fluxab <scenario-label> <5 to 180 seconds> [run-id [resize|resizecost|resizephases|merchant|merchantframes|settings|settingsframes|spellbook|spellbookframes|characterframes]]")
        print("Backpack: /fluxab <scenario-label> <seconds> <run-id> bagsframes <backpack-frame-name>")
        print("Profession: /fluxab <scenario-label> <seconds> <run-id> professionframes <modern-crafting|classic-tradeskill|classic-craft>")
        print("Append boundaries to a named resize mode to sample the first two display events.")
        print("Append nomemory to a command with a run-id to skip the in-game memory readings.")
        return
    end
    local version, build, _, interface = GetBuildInfo()
    local professionPin
    if panelPolicy == "profession" then
        professionPin = Read(PinProfession, panelTarget, interface)
        if not professionPin or Read(QueryProfessionShown, panelTarget, professionPin) ~= false then
            print("Flux Performance Probe requires a warm, closed profession owner.")
            return
        end
    end
    active = {
        scenario = scenario, runId = runId, seconds = seconds, nextSample = 1, samples = {},
        version = version, build = build, interface = interface, project = WOW_PROJECT_ID,
        start = ReadSnapshot(true, omitAddonMemory), frameMs = {}, frames = 0, maxFrameMs = 0, firstFrame = true,
        omitAddonMemory = omitAddonMemory or nil,
    }
    if trackActionFrames then
        active.actionFrames = { version = 1, thresholdMs = actionSlowFrameMs, overflow = false, slow = {}, peak = {} }
    end
    if trackResize then
        active.resize = { events = {}, borderStart = ReadBorderCounters(active.start.addons._FluxUI.loaded) }
        for _, event in ipairs(resizeEvents) do
            local ok, registered = pcall(frame.RegisterEvent, frame, event)
            active.resize.events[event] = { supported = ok and registered ~= false, count = 0 }
        end
        if boundaryCommand then
            active.resize.boundaryFrames = {
                version = 1, beforeSeconds = boundaryLookback, afterSeconds = boundaryLookahead,
                supported = active.resize.events.DISPLAY_SIZE_CHANGED.supported, windows = {}, recent = {},
            }
        end
        if trackCost then
            active.resize.timingRequested = true
            if trackPhase then active.resize.phaseRequested = true end
            StartResizeTiming(active)
        end
    elseif trackMerchant then
        active.merchant = { support = {}, events = {}, overflow = false }
        for _, event in ipairs(merchantEvents) do
            local ok, registered = pcall(frame.RegisterEvent, frame, event)
            active.merchant.support[event] = ok and registered ~= false
        end
    end
    active.started = GetTime()
    if panelPolicy then
        active.panelPolicy = panelPolicy
        if panelPolicy == "profession" then
            active.panelTarget, active.panelFrame = panelTarget, professionPin
        elseif panelTarget then
            active.panelTarget = panelTarget
            active.panelFrame = _G[panelTarget]
            if not CanReadObject(active.panelFrame) then active.panelFrame = nil end
            active.panelAlternates = AlternateBackpackSurfaces(panelTarget)
        elseif panelPolicy == "character" then
            active.panelTarget = CharacterFrame
            active.panelFrame = PaperDollFrame
        end
        local shown, surface = ReadPanelShown(active, true)
        active[panelPolicy] = {
            supported = shown ~= nil, startShown = shown, currentShown = shown, surface = surface, events = {}, overflow = false,
        }
    end
    if runId then active.startWallTime = time() end
    if trackResize then frame:SetScript("OnEvent", CountResizeEvent)
    elseif trackMerchant then frame:SetScript("OnEvent", RecordMerchantEvent) end
    frame:SetScript("OnUpdate", Update)
    if trackCost and active.resize.borderTiming and (not trackPhase or active.resize.phaseTiming) then
        print("Flux Performance Probe border timing armed " .. scenario .. ".")
    end
    print("Flux Performance Probe recording " .. scenario .. ".")
end
