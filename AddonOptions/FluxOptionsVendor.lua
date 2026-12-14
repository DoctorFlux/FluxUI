local addonName, ns = ...

-- English fallback catalog for the new vendor control. Locale overrides can
-- supply these stable keys without changing the saved preference identity.
ns.FluxOptionsLocale = ns.FluxOptionsLocale or {}
local L = ns.FluxOptionsLocale
local function AuctionUpgradeOption(kind, label, order)
    return {
        type = "toggle", width = "full", order = order,
        name = function() return L[label] end,
        desc = function() return L.AH_UPGRADE_OPTION_HELP end,
        get = function()
            local auction = _G.FluxAuctionRestock
            if auction then return auction.IsUpgradeEnabled(kind) end
            return kind ~= "bandage"
        end,
        set = function(_, value)
            local auction = _G.FluxAuctionRestock
            if auction then auction.SetUpgradeEnabled(kind, value) end
        end,
        disabled = function()
            local auction = _G.FluxAuctionRestock
            return auction and (auction.transaction ~= nil or auction.state == "quoting") or false
        end,
    }
end
L.AUTO_OPEN_VENDOR = L.AUTO_OPEN_VENDOR or "Auto open vendor"
L.AUTO_OPEN_VENDOR_DESC = L.AUTO_OPEN_VENDOR_DESC or
    "Instantly open the shop when gossip has exactly one available vendor choice and no quests. Hold Shift to keep the gossip open."
L.AUTO_OPEN_BANK = L.AUTO_OPEN_BANK or "Auto open bank"
L.AUTO_OPEN_BANK_DESC = L.AUTO_OPEN_BANK_DESC or
    "Instantly open the bank when gossip has exactly one available bank choice and no quests. Hold Shift to keep the gossip open."
L.GOSSIP_AUTO_OPEN_HELP = L.GOSSIP_AUTO_OPEN_HELP or
    "Check to open this window now and automatically on future visits with one choice and no quests. Hold Shift when talking to the NPC to show this checkbox again."

local function NotifyVendorSettingsChanged()
    local FV = _G.FluxVendorAuto
    if FV and FV.NotifyVendorSettingsChanged then
        pcall(FV.NotifyVendorSettingsChanged)
    elseif FV and FV.RefreshMerchantOptionsCheckboxes then
        pcall(FV.RefreshMerchantOptionsCheckboxes)
    end
end

_G.FluxOptionsToggleGridSections = {
    automation = {
        {
            key = "autoAuctionFollowup",
            name = function() return L.AH_FOLLOWUP_AUTO or "Automate auction restock follow-up" end,
            desc = function() return L.AH_FOLLOWUP_AUTO_HELP or "Collect this restock's mail, bank materials and vendor materials when their window opens. Auctions and crafting still require a click." end,
            get = function()
                local followup = _G.FluxAuctionRestock and FluxAuctionRestock.Followup
                return followup and followup.IsAutoEnabled and followup.IsAutoEnabled() == true or false
            end,
            set = function(value)
                local followup = _G.FluxAuctionRestock and FluxAuctionRestock.Followup
                if followup and followup.SetAutoEnabled then followup.SetAutoEnabled(value == true) end
            end,
        },
        {
            key = "autoMailRestock",
            name = function() return L.MAIL_RESTOCK_AUTO_OPTION or "Auto restock mail" end,
            desc = function() return L.MAIL_RESTOCK_AUTO_HELP or "Automatically collect auction restock items when you visit a mailbox, respecting your mail limits." end,
            get = function()
                local mail = ns.Flux and ns.Flux.Mail
                return mail and mail.GetSetting and mail.GetSetting("Restock", "AutoCollect") == true or false
            end,
            set = function(value)
                local mail = ns.Flux and ns.Flux.Mail
                if mail and mail.SetSetting then mail.SetSetting("Restock", "AutoCollect", value == true) end
            end,
        },
        {
            key = "autoOpenVendorGossip",
            name = L.AUTO_OPEN_VENDOR,
            desc = L.AUTO_OPEN_VENDOR_DESC,
            hidden = function()
                local FV = _G.FluxVendorAuto
                return not (FV and FV.IsVendorGossipSupported and FV.IsVendorGossipSupported())
            end,
            get = function()
                local FV = _G.FluxVendorAuto
                local s = FV and FV.EnsureSettings and FV.EnsureSettings()
                return s and s.autoOpenVendorGossip == true or false
            end,
            set = function(val)
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then return end
                FV.EnsureSettings().autoOpenVendorGossip = val and true or false
                if FV.RefreshVendorGossip then FV.RefreshVendorGossip() end
            end,
        },
        {
            key = "autoOpenBankGossip",
            name = L.AUTO_OPEN_BANK,
            desc = L.AUTO_OPEN_BANK_DESC,
            hidden = function()
                local FV = _G.FluxVendorAuto
                return not (FV and FV.IsVendorGossipSupported and FV.IsVendorGossipSupported())
            end,
            get = function()
                local FV = _G.FluxVendorAuto
                local s = FV and FV.EnsureSettings and FV.EnsureSettings()
                return s and s.autoOpenBankGossip == true or false
            end,
            set = function(val)
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then return end
                FV.EnsureSettings().autoOpenBankGossip = val and true or false
                if FV.RefreshVendorGossip then FV.RefreshVendorGossip() end
            end,
        },
        {
            key = "autoRepair",
            name = "Auto repair",
            desc = "Repair gear at repair-capable merchants.",
            get = function()
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return false
                end
                local s = FV.EnsureSettings()
                return s and s.autoRepair and true or false
            end,
            set = function(val)
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return
                end
                local s = FV.EnsureSettings()
                s.autoRepair = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "buyEmAllEnabled",
            name = "Bulk buy at vendor",
            desc = "Shift+click merchant items to open the bulk purchase window.",
            get = function()
                local BEA = _G.FluxBuyEmAll
                if BEA and BEA.IsEnabled then
                    return BEA:IsEnabled()
                end
                _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
                return _FluxUI_CharSavedVars.buyEmAllEnabled ~= false
            end,
            set = function(val)
                _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
                _FluxUI_CharSavedVars.buyEmAllEnabled = val and true or false
            end,
        },
        {
            key = "buyEmAllConfirmLarge",
            name = "Confirm large bulk purchases",
            desc = "Show a confirmation dialog before very large vendor purchases. Same as /buyemall confirm.",
            disabled = function()
                local BEA = _G.FluxBuyEmAll
                if BEA and BEA.IsEnabled then
                    return not BEA:IsEnabled()
                end
                _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
                return _FluxUI_CharSavedVars.buyEmAllEnabled == false
            end,
            get = function()
                local BEA = _G.FluxBuyEmAll
                if BEA and BEA.IsConfirmLargeEnabled then
                    return BEA:IsConfirmLargeEnabled()
                end
                _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
                return _FluxUI_CharSavedVars.buyEmAllConfirmLarge ~= false
            end,
            set = function(val)
                local BEA = _G.FluxBuyEmAll
                if BEA and BEA.SetConfirmLargeEnabled then
                    BEA:SetConfirmLargeEnabled(val)
                    return
                end
                _FluxUI_CharSavedVars = _FluxUI_CharSavedVars or {}
                _FluxUI_CharSavedVars.buyEmAllConfirmLarge = val and true or false
            end,
        },
        {
            key = "guildBankRepairFirst",
            name = "Guild bank first",
            desc = "Prefer guild bank over personal gold when auto repair runs.",
            hidden = function()
                local FV = _G.FluxVendorAuto
                if not FV or not FV.ShouldShowGuildRepairPriorityOption then
                    return true
                end
                return not FV.ShouldShowGuildRepairPriorityOption()
            end,
            disabled = function()
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return true
                end
                local s = FV.EnsureSettings()
                return not (s and s.autoRepair)
            end,
            get = function()
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return false
                end
                local s = FV.EnsureSettings()
                return s and (s.repairPriority or "personal") == "guild"
            end,
            set = function(val)
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return
                end
                local s = FV.EnsureSettings()
                s.repairPriority = val and "guild" or "personal"
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "autoSellGray",
            name = "Auto sell junk",
            desc = "Sell junk when a vendor opens.",
            get = function()
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return false
                end
                local s = FV.EnsureSettings()
                return s and s.autoSellGray and true or false
            end,
            set = function(val)
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return
                end
                local s = FV.EnsureSettings()
                s.autoSellGray = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "autoRestock",
            name = "Auto restock",
            desc = "Buy listed items up to their targets at vendors.",
            get = function()
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return false
                end
                local s = FV.EnsureSettings()
                return s and s.autoRestock and true or false
            end,
            set = function(val)
                local FV = _G.FluxVendorAuto
                if not FV or not FV.EnsureSettings then
                    return
                end
                local s = FV.EnsureSettings()
                s.autoRestock = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "autoBankRestock",
            name = "Auto bank restock",
            desc = "Refill bags from the bank toward restock targets when the bank opens.",
            get = function()
                local BR = _G.FluxBankRestock
                if BR and BR.IsAutoEnabled then
                    return BR.IsAutoEnabled() and true or false
                end
                local FV = _G.FluxVendorAuto
                local s = FV and FV.EnsureSettings and FV.EnsureSettings()
                return s and s.autoBankRestock and true or false
            end,
            set = function(val)
                local BR = _G.FluxBankRestock
                if BR and BR.SetAutoEnabled then
                    BR.SetAutoEnabled(val and true or false)
                else
                    local FV = _G.FluxVendorAuto
                    local s = FV and FV.EnsureSettings and FV.EnsureSettings()
                    if s then
                        s.autoBankRestock = val and true or false
                    end
                end
                if _G.FluxBankRestockButton and _G.FluxBankRestockButton.Refresh then
                    pcall(_G.FluxBankRestockButton.Refresh)
                end
                NotifyVendorSettingsChanged()
            end,
        },
    },
    junkFilters = {
        {
            key = "junkFilterConsumable",
            name = "Low-level consumables",
            desc = "Mark low-level consumables as junk.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkFilters and s.junkFilters.consumable ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkFilters = s.junkFilters or {}
                s.junkFilters.consumable = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "junkFilterUnusable",
            name = "Unusable equipment",
            desc = "Mark gear your class cannot use as junk.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkFilters and s.junkFilters.unusable ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkFilters = s.junkFilters or {}
                s.junkFilters.unusable = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "junkFilterConjureInferior",
            name = "Sell non-conjured food & water",
            desc = "With Conjure Food, Water, or Refreshment learned: auto-junk non-conjured food/water (no Well Fed). Inferior tiers on the other axis still apply when conjure does not cover it.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkFilters and s.junkFilters.conjureInferiorFoodWater ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkFilters = s.junkFilters or {}
                s.junkFilters.conjureInferiorFoodWater = val and true or false
                local FJ = _G.FluxVendorJunk
                if FJ then
                    if val and FJ.ScheduleConjureInferiorJunkSync then
                        FJ.ScheduleConjureInferiorJunkSync(true)
                    end
                    if FJ.FireListChanged then
                        FJ.FireListChanged()
                    end
                end
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "junkFilterDestroy",
            name = "Destroy unsellable junk",
            desc = "Delete one unsellable junk item per vendor sell pass.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkFilters and s.junkFilters.destroy ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkFilters = s.junkFilters or {}
                s.junkFilters.destroy = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "junkFilterSafe",
            name = "Safe batch sell",
            desc = "Sell junk in small batches.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkFilters and s.junkFilters.safe ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkFilters = s.junkFilters or {}
                s.junkFilters.safe = val and true or false
                NotifyVendorSettingsChanged()
            end,
        },
    },
    junkDisplay = {
        {
            key = "junkDisplayGlow",
            name = "Junk glow on bag slots",
            desc = "Show a glow on bag slots that contain junk.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkDisplay and s.junkDisplay.glow ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkDisplay = s.junkDisplay or {}
                s.junkDisplay.glow = val and true or false
                local FJ = _G.FluxVendorJunk
                if FJ and FJ.FireListChanged then
                    FJ.FireListChanged()
                end
                NotifyVendorSettingsChanged()
            end,
        },
        {
            key = "junkDisplayIcons",
            name = "Junk coin icon on bag slots",
            desc = "Show a coin icon on bag slots that contain junk.",
            get = function()
                local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
                return s and s.junkDisplay and s.junkDisplay.icons ~= false
            end,
            set = function(val)
                local s = _G.FluxVendorAuto.EnsureSettings()
                s.junkDisplay = s.junkDisplay or {}
                s.junkDisplay.icons = val and true or false
                local FJ = _G.FluxVendorJunk
                if FJ and FJ.FireListChanged then
                    FJ.FireListChanged()
                end
                NotifyVendorSettingsChanged()
            end,
        },
    },
}

local function AddSectionToggles(args, sectionKey, orderBase)
    local list = _G.FluxOptionsToggleGridSections and _G.FluxOptionsToggleGridSections[sectionKey]
    if type(list) ~= "table" then
        return
    end
    for i = 1, #list do
        local toggle = list[i]
        if toggle and toggle.key then
            args[toggle.key] = {
                type = "toggle",
                name = toggle.name or toggle.key,
                desc = toggle.desc,
                order = orderBase + (i * 0.01),
                hidden = toggle.hidden,
                disabled = toggle.disabled,
                get = function()
                    return toggle.get and toggle.get() or false
                end,
                set = function(_, val)
                    if toggle.set then
                        toggle.set(val)
                    end
                end,
            }
        end
    end
end

local function GoldLimitOption(field, label, order)
    return {
        type = "input", name = label, order = order,
        desc = "Enter whole gold for this character. Leave blank to disable this limit.",
        get = function()
            local account = ns.Flux and ns.Flux.AccountInventory
            if not account then return "" end
            local minimum, maximum = account.GetGoldRestockLimits()
            local value = field == "goldMinimum" and minimum or field == "goldMaximum" and maximum
            return value and tostring(value / 10000) or ""
        end,
        validate = function(_, text)
            local number = text:match("^%s*(%d+)%s*$")
            if not number and text:find("%S") then return "Enter a whole gold amount." end
            local account = ns.Flux and ns.Flux.AccountInventory
            local value = number and tonumber(number) * 10000
            if value and (value >= math.huge or value > 99999999999) then return "Enter an amount within the gold cap." end
            if account and value then
                local minimum, maximum = account.GetGoldRestockLimits()
                if field == "goldMinimum" and maximum and value > maximum
                    or field == "goldMaximum" and minimum and value < minimum then
                    return "Minimum gold cannot exceed maximum gold."
                end
            end
            return true
        end,
        set = function(_, text)
            local account = ns.Flux and ns.Flux.AccountInventory
            local value = tonumber(text)
            if account then account.SetGoldRestockLimit(field, value and value * 10000) end
        end,
    }
end

local function GoldAutomationToggle(field, label, order, help)
    return {
        type = "toggle", name = label, order = order, desc = help,
        get = function()
            local account = ns.Flux and ns.Flux.AccountInventory
            if not account then return false end
            local value = account.GetGoldRestockOptions()[field]
            if field == "goldAutoTraining" then return value ~= false end
            return value == true
        end,
        set = function(_, value)
            local account = ns.Flux and ns.Flux.AccountInventory
            if account then account.SetGoldRestockOption(field, value) end
        end,
    }
end

local function GoldAutomationAmount(field, label, order, help)
    local hours = field == "goldTemporaryHours"
    local function settings()
        local account = ns.Flux and ns.Flux.AccountInventory
        return account, account and account.GetGoldRestockOptions()
    end
    return {
        type = "input", name = label, order = order, desc = help,
        get = function()
            local _, profile = settings()
            local value = profile and profile[field]
            if hours then return tostring(value or 2) end
            if field == "goldTemporary" and value then
                local now = GetServerTime and GetServerTime() or time()
                value = value.expires > now and value.amount or nil
            end
            return value and tostring(value / 10000) or ""
        end,
        validate = function(_, text)
            local number = text:match("^%s*(%d+)%s*$")
            if not number then return not text:find("%S") or "Enter a whole number." end
            local value = tonumber(number)
            if value < 1 or value > (hours and 168 or 9999999) then
                return hours and "Enter a duration between 1 and 168 hours." or "Enter an amount within the gold cap."
            end
            local _, profile = settings()
            local maximum = profile and profile.goldMaximum
            if field == "goldTemporary" and maximum and value * 10000 <= maximum then
                return "The temporary maximum must exceed your regular maximum."
            end
            if field == "goldRequest" and maximum then
                local temporary = profile.goldTemporary
                local now = GetServerTime and GetServerTime() or time()
                if temporary and temporary.expires > now then maximum = math.max(maximum, temporary.amount) end
                if value * 10000 > maximum then return "Raise your temporary maximum before requesting this balance." end
            end
            return true
        end,
        set = function(_, text)
            local account = settings()
            local value = tonumber(text)
            if account then account.SetGoldRestockOption(field, value and value * (hours and 1 or 10000)) end
        end,
    }
end

local function GoldBankerOption()
    local automatic = "priority"
    return {
        type = "select", name = "Preferred Gold banker", order = 8,
        desc = "Choose which assigned Gold banker receives your excess and handles your requests.",
        values = function()
            local values = {[automatic] = "Use assignment priority"}
            local account = ns.Flux and ns.Flux.AccountInventory
            if account then
                for _, row in ipairs(account.GetReachableCharacters()) do
                    if not row.current and not row.manual and row.roles.gold and not row.roles.hidden then
                        values[row.id] = row.key or row.name
                    end
                end
                local saved = account.GetGoldRestockOptions().goldBanker
                if saved and not values[saved] then values[saved] = "Unavailable Gold banker" end
            end
            return values
        end,
        get = function()
            local account = ns.Flux and ns.Flux.AccountInventory
            return account and account.GetGoldRestockOptions().goldBanker or automatic
        end,
        set = function(_, value)
            local account = ns.Flux and ns.Flux.AccountInventory
            if account then account.SetGoldRestockOption("goldBanker", value ~= automatic and value or nil) end
        end,
    }
end

local function BuildVendorOptions()
    local salvage = _G.FluxOptionsSalvageGroup and _G.FluxOptionsSalvageGroup() or {
        name = "Salvage",
        desc = "One-click mill, prospect, disenchant, and similar bag actions.",
        type = "group",
        order = 3,
        args = {},
    }

    local vendorArgs = {
        automationHeader = {
            type = "header",
            name = "Automation",
            order = 1,
        },
        automationDesc = {
            type = "description",
            name = "Repair, selling, and restock that run when a vendor or the bank opens.\n",
            order = 1.1,
            fontSize = "small",
            width = "full",
        },
    }
    AddSectionToggles(vendorArgs, "automation", 2)

    vendorArgs.junkHeader = {
        type = "header",
        name = "Junk detection",
        order = 10,
    }
    AddSectionToggles(vendorArgs, "junkFilters", 11)
    vendorArgs.junkListHelp = {
        type = "description",
        name = "In the Restock tab junk grid: |cffffcc66M|r = manually added, |cff888888A|r = auto-marked.\n",
        order = 12,
        fontSize = "small",
        width = "full",
    }

    vendorArgs.bagHeader = {
        type = "header",
        name = "Bag indicators",
        order = 20,
    }
    vendorArgs.bagDesc = {
        type = "description",
        name = "Marks on bag slots that hold junk.\n",
        order = 20.1,
        fontSize = "small",
        width = "full",
    }
    AddSectionToggles(vendorArgs, "junkDisplay", 21)

    vendorArgs.alreadyKnownHeader = {
        type = "header",
        name = "Already known items",
        order = 30,
    }
    vendorArgs.alreadyKnownStandaloneNote = {
        type = "description",
        name = function()
            local AK = _G.FluxAlreadyKnown
            if AK and AK.IsStandaloneLoaded and AK.IsStandaloneLoaded() then
                return "|cffff6666Standalone AlreadyKnown is loaded.|r FluxUI's built-in tint is disabled while that addon is enabled.\n"
            end
            return "Tints learnable items you already own at merchants, the auction house, and guild bank.\n"
        end,
        order = 30.5,
        fontSize = "small",
        width = "full",
    }
    vendorArgs.alreadyKnownEnabled = {
        type = "toggle",
        name = "Tint already-known items",
        desc = "Highlight vendor, auction, and guild-bank items you have already learned or collected.",
        order = 31,
        disabled = function()
            local AK = _G.FluxAlreadyKnown
            return AK and AK.IsStandaloneLoaded and AK.IsStandaloneLoaded()
        end,
        get = function()
            local AK = _G.FluxAlreadyKnown
            if AK and AK.GetSettings then
                return AK.GetSettings().enabled ~= false
            end
            local s = _G.FluxVendorAuto and _G.FluxVendorAuto.EnsureSettings and _G.FluxVendorAuto.EnsureSettings()
            return s and s.alreadyKnown and s.alreadyKnown.enabled ~= false
        end,
        set = function(_, val)
            local AK = _G.FluxAlreadyKnown
            if AK and AK.GetSettings then
                AK.GetSettings().enabled = val and true or false
                if AK.NotifySettingsChanged then
                    AK.NotifySettingsChanged()
                end
            end
        end,
    }
    vendorArgs.alreadyKnownMonochrome = {
        type = "toggle",
        name = "Monochrome tint",
        desc = "Desaturate icons for already-known items.",
        order = 32,
        disabled = function()
            local AK = _G.FluxAlreadyKnown
            if AK and AK.IsStandaloneLoaded and AK.IsStandaloneLoaded() then
                return true
            end
            if AK and AK.GetSettings then
                return AK.GetSettings().enabled == false
            end
            return false
        end,
        get = function()
            local AK = _G.FluxAlreadyKnown
            return AK and AK.GetSettings and AK.GetSettings().monochrome or false
        end,
        set = function(_, val)
            local AK = _G.FluxAlreadyKnown
            if AK and AK.GetSettings then
                AK.GetSettings().monochrome = val and true or false
                if AK.NotifySettingsChanged then
                    AK.NotifySettingsChanged()
                end
            end
        end,
    }
    vendorArgs.alreadyKnownColor = {
        type = "color",
        name = "Tint color",
        desc = "Color used for already-known item highlights.",
        order = 33,
        hasAlpha = false,
        disabled = function()
            local AK = _G.FluxAlreadyKnown
            if AK and AK.IsStandaloneLoaded and AK.IsStandaloneLoaded() then
                return true
            end
            if AK and AK.GetSettings then
                return AK.GetSettings().enabled == false
            end
            return false
        end,
        get = function()
            local AK = _G.FluxAlreadyKnown
            local db = AK and AK.GetSettings and AK.GetSettings() or { r = 0, g = 1, b = 0 }
            return db.r or 0, db.g or 1, db.b or 0
        end,
        set = function(_, r, g, b)
            local AK = _G.FluxAlreadyKnown
            if AK and AK.GetSettings then
                local db = AK.GetSettings()
                db.r, db.g, db.b = r, g, b
                if AK.NotifySettingsChanged then
                    AK.NotifySettingsChanged()
                end
            end
        end,
    }

    vendorArgs.keepWeakerHeader = { type = "header", order = 34,
        name = function() return L.RESTOCK_KEEP_WEAKER_HEADER end }
    for index, entry in ipairs({ { "bandage", "BANDAGE" }, { "healPotion", "HEAL" }, { "manaPotion", "MANA" } }) do
        local kind, label = entry[1], entry[2]
        vendorArgs["keepWeaker_" .. kind] = {
            type = "toggle", order = 34 + index / 10, width = "full",
            name = function() return L["RESTOCK_KEEP_WEAKER_" .. label] end,
            desc = function() return L.RESTOCK_KEEP_WEAKER_HELP end,
            get = function()
                local tiers = _G.FluxRestockTiers
                return not tiers or not tiers.IsCarriedUpgradeRequired or tiers.IsCarriedUpgradeRequired(kind)
            end,
            set = function(_, enabled)
                local tiers = _G.FluxRestockTiers
                if tiers and tiers.SetCarriedUpgradeRequired then tiers.SetCarriedUpgradeRequired(kind, enabled) end
            end,
        }
    end
    return {
        name = "Inventory",
        type = "group",
        order = 21,
        childGroups = "tab",
        args = {
            salvage = salvage,
            vendor = {
                name = "Vendor",
                desc = "Repair, selling, junk rules, bag markers, and already-known tint.",
                type = "group",
                order = 1,
                args = vendorArgs,
            },
            goldRestock = {
                name = "Gold limits", type = "group", order = 3,
                args = {
                    minimum = GoldLimitOption("goldMinimum", "Minimum gold", 1),
                    maximum = GoldLimitOption("goldMaximum", "Maximum gold", 2),
                    autoSend = GoldAutomationToggle("goldAutoSend", "Send gold automatically", 3,
                        "At an idle mailbox, send excess gold to a Gold banker or fund a pending request if this is a Gold banker."),
                    autoRequest = GoldAutomationToggle("goldAutoRequest", "Request gold below minimum", 4,
                        "Show a pending request for a Gold banker when this character falls below its minimum."),
                    temporary = GoldAutomationAmount("goldTemporary", "Temporary maximum gold", 5,
                        "Keep more gold for an auction purchase, training or other planned spending. Leave blank to clear it."),
                    duration = GoldAutomationAmount("goldTemporaryHours", "Temporary limit (hours)", 6,
                        "The temporary maximum expires after this many hours. The default is 2."),
                    request = GoldAutomationAmount("goldRequest", "One-time target balance", 7,
                        "Request enough gold to reach this balance. Leave blank to cancel. Raise the temporary maximum first if needed."),
                    banker = GoldBankerOption(),
                    training = GoldAutomationToggle("goldAutoTraining", "Request gold for training", 9,
                        "Reserve gold for available spells and profession training shown by a trainer. Request the shortfall from your Gold banker."),
                    help = {type = "description", order = 10, width = "full",
                        name = "Assign a Gold banker in character assignments. Gold transfers and requests appear under Pending."},
                },
            },
            restock = {
                name = "Restock",
                desc = "Item targets to buy from vendors and pull from the bank.",
                type = "group",
                order = 2,
                args = {
                    restockHelp = {
                        type = "description",
                        name = "Drag items into the grids. Preset restock lists spell reagents from your spell book.\n"
                            .. "bags/target — stock vs target (green = enough, red = short). Click to edit.\n"
                            .. "Coin — count bank stock toward the target. |cff7fbfff+N|r — how much is in the bank.\n",
                        order = 1,
                        fontSize = "small",
                        width = "full",
                    },
                    auctionRestock = {
                        type = "execute",
                        name = function() return L.AH_OPEN or "Auction restock & prices" end,
                        desc = function() return L.AH_OPEN_DESC or "Set maximum unit prices for auction restocking." end,
                        order = 1.5,
                        width = "full",
                        func = function()
                            local auction = _G.FluxAuctionRestock
                            if auction and auction.Toggle then auction.Toggle() end
                        end,
                    },
                    accountStockpile = {
                        type = "execute",
                        name = "Account Stockpile",
                        desc = "Set account-wide restock targets and review available crafting stock.",
                        order = 1.55,
                        width = "full",
                        hidden = function()
                            local account = ns.Flux and ns.Flux.AccountInventory
                            return not (account and account.HasStockpileEditor and account.HasStockpileEditor())
                        end,
                        func = function()
                            local account = ns.Flux and ns.Flux.AccountInventory
                            if account and account.OpenStockpile then account.OpenStockpile() end
                        end,
                    },
                    auctionCrafting = {
                        type = "toggle",
                        name = function() return L.AH_CRAFT_TOGGLE or "Prefer crafting materials" end,
                        desc = function() return L.AH_CRAFT_TOGGLE_HELP or "Compare learned recipes with buying the finished item." end,
                        order = 1.6,
                        width = "full",
                        get = function()
                            local auction = _G.FluxAuctionRestock
                            return auction and auction.PreferCrafting and auction.PreferCrafting() or false
                        end,
                        set = function(_, value)
                            local auction = _G.FluxAuctionRestock
                            if auction and auction.SetPreferCrafting then auction.SetPreferCrafting(value) end
                        end,
                    },
                    auctionExcludeDiscolored = {
                        type = "toggle", order = 1.65, width = "full",
                        name = function() return L.AH_EXCLUDE_DISCOLORED end,
                        desc = function() return L.AH_EXCLUDE_DISCOLORED_HELP end,
                        get = function()
                            local auction = _G.FluxAuctionRestock
                            return not auction or auction.ExcludesDiscoloredHealing()
                        end,
                        set = function(_, enabled)
                            local auction = _G.FluxAuctionRestock
                            if auction then auction.SetExcludeDiscoloredHealing(enabled) end
                        end,
                    },
                    auctionUpgradeHeal = AuctionUpgradeOption("healPotion", "AH_UPGRADE_HEAL_OPTION", 1.61),
                    auctionUpgradeMana = AuctionUpgradeOption("manaPotion", "AH_UPGRADE_MANA_OPTION", 1.62),
                    auctionUpgradeBandage = AuctionUpgradeOption("bandage", "AH_UPGRADE_BANDAGE_OPTION", 1.63),
                    auctionUpgradeBlacklistAdd = {
                        type = "input", order = 1.7, width = "full",
                        name = function() return L.AH_UPGRADE_BLACKLIST_ADD end,
                        desc = function() return L.AH_UPGRADE_BLACKLIST_ADD_HELP end,
                        get = function() return "" end,
                        validate = function(_, value)
                            local auction = _G.FluxAuctionRestock
                            return auction and auction.UpgradeItemID(value) and true or L.AH_UPGRADE_BLACKLIST_INVALID
                        end,
                        set = function(_, value)
                            local auction = _G.FluxAuctionRestock
                            if auction then auction.SetUpgradeBlacklisted(value, true) end
                        end,
                    },
                    auctionUpgradeBlacklist = {
                        type = "multiselect", order = 1.8, width = "full",
                        name = function() return L.AH_UPGRADE_BLACKLIST_LIST end,
                        desc = function() return L.AH_UPGRADE_BLACKLIST_LIST_HELP end,
                        values = function()
                            local auction = _G.FluxAuctionRestock
                            return auction and auction.UpgradeBlacklistItems() or {}
                        end,
                        get = function(_, id)
                            local auction = _G.FluxAuctionRestock
                            return auction and auction.IsUpgradeBlacklisted(id) or false
                        end,
                        set = function(_, id, excluded)
                            local auction = _G.FluxAuctionRestock
                            if auction then auction.SetUpgradeBlacklisted(id, excluded) end
                        end,
                    },
                    restockPanel = {
                        type = "description",
                        dialogControl = "FluxRestockPanel",
                        name = " ",
                        order = 2,
                        width = "full",
                    },
                    clearRestock = {
                        type = "execute",
                        name = "Clear all restock targets",
                        order = 3,
                        width = "full",
                        confirm = true,
                        confirmText = "Set every restock target to zero?",
                        func = function()
                            local FV = _G.FluxVendorAuto
                            if FV and FV.EnsureSettings then
                                local s = FV.EnsureSettings()
                                if s then
                                    s.restockItems = {}
                                end
                            end
                            NotifyVendorSettingsChanged()
                        end,
                    },
                },
            },
        },
    }
end

if FluxOptions and FluxOptions.RegisterModuleOptions then
    FluxOptions:RegisterModuleOptions("vendor", BuildVendorOptions)
end
