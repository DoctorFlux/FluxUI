local export = setmetatable({FLUX_AH_FIXTURE_EXPORT = true}, {__index = _G})
local boot = assert(loadfile("tests/auction_restock.lua", "t", export))()
local checks = 0
local function check(ok, label)
    checks = checks + 1
    assert(ok, label)
end
local function mouseRelease(cell, script, button)
    cell:Fire("OnMouseDown", button)
    cell:Fire("OnMouseUp", button)
    cell:Fire(script, button)
end
local function cellFor(frame, id, job)
    for _, cell in ipairs(frame.cells) do
        local row = cell.row
        if row and row.itemID == id
            and (job and row.logistics and row.logistics.jobId == job or not job and not row.logistics) then return cell end
    end
end
local function prepare(A, row, authorize, observe)
    local request = {
        kind = "auction", itemID = row.itemID, quantity = row.quantity, jobId = row.jobId, id = row.id,
        planRevision = row.planRevision, groupRevision = row.groupRevision,
        maxUnitPrice = row.price, maxTotalPrice = row.price * row.quantity,
    }
    return A.PrepareLogistics(request, row.quantity, authorize, observe, true)
end
for _, legacy in ipairs({false, true}) do
    for _, tracking in ipairs({false, true}) do
        local A, st, env = boot(legacy, false, tracking)
        st.bags[100] = 10
        st.books = {
            [100] = {offers = {legacy and {quantity = 4, total = 220} or {quantity = 4, unitPrice = 55}}},
            [200] = {offers = {legacy and {quantity = 2, total = 120} or {quantity = 2, unitPrice = 60}}},
        }
        local first = {itemID = 100, quantity = 4, incoming = 0, jobId = 8, id = 1,
            planRevision = "original", groupRevision = "members:8,10", price = 60}
        local sameSKU = {itemID = 100, quantity = 0, incoming = 3, jobId = 9, id = 1, planRevision = "other", price = 30}
        local other = {itemID = 200, quantity = 2, incoming = 0, jobId = 8, id = 2, planRevision = "original", price = 70}
        local rows = {first, sameSKU, other}
        local calls, submitted, confirmed, projections = {}, {}, {}, 0
        local function select(row)
            calls[#calls + 1] = row
            return prepare(A, row, function(request, quantity)
                for _, current in ipairs(rows) do
                    if current.jobId == request.jobId and current.id == request.id
                        and current.planRevision == request.planRevision and current.itemID == request.itemID
                        and current.groupRevision == request.groupRevision then
                        return current.quantity >= quantity
                    end
                end
                return false
            end, function(event, receipt)
                if event == "submitted" then submitted[#submitted + 1] = receipt end
                if event == "confirmed" then
                    confirmed[#confirmed + 1] = receipt
                    for _, current in ipairs(rows) do
                        if current.jobId == receipt.jobId and current.id == receipt.id then
                            current.quantity = current.quantity - receipt.quantity
                            current.incoming = current.incoming + receipt.quantity
                            break
                        end
                    end
                    A.RefreshLogisticsRows()
                end
            end)
        end
        st.emit("AUCTION_HOUSE_SHOW"); A.Toggle(); st.drain()
        local frame = assert(A.frame)
        check(A.RegisterLogisticsRows({GetRows = function() projections = projections + 1; return rows end, Select = select}), "registers the optional provider")
        check(#A.GetRows(false) == 1 and cellFor(frame, 100) ~= nil and cellFor(frame, 100, 8) ~= nil
            and cellFor(frame, 100, 9) ~= nil and cellFor(frame, 200, 8) ~= nil, "same-SKU temporary rows coexist outside owner presets")
        local recorded = projections
        A.UpdateUI(); A.UpdateUI()
        check(projections == recorded, "ordinary owner paint reuses the published queue projection")
        local queued = cellFor(frame, 100, 8)
        check(queued._countStr:GetText() == "×4" and queued.route:GetText() == "Craft queue"
            and not queued._bankBtn:IsShown(), "queued cell displays missing units and has no bank editor")
        queued:Fire("OnClick", "RightButton")
        check(#calls == 0 and not queued.editBox:IsShown(), "queued target quantities cannot be edited here")
        queued._bankBtn:Fire("OnClick")
        check(#calls == 0, "a recycled bank control cannot mutate queued targets")
        queued:Fire("OnClick", "LeftButton")
        check(#calls == 1 and calls[1].jobId == 8 and not st.calls.quote and not st.calls.buyStack and not st.calls.buyItem,
            "selecting a temporary row only prepares its exact accepted job")
        check(not frame.noLimit:IsEnabled() and not frame.currencyGroup.gold:IsEnabled(), "accepted prices do not open editable preset controls")
        st.result()
        check(A.IsLogisticsPrimaryReady(first) and not A.IsLogisticsPrimaryReady(sameSKU)
            and frame.primary:IsEnabled(), "one ready offer belongs only to its job and exact row")
        first.groupRevision = "members:8,11"
        A.RefreshLogisticsRows()
        st.press(frame.primary)
        check(not A.IsLogisticsPrimaryReady(first) and #submitted == 0,
            "equal quantities and caps do not let replacement group members reuse the ready native offer")
        cellFor(frame, 100, 8):Fire("OnClick", "LeftButton")
        st.result()
        check(A.IsLogisticsPrimaryReady(first) and calls[#calls].groupRevision == first.groupRevision,
            "an explicit click prepares the new group's exact native offer")
        if not legacy then st.syncQuote, st.syncSuccess = {55, 220}, true end
        st.press(frame.primary)
        check(#submitted == 1 and submitted[1].jobId == 8 and submitted[1].itemID == 100
            and submitted[1].quantity == 4 and submitted[1].groupRevision == first.groupRevision,
            "the real primary button submits the approved group and reports its exact membership")
        if legacy then st.legacyReceipt() end
        A.RefreshLogisticsRows()
        local pending = cellFor(frame, 100, 8)
        check(#confirmed == 1 and pending and pending.row.logistics.quantity == 0
            and pending.incoming:GetText():find("4", 1, true) and not frame.primary:IsEnabled(), "confirmed auction mail stays visible until carried")
        st.press(frame.primary)
        check(#submitted == 1, "pending deliveries do not re-buy")
        table.remove(rows, 1)
        A.RefreshLogisticsRows()
        check(not cellFor(frame, 100, 8) and cellFor(frame, 100, 9) and cellFor(frame, 100), "only the specific carried row leaves")
        cellFor(frame, 200, 8):Fire("OnClick", "LeftButton")
        st.result()
        check(A.IsLogisticsPrimaryReady(other), "next exact queued row prepares in the same Restock session")
        other.quantity, other.incoming = 0, 2
        st.press(frame.primary)
        check(#submitted == 1 and not frame.primary:IsEnabled(), "unpainted provider change cannot buy the stale row")
        cellFor(frame, 100):Fire("OnClick", "LeftButton")
        check(frame.noLimit:IsEnabled() and not frame.logisticsChoice, "explicit preset selection restores the original editor")
        local before = #calls
        local moving = cellFor(frame, 100, 9)
        moving:Fire("OnMouseDown")
        sameSKU.planRevision = "replaced"
        A.RefreshLogisticsRows()
        moving:Fire("OnMouseUp")
        moving:Fire("OnClick", "LeftButton")
        check(#calls == before and not frame.logisticsChoice, "recycled row rejects a previous mouse capture")
        check(A.RegisterLogisticsRows(nil) and not cellFor(frame, 100, 9) and cellFor(frame, 100), "optional projection can be removed")
    end
end


for _, legacy in ipairs({false, true}) do
    local A, st = boot(legacy, false, false)
    st.bags[100] = 10
    st.books = {[200] = {offers = {legacy and {quantity = 2, total = 120} or {quantity = 2, unitPrice = 60}}}}
    local queued = {itemID = 200, quantity = 2, incoming = 0, jobId = 8, id = 2,
        planRevision = "initial", price = 70}
    local selected, submitted = 0, 0
    st.emit("AUCTION_HOUSE_SHOW"); A.Toggle(); st.drain()
    check(A.RegisterLogisticsRows({GetRows = function() return {queued} end, Select = function(row)
        selected = selected + 1
        return prepare(A, row, function(request)
            return request.planRevision == queued.planRevision and queued.quantity > 0
        end, function(event, receipt)
            if event == "submitted" then
                check(receipt.jobId == queued.jobId and receipt.id == queued.id and receipt.itemID == queued.itemID,
                    "queued double-click submits only the expected job, requirement and item")
                submitted = submitted + 1
            end
        end)
    end}), "registers a queued target for exact-cell double-click")
    local frame = A.frame
    local cell = cellFor(frame, queued.itemID, queued.jobId)
    mouseRelease(cell, "OnClick", "LeftButton")
    local search = A.search
    mouseRelease(cell, "OnDoubleClick", "LeftButton")
    check(search and A.search == search and selected >= 1 and submitted == 0
        and not st.calls.quote and not st.calls.buyStack,
        "cold queued double-click prepares its row without submitting")
    st.result()
    check(A.IsLogisticsPrimaryReady(queued), "cold queued target becomes ready after the modeled result")
    mouseRelease(cell, "OnClick", "LeftButton")
    queued.planRevision = "revised"
    mouseRelease(cell, "OnDoubleClick", "LeftButton")
    check(submitted == 0 and not st.calls.quote and not st.calls.buyStack,
        "a queued double-click revalidates an unpainted plan revision")
    A.RefreshLogisticsRows()
    cell = cellFor(frame, queued.itemID, queued.jobId)
    mouseRelease(cell, "OnClick", "LeftButton")
    st.result()
    check(A.IsLogisticsPrimaryReady(queued), "a fresh queued selection prepares the revised requirement")
    if not legacy then st.syncQuote, st.syncSuccess = {60, 120}, true end
    mouseRelease(cell, "OnClick", "LeftButton")
    st.hardware, st.origin = true, cell
    mouseRelease(cell, "OnDoubleClick", "LeftButton")
    st.hardware, st.origin = false, nil
    check(submitted == 1, "a warm queued double-click submits the exact ready offer once")
end

for _, legacy in ipairs({false, true}) do
    local A, st = boot(legacy, false, false)
    local rune, pendingRune = 17031, 17032
    st.bags[100] = 10
    st.settings.merchantSources = {
        [rune] = {unlimited = true, unitPrice = 10},
        [pendingRune] = {unlimited = true, unitPrice = 10},
    }
    st.books = {[rune] = {offers = {legacy and {quantity = 10, total = 80} or {quantity = 10, unitPrice = 8}}}}
    local queued = {itemID = rune, quantity = 10, incoming = 0, jobId = 8, id = 1,
        planRevision = "live-vendor", price = 7}
    local pending = {itemID = pendingRune, quantity = 0, incoming = 2, jobId = 8, id = 2,
        planRevision = "pending-vendor", price = 7}
    local selected, submissions = 0, 0
    local function Authorize() return true end
    local function Observe(event) if event == "submitted" then submissions = submissions + 1 end end
    st.emit("AUCTION_HOUSE_SHOW"); A.Toggle(); st.drain()
    check(A.RegisterLogisticsRows({GetRows = function() return {queued, pending} end, Select = function(row)
        selected = selected + 1
        return prepare(A, row, Authorize, Observe)
    end}), "registers both offered and incoming vendor queue rows")
    local frame = assert(A.frame)
    check(not cellFor(frame, rune, 8) and not cellFor(frame, pendingRune, 8),
        "queue projections and incoming mail alone cannot add vendor rows to the AH list")
    local order = {itemID = rune, quantity = 10, jobId = 8, id = 1, planRevision = queued.planRevision, price = 12}
    check(prepare(A, order, Authorize, Observe), "the separate Shopping List route can still look for a vendor item")
    st.result()
    check(cellFor(frame, rune, 8) and not cellFor(frame, pendingRune, 8) and frame.primary:IsEnabled(),
        "an exact cheaper native quote admits its vendor row above an older display estimate")
    st.settings.merchantSources[rune].unitPrice = 8
    st.press(frame.primary)
    check(submissions == 0 and selected == 0 and not cellFor(frame, rune, 8),
        "an unpainted equal vendor price cannot act on, search, or keep showing its old row")
end

do
    local A, st = boot(false, false, false)
    local rune = 17031
    st.settings.merchantSources = {[rune] = {unlimited = true, unitPrice = 10}}
    st.entries = {{itemID = rune, target = 10, name = "Rune", restockSource = "spellReagent"}}
    st.books = {[rune] = {offers = {{quantity = 10, unitPrice = 8}}}}
    st.emit("AUCTION_HOUSE_SHOW"); A.Toggle(); st.drain()
    check(A.offer and A.offer.itemID == rune and A.frame.primary:GetText():find("10", 1, true),
        "the standalone native vendor-discount quote shows the actual offered amount")
    local previous = A.frame.primary:GetText()
    st.advance(30)
    check(not cellFor(A.frame, rune) and A.frame.primary:GetText() ~= previous,
        "vendor evidence expiry retires both the standalone row and its Buy caption")
end

for _, legacy in ipairs({false, true}) do
    local A, st = boot(legacy, false, false)
    st.books = {
        [100] = {offers = {legacy and {quantity = 2, total = 20} or {quantity = 2, unitPrice = 10}}},
        [101] = {offers = {legacy and {quantity = 1, total = 30} or {quantity = 1, unitPrice = 30}}},
    }
    st.emit("AUCTION_HOUSE_SHOW"); A.Toggle(); st.result()
    check(A.active and A.offer and A.state == "ready", "initial standalone offer is ready and unsubmitted")
    local result, calls = nil, 0
    check(A.ScanLogisticsBooks({101}, function(books) result, calls = books, calls + 1 end),
        "explicit depth can replace an ordinary ready offer")
    check(A.state == "searching" and not A.offer, "unsubmitted owner offer is cleared before a new native search")
    st.press(A.frame.primary)
    check(not st.calls.quote and not st.calls.buyStack, "an in-progress replacement scan cannot submit the old listing")
    st.result()
    check(calls == 1 and result[101] and result[101].complete, "read-only depth publishes after replacing a ready offer")
end
print(("Temporary queued auction targets: %d focused actual-owner checks passed."):format(checks))
