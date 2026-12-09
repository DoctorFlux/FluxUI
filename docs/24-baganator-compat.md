# Baganator integration: categories, protection, bank state, and wrappers

<!-- LHO-BANK-VIEW-FALLBACK-NAMES-20261120 -->
20 November. The two FluxUI fixed-name bank view fallbacks now precompute names at load. Each pass still resolves the current registered frames and checks their visibility. New and late-created frames, custom skin names and the prior traversal order remain covered. [Visibility evidence](validation/baganator-bank-view-index-2026-11-19.json#fallbackFrameNames). [Open-bank evidence](validation/bank-tier-live-counts-2026-11-19.json#nativeOpenCharacterBankStackParity).

<!-- LHO-BAGANATOR-ITEM-REGISTRATION-INDEX-20261119 -->
19 November. FluxUI indexes item-button registrations within Baganator’s skin registry. The traversal still visits known visible layouts first, reads widget visibility on each traversal and deduplicates callbacks in registration order. The index applies to the registered fallback and does not cache slot identity or visibility. [Evidence](validation/baganator-item-registration-index-2026-11-19.json).

<!-- LHO-BAGANATOR-BANK-VIEW-INDEX-20261119 -->
19 November. The bank integration indexes the public skin registration array, which Baganator appends to when it creates frames. Visibility is still read from the frame. The native comparison found two bank frames among 5,696 registry entries. Frame order and all nine Restock rows matched, with a median of 2.82 ms versus 13.57 ms per rebuild. [Evidence](validation/baganator-bank-view-index-2026-11-19.json).

`FluxBaganatorCompat` connects Flux junk, Respec equipment, consumable presets and bank restock to Baganator. It also changes Baganator configuration and wraps selected cursor APIs while leaving native item identity APIs intact. Its ownership extends beyond drawing a coin on a bag slot. Inventory data delegation to Syndicator is a separate integration and does not depend on the Baganator view layer being present.

## Startup and dependencies

[`Loader.lua`](../BaganatorCompat/Loader.lua), `Compat.Init`, waits for `Baganator.API` through the deferred `BaganatorIntegration` module. Required late-addon events run integration after the provider finishes its saved-profile handlers. Bank-restock setup retains its independent dependency handling. The initialized marker is published only after successful setup; guard flags keep individual installations idempotent. Baganator no longer delays the essential HUD through TOC ordering.

The compatibility files are TOC-loaded even when Baganator is absent; most meaningful work returns until its API/dependencies exist. Missing optional APIs suppress individual registrations instead of making Baganator a required dependency. Available Baganator API/mixin/config shapes still define what the bridge can do; this is not a version-independent public compatibility guarantee.

[`FluxBaganator_ItemViews.lua`](../BaganatorCompat/FluxBaganator_ItemViews.lua) tracks visible backpack/bank views, skin-registered item buttons and pooled items. `ResolveBaganatorItemButtonSlot` resolves live bag/slot identity rather than relying on a button's display label. New pooled frames receive installation hooks; visible-only traversal keeps refresh work tied to actual surfaces.

## Features and ownership

| Bridge | Implemented behavior |
|---|---|
| [`FluxBaganator_Junk.lua`](../BaganatorCompat/FluxBaganator_Junk.lua) | Registers the `FluxUI` / `fluxui` junk plugin. It asks Flux's slot protection and display classifier, then lets Baganator provide junk/category presentation. Rule/item-data changes request coalesced widget/search refreshes. Ordinary bag moves already refresh through the bag ecosystem. |
| [`FluxBaganator_GearSets.lua`](../BaganatorCompat/FluxBaganator_GearSets.lua) | Publishes Respec profiles and named equipment presets through Baganator's item-set source. Builds identity-aware live gear mappings and icons, using the current inventory facade rather than the unloaded old FluxInv scanner. Double buffering avoids refreshing unchanged maps. Changed gear membership, the Equipment Set section and consumable preset categories use one public widget/search refresh when supported. |
| [`FluxBaganator_EquipmentSetSection.lua`](../BaganatorCompat/FluxBaganator_EquipmentSetSection.lua) | Ensures a separate **Equipment Set** section in Baganator's active configuration containing `default_auto_equipment_sets`, apart from ordinary Weapons/Armor equipment categories. |
| [`FluxBaganator_CategoryIcons.lua`](../BaganatorCompat/FluxBaganator_CategoryIcons.lua) | Applies saved/live profile or preset icons to managed category labels. Creates the texture when a label first resolves an icon. |
| [`FluxBaganator_ConsumablesCategories.lua`](../BaganatorCompat/FluxBaganator_ConsumablesCategories.lua) | Maintains **Consumable Presets**, one category per NC preset including Default. Explicit added-item categories have higher priority than Baganator's ordinary food/potion/consumable categories. |
| [`FluxBaganator_Protection.lua`](../BaganatorCompat/FluxBaganator_Protection.lua) | Installs per-button Respec click guards, batches protection refreshes, and guards the cursor-sale path. |
| [`FluxBaganator_CategoryVendorBlock.lua`](../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua) | Filters protected items from wrapped merchant actions/transfers and blocks bulk transfer/right-click actions for Flux-managed set categories. |
| [`FluxBaganator_GearSetContext.lua`](../BaganatorCompat/FluxBaganator_GearSetContext.lua) | Treats protected vendor gear as a context mismatch so it fades like an unsellable item when Baganator context fading is enabled. |
| [`FluxBaganator_GearSetShield.lua`](../BaganatorCompat/FluxBaganator_GearSetShield.lua) | Registers the Flux gear-set corner widget and replaces competing built-in equipment-set corner/border decoration with the Flux shield configuration. |
| [`FluxBaganator_BankRestock.lua`](../BaganatorCompat/FluxBaganator_BankRestock.lua) | Tracks bank views/live-state signals, attaches the Flux restock button, and connects bank visibility/lifecycle to shared inventory state. |
| [`FluxBaganator_Gold.lua`](../BaganatorCompat/FluxBaganator_Gold.lua) | Applies the shared gold ledger to character rows in the normal and Shift account hovers. |

### Gold tooltip

Baganator 870 creates its money hover in `ItemViewCommon/CurrencyBar.lua` and uses `ItemViewCommon/MoneyDisplay.lua` to draw realm/faction character rows from Syndicator 293. FluxUI hooks the existing button through skin-registered backpack and bank views, keeps its normal anchors and Shift interaction, and adds pending gold by canonical Syndicator identity. An ambiguous label keeps its recorded wallet value. The Shift account hover adds compact pending character rows and updates the verified grouped amounts. Baganator 871 uses the same money renderer. It leaves Blizzard bags available if Syndicator is disabled, so FluxUI attaches to the Blizzard gold widget in that case. [Validation](CLIENT_VALIDATION.md#pending-auction-gold-and-optional-bag-addons)

Consumable category ownership is deterministic when a listed item belongs to multiple presets: the active preset wins; otherwise the first alphabetically traversed owner is retained. Source keys use the `flux_nc_cons_` prefix and a sanitized preset-name key. The bridge reconciles its managed sources/order entries instead of treating every Baganator category as Flux-owned.

Gear categories represent the retained saved snapshots and allocated live items; an unchecked apply-mask slot may still belong to saved equipment and remain protected. Category naming, membership, shield visibility, sale permission, and actual withdrawal access are separate decisions. The category blocks do not require the user to stop equipping or inspecting their saved gear.

## Configuration and global API effects

The bridge reads the active profile inside `BAGANATOR_CONFIG.Profiles` when available, otherwise the older flat configuration. Section/category order and contents, the Equipment Set section, managed consumable categories and corner arrays therefore persist through **Baganator's** own settings store. There is no separate Flux Baganator options tab or standalone compatibility SavedVariable.

`ConfigureBaganatorGearSetCorners` removes `equipment_set` and `equipment_set_icon` from configured corner arrays, inserts the Flux shield at bottom-left, and sets `icon_equipment_set_border = false`. It triggers `PluginsUpdated` and a layout/widget refresh. This is a deliberate configuration change, not simply an extra transient texture.

Native `C_Item.GetItemGUID` and `C_Item.DoesItemExist` are no longer replaced. Gear-map building selects matching equipment snapshots locally before querying identity, skips unrelated slots and preserves native semantics for every item class and other addon consumer. The regression fixture verifies both fewer identity calls and retained GUID-to-set mappings.

`InstallSellCursorBlock` wraps global `SellCursorItem`. If cursor metadata identifies a Respec-protected bag slot in merchant/disenchant context, it clears the cursor, reports the block and declines the original call. Otherwise it delegates. Category/vendor integration also wraps view `RunAction`, `Transfer`, `TransferCategory`, and available category-button mixin interaction methods, retaining originals for unhandled paths. Existing hook flags avoid stacking the same wrappers repeatedly.

## Refresh and protection data flow

Respec profile/preset changes rebuild set information; inventory changes refresh live allocations. `GEAR_SET_LOCK_CHANGED`, bag-show, merchant-open/close and relevant skin/widget callbacks request protection refreshes. `WithContextSnapshot` shares merchant/disenchant state with click guards and the shield painter while walking visible buttons. Standalone shield reads check the current context, and each shield still checks its slot. Generation/cache keys skip unchanged button work.

The bridge deliberately avoids attaching an expensive full protection refresh to every `SetItemDetails` or view-complete callback. Corner-plugin and targeted invalidations handle pooled slot changes. Junk list/visual listeners debounce refreshes, and `RequestBaganatorRefresh(includeLayout)` copies its base reason list before adding layout, so a one-time layout request does not permanently alter every later widget update.

An icon/shield is presentation; the final live action still checks bag/slot protection and context. Unknown/missing item identities and recycled buttons require refreshing through those generation/skin paths. Source inspection does not prove that every third-party view or future Baganator mixin is intercepted.

## Bank integration

`ForEachBaganatorBankView` visits discovered native/skin-specific bank views; `GetActiveBaganatorBankView` prefers the bank restock button's resolver. `SyncBaganatorBankLive` considers shown view state, live tabs, transfer controls and shared fallback detection, then calls `Inv.SetBaganatorBankLive`. `BankViewChanged`, `BankShow`, `BankHide`, `SetButtonsShown`, native banker events and skin callbacks can trigger attachment/state refreshes.

Shared inventory exposes open/readable, live-bank and withdrawal checks separately. The compatibility layer uses UI/latch heuristics to bridge versions where live markers arrive late. A bank count in the account ledger does not establish server access; actual pickup/split verification remains in the [bank engine](20-vendor-restock-junk.md). The bridge's visibility heuristics should be read as source behavior rather than a proof that every cached/alternate-character bank view is classified correctly in game.

## Related references and limits

[Inventory](21-inventory-foundation.md) owns facts and Syndicator delegation; [Vendor/Junk](20-vendor-restock-junk.md) owns targets, verdicts, sale sessions and movement; [Respec](23-respec.md) owns identities and protection; [Extra Buttons](12-extra-button-system.md) owns consumable presets. The [integration matrix](29-integrations.md), [saved variables](32-saved-variables.md) and [source coverage](30-source-coverage.md) describe the surrounding ownership.

Integration is automatic when dependencies become available. Its global wrappers, persistent Baganator configuration edits, pooled-button assumptions and bank heuristics need live checks with the actual installed Baganator/Syndicator versions. No compatibility repairs or settings changes were made by this documentation rewrite.
