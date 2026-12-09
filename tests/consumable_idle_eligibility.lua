-- Replay settled and changing selection against the actual consumables module.
local sourcePath = arg[1] or "ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua"
local before = arg[2] == "--before"
local checks = 0
local function check(value, message)
    checks = checks + 1
    assert(value, message)
end

for _, client in ipairs({ "retail", "forever", "classic", "era", "anniversary" }) do
    local counts, buffs, cooldowns = {}, {}, {}
    local bagReads, buffReads, cooldownReads = 0, 0, 0
    local now = 100
    local activeBuff = { expirationTime = 2000 }
    local expiringBuff = { expirationTime = 400 }
    local items = {}
    local env = setmetatable({
        SlashCmdList = {},
        GetTime = function() return now end,
        CreateFrame = function()
            return { RegisterEvent = function() end, SetScript = function() end }
        end,
    }, { __index = _G })
    env._G = env
    local function readCooldown(itemID)
        cooldownReads = cooldownReads + 1
        return cooldowns[itemID] or 0
    end
    if client == "retail" or client == "forever" or client == "classic" then
        env.C_Item = { GetItemCooldown = function(itemID)
            return { startTime = now, duration = readCooldown(itemID), isEnabled = true }
        end }
    elseif client == "anniversary" then
        env.C_Container = { GetItemCooldown = function(itemID)
            return { startTime = now, duration = readCooldown(itemID) }
        end }
    else
        env.GetItemCooldown = function(itemID)
            return now, readCooldown(itemID), 1
        end
    end
    assert(loadfile(sourcePath, "t", env))("_FluxUI", {})
    local cons = env.FluxNCConsumables
    cons.GetItems = function() return items end
    cons.GetItemCount = function(id)
        bagReads = bagReads + 1
        return counts[id] or 0
    end
    cons.FindBuffForItem = function(id)
        buffReads = buffReads + 1
        return buffs[id]
    end
    cons.GetRefreshThreshold = function() return 300 end
    cons.IsChronoboonItem = function() return false end
    cons.IsWeaponEnchantItem = function(id) return id == 1 end
    cons.GetWeaponEnchantSlot = function() return 16 end
    cons.HasSuperchargedChronoboonInBags = function() return false end

    for id = 1, 40 do
        items[id], counts[id], buffs[id] = id, 1, activeBuff
    end
    for _ = 1, 12 do
        check(cons.GetFirstEligibleItem() == nil, client .. " all 40 buffs are above threshold")
    end
    local expected = before and 960 or 480
    check(bagReads == expected and buffReads == expected and cooldownReads == 480,
        client .. " 12 settled passes read each decision input at its expected count")

    items = { 1, 2, 3, 4 }
    buffs[2], buffs[3], buffs[4] = expiringBuff, nil, nil
    cooldowns[2], cooldowns[3], cooldowns[4] = 30, 10, 60
    local item, buff = cons.GetFirstEligibleItem()
    check(item == 3 and buff == nil, client .. " ready item at the strict 10-second edge wins over an earlier cooled item")
    counts[3] = 0
    item, buff = cons.GetFirstEligibleItem()
    check(item == 2 and buff == expiringBuff, client .. " first eligible cooled item retains its existing buff")
    counts[2] = 0
    item, buff = cons.GetFirstEligibleItem()
    check(item == 4 and buff == nil, client .. " absent stack and active enchant leave the later cooled choice")
    buffs[1] = expiringBuff
    item, buff = cons.GetFirstEligibleItem()
    check(item == 1 and buff == expiringBuff, client .. " exact refresh threshold promotes the ready weapon enchant")
    cons.GetWeaponEnchantSlot = function() return nil end
    check(cons.GetFirstEligibleItem() == 4, client .. " incompatible weapon restores the cooldown fallback")
    check(not cons.IsItemEligible(4, false) and cons.IsItemEligible(4, true),
        client .. " direct caller can still ignore or honor cooldown")
    check(select("#", cons.IsItemEligible(4, true)) == 2, client .. " public return shape stays unchanged")
end

print(("PASS consumable idle eligibility: %d checks; five client models; settled bag/buff reads per model %d/%d")
    :format(checks, before and 960 or 480, before and 960 or 480))
