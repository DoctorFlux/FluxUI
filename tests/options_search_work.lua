
-- Exercise the actual settings EditBox handler and rendered results.
local file = assert(io.open("tests/options_rework.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
source = source:sub(1, assert(source:find("local clients=", 1, true)) - 1)
local loadChunk = loadstring or load
local make = assert(loadChunk(source .. "\nreturn fixture", "@option-search-fixture"))()
local checks = 0
local mode = arg[1] or "candidate"
local showTrace = arg[2] == "--trace"

local function check(value, description)
    assert(value, description)
    checks = checks + 1
end

local function verifySearch(render)
    local root = { type = "group", childGroups = "tab", args = {} }
    local selection = { trace = {} }
    local function record(label, info)
        selection.trace[#selection.trace + 1] = label .. ":" .. table.concat(info, "/")
        check(info.options == root and info[0] == "FluxUI", "dynamic metadata retains source root and identity")
    end
    root.args.first = {
        type = "group", name = "First",
        order = function(info) record("order", info); return "3", 2 end,
        args = {
            shadow = { type = "toggle", name = "Shadowed decl" },
            numeric = { type = "toggle", name = 2048 },
            empty = { type = "toggle", desc = "Desc alone" },
        },
        plugins = { plugin = {
            shadow = {
                type = "toggle",
                name = function(info) record("name", info); return "Alpha" end,
                desc = function(info) record("desc", info); return "Beta  Gamma" end,
                hidden = function(info) record("hidden", info); return selection.hide end,
            },
        } },
    }
    root.args.last = { type = "group", name = "Last", order = -3, args = {
        lower = { type = "toggle", name = "ALPHA", desc = "BETA  GAMMA" },
        blank = { type = "toggle", name = "Name alone", desc = "" },
    } }
    local count, sub = render.Search(root, "alpha beta  gamma")
    check(count == 2 and sub == "first", "search keeps combined normalized phrase and negative-order tail")
    selection.hide = true
    count, sub = render.Search(root, "alpha beta  gamma")
    check(count == 1 and sub == "last", "hidden plugin winner is excluded before rank selection")
    check(render.Search(root, "shadowed decl") == 0, "plugin continues to replace duplicate option key")
    check(render.Search(root, "2048") == 1 and render.Search(root, "desc alone") == 1
        and render.Search(root, "name alone") == 1, "numeric and single-field names stay searchable")
    check(render.Search(root, "beta gamma") == 0 and render.Search(root, "name alone ") == 0,
        "internal spaces preserved and no invented trailing separator")
    return table.concat(selection.trace, ",")
end

local queries = { "a", "aq", "aqu", "aquamarine", "aquamarine refill", "", "m", "mar", "marigold",
    "no such option 439825", "", "enable display", "dense control 102", "" }
local function prepare(client)
    local env, ns, shell, _, roots, counters, flush = make(client)
    local metrics = { orders = 0, names = 0, descriptions = 0, hidden = 0, reads = 0 }
    local joins, sorts = 0, 0
    env.table = setmetatable({
        concat = function(values, separator, ...)
            if separator == " " then joins = joins + 1 end
            return table.concat(values, separator, ...)
        end,
        sort = function(values, ...)
            sorts = sorts + 1
            return table.sort(values, ...)
        end,
    }, { __index = table })
    local seen = {}
    local function denseOptions(root)
        if seen[root] then return end
        seen[root] = true
        for i = 1, 32 do
            local id = i
            root.args["denseOption" .. i] = {
                type = "toggle",
                order = i % 4 == 0 and function() metrics.orders = metrics.orders + 1; return 100 + id end or 100 + i,
                name = i % 7 == 0 and function() metrics.names = metrics.names + 1; return "Dynamic control " .. id end
                    or "Dense control " .. (100 + i),
                desc = i % 3 == 0 and function() metrics.descriptions = metrics.descriptions + 1; return "Field description" end
                    or "Appearance and movement settings",
                hidden = i % 9 == 0 and function() metrics.hidden = metrics.hidden + 1; return true end or nil,
                get = function() metrics.reads = metrics.reads + 1; return id % 2 == 0 end,
            }
        end
    end
    for id, root in pairs(roots) do
        if id ~= "general" then
            if root.childGroups == "tab" then
                for _, tab in pairs(root.args) do if tab.type == "group" then denseOptions(tab) end end
            else
                denseOptions(root)
            end
        end
    end
    roots.general.args.searchEmbedded = { type = "description", name = "Beacon", desc = "Readable",
        dialogControl = "FluxReplayPanel", order = 48 }
    shell:Show("general")
    flush()
    local embedded
    for _, row in ipairs(shell.active.rows) do
        if row.searchText == "beacon readable fluxreplaypanel" then embedded = row end
    end
    check(embedded and embedded.kind == "embed", "rendered row preserves all three search pieces")
    local function reset()
        for key in pairs(metrics) do metrics[key] = 0 end
        joins, sorts = 0, 0
    end
    local function stats()
        local gets, writes = counters()
        return metrics.orders, metrics.names, metrics.descriptions, metrics.hidden, metrics.reads, gets, writes, sorts, joins
    end
    return shell, ns, flush, reset, stats
end

local function typeSequence(shell, flush, trace)
    for _, query in ipairs(queries) do
        shell.search:SetText(query)
        flush()
        if trace then
            if query == "aquamarine" then
                check(shell.pageId == "actionbars" and shell.subKey == "buttons", "typed match selects the action-button tab")
            elseif query == "marigold" then
                check(shell.pageId == "ufPartyRaid" and shell.subKey == "party", "typed match selects the Party tab")
            elseif query == "no such option 439825" then
                check(shell.noResults:IsShown(), "missing text shows the no-results notice")
            end
            local tokens = { query, shell.pageId, shell.subKey or "", shell.active and shell.active.query or "",
                shell.noResults:IsShown() and "empty" or "results" }
            for _, button in ipairs(shell.navButtons) do
                if button:IsShown() then
                    tokens[#tokens + 1] = (button.pageId or "") .. ":" .. (button.matchSub or "")
                        .. ":" .. (button.count and button.count:GetText() or "")
                end
            end
            for _, row in ipairs(shell.active and shell.active.rows or {}) do
                if row:IsShown() then
                    tokens[#tokens + 1] = row.searchText or ""
                end
            end
            trace[#trace + 1] = table.concat(tokens, "|")
        end
    end
end

for _, client in ipairs({ "live", "forever", "classic", "classic_era", "classic_anniversary" }) do
    local shell, ns, flush, reset, stats = prepare(client)
    if mode == "timing" then
        local repeats = tonumber(arg[2]) or 5
        typeSequence(shell, flush)
        reset()
        collectgarbage("collect")
        collectgarbage("stop")
        local before, at = collectgarbage("count"), os.clock()
        for _ = 1, repeats do typeSequence(shell, flush) end
        print("TIMING", client, (os.clock() - at) * 1000, (collectgarbage("count") - before) * 1024, stats())
        collectgarbage("restart")
    else
        local callbackTrace = verifySearch(ns.FluxOptionsRender)
        reset()
        local trace = { callbackTrace }
        local changes = shell.search.nativeChanges or 0
        typeSequence(shell, flush, trace)
        check((shell.search.nativeChanges or 0) - changes == #queries, "every edit reaches the native SearchBox handler")
        local orders, names, descriptions, hidden, reads, gets, writes, sorts, joins = stats()
        check(orders > 0 and names > 0 and descriptions > 0 and hidden > 0 and reads > 0 and sorts > 0,
            "dense replay exercises declaration resolution and normal rendering")
        check(writes == 0, "search does not write settings")
        if mode == "candidate" then
            check(joins == 0, "typed search and displayed rows skip temporary text concatenation tables")
        end
        if showTrace then
            print("WORK", client, orders, names, descriptions, hidden, reads, gets, writes, sorts, joins)
            for _, line in ipairs(trace) do print("TRACE", client, line) end
        end
    end
end
print("Settings search replay", mode, checks)

