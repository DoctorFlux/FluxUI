
-- Replay production spellbook decoration with populated/recycled native rows.
local function read(path)
    local f = assert(io.open(path, "rb"))
    local s = f:read("*a"):gsub("\r\n", "\n")
    f:close()
    return s
end
local source = read("tests/spellbook_native_input.lua")
source = source:sub(1, assert(source:find("local function exercise", 1, true)) - 1)
local loadChunk = loadstring or load
local make = assert(loadChunk(source .. "\nreturn fixture", "@spellbook-populated-fixture"))()
local checks = 0
local mode = arg[1] or "candidate"
local showTrace = arg[2] == "--trace"
local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local function fixture(branch)
    local s, env, book = make(branch)
    local modern = branch == "live" or branch == "forever"
    local total = modern and 24 or 12
    local stats = { passive = 0, legacy = 0, slot = 0, metadata = 0, mouse = 0 }
    local rows, buttons, tickers = {}, {}, {}
    local retries, retryState = {}, {}
    local specialID, legacyID, nilID = 9001, 9002, 9003
    function env.C_Spell.IsSpellPassive(id)
        stats.passive = stats.passive + 1
        if id == specialID then
            retryState.error = (retryState.error or 0) + 1
            if retryState.error == 1 then error("spell passive data unavailable") end
            return true
        elseif id == nilID then
            retryState.nilValue = (retryState.nilValue or 0) + 1
            if retryState.nilValue == 1 then return nil end
            return true
        end
        return id % 100 == 2 and id ~= legacyID
    end
    env.IsPassiveSpell = function(id)
        stats.legacy = stats.legacy + 1
        if id == legacyID then
            retryState.legacy = (retryState.legacy or 0) + 1
            if retryState.legacy == 1 then error("legacy passive data unavailable") end
            return true
        end
        return id % 100 == 3 and id ~= nilID
    end
    local methods = getmetatable(book).__index
    local enableMouse = methods.EnableMouse
    function methods:EnableMouse(want)
        stats.mouse = stats.mouse + 1
        return enableMouse(self, want)
    end
    function methods:IsVisible() return self.shown end
    for i = 1, total do
        if modern then
            local row = env.CreateFrame("Frame", nil, book); row.owned = false
            local button = env.CreateFrame("Button", nil, row); button.owned = false
            row.Button, rows[i], buttons[i] = button, row, button
            row.spellBookItemInfo = {}
        else
            local button = env.CreateFrame("Button", nil, book); button.owned = false
            button.name = "SpellButton" .. i
            button.slot = i
            env[button.name] = button
            buttons[i] = button
        end
    end
    if modern then
        book.PagedSpellsFrame = { PagingControls = { currentPage = 0 } }
        function book:ForEachDisplayedSpell(fn)
            for _, row in ipairs(rows) do fn(row) end
        end
        env.Flux.Timer = {
            After = env.C_Timer.After,
            NewTicker = function(_, callback)
                local ticker = { callback = callback }
                function ticker:Cancel() self.cancelled = true end
                tickers[#tickers + 1] = ticker
                return ticker
            end,
        }
        assert(load(read("Core/Engine/SpellBookChrome.lua"), "@SpellBookChrome.lua", "t", env))("_FluxUI", { Flux = env.Flux })
    else
        env.SpellBook_GetSpellBookSlot = function(button)
            stats.slot = stats.slot + 1
            return button.slot, button.slotType, button.id
        end
        env.GetSpellBookItemName = function(slot)
            stats.metadata = stats.metadata + 1
            return "Spell", nil, buttons[slot].id
        end
    end
    local function fill(page)
        for i, button in ipairs(buttons) do
            local id = retries[i] or (1000 + (page % 7) * 100 + i)
            button.id = id
            if modern then
                local row = rows[i]
                local info = row.spellBookItemInfo
                row.spellBank = i == 5 and 2 or (i == 6 and 1 or 0)
                info.spellID = i ~= 8 and id or nil
                info.actionID = id + 23000
                info.itemType = i == 4 and 3 or (i == 6 and 2 or 1)
                info.iconID = 133
            else
                button.slotType = (i == 4 and "FLYOUT") or (i == 5 and "FUTURESPELL")
                    or (i == 8 and "EMPTY") or (i == 6 and "PETACTION") or "SPELL"
            end
        end
    end
    fill(1)
    s.Login()
    s.Flush()
    local function page(index)
        fill(index)
        if modern then
            book.PagedSpellsFrame.PagingControls.currentPage = index
            for i = 1, #tickers do
                local timer = tickers[i]
                if not timer.cancelled then timer.callback() end
            end
        else
            s.inBlizzardEvent = true
            for _, callback in ipairs(book.hooks.OnShow) do callback(book) end
            s.inBlizzardEvent = false
        end
        s.Flush()
    end
    local function snapshot()
        local result = {}
        for i, button in ipairs(buttons) do
            local catcher = assert(button.__FluxBindingCatcher)
            local enabled = i ~= 2 and i ~= 3 and i ~= 4 and i ~= 5 and i ~= 8 and not retries[i]
            check(catcher.mouse == enabled, "spell row eligibility matches current data")
            check(catcher.anchor == button and catcher.clicks[1] == "RightButtonUp", "catcher remains owned and anchored")
            if enabled then
                check(catcher.pass[1] == "LeftButton" and catcher.propagateMotion and not catcher.propagateClicks,
                    "enabled catchers retain native input propagation")
            end
            result[i] = catcher.mouse and "1" or "0"
        end
        return table.concat(result)
    end
    local function validate()
        retries[1], retries[7], retries[9] = specialID, legacyID, nilID
        page(2000)
        check(retryState.error == 2 and retryState.legacy == 2 and retryState.nilValue == 2,
            "incomplete modern/legacy results keep a second sample")
        snapshot()
        retries[1], retries[7], retries[9] = nil, nil, nil
        page(2001)
        snapshot()
        local pet = env.FluxSpellbookBindingHooks_BuildRowInfo(buttons[6])
        check(pet.spellID == buttons[6].id and pet._fluxPetSpellbook and pet.itemType == 2,
            "public builder still delivers full pet metadata")
        local active = buttons[1]
        local context = active.__FluxBindingCatcher
        context.scripts.OnClick(context, "LeftButton")
        check(s.bindings == 0, "native left click remains unhandled")
        context.scripts.OnClick(context, "RightButton")
        check(s.bindings == 1 and s.selected.spellID == active.id, "right click still selects the current recycled spell")
    end
    local function reset()
        for key in pairs(stats) do stats[key] = 0 end
    end
    return page, validate, snapshot, reset, stats, total
end

for _, branch in ipairs({ "live", "forever", "classic", "classic_era", "classic_anniversary" }) do
    local page, validate, snapshot, reset, stats, total = fixture(branch)
    reset()
    if mode == "timing" then
        collectgarbage("collect")
        collectgarbage("stop")
        local before, at = collectgarbage("count"), os.clock()
        for i = 2, 801 do page(i) end
        print("TIMING", branch, (os.clock() - at) * 1000, (collectgarbage("count") - before) * 1024,
            stats.passive, stats.legacy, stats.slot, stats.metadata, stats.mouse)
        collectgarbage("restart")
    else
        local traces = {}
        for i = 2, 65 do
            page(i)
            traces[#traces + 1] = snapshot()
        end
        check(stats.passive >= (total - 3) * 64, "all available spell rows still sample passivity")
        if mode == "candidate" then
            check(stats.passive == (total - 3) * 64, "complete spell eligibility makes one native pass")
        end
        if showTrace then
            print("OPS", branch, stats.passive, stats.legacy, stats.slot, stats.metadata, stats.mouse)
            print("TRACE", branch, table.concat(traces, "|"))
        end
        validate()
    end
end
print("Spellbook eligibility", mode, checks)

