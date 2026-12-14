local _, ns = ...
local FC = ns.MailStorageContext
local Flux = ns.Flux
if not FC.MailStorage then return end

local relayPublisher
local accountAction, goldAction = "account-storage-transfer", "gold-restock"

local function resumeAction(id)
    local account = Flux and Flux.AccountInventory
    if id == accountAction and account and account.ReviewStorageTransferPlan then account.ReviewStorageTransferPlan() end
    if id == goldAction and FC.MailStorage.PreparePendingGoldRestock then FC.MailStorage.PreparePendingGoldRestock() end
end

local function relayFollowupRow(row)
    local labels = FC.L.mailStorageRelayFollowup
    local label, help
    if row.phase == "visit-alt" then
        if row.confirmedSent then
            label, help = labels.visit, labels.visitHelp
        else
            label, help = labels.check, labels.unconfirmedHelp
        end
        return {label = label:format(row.alt), help = help:format(row.alt, row.home)}
    elseif row.phase == "relay" then
        if row.active then
            local label = labels.relayActive or "Mail relay queued for %s"
            local help = labels.relayActiveHelp or "Your mailbox is open. FluxUI will collect and forward the queued parcels to %s automatically."
            return {label = label:format(row.home), help = help:format(row.home)}
        end
        return {label = labels.relay:format(row.home), help = labels.relayHelp:format(row.home)}
    elseif row.phase == "retry" then
        return {label = labels.waiting or "Mail relay waiting",
            help = labels.waitingHelp or "Keep the mailbox open. FluxUI will continue when the relay is ready."}
    elseif row.phase == "waiting" then
        return {label = labels.waiting, help = row.waitReason or labels.waitingHelp}
    elseif row.phase == "home" then
        return {label = labels.home:format(row.home), help = labels.homeHelp:format(row.home)}
    elseif row.phase == "return-expected" then
        return {label = labels.check:format(row.home), help = labels.returnHelp:format(row.home)}
    elseif row.phase == "resend" then
        return {label = labels.resend:format(row.alt), help = labels.resendHelp:format(row.home, row.alt)}
    end
end

local function publishMailStorageRelays(force)
    local auction = _G.FluxAuctionRestock
    local followup = auction and auction.Followup
    local publish = followup and followup.SetStorageRelayActions
    if not publish or not force and relayPublisher == publish then return end
    local storage = FC.MailStorage
    if not storage or not storage.GetRelayActions then return end
    local actions = {}
    for _, row in ipairs(storage.GetRelayActions() or {}) do
        actions[#actions + 1] = relayFollowupRow(row)
    end
    local account = Flux and Flux.AccountInventory
    local resume
    if account and account.GetStorageTransferPlan then
        local plan, index, sending, unresolved, _, _, reviewable = account.GetStorageTransferPlan()
        if plan then
            local parcel = plan.parcels[index]
            local waiting = account.GetQueuedStorageTransferCount and account.GetQueuedStorageTransferCount() or 0
            local issue = not sending and not unresolved and account.GetStorageTransferIssue
                and account.GetStorageTransferIssue(plan, index)
            local mail = Flux.Mail
            local canResume = reviewable or not sending and (not issue or storage.IsOpen and storage.IsOpen()) or false
            local issueHelp
            if issue then
                issueHelp = mail and mail.GetStorageTransferIssueText and mail.GetStorageTransferIssueText(issue)
                    or "Review the remaining parcels in Transfers."
                if not canResume then issueHelp = "Visit a mailbox to review the remaining parcels." end
            end
            if canResume then resume = resumeAction end
            local label = issue and ("Review remaining parcels to %s"):format(parcel.recipient)
                or ("Storage parcel %d of %d to %s"):format(index, #plan.parcels, parcel.recipient)
            if waiting > 0 then label = label .. (" · %d waiting"):format(waiting) end
            actions[#actions + 1] = {
                id = accountAction,
                label = label,
                help = reviewable and "Check the recipient’s inbox. Review this parcel to continue with the rest of the batch."
                    or unresolved and "The last send has no confirmation. Check the recipient mailbox for this parcel."
                    or sending and "Waiting for the mailbox to confirm the send."
                    or issueHelp or "Open Send Mail and review this parcel from the current transfer plan.",
                canResume = canResume,
            }
        end
    end
    if storage.GetPendingGoldRestock then
        local plan, waiting, donor, inTransit, training = storage.GetPendingGoldRestock()
        if plan then
            local canResume = storage.IsOpen()
            if canResume then resume = resumeAction end
            actions[#actions + 1] = {
                id = goldAction,
                label = (plan.target and "Gold top-up for %s" or "Send excess gold to %s"):format(plan.name),
                help = canResume and "Open a gold-only draft and review it before sending."
                    or "Visit a mailbox to send the gold.",
                canResume = canResume,
            }
        end
        if waiting then
            actions[#actions + 1] = {
                label = inTransit and "Check mailbox for your gold top-up"
                    or training and (donor and ("Training gold requested from %s"):format(donor) or "Training gold requested")
                    or donor and ("Gold requested from %s"):format(donor) or "Gold top-up requested",
                help = inTransit and "A Gold banker sent your top-up. Collect it from the inbox when it arrives."
                    or donor and "Visit a mailbox on the Gold banker to send the top-up."
                    or "Assign an eligible Gold banker in character assignments.",
            }
        end
    end
    relayPublisher = publish
    publish(actions, resume)
end

if FC.On then
    FC:On("MAIL_STORAGE_RELAY_CHANGED", function() publishMailStorageRelays(true) end)
    FC:On("ACCOUNT_STORAGE_TRANSFER_CHANGED", function() publishMailStorageRelays(true) end)
    FC:On("GOLD_RESTOCK_CHANGED", function() publishMailStorageRelays(true) end)
end

local function updateGoldActions()
    local account = Flux and Flux.AccountInventory
    if account and account.ObserveGoldRestockBalance and GetMoney then
        account.ObserveGoldRestockBalance(GetMoney())
    end
    publishMailStorageRelays(true)
end
if Flux and Flux.Events and Flux.Events.Register then
    Flux.Events.Register("PLAYER_MONEY", updateGoldActions)
end
FC:On("READY", updateGoldActions)
