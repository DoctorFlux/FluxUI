-- Account gold presentation. Inventory owns money observations and provider handoff.
local _, ns = ...
local Inv = ns.Flux.Inventory
local Ledger = Inv.Ledger
local L = ns.FluxOptionsLocale or {}
L.GOLD_IN_MAIL = L.GOLD_IN_MAIL or "Mail"


_G.FluxGoldLedger = _G.FluxGoldLedger or {}
local G = _G.FluxGoldLedger
local TOOLTIP_LIMIT = 12
local tooltipAnchor, tooltipRefresh, tooltipTimer, tooltipDeadline, tooltipHideHooked

local function Useful(value)
    return type(value) == "string" and value ~= "" and value ~= "?"
end

function G:FormatCopper(copper)
    copper = tonumber(copper) or 0
    if copper < 0 then
        copper = 0
    end
    if type(_G.GetMoneyString) == "function" then
        local ok, text = pcall(_G.GetMoneyString, copper, true)
        if ok and text and text ~= "" then
            return text
        end
    end
    local gold = math.floor(copper / 10000)
    local silver = math.floor((copper % 10000) / 100)
    local c = math.floor(copper % 100)
    if gold > 0 and type(_G.BreakUpLargeNumbers) == "function" then
        gold = BreakUpLargeNumbers(gold)
    end
    return tostring(gold) .. "g " .. tostring(silver) .. "s " .. tostring(c) .. "c"
end

local function ObservedGold(exchangeID, id)
    if Inv.PendingGold then return Inv.PendingGold.GetObservedGold(exchangeID, id) end
    return 0
end

function G:ProjectCharacterMoney(carry, id, exchangeID)
    local mail, deadline, estimate = ObservedGold(exchangeID, id)
    return carry + mail, mail > 0 and L.GOLD_IN_MAIL or nil, estimate, deadline
end

function G:FormatProjectedMoney(copper, label, estimated)
    local amount = self:FormatCopper(copper)
    if estimated then amount = "~" .. amount end
    if label then amount = amount .. "  " .. label end
    return amount
end

local function IsRetailProject()
    return _G.WOW_PROJECT_ID == _G.WOW_PROJECT_MAINLINE
end

local RACE_ATLAS_CORR = {
    scourge = "undead",
    zandalaritroll = "zandalari",
    highmountaintauren = "highmountain",
    lightforgeddraenei = "lightforged",
    earthendwarf = "earthen",
    harronir = "haranir",
}

local function ClassFileNorm(classFile)
    if not Useful(classFile) then
        return nil
    end
    local s = tostring(classFile)
    if _G.RAID_CLASS_COLORS and RAID_CLASS_COLORS[s:upper()] then
        return s:upper()
    end
    return s
end

local function ClassColorWrapName(name, classFile)
    name = tostring(name or "?")
    classFile = ClassFileNorm(classFile)
    if not classFile then
        return "|cFFFFFFFF" .. name .. "|r"
    end
    if _G.C_ClassColor and C_ClassColor.GetClassColor then
        local ok, c = pcall(C_ClassColor.GetClassColor, classFile)
        if ok and c and c.WrapTextInColorCode then
            local wrapped = c:WrapTextInColorCode(name)
            if type(wrapped) == "string" and wrapped ~= "" then
                return wrapped
            end
        end
    end
    local color = (_G.CUSTOM_CLASS_COLORS and CUSTOM_CLASS_COLORS[classFile])
        or (_G.RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile])
    if color and type(color.colorStr) == "string" and color.colorStr ~= "" then
        local s = color.colorStr
        if s:sub(1, 2) == "|c" then
            return s .. name .. "|r"
        end
        if s:len() == 8 then
            return "|c" .. s .. name .. "|r"
        end
        if s:len() == 6 then
            return "|cFF" .. s .. name .. "|r"
        end
    end
    return "|cFFFFFFFF" .. name .. "|r"
end

local function ClassIconMarkup(classFile)
    classFile = ClassFileNorm(classFile)
    if not classFile then
        return ""
    end
    if IsRetailProject() then
        return string.format("|A:groupfinder-icon-class-%s:14:14|a", string.lower(classFile))
    end
    local coords = _G.CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[classFile]
    if coords then
        return string.format(
            "|TInterface/TargetingFrame/UI-Classes-Circles:0:0:0:0:256:256:%.3f:%.3f:%.3f:%.3f|t",
            coords[1] * 256,
            coords[2] * 256,
            coords[3] * 256,
            coords[4] * 256
        )
    end
    return ""
end

local function RaceIconMarkup(raceFile, sex)
    if not Useful(raceFile) then
        return ""
    end
    local race = tostring(raceFile):gsub("%s+", "")
    race = RACE_ATLAS_CORR[string.lower(race)] or string.lower(race)
    local gender = ({ "unknown", "male", "female" })[tonumber(sex) or 2] or "male"
    local prefix = IsRetailProject() and "raceicon128" or "raceicon"
    return string.format("|A:%s-%s-%s:14:14|a", prefix, race, gender)
end

local function LeftText(row)
    return RaceIconMarkup(row.raceFile, row.sex)
        .. ClassIconMarkup(row.classFile)
        .. ClassColorWrapName(row.name or "?", row.classFile)
end

local function BuildRows(inScope, skipZero, includePending)
    local account = ns.Flux.AccountInventory
    local exchange = inScope and account and account.CreateExchangePolicy and account.CreateExchangePolicy()
    local rows = Ledger.GetGoldRows(not inScope, exchange)
    local api = _G.FLUX_API
    local accountWide = not exchange and api and api.useAccountWideGoldLedger == true or false
    local _, name, realm = Inv.Store.GetCharacterFullName()
    local faction = UnitFactionGroup("player")
    local warband = inScope and Inv.HasWarband() and Ledger.GetWarbandMoney() or nil
    local total, connected = warband or 0, nil
    local estimated
    if inScope and not exchange and not accountWide then
        connected = { [Ledger.FoldRealm(realm)] = true }
        for _, member in ipairs(Inv.Store.GetConnectedRealms()) do
            connected[Ledger.FoldRealm(member)] = true
        end
        local ruleset = Ledger.GetCurrentRuleset()
        if ruleset then connected[Ledger.FoldRealm(ruleset)] = true end
    end

    local filtered = {}
    for _, row in ipairs(rows) do
        local rowFaction = row.faction
        local sameFaction = not rowFaction or not faction or rowFaction == faction
            or rowFaction == "Neutral" or faction == "Neutral"
        if not connected or row.isCurrent or (sameFaction and connected[Ledger.FoldRealm(row.realmN)]) then
            if includePending then
                row.projected, row.pendingLabel, row.estimated, row.deadline = G:ProjectCharacterMoney(row.m, row.key, row.exchangeID)
            elseif inScope then
                row.projected = row.m + ObservedGold(row.exchangeID)
            end
            local amount = row.projected or row.m
            if not skipZero or amount > 0 then
                total = total + amount
                estimated = estimated or row.estimated
                filtered[#filtered + 1] = row
            end
        end
    end
    return filtered, total, accountWide, name, realm, faction, warband, estimated, exchange ~= nil and exchange ~= false
end

local function SortByMoney(a, b)
    local first, second = a.projected or a.m, b.projected or b.m
    if first ~= second then return first > second end
    return a.key < b.key
end

local function CancelTooltipDeadline()
    if tooltipTimer then
        tooltipTimer:Cancel()
    end
    tooltipTimer, tooltipDeadline = nil, nil
end

local function CloseTooltip()
    CancelTooltipDeadline()
    tooltipAnchor, tooltipRefresh = nil, nil
end

local function RefreshTooltip()
    if tooltipAnchor and GameTooltip:IsShown() and GameTooltip:IsOwned(tooltipAnchor) then
        tooltipRefresh(tooltipAnchor)
    else
        CloseTooltip()
    end
end

local function ArmTooltipDeadline(deadline)
    if deadline == tooltipDeadline then return end
    CancelTooltipDeadline()
    if not (deadline and C_Timer and C_Timer.NewTimer and GetServerTime) then return end
    -- The whole tooltip shares a single wake-up at the earliest visible change.
    tooltipDeadline = deadline
    tooltipTimer = C_Timer.NewTimer(math.max(deadline - GetServerTime(), 0.05), function()
        tooltipTimer, tooltipDeadline = nil, nil
        RefreshTooltip()
    end)
end

function G:TrackTooltip(anchor, refresh, deadline)
    if not tooltipHideHooked and GameTooltip.HookScript then
        GameTooltip:HookScript("OnHide", CloseTooltip)
        tooltipHideHooked = true
    end
    tooltipAnchor, tooltipRefresh = anchor, refresh
    ArmTooltipDeadline(deadline)

end

function G:StopTrackingTooltip(anchor)
    if tooltipAnchor == anchor then CloseTooltip() end
end

local function RefreshAccountGold(anchor)
    G:ShowAccountGoldTooltip(anchor)
end

function G:ShowAccountGoldTooltip(anchor)
    if not anchor or not GameTooltip or not GameTooltip.SetOwner then return end
    local rows, total, accountWide, _, _, _, warband, estimated, mailScoped = BuildRows(true, true, true)
    table.sort(rows, SortByMoney)

    GameTooltip:SetOwner(anchor, "ANCHOR_RIGHT", 0, 0)
    GameTooltip:ClearLines()
    GameTooltip:SetText("Account gold (FluxUI)", 0.8, 0.75, 0.3)
    local scope = mailScoped and "Characters you can mail (saved gold)"
        or accountWide and "All characters on this account (saved gold)"
        or "Connected realm + your faction (saved gold)"
    GameTooltip:AddLine(scope, 0.5, 0.55, 0.6, true)
    local deadline
    for i = 1, math.min(#rows, TOOLTIP_LIMIT) do
        local row = rows[i]
        local label = LeftText(row)
        if accountWide and row.realm then label = label .. " (" .. row.realm .. ")" end
        GameTooltip:AddDoubleLine(label, self:FormatProjectedMoney(row.projected, row.pendingLabel, row.estimated), 1, 1, 1, 1, 1, 1)
        if row.deadline and (not deadline or row.deadline < deadline) then deadline = row.deadline end
    end
    if #rows > TOOLTIP_LIMIT then
        local remaining, remainingEstimated = 0, nil
        for i = TOOLTIP_LIMIT + 1, #rows do
            local row = rows[i]
            remaining = remaining + row.projected
            remainingEstimated = remainingEstimated or row.estimated
            if row.deadline and (not deadline or row.deadline < deadline) then deadline = row.deadline end
        end
        GameTooltip:AddDoubleLine(("%d more characters"):format(#rows - TOOLTIP_LIMIT),
            self:FormatProjectedMoney(remaining, nil, remainingEstimated))
    end
    if warband then GameTooltip:AddDoubleLine("Warband bank", self:FormatCopper(warband)) end
    GameTooltip:AddDoubleLine("Total", self:FormatProjectedMoney(total, nil, estimated), 1, 0.82, 0, 1, 0.82, 0)
    if GameTooltip.SetMinimumWidth then GameTooltip:SetMinimumWidth(200) end
    GameTooltip:Show()
    self:TrackTooltip(anchor, RefreshAccountGold, deadline)
end

function G:GetSummedContext()
    local rows, total, accountWide, name, realm, faction = BuildRows(true, true)
    return total, #rows, realm, faction, accountWide, name
end

function G:GetSortedRowsInScope()
    local rows, total = BuildRows(true, false)
    table.sort(rows, SortByMoney)
    local out = {}
    for i, row in ipairs(rows) do
        local amount = row.projected or row.m
        out[i] = {m = amount, name = row.name, realm = row.realm, n = amount, k = row.key}
    end
    return out, total
end

local COIN_BUTTON_KEYS = { "GoldButton", "SilverButton", "CopperButton" }

-- Forever's gamepad bag is Blizzard's alone.
local function ForeverGamepadUI()
    return _G.FluxUI_IsForeverGamepadUI and _G.FluxUI_IsForeverGamepadUI() or false
end

function G:AttachBagMoneyTooltip(moneyFrame)
    if not moneyFrame or moneyFrame.FluxLedgerHooked or ForeverGamepadUI() then
        return
    end
    moneyFrame.FluxLedgerHooked = true
    local function showLedger(anchor)
        if ForeverGamepadUI() then
            return
        end
        G:ShowAccountGoldTooltip(anchor)
    end
    local function hideLedger()
        if GameTooltip and GameTooltip.Hide then
            pcall(GameTooltip.Hide, GameTooltip)
        end
    end
    local function hookButton(button)
        if not button or button.FluxLedgerBtn or not button.HookScript then
            return
        end
        button.FluxLedgerBtn = true
        button:HookScript("OnEnter", showLedger)
        button:HookScript("OnLeave", hideLedger)
    end
    hookButton(moneyFrame)
    for i = 1, #COIN_BUTTON_KEYS do
        hookButton(moneyFrame[COIN_BUTTON_KEYS[i]])
    end
    local name = moneyFrame.GetName and moneyFrame:GetName()
    if name then
        for i = 1, #COIN_BUTTON_KEYS do
            hookButton(_G[name .. COIN_BUTTON_KEYS[i]])
        end
    end
    if moneyFrame.GetChildren then
        local kids = { moneyFrame:GetChildren() }
        for i = 1, #kids do
            local kid = kids[i]
            local kidName = kid and kid.GetName and kid:GetName() or ""
            if kidName:find("Gold", 1, true) or kidName:find("Silver", 1, true) or kidName:find("Copper", 1, true) then
                hookButton(kid)
            end
        end
    end
end

local function FluxOwnsBagGold()
    if ForeverGamepadUI() then return false end
    if not (_G.FluxUI_UsesAlternativeBagUI and FluxUI_UsesAlternativeBagUI()) then return true end
    if _G.Bagnon or _G.Bagnonium then return false end

    local isLoaded = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded
    local baganator = _G.Baganator and _G.Baganator.API or isLoaded and isLoaded("Baganator")
    -- Baganator leaves Blizzard bags available when its provider is disabled.
    return baganator and isLoaded and not isLoaded("Syndicator")
end

local function AttachShownBagMoney()
    if not FluxOwnsBagGold() then
        return
    end
    local combined = _G.ContainerFrameCombinedBags
    if combined then
        G:AttachBagMoneyTooltip(combined.MoneyFrame)
        if not combined.FluxLedgerShowHook and combined.HookScript then
            combined.FluxLedgerShowHook = true
            combined:HookScript("OnShow", function(self)
                G:AttachBagMoneyTooltip(self.MoneyFrame)
            end)
        end
    end
    local fluxBags = _G.FluxCombinedBags
    if fluxBags and not fluxBags.FluxLedgerShowHook and fluxBags.HookScript then
        fluxBags.FluxLedgerShowHook = true
        fluxBags:HookScript("OnShow", AttachShownBagMoney)
    end
    local n = _G.NUM_CONTAINER_FRAMES or 13
    for i = 1, n do
        local frame = _G["ContainerFrame" .. i]
        if frame and frame.GetID and frame:GetID() == 0 then
            local money = frame.MoneyFrame
            if not money and frame.GetName then
                money = _G[frame:GetName() .. "MoneyFrame"]
            end
            G:AttachBagMoneyTooltip(money)
        end
    end
end

local function TruncateForDrop(value, maxLen)
    local s = tostring(value or "?")
    if #s <= maxLen then
        return s
    end
    return s:sub(1, maxLen - 1) .. "..."
end

local function ConfigAbbrevCopper(money)
    money = tonumber(money) or 0
    if money < 1 then
        return "0c"
    end
    local gold = math.floor(money / 10000)
    if gold >= 1 then
        if gold >= 1000 and type(_G.BreakUpLargeNumbers) == "function" then
            return BreakUpLargeNumbers(gold) .. "g"
        end
        return tostring(gold) .. "g"
    end
    local silver = math.floor((money % 10000) / 100)
    if silver >= 1 then
        return tostring(silver) .. "s"
    end
    return tostring(money % 100) .. "c"
end

function G:GetConfigLedgerIndex()
    local rows = BuildRows(false, false)
    for _, row in ipairs(rows) do
        row.k, row.n, row.r = row.key, row.name, row.realm
        row.label = (row.isCurrent and "* " or "")
            .. TruncateForDrop(row.name, 25) .. " - " .. TruncateForDrop(row.realm, 10)
            .. " - " .. ConfigAbbrevCopper(row.m)
            .. (row.hidden and " (hidden)" or "")
    end
    table.sort(rows, function(a, b) return a.key < b.key end)
    return rows
end

function G:DeleteLedgerEntryByKey(key)
    if not Ledger.HideGoldCharacter(key) then return false end
    RefreshTooltip()
    return true
end

function G:RestoreLedgerEntryByKey(key)
    if not Ledger.ShowGoldCharacter(key) then return false end
    RefreshTooltip()
    return true
end

function G:OnAfterGoldBarUpdate(money)
    if Ledger.ObserveCurrentGold(money) and tooltipAnchor then RefreshTooltip() end
end

local frame = CreateFrame("Frame", "FluxGoldLedgerFrame")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:SetScript("OnEvent", function(_, _, initialLogin, reloaded)
    AttachShownBagMoney()
    if initialLogin or reloaded then
        Ledger.ObserveCurrentGold(nil, true)
        RefreshTooltip()
    end
end)

if type(hooksecurefunc) == "function" and type(_G.ContainerFrame_OnShow) == "function" then
    hooksecurefunc("ContainerFrame_OnShow", function(bagFrame)
        if bagFrame and bagFrame.GetID and bagFrame:GetID() == 0 then
            AttachShownBagMoney()
        end
    end)
end
AttachShownBagMoney()

if Inv.Register then
    local lastWarbandMoney
    Inv.Register("FluxGoldLedger", function(ctx)
        if not tooltipAnchor then return end
        local regions = ctx and ctx.regions
        local pendingChanged = regions and regions.pendingGold
        local warbandChanged
        if (not regions or regions.currencies) and Inv.HasWarband() then
            local money = Ledger.GetWarbandMoney()
            warbandChanged = money ~= lastWarbandMoney
            lastWarbandMoney = money
        end
        if pendingChanged or warbandChanged then RefreshTooltip() end
    end, { tier = "instant", regions = { "currencies", "pendingGold" }, sync = true })
end
