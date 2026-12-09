
-- Open the real transcript owner with deterministic WoW widget boundaries.
local source = arg[1] or "Other/FluxChatCopyPaste.lua"
local mode = arg[2] or "parity"
local checks = 0
local function check(value, description)
    assert(value, description)
    checks = checks + 1
end

local function fixture(branch, instrument)
    local counts, inserts, calls, warnings, history = {}, {}, {}, {}, {}
    local env = setmetatable({}, { __index = _G })
    env._G = env
    local opaque = setmetatable({}, { __tostring = function() error("opaque value converted in Lua") end })
    local function bump(key) counts[key] = (counts[key] or 0) + 1 end
    local function trace(call, ...)
        if mode == "parity" then
            local args = { ... }
            for i = 1, select("#", ...) do args[i] = tostring(args[i]) end
            calls[#calls + 1] = call .. ":" .. table.concat(args, "|")
        end
    end
    if branch ~= "classic_era" and branch ~= "classic_anniversary" then
        env.issecretvalue = function(value) return rawequal(value, opaque) end
    end
    if instrument then
        env.string = setmetatable({}, { __index = string })
        for _, name in ipairs({ "find", "match", "gsub" }) do
            env.string[name] = function(value, pattern, ...)
                assert(not rawequal(value, opaque), "opaque message entered string processing")
                bump(name)
                return string[name](value, pattern, ...)
            end
        end
    end
    local noop = function() end
    local methods = {
        SetBackdrop = noop, SetBackdropColor = noop, SetToplevel = noop, SetMovable = noop, EnableMouse = noop,
        SetFrameLevel = noop, SetFrameStrata = noop, SetNormalFontObject = noop, SetPoint = noop,
        SetScript = noop, RegisterEvent = noop, Hide = noop,
        GetWidth = function(self) return self.width end,
        SetHeight = function(self, height) self.height = height; trace("height", self.name, height) end,
        SetWidth = function(self, width) self.width = width; trace("width", self.name, width) end,
        SetText = function(self, value) self.text = value end,
        Show = function(self) self.shown = true; trace("show", self.name) end,
    }
    local function widget(name)
        return setmetatable({ name = name }, { __index = methods })
    end
    methods.CreateFontString = function(_, name) return widget(name) end
    function env.CreateFrame(_, name)
        local frame = widget(name)
        if name then env[name] = frame end
        if name == "FluxCCPCopyFrame" then
            frame.CharCount = widget("CharCount")
            local edit = widget("EditBox")
            frame.EditBox = edit
            function edit:SetText(text) trace("clear", text); self.nextInsert = 0 end
            function edit:SetFont(path, size, flags) trace("font", path, size, flags) end
            function edit:Insert(text)
                bump("insert")
                self.nextInsert = self.nextInsert + 1
                inserts[self.nextInsert] = text
                trace("insert", text)
            end
            function edit:SetFocus() trace("focus") end
            function edit:HighlightText() trace("highlight") end
        end
        return frame
    end
    env.UISpecialFrames, env.tinsert, env.UIParent = {}, table.insert, widget("UIParent")
    env.ItemRefTooltip, env.urlHandlers = { SetHyperlink = noop }, {}
    env.ChatFrame_AddMessageEventFilter = function(event, callback)
        env.urlHandlers[event] = callback
    end
    local db = { maxLinesShown = 500 }
    env.FluxOptions = { db = { global = { chatCopyPaste = db } } }
    env.FluxCCP = {}
    env.ChatTypeInfo = { GUILD = { r = .1, g = 1, b = .1 } }
    env.RGBTableToColorCode = function(color)
        assert(color == env.ChatTypeInfo.GUILD)
        trace("guild color")
        return "|cff19ff19"
    end
    env.RGBToColorCode = function(r, g, b)
        trace("rgb", r, g, b)
        return ("|cff%02x%02x%02x"):format(r * 255, g * 255, b * 255)
    end
    env.BNGetNumFriends = function() bump("numFriends"); trace("num friends"); return 3 end
    local function friend(index)
        bump("friend"); trace("friend", index)
        if index == 2 then return 42, "TestFriend#1234" end
        if index == 3 then return 77, "OtherFriend#4824" end
        return 10, "FirstFriend#1342"
    end
    if branch == "live" or branch == "forever" then
        env.C_BattleNet = { GetFriendAccountInfo = function(index)
            local id, tag = friend(index)
            return { bnetAccountID = id, battleTag = tag }
        end }
    else
        env.BNGetFriendInfo = function(index)
            local id, tag = friend(index)
            return id, "Account", tag
        end
    end
    env.strsplit = function(_, tag) return tag:match("^([^#]+)") end
    env.print = function(warning) warnings[#warnings + 1] = warning; trace("warning", warning) end
    env.ChatFrame1 = {
        GetNumMessages = function() bump("numMessages"); trace("num messages"); return #history end,
        GetMessageInfo = function(_, i)
            bump("message")
            trace("message", i)
            local row = history[i]
            return row[1], row[2], row[3], row[4], row[5]
        end,
    }
    local chunk, err
    if _VERSION == "Lua 5.1" then
        chunk, err = loadfile(source)
        if chunk then setfenv(chunk, env) end
    else
        chunk, err = loadfile(source, "t", env)
    end
    assert(chunk, err)("_FluxUI", {})
    return env, db, opaque, history, counts, inserts, calls, warnings
end

local function linkFilterParity()
    local env, db, opaque, _, counts = fixture("live", true)
    db.chat_url = true
    local event = "CHAT_MSG_GUILD"
    local filter = assert(env.urlHandlers[event])
    local function receive(message, author, ...)
        return filter(env.ChatFrame1, event, message, author, ...)
    end
    local function pack(...) return { n = select("#", ...), ... } end
    local matches = counts.match or 0
    local got = pack(receive("Please read the long notes at [ab-c.com]. before pulling", opaque, 21, nil, false, ""))
    check(got.n == 7 and got[1] == false and rawequal(got[3], opaque)
        and got[4] == 21 and got[5] == nil and got[6] == false and got[7] == "",
        "incoming URL returns the original author and exact argument arity")
    check(got[2]:find("|HfluxccpCustomLink:url|h[ab-c.com].|h", 1, true),
        "URL highlighting keeps leading brackets and trailing punctuation")
    check(counts.match - matches <= 3, "one URL token needs no whole-message or plain-word match")

    local escaped = "|Hitem:1234:0|h[ab-c.com]|h"
    got = pack(receive(escaped, "Sender"))
    check(got.n == 3 and got[1] == false and got[2] == escaped,
        "escaped URL match returns an unmodified message tuple")
    check(select("#", receive("http label x.com", "Sender")) == 0
        and select("#", receive("http label abc-.net", "Sender")) == 0
        and select("#", receive("http label abc.\ncom", "Sender")) == 0
        and select("#", receive("http label abc.\tcom", "Sender")) == 0,
        "URL domain cannot end on punctuation or cross whitespace")
    check(select("#", receive("[WeakAuras: example.com]", "Sender")) == 0
        and select("#", receive("[MDT_v2: example.com]", "Sender")) == 0
        and select("#", receive(opaque, "Sender")) == 0,
        "addon payloads and protected message values bypass the filter")
    local falseHit = "http keyword only. " .. string.rep("keep moving to the marked area ", 26) .. " .com www."
    matches = counts.match or 0
    check(select("#", receive(falseHit, "Sender")) == 0 and (counts.match or 0) == matches,
        "long no-hit lines avoid the full URL matcher")
end


local function whisper(id, detail)
    return "|HBNplayer:mark:" .. id .. ":42:BN_WHISPER:" .. detail .. ":|h[Battle.net]|h says hello"
end

local function parity(branch)
    local env, db, opaque, h, counts, inserts, calls, warnings = fixture(branch, true)
    local owner, copy = env.FluxCCP, env.FluxCCPCopyFrame
    local function open()
        owner.openFluxCCPCopyFrame(1)
        check(copy.shown and copy.width == 400 and copy.height == 245, "transcript window opens at normal size")
    end
    h[1] = { "line one" }
    h[2] = { "|Hplayer:Someone|h[Someone]|h plain |cffff0000color|r" }
    h[3] = { "before |Tmedia:12:8|t after" }
    h[4] = { "unnested |Twith no terminator and a dangling |4" }
    h[5] = { "elapsed 2 |4year:years; 1 |4day:days; 3 |4hour:hours; 4 |4minute:minutes; 5 |4second:seconds; |Ttiny|t" }
    h[6] = { "Guild Message of the Day: welcome", 1, 0, 0, 3 }
    h[7] = { whisper(42, "tag") }
    h[8] = { whisper(55, "tag") }
    h[9] = { "malformed k:42::BN_WHISPER: untouched" }
    h[10] = { "prose that mentions :BN_WHISPER: but has no match" }
    h[11] = { "url.com with tail\nsecond line" }
    if env.issecretvalue then h[12] = { opaque } else h[12] = { "last visible" } end
    h[13] = { nil }
    open()
    check(counts.message == 13 and counts.numMessages == 1, "reads every requested row once")
    check(inserts[1] == "line one|r" and inserts[3] == "\nbefore  after|r", "first-line separator and texture removal")
    check(inserts[4] == "\nunnested |Twith no terminator and a dangling |4|r", "malformed markup remains printable")
    check(inserts[5] == "\nelapsed 2 years 1 |4day:days; 3 hours 4 minutes 5 seconds |r", "legacy grammar and texture order")
    check(inserts[6] == "\n|cff19ff19|cffff0000Guild Message of the Day: welcome|r", "guild and line color order")
    check(inserts[7] == "\n[TestFriend]:|h[Battle.net]|h says hello|r", "Battle.net identity substitution")
    check(inserts[8] == "\n" .. h[8][1] .. "|r", "unknown friend markup survives")
    check(inserts[9] == "\n" .. h[9][1] .. "|r" and inserts[10] == "\n" .. h[10][1] .. "|r", "partial whisper markup remains")
    check(counts.numFriends == 2 and counts.friend == 5, "whispers keep their friend reads")
    check(#warnings == (env.issecretvalue and 1 or 0), "opaque lines preserve one warning")
    check(copy.EditBox.nextInsert == (env.issecretvalue and 12 or 13), "no editor insertion for opaque value")
    check(owner.removeChatJunk(123.25) == "123.25", "number retains gsub coercion")
    check(owner.removeChatJunk(false) == "" and owner.removeChatJunk(nil) == "", "empty inputs retain public cleanup")
    env.number = 0
    check(owner.removeChatJunk("5 |4second:seconds;") == "5 second", "legacy expansion with number global")
    env.number = nil
    db.maxLinesShown = 2
    open()
    check(copy.EditBox.nextInsert == (env.issecretvalue and 2 or 3) and inserts[1] == "\n" .. h[11][1] .. "|r",
        "tail starts with original row index separator, retains inclusive cap")
    owner.openFluxCCPCopyFrame(1, "https://example.com/")
    check(copy.height == 45 and inserts[1] == "https://example.com/" and copy.EditBox.nextInsert == 1, "URL copier keeps dedicated action")
    owner.openFluxCCPCopyFrame(7)
    check(copy.EditBox.nextInsert == 0 and copy.height == 245, "absent history keeps setup behavior")
    print(branch, string.format("%q", table.concat(calls, "\n")))
end

local function bench(branch, repetitions, instrument)
    local env, _, opaque, h, counts, inserts = fixture(branch, instrument)
    local function row(i)
        if i % 53 == 0 and env.issecretvalue then return { opaque } end
        if i % 47 == 0 then return { whisper(i % 2 == 0 and 42 or 55, "tag") } end
        if i % 37 == 0 then return { "Guild Message of the Day: New event next Friday." } end
        if i % 31 == 0 then return { "elapsed 2 |4year:years; and 5 |4second:seconds; |Ticon:12|t" } end
        if i % 19 == 0 then return { "|Tpath:12|t interesting drop", 0, 1, 1, 2 } end
        if i % 3 == 0 then return { "|Hplayer:Example|h[Example]|h: looked in the old city for supplies today.", 1, 1, 1, 2 } end
        return { ("Long party chat about dungeon routes and supply sharing [%d]"):format(i) }
    end
    for i = 1, 540 do h[i] = row(i) end
    local owner = env.FluxCCP
    owner.openFluxCCPCopyFrame(1)
    for k in pairs(counts) do counts[k] = nil end
    collectgarbage("collect")
    collectgarbage("stop")
    local before, at = collectgarbage("count"), os.clock()
    for _ = 1, repetitions do owner.openFluxCCPCopyFrame(1) end
    local ms, bytes = (os.clock() - at) * 1000, (collectgarbage("count") - before) * 1024
    collectgarbage("restart")
    print(branch, counts.message, counts.insert, counts.numFriends, counts.friend,
        counts.match or 0, counts.gsub or 0, counts.find or 0, ms, math.floor(bytes + 0.5))
    if instrument then
        print(string.format("%q", table.concat(inserts, "\n")))
    end
end

for _, branch in ipairs({ "live", "forever", "classic", "classic_era", "classic_anniversary" }) do
    if mode == "parity" then parity(branch)
    elseif mode == "operations" then bench(branch, 1, true)
    else bench(branch, tonumber(arg[3]) or 48, false) end
end
if mode == "parity" then
    linkFilterParity()
    print(("chat copy transcript and URL filter: %d checks across five models"):format(checks))
end

