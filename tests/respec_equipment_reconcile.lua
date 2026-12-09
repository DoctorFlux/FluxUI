-- Replays the registered EquipmentSets frame with actual Respec owners.
-- The optional second argument selects an alternate EquipmentSets source for baseline replay.
local root = arg[1] or "."
local source = arg[2] or (root .. "/Respec/FluxRespec_EquipmentSets.lua")
local checks = 0

local function check(condition, message)
    checks = checks + 1
    assert(condition, message)
end

local function loadIn(path, env)
    local chunk, failure
    if setfenv then
        chunk, failure = loadfile(path)
        if chunk then setfenv(chunk, env) end
    else
        chunk, failure = loadfile(path, "t", env)
    end
    assert(chunk, failure)()
end

local function boot(setCount, profileCount)
    local state = {
        metadata = 0, nameReads = 0, idReads = 0, writes = 0, refresh = 0,
        revision = 0, events = {}, names = {}, ids = {}, profiles = {}, owners = {},
    }
    local env = setmetatable({}, { __index = _G })
    env._G = env
    local presets = { activePreset = "default", presets = {} }
    local store = { profiles = state.profiles }
    env._FluxUI_CharSavedVars = { equipmentPresets = presets }
    env.FluxRespec = {
        GetStore = function() return store end,
        Compat = { CanUseEquipmentSets = function() return not state.unsupported end },
        RenameProfile = function(oldName, newName, skipNative)
            check(skipNative, "reconciliation renames locally without writing the native set")
            store.profiles[newName], store.profiles[oldName] = store.profiles[oldName], nil
            return true
        end,
        Fire = function(event) state.events[event] = (state.events[event] or 0) + 1 end,
        UI = { Refresh = function() state.refresh = state.refresh + 1 end },
    }
    env.CreateFrame = function()
        local frame = { events = {} }
        state.frame = frame
        function frame:RegisterEvent(event) self.events[event] = true end
        function frame:SetScript(key, fn) self[key] = fn end
        return frame
    end
    local function icon(id) return 1000 + state.revision * 30 + id end
    env.C_EquipmentSet = {
        UseEquipmentSet = function() state.writes = state.writes + 1 end,
        GetEquipmentSetIDs = function()
            state.idReads = state.idReads + 1
            return state.ids
        end,
        GetEquipmentSetInfo = function(id)
            state.metadata = state.metadata + 1
            if state.beforeInfo then state.beforeInfo(id) end
            if state.throwID == id then error("modeled native failure") end
            local name = state.names[id]
            if name then return name, icon(id), id, false, 1, 0, 1, 0, 0 end
        end,
        GetEquipmentSetID = function(name)
            state.nameReads = state.nameReads + 1
            for id, setName in pairs(state.names) do
                if setName == name then return id end
            end
        end,
    }
    loadIn(root .. "/Respec/FluxRespec_Includes.lua", env)
    loadIn(root .. "/Respec/FluxRespec_EquipmentPresets.lua", env)
    loadIn(source, env)
    state.sets = env.FluxRespec.EquipmentSets
    state.fire = function(event)
        assert(state.frame.events[event], event)
        state.frame.OnEvent(state.frame, event)
    end

    local formatName = "Set%0" .. (state.sets.NameMaxLetters() - 3) .. "d"
    local function addOwner(owners, name, id, preset)
        local link = { id = id, name = state.names[id], managed = true }
        local mask = { [1] = false }
        local equipment = { [1] = { itemID = 3000 + id } }
        local owner = { equipment = equipment }
        if preset then
            owner.blizzardSet, owner.equipmentSlots = link, mask
        else
            owner.includes = { blizzardSet = link, equipmentSlots = mask }
        end
        owners[name] = owner
        local record = { owner = owner, link = link, mask = mask, equipment = equipment, id = id, name = name }
        state.owners[#state.owners + 1] = record
        return record
    end
    for id = 0, setCount - 1 do
        local name = formatName:format(id)
        state.names[id], state.ids[#state.ids + 1] = name, id
        addOwner(presets.presets, name, id, true)
    end
    for index = 1, profileCount do
        local id = (index - 1) % setCount
        local name = state.names[id] .. " profile " .. index
        local record = addOwner(state.profiles, name, id, false)
        state.profile = state.profile or record
    end
    state.icon = icon
    state.presets = presets.presets
    return state
end

local change = "EQUIPMENT_SETS_CHANGED"
local synced = "EQUIPMENT_SETS_SYNCED"

local state = boot(2, 1)
local profile = state.profile
local sets = state.sets
local customResult = select("#", sets.ResolveId(profile.owner, profile.name, true))
check(customResult == 1, "public ResolveId result stays single-valued")
check(sets.ResolveId(profile.owner, profile.name, true) == 0, "zero is a valid native set ID")
check(select("#", sets.ResolveId(nil)) == 1, "public nil result stays single-valued")
state.metadata = 0
state.fire(change)
check(profile.owner.icon == state.icon(0), "linked profile uses current native icon")
check(state.events[synced] == 1 and state.refresh == 1, "native event emits and refreshes once")
check(state.metadata == 5, "one fresh metadata read per existing link plus two native imports")

state.revision = 2
state.fire("PLAYER_ENTERING_WORLD")
check(profile.owner.icon == state.icon(0), "world entry independently rereads icon")
check(state.events[synced] == 2 and state.refresh == 1, "world entry dispatch matches prior behavior")
profile.link.id = 99
state.throwID = 99
state.revision = 3
state.fire(change)
check(profile.link.id == 0 and not profile.link.managed, "failed old ID is adopted by truncated name")
check(profile.owner.icon == state.icon(0) and state.nameReads == 1, "adopted ID metadata is read")

local realResolve = sets.ResolveId
local calls = 0
sets.ResolveId = function(owner, label, adopt)
    if owner == profile.owner then
        calls = calls + 1
        check(label == profile.name and adopt == true, "custom resolver arguments")
        return 1, { name = "fake", icon = 1 }
    end
    return realResolve(owner, label, adopt)
end
state.fire(change)
check(calls == 1 and profile.link.id == 1 and profile.owner.icon == state.icon(1), "custom resolver still drives a fresh metadata lookup")
check(state.profiles[state.names[1]] == profile.owner, "native rename reconciles to the Flux profile store")

state = boot(2, 1)
profile = state.profile
state.sets.ImportBlizzardAsPresets = function() return 0 end
state.beforeInfo = function(id)
    state.beforeInfo = nil
    check(id == 0, "reads the current linked ID first")
    profile.link.id = 1
end
state.fire(change)
check(profile.link.id == 1 and profile.owner.icon == state.icon(1), "changed link identity uses fresh metadata")

state = boot(2, 1)
profile = state.profile
profile.link.id = 99
state.profiles[profile.name] = nil
state.profiles["Unavailable"] = profile.owner
state.fire(change)
check(profile.link.id == nil and profile.link.name == nil, "missing linked equipment set clears saved native fields")
state.unsupported = true
local reads = state.metadata
state.fire(change)
check(state.metadata == reads and state.events[synced] == 1 and state.refresh == 2, "unsupported set API still takes same UI refresh path")
check(state.writes == 0, "read-only reconcile never equips")
print(("Respec equipment reconciliation: %d checks PASS"):format(checks))
