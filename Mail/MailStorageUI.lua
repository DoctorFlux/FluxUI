local _, ns = ...
local FC = ns.MailStorageContext
local Storage, L = FC.MailStorage, FC.L.mailStorage
if not (Storage and L and ns.Flux.ItemWindow and CreateFrame) then return end

local SLOT, GAP, DEFAULT_ROWS = 36, 5, 5
local STEP = SLOT + GAP
local MENU_STACK_LIMIT, MENU_PAGE_JUMP = 12, 10
local WIDTH, GRID_TOP, GRID_BOTTOM, GRID_LEFT, GRID_RIGHT = 360, 91, 27, 15, 16
local MIN_WIDTH, MAX_WIDTH = 286, 720
local MIN_HEIGHT, MAX_HEIGHT = GRID_TOP + GRID_BOTTOM + STEP, GRID_TOP + GRID_BOTTOM + 11 * STEP
local ALT_WIDTH, ALT_ROWS, ALT_STEP, ALT_ROLE_ICONS = 254, 9, 32, 7
local ALT_CARD_GAP = 4
local ALT_LIST_LEFT, ALT_LIST_RIGHT = 8, 20
local DELIVERY_HEADER, MAILBOX_HEADER = 86, 44
local ALT_LIST_HEIGHT = DELIVERY_HEADER + 4 * ALT_STEP
local panel, window, mailboxHost, mailboxSendHost, mailboxLauncher, hookedMail, toolbar, recipientPalette
local recipients, currentRecipient, altOffset
local EMPTY = {}
local view, sourceEntries, stacks, filtered
local columns, rows, scrollRow, lastScrollRow = 1, 1, 0, 0
local sortMode, sortStacks
local selectedOwner, mode, explicitlyOpened
local selectedCategory, selectedCategoryName
local classifiedItemIDs
local dismissed, obscured, automaticHide, hoveredTile, building
local query, visibleSlots = "", 0
local placementDirty, toolbarPlacementDirty, layoutQueued = true, true, false
local timer, scheduledAt, nextDetailAt, nextMarkerAt

local function viewportTop()
    return panel.embedded and 31 or GRID_TOP
end

local function viewportBottom()
    return panel.embedded and 23 or GRID_BOTTOM
end

local function expiresIn(entry, now)
    if not entry.expiresAt then return nil end
    return entry.expiresAt - now
end

local function countdown(entry, now)
    local remaining = expiresIn(entry, now)
    if not remaining then return L.expiryUnknown end
    if remaining <= 0 then return L.expired end
    local minutes = math.ceil(remaining / 60)
    return L.countdown:format(math.floor(minutes / 1440), math.floor(minutes / 60) % 24, minutes % 60)
end

local function itemName(item)
    local linkName = not item.name and item.link and item.link:match("|h%[(.-)%]|h")
    return item.name or linkName or L.unknownItem:format(item.itemID or 0)
end

local function deadlineText(entry)
    if not date then return end
    if entry.expectedReturnAt then
        return L.returnsAt:format(date(L.dateFormat, entry.expectedReturnAt))
    elseif entry.expiresAt then
        return L.expiresAt:format(date(L.dateFormat, entry.expiresAt))
    end
end

local function earlierStack(first, second)
    local firstDeadline, secondDeadline = first.entry.expiresAt or math.huge, second.entry.expiresAt or math.huge
    if firstDeadline ~= secondDeadline then return firstDeadline < secondDeadline end
    if first.entry.id ~= second.entry.id then return first.entry.id < second.entry.id end
    return first.item.slot < second.item.slot
end

local function groupMemberLabel(stack, detail)
    local text = L.groupedStackDeadline:format(stack.item.count, detail)
    if stack.entry.senderName then text = text .. " · " .. L.sender:format(stack.entry.senderName) end
    return text
end

local function sendTabVisible()
    return _G.SendMailFrame and _G.SendMailFrame:IsVisible()
end

local function label(parent, font, anchor, x, y, width)
    local text = parent:CreateFontString(nil, "OVERLAY", font)
    text:SetPoint(anchor, x, y)
    if width then text:SetWidth(width) end
    text:SetJustifyH("LEFT")
    return text
end

local function button(parent, text, width, click)
    local control = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    control:SetSize(width, 22)
    control:SetText(text)
    control:SetScript("OnClick", click)
    return control
end

local function enabled(control, value)
    value = not not value
    if control.storageEnabled ~= value then
        control.storageEnabled = value
        control:SetEnabled(value)
    end
end

local function setText(region, value)
    if region.storageText ~= value then
        region.storageText = value
        region:SetText(value)
    end
end

local refresh, updateTime
local function showExpiryTooltip(tile, now)
    local stack = tile.stack
    if not stack or not GameTooltip then return end
    now = now or Storage.Now()
    GameTooltip:SetOwner(tile, "ANCHOR_RIGHT")
    local link, itemID = stack.item.link, stack.item.itemID
    if GameTooltip.SetHyperlink and not (issecretvalue and issecretvalue(link)) and type(link) == "string" and link ~= "" then
        GameTooltip:SetHyperlink(link)
    elseif not (issecretvalue and issecretvalue(itemID)) and type(itemID) == "number" and itemID > 0 and GameTooltip.SetHyperlink then
        GameTooltip:SetHyperlink("item:" .. itemID)
    else
        GameTooltip:SetText(itemName(stack.item))
    end
    if stack.members then
        GameTooltip:AddLine(L.groupedStacks:format(stack.count, #stack.members), 1, 1, 1)
    end
    local expiry = countdown(stack.entry, now)
    if stack.entry.returned then expiry = L.returned .. " · " .. expiry end
    GameTooltip:AddLine(expiry, 1, 0.83, 0.25)
    local hint = view and view.offline and L.openOwner:format(view.owner or L.storageOwner)
        or stack.members and L.groupedHint or L.selectHint
    GameTooltip:AddLine(hint, 0.75, 0.75, 0.75, true)
    local remaining = expiresIn(stack.entry, now)
    nextDetailAt = remaining and remaining > 0 and now + (remaining - 1) % 60 + 1 or nil
    GameTooltip:Show()
    hoveredTile = tile
end

local function hideExpiryTooltip()
    if not hoveredTile then return end
    if GameTooltip and GameTooltip:IsOwned(hoveredTile) then GameTooltip:Hide() end
    hoveredTile, nextDetailAt = nil, nil
end

local function updateMarkers(now)
    nextMarkerAt = nil
    for index = 1, visibleSlots do
        local tile = panel.tiles[index]
        local stack = tile.stack
        local remaining = expiresIn(stack.entry, now)
        local urgent = remaining ~= nil and remaining <= 86400
        local marker = urgent and "urgent" or stack.hasReturned and "returned" or nil
        if marker ~= tile.marker then
            tile.marker = marker
            if marker == "urgent" then
                tile.expiry:SetColorTexture(0.94, 0.33, 0.23)
            elseif marker then
                tile.expiry:SetColorTexture(1, 0.68, 0.24)
            end
            tile.expiry:SetShown(marker ~= nil)
        end
        if remaining and not urgent then
            local deadline = stack.entry.expiresAt - 86400
            nextMarkerAt = math.min(nextMarkerAt or deadline, deadline)
        end
    end
end

local function cancelTimer()
    if not timer then return end
    timer:Cancel()
    timer, scheduledAt = nil, nil
end

local function scheduleTime(now)
    local deadline = nextDetailAt or nextMarkerAt
    if nextDetailAt and nextMarkerAt then deadline = math.min(nextDetailAt, nextMarkerAt) end
    local expiry = view and view.offline and view.earliest
    if expiry then deadline = math.min(deadline or expiry, expiry) end
    if deadline == scheduledAt then return end
    cancelTimer()
    if not deadline or not C_Timer.NewTimer then return end
    scheduledAt = deadline
    timer = C_Timer.NewTimer(math.max(0.1, deadline - now), function()
        timer, scheduledAt = nil, nil
        if not panel:IsVisible() then return end
        if view and view.offline and view.earliest and view.earliest <= Storage.Now() then
            refresh()
        else
            updateTime()
        end
    end)
end

updateTime = function(markers)
    local now = Storage.Now()
    if markers or nextMarkerAt and now >= nextMarkerAt then updateMarkers(now) end
    if nextDetailAt and now >= nextDetailAt then
        if hoveredTile and GameTooltip:IsOwned(hoveredTile) then
            showExpiryTooltip(hoveredTile, now)
        else
            hoveredTile, nextDetailAt = nil, nil
        end
    end
    scheduleTime(now)
end

local makeTile
local function fitGrid(compact)
    local width, height = panel:GetSize()
    local top = viewportTop()
    local step = panel.embedded and 39 or STEP
    local gap = step - SLOT
    local availableWidth = math.max(0, width - (panel.embedded and 20 or GRID_LEFT + GRID_RIGHT))
    local newColumns = math.max(1, math.floor((availableWidth + gap) / step))
    if panel.embedded then
        local ownerWidth = math.max(1, width - 102)
        if panel.owner._fluxModern == false and UIDropDownMenu_SetWidth then
            UIDropDownMenu_SetWidth(panel.owner, math.max(1, ownerWidth - 32))
        end
        panel.owner:SetWidth(ownerWidth)
    end
    if compact and not panel.embedded and not window.fixedSize and not window.sizing then
        local compactRows = math.min(DEFAULT_ROWS, math.max(1, math.ceil(#filtered / newColumns)))
        local compactHeight = top + GRID_BOTTOM + compactRows * STEP
        if height ~= compactHeight then
            panel.layingOut = true
            window:SetHeight(compactHeight)
            panel.layingOut = nil
            height = compactHeight
        end
    end
    local availableHeight = math.max(0, height - top - viewportBottom())
    local contentWidth, contentHeight = math.max(1, availableWidth), math.max(1, availableHeight)
    if panel.contentWidth ~= contentWidth or panel.contentHeight ~= contentHeight then
        panel.contentWidth, panel.contentHeight = contentWidth, contentHeight
        panel.content:SetSize(contentWidth, contentHeight)
    end
    local newRows = availableWidth >= SLOT and math.floor((availableHeight + gap) / step) or 0
    local changed = newColumns ~= columns or newRows ~= rows
    if newColumns ~= columns then scrollRow = math.floor(scrollRow * columns / newColumns) end
    columns, rows = newColumns, newRows
    return changed
end


local UNKNOWN_ICON = "Interface\\Icons\\INV_Misc_QuestionMark"
local itemIconRequests = {}

local resolveTileTexture = ns.Flux.ItemWindow.ResolveItemTexture or function(_, savedTexture) return savedTexture end

local function setTileTexture(tile, texture)
    if tile.texture ~= texture then
        tile.texture = texture
        tile.icon:SetTexture(texture)
    end
end

local function requestTileTexture(itemID)
    if issecretvalue and issecretvalue(itemID) or type(itemID) ~= "number"
        or itemID < 1 or itemID % 1 ~= 0 or itemIconRequests[itemID]
        or not Item or not Item.CreateFromItemID then return end
    if C_Item then
        if C_Item.DoesItemExistByID and not C_Item.DoesItemExistByID(itemID) then return end
        if C_Item.IsItemDataCachedByID and C_Item.IsItemDataCachedByID(itemID) then return end
    end
    local item = Item:CreateFromItemID(itemID)
    if not item or not item.ContinueOnItemLoad then return end

    itemIconRequests[itemID] = true
    local texture
    item:ContinueOnItemLoad(function()
        texture = resolveTileTexture(itemID)
        if not texture or not panel or not panel:IsShown() then return end
        for index = 1, visibleSlots do
            local tile = panel.tiles[index]
            local stack = tile.stack
            if tile.texture == UNKNOWN_ICON and stack and stack.item.itemID == itemID and tile:IsVisible() then
                setTileTexture(tile, texture)
            end
        end
    end)
    return texture
end

local function renderGrid()
    if not (panel and panel.content and panel.scroll and panel.tiles and filtered) then return end
    lastScrollRow = rows > 0 and math.max(0, math.ceil(#filtered / columns) - rows) or 0
    scrollRow = math.min(scrollRow, lastScrollRow)
    local scroll = panel.scroll
    scroll.syncing = true
    if scroll.maximumRow ~= lastScrollRow then
        scroll.maximumRow = lastScrollRow
        scroll:SetMinMaxValues(0, math.max(1, lastScrollRow))
        scroll:SetShown(lastScrollRow > 0)
    end
    if scroll:GetValue() ~= scrollRow then scroll:SetValue(scrollRow) end
    scroll.syncing = nil
    local first = scrollRow * columns
    local count = math.min(columns * rows, #filtered - first)
    local step = panel.embedded and 39 or STEP
    for index = 1, math.max(visibleSlots, count) do
        local tile = panel.tiles[index]
        if not tile then
            tile = makeTile(panel.content)
            panel.tiles[index] = tile
        end
        if index <= count and (tile.columns ~= columns or tile.step ~= step) then
            tile.columns, tile.step = columns, step
            tile:ClearAllPoints()
            tile:SetPoint("TOPLEFT", (index - 1) % columns * step, -math.floor((index - 1) / columns) * step)
        end
        local stack = index <= count and filtered[first + index] or nil
        if tile == hoveredTile and tile.stack ~= stack then hideExpiryTooltip() end
        tile.stack = stack
        local quantity = stack and stack.count
        setText(tile.count, quantity and tostring(quantity) or "")
        local occupied = stack ~= nil
        if tile.occupied ~= occupied then
            tile.occupied = occupied
            tile:SetShown(occupied)
        end
        if stack then
            local item = stack.item
            local texture = resolveTileTexture(item.itemID, item.texture)
                or requestTileTexture(item.itemID)
            setTileTexture(tile, texture or UNKNOWN_ICON)
            ns.Flux.ItemWindow.SetItemSlotQuality(tile, stack.quality, item)
        elseif tile.marker then
            tile.marker = nil
            tile.expiry:Hide()
        end
    end
    visibleSlots = count
    setText(panel.empty, query == "" and L.inventoryEmpty or L.searchEmpty)
    panel.empty:SetShown(#filtered == 0)
end

local function stackSearchText(stack)
    local search = stack.searchText
    if search then return search end
    local words, seen = {itemName(stack.item)}, {}
    if stack.members then
        for _, member in ipairs(stack.members) do
            local sender = member.entry.senderName
            if sender and not seen[sender] then
                seen[sender] = true
                words[#words + 1] = sender
            end
        end
    elseif stack.entry and stack.entry.senderName then
        words[#words + 1] = stack.entry.senderName
    end
    search = table.concat(words, " "):lower()
    stack.searchText = search
    return search
end

local function classifyCategories()
    local account = ns.Flux.AccountInventory
    local byItem = {}
    classifiedItemIDs = {}
    if selectedCategory == false then
        selectedCategoryName = L.uncategorized
    else
        local category = account.GetCategorySettings(selectedCategory)
        selectedCategoryName = category and category.name
        if not category then selectedCategory = nil end
    end
    for _, stack in ipairs(stacks) do
        local item = stack.item
        local itemID, link = item.itemID, item.link
        if (issecretvalue and issecretvalue(itemID)) or type(itemID) ~= "number"
            or itemID < 1 or itemID % 1 ~= 0 then itemID = nil end
        if (issecretvalue and issecretvalue(link)) or type(link) ~= "string" or link == "" then link = nil end
        local key = link or itemID
        local category = key and byItem[key]
        if category == nil then
            category = key and account.ClassifyItem(itemID, link) or false
            if key then byItem[key] = category end
        end
        stack.category = category or false
        if itemID then classifiedItemIDs[itemID] = true end
    end
end

local function filterGrid()
    if selectedCategory ~= nil and not classifiedItemIDs then classifyCategories() end
    filtered = stacks
    if query ~= "" or mode == "expiring" or selectedCategory ~= nil then
        filtered = {}
        local now = Storage.Now()
        for _, stack in ipairs(stacks) do
            local remaining = expiresIn(stack.entry, now)
            if (mode ~= "expiring" or remaining and remaining <= 86400)
                and (selectedCategory == nil or selectedCategory == stack.category)
                and (query == "" or stackSearchText(stack):find(query, 1, true)) then
                filtered[#filtered + 1] = stack
            end
        end
    end
    fitGrid(true)
    renderGrid()
end

local function renderStatus()
    if view.offline then
        setText(panel.status, selectedCategoryName or "")
        return
    end
    local outside = math.max(0, (view.total or 0) - (view.loaded or 0))
    local renewals = view.renewals or 0
    local message = view.status
    if (not message or message == "") and view.busy then message = L.preparing end
    local notice = message and message ~= "" and message or outside > 0 and L.moreMail:format(outside)
        or renewals > 0 and L.renewals:format(renewals)
    setText(panel.status, notice or selectedCategoryName or "")
end

local function scrollTo(row)
    if not filtered then return end
    row = math.min(lastScrollRow, math.max(0, math.floor(row + 0.5)))
    if row == scrollRow then return end
    scrollRow = row
    renderGrid()
    updateTime(true)
end

local function mouseWheel(_, delta)
    scrollTo(scrollRow - delta)
end

local showSendError, openParcelActions

local function takeStack(stack, observedEntries)
    if not view or view.busy or not panel:IsShown() then return end
    if observedEntries and observedEntries ~= sourceEntries then
        showSendError(L.stackChanged)
        return
    end
    local ok, reason = Storage.Take(stack.entry.id, stack.item.slot)
    if not ok then showSendError(reason) end
end

makeTile = function(parent)
    local tile = CreateFrame("Button", nil, parent)
    tile:SetSize(SLOT, SLOT)
    tile:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    tile:EnableMouseWheel(true)
    tile:SetScript("OnMouseWheel", mouseWheel)
    ns.Flux.ItemWindow.CreateItemSlotArt(tile)

    tile.expiry = tile:CreateTexture(nil, "OVERLAY")
    tile.expiry:SetSize(8, 3)
    tile.expiry:SetPoint("TOPLEFT", 3, -3)
    tile.expiry:Hide()

    tile:SetScript("OnEnter", function(self)
        local now = Storage.Now()
        showExpiryTooltip(self, now)
        scheduleTime(now)
    end)
    tile:SetScript("OnLeave", function(self)
        if hoveredTile == self then
            hideExpiryTooltip()
            scheduleTime(Storage.Now())
        end
    end)
    tile:SetScript("OnClick", function(self, mouseButton)
        local stack = self.stack
        if not stack then return end
        if view and view.offline then
            showSendError(L.openOwner:format(view.owner or L.storageOwner))
            return
        end
        if mouseButton == "RightButton" then
            hideExpiryTooltip()
            scheduleTime(Storage.Now())
            openParcelActions(self, stack)
        else
            takeStack(stack)
        end
    end)
    return tile
end

local closeVisit
showSendError = function(reason)
    if not reason or reason == "" then return end
    if UIErrorsFrame and UIErrorsFrame.AddMessage then
        UIErrorsFrame:AddMessage(reason, 1, 0.30, 0.23)
    elseif print then
        print(reason)
    end
end

local function addRenewAction(menu, stack)
    menu:CreateButton(stack.entry.returned and L.resendParcel or L.returnParcel, function()
        if view and not view.busy then
            local ok, reason = Storage.Renew(stack.entry.id)
            if not ok then showSendError(reason) end
        end
    end):SetEnabled(not view.busy)
end

openParcelActions = function(tile, stack, memberPage)
    if not (view and MenuUtil and MenuUtil.CreateContextMenu) then return end
    MenuUtil.CreateContextMenu(tile, function(_, root)
        root:CreateTitle(itemName(stack.item))
        if stack.members then
            local now, observedEntries = Storage.Now(), sourceEntries
            local total = #stack.members
            local pages = math.ceil(total / MENU_STACK_LIMIT)
            memberPage = math.min(pages, math.max(1, memberPage or 1))
            local first = (memberPage - 1) * MENU_STACK_LIMIT + 1
            local last = math.min(total, first + MENU_STACK_LIMIT - 1)
            if pages > 1 then
                root:CreateTitle(L.groupedStackRange:format(first, last, total))
                if root.SetScrollMode then root:SetScrollMode(320) end
            end
            for index = first, last do
                local attachment = stack.members[index]
                local text = groupMemberLabel(attachment, deadlineText(attachment.entry) or countdown(attachment.entry, now))
                local actions = root:CreateButton(text)
                actions:CreateButton(L.takeStack, function() takeStack(attachment, observedEntries) end):SetEnabled(not view.busy)
                addRenewAction(actions, attachment)
            end
            if pages > 1 then
                local function addPage(label, destination)
                    root:CreateButton(label, function()
                        C_Timer.After(0, function()
                            if panel:IsShown() and tile.stack == stack and sourceEntries == observedEntries then
                                openParcelActions(tile, stack, destination)
                            end
                        end)
                    end)
                end
                if memberPage > 1 then addPage(L.previousStackPage, memberPage - 1) end
                if memberPage < pages then addPage(L.nextStackPage, memberPage + 1) end
                if memberPage > 2 and pages > MENU_PAGE_JUMP then
                    addPage(L.earlierStackPages, math.max(1, memberPage - MENU_PAGE_JUMP))
                end
                if memberPage < pages - 1 and pages > MENU_PAGE_JUMP then
                    addPage(L.laterStackPages, math.min(pages, memberPage + MENU_PAGE_JUMP))
                end
            end
        else
            local deadline = deadlineText(stack.entry)
            if deadline then root:CreateTitle(deadline) end
            addRenewAction(root, stack)
        end
        root:CreateCheckbox(L.autoRenew, function() return view and view.autoRenew == true end, function()
            if view then Storage.SetAutoRenew(not view.autoRenew) end
        end)
    end)
end

local function nativeSendAvailable()
    local tab = _G.MailFrameTab2
    return sendTabVisible() or (tab and tab:IsShown() and (not tab.IsEnabled or tab:IsEnabled()))
end

local function openSendTab()
    if InCombatLockdown and InCombatLockdown() then return false end
    if not nativeSendAvailable() then return false end
    if not sendTabVisible() then
        local tab = _G.MailFrameTab2
        if tab and type(MailFrameTab_OnClick) == "function" then
            MailFrameTab_OnClick(tab, 2)
        elseif tab and tab.Click then
            tab:Click()
        end
    end
    return sendTabVisible()
end

local function draftHasAttachments()
    for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
        if HasSendMailItem and HasSendMailItem(slot) or GetSendMailItemLink and GetSendMailItemLink(slot) then
            return true
        end
    end
    return false
end

local function usesNormalMail()
    local mail = ns.Flux.Mail
    return not (mail and mail.GetSetting and mail.GetSetting("SendMail", "UseMailStorage") == true)
end

local function relayChoice()
    local account = ns.Flux.AccountInventory
    local queued = account and account.GetOutgoingStacks and account.GetOutgoingStacks()
    local relay = Storage.PreviewSelfRelay and Storage.PreviewSelfRelay(queued)
    return relay, queued and #queued > 0
end

local function deposit(recipient)
    if not view or view.busy or not Storage.IsOpen() or not openSendTab() then return end
    local relay = not recipient
    local nativeDraft = draftHasAttachments()
    if relay then
        local selected, queued = relayChoice()
        if not nativeDraft and not queued then
            toolbar.showStatus = true
            showSendError(FC.L.mailStorageMissingAttachments)
            return false
        end
        recipient = selected and selected.address
        if queued and not recipient then
            toolbar.showStatus = true
            showSendError(FC.L.mailStorageNoEligibleAlt)
            return false
        end
    end
    toolbar.showStatus = true
    local ok, reason
    if recipient then
        local normalMail = not relay and usesNormalMail()
        local action = relay and Storage.DepositSelf or Storage.Deposit
        if normalMail then action = Storage.SendNormal end
        if type(action) ~= "function" then return end
        local account = ns.Flux.AccountInventory
        local mail = ns.Flux.Mail
        if not nativeDraft and account and account.SendVirtualQueueToAlt
            and account.GetOutgoingStacks and #account.GetOutgoingStacks() > 0
            and mail and mail.IsExpandedSendActive and mail.IsExpandedSendActive() then
            ok, reason = account.SendVirtualQueueToAlt(recipient, normalMail, relay)
        elseif account and account.SendQueuedToAlt then
            ok, reason = account.SendQueuedToAlt(recipient, normalMail, action, relay)
        else
            ok, reason = action(recipient)
        end
    else
        ok, reason = Storage.DepositSelf()
    end
    if not ok and (not view or view.status ~= reason) then showSendError(reason) end
    return ok
end

local function deferRefresh()
    placementDirty, toolbarPlacementDirty = true, true
    if layoutQueued then return end
    layoutQueued = true
    C_Timer.After(0, function()
        layoutQueued = false
        refresh()
    end)
end

local function makeScrollBar(parent, top, bottom, onValue, wheel)
    local scroll = CreateFrame("Slider", nil, parent)
    scroll:SetWidth(12)
    scroll:SetPoint("TOPRIGHT", -5, top)
    scroll:SetPoint("BOTTOMRIGHT", -5, bottom)
    scroll:SetOrientation("VERTICAL")
    scroll:SetMinMaxValues(0, 1)
    scroll:SetValueStep(1)
    if scroll.SetObeyStepOnDrag then scroll:SetObeyStepOnDrag(true) end
    scroll:SetThumbTexture("Interface\\Buttons\\UI-ScrollBar-Knob")
    scroll:GetThumbTexture():SetSize(12, 16)
    local track = scroll:CreateTexture(nil, "BACKGROUND")
    track:SetPoint("TOP", 0, -2)
    track:SetPoint("BOTTOM", 0, 2)
    track:SetWidth(2)
    track:SetColorTexture(0.65, 0.65, 0.65, 0.3)
    scroll:SetScript("OnValueChanged", function(self, value)
        if not self.syncing then onValue(value) end
    end)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", wheel)
    scroll:Hide()
    return scroll
end

local function setSizeBounds()
    if window.SetResizeBounds then
        window:SetResizeBounds(MIN_WIDTH, MIN_HEIGHT, MAX_WIDTH, MAX_HEIGHT)
    else
        window:SetMinResize(MIN_WIDTH, MIN_HEIGHT)
        window:SetMaxResize(MAX_WIDTH, MAX_HEIGHT)
    end
end

local function positionGrid()
    local top, bottom = viewportTop(), viewportBottom()
    local left, right = GRID_LEFT, GRID_RIGHT
    if panel.embedded then left, right = 8, 12 end
    panel.viewport:ClearAllPoints()
    panel.viewport:SetPoint("TOPLEFT", left, -top)
    panel.viewport:SetPoint("BOTTOMRIGHT", -right, bottom)
    panel.empty:ClearAllPoints()
    panel.empty:SetPoint("TOPLEFT", left + 2, -top)
    panel.empty:SetPoint("TOPRIGHT", -right, -top)
    panel.scroll:ClearAllPoints()
    local scrollX = panel.embedded and 0 or -5
    panel.scroll:SetPoint("TOPRIGHT", scrollX, -top)
    panel.scroll:SetPoint("BOTTOMRIGHT", scrollX, bottom)
end

local function positionFilters()
    local header = panel.embedded and panel:GetParent().filterHeader
    local owner, options, search = panel.owner, panel.options, panel.search
    owner:ClearAllPoints()
    options:ClearAllPoints()
    search:ClearAllPoints()
    if header then
        owner:SetPoint("TOPLEFT", header, "TOPLEFT", 8, 0)
    else
        owner:SetWidth(170)
        owner:SetPoint("TOPLEFT", 13, -29)
    end
    options:SetPoint("LEFT", owner, "RIGHT", 6, 0)
    local searchTop = panel.embedded and -3 or -57
    search:SetPoint("TOPLEFT", 8, searchTop)
    search:SetPoint("TOPRIGHT", -8, searchTop)
    positionGrid()
end

local function canSendToAlt(recipient, ordinary)
    if ordinary then
        local transfer = Storage.Transfer
        return type(Storage.SendNormal) == "function" and (recipient.normalEligible == true
            or recipient.itemsOnly == true and transfer and not transfer.HasMoney())
    end
    return recipient.eligible == true
end

local function displayRecipientName(recipient)
    local name = recipient.name or recipient.address
    for _, suffix in ipairs({recipient.realm or "", recipient.ruleset or ""}) do
        if suffix ~= "" and name:sub(-#suffix - 1):lower() == "-" .. suffix:lower() then
            return name:sub(1, -#suffix - 2)
        end
    end
    if not recipient.name then return name:match("^(.*)%-[^-]+$") or name end
    return name
end

local function matchesRecipient(recipient, query)
    if recipient.displayName:lower():find(query, 1, true) then return true end
    local assignments = recipient.assignments
    if not assignments then return false end
    if (assignments.group or ""):lower():find(query, 1, true) then return true end
    for _, profession in ipairs(assignments.professions) do
        if profession:lower():find(query, 1, true) then return true end
    end
    for _, role in ipairs(assignments.roles) do
        if role.label:lower():find(query, 1, true) then return true end
    end
    for _, category in ipairs(assignments.categories) do
        if category:lower():find(query, 1, true) then return true end
    end
    return false
end

local function recipientClassColor(recipient)
    local colors = CUSTOM_CLASS_COLORS or RAID_CLASS_COLORS
    return colors and recipient.class and colors[recipient.class]
end

local function prepareRecipientBadges(recipient)
    local assignments = recipient and recipient.assignments
    if not assignments then return end
    local skills, roles = {}, {}
    for _, name in ipairs(assignments.professions) do
        skills[#skills + 1] = {label = name, icon = assignments.professionIcons and assignments.professionIcons[name] or 134400}
    end
    for _, role in ipairs(assignments.roles) do
        local badges = role.secondaryProfession and skills or roles
        badges[#badges + 1] = role
    end
    assignments.skillBadges, assignments.roleBadges = skills, roles
end

local function paintRecipientRow(control, recipient)
    setText(control.nameText, recipient.displayName)
    local color = recipientClassColor(recipient)
    control.nameText:SetTextColor(color and color.r or 1, color and color.g or 1, color and color.b or 1)
    local assignments = recipient.assignments
    local level = assignments and assignments.level
    setText(control.level, level and ("Lv %d"):format(level) or mailboxLauncher and "Lv ?" or "")
    local skills = assignments and assignments.skillBadges or EMPTY
    for index, badge in ipairs(control.professionBadges) do
        local skill = skills[index]
        badge.assignment = skill
        badge:SetShown(skill ~= nil)
        if skill then badge.art:SetTexture(skill.icon) end
    end
    local roles = assignments and assignments.roleBadges or EMPTY
    local shown, hidden = math.min(#roles, ALT_ROLE_ICONS), math.max(0, #roles - ALT_ROLE_ICONS)
    control.more:SetShown(hidden > 0)
    if hidden > 0 then
        control.more:SetPoint("BOTTOMLEFT", 9 + shown * 23, 5)
        control.more.text:SetText(L.moreAssignments:format(hidden))
    end
    for index, icon in ipairs(control.roleIcons) do
        local role = roles[index]
        icon.assignment = role
        icon:SetShown(role ~= nil)
        if role then
            icon.art:SetTexture(role.icon)
            icon:SetPoint("BOTTOMLEFT", 9 + (index - 1) * 23, 5)
        end
    end
end

local function recipientHeight(recipient)
    local assignments = recipient and recipient.assignments
    return ALT_STEP + (assignments and #assignments.skillBadges > 0 and 22 or 0)
        + (assignments and #assignments.roleBadges > 0 and 21 or 0)
end

local function placeRecipientCard(control, y, height)
    if control.cardY == y and control.cardHeight == height then return end
    control.cardY, control.cardHeight = y, height
    control:SetPoint("TOPLEFT", ALT_LIST_LEFT, -y)
    control:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, -y)
    control:SetHeight(height)
end

local function outgoingRecipients()
    local list = {}
    for _, recipient in ipairs(Storage.Recipients(nil, true)) do
        if canSendToAlt(recipient, true) or canSendToAlt(recipient, false) then
            recipient.displayName = displayRecipientName(recipient)
            list[#list + 1] = recipient
        end
    end
    local account = ns.Flux.AccountInventory
    if not mailboxLauncher then return list end
    local names = ns.Flux.PlayerName
    local playerName = names and names.GetFullName and names.GetFullName("player") or UnitName and UnitName("player")
    local _, playerClass
    if UnitClass then _, playerClass = UnitClass("player") end
    local current = {current = true, displayName = playerName or YOU or "Current character", class = playerClass}
    if not (account and account.GetCharacters and account.GetCharacterRolePresentation) then return list, current end
    local byID, byKey, profiles = {}, {}, {}
    for _, row in ipairs(account.GetCharacters()) do
        profiles[row.key] = row
        if row.guid then byKey[row.guid] = row end
        if row.current then
            current.displayName = playerName or row.name or current.displayName
            current.class = playerClass or row.class
            current.balance = row.money
            local summary = account.GetCharacterSummary and account.GetCharacterSummary(row)
            current.assignments = {roles = account.GetCharacterRolePresentation(row), categories = {},
                group = row.group, priority = row.priority, level = summary and summary.level,
                professions = summary and summary.professions or EMPTY,
                professionIcons = summary and summary.professionIcons,
                professionsObserved = summary and summary.professionsObserved}
            byID[row.id] = current.assignments
        end
    end
    if not current.assignments and account.GetCharacterSummary then
        local summary = account.GetCharacterSummary({current = true})
        current.assignments = {roles = EMPTY, categories = EMPTY, professions = summary.professions,
            professionIcons = summary.professionIcons, professionsObserved = summary.professionsObserved, level = summary.level}
    end
    local inventory = ns.Flux.Inventory
    local resolve = inventory and inventory.Store and inventory.Store.ResolveAccountRecipient
    for _, recipient in ipairs(list) do
        local row = byKey[recipient.key] or profiles[recipient.profileKey]
        if not row and resolve then row = profiles[resolve(recipient.address)] end
        if row then
            recipient.class = recipient.class or row.class
            recipient.balance = recipient.normalEligible and row.money or nil
            recipient.providerKey = row.key
            local assignments = byID[row.id]
            if not assignments then
                local summary = account.GetCharacterSummary and account.GetCharacterSummary(row, recipient)
                assignments = {roles = account.GetCharacterRolePresentation(row), categories = {},
                    priority = row.priority, group = row.group, level = summary and summary.level,
                    professions = summary and summary.professions or EMPTY,
                    professionIcons = summary and summary.professionIcons,
                    professionsObserved = summary and summary.professionsObserved}
                byID[row.id] = assignments
            end
            recipient.assignments = assignments
        elseif account.GetCharacterSummary then
            local summary = account.GetCharacterSummary(nil, recipient)
            recipient.assignments = {roles = EMPTY, categories = EMPTY, professions = summary.professions,
                professionIcons = summary.professionIcons, professionsObserved = summary.professionsObserved, level = summary.level}
        end
    end
    if account.ListCategories and account.GetCategorySettings then
        for _, category in ipairs(account.ListCategories()) do
            local settings = account.GetCategorySettings(category.id)
            for _, owner in ipairs(settings and settings.destinations or EMPTY) do
                local assignments = byID[owner]
                if assignments then assignments.categories[#assignments.categories + 1] = category.name end
            end
        end
    end
    prepareRecipientBadges(current)
    for _, recipient in ipairs(list) do prepareRecipientBadges(recipient) end
    return list, current
end

local updateGoldActions
local function paintRecipients()
    local area = recipientPalette
    if not area or not area.search or not area:IsShown() or not view then return end
    local normalMail = usesNormalMail()
    if not recipients then recipients, currentRecipient = outgoingRecipients() end
    local current = area.assignCurrent
    if current and current.recipient ~= currentRecipient then
        current.recipient = currentRecipient
        paintRecipientRow(current, currentRecipient)
    end
    area.listTop = area.firstRow
    if current then
        local height = recipientHeight(currentRecipient)
        placeRecipientCard(current, area.firstRow, height)
        area.listTop = area.firstRow + height + ALT_CARD_GAP + 3
    end
    local query = area.search:GetText():match("^%s*(.-)%s*$"):lower()
    if area.searchSource ~= recipients or area.query ~= query then
        area.searchSource, area.query = recipients, query
        if query == "" then
            area.matches = recipients
        else
            area.matches = {}
            for _, recipient in ipairs(recipients) do
                if matchesRecipient(recipient, query) then area.matches[#area.matches + 1] = recipient end
            end
        end
    end
    local matches = area.matches
    if area.self then enabled(area.self, not view.busy and nativeSendAvailable()) end
    enabled(area.normalMail, type(Storage.SendNormal) == "function" and not view.busy)
    enabled(area.storageMail, not view.busy)
    if area.funding and updateGoldActions then updateGoldActions(area) end
    area.normalMail.active:SetShown(normalMail)
    area.storageMail.active:SetShown(not normalMail)

    local hostHeight = mailboxSendHost and mailboxSendHost:GetHeight() or 0
    local height = hostHeight > 0 and math.max(area.listTop + ALT_STEP, hostHeight - 8)
        or area.listTop + math.max(1, math.min(4, #matches)) * (ALT_STEP + ALT_CARD_GAP)
    local space = height - area.listTop
    if area.listHeight ~= height then
        area.listHeight = height
        area.list:SetHeight(height)
        area:SetHeight(height + (mailboxLauncher and 0 or 48))
    end
    local lastRows, measured = 0, 0
    for index = #matches, math.max(1, #matches - ALT_ROWS + 1), -1 do
        measured = measured + recipientHeight(matches[index]) + ALT_CARD_GAP
        if lastRows > 0 and measured - ALT_CARD_GAP > space then break end
        lastRows = lastRows + 1
    end
    local maxOffset = math.max(0, #matches - lastRows)
    altOffset = math.max(0, math.min(altOffset or 0, maxOffset))
    local scroll = area.scroll
    if scroll.cardTop ~= area.listTop then
        scroll.cardTop = area.listTop
        scroll:SetPoint("TOPRIGHT", -5, -area.listTop)
        area.empty:SetPoint("TOPLEFT", ALT_LIST_LEFT, -area.listTop - 5)
        area.empty:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, -area.listTop - 5)
    end
    scroll.syncing = true
    if scroll.maximumRow ~= maxOffset then
        scroll.maximumRow = maxOffset
        scroll:SetMinMaxValues(0, math.max(1, maxOffset))
        scroll:SetShown(maxOffset > 0)
    end
    scroll:SetValue(altOffset)
    scroll.syncing = nil
    local y = area.listTop
    for index, control in ipairs(area.buttons) do
        local recipient = matches[altOffset + index]
        local cardHeight = recipientHeight(recipient)
        if index > 1 and y + cardHeight > height then recipient = nil end
        local changed = control.recipient ~= recipient
        control.recipient = recipient
        if recipient then
            placeRecipientCard(control, y, cardHeight)
            y = y + cardHeight + ALT_CARD_GAP
            if changed then paintRecipientRow(control, recipient) end
            local available = not view.busy and canSendToAlt(recipient, normalMail)
            if control.deliveryAvailable ~= available then
                control.deliveryAvailable = available
                if not mailboxLauncher then enabled(control, available) end
                control.edge:SetColorTexture(available and 0.31 or 0.22, available and 0.24 or 0.20, 0.15, 0.95)
                control:SetAlpha(available and 1 or 0.72)
            end
        end
        control:SetShown(recipient ~= nil)
    end
    area.empty:SetText(query == "" and L.noEligibleDraft or L.noRecipientMatches)
    area.empty:SetShown(#matches == 0)
end

local function controlTooltip(control, detail)
    control:SetScript("OnEnter", function(self)
        if not GameTooltip then return end
        local title = self.tooltipTitle or self:GetText()
        if type(title) ~= "string" or title == "" then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(title)
        GameTooltip:AddLine(detail, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    control:SetScript("OnLeave", function(self)
        if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end)
end

local function deliveryChoice(parent, text, detail, top, ordinary)
    local control = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    control:SetHeight(24)
    control:SetText(text)
    local middle = (ALT_LIST_LEFT - ALT_LIST_RIGHT) / 2
    if ordinary then
        control:SetPoint("TOPLEFT", ALT_LIST_LEFT, top)
        control:SetPoint("TOPRIGHT", parent, "TOP", middle - 2, top)
    else
        control:SetPoint("TOPLEFT", parent, "TOP", middle + 2, top)
        control:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, top)
    end
    control.tooltipTitle = text
    control:SetScript("OnClick", function()
        if not view or view.busy or ordinary and type(Storage.SendNormal) ~= "function" then return end
        local mail = ns.Flux.Mail
        if mail and mail.SetSetting then mail.SetSetting("SendMail", "UseMailStorage", not ordinary) end
        paintRecipients()
    end)
    local active = control:CreateTexture(nil, "ARTWORK")
    active:SetPoint("BOTTOMLEFT", 9, 3)
    active:SetPoint("BOTTOMRIGHT", -9, 3)
    active:SetHeight(2)
    active:SetColorTexture(1, 0.79, 0.3, 0.95)
    control.active = active
    controlTooltip(control, detail)
    return control
end

local function activateRecipient(control, mouseButton)
    local recipient = control.recipient
    if not recipient then return end
    if recipient.current then
        if mouseButton == "RightButton" then
            local mail = ns.Flux.Mail
            if mail and mail.OpenCharacterAssignments then mail.OpenCharacterAssignments() end
        else
            deposit()
        end
    elseif mouseButton == "RightButton" then
        local mail = ns.Flux.Mail
        if mailboxLauncher and mail and mail.OpenCharacterAssignments then mail.OpenCharacterAssignments(recipient) end
    elseif view and not view.busy and canSendToAlt(recipient, usesNormalMail())
        and deposit(recipient.address) and not mailboxLauncher then
        recipientPalette:Hide()
    end
end

local function readableCopper(value)
    return not (issecretvalue and issecretvalue(value)) and type(value) == "number"
        and value >= 0 and value % 1 == 0
end

local function compactMoney(copper)
    return ns.Flux.ItemWindow.FormatCoins(copper, true) or L.unknownGold
end

local function fundingEstimate(recipient)
    local account = ns.Flux.AccountInventory
    if not (account and account.EstimateQueuedPostage) then return end
    local count = 0
    for slot = 1, ATTACHMENTS_MAX_SEND or 12 do
        if HasSendMailItem and HasSendMailItem(slot) or GetSendMailItemLink and GetSendMailItemLink(slot) then
            count = count + 1
        end
    end
    local actions = account.actions
    local orderStacks = actions and actions.GetPostageFundingStacks and recipient.providerKey
        and actions.GetPostageFundingStacks(recipient.providerKey) or 0
    local base = account.EstimateQueuedPostage(count, 0)
    local quote = base and account.EstimateQueuedPostage(count, orderStacks)
    local cost = quote and quote - base
    if not cost or cost <= 0 then return end
    return cost, readableCopper(recipient.balance) and math.max(0, cost - recipient.balance) or nil
end

updateGoldActions = function(area)
    local offers = {}
    if not view.busy then
        for _, recipient in ipairs(recipients or EMPTY) do
            if canSendToAlt(recipient, true) then
                local _, shortfall = fundingEstimate(recipient)
                if shortfall and shortfall > 0 then offers[#offers + 1] = recipient end
            end
        end
    end
    local plan = not view.busy and Storage.GetGoldRestockPlan and Storage.GetGoldRestockPlan()
    area.funding.plan, area.funding.offers = plan, offers
    local visible = plan or #offers > 0
    if area.funding:IsShown() ~= not not visible then
        area.search:ClearAllPoints()
        area.search:SetPoint("TOPLEFT", ALT_LIST_LEFT, area.searchTop)
        area.search:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT - (visible and 100 or 0), area.searchTop)
    end
    setText(area.funding, plan and L.balanceGold or L.fundPostage)
    area.funding:SetShown(not not visible)
end

local function openFunding(anchor)
    if not (view and not view.busy and StaticPopupDialogs and StaticPopup_Show) then return end
    local key = "FLUX_MAIL_POSTAGE_FUNDING"
    if not StaticPopupDialogs[key] then
        StaticPopupDialogs[key] = {text = "%s", button1 = ACCEPT or "Accept", button2 = CANCEL or "Cancel",
            timeout = 0, hideOnEscape = true,
            OnAccept = function(_, data)
                local ok, reason
                if data.plan then
                    ok, reason = Storage.StageGoldRestock(data.plan)
                else
                    local _, shortfall = fundingEstimate(data.recipient)
                    if shortfall ~= data.amount then showSendError(FC.L.mailStorageGoldPlanChanged); return end
                    ok, reason = Storage.StagePostageFunding(data.recipient.address, data.amount)
                end
                if ok then
                    toolbar.showStatus = true
                    setText(toolbar.status, L.fundingReady)
                else
                    showSendError(reason)
                end
            end,
        }
    end
    MenuUtil.CreateContextMenu(anchor, function(_, menu)
        local plan = anchor.plan
        if plan then
            menu:CreateButton(L.balanceGold, function()
                StaticPopup_Show(key, L.goldRestockPrompt:format(plan.name, compactMoney(plan.amount)), nil, {plan = plan})
            end)
        end
        for _, recipient in ipairs(anchor.offers or EMPTY) do
            local choice = recipient
            menu:CreateButton(L.fundRecipient:format(choice.displayName), function()
                local _, shortage = fundingEstimate(choice)
                if shortage and shortage > 0 then
                    StaticPopup_Show(key, L.fundingPrompt:format(choice.displayName, compactMoney(shortage)), nil,
                        {recipient = choice, amount = shortage})
                end
            end)
        end
    end)
end

local function recipientTooltip(control, target, focus)
    local recipient = control.recipient
    if not (GameTooltip and recipient) then return end
    GameTooltip:SetOwner(target, "ANCHOR_RIGHT")
    local color = recipientClassColor(recipient)
    local r, g, b = color and color.r or 1, color and color.g or 0.82, color and color.b or 0
    local assignments = recipient.assignments
    if focus then
        GameTooltip:SetText(("|T%s:16:16|t %s"):format(focus.icon, focus.label))
        GameTooltip:AddLine(recipient.displayName, r, g, b)
        if focus.help then GameTooltip:AddLine(focus.help, 1, 1, 1, true) end
    else
        GameTooltip:SetText(recipient.displayName, r, g, b)
    end
    if assignments and not focus then
        if assignments.level then GameTooltip:AddLine(("Level %d"):format(assignments.level), 0.82, 0.82, 0.82) end
        for _, badge in ipairs(assignments.skillBadges) do
            GameTooltip:AddLine(("|T%s:16:16|t %s"):format(badge.icon, badge.label), 1, 1, 1)
        end
        if #assignments.skillBadges > 0 and #assignments.roleBadges > 0 then GameTooltip:AddLine(" ") end
        for _, badge in ipairs(assignments.roleBadges) do
            GameTooltip:AddLine(("|T%s:16:16|t %s"):format(badge.icon, badge.label), 1, 0.88, 0.64)
        end
        if #assignments.categories > 0 then
            GameTooltip:AddLine(L.assignmentCategories:format(table.concat(assignments.categories, ", ")), 1, 1, 1, true)
        end
        if assignments.group then GameTooltip:AddLine(L.assignmentGroup:format(assignments.group)) end
        if assignments.priority and assignments.priority ~= 0 then
            GameTooltip:AddLine(L.assignmentPriority:format(assignments.priority))
        end
    end
    if not focus then
        local balance = recipient.current and GetMoney and GetMoney() or recipient.balance
        if recipient.current or recipient.normalEligible then GameTooltip:AddLine(compactMoney(balance), 1, 0.82, 0.35) end
        local postage, shortfall = fundingEstimate(recipient)
        if postage then GameTooltip:AddLine(L.postageEstimate:format(compactMoney(postage))) end
        if shortfall and shortfall > 0 then GameTooltip:AddLine(L.postageShortfall:format(compactMoney(shortfall)), 1, 0.7, 0.4) end
    end
    GameTooltip:AddLine(" ")
    local ordinary = usesNormalMail()
    if recipient.current then
        local relay = relayChoice()
        GameTooltip:AddLine(relay and L.selfRelayVia:format(displayRecipientName(relay)) or L.selfRelayUnavailable,
            1, 0.83, 0.38, true)
        GameTooltip:AddLine(L.selfRelayAssignments, 0.85, 0.85, 0.85, true)
    elseif view and view.busy then
        GameTooltip:AddLine(FC.L.mailStorageNativeBusy, 1, 0.65, 0.3)
    elseif canSendToAlt(recipient, ordinary) then
        GameTooltip:AddLine(ordinary and L.sendNormalHint or L.sendStorageHint, 0.85, 0.85, 0.85)
    else
        GameTooltip:AddLine(L.unavailableRecipient, 1, 0.65, 0.3, true)
    end
    if mailboxLauncher and not recipient.current then GameTooltip:AddLine(L.assignmentHelp, 0.85, 0.85, 0.85, true) end
    GameTooltip:Show()
end

local function hideRecipientTooltip(self)
    if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
end

local function roleBadge(control, width)
    local badge = CreateFrame("Button", nil, control)
    badge:SetSize(width, 19)
    badge:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    badge:SetScript("OnClick", function(_, mouseButton) activateRecipient(control, mouseButton) end)
    badge:SetScript("OnEnter", function(self) recipientTooltip(control, self, self.assignment) end)
    badge:SetScript("OnLeave", hideRecipientTooltip)
    return badge
end

local function recipientCell(parent, top)
    local control = CreateFrame("Button", nil, parent)
    control:SetHeight(ALT_STEP - 4)
    control:SetPoint("TOPLEFT", ALT_LIST_LEFT, top)
    control:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, top)
    control:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    control:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    control.edge = control:CreateTexture(nil, "BACKGROUND")
    control.edge:SetAllPoints()
    control.edge:SetColorTexture(0.31, 0.24, 0.15, 0.95)
    local fill = control:CreateTexture(nil, "BORDER")
    fill:SetPoint("TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMRIGHT", -1, 1)
    fill:SetColorTexture(0.12, 0.10, 0.078, 0.96)
    control.nameText = label(control, "GameFontHighlight", "LEFT", 9, 0)
    control.nameText:SetWordWrap(false)
    return control
end

local function recipientButton(parent, top)
    local control = recipientCell(parent, top)
    control.nameText:ClearAllPoints()
    control.nameText:SetPoint("TOPLEFT", 9, -6)
    control.nameText:SetPoint("TOPRIGHT", -55, -6)
    control.nameText:SetJustifyH("LEFT")
    control.level = label(control, "GameFontNormal", "TOPRIGHT", -9, -7)
    control.professionBadges = {}
    for index = 1, 5 do
        local badge = roleBadge(control, 19)
        badge:SetPoint("TOPLEFT", 9 + (index - 1) * 23, -25)
        badge.art = badge:CreateTexture(nil, "ARTWORK")
        badge.art:SetAllPoints()
        badge:Hide()
        control.professionBadges[index] = badge
    end
    control.roleIcons = {}
    for index = 1, ALT_ROLE_ICONS do
        local icon = roleBadge(control, 19)
        icon.art = icon:CreateTexture(nil, "ARTWORK")
        icon.art:SetAllPoints()
        icon:Hide()
        control.roleIcons[index] = icon
    end
    control.more = roleBadge(control, 20)
    control.more.text = label(control.more, "GameFontNormalSmall", "CENTER", 0, 0)
    control.more:Hide()
    control:SetScript("OnClick", activateRecipient)
    control:SetScript("OnEnter", function(self) recipientTooltip(self, self) end)
    control:SetScript("OnLeave", hideRecipientTooltip)
    return control
end

local function placeWindow(window, point, relative, relativePoint, x, y)
    local anchors = window.GetNumPoints and window:GetNumPoints()
    if not (issecretvalue and issecretvalue(anchors)) and anchors == 1 and window.GetPoint then
        local current, parent, opposite, offsetX, offsetY = window:GetPoint(1)
        if not (issecretvalue and (issecretvalue(current) or issecretvalue(parent) or issecretvalue(opposite)
            or issecretvalue(offsetX) or issecretvalue(offsetY))) and current == point and parent == relative
            and opposite == relativePoint and offsetX == x and offsetY == y then return end
    end
    window:ClearAllPoints()
    window:SetPoint(point, relative, relativePoint, x, y)
end

local function positionSendToolbar(mail)
    if mailboxSendHost and mailboxSendHost:IsVisible() then
        placeWindow(toolbar, "TOPRIGHT", mail, "TOPRIGHT", -10, -25)
        return
    end
    local tab = _G.MailFrameTab1 or _G.MailFrameTab2
    local anchor = tab or mail
    local y = tab and -4 or -28
    local bottom = anchor.GetBottom and anchor:GetBottom()
    toolbar.aboveMailbox = bottom and bottom + y < toolbar:GetHeight()
    if toolbar.aboveMailbox then
        placeWindow(toolbar, "BOTTOMLEFT", mail, "TOPLEFT", 12, 4)
    else
        placeWindow(toolbar, "TOPLEFT", anchor, "BOTTOMLEFT", tab and 0 or 12, y)
    end
end

local function positionRecipientPalette(mail)
    if mailboxSendHost and mailboxSendHost:IsVisible() then
        recipientPalette:ClearAllPoints()
        recipientPalette:SetPoint("TOPLEFT", mailboxSendHost, "TOPLEFT", 3, 19)
        recipientPalette:SetPoint("TOPRIGHT", mailboxSendHost, "TOPRIGHT", -3, 19)
        return
    end
    local bottom = toolbar.GetBottom and toolbar:GetBottom()
    local top = toolbar.GetTop and toolbar:GetTop()
    local width, height = recipientPalette:GetSize()
    local right = mail:GetRight()
    if not toolbar.aboveMailbox and (not bottom or bottom >= height + 4) then
        placeWindow(recipientPalette, "TOPLEFT", toolbar, "BOTTOMLEFT", 0, -4)
    elseif toolbar.aboveMailbox and (not top or UIParent:GetHeight() - top >= height + 4) then
        placeWindow(recipientPalette, "BOTTOMLEFT", toolbar, "TOPLEFT", 0, 4)
    elseif (mail:GetLeft() or 0) >= width + 4 then
        placeWindow(recipientPalette, "BOTTOMRIGHT", mail, "BOTTOMLEFT", -4, 0)
    elseif right and right + width + 4 <= UIParent:GetWidth() then
        placeWindow(recipientPalette, "BOTTOMLEFT", mail, "BOTTOMRIGHT", 4, 0)
    else
        placeWindow(recipientPalette, "BOTTOMLEFT", mail, "TOPLEFT", 0, 4)
    end
end

local function showRecipientList(mail)
    if not recipientPalette then return end
    positionRecipientPalette(mail)
    recipientPalette:Show()
    paintRecipients()
end

local function buildSendControls(mail)
    toolbar = CreateFrame("Frame", "FluxLogisticsMailActions", mail)
    toolbar:SetSize(mailboxLauncher and ALT_WIDTH or 228, mailboxLauncher and 22 or 39)
    if mailboxLauncher and mail.GetFrameLevel then toolbar:SetFrameLevel(mail:GetFrameLevel() + 22) end
    toolbar.status = label(toolbar, "GameFontHighlightSmall", "BOTTOMLEFT", 1, 1, mailboxLauncher and ALT_WIDTH or 310)
    toolbar.status:SetWordWrap(false)

    local title = L.sendToAlt or "Send to Alt"
    local palette
    if mailboxLauncher then
        palette = CreateFrame("Frame", "FluxLogisticsStorageRecipients", mail)
        palette:SetSize(ALT_WIDTH, ALT_LIST_HEIGHT)
    else
        palette = ns.Flux.ItemWindow.Window("FluxLogisticsStorageRecipients", title, mail)
        palette:SetSize(288, ALT_LIST_HEIGHT + 72)
        palette:SetFrameStrata("DIALOG")
        palette:SetClampedToScreen(true)
    end
    palette:EnableMouse(true)
    palette:HookScript("OnHide", function()
        recipients, altOffset = nil, nil
        if palette.search then palette.search:ClearFocus() end
    end)
    if mailboxLauncher then
        toolbar.status:ClearAllPoints()
        toolbar.status:SetPoint("TOPLEFT", palette, "BOTTOMLEFT", 1, -6)
    else
        toolbar.toggle = button(toolbar, title, 88, function()
            if palette:IsShown() then
                palette:Hide()
            elseif view and not view.busy and openSendTab() then
                showRecipientList(mail)
            end
        end)
        toolbar.toggle:SetPoint("TOPLEFT")
    end

    palette.list = CreateFrame("Frame", nil, palette)
    local actionOffset = mailboxLauncher and 0 or 24
    local firstRow = mailboxLauncher and MAILBOX_HEADER or DELIVERY_HEADER + actionOffset
    palette.firstRow, palette.listTop = firstRow, firstRow
    palette.list:SetPoint("TOPLEFT", mailboxLauncher and 0 or 14, mailboxLauncher and 0 or -34)
    palette.list:SetPoint("TOPRIGHT", mailboxLauncher and 0 or -14, mailboxLauncher and 0 or -34)
    palette.list:SetHeight(palette.listTop + ALT_ROWS * ALT_STEP)
    local listBack = palette.list:CreateTexture(nil, "BACKGROUND")
    listBack:SetAllPoints()
    listBack:SetColorTexture(0.045, 0.036, 0.025, 0.9)
    local heading = label(palette.list, "GameFontNormal", mailboxLauncher and "TOP" or "TOPLEFT",
        mailboxLauncher and 0 or ALT_LIST_LEFT, mailboxLauncher and 0 or -8)
    heading:SetText(L.recipients)
    palette.heading = heading
    if mailboxLauncher then
        local assign = recipientButton(palette.list, -firstRow)
        palette.assignCurrent = assign
    else
        palette.self = button(palette.list, L.depositSelf, ALT_WIDTH - 16, function() deposit() end)
        palette.self:SetPoint("TOPLEFT", 8, -29)
        controlTooltip(palette.self, L.depositHelp)
    end
    local deliveryHost = mailboxLauncher and toolbar or palette.list
    local deliveryTop = mailboxLauncher and -4 or -24 - actionOffset
    palette.normalMail = deliveryChoice(deliveryHost, L.normalMail or "Normal Mail", L.normalDeliveryHelp, deliveryTop, true)
    palette.storageMail = deliveryChoice(deliveryHost, L.title, L.storageDeliveryHelp, deliveryTop, false)
    local search = CreateFrame("EditBox", nil, palette.list, "SearchBoxTemplate")
    local searchTop = mailboxLauncher and -15 or -50 - actionOffset
    search:SetPoint("TOPLEFT", ALT_LIST_LEFT, searchTop)
    local funding = mailboxLauncher and Storage.StagePostageFunding and MenuUtil and MenuUtil.CreateContextMenu
    search:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, searchTop)
    palette.searchTop = searchTop
    if funding then
        palette.funding = button(palette.list, L.fundPostage, 96, openFunding)
        palette.funding:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, searchTop + 1)
        palette.funding:Hide()
    end
    search:SetHeight(20)
    search:SetAutoFocus(false)
    search:SetMaxLetters(80)
    if search.SetInstructions then search:SetInstructions(L.searchRecipients)
    elseif search.Instructions and search.Instructions.SetText then search.Instructions:SetText(L.searchRecipients) end
    search:HookScript("OnTextChanged", function()
        altOffset = 0
        paintRecipients()
    end)
    search:SetScript("OnEscapePressed", search.ClearFocus)
    search:SetScript("OnEnterPressed", search.ClearFocus)
    palette.search = search
    palette.buttons = {}
    local function scrollToAlt(offset)
        if not palette.matches then return end
        local nextOffset = math.min(palette.scroll.maximumRow or 0, math.max(0, math.floor(offset + 0.5)))
        if altOffset == nextOffset then return end
        altOffset = nextOffset
        paintRecipients()
    end
    local function scrollAlts(_, delta)
        scrollToAlt((altOffset or 0) - delta)
    end
    palette.list:EnableMouseWheel(true)
    palette.list:SetScript("OnMouseWheel", scrollAlts)
    palette.scroll = makeScrollBar(palette.list, -palette.listTop, 0, scrollToAlt, scrollAlts)
    for index = 1, ALT_ROWS do
        local control = recipientButton(palette.list, -palette.listTop - (index - 1) * ALT_STEP)
        control:EnableMouseWheel(true)
        control:SetScript("OnMouseWheel", scrollAlts)
        control:Hide()
        palette.buttons[index] = control
    end
    palette.empty = label(palette.list, "GameFontHighlightSmall", "TOPLEFT", ALT_LIST_LEFT, -palette.listTop - 5)
    palette.empty:SetPoint("TOPRIGHT", -ALT_LIST_RIGHT, -palette.listTop - 5)
    palette.empty:SetWordWrap(true)
    palette.empty:SetText(L.noEligibleDraft)
    palette:Hide()
    toolbar:Hide()
    recipientPalette = palette
    if UISpecialFrames and not mailboxLauncher then UISpecialFrames[#UISpecialFrames + 1] = palette:GetName() end
end

local function updateSendControls()
    if not recipientPalette then return end
    if mailboxLauncher then
        if not (mailboxSendHost and mailboxSendHost:IsVisible()) then
            toolbar:Hide()
            recipientPalette:Hide()
            return
        end
        if toolbar:GetParent() ~= mailboxSendHost then
            toolbar:SetParent(mailboxSendHost)
            recipientPalette:SetParent(mailboxSendHost)
            toolbarPlacementDirty = true
        end
        recipientPalette:Show()
    end
    toolbar:Show()
    if toolbarPlacementDirty then
        toolbarPlacementDirty = false
        positionSendToolbar(hookedMail)
        if recipientPalette:IsShown() then positionRecipientPalette(hookedMail) end
    end
    local ready = not view.busy and nativeSendAvailable()
    if toolbar.toggle then enabled(toolbar.toggle, ready or recipientPalette:IsShown()) end
    setText(toolbar.status, (toolbar.showStatus or view.waiting) and (view.status or "") or "")
    paintRecipients()
end

local function setupResize()
    local db = FC.state.db and FC.state.db.mailStorage
    if type(db) ~= "table" then db = nil end
    local saved = db and db.layout
    local width = type(saved) == "table" and tonumber(saved.width)
    local height = type(saved) == "table" and tonumber(saved.height)
    window.fixedSize = width and height and true or nil
    window:SetResizable(true)
    setSizeBounds()
    window:SetSize(math.min(MAX_WIDTH, math.max(MIN_WIDTH, window.fixedSize and width or WIDTH)),
        math.min(MAX_HEIGHT, math.max(MIN_HEIGHT, window.fixedSize and height or MIN_HEIGHT)))
    local grip = CreateFrame("Button", nil, window)
    grip:SetSize(16, 16)
    grip:SetPoint("BOTTOMRIGHT", -4, 4)
    grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight", "ADD")
    grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    local function stopSizing()
        local started = window.sizing
        if not started then return end
        window:StopMovingOrSizing()
        window.sizing = nil
        if window.SetUserPlaced then window:SetUserPlaced(false) end
        local newWidth, newHeight = window:GetSize()
        if newWidth ~= started.width or newHeight ~= started.height then
            window.fixedSize = true
            if db then db.layout = {width = newWidth, height = newHeight} end
        end
        placementDirty = true
    end
    grip:SetScript("OnMouseDown", function(_, mouseButton)
        if mouseButton ~= "LeftButton" then return end
        local startWidth, startHeight = window:GetSize()
        window.sizing = {width = startWidth, height = startHeight}
        window:StartSizing("BOTTOMRIGHT")
    end)
    grip:SetScript("OnMouseUp", function(_, mouseButton)
        if mouseButton ~= "LeftButton" then return end
        stopSizing()
        deferRefresh()
    end)
    window:HookScript("OnHide", stopSizing)
end

local function build(parent)
    panel = CreateFrame("Frame", "FluxLogisticsMailStorage", parent)
    panel:SetAllPoints(parent)
    panel:HookScript("OnSizeChanged", function()
        if not panel.layingOut and filtered and fitGrid(false) then
            renderGrid()
            if panel:IsShown() then updateTime(true) end
        end
    end)
    panel:EnableMouse(true)
    panel:EnableMouseWheel(true)
    panel:SetScript("OnMouseWheel", mouseWheel)
    panel:SetScript("OnHide", function()
        cancelTimer()
        if not automaticHide and not panel.embedded then
            if explicitlyOpened or Storage.IsOpen() then dismissed = true end
            explicitlyOpened = nil
        end
        hideExpiryTooltip()
        panel.search:ClearFocus()
    end)

    panel.search = CreateFrame("EditBox", nil, panel, "SearchBoxTemplate")
    panel.search:SetHeight(22)
    panel.search:SetAutoFocus(false)
    panel.search:SetMaxLetters(80)
    panel.search:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    panel.search:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    panel.search:HookScript("OnTextChanged", function(self)
        local text = self:GetText():match("^%s*(.-)%s*$"):lower()
        if text == query then return end
        query, scrollRow = text, 0
        if stacks and panel:IsShown() then
            filterGrid()
            updateTime(true)
        end
    end)
    local dropdown = ns.FluxBlizzardDropdown.Create(panel, "FluxUIStorageCharacter", 170, { stretch = true })
    dropdown:SetWidth(170)
    dropdown:FluxSetText(L.storageOwner)
    dropdown:FluxSetMenu(function()
        local entries = {}
        if Storage.IsOpen() then
            entries[#entries + 1] = { text = L.myMailStorage, func = function()
                selectedOwner, dismissed = nil, nil
                refresh()
            end }
        end
        for _, owner in ipairs(Storage.GetStoredOwners()) do
            local key = owner.key
            entries[#entries + 1] = { text = owner.name, func = function()
                selectedOwner, dismissed = key, nil
                refresh()
            end }
        end
        local account = ns.Flux.AccountInventory
        if account and account.ListCategories and account.ClassifyItem then
            local categories = account.ListCategories()
            if #categories > 0 or selectedCategory ~= nil then
                local children = {}
                local function addCategory(id, name)
                    children[#children + 1] = { text = name, checked = function() return selectedCategory == id end,
                        func = function()
                            selectedCategory, selectedCategoryName = id, id ~= nil and name or nil
                            scrollRow = 0
                            if stacks then
                                filterGrid()
                                renderStatus()
                                updateTime(true)
                            end
                        end }
                end
                addCategory(nil, L.allItemCategories)
                addCategory(false, L.uncategorized)
                for _, category in ipairs(categories) do addCategory(category.id, category.name) end
                entries[#entries + 1] = { divider = true }
                entries[#entries + 1] = { text = L.itemCategory, submenuId = "storage-category", submenu = children }
            end
        end
        return entries
    end)
    panel.owner = dropdown
    local options = ns.FluxBlizzardDropdown.Create(panel, "FluxUIStorageOptions", 80, { stretch = true })
    options:SetWidth(80)
    if options._fluxModern == false and UIDropDownMenu_SetWidth then UIDropDownMenu_SetWidth(options, 48) end
    options:FluxSetText(L.options)
    options:FluxSetMenu(function()
        local entries = {}
        local function addSort(key, text)
            entries[#entries + 1] = { text = text, checked = function() return (sortMode or "expiration") == key end,
                func = function()
                    sortMode, scrollRow = key, 0
                    if stacks then
                        sortStacks()
                        filterGrid()
                        updateTime(true)
                    end
                end }
        end
        local function addFilter(key, text)
            entries[#entries + 1] = { text = text, checked = function() return mode == key end,
                func = function()
                    mode = mode ~= key and key or nil
                    sourceEntries, scrollRow = nil, 0
                    refresh()
                end }
        end
        addSort("expiration", L.sortExpiration)
        addSort("quantity", L.sortQuantity)
        entries[#entries + 1] = { divider = true }
        addFilter("parcels", L.groupByParcel)
        addFilter("expiring", L.expiringOnly)
        local mail = panel.embedded and ns.Flux.Mail
        if mail and mail.OpenCharacterAssignments and mail.OpenMailboxTransfers then
            entries[#entries + 1] = { divider = true }
            entries[#entries + 1] = { text = L.characterAssignments, func = function() mail.OpenCharacterAssignments() end }
            entries[#entries + 1] = { text = L.transfers, func = mail.OpenMailboxTransfers }
        end
        return entries
    end)
    panel.options = options

    panel.empty = label(panel, "GameFontHighlightSmall", "TOPLEFT", 17, -GRID_TOP)
    panel.empty:SetPoint("TOPRIGHT", -17, -GRID_TOP)
    panel.status = label(panel, "GameFontHighlightSmall", "BOTTOMLEFT", 15, 12)
    panel.status:SetPoint("BOTTOMRIGHT", -24, 12)
    panel.status:SetWordWrap(false)
    panel.viewport = CreateFrame("ScrollFrame", nil, panel)
    if panel.viewport.SetClipsChildren then panel.viewport:SetClipsChildren(true) end
    panel.viewport:EnableMouseWheel(true)
    panel.viewport:SetScript("OnMouseWheel", mouseWheel)
    panel.content = CreateFrame("Frame", nil, panel.viewport)
    panel.content:SetSize(1, 1)
    panel.viewport:SetScrollChild(panel.content)
    panel.tiles = {}
    panel.scroll = makeScrollBar(panel, -viewportTop(), GRID_BOTTOM, scrollTo, mouseWheel)
    panel:Hide()
end

local function standalone(parent)
    if not window then
        window = ns.Flux.ItemWindow.Window("FluxLogisticsMailStorageWindow", L.title, parent)
        window:SetFrameStrata("DIALOG")
        window:SetClampedToScreen(true)
        window:HookScript("OnHide", function()
            if not automaticHide and panel and panel:GetParent() == window then panel:Hide() end
        end)
        setupResize()
        if UISpecialFrames then UISpecialFrames[#UISpecialFrames + 1] = window:GetName() end
    end
    if window:GetParent() ~= parent then window:SetParent(parent); placementDirty = true end
    return window
end

local function installControls(mail)
    hookedMail = mail
    mail:HookScript("OnHide", closeVisit)
    buildSendControls(mail)
    local send = _G.SendMailFrame
    if send then
        local function tabChanged()
            recipients = nil
            deferRefresh()
        end
        send:HookScript("OnShow", tabChanged)
        send:HookScript("OnHide", tabChanged)
    end
    if _G.OpenMailFrame then
        _G.OpenMailFrame:HookScript("OnShow", deferRefresh)
        _G.OpenMailFrame:HookScript("OnHide", deferRefresh)
    end
end

local function place(mail)
    local letter = _G.OpenMailFrame
    local viewingLetter = letter and letter:IsVisible()
    local anchor = viewingLetter and letter or mail
    local gap = 0
    local right, width = anchor:GetRight(), window:GetWidth()
    if right and right + width + gap <= UIParent:GetWidth() then
        placeWindow(window, "TOPLEFT", anchor, "TOPRIGHT", gap, 0)
    elseif (mail:GetLeft() or 0) >= width + gap then
        placeWindow(window, "TOPRIGHT", mail, "TOPLEFT", -gap, 0)
    elseif viewingLetter then
        window:ClearAllPoints()
        return false
    else
        placeWindow(window, "TOPLEFT", mail, "TOPRIGHT", gap, 0)
    end
    return true
end

local function hideGrid()
    automaticHide = true
    if panel and panel:IsShown() then panel:Hide() end
    if window and window:IsShown() then window:Hide() end
    automaticHide = false
end

local function releaseStacks()
    if sourceEntries then
        for index = 1, visibleSlots do panel.tiles[index].stack = nil end
    end
    visibleSlots = 0
    sourceEntries, stacks, filtered, scrollRow = nil, nil, nil, 0
    classifiedItemIDs = nil
end

closeVisit = function()
    if not view then return end
    hideGrid()
    releaseStacks()
    if panel and query ~= "" then panel.search:SetText("") end
    if toolbar and recipientPalette then
        toolbar.showStatus = nil
        recipientPalette:Hide()
        recipientPalette.search:SetText("")
        toolbar:Hide()
    end
    view, dismissed, obscured = nil, nil, nil
    recipients, altOffset = nil, nil
    placementDirty, toolbarPlacementDirty = true, true
end

local function groupStacks(entries)
    local groups, byRank = {}, {}
    for _, entry in ipairs(entries) do
        for _, item in ipairs(entry.items) do
            local rank, matches = item.rank or false
            if type(item.identity) == "string" and item.identity ~= "" and type(item.count) == "number" and item.count > 0 then
                local grouping = mode == "parcels" and entry.id .. ":" .. tostring(rank) or rank
                matches = byRank[grouping]
                if not matches then
                    matches = {}
                    byRank[grouping] = matches
                end
            end
            local group = matches and matches[item.identity]
            if group then
                if not group.members then group.members = {{entry = group.entry, item = group.item}} end
                group.members[#group.members + 1] = {entry = entry, item = item}
                group.count = group.count + item.count
                group.quality = group.quality or item.quality
                group.hasReturned = group.hasReturned or entry.returned
            else
                group = {entry = entry, item = item, count = item.count, quality = item.quality, hasReturned = entry.returned}
                groups[#groups + 1] = group
                if matches then matches[item.identity] = group end
            end
        end
    end
    for _, group in ipairs(groups) do
        if group.members then
            table.sort(group.members, earlierStack)
            local first = group.members[1]
            group.entry, group.item = first.entry, first.item
        end
        group.sortName = itemName(group.item):lower()
    end
    return groups
end

sortStacks = function()
    table.sort(stacks, function(a, b)
        if sortMode == "quantity" and a.count ~= b.count then return a.count > b.count end
        local aExpiry = a.entry.expiresAt or math.huge
        local bExpiry = b.entry.expiresAt or math.huge
        if aExpiry ~= bExpiry then return aExpiry < bExpiry end
        if a.sortName ~= b.sortName then return a.sortName < b.sortName end
        if a.entry.id ~= b.entry.id then return a.entry.id < b.entry.id end
        return a.item.slot < b.item.slot
    end)
end

local function updateStacks()
    local source = view.entries or EMPTY
    local changed = sourceEntries ~= source
    if changed then
        sourceEntries = source
        classifiedItemIDs = nil
        stacks = groupStacks(source)
        sortStacks()
    end
    if not changed and (selectedCategory == nil or classifiedItemIDs) then return false end
    filterGrid()
    return true
end

refresh = function()
    if building then return end
    if not Storage.IsOpen() and not explicitlyOpened then
        closeVisit()
        return
    end

    local mail = _G.MailFrame
    local live = Storage.IsOpen() and mail and mail:IsVisible()
    if not live and not explicitlyOpened then return end
    if live and not hookedMail then
        building = true
        installControls(mail)
        building = nil
    end
    local liveView = live and Storage.View()
    if liveView then
        view = liveView
        updateSendControls()
    end
    local embedded = live and mailboxHost and mailboxHost:IsVisible()
    if live and mailboxLauncher and not embedded then
        hideGrid()
        releaseStacks()
        return
    end
    local remembered = selectedOwner and Storage.GetRememberedView(selectedOwner)
    if remembered and #remembered.entries == 0 then
        selectedOwner, remembered = nil, nil
    end
    if not liveView and not remembered then
        local owners = Storage.GetStoredOwners()
        selectedOwner = owners[1] and owners[1].key
        remembered = Storage.GetRememberedView(selectedOwner)
    end
    view = remembered or liveView
    if #view.entries == 0 and not explicitlyOpened and not embedded then
        hideGrid()
        releaseStacks()
        return
    end
    if dismissed and not embedded then
        hideGrid()
        return
    end

    local parent = embedded and mailboxHost or standalone(live and mail or UIParent)
    if not panel then
        building = true
        build(parent)
        building = nil
    end
    local changedHost = panel:GetParent() ~= parent
    if changedHost then
        hideGrid()
        panel:SetParent(parent)
        panel:ClearAllPoints()
        panel:SetAllPoints(parent)
        placementDirty = true
    end
    local layoutChanged = changedHost or panel.embedded ~= (embedded == true)
    panel.embedded = embedded == true
    if layoutChanged then positionFilters() end
    local showing = panel:IsShown()
    local title = view.offline and view.owner and L.storedOffline:format(view.owner) or L.title
    panel.owner:FluxSetText(view.owner or L.myMailStorage)
    if not embedded then
        ns.Flux.ItemWindow.SetWindowTitle(window, title)
        if not live then
            window:ClearAllPoints()
            window:SetPoint("CENTER")
            obscured = nil
        elseif not window.sizing and (placementDirty or not showing and not obscured) then
            placementDirty = false
            obscured = not place(mail)
            if obscured then hideGrid() end
        end
        if obscured then return end
        window:Show()
    end

    local gridChanged = updateStacks()
    if not showing then
        panel:Show()
        if not gridChanged then
            if layoutChanged then fitGrid(false) end
            renderGrid()
        end
    end
    renderStatus()
    if gridChanged or not showing then updateTime(true) end
end

FC:On("MAIL_STORAGE_CHANGED", function() refresh() end)

local function invalidateCategories()
    classifiedItemIDs = nil
    if selectedCategory ~= nil and panel and panel:IsShown() then deferRefresh() end
end

local account = ns.Flux.AccountInventory
if account and account.RegisterCategoryMetadataListener then
    account.RegisterCategoryMetadataListener("mail-storage", invalidateCategories)
end

function Storage.RegisterMailboxPage(launcher)
    mailboxLauncher = launcher
end

function Storage.ShowMailboxPage(host)
    mailboxHost = host
    explicitlyOpened, dismissed = nil, nil
    refresh()
end

function Storage.ShowMailboxSend(host, refreshRecipients)
    if host and not host.fluxRecipientLayoutWatched then
        host.fluxRecipientLayoutWatched = true
        host:HookScript("OnSizeChanged", function(self)
            if mailboxSendHost == self and self:IsVisible() then paintRecipients() end
        end)
    end
    if not refreshRecipients and mailboxSendHost == host and toolbar and toolbar:IsVisible()
        and recipientPalette and recipientPalette:IsVisible() then return end
    mailboxSendHost = host
    recipients = nil
    refresh()
end

function Storage.Open()
    if Storage.IsOpen() and mailboxLauncher then
        selectedOwner = nil
        return mailboxLauncher()
    end
    explicitlyOpened, dismissed, selectedOwner = true, nil, nil
    refresh()
    return panel and panel:IsShown() or false
end

function Storage.Close()
    explicitlyOpened, dismissed = nil, true
    hideGrid()
end

SLASH_FLUXMAILSTORAGE1 = "/fluxstorage"
SlashCmdList.FLUXMAILSTORAGE = Storage.Open

local events = CreateFrame("Frame")
events:RegisterEvent("MAIL_SHOW")
events:RegisterEvent("MAIL_CLOSED")
events:RegisterEvent("MAIL_SEND_INFO_UPDATE")
events:RegisterEvent("UI_SCALE_CHANGED")
events:RegisterEvent("DISPLAY_SIZE_CHANGED")
events:RegisterEvent("GET_ITEM_INFO_RECEIVED")
events:SetScript("OnEvent", function(_, event, itemID, success)
    if event == "MAIL_SHOW" then
        explicitlyOpened, selectedOwner = nil, nil
        deferRefresh()
    elseif event == "MAIL_CLOSED" then
        explicitlyOpened, selectedOwner = nil, nil
        closeVisit()
    elseif event == "GET_ITEM_INFO_RECEIVED" then
        if classifiedItemIDs and not (issecretvalue and (issecretvalue(itemID) or issecretvalue(success)))
            and success ~= false and classifiedItemIDs[itemID] then
            invalidateCategories()
        end
    elseif event == "MAIL_SEND_INFO_UPDATE" then
        recipients = nil
        if mailboxSendHost and mailboxSendHost:IsVisible() or recipientPalette and recipientPalette:IsShown() then refresh() end
    else
        placementDirty, toolbarPlacementDirty = true, true
        refresh()
    end
end)
