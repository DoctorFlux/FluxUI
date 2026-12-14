-- Observe confirmed native purchases for the cost ledger and the active built-in mailbox.
local _, ns = ...
local Flux, Inv = ns.Flux, ns.Flux.Inventory
local P, Store = {}, Inv.Store
Inv.Builtin.AuctionPurchases = P
local started, commodity, legacyBid, own
local itemBook = {}
local pendingOrder = {}
local completed, completionOrder = {}, {}
local function Now() return GetTime() end
local function Positive(n)
    return not (issecretvalue and issecretvalue(n)) and type(n) == "number" and n > 0 and n < math.huge and n % 1 == 0
end
local function BuiltinOwnsMail() return not Store.UsesSyndicator() end
local function Commit(receipt)
    if not receipt or receipt.credited or Now() - receipt.at > 20 then return end
    receipt.credited = true -- consume before publication, which can notify listeners
    local costs = Flux.AcquisitionCosts
    if not receipt.transaction and costs and GetServerTime then
        local identity = receipt.kind == "commodity" and ("item:" .. receipt.itemID) or costs.GetIdentity(receipt.link)
        local owner = identity and costs.GetCurrentOwner()
        local id = owner and costs.NewTransactionID()
        if id then
            costs.RecordAcquisition({ id = id, owner = owner, identity = identity, at = GetServerTime(),
                quantity = receipt.quantity, copper = receipt.copper, source = "manual-auction",
                market = receipt.auctionID, evidence = receipt.kind, confirmed = true })
        end
    end
    if receipt.builtin and BuiltinOwnsMail() then
        if receipt.transaction then receipt.transaction.incomingConfirmed = true end
        return Inv.Builtin.Mail.RecordAuctionDelivery(receipt.itemID, receipt.quantity, receipt.link, receipt.kind == "commodity")
    end
end
local function New(id, quantity, link, kind, auctionID)
    if not Positive(id) or not Positive(quantity) then return end
    return { itemID = id, quantity = quantity, link = link, kind = kind, auctionID = auctionID,
        at = Now(), builtin = BuiltinOwnsMail() }
end
local function RememberItem(record)
    if not record or not record.auctionID then return end
    local id = record.auctionID
    if not itemBook[id] then
        pendingOrder[#pendingOrder + 1] = id
        if #pendingOrder > 128 then itemBook[table.remove(pendingOrder, 1)] = nil end
    end
    itemBook[id] = record
end

function P.TrackRestock(transaction, offer)
    if not started then return end
    own = New(transaction.itemID, transaction.quantity, offer.link, transaction.kind, transaction.auctionID)
    if own then
        own.transaction = transaction
        if own.kind == "commodity" then commodity = own elseif own.kind == "legacy" then legacyBid = own
        elseif own.auctionID then RememberItem(own) end
    end
end
function P.FinishRestock() own = nil end
function P.AbortRestock(transaction)
    if not transaction then return end
    if commodity and commodity.transaction == transaction then commodity = nil end
    if legacyBid and legacyBid.transaction == transaction then legacyBid = nil end
    if transaction and transaction.auctionID then itemBook[transaction.auctionID] = nil end
    own = nil
end
function P.ConsumeFailure(transaction)
    if not transaction or transaction.kind ~= "commodity" or transaction.uncertain then return false end
    -- The tracked native confirmation owns the failure. The inventory provider
    -- only determines who publishes a successful delivery to the mailbox.
    if transaction.incomingFailed then return true end
    if commodity and commodity.transaction == transaction then
        commodity = nil; transaction.incomingFailed = true; return true
    end
    return false
end

local function Receipt(event, id, quantity)
    if event == "COMMODITY_PURCHASE_FAILED" then
        if commodity then P.ConsumeFailure(commodity.transaction) end
        commodity = nil; return
    end
    if event == "COMMODITY_PURCHASE_SUCCEEDED" then
        local pending = commodity; commodity = nil; Commit(pending)
    elseif event == "COMMODITY_PURCHASED" then
        if commodity and Positive(id) and Positive(quantity) and commodity.itemID == id and commodity.quantity == quantity then
            local pending = commodity; commodity = nil; Commit(pending)
        end
    elseif event == "AUCTION_HOUSE_PURCHASE_COMPLETED" then
        if not Positive(id) or completed[id] then return end
        -- Commodity buys also emit this completion. Only a matching observed
        -- item bid (or our own pre-call context) proves which listing was bought.
        local record = own and own.auctionID == id and own or itemBook[id]
        itemBook[id] = nil
        if record then
            record.at = Now()
            completed[id] = true; completionOrder[#completionOrder + 1] = id
            if #completionOrder > 128 then completed[table.remove(completionOrder, 1)] = nil end
            Commit(record)
        end
    elseif event == "CHAT_MSG_SYSTEM" and id == ERR_AUCTION_BID_PLACED then
        local pending = legacyBid; legacyBid = nil; Commit(pending)
    end
end
function P.Start()
    if started then return end
    local cap = Flux.Cap
    local legacy = cap.hasLegacyAuctionHouse == true
    if type(cap.HasLegacyAuctionHouse) == "function" then legacy = cap.HasLegacyAuctionHouse() == true end
    if legacy and not PlaceAuctionBid or not legacy and not (C_AuctionHouse and C_AuctionHouse.ConfirmCommoditiesPurchase) then return end
    started = true
    local events = Flux.Events
    if legacy and PlaceAuctionBid then
        -- Observe one whole-stack buyout, not an ordinary bid. No API replacement.
        hooksecurefunc("PlaceAuctionBid", function(list, index, amount)
            if own and own.kind == "legacy" and Now() - own.at <= 20 then return end
            local _, _, q, _, _, _, _, _, _, buyout, _, _, _, _, _, _, id = GetAuctionItemInfo(list, index)
            legacyBid = Positive(amount) and Positive(buyout) and buyout == amount
                and New(id, q, GetAuctionItemLink(list, index), "legacy") or nil
            if legacyBid then legacyBid.copper = buyout end
        end)
        events.Register("CHAT_MSG_SYSTEM", Receipt)
    elseif C_AuctionHouse then
        -- Native post-hooks observe context only, after the original call.
        -- No result-list scan, item-data request, replacement or Start hook.
        hooksecurefunc(C_AuctionHouse, "ConfirmCommoditiesPurchase", function(id, q)
            if own and own.kind == "commodity" and Now() - own.at <= 20 then return end
            commodity = New(id, q, nil, "commodity")
        end)
        if C_AuctionHouse.PlaceBid and C_AuctionHouse.GetAuctionInfoByID then
            hooksecurefunc(C_AuctionHouse, "PlaceBid", function(id, amount)
                if not Positive(id) or own and own.auctionID == id and Now() - own.at <= 20 then return end
                local info = C_AuctionHouse.GetAuctionInfoByID(id)
                if info and info.itemKey and Positive(amount) and Positive(info.buyoutAmount) and info.buyoutAmount == amount then
                    -- A modern item bid buys one auction; AuctionInfo has no
                    -- physical-quantity field. Search-row quantity is grouped
                    -- availability and cannot be used as the receipt count.
                    local record = New(info.itemKey.itemID, 1, info.itemLink, "item", id)
                    if record then
                        record.copper = amount
                        RememberItem(record)
                    end
                end
            end)
        end
        for _, event in ipairs({ "COMMODITY_PURCHASED", "COMMODITY_PURCHASE_SUCCEEDED", "COMMODITY_PURCHASE_FAILED", "AUCTION_HOUSE_PURCHASE_COMPLETED" }) do
            events.Register(event, Receipt)
        end
    end
end
