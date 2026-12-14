-- Exercise the pending-gold ledger with native events and an account save that survives logins.
local checks = 0
local function expect(actual, expected, message)
    checks = checks + 1
    assert(actual == expected, message .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

local function copy(value)
    if type(value) ~= "table" then return value end
    local result = {}
    for key, child in pairs(value) do result[key] = copy(child) end
    return result
end

local secret = {}
local day = 86400
local function boot(name, clock, account, legacy, provider, companion, auctionator)
    local env = setmetatable({}, { __index = _G })
    env._G = env
    local h = { now = clock, inbox = {}, owned = {}, mailbox = false, headerReads = 0, mailChanges = 0,
        ownedSnapshots = 0, indexedOwnedReads = 0 }
    env.pairs = function(rows)
        if rows ~= h.countedSales then return pairs(rows) end
        h.salesPasses = h.salesPasses + 1
        return function(state, key)
            local nextKey, row = next(state, key)
            if nextKey ~= nil then h.salesVisits = h.salesVisits + 1 end
            return nextKey, row
        end, rows, nil
    end
    local events, frames, timers = {}, {}, {}
    env.FluxUIGoldLedger = copy(account and account.gold)
    env.FluxUIInventoryDB = copy(account and account.inventory)
    env.FluxLogisticsAuctionSalesDB = copy(companion)
    if auctionator then
        env.Auctionator = setmetatable({}, { __index = function() error("native ledger must not read Auctionator") end })
    end
    env.C_AddOns = { IsAddOnLoaded = function(addon)
        return addon == "FluxLogistics" and companion ~= nil or addon == "Syndicator" and provider ~= nil
            or addon == "Auctionator" and auctionator == true
    end }
    env.GetRealmName = function() return "A Realm" end
    env.GetNormalizedRealmName = function() return "ARealm" end
    env.UnitName = function() return name end
    env.UnitClass = function() return "Mage", "MAGE" end
    env.UnitRace = function() return "Human", "Human" end
    env.UnitSex = function() return 2 end
    env.UnitFactionGroup = function() return "Alliance" end
    env.GetMoney = function() return h.wallet or 0 end
    env.GetSendMailMoney = function() return h.attachedGold or 0 end
    env.GetSendMailPrice = function() return 30 end
    env.GetSendMailCOD = function() return h.cod or 0 end
    env.TakeInboxMoney = function() end
    env.AutoLootMailItem = function() end
    h.mailHooks = {}
    env.hooksecurefunc = function(method, callback) h.mailHooks[method] = callback end
    env.GetTime = function() return h.now - clock end
    env.GetServerTime = function() return math.floor(h.now) end
    env.time = env.GetServerTime
    env.GetGameTime = function()
        local minutes = math.floor(h.now / 60) % 1440
        return math.floor(minutes / 60), minutes % 60
    end
    env.InCombatLockdown = function() return false end
    env.issecretvalue = function(value) return value == secret end
    env.ERR_AUCTION_SOLD_S = "Sold %s."
    env.Enum = { AuctionHouseNotification = { AuctionSold = 4 }, AuctionStatus = { Active = 0, Sold = 1 },
        PlayerInteractionType = { MailInfo = 1, Auctioneer = 2 } }
    if legacy then
        env.GetNumAuctionItems = function() return #h.owned, #h.owned end
        env.GetAuctionItemInfo = function(_, index)
            local row = h.owned[index]
            if not row then return end
            return row.name, nil, row.quantity, nil, nil, nil, nil, row.minBid, nil,
                row.buyoutAmount, row.bidAmount, nil, nil, nil, nil, row.status
        end
        env.GetAuctionItemTimeLeft = function(_, index) return h.owned[index].timeLeftSeconds end
    else
        env.C_AuctionHouse = {
            GetOwnedAuctions = function()
                h.ownedSnapshots = h.ownedSnapshots + 1
                if not h.indexedOnly then return copy(h.owned) end
            end,
            GetNumOwnedAuctions = function() return #h.owned end,
            GetOwnedAuctionInfo = function(index)
                h.indexedOwnedReads = h.indexedOwnedReads + 1
                return h.owned[index]
            end,
            QueryOwnedAuctions = function() error("pending gold must use existing native results") end,
            HasFullOwnedAuctionResults = function() return h.fullOwnedResults ~= false end,
        }
    end
    env.GetInboxNumItems = function() return #h.inbox, h.total or #h.inbox end
    env.GetInboxHeaderInfo = function(index)
        h.headerReads = h.headerReads + 1
        local row = h.inbox[index]
        if not row then return end
        return nil, row.invoice and 62 or 0, row.sender or "Sender", row.subject or "Subject",
            not row.noAmounts and (row.money or 0) or nil, not row.noAmounts and (row.cod or 0) or nil, row.days or 30
    end
    env.GetInboxInvoiceInfo = function(index)
        local row = h.inbox[index]
        if not row or not row.invoice then return end
        local minutes = math.floor((row.due or h.now) / 60) % 1440
        return row.invoice, row.name, "Buyer", row.bid, 0, row.deposit, row.cut,
            1, math.floor(minutes / 60), minutes % 60, row.quantity or 1
    end
    env.GetInboxItem = function() error("money tracking should use headers and invoices") end
    env.InboxFrame = { IsShown = function() return h.mailbox end, IsVisible = function() return h.mailbox end }
    env.MailFrame = env.InboxFrame
    env.CreateFrame = function()
        local frame = { events = {}, scripts = {} }
        function frame:RegisterEvent(event) self.events[event] = true end
        function frame:UnregisterEvent(event) self.events[event] = nil end
        function frame:SetScript(script, handler) self.scripts[script] = handler end
        function frame:GetScript(script) return self.scripts[script] end
        function frame:IsEventRegistered(event) return self.events[event] end
        frames[#frames + 1] = frame
        return frame
    end
    local function newTimer(delay, fn)
        local timer = { due = h.now + delay, fn = fn }
        function timer:Cancel() self.cancelled = true end
        timers[#timers + 1] = timer
        return timer
    end
    env.C_Timer = { After = newTimer, NewTimer = newTimer }
    local inv = { Register = function() end, Notify = function(tokens)
        if tokens.pendingGold then h.mailChanges = h.mailChanges + 1 end
    end,
        IsMailboxOpen = function() return h.mailbox end }
    local flux = { Inventory = inv, Timer = env.C_Timer, Cap = { hasAuctionHouse = true,
        hasLegacyAuctionHouse = legacy, hasModernAuctionHouse = not legacy }, Events = {} }
    function flux.Events.Register(event, fn)
        events[event] = events[event] or {}
        events[event][#events[event] + 1] = fn
        return true
    end
    function flux.Events.Unregister(event, fn)
        for index, handler in ipairs(events[event] or {}) do
            if handler == fn then table.remove(events[event], index); return true end
        end
    end
    flux.AccountInventory = {
        GetCurrentCharacterID = function() return "fixture:" .. name end,
        GetObservedCharacterID = function(key) return "fixture:" .. key:match("^[^-]+") end,
        ResolveGoldMailRecipient = function(address)
            if address == "Receiver-ARealm" and name == "Sender" then return {id = "fixture:Receiver"} end
        end,
    }
    local ns = { Flux = flux }
    for _, file in ipairs({ "Inventory/Store.lua", "Inventory/Ledger.lua", "Inventory/PendingGold.lua" }) do
        local chunk = assert(loadfile(file, "t", env))
        if setfenv then setfenv(chunk, env) end
        chunk("_FluxUI", ns)
    end
    local store = inv.Store
    store.EnsureCurrentCharacter()
    if provider then
        env.Syndicator = { API = { GetCharacter = function(key) return provider[key] end,
            GetCurrentCharacter = function() return name .. "-ARealm" end,
            GetAllCharacters = function()
                local names = {}
                for key in pairs(provider) do names[#names + 1] = key end
                return names
            end } }
        store.SetUsesSyndicator(true)
    end
    function h:event(event, ...)
        if event == "MAIL_SHOW" then self.mailbox = true end
        if event == "MAIL_CLOSED" then self.mailbox = false end
        for _, fn in ipairs(events[event] or {}) do fn(event, ...) end
        for _, frame in ipairs(frames) do
            if frame.events[event] and frame.scripts.OnEvent then frame.scripts.OnEvent(frame, event, ...) end
        end
    end
    function h:advance(seconds)
        local untilTime = self.now + seconds
        while self.now < untilTime do
            self.now = math.min(self.now + 0.05, untilTime)
            local readsBefore = self.headerReads
            local scheduled = timers
            timers = {}
            for _, timer in ipairs(scheduled) do
                if not timer.cancelled then
                    if timer.due <= self.now then timer.fn(timer) else timers[#timers + 1] = timer end
                end
            end
            for _, frame in ipairs(frames) do
                if frame.scripts.OnUpdate then frame.scripts.OnUpdate(frame, 0.05) end
            end
            self.maxHeaderReads = math.max(self.maxHeaderReads or 0, self.headerReads - readsBefore)
        end
    end
    function h:activeWork()
        local count = 0
        for _, timer in ipairs(timers) do
            if not timer.cancelled then count = count + 1 end
        end
        for _, frame in ipairs(frames) do
            if frame.scripts.OnUpdate then count = count + 1 end
        end
        return count
    end
    function h:inboxUpdate(rows, total)
        self.inbox, self.total = rows, total
        self:event("MAIL_INBOX_UPDATE")
        self:advance(1)
    end
    function h:saved()
        return { gold = env.FluxUIGoldLedger, inventory = env.FluxUIInventoryDB }
    end
    function h:trackSales()
        local id = inv.Ledger.GetCharacterIdentity(name .. "-ARealm")
        self.countedSales = env.FluxUIGoldLedger.pendingMoney[id].sales
        self.salesPasses, self.salesVisits = 0, 0
        return self.countedSales
    end
    function h:checkMoney(character, mail, incoming, description)
        local id = inv.Ledger.GetCharacterIdentity(character .. "-ARealm")
        local actualMail, actualIncoming = inv.GetCharacterPendingMoney(id)
        expect(actualMail or 0, mail, description .. " (in mail)")
        expect(actualIncoming or 0, incoming, description .. " (incoming)")
    end
    h.inv, h.pending, h.flux = inv, inv.PendingGold, flux
    h.pending.Start()
    return h
end

local midnight = 2 * day
local seller = boot("Seller", midnight - 1810)
expect(seller:activeWork(), 0, "login with no tooltip or mailbox schedules no background work")
seller:event("MAIL_SHOW")
seller:inboxUpdate({ { money = 25000 }, { cod = 20000 }, { money = 7, days = 0 } })
seller:checkMoney("Seller", 25000, 0, "physical copper excludes COD and expired mail")
seller:inboxUpdate({ { money = 80000 }, { money = secret } })
seller:checkMoney("Seller", 25000, 0, "unreadable inbox snapshot cannot overwrite cached data")
seller:inboxUpdate({}, 55)
seller:checkMoney("Seller", 25000, 0, "partial inbox cannot clear known physical copper")

local invoiceA = { invoice = "seller_temp_invoice", name = "Linen Cloth", bid = 100000,
    deposit = 500, cut = 5000, due = midnight + 1800 }
local invoiceB = { invoice = "seller_temp_invoice", name = "Linen Cloth", bid = 120000,
    deposit = 750, cut = 6000, due = midnight + 2100 }
local function lot(id, gross)
    return { auctionID = id, status = 0, quantity = 1, minBid = gross, buyoutAmount = gross,
        itemLink = "|Hitem:2589|h[Linen Cloth]|h", itemKey = { itemID = 2589 }, timeLeftSeconds = 7200 }
end
seller:advance(7)
seller.pending.CaptureOwned(lot(101, 100000))
seller:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 101)
seller:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 101)
seller:checkMoney("Seller", 25000, 95000, "duplicate modern notice preserves the first single-item estimate")
seller:advance(300)
seller.pending.CaptureOwned(lot(102, 120000))
seller:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 102)
seller:checkMoney("Seller", 25000, 209000, "five minutes later the second notice gets its own expected payout")
seller:inboxUpdate({ { money = 25000 }, invoiceA, invoiceB })
seller:checkMoney("Seller", 25000, 210250, "two exact pending invoices include the cut and refunded deposits")
seller:inboxUpdate({ invoiceB, { money = 25000 }, invoiceA })
seller:checkMoney("Seller", 25000, 210250, "inbox row order and repeated events preserve a single payout per invoice")
seller:event("MAIL_CLOSED")
expect(seller:activeWork(), 0, "observing sale deadlines with the tooltip closed leaves no timer or update script armed")

local provider = { ["Seller-ARealm"] = { money = 31, details = { character = "Seller", realmNormalized = "ARealm" } } }
local alt = boot("Alt", midnight + 1820, seller:saved(), false, provider)
alt:checkMoney("Seller", 120500, 114750, "first payout becomes mail while the second stays incoming after relog")
alt:checkMoney("Alt", 0, 0, "another character has its own pending state")
alt:checkMoney("Seller", 120500, 114750, "live Syndicator identity can read supplemental money")
expect(provider["Seller-ARealm"].money, 31, "supplemental copper does not mutate the provider balance")
expect(alt.headerReads, 0, "alt lookup does not read the native mailbox")
alt:advance(310)
alt:checkMoney("Seller", 235250, 0, "second payout settles at its separate deadline")
expect(alt.pending.GetObservedGold(nil, "seller@arealm"), 25000,
    "elapsed auction forecasts remain excluded without observing the payout")

local resumed = boot("Seller", midnight + 2160, alt:saved())
resumed:event("MAIL_SHOW")
resumed:inboxUpdate({ { money = 25000 }, { money = 95500, invoice = "seller", name = "Linen Cloth",
    bid = 100000, deposit = 500, cut = 5000 }, { money = 114750, invoice = "seller", name = "Linen Cloth",
    bid = 120000, deposit = 750, cut = 6000 } })
resumed:checkMoney("Seller", 235250, 0, "claimable seller mail replaces projected deliveries")
expect(resumed.pending.GetObservedGold(nil, "seller@arealm"), 235250,
    "payouts count once their headers carry collectable cash")
resumed:inboxUpdate({ { money = 95500, days = 1 / 1440 } })
resumed:checkMoney("Seller", 95500, 0, "collection removes claimed mail from a complete inbox")
local expired = boot("Alt", midnight + 2280, resumed:saved())
expired:checkMoney("Seller", 0, 0, "expired mail is dropped while the owner is offline")

local partial = boot("Partial", midnight)
partial:event("MAIL_SHOW")
partial:inboxUpdate({ { money = 100000 } }, 55)
partial:checkMoney("Partial", 100000, 0, "first partial snapshot records visible mail")
local _, _, _, isPartial = partial.inv.GetCharacterPendingMoney("partial@arealm")
expect(isPartial, true, "visible mail is marked estimated while an inbox page is missing")

do
    local paged = boot("Receiver", midnight)
    local first, later = {money = 100}, {money = 200}
    paged.wallet = 2000
    paged:event("MAIL_SHOW")
    paged:inboxUpdate({first, later})
    paged:inboxUpdate({first}, 55)
    paged:checkMoney("Receiver", 300, 0, "a partial inbox does not erase previously observed cash on another page")
    paged:inboxUpdate({first}, 55)
    paged:checkMoney("Receiver", 300, 0, "a repeated first page does not duplicate its cash")
    paged:inboxUpdate({first, first}, 55)
    paged:checkMoney("Receiver", 400, 0, "a second matching visible envelope adds its own cash")
    paged:inboxUpdate({first, later})
    paged.mailHooks.TakeInboxMoney(1)
    paged:inboxUpdate({{noAmounts = true}}, 54)
    paged.wallet = 2100
    paged:event("PLAYER_MONEY")
    paged:checkMoney("Receiver", 200, 0, "confirmed manual pickup retires only the collected cash while paging")
    paged:inboxUpdate({})
    paged:checkMoney("Receiver", 0, 0, "the next complete empty inbox clears retained cash")
end

local burst = boot("Burst", midnight)
burst:event("MAIL_SHOW")
for index = 1, 50 do burst.inbox[index] = { money = 1 } end
for _ = 1, 20 do burst:event("MAIL_INBOX_UPDATE") end
expect(burst:activeWork(), 1, "inbox burst leaves one scheduled scan")
burst:advance(1)
burst:checkMoney("Burst", 50, 0, "bounded scan processes all visible mail")
expect(burst.headerReads, 50, "coalesced inbox event burst reads each header once")
expect(burst.maxHeaderReads < 50, true, "one frame does not read the entire mailbox")
expect(burst:activeWork(), 0, "completed inbox scan removes its scheduled work")
expect(burst.mailChanges, 1, "one complete observation publishes one tooltip change")
burst:inboxUpdate({ invoiceA, invoiceA })
burst:checkMoney("Burst", 0, 191000, "two indistinguishable temporary invoices still yield two physical payouts")

local legacy = boot("Classic", midnight, nil, true)
legacy:event("AUCTION_HOUSE_SHOW")
legacy.owned = { { name = "Copper Ore", quantity = 8, minBid = 32000, buyoutAmount = 32000, status = 0 } }
legacy:event("AUCTION_OWNED_LIST_UPDATE")
legacy:advance(1)
legacy.owned = { { name = "Copper Ore", quantity = 8, bidAmount = 32000, status = 1 } }
legacy:event("CHAT_MSG_SYSTEM", "Sold Copper Ore.")
legacy:event("AUCTION_OWNED_LIST_UPDATE")
legacy:advance(1)
legacy:checkMoney("Classic", 0, 30400, "legacy sold stack price is treated as the full stack proceeds")
legacy:event("MAIL_SHOW")
legacy:inboxUpdate({ { invoice = "seller_temp_invoice", name = "Copper Ore", bid = 32000,
    deposit = 800, cut = 1600, quantity = 8, due = midnight + 3600 } })
legacy:checkMoney("Classic", 0, 31200, "legacy invoice supersedes the earlier price estimate")

local classicOffline = boot("Classic", midnight, nil, true)
classicOffline:event("AUCTION_HOUSE_SHOW")
classicOffline.owned = { { name = "Copper Ore", quantity = 8, bidAmount = 32000,
    status = 1, timeLeftSeconds = 600 } }
classicOffline:event("AUCTION_OWNED_LIST_UPDATE")
classicOffline:advance(1)
classicOffline:checkMoney("Classic", 0, 30400, "a sale while offline is discovered in the legacy owner list")
local _, _, classicDeadline = classicOffline.inv.GetCharacterPendingMoney("classic@arealm")
expect(classicDeadline, midnight + 600, "legacy sold row supplies its own remaining seconds")

local modernOffline = boot("Seller", midnight)
modernOffline:event("AUCTION_HOUSE_SHOW")
modernOffline.owned = { { auctionID = 405, itemLink = "|Hitem:2589|h[Linen Cloth]|h", quantity = 12,
    status = 1, bidAmount = 90000, buyoutAmount = 96000, timeLeftSeconds = 599 } }
modernOffline:event("OWNED_AUCTIONS_UPDATED")
modernOffline:advance(1)
modernOffline:checkMoney("Seller", 0, 91200, "modern sold row estimates the native buyout when both prices are present")
local _, _, modernDeadline = modernOffline.inv.GetCharacterPendingMoney("seller@arealm")
expect(modernDeadline, midnight + 599, "modern sold row supplies its own remaining seconds")
modernOffline:event("MAIL_SHOW")
modernOffline:inboxUpdate({ { invoice = "seller_temp_invoice", name = "Linen Cloth", quantity = 12,
    bid = 90000, deposit = 500, cut = 4500, due = midnight + 600 } })
modernOffline:checkMoney("Seller", 0, 86000, "the winning bid and deposit on the invoice supersede the buyout estimate")

for _, withAuctionator in ipairs({ false, true }) do
    local totals = boot("Seller", midnight, nil, false, provider, nil, withAuctionator)
    totals.fullOwnedResults = false
    totals.owned = {
        { auctionID = 503, status = 1, quantity = 18, bidAmount = 300000 },
        { auctionID = 504, status = 1, quantity = 0, buyoutAmount = 213640, timeLeftSeconds = 0 },
        lot(505, 100000),
    }
    totals:event("OWNED_AUCTIONS_UPDATED")
    totals:advance(1)
    totals:checkMoney("Seller", 0, 487958, "51g 36s 40c gross uses both sold lots with Auctionator " .. tostring(withAuctionator))
    local _, amount = totals.inv.GetCharacterPendingMoney("seller@arealm")
    expect(130854 + amount, 618812, "13g 8s 54c plus estimated proceeds is 61g 88s 12c before deposits")
    totals.owned[1].timeLeftSeconds = 480
    totals:event("OWNED_AUCTIONS_UPDATED")
    totals:advance(1)
    local _, _, deadline = totals.inv.GetCharacterPendingMoney("seller@arealm")
    expect(deadline, midnight + 481, "a later readable native countdown supersedes the first observation")
end

local partialOwned = boot("Seller", midnight, nil, false, provider)
local soldCommodity = { auctionID = 407, itemLink = "|Hitem:2589|h[Linen Cloth]|h", quantity = 18,
    status = 1, buyoutAmount = 513640 }
partialOwned.fullOwnedResults = false
partialOwned.owned = { soldCommodity, lot(408, 99999) }
partialOwned:event("AUCTION_HOUSE_SHOW")
partialOwned:event("OWNED_AUCTIONS_UPDATED")
partialOwned:advance(1)
partialOwned:checkMoney("Seller", 0, 487958, "a partial native result provides the gross buyout once for the sold stack")
local _, _, firstObservedDeadline, _, isEstimated = partialOwned.inv.GetCharacterPendingMoney("seller@arealm")
expect(firstObservedDeadline, midnight + 3600, "a sold result without an ETA gets a first-observation deadline")
expect(isEstimated, true, "sale proceeds without a seller invoice are an estimate")
expect(partialOwned:activeWork(), 0, "the native sold result leaves no repeating work")
partialOwned:advance(180)
partialOwned:event("OWNED_AUCTIONS_UPDATED")
partialOwned:advance(1)
partialOwned:checkMoney("Seller", 0, 487958, "seeing the same partial result again does not duplicate its proceeds")
local _, _, repeatedDeadline = partialOwned.inv.GetCharacterPendingMoney("seller@arealm")
expect(repeatedDeadline, firstObservedDeadline, "repeated sold results do not extend a fallback deadline")

local restartedSale = boot("Seller", midnight + 600, partialOwned:saved(), false, provider)
restartedSale:checkMoney("Seller", 0, 487958, "a priced native sale survives relog before the mailbox opens")
restartedSale.owned = { soldCommodity }
restartedSale:event("OWNED_AUCTIONS_UPDATED")
restartedSale:advance(1)
local _, _, restartedDeadline = restartedSale.inv.GetCharacterPendingMoney("seller@arealm")
expect(restartedDeadline, firstObservedDeadline, "rediscovery after login keeps the original fallback deadline")
restartedSale:event("MAIL_SHOW")
restartedSale:inboxUpdate({ { invoice = "seller_temp_invoice", name = "Linen Cloth", quantity = 18,
    bid = 513640, deposit = 1200, cut = 25682, due = midnight + 1200 } })
restartedSale:checkMoney("Seller", 0, 489158, "the exact mailbox invoice replaces the sold stack estimate")
local _, _, exactDeadline, _, exactEstimateFlag = restartedSale.inv.GetCharacterPendingMoney("seller@arealm")
expect(exactDeadline, midnight + 1201, "the invoice replaces the hour fallback even when its ETA is far earlier")
expect(not exactEstimateFlag, true, "the exact mailbox proceeds clear the estimate flag")
restartedSale:event("OWNED_AUCTIONS_UPDATED")
restartedSale:advance(1)
restartedSale:checkMoney("Seller", 0, 489158, "a native sold row observed after its exact invoice cannot recreate the estimate")

local unlatchedOwned = boot("Seller", midnight)
unlatchedOwned.fullOwnedResults = false
unlatchedOwned.owned = { { auctionID = 409, itemLink = "|Hitem:2589|h[Linen Cloth]|h", quantity = 7,
    status = 1, bidAmount = 0, buyoutAmount = 60000, timeLeftSeconds = 0 } }
unlatchedOwned:event("OWNED_AUCTIONS_UPDATED")
unlatchedOwned:advance(1)
unlatchedOwned:checkMoney("Seller", 0, 57000, "a native sold row without the auction UI latch uses its gross buyout once")
local _, _, zeroDeadline = unlatchedOwned.inv.GetCharacterPendingMoney("seller@arealm")
expect(zeroDeadline, midnight + 3600, "zero remaining time receives the same first-observation fallback")

local function nativeSale(id, gross)
    return { auctionID = id, itemLink = "|Hitem:2589|h[Linen Cloth]|h", quantity = 18, status = 1, buyoutAmount = gross }
end

local denseOwner = boot("Seller", midnight)
denseOwner.pending.CaptureOwned(nativeSale(800, 30000))
local denseSales = denseOwner:trackSales()
denseSales["legacy:expired"] = { copper = 50, due = midnight - day, expires = midnight - 1 }
denseSales["legacy:unpriced"] = { due = midnight - 91, expires = midnight + day }
denseOwner.owned[1] = nativeSale(800, 30000)
denseOwner:event("OWNED_AUCTIONS_UPDATED")
denseOwner:advance(0.1)
expect(denseOwner.salesPasses, 0, "an unchanged owner snapshot does not prune retained sales")
expect(denseSales["legacy:expired"] ~= nil, true, "pruning waits for a new sale")

for index = 1, 500 do denseOwner.owned[index + 1] = nativeSale(800 + index, 30000) end
local notificationsBefore = denseOwner.mailChanges
denseOwner:event("OWNED_AUCTIONS_UPDATED")
denseOwner:advance(2)
expect(denseSales["legacy:expired"], nil, "the first new sale prunes expired priced rows")
expect(denseSales["legacy:unpriced"], nil, "the first new sale prunes unmatched old placeholders")
expect(denseOwner.mailChanges - notificationsBefore, 1, "the owner scan publishes once on completion")
expect(denseOwner:activeWork(), 0, "the dense owner worker retires after all slices")
expect(denseOwner.salesPasses, 1, "a dense owner snapshot prunes once")
expect(denseOwner.salesVisits, 3, "pruning visits only the already retained rows")
denseOwner:checkMoney("Seller", 0, 501 * 28500, "the snapshot captures all new sales exactly once")

denseSales["legacy:next-expiry"] = { due = midnight - 91, expires = midnight + day }
denseOwner:trackSales()
expect(denseOwner.pending.RecordSale(1600, "Linen Cloth"), true, "a direct notice records a new placeholder")
expect(denseOwner.salesPasses, 1, "direct notices retain their own expiry checks")
expect(denseSales["legacy:next-expiry"], nil, "a direct notice can prune after a complete owner scan")

local closedSnapshot = boot("Seller", midnight)
closedSnapshot:event("AUCTION_HOUSE_SHOW")
for index = 1, 25 do closedSnapshot.owned[index] = lot(700 + index, 100000) end
closedSnapshot.owned[26] = nativeSale(726, 300000)
closedSnapshot:event("OWNED_AUCTIONS_UPDATED")
closedSnapshot:event("AUCTION_HOUSE_CLOSED")
closedSnapshot.owned = {}
closedSnapshot:event("OWNED_AUCTIONS_UPDATED")
closedSnapshot:advance(1)
closedSnapshot:checkMoney("Seller", 0, 285000, "the staged sold row survives both native close and an empty result")
expect(closedSnapshot.ownedSnapshots, 2, "each ready result is read once including the empty update")
expect(closedSnapshot.indexedOwnedReads, 0, "the bulk snapshot is used in preference to live indexes")
expect(closedSnapshot:activeWork(), 0, "the snapshot worker stops after consuming the closed result")

local indexed = boot("Seller", midnight)
indexed.indexedOnly = true
indexed:event("AUCTION_HOUSE_SHOW")
indexed.owned = { nativeSale(727, 60000) }
indexed:event("OWNED_AUCTIONS_UPDATED")
indexed:advance(1)
indexed:checkMoney("Seller", 0, 57000, "indexed owner reads are used when no bulk snapshot is available")
expect(indexed.indexedOwnedReads, 1, "the fallback reads the sold row once")

local distinctRows = boot("Seller", midnight)
local repeatSale = nativeSale(728, 213640)
local saleRows = { nativeSale(728, 300000), repeatSale, copy(repeatSale),
    nativeSale(-729, 60000), nativeSale(0, 20000), nativeSale(nil, 40000) }
distinctRows.owned = saleRows
distinctRows:event("OWNED_AUCTIONS_UPDATED")
distinctRows:advance(1)
distinctRows:checkMoney("Seller", 0, 804916, "each sold result counts including identical rows and any native auction ID")
local _, _, firstDistinctDeadline = distinctRows.inv.GetCharacterPendingMoney("seller@arealm")
expect(firstDistinctDeadline, midnight + 3600, "distinct first observations share the first read clock")
distinctRows:advance(180)
distinctRows.owned = { saleRows[6], saleRows[3], saleRows[4], saleRows[2], saleRows[5], saleRows[1] }
distinctRows:event("OWNED_AUCTIONS_UPDATED")
distinctRows:advance(1)
distinctRows:checkMoney("Seller", 0, 804916, "a reordered snapshot preserves the multiplicity without duplicating sales")
local _, _, reorderedDeadline = distinctRows.inv.GetCharacterPendingMoney("seller@arealm")
expect(reorderedDeadline, firstDistinctDeadline, "reordering the result keeps its original deadlines")
distinctRows:event("MAIL_SHOW")
distinctRows:inboxUpdate({ { invoice = "seller_temp_invoice", name = "Linen Cloth", quantity = 18,
    bid = 213640, deposit = 400, cut = 10682, due = midnight + 600 } })
distinctRows:checkMoney("Seller", 0, 805316, "one invoice replaces exactly one of two identical sold observations")
distinctRows:event("OWNED_AUCTIONS_UPDATED")
distinctRows:advance(1)
distinctRows:checkMoney("Seller", 0, 805316, "rereading the rows after a matching invoice does not restore its estimate")

local priceEnrichment = boot("Seller", midnight)
local bidOnly = nativeSale(733, nil)
bidOnly.bidAmount = 90000
priceEnrichment.owned = { bidOnly }
priceEnrichment:event("OWNED_AUCTIONS_UPDATED")
priceEnrichment:advance(1)
priceEnrichment:checkMoney("Seller", 0, 85500, "a sold result can use its bid when the buyout is unavailable")
priceEnrichment:advance(60)
bidOnly.buyoutAmount = 96000
priceEnrichment:event("OWNED_AUCTIONS_UPDATED")
priceEnrichment:advance(1)
priceEnrichment:checkMoney("Seller", 0, 91200, "a later buyout on the same row refines its estimate once")
local _, _, enrichedPriceDeadline = priceEnrichment.inv.GetCharacterPendingMoney("seller@arealm")
expect(enrichedPriceDeadline, midnight + 3600, "a later price does not restart the existing sale deadline")

local itemEnrichment = boot("Seller", midnight)
local coldRow = nativeSale(734, 300000)
coldRow.itemLink, coldRow.quantity = nil, 0
itemEnrichment.owned = { coldRow }
itemEnrichment:event("OWNED_AUCTIONS_UPDATED")
itemEnrichment:advance(1)
itemEnrichment:checkMoney("Seller", 0, 285000, "a priced row can settle while item metadata is still unavailable")
itemEnrichment:advance(60)
coldRow.itemLink, coldRow.quantity = "|Hitem:2589|h[Linen Cloth]|h", 18
coldRow.itemKey = { itemID = 2589 }
itemEnrichment:event("OWNED_AUCTIONS_UPDATED")
itemEnrichment:advance(1)
itemEnrichment:checkMoney("Seller", 0, 285000, "a later item key and quantity identify the same priced sale")
local _, _, enrichedItemDeadline = itemEnrichment.inv.GetCharacterPendingMoney("seller@arealm")
expect(enrichedItemDeadline, midnight + 3600, "later item metadata retains the first sale deadline")

local token = boot("Seller", midnight)
local tokenRow = nativeSale(735, 900000000)
tokenRow.itemLink, tokenRow.itemKey, tokenRow.quantity = "|Hitem:122270|h[WoW Token]|h", { itemID = 122270 }, 1
token.owned = { tokenRow, nativeSale(736, 300000) }
token:event("OWNED_AUCTIONS_UPDATED")
token:advance(1)
token:checkMoney("Seller", 0, 285000, "WoW Token proceeds do not enter the ordinary seller-mail forecast")
expect(token.ownedSnapshots, 1, "module startup keeps one owner results subscription")

local tooltipRead = boot("Seller", midnight)
tooltipRead.owned = { nativeSale(730, 300000) }
tooltipRead.pending.ObserveOwnedForTooltip()
tooltipRead:advance(1)
expect(tooltipRead.ownedSnapshots, 0, "a closed auction interaction does not read the cache on tooltip hover")
tooltipRead:event("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", 2)
for _ = 1, 10 do tooltipRead.pending.ObserveOwnedForTooltip() end
tooltipRead:advance(1)
tooltipRead:checkMoney("Seller", 0, 285000, "a tooltip observes an existing native sale without an owner update")
tooltipRead.pending.ObserveOwnedForTooltip()
tooltipRead:advance(1)
expect(tooltipRead.ownedSnapshots, 1, "repeated hovers read the owner cache once per open interaction")
tooltipRead:event("PLAYER_INTERACTION_MANAGER_FRAME_HIDE", 2)
tooltipRead:event("PLAYER_INTERACTION_MANAGER_FRAME_SHOW", 2)
tooltipRead.pending.ObserveOwnedForTooltip()
tooltipRead:advance(1)
expect(tooltipRead.ownedSnapshots, 2, "the next auction interaction can observe its own owner cache")

local saleNotice = boot("Seller", midnight)
saleNotice.owned = { nativeSale(731, 300000) }
saleNotice:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 731)
saleNotice:advance(1)
saleNotice:checkMoney("Seller", 0, 285000, "a sale notice reads an already cached priced result when no owner event arrives")
saleNotice.owned[2] = nativeSale(732, 40000)
saleNotice:event("OWNED_AUCTIONS_UPDATED")
saleNotice:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 732)
saleNotice:advance(1)
saleNotice:checkMoney("Seller", 0, 323000, "a sale notice during an active scan does not duplicate that sale")
expect(saleNotice.ownedSnapshots, 2, "an already active owner scan is reused by the sale notice")

local firstInvoice = boot("Seller", midnight)
firstInvoice:event("MAIL_SHOW")
firstInvoice:inboxUpdate({ invoiceA })
firstInvoice:event("MAIL_CLOSED")
firstInvoice:event("AUCTION_HOUSE_SHOW")
local sold = lot(406, 100000)
sold.status, sold.timeLeftSeconds = 1, 1800 - math.floor(firstInvoice.now - midnight)
firstInvoice.owned = { sold }
firstInvoice:event("OWNED_AUCTIONS_UPDATED")
firstInvoice:advance(1)
firstInvoice:checkMoney("Seller", 0, 95500, "modern owner list cannot add a sale already represented by a temporary invoice")
firstInvoice:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 406)
firstInvoice:checkMoney("Seller", 0, 95500, "later notification cannot add the linked sale a second time")

local observedFirst = boot("Classic", midnight, nil, true, nil,
    { { name = "Copper Ore", quantity = 8, gross = 32000, expires = midnight + 7200 } })
observedFirst:event("AUCTION_HOUSE_SHOW")
observedFirst.owned = { { name = "Copper Ore", quantity = 8, bidAmount = 32000,
    status = 1, timeLeftSeconds = 3600 } }
observedFirst:event("AUCTION_OWNED_LIST_UPDATE")
observedFirst:advance(1)
observedFirst:event("CHAT_MSG_SYSTEM", "Sold Copper Ore.")
observedFirst:checkMoney("Classic", 0, 30400, "later legacy notice cannot duplicate a payment already observed in the owner list")

local cache = { { name = "Linen Cloth", auctionID = 404, gross = 100000,
    quantity = 1, itemID = 2589, expires = midnight + 7200 } }
for _, combination in ipairs({ { false, false }, { true, false }, { false, true }, { true, true } }) do
    local withSyndicator, withCompanion = combination[1], combination[2]
    local h = boot("Seller", midnight, nil, false, withSyndicator and provider or nil,
        withCompanion and cache or nil)
    if not withCompanion then h.pending.CaptureOwned(lot(404, 100000)) end
    h:event("AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION", 4, "Linen Cloth", 404)
    h:checkMoney("Seller", 0, 95000, "sale capture with Syndicator " .. tostring(withSyndicator)
        .. " and FluxLogistics " .. tostring(withCompanion))
    local _, _, deadline, _, estimate = h.inv.GetCharacterPendingMoney("seller@arealm")
    expect(deadline, midnight + 3600, "provider combination keeps the same absolute delivery time")
    expect(estimate, true, "provisional auction price is marked estimated")
    h:event("MAIL_SHOW")
    h:inboxUpdate({ { money = 100 } })
    h:checkMoney("Seller", 100, 95000, "ordinary inbox cash combines with an independent pending sale")
end

for _, useProvider in ipairs({false, true}) do
    local providerRows = useProvider and {
        ["Sender-ARealm"] = {money = 30000},
        ["Receiver-ARealm"] = {money = 2000},
    } or nil
    local outgoing = boot("Sender", midnight, nil, false, providerRows)
    outgoing.wallet = 30000
    if not providerRows then outgoing.inv.Store.SetCurrentMoney(outgoing.wallet) end
    outgoing.attachedGold = 5000
    outgoing.pending.ObserveGoldSend("Receiver-ARealm", "Savings")
    expect(outgoing.pending.GetTransferredGold("fixture:Receiver"), 0, "unconfirmed sends do not project funds")
    outgoing.pending.ConfirmGoldSend(false)
    expect(outgoing.pending.GetTransferredGold("fixture:Receiver"), 0, "failed mail never credits the recipient")
    outgoing.pending.ObserveGoldSend("Stranger-ARealm", "Savings")
    outgoing.pending.ConfirmGoldSend(true)
    outgoing.cod = 8000
    outgoing.pending.ObserveGoldSend("Receiver-ARealm", "Cash on delivery")
    outgoing.pending.ConfirmGoldSend(true)
    expect(outgoing.pending.GetTransferredGold("fixture:Receiver"), 0, "non-account sends and COD are excluded")
    outgoing.cod = 0
    for _ = 1, 2 do
        outgoing.pending.ObserveGoldSend("Receiver-ARealm", "Savings")
        outgoing.pending.ConfirmGoldSend(true)
        outgoing.pending.ConfirmGoldSend(true)
    end
    expect(outgoing.pending.GetTransferredGold("fixture:Receiver"), 10000, "each successful send creates one recipient credit")
    local function senderWallet(h)
        for _, row in ipairs(h.inv.Ledger.GetGoldRows(true)) do
            if row.exchangeID == "fixture:Sender" then return row.m end
        end
    end
    expect(senderWallet(outgoing), 19940, "both debits and their postage appear immediately while native money is stale")
    expect(outgoing.pending.GetObservedGold("fixture:Receiver", "receiver@arealm"), 0,
        "sent gold cannot raise a recipient balance until the inbox verifies delivery")
    expect(senderWallet(outgoing) + 2000 + outgoing.pending.GetObservedGold("fixture:Receiver"), 21940,
        "the account total loses the mailed gold and postage during transit")
    if providerRows then expect(providerRows["Receiver-ARealm"].money, 2000, "Syndicator owns the actual wallet") end

    local receiving = boot("Receiver", midnight + 60, outgoing:saved(), false, providerRows)
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 10000, "confirmed gold survives a character switch")
    expect(senderWallet(receiving), 19940, "the offline sender falls back to the debit while its provider cache is pre-send")
    if providerRows then
        local sender = providerRows["Sender-ARealm"]
        expect(sender.money, 30000, "Flux never edits Syndicator's wallet")
        sender.money = 19940
        expect(senderWallet(receiving), 19940, "an updated provider wallet is not debited again")
        sender.money, sender.goldSeenAt = 30000, midnight + 1
        expect(senderWallet(receiving), 30000, "a newer provider observation supersedes the older debit even at the same amount")
        sender.goldSeenAt = nil
    end
    outgoing.wallet = 19940
    outgoing:event("PLAYER_MONEY")
    expect(senderWallet(outgoing), 19940, "the native debit takes over without deducting twice")
    receiving:event("MAIL_SHOW")
    local mail = {money = 5000, sender = "Sender-ARealm", subject = "Savings", days = 30 - 60 / day}
    receiving:inboxUpdate({{noAmounts = true}})
    local projected, _, inTransit = receiving.pending.GetTransferredGold("fixture:Receiver")
    expect(projected, 10000, "the delivery journal retains a recent confirmed send")
    expect(receiving.pending.GetObservedGold("fixture:Receiver", "receiver@arealm"), 0,
        "an items-only inbox provides no observed gold even with confirmed sends")
    expect(inTransit, projected, "an items-only inbox has no delivered gold")
    receiving:checkMoney("Receiver", 0, 0, "an items-only inbox clears physical gold")
    receiving:inboxUpdate({mail, {money = 12}}, 3)
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 10000, "partial inbox keeps mail outside its loaded page")
    receiving:checkMoney("Receiver", 12, 0, "observed transfer is excluded from generic inbox cash")
    expect(receiving.pending.GetObservedGold("fixture:Receiver", "receiver@arealm"), 5012,
        "the observed transfer and separate cash count once while the unobserved twin stays out")
    receiving:inboxUpdate({mail, mail})
    expect(receiving.pending.GetObservedGold("fixture:Receiver", "receiver@arealm"), 10000,
        "both transfers count after both matching envelopes arrive")
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 10000, "identical envelopes reconcile one to one")
    receiving.wallet = 2000
    receiving.mailHooks.TakeInboxMoney(1)
    receiving:event("MAIL_CLOSED")
    receiving.wallet = 7000
    receiving:event("PLAYER_MONEY")
    expect(receiving.pending.GetObservedGold("fixture:Receiver", "receiver@arealm"), 5000,
        "observed cash leaves the inbox total when the native wallet receives it")
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 5000,
        "a collected amount cannot appear in both the wallet and the in-transit balance while success is pending")
    receiving:event("MAIL_SUCCESS")
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 5000,
        "confirmed pickup removes the credit even when the mailbox closes before a fresh scan")
    receiving:event("MAIL_SHOW")
    receiving:inboxUpdate({mail})
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 5000, "the second envelope stays assigned")
    receiving:inboxUpdate({{noAmounts = true}})
    expect(receiving.pending.GetTransferredGold("fixture:Receiver"), 0, "full inbox confirms the last envelope was removed")

    local manual = boot("Receiver", midnight + 60, outgoing:saved(), false, providerRows)
    manual.wallet = 2000
    manual:event("MAIL_SHOW")
    manual:inboxUpdate({mail, {money = 12}}, 55)
    manual.mailHooks.AutoLootMailItem(1)
    manual.inbox = {{money = 12}}
    manual:event("MAIL_INBOX_UPDATE")
    manual.wallet = 7000
    manual:event("PLAYER_MONEY")
    expect(manual.pending.GetTransferredGold("fixture:Receiver"), 5000,
        "right-click collection with an inbox change and exact wallet gain retires one tracked credit")
    manual:inboxUpdate({mail, mail, {money = 12}}, 55)
    expect(manual.pending.GetTransferredGold("fixture:Receiver"), 5000, "a late old header cannot restore the collected credit")
    manual:checkMoney("Receiver", 12, 0, "the covered old header cannot become a generic credit")
    manual:inboxUpdate({mail, {money = 12}}, 55)
    manual.inbox = {{money = 12}}
    manual.wallet = 12000
    manual.mailHooks.TakeInboxMoney(1)
    expect(manual.pending.GetTransferredGold("fixture:Receiver"), 0,
        "the matching cached header covers a native post-hook that sees the new wallet and shifted inbox")
    manual:event("MAIL_CLOSED")
    local relogged = boot("Receiver", midnight + 61, manual:saved(), false, providerRows)
    expect(relogged.pending.GetTransferredGold("fixture:Receiver"), 0, "collected credits stay retired across reload")

    local identical = boot("Receiver", midnight + 60, outgoing:saved(), false, providerRows)
    identical.wallet = 2000
    identical:event("MAIL_SHOW")
    identical:inboxUpdate({mail, mail}, 55)
    identical.mailHooks.TakeInboxMoney(1)
    identical.wallet = 7000
    identical:event("PLAYER_MONEY")
    identical:inboxUpdate({mail}, 54)
    expect(identical.pending.GetTransferredGold("fixture:Receiver"), 5000,
        "a disappearing envelope is recognized even if an identical header shifts into its inbox slot")

    local stale = boot("Receiver", midnight + 839, outgoing:saved(), false, providerRows)
    stale.flux.Client = {isForever = true}
    stale:event("MAIL_SHOW")
    stale:inboxUpdate({{noAmounts = true}}, 55)
    expect(stale.pending.GetTransferredGold("fixture:Receiver"), 10000, "partial observation cannot clear an unseen transfer")
    stale:inboxUpdate({{noAmounts = true}})
    expect(stale.pending.GetTransferredGold("fixture:Receiver"), 0,
        "a complete Forever inbox clears old unobserved credits without the default one-hour delay")
end

do
    local manual = boot("Receiver", midnight)
    manual.wallet = 2000
    manual:event("MAIL_SHOW")
    manual:inboxUpdate({{money = 100}, {money = 200}}, 55)
    manual.mailHooks.TakeInboxMoney(1)
    manual:event("MAIL_FAILED")
    manual:checkMoney("Receiver", 300, 0, "a failed take preserves the cached mail amounts")
    manual.mailHooks.TakeInboxMoney(1)
    manual:event("MAIL_CLOSED")
    manual:event("MAIL_SUCCESS")
    manual.wallet = 2100
    manual:event("PLAYER_MONEY")
    manual:checkMoney("Receiver", 200, 0, "an ordinary manual pickup updates cached mail even if the mailbox closes")
    manual:event("MAIL_SHOW")
    manual:inboxUpdate({{noAmounts = true}})
    manual:checkMoney("Receiver", 0, 0, "a complete items-only refresh clears any remaining old copper")
    manual:inboxUpdate({{money = 300}})
    manual:inboxUpdate({})
    manual:checkMoney("Receiver", 0, 0, "a verified empty inbox clears all cached mailbox copper")
end

do
    local manual = boot("Receiver", midnight)
    local cash = {money = 100}
    manual.wallet = 2000
    manual:event("MAIL_SHOW")
    manual:inboxUpdate({cash, cash})
    manual.mailHooks.TakeInboxMoney(1)
    manual.wallet = 2100
    manual:event("PLAYER_MONEY")
    local function inboxCash()
        return manual.pending.GetObservedGold("fixture:Receiver", "receiver@arealm")
    end
    expect(inboxCash(), 100, "ordinary cash leaves account gold as soon as the wallet gains it")
    manual:inboxUpdate({cash, cash})
    expect(inboxCash(), 100, "a repeated pre-confirmation header keeps just the untouched matching letter")
    manual.inbox = {cash}
    manual:event("MAIL_INBOX_UPDATE")
    manual:advance(1)
    expect(inboxCash(), 100, "a fresh scan does not deduct the remaining identical letter")
end

do
    local manual = boot("Receiver", midnight)
    local cash = {money = 100}
    manual.wallet = 2000
    manual:event("MAIL_SHOW")
    manual:inboxUpdate({cash, cash})
    manual.mailHooks.TakeInboxMoney(1)
    manual:event("MAIL_SUCCESS")
    manual.wallet = 2100
    manual:event("PLAYER_MONEY")
    manual:checkMoney("Receiver", 100, 0, "confirmed manual pickup retires one envelope")
    manual:inboxUpdate({cash, cash})
    manual:checkMoney("Receiver", 100, 0, "a late native header cannot add the collected copper again")
    manual:event("MAIL_CLOSED")
    local reload = boot("Receiver", midnight + 8, manual:saved())
    reload:event("MAIL_SHOW")
    reload:inboxUpdate({cash, cash})
    reload:checkMoney("Receiver", 100, 0, "reload retains protection against the late header")
    reload:inboxUpdate({cash})
    reload:checkMoney("Receiver", 100, 0, "an identical remaining envelope counts after the inbox shrinks")
    reload:inboxUpdate({cash, cash})
    reload:checkMoney("Receiver", 200, 0, "a later matching arrival is not hidden by a settled pickup")
end

do
    local providerRows = {["Sender-ARealm"] = {money = 30000}, ["Receiver-ARealm"] = {money = 2000}}
    local outgoing = boot("Sender", midnight, nil, false, providerRows)
    outgoing.wallet, outgoing.attachedGold = 24970, 5000
    outgoing.pending.ObserveGoldSend("Receiver-ARealm", "Savings")
    outgoing.pending.ConfirmGoldSend(true)
    expect(outgoing.inv.Ledger.GetDisplayWallet("fixture:Sender", 30000, true), 24970,
        "an already-visible native debit is not charged a second time")
end

for _, debitVisible in ipairs({true, false}) do
    local providerRows = {["Sender-ARealm"] = {money = 30000}, ["Receiver-ARealm"] = {money = 2000}}
    local outgoing = boot("Sender", midnight, nil, false, providerRows)
    outgoing.wallet, outgoing.attachedGold = 30000, 5000
    local recipient, owner = "Receiver-ARealm", "fixture:Sender"
    if outgoing.pending.PrepareGoldSend then outgoing.pending.PrepareGoldSend(recipient, "Savings") end
    outgoing.attachedGold = 0
    if debitVisible then outgoing.wallet = 24970 end
    outgoing.pending.ObserveGoldSend(recipient, "Savings")
    outgoing.pending.ConfirmGoldSend(true)
    expect(outgoing.inv.Ledger.GetDisplayWallet(owner, 30000, false), 24970,
        "early draft clearing preserves the confirmed sender debit")
    expect(outgoing.pending.GetTransferredGold("fixture:Receiver"), 5000, "the native gold attachment is tracked")
    expect(outgoing.pending.GetObservedGold("fixture:Receiver"), 0,
        "pre-click evidence does not make undelivered cash part of account gold")
    outgoing.attachedGold = 100
    outgoing.pending.PrepareGoldSend(recipient, "Cancelled draft")
    outgoing.attachedGold = 0
    outgoing.pending.ObserveGoldSend(recipient, "Unrelated mail")
    outgoing.pending.ConfirmGoldSend(true)
    expect(outgoing.pending.GetTransferredGold("fixture:Receiver"), 5000,
        "an unrelated send cannot use a cleared gold attachment from its predecessor")
end

for _, firstVisible in ipairs({true, false}) do
    local providerRows = {["Sender-ARealm"] = {money = 30000}, ["Receiver-ARealm"] = {money = 2000}}
    local outgoing = boot("Sender", midnight, nil, false, providerRows)
    outgoing.wallet, outgoing.attachedGold = 30000, 5000
    outgoing.pending.ObserveGoldSend("Receiver-ARealm", "First")
    if firstVisible then outgoing.wallet = 24970 end
    outgoing.pending.ConfirmGoldSend(true)
    outgoing:advance(1)
    outgoing.wallet = 19940
    outgoing.pending.ObserveGoldSend("Receiver-ARealm", "Second")
    outgoing.pending.ConfirmGoldSend(true)
    local readWallet = outgoing.inv.Ledger.GetDisplayWallet
    expect(readWallet("fixture:Sender", 30000, true), 19940,
        "an already-visible second debit is recognized even when Syndicator still has the original wallet")
    expect(readWallet("fixture:Sender", 30000, false), 19940,
        "the offline provider sees the two confirmed debits exactly once")
    expect(outgoing.pending.GetObservedGold("fixture:Receiver"), 0,
        "the two sends remain outside the observed recipient total")
    outgoing.pending.ObserveGoldSend("Receiver-ARealm", "Third")
    outgoing.pending.ConfirmGoldSend(true)
    expect(readWallet("fixture:Sender", 30000, true), 14910,
        "the next send still projects a debit when the native wallet has not updated")
end

do
    local seller = boot("Seller", midnight)
    seller:event("MAIL_SHOW")
    seller:inboxUpdate({})
    local sales = seller:trackSales()
    sales["legacy:forecast"] = {copper = 300, due = midnight + 2, expires = midnight + day}
    seller:advance(3)
    seller:checkMoney("Seller", 300, 0, "an older observation cannot disprove a newly due payout")
    seller:inboxUpdate({{noAmounts = true}})
    seller:checkMoney("Seller", 0, 300, "a forecast payout stays separate when the inbox contains no gold")
end

do
    local records = {["Sender-ARealm"] = {money = 30000}, ["Receiver-ARealm"] = {money = 2000}}
    local sender = boot("Sender", midnight, nil, false, records)
    sender.wallet, sender.attachedGold = 30000, 5000
    sender.pending.PrepareGoldSend("Receiver-ARealm", "Savings")
    sender.pending.ObserveGoldSend("Receiver-ARealm", "Savings")
    sender.wallet = 24970
    sender.pending.ConfirmGoldSend(true)
    local readWallet = sender.inv.Ledger.GetDisplayWallet
    local owner = "fixture:Sender"
    sender.wallet = secret
    expect(readWallet(owner, 30000, true), 24970,
        "a current character with an unreadable live wallet still shows the confirmed debit")
    expect(readWallet(owner, 27000, false, nil, midnight - 10), 24970,
        "a dated older provider balance yields to the confirmed wallet checkpoint")
    expect(readWallet(owner, 31000, false, nil, midnight + 1), 31000,
        "a newer provider observation supersedes the earlier checkpoint")
    sender.attachedGold = 1000
    sender.pending.PrepareGoldSend("Receiver-ARealm", "Second deposit")
    sender.pending.ObserveGoldSend("Receiver-ARealm", "Second deposit")
    sender.pending.ConfirmGoldSend(true)
    expect(readWallet(owner, 30000, true), 23940,
        "consecutive sends use the last confirmed debit if the live wallet remains unreadable")
    expect(sender.pending.GetObservedGold("fixture:Receiver"), 0, "the recipient has no observed cash in transit")
end

do
    local records = {["Sender-ARealm"] = {money = 27000}, ["Receiver-ARealm"] = {money = 2000}}
    local sender = boot("Sender", midnight, nil, false, records)
    sender.wallet = 27000
    sender.pending.NoteProviderWallet(records["Sender-ARealm"].money)
    sender:advance(2)
    records["Sender-ARealm"].money = 29000
    sender.wallet, sender.attachedGold = 30000, 5000
    sender.pending.NoteProviderWallet(records["Sender-ARealm"].money)
    sender.pending.PrepareGoldSend("Receiver-ARealm", "Savings")
    sender.pending.ObserveGoldSend("Receiver-ARealm", "Savings")
    sender.wallet = 24970
    sender.pending.ConfirmGoldSend(true)
    local readWallet = sender.inv.Ledger.GetDisplayWallet
    expect(readWallet("fixture:Sender", 27000, false), 24970,
        "an undated provider row can use a matching Flux-observed timestamp")
    expect(readWallet("fixture:Sender", 29000, false, nil, midnight + 3), 29000,
        "an explicit newer provider timestamp takes precedence")
    local receiver = boot("Receiver", midnight + 3, sender:saved(), false, records)
    expect(receiver.inv.Ledger.GetDisplayWallet("fixture:Sender", 27000, false), 24970,
        "the verified provider observation and the sender's debit survive a character switch")
    expect(receiver.inv.Ledger.GetDisplayWallet("fixture:Sender", 29000, false), 24970,
        "the exact pre-send cached value still uses the send checkpoint")
    expect(receiver.inv.Ledger.GetDisplayWallet("fixture:Sender", 28500, false), 28500,
        "an unknown undated value is not assigned the saved observation")
    expect(records["Sender-ARealm"].goldSeenAt, nil, "Flux never writes the provider's source")
    expect(sender.pending.GetObservedGold("fixture:Receiver"), 0, "observing the sender does not count recipient transit")
end

print("pending_gold_ledger: " .. checks .. " checks passed")
