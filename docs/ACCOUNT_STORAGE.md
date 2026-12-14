# Flux account inventory and storage

Drop a bag item anywhere in the Stockpile grid to set its initial target. Drag an existing card onto another card to change the saved display order. The full card follows the cursor while dragging. Click its **current / target** value to edit the target in place. Enter or leaving the target field saves the value, and Escape discards the target edit.

Choose **All categories** and click **Order fill all** to prepare all eligible shortages, or select a category and click **Order fill category**. Confirm the scope to queue the fills. Eligible crafting targets go through the same crafter and material planning as an individual card. Review auction purchases in **Stockpile List**.

From the Auction House, **Stockpile** opens the editor in its own Flux Account Inventory window. **Stockpile List** shows only Stockpile purchases and materials for its fill orders. **Order fill** beside the current and target counts checks for a qualified crafter, then plans material purchases, shipments to the crafter, and delivery to the assigned Stockpile character. A confirmed finished-item purchase on another character creates a tracked delivery after the bought items are collected. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---auction-side-stockpile-and-active-fill-prices)

You can use **Order fill** and the bulk fill controls while the Auction House is closed. Eligible auction shortages are saved in the character's queue. At the Auction House, open **Stockpile List** and choose **Find offer** when you are ready to review a live price. Drag the list by its title bar. Click **Flux Account Inventory** on the list to return to the item viewer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---saved-stockpile-fills-and-movable-list)

**Max per item** saves each valid edit immediately, and Flux Shopping List shows the current spending limit. For an untouched auction fill, click **Find offer** in Stockpile List or **Order fill** on the card to prepare a new quote. The new offer uses the updated cap and shows a separate **Buy** action. If no offer qualifies, the fill stays open. Confirmed payments and deliveries keep their original terms. Material purchases for crafting also stay within their original approvals and the current fill limit. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---inline-stockpile-edits-and-card-order)

For a partially filled commodity order, **Find offer** reviews only the outstanding units at the current cap. If the previous purchase has an uncertain result, choose **Check result** and review the Auction House and mailbox before allowing a retry. The next **Buy** action shows the new quote. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---auction-side-stockpile-and-active-fill-prices)

Approved transfers for the same sender queue in approval order. Waiting plans retain the exact approved slots, show those reservations to the Stockpile preview, and revalidate the destination and inventory before preparation. Ordinary vendor restock adds shared acquisition receipts after the exact carried gain. Where the copper terms cannot be verified, the receipt retains an unknown price. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---approved-transfer-queue-and-vendor-acquisition-receipts)

Pending shows storage parcels that still need action. After the send is confirmed, follow the transfer in its history. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---sent-transfers-and-the-pending-button)

The Stockpile purchase journal and transfer receipt preserve qualified copper totals through partial pickups. Tracked Flowcraft parcel costs move into custody when the send is confirmed and settle when the receiver or returning sender collects exact observed items. Preparing a craft holds quantity. Verified crafting consumes the recorded lots. Flux vendor sales remove those lots once when Buyback and carried inventory confirm the sale. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---tracked-stock-costs-and-mailbox-ownership)

Account Inventory keeps request counts and edits tied to the selected variant when its link establishes an exact item identity. The same identity is checked before bank moves and tracked mail. Older item-ID requests remain available in Transfers. Stockpile shows the configured destination even for an empty policy and counts matching bags, bank and Mail Storage stock already held there. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-stock-requests-and-assigned-bankers)

Choose **Purchase source** from the card’s purchase menu or from category defaults. Existing policies use **Auction House**. To buy one item type at auction, find and prepare its offer from the card’s **Actions → Purchases** menu. Reopen that menu for the live quantity and total, then choose **Buy**. With **Merchant** selected, choose **Check merchant** at the merchant and prepare the quote. Use **Process** at the merchant to execute the approved purchase. Each approval covers up to one native merchant purchase. Market-relative merchant policies require an independently qualified pricing reference. FluxUI profession rules also work with its own cached learned recipes when FluxLogistics is absent. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-merchant-purchases-and-native-profession-rules)

Open **Stockpile** beside Search in Flux Account Inventory or **Account Stockpile** in FluxUI’s Restock settings when FluxLogistics is loaded. Drop a bag item onto the button or Stockpile panel and enter how many the account should hold. Each card shows the observed account quantity and target. Click a card to edit its target, or choose **Actions → Remove from Stockpile**. Entering **0** clears the target as well. The **Stockpile target** item action opens the same quantity prompt. From the mailbox inventory, choose **Stockpile settings** under **Options**. **Back to inventory** in the upper-right returns to the previous filters and window size. The Baganator backpack header still opens Flux Account Inventory for All Characters, Bank and Mail. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-restock-targets-and-crafting-supply)

Confirmed local Flowcraft vendor purchases record actual copper in FluxUI’s cost ledger when the merchant link and carried variant match. A grouped purchase records one total when the full quantity arrives. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---local-vendor-acquisition-costs)

Choose **Actions** on a card for its purchase, storage, and stock settings. **Max per item** saves valid gold, silver and copper edits as you type. A blank or zero amount sets no per-item maximum. Stockpile checks available gold, any configured spending limits and the live total before checkout. Changing the cap on an open fill requires a fresh quote for the remaining items. The purchase menu holds the source and buyer. The storage menu holds the destination and transfer. Use **Advanced** for account-wide filters, category defaults, and bulk actions. An explicitly saved category cap fills in the price for new targets and can be cleared on their cards. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---optional-stockpile-maximum-price)

Choose **Prepare transfer** from a card’s storage menu to preview the target’s eligible carried units and current destination. The preview shows quantity, parcels, postage and tracked acquisition costs. Approve it to create the transfer under Pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-transfer-preparation)

Qualified manual auction receipts contribute to cost history with either inventory provider. Syndicator continues to own incoming mail when active. Only matching native item and legacy buyouts provide known prices in this observer. A confirmed manual commodity quantity appears with an unknown cost when exact spend is unavailable. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---manual-auction-costs-with-syndicator)

History labels confirmed Stockpile purchases when the native receipt records the approved policy revision. Previously recorded purchases retain their original source. Qualified manual auction purchases appear separately, with an unknown cost when the receipt did not establish the amount. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-purchase-receipt-provenance)

In Stockpile, select a category from the sidebar and choose a saved item. Policy options can move the policy to a different storage category or select a purchasing character from reachable alts. The buyer restriction applies when queuing and checking out. Copy the policy to category defaults to use that buyer for future items in the category. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-categories-and-purchasing-character)

Select a saved Stockpile policy and choose History to see recorded purchases and transfers for its item. The page uses retained FluxUI receipts, qualified item aliases and reachable characters. Mail history uses the saved sender and recipient identities where available. Older parcels without a qualified route are omitted. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-purchase-and-transfer-history)

Stockpile displays committed crafting quantities within reserved stock. The optional `GetCraftStockHolds` integration uses the same item-ID and location keys as `GetStockHolds`. Account Inventory returns exact counts or bounds for matching variants through `GetCraftCommitment`. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-crafting-commitments)

A Stockpile item shows eligible carried units from the logged-in character after live bag validation and reservations. The transfer preview confirms recipient and destination eligibility. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-transferable-carried-quantity)

The Stockpile quantity display separates hand, reserve, storage, paid auction receipts, ordinary mail, tracked shipments and pending approvals. A paid receipt is counted once as provider evidence catches up. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-incoming-and-paid-receipt-counts)

Stockpile policy options can inherit Flowcraft’s market reference or select a specific source. A live quote can establish a market reference with no discount. A positive discount requires independent provider evidence. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-market-reference-and-current-offers)

The Stockpile reference price follows eligible observed inventory. Its budget preserves attributable costs in verified pending shipments to reachable characters. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-historical-price-and-budget-scope)

Historical cost sorting and Item Details use observed ownership. A qualified Mail Storage parcel carries held cost until collection, and a shared Warband lot is counted once. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-inventory-historical-cost-scope)

The latest desktop recheck covers both addons, their advertised client manifests and installed Forever companion fixtures. Native provider, mailbox and completion acceptance remain pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---full-desktop-and-package-recheck)

A manual bulk pickup can move the verified share of a Mail Storage deposit’s acquisition cost after another attachment is refused. The remainder stays attributed to the parcel until a verified pickup. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---manual-partial-mail-storage-cost-receipts)

If FluxLogisticsDB has no Mail Storage journal, the bridge checks FluxCraftDB. An explicitly present newer journal stays authoritative. FluxUI verifies the saved attachment shape before marking the import. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---legacy-mail-storage-saved-roots)


Transfer Review lists skipped items and reasons, including protected gear, reserved quantities, changed slots and missing routes. The review can approve the eligible portion of a mixed routed selection. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---transfer-review-exclusions)


A Transfer review shows recorded mail stacks for the known recipient and estimates additional collection slots using last observed free bag space. The estimate assumes one free slot per attachment before stacking. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---recipient-mail-collection-capacity)


With a specific character selected, aggregate All items tiles sum that character's requests across sources. Right-click reduces one and Shift-right-click reduces ten from the newest editable requests. Physical and source-filtered views continue to use source counts. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---aggregate-character-request-badges)


An ordinary item request made with a character selected is visible in the All characters view and can be reduced from either view. Filtered badges and reductions follow the selected request source. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-inventory-request-badges)


The golden request count reads the saved open quantity independently of the 30-second Pending reminder. Adding stock renews the shared reminder for that requester's open stock requests. Explicit reduction or verified fulfillment reduces the count. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---request-reminders-and-closed-mail-drafts)


Open All excludes unreadable envelope headers and managed storage. Select and the Open All worker wait on unreadable receipts and continue only after the native inbox can confirm progress. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---unreadable-mail-actions)

A self-relay return with saved source costs can restore them through native Open Mail or the Mail Storage grid. The receipt walks the recorded sources for the picked item and credits the original owner. Parcels without this source evidence remain uncertain. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-self-relay-pickup-cost)

Native Open Mail single and bulk pickup can settle tracked Mail Storage deposits when FluxUI observes the original attachment, the envelope change and the bag increase. A partial bulk receipt credits only the collected quantity. Managed pickup, core ledger references and the physical parcel identity prevent duplicate attribution. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-storage-pickup-cost)

New deposits between identified characters hold the original acquisition costs in transit after a qualified send. Managed pickup credits each stack. Renewal and any resulting split retain the original cost reference. Deposits collected through other interfaces before qualified observation and legacy records without this reference can retain uncertain attribution. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-deposit-cost-custody)

For a referenced ordinary transfer with saved FIFO evidence, an exact eligible recipient envelope can establish in-transit costs after a lost send acknowledgement. This applies before or after a manual skip. The existing pickup receipt moves the associated lots to the recipient. Parcels collected before exact observation and changed source lots can retain uncertain attribution. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---ordinary-transfer-cost-recovery)

When a self-relay loses its sender acknowledgement, a complete match on the relay alt can preserve the original costs using the FIFO evidence saved at submission. The source lot identity, quantity and remaining cost must still match. The existing receipt restores attributed copper after verified return pickup. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-cost-after-lost-acknowledgement)

A batch sent using Mail Storage records the intended contents of the submitted deposit. After a lost acknowledgement, the existing Mail Storage scanner can add a Seen in inbox entry when the complete envelope matches. The record leaves physical mail and cost custody untouched. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-batch-delivery-evidence)

An ordinary transfer with a stamped reference can be marked Seen in inbox during a visit to its recipient. The complete envelope must match the sender and expected attachments. This evidence can be recorded before or after skipping the parcel and leaves acquisition cost pending qualified custody evidence. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---unverified-recipient-delivery-evidence)

If an approved Account Inventory parcel loses its acknowledgement, open Review send from Transfers, Pending or Account Inventory. Check the recipient mailbox first. Skip parcel records the selected parcel as unverified, releases the batch to its next parcel, and leaves acquisition cost and physical mail untouched. History can filter for unverified parcels. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---unverified-transfer-recovery)

Managed staging checks the current Stockpile minimum against the live carried balance for each parcel. An unreliable observation blocks staging for a protected item. This validation runs before altering a draft. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---live-transfer-reserves)

Account Inventory and mailbox Transfers estimate collection space across every parcel going to the selected recipient. The preview uses up to one bag slot per outgoing stack and shows the last observed free slots when available. Merging and specialty bag restrictions are evaluated on pickup. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---transfer-collection-capacity)

Transfer previews walk the sender’s historical lots in parcel order using the same FIFO cost rules as confirmed sends. The preview reads the observed ledger and the actual cost depends on the lots remaining when each parcel is sent. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---transfer-preview-fifo-cost)

When sending to yourself via an alt, confirmed outgoing items reserve their historical cost away from the original character's available lots. The local return manifest restores that cost on qualified pickup. Older or imported relays without a local manifest preserve existing ledger balances. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-cost-custody)

Automatic stock and craft pickups from managed Mail Storage share the direct withdrawal receipt. The ledger can draw from exact and qualified ordinary lots for one proven transfer. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---managed-storage-pickup-cost)

Adding to any stock request restarts the Pending reminder for the requester's item list. A reminder timeout leaves the requests and their reserved quantities in Account Inventory. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stock-request-reminder)

Returning Mail Storage for renewal tracks the confirmed envelopes and their remaining stacks. A separate gold mail covers the resend shortfall. The returned items and funding remain tied to the existing mailbox workflow. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-renewal-postage)

Stockpile's total budget counts the value of remaining attributed lots and the queue's outstanding commitment. Confirmed purchase receipts count toward session spending. Unsubmitted commitments are released when cancelled. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-purchase-budgets)

The Stockpile filter includes matching Mail Storage parcels. Stockpile shows Mail Storage separately from bags and bank or pending deliveries, and includes the stored quantity when checking the purchase target. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-counts-mail-storage)

Shift-left-click adds up to ten units. For example, when five of ten are already requested, it adds the remaining five. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shift-click-stock-request-limit)

Both Account Inventory views display carried and stored items, including eligible mailbox purchases. Active Auction House listings are excluded from the grid and totals. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-excludes-auction-listings)

Large direct mailbox requests prepare outgoing envelopes as stacks become available. Opening Speed still paces verified pickups. The unsent remainder remains listed when a batch frees the bag slots for later mail. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---large-mailbox-stock-requests)

A qualified complete Forever inbox retires ordinary outgoing projections that are absent after the delivery allowance. Partial inboxes keep the last unconfirmed transfer state. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stale-outgoing-item-mail)

Left and right click on a Mail Storage item adjust its request through the shared mailbox workflow. Hold Shift to change by ten. The pending quantity is shown in gold. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-cooldowns-and-stock-requests)

Observed Mail Storage and a matching flat inbox contribute the stacks once, including GUID-less Syndicator records for the same scoped character. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-stock-count)

Completed acquisition history retains up to 90 days and is normally capped at 10,000 receipts. Trimming leaves room for a batch of new records and preserves all arrivals in the current server-time second. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---acquisition-history-compaction)

Empty and items-only recipient inboxes clear old inbox gold. The delivery journal retains recently sent gold for reconciliation while the display excludes it until the recipient's inbox records it. Manual collection and bank moves feed the same inventory observations used by FluxLogistics. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-gold-excludes-transit)

Request gold for training is enabled by default in Gold Limits. Visit a trainer to observe available spells and profession training. FluxUI reserves the quoted cost for the configured temporary duration and creates a Pending request when the wallet falls short. The preferred Gold banker funds the remaining amount after confirmed incoming gold. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---automatic-training-gold-and-mail-submission)

Account Inventory counts wallet gold and cash observed in each eligible character's inbox. A selected recipient's amount includes that cash until collection. Gold Limits and funding use actual wallet observations and the separate delivery journal. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-gold-excludes-transit)

Account Inventory and Account Gold reflect the current character's exchange scope. Forever matches ruleset and faction. Classic, Era and Anniversary match realm and faction. A Retail cross-realm alt may contribute verified account-bound items without contributing its wallet. The shared Warband bank keeps its existing client-qualified balance. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---client-aware-account-inventory-and-gold)

In Gold Limits, enable Send gold automatically on characters that should send at their next idle mailbox. Enable Request gold below minimum on alts or set a one-time target balance. A preferred Gold banker can handle both flows. If you need to hold more for an auction or training, raise the temporary maximum and choose a duration. The default duration is two hours. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---pending-gold-and-temporary-limits)

The mailbox, native bags, and Baganator open the shared inventory. The unfiltered view includes known crafts by default when FluxLogistics supplies them. The footer shows combined gold or the selected character's balance, with smaller denominations omitted for larger amounts. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-spacing-and-coin-balances)

Use Preview transfer to check recipient, routing, last observed space, covered acquisition cost and the next parcel's stacks. The review estimates postage when Send Mail supplies a qualifying price and uses the actual native quote for a verified staged parcel. The complete stack list is printed in chat. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-transfer-review-and-routing)

Open Account Inventory from mail, bags or Baganator. A craft tile shows remaining queued output in gold. Left-click adds one, right-click removes one, and Alt-left-click opens the crafting planner. Existing work that cannot be safely resized stays in FluxLogistics. The footer displays the selected wallet or total observed character gold. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-craft-queues-and-gold)

Set minimum and maximum gold under FluxUI Restock. Assign a Gold banker in character assignments. Balance gold appears in Send Mail when there is an eligible transfer. A Gold banker holds incoming sweeps and services alts according to its configured minimum. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---gold-restock-and-contextual-postage)

Known cooldown crafts use the Account Stock countdown, charge display and cooldown tooltip in both Account Inventory views when FluxLogistics has an observation. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-craft-cooldowns)

With FluxLogistics loaded, the mailbox All inventory view shows recipe outputs by default. Click a Craft tile to open the existing crafting action. Options can hide recipe tiles, and Crafts in the source menu shows recipes only. The standalone viewer can enable the mixed display in Options. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---crafts-in-mailbox-inventory)

With FluxLogistics loaded, the gold count shows the pending request for the stock tile. Left-click adds one and right-click removes one. Hold Shift to change the request by ten. Editable requests clear at zero. Known outputs are available from the Crafts source. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-stock-request-controls)

Alt-right-click opens item actions such as the quantity picker and details in both Account Inventory views.


## 11 December 2026 follow-up

Stockpile can place an exact indivisible listing into the existing Shopping List from a bounded, user-started scan. It reuses the auction owner for the live listing and final confirmation. Stockpile checks the item identity, price and target, together with the buyer's spending limits, money and verified bag capacity. Desktop checkout covered a legacy stack with a fractional average and rejected changed seller or total. A positive below-market discount uses an independent provider reference with known age and matching item identity. Modern native listing confirmation remains pending.

Account Inventory can preview and stage an explicit quantity using the existing native attachment helper. The preview keeps the attributed copper rounding remainder across parcels. A pending split keeps the draft intact for the player's review. In-game attachment, post-send timing, and controller focus remain pending.

The Account Inventory options also expose exact item destination overrides and category editing. Select a category in Storage categories, then open options again to edit its rules and destination order. Adding a category with an existing name preserves its saved rules.

The 11 December follow-up checkpoint contains both Git bundles and byte-matched copies of the edited sources. The companion passed 95 desktop suites and loaded from all five simulated packages. FluxUI parsed 1,348 Lua files and passed 616 scripts. The same 13 scripts failed as in the previous run. Focused fixtures for the final FluxUI changes also passed on Lua 5.1 and Lua 5.4. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---exact-stockpile-checkout-and-stack-splitting)

## What is available

- **Item details** is available by right-click in the Account Inventory window and mailbox. It lists aggregated owner locations, observed stock, reservations, protection, expiry and known pricing. The ordinary item tooltip still opens on hover.

- **Manual acquisition cost** is available by right-clicking a carried item in Account Inventory. Enter the quantity and total copper to price currently unattributed units, including genuine zero-cost units. **Correct recorded cost** lists recent untouched priced entries and accepts a replacement total. The ledger records the previous and replacement amounts. Recorded purchase range uses the price observations and the remaining lots and expenditure reflect corrections. Variant ownership is checked against live carried bags.
- **Account Inventory** opens with `/fluxinventory`, Shift-click on the Flux backpack micro button, the Classic combined bag and bank controls, or the Baganator backpack extension where the installed API exposes custom regions. FluxLogistics routes its All Characters entry to the same window and retains requests, recipes, and orders in Account Stock. The viewer has exact-link aggregation, a physical-slot view, role and source filters, sort controls, and a fixed pool of 72 item buttons. Counts without an exact link remain individual observations. The Roles / Provider menu contains Show soulbound items. Known soulbound copies are hidden by default, including bind-on-equip or bind-on-use copies observed as bound. Older observations with uncertain binding remain visible until the client supplies enough evidence.
- **Stock details and search** show order and queue holds against observed bags, banks, shared bank and inbox supply. The tooltip shows an exact count or a range when a hold covers multiple variants or locations. It shows unknown when the applicable order scope cannot be read. Unreserved observed supply still needs the checks for the action you choose. The tooltip shows a matching Stockpile policy, its observed physical quantity and its minimum reserve, along with known protection from explicit useful marks, crafting or Stockpile rules, and observed soulbinding. Mail rows show observed expiry and an aggregate sorts by the earliest known expiry. Search `is:reserved`, `is:available`, `is:protected`, `is:expires`, or `is:stockpile`. Add item text after the status, for example `is:reserved herbs`. A status search for quantities requires a positive confirmed minimum.
- **Characters and destinations** share FluxUI's inventory roster. Roles and custom group names persist separately from the selected provider. Add an unverified character with its qualified name. Forever requires both names and a ruleset. An unverified entry has no stock or valid transfer route. An exact item override takes precedence over a Stockpile policy, then a matching category, then overflow and general bankers. Category rules support inclusions, exclusions and priority through the service. The item and character selections can create a category with an exact item rule. Some clients or providers supply only partial bag or bank capacity. The window shows unknown space when capacity cannot be established. Select a character and open Character details from Roles / Provider to see identity, level, observed professions, gold, last observation, capacity, roles, assigned categories, group, priority, and visibility.
- **Mail Storage** opens with `/fluxstorage` or from the mailbox Attachment Browser. It shows storage parcels, including saved parcels for other characters, with item, parcel and expiring views. The storage-character selector also has an Item category submenu with All item categories, Uncategorized, and named categories from Account Inventory. Filtering applies to the displayed storage parcels alongside search. The owner totals still cover all storage parcels selected by owner. Empty owners are omitted from the storage selector. The last observed view identifies whose mailbox is needed. The existing buttons still validate live pickup, renewal, relay, return, and draft state. The Attachment Browser lists ordinary attachments and money, filters by available header evidence and rechecks the envelope before opening it. Blizzard handles COD confirmation and retrieval.
- **Sending to storage** uses the existing draft and attachment path. In Account Inventory, right-click a carried item, grouped item or storage category to preview eligible stacks. **Preview transfer by quantity** can split the last stack of an exact quantity selected from a carried item or group. Use **Select carried stacks for transfer** on several items, then **Preview selected stacks** in Account Inventory options to build one transfer from the selection. The plan groups up to 240 carried stacks by recipient and client attachment limit and shows known cost coverage and last observed recipient space. The first parcel can be staged into a blank draft with the Send Mail tab open. The player reviews postage and sends through the native mail controls or the existing Mail Storage controls. The next parcel remains available in Account Inventory options and in the existing pending-action panel after a matching native send succeeds. The sender's accepted plan survives a reload. A parcel with a lost send acknowledgement stays in the plan for review.
- **Acquisition costs** record confirmed Flux-managed auction purchases. The native provider can also capture qualified manual auction buyouts. A manual commodity confirmation with no exact charge supplies quantity with unknown cost. Verified companion vendor receipts can contribute when the offer carries an exact item link. A confirmed local craft debits verified reagent quantities and carries a fully attributed material cost into the observed product. A verified owned sold auction debits its exact item and quantity. A qualified tracked logistics receipt or single-stack Mail Storage pickup can move attributed value between known player GUIDs. The ledger uses integer copper, quantity-weighted display and FIFO allocation with rounding remainder retained in the original lot. Mail takes from the exact identity first and then the qualified ordinary alias. Stockpile shows historical coverage, expenditure, and replacement cost when current auction depth covers the stock quantity. It keeps actual zero separate from missing cost. Completed receipt history is retained for 90 days and normally capped at 10,000 rows per client and region. Active lots and aggregates survive compaction.

## Service contracts and persistence

| Service | Owner and version | Entry points |
| --- | --- | --- |
| Inventory provider | `Flux.Inventory`, existing facade | Native and Syndicator share readiness, reliability and generations. Automatic and Syndicator preferences allow the existing readiness handover. Standalone restore retains the provider comparison snapshot, allowing uncontested built-in changes to be reconciled on the next handover. Flux native suppresses the handover after reload. |
| Account Inventory | `Flux.AccountInventory`, version 1 | `GetCharacters`, `Snapshot`, `Query`, `Open`, `SetRole`, `SetCategory`, `GetStorageDestination`. `RegisterActions` supplies optional stock, market and logistics commands. Category and role records live in `FluxUIInventoryDB.AccountInventory`. |
| Acquisition Costs | `Flux.AcquisitionCosts`, version 1 | `RecordAcquisition`, `Reconcile`, `CorrectAcquisition`, `GetSummary`. Only callers with confirmed evidence may publish an acquisition or consumption. Data live in `FluxUIInventoryDB.AcquisitionCosts`. History never supplies a live purchase offer. |
| Mail Storage | `Flux.MailStorage`, version 1 | `Inventory`, `GetRememberedView`, `Recipients`, `Take`, `Deposit`, `Renew`, `GetRelayActions`, `AttachLogistics`. The latter accepts legacy data and the optional companion hooks for stock, orders, and tracked deliveries. |
| Protection | `Flux.RestockPolicy`, existing planner registration | Stockpile policy protects enabled items from junk selling and addon-assisted disenchanting by default. The separate selling and disenchant permissions respect minimum reserves. The existing overlay shows why a disenchant is blocked. Ordinary bank restock respects Allow restocking, queued bank commitments, and the minimum reserve across accessible stock. Exact Logistics offers use the protected personal-bank count and recheck each accepted order's permissions. Prepared storage transfers also enforce gear locks and carried reservations. |

### Upgrade and rollback

Install the matching source versions of both addons before logging in. The FluxLogistics bridge runs after WoW loads its SavedVariables. FluxUI validates and deep-copies legacy `mailStorage` and the window dimensions into `FluxUIInventoryDB.MailStorage`, then sets the version 1 import marker. The legacy roots remain recoverable. The wire subjects, parcel IDs, transfers, relay records, and return and expiration fields are carried through unchanged. Repeating the import leaves the migrated copy intact. When the bridge loads with the mailbox open, FluxUI waits for mailbox close and rechecks the owner. If FluxUI has already recorded storage activity, the import stops and retains both copies for review.

After the import has been saved by the client, the storage service starts without FluxLogistics. Removing the companion before its first load leaves its SavedVariables unavailable to FluxUI. The import needs one login with the companion enabled. For rollback, close the game and restore the matching pre-upgrade sources and settings checkpoint. Compare both saved copies first. Mail sent, collected or renewed after upgrade can have moved in the game and must be reconciled before resuming the older sender.

The physical runtime moved from ten companion files. FluxUI now loads `MailStorage`, `MailStorageEnvelope`, `MailStorageInbox`, `MailStoragePacking`, `MailStorageRecipients`, `MailStorageRelayChoice`, `MailStorageTransfer`, `MailStorageUI`, and `MailStorageWire` under `Mail/`. `MailStorageBrowse` was retired when the bags-and-bank browser and stock requests moved to their corresponding surfaces. The companion retains `MailStorageBridge.lua`. The existing global storage classifiers are aliases for compatibility.

## Client and provider differences

Retail Warband storage is counted once. Forever retains the observed bags-in-bank topology and qualifies recipient identity by ruleset. Classic Era, Burning Crusade Anniversary, and Mists use their existing bag and mailbox adapters. Season of Discovery follows its qualified Era capability path. Historical Wrath builds retain the existing FluxLogistics simulation entries. There is no new Wrath release target. Guild bank and void storage use available existing observations.

Syndicator supplies physical counts when selected and ready. Some provider inbox records carry an item ID and expiry without a subject, sender, or link. In that case the Account Inventory inbox source includes unclassified attachments and the combined view avoids adding the dedicated Mail Storage count a second time. Tracked and predicted rows have separate sources when the provider supplies the corresponding fields. Baganator keeps its own live backpack and bank and the existing protection and restock integrations.

OmniTools 3.1 informed the browsing and mail behavior. Its GPL-3.0-only source and artwork were reviewed as references. The installed Forever compatibility references were Baganator 872, Syndicator 295, Auctionator 359 and TradeSkillMaster 4.15.12. Client declarations and version pins are recorded in the existing client evidence. [Client evidence](CLIENT_VALIDATION.md) · [Blizzard UI source mirror](https://github.com/Gethe/wow-ui-source)

## Qualification and open requirements

Desktop fixtures cover provider switching, quantity and variant separation, shared storage, categories, role persistence, migration, portable parcels, renewal and return handling, limited bag space, fixed-frame pooling, mail money and stale COD rows. The synthetic account population is sized independently of the visible frame pool. Client-side rendering, input, taint, SavedVariables logout and frame-time checks require a game session.

The transfer planner works with the current carried inventory and checks selected quantities against carried reserves before preparing the draft. It shows postage in the native draft and uses observed capacity for routing. Transfers prepared through Account Inventory carry a unique ordinary-mail reference when both character GUIDs are known. A confirmed send holds original lots in transit. A verified attachment pickup credits the recipient, and a verified return credits the sender. Changed subjects, ambiguous attachments, and ordinary mail without a prepared reference retain uncertain attribution. A witnessed personal professions salvage cast can debit the exact consumed carried variant. A bag overlay disenchant can debit one unit after matching the hardware click's successful cast and verifying that the exact carried item GUID and one unit of its variant are gone. A legacy seller invoice can be attributed by selecting and confirming a recorded sold identity in Account Inventory options while its payment is still attached. The ledger removes the eligible earlier FIFO quantity and records the payment independently. Name-only invoices require that explicit choice. Sale rows with missing links and actions without qualified cast or inventory evidence retain uncertain attribution. The category menu can change priority, edit inclusions and exclusions, and order character destinations. Rule choices use the selected item's readable metadata. Native reagent subtypes use the selected item's class and subclass. Profession rules use complete learned recipes observed by the companion on this account's characters for the same client interface, and can match more than one profession. The index classifies item categories without adding alternate characters' recipes to current-character crafting. Unverified entries can be removed with dependency checks. Observed characters can be hidden or removed from the active provider's inventory cache after confirmation. The removal checks storage assignments, open managed transfers, Mail Storage and companion dependencies, and retains acquisition history and accepted order records. Delegated deletion requires Syndicator's public DeleteCharacter API.

Stockpile and Flowcraft limitations are tracked with the companion integration. The native acceptance sequence includes both providers, Baganator on and off, a legacy parcel import and standalone restart, a real COD envelope and tracked attachment pickup, a policy-approved purchase and partial delivery, a banker transfer, and a confirmed craft consuming attributed stock. [FluxLogistics integration](../../FluxLogistics/docs/INTEGRATION.md)

### Acceptance items still open

| Requirement | Current evidence | Remaining work |
| --- | --- | --- |
| Provider handover and balances | The handover and gold ledger fixtures verify both isolated SavedVariables roots, a legitimate zero, and external conflicts. | Exercise both provider changes in the running client and verify the restored observations after reload. |
| Account Stock launcher | Both desktop Account Stock modes pass the current search to the FluxUI viewer when it is available. | Verify native click dispatch and header layout with and without Baganator. |
| Account Inventory startup and binding | The installed first-open fixtures evaluate menu callbacks synchronously in five client installations. Desktop tests cover binding-only changes and the saved toggle. | Reopen the repaired window after a native reload, then test actual item binding and controller navigation. |
| Account Inventory item availability | Desktop fixtures verify qualified held and unreserved quantities, uncertain attribution, policy and current gear-set protection, earliest expiry and status search. Search `is:stockpile Herb Banker` also matches preferred or overflow assignments for the exact policy variant. | Verify native Item details and search on both providers with the companion enabled and disabled. Offline gear-set matches are last-observed information from the matching provider. They require a matching slot and full item link and, when available, the same observation timestamp. Verify these markers after a character switch. Automatic transfers continue to use live protection. |
| Manual mail and storage custody | Desktop fixtures exercise migration, parcel and receipt state, and stale COD selection. Forever's saved journal verifies recovery and collection of an existing partial request after reload. | Verify a fresh multi-stack request, other-client mail contexts, COD confirmation, deposits, withdrawals, receipt timing, and protection from ordinary Open All in game. |
| Stockpile purchase and crafting receipts | Desktop fixtures exercise price policy, accepted grouped stock, partial confirmation, and the four Flowcraft price modes. | Verify live auction checkout and observed craft or salvage consumption, including interrupted operations. |

### Packaging and focused desktop results

The latest package pass ran all 96 FluxLogistics desktop suites on Lua 5.1.5. Retail, Forever, Mists, Anniversary and Era archives passed their simulated load checks. ZIP integrity and contents were verified for all five. Each has 72 Lua entries, including Stockpile and the migration bridge. Physical Mail Storage is loaded from FluxUI. The five installed FluxUI manifests each resolve 584 direct file paths. The current Account Inventory item-details source matches across all five installations. The full FluxUI desktop pass before the final reader fit parsed 1,353 files and reported 621 passing scripts and 11 failures. Each failure also appears in the earlier account-storage run. The latest item details and reader behavior have separate passing installed-source fixtures.

- The maintained FluxLogistics runner passed 95 desktop suites on Lua 5.1.5. The bridge fixture confirms that it waits for the companion's SavedVariables before reading the legacy root. Retail, Forever, Mists, Anniversary and Era archives each contained the manifest and 72 Lua entries and passed the simulated-load gate. The archives include Stockpile and the migration bridge.
- The FluxUI manifest check resolved all 580 direct file entries. The changed Lua files passed Lua 5.1 compilation and the 60-upvalue check. The full Lua 5.4.6 run parsed 1,348 files and recorded 616 passing scripts. The same 13 scripts failed on the pre-change checkpoint. All three new account inventory, attachment and transfer fixtures passed.
- The synthetic inventory test exercised 12,001 observations across 36 populated characters and one shared bank. Five snapshot builds took 50–54 ms and broad searches took 66–70 ms. The viewer used 72 reusable item buttons. The transfer fixture covers the attachment limit, cumulative minimum reserve, cost coverage, a changed recipient, a changed stack, partial attachment state, and an occupied draft.
- A desktop acquisition replay kept 10,100 active lots and 10,000 completed receipts. It rejected a replay of a compacted receipt. Creating and checking the synthetic history took 0.803 seconds of process time.

The dated external checkpoint retains both history bundles, byte-matched source and metadata for 55 on-disk SavedVariables files. The starting source identities are recorded below. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-mail-storage-and-stockpile) · [Performance review](PERFORMANCE_REVIEW_2026-12-05.md#11-december-2026---account-inventory-and-mail-storage-desktop-scale)

## Files changed

The Account Inventory soulbound filter updates the viewer and query, the native bag and equipment observations, Core/API/Item.lua, and the Syndicator handover adapter. Existing inventory UI, cost-ledger inventory, and native slot fixtures cover the filter.

Cached-character deletion updates Inventory/AccountInventory.lua, Inventory/AccountInventoryUI.lua, Inventory/Store.lua, Inventory/AcquisitionCosts.lua, and Mail/MailStorage.lua. Companion order checks use FluxCraft/NetworkOrders.lua and FluxCraft/NetworkUI.lua. Coverage extends the Account Inventory, mail contacts and storage, and network order fixtures.

Character details update Inventory/AccountInventory.lua, Inventory/AccountInventoryUI.lua, Inventory/Store.lua, and Inventory/Professions.lua. FluxLogistics supplies qualified profession metadata through FluxCraft/NetworkRecipes.lua and FluxCraft/NetworkUI.lua. Fixture coverage uses the existing Account Inventory and Network recipe tests.

Legacy sale review updates Inventory/AcquisitionCosts.lua, Inventory/AccountInventoryUI.lua, and the optional FluxLogistics FluxCraft/NetworkUI.lua bridge. Desktop coverage uses tests/account_inventory_storage_costs.lua, tests/account_inventory_attachment_ui.lua, and the existing companion seller-invoice fixture.

Cross-character profession classification updates FluxLogistics/FluxCraft/Catalog.lua and FluxLogistics/Tests/craft_output_modern_test.lua. The existing FluxUI optional action uses the expanded index.

Bag-overlay cost receipts update Salvage/FluxSalvage_Overlay.lua and Salvage/FluxSalvage_Logistics.lua. Desktop coverage uses tests/salvage_overlay.lua with the existing acquisition ledger.

Mail Storage category filtering updates Inventory/AccountInventory.lua, Inventory/AccountInventoryUI.lua, Mail/MailStorageUI.lua, and Mail/StorageLocale.lua. The desktop checks are in tests/mail_storage_category_filter.lua, tests/account_inventory_storage_costs.lua, and tests/account_inventory_attachment_ui.lua.

The latest ledger changes are in Inventory/AcquisitionCosts.lua and tests/account_inventory_storage_costs.lua. The companion uses FluxCraft/AdaptersInventory.lua, FluxCraft/Execution.lua, FluxCraft/Queue.lua, and FluxCraft/AuctionSales.lua, with paired tests for crafting receipts, carried variants, and auction sales.

### FluxUI

Starting revision `7a7a8d5737b3426de59940073b5bc83f1f479c90`.

- Updated `Inventory/Builtin/AuctionPurchases.lua`
- Updated `Inventory/Builtin/FluxClassicCombinedBag.lua`
- Updated `Inventory/Builtin/FluxClassicCombinedBank.lua`
- Updated `Inventory/Init.lua`
- Updated `Inventory/Restock/Auction/FluxAuctionRestock.lua`
- Updated `Inventory/Restock/Core/FluxRestockPolicy.lua`
- Updated `Inventory/Store.lua`
- Updated `Mail/OpenAll.lua`
- Updated `MicroMenu/FluxBagMicroButton.lua`
- Updated `Minimap/FluxMinimap.lua`
- Updated `NEXT_SESSION.md`
- Updated `_FluxUI.toc`
- Updated `docs/CLIENT_MATRIX.csv`
- Updated `docs/CLIENT_VALIDATION.md`
- Updated `docs/DECISIONS.md`
- Updated `docs/FEATURE_PARITY.csv`
- Updated `docs/MAIL_INTEGRATION.md`
- Updated `docs/PERFORMANCE_REVIEW_2026-12-05.md`
- Updated `docs/STATUS.md`
- Updated `docs/WORK_LOG.md`
- Added `Inventory/AccountInventory.lua`
- Added `Inventory/AccountInventoryUI.lua`
- Added `Inventory/AcquisitionCosts.lua`
- Added `Inventory/ItemWindow.lua`
- Added `Mail/AccountTransfer.lua`
- Added `Mail/AttachmentBrowser.lua`
- Added `Mail/MailStorage.lua`
- Added `Mail/MailStorageEnvelope.lua`
- Added `Mail/MailStorageInbox.lua`
- Added `Mail/MailStoragePacking.lua`
- Added `Mail/MailStorageRecipients.lua`
- Added `Mail/MailStorageRelayChoice.lua`
- Added `Mail/MailStorageTransfer.lua`
- Added `Mail/MailStorageUI.lua`
- Added `Mail/MailStorageWire.lua`
- Added `Mail/StorageContext.lua`
- Added `Mail/StorageLocale.lua`
- Added `Mail/StoragePending.lua`
- Added `docs/ACCOUNT_STORAGE.md`
- Added `tests/account_inventory_attachment_ui.lua`
- Added `tests/account_inventory_storage_costs.lua`
- Added `tests/account_transfer_preview.lua`

### FluxLogistics

Starting revision `9d5ca290c40f78f9847383074d898445998ded70`.

- Updated `FluxCraft/Graph.lua`
- Updated `FluxCraft/Locale.lua`
- Updated `FluxCraft/Logistics.lua`
- Removed `FluxCraft/MailStorage.lua`
- Removed `FluxCraft/MailStorageBrowse.lua`
- Removed `FluxCraft/MailStorageEnvelope.lua`
- Removed `FluxCraft/MailStorageInbox.lua`
- Removed `FluxCraft/MailStoragePacking.lua`
- Removed `FluxCraft/MailStorageRecipients.lua`
- Removed `FluxCraft/MailStorageRelayChoice.lua`
- Removed `FluxCraft/MailStorageTransfer.lua`
- Removed `FluxCraft/MailStorageUI.lua`
- Removed `FluxCraft/MailStorageWire.lua`
- Updated `FluxCraft/NetworkOrders.lua`
- Updated `FluxCraft/NetworkUI.lua`
- Updated `FluxCraft/Pricing.lua`
- Updated `FluxCraft/Procurement.lua`
- Updated `FluxCraft/Queue.lua`
- Updated `FluxCraft/UI.lua`
- Updated `FluxLogistics.toc`
- Updated `FluxLogistics_Standard.toc`
- Updated `Tests/mail_storage_attachment_test.lua`
- Updated `Tests/mail_storage_bag_budget_test.lua`
- Added `Tests/mail_storage_bridge_test.lua`
- Updated `Tests/mail_storage_browse_test.lua`
- Updated `Tests/mail_storage_envelope_test.lua`
- Updated `Tests/mail_storage_inbox_test.lua`
- Updated `Tests/mail_storage_packing_test.lua`
- Updated `Tests/mail_storage_recipients_test.lua`
- Updated `Tests/mail_storage_relay_choice_test.lua`
- Updated `Tests/mail_storage_test.lua`
- Updated `Tests/mail_storage_wire_test.lua`
- Updated `Tests/network_inventory_ui_test.lua`
- Updated `Tests/target_load_test.lua`
- Updated `Tools/Package.ps1`
- Updated `Tools/Test.ps1`
- Updated `docs/CLIENT_EVIDENCE.md`
- Updated `docs/IMPLEMENTATION_MATRIX.md`
- Updated `docs/INTEGRATION.md`
- Updated `docs/REQUIREMENTS.md`
- Added `FluxCraft/MailStorageBridge.lua`
- Added `FluxCraft/Stockpile.lua`
- Added `Tests/stockpile_cost_basis_test.lua`

