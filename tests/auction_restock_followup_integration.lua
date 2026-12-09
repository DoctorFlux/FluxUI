-- Actual Followup -> vendor context -> pure target snapshot -> native-owner queue
-- plus actual HUD paint. Cross-owner recursion and stage-wide action regression.
local checks, profiles = 0, 0
local function check(value, label) checks = checks + 1; assert(value, label) end
local root = os.getenv("FLUX_AH_ROOT") or "."
local export = setmetatable({ FLUX_AH_SOURCES_FIXTURE_EXPORT = true }, { __index = _G })
local sources = assert(loadfile(root .. "/tests/auction_restock_sources.lua", "t", export))()
for _, client in ipairs({ "Retail", "Forever", "MoP", "Era", "Anniversary" }) do
    for _, provider in ipairs({ false, true }) do
        profiles = profiles + 1
        local A, st, env, load, book, recipe, scan = sources(client == "Era" or client == "Anniversary", false, provider)
        st.entries = { { itemID = 100, name = "Item100", target = 2 } }
        st.settings.restockItems = { [100] = { targetQuantity = 2 } }
        st.settings.merchantSources = { [201] = { unlimited = true, unitPrice = 5 }, [202] = { unlimited = true, unitPrice = 5 } }
        st.settings.autoRestock = false
        recipe(100, 201, 1); st.recipes[1].reagents[2] = { itemID = 202, count = 2 }
        load("Inventory/Restock/Core/FluxRestockList.lua")
        env.FluxRestockItemRegistry.IsChargeItem = function() return false end
        env.FluxRestockItemRegistry.GetChargeInfo = function() return false end
        env.FluxRestockItemRegistry.GetItemMaxCharges = function() return nil end
        st.books = { [100] = book(100, 2, 100) }; scan()
        check(A.craftPlans[100] and A.Settings().vendorCraftPlans[100] and not A.offer,
            "actual AH planner persists a two-ingredient vendor-only craft route")
        A.frame:Hide(); st.emit("AUCTION_HOUSE_CLOSED")
        st.settings.restockItems[999] = { targetQuantity = 7 }
        st.inventory.NotifyAutomationPulse = function() end
        env.FluxRestock.Inv.NotifyAutomationPulse = function() end
        env.print = function() end
        env.MerchantFrame = { IsShown = function() return st.merchantOpen == true end }
        local ids = { 201, 202, 999 }
        env.GetMerchantNumItems = function() return #ids end
        env.GetMerchantItemID = function(slot) return ids[slot] end
        env.GetMerchantItemLink = function(slot) return "item:" .. ids[slot] end
        env.GetMerchantItemMaxStack = function() return 20 end
        env.GetMerchantItemInfo = function(slot) return "Item" .. ids[slot], 1, 5, 1, -1, true, true, false end
        env.GetMerchantItemCostInfo = function() return 0 end
        st.vendorBuys = {}
        env.BuyMerchantItem = function(slot, quantity)
            check(not st.combat and st.merchantOpen, "actual vendor command retains its live interaction boundary")
            local id = ids[slot]; st.vendorBuys[id] = (st.vendorBuys[id] or 0) + quantity
            st.bags[id] = (st.bags[id] or 0) + quantity
        end
        local followupPath = os.getenv("FLUX_FOLLOWUP_SOURCE")
            or root .. "/Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua"
        assert(loadfile(followupPath, "t", env))("_FluxUI", { Flux = st.flux })
        local F = A.Followup
        F.Resume()
        check(F.GetState() and F.GetState().kind == "vendor" and F.GetVendorTargets()[201] == 2 and F.GetVendorTargets()[202] == 4,
            "actual follow-up restores every exact saved vendor ingredient")
        load("Inventory/Restock/Vendor/FluxVendorBuy.lua")
        -- Extend only the existing desktop widget surface for actual HUD source.
        local m = getmetatable(env.UIParent).__index
        function m:GetSize() return self:GetWidth(), self:GetHeight() end
        function m:GetParent() return self.parent end
        function m:IsVisible() return self:IsShown() and (not self.parent or self.parent:IsVisible()) end
        function m:GetFrameStrata() return self.strata or (self.parent and self.parent:GetFrameStrata()) or "MEDIUM" end
        function m:SetFrameStrata(value) self.strata = value end
        function m:SetNormalTexture(value) self.normal = value end
        function m:SetPushedTexture(value) self.pushed = value end
        function m:SetHighlightTexture(value) self.highlight = value end
        function m:SetTextColor(...) self.textColor = { ... } end
        function m:SetShadowColor(...) self.shadowColor = { ... } end
        function m:SetShadowOffset(...) self.shadowOffset = { ... } end
        env.FluxExtraAbilityHost = {}
        st.flux.Cap.HasAtlas = function() return true end
        local effects, starts, stops = {}, 0, 0
        local art = {
            ProcGlow_Start = function(button, options)
                check(button.kind == "Button" and button:IsEnabled() and not effects[button] and options.key == "FluxRestockFollowup"
                    and options.startAnim == false and options.color == nil, "only each actionable item owns the native-colored private proc loop")
                effects[button], starts = true, starts + 1
            end,
            ProcGlow_Stop = function(button, key)
                check(effects[button] and key == "FluxRestockFollowup", "retired or unusable items stop their private proc loop")
                effects[button], stops = nil, stops + 1
            end,
        }
        env.LibStub = function(name) if name == "LibCustomGlow-1.0" then return art end end
        local uiNamespace = { Flux = st.flux }
        assert(loadfile(root .. "/Inventory/Restock/Auction/FluxAuctionRestockLocale.lua", "t", env))("_FluxUI", uiNamespace)
        local uiPath = os.getenv("FLUX_FOLLOWUP_UI_SOURCE") or root .. "/Inventory/Restock/Auction/FluxAuctionRestockFollowupUI.lua"
        assert(loadfile(uiPath, "t", env))("_FluxUI", uiNamespace)
        local nativeRefresh, refreshCalls, depth = F.Refresh, 0, 0
        F.Refresh = function()
            refreshCalls, depth = refreshCalls + 1, depth + 1
            check(depth < 10, "actual context/target/paint chain cannot recursively rebuild the stage")
            nativeRefresh(); depth = depth - 1
        end
        local actualCan, canQueries = env.FluxVendorAuto.CanAuctionFollowup, 0
        env.FluxVendorAuto.CanAuctionFollowup = function() canQueries = canQueries + 1; return actualCan() end
        F.Refresh()
        check(F.frame:IsShown() and F.frame.itemCount == 2 and not F.GetState().contextOpen and not F.GetState().canAct
            and not F.icons[1]:IsEnabled() and not next(effects),
            "actual HUD shows all targets but stays unready while the merchant is closed")
        st.merchantOpen = true; env.FluxVendorAuto.GetMerchantItemIndex(false); st.advance(1); st.emit("MERCHANT_SHOW")
        F.Refresh()
        check(F.GetState().contextOpen and F.GetState().canAct and F.frame:IsShown() and F.icons[1]:IsEnabled() and F.icons[2]:IsEnabled()
            and effects[F.icons[1]] and effects[F.icons[2]] and starts == 2,
            "actual vendor eligibility publishes readiness and enables and lights each usable item button")
        check(F.icons[1].itemID == 201 and F.icons[1].count.text == "2" and F.icons[2].itemID == 202 and F.icons[2].count.text == "4",
            "actual saved two-ingredient plan reaches the sorted HUD with exact physical badges")
        local before = refreshCalls
        for _ = 1, 5 do check(F.IsContextOpen("vendor"), "actual external context query remains ready") end
        check(refreshCalls == before, "vendor readiness queries read the published target snapshot without reentering Refresh")
        local beforeQueries = canQueries
        for _ = 1, 5 do F.Paint(F.GetState()) end
        check(refreshCalls == before and canQueries == beforeQueries and starts == 2,
            "actual HUD paints consume published readiness without querying vendor ownership again")
        st.hardware = true; F.icons[2]:Fire("OnClick"); st.hardware = false; st.advance(1)
        check(st.vendorBuys[201] == 2 and st.vendorBuys[202] == 4 and not st.vendorBuys[999],
            "one actual second-item button press buys every available stage target and no unrelated target")
        check(F.GetState() and F.GetState().kind == "craft" and F.frame:IsShown() and F.frame.itemCount == 1
            and F.icons[1].itemID == 100 and F.icons[1].count.text == "2" and not next(effects) and stops == 2,
            "actual owner completion advances to the output icon and stops the prior item art while its craft owner is unavailable")
        local reminder, badge, caption = F.frame, F.icons[1], F.frame.label:GetText()
        local profession = env.CreateFrame("Frame", nil, env.UIParent)
        local create = env.CreateFrame("Button", nil, profession)
        if client == "Era" or client == "Anniversary" then
            env.TradeSkillFrame, env.TradeSkillCreateButton = profession, create
        else
            profession.CraftingPage = env.CreateFrame("Frame", nil, profession)
            create:SetParent(profession.CraftingPage)
            profession.CraftingPage.CreateButton = create
            env.ProfessionsFrame = profession
        end
        F.RefreshProfessionLayer()
        check(reminder:GetParent() == profession and reminder.point[2] == create and reminder:IsVisible()
            and reminder.label:GetText() == caption and badge.count.text == "2" and not badge:IsEnabled()
            and F.GetProfessionWindowAction().kind == "craft",
            "the actual standalone follow-up carries the same output and instructions into its native profession shell")
        profession:Hide()
        check(F.frame == reminder and F.icons[1] == badge and reminder:GetParent() == env.UIParent
            and reminder.point[2] == env.FluxExtraAbilityHost and reminder:IsVisible(),
            "closing the native window restores the same standalone reminder on the HUD")
        check(not st.calls.quote and not st.calls.buyStack and not st.calls.buyItem and not F.CraftClick,
            "opening, querying, painting and vendor follow-up never invent an auction or craft gesture")
        st.merchantOpen = false; st.emit("MERCHANT_CLOSED")
        check(not F.IsContextOpen("vendor") and st.settings.autoRestock == false,
            "closing the interaction leaves normal icon controls and preserves normal automation settings")

        A.Settings().followup = nil
        local stage, prepared, nativeBusy = "supply"
        local prerequisite, openProfession, vendor, dispatched, noAction, crafting, noReady
        local remainingCraftOutput, activeCraftReads, readyReads = 2, 0, 0
        local vendorReads, vendorKey, vendorItems, vendorReady, boughtStage = 0, "invoice", {[202] = 4}, true
        local action = {orderID = 42, viewerKey = "sender", actorKey = "supplier", actorName = "Supplier",
            revision = 2, itemID = 201, quantity = 2, phase = "log-out", workflowStage = stage}
        local function ready()
            return {jobId = 80, taskId = "t2", planRevision = "plan", itemID = 220,
                quantity = 1, outputQuantity = 2, prerequisite = prerequisite}
        end
        check(F.RegisterLogisticsCraft({
            GetReady = function()
                readyReads = readyReads + 1
                if not openProfession and not noReady then return ready() end
            end,
            GetActiveCraft = function()
                activeCraftReads = activeCraftReads + 1
                if crafting then return 220, remainingCraftOutput end
            end,
            GetPreparedNativeCraft = function() return prepared end,
            IsNativeCraftBusy = function() return nativeBusy end,
            Process = function() error("refresh must not start a craft") end,
            GetProfession = function()
                if not openProfession then return end
                local craft = ready()
                craft.professionID, craft.professionName = 171, "Alchemy"
                craft.queueSwitch, craft.processOnOpen = true, true
                return craft
            end,
            OpenProfession = function() error("refresh must not open a profession") end,
            GetCharacterActions = function() return noAction and {} or {action}, stage end,
            OpenCharacter = function(selection)
                check(selection ~= action, "only a copy of the exact selected action crosses the bridge")
                dispatched = selection
            end,
            GetVendorStage = function()
                vendorReads = vendorReads + 1
                if vendor then return {key = vendorKey, items = vendorItems, canBuy = vendorReady} end
            end,
            BuyVendorStage = function(key)
                check(st.hardware and key == vendorKey, "vendor dispatch must keep the exact clicked offer")
                boughtStage = key
            end,
        }), "the pending button can register a staged logistics provider")
        F.Refresh()
        check(F.GetState().kind == "character" and F.GetState().logistics.workflowStage == "supply"
            and F.GetState().logistics.expiresAt == nil and F.GetState().canAct
            and not F.GetProfessionWindowAction() and F.icons[1].itemID == 201,
            "a durable supplier handoff outranks an independently ready final craft")
        F.Click(201)
        check(dispatched and dispatched.orderID == 42 and dispatched.quantity == 2,
            "the illustrated supplier is actionably selected with the same exact badge quantity")
        dispatched = nil
        stage, action.workflowStage = "prerequisite", "prerequisite"
        F.Click(201)
        check(not dispatched and F.GetState().logistics.workflowStage == "prerequisite",
            "a stage change invalidates the shown click even when the actor and order stay the same")

        prerequisite = true
        F.Refresh()
        check(F.GetState().kind == "craft" and F.GetState().logistics.prerequisite
            and F.GetProfessionWindowAction().logistics.prerequisite,
            "ready intermediate work here takes precedence over another prerequisite handoff")
        openProfession = true
        F.Refresh()
        check(F.GetProfessionWindowAction().kind == "profession" and F.GetProfessionWindowAction().logistics.prerequisite,
            "opening the profession for a local intermediate is still offered")

        stage, action.workflowStage = "supply", "supply"
        F.Refresh()
        check(F.GetState().kind == "character" and not F.GetProfessionWindowAction(),
            "the supply phase also precedes opening a profession for a prerequisite")
        openProfession, nativeBusy = false, true
        F.Refresh()
        check(F.GetState().kind == "craft", "a native craft already in flight retains its owned display")
        nativeBusy = false
        prepared = {itemID = 220, quantity = 1, outputQuantity = 2}
        F.Refresh()
        check(F.GetState().kind == "craft" and F.GetState().nativeCraftPrepared == 1,
            "the live prepared native craft stays visible until its handoff settles")
        prepared, vendor = nil, true
        F.Refresh()
        check(F.GetState().kind == "vendor" and F.GetState().contextOpen and F.GetState().canAct,
            "actionable current vendor acquisition retains its live interaction")

        local workbench = env.CreateFrame("Frame", nil, env.UIParent)
        local dock = env.CreateFrame("Frame", nil, workbench)
        F.SetProfessionSurfaceReader(function()
            return workbench, true, F.GetProfessionWindowAction() and dock or nil
        end)
        vendor, stage, action.workflowStage = false, nil, nil
        F.Refresh()
        check(F.GetState().kind == "craft" and F.frame == reminder and reminder.point[2] == dock,
            "the ready companion craft docks below the workbench queue")

        vendor, crafting = true, true
        local readsBefore = vendorReads
        F.Refresh()
        local running = F.GetState()
        check(running.kind == "crafting" and running.items[220] == 2 and not running.items[202]
            and not running.canAct and vendorReads == readsBefore,
            "a running craft displays its own output without querying or offering vendor reagents")
        check(F.GetProfessionWindowAction() == running and F.frame == reminder and F.icons[1] == badge
            and reminder.point[2] == dock and badge.itemID == 220 and not badge:IsEnabled()
            and reminder.label:GetText():find("Crafting", 1, true),
            "the running craft uses the ready craft dock and disables its badge")
        local activeBefore, readyBefore = activeCraftReads, readyReads
        remainingCraftOutput = 1
        F.RefreshCraftProgress()
        local progress = F.GetState()
        check(progress ~= running and progress == F.GetProfessionWindowAction()
            and progress.items[220] == 1 and reminder.point[2] == dock
            and badge.count:GetText() == "1" and not badge:IsEnabled(),
            "confirmed output updates both Pending surfaces in place")
        check(activeCraftReads == activeBefore + 1 and readyReads == readyBefore and vendorReads == readsBefore,
            "craft progress does not rebuild ready actions or acquisition plans")
        F.RefreshCraftProgress()
        check(F.GetState() == progress, "duplicate progress retains the painted action")
        remainingCraftOutput = 0
        F.RefreshCraftProgress()
        running = F.GetState()
        check(running.kind == "crafting" and running.items[220] == 0
            and running == F.GetProfessionWindowAction() and reminder.point[2] == dock
            and badge.count:GetText() == "0" and not badge:IsEnabled(),
            "the last confirmed output keeps the disabled countdown visible during settlement")
        F.ClickProfessionWindowAction(running)
        crafting, stage, action.workflowStage = false, "supply", "supply"
        F.RefreshCraftProgress()
        check(F.GetState() == running and vendorReads == readsBefore,
            "ending a batch waits for the normal stage refresh")
        F.Refresh()
        check(F.GetState().kind == "vendor" and F.GetState().canAct and vendorReads > readsBefore,
            "the next restock action returns when the craft settles")
        check(reminder.point[2] == dock and F.GetProfessionWindowAction().vendorKey == vendorKey
            and badge.itemID == 202 and badge:IsEnabled() and reminder.label:GetText():find("Get", 1, true),
            "the actionable vendor reminder uses the same under-queue dock and badge as crafting")

        vendorReady, noReady, noAction, stage = false, true, true, nil
        F.Refresh()
        check(reminder.point[2] == dock and F.GetProfessionWindowAction().kind == "vendor"
            and not badge:IsEnabled() and not F.GetState().canAct,
            "the passive vendor reminder stays in the queue dock with its click disabled")

        vendorReady, vendorItems = true, {[201] = 3, [202] = 4, [999] = 17}
        F.Refresh()
        check(reminder.point[2] == dock and reminder.itemCount == 2 and badge.itemID == 201
            and F.icons[2].itemID == 202 and reminder.label:GetText():find("(+1)", 1, true),
            "a multi-item vendor order fits two badges in the existing dock and marks the extra ingredient")
        local tooltipLines = {}
        env.GameTooltip = {SetOwner = function() end, ClearLines = function() end, Show = function() end,
            AddLine = function(_, line) tooltipLines[#tooltipLines + 1] = line end}
        badge:Fire("OnEnter")
        env.GameTooltip = nil
        local details = table.concat(tooltipLines, "\n")
        check(details:find("17 × 999", 1, true) or details:find("17 × Item999", 1, true),
            "the docked reminder tooltip lists the additional ingredient and quantity")
        badge:Fire("OnLeave")

        local previousInvoice = F.GetProfessionWindowAction()
        vendorKey = "invoice-2"
        F.Refresh()
        F.ClickProfessionWindowAction(previousInvoice)
        check(not boughtStage and F.GetProfessionWindowAction().vendorKey == vendorKey,
            "the workbench expires a vendor token when only the live offer key changes")
        st.hardware = true; F.icons[2]:Fire("OnClick"); st.hardware = false
        check(boughtStage == vendorKey, "the second docked badge acts on the exact whole vendor stage")

        F.SetProfessionSurfaceReader(function() end)
        workbench:Hide()
        check(reminder.point[2] == env.FluxExtraAbilityHost and reminder.itemCount == 3,
            "closing the workbench restores the full vendor reminder to the HUD")
        noReady = false

        vendor, stage, noAction, prerequisite = false, "prerequisite", true, false
        F.Refresh()
        check(not F.GetState() and not F.GetProfessionWindowAction(),
            "an outstanding prerequisite suppresses final crafting even without an actionable character switch")

        stage, action.workflowStage, noAction = nil, nil, false
        F.Refresh()
        check(F.GetState().kind == "craft", "final crafting returns when the earlier workflow stages finish")
        openProfession = true
        F.Refresh()
        check(not F.GetState() or F.GetState().kind ~= "character",
            "an ordinary logout action without a valid lease cannot be displayed")

        local missingVendor, inboxOpen, knownIncoming = true, false, {[203] = 3}
        local previousMail = st.flux.Mail
        st.flux.Mail = { IsRestockContextOpen = function() return inboxOpen end }
        action.actorKey, action.actorName = action.viewerKey, "Buyer"
        action.phase, action.workflowStage = "open-mailbox", "supply"
        check(F.RegisterLogisticsCraft({
            GetReady = function() end,
            Process = function() error("refresh must not start a craft") end,
            GetIncoming = function() return knownIncoming end,
            GetCharacterActions = function() return {action}, "supply" end,
            OpenCharacter = function() error("passive reminder must not open the mailbox") end,
            GetVendorStage = function()
                if missingVendor then return {key = "buy-before-mail", items = {[202] = 4}, beforeNetworkMail = true} end
            end,
            BuyVendorStage = function() error("a passive reminder must not buy reagents") end,
        }), "registers the requesting character's missing vendor reagents")
        check(F.GetState().kind == "vendor" and F.GetState().items[202] == 4 and not F.GetState().canAct,
            "known vendor reagents take priority over closed mailbox reminders")
        inboxOpen = true
        F.Refresh()
        check(F.GetState().kind == "mail" and F.GetState().items[203] == 3,
            "an open mailbox preserves collection of already purchased mail")
        inboxOpen, missingVendor, knownIncoming = false, false, {}
        F.RefreshLogistics()
        check(F.GetState().kind == "character" and F.GetState().phase == "open-mailbox",
            "the exact routing reminder resumes when the last vendor reagent is obtained")
        st.flux.Mail = previousMail
    end
end
print(("Auction restock follow-up integration: %d checks PASS; %d client/provider profiles; native actions/pixels/input/taint NOT RUN"):format(checks, profiles))
