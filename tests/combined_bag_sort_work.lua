-- Replays the production combined-bag collection, sorting, and anchoring paths.
local source = arg[1] or "MicroMenu/FluxCombinedBagHeader.lua"
local file = assert(io.open(source, "rb"))
local text = file:read("*a")
file:close()

local function slice(first, last)
    local start = assert(text:find(first, 1, true))
    return text:sub(start, assert(text:find(last, start, true)) - 1)
end

local checks = 0
local function check(actual, expected, message)
    checks = checks + 1
    assert(actual == expected, message .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

local code = slice("local SLOT_SCALE", "-- Owned square slots")
    .. slice("local function SlotOrder(button)", "_G.FluxRefreshInBagSlots")
    .. "\nreturn CollectCombinedItems, ApplyItemAnchor"
local function boot(searchShown)
    local env = setmetatable({
        Off = function() return false end,
        SearchChromeShown = function() return searchShown end,
        wipe = function(values) for key in pairs(values) do values[key] = nil end end,
    }, { __index = _G })
    local chunk
    if setfenv then
        chunk = assert(loadstring(code, "@production-bag-layout"))
        setfenv(chunk, env)
    else
        chunk = assert(load(code, "@production-bag-layout", "t", env))
    end
    return chunk()
end

local function NewButton(bagID, slotID, stats)
    local button = { bagID = bagID, slotID = slotID, shows = 0, clears = 0 }
    function button:GetBagID() stats.bagReads = stats.bagReads + 1; return self.bagID end
    function button:GetID() stats.slotReads = stats.slotReads + 1; return self.slotID end
    function button:GetWidth() return 37 end
    function button:Show() self.shows = self.shows + 1 end
    function button:ClearAllPoints() self.clears = self.clears + 1 end
    function button:SetPoint(point, bag, relativePoint, x, y)
        self.point, self.parent, self.relativePoint, self.x, self.y = point, bag, relativePoint, x, y
    end
    return button
end

local function NewBag(items, nativeSize)
    local bag = { Items = items, added = 0 }
    function bag:GetBagSize() return nativeSize end
    function bag:GetColumns() return 10 end
    function bag:GetHeight() return self.height or 200 end
    function bag:SetHeight(height) self.height = height end
    function bag:LayoutAddSlots() self.added = self.added + 1 end
    return bag
end

local function DenseBag(stats)
    local slots, expected = {}, {}
    for bagID = 5, 0, -1 do
        for slot = 24, 1, -1 do
            local button = NewButton(bagID, slot, stats)
            slots[#slots + 1] = button
            expected[bagID * 24 + slot] = button
        end
    end
    -- Older native bookkeeping can stop before trailing backpack buttons.
    return NewBag(slots, 120), expected
end

for _, searchShown in ipairs({ false, true }) do
    local collectItems, applyAnchor = boot(searchShown)
    local stats = { bagReads = 0, slotReads = 0 }
    local bag, expected = DenseBag(stats)
    applyAnchor(bag)
    local anchor = searchShown and -106 or -65
    for i, button in ipairs(expected) do
        check(button.shows, 1, "native button remains visible")
        check(button.clears, 1, "native position is still replaced")
        check(button.point, "TOPLEFT", "grid point")
        check(button.parent, bag, "grid parent")
        check(button.relativePoint, "TOPLEFT", "grid relative point")
        check(button.x, 10 + (i - 1) % 10 * 42, "native order sets the expected column")
        check(button.y, anchor - math.floor((i - 1) / 10) * 42, "native order sets the expected row")
    end
    check(bag.height, -anchor + 15 * 42 + 28 + 20, "grid height includes the backpack")
    check(bag.added, 1, "native add-slot positioning still runs")
    check(stats.bagReads, 144, "one bag-ID read per button")
    check(stats.slotReads, 144, "one slot-ID read per button")

    local moved = expected[144]
    moved.bagID, moved.slotID = 0, 0
    check(collectItems(bag)[1], moved, "a pooled button is read again after reassignment")

    local behind = NewButton(2, 1, stats)
    local first = NewButton(nil, 2, stats)
    local missing = NewButton(1, nil, stats)
    missing.GetID = nil
    local fallback = NewBag(nil, 0)
    function fallback:EnumerateValidItems() return ipairs({ behind, missing, first }) end
    local items = collectItems(fallback)
    check(items[1], first, "fallback enumerator keeps unreadable bag IDs at zero")
    check(items[2], missing, "fallback enumerator supports a missing slot getter")
    check(items[3], behind, "fallback enumerator keeps other bags in order")
    local before = stats.bagReads + stats.slotReads
    check(collectItems(NewBag({ first }, 1))[1], first, "a one-button bag still shows its item")
    check(stats.bagReads + stats.slotReads, before, "no sort-key reads are needed for one item")

    local nestedCalls = 0
    local readBag = missing.GetBagID
    function missing:GetBagID()
        nestedCalls = nestedCalls + 1
        check(collectItems(NewBag({ behind, first }, 2))[1], first, "nested layout has independent sort keys")
        return readBag(self)
    end
    items = collectItems(NewBag({ behind, missing }, 2))
    check(items[1], missing, "outer layout keeps its sort keys across nested reads")
    check(nestedCalls, 1, "one layout snapshots each button once even if a getter reenters")
end

print("Combined bag sort work: " .. checks .. " checks passed")
