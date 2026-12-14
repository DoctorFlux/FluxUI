local function Run(useMixin, openEvent)
    local listeners, hooks = {}, 0
    local interaction = {MailInfo = 17, Banker = 8}
    Enum = {PlayerInteractionType = interaction}
    local function Fire(event, argument)
        for _, callback in ipairs(listeners[event] or {}) do callback(event, argument) end
    end
    local function Widget(index)
        local widget = {index = index, shown = true}
        function widget:IsShown() return self.shown end
        function widget:Hide() self.shown = false end
        function widget:SetChecked() end
        function widget:SetText() end
        return widget
    end
    MailFrame = Widget()
    InboxFrame = {pageNum = 1}
    InboxFrame_Update = function() end
    if useMixin then InboxFrame.Update = function() end end
    INBOXITEMS_TO_DISPLAY = 2
    GetInboxNumItems = function() return 2 end
    for row = 1, 2 do
        local prefix = "MailItem" .. row
        _G[prefix .. "Button"] = Widget(row)
        _G[prefix .. "Sender"] = Widget()
        _G[prefix .. "Subject"] = Widget()
        _G[prefix .. "ExpireTime"] = Widget()
    end
    function hooksecurefunc(target, method)
        assert((useMixin and target == InboxFrame and method == "Update")
            or (not useMixin and target == "InboxFrame_Update"))
        hooks = hooks + 1
    end
    function CreateFrame() return {RegisterEvent = function() end, SetScript = function() end} end
    local reads = 0
    local ns = {MailStorageContext = {}, Flux = {
        Mail = {}, MailStorage = {IsStorageMail = function(index)
            reads = reads + 1
            return index == 2
        end},
        Events = {Register = function(event, callback)
            listeners[event] = listeners[event] or {}
            table.insert(listeners[event], callback)
        end},
    }}
    FluxLogistics_IsStorageMail = nil
    assert(loadfile("Mail/Inbox.lua"))("_FluxUI", ns)
    assert(loadfile("Mail/MailStorageInbox.lua"))("_FluxUI", ns)
    Fire("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", interaction.Banker)
    assert(hooks == 0 and reads == 0)
    Fire(openEvent, interaction.MailInfo)
    assert(hooks == 1 and reads == 2 and MailItem1Button.shown and not MailItem2Button.shown,
        "the opening event filters storage in a FluxUI-only mailbox")
    Fire("MAIL_SHOW")
    Fire("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", interaction.MailInfo)
    assert(hooks == 1 and reads == 2, "duplicate signals reuse the single hook and paint")
    Fire("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", interaction.Banker)
    Fire("MAIL_SHOW")
    assert(reads == 2, "another panel cannot reset the mailbox visit")
    Fire("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", interaction.MailInfo)
    MailItem2Button.shown = true
    Fire(openEvent, interaction.MailInfo)
    assert(hooks == 1 and reads == 4 and not MailItem2Button.shown, "the next visit restores filtering")
end

Run(true, "PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
Run(false, "MAIL_SHOW")
print("Native Mail Storage filtering passed with mixin and legacy inbox lifecycles")
