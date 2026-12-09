-- Exact bordered aura fit and paint against stable, mocked widget geometry.
local source = arg[1] or "UnitFrames/FluxUnitFrames_Auras.lua"
local previous = arg[2]
local checks = 0
local function check(ok, message)
    checks = checks + 1
    assert(ok, message)
end

local function ReadFit(path)
    local file = assert(io.open(path, "rb"))
    local sourceText = file:read("*a"):gsub("\r\n", "\n")
    file:close()
    local start = assert(sourceText:find("local DEFAULT_AURA_SIZE", 1, true))
    local stop = assert(sourceText:find("-- Forward-declared:", start, true))
    return sourceText:sub(start, stop - 1)
end

local function Fixture(path, helper, compact, growUpward, kind, scenario)
    local state = {width = 0, height = 0, parent = 0, squeeze = 0, ownScale = 0, writes = 0}
    local env = setmetatable({UF = {}}, {__index = _G})
    env._G = env
    env.IsSecretValue = function(value) return type(value) == "table" end
    env.FluxUILayoutSqueeze = {GetEffectiveEmulatedDependentXFactorForUnitFrames = function()
        state.squeeze = state.squeeze + 1
        return scenario == "narrow" and .78 or 1
    end}
    env.Aura = {LayoutDispelTypeIcon = function(icon, _, size) icon.size = size end}
    if helper then
        assert(loadfile("UnitFrames/FluxUnitFrames_AurasOwn.lua", "t", env))("_FluxUI", {UnitFrames = env.UF})
        env.AuraOwn = assert(env.UF.AuraOwn)
        local ownScale = env.AuraOwn.GetOwnFitScale
        env.AuraOwn.GetOwnFitScale = function(...)
            state.ownScale = state.ownScale + 1
            return ownScale(...)
        end
    end
    local fit = assert(load(ReadFit(path) .. "\nreturn ApplyAuraFitToBorderedContainer", "@actual-aura-fit", "t", env))()
    local parent = {_fluxCompactFocus = compact}
    local panel = {
        containerType = kind, buttons = {}, _fluxAuraGrowUpward = growUpward,
        _fluxAuraBaseSize = 28, _fluxAuraBaseSpacing = 2,
        _fluxOwnDebuffMinScale = .65, _fluxLockOwnDebuffSize = scenario == "locked",
        width = scenario == "narrow" and 37 or 145, height = scenario == "roomy" and 320 or 104,
    }
    if compact and scenario ~= "narrow" then panel._fluxAuraPanelWidth = panel.width end
    function panel:GetWidth() state.width = state.width + 1; return self.width end
    function panel:GetHeight() state.height = state.height + 1; return self.height end
    function panel:GetParent() state.parent = state.parent + 1; return parent end
    local visibleCount = scenario == "empty" and 0 or scenario == "roomy" and 3 or 18
    for i = 1, visibleCount do
        if scenario ~= "sparse" or i ~= 4 then
            local own = kind == "Debuff" and (scenario == "locked" or i % 3 == 0)
            local base = own and 38.64 or 28
            panel.buttons[i] = {
                _fluxIsPlayerDebuff = own, _fluxAuraBaseW = base, _fluxAuraBaseH = base,
                DispelTypeIcon = {},
                SetSize = function(self, width, height)
                    state.writes = state.writes + 1
                    self.width, self.height = width, height
                end,
            }
        end
    end
    return state, panel, function() fit(panel, visibleCount) end
end

local function Trace(panel)
    local values = {string.format("%.17g", panel._fluxAuraFitMult)}
    for i = 1, 18 do
        local icon = panel.buttons[i]
        if icon then
            values[#values + 1] = string.format("%.17g/%.17g/%.17g",
                icon.width, icon.height, icon.DispelTypeIcon.size)
        end
    end
    return table.concat(values, "|")
end

-- Compare exact fit and size output across both grow directions and the live width changes.
for _, helper in ipairs({true, false}) do
    for _, compact in ipairs({true, false}) do
        for _, upward in ipairs({true, false}) do
            for _, kind in ipairs({"Buff", "Debuff"}) do
                for _, scenario in ipairs({"dense", "narrow", "roomy", "locked", "sparse", "empty"}) do
                    local state, panel, run = Fixture(source, helper, compact, upward, kind, scenario)
                    run()
                    check(state.width <= (compact and scenario == "narrow" and 2 or 1),
                        "one metrics snapshot per fit, including compact fallback")
                    check(state.height <= 1 and state.parent <= 1 and state.squeeze <= 1,
                        "fit trials reuse the same box and squeeze factor")
                    if previous then
                        local old, original, originalRun = Fixture(previous, helper, compact, upward, kind, scenario)
                        originalRun()
                        check(Trace(panel) == Trace(original) and state.writes == old.writes,
                            "same fit, icon sizes, dispel sizes, and layout writes")
                        if scenario == "dense" then
                            panel.height, original.height = 194, 194
                            run()
                            originalRun()
                            check(Trace(panel) == Trace(original), "each fit uses its new native box")
                        end
                    end
                end
            end
        end
    end
end
print("Unit aura fit: " .. checks .. " checks passed")
