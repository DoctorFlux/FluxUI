-- Execute production fallback scan with native vararg GetChildren shape.
local function read(path)
    local f = assert(io.open(path, "rb")); local s = f:read("*a"); f:close()
    return s:gsub("\r\n", "\n")
end
local source = read("Binding/Input/FluxMouseoverKeybind.lua")
local first = assert(source:find("local function FrameUnderMouse(f)", 1, true))
local last = assert(source:find("function FluxMouseoverKeybind:HasHoverRoutingActive()", first, true))
local scanBody = source:sub(first, last - 1)
local checks, failures = 0, 0
local function check(ok, message)
    checks = checks + 1
    if not ok then failures = failures + 1; print("FAIL " .. message) end
end
local function makeScan(env, frames)
    return assert(load("local registeredFrames = ...\n" .. scanBody .. "\nreturn _PerformHoverContextScan",
        "@production-hover-context-scan", "t", env))(frames)
end
for _, branch in ipairs({ "live", "forever", "classic_era", "classic_anniversary", "classic" }) do
    local e = setmetatable({}, { __index = _G }); e._G = e
    local state = { parent = false, child1 = false, child2 = true, forbidden = false, hidden = false }
    local parent = { name = "parent" }
    local child1, child2 = { name = "child1" }, { name = "child2" }
    for _, frame in ipairs({ parent, child1, child2 }) do
        function frame:IsForbidden() return state.forbidden end
        function frame:IsShown() return not state.hidden end
        function frame:IsMouseOver() return state[self.name] end
        function frame:IsDescendantOf(owner) return self ~= owner and owner == parent end
    end
    function parent:GetChildren() return child1, child2 end
    local scan = makeScan(e, { parent })
    e.GetMouseFoci = function() return { child2 } end
    check(scan() == true, branch .. " modern GetMouseFoci control finds hovered descendant")
    e.GetMouseFoci = nil
    check(scan() == true, branch .. " vararg fallback finds hovered second child")
    state.child1, state.child2 = true, false
    check(scan() == true, branch .. " vararg fallback finds hovered first child")
    state.parent, state.child1 = true, false
    check(scan() == true, branch .. " parent hover fallback control works")
    state.parent = false
    check(scan() == false, branch .. " no hovered frame control works")
    e.GetMouseFoci = function() error("modeled unavailable focus API") end
    state.child2 = true
    check(scan() == true, branch .. " focus API failure still finds hovered child")
    state.forbidden = true
    check(scan() == false, branch .. " forbidden hover is excluded")
    state.forbidden, state.hidden = false, true
    check(scan() == false, branch .. " hidden hover is excluded")
    state.hidden = false
    function parent:GetChildren() return end
    check(scan() == false, branch .. " zero child returns are safe")
    function parent:GetChildren() return child2 end
    check(scan() == true, branch .. " one child return is consumed")
    function parent:GetChildren() error("modeled denied child enumeration") end
    check(scan() == false, branch .. " child enumeration denial is contained")

    local focusReads, activeReads, geometryReads, ancestryReads = 0, 0, 0, 0
    local suppressed, visible = false, true
    local unit = {
        IsForbidden = function() return false end,
        IsShown = function() return true end,
        IsVisible = function() return visible end,
        IsMouseOver = function() geometryReads = geometryReads + 1; return false end,
    }
    e.Flux = { Blizz = { IsMouseSuppressed = function()
        activeReads = activeReads + 1
        return suppressed
    end } }
    local unrelated = { IsDescendantOf = function()
        ancestryReads = ancestryReads + 1
        return false
    end }
    local matching = { IsDescendantOf = function(_, owner)
        ancestryReads = ancestryReads + 1
        return owner == unit
    end }
    local foci = { unrelated, unrelated, unrelated, unrelated }
    e.GetMouseFoci = function() focusReads = focusReads + 1; return foci end
    scan = makeScan(e, { unit })
    check(scan() == false, branch .. " unrelated native foci still fall through to geometry")
    check(activeReads == 2 and geometryReads == 1, branch .. " four unrelated foci share one active guard")
    local missReads = activeReads
    foci[4] = matching
    scan = makeScan(e, { setmetatable({}, { __index = unit }), unit })
    check(scan() == true and geometryReads == 1, branch .. " native focus match wins before geometry")
    foci[1], foci[4] = matching, unrelated
    ancestryReads = 0
    check(scan() == true and ancestryReads == 2, branch .. " first focus is tested against both frames before later foci")
    foci[1], foci[4] = unrelated, matching
    scan = makeScan(e, { unit })
    check(scan() == true, branch .. " first scan seeds eligibility for the later focus")
    suppressed = true
    check(scan() == false and geometryReads == 1, branch .. " suppressed root blocks native and geometry paths")
    suppressed = false
    visible = false
    check(scan() == false and geometryReads == 1, branch .. " hidden root blocks native and geometry paths")
    visible = true
    check(scan() == true, branch .. " new scans read changes in registered activity")
    foci[4] = unrelated
    e.MouseIsOver = function(f) return f == unit end
    check(scan() == true, branch .. " global native geometry remains a fallback")
    scan = makeScan(e, {})
    local before = focusReads
    check(scan() == false and focusReads == before, branch .. " empty registry skips native focus discovery")
    print(("METRIC hover branch=%s cases=21 four_focus_miss_active_reads=%d"):format(branch, missReads))
end
print(("SUMMARY checks=%d failures=%d"):format(checks, failures))
os.exit(failures > 0 and 1 or 0)
