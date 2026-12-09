# Baseline protocol and currency evidence

## Whole-process metrics within an observed action

Add `--report-action-phases` to the analyzer with `--require-action` and the
paired `--process-csv` files. Keep the existing load-state, focus, viewport
and action timing checks for the scenario. The output reports the intervals
before the first open, inside each complete visit, between visits and after
the last close.

Each phase reports the number of game and Windows samples used. For Windows
CPU and memory, the phase needs two host samples between two in-phase game
UTC readings. Those game readings have whole-second precision. Samples on a
game action marker or in the uncertain wall-time portions are excluded.
Phase CPU comes from process CPU and elapsed QPC increments. Windows working
set and private memory are reported in bytes.

The game profiler's recent CPU is a rolling reading, and its cumulative
threshold counts can be differenced between in-phase game snapshots. Addon
Lua bytes come from the full capture endpoints. Compare the reported spans
and preserve the first-frame or action-edge evidence separately when
investigating a hitch.

[Settings phase evidence](PERFORMANCE_REVIEW_2026-12-05.md#settings-while-open-and-after-closing)

## Executed desktop startup comparison

Use fresh children and freeze the exact installed inputs for each client.
Document the executed addon files and the readiness checks. For the process
CPU interval, hold the child after fixture setup, take a Windows counter
snapshot, then release it to execute startup. Take the second snapshot when it
signals the end of startup. Sample collected process memory before the
verification work makes its own allocations.

Collect a second independent set with Lua GC paused during startup to measure
how much heap growth reaches readiness before collection. Keep the CPU and
process-memory comparison on children using normal collection.

[Executed startup replay](PERFORMANCE_REVIEW_2026-12-05.md#executed-core-startup-by-addon-load-state)

15 November 01:56 CET R6 follow-up (`LHO-CAST-NATIVE-R6-20261115`):
current Forever raw Cast callback attribution and highest-Food6129 cancel/completion
observations PASS. One30.003s window recorded17 valid callbacks,24.890500ms total
and6.407100ms max; three INTERRUPTED callbacks account for17.5991ms. Aggregate
bag quantity164->174 is a snapshot delta, with no item-ID attribution. R5 used a
different observer/UI and one cancel; its10.0534ms maximum cannot establish a
native gain against R6. Matched desktop improvement remains separate.
Exact handler/owner restoration, C5nil and unchanged0/true/120/30 preferences
confirmed; no_jump released and the external jump helper remains active. Current
390scripts/1078syntax source identities still match. LHO-01–13 stays ACTIVE;
matched native CPU/FPS, channels/pet, all-client taint/pixels/controller and full
workflow acceptance remain pending. No agent commerce or queue action.
[Dated native evidence and comparison limits](validation/casting-equality-work-2026-11-15.json).

15 November 01:13:03 CET (00:13:03 UTC),
`LHO-BANK-EFFECTIVE-VISIBILITY-20261115`: native BankPanel fallback now requires
IsVisible rather than its own IsShown bit. This intentionally fixes false bank
access from a shown but invisible panel. Only those two tokens in Init changed
69ee82e1->02fcf9ee; durable bank regressionff3d3e8f added. Native PIM/BankFrame,
event latches, cached/live Baganator priority, warm data, true live zero, error
behavior and original throttle/refresh cadence remain.

Three exact-source pairs each pass 3,285 checks/340 gate scenarios, including
430 actual restock-consumer checks across five family models and two providers;
baseline fails 625 checks. Six compiled harmful controls and 11 focused fixtures
are retained; independent review PASS. Twenty spaced hidden-panel modeled queries
reduce capacity probes20->0, item-info probes1,920->0 and item-ID probes2,560->0.
This is conditional query/callback work, with no unconditional polling or native
CPU/FPS claim. Full **390 scripts / 1,078 syntax checks PASS**, all Lua stable.

Guarded idle bundle reload began 00:22:04 UTC / 01:22:04 CET. Loading then world
was observed in the same Forever70938/16001 PID40032/window7995860; foreground
unchanged. The specific native bug now PASSES: IsBankOpen=false/IsBankLive=false
with the same BankPanel shown=true/visible=false, sourceSyndicator/readytrue.
The runtime parent chain was not queried; pinned XML supports the source model.
C5 global absent; Cast OnEvent function and public same-ID matcher ready. Actual
after-Cast casts/performance remain pending. Profilertrue/scriptProfile0/caps120/30
unchanged. Earlier pre-candidate raw cast10.0534ms maximum remains separate.

A modern provider cached row has item1101 quantity1; canonical snapshot count=nil
at generation739, and successful native C_Item3/4/5-argument calls return carried0/
includeBank0 through the same global/C backend. This does not establish physical
absence, aggregate bank totals or native cold-zero authority. After reload the
count is nil/generation1; this is no data fix. Syndicator cold-close/stale-mail
races remain. Closed-mailbox cached0/0 proves neither emptiness nor freshness;
the user-populated100-mail measure-first gate stays open.

Fresh 2,830-file external source/history checkpoint and 126 settings metadata
preceded edit; 1,077 other Lua/1,840 other non-doc files and 41 Syndicator files
unchanged. Twenty identities across four owners/five installs match read-only;
no manual sync. Full LHO-01–13 remains ACTIVE: count/provider authority, native
whole workflows/after-Cast completion/channels/pet, all clients, taint/pixels/
controller and matched FPS remain pending. Preserve the first NEXT_SESSION jump
helper paragraph; external helper still runs under its existing stop/lock rules.
No item, mail, purchase/sale/delete, queue or preference action by this slice.
[Exact sources, native scope and remaining acceptance](validation/bank-effective-visibility-2026-11-15.json).

15 November 00:54:09 CET (14 November 23:54:09 UTC),
`LHO-CAST-EQUALITY-20261115`: ButtonFX spell matching reuses private protected
comparison helpers. Public/getter/native/paint calls, repeated interrupt/reticle
handling, progress/fades and event/update cadence remain. Cast98458939 becomes
773cd852; durable equality regression180c5b16 added. Exact-source tests and two
independent reviews preceded application; **389 scripts / 1,077 syntax checks
PASS**, with all normalized Lua identities stable.

Five fresh-process unwrapped desktop pairs over 200 modeled sequences reduce
median CPU 377->306 ms and transient GC-stopped allocation 50,961.934->3,919.746 KiB;
independent three pairs reproduce 377->305 ms. The 60-entry/57-added-face fixture
is synthetic. Protected equality callback identities per interrupt 509->1 while
all 509 comparisons and other measured work remain. Existing 10,075 plus new
1,043 checks pass across five models; exact baseline and two compiled harmful
controls are rejected. Initial failed fixture and preliminary wrapped samples
are retained. These measurements establish no native CPU, memory, taint or FPS gain.

Before-candidate Forever70938/16001 confirmed highest Food6129 active then
canceled before completion. Raw 30.009 s observation: 11 callbacks, 24.654100 ms
total, 10.053400 ms max; START1/STOP1/FAILED0/INTERRUPTED3/SUCCEEDED0 plus six
other callbacks. Per-event/unit CPU is unproven. Exact script/global cleanup and
unchanged profiler preferences confirmed. Candidate773 native NOT RUN; no agent
reload since C1. No native success/completion or old/new gain is inferred.

Fresh 2,828-file external source/history checkpoint and 126 settings metadata
preceded application; 1,076 other Lua/1,839 other non-doc files and 41 Syndicator
files unchanged. Fifteen source copies match read-only across five installs;
no manual sync. New bank context shows hidden BankPanel shown=true/visible=false
while native banker flags=false; modern bank tabs are active. External regression
is underway; no bank fix yet. Closed-mailbox cached0/0 proves no freshness or
emptiness; the user-populated100-mail measure-first gate remains. City crafting
is incidental context.

Full LHO-01–13 goal stays ACTIVE: native after-candidate cast completion/channels/
pet, provider-off/all-client whole workflows, bank/mail authority/readiness,
taint/pixels/controller and matched FPS remain. The 35-command cost-breakdown
probe is external only, not installed. Preserve the NEXT_SESSION jump-helper
opening and stop owned helpers on CANCEL/JUMP_STOP before pause/done. No item,
queue, profiler preference, publication or manual sync action by this slice.
[Exact sources, raw samples and remaining acceptance](validation/casting-equality-work-2026-11-15.json).

15 November `LHO-REAGENT-NAME-LOWER-20261115`: primitive-string reagent-name
normalization computes one lowercase key per RememberItemName call. All harvests/
native-name reads, blacklist/history/aliases, non-string side effects, features,
look, grids/bridge integration and update cadence remain. Intrinsic lower calls
7663->2581 per20-row/121-ID desktop rebuild. Three matched pairs give30-rebuild
CPU medians77->62ms provider-off and82->64ms simulated-on; allocation unchanged.
These are desktop measurements, with no native FPS claim.

One runtime owner plus durable name-work test changed. Initial full gate387PASS/
1FAIL/1076syntax exposed an old extracted fixture's missing private blacklist
table; two local dependencies were added without changing its authority oracle
or work bounds. Current/prior-C1 fixture passes and C0 remains rejected.
Final388scripts/1076syntax PASS with exact stable manifest. Durable146checks/
32owner-cases/5work-cases and3controls plus independent1121checks/15scenarios/
89arbitrary names pass. Final fixture SHAde6b7759 is recorded in the report.

Fresh2826-file source/history checkpoint+126settings metadata preceded edit;
external Syndicator41files and all assets/options/defaults/licenses remain.
Earlier C1 native51-ID22464->10800byte query result is distinct retained evidence.
Native after-lower NOT RUN; latest reload predates this change. Actual casting
and whole restock/pending/auction/crafting/vendor/bank/mail/loot/receive/bag/grid
before-after, provider-off and all-client native acceptance stay pending.
City crafting is incidental; no item-specific test or forced action.

External user-requested180second jump helper stays separate from passive
evidence; preserve its NEXT_SESSION top instructions. Stop helper/owned workers
on resume4/CANCEL or native/JUMP_STOP before pause/done; native/no_jump excludes
cast captures. No raw cast probe installed. No purchase/sale/delete or queue
action, profiler preference change, publication or manual sync by this change.
[Exact sources, measurements, fixture correction and remaining work](validation/reagent-name-lower-work-2026-11-15.json).

14 November `LHO-FRESH-IDS-20261114`: full lag goal resumed and ACTIVE.
C1 is APPLIED after correcting C0's getter-count and foreign-owner regressions.
Index fresh ID maps avoid unused item records in SpellReagents harvesting; public
queries, native-name reads, history, predicates and all refresh cadence remain.
Only two runtime owners and one durable test changed. Exact-source pairs and two
independent reviews PASS; full387scripts/1075syntax PASS with stable identities.
20rows/121IDs desktop allocation494.914->207.477KiB/query (58.1% less);30-call
CPU medians79->70ms off and76->71ms simulated-on. Empty query adds181bytes;
all N+1 traversals remain. This does not remove the native40-59ms callback.

Safe conditional idle reload completed; new API readiness confirmed in Forever
70938/16001. Three same-VM query pairs over51IDs allocate22464->10800bytes
(51.9% less); exact key sets match. CPU medians0.0608->0.0577ms are close and uncontrolled, so no
FPS claim. SourceSyndicator; profilertrue/scriptProfile0/caps120/30 unchanged.
Queries used locals only; no diagnostic global/frame/wrapper/timer remains.
Fresh2824-file source/history checkpoint+126settings metadata preceded edit;
other1073Lua and newer tooltip/EBS/unitframe work preserved; Syndicator41files
unchanged. No publication/manual sync or item/mail/queue actions by agent.

Native whole workflows/provider-off/other clients/actual cast edges and bank/mail
readiness/populated timing remain. Quick pause uses resume4-20261114T222014Z/CANCEL
first, then stop owned workers/children; save small delta. Reload only if requested
on pause. Historical pause3/C0 records below are superseded by this resumption.
[Exact sources, samples, native scope and next steps](validation/passive-inventory-item-ids-2026-11-14.json).

14 November second RESUMPTION verified: full LHO goal remains ACTIVE.
Current 384scripts/1072syntax PASS; all Lua stable. Professions748cff40
now removes private catalogue seen-record allocations with lazy rank/key arrays;
public rows/references, alias/revocation/rank order, errors, reads and cadence kept.
New durable e34a52c2:3pairs/3063checks/145scenarios;8compiled bad controls;static
peer PASS.121-entry desktop allocation23.96→10.11KiB/query;CPU190→183us median,
overlapping ranges and slower individual samples retained. No native FPS claim.
Fresh2815-file/history checkpoint+126settingsmetadata precedes edit. Other1071Lua,
257assets/85options/7defaults/5licenses unchanged;90copiesmatch;Syndicator41unchanged.
Earlier Craft615d4be and Init69ee82e retained; newer user/group-hover work preserved.
Native27local-only queries after14:44CET reload measured full-list3.54–4.20ms and
121-row catalogue0.90–1.08ms/110672bytes;normal cache hits0.001–0.0068ms/0bytes.
Passive46.593s counters had2Flux ticks>100ms; not callback/FPS attribution.
Unrelated native bag fallback rebuilds all3kinds in actual-source replay, but is
needed for immediate pre-provider live zero/refill. No invalidation suppression.
No watcher installed; saved diagnostic root preservation/coverage gap recorded.
No reload this pass and no temporary global/frame/hook/watch to clean up. Native
after-candidate/all-client/input/taint/pixel checks plus bank/mail races/readiness
and populated-mail latency decision remain. Foreground/background read-only input
permission retained. Quick pause: resume3-20261114T160712Z/CANCEL +activejob/CANCEL,
stop owned child first; no automatic reload unless requested. No publication/sync.
[Current native measurements, source comparisons and remaining work](validation/profession-catalogue-allocation-2026-11-14.json).

14 November COMPLETE PAUSE AGAIN — requested /reload submitted 2026-11-14T14:44:27.872850+01:00.
Forever40032/window7995860 verified; reload/settings rewrite observed; no focus
change. No further tests/chat probes after reload. Treat old diagnostics/counters
as cleared. Resume only on explicit "continue"; original broad goal remains.
Current Craft615d4be and Init69ee82e are applied;383scripts/1071syntax PASS,
normalized Lua still matches; final pre-pause docs validation PASS. Preserve newer
group-hover/input work. All settings/assets/features/cadence remain as recorded.
Latest explicit user permission allows automatic read-only profiling chat input
with WoW foreground OR background. Keep focus unchanged and no item/mail/queue or
profiler-setting actions. Two preflight queries succeeded before this reload:
70938/interface16001, scriptProfile0, native profiler true, Syndicator; recipes
5heal/2mana/8bandage. No timing batch/before-after comparison ran yet.
Both account variants and lazy/memo Craft variants stay external/rejected.
Bank/mail producer races/native readiness/latency decision remain pending.
Root/job CANCEL flags set; workers stopped, no active owned child. On continue,
read exact pause record, inspect current source, intentionally clear owned flags,
verify fresh client context and re-add diagnostics only if needed. Next native
slice is short recipe timing plus passive natural cast/item event attribution.
[Exact pause state, new permission, reload boundary and resume order](validation/lag-hotspots-pause-final-2026-11-14.json).

14 November LHO RESUMED by explicit user instruction; full original scope active.
Previous client reload13:27CET is retained; old temporary diagnostics are cleared.
Fresh2,806-file source/history checkpoint +125settings metadata precedes edits.
Current baseline380scripts/1068syntax PASS. Craft615d4be now removes private
recipe/effective tuple allocation and hoists the stateless comparator; every live
query, count/metadata order, fresh output row and existing cache/cadence remains.
Three source pairs/4020checks/90scenarios,3380 independent mixed-filter assertions,
8controls and two peer reviews PASS.500recipes/10selections allocate428–508KiB
less in desktop samples; CPU mixed, no native FPS/retained heap claim.
Earlier Init69ee82e notification copy fix is included in current full validation.
Both account shortcuts remain external/rejected:100-character miss query67us
became123us with guards; no per-bag account rescan existed.

Current whole383scripts/1071syntax PASS, all Lua stable; includes the newer
group-hover owner's changes, preserved against its own identities. Source guard:
1065 other Lua/257assets/84other options/7defaults/5licenses unchanged; one binding
file belongs to that concurrent owner.90 performance-owner copies match read-only;
external Syndicator41 files unchanged. No publication/manual sync/settings writes.
User explicitly permits background read-only profiling chat input for this goal.
Approval issue resolved; foreground/desktop guard still sent0commands. No new
temporary probe is installed; native timing is pending, not inferred from mocks.
Quick pause: cancel active child first via recorded CANCEL paths; all long suites
are cancellable, direct focused tests<=5s. Save delta/interrupt workers; no automatic
reload on a future pause unless requested. Bank/mail authority and native gaps remain.
[Current resume state, permission and pause controls](validation/lag-hotspots-resumed-2026-11-14.json).

14 November LHO continuation sealed: five additional runtime owners reduce
profession scan/output-lookup allocations, warm bulk capacity reads and large AH
grid repaint work. Fresh2,792-file checkpoint precedes edits. Three paired source
comparisons/slice;770 profession/capacity checks and13 controls; AH206,520 new
checks/11,404 geometry checks/17 controls/44 existing scripts; independent reviews
PASS. Current combined379 scripts/1,067 syntax PASS with every Lua hash stable.
Original maxN AH native slot pool retained; eager regions paint only on viewport
visits. Small7/20-row desktop cases add10–40us/refresh and20-row warm allocations
add44KB/10 refreshes; no extra passive tooltip queries/callbacks or cadence change.
Source guard:1,057 other Lua/257 assets/85 options/7 defaults/5 licenses unchanged;
80 cumulative runtime copies match across five installations read-only; external
Syndicator41 files unchanged. New files need a later reload; disk identity does
not prove loaded code. Empty-mailbox native observation is separate and unpaired.
Actual-source closed-bank/stale-mail counterexamples remain unresolved; no bank
or mail remedy was applied. User requires populated native timing before accepting
the exceptional mail delay. Broad goal remains active; native whole-workflow FPS,
other clients, provider-off, pixels/controller/secure-VM acceptance remain pending.
[Current identities, results and remaining work](validation/lag-hotspots-continuation-2026-11-14.json).

14 November casting/inventory lag (LAG-HOTSPOTS-20261114; LHO-01–13):
pre-edit 367 scripts/1,055 syntax PASS with unchanged source; external 2,781-file
source/history checkpoint and 125 settings metadata entries, no private copy.
Eight measured slices now change eleven runtime owners: protected cast/VFX helpers,
same-call macro metadata, dirty-bank aggregation/publication retries, merged potion
needs, live mail capacity, bulk merchant queue retirement and hidden merchant paints.
Three pairs/slice; 46,925 focused checks/set; 71 compiled harmful controls rejected.
Final 375 scripts/1,063 syntax PASS; full source stable throughout. Craft/pending
integration adds 380 checks/120 scenarios. Independent reviews caught and fixed
two bank retry/reentry cases; native getters slowed the AH paint experiment, so
original UI bytes were restored. All 257 assets/XML/TOCs, 85 options/bindings,
7 defaults/settings owners and 5 license files unchanged; all 55 owned files match
across five installed copies read-only; external Syndicator's 41 files unchanged.
Forever70938 native watch:2 gaps52–55ms,0observedFluxcallbacks>10ms,0newLuaerrors;
not FPS attribution. After user reload and a specific foreground exception, food
rank4 starts/stops were submitted; Interrupted and eight Pumpernickel/count8 are
observed with cast cleared. No buying/selling/deletion, craft materials, focus
activation, profiler preferences, manual sync or publication. Other native timing,
provider-off/client/pixel/controller acceptance remains pending. Documentation validator PASS.
[Requirements, remaining acceptance and evidence](LAG_HOTSPOT_OPTIMIZATION.md).

13 November side-grid border/layering (MINIMAP-SIDE-BORDER-20261113;
REQ-MBL-24/25): the screenshot's clarified defect was minimap cluster/clock
layering over buttons. The screen-side root/gate/native-template widgets now use
HIGH; embedded mode restores MEDIUM. Actual FluxBorder is applied once to a
mouse-disabled decorative host inside the existing secure visibility gate.
Border/backdrop inherit hover and secure combat hiding, scale and inactive/empty
grid visibility. The backdrop stays above native chrome but below buttons, with
border below existing flyout arrows. Native map/clock frames and handlers, grid
geometry, saved settings/actions and dynamic minimum behavior are preserved.
2794 actual border/arrow checks,30 atlas/legacy-scale cases,seven harmful controls,
three paired layer trials and nine existing integration scripts PASS. Broad
snapshot:341 pass/four unrelated auction failures;1033 syntax PASS. Concurrent
auction work is preserved; the snapshot is not a claim about later global files.
External2724-file source/history checkpoint and99 settings metadata verified;
private values not copied. No new poll/event/driver;one lazy host plus the shared
border's two frames/normal textures. Native visual/input/taint/controller/CPU/FPS
remain NOT RUN; reload out of combat and use the retained user-native route.
No foreground/input, settings/profiler write, manual sync or publication.
[Requirements and acceptance](MINIMAP_EXTRA_LAYOUT.md#screen-side-border-and-minimap-clock-layering);
[evidence](validation/minimap-side-border-2026-11-13.json).

13 November action/badge/extra counts (ACTION-COUNT-REFRESH-20261113; ACR-01–05): normal bars now receive light bag-count publications; validated spell-use events refresh count/tint through existing coalesced lanes. Count-held form settle also restores badge tint. Two watch owners; no new frame/timer/poll/hook/scan or secure action change. Read-only Gethe five-client pins and Bartender4/LibActionButton/installed ButtonForge comparison retained. 666 focused checks across five client models/both providers; three exact checkpoint pairs reject224 old failures; seven harmful controls rejected. Full343scripts/1031syntax PASS with current complete manifest. External2712-file source/history checkpoint and47 settings metadata verified; private values not copied. Concurrent auction/minimap work preserved. Native event delivery/operation/taint/pixels/controller/CPU/FPS NOT RUN; existing user-native route retained. No foreground/input, settings/profiler writes, manual sync or publication.
[Requirements, comparison and native steps](ACTION_COUNT_REFRESH.md); [evidence](validation/action-count-refresh-2026-11-13.json).

13 November dynamic minimap buttons (MINIMAP-DYNAMIC-20261113; REQ-MBL-22/23)
supersedes the earlier growth/movement choices: Dynamic button count keeps the
configured count as a saved minimum. With fifteen full slots, carrying offers
sixteen; cancel/drop elsewhere returns to fifteen; filling the preview keeps
sixteen. Deleting assignments compacts toward the minimum, including interior
holes, without renumbering saved indices. Both layouts share this behavior;
hide-empty may still hide screen-side minimum placeholders. The independent
movement control is removed: Always shown automatically reserves room for
minimap/Questie/objectives/auras; mouseover overlays their normal dock. The old
sideMoveFrames value stays saved but is ignored. Cursor observation also covers
active embedded dynamic layouts; no new frame/timer/poll/native API is added.
10480 dynamic checks/30 layout-scale cases/six harmful controls, paired baseline
and candidate (three trials per layout), nine existing integration scripts and
full 342 scripts/1030 syntax PASS for the captured snapshot. Later concurrent
action-count edits stale global evidence; task-owned source identities match.
External 2706-file source/history checkpoint
and 99 settings metadata verified; private values not copied. Native input/taint/
pixels/persistence/controller/CPU/FPS remain NOT RUN. No foreground/input,
settings/profiler write, manual sync or publication. Reload outside combat and
follow the retained user-managed native reproduction route.
[Current requirements and acceptance](MINIMAP_EXTRA_LAYOUT.md#dynamic-minimum-and-automatic-frame-movement);
[evidence](validation/minimap-dynamic-2026-11-13.json).

13 November minimap extra-button visibility (MINIMAP-VISIBILITY-20261113;
REQ-MBL-18–21): optional screen-side empty-slot filtering preserves numbered
assignments and reveals one drop target while carrying an action. Optional shared
auto-growth adds one slot after a full successful drop, up to 120. Movement can
be disabled for minimap/Questie/objectives/auras. Always shown or mouseover mode
combines with the existing secure combat-hide toggle; hover freezes during
combat and embedded buttons ignore side-only visibility/empty filtering. Defaults
retain the current layout. One 0.1s hover ticker runs only in active side mouseover
mode and stops in combat/embedded/disabled/always mode; cursor observation is
scoped to active side hide-empty mode. No input-capturing frame is added.
4540 focused checks/15 scale cases/5 harmful controls and eight existing
layout/options/action/ownership scripts PASS. Full 341 scripts/1029 syntax PASS;
two transient auction failures during concurrent edits passed on the full rerun.
Verified external 2697-file source/history checkpoint and 99 settings metadata;
no private settings copy, foreground/input, settings/profiler write, manual sync
or publication. Native input/taint/pixels/controller/persistence/CPU/FPS remain
NOT RUN; reload out of combat and follow the retained user-managed reproduction.
[Requirements and acceptance](MINIMAP_EXTRA_LAYOUT.md#empty-slots-automatic-growth-and-optional-overlay-visibility);
[evidence](validation/minimap-visibility-2026-11-13.json).

13 November tooltip/meter errors (SECRET-UI-20261113): Flux unit/pet/raid/preview
hovers now use one private reusable native-template tooltip; shared GameTooltip
state and health mixin methods stay native. Meter menus/configuration remain
with actual Blizzard dropdown clicks; addon generation/open/pick removed. Saved
layout requests/history/segments retained. Automatic native type/window/Current
application is intentionally pending a verified clean route. Meter106checks,
three baseline pairs/three harmful controls;tooltip three baseline pairs/two
harmful controls;337 scripts/1025 Lua syntax files PASS.
External2690-file source/history checkpoint and127 settings metadata verified;
36 pinned source records. Reload needed to clear previously tainted objects.
Native secret/taint/pixels/controller/CPU/FPS NOT RUN; user retest retained. No
client control, settings/profiler writes, manual sync or publication.
[Requirements, sources and acceptance](SECRET_TOOLTIP_METER_ERRORS.md).

13 November combat-hide scope (MINIMAP-SIDE-COMBAT-20261113;REQ-MBL-17): the setting
stays visible while embedded and applies only to normal-map screen-side buttons.
Embedding removes the existing combat driver; embedded grid remains visible in
combat. Saved hideInCombat persists and resumes on returning to the side layout.
UI label/help clarify that scope; capability gating and deferred protected layout
remain. Two runtime owners;no new frame,event,timer,hook,poll or native API.
50,034 grid/113 map/2,287 aura/168 flyout/6,407 options checks PASS;three matched
runs reject exact baseline and3harmful controls. Full snapshot 324 scripts/1,006
syntax PASS;task files remain current. Concurrent later auction edits are preserved;
global source freshness remains pending for that unrelated work. External
2,652-file source/history checkpoint and103settings metadata verified. Native
pixels/input/controller/persistence/taint/FPS NOT RUN;user-native route retained.
No client control,private settings/profiler writes,sync,commit or publication.
[Requirement](MINIMAP_EXTRA_LAYOUT.md#combat-hiding-applies-only-to-the-screen-side-grid); [evidence](validation/minimap-side-combat-2026-11-13.json).


13 November side-grid scale normalization (MINIMAP-SCALE-BASIS-20261113;REQ-MBL-16):
new displayed 100% is the previous 85% size and remains the default. The slider is
10–200%, effective frame scale0.085–1.7. Legacy explicit scales convert by /0.85
without rounding or rewriting records; new choices mark version2 to prevent repeat
conversion. Old values beyond the new ceiling are capped by new200%;raw data stays.
Automatic columns, zero padding, shared actions, aura/flyout geometry and combat
queues retained. Two runtime owners; no new frame/event/timer/hook/poll/native API.
50,007 grid checks;113 map/2,287 aura/168 flyout/6,397 options checks PASS. Three
actual checkpoint comparisons preserve9,408 geometry fields/run for old25–170 and
new100=old85;four harmful controls rejected. Full322scripts/1,004syntax PASS and
current manifest verified. External2,644-file source/history checkpoint and103
settings metadata entries verified;no private contents copied. Native pixels,
input/controller/persistence/taint/FPS remain NOT RUN;existing user-native route
retained. No client control,settings/profiler file write,sync,commit or publication.
[Current requirement](MINIMAP_EXTRA_LAYOUT.md#scale-normalization-100-equals-the-previous-85); [evidence](validation/minimap-scale-basis-2026-11-13.json).


13 November automatic minimap grids (MINIMAP-AUTO-LAYOUT-20261113;REQ-MBL-12–15):
both layouts now choose columns and largest fitted button size from count/space.
Embedded minimap size is automatic; embedded columns/map-size and side-column
controls removed. Screen-side whole-grid scale remains 25–200%, default100%; every scale refits
above Flux Window. User screenshot gap follow-up removes container/screen/start/
window padding and fractional-row slack. Completed side columns touch the window;
embedded buttons touch the map. Map/tracker/aura reservation follows scaled width. Downward side
column order, shared numbered actions, widget reuse, hidden-tab/window state,
flyouts and combat deferral retained. Retired saved keys preserved but ignored;
sideScale preserved and extended. Three runtime owners; no new frame,event,timer,
ticker,hook,polling or native API.48,866grid/113map/2,287aura/168flyout checks;6,397
options-navigation checks;three matched pairs/scenario;11 external and4 map harmful
controls PASS. Full322scripts/1,004syntax PASS,current complete manifest verified.
Fresh external2,638-file source/history checkpoint and103settings metadata verified.
Existing dated Gethe pins/direct implementation/user-native route retained;native
pixels/input/taint/controller/persistence/FPS NOT RUN. No client control,private
settings/profiler write,manual sync,commit or publication.
[Current requirements](MINIMAP_EXTRA_LAYOUT.md#current-behavior-automatic-grids-and-screen-side-grid-scale); [evidence](validation/minimap-auto-layout-2026-11-13.json).


13 November screen-side resize/aura follow-up (MINIMAP-SIDE-AURA-20261113;
REQ-MBL-10–11): the existing 25–100% button-size slider now scales after height
fitting, so crowded 120-slot layouts respond at 50%/25%. Defaults, shared actions,
column order/bounds and saved setting identities stay intact. Beside-map buttons
now reserve the same left offset for native BuffFrame/DebuffFrame. Existing aura
placement runs from shared strip layout before the hidden branch, restoring old
positions for below/off/embedded states. Native aura content/style/input remains
Blizzard-owned; combat/Edit Mode guards retained. Two runtime owners; no new frame,
event, timer, ticker, hook or polling. 3,415 resize +1,855 aura checks, three matched
pairs per scenario and five harmful controls PASS; full 322 scripts/1,004 syntax
PASS with the complete current Lua manifest verified. Documentation validator PASS.
23 narrow Gethe records/21 Git blobs verified at retained source pins. Fresh
external 2,630-file/source-history checkpoint and 69 settings metadata entries
verified; no private contents copied. Direct implementation/user-native route
retained; native pixels/input/controller/persistence/taint/FPS NOT RUN. No client
control, settings/profiler write, manual sync, commit or publication.
[Requirements and native checks](MINIMAP_EXTRA_LAYOUT.md#follow-up-screen-side-resizing-and-aura-placement); [evidence](validation/minimap-side-aura-2026-11-13.json).


13 November Syndicator continuity (SYNDICATOR-SYNC-20261113; SYN-SYNC-01-05):
while delegated, FluxUI saves Syndicator's live v2 root by reference, including
alts/deletions. Next standalone startup imports detached facts once; later reloads
retain standalone changes. Exact three-way field/container comparisons update
unchanged stale external data; independent external edits/deletions and current
native cash/tokens win. No scan timestamps are fabricated. Dense slots, offsets,
capacities and list/auction metadata retained; no phantom bank tabs.
Transition-only notifications refresh views/search without alt live-player changes;
guild/void callbacks unchanged. No new frame/event/timer/subscription/poll; existing
scanner records capacity without extra native queries. 309 focused checks and three
harmful controls PASS across five desktop models; full snapshot320 scripts/1002
syntax PASS, task sources still match. A new concurrent trinket recovery test after
suite enumeration now passes200 checks after its separate source edits; unrelated
work preserved and whole-workspace freshness remains pending. External2612-file/source-history checkpoint and58
settings metadata entries verified; Syndicator290 read-only reference, ARR preserved.
Native persistence/Baganator pixels/taint/CPU/FPS pending; existing user reproduction
route retained. No client input/focus, private settings/profiler write, manual
installation sync, commit or publication.
[Requirements and native checks](SYNDICATOR_SYNC.md); [evidence](validation/syndicator-sync-2026-11-13.json).

13 November minimap layouts (MINIMAP-LAYOUT-20261113; REQ-MBL-01–09): shared character
slots now support 1–120 buttons; embedded columns auto-fit beside a 40–100% square
right-aligned map. Optional normal-map side layout defaults off; 1/2 columns retain
44-point buttons when space permits; 3+ fit two-column width and can shrink further.
Fill down the rightmost column to above Flux Window, then continue left. Start
below map or beside it from screen top; native/Questie docks reserve matching room.
Secure combat-hide option covers buttons/arrows/open flyouts and releases Escape;
unsupported secure engines explain unavailable. All structural changes defer;
queued combat embed/restore reconciles correctly. Hidden slots keep actions and
widgets; existing cadence/input/integrations retained. 760 focused checks; 22 harmful
controls; exact old baseline rejected; combined 320 scripts/1002 syntax PASS (319/1001
full run plus one concurrently added test checked separately). Final owned sources pass scoped retests; unrelated concurrent
inventory edits leave global freshness pending. 46 fresh Gethe source
records/36 Git blobs verified; Forever pin now bebcb6bf309cf41b41bd74f8ca651e6a105b2676.
External 2608-file/source-history checkpoint and 69 settings metadata verified.
Eight task runtime owners; unrelated concurrent inventory work preserved. No new
addon poll/ticker/timer. Direct implementation/user-native route retained; native
pixels/input/persistence/controller/taint/FPS/memory NOT RUN. No client control,
settings/profiler write, manual sync, commit or publication.
[Requirements and native checks](MINIMAP_EXTRA_LAYOUT.md); [evidence](validation/minimap-layout-2026-11-13.json).


11 November all-consumable audit (CONSUMABLE-ALL-BUTTON-AUDIT-20261111;
CGLC-23 through CGLC-27): all seven real Create paths and both grid count methods
run together across five models, both providers and two gem policies. Repeated
loading, charged remnants, isolated depletion/refill and regen placeholders PASS.
2,580 checks; old native-failing source 940/current 0 in three matched pairs;
ten harmful controls rejected. One shared watcher; 100 use signals coalesce to
one immediate and one 100ms settle callback, 14 recounts; 100 unrelated events add 0;
idle 12s adds 0 scans/timers. Full 308 scripts/981 syntax PASS; manifest current.
No production Lua/XML/TOC changes; one new test. External 2,585-file source/history
checkpoint and 55 settings metadata entries verified; 75 installed runtime copies
match user sync. Current repair native acceptance/FPS/taint/pixels/input remains
NOT RUN. No client focus/input, settings/profiler write, manual sync or publication.
[Coverage, source ownership and native limits](COMBAT_GRID_LIVE_COUNTS.md#all-seven-real-button-modules-audited-together).

11 November native loading-hold fix (CONSUMABLE-LOAD-END-20261111;CGLC-19 through
CGLC-22): failing-state capture proves food 1 with every source 0 while inventory
is reliable and Best's loading latch remains open. Ordinary bag events cannot
release it. One Inventory handler now completes unfinished loads on validated
optional LOADING_SCREEN_DISABLED, restarts cancelled existing slot refresh and
reuses bounded portal recovery. Normal PEW/duplicate completion add no work;
newer loads remain protected. All seven kinds/providers/five models covered.
2,230 checks; exact checkpoint fails 660; three matched pairs and five controls;
full 307 scripts/980 syntax PASS with current manifest. One runtime owner and
one test added; one event subscription; no new frame/ticker/timer call site,
background polling, settings or action writes. Five pinned blobs and external
2,583-file source/history checkpoint verified; 55 settings metadata entries;
all five installed runtime copies match via user sync. Prior candidate FAILED
natively; new handler symptom/taint/pixels/input/FPS acceptance NOT RUN. Reload
and retest loading/depletion; retain /fluxinv buttons output during recurrence.
No foreground/input, profiler write, manual sync, commit or publication.
[Native evidence and completion recovery](COMBAT_GRID_LIVE_COUNTS.md#native-capture-loading-completion-left-open).

11 November consumable screenshot follow-up (COUNT-SOURCE-RECONCILIATION-20261111;
CGLC-14 through CGLC-18): all seven kinds and other assigned item faces share
count-source/recovery corrections. Actual world entry releases an orphaned
open loading latch; startup during real loading remains held. The existing
portal timer publishes inventory count recovery even without an identity change.
A valid carried-only modern zero no longer falls through to a stale deprecated
positive; missing/error and extended-bank compatibility remain. Optional
`/fluxinv buttons` captures physical slots, APIs, provider/text/hold facts once;
no automatic polling, new event/frame/timer/hook, settings or protected writes.
2,104 hold/diagnostic +245 source checks PASS; exact checkpoint fails 583/150;
three matched pairs per workstream and eight harmful controls rejected.
Full 306 scripts/979 syntax PASS; normalized manifest current; four runtime
owners only and two new tests. 22 fresh pinned Gethe blobs verified; external
2,580-file source/history checkpoint and 55 settings metadata entries. All 20
installed runtime copies match via user sync. User's healthy Syndicator/reliable/
no-hold sample and unbound gem do not explain the intermittent screenshot.
Follow-up food/water probe prints no rows; raw API agreement is unverified.
Native candidate symptom/pixels/taint/input/FPS remains NOT RUN; reload and
capture `/fluxinv buttons` during recurrence before another reload. No client
input, settings/profiler write, manual sync or publication.
[Requirements and remaining native acceptance](COMBAT_GRID_LIVE_COUNTS.md#screenshot-follow-up-count-sources-and-loading-holds).

10 November passive pass 3 (PASSIVE-PERFORMANCE-PASS3-20261110; PP3-01–06;
PP3-H01–12): twelve new hotspots across eight loaded runtime owners. Core numeric/
aura/checked helpers reuse callbacks; Index avoids normalized tables and full
first-location result construction. Mana/swing owned styles settle without slowing
live movement/values; raid flags recycle after paint. Active Classic character
calculations drop unused metadata/palette work; quality keeps every query/sink.
Three pairs/workstream; 99,781 focused checks/set; 57 harmful controls rejected.
Full 303 scripts / 975 syntax PASS; source stable throughout. One obsolete rebind
mutation now breaks both cleanup steps; unchanged functional assertion rejects it.
Generated 1,008 sources / 607 reachable / 427 settings / 24 saved roots. Documentation validator PASS.
21 source records / 10 Git blobs verified; canonical native fade replay and
35 setter-return checks. 252 appearance files / 80 options-binding sources unchanged.
Fresh party/vendor fixes and inactive character copies are byte-preserved.
Concurrent ConsumableBind/Paint and use-event test edits are retained and included
in the combined full run; other runtime owners match the checkpoint. External
2,561-file/history checkpoint; settings
metadata only. Native FPS/memory/pixels/taint/input pending; no input, preferences/
profiler write, manual sync or publication. Unrelated party/raid work stays paused.
[Findings, comparisons and native limits](PASSIVE_PERFORMANCE_PASS3.md).

10 November combat grid use/depletion follow-up (COMBAT-GRID-USE-EVENTS-20261110;
CGLC-07–13): user confirmed dark gem1 after use on Forever/Syndicator; wants dark0
in combat and next owned item/empty placeholder OOC for all seven kinds/providers.
Cooldown-only notifications and wrong nonblank cached digits now refresh. Shared
watch has one immediate plus one100ms settle pass; no idle ticker or predicted
decrement. Reliable exhausted gem clears sticky face; gem/stone selection and
charge/refill recovery use existing owners. Tint follows displayed item, including
prepared macro faces. Combat actions and loading holds remain.
1219use +672transition +2175prior checks PASS; three matched pairs each workstream;
12harmful controls rejected. Full304scripts/976syntax PASS; entire source manifest
matches. Hidden340-check trace/budgets and unrelated-bag zero-scan behavior retained.
Three runtime owners; two new tests; two existing fixture expectations updated to
the clarified behavior.22exact Gethe records; external2566-file/history checkpoint;
33initial+22Anniversary settings metadata only. All15installed runtime copies match
through user sync; no manual propagation. Candidate native symptom/taint/pixels/
input/FPS remains NOT RUN; reload and user retest required. No input/focus,
settings/profiler write, manual sync or publication.
[Correction, regression and native steps](COMBAT_GRID_LIVE_COUNTS.md).

10 November vendor Junk tab freeze fix (VENDOR-JUNK-TAB-FREEZE-20261110):
two runtime owners; name snapshots remove comparator loads; visual/item completions
share the existing 200 ms retry; reentrant/unchanged scroll painting is suppressed.
Three matched pairs across five client models: 400 cold entries request
13,768→1,200 loads; 400 completions rebuild 400→1 times and paint 6,834→17 rows.
85 focused checks PASS; four harmful controls rejected; vendor/timer regressions PASS.
Full run: 295 scripts PASS, two raid-aura failures amid concurrent unrelated edits;
969 syntax PASS. No clean current full-suite or native freeze/FPS/pixels/taint/input
acceptance claimed. Concurrent edits retained; exact Junk sources match full run.
External 2,545-file/history checkpoint verified; four settings metadata entries only.
No input/focus, settings/profiler write, manual sync or publication. Reload and
user-performed vendor/Junk retest pending. Fresh upstream commit lookup unavailable.
[Cause, fix, evidence and native limits](VENDOR_JUNK_TAB_FREEZE.md).

10 November combat grid live counts (COMBAT-GRID-LIVE-COUNTS-20261110;
CGLC-01–06): food/water/bandage/potions/gem/healthstone reach zero with both
providers. Syndicator's native fallback now includes both conjured kinds;
count/tint and ownership use live carried copies while metadata delays publishing.
Same-frame bag bursts coalesce; combat actions and loading holds remain.
Three matched pairs: 2,175 checks PASS; checkpoint rejects 244; seven harmful
controls rejected. Forty provider burst fixtures: recounts2,500→40, native count
queries2,500→159; no combat scans/rebinds/new frames. Existing craft/hidden-button
regressions pass. Full suite completed297scripts/969syntax PASS; task source hashes
match; unrelated subsequent/concurrent vendor/raid edits retain separate acceptance.
Final docs check has four stale inventory/verification records in concurrently edited
raid/debuff owners; own task sources match all passing focused checks.
Twenty-two pinned Gethe records verified across five clients. External2,550-file/
history checkpoint;33settings metadata entries read-only. Native input/pixels/taint/
FPS/memory NOT RUN; no client input, settings/profiler write, manual sync or publication.
User-managed Retail-only writes and prior party/raid native pause retained.
[Fix, comparisons and native steps](COMBAT_GRID_LIVE_COUNTS.md).

10 November additional passive optimization (PASSIVE-PERFORMANCE-PASS2-20261110;
PP2-01–06, PP2-H01–10): ten new hotspots across eight runtime files. Combat
class-resource retry storms coalesce; synchronous cast text shares a revision-guarded
clock sample; raid prediction uses scalars. Parked Extra Buttons stop checked/count/
metadata work, with count/tint/equipped state refreshed before first visible paint.
Core protected/range helpers and meter timer election reuse functions; collector
keeps linear child snapshots and all discovery cadence with fewer pattern matches.
Three pairs/workstream; 783 focused checks/set; 60 harmful controls rejected.
Full 295 scripts / 967 syntax PASS; exact source matches. Generated 1,000 sources,
607 reachable files, 427 settings and 24 SavedVariables roots. Documentation validator PASS.
25 pinned records / 20 Git blobs verified; Forever advanced to 4cd0ab752a77.
252 appearance files / 80 options-binding sources and all other runtime owners
unchanged, including prior combat/resource fixes. External 2,543-file/history
checkpoint; settings metadata only. Native FPS/memory/pixels/taint/input pending;
no client input, preferences/profiler writes, manual sync or publication. Guild/
void callbacks and unrelated party/raid feature work remain excluded.
[Findings, comparisons and limits](PASSIVE_PERFORMANCE_PASS2.md).

10 November resource-effects follow-up (RESOURCE-EFFECTS-PERFORMANCE-20261110;
RFX-01–06): power ghost bursts coalesce at the original After0 boundary;
1,000 same-frame paints queue 1 callback instead of 1,000; unchanged public sinks
retry only when needed. Secret animation Lua callbacks fall 120→0 in 0.5 s/240 Hz.
Prepared shown helper containers use texture visibility and active-only drivers;
shared spark guards geometry before arithmetic; eligible HUD main bars prewarm
unchanged pulse trees. Bounded dormant allocation tradeoff recorded, no idle driver.
Three pairs/workstream; 122 Shared/168 PCO checks; 9+12 controls; 3×84 combined
checks and 2 disconnection controls. Full 290 scripts/962 syntax PASS; source attested.
Documentation validator PASS: 995 sources, 607 reachable files, 16,146 local links.
88 pinned records/54 blobs and 50 ownership checks; Frame Show/Hide correction.
Earlier partition/value painter and all other runtime owners byte-preserved.
252 appearance files/80 options-binding sources unchanged; external 2,539-file/history
checkpoint; settings metadata only. No native FX/taint/pixels/FPS/input acceptance,
settings/profiler write, manual sync or publication. Prior scoped pauses remain.
[Changes, tradeoffs and evidence](RESOURCE_EFFECTS_PERFORMANCE.md).

10 November combat-invite power partition correction (POWER-PARTITION-COMBAT-JOIN-20261110;
PWRJOIN-01–06): native user trace exposed protected SetHeight/Show in ordinary
post-reveal painting. Shared partition now defers structural geometry before all
text-anchor/prediction/layout mutations; native reveal and value paints continue.
Absent prepared slots retain unknown resource capability so combat joins have a
ready power bar. Existing queue coalesces per frame; Party retains its regen owner.
675 focused checks/15 cases across five clients; three exact-baseline pairs;
eight harmful controls rejected; full 288 scripts / 960 syntax PASS. Documentation
validator PASS: 993 sources / 607 reachable / 16,131 local links. 44 pinned
source records / 31 blobs verified. Only one runtime file changed; earlier 23
performance owners unchanged. External 2,536-file/history checkpoint; settings
metadata only. No native retest/pixels/taint/FPS claim, input/focus, settings/profiler
write, manual sync or publication. Prior mocks omitted protected child permissions.
[Cause, correction and native limits](POWER_PARTITION_COMBAT_JOIN.md).

10 November passive performance optimization (PASSIVE-PERFORMANCE-OPTIMIZATION-20261110;
PPO-01–06): all 24 audited candidates optimized with preserved nominal cadence,
features and tested geometry/input/lifecycle behavior. Three exact-checkpoint pairs
per workstream; 23 runtime files, seven new tests. Full 287 scripts / 959 syntax
PASS; current source matches validation and comparison hashes. Documentation
validator PASS: 992 sources / 607 reachable / 16,117 local links; records current. Native reset reads,
secret sinks, sparse-slot probes and complete provider validation remain where
correctness requires them. 31 pinned source records / 25 unique Git blobs verified.
252 appearance/XML/TOC files and 79 options/binding sources byte-preserved.
External 2,525-file/source-history checkpoint; settings metadata only. No native
FPS/pixels/taint/input acceptance, client input, settings/profiler writes, manual
sync, commit or publication. Scoped optimization includes readable raid fallback;
unrelated party/raid feature work and native sessions remain paused.
[Before/after results and constraints](PASSIVE_PERFORMANCE_OPTIMIZATION.md).

10 November passive performance audit (PASSIVE-PERFORMANCE-AUDIT-20261110;
REQ-RPF-01–05): 24 current optimization candidates plus 2 retained feature costs.
Priority: per-mob group/pet threat ranking; per-frame nameplate layout checks;
settled aura styling and explicit native full-aura rebuild requests; idle observers;
mail/provider bursts. 39 synthetic replay scenarios load unchanged production code
or exact verified native methods; five existing focused regressions PASS. Five
fresh Gethe branch pins; 21 source records / 17 unique blobs verified. All 953 Lua
byte identities unchanged. No runtime/settings/profiler/client-input/sync/publication
change; guild/void callbacks excluded. Actual native CPU/FPS/taint/pixels/memory
remain NOT RUN. Existing generated minimap docs/verification have 10 stale issues;
unrelated generated records not regenerated. Party/raid implementation/native-test
pause preserved. [Findings and optimization order](PASSIVE_PERFORMANCE_AUDIT_2026-11-10.md).

9 November Forever native performance follow-up (FOREVER-NATIVE-PERFORMANCE-20261109;
REQ-RF-99): actual background-client preview stress completed with explicit
targeted diagnostic-input authorization. Solo/OOC only; server combat/roster APIs
untouched. Cold40-member preview196.1003ms, warm11.1176ms; warm party4.8791ms.
These single trials do not measure live joins or an FPS improvement. Fixed secret
resource-pulse geometry arithmetic and permission-gated vendor checkbox mouse
setters, reusing the combat queue.185 pulse/285 vendor/17050 tint checks PASS;
three vendor pairs and four harmful controls; full276 scripts/946 syntax PASS.
Ten exact API blobs;15 installed file copies match. Old debuff reader is absent.
Diagnostic18:07 errors were my lost-table readback after reload; commands guarded,
original performance report restored with3843 equal values, preview/prefs restored.
Real combat joins/leaves/subgroups and merchant input remain pending. Final client
foreground preflight caused no input. Source/history checkpoints and private
recovery data remain external; no manual sync or publication.
[Detailed evidence and limitations](FOREVER_NATIVE_PERFORMANCE.md).

9 November all-client combat roster audit (COMBAT-GROUP-LIFECYCLE-20261109;
REQ-RF-98/83): checked current Blizzard secure header, visibility and event-manager
code across Retail, Forever, progression, Era and Anniversary. No new runtime
gap found. New regression executes the full native event-to-next-update manager
plus four callback orders:247385 checks over1800 transitions per run;three repeated
passes;six harmful controls rejected;50 exact source blobs and30 contracts.
Both party styles, solo/group/raid conversions, full/sparse/empty raids, subgroup
moves, MT changes, hidden parents, pets/targets and leave cleanup are covered.
Full274 scripts/944 syntax PASS; all current Lua matches the manifest and existing
runtime matches the external2463-source/history checkpoint.43 settings metadata
entries read-only;25 installed runtime copies match. No runtime change, game input,
settings/profiler write, manual sync or publication. Native taint/input/pixels/
latency acceptance remains NOT RUN. Preparation must complete before combat;
prepared roster changes do not wait for combat exit. [Mechanism, sources and
acceptance](COMBAT_GROUP_LIFECYCLE.md).

9 November steady party performance (PARTY-STEADY-PERFORMANCE-20261109;
REQ-RF-97): bar/prediction traffic now uses the existing shared painters without
full chrome/font/cast-cover rebuilds. Pet prediction is corrected, UNIT_PET is
owner-scoped, unchanged power text anchors are reused, and cold appearance events
refresh metadata immediately. Features, settings, range cadence and secure
roster/binding drivers remain. Five matched pairs/model remove936 full chrome,
800 pet style and3280 power-anchor operations in the replay; actual native lag
and FPS remain unmeasured.305 focused,1035 party and163 roster checks PASS;
full273 scripts/943 syntax PASS.51 exact upstream blobs across all five clients;
external2456-source/history checkpoint and43 read-only settings metadata entries.
All five installed copies match through existing sync. No game input, settings/
profiler writes, manual sync or publication. Prior manual testing route retained;
native latency/pixels/taint acceptance still pending. [Details and evidence](PARTY_STEADY_PERFORMANCE.md).

NAMEPLATE-QUEST-LAYOUT-20261109 (9 November) is a layout correctness change.
The existing0.25s quest poll reads public width/painted threat-width metadata and
reanchors only changed layout. Five models each retain1,000 settled polls with
zero extra data/text/frame/anchor work; geometry changes do not query quest data.
No new driver/event/hook/ticker or profiler change. Three alternating baseline/
candidate correctness pairs are not a native performance benchmark. CPU/FPS/
memory and native pixels/taint remain unmeasured.
[Raw scoped evidence](validation/nameplate-quest-layout-2026-11-09.json).

9 November supported combat text audit (DEBUFF-BINDING-AUDIT-20261109): renewed
user request checked against35 freshly fetched pinned Gethe files across Retail,
Forever, Classic progression, Era and Anniversary.16 checks execute the actual
Retail/Forever Lua validators: native dispel Texture registration rejects a
FontString; aura animations reject external health/resource targets. Native type
text supports content/symbols; duration text exposes only temporal color inputs;
direct aura color lookup requires aura access. No supported binding was found for
the existing numeric labels while Retail/Forever aura data is restricted. The
all-client combat numeric-color requirement remains OPEN; no runtime workaround
was installed. Prior forbidden read stays removed; portrait/native border path,
readable Classic colors, options and saved data remain. Existing focused17,050
checks PASS; owned runtime/test hashes unchanged from the correction. No new
native operations, settings/profiler writes, sync, publication or performance claim.
[Source findings and remaining requirement](UNITFRAME_DEBUFF_COMBAT.md#supported-route-audit--renewed-request).

9 November craftable consumable tiers (CRAFT-TIER-FALLBACK-20261109): bandage,
healing-potion and mana-potion Auto slots now use the highest ranked affordable
learned recipe. Lower tiers remain available when stronger recipes lack bag
materials; material gains promote normally. Supersedes the old top-only rule.
1,609 focused checks across five client models and builtin/Syndicator; three
baseline/candidate pairs reject old source with 540 failures and pass candidate.
Full 272-script/942-syntax validation PASS twice; owned sources unchanged.
Concurrent options source changes preserved and checked; see source guard.
Existing cache/dependencies, profession routing, owned outputs and settings remain;
no new driver resources. Verified external 2,417-source/history checkpoint and
116 read-only settings metadata entries. Five installed source copies match.
No game input, settings/profiler writes, manual sync or publication. Native
clicks/pixels/taint/performance pending; no connected native tool.
[Requirements, evidence and native steps](CONSUMABLE_CRAFT_TIERS.md).

9 November forbidden debuff Texture read (DEBUFF-FORBIDDEN-READ-20261109):
user13:45:15 native GetVertexColor failure rejects the previous color bridge;
reported client/build unspecified. Removed both descendant getter operations,
retained Texture reference and prepared color objects. Keep portrait border-parent
layer fix on all five clients and native dispel border ownership. Numeric colors
use readable types and restore normal color during aura restrictions; the original
restricted numeric-color requirement remains OPEN. Fixture now rejects registered
Texture descendant access too:17,050 focused checks;five baseline forbidden-error
rejects/candidate passes;three controls;full271scripts/940syntax PASS with complete
current Lua corpus match. All five installed runtime copies match via existing
sync. External2411-source/history checkpoint and120 settings metadata verified.
No new frame/event/hook/timer/polling or suppression;no game input/settings/profiler
writes/manual sync/publication. Post-correction native error absence, portrait
pixels and taint/performance remain pending. Original desktop result is historical
rejected evidence, not native acceptance.
[Correction, source restrictions and native steps](UNITFRAME_DEBUFF_COMBAT.md).

Earlier DEBUFF-COMBAT-COLORS-20261109 is REJECTED by the user's13:45:15 native forbidden-object error. Its desktop mock allowed an inaccessible registered Texture. Retained comparisons are historical evidence only; see the [correction and open requirement](UNITFRAME_DEBUFF_COMBAT.md).

9 November focus colors (FOCUS-TARGET-COLORS-20261109): compact focus now
uses the shared target color painter for its own focused unit instead of the
party/player accent policy. Main/portrait/outer/atlas borders, backdrops, compact
divider, cast shell/icon and threat shell follow target's class/NPC palette;
combat portrait red restores those colors. Party class-color controls remain
party-only; focus layout, HP/resource fills, aura options and settings remain.
21,985 focused checks across five client models and 66 portrait-restore checks
pass; five old-source rejects/candidate passes and 10 matching installed source
copies retained. External 2382-file/history checkpoint verified; 120 settings
metadata entries read-only. No new frame, event, timer, polling or settings;
native pixels/taint/performance pending. All 268 scripts and 935 syntax files
PASS with no source drift.
[Scope and evidence](UNITFRAME_COMBAT_TRANSITIONS.md#focus-colors--9-november-follow-up).

9 November compact quest badge: geometry-only follow-up keeps the existing
active-plate driver, quest invalidation and measurement cadence. No frame/event/
ticker was added.371 focused checks retain idle-query and lifecycle assertions;
smaller geometry is not a native CPU/FPS measurement.
[Compact record](validation/nameplate-quest-compact-2026-11-09.json).


9 November unit-frame combat transitions (UNITFRAME-COMBAT-20261109): target
click host now retains prepared mouse input under native visibility; compact
focus-target width survives global squeeze and deferred combat sizing. Party
widths are verified through modeled combat roster transitions. Focus/party/pet
vertical strips support shields and heal absorbs through shared full-height
native sinks/clipping, existing options and safe events. 285 visibility/30 width/
2785 vertical/1035 party checks pass, plus existing menu/geometry checks. Five
baseline-reject/candidate-pass pairs per fault retained; all 267 scripts and 934 syntax files
PASS, no source drift; 20 installed runtime copies match.
External verified 2362-file/history checkpoint and 120 settings metadata retained.
Four display frames per strip plus modern calculator and one target native
visibility registration are explicit feature costs; no new poll/ticker/event
frame. Native clicks/taint/pixels/performance pending on all five clients; no
connected test tool, game input, settings/profiler writes or publication.
[Scope, sources and steps](UNITFRAME_COMBAT_TRANSITIONS.md).

9 November nameplate quest feature: existing0.25s active-plate driver, coalesced
quest invalidation and three bounded follow-up polls. One batch shares same-NPC
Questie refreshes and native quest reads. Five contract models each run1000 settled
polls with zero additional objective/tooltip queries, text writes or frames;
visibility changes and duplicate-marker policy still checked. These are feature
cost/lifecycle assertions, not performance improvement or native CPU/FPS evidence.
Native matched measurements NOT RUN; profiler untouched.
[Evidence](validation/nameplate-quest-progress-2026-11-09.json).


6 November party/raid rewrite: five alternating baseline/candidate process pairs
replay700 unit events through the actual dispatcher. Health/power/aura/threat/
range callbacks fall100→1 per category; prediction300→1; synchronous health
writes100→0. All five variants have zero counter variation. These are narrow
mocked-painter work counts, not FPS/CPU measurements. Native resource costs and
all raw samples/source hashes remain explicit in the [feature record](validation/raid-healkit-rework-2026-11-06.json).
Final 179 scripts / 841 Lua syntax files pass with unchanged Lua source hashes/membership; native matched
performance captures remain pending. Profiling was not enabled or changed.

6 November native failure is decisive, not a benchmark: the guarded Current
experiment changed native provenance and later ordinary secret comparisons
failed. The entire operative call/preflight path is removed.126 no-operation/
provenance and561 ownership/Core checks pass; safe full166/823/unchanged sources
passes ([manifest](validation/meter-rejected-current-removal-2026-11-06.json)). Reload guard refusal before input
leaves native cleanup/measurements unaccepted.
Keep the former166/823 and paired header samples with their original source scope;
they do not accept the rejected native configuration route. Five-client disk
identity does not clear in-memory taint. Reload and verify native ordinary
refresh/combat after cleanup; do not infer CPU/FPS, pixels or native safety from
read-only UNSUPPORTED command tests. [Evidence](validation/meter-current-live-checks-2026-11-06.json).

6 November final header/probe scope: header172/threat87 pass five alternating
pairs/ten mutants; full166/823 passes unchanged source hashes/membership. Header
packing reuses existing controls/art;500 stable paints add no geometry writes
or duplicate hooks, and no frame/event/timer/art resource is added. Compare
native resize, header show/width repairs, combat deferral and cleanup separately;
desktop counts do not measure native CPU/allocations/FPS or certify pixels.
The explicit Overall status keeps default-Current OPEN. The separately invoked
native experiment is a permission/provenance check, not a performance run;
its native output is pending. Scratch metadata/public API presence cannot accept
the ordinary addon-to-native call or a production default policy.
[Header samples](validation/meter-header-controls-comparison-2026-11-06.json), [full manifest](validation/meter-current-selection-probe-2026-11-06.json).

6 November Threat timer: matched runs cover mixed native/Threat and Threat-only
layouts. One owned FontString receives native formatted SetText arguments
opaquely. Threat-only elapsed uses the existing 0.2-second active poll; no extra
frame/event/ticker or hidden/out-of-combat scan is added. Count the FontString as
feature cost; posthooks remain permanent/guarded. Skin134/threat85 and session
diagnostics42/ownership561 pass repeated fixtures; combined full162/819 passes
with unchanged source hashes/membership. These contracts and the live Overall0
diagnosis do not measure native CPU/FPS or certify secure-VM/pixel behavior.
Host inspection corrected the sandbox-only closed-client inference. The user
confirmed Current on both meters; agent enum/two-fight/reload checks are pending.
New timer placement measures public heading width only out of combat, never
actor/value text. Keep titles fixed; put the timer after a small gap with the
remaining width. Revised results are pending;134/85/full162/819 above remain
pre-heading stage evidence.
[Timer samples](validation/meter-threat-timer-bridge-comparison-2026-11-06.json), [diagnostics](validation/meter-current-diagnostics-comparison-2026-11-06.json),
[full manifest](validation/meter-threat-timer-current-view-2026-11-06.json).

6 November native configuration boundary: earlier art/grid operation counts do
not certify the changed code after native secret-value failures. Focused writer
26/timer 113 checks pass in five alternating pairs each, rejecting 5/9 mutants.
They trap native configuration/session creation calls, preserve chosen sessions
and exercise missing-type setup plus timer arbitration without reading durations.
Timer arbitration adds no frames/events/timers/textures and uses three permanent
guarded script posthooks per session, inactive after release. Native callbacks
and time text/policy remain native. Raw source identities/samples are in
[writer evidence](validation/meter-native-writer-comparison-2026-11-06.json) and
[timer evidence](validation/meter-single-timer-comparison-2026-11-06.json). These are
functional/resource contracts, not native CPU/FPS results. Final full validation
passes 162 scripts /819 Lua syntax files with unchanged source hashes/membership.
[Earlier manifest](validation/meter-timer-native-boundary-2026-11-06.json). The
07:31 UTC sandbox process result did not establish a closed client. Native CPU/
memory/frame-time, combat/taint and final visuals remain unmeasured. Preserve
concurrent raid/glow evidence/state.
[Current scope](METER_STANDALONE.md#current-native-configuration-boundary).

6 November Forever SAO glow changes only the renderer selected on activation
and fade-out. It adds no event, ticker, OnUpdate or polling work. LibButtonGlow
is already loaded by the installed SAO; Flux calls its existing pooled overlay
show/hide API on a state transition. The desktop 25-check fixture is functional
evidence, not an allocation, frame-time or FPS measurement. Compare real procs
and repeated bar/Extra/badge transitions on a matched Forever client before
making a performance claim. [Scope](FOREVER_SAO_GLOW.md).

6 November raid mouse correction adds only getter access checks and no timer,
frame, event or polling driver. When a previously readable value later reads as
secret, its native setter may be called again during event-time reconciliation;
an initially opaque switch is not written. Desktop count checks do not measure
native CPU, input latency or FPS. Compare matched raid/party/Edit Mode scenarios
and capture native profiler state before any performance claim.

6 November asset-reference work must account for nine-piece chrome and bounded
native file-readiness probes as feature cost. Compare repeated apply/resize/theme
and pooled-entry cases with matched file availability; separate missing-file
fallback. Metadata presence is not proof of a usable texture/font. Preserve the
previous flat-stage timing/resource scope rather than relabelling it as this
candidate. Final hashes/pairs are being recorded; native CPU, allocation bytes,
frame time and pixel parity remain unmeasured.
[Current art requirement](METER_STANDALONE.md#installed-wow-interface-art-references).

5 November shared theme work: five matched style pairs cover 54 skin/69 threat
checks and eight mutants; five native-background pairs cover 463 owner checks
and five mutants. Both ordinary/gamepad fixtures style 4/4 configured panes
instead of 0/4 and restore 2/2 sessions after 1,000 native alpha resets. Painting
is added/corrected work, not an FPS improvement. No frames, timers, content
setters, entry walks or policy writes are added by that background replay.
Final desktop validation passes 159 scripts / 816 Lua syntax files; all 816
source hashes and membership are unchanged across the run. [Final theme manifest](validation/meter-theme-consistency-2026-11-05.json).
Source hashes and raw host/setup/variation remain in the separate style and
background reports. Final OOC native tab handoff passes; actual owned-threat combat rows were not captured, so combat secret/taint and performance remain inconclusive. Native CPU/memory bytes/frame time remain unmeasured.

Earlier font/tab-stage evidence (its native pending notes are superseded by final OOC handoff above):

5 November threat quiet work: the published baseline aborts at its first title
text. Its resource totals are incomplete and cannot support a speed comparison.
Five additional matched pairs use a separately font-initialized reference to
isolate quiet-state work: full lifecycle queries 1,004 to 2, with combat-start and
burst queries retained;500 quiet events plus 500 reveals add 0 candidate queries.
Frames/fonts/textures remain bounded; nine mutants and 65 focused checks pass.
Full desktop validation passes 159 scripts / 816 Lua syntax files; all 816
source hashes and membership are unchanged across the run.
[Full source manifest](validation/meter-threat-readiness-2026-11-05.json). Native acceptance for that earlier font/tab source was pending; final OOC handoff is recorded in the shared-theme stage above.
[Raw pairs and reference identity](validation/threat-font-readiness-comparison-2026-11-05.json).
These are explicit-widget/native-query counts, not native CPU, memory bytes,
operation latency or FPS. Native combat/performance acceptance remains pending.
Separate normal-tab-order replay passes 429 checks versus 19 failures, five pairs/
four mutants. An addon Hide latch reduces modeled 4,000 owned and 1,000 native-root
resurrections to 0 across 4,000 transitions; no frame growth, content setters, entry
walks or native policy writes are added and native timer dispatch is retained.
[Handoff samples](validation/native-meter-tab-hide-comparison-2026-11-05.json).

5 November standalone meter: account for the new skin/threat view as feature
cost. Skin creates four rails per window and one shared appearance posthook;
after warm-up, 500 repeated entry/window pairs add no fonts, textures or hooks
and no frames. The owned threat view retains 80 roster/pet facts with a viewport
row pool, coalesces 500 events into one scan and stops recurring work when hidden
or superseded. Its 0.2s combat poll is active only while visible.

The separate shared-adapter correction uses one coherent native threat sample,
reducing 1,000 to 500 native queries per 500 populated Forever rows. Five alternating
pairs repeat the counts; this is not a CPU/FPS or allocation-byte claim. Skin 47
checks/six mutants and threat 51 plus sample 510 checks/11 mutants pass.
Final desktop validation passes 159 scripts / 816 Lua syntax files; all 816
normalized source hashes and file membership match before/after the run.
[Final source manifest](validation/meter-standalone-2026-11-05.json).
[Skin work/resources](validation/meter-skin-comparison-2026-11-05.json),
[threat work/resources](validation/standalone-threat-comparison-2026-11-05.json).
Public option enable must be idempotent, combat-deferred and scoped away from
Details/unsupported clients. Native hardware/settings, operation latency, memory,
frame times, screenshots and taint acceptance are unmeasured; keep profiling
optional and preserve preferences. [Feature scope](METER_STANDALONE.md).

5 November native meter visibility: separate the reproduced native-policy
write from native performance acceptance. Baseline `72704d1` forced Always into
Blizzard's Edit Mode field; the combat visibility event reads it before session
timer comparisons. The candidate removes that writer and uses the native
visibility decision without replacing timer or renderer methods.
[Matched regressions, exact source identities and limits](METER_COMBAT_VISIBILITY.md).

Focused native-function replay passes 332 checks versus 80 baseline failures / 332.
Five alternating pairs per pinned Retail/Forever source (ten total) and six
rejected mutants pass; native event/timer/text-update counts remain unchanged.
Full desktop validation passes 153 scripts / 808 Lua syntax files; all 808 source
hashes and file membership match before/after the run.
[Full report](validation/meter-combat-visibility-2026-11-05.json).
The supplied stack establishes a native baseline failure, not candidate combat
acceptance. No native CPU, allocation/memory, operation latency, frame-time or
FPS samples were captured for this change; hardware/profile/addon settings were
not captured as a matched run. Desktop provenance models cannot reproduce the
engine secure VM. Keep profiling optional, preserve preferences, reload old
state and complete native policy/combat/layout checks before claiming taint safety.

5 November minimap mail ownership: measure repeated layouts separately from
mail-event delivery. The production-function replay creates 500 fallback frames
from 500 layouts and 1,024 from ten unchanged mail events before correction.
The candidate reuses one 20×15 frame, one texture, two event registrations and
two layout hooks. This boundary is independent of provider presence. New event
registrations are dispatched only on subsequent mocked events; no undocumented
native same-dispatch behavior is assumed. Reload removes already retained frames.
[Raw pairs, identities and limits](MINIMAP_MAIL_LIFECYCLE.md).
Five alternating pairs have identical resource counts; candidate 504 checks pass
versus 100 baseline failures / 494 attempts. Five semantic mutants are rejected.
Whole-harness times differ in completed work due to the cap and cannot establish
native operation latency.

The separate Retail cold-tooltip replay produces 1,002→0 errors over two
provider-presence fixtures; five alternating pairs and four mutants pass.
Tooltip queries remain on normal row paints, with no timer, load request or
continuation added. Full native hardware/settings, resource bytes, operation
latency and frame-time measurements were not captured. Neither replay certifies
native flicker, freeze removal, FPS, pixels or taint. Combined validation passes 153 scripts / 808 Lua syntax files with an unchanged
808-file source drift guard.
[Full report](validation/minimap-mail-lifecycle-2026-11-05.json). [Tooltip evidence](AUCTION_COLD_TOOLTIP.md).

5 November provider snapshot row reuse, baseline `7f47a566`: five alternating
fresh-process pairs and five rejected mutants pass. For each separate mail and
auction 500-append workload, normalized record constructors fall from 125,250
to 500; the 500th operation constructs 500 to one rows. Source-row visits remain
250,500 in both versions. Full equality/reconciliation still walks O(N) facts;
this is not an O(1) append path. Every legitimate settled operation still publishes
once at its original tier/cadence.

The index-shifting 500-cancellation/returned-mail scenario constructs 250,000 to
125,250 rows; the stable suffix-removal control constructs 250,000 to 500 and
clears 250,000 to zero old map entries. Removing the first listing shifts later
indices and legitimately limits reuse. No provider records are reordered to
manufacture this result. Unchanged refreshes retain maps/generation and construct
no normalized rows in either version.

The real Adapter/Scheduler fixture passes 700 checks versus baseline 190 failures.
Full validation passes 151 scripts / 806 Lua syntax files; all 806 source hashes
and file membership are unchanged across the run. Newer consumable work is
preserved. [Exact hashes, raw pairs and variation](validation/provider-snapshot-row-reuse-comparison-2026-11-05.json).
Line-hook constructor counts and isolated visits/clears do not measure every
instruction, table allocation, byte, native CPU or transaction latency. Changed
generations add a temporary index map; count maps were already new. Full native
listener fanout, provider timing, memory/leaks, FPS and freeze removal remain
unmeasured. All native acceptance for this Adapter is pending; the earlier
Forever startup/source check predates it. No new game input, profiling, settings
mutation or external-addon modification was used. See
[the scoped report](PROVIDER_SNAPSHOT_ROW_REUSE.md).

5 November built-in snapshot preparation, baseline `437fda7`: ten alternating
fresh-process pairs and eight rejected mutants pass. Auction maximum metered
operations per update fall from 5,216 to 104, unchanged fingerprint visits from
10,240 to zero and getter-reentry Lua errors from twenty to zero. Publications
remain twenty and unchanged normalized-row creations remain zero. Staged index
writes add 30,720 writes across the measured scans. These counters cover selected
mocked reads/conversions/map work, not every Lua instruction or native time.

The mail arrival still creates 1,600 normalized records in total, spread from a
peak of 1,600 to 46 per update; arrival fingerprint visits fall from 1,600 to zero.
Five unchanged scans retain 8,000 capture rows and zero normalized constructions
in both versions, while fingerprint visits fall from 8,000 to zero. One quantity
change creates 1,600 to one normalized records and clears 1,600 to zero old rows.
The two-money-message case also clears 1,600 to zero old index rows. Persistent
capture-row allocations remain; no total allocation-byte reduction is claimed.

Auction and mail candidates pass 5,884 and 8,194 checks. Final whole-addon
validation passes 147 scripts / 802 syntax files; exact source/fixture hashes,
raw samples and zero counter variation are in the
[comparison](validation/builtin-publication-comparison-2026-11-05.json).
Both sources prepare private maps within existing budgets and atomically publish
complete generations. No new timer, event, scheduler or framework is added.
Temporary maps are a peak-resource tradeoff; individual native getters and
Store/listener work remain separate boundaries. See
[auction](BUILTIN_AUCTION_PUBLICATION.md) and [mail](BUILTIN_MAIL_PUBLICATION.md).

An approved Forever startup/source check supplies limited native evidence:
FluxUI/Syndicator/Baganator loaded at 19:14 CET on build70790/interface16001;
source Syndicator, revision20261105.1 and profile0 at 19:15:37. Changed-file/Init
byte parity was checked before reload at 19:15:51, and source/revision/profile0
were confirmed at 19:17:31. Mail/auction cache counts were zero at 19:18.
The external source was active, so the changed built-in scan paths were not
exercised. No transaction, profiler, instrumentation or enabled-state change was
used; previous windows were restored. These checks do not supply native timing,
CPU, memory-byte, FPS, taint or freeze-removal evidence. The 147/802 report and
source hashes remain the desktop acceptance record for this phase.

All native mail/AH transactions, Buy-to-mail, final-message collection, leaks and
pixel acceptance remain pending on all relevant client/provider/bag combinations.
Preserve profile0, diagnostic roots and logger settings. The external Syndicator
cold-post defect remains read-only and unfixed; no native freeze cure is claimed.

5 November mail/auction lifecycle candidate, baseline `e860ce6`: ten alternating
fresh-process pairs and eight rejected mutants cover two production fixtures.
Across five client labels and both show-event orders, initial/duplicate-show
owned-list queries fall from 714 to ten; queries after provider handoff from 700
to zero; modeled synchronous reentry from 278 to ten. Query timing remains on the
existing modern interaction-show trigger. Cached-row refreshes retain the existing
debounce, and a real close/reopen permits a fresh query.

The separate mail lifecycle fixture retains all 880 checks: requests from disabled
jobs fall from 90 to zero, readiness reads after disable from 810 to zero and
missed final-mail cancellations from twenty to zero. Already-issued native commands
remain untouched. New jobs retain the existing immediate first action, configured
delay and confirmation. No new timer, framework, global replacement or idle work
is added. Auction candidate 628 checks, mail candidate 880 checks and full 145
scripts / 800 syntax files pass. The auction baseline executes 1,330 checks because
query-argument assertions run on every repeated query.
[Exact hashes, raw samples and variation](validation/mail-auction-lifecycle-comparison-2026-11-05.json).

These are mocked operation counts, not native CPU, network time, allocation bytes,
frame time or FPS. All current candidate native acceptance remains pending; a
background process observation is not a loaded-tree check. No game input, profiler
or settings changes were used. Preserve the earlier failed-capture evidence and
restored preferences. Follow the [separate flow checklist](MAIL_AUCTION_REWORK.md)
for matched mailbox/loot/final-message, post/buy/cancel-to-mail and burst-sale runs
on each available client/provider/bag combination before claiming freeze removal.

5 November built-in inventory/currency candidate, baseline `b664bb0`: fifteen
alternating fresh-process pairs cover three production fixtures. Cold-slot
metadata requests/waiters fall from 10,000 to ten; successful completion marks and
inventory requests from 10,200 to twenty each. A separate unavailable-data case
uses 270 to forty native-request mocks. Retained item IDs after 1,000 known-slot
replacements beside an unreadable slot fall from 10,020 to twenty. These are
modeled operations/records, not native memory bytes or measured request latency.
The finite active retry period retains passive late-result and unknown-bag
recovery; ownership follows observed slots rather than historical IDs.

A separate 2,000-replacement summary workload retains 2,000 to one character rows
and performs 1,999,000 to 5,998 production row visits. Pruning adds a pass over
current ownership while retaining nonzero/unknown nonbag facts. Repeated currency
replies use 13,000 fixture queries with zero completed updates versus 400 with all
200 complete; the baseline fixture budget ends each loop at query65. An actual
native repeated reply has not been observed. Valid currency data keeps its reads
and adds one small local set; no general CPU/allocation reduction is claimed.
790 + 81 + 512 focused checks, twelve mutants and full 143 scripts / 798 syntax
pass. [Raw pairs, exact hashes and limits](validation/builtin-inventory-comparison-2026-11-05.json).

Live whole-game freezes remain reported for sales bursts/delayed spikes, cancel
to mailbox, Open All two-to-one and individual attachment collection. At 17:37
CET, read-only Forever checks showed FluxUI unloaded, so the current candidate's
loaded state and native effect remain unverified despite the user's re-enable
report. No new profiling or enabled-state change occurred; profile0 and existing
diagnostics remain. Earlier lost captures and startup observations are not timing
evidence for these changes. All native CPU, allocation bytes, long-session leak,
latency, protection, rendering and FPS acceptance remains pending.

Latest phase: the native mail-command guard prevents progression/completion
while C_Mail reports pending, with bounded8s wait and existing cadence retained.
Five matched desktop pairs reproduce360 to0 unsafe requests and40 to0 premature
completions; three mutants rejected. Final full validation:140 scripts /795 Lua
syntax files pass. Earlier139/794 evidence describes the preceding four-fix tree.
The user still reports live sale/mail freezes, including Open All at Processing
Message2 and final mail; no live cure is claimed.
[Guard, source contract and pending native checks](MAIL_NATIVE_COMMAND.md).

Latest native outcome: the user confirmed the same freeze after reload with
Syndicator unloaded. A later optional60s CPU capture was lost before save when
the old process exited during reported bulk mail. No new crash report identifies
a cause. Profile0 and the prior nil capture root were restored/verified15:51:34;
foreground returned. This is failed/inconclusive operational evidence, not a
benchmark pass. See [capture details and cleanup](RAID_MAIL_AUCTION_FOLLOWUP.md).

5 November raid/mail/auction follow-up, baseline `8681672`: five alternating
fresh-process pairs per scenario produce identical operation/resource counts.
Duplicate mail bursts create 4,000 to 40 progress timers/header checks; visible
availability avoids 2,000 invoice expansions, and hidden/disabled reads fall to
zero. Stale action watchdogs cannot advance later mail before its configured
opening delay. Raid incomplete pools retain native fallback: modeled denied
missing-child creations fall from nine to zero per contract model; ordinary
startup remains 80 children and safe recovery completes the same capacity.

Progressive 500-row Syndicator refreshes across ten models fall from 5,000 to ten
Flux rebuilds and 1,252,500 to 5,000 row writes, using the existing inventory
scheduler. Publications remain ten. Single formatted-sale callbacks were linear;
this does not establish the source of the reported sale hitch/error storm.
All 139 scripts / 794 syntax files pass; eight mutants are rejected. Native CPU,
allocation bytes, latency, leak behavior and frame time remain unmeasured. Raw
wall ranges include startup/assertions and are not native performance evidence.
The user now reports Syndicator is not loaded in the failing runtime. The
provider batching result therefore does not demonstrate a fix for that current
AH/mail spike; fresh attribution must cover the built-in provider and active
error-reporting path as well.
An approved Forever reload/read-only check confirmed build70790/interface16001,
FluxUI loaded and Syndicator unloaded. The15:35:48 session snapshot had no new
error messages, raid setup ready and scriptProfile0 unchanged. This is not a
matched latency/FPS or memory-leak measurement. No profiler/capture roots reset.
[Warm-up, sizes, hashes, raw samples and limitations](RAID_MAIL_AUCTION_FOLLOWUP.md).

5 November meter/header correction: five matched desktop pairs avoid 1,000
unchanged type calls, 1,000 session calls and 1,000 pool walks per synthetic meter
workload; separate gamepad patch timers 9 to zero. Raid pools move missing-child
creation before combat: hidden-startup children 9 to 80; modeled denied attempts
2 to zero. This increases upfront resources, with native CPU/memory cost unknown.
330 focused checks, five mutants and full 136/791 pass; native warning/taint,
frame time and original UNKNOWN attribution remain pending.
[Raw samples and interpretation](METER_RAID_NATIVE_OWNERSHIP.md).

5 November hidden inventory: five alternating desktop pairs reduce Baganator
hidden classification/guard/shield work (400,800 to 800 callbacks per metric),
while retaining linear skin-registry traversal. Default-bag hidden native Updates
and item reads become zero; visible reads stay. Warm-up, synthetic sizes, raw
samples, wall-time ranges, source hashes and six rejected mutants are recorded.
133 scripts / 788 syntax pass. CPU, memory/allocation, operation latency, frame
time, native resource counts and live hitch improvement remain unmeasured.
[Protocol and limits](HIDDEN_INVENTORY_WORK.md).

5 November Syndicator mail/auction snapshots: unchanged mail now compares
normalized records without sorted fingerprint strings; unchanged auction callbacks
retain records/count maps and skip FluxUI publication. Link-only mail metadata now
updates correctly. Five matched desktop pairs:500 sorts/500,000 string keys,
500,000 auction row replacements,500 maps and500 pulses become zero for the
synthetic unchanged burst.80 checks pass, three mutants rejected; full131 scripts/
786 syntax pass. Real changed lists still publish at the original cadence; native
Forever Baganator+Syndicator lag attribution/improvement remains pending.
[Evidence and next checks](MAIL_AUCTION_GUARDS.md#snapshot-change-checks).

5 November mail/auction safeguard: user reports Forever lag with Baganator840
and Syndicator289 on mailbox open/close, auction buying and sales; cannot run
native captures and requested safeguards. Resolved owned item-data completions
now notify consumers once, preserving explicit refreshes, incomplete metadata and
parser retries. Five desktop pairs: stable duplicate burst4,000 junk callbacks,
8,000 selector invalidations and2,000 Baganator timer creates/cancels become zero.
140 checks pass, three mutants rejected; full130 scripts/785 syntax pass.
Actual lag attribution/native improvement remains unverified.
[Evidence and remaining checks](MAIL_AUCTION_GUARDS.md).

5 November clarification: Forever retains Blizzard's ProfessionMicroButton.
Only FluxUI's custom trade-skill buttons, flyout and related options are disabled.
Removed the native-button exclusion/parking added in the preceding batch; the
normal discovery/configuration path restores it without a settings reset.
Adventure Guide remains hidden. Five matched desktop pairs: baseline2 failures
versus0 of54 checks; custom service startup frames remain unchanged (zero per
Forever model). Full129 scripts/784 syntax pass; native bar click/pixel/taint
acceptance remains pending after reload. [Evidence](17-micromenu.md#forever-native-profession-button-restored---5-november-2026).

5 November Forever trade-skill micro removal: the module now exits before
creating buttons/flyout frames or registering scans/events on Forever. The native
ProfessionMicroButton is excluded and parked through the existing micro menu
policy; trade-skill option controls are omitted only there. Saved profession
preferences remain stored; other clients and native profession access stay.
Focused48 checks pass (baseline10 failures); five matched pairs remove4 startup
frames per Forever model, with no startup event/timer work. Full129 scripts/784
Lua syntax pass. Native menu/config/pixel/taint confirmation pending after reload.
[Evidence](17-micromenu.md#forever-trade-skill-micro-removal---5-november-2026).

5 November Forever native bank and micro menu: at the user's request, Forever's
Blizzard bank is excluded from window movement, bank-frame latch scripts, bank
junk/item decoration and native restock-button attachment. Bank tracking remains
on existing BANKFRAME/PIM events; carried-bag and optional Baganator features stay.
The supplied PurchaseBankTab stack confirms a protected native first-tab path,
not the original taint writer. Guide button EJMicroButton is excluded only from
Forever's micro menu via the existing eligibility/parking paths. Focused checks:
168 native-bank and34 guide checks pass; baseline36/8 failures. Full129 scripts/
784 Lua syntax pass. Native bank opening/purchase/taint and guide pixels pending.
[Bank evidence](FOREVER_NATIVE_BANK.md); [micro menu](17-micromenu.md).

5 November Forever reputation click fix: the user confirmed the native
ToggleCharacter("ReputationFrame") call opens Reputation out of combat after
WoW's custom-script prompt. Both bars now call that API directly; the wrong
CharacterMicroButton overlays and Forever early return were removed for these
bars only. Combat guard, other client behavior, tooltips and other proxies remain.
Five desktop pairs: baseline18 failures versus0 of180 checks; full128 scripts/783
syntax pass. Final native bar clicks/taint/gamepad checks remain pending; no
/run macro or confirmation popup is introduced by the addon.
[Evidence and native checks](FOREVER_REPUTATION_CLICK.md).

5 November auction opening regression: the user's Retail stack showed Update
running before the ScrollBox view exists. Both modern highlighting variants now
check GetView before iterating; later initialized updates still paint normally.
The real delegate contract reproduces20 baseline failures versus0 of156 candidate
checks across five client/two provider labels. Five matched pairs retain600 active
visits/200 classifications; no new timers/events. Full127/782 passes; native
reopening and the original Buy spike remain pending.
[Reproduction and evidence](AUCTION_PURCHASE_REFRESH.md#view-initialization-regression).

5 November auction metadata: global cache events no longer harvest all bag/bank
names or populate classification records for unrelated auction items. Requested
metadata, failed-load retry, static consumers, explicit completions and immediate
name-only reagent/restock updates are preserved. Five matched desktop pairs:
280,000 name reads and 2,000 container walks become zero for the unrelated burst;
230 checks pass, three mutants rejected; full 127 scripts/782 syntax pass.
The native Buy spike still needs attribution/acceptance across both providers.
[Evidence and next captures](AUCTION_METADATA_WORK.md).

5 November auction Buy investigation: active-row highlighting uses the native
view instead of the retained child pool. Five matched desktop pairs:200,600
versus600 traversal visits;200 classifications unchanged;116 checks pass and
two mutants rejected. Full126/781 passes. Native Buy spike and every client/provider
integration remain pending. [Evidence and steps](AUCTION_PURCHASE_REFRESH.md).

4 November built-in mail uses event handlers and short one-shot timers only
while a selected-take job is active. The contacts picker reads known characters
when opened; no continuous inbox scan or ticker was added. Desktop suite passes
118 scripts/768 syntax files. Matched native CPU, allocation, frame-time and
FPS measurements are pending; none are inferred from the desktop counts.
[Evidence](MAIL_INTEGRATION.md).

1 November passive trinket tint uses the existing item-spell lookup in the
equipped usability paint path and adds no event, timer, ticker, hook, secure
write or item query. The isolated 112-test/757-Lua desktop suite passes;
matched native frame-time and FPS measurements remain pending.
[Evidence](TRINKET_EQUIPPED_USABILITY.md).

31 October equipped trinket tint reuses the existing usable-paint lane and
managed face ID. It adds no event, timer, ticker, hook, secure write or item
query; the equipped face skips a bag count fallback when its native item
usability is false. Focused loaded-paint checks and the isolated published-source
112-test/757-Lua desktop suite pass. Matched native CPU, allocation,
frame-time and FPS measurements remain pending.
[Evidence](TRINKET_EQUIPPED_USABILITY.md).

31 October chat durability teleport follow-up adds two player-inventory
event registrations and at most two one-shot timers after a world-entry
no-data read. Both timers stop work after a successful read or newer world
entry. No ticker or permanent OnUpdate was added. Focused event fixture and
full 112-test/757-Lua desktop suite pass; native paired CPU, allocations,
frame time and FPS remain unmeasured. [Evidence](CHAT_CHARACTER_DURABILITY.md).

31 October chat character durability changes one condition in the existing
inventory-event painter. It adds no event, scan, timer, hook or frame. Focused
state checks and full 112-test/757-Lua desktop validation pass. Native paired
CPU, allocations, frame time and FPS remain unmeasured on every supported
client. [Evidence](CHAT_CHARACTER_DURABILITY.md).

31 October combat grid gem/stone tint adds no event, timer, ticker, hook or
secure write or extra item-usability read. The existing usable paint and
life-event lanes evaluate the same live item result after bags settle.
The 14-check loaded-paint fixture and full 111-test/756-Lua desktop suite pass.
Native matched CPU, allocation, frame-time and FPS measurements remain
pending on every supported client. [Evidence](COMBAT_GRID_CONJURED_USABILITY.md).

30 October MicroMenu nil-center correction changes the order of existing
rebuild operations and holds a temporary table of unused children until
layout finishes. It adds no event, ticker, timer, hook or visible frame.
Focused and full desktop validation pass (109 tests / 753 syntax files).
Native paired CPU, allocation, frame-time and FPS measurements remain
unmeasured on all five clients. [Evidence](17-micromenu.md).

30 October delayed loot correction adds a capped 32-session, 30-second
event-time queue; it adds no timer, ticker, hook or extra visible row.
Matching scans the small queue only on existing loot/chat events. Desktop
108-script/752-syntax suite passes. Native paired CPU, allocations, frame
time and FPS remain unmeasured on five clients. [Evidence](LOOT_CURSOR.md).

30 October cursor-position correction stores one two-number origin per loot
window and one reference per visible row; it retains the maximum three rows
and existing visible-only OnUpdate. No event, timer, ticker or hook was added.
Desktop fixture and full 108-script/752-syntax suite pass. Native paired
frame-time, CPU, allocation and FPS measurements remain pending.
[Evidence](LOOT_CURSOR.md).


30 October loot-source correction removes crafted/pushed chat forms and
adds one timestamp gate for existing chat events; it adds no event, timer,
ticker, hook or bag scan. The visible-only three-row display is unchanged.
The focused fixture and full 108-script/752-syntax desktop suite pass.
Native matched CPU, allocations, frame time and FPS remain unmeasured.
[Evidence](LOOT_CURSOR.md).


30 October FluxLoot callback correction changes one startup registration
call and no event, timer, ticker, hook or frame count. The signature-aware
desktop fixture and 107-script/751-syntax full suite pass. Native frame-time,
CPU and FPS effects remain unmeasured; post-fix login/profile checks are
pending. [Evidence](LOOT_CURSOR.md).


30 October cursor money follow-up compiles localized money patterns once at
load and formats only received CHAT_MSG_MONEY events. It adds no event,
timer, ticker, hook or visible row. Desktop checks and the 107-script/
751-syntax suite pass. Native matched CPU, allocations, frame time and FPS
remain unmeasured on all five clients. [Evidence](LOOT_CURSOR.md).


30 October cursor loot default follow-up changes initial preference state and
the duration control label only. It adds no event, timer, ticker or hook; the
existing visible-only three-row OnUpdate remains. Native matched frame-time,
CPU, memory and FPS measurements remain pending on all five clients.
[Evidence](LOOT_CURSOR.md).


30 October cursor loot adds one frame OnUpdate only while up to three alerts
are visible; no ticker, timer or hook is added. Its transient dedup tokens are
swept periodically and cleared when alerts are disabled. Fast pickup uses a
0.3-second event guard and skips work while FasterLoot is loaded. Desktop
event checks and the 107-script/751-Lua suite pass. No native frame-time,
CPU, allocation or FPS measurement exists yet; keep native profiling optional
and restore preferences. [Evidence](LOOT_CURSOR.md).


30 October historical Sticky Targeting follow-up adds no timer or recurring
work. When the native Controls setting exists and raw CVar already equals 1,
it skips the setting call. The rest of the modern Settings API guard is
unchanged. Focused 75-check desktop fixture covers callback count; native
frame time, CPU, allocations and FPS remain unmeasured.
[Evidence](RETAIL_CONTROLS_CAMERA_FIX.md).

30 October Retail Controls/camera correction replaces a speculative camera
maximum and adds one native Sticky Targeting CVar to the bounded first-load
audit. Already-correct Sticky Targeting avoids another CVar write; an earlier
failed audit gets one settings-only retry. The 68-check desktop fixture does
not measure native startup frame time, CPU, memory or FPS. No profiler setting
was changed. [Evidence](RETAIL_CONTROLS_CAMERA_FIX.md).

30 October first-load settings follow-up moves nonbinding writes to first
world entry and adds one post-startup audit, limited to three attempts at
0.5-second intervals when values disagree. Completed accounts do no audit
polling. Category reset reporting is at most one success message. The full
106-script/748-Lua desktop suite passes; native frame-time, CPU, memory and
FPS effects are unmeasured. [Evidence](NONBINDING_FIRST_LOAD.md).

30 October Hearthstone selector hover correction replaces one direct legacy
item-name call with the existing `Flux.Item.GetInfo` service and a Toy Box
fallback only when the item name is unavailable. It adds no timer, cache or
recurring work. The 19-check desktop regression covers behavior; native
tooltip latency, frame time, CPU and FPS remain unmeasured.
[Evidence](HEARTH_CONFIG_TOY_COLLECTION.md).

30 October Hearthstone panel load-order follow-up changes only its startup
capability lookup from the later `FLUX_API` to already-loaded `Flux.Cap`.
No timer or recurring resource was added. The corrected 17-check fixture
and 106-script/748-Lua full desktop suite cover registration behavior, not
native timing. Editor-open latency, frame time, CPU and FPS remain unmeasured.
[Evidence](HEARTH_CONFIG_TOY_COLLECTION.md).

30 October Hearthstone Toy Box config changes one startup capability probe
and the user-invoked Collections opener. It adds no polling or recurring
resource. The 14-check focused fixture and 106-script/748-Lua desktop suite
cover behavior only. Native startup cost, editor opening latency, frame time,
CPU and FPS are unmeasured. [Evidence](HEARTH_CONFIG_TOY_COLLECTION.md).

30 October atomic-context binding follow-up completes the first-account
clear, assign, verify and save/load in one call. Ordinary completed-account
logins do no binding scan or write; retries touch only incorrect keys and stop
after three attempts. This meets the requested immediate setup but may
concentrate work in one startup frame. No native frame-time, CPU, allocation
or FPS measurement is available. [Evidence](BINDING_ATOMIC_CONTEXT.md).

30 October binding persistence rewrite removes the early PLAYER_LOGIN
SaveBindings and limits the first-account pass to eight SetBinding writes per
frame. It adds one native LoadBindings after SaveBindings and read-only key
verification before marking completion. Existing version-6 accounts skip
binding scans and writes. No native frame-time, CPU, allocation or FPS samples
were collected. [Behavior record](BINDING_PERSISTENCE_REWRITE.md).

30 October binding repeat correction: a new account starts on its first
world-entry frame, and the automatic attempt is consumed before its first
native key write. Existing accounts and completed or old pending markers skip
native binding scans and writes. The first pass retains one registry scan and
at most eight `SetBinding` calls per frame. No native frame-time, CPU,
allocation or FPS samples were collected. [Behavior record](ACCOUNT_BINDINGS_ONCE.md).

30 October account-only binding correction removes automatic keybinding work
from new-character logins and Blizzard Settings reset callbacks. Existing
accounts migrate to completion without a native binding scan or write. Only a
pending first-account setup uses one registry scan and at most eight writes
per frame. No matched native frame time, CPU, allocation or FPS measurements
were collected. [Behavior record](ACCOUNT_BINDINGS_ONCE.md).

30 October one-time binding correction removes the `UPDATE_BINDINGS` reset
watcher and cross-login registry verification. Completed scopes return before
native registry reads. One-time setup uses one registry scan and at most
eight `SetBinding` calls per frame, with a frame boundary between clearing,
applying and saving. An in-progress pass finishes through its callback without
a polling timer. Desktop counters establish those bounds only; no matched
native frame time, startup CPU, allocation or FPS capture was collected.
[Behavior record](FULL_BINDING_RESET.md).

30 October full binding reset batches the one-time clear and supported
template apply in groups of eight. Pending scopes scan the native binding
registry at login and after late binding events; confirmed scopes stop
automatic work. No matched startup timing, allocation or FPS samples were
collected; native performance remains pending.
[Behavior record](FULL_BINDING_RESET.md).

30 October binding persistence adds one cross-login verification and only
retries missing expected Flux commands while the seed remains pending. It does
not scan or rewrite confirmed scopes on later logins. No matched startup
timing, allocation or FPS samples were collected; native performance remains
pending. [Behavior record](DEFAULT_GRID_BINDINGS.md).

30 October protected-client raid settings reuse the existing option refresh
and combat queue. Preview reads Flux's current raid DB when painted. No matched
timing, allocation or FPS samples were collected; native performance remains
pending. [Behavior record](RAID_OWNED_SETTINGS.md).

30 October raid/nameplate defaults adds a bounded Classic profile retry only
when a first-login profile is pending and one nameplate-size migration check
per account. No matched timing, allocation or FPS samples were collected;
native performance remains pending. [Behavior record](RAID_NAMEPLATE_DEFAULTS.md).

30 October same-login binding correction adds one first-world-entry binding
scan, one verification scan five seconds later, and bounded retries only if the
native set or save is unavailable. No matched startup timing, allocation or
FPS samples were collected. [Behavior record](DEFAULT_GRID_BINDINGS.md).

30 October grid binding repair runs one bounded scan of the Flux template per
native binding scope, then saves and refreshes the existing override owners.
No matched startup timing, allocation or FPS samples were collected; native
performance remains pending. [Behavior record](DEFAULT_GRID_BINDINGS.md).

30 October first-login defaults adds one bounded CVarInfo classification pass
only for a previously unseen character, plus writes for confirmed character
CVars. No matched runtime timing or allocation samples exist. Desktop tests
cover behavior only; native startup timing, FPS and resource cost remain pending
on all clients. [Source and test record](DEFAULTS_FIRST_LOGIN.md).

30 October vendor chat formatting changes only message text. No performance or
FPS claim is made; the 100-script/741-Lua desktop validation covers source and
regression behavior, while native merchant cadence and rendering remain pending.

30 October portrait/strip scale follow-up calls the existing portrait refresh
only when a scale value actually changes. Desktop checks cover that gate and
the full suite passes. No matched native timing, allocations or FPS samples
were taken; performance acceptance remains pending. [Scale record](UNIT_FRAME_SCALE.md).

30 October whole unit-frame scale reuses the existing layout refresh on slider
changes and adds no periodic work. The desktop suite passes, but no matched
native timing, allocations or FPS samples were taken. Performance acceptance
for this candidate is pending; see [scale behavior](UNIT_FRAME_SCALE.md) and
the row in [results](PERFORMANCE_RESULTS.csv).

30 October vehicle/durability layout changes two frame anchors and seat scale.
Focused desktop geometry/deferral checks and the full suite pass. No native
timing, allocation or FPS samples were taken, so performance acceptance remains
pending for this candidate. Source identities and scope are in
[the work log](WORK_LOG.md) and [the result row](PERFORMANCE_RESULTS.csv).

30 October unit power visibility adds event-driven layout only when resource
presence changes. No matched native timing or FPS measurement was taken; the
[desktop checks](UNIT_POWER_VISIBILITY.md) establish behavior only. Performance
and long-session acceptance remain pending for this candidate.

[BUG-012/PERF-011 teleport work](TELEPORT_CAST_WORK.md) records five alternating
desktop pairs/exact sources: per 100 integrated interruptions, tooltip calls
2,000 -> 0 and popup rebuild boundaries 100 -> 0, zero variation. 527 focused
assertions and three rejected mutations pass. Native Retail hitch/CPU/FPS/pixel/
security acceptance pending. Live preferences/diagnostics unchanged; counts do
not establish native timing.

The frozen cumulative baseline is commit
`7436820453d2248c84c99fff71507553efc47c19`, tree
`6e3af8d646a09ce2182ffd6d2cc287890584825a`, plus the complete actual-file recovery
archive described in [RECOVERY.md](RECOVERY.md). The original full suite was run
before runtime edits: 81 passing scripts, 722 syntax files, zero failures in
[modernization-baseline-2026-10-29.json](validation/modernization-baseline-2026-10-29.json).

BUG-001 candidate runtime commit: `2a7de26052e1b9662deef1b606b5ec95ebefe3aa`, tree
`86ed71c06dc9bc2117fb60e30d5417976506912a`. This first candidate suite records
82 passing scripts, 723 syntax files, zero failures in
[modernization-candidate-2026-10-29.json](validation/modernization-candidate-2026-10-29.json).
Later BUG-002/BUG-003 commits, baselines and the final 84-script/725-file suite are
recorded in [provider handoff lifecycle](PROVIDER_HANDOFF_LIFECYCLE.md). Historical
candidate hashes remain pinned to their own commits rather than relabeled current.

## Currency provider scenario

`tests/currency_provider_handoff.lua` executes production Store, Currency and
Syndicator readiness/currency builders. Other inventory regions, events, scheduling,
provider data and native APIs are modeled. It covers absent provider, pending Ready,
late handoff, initially ready provider, duplicate starts/Ready, standalone synchronous
money, token and warband refresh, retained saved ledger and external currency updates.
Its five configurations model Era/Anniversary (no tokens/warband), Mists (tokens),
and Retail/Forever (tokens/warband); these are capability fixtures, not native builds.

Each fresh process runs startup and pre-handoff operations as warm-up, then five
repetitions per capability configuration. A repetition restores provider facts and
dispatches 100 rounds of PLAYER_MONEY, CURRENCY_DISPLAY_UPDATE, ACCOUNT_MONEY and
BANKFRAME_OPENED, followed by builtin Refresh. Capture is operation-count bounded,
not a timed 30-second native run. Match five alternating baseline/candidate process
pairs; preserve each output and process duration in the comparison JSON. CPU timers
and scriptProfile are off. Startup correctness is checked separately from burst
counts; no steady-state or startup speedup is inferred.

The baseline fixture `tests/fixtures/currency_provider_before.txt` was copied before
the edit and matches the checkpoint source byte-for-byte (SHA-256
`bc8efcd0265113188f5fff9268dd7656f8c41345adaf6627e9f27f28dc5736c5`). It is not loaded
by the addon. Reproduce a matched pair from the existing addon root:

```powershell
lua tests/currency_provider_handoff.lua --source tests/fixtures/currency_provider_before.txt --measure
lua tests/currency_provider_handoff.lua
```

`--measure` reports assertion failures without failing exit so broken baseline
samples can be retained. Normal candidate execution must exit successfully.
The initial pre-edit reproduction is preserved in
[currency-provider-baseline-2026-10-29.txt](validation/currency-provider-baseline-2026-10-29.txt).
Full-add-on desktop validation uses `python tests/run_validation.py --output <path>`.

Five alternating process pairs completed: 25 repetitions per variant per capability
model, with zero range for each reported operation count. The candidate passed all
150 checks in every invocation; baseline recorded 50 expected regression failures.
Raw samples, commands, hashes and per-model medians/min/max are in
[currency-provider-comparison-2026-10-29.json](validation/currency-provider-comparison-2026-10-29.json).

| Per 400-event burst | Baseline measured | Candidate measured |
|---|---:|---:|
| Builtin GetMoney calls after handoff | 100 | 0 |
| Redundant scheduler requests, no warband | 300 | 0 |
| Redundant scheduler requests, warband | 400 | 0 |
| Unauthorized snapshot generation increments | 100 | 0 |
| Provider money after burst | overwritten to 654 | remains 999 |
| Builtin event subscriptions retained | 4 | 4 |

Four permanent shared-bus handlers still dispatch and check ownership. This batch
does not claim zero dispatch overhead or remove global events needed by other
consumers. Counts measure requests, not completed scheduler passes. Snapshot data
and standalone cadence are correctness gates. The fix does not change layout,
fonts, textures, colors, animation or secure input code. Native parity is pending.

Environment: Windows NT 10.0.26200.0, Intel Core i7-12700F, 20 logical processors;
Lua/luac 5.4.6, Python 3.10.6. CPU name read from registry; RAM/GPU details were not
available through sandbox CIM. No WoW process ran during the baseline. No enabled
native addon list, live settings/scene, native CPU, attributed allocations, latency,
frame-time stream or screenshot baseline was captured. Desktop whole-process times
are advisory and include startup/harness work; they are not addon CPU or FPS.

## Native procedure for each meaningful change

1. Preserve source/settings while WoW is closed. Record exact GetBuildInfo results,
   project/interface, baseline and candidate hashes, CPU/GPU/RAM/driver, resolution,
   UI scale/profile/fonts, graphics/VSync/FPS caps, foreground status, scene/class,
   addon list and exact versions. Installed executable versions alone are insufficient.
2. Compare sequentially in this same addon identity. Use five alternating matched
   baseline/candidate pairs, 30 seconds warm-up and 60 seconds capture as a starting
   protocol. Separate login/reload, settled idle and the affected burst/interaction.
   Restore only the intended code/settings between runs; never install a second addon.
3. For CPU runs: record original scriptProfile, use `/console scriptProfile 1`,
   `/reload`, warm up, `/fluxperf capture 60`, then `/fluxperf last`. Capture
   `/fluxstartup on` + reload + `/fluxstartup` separately for startup readiness;
   turn it off afterward if originally off. Retain raw FluxPerfCaptureDB privately
   and publish only sanitized measurements. These commands exist in current code.
4. Repeat unprofiled captures with `/console scriptProfile 0` and reload for frame
   performance. Restore the original diagnostic state afterward. Do not use
   `/fluxperf probe` as parity evidence: it hides features. Sampled FPS does not
   yield p95/p99 frame times; obtain a suitable stream before reporting tails.
5. Capture lossless matching screenshots before and after, including currency/gold
   tooltip and status regions for this batch. Record geometry, fonts, hit areas,
   dynamic masks/phase and interaction timing; explain every static pixel difference.
6. Currency cases: absent Syndicator; installed/ready at login; real delayed Ready
   with builtin started first; money/token and account-bank changes; repeated Ready
   if reproducible; logout/reload saved-ledger retention. Use `/fluxinv` to record
   provider/source. Do not fake provider readiness on live saved data. If delayed
   readiness cannot be reproduced, keep that native case pending.
7. Report raw samples, median/range, equivalent outcomes, profiler overhead and
   pass/fail/inconclusive. Do not sum inclusive CPU rankings or equate lower Lua
   cost with higher FPS. Run complete-addon and optional-provider scenarios as well
   as the changed subsystem. Secure/combat/taint and Retail secrets need native runs.

All native cases above remain **pending**. The current measurements justify removal
of stale currency work and snapshot corruption only.

## Later Windows lifecycle evidence

BUG-004/PERF-003 has a separate matched baseline/candidate and complete-addon suite
in [WINDOW_MOVER_LIFECYCLE.md](WINDOW_MOVER_LIFECYCLE.md). Five alternating pairs
record disabled discovery/polling and gesture resource counts; enabled scale/frame/
hook controls remain equal. Latest suite passes 85 scripts/726 syntax files. Native
startup/idle/burst CPU, allocations, latency, frame times and parity remain pending;
do not relabel the earlier currency/provider samples as this candidate's baseline.

## Merchant purchase identity evidence

[BUG-005](VENDOR_PURCHASE_IDENTITY.md) records a separate matched production-code
replay and full 86-script/727-file candidate. Invalid purchases drop to zero; the
correctness guard adds one identity lookup per valid purchase. Stable cadence and
resource controls remain equal. These are operation counts, not a native CPU/FPS
speedup. Native startup/idle/purchase-burst profiling and parity remain pending.

## Finite merchant stock evidence

[BUG-006](VENDOR_STOCK_BUDGET.md) records a separate matched baseline/candidate and
full 86-script/727-file validation. Five pairs remove modeled stock-limit rejections
and correct quantities/accounting, retaining unlimited cadence and existing event
frames. No merchant-info reads/timers were added. These operation counts are not
native CPU/FPS evidence; native acceptance and asynchronous acknowledgement remain pending.

## Vendor-open availability evidence

[BUG-007/PERF-004](VENDOR_OPEN_WORK.md) separates a cold open from 25 unchanged
reopens across five alternating pairs and seven API fixtures. Era slot-info reads
fall from 300/5,000 to 200/zero; Retail/Forever from 360/6,000 to 240/zero. Count range
is zero; existing buyer frame/native queries remain. This measured fallback path
excludes native rendering/layout and other integrations. Generation/reliability
queries precede reuse; native overhead is unmeasured. Full suite: 87 scripts/728
syntax files pass. Native resolution of the Era hitch, CPU/allocations/resource
totals/latency/frame times/FPS and parity remain pending; fewer reads do not prove
higher FPS. Retain first-open, steady idle and repeated-open traces separately.

## Chat anchor correctness evidence

[BUG-008](CHAT_QUICKJOIN_ANCHOR.md) has five alternating fresh-process replay pairs.
For each Live/Forever side, three queued callbacks formerly trigger three cycle
rejections; candidate triggers none. Retry deadlines/count (three) and new burst
frames (zero) remain. Candidate reaches the existing combat waiter that baseline
exceptions abort before queuing. The complete suite passes 87 scripts/728 syntax
files; 1,819 combined column checks pass. These error/resource controls establish
correctness, not native latency/CPU/FPS. Native startup/idle/layout bursts, allocation,
frame-time and visual/security acceptance remain pending.

## Repeated tier usability evidence

[PERF-005](VENDOR_TIER_WORK.md) separates initial reference seeding, tier best/status,
and 25 repeated same-vendor opens. Five matched pairs reduce large-vendor info/
ownership service lookups from 1,000 to 10 each for seed, 2,000 to 20 for status,
and 15,000 to zero for reopens with three unoffered families. Classification counts
remain equal in the modeled ready-fact case. Native cold classification before
level rejection can differ; memory/CPU/latency/frame-time/FPS/parity remain pending.
Era saves scriptProfile=1. Separate profiled attribution from an unprofiled hitch
comparison; preserve that preference and do not sum overlapping inclusive timings.
Full 88 scripts/729 syntax files pass. No live hitch resolution is claimed.

## Native Era tier count evidence

[PERF-006](TIER_COUNT_WORK.md) records an actual Era 1.15.9.70576 four-reopen baseline
with a 333 ms maximum UI interval and about 320 ms per restock target build. One
profiled attribution pilot is not five matched whole-window pairs. A separate
background native comparison uses five alternating getter pairs, one warm pass and
existing query-cache invalidation; identical quantities, median CPU per five kinds
132.199 -> 15.237 ms bags and 118.897 -> 22.517 ms cached personal bank. Exact
source identities, hardware, addon list, profiler/settings, raw samples, ranges and
source-derived local probe are retained. No public/native API replacement.

Desktop five-model pairs preserve quantities and bank reads while eliminating
unrelated live checks; full 89 scripts/730 syntax passes. Native bank outputs are
all zero; positive/warband parity is desktop-only. Raw net memory deltas are not
allocation bytes. No runtime resources added by source inspection; native resource
enumeration was not performed. Full vendor after, startup/cold work, unprofiled
frame/FPS traces and visual/security acceptance remain pending. User requested
background PC use; leave the window there until foreground testing is convenient.
Inclusive CPU rows overlap and must not be summed or translated into FPS.

## Whole-addon Retail CPU and retained-resource audit

[Current audit](RETAIL_PERFORMANCE_AUDIT.md) maps 577 loaded files/26 domains, native
Retail 12.1.5.70575 background idle, and two reproduced resource defects. Native
baseline: 30-second warm-up, five20-second windows, eight-second gaps, ten full-GC
endpoint memory/frame censuses outside CPU windows. Median CPU30.772 ms/s; frame
and sampled public-cache sizes stable. Rising requested-diagnostic memory requires
separating retained capture snapshots/harness/profiling from ordinary UI behavior.

BUG-009/PERF-007 five desktop pairs reduce loot watcher allocations203->3 without
geometry/timing changes. BUG-010/PERF-008 pairs reduce full retained snapshots20->0
per model while retaining compact reports. Baseline actual-file checkpoint includes
pending tracker work; commits alone are not the complete measured tree. Current
92 scripts/733 syntax pass. Native after data is scoped separately; truncated
private-module compilation is discarded. Preserve original profile0 and background
PC use. Inclusive CPU overlaps; allocations, foreground FPS/tails, combat/taint,
private-cache/long-session churn and multi-client acceptance remain pending.

## Shared chat column follow-up

BUG-011 [five alternating pairs](CHAT_COLUMN_ALIGNMENT.md) record intentional layout correctness:100 stable layouts retain identical point counts and zero new frames;103/203 shared tab-height reads including3 scale probes are explicit overhead. Native Retail gap/tab geometry passes; no native CPU/FPS improvement claimed. Current actual-file suite92 scripts/733 syntax; pending tracker state identified separately from commit.
