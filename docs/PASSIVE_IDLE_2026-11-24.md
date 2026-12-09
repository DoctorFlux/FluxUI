# Fully idle performance audit, 24 November 2026

The reported 120 FPS with FluxUI and 190 FPS without it correspond to about
8.33 and 5.26 ms per frame. A matched comparison would need to account for
about 3.07 ms per frame. The current work removes verified recurring work.
Native measurements reproduce a similar gap. The contribution of the
individual source changes still requires a matched before-and-after run.

## Mail receipt bag-event lifetime

FluxUI registers the exact mail receipt owner for
`BAG_UPDATE_DELAYED` while a collection is pending. The listener is
in place before the native take call and is removed on success,
failure, mailbox closure, or timeout. The fallback keeps the
original registration on frames without `UnregisterEvent`.

On Lua 5.1 and Lua 5.4, the exact paired fixture delivered
400 inactive bag events after draft-only and completed
collection scenarios before the edit, and zero afterward.
The compatibility fallback still delivered 400. Synchronous
bag evidence during the take call, all five exit paths, an
unrelated mail failure, and stale callbacks preserved the
expected receipt behavior. All five installed copies match.
The launcher made zero calls during 200 simulated inbox
updates delivered after mailbox closure. Live mail handling,
combat taint and FPS for this edit remain pending.
[Exact source and replay results](validation/forever-idle-followup-2026-11-24.json#mailCollectionBagEventScope).

## Current Forever baseline preflight

The 12:23 UTC source manifest captured 981 FluxUI and 45
FluxLogistics runtime files with both original addon flags
enabled. The initial baseline reload stopped before text
entry when desktop input changed. A later verified background
Escape closed the blank test editor. The flags remained at
their original digest. This attempt collected no matched FPS
arms. The installed mail listener changed after that snapshot.
[Reload and cleanup receipts](validation/forever-idle-followup-2026-11-24.json#forever71091CurrentBaselinePreflight).

The next source snapshot includes the mail listener fix. The
12:28:16 UTC background jump and landing were confirmed.
The second input was held at its three-minute slot when
Forever came to the foreground. A later background capture
showed a Teleport to Stormwind cast in progress. The new
reload remained unsubmitted, and the original addon flags
stayed enabled.
[Jump and active-game evidence](validation/forever-idle-followup-2026-11-24.json#forever71091CurrentBaselinePreflight).

## Border observer secrecy checks

Border observer graph refresh checks direct parent and anchor objects
once. Named anchors still receive a separate check after global
resolution. All five installed copies of Core/BorderJunctions.lua
match the edited source.

The exact three-pass graph fixture made 30 secrecy calls before the
edit and 21 afterward. All 16 targeted cases and 86 maintained
observer checks per Lua engine preserved getter order, graph state,
and opaque and missing-anchor handling. The maintained border idle,
regional, paint, authored-layout and combat-transition checks also
passed on Lua 5.1 and 5.4. This change reduces work during observer
refresh. Native FPS, pixels and combat taint remain pending.
[Checkpoint and exact hashes](validation/forever-idle-followup-2026-11-24.json#borderObserverLinkPublicCheck).

## Forever reload and background observer

Forever displayed startup after a stock reload at 11:49:21 UTC.
The disk snapshot before that reload covered 981 FluxUI files and
223 FluxLogistics files. The next scan found 13 companion files that
differed, with writes spanning the reload. The original character
addon selection hash still matched. The comparison remains pending
on a common runtime identity and fixed camera across all three arms.

A two-second live observer run recorded 34 polls while the same
other window held focus, with a 63.67 ms longest interval and one
desktop input timestamp. The observer reads only the exact
Forever window state and samples input timestamps. A separate
pilot stopped at its first reading when Forever was foreground.
The observer pilot supplies background coverage and has no FPS
measurement. A later view showed an open Tailoring panel, so that
view was excluded from the idle comparison.

The later stock reload attempt entered a local draft, then
stopped before submitting when the physical input stamp changed.
A readback showed the editor closed and fresh startup messages.
The two addons' settings files were written at 12:02:15 UTC.
The process remained the same, and the before and after disk
scans matched the new source manifest and original addon selection.

Two eight-reading FPS probe drafts reached visual verification.
The input witness changed during the first transaction. The
second stopped at the existing Home-stage idle check. The
scoped cleanup closed both drafts, and neither probe submitted.
Later source scans also found modifications to the active
companion crafting and disenchant files. The current disabled
arm was held, and both original addon flags remain enabled.

With both addons loaded, the latest fixed Dun Morogh view
averaged **181.75 displayed FPS** from 12 readings over
18.26 seconds. The window observer logged 385 polls across
24 seconds with a 64.90 ms longest interval. It saw the same
foreground app and 103 distinct desktop input timestamps.
The three terrain correlations exceeded 0.9996. This sample
records background performance during desktop use. The
current disabled-arm average remains pending.

The background BugTabs check returned `true` for an empty
session error table at 12:21:21 UTC. It checked the live idle
session. Native protected-action and combat-taint checks remain
pending. The earlier Lua-check attempts left a blank editor and
an unsent draft, both of which closed before the successful check.

The recent material-return and draft-recovery code made zero
inbox reads, owner snapshots or timer registrations during a
desktop replay of 400 closed-mailbox callbacks and 400 direct
closed-mailbox checks. An explicit lookup in an open, empty
mailbox made one inbox-count read. Both Lua engines passed
against the recorded owner and companion ledger sources.
[Reload, observer and mail receipts](validation/forever-idle-followup-2026-11-24.json#forever71091ReloadAndFocusObserver).

## FluxLogistics disenchant player event delivery

The disenchant execution frame now asks the client to deliver
five spellcast events and the aura event for the player. Each
registration retains the broad event path when the native call
is absent, throws, or does not confirm successful registration.
The existing readable player checks and the manual cast start
route still apply.

Paired replay on Lua 5.1 and Lua 5.4 reduced delivery from 1,200
nonplayer callbacks to zero when all six registrations succeeded.
When one registration failed, only its 200 callbacks reached Lua.
All six player routes and the maintained manual, marked-item,
and mail scenarios passed with both source versions. All five
installed companion files match. A later concurrent companion
update retained the filter. Both Lua engines passed the same
replay on those latest bytes, using an in-memory reference that
reversed only the registration change. Native protected actions
and FPS with this source remain pending.
[Exact companion sources and test evidence](validation/forever-idle-followup-2026-11-24.json#fluxLogisticsDisenchantPlayerEvents).

## Current Forever stack identity

The installed stack now includes the FluxUI disenchant owner and
FluxLogistics 0.2.71-dev. The current Forever runtime source and
asset manifest first recorded 981 FluxUI files and 219
FluxLogistics files. This was a dated disk snapshot. A later
source scan captured the owner's updated bytes and 221
FluxLogistics files before the event-filter patch. The latest
manifest captured 981 FluxUI and 224 FluxLogistics runtime files,
including the verified event-filter source.

Forever showed native startup after the stock reload at
11:36:25 UTC. Several companion sources changed after that
reload, including both load lists. The comparison needs a
fresh common source bracket for the final loaded and disabled
measurements.

The native 2-second sampler printed eight loaded readings
with a raw mean of 169.38 FPS. The automatic endpoint capture
found the game outside its visible background state. The
later readback recovered the eight numbers and showed changed
terrain across the bracket. The whole-stack comparison excludes
this run.

The older native whole-stack background comparison averaged
175.67 FPS across its two loaded arms and 225.65 FPS with both
addons disabled. That run restored the original addon flags
byte for byte. It used an earlier stack. The current stack still
needs a clean loaded, disabled, and restored background bracket.
[Source manifest and prior timing scope](validation/forever-idle-followup-2026-11-24.json#forever71091CurrentFullStackIdentity).

The current Dun Morogh jump at 11:25:59 UTC was verified in
four images from the same background window. The second slot
was held when the HUD window check failed during the wait.
The retry was held before sending input when one terrain patch
fell below the scene threshold. Three prior Forever background
pairs are documented at intervals of 180.101, 180.162, and
180.026 seconds.
[Current jump and prior pair evidence](validation/forever-idle-followup-2026-11-24.json#forever71091DunMoroghJumpAfterStackUpdate).

The newer Dun Morogh view held both background jumps at
11:57:45 and 12:00:45 UTC, 180.034 seconds apart.
The same other window held focus at each delivery. Both shots
returned to zero measured landmark displacement after landing.
The worker finished after the second jump.
[Exact jump and landing receipts](validation/forever-idle-followup-2026-11-24.json#forever71091DunMoroghBackgroundJumpPair).

## Dun Morogh ordinary rectangle timing

Forever completed the masked, visible, visible, masked timing order
with 128 admitted ordinary border rectangles. The visible arms
averaged 5.348 ms per frame and the masked arms averaged 5.254 ms
per frame, a difference of 0.095 ms per frame in this order. Each
mean divides the total sampled time by the total frames for that
condition.

The client reported 256 verified restorations, zero changed
entries, and zero pending entries. The game was in the background
at both captures. Another Windows app held focus at each endpoint,
with different foreground windows at the two endpoints. Three
terrain patches matched from 0.9898 to 0.9987.

The visible, masked, masked, visible order also completed. Its
visible arms averaged 5.961 ms per frame and its masked arms
averaged 5.690 ms per frame, a difference of 0.271 ms. All 128
restorations were verified, with zero changed or pending entries.
Both orders admitted 128 rectangles and 63,202 square pixels. The
second scan had one more cell, twelve more registry entries, and
seven more inactive slots. Three terrain patches matched above
0.9918 between the orders. The two differences are reported
individually because the registered population changed. The
automatic endpoint screenshot rejected its tag. A later read-only
capture recovered the native timing report.

The clean reload for the full-stack comparison is still pending.
An earlier verified local reload draft closed before the worker
submitted it. The next attempt encountered a stale capture tag.
The worker now assigns fresh tags. Its latest preflight held on
an input change before opening chat. The character's addon
selection matched its original on-disk checksum.

The live straight-span census in the same view checked 550
active sources. It found zero eligible complete spans and zero
multipiece savings. The broader scan found 66 multipiece sources
and zero full-span candidates. Three camera landmarks matched
from 0.9924 to 0.9985 against the end of the timed order. The
earlier retries for the opposite order stopped on window or input
changes. The final timing resumed from closed chat.
[Raw arm data and native receipts](validation/forever-idle-followup-2026-11-24.json#forever71091DunMoroghRectangleTiming).

## Dun Morogh background sample and rectangle readiness

Forever displayed an average of 192.94 FPS across 16 readings
with Flux loaded in the current background view. The game stayed
behind the same foreground window during the 18-second sample.
Windows recorded five different input timestamps. Two fixed
landmarks matched above 0.9995. A creature crossed the third
sampled area. A disabled arm from this view remains pending.

The live rectangle probe responded in the same Forever session
with 128 admitted rectangles across 69 cells and 795 registry
entries. The current pools had 386 slots, of which 258 were
inactive. Admitted area was 63,202 square pixels. Readiness
reported zero denied, attempted, verified, changed, or pending
entries. The scoped host worker delivered the verified local
readiness command while Forever stayed in the background.
The first ABBA command reached the client. It reported
`preflight` with all 128 rectangles still admitted and zero alpha
write attempts. The Currency tooltip was visible before the
command, in the review capture, and after the abort. The timing
probe admits a hidden tooltip or the owned experience tooltip.
The Currency tooltip later disappeared on its own. The scoped
worker cleared the unsent dismissal draft and verified closed
chat in the background window. The reversed order held in the
desktop idle preflight before opening chat.
[Native capture and receipt identities](validation/forever-idle-followup-2026-11-24.json#forever71091DunMoroghBackgroundOpticalAndRectangleReady).

## Scheduler work for populated tiers

The installed scheduler skips empty layout, display, and eval
buckets. The structural pause check runs for structural work,
including each protected callback boundary. Requests that already
reserve a follow-up timer keep its position relative to other
callbacks.

In paired Lua 5.1 and 5.4 replays, 300 inventory-only flushes
skipped 900 empty bucket calls. Across 300 eval flushes the
bucket calls fell from 900 to 300 and the structural helper
calls fell from 3,300 to zero. Callback order, reentrant work,
combat pause and resume, observer output, and timer counts
matched. Nine maintained suites passed on each engine. All five
installed source copies match.

The Dun Morogh probe entered a local reload draft. A
conservative glyph check held the draft, which was visible on
review. The original input witness then expired. A later
read-only capture verified closed chat. The next preflight
captured a changed camera angle, so it held before opening chat.
The next verified draft attempted the stock reload while the
rectangle probe source was temporarily present. Windows timed
out during delivery. A later background capture showed startup
messages and closed chat. The primary worker restored the exact
production border bytes and the independent watcher confirmed
them. The next readiness check held before text entry. The
rectangle ready response and frame timing remain open.
[Source and capture receipts](validation/forever-idle-followup-2026-11-24.json#schedulerPopulatedTiers).

## Clean event dispatch and border alpha reads

The shared dispatcher compacts its listener list when a callback
marks the list dirty and the outer dispatch finishes. An exact
replay of 1,000 clean bag events reduced compaction helper calls
from 1,000 to zero. Nested dispatch, listener order, nil arguments,
error reporting, timing observers, and native registration matched
the checkpoint on Lua 5.1 and 5.4. Six maintained suites passed
on both engines.

The border unit paint and static opacity hooks reuse the public
number check for the incoming alpha. Each set of 100 settled
public paints used 100 fewer secrecy checks. Native opacity
setter traces, opaque forwarding, fallback painting, and private
write counters matched. Eleven maintained suites passed on both
engines. The separate fallback-opacity fixture reached the same
instrumented main-chunk local limit on the checkpoint and the
current source. These counts describe work when paint fires.

The installed files match across all five clients. The faster
background reload procedure recognized six reviewed chat images
and rejected both misaligned and unrelated drafts. Two native
attempts stayed in preflight because the desktop did not reach a
quiet background interval. Forever subsequently took the
foreground and was receiving input. Live testing of the installed
edits remains open.

The ordinary rectangle timing probe was rebased onto the installed
border code. Its original diagnostic payload passed 576 checks on
each Lua engine. A later background capture showed a different
view in Dun Morogh. A new same-view comparison starts from that
view while it remains stable. The first Dun Morogh camera check
caught a snow-sensitive landmark. A second capture passed the
revised landmark check. A desktop input change then stopped the
probe before chat opened.
[Exact source identities and test results](validation/forever-idle-followup-2026-11-24.json#cleanEventDispatchAndBorderAlpha).

## Nameplate fallback clock reads and background FPS

The installed countdown code reads the clock when a dispel-type or
debuff-ownership cache needs a rebuild or retry check. The existing
native aura providers, invalidation, retry interval, ownership
settings, and combat checks still apply.

In an exact paired replay of 20 observed fallback lanes with four
harmful auras each and 100 updates, clock reads fell from 8,000
to 20. Both versions rebuilt the provider list 20 times. Lua 5.1
and 5.4 matched the extended provider and hook traces. Five
maintained suites passed on both engines. The separate alpha-reader
fixture still has its documented BadgeHost source mismatch.
All five installed copies match. Active native aura and combat
checks remain pending.

Forever 1.60.1.71091 displayed an average of 198.25 FPS across
12 background readings in the current close Darnassus view.
Three stationary landmarks matched above 0.99997. Another app
kept focus while Windows recorded three distinct input timestamps.
This was a loaded-only observation. The same-view disabled arm,
the ordinary border draw timing, and native testing of this Lua
edit remain pending. A later quiet interval allowed the chat
editor to open. Desktop activity held the reload before text was
entered. A subsequent window capture confirmed closed chat.
[Exact source and FPS receipts](validation/forever-idle-followup-2026-11-24.json#nameplateFallbackClockReads).

## Absorb prediction and auction receipt guards

The modern over-absorb glow reads the health bar range and value
only when the public absorb amount is positive. Readable
positive values and opaque values follow their existing policy.
Across 1,000 modeled zero-absorb updates, 2,000 health reads
became zero. All 1,000 glow writes were retained. Both Lua engines
passed 390 paired cases and the supported prediction, identity,
and geometry fixtures. This reduces prediction work when the
modern paint runs.

Auction Restock previously passed a nil transaction to the receipt
owner on known unrelated blocked actions while no Restock quote
or transaction was active. The receipt owner could discard
observations of valid native purchases. The guard preserves the
incoming mail credit and skips the unnecessary abort call. In
20 paired scenarios per engine, native modern and legacy
receipts retained their amounts. A 200-event unrelated burst
reduced abort calls from 200 to zero. Matching auction names,
ambiguous event data, and active quotes use the existing path.

Fifteen maintained suites passed on Lua 5.1 and Lua 5.4. Both
installed source files have the same hashes across the five
clients. Native combat, purchases, and FPS remain unmeasured
for this edit.

Forever became quiet briefly and the reload probe opened a local
editor. The first empty editor was closed under a new input
witness. The second packet inserted the local reload text and
held before submit when desktop input changed. A later readback
confirmed closed chat, fresh production startup messages, and the
original addon selection. The temporary rectangle diagnostic
was never installed or run during this interval.
[Source and native receipts](validation/forever-idle-followup-2026-11-24.json#absorbPredictionAndAuctionReceiptGuards).

## Protected spell cost and aura readers

The spell-cost overlay passes the cost table and row directly to
reusable protected functions. It still reads the spell provider,
checks required auras, reads the same power type and fields, and
uses the same arithmetic fallback. The native numeric-coercion
bridge also reuses its protected arithmetic callback. Both Lua
engines matched 24 spell-cost traces and 68 coercion comparisons.
One hundred one-row spell cost queries avoid 200 temporary
closures in the replay.

The packed aura path reuses one protected own-aura lookup. Two
engine replays used the actual `UF.UpdateAuras` entry with empty
through 40-row inputs. With 40 harmful auras in 20 refreshes,
8,240 lookups used the same callback. The checkpoint allocated
a separate callback for each lookup. Lookup order, public and
opaque behavior, sizes and anchors matched. The native aura
container and empty cases made zero protected ownership lookups.

Thirteen maintained suites passed on Lua 5.4 and eleven on
Lua 5.1. The two remaining Lua 5.1 fixture failures reproduced
at the same assertions on the corresponding checkpoint sources.
The exact focused replays passed on both engines. The three files
match across all five installations.

The Info line-count experiment changed the observed span layout
with a replaced getter. The Nameplate child-scan timings varied
with client engine and lane size. Both were left in their current
production form. The minimized Forever window provided no visible
draw evidence for either. Native timing and combat checks remain
open for the installed changes.
[Exact source and replay identities](validation/forever-idle-followup-2026-11-24.json#protectedSpellCostAndAuraReaders).

The window became drawable in the background afterward. The
rectangle test remained outside AddOns. An external Windows file
fixture passed seven checks for shared read access, concurrent
write and replacement rejection, byte-exact restoration, and
preservation of an unexpected digest. WoW's real read access
through that lease still needs native verification.

The reopened background window also passed one target-only jump
and landing at 09:33:13 UTC. Focus stayed on the same other
window during dispatch. Other physical input occurred during the
interval. Forever came to the foreground before the scheduled
second dispatch, and the worker exited without sending it.
[Background dispatch receipt](validation/forever-idle-followup-2026-11-24.json#forever71091ReopenedBackgroundJump).

## Raid range alpha callbacks

`ApplyRangeAlpha` reuses its numeric and opaque-safe paint
functions instead of allocating two callbacks for each update. It
preserves the target snapshot and reads the current mirror list
after writing the target. This keeps mirror replacement from a
native callback, unsupported checks, and range data with opaque
values on their same paths.

Both Lua engines matched 24 exact behavior traces with the actual
checkpoint and installed files. Nine maintained suites passed on
each engine. At 40 visible cells on the existing four-per-second
fallback cadence, the model removes 320 temporary callbacks per
second. Across 40,000 paints with an existing mirror list, the
stopped-collector allocation dropped from 8,437.50 KiB to zero
on Lua 5.1 and 7,812.50 KiB to zero on Lua 5.4. This measures the
tested desktop setup. Live group FPS, appearance, and combat
taint remain open. All five installed files match.

Forever was confirmed idle and foreground at the first status
check. It became minimized before the test reload could open
chat. The ordinary rectangle diagnostic and both mirrored orders
were verified in the desktop replay. The native attempt sent no
game input and did not replace a file in AddOns.
[Detailed receipts](validation/forever-idle-followup-2026-11-24.json#raidRangeAlphaCallbacks).

## Forever 71091 foreground same-place FPS comparison

On 25 November the exact 1936 × 1048 Forever window was already
in the foreground and had no physical input. Stock Reload UI saved
the current settings, displayed the loading screen, and returned to
the Temple of the Moon. Its new BugTabs session returned an empty
error table in a local readback.

The same stock sampler recorded eight numeric frame-rate readings
at two-second intervals in each of three successive arms.

| Addon state | Mean FPS |
| --- | ---: |
| FluxUI and FluxLogistics loaded after the first reload | 223.13 |
| Both disabled through the per-character FluxUI flag | 266.62 |
| Original addon selection restored | 227.27 |
| Both loaded arms pooled | 225.20 |

The pooled loaded mean was 41.42 FPS lower, or 15.53% of the
disabled average. The reciprocals of the means differ by 0.690 ms.
The character, already-foreground focus, physical input stamp, and
fixed scenery held. Two terrain checks exceeded 0.9998 across the
arm starts and endpoints. Nearby actors varied and the disabled HUD
used the stock layout. Profiling settings were left as found.

The disabled file matched the original with only the FluxUI enable
line changed. FluxLogistics requires FluxUI through its TOC.
The final stock reload returned the original addon selection byte
for byte and restored the Flux HUD. The stock reload messages timed
out while the client was reloading. Native loading or startup
captures and settings writes verified all three reload outcomes.

The separate read-only foreground preflight averaged 219.42 FPS
over 12 rounded HUD readings. It used the prior running UI session.
The three-arm comparison above supplies the current source result.
Background reproduction, the contribution of individual HUD
elements, and live combat taint remain open.
[Raw readings and process receipts](validation/forever-idle-followup-2026-11-24.json#forever71091ForegroundLoadedDisabledRestored).

The target-only Space test also completed two visibly verified jumps
and landings 180.0068954 seconds apart in that already-foreground
window. It never activated the game or changed the Windows physical
input stamp. An earlier attempt stopped before its second jump
because a closed-chat pixel differed by more than its original
threshold. The recheck used the actual editor border and the
closed surface. Checked examples of open editors had neutral rails
185–399 pixels long. Both reviewed closed captures had no such
rail. The final two-attempt worker exited after its second jump.
[Jump receipts](validation/forever-idle-followup-2026-11-24.json#forever71091ForegroundJumpCadence).

The final local readback at 09:13:34 UTC showed an empty restored
BugTabs session error table and script profiling set to zero.
Settings were only read in that check.

## Border refresh and HUD allocation reductions

The border observer passes its link table to the existing helper slot
instead of building a closure for every refreshed parent or anchor.
The indexed paint path also returns directly for an owner with no
registered pieces. Linked objects, graph revisions, opaque coordinates,
external color ownership, and native vertex-color calls retain their
existing behavior. Both Lua engines matched 14 direct refresh traces.
Eleven maintained border suites passed on each engine. The Lua 5.1
test harness supplied the observer fixture's newer pairs metamethod.
Without that harness shim the same assertion fails on the checkpoint.

Each ordinary display context diff avoids two parsed-fingerprint
tables. The engine still reads both sets of fields and publishes the
existing notification record. Each Lua engine matched 14,400 exact
fields, including malformed inputs and forced refresh flags. Four
maintained display and bar suites passed on each engine.

Info builds its value table only when a stat sum must retain opaque
components for display. The exact replay matched 120 cases on each
engine, including native getter order and opaque formatting. Ten
thousand modeled attack-power and spell-power refresh pairs kept
80,000 native payload reads in each arm. The median elapsed times
were 83 to 82 ms on Lua 5.1 and 72 to 71 ms on Lua 5.4. The
maintained 645-check stat suite passed on both engines.

All four installed Lua files match across the five clients. Prior
Forever idle tracing recorded zero border solves in that sample.
These allocation reductions establish refresh work savings. Native
steady FPS and the static compositing contribution remain open.

The external ordinary rectangle diagnostic now uses the updated
border observer baseline. Its exact slash graft and restore paths
passed all 576 checks on both Lua engines. Forever was foreground
on each host eligibility check in this continuation. No game input
was sent, and the diagnostic was never loaded.
[Structured source and probe receipts](validation/forever-idle-followup-2026-11-24.json#borderAndHudAllocationReductions).

## Forever 71091 live error check and reload probe

At 08:32:21 UTC the existing Darnassus session reported an empty
BugTabs session error table. The exact Forever window stayed in the
background through capture and submission. An earlier attempt got
as far as opening an empty edit box before physical input resumed.
The probe closed its own empty box at 08:31:26 UTC during a new
verified idle interval and confirmed the closed chat state.

A later local diagnostic called ReloadUI from a timer. The 08:34:01
UTC capture shows the interface action failure immediately after
the command and the preceding chat output still present. This
attempt supplies no evidence of a reload. The warning identifies
neither a protected call site in FluxUI nor its source addon. The
empty BugTabs check precedes that diagnostic. Forever's stock reload
uses Blizzard's direct chat handler. The current-source paired FPS
and combat-workflow taint checks remain pending.
[Pinned Forever reload handler](https://github.com/Gethe/wow-ui-source/blob/c01a87b549bbc19e0f284c1616d18654c91297de/Interface/AddOns/Blizzard_ChatFrameBase/Shared/SlashCommands.lua#L1337-L1339).
[Structured native receipts](validation/forever-idle-followup-2026-11-24.json#forever71091LiveBugTabsAndReloadProbe).

## Retail deferred cast argument copy

The deferred player and vehicle cast callback now copies the event
arguments into one table constructor. The callback carries the
original explicit count through unpack, preserving leading,
interior, and trailing nil arguments. Queue ordering, detached
frames, zero-argument events, and synchronous delivery follow the
same path. This change concerns active Retail casts.

The exact checkpoint and installed source passed 4,200 comparisons
each on Lua 5.1 and 5.4. One hundred four-argument packets reduced
select calls from 500 to 100, and five-argument packets from 600 to
100. Nine maintained cast and unit suites passed on each engine.
The installed file matches across all five clients. Native Retail
cast, combat taint, and FPS checks remain pending.
[Cast callback](../UnitFrames/FluxCastBar.lua#L3267) and
[replay evidence](validation/forever-idle-followup-2026-11-24.json#retailDeferredCastArgumentCopy).

The separate fallback unit aura replay exercised the world-entry
sequence with three unreadable slot queries. The existing fourth
query repainted when the reader became available. Extending the
empty-diff skip to that path suppressed the recovery repaint.
The current client gate remains in place.

## Forever native follow-up

The accepted background pair in the Feathermoon Stronghold inn averaged
**137.34 FPS with FluxUI and FluxLogistics loaded** and **225.87 FPS with
the stack disabled**. Each leg recorded 20 native FPS readings and 192
continuous background focus observations. Position, facing, zoom, zero
speed, absence of target and pet, the other 24 loaded addons, and the
recorded frame limits matched. The reciprocal of the measured mean FPS
implies about **2.85 ms** of additional frame time. This comparison
establishes a stack-level difference in this scene.

The original 2/2 FluxUI enable values and both Flux addons were confirmed
after the final normal reload. Separate recent-average application
snapshots read 4.683 ms per tick off and 6.867 ms per tick on. The query
also reported 0.568 ms for FluxUI and 0 for FluxLogistics in the on state.
These point readings guide attribution and leave individual Lua and
render costs open.

Forever 1.60.1.71037 averaged 127.17 FPS with the Flux stack loaded and
195.45 FPS with it disabled over two 20-sample windows. Player coordinates,
facing, zoom, movement, resting state and frame-limit settings matched.
The off window contained 70 foreground readings and two additional addons
were absent after its reload. The on window had one unknown foreground
reading. These results reproduce the size of the reported gap in an
exploratory comparison. They do not isolate FluxUI's frame-time cost.

The restored client confirmed FluxUI and FluxLogistics loaded at the
original enable values of 2/2. It averaged 128.87 FPS across 20 samples and
192 continuous background observations at a different camera zoom. Its
other loaded-addon fingerprint matched the off session. A second off
attempt was stopped during foreground input and party activity. The
untouched toggle text was cleared from chat.

Two external frame captures lost ETW events and produced no accepted frame
CSV. The fallback used native `GetFramerate()` with one finite timer per
condition. Individual application metric observations were 5.3 ms off
and 7.1 ms restored. These points are distinct from the FPS windows and
were taken with different zoom. Retain the original profiler settings.
[Native samples, focus checks and restoration](validation/forever-idle-followup-2026-11-24.json).

The temporary Map control averaged 141.15 FPS while hidden. Its normal
show path restored the pane and `showBattlefieldMinimap=1`. The small
difference from the 137.34 FPS loaded window leaves most of the stack
gap open.

The temporary 2D portrait controls averaged 154.44 and 148.77 FPS. The
normal 3D portrait was visible in the matched 137.34 FPS loaded sample
and again in the intervening 138.48 FPS control. All four windows had 20
native readings and 192 continuous background focus observations. This
isolates a repeatable cost associated with the animated portrait setting
in this scene. The client uses a single visible player model and FluxUI
does not update it continuously in Lua. The original portrait setting
was restored after each control.

A companion-only control left FluxUI loaded and averaged 143.02 FPS
with FluxLogistics disabled. Position, camera, frame limits, the other
24 addons and background mode matched. Both addons averaged 139.92 FPS
after FluxLogistics was restored and reloaded at its original 2/2
enable values. This leaves most of the measured gap present with
FluxUI alone. One companion-off run leaves a small effect unresolved.

Temporarily restoring the stock player frame averaged 152.71 FPS,
within the range covered by the two 2D Flux portrait trial means.
The test exposed one Lua error when FluxUI forced the stock pet frame
to show without a pet. That called Blizzard's health code on a secret
maximum-health value. FluxUI now lets the stock frame's normal update
decide visibility. The same petless switch and restoration recorded zero
Lua errors after loading the fix on Forever. The original Flux player
frame and 3D portrait are visible again. Present-pet, vehicle, combat and
runtime checks on the other clients remain open. The final idle snapshot
reported zero visible nameplates and an unarmed Flux scheduler. These
point checks do not cover every live callback or rendering cost.
[Forever stock pet visibility](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_UnitFrame/Mainline/PetFrame.lua#L174-L177).

The [watched unit-frame poll](../UnitFrames/FluxUnitFrames_Shared.lua)
now skips repeated opacity writes when the actual raw alpha equals the
requested public value. Drift and unreadable values still follow the
guarded repair path. Three matched desktop pairs reduced 1,500 settled
writes to zero across five models. The border observer replay also
preserved opacity crossings and combat recovery. All five installed
sources match. The FPS effect of this change remains unmeasured.

### HUD visibility and idle drivers

The later same-spot runs recorded 171.83 FPS with the normal Flux HUD
and 172.00 FPS with its root alpha temporarily set to zero. The stock
controls averaged 224.08 FPS normally and 225.52 FPS at zero alpha.
Those alpha results were within the observed variation. The census
reported 1,523 visible frames, 52 visible frame-update owners across
all addons and one visible Flux player model. The diagnostic root and
profiling preference were preserved.

The full visibility control also suspends work that runs only while
the UI is shown. The first Flux trial exposed four protected anchor
errors in Blizzard Quick Join. The stock trial restored with zero
errors. The secure Character opener inherited the durability row's
anchor chain through Quick Join. The durability row now anchors at the
same scaled position directly to the Flux column holder, preserving
Blizzard's ability to reanchor its alert and the existing secure click.
The repaired native rerun restored the HUD with zero Lua errors and
confirmed the existing Character opener and durability row stayed protected.
[Pinned AlertFrame anchor path](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrames.lua#L53-L72).

| Loaded state | Normal UI | Native UI hidden |
| --- | ---: | ---: |
| Both Flux addons loaded after the Quick Join fix | 169.14 FPS | 227.85 FPS |
| Both Flux addons disabled | 224.08 FPS | 248.20 FPS |

The one matched background block suggests roughly 1.09 ms per frame of
additional visibility-dependent work and 0.36 ms per frame of remaining
cost while the UI is hidden. These estimates use reciprocals of mean
FPS. The visibility-dependent figure includes callbacks and rendering.

Forever's closed Character watcher now uses native show and hide
notifications and a one-second recovery read. Three 60-second desktop
pairs reduced 7,200 closed-window frame callbacks to 60 timer
callbacks. The live candidate has no frame-update callback while
Character is closed. Normal notification work stays deferred one
frame, and combat exit and missed-notification recovery are covered.
The trinket menu also parks physical key polling while its shown
layout has no trinket shortcut. Modeled key reads fell from 14,400 to
zero in each layout without a shortcut. Equipped shortcuts and mouse and wheel
feedback passed across all five client models.
[HUD runs and controller replays](validation/forever-idle-followup-2026-11-24.json).

A separate 20-second CPU profile recorded 5,127 tooltip reads, 123
inferior-tier recomputes and 45 best-consumable recomputes at rest. The
function timings include child work. After restoring profiling to off,
the consumable generation advanced 20 times in eight seconds while
the bag generation stayed at five. Scheduled inferior-tier requests now
skip their second identical owned-tier sweep. Across three matched
desktop pairs the request still updates the same references, with 60
sweeps in place of 120 per pair. Unresolved metadata and its listener
feedback remain active in the native scene. After the latest reload,
three classifications were queued with zero native item loads pending.
The runtime and ladder references stayed equal across another 20
generation advances in eight seconds.
[Callback profile and restoration](validation/forever-idle-followup-2026-11-24.json).

### Consumable retry loop

The newest Forever replay identified three queued classifications with
complete metadata. Sagefish Delight already falls outside ordinary food
selection because it grants Well Fed. Limited Invulnerability Potion and
Lesser Invisibility Potion are utility potions. The latter was present
in cached bank data while the bank was closed. Classification now
settles complete parsed Well Fed food and the confirmed potion item
spells without retrying. Partial food data and absent or mismatched
spell information retain the existing recovery.

The native queue went from three to one after the first two fixes.
After the third fix, the queue and native item-load count were both
zero. The same eight-second observation went from 20 consumable
publications to zero with profiling off. The selected food and water
stayed the same across the candidate reloads and the error count was zero.

When data is genuinely incomplete, known Flux listeners skip selection,
button and restock work for a proven unchanged publication. An active
consumer retains the existing 0.4-second hydration interval. New data
and changes to saved references use ordinary delivery, as do foreign or
replaced listeners. The two inventory-provider replays verify late data
arriving without an event and shutdown after demand disappears. Water
also avoids Recuperate spell discovery when its preference is off.

The fresh matched background pair averaged **189.53 FPS with both Flux
addons loaded** and **224.20 FPS disabled**. Both legs recorded 20
readings with the same position, camera, AFK state, frame limits and
other 24 loaded addons. The difference corresponds to about **0.82 ms
per frame** using reciprocals of mean FPS. In the separate profiled
20-second follow-up, the three previously busy functions each recorded
zero calls after startup. The earlier idle capture recorded 5,127
tooltip calls, 123 inferior-tier recomputes and 45 Best recomputes.
[Native queue and desktop fixture evidence](validation/forever-idle-followup-2026-11-24.json).

### Remaining HUD and macro work

The next unprofiled Forever control averaged 183.63 FPS with the HUD
shown and 240.99 FPS with native UI visibility temporarily off. All
focus observations kept Forever in the background. The flat portrait
control averaged 180.39 FPS between normal runs of 183.63 and 160.73
FPS. That variation leaves the portrait's contribution at this
checkpoint unresolved. The original 3D portrait is restored.

The HUD toggle reproduced a resting icon that remained visible but
stopped animating after the HUD returned. The animation now stays parked
while the HUD is hidden, including during a layout refresh, and resumes
when the shown resting icon becomes visible. The same native round trip
verified playback before, during and after the hide as playing, stopped,
then playing. Forever reported zero session errors after the candidate
round trip.

A separate 20-second legacy CPU capture found the Forever proc glow
driver called 3,210 times. The World Map was visible during that capture.
The source overlay then read zero effective alpha while still shown.
The driver now clears its owned glows on entry to readable zero and
avoids subsequent per-face traversal until an active or opaque sample.
The paired replay kept all 4,800 root reads and reduced 9,600 settled
traversals to zero. The root is still sampled each frame to preserve
fade timing and the secure aura path. Candidate live CPU, combat and
proc animation timing remain open.

Removing the final macro that uses a flying, mounted or swimming
condition now releases the shared display ticker after any pending
refresh. Reassignment refreshes the condition index before checking
which probes are still needed. In two-second replays at 60, 144 and 240
Hz, 120, 288 and 480 idle callbacks fell to zero. The case was absent in
the measured Forever idle scene. The normal macro refresh and state
changes passed the production-source replay.

All 1,284 Lua files parsed and 570 desktop scripts passed. The same 16
remaining failures reproduced against the dated source checkpoint. All
three runtime files match across the five client installations.

Both later candidate FPS attempts flagged the World Map as visible in
all samples. The follow-up below explains why an embedded map triggers
that guard. Another player entered the later scene and no addon-off leg
was staged. The restored session had profiling off and zero session
errors.

The latest approved one-shot jump attempt reached 363 seconds of desktop
inactivity. Windows still denied foreground activation. No Space input
was sent and the native witness observed no movement. The three-minute
cadence is inactive. The profiler and diagnostic root are restored.
[Raw FPS, profile and replay evidence](validation/forever-idle-followup-2026-11-24.json).

### Map ownership and the visible Character button

Forever confirmed that Map Pins was hosting `WorldMapFrame` under the
small Battlefield Map viewport while the full World Map was closed.
The previous guard mistook the hosted frame's `IsVisible()` result for
an open full map. Hiding the hosted frame directly also queues the Map
Pins owner to show it again. The updated diagnostic leaves the hosted
map alone and samples full-map visibility using the existing ownership
query.

The three corrected background windows averaged 176.43 FPS with the Flux
stack loaded, 198.64 FPS with the stack unloaded, and 175.13 FPS with it
restored. Each window recorded 20 FPS values and 192 background focus
observations. Position, camera, frame limits, the idle player state and
the other 24 loaded addons matched. Nearby players changed during the
run and the desktop suite was running during the last two windows.
These figures are exploratory. The preceding 189.53/224.20 same-spot
comparison remains the latest accepted pair.

The hosted and Battlefield canvases each had one visible detail layer
and a visible tiled background. A temporary test set the Battlefield
detail layer and background alpha to zero. The 91,339 interior map
pixels were identical before, during and after the test. The masked
window averaged 184.72 FPS and the later restored window averaged
189.75 FPS. The change in baseline and resumed desktop activity leave
the cost unresolved. Both original alpha values were verified. The
test covers one settled map view. Zoom, pan, layer reuse, map art and
coverage during handoff still need validation before a renderer change.

The retired Character driver was called 3,559 times in an earlier
20-second native profile. Forever now parks the driver's OnUpdate until
the left mouse button is held. Deferred input and native Character
visibility notifications update the latch outside the secure click.
The existing opener and protected attribute setup are retained. A
one-second recovery read covers missed panel notifications. WoWHack
and clients without the required notifications retain the existing
watch. The native restart showed both mouse registrations active, the
idle OnUpdate absent, the opener protected and zero session errors.
Physical click, drag and combat acceptance are open.

Action-bar refreshes keep hiding and stopping existing Assisted Combat
highlights when there is no suggested spell. Those passes now skip the
unneeded slot occupancy lookup. Exact replays removed 5,700 queries per
100 refreshes of 57 buttons in both the periodic and flush paths across
five client models. Native Forever reported the highlight was inactive
in the current scene. Actual active rotation timing remains open.
All 1,284 Lua files parsed and 570 desktop scripts passed on the current
snapshot. Sixteen scripts failed on both this snapshot and the dated
checkpoint. The two updated runtime files match all five installations.
One ad hoc texture-method probe raised a local error after the clean
addon startup. The restored terrain check reported the same count.
[Map ownership, measurements and callback replays](validation/forever-idle-followup-2026-11-24.json).

### Alternating terrain and HUD work

The guarded terrain repeat took eight windows in a single Forever session,
with 20 readings after three warm-up seconds in each window. It alternated
normal and masked conditions in balanced pairs at the current stationary
Feathermoon position and held the map owner, active layer, zoom and profile
checks. All 160 readings matched the client's checksums. The client
restored both original alpha values and released the sample table.

The host recorded 168 foreground observations out of 1,052, including
foreground changes in three pairs. Desktop focus also changed between
other windows. The masked-minus-normal differences were -9.94, +0.90,
-0.16 and -4.15 FPS. This run leaves terrain cost unresolved. The two
terrain sources remain available to the existing map lifecycle.

The reduced PresentMon pilot lost 14,536 ETW events and produced no frame
CSV. Both exact-process DXGI pilots also lost events and closed their own
trace sessions. A separately modeled in-game timer samples UI `OnUpdate`
intervals and stops its callback after 20 seconds. It reports median and
95th-percentile UI intervals. A background capability run returned
3,759 intervals with a 5 ms median and 7 ms 95th percentile. All 191 host
observations held the same background mode and foreground window. The
pilot had both Flux addons enabled. Display timing remains unmeasured.

The watched unit poll now skips repeat hides of an already hidden,
successfully cleared `PlayerModel`. It reuses the existing visibility
read. First clear, failed clear, replacement and external re-show all
keep their hide path. The four-model replay over 300 empty polls reduced
1,200 hides to four with 1,196 visibility reads in both versions. The
broader experiment that checked all chrome setters added mock read time.

The hovercast scan reuses each registered frame's eligibility within the
native focus pass when there are several foci. It preserves focus order,
native stock-frame suppression, geometry fallback and the existing
50 ms sample gate. In the 40-registered-frame and eight-visible-frame
fixture with four misses, visibility reads fell from 208 to 88 and
suppression checks from 40 to 16. Median time over 4,000 modeled scans
was 91 ms before and 54 ms after. Native input timing remains open.

Both changed source files match all five installations. A normal background
Forever reload verified both Flux addons enabled, profiling off and zero
startup errors in BugTabs. The full desktop suite passed 1,284 syntax checks
and 570 scripts. Its 16 failures match the dated checkpoint. Active native hovercast, combat
and taint checks remain open. The jump cadence remains inactive.
[Eight-window samples and exact replays](validation/forever-idle-followup-2026-11-24.json).

### Shoreline repeat and legacy aura cooldowns

The enabled shoreline window averaged 194.32 FPS. The disabled windows
averaged 215.55 and 216.75 FPS at matching player and camera endpoints.
The first disabled window gained game focus, and the second had a null
foreground observation. Non-game foreground windows also changed during
the enabled and repeated disabled measurements. The FPS repeat is
exploratory.

The separate in-game interval windows kept the same non-game foreground
window throughout both captures. Enabled returned 3,759 intervals with a
5 ms median and 7 ms 95th percentile. Disabled returned 4,401 intervals
with a 4 ms median and 5 ms 95th percentile. These are two 20-second UI
callback samples several minutes apart, with active desktop input and
1 ms in-game timer granularity. They leave display timing and the
isolated cost of individual modules open.

Legacy unit aura cooldowns now pause unresolved countdown text lookups
when hidden and cancel them when the aura is cleared. A visible owner
keeps one retry at its existing cadence until the native font arrives.
In exact desktop comparisons, each of two fallback cooldown paths made
400 calls over 100 deadlines after aura removal before the change and
zero afterward. The existing text policy, late styling and engine-owned
aura path are preserved. The candidate matches all five installations.
The measured chat metadata guard was discarded after it increased time.
The final desktop suite passed 1,284 syntax checks and 570 scripts. Its
16 failures match the dated checkpoint. All three changed runtime files
also compile with Lua 5.1.

Both Flux addons reloaded at their original character and overall
2/2 flags. Forever returned to 26 loaded addons, profiling off and
zero startup errors. Native Classic aura appearance and protected
interactions still need live tests. At 67 seconds of desktop idle,
Windows declined the approved jump activation and native movement stayed
false. The three-minute cadence remains inactive.
[Shoreline samples and aura checks](validation/forever-idle-followup-2026-11-24.json).

### Process timing and watched-unit polling

Forever's built-in profiler, with legacy script profiling off, reported
an application recent average of 5.27 ms, 0.171 ms across addons and
0.087 ms for FluxUI at the initial observation. The 20 subsequent
one-second readings averaged 5.97 ms for the application and 0.117 ms
for FluxUI. They use the profiler's overlapping recent average. The
Darnassus scene had focus, AFK and nearby actor changes. The readings
establish a scripted cost, with no isolated attribution of the
application's remaining frame time.
[Pinned Forever profiler API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnProfilerDocumentation.lua).

A separate 20-second read-only Windows counter pilot kept Forever
drawable behind the same foreground app across 201 observations. It
recorded 3.49 logical CPU cores on average for the whole process and
84.12% time-weighted utilization on its one stable 3D GPU engine.
This confirms the counters work on the host and allows comparison of
whole-process CPU and GPU work in future fixed-scene windows. Display
and actual application presentation intervals remain unmeasured.

The longer visibility comparison retained 17 readings for the shown
HUD and 17 in each of two hidden windows. It averaged 163.25 FPS shown
and 219.53 and 221.90 FPS hidden. Application timing read 6.115 ms
shown and 4.452 and 4.335 ms hidden. Built-in FluxUI timing read
0.1104, 0.0530 and 0.0514 ms respectively. The host stopped when the
desktop foreground window changed, and the native scene guard stopped
before the fourth window. Treat the three native windows as exploratory.
The HUD and profiler state were restored with zero session errors, and
the temporary diagnostic state was released. Native GPU deltas remain
unverified.

Forever showed five watched health units with the health timer active
and the threat timer parked. The watched-unit poll returns numeric
health and power once both existing access checks approve the value. In 100 settled polls, the
exact paired replays retained 500 native reads, removed 400 protected
conversions and removed 800 repeated safety checks across the two
classifiers. The existing timing, protected fallback and recoveries
remain in force. All five installed sources match and Lua 5.1 syntax
passes. The full suite passed 570 scripts and 1,284 syntax checks.
The 16 known failures match the exact checkpoint. Candidate native
startup remains pending.

The idle EBS cooldown watcher was absent in this scene. Keep the
target placeholder's second lookup because a synchronous retarget
during a frame callback can change the answer.
[Raw profiler readings, process counters and exact replays](validation/forever-idle-followup-2026-11-24.json).

### Watched-unit grouped health and power checks

The existing five-times-per-second poll can check public numeric health
and power samples in groups. The group checks run only with Blizzard's
verified native predicates and the original scalar policy. The poll
keeps its scalar path for cold caches, inaccessible samples, unavailable
predicates, and replaced wrappers.

Over 100 settled player polls, both versions made 500 health and power
reads. The changed version used 400 grouped checks in place of 2,000
scalar checks. A changed public sample also fell from 20 scalar checks
to four grouped checks. Cache writes, native reads, and repaint order
matched. Each of Lua 5.1 and 5.4 passed 204 focused checks. The adjacent
unit-frame suite passed 1,078 checks in both arms. Both installed files
match across all five clients. Native FPS, combat, and taint still need
verification.
[Evidence](validation/forever-idle-followup-2026-11-24.json#watchedUnitPublicTupleGuards).

### Short HUD pair and World Map restoration

A short pair in Darnassus measured 188.91 FPS with the HUD shown and
273.21 FPS with it hidden. Each state contributed eleven readings after
warm-up. Both Flux addons stayed loaded. The same desktop app stayed
in front across all 351 host observations. Over nine interior intervals
per state, the active 3D engine went from 82.82% to 88.40% utilization
and whole-process CPU from 2.54 to 2.87 logical cores as throughput
increased. The application recent average went from 5.189 to 3.559 ms
and FluxUI's measured portion from 0.0915 to 0.0548 ms. The counters
measure occupancy at each achieved frame rate. Module-level native
costs remain open. The earlier 189.53/224.20 FPS remains the accepted
addon stack pair.

The visibility control reopened the full World Map after the native
samples. A short repeat traced two native layout calls from Blizzard's
World Map OnShow to ShowUIPanel for the already visible map. FluxUI's
panel observer interpreted them as requests to move the embedded
surface to the full window. The normal map toggle restored the
original embedded view.
[Pinned Blizzard World Map OnShow](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_WorldMap/Blizzard_WorldMap.lua#L369-L403).

The fix recognizes that native restore path for the visible hosted map.
Ordinary map-key and direct panel requests still open the full map.
After reload, Forever hid and restored the HUD, kept Map Pins embedded
and reported zero session errors. Both explicit open paths were then
exercised and closed through the normal toggle. All five installed
source copies match. The exact desktop map suite passed 22,773 checks.
The archived source failed the new inherited-restore regression. The
full suite passed 570 scripts and 1,284 syntax checks. The 16 failures
match the dated checkpoint. Native combat and other-client checks
remain open.

The border census identified 20 eligible layers with 90 visible
regions. Two stable-host attempts stopped on native scene guards
before masking a layer. Border performance remains unmeasured.
The fresh addon-stack comparison stopped at the enabled preflight
after recent camera and addon census changes. Both addon flags stayed
at their original values. The three-minute jump cadence is inactive.
[Raw samples, exact sources and native results](validation/forever-idle-followup-2026-11-24.json).

### Nameplate point checks and idle preflight

Forever's per-frame nameplate layout checks now classify the five
values returned by each public anchor read together. Both native
predicates must approve the group and the existing scalar policy must
still be present after the native getter. The original scalar checks
handle denied, opaque, missing, unavailable or replaced policy.
Native layout reads, setters, style repair and cadence stay in place.

In a ten-second, 144 Hz replay with 20 active plates, the change
eliminated 460,800 classifier calls and kept all 57,600 point reads.
Seven alternating 30-second replay pairs reduced median Lua time from
941 to 725 ms with 20 plates and from 51 to 35 ms with one plate.
All seven 20-plate candidate runs finished below every baseline run.
The focused regression passed 87 checks. Six neighboring suites
covered appearance, auras, countdown, quest flags, casts and idle
lifecycle. All five installed source copies match. The full desktop
suite passed 570 scripts and all 1,284 Lua syntax checks. The same
16 failures match the dated checkpoint.

Forever confirmed that both grouped classifiers are available and
returned ordinary results on a public anchor tuple. The four native
classifier globals were secure. The active nameplate count was zero at
the later startup eligibility check, so the current scene gives no
native plate timing. The later normal reload showed an active plate
with a visible two-anchor health container. A direct chat anchor probe
was blocked by FrameMeasurement. The diagnostic error count returned
to zero after a normal reload. Active combat and native plate timing
remain pending.

The fresh addon-stack readback recorded the other 25 addon names and
graphics caps while the character had a target and was casting. No
addon flag changed. The external sampler now rejects casts, channels
and travel at readiness and each tick. Its no-input fixture verifies
matching addon identities, twelve samples, interrupted casts and
scratch cleanup. The current additive FPS gap and the three-minute
jump cadence remain open.
[Raw timings, exact Lua sources and client evidence](validation/forever-idle-followup-2026-11-24.json).

### Empty action slots and Chronoboon bag reads

The empty action-slot path in [Bars/Paint.lua](../Bars/Paint.lua)
now passes the charge engine an explicitly inactive charge state. The
existing cooldown recovery, overlay paint and edge cleanup still run.
Occupied, parked and opaque charge paths keep the existing inference.
The paired replay passed 204 checks across normal cooldown and icon
refresh, active and opaque charge edges, empty-slot recovery and option
reuse. In each arm, 57,000 settled host paints kept all 57,000 overlay
writes. The change removed 114,000 nil classification calls. Replay
median fell from 204.5 to 141 ms over six pairs.

The five-second consumables refresh in
[Consumables.lua](../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua)
could repeat two full carried-bag scans when a Supercharged Chronoboon
was present. Both lookup paths keep the first scan and its variant
registration. Each still makes the second call when an integration
owns or replaces the reader. The active-aura route retains its usual
single scan. Selection, absent-item results and public return arity
passed on both container API models. Over 500 refresh callbacks,
bag-link reads fell from 402,500 to 241,500 with the modern API path
and from 400,000 to 240,000 with the legacy path. This workload depends
on carrying a Supercharged Chronoboon.

Both updated sources match five client installations. The desktop
suite passed 570 scripts and all 1,284 Lua syntax checks. The 16
failures match the dated checkpoint. Forever started normally with
both addons loaded, original 2/2 enable flags, profiling off and zero
startup errors. Native combat and taint acceptance remain pending.

On Forever, an outdoor Dun Morogh preflight reached readiness with
one stable visible plate, no casts or movement, both Flux addons
loaded, 25 other addons and script profiling off. The window acquired
focus before the FPS timer could start. The sampler was cleared, and
neither addon flag changed. A later authorized jump had a verified
Space binding, closed chat and 61.6 seconds of desktop inactivity.
Windows declined activation, so no Space input was sent. The in-game
movement witness recorded zero height change and no falling. The
three-minute cadence is inactive.

After loading the candidate, a separate Dun Morogh window recorded
twelve addon-on readings at a mean 176.35 FPS (164.61–185.76).
FluxUI's mean recent addon metric was 0.203 ms, with the application
metric at 5.553 ms. The host sidecar retained 22 process samples and
208 stable background-focus observations. Both addons and the 24
other loaded addon names were recorded. A tooltip appeared after
the accepted window. A second plate entered the scene before the
disabled leg could start. Both addons stayed enabled and the final
error count was zero.
[Exact source and test receipts](validation/forever-idle-followup-2026-11-24.json).

### Info HUD text fitting and hover measurement

[FluxInfoFrame.lua](../StatusBars/FluxInfoFrame.lua) formats each
vertical row once after selecting its display text. The same wrapped
text is reused across the exact original width, wrap, font and height
probes and in final paint. In 30 updates, calls formatting the label
separator fell from 300 to 150 in a comfortable layout, 3,450 to 150 in
a shrinking layout, and 13,560 to 120 in a scrolling layout. The
377 exact-source comparisons include scrolling, secret height and
typography hooks that also write width. All native measurement and
setter counts match the baseline.

Tooltip binding shares the resolved row keys when both original
helpers still own the operation. The tooltip keys remain ready before
hover. Wrapped, compact and opaque reads use the original native
measurement order. Over 100 relayouts, three stacked rows used 300
key resolutions in place of 600. Two merged or wrapped rows used
200 in place of 400. The 932 parity checks cover first hover, active
hover repair, right-click and pooled rows. Additional probes cover
three changing measurement cases and replacement of either helper.

Both Lua changes match all five installations. Forever reloaded with
the visible action-strip HUD and its three stats. Each row had its
tooltip span and hover handler. The displayed FPS label refreshed
naturally, with zero session errors. The targeted Info layout suite
passed 9,733 comparisons. The full desktop suite passed 570 scripts
and 1,284 Lua syntax checks. The 16 failures match the checkpoint.
Native FPS attribution remains open.

Forever's regular retry kept stable background focus. The in-game
preflight rejected the active tooltip with zero FPS readings. A
separate bounded sampler waited for three quiet ticks after tooltips
or plate changes. In the following 36-tick run all 36 game ticks
failed the requested zero-plate, tooltip-free condition. The host
also detected the window getting focus after 23 counter samples.
A world capture later showed a camera angle change despite the
same player position, facing and zoom. The addon-disabled leg stayed
pending. The diagnostic state is cleared and both addons remain loaded
with script profiling off and zero session errors.

After the candidate reload, closing one lingering experience tooltip
let a later interval retain seven addon-on readings at 195.23
FPS mean. The 36-tick window still missed its twelve-reading target.
Fixed-landmark comparisons also rejected the screenshots as a matched
camera view. A shorter repeat stopped when the window acquired focus.
No addon flags changed. Windows declined the separately approved jump
after 153.4 seconds of desktop inactivity. No Space pair or movement
was recorded.
[Exact sources and raw receipts](validation/forever-idle-followup-2026-11-24.json).

### Settled watched-frame mouse checks

[FluxUnitFrames_Shared.lua](../UnitFrames/FluxUnitFrames_Shared.lua)
now handles a pending or already cached mouse setting before creating
the native read helper. The same wanted-state write and order of checks
apply. Native reads, deferred writes and the combat and visibility
guards retain their original order. The change removes 8.8 MB of
temporary allocation per 100,000 modeled settled or pending calls with
GC paused. Each of six models passed 24 behavior checks and 601 ordered
native-operation comparisons. Three neighboring suites passed 1,418
checks. All five installed Lua source files match. The full suite passed
570 scripts and 1,284 Lua syntax checks. The 16 failures match the dated
checkpoint.

Forever reloaded with zero Lua errors and the original addon flags.
The health timer retained five watched units with no target and no
armed threat poll. The shown target-of-target frame used the
compatibility path. Its cached desired click state was false while
the native click and motion getters were true. The protected button
was shown with effective alpha zero. The change preserves
the existing fallback and native call order. In-world click behavior
and combat taint remain pending.

A separate short native test in Dun Morogh selected eight readings
after three warmup ticks. The host completed 21 counter intervals
with 202 stable background focus observations, and the camera endpoint
comparison passed. The game retained two FPS readings, 181.96 and
178.97, before the plate census changed. The disabled leg never began.
A later action-icon inventory stopped when the window got focus,
with no texture masking. The background reload cleared the scratch
probes. The subsequent six-by-six icon pulse completed at 180.15 FPS
with 35 textures shown and 176.10 FPS while briefly hidden. The
camera endpoint comparison passed. One texture size was unavailable
while hidden. After restoration, all 35 textures matched their
original texture, alpha, size and layer, with zero pending restores
and errors. This single pulse showed no FPS gain from masking the
selected icons. The sampler was cleared.

A normal reload recentered the camera. Two later background runs
from that recentered view kept the same location, camera landmarks,
24 other addon names and FPS caps. Each retained 12 readings.
The run with both Flux addons loaded averaged 190.25 FPS.
The run with both disabled averaged 217.80 FPS. The addon-off
run had one Ice Claw Bear plate. The addon-on run had zero plates.
The identical nameplate settings and two follow-up windows did not
produce a shared plate census. This is a same-location and same-camera
comparison with a live-scene difference. Both addons resumed with
their original global and character enable values. Profiling stayed
off and the final native error count was zero.

The passive focus watcher observed 48 background checks without
a quiet foreground interval. The jump cadence remains inactive.
[Exact source and raw receipts](validation/forever-idle-followup-2026-11-24.json).

### Class Power event routing and map layer timing

[FluxClassPower.lua](../UnitFrames/FluxClassPower.lua) supplies the
existing player-only power filter at unit event registration. Older
or rejected registration paths use the original broad event and
skip other units before looking up the player frame. Player updates
and all existing vehicle, totem, rune, specialization and form
routes retain their original behavior. Each of five client models
removes 5,000 unrelated deliveries and owner resolutions in the
native registration route. The four fallback models remove the
5,000 owner resolutions while retaining event delivery. The same
600 modeled player events are retained across the five native
registration cases, with 15 lifecycle checks per client and route.

The unique matching Class Power frame among 149 native power
subscribers on Forever reported broad registration before reload and
the player token after. Both addons were loaded with the original
2/2 flags, profiling stayed off and the session error count was zero.
All five installed files match. Native FPS attribution and combat
acceptance remain pending.

A same-camera background ABBA comparison of the two Battlefield
terrain layers retained eight readings in each of four windows. The
shown and alpha-zero arms averaged 174.04 and 178.54 FPS. The reverse
BAAB retry retained one full arm in each state at 183.13 and 183.58
FPS, before a scene guard stopped the third arm. Both original layer
alphas were restored to 1 in each test with zero session errors. This
tests a settled embedded map view. The repeat is incomplete, and map
coverage changes with viewport geometry and map art.

The same Ice Claw Bear GUID and plate were visible in the previous
addon-on and addon-off preflight images. The model and plate left
the addon-on capture later. The native roster remains owned by
Blizzard and the enabled nameplate settings were identical at the
two checks. World actors remain a constraint on a fully matched
addon-stack comparison.

Windows declined the latest one-shot activation at 2,292.95 seconds
of desktop inactivity. No Space input or in-game motion was recorded.
[Native event contracts and raw receipts](validation/forever-idle-followup-2026-11-24.json).

### Power Cost cast reader reuse

[FluxPowerCostOverlay.lua](../UnitFrames/FluxPowerCostOverlay.lua)
passes the unit into a fixed protected cast reader on each existing
recovery check. It keeps the same cast and channel reads, pending
empower handling and fallback when data is opaque or a getter fails.
Nineteen exact reader cases preserved all results and read ordering.
Five watcher models each kept both native probes across 5,000 idle
player power updates and retained the next active or error recovery.
The focused production suites passed 168 and 46 checks.

Across three 100,000-call Forever-model pairs with GC paused,
temporary allocation fell from about 14.4 MB to 192 bytes per arm.
A separate 30-second native idle observation saw zero power updates
at both the broad and player listeners. Native gain depends on event
delivery, and FPS attribution remains pending.

Forever reloaded the changed source in the background. The watcher
still subscribed for `player`, and the overlay stayed hidden at idle.
Both addons were fully enabled, profiling stayed off, the diagnostic
globals were cleared, and the Lua error count was zero. Installed
source hashes matched on all five clients.
[Exact source and raw receipts](validation/forever-idle-followup-2026-11-24.json).

### Classic character stat aura routing

[StatsCritCalculator.lua](../CharacterInfo/StatsCritCalculator.lua)
and [StatsProgression.lua](../CharacterInfo/StatsProgression.lua)
register the existing player-only aura paths with the native unit
filter. A missing or unsuccessful unit registration falls back to
the existing broad event. Player stat requests, hidden crit tracking,
other events, and the Era stats panel's separate LFG handling retain
their original behavior. Forever and Retail retain their existing
inactive paths for these two handlers.

Both exact source arms passed 115 checks. For 100,000 other-unit
notifications and 2,000 player notifications, callbacks fell from
102,000 to 2,000 in both the Era and MoP models. Anniversary and
the shared Wrath model fell from 204,000 to 4,000 with both handlers
active. The neighboring character-work suite passed 252 checks and
the five installed source hashes matched. Classic native gameplay
and combat taint checks remain pending.

The progression stat handler also reads its first event argument
directly. That removes one temporary table per event. Both exact
sources passed 250 behavior checks, including an absent first
argument followed by a player token. Across seven paired runs of
300,000 foreign callbacks, the median Lua replay went from 70 to
27 ms. Measured heap growth with garbage collection paused went
from 25,781 KiB to zero. Event delivery and stat refreshes matched.
[Exact sources and receipts](validation/forever-idle-followup-2026-11-24.json).

### Classic Era stats panel aura routing

The [Era stats panel](../CharacterInfo/StatsEra.lua) now registers
its existing player aura updates with the native unit filter. It
keeps the broad event when unit registration is missing, declines,
or raises an error. The callback reads the first argument directly
and keeps both LFG visibility guards and the original refresh paths.

In each exact Lua 5.1 and 5.4 replay, 1,000 other-unit aura notifications
went from 1,000 callbacks, 2,000 mock LFG visibility reads, and 1,000
temporary argument lists to zero. Player and derived stat refreshes,
both LFG guards, and the legacy registration fallback passed. The five
installed files match. Native Era gameplay, FPS and combat taint
remain pending.
[Paired replay and source identities](validation/forever-idle-followup-2026-11-24.json#classicEraStatsPanelAuraRouting).
[Pinned Era unit frame API](https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleFrameAPIDocumentation.lua#L943-L954).

### Post-change Forever stack check

The first addon-on window lost its host focus guard and was
discarded. A second host window completed with 12 native readings
under a single Ice Claw Bear plate type and zero Lua errors. Its
mean was 157.43 FPS. The bear and its plate moved between endpoints,
and the full scene comparison fell below the landmark threshold.
A crop of fixed ground matched the addon-on endpoints at 0.9879
and the disabled preflight at only 0.5382. The stock UI also had a
tooltip open. The disabled arm was canceled before sampling. Both
addons were fully restored, profiling was off, and the final Lua
error count was zero. The earlier 189.53/224.20 FPS pair remains the
latest accepted full comparison.
[Trial receipts](validation/forever-idle-followup-2026-11-24.json).

### Forever comparison with exact nameplate rosters

The enabled and disabled legs each began after a normal reload. The
character stayed at the same position, facing and zoom with the same
24 other addons, frame caps and profiler setting. Two fixed camera
regions matched within both legs and across the reload. The sampler
gave each exact nameplate roster three stable ticks before retaining
readings. A host observer verified Forever stayed in the background
and recorded two changes between other foreground apps on the enabled
side and none on the disabled side.

With the same Ice Claw Bear and Large Crag Boar GUIDs, the mean was
**160.29 FPS with both addons loaded** and **204.45 FPS with both
disabled**, across 16 and 28 readings respectively. The difference is
about **1.35 ms per frame** using reciprocals of the means. The shared
single-bear roster averaged 164.81/187.40 FPS across 18 and five
readings. In this live, ordered pair, loaded mean FPS was about 22%
below the disabled mean. Component attribution and repeat variation
remain open. The headline comparison uses arithmetic means from the
matched readings.
Both addons were restored to original global and character flags.
Profiling stayed off and the final Lua error count was zero.
[Raw FPS readings and host receipts](validation/forever-idle-followup-2026-11-24.json).

### Context unit-frame hover timer

[Context.lua](../Core/Engine/Context.lua) schedules the existing 50 ms
unit-frame hover recovery samples with cancellable native timers. The
original frame path remains available without a timer constructor.
The exact-source replay passed 369 checks. Across three 256-frame
stationary hover runs, callbacks went from 256 to 37, 20 and 37 while
peek counts, recovery, delivered notifications and fallback cadence
matched. The adjacent routing and invalidation suites passed 14,412
and 16,615 checks. The exact file matches all five installations.
With the cursor away from registered unit frames the original and
candidate watchers are already idle. The exact-roster comparison
preceded this change. Forever loaded the verified file with a Context
subscriber, the native timer constructor and zero Lua errors. Native
hover timing and combat taint remain open.
[Source identities and replays](validation/forever-idle-followup-2026-11-24.json).

### Temporary Forever FPS drop

In a later portrait animation diagnostic, the first unpaused phase
averaged 137.79 FPS and the final unpaused phase averaged 75.01 FPS.
The original unpaused state and visibility were verified after the
test. The exact nameplate roster and host throughput varied across
phases, so the timing leaves the portrait's contribution unresolved.

A normal reload completed with both addons still enabled. The first
20-reading background average was **121.83 FPS**, with 139.51 FPS
over the first ten readings and 104.15 FPS over the last ten. After
the confirmed experience tooltip was dismissed, two further 20-reading
background samples averaged **136.64 FPS** and **162.84 FPS**. Fixed
camera landmarks matched the later captures. The initial drop also
occurred with the tooltip closed during the portrait diagnostic.

The addon's Context counters stayed at one request, zero mouseover
requests, one notification and zero skipped fingerprints through the
later checks. Neither game FPS limit was enabled. Both addons were
fully enabled, profiling was off and the final Lua error count was
zero. The triggering condition remains open. These addon-on checks
track the transient separately from the exact-roster enabled/disabled
comparison.
[Raw means, roster and restore receipts](validation/forever-idle-followup-2026-11-24.json).

### Info layout and focus event delivery

Forever recorded ten border checks and ten fast skips over twenty
seconds, with zero geometry scans and solves. The unified status
border was hidden. A bounded trace of Flux's own dispatcher
identified the visible Info HUD's two-second layout recovery.
The trace restored the original dispatcher and cleared its state.

[FluxInfoFrame.lua](../StatusBars/FluxInfoFrame.lua) compares the
authored height during recovery. The live HUD reported 107.6 authored
height and about 85.06 visible height. After the height change, a
twelve-second trace showed zero height writes and twenty-four
remaining anchor writes. Forever enumerated `TOP` first, and read
the authored horizontal offsets of ±4 back as ±4.0000004768371582.

The point check now accepts native enumeration order and a single
relative single-precision step for nonzero offsets. It keeps exact
owner, relative point and zero matching. The durable fixture covers
the observed native readback and repairs a changed offset. The
separate exact replay preserved the same sampling cadence and
reduced 124 point writes and 31 junction passes to zero over 31
settled polls. All five installed copies match.

After the final reload, Forever kept the same three points and HUD
dimensions. The first twenty seconds recorded zero junction checks.
A twenty-second repeat recorded five fast skips and zero geometry
reads or solves. The twelve-second dispatcher trace recorded zero
invalidations and verified restoration. Both Flux addons were
enabled, profiling was off and the session had zero Lua errors.

[UnifiedBorder.lua](../Layout/UnifiedBorder.lua) also retains
matching points on the optional unified status border. Its exact
replay reduced 155 unchanged point writes to zero. [Focus Target](../UnitFrames/FluxUnitFrames_FocusTarget.lua)
prefers native unit-scoped events with its existing broad fallback.
The native census recorded zero deliveries across all three
observed events. The protected live focus-target frame reported
broad delivery with focus absent. Active-focus verification remains
open. A separate startup error belonged to RatingBuster.

The live border census found 133 unprotected dormant rectangles and
710 separately counted triangle sprites. A temporary timing attempt
stopped before hiding the rectangles when its guards changed. All
133 original visibility states were verified and the test state was
cleared. A background check before these layout changes averaged
141.64 FPS across twenty readings. The first twenty-read background
check after the changes averaged 96.38 FPS with foreground foliage
covering much of the view. The camera landmarks differed from the
earlier check. The repeat preflight also had a tooltip and did not
match the anchor. Both addons stayed enabled. The intermittent dip
and the full stack gap remain open.

The approved jump helper sent one Space pair after 19.531 seconds
of desktop inactivity and requested focus restoration. Forever was
later in the background. Character movement and immediate return to
the prior app remain unverified. The next due check recorded active
desktop input and sent no key.
[Raw receipts and exact replays](validation/forever-idle-followup-2026-11-24.json).

### PvP widget position recovery

Both Blizzard widget containers were shown with one point each while
Forever was stationary outside combat. A thirteen-second trace of
Flux's PvP layout callback recorded six calls. The actual points,
strata and levels matched before and after every call. The trace
restored the original callback.

[The widget mover](../StatusBars/FluxPVPObjectiveMover.lua) now checks
the native points and layers during automatic Info action-strip
recovery. It repairs real drift and uses the existing write path when
readback is unavailable or protected. Explicit repositioning and
native widget event handling keep their existing layout path. The
exact paired replay reduced 124 anchor writes and 124 layer writes
to zero across 31 settled polls, using 62 point reads. The two Lua
files match across all five installed clients.

Forever reloaded the changed Lua with both Flux addons loaded,
profiling off and zero Lua errors. The two shown widget containers
kept the expected single anchors and background layers at levels
2 and 1. The longer stack sampler's first command failed to create
its diagnostic state and subsequent setup calls reported a nil
table. That run produced no FPS comparison. Active widget content,
combat taint and the native effect on average FPS remain open.
[Raw receipts and exact replays](validation/forever-idle-followup-2026-11-24.json#pvpWidgetRecovery).

### Indoor Forever stack comparison

In the Stormwind portal room, the same position and camera averaged
**154.36 FPS with both Flux addons loaded** and **180.11 FPS with both
disabled**. Each side supplied twenty one-second readings and 141
background focus checks. Character position, facing and zoom matched,
and the preflight nameplate roster was empty. Both camera regions
matched before and after the two short arms.

The first loaded run averaged 158.61 FPS over forty-five readings.
The view shifted across the temporary disable reload. The restored
view matched the disabled view and supplied the 154.36 FPS arm.
Both addons are enabled again at their original states. This measures
the stack gap in one room. Component attribution and continuous
nameplate verification remain pending.

An approved one-shot Space pair ran outside the comparison. The
helper confirmed that the prior app regained focus. The in-game
witness changed from grounded at readiness to having observed a
falling state, with no height change available from the position
readback. The recurring three-minute cadence remains unverified.
[Samples, camera checks and source identities](validation/forever-idle-followup-2026-11-24.json#indoorStackComparison).

The later foreground loaded run after the Info stat change
averaged **157.61 FPS over 20 readings** after three warmup
ticks. The host recorded 160 stable focus and input checks.
Both world regions passed and the nameplate census remained
empty. After the temporary disable reload, the wall still
matched, but players and lighting changed in the floor region.
The disabled leg was rejected before starting a timer.

The character-scoped flag attempt left both values at two.
The default-scope switch disabled both for measurement.
Both original character and default enable values were restored
to two. The last native check showed both addons loaded, script
profiling off and zero Lua errors. The background pair above
matched camera geometry. A later floor activity check rejected
its disabled endpoint.
[Foreground sample and restoration receipts](validation/forever-idle-followup-2026-11-24.json#foregroundStackRepeat).

### Objective tracker dispatch and chat bag textures

The [objective tracker](../Minimap/FluxObjectiveTrackerScroll.lua)
drops a no-op post-hook on native height reconciliation. The real
Update and SyncAfterUpdate paths retain tracker height and scroll
ownership. Exact Retail and Forever replay passed 62 geometry checks
per arm on Lua 5.1 and 5.4. Each client replay retained 2,061 stock
height writes while eliminating the matching Flux dispatches.
The 25-second idle native observation counted zero height updates
before the change.

The [chat bag shell](../Other/FluxChatColumnMicros.lua) omits two
private textures used solely by the durability button press code.
The normal bag’s native press texture, hover and icon movement
remain part of the replay. The exact paired shell scenarios passed
175 checks on each Lua version. Forever's visible bag used six
regions after reload, down from eight. The durability button kept
eight regions and both of its press fields.

Both installed sources match on five clients. Forever confirmed the
active objective tracker and both Flux addons after a normal reload
with zero Lua errors. Native active interaction, combat taint and
incremental FPS remain open.
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#trackerAndChatBagIdleCleanup).

### Aura duration region reads and Layout Preview geometry

The unit-frame timer now checks the first two native cooldown regions
directly. When those calls supply all the regions or the first font string,
the lookup avoids a temporary table. It still reads the regions once,
selects the first font string in order, and retains the existing 10 ms
readiness retry. Both Lua versions passed 44 exact region-selection checks.
On Lua 5.1, 120,000 absent-region lookups went from 29 to 13 ms and from
7,500 to zero KiB of measured heap growth with collection paused. The
ten-region Lua 5.4 test took 106 ms, up from 95 ms, while using about
3,750 KiB less heap. [Aura timer source](../UnitFrames/FluxUnitFrames_Auras.lua).

Layout Preview reuses the minimap, Flux window and focus rectangle samples
for placement and the tooltip's live-layout indicator. It also reuses the
window edge for the strip fallback. Across 60 open preview ticks, each of
Retail, Forever, MoP and Anniversary used 420 HUD and 420 root rectangle
reads, down from 600 each. Era used 360 of each, down from 480. The two
Lua engines each passed 35 geometry and behavior checks. The preview
already stops sampling when closed. [Preview source](../AddonOptions/FluxLayoutPreviewUI.lua).

Both edits were applied directly in the addon files. All five installed
copies match the tested sources. Forever remained open in the background
with recent desktop input. Live reload, native visual and taint checks, and
a matched FPS comparison of these edits remain pending.
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#auraRegionAndLayoutPreviewReads).

### Timeless aura cooldown retry

The Retail 12 fallback can show a zero-duration cooldown without a native
countdown region. The unit-frame code now cancels that region retry when the
input object reports a readable zero duration and contains no secret values.
It first checks for the existing countdown region, and it still binds and
shows the native cooldown. Timed, secret and unreadable inputs retain the
existing retry path. Forever 1.60.1 uses the numeric fallback, which already
filters zero durations. [Aura source](../UnitFrames/FluxUnitFrames_Auras.lua),
[pinned duration object](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/LuaDurationObjectAPIDocumentation.lua),
[pinned cooldown setter](https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPICooldownDocumentation.lua).

Exact Lua 5.1 and 5.4 replays passed 30 paired cases each. Over 120 retry
deadlines a visible timeless aura went from 120 callbacks to zero and from
122 region probes to one. The maintained policy fixture now verifies a
timed aura replacing the timeless aura and acquiring a late font. All five
installed copies match. Native Retail validation remains pending.
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#timelessAuraCooldownRetry).

### Idle Map Pins checkbox visibility

The Battlefield Map keeps the Map Pins hover target and its current
hit area. Its checkbox subtree now hides after the existing hover leave
delay when the child reports that it is unprotected and permitted and
has no visible show or hide script. It shows on the existing hover path.
If the widget reports a restriction or the required reads are unavailable,
the child stays alpha-hidden as before. Map features and pin providers
retain their existing enablement. [Map Pins source](../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua).

Paired Lua 5.1 and 5.4 replays each passed 19,108 checks across 60
traces. They include entering the parent and its children, checkbox clicks,
tooltips, combat and regen, delayed leave, reopening the tab, and restricted
or foreign-script fallbacks.

The final guard checks all three declared visibility script bindings on
both the hover child and checkbox. The implementation uses the original
alpha behavior when the bindings are missing or unreadable, including the
indicated Classic configurations. A further comparison reproduced 40
callback divergences in the earlier guard and matched the original behavior
in all 184 final traces on both Lua versions. Scripts attached after the
child is hidden can still observe its next show. Native interaction,
combat taint, hook delivery and FPS acceptance remain pending.
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#mapPinsVisibilityBindingGuards).

### Bag junk coin allocation

The junk overlay now creates its fallback coin only when a slot needs to
show the coin. A previously created texture still follows slot changes and
the native coin retains precedence. With 64 visible non-junk slots and no
native coin, ten paints went from 64 private textures and 640 visibility
writes to zero in each of five client models. Both Lua versions passed
1,075 checks, including the next change to a junk item, bag slot reuse,
native coin takeover, and the independent glow setting. This work occurs
while bags are painted. Native verification remains pending.
[Junk overlay source](../Inventory/Restock/Junk/FluxJunkOverlay.lua),
[paired replay and source receipts](validation/forever-idle-followup-2026-11-24.json#junkPrivateCoinAllocation).

### Active swing timer attack-speed reads

The active melee timer now reads the main-hand and off-hand speeds from
one native call per frame. Each hand keeps its existing update and fallback
rules, and the standalone event handlers retain their own sampling. The
five client models matched all 13 paired output traces, including hand
changes, unreadable values, and recovery. In the 144 FPS model, 60 seconds
of active swing display went from 17,280 speed reads to 8,640. Both variants
performed zero reads while the timer was parked. Native timing and taint
checks remain pending. [Swing timer source](../UnitFrames/FluxSwingTimer.lua),
[paired replay and source receipts](validation/forever-idle-followup-2026-11-24.json#swingAttackSpeedTuple).

### Inactive charge duration probes

The shared [cooldown painter](../Core/ButtonFX/Charges.lua) skips two
duration-object probes when recharge is explicitly false. It preserves
the main cooldown, cover, and orphan charge cleanup. The numeric-zero
and unknown states retain their lookup and restricted-value behavior.

In 19,000 settled paints across five client models, exact Lua 5.1 and
5.4 replays reduced duration-object probes from 57,000 to 19,000.
The cover reconciliations and settled cooldown clears matched.
The replays also verified active charge and opaque edges and kept
the same 30 nearby paint recovery checks. The live lane took 4.016 ms
for two calls in 20 seconds before the change. Its native FPS effect
remains unmeasured.

After a normal reload, Forever had both Flux addons loaded, legacy
profiling off, and zero Lua errors. An in-game call to the loaded
function using temporary inert tables skipped both option reads and
cleared the main and orphan cooldowns, including the orphan hide.
Native active gameplay and combat taint remain pending.
[Exact source and replay evidence](validation/forever-idle-followup-2026-11-24.json#inactiveChargeDurationProbes).

### Current Forever idle passes and dormant border sprites

The unprofiled 20-second native pass check recorded zero shared ticker
ticks. Action-bar lane painting ran twice and took 4.016 ms combined.
The listener evaluation counter advanced six times. There were zero Lua
errors before and after.

The four-second border test hid 710 registered alpha-zero triangle
textures with exact pool, source and owner matches. It verified all 710
show-state restorations and cleared the temporary sampler. One fixed map
frame crop matched pixel for pixel across all six captures. Other sample
crops also moved during the original state, limiting their use for parity.
The test captured appearance and state without timing FPS.

A separate loaded foreground run averaged **146.44 FPS over 20 readings**.
The host focus and input stayed fixed over 160 observations. The camera
landmarks matched. The room floor changed during the sample and against
the archived disabled endpoint, so this readout does not support a paired
gap estimate. Both Flux addons were loaded and the native Lua error count
was zero.

Two temporary timing orders used six measured seconds per arm. The
first averaged **157.34 FPS shown** and **156.12 FPS hidden** and lacked
a complete world raster bracket. The reverse averaged **150.14 FPS
shown** and **148.09 FPS hidden**. Its four full-window captures
fell inside native warm-up. Camera landmarks matched and the floor
activity failed the match. The two timings establish no visibility
speedup. Both native tests restored every changed texture.

One temporary jump cue expired before its cleanup command. The command
added one assertion in Blizzard's local script handler. The corrected
cleanup handled an absent cue and the next two pairs completed without
adding errors. The subsequent normal reload had zero session errors.
[Render timing and observer cleanup](validation/forever-idle-followup-2026-11-24.json#dormantTriangleTimingAndDiagnosticCleanup).

Two bounded jump pairs recorded native falling edges about 180 seconds
apart per pair with no focus changes or Lua errors.
[Native readings and receipts](validation/forever-idle-followup-2026-11-24.json#foreverIdleNamedPassesAndDormantTriangleParity).

### Reloaded Forever stack average

Forever averaged **164.40 FPS over 12 readings** after the shared
cooldown patch reload. Both Flux addons were loaded and the Lua error
count was zero. Legacy profiling was off. The camera landmarks matched
and the floor changed within the loaded window. The fresh disabled leg
was stopped at preflight, so the readings leave the current paired gap
open.

Three post-reload native falls were 180.012 and 179.853 seconds apart.
The post-reload chat field blocked the earlier slot through readiness.
Repeated observer cleanup with both observers absent produced no errors.
[Readings and restoration receipts](validation/forever-idle-followup-2026-11-24.json#currentReloadedIdleFpsReadings).

### Fixed-position Forever stack trial

The first loaded/disabled trial used the current character's scoped
flags, normal stock reloads, and eight readings per arm. The loaded
mean was **156.08 FPS** and the disabled mean was **184.49 FPS**.
Native position, facing, zoom, graphics, profile state, and the
other 24 loaded addons matched. The six screenshot comparisons
passed for camera landmarks and failed for floor activity.

The predeclared full-window host guard also rejected the pair.
The loaded arm had a 261.51 ms polling gap 5.70 seconds before the
steady sample, above the 150 ms limit. Neither foreground owner
changed. During the steady windows the longest gaps were 112.63
and 110.76 ms. The exploratory clock-aligned subset contains six
CPU and six GPU intervals per arm. The two FPS means are descriptive.
No randomized inference was run. Preserve this exclusion and
validate a prospective collection change before additional pairs.

Both addons were restored and loaded with zero Lua errors and
profiling off. The five saved scoped flag files matched their
original target entries. The delayed Lua reload was blocked by
the client. The actual trial used the ordinary stock reload and
resolved the hidden empty chat field before native arming.

The prospective monitor separates 50 ms focus checks from GPU counter
collection. A read-only 20-second check with Forever naturally in
the background retained 21 CPU/GPU samples and 322 focus checks.
The longest focus gap was 64.32 ms. This establishes collector
coverage for that preflight. Future timing pairs need fresh native
measurements and their own guards.

A later window-only capture held the same background focus and input
timestamp throughout capture. The frame shows Ironforge, so the next
pair needs a fresh reference view. The chat probe's input guard stopped
the following attempt when the desktop witness changed. Forever was
then foreground with current input. The probe command was never sent,
and this attempt supplied no FPS samples.

The next attempt verified a new Feralas scene and opened and filled an
empty chat box in the background. The Windows input witness held through
the insert. It changed before the validation capture and submission.
An intermediate capture showed the unsent diagnostic. The final capture
confirmed that the chat box was closed. The test changed no addon settings
and recorded no matched FPS or jump.
[Background probe receipts](validation/forever-idle-followup-2026-11-24.json#naturalBackgroundProbeAttempt).

[Timing, GPU and restoration receipts](validation/forever-idle-followup-2026-11-24.json#fixedViewScopedStackPairPilot).

### Dormant border rectangle timing

Forever's shared Flux Lua ticker had zero subscribers and zero ticks
over nine seconds in the Stormwind portal room. Its range sweep was
parked. The native chat layout was configured, and the legacy
position-manager function that enables the one-second chat watcher
was absent.

A four-arm native timing alternated current render, hidden, hidden,
and current render. Each arm warmed for two seconds then measured
six seconds of frame elapsed time. The exact cohort included 133
unprotected, alpha-zero rectangles. The test left all 710 separately
counted triangle regions alone. Forever remained foreground while
the desktop was idle. Both fixed camera regions matched and the
transaction restored all 133 touched regions.

The first two current-render arms averaged 6.09 ms per frame, and
the hidden arms averaged 6.38 ms. The reversed run averaged 6.15 ms
with the ordinary renderer and 5.97 ms with the regions hidden.
The reversal also matched the camera and verified all 266 restores.
The two orders gave opposite effects, leaving visibility parking
without a repeatable saving. A separate Classic chat
proposal reduced redundant metadata assignments in the desktop
replay, while CPU time increased in all twenty paired blocks.
Neither replayed chat arm made native geometry writes.
[Timing, restoration and work checks](validation/forever-idle-followup-2026-11-24.json#dormantBorderTiming).

Forever's built-in profiler reported a mean of 0.0834 ms per
recent tick for FluxUI, 0.1554 ms for all addons and 5.8938 ms for
the entire application. These are eight recent-average snapshots
from the restored foreground room with legacy script profiling off.
The observed background FPS gap comes from a separate matched
comparison.
[Pinned profiler metrics](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnProfilerDocumentation.lua#L40-L85)
and [recent metric definition](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnProfilerConstantsDocumentation.lua#L24-L27).

The first background Space pair restored the prior app and produced
19 native falling samples. A later guard cut a Space pair short and
Forever stayed foreground. A separately attested foreground attempt
produced 20 falling samples without changing focus. The read-only
coordinator recorded two eligibility slots three minutes apart.
Regular jump delivery remains open.

### Gamepad Info strip recovery

The two-second Info recovery used to write both gamepad strip
anchors every time it ran. The bottom point belongs to the
rightmost grid or trinket menu. The top can follow a different
grid for height. The shared point check now accepts that independent
top owner and retains both points when their public readback matches.
Explicit placement and drift repair keep the original anchor writes.
Sizing, stat refresh, controls and mode detection keep their existing
paths.

Across 31 settled polls, the exact replay reduced 93 anchor calls to
zero and kept all 62 dimension writes. It passed 268 checks on each of
Lua 5.1 and 5.4, including controller-to-keyboard mode changes,
unavailable geometry, and a different top owner. All five installed
files match. Forever reported the standard HUD in the current room.
The normal reload after the source change confirmed both addons
loaded, the standard HUD active, and zero Lua errors.
Physical controller use, active layout changes and combat taint
remain in native acceptance.
[Source and receipts](validation/forever-idle-followup-2026-11-24.json#gamepadInfoRecovery).

### Gamepad Info strip authored size recovery

During periodic gamepad strip recovery, the Info strip now checks its
public authored width and height before writing them again. Matching
visible rectangles are insufficient because anchors can override the
rectangle dimensions. Changed, unavailable and opaque reads retain the
original setter path. Explicit placement retains its original order.

The exact paired replay eliminated all 62 width and height writes over
31 settled modeled polls. Each Lua version passed 46 checks. The five
installed files match. Native gamepad and combat validation remain open.
[Info strip source](../StatusBars/FluxInfoFrame.lua),
[paired replay receipts](validation/forever-idle-followup-2026-11-24.json#infoGamepadRecoveryAuthoredDimensions).

### Settled map ownership and tile coverage

Both native maps showed the same map and art IDs in the Stormwind
portal room. Each had twelve active detail tiles. Both backdrop
frames were shown and had no public atlas or file texture.
The first timing probe stopped at snapshot acquisition. A narrower
detail probe verified the loaded tile owners and alpha inheritance.
It stopped at the viewport coverage check. Both probes made zero
alpha writes and cleared their temporary state.

A read-only tile inspection hit an unsupported effective-alpha
getter on the texture. The capability check identified the missing
method. The revised probe used the detail frame's effective alpha
and verified all twelve Battlefield textures inherit it.
The hosted tile geometry remains insufficient to establish full
replacement of the Battlefield underlay.
[Raw native receipts](validation/forever-idle-followup-2026-11-24.json#settledMapOwnership).

The prior capture has one hosted tile rectangle and twelve
tiles per canvas. Interior-only masking still requires all
tile rectangles, clip bounds and visible pixel coverage.
The native texture pool hides and clears anchors on release.
Tile acquisition sets the texture, anchors, layer and shown
state. An alpha change can therefore survive reuse.
[Pinned texture pool reset](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_SharedXMLBase/Pools.lua#L519-L542).
[Pinned native tile rebuild](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_MapCanvas/Blizzard_MapCanvasDetailLayer.lua#L46-L88).

### Live jump readiness cue

The temporary cue decoded two exact foreground Forever captures.
Both images reported all six readiness flags and the native counter
advanced. An initial two-slot runner exited before establishing
readiness when its calibration path was lost during setup.

The corrected one-slot run captured fresh readiness and sent one
Space pair 3.92 seconds after the scheduled slot. Forever recorded
the falling transition and cleared AFK. Focus stayed on the same
window. The cue was removed after the test with script profiling
off and zero Lua errors. A repeated three-minute trial and
background cue calibration remain open.
[Capture and input receipts](validation/forever-idle-followup-2026-11-24.json#liveJumpReadiness).

### Shared action-slot lookup

The action-bar paint pass now reuses the live slot it already read
when deciding whether a host has an action. The existing indexed
slot order, native attribute fallback, parked hosts, compiled faces,
and assisted actions still follow the same branches. The native
usability events use this lane independently of the shared ticker.

Across twelve replayed event batches in each client model, main
bars went from 924 to 696 resolver calls. The mixed bar model went
from 1,056 to 804 resolver calls and from 84 to 60 native attribute
reads. Requests, paint passes and final icon writes matched. Lua
5.1 and 5.4 each passed 740 assertions using the installed source.
All five installation paths resolve to the same candidate bytes.
The full desktop run passed all 1,284 syntax checks and 570
tests. The same 16 tests failed as in the dated checkpoint.

The loaded Forever baseline averaged **162.68 FPS over 20 readings**
in the foreground portal room. A concurrent 20-second counter
observed zero action-bar lane passes. This leaves the indoor stack
gap open. The corrected native readback called the unindexed
empty-slot getter once and returned false. The initial diagnostic
stub failed to return an explicit nil and generated two test errors.
The cleanup reload verified both Flux addons loaded, the cue gone,
script profiling off, and zero Lua errors. Native active bar and
combat taint coverage remains pending.
[Source receipts and raw samples](validation/forever-idle-followup-2026-11-24.json#actionSlotReader).

### Repeated three-minute jumps

A fresh foreground cue verified both scheduled slots exactly
180 seconds apart. Each Space pair was sent within its three-second
visual witness lifetime. The actual Space-down interval was
179.653954 seconds. Forever recorded two falling edges separated
by 179.663 seconds. Both exact-window input receipts retained
foreground ownership and detected no external race. The cleanup
confirmed no remaining cue and zero Lua errors.

The runner checks the witness deadline at the final input guard
and requires the sampled focus and last-input stamp to match.
The timer uses elapsed host time, with UTC labels retained in
receipts. An inconclusive one-shot receipt stops the trial.
This repeated test used only the naturally foreground mode.
A separate background runner passed eight offline input and restore
cases and the PowerShell receipt checks. The last host observation
still had Forever foreground. Native background calibration,
delivery, and restoration remain open.
[Cadence and cleanup receipts](validation/forever-idle-followup-2026-11-24.json#repeatedJumpCadence).

A fresh foreground cue later recorded both scheduled jumps
again. The Space-down interval was **179.964795 seconds**.
Forever's two falling edges were **179.937 seconds** apart.
Both Windows receipts kept foreground ownership and reported
no input race. The cue was removed with script profiling off
and zero Lua errors.

The archived target-window message experiment on 1.60.1.70938
reported 40 Space submissions, zero falling edges over 83
native reads and no height change over 87 further reads. The
current pinned Forever XML establishes the JUMP binding, with
compiled input restrictions unverified. The live background
path requires a usable background capture and Windows to
grant the authorized temporary activation.
[Repeat cue receipts](validation/forever-idle-followup-2026-11-24.json#repeatForegroundCadence).
[Forever jump binding](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_FrameXML/Bindings_Camelot.xml#L51-L57).
[Windows activation rules](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-setforegroundwindow#remarks).

### Player portrait model alpha timing

Two alternating orders timed the owned player model with its
authored alpha of one and with only its model alpha set to zero.
The model stayed shown with its animation, camera, border and
hidden 2D fallback in their original states. A first readiness
query ran while its chat box was still open. Deferring the query
until the chat closed verified the exact model, file 119159.

| Order | Normal mean frame time | Alpha-zero mean frame time | Difference |
| --- | ---: | ---: | ---: |
| ABBA | 6.322 ms | 6.262 ms | 0.059 ms |
| BAAB | 6.916 ms | 6.525 ms | 0.390 ms |

Each state mean divides the elapsed time by the total frames
across its two arms. Both host sidecars kept exact foreground
ownership and stable input. Fixed camera landmarks passed. One
reverse-order floor region failed its raster guard while other
players moved through the room. The two adjacent pairs inside
each order gave opposite signs. The result leaves the visible
portrait contribution unresolved. Alpha zero also leaves any
internal model work outside this measurement's scope.

The native journals restored all three alpha writes, with zero
pending restorations. Both diagnostic roots were cleared.
Forever confirmed the visible portrait at alpha one, both
addons loaded, script profiling off and zero Lua errors.
[Timing and restoration receipts](validation/forever-idle-followup-2026-11-24.json#playerPortraitModelAlpha).
[Pinned Forever model API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleModelAPIDocumentation.lua).

### FluxBorder paint overhead and visible draw coverage

FluxBorder now reuses its existing ordered edge list when recoloring a
border. Its artwork selector also drops an unused thickness lookup.
Native color writes, artwork selection, anchors and the public thickness
method keep their existing behavior. In a 32-piece style transition, the
lookup counts went from 36 to 4 for thickness and from 75 to 43 for
border type. Both Lua versions passed 209 paired checks. The recolor replay
eliminated its temporary table allocation. All five installed Lua files
match. [FluxBorder source](../FluxBorder.lua),
[paired source and replay receipts](validation/forever-idle-followup-2026-11-24.json#fluxBorderPaintReuse).

The earlier native tests exercised direct background fills, transparent
rectangles and transparent triangles. The early visible edge probe stopped
before changing a draw layer. The connected border can move its visible
replacement edges and seams onto separate canvases when it suppresses
the originals. The staged read-only census classifies both and counts
mixed, protected and unreadable layers outside its eligible cohort. It
passed 350 desktop checks in each Lua version. A complete visible timing
needs to account for both owners.
Forever was initially minimized. The subsequent drawable state still had
recent Windows input and supplied no timing samples.
[Connected fragment renderer](../Core/BorderJunctions.lua).

### FluxBorder paint owner allocation

Reparenting a border container needs a snapshot of the registered textures
and their paint records before it updates the owner index. FluxBorder now
keeps those pairs in one list and reuses a local indexing function. The
previous owner order, exact record identities, empty lists and nested
refresh behavior remain covered.

The paired replay passed 395 checks on both Lua versions. For 5,120
modeled warm reindexes, Lua 5.4 heap growth with collection paused fell
from 2,488.78 to 928.78 KiB. The replay kept all 10,240 parent reads and
matched the repaint and ownership traces. The change applies to indexing
on registration or reparenting. Native FPS remains unmeasured.
[FluxBorder source](../FluxBorder.lua),
[paired replay receipts](validation/forever-idle-followup-2026-11-24.json#fluxBorderPaintOwnerAllocation).

### Reported late Forever FPS drop

The user reported substantially lower FPS. A read-only Feathermoon
capture showed 94 and 95 FPS on the two independently sampled overlays.
Earlier screenshots of a nearby pose showed 112 and 114 FPS, followed
by 64 FPS when the AFK badge appeared. Those earlier captures predate
the recent border indexing and Info size edits. The later camera differs.
A subsequent capture showed 159 and 160 FPS with the Flux HUD visible,
after LayerSwap reported a move and the camera changed again.

Later read-only captures showed 140 FPS at the Darnassus entrance bridge
and 106 FPS in the Trades view. The saved addon selection changed between
captures, with FluxUI enabled both times and FluxLogistics enabled for the
second capture. Both FPS readings came from Flux Info. Forever naturally
held focus and no test input was sent. The scene and selection differences
preclude a timed comparison or attribution to an addon.

The next background capture showed the temple moonwell view. A currency
tooltip covered part of Flux Info, the independent FPS meter remained
absent, and the archived chat detector rejected the new layout offline.
The client was drawable and held stable background focus through the
capture. No command or jump was sent in that scene.

The optional background screenshot decoder recovered the archived
FPSLatencyBar readings and rejected the new captures with the meter absent.
Its first live read also returned no independent meter. In that later
moonwell screenshot, Flux Info showed 145 FPS and the camera had changed.
Forever's pinned `TOGGLEFPS` binding also provides a Blizzard display
independent of both Flux addons. Calibrate an independent display if
using screenshots for spot checks. Keep collecting finite native
samples or actual rendered frame counts for each timed mean.
[Forever FPS binding](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_FrameXML/Bindings_Camelot.xml#L1302-L1304).

The 20-second process observation completed in the background with
185 focus checks and no foreground changes. Forever used an average of
2.52 logical cores and 74.22 percent of its stable 3D engine. These
occupancy readings supply no timed FPS arm or cause attribution. The
scoped check found no lingering validation or graphics capture process.
The saved settings showed VSync, background FPS limiting and target FPS
disabled. Current live profiler state still needs readback.

The dated archive comparison covered 698 production Lua paths and 40 XML
and TOC files. Four new one-second recovery paths replace faster checks.
The gamepad strip size work is outside the observed Standard HUD route.
The screen and static results leave the cause open.

After the user asked for native probes again, the background window
showed single Flux Info readings of 87 and 166 FPS in the overhead
moonwell view. Nearby actors, tooltip state and host validation activity
differed. The chat guard initially refused the changing backdrop. A
smaller chat-layout fingerprint verified a closed box and a targeted
open produced a visibly blank edit box. The later input guard stopped
before any text was inserted. A later capture confirmed the chat box was
closed and the view had moved to the Temple steps. No cleanup key was sent.

Two later background captures at similar Temple steps framing showed
single Flux Info readings of 162 and 88 FPS with different nearby activity
and tooltip state. The full chat surface witness accepted both closed
captures and rejected open chat, drafts, overlays and changed geometry in
17 offline checks. The live reviewed worker held before input when no
stable inactive interval developed. No timer or addon change was made.

The latest saved selection enabled both Flux addons and six other addons.
The installed FluxLogistics manifest requires FluxUI. For attribution use
both loaded, FluxUI alone, and both disabled with the other flags fixed.
Verify the live flags and profiler before changing addon state.

The preloaded background chat worker later emitted its unique local
marker and verified the result in the game. Further readbacks confirmed
script profiling and the foreground, background, and target FPS switches
were all off. FluxLogistics reported fully loaded and the Flux HUD was
visible. Chat closed after each command with the background witness
retained at its brackets.

At the Temple steps, eight native `GetFramerate()` readings averaged
**175.9 FPS** with both Flux addons loaded. The one-second samples ran
after the longer draft was verified across two overlapping captures.
Nearby actors were moving, the player was Away, and the desktop suite
was still running. A same-spot disabled arm and FluxBorder attribution
remain open.

The same experience tooltip was visible on both a lower FPS screenshot
and the later 193 FPS transport screenshot. The tooltip alone does not
explain the drop. Hold tooltip state fixed across the timed arms.

After a background reload and completion of the desktop suite, eight
four-second readings averaged 170.6 FPS with both addons enabled. The
FluxUI-only reload averaged 186.3 FPS with the same camera, HUD, and
tooltip. Native readback confirmed that FluxLogistics was unloaded.
Other saved addon entries matched. Nearby activity varied between arms.

The stock UI averaged 225.6 FPS with both disabled. After restoration,
both loaded averaged 180.8 FPS. The combined mean of the two loaded
arms was 175.7 FPS, 50.0 FPS below the disabled run. The camera and
character stayed at the Temple steps with the game in the background.
Other addon flags matched. The stock HUD had native meter panels and
no Flux experience tooltip. Nearby activity varied. This measures
the whole stack's effect in this view. The FluxBorder share and the
separate effects of drawing and Lua callbacks remain open.

The original character selection matched byte for byte after saving
through stock background chat. Forever resumed the Flux HUD and the
client reported FluxLogistics fully loaded. The comparison used eight
native FPS readings per arm, four seconds apart. The desktop validation
suite had already finished before the first timed arm.

The live jump readback confirmed Space was bound to JUMP and speed was
zero. Initial attempts expired before activation. A fresh reviewed
Temple steps view passed the guards and reached Windows at 23:16 UTC.
Windows declined the optional activation. Foreground stayed with the
same window and no Space pair was sent.

Both Flux addons reported character enable state 2 before the test.
The default scope also returned 2 for each. The stock chat classifier
passed 13 offline cases. The Temple scene used fresh, observed stock
editor pixels to verify the samples and restore both addons.

The earlier short chat calibration stopped at the foreground or idle
guard before sending input. A 34-second check during that phase saw no
eligible interval, and Forever was minimized at the next live gate.
The later staged readbacks and reloads above used a drawable client.
[Read-only evidence](validation/forever-idle-followup-2026-11-24.json#reportedCurrentFpsDrop).

### Border queue and chat URL work

The junction flush now reuses the existing weak-key metatable and
retains an empty paint queue. Thirty-one quiet invalidations dropped
from 124 to 31 queue and metatable allocations. A real paint pass
dropped from four to two. Both Lua engines passed 153 paired checks
covering paint, combat recovery, and reentrant invalidations.
The maintained structural and shadow fixtures also passed. In the
earlier live sample this path ran zero to five times per 20 seconds.

Every accepted chat URL has a literal period. Ordinary no-period
messages now take one literal search instead of ten. A period-bearing
line gains the initial search. URL candidates also skip allocation of
the escape-pattern table. Lua 5.1 and 5.4 each passed 16,268 comparisons
covering the 14 filter registrations, preference state, secret messages,
escapes, duplicate URLs, and returned arguments. The maintained chat
layout and startup checks passed.

The five installed copies of both files match. Forever reloaded in the
background and returned to the Temple steps with the camera and HUD in
the same place. Native performance, protected combat, and interaction
checks remain open.

After restoring the addons, the fast-skip total stayed at 20 across
27 seconds. The built-in ten-second audit counted zero junction
checks, solves, alignments, geometry reads, full requests, private
alpha writes and private color writes. This settles the callback
observation for the sampled scene. Visible border drawing stays open.
A narrower alpha control using the renderer's owned junction textures
passed 34 checks on each Lua engine. It has yet to run in game.

The preceding watched-unit desktop run passed all 1,284 syntax checks.
Its 15 known failures repeated. Of six test timeouts, three passed
on later attempts. Three still timed out in the separate retries.
[Border Lua](../Core/BorderJunctions.lua),
[chat Lua](../Other/FluxChatCopyPaste.lua),
[structured validation](validation/forever-idle-followup-2026-11-24.json#directBorderQueueAndChatUrl).

### Consumable count-only options

The inventory pulse listener now reuses the existing carried-snapshot
query for known canonical providers. The backend reads and zero-count
reconciliation retain their behavior. Any replaced provider receives
its own options table with the original keys. In 120 modeled count-only
pulses, both engines made the same 360 snapshot reads and skipped 360
temporary options tables. Both engines passed 3,091 focused checks
and produced identical output on six adjacent invocations.

The five installed Lua copies match. This edit followed the timed
Forever comparison. The background reload returned to the same
Temple view, and BugTabs reported an empty error table for the new
session. Native bag changes, FPS and taint checks remain open.
[Consumable Lua](../Inventory/FluxConsumableBest/FluxConsumableBest.lua),
[structured validation](validation/forever-idle-followup-2026-11-24.json#directConsumableCountOptions).

### Perpendicular border ownership and minimap indicators

During a mesh rebuild the solver can skip three paint-ownership walks
when both perpendicular segments have empty cut arrays. The existing
horizontal, vertical, horizontal order remains for mixed ownership.
The two Lua versions produced identical solver results. A modeled
twenty-cluster HUD rebuild dropped from 4,080 to 3,000 walks in both
styles. The structural and cap geometry regressions passed.

The minimap now reuses the same placement helper for indicator
refreshes. The replay kept all 800 native setter trace entries and
used one helper instead of 200 over 200 eligible refreshes. Existing
combat and Edit Mode paths retain their behavior. The separate
indicator and mail fixtures passed.

Both files match across the five installed clients. The work
reductions apply to rebuilds and indicator events. Native FPS and
combat taint remain open for the changed paths.
[Border Lua](../Core/BorderJunctions.lua), [minimap Lua](../Minimap/FluxMinimap.lua).

### Perpendicular border metadata compatibility

The broader desktop run found that the empty-cut shortcut changed
the metadata read order on segment proxies. A proxy that returns nil
for its empty cut list also raised a length error. The installed
solver restores the horizontal, vertical, horizontal ownership
reads. It matches the pre-shortcut checkpoint, which includes the
previous queue allocation improvements.

Both Lua engines passed the complete 313-check solver fixture.
The 14 metadata callbacks and the 280-operation proxy trace match.
The ordinary junction, private paint and regional drawing fixtures
also passed. All five installed files match. The separate read-only
straight-border census was rebased on the repaired source and passed
150 assertions on each engine. Native frame time and pixels remain
open.
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#perpendicularBorderMetadataRepair).

### Visible Forever junction census

The Temple steps view returned after the world refresh. Forever
reported 5,064 committed triangle records before the diagnostic
reload. The subsequent one-shot census found 821 registered source
pieces, 3,775 exact owned junction textures and 609 visible textures
with positive readable alpha. All 609 met the nonfallback alpha test
preconditions. The restock reminder frame had not been created in
this scene. The objective tracker viewport existed, and BugTabs
reported an empty session error table after the census. The texture
count does not measure the draw cost.
[Native receipts](validation/forever-idle-followup-2026-11-24.json#restoredBorderIdleAudit).

The timed 609-texture group covers junction sprites. Ordinary clipped
rectangles and caps occupy separate pools. The staged
`/fluxborders normalrectcount` probe checks exact pool membership,
visibility, enabled draw layer and public alpha for those textures.
Both Lua engines passed 201 desktop assertions. A native count and
frame-time comparison remain open.
[Source record](validation/forever-idle-followup-2026-11-24.json#ordinaryBorderRectangleCensus).

The background timing then alternated normal alpha and zero alpha for
all 609 eligible textures in both orders. Frame time fell by 0.306 ms
in ABBA and 0.191 ms in BAAB. Pooling elapsed time and counted frames
gave 5.518 ms per frame with normal alpha and 5.271 ms masked, or
181.2 and 189.7 FPS. Each trial verified its own renderer generation,
scene, and all original alphas. Both left zero pending restores.

This measures the visible cohort's compositing contribution in the
observed scene. Active Lua layout and other border draw layers remain
outside this control. The separate rounded-corner underlay candidate
had zero directly eligible unsplit pairs in both runs. A split
operation count of three on the first run requires separate coverage.
The temporary code was removed. The cleaned Lua and original addon
selection matched their checkpoints. After the cleanup reload, BugTabs
reported an empty error table. The both-loaded client averaged 193.6
FPS across eight readings at the same camera position. There was no
disabled arm for this post-cleanup sample.
[Timing receipts](validation/forever-idle-followup-2026-11-24.json#visibleJunctionDrawTiming).

An off-tree draw candidate combines adjacent convex pairs that share
one paint source and one affine UV field. Both Lua engines matched
11,920 modeled triangles across 120 split-tile scenes. The modeled
region count fell from 8,560 to 7,890. The native read-only census
ran after a single-file copy during a mirror delay. It reported 821
sources, 3,775 entries, 1,395 slots, 609 visible textures, 51 operations
and 23 positive pairs, all split. The mirror restored the source on
disk, and the next world reload unloaded the census. The determinant
comparison accepted rounded UV mismatches in both Lua engines. An
exact axis-aligned check retained 225 of 745 modeled pairs across 150
scenes. Native seam pixels and actual merge FPS remain unmeasured.
[Candidate evidence](validation/forever-idle-followup-2026-11-24.json#affineJunctionPairCandidate).

### Uncut straight border fragments

The regional renderer splits untouched straight sources at tile
boundaries. In 120 shifted fixture scenes, 120 complete sources took
500 normal fragments. Keeping those originals could remove 380 of the
3,270 modeled normal regions. These are fixture counts.

The staged read-only Forever census checks complete contiguous
coverage against the original source. It reads native material,
opacity, positions, UVs, and same-layer sibling overlap. Both Lua
engines passed 57 assertions. A later join can clip only one tile
of a longer source. In the incremental replay, a perpendicular
neighbor moved into contact with a 3,200-pixel straight edge. The
naive original-only path hid the long edge and had no fragment
covering its unchanged far end. The installed renderer retained
coverage with both tested styles. Reconcile the entire source
footprint before switching representations. Native coverage and
seam pixels remain open.

An off-tree private-leader prototype keeps the original suppressed
and draws the full span through one existing owned field. It
restores the covered tile fields before the first ordinary regional
update. Across two styles, each Lua engine passed 16,246 geometry
and ownership checks. The long source used one visible field in
the settled prototype and retained all 50 pooled identities. The
modeled first contact restored 52 hidden fields across eligible
spans. An injected leader offset kept the original 50-field path.
A same-tile merge found zero opportunities among the 3,270
modeled normal regions. Native coverage, seam pixels and transition
time remain unmeasured.

The updated read-only census keeps the original broad count and also
applies the prototype's stricter preflight independently. It reports
potential saved regions after checking the private leader and complete
source coverage. Unrelated siblings in the same layer and sublayer
block this stricter count. Each Lua engine passed 150 assertions.
The expanded leader's live geometry and pixels require a native test.
[Census and modeled counts](validation/forever-idle-followup-2026-11-24.json#uncutStraightBorderCensus).

### Forever objective-tracker timing preparation

The single-file tracker diagnostic was overwritten by the existing
mirror during reload. The first readiness command reached a missing
handler and BugTabs captured the probe error. A timestamped retry
confirmed that the mirror replaced the temporary file within 1.21
seconds. The registered startup conditions passed both desktop Lua
replays. The later mirror-synchronized reload reached the loading
screen. Physical input resumed before the world readiness readback.
The checkpointed tracker source was restored across all five installs.
At the next idle interval, the handler returned `FOT-READY cohort`.
The tracker roots passed and the descendant alpha census stopped.
No alpha timing arm was started. Future census work needs to identify
the exact descendant and failed predicate before measuring this tree.
A clean background reload unloaded the handler and BugTabs' session
error table was empty afterward.
The prepared read-only descendant diagnostic reports that first failure.
It passed 148 assertions in each Lua engine and awaits native readback.
A second read-only command keeps that original diagnosis and samples
visible members and confirmed hidden subtree boundaries at 0, 0.5 and
1 second. It counts opaque members and visible alpha-inheritance
exceptions separately. Each Lua version passed 194 new assertions and
the 148 existing assertions. No alpha timing has run.
[Native attempts](validation/forever-idle-followup-2026-11-24.json#objectiveTrackerDrawAttempt).

### Standard Info dimension reads

The standard Info HUD consumes the width and height it already reads
to detect layout changes. The vertical layout keeps its own original
fallbacks for missing dimensions. With 31 changing FPS values in the
vertical HUD replay, calls to each frame dimension getter fell from
62 to 31. The replay compared all remaining UI calls and covered
scrolling, missing dimensions, unchanged text, and placement changes.
It passed 2,535 assertions each in Lua 5.1 and 5.4. The existing
horizontal fixture passed 9,733 comparisons in Lua 5.4. The new source
matches across all five installed clients. Eight background Info HUD
readings after the clean reload averaged 173 FPS. That spot check had
no fresh disabled arm. The edit's native FPS impact remains unmeasured.
With the profile preference untouched, the native recent addon
profiler returned 0.168 and 0.200 ms over two 60-tick FluxUI windows.
Forever then disconnected during the realm's announced shutdown.
[Forever profiler metric](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnProfilerConstantsDocumentation.lua).
[Source and replay identities](validation/forever-idle-followup-2026-11-24.json#standardInfoDimensionReads).

### Hover child argument count

The geometric hover fallback now passes one child frame to each
fixed-arity check. With 30 children and no hit, the scan
visits the same children in the same order while the Lua call
argument count across the geometry calls falls from 465 to 30.
With 64 children it falls from 2,080 to 64. Native getters,
parent visibility, and early returns retain the same trace. Each
Lua version passes the 105 maintained cases for each arm and
182 paired checks. All five installed sources match.
[Source and paired receipts](validation/forever-idle-followup-2026-11-24.json#hoverChildArgumentCount).

### Consumable cooldown tuple reuse

The installed consumables Lua now uses the first numeric result from
the original secure item or container cooldown reader when its owner
and identity still match. Table results and replaced providers keep
their previous return and requery behavior. The Chronoboon tooltip
uses the same remaining-time calculation and keeps its positive-time
display threshold.

Across 12 selections of 40 carried items, cooldown reads fell from
960 to 480 on each of the five pinned API models. Bag and buff queries
stayed at 480 each. Each Lua engine passed 100 eligibility assertions
per arm, 48 helper cases and 24 tooltip rows. The five installed
sources match. Native timing and combat acceptance remain open.
[Forever item API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L434-L447)
and [Classic Era container API](https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ContainerDocumentation.lua#L292-L307).
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#consumableCooldownTupleReuse).

### Shared item cooldown closures

The cooldown reader loaded by the TOC and called by the bar and
extra-button painters now shares its three stateless helpers. Its
single per-call provider worker handles the existing success path
directly. Replays kept the provider order, clock reads, all three
return positions, longest-timer rule, tied timer priority, and
opaque and missing-data fallback.

Both Lua engines matched all 22 paired cases. In 100 reads,
temporary cooldown closures fell from 500 to 100. All five installed
files match. This reader runs on item refreshes and cooldown events.
The earlier settled Forever scene had no active extra-button
cooldown watcher, and the live FPS impact remains unmeasured.
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#sharedItemCooldownClosures).

### Shared spell-charge reader

The installed spell adapter now reuses its protected charge-field
callback. It reads the activity flag at the same point as before,
retains that flag when a protected field read fails, and keeps the
same native, tuple and fallback routes.

In 200 modeled Extra Button cooldown paints, distinct reader
functions fell from 600 to one. Both Lua engines retained the 600
charge calls, 400 cooldown calls, 3,600 field reads, 200 paints and
the ready and active results. Each engine also passed 18 focused
cases with table, userdata, opaque and throwing inputs. The modeled
work is tied to cooldown paints. The settled Forever scene had no
active Extra Button cooldown watcher. All five installed files match.
Native FPS remains unmeasured.
[Forever charge data](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellSharedDocumentation.lua#L6-L17).
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#sharedSpellChargeReader).

### Shared timer fallback frame boundary

The local timer fallback used the current queue length after each
callback. A callback could append another wait and spend the same
frame's elapsed time again. The installed Timer Lua processes the
waits queued at the start of the update. Newly queued waits start
counting on the next update.

In both Lua engines, six 50 ms ticker callbacks with 120 ms frames
went from all six in the first frame to one per frame. With 25 ms
frames, a 50 ms ticker now fires on frames 2, 4, 6 and 8. The
inventory queue delivers 24 callbacks over three frames, eight per
frame. Existing siblings and timer error reporting retain their
order. The pinned clients declare native `C_Timer.After` and
`C_Timer.NewTicker`. The measured work was in the compatibility
path. All five installed sources match.
[Timer API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/UITimerDocumentation.lua#L9-L34).
[Source and replay receipts](validation/forever-idle-followup-2026-11-24.json#timerPolyfillFrameBoundary).

### Info HUD tooltip callback reuse

Each Info HUD relayout installed three new tooltip closures on every
row. The installed Lua now shares the three handlers in the original
binding scope. Each one reads the current row when it runs. Script
assignment, width sampling, hover refresh, and the durability
right-click behavior retain their existing order.

Across 100 updates of three vertical rows, the paired replay counted
900 assignments in each version and three distinct callbacks in the
updated source. Horizontal merging, wrapping, opaque values, stale
sources, and synchronous reentry matched. Lua 5.1 and 5.4 each passed
985 checks. Native impact remains unmeasured. The exact source matches
on all five installations.

After the shutdown, Forever dismissed the disconnect notice and tried
normal Reconnect in the background. The other window retained focus
and the physical input stamp matched across each action. The server
returned `BLZ51934200` and the client stayed at login. One check five
minutes later returned the same result.
[Source, replay, and reconnect receipts](validation/forever-idle-followup-2026-11-24.json#infoTooltipCallbackReuse).

### Forever reconnect and ruleset prompt

Five minutes after the second server-unavailable result, the same
verified Forever window accepted one normal Reconnect in the
background. The foreground window and physical input stamp stayed
fixed. The server-information screen advanced to **Choose Your
Gameplay Ruleset**, with Normal, PvP, Roleplay, and Roleplay PvP listed.
The screen gives the chosen ruleset its own player population. The
initial readback did not identify the existing character's ruleset.
The authenticated connection log later tied the measured session to
the prior PvP realm. The pinned selection handler opens a character
roster. One background click on the PvP card exposed the warning
**This ruleset is temporarily unavailable**. The Select button stayed
disabled through the next readback, and the session remained at login.
At 03:11 UTC, one background Cancel and Reconnect returned an enabled
PvP card. The selected card and enabled Select button were verified
before opening the previous roster. The connection log confirmed
district 1 and then error 309. The client reported **No realms are
currently available (WOW51900309)** before showing any characters.
The running Forever build was 1.60.1.71037. Focus and the physical
input stamp matched throughout. The test reached neither the character
roster nor the world.

A second normal Reconnect after the recovery interval showed PvP
enabled and already selected. The first Select attempt stopped
before posting input when the physical input stamp changed.
A fresh readback at natural idle confirmed the same selection.
The retried roster request returned error 309 again at 03:28 UTC.
The background window then dismissed the notice.

Battle.net detected EU build 1.60.1.71091 while the installed
client was 1.60.1.71037. The last-played realm record separately
reported build 70399, as it had in the earlier successful login.
The official launcher displayed Update for the existing EU
installation. The disconnected game exited normally in the background.
Battle.net completed the update at 03:47 UTC. The executable,
active EU manifest and launcher then agreed on 1.60.1.71091.
The two recently repaired Lua files still matched the Retail source.
On the updated client, Battle.net opened Mario-Super's roster.
The verified character entered Darnassus in the background, and a
local readback confirmed build 71091 with script profiling off.
The profile's saved addon selection matched the pre-update hash.
[Patch receipts](validation/forever-idle-followup-2026-11-24.json#foreverOfficialEuPatch).
[Gethe source for build 71091](https://github.com/Gethe/wow-ui-source/commit/c01a87b549bbc19e0f284c1616d18654c91297de).
[Background receipts](validation/forever-idle-followup-2026-11-24.json#foreverReconnectRulesetPrompt).
[Source-pinned ruleset screen](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_GlueXML/Mainline/SuperDistrict.lua#L96-L122).
[Pinned roster navigation](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_GlueXML/Mainline/CharacterSelect/CharacterSelectUtil.lua#L77-L89).

### Forever 71091 same-place FPS comparison

Mario-Super stayed at the Temple of the Moon in Darnassus. Forever
remained visible in the background. The stock sampler read
`GetFramerate()` eight times at two-second intervals with script
profiling off. Each accepted window preserved its foreground and
physical input witness. The measured sequence was original stack,
FluxUI alone, both disabled twice, then FluxUI alone again.

| Addon state | Individual means | Overall mean FPS |
| --- | --- | ---: |
| FluxUI and FluxLogistics | 209.86 | 209.86 |
| FluxUI only | 215.91 and 203.43 | 209.67 |
| Both disabled | 233.76 and 220.33 | 227.05 |

The isolated FluxUI difference was 17.38 FPS, or 7.65% of the
disabled average, in this view. The fixed upper-scene comparison
matched across all arms. Nearby actors and effects varied, including
in the final FluxUI-only arm. The stock meter windows appeared in
the disabled UI. These samples establish a current scene-level
comparison. Individual renderer costs and other views remain open.

Both addons were restored through stock Reload UI. The original
character addon list matched byte for byte and the companion
reported loaded and finished. A subsequent local BugTabs readback
reported zero Lua errors for the restored session. Combat taint
acceptance remains open.
[Raw samples and receipts](validation/forever-idle-followup-2026-11-24.json#forever71091SamePlaceFps).

### Forever 71091 loaded HUD readback

At 07:22 UTC the visible Info counter provided ten whole-FPS readings
over 20.70 seconds. They averaged 170.2 FPS. Forever stayed in the
background and every sample held the same desktop foreground window.
Both fixed stone landmarks matched the first and last world captures
with correlations above 0.9999. The capture process sent no input.

The counter draws its rounded value from GetFramerate. This run
records the loaded scene. The disabled comparison and confirmation
of the newest loaded source generation remain open.
[Source and capture receipts](validation/forever-idle-followup-2026-11-24.json#forever71091ReadOnlyLoadedHudFps).

### Forever 71091 current-source loaded FPS

The background local status check confirmed build 1.60.1.71091
with script profiling off. A normal Reload UI wrote current settings
and returned to the world with the installed production Lua. Both the
pre-reload and post-reload BugTabs checks returned an empty session
error table. FluxLogistics also reported loaded and finished.

The stock GetFramerate sampler averaged 203.18 FPS across eight
readings at two-second intervals. The game window, foreground owner
and physical input stamp held throughout the accepted sample. The
first sampler attempt stayed outside the editor and was discarded.
A fresh packet and a caret move exposed its complete command before
submission.

The addon-disabled arm stopped before the state-change command when
Forever took the foreground. The character addon file matches the
archived original byte for byte, with both addons enabled. The next
background capture verified closed chat and a changed camera view.
A fresh matched comparison and combat taint check remain open.
[Readbacks and exact sources](validation/forever-idle-followup-2026-11-24.json#forever71091CurrentSourceLoadedFps).

### Forever 71091 terrace HUD sample

After the player moved to another Darnassus view, ten read-only
samples of the visible Info counter averaged 164.0 FPS. The same
desktop window remained in the foreground. Two fixed landmarks in
the first and last captures had correlations of 0.99977 and 0.99918.
The readings represent this loaded view before the following Lua files
were reloaded.

A fresh short readiness interval returned a closed editor capture.
Desktop activity resumed before the stock sampler could open chat.
The terrace disabled arm remains open.
[Capture evidence](validation/forever-idle-followup-2026-11-24.json#forever71091TerraceLoadedHudFps).

The terrace cadence run captured a jump and landing at 08:06:55 UTC.
Desktop focus and its physical input stamp held through the Space pair.
The second scheduled check lost the background window witness before
dispatch, so this scene has one verified jump.
[Movement evidence](validation/forever-idle-followup-2026-11-24.json#forever71091TerraceBackgroundJump).

### Forever 71091 background process counters

Windows exposed one 3D engine counter for the exact Forever process.
The first trace stopped on a focus change. A follow-up found Forever
in the foreground. The second trace completed 21 counter timestamps
over 20.25 seconds, with 213 background checks, no game-foreground
observations and two switches between other foreground apps.

The whole process averaged 2.81 logical CPU cores. The tracked 3D
engine averaged 82.88% busy, weighted by elapsed sample time. Fixed
scenery matched at the endpoints. The capture sent no input. These
numbers describe the loaded scene and leave frame timing and the
disabled comparison open.
[Counter samples and scope](validation/forever-idle-followup-2026-11-24.json#forever71091BackgroundProcessCounters).
[Windows counter API](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-counter/).

The later bridge cadence run captured a jump and landing at 08:21:17
UTC with the desktop focus and input stamp held. The next scheduled
dispatch stopped on the background focus check. The two attempts are
recorded independently from the process counter window.
[Movement evidence](validation/forever-idle-followup-2026-11-24.json#forever71091BridgeWalkCadence).

### Forever 71091 FluxBorder idle trace

With both addons restored and the HUD visible, the installed
`/fluxborders idle` diagnostic reported zero solves, panel alignments,
geometry reads, checks, full requests, private alpha writes and private
color writes over ten seconds. The window stayed in the background.
Static compositing time is outside this trace. That work remains a
candidate given the earlier alpha test on visible junction textures.

The live ordinary rectangle census found 126 visible, positive-alpha
rectangles among 392 inspected slots. The straight-span preflight found
zero eligible saves among 580 active sources. The Objective Tracker
visibility census repeated the same counts in all three passes, with
123 visible frames, 208 visible regions and zero unreadable or
parent-alpha-ignoring regions. The tracker layout draft was cleared
when its input witness changed. These counts guide the next paired draw
test. They provide no renderer timing or seam-pixel result.
[Trace and packet identities](validation/forever-idle-followup-2026-11-24.json#forever71091BorderIdleTrace).

The live junction census independently reproduced 609 visible sprites.
It found 23 broad candidate pairs and 19 that met the strict axis-aligned
and native pixel-test admission checks. These 19 are the next candidate
for a one-texture reduction per pair. The count leaves exact seam pixels,
draw order, combat transitions and matched frame time open.
Both temporary sources were restored by hash. A clean reload put
Forever back in its original background world with both addons enabled.
[Junction counts and source hashes](validation/forever-idle-followup-2026-11-24.json#forever71091StrictJunctionCensus).

The next reload used a single-pair, eight-phase pixel witness and a
separate Objective Tracker alpha timing probe. The two temporary files
were restored by hash after that reload. The chat transport stopped
before opening the tracker command when desktop input changed. Pixel
results, tracker draw timing and a cleanup reload still need a stable
background interval. The verified game process remained open with its
window minimized at the final check. The probes had not started.
[Probe identities and scope](validation/forever-idle-followup-2026-11-24.json#forever71091RenderProbePreparation).

The subsequent drawable window showed a different camera angle. The
tracker readiness attempts waited for stable input and sent no command.
The jump worker stopped when Forever was in the foreground. A separate
Lua replay also showed that the existing sorted border signature accepts
a changed paint order. It replayed a reserved overlapping middle field
and two pools sharing a canvas. Both Lua engines passed 60 checks.
Native pixels and draw timing remain open. The exact game was in the
foreground at the last host check. No renderer probe had started.
[Draw-order evidence](validation/forever-idle-followup-2026-11-24.json#borderPoolOrderReplay).

The ordinary-rectangle alpha timing candidate is staged outside
AddOns. It keeps the original census and matte commands and adds
timed ABBA and BAAB arms with exact owned-region rollback. It passed
576 modeled assertions on each Lua engine. The next live readiness
check will read the current ordinary count at 1936×1048. Native
effect size remains open.
[Probe preparation](validation/forever-idle-followup-2026-11-24.json#forever71091OrdinaryRectangleTimingPreparation).

### Forever 71091 resized window smoke

The current Forever process remained PID 51300, game window 13634260.
It was the only running installed client at this preflight. A read-only
background capture at 1936×1048 showed the action bars, Info panel,
player frame, minimap, Objective Tracker and world map in the current
Darnassus view. The frame rate display in a single screenshot is outside
the averaged FPS comparison. The on-disk taint log ended before this
session.

The prior optical command proof was pinned to a 1906×1032 window. It
stopped before opening chat when the player resized the actual client.
The updated readiness path uses a current 1936×1048 capture under the
same process, focus and physical input witness. Live Lua error counts,
combat and the renderer timings still require native results.
Two later background captures showed the Info stats, action bar and
the standard Conjure Mana Jade action tooltip. The visual captures
establish those elements rendered in the current session.
The client log records a UI shutdown and timer reset at 06:37 UTC,
after the temporary renderer source files were restored and before
these world captures. The next renderer run needs fresh probe
readiness. The live BugTabs error table has no saved-history bridge.
A later background readback preflight found no quiet interval and
sent no input.
After a user-confirmed pause, the background readback again stopped
before opening chat. A separate 22-second Windows witness audit
recorded 32 valid status samples with a longest idle reading of 2.625
seconds. The user received an optional local readback that reports
the build and aggregate count only.
[Capture evidence](validation/forever-idle-followup-2026-11-24.json#forever71091ResizedWindowSmoke).

### Forever 71091 background jump interval

Two window-targeted Space pairs produced jumps 180.101 seconds apart.
Both captures show camera movement over fixed world landmarks and a
return to the standing view. The desktop foreground stayed on the same
other app and the physical input stamp stayed unchanged. The two-jump
test ended after its second jump. The first two attempts each completed
one jump and stopped before the second, first on changing scene pixels
and then when scene capture ran past its deadline.
The next run repeated the result with two verified jumps 180.162 seconds
apart. The desktop focus and physical input stamp stayed unchanged.
A run at 1936×1048 verified a jump and landing at 06:44:37 UTC with
desktop focus and the physical input stamp unchanged. The second
preflight stopped on changed scene pixels as nearby characters moved
through the courtyard. The fixed landmarks and closed chat remained
visible. Two readback waits found no inactive background interval and
sent no command. The two earlier completed intervals remain the
measured cadence.

A second resized run verified a jump at 06:56:03 UTC. Four landmarks
moved 19–25 pixels early and 52–63 pixels later, then returned to within
two pixels of the initial view. Desktop focus stayed in the same
application while the physical activity stamp changed. The next arm
stopped on the first raw terrain pixel as lighting changed. Comparing
two fixed stone patches gave correlations of at least 0.9317 on all
five same-view proofs. Four-pixel shifts and actual airborne frames
fell below 0.80. The next native attempt held before any input when
the background window check failed.

After Forever returned to the background, the same two-stone check
verified both scheduled jumps at 1936×1048. The two Space keydowns
were 180.026 seconds apart. The original desktop focus stayed on the
same window and chat stayed closed. Both captures showed an airborne
pose and landing, with four landmark offsets returning to zero.
[Interval and movement receipts](validation/forever-idle-followup-2026-11-24.json#forever71091BackgroundJumpInterval).

### Hidden Info strip position recovery

The installed Info panel now starts its position recovery only while
the action strip is visible. The frame's existing show and hide hooks
start and stop both recovery implementations. The two-second interval,
drift repair and placement changes use their existing paths. When the
client withholds visibility, the placement check keeps recovery active.

The checkpointed Lua failed the new hidden-driver assertion in Lua 5.1
and 5.4. The candidate passed the same checks for explicit and inherited
hiding, reopening, combat gates and the fallback frame driver. The
existing visible-strip check still recorded 20 stat and PvP refreshes
over 20 polls. A hidden strip now has zero active recovery callbacks in
both models. Native FPS and combat acceptance remain open.
Forever returned to the world after loading the verified Info source.
Its explicit and inherited visibility transitions remain to be checked
in the client.
[Source and test receipts](validation/forever-idle-followup-2026-11-24.json#infoPositionVisibility).

### Health loss range callback reuse

The installed health-loss overlay reuses the same protected callback
when it reads and sets a unit's health range. The immediate update and
delayed secret-value catch-up retain the existing provider order and
error handling. In both Lua engines, 1,001 protected calls in the
combined replay used one callback identity instead of 1,001.
The vertical health, unit identity and prediction suites passed.
Both updated Lua sources match all five installations.
Native combat and timing remain open.
[Source and test receipts](validation/forever-idle-followup-2026-11-24.json#healthLossRangeCallbackReuse).

An off-tree Classic and vertical animation replay checked two
alternatives for the fixed gap anchors. Authoritative readback reduced
183 writes to three over 60 animated frames and added 180 geometry
reads. Each Lua engine passed 804 checks. The isolated Lua timings
added 1.29–2.67 µs per tick. A private placement cache missed an
external anchor change on the same texture. Native geometry cost
remains unmeasured, so the existing repair path stays in use.

### Raid HoT expiry pass

The estimated raid HoT expiry pass now removes expired effects directly.
The code that paints the estimate still computes remaining healing on its
existing schedule. With 24 modeled raid cells holding two effects each,
25 active polls used 1,200 amount calculations instead of 2,400. Both Lua
versions matched 792 paint records through the expiration boundaries and
stopped the ticker after the final effect expired. The maintained lifecycle
fixture passed 580 checks in each Lua version.
[Source and test receipts](validation/forever-idle-followup-2026-11-24.json#raidHotsExpirationWork).

### Recurring nameplate threat poll

The 250 ms threat poll reuses public roster GUID results within one pass
when the captured secure readers and threat methods still match. Target
details and unreadable GUIDs still take their individual paths. Replaced
methods and the single-plate case keep the previous behavior.

With 32 modeled threat-visible plates, the party case fell from 320 to
10 GUID reads per poll and the raid case fell from 2,624 to 82. With mixed
public and unreadable GUIDs, 1,312 unreadable reads were retained and the
total fell from 2,624 to 1,353. Exact paired tests matched ranks, percentages
and tint. Both runtime files match all five installations. Grouped native
timing and taint checks remain open.
[Source and test receipts](validation/forever-idle-followup-2026-11-24.json#nameplateThreatPollBatch).

### Shared threat rank callbacks

The shared rank reader now reuses its payload predicate, row comparator
and protected raw comparison function. One modeled 32-plate raid poll
used one predicate and one comparator in place of 2,560 and 32 distinct
callables. The opaque comparison fixture used one protected callback
in place of 11,608 with the same attempts. Ranks, ties, field access
order and opaque behaviors matched. All five installed files match.
[Source and test receipts](validation/forever-idle-followup-2026-11-24.json#sharedThreatRankCallbacks).

The Consumables exhausted-selection replay confirmed a duplicated
count prefix for two provider models. Reusing only the result of the
first pass selected the wrong item when inventory reliability recovery
changed the provider data or weapon eligibility changed during the
read. A provider-safe optimization needs to account for those changes.
The existing Lua remains in place.
[Fallback evidence](validation/forever-idle-followup-2026-11-24.json#consumableFallbackPrefixBoundary).

### Addon Micro discovery prefix checks

The ten-second minimap discovery scan now checks the first byte before
searching for a known button-name prefix. The exact 360-scan replay
reduced 108,000 literal searches to 36,000, with 36,000 byte reads.
All 72,000 native name reads, discovery results, timer behavior and
button ownership matched in Lua 5.1 and 5.4. Desktop median timing
improved in the Lua 5.1 fixtures and matched in Lua 5.4 at the measured
resolution. Native timing remains open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#addonMicroPrefixPass).

### Info tooltip metric reads

The performance tooltip now queries only FPS and latency when its
own reader is active. Equipment tooltip updates query item level and
GearScore, which can include equipped-item and TacoTip activity.
The existing four-value function and replacement callback calling
convention still apply. Each Lua engine matched 384 tooltip calls.
Thirty performance tooltip renders eliminated 60 equipment reads.
Thirty equipment tooltip renders eliminated 60 FPS and latency reads.
Both Lua sources match across the five installations.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#infoTooltipPairReads).

### Player HUD unit subscriptions

The shared free bag slot counter and the chat Character button now
register three already player-filtered events with the native player
unit filter. The original broad subscriptions remain available if
the filter fails or its return cannot be verified. The global
portrait update and player bag, durability and portrait handlers
retain their existing paths.

Lua 5.1 and 5.4 each passed 314 paired assertions. The confirmed
registration removed 1,080 modeled non-player deliveries. All three
maintained suites passed and both files match across five installs.
Native event delivery, frame time and taint remain open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#playerHudUnitSubscriptions).

### Hidden durability tooltip frame

The Info HUD no longer creates the unused, always-hidden durability
tooltip widget. It also skips the layout calls that only updated that
widget. The visible durability row and its pooled FontString still
call the existing repair tooltip handler.

Ten maintained suites passed, including 9,733 Info layout assertions.
The installed Lua compiles on 5.1 and matches across all five clients.
Native durability interaction and frame time remain open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#hiddenDurabilityTooltipFrame).

### Info HUD overflow render list

The vertical Info HUD now passes its existing private render list to
the item-level and GearScore merge when the row count exceeds its cap.
Seven nine-row refreshes built 7 lists and 63 row records, down from 14
lists and 126 records. The 651 modeled widget calls and 14 stat reads
matched. Scroll and regular three-row output also matched.

The installed source passed 5,861 paired assertions on each Lua
engine, plus 9,733 maintained layout comparisons. The file matches
across all five installations. Live timing remains open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#infoHudOverflowRenderList).

### Closed Consumables settings aura scans

A player aura change previously scanned for the SuperCharged
Chronoboon buff even when the Consumables settings window was closed.
The editor now reads it only while shown. Opening the panel initializes
the same private buff state used by the event handler, so its first
visible transition can refresh the rows.

The exact-source replay used 160 closed player aura notifications and
32 buffs per client model. Aura index reads fell from 5,280 to zero in
each of five models. Both Lua engines passed 23,600 checks, including
reopen, missing provider, combat close, drag and bag update paths. Three
maintained suites passed and all five installed hashes match.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#closedConsumablesEditorAuraScan).

### Nonattackable nameplate level reads

The nameplate level color path now reads the player's level only after
the attackability check passes. Friendly and neutral nonattackable
plates retain their existing colors. The current hostile and opaque
fallbacks keep their original read order.

In a 15-second replay with 32 settled friendly plates, player-level
reads fell from 1,920 to zero. The other 23,552 provider and paint
operations matched. Both Lua engines passed 110,321 paired checks.
All five installed files match. The prior same-scene idle census had
zero active nameplates. Native crowded-scene timing remains open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#nonattackableNameplateLevelReads).

### Settled Trinket cooldown refresh

The two equipped Trinket faces now reuse the already selected live
paint path when their observed equipped IDs match the managed faces.
That path already paints the slot cooldown. Empty, changing and
fallback faces retain the original refresh order.

Twenty settled two-slot notifications used 40 slot cooldown queries
instead of 80 in each scenario and client model. The same number of
equipment ID reads and the same visible timer and tint values were
observed. The paired replay passed 530 assertions on each Lua engine,
and all six maintained Trinket suites passed. The five installed files
match. Native cooldown-event frequency and timing remain open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#trinketSettledCooldownPaint).

### Classic Era Chronoboon preset copy

The Chronoboon preset write now uses the private list already built
for storage. The separate live display list keeps its existing
Chronoboon ordering. Saved item and restock provider order, changed
presets and foreign setter behavior match the paired baseline.

A 60-second Era ticker replay reduced 12 storage list allocations
to zero. With 40 regular entries it also removed 480 copied rows.
Other client models retain their existing feature gate. Both exact
Lua replays passed 415 assertions, seven maintained suites passed,
and all five installed source files match.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#eraChronoboonPresetCopy).

### Paper doll and Swing Timer player events

The Classic paper doll quality module registers player inventory
changes for its existing player-only refresh. The Swing Timer does
the same for player inventory changes and successful player casts.
Each registration keeps its prior broad subscription when the
native filter cannot be confirmed. The Swing Timer's protected
registration and stock swing path retain their original ownership.

Both Lua engines passed 301 paired checks. The successful filter
fixtures removed 1,200 unrelated deliveries and matched player
refreshes. The character, unit-style, cast theme and timer suites
passed. Both Lua sources match across all five installations.
Native delivery and frame time remain open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#paperDollSwingPlayerEvents).
[Pinned Forever spellcast event](https://github.com/Gethe/wow-ui-source/blob/c01a87b549bbc19e0f284c1616d18654c91297de/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L4650-L4660).

### Action charge protected reader

The table-form action charge API now uses one protected callback
for its five field reads. The two calls around cooldown painting
retain their original order, so a provider change during painting
still reaches the second call.

Across 5,700 modeled cooldown paints, the replay removed 11,400
temporary callbacks. Both Lua engines passed 23,066 checks. Seven
maintained suites passed 19,176 checks. The installed Lua matches
across five clients, with native timing still open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#actionChargeProtectedReader).

### Protected health and power bar setters

Modern interpolated status bars reuse their protected range and
value callbacks. Live method lookup, opaque arguments, settlement
and legacy writes follow their original paths. A 5,000-paint replay
eliminated 10,000 temporary callbacks and matched every modeled range,
value and settlement call. Each Lua engine passed 249 paired checks.
Six maintained suites passed, and the Lua matches across five clients.
Native active timing and combat taint remain open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#statusBarProtectedSetterReuse).

### Nameplate health readout protected paint

The nameplate health readout reuses its protected paint callbacks
while retaining method lookup and setter order. In the 20-plate
replay, 40 passes removed 1,600 temporary callbacks. Both arms made
8,000 widget writes and 2,400 protected calls. Each Lua engine
passed 111 checks across 35 cases and nine maintained suites passed.
Native timing in a busy hub remains open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#nameplateHealthPaintCallbacks).

### Native-owned unit aura registration

The native aura container owns incremental updates while attached.
Its Flux unit-frame handler already skipped those updates, so the
frame now leaves that subscription to the container. The legacy
registration returns when control returns to the legacy renderer.
Retarget, focus, combat and option changes keep their existing paths.

The exact replay removed 1,501 duplicate addon deliveries per
native scenario and retained the required legacy delivery. Lua 5.1
and 5.4 each passed 284 assertions. Six maintained suites passed
56,975 checks. Native timing and combat taint remain open.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#nativeOwnedUnitAuraEvent).
[Pinned Forever native aura container](https://github.com/Gethe/wow-ui-source/blob/c01a87b549bbc19e0f284c1616d18654c91297de/Interface/AddOns/Blizzard_AuraContainer/Blizzard_AuraContainer.lua#L71-L82).

### Unified status border refresh allocation

The Standard Info recovery can reach the unified status-border
refresh every two seconds. The refresh now reads its two component
references directly. Each eligible call skips one temporary table.
The native point reads and external drift repair remain in the
same order.

Both Lua engines matched 25 paired call traces. Seven maintained
suites passed with matching output. All three updated Lua sources
match across the five installations.
[Source and replay receipt](validation/forever-idle-followup-2026-11-24.json#unifiedStatusBorderComponents).

### Info HUD recurring relayout overhead

The Standard Info panel's FPS row can trigger the vertical layout each
second. Remove two width measurement functions that were allocated during
every relayout and never called. The one-second ticker now calls the
existing update function, which already checks panel visibility.

The exact paired replay used 31 changing FPS readings. Visibility reads
fell from 62 to 31. All 93 stat reads and 1,831 modeled UI calls matched.
Lua 5.1 and 5.4 each passed 2,677 assertions, including hidden rows,
scrolling, item-level rows, opaque heights and placement changes.

The following edit also reuses the vertical layout's private render
list and its row records. For a three-row panel, this avoids four
temporary tables per relayout. Both Lua versions passed 2,304 vertical
and 4,320 horizontal comparisons. The same mock font, height and anchor
calls occurred in the same order. Across 3,000 modeled updates with
garbage collection paused, heap growth fell by about 16 percent in Lua
5.1 and 9 percent in Lua 5.4. The desktop timing ranges overlapped.
The final source matches across all five installations. Native FPS,
rendering and combat checks remain pending.

The full desktop run passed all 1,284 Lua syntax checks. Two of the
586 scripts timed out during the full run and passed separately on the
same source. Including the retries, 571 passed and the same 15 failures
matched the preceding run.
[Evidence](validation/forever-idle-followup-2026-11-24.json#infoHudRecurringRelayout).

### Direct border background fills

Two alternating foreground trials verified the same 13 direct
FluxBorder background layers, 14 visible textures and 209,772
summed scaled pixels. The mask changed only the verified
BACKGROUND draw bits. Anchors, overlays, gap fills, profile
preferences and visibility were preserved.

| Order | Original average FPS | Masked average FPS | Scene check |
| --- | ---: | ---: | --- |
| ABBA | 155.81 | 153.35 | Both landmark regions passed |
| BAAB | 149.58 | 158.72 | Fixed wall passed. Floor activity changed. |

Each mean uses rendered frames divided by the measured seconds
across two six-second arms. The corresponding frame times were
6.418 and 6.521 ms in ABBA, and 6.685 and 6.300 ms in BAAB.
The matched order gave no saving. The reverse floor raster
failed while other actors moved through the room. The two
orders leave the background-fill cost unresolved.

The host sidecars kept the verified exact foreground window
with stable input. Native journals confirmed all 39 draw-bit
restorations, zero reclaimed owners and zero pending restores.
Both temporary diagnostic roots were cleared. No border Lua
change was made for this result.
[Frame samples, scene checks and restore receipts](validation/forever-idle-followup-2026-11-24.json#directBorderBackgroundFillProbe).
[Pinned Forever draw-layer API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleFrameAPIDocumentation.lua).

### Settled target-frame click guard reads

The click helper leaves an already applied or queued request
in place when its desired state matches. Changed, unresolved
and protected paths keep the native visibility and lockdown
guards, deferred revalidation and original click behavior.
The existing 5 Hz watched-unit poll keeps its cadence.

Across 300 settled target-of-target polls, the exact replay
reduced lockdown reads from 600 to 300 and visibility reads
from 600 to 300. Thirty pending duplicates also skipped 30 of
each read. Lua 5.1 and 5.4 passed six client and capability
models with the same remaining native operations. The adjacent
idle and secure-visibility suites passed 1,078 and 285 checks.
All five installed Lua files match.
The full desktop run passed 1,284 Lua syntax checks and 570
tests. All 16 known failures matched the prior diagnostics.

Forever ran the old and reloaded visibility entry point on the
same private table. It changed from two visibility reads to one
with the same false result. The live game kept five watched
units, the health timer armed and the absent target's desired
and cached click states false. Both addons were loaded with
script profiling off and zero Lua errors. Native active target
transitions, combat taint and an FPS effect remain open.
[Source and runtime receipts](validation/forever-idle-followup-2026-11-24.json#settledWatchedClickGuardReads).

### Info power stat value checks

The live Retail and Forever providers classify each spell
school value once before comparing it. Ordinary numeric scalar
rows format the same text directly. Restricted values keep
the native formatting arguments and the existing fallback
for an unavailable or unreadable value.

The Forever room replay used the same 180 school reads over
30 attack-power and spell-power refreshes. Secret-value
checks fell from 840 to 450 and access checks from 840 to 450.
The Retail replay reduced each category from 900 to 510.
Ordinary attack-power formatting also avoided one temporary
argument table per refresh. Both Lua versions passed 404
output and provider checks. The broader Info suites passed
645 stat checks and 9,733 layout comparisons.
The full desktop run passed all 1,284 Lua syntax checks and
570 tests. The same 16 tests failed with matching diagnostics.

The five installed files match. Native Forever before and
after readbacks showed attack power 12 and spell power 205/192
with the same public result shapes. Both Flux addons loaded
at their original enable values with zero Lua errors. Native
restricted combat acceptance and frame-time impact for this
change remain open.
[Source, replay and live readbacks](validation/forever-idle-followup-2026-11-24.json#infoPowerClassifier).

### Player portrait visibility timing

The probe timed one owned player model by temporarily changing
its visibility. The same model file and keep-model flag held.
Each of the four eight-second arms excluded two seconds for
camera settlement. The visible model's activity includes
the engine's animation and rendering work.

The foreground ABBA run passed both world-region checks. The
shown model averaged **146.68 FPS** across its measured frames,
or 6.817 ms per frame. The hidden model averaged **161.98 FPS**,
or 6.174 ms per frame. The timed difference was **0.644 ms**
per frame in this scene. Both adjacent arm comparisons had
the same direction.

Two reverse orders also ran faster with the model hidden.
Their floor correlations were 0.493 and 0.812, below the
predeclared 0.86 threshold. Their raw timing is preserved
outside the matched result. All five visibility restorations
completed and all three temporary probes were cleared. The
final native receipt confirmed the original model visible,
both addons enabled, profiling off and zero Lua errors.
[Samples and rollback receipts](validation/forever-idle-followup-2026-11-24.json#playerPortraitVisibility).
[Pinned Forever model API](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPICharacterModelBaseDocumentation.lua#L69-L79).

| Requirement | Evidence and status |
| --- | --- |
| PASSIVE-IDLE-01. Audit recurring Lua and native presentation work across the loaded addon. | The TOC/XML inventory records recurring call sites. The ownership review below distinguishes visible HUD work, hidden-window recovery, and activity-driven work. Native render attribution remains open. |
| PASSIVE-IDLE-02. Reduce redundant idle work while preserving output and interaction. | Exact-checkpoint replays compare callback and operation counts. Existing settings, input routes, visible refreshes, protected ownership and timerless compatibility paths apply. |
| PASSIVE-IDLE-03. Cover every supported client. | Shared Lua and the existing TOC cover Retail, Forever, MoP Classic, Classic Era and Anniversary. Source references and build drift are recorded below. Native acceptance is pending on each client. |
| PASSIVE-IDLE-04. Measure the reported FPS difference and confirm feature parity. | Matched Forever FPS measurements and the native HUD restoration are recorded. Remaining frame attribution, candidate proc and macro CPU, active protected workflows, and other-client runtime acceptance remain open. |

### Single Info segments and the status backdrop

The live Forever Info block displayed FPS, melee attack power and spell power
as three separate rows with one text segment each. Their tooltip path measured
a separator that never appears for a single segment. The shared Info Lua now
skips that measurement when it owns the measurement helper. Merged rows and
external helper replacements retain the original measurement. The paired
layout replay passed 1,467 comparisons on each of Lua 5.1 and 5.4. Over 100
refreshes of the three rows it removed 300 calls apiece to font selection,
text assignment and string measurement on the private font string.

The three status layouts applied a class tint, showed the backdrop and
immediately set its alpha to zero. The shared status Lua now requests the
existing border without backdrop tint. It retains the accent and layout.
The border replay passed 3,120 checks on each Lua version across 48 models.
The five installed copies match. Forever 1.60.1.71037 showed all three Info
rows and their single spans after reload. The status container and accent
were visible with the backdrop hidden. BugTabs recorded zero Lua errors.
Native cross-client visuals and protected combat remain pending.

The refreshed foreground loaded run in the same Stormwind room averaged
154.24 FPS over 20 readings with 161 valid host checks and matching scene
brackets. The disabled reload matched the camera but failed the floor
activity check before sampling, with floor edge correlation as low as
0.2801. Both addons were restored and verified loaded with original
character and default state 2, profiling off and zero Lua errors. This
run supplies a loaded average. It cannot establish a fresh on/off gap or
assign an FPS change to either patch. The earlier background averages of
154.36 FPS loaded and 180.11 FPS unloaded matched the camera. The disabled
end floor scored 0.8372 under the stricter archived comparison, below the
0.86 threshold.

The latest graphics read confirmed native D3D12, a 1890 by 993 client area,
render scale 1, UI scale 0.75, VSync off, and foreground, background and
target FPS limits disabled. A separate earlier foreground jump pair landed
179.55 seconds apart. The native falling observer counted two edges 179.54
seconds apart. The cue and observer were removed before timing. Live
background jump delivery remains pending.
A second guarded foreground pair landed 179.67 seconds apart with native
falling edges 179.63 seconds apart. Both temporary observers were cleared.

[Exact source and native evidence](validation/forever-idle-followup-2026-11-24.json).

### Built-in bag metadata listener

A successful global item-data notification can wake an unresolved built-in
bag once before the next scan. When every such bag has already been notified
and there are no specific item IDs waiting, the shared inventory Lua now
unregisters the idle listener. A real unresolved scan re-arms it. Specific
item IDs retain their late completion after the active retry deadline.
Closed bank behavior, synchronous completion, and the Syndicator handoff
follow the existing ownership rules.

The same 1,000 successful unrelated notifications reached Lua 1 time instead
of 1,000 in the paired desktop replay. The bag refreshes and native item
requests matched. The old last-observer removal path also left the timer-free
listener registered in the fixture and accepted 20 deliveries. The candidate
accepted zero. Each arm passed 790 existing and 38 focused checks on Lua 5.1
and 5.4. All five installed sources have the same hash.

Forever used Syndicator before and after reload. The two Flux addons loaded,
Syndicator reported ready, profiling was off, and BugTabs reported zero
errors. This room did not execute the built-in listener during the readback.
Native cold bags, bank transitions and other client combat and taint remain
pending.

A later foreground jump pair after the inventory reload landed 179.72
seconds apart. Native falling edges were 179.73 seconds apart. The
readiness, movement and short action observers were cleared.

[Exact source and replay evidence](validation/forever-idle-followup-2026-11-24.json).

### Control-first FPS repeat

With both Flux addons disabled, the settled Forever run averaged
185.59 FPS across 20 readings. Both disabled scene brackets
matched. After the addons were re-enabled and reloaded, camera
geometry still matched but the floor activity failed before the
loaded sampler could start. The available 154.24 FPS loaded
and 185.59 FPS disabled averages come from individually accepted
arms with different floor activity. Both addon flags finished at
their original values and the last Lua error count was zero.
[Control readings and restoration](validation/forever-idle-followup-2026-11-24.json#foregroundControlFirstPostInventory).

### Short stack blocks and room activity

Forever kept the same character position, facing, zoom, viewport, graphics
settings and 24 other addons. Two 12-reading blocks ran in each Flux state
with three warmup readings per block and two saved frames at each endpoint.
Each timed host receipt retained the same foreground window and input stamp.

The first loaded block averaged 141.22 FPS and its floor changed while
timing. The second loaded block averaged 165.90 FPS and matched its own
floor. The first disabled block averaged 186.63 FPS and also lost the floor
match while timing. The second disabled block averaged 205.64 FPS and
matched its own floor. The stable loaded and disabled blocks failed all
four cross-scene brackets. A fixed camera and empty nameplate census alone
did not control the nearby world activity. These numbers are separate means.
The same scene gate remains in use for the next comparison.

Both addon entries were restored at their original character and default
values of 2. The final Forever session showed zero Lua errors, profiling off
and no temporary observers. Two foreground jumps before measurement were
179.98 seconds apart by the exact input timestamps. Forever's falling edges
were 179.97 seconds apart.
[Readings, scene brackets and restoration](validation/forever-idle-followup-2026-11-24.json#shortSceneMatchedStackRepeat).

### Mana overlay transparent textures

The private mana countdown and five-second-rule status bars each allocated
one background texture with permanent zero opacity. The shared overlay Lua
now creates the existing status bars, fill and sparks without those unused
textures. This removes two region allocations and eight initialization
writes per supported overlay pair. The frame types, timeline values, live
spark anchors, settings and event subscriptions retain their current roles.

The paired tests passed 127 existing checks per arm on Lua 5.1 and 5.4.
Four supported models removed eight background regions and kept eight
native-style fills and eight sparks in the fixture. The replay covered
matching countdowns, combat paths, full-mana parking, re-enabling and
unsupported client branches. All five installed copies have the same hash.

Forever showed two parked overlays at 3,018 out of 3,018 mana. Before the
reload their background textures were shown at zero alpha. After reload
both bars remained present with sparks and the unused textures were absent.
Both Flux addons loaded with profiling off and zero Lua errors. The
full-mana readback does not measure active visual performance. Native
low-mana and combat coverage remains pending.
A later jump pair held the naturally foreground window and recorded
native falling edges 180.08 seconds apart. The observers were removed
with zero Lua errors.
[Exact source, native readback and replay](validation/forever-idle-followup-2026-11-24.json#mp5TransparentOverlayTextures).

### Empty Info formatting passes

Forever's visible FPS, melee attack power and spell power rows used ordinary
text. Their internal native-formatting argument table was empty. The Info
refresh now skips the row walk when that plain table is empty and the
built-in renderer owns the call. When layout or an active stat still reaches
the formatter, it allocates a replacement list only after a match.
Restricted values, custom renderer replacements, tables with dynamic
lookup and live layout updates retain their existing paths.

In 100 modeled one-second refreshes of these three rows, the exact replay
removed 300 row visibility reads and 300 temporary lists. All 900 native
provider reads matched. A separate 300-call layout replay also removed 300
empty lists. Both Lua 5.1 and 5.4 passed 645 adjacent and 20 targeted checks
per arm. The existing Info layout suite passed 9,733 paired comparisons.
The same Lua source is installed on all five clients.

Forever confirmed FPS, melee attack power 12 and spell power 205/192 each
still occupied one row with one tooltip span after reload. Both addons
loaded, profiling was off and BugTabs reported zero Lua errors. This
validates the visible ordinary-stat path. Native restricted combat and
FPS impact remain pending.

A fresh snapshot bracket kept camera landmarks but scored 0.7332 to 0.7524
against the prior disabled floor images. The adjacent current images
scored 0.9409. The cross-condition gate still failed, so no new paired FPS
difference was calculated. The native minimap is a standalone root with
both visibility callbacks present. It remained in its original state.

A guarded foreground jump pair before reload produced two falling edges
179.75 seconds apart, and the temporary observers were cleared.
[Source, native readback and preflight evidence](validation/forever-idle-followup-2026-11-24.json#infoEmptyLiveTextPass).

### Forever idle Settings watcher

A read-only census identified a Flux-created Settings watcher running
on every idle frame. Settings was closed and no soft-target or cast-bar
default reassertion was pending. The owned watcher now attaches only
when the panel is open and that request is pending. It reuses one frame
and detaches before scheduling the existing deferred close work.
Other clients continue using their existing native OnHide hook.

The two Lua versions each passed 47 targeted checks and 76 first-login
checks per arm. In 1,000 closed idle model frames, the complete watcher
path removed 1,000 Lua callbacks and 1,000 Settings visibility reads.
Open edits defer the same three values until after close and combat.
Reopening before the callback rearms the observation. An observed open
panel that closes before the first sampled frame now flushes on that
first hidden frame. The previous watcher needed another sampled
open-close cycle in that edge case.

The bounded native census examined 12,000 entries before and after
reload. It found 52 visible update owners before and 51 afterwards.
The identifiable FluxUI subset went from two to one. The Settings
source was absent after reload and the Glow driver was still present.
Both addons loaded, the panel remained closed with no pending request,
profiling stayed off and the final error count was zero. The initial
census command raised one Lua error on an empty return. The corrected
census completed its bounded scan. This error belonged to the
temporary command, and the normal reload cleared the session counter.

The idle Glow driver sampled a visible root with readable alpha zero.
A pinned native contract allows independently opaque visibility. The
paired classification check retained both native reads and was slower,
so the live proc behavior keeps the existing sample. The native Settings
close and combat taint checks remain pending.
A final foreground pair had due times 180 seconds apart. Its guarded
dispatch timings resulted in native falling edges 184.09 seconds apart.
The observers were cleared with zero Lua errors.
[Source, replay and native census](validation/forever-idle-followup-2026-11-24.json#softTargetSettingsIdleWatcher).
[Pinned native Settings close path](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_SettingsPanel.lua#L224-L246).

### Shared Settings queue idle watcher

The shared CVar writer could keep a visible Settings watcher for the rest of
the session after its first deferred write. Forever now reuses one private
frame and parks it after the queue drains. The watcher still observes actual
panel close while any key is pending. Combat, Edit Mode, reopen recovery and
the existing deferred next-frame flush retain their current paths.

The same review reproduced a Lua 5.1 error through the actual Reset All
callback and the nested nameplate and raid defaults routes. Clearing an
absent key while the outer flush iterated could invalidate that iteration.
The immediate write path now clears an existing queued key only. Explicit
invalid nil and NaN keys still fail at the original assignment. The exact
replay preserved the intended values, guarded native writes and separately
queued work. Lua 5.1 reproduced the older error before the fix, with and
without the watcher change. The combined candidate completed all tested
routes on Lua 5.1 and 5.4.

The paired watcher replay removed 1,000 callbacks and 1,000 Settings
visibility reads in 1,000 settled frames after the queue drained. The final
candidate passed 55 targeted watcher checks, 36 queue-key checks, 363 Edit
Mode checks and 26 ownership checks on each Lua version. All five installed
sources match. In the bounded 24,000-entry Forever census, the writer only
had its existing event frame and zero visible update owners both before and
after reload. Settings was closed, both Flux addons were loaded and the
session error count was zero. The inactive live path supplies no measured
FPS improvement. The native Reset All and combat behavior remain pending.
A later chunked census completed all 55,505 frame entries. Of 51 visible
frames with an OnUpdate handler, one had a Flux stack creation source,
the existing proc-glow driver. Timer and native draw costs remain separate
from this frame census. The observer was cleared with zero Lua errors.
[Exact source, tests and native readback](validation/forever-idle-followup-2026-11-24.json#sharedSettingsQueueParkingAndReentry).

### Same-session portrait states and action art

Forever retained the same owned portrait asset and dimensions throughout an
animated, paused, animated, hidden, animated sequence. Each eight-second
phase excluded two seconds of warmup. The native journal confirmed both
temporary changes restored, the model visible and unpaused at completion,
and the diagnostic cleared. No preference or graphic setting changed.

The fresh preflight room bracket passed with a minimum floor correlation of
0.9452. Actor activity changed across the timed endpoints, which reduced
the minimum floor correlation to 0.4531. The host recorded zero focus
changes. The raw phase timings remain available and do not establish how
much of the independent portrait cost came from animation or drawing.
The exact Lua 5.1 and 5.4 diagnostic fixture passed 334 checks per version.

The read-only action art census found 57 registered hosts. All 35 checked
visible icons with backdrops used an icon mask. The backdrop pulse requires
an unmasked icon, so all 35 kept their original art. The current main view
also failed the floor comparison to both archived disabled brackets.
The first foreground jump pair produced two falling edges 179.67 seconds
apart and restored the input observers to their original absent state.
[Native timings, scene bracket and mask count](validation/forever-idle-followup-2026-11-24.json#portraitPauseHideAndSlotArt).

## Recurring work and changes

| Owner | Idle or conditional work | Candidate behavior |
| --- | --- | --- |
| [Action buttons and aura effects](../Core/ButtonFX/Glow.lua) | On Forever, ordinary Flux proc flipbooks ran while fully transparent. | The ordinary flipbook stops for a readable zero alpha and starts a fresh cycle on the visible sample. The client still owns the protected aura animation paths. Secret alpha follows the existing render path. |
| [Trinket Menu](../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua) | The armed key watcher read time and cleared its temporary list with no recorded presses. | Physical input is still sampled each frame. Time and release processing run when a press is recorded. |
| [Nameplate cast bars](../NamePlates/CastBarSchools.lua) | Each attached bar was queried during cleanup even when it had no Flux school effect. | The same cleanup cadence checks native visibility only for active effects. |
| [Info HUD](../StatusBars/FluxInfoFrame.lua) | The action-strip recovery pass rebuilt matching points every two seconds. Forever's character watch read lockdown every frame while the panel was closed. | A recovery pass checks the actual points and repairs drift. The HUD still updates stats and dependent chrome. The character watch samples lockdown only for a shown panel. |
| [Spellbook](../Core/Engine/SpellBookChrome.lua) and [window movement](../WindowMover/Engine.lua) | A loaded but closed Player Spells window kept two visibility observers active. | Native lifecycle notifications wake the owners. Low-frequency read-only recovery covers missing notifications. Visible spellbook callbacks and native placement stay outside the protected show stack. |
| [Minimap button strip](../Minimap/FluxMinimapButtons.lua) | Each 100 ms hover check could enumerate flyouts under an already hidden strip. The cursor bounds used multiple geometry reads. | One rectangle and scale lookup determines each hit test. Flyouts remain checked when their parent strip can be seen. The [minimap](../Minimap/FluxMinimap.lua) also drops one fully transparent hover texture. |
| [Addon micro menu](../MicroMenu/FluxAddonMicroButton.lua) | Periodic late discovery matched several Lua patterns against unrelated frame names. | Literal checks narrow the same set of candidates. Late discovery keeps its 10-second cadence. |
| [Consumable buttons](../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua) and [selection](../Inventory/FluxConsumableBest/FluxConsumableBest.lua) | Rejected candidates repeated carried-item and buff checks. Health and max-power events from other units also reached the player-only selector. | One eligibility pass per candidate still retains the first useful cooldown fallback. Native unit filtering reduces event delivery with a compatibility fallback. |
| [Auction](../Inventory/Builtin/Auctions.lua) and [inbox](../Inventory/Builtin/Mail.lua) | Pending scans entered Lua on each rendered frame during their quiet or retry interval. These windows depend on inventory or commerce activity. | One native timer waits for each deadline. Active scans keep their read budgets and publication rules. Auction sale notifications and the inbox's final close scan stay active under their existing conditions. |

The audit also reviewed the shared timer and event owners, binding and mouseover
watchers, raid and unit frames, borders and layout, meters and maps, and
vendor, profession and bag refresh paths. The [generated driver inventory](performance-driver-inventory.md)
records reachable source sites. Guild-bank and void-storage callbacks remain
outside the requested scope.

## Desktop measurements

| Workload | Checkpoint | Candidate |
| --- | ---: | ---: |
| Player Spells closed for 60 seconds at modeled 120 FPS | 7,200 frame callbacks and 600 timer callbacks | 0 frame callbacks and 120 timer callbacks |
| 4,800 Forever samples with transparent ordinary proc art | 4,800 samples with a running flipbook | 0 samples with a running flipbook |
| Hidden 120-slot minimap strip over 600 ticks | 144,000 popup and arrow lookups | 0 popup and arrow lookups |
| 20 settled Info position polls | 60 anchor writes | 0 anchor writes |
| 12 settled consumable scans of 40 carried items with active buffs | 960 bag and 960 buff reads | 480 bag and 480 buff reads |
| Auction quiet intervals and inbox quiet or retry intervals in their separate models | 56 auction and 33 inbox waiting frame callbacks | 0 waiting frame callbacks in each model |

These scenarios use exact checkpoint and candidate Lua sources. The evidence
contains source hashes, raw desktop counts and the linked fixtures. Renderer
and in-game frame-time measurements remain pending.
[Structured desktop evidence](validation/passive-idle-2026-11-24.json).

All 12 changed fixtures pass. The full run passed all 1,283 syntax
checks and 569 desktop scripts. The other 16 scripts reproduce their
existing failures on the checkpoint. The checked Lua manifest matches
the working files. All 25 changed Lua files also compile with Lua 5.1.

The modern spellbook and window mover keep their 100 ms notification path.
If Blizzard fails before emitting the open notification, the next one-second
recovery sample handles a window that is still open.

## Remaining native attribution

A later 20.004-second native check counted two action cooldown events,
two spell cooldown events, and zero action slot changes. The three stock
dispatchers had 221 shared button events members, 67 action event members,
and zero frame update members at readback. No native nameplates were active.
The observer removed its own registrations. This is a frequency sample.
Collector CPU time and active-plate behavior remain open.
[Native counts](validation/forever-idle-followup-2026-11-24.json#stockActionCollectorIdleSnapshot).

- Forever's alpha-suppressed stock action bar can still receive native
  cooldown, slot and cast events. The recent logs identify shared and
  gamepad cooldown paths. Keep the native collector and establish current
  callback frequency and error attribution before changing that ownership.
  [24 November collector evidence](validation/forever-action-collector-2026-11-24.json).
- The transparent stock pet bar can remain logically shown when a pet bar
  is active. Its native range sweep and button flash checks can run with
  an idle cursor. Keep pet state fixed in the first addon on/off comparison.
  Measure the active-pet scene separately. A prior
  visibility change touched protected pet-bar state.
  [Flux pet-bar ownership](../Bars/Blizzard.lua),
  [Forever native pet bar](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_ActionBar/Shared/PetActionBar.lua#L93).
- Visible portraits, animations, native map layers, cooldown widgets, and
  themed borders can affect render time independently of addon Lua timing.
  The earlier Forever presentation census identified one visible Flux
  player model. It was a different scene and build. The new candidate
  needs a fresh census plus a matched render comparison.
  [Earlier presentation census](validation/idle-native-presentation-2026-10-23.json).
- Fast input sampling, short protected-state recovery and visible text,
  timer, threat and animation updates still run under their own conditions.
  If a hover action face is configured, the 50 ms strip watcher can probe
  native mouse focus and registered frame geometry with a stationary cursor.
  It catches protected hover transitions whose ordinary scripts can miss.
  Measure the hover query under the same idle scene before changing its cadence.
  [Strip hover driver](../Bars/ProgramFace.lua),
  [native hover resolution](../Binding/Input/FluxMouseoverKeybind.lua).
- Start the native comparison with transient UI closed and the mouse at
  rest. Then isolate the visible HUD, map or meter, and animation paths
  associated with the slow scene. Nearby nameplates still drive periodic
  and frame-synchronous updates even with no selected target.
  [Nameplate driver](../NamePlates/Core.lua).

## Client sources

| Client | Installed executable build | Pinned UI mirror |
| --- | --- | --- |
| Retail | 12.1.5.70961 | [live 12.1.5.70961](https://github.com/Gethe/wow-ui-source/tree/ab5cb850a3f65e742959e379c4689353a2f4549f) |
| Forever | 1.60.1.71091 | [forever 1.60.1.71091](https://github.com/Gethe/wow-ui-source/tree/c01a87b549bbc19e0f284c1616d18654c91297de) |
| MoP Classic | 5.5.4.70631 | [classic 5.5.4.71089](https://github.com/Gethe/wow-ui-source/tree/b440d809126599ab29ce7a85cb4be18266d48883) |
| Classic Era | 1.15.9.70576 | [classic_era 1.15.9.70576](https://github.com/Gethe/wow-ui-source/tree/4192ac60067fc55566182291bc67c85dd9b6794d) |
| Anniversary | 2.5.6.70577 | [classic_anniversary 2.5.6.70577](https://github.com/Gethe/wow-ui-source/tree/68e0a2ec559d9761dfc4e7f864c3944f9d758a49) |

The 13 changed runtime files match byte for byte across the five installations.
Loaded candidate verification remains pending.

The pinned sources establish timer and player unit-event declarations,
modern Player Spells lifecycle notifications, and the Forever alert
template. MoP Classic's mirror build is ahead of the installed executable.
The exact installed build also declares the timer and player unit-event
contracts. Runtime delivery and gameplay acceptance remain open.
[Installed MoP source](https://github.com/Gethe/wow-ui-source/tree/e5d9b3a22c3f0f6f41ebac0e454f4969594261cf),
[Forever Player Spells source](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_PlayerSpells/Blizzard_PlayerSpellsFrame.lua),
[Forever alert template](https://github.com/Gethe/wow-ui-source/blob/734f065329cff4992835b01a84f210a297db91b6/Interface/AddOns/Blizzard_ActionBar/Shared/ActionButtonSpellAlerts.xml).

## Native acceptance

Use the same client, character, scene, camera, UI scale, focus state, addon
list, graphics settings and warm-up for each comparison. Alternate the
checkpoint, candidate and addon-disabled states with repeated samples.
Keep script profiling off for frame-time passes. If separate timing is
needed, use the existing finite Flux capture and restore the prior profiler
settings and diagnostic roots afterward. Verify that the candidate loaded
before comparing. Record mean FPS and frame-time percentiles with raw samples.

The four-arm Forever comparison used the stock FPS sampler described
above. Keep the elapsed-frame counter for a future paired render test
that needs direct frame counts. Run the tracker and border censuses
outside the FPS sampling window. Restore the original loaded state
after each comparison.

After a relevant window opens, verify spellbook page changes, binding and
native Click Casting, position restore, minimap flyouts, proc and input
behavior, Info placement, and the auction and inbox update paths.
Repeat on each supported client and preserve the existing saved profile.
The accepted Forever background pair establishes the addon-stack cost
in one scene. Repeat across scenes and compare the checkpoint and
candidate directly. Workflow and taint acceptance remain pending.
[Client acceptance record](CLIENT_VALIDATION.md#fully-idle-performance).
