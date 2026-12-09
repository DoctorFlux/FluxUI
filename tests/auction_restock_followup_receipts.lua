-- The actual Followup receipt and paint owner under mocked native contexts.
local root = os.getenv("FLUX_AH_ROOT") or "."
local export = setmetatable({ FLUX_FOLLOWUP_FIXTURE_EXPORT = true }, { __index = _G })
local chunk = assert(loadfile(root .. "/tests/auction_restock_followup.lua", "t", export))
if setfenv then setfenv(chunk, export) end
local fixture = chunk()
local checks = 0
local function check(value, label)
    checks = checks + 1
    assert(value, label)
end

for _, legacy in ipairs({true, false}) do
    local A, st, _, F = fixture(legacy, "ready")
    local incoming, observed, network, revision = {}, {}, {}, nil
    local incomingReads, paints, notifications, auctionPaints = 0, 0, 0, 0
    local paint = F.Paint
    F.Paint = function(state)
        paints = paints + 1
        paint(state)
    end
    A.UpdateUI = function() auctionPaints = auctionPaints + 1 end
    st.flux.Mail = {
        IsRestockContextOpen = function() return st.mailboxOpen end,
        CanTakeRestockItems = function(companion) return companion == true end,
        NotifyRestockTargetsChanged = function() notifications = notifications + 1 end,
    }
    check(F.RegisterLogisticsCraft({
        GetReady = function() end,
        Process = function() error("receipt refresh cannot dispatch crafting") end,
        GetIncoming = function() incomingReads = incomingReads + 1; return incoming end,
        GetObservedMail = function() return observed end,
        GetMailPlanRevision = function() return revision end,
        GetNetworkIncoming = function() return network end,
    }), "registers the actual owner for conditional receipt refresh")
    local function expectPaint(refresh, count, label)
        local before, reads = paints, incomingReads
        refresh()
        check(paints - before == count, label)
        check(incomingReads - reads == 1, "every refresh synchronously samples current provider receipts")
    end
    local conditional = F.RefreshLogisticsIfChanged
    check(type(conditional) == "function", "the owner exposes a conditional receipt refresh")
    expectPaint(conditional, 0, "unchanged background receipts skip the duplicate HUD paint")
    expectPaint(F.RefreshLogistics, 1, "the ordinary API continues to paint unchanged state")
    check(notifications == 0 and auctionPaints == 0, "unchanged reads do not wake mailbox or Auction House views")

    observed[700] = 1
    expectPaint(conditional, 1, "an observed-mail change repaints without a paid receipt change")
    revision = "new-exact-mail-plan"
    expectPaint(conditional, 1, "an exact mail plan revision change repaints on its own")
    check(notifications == 2, "observed mail and its revision each notify the existing mailbox owner")
    network[701] = 3
    expectPaint(conditional, 1, "changing companion network coverage repaints the HUD")
    check(F.GetNetworkIncoming(701) == 3 and auctionPaints == 1 and notifications == 2,
        "network coverage updates the auction view without invalidating the mailbox plan")
    expectPaint(conditional, 0, "unchanged nonempty maps also skip the duplicate HUD paint")

    incoming[700] = 2
    expectPaint(conditional, 1, "new paid receipts repaint the closed-mailbox reminder")
    check(st.painted.companionMail and st.painted.items[700] == 2 and not st.painted.canAct,
        "the closed mailbox paints the passive two-item reminder")
    st.mailboxOpen = true
    expectPaint(conditional, 1, "an open native context still repaints unchanged receipt maps")
    check(st.painted.contextOpen and st.painted.canAct,
        "the open mailbox's paint publishes an actionable collection state")
    F.LogisticsMailTaken(700, 2)
    check(not F.GetMailItems(true)[700], "the taken quantity is held out while the receipt settles")
    st.mailboxOpen = false

    incoming[700], observed[700] = nil, nil
    expectPaint(conditional, 1, "the closed mailbox still observes and paints carried settlement")
    check(not F.GetMailItems(true)[700] and not st.painted, "the settled old receipt retires its reminder")
    incoming[700] = 2
    expectPaint(conditional, 1, "the next same-ID receipt repaints instead of inheriting the old take")
    check(F.GetMailItems(true)[700] == 2 and st.painted.companionMail and st.painted.items[700] == 2
        and not st.painted.canAct, "the zero sample retired the offset before the replacement receipt arrived")
    check(notifications == 5 and auctionPaints == 1,
        "three paid receipt transitions notify mail once each without repeating an unchanged auction paint")
end

print(("Companion Followup receipts: %d checks passed across modern and legacy owner models"):format(checks))
