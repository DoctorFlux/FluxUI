# Built-in mail work

Approve a managed transfer from Account Inventory. If a batch already owns the transfer queue, the newly approved batch appears under **Transfers → Waiting transfers**. The mailbox and standalone Inventory menus support Inspect and Cancel. Pending shows the active parcel and the waiting count. When the current batch finishes or is released, the earlier waiting plan becomes ready for explicit preparation. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---approved-transfer-queue-and-vendor-acquisition-receipts)

Under **Transfers → Logistics**, choose the action for an accepted shipment on the character you are playing. **Prepare** stages Blizzard’s composer and keeps the Logistics page available for **Send**. **Collect** and **Check** use the recorded receipt, and the worker revalidates the selected order when you click. Ordinary queued and tracked outgoing drafts each keep ownership of the composer through dispatch. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---responsive-mailframe-and-logistics-actions)

While TradeSkillMaster’s Mailing UI is visible, Flux gives it ownership and restores Blizzard’s MailFrame layout. Flux sending, collection and bag attachment actions respect the current owner. When TSM yields the mailbox, Flux restores the selected presentation and checks deferred work. This uses TSM 4.15.12’s public Mailing UI visibility contract. Native coexistence still needs in-game verification.

The expanded Inbox and Send pages share the same compact footprint. When the footprint cannot fit at the scale floor, the mailbox temporarily uses Blizzard’s presentation and retains the saved mode and draft. A queued draft can resume when Expanded Mail fits again. Display and scale changes recheck the viewport. The compact side panel needs enough space to fit its fixed controls. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---tracked-stock-costs-and-mailbox-ownership) [Client evidence](CLIENT_VALIDATION.md#12-december-2026---tracked-stock-costs-and-mailbox-ownership)

Native mail interaction events and the legacy mailbox events share the open and close paths for the expanded view, transit observer, inbox snapshots, and Mail Storage. Duplicate open signals preserve the current view and work. Close invalidates the inbox and stops draft or scan work tied to that visit.


The first qualified inbox observation refreshes Account Inventory even when the sent quantity is unchanged. The ordinary-mail update replaces the sent overlay for those items. Repeated identical inbox observations leave the display alone.


When ordinary mails have the same subject and sender, Account Inventory assigns exact attachment quantities first. A smaller observed envelope can coexist with a larger send that is still outside the loaded inbox.


On clients with the native command gate, a whole-envelope pickup of returned tracked mail can reopen the verified sender-side orders. Returned materials go back to the sender's bags and keep the original recipient demand outstanding.


Manual tracked attachment receipts support both the native attachment array and its named controls. Flux rechecks the available buttons when Blizzard's mailbox module loads. Blizzard still handles the pickup click.


The native inbox autoloot modifier can collect a tracked inbound parcel and settle its order receipts on clients with a native command gate. Confirmed partial pickups leave the other attachments outstanding. Use the existing tracked collection action for managed collection.


When FluxLogistics is ready and has a tracked-mail transport, choose Tracked logistics deliveries from the Open All arrow's Collect only submenu. FluxLogistics checks its existing tracked inbound orders and confirms each pickup using its receipt workflow. A running inbox batch keeps ownership of its native commands.


In the attachment browser, select an item category to use Collect category, or open a grouped item to use Collect this item. The action covers all eligible results matching the current search. Right-click item slots to collect a smaller marked selection. An unresolved pickup directs the same button to Review collection.


Choose Expires within 3 days from the Open All arrow's Collect only submenu to collect eligible money and attachments. It uses the Inbox browser's three-day cutoff and rechecks the envelope before taking its contents.


The Open All arrow's Collect only submenu opens a single pickup job for gold, sale proceeds, purchases or returned listings. Auction invoices identify sales and purchases when available. Localized subjects provide the fallback and identify cancelled or expired listings. Outbid refunds are collected by Gold. Scoped collection rechecks the envelope and keeps the existing C.O.D., GM, disenchant shipment and Mail Storage exclusions.


When the native failure names an item and FluxUI can match it to the active retrieval, Open All leaves that item ID in the inbox for the rest of the batch and collects other eligible items. The regular confirmation timeout covers failures without a qualified item ID. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-rejected-attachments)


While Open All is active, its arrow menu shows how many loaded messages have been checked. Pause lets the current pickup confirm and holds further takes. Resume rebuilds the filtered list with current mailbox indices. The primary button still cancels immediately. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-pause-and-resume)


Open All can continue across inbox overflow after collection leaves room for more rows. Blizzard's update publishes the next set of envelopes, then FluxUI builds a fresh filtered list. The worker stops at its deadline if the next page is unavailable. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-inbox-overflow)


Open All rechecks remaining native slots after a partial pickup, including when the current header already reports zero attachments. The worker keeps one native command in flight while readable slots still show the previous contents. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-early-empty-header)


An explicit routed review lists the selected quantities left behind and can stage the eligible portion after confirmation. A fully excluded selection leaves the draft empty and lists the reasons in chat.


Recipient collection estimates use the selected mailbox provider's stored attachments, including any delivery estimates already in its cache. Expired and money-only rows do not consume estimated item slots. A visit to the recipient mailbox can refresh the recorded facts. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---recipient-mail-collection-capacity)


Closing the mailbox or reloading clears the unsent expanded draft queue. A parcel already submitted and awaiting confirmation appears as Unverified in Transfers history. An acknowledgement in the same session promotes the receipt. An exact recipient observation can update the receipt after reload where the parcel carries a supported reference.


Open **Transfers → Route options** to route queued stacks to **General banker**, to **Stockpile**, or to preview **Send excess**. General banker uses the assigned general bankers. Stockpile uses its policies and configured overflow, or item and category assignments to stockpile characters. **Route queued stacks** continues to review the default mixed route. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---banker-and-stockpile-route-presets)

Choose **Send excess** in Transfers to preview only the items above your current restock targets within the queued selection. Exact targets are kept first. Compatible stacks share the applicable tier allowance, and the final stack can be split. Configured charge-based items stay in your bags. Bank stock counts only when the bank is open and the rule includes it. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---send-excess-from-the-mail-queue)

Choose **Change recipient** in a storage transfer preview to redirect one recipient group to an eligible account character. For mixed routes, select the group first. The revised preview preserves other recipients and requires explicit acceptance. The confirmation action uses the third button on the existing Blizzard dialog. [Blizzard StaticPopup source](https://raw.githubusercontent.com/Gethe/wow-ui-source/live/Interface/AddOns/Blizzard_StaticPopup/StaticPopup.lua) · [Client evidence](CLIENT_VALIDATION.md#12-december-2026---reviewed-storage-recipient-override)

With only virtual stacks selected, open Transfers and choose **Route queued stacks** to use existing storage assignments. The preview shows destination summaries and prints every recipient's item quantities, route reasons, observed space, quoted postage and attributed cost in chat. Accept to stage the first parcel for review. A changed or blocked selection stays queued. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mailbox-queued-storage-routing)

When every attachment is queued, enter a recipient in **To** and click **Send** to start a normal batch. The alt list can also start the batch and choose Mail Storage. If an attachment is already in the native draft, **Send** uses the original native control and overflow continues after confirmation. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---typed-recipient-virtual-send)

With every stack queued, select an alt in Normal Mail to use the subject, message and gold from Send Mail. The first parcel carries the message and gold. Follow-ups repeat the authored subject. A conflicting recipient, C.O.D. or a known postage shortfall leaves the queued selection available. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---virtual-mail-batch-composition)

For a normal Send with queued stacks, the initial native parcel carries the message body and any attached gold. Automatic follow-up parcels use the captured subject where available. If the first parcel used C.O.D., open Transfers and review the remaining parcels before sending separately. When edits pause a staged follow-up, review it and use native Send. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---ordinary-mail-batch-composition)

An offline character appears in Mail Storage only while the saved view contains eligible stored attachments. If the selected character's last parcel expires, the embedded page returns to My Mail Storage and the standalone viewer selects the next stocked character. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---offline-mail-storage-expiry)

A portable parcel whose validated ID conflicts with the journal stays in the native inbox for manual review. Open All, Select and managed pickups skip it. The original matching parcel stays available in Mail Storage. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---portable-mail-id-conflicts)

On inbox scan, portable Mail Storage recovery checks the roster before enabling automation. Parcels remain in the inbox while the origin is unverified. A later eligible observation can resume the same relay. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---portable-mail-recovery-scope)

The Mail Storage recipient list and self-relay check retain explicit out-of-account, unverified and Self-Found restrictions from the character roster. Prior login confirms ownership when the provider supplies no ownership evidence. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mail-relay-recipient-scope)

The self-relay's native send confirmation holds the original acquisition lots in the FluxUI ledger. Sorted and split return parcels carry a local quantity manifest for matching pickups. Returning a relay delivery for renewal keeps that envelope intact so the manifest remains valid. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-cost-custody)

FluxLogistics hands a managed storage attachment to the FluxUI pickup owner. On confirmation, the cost ledger carries forward matching costs after observing the attachment change and bag increase. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---managed-storage-pickup-cost)

For **Renew**, Flux totals the stacks in confirmed returns by original sender. It checks the original sender's last observed balance before mailing the shortfall. The original sender collects the matching gold before resending. If the character returning the items cannot afford the funding mail, the next mailbox visit can retry it. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-renewal-postage)

Opening Speed controls the minimum interval between managed auction, craft and requested mail pickups and relay actions. At 0.00 the worker resumes as soon as the client and receipt checks allow. A verified storage pickup wakes the existing worker. Rejected or unconfirmed native actions retain their recovery waits. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-mail-pickup-cadence)

In Account Inventory, **All Items** includes **Normal mail**, **Mail Storage** and **Sent / in transit**. A confirmed alt send is visible while the destination is offline. Opening the recipient inbox updates delivery and pickup, while the self-relay uses the storage parcel identity on both legs. Use the source filter or item details to inspect where the items are located. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---confirmed-item-mail-in-account-inventory)

A confirmed gold send debits the sender for the money and postage. The account total excludes the money until FluxUI observes it in the recipient's inbox or wallet. Collection moves the observed balance into the wallet once. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-gold-excludes-transit)

**Send to myself via an alt** budgets postage for the native draft and the entire queued selection. If the relay alt needs a top-up, Flux sends a separate gold-only mail as soon as the first outgoing parcel is confirmed and the draft clears. The alt waits for the matching gold, collects it, then forwards the items. A sender shortfall leaves the draft available. A newly observed shortfall can be funded when the original sender next opens a mailbox. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-postage-funding)

The mailbox Inventory tab can remain visible while Bank, Mail or All Characters opens standalone Flux Account Inventory. Closing either viewer leaves the other visible. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---concurrent-account-inventory-views)

The bag Mail shortcut opens Flux Account Inventory filtered to the displayed character's observed inbox attachments. The mailbox Inventory tab uses the same item viewer. With FluxLogistics loaded, confirmed order parcels in **Transfers → History** can open the matching crafting order in the History pane. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-bag-bank-and-mail-inventory)

Open All checks the remaining native attachment slots after each command, so the final mail can finish when its header attachment count lags. Near the free-slot reserve, eligible items may still fit in an existing matching stack. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---open-all-final-multi-attachment-mail)

Open a confirmed parcel in **Transfers → History** to see a recorded stockpile route. **Open stockpile policy** opens the current policy for that item variant when FluxLogistics has it available. Sender details show the acquisition cost actually moved into transit. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-policy-links-in-mail-history)

In **Transfers → History**, search by sender or recipient, item name or identity, or a date in YYYY-MM-DD format. Use **Filters** to narrow matches by status, delivery type and recent date range. Multiple search terms can match different fields of a parcel. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-and-transfer-history-filters)

Taking an item from the opened-message reader removes it from the grid and refreshes the attachment count. Remaining tiles continue to use their original native mail slots. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---open-mail-attachment-refresh)

Mail Storage puts **Storage character** and **Options** in the mailbox header, with search above the item grid. Its native item tooltips include stack and expiry details. The tab appears when the current character has stored mail. Open Transfers from **Options** on Mail Storage or Account Inventory. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---compact-mail-storage-pane)

Send gold automatically submits a verified FluxUI gold-only draft through the native Send button even when an empty inbox has no update. If the native client requests confirmation, its own confirmation remains active. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---automatic-training-gold-and-mail-submission)

The delivery journal records each confirmed gold send. Partial inbox scans preserve unresolved deliveries for reconciliation. Account totals use only observed inbox cash and wallets. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-gold-excludes-transit)

Storage and normal mail choices share the account exchange policy. Retail account-bound-only routes require a qualifying draft, and money transfers always require the ordinary mail route. The client still validates every physical send. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---client-aware-account-inventory-and-gold)

Pending shows gold that can be sent, requests that need a banker mailbox visit, and confirmed top-ups ready to check in the inbox. With automation disabled, clicking an available Pending gold action opens a native draft for review. Automatic sending attempts one parcel per mailbox visit. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---pending-gold-and-temporary-limits)

While expanded Send Mail is open and QuickAttach is enabled, Ctrl+Shift+right-click a bag stack to add the matching item variant from carried bags. Available slots in the current draft fill first, and remaining eligible stacks appear in the existing queue. Review the attachments and send normally. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---attach-matching-mail-stacks)

The recipient heading and search sit higher in the Send Mail sidebar. Recipient tooltips display the wallet amount with Blizzard coin icons. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-spacing-and-coin-balances)

Draft review uses the native price of a verified staged parcel or a qualified estimate. If the mailbox is closed or the client presents a different pricing schedule, open Send Mail and review the native parcel price. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-transfer-review-and-routing)

The mailbox inventory pane uses the shared craft queue and wallet status. At the tested 260-by-370 pane size the grid fits six columns and eight rows. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-craft-queues-and-gold)

Send Mail offers Fund postage only for observed relay or crafting shortfalls. Balance gold is a separate conditional action. Both prepare an ordinary gold-only draft and use Blizzard's final Send action. Pending top-ups suppress repeats until qualified wallet evidence, explicit send failure or mail expiration. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---gold-restock-and-contextual-postage)

Craft tiles in Account Inventory show available cooldown observations for their listed crafter. Stock requests and recipe clicks keep their existing behavior. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-craft-cooldowns)

Use Send gold beside the recipient search to fund an alt. Start from a blank draft, choose a verified character and enter copper. A shortfall is suggested for the chosen self-relay alt and for eligible outbound crafting orders. Prepared FluxLogistics batches use their known attachment count. Unpacked work is estimated at one slot per required shipment. Offline balances are last observed. The player confirms through native Send. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---recipient-balances-and-postage-funding)

Review collection compares the saved pre-action envelope and its exact attachments with a fully loaded inbox. It remains read-only. Check bags or gold before acknowledging an attempt with uncertain results. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---interrupted-inbox-review)

Native bags, the bank and Baganator use the same inventory data, item actions and filters through a resizable bag-style viewer. Bank launchers start with the Bank source selected. Baganator supplies the window skin when its adapter supports the available frame template. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-bag-and-bank-account-inventory)

The **All characters** and **All items** menus share the mailbox header. Search stretches across the row below, next to **Options**. Open Character Assignments and reset active scope filters from Options. Refresh sits to the left of the mailbox footer tabs. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-inventory-controls)

Normal Mail and Mail Storage use native buttons with a gold marker for the active delivery mode. Hover a skill or role icon to see its name and assignment purpose. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---recipient-skill-row-and-delivery-buttons)

Account Inventory reads recipes from FluxLogistics regardless of the bag UI. The mailbox defaults to showing recipes with stock and uses the same item grid for both. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---crafts-in-mailbox-inventory)

The recipients pane uses icons for the two primary professions. Hover shows their names and typing a profession name still filters the roster. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-primary-profession-icons)

The embedded Account Inventory and standalone viewer share request counters and the Crafts source. The mailbox displays 40-unit icons and sizes the row to the available width. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-request-counts)

In expanded Send Mail the upper-left group contains the native compose fields and postage. The upper-right group contains Normal Mail and Mail Storage. Recipient rows size to their available character details. Main Fisher, Main Cook and Main First Aid assignments appear as badges with descriptions.


The pinned current-character card previews **Myself via an alt** on hover. Left-click sends through the selected relay and right-click opens assignments. The shared batch path keeps the selected relay on each parcel. Recipient cards show observed levels, primary professions and role badges.

Opening a message in expanded Inbox shows the fitted Open Mail pane on the right. The Blizzard letter and invoice renderer stays inside its body, above the Flux attachment grid. Item, money and envelope actions use the original mail controls. A presentation switch keeps the message open and restores its native layout when returning to Native Mail.

The expanded mailbox puts **Native Mail** in its title bar. The switch restores each session's native dimensions and control anchors before refreshing the visible Blizzard tab. **Back to Flux Mail** follows that tab.

## Complete mailbox overhaul scope

The expanded mailbox window, physical sending and receiving, parcel recovery, history and Mail Storage belong to `_FluxUI`. FluxLogistics supplies accepted order identities, material requirements, reservations and planning. Normal mail and storage must work with the companion disabled.

Use the Blizzard Inbox and Send Mail tabs in the same expanded MailFrame. Both pages fit the available viewport using a shared scale. Send Mail shows a single scrollable attachment strip, the native postage line and a compact **Recipients** sidebar. When the current character has no Mail Storage, Inbox shows **Account Inventory** with **All characters** and **All inventory** as its default filters. **Mail Storage → Transfers** remains available for parcel recovery, cancellation and History. History includes qualified received and returned account transfers with their attributed acquisition costs when available.

Open **Assignments** from Mail Storage or Account Inventory. Use **Characters** to find a character, **Roles** to toggle assignments such as Disenchanter, and **Item types** to make the character a primary or fallback destination or remove their assignment. Right-click a Send Mail recipient to edit that alt. **Myself via an alt** and **My assignments** sit at the upper right of the compose header. Recipient rows show class-colored names and assignment badges. Search matches names, roles, groups and storage categories. Hover a row or badge for delivery eligibility and assignment details. The list includes characters eligible for at least one available delivery mode. Normal Mail is the default and the mail profile remembers changes to it. Newly created native item-type rules have lower priority than standard custom categories. Changes use the shared Account Inventory character profiles and routing rules. [Item class and subtype reference](https://warcraft.wiki.gg/wiki/ItemType)

| Requirement | Current implementation and remaining acceptance |
| --- | --- |
| Native mailbox shell and coexistence, including the architectural correction | Flux Mail keeps Blizzard’s Inbox and Send Mail with their stock bottom tabs on the left. Mail Storage, Transfers and Inventory sit on the right within the same MailFrame. Native Mail collapses the extension. The Send attachment viewport scrolls inside the native column, and queued postage is estimated from the live draft when it matches the expected rate. Live visual and input checks remain open. [Blizzard UI source mirror](https://github.com/Gethe/wow-ui-source) |
| Virtual queue, composition and packing, sections 6–9, 12–14 and 23 | Send Mail shows the current native draft and virtual stacks in one attachment strip. After the native draft fills, eligible stacks can be queued by bag right-click or by dragging to the trailing empty slot when the client reports the source bag location. The shared planner accepts all eligible selected carried stacks and uses client-sized parcels and native confirmations. Ordinary native overflow preserves the first parcel's money and message and pauses after C.O.D. Typed-recipient Send and Alt List Normal Mail support the same composition when all attachments are virtual. General banker, Stockpile and Send excess are available in Route options. Native client checks remain open. |
| Persistent sends, recovery, transfers and history, sections 10–11 and 19–20 | The Transfers page can stage the active sender plan. History groups the initial native mail and confirmed follow-ups under the same batch and lists qualified incoming and returned transfers. Parcel details include observed participants, available postage, exact attachment quantities and attributed receipt cost. History search combines character, item and recorded date terms with delivery, status and recent date filters. An exact recipient observation keeps the parcel blocked from resend even after a conflicting native failure. The Transfers review carries the parcel’s reference and batch into history. Additional approved plans wait in sender order and become ready after the preceding plan resolves. Native acceptance remains open. Confirmed FluxLogistics parcels can link to the matching scoped crafting order. |
| Shared inbox, attachments and receiving, sections 15–18 | Blizzard’s Inbox stays on the left. The Attachments sidebar uses the shared snapshot for selectable slots, exact variant groups and filtered results, including Account Inventory categories. The native worker rechecks slots and capacity and supports pause, resume and cancel. A submitted unresolved action survives ordinary reload through the inventory SavedVariables journal and can be acknowledged after inspection. Recovery compares the remaining envelope and, when available, the wallet change after reload. A unique gold-only envelope can also be verified after it disappears if a complete inbox loses one mail and the wallet gains the recorded amount. A final attachment can be verified when the unique envelope vanishes from a complete inbox and the carried count gains the recorded item variant and quantity. Native acceptance remains open. |
| Integrated Mail Storage, architectural correction sections 11–12 | The Mail Storage page embeds the storage grid and parcel controls. Clicking an alt can send an entirely virtual selection or continue the queue after an existing native draft. The sender records the portable ID for each managed parcel without changing the existing wire format. A paused storage parcel can be prepared and sent from Transfers. Native large-deposit acceptance remains open. |
| Recipients and costs, sections 21–22 | Account character roles, validated routing and referenced cost custody are available. The unified recipient controls and all delivery modes need coverage and native acceptance. |
| Performance and acceptance, sections 25–28 | Build on existing pooled views and fixtures. Native visual restoration, client restrictions, performance and the end-to-end purchase-to-Flowcraft workflow remain open. |

### Persisted outgoing parcel plans

Account Inventory keeps the current batch per sender in version 1 of `FluxUIInventoryDB.AccountMailBatches.active` and keeps additional approved plans in an optional ordered `waiting` table. The save includes the reviewed parcel and slot data, its stable serial, the next parcel and acknowledged positions. Reload restores the plan for the matching sender. A draft can be restaged only after the existing live recipient, slot, reserve and attachment checks pass. A submitted send that loses its session acknowledgement stays unresolved. Staged attachments and unresolved operations keep their transfer dependency checks.

In expanded Send Mail, a full draft routes the next plain bag right-click into the visible virtual attachments. Queued stacks and locked stacks matching native attachments are dimmed in the bags. Right-clicking an unsubmitted virtual attachment removes it, and freeing a native slot can promote the next eligible stack. The **Alt List** footer button opens Send Mail's recipient panel. Click an alt to send an eligible draft in the selected Normal Mail or Mail Storage mode. With an entirely virtual selection, Flux stages and sends the first verified parcel. Further parcels proceed only after native confirmation and verification of the prepared draft. Changing tabs stops automatic sending and leaves the queue available during the same mailbox visit. Closing or reloading discards the unsent draft queue. Deliberately prepared account transfers keep their existing journal.

To resume a paused Mail Storage batch, open **Mail Storage → Transfers**, choose **Prepare parcel**, then review the native draft and choose **Send storage parcel**. The sender rechecks the recipient, item identities and quantities before submission. History records the parcel's portable Mail Storage ID with the original logical batch.

### Inbox observations and view modes

Inbox selects a message and shows its attachments on the right. Items and Grouped remain available within Inbox. Inventory reuses the same Account Inventory viewer and source filters available outside mail. Right-click a carried item in Inventory and choose Add to mail queue to use that stack in Send Mail. History opens from Transfers.

Flux Mail opens to the envelope list by default. Choose Inbox, Items or Grouped. Grouped cells show the total for an exact item variant. Click one to see its physical attachments. The Inbox filter recognizes unread, ordinary, auction purchase, sale, return and refund, COD, money, tracked account transfers, logistics, returned and expiring mail. The browser reports when the native inbox has loaded only part of the mailbox. Open a row to reach the Blizzard envelope. Recognized storage parcels stay in Mail Storage. Choose Native Mail for Blizzard's window. Back to Flux Mail beside the window or `/fluxmail` restores the Flux view.

`Flux.Mail.Inbox` serves the inbox browser views. The browser reuses one session snapshot until an inbox event invalidates it. Existing receipt and storage owners keep their live validation paths.

## FluxUI Mail Storage ownership (11 December 2026)

The current physical storage owner and Attachment Browser are in FluxUI.
FluxLogistics loads the legacy import and order bridge. The December 2 entry
records the earlier companion-owned implementation. [Upgrade, rollback and qualification](ACCOUNT_STORAGE.md)

## FluxLogistics mailbox storage (2 December 2026)

Open All checks managed storage when it builds the work list and again when
the worker reads the current inbox index. The same worker covers the Shift
override and takes the place of the unfiltered Blizzard fallback while
FluxLogistics supplies the classifier. The selected-mail worker and Restock
also leave these messages to the storage panel.

A self-storage relay appears in Pending with the confirmed alt's name and
instructions to open that character's mailbox. The parcel forwards
automatically when it is available in that inbox. Pending can show relay
guidance and existing restock work together.

**Myself via an alt** chooses among eligible alts in this order.

1. General banker
2. Gold banker
3. Overflow
4. Disenchanter
5. Mail Storage
6. Auction seller
7. Auction buyer
8. Favorite
9. Most recent mailbox visit by another eligible character.

For alts with the same highest assignment, observed bag fit and mailbox proximity help break ties. When no eligible alt has a ranked assignment or a recorded mailbox visit, the relay is unavailable. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-mail-relay-priority)

Forever can omit a crafted item's crafter GUID in the inbox and expose it in the bags.
Relay verification compares stable item fields, and a saved receipt for an already
emptied envelope can resume when the mailbox opens before any inbox update.

FluxLogistics can read the BlackBook Alts roster directly. Its snapshot
contains only the Alts section, using the same character identities,
native recipient text and available route hints as the dropdown.
The snapshot confirms ownership from the built-in inventory ledger or
an actual FluxUI player login. Delegated-only names still appear in the
list with unverified ownership.

The minimap icon is suppressed when FluxLogistics can establish that there
is no ordinary unread mail. When the inbox has not been verified, the icon
uses Blizzard's notification state. New-mail events carry no message
subjects, and some senders use both ordinary mail and storage.

## Recipient addresses and route hints (30 November 2026)

A stored Forever alt could place its ruleset suffix in the native To field.
The picker now uses the client's full-name format for contacts, recents and
alts. Forever uses both parts of the name and the client's surname separator.
It removes a recognized storage suffix after a complete two-part name,
including older Forever aliases, and displays available ruleset information
beside the name. A surname such as PvP stays part of the name. Ambiguous
addresses remain editable in the native field. On Retail, Mists, Era and
Anniversary the picker keeps explicit realm qualification and normalizes the
realm token in a qualified address.

The picker uses known character details and the current client to provide
ruleset, realm and faction hints. On Forever, a known different ruleset is
identified and a missing ruleset can be shown as unknown. On the other
clients, known alts can show same realm or use the client's autocomplete realm
list to distinguish connected and other realms. The inventory store prefers
`C_AutoComplete.GetAutoCompleteRealms` and can fall back to the older global
when the namespaced function is absent. On Retail and Mists, a known other
realm can include an account-bound items hint. Item type, account access,
ruleset and faction can still affect delivery.
[Realm autocomplete declaration](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/AutoCompleteDocumentation.lua#L25-L33).
The player can edit the address and press Blizzard's Send button, which
owns delivery validation. Native, legacy and flat picker selections all
write the same address. Existing contacts and character keys keep their
stored values.

All five pinned Blizzard mail frames forward the edit-box value directly
to the game SendMail function. Forever uses the native surname constructor
and the mail autocomplete source returns name suggestions. The generated
mail and game-rule API declarations expose no pre-send eligibility check
for a particular recipient. The Forever 71139 client messages include
`ERR_MAIL_CANT_SEND_SUPERDISTRICT` for a rejected ruleset and separate
errors when a Self-Found character sends or receives mail. They establish
possible rejection reasons. Blizzard documented a Forever beta fix for
mail ignoring surnames. Its ruleset announcement describes grouping and
faction rules without specifying a full mail delivery matrix.
[Forever mail errors](https://github.com/Ketho/BlizzardInterfaceResources/blob/bac27281b3eefc8d1cce526c96ad63a2039d41ad/Resources/GlobalStrings/enUS.lua#L8554-L8577)
[Forever sender errors](https://github.com/Ketho/BlizzardInterfaceResources/blob/bac27281b3eefc8d1cce526c96ad63a2039d41ad/Resources/GlobalStrings/enUS.lua#L8843-L8852)
[Forever SendMail](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_MailFrame/MailFrame.lua#L1276-L1279)
[Forever name constructor](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_FrameXMLUtil/Camelot/NameUtil.lua#L23-L32)
[Forever mail autocomplete](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_MailFrame/MailFrame.xml#L626-L631)
[Forever mail declarations](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/MailInfoDocumentation.lua)
[Forever game-rule declarations](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesConstantsDocumentation.lua)
[Retail SendMail](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_MailFrame/MailFrame.lua#L949-L952)
[Mists SendMail](https://github.com/Gethe/wow-ui-source/blob/e171ae99b8e582ce9547bd8fc87054fe2e348f20/Interface/AddOns/Blizzard_UIPanels_Game/Classic/MailFrame.lua#L864-L866)
[Era SendMail](https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_UIPanels_Game/Classic/MailFrame.lua#L864-L866)
[Anniversary SendMail](https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/AddOns/Blizzard_UIPanels_Game/Classic/MailFrame.lua#L864-L866)
[Blizzard's surname fix](https://us.forums.blizzard.com/en/wow/t/wow-forever-beta-development-notes-%E2%80%93-updated-november-2/2360696)
[Blizzard's Forever naming guide](https://news.blizzard.com/en-us/article/24304161/create-a-name-of-your-own-in-wow-forever)
[Blizzard's Forever ruleset guide](https://news.blizzard.com/en-us/article/24302070/choose-your-ruleset-in-world-of-warcraft-forever).

The installed Forever TradeSkillMaster 4.15.9 was inspected read-only.
Its session helper uses the client surname separator to construct the local
character name. Its outgoing mail validates a nonempty name and excludes
the sender, then forwards the chosen recipient unchanged. See
`LibTSMWoW/Source/Util/SessionInfo.lua` around line 18,
`LibTSMService/Source/Mail/Internal/Send.lua` around lines 59–64, and
`LibTSMWoW/Source/API/Inbox.lua` around lines 316–331.

Main was at `920d0d8c4fb203673190bf532b38d744084f2534`. The external
pre-edit checkpoint verified the source archive, complete history, and
metadata for 12 available settings files.
`C:/Users/mario/AppData/Local/Temp/FluxUI-mail-routing-20261130T150510138Z`
contains the archive with SHA-256
`8074004a57c7648e7789a37f641dac635609694230b46f9b0a7fbc41e1f67280`.

| Runtime file | Pre-edit SHA-256 | Candidate SHA-256 |
| --- | --- | --- |
| `Mail/Contacts.lua` | `fab3cad0d0624af91888b3d6a2ff507f4f9e3c930ff7ff22830cf8a4dcbc77f2` | `5a17ad4027ed10eee434b5163065514cbd7258a6e0ca9f5f7028fbd24fefaed9` |
| `Inventory/Store.lua` | `48a9c2b6175baa9f8d3c10d34ab8a843fbc471d3ae40b9fda8587c3ca7cd82c6` | `5359c97c20e929302851820e4cf6a30ba06c8fccb4eb3940ef505f02135a2855` |

Both runtime files passed syntax validation on Lua 5.1.5 and Lua 5.4.6
and matched in all five installed copies. In five matched replays per
engine, the candidate passed all 94 contact checks and each archived
baseline failed the Forever recipient address assertion. The fixture covers the native submenu, the
legacy submenu, the flat popup, ambiguous names, realm and ruleset hints,
and the modern and older connected-realm queries. All 21 neighboring
scripts passed on Lua 5.4.6. Under direct Lua 5.1.5, the archived and
candidate runs produced the same 11 passes and 10 fixture errors. All 21
passed on both sources with a test-only environment adapter for Lua 5.1's
older `loadfile` signature. The checkpoint contains
`recipient-matched-replays.log` and the neighboring logs. The fixture SHA-256 is
`f66c6e2c83328d00cc51003e0f588b6a28fbdf3ed962d5365570cba821cbf1c1`.
Native menu operation, delivery and timing remain pending.
[Recipient fixture](../tests/flux_mail_contacts.lua).

## Mail alt roster and character labels (30 November 2026)

The Forever roster had three distinct known alts in both the mail registry
and the inventory roster. All three were already in Recently Mailed. The
picker used one deduplication set across every section, so Alts looked empty.
The grouped pickers now deduplicate inside each section. A known alt can
also appear in Contacts or Recently Mailed. The flat popup keeps a unique
choice per character, and the existing Forever alias selection still
preserves distinct rulesets and realms.

Available inventory character details provide the class and race/sex.
The picker uses the inventory tooltip's class coloring and race atlas
markup. Alt labels show the name and class in the class color and add a
race portrait for the recorded sex. The action passes the original
recipient name to the edit box and advances to the subject. Native and
legacy menu controls receive the formatted label as text.
[Forever native menu text](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L192-L214)
[Retail legacy menu text](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L487-L489)
[Classic legacy menu text](https://github.com/Gethe/wow-ui-source/blob/e171ae99b8e582ce9547bd8fc87054fe2e348f20/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L438-L440).

Main was at `920d0d8c4fb203673190bf532b38d744084f2534`. The verified
pre-edit source archive, history bundle and metadata for 12 settings
files are in
`C:/Users/mario/AppData/Local/Temp/FluxUI-mail-alts-20261130T145029036Z`.
The archive SHA-256 is
`7da7b99e1154bf9ace4eacf072cc6aef2f5ab87483221e657ac33ddb9f2638ff`.

| Runtime file | Pre-edit SHA-256 | Candidate SHA-256 |
| --- | --- | --- |
| `Mail/Contacts.lua` | `94f3af885627b716db3822d6d1e5bce059aaeb48082674f2c69ecb6849339d23` | `fab3cad0d0624af91888b3d6a2ff507f4f9e3c930ff7ff22830cf8a4dcbc77f2` |
| `Inventory/Tooltip.lua` | `0eedd6c751646d0327515b6280039878466b6fefae7838dbc210edfe16866bf4` | `a4abab5707f9ce922f6203239808d23b751c8f627caf407c767d8095b36bba02` |

All 20 focused scripts passed on Lua 5.4.6. The contact fixture passed
51 checks on Lua 5.4.6 and Lua 5.1.5 and both runtime files passed syntax
checks on both engines. Both files matched in all five installations.
The contact fixture covers native and legacy submenus, the flat popup, metadata across
aliases, missing metadata and the exact value written into the recipient
box. The archived two-source replay failed the new overlap assertion.
The pre-edit Forever roster provided class, race and sex for all three
records. The checkpoint holds `validation-focused.log`,
`mail-contacts-candidate-5.4.log`,
`mail-contacts-candidate-5.1.log` and
`mail-contacts-baseline-5.4.log`. Live pixels, input and controller
focus remain pending. [Recipient fixture](../tests/flux_mail_contacts.lua).

## Mail payout receipt ownership (30 November 2026)

A user screenshot from Forever showed Blizzard's **You gained** receipt
and the Flux Mail summary for the same payout of 2 gold, 42 silver and
81 copper. `Blizzard_MoneyReceipt` samples the wallet on the paired
`MailInfo` interaction show and hide events. It prints a positive
difference with coin icons directly to primary chat.
[Forever interaction and output code](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_MoneyReceipt/Blizzard_MoneyReceipt.lua#L3-L65)
[Forever loading metadata](https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_MoneyReceipt/Blizzard_MoneyReceipt.toc)
[Retail owner code](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_MoneyReceipt/Blizzard_MoneyReceipt.lua#L3-L65)
[Native receipt text](https://github.com/Ketho/BlizzardInterfaceResources/blob/e230342a476eb4ef484ba7b34adc0da6ecc6acc1/Resources/GlobalStrings/enUS.lua#L10251).

FluxUI checks whether the receipt owner is loaded when the paired
mail interaction opens. That visit uses the native receipt. A legacy-only
`MAIL_SHOW` visit or a visit without the loaded owner can still print the
Flux Mail coin summary using its existing Rake setting. The mailbox close
path clears the visit state. All 20 focused mailbox and vendor scripts
passed. The mailbox fixture passed 56 checks on Lua 5.4.6 and Lua 5.1.5
and the source passed both syntax checks. Checks cover both close event
orders, duplicate show events, the modern and legacy loader adapters,
merchant event isolation, late loading, world exit and legacy-only visits.
The exact pre-edit source reproduced the duplicate output. All five
installed copies matched the candidate bytes. The user screenshot
establishes the pre-edit behavior on Forever. Live verification of the
revised output remains pending.
[Mailbox fixture](../tests/flux_mail_conveniences.lua).

Main was at `920d0d8c4fb203673190bf532b38d744084f2534`. The verified pre-edit history bundle, source
archive and 12 settings-file metadata records are in
`C:/Users/mario/AppData/Local/Temp/FluxUI-mail-payout-dedup-20261130T123154578Z`.
The archive SHA-256 is
`0b0dd2a57a1f6d837156f7613ce716095e178a5593873fec583696e1649a435c`.
`Mail/Conveniences.lua` changed from
`e2aff88f7caf218155ed992a08b8caaf4d7ea6ac241c9c4e888409a79099f829` to
`fc7ceb4833ac10d45035bddfbf9e3f4f0ff2531bfa73e9043a88e9302e690eb4`.
The checkpoint holds `validation-focused.log`,
`mail-payout-fixture-candidate-5.4.log`,
`mail-payout-fixture-candidate-5.1.log` and
`mail-payout-fixture-baseline.log`.

## Mail and vendor chat coin amounts (30 November 2026)

The mailbox summary displays the existing positive session gain with gold,
silver and copper icons. FluxUI uses the client's namespaced coin formatter
when available, then the legacy formatter or stock money string. The final
fallback splits copper by denomination and uses the client coin textures.
Blizzard's chat frame forwards the native MONEY event text separately.
[Retail coin API](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L152-L164)
[Forever coin API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L152-L164)
[Forever chat dispatch](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_ChatFrameBase/Mainline/ChatFrameOverrides.lua#L384-L387).

Flux's existing vendor summary already uses all three coin textures for sale
proceeds, purchase cost and net batches. The desktop vendor fixture verifies
signed gain and expense, manual repair and the standalone buy formatter.
All 20 focused mailbox and vendor scripts passed on Lua 5.4.6. The mailbox
fixture passed 43 checks on Lua 5.4.6 and 5.1.5 and the source passed both
syntax checks. The exact pre-edit runtime failed the new namespaced
formatter precedence assertion. All five installed copies matched the
candidate bytes. Live chat rendering and native client notification
delivery remain pending across Retail, Forever, Classic progression, Era
and Anniversary. [Mailbox fixture](../tests/flux_mail_conveniences.lua)
[Vendor fixture](../tests/vendor_money_chat.lua).

Main was at `920d0d8c4fb203673190bf532b38d744084f2534`. The verified pre-edit history bundle,
source archive and 12 reported settings files' metadata are at
`C:/Users/mario/AppData/Local/Temp/FluxUI-money-chat-20261130T114327482Z`.
The archive SHA-256 is
`54a808f6e482bb657f3a1c41066ef54c46bef2ec5cec79022ee0dc0d6e1730b6`.
`Mail/Conveniences.lua` changed from
`98da066933b13523cd7758ee3777396bcb232777f53137bb36206aaf3caf649c` to
`e2aff88f7caf218155ed992a08b8caaf4d7ea6ac241c9c4e888409a79099f829`.
The checkpoint holds `validation-focused.log` and
`baseline-mail-conveniences.log`.

## Mailbox controls and opening speed (30 November 2026)

The Open All button follows Blizzard's inbox-footer center on clients that
expose the stock control. On clients without it, the Flux button keeps its
vertical position and centers horizontally. The settings gear, Open All
filters and recipient picker use the available native menu route, with the
legacy dropdown available on older clients, in Forever gamepad mode and
when the native menu cannot open. The localized Settings button uses the
native panel-button template and fits its caption in at least 76 by 22 UI
units. It sits seven units to the left of Close with a frame level above the
mailbox drag strip. The settings dropdown is headed **Flux Mail**. The
Settings button and both dropdown arrows dispatch on
left-button release. If a press dismisses its own native menu, the matching
release consumes that dismissal. Dragging out clears the pending release.
The recipient button sits beyond the right edge of the name box and leaves native
autocomplete in place. Forever's To menu compares full regional character
names and rulesets, so an alt stored under both a legacy PvP label and the
current Forever label shows once. The explicit ruleset label is preferred
for that choice. Different rulesets and unrelated realms remain distinct,
and the menu excludes aliases of the active character. Saved records keep
their original identities.

Opening Speed defaults to 0.00 seconds. Open All and Select each default to
two free bag slots. The sparse profile settings apply these defaults to unset
values and keep selected overrides.

At 0.00, eligible multi-attachment mail and messages with both money and
attachments can use one whole-message loot request. The worker requires the
native pending-command gate and enough free space for the reserve plus every
attachment before issuing it. Header changes and native completion drive
progress. A decrease in inbox count completes the detached envelope even
if an unselected row with the same sender and subject moves into its index.
A partial or rejected batch returns to individual collection for that
message. Configured positive delays and exact-attachment Restock continue to
use individual commands. An early mail success event can wake the existing
worker, which still checks for native command completion and proof of progress.

The installed Forever TradeSkillMaster 4.15.9 supplied the behavior reference.
Its bulk worker waits for the native command gate, opens one envelope and
then waits for a result or invoice close. The one-second sleeps are in the
inbox refresh and finish path. The refresh wait starts at
`LibTSMApp/Source/Mailing/Internal/Open.lua:111`, and the envelope loop
starts at line 127. The inbox adapter exposes the native pending gate and
`AutoLootMailItem` at `LibTSMWoW/Source/API/Inbox.lua:341`.
Blizzard's layouts supply the footer anchors and the Forever modified inbox
click uses the same native loot operation. Client and server acknowledgements
determine request duration.
[Retail layout](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_MailFrame/MailFrame.xml)
[Forever layout](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_MailFrame/MailFrame.xml)
[Forever mail source](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_MailFrame/MailFrame.lua).

Main was at `920d0d8c4fb203673190bf532b38d744084f2534`. The pre-edit local mail source archive and verified Git
history bundle are at `C:/Users/mario/AppData/Local/Temp/FluxUI-mailbox-20261130T103509541Z`. The archive SHA-256 is
`0B28508D13C323C50308A035B237C2CBA21F983C029D5EA2C2B69B86F01B8CDF`. The checkpoint includes eight settings-file metadata records.

| Runtime file | Pre-edit SHA-256 | Candidate SHA-256 |
| --- | --- | --- |
| `Mail/Contacts.lua` | `b17d07bfbdb9da8a13cbc5011f556622085a4dfeb16b8a9fdd1ded97d3a96f41` | `94f3af885627b716db3822d6d1e5bce059aaeb48082674f2c69ecb6849339d23` |
| `Mail/OpenAll.lua` | `aa3f1b102ae668f5cf60192a960a65bb837a9ebc7c99b1333cbab323ef011fcf` | `1b1ba925d3302d9126c5c9d8ce07858343faf8ff7c73131323c7237a9a9bc7af` |
| `Mail/Restock.lua` | `85d1292245ba4630dec54cc8d375c91f1c1869ed29b5b0405ef1187ba44885d1` | `086859faa3e7fd5f2a07eff8d0bd9842ee045218aa981f31a6576eb86ef80a9c` |
| `Mail/Select.lua` | `287a2b2e9c5a46dfa7b5e2360a8a9ce44e88262e9aa29902cc0ff88333f7c8d8` | `6eeea74857ac3eb3695aed955060c66bc8b09cb37ddd2c833ef394ee6a1a969b` |
| `Mail/Settings.lua` | `55c65d9e607bf0d62057d8c66f62bce1df5749f75ca5706552d648a108f23fe1` | `9bf849721387bfdfd8e79f482a3bfd1b5981c1f980cce27a46d2d7e44c89d4b4` |

All 19 focused desktop mailbox scripts passed, including 56 Settings,
37 Contacts, 22 Open All, 4,180 scheduling and 14,800 native-command checks. The Restock, Restock
speed and job lifecycle fixtures passed 4,880, 940 and 880 checks
respectively. The command fixture recorded zero overlaps and zero early
completions. The exact checkpoint
replay had 320 expected failures across eight new fast-path assertions.
Forty modeled configurations on each source reproduced 40 coalesced burst
timers and 40 watchdog header reads. A two-attachment envelope with money
uses one bulk request in the model. The former separate path takes three
requests for that envelope. The five changed runtime files passed stock
Lua 5.1 syntax. [Mailbox fixtures](../tests/mail_loot_scheduling.lua)
[Native-command fixture](../tests/mail_native_command.lua).

The broader validation captured an earlier working-tree snapshot.
It passed 1,291 syntax checks and 573 scripts and reported 19 script
failures. One failure was in the Restock fixture that now passes with
the new default and explicitly configured positive cadence. The other 18
failures reproduced with the five pre-edit mailbox files overlaid on the
same workspace. All exit statuses matched. The external recovery directory
contains `validation-full.json` and `non-mail-suite-replay.json`.

All five changed runtime files matched byte-for-byte in the Retail,
Forever, MoP Classic, Era and Anniversary addon folders during a
read-only check. The populated mailbox timing comparison, native menu
clicks and pixels, controller behavior and taint checks remain pending.

Current performance and lifecycle work is tracked in the
[mail/auction rework matrix](MAIL_AUCTION_REWORK.md), including provider handoff,
pending native commands, final-mail cancellation and module/profile disable.
The original scope and unfinished features are recorded below. The
30 November update supersedes the earlier placement and default values
for the affected controls.

## Scope and source boundary (4 November 2026)

The user requested Postal-like mail behavior inside `_FluxUI` for every supported
client, chose direct implementation rather than a mock-up, and then clarified
that its buttons and settings must match Postal **1:1**. The initial Flux
controls were reshaped to the inspected Postal sizes, anchors and menu labels;
full feature behavior and native pixel parity still require work.
The installed
Postal v4.3.4 (`Postal.toc`, X-Build 663, release 2025-10-29) and the current
CurseForge project page both say **All Rights Reserved**. Its source is a
behavior reference only. No Postal Lua, localization, artwork, library or
saved-variable data is copied into FluxUI. Flux owns its implementation and
keeps the native MailFrame. The supplied `svn checkout` URL identifies that
reference; the installed copy supplies the same release for offline inspection.

Targets are the repository's five supported clients: Retail Midnight, Forever,
Classic Era, Anniversary and MoP Classic. The local Blizzard mirrors identify
Retail 12.1.0.69283, Forever 1.60.1.70425, Era 1.15.9.68808,
Anniversary 2.5.6.68775 and Classic 5.5.4.69155. Newer bundled source
inventory pins are live `d07eb00237d8891f153215db98a5df880a26cfe5`
(12.1.5.70688), forever `aff0d8cd53bf4d9ef1c1dd2786b94461a276fb16`
(1.60.1.70707), and classic `e5d9b3a22c3f0f6f41ebac0e454f4969594261cf`
(5.5.4.70631). Those inventory pins do not certify mail operation; actual
installed client builds and native validation remain separate.

The clean main baseline is `1b319d19aa00fffa7e798a66d045e55902af6706`.
A dated Git bundle is outside AddOns in the Codex visualization workspace.
Twenty available `_FluxUI.lua` settings files were copied to a private temp
checkpoint while no WoW process was visible. Existing settings are untouched.

## Requirements and implementation matrix

| ID | Observable requirement | Implementation state | Acceptance evidence / remaining work |
|---|---|---|---|
| MAIL-01 | FluxUI loads its own mail controls on all five clients without Postal installed and coexists with the native MailFrame. | Implemented in shared TOC modules. | 122-script/777-Lua desktop suite passes; native mailbox open/close, layering and taint pending. |
| MAIL-02 | Collect safe, non-COD, non-GM inbox money and attachments sequentially; never delete text mail or process a closed mailbox. | Flux Open All button and dedicated nested filter menu use a confirmed native-action worker; Blizzard Open All returns when module disabled. The worker scans all attachment slots and waits for delayed item metadata. | 17 focused Open All checks; native batch/refresh/shift override pending. |
| MAIL-03 | Select individual inbox messages and collect/return/delete only the intended selection. | Postal-shaped Open/Return controls; Shift range and Ctrl same-sender selection; selected take/return worker and internal guarded delete. | 21 focused desktop checks include sparse slots and delayed metadata; native duplicate/index-shift/bag-full test pending. |
| MAIL-04 | Provide Postal-like click shortcuts for taking mail and attaching bag items. | Alt-left bag attachment implemented using `Flux.Container`; native modified-click already takes an individual mail. | 22 focused desktop checks; native mouse/combat/taint checks pending. |
| MAIL-05 | Save account contacts, recent recipients and known alts; offer recipient completion. | Postal-sized BlackBook arrow and nested recipient menu; Blizzard autocomplete retained. Postal typing completion and some source lists pending. | 21 focused desktop checks; reload, cross-realm and provider handoff pending natively. No `Postal3DB` migration. |
| MAIL-06 | Provide quick attachment by item category, forwarding and repeat sending. | Postal-shaped category icons and text-only Forward control. Attachment forwarding and Express repeat sending pending. | 25 focused category checks; native item restrictions, attachment limits and send confirmation pending. |
| MAIL-07 | Support money entry convenience, inbox refresh, trade blocking, unwanted mail handling and message copy where client permits. | Generated money subject, mailbox gain, copy icon/window, expiry return/delete icon and scoped trade blocking implemented; native refresh retained. | 14 convenience and 8 expiry-action checks; native copy pixels, mail totals and CVar restoration pending. |
| MAIL-08 | Preserve existing inventory mail snapshot/provider ownership and all Flux settings. | No inventory implementation changes; modules read the existing character/container services. | Existing provider tests and full 122-script/777-Lua suite pass; native pending. |
| MAIL-09 | Preserve the native frame's established look; additions must not obstruct its controls. | Native MailFrame retained with Postal-shaped controls. | User chose direct implementation; five-client screenshots and input pending. |
| MAIL-10 | Match Postal v4.3.4's visible button positions, sizes, icons and labels for every module on each supported client. | Inspected anchors/sizes implemented for main menu, BlackBook, Open All, Select, QuickAttach, Forward, CarbonCopy and DoNotWant. Main arrow explicitly owns a clickable layer on all clients. | Native screenshots and pointer interaction needed to establish pixel parity on five clients. |
| MAIL-11 | Match Postal's full settings menu, defaults, submenus and profile behavior, including per-module enable/disable and saved persistence. | Main and Open All use separate dropdown frames; speed list, both free-slot menus, Express, BlackBook, QuickAttach, profile snapshots and module toggles implemented. Some Express/BlackBook settings have incomplete behavior. | 28 focused settings checks exercise the top button click, both dropdown entry points and nested levels; native menu/profiles/reload check pending. |

The current Flux slices implement contacts, recent recipients, known alts,
selected taking/returning, Open All filtering, category and Alt attachment,
text-only forwarding, copy, generated money subject, trade blocking and mailbox
gain while retaining the native MailFrame. The complete desktop suite passes
122 scripts and 777 Lua syntax files. Each subsequent slice should complete
a remaining requirement and update this matrix.
No row is considered client verified from desktop tests. Auction, guild-bank and
void-storage callbacks remain outside this scope.

## Checkpoint

Read this file, `CONTRIBUTING.md`, `docs/STATUS.md`, `docs/DECISIONS.md`,
`docs/WORK_LOG.md` and `NEXT_SESSION.md` before continuing. Reconcile actual
main revision and working tree with the source identity above. Next executable
action: native-check the implemented flows sequentially across the five clients,
then finish attachment forwarding, Express repeat sending, BlackBook completion,
and update this matrix. Current tree has uncommitted `_FluxUI.toc`, nine
`Mail/*.lua` modules, eight focused tests, this record and a desktop report.

## 5 November follow-up: worker scheduling and mail details

The worker now coalesces duplicate inbox-update wakes for the same run/action and
rejects old action watchdogs. Copy/Forward availability skips effectively hidden
or disabled controls and avoids full invoice formatting. Default opening speed,
server confirmation, copy contents, forwarding restrictions and all settings stay.
Focused tests pass 3,140 worker and 380 availability checks; full 139 scripts /
794 Lua syntax pass. [Exact comparison and native limits](RAID_MAIL_AUCTION_FOLLOWUP.md).

The user still reports mail loot/close and auction hitches with Syndicator unloaded.
A brief approved Forever reload and read-only commands confirm build 70790 and
FluxUI loaded, not a latency pass. The requirements matrix above records the
earlier implementation slice; its pending features remain pending.

The subsequent [native command guard](MAIL_NATIVE_COMMAND.md) also waits for the
public pending-command flag, retaining configured cadence and bounded timeout.
The final desktop suite passes140 scripts/795 Lua syntax; native freeze removal
and transaction acceptance remain pending.
