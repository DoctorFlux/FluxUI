-- Execute the whole native-bar suppression module, not a copied guard.
local f = assert(io.open(arg[1] or "Bars/Blizzard.lua", "rb")); local source = f:read("*a"):gsub("\r\n", "\n"); f:close()
local checks = 0
local function check(ok, message) assert(ok, message); checks = checks + 1 end
local function compile(code, name, environment)
    if setfenv then return setfenv(assert(loadstring(code, name)), environment) end
    return assert(load(code, name, "t", environment))
end
local function presentationHandler()
    local refs = {}
    return {
        SetFrameRef = function(_, key, frame) refs[key] = frame end,
        GetFrameRef = function(_, key) return refs[key] end,
        Execute = function(self, code) compile(code, "@stock-presentation", { self = self })() end,
    }
end
local function enablePresentation(env, flux)
    local createFrame = env.CreateFrame
    env.CreateFrame = function(kind, name, parent, template)
        if template == "SecureHandlerBaseTemplate" then return presentationHandler() end
        return createFrame(kind, name, parent, template)
    end
    flux.Restricted = { PagingWorks = function() return true end,
        ExecutePaging = function(header, code) header:Execute(code); return true end }
end
local function exercise(branch, code)
    local editing, writes = true, 0
    local timers, after, callbacks = {}, {}, {}
    local env = setmetatable({}, { __index = _G }); env._G = env
    env.FluxEditModeBusy = function() return editing end
    env.FluxAfterEditMode = function(fn, key) after[key or fn] = fn end
    local bar = { alpha = 1 }
    function bar:GetAlpha() return self.alpha end
    function bar:SetAlpha(value)
        check(not editing, "native bar mutation during Edit Mode")
        self.alpha = value
        writes = writes + 1
    end
    env.MainActionBar = bar
    env.EventRegistry = { RegisterCallback = function(_, key, fn) callbacks[key] = fn end }
    env.CreateFrame = function() return { RegisterEvent = function() end, SetScript = function() end } end
    local modern = branch == "live" or branch == "forever"
    local flux = { Bars = { NUM_NATIVE = 0, secureReady = true }, Client = { isRetail = modern, isPostDF = modern, isForever = branch == "forever" },
        Combat = { InLockdown = function() return false end }, Timer = { Defer = function(fn) timers[#timers + 1] = fn end } }
    enablePresentation(env, flux)
    compile(code or source, "@production-bars-edit-mode", env)("_FluxUI", { Flux = flux })
    local b = flux.Bars.Blizzard
    b.Prepare()
    for _ = 1, 4 do
        b.HideStockButtons(); b.KillLeftoverMouse(); b.HideUnusedBars(); b.QuietGrid(); b.QueueLeftoverMouse()
    end
    check(writes == 0 and #timers == 1, "startup and event bursts do not touch native bars during Edit Mode")
    local batch = timers; timers = {}; for _, fn in ipairs(batch) do fn() end
    local count = 0; for _ in pairs(after) do count = count + 1 end
    check(writes == 0 and count == 5, "each deferred entry coalesces without native mutations")
    check(callbacks["EditMode.Enter"] == nil, "v9/main policy retained: no native suppression sweep on Enter")
    if modern then check(callbacks["EditMode.Exit"] ~= nil, "modern exit reconciliation retained") end
    editing = false
    for _, fn in pairs(after) do fn() end
    check(writes > 0, "deferred suppression still runs after Edit Mode")
    if modern then
        bar.alpha = 1
        local before = writes
        for _ = 1, 4 do callbacks["EditMode.Exit"]() end
        check(#timers == 1, "native Edit Mode exit queues one stock presentation pass")
        timers[1]()
        check(writes == before + 1 and bar.alpha == 0, "Edit Mode exit reapplies changed opacity once")
    end
end
for _, branch in ipairs({ "live", "forever", "classic", "classic_era", "classic_anniversary" }) do exercise(branch) end
local mutant, n = source:gsub('if FluxEditModeBusy and FluxEditModeBusy%(%) then', 'if false then')
check(n == 5 and not pcall(exercise, "live", mutant), "negative control rejects native bar changes during Edit Mode")

local function exerciseSharedStock(client, restrictedAvailable, rejectsPresentation, rejectsRootMouse, onlyRootClicks)
    local env = setmetatable({}, { __index = _G }); env._G = env
    local timers = {}
    local combat, restricted, dispatchTainted = false, false, false
    local direct, secureMouse, collectorWrites, blocked, onHide = 0, 0, 0, 0, 0
    local applied = { attribute = 0, shown = 0, cooldown = 0 }
    local tainted = {}
    local secretTime = {}

    local function update(operation)
        if combat and dispatchTainted then
            blocked = blocked + 1
        else
            applied[operation] = applied[operation] + 1
        end
    end

    local function directWrite(frame)
        direct = direct + 1
        tainted[frame] = true
    end

    local function stockFrame(explicit)
        local frame = { mouse = true, clicks = true, motion = true, alpha = 1 }
        function frame:IsProtected() return true, explicit end
        function frame:IsMouseEnabled() return self.mouse end
        function frame:IsMouseClickEnabled() return self.clicks end
        function frame:IsMouseMotionEnabled() return self.motion end
        function frame:SetAlpha(alpha)
            self.alpha = alpha
            if not restricted then directWrite(self) end
        end
        function frame:GetAlpha() return self.alpha end
        function frame:EnableMouse(enabled)
            if self.rejectMouse and not enabled then return end
            self.mouse, self.clicks, self.motion = enabled, enabled, enabled
            if restricted and not enabled then secureMouse = secureMouse + 1 else directWrite(self) end
        end
        frame.EnableMouseClicks = directWrite
        frame.EnableMouseMotion = directWrite
        frame.SetPropagateMouseClicks = directWrite
        frame.SetPropagateMouseMotion = directWrite
        frame.SetHitRectInsets = directWrite
        frame.SetAttribute = function() update("attribute") end
        frame.SetShown = function() update("shown") end
        frame.cooldown = { SetCooldown = function(_, time)
            assert(time == secretTime, "native timer must carry the modeled secret")
            update("cooldown")
        end }
        return frame
    end

    local first, sixth = stockFrame(true), stockFrame(true)
    local firstContainer, sixthContainer = stockFrame(false), stockFrame(false)
    local gamepad = stockFrame(true)
    first.container, sixth.container = firstContainer, sixthContainer
    env.ActionButton1, env.ActionButton6 = first, sixth
    env.MainActionBarButtonContainer1, env.MainActionBarButtonContainer6 = firstContainer, sixthContainer
    local bar = stockFrame(false)
    bar.actionButtons = { first, sixth }
    bar.rejectMouse = rejectsRootMouse
    if onlyRootClicks then bar.mouse, bar.motion = false, false end
    env.MainActionBar = bar
    local function chrome()
        local frame = stockFrame(false)
        frame.shown = true
        function frame:Hide()
            self.shown = false
            onHide = onHide + 1
            directWrite(bar)
        end
        frame.SetIgnoreParentAlpha = directWrite
        return frame
    end
    local pager, up, down = chrome(), chrome(), chrome()
    pager.UpButton, pager.DownButton = up, down
    pager.GetNumChildren = function() return 2 end
    pager.GetChildren = function() return up, down end
    local caps, left, right = chrome(), chrome(), chrome()
    caps.LeftEndCap, caps.RightEndCap = left, right
    bar.ActionBarPageNumber, bar.EndCaps, bar.Selection = pager, caps, chrome()
    left.Selection, right.Selection = chrome(), chrome()

    -- Mirror the pinned native dispatch shape for slot, visibility and cooldown
    -- updates. The tracker models ownership boundaries for this fixture.
    local function onEvent(button, event, slot)
        if event == "ACTIONBAR_SLOT_CHANGED" and button == sixth and slot == 6 then
            button:SetAttribute("pressAndHoldAction", true)
            for _, visible in ipairs(bar.actionButtons) do
                visible:SetShown(true)
                visible.container:SetShown(true)
            end
        elseif event == "ACTIONBAR_UPDATE_COOLDOWN" or event == "SPELL_UPDATE_COOLDOWN" then
            button.cooldown:SetCooldown(secretTime, 10, 1)
        end
    end
    first.OnEvent, sixth.OnEvent, gamepad.OnEvent = onEvent, onEvent, onEvent
    local frames = { first, sixth, gamepad }
    local collector = { frames = frames }
    function collector:RegisterEvent() collectorWrites = collectorWrites + 1 end
    collector.UnregisterEvent = collector.RegisterEvent
    function collector:OnEvent(event, ...)
        dispatchTainted = false
        for _, button in ipairs(self.frames) do
            dispatchTainted = dispatchTainted or tainted[bar] or tainted[button] or tainted[button.container]
            button:OnEvent(event, ...)
        end
        dispatchTainted = false
    end
    env.ActionBarButtonEventsFrame = collector

    env.CreateFrame = function(_, _, _, template)
        if template ~= "SecureHandlerBaseTemplate" then
            return { RegisterEvent = function() end, SetScript = function() end }
        end
        assert(restrictedAvailable and not combat, "secure setup ran with no available restricted engine")
        return presentationHandler()
    end
    local flux = {
        Bars = { NUM_NATIVE = 12, secureReady = false },
        Client = client,
        Combat = { InLockdown = function() return combat end },
        Timer = { Defer = function(fn) timers[#timers + 1] = fn end },
        Restricted = {
            PagingWorks = function() return restrictedAvailable end,
            ExecutePaging = function(header, code)
                assert(not combat, "secure execution ran during lockdown")
                if rejectsPresentation then return false end
                restricted = true
                local ok, err = pcall(header.Execute, header, code)
                restricted = false
                assert(ok, err)
                return true
            end,
        },
    }
    compile(source, "@production-shared-stock", env)("_FluxUI", { Flux = flux })
    local b = flux.Bars.Blizzard
    local function flush()
        local batch = timers; timers = {}
        for _, run in ipairs(batch) do run() end
    end
    b.Prepare(); b.QuietGrid(); flush()
    check(bar.alpha == 1 and direct == 0 and secureMouse == 0, "native fallback persists until Flux bars are ready")

    flux.Bars.secureReady = true
    b.Prepare(); flush()
    b.HideStockButtons(); b.KillLeftoverMouse(); b.Reassert(); b.QuietGrid()
    local initialMouseWrites = secureMouse
    combat = true
    sixth.mouse, sixth.clicks, sixth.motion = true, true, true
    b.QuietGrid(); b.QueueLeftoverMouse(); flush()
    local deferredMouse = sixth.mouse and secureMouse == initialMouseWrites
    collector:OnEvent("ACTIONBAR_SLOT_CHANGED", 6)
    collector:OnEvent("ACTIONBAR_UPDATE_COOLDOWN")
    gamepad:OnEvent("SPELL_UPDATE_COOLDOWN")

    check(blocked == 0 and applied.attribute == 1 and applied.shown == 4 and applied.cooldown == 4,
        "shared stock slot and cooldown events retain native protected writes")
    local muted = restrictedAvailable and not rejectsPresentation
    local mutedRoot = muted and not rejectsRootMouse
    local expectedMouseWrites = (muted and 13 or 0) + (mutedRoot and 1 or 0)
    check(initialMouseWrites == expectedMouseWrites, "only stock frames requiring mouse suppression are written")
    check(deferredMouse, "stock input changes still wait for combat exit")
    check(direct == 0 and onHide == 0 and first.alpha == 1 and sixthContainer.alpha == 1,
        "action buttons and containers inherit bar suppression without addon-context writes")
    check(bar.alpha == (mutedRoot and 0 or 1) and bar.clicks == not mutedRoot and bar.motion == not mutedRoot,
        "the native bar remains visible if its mouse suppression is denied")
    for _, selection in ipairs({ bar.Selection, left.Selection, right.Selection }) do
        check(selection.shown and selection.alpha == (muted and 0 or 1) and selection.mouse == not muted,
            "independent Edit Mode selections are muted while their native visibility stays intact")
    end
    for _, child in ipairs({ pager, up, down, caps, left, right }) do
        check(child.shown and child.alpha == 1 and child.mouse == not muted,
            "stock pager and end caps inherit alpha and retain native visibility")
    end
    check(collectorWrites == 0 and env.ActionBarButtonEventsFrame == collector and collector.frames == frames
        and frames[1] == first and frames[2] == sixth and frames[3] == gamepad
        and first.OnEvent == onEvent and sixth.OnEvent == onEvent and gamepad.OnEvent == onEvent and gamepad.mouse,
        "shared collector registration, identities and gamepad input stay native")
    combat = false
    b.Reassert()
    check(secureMouse == expectedMouseWrites + (muted and 1 or 0), "only the stock frame re-enabled during combat needs another mouse write")
    check(first.mouse == not muted and sixth.mouse == not muted
        and firstContainer.mouse == not muted and sixthContainer.mouse == not muted,
        "restricted mouse suppression covers the stock buttons and their containers")
end

for _, client in ipairs({
    { isForever = true },
    { isRetail = true, isPostDF = true },
}) do
    exerciseSharedStock(client, true)
    exerciseSharedStock(client, false)
    exerciseSharedStock(client, true, true)
    exerciseSharedStock(client, true, false, true)
    exerciseSharedStock(client, true, false, false, true)
end

local function exercisePetTransition(client, petName, restrictedAvailable)
    local env = setmetatable({}, { __index = _G }); env._G = env
    local locked, restricted, writes = false, false, 0
    local directAlpha, secureAlpha = {}, {}
    local timers, deferred = {}, {}
    local events = { UNIT_PET = true, PET_BAR_UPDATE = true, PET_UI_UPDATE = true, UPDATE_VEHICLE_ACTIONBAR = true,
        PET_BAR_UPDATE_USABLE = true, PLAYER_TARGET_CHANGED = true, PET_BAR_SHOWGRID = true, PET_BAR_HIDEGRID = true }
    local function stock(events)
        local frame = { alpha = 1, mouse = true }
        function frame:SetAlpha(alpha)
            self.alpha = alpha
            writes = writes + 1
            local recorded = restricted and secureAlpha or directAlpha
            recorded[self] = (recorded[self] or 0) + 1
        end
        function frame:GetAlpha() return self.alpha end
        function frame:IsProtected() return true, false end
        function frame:IsMouseEnabled() return self.mouse end
        frame.IsMouseClickEnabled = frame.IsMouseEnabled
        frame.IsMouseMotionEnabled = frame.IsMouseEnabled
        function frame:EnableMouse(enabled)
            assert(restricted, "the stock bar's input changes only through restricted widget methods")
            self.mouse = enabled
            writes = writes + 1
        end
        function frame:IsEventRegistered(event) return events[event] end
        function frame:UnregisterEvent(event) events[event] = nil; writes = writes + 1 end
        return frame
    end
    local pet, main, multi, parent = stock(events), stock({}), stock({}), stock({})
    pet.showGridEventName, pet.hideGridEventName = "PET_BAR_SHOWGRID", "PET_BAR_HIDEGRID"
    env[petName], env.MainActionBar, env.MultiBarLeft, env.ActionBarParent = pet, main, multi, parent
    env.CreateFrame = function(_, _, _, template)
        assert(template == "SecureHandlerBaseTemplate" and restrictedAvailable and not locked,
            "native bar suppression requires an available out-of-combat restricted executor")
        local refs = {}
        return {
            Hide = function() end,
            SetFrameRef = function(_, key, frame) refs[key] = frame end,
            GetFrameRef = function(_, key) return refs[key] end,
            Execute = function(header, body)
                assert(not locked, "a native bar mutation entered the restricted executor in combat")
                restricted = true
                local ok, err = pcall(compile(body, "@native-bar-reference", { self = header }))
                restricted = false
                assert(ok, err)
                return true
            end,
        }
    end
    local flux = {
        Bars = { NUM_NATIVE = 0, secureReady = true, Pet = { secureReady = false } }, Client = client,
        Combat = { InLockdown = function() return locked end, Defer = function(key, run) deferred[key] = run end },
        Timer = { Defer = function(run) timers[#timers + 1] = run end },
        Restricted = {
            PagingWorks = function() return restrictedAvailable end,
            ExecutePaging = function(header, code) return header:Execute(code) end,
        },
    }
    compile(source, "@production-pet-transition", env)("_FluxUI", { Flux = flux })
    local b = flux.Bars.Blizzard
    b.HideUnusedBars()
    check(pet.alpha == 1 and parent.alpha == 1 and pet.mouse and parent.mouse and events.UNIT_PET,
        "retain the native pet and its parent until the Flux replacement is ready")
    flux.Bars.Pet.secureReady = true
    b.HideUnusedBars()
    local modern = not not (client.isRetail and client.isPostDF)
    local canMute = not modern or restrictedAvailable
    for _, bar in ipairs({ main, pet, multi, parent }) do
        check(bar.alpha == (canMute and 0 or 1), "ready Flux bars mute each stock bar on supported presentation routes")
        check(bar.mouse == not (restrictedAvailable and modern), "a replaced modern bar with zero alpha does not intercept mouse input")
        if restrictedAvailable and modern then
            check(secureAlpha[bar] and not directAlpha[bar], "modern native bars are muted through restricted widget methods")
        elseif modern then
            check(not secureAlpha[bar] and not directAlpha[bar], "an unavailable modern executor leaves the native stock bar alone")
        else
            check(directAlpha[bar], "legacy client keeps its stock bar opacity path")
        end
    end
    for _, event in ipairs({ "UNIT_PET", "PET_BAR_UPDATE", "PET_UI_UPDATE", "UPDATE_VEHICLE_ACTIONBAR",
        "PLAYER_TARGET_CHANGED", "PET_BAR_UPDATE_USABLE", "PET_BAR_SHOWGRID", "PET_BAR_HIDEGRID" }) do
        check((events[event] == true) == modern, event .. " retains its client-specific stock pet ownership")
    end
    locked = true
    local previous = writes
    -- Model a native opacity change and an event that a legacy bar re-registered.
    main.alpha, pet.alpha, pet.mouse = 1, 1, true
    events.PET_BAR_SHOWGRID = true
    for _ = 1, 3 do
        b.QueueLeftoverMouse(); b.KillLeftoverMouse(); b.HideUnusedBars(); b.HideStockButtons(); b.QuietGrid()
    end
    check(#timers == 1, "the controller event burst queues one leftover tick")
    timers[1]()
    check(writes == previous and events.PET_BAR_SHOWGRID and main.alpha == 1 and pet.alpha == 1 and pet.mouse,
        "stock bar cleanup must leave native frame state alone during a combat pet transition")
    local key, run = next(deferred)
    check(key == "bars.leftover" and not next(deferred, key), "the combat burst coalesces into one regen job")
    locked = false
    run()
    check((writes > previous) == canMute and main.alpha == (canMute and 0 or 1) and pet.alpha == main.alpha,
        "regen restores the stock keyboard bar opacity")
    check(pet.mouse == not (restrictedAvailable and modern), "regen restores the client's stock pet mouse policy")
    check((events.UNIT_PET == true) == modern and (events.PET_BAR_UPDATE == true) == modern
        and (events.PET_BAR_SHOWGRID == true) == modern,
        "regen resumes the client's existing pet event and grid policy")
end

for _, available in ipairs({ true, false }) do
    exercisePetTransition({ isRetail = true, isPostDF = true, isForever = true }, "PetActionBar", available)
    exercisePetTransition({ isRetail = true, isPostDF = true, isCamelot = true }, "PetActionBarFrame", available)
    exercisePetTransition({ isRetail = true, isPostDF = true }, "PetActionBar", available)
end
exercisePetTransition({ isAnyClassic = true, isClassic = true }, "PetActionBar")
exercisePetTransition({ isAnyClassic = true, isEra = true }, "PetActionBar")
exercisePetTransition({ isAnyClassic = true, isAnniversary = true }, "PetActionBar")

local function exerciseStockCastSuppression(client, entryPoint, barName)
    local castHides, flashHides, buttonAlpha, barAlpha = 0, 0, 1, 1
    local button = {
        SpellCastAnimFrame = { Hide = function() castHides = castHides + 1 end },
        CooldownFlash = { Hide = function() flashHides = flashHides + 1 end },
        SetAlpha = function(_, value) buttonAlpha = value end,
    }
    local env = setmetatable({}, { __index = _G }); env._G = env
    env[barName] = { actionButtons = { button }, SetAlpha = function(_, value) barAlpha = value end }
    if barName == "MainActionBar" then env.ActionButton1 = button end
    local flux = { Bars = { NUM_NATIVE = 1, secureReady = true }, Client = client }
    enablePresentation(env, flux)

    compile(source, "@production-stock-cast-suppression", env)("_FluxUI", { Flux = flux })
    flux.Bars.Blizzard[entryPoint]()

    check(castHides == 0, barName .. " leaves native cast animation completion to the modern client")
    check(barAlpha == 0 and buttonAlpha == 1 and flashHides == 0,
        barName .. " inherits modern stock bar suppression with its native effects intact")
end

for _, client in ipairs({
    { isRetail = true, isPostDF = true, isForever = true },
    { isRetail = true, isPostDF = true, isCamelot = true },
    { isRetail = true, isPostDF = true },
}) do
    exerciseStockCastSuppression(client, "HideStockButtons", "MainActionBar")
    exerciseStockCastSuppression(client, "KillLeftoverMouse", "MainActionBar")
    exerciseStockCastSuppression(client, "KillLeftoverMouse", "MultiBarLeft")
end

print("Bars Edit Mode: " .. checks .. " checks; five client models; negative control passed")
