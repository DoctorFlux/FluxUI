-- Entire installed/source-pinned SecureTemplates.lua, including native OnClick,
-- unit conversion, phase gates and SECURE_ACTIONS macro/click/action handlers.
-- C frame lookup, registration and hardware delivery remain modeled. Capturing
-- C_Macro.RunMacroText proves the selected program, not actual native casting
-- or which conditional branch the native macro parser chooses.
-- Pass --retail-native with the Retail SecureTemplates.lua to also replay its
-- art-only button with Flux's production secure wrapper.
-- Pass --classic-native, --era-native, and --anniversary-native with their
-- SecureTemplates.lua paths to replay consumed modifier chords on each client.
local function read(path)
    local f = assert(io.open(path, "rb")); local s = f:read("*a"); f:close(); return s:gsub("\r\n", "\n")
end
local nativePath = "../__AddonsForRef/wow-ui-source-forever/Interface/AddOns/Blizzard_FrameXML/SecureTemplates.lua"
local retailSource = { client = { isRetail = true, isPostDF = true } }
local classics = {
    ["--classic-native"] = { name = "Classic progression", client = { isAnyClassic = true, isClassic = true, isMists = true } },
    ["--era-native"] = { name = "Classic Era", client = { isAnyClassic = true, isEra = true, isClassicEra = true } },
    ["--anniversary-native"] = { name = "Classic Anniversary", client = { isAnyClassic = true, isAnniversary = true, isTBC = true } },
}
local classicSources = {}
local mouseoverPath = "Core/Engine/MouseoverCast.lua"
local buttonClickPath = "Core/ButtonFX/Click.lua"
for i, flag in ipairs(arg or {}) do
    if flag == "--native" then nativePath = arg[i + 1] end
    if flag == "--retail-native" then retailSource.path = assert(arg[i + 1]) end
    if flag == "--mouseover" then mouseoverPath = arg[i + 1] end
    if flag == "--button-click" then buttonClickPath = arg[i + 1] end
    local client = classics[flag]
    if client then
        client.path = assert(arg[i + 1])
        client.source = read(client.path)
        classicSources[#classicSources + 1] = client
    end
end
local native = read(nativePath)
retailSource.source = retailSource.path and read(retailSource.path)
local shared = read("tests/shared_binding_modifiers.lua")
shared = shared:sub(1, assert(shared:find("-- Real host traversal matters", 1, true)) - 1)
shared = shared:gsub("return e, bars, state, compile, effective, applySecure", "return e, bars, state, compile, effective, applySecure, flux")
local boot = assert(load(shared .. "\nreturn fixture", "@shared bar owners", "t", _G))()
local checks = 0
local function check(ok, message) checks = checks + 1; assert(ok, message) end
local function held(mask)
    return { alt = mask % 2 == 1, ctrl = math.floor(mask / 2) % 2 == 1, shift = mask >= 4 }
end
local nativeBarKeys = { [9] = "R", [10] = "T", [11] = "F", [12] = "G" }
local function fixture(shape, selectedTarget, wrappedClient)
    local e, bars, state, _, _, applySecure, flux = boot()
    local methods = getmetatable(bars.hosts[1].main.widget).__index
    -- Model C Frame:GetAttribute's modified lookup. The eight prepared exact
    -- prefixes win before wildcard/bare fallback; actual Lua inheritance comes
    -- from the installed SecureTemplates.lua loaded below.
    function methods:GetAttribute(prefix, name, suffix)
        if not name then return self.attrs[prefix] end
        for _, key in ipairs({ prefix .. name .. suffix, "*" .. name .. suffix,
            prefix .. name .. "*", "*" .. name .. "*", prefix .. name, name .. suffix, name .. "*", name }) do
            if self.attrs[key] ~= nil then return self.attrs[key] end
        end
    end
    e.CopyTable = function(t) local copy = {}; for k, v in pairs(t) do copy[k] = v end; return copy end
    e.GetFrameMetatable = function() return { __index = methods } end
    e.C_PaperDollInfo = { GetInventorySlotInfo = function() return 16 end, IsRangedSlotShown = function() return false end }
    e.GetInventorySlotInfo = e.C_PaperDollInfo.GetInventorySlotInfo
    e.UnitExists = function(unit) return unit == "player" end
    e.UnitHasVehicleUI = function() return false end
    e.UnitCanAssist, e.UnitCanAttack = function() return false end, function() return false end
    e.IsModifiedClick = function() return false end
    e.GetModifiedClick = function() return "NONE" end
    e.SpellCanTargetItem, e.SpellCanTargetItemID = function() return false end, function() return false end
    e.GetCursorInfo = function() end
    e.securecallfunction = function(fn, ...) return fn(...) end
    e.securecall = function(fn, ...)
        if type(fn) == "string" then fn = e[fn] end
        return fn(...)
    end
    e.MacroFrame_SaveMacro = function() end
    e.forceinsecure = function() error("unexpected insecure action handler") end
    e.SpellFlyout = { Hide = function() end }
    e.Enum = { ForbiddenAspect = { ScriptedInput = 1 } }
    e.C_ActionBar = { GetActionBarPage = function() return 1 end }
    e.NUM_ACTIONBAR_BUTTONS = 12
    e.calls, e.phase = {}, {}
    e.C_Macro = { RunMacroText = function(body, button) e.calls[#e.calls + 1] = { kind = "macro", body = body, button = button } end }
    e.RunMacro = function(index) e.calls[#e.calls + 1] = { kind = "stored-macro", index = index } end
    e.UseAction = function(slot, unit, button) e.calls[#e.calls + 1] = { kind = "action", slot = slot, unit = unit, button = button } end
    assert(load(wrappedClient and wrappedClient.source or native,
        "@" .. (wrappedClient and wrappedClient.path or nativePath), "t", e))()
    methods.CalculateAction = e.SecureActionButtonMixin.CalculateAction
    function methods:IsForbidden() return false end
    function methods:HasAccessConstraints() return false end
    function methods:HasAnyForbiddenAspects() return false end
    function methods:WrapScript(widget, script, body, postBody)
        widget.wraps = widget.wraps or {}
        assert(not widget.wraps[script], "duplicate secure wrapper")
        widget.wraps[script] = { body = body, postBody = postBody, control = self }
    end
    function methods:UnwrapScript(widget, script) if widget.wraps then widget.wraps[script] = nil end end
    local function runWrapper(widget, script, button, down, isPost, message)
        local wrap = widget.wraps and widget.wraps[script]
        if not wrap or (isPost and not wrap.postBody) then return end
        local body = isPost and wrap.postBody or wrap.body
        -- Forever 71139 BuildRestrictedClosure rejects these before Lua load.
        assert(not body:find("function", 1, true) and not body:find("[{}]"),
            "native restricted compiler rejects " .. script .. " body")
        local context = setmetatable(
            { self = widget, control = wrap.control, button = button, down = down, message = message },
            { __index = wrap.control.restrictedEnv or e })
        local wasSecure = e.secure
        e.secure = true
        local result, postMessage = assert(load(body, "@" .. script, "t", context))()
        e.secure = wasSecure
        return result, postMessage
    end
    function methods:Click(button, down)
        local allowed = false
        for _, registration in ipairs(self.clicks or {}) do
            if registration == (down and "AnyDown" or "AnyUp") or registration == button .. (down and "Down" or "Up") then allowed = true end
        end
        if not allowed then return false end
        local physical = e.held
        -- The physical native trace showed an empty modifier prefix inside
        -- key dispatch although the secure main had already paged to Shift.
        -- Clear only the dispatch-time globals, after state/visual updates.
        if e.consumeModifiers then e.held = {} end
        e.phase[#e.phase + 1] = { frame = self:GetName(), button = button, down = down,
            prefix = e.SecureButton_GetModifierPrefix(self) }
        runWrapper(self, "PreClick", button)
        -- SecureHandlers.Wrapped_Click honors false and string returns before
        -- forwarding to the inherited SecureActionButtonTemplate OnClick.
        local remap, message = runWrapper(self, "OnClick", button, down)
        local ok, result = true, false
        if remap ~= false then
            local selectedButton = remap and tostring(remap) or button
            ok, result = pcall(e.SecureActionButton_OnClick, self, selectedButton, down)
            if message ~= nil then runWrapper(self, "OnClick", selectedButton, down, true, message) end
        end
        runWrapper(self, "PostClick", button)
        e.held = physical
        assert(ok, result)
        return result
    end
    local ns = { Flux = flux }
    if wrappedClient then
        flux.Client = wrappedClient.client
        bars.ForEachHost(function(host)
            local widget = host.widget
            widget._fluxBarRow = host.row
            state.Attach(state.HeaderFor(host.column, host.row), widget, host.column, host.row)
            widget:SetAttribute("flux-has-sec", 1)
            widget:SetAttribute("flux-has-tert", 1)
        end)
        e.cvars = {}
        e.GetCVarBool = function(cvar) return e.cvars[cvar] == true end
        function methods:Execute(body)
            self.restrictedEnv = self.restrictedEnv or setmetatable({ owner = self }, { __index = e })
            assert(load(body, "@secure Execute", "t", self.restrictedEnv))()
        end
        e.ReleaseAction = function(slot, unit, button)
            e.calls[#e.calls + 1] = { kind = "release", slot = slot, unit = unit, button = button }
        end
        assert(loadfile(buttonClickPath, "t", e))("_FluxUI", ns)
    end
    if selectedTarget then
        e.UnitClass = function() return "Mage", "MAGE" end
        e.nativeMouseover = true
        e.IsMouseoverCastSupported = function() return true end
        e.C_CVar = { GetCVar = function() return e.nativeMouseover and "1" or "0" end }
        e.GetCVarBool = function(cvar) return cvar == "enableMouseoverCast" and e.nativeMouseover end
        e.IsModifiedClick = function(mode) return e.modifiedClick == mode end
        e.hover, e.target = nil, "enemy"
        e.UnitExists = function(unit)
            return unit == "player" or unit == "focus" or (unit == "target" and e.target ~= nil)
                or (unit == "mouseover" and e.hover ~= nil)
        end
        e.UnitCanAttack = function(_, unit) return unit ~= "player" and unit ~= "focus" end
        e.UnitIsFriend = function(_, unit) return unit == "mouseover" and e.hover == "friendly" end
        e.C_ActionBar.IsHelpfulAction = function() return false end
        e.C_ActionBar.IsHarmfulAction = function() return true end
        e.SpellIsTargeting = function() return e.reticle end
        e.SpellStopTargeting = function() e.reticle = false end
        e.SecureCmdOptionParse = function(condition)
            if condition == "[@mouseover,harm,nodead] 1" then return e.hover == "enemy" and "1" end
            if condition == "[@target,harm,nodead] 1" then return e.target == "enemy" and "1" end
        end
        e.GetActionInfo = function(slot)
            if slot == 1 then return "spell", 8417 end
            if slot == 61 then return "spell", 5143 end
            if nativeBarKeys[slot] or nativeBarKeys[slot - 60] then return "spell", 118 end
            return "spell", 133
        end
        flux.Spell = { GetName = function(id) return (id == 5143 or id == 8417) and "Arcane Missiles" or "Fireball" end }
        ns.FluxBindingSpellLibrary = { GetSpellbookSpells = function() return { { spellID = 8417 }, { spellID = 133 } } end }
        function methods:RunAttribute(attribute)
            local context = setmetatable({ self = self }, { __index = e })
            return assert(load(self:GetAttribute(attribute), "@" .. attribute, "t", context))()
        end
        flux.Cap = { hasRestrictedClosures = false }
        flux.Restricted.UnwrapScript = function() return false end
        assert(loadfile(mouseoverPath, "t", e))("_FluxUI", ns)
        for column in pairs(nativeBarKeys) do
            if not bars.hosts[column] then
                bars.hosts[column] = {}
                for _, row in ipairs({ "main", "sec", "tert" }) do
                    local widget = e.CreateFrame("Button", "FluxActionStrip" .. row .. column)
                    bars.hosts[column][row] = { widget = widget, column = column, row = row,
                        bindingCommand = "ACTIONBUTTON" .. column }
                end
            end
        end
        bars.ForEachHost(function(host)
            local widget = host.widget
            state.Attach(state.HeaderFor(host.column, host.row), widget, host.column, host.row)
            widget:SetAttribute("flux-has-sec", 1)
            widget:SetAttribute("flux-has-tert", 1)
        end)
        function bars.Hosts.LiveSlot(host) return host.slot end
        local previousBinding = e.GetBindingKey
        e.GetBindingKey = function(command)
            local column = tonumber(command:match("^ACTIONBUTTON(%d+)$"))
            return nativeBarKeys[column] or previousBinding(command)
        end
        flux.MouseoverCast.Apply()
    end
    assert(loadfile("Binding/Core/SecurePool.lua", "t", e))("_FluxUI", ns)
    assert(loadfile("Bars/SlotProgram.lua", "t", e))("_FluxUI", ns)
    e.overrides = {}
    e.GetBindingAction = function() return "" end
    e.SetOverrideBindingClick = function(_, _, key, target, button) e.overrides[key] = { target, button } end
    e.ClearOverrideBindings = function() e.overrides = {} end
    bars.Clicks.InvalidateKeys(); check(bars.Clicks.RefreshKeys(), "actual Clicks installs key-down routes")
    state.ApplySlotsInsecure()
    local bodies = {}
    local mixedShapes = { [61] = "surface", [25] = "hidden" }
    for _, slot in ipairs({ 1, 61, 25 }) do
        local text = slot == 61 and "/cast [mod:ctrl,mod:shift] FireWard; FrostWard"
            or slot == 25 and "/cast [mod:alt] AltCtrlPeer; CtrlSpell" or "/cast [mod:alt] AltMainPeer; MainSpell"
        local mode = shape == "mixed" and (mixedShapes[slot] or "native") or shape
        if mode ~= "native" then
            bodies[slot] = text
            bars.SlotProgram.Apply(slot, text, mode)
        end
    end
    state.ApplySlotsInsecure()
    if wrappedClient then return e, bars, flux, applySecure, bodies end
    local keyer = e.FluxActionStripKey1
    check(keyer.clicks[1] == "AnyDown" and #keyer.clicks == 1, "actual key proxy listens to down only")
    check(keyer.attrs.useOnKeyDown == true and keyer.attrs.pressAndHoldAction == false, "actual key proxy phase policy is intact")
    for _, key in ipairs({ "Q", "SHIFT-Q", "CTRL-Q" }) do
        local route = e.overrides[key]
        check(route and route[1] == keyer:GetName() and route[2] == "LeftButton", "actual explicit route targets same main key proxy: " .. key)
    end
    return e, bars, state, bodies, applySecure
end

for _, shape in ipairs({ "native", "surface", "hidden" }) do
for _, transport in ipairs({ "fallback-ooc", "live-child" }) do
for _, consumed in ipairs({ false, true }) do
    local e, bars, state, bodies, applySecure = fixture(shape)
    e.consumeModifiers = consumed
    for mask = 0, 7 do
        e.held = held(mask)
        local swap = e.held.shift and 1 or e.held.ctrl and 2 or 0
        if transport == "live-child" then
            e.combat = true
            state.IndexLiveSlots()
            bars.ForEachHost(function(host) applySecure(host.widget, 1, swap) end)
        else
            e.combat = false
            state.ApplySlotsInsecure()
            e.combat = true
        end
        local main = bars.hosts[1].main
        local expected = swap == 1 and 61 or swap == 2 and 25 or 1
        check(main.slot == expected, shape .. "/" .. transport .. ": currently shown main is the selected slot")
        local keyer = e.FluxActionStripKey1
        e.calls, e.phase = {}, {}
        check(keyer:Click("LeftButton", true) == true, "installed native gate accepts the real keyer down phase")
        check(#e.calls == 1, shape .. "/" .. transport .. ": one key-down executes exactly one native handler")
        local call = e.calls[1]
        check(e.phase[1].prefix == (consumed and "" or e.SecureButton_GetModifierPrefix(keyer)),
            "consumption changes dispatch globals only, after the main's secure program is selected")
        check(call.button == "LeftButton", "native handler receives the configured physical click button")
        if shape == "native" then
            check(call.kind == "action" and call.slot == main.slot, "native UseAction casts the currently shown main, without double paging")
        else
            check(call.kind == "macro" and call.body == bodies[main.slot],
                "native RunMacroText executes the currently shown main program, including its conditional peer clauses")
        end
        if shape == "hidden" then
            local phase = e.phase[2]
            check(#e.phase == 2 and phase.frame == "FluxSlotClick_" .. expected and phase.down == nil,
                "native click handler delegates once with omitted down, then native hold-release runs macro")
        else check(#e.phase == 1, "surface/native input stays on one keyer") end
        check(keyer:Click("LeftButton", false) == false and #e.calls == 1, "unregistered release neither double-casts nor remaps the main")
    end
    -- Negative gates distinguish routed/consumed input from actual execution.
    local keyer = e.FluxActionStripKey1
    e.held, e.calls = { shift = true }, {}
    check(e.SecureActionButton_OnClick(keyer, "LeftButton", true, false, true) == false and #e.calls == 0,
        "a secure-mouse classification would reject down: native input classification remains a hardware acceptance boundary")
    keyer.attrs.unit = "focus"
    check(e.SecureActionButton_OnClick(keyer, "LeftButton", true) == true and #e.calls == 0,
        "missing unit can consume the down gate without reaching a macro/action handler")
    keyer.attrs.unit = nil
    e.combat = false
end
end
end

local e, bars, state, _, applySecure = fixture("native", true)
local host, keyer = bars.hosts[1].main.widget, e.FluxActionStripKey1
host:RegisterForClicks("AnyUp")
host.attrs.checkfocuscast = true
local function click(widget, down, want, message)
    e.calls, e.phase = {}, {}
    check(widget:Click("LeftButton", down) == true and #e.calls == 1 and e.calls[1].unit == want, message)
    check(widget.attrs.unit == nil and not widget.attrs["flux-mo-selected-target"], "click clears its temporary target")
end
e.combat = true
for _, widget in ipairs({ host, keyer }) do
    local down = widget == keyer
    e.hover = nil
    click(widget, down, "target", "Arcane Missiles rank falls back to the selected enemy on an empty cursor")
    e.hover = "ineligible"
    click(widget, down, "target", "unattackable mouseover falls back to the selected enemy")
    e.hover = "friendly"
    click(widget, down, "target", "friendly mouseover falls back to the selected enemy")
    e.hover, e.reticle = "enemy", true
    click(widget, down, "mouseover", "native live hostile mouseover keeps priority")
    check(e.reticle == false, "native mouseover retains its spell-reticle cancellation")
    e.hover, e.target = nil, "dead"
    click(widget, down, nil, "invalid selected target remains on native error path")
    e.target = "enemy"
end
e.modifiedClick = "FOCUSCAST"
click(host, false, "focus", "explicit native focus modifier keeps priority")
e.modifiedClick = nil
host.attrs.unit = "focus"
click(keyer, true, "focus", "explicit inherited unit keeps priority")
check(host.attrs.unit == "focus", "a key press leaves the parent unit in place")
host.attrs.unit = nil
e.held = { shift = true }
bars.ForEachHost(function(row) applySecure(row.widget, 1, 1) end)
click(host, false, "target", "modified mouse action uses the live Arcane Missiles slot")
e.consumeModifiers = true
click(keyer, true, "target", "consumed keyboard chord still falls back on its already selected slot")
e.held = { ctrl = true }
bars.ForEachHost(function(row) applySecure(row.widget, 1, 2) end)
click(keyer, true, nil, "another harmful spell keeps its ordinary native unit path")
e.combat, e.held, e.nativeMouseover = false, {}, false
state.ApplySlotsInsecure()
e.FluxMouseoverCast.Apply()
click(keyer, true, nil, "disabled global mouseover keeps native targeting")
e.nativeMouseover = true
e.FluxMouseoverCast.Apply()
bars.SlotProgram.Apply(1, "/cast [@focus] Arcane Missiles", "surface")
state.ApplySlotsInsecure()
e.combat = true
click(keyer, true, nil, "explicit binding program keeps its own target")
check(e.calls[1].kind == "macro" and e.calls[1].body == "/cast [@focus] Arcane Missiles", "native macro program is unchanged")

for _, transport in ipairs({ "fallback-ooc", "live-child" }) do
    local e, bars, state, _, applySecure = fixture("native", true)
    local explicit = "/cast [@focus] Polymorph"
    e.hover = "enemy"
    local function publish(swap, restamp)
        if transport == "live-child" then
            e.combat = true
            state.IndexLiveSlots()
            bars.ForEachHost(function(row)
                if restamp then
                    -- ForceApply sends fluxreset before its state broadcast.
                    local widget = row.widget
                    local context = setmetatable({ self = widget, message = 1 }, { __index = e })
                    e.secure = true
                    assert(load(widget.attrs["_childupdate-fluxreset"], "actual secure child reset", "t", context))()
                    e.secure = false
                end
                applySecure(row.widget, 1, swap)
            end)
        else
            e.combat = false
            state.ApplySlotsInsecure()
            e.combat = true
        end
    end
    local function clickRoute(column, down, slot, unit, label)
        local host = bars.hosts[column].main.widget
        local route = e.overrides[nativeBarKeys[column]]
        e.calls, e.reticle = {}, true
        local frame = down and e[route[1]] or host
        local context = transport .. " button " .. column .. " " .. (down and "key " or "mouse ") .. label
        check(frame:Click("LeftButton", down) == true and #e.calls == 1, context .. " executes once")
        local call = e.calls[1]
        if slot then
            check(call.kind == "action" and call.slot == slot and call.unit == unit, context .. " selects the native action and unit")
            check(e.reticle == (unit ~= "mouseover"), context .. " retains native reticle behavior")
        else
            check(call.kind == "macro" and call.body == explicit and e.reticle, context .. " preserves the explicit macro and reticle")
        end
    end
    for column, key in pairs(nativeBarKeys) do
        local route = e.overrides[key]
        check(route and route[1] == "FluxActionStripKey" .. column and route[2] == "LeftButton",
            "default key for native button " .. column .. " goes through its own proxy")
        bars.hosts[column].main.widget:RegisterForClicks("AnyUp")
        bars.SlotProgram.Apply(column, explicit, "surface")
    end
    publish(0, true)
    for column in pairs(nativeBarKeys) do
        clickRoute(column, false, nil, nil, "base overlay")
        clickRoute(column, true, nil, nil, "base overlay")
    end
    e.held = { shift = true }
    for column in pairs(nativeBarKeys) do
        clickRoute(column, false, 60 + column, "mouseover", "preselected native modifier before face update")
        clickRoute(column, true, nil, nil, "published overlay while mouse selector points at native spell")
    end
    publish(1)
    e.consumeModifiers = true
    for column in pairs(nativeBarKeys) do
        clickRoute(column, true, 60 + column, "mouseover", "native modifier after chord consumption")
    end
    e.consumeModifiers = false
    e.held = {}
    for column in pairs(nativeBarKeys) do
        clickRoute(column, false, nil, nil, "unmodified overlay before face update")
        clickRoute(column, true, 60 + column, "mouseover", "published native spell while mouse selector points at overlay")
    end
    e.combat = false
    for column in pairs(nativeBarKeys) do bars.SlotProgram.Apply(column, nil) end
    publish(0, true)
    for _, enabled in ipairs({ true, false, true }) do
        e.nativeMouseover = enabled
        for column in pairs(nativeBarKeys) do
            clickRoute(column, false, column, enabled and "mouseover" or nil, "restored default Polymorph")
            clickRoute(column, true, column, enabled and "mouseover" or nil, "restored default Polymorph")
        end
    end
end

local foreverChecks = checks
if retailSource.source then
    local retail, retailBars, retailFlux = fixture("native", false, retailSource)
    local face = retailBars.hosts[1].main.widget
    check(retailBars.Clicks.Prepare(face), "Retail prepares the secure wrapper on the art-only face")
    check(face.attrs.pressAndHoldAction == true and face.attrs.useOnKeyDown == nil, "Retail retains secure release setup")
    local function press(physicalKey, expectedSlot, expectDown, expectUp)
        local button = "LeftButton"
        if physicalKey then
            local route = retail.overrides[physicalKey]
            check(route and route[1] == face:GetName() and route[2] == "KeyBind", "Retail key targets its visible face")
            button = route[2]
        end
        retail.calls = {}
        for _, phase in ipairs({ { true, expectDown }, { false, expectUp } }) do
            local down, expected = phase[1], phase[2]
            local before = #retail.calls
            face:Click(button, down)
            check(#retail.calls == before + (expected and 1 or 0), "Retail wrapper preserves the expected phase count")
            if expected then
                local call = retail.calls[#retail.calls]
                check(call.kind == expected and call.slot == expectedSlot and call.button == "LeftButton",
                    "Retail secure native handler received the expected action, slot and button")
            end
        end
    end
    for _, keydown in ipairs({ false, true }) do
        retail.cvars.ActionButtonUseKeyDown = keydown
        check(retailFlux.ButtonFX.Click.SyncCVars(), "Retail publishes the native keydown CVar to the wrap")
        for _, action in ipairs({ { {}, "Q", 1 }, { { shift = true }, "SHIFT-Q", 61 }, { { ctrl = true }, "CTRL-Q", 25 } }) do
            retail.held = action[1]
            press(nil, action[3], nil, "action")
            press(action[2], action[3], keydown and "action" or nil, not keydown and "action" or nil)
        end
    end
    retail.held = { shift = true }
    face.attrs["shift-IsEmpowerSpell*"] = true
    face.attrs["shift-typerelease*"] = "actionrelease"
    retail.cvars.ActionButtonUseKeyDown = false
    check(retailFlux.ButtonFX.Click.SyncCVars(), "Retail syncs the hold action before pressing")
    press("SHIFT-Q", 61, "action", "release")
    retail.cvars.empowerTapControls = true
    check(retailFlux.ButtonFX.Click.SyncCVars(), "Retail syncs empower tap controls")
    press("SHIFT-Q", 61, "action", nil)
    print(("Retail native bar click route: %d checks PASS; art-only native handler from %s")
        :format(checks - foreverChecks, retailSource.path))
end

for _, client in ipairs(classicSources) do
    local prior = checks
    for _, shape in ipairs({ "native", "mixed" }) do
        local classic, classicBars, classicFlux, applySecure, bodies = fixture(shape, false, client)
        local face = classicBars.hosts[1].main.widget
        local label = client.name .. "/" .. shape
        check(classicBars.Clicks.Prepare(face), label .. " prepares the visible main face")
        check(face.attrs.pressAndHoldAction == true and face.attrs.useOnKeyDown == nil,
            label .. " retains native release setup")
        local function publish(modifiers, swap)
            classic.held = modifiers
            classicBars.ForEachHost(function(host) applySecure(host.widget, 1, swap) end)
        end
        local function press(key, keydown, consume)
            local button = "LeftButton"
            if key then
                local route = classic.overrides[key]
                check(route and route[1] == face:GetName() and route[2] == "KeyBind",
                    label .. " keeps " .. key .. " on the visible main face")
                button = route[2]
            end
            classic.consumeModifiers = consume
            classic.calls, classic.phase = {}, {}
            face:Click(button, true)
            check(#classic.calls == (keydown and 1 or 0), label .. " down follows the click policy")
            face:Click(button, false)
            check(#classic.calls == 1, label .. " executes exactly once")
            if consume then check(classic.phase[1].prefix == "", label .. " models consumed key modifiers") end
            return classic.calls[1]
        end
        for _, keydown in ipairs({ false, true }) do
            classic.cvars.ActionButtonUseKeyDown = keydown
            check(classicFlux.ButtonFX.Click.SyncCVars(), label .. " updates the key phase from the CVar")
            classic.combat = true
            for _, chord in ipairs({
                { {}, 0, "Q", 1 },
                { { shift = true }, 1, "SHIFT-Q", 61 },
                { { ctrl = true }, 2, "CTRL-Q", 25 },
            }) do
                local modifiers, swap, key, slot = chord[1], chord[2], chord[3], chord[4]
                publish(modifiers, swap)
                check(face:GetAttribute("action") == slot, label .. " publishes the selected slot for " .. key)
                for _, consume in ipairs({ false, true }) do
                    local action = press(key, keydown, consume)
                    if bodies[slot] then
                        check(action.kind == "macro" and action.body == bodies[slot] and action.button == "LeftButton",
                            label .. " executes the selected macro for " .. key)
                    else
                        check(action.kind == "action" and action.slot == slot and action.button == "LeftButton",
                            label .. " executes slot " .. slot .. " for " .. key .. ", got " .. tostring(action.slot))
                    end
                    classic.held = {}
                    local mouse = press(nil, false, false)
                    check(mouse.kind == "action" and mouse.slot == 1 and mouse.button == "LeftButton",
                        label .. " direct mouse click resolves its own modifiers before another state update")
                    classic.held = modifiers
                end
            end
            classic.combat = false
        end
        if shape == "native" then
            local getActionInfo = classic.GetActionInfo
            classic.GetActionInfo = function(slot)
                if slot == 61 then return "flyout", 123 end
                return getActionInfo(slot)
            end
            function classic.SpellFlyout:Toggle(anchor, flyoutID)
                classic.calls[#classic.calls + 1] = { kind = "flyout", anchor = anchor, id = flyoutID }
            end
            publish({ shift = true }, 1)
            local flyout = press("SHIFT-Q", true, true)
            check(flyout.kind == "flyout" and flyout.anchor == face and flyout.id == 123,
                label .. " anchors the selected flyout on the visible face")

            classic.GetActionInfo = getActionInfo
            classic.IsSpellHelpful = function(id) return id == 1 end
            classic.IsSpellHarmful = function(id) return id == 61 end
            classic.UnitExists = function(unit) return unit == "player" or unit == "target" or unit == "mouseover" end
            classic.SecureCmdOptionParse = function(option)
                return option == "[@mouseover,harm] mouseover" and "mouseover" or nil
            end
            classicFlux.Restricted.WrapScript = function(hub, widget, ...)
                hub:WrapScript(widget, ...)
            end
            classicFlux.Restricted.UnwrapScript = function(hub, widget, script)
                hub:UnwrapScript(widget, script)
            end
            assert(loadfile(mouseoverPath, "t", classic))("_FluxUI", { Flux = classicFlux })
            classicFlux.MouseoverCast.AttachHost(face)
            classic.combat = true
            local mouseover = press("SHIFT-Q", true, true)
            check(mouseover.slot == 61 and mouseover.unit == "mouseover" and face.attrs.unit == nil,
                label .. " classifies the selected harmful slot for smart mouseover and clears its unit")
            classic.held = {}
            local mouse = press(nil, false, false)
            check(mouse.slot == 1 and mouse.unit == "target" and face.attrs.unit == nil,
                label .. " classifies the unmodified helpful slot for direct mouse input")
        end
    end
    print(("%s native bar click route: %d checks PASS; visible host from %s")
        :format(client.name, checks - prior, client.path))
end

print(("Native bar click route: %d checks PASS; full native OnClick/handlers from %s; C frame/hardware arbitration and actual casts remain unverified")
    :format(foreverChecks, nativePath))
