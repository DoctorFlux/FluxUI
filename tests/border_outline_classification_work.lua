-- Exercise real source reads, the ordered outline, and partial/ambiguous fallbacks.
-- Supply an archived source path plus --measure for a matched baseline.
local path = arg[1] or 'Core/BorderJunctions.lua'
local measure = arg[2] == '--measure'

local function read(pathname)
    local file = assert(io.open(pathname, 'rb'))
    local text = file:read('*a')
    file:close()
    return text
end

local prefix = assert(read('tests/border_junctions.lua'):match('^(.-)local J=fixture%(%)'))
local source = read(path)
prefix = prefix:gsub('read%("Core/BorderJunctions.lua"%)', function() return ('%q'):format(source) end, 1)
local fixture = assert(load(prefix .. '\nreturn fixture', '@outline-classification-fixture', 't', _G))()
local checks = 0

local function check(value, why)
    assert(value, why)
    checks = checks + 1
end

local function findLayoutRead(flush)
    for index = 1, 100 do
        local name, value = debug.getupvalue(flush, index)
        if name == 'ReadLayout' then return value end
        if not name then break end
    end
    error('the production border flush must own its layout read')
end

local bounds = {
    TL = {0, 83, 16, 17}, TR = {84, 83, 16, 17}, BL = {0, 0, 16, 16}, BR = {84, 0, 16, 16},
    Top = {16, 83, 68, 17}, Bottom = {16, 0, 68, 16}, Left = {0, 16, 16, 67}, Right = {84, 16, 16, 67},
}
local ringOrder = {'TL', 'TR', 'BL', 'BR', 'Top', 'Bottom', 'Left', 'Right'}
local registrationOrder = {'Right', 'BR', 'TL', 'Bottom', 'TR', 'Left', 'BL', 'Top'}

local function buildRoom(style)
    local junction, new, piece, flush, _, _, choose, _, env = fixture()
    choose(style, 'class')
    local model = {inserts = 0, read = findLayoutRead(junction.Flush), flush = flush, env = env}
    env.table = setmetatable({ insert = function(items, item)
        model.inserts = model.inserts + 1
        table.insert(items, item)
    end }, {__index = table})

    function model:addOutline(x, order, open)
        local parent = new(env.UIParent, {x, 0, 100, 100})
        parent._fluxAttachmentSide = open
        local parts = {}
        for _, name in ipairs(order or registrationOrder) do
            local rect = bounds[name]
            parts[name] = piece(parent, name, {rect[1] + x, rect[2], rect[3], rect[4]})
        end
        return parent, parts
    end

    function model:addPart(parent, key, rect)
        return piece(parent, key, rect)
    end
    return model
end

local function segmentFor(segments, texture)
    for _, segment in ipairs(segments) do
        if segment.texture == texture then return segment end
    end
end

local function memberKeys(segment)
    local keys = {}
    for _, entry in ipairs(segment.group.pieces) do keys[#keys + 1] = entry.record.key end
    return table.concat(keys, ',')
end

for _, style in ipairs({1, 2, 3}) do
    local small = buildRoom(style)
    local _, closed = small:addOutline(0)
    local _, open = small:addOutline(210, {'BR', 'Top', 'Right', 'TR', 'Bottom'}, 'Left')
    local extraParent, extraParts = small:addOutline(420)
    local nextEdge = small:addPart(extraParent, 'Top', {436, 40, 68, 17})
    local badParent, ambiguous = small:addOutline(630)
    small:addPart(badParent, 'TL', {632, 88, 16, 17})
    local missingParent, incomplete = small:addOutline(840, {'Right', 'TL', 'Bottom', 'TR', 'Left', 'BL', 'Top'})
    small:addPart(missingParent, 'Top', {856, 40, 68, 17})
    local segments = small.read()
    check(memberKeys(segmentFor(segments, closed.Top)) == table.concat(ringOrder, ','),
        'closed rim keeps canonical cap/edge order independent of registration order')
    local openTop = segmentFor(segments, open.Top)
    check(#openTop.group.pieces == 5 and openTop.a == openTop.rect[1], 'attached rim retains the open endpoint and all five pieces')
    local extra = segmentFor(segments, nextEdge)
    local attached = segmentFor(segments, extraParts.Top)
    local extraID = extra.group.id
    check(#extra.group.pieces == 1 and #attached.group.pieces == 8 and attached.group ~= extra.group,
        'nearest cap matches the outer edge while a same-key divider stays independent')
    check(#segmentFor(segments, ambiguous.Top).group.pieces == 1, 'a duplicate cap retains the original separate-run fallback')
    check(#segmentFor(segments, incomplete.Top).group.pieces == 1, 'eight entries cannot promote a missing key into a complete rim')

    nextEdge:Hide()
    segments = small.read()
    check(not segmentFor(segments, nextEdge) and #segmentFor(segments, extraParts.Top).group.pieces == 8,
        'removing the divider admits the exact outline')
    nextEdge:Show()
    segments = small.read()
    check(segmentFor(segments, nextEdge).group.id == extraID, 'a reappearing divider keeps its existing structural owner')
    closed.TL:Hide()
    check(#segmentFor(small.read(), closed.Top).group.pieces == 1, 'unavailable source geometry cannot satisfy the complete outline')
    closed.TL:Show()
    check(#segmentFor(small.read(), closed.Top).group.pieces == 8, 'current public geometry can restore the full outline')
    small.flush()

    local large = buildRoom(style)
    for index = 1, 60 do large:addOutline(index * 225) end
    large.inserts, large.env.rectReads = 0, 0
    local rounds = 20
    for _ = 1, rounds do
        check(#large.read() == 240, 'each verified rim still provides four structural edges')
    end
    if not measure then
        check(large.inserts == 0, 'exact complete outlines never allocate and fill per-key candidate lists')
        check(small.inserts > 0, 'ambiguous and extra-edge profiles keep the contested matching path')
    end
    print(string.format('BORDER_OUTLINE_WORK style=%d outlines=%d reads=%d edgeListInserts=%d geometryReads=%d',
        style, 60, rounds, large.inserts, large.env.rectReads))
end
print(string.format('Border outline classification: %d checks passed%s', checks, measure and ' (measurement)' or ''))
