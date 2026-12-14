local _, ns = ...
local Flux = ns.Flux
local Ledger = Flux.Inventory.Ledger
FluxBaganatorCompat = FluxBaganatorCompat or {}
local Compat = FluxBaganatorCompat

local attached = {}
local initialized, loadFrame

local function AvailableText(text)
    if type(text) == "string" and not (issecretvalue and issecretvalue(text)) then
        return text
    end
end

local function PlainName(text)
    return text:gsub("|A.-|a", ""):gsub("|T.-|t", ""):gsub("|c%x%x%x%x%x%x%x%x", "")
        :gsub("|r", ""):match("^%s*(.-)%s*$")
end

local function AddAlias(aliases, name, character)
    local prior = aliases[name]
    if prior == nil then
        aliases[name] = character
    elseif prior and (prior.id ~= character.id or prior.carried ~= character.carried) then
        aliases[name] = false
    end
end

local function ShowsGold(details)
    if details.show then return details.show.gold end
    return details.hidden ~= true
end

local function DisplayWallet(key, character, current)
    local account = Flux.AccountInventory
    local exchangeID = account and account.GetObservedCharacterID and account.GetObservedCharacterID(key, character.details)
    local wallet = Ledger.GetDisplayWallet
        and Ledger.GetDisplayWallet(exchangeID, character.money, current, nil, character.goldSeenAt) or character.money
    return wallet, exchangeID
end

local function ReadCharacterScope(accountWide)
    local syndicator = _G.Syndicator
    local api, utils = syndicator and syndicator.API, syndicator and syndicator.Utilities
    if not (api and api.GetAllCharacters and api.GetCharacter and api.GetCurrentCharacter
        and utils and utils.GetConnectedRealms and utils.GetGuildIcon) then return end
    local current = api.GetCurrentCharacter()
    local record = current and api.GetCharacter(current)
    if not (record and record.details) then return end

    local connected = {}
    if not accountWide then
        for _, realm in ipairs(utils.GetConnectedRealms()) do connected[realm] = true end
    end
    local client = Flux.Client
    local constants = _G.Baganator and _G.Baganator.Constants
    local applyFaction = (client and (client.isForever or client.isCamelot)) or (constants and constants.IsClassic)
    local faction = record.details.faction
    local aliases, carried, characters, realms = {}, 0, {}, {}
    for _, key in ipairs(api.GetAllCharacters()) do
        local character = api.GetCharacter(key)
        local details = character and character.details
        if details and ShowsGold(details) and (accountWide or (connected[details.realmNormalized]
            and (not applyFaction or details.faction == faction))) then
            local money = character.money
            if Ledger.IsMoney(money) then
                if carried then carried = carried + money end
                if accountWide then
                    characters[key] = character
                    local realm = AvailableText(details.realm)
                    if realm then realms[realm] = (realms[realm] or 0) + money end
                else
                    local name = AvailableText(details.character)
                    local identity = Ledger.GetCharacterIdentity(key, details)
                    if identity and name then
                        local wallet, exchangeID = DisplayWallet(key, character, key == current)
                        local row = { id = identity, carried = money, wallet = wallet, exchangeID = exchangeID }
                        AddAlias(aliases, name, row)
                        AddAlias(aliases, name .. "-" .. details.realmNormalized, row)
                    end
                end
            else
                carried = nil
            end
        end
    end
    return { aliases = aliases, guildIcon = utils.GetGuildIcon(), carried = carried, api = api,
        connected = connected, applyFaction = applyFaction, faction = faction,
        accountWide = accountWide, characters = characters, realms = realms, current = current }
end

local function FormatBaganatorGold(gold, amount, source, estimated)
    local formatted = gold:FormatProjectedMoney(amount, source, estimated)
    -- Match Baganator's coin texture spacing.
    return (formatted:gsub("0:0:2:0", "12"):gsub("|T", " |T"))
end

local function ReadStockTotal(scope, warband)
    local api, carried = scope.api, scope.carried
    if not (carried and warband and api.GetAllGuilds and api.GetGuild) then return end
    local total = carried + warband
    for _, key in ipairs(api.GetAllGuilds()) do
        local guild = api.GetGuild(key)
        local details = guild and guild.details
        if not details then return end
        if (scope.accountWide and ShowsGold(details)) or (not scope.accountWide and scope.connected[details.realm]
            and details.show and details.show.gold and (not scope.applyFaction or details.faction == scope.faction)) then
            local money = guild.money
            if not Ledger.IsMoney(money) then return end
            total = total + money
        end
    end
    return total
end

local function UpdateStockAmount(gold, cell, total, extra, estimated)
    if not (cell and total) then return end
    local native = AvailableText(cell:GetText())
    if not native then return end
    local color, stock = native:match("^(|c%x%x%x%x%x%x%x%x)(.*)|r$")
    -- Change a sum only when the documented provider scope reproduces it.
    if (stock or native) ~= FormatBaganatorGold(gold, total) then return end
    local amount = FormatBaganatorGold(gold, total + extra, nil, estimated)
    cell:SetText(color and (color .. amount .. "|r") or amount)
end

local function IsLiveOwner(widget)
    local tooltip = _G.GameTooltip
    return tooltip and tooltip:IsShown() and tooltip:IsOwned(widget.Money)
        and (not widget.IsVisible or widget:IsVisible())
end

local function EnhanceRows(gold, tooltip)
    local scope = ReadCharacterScope()
    local guildIcon = scope and AvailableText(scope.guildIcon)
    if not guildIcon or guildIcon == "" then return end
    local name = tooltip:GetName()
    if not name then return end
    local extra, projected, earliest, estimate, changed = 0, {}
    -- The heading and leading blank line belong to Baganator. The following
    -- labels use the character name with an optional normalized realm suffix.
    for index = 3, tooltip:NumLines() do
        local left = _G[name .. "TextLeft" .. index]
        local right = _G[name .. "TextRight" .. index]
        local label = left and AvailableText(left:GetText())
        if label and right and right:IsShown() and not label:find(guildIcon, 1, true) then
            local character = scope.aliases[PlainName(label)]
            if character and not projected[character.id] then
                projected[character.id] = true
                local amount, source, estimated, deadline = gold:ProjectCharacterMoney(character.wallet, character.id, character.exchangeID)
                if source or amount ~= character.carried then
                    right:SetText(FormatBaganatorGold(gold, amount, source, estimated))
                    extra = extra + amount - character.carried
                    estimate = estimate or estimated
                    changed = true
                end
                if deadline and (not earliest or deadline < earliest) then earliest = deadline end
            end
        end
    end
    if extra ~= 0 then
        UpdateStockAmount(gold, _G[name .. "TextRight1"], ReadStockTotal(scope, 0), extra, estimate)
    end
    if changed then tooltip:Show() end
    return earliest
end

local function ReadWarbandGold(api)
    local warband = api.GetWarband and api.GetWarband(1)
    if not warband or (warband.details and not warband.details.gold) then return 0 end
    local amount = warband.money or 0
    if Ledger.IsMoney(amount) then return amount end
end

local function UpdateRealmRows(gold, tooltipName, realms, changes, warband)
    if not warband then return end
    local order = {}
    for realm in pairs(realms) do order[#order + 1] = realm end
    table.sort(order)
    -- Baganator draws its heading and blank, then optional Warband and blank.
    local offset = warband > 0 and 4 or 2
    for index, realm in ipairs(order) do
        local change = changes[realm]
        if change then
            local line = offset + index
            local left = _G[tooltipName .. "TextLeft" .. line]
            local label = left and AvailableText(left:GetText())
            if label and label:find(realm, 1, true) then
                UpdateStockAmount(gold, _G[tooltipName .. "TextRight" .. line], realms[realm], change.extra, change.estimated)
            end
        end
    end
end

local function EnhanceAccountRows(gold, tooltip)
    local scope = ReadCharacterScope(true)
    if not scope then return end
    local rows, changes = {}, {}
    local extra, earliest, estimated = 0
    local keys = Ledger.IndexGoldCharacters(scope.characters, true, scope.current)
    for id, key in pairs(keys) do
        local character = scope.characters[key]
        local details = character.details
        local wallet, exchangeID = DisplayWallet(key, character, key == scope.current)
        local amount, source, estimate, deadline = gold:ProjectCharacterMoney(wallet, id, exchangeID)
        if source or amount ~= character.money then
            local realm = AvailableText(details.realm)
            local name = AvailableText(details.character) or key
            if realm then
                name = name .. " - " .. realm
                local change = changes[realm]
                if not change then
                    change = { extra = 0 }
                    changes[realm] = change
                end
                change.extra = change.extra + amount - character.money
                change.estimated = change.estimated or estimate
            end
            rows[#rows + 1] = { name = name, id = id, text = FormatBaganatorGold(gold, amount, source, estimate) }
            extra = extra + amount - character.money
            estimated = estimated or estimate
        end
        if deadline and (not earliest or deadline < earliest) then earliest = deadline end
    end
    if #rows == 0 then return end

    local tooltipName = tooltip:GetName()
    if tooltipName then
        local warband = ReadWarbandGold(scope.api)
        UpdateStockAmount(gold, _G[tooltipName .. "TextRight1"], ReadStockTotal(scope, warband), extra, estimated)
        UpdateRealmRows(gold, tooltipName, scope.realms, changes, warband)
    end
    table.sort(rows, function(a, b)
        if a.name == b.name then return a.id < b.id end
        return a.name < b.name
    end)
    tooltip:AddLine(" ")
    for _, row in ipairs(rows) do tooltip:AddDoubleLine(row.name, row.text, 1, 1, 1, 1, 1, 1) end
    tooltip:Show()
    return earliest
end

local function Attach(widget)
    local button = widget and widget.MoneyButton
    if not (button and widget.Money and button.HookScript and button.GetScript) or attached[button] then return end
    local stockEnter = button:GetScript("OnEnter")
    if not stockEnter then return end
    attached[button] = true

    local active, modifier, stockRender
    local Refresh

    local function Stop()
        local gold = _G.FluxGoldLedger
        if gold then gold:StopTrackingTooltip(widget.Money) end
    end

    local function Enhance()
        local gold = _G.FluxGoldLedger
        if not (gold and active and IsLiveOwner(widget)) then
            Stop()
            return
        end
        local deadline
        if IsShiftKeyDown and IsShiftKeyDown() then
            deadline = EnhanceAccountRows(gold, GameTooltip)
        else
            deadline = EnhanceRows(gold, GameTooltip)
        end
        gold:TrackTooltip(widget.Money, Refresh, deadline)
    end

    local function AfterModifier(_, event)
        if event == "MODIFIER_STATE_CHANGED" then Enhance() end
    end

    local function HookModifier()
        if not modifier and widget.GetChildren then
            for _, child in ipairs({ widget:GetChildren() }) do
                if child ~= button and child.IsEventRegistered and child.HookScript and child.GetScript
                    and child:IsEventRegistered("MODIFIER_STATE_CHANGED") then
                    modifier = child
                    break
                end
            end
        end
        -- Stock OnEnter installs a fresh OnEvent script and clears script hooks.
        if modifier then
            stockRender = modifier:GetScript("OnEvent")
            modifier:HookScript("OnEvent", AfterModifier)
        end
    end

    Refresh = function(anchor)
        if not active or anchor ~= widget.Money or not IsLiveOwner(widget) then
            Stop()
            return
        end
        -- Start from fresh stock text so collection, rollover and provider
        -- changes are applied once. The existing hover owns the modifier frame.
        if stockRender then
            stockRender(modifier, "MODIFIER_STATE_CHANGED")
        else
            stockEnter(button)
            HookModifier()
        end
        Enhance()
    end

    button:HookScript("OnEnter", function()
        active = true
        HookModifier()
        Enhance()
    end)

    local function Leave()
        active = false
        Stop()
    end
    button:HookScript("OnLeave", Leave)
    button:HookScript("OnHide", Leave)
end

local function Discover(entry)
    if not entry or entry.regionType ~= "ButtonFrame" then return end
    local view = entry.region
    if not view then return end
    Attach(view.CurrencyWidget)
    Attach(view.Character and view.Character.CurrencyWidget)
end

function Compat.InitGoldTooltip()
    if initialized then return true end
    local baganator = _G.Baganator
    local skins = baganator and baganator.API and baganator.API.Skins
    if not skins then return end
    initialized = true
    if skins.RegisterListener then skins.RegisterListener(Discover) end
    local frames = skins.GetAllFrames and skins.GetAllFrames()
    for _, entry in ipairs(frames or {}) do Discover(entry) end
    if loadFrame then
        loadFrame:UnregisterEvent("ADDON_LOADED")
        loadFrame:SetScript("OnEvent", nil)
        loadFrame = nil
    end
    return true
end

-- Gold hover can be ready before the deferred Baganator feature initializer.
if not Compat.InitGoldTooltip() and CreateFrame
    and (not C_AddOns or not C_AddOns.DoesAddOnExist or C_AddOns.DoesAddOnExist("Baganator")) then
    loadFrame = CreateFrame("Frame")
    loadFrame:RegisterEvent("ADDON_LOADED")
    loadFrame:SetScript("OnEvent", function(_, _, name)
        if name == "Baganator" then Compat.InitGoldTooltip() end
    end)
end
