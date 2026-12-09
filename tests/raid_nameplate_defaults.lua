-- lua tests/raid_nameplate_defaults.lua
-- First-login Classic raid profiles, native nameplate defaults and migration.
local root = (arg[0]:match("^(.*)[/\\]") or ".") .. "/../"
local function read(path)
    local file = assert(io.open(root .. path, "r"))
    local source = file:read("*a")
    file:close()
    return source
end
local checks = 0
local function check(value, message)
    assert(value, message)
    checks = checks + 1
end

do
    local loaded, active = false, ""
    local values, profileOptions = {}, {}
    local applyCount = 0
    local write = {
        MayUseSettingsAPI = function() return true end,
        CVar = function(cvar, value) values[cvar] = value; return true end,
        SetSetting = function() end,
        Notify = function() end,
        Run = function(_, fn) applyCount = applyCount + 1; return fn() end,
    }
    local env = {
        HasLoadedCUFProfiles = function() return loaded end,
        GetActiveRaidProfile = function() return active end,
        RaidProfileExists = function(profile) return profile == "My Profile" end,
        SetRaidProfileOption = function(_, key, value) profileOptions[key] = value end,
        CompactRaidFrameManager_SetSetting = function() end,
    }
    env._G = env
    setmetatable(env, { __index = _G })
    local ns = { Flux = { BlizzardSettings = { Write = write } } }
    assert(load(read("BlizzardSettings/Raid.lua"), "raid defaults", "t", env))("_FluxUI", ns)
    local raid = ns.Flux.BlizzardSettings.Raid
    raid.Apply(true)
    check(raid.profilePending and next(profileOptions) == nil,
        "profile remains pending while native profiles are not loaded")
    loaded = true
    raid.OnProfilesLoaded()
    check(raid.profilePending and next(profileOptions) == nil,
        "missing active profile is not treated as a successful write")
    active = "My Profile"
    raid.OnProfilesLoaded()
    check(not raid.profilePending and profileOptions.displayPowerBar
        and profileOptions.useClassColors and profileOptions.frameHeight == 36
        and profileOptions.frameWidth == 72, "loaded profile receives intended native raid options")
    check(applyCount == 3 and values.raidFramesDisplayPowerBars == "1",
        "profile completion reapplies the full native CVar pack")
    raid.OnProfilesLoaded()
    check(applyCount == 3, "completed profile is not replayed")
    profileOptions = {}
    env.FluxRaid_IsFluxRaidEnabled = function() return true end
    raid.profilePending = true
    raid.OnProfilesLoaded()
    check(profileOptions.frameHeight == 36 and profileOptions.frameWidth == 72
        and profileOptions.keepGroupsTogether == nil,
        "native frame size applies while Flux raid frames own the visible layout")
    loaded, active = false, ""
    values, profileOptions = { showTutorials = "1", raidFramesDisplayPowerBars = "0" }, {}
    raid.Apply(true, function(cvar) return cvar == "raidFramesDisplayClassColor" end)
    check(raid.profilePending and values.raidFramesDisplayClassColor == "1"
        and values.showTutorials == "1" and values.raidFramesDisplayPowerBars == "0",
        "new-character raid defaults only write character-scoped CVars")
    loaded, active = true, "My Profile"
    raid.OnProfilesLoaded()
    check(not raid.profilePending and profileOptions.displayPowerBar
        and values.showTutorials == "1" and values.raidFramesDisplayPowerBars == "0",
        "a late character raid profile retains its CVar scope")
end

local source = read("FluxDefaultSettings.lua")
do
    local firstRetry = assert(source:find("local function FluxFinishPendingRaidProfile(attempt)", 1, true))
    local lastRetry = assert(source:find('frame:SetScript("OnEvent"', firstRetry, true))
    local callbacks, attempts = {}, 0
    local raid = { profilePending = true }
    raid.OnProfilesLoaded = function()
        attempts = attempts + 1
        if attempts == 2 then raid.profilePending = false end
    end
    local env = { BlizzardSettings = { Raid = raid },
        C_Timer = { After = function(delay, callback)
            callbacks[#callbacks + 1] = { delay, callback }
        end } }
    setmetatable(env, { __index = _G })
    local retry = assert(load(source:sub(firstRetry, lastRetry - 1)
        .. "\nreturn FluxFinishPendingRaidProfile", "raid world-entry retry", "t", env))()
    retry(1)
    check(attempts == 1 and #callbacks == 1 and callbacks[1][1] == 1,
        "first world-entry retry waits for a late native raid profile")
    callbacks[1][2]()
    check(attempts == 2 and not raid.profilePending and #callbacks == 1,
        "world-entry retry completes once the active profile appears")
end

local first = assert(source:find("function FluxDefaultSettings.EnsureNameplateSizeMedium()", 1, true))
local last = assert(source:find("function FluxDefaultSettings.ScheduleRaidArenaFrameDefaultsPack", first, true))
local code = source:sub(first, last - 1)
local function migrationFixture(current, deferred, fail)
    local db, writes, queued = {}, 0, nil
    local write = {
        Get = function() return current end,
        Matches = function(_, value) return current == value end,
        CVar = function(_, value)
            writes = writes + 1
            if fail then return false end
            current = value
            return true
        end,
        Run = function(_, fn)
            if deferred then queued = fn; return false end
            return fn()
        end,
    }
    local env = { FluxUI_DB = db, FluxDefaultSettings = {},
        BlizzardSettings = { Write = write } }
    setmetatable(env, { __index = _G })
    assert(load(code, "nameplate size migration", "t", env))()
    return env, db, function() return writes end, function() return queued end,
        function() return current end
end

do
    local env, db, writes, _, value = migrationFixture("3")
    check(env.FluxDefaultSettings.EnsureNameplateSizeMedium() and value() == "2"
        and writes() == 1 and db.nameplateSizeDefaultV2,
        "old Large default changes to Medium once")
    env.FluxDefaultSettings.EnsureNameplateSizeMedium()
    check(writes() == 1, "completed migration does not replay")
end
do
    local env, db, writes = migrationFixture("4")
    check(env.FluxDefaultSettings.EnsureNameplateSizeMedium() and writes() == 0
        and db.nameplateSizeDefaultV2, "custom nameplate size is retained")
end
do
    local env, db, writes, queued, value = migrationFixture("3", true)
    check(not env.FluxDefaultSettings.EnsureNameplateSizeMedium()
        and not db.nameplateSizeDefaultV2 and writes() == 0,
        "deferred write does not mark migration complete")
    check(queued()() and value() == "2" and db.nameplateSizeDefaultV2,
        "deferred write finishes the migration")
end
do
    local env, db = migrationFixture("3", false, true)
    check(not env.FluxDefaultSettings.EnsureNameplateSizeMedium()
        and not db.nameplateSizeDefaultV2, "failed nameplate write remains retryable")
end

local nameplates = read("BlizzardSettings/Nameplates.lua")

do
    local expected = {
        nameplateShowAll = "1",
        nameplateShowEnemies = "1",
        nameplateShowEnemyMinions = "1",
        nameplateShowEnemyMinus = "1",
        nameplateShowFriendlyPlayers = "0",
        nameplateShowFriendlyPlayerMinions = "0",
        nameplateShowOnlyNameForFriendlyPlayerUnits = "0",
        nameplateUseClassColorForFriendlyPlayerUnitNames = "1",
        nameplateShowFriendlyNpcs = "0",
        nameplateShowSelf = "0",
        nameplateShowOffscreen = "0",
        nameplateSize = "2",
        nameplateAuraScale = "1",
        nameplateStyle = "2",
        nameplateDebuffPadding = "0",
        nameplateShowClassColor = "1",
        nameplateShowFriendlyClassColor = "0",
        UnitNameFriendlySpecialNPCName = "0",
        UnitNameHostleNPC = "0",
        UnitNameInteractiveNPC = "0",
        UnitNameNPC = "1",
        ShowQuestUnitCircles = "1",
        UnitNameNonCombatCreatureName = "1",
    }
    local bitfields = {
        { "nameplateInfoDisplay", "NamePlateInfoDisplay",
            { CurrentHealthPercent = true, CurrentHealthValue = true, RarityIcon = true } },
        { "nameplateCastBarDisplay", "NamePlateCastBarDisplay",
            { SpellName = true, SpellIcon = true, SpellTarget = true,
                HighlightImportantCasts = true, HighlightWhenCastTarget = true } },
        { "nameplateThreatDisplay", "NamePlateThreatDisplay",
            { Progressive = true, Flash = true, HealthBarColor = true } },
        { "nameplateEnemyNpcAuraDisplay", "NamePlateEnemyNpcAuraDisplay",
            { Buffs = true, Debuffs = true, CrowdControl = true } },
        { "nameplateEnemyPlayerAuraDisplay", "NamePlateEnemyPlayerAuraDisplay",
            { Buffs = true, Debuffs = true, LossOfControl = true } },
        { "nameplateFriendlyPlayerAuraDisplay", "NamePlateFriendlyPlayerAuraDisplay",
            { Buffs = true, Debuffs = true, LossOfControl = true } },
        { "nameplateSimplifiedTypes", "NamePlateSimplifiedType",
            { Minion = true, MinusMob = true, FriendlyPlayer = false, FriendlyNpc = false } },
        { "nameplateStackingTypes", "NamePlateStackType", { Enemy = true, Friendly = false } },
    }
    local values, bits, enum = { nameplateShowFriendlyRealmName = "1" }, {}, {
        NamePlateSize = { Medium = 2 },
        NamePlateStyle = { Block = 2 },
    }
    for key in pairs(expected) do values[key] = "-1" end
    for _, group in ipairs(bitfields) do
        local cvar, enumName, enabled = group[1], group[2], group[3]
        values[cvar], bits[cvar], enum[enumName] = "0", {}, { None = 0 }
        local index = 1
        for key, on in pairs(enabled) do
            bits[cvar][index] = not on
            enum[enumName][key] = index
            index = index + 1
        end
    end
    local function matches(key, value)
        return values[key] == nil or values[key] == tostring(value)
            or tonumber(values[key]) == tonumber(value)
    end
    local write = {
        Exists = function(key) return values[key] ~= nil end,
        Matches = matches,
        CVar = function(key, value)
            if matches(key, value) then return false end
            values[key] = tostring(value)
            return true
        end,
        Bit = function(key, index, enabled)
            if values[key] == nil or bits[key][index] == enabled then return false end
            bits[key][index] = enabled
            return true
        end,
        Notify = function() end,
    }
    local appearance = { countdownSize = 1.25 }
    local frame = { RegisterEvent = function() end, SetScript = function() end }
    local env = setmetatable({
        FluxUI_DB = { nameplateAppearance = appearance },
        Enum = enum,
        CreateFrame = function() return frame end,
        C_CVar = { GetCVarBitfield = function(key, index) return bits[key][index] end },
    }, { __index = _G })
    env._G = env
    local namespace = { Flux = { BlizzardSettings = { Write = write } } }
    assert(load(nameplates, "native nameplate preset", "t", env))("_FluxUI", namespace)
    local native = namespace.Flux.BlizzardSettings.Nameplates

    native.ApplyNow(false)
    for key, value in pairs(expected) do
        check(matches(key, value), "preset applies " .. key .. "=" .. value)
    end
    for _, group in ipairs(bitfields) do
        local cvar, enumName, enabled = group[1], group[2], group[3]
        for key, on in pairs(enabled) do
            check(bits[cvar][enum[enumName][key]] == on,
                "preset sets " .. cvar .. "." .. key .. " to " .. tostring(on))
        end
    end
    check(native.FindMismatch() == nil and values.nameplateShowFriendlyRealmName == "1",
        "preset verifies all owned values and preserves the unrelated realm-name setting")

    local stack = bits.nameplateStackingTypes
    local friendly = enum.NamePlateStackType.Friendly
    values.nameplateSize, values.nameplateAuraScale, stack[friendly] = "5", "0.9", true
    local function characterScope(key)
        return key == "nameplateSize" or key == "nameplateStackingTypes"
    end
    native.ApplyNow(false, characterScope)
    check(values.nameplateSize == "2" and values.nameplateAuraScale == "0.9"
        and stack[friendly] == false and native.FindMismatch(characterScope) == nil,
        "scoped character apply restores Medium and enemy-only stacking without changing account aura scale")

    local info = bits.nameplateInfoDisplay
    local percent, amount = enum.NamePlateInfoDisplay.CurrentHealthPercent, enum.NamePlateInfoDisplay.CurrentHealthValue
    local function infoOnly(key) return key == "nameplateInfoDisplay" end
    local chosen = { CurrentHealthPercent = false, CurrentHealthValue = false, OtherOption = true }
    appearance.healthText = chosen
    native.ApplyNow(false)
    check(info[percent] == false and info[amount] == false and native.FindMismatch() == nil
        and chosen.CurrentHealthPercent == false and chosen.CurrentHealthValue == false,
        "regular application and readback preserve the two explicit health choices")
    values.nameplateInfoDisplay = nil
    native.ResetHealthTextPreferences()
    check(chosen.CurrentHealthPercent == false and chosen.CurrentHealthValue == false,
        "an explicit reset preserves stored health choices when its native CVar is unavailable")
    values.nameplateInfoDisplay = "0"
    native.ResetHealthTextPreferences()
    native.ApplyNow(false, infoOnly)
    check(chosen.CurrentHealthPercent == nil and chosen.CurrentHealthValue == nil and chosen.OtherOption
        and appearance.countdownSize == 1.25 and info[percent] and info[amount]
        and native.FindMismatch(infoOnly) == nil,
        "explicit reset restores the native health preset and keeps other saved preferences")
end

do
    local frame, queued, writes = {}, {}, {}
    local values = { nameplateSelectedScale = "1.0", nameplateMinScale = "0.8", nameplateShowEnemies = "1" }
    local visibility = { nameplateShowEnemies = true }
    local zoom = {
        nameplateSelectedScale = { applied = "1", original = "1.35" },
        nameplateMinScale = { applied = "1", original = "0.65" },
    }
    local api = {
        Get = function(key) return values[key] end,
        Exists = function(key) return key == "nameplateInfoDisplay" or values[key] ~= nil end,
        Matches = function(key, desired)
            return values[key] == tostring(desired) or tonumber(values[key]) == tonumber(desired)
        end,
        Run = function(key, job) queued[key] = job end,
        CVar = function(key, value)
            values[key] = tostring(value)
            writes[key] = value
            return true
        end,
        Bit = function(key, index, enabled)
            writes[index] = enabled
            return true
        end,
    }
    local env = setmetatable({
        FluxUI_DB = { nameplateAppearance = { nameplateZoomBackup = zoom, combatVisibilityOwned = visibility } },
        Enum = { NamePlateInfoDisplay = { CurrentHealthPercent = 1, CurrentHealthValue = 2 } },
        CreateFrame = function()
            function frame:RegisterEvent() end
            function frame:UnregisterEvent() end
            function frame:SetScript(_, handler) self.handle = handler end
            return frame
        end,
    }, { __index = _G })
    env._G = env
    local namespace = { Flux = { BlizzardSettings = { Write = api } } }
    assert(load(nameplates, "published nameplate preferences", "t", env))("_FluxUI", namespace)
    frame.handle(frame, "PLAYER_LOGIN")
    check(queued.restoreNameplateSettings and not next(writes), "old nameplate ownership recovery uses the guarded writer")
    queued.restoreNameplateSettings()
    check(values.nameplateSelectedScale == "1.35" and values.nameplateMinScale == "0.8"
        and values.nameplateShowEnemies == "0" and not writes.nameplateMinScale,
        "recovery restores owned values and preserves a later change")
    local preferences = env.FluxUI_DB.nameplateAppearance
    check(not preferences.nameplateZoomBackup and not preferences.combatVisibilityOwned,
        "restored CVar ownership is cleared without resetting the profile")
    local native = namespace.Flux.BlizzardSettings.Nameplates
    native.ApplyHealthText()
    check(writes[1] and writes[2], "published native health readouts are enabled by default")
    preferences.healthText = { CurrentHealthPercent = false }
    native.ApplyHealthText()
    check(writes[1] == false and writes[2], "explicit nameplate health visibility survives native defaults")
    env.C_CVar = { GetCVarBitfield = function(_, index) return writes[index] end }
    local function characterCVar(cvar) return cvar == "nameplateInfoDisplay" end
    writes[1], writes[2] = true, false
    check(native.FindMismatch(characterCVar) == "nameplateInfoDisplay",
        "readback identifies a reverted character nameplate bitfield")
    native.ApplyNow(false, characterCVar)
    check(writes[1] == false and writes[2] == true and values.nameplateShowEnemies == "0"
        and native.FindMismatch(characterCVar) == nil,
        "scoped repair preserves configured health bits and account visibility")
end

print("raid and nameplate defaults: " .. checks .. " checks passed")
