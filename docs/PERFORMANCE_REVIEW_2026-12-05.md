# FluxUI and FluxLogistics performance review

Stockpile price inputs reuse the eight visible cards. Account Inventory positions the return control during existing view changes. Returning restores the existing filter and size state. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-card-prices-and-return-navigation)

Account Inventory uses the compact size supplied by the registered Stockpile editor and restores the previous size on return. Its Restock shortcut reuses the same dock. Eight reusable cards share a single account snapshot and recalculate account quantity totals on existing inventory or policy changes. Paging and item metadata updates repaint the visible cards. Default Stockpile routing sorts candidates from the existing reachable-character list and uses no extra scans or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-restock-targets-and-crafting-supply)

The Stockpile toolbar updates through the existing Account Inventory registration notification. Item drop reads cursor metadata on the native interaction and resolves a missing link from its cursor item location when available. It adds no polling to either viewer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-toolbar-and-item-drops)

Waiting transfers index their reserved slots on demand and rebuild the index on queue changes. The waiting list has no worker or timer. Ordinary vendor restock takes at most one exact baseline per distinct attempted item in the existing command pass and uses one shared confirmation read per merchant bag pulse for outstanding receipts. In-game timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---approved-transfer-queue-and-vendor-acquisition-receipts)

Mailbox fit uses existing lifecycle events and coalesces display and anchor changes. The fit reads at most two layouts after a native placement update. Logistics rows are built when first opened, and the companion qualifies at most eight rows for each phase. Companion order notifications refresh the visible Transfer or Logistics page once per update. Live frame timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---responsive-mailframe-and-logistics-actions)

Tracked shipment cost uses a parcel’s saved attachment journal and existing cost ledger. The vendor checks extra bag and Buyback evidence only for sale candidates with historical lots. The mailbox ownership check runs only during an open visit with TSM’s public API available. Viewport checks reuse one pending layout update for display and scale events. Desktop fixtures verified cadence and event deduplication. Live frame timing and taint still require an in-game run. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---tracked-stock-costs-and-mailbox-ownership)

Variant-aware request badges use the existing revisioned order projection. Exact pickup observations can resolve several requests in one native inbox traversal. Stockpile assignment display uses shared candidate ordering and its existing snapshot rows. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-stock-requests-and-assigned-bankers)

Stockpile checks cold merchant inventory through FluxUI’s existing index and merchant notifications. Merchant checkout takes a carried variant baseline only for an authorized purchase. Native profession associations are built lazily from cached recipes and reused until existing recipe writes invalidate them. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-merchant-purchases-and-native-profession-rules)

The embedded Stockpile editor reuses the companion’s editor and gates refreshes on effective visibility. The Baganator bank attaches no additional footer. Mail Storage records its successful open-only subscriptions for close cleanup. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---embedded-stockpile-and-forever-mailbox-fixes)

Vendor cost attribution captures the exact carried variant at final purchase validation and verifies it when the total carried increase equals the authorized purchase. The same receipt is shared across grouped jobs. No vendor poll or separate history was added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---local-vendor-acquisition-costs)

The Stockpile browser includes known category names when it refreshes its existing policy list. Category settings are generated when the dropdown builds and reuse the qualified character roster. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-category-defaults-editor)

Preparing from Stockpile reads fresh Account Inventory and existing bag eligibility on click. It uses the same parcel planner and coalesced transfer events as Account Inventory. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-transfer-preparation)

The provider-independent acquisition observer uses the existing native purchase callbacks and bounded receipt context. The simulation found zero additional frames, timers or inbox scans during publication. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---manual-auction-costs-with-syndicator)

Stockpile purchase attribution adds data to the existing native purchase request and receipt. It adds no auction searches, receipt polling or retained history journal. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-purchase-receipt-provenance)

The Stockpile browser reuses five category rows and eleven item rows. The list sorts on policy revision or explicit open and requests item names for visible rows. Inventory refreshes that preserve the policy selection and filter reuse the list. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-categories-and-purchasing-character)

Stockpile reads retained history only when the History page is active. The page reuses the filtered result across paging and unchanged cost revisions, and refreshes on qualified mail journal updates and provider handover. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-purchase-and-transfer-history)

Craft commitment reads run for the selected Stockpile policy. The material hover and purchase planner skip this read. Exact-variant attribution reuses the inventory snapshot’s stock index. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-crafting-commitments)

Only the open Stockpile panel checks transfer eligibility. It verifies matching carried stacks and coalesces inventory and queue updates. Purchase planning and material hover skip the new read. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-transferable-carried-quantity)

The Stockpile display reuses existing inventory rows and only runs auction receipt matching when the queue contains a matching confirmed receipt. It adds no mailbox scan or polling loop. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-incoming-and-paid-receipt-counts)

Stockpile reads current auction depth and the selected quote adapter. The change adds no scan, timer or purchasing loop. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-market-reference-and-current-offers)

The Stockpile display reuses observed costs. The budget reads the specific item’s owner lots and checks any held shipment by reference. Material hover skips the scope and budget read. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-historical-price-and-budget-scope)

Historical sorting caches one summary per visible item identity and ledger owner for the query. A scoped ledger read visits the requested owner’s lots directly. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-inventory-historical-cost-scope)

Stockpile tooltip lookup runs only on hover, briefly reuses the Account Inventory snapshot and skips pending purchase and budget reconciliation. No polling timer or live scan was added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---flowcraft-material-stockpile-tooltip)

Remaining cash uses accepted requirements and the existing purchase journal. It does not open a market or inventory scan and reads linked supply through the existing queue path. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---flowcraft-remaining-cash-estimate)

Hovered local queue jobs reuse one historical lookup per exact identity within the group. The change adds no separate inventory read, market query or timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---flowcraft-queue-tooltip-cost-basis)

The selected cost basis reuses the workbench valuation and accepted yield forecast. Repricing adds no inventory or market scan and no timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---flowcraft-display-cost-basis)

On bank close, the cost observer runs a final reconciliation only for a pending action. It reuses the retained snapshots and adds no scan request or idle timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---warband-bank-close-and-reopen)

Bulk deposit reads existing snapshots at the native click and once at the bounded settlement. It adds no idle listener, per-frame work or provider scan. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---bulk-warband-bank-cost-custody)

The observer reuses completed bag and bank snapshots. It scans for the affected variant only while handling a bank action or a pending move and releases the inventory listener on settlement or timeout. No live profiling was performed. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---warband-bank-cost-custody)

The existing before and after craft reads carry per-variant counts for mixed carried rows. Added pricing work occurs only at settlement and creates no second slot scan. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---verified-mixed-craft-reagent-costs)

Dense capacity is recorded during existing slot normalization without extra native scans. Baseline and candidate both had an 8 ms median standalone restore in five synthetic samples covering 103 characters. Raw samples are in the external bank-capacity checkpoint. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---bank-free-capacity-across-provider-handoff)

Reload continuity verifies saved markers once when the provider binds. Only newly appended rows are recorded during the existing cache callback. The change adds no native reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---syndicator-incoming-mail-reload-continuity)

Same-second provider reconciliation checks the saved native list reference and size. It adds no native reads, timers or full scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---same-second-mailbox-provider-handoff)

Incoming mail provenance records the appended tail of the current list in the existing Syndicator callback. It adds no native reads or timers and copies rows only when a mailbox projection applies a pending label. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---syndicator-incoming-mail-append-coverage)

The incoming commodity flag travels through the existing purchase receipt and inventory projection. Projection resolves the canonical identity with Flux's item API only for confirmed incoming commodities. The observer replay found no new scans, frames or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---incoming-commodity-identity-for-stockpile)

Stockpile calculates pending acquisition during its existing budget pass over acquisition jobs. The change adds no Auction House queries, mail scans or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-pending-acquisition-and-target)

The same-envelope dispatch fixture reduced native header reads from two to one. The 200-stack mocked relay used 17 whole-envelope commands or 200 single-attachment commands, with a matching send result. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mail-storage-supply-dispatch-and-200-stack-relay)

Wallet verification reuses the provider’s currency callback and stores one observation per scoped character. It adds a native wallet read for a provider value that differs from the last verified observation. The handoff replay found zero currency work on handed-off built-in events. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---verified-syndicator-wallet-observations)

The stock reminder replay left the saved order revision unchanged on expiry. This verification made no runtime changes. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---pending-expiry-and-saved-inventory-badges)

The wallet path compares existing observation times and the saved confirmation. It does not add provider enumeration, mail scans or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---confirmed-mail-wallet-and-stale-provider)

Variant-specific retirement reuses Account Inventory’s provider quantities. Syndicator publication computes its variant and item maps in the same pass over the existing inbox. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mixed-mail-and-storage-variants)

Shifted inbox reconciliation sorts local records by expiry and walks per-count and per-variant groups. It adds no native inbox reads. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---shifted-mail-variant-deduplication)

The storage forecast reconciliation builds one per-parcel quantity map and uses bounded passes over its native attachment list. It adds no mailbox or bag reads. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---managed-transit-exact-variant)

Single-stack receipt validation uses the existing targeted slot read. Additional native occupancy is read only when attachment metadata is empty. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---managed-single-slot-receipt)

Managed mail absence proof uses the existing parcel search. The cached-index path keeps one header lookup and the uncovered path reuses its native count query. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---managed-mail-unreadable-parcel)

Managed bulk pickup verification checks at most the native attachment limit for the active envelope. It uses no additional full inbox scans or independent timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---relay-undercounted-inbox-header)

The linked craft acquires a second mailbox selection only after the preferred attachment fails capacity evaluation. The fallback caches the existing planner result per exact link and quantity for that selection. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---linked-craft-mail-stack-selection)

Ordinary mail pickup proof adds the chosen slot's item link and a live single-row validation. Count-only mailbox scans keep their existing bounded reads. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---ordinary-requested-mail-pickup-proof)

The full desktop and package recheck passed the synthetic mailbox and stock fixtures. These results establish fixture correctness. Native mailbox throughput, FPS and render timing are still pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---full-desktop-and-package-recheck)

The supply selection calculates capacity once per candidate variant and avoids carrying-slot enumeration when the available empty slots cover its largest candidate. The selected attachment gets a fresh check at dispatch. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---supply-pickup-stack-capacity)

A moved parcel uses the existing live parcel index lookup. Its cached position avoids a traversal when still valid. The worker does not need to rebuild the request for a changed inbox index. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---supply-pickup-parcel-identity)

A desktop replay with 20 unrelated envelopes and three inbox updates during one pending supply pickup measured 60 unrelated header reads before the change and zero after it. The stock refresh ran once the pickup settled. Native throughput remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---supply-pickup-inbox-scan)

Receipt settlement identifies unreadable headers during the existing native lookup and stops early until an inbox or bag update. It adds no native reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---unreadable-inbox-header-cost-receipt)

Manual partial Mail Storage receipts reuse event-driven settlement and the existing timeout. The slot occupancy check reads the native flag only when attachment metadata is empty. No periodic scan was added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---manual-partial-mail-storage-cost-receipts)

Late failure resolution uses the existing receipt and parcel journal. It adds no mailbox scans, timers or bag enumeration. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---late-send-failure-after-observed-delivery)

The last-attachment recovery reads carried slots only at eligible selected pickups and explicit review. Open All, passive inbox events and the request reminder timer do not call this scan. Native timings are pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---interrupted-final-attachment-recovery)

The check for a unique gold-only envelope uses the existing complete inbox snapshot and does not add a mailbox scan or polling. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---interrupted-gold-only-envelope-recovery)

Additional envelope and wallet checks run on request from the recovery dialog. The send and receive workers gain no polling. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---interrupted-inbox-collection-review)

Active output uses the existing capacity calculation only when intake changes a relevant stack or compatible room. The correction adds no native reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---reserve-stack-room-for-running-craft-output)

The Flowcraft change applies identity checks while building the existing display projection and adds no timers or inventory scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---flowcraft-stockpile-cost-policy-identity)

Recent pickup receipts are checked in the existing gold inbox scan. The check adds no native reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stale-cash-header-after-confirmed-pickup)

Cash reconciliation matches the existing row cache only on partial scans and makes no additional native header reads. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---partial-inbox-cash-retention)

Repeat relay funding uses the existing mailbox scan and postage worker. The new funding reference adds no scanner or timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---repeat-relay-postage-after-collection)

The Mail Storage budget runs on dispatch preparation using the existing native postage quote. It adds no timers or background scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mail-storage-batch-postage-before-send)

The mixed draft checks affordability on dispatch. It uses the existing queue repaint and does not add a timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mixed-queue-postage-before-send)

Wallet events refresh the postage color of a visible quoted queue without repainting attachment rows or adding a timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---queued-postage-affordability)

Delayed native removal uses the existing draft refresh and adds no polling or new timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---overflow-replacement-after-delayed-removal)

Queue promotion uses the existing attachment return value with no extra native read or retry timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---overflow-promotion-before-slot-update)

The built-in opening placeholder uses the existing coverage check and adds no scan or timer. Repeated placeholders do not republish saved item rows. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---built-in-inbox-opening-placeholder)

The built-in mail scan exits before attachment reads when the loaded count is below the native total. Repeated partial updates skip publication until completeness can change. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---built-in-partial-inbox-coverage)

The native inbox filter installs one update hook and runs at most one initial filter pass per visible visit. Native redraws continue to use that hook. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-mail-storage-inbox-filtering)

The transfer observer reuses the shared inbox scan and keeps its candidate set through duplicate mailbox opens. Closing detaches the observer. No recurring work was added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-transfer-recovery-lifecycle)

The Select fixture now exercises actual inbox invalidation events during an open session. This verification change adds no runtime work. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-mailbox-interaction-lifecycle)

Mailbox lifecycle uses event callbacks and the existing queue. Duplicate opens keep one pending view sync and closing cancels the queued inbox scan before native reads. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-mailbox-interaction-lifecycle)


The arrival change uses captured parcels and their normalized rows. An unchanged scan emits no additional notification, and no new native calls or timers are introduced. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---item-mail-arrival-publication)


The two match passes reuse the delivered inbox snapshot and issue no new native calls. The partial match pass skips exact matches already assigned, and a zero expiry distance ends the current search. The built-in publication replay retained its 46-call peak. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---same-subject-mail-quantities)


Manual returned batches use the existing bounded manifest proof and receipt wakes. The ordinary inbox burst retains 40 coalesced timers and 40 pending header reads across 40 modeled profiles. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---returned-tracked-batch-receipts)


Receipt button discovery uses the native slot limit and the existing per-button hook tracking. Unrelated addon loads do not scan mailbox controls. The ordinary inbox burst retains 40 coalesced timers and 40 pending header reads across 40 modeled profiles. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-mail-receipt-button-discovery)


The native batch receipt uses the existing click hook and receipt wakes. Proof work starts only after the referenced inbox manifest qualifies. The ordinary inbox burst retains 40 coalesced timers and 40 pending header reads across 40 modeled profiles. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-tracked-batch-receipts)


The tracked delivery menu action restarts the existing bounded collector on request, preserving its pending receipt and skipped identities. The ordinary inbox burst retains 40 coalesced timers and 40 pending header reads across 40 modeled profiles. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---tracked-deliveries-in-open-all)


The attachment browser determines direct collection availability during its existing filter pass. It builds the physical slot map at click time and uses the existing inbox snapshot. The fixture confirms no additional native inbox scans for category changes. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---direct-attachment-collection)


The expiration action uses the days field from existing header reads. The ordinary inbox burst retains 40 coalesced timers and 40 pending header reads across 40 modeled profiles. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---expiring-open-all-collection)


Gold-only pickup avoids attachment slot reads in the collection step. Scoped category checks run only for explicit auction actions. The ordinary inbox burst retains 40 coalesced timers and 40 pending header reads across 40 modeled profiles. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---scoped-open-all-collection)


Stock remainders with a settled parcel use the existing shared Pending wake. The desktop regression verifies that expiry leaves the order revision intact. No native timing was measured. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---pending-reminders-after-partial-delivery)


Open All inspects bulk candidates for rejected stacks only after a qualified failure. Tests still recorded 40 coalesced burst timers and 40 pending header reads across 40 modeled profiles. Native throughput remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-rejected-attachments)


A settled paused Open All worker has no active timers. Explicit resume can rebuild one eligible list. The ordinary burst still coalesces to one progress timer and one pending header read per modeled profile. Native throughput remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-pause-and-resume)


The Open All overflow path adds an event-driven deadline while waiting for the native page. It builds a new eligible list only when more rows become readable. The ordinary inbox burst still coalesces to one progress timer and one pending header read per modeled profile. Native throughput remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-inbox-overflow)


The early-empty header fix reuses the bounded native slot checks and current Open All wake. The scheduling burst still coalesces to one progress timer and one pending header read per modeled profile. Native throughput remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-all-early-empty-header)


Legacy nested mailbox validation runs on the one-time in-memory copy before import. Current layouts and stored inventory reads use their existing paths. No extra mailbox scan or polling was added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---legacy-mail-storage-saved-roots)


A deferred Mail Storage import uses the existing close event. The legacy journal copy is created only after the open-mailbox and destination validation gates pass. No timer or inventory polling was added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---late-mail-storage-migration)


This checkpoint builds and inspects archives and reruns the full desktop suites. Packaged assets and code match the five installed targets. It adds no client runtime code and establishes no in-game timing result. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---five-client-local-release-archives)


Exclusions are grouped by item identity and reason while visiting the selected stacks. Transfer Review prints their full details once per explicit review and caps the list shown in the popup. No recurring work or additional inventory scans were introduced. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---transfer-review-exclusions)


Transfer review reads the existing selected-provider mail cache once per recipient per preview. It walks the current attachment rows and stores a scalar count with each parcel. No native mailbox scans, new observers or recurring timers were added. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---recipient-mail-collection-capacity)


Aggregate character request totals are built in the existing revision-scoped order pass and read once per owner per grid paint. The change adds no native scans or idle callbacks. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---aggregate-character-request-badges)


Pooled direct-request totals use the existing order revision cache and the same open-order pass. The badge reader adds no inventory or mail scans and no polling. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-inventory-request-badges)


The stock request replay checks that an old Pending callback after a new addition performs zero refreshes. The current callback performs one refresh. Closing an expanded draft can record one already-issued parcel through the existing history writer. The receipt change adds no poller, no extra native scans and no recurring timer. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---request-reminders-and-closed-mail-drafts)


General banker skips category and Stockpile policy lookups. Stockpile skips building and sorting the general banker fallback. Both reuse the shared per-preview route cache. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---banker-and-stockpile-route-presets)

Send Excess keeps per-item carried counts and tier membership for each explicit planning or dispatch check. It uses existing restock targets and native bag counts. No recurring scans or timers were added. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---send-excess-from-the-mail-queue)

An explicit override rebuilds the preview from reviewed stack positions and reuses the planner's item-and-destination route cache. Open transfers continue to use existing staging and dispatch checks. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---reviewed-storage-recipient-override)

Grouped routing summaries are built when a player requests a preview. They visit the remaining plan and use cached character and postage observations. No additional inventory or native inbox scan runs on repaint. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mailbox-queued-storage-routing)

The companion fixture verifies an unchanged expiry wake and zero background header or attachment reads during an idle replay. An unrelated item notification leaves the expiry timer in place. This replay measures mocked reads. Native timings are pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---integrated-mail-and-inventory-regression)

The queued Send control uses the draft count and active plan already read by the attachment strip. Recipient keystrokes update only the control, and the click rechecks the native tray before staging. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---typed-recipient-virtual-send)

All-virtual composition uses the existing staging and confirmation work. It reads a small native draft snapshot at validation and at first-parcel dispatch. There is no new timer or mailbox scan. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---virtual-mail-batch-composition)

Automatic ordinary batch dispatch checks the existing native subject and message fields only while a staged parcel is ready to send. The change adds no timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---ordinary-mail-batch-composition)

Remembered storage uses the existing display timer for the next visible parcel expiry. The selector checks cached observations and stops at the first qualifying parcel per character. No native mailbox scans are scheduled by the offline view. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---offline-mail-storage-expiry)

Portable ID-conflict protection reuses the result of the existing subject and address validation. The physical lookup uses its existing inbox search and requires a matching journal parcel. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---portable-mail-id-conflicts)

Portable parcel scope lookup uses one roster and captured-login index per existing inbox scan. The recovery change introduces no new poll or native inbox scan. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---portable-mail-recovery-scope)

Recipient scoping reads three scalar restrictions during the existing roster pass. The regression exercises new relay and normal-mail selection against the same roster. No native timing was measured. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mail-relay-recipient-scope)

Mail Storage uses the existing mailbox wake at the earliest visible parcel deadline. The time-only refresh reads cached parcel rows and publishes one refresh per observed expiry, without rescanning the native inbox. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mail-storage-sidebar-expiry)

One shared attachment timer refreshes the mail and storage regions at the next observed deadline. It is cancelled when the last view closes and does not poll. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-mail-item-expiry)

A desktop sweep over 300 queued stacks and one empty bag position read 25 parcel lists, down from 3,925. The sampled bag lookups after confirming the first parcel read zero parcel lists. Native frame time is pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---large-batch-bag-markers)

Manual admission checks queued quantities from the current selection. The matching-stack gesture reuses its existing preflight and avoids repeating the reserve scan for each accepted stack. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---overflow-stack-protection)

Bulk attach fallback stays within the existing bag selection pass. It adds no polling or retries after an unconfirmed native attachment. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---bulk-mail-attachment-fallback)

The expanded reader reuses the existing deferred refresh on native mail events. It schedules no periodic retries. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---open-mail-reader-recovery)

Routing restrictions use scalar metadata in the existing roster and snapshot passes. They add no client calls, scans or scheduled work. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---explicit-character-routing-scope)

Attached-gold capture shares the existing native Send pre-click and only builds a wallet checkpoint for a qualified draft. It adds no timers or inventory scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---native-gold-send-capture)

The first parcel uses the existing pre-click callback when the expanded queue has pending attachments. The short-lived captured facts add no polling or saved draft fields. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---first-native-batch-parcel)

Reviewed send capture reuses the established native click hook once per eligible parcel. It adds no timers and leaves batch pacing on the existing confirmation path. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---reviewed-native-send-capture)

The account mail forecast builds variant counts in its existing provider count pass. It stores baselines for item IDs in active sends and adds no native reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---provider-mail-variant-counts)

Tracked-envelope variant validation runs after the existing sender, subject, expiry and item-count qualification. It reuses the loaded attachment rows. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---tracked-mail-envelope-variants)

Storage deduplication orders only provider rows sharing an item ID with storage. It reuses the loaded observations and copies the provider table only on a deduction. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---storage-attachment-deduplication)

The current desktop matrix includes bounded acquisition and inbox regression fixtures. Native throughput and frame-time for the current expanded mailbox are pending. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---current-desktop-matrix)

Manual pickup resolves the cached cash observation once at click and reuses the already observed inbox slot during a repeat scan. It adds no timers or native header reads. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---manual-cash-pickup-observation)

The renewal wallet is captured around the existing send and confirmation calls. The change adds no timers, inbox scans or balance polling. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---staggered-mail-renewal-postage)

Parcel cost allocation first visits the exact custody buckets and then the needed alias buckets. It uses existing FIFO cursors and only runs legacy proof verification on an observed proof mismatch. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mixed-mail-item-cost-custody)

Local stock reminders reuse the existing Pending wake and one shared activity read per action pass. There is no per-item timer or inventory polling. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---local-stock-request-reminders)

Account Inventory uses one cancellable wake per open view and repaints the gold caption without rebuilding the item snapshot. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-inventory-gold-expiry)

Consecutive send reconciliation uses the current character's existing wallet checkpoint in the send hook. It adds no polling or inventory work. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---consecutive-gold-send-debits)

Wallet evidence adds one small record per character to the existing inventory snapshot. Gold-only refreshes reuse that evidence and add no mailbox or bag reads. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---account-wallet-observation)

Disenchant hover and click qualify the selected bag link. An exact reserve uses the existing carried-variant scan only when the policy permits disenchanting and requires a minimum reserve. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-disenchant-reserves)

Stockpile qualifies the existing market quote when computing an offer or checkout cap. The change adds no independent search or polling. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---qualified-stockpile-market-quotes)

Stockpile reads category defaults on the explicit item selection or drag. The form adds no polling or inventory refresh events. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-category-form)

The current desktop regression run includes fixture-based work counters. It provides no live frame-time or mail-throughput measurement. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---inventory-and-mail-regression-run)

Stockpile uses the existing reservation index for matching mailbox stacks during target calculation. It adds no mailbox scans or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-mailbox-holds)

Shared hold bounds use capacity totals from the existing reservation traversal. They add no provider reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---shared-bag-and-bank-reserve-bounds)

Storage rows use the existing inventory reservation index and one mailbox bucket per owner. Plain text search still skips the reservation read. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mail-storage-reservation-pool)

Request eligibility only checks a tile's assembled stacks when its character-specific representative is unusable. It adds no provider reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---mixed-character-request-tiles)

Transit tile reduction uses the existing click handler and order reducer. It adds no stock scans or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---reduce-requests-on-transit-tiles)

Binding flags are copied in the existing handoff traversal. The 10,000 live-provider update fixture still shows no extra mirror traversals or synchronization notifications. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---binding-provider-handoff)

Storage history cost uses the existing ledger settlement and bounded history. It adds no mailbox reads or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---storage-history-acquisition-cost)

Storage receipt reconciliation checks the active batch only after the existing exact inbox match. It adds no scans or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---storage-receipt-reference)

The missing-acknowledgement review uses MailFrame open and close events and only publishes when the in-flight reviewed transfer changes recovery state. It adds no polling. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---review-after-mailbox-reopen)

Persisting parcel review uses the existing batch record with one reason and the current parcel's reserve snapshot. It adds no timers or inventory scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---restore-parcel-review)

Native-mode transfer recovery uses the existing expansion path. It adds no timers and skips deferred Send tab synchronization when the tab opened in Native Mail. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---recover-from-native-mail)

Pending reads the cached parcel issue during its existing publication. The action opens the existing Transfers pane and adds no timers or inventory scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---pending-parcel-review)

Review-before-staging uses the existing live preview and a local review status. It adds no mailbox calls or timers. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---review-before-staging)

Review remaining scans carried slots on the explicit review action and passes matching rows through the existing transfer preview. Panel refresh adds no carrying inventory scan. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---review-remaining-parcels)

Transfers renders the last dispatch issue from local parcel state. The live draft attachment read added for cancellation runs on the explicit Cancel action. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---staged-parcel-recovery)

Reviewed dispatch probes policy floors once per item and current routing once per identity. The preflight runs only at addon submission and reuses the existing deferred Send timer. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---reviewed-parcel-dispatch)

A transfer review caches the reserve lookup by item and reads the carried variant count only if a matching row reaches the guard. Staging starts a fresh guard for each parcel. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-transfer-reserve)

Stockpile route qualification reuses the saved policy and shared item identity resolver. It adds no mailbox or inventory scans. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-routing-identity)

Exact pickup verification uses the shared event and timeout scheduler. It reads a carried variant baseline at dispatch and checks the variant after mailbox progress. The mocked cadence suite passed 947 checks across 20 profiles on each Lua runtime. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-pickup-receipt)

Exact auction pickup filters the existing attachment list and uses the existing whole-stack selection, bag snapshot and dispatch pacing. The collector reads no additional mailbox slots. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-auction-mail-pickup)

Exact auction arrivals use an index of the provider’s published inbox generation. The first variant query indexes the rows and subsequent queries reuse it without native mailbox calls. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-auction-inbox-evidence)

Exact auction settlement reuses the inventory adapter’s carried variant observer. An inventory event reads a variant only when a listing receipt awaits collection, at most once per matching variant in that pass. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---exact-auction-collection)

The ordinary built-in inbox fixture allocated no rows on an unchanged 1,600-attachment scan. A separate 128-attachment watched auction fixture made one link read per attachment and peaked at 48 native reads per frame, inside the existing scan budget. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---auction-inbox-variant-evidence)

Stockpile resolves the policy identity once per inventory pass and uses the existing inventory rows and auction listings. The extra checkout check is one identity comparison. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-variant-evidence)

Stockpile reuses the inventory snapshot’s item index and resolves reservation data once per policy evaluation with matching physical stock. The query skips gear inspection, and the change adds no timers or inventory scans of its own. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---stockpile-reservations)

Unreadable inbox state uses the existing bounded mail scheduler. The Open All fixture still reads and classifies each readable header once. Mail scheduling passed 4,740 checks and restock passed 5,040 checks per Lua version. Lua 5.1 checked 180 prototypes with at most 25 upvalues. [Client evidence](CLIENT_VALIDATION.md#12-december-2026---unreadable-mail-actions)

Native self-relay attribution reuses the active pickup observer and the stored parcel source list. Each verified pickup checks the contributing source lots for its items, and neither pickup path starts a separate scan. Lua 5.1 checked 268 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-self-relay-pickup-cost)

Native cost recovery extends the existing short-lived receipt observers. Only a qualified collection attempt checks envelope changes and matching bag counts. No recurring scans were added. Lua 5.1 checked 311 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-storage-pickup-cost)

Attributed Mail Storage deposits reuse the existing transfer ledger and native storage scanner. A missing acknowledgement only rereads the candidate envelope. A managed collection performs one transfer receipt after the existing bag-delta check. Lua 5.1 checked 364 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-deposit-cost-custody)

Ordinary cost recovery saves the FIFO source evidence for one submitted parcel. It reuses the candidate-only inbox observer and performs no additional inbox scan. Lua 5.1 checked 165 prototypes with at most 13 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---ordinary-transfer-cost-recovery)

Self-relay submission records the source lot prefix used for the parcel. Recipient qualification uses the existing sliced storage scanner and rechecks the candidate envelope. The ledger reads only enough lots to cover the parcel when computing allocations. Lua 5.1 checked 332 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-cost-after-lost-acknowledgement)

Mail Storage delivery evidence runs within the existing sliced scanner. The proof rereads only the candidate envelope and removes its saved details when recorded. Lua 5.1 checked 479 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-batch-delivery-evidence)

Recipient delivery evidence subscribes to the existing sliced inbox scan only for characters with candidate records. Each shared snapshot indexes candidate subjects once. The native recheck covers one candidate envelope at a time, and the observer detaches after resolution. Lua 5.1 checked 573 prototypes with at most 35 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---unverified-recipient-delivery-evidence)

A manual skip records at most the selected parcel’s items in a separate history capped at 100 entries. History merges the bounded lists when opened. No new inbox scans, event handlers or timers were added. Lua 5.1 checked 833 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---unverified-transfer-recovery)

Live reserve checks occur on parcel staging. Cumulative stack checks reuse one live carried count per protected item per stage attempt. No scans or timers were added. Lua 5.1 checked 286 prototypes with at most 13 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---live-transfer-reserves)

Capacity review sums stack counts on the existing parcel plan. An explicit recipient resolves once per preview through the shared character roster. The change adds no events, recurring work or inbox scans. Lua 5.1 checked 902 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---transfer-collection-capacity)

The transfer preview aggregates the identities in each parcel, then advances temporary cursors in existing cost lots. It reads only the needed lot prefix and reuses alias resolution across parcels. Lua 5.1 checked 219 prototypes with at most 13 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---transfer-preview-fifo-cost)

Gear-set observations reuse protected slots from the existing allocation pass. Offline inventory reads look up the matching character and provider. The sorted set signature is cached until the gear-set index rebuilds. Lua 5.1 checked 517 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---offline-gear-set-observations)

The relay cost ledger reads the native draft on submission and at most the origins of the single attachment on confirmed pickup. The fixture uses the existing bulk relay path. Lua 5.1 checked 301 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-cost-custody)

Managed storage pickups reuse the indexed storage selection and existing receipt scheduling. Cost allocation checks at most two qualified identities. Lua 5.1 checked 585 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---managed-storage-pickup-cost)

The Pending projection reads one activity timestamp per requester. It uses the existing earliest-expiry wake. Lua 5.1 checked 571 prototypes with at most 26 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stock-request-reminder)

Gold Ledger tooltips read confirmed inbox cash and reuse one expiry timer. Hovering no longer asks for an auction-owner observation. Lua 5.1 checked 835 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-gold-excludes-transit)

Renewal postage groups active returned parcels by recipient after the existing return pass and uses the existing inbox header scan for collection. Lua 5.1 checked 303 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-renewal-postage)

Stockpile reads the existing active acquisition list when evaluating a policy. Lua 5.1 checked 560 prototypes with at most 36 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-purchase-budgets)

Stockpile counts Mail Storage in the existing snapshot pass. The 1,000-item regression checks that transfer to bags preserves target coverage. Lua 5.1 checked 243 prototypes with at most 16 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-counts-mail-storage)

The bulk click clamps against the same availability read used to reserve the items. Lua 5.1 checked 481 prototypes with at most 23 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shift-click-stock-request-limit)

The shared snapshot skips listed-auction records entirely and discards any old cached listing during an incremental update. Lua 5.1 checked 451 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-excludes-auction-listings)

Direct mail requests prefer the indexed storage lookup and process one verified outgoing parcel per wave. The 190-potion replay uses four parcels. The checked companion code contains 687 Lua prototypes with at most 26 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---large-mailbox-stock-requests)

The outgoing stock overlay uses the current inbox proof and counts for the existing item pass. The checked FluxUI sources and fixtures contain 404 Lua prototypes with at most 27 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stale-outgoing-item-mail)

The shared tile pool reuses its existing countdown and stops it when reassigned to stock. Stock request badges still use one source reader per refresh. Lua 5.1 checked 779 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-cooldowns-and-stock-requests)

In a 12,000-receipt desktop replay, completed-history sorts fell from 2,000 to eight for steadily arriving receipts and from 2,000 to one for receipts recorded in the same server second. The history cap and current-second replay checks still passed. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---acquisition-history-compaction)

Mail counts reconcile within the inventory snapshot using indexed item IDs. The Forever compatibility match sorts a candidate set only when the old built-in cache and storage both contain that item. Lua 5.1 checked 342 prototypes with at most 27 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-stock-count)

Intermediate recovery checks one output and the saved input IDs through the existing reliable carried snapshot. Linked storage checks reuse the capacity simulation on an exact attachment candidate. Lua 5.1 checked 801 prototypes with at most 36 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---craft-bag-space-after-profession-change)

Managed mail shares a pickup timestamp. Receipt events wake the existing schedulers, and cooldowns coalesce duplicate wakes. Mail Storage retains its bounded inbox scans. Lua 5.1 checked 425 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-mail-pickup-cadence)

Account Inventory binds each view to its saved preferences on open. The render path uses a filter override only when a saved owner or source is unavailable or a soulbound override applies. Lua 5.1 checked 325 prototypes with at most 49 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-view-preferences)

Inventory tiles omit the per-tile mail count pass. A stock decrease sorts only matching editable orders and publishes one request update. Lua 5.1 checked 661 prototypes with at most 48 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-stock-request-controls)

Gold reconciliation uses the current sliced inbox scan and local wallet events. A verified pickup from a partial item inbox briefly listens for the existing bag publication and checks only the item IDs in that envelope. FluxLogistics uses its coalesced stock refresh for bank and Warband movements. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---manual-mail-and-stock-reconciliation)

Inventory tiles omit the mail label font string and paint calls. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-mail-item-tiles)

Aggregate queries build a single item-to-variant lookup over the current snapshot. Tooltip summaries check the provider’s ammo slot only for characters with a positive equipped count for the hovered item. Lua 5.1 checked 521 prototypes with at most 48 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---ammo-stock-and-item-aggregation)

Shared item slot art uses the existing tile pools in both grids. Lua 5.1 checked 410 prototypes with at most 48 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-mail-item-slot-art)

Account Inventory no longer builds the Mail Storage tooltip count for its item tiles. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-tooltip)

Item mail uses the existing inventory event batch, the shared inbox scanner only when the current character has tracked ordinary mail, and the Mail Storage scan for managed mail. The Lua 5.1 check covered 695 prototypes with a maximum of 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---confirmed-item-mail-in-account-inventory)

Gold-mail reconciliation stores one wallet checkpoint per sending character. Account displays use keyed lookups, and existing native money events and sliced mail reads reconcile the checkpoint and receipt. Lua 5.1 checked 448 prototypes with at most 48 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-gold-mail-reconciliation)

Relay postage is matched during the existing sliced inbox scan. The shared mail worker serializes gold and item commands and retains the funding state in the existing parcel data. Lua 5.1 checked 452 prototypes with at most 56 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-relay-postage-funding)

Removed the duplicate Baganator inventory footer control and its fallback layout refresh. Lua 5.1 checked 240 prototypes with at most 48 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---baganator-inventory-footer)

Concurrent inventory uses one bounded tile pool per presentation and one coalesced snapshot per inventory event batch. Each visible view applies its own filters. The Lua 5.1 check covered 410 prototypes and found a maximum of 48 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---concurrent-account-inventory-views)

The shortcuts reuse the account viewer and its selected-source filter. Baganator callback updates are tied to the existing header arrangement and combat-end events. Crafting-order history is recorded at confirmed mail operations and uses the existing bounded parcel history. Lua 5.1 checked 1,071 prototypes with at most 44 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-bag-bank-and-mail-inventory)

Character-specific soulbound visibility adds a scoped preference lookup to the existing inventory filter. It uses the same item query and tile pool. Lua 5.1 checked 218 prototypes with at most 44 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---per-character-soulbound-inventory-filter)

The character-bank launcher reuses the scoped roster and existing snapshot capacity reads. It changes the soulbound query only for the current character's standalone bank. Lua 5.1 checked 488 prototypes with at most 49 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---character-bank-in-account-inventory)

The native bag Account Inventory handoff reuses the bag header update and the existing shared view. Lua 5.1 checked 485 prototypes with at most 49 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-bag-account-inventory-button)

Open All checks a client-limited set of slots and scans carried bag stacks only at the reserve. The 40 scheduling profiles kept one coalesced burst wake and one pending header read each. Lua 5.1 checked 52 prototypes with at most 23 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---open-all-final-multi-attachment-mail)

The title drag region uses widget drag callbacks. Position is saved on release or close, and no polling is needed. Lua 5.1 checked 212 prototypes with a maximum of 40 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-window-dragging)

History reads the current stockpile policy only for a recorded item in the selected parcel. Outbound cost display sums the existing ledger moves. Lua 5.1 checked 352 prototypes with a maximum of 35 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-policy-links-in-mail-history)

History filters use the existing bounded ledger. A filter pass resolves each distinct item identity at most once and scrolling reuses the built rows. Lua 5.1 checked 162 prototypes with a maximum of 35 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-and-transfer-history-filters)

Open-mail reader updates stay coalesced and check the existing bounded native attachment list. The reader reuses its tile pool. Lua 5.1 checked 150 prototypes with a maximum of 35 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---open-mail-attachment-refresh)

The storage grid keeps its existing pooled viewport. The compact fixture displays 48 tiles, and tab anchors update only when storage availability changes. Lua 5.1 checked 514 prototypes with a maximum of 40 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---compact-mail-storage-pane)

The standalone viewer grows the existing item tile pool only when the viewport needs more tiles and reuses them after shrinking. The compact mailbox grid still shows 48 tiles in the layout fixture. Lua 5.1 checked 211 prototypes with a maximum of 40 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-bag-and-bank-account-inventory)

The mailbox inventory control layout reuses the existing dropdowns and tile pool. The layout fixture still fits 48 tiles in the compact pane. Lua 5.1 checked 348 prototypes with a maximum of 38 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-inventory-controls)

Self-mail relay selection checks the existing eligible roster once. It uses persisted mailbox observations and adds no polling or native position reads. The relay and forwarding fixtures pass. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---self-mail-relay-priority)

Trainer price reads coalesce native updates and stop on trainer close. Gold-only automation has bounded retry attempts while its unchanged draft awaits the native Send button. Lua 5.1 checked five modules and 366 prototypes with a maximum of 53 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---automatic-training-gold-and-mail-submission)

The in-transit gold ledger reuses the bounded inbox scan. Account Inventory repaints its balance directly for a pending-gold-only update, without rebuilding the item grid. Lua 5.1 checked six modules and 473 prototypes with a maximum of 38 upvalues. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---confirmed-gold-in-transit)

Account stock applies one exchange policy per snapshot and invalidates retained inventory regions when the reachable owner set changes. FluxLogistics filters before aggregating stock and recipe rows. Lua 5.1 checked 12 modules and 988 prototypes with a maximum of 52 upvalues. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---client-aware-account-inventory-and-gold)

Pending gold planning shares the existing recipient and wallet observations. It skips roster reads for characters without relevant limits or banker assignments. Lua 5.1 reports a maximum of 52 upvalues across the changed runtime modules. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---pending-gold-and-temporary-limits)

The matching-stack shortcut scans carried slots on demand and validates the matching rows before staging. Modifier events for click capture are registered only during the mailbox session. The category attachment work fixture still reports 25,060 availability reads across its existing scenarios. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---attach-matching-mail-stacks)

The inventory redistributes spacing within its existing tile pool. Lua 5.1 checks across the six changed modules found a maximum of 38 upvalues. Native rendering and timing remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-spacing-and-coin-balances)

Transfer review reuses the native draft reader, caches destination resolution by item identity as before, and keeps the confirmation list to eight stacks. Lua 5.1 reports a maximum of 36 upvalues across the three changed modules. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---storage-transfer-review-and-routing)

The expanded inventory density reuses its existing tile pool. Visible craft counts use one account queue projection per refresh, and live gold changes update the footer without rescanning item observations. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---inventory-craft-queues-and-gold)

Gold offers use the known recipient roster, observed wallet amounts and current native postage. Cooldown labels reuse the shared ticker. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---gold-restock-and-contextual-postage)

Mailbox cooldowns share the existing Account Stock ticker. Hidden or reassigned tiles release their cooldown watch. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-craft-cooldowns)

Gold formatting uses the recipient roster's existing balance observations. Funding estimates are evaluated on hover or target selection and use the existing order view. No native timing was measured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---recipient-balances-and-postage-funding)

Interrupted collection review uses the existing inbox snapshot and revalidates matching candidates only when the player opens review. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---interrupted-inbox-review)

The moved controls expose more rows from the same fixed item frame pool. Native frame time remains unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-inventory-grid-and-badges)

Recipient cards use a fixed pool of up to five skill badges per card. Skill and role lists are prepared when the roster is refreshed. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---recipient-skill-row-and-delivery-buttons)

The mailbox combines search results from the existing stock snapshot and cached craft catalog. Both use the same fixed tile pool. No native timing was measured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---crafts-in-mailbox-inventory)

Primary profession icons reuse two fixed widgets per pooled recipient card. No new polling or catalog scan was added. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-primary-profession-icons)

Ordinary item request updates redraw gold badges in the visible frame pool. The companion reads cached request maps. No native frame time was measured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-request-counts)

Recipient rows reuse a bounded pool and recalculate visible rows when the mailbox changes size. The optional Crafts source uses the companion snapshot cache. Seven desktop fixtures passed on both Lua versions. This pass did not measure native frame time. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---readable-mail-header-and-inventory-actions)


Send Mail uses a fixed pool of up to seven alt cards and repacks its visible rows after a sidebar size change. Recipient metadata uses cached observations and the relay preview runs on hover. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---recipient-cards-and-pinned-self-relay)

The Open Mail right pane allocates a fixed attachment tile pool. Reader updates use the current envelope and Blizzard's attachment list, and coalesce following native mail refreshes. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---fitted-open-mail-pane)

The expanded Inbox reuses Blizzard's Open Mail frame and its native mail refresh. It adjusts the frame when the message opens or the presentation changes. The reader has no new scan or frame update loop. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---opened-mail-in-the-expanded-inbox)

The Account Inventory tile menu computes item details only when explicitly opened. It consolidates observed stacks by owner and location and caps the displayed location list at five entries. The fixed item-button pool is reused. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-item-details-action)

Mailbox button labels are measured during construction. Returning to Native Mail schedules one Blizzard refresh after the captured geometry is restored. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-mail-geometry-restoration)

Send Mail builds the ten role cards once per assignment pane. General banker ranking reads the shared roster when creating a self-storage relay. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---role-cards-and-general-banker-relays)

The Send Mail recipient panel uses one fixed assignments cell alongside the existing pooled alt rows. The cell remains in place during filtering and scrolling. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---pinned-my-assignments-cell)

Forever relay recovery queues the existing worker on mailbox open for a saved empty-envelope receipt. It reuses the bag stock reconciliation in the worker. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---forever-relay-pickup-recovery)

The mailbox assignment editor reuses six visible rows in each searchable list and uses profile and category reads for the selected character. It adds no account item enumeration. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---direct-character-assignment-editor)

The recipient panel reuses five rows and their role badges. Search filters only when its input or recipient source changes. Scroll and delivery mode reuse the filtered results. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---compact-searchable-recipient-rows)

Each recipient refresh resolves roles and category assignments once before repainting its five pooled rows. Recipient tooltips use the cached assignments. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---recipient-preferences-and-current-character-assignments)

Bag shading indexes live native attachments once per refresh by link and quantity before visiting visible buttons. Deferred native Send checks only the captured draft and stops on a tab change. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---persistent-alt-list-and-temporary-draft-queue)

Direct virtual sends reuse the current planner and single native draft. They stage one parcel per confirmation, and tab changes invalidate an existing continuation wake. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---direct-alt-sending-from-a-virtual-queue)

The Assignments page reads character profiles and category rules without enumerating account item observations. Alt List reads role labels when its recipient source refreshes and reuses five rows. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mailbox-character-assignments)

Mail Storage batch recovery reuses the sender's pending draft and deposit operation. Linking a parcel uses a single lookup by the pending deposit ID and adds no inbox scan. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-batch-recovery)

The expanded mailbox no longer resizes on Inbox and Send tab changes. The Alt List populates its existing reusable rows when opened. The attachment display keeps its bounded tile pool while planning accepts every eligible carried stack, including the 300-stack fixture. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---full-carried-stack-queue-and-fixed-mailbox-size)

The compact mailbox keeps the existing attachment tile pool. At the Forever fixture width it starts with seven columns in two rows and fits up to 30 slots after scaling down. Native draft updates reuse tile anchors and unchanged artwork. The inline recipient list reuses four rows and existing draft invalidation. Open All uses the shared bounded timer to confirm an outstanding command on the final message. Incoming History merges two bounded journals only when requested. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---compact-mailbox-and-incoming-receipts)

Grouped history reuses twelve rows for the batch list and parcel details. It groups the bounded journal in memory and resolves item names only for the open detail. It adds no mailbox scan. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---grouped-transfer-history)

Capture the native draft once at submission and retain at most 100 confirmed send records. History rendering still uses its fixed pool of labels. Live frame timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---confirmed-native-parcel-history)

Queued send readiness uses the existing 150 ms delay and bounded retry count. It inspects only the reviewed parcel’s carried slots and performs no inventory-wide scan. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---queued-send-readiness-after-confirmation)

Gray markers reuse pooled button textures. Visible bag enumeration for marking runs while an outgoing queue or journal exists, and a native postage repaint reuses the coalesced draft update. The desktop checks cover repeated paints and restoration. Live frame timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-header-for-queued-postage)

The overflow handoff uses the existing cached carried-bag membership lookup and reads only the selected slot. The receiving capacity path enumerates that same carried-bag list when an exact selection cannot use free slots above the reserve. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---carried-bag-lookup-for-overflow)

## 11 December 2026 - Bind bag clicks before the first overflow

Visible bag button traversal runs on the full-draft transition and coalesced bag layout changes during a full draft. Category filtering caches one result per item variant and shares the existing inbox snapshot. The fixture verifies that category changes, search and metadata refresh add zero native inbox reads. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---bind-bag-clicks-before-the-first-overflow)

## 11 December 2026 - Drop target for mail overflow

The drop target uses an existing pooled slot and reads a single carried stack before and after the cursor clears. It adds no polling or inventory scan. Native timings remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---drop-target-for-mail-overflow)

## 11 December 2026 - Interrupted attachment collection

Recovery keeps at most one submitted action per character and clears the entry after confirmation or explicit review. The sidebar reads the saved record when painting an attachment page. Recovery does not schedule another scan or native mail command. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---interrupted-attachment-collection)

## 11 December 2026 - Selected attachment collection

The default native Inbox adds no attachment scan. The Attachments sidebar starts observation when opened and uses a 49-slot display pool. The collection worker processes one native command at a time and inspects up to 12 envelopes per pass when it needs to skip rows. Partial-stack capacity is calculated once per pass when free slots are unavailable. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---selected-attachment-collection)

## 11 December 2026 - Native mail with Flux tools on the right

The default native Inbox uses Blizzard’s observations. The separate attachment observer stays inactive during the native Inbox presentation. The Send Mail strip pools its visible slots inside the left column. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---native-mail-with-flux-tools-on-the-right)

## 11 December 2026 - Queued Send Mail controls

The overflow input region follows the hovered bag button only during a full expanded draft. It checks at most once per 0.05 seconds while the mailbox is open. Bag dimming refreshes existing marked slots on queue changes and bag updates. Client timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---queued-send-mail-controls)

## 11 December 2026 - Unified Send Mail attachment strip

The strip uses at most 32 visible slot widgets. Additional stacks extend the scroll range and reuse the same widgets. Only the displayed native draft slots are represented by native slot proxies. Desktop contract tests passed. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---unified-send-mail-attachment-strip)

## 11 December 2026 - Compact mailbox queue

The 24 visible queue buttons became 21 after the final width reduction. Scrolling reuses those buttons and the flattened parcel plan. The bag picker enumerates carried slots on entry and bag changes while visible. Native frame time and visual checks remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---compact-mailframe-and-outgoing-overflow)

## 11 December 2026 - One expanded Blizzard MailFrame

The expanded content reuses the shared inbox observation and the existing pooled Storage grid. MailFrame geometry changes on mode transitions. The parchment pieces are reused when the content size is unchanged. Current tests verify lifecycle and placement contracts in desktop mocks. Native rendering and timing remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---one-expanded-blizzard-mailframe)

## 11 December 2026 - Blizzard mailbox expansion

The Send view reads occupied native attachment slots on view entry and native draft updates. The pane reserves its layout width only while expanded. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---blizzard-mailbox-expansion)

## 11 December 2026 - Flux Mail return control

The return control follows the existing mailbox visibility events and shares the inbox observer when Flux Mail opens. The installed-source fixture confirms that another consumer reads the same snapshot with zero additional header or link reads. Native timing remains pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---flux-mail-replacement-and-return-control)

## 11 December 2026 - Shared inbox observation

Five mocked workloads used 200 envelopes and 1,600 attachments each. Each performed 200 header reads and 3,400 direct mailbox API reads in total, with at most 24 reads per observer slice. Three consumers shared the snapshot. Thirty redisplays performed zero additional reads. The five simulated runs each took 2 ms at the fixture clock's resolution. Native latency and frame-time measurements remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---shared-inbox-and-grouped-attachments)

## 11 December 2026 - Stockpile destination search

The Stockpile query reuses each identity's policy within one pass. Five alternating Lua 5.4 pairs used 12,000 rows over 120 distinct identities. Both revisions returned 60 groups and 6,000 items. Policy lookups fell from 12,000 to 120 per pass. The median was 4 ms for each revision, with ranges of 3–5 ms and 2–4 ms. This was a synthetic query with a simple policy fixture. Native latency remains unmeasured. The raw samples are in `stockpile-query-benchmark.json` in the destination checkpoint. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stockpile-destination-search)

## 11 December 2026 - Mail-source request packing and gear-set details

The Forever mail retry reuses the bounded attachment planner and its existing reconciliation pass. The Account Inventory gear evidence reads the existing lock maps and qualifies the live link only at a positive slot. Only an open protected search refilters on gear lock refresh. The existing inventory scan, slot allocation, and rebuild timers still own their cadence. Native latency and frame time remain pending. [Mail replay](CLIENT_VALIDATION.md#11-december-2026---multi-stack-requests-from-mail-storage) · [Gear-set checks](CLIENT_VALIDATION.md#11-december-2026---account-inventory-gear-set-protection)

Five alternating Lua 5.4 pairs used the same saved fixture with 12,001 observations. Snapshot medians were 55 ms and 56 ms, both with a range of 54–60 ms. Plain search medians were 55 ms and 54 ms, with ranges of 51–62 ms and 52–64 ms. This comparison covers the existing desktop snapshot and search path. The raw samples are in `plain-search-timing.json` in the gear checkpoint.

## 11 December 2026 - Account Inventory stock details

Stock tooltips and quantity searches lazily index the current snapshot by item ID. Each quantity search takes one companion hold snapshot. Plain search and expiry, policy and protection searches do not request the hold maps. While the window is open, related companion updates coalesce and refilter the applicable searches or the Stockpile tab. The 12,000-row fixture still uses 72 item buttons. Native latency, frame time and memory measurements remain pending. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-stock-details)

Five alternating Lua 5.4 pairs used the same saved fixture with 12,001 observations. Snapshot medians were 64 ms and 62 ms, with ranges of 60–79 ms and 58–85 ms. Plain search medians were both 63 ms, with ranges of 60–73 ms and 61–72 ms. The raw samples are in `stock-desktop-measurement.json` in the external checkpoint. The ranges overlap and the samples cover synthetic inventory only.

## 11 December 2026 - Syndicator handover comparison snapshot

The transition keeps the existing comparison snapshot across standalone sessions. A full copy occurs only if that snapshot still aliases the provider's live root at restore. The handover adds no per-event traversal or callback. Five desktop samples recorded 6–11 ms of restore time and 13–17 ms of reconciliation time on the synthetic account. Native latency, saved file size, and peak memory remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---syndicator-handover-comparison-snapshot)

## 11 December 2026 - Account Inventory soulbound filter

The binding filter reads the slot flags already available in the provider and applies a per-row predicate before grouping. The native bag scanner uses the container binding flag and reads the item location only when the flag is unavailable. Equipment binding is read during its existing snapshot refresh. The toggle re-filters the existing Account Inventory snapshot without a new inventory scan. Native timings remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-soulbound-filter)

## 11 December 2026 - Stale character removal

The cached-character deletion checks the roster and open dependencies only at confirmation. It makes one provider deletion request and refreshes the account inventory views after completion. The native store clears the exact character's derived summary and preserves the pending rebuild of any other observed character sharing that summary key. Native deletion latency remains unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---stale-character-removal)

## 11 December 2026 - Account Inventory character details

Account Inventory reads the selected character's profession metadata and category assignments when the player opens Character details. The companion reads saved profession summaries without building the recipe planner's item projection. The native record captures level through its existing character observation. The dialog adds no background callbacks. Native input latency and frame time remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-inventory-character-details)

## 11 December 2026 - Legacy auction sale cost review

The legacy sale review checks the open seller invoice and eligible lots only when the Account Inventory options are opened with the relevant mailbox letter active. Confirmation rechecks the native invoice and the selected lot before committing. The review adds no background work. Native mailbox latency and CPU costs remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---legacy-auction-sale-cost-review)

## 11 December 2026 - Account-wide profession storage rules

The storage classifier builds its item-to-profession index on first use and reuses it across item rows and searches. It rebuilds when the local catalog snapshot or account catalog container changes. An index build visits the saved profession buckets for the active interface. It performs no native scan and does not request the account crafting planner's recipe projection. Native memory and frame times remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---account-wide-profession-storage-rules)

## 11 December 2026 - Bag overlay disenchant costs

The bag overlay performs a carried-bag scan after a permitted disenchant click and rechecks the exact item after a matching successful cast. The bag event listener starts at cast success and the receipt listeners end at settlement, cancellation, or expiry. Hover and passive inventory updates do not start a cost scan. Native CPU, memory, and frame-time effects remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---bag-overlay-disenchant-costs)

## 11 December 2026 - Mail Storage category filter

Mail Storage classifies each distinct item in the displayed owner's storage snapshot on demand when a category is selected. Search changes and category switches reuse those results. Relevant item metadata and shared rule changes invalidate the results and schedule one coalesced refresh when the filtered panel is visible. The filter uses the existing Mail Storage snapshot and adds no per-frame callback. Native CPU, memory, and frame-time effects remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---mail-storage-category-filter)

## 11 December 2026 - Confirmed crafted costs and auction sales

The crafting ledger takes one carried-bag scan for the selected item IDs at craft preparation and rechecks the carried snapshot when the batch settles or enters terminal partial reconciliation. Shipments and craft debits reuse the same FIFO cost lots. Sales reuse the existing owned-auction observer and its requested rows. Native CPU, memory, and event latency remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---confirmed-crafted-costs-and-auction-sales)

## 11 December 2026 - Manual acquisition costs

Native carried-bag verification runs from the manual cost command and its confirmation. It is absent from passive inventory refreshes. Historical Flowcraft memoizes each identity lookup within a projection and shares the quantity allowance across qualified aliases. Replacement estimates reuse cached auction observations and the existing search bounds. Native CPU and frame-time effects remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---manual-acquisition-costs)

## 11 December 2026 - Cost basis through ordinary storage mail

The ordinary native loot path checks the transfer subject at the action boundary. Receipt listeners and bag scans run only for a qualified Account Inventory transfer. The selected-mail worker waits on the receipt before the next tagged attachment. The pending-action panel shows up to five outstanding custody entries. Native CPU, memory, and frame-time effects remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---cost-basis-through-ordinary-storage-mail)

## 11 December 2026 - Successive storage parcels

Native Send Mail observation exits immediately when a transfer plan is inactive. Active plans compare the reviewed attachment set only when the player invokes Send Mail. Pending-action publication coalesces changes and runs outside the send hook. Native frame time and mailbox latency remain unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---successive-storage-parcels)

## 11 December 2026 - Scoped listing scans and transfer staging

The Stockpile button makes one bounded scan through the existing owner. The queue retains only one selected listing per accepted purchase. The split runs only from a reviewed transfer draft. Desktop fixtures verified behavior and all companion packages loaded. Native frame time and mailbox latency were unmeasured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---exact-stockpile-checkout-and-stack-splitting)

## 11 December 2026 - Account Inventory and Mail Storage desktop scale

The Lua 5.1.5 synthetic account contains 36 populated characters, 12,000
distinct item observations and one shared bank observation. Across five
replays, building the snapshot took 50–54 ms and a broad name search took
66–70 ms. Median process times were 54 ms and 67 ms. The viewer used 72
reusable item buttons independent of the number of records. A two-region
notification burst coalesced to one refresh with both regions preserved.
The existing Mail Storage fixtures now run against the FluxUI owner and
exercise bounded scanning, repeat inbox updates and idle behavior.

These are desktop process timings and counts. Native action, frame,
heap, and background-client results are pending.
[Account scale](../tests/account_inventory_storage_costs.lua) · [Window and mailbox fixture](../tests/account_inventory_attachment_ui.lua)
5 December 2026. The external `Flux-performance-2026-12-05-l3sk8vrk` checkpoint contains both complete Git bundles, byte-verified archives of 3,511 FluxUI files and 192 FluxLogistics files, working-tree status, and metadata for 47 available settings files. The FluxUI and FluxLogistics checkouts were on main at `920d0d8c4fb203673190bf532b38d744084f2534` and `5b3f87ae9e9441330baa8eb2e8f12db699c149a1`. The per-file archive manifests represent the dirty working trees. These revisions alone represent the committed code.

## Window resizing

- FluxUI shares the portrait resize wake across unit frames, combines repeated notification work within a frame, and retains the immediate, next-frame and final settling passes for an isolated change. In a 40-frame drag replay with five portraits, full paint calls fell from 1,200 to 405 and timer registrations from 1,120 to 51. The four-portrait fixture fell from 960 to 324 paints and 800 to 51 timers. The test covers final geometry, combat paths, and callback error isolation. [Portrait replay](../tests/unit_portrait_display_burst.lua)
- FluxUI still requests live layout squeeze on every display change. Its auto-scale calculation and final layout request now wait for a half-second pause in size changes. Combat exit lets an active resize timer settle the latest dimensions. Forty distinct size events caused 40 scale computations and 40 simultaneous pending timers in the checkpoint replay. The candidate performed one scale computation, registered two callbacks in succession and held at most one pending callback. Isolated timing, final CVar values, and post-combat application passed on Lua 5.1 and 5.4. [Scale replay](../tests/display_resize_scale.lua)
- FluxLogistics still positions the visible workbench, stock tabs, and Auction Shopping controls immediately. Resize only rebuilds shopping entries when row capacity changes. Normal data events and combat exit retain their full refresh. In the 240-update desktop model with paired scale notifications, each Classic workbench, Forever Shopping, and Classic Shopping case went from 480 full refreshes or builds to zero at stable row capacity. A capacity change still rebuilds once. All 93 companion suites passed, and the five package manifests passed simulated load checks on both Lua versions.

### Desktop resize CPU and allocation

| Replay per process | Lua | Pairs | Median desktop time | Heap growth with GC paused |
| --- | --- | ---: | ---: | ---: |
| 100 five-portrait drags, 40 resize ticks each | 5.1 | 5 | 69 → 37 ms | 13,312,026 → 8,068,826 bytes |
| Same portrait drag | 5.4 | 5 | 58 → 27 ms | 7,425,408 → 1,647,680 bytes |
| 240 Classic profession viewport updates | 5.4 | 7 | 26 → 7 ms | 1,377,913 → 767,296 bytes |
| 240 Forever Auction Shopping viewport updates | 5.4 | 7 | 53 → 1 ms | 6,688,515 → 40,264 bytes |
| 240 Classic Auction Shopping viewport updates | 5.4 | 7 | 63 → 1 ms | 6,701,955 → 40,264 bytes |

These are synthetic Lua replays with mocked frame geometry. The heap deltas include the fixtures and temporary objects. Native frame time and retained memory require separate measurements.

## Settings, auction, vendor and other actions

- Cold FluxUI settings pages refresh controls through the existing layout. Removing the earlier duplicate sweep reduced getter calls from 7,740 to 5,160 across 20 simulated cold openings per process. Row visibility, enabled and checked state, sizing and anchors matched across five client models. Five paired runs gave median elapsed time of 135 → 113 ms on Lua 5.1 and 113 → 102 ms on Lua 5.4. GC-paused heap growth declined from 50,034,736 to 46,083,056 bytes and from 37,511,280 to 34,683,440 bytes, respectively. [Settings replay](../tests/options_rework.lua)
- FluxUI prunes retained sales once before the first new sale in a modern owner snapshot. The 500-sale replay reduced expiry-record visits from 125,252 to three, with the same totals and one publication. Five paired 25-replay runs reduced median elapsed time from 193 to 72 ms on Lua 5.1 and from 151 to 58 ms on Lua 5.4. GC-paused heap growth was unchanged. Existing direct sale, mail invoice, and collection fixtures passed. [Pending gold replay](../tests/pending_gold_ledger.lua)
- The FluxUI vendor Restock view subscribes to bag updates while it is visible. The 100-event unselected and closed-merchant replays each fell from 100 deliveries to zero. A previously queued count refresh and a purchase-storm settlement each fell from one hidden repaint to zero. Visible refresh cadence and stock readback on reselection matched. The vendor purchase controller retains its separate receipt lifecycle. [Merchant replay](../tests/vendor_merchant_tabs.lua)
- The remaining display listeners in unit-frame geometry and auras require native attribution. Measure cold merchant opening and FluxLogistics `NetworkOrders.PrepareMaterialInBags` with realistic saved order counts. Verify owner follow-up refresh counts from both NetworkUI and Logistics. Each observation needs its own closed, hidden and visible controls.

## Idle and source coverage

The audit enumerated the load manifests for 613 FluxUI and 80 FluxLogistics Lua files, including scoped FluxUI XML includes. The external `runtime-driver-inventory.json` lists source hashes and lexical candidates for frame updates, timers, event registrations, hooks and display notifications. The counts inventory source expressions. Runtime ownership, conditional activation, render work in Blizzard frames and frequency need direct measurement.

Prior Forever evidence from build 71091 measured 227.05 FPS with both addons disabled and 209.67 FPS with FluxUI alone in one same-place background sequence. Other runs showed substantial scene and activity variation. Those samples predate this round and do not supply current idle, per-action or candidate coefficients. [Historical idle comparators](PASSIVE_IDLE_2026-11-24.md#forever-71091-same-place-fps-comparison)

## Installed client checks

All six runtime files changed in this round were SHA-256 matched across the five installations. Blizzard’s generated profiler and metric declarations were checked against the installed builds below. The moving Retail and Classic progression branches had advanced beyond their installed executables when checked.

| Client | Installed executable build | Blizzard profiler source |
| --- | --- | --- |
| Retail | 12.1.5.70961 | [ab5cb850](https://github.com/Gethe/wow-ui-source/tree/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated) |
| Forever | 1.60.1.71309 | [e52e9b10](https://github.com/Gethe/wow-ui-source/tree/e52e9b10ac9a55e7e3a7956f407da0872bf8a922/Interface/AddOns/Blizzard_APIDocumentationGenerated) |
| Classic progression | 5.5.4.70631 | [e5d9b3a2](https://github.com/Gethe/wow-ui-source/tree/e5d9b3a22c3f0f6f41ebac0e454f4969594261cf/Interface/AddOns/Blizzard_APIDocumentationGenerated) |
| Classic Era | 1.15.9.71313 | [7ad9be45](https://github.com/Gethe/wow-ui-source/tree/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated) |
| Anniversary | 2.5.6.70577 | [68e0a2ec](https://github.com/Gethe/wow-ui-source/tree/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/AddOns/Blizzard_APIDocumentationGenerated) |

FluxLogistics also lists legacy Wrath interfaces. No Wrath installation was present for this round. The historical 3.4.3 source lacked the queried modern profiler declaration file. The recorder can still use whatever legacy APIs the client exposes at runtime. The five installed clients have source and desktop coverage for the changes. Native adoption, CPU, frame timing, pixel parity and taint are pending.

The broad FluxUI Lua 5.4 run plus focused replays recorded 576 passes and the same 23 failures as the archive replay with shared reference files available. The broad compile checked 1,300 Lua files. The focused changed workflows also passed on Lua 5.1. The checkpoint retains `fluxui-suite-comparison.json` with the failure identities and replayed fixture names.

## Follow-up resize, bags and background orders

The follow-up checkpoint `Flux-performance-followup-2026-12-05-0u6brt3i` separately verified the then-current 3,518 FluxUI files, 192 FluxLogistics files, both main history bundles and metadata for 47 settings files. The five follow-up runtime file hashes match across all five installations. These checks cover files on disk.

| Desktop workload | Work before and after | Behavior observed |
| --- | --- | --- |
| Two display notifications with focus active | 22 → 10 aura layout preparations and 20 → 16 panel paints | Both notifications apply changed geometry immediately. Cached target work runs once per event. Uncached target and focus anchoring paths still run. |
| 144 combined-bag buttons | 2,296 → 144 bag reads and 2,296 → 144 slot reads | Identical sorting and anchors, including pooled slot changes and nested layout. This hook runs in the applicable Retail and Forever mouse layouts. |
| 240 background preparation probes against 3,000 saved orders and 600 inactive procurement rows | 720,000 → 3,000 order visits and 144,000 → 0 procurement visits | Current candidates stay subject to live recipient and vendor hold checks. A held AccountCraft root skips the grouped-order scan. |

The aura replay passed 52 focused assertions per engine and seven adjacent suites. The combined-bag replay passed 2,042 focused assertions per engine. Across five paired tests of 300 layouts, median desktop time fell from 163 to 65 ms on Lua 5.1 and from 115 to 45 ms on Lua 5.4. The reused table retained 14,022 and 10,232 additional modeled Lua bytes after the first dense layout. Warm GC-paused allocation increased by about 40 bytes per layout. The existing native-bag smoke fixture also passes with the portable table-clear fallback. [Aura replay](../tests/unit_aura_display_work.lua) and [bag replay](../tests/combined_bag_sort_work.lua)

The order-preparation replay ran seven matched Lua 5.4 pairs. Median elapsed time for 240 probes changed from 131 to 1 ms and warm GC-paused heap growth changed from 119,100 to 28,860 bytes. The cold index build accounts for the remaining 3,000 order visits. Dense held requests still read current procurement evidence. All five FluxLogistics packages passed simulated loading on both Lua versions. The broader companion replay passed 92 of 93 checks, with the same `craft_acquisition_plan_test.lua:338` assertion failing on the exact checkpoint and candidate.

The same order and bag-growth fixture traced two pending-button refresh calls after changed bag and order notifications. Retail calls the logistics owner twice. The other four modeled clients call the two owner entry points, which both reach the pending-button work. Queue ordering can place one refresh before automation and another after it. That checkpoint left the ordering question open. [Current pending reminder refresh ordering](#current-pending-reminder-refresh-ordering) records the later source and controls.

### Startup source compilation

The follow-up checkpoint’s `lua-startup-compilation.json` contains exact file identities and repeat samples for the five client load manifests. Three fresh desktop processes per arm and Lua engine compared an empty addon source set, FluxUI’s selected Lua sources, and the same set plus FluxLogistics. The byte counts below subtract the empty-arm median and hold compiled chunk functions alive. CPU counts use the Windows process total and include interpreter startup and collection. The per-file rank uses Lua elapsed time. Lua execution, native XML, frame creation and login need separate measurements. [Windows process CPU contract](https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-getprocesstimes)

| Forever source set | Files | Lua 5.1 median CPU | Lua 5.1 retained bytes | Lua 5.4 median CPU | Lua 5.4 retained bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| FluxUI | 603 | 453.125 ms | 22,474,920 | 406.25 ms | 18,945,128 |
| FluxUI and FluxLogistics | 683 | 593.75 ms | 29,735,460 | 500 ms | 24,989,669 |

The modeled companion adds 80 chunks and 7,260,540 retained compilation bytes on Lua 5.1, or 6,044,541 on Lua 5.4. The baseline uses byte-verified source copies, with UTF-8 byte-order marks stripped from the desktop copies for stock Lua 5.1. The largest Forever parse sites include the FluxLogistics workbench, FluxUI border junctions, shared unit frames, and the logistics owner module. Generated recipe skill ranges, vendor catalogs and Classic profession requirements are also prominent. These are priorities for a separate startup allocation trace of module execution.

### Vendor catalog startup

The two generated catalog files use compact price records. Startup decodes the selected profile into the existing price map, so auction and vendor actions use the existing item lookups without first-use decoding. Combined source size fell from 376,507 to 201,258 bytes. Across five matched desktop runs of 20 startups, the Lua 5.1 median for the two modules fell from 8.20 to 2.00 ms on Forever and from 7.55 to 3.20 ms on Retail. Compiled chunk retention fell from 575,297 to 208,939 bytes. After the selected catalog was constructed and the chunks collected, steady Lua heap grew by one byte on Lua 5.1 and 65 bytes on Lua 5.4.

The exact data census covers 561,540 IDs across the tested profiles, including stock, prices, bundle terms and source metadata. Both Lua engines passed 30,990 contract checks and the vendor-open and Auction House fixtures. The generator verifies field limits and the original source archives. Both source-fact inputs and the license notices match the checkpoint. The external checkpoint retains `vendor-catalog-applied-evidence.json`. [Generator](../tools/build_vendor_catalog.py) and [catalog replay](../tests/auction_vendor_catalog.lua)

After applying the five follow-up runtime files to the frozen source sets, retained compilation heap decreased by 364,424 bytes on Lua 5.1 and 128,333 bytes on Lua 5.4 in each client model. Whole-process CPU differences ranged from −31.25 to +31.25 ms across those paired runs. The isolated candidate overlays only those five files on the checkpoint, with later changes to other FluxLogistics files recorded as excluded. Exact source hashes and raw process times are in `lua-startup-candidate-delta.json`.

The broad FluxUI Lua 5.4 run plus final affected-fixture replays recorded 578 passes, the same 23 baseline failures, and 1,302 files in the syntax pass. Lua 5.1 also passed the focused aura, bag, order and vendor catalog checks.

## Runtime notifications and startup data

The external `Flux-performance-runtime-2026-12-05-5bv3kpam` checkpoint verified 3,521 FluxUI files, 192 FluxLogistics files, both main history bundles and metadata for 47 settings files. The follow-up source checkpoints preserve concurrent FluxLogistics crafting changes.

| Desktop scenario | Work before and after | Behavior observed |
| --- | --- | --- |
| Raid or party dock receives one resize notification and one scale notification | Two deferred focus layouts become one | The raid root, native manager and aura geometry still update immediately. Combat interruption defers the pending focus layout until combat ends. |
| 50 resize and scale pairs on the Classic and Retail minimap model | 23,400 → 8,200 checks for secret values | Native getter call counts, indicator updates and control cadence match. The full five-value check still applies to anchor points. |
| 20,000 unrelated group loot messages and 20,000 unrelated money messages | Lua 5.1 GC-paused heap growth 12,800,427 → 427 bytes | Both versions produce zero alerts from unrelated messages. Localized matched events still produce the same 2,000 alerts in 1,000 loot windows. |

The raid replay passed 210 checks on both Lua versions. The minimap replay passed 190 on each. In five desktop runs per variant, each exercising 4,000 pairs of resize and scale notifications, the minimap replay’s Lua 5.1 median elapsed time was 282 → 185 ms and temporary heap growth was 2,560,204 → 1,836 bytes. On Lua 5.4 they were 216 → 146 ms and 2,496,204 → 204 bytes. The loot parser avoids capture tables for each localized pattern attempted. Lua 5.4 GC-paused heap growth in the unrelated message replay was 11,520,299 → 299 bytes, with median desktop elapsed time 46 → 31 ms. [Raid replay](../tests/roster_focus_dock.lua) and [loot replay](../tests/loot_cursor.lua)

FluxLogistics loads the selected profession skill ranges during startup. Compact records reduced the shared source from 246,116 to 112,451 bytes. Desktop replays on Lua 5.1 matched 11,847 spell ranges and 150 starting ranks. The same cases passed on Lua 5.4. The reported endpoints below include Lua parsing and selected-profile initialization, with no deferred work when the user opens a profession.

| Skill-range profile | Lua 5.1 median elapsed | Lua 5.4 median elapsed |
| --- | ---: | ---: |
| Forever | 6.00 → 1.80 ms | 4.25 → 1.70 ms |
| Classic progression | 7.00 → 3.05 ms | 4.00 → 2.45 ms |
| Era | 7.05 → 1.35 ms | 3.50 → 1.15 ms |
| Anniversary | 5.80 → 2.10 ms | 3.10 → 1.20 ms |
| Retail | 6.85 → 0.80 ms | 3.05 → 0.60 ms |

The Lua 5.1 compiled chunk retained 410,002 → 113,878 bytes in the fixture. The selected Forever and Classic progression maps retained 4,113 additional bytes after collection. The other measured Lua 5.1 profiles added at most 17 settled bytes. The rank, recipe tooltip, and workbench regression passed both engines.

### Companion receipt ordering

FluxLogistics can reuse a queued repaint after its network automation runs. Retail still updates receipt data in the early callback and updates the HUD immediately if incoming quantities, observed mail, plan revision or tracked network counts change. Open mail, bank, and vendor actions and older FluxUI owners retain their direct path. The current FluxUI owner passed 62 assertions on both Lua versions, including a closed mailbox’s same-item sequence of 2 taken, 0 incoming, then 2 newly incoming. The old take offset retires when the zero is observed. [Receipt regression](../tests/auction_restock_followup_receipts.lua)

Seven matched replays used the actual owners and 30 notifications each. Completed Followup paints fell from 60 to 30. Retail still made 60 receipt checks, Forever still made 30 and both still ran automation 30 times. A changed receipt was already visible to the intervening queued observer. In the stable Retail bag case, desktop elapsed time fell from 95 to 73 ms and temporary Lua heap growth fell from 6,798,744 to 4,899,560 bytes. Both engines passed the final companion scope, including all 93 desktop suites and five simulated client packages. The latest `FluxLogistics-receipt-order-2026-12-05-ps98vubs` checkpoint contains the newer source and both the archive and current settings metadata for the companion rebase.

The broad FluxUI Lua 5.4 run plus the standalone timeout retry and new receipt fixture record 581 passes and 21 remaining baseline failures. Both former minimap fixture failures now pass. The broad compile checked 1,302 files, and both Lua compilers accepted all eight changed runtime files and the final focused fixtures.

## Desktop border, mouseover, craft queue, and flight replays

The dated external checkpoint `Flux-performance-idle-actions-2026-12-05-r_2pvv9v` contains both source archives, verified Git history bundles, SHA-256 manifests, and metadata for 47 settings files. The games were left alone during the desktop tests. Elapsed time in the Lua benchmarks and process CPU time in the flight replay have separate columns. A paused Lua heap measurement counts temporary growth during the replay.

### Border layout during resize

Complete eight-piece outlines use their already validated corner and edge order. Attached five-piece rims use their existing grouping. Layouts with shared dividers, duplicate edges, missing geometry, or partial outlines still run through the structural fallback. With 60 outlines and 20 reads per style, candidate-list insertions fell from 9,600 to zero and geometry reads stayed at 9,600. Five matched Lua 5.1 runs of 80 reads had a median elapsed time of 419 → 361 ms and paused heap growth of 50,329,267 → 39,423,667 bytes. Lua 5.4 measured 302 → 264 ms and 39,232,403 → 30,515,603 bytes. The focused run passed 93 checks per engine, and 12 adjacent border suites passed on both. [Border fixture](../tests/border_outline_classification_work.lua)

### Stable mouseover action buttons

The macro watchdog clears its expired 200 ms quiet deadline. It rearms on the existing input changes and keeps the 70 ms reaction probes. Across the five client models, a 10-second stable interval at 144 modeled frames per second went from 1,440 clock reads to zero, with 1,440 callbacks and 131 reaction probes in both versions. The action fixture passed 173 checks on both engines and rejected seven deliberate mutations. [Action fixture](../tests/idle_bars.lua)

### FluxLogistics workbench queue

The workbench accumulates exact craft assignments as it forms ordinary display groups. It still selects the first compatible group, including when a job uses a carried reagent so its producer is absent. A 9,600-job differential replay matched the original group order and checked that a rejected job leaves the group intact. Independent jobs continue to own their orders, spending limits, and receipts.

In seven paired Lua 5.4 trials with 64 same-recipe compatible jobs, the cold Forever workbench open ran 12,096 → 378 eligibility checks and measured 68 → 3 ms with 9,621,898 → 341,482 bytes of paused heap growth. Over 30 paints it ran 120,960 → 3,780 checks and measured 760 → 24 ms with 95,549,772 → 2,745,612 bytes of paused heap growth. A one-job replay measured the same work and heap growth on both revisions. A heterogeneous group replay recorded 297,352 → 296,270 checks. All 93 companion suites passed on both Lua versions, with 178 Lua syntax checks and five modeled client packages. Raw benchmark and differential reports are in `FluxLogistics-display-queue-2026-12-05-_fja0z53`.

### Flight timer module disabled and enabled

The desktop replay runs the production flight timer with the same simulated taxi map, 50 hovers, boarding, landing, and three 120-second phases per scenario at 144 modeled frames per second. It runs each of the five client models on Lua 5.1 and 5.4. The timer stayed attached through a late arrival, then cleared its active state and saved the measured time. The enabled arm made zero taxi reads during settled ground idle, and one map and one route read for each set of 50 identical hovers. Each engine passed the existing 120-assertion flight fixture. [Flight fixture](../tests/flight_timer.lua)

| Five matched pairs | Module disabled | Module enabled |
| --- | ---: | ---: |
| Lua 5.1 desktop process CPU over two scenarios per client model | 921.875 ms | 1,468.750 ms |
| Lua 5.4 desktop process CPU over two scenarios per client model | 718.750 ms | 1,140.625 ms |
| Forever Lua 5.1 paused Lua heap growth across ten scenarios | 108,800 bytes | 791,110 bytes |
| Forever Lua 5.4 paused Lua heap growth across ten scenarios | 87,680 bytes | 700,390 bytes |

The process CPU measurements use Windows process counters for five new Lua processes per arm and include fixture setup. The temporary heap measurements cover the modeled action phases after setup. The external checkpoint retains the replay scripts, CPU ticks, and complete byte counts for all five models. Whole-client runtime, graphics, secure input, and native taint require client measurements.

A separate experiment decoded compressed taxi data during startup. Tables matched recursively across all six data profiles, but the Mainline load slowed from 145 to 154 ms for 20 paired loads on Lua 5.1 and from 77 to 103 ms on Lua 5.4. The compact format was left in the checkpoint as a prototype. Its source shrank from 437,113 to 165,285 bytes, but Lua 5.4 also allocated more memory while decoding. Raw compile, execution, and retained heap measurements are in the checkpoint’s `flight-data` folder.

## Desktop load states, item tooltips, and stock window

The external `Flux-performance-desktop-windows-2026-12-05-d64mih5u` checkpoint retains byte-verified archives of 3,523 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All comparisons below use standalone Lua processes.

### Three load states for resize and merchant visits

Each case replayed the same event inputs with the measured owners absent, the FluxUI owners loaded, and the FluxUI and FluxLogistics owners loaded. Corresponding input counts and checksums matched across all arms. The resize case dispatches the actual scale, portrait, minimap, and workbench display handlers. The warm merchant case replays the FluxUI merchant open and close handlers plus FluxLogistics vendor events with an empty purchase queue. Five matched triads were run per case on both Lua versions.

| Action per process | Lua | Elapsed ms off / FluxUI / both | Temporary Lua heap growth off / FluxUI / both |
| --- | --- | ---: | ---: |
| 25 resize drags, 2,000 paired display notifications | 5.1 | 0 / 55 / 63 | 0 / 2,318,307 / 2,510,307 bytes |
| 25 resize drags, 2,000 paired display notifications | 5.4 | 0 / 54 / 63 | 64 / 461,465 / 629,017 bytes |
| 500 warm merchant open and close visits | 5.1 | 0 / 6 / 7 | 0 / 328,066 / 856,098 bytes |
| 500 warm merchant open and close visits | 5.4 | 0 / 5 / 7 | 64 / 260,194 / 728,226 bytes |

The resize replay measured 10,125 modeled portrait paints, 1,247 portrait timer registrations, 25 scale computations, and 2,024 minimap indicator dispatches with FluxUI loaded. Adding FluxLogistics dispatched 2,000 workbench resize calls and scheduled zero workbench resize timers. Warm merchant visits made 3,500 native junk count reads and zero bag scans or merchant index rebuilds. The companion examined its empty procurement queue on each visit and performed zero offer lookups or purchases. A zero elapsed sample was below the timer’s resolution. These measurements cover the exercised owners and mocked calls. The external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder contains the driver, raw measurements, and SHA-256 identities for the 16 inputs.

An amplified run measured Windows user and kernel CPU counters for 60 fresh, below-normal Lua processes. The resize case used 150 drags and 12,000 matched notifications per arm. The merchant case used 15,000 visits and 30,000 matched events per arm. The counters include fixture startup, garbage collection, and teardown. CPU values below follow the host’s 15.625 ms accounting granularity. Raw ranges include scheduling outliers, including one Lua 5.1 merchant run with 20,733 ms elapsed and 1,234.375 ms CPU. The table reports medians from five matched triads.

| Action per process | Lua | Windows CPU ms off / FluxUI / both |
| --- | --- | ---: |
| 150 resize drags | 5.1 | 15.625 / 375.000 / 453.125 |
| 150 resize drags | 5.4 | 0 / 328.125 / 375.000 |
| 15,000 warm merchant visits | 5.1 | 0 / 203.125 / 250.000 |
| 15,000 warm merchant visits | 5.4 | 0 / 156.250 / 203.125 |

These are synthetic process CPU costs for the selected owners. The CPU table, action-only elapsed column, and exact counts are in `raw-process-load-states.csv` in the same external folder.

### Quiet world idle

The same three load states replayed a quiet 60 seconds with 3,600 matched frame inputs, unchanged player values, and no mouseover unit. With FluxUI loaded, the settled player owner performed 300 health and power polls and 1,500 native value reads. It painted zero times and kept its fallback frame update dormant. The minimap clock read the calendar 60 times and changed its text once. The mouseover owner scheduled zero callbacks and reaction queries.

The real FluxLogistics cooldown watcher canceled when hidden before capture and delivered zero callbacks, reads, and paints during the replay. On Lua 5.1 the paused heap growth was 0 / 8,670 / 8,670 bytes across disabled, FluxUI, and both. On Lua 5.4 it was 0 / 6,270 / 6,270 bytes. Five matched triads per engine measured overlapping action times at the desktop clock’s resolution. The raw counters and ten source identities are in `idle-load-states.txt` and `idle-source-identities.json` in the same external folder.

### Item ownership tooltip

FluxUI skips unused guild detail lookups and reads faction only when faction filtering is enabled. It builds the saved alias map only when a tooltip can use a noncanonical cached record. A matching guild still has its current visibility and faction checked. Ambiguous aliases, a physically saved canonical owner, and an empty authoritative bucket retain their existing priority. These changes apply to the built-in inventory query. The existing Syndicator delegation and cache handoff passed the same regression.

In 400 production tooltip hovers with 40 characters and 16 cached guilds, alternating matching and missing items, profile-map walks fell from 800 to 400, guild detail reads from 6,400 to 200, and faction reads from 400 to zero. Five paired Forever Lua 5.4 trials measured a median 27 → 22 ms and 4,479,818 → 4,457,418 bytes of temporary heap growth. Twenty comparisons across five client models, two Lua engines, and one- and 40-character rosters matched the exact tooltip output. The exact baseline failed only the three new work assertions. The candidate passed all 200 summary checks per engine plus the passive inventory, inventory count, Syndicator transition, and mail contact checks. [Summary regression](../tests/inventory_summary_pruning.lua)

In the separate 40-alias control, both versions still scanned profiles twice per hover and rendered identical lines. Lua 5.4 elapsed fell from 33 to 29 ms and both versions grew by 5,103,761 bytes with GC paused. Lua 5.1 elapsed fell from 37 to 31 ms and paused growth increased by 1,632 bytes across 400 hovers. Raw samples are in `tooltip-legacy-owners-ab.csv` in the desktop windows checkpoint.

### Opening stock for a specific item

FluxLogistics starts with the requested item filter in both the Baganator and standalone stock windows. Ordinary Account stock continues to open unfiltered. Linking a request retains the existing anchor, quantities, and metadata retry. In seven paired desktop trials with 1,200 holdings, the first targeted open dropped from two searches yielding 1,201 rows to one search yielding one row. Twelve successive opens dropped from 24 searches yielding 14,412 rows to 12 searches yielding 12 rows, with the same final item quantities and tile.

| Host and action | Lua 5.4 elapsed median | Temporary Lua heap growth |
| --- | ---: | ---: |
| Baganator, cold targeted open | 7 → 5 ms | 2,718,231 → 1,513,535 bytes |
| Baganator, 12 targeted reopens | 13 → 1 ms | 6,930,684 → 24,849 bytes |
| Standalone roster, cold targeted open | 4 → 2 ms | 1,649,897 → 445,081 bytes |
| Standalone roster, 12 targeted reopens | 14 → under 1 ms | 6,946,524 → 33,105 bytes |

The 64-holding control also reduced work. All 93 companion suites, 178 Lua syntax checks, and five modeled client packages passed on both Lua engines. The external `FluxLogistics-stock-item-open-2026-12-05-qngbh1z3` folder contains the exact patch, input hashes, replay, and measurements. The Retail workspace source and regression test match the staged candidate. Native control behavior and timing remain pending.

### Classic character stat event filtering

The Era and Anniversary stats owners now ask the client to deliver nine player-only unit events to their existing event frames. They share the registration path with their existing scoped aura event. If the client declines a registration, the previous broad route remains available for that event. Player updates still coalesce through the panel and HUD refresh queues. The separate LFG eligibility checks and native panel behavior remain covered by the replay.

Seven matched replays per engine dispatched 135,000 unrelated unit events to each client model. The real stats callbacks fell from 135,000 to zero in both Era and Anniversary. Era’s modeled LFG visibility getter calls fell from 270,000 to zero. Lua 5.4 median desktop elapsed was 39 → 18 ms in Era and 24 → 19 ms in Anniversary. The other three modeled client gates remained inactive for these owners. The focused fixture passed 137 candidate assertions per engine, including all nine player notifications and registration fallbacks, and six adjacent suites passed on both engines. Source pins and raw outcomes are in `FluxUI-character-stat-unit-events-20261205-33lihppk/evidence.json`. [Stat event fixture](../tests/character_stats_unit_events.lua)

### Desktop regression run

The broad FluxUI Lua 5.4 run compiled 1,305 files with zero syntax failures. It recorded 582 passes, 21 inherited failures, and one 90-second potion fixture timeout. The standalone potion replay passed all 600 checks. Sixteen inherited failures produced identical output and five retained the same fixture local-variable-limit errors at shifted source lines. The raw report, comparison, and standalone result are in the desktop windows checkpoint.

## Desktop action bursts

The external `Flux-performance-action-replays-2026-12-05-98ocelin` checkpoint retains byte-verified archives of 3,524 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All new runs use desktop Lua fixtures.

### Readable raid auras in combat

When the Classic readable painter displays only dispellable debuffs and hides buffs, it takes both the icons and highlight from the authoritative `HARMFUL|RAID` filter. It skips unrelated aura queries and ordinary aura classification. The ordinary path reuses its filter and identity keys, checks duplicate fields once before classification, and sorts lists only when they have at least two entries. Checks after Blizzard’s classifier still validate the fields it can change.

Five paired trials per client model and engine ran 160 updates in each of the strict debuffs, strict with buffs, and ordinary display modes. Each replay presented 20 harmful auras, six of which appeared in the RAID filter, and ten helpful auras. In strict debuff-only mode, queries fell from 6,240 to 1,120 and ordinary classifications from 5,760 to zero. On the Era Lua 5.4 model, the median elapsed time was 62 → 12 ms and temporary Lua heap growth was 6,361,003 → 896,683 bytes. In ordinary mode the same query count yielded 69 → 64 ms and 6,454,940 → 5,839,260 bytes.

Five matched pairs also measured Windows user and kernel CPU over 320 Era updates per process, including fixture setup. Lua 5.4 median CPU fell from 156.250 to 46.875 ms in strict debuff-only mode and from 171.875 to 156.250 ms in ordinary mode. Lua 5.1 measured 171.875 → 46.875 ms and 218.750 → 187.500 ms. Exact process counters and output traces are in `raid-readable-aura-process.csv`.

The 120 focused checks compared exact icon, filter, sort, count, duration and dispel-highlight traces on progression, Era and Anniversary, with and without combat. The prior source failed the new strict traversal assertion. Six adjacent suites passed on both Lua versions, including the native-owner policy and actual option-change replays for all five models. Raw traces and samples are in `raid-readable-aura-results.csv` in the checkpoint. [Raid aura snapshot tests](../tests/passive_raid_aura_snapshots.lua)

### Visible Settings edits

The Settings renderer reads protected callback results directly. Successful calls still return all four positions, including nil holes, and callback failures retain the existing default. The paired test covers a color picker with a missing green component and valid blue and alpha values. A control that dropped the later values failed on both Lua versions.

Seven matched pairs replayed one cold show and 50 visible toggle edits on each of five client models. Each run covered a normal control layout and a dense case with 64 extra mixed controls. In the Lua 5.4 dense case, 250 edits with 16,250 owner reads reduced temporary heap growth from 26,192,460 to 18,426,460 bytes and desktop elapsed from 161 to 137 ms. The ordinary case with 250 owner reads and 250 edits measured 4,080,716 → 3,354,716 bytes at the same median 20 ms. The Lua 5.1 dense case measured 33,995,660 → 25,523,660 bytes and 164 → 146 ms. Both versions performed the same setting writes and produced identical layout and control state. The full Settings fixture passed 1,368 checks on each engine, with five adjacent suites. Raw pairs and sources are in `FluxUI-settings-member-results-20261205-ii0j3h94/evidence.json`. [Settings replay](../tests/options_rework.lua)

### Shopping List updates from commodity results

FluxLogistics retains one uncapped display result per fresh native commodity snapshot and its last requested quantity. Other rows can reuse their existing price result when a callback replaces one item’s book. Replacement snapshots, a changed quantity, purchase invalidation, and expiry retire the previous quoted result. External scan books remain live reads. Capped procurement, planned purchase limits, and native result origins retain their existing handling.

| Twelve callbacks, 32 native tiers per item | Display cost builds | Desktop elapsed median | Temporary Lua heap growth |
| --- | ---: | ---: | ---: |
| Forever, six shortages | 72 → 12 | 6 → 3 ms | 1,219,987 → 734,539 bytes |
| Retail, 24 shortages | 288 → 12 | 22 → 12 ms | 6,909,224 → 4,641,944 bytes |

Seven matched replays in each profile produced the same totals and retained the same 384 native tier reads. The one-row control still performed 12 builds and added 3,552 temporary bytes over 12 callbacks. Tests cover same-count price changes, partial books, insufficient observed units, returned quote mutation, capped procurement, purchase invalidation, expiry, and externally owned book changes. The Shopping List, owner integration, Planner, and RecipeProfit fixtures passed. Five modeled client packages loaded on both Lua versions. The patch and raw runs are in `FluxLogistics-shopping-quotes-2026-12-05-j_w19xjh`.

### Populated Auction House load states

Eighteen replays used byte-verified copies of both repositories and three matched triads per engine. Each Retail-model process replayed 30 Auction House visits, with 90 matched open, owner-result, and close events and 1,440 input owner rows. The three arms ran without the selected owners, with FluxUI PendingGold, and with PendingGold plus FluxLogistics AuctionSales and Shopping. The harness used the same inputs and separate fixture environments for each owner.

| Lua 5.4 per-process median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Action-only desktop elapsed | 0 ms | 6 ms | 18 ms |
| Windows process CPU | 0 ms | 15.625 ms | 62.500 ms |
| Heap growth from warmed setup to action end | 0 bytes | 87,889 bytes | 2,324,102 bytes |
| Lua heap after full collection | 63,043 bytes | 225,606 bytes | 2,755,197 bytes |
| Heap growth from warmed setup to after full collection | 0 bytes | 8,270 bytes | 19,286 bytes |

The CPU readings include setup and teardown. Heap totals include fixture state and fixed inputs. The action-end reading is a Lua heap snapshot before a forced collection. A zero timing reading is below the counter’s resolution. Lua 5.1 process CPU medians were 15.625, 15.625, and 78.125 ms. Its slowest FluxUI-only wall sample reached 531 ms and retains its separate CPU entry in the raw data.

PendingGold retained eight unique sold proceeds in both enabled arms. Adding FluxLogistics kept 40 active listings and rendered two queued Shopping rows per visit, with zero purchases or quote requests. The external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder contains the frozen input hashes, replay, and `auction-raw-load-states.csv`. These measurements cover selected desktop owner costs. Native frame time, real network and rendering cost, whole-client RAM, and taint remain pending.

## Desktop bag, mail, and nameplate activity

The external `Flux-performance-inventory-bursts-2026-12-05-ia_1d2t9` checkpoint retains byte-verified archives of 3,524 FluxUI files and 192 FluxLogistics files, both Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. Paired source replays use the exact archived runtime files. The preceding checkpoint retains the pre-edit mailbox fixture.

### Carried stock and mailbox follow-up load states

Eighteen replays compared the same populated Forever-shaped bag inputs with the selected owners off, FluxUI's built-in bag owner, and that owner plus FluxLogistics NetworkUI and NetworkFollowup. Each run started with 30 populated slots and replayed 24 changes and 48 matched notifications. Twenty-two changes affected an item unrelated to the two eligible orders. The companion read the same slot facts through its modeled inventory API.

| Lua 5.4 per-process median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Windows child process CPU | 0 ms | 15.625 ms | 31.250 ms |
| Action-end heap growth from warmed setup | 208 bytes | 272,376 bytes | 347,921 bytes |
| Lua heap after full collection | 48,606 bytes | 406,597 bytes | 1,293,739 bytes |

Both enabled arms performed 384 slot reads, published 24 settled snapshots, and settled all 24 storm windows. The companion performed 24 follow-up stages and collection checks. The simulated transport received two submissions, for six and three carried items. The CPU readings include fixture setup and teardown. Heap totals include fixture state. Two Lua 5.4 combined-arm action wall samples were about 4.75 seconds with substantially lower CPU readings. Those samples remain in the raw results without a cause assigned. The external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder contains the frozen source manifest, `CARRIED-ORDER-REPLAY.md`, and `carried-order-raw-load-states.csv`.

### Open All mailbox footer and localized subject matching

Mailbox notifications compare the footer's actual visibility and button label before writing them. The real event routes still restore the Flux button if the native button reappears, and job start and completion still update the label. The localized classifier parses the literal segments of each auction subject template once per current value. It preserves literal punctuation, wildcard behavior, and changes to the client template.

Across five paired trials per engine and modeled client, 2,400 stable inbox updates reduced footer writes from 9,600 to zero. A separate replay of 320 selection passes over 50 headers made the same 16,000 stubbed native header reads and queued the same descending selections. In the warmed Forever Lua 5.4 case, median template searches fell from 62,720 to zero and median desktop elapsed from 39 to 32 ms. The two engines passed 18,150 exact classifier comparisons each. All 40 focused mailbox checks and five adjacent suites passed on both engines. The archived source failed the new stable-write check. Raw samples are in `mail-open-all-results.csv` in the checkpoint. [Mailbox fixture](../tests/flux_mail_open_all.lua)

### Combo points during stable targets and plate churn

The combo point owner reuses the attached token after checking its active membership and that it still owns the native target plate. Target changes, recycled frames, or lost identity fall through to the existing lookup. Value reads, transitions, art, and pool behavior matched.

With 40 active plates, 120 stable power updates reduced roster lookups from 4,800 to 120 in the Era, Anniversary, and Forever models. A separate 120-step unrelated add and remove sequence fell from 5,040 to 240. A 120-step rapid retarget control stayed at 2,460. Seven paired trials on both Lua versions measured the same temporary heap growth. Over 1,800 stable Forever steps, Lua 5.4 median desktop elapsed was 22 → 11 ms. Era's direct-retarget control rose by 2 ms over 1,800 swaps with overlapping ranges and identical work counts. The focused run and five adjacent suites passed on both versions. Retail and progression gates remained inactive for this owner. Raw data and source identities are in `FluxUI-combo-roster-final-20261205-lbw8fj5n/evidence.json`. [Combo point fixture](../NamePlates/_tmp_combosmoke.lua)

### Essence checks on ordinary bag publications

FluxLogistics remembers jobs without pending essence inputs for the lifetime of the existing open-queue publication. A replacement, retry, or other queue publication change discards that information. Genuine essence pairs still use current carried stock, reservations, and receipt authority. The ordinary path also avoids allocating an empty pair table.

Five matched pairs per engine and profile drove 280 distinct bag generations through the actual execution callback. With 64 ordinary jobs, per-update pair lookups fell from 768 to zero. Lua 5.4 median elapsed fell from 35 to 1 ms in the Forever model and from 36 to 1 ms in Retail. Both made the same inventory publications, and paused heap growth fell from 2,103,424 to 96,384 bytes. A mixed queue with one essence job still made two validated stock reads per warmed update. Its pair lookups fell from 768 to 12, and elapsed fell from 38 to 6 ms in Forever and 40 to 6 ms in Retail. The four-job control's elapsed samples were close to timer resolution.

The installed workspace passed the essence conversion, queue, and native craft lifecycle fixtures on both Lua versions. Coverage includes old saved jobs, numeric-string inputs, a replacement adding essence, retry, provider handoff, and conversion insertion and removal. All five modeled companion packages loaded on both engines. Raw samples and source identities are in `FluxLogistics-bag-essence-2026-12-05-b4rb0_tu`. Lua 5.4 compiled 1,305 FluxUI files and Lua 5.1 accepted the four focused source and fixture files.

## Desktop character and profession activity

The external `Flux-performance-character-activity-2026-12-05-novf7p04` checkpoint retains byte-verified archives of 3,524 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All measurements below use desktop Lua fixtures.

### Profession opens and recipe selection load states

Eighteen replays compared selected owners disabled, FluxUI's production recipe catalogue owner, and that owner plus the FluxLogistics Retail workbench. Each process replayed 12 warm visits, 48 matched open, update, selection, and close events, and the same 32 learned recipes. The roles used separate fixture environments fed by the same recipe facts.

| Lua 5.4 per-process median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Action-only desktop elapsed | 0 ms | 18 ms | 35 ms |
| Windows child process CPU | 15.625 ms | 46.875 ms | 93.750 ms |
| Action-end heap growth from warmed setup | 0 bytes | 413,301 bytes | 1,721,091 bytes |
| Lua heap after full collection | 60,030 bytes | 314,611 bytes | 2,497,013 bytes |

Both enabled arms performed 768 recipe-info and 768 schematic reads and retained all 32 cached recipes after 24 publications. The companion displayed the correct output for all 12 alternating selections, with zero craft submissions. The CPU readings include module and fixture setup and teardown. Heap totals include fixture state. The external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder contains the frozen source manifest, `PROFESSION-REPLAY.md`, and `profession-raw-load-states.csv`.

### Binding browser catalogue assembly

The binding catalogue records action-family keys as it encounters them during placement synthesis. The synthesis pass checks each resolved entry at most once. Pending spell names still use the current family key, and a newly synthesized entry is indexed by its actual action identity. The fixture compares full row and placement order, including rank-synced names that become readable during assembly.

In the dense case, a catalogue with 240 learned spells and 60 placement facts reduced family-key calls from 20,916 to 551 per build. Both revisions returned the same 276 rows. Five matched Forever Lua 5.4 trials of 30 builds reduced median desktop elapsed from 448 to 92 ms and Windows child process CPU from 468.750 to 109.375 ms. The temporary per-build index increased paused Lua heap growth from 18,893,219 to 19,273,443 bytes in the same trial. Empty and single-placement controls retained the same family-key counts and added 9,840 and 12,304 bytes of temporary growth respectively over 30 Forever Lua 5.4 builds.

The 55 focused checks compared exact baseline output on the five client models and passed on both Lua versions. The archived source failed the new dense work limit. Five adjacent binding and spellbook suites passed on both engines. Raw samples are in `binding-catalog-results.csv` in the checkpoint. [Catalogue membership tests](../tests/binding_catalogue_membership.lua)

### Embedded Battlefield Map transitions

The embedded map retains one next-frame layout callback for a burst of post-Dragonflight zone notices, applies the latest player map, and keeps its delayed recovery. Closed embeds retire pending callbacks. Reentrant requests, combat restriction release, and the timerless fallback retained their behavior.

Across 150 transitions with 60 notices each, Retail and Forever next-frame callbacks fell from 9,000 to 150 and player-map reads from 9,150 to 300. Both revisions issued 150 map writes and kept 150 delayed recovery wakes. The Classic control kept its existing zero next-frame wakes and 150 map reads and writes. Seven Lua 5.4 pairs measured 16 → 12 ms elapsed and 972,192 → 44,592 bytes of temporary growth on both modern client models. The 68 focused checks passed on both Lua versions. Five adjacent suites passed on both. The Lua 5.1 map-provider combat fixture failed identically with its four byte-identical baseline inputs. Raw runs and failure evidence are in `FluxUI-embedded-map-burst-final-20261205-nv961gna/evidence.json`. [Embedded map transitions fixture](../tests/battlefield_poi_combat.lua)

### Account craft order projections

In unfiltered order lists, FluxLogistics shares a pending-craft lookup once several rows need to check earlier related work. The group still uses the original item, recipe, owner, and time conditions. Direct order lookups, filtered owner callbacks, and native mail authorization continue to read the current ledger.

With 393 journal entries and 36 ready account crafts, each projection visited 1,179 entries instead of 16,907. The open-order list returned the same 73 rows and the follow-up owner returned the same 59 actions in the same order. Across 80 calls in the Forever Lua 5.4 model, median desktop elapsed fell from 123 to 40 ms for the open list and from 148 to 63 ms for follow-up. The Lua 5.1 dense case added 234,240 bytes of temporary growth across 80 calls for the per-projection collection. Zero- and single-ready-order controls retained the same visit counts.

The installed order, native mailbox, and inventory fixtures passed on both Lua versions. The staged candidate passed five targeted suites and all five modeled client packages on both engines. Exact source and fixture hashes and raw results are in `FluxLogistics-network-group-view-2026-12-05-jauc913c`. Native client frame time, inputs, and whole-client memory remain pending.

## Desktop combat panels and production graph

The external `Flux-performance-combat-activity-2026-12-05-9nqzhnjv` checkpoint retains byte-verified archives of 3,525 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All measurements in this section use desktop Lua fixtures.

### Combat aura notifications with the profession window closed

Eighteen short replays covered 12 fight and release cycles per process. Nine amplified Retail Lua 5.4 replays then covered 480 cycles per process, with identical sequences of 3,840 native inputs and 2,880 aura notifications over four populated unit frames. The arms used the selected FluxUI friendly aura tint and FluxLogistics native craft output owners.

| Amplified Lua 5.4 median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Action-only desktop elapsed | 0 ms | 57 ms | 60 ms |
| Windows child process CPU | 15.625 ms | 62.500 ms | 78.125 ms |
| Warm Lua heap | 600,394 bytes | 864,799 bytes | 1,274,418 bytes |
| Lua heap after full collection | 600,394 bytes | 897,727 bytes | 1,307,202 bytes |

Both enabled arms made zero readable aura queries during restricted combat and 1,920 at release. The closed companion owner handled 720 player aura notifications with zero queued aura refreshes and ran 480 empty refreshes after 480 combat exits, with zero output publications. Its paired CPU differences fell within one Windows timer tick in all three trials. CPU includes fixture setup and teardown. Heap totals include fixture state. Short-run CPU was close to timer resolution. One short replay recorded 4,781 ms action elapsed and zero measurable child CPU. The cause was undetermined. The external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder contains `COMBAT-AURA-REPLAY.md`, the source manifests, and both raw CSVs.

### Bordered unit aura fit

The fit routine reads the available geometry and horizontal squeeze once per pass. It calculates own-debuff scaling once per trial and uses the same prepared sizes in the extent calculation. A subsequent pass reads current geometry again after a resize. The 304 exact baseline checks ran on both engines and cover target and focus layouts, both grow directions, own-debuff limits, sparse and empty cases, and layout after resize. Five adjacent aura suites passed on both engines.

| 500 dense compact focus fits, desktop medians | Archive | Candidate |
| --- | ---: | ---: |
| Width reads and height reads, each | 16,000 | 500 |
| Parent reads | 31,000 | 500 |
| Own-debuff scaling calls | 108,000 | 18,000 |
| Lua 5.4 action elapsed | 66 ms | 23 ms |
| Lua 5.4 child CPU | 78.125 ms | 31.250 ms |
| Lua 5.4 temporary heap growth with GC paused | 94,096 bytes | 1,968 bytes |
| Lua 5.1 action elapsed | 78 ms | 33 ms |
| Lua 5.1 child CPU | 78.125 ms | 46.875 ms |
| Lua 5.1 temporary heap growth with GC paused | 98,672 bytes | 2,672 bytes |

All matched dense replays issued the same 9,000 size writes. The target and roomy cases retained their size traces and had shorter action medians or tied. CPU results for those smaller cases were at timer resolution. One Lua 5.1 compact candidate recorded 6,292 ms elapsed with 78.125 ms child CPU and the same output and heap growth as the other candidate runs. The cause was undetermined. Five pairs per engine and case produced 60 samples in the checkpoint's `unit-aura-fit-results.csv`. [Aura fit regression](../tests/unit_aura_fit_work.lua)

### Standalone Forever Threat viewport

The viewport derives its player row and position from one lookup during a paint. With a one-row viewport it can use the player row directly. On a 40-member raid with pets, 300 scheduled polls cut identity reads from 49,500 to 25,500 for five rows and from 48,300 to 300 for one row. Both versions performed 24,000 threat reads per scenario and issued the same draws. The four-member control went from 3,000 to 1,800 identity reads. Across seven matched pairs per engine, Lua 5.4 elapsed medians were 43 to 40 ms for five rows and 36 to 28 ms for one row. Lua 5.1 medians were 93 to 77 ms and 79 to 60 ms. Heap and final output matched. The focused 90 checks passed on both Lua versions. The archived source failed the new viewport work limit. Raw samples are in `FluxUI-threat-player-row-final-20261205-byp7q91g/evidence.json`. [Threat viewport regression](../tests/standalone_threat_meter.lua)

### FluxLogistics production graph

Cards without a planned craft or supply forecast return current incomplete and confirmed-output data before allocating the forecast work tables and functions. Existing forecasts and observed output receipts still run through the graph's normal paths. The 121-card responsive replay made 339 output reads over 12 pan, wheel, and zoom loops. Of those, 231 used the shorter material-card path.

| Lua 5.1 paused heap growth over 12 loops | Archive | Candidate |
| --- | ---: | ---: |
| Forever responsive, 121 cards | 16,128,153 bytes | 13,862,153 bytes |
| Classic workbench, 121 cards | 15,273,083 bytes | 13,176,827 bytes |
| Retail tooltip, 121 cards | 7,582,942 bytes | 6,564,478 bytes |
| Forever responsive, 13 cards | 2,702,452 bytes | 2,296,220 bytes |

Temporary heap growth was about 13–16% lower across the two engines and four profiles. The byte figures in this table are rounded conversions from the recorded KiB. Graph output and connector digests matched in 40 pairs. Timing ranges overlapped and some medians increased. Seven targeted suites and all five modeled companion packages passed on both engines. The larger subtree-culling experiment stayed in the external test area after mixed normal-size timing and a cold allocation increase. The selected raw samples and exact source patch are in `FluxLogistics-graph-material-output-2026-12-05-_nqhjw9a`. Native frame times, full-client RAM, pixels, and taint for these changes remain pending.

## Desktop quest tracker, action bars, and Account Stock

The external `Flux-performance-quest-and-input-2026-12-05-2gio4p12` checkpoint retains byte-verified archives of 3,526 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All measurements in this section use desktop Lua fixtures.

### Quest tracker updates and scrolling

The deferred scroll sync repairs the first visible quest section during the existing height scan. The Forever container hook schedules at most one recovery per pending dirty tracker and skips recovery on clean updates. The pinned Retail and Forever FrameXML callbacks ran in the fixtures. A simulated Forever header error after the container update still cleared the stuck flag through the deferred recovery. The next native dirty callback completed, and timerless recovery remained immediate.

| Five Lua 5.4 pairs per profile | Archive | Candidate |
| --- | ---: | ---: |
| Retail module height reads over 240 normal updates | 2,400 | 1,920 |
| Forever module height reads over 240 normal updates | 2,880 | 2,400 |
| Forever callbacks over 140 clean bursts of 16 | 2,380 | 140 |
| Forever callbacks over 140 failure and follow-up bursts | 2,520 | 280 |
| Forever clean burst temporary heap growth | 3,143,864 bytes | 2,877,304 bytes |
| Forever failure burst temporary heap growth | 3,378,732 bytes | 3,114,476 bytes |

Both versions issued the same anchor writes and ended each matched run at the same scroll position. Ordinary redraws kept their callback counts and their action medians tied at 2 ms on Lua 5.4. The bursts were amplified and their Lua 5.4 elapsed medians were 10 to 9 ms for the clean case and 11 ms for both failure versions. The Lua 5.1 Retail control added 1,776 bytes of paused heap growth over 240 updates. The 73 focused checks and five adjacent suites passed on both engines. The archived source failed the new work limits while its original suite passed. The checkpoint contains `objective-tracker-results.csv` with 80 raw samples. [Quest tracker regression](../tests/objective_tracker_scroll.lua)

### Action-bar page and usability load states

Eighteen replays compared selected owners disabled, FluxUI's production dispatch and usability painter, and those owners plus the closed FluxLogistics craft control. Each process replayed 180 page and form changes, 900 notifications, and 57 populated action hosts using the same modeled secure slot mapping.

| Lua 5.4 per-process median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Action-only desktop elapsed | 0 ms | 76 ms | 79 ms |
| Windows child process CPU | 0 ms | 93.750 ms | 93.750 ms |
| Warm Lua heap | 72,983 bytes | 387,036 bytes | 645,059 bytes |
| Lua heap after full collection | 72,983 bytes | 517,964 bytes | 776,275 bytes |

Both enabled arms verified 2,160 page and face updates, 10,260 final usability colors, 12,420 usability reads and matching icon writes, and zero layout requests. The closed companion control subscribed to ten events and received zero action-bar callbacks. The paired companion CPU difference had a median of zero on both Lua versions. Child CPU includes setup and teardown. Heap totals include fixture state. The external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder contains `ACTIONBAR-REPLAY.md`, the source manifest, and `actionbar-raw-load-states.csv`.

### Action-bar slot resolution

FluxUI reuses 16 read-only input records for common promotion and occupancy combinations. Unusual promotion values use the existing options record path. Attribute reads, occupied slot checks, click stamps, and secure snippets retain their current behavior. A nested attribute lookup and 15 promotion cases, including fractional and nonfinite numbers, matched the previous resolver.

| 96 passes across 57 modeled hosts | Archive | Candidate |
| --- | ---: | ---: |
| Lua 5.1 combat reindex temporary heap growth | 1,453,824 bytes | 228,096 bytes |
| Lua 5.1 ordinary restamp temporary heap growth | 1,949,249 bytes | 723,521 bytes |
| Lua 5.4 combat reindex temporary heap growth | 1,044,480 bytes | 212,736 bytes |
| Lua 5.4 ordinary restamp temporary heap growth | 1,496,897 bytes | 665,153 bytes |

Five client models retained the same slot traces, including 257,184 modeled attribute writes per restamp arm and zero writes per combat reindex arm. Elapsed timings overlapped. A separate five-pair State-load fixture retained 4,957 extra bytes on Lua 5.1 and 3,607 bytes on Lua 5.4 after collection. The installed refresh suite passed 17,589 checks on Lua 5.1 and 17,601 on Lua 5.4, with 19 harmful controls rejected on each. `FluxUI-bars-slot-flags-20261205-r4zw_asm/immutable-evidence.json` contains seven matched samples per engine and client model. The quest checkpoint contains `bars-retained-results.csv`. [Action-bar refresh regression](../tests/bars_refresh_regression.lua)

### Account Stock paging

The FluxLogistics main and compact windows reuse sorted item rows during paging while the transferable totals, order requests, search, and sort stay current. Each refresh still reads the inventory provider and order source and paints the visible tiles. A request update, inventory revision, or observed mail expiry rebuilds the affected rows. Rarity and craft modes continue to resolve their current inputs.

| 96 quantity-sorted page actions with 520 items | Archive | Candidate |
| --- | ---: | ---: |
| Forever main window, Lua 5.1 elapsed | 129 ms | 21 ms |
| Retail compact pane, Lua 5.1 elapsed | 135 ms | 20 ms |
| Forever main window, Lua 5.4 elapsed | 103 ms | 18 ms |
| Retail compact pane, Lua 5.4 elapsed | 87 ms | 15 ms |
| Forever main window, Lua 5.1 paused heap growth | 23,681.438 KiB | 1,807.071 KiB |
| Retail compact pane, Lua 5.1 paused heap growth | 23,608.813 KiB | 1,734.446 KiB |

With 100 name-sorted items the Lua 5.1 main window went from 31 to 20 ms and the compact pane from 30 to 21 ms. Both windows returned identical visible rows and order in all 40 pairs. The open cache retained about 193 KiB extra for 520 items on Lua 5.1 and 184–187 KiB on Lua 5.4. After hide and full collection the heap returned to within 3 KiB of baseline in both windows. The targeted inventory suite passed on the installed source on both engines. The staged candidate passed six suites and all five modeled packages on both engines. The external `FluxLogistics-account-items-2026-12-05-vo3cjvpx` folder contains the source patch, raw timing and retained heap samples. Native page frame time, full-client RAM, pixels, and taint for these changes remain pending.

## Desktop resize geometry and visible text

The external `Flux-performance-resize-and-events-2026-12-05-as7jhdt8` checkpoint retains byte-verified archives of 3,526 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All measurements in this section use desktop Lua fixtures.

### Raid focus and stock window resize load states

The replay exercised the selected FluxUI raid root and focus owners and the visible FluxLogistics stock window. The short batch ran 36 processes with 150 display and scale pairs each. The amplified Lua 5.4 batch ran 18 processes with 1,500 pairs each. The stable tape held 1,600 × 900. The changing tape alternated between 680 × 430 and 1,600 × 900. The input checksums matched across all three load states for each tape. The combined owner retained 12 stock rows.

| Amplified Lua 5.4 per-process median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Stable viewport action elapsed | 1 ms | 57 ms | 74 ms |
| Stable viewport Windows child CPU | 0 ms | 78.125 ms | 93.750 ms |
| Stable viewport Lua heap after collection | 77,235 bytes | 312,501 bytes | 1,408,611 bytes |
| Changing viewport action elapsed | 0 ms | 59 ms | 74 ms |
| Changing viewport Windows child CPU | 31.250 ms | 78.125 ms | 93.750 ms |
| Changing viewport Lua heap after collection | 77,235 bytes | 312,550 bytes | 1,408,660 bytes |

The raid root issued zero anchor changes on the stable tape and 1,500 on the changing tape. Both enabled states ran 1,500 deferred focus jobs and entered the aura owner 4,500 times per tape. The archived stock window wrote its scale, cleared its anchors, and set its anchor 3,000 times each on both tapes. Adding that selected owner changed median child CPU by one 15.625 ms host tick. CPU includes fixture setup and teardown. Heap totals include fixture state. Raw samples and source manifests are in the external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder under the `raid-stock-resize` names.

### FluxLogistics visible stock window geometry

The visible stock window now reuses an existing exact scale and anchor against the UI root. A changed scale, offset, anchor set, or parent follows the existing positioning path. In 24 paired-arm replays with 900 display and scale pairs per process, scale writes, anchor clears, and point writes each fell from 1,800 to zero on the stable tape and from 1,800 to 900 on the changing tape. Both revisions retained the same 12 visible rows, raid work, and full-precision position trace. The focused regression also repairs an extra anchor and passes the next matching event without geometry writes.

Desktop CPU differences were mixed and stayed within one host tick at the reported medians. Post-collection heap rose by 781 bytes on Lua 5.1 and 522 bytes on Lua 5.4. The action-end occupancy with GC running varied by engine and tape. In the Lua 5.1 stable case it went from 1,952,640 to 3,615,154 bytes. This sample measures live allocator occupancy. The installed stock fixture passed on both engines. The external replay folder contains `RAID-STOCK-RESIZE.md`, `raid-stock-pose-ab.csv`, and the exact pose trace.

### Minimap extra-button resize work

The minimap strip checks its current root and slot geometry before writing it. A contiguous strip reads its slot count directly. Sparse strips retain their assigned slots and drag spare. The same display notifications continue to prepare flyout placement, maintain visibility, and correct geometry changed by another owner.

| 150 resize pairs per profile, Lua 5.4 | Geometry writes before | Geometry writes after | Desktop elapsed before | Desktop elapsed after |
| --- | ---: | ---: | ---: | ---: |
| Fixed 15-slot side strip | 39,000 | 0 | 26 ms | 17 ms |
| Crowded 120-slot side strip | 291,000 | 72,124 | 197 ms | 123 ms |
| Embedded map | 44,700 | 21,464 | 33 ms | 26 ms |
| Sparse strip and drag state | 97,080 | 4,606 | 91 ms | 73 ms |

In the crowded case, Lua 5.4 child CPU fell from 218.750 to 125 ms and paused heap growth fell from 27,614,162 to 6,228,911 bytes. In the fixed case, modeled flyout placement calls stayed at 9,000 and child CPU medians tied at 31.250 ms. Eighty samples matched root and final slot geometry, visibility, and flyout placement counts. The 50,047 focused checks per engine include recovery of drifted anchors and size. Five adjacent suites passed on both engines. The archived source failed the new stable work limit while its original suite passed. The checkpoint contains `minimap-resize-results.csv`. [Minimap strip regression](../tests/minimap_extra_layout.lua)

### Chat transcript opening

The transcript owner checks for literal markup markers before running the associated Lua patterns. The chat frame supplies the same history and Battle.net reads. Secret lines follow the same skip and warning behavior. All five models retained identical transcript text and editor operations.

| 48 openings of 501 simulated history rows | Archived median range across models | Candidate median range across models |
| --- | ---: | ---: |
| Lua 5.1 desktop elapsed | 180–188 ms | 33–36 ms |
| Lua 5.4 desktop elapsed | 148–154 ms | 29–31 ms |

The modern history replay went from 3,448 to 91 pattern matches and from 697 to 248 substitutions. Both versions read 501 history rows and inserted 491 lines in that case. Paused heap growth matched within each model and engine. Seven exact-source pairs per engine ran outside WoW. The installed transcript, column alignment, startup, and idle chat checks passed on both engines. `FluxUI-chat-copy-scan-20261205-9a81xv0t/evidence.json` retains the raw samples. [Chat transcript regression](../tests/chat_copy_transcript.lua)

### Hovered craft queue tooltip

FluxLogistics reads the queue tooltip graph, pricing, and forecast once per refresh. A changed tooltip paints from those same facts. Later events still read the current data. The unchanged replay kept its single read and made zero repaints.

In the nine-task Forever workbench replay, 112 changed updates took 45 to 37 ms on Lua 5.1 and 34 to 28 ms on Lua 5.4. The Classic nine-task replay went from 36 to 32 ms and from 32 to 27 ms. Each graph, forecast, and pricing read went from 24 to 12 in a 12-update challenge. Tooltip and rendered card digests matched in 30 pairs. The checkout passed the craft queue regression on both Lua versions, and the staged sources passed six targeted suites and all five companion package models on both engines. The final installed companion manifest and capability fixture passed on both engines, including its Wrath 3.4.3 and 3.4.5 models. The external `FluxLogistics-queue-tooltip-2026-12-05-xqty1rvp` folder retains the source patch and raw results. Native frame times, full-client RAM, pixels, and taint for these changes remain pending.

## Desktop startup, inventory deadlines, and active effects

The external `Flux-performance-startup-and-idle-2026-12-05-3_iro11d` checkpoint retains byte-verified archives of 3,527 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All measurements in this section use desktop Lua fixtures.

### Cold inventory startup load states

Fifty-four fresh processes replayed five matched startup inputs on Retail, Forever, and Anniversary model shapes with 24 populated carried slots and 24 saved recipes. The FluxUI arms executed the selected Core lifecycle and inventory owners. The combined arm also executed FluxLogistics saved-state migration, queue and catalog initialization, the live provider bind, and the closed workbench READY handler.

| Lua 5.4 model | Median child CPU, owners off / FluxUI / both | Post-collection heap, owners off / FluxUI / both |
| --- | ---: | ---: |
| Retail | 0 / 15.625 / 62.500 ms | 75,752 / 658,954 / 3,355,091 bytes |
| Forever | 15.625 / 31.250 / 78.125 ms | 75,752 / 658,849 / 3,354,955 bytes |
| Anniversary | 0 / 15.625 / 62.500 ms | 75,752 / 660,031 / 3,357,134 bytes |

Both FluxUI arms ran one HUD preparation and one deferred inventory enable, read 128 modeled slots, reached bag generation four, and retained the 24 saved recipes. The combined arm received one READY and bound once to the same live inventory facade. It read all 24 carried items and ran two companion catalog refreshes. The closed workbench reported zero companion recipes before first open.

Loading selected modules dominated action elapsed. For the Forever Lua 5.4 model the median total was 0 / 15 / 67 ms, with 0 / 14 / 66 ms for module loading and 0 / 1 / 1 ms for callbacks. Full child CPU includes fixture setup and teardown. Heap includes retained fixture state. These numbers represent selected owners. `COLD-INVENTORY-STARTUP.md`, the source identities, and both-engine raw samples are in the external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder.

### Deferred inventory deadlines

The common inventory queue keeps the current earliest deadline and its number of tied jobs. A rescheduled job updates those facts directly while another job owns the same deadline. When the last owning job moves later, the queue scans for the new earliest one. The existing wake timer, quiet limit, maximum wait, and two-callback frame budget still apply. The test visits 128 queue entries instead of 2,048 across eight changed publications to 16 deferred listeners.

| Lua 5.4 desktop replay | Archive elapsed | Candidate elapsed | Candidate child CPU |
| --- | ---: | ---: | ---: |
| 600 same-time publications, 32 listeners | 88 ms | 63 ms | 78.125 ms |
| 480 shifting publications, 32 listeners | 75 ms | 52 ms | 62.500 ms |
| 240 publications carrying item details, 12 listeners | 15 ms | 13 ms | 15.625 ms |
| 480 shifting publications, one listener | 2 ms | 2 ms | 15.625 ms |

The dense shifting Lua 5.1 case fell from 76 to 58 ms and child CPU from 93.750 to 62.500 ms. Paused heap growth, queued wake count, and delivered facts matched in all 40 pairs. The focused 47 checks and four adjacent suites passed on both engines. Four mail handoff assertions persist in the existing fixture, whose five source and fixture inputs match the checkpoint and exclude the changed queue owner. The checkpoint contains `inventory-deadline-results.csv`. [Inventory deadline regression](../tests/notification_context_work.lua)

### Active mana countdown sparks

The MP5 overlay replaces each spark's single center anchor on its existing update path. The countdown, opacity, power reads, and start and stop decisions retain the same cadence. The 20-second simulations removed 1,147 clears at 60 Hz, 2,743 at 144 Hz, and 4,567 at 240 Hz per modeled scene. Each replaced anchor position and every active value matched. Four fixture shapes covered Era, Anniversary, the TBC path, and Forever. Both engines passed 103,032 focused checks. Traces matched at full fixture precision, including live attachment and size changes.

Across seven pairs per engine, desktop median elapsed fell in 23 of 24 model and refresh-rate combinations and tied in the other one. Timing ranges mostly overlapped. Paused heap growth matched on both engines. The external `FluxUI-mp5-spark-20261205-burxeyot` folder contains the model evidence and reference identities. [Mana spark regression](../tests/mp5_spark_work.lua)

### Auction mail carried-stock reconciliation

FluxLogistics checks pending purchase receipts for items whose observed mail removals still need carried-stock confirmation. The other inbox owners retain their complete receipt views for discovery and pickup eligibility. The 212-receipt scenarios went from reading 70 unrelated receipt lists to zero per bag notification. Both revisions still read the live carried count in all 144 notifications. Older invoices kept their ordering, and the confirmed two-unit delivery happened once, including after the mailbox closed.

| 144 repeated notifications in one modeled confirmation window | Archive elapsed | Candidate elapsed |
| --- | ---: | ---: |
| Forever provider adapter, Lua 5.1 | 29 ms | 4 ms |
| Retail native bag callback, Lua 5.1 | 27 ms | 5 ms |
| Forever provider adapter, Lua 5.4 | 22 ms | 3 ms |
| Retail native bag callback, Lua 5.4 | 21 ms | 3 ms |

In the medium Lua 5.1 case, paused heap growth fell from 5,857.875 to 94.500 KiB. The smaller 11-receipt control went from 2 to 1 ms. The installed procurement and full companion manifest fixtures passed on both Lua versions. The staged candidate passed six suites and all five modeled packages on both. The external `FluxLogistics-procurement-reconcile-2026-12-05-u6bp433i` folder contains the exact patch and raw samples. Native startup, frame time, full-client RAM, pixels, and taint for these changes remain pending.

## Desktop mailbox, Settings search, and craft progress

The external `Flux-performance-mail-and-input-2026-12-05-ljhxca1i` checkpoint retains byte-verified archives of 3,528 FluxUI files and 192 FluxLogistics files, both verified Git history bundles, and metadata for 47 settings paths. The current gameplay session was left alone. All measurements in this section use desktop Lua fixtures.

### Syndicator mailbox and auction publications

The Syndicator adapter can detect a valid appended tail or a removed cached tail before running the full equality scan. The existing normalized snapshot writer still builds the new snapshot and reuses matching rows. Sparse and unchanged cases retain their full comparison. With timers available, the early physical-mail notification and the delayed snapshot publication keep their existing separate delivery. The timerless path publishes those facts together after its immediate rebuild.

| 240 callback updates with 512 existing rows | Archive Lua 5.1 elapsed | Candidate Lua 5.1 elapsed | Archive Lua 5.4 elapsed | Candidate Lua 5.4 elapsed |
| --- | ---: | ---: | ---: | ---: |
| Dense mail append and removal | 51 ms | 26 ms | 43 ms | 26 ms |
| Dense auction append and removal | 49 ms | 28 ms | 35 ms | 21 ms |
| Unchanged dense auctions | 20 ms | 20 ms | 15 ms | 16 ms |
| Sparse mail append and removal | 65 ms | 61 ms | 44 ms | 42 ms |

Both dense changed profiles went from 480 source-list passes to 240. Sparse changed and unchanged pass counts matched. Public counts, final snapshot rows, generations, notification counts, and paused heap growth matched in all 40 pairs. The current adapter passed 110 list checks and 210 handoff checks on each Lua engine. All four previous handoff failures passed on both engines after the duplicate synchronous request was removed. The list regression also checks the early and delayed delivery with the timer available. The checkpoint contains `provider-list-tail-results.csv`. [List snapshot regression](../tests/syndicator_list_snapshots.lua) · [Provider handoff regression](../tests/deferred_inventory_handoff.lua)

### Typed Settings search

The renderer stores sort values directly on its existing entry records and builds search text from the same three string inputs. The keyboard replay kept selected tabs, sidebar counts, visible rows, and callback order and counts. Across 14 edits on the dense shell, it went from 11,644 temporary search-text tables to zero per client model.

| 14 keyboard edits, seven matched pairs per client shape | Archived median range across models | Candidate median range across models | Lower paused heap growth per model |
| --- | ---: | ---: | ---: |
| Lua 5.1 elapsed | 141–152 ms | 132–147 ms | 3,024,560 bytes |
| Lua 5.4 elapsed | 123–132 ms | 107–118 ms | 2,223,448 bytes |

Elapsed ranges overlapped. A separate registered-page probe checked 1,425 queries across 19 real pages and five client models, preserving results and the first matching tab on both Lua versions. The installed search and full Settings rework fixtures passed 195 and 1,368 checks per engine. The existing Meter description assertion in the navigation suite fails against both exact sources. `FluxUI-options-search-20261205-6mwnh_7k` contains the exact registered pages, trace comparisons, and `timing-14-edits.json`. [Settings search regression](../tests/options_search_work.lua)

### Classic tracked recipes while the workbench is closed

The tracked recipe pane refreshes the carried counts and item details for its existing visible reagent rows on inventory notifications. List, scroll, and catalog owners continue to build the layout. The six mixed workbench-closed notifications went from 252 layout writes to zero and from 42 count-text writes to 15. Both versions performed 35 carried-count reads and 42 item metadata reads. The replay matched visible output through late metadata, unavailable inventory, and recovery.

For 260 stable notifications and seven visible reagents, Lua 5.1 median elapsed fell from 11 to 5 ms on Classic and from 12 to 4 ms on Anniversary. The Classic paused heap growth fell from about 656 to 412 KiB. Changing-count Lua 5.1 medians fell from 9 to 5 ms on Classic and from 10 to 5 ms on Anniversary. Both engines exercised the Era two-reagent control. This concrete tracker is scoped to Classic workbench clients. Four targeted suites and all five companion package models passed on both engines. The external `FluxLogistics-classic-tracking-2026-12-05-4zms30h7` folder retains the patch and raw results.

### Craft queue progress load states

Eighteen matched replays covered 12 four-cast jobs, 396 input actions and events, and 96 produced units on the Forever model. Both enabled arms animated all 48 cast starts and finishes. They made 768 modeled native bag slot reads, published 48 bag generations, and observed all 96 units. The combined owner made one simulated request per job, showed progress before bags settled, and credited each cast once when duplicate results arrived.

| Lua 5.4 per-process median | Owners disabled | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Action-only desktop elapsed | 0 ms | 10 ms | 18 ms |
| Windows child process CPU | 15.625 ms | 31.250 ms | 78.125 ms |
| Warm Lua heap | 65,875 bytes | 815,646 bytes | 1,780,409 bytes |
| Lua heap after collection | 67,379 bytes | 820,106 bytes | 1,808,949 bytes |

The combined arm completed 12 jobs and 48 executions, with 48 craft-progress publications and 108 queue-change notices. Child CPU includes fixture setup and teardown. Heap totals include fixture state. `CRAFT-QUEUE-PROGRESS.md`, the raw samples, and the source manifest are in the external `Flux-load-state-desktop-2026-12-05-p02s9lf8` folder. Native frame times, full-client RAM, pixels, and taint for these changes remain pending.

### Desktop regression

The Lua 5.4 run of the 579 standalone test files initially passed 565. The run exposed a closed-popup resize fixture that called the minimap layout helper by its prior name. The corrected fixture passed 366 checks on both Lua versions, bringing the recorded passes to 566. The other 13 failure paths had been reported in the earlier desktop suite. The current provider handoff fixture passed. The checkpoint retains `fluxui-installed-tests.json` and `fluxui-installed-test-reconciliation.json`.

## Desktop Settings help, spellbook, storage, and equipment switches

Both source archives and Git bundles were verified before editing. The external
checkpoint contains 3,529 FluxUI and 192 FluxLogistics files. It also records
sizes and modification times for 47 on-disk settings files. The gameplay client
was left alone. All replay processes were below normal priority.

### Settings help text

`AddonOptions/FluxOptionsCatalog.lua` now constructs the 17 ordered rewrite rules
once. It resolves localized replacements when a matching description is displayed.
The original order, repeated literal matches, and the final one-occurrence accent
rewrite remain intact. Each of five client models ran 15 queries against all 19
registered pages. Search counts, the first selected subpage, and the rewritten
text matched. Extra controls covered repeated and overlapping phrases, late locale
updates, empty replacement text, and literal percent characters.

For 285 searches the rule reuse removes 85,860–90,990 temporary tables with
4,770–5,055 formatter calls. Seven pairs per engine and model measured three
repetitions with normal collection, then one 285-query repetition with collection
paused for heap attribution. Lua 5.4 model medians were 189–212 ms before and
145–153 ms after, with 8,700,480–9,220,320 fewer temporary heap bytes. Lua 5.1
model medians were 205–242 ms before and 163–190 ms after, with
9,463,824–10,029,264 fewer temporary heap bytes. The one Lua 5.1 Forever
baseline outlier at 4,413 ms remains in the raw data. The rule table increased
initial retained heap by 1,051–2,431 bytes in these fixtures. The existing Options
navigation assertion now uses the current native Meter capacity wording and also
checks a late locale update through the formatter.

Raw data and exact Catalog hashes are in the external checkpoint
`Flux-performance-settings-text-2026-12-05-n1db4mqw`, in
`settings-text-raw.csv` and `settings-text-evidence.json`.

### Populated spellbook and local storage pickups

`Binding/UI/SpellbookBindingHooks.lua` checks catcher eligibility without creating
binding metadata for each visible row. A failed or unanswered passive API still
triggers the existing retry. Native click routes and the binding editor still use
the full row metadata. Over 64 page or open refreshes, the Retail and Forever
models made 1,216 fewer calls to each passive API. The three Classic models made
448 fewer calls to each. The same row states, left-click passthrough, and right-click
payloads matched on both engines. In seven pairs of 800 refreshes, the Lua 5.4
median ranges were 29 to 22–23 ms on the modern models and 18–20 to 15–18 ms on
Classic. Paused Lua heap occupancy fell by 3,769,600 and 2,137,600 bytes,
respectively. Raw samples and source identities are in `evidence.json` in
`FluxUI-spellbook-eligibility-20261205-15lnv7ne`.

`FluxLogistics/FluxCraft/NetworkOrders.lua` reuses the active actor's local pickup
candidates for the current journal revision. Each inventory publication still checks
order status, storage availability, and live counts for the selected orders. With
420 saved orders, a 180-notification Lua 5.1 Forever run with no local requests went
from 180 full journal scans to zero after warmup. The median fell from 14 ms to
below 1 ms at timer resolution and paused heap growth fell by 11,520 bytes. The
one-pickup Forever and mixed Retail runs also went from 14 ms to 1 ms. The same
bank, carried, and batch mailbox reads and oldest-order settlement matched, including
Warband availability changing within the same revision. The eight-order controls
showed no change at timer resolution. Raw pairs, exact hashes, and the five modeled
package manifests are in `FluxLogistics-local-storage-2026-12-05-mf27j9e7`.

### Equipment switch load states

Each of 36 offline samples used the same Era-shaped sequence of 180 trinket swaps
and 360 equipment and player inventory notifications. The selected FluxUI owner
published 180 verified equipped-slot snapshot generations. The combined arm also
refreshed the Classic recipe tool requirement, with Create enabled 90 times and
blocked 90 times. Other station evidence stayed the same. The source manifest
verified 41 inputs, including 35 exact copies of installed source or fixture files.
The replay leaves equipment and craft actions inside the simulation.

| Lua 5.4 median, 180 swaps | Selected owners off | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Action wall time | 0 ms | 8 ms | 25 ms |
| Windows child CPU, including setup and teardown | 15.625 ms | 15.625 ms | 78.125 ms |
| Retained Lua heap after full collection | 51,693 B | 414,417 B | 2,964,629 B |
| Action heap growth with collection paused | 0 B | 2,096,668 B | 3,467,377 B |

Windows child CPU ranges were 0–15.625, 15.625–31.250, and 78.125–93.750 ms.
Zero wall time is below timer resolution. Lua 5.1 median wall time was 0, 11, and
30 ms. Its retained heap was 60,772, 663,482, and 3,704,688 bytes. Heap values
include the Lua fixture, with paused growth measuring the increase in live and
uncollected Lua memory. The raw table `equipment-workbench-raw-load-states.csv`,
replay instructions `EQUIPMENT-WORKBENCH.md`, and identities are in
`Flux-load-state-desktop-2026-12-05-p02s9lf8`. Native FPS, frame time, taint,
rendering, and per-addon and whole-client CPU and RAM comparisons remain pending.

The installed FluxUI Lua 5.4 suite passed 568 of 580 fixtures after six initial
timeouts passed on isolated reruns. The remaining 12 failures produced the same
results as the previous broad run. Both Lua engines compiled the six changed
source and fixture files. Raw runs and the reconciliation are in the Settings
checkpoint under `fluxui-installed-tests.json` and
`fluxui-installed-test-reconciliation.json`.

## Desktop panel discovery, recipe search, and merchant receipts

The external checkpoint `Flux-performance-merchant-and-attribution-2026-12-05-j753nmgh`
verified 3,530 FluxUI files, 192 FluxLogistics files, both Git bundles and metadata
for 47 settings paths before runtime edits. The runs used separate desktop processes.

### Window discovery for social and popup panels

The WindowMover scan passes its current eligibility decision directly into
attachment. Direct callers still check eligibility themselves. In 72 discovery
sweeps over the 132-entry catalog, each of the five client models went from
14,184–16,560 policy checks to 9,504. The same frames resolved and attached with the
same hooks and saved scale. The fixture covered Social, Group Finder, role polls,
late World Map providers, and Forever gamepad suppression and keyboard recovery.

Seven matched pairs of 1,350 warm discovery sweeps per model measured roughly
0.02–0.07 ms less work per sweep. On Lua 5.4, Retail medians fell from 207 to
145 ms and Forever from 248 to 194 ms for the full loop. Heap growth was unchanged
on Lua 5.1 and differed by at most 64 bytes on Lua 5.4. This measures a small
callback reduction during discovery. Source hashes, exact traces, and samples are
in `FluxUI-mover-discovery-20261205-yckl4b8a/evidence.json`.

### Classic workbench recipe search

FluxLogistics reuses the display name read during search when it builds a matched
recipe row. It joins the original text fields directly and preserves matching
between numeric and saved string profession IDs. Search still matches
literal text across field boundaries. Filters, recipe and category ordering, and
pending equipment and item-level lookups matched.

| Lua 5.1, 133 queries in a 540-recipe catalog | Median before | Median after |
| --- | ---: | ---: |
| Classic | 176 ms | 145 ms |
| Anniversary | 175 ms | 149 ms |
| Paused Lua heap growth, either model | 14,968 KiB | 10,548 KiB |

Five pairs ran per model and engine. Lua 5.4 median times fell from 117 to 104 ms
on Classic and from 123 to 109 ms on Anniversary. The shorter 19-query diagnostic
read 888 recipe-name fallbacks instead of 1,158. The 90-recipe Era model reduced
temporary heap growth, with overlapping Lua 5.4 timing ranges. The level-only controls
retained the same reads and heap growth. The raw samples, exact output hashes,
patch, and five modeled package manifests are in
`FluxLogistics-recipe-text-search-2026-12-05-n7aprkm5`.

### Merchant purchase through carried-stock receipt

The Retail modern and Anniversary legacy API shapes each ran three matched
triads per Lua engine. The selected FluxUI owners ran merchant offer validation,
purchase dispatch, and carried bag snapshots. The combined arm also ran
FluxLogistics vendor procurement and its receipt journal. All arms matched the
12 purchases, 120 units, 480 copper, and common action tape. The combined arm
retained each pending receipt after a partial update, settled it after the full
update, and confirmed exactly once across duplicate bag notifications. The
merchant closed before the simulated bag evidence arrived.

| Lua 5.4 median | Selected owners off | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Retail action wall, 12 purchases | 0 ms | 2 ms | 5 ms |
| Anniversary action wall, 12 purchases | 0 ms | 3 ms | 5 ms |
| Windows child CPU, either shape | 0 ms | 15.625 ms | 31.250 ms |
| Retail retained Lua heap | 60,117 B | 605,942 B | 1,000,396 B |
| Anniversary retained Lua heap | 60,117 B | 605,056 B | 999,637 B |
| Retail action heap growth with collection paused | 3,808 B | 426,655 B | 636,549 B |
| Anniversary action heap growth with collection paused | 3,808 B | 433,695 B | 637,892 B |

The child CPU totals include setup and teardown. The ranges overlap at Windows
CPU timer granularity. Zero wall time is below timer resolution. The
byte counts include the fixtures and the paused runs measure net increase in Lua
heap occupancy. The merchant and container APIs were simulated. The fixture
exercised the transaction and receipt owners. `MERCHANT-RECEIPT-REPLAY.md`,
`merchant-receipt-raw-load-states.csv`, and the 25 input identities are in
`Flux-load-state-desktop-2026-12-05-p02s9lf8`. Native merchant transactions,
panel appearance, frame time, taint, and per-addon and whole-client CPU and RAM
remain pending.

Both Lua engines passed the updated probe and WindowMover fixtures, the adjacent
map and disabled-owner checks, and the installed companion recipe, workbench,
resize, and runtime manifest checks. They compiled all six changed Lua owners
and fixtures. `installed-focused-results.json` in the checkpoint records the logs.

## Desktop viewport resizing for visible panels

The external checkpoint `Flux-performance-visible-resize-2026-12-05-vu8dmm_m`
verified 3,532 FluxUI files, 192 FluxLogistics files, both Git bundles and metadata
for 47 settings paths before runtime edits. The runs used separate desktop processes.

### Auction Restock reminder

The reminder retains the current icon grid and caption when the new viewport
produces the same column count, viewport height, content width, and overflow
state. The resize callbacks still update the anchor and current action eligibility.
Crossing a grid or scroll threshold updates the geometry immediately. A hidden
reminder still rebuilds on return, and switching to or from the profession dock
updates the layout even at the same window dimensions.

The matched replay emits 180 pairs of display and scale notifications. Every
sampled icon, caption, overflow state, scroll offset, glow lifecycle and click
outcome matched before and after the change. The 60-item wide profile eliminated
87,480 point writes and 21,600 font writes. The 500-item overflow stress profile
still rebuilt when the viewport geometry changed and dropped from 180,000 to
70,000 font writes. The fixed profession dock eliminated 2,520 point writes.

| Lua 5.4 per replay, five pairs per profile | Median before | Median after | Paused heap growth, before | Paused heap growth, after |
| --- | ---: | ---: | ---: | ---: |
| Wide reminder, 60 items | 103 ms | 20 ms | 22,708,832 B | 21,920 B |
| Overflow stress, 500 items | 1,043 ms | 607 ms | 189,067,200 B | 74,484,160 B |
| Profession dock, one action | 5 ms | 2 ms | 714,272 B | 42,080 B |

Those byte deltas include the Lua fixture, including its allocations for the
modeled frame and font methods. Lua 5.1 medians were 141 to 29 ms, 1,138 to
642 ms, and 7 to 3 ms, respectively. Raw pairs and exact input and output hashes
are in `followup-resize-samples.csv` and `followup-resize-evidence.json` in the
checkpoint. Each engine passed 64,576 installed UI checks across five client
profiles, including 193-, 500- and 1,000-item overflow controls.

### Classic linked recipe list

Both linked recipe resize callbacks use the current number of visible rows to
decide when to repaint. Native layout still updates the list width. Search,
disclosure, scroll, and selection retain their own update paths. In a separate
43-change counter run at a fixed row count, 86 list paints became zero. Crossing
two row thresholds required two paints and recomputed the scroll range.

Five pairs of 216 resize steps took 6 ms to below 1 ms at fixed capacity in
the Lua 5.1 Classic model, and 5 ms to 1 ms with threshold changes in Anniversary.
Classic paused Lua heap growth fell from 707.493 to 32.438 KiB, and Anniversary
from 711.587 to 47.837 KiB. Era's small list and explicit scroll and search
actions matched. Both Lua engines passed the staged client manifests and
focused fixtures. Raw data and source identities are in
`FluxLogistics-linked-viewport-2026-12-05-w7vul_22`.

### Native damage meter header layout

The meter skin reuses two header art field lists and a single snapshot function.
The desktop replay calls the installed host resize callback and real meter skin
for one to three visible panes. Header control placement, atlas repair, the
combat resize guard, out-of-combat layout and cleanup restoration matched for
keyboard and Forever gamepad layouts. In a 64-resize trace with additional
atlas and combat controls, the three-pane case traversed the same 2,344 lists
while using two distinct lists in place of 2,344 temporary tables. Both revisions
made 462 anchor writes and zero native type or session content writes.

Seven matched 380-resize pairs per layout reduced paused Lua heap growth for
three panes by 1,787,520 bytes on Lua 5.1 and 1,678,080 bytes on Lua 5.4. The
one- and two-pane measurements scaled with pane count. Wall-time ranges
overlapped on both engines. These results establish an allocation reduction in
the measured Lua path. The sampled frame work and raw timing pairs are in
`FluxUI-meters-resize-chrome-20261205-v1xodppt/evidence.json`.

### Rapid resize with the Auction Shopping List visible

Forever modern and Classic legacy Auction House models ran 36 matched replays
across both Lua versions. Each arm received 40 shrink and restore bursts,
480 extent changes, and 960 display and scale notifications. The FluxUI arms
used the production display scale, layout squeeze, and two visible trinket
owners. The combined arm added the embedded two-item Shopping List. The native
geometry and CVar side effects and action-bar publication boundary were modeled.

The two FluxUI arms produced the same trinket placement and final scale. Each
completed 40 auto-scale calculations and 520 layout scheduler flushes including
settling. The Shopping List retained selection and pane anchors and rebuilt its
data 40 times at row-capacity changes. The tape issued zero quotes or purchases.

| Lua 5.4 median, 40 bursts | Selected owners off | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Forever action wall | 1 ms | 25 ms | 39 ms |
| Classic action wall | 0 ms | 33 ms | 44 ms |
| Forever Windows child CPU | 0 ms | 31.250 ms | 93.750 ms |
| Classic Windows child CPU | 0 ms | 46.875 ms | 109.375 ms |
| Forever retained Lua heap | 52,860 B | 318,295 B | 2,738,368 B |
| Classic retained Lua heap | 52,860 B | 324,725 B | 3,120,081 B |
| Forever action heap growth with collection paused | 0 B | 588,495 B | 1,270,418 B |
| Classic action heap growth with collection paused | 0 B | 588,651 B | 1,270,638 B |

Windows child CPU covers setup, warm-up, action, collection and teardown. A zero
at the CPU or action timer's resolution is reported as measured. Heap numbers
include the fixture and the measured Lua owners. `RESIZE-SHOPPING-REPLAY.md`,
`resize-shopping-raw-load-states.csv`, and the 35 input identities are in
`Flux-load-state-desktop-2026-12-05-p02s9lf8`.
Native frame time, rendering, taint, and per-addon and whole-client CPU and RAM
remain pending. Installed follow-up, native meter, linked-list, and companion
manifest checks passed on both Lua versions. The checkpoint retains
`final-installed-checks.json` and `final-installed-meter-checks.json`.

## Desktop anchor refreshes, profession details, and bag hovers

The external checkpoint `Flux-performance-anchor-and-actions-2026-12-05-2wgrzuqv`
verified 3,533 FluxUI files, 192 FluxLogistics files, both Git bundles and metadata
for 47 settings paths before runtime edits. The comparisons ran in desktop processes.

### Trinket host anchor during display squeeze

The manager reads the host's current native point before updating it. A changed
target or offset, extra anchors, private readback, or a failing getter still
takes the native update path. Both squeeze callbacks remain in place. The fixture
changes an equipped slot and replaces its frame between callbacks to verify that
the second pass still repairs the resulting geometry. It also checks the sensing,
combat grid, noncombat grid, Flux Window and screen fallback anchors.

The previous rapid Shopping List resize tape ran against both source revisions.
Only the trinket manager changed in the frozen sources. Across 40 resize bursts,
each arm retained 520 scheduler flushes, 1,040 trinket layout calls, matching
anchor points and trinket geometry, and 40 Shopping List capacity changes.
Clear-and-set pairs on the trinket host fell from 520 to zero. Five pairs ran
per engine, client model, and collection mode, for 80 child processes.

| Lua 5.4, both addon owners | Paused heap growth before | Paused heap growth after | Median elapsed before and after, normal collection |
| --- | ---: | ---: | ---: |
| Forever Shopping List | 1,270,326 B | 1,133,814 B | 33 / 33 ms |
| Classic Shopping List | 1,270,546 B | 1,134,226 B | 43 / 41 ms |

Lua 5.1 avoided 144,640–144,960 bytes of paused heap growth. These deltas include
the fixture's anchor methods. Normal-collection CPU ranges overlapped. Both
Lua 5.4 CPU medians stayed at 93.750 ms, and the Lua 5.1 Forever median rose by
one host timer tick. The paused Lua 5.1 Forever samples include one 763 ms
outlier. The data establish a widget-write and temporary-heap reduction in the
replay. The raw counters and source identities are in `trinket-shopping-raw.csv`
and `trinket-shopping-evidence.json`. The installed trinket suite passed 645 checks
on both Lua versions, with six adjacent suites also passing on each.

### Pet bar root during display squeeze

The Pet bar compares its live root scale and anchor before applying geometry.
The notification and stance reconciliation paths still run their full layout
callbacks. In 48 changing display-squeeze passes, the root still updated 96
times and each of its scale, clear-anchor, and set-anchor writes fell from 96
to zero when the desired point matched. In 48 warm strip crossings, each writer
fell from 48 calls to zero. Changed anchors, private readback, failed getters,
and combat release retained their recovery paths. Ten pet faces and the stance
geometry matched across five client models and both Lua engines.

Seven matched 180-notification pairs per case measured overlapping wall-time
ranges and identical paused heap growth. The fixture establishes fewer widget
method calls in its modeled layout path. The current installed fixture passed
100 checks on each Lua engine. Raw samples and source identities are in
`FluxUI-pet-root-resize-20261205-roxvg4vp/evidence.json`.

### Classic profession reagent cells during bag updates

The recipe details pane updates the name, texture and count display when their
displayed values change. Native selection checks, generic item metadata lookups,
bag counts and tooltip updates still run on the original schedule. A failed
name setter can be retried after tooltip metadata has advanced because the
displayed name is recorded only after the widget write succeeds.

Across 64 bag callbacks with one count changing, the instrumented Classic
fixture went from 512 to 128 writes for two reagent rows and from 1,792 to 128
for seven rows. With every count changing, the seven-row run went from 1,792 to
896 writes. Visible text, icons, count colors and native reads matched in
Classic, Anniversary and Era fixtures, including incomplete metadata.

In five rotating 1,024-event sets, populated Lua 5.1 median elapsed time went
from 139 to 124 ms and Lua 5.4 from 144 to 130 ms. Paused growth went from
8,337.20 to 7,505.09 KiB on Lua 5.1 and from 7,052.17 to 6,324.06 KiB on Lua 5.4.
Windows child CPU ranges overlapped. Both engines passed the retry regression,
which reproduced a stale name after a failed setter in the earlier candidate.
Raw data and exact sources are in `FluxLogistics-reagent-paint-retry-2026-12-05-oxkdlge1`.

### Carried-item tooltip load states

Retail's tooltip post-call API model and the Classic progression legacy hook
model ran 36 matched replays across both Lua versions. Each arm hovered 1,536
bag items across 64 sweeps of the same 24 slots. The selected FluxUI owners
produced the same 7,168 inventory lines and 1,536 roster-summary reads in the
FluxUI and combined arms. The combined owner inspected each item and contributed
512 qualifying disenchant lines, using the expected Iwen and Bountiful Bags
labels in their respective client models. Item identity and the inventory
tooltip output matched across the enabled arms.

| Lua 5.4 median, 1,536 hovers | Selected owners off | FluxUI | FluxUI and FluxLogistics |
| --- | ---: | ---: | ---: |
| Retail action wall | 1 ms | 45 ms | 55 ms |
| Classic action wall | 1 ms | 42 ms | 54 ms |
| Retail Windows child CPU | 15.625 ms | 46.875 ms | 62.500 ms |
| Classic Windows child CPU | 0 ms | 46.875 ms | 62.500 ms |
| Retail retained Lua heap | 88,866 B | 234,235 B | 554,808 B |
| Classic retained Lua heap | 88,866 B | 234,491 B | 554,433 B |
| Retail action heap growth with collection paused | 0 B | 4,471,911 B | 4,627,559 B |
| Classic action heap growth with collection paused | 0 B | 4,471,975 B | 4,951,207 B |

The recorded process CPU includes fixture setup, verification, collection and
teardown. Exact bytes include the fixture and selected loaded owners. The
native tooltip frames and inventory sets were modeled. The replay instructions,
raw counters and identities are in `BAG-ITEM-HOVER-REPLAY.md`, `bag-item-hover-raw-load-states.csv`, and
`bag-item-hover-source-identities.json` in `Flux-load-state-desktop-2026-12-05-p02s9lf8`.
The roster reconstruction performed on repeated item hovers remains a measured
candidate for further work. Native tooltip frame time, rendering, taint, and
per-addon and whole-client CPU and RAM remain pending.

## Native loaded and disabled measurements

The Windows host had no WoW client process or game window at the start of validation. A later check found Forever running and sampled read-only process counters. Addon load state, current activity and adoption of the installed sources were unknown during that sample. The independent [Flux Performance Probe](../tools/FluxPerfProbe/FluxPerfProbe.toc) is available as a standalone diagnostics addon. It has no Flux dependency and starts recording only on `/fluxab <scenario-label> <5 to 180 seconds>`. Install it as its own `Interface/AddOns/FluxPerfProbe` directory for a native session and keep it loaded in all comparison arms. The existing FluxUI capture can help attribute a spike once the independent comparison finds it.

| Forever host observation at 13:41 CET | Result |
| --- | ---: |
| Samples and elapsed time | 31 over 30.003 s |
| Total process CPU | 64.6875 CPU s |
| Average logical-core use | 2.156 core equivalents |
| Working set | 5,211,164,672–5,266,636,800 bytes |
| Private memory | 7,639,924,736–7,692,779,520 bytes |

The external checkpoint retains `forever-host-observation.csv` and its calculated summary. This is a whole-process observation without a matched comparison arm or verified idle state.

### Observed Forever frame timing

At 14:21 CET the verified Forever 1.60.1.71309 window recorded one 30-second sample with the same 1,890 × 993 client area at both endpoints. It was in the background and unminimized at those endpoints. PresentMon captured only the verified `Wow.exe` PID and found one swap chain. The recorder disabled input tracking. Addon load state and the game activity during this session are unknown. [PresentMon release and checksum](https://github.com/GameTechDev/PresentMon/releases/expanded_assets/v2.6.1) · [Capture and column definitions](https://github.com/GameTechDev/PresentMon/blob/v2.6.1/README-ConsoleApplication.md)

| Whole-client measure | Result |
| --- | ---: |
| Presents | 2,061, averaging 68.86 per second |
| Present interval median / 95th / 99th | 13.76 / 19.82 / 27.09 ms |
| Maximum present interval | 64.46 ms |
| Display-change interval, 95th percentile | 33.38 ms |
| GPU busy per frame, 95th percentile | 5.91 ms |
| Process CPU | 86.77 CPU seconds, averaging 2.89 logical cores |
| Working set | 4,524,544,000–5,183,299,584 bytes |
| Private memory | 7,685,468,160–7,968,776,192 bytes |

The external runtime checkpoint contains `forever-presentmon.csv`, `forever-process-matched-window.csv` and `forever-native-summary.json`. Process counters and frame records came from the same capture window. The local timestamp columns use different clock conventions for the two tools. The updated sampler optionally starts a checksum-verified PresentMon console executable with `-PresentMonExecutable` and `-PresentMonSha256`. It records the frame and process counters using the same Windows performance counter. A five-second verification captured 341 frames within the six process sample endpoints. [Synchronized capture script](../tools/Capture-WoWProcess.ps1)

### Native background resize sweep

On 5 December at 19:32 CET, the user authorized a controlled background resize
on the verified Forever 1.60.1.71309 window. A native Windows size sweep made
24 changes without activating the window. The measured client area ranged from
1,890 × 993 down to 1,698 × 868 and returned to the original 1,890 × 993.
Earlier read-only takes were fixed-size background observations. The sweep
produced the verified extent changes.

| Observed native measure | Before the sweep | During resize samples |
| --- | ---: | ---: |
| Process sample duration | 7.73 s | 44.26 s |
| Average process CPU in logical-core equivalents | 2.63 | 1.15 |
| Private memory at the end of steady sampling and observed resize peak | 7,824,789,504 B | 8,636,956,672 B |
| Present interval median / p95 / max | 5.03 / 7.78 / 12.67 ms | No presents recorded in the remaining timed trace |

The private memory peak was 812,167,168 bytes above the end of steady sampling.
The final recorded present occurred about 12 ms before the first sampled extent
change. PresentMon was configured for 30 seconds. Process and extent sampling
continued after that timer while the synchronous sweep took longer than
scheduled. The trace establishes that presentations stopped appearing in the
recorded stream when the resize began and supplies no per-frame measurements
for the resize interval. A separate read-only sample at the restored size
recorded 1,464 presents over 7.91 seconds, with a 7.41 ms p95 interval.

This observed path used programmatic background sizing. The game's loaded addon
state and adoption of the edited sources were unverified. The process counters
include engine, graphics, and addon memory. The matched native addon load-state
matrix remains pending. Raw frame, process and viewport measurements and the
verified restoration record are under `native-resize-controlled` in
`Flux-performance-anchor-and-actions-2026-12-05-2wgrzuqv`. The reconciled values
are in `background-sweep-summary.json` and `native-observation-analysis.json`.

### Matched native runs

Test three states in each supported client. Run both addons disabled, FluxUI alone, and both addons enabled. FluxLogistics requires FluxUI. Verify actual load state every session and record dependency and provider changes in the probe’s addon list. Alternate run order with at least three repeats and retain cold first-open and warmed runs separately. Match location, scene activity, camera, resolution, frame limits, foreground state and profile. Save the original addon enablement and profiler options and restore them after the run. The independent probe reads these options and does not change them.

| Check | Matched native actions |
| --- | --- |
| Load and idle | Fresh login or reload, then repeat a settled idle window in a low-traffic scene. Repeat on a populated scene for native render cost. |
| Resize and scale | Same start and end dimensions and drag cadence. Test stock HUD, visible unit portraits, each options stack, workbench, and auction pane. Cover UI-scale change, combat exit and final geometry. |
| Settings and windows | Cold and warm options, search, preview, slider drag, and same category reload. Repeat bags, character, map, meters, binding, spellbook, and profession windows. |
| Inventory and vendor | Native and Baganator bags, closed bag updates, loot and item metadata, bank, mailbox and merchant open, close and tab switches. Check empty and populated data and applicable provider combinations. |
| Auction and logistics | First and warm Auction House open, owner-result bursts, scroll and selection, equal and changed shopping capacity, recipe list and graph, network orders, and queued restock transitions. Keep legacy and modern surfaces separate. |
| Combat and world | Repeat safe target swaps, aura and resource updates, cast, interrupt, combat start and end, party and raid changes, nameplate churn, zone changes, vehicles and Edit Mode. Verify secure actions, visual parity and taint independently. |

The probe records per-frame elapsed histograms in 1 ms bins, longest frame, per-second FPS and available native CPU metrics. Use before/after differences for native threshold counters. Session peak and session average retain the client’s earlier activity. Addon and Lua heap bytes come from the client’s Kibibyte readings without rounding to MB. One endpoint refresh each provides two memory readings per window without changing the collector. Keep repeated samples to distinguish retained growth from temporary allocation and garbage collection. Unloaded addons have no per-addon measurement. Older or disabled profiler APIs leave their metrics absent.

The [capture analyzer](../tools/analyze_flux_perf.py) reads exported `FluxPerfProbe.lua` SavedVariables as data. Run `python tools/analyze_flux_perf.py idle <saved-variables-path>` with the same capture label across the three arms. It accepts multiple SavedVariables copies and deduplicates identical records. It requires three captures per state and checks the recorded build, frame limits, viewport endpoints, profiler mode and other loaded addons. Its JSON preserves every run and reports median, minimum and maximum values plus differences between arm medians. Frame percentiles are reported as lower bounds of the recorded bins. Controlled fixture captures passed, including rejection of incomplete, mixed-load and mismatched configurations. Scene activity and character profile still come from the native test protocol.

### Native addon memory completeness

Add `--require-addon-memory` to a matched analysis that must include Lua memory for each loaded Flux addon. The analyzer checks both endpoints of every capture for native-reported total Lua heap and each loaded Flux owner's memory. It identifies the run and field for missing, negative or nonfinite readings. A disabled owner has no addon memory field.

The probe converts the client's KiB readings to bytes without rounding. The reported resolution remains that of the client API. The matched Windows process CSV provides CPU ticks, working set and private bytes independently. Both measurements use samples, so temporary memory between samples can go unobserved.

Twenty-three analyzer tests passed, including a complete three-arm fixture and missing and invalid endpoint controls. Default archive analysis remains available. The archived Forever idle exports still contain zero verified disabled repetitions.

### Native addon CPU evidence completeness

Use `--require-addon-cpu modern` with C_AddOnProfiler captures. Every recorded periodic sample needs a valid recent average CPU value for the application, all addons and each loaded Flux addon. Use `--require-addon-cpu legacy` for script profiling captures. Each loaded Flux addon needs valid start and finish CPU values with a nondecreasing counter. Both modes require that the capture meets its requested duration.

CPU and memory checks can be combined with the matching process CSV validation. The defaults retain the descriptive archive behavior. Before the new opt-in check, synthetic three-arm comparisons with complete memory and host data accepted missing modern metrics, a companion estimate from one sample, a missing legacy endpoint, and an under-duration window.

Thirty analyzer tests pass. Strict comparison accepts five complete modeled client cases and rejects twenty incomplete cases with run and field details. The three historical Forever both-loaded runs have complete periodic CPU values and still lack matched disabled and FluxUI-only arms. The audit inputs are in FluxPerfProbe-native-cpu-coverage-audit-2026-12-06.

### Paired process CPU and RAM

For host CPU and RAM, run [Capture-WoWProcess.ps1](../tools/Capture-WoWProcess.ps1)
with the verified game PID, executable, destination CSV and a unique `-RunId` for
each repeat. Use that same ID as the third argument to `/fluxab`. For example,
start a 40-second process sample before `/fluxab idle 30 idle-off-01`. Leave a
few seconds after the probe finishes. Retain the same `idle` scenario label across
all three load states and assign each repeat its own run ID.

An optional `-ReadyReceiptPath <new-json-path>` publishes the first sampled row
while the trace is active. Check process identity, timestamp, viewport and
window state from this receipt before issuing a test action. The CSV is still
written at the end of sampling.

Tracked window rows also record `foregroundProcessId` when Windows can identify
the foreground window's owner. Compare that field with the game process ID to
catch a game-owned popup even when the main window itself is in the background.

Give the analyzer one `--process-csv <path>` argument for each captured run alongside
the exported SavedVariables. It pairs the files by run ID and verifies the recorded
executable build and process identity. It takes CPU tick differences over the Windows
performance counter interval and reports the measured working set and private bytes
at the endpoints and observed minimum and maximum. Whole-second probe timestamps
define an interior window so the calculation can use observed samples without
interpolating CPU or memory at the boundaries. Native per-addon CPU and Lua heap
remain in their existing metric fields. Windows process bytes include the client,
engine, graphics, and addons. Probe-only exports still work without process files.

Use `--window-check resize` with `-TrackWindow` process samples for a matched resize. Each interior sample series must show a client-area change and a return to the initial area, with the same ordered sizes and focus state across captures. A sampled transition can last a different number of rows. Use `--window-check fixed` for the fixed-size control. Keep the separately verified window move and restoration receipts to establish exact outer bounds and event timing.

Offline verification exercised three synthetic captures per state, in-game probe
fixtures on both Lua versions, and the PowerShell sampler with a mocked process.
Missing, duplicate, wrong-build, mixed-process and truncated process inputs were
rejected. Matched native host captures remain pending.


## Desktop bag hover formatting and character roster refreshes

The inventory tooltip still reads a fresh summary and provider result for each
hover. The renderer keeps one temporary list of locations per tooltip, skips
sorting arrays with fewer than two rows, and uses the first realm to detect
mixed labels. Tooltip content, glyphs, line limits, location order, and
existing hook cadence matched on both Lua engines. Sixty-five checks per
engine cover Retail and Classic hooks, changed options and item counts,
provider handoff, replacement saved data, and a 25-character roster.

Across 1,536 matched Retail and Classic hovers, sort calls fell from 3,072 to
1,536 and single-location string joins fell from 5,632 to zero. Lua heap growth
with collection paused fell by 487,424 bytes on Lua 5.1 and 417,792 bytes on
Lua 5.4 per combined loop. Timing ranges overlapped. These counts describe the
desktop fixture and the renderer used in that fixture.

FluxLogistics now reads the sorted character snapshot directly for blank search.
Filtered search still checks each candidate. The selected character, wheel
position, stock values, and row click behavior matched in the two provider
models. With 46 characters, 12 stocked rows, and 24 bag updates, blank-search
actor key lowercasing fell from 1,104 calls to zero. Across 160 updates in that
scene, heap growth with collection paused fell from 3,973.73 to 2,768.73 KiB
on Lua 5.1 and from 2,988.73 to 2,072.48 KiB on Lua 5.4. The two-character
control had a smaller reduction. Retail, Forever, Classic, Anniversary, and Era
package fixtures passed on both engines. Native hover timing, roster behavior,
and appearance remain pending.

The external checkpoint `Flux-performance-matrix-and-hover-2026-12-05-rh6tvwzy`
contains verified source snapshots, Git history, and metadata for 47 available
settings paths. The authoritative tooltip source changed from
`a4abab5707f9ce922f6203239808d23b751c8f627caf407c767d8095b36bba02` to
`d5c8219d6047a23506fd41965e04a0b043683ed2b47cca19e543d8660c26507e`.
The roster source changed from
`f2ded591849aa56f89b017fd83d55bf439e65595d13a6e17c3cc0794b9312509` to
`7d1f6f31d735817c49167c25c14d41ffb937490ff1d1a75c18e671596288e6ef`.
Desktop raw data is in `FluxUI-bag-hover-presentation-20261205/measurements.csv`
and `FluxLogistics-roster-refresh-2026-12-05-nj7uff8t/replay-results.json`
outside AddOns.

## Automated native Forever probe

Addressed commands to the verified Forever 1.60.1.71309 window and read the
probe's account SavedVariables after an authorized UI reload. The three
12-second captures verified that both FluxUI and FluxLogistics were loaded at
both endpoints. The 1,890 × 993 viewport stayed fixed and the window was in
the background and unminimized in all 52 host focus observations. Twenty-one
other addons were present. The native addon profiler was already enabled
and legacy `scriptProfile` was 0. No profiler preference changed.

| Run | Present interval p95 | Average process CPU in logical cores | Private bytes change | FluxUI Lua bytes at end | FluxLogistics Lua bytes at end |
| --- | ---: | ---: | ---: | ---: | ---: |
| `dec5-a0` | 12.21 ms | 2.424 | +20,832,256 | 145,222,944 | 11,225,302 |
| `dec5-a1` | 9.61 ms | 2.491 | +3,416,064 | 151,351,100 | 11,225,302 |
| `dec5-a2` | 15.78 ms | 2.559 | +2,408,448 | 90,829,741 | 11,220,493 |

Each host window has 11 samples inside the matching probe timestamps. Present
intervals were calculated within those windows using QPC. The probe's Lua
histogram p95 lower bounds were 12, 10, and 15 ms. The median sampled recent
native CPU metric ranged from 0.2251 to 0.4847 ms for FluxUI and 0.00054 to
0.00079 ms for FluxLogistics. Whole-process snapshots include engine and
graphics memory. The initial independent probe confirms the loaded state.
It does not establish a disabled-load CPU or RAM difference, or adoption of
the Retail source changes in Forever.

The analyzer now accepts the client's sparse SavedVariables tables while
preserving actual bin indices, and preserves PowerShell's seventh UTC
fractional digit when testing sample boundaries. Nine Python tests pass.
Both issues reproduced with the pre-change analyzer.

Both FluxUI-only attempts persisted the temporary companion disablement. The
first timed out during command delivery. The second returned 52 focus samples,
of which 37 were in the background. PresentMon reported lost ETW events and
there was no FluxUI-only record after the next SavedVariables flush. The
original enablement was restored in the client and verified byte for byte
against all four backed-up files after the authorized UI reload. The
both-disabled state and matched resize arms remain pending.

The read-only foreground check found no quiet interval with the chat field closed. Background command delivery and SavedVariables readback were verified.

Raw CPU, process memory, frame metrics, window focus, and the saved probe export
are in the external `Flux-native-matrix-2026-12-05-dkv270oh` checkpoint.
`dec5-arm-a-interior-host-qpc.json` documents the conservative host pairing.
The original host CSV spans all three repeats. Its per-row run ID was blank.
The saved probe times and the host executable metadata identify the disjoint
matched windows.



## Cooldown overview and native window observations

The Account Stock cooldown overview reads the indexed recipe list before
asking the crafting owner for routes. It skips that call when a stock item
has no recipe entries. The requester and route checks still run for every
eligible craft. The selected scope, scroll, visible rows, binding decisions,
cooldown clock, and shared ticker matched in the desktop fixture.

| Repeated Account Stock overview measure | Baseline | Candidate |
| --- | ---: | ---: |
| Candidate calls across 12 opens with 1,200 stock-only items and 48 recipe outputs | 14,976 | 576 |
| Cooldown reads across the same opens | 576 | 576 |
| Binding reads across the same opens | 252 | 252 |
| Temporary Lua 5.1 heap growth with collection paused over 60 opens | 6,662.83 KiB | 2,162.83 KiB |
| Temporary Lua 5.4 heap growth with collection paused over 60 opens | 5,420.76 KiB | 1,483.26 KiB |

The sparse case also skipped redundant route checks. Recipe-only controls
performed the same calls and used the same temporary heap. The three
focused installed suites passed on Lua 5.1 and 5.4. The new
inventory overview assertion failed on the exact frozen baseline. The
desktop replay includes Forever, Retail and Classic source shapes. Native
latency, allocation, and visual acceptance remain pending.

The runtime file changed from `982f29d44d70f273ba0e9afd456685c09fb9429ba6e04bc719f9536fe8286cb2` to
`450fd038a972e627378f079fa0b0527bb2911b020043333ed9c461557db0d15d`. The regression fixture changed from `3f591d9f938555dccbbbc3df875387de909cd449f18036a0a7eeb7e6f080bc60` to
`607f6c3fdcacd1acfd5540d890c02c72ef1d4389f6710e0092a811c2e569d886`. The exact pre-edit source and Git history are verified in
`Flux-performance-source-and-live-work-2026-12-05-fyddeeuy`, with metadata for 47 available settings paths. The raw
replays are under `FluxLogistics-cooldown-overview-2026-12-05-56r85rb8`.

### Installed source identities

A read-only pre-edit inventory hashed the manifest candidates on Retail,
Forever, Classic progression, Classic Era, and Anniversary. The scan
covers the TOCs, their listed code and bindings, and XML Include and Script
file references. All 639 FluxUI files in each candidate closure and all 81
files per FluxLogistics candidate closure matched the corresponding Retail
file bytes. The two FluxLogistics candidates were compared separately. All
15 candidate manifests resolved their declared paths. The inventory includes
conditionally declared files and does not determine which gates the
client selected or when it loaded the bytes. This inventory preceded the
cooldown overview change. Its manifest, summary and replay script are under
`Flux-installed-source-receipt-2026-12-05-a8yfnkog`.

### Passive Forever process and viewport

The Windows sampler's optional `-TrackWindow` records the same verified
window's handle, foreground, visibility, minimized state, and client area in
each CPU and memory row. It samples the window through read-only Windows
queries. A live 12-second verification on Forever 1.60.1.71309 returned
13 observations of a visible, unminimized 1,890 × 993 background window.
The existing process identity, PID, QPC and byte counters remained available.
The sampler source SHA-256 after this change is `3ff5532bb4c1fcc82ef6b3c770e8aa7a920bc3b842cd17a4ff392f6fe7763129`.

The 11.993-second measured interval used 34.906 CPU seconds, an average
of 2.911 logical cores. Working set was 3,001,876,480–3,040,550,912 bytes.
Private memory was 7,746,170,880–7,785,885,696 bytes. These observations
describe the whole process. They carry no fresh loaded-addon receipt or
frame timing. The earlier three both-enabled captures remain the verified
loaded arm. Matched disabled and resize comparisons remain pending.
Controller, visible UI, and combat parity were outside this passive take.

The optional sampler path was verified using the installed live client.
The legacy columns remain available when the switch is omitted. Raw rows
are in `Flux-installed-source-receipt-2026-12-05-a8yfnkog/forever-window-passive-193447.csv`. The native collection does not change window
focus, physical input or addon settings.


## Nameplate frame lookups and native comparison guards

The two per-frame nameplate skin owners each resolve their existing unit
frame directly. The Forever health bar geometry owner still resolves and
reads the health container and bar when it uses them. Retail keeps its
existing level display updates. The geometry and visibility recovery paths
retain their original cadence and writes.

In each 40-plate, 288-tick comparison, the two branches made 23,040 fewer
native-shaped property reads. Forever health container and bar reads per
field fell from 23,680 to 12,160. Retail reads per field fell from 11,840 to
320. Unit-frame lookups stayed at 11,840 per branch. Forever made the same
240 fade and 160 point writes, and Retail made the same 80 hide calls.
Desktop timing ranges overlapped. Both Lua engines passed 406 Forever and
39 Retail assertions. The new read budget failed against the exact
pre-edit code. Native pixels, taint, and frame-time impact remain pending.

The production source changed from `16343dc03fef549341594b01ba97f60e43bd19e3cb3af7e3bbeef80ba5e9a3ec` to
`f1cac0cda503706caaf92afd298201eb4a1eaf1dd6c95eab963774fcccf08951`. The regression fixture changed from `9f99653477314e0d1ec82001f6bb61dab99207f145026e1d9f42ebe840b6f7ec` to
`3920afff01b70b3ef9a5d14a686fa34b5c0e28b33ea10c6d41f80dd3adf70c86`. The baseline checkpoint is `Flux-performance-source-and-live-work-2026-12-05-fyddeeuy`.
Raw matched trials and call counts are in `FluxUI-nameplate-readout-20261205/frame-only-results.csv`
and `FluxUI-nameplate-readout-20261205/frame-only-operations.txt`. A separate anchor rewrite was
left in scratch after mixed desktop timing.

For a matched idle comparison, use `-TrackWindow` when capturing each named
host repeat and add `--window-check fixed` when analyzing it. This verifies
visibility, minimized state, foreground and exact static client area within
each interior probe window, and checks that foreground and client area
match across runs. For a known size-changing scenario, `--window-check focus` accepts the observed areas and still rejects mixed focus. Viewport
timing, scene activity, and unobserved changes between samples require the
native protocol. The new checks refuse missing window columns. All 12
Python tests pass, including the fixed and size-changing cases.

The sampler preserves an unknown foreground observation if Windows returns
no foreground handle. The final sampler SHA-256 is `4fa97f2a9cd49a2884d6d1db4b73490eff75607cc329ac7f94588a2f383dc073`.
Additional live checks at the same Forever process verified six samples
with the window fields and six with the legacy schema. The raw compatibility
rows are `sampler-compat-true-194207.csv` and
`sampler-compat-false-194213.csv` in the same passive receipt folder.

A scratch-only lease prototype uses the independently installed recorder
unchanged. In the Lua fixture, it confirms the intended loaded state
after normal reload and restores the original saved flags for the next
load before any capture. Thirty-eight checks passed on each Lua engine.
Native startup write permissions, actual persistence, and unchanged live
loading after restoration need a canary. The additional diagnostic was
not installed or run in the current client. The design and tests are
under `Flux-native-matrix-2026-12-05-dkv270oh/probe-lease-prototype`.

The final two runtime hashes were subsequently verified at all five
installed paths. The four original Forever addon-enablement files also
still match the recovery backups byte for byte.


## FluxBorder and window resize attribution

FluxBorder attaches decorative textures to native frame anchors. The
connected-border owner, Core/BorderJunctions.lua, subscribes to display size
and UI scale changes and tracks layout updates from individual owners.
Display and scale events request a global pass. The structural scheduler
coalesces requests, and continuous ordinary flushes are rate-limited to
one geometry pass per 50 ms. Explicit layout commits retain their existing
timing. A pass reads owner geometry and aligns named HUD panels. When the
geometry changes, it can solve intersections, plan clipped material, and
repaint replacement fragments and meshes. A matching layout signature
ends that pass after the read.

An exact desktop replay exercised 24 size notifications with 18 canonical
two-piece junction groups and two border styles. The tracked rectangle
getter calls below include the strict fixture's observed border owners.

| Matched border scene across 24 updates | Rectangle getter calls | Junction solves |
| --- | ---: | ---: |
| Duplicate display notifications with unchanged geometry | 1,728 | 0 |
| Six owners move through each step, using their local notifications | 720 | 24 |
| Same six moves with a global display notification on each step | 1,872 | 24 |

The global path also rebuilt more spatial cells. This gives a concrete
reason for resize work to rise when HUD anchors move. The older scoped
native watch recorded a 305.4 ms border scheduler callback after a HUD
layout change, outside the controlled window resize. That observation
shows a border pass can take long enough to hitch. The native Forever
window sweep measured presentation and process memory at the point where
the window changed size. It did not capture verified border callback
timing or the loaded addon set. The current native border share remains
unmeasured.

The exact replay uses border source 51456b6cb0edbe3a4ab6feb087ab3777fab6b79e83fd3326a16d1711a8997500. Raw results are in
Flux-border-resize-audit-2026-12-05/canonical-before-51.csv and canonical-before-54.csv.
An experimental display-only branch kept the same final mesh and reduced
work in the modeled resize. A separate exact-source control found that it
could retain a distant border when that source's texture coordinates
became unavailable without geometry changing. The cold path restored its
original paint. That experiment stays in scratch. The counterexample and
baseline are in Flux-native-matrix-2026-12-05-dkv270oh/border-display-audit.

### Outer border anchor reuse

The action bar and grid envelope now checks its native anchors when the
layout reports moving geometry. Correct anchors stay attached. This path
still queues one local junction invalidation and performs the usual
layout commit. Different or unreadable points keep the existing repair
with one clear and four writes.

| Matched 960-update envelope replay | Baseline | Candidate |
| --- | ---: | ---: |
| Outer anchor writes | 4,800 | 0 |
| Guarded point reads | 0 | 4,800 |
| Local invalidation deliveries, including native size changes | 5,760 | 1,920 |
| Layout commits | 960 | 960 |
| Lua 5.1 heap growth with collection paused | 7,697,710 B | 6,653,190 B |
| Lua 5.4 heap growth with collection paused | 5,891,950 B | 5,024,086 B |

The five matched desktop runs per engine measured medians of 28 → 28 ms
on Lua 5.1 and 27 → 24 ms on Lua 5.4. The focused fixture passed 359
checks per engine, including native point drift and unavailable point
values. The source changed from b7a23c91015ccae544fb51c7c08dd91098a0b652c2e50845fa5eabb7838ded27 to 3fb6a84a991f257647b1c9eae5899a848f73535937a8285ea519418a3794be45.
The exact source and Git history checkpoint is Flux-performance-border-resize-2026-12-05-r55ejqrk, including
metadata for 47 available settings paths. Raw results are in
FluxUI-unified-border-resize-20261205/resize-owner-results.csv. Native frame timing and pixels
remain pending.

### Independent Classic recipe viewport work

The Classic, Anniversary, and Era recipe details pane uses the same indexed
reagent list at a fixed visible row count. The size-only path now reuses
those rows. Capacity changes, wheel and paging actions, late item data, and
native and fallback bag counts still receive the existing paint.

Across 240 paired viewport callbacks and seven visible reagents in a
border-free fixture, generic lookup calls fell from 3,360 to zero at stable
capacity. A mixed native and fallback scenario avoided 480 redundant bag
reads. The threshold control still painted when a row became visible.
All 16 installed focused and data-event checks passed on Lua 5.1 and 5.4
across the Classic-family fixtures. This independent resize cost is scoped
to those clients. Existing Forever workbench and auction replays cover
other independent resize paths. Classic recipe details source changed
from c5cbb790fa606c1a378e2d692a2e16b19717a6fadb75372b9fdd791be1533273 to 9c9cfc8c2290207d5af46667f75798bce0e244df2d9676a0ef8559c08ee810eb. The measurements are in
FluxLogistics-detail-viewport-2026-12-05-djsq0gju.

Eight directly related envelope, strip, panel, display and renderer suites
passed on both Lua versions. Lua 5.4 also passed the static-geometry and
observer suites. The static-geometry fixture needs string.pack, and the
Lua 5.1 observer assertion reproduced on the exact archived solver.
The separate independent-region run exceeded its initial 60-second limit.
Results are in Flux-border-resize-audit-2026-12-05/installed-border-checks.json.

The final two runtime hashes match at all five installed paths. This
comparison checks on-disk files. The game was left running during the audit.


## Resize probe, border allocation and mail browsing

A read-only command on the verified background Forever 1.60.1.71309
process confirmed both addons loaded and reported the active connected-border
renderer version as block-border-locality. Its current cumulative solve
counter was five. The character was stationary and outside combat at that
check. This is native loaded-state evidence from the client already open
before the edits. It does not identify the exact in-memory source bytes or the
cause of any window-size hitch.

### Optional resize evidence in the independent probe

The standalone probe accepts a named run followed by resize. For example,
`/fluxab viewport 12 viewport-both-1 resize` records the counts and first
and last elapsed times for display size and UI scale notifications. On the
loaded FluxUI arms it also records the border renderer version and numeric
passes, geometry reads, solves, full invalidations, panel alignments, and
unchanged-pass counters at both endpoints. The Lua fixture confirms that
each observer registers only during the opt-in sample and is removed after
finish or cancel. Unavailable counters remain absent. The profiler and addon
enablement paths are untouched.

The analyzer includes the event observations and border deltas in the same
run as frame timing and whole-process CPU and memory. It rejects mixed
capture modes, different event support, invalid timestamps, and reset
border counters. For a changing viewport, pair the named probe run with the
host's `-TrackWindow` capture and use `--window-check focus`. A fixed-size
control can require `--window-check fixed`. Frame timings and counter deltas
describe the same measured window. The count of border solves does not
assign individual frame gaps to Lua.

Both Lua engines passed the standalone probe fixture, and all 15 Python
analyzer tests passed. The tool changed from f1dad2a9bfb7782cfe5ab756339c5201d764f73a5a2119425ebc339652d3c1da to 2a028aea91e54d04604c837237937d4031d4ad2d4a286c3f8c41d7c16e2c93d3.
The open game still has the previous deployed probe. The evidence above
came from a read-only command and requires no reload or addon toggle.

### Full connected-border paint allocation

The existing cold pass still validates all native source material, reads
geometry, solves the layout, and commits replacement fragments. Its cell
preparation now intersects a lone unplanned rectangle directly and allocates
a fallback list only when a clipped rectangle survives. The scoped layout
and paint caches continue to validate artwork and handle missing or opaque
native inputs.

| Modeled border layout | Lua | Full passes | Baseline paused allocation | Candidate |
| --- | --- | ---: | ---: | ---: |
| 12 outlines | 5.1 | 31 | 27,885,393 B | 26,926,129 B |
| 12 outlines | 5.4 | 31 | 21,512,250 B | 20,779,658 B |
| 60 outlines | 5.1 | 19 | 67,999,682 B | 65,062,434 B |
| 60 outlines | 5.4 | 19 | 51,283,827 B | 49,047,299 B |

The dense model retained the same 10,298 rectangle reads, 64,562 modeled
native material and availability getter calls, 17,499 paint and layout
setter calls, and final committed geometry. CPU ranges overlapped. Retained
Lua occupancy increased by about 0.8–1.2 KiB in the same dense fixture.
The source-unavailable, getter-error and UV-change counterexamples matched
the original full-renderer behavior. The final source hash is 942e10fd4241b7f1b138603a893483798262103419914a961b59b462d349d77f,
with exact baseline 51456b6cb0edbe3a4ab6feb087ab3777fab6b79e83fd3326a16d1711a8997500. Raw timings and phase breakdowns are in
Flux-native-matrix-2026-12-05-dkv270oh/border-prepare-cell. Native frame time and rendered pixels remain pending.

### Repeated viewport key formatting

The unit-frame squeeze keeps its existing live scale and dimension reads and
reuses the formatted key when those inputs agree. In 40 matched size and scale
updates with five registered frames, numeric formats fell from 800 to 80.
All 1,200 native reads, 80 factor builds and 400 writes for each modeled
width, partition, atlas, and outer border path matched. Seven paired 2,400-update
runs measured 82 → 71 ms median on Lua 5.1 and 67 → 58 ms on Lua 5.4, with
unchanged paused allocation. Both engines passed the 31-check fixture, which
includes changing the viewport from a previous frame's width handler. The
source hashes are 3c677623bad7de244b6d39daa9237c6646baa690b95d5ade50ba47917443d07e and 1ff474ff638817f13f9e7f5e42466cbd226c4983f63bf8bb63829157d6993daf. Raw trials are in
FluxUI-viewport-squeeze-key-20261205.

### Mail Storage source changes

The account source picker reads the existing sorted network snapshot directly
and builds donor sets only for entries that pass its stock and location checks.
Changing source 20 times in the 1,201-item fixture avoids 24,020 intermediate
item list entries. The donor identities, quantities, ownership scopes,
ownerless Warband behavior, icons, and request permissions matched. The
single-character route had the same work and temporary allocation.

Across 64 location switches, the scoped Mail and Bank scenario's paused heap
growth fell from 9,434.55 to 2,804.55 KiB on Lua 5.1 and from 7,963.23 to
1,905.98 KiB on Lua 5.4. The All Stock and Bank scenario had a smaller
reduction. Desktop timing varied with engine and scope. The six installed
checks passed both Lua versions. The source hashes are e9b1eb4724c19f3f98549284e2f5d8e5c3e4779e66673f8ee0acacc04b908d33 and
8b498669ce2bf9883f341be536067a378c20194c0537fe5128101467252a82fb. Raw trials and focused checks are in FluxLogistics-mailbox-browse-locations-2026-12-05-nj_agflk.

The pre-edit source and Git history verification is in Flux-performance-resize-probe-and-actions-2026-12-05-p4c5ayx8,
with metadata for 47 available settings paths. Matched native addon-loaded
and disabled resize timings remain open.

The five focused installed probe, viewport and border checks passed on
each Lua version. A separate direct regional plan run reached its initial
60-second limit. The earlier maintained regional plan check passed on
the byte-identical staged source on both engines. Results for the installed
checks are in installed-core-probe-and-viewport-tests.json in the checkpoint.

The three updated production source hashes match across all five installed
paths and the four original Forever addon-enablement files still match
their backups. The guarded fresh pre-resize read found no suitable quiet
background interval with chat closed. That attempt left the viewport alone.


## Live viewport pilot and layout actions

### Background resize and fixed-size control

The updated independent resize probe was written to its existing Forever
folder after saving the exact prior file outside AddOns. One authorized
background UI reload wrote the probe SavedVariables. The installed Lua
file is 2a028aea91e54d04604c837237937d4031d4ad2d4a286c3f8c41d7c16e2c93d3.

The short native pilot on Forever 1.60.1.71309 verified that the background
client area changed from 1,890 × 993 to 1,872 × 984 and returned to
1,890 × 993. The outer window returned to 1,906 × 1,032. The smaller
size was read back before the restore request. The measured interval from
the size call returning to the restore request was 1.765 seconds.
Host-side process and window rows were written. PresentMon reported
370,864 lost ETW events and produced no usable frame CSV. The two
scheduled probe captures did not start, as confirmed by an in-client
readback of its unchanged record list. This pilot establishes the
Windows size change and restoration.

A subsequent direct command was visibly acknowledged and completed an
eight-second fixed-size run at the restored dimensions. The window
stayed in the background in all seven host observations inside the
conservative probe interval. Both Flux addons were loaded. The longest
in-game frame was 130.00 ms while border passes and solves stayed flat,
and the probe counted no display size or UI scale notifications.

| Fixed-size native observation | Result |
| --- | ---: |
| In-game frames observed | 1,036 |
| Longest frame in the in-game loop | 130.00 ms |
| Recorded border passes / solves before and after | 43 → 43 / 13 → 13 |
| Process CPU over the 5.991-second interior | 11.578125 CPU seconds |
| Average process CPU in logical cores | 1.933 |
| Working set, first and last interior observations | 3,634,802,688 B → 3,635,564,544 B |
| Private memory, first and last interior observations | 8,190,570,496 B → 8,191,029,248 B |
| FluxUI / FluxLogistics reported Lua memory at finish | 287,955,131 B / 8,647,444 B |

The fixed-size frame measurement comes from the game loop, and process
CPU and bytes describe the full client. The fixed-size control and
unpaired resize pilot do not determine the resize or disabled-addon
performance difference. A future resize run needs a direct acknowledgement
that the in-game record is active before changing the window. Raw host and
window samples, the corrected numeric readback, and the installation receipt
are under Flux-native-matrix-2026-12-05-dkv270oh/probe-resize-upgrade.

Reanalysis of the older 24-change trace found 55 presentations between
the last original-size sample and the first changed-size sample. The
final recorded presentation is 11.99 ms before the sampled changed size.
The true geometry change lies inside the 295.77 ms sample bracket.
The unobserved timing inside that bracket prevents assigning all 55
presentations to the original viewport. That archive has an exact final
client area and lacks a numeric final outer-window extent. Its exact QPC
receipt and validator are in
Flux-native-matrix-2026-12-05-dkv270oh/viewport-receipt.

### Pooled Layout Preview handlers

The Layout Settings preview now attaches its click and tooltip handlers
once per pooled frame and updates each frame's current preview action
and reference fields. The paths retain existing redraw, ghost placement,
selection, tooltip text, live rectangle reads, and frame geometry.

Across 600 real widget size callbacks in the desktop models, script
writes fell from 27,000 to zero in the ordinary Retail preview, from
25,200 to zero in Forever, and from 14,400 to zero in the placement view
on both models. Ordinary Forever heap growth with collection paused fell
from 6,945,600 to 5,232,000 bytes on Lua 5.1 and from 6,134,592 to
4,550,592 bytes on Lua 5.4. The paired desktop medians were 31 → 26 ms
and 30 → 26 ms, respectively. Timing and heap observations are scoped
to the preview fixture. Both Lua engines passed the installed
interaction fixture. The source changed from 5bad20a1e30a29385c51885a3d3f60847db88e59e622302c66bce99a8b318bd2 to
07f8d7eaf667f2d80581cc911a6905a544aa87d5ab4b6f76fd86055980190cfe. The raw replays are in FluxUI-layout-preview-interaction-20261205.

### Restock preset filtering

The stock restock view now admits rows for the selected preset before
requesting item metadata or formatting its source label. Global reagents
and Chronoboon rows retain their scope, and the selected preset still
receives late item names through the native item update path.

In 24 switches among eight 32-item presets, fallback item-name calls
fell from 4,152 to 576. The same calls were avoided with a typed filter.
The all-presets control retained 4,152 calls, with the same ordering,
coordinates, targets and pending markers. Forever populated desktop
medians for 120 switches fell from 56 to 47 ms on Lua 5.1 and 40 to
33 ms on Lua 5.4. Six focused installed checks passed on both engines.
The source changed from c9128d0244834f2d506a94a19b701006604995537c2c1c15b2fd4ca20d3c295c to acc2f159cea77fab22eb1a7967ad3eafab546617e878129febabeba42005cd00.
The raw replays and late-data receipts are in FluxLogistics-restock-preset-selection-2026-12-05-0esk1eqq.

Both runtime fixes use the verified pre-edit source and Git history
checkpoint Flux-performance-viewport-pilot-and-stock-2026-12-05-w8d0eri3, which includes available settings metadata.
Native timing and visual acceptance for those changes remain pending.

## Confirmed background resize and World Map resize work

### Forever window resize

Forever 1.60.1.71309 recorded two 13-second probe runs in the same live
session. The probe checked that the character was stationary, out of combat,
and neither casting nor channeling before starting. Both Flux addons were
loaded in both runs. The capture labels were distinct so a previous chat
message could not authorize a new resize. The verified foreground window
belonged to another application when the resize began and when restoration
finished. All 21 resize process samples kept Forever visible in the background.

| In-game measurement | Fixed size | Background resize |
| --- | ---: | ---: |
| Run ID | vp205017370f | vp205229864r |
| Frames recorded | 1,631 | 1,422 |
| Longest frame | 111.000009 ms | 1,190.000057 ms |
| Display-size and UI-scale events | 0 and 0 | 2 and 2 |
| FluxBorder passes and solves | 0 and 0 | 20 and 11 |
| FluxBorder geometry reads and full invalidations | 0 and 0 | 14 and 4 |
| FluxUI Lua bytes at finish | 112,640,660 | 429,189,172 |
| FluxLogistics Lua bytes at finish | 8,645,676 | 8,641,148 |

The client area changed from 1,890 × 993 to 1,872 × 984 and returned to
1,890 × 993 at the original position. The original 1,906 × 1,032 outer window
was also restored. Windows returned from the shrink request in 30.5708 ms.
The restore was requested 1.782986 seconds after the shrink returned and
finished in 213.4242 ms. The two size changes occurred inside the acknowledged
probe window. Both were requested with Windows' no-activation flag.

The resize run has 12 host samples inside its conservative whole-second probe
bounds. They cover 11.0031625 seconds and 19.484375 process CPU seconds.
Private bytes went from 8,146,706,432 to 8,199,757,824 and peaked at
8,472,932,352. The working set went from 3,021,651,968 to 3,083,124,736 and
peaked at 3,083,612,160 bytes. The fixed-size arm has in-game data and its host
job was interrupted during a later focus check. A separate control was stopped
when its recording acknowledgement could not be verified. Host CPU and memory
therefore describe the resize run alone.

This run verifies native FluxBorder activity during a resize with both addons
loaded. Display and scale events request broad junction work. The actual
geometry change can require reevaluating panel alignment, intersections, and
clipped border material. The frame histogram has no worst-frame timestamp or
callback CPU durations, and Lua bytes are snapshots taken at different times
within the session. FluxBorder's share of the longest frame and of the memory
changes remains open. The enabled and disabled comparison and a longer
interactive drag are still pending.

The sanitized in-game readback, host CSV, acknowledgement, command timing,
and window receipt are under
`Flux-native-matrix-2026-12-05-dkv270oh/probe-resize-upgrade/vp205229864r-*`.
The independent probe source SHA-256 is
`2a028aea91e54d04604c837237937d4031d4ad2d4a286c3f8c41d7c16e2c93d3`.

### Embedded World Map reflow

The embedded World Map's resize handlers scheduled an existing layout sync.
That sync refreshed a private geometry record with no consumers. The mount
path already captures the scene needed by fitting, and the repair path checks
actual placement separately. The candidate removes the unused refresh and keeps
each scheduled sync, the initial readiness sample, real placement repairs, and
the transition to the full map.

| Forty coalesced viewport steps | Baseline reads | Candidate reads | Layout wakes | Geometry writes |
| --- | ---: | ---: | ---: | ---: |
| Stable geometry | 400 | 80 | 40 | 0 |
| Changing geometry | 480 | 160 | 40 | 120 |

Five matched 800-step changing-geometry repeats in the Forever model measured
Lua 5.1 medians of 13 → 10 ms and 1,318,272 → 1,139,072 bytes of heap growth
with collection paused. Lua 5.4 measured 11 → 8 ms and 1,177,616 → 1,055,952
bytes. The dedicated regression rejects the previous unused-read budget.
Retail, Forever, Classic, Era, and Anniversary passed on both Lua versions.
The installed World Map lifecycle fixture passed 22,773 checks per engine.
Native map performance, combat, and rendering remain pending.

The authored baseline SHA-256 is
`bf9c1ed49d8c073fbbeafb6ab7d4c5c8a9825c14a12e22c2fe03ac2dfa2d3416`.
The measured candidate SHA-256 is
`2bf7672acd7905f6cc06625087f42ef679b5cc06f34661b89a1a11029bd8939c`.
The working copy's CRLF bytes are
`07df35c4fc2d1222d3d144776932eb185aba5ca2baabe011359f0f31e5099b1d`,
with the same source after newline normalization. The source and history
checkpoint `Flux-performance-matched-viewport-2026-12-05-h8kx_bto` verified both
repositories and metadata for 47 settings paths. Raw results are in
`FluxUI-world-map-resize-20261205/world-map-resize-results.csv`.

## Resize timing and Mail Storage placement

### Forever timed comparison

The updated optional probe was staged with its previous exact bytes backed up.
A guarded background reload flushed the prior probe data, and the next
recording confirmed that both the probe and the FluxBorder timing lease were
active. The control `jadepulse` and resize `goldpulse` were each requested for
13 seconds with both Flux addons loaded.

| In-game measurement | Fixed size | Background resize |
| --- | ---: | ---: |
| Frames recorded | 1,689 | 1,291 |
| Longest frame | 96.000001 ms | 1,255.000114 ms |
| Display and scale events | 0 and 0 | 2 and 2 |
| FluxBorder passes and solves | 0 and 0 | 20 and 11 |
| Measured FluxBorder groups | 0 | 20 |
| Total measured FluxBorder wall time | 0 ms | 2,870.114700 ms |
| Longest single FluxBorder group | 0 ms | 359.681300 ms |
| Measured FluxBorder groups in the longest probe interval | 0 | 6 |
| Measured border wall time in that interval | 0 ms | 1,067.326300 ms |
| FluxUI Lua bytes | 107,733,187 → 109,209,363 | 114,199,819 → 350,928,256 |
| FluxLogistics Lua bytes | 8,664,933 → 8,665,381 | 8,665,381 → 8,648,814 |

Both runs reported complete pass coverage. The resize's longest reported gap
ended 5.052 seconds into the probe. Its preceding and final display and scale
callbacks were observed at 3.797 seconds. Six completed FluxBorder groups
occupied about 85% of the 1.255-second interval between the probe updates.
That is inclusive synchronous wall time, which can include waits and work
the callbacks invoke. The measurement establishes that FluxBorder was a
major contributor in this resize. It leaves the breakdown by solver phase
and the comparison with the addons disabled open.

| Whole-process measure over the interior probe samples | Fixed size | Background resize |
| --- | ---: | ---: |
| Host sample count | 12 | 12 |
| Process observation time | 11.0009162 s | 11.0017724 s |
| Process CPU time | 22.859375 s | 21.109375 s |
| Private bytes at start | 7,875,792,896 | 7,903,625,216 |
| Private bytes at finish | 7,879,921,664 | 8,057,929,728 |
| Peak observed private bytes | 7,879,999,488 | 8,321,343,488 |
| Working set bytes at start | 2,359,787,520 | 2,380,390,400 |
| Working set bytes at finish | 2,364,014,592 | 2,533,310,464 |
| Peak observed working set bytes | 2,364,014,592 | 2,535,477,248 |

The control stayed at 1,890 × 993. The resize reached 1,872 × 984 and
returned to the original 1,890 × 993 client area and 1,906 × 1,032 outer box
at its original position. Windows completed the shrink request in
23.7066 ms and the restore request in 499.0843 ms. Forever stayed in the
background throughout all 42 host samples. All four original AddOns.txt
files matched their starting bytes. This is one short matched pair.

Raw process data, timing acknowledgements, the verified window receipt,
and the exact in-game readback are under
`Flux-native-matrix-2026-12-05-dkv270oh/border-resize-cost/forever-timed-resize-pair.json`.

### FluxBorder timing

The previous native resize produced a 1,190 ms frame and 20 border passes.
The earlier counter-only capture could not measure the duration of those
passes. The standalone probe's optional `resizecost` capture now times
FluxBorder's admitted flush calls and records the last and next resize-event
callbacks around the first longest frame. An example command is
`/fluxab viewport 13 viewport-01 resizecost`. The usual `resize` command
gains event timing around the longest frame and leaves the border clock off.

FluxBorder installs the timing wrapper only while the standalone probe has
armed it and restores the original method at completion. Existing in-game
spike-watch phases have their own scope. The timed groups count nested passes
once for elapsed wall time and count each logical pass for coverage. A
capture reports complete coverage only when the number of timed passes
agrees with FluxBorder's counter delta and the measured groups are valid.
The probe marks clock failures, lost ownership, or a pass-count mismatch as
incomplete. Cancellation restores the owner and discards the capture.

The probe uses the same cached client clock for event and frame observations,
and it preserves callback order when two observations have the same timestamp.
Work completed between probe updates can fall on either side of the engine's
frame boundary. The timing measures synchronous wall time, which can include
waiting or work called by the renderer. The diagnostic therefore records
overlap and wall time. Individual CPU samples and the comparison with the
addons disabled still require matched native runs.

The standalone probe and renderer passed both Lua versions. The renderer
fixture runs 122 checks, including invalid or reversing clocks, nesting,
timeout, ownership replacement, error rollback, and simultaneous legacy
profiling. The analyzer accepts historical captures and rejected 30 malformed
timing cases in addition to its 16 regression tests. The archived resize stays counter-only. The timed native pair below used the
updated probe.

Renderer SHA-256 `942e10fd4241b7f1b138603a893483798262103419914a961b59b462d349d77f` → `19532e49ffb71cb83aee6113d4f5591b98d7972e5b8c2e5b72f6bc4cadc141b3`.
Probe SHA-256 `2a028aea91e54d04604c837237937d4031d4ad2d4a286c3f8c41d7c16e2c93d3` →
`4f2c852173bde5685c1744cc531b7272e66917259cf65a0a0c4bb1aa44280e73`.
Analyzer SHA-256 `820cbc8a44e3a91ef4257f725d5d4a2d0e971eb53359d2c1413e808c31aecba5`.
Desktop attribution and probe replay results are in
`Flux-native-matrix-2026-12-05-dkv270oh/border-resize-cost/focused-lua-results.json`
and `FluxUI-resize-peak-telemetry-20261205/candidate-results.json`.

### FluxLogistics Mail Storage

The panel, send toolbar, and recipient palette reuse matching live anchors.
A 180-pair display and scale replay with all three visible reduced anchor
writes from 2,160 to zero for stable placement and from 2,160 to 360 with
alternating mailbox sides. All 360 view loads and the visible rows, recipients,
and final placement matched. Extra or unreadable points still get repaired.
The letter view keeps its original hide and return behavior. The closed
mailbox made zero writes in either version.

Forever desktop heap growth with collection paused fell from 362.81 to
33.75 KiB on Lua 5.1 and from 316.41 to 29.53 KiB on Lua 5.4 for stable
placement. The changing-side runs measured 362.81 → 88.59 KiB and
316.41 → 77.34 KiB respectively. Median elapsed time stayed at 2 ms.
Retail stable and Classic alternating controls matched. Native resize CPU,
game frame time, and visual acceptance remain pending.

Installed MailStorageUI.lua SHA-256 `dee414a20c8706806686b7842bf6bb3053421600ca2ea214f94a7a619afd3b92`.
Raw tests and measurements are in
`FluxLogistics-mailbox-anchor-resize-2026-12-05-zbia45mr/replay-results.json`.

The source and history checkpoint `Flux-performance-resize-timing-2026-12-05-0n05j_en` verified both repositories
and metadata for 47 settings paths before editing. The Mail Storage source
before the change was `9098dac80892b0564707e5b87b36fe62bafcefc17e59b67b0ea8427b45df8b82`.

## FluxBorder resize field reuse and anchor repairs

### Full regional border rebuilds

A full reflow from a display or scale event used to release every regional
field, restore original source opacity, and then suppress and wrap the
sources again. A newly planned regional layout can now reuse fields from
the previous regional layout. A field in an absent tile retires. The
first regional layout and a return from legacy rendering still take the
full cleanup path. Live geometry, source artwork availability, and fallback
planning still go through their existing checks and full solve.

Five alternating pairs per engine ran 19 changing full rebuilds over 60
outlines. Both arms performed 19 solves and 10,298 rectangle reads. Predicted
layout and actual modeled field output matched. Modeled native setter calls
fell from 17,499 to 399 and material calls from 64,562 to 59,983.

| Desktop median | Lua 5.1 baseline → candidate | Lua 5.4 baseline → candidate |
| --- | ---: | ---: |
| Elapsed time | 463 → 404 ms | 385 → 342 ms |
| Process CPU time | 593.750 → 531.250 ms | 484.375 → 421.875 ms |
| Commit wall time | 110 → 86 ms | 91 → 66 ms |
| Heap growth with collection paused | 65,135,202 → 61,907,282 B | 49,094,547 → 46,230,555 B |
| Retained Lua heap | 9,252,892 → 9,280,347 B | 7,800,984 → 7,823,030 B |

Elapsed and CPU ranges overlapped. An unchanged-layout control kept zero
solves and writes. The focused renderer fixture verified field geometry
and paint, parent and layer changes, absent tiles, masked and unreadable
materials, retry, and exact error propagation after transactional rollback.
Both Lua engines passed the renderer, observer-ownership, fallback,
draw-reuse, optional-timer, and side-border fixtures. The fallback-cache
test places its instrumented exports in a nested function so both archived
and current production sources fit the Lua compiler's main-chunk local
limit.

The measured patch is `bf09a85ab91eb2e420a6ca393042830a5d89c4a9df1985263cfdc08e161f3076`.
The installed SHA-256 `7f5febbf40979174be488a5b525920db8be4569b864252607fd221c9f95f1d07` adds the diagnostic version used to
verify the native candidate. The archived renderer SHA-256 is
`19532e49ffb71cb83aee6113d4f5591b98d7972e5b8c2e5b72f6bc4cadc141b3`. Raw desktop measurements are in
`FluxUI-border-full-rebuild-reuse-20261205/samples.csv`. A separate geometry-stamp experiment remains in scratch
after mixed moving-viewport results and higher steady-layout retained heap.

### Before and after in Forever

The candidate `oakpull` repeated the archived `goldpulse` background resize
on Forever 1.60.1.71309 with both Flux addons loaded. The renderer reported
`block-border-locality-v2`. Both runs reported 1,890 × 993 at the start and
finish, the same foreground and background FPS settings, script profiling
preference, and native profiler availability. Both shrank to 1,872 × 984
and restored their exact original outer and client dimensions at the
original position. All four original addon-enable files matched their
backups.

| Native measurement | Previous renderer | Reused fields |
| --- | ---: | ---: |
| Fixed-size control max frame | 96.000001 ms | 98.000005 ms |
| Resize max frame | 1,255.000114 ms | 1,143.000007 ms |
| Timed passes and solves | 20 and 11 | 20 and 11 |
| Display and scale events | 2 and 2 | 2 and 2 |
| Total border wall time | 2,870.114700 ms | 2,357.825900 ms |
| Slowest border group | 359.681300 ms | 305.987600 ms |
| Border wall time in the longest interval | 1,067.326300 ms | 988.608100 ms |
| FluxUI Lua bytes | 114,199,819 → 350,928,256 | 97,086,614 → 250,346,647 |
| FluxLogistics Lua bytes | 8,665,381 → 8,648,814 | 8,662,975 → 8,650,040 |

Both resize runs fully accounted for all 20 passes and timed six border
groups inside their longest probe interval. The candidate recorded about
18% less total synchronous border wall time and a roughly 9% shorter
longest frame. The candidate still recorded a 1.143-second gap. The
in-game memory values are snapshots. These are single runs per renderer,
separated by test time and a reload. Repeated resize sweeps, phase timings,
and disabled-addon comparisons are still needed.

| Process samples during the two resize runs | Previous renderer | Reused fields |
| --- | ---: | ---: |
| Interior samples | 12 | 11 |
| Host sample interval | 11.0017724 s | 10.0003388 s |
| Whole-process CPU time | 21.109375 s | 19.250000 s |
| Whole-process logical cores averaged over the samples | 1.918725 | 1.924935 |
| Private bytes at start | 7,903,625,216 | 8,059,568,128 |
| Private bytes at finish | 8,057,929,728 | 8,109,416,448 |
| Peak observed private bytes | 8,321,343,488 | 8,408,375,296 |
| Working set bytes at start | 2,380,390,400 | 2,370,895,872 |
| Working set bytes at finish | 2,533,310,464 | 2,604,965,888 |
| Peak observed working set bytes | 2,535,477,248 | 2,620,194,816 |

The verified resize and fixed-size control are in `FluxUI-border-full-rebuild-reuse-20261205/forever-retained-border-resize.json`. The
window stayed visible and in the background. The process CPU samples
show similar whole-process CPU rates over different spans.

### Embedded Minimap and Baganator mail button

The embedded Minimap and its info bar now reuse verified matching anchor
points. Across 48 paired display and scale events, anchor writes fell
from 384 to zero with the same geometry and 192 commit requests. Across
48 internal Flux Window size changes, 192 anchor writes fell to zero.
Both cases kept the original size writes and deferred real anchor
repair in combat. Timing ranges overlapped in five desktop pairs per
engine, and paused allocations fell. The focused map regression rejects
the exact baseline. Native timing for this isolated change remains open.

The optional Baganator backpack mail button keeps its live mailbox
availability check. Across 240 modeled size callbacks, stable geometry
writes fell from 960 to zero. Alternating outside-edge placement fell
from 960 to 480, preserving necessary reanchors and all 240 mailbox reads.
The new regression rejects the exact baseline on both Lua versions.
The four focused Baganator and Mail Storage suites also passed both
engines. Native Baganator performance remains pending.

The exact Minimap SHA-256 changed from `7295abe469e43d0b2d69a9a826292bf820cf7a4b93fed81764a50b84dae01a03` to
`46299bda056c5b6ba44f95ddab312d4a999a8d9c9dff8d435f446cb0b3338f6e`. Baganator changed from `8977dd7c1ca5bc18662c828d37a95b26d064d66cee4b5ec5cc1f0ba8a1f88b79`
to `c95ae7dc1a9bde18cb871f6dc27d3f33fa029abefd6226802bc3acafa6d46128`. Raw samples are in `Flux-embedded-minimap-anchor-reuse-2026-12-05/matched-desktop-results.csv` and
`FluxLogistics-baganator-header-resize-2026-12-05-4jwa599r/replay-results.json`. Source and history checkpoint `Flux-performance-border-resize-solvers-2026-12-05-teeecoxr` verified
both repositories and 47 settings metadata entries before editing.

## Coalesced FluxBorder window resize rebuilds

### Native resize before and after

One matched pair on Forever 1.60.1.71309 used the same visible background window and both Flux addons. Each 13-second probe covered two display-size and two UI-scale notifications. The client area moved from 1,890 × 993 to 1,872 × 984 and back. The original 1,906 × 1,032 outer window at (7, 0) was restored. All 21 Windows samples per run saw WoW in the background. The active renderer reports were `block-border-locality-v2` and `block-border-locality-v3`. Both runs recorded `maxFPS=120`, `maxFPSBk=30`, `scriptProfile=0`, and native addon profiler availability. All four original character enablement-file hashes matched after the candidate run.

| Probe metric | Before | Coalesced |
| --- | ---: | ---: |
| Longest frame gap, ms | 1,175.999999 | 470.000029 |
| Timed border passes | 20 | 5 |
| Full border solves | 11 | 2 |
| Total border wall time, ms | 2,533.295500 | 816.045300 |
| Largest single timed border group, ms | 316.537800 | 456.683500 |
| Preflight, ms | 24.286700 | 13.479600 |
| Alignment, ms | 1.601200 | 0.567800 |
| Geometry, ms | 258.452900 | 69.566600 |
| Solve, ms | 374.499900 | 126.143600 |
| Plan, ms | 1,213.283500 | 445.005600 |
| Commit, ms | 660.929900 | 161.182000 |
| Other, ms | 0.241400 | 0.100100 |

Before the change, the probe recorded 1,039.400900 ms of border work around its longest update gap. Planning took 532.721300 ms and paint commit took 275.583700 ms in those groups. The coalesced version still recorded one 456.683500 ms border group. The optional `resizephases` probe reported complete coverage for all 20 and 5 admitted groups. Its phase durations are inclusive wall time. The update interval is a frame-gap proxy with approximate boundary alignment.

| Process and addon memory measurements | Before | Coalesced |
| --- | ---: | ---: |
| Process CPU seconds over sampled wall seconds | 18.640625 over 9.999806 | 23.734375 over 11.0003722 |
| Process CPU, average logical cores | 1.864099 | 2.157597 |
| Process private bytes, first / last / peak | 7,838,216,192 / 8,107,020,288 / 8,365,195,264 | 7,843,807,232 / 7,852,662,784 / 8,119,074,816 |
| Process working-set bytes, first / last / peak | 2,350,182,400 / 2,607,493,120 / 2,609,434,624 | 2,544,566,272 / 2,551,640,064 / 2,564,857,856 |
| `_FluxUI` Lua bytes, probe start / finish | 95,571,835 / 241,580,086 | 155,412,103 / 179,197,241 |
| `FluxLogistics` Lua bytes, probe start / finish | 8,663,859 / 8,650,476 | 10,094,453 / 8,663,233 |

Process CPU increased in the single candidate interval. Process counters come from the interior of each native capture. Lua allocation snapshots depend on scene state and garbage collection. Addon-exclusive CPU, repeated long drags, native appearance during and after a drag, and matched fixed-size and disabled-addon tests for this revision remain open.

### Border rebuild scheduling and regression coverage

A real physical window-size change extends FluxUI's existing 0.5-second scale-settlement deadline. FluxBorder holds its existing structural wake until that deadline plus the existing 50 ms layout interval. Display notifications and explicit geometry commits accumulate into one final layout while the current art stays attached. Ordinary settled commits and explicitly forced style changes retain their immediate route.

The desktop replay used two bursts of six size steps each, with two explicit layout calls per step and one final scale layout per burst. Full solves fell from 26 to 2 across each of the two border styles and both Lua versions. The final normalized paint mesh hashes matched exactly for each style. The dedicated viewport test also checks ordinary commits and immediate style updates. Both Lua engines passed focused display-scale, Pet root, timing lease, legacy phase cost, and wake ownership tests. The standalone probe and analyzer verified the optional timing mode, including all 17 Python regressions.

The border core SHA-256 was `7f5febbf40979174be488a5b525920db8be4569b864252607fd221c9f95f1d07` before optional phase instrumentation, `69f35416771b79f1613ec342862d3994405570c0084f7b7b7666862f9f2e1637` for the diagnostic-only native baseline, and `0a83ffe0842e31ee12fa5233cac72c9124889c64287874ea325a73ff6bb26941` for the settled renderer. `FluxDefaultSettings.lua` changed from `1ff474ff638817f13f9e7f5e42466cbd226c4983f63bf8bb63829157d6993daf` to `981f799e1b26d15b332ea9b3f71205d3069429b4178b0c985b1eae78963cd5a0`. The opt-in probe SHA-256 is `0fbad5148aff10e14955515b256694c44dd94a1c28e2507e143ea09e5be8d160` and the analyzer SHA-256 is `4a85899ee3df3ce52cbd0f4f993a15c7688439a183ec3231d9154cd168dd2574`.

The external checkpoint `Flux-performance-border-phase-resize-2026-12-05-2n1ma44u` verified both repositories' source and history and metadata for 47 settings paths. Matched native evidence and exact sample provenance are in `Flux-viewport-border-settle-2026-12-05/forever-viewport-settle-comparison.json`. The desktop replay data is in `Flux-viewport-border-settle-2026-12-05/viewport-wake-pairs.json`.

## Shared inputs for full FluxBorder solves

Each full rebuild already has immutable public group and piece geometry. The solver now uses those samples directly, copies its mutable segment records, and accumulates ordered visibility cuts in a temporary map. Fallback planning consumes that map during the same synchronous rebuild. Existing regional and legacy paths use their own piece records for cuts.

Each desktop pair ran 17 changed full passes with 60 outlines and either one or thirteen intentional crossings. Five alternating pairs per engine and scene used the production renderer against the same modeled geometry. Border layout hashes, sampled geometry, native widget setter calls, and source-material reads matched in every pair. Paused-heap growth measures temporary churn with collection paused. The retained-heap snapshots after collection fell by 154,653 to 250,563 bytes.

| Desktop scene | Paused heap growth, bytes, before to after | Solve median, ms, before to after | Elapsed median, ms, before to after | Process CPU median, ms, before to after |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1, one crossing | 55,426,720 to 51,012,840 | 141 to 127 | 394 to 380 | 500 to 484.375 |
| Lua 5.1, thirteen crossings | 74,017,916 to 69,385,348 | 155 to 139 | 486 to 460 | 593.750 to 578.125 |
| Lua 5.4, one crossing | 41,388,833 to 38,507,401 | 94 to 86 | 274 to 271 | 343.750 to 375 |
| Lua 5.4, thirteen crossings | 55,983,641 to 52,947,849 | 112 to 102 | 376 to 374 | 484.375 to 484.375 |

Wall and process CPU ranges overlapped. The sparse Lua 5.4 process CPU median increased. Native timing for the changed renderer and a measured effect on the remaining hitch are pending.

The full-refresh fixture now drains queued native-owner adoption before comparing paint and checks the adopted parent explicitly. The exact v3 baseline reproduced the old first-flush mismatch against itself in 5 of 8 Lua 5.1 trials and 4 of 8 Lua 5.4 trials. After the queued adoption settled, baseline self-comparisons and candidate comparisons each matched 8 of 8 trials in each engine. The cut fixture verifies 36 ordered visibility cuts, live fallback, masked-source recovery, and unchanged geometry inputs. The previous renderer fails its new input-sharing assertion on both engines.

The exact renderer baseline SHA-256 is `0a83ffe0842e31ee12fa5233cac72c9124889c64287874ea325a73ff6bb26941`. The timed candidate is `37300630b25c4f5e49d1551a5e840e94547ef7d90f490bcc171da82677c3aab6`. The installed `block-border-locality-v4` source is `b405978cd9df7a5718fe107dba261e43f9110178e7c815b0fd6b0b45f3b1a0a0` and differs from the timed bytes only in the version string. The fresh external checkpoint `Flux-performance-action-replays-2026-12-05-nlrkqscb` verified both repositories and 47 settings metadata entries. Raw timings, ranges, input identities, and settled reparent checks are in `FluxUI-border-solver-plan-20261205/v3-paired-overlay.csv`, `v3-paired-summary.txt`, `v3-paired-identities.json`, and `v3-adoption-parity-results.json`.

The regional-routing and strip-pose fixtures now treat fallback rectangles as optional. Fallback-opacity instrumentation uses a scoped wrapper so the real source remains below the Lua local-variable limit. Both repairs passed on the pre-change baseline and current renderer. The additional tile-retention experiment reduced paint in sparse scenes but raised planning time and showed mixed total latency across engines. Its evidence is in `Flux-native-matrix-2026-12-05-dkv270oh/border-viewport-v3-retained-crop/README.md`.

The broad Lua 5.4 run parsed 1,322 files and reported 605 passing and 16 failing checks before the final two fixture repairs. All 16 failures were reproduced against the exact pre-change checkpoint. The repaired fallback-opacity and strip-pose fixtures then passed targeted reruns on both engines. Fourteen broader baseline failures remain. Raw output is in `FluxUI-border-solver-plan-20261205/v4-full-desktop-validation.json` and `v4-corpus-failures-on-exact-checkpoint.json`.

## Merchant opening and automatic purchase eligibility

The `MERCHANT_SHOW` timer now limits its purchase-coverage projection to requirements with explicit automatic vendor approval and an eligible configured inventory source. The same saved-settings predicate serves the final checks. Live job, policy, merchant, and receipt checks run through the existing purchase flow. Queue and shopping views still request the complete projection.

Five alternating pairs per engine ran 64 merchant visits with 24 jobs and up to 192 queued lines. The table shows median Lua replay time and the temporary Lua heap growth with collection paused. Each case kept identical merchant slot and index reads.

| Forever desktop model | Coverage projections, before to after | Callback time, ms, before to after | Temporary Lua heap growth, KiB, before to after |
| --- | ---: | ---: | ---: |
| Lua 5.1, no eligible line | 12,288 to 0 | 40 to 3 | 9,807.500 to 335.500 |
| Lua 5.1, one eligible line | 11,840 to 64 | 41 to 4 | 9,495.000 to 408.000 |
| Lua 5.4, no eligible line | 12,288 to 0 | 30 to 3 | 6,507.188 to 299.125 |
| Lua 5.4, one eligible line | 11,840 to 64 | 29 to 3 | 6,311.188 to 352.188 |

The 64-visit positive controls kept all 64 merchant-index checks. A fully receipt-covered control kept its 32 initial admissions. A six-job positive control and positive Retail and Classic controls showed the same direction. Two Lua versions passed the exact installed Logistics, queue, procurement, vendor procurement, and target-load suites. Existing mocked purchase and once-only receipt flows passed. The new regression checks missing or disabled inventory sources, blocked requirements, and eligibility updated in place. The exact baseline fails the regression at the expected coverage counter. Live client timings and addon CPU attribution are pending.

`FluxCraft/Queue.lua` went from `0d18d6891845349cac8849420d137f8a82936da4220ff893edbe6cc3c1ee7e71` to `32f0d976da7564148424717aeebe2f67766187e709e2f56e0d80b388295711d2`. `FluxCraft/Logistics.lua` went from `c0d9fa2bf65543f1e9b1303bb5b22f5ef09b0bdce05f20a7b51348194f91e799` to `7dc9c2b33cbc30ec3c64c1ded1b8da9ca4a90eb32bd36cb0f4c3494eee502ae5`. Checkpoint `Flux-performance-action-replays-2026-12-05-nlrkqscb` verified both repositories and 47 setting-path metadata entries. The raw 44 pairs, hashes, and regression results are in `FluxLogistics-merchant-admission-2026-12-05-20cc50f8/replay-raw.csv`, `hashes.json`, `terminal-results.json`, and `installed-regressions.json`.

## Observed resize sequences in process captures

The optional `--window-check resize` validates the observed client-area sequence alongside existing process identity, focus and interior clock checks. It collapses consecutive samples at the same size, requires at least one size change and restoration inside the probe window, and checks the same ordered changes across addon load states. The retained sequence is available in each JSON run result.

Reanalysis of the two historical Forever 1.60.1.71309 resize CSVs found the ordered sequence 1,890 × 993 → 1,872 × 984 → 1,890 × 993 in both runs. The computed process CPU seconds and sampled private-byte endpoints matched the prior receipts. The archived no-event fixed-size control qualified as a fixed capture and was rejected by the resize check. All 19 analyzer regressions passed, including changes outside the probe interval, unrestored sizes, and runs that sampled the same sizes in different orders.

This scope verifies the sampled client area. Exact outer bounds, motion between host samples and in-game event timing come from the corresponding nudge and probe receipts. Current native v4 adoption and the new three-state resize matrix remain pending. The analyzer SHA-256 is `aa66607dccf9ba2287f715fe62c88b5a71d6c74e8004bc5024b9707f7a66102a`. Raw checks are in `Flux-resize-sequence-2026-12-05/archived-windows-validation.json`.

## Ordered listing publication after auction sales

The built-in owned-auction provider checks numeric listing order while gathering the rows that survive a sale. It sorts legacy or sparse enumeration when it sees an inversion. The outgoing publication array holds the numeric keys until they have been replaced by the corresponding rows. Comparison to the previous publication stops after a difference is known. Listing counts, generation changes and subscriber notifications keep their existing sequence.

Five alternating pairs per engine and workload covered modern exact-ID sales, legacy item-name sales, forced sparse and out-of-order saves, and a 48-listing control. In the 360-sale modern arm, five visits started with 768 listings each. The 360 redundant sorts and 263,340 queued sort keys dropped to zero in each engine. Across 480 sales from sparse saves, the code kept the initial sort in each of 15 fresh batches.

| Desktop sale replay | Median callback replay time, ms, before to after | Child process CPU median, ms, before to after | Paused heap growth, bytes, before to after |
| --- | ---: | ---: | ---: |
| Lua 5.1 modern dense | 226 to 169 | 250 to 203.125 | 18,132,040 to 12,210,760 |
| Lua 5.4 modern dense | 196 to 130 | 203.125 to 156.250 | 18,016,608 to 12,098,208 |
| Lua 5.1 legacy dense | 112 to 88 | 140.625 to 109.375 | 9,357,936 to 6,385,776 |
| Lua 5.4 legacy dense | 99 to 80 | 125 to 93.750 | 9,208,592 to 6,239,312 |

Every pair matched survivor order, counts, publication behavior and heap retained after collection. The 48-listing Lua 5.4 control had a higher whole-process CPU median amid overlapping ranges. Both Lua engines passed 6,484 publication checks, 628 query ownership checks and 210 provider handoff checks on the installed source. The added regression rejects the baseline's redundant sorts. Native callbacks and CPU remain to be measured.

`Inventory/Builtin/Auctions.lua` changed from `0409c5b199694caa3955f12a5792b7aa0842e0767af899a0b56c33632332edc0` to `226d298f2f5a320052e60e93794f54a041efe957841786a6e451adfdf5eba981`. External checkpoint `Flux-performance-action-replays-2026-12-05-91kwqsh3` verified both repositories and metadata for 47 settings paths. The 40 pairs, workload hashes and installed regression results are in `FluxUI-builtin-auction-sale-order-20261205`, including `paired.csv`, `paired-summary.txt`, `measure-identities.json` and `installed-regressions.json`.

## Selected character Stock paging

FluxLogistics' character Stock grid now selects holdings for the relevant character before validating observed mail. Single-location views use the total directly, and All Stock only builds a location breakdown when it finds eligible rows. Both the browse and request views use the same selected holdings and receipt, expiration, and binding checks.

Five paired runs per Lua version replayed 48 scroll events with 180 populated items. The non-active character's All Stock view made 1,728 mail checks instead of 19,008 and kept all 19,008 binding checks. It preserved the same rows and tooltips, including mail that expired while the snapshot remained open. The active-character and sparse controls also matched visible output. The sparse time ranges overlapped.

Additional five-pair runs per engine measured the Windows child CPU counters across 240 scroll events. These timings include the fixture and its initialization. Paused Lua heap growth measures temporary churn.

| Desktop view | Median replay time, ms, before to after | Child process CPU median, ms, before to after | Paused heap growth, KiB, before to after |
| --- | ---: | ---: | ---: |
| Lua 5.1 All Stock | 297 to 216 | 312.500 to 265.625 | 42,109.226 to 41,869.226 |
| Lua 5.4 All Stock | 218 to 174 | 250 to 218.750 | 29,375.772 to 29,165.772 |
| Lua 5.1 Bank | 146 to 144 | 187.500 to 187.500 | 39,952.629 to 35,715.129 |
| Lua 5.4 Bank | 124 to 119 | 171.875 to 156.250 | 27,484.254 to 24,199.254 |

Five installed integration suites passed on both Lua versions, including inventory, Baganator, follow-up, and target loading. The regression verifies the selected character, actor switching, mail expiry, visible quantities, and the request target. Its foreign-mail count assertion fails with the exact previous renderer. Native workbench timing remains pending.

`FluxCraft/NetworkUI.lua` changed from `7d1f6f31d735817c49167c25c14d41ffb937490ff1d1a75c18e671596288e6ef` to `13f096c02cd4b468ea1305d67b066bdd0eff75a185a420b7bf41da01ebf06c43`. Raw evidence in `FluxLogistics-character-stock-2026-12-05-68123287` includes the 48-event and 240-event samples (`replay-raw.csv` and `process-cpu-pairs-240.csv`), the source identities, and the installed regressions. The exact baseline was verified against `Flux-performance-action-replays-2026-12-05-91kwqsh3`.

## Contained polygon clipping in FluxBorder

After protecting authored caps, a source polygon can already fit strictly inside one of the source's two endpoint regions or its body. The compiler now emits that field using its existing vertices and coordinate bounds. Polygons touching or spanning a sampling boundary continue through the existing clipping operations in the original order.

The tracked four-solve replay moved thirteen crossings among 60 outlines. Both Lua versions recorded 10,006 → 5,014 `ClipField` calls and 41,075 → 19,443 visits to clipping input vertices. All output meshes, paint mutations, source reads, and solver work matched. Three profiled pairs per engine ran 12 changing full solves. Five unprofiled pairs per engine exercised the same dense scenario for heap and whole-run timing.

| Dense desktop replay | Branch phase median, ms, before to after | Plan median, ms, before to after | Unprofiled elapsed median, ms, before to after | Paused heap growth, bytes, before to after |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | 79 to 64 | 144 to 132 | 446 to 422 | 65,606,198 to 63,229,152 |
| Lua 5.4 | 72 to 57 | 133 to 108 | 362 to 349 | 52,172,804 to 50,251,486 |

Unprofiled elapsed ranges overlapped. Dense whole-process CPU fell on Lua 5.1 and the Lua 5.4 median matched. Sparse whole-run medians increased in both Lua engines with overlapping ranges. The activated-shadow whole-run ranges also overlapped. The final client timing effect remains open.

The focused boundary replay verified 34 matching serialized meshes and 176 assertions per engine, including both axes, exact endpoints, offsets of 2^-20, and touching and intersecting protected caps. The current source passed 20 installed border tests across both Lua versions, including caps, aura crest, fallback opacity, branch cache, region routing and viewport settlement. A read-only native window check verified the Forever process. The chat guard could not validate the current layout, so the turn produced desktop evidence for the new renderer and archived validation for the resize analyzer.

The exact baseline was `b405978cd9df7a5718fe107dba261e43f9110178e7c815b0fd6b0b45f3b1a0a0` under checkpoint `Flux-performance-action-replays-2026-12-05-91kwqsh3`. The timed candidate was `c52bd3dd2536e0b8e3d597891e92f9db9a8df41b168a694bfa5726467224bfb2`. The installed v5 SHA-256 `1499bc3000a5df063d8b00c57d639430bac5a836a37a1be05484c69e05643188` matches the timed change with a different version string and indentation in the guarded body. The same bytes were verified at the Forever install path. Raw phase and allocation samples, source hashes and installed suite results are at `Flux-native-matrix-2026-12-05-dkv270oh/border-v4-planning-cost/`, including `branch-samples.csv`, `branch-summary.txt`, `branch-boundaries.json` and `installed-v5-regressions.json`.

## Repeated Forever resize on v3

The active Forever 1.60.1.71309 client still reported `block-border-locality-v3` with both Flux addons loaded. The acknowledged 16-second background resize captured 2,178 frames and the same two display-size and two UI-scale events. The controller observed 1,890 × 993 → 1,872 × 984 → 1,890 × 993 and restored the exact outer window to (7, 0), 1,906 × 1,032. The recorded longest frame gap was 337.000012 ms, with 5 timed border groups, 2 solves, and 620.183900 ms of total inclusive border wall time. Planning contributed 329.378900 ms, commit 143.303300 ms and solving 84.202300 ms. The largest timed border group was 328.331900 ms. This is a new v3 observation in the current scene.

| Native or Windows process measure | Observed value |
| --- | ---: |
| `_FluxUI` Lua bytes, start / finish | 98,710,792 / 191,602,128 |
| `FluxLogistics` Lua bytes, start / finish | 8,652,651 / 8,652,651 |
| `_FluxUI` median sampled profiler recent average | 0.059175 ms |
| `_FluxUI` profiler count above 50 ms, change | 2 |
| Process CPU seconds over sampled wall seconds | 31.3125 over 13.996965 |
| Working-set bytes, first / last / peak interior | 5,168,955,392 / 5,180,108,800 / 5,180,108,800 |
| Private bytes, first / last / peak interior | 8,202,829,824 / 8,022,487,040 / 8,277,381,120 |

Windows recorded the same physical sequence across all 25 host samples. The first guaranteed interior sample arrived after the smaller size took effect. The original controller receipts prove the actual change and restoration, while the strict `resize` process mode rejects the missing initial extent inside its conservative interval. This observation uses the focus-stable process interval. The guarded sampler now gives its 1 Hz observer three seconds after command submission before changing the window. An offline check against the original timestamps verified the added margin would have included the missed sample.

The authorized background reload flushed the v3 sample. The live v5 readback was interrupted as Forever changed focus, so native v5 timing and the three addon load states remain pending. The four original addon enablement-file hashes matched after the reload. Exact data and window receipts are in `Flux-forever-v5-native-2026-12-06`, including `maplebrim-stats.json`, `maplebrim-window.json`, `maplebrim-host.csv`, `sample-margin-check.json`, and `installed-source-proof.json`.

## Quest nameplate lookup and visibility polls

Quest badge refresh only sorts when more than one objective needs ordering. Native duplicate tracking and the objective cache are allocated when first used. The existing recovery poll can inspect every visible plate without allocating a cache for settled visibility. Questie and native calls retained their original cadence and guarded input handling.

| Desktop workload | Work removed | Lua 5.1 paused heap growth, bytes, before to after | Lua 5.4 paused heap growth, bytes, before to after |
| --- | ---: | ---: | ---: |
| Native with no matching objective | 20,160 sorts | 7,805,197 to 2,557,837 | 6,467,213 to 1,991,693 |
| Questie with no matching objective | 7,440 sorts | 2,583,002 to 1,317,722 | 2,155,738 to 1,070,938 |
| Native with two current progress rows | Zero sorts removed | 5,320,498 to 4,867,378 | 3,839,314 to 3,450,898 |
| 2,400 steady polls | Unused pass caches | 153,600 to 0 | 134,656 to 256 |

The 40 exact paired replays retained all 20,160 native tooltip calls in the no-result control, all 26,880 Questie imports in that control, and all 134,400 native visibility reads per steady case. Visible progress retained all 2,688 real sorts, 744 native objective reads, and matching glyph placement and write order. Process CPU was mixed. The native no-result medians fell from 265.625 to 250 ms and from 250 to 218.750 ms. Questie no-result medians rose by 15.625 ms on both engines with overlapping ranges. Current scope establishes work and allocation reduction. Native frame-time effect remains pending.

Both engines passed the updated 1,273-check objective suite and 1,528 shared refresh checks covering the five client models, including adoption, live/suppressed objectives, and visible order. The exact baseline fails the single-objective sort guard. `NamePlates/Core.lua` changed from `f1cac0cda503706caaf92afd298201eb4a1eaf1dd6c95eab963774fcccf08951` to `60e3a865ebf0202d31d6eb803e07290c123f2867e4776a44f2abcc03c6fcedcc`. Source identities, paired samples and installed tests are in `FluxUI-nameplate-quest-planning-20261206`.

## Single-option profession reagent slots

The FluxLogistics catalog appends a slot with one valid item directly to each private reagent choice. Slots with alternatives still expand and sort their option combinations. Quantity, order, deduplication, required/optional rules and catalog revision behavior matched in the planner and desktop fixtures.

Five alternating pairs per engine ran nine cold catalog builds with 240 recipes and five slots. One refresh stopped sorting 1,200 single-item option lists. Both arms still made 2,160 recipe info calls and 2,160 schematic calls per nine-build sample.

| Desktop cold catalog replay | Median replay time, ms, before to after | Paused heap growth, KiB, before to after |
| --- | ---: | ---: |
| Forever, Lua 5.1 | 48 to 40 | 17,055.734 to 14,068.859 |
| Forever, Lua 5.4 | 36 to 31 | 12,474.844 to 9,909.844 |
| Retail, Lua 5.1 | 57 to 44 | 17,055.734 to 14,068.859 |
| Retail, Lua 5.4 | 37 to 30 | 12,474.844 to 9,909.844 |

Warm refreshes showed lower allocation and mixed timing. Branch-only, mixed, and sparse tests preserved exact recipe output and had overlapping timing ranges. Seven installed suites passed on both Lua versions, including native-shaped recipe fixtures, output recovery and target manifests. The new two-branch sort-count assertion rejects the baseline. Native startup and profession-window timings remain pending.

`FluxCraft/Catalog.lua` changed from `deb2560e27dcf7f083e0a7339373c2b45c7a2738d9b0442783680537c1c90b4a` to `d1abc16d72c49b33588c9dc32ebb08fcf4345393c79671cfa777b5fd2efe9361`. Evidence is in `FluxLogistics-catalog-slots-2026-12-06-c0112a1b`, including paired samples, hashes, and installed regressions. The external checkpoint `Flux-performance-action-replays-2026-12-05-ol438wa8` verified both repositories and metadata for 47 settings paths. The current NamePlates, catalog and border source hashes matched across all five installed client directories.

## Live Forever v5 resize and fixed-size control

The active Forever 1.60.1.71309 client reported `block-border-locality-v5`, both Flux addons loaded, and the same configured frame-limit values of 120 and 30. Each 16-second observation kept the same process, background window and initial extent. During the resize, the game client and the 1 Hz Windows sampler both covered the transition from 1,890 × 993 to 1,872 × 984 and back. The original 1,906 × 1,032 outer window at (7, 0) was restored. The fixed-size control stayed at the original bounds.

| Native measure | v5 resize | v5 fixed-size |
| --- | ---: | ---: |
| Frames sampled | 1,807 | 2,476 |
| Longest frame gap, ms | 367.000014 | 111.000009 |
| Display / scale notifications | 2 / 2 | 0 / 0 |
| Timed border passes / solves | 5 / 2 | 0 / 0 |
| Total border wall time, ms | 619.246600 | 0 |
| Largest border group, ms | 349.764800 | 0 |
| Planner / commit / solve wall time, ms | 310.319600 / 158.279100 / 72.762500 | 0 / 0 / 0 |
| `_FluxUI` Lua bytes, start / finish | 95,382,669 / 184,409,010 | 204,986,276 / 121,596,434 |
| `FluxLogistics` Lua bytes, start / finish | 8,665,559 / 8,665,559 | 8,670,959 / 8,651,408 |
| `_FluxUI` native profiler count over 50 ms, change | 2 | 0 |
| Process CPU seconds over sampled wall seconds | 33.4375 over 13.9887351 | 35.8125 over 13.9975541 |
| Working-set bytes, first / last / peak interior | 2,679,578,624 / 2,697,129,984 / 2,697,129,984 | 2,794,029,056 / 2,809,712,640 / 2,809,745,408 |
| Private bytes, first / last / peak interior | 7,965,106,176 / 7,976,452,096 / 8,227,700,736 | 8,081,235,968 / 8,093,868,032 / 8,093,917,184 |

Both v5 files passed their respective strict `resize` and `fixed` client-area checks. The fixed-size run produced more frames and used more process CPU over the sampled interval. The remaining resize hitch is visible in the longest frame and timed border group. Lua start/end memory values are allocation snapshots.

The earlier v3 observation recorded 337 ms maximum and 620.183900 ms total border wall time. Captures show different camera scenes between the renderer revisions, and one unrelated enablement entry was modified between the runs. All four saved Flux addon and probe flags still match the original settings receipt. A matched renderer comparison and three addon load states remain pending. The v5 proof, actual window receipts, process samples and readback images are linked by SHA-256 in `Flux-forever-v5-native-2026-12-06/verified-v5-resize-and-control.json`.

The profiler tool now captures `useMaxFPS` and `useMaxFPSBk` at both endpoints alongside the configured numeric limits, using the same cvars as the installed client settings panel. The analyzer compares activation flags in matched runs. Legacy captures without the flags still parse. Both Lua probe fixtures and all 20 analyzer regressions passed. The updated probe tool SHA-256 is `39df153fec06512f0f8cd74a7f0adb7c1a3132f1bb0aa5016a36f42fcbb75dd9` and the analyzer is `bf21cfb6f0eab76b865b4313e90679152c3bbec1c019207881251f23dee2a20a`.

## Tracked counts on the gold bar

FluxUI stages each tracked item's ID, count and slot in one layout array. The formatted label serves both width and text for a changed item. Existing count reads, tooltip target and icon-load behavior remain covered by the focused fixture.

| Desktop replay of 440 changes with 36 tracked items | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Count formats | 31,680 to 15,840 | 31,680 to 15,840 |
| Elapsed median, ms | 129 to 123 | 76 to 64 |
| Child CPU median, ms | 156.250 to 140.625 | 93.750 to 93.750 |
| Paused heap growth, bytes | 22,619,363 to 18,508,003 | 18,532,067 to 15,687,907 |

Thirty alternating pairs exercised changed, single-item and unchanged publications. The 1,400-pulse unchanged control kept the same 50,400 live reads, zero repaints and identical paused heap growth. Lua 5.1 unchanged-process CPU medians differed by one counter increment, with ranges meeting. Both Lua engines passed the focused output and slot fixture and 512 gold-currency checks. The original runtime fails the one-format assertion. Native timing remains pending.

The tracker source changed from `7d4069bcc249fe58b8c9502f5518c30a01d0cbe8ffb210f2e8fb823a662febc2` to `1fb1cfb1ad7e3330e843291412e2d32afe46d826e1f0d4c23268067215f5a379`. Evidence includes `FluxUI-gold-tracking-work-20261206/layout-paired.csv`, the matching source identities, and installed regressions in the same folder.

## Incoming mail projection for one recipient

FluxLogistics now scopes its incoming-mail journal projection to sent orders for the requested recipient before cloning, classifying and sorting those rows. The incoming receipt path still applies mail-state, item, source and physical-inbox checks in the existing order.

Five alternating pairs per engine ran 48 observations in the Forever model, with 240 unrelated open orders and 12 sent receipts for the requested character. In the open-mailbox replay, projected rows dropped from 12,096 to 576 and the same 576 inbox inspections matched in the same order. Incoming quantities matched for the mailbox, closed, sparse, no-result, and alternate-recipient cases. Retail and Classic controls also matched.

| Desktop replay | Lua 5.1 median, ms, before to after | Lua 5.4 median, ms, before to after |
| --- | ---: | ---: |
| Mailbox closed | 39 to 5 | 31 to 4 |
| Mailbox open | 41 to 6 | 33 to 4 |
| No incoming shipments | 36 to 3 | 29 to 2 |

Paused heap growth for the full open and closed cases fell from 9,856.987 to 678.112 KiB on Lua 5.1 and from 6,271.706 to 445.331 KiB on Lua 5.4. Six installed suites passed on both engines, including mailbox fulfillment and remote procurement. The regression verifies detached returned rows, sorted receipt checks, wrong-recipient exclusion and persisted observation after mailbox closure. The old source fails the scoped projection assertion. Native timing remains pending.

`FluxCraft/NetworkOrders.lua` and `FluxCraft/NetworkFollowup.lua` changed from `e57a25952feec19a1c9930a6f87b6e128e4b6f1802bb4445a11900d0a7a5aabe / 3c57de49727f29ff35bec672d04302abbee6cc4b2603c347d74c5c801ce84857` to `c02d949a8c663321228c53bff0e5e579d302b87e2ccf7e42db49d297b108798d / a93a5d988fcc80da4ef27d10108ca9dd19f0c11192f133a03b21c953dc6f2df0` in that order. The exact baseline was verified against `Flux-performance-action-replays-2026-12-05-o_z7zynp`. Raw lean measurements and installed regressions are in `FluxLogistics-incoming-projection-2026-12-06-f6ce204a`.

## Ordinary FluxBorder field grouping

Ordinary branch fields already share one source and interval within their call. The compiler now groups them directly by interval and keeps a sole four-point rectangle's already prepared quad. Authored aura crest pieces retain their shared keys because their triangles can be emitted in separate calls. Each group's lifetime is one compile.

The tracked dense three-pass tape eliminated 936 temporary grouping-key constructions and 234 merge calls while keeping identical projected geometry. Four dense profiled pairs per engine ran 12 changing passes on the exact v5 and candidate sources.

| Dense desktop metric across 12 passes | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Branch plan median, ms | 71 to 60 | 57.5 to 48 |
| Whole plan median, ms | 153 to 130 | 117.5 to 105 |
| Unprofiled elapsed median, ms | 416 to 412.5 | 329.5 to 305.5 |
| Unprofiled child CPU median, ms | 570.312 to 546.875 | 460.938 to 429.688 |
| Unprofiled paused heap growth, bytes | 63,236,064 to 62,065,633 | 50,238,190 to 49,238,214 |

Sparse whole-run medians varied by engine and the Lua 5.4 median increased within overlapping sample ranges. Commit timing also varied. This evidence establishes the measured dense branch-plan improvement. Current native v6 frame timing remains pending.

Complete projected fields matched byte-for-byte across the dense, sparse and fallback tapes on both Lua versions, including the v6-stamped source. Each boundary fixture passed 176 assertions, and 20 installed scoped checks passed. The same v6 bytes were verified across five installations. Exact v5 source `1499bc3000a5df063d8b00c57d639430bac5a836a37a1be05484c69e05643188` was checkpointed in `Flux-performance-action-replays-2026-12-05-o_z7zynp`, timed candidate SHA-256 was `32c31555af1d2500dd4a43c80f493a7acc9c2d725d2e5d45ab4be5bb2e39a22d`, and installed v6 source SHA-256 is `a4ae25b547c4322465c4ced6bb8bdfea0e9339dce1c4e8b61cb7246fec7927bc`. The timed and installed candidates differ only in the version string. Raw evidence in `Flux-native-matrix-2026-12-05-dkv270oh/border-v5-paint-commit/` includes `groups-samples.csv`, `groups-parity-identities.json`, and `installed-v6-regressions.json`.

## Mail recipient projection and visible rows

BlackBook continues reading a fresh recipient roster. The fallback popup clamps the scroll offset before creating labels and selection functions for its eight visible rows. Both picker paths reuse already normalized alt names and build the same route hint directly.

Five alternating desktop pairs per engine ran 300 wheel updates with 121 recipients and 230 dense `Mail/Settings.lua` native-menu opens using a menu-description fixture. The measured batches include roster work. The separate parity fixtures exercise selection, draft reuse and roster changes.

| Dense desktop metric across each batch | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Fallback wheel replay median, ms | 299 to 212 | 236 to 170 |
| Fallback child CPU median, ms | 328.125 to 218.750 | 265.625 to 187.500 |
| Fallback paused heap growth, bytes | 40,042,165 to 23,651,797 | 34,575,925 to 16,297,902 |
| Modeled native menu replay median, ms | 235 to 219 | 195 to 184 |
| Modeled native menu child CPU median, ms | 265.625 to 250.000 | 218.750 to 203.125 |
| Modeled native menu paused heap growth, bytes | 44,405,200 to 42,418,000 | 35,043,040 to 33,274,800 |

Fallback class and atlas reads each fell from 19,200 to 1,129. The same 300 roster reads, 2,400 row writes and final label digest matched. Native menu trees retained all 28,980 descriptions and the same output digest. Typical native menu medians for 380 opens were 172 to 156 ms and 133 to 125 ms. Small fallback timing ranges overlapped and its Lua 5.1 child CPU median rose from 78.125 to 93.750 ms. Native menu retained heap matched on both engines. The modeled viewport and native-menu regressions passed, alongside 106 installed contact assertions per engine. The baseline fails the visible-label assertion. Native action timing remains pending.

`Mail/Contacts.lua` changed from `489e5f88d19c95ff5c3459c116f287e7ee6ccf9335b24096223bc9520c7c8ad6` to `8e2aa9737d6a9f372d9bc44e0ef3d0e586a2779db7f481ecbba56b05410e8fee`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact benchmark identities, `combined-paired.csv`, `combined-paired-summary.txt`, `installed-results.json`, and `installed-integrated-regression.json` are in `FluxUI-mail-contact-viewport-20261206`.

## Exact-reagent preview alternatives

FluxLogistics rejects ordinary alternatives with conflicting numeric item IDs before serializing all their fields. The full reagent signature remains the final match check and handles unusual input tables. Both the direct craft preview and the full plan use the same check, with ingredient quantities, slot details and execution counts preserved.

Five alternating desktop pairs per engine ran 16 previews with 64 alternatives. Timing uses Lua `os.clock` on the desktop fixture. Heap measurements pause collection during each batch to record temporary growth.

| Dense desktop metric across 16 previews | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Direct preview median, ms | 58 to 9 | 44 to 7 |
| Full planning median, ms | 59 to 10 | 43 to 7 |
| Direct paused heap growth, KiB | 3,726.798 to 1,172.349 | 7,255.618 to 995.655 |
| Full planning paused heap growth, KiB | 3,679.940 to 1,125.491 | 7,369.255 to 1,109.292 |

A separate counted direct replay reduced signature primitive formats from 3,224 to 137. Preferred-first medians matched and single-choice or sparse times stayed within measurement resolution. Seven installed suites passed on both engines, including planning, acquisition, execution and target load. The baseline fails the new exact-match work assertion. Native action timing remains pending.

`FluxCraft/Planner.lua` changed from `8ab94d5b607e6978a311531774233556f557a21ad2eb7f9670432dea42343730` to `5b689822ed82999d3cc37989d22e33391c602f12ad3f0bcfa20349b1400b5c47`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. `replay-raw.csv`, `hashes.json` and `installed-regressions.json` are in `FluxLogistics-exact-reagents-2026-12-06-9e6cc8bd`.

## Single-reagent holds in craft readiness

A readiness check asks how many units of one reagent are available. The queue now reads that reagent from open jobs and carried supply holds, using the existing ownership and order exclusions. The bulk inventory caller still receives every reservation. Every check reads current data, so an in-place stock change remains visible immediately.

Five alternating pairs per engine ran 48 `Execution.GetReadyRestockCraft` calls in the Forever model with six selected inputs and 55 other open jobs. The baseline and candidate both read 288 live network holds, offered the same six crafts and changed to the same two-craft limit after a stock reduction.

| Dense desktop metric across 48 checks | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Readiness median, ms | 58 to 8 | 53 to 6 |
| Paused heap growth, KiB | 23,294.336 to 258.086 | 14,024.398 to 202.648 |

The `Queue.AvailableInventory` control kept the same full map, 48 hold reads and exact heap growth. Its CPU medians were 53 to 53 ms and 21 to 22 ms with overlapping ranges. Sparse queues improved from 5 to 2 ms and 4 to 1 ms. The empty control sat at clock resolution. The modeled Classic readiness entry retained matching offers and improved from 37 to 5 ms and 43 to 5 ms. Seven installed suites passed on each Lua engine. The baseline fails the scoped reservation work assertion. Native action timing remains pending.

`FluxCraft/Queue.lua` changed from `32f0d976da7564148424717aeebe2f67766187e709e2f56e0d80b388295711d2` to `fc724fc4446ff43a00e78d9fda9fdd0984ba19267868ae7555c6c0f2d8e21eae`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact source identities and evidence are in `FluxLogistics-scalar-reservation-2026-12-06-149dd536`, including `hashes.json`, `replay-raw.csv`, and `installed-regressions.json`.

## BlackBook mailbox visit by addon load state

Three sequential desktop triads per picker shape and Lua engine replayed 80 recipient selections with both addons disabled, FluxUI alone, and both enabled. The disabled arm models stock draft entry with the same recipient and focus. Loaded arms use the real BlackBook picker owner and modeled widget operations. The combined arm also exercises 240 mailbox events and 160 draft edit callbacks through FluxLogistics Mail Storage. All 36 processes matched 320 semantic inputs, 80 recipient writes, 80 subject-focus outcomes and zero sends. FluxUI roster and row activity matched between its two loaded arms.

Each cell lists disabled / FluxUI / both. Child CPU includes the selected fixture process. Paused growth is temporary Lua allocation with collection stopped. Post-GC occupancy is the remaining Lua heap in that process.

| Engine | Picker shape | Median child CPU, ms | Paused heap growth, bytes | Post-GC occupancy, bytes |
| --- | --- | ---: | ---: | ---: |
| Lua 5.1 | fallback | 0 / 125 / 156.25 | 824 / 14,982,920 / 15,245,170 | 118,833 / 316,856 / 877,063 |
| Lua 5.1 | native-menu | 0 / 78.125 / 78.125 | 824 / 10,197,162 / 10,459,412 | 118,833 / 315,753 / 875,542 |
| Lua 5.4 | fallback | 0 / 156.25 / 140.625 | 6,296 / 10,557,790 / 10,789,152 | 96,634 / 257,839 / 745,371 |
| Lua 5.4 | native-menu | 15.625 / 62.5 / 62.5 | 6,296 / 8,180,618 / 8,411,980 | 96,634 / 257,525 / 744,965 |

In the native-menu model, adding FluxLogistics raised post-GC occupancy by 559,789 bytes on Lua 5.1 and 487,440 bytes on Lua 5.4. The fallback action timing ranges for the loaded arms overlapped on each engine. One Lua 5.4 FluxUI-only sample took 514 ms. The evidence covers the frozen owners in the fixture. The three-state comparison in WoW remains pending.

The BlackBook source SHA-256 is `8e2aa9737d6a9f372d9bc44e0ef3d0e586a2779db7f481ecbba56b05410e8fee`. The exact 13 source inputs and receipts are in `Flux-load-state-desktop-2026-12-05-p02s9lf8/blackbook-recipient`, including `frozen-source-manifest.json`, `identities.json`, and `blackbook-load-states.csv`.

## Equipment-set reconciliation metadata

Gear reconciliation now reuses the native metadata read while resolving an existing link. A newly adopted set, a link whose identity changes during lookup, and a public resolver override each receive the normal fresh metadata read. The data lasts for one owner resolution. The same registration and UI refresh run on each `EQUIPMENT_SETS_CHANGED` event.

Five alternating desktop pairs per engine ran 900 typical and 600 dense event callbacks. Each typical event read set metadata 24 times before and 14 times after. Each dense event read it 78 times before and 44 times after. Snapshots, live icons and renames, sync notifications and UI refresh counts matched.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Typical paused heap growth, KiB | 18,400.941 to 12,213.441 | 12,509.004 to 8,641.816 |
| Dense paused heap growth, KiB | 41,236.338 to 27,211.338 | 28,364.713 to 19,599.088 |
| Typical event batch median, ms | 100 to 97 | 76 to 72 |
| Dense event batch median, ms | 204 to 219 | 169 to 157 |

Heap retained after collection changed by zero in each arm. The dense Lua 5.1 timing ranges overlapped. A separate nine-pair same-process control gave a Lua 5.4 dense median of 75 to 68 ms for 300 events. The Lua 5.1 same-process timing varied from 89 to 8,598 ms before and from 88 to 7,190 ms after. The measured improvement is the reduction in reads and temporary allocation. Native timing remains pending.

Both engines passed 20 installed reconciliation assertions and the existing 470-check equipment completion suite. The baseline fails the single-read work assertion. Runtime SHA-256 changed from `63ebd97206a3d65eb2352558df2f0f2430ab2ac7c4359d85e9253714cd067831` to `80f15e4e79d773e45c6a5bc037bfa46996b152129b17230dafaac21be60860a0`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact identities are in `FluxUI-gear-set-reconcile-20261206/reconcile-identities.json`. Raw data and validation are in `reconcile-paired.csv`, `reconcile-inprocess.csv` and `installed-regressions.json` in the same directory.

## Current desktop validation and fixture triage

The low-priority FluxUI Lua 5.1 corpus phase exercised 623 standalone checks. It recorded 585 passes, 29 test failures and nine timeouts. Its stock compiler examined 1,324 files and reported 11 failures. All 11 were existing files with UTF-8 byte-order markers and exact matches to the dated archive. Every body compiled in a scratch copy after removing just the three leading marker bytes. The bundled source files retain their original bytes.

Two standalone fixtures now pass with the normal invocation. The performance probe fixture explicitly models iteration of its synthetic registry on both Lua versions, including when a modeled access check denies iteration. Both Lua engines passed 382 assertions and rejected all 12 intended mutations. The Restock membership fixture defaults to its installed source path and still accepts a comparison file argument. Both engines passed its 33 checks. These repairs affect the desktop fixtures. The initial Lua 5.4 pass parsed all 1,324 files and recorded 605 passes, 13 failures and five timeouts. All 13 failing paths also appear in the earlier exact-checkpoint failure receipt. The timed-out group conversion fixture passed its separate retry with 53,615 checks and 2,800 combat transitions. Four timed-out checks remain open in that corpus run.

FluxLogistics parsed all 528 files under both compilers. All 93 Lua 5.1 suites passed. Stock Lua 5.4 passed 88 and lacked the WoW-style `unpack` or `setfenv` global in five fixtures. All five passed with an isolated Lua 5.4 fixture prelude. The 528-file FluxLogistics source manifest was reverified after the run.

The `Flux-desktop-corpus-2026-12-06-dko7mt8g` receipt contains the four broad reports, `lua51-focused-triage.json`, `installed-focused-fixtures.json`, `FluxUI-Lua-5.4-focused-corpus-retry.json`, and `FluxLogistics-Lua-5.4-compatibility-reruns.json`. The corpus phase began before the latest EquipmentSets and Queue changes. Their focused installed evidence is recorded in their corresponding review sections.

### Ordinary-action fixture follow-up

Four prior failing fixtures now pass on Lua 5.1 and Lua 5.4. The auction craft-settlement fixture models parent and effective visibility reads for the existing reminder and passes 412 checks across 20 profiles. The companion follow-up fixture verifies the disabled vendor dock, the current provider's exact input validation, and no refresh during its modeled secure click. It passes 301 checks across 15 profiles. The inventory fixture models the store's current-character read and passes 1,732 checks. The minimap fixture includes the current layer and restore helpers and passes its embedding, geometry and combat-deferral controls. The edits affect their desktop fixtures.

The exact installed hashes and all eight runs are in `FluxUI-ordinary-fixture-repairs-2026-12-06-72ky4ssd/installed-fixtures.json`. The broader report above records its original inputs and results.

## Archived native idle and load-state coverage

The three 12-second `dec5-a0`, `dec5-a1`, and `dec5-a2` captures verified both addons loaded in Forever 1.60.1.71309 with project 18, the modern profiler enabled, and legacy `scriptProfile` at `0`. The 1,890 × 993 viewport matched across the saved endpoints. The prior host interior receipt measured 2.424, 2.491 and 2.559 logical cores of average process CPU, with private-byte growth of 20,832,256, 3,416,064 and 2,408,448 bytes. These measurements describe the combined-enabled state.

| Capture | Frames | FluxUI Lua bytes, start to end | FluxLogistics Lua bytes, start to end |
| --- | ---: | ---: | ---: |
| `dec5-a0` | 1,533 | 140,920,916 to 145,222,944 | 11,225,302 to 11,225,302 |
| `dec5-a1` | 1,631 | 146,773,917 to 151,351,100 | 11,225,302 to 11,225,302 |
| `dec5-a2` | 1,278 | 152,855,018 to 90,829,741 | 11,225,302 to 11,220,493 |

The second probe export repeats the same three IDs. The intended alternate December host file has no matching probe export. Both legacy host files have blank run IDs and omit current per-row window telemetry. The current analyzer reports zero distinct disabled captures for `dec5-idle`. The matching FluxUI-only arm is also missing. The later `stonefern` capture used a different diagnostic setup and provides its own combined-enabled fixed-size observation.

The current five-client check confirms installed builds and declaration pins. The older Retail and Classic Era receipts provide native activity and owner-level timings. Classic progression and Anniversary have current declarations and desktop fixtures. Current matched three-state native coverage is pending for all five. Forever has a historical FluxUI presence comparison with sampled FPS and a separate native warm Restock owner comparison. R367 measured 12.603 to 6.9535 ms over two matched warm `ShowSession` pairs with equal rows and panel pixels. That result applies to its recorded November source pair. [Historical idle receipt](validation/idle-background-comparison-2026-10-23.json) · [R367 Restock receipt](validation/auction-final-sku-2026-11-19.json)

The rerunnable `audit.py`, exact receipt and per-client map are in `Flux-native-matrix-2026-12-05-dkv270oh/ordinary-native-audit/`. The `native-ordinary-receipt.json` SHA-256 is `f8250e429d250b19902efc1fb30973cb25a50fa5e74ce94e151bfc136a078026`.

## Stock sources in account craft previews

Account craft previews skip per-source reservation keys when the current hold ledger is empty. With holds present, the existing deduct-and-filter pass keeps its source and combined-bags-and-bank order while compacting its provisional list in place. Mailbox-first grouping runs when a mail row is admitted. Each preview uses the current inventory source projection.

Five alternating desktop pairs per Lua engine replayed 12 actual account craft previews for 11 crafters and eight ingredients on the Forever model. The same role bindings, source and order digest, ranks and requisites matched. A counted unheld preview built 3,872 source hold keys before and zero after. Explicit hold scenarios kept their original keys and deductions.

| Dense desktop metric across 12 previews | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Preview median, ms | 143 to 110 | 114 to 92 |
| Paused heap growth, KiB | 19,176.42 to 15,657.6 | 14,382.264 to 11,942.131 |

Explicit-hold medians were 148 to 128 ms and 110 to 102 ms. Nested prerequisite medians were 90 to 71 ms and 73 to 60 ms. Sparse cases stayed near clock resolution and Retail and Classic controls matched. In the first mail-heavy replay, Lua 5.1 went from 145 to 157 ms with overlapping ranges and Lua 5.4 went from 131 to 113 ms. The seven-pair eight-open repeat gave 142 to 133 ms and 110 to 96 ms with overlapping ranges. Both mail-heavy replays recorded lower temporary allocation and equal priority and deductions. Native timing remains pending.

Seven installed suites passed on each engine. The baseline fails the empty-ledger work assertion. Runtime SHA-256 changed from `96c2859c834d3baa4cd8a6189f359de86346ff3bc71ecdf6a5f950c10cb28c67` to `0ade6dbe052e69cae4c80052ddf157e3fb3ed9e2a3a908ea2ecd83647137b50d`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact receipts are in `FluxLogistics-craft-stock-sources-2026-12-06-ef3aca40/hashes.json`, `replay-raw.csv`, `mail-repeat-raw.csv`, and `installed-regressions.json`.

## Spellbook reads on cold Salvage hovers

A complete modern spellbook miss remains valid for the current item classification if its spell revision is still current. The classifier uses it at the existing miss-cache decision. Missing, incomplete, failed or legacy spellbook observations still take the retry. A changed spell revision or an overridden public resolver also keeps the second lookup. Existing cached rows and protected overlay behavior remain with their current owners.

Five alternating desktop pairs per Lua engine replayed 80 distinct modifier-active item hovers through the normal tooltip and classifier in each of the Retail and Forever models. Each run had a populated 144-entry spellbook. Slot reads went from 23,040 to 11,520 and full sweeps from 160 to 80. The same 160 item metadata reads and zero action arms matched in the timed negative control.

| Desktop metric across 80 cold hovers | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Retail replay median, ms | 26 to 13 | 26 to 13 |
| Forever replay median, ms | 28 to 15 | 26 to 13 |
| Paused heap growth, KiB | 5,142.352 to 2,583.602 | 3,500.691 to 1,761.879 |

Retained heap after collection matched. Child CPU fell from 31.250 to 15.625 ms in three fixture combinations. Forever on Lua 5.1 remained at 31.250 ms at that clock's resolution. Both engines passed the 2,039-check installed overlay suite, plus controls for a new spell, delayed quality, a warm miss and override fallback. The baseline fails the single-lookup work assertion. Native action timing remains pending.

Runtime SHA-256 changed from `0165bef69509d5d8db97dd4ea97038394f71acc63112dd895f547a8a4d5c1b6b` to `29992d838c4c566b4541883e42d5af443c750d4efc2d8b6262e78290da5ec4aa`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. The exact receipts are in `FluxUI-salvage-hover-20261206/hover-identities.json`, `hover-paired.csv`, and `installed-regressions.json`.

## Loot alert claim expiry

Loot notifications keep an earliest possible claim expiry. The existing periodic and close-event cleanup walk the claim table when that time has passed. A close uses one clock sample for the session and its claim checks. Expiry remains strict at the recorded deadline. Tests cover a claim refreshed before its earlier deadline, periodic cleanup without a close, profile reset and both pickup report orders.

Seven alternating desktop pairs per engine ran 70 loot windows with 20 stacks each. Frequent windows reduced full scans from 157 to zero and clock reads from 55,860 to 6,090. With enough time for claims to expire, scans fell from 157 to 43 and clock reads from 36,940 to 6,090. Individual claims, alert strings, pickup order and modeled placement matched.

| Desktop elapsed across 70 loot windows | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Burst median, ms | 27 to 22 | 28 to 22 |
| Expiry-case median, ms | 26 to 22 | 22 to 20 |

Paused and settled heap matched. Child CPU went from 46.875 to 31.250 ms for the Lua 5.1 burst and had the same median in the other three combinations at the host timer's 15.625 ms granularity. Both Lua engines passed the installed cursor regression and the frozen owner controls. The baseline fails the single close-clock assertion. Native action timing remains pending.

Runtime SHA-256 changed from `5bbf049fed962a9521b36580ef6135880d8a2ff0dcc61da04ea14b02fab86586` to `6dd3ebcdf96650ea30ecd8309813497d794175c6ab69d059a02b1ae7eb0f4bce`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact receipts are in `FluxUI-loot-claim-sweep-20261206/loot-identities.json`, `loot-paired.csv`, and `installed-regressions.json`.

## Mailbox follow-up with a live outgoing draft

A qualifying outgoing live draft already takes precedence over other mailbox follow-up actions. The refresh now returns the first eligible draft when it reaches that order. The existing action check still runs before selection and the send owner still checks the exact draft when the user acts.

Five alternating desktop pairs per Lua engine ran 48 real `Followup.GetActions` refreshes with an actual staged `Orders.PrepareTrackedMail` draft and 120 later queued orders in the Forever model. The same draft, order stage and actor matched. Later source-location reads fell from 5,760 to zero. A middle draft halved those reads and improved the medians from 29 to 24 ms and 23 to 19 ms. Tail, absent and blocked draft controls retained the same source reads, choices and heap. Sparse timing stayed near clock resolution.

| Desktop metric across 48 early-draft refreshes | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Refresh median, ms | 29 to 16 | 24 to 15 |
| Paused heap growth, KiB | 8,937.809 to 4,296.809 | 5,767.059 to 2,746.059 |

Six installed suites passed on each engine. The baseline fails the regression requiring a skip after an eligible draft. Native action timing remains pending.

Runtime SHA-256 changed from `a93a5d988fcc80da4ef27d10108ca9dd19f0c11192f133a03b21c953dc6f2df0` to `bf21bd7ddb310764411dc35ad45b73ffd8a881157ea4896e90d8f4fe29e701f3`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact receipts are in `FluxLogistics-live-draft-followup-2026-12-06-12565a65/hashes.json`, `replay-raw.csv`, and `installed-regressions.json`.

## Visible cooldown overview during idle by addon state

Five matched triads per engine replayed a warmed, stationary minute with both addons disabled, FluxUI alone, and both enabled. Each process received the same 3,600 frame inputs, clock ticks and frozen account facts. The combined arm opens the production FluxLogistics overview on its modeled native profession parent. The board contains 24 recipes, nine visible rows and six cooldown expiries.

Both FluxUI arms made 300 player polls, 1,500 modeled native reads and zero paints. The combined arm also made 60 board watcher calls, 540 production cooldown lookups and 174 status writes, with zero recipe snapshots rebuilt. Hiding the native parent retired the watcher. Ten subsequent modeled seconds added zero board callbacks or reads.

Each cell lists disabled / FluxUI / both. The child CPU includes fixture setup. Paused growth measures allocation occupancy during the action. Post-GC occupancy includes the selected modules and fixture state while the overview remains open.

| Engine | Action median, ms | Child CPU median, ms | Paused heap growth, bytes | Post-GC heap, bytes |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | 0 / 2 / 3 | 0 / 15.625 / 15.625 | 0 / 0 / 395,557 | 74,058 / 174,356 / 529,019 |
| Lua 5.4 | 0 / 1 / 3 | 0 / 15.625 / 15.625 | 0 / 0 / 251,637 | 58,724 / 116,628 / 444,906 |

The child CPU is at the timer's granularity. This is a desktop comparison of the selected runtime owners. Native frame, CPU and process RAM contributions remain open. The 30 child reports, six frozen source and fixture inputs, and exact identities are in `Flux-load-state-desktop-2026-12-05-p02s9lf8/visible-cooldown-idle/` with `load-state-samples.csv`, `summary.json`, and `frozen-source-manifest.json`.

## Current pending reminder refresh ordering

The currently installed queue wiring already shares a pending final paint between the logistics and network callbacks when the native panels are closed. In the actual companion manifest fixture, each changed bag generation and network order event produced one final paint on Retail, Forever, Classic progression, Era and Anniversary, on both Lua versions. Temporarily disabling the merge in the fixture produced two paints in each model. The real FluxUI receipt-owner fixture independently verifies when the conditional refresh paints.

The Retail queued path still samples receipts before intervening observers. Changed receipts publish immediately. An older owner without the conditional refresh and an open mail, bank or vendor context keep their original first and final paints. A progress-only callback or a paint that ran before automation does not satisfy the pending work. These are replayed owner-ordering and paint-call counts. Native action timing remains open. The exact source IDs, sequences and scope are in `FluxLogistics-pending-refresh-order-2026-12-06-c_w594ml/pending-refresh-replay.json`.

## Inventory fixture follow-up

Three former desktop failure paths pass on both Lua engines. The currency handoff fixture expects the actual zero warband balance on unsupported clients and passes 150 checks. Its handed-off event bursts still record zero builtin work. The bulk capacity fixture supplies the production reader's namespace and passes 133 checks across 60 slot models, including warm, empty and cold data. The late provider binding fixture supplies the mail snapshot expected by the current inventory owner and passes absent, pending and duplicate readiness checks. The production conditional receipt fixture also passed 62 checks. All eight results and fixture source hashes are in `FluxUI-inventory-fixture-repairs-2026-12-06-iw94enik/installed-fixtures.json`.

## Revision checks during visible recipe pricing

The active pricing sweep defers revision assembly while the viewport is stable and another visible quote is pending. The first and last pricing ticks still sample revisions, including the last tick's sample before the quote. The existing follow-up sweep handles changes observed during pricing.

Five alternating desktop pairs per Lua engine ran 60 reprice sweeps with 22 visible rows, using the production RecipeProfit owner and inventory revision adapter above mocked provider inputs. Revision assemblies fell from 1,320 to 120, with the same 1,320 quote actions and timer ticks. Label output matched. Price drift kept two complete sweeps in the same order, with revision assemblies falling from 1,408 to 128. Stable and sparse controls preserved their quote behavior, with sparse elapsed variations near the clock's resolution.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| 60 ordinary sweeps, median ms | 36 to 30 | 31 to 25 |
| 60 ordinary sweeps, paused heap growth KiB | 8,082.161 to 7,182.161 | 6,638.807 to 5,758.885 |
| Mid-sweep price drift, median ms | 40 to 32 | 36 to 27 |

Four installed suites passed on each engine. Both baseline negatives reject the skipped-work assertion as intended. Runtime SHA-256 changed from `4d41ea910ec95f3bbf3d1982a526f9bca567908d7717140031da5c0a7542295d` to `424e5d09db7da4635629298efe45f83c7fcd76b0c9bad44e75073e2ff79c70b7`. The baseline matches `Flux-performance-action-replays-2026-12-05-mcjv2xvq` and the candidate matches the source paths of all five installations. Exact receipts are in `FluxLogistics-profit-sweep-revision-2026-12-06-4a667222/hashes.json`, `inventory-replay-raw.csv`, and `installed-regressions.json`. Native timing remains pending.

## Personal bank visits by addon load state

Three matched triads per modeled client and Lua engine replayed 40 populated personal-bank visits with both addons disabled, FluxUI alone, and both enabled. Each process saw 200 modeled native notifications. All moved one unit per visit and ended with 40 bank units and 42 carried units. The FluxUI arms matched 80 bank snapshot generations and 1,920 main-bank slot reads. The combined arm made 120 companion UI refresh callbacks and 120 deferred follow-up checks, with 80 exact Bank tile count assertions.

Each cell lists disabled / FluxUI / both. Child CPU includes fixture setup. Paused growth measures allocation occupancy during the action. Post-GC occupancy includes the selected modules and fixture state.

| Engine | Model | Action median, ms | Child CPU median, ms | Paused heap growth, bytes | Post-GC heap, bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | Forever | 0 / 35 / 55 | 15.625 / 46.875 / 78.125 | 0 / 2,006,951 / 7,943,540 | 51,539 / 680,513 / 1,936,943 |
| Lua 5.1 | Era | 0 / 21 / 40 | 15.625 / 46.875 / 78.125 | 0 / 3,392,327 / 9,328,916 | 51,539 / 679,936 / 1,936,334 |
| Lua 5.4 | Forever | 0 / 29 / 44 | 0 / 46.875 / 78.125 | 0 / 1,472,991 / 5,621,740 | 41,798 / 423,198 / 1,441,056 |
| Lua 5.4 | Era | 0 / 17 / 34 | 0 / 15.625 / 62.5 | 0 / 2,330,047 / 6,478,796 | 41,798 / 422,583 / 1,440,409 |

The Forever-shaped fixture made 22,720 total container reads compared with 11,200 in the Era fixture. A traced visit attributed the difference to fallback probes for zero-capacity legacy bank bags. Main-bank and carried slot reads matched. The Era slot event narrows the refresh to the main bank, while the Forever-shaped fixture takes the whole-bank lane. Actual purchased-slot capacity and native scan cost remain open. The 36 children, raw samples, frozen source identities and `read-attribution.txt` are in `Flux-load-state-desktop-2026-12-05-p02s9lf8/personal-bank-transitions/`.

## Currency list identity trial

A candidate used the structured currency ID for discovered rows when that ID was usable. Across 140 refreshes of a typical list, link reads went from 16,100 to zero with matching snapshots under the native-contract fixture. Elapsed medians changed from 22 to 17 ms on Lua 5.1 and from 19 to 15 ms on Lua 5.4. The populated fixture used 34,210 row reads and removed 30,800 link reads. It measured 51 to 40 ms and 37 to 34 ms.

The edge replay found different admitted IDs when a valid structured row had an empty, malformed or overridden link. A mismatched valid link also selected a different ID. This makes the direct-ID result evidence for a different admission rule. The second trial kept the existing admission decisions and removed a redundant conversion. Its nine matched pairs per shape and engine had elapsed ranges crossing zero, with matching process CPU medians and heap. The existing source remains the measured gameplay reference.

The installed currency owner SHA-256 is `43d2943a7d7c03c3c80464c8a0ce4e8a4f98aff25dded8be4c3c16a0a2f72e4d`. The candidate results, pinned declaration lookup and exact trials are in `FluxUI-currency-native-id-20261206/currency-paired.csv`, `currency-contracts.json`, `link-admission-countermodel.txt`, and `tonumber-paired.csv`.

## Bank capacity and slot-event evidence

The earlier Forever-shaped Bank replay used the legacy container layout. The production legacy fallback exists because a bank bag with a temporarily zero reported capacity can still expose item data during open. The focused snapshot fixture now reads an item through that fallback and verifies that the closed bank performs zero slot reads. Bypassing the fallback rejects the open-item assertion on both engines. The installed snapshot fixture passed 34,772 checks per engine, and the bank frame controls passed 168 per engine. Receipts and exact fixture SHA-256 are in `FluxUI-zero-bank-capacity-2026-12-06-w862t66w/installed-fixtures.json`.

The pinned Camelot bank UI uses purchased tab data for page capacity. Its tab bag buttons also handle `PLAYERBANKSLOTS_CHANGED` by refreshing a character-tab item location. This is evidence against assuming that event identifies a main-only legacy bank position for every Forever layout. The container API declares a numeric slot count and leaves zero-capacity readiness unspecified. [Pinned Camelot BankFrame](https://raw.githubusercontent.com/Gethe/wow-ui-source/9dc84f0d3bbae1768ac3405b3716000bd93eda06/Interface/AddOns/Blizzard_UIPanels_Game/Camelot/BankFrame.lua#L326-L342) · [Pinned container API](https://raw.githubusercontent.com/Gethe/wow-ui-source/e52e9b10ac9a55e7e3a7956f407da0872bf8a922/Interface/AddOns/Blizzard_APIDocumentationGenerated/ContainerDocumentation.lua#L294-L305)

## Seller receipt allocation during auction and mail updates

The seller observer constructs the same duplicate key directly and allocates full receipts only for rows that can reach payout reconciliation. Timers, amount checks, receipt keys, scan order and payout publication stay in their existing owners.

Five matched pairs per row below used the installed seller callbacks with modeled auction and inbox inputs. The Era replay produced 80 updates against 130 historical sold rows, with 10,400 row reads in both arms. The aged Retail seller-mail run produced 100 updates against 50 invoices, with 5,000 invoice reads and 5,000 header reads in both arms. The recent-mail control retained 48 payout publications. The detailed ledger also includes Forever, mixed and sparse controls.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Era historical sales, median Lua CPU ms | 21 to 17 | 15 to 11 |
| Era historical sales, paused heap growth KiB | 9,116.810 to 829.310 | 6,032.481 to 507.481 |
| Retail aged invoices, median Lua CPU ms | 17 to 14 | 14 to 13 |
| Retail aged invoices, paused heap growth KiB | 4,258.128 to 273.753 | 2,827.706 to 171.456 |

The installed AuctionSales and Pending Gold suites passed on both engines, along with 180 exact duplicate-key comparisons per engine. The archived runtime SHA-256 is `6296d7eec0852415d6015103d6bcfb8c30c6f733e59fb60057c937a3ba8d49ac`. The installed SHA-256 is `5c99e2ffee3ca064c0692bc4d7785d6f25370d6cc490c8635e86f322cb24dc75` across five client paths. Both companion manifests load the owner. Receipts are in `FluxLogistics-seller-observation-2026-12-06-39207906/hashes.json`, `replay-raw.csv`, and `installed-regressions.json`. Native timing remains pending.

## Tabbed personal bank by addon load state

The purchased-tab model ran three matched triads per engine for 40 visits. Every process consumed the same 200 inputs, with tape checksum `651653151`. Both enabled arms recorded 4,480 item reads over opening, the untargeted slot event and the carried-bag change. Of the 1,920 reads due to the slot event, 960 came from the unchanged first tab. The changed second tab was verified before the carried-bag event. Empty unpurchased tabs, legacy IDs and sentinel IDs recorded zero item reads. The combined arm passed 80 Bank tile checks. The Bank runtime keeps its existing notification scope.

Each value is ordered disabled / FluxUI / both. Child CPU includes setup and post-GC occupancy includes loaded owners and fixtures.

| Engine | Action median ms | Child CPU median ms | Paused heap growth bytes | Post-GC heap bytes |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | 0 / 21 / 56 | 0 / 31.250 / 78.125 | 0 / 3,710,906 / 14,447,469 | 62,240 / 760,582 / 2,056,171 |
| Lua 5.4 | 0 / 18 / 43 | 15.625 / 31.250 / 78.125 | 0 / 2,791,266 / 10,242,389 | 51,890 / 467,475 / 1,512,771 |

This replay uses synthetic tab IDs and a separate scheduler interval for slot and carried changes. Native capacity, timing and process RAM remain pending. The 18 samples, attribution code and frozen source identities are in `Flux-personal-bank-unified-2026-12-06-vn5tsbma/load-state-samples.csv`, `replay.lua`, and `frozen-source-manifest.json`.

## Manifest reachability and Extra Ability layout

The five installed FluxUI manifests exclude the legacy `ExtraButtonSystem/Flyout/FluxFlyoutCore.lua` and `FluxFlyoutGenerators.lua`. Those scratch measurements apply to the dormant code. The loaded `Other/FluxExtraAbilityHUD.lua` was replayed through its normal ExtraActionBar and ZoneAbility update hooks. The manifest inventory is in `Flux-active-owner-manifests-2026-12-06-5oel7c1y/manifest-owner-check.json`.

Over 3,600 settled callbacks, a scratch geometry readback guard reduced writes from 21,600 to zero in the steady case and to 1,200 with 400 external geometry changes. It added 21,600 and 20,800 reads respectively. Paused Lua heap fell by 70–76% in the fixture, while elapsed medians rose from 9 to 12 ms on Lua 5.1 and from 6 to 9 ms or 7 to 10 ms on Lua 5.4. The matched process CPU medians were 15.625 ms. Both arms passed the 69-check Window/runtime suite per engine, including continued repair when readback failed. The current action HUD source was retained. The candidate and exact source identities are in `FluxUI-extra-ability-layout-20261206/extra-ability-paired.csv` and `extra-ability-identities.json`.

## URL detection in incoming chat

The registered chat filter rejects lines without the required domain fragment, then finds and transforms eligible URLs in the same word scan. It preserves the original filter return arguments, exact formatting and markup exclusions. The mock match counters use a 256-message tape with the same traffic mix as the longer timing runs.

| Desktop traffic | Pattern calls, before to after | Lua 5.1 median ms | Lua 5.4 median ms |
| --- | ---: | ---: | ---: |
| Mixed | 544 to 64 | 52 to 18 | 42 to 14 |
| Link-heavy | 2,437 to 238 | 148 to 42 | 136 to 38 |
| False hits | 243 to 0 | 141 to 13 | 124 to 10 |

The timing used seven alternating pairs of 6,600 filter calls per shape and engine. Both paused and retained heap were at or below baseline for each shape. The installed transcript and URL fixture passed 102 checks on each engine. Exact 936-case locale traces matched under C, Danish CP1252, and German CP1252, with protected messages and exact callback tuples included. The runtime changed from `aaf0fc5cb73102cd2daa2bc41305e3474c671627b4ed70c45a3bd95aef3f2248` to `9422f04385aefd5e451fb447790930dce43dbf49407e526cfce1584203f219f6` and matched all five installed manifest paths. Raw data and install receipts are in `FluxUI-chat-url-event-20261206/gated-paired.csv`, `gated-operation-counts.json`, `locale-and-test-verification.json`, and `installed-regressions.json`. Native timing remains pending.

## Craft batch status polling

The visible CraftBatch bar reuses its own six-field display record at each existing 80 ms poll. Public progress queries still return independent full records. The bar compares its actual fill and visibility before writing, so casting still advances each sample and externally changed widget state can recover.

| Desktop metric, 2,400 polls | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Active casting, paused heap growth KiB | 1,671.05 to 21.05 | 1,050.62 to 19.37 |
| Active casting, median CPU ms | 5 to 5 | 4 to 4 |
| Waiting for receipt, paused heap growth KiB | 1,650.04 to 0.04 | 1,031.35 to 0.10 |
| Waiting for receipt, median CPU ms | 3 to 2 | 3 to 2 |

Seven matched pairs per shape and engine preserved progress values, labels, ETA and provider reads. Each visibility write count fell from 2,400 to zero in the steady controls. Receipt-wait fill writes fell from 2,400 to zero, while the active cast retained all 2,400 fill updates. The craft batch, network controls and execution suites passed on both engines. Runtime SHA-256 changed from `1cef95433dafc0b931cdd42c382599017c11110d3bc17f3942524bb7d5052064` to `5a31de22bd578cdb93275a50081234b5f3c62322cf0355a1bc641e7495c33dff`, with the candidate verified across five installation paths. Exact sources, paired data and test receipts are in `FluxLogistics-craft-status-bar-2026-12-06-wx0ymj07/manifest.json`, `raw.json`, and `installed-regressions.json`. Native timing remains pending.

## Cast duration checks during active casts

The engine-timed unit cast bar uses one classification of each sampled countdown during its OnUpdate callback. The countdown renderer still checks the timer revision and reads again if a native callback replaced the timer. Existing restrictions and opaque font sink output remain covered by separate controls.

| Desktop CPU median, 430 casts or channels | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Accessible countdown, ms | 166 to 148 | 127 to 119 |
| Opaque countdown, ms | 154 to 149 | 114 to 110 |

Seven matched pairs per shape and engine retained timer, percentage, text, spark and completion counts. Ranges overlapped and paused heap growth matched. Thirty exact traces included readable, opaque, missing, failing, replaced and hidden countdown cases and legacy source models. A sustained engine path with hidden text now asserts one sample classification and rejects both exact baselines. Runtime SHA-256 changed from `ed3c8251c704ee6a0bc91d338f7e4064bc4b55a4e831886f687c02cf6cd600d3` to `2642bf8d6f51e056d72f269ab172709e28284796a7a094bf3672836b1cfa84dc` across five installed manifest paths. Receipts and exact samples are in `FluxUI-cast-duration-predicate-2026-12-06-ovtzm3g_/identities.json`, `paired.csv`, `traces.json`, and `installed-fixtures.json`. Native timing and taint remain pending.

## Cold merchant visits by addon load state

Three matched triads per engine replayed 64 cold merchant visits with 12 distinct offers per visit, 64 carried-item changes and zero purchases. Both loaded arms published 64 indexes and matched all junk-availability outcomes. The combined owner evaluated 64 companion admission checks against 24 saved jobs and 185 requirements. The model settles the FluxUI index before companion admission. It supplies the same 192 inputs to each process.

Each value is ordered disabled / FluxUI / both. Child CPU includes setup and the heap measurements apply to the selected Lua owners and fixture state.

| Engine | Action median ms | Child CPU median ms | Paused heap growth bytes | Post-GC heap bytes |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | 0 / 60 / 62 | 0 / 78.125 / 125.000 | 4,472 / 13,433,376 / 13,941,844 | 54,570 / 595,048 / 2,231,518 |
| Lua 5.4 | 0 / 46 / 49 | 0 / 62.500 / 78.125 | 4,472 / 8,716,680 / 9,152,484 | 45,894 / 505,478 / 1,900,082 |

A separate attribution trace in each enabled arm measured 4,480 facade item-info reads from initial availability and another 7,680 item-info reads and 7,680 item-ID reads from the settled junk count. Both phases belonged to FluxUI vendor-open timers. Companion admission and merchant close made zero facade item reads. The 450 ms settle interval is modeled scheduler time. Raw samples, identities, numeric ranges and stacks are in `Flux-cold-merchant-load-states-2026-12-06/load-state-samples.csv`, `ledger-summary.json`, `frozen-source-manifest.json`, and `read-attribution.csv`. Native vendor timing and real client process RAM remain pending.

## Attachment slot checks during a mail category scan

The category scan rechecks an actual free attachment slot directly before each carried slot probe. If the attachment slot fills, the scan looks for another live opening, including earlier slots released in the meantime. The native attachment owner still verifies capacity immediately before pickup. The original maximum and item eligibility checks stay in their existing callbacks.

Seven matched pairs per shape and engine replayed 900 category button actions over five 32-slot bags. With eleven attachments already present and no matching item in the bags, native-shaped availability calls fell from 1,738,800 to 154,800. Both arms read the same 144,000 bag slots and 139,500 item metadata records. The otherwise empty draft control retained 154,800 availability calls. Paused Lua heap growth matched in each pair.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Eleven occupied slots, median action ms | 116 to 51 | 97 to 38 |
| Empty draft, median action ms | 59 to 51 | 43 to 39 |

The updated mail work fixture passes 620 checks on each engine. Exact traces cover five client models and both inventory providers, including full and sparse drafts, failed pickup, newly freed capacity and a draft that fills inside a bag read. The exact baseline rejects the occupied-prefix availability budget. The category attach, quick attach, and mail settings suites also passed. Runtime SHA-256 changed from `4d2ba435b10b70e33730a61da5030455723c1a60a8f779d83d806432e427c159` to `c987ccefddbbbc594c93f7f2b25a744cbd09c1f93ab7c27275115adc56a85df7` at all five installed manifest paths. Raw samples and receipts are in `FluxUI-mail-attachment-availability-2026-12-06-ugo4dnpx/paired.csv`, `regression-results.json`, and `installed-results.json`. Native mail timing remains pending.

## Passive Forever process observation

The host sampler verified PID 25868, build 1.60.1.71309 and window 85005584 before reading resource counters. All 13 samples showed the same 1,920 × 1,009 visible background window. During 12.009 seconds, WoW accumulated 28.875 CPU seconds, an average of 2.404 logical cores. Private bytes changed from 7,948,365,824 to 7,958,818,816, and working set changed from 3,170,992,128 to 3,181,477,888.

This is a whole-process observation without a matched in-client profile or verified addon load state. No input was sent and no client preference was touched. The raw sample and summary are in Temp as `dec6-forever-passive-030115-8c196085.csv` and `.json`. Raw SHA-256 is `9d6ea5397bf5946a4588675550682b3d8e45d30d33cd748d2505da641b3987c7`. The observation belongs outside the matched three-state comparisons.

## Merchant slot identity and coordinate trial

The production counterexample gives the settled scan a direct item ID marked Useful and a different gray ID in the full slot record. The early button is available, while the settled count is zero. When the direct ID is unavailable, the existing fallback counts the gray record. The production replay also verified freshly changed quantity, readiness, no-value and refund fields. This establishes that the two slot reads and the two scheduled phases serve distinct decisions in the tested model.

The guarded coordinate experiment retained both slot reads and tried to avoid a protected numeric conversion for already verified input. Across 32 paired merchant processes, the Lua 5.1 median action times went from 52 to 51 ms for FluxUI alone and from 58 to 56 ms for both addons. Lua 5.4 moved from 43 to 44 ms and from 49 to 53 ms. Ranges overlapped and heap was essentially unchanged. The 440 controls per engine preserve direct/record disagreement, legacy reads, invalid inputs, and known numeric-function replacements. The installed container source retains SHA-256 `3793c2acc8bfa853a952ab4fff86018dd753dac5fa0af9d4f28cccade3a6ad4b`. Raw trials and exact source evidence are in `Flux-merchant-owned-coordinate-validation-2026-12-06/paired.csv`, `zip-match.json`, and `merchant-fallback-controls.txt`.

## Queue ETA lookups with missing or stale timing books

Workbench queue paging now checks whether a saved timing book can supply a duration before looking up the exact recipe and sorting its reagent key. An absent, empty, unsupported or out-of-scope book takes the existing native duration fallback. For a matching key, the reader revalidates the current book after the recipe callback and preserves exact reagent, actor and recipe identity.

Five matched pairs replayed 72 production queue arrow clicks with 15 visible rows and five pending tasks per row. With no saved timing book or a stale one, exact timing recipe reads dropped from 5,400 to zero. The same 5,400 native duration fallback reads, queue captions, ETAs, and paging offsets matched. Results also cover sparse, empty, Classic and fully matching controls.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Forever missing timing book, median action ms | 168 to 31 | 116 to 27 |
| Forever missing timing book, paused heap growth KiB | 10,054.43 to 7,262.42 | 15,949.06 to 5,259.90 |
| Forever stale timing book, median action ms | 168 to 44 | 113 to 35 |
| Forever matching timing book, median action ms | 165 to 175 | 120 to 125 |

The matching timing book retained all 5,400 exact reads, zero native fallbacks, equal heap growth, and the same output. Its median overhead was 5–10 ms across 72 clicks. The execution, craft batch, and target manifest suites pass on each Lua engine. The execution source changed from `1e38bc8f96bf03ff546b65d14a77851a3c56b77b73b90ba3ba4aaefc0426145f` to `5d410a463f300ca5b88248b9669972fbbe77a5044859f7440549aec3d8e92150` and matches all five installed paths. Exact sources, raw data, and receipts are in `FluxLogistics-queue-cast-timing-2026-12-06-6c27kha0/manifest.json`, `raw.json`, and `installed-results.json`. Native queue timing remains pending.

## Equipment flyout slot classification

The equipment candidate builder now keeps one immutable eleven-entry slot table for the addon session. Previously it created that same table for each ordinary-slot fit check. Special slot decisions and metadata lookup order stay in the original paths.

Seven matched desktop pairs per engine ran 576 cold hovers under each of the Midnight and Classic models, using 64 inventory generations and nine slots with 24 gear items and 100 materials. A nine-slot sweep removed 120 table allocations, for 7,680 across the batch. Paused Lua heap growth dropped from 8,003.420 to 2,723.420 KiB on Lua 5.1 and from 5,478.967 to 2,178.967 KiB on Lua 5.4. The post-collection deltas and rendered traces matched. Elapsed and process CPU readings varied. The measured improvement is allocation during the cold rebuild.

Both Lua engines passed the installed slot matrix, static lookup, rendered trace and empty-to-valid metadata controls. The tested PaperDoll hook is active in Era, Anniversary, Classic and Midnight. The shared candidate scanner is installed on all five clients. Runtime SHA-256 changed from `8dbf02435fd629bc3d1bbe7c8bf4d952cc7e698242849c84ade9367282807cd5` to `f4e3d585584280051286fdedfae23effb9dd1a7e55371300707da375dc594e57` across all five paths.

An earlier scratch duplicate-metadata trial skipped the second read when an equipment location was an empty string. Its material-heavy gains disappeared when the existing empty-field retry was restored. With complete static gear metadata, the real path returns the equipment location before reaching that retry. The installed change preserves metadata calls. Raw timing, source and parity receipts are in `FluxUI-equip-flyout-slot-map-20261206/equip-paired.csv`, `install-archive-proof.json`, `static-item-route-results.txt`, and `installed-results.json`. Native equipment-flyout timing remains pending.

## Automatic mount defaults in journal order

Fresh automatic defaults stop walking the journal after the first eligible flying and strict ground choices have both resolved. They still honor the displayed journal order or the raw ID order when the display list is unavailable. A dual-use mount remains a fallback until the strict-ground search finishes. The existing collection-event delay, stored defaults and Forever-specific route keep their current behavior.

Five matched desktop pairs per shape and engine replayed 220 selections on a 1,024-row journal. When both preferred choices appeared by row eight, modeled journal metadata reads dropped from 225,280 to 1,760. Displayed order and raw fallback selected the same expected mount as their respective baselines, with equal notifications, timer counts and heap growth.

| Desktop median action elapsed | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Preferred choices by row eight in displayed order, ms | 104 to 1 | 83 to 1 |
| Preferred choices by row eight in raw ID order, ms | 103 to 1 | 78 to 1 |
| Strict ground at row 1,021, ms | 102 to 104 | 78 to 79 |
| Dual-use fallback only, ms | 100 to 102 | 77 to 79 |

Both exact baselines fail the new traversal-budget assertion. The installed mount cache fixture passed 20,281 checks and the Forever config fixture passed 317 checks on each engine. Runtime SHA-256 changed from `d5c7dff0774b25f5cc69aef2359dbe480c60a21a006ed5ae8d1b23a2a9ed4a70` to `29dc2641b743550b2cd25bd26dadf9c86b89dd57573f13f7b2ce94f9c7c94917` across the five installed source paths. Raw samples and receipts are in `FluxUI-mount-default-journal-2026-12-06/paired.csv`, `identities.json`, and `installed-results.json`. Native startup timing remains pending.

## Vendor mount spell index during collection refresh

The private spell index now stores the four IDs used by the vendor selector. The collection still builds its full name and Forever ID indexes and preserves its journal and companion lookups, eligibility and vendor priority.

The dense Forever replay processed 100 actual mount-usability notifications against a 1,200-row journal with 406 collected mounts. Each rebuild reduced private spell keys from 406 to four. Both arms kept 120,000 journal row reads, 40,600 cast-name reads, 40,500 usability checks, and 800 secure writes in the model. Rendered tooltip and widget traces matched, including modifier state. The small and warm controls preserved their timing and warm lookups needed zero journal reads.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Dense median action elapsed, ms | 45 to 43 | 36 to 34 |
| Dense paused heap growth, KiB | 23,356.269 to 21,371.894 | 14,772.521 to 13,581.896 |
| Dense post-GC heap, KiB | 984.516 to 965.035 | 792.527 to 780.918 |

The installed mount cache and Forever configuration suites passed on both engines, along with the full installed trace. Runtime SHA-256 changed from `32ab2e7945344e936d0df612f93c98e8ae9e229bbe0586f3ab6e959471931ffa` to `439ae10c2db9b0ec720a4023c9b6e6897225498bce946c856fed593474117192` across five installed manifest paths. Full traces, raw samples and source proof are in `FluxUI-mount-spell-index-2026-12-06/pairs.csv`, `archive-proof.json`, and `installed-results.json`. Native frame timing and taint remain pending.

## First outstanding material in the Workbench hint

The blocked-craft hint asks the existing queue projection to stop after producing the first outstanding acquisition row. It still shows a fully covered transfer as waiting and immediately advances after the row settles. Shopping and procurement continue to request their full projections.

Five matched pairs per shape and engine replayed 48 Workbench queue-arrow clicks with 15 visible jobs and six requirements per job in the split-supply case. Linked-order, purchase coverage and procurement calculations dropped from 4,320 to 720 each. The same hint text, rows, offsets, selection and live material transitions matched. The covered-transfer control retained its waiting text until receipt confirmation.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Forever split supply, action median ms | 176 to 63 | 142 to 51 |
| Forever split supply, paused heap growth KiB | 15,745.781 to 8,433.364 | 10,800.190 to 5,912.150 |
| Forever covered transfer, action median ms | 140 to 60 | 111 to 47 |
| Classic split supply, action median ms | 177 to 63 | 141 to 50 |

Queue, craft batch, logistics, procurement and target-manifest suites passed on both engines. Runtime source hashes match across all five installations. Exact identities are in `FluxLogistics-first-material-hint-2026-12-06-hs249062/manifest.json`, paired data in `raw.json`, and actual runs in `installed-results.json`. The fresh source and history checkpoint is `FluxLogistics-material-hint-source-history-2026-12-06-umdgi7ua`. Native queue timing remains pending.

## Classic Era shared Auction Restock by addon load state

Three matched triads per engine replayed 48 Classic Era-shaped desktop visits. All states consumed 240 input intents with checksum `293749787` and ended with four carried items and zero bids. Each enabled state made 48 legacy exact searches and 145 modeled result-record reads. Both displayed the same personal rows and 10-copper unit prices. The combined owner populated eight accepted jobs and verified all 768 companion queue cells.

Each value is ordered disabled / FluxUI / both. Child CPU includes fixture setup and GC. Heap values count bytes in the selected Lua owners and fixture state.

| Engine | Action median ms | Child CPU median ms | Paused heap growth bytes | Post-GC heap bytes |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | 0 / 69 / 104 | 0 / 93.750 / 156.250 | 0 / 9,946,987 / 14,449,269 | 71,251 / 1,049,335 / 2,898,369 |
| Lua 5.4 | 0 / 60 / 89 | 0 / 78.125 / 125.000 | 0 / 7,130,515 / 11,009,741 | 57,856 / 861,365 / 2,365,378 |

An independent trace matched 1,152 personal row assertions per loaded state and all query order. Opening and launching accounted for 4,259 live-count reads and bag settling for 624 in each loaded state. The combined state added 48 reads from queue publications through the FluxUI header. The timed closure was frozen before the material-hint change. A second strict pass with the installed Queue file preserved all 19 operation fields, query order, row receipts and normalized callback stacks. The companion Workbench UI file is outside this replay's load closure. Raw timing samples and attribution are in `Flux-classic-shared-restock-2026-12-06/load-state-samples.csv`, `ledger-summary.json`, and `live-read-attribution.csv`. The installed-source recheck is in `Flux-classic-restock-material-hint-parity-2026-12-06-nvphhoym/parity-receipt.json`. Native Auction House latency and matched client CPU and memory remain pending.

## Proc glow lookup across exported spell sources

The fallback proc lookup now compares the three possible source tables by identity. This removes a temporary tracking table and closure per lookup. Source resolution stays in the original order, including a callback that replaces a later global source. Native and opaque-result handling and existing glow application gates stay in their owners.

Seven matched desktop pairs per shape and engine replayed 1,300 proc dispatches. Visible frames, animations, native queries and exported queries matched. Each shape kept 18,850 native reads, with zero exported reads in the absent case, 18,850 in the aliased case and 50,050 across three distinct sources. Retained heap after the replay matched.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| No exported source, action median ms | 73 to 67 | 57 to 53 |
| Aliased sources, action median ms | 102 to 98 | 84 to 77 |
| Distinct sources, action median ms | 160 to 149 | 129 to 120 |
| Distinct sources, paused heap growth KiB | 7,110.656 to 742.688 | 5,918.984 to 713.906 |

Four adjacent suites passed on both arms and both engines. The installed control replay passed on both engines, including single visits to aliased tables, distinct objects with an equality metamethod, source replacement, rank and override matches, and opaque values. Runtime SHA-256 changed from `c97309679bfa679d7b79046a1763fddfd62e011d6b7aea545038f71c55358a10` to `8b437993b05686ed4fcd6cc821b7f6dcac496804f425aa8a18821bb7d50d03bd` across the five installed paths. Source proof, raw samples and rendered traces are in `FluxUI-proc-export-membership-20261206/archive-proof.json`, `pairs.csv` and `installed-results.json`. Native combat timing and taint remain pending.

## Trinket bag scan row reuse

The snapshot-backed scan now adds each visible trinket's name and texture to its existing sorted record. Empty and one-row results skip sorting. The native-slot fallback, physical ordering, result cap and scan cadence retain their original routes.

Seven matched desktop pairs replayed 640 scans of 160 carried slots. Each dense process found 42 eligible trinkets and rendered the 30-row limit, with the same 102,400 classification calls and 19,200 visible metadata reads. The full row digest and both lookup caches matched. Empty and single-result cases eliminated 640 sort calls. The dense paused Lua heap fell from 23,785 to 19,560 KiB on Lua 5.1 and from 17,180 to 14,310 KiB on Lua 5.4. Dense elapsed medians were 49 to 50 ms and 43 to 43 ms. Whole-child CPU varied, so the measured dense benefit is reduced temporary allocation.

The installed bag scan, visual recovery, combat-exit and appearance suites passed on both engines. The bag fixture includes nested refreshes, metadata arriving during a scan, duplicate locations, exact error propagation, and native-slot fallback. Runtime SHA-256 changed from `27dda58b4816c2a3c4c91aeae259b3312df25ecd6c4ff93ee766b41a6dd55e84` to `9a660592d593b5b8fb89a9d1e534590ba3661850f7937c349d51269ef920026f` across five installed manifest paths. Exact source, paired data and receipts are in `FluxUI-trinket-row-reuse-2026-12-06/identities.json`, `paired.csv`, and `installed-results.json`. Native bag-pulse and frame timing remain pending.

## Native profession priority footer reads

The footer's priority and visibility controls now request the existing lighter recipe selection. This retains recipe identity and reagents while skipping the station, cooldown and enchant focus reads used by the full recipe path. Displayed selection, previous edits, hover details and the rebinding of recipe visibility match the original.

Five matched pairs per shape and engine replayed 720 native selection and update callbacks. The Classic control kept all 720 selected IDs and reagent-list reads. It avoided 720 calls in each of the station, cooldown and modern requirement probes. The full recipe and crafting controls still query live requirements.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Classic, action median ms | 38 to 29 | 32 to 24 |
| Classic, paused heap growth KiB | 5,780.350 to 3,585.690 | 4,172.620 to 2,579.830 |
| Era, action median ms | 34 to 29 | 28 to 23 |
| Legacy Enchant, action median ms | 12 to 7 | 10 to 7 |

Forever and closed-window controls retained their measured work and heap. Native footer, legacy special output and target manifest suites passed on both engines. The runtime changed from `246c5ee3dad29d1737addd73ed76ee75220167914f2cee55bb461a7b76583c72` to `9dfae22496a788dac8092369e50c5a53a6ce61a92503640a922450a775d24d77` across five installation paths. Raw data and install proof are in `FluxLogistics-native-priority-requirements-2026-12-06-jk6i3d6m/manifest.json`, `raw.json`, and `installed-results.json`. Native profession timing remains pending.

## Retail shared Restock mode by addon load state

Three matched triads per engine replayed 48 Normal and Open World choices through the production Consumables editor. Both enabled arms recorded 48 settings-caused policy changes, 576 matching target row checks and a final Normal preset with eight targets totaling 116 units. The combined arm also received 48 Workbench policy events, requested 49 scheduled refreshes, ran 48 refreshes, and verified the selected recipe graph 48 times. The companion's coverage publication is recorded separately from the settings input. The replay produced zero crafts and zero owner errors.

Each value is ordered disabled / FluxUI / both. Full child CPU includes fixture setup and GC. Lua heap bytes cover the frozen owners and modeled frames.

| Engine | Action median ms | Child CPU median ms | Paused heap growth bytes | Post-GC heap bytes |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | 0 / 2 / 18 | 0 / 15.625 / 78.125 | 0 / 310,312 / 2,903,863 | 58,237 / 560,604 / 3,119,421 |
| Lua 5.4 | 0 / 1 / 15 | 0 / 15.625 / 78.125 | 0 / 213,592 / 2,384,496 | 48,868 / 482,333 / 2,634,085 |

All three arms consumed the same mode-selection tape with checksum `414656020`. This comparison uses the real shared policy owner and recipe Workbench over modeled inventory and client facts. The native profession footer is outside its load closure. Raw timing, source identities and work counts are in `Flux-retail-shared-restock-mode-2026-12-06/load-state-samples.csv`, `summary.json`, and `frozen-source-manifest.json`. Native matched addon CPU and real client memory remain pending.

## Classic paper-doll item-level fallback

The legacy metadata fallback calls the same native item-info method directly through the existing protected call and reads its fourth return field. Each fallback query avoids a temporary wrapper closure. The native average and detailed-item-level paths retain their existing priority.

Seven matched desktop pairs per shape and engine drove 2,200 equipment and item-info callbacks through the actual paper-doll owner. The fallback arms matched the displayed item level and GearScore, 41,800 inventory link reads, 39,600 metadata reads, and 4,400 GearScore reads. Fallback action medians improved from 21 to 17 ms on Lua 5.1 and from 18 to 14 ms on Lua 5.4. Measured pause-window Lua heap growth fell from 3,403.125 KiB to 0.000 KiB in both fallback models. The detailed and native average controls tied at their median action timings.

Both installed engines passed direct row controls for missing, throwing and callable metadata methods, late data, and detailed-to-legacy precedence. The adjacent passive character suite also passed 252 checks per engine. Runtime SHA-256 shifted from `b765530275d48daa80db7c177265f2e8dac0ae2343d074b4fd55b25b3e85fb16` to `1c176ea69ebd1aaced07596f8ef7eb3633d3b8fae70406013694defd93615b3c` across all five installed source paths. The actual row owner is gated by the Classic paper-doll mode. Evidence is in `FluxUI-paper-doll-item-level-fallback-2026-12-06/paired.csv`, `identities.json`, and `installed-results.json`. Native paper-doll timing remains pending.

## Retail trade target and carried receipt by addon load state

Each of three matched triads per engine replayed 48 visits. The shared input opens a glove target, updates an ordinary slot, replaces the non-traded target with a chest item, closes the window and dispatches a carried-reagent update. All three states consumed 288 intents with checksum `553811766` and ended with 50 of the tracked reagent. Both enabled states rebuilt 48 bag snapshots and read 768 carried slots. With both addons enabled, Enchanting also verified 192 target states, 240 recipe rows and 48 ordinary-slot controls. It published 144 target notices and reused a single shortcut. All submissions stayed at zero. The incoming receipt is a fixture input.

Each value is ordered disabled / FluxUI / both. Full child CPU includes fixture setup and GC. Lua heap bytes cover the frozen owners and modeled frames. The separately timed 480-visit batch uses the same per-visit operations and ends with 482 tracked reagents across 2,880 intents with checksum `639486559`.

| Engine and workload | Action median ms | Child CPU median ms | Paused heap growth bytes | Post-GC heap bytes |
| --- | ---: | ---: | ---: | ---: |
| Lua 5.1, 48 visits | 0 / 3 / 6 | 0 / 15.625 / 31.250 | 0 / 718,071 / 1,347,982 | 52,425 / 643,632 / 1,223,083 |
| Lua 5.4, 48 visits | 0 / 3 / 5 | 15.625 / 15.625 / 15.625 | 0 / 542,039 / 1,014,662 | 43,189 / 398,631 / 897,785 |
| Lua 5.1, 480 visits | 0 / 29 / 58 | 0 / 31.250 / 78.125 | 0 / 7,170,423 / 13,462,630 | 52,426 / 643,633 / 1,223,084 |
| Lua 5.4, 480 visits | 0 / 24 / 51 | 0 / 31.250 / 62.500 | 0 / 5,411,543 / 10,134,410 | 43,190 / 398,632 / 897,786 |

The longer run resolves more of the CPU difference at the host's 15.625 ms accounting granularity. Both runs use the real bag and Enchanting owners, with modeled trade and widget APIs. The Classic paper-doll, shared unit-frame and craft Queue files are outside their frozen closure. Raw batches remain separate in `Flux-retail-trade-receipt-2026-12-06/load-state-samples.csv` and `amplified-samples.csv`. Exact work counts and identities are in `ledger-summary.json` and `frozen-source-manifest.json` in that directory. Native transactions, timing and matched client memory remain pending.

## Health label paints on unit events

The shared health painter reuses one stateless hide-text helper. The helper is private to the painter's scope, so the complete Lua 5.1 chunk stays within its local-variable limit. The event, label mode, visibility, anchor and opaque-value paths retain their existing owners.

Seven matched desktop pairs per shape and engine drove 2,600 rounds through the registered health callbacks for six unit tokens. Each process painted 15,600 health states. The helper reuse removed 609.375 KiB of paused allocation on Lua 5.1 and 487.500 KiB on Lua 5.4. Retained heap after GC and exact read, write, and visibility traces matched. Elapsed and whole-child CPU samples were mixed. A separate fixed-anchor-key trial provided no additional allocation reduction.

The installed unit-power visibility and vertical target suites passed on both engines, along with the exact installed full-module control and opaque event replay. Runtime SHA-256 changed from `3b9b061ff085822352611e25c3ce79e5dfe79c56bc54588e563e1709b166e7f7` to `abc0e5f6dc5ded035036ee79b6ad325d575ab569f87791fe473a5613b2f39fb9` at all five installed paths. Source proof, raw samples and test receipts are in `FluxUI-health-label-transients-20261206/archive-proof.json`, `pairs.csv` and `installed-results.json`. Native frame timing and taint remain pending.

## Craft readiness for tasks without dependencies

Readiness now checks membership directly for ordinary saved tasks with string IDs and no dependencies. It preserves the last matching saved task. The original task map still handles dependencies and legacy key or iterator cases. Controls verify duplicate IDs, in-place changes, unusual key identity, malformed keys and virtual prerequisite entries.

Five matched pairs per shape and engine exercised 100 public `Execution.GetReadyRestockCraft` requests against 42 accepted jobs. The ordinary case preserved 8,500 processing checks and 8,600 capacity checks, plus exact selected jobs, tasks, batches and statuses. No request submitted a craft. Separate two-request diagnostics reduced dependency map builds from 342 to zero for the ordinary and completed-history cases. The active-prerequisite control kept all 342 builds and its measured heap.

| Desktop metric | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| Ordinary readiness, action median ms | 22 to 22 | 17 to 15 |
| Ordinary readiness, paused heap growth KiB | 3,590.196 to 1,315.978 | 2,958.18 to 1,151.93 |
| Six-task history, action median ms | 41 to 37 | 32 to 27 |
| Active prerequisites, action median ms | 27 to 29 | 21 to 22 |

The guarded revision fixes the raw-key parity counterexample exposed by the earlier scratch candidate. It retains the measured heap improvement while the active-prerequisite action ranges overlap. The installed queue, execution, craft batch and target-manifest suites passed on both engines. Runtime SHA-256 changed from `385bd70ebd1c4654651c476e0a99a004f4bf2323e263bde71b80030eddae699b` to `4079356f7a4cebbeef033c1857f86be62494f92f387b39c507274900d7bd24b5` across all five paths. The current source and history checkpoint is `FluxLogistics-craft-readiness-source-history-2026-12-06-pe_qgp51`. Exact paired samples, map diagnostics and install receipts are in `FluxLogistics-guarded-craft-readiness-2026-12-06-udeiqk1b/raw.json`, `diagnostic-map-counts.json`, and `installed-results.json`. Native readiness timing remains pending.

### Questie overlay and quest timer refreshes

FluxUI now checks the live visibility of each pooled Questie zone overlay and the current native timer anchor before repeating those frame writes. Recycled lines still show or hide their click overlay. A timer whose point changes or gains an extra anchor is restored from live geometry. Questie wrapping, scroll-range recalculation, native tracker suppression, timer release and combat deferral continue through their existing paths.

Each Lua engine ran seven matched full-owner pairs for 2,200 Questie tracker updates with 72 pooled rows. In the settled case, 33,000 repeated overlay shows and 4,400 timer anchor writes fell to zero. Churn retained 1,100 overlay shows, 1,100 hides and 2,199 genuine timer moves. Both cases kept all 2,200 scroll rect refreshes and native tracker suppressions, together with the same geometry and scroll checksums. The model's paused heap includes its frame and anchor tables.

| Lua | Case | Action wall median ms, before to after | Range ms | Paused heap growth bytes |
| --- | --- | ---: | --- | ---: |
| 5.1 | Settled | 94 → 89 | 93–100 → 87–91 | 1,620,976 → 1,128,176 |
| 5.4 | Settled | 77 → 75 | 75–80 → 71–79 | 1,496,192 → 1,038,592 |
| 5.1 | Churn | 96 → 92 | 94–103 → 89–98 | 2,219,376 → 2,219,152 |
| 5.4 | Churn | 79 → 78 | 77–96 → 75–81 | 2,059,392 → 2,059,184 |

`Minimap/FluxQuestie.lua` SHA-256 `683e39e1597542d3c32e02f37e74efd579ea300857688a1f27e5266c6abba96c` → `1f5de5937c6419486e99fe841de6918334b5f6b963a2fdcfc848c9b822b8be73`. All five installed copies match. The expanded tracker smoke passed both engines and rejected the old repeated overlay path. The native tracker model also passed 73 checks per engine. Raw samples are in `FluxUI-questie-layout-2026-12-06/results.csv`. In-client Questie geometry, taint and timing remain pending. [Installed smoke](../Minimap/_tmp_questiesmoke.lua)

### XP and reputation progress formatting

The shared status owner reuses the already formatted XP progress line in its tooltip and reuses the two abbreviated reputation numbers for the label and tooltip. The watched-faction reads stay in order, including the modern one after `RepBar:Show()` which can see a synchronous faction switch. All changed branches eliminate two number formats per update. Stable updates keep the same work and issue zero display writes.

Seven pairs of 7,500 real registered events per engine and case kept exact labels, tooltip text, setter traces and native calls. This included 22,500 modern and 15,000 legacy watched-faction reads per applicable batch. XP, modern reputation and legacy reputation action wall medians were 51→48, 55→50 and 39→36 ms on Lua 5.1, and 47→43, 40→37 and 33→30 ms on Lua 5.4. Legacy child CPU medians were 62.500→46.875 and 46.875→31.250 ms. Other child CPU medians and every paused and retained heap median tied. The official click-routing fixture supplied 180 existing checks. Both installed-source controls passed.

`StatusBars/FluxStatusBar.lua` SHA-256 `6c1b6e0256081856fda0e64c39b524541e6d9aadc6d83a496b9e34dbf7d6c01e` → `077a7a0438de74b96e495c204fdbd02034c4f3d6b5929ad60d25f9240a990253`. All five installed copies match. Raw pairs and format counters are in `FluxUI-status-progress-format-20261206`. In-client rendering and timing remain pending.

### Anniversary Workbench quantity edits by addon load state

Three rotated triads per engine replayed 240 matched quantity intents through a populated Classic recipe preview. The selected FluxUI native profession catalogue warmed three recipes before measurement, then made zero native recipe or reagent reads and zero publications during these spinner edits. With both addons loaded, the real FluxLogistics button handlers settled 240 plan rebuilds and 240 quantity refreshes. The replay checked 480 graph cards, preserved the exact chosen output, craft count and owned material row at every step, and recorded zero crafts and zero queue renders. Each input tape ends at quantity one with two units of material demand.

| Lua | Addon state | Median action wall ms | Median child CPU ms | Paused Lua growth bytes | Post-GC Lua bytes | Post-GC child RSS bytes | Private commit bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 5.1 | Disabled | 0 | 0 | 0 | 56,785 | 4,415,488 | 798,720 |
| 5.1 | FluxUI | 0 | 15.625 | 0 | 64,150 | 5,070,848 | 1,417,216 |
| 5.1 | Both | 62 | 93.75 | 12,070,030 | 3,080,017 | 21,856,256 | 18,571,264 |
| 5.4 | Disabled | 0 | 15.625 | 0 | 46,396 | 4,444,160 | 753,664 |
| 5.4 | FluxUI | 0 | 0 | 0 | 55,267 | 4,886,528 | 1,179,648 |
| 5.4 | Both | 52 | 93.75 | 10,749,336 | 2,590,547 | 19,996,672 | 16,760,832 |

The replay now forwards both the live plan and its pricing and inventory context. Every combined-arm edit asserts that the context reaches the Workbench. This rerun supersedes the earlier capture whose wrapper forwarded the plan alone. CPU includes fixture setup and the sampling exchange. The runner reads current RSS, peak RSS and private commit from the individual Lua child's process handle at its post-GC pause. Peak and current RSS medians coincide here. The exact 30-file closure, variant metadata and raw samples are in `Flux-classic-workbench-context-restored-2026-12-06/identities.json`, `ledger-summary.json` and `load-state-samples.csv`. This local Anniversary-shaped comparison measures modeled owners. Native addon attribution and actual WoW memory remain pending.

### Account Stock quantity picker and order holds

The Account Stock picker now groups holds for the selected item by source once after taking the live stock and expiry reads. Preview reads skip building and sorting allocation groups. Submission still runs its original ordered allocation and preserves the exact quantities, reservations and source routes. Plain saved rows use the indexed path. Metatable-backed journals and rows and live Warband availability checks retain the existing iteration. Older scalar rows remain ignored.

Five matched pairs per engine ran 140 actual picker refreshes. The dense fixture used 34 additional characters and a populated order journal. Diagnostic probes saw 24,254 → 58 journal open checks over two dense queries and 2 → 0 preview allocation sorts. Paused Lua heap growth in the dense case was 24,053.71 → 23,230.13 KiB on Lua 5.1 and 18,028.94 → 17,498.47 KiB on Lua 5.4. Sparse and fallback controls cover narrower workloads and legacy data.

| Scenario | Lua 5.1 action wall median ms | Lua 5.4 action wall median ms |
| --- | ---: | ---: |
| Dense journal | 343 → 106 | 263 → 85 |
| Dense with older scalar rows | 349 → 106 | 274 → 86 |
| Explicit location filter | 225 → 102 | 180 → 84 |
| Smaller populated journal | 44 → 33 | 36 → 28 |
| Empty journal | 106 → 104 | 86 → 83 |
| Sparse ledger | 4 → 4 | 4 → 4 |
| Warband provider fallback | 344 → 343 | 266 → 264 |

The actual quantity UI and request suites preserved bounds, selected location, pending amounts and exact submit order. Additional controls cover the mail expiry boundary, external holds, combined and explicit storage scopes, provider and saved-journal changes, malformed entries and the Warband availability callback. Five installed focused suites passed each Lua engine. `NetworkOrders.lua` SHA-256 `c02d949a8c663321228c53bff0e5e579d302b87e2ccf7e42db49d297b108798d` → `aa56b4f93861e374e62a93972ef2ac7a6467cfd7ef42f9cb55c31eec558ccf4e` and regression SHA-256 `181ecde5d3f22d71c8e2e2331004758c9f14b8d1a059795068c6b4fc2a130618` match the installed sources. Source identity was verified at all five client paths. Raw samples, checks and traces are in `FluxLogistics-final-account-quantity-2026-12-06-ssjhiz_o`. Native client timing and memory remain pending.

### Workbench quantity previews and reserved offers

Preview reservation totals now use Queue's existing requirement admission predicate. Open jobs without a reserved offer still count toward ordinary stock and queue operations. They skip purchase-remaining calculation and display-row allocation when the preview only needs the quantities held against specific offers. Existing replacement-job exclusions, live offer quantities and actor scope remain in use.

Five matched pairs and a separate counter pair per case used 240 Workbench spinner edits. With 36 accepted jobs, including six holds, purchase-remaining projections fell from 8,640 to 1,440. With zero holds they fell to zero. The same calls stayed in place for all 36 rows when every job reserved an offer. The preview checks the current shared offer across alternating available quantities during the sequence, verifies the full live plan context and checks 480 graph cards, with zero submissions.

| Engine | Case | Action wall median ms | Paused Lua heap growth bytes |
| --- | --- | ---: | ---: |
| Lua 5.1 | mixed | 82 → 78 | 19,064,902 → 13,781,062 |
| Lua 5.1 | no-holds | 82 → 77 | 19,055,302 → 12,726,982 |
| Lua 5.1 | empty | 70 → 69 | 12,727,063 → 12,727,063 |
| Lua 5.1 | all-holds | 84 → 85 | 19,064,902 → 19,064,902 |
| Lua 5.4 | mixed | 70 → 65 | 16,374,823 → 12,991,783 |
| Lua 5.4 | no-holds | 68 → 63 | 16,369,063 → 12,321,703 |
| Lua 5.4 | empty | 59 → 58 | 12,320,981 → 12,320,981 |
| Lua 5.4 | all-holds | 70 → 68 | 16,374,823 → 16,374,823 |

`FluxCraft/Logistics.lua` SHA-256 `7dc9c2b33cbc30ec3c64c1ded1b8da9ca4a90eb32bd36cb0f4c3494eee502ae5` → `9fdf5eff32e6e37777fc90fa3f56ecd3b76b83f26788ed9a1c95fd14d0c68ad3`. Exact changes and raw samples are in `FluxLogistics-workbench-offer-reservations-2026-12-06`. Both installed Lua test runs exercise Logistics, the queue, the planner and the Workbench. All five client source paths were verified. Native timing remains pending.

### Forever Group Finder toggle readiness

Forever's global Group Finder toggle now delegates directly to the existing owner and uses its handled result to select the native fallback. Warm callback panel reads fell from four to two, successful cold callback reads from six to four, and the direct microbutton and unavailable fallback counts stayed the same. The native panel loading, show and hide calls, gamepad ownership, exact fallback argument and return tuples, and no-loader and partial-provider controls matched on both engines. Temporary and retained Lua measurements matched.

Seven pairs of 100,000 warm callbacks measured 41 → 35 ms on Lua 5.1 and 35 → 31 ms on Lua 5.4. Separate forced cold batches measured 87 → 83 and 77 → 73 ms across 80,000 modeled events. The amplified callbacks measure the Lua wrapper with modeled native methods. The installed owner passed 15 existing LFG status checks and the explicit fallback cases on each engine. Native panel open time and input remain pending.

`MicroMenu/FluxLFGMicroButton.lua` SHA-256 `d126b72f12fe6525e2cf7978275e43191c35d7da9fd1564657471f920ab39e82` → `9964ae7c917321250e85cff46d9e952e15ca142e12579beabc2480ddbfd923f9`. All five installation paths match and the changed path is gated to Forever. Raw pairs and controls are in `FluxUI-forever-lfg-toggle-20261206`.

### Workbench graph stock actor projection

The Workbench graph and saved craft tooltip build their stock actor projection with a shared actor merge helper and skip empty craft and child iterators. Conflicts still suppress stock attribution until a child provides its own actor. Live task edits, remote actor assignment and the existing local and recorded stock provider paths were exercised by regression controls. Two diagnostic 97-node projections still visit 194 nodes. Plain graphs skip 194 merge calls, while mixed graphs reduce 206 to 48.

| Engine | Scenario | Action wall median ms | Paused Lua heap growth KiB |
| --- | --- | ---: | ---: |
| Lua 5.1 | plain | 42 → 40 | 11,743.626 → 9,703.782 |
| Lua 5.1 | mixed | 44 → 42 | 12,213.939 → 10,186.595 |
| Lua 5.1 | sparse | 5 → 5 | 1,086.174 → 1,011.955 |
| Lua 5.1 | snapshot | 17 → 14 | 17,334.609 → 15,307.266 |
| Lua 5.4 | plain | 34 → 31 | 8,775.829 → 6,953.173 |
| Lua 5.4 | mixed | 35 → 32 | 9,228.954 → 7,417.235 |
| Lua 5.4 | sparse | 4 → 5 | 869.158 → 802.752 |
| Lua 5.4 | snapshot | 14 → 11 | 11,846.984 → 10,035.266 |

`FluxCraft/Graph.lua` SHA-256 `ed344e2935051b73edffb948f261411f6a7a1708818753bb30f1ed96c47601fc` → `976db968ebc54c88767334a3ad41ac063f6aa90f6dbd62443f81233349f1b098`. The expanded `Tests/craft_output_graph_test.lua` SHA-256 is `2378e3aeef0bd519ceabaa0d69ac23016a6a61c86619b0fb0630ea39998fdf32`. Installed graph, crafting queue, craft batch and TOC checks passed on both engines. The source matches five client paths. Raw pairs and exact projection traces are in `FluxLogistics-graph-stock-actors-2026-12-06-5l94sqxv`. Native graph timing and visual checks remain pending.

### Anniversary linked profession idle by addon load state

Three below-normal children per engine and state replayed a stationary linked profession view for 60 logical seconds. Another three per state replayed 600 logical seconds in a separate batch. FluxUI retained its three warm profession catalogue records and performed zero idle native catalogue scans or publications. The visible FluxLogistics requirement watcher ran 80 or 800 times. It checked the required tool at each callback and made two linked recipe-info and two item-link reads per callback. The stable tape caused zero labels, reagents or rows to refresh, and preserved the selected directory row and details. Tool changes correctly updated the label and hiding the view canceled the watcher in the setup controls.

Each cell gives addons disabled / FluxUI / both. Lua heap, RSS and private memory are bytes. CPU includes fixture setup and the memory sample synchronization. The 600-second case replays a larger number of ticks with collection paused during that batch.

| Logical seconds | Engine | Action wall ms | Child CPU ms | Post-GC Lua heap | Post-GC child RSS | Private commit |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 60 | Lua 5.1 | 0 / 1 / 3 | 0 / 31.25 / 62.5 | 66,720 / 294,519 / 3,763,544 | 4,444,160 / 5,206,016 / 10,858,496 | 827,392 / 1,552,384 / 7,213,056 |
| 60 | Lua 5.4 | 0 / 1 / 2 | 0 / 15.625 / 46.875 | 55,386 / 254,450 / 3,145,647 | 4,460,544 / 4,911,104 / 8,945,664 | 782,336 / 1,191,936 / 5,226,496 |
| 600 | Lua 5.1 | 1 / 5 / 27 | 0 / 15.625 / 78.125 | 66,721 / 294,520 / 3,763,545 | 4,444,160 / 5,201,920 / 12,619,776 | 815,104 / 1,556,480 / 9,048,064 |
| 600 | Lua 5.4 | 1 / 4 / 21 | 0 / 15.625 / 62.5 | 55,387 / 254,451 / 3,145,648 | 4,472,832 / 4,915,200 / 10,543,104 | 778,240 / 1,187,840 / 6,819,840 |

The 27-file source closure, two input receipts and raw samples are in `Flux-anniversary-linked-idle-2026-12-06`. The controls isolate the modeled linked profession watcher and catalogue. Native WoW idle CPU and RAM remain pending.

### Cold inventory startup across five client families

Ninety fresh child processes replayed the same login and world events with 24 carried items and 24 persisted profession recipes. Retail, Forever, Classic progression, Classic Era and Anniversary each had three rotated triads on both engines. Both FluxUI arms performed one HUD preparation and one deferred Inventory start, read 128 container slots and preserved all 24 recipe records. The combined arm migrated the saved state, bound to the same live inventory facade once, read back 24 carried items, and performed two catalogue refreshes while the profession window stayed closed.

Each cell gives owners disabled / FluxUI / both. Whole-child CPU includes fixture setup and sampling. The memory columns report bytes after Lua collection.

| Client shape | Lua | Startup action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Retail | 5.1 | 0 / 11 / 56 | 0 / 15.625 / 62.5 | 99,801 / 1,050,674 / 4,228,626 | 4,517,888 / 6,610,944 / 11,980,800 | 864,256 / 2,961,408 / 8,343,552 |
| Retail | 5.4 | 0 / 10 / 47 | 15.625 / 15.625 / 46.875 | 81,265 / 660,443 / 3,361,961 | 4,497,408 / 5,890,048 / 9,203,712 | 806,912 / 2,158,592 / 5,476,352 |
| Forever | 5.1 | 0 / 11 / 53 | 15.625 / 15.625 / 46.875 | 99,801 / 1,050,569 / 4,228,490 | 4,513,792 / 6,606,848 / 11,960,320 | 860,160 / 2,957,312 / 8,318,976 |
| Forever | 5.4 | 0 / 9 / 45 | 0 / 31.25 / 46.875 | 81,265 / 660,338 / 3,361,825 | 4,497,408 / 5,844,992 / 9,183,232 | 811,008 / 2,113,536 / 5,459,968 |
| Classic progression | 5.1 | 0 / 11 / 54 | 0 / 15.625 / 62.5 | 99,801 / 1,052,299 / 4,230,450 | 4,517,888 / 6,676,480 / 11,972,608 | 860,160 / 3,026,944 / 8,331,264 |
| Classic progression | 5.4 | 0 / 10 / 45 | 0 / 15.625 / 46.875 | 81,265 / 661,534 / 3,363,250 | 4,497,408 / 5,816,320 / 9,199,616 | 811,008 / 2,084,864 / 5,472,256 |
| Classic Era | 5.1 | 0 / 11 / 53 | 0 / 15.625 / 62.5 | 99,801 / 1,052,285 / 4,231,716 | 4,513,792 / 6,664,192 / 11,919,360 | 860,160 / 3,014,656 / 8,282,112 |
| Classic Era | 5.4 | 0 / 9 / 43 | 0 / 15.625 / 46.875 | 81,265 / 661,520 / 3,364,004 | 4,497,408 / 5,869,568 / 9,240,576 | 815,104 / 2,146,304 / 5,517,312 |
| Anniversary | 5.1 | 0 / 11 / 53 | 0 / 15.625 / 78.125 | 99,801 / 1,052,285 / 4,231,716 | 4,517,888 / 6,676,480 / 11,964,416 | 860,160 / 3,026,944 / 8,327,168 |
| Anniversary | 5.4 | 0 / 9 / 43 | 15.625 / 15.625 / 46.875 | 81,265 / 661,520 / 3,364,004 | 4,501,504 / 5,853,184 / 9,211,904 | 815,104 / 2,129,920 / 5,484,544 |

Loading the selected Lua modules accounted for most action wall time. In a separate instrumented batch of 25 combined startups per engine, average compile times for companion `UI.lua`, `Logistics.lua` and `Queue.lua` were 9.52, 6.76 and 4.60 ms on Lua 5.1 and 7.12, 6.16 and 3.36 ms on Lua 5.4. The interpreter clocks include filesystem reads. The main 90-child split runs without that profiling. The 38-file owner and fixture freeze, 45 timing input identities, module attribution and individual process samples are in `Flux-cold-inventory-five-clients-2026-12-06`. Native client startup and actual WoW memory remain pending.

### Additional archived Forever background capture

The latest saved Forever probe export has three `dec5-idle` records and 18 other records. Every readable capture has both addons loaded. The latest `sprucedale` run is a controlled resize with native profiler settings recorded. The analyzer matched its probe to the existing host CSV by run ID and build and verified the background client area's 1,890 × 993 → 1,872 × 984 → 1,890 × 993 sequence. The verified interior host window had 15 samples over 13.99 seconds, averaged 2.47 logical cores, and ended at 8,088,408,064 private bytes after an observed peak of 8,487,251,968 bytes.

The 16-second probe recorded p95 of at least 9 ms and a longest frame of 308 ms. FluxUI's sampled Lua allocation went from 109,510,967 to 198,727,978 bytes. FluxLogistics had 8,653,699 bytes at both endpoints. These are endpoint observations in an archived resize, with a single combined-enabled state. The original host capture, probe digest and reanalysis are recorded separately from the current desktop startup triads. See `archived-forever-sprucedale-receipt.json` in `Flux-cold-inventory-five-clients-2026-12-06`.

### Mailbox reconciliation order projection

FluxLogistics now builds mailbox order views only for open shipments where the active character is a participant. The scoped list still uses the shared view code and the existing sorted cursor. `InspectMail` retains its authoritative reference, role, send-lock, expiry and receipt checks. Older providers can keep using `GetOpen`. Warband availability probes, dynamic rows and legacy noncanonical IDs retain the full original projection.

Five matched pairs per engine ran 80 actual mailbox reconciliations. The dense scenario held 240 open orders and 11 relevant shipments. Two traced dense calls now build 22 views down from 480. The small scenario holds ten orders and preserves its exact eligible reference sequence. Negative, send-lock, mid-call actor and duplicate-ID controls matched. Native-shaped provider calls and the arrival and expiry tape also matched.

| Engine | Scenario | Action wall median ms | Paused Lua heap growth KiB |
| --- | --- | ---: | ---: |
| Lua 5.1 | dense | 581 → 38 | 193,137.084 → 9,908.959 |
| Lua 5.1 | noMatch | 546 → 6 | 192,078.334 → 82.928 |
| Lua 5.1 | sparse | 26 → 10 | 8,487.084 → 2,913.959 |
| Lua 5.1 | legacy | 549 → 571 | 193,192.084 → 193,192.084 |
| Lua 5.1 | warband | 540 → 547 | 193,137.084 → 193,137.084 |
| Lua 5.1 | closed | 0 → 0 | 0 → 0 |
| Lua 5.4 | dense | 500 → 31 | 136,047.147 → 6,963.396 |
| Lua 5.4 | noMatch | 486 → 5 | 135,337.772 → 71.678 |
| Lua 5.4 | sparse | 22 → 9 | 5,989.021 → 2,060.271 |
| Lua 5.4 | legacy | 480 → 478 | 136,081.522 → 136,081.522 |
| Lua 5.4 | warband | 488 → 484 | 136,047.147 → 136,047.147 |
| Lua 5.4 | closed | 0 → 0 | 0.125 → 0.125 |

The dense Lua 5.1 candidate timing range was 35–207 ms with four samples at or below 41 ms. Its historical duplicate-ID fallback moved from 549 to 571 ms on that engine with overlapping ranges and exact legacy order. These figures are for 80 offline calls with collection paused. They preserve the provider and shipment results.

`FluxCraft/NetworkOrders.lua` SHA-256 `aa56b4f93861e374e62a93972ef2ac7a6467cfd7ef42f9cb55c31eec558ccf4e` → `274d3a1b251546f594128876c6837e28f8839586fef012f4cbcdc0e3e163ae0a`. `FluxCraft/NetworkFollowup.lua` SHA-256 `bf21bd7ddb310764411dc35ad45b73ffd8a881157ea4896e90d8f4fe29e701f3` → `cb88b32cae2d54c672a9a39c527d6f6eecdb7bfa97e46bf1a43f8c499630597f`. Both source identities match all five installed client paths. The selected files, Git history and settings metadata were checkpointed under `FluxLogistics-mailbox-reconcile-source-history-2026-12-06-59g8i_80`. Seven installed test suites passed on both engines. Matched samples, allocation diagnostics and the ownership sidecar are in `FluxLogistics-mailbox-reconcile-2026-12-06-u_69gbnw`. Native mail timing remains pending.

### Forever auction sale and receipt by addon load state

Three rotated triads per engine replayed 16 sales from 48 listings, with the same 60 stimulus and clock intents. FluxUI verified all 32 surviving listings in order and tracked 899,840 provisional copper and 902,800 paid copper. Both loaded FluxUI states performed 816 indexed listing reads, 17 scans and 17 publications. The companion corrected 16 provisional chat lines and verified the final 16 unique payouts after a repeated inbox scan. The receipt sequence made zero native auction requests in the modeled callback schedule.

Each cell gives owners disabled / FluxUI / both. Byte columns show post-GC values. Whole-child CPU includes setup and the post-GC handshake, and its ranges overlap.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | --- | --- | --- | --- |
| 5.1 | 0 / 8 / 11 | 0 / 15.625 / 15.625 | 118,475 / 349,289 / 764,399 | 4,513,792 / 7,176,192 / 8,024,064 | 876,544 / 3,788,800 / 4,513,792 |
| 5.4 | 0 / 6 / 9 | 0 / 0 / 15.625 | 91,693 / 286,660 / 603,307 | 4,521,984 / 6,393,856 / 7,208,960 | 815,104 / 2,777,088 / 3,588,096 |

The ten-file selected owner and fixture freeze matched its installed files after all 18 samples. Exact code and raw CPU, heap and receipt counters are in `Flux-forever-seller-receipt-2026-12-06`. Native Auction House latency and process memory remain pending.

### Binding browser collapsed groups and All filter

FluxUI skips sorting groups whose entries stay collapsed and skips binding status checks when the All filter already admits the entry. Expanded groups still sort before layout and draw live keys. The second pass handles an entry group that opens during layout. It keeps the same nested flyout counts, row order and indentation, visible text and icon assignment.

Five matched pairs used a warmed pane with 402 catalogue entries and 58 saved bindings. The replay uses the real browser, action identity, binding database, placement and grouping code. The catalogue inputs and native frames are modeled. One collapsed Key refresh eliminated 5,260 action UID lookups, 928,290 strict action key queries and 3,848 placement format calls. These are Lua operations and the relevant native key and spell probes were zero in both arms. Every trace matched and collection afterward left the same heap deltas for each mode.

| Engine | Scenario | Refreshes per timed batch | Action wall median ms | Paused Lua heap growth KiB |
| --- | --- | ---: | ---: | ---: |
| Lua 5.1 | Key, all collapsed | 2 | 985 → 1 | 2,660.43 → 88.328 |
| Lua 5.1 | Key, one expanded | 2 | 1,005 → 255 | 3,577.971 → 1,749.657 |
| Lua 5.1 | Default ABC, all collapsed | 10 | 389 → 3 | 1,456.855 → 440.391 |
| Lua 5.1 | ABC, all expanded | 4 | 453 → 306 | 8,246.133 → 7,872.008 |
| Lua 5.1 | Search, one expanded | 4 | 604 → 244 | 2,229.144 → 1,306.582 |
| Lua 5.4 | Key, all collapsed | 2 | 570 → 1 | 3,082.625 → 76.656 |
| Lua 5.4 | Key, one expanded | 2 | 592 → 153 | 3,749.068 → 1,642.466 |
| Lua 5.4 | Default ABC, all collapsed | 10 | 225 → 2 | 1,388.819 → 381.781 |
| Lua 5.4 | ABC, all expanded | 4 | 271 → 186 | 6,069.109 → 5,691.66 |
| Lua 5.4 | Search, one expanded | 4 | 366 → 147 | 2,292.544 → 1,254.993 |

`Binding/UI/Browser/Core.lua` SHA-256 `bee75c6bc8fa26fbf2c95048ec77b78e3b2aa193f329c6096e8e382b702af0e5` → `f5546bcdffa55d5a2353563fe09cfc10ec46c1bd9b451b8564f831055b1cba87`. All five installed client copies match. Both Lua engines passed the actual Browser controls, nested Extra flyout, catalogue membership, binding roadmap, respec, binding mode and spellbook eligibility. The separate hover modifier fixture also passed on both engines with Lua 5.1 environment compatibility supplied by the temporary runner. Native input, taint and window timing remain pending. Raw timings, owner identities and rendered traces are in `FluxUI-binding-visible-work-20261206`.

### Binding browser open group key sorting and search

The expanded Key sort now resolves a row's live sort label at most once per sort. The existing Extra button priority, unbound comparison and name tie-break remain active. Each later sort resolves the current labels, and row paint still reads live binding status. Search checks the visible name before reading the subtitle, and checks bar slots if neither text label matches. Name, subtitle and bar-slot controls all passed.

Five matched pairs used a warmed pane with 402 catalogue entries and 58 saved bindings and matched full owner, grouping, layout and widget traces. The labelled input catalogue and native frames are modeled. During one all-expanded Key refresh, the existing owner did 5,662 DB action lookups. The candidate kept 1,206. For search the baseline, sort-only and combined arms made 664, 477 and 378, respectively. All compared native key and spell read counts matched.

| Engine | Scenario | Refreshes per timed batch | Action wall median ms | Paused Lua heap growth KiB |
| --- | --- | ---: | ---: | ---: |
| Lua 5.1 | Key, one expanded | 2 | 259 → 55 | 1,749.657 → 1,100.001 |
| Lua 5.1 | Key, all expanded | 2 | 1,051 → 227 | 6,274.815 → 4,210.69 |
| Lua 5.1 | Search, one expanded | 4 | 245 → 140 | 1,306.582 → 975.236 |
| Lua 5.1 | ABC, all expanded | 2 | 151 → 154 | 3,966.555 → 3,967.023 |
| Lua 5.1 | Key, all collapsed | 20 | 5 → 5 | 880.469 → 880.469 |
| Lua 5.4 | Key, one expanded | 2 | 153 → 33 | 1,642.466 → 836.364 |
| Lua 5.4 | Key, all expanded | 2 | 622 → 138 | 5,634.935 → 3,122.299 |
| Lua 5.4 | Search, one expanded | 4 | 148 → 84 | 1,254.993 → 853.954 |
| Lua 5.4 | ABC, all expanded | 2 | 93 → 93 | 2,876.732 → 2,877.201 |
| Lua 5.4 | Key, all collapsed | 20 | 4 → 4 | 763.188 → 763.188 |

`Binding/UI/Browser/Core.lua` SHA-256 `f5546bcdffa55d5a2353563fe09cfc10ec46c1bd9b451b8564f831055b1cba87` → `d6501b19990c2cdd9b8d574b471f96d0bcde7eb149343ad1002df03537b6f882`. The fresh source and history checkpoint, settings metadata, 110 timed child samples, diagnostic counts and exact row traces are in `FluxUI-binding-key-sort-and-search-2026-12-06`. The installed browser, nested Extra flyout, catalogue membership, binding roadmap, respec, binding mode and spellbook eligibility passed both engines. All five client paths match the candidate. Live panel timing, input and taint remain pending.

### Personal bank pickup quote reuse for unavailable offers

FluxLogistics personal-bank pickup planning stops querying alternate auction and mailbox sources for an item after that same planning pass has cached an unavailable bank offer. The first requirement still uses its existing source and provider order. A later refresh checks the bank again, and all qualified-offer rows keep their live quote and receipt checks. The focused case verifies that newly visible bank stock appears on the next refresh and that exhausted eligible offers still run through the same quote path.

Five matched pairs used the real pickup owner. The mixed tape had 24 accepted recipe jobs sharing four reagents, one qualified bank item and one observed mail offer. The result rows and stock reads matched. Auction, mail and quote-state checks fell independently from 96 to 27 per plan. Queue projections fell from 97 to 28. The fully qualified control kept all 32 quote observations.

| Engine | Scenario | Action wall median ms per plan | Paused Lua heap growth KiB per plan | Auction-need checks per plan |
| --- | --- | ---: | ---: | ---: |
| Lua 5.1 | mixed | 11.067 → 3.333 | 7,964.097 → 2,295.315 | 96 → 27 |
| Lua 5.1 | sparse | 0.195 → 0.141 | 90.593 → 60.921 | 8 → 5 |
| Lua 5.1 | qualified | 1.625 → 1.625 | 992.827 → 992.827 | 32 → 32 |
| Lua 5.4 | mixed | 8.733 → 2.6 | 5,109.25 → 1,477.761 | 96 → 27 |
| Lua 5.4 | sparse | 0.168 → 0.118 | 63.864 → 44.528 | 8 → 5 |
| Lua 5.4 | qualified | 1.375 → 1.375 | 707.283 → 707.283 | 32 → 32 |

`FluxCraft/Logistics.lua` SHA-256 `9fdf5eff32e6e37777fc90fa3f56ecd3b76b83f26788ed9a1c95fd14d0c68ad3` → `c15928c3891a181ca64131682234e8e2488c87d071b48a17c85fe66cd824cb78`. The focused installed regression SHA-256 is `fff87ce61b3f7375930a4961eab7c256c32adafdb01c3562b8e86b4518395efe`. The exact selected sources and complete Git history were checkpointed under `FluxLogistics-bank-plan-source-history-2026-12-06-los58rna`. Both Lua engines passed the installed Logistics, Queue, acquisition, procurement and TOC suites. The optimized owner matches all five installed paths. Raw samples are in `FluxLogistics-bank-plan-audit-2026-12-06-b4gttk24`. Native pickup timing remains pending.

### Stock damage meter entry Details ownership probe

FluxUI tests for the Details provider table before asking the client for the named addon's loaded state. The named-addon check stays in place whenever the table exists. Both engines passed provider arrival, removal, stale globals, error paths, combat and opaque row data. Normal keyboard and gamepad controls retain 20 paints, 40 color writes, 20 bar texture writes and zero warm font writes per 20-row batch. Named probes fall from 20 to zero in the same batch. Warm heap measurements match.

The table reports separate amplified batches of actual session and spell-source entry post-hooks. The stale-provider case retains the Lua 5.1 12 ms elapsed increase across 200,000 callbacks with equal median whole-child CPU. Native frame-time benefit remains pending.

| Engine | Shape | Callbacks per sample | Action wall median ms | Whole-child CPU median ms | Named addon queries |
| --- | --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | keyboard | 500000 | 1,302 → 1,227 | 1,296.875 → 1,218.75 | 500,000 → 0 |
| Lua 5.1 | gamepad | 500000 | 1,312 → 1,245 | 1,312.5 → 1,250 | 500,000 → 0 |
| Lua 5.1 | stale | 200000 | 515 → 527 | 531.25 → 531.25 | 200,000 → 200,000 |
| Lua 5.4 | keyboard | 500000 | 1,073 → 970 | 1,078.125 → 984.375 | 500,000 → 0 |
| Lua 5.4 | gamepad | 500000 | 1,075 → 997 | 1,078.125 → 1,000 | 500,000 → 0 |
| Lua 5.4 | stale | 200000 | 432 → 434 | 437.5 → 437.5 | 200,000 → 200,000 |

`Battlezonemap/FluxMeterLayout.lua` SHA-256 `79a114542f21c2a2b6a87ca6d474f7db1396cff4e94196b0331b0ca371622307` → `1c26ca9937838342d708dce446659514c8a21917ddff4c2ec456ea148279a75e`. All five client files match the installed source. Raw samples, suite output and exact source identities are in `FluxUI-native-meter-entry-owner-20261206`.

### Mists Jewelcrafting discovery by addon load state

Three rotated triads per engine replayed a post-research discovery in the installed Mists Classic 5.5.4.70631 build shape. The same three notification and input steps expose 195 rows, from a 64-row warm book to 65 learned recipes. The two loaded FluxUI states each read 195 recipe, item and reagent records and publish three times. With both addons loaded, FluxLogistics retains the original research output and the new synthetic recipe, makes two catalogue refreshes, samples one stored output and revalidates the Queue once. Its selected Native Classic path makes zero reads of FluxUI's recipe cache. The duplicate update leaves the same research and discovery rows.

The table shows selected owners disabled / FluxUI / both. Whole child CPU includes fixture preparation and the memory sample. Both absolute Lua heap and Windows working set and private commit are byte counts.

| Lua | Action wall ms | Whole-child CPU ms | Post-GC Lua heap | Post-GC child RSS | Private commit |
| --- | --- | --- | --- | --- | --- |
| 5.1 | 0 / 1 / 8 | 0 / 15.625 / 46.875 | 123,088 / 416,091 / 2,642,620 | 4,534,272 / 5,660,672 / 10,133,504 | 892,928 / 2,019,328 / 6,561,792 |
| 5.4 | 0 / 1 / 7 | 0 / 15.625 / 46.875 | 100,946 / 342,483 / 2,101,824 | 4,538,368 / 5,259,264 / 8,138,752 | 831,488 / 1,536,000 / 4,395,008 |

The installed build and all 16 frozen source and fixture files were verified after the replay. A separate 71089 fixture run has matching operation counts and a separate timing receipt. The installed-build samples, ownership traces and verification are in `Flux-mists-jewelcraft-discovery-installed-70631-2026-12-06`. Native spell actions and actual notification ordering remain pending.

### Binding lookups for an exact bar slot

The binding database now matches the requested bar slot before running the action and rank match for ordinary numeric-keyed saved rows. It returns the smallest matching binding UID, which preserves the original UID ordering when a slot has more than one eligible row. Chord lookups and legacy string UIDs and dynamic rows keep the sorted lookup. The next call reads the current document and slot assignments. No index survives the lookup.

Five matched pairs used a warmed pane with 402 catalogue entries and 58 saved bindings. The replay compares the exact currently installed browser against the optimized database. One all-expanded Key refresh kept all 342 exact place lookups, reduced complete action UID scans from 1,206 to 864, and reduced the strict action identity calls from 213,174 to 153,819. The 24 focused checks per engine covered rank-sync aliases with live spell-name reads, public chord lookup, UID order, profile switching, in-place changes, string UIDs and protected metatables. Browser output and nested flyouts matched.

| Engine | Scenario | Refreshes per timed batch | Action wall median ms | Paused Lua heap growth KiB |
| --- | --- | ---: | ---: | ---: |
| Lua 5.1 | Key, one expanded without exact placements | 2 | 56 → 55 | 1,100.001 → 1,100.001 |
| Lua 5.1 | Key, all expanded | 2 | 230 → 178 | 4,210.69 → 4,166.347 |
| Lua 5.1 | Search, one expanded | 4 | 142 → 117 | 975.236 → 951.924 |
| Lua 5.1 | ABC, all expanded | 2 | 154 → 122 | 3,967.023 → 3,937.461 |
| Lua 5.1 | Key, all collapsed | 20 | 5 → 5 | 880.469 → 880.469 |
| Lua 5.4 | Key, one expanded without exact placements | 2 | 33 → 33 | 836.364 → 836.364 |
| Lua 5.4 | Key, all expanded | 2 | 139 → 111 | 3,122.299 → 3,083.299 |
| Lua 5.4 | Search, one expanded | 4 | 86 → 72 | 853.954 → 833.454 |
| Lua 5.4 | ABC, all expanded | 2 | 93 → 77 | 2,877.201 → 2,851.201 |
| Lua 5.4 | Key, all collapsed | 20 | 4 → 4 | 763.188 → 763.188 |

`Binding/Core/DB.lua` SHA-256 `3dd80cc0ab32711c0fd4af2d063dac616a77a035ad8ee0d8bcc7181fb648522a` → `82db507a486cfee9ee1fcbc6208c6e27f948405870b4e554d37d4c773890d825`. All five installed copies match. The exact archived baseline source, 100 timed child samples, diagnostic counts and exact row traces are linked by the source identities in `FluxUI-binding-exact-placement-2026-12-06`. Native window timing and rendering remain pending.

### Auction Shopping mail matching by item and character

FluxLogistics asks the existing queue projection to admit the current item and effective character before building incoming-mail match candidates. The original auction eligibility, receipt attribution and job ordering checks still run for eligible candidates. The batch check verifies equal receipt baselines credit the earlier job, excludes a foreign character and retains the original interleaved mailbox and coverage reads. It passes with reversed input list order.

Five matched pairs per tested shape used the live Shopping pane wheel callback and 34 accepted shortages across 24 items in the populated case. Queue projection rows fell from 850 to 68 per wheel event, and purchase-remaining reads from 1,088 to 306. The same 24 mail and 24 owner coverage reads remained and visible rows, selection and budget matched. The related-item control has slightly higher temporary allocation and overlapping timing ranges. Each tested window issued zero purchases.

| Engine | Scenario | Action wall median ms per wheel event | Paused Lua heap growth KiB per wheel event | Projected queue rows per wheel event |
| --- | --- | ---: | ---: | ---: |
| Lua 5.1 | forever mixed | 1.375 → 0.844 | 729.328 → 171.421 | 850 → 68 |
| Lua 5.1 | classic mixed | 1.375 → 0.844 | 729.327 → 171.419 | 850 → 68 |
| Lua 5.1 | forever single | 0.096 → 0.092 | 16.082 → 14.942 | 6 → 4 |
| Lua 5.1 | forever same | 0.354 → 0.375 | 80.795 → 80.928 | 48 → 48 |
| Lua 5.4 | forever mixed | 1.062 → 0.656 | 505.237 → 148.83 | 850 → 68 |
| Lua 5.4 | classic mixed | 1.094 → 0.688 | 505.316 → 148.831 | 850 → 68 |
| Lua 5.4 | forever single | 0.079 → 0.079 | 13.607 → 12.966 | 6 → 4 |
| Lua 5.4 | forever same | 0.271 → 0.25 | 74.812 → 74.937 | 48 → 48 |

`FluxCraft/Logistics.lua` SHA-256 `c15928c3891a181ca64131682234e8e2488c87d071b48a17c85fe66cd824cb78` → `dea857821fe01c01d50e94e70671a0684b7a1cb5b59788055583faecd466b633`. The installed Shopping regression SHA-256 is `1951f52e380198ebd5fff2b7e92c9b16129151b2b73e6424485dcb4854673809`. The exact selected sources and complete Git history were checkpointed under `FluxLogistics-auction-mail-match-source-history-2026-12-06-25onrw5w`. Shopping, Logistics, procurement, queue and TOC passed on both engines. All five installed owner paths match. Raw and exact visible traces are in `FluxLogistics-auction-mail-match-audit-2026-12-06-qfpbzn1g`. Live auction timing remains pending.

### Classic Combined Bag open and live slot order

During collection of native bag item buttons, FluxUI keeps a strictly ascending list or reverses a strictly descending one. Mixed or tied IDs still use the existing comparator. In one real modeled five-bag open with 140 slots, the usual descending shape reduced list sorts from 40 to zero and item widget ID reads from 10,720 to 1,680. The ascending shape fell from 9,520 reads to 1,680. The same 12 refreshes, 1,120 placements and exact ownership and layout checks remained.

The full-action batches below each run 16 modeled warm opens. Median full-action ranges overlap, so the exact slot and collector counts give the clearest attribution. The modeled frame snapshots dominate much of the whole-open memory.

| Engine | Client model | Whole-open wall median ms | Child CPU median ms | Paused growth bytes | Retained delta bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | era | 335 → 337 | 484.375 → 484.375 | 80,092,720 → 80,067,120 | 740,184 → 740,184 |
| Lua 5.1 | anniversary | 341 → 333 | 484.375 → 468.75 | 80,092,720 → 80,067,120 | 740,184 → 740,184 |
| Lua 5.4 | era | 266 → 266 | 390.625 → 390.625 | 65,424,504 → 65,404,024 | 631,591 → 631,591 |
| Lua 5.4 | anniversary | 269 → 260 | 390.625 → 375 | 65,424,504 → 65,404,024 | 631,591 → 631,591 |

The isolated collector batches after a modeled open each call the production collector 12,000 times with 28 IDs. Exact IDs and the slot checksum match. The mixed control keeps its original sort.

| Engine | Slot order | Collector wall median ms | Child CPU median ms | Paused growth bytes | Retained delta bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| Lua 5.1 | desc | 250 → 135 | 312.5 → 187.5 | 7,392,875 → 6,912,875 | -8,479 → -8,479 |
| Lua 5.1 | mixed | 248 → 248 | 312.5 → 312.5 | 7,392,875 → 7,392,875 | -8,479 → -8,479 |
| Lua 5.4 | desc | 182 → 84 | 234.375 → 125 | 7,200,875 → 6,816,875 | 2,296 → 2,296 |
| Lua 5.4 | mixed | 182 → 183 | 234.375 → 234.375 | 7,200,875 → 7,200,875 | 2,296 → 2,296 |

`Inventory/Builtin/FluxClassicCombinedBag.lua` SHA-256 `bc9e4f9aceb8950ddb8636941e77d9ac0ff8f71844438357f4cf0e09081664d8` → `983acd267c9c044442a138e31f87abdf81d329f4107e1bd59dadb57019fd8790`. Five installed source paths match and the changed owner is selected on Era and Anniversary. The installed ownership suite passed 584 checks and the sort suite passed 2,042 checks per engine. Source and paired timings are in `FluxUI-classic-bag-item-order-20261206`. Native backpack opening time, UI and taint remain pending.

### Classic Era stack split and Account Stock by addon load state

Three rotated triads per engine used the installed Era 1.15.9.71313 shape, a populated carried inventory and a visible Account Stock window. The 24 drop inputs model 12 splits and recombines without changing the 16 item identities or the 121 total units. Both FluxUI arms perform 768 slot reads and publish 24 inventory generations. In the combined arm, paired native and bridge notifications coalesce into 24 window refreshes and 24 stock indexes. The tracked 20 units remain visible while the free-slot tile alternates between 16 and 15.

The table lists selected owners disabled / FluxUI / both. Whole-child CPU includes fixture preparation and the memory sample. The memory columns are absolute bytes after collection.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | --- | --- | --- | --- |
| 5.1 | 0 / 2 / 8 | 0 / 15.625 / 31.25 | 60,272 / 717,640 / 2,235,455 | 4,427,776 / 6,508,544 / 10,694,656 | 790,528 / 2,928,640 / 7,180,288 |
| 5.4 | 0 / 2 / 6 | 15.625 / 15.625 / 31.25 | 50,800 / 443,478 / 1,660,354 | 4,485,120 / 5,779,456 / 8,462,336 | 782,336 / 2,035,712 / 4,734,976 |

All 26 deployed source and fixture inputs match the verified freeze after the matrix. The real Watch, Bags, Store and Logistics Account Stock owners were exercised using modeled native inputs. The separate Combined Bag layout owner is outside the replay. Exact checksums, process snapshots and native call counts are in `Flux-era-account-stock-stack-move-2026-12-06`. Native bag and stock timing remain pending.

### Classic Combined Bag anchors on repeated refresh

Each item host already has its own frame. During layout, FluxUI reads that frame's current anchor and reuses it when the point, relative frame, relative point, and offsets match. A two-point host and a host with a displaced offset each get one clear and one placement on the next refresh. Ownership, frame levels, native button parent calls, and all 12 refreshes stay on the original sequence.

A modeled 140-slot open on Era and Anniversary fell from 1,120 to 140 calls each to ClearAllPoints and SetPoint. A subsequent refresh of the same view fell from 140 to zero for each call. Ascending, descending, mixed, and tied item IDs produce the same slot and callback checksums. The installed owner passed 584 ownership checks and 2,042 sort checks per engine.

| Lua | Client model | Open wall median ms | Child CPU median ms | Paused heap growth bytes | Retained delta bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| 5.1 | Era | 331 → 329 | 484.375 → 484.375 | 80,067,120 → 76,053,040 | 740,184 → 740,184 |
| 5.1 | Anniversary | 347 → 330 | 500 → 484.375 | 80,067,120 → 76,053,040 | 740,184 → 740,184 |
| 5.4 | Era | 281 → 288 | 421.875 → 406.25 | 65,404,056 → 61,676,696 | 631,591 → 631,303 |
| 5.4 | Anniversary | 296 → 281 | 421.875 → 406.25 | 65,404,056 → 61,676,696 | 631,591 → 631,303 |

Seven alternating pairs per engine and client model each opened the bags 16 times. Opening-time ranges overlap. The heap values include modeled widget anchor tables and describe the replay. The broader trial also guarded bag ID, size, and frame level, had the same measured heap savings, and produced mixed CPU medians. The installed change targets anchors only.

`Inventory/Builtin/FluxClassicCombinedBag.lua` SHA-256 `983acd267c9c044442a138e31f87abdf81d329f4107e1bd59dadb57019fd8790` → `ae863b4e4a02c72c45c1425d6631464859a2a84b6542ac32cf9f0e5a613743d0`. All five installed paths match. The owner selects Era and Anniversary. The exact source checkpoint, controls, and timed pairs are in `FluxUI-classic-bag-host-geometry-2026-12-06`. Native bag-open timing, pixels, and taint remain pending.

### Workbench lookup for an existing supply request

Opening an existing supply request from Workbench now filters a canonical saved order journal by requester, linked job, and linked requirement before projecting views. Projection and ascending order IDs still determine the earliest eligible request. The retail-style Warband and dynamic saved-row controls use the full existing list and preserve live capability reads. The existing-only action opens the same Account Stock row and quantity, keeps the journal revision, and avoids opening the quantity picker.

In the 212-row populated scenario, the actual Workbench handler projected two eligible rows. Five alternating pairs of 80 opens yielded median elapsed per open of 0.800 → 0.113 ms on Lua 5.1 and 0.713 → 0.088 ms on Lua 5.4. The four-row sparse control kept median elapsed at 0.042 and 0.033 ms respectively. The 47-row fallback projected all rows and read the Warband capability twice per open in both arms.

A second batch used five alternating pairs of 320 opens for each engine and profile. Child CPU includes setup and teardown. Paused growth is the Lua heap change over the timed batch before collection.

| Lua | Journal | Action wall median ms | Child CPU median ms | Paused heap growth bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Populated | 241 → 35 | 296.875 → 46.875 | 64,771,283 → 1,152,723 |
| 5.4 | Populated | 212 → 28 | 250 → 46.875 | 43,551,091 → 896,371 |
| 5.1 | Warband fallback | 60 → 61 | 78.125 → 93.75 | 14,789,843 → 14,833,363 |
| 5.4 | Warband fallback | 54 → 55 | 78.125 → 78.125 | 10,043,251 → 10,084,211 |

Installed `FluxCraft/NetworkOrders.lua` SHA-256 `274d3a1b251546f594128876c6837e28f8839586fef012f4cbcdc0e3e163ae0a` → `e415799511d6ba09d2b74da2131864fe41dab79dac76aac29a1c921d164cf62f`. Installed `FluxCraft/NetworkUI.lua` SHA-256 `13f096c02cd4b468ea1305d67b066bdd0eff75a185a420b7bf41da01ebf06c43` → `4cfaaa95dc63f089c02053c9c47adc7932c7a4acc3bba4a6840c0cd868050073`. Both files match across five client paths. The installed inventory UI, orders, mailbox fulfillment, and crafting queue suites pass on both engines. The dated checkpoint is `FluxLogistics-queue-supply-source-history-2026-12-06-vmke0ksr` and paired evidence is in `FluxLogistics-queue-supply-audit-2026-12-06-tl080lps`. Native action timing remains pending.

### Retail reagent allocation and output tooltip by addon load state

Three rotated triads per engine used installed Retail 12.1.5.70961 APIs in a desktop model. The same 36 choices give 144 inputs in each arm. Both FluxUI arms call the real stock lookup 72 times and display all six owner lines with the exact totals of 33 or 39. The combined arm reads the modeled operation and output APIs 36 times each. It suppresses all 36 stale selected-quality previews and then displays all 36 settled outputs with the correct item, quantity, quality, and allocation. Craft and Concentration mutation calls stay at zero.

The values below list selected owners disabled / FluxUI / both. Whole-child CPU includes setup and teardown and its ranges overlap. All memory values are bytes after collection.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | --- | --- | --- | --- |
| 5.1 | 0 / 2 / 5 | 15.625 / 0 / 15.625 | 312,378 / 413,946 / 1,091,789 | 5,062,656 / 5,709,824 / 7,323,648 | 1,425,408 / 2,129,920 / 3,743,744 |
| 5.4 | 0 / 2 / 4 | 15.625 / 0 / 15.625 | 286,609 / 377,131 / 963,556 | 4,993,024 / 5,509,120 / 6,795,264 | 1,269,760 / 1,777,664 / 3,063,808 |

The real Inventory Tooltip and Craft Output postcalls receive the same modeled tooltip and typed data. All 12 frozen inputs match their deployed files after the run. The ordinary unqueued item data are synthetic. Exact input identities, memory snapshots, action timings and callback counters are in `Flux-retail-reagent-quality-tooltip-2026-12-06`. Native times and memory remain pending.

### Shared HUD tooltip anchor readback trials

Two scratch guards avoided rewriting the shared native container anchor on 85,000 modeled steady action-button hovers while matching tooltip owner, content, and displacement repair. The initial guard increased steady elapsed medians from 275 to 309 ms on Lua 5.1 and from 219 to 245 ms on Lua 5.4. The bulk secrecy predicate gave 287 → 294 ms and 230 → 232 ms on steady hovers. In the 35,000-hover displaced-anchor control it gave 117 → 134 ms and 103 → 112 ms.

Both variants halved paused model anchor allocations with no change in post-collection retention. Modern tooltip anchors use a secrecy contract, so the trial guards account for opaque geometry. Retain the current owner. Paired timings, identities, and 323 existing plus 33 focused checks per engine are in `FluxUI-unit-tooltip-refresh-20261206`.

### Key Visualizer geometry at startup and first open

The Key Visualizer keeps all layout and size menu metadata available at startup. It builds each physical keyboard's geometry on the first request for that layout and reuses the same key records afterward. Across QWERTY, QWERTZ and AZERTY at all three sizes, both Lua engines matched their respective baseline geometry and menu trace. The nine surfaces built 933 widgets in aggregate. Unsupported layouts, mouse controls and later requests for the same key identity matched.

| Lua | Phase over 180 starts | Wall median ms | Child CPU median ms | Retained Lua bytes after collection |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Startup | 379 → 360 | 390.625 → 375 | 252,474 → 177,939 |
| 5.4 | Startup | 342 → 316 | 359.375 → 328.125 | 204,444 → 157,325 |
| 5.1 | Startup and first QWERTY | 412 → 408 | 437.5 → 437.5 | 291,536 → 242,073 |
| 5.4 | Startup and first QWERTY | 362 → 342 | 390.625 → 375 | 232,147 → 201,030 |

Startup creates seven key mixins per modeled boot, down from 318. The QWERTY first-build portion alone changes from 29 to 43 ms on Lua 5.1 and from 35 to 36 ms on Lua 5.4 across each 180-start batch. The three paired AZERTY controls use 100 starts and preserve exact output. Starting without opening the visualizer keeps the saved heap reduction. The metrics include model allocation and action timing.

Installed `Binding/UI/KeyVisualizer/KeyLayouts.lua` SHA-256 `f25be4a5fd0a3465829be528a55f5d1dde3e27243ed354bbce4dc574c5fe0e81` → `c79ae3b6b8503315c434cf01aa14236ae0f84b10bba3aa1df2d32dc571c90bac`. All five installed paths match. Exact paired samples, frozen callers, and checksums are in `FluxUI-key-layout-startup-20261206`. Native login, first-open timing and pixels remain pending.

### Current character alias resolution at inventory startup

The first inventory character lookup still visits the saved roster and normalizes identity. It ranks only matching rows and reads stored names and realms directly when both are available. Earlier records with missing identity fields still fall back to their keys. The full gold roster and provider handoff continue to use full indexing.

The 100-row populated scenarios selected the same saved profile, money and class fields. Forever used four matching observations and Retail used three, down from 100 in each case. Saved-key reads were 202 → 5 on Forever and 102 → 1 on Retail. Missing, sparse, and legacy-key controls matched the selected profile and conserved retained bytes. The installed account gold suite passed 100 checks on each engine.

| Lua | Client model | Elapsed over 88 selections ms | Paused heap growth bytes | Retained delta bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Forever | 34 → 17 | 1,996,016 → 201,465 | 146,496 → 146,496 |
| 5.4 | Forever | 30 → 13 | 1,224,304 → 146,425 | 102,528 → 102,528 |
| 5.1 | Retail | 23 → 17 | 1,545,626 → 204,436 | 146,496 → 146,496 |
| 5.4 | Retail | 18 → 14 | 954,138 → 149,396 | 102,528 → 102,528 |

Each modeled selection uses a fresh Store and Ledger environment. Modules and input rosters load before the action interval. The paired wall samples represent identity resolution, while whole-child CPU also includes compiling and preparing each environment. A scoped-only variant confirms the ranking reduction separately from the saved-key read reduction. The exact source pairs, dated checkpoint, settings metadata and all samples are in `FluxUI-startup-character-alias-2026-12-06`.

Installed `Inventory/Store.lua` SHA-256 `5359c97c20e929302851820e4cf6a30ba06c8fccb4eb3940ef505f02135a2855` → `df32b8104dd1b45f1da5ffaac545fa621f10ead01a39fe4f391a641e69c6d817`. Installed `Inventory/Ledger.lua` SHA-256 `17850720874fb18f0386d05adf4508fb4b0a8268b9e76393628b0ec1a171d433` → `7dae6dd6ce3b4cacfa2e598d9594986a5823d6a6705826b3d00763ec662486c1`. Both files match all five installed paths. Native login timing remains pending.

### Anniversary manual Spellcloth receipt by addon load state

Three rotated triads per engine used installed Anniversary 2.5.6.70577 APIs in a desktop model. All children replayed the same 21 input intents. Both loaded FluxUI states produced one carried generation after 32 slot reads, with one each of the two ingredients consumed and two Spellcloth gained. The FluxLogistics receipt owner rejected the interrupted cast and foreign notice, recorded exactly one two-unit receipt after the successful cast, and kept it single through a duplicate notice.

The metrics below show selected owners disabled / FluxUI / both. Timed actions took 0–1 ms per child. Whole-child CPU includes the setup and teardown. Memory columns report absolute bytes after collection.

| Lua | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: |
| 5.1 | 15.625 / 15.625 / 46.875 | 88,410 / 761,507 / 2,791,070 | 4,628,480 / 6,418,432 / 9,904,128 | 978,944 / 2,760,704 / 6,266,880 |
| 5.4 | 0 / 15.625 / 31.25 | 70,805 / 464,153 / 2,159,738 | 4,571,136 / 5,554,176 / 7,557,120 | 856,064 / 1,847,296 / 3,833,856 |

The 25 source and test inputs match the installed paths after the replay. The model covers one successful native-style manual cast outside the queue and synthetic stock and loot inputs. Exact identities, raw measurements and controls are in `Flux-anniversary-manual-spellcloth-2026-12-06`. Native action and memory measurements remain pending.

### Classic recipe prerequisites at startup and first lookup

FluxLogistics packs the generated linkless-recipe fingerprints by profession. Startup no longer parses thousands of individual Lua table fields. The selected Classic tool and station owners expand only the profession needed by a linkless lookup and reuse its index on later calls. The direct recipe and enchanting paths keep their existing tables. Retail and Forever still leave these Classic modules inactive after loading the source.

The two files total 358,587 bytes, down from 449,176. Exhaustive replays matched all 6,203 saved reference fingerprints across Era, Anniversary and Mists Classic. The same tools, stations, localized station labels, build gates and lookup decisions remain in use.

| Lua | Mists Classic phase | Wall median ms | Collected startup Lua bytes |
| --- | --- | ---: | ---: |
| 5.1 | Parse and load | 5.375 → 3.250 | 707,455 → 515,937 |
| 5.4 | Parse and load | 4.000 → 2.188 | 611,110 → 386,386 |
| 5.1 | Startup and first direct/linkless checks | 6.563 → 4.688 | — |
| 5.4 | Startup and first direct/linkless checks | 4.813 → 3.375 | — |

The isolated first linkless check moved from 1.00 to 1.35 ms on Lua 5.1 and from 0.85 to 1.05 ms on Lua 5.4. The first direct checks were marginally faster. The two warm measurements were 2.0 → 2.0 µs and 1.2 → 1.1 µs. Source parsing and first lookup are measured separately in five matched pairs on each covered phase.

The broad Mists control opened all six tool skill buckets and all nine station skill buckets. Its isolated first lookups total 1.000 → 2.500 ms on Lua 5.1 and 0.833 → 1.917 ms on Lua 5.4. Including startup, the totals improve from 6.556 to 5.889 ms and from 4.722 to 4.167 ms. Era and Anniversary also improve in the broad combined control.

Five additional pairs of 32 Mists starts measured whole-child CPU. The median for parsing and loading the two sources fell from 187.5 to 109.375 ms on Lua 5.1 and from 140.625 to 78.125 ms on Lua 5.4. With the first recipe checks included, medians fell from 234.375 to 171.875 ms and from 171.875 to 125 ms. Child CPU includes fixture setup and teardown.

Installed `FluxCraft/ClassicToolRequirements.lua` SHA-256 `3ddd28af297bb24842b200df2ffd8b5f210cb297d53e820693af4af4efd4e939` → `eaaec323519a9bed648a04f581f650c0ccba15eb70f60dbd0c073f6659301891`. Installed `FluxCraft/ClassicStationRequirements.lua` SHA-256 `b1415b889c1fb6b942e593f8f804cf4af073b23860f91031c8f562be35effb0e` → `3590670342c219f74fbd25ce7233a30c1a574721777be931fcea1ba11bd7184e`. Both files match all five installed paths. Target load, client capability, catalog and network recipe suites passed on both engines. The verified source and history checkpoint is `FluxLogistics-classic-requirements-source-history-2026-12-06-rzrc1ah1` and paired samples are in `FluxLogistics-classic-requirements-audit-2026-12-06-p9qj_gm0`. Native login and profession opening remain pending.

### Action-bar range cache and unit resolution trials

Three desktop trials used the installed range service, action bars, Extra Buttons and their existing sweep callbacks. All three kept the same spell, item and action-slot results, native probe counts, tints, sweep counts, and output checksum. Controls covered same-frame invalidation, blocked item checks, error-to-unknown behavior, separate units, numeric identifiers and target changes. Both engines passed the existing 86,872 range and usability assertions per arm.

With a shared target, removing the redundant unit suffix from the memo key reduced direct range-check elapsed medians from 478 to 464 ms on Lua 5.1 and from 309 to 296 ms on Lua 5.4. The 24,000-frame hover sweep medians rose from 225 to 227 ms and 186 to 191 ms. The variant that split caches by probe type also gave mixed sweep timings.

Normalizing explicit units once reduced the isolated 920,000-choice replay from 228 to 185 ms on Lua 5.1 and from 200 to 155 ms on Lua 5.4. In the corresponding 48,000-frame action-bar replay, the Lua 5.1 regular sweep rose from 577 to 604 ms and the hover sweep from 430 to 445 ms. Lua 5.4 had mixed and overlapping timing ranges across the controls. The range trials remain in `FluxUI-range-probe-keys-2026-12-06` with exact source and paired results.

### Forever raid HoT targets without realm qualifiers

The optional Forever raid healing-over-time estimate now formats realm-qualified roster names only when the cast target includes a realm separator. In a 40-member replay of 40 cast pairs against unqualified targets, normalization calls fell from 1,640 to 40. The same 1,600 name reads, 1,640 GUID reads, 820 paint writes, and timer state matched. Qualified names, short-name ties, inactive cleanup, secret values, and expiry followed the existing outcome.

| Workload | Lua | Action wall median ms | Child CPU median ms | Paused heap growth bytes |
| --- | --- | ---: | ---: | ---: |
| 3,200 short cross-realm cast pairs | 5.1 | 378 → 315 | 390.625 → 328.125 | 1,445,928 → 1,442,688 |
| 3,200 short cross-realm cast pairs | 5.4 | 328 → 272 | 328.125 → 281.25 | 982,440 → 979,200 |
| 2,100 short same-realm cast pairs | 5.1 | 219 → 207 | 234.375 → 203.125 | matched |
| 2,100 short same-realm cast pairs | 5.4 | 184 → 175 | 187.5 → 171.875 | matched |

The qualified control preserved all 1,640 normalizations per 40 casts and exact output. The installed owner passed 591 focused assertions per engine, plus the neighboring raid visuals, runtime and aura tests. The desktop timings amplify cast callback cost by repeating the event tape.

Installed `RaidFrame/FluxRaidHoTs.lua` SHA-256 `7860bd424e9081436f16c5d9f58973bab598e6e42c3903e6bab20b970827e3cd` → `f56169ce0b44cd775bb03e09e379b1f1713ad719c0afcb230f167e752176d21a`. All five installed paths match and only Forever selects this owner. Exact source, operation logs and timing pairs are in `FluxUI-raid-hot-target-20261206`. Native timing, taint and visuals remain pending.

### FluxLogistics reconciliation with no saved order journal

The existing inventory, queue, and catalog handlers check whether the saved order journal is absent before asking for the current character and inventory provider. A first order created after idle still starts normal reconciliation. The original path keeps live stock evidence for existing journals and uses the existing runtime access for virtual saved roots. Those controls retained all observed storage checks and credited the same pickup once when the carried count rose.

Five alternating pairs per engine and current installed client shape delivered 9,600 inventory publications, 1,920 queue publications, and 480 catalog publications in a closed-window model. Every client shape fell from 14,400 character and 14,400 provider reads to zero per batch.

| Lua | Client model | Action wall median ms | Whole-child CPU median ms | Paused heap growth bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Retail | 100 → 4 | 109.375 → 15.625 | 17,510,578 → 0 |
| 5.1 | Forever | 115 → 4 | 125 → 15.625 | 17,510,605 → 0 |
| 5.1 | Mists Classic | 100 → 4 | 109.375 → 15.625 | 17,510,579 → 0 |
| 5.1 | Era | 99 → 4 | 109.375 → 15.625 | 17,510,575 → 0 |
| 5.1 | Anniversary | 99 → 4 | 109.375 → 15.625 | 17,510,583 → 0 |
| 5.4 | Retail | 81 → 3 | 93.75 → 0 | 11,635,698 → 192 |
| 5.4 | Forever | 94 → 3 | 125 → 15.625 | 11,635,725 → 192 |
| 5.4 | Mists Classic | 80 → 3 | 93.75 → 15.625 | 11,635,699 → 192 |
| 5.4 | Era | 80 → 3 | 93.75 → 0 | 11,635,695 → 192 |
| 5.4 | Anniversary | 81 → 3 | 93.75 → 31.25 | 11,635,703 → 192 |

These are repeated callback batches with the real Init event bus and order and inventory owners connected to modeled game APIs. Whole-child CPU includes setup and teardown in 15.625 ms steps. The installed order, inventory, fulfillment, inventory UI, crafting queue and target-load suites pass on both engines.

Installed `FluxCraft/NetworkOrders.lua` SHA-256 `e415799511d6ba09d2b74da2131864fe41dab79dac76aac29a1c921d164cf62f` → `7bc6f591aa9d412693e0c0cae3325361ed382a747af3ab211db301200e1359b1`. All five client paths match. The source and history checkpoint is `FluxLogistics-empty-order-idle-source-history-2026-12-06-3k6laxy_`. Both sets of measurements and regression records are in `FluxLogistics-empty-order-idle-audit-2026-12-06-u9q2tdhi`. Native idle and action measurements remain pending.

### Forever manual scroll salvage and late receipt by addon load state

The selected owners replayed 12 manual Scroll of Comprehension visits on the Forever 1.60.1.71309 build shape, with the pane kept open for six visits and closed ahead of the typed result on the other six. Every state received the same 199 input intents. Both loaded FluxUI states recorded all 36 modeled result units and the exact 384 carried slot reads, 12 publications, and 12 storage marks.

The combined arm read the special profile 12 times. Its build pin matches 71139, so the 71309 fixture had zero profile matches. The generic existing path saved all six open-pane receipts. The closed-pane cases produced zero receipts. Changing only the modeled build to 71139 restored six closed-pane receipts and produced 12 receipts total on both engines, with the unchanged input digest and carried result.

The values show selected owners disabled / FluxUI / both. Whole-child CPU includes setup and teardown. Memory columns report absolute bytes after collection.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | --- | --- | --- | --- |
| 5.1 | 0 / 2 / 2 | 0 / 31.25 / 46.875 | 93,232 / 765,821 / 1,543,569 | 4,775,936 / 6,430,720 / 7,602,176 | 1,126,400 / 2,785,280 / 3,956,736 |
| 5.4 | 0 / 1 / 2 | 15.625 / 15.625 / 15.625 | 79,981 / 468,767 / 1,141,371 | 4,620,288 / 5,844,992 / 6,844,416 | 892,928 / 2,117,632 / 3,108,864 |

All 21 source inputs match deployment. The build compatibility observation uses modeled results and identifies the existing profile gate. The precise raw samples, exact source identities and separate historical control are in `Flux-forever-scroll-salvage-2026-12-06`. Current native loot, receipt timing and memory remain pending.

### Deferred inventory listener sets across bag updates

Each deferred inventory listener owns its queued bag and item sets. Repeated updates reuse that listener's existing sets while every incoming key is already present. New keys extend a copy, and a relevant notification with unknown metadata still produces an unknown set. A callback that edits its delivered set cannot change another listener's delivery. The queue retains its quiet deadline, frame budget, reentry behavior and forced-delivery handling.

In a 20-publication burst with eight listeners and the same 80 touched item IDs, copying fell from 640 sets and 19,520 entries to 32 sets and 976 entries. Small sets, steadily growing sets, and interleaved mail and unknown-data controls matched all callback results. Seven alternating pairs per engine ran 120 dense bursts.

| Lua | Dense burst wall median ms | Child CPU median ms | Paused heap growth bytes |
| --- | ---: | ---: | ---: |
| 5.1 | 268 → 136 | 281.25 → 140.625 | 111,079,088 → 20,608,688 |
| 5.4 | 234 → 109 | 250 → 109.375 | 80,895,544 → 10,270,264 |

A second fixture used actual Watch, Bags, Containers and scheduler owners. In each of the five client models, 1,280 modeled bag updates produced 1,280 bag generations, 640 deferred deliveries, and exact matching slot reads, storage marks, and ending counts. In five alternating pairs, Forever wall medians were 147 → 128 ms on Lua 5.1 and 122 → 111 ms on Lua 5.4. The child CPU median in the second Forever case rose one timer tick. Mists wall fell 147 → 138 ms and 175 → 156 ms. The raw samples retain all ten client and engine timing ranges.

Installed `Inventory/Init.lua` SHA-256 `417bb236f65aea30b98d21576a6f2be509355a4535d384a1f4c96e59709bcfd9` → `165ab1f912da49e42e878b91e8252d5d138fd4fb079f68f0fca74f80a387355b`. All five installed paths match. Both engines passed the updated 47-check context suite and the 1,732-check full inventory smoke suite, along with item-data request and combat-grid checks. The archived owner fails only the new repeated-copy work assertion. The exact source and settings checkpoint and all paired evidence are in `FluxUI-queued-inventory-set-reuse-2026-12-06`. Native bag timing remains pending.

### Character durability refresh secrecy checks

The durability pulse uses the native tuple predicate on clients that expose it alongside the scalar predicate. Forty updates kept the same 720 live slot reads and all 40 text, color, icon and show writes, while replacing 1,440 individual predicate calls with 720 tuple calls. A wear/repair sequence, missing or opaque values, and the original scalar and Classic paths preserve their display and retry results.

| Lua | Pulse replay | Action wall median ms | Child CPU median ms |
| --- | --- | ---: | ---: |
| 5.1 | 85,000 steady pulses | 238 → 212 | 250 → 218.75 |
| 5.4 | 85,000 steady pulses | 175 → 143 | 203.125 → 140.625 |
| 5.1 | 46,000 wear/repair pulses | 129 → 114 | 125 → 125 |
| 5.4 | 46,000 wear/repair pulses | 97 → 81 | 125 → 93.75 |

Paused heap growth matched across the replay. The fallback timing ranges overlap, and the Lua 5.4 scalar-only process CPU median increased in the isolated model despite identical predicate and presentation operations. The native Retail and Forever FrameScript schemas declare the same secret-argument contract for both predicates.

Installed `Other/FluxChatColumnMicros.lua` SHA-256 `bff13cb8e67390dc6b4eb02b0cb81c7e5137719f3ab5b2175946b7f24eac6135` → `886ade12d15913f17017675c53ee7a7f6f0e9aed36da837bcaf0be1dee24fb9e`. All five source paths match. The existing durability lifecycle, 42 focused checks and chat startup suite passed on both engines. Paired timings and verified archive and settings availability are in `FluxUI-durability-pulse-20261206`. Native timing, opaque-value behavior and pixels remain pending.

### Populated queue procurement holds during carried updates

A procurement hold can exist only while the companion tracks a native mail collection operation. When that transient map is empty, the predicate returns the known false result before building the current character and provider identity. An active collection still checks the current actor, the exact material, and the existing receipt evidence. A different actor cannot hold the same receipt. An observed gain credited the oldest eligible job exactly once.

Five paired batches delivered 120 carried updates with 24 accepted recipe jobs, four shared reagents and 84 saved network orders. Character reads fell from 11,760 to 240 and provider reads from 11,880 to 360. Both revisions made the same 480 carried counts and 11,520 hold checks. Timed-loop CPU comes from the isolated Windows Lua child and excludes fixture setup and teardown.

| Lua | Client model | Action wall median ms | Timed-loop child CPU median ms |
| --- | --- | ---: | ---: |
| 5.1 | Forever | 128 → 22 | 125 → 15.625 |
| 5.1 | Retail | 113 → 22 | 109.375 → 15.625 |
| 5.4 | Forever | 100 → 18 | 109.375 → 15.625 |
| 5.4 | Retail | 88 → 16 | 78.125 → 15.625 |

Sparse jobs retained the same 440 stock reads and also reduced elapsed time. The raw Lua 5.1 Forever wall data include a 3,907 ms baseline wall-time outlier. The independently bracketed dense CPU ranges separate on both engines. The installed owner passed order, logistics, remote procurement, mailbox fulfillment, inventory UI, and target-load checks on both engines.

Installed `FluxCraft/NetworkOrders.lua` SHA-256 `7bc6f591aa9d412693e0c0cae3325361ed382a747af3ab211db301200e1359b1` → `5dbba8be63fb7ac482a066de8f75dab7bc6389e648df3b5283d2ecacb6e9cc8a`. All five installed paths match. The exact source, history and settings checkpoint is `FluxLogistics-procurement-hold-idle-source-history-2026-12-06-vwmhka2x`. Raw wall and CPU pairs are in `FluxLogistics-procurement-hold-idle-audit-2026-12-06-2ubq2cdi`. Native time and memory remain pending.

### Mists same-item equipped enchant by addon load state

The installed Mists 5.5.4.70631 model applied and re-applied the same enchant to one equipped item. Across 16 matched input intents, both loaded FluxUI states produced two carried generations, one equipment-link generation, and 32 carried-slot reads. The item stayed at the same slot and identity. Dust fell from eight to six to four, and the enchant changed from zero to 15 and stayed at 15. The companion withheld completion when the cast, target GUID, or settled reagent evidence was missing. It registered both applications once the matching evidence arrived.

The table reports selected owners disabled / FluxUI / both after the inventory listener change. Action-only elapsed was 0–1 ms per child. Whole-child CPU includes setup and teardown. Absolute memory values are bytes after collection.

| Lua | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: |
| 5.1 | 0 / 15.625 / 31.25 | 107,567 / 787,410 / 2,800,931 | 4,579,328 / 6,053,888 / 9,371,648 | 929,792 / 2,408,448 / 5,726,208 |
| 5.4 | 0 / 15.625 / 31.25 | 94,643 / 489,094 / 2,142,979 | 4,583,424 / 5,578,752 / 7,303,168 | 860,160 / 1,855,488 / 3,575,808 |

Both 18-child matrices match all outputs, operations, paused action heap growth and retained deltas. The second freeze replaces only `Inventory/Init.lua` and verifies all 25 current deployed inputs. The Lua 5.4 combined child CPU median moves by one timer tick with ranges touching. The action interval is below useful per-application CPU resolution. Exact evidence is in `Flux-mists-equipped-enchant-2026-12-06` and `Flux-mists-equipped-enchant-post-init-2026-12-06`. Native time and memory remain pending.

### Carried slot record reuse trials

The first scratch candidate reused an unchanged item record after the ordinary native slot read. A second candidate also skipped count arithmetic for reused records. Both produced fresh bag maps, matched ending counts, copied changed records, and preserved touched and changed item IDs. Empty and relinked slots, opaque-link guards, foreign table access, and full refreshes were exercised.

Five alternating pairs per engine and client model each drove 880 modeled bag updates in a sparse, unchanged, or full-churn pattern. When one of 32 slots changed, the basic variant reused 31 records per scan. In Forever with Lua 5.1 and collection paused, temporary heap growth fell from 19,697,256 to 13,586,536 bytes. The Lua 5.4 pair fell from 12,670,056 to 8,523,496 bytes. The full-churn allocation was the same in both variants.

With normal collection, the one-slot replay stayed near baseline. Forever median wall times were 121 → 120 ms on Lua 5.1 and 89 → 90 ms on Lua 5.4. The full-churn variant was often slower. The second candidate also increased several full-churn medians. These candidates remain in `FluxUI-carried-slot-record-reuse-2026-12-06` with both source variants and the raw paused and normal-collection samples.

### Spellbook signature arrays during settled bursts

The shared spellbook owner borrows one temporary signature array while reading native book tabs or skill lines. Nested calls take a separate array. The buffer clears stale entries when the shape shrinks, and a later call recovers from an error during the reads. The canonical string, native queries, three-event debounce, and subscriber dispatch are identical across the replay. In 40 bursts plus startup, 41 distinct arrays fell to one, with the same 164 spellbook reads in the modern and Classic controls.

| Lua | 56,000 settled bursts | Action wall median ms | Child CPU median ms | Paused heap growth bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Modern | 355 → 306 | 390.625 → 328.125 | 51,072,349 → 40,320,230 |
| 5.1 | Classic | 335 → 298 | 359.375 → 312.5 | 18,816,495 → 8,064,376 |
| 5.4 | Modern | 230 → 199 | 250 → 234.375 | 39,424,349 → 29,120,230 |
| 5.4 | Classic | 210 → 174 | 218.75 → 187.5 | 16,128,495 → 5,824,376 |

The mixed and absent-provider cases matched their canonical strings and dispatch. The measured heap delta starts from an already-warm fixture. The installed owner retains one reusable scratch array for later events. Both engines passed the 37 focused checks and the Food/Water live-route, modern ownership, input, and eligibility suites.

Installed `Core/Engine/SpellBook.lua` SHA-256 `93e30fb9bcaa94dfdc1e6b502b5ccc051787c13bdd98938e249d04c983923c1f` → `242f29f969999d843aafd7e06e4bb16f01568e39d59ffc0a182ea220f63f76da`. All five installed source paths match. Exact replay inputs, controls and 44 timing pairs are in `FluxUI-spellbook-signature-20261206`. Native spellbook frame timing remains pending.

### Character Stock tooltip formatting on first hover

Character Stock rows keep the displayed quantity and the admitted bag, bank and mail totals. The tile formats its stock tooltip on first hover and caches the text for that rendered row. All Stock scroll and filter callbacks preserve exact binding checks, item order, mail expiry filtering and request targets. Hover reuses the already displayed results, including the expected-mail total, requested quantity and native mail hint.

| Lua | Fixture | Child CPU median ms | Paused heap growth KiB |
| --- | --- | ---: | ---: |
| 5.1 | 80 scrolls, 280 holdings | 93.75 → 62.5 | 21,217.98 → 18,030.09 |
| 5.4 | 80 scrolls, 280 holdings | 78.125 → 62.5 | 14,562.21 → 11,994.09 |
| 5.1 | 100 typed filters | 62.5 → 46.875 | 10,511.51 → 9,065.74 |
| 5.4 | 100 typed filters | 46.875 → 31.25 | 7,478.67 → 6,313.01 |

Across 80 scrolls, stock summary strings fell from 20,400 to zero, and location lines fell from 44,880 to zero, with the same 49,280 binding and 4,480 mail checks. The scroll-and-hover control formats once per new tile snapshot even when hovered twice. Retained open-scroll heap changed by +1.08 KiB on Lua 5.1 and −0.11 KiB on Lua 5.4. Child CPU measures the timed loop between pipe barriers and excludes setup. Both engines passed the inventory UI, Baganator, inventory provider, follow-up, network orders, and target-load suites.

Installed `FluxCraft/NetworkUI.lua` SHA-256 `4cfaaa95dc63f089c02053c9c47adc7932c7a4acc3bba4a6840c0cd868050073` → `13e8494e861b61bc15fa7d68d84b263780d2d1b9612717a8734a0930da592d49`. Installed `FluxCraft/NetworkGrid.lua` SHA-256 `e01e1562e9d12d89be27e335203525b8965f293197430bdc692065c3627cfe3e` → `b46adb95fa1ee4fe544a65fc29b4283ccb5042538be52367c0064e9b7eaf5009`. Both files match all five installed paths. The verified source and settings checkpoint is `FluxLogistics-stock-tooltip-source-history-2026-12-06-nbzklzte`. Raw pairs and hover digests are in `FluxLogistics-stock-tooltip-audit-2026-12-06-6ododpn8`. Native tooltip and scroll timing remain pending.

### Anniversary quest objective tracking by addon load state

The installed Anniversary 2.5.6.70577 shape received the same 24 quest updates and 24 quarter-second poll inputs in each arm. FluxUI read 48 modeled unit tooltips and 24 quest objective sets. It removed completed kill badges at 12/12 and kept the item badge at 13/25. The companion kept the seven tracked reagent rows while its quest listener reread and reapplied the recipe pane anchor 24 times. That callback path performed zero inventory or item metadata reads.

The values show selected owners disabled / FluxUI / both. Whole-child CPU includes setup and teardown. Memory columns report absolute bytes after collection.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| 5.1 | 0 / 2 / 2 | 15.625 / 15.625 / 15.625 | 58,695 / 182,864 / 588,303 | 4,456,448 / 5,087,232 / 5,652,480 | 823,296 / 1,437,696 / 2,002,944 |
| 5.4 | 0 / 2 / 2 | 0 / 31.25 / 15.625 | 50,071 / 149,879 / 483,960 | 4,497,408 / 4,845,568 / 5,406,720 | 774,144 / 1,105,920 / 1,675,264 |

Whole-child CPU ranges overlap. The seven frozen inputs match deployment, including the actual nameplate owner and classic tracked-recipe listener. Both engines preserved the objective digest. Evidence is in `Flux-anniversary-quest-objective-tracking-2026-12-06`. Native action timing and actual WoW memory remain pending.


### Quest badges and tooltip text

Plain native tooltip lines now skip the color-removal patterns. Classic tooltip lines still resolve quest titles before matching objectives and strip a second time when the first pass leaves a pipe. Progress, completion, native scanner and objective reads, badge paints, attribution, and Questie inputs matched the controls on both Lua engines.

| Lua | 180 repetitions of the 24-update tape | Old elapsed median ms | New elapsed median ms |
| --- | --- | ---: | ---: |
| 5.1 | Plain legacy | 290 | 242 |
| 5.1 | Colored legacy | 248 | 216.5 |
| 5.1 | Plain modern | 245 | 215 |
| 5.4 | Plain legacy | 258 | 209 |
| 5.4 | Colored legacy | 223 | 191.5 |
| 5.4 | Plain modern | 221 | 196 |

On the exact Anniversary action tape, the plain legacy path went from 1,568 color-pattern substitutions to zero and from 784 trims to 688. The colored replay applied 288 color substitutions and matched the full objective digest. Paused action heap growth matched for all three workloads. The frozen Anniversary tape cleaned up the completed 12/12 kill badge and kept the 13/25 item badge, with 48 native tooltip reads, 24 objective sets, 50 text writes, and eight badge anchor writes. Per-event elapsed on the exact short tape was near the Lua timer resolution.

The installed `Nameplates/Core.lua` SHA-256 moved from `60e3a865ebf0202d31d6eb803e07290c123f2867e4776a44f2abcc03c6fcedcc` to `7d761e475a967cbf5d8aeb7237df6708e4e1467f9c82d1e5aabfd1f13a18e86d` across all five client paths. The source and history checkpoint is `Flux-performance-action-replays-2026-12-05-mcjv2xvq`. Replays, 50 matched pairs, source identities, and controls are in `FluxUI-quest-tooltip-parse-20261206`. The deferred-player-GUID trial saved unmarked reads, and its marked replay took longer on both engines. That trial stayed in scratch. Native timing remains pending.

### Tracked recipe pane placement trials

All three Classic client shapes kept their tracked reagent rows, stock and metadata behavior, anchor priority, fallbacks, and scale conversion. Two trials read the pane's current anchor and skipped unnecessary writes. Each removed all 40 steady writes and restored a moved or extra anchor. Their 85,000-event Anniversary timing medians increased on both Lua engines. For steady spacing, Lua 5.1 baseline, readback, and readback with no candidate table took 59, 66, and 65 ms. Lua 5.4 took 46, 52, and 55 ms.

A third trial kept the existing clear and set calls and dropped the temporary candidate table. It reduced GC-paused growth from 10,880,000 to zero bytes on Lua 5.1 and from 10,200,000 to zero on 5.4. Its steady median fell from 71 to 54 ms and from 51 to 43 ms, respectively. With a moving anchor on every event, Lua 5.1 elapsed rose from 63 to 79 ms with equal process CPU medians. All three placements stayed in scratch pending evidence from native frame calls. The selected owner remains SHA-256 `74cbb30e5b1bc67255314184b0814a95a5683d7b099ccabb02127db01b126cd9`. Checkpoint, source variants, 120 initial timings, 80 follow-up timings, and modeled controls are in `FluxLogistics-tracked-quest-anchor-2026-12-06`.

### Workbench paging and interrupted crafts

Workbench Queue paging checks for the first in-flight or uncertain task before deciding whether to show recovery. A ready craft can still take priority over an uncertain task. The read-only lookup shares the task order used by Queue processing. The existing dispatch still checks full readiness.

| Lua | Client shape | 80 paging actions old → new elapsed ms | Timed process CPU median old → new ms |
| --- | --- | ---: | ---: |
| 5.1 | Forever | 45 → 28 | 46.875 → 31.25 |
| 5.1 | Classic | 47 → 27 | 46.875 → 31.25 |
| 5.4 | Forever | 37 → 25 | 46.875 → 31.25 |
| 5.4 | Classic | 39 → 24 | 31.25 → 31.25 |

With 42 blocked jobs, every pair removed 3,360 redundant readiness checks and kept 880 visible-row reads. GC-paused growth fell from 7,442.76 to 5,525.89 KiB on Lua 5.1 and from 5,726.42 to about 4,230 KiB on Lua 5.4. The sparse queue also improved. Selected and ready cases had overlapping timing ranges. Job rows, selection, paging targets, current Process state, and recovery matched. All runs dispatched zero actions.

Installed `FluxCraft/UI.lua` SHA-256 `5ff4fe4a4453e623bdff7ca1046db398d2777d7c0953160b6e06c842b3809158` → `ecbb95644714a150f09d9a749c2e256d7fcefb052ebd8eb4b6791d0407166f58`. Installed `FluxCraft/Queue.lua` SHA-256 `4079356f7a4cebbeef033c1857f86be62494f92f387b39c507274900d7bd24b5` → `95527453a846b3c17c806c19f2724f6267952fad6173b2216c8c76e4d906fd47`. The focused workspace regression is `7bcb54fa2ead1e179cf334c74a470bb4dfeee3e8ae69887da065f7686d5faa60`. All files match the five installed paths. Source, history, and settings identities are in `FluxLogistics-queue-recovery-view-source-history-2026-12-06-wqnr9_vs`. Pair data and installed regression receipts are in `FluxLogistics-queue-recovery-view-audit-2026-12-06-2p19kgn5`. Native timing remains pending.

### Forever profession filters by addon load state

The 1.60.1.71309 / 16001 replay narrowed an open 32-recipe Alchemy book to eight rows, switched to another eight, emptied the filter result, and restored all 32. It ran 12 cycles with 96 native list notifications and the same input checksum. In the FluxUI arm, the full cache preserved output, yield, and reagent order and quantity at every checkpoint. The combined arm added 48 actual Catalog refreshes and checked the same 32 normalized recipes. Catalog read the filtered list through the FluxUI bridge 48 times. The independent RecipeList projection was verified outside the action timer.

The values show owners disabled / FluxUI / both. Whole-child CPU includes setup and verification. Memory columns report absolute bytes after collection.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| 5.1 | 0 / 29 / 86 | 0 / 78.125 / 187.5 | 91,886 / 421,830 / 2,188,214 | 4,485,120 / 8,343,552 / 24,813,568 | 839,680 / 4,702,208 / 21,266,432 |
| 5.4 | 0 / 25 / 71 | 15.625 / 62.5 / 156.25 | 76,929 / 347,067 / 1,842,016 | 4,517,888 / 5,599,232 / 9,277,440 | 806,912 / 1,859,584 / 5,738,496 |

All 18 children matched their frozen sources and 14 installed source and fixture hashes at collection time. `Inventory/Professions.lua` was SHA-256 `41d039dc13612f058367366d63f09e002681cfe8030bf6e8b8ee6da8cd50144b`, `FluxCraft/Catalog.lua` was `d1abc16d72c49b33588c9dc32ebb08fcf4345393c79671cfa777b5fd2efe9361`, and the tape used pre-paging-change `FluxCraft/Queue.lua` `4079356f7a4cebbeef033c1857f86be62494f92f387b39c507274900d7bd24b5`. That queue had zero jobs. Source identities, same-tape parity, ranges and byte accounting are in `Flux-forever-native-filter-2026-12-06`. This measures the selected profession owners and excludes Workbench rendering. Native action, pixel, taint, and actual WoW memory checks remain pending.


### File-backed Lua compilation by addon load state

The audit expanded XML Include and Script imports, used the client-specific TOC gates, and preserved the required FluxUI-first order. Retail uses FluxLogistics_Standard.toc. The other four clients use the shared FluxLogistics manifest.

| Client build | FluxUI Lua files | FluxUI source bytes | FluxLogistics Lua files | FluxLogistics source bytes |
| --- | ---: | ---: | ---: | ---: |
| Retail 12.1.5.70961 | 605 | 15,823,872 | 80 | 4,208,722 |
| Forever 1.60.1.71309 | 603 | 15,354,251 | 80 | 4,208,722 |
| Classic progression 5.5.4.70631 | 602 | 15,783,095 | 80 | 4,208,722 |
| Classic Era 1.15.9.71313 | 602 | 15,370,204 | 80 | 4,208,722 |
| Anniversary 2.5.6.70577 | 602 | 15,397,010 | 80 | 4,208,722 |

Each client and engine used three rotated trials per state. Values show owners disabled / FluxUI / both. Whole-child Windows CPU includes setup and teardown. Lua, RSS, and private commit bytes are absolute post-collection measurements.

| Client | Lua | Compile-loop ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Retail | 5.1 | 0 / 394 / 490 | 0 / 406.25 / 531.25 | 192,658 / 22,871,459 / 29,726,071 | 4,599,808 / 64,659,456 / 82,231,296 | 983,040 / 61,845,504 / 79,785,984 |
| Retail | 5.4 | 0 / 340 / 398 | 15.625 / 343.75 / 437.5 | 171,421 / 19,363,375 / 24,616,551 | 4,669,440 / 33,062,912 / 40,812,544 | 970,752 / 29,782,016 / 38,006,784 |
| Forever | 5.1 | 0 / 397 / 504 | 0 / 421.875 / 562.5 | 192,256 / 22,380,000 / 29,234,922 | 4,599,808 / 64,131,072 / 81,645,568 | 978,944 / 61,394,944 / 79,323,136 |
| Forever | 5.4 | 0 / 359 / 459 | 0 / 390.625 / 484.375 | 171,035 / 19,068,345 / 24,321,831 | 4,665,344 / 32,735,232 / 40,374,272 | 970,752 / 29,556,736 / 37,642,240 |
| Classic progression | 5.1 | 0 / 428 / 521 | 15.625 / 453.125 / 562.5 | 192,109 / 22,805,343 / 29,660,034 | 4,599,808 / 64,577,536 / 82,100,224 | 978,944 / 61,763,584 / 79,912,960 |
| Classic progression | 5.4 | 0 / 328 / 425 | 15.625 / 343.75 / 437.5 | 170,896 / 19,306,533 / 24,559,788 | 4,665,344 / 32,927,744 / 40,660,992 | 970,752 / 29,519,872 / 37,933,056 |
| Classic Era | 5.1 | 0 / 402 / 498 | 0 / 421.875 / 531.25 | 192,107 / 22,386,232 / 29,240,603 | 4,599,808 / 64,294,912 / 81,752,064 | 978,944 / 61,489,152 / 79,699,968 |
| Classic Era | 5.4 | 0 / 332 / 422 | 0 / 359.375 / 453.125 | 170,896 / 19,067,243 / 24,320,178 | 4,669,440 / 32,579,584 / 40,325,120 | 974,848 / 29,265,920 / 37,392,384 |
| Anniversary | 5.1 | 0 / 417 / 502 | 15.625 / 421.875 / 531.25 | 192,115 / 22,418,059 / 29,273,070 | 4,599,808 / 64,065,536 / 81,797,120 | 974,848 / 61,194,240 / 79,679,488 |
| Anniversary | 5.4 | 0 / 340 / 420 | 0 / 359.375 / 437.5 | 170,900 / 19,085,286 / 24,338,861 | 4,665,344 / 32,636,928 / 40,325,120 | 966,656 / 29,224,960 / 37,490,688 |

The benchmark compiles each file and holds the resulting Lua functions through collection. Execution of Lua chunks, widget creation, SavedVariables, and inline XML handlers fall outside this measurement. FluxUI has 35 inline XML and binding script bodies per client outside the Lua-file timings.
The frozen sources preserve every byte. Compiler inputs omit only the leading three-byte UTF-8 marker in 10 source paths because desktop Lua 5.1 rejects that marker. Both original and normalized identities are in the manifest.
90 fresh below-normal priority child processes matched the expected chunk count and byte totals. Installed and frozen files were rehashed after the run. Raw samples, peak RSS, retained growth, exact inputs, and timing ranges are in Flux-compiled-package-startup-2026-12-06. A later readback rehashed 3,523 installed files against the compilation snapshot and found only the five status tooltip copies changed. Native startup, idle and actual WoW allocation remain pending.


### Status tooltip hover height reads

The 50 ms visible-hover ticker now uses the height already accepted by its cursor check. Across 40 scaled callbacks, GetStringHeight reads fell from 40 to zero. The fallback route went from 80 reads to 40. Native rectangle, cursor and line-count reads, tooltip paints, and active keys matched.

| Lua | Callback case | Old elapsed median ms | New elapsed median ms |
| --- | --- | ---: | ---: |
| 5.1 | Scaled single line, 85,000 calls | 184 | 174 |
| 5.1 | Scaled wrapped, 85,000 calls | 177 | 170 |
| 5.1 | Fallback height, 60,000 calls | 133 | 125 |
| 5.4 | Scaled single line, 85,000 calls | 147 | 139 |
| 5.4 | Scaled wrapped, 85,000 calls | 152 | 141 |
| 5.4 | Fallback height, 60,000 calls | 105 | 98 |

Process CPU ranges overlap, and GC-paused growth matched for each replay. Both Lua engines passed the focused ticker, all-stat, combat-stat and layout suites. The cursor grid checked 16,800 old/new comparisons per engine, including native scaled geometry and fallback rectangles.

Installed StatusBars/FluxInfoFrame.lua SHA-256 moved from a3db6321c318f990c2e6ff1e4bf63daeaa8a451bfbc38a489179315cd851512c to 164602f9ae7463c9d65b003ca05f88a405b41eb6fd58f06d90e48e355438076e across five client paths. The verified source and history checkpoint is Flux-performance-action-replays-2026-12-05-mcjv2xvq. Raw pairs and installed receipts are in FluxUI-info-hover-height-20261206. Native timing remains pending.


### Retail mail attachment editing by addon load state

The Retail 12.1.5.70961 replay made 24 visits to an outgoing draft with eleven occupied slots and a separate ordinary inbox. Each visit attached a carried stack of 20 to slot 12 and removed it to the same carried slot. All arms matched 312 modeled inputs, 48 attachment checks, the final draft's 66 items, and the original carried 20. No arm sent mail or queued a transfer.

FluxUI matched 768 native carried slot reads and 48 publications. The combined arm added 120 MailStorage frame notifications, 48 bag notifications, 192 inbox header reads, 96 bag capacity and free-slot reads, and 48 Storage.View checks. Ordinary inbox attachment metadata and draft metadata remained unread by the companion on this path.

Values show owners disabled / FluxUI / both. Whole-child CPU includes setup and verification, and the short action timing approaches the timer resolution.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| 5.1 | 1 / 5 / 6 | 0 / 31.25 / 31.25 | 64,907 / 722,866 / 1,287,663 | 4,440,064 / 6,393,856 / 7,479,296 | 802,816 / 2,752,512 / 3,837,952 |
| 5.4 | 0 / 4 / 4 | 15.625 / 15.625 / 31.25 | 54,961 / 447,794 / 939,927 | 4,485,120 / 5,832,704 / 6,463,488 | 790,528 / 2,101,248 / 2,723,840 |

All 18 children matched their 22 frozen sources and rehashed installed inputs. FluxLogistics FluxCraft/MailStorage.lua was SHA-256 426a964d5fa8ec2141ddce0920fce33d8392885a7014b65060f956a7865fc74f. FluxUI Inventory/Store.lua was df32b8104dd1b45f1da5ffaac545fa621f10ead01a39fe4f391a641e69c6d817. The full identities, raw trials, medians and ranges are in Flux-retail-outgoing-attachment-2026-12-06. The companion MailStorage events and view checks are included. Rendering and actual in-game memory remain pending.


### Forever Catalog fixed reagent slot trials

The Forever profession filter tape refreshes the full 32-recipe Catalog, including recipes hidden by the current list filter. Both builds observed a genuine yield and reagent quantity change on a hidden recipe. They also kept the same distinct alternative ordering, invalid-item handling, all 48 refreshes, and all 1,536 native reads for each recipe fact.

The trial creates the option list and duplicate set only when a reagent slot has a second distinct item. A fixed recipe with two slots can skip all four temporary tables. The exact filter tape removed 6,144 of those tables.

| Lua | Action median ms | Whole-child CPU median ms | Paused growth bytes |
| --- | ---: | ---: | ---: |
| 5.1 | 90 → 92 | 203.125 → 203.125 | 19,608,423 → 19,044,163 |
| 5.4 | 75 → 74 | 140.625 → 156.25 | 14,112,896 → 13,645,952 |

The second trial kept the original iterator protocol and used a CPU sampling barrier around the action. Its 96-event Lua 5.1 CPU median was 156.25 ms in both arms. Lua 5.4 moved from 140.625 to 125 ms. Across the 384-event controls, the median paired elapsed difference was zero on 5.1 and +2 ms on 5.4. The retained heap delta matched. The paired CPU values overlap and vary in 15.625 ms steps. The tighter trial is SHA-256 a7bb42a9d69ba92a7cf01d1d31096bee80ed7af4e273cfcb36006aa9c1b889d8. Phase data is in phase-filter-timings.json under the same evidence folder.

Timing ranges overlap on the full action. The shipped Catalog keeps its existing path. The exact fixture, options and hidden-recipe controls, source identities, and paired timings are in FluxLogistics-forever-filter-slot-audit-2026-12-06-ccj1k5b5. Checkpoint source, history and settings identities are in FluxLogistics-fixed-reagent-slot-source-history-2026-12-06-vhtp4hty.


### Full FluxLogistics manifest at cold startup by addon state

Cold startup now executes all 80 FluxLogistics Lua files listed by each installed TOC in the combined arm. The two FluxUI arms execute the same 19 selected core and inventory files as the earlier inventory tape. Retail uses FluxLogistics_Standard.toc. Each of the other installed client shapes uses its shared manifest.

Every arm receives the same modeled startup inputs for 24 carried items and 24 persisted recipes. Both FluxUI arms read 128 container slots, prepare the HUD once, start Inventory once, and retain all 24 recipes. The combined arm also migrates legacy account and character data, initializes its queue, binds the carried provider once, and announces READY once. It creates 14 modeled frames, handles 22 startup frame callbacks in the three Classic client shapes and 25 on Retail and Forever, and refreshes the closed profession Catalog twice. The Workbench stays closed.

Each row shows owners disabled / FluxUI / both. Whole-child CPU includes setup and verification. Lua, RSS, and private commit bytes are absolute after collection.

| Client build | Lua | Startup wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Retail 12.1.5.70961 | 5.1 | 0 / 13 / 121 | 15.625 / 15.625 / 125 | 102,367 / 1,053,399 / 7,259,503 | 4,521,984 / 6,475,776 / 18,882,560 | 864,256 / 2,830,336 / 15,380,480 |
| Retail 12.1.5.70961 | 5.4 | 0 / 11 / 107 | 0 / 15.625 / 125 | 83,614 / 662,586 / 5,856,646 | 4,497,408 / 5,869,568 / 12,763,136 | 811,008 / 2,166,784 / 9,052,160 |
| Forever 1.60.1.71309 | 5.1 | 0 / 13 / 122 | 15.625 / 15.625 / 125 | 102,369 / 1,053,308 / 7,424,010 | 4,521,984 / 6,492,160 / 19,107,840 | 872,448 / 2,850,816 / 15,544,320 |
| Forever 1.60.1.71309 | 5.4 | 0 / 13 / 111 | 0 / 15.625 / 125 | 83,616 / 662,495 / 5,955,345 | 4,501,504 / 5,910,528 / 12,976,128 | 823,296 / 2,207,744 / 9,326,592 |
| Classic progression 5.5.4.70631 | 5.1 | 0 / 13 / 127 | 15.625 / 15.625 / 140.625 | 102,377 / 1,055,094 / 8,564,509 | 4,517,888 / 6,676,480 / 19,316,736 | 868,352 / 3,022,848 / 16,011,264 |
| Classic progression 5.5.4.70631 | 5.4 | 0 / 11 / 108 | 15.625 / 15.625 / 140.625 | 83,624 / 663,747 / 6,717,304 | 4,501,504 / 5,840,896 / 13,877,248 | 811,008 / 2,142,208 / 10,166,272 |
| Classic Era 1.15.9.71313 | 5.1 | 0 / 12 / 123 | 0 / 15.625 / 140.625 | 102,361 / 1,054,968 / 8,283,736 | 4,521,984 / 6,549,504 / 19,136,512 | 868,352 / 2,904,064 / 15,839,232 |
| Classic Era 1.15.9.71313 | 5.4 | 0 / 11 / 115 | 0 / 15.625 / 125 | 83,608 / 663,621 / 6,540,196 | 4,497,408 / 5,877,760 / 13,492,224 | 815,104 / 2,183,168 / 9,850,880 |
| Anniversary 2.5.6.70577 | 5.1 | 0 / 13 / 126 | 15.625 / 15.625 / 140.625 | 102,377 / 1,055,080 / 8,381,093 | 4,517,888 / 6,676,480 / 19,116,032 | 868,352 / 3,026,944 / 15,613,952 |
| Anniversary 2.5.6.70577 | 5.4 | 0 / 11 / 109 | 0 / 15.625 / 125 | 83,624 / 663,733 / 6,601,696 | 4,497,408 / 5,849,088 / 13,615,104 | 811,008 / 2,150,400 / 9,904,128 |

The combined arm spent most startup wall time loading and executing the manifest before the lifecycle events. The lifecycle phase was 1–2 ms in most samples. That phase includes listener dispatch, the modeled next-frame work, migration, provider binding and closed-window refresh.

A separate allocation trace pauses the collector around each module's parse and top-level execution, then restarts it before the startup events. Those values show transient work inside the selected Lua interpreter. The uninstrumented child runs above establish the collected-memory and whole-child CPU baselines.

| Client shape | Lua | Three highest top-level execution growth sites in bytes |
| --- | --- | --- |
| Retail | 5.1 | FluxCraft/CraftOutputLegacy.lua 333,088, FluxCraft/CraftOutputModernPerks.lua 138,944, FluxCraft/CraftOutputGems.lua 117,936 |
| Retail | 5.4 | FluxCraft/CraftOutputLegacy.lua 221,792, FluxCraft/CraftOutputModernPerks.lua 111,048, FluxCraft/CraftOutputGems.lua 83,032 |
| Forever | 5.1 | FluxCraft/CraftOutputLegacy.lua 333,088, FluxCraft/SkillRanges.lua 196,910, FluxCraft/CraftOutputModernPerks.lua 138,944 |
| Forever | 5.4 | FluxCraft/CraftOutputLegacy.lua 221,792, FluxCraft/SkillRanges.lua 130,646, FluxCraft/CraftOutputModernPerks.lua 111,048 |
| Classic progression | 5.1 | FluxCraft/SkillRanges.lua 527,888, FluxCraft/CraftOutputLegacy.lua 333,088, FluxCraft/CraftOutputModernPerks.lua 140,224 |
| Classic progression | 5.4 | FluxCraft/SkillRanges.lua 264,248, FluxCraft/CraftOutputLegacy.lua 221,792, FluxCraft/CraftOutputModernPerks.lua 111,816 |
| Classic Era | 5.1 | FluxCraft/CraftOutputLegacy.lua 333,088, FluxCraft/CraftOutputModernPerks.lua 138,944, FluxCraft/CraftOutputGems.lua 117,936 |
| Classic Era | 5.4 | FluxCraft/CraftOutputLegacy.lua 221,792, FluxCraft/CraftOutputModernPerks.lua 111,048, FluxCraft/CraftOutputGems.lua 83,032 |
| Anniversary | 5.1 | FluxCraft/CraftOutputLegacy.lua 333,088, FluxCraft/SkillRanges.lua 194,814, FluxCraft/CraftOutputModernPerks.lua 138,944 |
| Anniversary | 5.4 | FluxCraft/CraftOutputLegacy.lua 221,792, FluxCraft/SkillRanges.lua 127,782, FluxCraft/CraftOutputModernPerks.lua 111,048 |

The 90 matched load-state children and 30 module-trace children used 515 exact installed files and fixtures. Raw observations, timing ranges, per-file compile and execution data, and source fingerprints are in Flux-full-companion-startup-2026-12-06. Native WoW startup, whole FluxUI initialization, and frame-time and memory attribution remain pending.


### Classic Era player casts by addon load state

The Classic Era 1.15.9.71313 tape sent 192 notifications and 704 frame steps for 48 player spell starts. All arms matched 16 ordinary cast completions, 16 interrupts, and 16 channels. FluxUI processed 112 owned notifications, read 32 cast and 16 channel facts, wrote 704 modeled progress values, and faded each cast once.

FluxLogistics processed 160 registered cast notifications in the combined arm. Its 48 checks kept normal player casts separate from crafting, with no companion cast-time reads, craft publications, Catalog refreshes or queue writes.

Values show owners disabled / FluxUI / both. Whole-child CPU includes setup and verification. The timer resolution is coarse for this short action.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| 5.1 | 1 / 7 / 7 | 15.625 / 15.625 / 62.5 | 70,533 / 643,211 / 2,682,758 | 4,505,600 / 6,164,480 / 10,141,696 | 868,352 / 2,519,040 / 6,500,352 |
| 5.4 | 1 / 6 / 6 | 15.625 / 31.25 / 46.875 | 60,579 / 541,912 / 2,186,396 | 4,513,792 / 5,500,928 / 7,520,256 | 802,816 / 1,761,280 / 3,776,512 |

All 17 frozen files matched the installed files after the 18 runs. FluxUI UnitFrames/FluxCastBar.lua SHA-256 was 2642bf8d6f51e056d72f269ab172709e28284796a7a094bf3672836b1cfa84dc. FluxLogistics FluxCraft/Execution.lua was 5d410a463f300ca5b88248b9669972fbbe77a5044859f7440549aec3d8e92150. Source identities, registered events, raw bytes and timing ranges are in Flux-era-player-cast-lifecycle-2026-12-06.


### Forever Settings slider hidden fill work

The Forever native MinimalSliderTemplate keeps its visible native slider art, value text and existing commit behavior. The addon no longer creates its permanently hidden custom fill for that template. The other four client branches keep all custom track, fill and thumb art.

Across 48 direct drag callbacks, the native path dropped 55 hidden accent reads, 55 track-width reads and 220 hidden texture writes. It kept the same 55 visible value text paints and 50 setters. The deferred replay kept its two setters. A fresh native range uses one fewer texture in the fixture.

| Lua | Scope | Elapsed median ms | Whole-child CPU median ms |
| --- | --- | ---: | ---: |
| 5.1 | Native direct drag, 42,000 iterations | 206 → 165 | 250 → 187.5 |
| 5.1 | Native deferred drag, 42,000 iterations | 88 → 63 | 109.375 → 62.5 |
| 5.1 | Cached refresh, 16,000 iterations | 179 → 144 | 187.5 → 156.25 |
| 5.1 | Cold native construction, 410 iterations | 16 → 14 | 31.25 → 15.625 |
| 5.1 | Custom skin control, 42,000 iterations | 209 → 206 | 234.375 → 250 |
| 5.4 | Native direct drag, 42,000 iterations | 174 → 139 | 203.125 → 171.875 |
| 5.4 | Native deferred drag, 42,000 iterations | 77 → 57 | 93.75 → 78.125 |
| 5.4 | Cached refresh, 16,000 iterations | 153 → 125 | 156.25 → 140.625 |
| 5.4 | Cold native construction, 410 iterations | 15 → 12 | 15.625 → 15.625 |
| 5.4 | Custom skin control, 42,000 iterations | 164 → 156 | 187.5 → 187.5 |

Across 410 cold modeled ranges, retained Lua growth fell by 449,360 bytes on Lua 5.1 and 321,440 bytes on 5.4. Warm allocation matched. Custom skin CPU spreads overlap, and its visible writes, heap and cached setter state match.

All five installed copies match the tested AddonOptions/FluxOptionsWidgets.lua SHA-256 11bd4f00254ec43109ea142b4aca519f2aa547a16fd5dbac36fe007fbfddc88b. The original owner was cc12edd7fecd3b25259218628acfb6756c2d4d95fbb42c48052d8652fddf755f. The verified source and history checkpoint is Flux-performance-action-replays-2026-12-05-mcjv2xvq. The old/new pairs and installed two-engine fixture receipts are in FluxUI-native-slider-fill-branch-20261206.


### Profession perk scope lists at startup

The private perk index reuses a list when recipes have the same single scope. Any recipe with overlapping scopes keeps its own ordered list. The compiled data still contains 821 recipe keys, 827 scope memberships and six overlaps. The fixture found 32 retained list objects after collection, down from 821.

The only shipped reader still reads each scope and checks its live profession config and earned state. Successful lookup still creates fresh modifier records. Both engines match exact per-recipe values and pass a synthetic triple-membership test, including repeated scope ordering. The Retail and Forever workflows keep the same scope access and the first-use path.

| Lua | 500 index builds elapsed median ms | Collected growth bytes for the retained index | Collected full companion startup savings bytes |
| --- | ---: | ---: | ---: |
| 5.1 | 110 → 62 | 138,680 → 75,560 | 63,120 |
| 5.4 | 92 → 49 | 111,920 → 55,112 | 56,808 |

The collected Lua heap reduction reproduced in all five startup models. Full startup CPU and process memory varied across matched pairs. The isolated timer measures repeated index construction after compiling the source.

Installed FluxCraft/CraftOutputModernPerks.lua SHA-256 moved from c3d63a8c9967acccc81863a106744d525f37341ab2baf6f451267d15f83e1e38 to 38ddde0b596ab90b439a4727ddb1cd9e643d875750a11e1ec01a154bb7a01c91 across all five paths. The verified source and history checkpoint, exact parity pairs and installed two-engine receipts are in FluxLogistics-shared-single-perk-scope-2026-12-06.


### Open mailbox routing plan reuse

The inbox still fully rereads headers and observes live row positions. When a completed scan retains the same storage entries, the routing work and lane lists can be reused. Completion markers still reset for each completed scan. A changed storage row, failed plan build or new visit keeps the rebuild path.

With 90 recognized parcels and 240 inbox updates, the repeat replay kept all 21,600 header rereads and dropped plan builds from 240 to zero. Attachment reads and mail mutations were both zero in this tape. Retained Lua bytes matched. Changed-row controls rebuilt on each update and preserved the original outcomes.

| Lua | Scope | Elapsed median ms | Phase CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | 0 parcels, 600 updates, stable | 3 → 2 | 0 → 0 | 1,396,800 → 1,281,600 |
| 5.1 | 30 parcels, 300 updates, stable | 33 → 29 | 31.25 → 31.25 | 2,757,688 → 1,946,488 |
| 5.1 | 90 parcels, 160 updates, moving | 75 → 76 | 78.125 → 78.125 | 10,016,116 → 10,016,116 |
| 5.1 | 90 parcels, 240 updates, stable | 82 → 71 | 78.125 → 62.5 | 7,194,328 → 4,886,488 |
| 5.4 | 0 parcels, 600 updates, stable | 2 → 2 | 0 → 0 | 1,041,600 → 940,800 |
| 5.4 | 30 parcels, 300 updates, stable | 37 → 29 | 31.25 → 31.25 | 1,951,288 → 1,315,288 |
| 5.4 | 90 parcels, 160 updates, moving | 64 → 64 | 62.5 → 62.5 | 7,234,676 → 7,234,676 |
| 5.4 | 90 parcels, 240 updates, stable | 73 → 64 | 78.125 → 62.5 | 5,032,408 → 3,233,368 |

Process CPU ranges overlap, especially in the sparse and every-changing controls. The Retail outgoing attachment tape also matched prior slot, inbox, and stock behavior, and both engines passed the focused storage, packing, wire, and budget suites.

Installed FluxCraft/MailStorage.lua SHA-256 moved from 426a964d5fa8ec2141ddce0920fce33d8392885a7014b65060f956a7865fc74f to bf290b3d53e088fd77fcd39011a7c2297d66071c3806ce69e2e33923fab00fd6. The installed regression SHA-256 is 2a6e0f80112f3c0efdbb9f7771e3e53c0da3842fb8523f4df66c04efda61587f. All five paths match. The exact source and history checkpoint is FluxLogistics-mailbox-plan-source-history-2026-12-06-wirtx9r3. Raw receipts, pairs, changed-row test and installed checks are in FluxLogistics-mailbox-plan-audit-2026-12-06-nx0yhgop.


### Mists personal bank bag replacement by addon load state

The Mists 5.5.4.70631 personal-bank replay grows an already-purchased empty bag from eight to 16 slots, places the carried stack in slot 12, withdraws it and restores the eight-slot bag. All 24 cycles match 336 inputs and 96 phase checks. The final tracked stack totals are ten in the bank and four carried. This models replacement through BAG_UPDATE and BAG_UPDATE_DELAYED, with zero bag purchases.

FluxUI reads 1,344 slots across all four phases in the selected bank container and 2,112 slots overall. After the warm scan, the main bank and second bank bag make zero slot reads. The combined arm adds 96 bridge callbacks, 96 native BAG_UPDATE_DELAYED callbacks, 96 NetworkUI refreshes, 96 NetworkInventory snapshots, 96 stock index builds and 96 visible Bank tile outcomes. Those counts describe actual owner calls and modeled widget readbacks.

Eight additional snapshot stack captures in a separate two-cycle control all went through the scheduled NetworkUI refresh, then Network.Snapshot, then NetworkInventory.Snapshot. The capacity-only growth and shrink steps still publish a real bank generation.

Values show owners disabled / FluxUI / both. Whole-child CPU includes setup and verification.

| Lua | Action wall ms | Whole-child CPU ms | Lua heap bytes | Child RSS bytes | Private commit bytes |
| --- | ---: | ---: | ---: | ---: | ---: |
| 5.1 | 1 / 11 / 54 | 0 / 31.25 / 93.75 | 71,253 / 789,408 / 2,149,645 | 4,460,544 / 7,659,520 / 18,894,848 | 823,296 / 4,030,464 / 15,400,960 |
| 5.4 | 1 / 10 / 41 | 0 / 15.625 / 62.5 | 60,029 / 483,219 / 1,599,480 | 4,497,408 / 6,721,536 / 14,446,592 | 786,432 / 2,981,888 / 11,124,736 |

The installed Watch owner was SHA-256 277b1c21dfff274c0fa1af14a710fc1ac02d0592c56cdce492630f1a546a1b4a and Bank was f6d39536fb5aecc9174f2b6d43ed4ec4d03bda180f1c30e5e9814218499d4983. The companion NetworkInventory owner was 3a3bf4dc0df544b69e566f2a182a9e1c7592a12ebc47a27d5abd717c47b4cf01 and NetworkUI was 13e8494e861b61bc15fa7d68d84b263780d2d1b9612717a8734a0930da592d49. Full source and fixture hashes, raw trials and ranges are in Flux-mists-legacy-bank-bag-2026-12-06.


### Vendor Junk row metadata reuse

Merchant Junk and Useful rows read item fields once for both row layout and name painting when the current name, link and quality are usable. The common display helper keeps its original lookup for incomplete or protected metadata. The row still updates icons, text, quality color and tooltip link from the current input.

The 48-wheel-event fixture plus one refresh produced 833 visible row paints. Complete table or aliased tuple reads fell from 1,666 to 833. Separate native tuple API reads fell from 3,332 to 1,666. With every fourth item missing quality, reads fell from 1,666 to 1,041. Geometry, scheduled update cadence and visible output matched.

| Lua | Item provider | 14,000 scrolls elapsed median ms | Whole-child CPU median ms |
| --- | --- | ---: | ---: |
| 5.1 | Complete table | 532 → 435 | 562.5 → 468.75 |
| 5.1 | Complete aliased tuple | 572 → 462 | 609.375 → 468.75 |
| 5.1 | Complete separate tuple | 656 → 507 | 656.25 → 562.5 |
| 5.1 | Mixed incomplete | 536 → 490 | 562.5 → 484.375 |
| 5.4 | Complete table | 440 → 373 | 453.125 → 406.25 |
| 5.4 | Complete aliased tuple | 428 → 339 | 437.5 → 375 |
| 5.4 | Complete separate tuple | 484 → 383 | 500 → 406.25 |
| 5.4 | Mixed incomplete | 433 → 386 | 453.125 → 406.25 |

The expanded fixture verifies seeded list changes, clicks, tier filters, protected link and quality, and newly available names. Existing and expanded tests passed both engines against the installed paths. Retained and paused heap observations were effectively unchanged.

Installed Inventory/Restock/Junk/FluxVendorJunkPanel.lua moved from SHA-256 e6140c3ecfeb7b275b65f817490f67c61299901ef98291d90928df2a9adb1f19 to 538d2ffc3cd915e12b6899fead51a42a8793cba9c9f9abeeb6d58f4e88df559e. All five copies match. The dated source and history checkpoint is Flux-performance-action-replays-2026-12-05-mcjv2xvq. The old/new pairs and installed two-engine fixture receipts are in FluxUI-junk-row-item-field-reuse-20261206.


### Ranked Cooking output records at startup

The prior startup trace ranked CraftOutputLegacy among the largest top-level allocation sites. Markers in the exact source identify the ranked Cooking loop at 49,600 temporary bytes on Lua 5.1 and 33,128 on 5.4. The largest literal stock table used 63,392 and 40,552 bytes. The allocation markers run in separate desktop children.

The trial shares common data for each ranked dish and keeps the amount keyed by the exact learned recipe ID. It kept the canonical data for all 499 stock recipes, 271 fallback item mappings and 111 ranked recipe IDs. The rank checks accept both audited Retail builds and reject the same wrong item, wrong profession, unverified rank and unknown build inputs. Unique rule records fell from 499 to 425.

| Lua | Isolated collected growth bytes | Full modeled startup heap savings bytes | Warm rank-only paired elapsed difference ms | Warm rank-only paired CPU difference ms |
| --- | ---: | ---: | ---: | ---: |
| 5.1 | 286,698 → 263,530 | 23,067–23,416 | +7 | 0 |
| 5.4 | 194,672 → 179,496 | 15,069 | +4 | 0 |

The collected Lua heap reduction reproduced across the five cold models. Both engines preserved the exact output and native fact-read counts. The GC-running warm test had higher paired elapsed medians for rank lookups and mixed workloads, with paired CPU near its timer resolution. The existing ranked Cooking path stays installed.

CraftOutputLegacy.lua remains SHA-256 a537e0a9aff7f40492a4cbec514c3b89aa134295763ca2d7b4d6ba8a3fd4834f. The trial SHA-256 is 09ca650ae4977a8a74dc45b37040dc4da7be0168f0706e378fae375a399b576e. The verified source and history checkpoint, exact allocation attribution, before/after trials and warm phase receipts are in FluxLogistics-legacy-yield-startup-2026-12-06.


### Linked profession requirement formatting at idle

The linked profession watcher continues to validate the current native selection before and after each tool refresh. The same 600-second tape reads 800 tool sets, 1,600 recipe-info facts, and 1,600 item links in each arm. The settled caption stays visually identical with zero label writes.

The trial uses a scalar caption path when one or two ordinary requirement records share the same state and no prior attempt is present. Exact text, warning text, deduplication, partial and changed tools, dynamic labels, and protected-input fallbacks are covered by 4,942 formatter comparisons per engine. The client, workspace and target-load fixtures also pass both engines.

| Lua | Modeled duration | Elapsed median ms | Phase CPU median ms | Paused Lua growth bytes |
| --- | ---: | ---: | ---: | ---: |
| 5.1 | 60 s | 3 → 3 | 0 → 0 | 198,560 → 135,840 |
| 5.1 | 600 s | 34 → 34 | 31.25 → 31.25 | 1,984,160 → 1,356,960 |
| 5.1 | 2,400 s | 124 → 127 | 125 → 125 | 7,936,160 → 5,427,360 |
| 5.4 | 60 s | 3 → 2 | 0 → 0 | 165,920 → 111,520 |
| 5.4 | 600 s | 24 → 24 | 31.25 → 31.25 | 1,657,760 → 1,113,760 |
| 5.4 | 2,400 s | 100 → 98 | 93.75 → 93.75 | 6,630,560 → 4,454,560 |

The steady 600-second tape cuts paused allocation by about a third on both engines, with the same retained heap delta and elapsed and CPU medians. Changing state still paints all 800 captions with equal paused growth. The paired elapsed medians for that control rose by 1 ms on Lua 5.1 and 2 ms on Lua 5.4. The installed formatter stays in place.

FluxCraft/Locale.lua remains SHA-256 81ac47e1d726748c30c3f4ab26a93057acbd3390cd7251b41adaa152fd43b792. The trial is 829c70c96f91a0962bda2265bef6c4ab283740dc80993fc7cde65e1840b23a6e. Source checkpoint and working settings identities are in FluxLogistics-requirement-text-source-history-2026-12-06-x1yx62t0. Terminal timing and parity receipts are in FluxLogistics-requirement-text-audit-2026-12-06-usrmxmec.


### Craft queue vendor readiness

The readiness gate now inspects the primary vendor action and supplemental vendor receipts directly. An uncertain vendor receipt outside active dispatch still requires confirmation. The queue retains its sorted display and procurement list for callers that request it.

The grouped case executed 300 readiness queries over 42 accepted jobs with four persisted uncertain vendor receipts apiece. Both arms selected the current-profession task in job 42 with batch size 3. List builds fell from 51,000 to zero. Both arms made 25,500 process checks and 25,800 execution-capacity reads and retained equal post-GC bytes. The mixed issued and dispatching case avoided 34,800 list builds with its original decisions and execution-capacity checks.

| Lua | Tape | Elapsed median ms | Phase CPU median ms | Temporary Lua bytes | List builds |
| --- | --- | ---: | ---: | ---: | ---: |
| 5.1 | group | 146 → 100 | 140.625 → 109.375 | 12609961 → 4041961 | 51000 → 0 |
| 5.1 | single | 96 → 87 | 93.75 → 78.125 | 8121961 → 4041961 | 51000 → 0 |
| 5.1 | mixed | 83 → 51 | 78.125 → 46.875 | 9672361 → 3825961 | 34800 → 0 |
| 5.1 | none | 87 → 96 | 78.125 → 93.75 | 4041961 → 4041961 | 0 → 0 |
| 5.1 | sparse | 14 → 12 | 15.625 → 15.625 | 1382761 → 1046761 | 4200 → 0 |
| 5.4 | group | 118 → 71 | 125 → 78.125 | 11290378 → 3538378 | 51000 → 0 |
| 5.4 | single | 74 → 56 | 78.125 → 62.5 | 7210378 → 3538378 | 51000 → 0 |
| 5.4 | mixed | 85 → 46 | 93.75 → 46.875 | 8407978 → 3118378 | 34800 → 0 |
| 5.4 | none | 61 → 58 | 62.5 → 62.5 | 3538378 → 3538378 | 0 → 0 |
| 5.4 | sparse | 9 → 7 | 15.625 → 0 | 1219978 → 917578 | 4200 → 0 |

Seven installed suites passed on each Lua engine. Both installed files matched all five clients before and after the checks. The Queue owner changed from SHA-256 `95527453a846b3c17c806c19f2724f6267952fad6173b2216c8c76e4d906fd47` to `6804e1166d91c88fbb31fdfe103688cb1086c49dd6e0363f14749edd63f0799c`. The updated queue test is `8119720ea5dc198314da8282469faaf409266b862d79813dd80bfff0ac908426`.

The external source and history checkpoint is `FluxLogistics-queue-acquisition-gate-source-history-2026-12-06-dxat80m_`. Raw pairs, exact manifests, and installed verification are in `FluxLogistics-queue-acquisition-gate-audit-2026-12-06-nhwwv9ic`. Phase CPU is the dedicated Lua child sampled over the measured phase. Temporary Lua bytes are GC-paused growth. Native WoW queue timing remains pending.


### Classic Era trained Alchemy cap and reopen

The Era model warms a 32-recipe Alchemy book, closes it, changes trained cap from 150 to 225 with earned rank still 150, then reopens. All three load states matched six inputs and digest 147183474. Five native-shaped notifications and one modeled trainer effect were replayed. The tape made zero trainer purchases.

FluxUI handled four notifications, read the Skills pane twice, and published two reopened scans with 64 recipe, 64 item, and 128 reagent reads. FluxLogistics added five events, two closed refresh callbacks and one reopened refresh. It made one Era stored-output resample and three catalogue publications with four skill-line, 64 recipe, 32 item, 64 reagent, and 32 spell-link reads. The closed book made zero native recipe scans. The companion made zero bridge catalogue reads and queue revalidations.

| Lua | Load state | Child CPU ms | Tape elapsed ms | Post-GC Lua bytes | Post-GC RSS bytes | Peak RSS bytes | Private bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 5.1 | off | 0 | 0 | 103384 | 4513792 | 4513792 | 868352 |
| 5.1 | ui | 15.625 | 4 | 370174 | 5984256 | 5984256 | 2338816 |
| 5.1 | both | 46.875 | 7 | 2447514 | 9908224 | 9908224 | 6266880 |
| 5.4 | off | 0 | 0 | 87374 | 4521984 | 4521984 | 823296 |
| 5.4 | ui | 15.625 | 4 | 307897 | 5578752 | 5578752 | 1843200 |
| 5.4 | both | 46.875 | 6 | 2016457 | 7921664 | 7921664 | 4182016 |

These are medians of three independent below-normal Lua processes per load state. Child CPU includes setup and verification. Lua byte counts include the fixtures. Windows RSS and private memory were sampled after explicit collection. Timer granularity is material in the smallest measurements.

The frozen inventory profession owner has SHA-256 `41d039dc13612f058367366d63f09e002681cfe8030bf6e8b8ee6da8cd50144b`. This tape froze Queue.lua at `95527453a846b3c17c806c19f2724f6267952fad6173b2216c8c76e4d906fd47` before the vendor-gate update. All 14 frozen source and fixture inputs were rechecked. The raw CSV is `Flux-era-trained-rank-2026-12-06/era-trained-rank-raw.csv`, SHA-256 `3a2fc2719537455dec343d20a645142ee3045e66e4b4847e2c8209b31dc1880b`.


### Mists empty bank bag capacity reuse trial

The earlier Mists same-scene tape supplied 336 inputs with digest 539120374. It cycled an empty bank bag from 8 to 16 slots, deposited into slot 12, withdrew, and restored the smaller bag, 24 times. The recorded trial kept all 96 published Bank generations, 96 view refreshes, 96 snapshot reads, bank and carried counts, and physical slot reads. It avoided 42 index builds across capacity-only updates. All deposit and withdrawal phases still rebuilt.

| Lua | Index builds | Tape elapsed ms | Whole-child CPU ms | Temporary Lua bytes |
| --- | ---: | ---: | ---: | ---: |
| 5.1 | 96 → 54 | 49 → 38 | 78.125 → 78.125 | 9760413 → 6523162 |
| 5.4 | 96 → 54 | 46 → 38 | 78.125 → 62.5 | 6875612 → 4647849 |

The four compatibility controls removed the optional content-generation accessor. All 96 rebuilds were restored. Review found three further dependencies before deployment. An eager account-total control failed on both engines because the candidate copied the memoized account free slots. An item-data control resolved item 451 to its loaded name on a baseline capacity refresh and still showed its numeric fallback in the trial. The inventory path can also reenter while reading the live store or capacity. Existing bank publication and retry tests passed all 34,772 checks per engine under staged source redirection. The original sources match all five installed client copies. The account control and exact installed readbacks are recorded in `account-capacity-control.json`.

Trials and file identities are in `Flux-bank-capacity-refresh-2026-12-06`. This trial used Bank candidate SHA-256 `9f56d73e0ec8647237822991a65ee139bbb442ba3e74e2f61072d95292cc2fc1`, NetworkInventory candidate `f5d281ede1180e83bb92decf9fc3084431b2060ccbd13e50dc403d5876743ccd`, and Network candidate `9e5cb38bbf4b3618c8d51d5bf8e198a52b35bcf71d3011a481e90225651a8dfc`. Both Git bundles passed verification. Memory and CPU describe the Lua process that owns the modeled tape.


### Action bar spell identifier lookup trials

Two scratch variants evaluated the per-lookup allocation in `Spell.IsCurrent` and `Spell.IsAutoRepeat`. The real checked-paint owner used 57 simulated hosts, 19 populated actions, and four programmed pickups. Both trials preserved all native-shaped spell probes and action reads, active flash transitions, and checked-state writes.

| Lua | Tape | Elapsed median ms | Child CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | stable | 492 → 507 | 531.25 → 546.875 | 13810736 → 1714736 |
| 5.1 | wide | 709 → 674 | 781.25 → 703.125 | 20530736 → 1714736 |
| 5.1 | active | 563 → 562 | 593.75 → 578.125 | 14130896 → 1714736 |
| 5.1 | quick-hit | 125 → 120 | 140.625 → 125 | 14560000 → 0 |
| 5.4 | stable | 447 → 456 | 484.375 → 453.125 | 10418240 → 1682240 |
| 5.4 | wide | 693 → 620 | 718.75 → 625 | 14450240 → 1682240 |
| 5.4 | active | 456 → 470 | 484.375 → 484.375 | 10669032 → 1682240 |
| 5.4 | quick-hit | 96 → 87 | 109.375 → 93.75 | 11200192 → 192 |

The wide-identifier and early-hit cases improved with the typed comparison. Ordinary settled and active paint timings were mixed across engines. Retained memory matched. Both variants stay in scratch. The Lua 5.1 passive fixture needed the same compatibility substitution for its table length assertion in both arms. The existing Lua 5.4 fixture and exact 329-check slot-pass suite passed.

Installed owner SHA-256 `7bf39d5a0e1db555415b06868820185204acde3d7cea4c1c3c31a47a764a9398`. Raw-equality trial `f53612580a35f062a5e746b656540156c0f76e461190377193181e92af4eaa72` and typed-comparison trial `c478d783a2cfb0b35827e1ce65decb71467de142e78bafd6910ea605e31f04ab`. The raw typed-comparison CSV SHA-256 is `f643ab32ede906b2e651a469338a945e6fb7520d26ef447b93c7a52a31b13a2f`. Both archives and all five installed baselines were checked against the dated source checkpoint.


### Auction commodity quotes with ordered price levels

The commodity quote now traverses plain offer arrays directly after confirming strictly increasing prices. Equal-price levels and out-of-order input use the existing sorted copy and accumulation order. The guard keeps the existing behavior for decorated tables and rejects missing and invalid prices from the fast path.

The main tape replays the visible restock request and the incoming commodity results. In 370 replies of 320 levels each, both arms made 118,400 reads from the modeled native results and produced the same ready quotes. The candidate avoided 740 sorts and 236,800 copied row references. The 48-reply operation tape additionally checked later purchase eligibility and receipt handling in its dedicated controls.

| Lua | Tape | Elapsed median ms | Child CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | ordered-panel | 850 → 272 | 859.375 → 296.875 | 21507376 → 15397936 |
| 5.1 | near-panel | 1114 → 1231 | 1140.625 → 1203.125 | 21507286 → 21507286 |
| 5.1 | ties-panel | 780 → 863 | 765.625 → 890.625 | 21507376 → 21507376 |
| 5.1 | small-panel | 340 → 346 | 390.625 → 390.625 | 25390208 → 24916608 |
| 5.1 | ordered-direct | 1645 → 131 | 1640.625 → 156.25 | 17808000 → 470400 |
| 5.4 | ordered-panel | 808 → 265 | 812.5 → 281.25 | 18956743 → 12853223 |
| 5.4 | near-panel | 873 → 935 | 921.875 → 968.75 | 18947033 → 18947033 |
| 5.4 | ties-panel | 741 → 726 | 750 → 765.625 | 18956743 → 18956743 |
| 5.4 | small-panel | 273 → 278 | 312.5 → 312.5 | 20286945 → 19825185 |
| 5.4 | ordered-direct | 1430 → 113 | 1437.5 → 140.625 | 17640128 → 319200 |

The final-row inversion forces a full validation scan before the original sort. Its elapsed median was higher in the trial. Small books showed mixed timings, and the large ordered case consistently reduced time and temporary memory. Retained bytes matched for the visible cases. All thirty installed fixture invocations passed across the five client paths and two Lua engines.

The installed owner changed from SHA-256 `cc04d23ce17b8b21e70c0d1911b82bc69f7c8ce488ebe30b0a652da92e9ce380` to `e1991199581baa1f41e16d09b781bdf592bb6855440096f9dbb594b6c5d568cf`. The external source checkpoint, raw samples, exact fixture identities and installed verification are recorded in `FluxUI-auction-commodity-price-order-20261206`.


### Gem cut records at startup and lookup

The source pairs already hold the normal and Perfect item IDs. Each pair now carries the recipe ID and skill-line ID and serves both internal indices. The public lookups still produce independent results and use the same historical Wrath overrides, unverified-cut flags, mastery gates, and target rules.

The lookup tape ran through 544,320 reads across nine build shapes in each child, including the supported Wrath builds, a neighboring unsupported build, Cataclysm, Mists, Retail, Forever, Era, and Anniversary. It matched 256,720 results and digest 696413305. Additional checks verified protected and malformed identifiers, reverse lookup, and a caller mutating one returned record.

| Lua | Module allocation during execution in bytes | Retained module bytes | Lookup tape elapsed ms | Whole-child CPU ms |
| --- | ---: | ---: | ---: | ---: |
| 5.1 | 118016 → 88064 | 97177 → 86905 | 402 → 391 | 390.625 → 406.25 |
| 5.4 | 84360 → 62728 | 69290 → 65642 | 295 → 285 | 296.875 → 296.875 |

The cold comparison executed the complete 80-file companion manifest alongside the selected 19 FluxUI core and inventory owners. Each of seven pairs per engine and client matched bag, profile, migration, observer, READY and closed Workbench checks.

| Client | Lua | Startup elapsed ms | Whole-child CPU ms | Collected Lua bytes | Private bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| Retail | 5.1 | 154 → 160 | 156.25 → 171.875 | 7196799 → 7186527 | 15134720 → 15323136 |
| Retail | 5.4 | 120 → 121 | 125 → 125 | 5800206 → 5796558 | 9150464 → 9273344 |
| Forever | 5.1 | 150 → 148 | 156.25 → 171.875 | 7361306 → 7351034 | 15327232 → 15192064 |
| Forever | 5.4 | 118 → 120 | 125 → 125 | 5898905 → 5895257 | 9220096 → 9240576 |
| Classic progression | 5.1 | 132 → 139 | 156.25 → 156.25 | 8501781 → 8491509 | 15806464 → 15884288 |
| Classic progression | 5.4 | 118 → 116 | 125 → 125 | 6660840 → 6657192 | 10223616 → 10104832 |
| Classic Era | 5.1 | 129 → 133 | 140.625 → 140.625 | 8221012 → 8210740 | 15630336 → 15667200 |
| Classic Era | 5.4 | 107 → 107 | 125 → 109.375 | 6483736 → 6480088 | 9871360 → 9916416 |
| Anniversary | 5.1 | 147 → 142 | 156.25 → 156.25 | 8318367 → 8308095 | 15691776 → 15667200 |
| Anniversary | 5.4 | 109 → 116 | 125 → 125 | 6545234 → 6541586 | 9859072 → 9875456 |

The startup module showed repeatable allocation savings. Full-child startup timings and process-memory page samples were mixed. Byte measurements include the fixture. The four installed suites passed on each engine, with exact source readbacks across all five clients.

Exact source changed from `2a45dc3adc33e5de941918fa2b1bad3b795b66541db4cdebfb22de6a1cb5f6c5` to `7a5ab5d6d47cc4836c8ad12f024e0724ecc4fca561e3d2c9d467714c53887f00`. The external source and history checkpoint, 515-file closure, raw pairs, and installed suite receipt are in `Flux-gem-cut-record-startup-2026-12-06`.


### Recipe revalidation with closed queue history

The queue already builds an ordered list of open jobs for other consumers. Recipe revalidation can use that list when it belongs to the current saved journal and is shorter. Cold and equal-length cases use the saved journal. Acquisition reconciliation retains its existing handling of receipts on closed jobs.

The Forever 1.60.1.71309 tape fired 96 filter notifications and 24 actual queue revalidations against 2,500 closed history entries and 12 open jobs. The operation trace counted 60,288 → 288 settlement visits, the same 288 live queue recipe lookups, and matching catalogue output. Separate controls covered legal pause and resume, recipe invalidation while work was live, deferred settlement, in-flight tasks and replaced journals.

| Lua | Tape | Elapsed median ms | Phase CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | warm, 96 notifications | 112 → 95 | 171.875 → 140.625 | 19604608 → 19604608 |
| 5.1 | warm, 384 notifications | 428 → 354 | 640.625 → 578.125 | 78409195 → 78409195 |
| 5.1 | cold, 96 notifications | 110 → 93 | 171.875 → 140.625 | 19604608 → 19604608 |
| 5.1 | changing, 96 notifications | 141 → 104 | 218.75 → 171.875 | 19604608 → 19604608 |
| 5.1 | empty, 96 notifications | 92 → 91 | 156.25 → 156.25 | 19608461 → 19608461 |
| 5.1 | sparse, 96 notifications | 91 → 91 | 156.25 → 140.625 | 19608399 → 19608399 |
| 5.1 | sparse, 384 notifications | 384 → 396 | 640.625 → 656.25 | 78418941 → 78418941 |
| 5.4 | warm, 96 notifications | 102 → 83 | 156.25 → 140.625 | 14113344 → 14113344 |
| 5.4 | warm, 384 notifications | 370 → 324 | 578.125 → 515.625 | 56436672 → 56436672 |
| 5.4 | cold, 96 notifications | 104 → 84 | 171.875 → 125 | 14113344 → 14113344 |
| 5.4 | changing, 96 notifications | 108 → 86 | 171.875 → 156.25 | 14113344 → 14113344 |
| 5.4 | empty, 96 notifications | 82 → 84 | 125 → 140.625 | 14113344 → 14113344 |
| 5.4 | sparse, 96 notifications | 84 → 82 | 140.625 → 140.625 | 14113344 → 14113344 |
| 5.4 | sparse, 384 notifications | 313 → 330 | 531.25 → 531.25 | 56436672 → 56436672 |

The long history speedup persisted over 384 notifications. Sparse and empty comparisons had overlapping timings. The equal-length guard preserves the original loop there. Temporary allocation and retained deltas matched across arms. A separate completed-task filtering trial stayed in scratch after mixed CPU results. Ten installed suite runs and two targeted controls passed. All five installed copies matched the staged change.

Verified Queue SHA-256 `6804e1166d91c88fbb31fdfe103688cb1086c49dd6e0363f14749edd63f0799c` → `b94debe1bc18f52fe62f3ac1f2d69b80f62c98066b0409cd00a4e333691b196c`. The external source and history checkpoint is `FluxLogistics-guarded-queue-catalog-2026-12-06-4few_9j4`. Raw pairs, operation controls and installed verification are in `FluxLogistics-queue-catalog-revalidation-audit-2026-12-06-0jv5oita`.


### Anniversary token-cost merchant checkout

On Anniversary build 70577 the model opened a twelve-offer vendor, bought a three-item pack for two badges, applied the receipt, and closed the vendor. Across 24 visits, all three arms matched 120 inputs, 96 native-shaped notifications, and 48 checkpoints. They ended with 72 acquired items, one badge and 10,000 copper.

FluxUI ran 48 exact whole-pack affordability checks and 96 merchant callbacks. It read 1,152 slot links and 576 merchant tuples alone, and 1,368 links and 792 tuples with the companion active. FluxLogistics exercised 216 policy offer checks, 48 valid gold-offer controls and 48 token receipt-stage checks. The simulated purchase input was manual. Automatic procurement recorded zero token admissions and zero addon purchases.

| Lua | Load state | Child CPU ms | Tape elapsed ms | Peak sampled Lua bytes | Post-GC Lua bytes | Post-GC RSS bytes | Private bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 5.1 | off | 31.25 | 0 | 69296 | 67711 | 4456448 | 819200 |
| 5.1 | ui | 15.625 | 5 | 1535713 | 593659 | 6848512 | 3305472 |
| 5.1 | both | 31.25 | 6 | 2156197 | 997917 | 7766016 | 4161536 |
| 5.4 | off | 15.625 | 0 | 58843 | 57258 | 4530176 | 790528 |
| 5.4 | ui | 15.625 | 3 | 1201592 | 504139 | 6197248 | 2437120 |
| 5.4 | both | 46.875 | 5 | 1744846 | 854525 | 6946816 | 3244032 |

CPU ranges overlap and include process setup and verification. Lua peaks were sampled at action checkpoints and can miss shorter transients. RSS and private memory refer to the dedicated Lua child. All 15 installed inputs were rehashed after the run. Raw CSV SHA-256 `a06c305497d4cb04a160a81b831b3cf1a74dfcc5d25a487740a83acdaeec9d85`. Full CPU and byte samples, intake details, and exact file identities are in `Flux-anniversary-token-vendor-2026-12-06`.


### Micro Menu editor mode paints

The Micro Menu editor used to paint a mode immediately as it constructed each slot and then paint every mode again after positioning. Editor rebuilds now give the positioned synchronous sweep responsibility for that first paint. Direct slot creation and both existing deferred refreshes retain their behavior.

The checked tape used 48 mode changes across a visible 24-slot editor. Mode labels fell from 4,608 to 3,456 paints and preview texture colors from 9,216 to 6,912 writes. Mode reads fell from 9,972 to 7,764 and minimap mode reads from 432 to 336. Both arms created 4,608 frame objects and used 180 timers. Saved modes, notifications, synchronous OnShow mode state, layout, and settled text, icons and overlays matched. Forty-eight rapid triple-click groups went from 9,216 to 5,760 mode paints and preserved the late refresh generations.

| Lua | Tape | Elapsed median ms | Child CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | click | 236 → 213 | 312.5 → 281.25 | 89496969 → 88990089 |
| 5.1 | open | 227 → 209 | 296.875 → 281.25 | 89448577 → 88941697 |
| 5.1 | burst | 207 → 189 | 296.875 → 265.625 | 96839137 → 96286177 |
| 5.1 | fallback | 203 → 185 | 265.625 → 234.375 | 83456649 → 83034249 |
| 5.1 | small | 157 → 131 | 203.125 → 171.875 | 60022697 → 59685737 |
| 5.4 | click | 176 → 165 | 234.375 → 218.75 | 68351965 → 67887325 |
| 5.4 | open | 163 → 143 | 203.125 → 187.5 | 68317069 → 67852429 |
| 5.4 | burst | 158 → 141 | 234.375 → 218.75 | 73848669 → 73341789 |
| 5.4 | fallback | 154 → 136 | 218.75 → 171.875 | 64001245 → 63621085 |
| 5.4 | small | 124 → 109 | 156.25 → 140.625 | 45851525 → 45542693 |

The open case replays an explicit rebuild in the already visible editor. Action batches repeat in a dedicated Lua child and include the fixture. The installed owner, Config, Micro Menu runtime and manifest matched all five paths before and after the sixty fixture invocations.

Exact installed owner SHA-256 `3a2bf1f935661aa4846739663f0e8384b43b6071af241e8eac0a61150fa7aadf` → `a4463ab5a6047cc90b52638dc7534ef1683de28dbd82798820e89fd207d6e4d9`. The external source checkpoint, raw samples, fixture identities and verification are recorded in `FluxUI-micro-menu-mode-paint-20261206`.


### Edit Mode chat anchor writes at idle

The once-per-second chat pin ticker resynchronizes private Edit Mode anchor data, including after a displaced layout. The trial checked exact scalar fields before rewriting six metadata fields. In 96 settled callbacks, every client-shaped fixture dropped from 576 such writes to zero and matched physical position, size, read counts, and registered cadence. Metadata drift, changing scale, pixel drift, detached metadata and proxied tables also matched.

| Lua | Tape | Elapsed median ms | Child CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | settled | 125 → 163 | 140.625 → 171.875 | 0 → 0 |
| 5.1 | anchor-only | 130 → 167 | 156.25 → 187.5 | 0 → 0 |
| 5.1 | pixels | 145 → 183 | 171.875 → 187.5 | 2160000 → 2160000 |
| 5.1 | detached | 91 → 91 | 109.375 → 93.75 | 0 → 0 |
| 5.1 | proxy | 186 → 214 | 187.5 → 218.75 | 120 → 156 |
| 5.4 | settled | 112 → 143 | 125 → 140.625 | 0 → 0 |
| 5.4 | anchor-only | 113 → 155 | 140.625 → 156.25 | 48 → 48 |
| 5.4 | pixels | 123 → 155 | 140.625 → 171.875 | 2040064 → 2040064 |
| 5.4 | detached | 76 → 75 | 78.125 → 93.75 | 0 → 0 |
| 5.4 | proxy | 140 → 165 | 156.25 → 187.5 | 0 → 36 |

The timer tape uses the Mists client shape and accelerates 120,000 callbacks per dedicated child. The settled allocation and retained result matched. The metadata comparisons took longer than the writes they avoided. The scratch trial stayed out of the installation. Exact owner SHA-256 `14d87e9cc1acc96230c9553dddc9d21df60b53499833f58d38f3350aa1a2203f`, trial SHA-256 `1bd21380e5804688894e0f6252ec64c23c8c67a63e4bfa1aaa72c04869c90d86`. Raw samples and source checkpoint are in `Flux-chat-anchor-idle-2026-12-06`.


### Retail Warband Bank cold open and transfer

The 12-visit replay opens the Retail Warband Bank and Account Stock before account slots are readable. The purchased account tabs then become readable, receive a four-unit carried stack, and return it before close. All arms matched 168 inputs, 120 native-shaped notifications and 60 outcome checks. Shared stock went 10 → 14 → 10 and free slots 168 → 167 → 168. The matching carried tile went from four to hidden and back to four.

FluxUI read 12,144 slots, including 3,528 from each purchased account tab, 4,704 from the personal tab and 384 carried. Cold and unpurchased account tabs made zero slot reads. Each loaded arm committed 36 complete Warband generations, 48 shared and 48 bank publications, and 24 carried publications. The companion handled 48 bridge callbacks and 60 native-shaped notifications. It made 72 visible refreshes, 73 snapshot reads and 72 stock index builds.

The companion live coverage flag can precede shared slot readability. The first cold open produced zero shared stock rows and no free-slot value. A cold revisit retained the previous complete projection. The model verifies readiness separately through native-shaped reads, quantities and capacity. [Pinned generated Bank API declarations](https://github.com/Gethe/wow-ui-source/blob/b9be9379719047977fca4dba1bb1d9988e8840b3/Interface/AddOns/Blizzard_APIDocumentationGenerated/BankDocumentation.lua)

| Lua | Load state | Child CPU ms | Tape elapsed ms | Peak sampled Lua bytes | Post-GC Lua bytes | Post-GC RSS bytes | Private bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 5.1 | off | 0 | 1 | 82259 | 82259 | 4476928 | 839680 |
| 5.1 | ui | 46.875 | 23 | 2671529 | 868896 | 7798784 | 4251648 |
| 5.1 | both | 93.75 | 63 | 12146605 | 2252524 | 19070976 | 16072704 |
| 5.4 | off | 0 | 1 | 68908 | 68908 | 4509696 | 802816 |
| 5.4 | ui | 46.875 | 20 | 1911522 | 545438 | 7200768 | 3432448 |
| 5.4 | both | 93.75 | 58 | 8640353 | 1658370 | 14704640 | 11001856 |

The three samples per arm used fresh below-normal Lua processes. CPU includes process setup and verification. Lua peaks were sampled at action checkpoints. Windows RSS and private memory refer to the dedicated Lua child. All frozen inputs and their installed copies matched after the runs. Raw CSV SHA-256 `787e22bf3c296f7888070fb63d93115883ed0f4b2d183ad6dd3b4ff01a20a76d`. Full CPU and byte samples, intake details, and exact file identities are in `Flux-retail-warband-handoff-2026-12-06`.


### Cached Account Craft price badges

The Account Craft price badge timer can reuse an existing comparison after checking current provider, age, queue, and policy revisions. It now allocates the cost-search context only when that comparison needs work. Fresh hover continues through the same quote and cost engine.

The warm visible-grid tape made 4,320 price comparisons and 4,320 revision reads. The decisions, scheduled refreshes and fired timers matched, with zero new market requests on cache hits. The instrumented two-sweep group showed 96 → 0 cost-search contexts. Separate controls exercised cached unavailable results, age expiration, fresh hover, provider and fallback changes, and a revision change within one sweep.

| Lua | Tape | Elapsed median ms | Phase CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | warm, 90 sweeps | 33 → 29 | 31.25 → 31.25 | 4668126 → 2559966 |
| 5.1 | negative, 90 sweeps | 31 → 30 | 31.25 → 31.25 | 4669158 → 2560998 |
| 5.1 | provider, 24 sweeps | 13 → 12.5 | 15.625 → 15.625 | 2329253 → 2329253 |
| 5.1 | drift, 24 sweeps | 12 → 12 | 15.625 → 15.625 | 2405706 → 2401802 |
| 5.1 | epoch, 24 sweeps | 13 → 12 | 15.625 → 15.625 | 2434595 → 2434595 |
| 5.1 | sparse, 100 sweeps | 2 → 3 | 0 → 0 | 324230 → 177830 |
| 5.1 | fresh, 100 sweeps | 5 → 4 | 0 → 0 | 993348 → 993348 |
| 5.1 | warm, 480 sweeps | 161 → 154 | 156.25 → 156.25 | 24885726 → 13642206 |
| 5.4 | warm, 90 sweeps | 23 → 22 | 31.25 → 15.625 | 4154046 → 2737086 |
| 5.4 | negative, 90 sweeps | 22 → 21 | 31.25 → 15.625 | 4155078 → 2738118 |
| 5.4 | provider, 24 sweeps | 9.5 → 10 | 0 → 7.8125 | 1871901 → 1871901 |
| 5.4 | drift, 24 sweeps | 10 → 10 | 7.8125 → 15.625 | 1941594 → 1938970 |
| 5.4 | epoch, 24 sweeps | 11 → 10.5 | 7.8125 → 15.625 | 1964422 → 1964422 |
| 5.4 | sparse, 100 sweeps | 2 → 1 | 0 → 0 | 288230 → 189830 |
| 5.4 | fresh, 100 sweeps | 3.5 → 3.5 | 0 → 0 | 802596 → 802596 |
| 5.4 | warm, 480 sweeps | 118 → 116 | 125 → 109.375 | 22143966 → 14586846 |

The longer warm replay made 23,040 comparisons per arm. Temporary Lua growth fell by 45.2% on Lua 5.1 and 34.1% on Lua 5.4, with equal retained deltas on each engine. Both engines had zero median paired phase CPU change at the Windows timer resolution. The installed source matched all five clients. Ten installed suite runs and the short visible-grid controls passed.

Source SHA-256 `d2c8a459d726b536d6212508c70817822fce55020d8c520e29622c696d6a5959` → `57473c00d5d8a2a71f2edde33ab2e20176d5a71cdff66d993b28ef07327f02af`. The external source and history checkpoint is `FluxLogistics-craft-price-context-source-history-2026-12-06-plz3h7cd`. Raw pairs, exact scopes and installed verification are in `FluxLogistics-craft-price-context-audit-2026-12-06-ax36sneq`.


### Account Stock index item-key collection

The Account Stock index accepts IDs from inventory and recipe catalogs. The final numeric item lookup now serves as the record of which IDs have been indexed. The item builder still reads the canonical numeric or string stock and recipe entry, resolves the current display name, and sorts the indexed results.

The direct fixture ran 50,000 empty, 2,200 sparse, and 110 dense rebuilds per sample. It compared complete view digests, including numbered and string keys, noncanonical aliases, current item names after targeted invalidation, carried quantities, recipe ownership, mail observation and free slots. The dense fixture rebuilt a 991-item view 110 times, with the same 60,610 metadata readiness checks and 57,640 item-name reads per process.

| Lua | Tape | Elapsed median ms | Child CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | empty | 199 → 199 | 250 → 250 | 103600000 → 100400000 |
| 5.1 | sparse | 158 → 151 | 203.125 → 187.5 | 60913782 → 57956982 |
| 5.1 | dense | 452 → 433 | 1093.75 → 1031.25 | 126708870 → 122196230 |
| 5.1 | Retail Warband handoff | 65 → 66 | 109.375 → 109.375 | 10319111 → 10133383 |
| 5.4 | empty | 204 → 192 | 250 → 234.375 | 75600000 → 72800000 |
| 5.4 | sparse | 155 → 149 | 203.125 → 187.5 | 41905782 → 40092982 |
| 5.4 | dense | 340 → 341 | 859.375 → 843.75 | 86542150 → 83832630 |
| 5.4 | Retail Warband handoff | 57 → 54 | 78.125 → 78.125 | 7283970 → 7171266 |

The 12-visit Warband tape still made 72 complete index builds, with the same 168 input intents, 60 checks, and stock and capacity readbacks. Temporary growth fell by 185,728 and 112,704 bytes across that tape. The dense index case saved 4,512,640 and 2,709,520 bytes. Collected heap deltas matched. Timing improvement varied by scenario and interpreter. All twelve installed suite runs passed. Each client path matched the tested source before and after the checks.

The code changed from SHA-256 `0ade6dbe052e69cae4c80052ddf157e3fb3ed9e2a3a908ea2ecd83647137b50d` to `450e6f91a427f721b860e236823d2e4bf923d3f5427160f2f971c4063a954af7`. Exact source, verified bundles, input closures, raw samples and suite results are in `Flux-stock-index-keys-2026-12-06`.


### Baganator protection slot refreshes

The Baganator protection refresh set and cleared `_fluxLastSlotKey` on item buttons. The repository and installed integration source search found four assignments and zero reads of that field. The cache and live protection keys used by the click guards retain their original reads and assignments.

The 48-sweep operation trace used 96 visible rows. Its dense case reduced slot tag formatting from 4,608 to zero, with the same 4,608 guard updates, 4,608 shield updates and 9,216 slot-location reads. The mixed bag case removed 2,304 formats. The guard-only and timer cases each removed 4,608. The timed case fired the same 48 debounced callbacks.

| Lua | Tape | Elapsed median ms | Child CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | dense | 341 → 308 | 343.75 → 328.125 | 23653444 → 23653444 |
| 5.1 | mixed | 299 → 293 | 312.5 → 296.875 | 23653472 → 23653472 |
| 5.1 | guard | 436 → 402 | 453.125 → 421.875 | 55189416 → 55189416 |
| 5.1 | timed | 379 → 350 | 390.625 → 359.375 | 24013444 → 24013444 |
| 5.1 | small | 701 → 711 | 703.125 → 718.75 | 75141444 → 75141444 |
| 5.1 | hidden | 297 → 326 | 328.125 → 328.125 | 73920776 → 73920776 |
| 5.4 | dense | 271 → 246 | 281.25 → 281.25 | 19540372 → 19540372 |
| 5.4 | mixed | 247 → 220 | 265.625 → 234.375 | 19540400 → 19540400 |
| 5.4 | guard | 339 → 311 | 359.375 → 312.5 | 33534080 → 33534080 |
| 5.4 | timed | 308 → 266 | 328.125 → 281.25 | 19814036 → 19814036 |
| 5.4 | small | 575 → 546 | 578.125 → 562.5 | 47672372 → 47672372 |
| 5.4 | hidden | 262 → 256 | 281.25 → 265.625 | 45053088 → 45053088 |

The dense, mixed, guard, and timer tapes improved elapsed medians. Sparse and hidden elapsed distributions overlapped. Temporary and retained Lua bytes matched for the timed tapes. The hidden path formatted zero tags in both arms. All eighty installed fixture runs passed and source hashes matched across all five client paths.

Installed owner SHA-256 `dc98d6ee1648d974bacd06e9b4e84d2a0afc15f6310b7c5aa7b7089a59efcf37` → `2f0212f1f41d04cd6039273094f1fcd6f2c2c8bf73a41d801752c0a1f350d96a`. The verified external checkpoint, raw samples, fixture identities and installed verification are in `FluxUI-baganator-unused-slot-tag-20261206`.


### Anniversary Open All and delayed receipts

The Anniversary replay drains 16 modeled paid-item receipts and four friend envelopes, keeps one protected COD envelope, and ends with 50 carried units. All arms matched 104 inputs, 63 native-shaped notifications and 40 outcome checks. The disabled arm supplies a simulated stock Open All request. The enabled arms run the production Open All worker through the same inbox transport.

FluxUI handled 47 registered callbacks, issued 20 native-shaped attachment commands, and made 21 pending, 61 header and 320 attachment reads. FluxLogistics received 20 pickup post-hooks and made 231 header, invoice and item reads each. The fixture recorded 16 paid receipt proofs only after carried evidence. The final proof arrived after the mailbox closed. A duplicate carried update produced zero extra receipt credits. Downstream transfers and follow-up requests were captured by fixture sinks.

| Lua | Load state | Child CPU ms | Tape elapsed ms | Peak sampled Lua bytes | Post-GC Lua bytes | Post-GC RSS bytes | Private bytes |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 5.1 | off | 0 | 0 | 84501 | 80021 | 4464640 | 827392 |
| 5.1 | ui | 0 | 1 | 319697 | 275092 | 4907008 | 1257472 |
| 5.1 | both | 15.625 | 3 | 1239441 | 749888 | 6344704 | 2695168 |
| 5.4 | off | 0 | 0 | 69720 | 66680 | 4505600 | 802816 |
| 5.4 | ui | 15.625 | 1 | 250582 | 218187 | 4763648 | 1040384 |
| 5.4 | both | 0 | 3 | 956119 | 597751 | 5828608 | 2097152 |

Child CPU includes activation and setup. Its ranges overlap at the 15.625 ms Windows timer granularity. Peak Lua was sampled at action boundaries with collection paused. Windows memory was sampled after collection. Ten frozen inputs and their installed counterparts matched after the runs. OpenAll.lua SHA-256 `93dc7b851fdfedbf10b86b3a6e34c0d91a7f9fb13f801aeb081ac3d09a72d660`. Procurement.lua SHA-256 `6f83d159374e1f4a3f6ce406ec9ddea14035df991b29eb40bd7369850b7040b5`. Raw samples and source identities are in `Flux-anniversary-open-all-receipts-2026-12-06`.


### Mail Storage craft browsing and group construction

The Mail Storage Crafts pane now reads the sorted Account Stock item list directly for the All Characters view. A selected character keeps the existing search path. The browse also defers group tables until a craft has an eligible candidate.

The populated case uses 1,440 indexed items, including 1,200 stock-only entries. A 100-invalidation operation trace removed 144,000 copied item references and retained the exact 24,000 eligibility and 2,900 binding reads. The short operation trace returned 37 final groups, with matching expiry and bound-output results. Each paired replay used the installed Account Stock index source `450e6f91a427f721b860e236823d2e4bf923d3f5427160f2f971c4063a954af7`.

| Lua | Tape | Elapsed median ms | Phase CPU median ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: |
| 5.1 | mixed, 100 actions | 175 → 153 | 171.875 → 156.25 | 20668209 → 14748209 |
| 5.1 | all-visible, 36 actions | 72 → 66 | 70.3125 → 62.5 | 14497079 → 14199863 |
| 5.1 | character, 72 actions | 23 → 22 | 15.625 → 31.25 | 2772900 → 2367396 |
| 5.1 | visibility, 48 actions | 59.5 → 51 | 46.875 → 62.5 | 7086120 → 5395560 |
| 5.1 | fallback, 48 actions | 23.5 → 18.5 | 23.4375 → 15.625 | 3284294 → 2199878 |
| 5.1 | fresh, 55 actions | 52.5 → 45.5 | 54.6875 → 46.875 | 9671034 → 8217274 |
| 5.1 | mixed, 90 actions | 18.5 → 16 | 15.625 → 15.625 | 3177877 → 2826517 |
| 5.1 | stable, 100 actions | 0 → 0 | 0 → 0 | 0 → 0 |
| 5.4 | mixed, 100 actions | 114 → 91 | 109.375 → 93.75 | 16938385 → 11348785 |
| 5.4 | all-visible, 36 actions | 68 → 71.5 | 62.5 → 62.5 | 10116183 → 9819255 |
| 5.4 | character, 72 actions | 18.5 → 16.5 | 15.625 → 15.625 | 2222116 → 1867300 |
| 5.4 | visibility, 48 actions | 42 → 37.5 | 46.875 → 46.875 | 5707192 → 4131696 |
| 5.4 | fallback, 48 actions | 17.5 → 14.5 | 15.625 → 15.625 | 2701254 → 1654086 |
| 5.4 | fresh, 55 actions | 37.5 → 37 | 31.25 → 31.25 | 7318002 → 5933322 |
| 5.4 | mixed, 90 actions | 15 → 13 | 15.625 → 15.625 | 2354933 → 2024453 |
| 5.4 | stable, 100 actions | 0 → 0 | 0 → 0 | 0 → 0 |

The populated case reduced temporary Lua growth by 28.6% and 33.0% on Lua 5.1 and 5.4. Retained deltas matched. The paired CPU improvement was resolved on Lua 5.4 in this offline tape. Other controls include selected characters, repeated cache hits, fallback eligibility, sparse data and a dense case with all recipes visible. Sixteen installed suite runs and sixteen paired operation controls passed. Both updated companion owners matched all five installed client copies.

Owner SHA-256 `13e8494e861b61bc15fa7d68d84b263780d2d1b9612717a8734a0930da592d49` → `a373f0d9ebc40a3b1593f28a222635a791b655c4d9485d0667b65b514597472c`. The external source and history checkpoint is `FluxLogistics-mailbox-crafts-source-history-2026-12-06-xqm22ozf`. Raw pairs, exact fixtures and installed verification are in `FluxLogistics-mailbox-crafts-audit-2026-12-06-wbpa337b`.


### Classic bag Sort item metadata

The built-in bag Sort button on Era and Anniversary now binds class and subclass directly from the item metadata returns and reuses the protected legacy stack-cap reader. The modern and legacy lookups, fallback values, ordering and cursor handling retain their existing priority.

| Lua | Paused Lua bytes | Action elapsed, ms | Child CPU, ms |
| --- | ---: | ---: | ---: |
| 5.1 | 94299916 → 68449036 | 304 → 274 | 421.875 → 359.375 |
| 5.4 | 72176620 → 47109100 | 229 → 234 | 312.5 → 296.875 |

The table covers 680 settled 72-item sorts per child. Both engines preserved the exact read and pickup ledger in all four tapes. The 48-action moving control had 192 pickups and 96 cursor clears, an empty cursor and a retired driver. Settled retained heap matched. Paired elapsed and CPU varied by case, including an increase in the Lua 5.4 settled elapsed median.

Exact source SHA-256 bc9e4f9aceb8950ddb8636941e77d9ac0ff8f71844438357f4cf0e09081664d8 → c52eb6cd7ee368585dfc081b8566dbfd0858352341dee7a88e1cfbd68ff0695b across five directories. The archived source and Git history with 47 settings path stats are in Flux-performance-action-replays-2026-12-05-mcjv2xvq. The 88 timed children, separate operation receipts and installed checks are in FluxUI-classic-sort-item-tuples-20261206. Native Sort timing, rendered parity and taint remain pending.


### Craft Order preview with raw-material shortages

The Craft Order dialog still selects currently eligible stock, conversion routes, purchases and subcrafts. A shortage with no known producer now returns before preparing the nested supply planner. When an ingredient has a recipe, the existing planner receives the same fresh reservations and requirement rows.

| Lua | Paused Lua bytes | Action elapsed, ms | Phase CPU, ms |
| --- | ---: | ---: | ---: |
| 5.1 | 10306788 → 6850788 | 48 → 39 | 46.875 → 46.875 |
| 5.4 | 7688964 → 5560164 | 34 → 28 | 31.25 → 31.25 |

The table covers seven pairs per engine for 150 quantity changes through the actual dialog with eight ingredients and 420 held source keys. The dense operation tape preserved 4,800 real source rows, 1,200 quote reads and 150 reservation reads, and removed 4,800 duplicate source-key calculations. The medium and unreserved shortage cases also saved allocation. Retained heap matched. A 240-edit amplified nested-producing control preserved the selected expansion and memory observations, and its paired phase CPU median was zero on both engines.

Companion planner SHA-256 57473c00d5d8a2a71f2edde33ab2e20176d5a71cdff66d993b28ef07327f02af → 4772ac1e258d68b23c9b2c8b92cb98d05a8257ce3ffe808b1d902209d8d03e7f. The exact installed Network and NetworkUI owners and five companion paths are checked in FluxLogistics-craft-route-admission-audit-2026-12-06-o8u7nqn2. It holds 132 original timed children, 28 operation children, 28 amplified timed children and the installed suites. The checkpoint FluxLogistics-craft-route-admission-source-history-2026-12-06-1f3v8ofa preserves 192 source and test paths, history and 51 settings path stats. Native Craft Order performance and UI remain pending.


### Native timer fallback allocation

The shared Timer owner now constructs its fallback frame only when a captured native timer entry point is missing. Both mixed-capability configurations still construct the fallback and retain the same one-shot, ticker and error recovery behavior.

| Lua | Frame objects created | Retained Lua bytes | Modeled load Lua clock, ms |
| --- | ---: | ---: | ---: |
| 5.1 | 200 → 0 | 1042560 → 752960 | 27 → 26 |
| 5.4 | 200 → 0 | 897633 → 579164 | 23 → 23 |

Each child models 200 isolated addon loads with both native entries available. Each real Lua load now avoids one dormant fallback frame in that mode. The reported modeled Lua heap includes simulated frames and their environment. Load clock ranges overlap. The mixed and both-fallback modes preserved the same frame counts and timing signature. All 40 direct installed timer checks passed and 11 broader runs passed. The Lua 5.1 passive-world test reported the same existing countdown-formatting assertion on both exact timer sources.

Exact source SHA-256 b0e7e743a0f0098459fd69ccbe76df315a7a748add702415242c6c3360956bf6 → 21c0f5ae7d370a61f389d351b20ac933ac6abfa2854cd34afa7d943172b366c6. The source and history checkpoint, 13 settings path stats, 112 paired child rows and installed five-client receipts are under FluxUI-native-timer-frame-20261206. Native game startup timing and game frame memory remain pending.


### Classic Era inventory provider readiness handoff

An exact-owner replay for Era 1.15.9.71313 starts with 24 occupied carried slots. It follows the installed Syndicator contract where initial cache Ready fires before the public ready flag. The active carried total stayed at three during the handoff, rose to five on pickup and ended at four after consumption. FluxLogistics kept the same-realm alt at 17 and ignored its false-current bag change.

| Lua | Desktop median | Both off | FluxUI | Both addons |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Child CPU, ms | 0 | 31.25 | 31.25 |
| 5.1 | Sampled peak Lua, bytes | 94370 | 1089499 | 1293949 |
| 5.1 | Post-collection Lua, bytes | 87014 | 971843 | 1075185 |
| 5.1 | Post-collection resident, bytes | 4513792 | 6393856 | 6668288 |
| 5.1 | Post-collection private, bytes | 876544 | 2723840 | 2990080 |
| 5.4 | Child CPU, ms | 31.25 | 15.625 | 31.25 |
| 5.4 | Sampled peak Lua, bytes | 78384 | 687290 | 846796 |
| 5.4 | Post-collection Lua, bytes | 72980 | 596517 | 682067 |
| 5.4 | Post-collection resident, bytes | 4517888 | 5804032 | 6094848 |
| 5.4 | Post-collection private, bytes | 811008 | 2039808 | 2322432 |

The 18 below-normal priority child processes rotated states. Loaded arms shared 96 setup slot reads and zero native slot reads during handoff and action. Both loaded added eight bridge deliveries, one handoff, 12 snapshot calls and five snapshots. Windows CPU includes setup and varied in 15.625 ms steps.

The frozen 24-file closure, source receipts and byte measurements are in Flux-era-provider-ready-2026-12-06. This desktop replay simulates WoW and provider input and establishes memory and operations for that model. Native three-state action and idle samples remain pending.


### Retail installed Lua reconciliation

The installation audit found six FluxUI owners whose active Retail Lua lacked accepted optimizations from the dated checkpoints. Their source and history were verified and the accepted versions were restored. The Classic Combined Bag combined the two earlier accepted layout changes with the current Sort metadata change. Nameplates already matched the later quest-tooltip optimization. The companion audit matched all 180 current Retail files in its installation guard.

| Owner | Observed SHA-256 before recovery | Installed SHA-256 |
| --- | --- | --- |
| Inventory/Builtin/FluxClassicCombinedBag.lua | c52eb6cd7ee368585dfc081b8566dbfd0858352341dee7a88e1cfbd68ff0695b | 85dbbcc9b2c942960fcf69d988503e8d4405a1b794b1ea0a68d69cc7a1115573 |
| Binding/UI/Browser/Core.lua | bee75c6bc8fa26fbf2c95048ec77b78e3b2aa193f329c6096e8e382b702af0e5 | d6501b19990c2cdd9b8d574b471f96d0bcde7eb149343ad1002df03537b6f882 |
| Inventory/Init.lua | 417bb236f65aea30b98d21576a6f2be509355a4535d384a1f4c96e59709bcfd9 | 165ab1f912da49e42e878b91e8252d5d138fd4fb079f68f0fca74f80a387355b |
| Other/FluxChatColumnMicros.lua | bff13cb8e67390dc6b4eb02b0cb81c7e5137719f3ab5b2175946b7f24eac6135 | 886ade12d15913f17017675c53ee7a7f6f0e9aed36da837bcaf0be1dee24fb9e |
| MicroMenu/FluxLFGMicroButton.lua | d126b72f12fe6525e2cf7978275e43191c35d7da9fd1564657471f920ab39e82 | 9964ae7c917321250e85cff46d9e952e15ca142e12579beabc2480ddbfd923f9 |
| Battlezonemap/FluxMeterLayout.lua | 79a114542f21c2a2b6a87ca6d474f7db1396cff4e94196b0331b0ca371622307 | 1c26ca9937838342d708dce446659514c8a21917ddff4c2ec456ea148279a75e |

Classic Combined Bag passed 100 installed-path runs. The modeled 140-slot opening went from 40 sorts to zero and from 1,120 anchor writes to 140. Stable refreshes made zero anchor writes and the drift controls repaired both altered anchors. Item movement, metadata calls and cursor cleanup stayed exact.

Binding Browser passed 30 exact visible traces and 12 Retail suite runs. Inventory and durability passed 12 installed checks, and both engines passed the 1,732-check inventory smoke suite. The eight-listener operation tape went from 640 queued-set copies to 32. The 40-pulse durability tape kept 720 slot reads and went from 1,440 scalar predicate calls to 720 tuple calls where the tuple predicate is supported.

The two exact LFG and meter owners passed 100 installed-path replay cases across both engines. In the retained operation tapes, 12 warm wrapped Group Finder actions went from 48 panel reads to 24 and the cold tape went from 72 to 48. Ten stock-meter navigation batches went from 200 named Details probes to zero, with the stale-provider tape preserving all 200 checks.

Source and settings checkpoints, operation traces and exact runtime receipts are in FluxUI-retail-lua-reconciliation-20261206 and its linked recovery folders. The reason for the earlier on-disk source changes remains unverified. These checks cover installation bytes and desktop behavior. The running WoW session requires a reload or restart to read updated Lua.


### Display context refresh allocation and comparisons

Context reuses the empty options for requests without an options table. Its internal comparisons use only fingerprints assembled from readable tokens. The exported comparison keeps the existing guarded path, and the target and focus producers still check GUID access.

| Lua | Paused Lua bytes | Replay Lua clock, ms | Child CPU, ms |
| --- | ---: | ---: | ---: |
| 5.1 | 1792192 → 192 | 144 → 106 | 156.25 → 109.375 |
| 5.4 | 1568488 → 488 | 119 → 92 | 140.625 → 109.375 |

The steady tape sends 28,000 mouseover and 28,000 target-change events in each of five rotated three-arm groups per engine. All arms retain zero notifications, 112,000 GUID reads, 56,000 skipped fingerprints and no timer backlog. The options-only arm accounts for 1,792,000 bytes on Lua 5.1 and 1,568,000 bytes on Lua 5.4. The full candidate removes 56,000 guarded comparisons in this case.

The mixed tape delivers 2,799 notices with exact matching flags and digest 707757955. The unavailable-GUID and missing-service controls retain the original placeholder and deferred behavior, including the guarded public comparison with opaque modeled operands. Windows process CPU is quantized and varied on mixed cases. The native VM, frame timing and taint remain pending.

Source SHA-256 ecc6db4967a3fa9b21aade7cc34862b2ffbe910528483d8113a7961389d3511d → 8c2bea0196280725e6380c5f0bbeb9e61f4ad5a235a537557c954f79c7772478. The options-only comparison uses a32271e4643caf970ba5a824d3c941ead904852bd606bd64cc4643b1d64eeaa2. The dated checkpoint holds the exact owner and support closure, verified Git history and 13 settings path stats. The 90 rows and receipts are in FluxUI-context-refresh-work-20261206. Thirty installed operation replays and twelve broader suites passed on both Lua versions, including the 717,095-event invalidation stress and ProgramFace checks.


### Mists partial corpse loot and visible Account Stock

The Mists 5.5.4.70631 replay opens twelve three-drop corpses. It picks the tracked stack in nine visits and closes without picking anything in three. The eighteen rotated children preserve the same 93 inputs, 72 broadcasts, 12 checks and 27 untouched slots. Carried amount goes from 20 to 38 in all arms.

| Lua | Desktop median | Both off | FluxUI | Both addons |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Whole-child Windows CPU, ms | 0 | 31.25 | 31.25 |
| 5.1 | Action elapsed, ms | 1 | 2 | 4 |
| 5.1 | Sampled peak Lua heap, bytes | 81083 | 1028326 | 2993976 |
| 5.1 | Post-collection Lua heap, bytes | 70050 | 905721 | 2406394 |
| 5.1 | Windows resident bytes, bytes | 4472832 | 6246400 | 9469952 |
| 5.1 | Windows private bytes, bytes | 827392 | 2592768 | 5828608 |
| 5.4 | Whole-child Windows CPU, ms | 15.625 | 15.625 | 31.25 |
| 5.4 | Action elapsed, ms | 1 | 1 | 4 |
| 5.4 | Sampled peak Lua heap, bytes | 69136 | 689669 | 2243131 |
| 5.4 | Post-collection Lua heap, bytes | 59849 | 596200 | 1795859 |
| 5.4 | Windows resident bytes, bytes | 4501504 | 5554176 | 7520256 |
| 5.4 | Windows private bytes, bytes | 786432 | 1802240 | 3768320 |

FluxUI delivered nine carried publications and nine generations, with 216 facade slot reads and no automated commands. The combined arm made nine bridge deliveries, visible stock refreshes, snapshots and index operations, plus 288 binding lookups. The no-pickup visits caused no stock refresh.

Both loaded FluxUI arms painted eleven alerts for nine pickups. The origin diagnostic reproduced the extra alert when a slot clears in the current corpse and the matching chat line is attributed to the earlier unlooted corpse. One physical pickup painted at x624 and an extra alert painted at x324, while its bag event increased carried and Account Stock by two. The delayed-earlier-pickup control kept two paints for two legitimate pickups and stock reached 24 in both sources.

The exact owner closure, raw child results and event-order controls are in Flux-mists-partial-loot-2026-12-06. Whole-child Windows CPU includes setup and varies in 15.625 ms steps. The modeled action establishes its observed scope. Native action, addon memory and visual confirmation remain pending.


### Personal-bank Pickup Queue job validation

The public personal-bank Pickup Queue validates the current job when an acquisition matches the queue entry. The existing pending and uncertain acquisition rules still use that validation. Zero-only private reservations are omitted, and the stock, quote and source rules keep their existing order.

| Lua | Paused Lua bytes | Action elapsed, ms | Phase CPU, ms |
| --- | ---: | ---: | ---: |
| 5.1 | 31959966 → 31674366 | 251 → 243 | 234.375 → 234.375 |
| 5.4 | 21593918 → 21422558 | 206 → 202 | 203.125 → 203.125 |

The distinct-material tape calls GetJob 21,504 → 10,752 times over 28 refreshes, with the same quote calls and output. The shared-material tape calls it 18,900 → 7,380 times over 60 refreshes. The pending and uncertain controls keep their five pending units and issue no additional pickup during refresh. Retained Lua heap matched in all seven profiles. Timing gains were modest, with overlapping ranges and paired phase CPU median zero in the large distinct-material tape.

Installed SHA-256 dea857821fe01c01d50e94e70671a0684b7a1cb5b59788055583faecd466b633 → 39ec343c5ee045bd8f767768712d1abdb1d84c252dd380978aa6aa55c52b5e67. The source and history checkpoint FluxLogistics-bank-pickup-queue-source-history-2026-12-06-e2ekx5ej holds 192 source and test paths plus 51 settings path stats. The 156 matched child results, exact diagnostics and installed guard for Logistics, Network, NetworkUI and the shared policy are in FluxLogistics-bank-pickup-queue-audit-2026-12-06-ig4fejm_. Both Lua engines passed eight installed suites and seven paired controls each. Native bank performance remains pending.


### Classic raid aura refresh snapshot allocation

The Classic readable raid aura path keeps the helpful and raid-filtered snapshots through their existing consumers. Eligible class buffs can go directly into the icon list up to its existing cap. The strict-dispel list and post-paint highlight retain the original behavior.

| Lua | Desktop tape | Paused Lua bytes | Action elapsed, ms |
| --- | --- | ---: | ---: |
| 5.1 | 1,800 ordinary readable raid aura updates | 38236502 → 37142230 | 392 → 388 |
| 5.1 | 800 dense readable raid aura updates | 47974468 → 47590468 | 419 → 423 |
| 5.1 | 2,200 strict-dispel aura updates | 8871646 → 8079646 | 94 → 98 |
| 5.4 | 1,800 ordinary readable raid aura updates | 25186006 → 24266582 | 276 → 271 |
| 5.4 | 800 dense readable raid aura updates | 30985668 → 30672068 | 268 → 267 |
| 5.4 | 2,200 strict-dispel aura updates | 6266846 → 5562846 | 66 → 66 |

Eighty matched children retained exact aura work and paint traces. The ordinary tape kept 10,800 helpful reads, 10,800 harmful reads, 7,200 raid-filtered reads and 23,400 classifications. The hidden control kept zero aura work. Retained differences were at most 128 bytes and elapsed and process CPU direction varied by tape.

Exact source SHA-256 5499f1e41f800e2b440e296edf2fcc04baf47beb67b0203ac78ad4ffaa48fc67 → 310f8fbaacb43b083e7ff8990ad1e02adf6a11a6747789fa83dcbe83a77fbeaa across five directories. The archived original and history are in Flux-performance-action-replays-2026-12-05-mcjv2xvq, with 47 settings path stats checked before the change. Twenty installed invocations verified all five sources and load routes. The changing controls cover 240 replay steps, the native-owner retirement controls cover Retail and Forever, and five adjacent suites passed 16,335 checks per engine. Raw rows and receipts are in FluxUI-raid-readable-snapshots-20261206. Native raid rendering, timing and taint remain pending.


### Mists loot slot-claim attribution trial

The scratch candidate preferred an unmatched live slot claim only when there were multiple eligible captured sessions. It reduced the abandoned-earlier-corpse case from two alerts to one. The existing loot fixture passed on both engines, as did the earlier-confirmed-slot and chat-before-slot controls.

An earlier legitimate chat-only pickup exposed the counterexample. The new slot cleared and painted at x624. At 10.80 seconds the earlier legitimate chat painted at x324 in the original. The trial instead consumed the current slot claim, then painted at x324 on the current chat at 10.95 seconds. Both versions ended with two alerts and the same stock. The first chat followed identical Loot-owner callback prefixes in the two cases. The earlier physical pickup and bag event are visible to the replay but lie outside this owner's inputs.

The candidate stays in scratch to preserve alert cadence. Installed SHA-256 6dd3ebcdf96650ea30ecd8309813497d794175c6ab69d059a02b1ae7eb0f4bce. Scratch SHA-256 bf09f9906a8f3eed8d43dd6bd8a03c38d1b7959373bc5c62366d312d5da63dd8. Twenty matched case runs, four existing fixture runs and the exact callback traces are in FluxUI-loot-slot-claim-trial-20261206.


### Anniversary quest reward, equipment and Account Stock

The Anniversary 2.5.6.70577 tape uses a modeled quest choice and native-shaped quest, bag and equipment notifications. The selected reward enters carried stock, goes into the chest slot and returns to the bag when the original item is restored. The unselected item stays absent. Eighteen rotated children preserve all 14 inputs, 11 frame notifications and four checks, with one carried reward and 15 free slots at the end.

| Lua | Desktop median | Both off | FluxUI | Both addons |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Whole-child Windows CPU, ms | 0 | 15.625 | 31.25 |
| 5.1 | Action elapsed, ms | 1 | 1 | 1 |
| 5.1 | Sampled peak Lua heap, bytes | 71559 | 786868 | 2504629 |
| 5.1 | Post-collection Lua heap, bytes | 71529 | 740536 | 2278367 |
| 5.1 | Windows resident bytes, bytes | 4476928 | 5922816 | 9658368 |
| 5.1 | Windows private bytes, bytes | 831488 | 2277376 | 6012928 |
| 5.4 | Whole-child Windows CPU, ms | 0 | 15.625 | 31.25 |
| 5.4 | Action elapsed, ms | 0 | 1 | 1 |
| 5.4 | Sampled peak Lua heap, bytes | 61233 | 495876 | 1862684 |
| 5.4 | Post-collection Lua heap, bytes | 61203 | 461099 | 1692301 |
| 5.4 | Windows resident bytes, bytes | 4513792 | 5443584 | 7090176 |
| 5.4 | Windows private bytes, bytes | 790528 | 1728512 | 3362816 |

FluxUI handled three bag generations and publications, 69 bag slot reads, three equipment generations, 243 equipment API calls and six Store marks. The combined arm made three bridge deliveries, visible stock refreshes, snapshots and indexes, plus 102 binding lookups. A standalone duplicate equipment notification after the original item was restored advanced the equipment generation once. Stock stayed identical and the companion performed no extra refresh.

The replay uses the production Inventory, Watch, Equip and Account Stock owners. The reward window and server transport are modeled inputs to that closure. The raw timing, memory and operation receipts cover 27 installed-path inputs and 39 frozen source, driver and engine hashes in Flux-anniversary-quest-equip-2026-12-06. Whole-child Windows CPU includes setup and varies in 15.625 ms steps. Native transport, timing and addon memory checks remain pending.


### Linked-supply quote admission for saved orders

The public personal-bank quote can evaluate linked-supply orders for many items. Ordinary rows check the current recipient, job and requirement before opening shipment and order state. Warband availability keeps its placement before identity matching because its provider can reenter and update an order.

| Lua | Desktop tape | Action elapsed, ms | Phase CPU, ms |
| --- | --- | ---: | ---: |
| 5.1 | 70 bank refreshes with 320 historical orders and 12 active jobs | 586 → 265 | 546.875 → 250 |
| 5.1 | 100 bank refreshes with 64 historical orders and seven active jobs | 132 → 98 | 125 → 93.75 |
| 5.4 | 70 bank refreshes with 320 historical orders and 12 active jobs | 435 → 198 | 437.5 → 203.125 |
| 5.4 | 100 bank refreshes with 64 historical orders and seven active jobs | 105 → 77 | 93.75 → 78.125 |

A diagnostic history refresh runs 87 linked-supply queries. Open-order checks fall from 28,188 to 174 and shipment checks from 28,101 to 87. The actor reads and the fifteen mailbox, provider and phase reads match. Mixed Warband retains all 180 diagnostic capability reads, including a control where the provider changes linked identity before matching. The 136 timed children preserve rows, ordering, receipt behavior and all paused and retained allocation bytes. Sparse timings overlap.

Installed SHA-256 5dbba8be63fb7ac482a066de8f75dab7bc6389e648df3b5283d2ecacb6e9cc8a → 3f76c66573ed235231e39066975a4581e22da7d36f82b89831bcb49752a0965c. The source and history checkpoint FluxLogistics-linked-supply-admission-source-history-2026-12-06-axxjie24 holds 192 source and test paths plus 51 settings path stats. The 24 diagnostic children, raw timings and exact installed receipts are in FluxLogistics-linked-supply-admission-audit-2026-12-06-4996pr14. Both engines passed eight maintained suites and six installed controls each. Native bank performance remains pending.


### Scheduler buckets without direct callbacks

The scheduler starts each bucket with a private shared empty callback list. A bucket adopts its own list when the first direct callback is queued. Listener-only requests keep their original tokens and reasons, including the built-in bag and equipment notifications.

| Lua | Desktop tape | Paused Lua bytes | Action elapsed, ms |
| --- | --- | ---: | ---: |
| 5.1 | 16,000 paired equipment-event frames | 10368000 → 9344000 | 33 → 32 |
| 5.1 | 14,000 four-bag event frames | 9072000 → 8176000 | 50 → 50 |
| 5.1 | 16,000 frames with equipment notifications and an inventory callback | 11904000 → 11904000 | 42 → 41 |
| 5.4 | 16,000 paired equipment-event frames | 8320192 → 7424192 | 28 → 26 |
| 5.4 | 14,000 four-bag event frames | 7280192 → 6496192 | 41 → 41 |
| 5.4 | 16,000 frames with equipment notifications and an inventory callback | 9344192 → 9344192 | 35 → 35 |

The paired equipment notices produce 32,000 dirty marks, 16,000 schedules and 16,000 listener deliveries. Four bag events per frame retain 56,000 dirty marks and 14,000 deliveries. The callback-bearing tape keeps all 16,000 callbacks and the same heap growth. Inventory still drains eight callbacks per frame in the ordering control. The nil-list arm saved the same allocation with some higher elapsed values and remained in scratch. Whole-child Windows CPU was quantized and varied.

Installed SHA-256 70c25c1549cb956ff898b8ff404ad77bfb668b54c2b70c0eda1b78d2a71289fd → bd051e597ecc80213cd791f2b756eadbb26fdd03491d5788f7433ca9aea7018b across the five paths. The verified source and history checkpoint, settings path stats, ninety timed samples and the installed receipt are in FluxUI-scheduler-forward-tier-20261206. Fifty-four installed checks cover the actual scheduler and Watch paths, timer and budget ordering, plus seven maintained suites on both engines. Native performance remains pending.


### Scheduler follow-up timer ordering trial

The scratch candidate can avoid the second timer when layout only requests display work already consumed in that flush. The order control adds an independent timer after the display request and then requests a second layout from the display callback.

The original runs the next layout before the independent callback. The trial runs the independent callback first even though their timer counts match. Earlier reservation is part of the existing scheduler contract. The trial stays in scratch and the shared empty callback list keeps the original timer positions.

The scratch source SHA-256 is 7d322c99df9104ab97edbcb4b539dd17b5f07a7edc1761cbdf62338d6490d99a. The two-engine traces and exact source identities are in FluxUI-scheduler-forward-tier-20261206/order-receipt.json.


### Settings inactive-page guard trial

The scratch guard skips SetActive calls for cached pages whose renderer marks them inactive. A 21-page warm Settings pass falls from 441 method entries to 42 with the same 42 active transitions. The stale-active control, search, generation changes and reopen keep their exact output.

| Lua | Desktop tape | Action elapsed, ms |
| --- | --- | ---: |
| 5.1 | Retail wide Settings click tape | 43 → 44 |
| 5.1 | Forever wide Settings click tape | 45 → 44 |
| 5.4 | Retail wide Settings click tape | 38 → 37 |
| 5.4 | Forever wide Settings click tape | 40 → 38 |

Sixty samples and 460 exact trace rows cover the exercised profiles. The Shell and renderer, search, and registered navigation suites matched on both engines. Heap differences were within 33 bytes, and elapsed and process time varied. The guard adds direct Shell access to the renderer's private state, so the trial stays in scratch.

Installed SHA-256 e42d1da28faf16e7c6ff56b46454b9ab64c2ce800a9a89cb14b37915f798581e. Scratch SHA-256 b54d65b5191e2c9ecab169745cd9aafe03dd113bbea8817a516f58de8a092206. The paired measurements, complete registered-builder checks and five installed baseline hashes are in FluxUI-settings-active-page-20261206. Native Settings timing remains pending.


### Retail cold item metadata and visible Account Stock

The Retail 12.1.5.70961 tape inserts one cold item into a carried slot and feeds matching failed, successful and duplicate metadata receipts, followed by an unrelated receipt. Eighteen rotated children keep ten inputs, nine frame events and five checks with final quantity three.

| Lua | Desktop median | Both off | FluxUI | Both addons |
| --- | --- | ---: | ---: | ---: |
| 5.1 | Whole-child Windows CPU, ms | 0 | 31.25 | 31.25 |
| 5.1 | Action elapsed, ms | 0 | 0 | 2 |
| 5.1 | Sampled peak Lua heap, bytes | 68933 | 765628 | 2504820 |
| 5.1 | Post-collection Lua heap, bytes | 68933 | 729834 | 2269355 |
| 5.1 | Windows resident bytes, bytes | 4448256 | 5840896 | 8691712 |
| 5.1 | Windows private bytes, bytes | 815104 | 2203648 | 5050368 |
| 5.4 | Whole-child Windows CPU, ms | 0 | 31.25 | 31.25 |
| 5.4 | Action elapsed, ms | 0 | 1 | 1 |
| 5.4 | Sampled peak Lua heap, bytes | 58715 | 483320 | 1866077 |
| 5.4 | Post-collection Lua heap, bytes | 58715 | 454131 | 1689548 |
| 5.4 | Windows resident bytes, bytes | 4493312 | 5459968 | 7335936 |
| 5.4 | Windows private bytes, bytes | 786432 | 1728512 | 3608576 |

FluxUI keeps the cold quantity in the bag snapshot with a missing link. Both loaded UI arms perform two bag generations, publications and Store marks, 32 facade reads, three ItemLocation calls and two metadata requests. The duplicate success causes zero additional bag generations.

Account Stock indexes the unresolved fallback name with the visible tile withheld. The successful reply resolves its name and link and exposes the quantity-three tile. The combined arm performs four stock refreshes, snapshots and index operations, including one each from the matching failure and duplicate success. The unrelated event causes zero additional refreshes.

The matched raw samples and 27 installed-path inputs are in Flux-retail-cold-stock-metadata-2026-12-06. These samples pin the source versions present before later deployment. Whole-child Windows CPU includes setup and varies in 15.625 ms steps.

The native receipt audit verified all six ordinary Forever build 71309 records as both-loaded at entry and completion. The later Sprucedale receipt records both loaded as well. Earlier Retail and Era owner observations, and the historical FluxUI-presence FPS pair, retain their individual scopes. Current matched native CPU and addon memory for the three supported states remain open across the five clients.


### Chat URL markup guard trial

The scratch candidate skips the two escape patterns on a URL word with no pipe. The existing pattern scan, replacement, style, settings and callback return tuple otherwise run as before.

| Lua | 32,000 callbacks | Action elapsed, ms |
| --- | --- | ---: |
| 5.1 | Mixed chat traffic | 81 → 75 |
| 5.1 | Link-heavy traffic | 210 → 198 |
| 5.1 | Unmatched URL candidates | 69 → 73 |
| 5.4 | Mixed chat traffic | 64 → 66 |
| 5.4 | Link-heavy traffic | 188 → 184 |
| 5.4 | Unmatched URL candidates | 49 → 49 |

The mixed and link-heavy timers vary by engine, while temporary heap matches. Exact output replays cover three locales, the protected text control and the existing Lua replacement error on some percent-encoded strings. The guard stays in scratch.

Installed SHA-256 9422f04385aefd5e451fb447790930dce43dbf49407e526cfce1584203f219f6. Scratch SHA-256 f62be9cc54681cc7609b6ff4896ba1396ca4baf4722eca79b07f3bd84da74f1e. Exact raw profiles, operation samples and corpus hashes are in FluxUI-chat-markup-scan-20261206. Native chat timing remains pending.


### Chat transcript color reset scan trial

The scratch candidate checks for a color reset before the existing color substitution. It keeps the old history reads, Battle.net lookups, secret-line warning and editor operations. Emitted transcript text and the maintained ownership checks match.

| Lua | Desktop tape | Action elapsed, ms |
| --- | --- | ---: |
| 5.1 | 65 opens, plain colored lines | 75 → 53 |
| 5.1 | 65 opens, mixed-color lines | 69 → 59 |
| 5.1 | 65 opens, late color resets | 105 → 113 |
| 5.1 | 100 opens, colored speaker prefixes | 198 → 201 |
| 5.1 | 100 opens, late color resets | 175 → 184 |
| 5.4 | 65 opens, plain colored lines | 52 → 40 |
| 5.4 | 65 opens, mixed-color lines | 59 → 50 |
| 5.4 | 65 opens, late color resets | 60 → 61 |
| 5.4 | 100 opens, colored speaker prefixes | 106 → 112 |
| 5.4 | 100 opens, late color resets | 100 → 107 |

Plain and mixed-color tapes improve. Focused tapes with colored speaker prefixes and late color resets have higher elapsed medians. The focused paired elapsed changes for speaker prefixes are +4 ms on Lua 5.1 and +7 ms on Lua 5.4, with both ranges crossing zero. The current source stays installed.

Installed SHA-256 9422f04385aefd5e451fb447790930dce43dbf49407e526cfce1584203f219f6. Scratch SHA-256 42940c28a567d337a82c444126f64aee32f37fe5ab80bbb8b2c274a48251de5c. The original and focused timing rows, parity and source receipts are in FluxUI-chat-markup-scan-20261206. Native transcript timing remains pending.


### Account Stock container projection trials

The consecutive-key memo preserves stock results while adding roughly 307,200 to 368,640 temporary bytes in the larger repeated tapes. Inlining the existing per-slot body preserves the original aggregation keys and reduces allocation without the memo state.

The inline trial saves 409,600 to 491,520 temporary bytes across 160 modeled full refreshes of mixed or stacked stock. That is under one percent through the full Account Stock path. Direct Snapshot controls show up to three percent lower temporary allocation in the stacked case. Paired elapsed ranges cross zero, and no consistent CPU gain is established.

Sixteen focused suites and fourteen same-process ordered snapshot pairs preserved provider calls, item counts, binding, character aliases, capacity and stock order. Both trials remain in scratch. The dated checkpoint holds the original source and Git history plus 51 settings path records.

Installed SHA-256 3a3bf4dc0df544b69e566f2a182a9e1c7592a12ebc47a27d5abd717c47b4cf01. Scratch key memo dd22a1c850ad35a4b9d603b77741a14f6c62836e3cb6345faf9b75e6888741c5. Scratch inline loop 48ee4b0e23b395ddce16adb15a7d2c3a5c4314af2b63bc5f193103c215f80551. Both matched workloads and verification receipts are in FluxLogistics-inventory-stack-keys-audit-2026-12-06-23mi09hd. Native inventory timing remains pending.


### Nameplate skull level color lookup

The level owner resolves attackability and difficulty colors for the visible level text. Moving those calls after skull selection keeps classification, text formatting and color fallback for visible level text.

With twelve plates and four skulls over 800 polls, the Forever and Era models each skip 3,200 attackability and difficulty lookups. The Forever difficulty color mapping and Era player level reads each drop by 3,200 in their own paths. Each mixed test retains 9,600 NPC-level and classification reads and 6,400 text color writes.

Mixed-case medians were Forever Lua 5.1 103 → 106 ms elapsed and 218.75 → 218.75 ms whole-child CPU, Era Lua 5.1 81 → 73 ms elapsed and 156.25 → 171.875 ms whole-child CPU, Forever Lua 5.4 104 → 102 ms elapsed and 218.75 → 203.125 ms whole-child CPU, Era Lua 5.4 77 → 74 ms elapsed and 171.875 → 156.25 ms whole-child CPU. Temporary Lua allocation and post-collection deltas matched within each pair. The operation reduction is reproducible and CPU results vary across models and Lua versions.

The installed check passed 18 invocations, including 100 changing trace rows across the five client models and both Lua engines, four mixed replay controls, and 384 adjacent nameplate checks per engine. The dated external source and history checkpoint contains the baseline owner, and 47 settings paths were available before deployment.

Installed SHA-256 9b7a5e509e4ac6efe34f45e1257321d0cc774abad51432e275146f1d18106b54 → 9170d1e261ff851718fbee91397603b948acaca07f06c5d855ff39abfd353fdc. The 64 timed child samples, pre-edit stage receipt and exact installed readback are in FluxUI-nameplate-skull-color-20261206. Installed receipt SHA-256 e7e527b0d3d957026b95a7622764070e93ce46b6c405c2f85ac67662d025e1ef. Native frame timing, addon heap and visual validation remain pending.


### Account Stock after craft receipt publication

The replay records six changed craft receipts through the production receipt writer with Account Stock open. Six deferred repaints rebuild the stock index and reproject 480 active-character routes and 1,920 unchanged alt routes. The model contains one active and four linked characters with 80 item-producing recipes each.

Both engines produce the same seven-paint trace. It includes the initial paint and six queued paints, catalog revisions one through seven, receipt quantities 2/3/2/3/2/3/2 and the same fourteen ordered visible tile IDs, captions and icons.

The dirty-path medians across six receipts were Lua 5.1 23 ms elapsed, 15.625 ms phase CPU and 7473524 temporary Lua bytes and Lua 5.4 17 ms elapsed, 15.625 ms phase CPU and 5145277 temporary Lua bytes. Warm openings perform zero route projections or index builds. Repeated identical receipts schedule zero repaints. The one-character arm reprojects 480 active routes with no alt reads.

This baseline starts at the confirmed receipt writer. The client API and time behavior are modeled. Cross-refresh route reuse would need parity for current-yield updates, aliases, receipt observations and cooldown boundaries. No runtime source was deployed for this workload.

Installed recipe owner SHA-256 232014a263f1f4e0fdd474eb2c765bdbeccbd7f6b69e04c72a6b78c79be40ef5. The five repetitions per engine and profile, separate operation and exact visible traces, and frozen source closure are in FluxLogistics-receipt-route-baseline-2026-12-06-un0c3eyy. The raw CSV SHA-256 is 29702c8da869fdeaac491160fa132eb8b199e7ce87132fd2a4a9c37ffbfc3be1. Native attribution remains pending.


### Gear-set bag tooltip posthook

The secure bag-item posthook passes the original bag and slot arguments to the existing tooltip decorator. The previous callback allocated a slot table and consumed it synchronously. Removing it also removes one redundant forbidden-tooltip query per replayed hover.

The 128-hover mixed controls use 18,432 fewer temporary Lua bytes on Lua 5.1 and 13,568 fewer on Lua 5.4. Individual hover timing remains below the desktop timer resolution. The amplified tapes measure paired median workload totals.

| Lua | Callback profile | Hovers | Elapsed, ms | Whole-child CPU, ms | Temporary Lua bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| 5.1 | legacy | 120,000 | 141 → 100 | 281.25 → 203.125 | 17281664 to 0 |
| 5.1 | legacy | 60,000 | 171 → 152 | 343.75 → 312.5 | 14520209 to 5880209 |
| 5.1 | modern | 120,000 | 193 → 150 | 390.625 → 312.5 | 17281664 to 1664 |
| 5.1 | modern | 60,000 | 189 → 171 | 390.625 → 328.125 | 14520209 to 5880209 |
| 5.4 | legacy | 120,000 | 101 → 73 | 218.75 → 156.25 | 12480000 to 0 |
| 5.4 | legacy | 60,000 | 117 → 99 | 234.375 → 203.125 | 11700209 to 5460209 |
| 5.4 | modern | 120,000 | 140 → 110 | 281.25 → 218.75 | 12480000 to 0 |
| 5.4 | modern | 60,000 | 131 → 116 | 265.625 → 234.375 | 11700209 to 5460209 |

Changing protected-slot, merchant, disenchant, clear/rehover, forbidden, foreign-tooltip and nested callback controls preserve the exact recorded behavior. The maintained bookkeeping test reports 115 checks on each engine and arm. Retail installed checks passed 12 invocations across both Lua engines. They reproduced 90 changing trace rows, four 128-hover vectors and 230 maintained bookkeeping assertions. The readback showed the prior source in Forever, Classic progression, Era, Anniversary.

Installed SHA-256 8e0872e4db536b4c0d756c5102751120be974674e1a9290fae762dcaf8d414da → befc3bafe0f9a2ee88c060c1e51ba37f274a7813b29c067a8aa58a521350de1c. The 88 paired-arm child samples, controls and exact installed readback are in FluxUI-gearset-bag-tooltip-20261206. Installed receipt SHA-256 42bcd224fcb6be20a086c2622030f807072b9cd02f9152fbe6ceea3834dc5bd0. Native tooltip timing and addon heap remain pending.


### Standalone native probe readiness across five clients

The standalone probe can observe all three addon load states because its manifest declares no Flux dependencies. Its current TOC includes the installed Retail 120105, Forever 16001, Mists 50504, Era 11509 and Anniversary 20506 interfaces. A temporary ZIP contains exactly the current probe Lua and TOC and round-trips both source hashes.

The initial installed-path readback found a complete probe only in Forever. Its Lua differed from the current workspace version by the two missing frame-cap activation reads. Its CPU and Lua-memory outputs remain compatible with the analyzer, and native cap activation remains unverified for records from that installed version.

Ten desktop builds exercise the current source across the five installed-build models on Lua 5.1 and 5.4. They cover all three load states, modeled modern and legacy CPU paths, KiB-to-byte conversion, endpoint Lua heap and missing memory APIs. Two equivalent runs against the installed Forever source reproduce the omitted cap flags.

The package and installation readback are in FluxPerfProbe-five-client-readiness-2026-12-06. At that initial check, probe installation or update and matched game capture were pending. The archive alone does not establish API availability or native timing.


### Account Stock recipe route table trial

Reusing older per-character routes across catalog refreshes can leave the cooldown duration stale for a different character. That duration can cross its measured-time threshold before the route reaches expiry. A scratch trial instead creates fresh routes with a smaller initial field set and fills optional metadata when present.

Six confirmed recipe receipts preserved the exact 400 published routes and visible tile frames. Temporary Lua growth fell from 7,473,524 to 5,937,524 bytes on Lua 5.1 and from 5,145,597 to 4,223,997 bytes on Lua 5.4. Absolute post-collection heap fell by 255,974 and 153,565 bytes. All 24 maintained suite invocations passed.

At 10%, 25% and 50% rich routes over 48 receipts, both engines use fewer bytes and paired phase CPU medians stay at zero change. The 100% rich stress control has equal temporary allocation and paired elapsed medians increase by 15 ms and 12 ms. Lua 5.1 phase CPU also increases by 15.625 ms in that control. Keep the candidate in scratch pending a qualified rich-path improvement.

Installed owner SHA-256 232014a263f1f4e0fdd474eb2c765bdbeccbd7f6b69e04c72a6b78c79be40ef5. Scratch owner 8265780b4f2c2d567e309023a48c492c4a6782f605916d894e1729f55069cc0d. Exact route and tile snapshots, all 260 timed child samples, 24 operation samples and paired receipts are in FluxLogistics-receipt-route-fields-2026-12-06-sdeuk3ti.


### BuyEmAll token cost tuple trials

The registered quantity picker calls the native component lookup three times for one merchant cost row. Both trials lower a complete three-token opening from nine to three component reads. They keep the same output quantities and paints in the supported replay.

The initial trial improves the simple warm and cold tapes. The conservative trial preserves retries when the initial link or icon is opaque. With that guard, modern warm elapsed medians rise from 127 to 153 ms on Lua 5.1 and 100 to 122 ms on Lua 5.4 for 16,001 openings. Cold medians also increase, and temporary heap stays equal.

The guarded engine pairs pass 74 changing trace rows, including opaque links and textures and an opaque price rejection. The maintained purchase lifecycle fixture passes 181 checks per engine and arm. Both trials stay in scratch.

Installed owner SHA-256 f6f173a61c89632ed20414f02af0eddb0a46ebdf7ae2ad4b7ad564264f19467d. Both 84-child timing sets, exact candidate identities, control traces and checkpoint receipts are in FluxUI-buyemall-token-cost-tuple-20261206.


### Account Stock with a blank search

Account Stock already reads an index sorted by its existing item order. With a blank search it can traverse that list directly. Nonempty search text, whitespace normalization, the Character Stock path and the public search function keep their existing behavior.

Six warm opens and six changed-receipt repaints each skip six search-result tables and 2,112 copied references in the normal model. Warm opens remove 49,536 temporary Lua bytes on Lua 5.1 and 49,488 on Lua 5.4. The wide receipt tape skips 3,840 references. The targeted name and whitespace-only controls keep their normalized results and work counts.

Sixty modeled warm opens remove 495,360 and 494,880 temporary Lua bytes with equal post-collection heap. Paired elapsed medians improve by 1 ms with overlapping ranges and paired Windows CPU medians tie. The maintained host fixture keeps targeted filter and visible tile checks while requiring no redundant blank-search call. Eight installed Retail suites pass across both Lua engines.

Retail installed SHA-256 a373f0d9ebc40a3b1593f28a222635a791b655c4d9485d0667b65b514597472c → e712ad8fc20d760aa6529a5f3b9201e0d0da20d0c982f89bb81e0aca61c140d5. All four other companion folders still had the prior owner at recorded readback. The 204 measured child samples, checkpoint-linked deployment and installed checks are in FluxLogistics-blank-account-stock-2026-12-06-yy0kx97m. Native capture remains pending.


### Account Stock observed coverage lookups

The stock-total owner reads character-level coverage for each admitted holding. The trial uses each row's explicit bag or bank status first and consults character coverage only for an available carried row without a status.

Six confirmed receipt repaints remove 1,350 coverage lookups with explicit status. The 48-receipt tape removes 10,800. Both fallback controls keep the necessary 3,408 reads. Timing lanes and existing suites preserve the shown quantities and sorting. The operation lanes match per-refresh total digests and the exact first mail expiry.

Temporary bytes are unchanged with complete coverage. With missing character-level coverage, the trial removes 552,960 temporary bytes on Lua 5.1 and 483,840 on Lua 5.4 over 48 receipts. The current stock producer attaches explicit row status and character coverage for verified bag and bank observations. Timings for those inputs overlap, so the trial stays in scratch.

Installed SHA-256 450e6f91a427f721b860e236823d2e4bf923d3f5427160f2f971c4063a954af7. Scratch candidate a162676dd55a2879fbaf00adcfe34fe1e4a0e8536d4ebed8c9657a9f8fd7787f. The 128 child samples and 16 maintained suite invocations are in FluxLogistics-account-stock-observed-coverage-2026-12-06-3f3y3hnl.


### Restock scrolling and edit keys

Restock builds grouped rows during visible scroll and edit refreshes. The candidate builds the existing field key once when checking pending edits and conflicts, and calculates the sort group once per row. Preset, tier, item label, key and source ordering remain intact.

Twenty-four scroll operations with 262 saved rows reduce field-key formats from 27,378 to 13,708. Displayed rows, 4,152 item-name reads, 24 paints, late-item recovery and edit outputs match. The 48-step timing medians apply to the full paired action tapes.

| Lua | Modeled window | Elapsed, ms | Phase CPU, ms |
| --- | --- | ---: | ---: |
| 5.1 | forever baganator | 57 → 42 | 62.5 → 46.875 |
| 5.1 | retail standalone | 57 → 43 | 62.5 → 46.875 |
| 5.4 | forever baganator | 39 → 32 | 31.25 → 31.25 |
| 5.4 | retail standalone | 40 → 32 | 46.875 → 31.25 |

The main measurements contain 116 timed children and 20 separate operation children. Twelve paired maintained suite invocations and the late item fixture passed. Six installed Retail suite runs and four matching installed-source window traces passed. Other installed folders with the previous version at readback include Forever, Classic progression, Era, Anniversary.

Installed Retail SHA-256 acc2f159cea77fab22eb1a7967ad3eafab546617e878129febabeba42005cd00 → d20ce899d1477fcf3877b128e0c043ce2b08ca8d0f2fc1eb9bac24ef05306e43. The guarded deployment, exact readback, raw pairs, and byte-equal trace receipt are in FluxLogistics-restock-scroll-2026-12-06-miab38kt.


### Compact Party and Raid preview Play targets

Compact playback updates health, power and aura opacity on the existing scene. The start callback keeps those click target bindings. The ordinary Party cast scene still binds its cast targets at Play, and the active animation retains its completion callback.

The model includes compact prediction and dispel regions. There are 180 changing control trace rows across the three modeled client profiles and both Lua engines. The 601 restart tape skips 156,260 startup bindings, and the normal Party cast work matches the installed baseline.

| Lua | Group preview | Play and finish sequences | Target bindings | Elapsed, ms |
| --- | --- | ---: | ---: | ---: |
| 5.1 | compact-party | 1201 | 81668 → 40834 | 126 → 78 |
| 5.1 | party | 1201 | 68457 → 68457 | 99 → 100 |
| 5.1 | raid | 401 | 208520 → 104260 | 235 → 124 |
| 5.4 | compact-party | 1201 | 81668 → 40834 | 107 → 70 |
| 5.4 | party | 1201 | 68457 → 68457 | 82 → 82 |
| 5.4 | raid | 401 | 208520 → 104260 | 209 → 106 |

Temporary Lua allocation matches in the scene-shaped replay. The Options rework and search fixtures pass 1,368 and 195 checks per source and engine. Twelve installed Retail invocations passed, including 60 changing traces. A further 120 modeled Mists and Anniversary rows passed in both engines. Other installed folders with the previous version at readback include Forever, Classic progression, Era, Anniversary.

Installed Retail SHA-256 929e0530f8ab6589770019917cad2080afcfe8e1c2778110a5bb69a8d985ba15 → 2eadd1f013e37e85dae02656f04974800846038897aa443f1119bf5b6fbbefcf. The 84 paired-arm child samples, candidate and installed readback are in FluxUI-compact-preview-play-20261206.


### Forever probe frame-cap readback

The cap-aware standalone Forever update matched the tested workspace snapshot at readback. It added `useMaxFPS` and `useMaxFPSBk` to both endpoint snapshots, so a new capture can show whether the configured frame caps were active. The TOC and saved probe data were preserved.

Both installed-source desktop checks passed on Lua 5.1 and 5.4. They verify the cap fields, memory conversion and three addon load states against the Forever build model. Other client families still lack an installed standalone probe.

The prior source archive, exact file hashes and installed verification are in FluxPerfProbe-Forever-cap-source-2026-12-06-py4lor60. Existing capture files retain the configuration evidence recorded by their loaded probe. Native adoption and matched captures remain pending.


### MP5 overlay frame list during mana updates

The mana overlay refresh uses the same two owned frames throughout their lifetime. The change keeps an ordered list after initialization and iterates it when refreshing the overlays. The native strata, frame level, visibility, and mana reads follow their existing paths.

The modeled active Forever tape makes 24,453 refreshes. Temporary Lua growth falls from 2,348,352 to 864 bytes on Lua 5.1 and from 2,152,528 to 664 on Lua 5.4. The paired elapsed medians are 108 to 106 ms and 77 to 73 ms. All 48,906 native strata reads and writes match on each arm.

The full-mana Era and short Anniversary tapes also save the per-refresh allocation. Initialization retry, unavailable mana, foreign strata repair, visibility and ignored-power controls preserve their state traces. Both versions pass 127 mana checks and 103,032 spark checks per engine. Twenty installed-source invocations pass across both Lua engines. Readback found the prior source in Forever, Classic progression, Era, Anniversary.

Installed Retail SHA-256 76e81c02ab6ffcfe1bfcb82963faa27377081d01d83cb0084080ad7e7b603bb6 → b9bb3f2ad4907cea3d86d5c749eaa35721f7bd071d492c3da829b8fb2ebf45a0. The 72 timed children, controls, dated checkpoint, and installed check receipt are in FluxUI-mp5-refresh-overlays-20261206. These supported-client desktop runs measure Lua work in the fixtures.


### Storage pickup actor identity reads

Pickup reconciliation needs the current character key and verified scope when reading live source, carried or mailbox counts. The internal path keeps the provider and identity reads and returns those values directly. A supplied public actor getter retains its full call path.

With 36 verified bank requests and 48 inventory publications, temporary Lua growth falls from 4,207,132 to 1,774,108 bytes on Lua 5.1 and from 2,684,044 to 1,163,404 on Lua 5.4. The paired elapsed medians improve by 1 ms in the modeled stable case, with overlapping or boundary-touching ranges.

The nonregional Retail control lowers temporary bytes from 3,156,316 to 1,331,548 on Lua 5.1 and from 2,013,964 to 873,484 on Lua 5.4 across 36 notifications.

The Mail pickup tape preserves attachment and order credits across eight pickups and 32 publications. Temporary Lua growth falls from 446,464 to 243,712 bytes on Lua 5.1 and 289,536 to 162,816 on Lua 5.4. Nonregional, unverified, wrong-actor and overridden actor cases preserve their proof boundaries.

The separate observation-table variant removes a smaller share of temporary allocation and stays in scratch. The three arms produce 192 timed children and 36 operation samples. All 30 maintained suite invocations pass. Twenty-two further Retail installed checks pass. Readback found the prior source in Forever, Classic progression, Era, Anniversary.

Installed Retail identity source SHA-256 3a3bf4dc0df544b69e566f2a182a9e1c7592a12ebc47a27d5abd717c47b4cf01 → fbc20ddfa5764363c9369f78eaa1cbea4bfc57c0a9d1d199bfc08fbb69515570. The observation-only scratch hash is 8225216d573d69cbc05810a60c5c50c543cf8a2bc94e0ab59ec270f39cd9945d. Raw pairs, exact traces and installed verification are in FluxLogistics-pickup-actor-identity-2026-12-06-o3bgbzf8.


### Merchant visit matching in native captures

An ordinary merchant-labeled probe capture previously accepted three runs with different numbers of open and close actions. The unchanged standalone probe exported byte-identical evidence for one visit in each load state and for one, two, then zero visits. Strict CPU, memory, and fixed-window host validation could accept either result because the recordings contained no merchant actions.

The standalone probe's optional merchant mode records bounded, ordered native open and close events and relative times. Use `/fluxab vendor 30 vendor-off-01 merchant` with the matching process capture run ID. Analyze with `--require-action merchant` alongside the relevant CPU and memory flags. Every included run needs the same positive count of complete visits. Total and maximum dwell are reported independently.

The new exact probe and analyzer accept the matched visit counts and reject the unequal ones in all five client models and both Lua engines. Regular capture output remains byte-identical to the previous archives. Thirty-five Python tests pass, and the two installed-source Lua gameside fixtures pass with simulated APIs.

The existing Forever probe now has the verified optional merchant mode on disk. Its saved data and TOC were preserved. The standalone ZIP and receipts are in FluxPerfProbe-merchant-action-mode-2026-12-06. Actual native adoption, vendor identity, purchase behavior and the full matched CPU and memory matrix remain separate open checks.


### Current installed addon syntax across five clients

The refreshed installed snapshot expands both addon manifests and their XML includes using the existing client-specific load gates. It syntax-checks the Lua files plus text-based inline XML scripts. The two desktop Lua engines pass all ten client runs. The compiler constructs chunks without executing them.

| Client | File-backed Lua chunks | Inline XML scripts |
| --- | ---: | ---: |
| Retail | 685 | 35 |
| Forever | 683 | 35 |
| Classic progression | 682 | 35 |
| Classic Era | 682 | 35 |
| Anniversary | 682 | 35 |

Every selected installed path was hashed again after compilation, covering 3,523 inputs. The prior manifest has the same selected path counts. Current bytes differ in 29 Retail source files and 24 source files in each of the other installed client folders. The snapshot retains each client's actual source versions.

The visible Forever build 71309 window was independently identified in the background with a 1890 × 993 client area. The saved probe export still contained 21 older both-loaded windows and zero merchant records at readback. The file write time was newer than the last recorded capture. A fresh matched native CPU and RAM matrix remains pending.

The final rehash identifies the three documented Retail Respec and Mail Storage revisions as the only later source changes. Both Lua interpreters compile those three exact installed files successfully.

The frozen sources, script origins, compiler logs and installed hash receipt are in Flux-installed-syntax-refresh-2026-12-06-p_nuya1v.


### Respec icon grid refresh

The Respec icon picker traverses the visible 42-button grid in the same row-major order. It calculates the button and icon offsets once per row. Icons-only refreshes defer the scroll-range arithmetic to the full layout path.

Twelve thousand effective wheel repaints reduce elapsed medians from 166 to 143 ms on Lua 5.1 and from 143 to 124 ms on Lua 5.4. The Classic slider and small reopens show the same direction. Short wheel tapes are near the desktop timer resolution. The widget write and heap measurements match.

Six paired control comparisons preserve the 86 recorded state checkpoints, including native slider behavior, selection reset, equipment refresh, fractional and oversized offsets, and tail rows. Fourteen installed-source replays pass across both Lua engines.

Installed Retail SHA-256 64d718e39a8628f8d01c07b5a6a3da15338186264d1667be76182105a7e793f7 → 3a28fde0fabd42c8741f70909beabf15b0b16881c8dd687f5006c09d01267d8b. Other folders with the prior source at readback number 4. Raw pairs, exact hashes, checkpoint and installed checks are in FluxUI-respec-icon-grid-20261206.


### Mail Storage packing patterns during retries

The relay and renewal path can revisit the same arithmetic when an inbox still contains blocked candidates. The processing pass now carries its calculated patterns by attachment limit. Only the arithmetic lists are reused. Drafts are rebuilt from the current attachments and capacity, and the pass context is gone before a queued retry.

Twelve full-bag retries lower the elapsed medians from 29 to 17 ms on Lua 5.1 and from 25 to 15 ms on Lua 5.4. They save 2,718,456 and 2,038,088 temporary Lua bytes respectively. All selected inbox reads, take and send requests, and outgoing orders match. The capacity recovery replay delivers the same 36 stacks in three sends.

The same-pass check changes available bag space during one callback, and the mixed-cap check interleaves limits 5, 8 and 12. Transfer failures retry with the exact original order and no duplicate attachment. A weak-reference test confirms the pass context is collected while the mailbox owner and timers remain reachable. The separate global pattern trial stays in scratch.

The 222 timed children, 42 operation samples, and 30 maintained suite invocations preserve the modeled outcomes. Twenty-two checks from the installed Retail paths pass, including the two-engine retry and capacity traces.

Installed packing SHA-256 bce189928a123c73a9ed0da1b7fd816730f7cfff8c456ca31b153221fcdcd6e1 → f2e648595a6174b9ab3118961c304505c3c33f91a70eb8e1f0d3cee3acd63a1f. Installed storage owner SHA-256 bf290b3d53e088fd77fcd39011a7c2297d66071c3806ce69e2e33923fab00fd6 → 53d346055e777e31740407fcda17a20615f2c75a1112bda7badf5ca3669f9abb. The verified before/after hashes, retries and external checkpoint are in FluxLogistics-mail-route-pass-2026-12-06-nqqsoew1. Other folders with the previous pair at readback number 4. Native WoW timing remains pending.


### Passive Forever host capture verification

The host recorder sampled the verified Forever build 71309 game window 13 times over 11.996 seconds. Client area remained 1890 × 993 and the window stayed visible and unminimized. Window focus changed during the sample.

The process used 31.046875 CPU-seconds. Sampled resident memory ranged from 4,818,280,448 to 4,869,701,632 bytes and private process memory ranged from 6,923,481,088 to 6,977,474,560 bytes. Addon load state remains unverified for this standalone process sample.

The source identity, process and window identity, raw timestamps, and memory byte values are in Flux-Forever-passive-20261206-84e1be41. The three matched addon-load arms still require native probe captures.

### Settings visibility matching in native captures

Use `/fluxab options 30 options-off-01 settings` to observe the built-in Settings panel. The existing probe frame update reads panel visibility only in this mode. With `--require-action settings`, each run needs known closed endpoints and the same positive count of complete observed visits. The analysis reports total and maximum dwell alongside the selected CPU and memory evidence.

The evidence is limited to visibility at frame resolution. Captures with an unavailable panel or unreadable visibility fail the strict check. Settings value edits and visits that begin and end between frame samples need other evidence.

The five client models and both Lua engines accepted ten matched action sets and rejected the unequal sets. All thirty corresponding ordinary and merchant outputs match their archived bytes. Thirty-eight Python tests and both installed Forever Lua fixtures pass.

The existing Forever probe now includes this optional Settings mode. The tested standalone ZIP, verified prior-source link and exact installed readback are in FluxPerfProbe-settings-action-mode-2026-12-06. Native adoption and equivalent in-game Settings visits remain pending.

### Background Forever idle by addon load state

The window-targeted workflow captured Forever 1.60.1.71309 in a fixed 1890 × 993 client area. All eight accepted probe windows ran for 16 seconds and matched the background process, 20 other loaded addons, viewport, and profiler configuration. The modern profiler was active. Both frame-cap activation flags were off and `scriptProfile` was 0 throughout.

| Median across qualifying windows | Both targets unloaded (3) | FluxUI only (3) | Both loaded (2) |
| --- | ---: | ---: | ---: |
| Whole-process CPU, logical cores | 2.708 | 2.713 | 2.774 |
| Process working set at last interior sample, bytes | 2,941,681,664 | 3,185,106,944 | 3,722,471,424 |
| Process private memory at last interior sample, bytes | 7,267,237,888 | 7,386,148,864 | 7,366,578,176 |
| Reported FluxUI Lua bytes at finish | — | 91,413,928 | 107,403,347 |
| Reported FluxLogistics Lua bytes at finish | — | — | 9,023,300 |
| FluxUI sampled recent CPU, ms per frame | — | 0.08490 | 0.08041 |

Observed CPU ranges were 2.626–2.829, 2.662–2.772, and 2.765–2.784 logical cores respectively. The modern profiler returned a recent CPU median of zero for FluxLogistics in both accepted records. The states ran sequentially across UI reloads in one process. Its allocation history and activity in the live scene can affect whole-process CPU, working set, and private memory. Per-addon values come from the client profiler and Lua memory counters.

The first both-loaded run was excluded after five interior samples caught Forever in the foreground. An earlier manually scheduled batch started five seconds after its host trace ended. All five enablement files returned to their original SHA-256 values. A later host readback found the restored client maximized at 1920 × 1009. The 1890 × 993 comparison still needs a third both-loaded observation for the three-per-state gate.

The probe Lua SHA-256 is `684c268219664860770830621ee1fc4cc50eda46272a7d8491887ac4b8c477ce`. The external receipt `Flux-Forever-native-idle-20261206-3894087a` contains original host rows, game exports, window screenshots, enablement hashes and `bg-eight-run-descriptive-summary.json`. Its per-run CSVs slice the raw brackets by probe UTC timestamps and replace only the run ID. The analyzer uses the samples inside the conservative integer-second boundaries.

### Minimap zone label fitting

The Minimap zone label uses byte offsets for ASCII when the full label has already failed the width check. Localized and embedded-NUL labels retain Unicode prefix handling. The six baseline and candidate comparisons matched 2,762 ordered trace rows, including width probes, visible text, hover expansion and leave-time refitting.

Across 16,001 modeled English zone events, median elapsed time fell from 136 to 55 ms on Lua 5.1 and from 117 to 46 ms on Lua 5.4. The fully localized control medians were 106 and 107 ms on Lua 5.1, and 97 and 100 ms on Lua 5.4, with overlapping ranges and equal median process CPU. The short event tape approached desktop timer resolution. Temporary heap growth matched.

The Retail source changed from `46299bda056c5b6ba44f95ddab312d4a999a8d9c9dff8d435f446cb0b3338f6e` to `e13e5a3b8966e5a378cdcd3af74bd1bd457e9436c96bfd6931e22f18e45ffc0f`. All 24 installed checks passed across both Lua engines. The four other client copies retained the prior source at readback. The 92 raw samples, verified checkpoint and installation receipt are in `FluxUI-minimap-zone-fit-20261206`. Native zone timing remains pending.

### Order edits without Baganator

The FluxLogistics order listener returns before projecting the full order when its optional Baganator integration has not attached. Once attached, its initial view still reads the current orders and refreshes on later changes.

Twelve modeled edits with Baganator absent reduce order projections from 12 to zero and current-provider reads from 60 to 48. Temporary allocations fall from 82,588 to 58,780 bytes on Lua 5.1 and from 55,740 to 40,060 bytes on Lua 5.4. Built-in and Syndicator providers match. The attached and late-attach controls preserve transactions and visible results. Ordinary edits were too short to resolve a CPU difference.

The accepted Retail owner SHA-256 is `a6090c7a13eb6e6cde60969b2d50a51b3530e5066211a5bc250474f89c8a533f`. Sixteen installed checks passed across both engines. The four other client copies retained the prior owner at readback. The 108 samples and installed-source checks are in `FluxLogistics-baganator-unattached-orders-2026-12-06-utcuv20v`. The source and history checkpoint is `FluxLogistics-baganator-unattached-source-history-2026-12-06-6n2ckx3k`. Native order-edit timing remains pending.

### Background Forever Settings pilot

The host recorder confirmed a fresh sample before the local Settings command ran. Two separately guarded commands opened the stock Game → Controls panel and closed it after verifying the panel still had no pending edits. Window-only screenshots confirmed both commands. The native panel hide handler can save the current bindings.

Forever 1.60.1.71309 at 1920 × 1009 recorded one complete visit in the 45-second, both-loaded capture `mx-try-0`. The panel was closed at both endpoints. It stayed open for 37.626 seconds during this transport pilot. All 44 interior host observations qualified for fixed-background analysis. The process averaged 2.423 logical cores and ended the interior interval at 5,350,764,544 working-set bytes and 7,828,697,088 private bytes. The in-game longest observed frame was 150 ms. The record establishes live Settings coverage in one run.

For matched visits, `--action-time-tolerance SECONDS` works with `--require-action settings` or `merchant`. The analyzer compares the range across all runs for each event offset and each visit's dwell. Count-only checks remain available for earlier captures. Forty-one analyzer tests passed, including a visit whose duration spread exceeded the tolerance despite in-range event offsets. The two analyzer revisions produced the same values for the exact native pilot record.

The process recorder's readiness test published its first row before the final CSV and reproduced all 19 fields exactly. It also rejected existing and colliding receipt paths. The verified source identities, host samples, native export, screenshots and `settings-pilot-evidence.json` are in `Flux-Forever-native-settings-20261206`. The matched comparison uses a fresh 18-second scenario. [Matched Forever Settings visits](#matched-forever-settings-visits)

### Binding macro byte budget

The macro factory now selects which middle alternatives fit the existing client byte limit and rebuilds the body once. It preserves the final fallback and line separators. The controls compare complete macro bytes and ordered clauses across Classic and Retail budgets, conditions, multiline and UTF-8 fragments, pet-only macros and native tails.

Across 1,501 modeled ordinary Classic builds, median elapsed time fell from 73 to 66 ms on Lua 5.1 and from 62 to 53 ms on Lua 5.4. For 501 dense Classic builds, medians fell from 173 to 101 ms and from 137 to 85 ms. Under-budget elapsed medians and heap growth matched. The ordinary short tape reached the resolution of the Windows CPU timer.

The Retail source changed from `4eae7d8a95f19d7b77c28f480f195089d625e5c9c2848bfd4aa3bb753a529ffd` to `a738f8e981a17c76b646a9a81f34a826f3f5b0e80c3197d4225f56d343b2701a`. Twenty-two installed runs passed on Lua 5.1 and 5.4, including exact cap and separator cases and the mouseover, cast target and modifier suites. The four other client copies retained the earlier source at readback. The 92 raw samples, checkpoint and installed receipt are in `FluxUI-forward-macro-budget-20261206`. Native secure execution and binding-apply timings remain pending.

### Auction settlement with no legacy receipts

The sale settlement owner builds its recent-sale name index only when legacy provisional receipts need matching. The guard follows timed invoice matching and synchronous payout callbacks, so a receipt added by one of those callbacks remains eligible in the same pass.

Across 24 modeled Forever owned updates with 18 recent pending sales, the change skips 24 index builds and 432 recent-sale visits. Temporary heap growth fell from 57,256 to 25,000 bytes on Lua 5.1 and from 42,712 to 22,936 bytes on Lua 5.4. The 24 native-shaped owned reads match. Sixteen Retail sale notices also skipped 16 index builds and 136 visits. The Retail invoice and Era legacy controls preserved invoice reads, payouts, ambiguity handling and the exact summary text. Timing medians were at the desktop timer's resolution.

The Retail source changed from `5c99e2ffee3ca064c0692bc4d7785d6f25370d6cc490c8635e86f322cb24dc75` to `1fa35eee5f48f540907b9f0f6a690df3d65fc716f7d2480589c1dfbb6b03f019`. All 18 installed checks passed across both Lua engines. The four other client copies retained the previous source at readback. The 136 timings, 24 operation samples and installed verification are in `FluxLogistics-auction-recent-receipts-2026-12-06-0uza8jz5`. The external source and history checkpoint is `FluxLogistics-auction-recent-receipts-source-history-2026-12-06-6yhc8zmy`. Native settlement timing remains pending.

### Matched Forever Settings visits

Nine 18-second Forever 1.60.1.71309 captures passed the strict process, focus, memory, CPU and Settings timing gates. The three load states each repeated one open-and-close of Game → Controls. The 1920 × 1009 viewport, 20 other loaded addons, modern profiler and inactive frame caps matched. Native dwell ranged from 5.496 to 5.595 seconds across all nine visits. Each open was recorded at the start of its probe window.

| Median across three visits | Both target addons unloaded | FluxUI only | Both loaded |
| --- | ---: | ---: | ---: |
| Whole-process CPU, logical cores | 2.604 | 2.411 | 2.446 |
| Process working set at last interior sample, bytes | 2,938,011,648 | 3,234,758,656 | 5,113,278,464 |
| Process private memory at last interior sample, bytes | 7,553,748,992 | 7,716,941,824 | 7,774,171,136 |
| Reported FluxUI Lua bytes at finish | — | 88,019,894 | 84,370,494 |
| Reported FluxLogistics Lua bytes at finish | — | — | 8,547,715 |
| FluxUI sampled recent CPU, ms per frame | — | 0.09542 | 0.09959 |
| Longest frame in the probe window, ms | 63 | 110 | 122 |

Observed CPU ranges were 2.585–2.610, 2.338–2.500 and 2.434–2.586 logical cores, respectively. FluxLogistics reported a recent CPU median of zero in this scenario. The longest-frame ranges were 60–67, 107–137 and 107–163 ms. Each maximum covers the whole 18-second window. The same process ran the states sequentially across UI reloads in a live scene. Whole-process allocations carry process history, and other players can affect CPU and frame timing.

The median frame-histogram 95th-percentile lower bounds were 16, 27 and 28 ms across the same three states. Every loaded-state capture had one frame of at least 100 ms. The unloaded captures had zero.

The recorder checked the owner of the actual foreground HWND in each selected host sample. The first addons-off attempt was interrupted by a focus change and excluded. An independently recorded retry supplied three new runs. Original addon enablement was restored for the next load before each alternate-state batch. All five flag files matched at the final reload, and the in-game check confirmed both addons loaded with Settings closed.

The external `Flux-Forever-settings-matrix-20261206` folder contains the exact raw exports, host brackets, screenshots and `accepted/settings-matrix.json`. Its SHA-256 is `7a384972a6ce118fe146d3e316882ab4c259e89d0f31a9e2e8b655f5525b4547`. The pairing helper uses the conservative interior Windows samples and preserves raw rows and selected Lua records. Forty-one analyzer tests and ten pairing controls passed. Native settings edits, vendor actions, and the other clients remain separate coverage.

### Key Visualizer modifier repaint allocations

The Retail Key Visualizer allocates a label deduplication table when a real label is added and allocates an action coverage table when a bar route needs it. Modifier events and queued repaints keep the same cadence. The sparse and dense replays matched bindings, icons, badges, tooltips and ordered widget updates. A duplicate-label mutation failed the expected control.

Across 301 sparse 103-key repaints, temporary Lua growth fell from 96,050,065 to 92,216,465 bytes on Lua 5.1 and from 75,962,185 to 72,607,785 bytes on Lua 5.4. That is 12,736 and 11,144 bytes per repaint. The dense controls saved approximately 11,075 and 9,691 bytes per repaint. Timing ranges overlapped and retained heap was within 12 bytes. The 301-repaint traces had identical widget setter counts.

The Retail owner changed from `a92f9dfe72a9156b7bb4b5c26c49498b79162836b8c0f1981532348956c770e8` to `6f06b4e24bff998179984a05d2383c2c914b8398479320600641e6e5caf016d7`. Twenty installed checks passed across both Lua engines. The four other client copies kept the previous source at readback. The 52 raw samples, source checkpoint and installation receipt are in `FluxUI-key-visualizer-empty-keys-20261206`. Native modifier timing remains pending.

### Merchant acquisition preflight

The vendor workflow-busy check reads the fields it needs from the relevant jobs' acquisition receipts. The paths that process receipts in order still use sorted snapshots. The changed query preserves the existing vendor and bank blocking rules, dispatch status, provider checks and recovered-job behavior.

Thirty-six modeled vendor stage reads with nine recovered jobs reduce sorted list constructions from 324 to zero. Total temporary Lua growth for those reads fell from 70,976 to 26,048 bytes on Lua 5.1 and from 66,784 to 26,176 bytes on Lua 5.4. Twenty-four modeled merchant notifications made 216 fewer lists, with identical provider reads and transaction and receipt outcomes. Ordinary timings reached the desktop timer's resolution.

The Retail owner changed from `39ec343c5ee045bd8f767768712d1abdb1d84c252dd380978aa6aa55c52b5e67` to `68a44ad5df489d3a030f650d7287737e9f4c24ad8d439cd7d331efb92b3c35fe`. Twenty-six installed checks passed across the two Lua engines. The four other client copies kept the previous source at readback. The 216 timing samples, 40 operation samples and installation receipt are in `FluxLogistics-merchant-lease-preflight-2026-12-06-18sy_y2x`. The source and history checkpoint is `FluxLogistics-merchant-lease-preflight-source-history-2026-12-06-v3s2xhlp`. Native merchant timing remains pending.

### Settings spike timing and action frame trace

The nine archived native Settings runs all record the opening at elapsed 0.000 seconds. In the six addon-loaded runs, the application's native 100 ms counter had increased by one by the first periodic sample, at 1.001–1.022 seconds. It had no later increment. In the three unloaded runs the counter stayed flat. The archived frame histogram has no chronological frame trace. The counter localizes the observed application spikes to the opening second.

The optional probe modes `settingsframes` and `merchantframes` retain the longest counted frame and up to 128 frames lasting at least 33 ms. The raw rows store elapsed frame duration and the prior and current callback timestamps separately. Action marks include the last counted frame ordinal. Settings marks are visibility polls. Merchant marks are delivered events. The analyzer's `--require-action-frames` checks the slow rows against the histogram and reports proximity within 250 ms of each observed action marker. It retains the excluded first partial frame boundary and flags actions that occurred before a counted frame.

This tracking measures the observed frame interval around an action. Callback-exclusive timing and display presentation need separate evidence. Start the probe before sending the action so its first excluded frame is clear of the test event.

Forty-four analyzer tests and both Lua probe suites passed. Thirty ordinary, merchant and Settings model exports matched the previous bytes. The two new modes validated 180 records across the five client models and both Lua engines. The previous native Settings comparison reproduced the same values through the new analyzer. The archive correctly fails the opt-in frame trace requirement. The optional Forever probe is updated on disk and the old Lua and manifest bytes are archived in `FluxPerfProbe-action-frames-20261206`.

Two 18-second Forever follow-ups used the same loaded addon set, 1920 × 1009 viewport and process identity. Each had 17 paired Windows observations. The Settings visit recorded its longest frame at 0.113 seconds after arming. It was the first counted frame and lasted 113 ms. Settings appeared at 2.556 seconds. The nearby frames of at least 33 ms were 74, 37 and 35 ms. The panel closed at 8.047 seconds and no frame of at least 33 ms overlapped the close window. With Settings held closed for the entire control, the longest frame was 106 ms at 0.106 seconds after arming, again the first counted frame.

The early hitch recurred with Settings closed in this live scene. The follow-ups establish the timing in two windows and leave the underlying callback and three-state action-frame comparison open. The raw traces and receipts are `settings-frame-native-evidence.json` and `settings-frame-idle-evidence.json` in the same external folder. Earlier attempts were excluded after foreground changes and after prompt and first-sample validation stopped the run. The accepted windows used the corrected prompt and receipt checks.

### Settings callback allocation trial

The desktop test of pre-sized FluxUI callback tables preserved the visible Action Bars and Advanced interactions, inherited handlers and fresh table identity. Across 24 modeled Forever Action Bars opens, Lua elapsed medians improved by 2 ms on each engine, with overlapping ranges and equal process CPU medians. Visible slider edits and cached navigation stayed at the prior timing resolution. Retained memory matched. The candidate stays in scratch.

The native test opened Blizzard's stock Game → Controls panel. Forever's client flags skip FluxUI's Blizzard Settings canvas. FluxUI's own configuration route reaches the measured callback owner through its separate shell. The 72 recorded samples and exact trace checks are in `FluxUI-settings-callback-info-20261206`.

### Crafted-loot parser allocations

FluxLogistics reads the link and quantity directly from the localized loot pattern's captures. The same receipt validation and duplicate handling run after the match. The two-result path preserves reordered and grammar-dependent formats.

Across 600 modeled Era loot callbacks the change avoided 920 temporary capture tables. Across 720 Forever callbacks it avoided 2,160. The Forever fixture's temporary heap growth fell from 177,367 to 3,799 bytes on Lua 5.1 and from 162,519 to 6,231 bytes on Lua 5.4. The active 24-cast Classic controls retained the same 48-unit receipt, sender checks and pre-batch and duplicate-message handling. Ordinary elapsed and CPU differences were below the desktop timer's resolution.

Retail `FluxCraft/Execution.lua` changed from `5d410a463f300ca5b88248b9669972fbbe77a5044859f7440549aec3d8e92150` to `8126e6c152e907cdc8fa2fcf7e06fc9cc4d18c3a0fc59b2ab86c20afae218be7`. All 18 installed checks passed across the two Lua engines. The four other client copies retained the prior source at readback. The 136 timings, 24 operation samples and installed verification are in `FluxLogistics-crafted-loot-captures-2026-12-06-r40leq3v`. The dated source and history checkpoint is `FluxLogistics-crafted-loot-captures-source-history-2026-12-06-uj0uk4ka`. Native crafting timing remains pending.

### Spellbook row refresh allocations

FluxUI disables the mouse catcher directly when a Spellbook row is ineligible or its passthrough cannot be configured. This removes one captured closure per row and preserves the same secure configuration, mouse state, hover output, and combat-exit retries.

Across 800 modeled 24-row page refreshes in Forever and Retail, temporary Lua growth fell from 2,022,400 to 332,800 bytes on Lua 5.1 and from 1,856,384 to 320,384 bytes on Lua 5.4. The saving was 2,112 and 1,920 bytes per modeled page refresh. Forever median replay time fell from 23 to 19 ms and from 16 to 14 ms, respectively. Individual actions stayed below timer resolution. A broader callback hoist reduced allocations further and showed less consistent timing, so the smaller change was selected.

Retail `Binding/UI/SpellbookBindingHooks.lua` changed from `c88abe6317fe85fe22f0b1e4239c01bfac40e3877f52f592f52033e77fe94ad7` to `cbc70c7070ed04b878299ffaf7fdd59e35a258dc8723a2185956d8ad80ddcdd5`. All 22 installed-source runs passed across the two Lua engines. The five modeled client shapes matched the seven-row behavior traces. The four other client copies retained the previous source at readback. The 138 timings and installed receipt are in `FluxUI-spellbook-refresh-closures-20261206`. Native input parity, taint, and timing remain pending.

### Spellbook action frame probe

The optional `spellbook` and `spellbookframes` modes record the player Spellbook's effective visibility. Retail and Forever use the embedded Class category, while Mists, Era, and Anniversary use the standalone player book. A shown Talents pane or a raw child show flag under a hidden parent cannot create a visit. Unknown visibility, a changed surface, or a displayed non-player category invalidates the run. Comparisons require closed endpoints and the same Spellbook surface across all load states. Prewarm the stock UI before a warm benchmark so Blizzard's load-on-demand addon stays in the same loaded set through each capture.

The five client models and both Lua engines validated 180 Spellbook records and reproduced 50 existing probe exports byte for byte. All 45 analyzer tests and both standalone probe suites passed. The existing native Settings matrix produces the same analysis. The optional Forever probe is on disk at SHA-256 `4e53a18925aedfe7221a812d82daf0341ff5472268e54f368e8c5937bc15a63c`. The archived prior source, package, and model verification are in `FluxPerfProbe-spellbook-action-20261206`. The running window was in the foreground at the control checks. Native reload, screenshots, and a matched Spellbook capture remain pending.

The scratch background command fixture passed 292 checks on each Lua engine. It covers guarded prewarming, a measured Class visit, and closing the owned panel. The live gate requires a current Windows background sample and a window-only screenshot showing that the new probe armed before the visit begins.

### Workbench recipe metadata allocations

FluxLogistics reuses an empty table during Workbench row selection when a recipe has no notes, favorites, or group metadata. The table stays inside the read-only selection path. Metadata precedence, search output, and late item-data admission match the baseline.

Across 36 modeled Classic search edits with 240 active recipes, temporary Lua growth fell from 7,453,155 to 7,008,483 bytes on Lua 5.1 and from 6,116,978 to 5,727,890 bytes on Lua 5.4. The edits avoided 6,948 temporary fallback tables. Twelve Anniversary reopens after catalog revision changes avoided 2,904 fallback tables. Warm reopens with a valid cache already skipped row reconstruction. The timing ranges overlapped.

Retail `FluxCraft/RecipeList.lua` changed from `f806ff83f1cc7a304967ba2fdf6e8f4a147a82f1d37ff438190f92714b09fd412` to `fd3fcf6b85bd765d5d3f4f195cf86118e09692631e6f8f882e75ef2ecfc59f8b`. All 18 installed checks passed on the two Lua engines. The four other clients kept the prior owner at readback. The 136 timings, 24 operation samples and installation evidence are in `FluxLogistics-workbench-empty-metadata-2026-12-06-godl2v8b`. The external source and history checkpoint is `FluxLogistics-workbench-empty-metadata-source-history-2026-12-06-4tir__y4`. Native Workbench timing remains pending.

### Settings while open and after closing

The archive contains game profiler snapshots with wall seconds recorded during each native Settings run. The analyzer can use `--report-action-phases` with `--require-action` and paired Windows CSVs. It looks for game snapshots strictly inside each observed visit or gap. To qualify a Windows interval, the first host sample must come at least one UTC second after the earliest game snapshot's recorded second. The last host sample must precede the latest game snapshot's recorded second. This accommodates the probe's whole-second clock and uses recorded wall-clock observations in each phase. Frame timestamps establish which snapshots fall inside each action phase. [WoW frame-clock reference](https://warcraft.wiki.gg/wiki/API:GetTime)

The reanalysis used all nine accepted Forever Settings runs. The open phase contributed 3–4 host observations covering 1.99–3.01 seconds. The after-close phase contributed ten observations covering 8.99–9.02 seconds. The captures opened Settings at arming and supplied no before-open phase. The table shows medians across the three repeats in each state.

| Metric | State of Settings | Both unloaded | FluxUI only | Both loaded |
| --- | --- | ---: | ---: | ---: |
| Windows average logical cores | Open | 2.512 | 2.553 | 2.579 |
| Windows average logical cores | After close | 2.597 | 2.318 | 2.491 |
| Windows working set at last selected sample, bytes | Open | 2,909,704,192 | 3,238,268,928 | 5,114,884,096 |
| Windows working set at last selected sample, bytes | After close | 2,938,417,152 | 3,235,094,528 | 5,110,910,976 |
| Windows private memory at last selected sample, bytes | Open | 7,525,781,504 | 7,718,813,696 | 7,774,355,456 |
| Windows private memory at last selected sample, bytes | After close | 7,554,301,952 | 7,717,314,560 | 7,771,365,376 |
| Sampled FluxUI recent CPU, ms per frame | Open | — | 0.09830 | 0.09881 |
| Sampled FluxUI recent CPU, ms per frame | After close | — | 0.09396 | 0.09956 |

Within-run open-minus-post-close CPU differences straddled zero in each addon state. FluxLogistics reported a recent CPU median of zero in both phases in its loaded arm. The rolling game profiler samples and the Windows process intervals have different boundaries. Addon Lua bytes remain the original probe's endpoints. The mid-visit and after-close 100 ms counters showed no increments in the sampled intervals. These portions exclude the opening transition and carry the session's earlier allocation history.

In the separate both-loaded chronological visit and closed control, excluding the specifically identified first counted frame left 13 frames of at least 33 ms and one of at least 50 ms in each. The remaining peaks were 74 and 62 ms. The visit had 74, 37, and 35 ms frames near the observed open. The closed control had zero frames of at least 33 ms at the same offsets. Both had zero near the observed close offset. This single pair localizes the timed observations around the opening and leaves owner attribution and repeatability pending.

All 49 analyzer tests passed, including multiple visits, phase sampling gaps, wall-time skew controls, and per-addon profiler reporting. The default analysis reproduced the earlier matrix. The phase report SHA-256 is `4dc40fd1458cd429740e5b146f15789749941433b33a42422d214f5240acf2e1`. Its scripts, hashed raw inputs, and first-frame control reanalysis are in `FluxPerfProbe-action-phases-20261206`.

### Classic skill-range startup allocations

FluxLogistics decodes the selected Classic-family packed skill ranges directly from byte positions in the encoded source. This removes the temporary string for each packed line. Decode still completes before the Workbench uses the lookup.

| Modeled profile | Temporary bytes saved on Lua 5.1 | Temporary bytes saved on Lua 5.4 |
| --- | ---: | ---: |
| Mists Classic | 63,752 | 64,096 |
| Forever | 29,606 | 29,950 |
| Anniversary | 25,334 | 25,934 |
| Era | 18,470 | 19,070 |

All 11,847 packed records and minimum-rank values matched on both engines. The target-load and reagent fixtures passed 24 runs. Sixty full startup replays covered the same registered components, recipe reads and bag wiring. Retained memory was effectively flat, and the total startup CPU ranges overlapped. Retail skips the decoder.

The Retail shared `FluxCraft/SkillRanges.lua` changed from `f965d0da3ac52b01d9f26b912f21a18a42a8e3eef223bebb8113ca90a396f849` to `540d345df5cf5e704736215626a368cdf832be2c75858c7e8ba50daa8a57c0df`. Both installed suites passed on both Lua engines. The four Classic-family copies still matched the old revision at readback. The 100 direct timing samples, 60 hosted startup samples, verified lookups and installation receipt are in `FluxLogistics-skill-ranges-offsets-2026-12-06`. The pre-edit source and full history were verified in `FluxLogistics-workbench-empty-metadata-source-history-2026-12-06-4tir__y4`. Native startup timing and Classic-family source adoption remain pending.

### Salvage classifier source recovery

The current classifier matched the archived pre-optimization source on all five clients. The maintained overlay fixture reproduced the original two spellbook sweeps on a cold hover. The archived optimized classifier already covered this path. Its local classification observation is valid for one classifier pass and checks the spell cache revision and resolver identity before reusing a complete miss.

Restoring that source in the Retail folder changed `Salvage/FluxSalvage_Classify.lua` from `0165bef69509d5d8db97dd4ea97038394f71acc63112dd895f547a8a4d5c1b6b` to `29992d838c4c566b4541883e42d5af443c750d4efc2d8b6262e78290da5ec4aa`. The unchanged overlay fixture passed 2,039 checks on each Lua engine. The broader replay loads the 17 Salvage runtime chunks and follows the bag hover path after player login, including the later actionable hover and spellbook invalidation.

The first modeled cold miss fell from 288 to 144 native-shaped slot reads and preserved both item metadata reads. Across 80 independent Retail first hovers, median Lua time fell from 25 to 13 ms on Lua 5.1 and from 22 to 12 ms on Lua 5.4. The Forever medians fell from 24 to 13 ms and from 22 to 12 ms. Individual hovers stayed below timer resolution. Sixteen checks passed against the actual installed Retail source. The 52 timings, exact archived byte identities and installed verification are in `FluxUI-salvage-classifier-recovery-20261206`. The four other clients still used the prior classifier at readback. Native hover timing and input parity remain pending.

### Salvage exclusion startup trial

The scratch trial builds the same 6,601-entry exclusion map from inclusive ranges and keeps the original Molinari names and license. Across 16 modeled loads, median parse-and-run time improved from 40 to 25 ms on Lua 5.1 and from 30 to 21 ms on Lua 5.4. Temporary heap growth was approximately halved. An amplified 277,242-call lookup trial rose from 9 to 12 ms on Lua 5.4. Representative warm tooltip actions produced identical results and overlapping timings. The faster cold trial remains in scratch while warm lookup behavior is assessed. The cold and warm samples are in `FluxUI-salvage-exclusion-startup-20261206`.

### Native coverage at the action phase review

| Client or scenario | Current native evidence | Remaining coverage |
| --- | --- | --- |
| Forever Settings | Three strict visits per addon state, plus one later both-loaded visit and closed control | Value changes and repeated action-frame attribution across the three states |
| Forever idle | Three unloaded, three FluxUI-only and two both-loaded at 1890 × 993 | Third both-loaded repeat. The excluded observation changed focus. |
| Forever resize | Both-loaded observed resize and fixed-size control with v5 border timing | Unloaded and FluxUI-only arms and current renderer adoption |
| Forever merchant and Spellbook | Source-pinned warm action models, plus one live both-loaded Spellbook visit and closed control | Live merchant runs and repeated Spellbook runs across the three addon states |
| Retail and Era | Earlier owner-specific native samples | Current-build comparable three-state matrices |
| Mists and Anniversary | Exact-build sources and desktop models | Current native three-state matrices |

The early native checks found Forever in the foreground. The later pilot passed its background, process, and recorder gates. [Native Spellbook evidence](PERFORMANCE_REVIEW_2026-12-05.md#native-forever-spellbook-visit-and-closed-control)

### Executed core startup by addon load state

The new startup replay uses the installed FluxUI manifest from its first startup file through `Core/Slash.lua`, including the embedded libraries and client-filtered API owners. It executes 54 core Lua files on Retail, Mists, Era and Anniversary, and 55 on Forever, then runs the same 11 selected inventory modules as the earlier replay. The combined state also loads all 80 Lua files in the installed FluxLogistics manifest. All enabled runs reach the expected startup phase, carry the same 24 modeled items and 24 persisted recipes, and read the same 128 container slots. The companion binds the inventory provider once and publishes READY with the Workbench closed.

Each cell gives both disabled / FluxUI only / both loaded. Windows CPU is sampled from each fresh Lua child after its input is ready and through the executed addon startup. The bracket ends before explicit Lua garbage collection and verification. The heap and private commit values are absolute bytes after collection and before verification. These samples measure the named Lua owners in the desktop fixture.

| Client shape | Lua | Startup process CPU ms | Retained Lua heap bytes | Retained process private bytes |
| --- | --- | ---: | ---: | ---: |
| Retail | 5.1 | 0 / 31.25 / 125 | 103,543 / 2,406,602 / 8,614,176 | 872,448 / 5,242,880 / 16,965,632 |
| Retail | 5.4 | 0 / 31.25 / 93.75 | 84,703 / 1,831,248 / 7,048,053 | 827,392 / 3,919,872 / 11,264,000 |
| Forever | 5.1 | 0 / 31.25 / 125 | 103,545 / 2,415,647 / 8,786,239 | 860,160 / 5,648,384 / 17,567,744 |
| Forever | 5.4 | 0 / 31.25 / 93.75 | 84,705 / 1,837,063 / 7,152,307 | 831,488 / 3,854,336 / 11,280,384 |
| Mists Classic | 5.1 | 0 / 31.25 / 125 | 103,553 / 2,409,479 / 9,786,902 | 868,352 / 5,320,704 / 17,780,736 |
| Mists Classic | 5.4 | 0 / 15.625 / 109.375 | 84,713 / 1,831,788 / 7,907,121 | 831,488 / 3,887,104 / 11,468,800 |
| Classic Era | 5.1 | 0 / 31.25 / 125 | 103,537 / 2,408,913 / 9,505,693 | 876,544 / 5,332,992 / 17,387,520 |
| Classic Era | 5.4 | 0 / 31.25 / 93.75 | 84,697 / 1,831,230 / 7,729,585 | 823,296 / 3,932,160 / 11,599,872 |
| Anniversary | 5.1 | 0 / 31.25 / 125 | 103,553 / 2,409,465 / 9,603,488 | 872,448 / 5,328,896 / 17,489,920 |
| Anniversary | 5.4 | 0 / 15.625 / 93.75 | 84,713 / 1,831,774 / 7,791,515 | 823,296 / 3,883,008 / 11,464,704 |

In the Forever Lua 5.1 triads, FluxUI adds 2,312,102 retained Lua bytes and the combined arm adds 6,370,592 beyond FluxUI. The combined-minus-FluxUI startup CPU difference ranged from 93.75 to 109.375 ms. The Windows counter advances in 15.625 ms steps in this batch. The remaining zero CPU baseline values are below that resolution.

A separate set of 90 children paused collection only over the same startup action. In Forever Lua 5.1, the uncollected growth at readiness was 0 / 6,249,228 / 23,917,818 Lua bytes. On Lua 5.4 it was 0 / 2,881,976 / 11,088,242 bytes. This includes allocations that remain live and allocations waiting for collection. The CPU and retained process RAM comparison uses the 90 children with normal collection.

All 180 samples used 736 source and fixture inputs checked against installed bytes before and after the batch. The raw SHA-256 is `db37b50365fbf3ca963edc15a4e38fbd1018428e9c9fde84cedb3a3c01732e77`. The two drivers, per-repeat data, CPU ranges, working set and private bytes are in `Flux-current-kernel-startup-20261206`. Feature files after the selected core prefix outside the inventory tape and native client startup remain open.

A separate paused-collection trace recorded 1,626 per-file observations with three repeats on the five client shapes and two engines. In the Forever Lua 5.1 model, the highest median parse allocations among the core files were ButtonFX Cast at 330,439 bytes, Overlay at 306,148, and Glow at 259,732. Glow also led top-level execution at 29,188 bytes. In the Lua 5.4 model, Overlay led parsing at 125,778 bytes, and Glow led execution at 26,500 bytes. These measurements locate core load work. `core-module-attribution.csv` SHA-256 is `7e809a98cd4cbd7a28e42f696bc345cb75e59acb903a9420da9a42757caafadb`.

### Account craft queue totals during receipt publication

FluxLogistics saves aggregate craft counts and time estimates in the account queue projection. That caller now requests only the totals from the existing summary calculation. The active Workbench still requests the default full summary with each task's progress. The account publish path continues to clear any task detail supplied by a replacement summary implementation.

In the recorded receipt replay, 18 confirmed casts across an eight-job queue with five tasks per job trigger 37 normal account publications. The change eliminates 1,480 discarded progress records. Across four of those batches, paused heap growth falls by 1,780,736 bytes on Lua 5.1 and 1,193,472 on Lua 5.4. The retained-heap deltas matched. The Retail and Forever action-time medians were lower or close to the prior values. Windows process CPU overlapped at 15.625 ms resolution. Saved summaries, duration and catalogue reads, confirmed and in-flight receipts, and the visible Workbench task results matched. The no-account control kept the same heap usage.

Retail `FluxCraft/CraftBatch.lua` changed from `5a31de22bd578cdb93275a50081234b5f3c62322cf0355a1bc641e7495c33dff` to `6ebdffd287c871485f02336a9661b37228f633cd6ca66784f97bd1922f5b711a`. Retail `FluxCraft/Queue.lua` changed from `b94debe1bc18f52fe62f3ac1f2d69b80f62c98066b0409cd00a4e333691b196c` to `0acd1305cc75f5898ec7562f68a612b3db5d1c91c6286909fcba3159751c1dc4`. The 28 maintained test invocations and 160 measured samples are in `FluxLogistics-account-queue-cast-totals-2026-12-06`. Fourteen maintained checks and ten receipt traces passed using the actual installed files. The four peer clients kept the earlier source at readback. The dated source and history checkpoint contains both exact original files.

The executed startup comparison above uses its own earlier source freeze. A new 30-child readiness replay against the post-install source trees also passed. Its `smoke.csv` SHA-256 is `c275965ee67a4adbad7c92feeafd948efdc39d6647706a6fddaaac6408bfaf323a` in `Flux-current-kernel-startup-after-account-20261206`. Native receipt timing remains pending.

### Consumables preset normalization at startup and target reads

The Consumables module reuses a plain numeric restock target map after privately normalizing it for its current preset. It checks canonical keys and quantities before each reuse. Replaced, shared and noncanonical tables still take the existing normalization path. The public `GetData()` call keeps the existing copy behavior, including the next internal read's detachment from an exported target table.

The Forever replay registers the startup provider and reads 24 configured targets for a profile with three presets. It keeps the same target values and registration count, and reduces active-map replacements from 24 to zero. Temporary Lua growth falls from 148,064 to 47,424 bytes on Lua 5.1 and from 93,104 to 31,400 bytes on Lua 5.4. The retained deltas increase by 160 and 96 bytes, respectively. An amplified 24-profile test keeps 5,120 and 3,072 additional bytes in the ownership index. Ninety-six explicit `GetData()` exports preserve all 96 copies and the same measured heap and elapsed time.

Across 384 repeated Forever target reads, paused heap growth falls from 1,572,864 to 24,576 bytes on Lua 5.1 and from 970,816 to 21,632 on Lua 5.4. Median elapsed falls from 5 to 3 ms and from 4 to 2 ms, respectively. Individual startup reads are below the desktop timer's resolution.

Retail `ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua` changed from `785e0b2decf4c6c97e93b272898447e45b24e5c0d863e88a40156005dabdf3f8` to `c8e9ad1215a30a3fbb27699e7f7f9e94dceac054c77657cae8aaebabb0edc348`. All 26 installed-source checks and replays passed. The four peer clients kept the previous source at readback. The 96 measured samples and five-client controls are in `FluxUI-consumables-preset-startup-20261206`. Native startup and first Settings timing remain pending.

### Native Forever Spellbook visit and closed control

The automated pilot loaded the optional probe in Forever 1.60.1.71309 and prewarmed the stock Class Spellbook. A matched live visit and a closed-book control ran in the same process, at 1920 × 1009 with both target addons and the same 20 other addons loaded. The two 18-second game records each retained the modern profiler, `scriptProfile=0`, and the same inactive frame caps. All 17 visit samples and 16 control samples used for Windows statistics show a different foreground owner from Forever.

| Observation | Spellbook visit | Closed control |
| --- | ---: | ---: |
| Longest counted frame, ms | 120 | 101 |
| Longest frame end, seconds after arming | 8.777 | 0.101 |
| Frame p95 lower bound, ms | 28 | 31 |
| Whole-process average logical cores | 2.432 | 3.240 |
| Final eligible working set, bytes | 3,560,361,984 | 4,011,753,472 |
| Final eligible private memory, bytes | 7,915,917,312 | 8,151,957,504 |
| FluxUI reported Lua memory at finish, bytes | 125,791,890 | 86,770,971 |
| FluxLogistics reported Lua memory at finish, bytes | 9,485,455 | 8,542,245 |

The pane appeared 2.985 seconds into the visit and was observed hidden at 8.481 seconds. The nearby frames of at least 33 ms were 34 ms near opening and 120 ms near closing. The latter interval began at 8.657 seconds and ended at 8.777 seconds. The closed control had zero near the same opening offset and one 34 ms frame near the closing offset. Its 101 ms maximum was its first counted frame. Addon Lua memory already differed at the start of the two runs, and the background town remained active.

The automated commands and window-only captures used the verified background HWND. After a foreground change interrupted the prewarm cleanup, the test closed its own pane when the window returned to the background and verified readiness before arming. A reload message exceeded the synchronous dispatch timeout. The loading screen and eventual on-disk export confirmed completion, without a repeated submit. Profiling and addon enablement were left as observed. The exact raw captures, prior probe-data copy, window screenshots, and pairing script are in `Flux-Forever-native-spellbook-pilot-20261206`. The two-record receipt SHA-256 is `70193f6c1e4c6ee83abf7abfd9a95dfbec8c2a7b6e3d4ef8707b9d7705716e3e`. Repeated samples and the other addon load states remain pending.

### ButtonFX proc membership and Forever screen startup data

The Glow owner skips spell name and override queries for its three empty private membership sets. It still checks the native override route and uses the existing lookup for populated sets and foreign SAO tables. The protected renderer and notification cadence stay on their original paths. The actual EBS painter replay verifies 1,200 alternating show/hide notifications, resets, and the same visible output in absent, aliased and distinct SAO cases.

With SAO absent, spell name reads fall from 58,200 to 14,400 and override reads from 67,200 to 23,400. Median elapsed falls from 67 to 41 ms on Lua 5.1 and from 50 to 31 ms on Lua 5.4. Native overlay reads, notification count, texture reads, and paint outputs match. The steady replay's temporary heap is flat to within 64 bytes.

The same source builds the secure screen effect tables only on the Forever project. In non-Forever startup models, the change saves 17,208 temporary execution bytes on Lua 5.1 and 12,304 on Lua 5.4 per load. Forever initialization remains eager and the measured execution allocation is effectively flat. All clients keep loading the same Lua file, which continues to compile the screen renderer's code.

Retail `Core/ButtonFX/Glow.lua` changed from `8b437993b05686ed4fcd6cc821b7f6dcac496804f425aa8a18821bb7d50d03bd` to `8e3cf3b5c622a219455039d9f3e1e8415d07568eea23c7ab50fa7efeb832bab2`. The installed source passed 193 maintained checks on each Lua engine. The EBS painter matched all 72 installed-source control snapshots, and the four peer client copies still held the earlier owner on readback. There are 90 warm and 150 cold samples in `FluxUI-proc-membership-empty-sets-20261206`. Native frame impact remains pending.

### Non-border viewport notification replay

The production scheduler, Default Settings resize dispatcher, 57 populated action-bar hosts, Minimap aura watcher and closed companion network windows ran across all three addon states in the desktop fixture. The 15 load-state cases and two controls produced byte-identical receipts in Lua 5.1 and 5.4.

At equal effective scale, delivering a viewport and scale notification across adjacent frames instead of together increased scheduler flushes from three to five and Minimap aura checks from four to eight. Both paths did two action-bar layouts and identical 90 size and 84 anchor writes. Unchanged viewports did no bar layouts. A genuine effective scale change on its own frame produced one extra application, with 45 size and 42 anchor writes and the same final geometry.

A separate stable-viewport control displaced a Minimap aura anchor and reproduced its repair. The companion's closed windows received four events per tape and made no modeled geometry changes. The observer receipt is `Flux-squeeze-scheduler-resize-20261206/receipt.json`. This trial counts modeled callbacks and geometry writes. Native CPU, memory, and presentation remain pending.

### Separate ButtonFX Overlay and account journal trials

The Overlay trial removed 14 stock frame-size samples per mixed cast cycle in the Retail and Forever models. The Forever 384-cycle elapsed medians were 58 to 58 ms and 52 to 51 ms across the two Lua engines, with equal child CPU medians. Startup temporary allocation grew by approximately 1.0–1.3 KB per chunk. The 84 timing samples and exact pause, cast, reticle, and paint parity checks are in `FluxUI-buttonfx-overlay-geometry-20261206`. The candidate stays in scratch.

The indexed craft-purchase journal trial reduced repeated full-journal traversal during background receipt publications. Populated Retail tapes saved approximately 2.5 ms across four 18-cast batches and retained an additional 5,408 bytes on Lua 5.1 and 3,280 on Lua 5.4 with 90 historical purchase IDs. The no-index prefilter variant used the same heap and was slower in several matched cases. Both candidates stay in scratch. The 28 maintained test invocations and the timed and reentry controls are in `FluxLogistics-craft-purchase-journal-2026-12-06`.


### Retail addon installation readback

The 6 December scan verified all 80 Retail FluxLogistics Lua owners against the latest executed source snapshot. Both Retail TOCs resolve the same ordered set. Fourteen separate recent installation receipts also matched the live owners. The current snapshot is in `Flux-current-kernel-startup-after-account-20261206/freeze.json`.

The FluxUI scan covered the active Retail TOC, 605 Lua files and 20 XML files. Before the new Raid change below, 602 of the 626 paths matched the compiled source snapshot. Twenty-one differences matched documented revisions or the Combined Bag recovery. The three remaining owners currently have the exact bytes that preceded their measured optimizations.

| Installed owner | Current SHA-256 prefix | Previously verified optimized prefix |
| --- | --- | --- |
| [Trinket Menu](../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua) | `27dda58b4816` | `9a660592d593` |
| [Smart Mount Config](../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua) | `d5c7dff0774b` | `29dc2641b743` |
| [Mount Collection](../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua) | `32ab2e794534` | `439ae10c2db9` |

All three remain reachable through the Retail TOC and have the same earlier bytes in the four peer installations. The current copies were retained because the reason for the earlier source returning is unverified. Complete hashes and candidate paths are in `Flux-Forever-spellbook-matrix-20261206/retail-installed-audit.json`, SHA-256 `bd4a3b4d8898f3599f21d2f4ce869d4ef852c16fac7c0c56e4f47d06f6fe9d07`. This verifies the sources on disk.

### Raid health-text formatter allocations

The unit owner shares its formatter across repaints and the visual owner calls the existing formatter directly. Both still read the current delegate and forward native values through the same paths for opaque health, mini frames, pets, disconnected and dead members, and role markup. The dated external source archives, complete Git history bundle and available settings were verified before installation.

In 160 desktop child runs, the candidate saves 224 temporary bytes per dirty cell paint with collection paused on Lua 5.1 and 5.4. The 40-cell Retail replay over 256 frames fell from 5,634,635 to 3,340,875 bytes on Lua 5.1 and from 5,346,123 to 3,052,363 bytes on Lua 5.4. With normal collection, the elapsed medians were 71 to 65 ms and 66 to 63 ms, with overlapping sample ranges and mixed whole-child CPU. Twenty paired control traces matched. Each installed engine passed 15,892 runtime and 744 visual checks. Both source variants hit the same stale source marker in the separate `raid_owned_settings` fixture.

| Installed Retail source | Before SHA-256 | After SHA-256 |
| --- | --- | --- |
| [Raid unit](../RaidFrame/FluxRaidUnit.lua) | `08fb9814da74b227bd7d0b4749da15f3c6aca91345e48bc397a1df5de8a8f1ab` | `11ed351cff2dd2893c7df56f72a61b77a3cf91ad1a62af040ffcc5fa1b594366` |
| [Raid visuals](../RaidFrame/FluxRaidVisuals.lua) | `5545d4804077dcf10543a08df60d8ca3ee17298ad452e744e19400905f65a98a` | `cd994888d267e830171a255622884e6c398b6a2894e53c71521d1640a2053690` |

The raw trials and installed readback are in `FluxUI-raid-health-text-2026-12-06-bcad7cdd`. The benchmark receipt SHA-256 is `05980b1cd9c9a69c7f4f2aa2f4453f9464b5a78137508e7e75d2c7741d7a37f6` and the installed readback SHA-256 is `381d76ce5635bfd439a5614352fe9c35062a20312f8a10a76193af0eb4067256`. The four peer copies were rechecked. Native raid timing remains pending.


### Forever Spellbook visits across three addon states

Nine 24-second background captures on one Forever 1.60.1.71309 process passed the strict join. Three runs each had both addons disabled, FluxUI alone, and both addons loaded. The game used a 1920 × 1009 client area, the same sampled player position, instance, facing and camera zoom, and the same 20 enumerated companion addons including the probe. Each run warmed the named stock Spellbook addon and observed the same General spell list at Page 1/1. Opens landed at 7.909–7.952 seconds, closes at 15.909–15.997 seconds and visits lasted 7.983–8.067 seconds. Each run had 23 eligible process samples. The before-open, open and after-close phases had five to seven host samples apiece.

| Median across three runs | Both off | FluxUI alone | Both loaded |
| --- | ---: | ---: | ---: |
| Frame p95 lower bound, ms | 16 | 28 | 32 |
| Maximum frame, ms | 63 | 117 | 118 |
| WoW process average logical cores | 2.662 | 2.425 | 2.348 |
| Working set at final eligible sample, bytes | 2,731,728,896 | 3,261,276,160 | 3,572,490,240 |
| Private memory at final eligible sample, bytes | 7,708,672,000 | 8,049,786,880 | 7,989,411,840 |
| FluxUI Lua memory at finish, bytes | — | 92,069,003 | 101,454,208 |
| FluxLogistics Lua memory at finish, bytes | — | — | 8,549,078 |
| All addons rolling CPU, ms per frame | 0.1966 | 0.3503 | 0.3792 |
| FluxUI rolling CPU, ms per frame | — | 0.0935 | 0.1018 |
| FluxLogistics rolling CPU, ms per frame | — | — | 0.0000 |

The measured frame p95 rose from 16 to 28 ms with FluxUI and to 32 ms with both addons. The six FluxUI-loaded runs had p95 values from 28 through 35 ms, compared with 15 through 18 ms in the disabled runs. Five of the six loaded-run maxima fell outside the ±250 ms window around opening or closing. The one inside was a 117 ms frame near opening in the third FluxUI-only run. FluxUI recorded one frame over 5 ms in its native profiler threshold counter across the six loaded runs. FluxLogistics had a zero median in this action and zero frames over 5 ms in its three loaded runs.

WoW's median final working set rose by 529,547,264 bytes with FluxUI, then a further 311,214,080 with both loaded. The private-memory medians rose by 341,114,880 bytes with FluxUI and fell by 60,375,040 in the both-loaded captures relative to FluxUI alone. Those are process-level observations. The profiler reports per-addon Lua memory and its rolling CPU measure separately. The process CPU range for FluxUI alone was 2.400–3.217 logical cores, from 2.640–2.730 with both off and 2.332–2.394 with both loaded. Slower frames and lower measured host CPU co-occurred in the both-loaded runs.

The warm pane appeared on the left in eight visits. The first FluxUI-only visit rendered the same page in the center while showing FluxUI's Show All Spell Ranks, Mouseover Cast, Auto Rank Up and Rank Up All controls. The other two FluxUI-only runs both recorded a 28 ms frame p95. Sequential loads, different world activity and the one layout variation limit attribution to a specific Spellbook or companion callback.

The background automation handled the commands, screenshots and reloads. A temporary foreground switch and a physical modifier interrupted initial setup. The runner resumed after returning to the background, recalibrated the stock chat prompt, and verified the final live load state after the loading screen cleared. All five original addon enablement files match their saved bytes. The profiler used the existing modern capture setting and scriptProfile remained zero in all endpoints.

The exact admission receipt is `Flux-Forever-spellbook-matrix-20261206/accepted/receipt.json`, SHA-256 `3df4b1d600ba52166ce8abc7f5d7c5551e04ba310b1b09d6aae65a3160d8acac`. Page review, raw host captures, SavedVariables exports and restored-state screenshot are in the same external scratch folder. The page evidence SHA-256 is `c275bc09ab2a8ad53f5d2bc4dacd354a67c23ea7b14f4214ea96de7d7cd85e3c`. This verifies the background Spellbook visit on Forever. Native profiling for the other clients, foreground runs and specific callback attribution remain open.


### Forever Spellbook placement after open

The early screenshot difference in the nine-visit [Forever matrix](#forever-spellbook-visits-across-three-addon-states) came from checking the visible panel during its initial layout. Both loaded and FluxUI-only prewarms showed the same centered General page and footer. All four archived footer regions match the corresponding regions in the centered screenshot from the first FluxUI-only visit. The later chat crops from all six FluxUI-loaded visits show the stock left region clear while the probe still sees the book open. All three disabled runs still show the left footer at that point.

A separate background check with both addons loaded captured one cold open and three warm opens. Each warm run sampled the same General page at nominal delays of 0.03, 0.15, 0.4, 1.2 and 2.7 seconds after the local toggle. The rounded parent left coordinate was 16 at the first sample and 679 at the other four. The late anchor was `BOTTOMLEFT` to `UIParent` at `BOTTOMLEFT`, and `ignoreFramePositionManager` was true. A separate read confirmed numeric X and Y in the active WindowMover settings. It matches [the existing deferred placement](../WindowMover/Engine.lua#L18) and [the saved anchor writer](../WindowMover/Engine.lua#L321). The warm diagnostic logged the addon-owned rank controls and Flux Bindings button visible from the second sample. The late screenshots also show the borrowed native Mouseover Cast checkbox.

The original matrix's FluxUI-only median p95 remains 28 ms after excluding the one early screenshot that had already reached the centered position. Its own 119 ms maximum ended 1.416 seconds after the observed close. The layout check measured presentation and ownership. Specific timing attribution remains open.

The local diagnostic cleared its temporary callbacks and verified closure. All five addon enablement files still match. Source identities, exact screenshots and the archived evidence checks are in `Flux-Forever-spellbook-layout-20261206/layout-receipt.json`, SHA-256 `21bf76b8d6579ce41a271aaa7328a7447cdf2ca98c95f57ae75ae2b1a4bc0e18`.

### Spellbook footer placement trial

The observer made zero layout calls across 80 stable-open polls. The scratch candidate tried comparing each footer widget's native parent, layer and anchors before writing them. In the modeled stable-geometry Forever page change it replaced 20 geometry writes with 20 additional reads and kept the check, show and row callbacks. Across 2,400 page changes, median elapsed rose from 12 to 28 ms on Lua 5.1 and from 10 to 24 ms on Lua 5.4. Paused-collection heap did not improve. Moved anchors, changed ownership, absent getters and unreadable geometry fell back to the existing writes.

The candidate remains in scratch. Native setter time is unmeasured. The paired desktop evidence, geometry traces and 468 maintained checks on each Lua engine are in `FluxUI-spellbook-footer-placement-2026-12-06-c38dcafb/receipt.json`, SHA-256 `a5a8a4fb64e376e172f87896e474b775329b4b0e3e99081c41df1fc81937f9ab`.

### Classic linked profession search section labels

The linked profession browser reuses the most recent group and subgroup match within a plain-text query. The recipe-name test still runs first. Category matches, collapsed headings after clearing the search, native detail reads, reagent rows, selection and delayed item-level discovery matched the previous browser behavior.

Four Mists search edits reduced repeated section-name checks from 1,912 to 120. Every populated pair in the Mists and Era trials completed faster on the candidate. Temporary paused-collection growth fell by 240 bytes per plain-text edit on Lua 5.1 and 232 on Lua 5.4. Retained heap matched. Empty, sparse and numeric controls showed overlapping elapsed ranges.

| Desktop median | Lua 5.1 | Lua 5.4 |
| --- | ---: | ---: |
| 80 Mists recipe-name edits | 13 → 8.5 ms | 11 → 7 ms |
| 96 Mists category edits | 15.5 → 10.5 ms | 13 → 9 ms |
| 80 Era recipe-name edits | 9 → 6.5 ms | 8 → 6 ms |

Retail FluxLogistics now has the exact tested shared Lua source `537d6c5e2a422fa6f89f60ddb6b53d576c13e8efa3c1a40e07655f174a38c5cf` → `1a341ea65c329b3445d5e6d4e1d194e3b20dac81bf587fdf3f96ab016f072d7e`. Eight tests rerun against the installed source matched the scratch outputs. The module is active on Mists, Era and Anniversary. The next mirroring check and native Classic measurements remain pending.

The dated external source/archive and history bundle are in `FluxLogistics-workbench-empty-metadata-source-history-2026-12-06-4tir__y4`. The 144 normal-collection timing samples, 96 paused-collection samples, 72 amplified controls, and installation/readback receipts are in `FluxLogistics-linked-recipe-section-search-2026-12-06/inline`. The install receipt SHA-256 is `0abe014ba2ea61e783607f81bf880c81a20eced0ad3957b105c019cef5f1f1bd` and the installed test receipt is `5208f2a5a80dcb90059a1a8afeffa7e9cb3093814b428b56135f9f5708bcb014`.


### AlreadyKnown merchant tint settings reads

The Retail and Classic tint owners now fetch the built-in plain settings table once for each native color argument tuple. They read again before the next setter, since a synchronous hook can replace or mutate the saved table. A custom getter or metatable retains the existing component reads. Native setter order, recorded colors, item-link and tooltip lookups, and valid error propagation matched the archived owners.

One 12-row refresh dropped from 157 to 61 settings reads with the same 60 native-shaped paint calls. For 480 fully known row refreshes, the two owners dropped from 75,360 to 29,280 settings reads. The byte counts matched during paused and normal collection. The 80 samples and 64 paired controls checked default and custom settings, replaced roots, opaque values and reentry.

| Desktop median across 480 known refreshes | Lua 5.1 | Lua 5.4 |
| --- | ---: | ---: |
| Retail merchant owner | 39 → 26 ms | 24 → 17 ms |
| Classic merchant owner | 34 → 23 ms | 25 → 18 ms |

| Installed Retail path | Archived baseline SHA-256 | Verified installed SHA-256 |
| --- | --- | --- |
| [FluxAlreadyKnown.lua](../Inventory/Restock/Vendor/FluxAlreadyKnown.lua) | `c7d10d0230d82b4ed5a7c65eb0f217730abec0f7154958dd58eea314cffa2942` | `baa04dbbd3c411ad64a95e89bf3eead578884fc293a963bea348bfb4ba47aeb7` |
| [FluxAlreadyKnownClassic.lua](../Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua) | `4929e21c61913f02449d3c8f8974a6b44ae028b7384bc7261f9f46ab37191357` | `57b729d7ae988c6037326e40988f61063686675b2a43a863e07f9d9b4d1cb461` |

The Retail-installed source passed 262 merchant checks and 48 auction cold-tooltip checks per engine. The Classic owner is gated by target manifests and was read back from the shared Retail addon folder. Peer installations retained their prior files. The live merchant was outside this replay. The full pairs and source receipts are in `FluxUI-already-known-merchant-color-2026-12-06-91cd51a3`, installed readback SHA-256 `dc98d4b8c81af1d878a48dcdecbd67412ca9eddd8c54d36f9751920fc5865ae4`.

### Named backpack visit measurement

The optional `/fluxab <scenario> <seconds> <run-id> bagsframes <backpack-frame-name>` mode records the effective visibility of the selected backpack. Known targets are the combined stock container, FluxUI's Classic combined bag and the supported installed Baganator single or category skin frames. The probe checks the same named frame object throughout the capture and rejects unavailable or unreadable visibility. It also checks sibling views on the selected frame's transitions and capture endpoints, so a change to an already visible sibling is rejected. The analyzer requires the exact same named surface across addon states, complete ordered visits, closed endpoints and a consistent slow-frame trace.

The two desktop Lua suites and 50 analyzer tests passed. Controls included the same name pointing to a replacement frame, hidden-to-sibling substitution, protected unreadable values, and unchanged action modes. The optional Forever observer was installed and the TOC and pre-existing probe data were backed up and verified before the guarded reload. The observer source SHA-256 is `ac637b4f8f4f7b74cd6a4855f6f26df721332cd6cd738293e866374392ac13d8` and the on-disk readback receipt is `d6c8f3865f3b3bbd70703fb7c1b256ec1a80567cb80420919f56fc26be542248`.

The current Baganator provider exposes both the single and category globals. The active settings select the Blizzard skin and category view. The installed Baganator owner overrides `ToggleAllBags` for this route. A merchant visit remains separate because opening a merchant can initiate configured automation and the current scene has no verified safe merchant route.

### Auction Shopping offscreen price trial

A scratch candidate avoided allocating detached price tables for offscreen and nonselected Shopping rows. Ordinary 24-row wheel and passive result tape output matched, temporary allocation declined by 1.7–2.7%, and median timings overlapped. There were 308 sample rows and 24 maintained suite runs across two Lua engines.

An injected nested wheel event exposed a real display difference in both engine models. After the offset changed within the price pass, the candidate could paint a newly visible row with its budget cap instead of the observed price. The candidate stays in scratch. The control and exact sources are in `FluxLogistics-auction-browse-display-quotes-2026-12-06`.


### Forever backpack visit and closed control

The checkpoint includes one native Baganator category backpack visit and one closed-window control from 6 December. Both Flux addons were loaded. The two 24-second records used the same Forever 1.60.1.71309 process, a fixed 1920 × 1009 background window, the same other loaded addons, and the same profiler settings. The observer verified the exact named Baganator frame at both endpoints. The retained screenshot shows the category backpack open on the visit.

| Metric | Closed control | Backpack visit |
| --- | ---: | ---: |
| Eligible Windows samples | 23 | 22 |
| Frame p95 lower bound, ms | 28 | 29 |
| Maximum frame, ms | 116 | 108 |
| WoW process average logical cores | 2.400 | 2.359 |
| Final eligible working set, bytes | 3,018,735,616 | 3,043,221,504 |
| Final eligible private memory, bytes | 7,958,007,808 | 7,981,850,624 |
| FluxUI Lua memory at finish, bytes | 93,051,936 | 90,863,000 |
| FluxLogistics Lua memory at finish, bytes | 10,354,335 | 10,352,991 |

The visit opened at 7.941 seconds and closed at 15.915 seconds. The 108 ms maximum ended at 0.108 seconds, before the backpack opened. No frame of at least 33 ms was observed near opening, and one was observed near close. There were six eligible process samples per visit phase. The aborted first timed attempt never recorded a bag visit and had foreground samples. The accepted test closed its own bag, cleared its temporary diagnostic state, and preserved the five original addon enablement files. Correlation with a particular callback and comparable observations in the other addon states remain open.

The admitted pair, independent raw host files and window-only screenshots are in `Flux-Forever-bags-20261206`. The sealed receipt SHA-256 is `63a4f551b79ca47146a57dae07723dba584d15fe655fe489449ebf2cbd324a48` and a copy is in `performance-2026-12-06T192036Z/latest-evidence.zip`.


### Respec gear slot tooltips

Single-slot reads now process the requested slot and the earlier slots that can claim the same bag or bank copy. Whole-profile views still evaluate every slot. The existing profile-reader fallback still applies when another owner supplies that reader. The tooltip text, slot order, and duplicate ownership matched across 300 paired controls over five client models and two Lua engines.

| Desktop measurement over 1,080 early-slot reads | Lua 5.1 | Lua 5.4 |
| --- | ---: | ---: |
| Inventory provider calls | 34,380 → 7,560 | 34,380 → 7,560 |
| Item-key lookups | 4,320 → 180 | 4,320 → 180 |
| Temporary bytes with collection paused | 21,330,975 → 5,083,755 | 15,902,431 → 3,956,235 |
| Median elapsed ms | 123 → 34 | 96 → 27 |

Fifty sweeps over every linked gear slot also had identical tooltip operation counts and lower elapsed medians. Last-slot controls still evaluate the full sequence and have overlapping elapsed samples. The Lua 5.4 last-slot fixture added 2,624 temporary bytes over 380 reads and 128 retained bytes. The exact Retail installation passed 470 maintained checks per engine. Native timing and screenshots after client adoption remain pending.

### Classic profession reagent allocation

FluxLogistics reuses private validated native reagent rows for both TradeSkill and CraftFrame. Duplicate quantities are summed in native slot order and final rows are sorted by item ID. Missing and malformed native links, stable output order, and visible results matched in the desktop profiles. Full-book retained bytes matched across all 32 paused pairs.

| Temporary bytes saved across six desktop profession scans | Lua 5.1 | Lua 5.4 |
| --- | ---: | ---: |
| Anniversary mixed | 196,608 | 144,384 |
| Classic, 48 recipes | 293,376 | 227,328 |
| Era, one reagent per recipe | 125,184 | 98,304 |
| CraftFrame mixed | 118,272 | 86,016 |

Ordinary-collection full-book timing overlapped. All seven maintained suites passed on both engines from the exact installed Retail directory. Native memory and timing for peer installations remain pending.

| Retail-installed owner | Before SHA-256 | After SHA-256 |
| --- | --- | --- |
| [Respec equipment](../Respec/FluxRespec_Equipment.lua) | `a23ff25de69275db2895b72453f763ff9705bf8bb00d2f92ff2a42dbf7cd4d45` | `ac54634070491f5e2880d987280f799a729f9510af0763a08541ce7ece87bfb6` |
| [Respec tooltip UI](../Respec/FluxRespec_UI.lua) | `bba7b1946f82db293bed145d25683eb1bc6d028003a9458928080775f7b91ebd` | `4027d646d9a9b978b8abfae6db057ba6990c1c8005124e3510ce5f89010bb00d` |
| [FluxLogistics Catalog](../../FluxLogistics/FluxCraft/Catalog.lua) | `d1abc16d72c49b33588c9dc32ebb08fcf4345393c79671cfa777b5fd2efe9361` | `b434174ccc1671bedf0cde486da0d3bed167a18292ca7efd53da38035e1d259e` |

The 6 December external source archives matched all three pre-edit files byte for byte. The paired raw measurements, exact Lua revisions and installed-source verification are in `FluxCheckpoints/performance-2026-12-07-addon-replays/addon-replay-evidence.zip` with archive SHA-256 `d4a8847c36f75c76db025b852e8d4c4a7de6a344326d0b796416547f92f0f41e`. Only the authoritative Retail paths receive these revisions in this pass.

### Forever background availability on 7 December

The first verified background window had user-owned Auction House and Alchemy panels open. A subsequent process sample included a foreground tick and serves as raw context. The replacement Forever process reached the world and was captured from the verified background window. It later remained minimized during the action-readiness checks. No chat command, reload or addon-state change was made during this continuation. No new timed backpack visit qualifies. The original both-loaded visit and closed control remain the paired action evidence. A matched CPU and memory comparison across the three addon states remains open.


### Classic Combined Bank host reuse

Classic Combined Bank parks the hidden empty host by physical item button after restoring the native button. The next layout reuses that host. First open still creates the hosts it needs. Physical replacements allocate their own host. Both Era and Anniversary matched the item reads, anchor placement, paint output, and native-shaped operations for reactivation and container regeneration. A separate sort shortcut was held after slower Lua 5.1 refresh medians.

| Desktop replay after warm open | Host creates | Lua 5.1 elapsed median | Lua 5.4 elapsed median |
| --- | ---: | ---: | ---: |
| 20 Era owner reactivations | 4,400 → 0 | 98 → 48 ms | 70 → 37 ms |
| 20 Anniversary owner reactivations | 5,040 → 0 | 128 → 59 ms | 84 → 43 ms |
| 20 Era container regenerations | 4,400 → 0 | 68 → 29 ms | 60 → 20 ms |

The regeneration workload made 20 native-shaped `OpenBag` calls in each arm. Steady refresh work matched, and the 40 matched shape controls included physical replacement and both Baganator handoff routes. The two Lua engines passed the maintained Era and Anniversary fixtures from the installed Retail source. Native Classic client memory, visual parity, and timings remain pending.

### Auction Shopping failed offer revision

Auction Shopping serializes the 13-field offer revision only when there is a stored failure for that requirement. Eligible Retail Browse and commodity results, Forever nested wheel and Browse callbacks, and legacy Classic Browse all kept their observed prices, list output, selection and provider calls. Both current and stale failure records still take the same retry path. The independently injected nested failure case matched visible output while serializations fell from 384 to 16.

Across 24 populated Retail Browse/Reset callbacks with collection paused, temporary allocation declined from 3,547,687 to 3,349,500 bytes on Lua 5.1 and from 3,001,492 to 2,366,612 bytes on Lua 5.4. With ordinary collection, 48 callbacks had medians of 37 to 33 ms and 30 to 29 ms. Forever nested timing was mixed. The six maintained suites passed on both engines from the installed Retail FluxLogistics folder. Native CPU, allocation, and timings remain pending.

| Retail-installed Lua owner | Before SHA-256 | After SHA-256 |
| --- | --- | --- |
| [Combined Bank](../Inventory/Builtin/FluxClassicCombinedBank.lua) | `6508302b5f7cdd64243eeca991cc658e9452e30659dfaa743298f095b3a5f2fc` | `0e17e5f8bda47a38d45618af839151b0eb0f00cc68688ab58327bd1302f21f35` |
| [FluxLogistics Shopping UI](../../FluxLogistics/FluxCraft/UI.lua) | `ecbb95644714a150f09d9a749c2e256d7fcefb052ebd8eb4b6791d0407166f58` | `2db12c103ae1968941596d9b6270d4c2e551ee7053c54394a4d076f331410ab6` |

Both pre-edit files matched the 6 December source checkpoint byte for byte. The installed-source test report SHA-256 is `5aa117fb3eea03e6eb3131b201b4e3bc4c114826e4b847ffef0a07cc2b3b714f`. The external `performance-2026-12-07-background-and-owner-replays/evidence.zip` archived 43 entries at SHA-256 `9951cbff5a04b599ecbbe3459d2de507dd4d569a568101915b52da6f601dd2d9`.

### Forever background backpack rehearsal

Forever build 71309 restarted and was verified at 1890 × 993. The local game readback confirmed FluxUI, FluxLogistics and the optional probe were loaded. The background driver opened and closed the warmed Baganator category backpack and photographed both endpoints. Two foreground ticks occurred while the bag was open, so the 34-row bracket is ineligible for a matched CPU and memory comparison. A separately recorded closed control had 34 background rows and saved in the client. A visible chat field of uncertain ownership prevented the final readiness command and export. The five addon enablement files and prior on-disk probe data matched the pretrial backups.

The revised matrix admission binds the manifest, first sampler receipt, all three arms, exact window identity and viewport, and inventory provider. An archived valid pilot reproduced and an archived failed visit was rejected. A generated nine-run cohort passed with three visits per state. The original nine rejection controls and 32 new malformed or mismatched inputs were rejected. These are admission checks. The native three-state backpack comparison remains open.


### Forever matched background backpack pair

One warmed Baganator category backpack visit and one closed control passed independent game, Windows, and screenshot admission on Forever build 71309. Both addons were loaded. Both 24-second runs used the same 1890 × 993 viewport, client epoch, and profiling preferences. Windows sampled 34 rows per raw bracket and the time join retained 23 eligible rows per run.

| Metric | Closed control | Backpack visit |
| --- | ---: | ---: |
| Frame p95 lower bound, ms | 30 | 32 |
| Longest frame, ms | 121 | 112 |
| WoW process average logical cores | 2.541 | 2.531 |
| Final paired working set, bytes | 5,409,505,280 | 5,421,076,480 |
| Final paired private memory, bytes | 7,982,616,576 | 7,992,143,872 |
| FluxUI reported Lua memory at finish, bytes | 117,112,792 | 108,466,332 |
| FluxLogistics reported Lua memory at finish, bytes | 10,339,127 | 10,339,127 |
| FluxUI median recent addon CPU, ms per frame | 0.102163 | 0.100645 |
| FluxLogistics median recent addon CPU, ms per frame | 0.000000 | 0.000000 |

The visit opened at 7.955 seconds and closed at 15.968 seconds. The 112 ms peak ended at 0.112 seconds, before the bag opened. The action windows contained one frame of at least 33 ms near opening and two near closing. The closed run began with about 115 MB more working set, so its lower finish and the visit's higher finish are observations from different starting heaps. The two runs cannot attribute a memory change to the bag or one addon.

A guarded background reload exported the completed game records. All five original addon enablement files still matched the backups. The earlier full diagnostic file is archived byte for byte with SHA-256 `a3a41da0c153709743ca546f29eff1df167ae9e39c351c216ef29679a8bac2f9`. The sealed pair receipt SHA-256 is `14432bb148695fb8f2ec5ab8d27ed764d7c509661ffe825d157bcf4650423a63`.

A separate passive capture validated the foreground event witness on this client and current desktop. The receipt matched 17 host samples, 228 passive checks, and zero recorded foreground transitions over the observation interval. Offline controls reject a sub-second foreground change between otherwise eligible one-second samples. The event witness was verified in the later passive capture and the pair retains its original sampler and screenshot proof. Comparisons with FluxUI alone and both addons disabled remain open.

### Settings typography tree allocations

The typography traversal consumes the first two frame children or regions directly and keeps iteration over wider result sets. Fonts added late to a cached hidden page still receive the same typography. Lookup and invocation order, region and child reads, nil handling, and font restoration matched in the exact Settings shell replay across five client models and both Lua engines.

Two 21-destination Retail Settings browse cycles traversed 5,232 nodes. The candidate avoided about 9,282 temporary result tables and saved 722,704 bytes with collection paused on Lua 5.1 and 649,815 bytes on Lua 5.4. Nine opens and reopens saved 28,144 and 25,300 bytes. Both ordinary-collection medians were 7 ms before and after that open workload. Fully cached navigation performed zero traversals in either variant.

The installed [theme owner](../Core/Theme.lua) changed from SHA-256 `3351f37b173b27b934ee8a542245c9616d1ab798cd34f65a84f70b24e6adaa69` to `81b4bca8e2e0135543d342cbe19fc6d24cfe307fdd6bf6cb9583a579ce9f0e8c`. The exact current source matched the previous external archive before replacement. The 1,368-check Settings rework, 195-check search replay and Block typography tests passed per engine from the installed Retail directory. Native first-open timing and peer source adoption remain pending.

The raw captures, verified analysis, foreground witness and paired Settings measurements are in `performance-2026-12-07-backpack-pair-and-settings/evidence.zip`. The archive SHA-256 is `15bfc1ebec0c341067013fccd43ef8d87fbb9f741c4932d3796b797e6b8ef22d`.


### Workbench Planner inventory zero counts

FluxLogistics now omits ordinary zero counts from the owned inventory map copied at source decisions. The initial normalization retains distinct floating and signed zero representations and ordered overwrites of numeric and string item keys. Positive availability, source branch ordering, full plan output, and suspended and nested preview behavior matched. The pending-cursor and commodity validation trials stay in scratch because their timing evidence was mixed.

| Desktop Workbench quantity edits | Temporary bytes saved on Lua 5.1 | Temporary bytes saved on Lua 5.4 |
| --- | ---: | ---: |
| Eight dense Mists edits | 1,029,712 | 616,032 |
| Eight ordinary Forever edits | 42,880 | 25,920 |

Collection was paused for the temporary allocation measure. Retained bytes matched on ordinary Forever edits. Dense Mists retained bytes changed by −3,184 on Lua 5.1 and +48 on Lua 5.4. Ordinary-collection dense Mists timing overlapped on both engines. The six maintained suites passed from the exact installed Retail companion source.

The installed [Planner owner](../../FluxLogistics/FluxCraft/Planner.lua) changed from SHA-256 `5b689822ed82999d3cc37989d22e33391c602f12ad3f0bcfa20349b1400b5c47` to `41d1cb5ae3050f954c1a469c5fb32c650560815b08b66edd18822287fe85d963`. The installed-suite receipt SHA-256 is `ed9a5d016016684926c1b9b480132b1d814bf6503e8015169b1d965d531d4081` and paired evidence is in `performance-2026-12-07-backpack-pair-and-settings/logistics-planner-zero-counts.zip` with archive SHA-256 `39014e29eda3d81ffa38cfd33777440f63a0b6fb7304b636edbc278512237e61`. Native client CPU, heap and timing remain pending.

### Foreground witness during matrix rehearsal

The both-loaded matrix rehearsal verified one scene, live inventory, the current Baganator category view, and display scale before timing. The first independent foreground trace recorded a WoW focus event and minimization. A second attempt passed the independent background witness, then its action driver stopped after a screenshot happened while a hardware modifier was held. The driver now waits briefly before targeted keys and accepts read-only captures during ordinary physical input. A later attempted trace encountered another focus change and left the bag closed. The test-owned prompts and the bag opened by the interrupted visits were separately verified and cleared from the background window.

The five original addon enablement files still match. No comparison arm changed. The 60 local packets for the three intended roles compile on both Lua engines. The readiness, original interrupted trace and driver sources are in `performance-2026-12-07-backpack-pair-and-settings/backpack-matrix-first-witness.zip`, SHA-256 `7033af95b94240f749b6c6fb5c2fbf50f1b3048cef056ed236b647acd0634550`.

The admitted pair's 112 ms visit peak is the first counted interval. Ignoring just that interval leaves a 65 ms visit maximum and the same 32 ms p95 lower bound. The closed control has no per-frame ordinal. The probe refreshes memory and enumerates addons while arming, so the first counted interval can contain arming-frame work when the discarded callback runs in that frame. A closed run with the same per-frame capture, and a matched marker-only command with an already-running observer, are still needed to measure setup separately.


### Native probe start cost

The closed-backpack startup pair used one already-running lightweight frame observer. It compared a marker-only local command with the normal five-second probe arm on the same Forever 71309 window at 1890 × 993. The real recording acknowledgement and the exact saved arm ID were both verified. An independent Windows observer completed 502 checks with zero recorded foreground transitions.

| Native measurement, ms | Marker | Probe arm |
| --- | ---: | ---: |
| Synchronous local dispatch wall time | 0.002 | 87.522 |
| Interval between callbacks bracketing the command | 16.742 | 104.977 |
| First native update elapsed after command | 17 | 17 |
| Second native update elapsed after command | 27 | 114 |
| Third native update elapsed after command | 16 | 30 |

The normal arm therefore contributes a substantial interval in this scene while the bag stays closed. This pair measures synchronous wall time and client elapsed intervals. The contribution of each setup operation and exclusive addon CPU remain unresolved. In earlier longer backpack captures the largest frame also preceded the opening. The large first frame in that capture should be interpreted alongside this measurement.

The packet shadow tests passed 209 checks per Lua engine and rejected nine malformed traces. The native startup receipts include the exact screenshots, normalized time readout and original foreground observer trace. A separate transport check confirmed that the game exposed an unused temporary F13 override but its background window key message did not invoke the test callback. The game acknowledged that the temporary override was cleared. The existing background local-command route remains the tested action transport.


#### Native addon-memory refresh timing

After verifying the restored profile, a separate local command timed the same [addon-memory refresh API](../tools/FluxPerfProbe/FluxPerfProbe.lua#L73) used by the normal probe arm. Three runs on the same background Forever process measured 87.087, 111.379 and 97.141 ms, with a median of 97.141 ms. The two adjacent timer reads each took 0.001 ms. The following nonforcing heap-count bracket took 0.004–0.007 ms. No full capture armed for these commands. This isolates a synchronous source of the probe's setup hitch in this client and scene. The direct calls ran at different moments from the single 87.522 ms full dispatch, so they do not partition that sample.

Window screenshots, guarded dispatch receipts and OCR readbacks are in `performance-2026-12-07-forever-backpack-matrix/probe-memory-refresh.zip`, SHA-256 `e8290e806759ec0c72dc7c9334a73dc5f738244e12b8f3671099f6e42d770240`.

### Nameplate aura lane child results

The countdown tick consumes the common zero-, one- and two-child native lane results directly. It still protects the native child lookup and retains the original result handling for longer and sparse tuples. The replay matched native-shaped reads, secure admissions, fades, art placement and the output digest, including restricted or failed getters, sparse order and physical plate reuse.

| Desktop Forever replay | Temporary result tables avoided | Lua 5.1 bytes saved | Lua 5.4 bytes saved |
| --- | ---: | ---: | ---: |
| 20 sparse plates across 80 polls | 4,800 | 423,680 | 385,216 |
| 40 plates with 10 remove/add pairs across 80 polls | 9,630 | 847,440 | 770,336 |
| 20 dense plates across 40 polls | 800 | 89,600 | 83,136 |

The temporary byte measurement pauses collection. Retained heap was effectively unchanged and observed CPU intervals overlapped. The exact Retail [nameplate owner](../Nameplates/Countdown.lua) moved from `49ec52d8f5fb212e59f6fbc0d1c04a5903118b03fbd14716e3d03088e9e44cee` to `a4c9f16d9b239c6ec8f37c9edebe1d562f517a5a081793a84f7528954499bf8c`. Every installed suite passed on both engines, including 1,290 countdown, 297 appearance and 101 secure-aura checks per engine. Native combat timing and taint remain pending.

### Workbench linked order grouping

Workbench uses an order projection containing the scalar grouping fields for local requested account crafts with rich pending graphs. The original full-order getters, nested decorated payloads, transfer dependencies and provider overrides keep their full projection. The fast path checks the original graph without deep-copying it. Queue rows, recipient counts, selection, numeric and string recipe identities, and nested refreshes matched, including a wrapped-field reentry control.

| Desktop queue actions with local supply | Lua 5.1 temporary bytes before → after | Lua 5.4 temporary bytes before → after |
| --- | ---: | ---: |
| Eight Mists refreshes with 20 jobs | 6,539,072 → 4,752,192 | 5,957,515 → 4,713,355 |
| Eight Forever refreshes with 12 jobs | 2,811,839 → 1,877,951 | 2,477,178 → 1,826,682 |

Collection was paused for the temporary allocation measurement and retained heap matched. For 12 normally collected Mists actions the elapsed medians improved from 101 to 88.5 ms on Lua 5.1 and from 77.5 to 73.5 ms on Lua 5.4, with differing paired spreads. Forever Lua 5.4 elapsed samples overlapped. Six maintained suites passed on both engines from the exact installed companion source.

| Retail-installed Lua owner | Before SHA-256 | After SHA-256 |
| --- | --- | --- |
| [NetworkOrders](../../FluxLogistics/FluxCraft/NetworkOrders.lua) | `3f76c66573ed235231e39066975a4581e22da7d36f82b89831bcb49752a0965c` | `75036821ee3b00734700240197e6620ed138df8aa50d4654a752b746461fb602` |
| [Workbench UI](../../FluxLogistics/FluxCraft/UI.lua) | `2db12c103ae1968941596d9b6270d4c2e551ee7053c54394a4d076f331410ab6` | `4b6dc6916477e115a69c3407ab7948287f1acf583ca299c8f1601de154e1a995` |

All three current owners matched their dated baseline checkpoints before edits. The native probe-start evidence, exact installed source verification and raw paired replays are in `performance-2026-12-07-probe-start-and-owner-replays/evidence.zip`, SHA-256 `8f58621113daa6391f952553b5916220c7883ab0c290d23715d0d35e3b2d5692`.


### Forever backpack visits across three addon states

Nine 24-second background recordings passed both the strict game/host join and the independent Windows foreground check. There were three visits each with both Flux addons disabled, FluxUI alone, and both loaded, on one Forever 1.60.1.71309 process at 1890 × 993. The three roles matched the sampled position, camera, bag contents and UI-scale digests and used the same warmed Baganator category backpack. The two FluxUI-loaded roles reported Syndicator as FluxUI's inventory provider. All nine retained the same 20 companion addons and the same profiler and viewport configuration. The modern profiler was active, `scriptProfile` was 0, and both frame-cap switches were off.

Open landed 7.815–8.391 seconds into the captures and close landed at 15.875–16.050 seconds. Backpack visits lasted 7.552–8.114 seconds. Each Windows bracket supplied 34 raw rows and the exact join kept 23 eligible rows per recording. Five to seven whole-process samples fell strictly inside each before-open, open or after-close phase. One accepted disabled visit contains a foreground switch between two other windows. The observer saw no Forever foreground event during any of the nine runs.

| Addon state | Frame p95 lower bound (ms) | Maximum frame (ms) | Whole-process average logical cores | Working-set bytes at end | Private bytes at end | FluxUI-reported bytes at end | FluxLogistics-reported bytes at end |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Both disabled | 21 | 61 | 2.634 | 2,781,700,096 | 7,843,594,240 | Disabled | Disabled |
| FluxUI only | 32 | 105 | 2.475 | 3,128,160,256 | 8,146,919,424 | 97,677,870 | Disabled |
| Both loaded | 31 | 113 | 2.369 | 2,706,919,424 | 8,182,566,912 | 103,747,997 | 11,682,296 |

Values are medians across the three runs per state. The whole-window process CPU ranges were 2.602–2.660, 2.380–2.532 and 2.340–2.448 average logical cores, respectively. During the open phase the ranges were 2.462–2.638, 2.377–3.069 and 2.110–2.397 cores. Working set measures resident process memory and private bytes measure committed private process memory. Addon-reported memory comes from the game profiler's memory snapshot in the same captures. Median recent FluxUI CPU was 0.106 ms with FluxUI alone and 0.105 ms with both loaded. The recorded recent FluxLogistics metric was zero in these captures, at the resolution exposed by the client.

Across the six FluxUI-loaded runs, the ±250 ms opening margin contained one or two frames of at least 33 ms per run. That margin contained zero such frames in each disabled run. The longest frame in every run landed outside its opening and closing margins. Four of six loaded runs peaked 104–113 ms after the probe armed. The [closed-backpack startup pair](#native-probe-start-cost) measured probe overhead separately. These sequential reloads were sampled in a live crowded scene. Process memory, CPU and frame timing include the full game workload and can shift independently of the addon-reported values. Further attribution needs a callback-level witness under the same action.

The first disabled attempt was excluded when an unrelated foreground switch interrupted the guarded close. The exact test-owned panel was closed in the background. The replacement run set independently re-established readiness and used a new attempt prefix matched against the two earlier roles. After export and reload, a game readback verified that FluxUI, FluxLogistics and the existing probe were active. All five original addon enablement files matched byte for byte. The benchmark kept the existing profiling preferences and left the backpack closed.

The raw recordings, exact analysis sources, background-window screenshots, independent witness, admitted metrics and final restoration are in `performance-2026-12-07-forever-backpack-matrix/evidence.zip`. Archive SHA-256 `e091254ac842f2da7a35c3088c1b17c4cfa4c13df390d5a15f9f1fc8f097fab7`. Acceptance receipt SHA-256 `b16fd6e89e5485677d72a02699c81db107799460d80d80f87a5c8b79f9421e20`. This covers the named Forever background visit. Peer-client native coverage and individual callback timings remain open.



### Probe timing without the addon-memory refresh

Append `nomemory` to a named `/fluxab` command to collect frame times and addon CPU with no in-game addon memory reads. The start and finish snapshots keep the viewport, full loaded-addon list, CVar values, and profiler fields. Existing commands default to the full Lua-memory snapshots. The analyzer rejects mixed modes and rejects `nomemory` when exact native Lua bytes are required. The Windows sampler still supplies process CPU, working-set bytes, and private bytes.

Three full and three `nomemory` arms ran in the same Forever 1.60.1.71309 background scene with both addons loaded. The named Baganator category backpack stayed closed. All six exported records passed modern CPU validation and shared the same endpoint configuration after the omission marker was removed. The independent watcher recorded 678 checkpoints, zero foreground transitions and a maximum checkpoint gap of 111.59 ms. The post-export readback confirmed both Flux addons and the probe were active. The five original enablement files matched their saved hashes.

| Probe mode | Startup dispatch samples (ms) | Dispatch median (ms) | Maximum frame range during the recording (ms) |
| --- | --- | ---: | --- |
| Full | 82.770, 107.994, 90.223 | 90.223 | 128–153 |
| `nomemory` | 0.516, 0.455, 0.515 | 0.515 | 43–50 |

The full-mode maximum was the first counted frame in all three runs. With `nomemory`, the maximum occurred later in all three runs. These are closed-backpack startup controls in one live scene. The full mode remains the source of exact addon memory bytes.

The Lua probe passed its maintained suite on Lua 5.1 and 5.4. The Python analyzer passed 52 tests. Both analyzer revisions emitted byte-identical reports for all 27 previously admitted full-mode Settings, Spellbook, and Backpack visits under deterministic report ordering. Installed Forever probe SHA-256 `58d4eedb9b8860511cb69a1f85411639d6b0b3f46cadfa8be35f6cf0d22f8668`. Archive `performance-2026-12-07-probe-no-addon-memory/evidence.zip` SHA-256 `0f03bf161c5da2dae36daaa923d3a4761d34b38e5f508fe42acaa9df655bea2b`. The native receipt SHA-256 is `6b23ed05be97bfd0eabef0676f88998e0e08c1c92811e625bdfceaa1ece49812`.

### Binding tooltip label allocations

The condition summary reuses six fixed label maps and two ordered key lists. The replay used the actual tooltip writer, condition formatter, and native-shaped add-line and clear callbacks. Shared-key hovers, repeated clears, reentrant profile reads and protected access retained the same text, native reads, and callbacks.

Across 200 shared-key hovers, the Forever model made 1,200 summaries. It avoided 9,600 temporary tables, saving 3,513,600 bytes on Lua 5.1 and 2,361,600 bytes on Lua 5.4 with collection paused. The normal-collection elapsed medians improved from 16 to 14 ms and 18 to 13 ms, respectively. The equivalent Retail medians improved from 19 to 15 ms and 14 to 12 ms. The eight tables add 1,758 and 2,301 retained bytes at module load on the two engines. Both maintained suites passed 495 checks per engine and the focused fixture matched 33 tooltip states per engine.

### Mail Storage attachment group allocations

The mailbox refresh groups attachments by rank and then exact identity. The same groups are created in the same order. Expiry sorting, mixed ranks, returned parcels, search, and the parcel selected for pickup matched. The ordinary populated fixture built one grouping table per refresh, down from 65. The dense fixture built one, down from 146. The two-engine replay covered five client shapes and thirty parity cases.

| Visible mailbox replay | Lua 5.1 elapsed median | Lua 5.4 elapsed median |
| --- | ---: | ---: |
| 660 typical refreshes | 115 → 106 ms | 103 → 90 ms |
| 330 dense refreshes | 128 → 115 ms | 143 → 116 ms |

Across 64 ordinary refreshes, paused-collection memory fell from 3,292,243 to 2,866,259 bytes on Lua 5.1 and from 2,330,195 to 2,002,515 bytes on Lua 5.4. All dense timing pairs improved. Some typical or mixed timings reversed. Retained-byte medians matched. The installed owner passed 30 modeled parity traces and 10 maintained test runs.

Both changed addon owners had identical baselines in all five client folders. The scoped installation verified ten resulting copies, their TOC entries, and metadata for 62 available settings files. The [Binding owner](../Binding/Core/Conditions.lua) SHA-256 is `81161260e010ab2fe80249bb374140f4cab31c91b111a4c54f5a1d686284054d`. The FluxLogistics Mail Storage owner SHA-256 is `00f21008b0da19ea75fc0895ee56b474fe538f620d2d588020dc19f5da87b0ff`. The staged source, installed results and raw samples are in `performance-2026-12-07-tooltip-and-mail-storage/evidence.zip`, archive SHA-256 `af497c787ce37c2c781a8fa5ee5b9de800ce3b74f5b8d684b4a4ccb6a687b4df`. The ten-file installation receipt SHA-256 is `1f2c54521649becd362440275a70d9f5fd51cc33d7b8f88f9bbda3aeb5a0756f`. Native performance of these two runtime owners remains pending.



### Strict background native intake

The analyzer now accepts `--window-check background` for a sampled Windows background test. It requires a known foreground owner outside WoW, a visible unminimized client at the probe viewport, one process creation time and window handle, and a sampler bracket that covers the complete possible probe interval. Host gaps above 1.5 seconds and overlapping possible run windows are rejected. CPU and memory figures still use only rows guaranteed to fall inside each probe window. Continuous foreground evidence comes from the independent WinEvent witness and is checked separately from the sampler.

All 57 analyzer tests passed. The new mode admitted all nine archived Forever Settings visits using the original continuous raw host brackets (only their run labels were rebound). Their individual and summarized CPU, memory, and frame metrics matched the previously admitted views. The legacy mode reproduced byte-identical reports for 27 already admitted Settings, Spellbook, and Backpack runs with a fixed Python hash seed. The new mode rejected a captured Backpack bracket whose first host sample arrived after the earliest possible probe start. Its previously accepted conservative-interval result remains recorded under the earlier admission policy.

Archive `performance-2026-12-07-background-idle/verification-and-scratch.zip` SHA-256 `b00d987528e4113f66b5878b6faae1aea4304906e438f8a9bbe4de4fbfe1efd4`. The analyzer SHA-256 changed from `78009f3f8bef6b3bcad38d108938b2ea0a64c185eb8862536fe602427dae0eb7` to `82a98e826b72eb3a5d9822974abbd0c7865b36a5890e17534f172eca295f85b0`.

### Busy aura and auction candidates retained for reference

The unit aura timer-text replay replaced 13,088 repeated native text writes with 13,200 getter and access checks across 220 half-second polls of 60 visible icons. Temporary heap was flat. Normal-collection median elapsed increased from 10 to 16 ms on Lua 5.1 and from 9 to 15 ms on Lua 5.4. The short and overwrite controls also paid extra reads. The candidate stays in scratch.

The FluxLogistics Auction Shopping projection trial removes a temporary wrapper per admitted item. Thirty-two populated Retail Browse refreshes lowered paused-collection memory from 4,465,628 to 4,355,036 bytes on Lua 5.1 and from 3,154,388 to 3,074,516 bytes on Lua 5.4. The corresponding Forever nested replays fell from 8,795,420 to 8,574,236 and from 6,186,844 to 6,027,100 bytes. CPU results varied by engine and path, and retained medians matched. All 28 parity pairs and 24 maintained calls matched. The candidate stays in scratch. The raw traces for both candidates are in the [same evidence archive](#strict-background-native-intake).



### Crowded Forever idle across three addon states

Nine 18-second idle recordings passed the strict background intake and the independent foreground witness. Three each used both addons disabled, FluxUI alone, and both loaded. The tests used one Forever 1.60.1.71309 process at 1890 × 993 and the same stationary scene, inventory and UI-scale digests. The Stormwind Auction House room remained crowded, with the bag and benchmarked panels closed. The same 20 companion addons and profiler/cap settings were verified at both endpoints. The modern profiler was active, `scriptProfile` was 0, and both frame-cap switches were off.

Each raw bracket had 27 Windows rows. The strict background proof used 21 sampled rows spanning the full possible wall interval, and CPU and RAM used 17 guaranteed-interior samples per recording.

| Addon state | Frame p95 lower bound (ms) | Maximum frame (ms) | Average logical cores | Working-set bytes at end | Private bytes at end | FluxUI-reported bytes at end | FluxLogistics-reported bytes at end |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Both disabled | 26 | 69 | 2.702 | 2,807,615,488 | 8,002,502,656 | Disabled | Disabled |
| FluxUI only | 32 | 112 | 2.459 | 3,061,665,792 | 8,243,347,456 | 103,765,492 | Disabled |
| Both loaded | 38 | 127 | 2.440 | 3,127,435,264 | 8,294,170,624 | 116,049,458 | 8,549,847 |

Values are medians across the three runs per role. Median recent FluxUI CPU was 0.107 ms per frame with FluxUI alone and 0.124 ms with both loaded. The client reported zero recent CPU for FluxLogistics in these windows. Whole-client CPU includes the changing activity in the room. Windows memory includes the shared process history across UI reloads. Full probe mode is needed for the byte readings and also performs the synchronous memory refresh measured earlier in the session.

A Windows observer checkpoint with an unknown foreground owner excluded the first attempt at the third FluxUI-only repeat. Its newly named replacement passed. In another completed run a visual readback of the captured acknowledgement confirmed a single OCR hyphen insertion. Its exact record ID, raw sampler and foreground witness were verified before admission. The original active profile and all five saved enablement files were verified after the last export. The operations used only the verified background window.

The results, original observations, screenshots, independent witness, and restoration receipt are in `performance-2026-12-07-background-idle/idle-native-evidence.zip`, archive SHA-256 `23791a808a8208a0b091cbfbd2a718135f6cd443e750cac1f440f0c4354b528c`. Acceptance receipt SHA-256 `6db358cd9f7d4b5e83e2eca7a11648f4ed599c44d05834e2ff58d17a8abd3948`. A current quiet-world comparison, separate low-overhead timing cohort, and equivalent native peer-client runs remain open.

### Nameplate threat selection allocations

The nameplate threat owner reuses a helper for target and focus selection checks in the 0.25-second threat tick. It preserves protected native reads, target-first short-circuiting, late replacement of a focus method, texture changes, and hide and cleanup behavior. All five client models matched the read and draw traces.

In the 40-plate Forever desktop replay, 3,200 steady checks avoided 307,200 temporary Lua bytes and 3,840 cycling checks avoided 368,640 bytes with collection paused on both engines. The 1,600-check Classic Era case avoided 153,600 bytes. Retained memory and the Retail inactive control matched. Elapsed timings were mixed across the cases. The installed owner passed 1,688 maintained checks plus 45 modeled control states per Lua engine.

The exact [source](../Nameplates/Core.lua) is installed in all five client folders. SHA-256 `57e097f2d20f891037d371cb966f0d040d6c3fe57b0ce8057f76e6f8c0688e83`. It was installed after restoring the native idle comparison. The currently running client had loaded the previous code for those idle measurements. Native combat timing remains pending. The checkpoint and raw replay are in `performance-2026-12-07-nameplate-selection/pre-edit-and-replays.zip`, SHA-256 `968621cb6394d28f2108e40b0d5e4480bf04e26dce2a13ed8019731adee0f18f`. The installed-tests receipt SHA-256 is `6a616a43eb920cd2881a0203f06de97b222cd640b459e9e9233cd27df1aed64d`.


### Forever Character panel visit and closed control

The optional probe pins the native Character parent and Paper Doll child at arm time. It requires the exact equipment subframe to be effectively visible and observes the closed parent at both endpoints. An alternate tab, a hidden ancestor, a replaced frame, or an inaccessible reading invalidates the run. Era and Anniversary omit the active-tab field in the source-pinned route. Their effective parent and child visibility provides the evidence. Both Lua fixture engines and all 58 analyzer tests passed. Replaying all 27 previous Settings, Spellbook and Backpack observations produced byte-identical fixed-window reports. Nine archived Settings visits also passed the full background intake again.

One warmed Paper Doll visit and one closed control ran on Forever 1.60.1.71309 in the same stationary Stormwind scene, at 1890 × 993, with both Flux addons and the same 20 other addons loaded. The two 24-second windows used modern addon CPU and omitted the probe's in-game memory refresh. Both retained exact whole-process Windows memory bytes. The visit opened at 8.381 seconds and closed at 16.372 seconds. Each comparison bracket had 34 Windows samples and an independent foreground witness.

| Observed metric | Closed control | Paper Doll visit |
| --- | ---: | ---: |
| Frame p95 lower bound, ms | 39 | 38 |
| Maximum recorded frame, ms | 62 | 62 |
| Peak frame timestamp, seconds | 18.691 | 12.138 |
| Average logical cores | 2.416 | 2.463 |
| Windows working-set bytes at end | 3,070,144,512 | 3,078,356,992 |
| Windows private bytes at end | 8,285,822,976 | 8,289,415,168 |
| FluxUI median recent CPU, ms per frame | 0.119 | 0.122 |
| FluxLogistics median recent CPU, ms per frame | 0 at profiler resolution | 0 at profiler resolution |

The visit peak fell outside the opening and closing intervals. Two frames of at least 33 ms were observed near each transition and 111 elsewhere. The closed control recorded 125 frames of at least 33 ms. The visit contained eight in-game and six Windows samples in its open phase. This single pair describes a crowded scene on the pre-change owner. The three-state Character comparison, in-game memory readings for this action, and native before/after timing remain open.

A readiness read arrived before the first closed-control receipt finished writing. The typed test draft was verified and cleared. Another control was excluded after its acknowledgement was misread. The final closed run matched both exact acknowledgements. The opening run's final marker was transcribed from its saved original crop after OCR fragmented its ID. The original profile and all five enablement files were verified after export, and the original probe history is preserved in the pre-edit archive. No profiler preference was changed.

Probe SHA-256 `6e0f8aa07e4e5a5212cf338ba040ee5dd3128e832de43e85aa70fe6289d5f7c0`. Analyzer SHA-256 `23828a500c0661db23300a416d0ba407b677a2507bb06e5f0f005f26e162be4b`. [The Character observer](../tools/FluxPerfProbe/FluxPerfProbe.lua) uses the [source-pinned Forever CharacterFrame](https://github.com/Gethe/wow-ui-source/blob/e52e9b10ac9a55e7e3a7956f407da0872bf8a922/Interface/AddOns/Blizzard_UIPanels_Game/Camelot/CharacterFrame.lua#L3).

The raw samples, screenshots, saved export, foreground proof, and source checks are in `performance-2026-12-07-character-window-probe/character-native-evidence.zip`. Archive SHA-256 `6c5d7fed26ac3ec90977625193c6974d8f5cbdf94785868e4efc71fe2f37e39b`. Admission receipt SHA-256 `92b53fa0b15cf0453019fec2ddb6a8c58619010d37cfaad0a8207c80a288822a`.

### Paper Doll stat label allocations

The existing label lookup keeps the eight native field reads and uses the ordinary populated Label region before allocating the fallback list. The original sparse fallback length, field order, text normalization, and layout stay intact. The timed desktop run exercised the prewarmed native-shaped equipment view with 24 player and five pet rows. It performed the same lookups, label reads, anchors, visibility transitions, and value updates.

| Desktop workload | Lua 5.1 before to after | Lua 5.4 before to after |
| --- | ---: | ---: |
| 120 warmed Forever-shaped openings, temporary Lua bytes | 1,836,118 to 131,158 | 1,761,942 to 130,518 |
| Same openings, median elapsed ms | 45 to 42 | 31 to 29 |
| 100 Retail or Mists-shaped refreshes, temporary bytes saved | 960,000 | 920,000 |

Both engines matched 770 fallback and lookup controls, five maintained suites, and representative requests against the exact newly installed Retail source. The option and operating-state checks covered all five client shapes. Full child CPU for the Forever replay was unchanged at the counter's median. Three additional paused-collection pairs per engine reproduced the exact Forever allocation counts with the candidate read from the installed Retail source.

All five installed FluxUI owners moved from `164602f9ae7463c9d65b003ca05f88a405b41eb6fd58f06d90e48e355438076e` to `2d15499fbb9f023ff3eace3d6a138d7cd62a2518c4c9e52ad1ecd23c371eb611`. The [installed owner](../StatusBars/FluxInfoFrame.lua) is backed by `performance-2026-12-07-paper-doll-workbench/source-and-replays.zip`, SHA-256 `6499433273b2dc10e84f850d15eb0b35170f3fff026dffeb3b8ed9a9cb7a7277`. Installed readback SHA-256 `4182ffe18cd7bf476129c49cd8f1229245f279d1a370d1e7fe2bd74044598ea5`. Allocation recheck SHA-256 `40121e76837663ddec7e707d1360a52e38ff538879319316df71ccbb33b56989`. The current native visit was captured before installation.

### Workbench outstanding output allocations

Visible queue output creates goal and input accounting tables only when the corresponding allocation branch is present. It retains recorded recipe, acquisition, bank, and outstanding-output math. Callback order and late receipt completion matched, including a nested trace whose inner read observed the newest bank receipt. Retained heap was identical in the measured controls.

On the Retail-source replay and separately on the older peer sources, 52 refreshes of a 28-job direct Workbench view saved 279,552 and 244,608 temporary bytes on Lua 5.1 and 5.4 respectively. This is roughly 9% and 8%. On the peer-source replay, 52 refreshes of an 18-job multi-step view saved 119,808 and 104,832 temporary bytes. Peer direct elapsed medians were 88 to 81 ms and 75 to 74 ms over 180 refreshes. The timing ranges overlapped. Retail timing was mixed, so the accepted gain is reduced allocation.

Retail moved from `0acd1305cc75f5898ec7562f68a612b3db5d1c91c6286909fcba3159751c1dc4` to `c56fd3097cfd429c82021fbb45d98b1e351e382048a45b3c7058d6e3605ba1fc` and passed 40 installed checks. Forever, Mists, Era and Anniversary used a byte-specific implementation of the same selected change. They moved from `b94debe1bc18f52fe62f3ac1f2d69b80f62c98066b0409cd00a4e333691b196c` to `3e29dd005a0665d71b5c8a49e911c42d7645a32b739c4b1e5d6e379cb1e0cdd3`. The four peer closures were validated independently before and after deployment, including their owned manifests. The peer readback passed 62 parity pairs. Native populated Workbench timing remains open.

The Retail checkpoint is `performance-2026-12-07-paper-doll-workbench/source-and-replays.zip`, with installed receipt SHA-256 `20ecd40d1801b7aa5912ddd23fefe4ad8f2476713333fbbc65896216581c32da`. The distinct peer checkpoint is `performance-2026-12-07-workbench-peer-output/source-and-replays.zip`, archive SHA-256 `0a758d6571125d24c63023bfa0097260bcb3c35ac44b5ac42c19b178bf0690ed`. The 80-sample peer receipt SHA-256 is `8124ad52400f80d1dd38cedc615c00f0e283e9e418cfe209a657f880422e727d`. Installed peer readback SHA-256 `47c95e734ffc9e2bba0964090d82b7bc690536f3c3f2692786f0848d8231889b`. The installed checks are collected in `performance-2026-12-07-paper-doll-workbench/installed-readbacks.zip`, SHA-256 `8b6712861b171eb50d7bbc5c15b59b9313d7ba7112ec63b897d8ac0d8618cee1`.


### Reverified Trinket and Mount paths

The three Extra Button System files from the earlier installed-source audit matched their exact older versions in all five client folders. Adjacent files in the same write intervals provided a broader provenance check. Of the matching Extra Button System paths, 55 paths shared the same timestamp between the four peer installations and matched the 5 December source list. In Retail, 58 Extra Button System sources in its later write interval matched that earlier list. The timestamps and bytes support a broad rewrite. The writer and intent remain unverified.

Three fresh exact-source comparisons verified the selected updates again. Each patch reused the same narrow operation and preserved the actual current dependencies. The deployment sealed and updated 15 files. Current source identities, both history checkpoints, and 50 available settings paths were verified before installation.

| Desktop exercise | Lua 5.1, before to after | Lua 5.4, before to after |
| --- | ---: | ---: |
| 640 dense Trinket Menu scans, temporary heap, KiB | 23,785 to 19,560 | 17,180 to 14,310 |
| Same dense scans, median elapsed ms with normal collection | 58 to 54 | 49 to 47 |
| 220 mount default selections, both preferred choices by journal row eight, metadata reads | 225,280 to 1,760 | 225,280 to 1,760 |
| Same displayed-journal selections, median elapsed ms | 114 to 1 | 103 to 1 |
| Private vendor spell keys on a dense collection refresh | 406 to 4 | 406 to 4 |
| Dense collection refreshes, temporary heap, KiB | 23,356.3 to 21,371.9 | 14,772.5 to 13,581.9 |

The Trinket Menu retained classification, metadata reads, visible rows, nested refresh, and scan cadence. Dense CPU and the empty and single-item elapsed samples varied by Lua engine. The journal early exit kept priority and raw-list fallback. Its late and dual-use scenarios kept the full relevant search, and elapsed ranges overlapped. The separate Mount Collection change retained native-shaped row, name and usability reads, selection, tooltip and secure-write traces. It saved temporary Lua heap on dense rebuilds. Native timing remains pending for all three owners.

The exact sources are in `performance-2026-12-07-trinket-mount-owner-recheck/before-and-replays.zip` with SHA-256 `62431c9a381c474315062106ce3bf17d6edafcd1d7a97bd26e496787227458ac`. Installed receipts are in `performance-2026-12-07-trinket-mount-owner-recheck/installed-readbacks.zip` with archive SHA-256 `b4a5f9e6033c36f538c5ebd8d5ce9d0a9e084600b8dc50b35ee12d09684ada06`. The mounted owner test receipt is `27ff4153c08b686bdf05a9cf1c6845af0d4670a61300b478bcaa88f9c761d46e` and the Trinket receipt is `ba064fb25f77a4cd038430c82c87279baa2eb9cb6ae62c11faa9716d8657016b`.

### Forever outdoor Character and observer preflight

The verified Forever process remained on build 1.60.1.71309 at 1890 × 993. The active scene had moved from the indoor auction room to outdoor Stormwind, so the indoor Paper Doll visit remained its own scope. The benchmark reloaded the current installed files in the background. The outdoor prewarm opened and closed the Paper Doll tab. A tighter chat crop recovered the full saved scene marker after recognition split it.

The first live arm recorded a probe acknowledgement whose label was split by OCR, so the action did not proceed. The replacement reached the guard after the scene had moved again to Goldshire and produced no admitted visit. All five addon enablement files matched the original hashes. A quiet-scene cohort and same-scene runtime before/after comparison are open. The private evidence includes the excluded raw recordings and the original diagnostic root.

The staged resize certificate requires the host sampler and foreground witness to agree on the exact starting, temporary, and restored client dimensions. It ties those observations to both controller call brackets, rejects unknown owners and incomplete or extra geometry changes, and keeps fixed-window reports identical. One synthetic resize passed and 24 negative controls were excluded. Three archived fixed-window reports matched byte for byte and 30 existing checks passed. The older v5 trace lacks the owner field required by this certificate. The guarded size-only controller passed 32 synthetic decision cases, and its synthetic output passed both existing verifiers. It keeps the original outer and client rectangles and restores only an observed test-owned intermediate rectangle. The tested controller is packaged in `performance-2026-12-07-character-current-owner/staged-viewport-controller.zip`, SHA-256 `cb868a858064f8b2937e708985cf8d9fbc3181f48eb7f760ca1525dd0023d6f7`. Native v6 timing remains pending.

The staged Workbench visibility observer passed Lua 5.1 and Lua 5.4 models for the five clients and both Classic profession owners. The sanitized Forever disk census found zero active jobs across three readable character records, zero published jobs for the current interface, and zero active account craft requests or procurement receipts. A populated run will need a live readback of eligible jobs. The workflow retains the stock opening route and existing mode preference.

The observer, raw rejection and five original-flag verification are in `performance-2026-12-07-character-current-owner/background-followups.zip`, SHA-256 `9723f7291cdba6e48db283ff5efd0ead840b728d54adfa5c4b568326ad976729`.


### Forever v6 resize and fixed-size control

Both 24-second traces used Forever 1.60.1.71309 in the same stationary inn scene with both Flux addons loaded, the same other-addon roster and caps, modern CPU profiling, and scriptProfile 0. The v6 renderer was identified at both endpoints. Timing mode skipped the in-game addon-memory refresh. Windows still supplied process CPU, private bytes, and working-set bytes.

The verified background nudge reduced the client area from 1890 × 993 to 1872 × 984. The temporary area was held for 2.551 seconds. The controller verified the original outer and client rectangles after restoring the size. The independent foreground witness and Windows sampler both saw the exact three-part sequence. The two 36-row host brackets each contributed 23 guaranteed-interior samples.

| Metric | Fixed | Resize |
| --- | ---: | ---: |
| Frame p95 lower bound, ms | 25 | 25 |
| Frame p99 lower bound, ms | 32 | 39 |
| Longest frame, ms | 40 | 302 |
| Display and scale notifications | 0 and 0 | 2 and 2 |
| Timed border passes and solves | 0 and 0 | 5 and 2 |
| Total measured border wall time, ms | 0 | 526.021 |
| Largest timed border group, ms | 0 | 264.152 |
| Mean whole-process logical cores | 1.637 | 1.588 |
| Process working-set bytes at end | 3,454,435,328 | 3,398,217,728 |
| Process private bytes at end | 8,116,695,040 | 7,973,277,696 |
| FluxUI recent CPU median, ms per frame | 0.095 | 0.093 |
| FluxLogistics recent CPU median, ms per frame | 0 at profiler resolution | 0 at profiler resolution |

The 302 ms frame ended at 8.363 seconds, 302 ms after the first display and scale notifications. The probe recorded zero timed border groups in that frame. The five timed groups across the resize window separately recorded 270.599 ms of planning, 138.507 ms of commit, 63.125 ms of solve, and 44.141 ms of geometry. These phase durations are wall time. The longest frame's trigger needs narrower attribution, and the measured planning and commit costs remain candidates in the border owner. The Windows totals cover the complete process in one pair and scope the byte readings to the full process.

The post-resize chat verifier opened the diagnostic Say prompt and rejected its usual template. A fresh screenshot verified the prompt was empty before it was closed. A new endpoint command confirmed the original scene and exact saved resize record. The original profile and all five enablement files passed the post-export readback. The original diagnostic root is in the pre-run archive.

Full evidence is in `performance-2026-12-07-forever-v6-native/native-v6-pair.zip`, SHA-256 `5bb014303a441f41860c5782c190323ed16cf735f65c65388dcc2e9ec8967407`. Pair report SHA-256 `87787fbcdea49b9a9203a35dbe9d7504fdea4aaab42f4c169a39cc36a22ff53e`. Renderer SHA-256 `a4ae25b547c4322465c4ced6bb8bdfea0e9339dce1c4e8b61cb7246fec7927bc`. The low-overhead three-state resize comparison and matched peer clients remain open.

A scratch trial split both orthogonal branch half-planes in one traversal. It preserved ordered geometry and UVs in both Lua engines, including 2,367 boundary cases per engine, 52 maintained fixture runs and exact dense, sparse and fallback mesh projections. Dense signed-distance evaluations fell from 1,560 to 780, with the same 624 intersection allocations. Across 64 below-normal timing samples, complete unprofiled dense replay medians were 614 to 626 ms on Lua 5.1 and 484 to 512 ms on Lua 5.4. The paired medians increased by 14 and 17 ms. The candidate stays in scratch. Replay and source evidence are in `performance-2026-12-07-forever-v6-native/border-split-scratch.zip`, SHA-256 `f1558b4246c22ded58814bb6f53563ecaa98348d2431a5ad48b04e25bde6a0da`.

### Respec saved binding summary

When the visible profile has a plain version 3 saved binding document, the summary relies on the saved count and the existing live comparison. It still captures the current document so that live state initialization and normalization run in the same order. No-profile, legacy, malformed, provider, preview, combat, and closed controls preserve their replayed behavior, call counts, or relevant UI results.

| Desktop exercise with normal garbage collection | Lua 5.1 before to after | Lua 5.4 before to after |
| --- | ---: | ---: |
| Retail, 64 visible same-profile refreshes, median ms | 79 to 67 | 66 to 54 |
| Forever, 64 visible same-profile refreshes, median ms | 74 to 61 | 69 to 56 |
| Retail, 24 dense refreshes, median ms | 162 to 129 | 135 to 121 |
| Forever, 24 dense refreshes, median ms | 158 to 125 | 129 to 109 |

The 288-run desktop batch and 110 model states retained capture, matching, label, and geometry work. The steady case halved the count/custom-summary calls from 128 to 64 per run. A separate paused-collection comparison of the steady case observed 3,576,320 and 2,800,640 temporary bytes saved on Lua 5.1 and 5.4. The fallback and closed paused controls had equal allocations. Native timing remains pending.

Retail moved from `4027d646d9a9b978b8abfae6db057ba6990c1c8005124e3510ce5f89010bb00d` to `e9cb0fb24cb409e66e649c3f322b3a1f54da3d2d39f86b31a22cbc14a4c0d2d5`. The other four installs used their own matched sources and moved from `bba7b1946f82db293bed145d25683eb1bc6d028003a9458928080775f7b91ebd` to `2dfc1e21d6ca3f158e54665a2cdaac435f9531be9cef3788225b3e3c254b7ded`. The installed readback ran both engines directly in all five addon roots.

### Mailbox procurement preview counts

Mailbox recipient selection and manual recovery previews now request the inbox view without carrying result fields they never consume. The take hook and the authoritative MAIL_INBOX_UPDATE path still capture verified bag counts. Invoice admission, vendor holds, delayed bag gains, duplicate callbacks, attachment reads and exact receipt quantities remain in their existing owners.

In the dense Retail preview, median action time fell from 81 to 32 ms on Lua 5.1 and from 65 to 25 ms on Lua 5.4 over the measured desktop run. Paused growth fell from 14,588.69 to 6,709.94 KiB and from 9,864.16 to 4,860.82 KiB. The exact peer-native fallback replay also improved from 71 to 31 and 59 to 25 ms. Maintained controls passed in both engines, including empty inputs, sparse inboxes, fallback carried counts and the authority checks around native take. Native populated mailbox timing remains open.

All five procurement copies moved from `6f83d159374e1f4a3f6ce406ec9ddea14035df991b29eb40bd7369850b7040b5` to `d4a4dc7b4879ad6040e73b83957a7b3d35f0de6465f4a57263cd2b8f4502453e`. Both optimization groups share the dated source archive `performance-2026-12-07-respec-mail-projection/before-and-replays.zip`, SHA-256 `30cc5af9e2a722d6387febbe5c905617c06d77d45aa6fc78b8612e315d7ba87c`. The 62 available settings paths and both histories were verified before installation. The installed tests and exact readbacks are recorded in `performance-2026-12-07-respec-mail-projection/installed-readbacks.zip`, SHA-256 `96668646d6dfa6f96928adb3b015b54a7c280a4d96bcc8a2d965663d69d49d9e`. The archive contains 38 installed checks, including Retail and Forever receipt traces and target-load checks in the four peer installations.


### Baganator consumable category refresh

When multiple consumable presets are visible, their manual category additions are grouped by owner in one pass. The one-preset route uses its existing direct pass. Category collision handling, membership, refresh cadence and callback reentry matched in the setup and held-out control scenes.

| Desktop exercise with normal collection | Owner visits per open | Lua 5.1 median elapsed, ms | Lua 5.4 median elapsed, ms |
| --- | ---: | ---: | ---: |
| 12 owners, one preset, 220 opens | 12 to 12 | 4 to 4 | 3 to 3 |
| 48 owners, three presets, 220 opens | 144 to 48 | 11 to 11 | 9 to 8 |
| 294 owners, 12 presets, 96 opens | 3,528 to 294 | 33 to 23 | 27 to 18 |

The 144 measured samples ran below normal process priority. Grouping adds 224 and 152 temporary bytes per open in the 48-owner replay and 704 and 440 in the 294-owner replay, with collection paused on Lua 5.1 and 5.4 respectively. Each retained result matched. The smaller scenario has essentially unchanged elapsed time. The improvement applies to dense multi-preset refreshes.

All five installed copies moved from `1467af9fccc82df1fc8c5adba12ac3d49b3b2f6ef7cb141f050cc95025ac746c` to `6459ede2e1ba365210646302edb487ae53f8520ff4f33a9125469f126e9813f3`. The actual installed readbacks ran 70 invocations across both Lua engines, including 4,100 maintained assertions, 120 behavior states, 30 loader routes and 40 projection profiles. The TOCs load the category owner before the compatibility loader. The optional Baganator owner was present in the checked Forever, Era and Anniversary installations. Retail and Mists late admission remains modeled. Native action and memory measurements for this source are pending.

### Classic Catalog availability watcher

The open Classic profession availability watcher reuses its two existing identity checks and projects only the identity needed for ordinary dynamic recipe rows. Station and special location rows keep the full projection. The existing timer cadence, native tool and cooldown reads, reagent and output checks, change publication and fallback behavior are covered by the matched replay.

Each time and heap entry gives before to after. Paused growth measures temporary heap over the named batch.

| Desktop model | Wakes | Lua 5.1 elapsed, ms | Lua 5.4 elapsed, ms | Lua 5.1 paused growth, KiB | Lua 5.4 paused growth, KiB |
| --- | ---: | ---: | ---: | ---: | ---: |
| Era Enchanting | 180 | 79 to 68 | 63 to 53 | 17,724.25 to 10,164.25 | 12,435.34 to 7,800.34 |
| Anniversary Enchanting | 500 | 58 to 46 | 50 to 41 | 12,329.56 to 7,079.56 | 8,653.78 to 5,435.03 |
| Mists TradeSkill | 215 | 98 to 99 | 82 to 84 | 19,651.33 to 14,330.08 | 14,479.57 to 11,153.79 |

Collection followed the existing replay protocol. The 160 samples include inactive and alternate source-shape controls. Retained heap matched. Mists saved temporary allocations with overlapping elapsed ranges. The shared active Catalog moved from `d1abc16d72c49b33588c9dc32ebb08fcf4345393c79671cfa777b5fd2efe9361` to `9223e512d9a950ab693dcc75b488b2e7e93ccb4d7425a3a4e63c661080a5f6fc` in Mists, Era and Anniversary. Forty-eight installed checks passed on those three clients, and four installed controls confirmed Retail and Forever do not enter the Classic watcher. The active tests verified an 89-file guard per installation, including 80 ordered load entries, before and after the checks. Native populated profession timing is pending.

The exact sources, matched raw samples, two verified Git histories and metadata for 62 accessible settings files were checked before replacement. The external `performance-2026-12-07-bag-classic-boundary/before-and-replays.zip` contains the exact prior and new Lua files. SHA-256 `f5e1ca6e09fdfad4df2083bd007261950425298ae037158e76907972df9d41bf`. The external `performance-2026-12-07-bag-classic-boundary/installed-readbacks.zip` contains 96 members, including source readbacks and the preserved Forever diagnostic. SHA-256 `b7386835361a3c674a54c2fc98febf7e2196968acd96ba5b8f3c7024cc9847a9`.

### Background resize boundary evidence

The optional independent probe accepts `resize boundaries nomemory` to record the frame peak around each of the first two native display events. Each peak covers 0.25 seconds before and 0.75 seconds after the event. Configuration and coverage are carried with each saved result. The analyzer validates those details and treats an incomplete window as missing peak evidence. Boundary timing locates a long frame relative to the event, and callback attribution still requires a callback witness.

For a matched three-addon-state comparison, the analyzer's `--window-check background-resize` requires the original area, one smaller or larger held area, and exact restoration inside the host/game join. The complete bracket must remain in the same game process, with another known window in the foreground and consistent native event counts across states. The independent continuous foreground and Win32 outer-geometry witnesses still apply. The mode reports Windows process CPU and memory. `nomemory` omits in-game per-addon Lua memory sampling for the frame-timing pass.

The analyzer passed 65 checks and read back 27 legacy action runs unchanged. Nine saved Settings captures replayed against the strict background mode, and the previous v6 fixed and resize evidence retained the same host counters and 23 guaranteed-interior samples per arm. Neither v6 arm contained the new boundary fields. Twelve boundary scenarios and the maintained standalone fixture passed directly against the installed Forever probe on each Lua engine. The file moved from `6e0f8aa07e4e5a5212cf338ba040ee5dd3128e832de43e85aa70fe6289d5f7c0` to `c483bc5e87f997a304720dfe0ae2834f53941caf8fffda7de96cf7abfba18428`.

The earlier native setup stopped at the exact background-window guard before the second setup packet. It produced no current resize capture and made no addon role changes. The next guarded reload showed the loading screen and returned to the same indoor scene. All five original addon enablement files matched their saved hashes when the readbacks were sealed.


### Forever graphics intervals at resize and restoration

The addon-state setup sent diagnostic definitions and obtained an in-game readiness line. Its screenshot showed an open innkeeper dialog and a changed player position, so it stopped before arming or changing roles. The cause of the dialog opening was unverified. A scratch revision requires fresh full-window review before targeted chat and checks modal visibility in the client before arming or reloading. Ten offline rejection tests and 28 per-engine modal states passed. The dialog was later closed when sampled without input.

The follow-up graphic pair sent no keys, clicks or slash commands. Both 13-second captures targeted the same Forever 1.60.1.71309 process, exact background window and swap chain. The player and camera position matched visually at all four endpoints. Another player appeared in the final resize screenshot. All five addon enablement files matched their original bytes, and the diagnostic save timestamp remained steady across both captures.

The fixed window stayed at 1890 × 993. The resize arm held 1872 × 984 between the size transitions and restored the exact original outer and client rectangles. The continuous foreground observer recorded zero transitions in both samples. Its largest checkpoint gaps were 115.675 ms fixed and 124.573 ms resize. Each capture contributed 14 host samples, with 1,572 fixed and 1,104 resize present intervals inside the host brackets. The host, frame events and window controller used the same Windows QPC clock. [PresentMon 2.6.1 release](https://github.com/GameTechDev/PresentMon/releases/expanded_assets/v2.6.1) · [Capture and metric definitions](https://github.com/GameTechDev/PresentMon/blob/v2.6.1/README-ConsoleApplication.md)

| Whole-client metric | Fixed | Resize |
| --- | ---: | ---: |
| Present interval median, ms | 6.462 | 7.797 |
| Present interval p95, ms | 24.298 | 27.496 |
| Present interval p99, ms | 27.278 | 41.785 |
| Maximum present interval, ms | 54.507 | 439.347 |
| GPU busy p95, ms | 3.934 | 4.227 |
| Mean whole-process logical cores | 2.049 | 1.837 |
| Working set at end, bytes | 2,676,379,648 | 2,709,622,784 |
| Private memory at end, bytes | 8,081,915,904 | 8,101,588,992 |

| Resize edge | Longest present interval, ms | Present API time, ms | GPU busy, ms | GPU wait, ms |
| --- | ---: | ---: | ---: | ---: |
| Shrink | 439.347 | 0.249 | 5.054 | 432.497 |
| Restore | 417.657 | 0.248 | 5.024 | 411.490 |

The 439.347 ms interval began 21.417–62.298 ms after the independently bracketed shrink. The 417.657 ms interval began 20.822–44.462 ms after the independently bracketed restore. Both present intervals fell wholly inside the foreground and process windows. These results identify a long gap between presents at each resize edge. Native Lua callbacks, game engine work and system scheduling still need independent attribution. The captures use process counters and contain no new addon-level CPU or Lua memory readings. The three-state resize remains pending.

The raw captures, screenshots, exact observation code and independent replay are in `performance-2026-12-07-forever-graphics-resize/fixed-and-resize.zip`. SHA-256 `108e4f5f034e32e4a83079b4dbe261df4ff3c3825664166d3eb1c328407b3bf7`. The joint comparison SHA-256 is `500880f151fd0b3a2c18c894dbb81c3b8d03827bb9a23aac2ced0a54c37ebd6f`. The same archive includes the staged native profession observer. The profession observer checks a warmed, populated native profession visit across all three addon states. Workbench child and queue observations keep their additional presence and population checks. Native profession capture remains pending.


### Minimap resize anchor readback trial

The Minimap zone label synchronously refits on both display and scale events. The scratch trial read the two existing anchors before deciding whether to reset them. Font measurements, text and color writes, hover reset and geometry repair stayed in their existing callbacks. The 64 matched states include drift, opaque or throwing readbacks, missing bars, different text scales and embedded widths.

Steady notifications traded three writes for three getters and 14 secret-value checks. Cold replay increased the combined anchor call count from 4,800 to 5,600. The 192 below-normal desktop samples recorded slower normal-collection medians in 15 of 16 profiles and a tie in one. In the warmed long-label Forever replay, median elapsed time rose from 20 to 23 ms on Lua 5.1 and from 16 to 18 ms on Lua 5.4. Temporary allocation matched in all profiles. Replayed widget work provides no native setter timing or callback attribution. The trial remains in scratch.

The checked five installed Minimap sources retain their original identities. The source pair, tests and raw timings are in `performance-2026-12-07-forever-graphics-resize/minimap-anchor-trial.zip`. SHA-256 `0515adcc83014ed75dcfde63a8623b4118551b1dd27d8d5de5da01e410bd999a`.


### Installed native profession observer

The independent diagnostic uses `professionframes` to watch one warmed, local profession visit. The probe pins the closed owner at arm time, watches effective visibility and frame anchors, and rejects changed identity or inaccessible values. Retail and Forever use the native crafting page and its recipe list. The legacy routes identify the native TradeSkill or Craft frame and require its alternate to remain closed. The analyzer requires exactly one visit with positive open dwell and closed time on both sides. A separate evidence check matches the proposed learned recipe population and screenshot to the open interval and the exact background client. A visible Workbench child and a populated queue still need their own observations. [Forever native owner source](https://raw.githubusercontent.com/Gethe/wow-ui-source/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_Professions/Camelot/Blizzard_ProfessionsFrame.xml)

The source and exact Forever installation moved from `c483bc5e87f997a304720dfe0ae2834f53941caf8fffda7de96cf7abfba18428` to `044f8ee035f2c06d67598b6b729182752189463a6d050da3afaa57973b6b82e3`. Both Lua engines passed 27 visibility scenarios and 15 rejection controls, the 12 resize boundary cases and the existing standalone fixture. The analyzer suite passed 68 tests, the population supplement passed three tests, and 27 historical action records and the exact v6 resize pair reproduced their prior metrics.

The same live Forever process was sampled in the background. Its diagnostic save timestamp advanced after the new source was installed. An on-disk character save from that reload matched one cached profession bucket containing one recipe. This observation establishes the cached workload only. No profession capture was armed and no inputs were sent. The native probe help, actual learned list, three-state timings and populated Workbench cases remain pending.

The exact sources, original diagnostic save, both verified histories and metadata for 62 settings paths are recorded with `performance-2026-12-07-profession-observer/before-and-stage.zip`. SHA-256 `703eae54a75d89f382c416c3bdbdb9bc085444f166c3ae872d65fa4a2e55f37b`. Installed test receipts, background snapshots and the prior replay are in `performance-2026-12-07-profession-observer/installed-observer.zip`. SHA-256 `30c365305bcd06289b1a16371a72cb03718924b8431691a4c8180e7c2422abf1`. All five original addon enablement files matched when sealed.

The scratch resize startup plan passed both Lua engines for all three addon states and nine excluded conditions. It removes start and end chat commands within a measurement. A visual reference check rejected known interaction panels and also rejected an independently reviewed clear frame. It can veto a scene. Positive scene review and separately verified native startup and restoration remain required before using the plan.

### Workbench row layout readback trial

A scratch alternative compared each progress and caption anchor with its intended placement before issuing the original write. External point and width drift, synchronous nested refresh, failing setters, compact/wide transitions and reused rows all matched the original visible traces on both Lua engines. Twenty dense replays replaced 1,440 layout writes with readback calls.

Normal desktop time varied across 192 timed samples. In the 65-action Forever dense case, median elapsed time rose from 18.5 to 35.5 ms on Lua 5.1 and from 12.5 to 15 ms on Lua 5.4. The paired median increases were 16 ms and 1.5 ms. The mock widget collections saved 7,200 and 6,432 temporary bytes per pass with GC paused. Native widget work still needs timing. The measured candidate stays in scratch. The raw timing, exact source and traces are in `performance-2026-12-07-profession-observer/workbench-row-layout-trial.zip`. SHA-256 `015ed9774bec5c869b191749cebaa970fe9599fd483df9891b26e2a432c15f08`.


### Binding browser and inactive engraving

The spell catalogue now skips the engraving slot scan only when the exact stock resolver cannot produce a mapping. The predicate checks the exact owner and its physically stored resolver. A missing physical namespace also needs an ordinary global table with no lookup metatable. Active runes, dynamic lookups, replacement resolver modules and public overrides still exercise their established path. Exact spell-slot matches, ordering, placement and search results matched in all paired controls.

The 144-spell catalogue with 42 distinct slotted spells avoided 5,965 calls per refresh. With 240 spells and 60 distinct slotted spells, the replay avoided 14,281 calls. Retained and paused heap measurements matched.

| Desktop scenario with normal collection | Lua 5.1 median elapsed, ms | Lua 5.4 median elapsed, ms |
| --- | ---: | ---: |
| Retail 24 populated search callbacks | 79.5 to 62.5 | 63 to 53 |
| Forever 24 populated search callbacks | 95.5 to 82 | 84.5 to 69.5 |
| Retail 18 dense search callbacks | 94 to 68 | 71 to 48.5 |
| Forever 18 dense search callbacks | 109.5 to 85.5 | 90.5 to 68 |

The batch ran 240 below-normal desktop samples. Empty, one-slot and active Era/SoD controls had overlapping times. The exact declaration snapshot has the engraving namespace in Mists, Era and Anniversary, and the Retail and Forever declarations omit it. The optimization depends on actual namespace availability at runtime. Native action, addon memory and frame impact remain pending.

Retail, Mists, Era and Anniversary `SpellLibrary.lua` moved from `57ffea8a70ff8fb0e24023d838f59523b3a369ec2c3b04bbf8457a436573e4e5` to `fb3fb2596720f153338ca9d637800c41c71d9f358f598a8b964de39f1921b735`. The Forever variant moved from `edb6be83af89755e00a9bb01a9a832297cd319d7351a8111f19e278357f3a68a` to `7165fab989bdc1ab1e57e784446de16e9f4fd9638e3ffb1e32da22a5b338c348`. All five `Engraving.lua` copies moved from `e27fae33a93fe544758b3a1ce967256fe1daba7bbcb846fafaee243cf703b6b3` to `b88749f10ecb8e69c809f6ad1ef7a49bb62f6aeedce4165ad6d3084447c19ea1`. The actual installed verification checked 45 source identities, including the ten changed files, and passed 62 paired controls plus ten maintained suite runs across both engines. Both Git histories and metadata for 62 available settings files were checked before replacement.

The external `performance-2026-12-07-binding-engraving-availability/before-and-replays.zip` contains exact prior and new source, the five source declaration receipts and raw timing. SHA-256 `a6bf9706d3b5a3888c1f2993191683cacf42e93298c27b9dd025ae0e13e3c894`. Installed checks and flag readback are in `performance-2026-12-07-binding-engraving-availability/installed-readbacks.zip`. SHA-256 `055b77062584877492d394e001de9375100c9eb26ae26be0b09790cc607a3205`.

## Personal professions salvage cost capture

The cost receipt adds one scoped carried snapshot at a qualified single-cast submission and one at its existing receipt settlement. Native CPU, allocation, and event timing remain pending.

## Stockpile protection at the disenchant click

The bag overlay checks policy on a disenchant hover and on the hardware click. Only enabled policies that permit disenchanting and have a positive reserve request a live carried count. Frame updates retain their existing cadence. Native input, count timing and performance remain pending.

## Stockpile bank restock checks

The ordinary bank move planner resolves one policy limit per item in a need. Only protected moves request a fresh source count at dispatch and wait for independent whole-stack acknowledgement. The simulated unmanaged path keeps issuing whole stacks in a single burst. Native timing, allocations and latency remain pending.

## Accepted exact bank offer checks

The existing quote caps protected personal-bank offers. The mover takes a fresh eligible count for a protected dispatch and waits for acknowledgement. The companion rechecks policy once per pending member of the approved group. Native timing and allocation measurements remain pending.

## Storage rule metadata in Account Inventory

Seven paired Lua 5.4 desktop samples used 12,001 observations and the same mocked native class IDs. Median cold snapshot time moved from 41 ms to 44 ms. Median item search moved from 49 ms to 50 ms. A warm fixture with 2,988 items associated with two professions took 35 ms to build the snapshot and 23 ms to search in its recorded run. That pass read the profession index once. Native effects remain unmeasured.

## 11 December Forever restricted proc display resources

Each restricted button glow now constructs one texture and one animation group.
The previous template constructed three textures and two groups, including the
unused proc intro and alternate artwork. Aura-driven playback and the shared
ordinary display sampler retain their prior cadence. Direct texture binding
removes the Lua child-key lookup during native registration. Native frame time and
resource usage were not measured. [Client evidence](CLIENT_VALIDATION.md#11-december-2026---forever-sao-secure-proc-animation)
