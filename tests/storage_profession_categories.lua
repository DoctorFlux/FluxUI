-- Real saved profession observations classify inventory without FluxLogistics.
local export = setmetatable({FLUX_CHARACTER_RECIPE_FIXTURE_EXPORT = true}, {__index = _G})
local source = assert(loadfile("tests/character_recipe_cache.lua", "t", export))
if setfenv then setfenv(source, export) end
local boot = source()

for _, client in ipairs({"Retail", "Forever", "MoP", "Era", "Anniversary"}) do
    local legacy = client == "Era" or client == "Anniversary"
    for _, provider in ipairs({"builtin", "syndicator"}) do
        local _, st, env, professions, load = boot(client, false, provider == "syndicator")
        local db = st.installCostLedger()
        st.flux.Client = {branch = client == "Retail" and "live" or client == "Forever" and "forever" or "classic",
            expansion = client, isForever = client == "Forever"}
        st.inventory.Ledger = {
            GetCharacterIdentity = function(key) return key, key:match("^[^-]+"), "Realm" end,
            FoldRealm = function(value) return value:lower() end,
            GetCurrentRuleset = function() return "Realm" end,
        }
        local store = st.inventory.Store
        local function item(id) return {itemID = id, count = 1, link = "item:" .. id} end
        db.Characters = {
            ["Alice-Realm"] = {bank = {{slots = {item(200), item(203)}}}, details = {}},
            ["Banker-Realm"] = {details = {}},
        }
        store.GetCurrentCharacterName = function() return "Alice-Realm" end
        store.GetAllCharacters = function() return {"Alice-Realm", "Banker-Realm"} end
        store.GetCharacter = function(key) return db.Characters[key] end
        store.GetAllGuilds = function() return {} end
        st.inventory.GetSource = function() return provider end
        st.inventory.HasWarband = function() return false end
        local changed
        st.inventory.Notify = function(regions) changed = regions end
        load("Inventory/AccountInventory.lua")
        local account = st.flux.AccountInventory
        local bank = account.GetObservedCharacterID("Banker-Realm")
        local name, skill = legacy and "Alchimie" or "Alchemy", legacy and "Alchimie" or 171
        if legacy then env.GetTradeSkillLine = function() return name, 150, 300 end end
        if not legacy then
            st.recipeData[11].quality = true
            local read = env.C_TradeSkillUI.GetRecipeSchematic
            env.C_TradeSkillUI.GetRecipeSchematic = function(id)
                local schematic = read(id)
                if id == 11 then schematic.reagentSlotSchematics[1].reagents[2] = {itemID = 204} end
                return schematic
            end
        end
        assert(account.SetCategory("alchemy", {name = "Alchemy storage", destinations = {bank},
            include = {{profession = skill}}}))
        local before = account.Snapshot()
        assert(not account.ClassifyItem(200, "item:200"))

        assert(professions.ForceScanOpen() and changed and changed.professions)
        local observed = account.Snapshot(before, changed)
        assert(#account.Query(observed, {source = "bank", query = name}) == 1,
            "native profession facts classify the existing bank region after a profession pulse")
        assert(account.ClassifyItem(100, "item:100") == "alchemy")
        assert(legacy or account.ClassifyItem(1100, "item:1100") == "alchemy", "a quality output inherits the profession")
        assert(legacy or account.ClassifyItem(204, "item:204") == "alchemy", "a reagent option inherits the profession")
        local destination, reason = account.GetStorageDestination({itemID = 200, identity = "item:200"})
        assert(destination and destination.id == bank and reason == "alchemy")
        assert(professions.GetStorageProfessionIndex() == observed.professionIndex, "repeated views reuse the index")

        local saved = env.FluxInvDB
        local _, offline, offlineEnv, offlineProf = boot(client, false, provider == "syndicator", saved, "Other", true)
        local function unexpectedScan() error("storage indexing queried a live profession") end
        if legacy then offlineEnv.GetNumTradeSkills = unexpectedScan
        else offlineEnv.C_TradeSkillUI.GetRecipeInfo = unexpectedScan end
        assert(offlineProf.GetStorageProfessionIndex()[200][tostring(skill)] == name,
            "a reloaded account can classify known materials from another character")
        assert(not next(offline.bags) and offlineEnv.FluxInvDB.professions["Realm-Other"] == nil,
            "reading the fallback did not scan inventory or create a profession record")

        st.ids = {11, 12, 13}
        st.recipeData[13] = {name = "Potion C", output = 102, yield = 1, learned = true, mats = {{203, 1}}}
        if not legacy then st.recipeData[11].learned = false end
        changed = nil
        assert(professions.ForceScanOpen() and changed and changed.professions)
        local updated = account.Snapshot(observed, changed)
        assert(updated.professionIndex ~= observed.professionIndex and account.ClassifyItem(203, "item:203") == "alchemy")
        assert(legacy or not account.ClassifyItem(200, "item:200"), "an explicit modern unlearn retires the association")

        local companion = {[203] = {[171] = name}}
        assert(account.RegisterActions({version = 1, GetStorageProfessionIndex = function() return companion end}))
        assert(account.Snapshot().professionIndex == companion and account.ClassifyItem(203, "item:203") == "alchemy",
            "the companion stays authoritative and accepts a profession rule saved by the native view")
        if legacy then
            assert(account.SetCategory("alchemy", {name = "Alchemy storage", include = {{profession = 171}}}))
            assert(account.RegisterActions({version = 1}))
            env.GetTradeSkillLine = function() return "Alchemy", 150, 300 end
            assert(professions.ForceScanOpen() and account.ClassifyItem(203, "item:203") == "alchemy",
                "known Classic skill names retain numeric rules originally saved with the companion")
        end
    end
end
print("Native storage profession associations passed for five client families and both inventory providers.")
