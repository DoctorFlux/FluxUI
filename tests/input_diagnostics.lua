-- The opt-in capture must remain read-only, bounded and safe for false/secrets.
local env = setmetatable({}, { __index = _G }); env._G = env
local timers, writes = {}, 0
local secret = {}
env.issecretvalue = function(v) return v == secret end
env.SlashCmdList = {}
env.CreateFrame = function() error("input diagnostics must not install a permanent driver") end
env.C_Timer = { After = function(_, fn) timers[#timers + 1] = fn end }
env.InCombatLockdown = function() return false end
env.FluxEditModeBusy = function() return false end
local frame = { GetName = function() return "FluxUnitFrameOuter_player" end, IsShown = function() return true end,
    IsMouseClickEnabled = function() return false end, GetWidth = function() return secret end,
    GetHeight = function() return 80 end, GetAttribute = function(_, key) if key == "unit" then return "player" end end,
    GetParent = function() end, GetScript = function() return env.SecureUnitButton_OnClick end,
    EnableMouse = function() writes = writes + 1 end }
env.SecureUnitButton_OnClick = function() end
env.FluxUnitFrameOuter_player = frame
env.StanceBar = { IsShown = function() return true end, IsShownBase = function() return false end }
env.PlayerFrame = { PlayerFrameContainer = { IsShown = function() return false end },
    PlayerFrameContent = { IsShown = function() return false end } }
env.GetMouseFoci = function() return { frame } end
env.issecurevariable = function() return false, "_FluxUI" end
env.C_ClickBindings = { GetBindingType = function() return 0 end, GetEffectiveInteractionButton = function() return "LeftButton" end }
env.C_CVar = { GetCVar = function(key) assert(key == "taintLog"); return "0" end }
frame.IsProtected = function() return true, false end
local ns = { Flux = {} }
assert(loadfile(arg[1] or "Other/FluxInputDebug.lua", "t", env))("_FluxUI", ns)
assert(env.FluxPerfCaptureDB == nil and #timers == 0, "diagnostics are inactive until explicitly requested")
local s = ns.Flux.InputDebug.Capture()
assert(s.frames.FluxUnitFrameOuter_player.clicks == false, "false input states are not discarded")
assert(s.frames.FluxUnitFrameOuter_player.width == "secret", "secret dimensions are not compared or serialized")
assert(s.frames.FluxUnitFrameOuter_player.unitClickHandler, "native click handler identity captured")
assert(s.frames.FluxUnitFrameOuter_player.security.Show.owner == "_FluxUI", "taint owner captured read-only")
assert(s.clickBindings.LeftButton.bindingType == 0, "native click binding type captured")
assert(s.taintLog == "0" and s.complete and s.schema == 2, "logging mode and capture completion recorded")
assert(s.frames.FluxUnitFrameOuter_player.protected and s.frames.FluxUnitFrameOuter_player.explicitProtected == false,
    "inherited and explicit protection distinguished")
assert(s.frames.StanceBar.shown and s.frames.StanceBar.shownBase == false,
    "native logical shown state is distinct from physical widget state")
assert(s.frames["PlayerFrame.PlayerFrameContainer"].shown == false and s.frames["PlayerFrame.PlayerFrameContent"].shown == false,
    "nested player artwork containers are recorded without changing their state")
frame.GetScript = function() error("OnClick not supported on this native frame") end
frame.GetParent = function() error("forbidden native parent read") end
s = ns.Flux.InputDebug.Capture()
assert(s.complete and s.frames.FluxUnitFrameOuter_player.height == 80, "restricted script/parent reads do not abort capture")
assert(s.nativeGrids==nil,"expanded grid diagnostics remain opt-in")
env.MultiBarBottomLeft={actionButtons={{GetName=function()return "MultiBarBottomLeftButton1"end,
    container={SetShown=function()error("diagnostics must not change a native container")end},
    GetAttribute=function(_,key)assert(key=="statehidden");return false end,
    SetShown=function()error("diagnostics must not show a native button")end},secret}}
env.GetMultiActionBars=function()error("diagnostics must not initialize Blizzard's lazy bar cache")end
env.SpellBookFrameMixin={ShouldDisplaySpellBookItem=function()error("diagnostics must not invoke native filter")end}
s=ns.Flux.InputDebug.Capture(true)
local grid=s.nativeGrids.MultiBarBottomLeft
assert(grid.security.numButtonsShowable.owner=="_FluxUI" and grid.buttons[1].security.GetShowGrid.owner=="_FluxUI",
    "grid and button field taint owners captured")
assert(grid.buttons[1].entry[1].owner=="_FluxUI" and grid.buttons[1].statehidden==false,
    "native list-entry ownership and false visibility attribute retained")
assert(grid.buttons[2]==nil and s.spellbookMixins.frame.ShouldDisplaySpellBookItem.owner=="_FluxUI",
    "secret list entries skipped and native filter ownership recorded")
env.SlashCmdList.FLUXINPUT(); env.SlashCmdList.FLUXINPUT()
assert(#timers == 1, "repeated requests cannot accumulate delayed snapshots")
timers[1]()
assert(writes == 0 and env.FluxPerfCaptureDB.inputDebug.foci[1][1].name == frame:GetName(), "capture does not change input or native state")
env.SlashCmdList.FLUXINPUT("grid")
assert(env.FluxPerfCaptureDB.inputDebug.nativeGrids and #timers==2,"grid slash command enables bounded expanded evidence")
timers[2]()
assert(env.FluxPerfCaptureDB.inputDebug.gridsBefore.MultiBarBottomLeft and writes==0,"before/after grid evidence stays read-only")

local function forbidden() error("cooldown diagnostic invoked or read native cooldown data") end
local cooldown = { GetName = function() return "ActionButton5Cooldown" end,
    SetCooldown = forbidden, GetCooldownTimes = forbidden }
local lossOfControl = { GetName = function() return "ActionButton5LossOfControl" end, SetCooldown = forbidden }
local cast = { OnHide = forbidden, GetCooldownFrameAlpha = forbidden }
local button = setmetatable({
    GetName = function() return "ActionButton5" end, OnEvent = forbidden, cooldown = cooldown,
    chargeCooldown = cooldown, lossOfControlCooldown = lossOfControl, SpellCastAnimFrame = cast,
}, { __index = forbidden, __newindex = forbidden })
local gamepad = setmetatable({
    GetName = function() return "GamepadMainActionBarFramePageUnitLeftClassAction" end,
    cooldown = cooldown, chargeCooldown = secret,
    IsEventRegistered = function(_, event) assert(event == "SPELL_UPDATE_COOLDOWN"); return true end,
    OnEvent = forbidden,
    UpdateCooldown = forbidden,
    GetSingleSpellID = forbidden,
}, { __index = forbidden, __newindex = forbidden })
local unreadable = setmetatable({}, { __index = forbidden, __pairs = forbidden })
env.canaccesstable = function(value) return value ~= unreadable end
env.ActionBarButtonEventsFrame = {
    OnEvent = forbidden, RegisterFrame = forbidden, UnregisterEvent = forbidden,
    IsEventRegistered = function(_, event)
        assert(event == "ACTIONBAR_UPDATE_COOLDOWN" or event == "ACTIONBAR_SLOT_CHANGED")
        return event == "ACTIONBAR_SLOT_CHANGED"
    end,
    frames = { [2] = button, [8] = secret, [15] = unreadable, [20] = gamepad }
}
local actionFrames = { [button] = button, [secret] = secret, [unreadable] = unreadable }
env.ActionBarActionEventsFrame = {
    OnEvent = forbidden, RegisterFrame = forbidden, UnregisterFrame = forbidden,
    IsEventRegistered = function(_, event)
        assert(event == "LOSS_OF_CONTROL_ADDED" or event == "LOSS_OF_CONTROL_UPDATE")
        return event == "LOSS_OF_CONTROL_ADDED"
    end,
    frames = actionFrames,
}
env.GamepadActionBarStandardButtonMixin = { OnEvent = forbidden }
env.GamepadActionBarButtonFlyoutMixin = { OnEvent = forbidden, UpdateCooldown = forbidden }
env.C_ActionBar = { GetActionCooldown = forbidden }
ns.Flux.Bars = { secureReady = false }
local build, interface = "70783", 120105
env.GetBuildInfo = function() return "test", build, nil, interface end
env.print = function() end
local root = env.FluxPerfCaptureDB
local original = root.inputDebug
local read = ns.Flux.InputDebug.CaptureCooldown()
assert(read.complete and read.build == build and read.interface == interface)
assert(read.schema == 2 and read.taintLog == "0" and read.replacementsReady == false)
assert(read.eventRegistered == false and read.slotEventRegistered == true)
assert(read.actionAPI.GetActionCooldown.owner == "_FluxUI")
assert(read.buttons[2].name == "ActionButton5" and read.buttons[2].fields.OnEvent.owner == "_FluxUI")
assert(read.buttons[2].fields.actionButtonCastType.owner == "_FluxUI" and read.buttons[2].gamepad == nil)
assert(read.buttons[2].chargeCooldown.fields.SetCooldown.owner == "_FluxUI")
assert(read.buttons[2].lossOfControlCooldown.name == "ActionButton5LossOfControl")
assert(read.buttons[2].castAnimation.OnHide.owner == "_FluxUI")
assert(read.buttons[20].entry.owner == "_FluxUI" and read.buttons[20].cooldown.name == "ActionButton5Cooldown")
assert(read.buttons[20].cooldown.fields.SetCooldown.owner == "_FluxUI")
assert(read.buttons[20].spellCooldownEventRegistered == true and not read.buttons[20].chargeCooldown)
assert(read.buttons[20].gamepad.isFlyoutAction.owner == "_FluxUI" and read.buttons[20].gamepad.UpdateCooldown.owner == "_FluxUI")
assert(read.gamepadMixins.standard.OnEvent.owner == "_FluxUI" and read.gamepadMixins.flyout.UpdateCooldown.owner == "_FluxUI")
local action = read.actionCollector
assert(action.complete and action.lossOfControlAdded == true and action.lossOfControlUpdate == false)
assert(#action.buttons == 1 and action.buttons[1].name == "ActionButton5")
assert(action.buttons[1].entry.owner == "_FluxUI" and action.buttons[1].fields.MatchesActiveButtonSpellID.owner == "_FluxUI")
assert(not read.buttons[8] and not read.buttons[15] and not root.actionCooldownDebug)

env.SlashCmdList.FLUXINPUT("cooldown")
local previous = root.actionCooldownDebug.latest
build, interface = "70959", 16001
env.ActionBarButtonEventsFrame.frames = unreadable
env.ActionBarActionEventsFrame.frames = unreadable
env.SlashCmdList.FLUXINPUT("cooldown")
assert(root.actionCooldownDebug.previous == previous and not root.actionCooldownDebug.latest.complete)
assert(not root.actionCooldownDebug.latest.actionCollector.complete and #root.actionCooldownDebug.latest.actionCollector.buttons == 0)
assert(root.actionCooldownDebug.latest.build == build and root.actionCooldownDebug.latest.interface == interface)
assert(root.inputDebug == original and #timers == 2 and writes == 0)

local eventFrame = { registered = false }
function eventFrame:RegisterEvent(event)
    assert(event == "ADDON_ACTION_BLOCKED" and not self.registered)
    self.registered = true
end
function eventFrame:UnregisterEvent(event)
    assert(event == "ADDON_ACTION_BLOCKED" and self.registered)
    self.registered = false
end
function eventFrame:SetScript(kind, handler)
    assert(kind == "OnEvent")
    self.handler = handler
end
local created, timeout = 0
env.CreateFrame = function(kind)
    assert(kind == "Frame")
    created = created + 1
    return eventFrame
end
env.C_Timer.NewTimer = function(delay, callback)
    assert(delay == 900)
    timeout = { callback = callback, Cancel = function(self) self.cancelled = true end }
    return timeout
end
local anchor = { relativeTo = secret }
env.MultiBarLeft = { systemInfo = { isInDefaultPosition = true, anchorInfo = anchor }, UpdateShownButtons = forbidden }
env.EditModeManagerFrame = { UpdateBottomActionBarPositions = forbidden }
env.MicroMenuContainer = { Layout = forbidden, OnEvent = forbidden }
env.ActionBarButtonEventsFrame.frames = { [4] = button, [6] = secret, [8] = unreadable }
env.ActionBarActionEventsFrame.frames = actionFrames
env.MainActionBar = { SetPointBase = forbidden }
local tainted = false
env.issecurevariable = function(object, key)
    if object == env.MultiBarLeft and key == "numButtonsShowable" and tainted then return false, "_FluxUI" end
    if object == anchor and key == "relativeTo" and tainted then return false, "AnchorWriter" end
    if object == actionFrames and key == button and tainted then return false, "CollectorWriter" end
    return true
end

env.SlashCmdList.FLUXINPUT("bars")
assert(eventFrame.registered and created == 1 and not root.actionBarBlockedDebug)
eventFrame.handler(eventFrame, "ADDON_ACTION_BLOCKED", "_FluxUI", "ObjectiveTrackerFrame:SetPointBase()")
eventFrame.handler(eventFrame, "ADDON_ACTION_BLOCKED", "_FluxUI", secret)
assert(eventFrame.registered and not root.actionBarBlockedDebug and #timers == 2)
tainted = true
eventFrame.handler(eventFrame, "ADDON_ACTION_BLOCKED", "_FluxUI", "MultiBarLeftButtonContainer1:SetShown()")
local barReceipt = root.actionBarBlockedDebug.latest
assert(barReceipt.addon == "_FluxUI" and barReceipt.operation == "MultiBarLeftButtonContainer1:SetShown()")
assert(not eventFrame.registered and not eventFrame.handler and timeout.cancelled and #timers == 3)
assert(not barReceipt.after and barReceipt.before.bars.MultiBarLeft.fields.numButtonsShowable.secure == true)
timers[3]()
assert(barReceipt.after.bars.MultiBarLeft.fields.numButtonsShowable.owner == "_FluxUI")
assert(barReceipt.after.bars.MultiBarLeft.systemInfo.isInDefaultPosition.secure == true)
assert(barReceipt.before.bars.MultiBarLeft.anchorInfo.relativeTo.secure == true)
assert(barReceipt.after.bars.MultiBarLeft.anchorInfo.relativeTo.owner == "AnchorWriter")
assert(barReceipt.after.microMenu.Layout.secure and barReceipt.cooldown.gamepadMixins.flyout.UpdateCooldown.secure)
assert(barReceipt.after.editMode.UpdateBottomActionBarPositions.secure == true)
assert(barReceipt.after.buttons[4].name == "ActionButton5" and not barReceipt.after.buttons[6] and not barReceipt.after.buttons[8])
assert(barReceipt.before.actionCollector.buttons[1].entry.secure)
assert(barReceipt.cooldown.actionCollector.buttons[1].entry.owner == "CollectorWriter")

env.SlashCmdList.FLUXINPUT("bars")
env.SlashCmdList.FLUXINPUT("bars")
assert(created == 1 and timeout.cancelled and not eventFrame.registered and root.actionBarBlockedDebug.latest == barReceipt)
env.SlashCmdList.FLUXINPUT("bars")
timeout.callback()
assert(created == 1 and not eventFrame.registered and not eventFrame.handler)
env.SlashCmdList.FLUXINPUT("bars")
eventFrame.handler(eventFrame, "ADDON_ACTION_BLOCKED", "OtherAddon", "MainActionBar:SetPointBase()")
assert(root.actionBarBlockedDebug.previous == barReceipt and root.actionBarBlockedDebug.latest.addon == "OtherAddon")
timers[4]()
assert(root.actionBarBlockedDebug.latest.target.fields.SetPointBase.secure)
for _, rootName in ipairs({ "GamepadMainActionBarFrame", "GamepadActionBarEditFrame" }) do
    local prior = root.actionBarBlockedDebug.latest
    env.SlashCmdList.FLUXINPUT("bars")
    eventFrame.handler(eventFrame, "ADDON_ACTION_BLOCKED", "OtherAddon", "GamepadSettingsButton2:SetAttribute()")
    assert(eventFrame.registered and root.actionBarBlockedDebug.latest == prior)
    local frameName = rootName .. "PageUnitTopCenteredAnchorTopBarActionButton2"
    local operation = frameName .. ":SetAttribute()"
    env[frameName] = { SetAttribute = forbidden }
    eventFrame.handler(eventFrame, "ADDON_ACTION_BLOCKED", "_FluxUI", operation)
    local receipt = root.actionBarBlockedDebug.latest
    assert(receipt.operation == operation and root.actionBarBlockedDebug.previous == prior)
    assert(not eventFrame.registered and timeout.cancelled and not receipt.after)
    timers[#timers]()
    assert(receipt.after and receipt.cooldown.complete)
    assert(receipt.target.name == frameName and receipt.target.fields.SetAttribute.secure)
end
assert(root.inputDebug == original and root.actionCooldownDebug.latest.build == build and writes == 0)
print("Input diagnostics: read-only capture, secrets, false/protected states, restricted reads, click routing, logging mode, bounded callback passed")
