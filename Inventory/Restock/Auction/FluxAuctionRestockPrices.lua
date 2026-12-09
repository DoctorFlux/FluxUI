-- Optional Auctionator price bridge. Historical prices never authorize a buy.
local _, ns = ...
local A = FluxAuctionRestock
local hints, dirty = {}, false
local vendorBookEpoch, vendorExpiry, vendorExpiryTimer = 0
local closedVendorBookEpoch
local VENDOR_COMPARISON_LIFETIME = 120
local function Addon()
    local addon = rawget(_G, "Auctionator")
    return type(addon) == "table" and addon or nil
end
local function Field(table, key) return type(table) == "table" and rawget(table, key) or nil end
local function FreshBook(book, id)
    local at = book and A.Number(book.at)
    local age = at and GetTime() - at
    return book and book.itemID == id and age and age >= 0 and age < 30
end
local function UsableOffer(id, offer, commodity)
    if type(offer) ~= "table" or offer.owned or offer.containsAccountItem
        or (offer.itemID ~= nil and offer.itemID ~= id) then return false end
    local quantity = A.Number(offer.quantity)
    if not quantity or quantity < 1 or quantity % 1 ~= 0 then return false end
    if commodity then
        local price, own = A.Number(offer.unitPrice), A.Number(offer.numOwnerItems) or 0
        return price and price > 0 and price % 1 == 0 and own % 1 == 0 and quantity - own >= 1
            and not (offer.containsOwnerItem and own == 0)
    end
    local total = A.Number(offer.total)
    return total and total > 0 and total % 1 == 0 and not offer.containsOwnerItem
end
local function BelowVendor(total, quantity, price, numerator, denominator)
    if numerator and denominator then return total * denominator < numerator * quantity end
    -- Old learned prices have no original batch terms. Divide the auction
    -- invoice too, so equal 7/25 cannot appear cheaper than (7/25)*25 by rounding.
    return total / quantity < price
end

function A.VendorOfferAllowed(id, offer)
    if not A.HasUnlimitedVendor(id) then return true end
    local price = A.VendorPrice(id)
    if not price or price <= 0 or not UsableOffer(id, offer, offer and offer.commodity) then return false end
    local quantity, total = A.Number(offer.quantity), A.Number(offer.total)
    if not total or total <= 0 or total % 1 ~= 0 then return false end
    local numerator, denominator = A.VendorTerms(id)
    return BelowVendor(total, quantity, price, numerator, denominator)
        and (not offer.commodity or BelowVendor(offer.unitPrice, 1, price, numerator, denominator))
end

function A.FilterVendorOffers(id, offers, commodity, useAcceptedLimits)
    if not A.HasUnlimitedVendor(id) then return offers end
    local filtered, price, numerator, denominator = {}
    if not useAcceptedLimits then
        price = A.VendorPrice(id)
        if not price or price <= 0 then return filtered end
        numerator, denominator = A.VendorTerms(id)
    end
    for _, offer in ipairs(offers or {}) do
        if UsableOffer(id, offer, commodity) and (useAcceptedLimits
            or commodity and BelowVendor(offer.unitPrice, 1, price, numerator, denominator)
            or not commodity and BelowVendor(offer.total, offer.quantity, price, numerator, denominator)) then
            filtered[#filtered + 1] = offer
        end
    end
    return filtered
end

function A.HasFreshVendorAuctionBook(id)
    local book = A.priceBooks and A.priceBooks[id]
    if FreshBook(book, id) and book.vendorBookEpoch == vendorBookEpoch then return book end
end

function A.HasCheaperVendorBook(id, need, cap, allowExcess)
    if not A.HasUnlimitedVendor(id) then return false end
    local book = A.HasFreshVendorAuctionBook(id)
    if not book then return false end
    local offers = A.FilterVendorOffers(id, book.offers, book.commodity)
    if #offers == 0 then return false end
    local expiry = book.at + 30
    if need == nil then return true, expiry end
    cap = cap or math.huge
    if not A.Number(need) or need <= 0 or cap <= 0 then return false end
    local offer
    if book.commodity then offer = A.CommodityOffer(offers, need, cap)
    else offer = A.SelectStack(offers, need, cap, allowExcess) end
    if offer then return true, expiry end
    return false
end

function A.WatchVendorAuctionExpiry(at)
    if not at or not A.active or not (C_Timer and C_Timer.NewTimer)
        or vendorExpiry and vendorExpiry <= at then return end
    if vendorExpiryTimer then vendorExpiryTimer:Cancel() end
    vendorExpiry = at
    vendorExpiryTimer = C_Timer.NewTimer(math.max(0, at - GetTime()), function()
        vendorExpiryTimer, vendorExpiry = nil, nil
        if A.active and A.UpdateUI then A.UpdateUI() end
    end)
end

function A.InvalidateVendorAuctionBooks(closed)
    closedVendorBookEpoch = closed == true and vendorBookEpoch or nil
    vendorBookEpoch = vendorBookEpoch + 1
    if A.vendorRowsExpiry then A.vendorRowsExpiry = 0 end
    if vendorExpiryTimer then vendorExpiryTimer:Cancel() end
    vendorExpiryTimer, vendorExpiry = nil, nil
end

-- Commodity unit prices are integer copper. Whole auction listings must keep
-- their exact fractional unit comparison through VendorOfferAllowed instead.
function A.CommodityVendorLimit(id, cap)
    if not A.HasUnlimitedVendor(id) then return cap end
    local price = A.VendorPrice(id)
    if not price then return 0 end
    local numerator, denominator = A.VendorTerms(id)
    local maximum = numerator and math.floor((numerator - 1) / denominator) or math.ceil(price) - 1
    return math.min(cap or math.huge, math.max(0, maximum))
end

function A.MarketPrice(id)
    local book = A.priceBooks and A.priceBooks[id]
    if FreshBook(book, id) and book.minPrice then return book.minPrice, "live" end
    local hint = hints[id]
    if hint and GetTime() - hint.at < 30 then return hint.price, "Auctionator" end
    local addon = Addon()
    local api = Field(Field(addon, "API"), "v1")
    local reader = Field(api, "GetAuctionPriceByItemID")
    if type(reader) ~= "function" then return end
    local ok, price = pcall(reader, "_FluxUI", id)
    price = ok and A.Number(price)
    hints[id] = { at = GetTime(), price = price and price > 0 and price or nil }
    return hints[id].price, "Auctionator"
end
-- Merchant decisions can retain the last qualified scan while walking
-- from the auction house. This cache never grants auction purchase authority.
function A.GetVendorAuctionCost(id, quantity, maxUnitPrice)
    if not A.Number(id) or id <= 0 or not A.Number(quantity) or quantity < 1 or quantity % 1 ~= 0 then return end
    local book = A.priceBooks and A.priceBooks[id]
    local at = book and A.Number(book.at)
    local age = at and GetTime() - at
    if book and book.itemID == id and age and age >= 0 and age < VENDOR_COMPARISON_LIFETIME
        and (book.vendorBookEpoch == vendorBookEpoch or not A.houseOpen
            and closedVendorBookEpoch ~= nil and book.vendorBookEpoch == closedVendorBookEpoch) then
        local cap = maxUnitPrice or A.PriceLimit(id)
        if cap <= 0 then return nil, true end
        local allowExcess = A.AllowExcessStacks and A.AllowExcessStacks(id)
        local offers = {}
        for _, entry in ipairs(book.offers or {}) do
            if UsableOffer(id, entry, book.commodity) then offers[#offers + 1] = entry end
        end
        local basket = A.BookCost({ commodity = book.commodity, offers = offers }, quantity, cap, allowExcess)
        return basket and basket.cost, true
    end
end

function A.IsAuctionCheaperForVendor(offer, quantity)
    if type(offer) ~= "table" then return false end
    local id = A.Number(offer.itemID)
    local batchPrice, batchQty = A.Number(offer.bundlePrice), A.Number(offer.bundleSize)
    if not id or id <= 0 or not A.Number(quantity) or quantity < 1 or quantity % 1 ~= 0
        or not batchPrice or batchPrice <= 0 or not batchQty or batchQty <= 0 then return false end
    local vendorTotal = math.ceil(quantity * batchPrice / batchQty)
    local cap = A.PriceLimit(id)
    if cap <= 0 then return false end
    local total, observed = A.GetVendorAuctionCost(id, quantity, cap)
    if observed then return total ~= nil and total < vendorTotal end
    local policy = _G.Flux and _G.Flux.RestockPolicy
    local compare = policy and policy.IsAuctionCheaperForVendor
    if compare then
        local decision = compare(offer, quantity, cap < math.huge and cap or nil)
        if decision ~= nil then return decision == true end
    end
    local addon = Addon()
    local api = Field(Field(addon, "API"), "v1")
    local readAge, readPrice = Field(api, "GetAuctionAgeByItemID"), Field(api, "GetAuctionPriceByItemID")
    if type(readAge) ~= "function" or type(readPrice) ~= "function" then return false end
    local ok, seen = pcall(readAge, "_FluxUI", id)
    if not ok or A.Number(seen) ~= 0 then return false end
    local priced, price = pcall(readPrice, "_FluxUI", id)
    price = priced and A.Number(price) or nil
    return price ~= nil and price > 0 and price <= cap and math.ceil(price * quantity) < vendorTotal
end

function A.LoadMarketHints(rows)
    for _, row in ipairs(rows) do A.MarketPrice(row.itemID) end
end
function A.PublishPriceBook(book, skipAuctionator)
    if type(book) ~= "table" or not A.Number(book.itemID) or book.itemID <= 0 or book.itemID % 1 ~= 0 then return end
    local lowest, available = nil, 0
    for _, offer in ipairs(book.offers or {}) do
        local quantity = A.Number(offer.quantity)
        local cost = A.Number(book.commodity and offer.unitPrice or offer.total)
        if quantity and quantity > 0 and cost and cost > 0 then
            local unit = book.commodity and cost or cost / quantity
            -- Modern item groups still buy one copy per bid, but their market
            -- availability is the whole group reported by the native search.
            local stock = not book.commodity and A.Number(offer.availableQuantity) or nil
            stock = stock and stock >= 1 and stock % 1 == 0 and stock or quantity
            lowest, available = lowest and math.min(lowest, unit) or unit, available + stock
        end
    end
    book.minPrice, book.available, book.vendorBookEpoch = lowest, available, vendorBookEpoch
    A.priceBooks = A.priceBooks or {}
    A.priceBooks[book.itemID] = book
    if A.vendorRowsExpiry and A.HasUnlimitedVendor(book.itemID) then A.vendorRowsExpiry = 0 end
    if not lowest or skipAuctionator then return end -- do not overwrite a database with missing data
    local addon = Addon()
    local database = Field(addon, "Database")
    local writer = Field(database, "SetPrice")
    if type(writer) ~= "function" then return end
    -- No stable public writer exists in Auctionator345. Isolate its observed
    -- SetPrice contract here; preserve its own history/availability bookkeeping.
    local ok = pcall(writer, database, tostring(book.itemID), math.ceil(lowest), available)
    if ok then dirty = true; hints[book.itemID] = nil end
    A.auctionatorWriteAvailable = ok
end
function A.FlushAuctionatorPrices()
    if not dirty then return end
    dirty = false
    local addon = Addon()
    local bus = Field(addon, "EventBus")
    local source = Field(addon, A.legacy and "Search" or "IncrementalScan")
    local event = Field(Field(source, "Events"), "PricesProcessed")
    if type(bus) == "table" and type(bus.Fire) == "function" and type(event) == "string" then
        pcall(bus.Fire, bus, A, event)
    end
end
