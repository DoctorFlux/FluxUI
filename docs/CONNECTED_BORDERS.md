# Connected Flux Borders

22 November. Live material changes update the cached setters for normal
fragments and junction sprites. Reusing Type 2 fields after displaying
Type 3 now reapplies the metal sheet and its UV slice. Desktop replays cover
all three styles, both paint paths, and the connected player and strip.
[Validation](validation/border-style-switch-2026-11-22.json).

22 November. Rounded aura-stem cap fill stays in the base junction mesh.
The unit fallback uses indexed branch triangles to choose its straight
horizontal and vertical sources. A cap-fill triangle has no arm index,
and including it in the source scan caused the scheduled nil comparison.
[Client acceptance](CLIENT_VALIDATION.md#damage-meter-taint-and-rounded-border-junctions).

<!-- FALLBACK-INPUT-WORK-R63-20261117 -->
17 November R63 is REJECTED/REMOVED. Both the combined descriptor/input and
scalar-only trials failed their declared CPU gates despite functional passes.
Root restored exact Core4fa7c12a/LF110827 and array testad065 at07:17:21UTC;
OtherE790 and earlier accepted behavior remain. All failed cost/counter evidence
is retained; no R63 improvement is claimed.

Production cold/warm/changed models had zero leaf-cache hits; aggregate fallback
reuse does not prove this admission. CB-36 and combat/group native latency
acceptance remain open. Root's later baseline CF64 capture is retention/review
pending; earlier versioned results below keep their historical scope.
[Both rejections and exact restoration](validation/fallback-input-work-r63-2026-11-17.json).
<!-- /FALLBACK-INPUT-WORK-R63-20261117 -->

The user renewed connected borders on 15 November 2026. Current runtime is
`shadow-support-r56`: current per-arm visible support, source-corner miters and
sampled-owner suppression restore T/X drop shadows, while aura/strip crests,
rounded caps and paint-only transitions remain prepared. The focused gate passes
147 scripts and 1,190 composed syntax checks; the two changed runtime files have
235 compiler prototypes, maximum54 captures. Native testing remains on hold by
the user's instruction. Existing R50–R55 results and remaining CB-36 latency work
keep their original scopes. [R56 proof and limits](validation/junction-shadows-2026-11-16.json).

| ID | Required behavior | Current implementation / acceptance |
|---|---|---|
| CB-01 | Type 1 fixed100%; type 2 fixed150%; no thickness control | Fixed metadata; obsolete saved thickness ignored without deleting settings |
| CB-02 | Same border coordinates/padding | Canonical eight-cell canvases;16px class-divider width; shared16x17 top/16x16 bottom aura caps on atlas/fallback clients; content geometry retained |
| CB-03 | Complete accent/no-tint previews | Full rectangle dropdown image and enlarged tooltip; native dropdown selection/navigation retained |
| CB-04 | Trinket button/ring/backplate accent | Existing EBS styling and paint-only refresh; item/action/cooldown behavior retained |
| CB-05 | One shared T/X and duplicate-edge surface | Local spatial neighbours; interval-specific acyclic paint owners; disjoint clipped source fields |
| CB-06 | All named shared HUD consumers | Micro menu; minimap/info strip; screen-side buttons; Flux Window; action strip; stance/pet bars; Trinket Menu; combat/noncombat grids; Info/status; player/target/focus/party subparts and aura/class/HP/resource edges |
| CB-07 | Intended overlays preserve behavior | Constructor preparation retained with no UF edit; friendly-dispel18618/portrait30240 checks PASS; R48 final-alpha/current-paint proofs PASS, native load-prepared transition acceptance OPEN |
| CB-08 | Stable load and committed geometry | Sheet preload; PLAYER_ENTERING_WORLD gate; atomic commit; transient hide/show/alpha does not prematurely unmask the connected HUD |
| CB-09 | Client-specific NPC chrome | Latest request: Forever NPC target/focus follows UI accent in either style; other-client NPCs retain natural art; no hostility tint |
| CB-10 | Multiple colors at T/X | Every branch uses its actual source RGB/opacity/material; no color-stack masks |
| CB-11 | Optimized work | R54 retains prepared plans/pair keys/owner phase and adds bounded observer reuse/public direct-alpha and fresh geometry guards;129 focused PASS/1182 composed syntax; owned max54. Native latency pending; CB36 remains open |
| CB-12 | Preserve input/controller/client behavior | Decorative textures only; native dropdown path; no routing edits; broader native secure/controller/taint/FPS checks remain separate |
| CB-13 | Unit PCs keep own class colors across all global accents | PC target/focus families retain unit-class borders and fills; NPC fills use configured UI material; enabled party class-border/backdrop setting and friendly dispel exception retained |
| CB-14 | Separate unit frames remain independent | No player-target joins; party instances, member pets/targets and previews have independent topology scopes, including neutral HUD bridges; detached chrome keeps its logical owner |
| CB-15 | Same positions and real Layout attachment updates | Canonical unit anchors/attach-detach retained; cached OOC right-portrait decorative+2UI leaves body/model/backdrop/padding unchanged; reported R43 target right red edge native PASS |
| CB-16 | Strip authority and cast internal connections | Actual-header row, cover/internal caps; R42 wider icon native PASS. R43 normal fill−2UI replaces+2UI gap, pet+2 retained; reported fill-origin native PASS |
| CB-17 | Live button/drag-drop layouts | Existing/new/named/all-point anchor references observed once; actual strip repack emits one final check; new/hidden pieces restore/reconnect; unchanged callbacks skip geometry solves |
| CB-18 | Nearby HUD panels attach and detach | At most12roots/48edge nodes/66pairs; fixed Flux Window decorative bounds are contact references, while compatible neighbors fit to them; restore on detach/hide; no idle ticker |
| CB-19 | Build only for actual geometry changes | Previous committed base geometry uses complete numeric structural guards; path validity/current material rebound separately; fresh paint/operation wrappers; isolated unrelated whole-HUD work still OPEN under CB36 |
| CB-20 | Complete bounded short arms and aligned aura caps | Junction fields stop at actual arm endpoints while tolerated contacts reach the node; aura decorative halves/edge tracks match their unit; icon/caption packing retained |
| CB-21 | Rounded target/focus contours and complete aura T | Complete native curved unit caps above bounded aura underfill; canonical dimensions; source-owned quads; R30 settled and repeated clear/return visual PASS |
| CB-22 | Target/clear, focus/clear, party, pet and ToT transitions | Retained roots/source paint and pre-unit class-divider bounds; R39 first/repeated native target/focus0reads/solves PASS; party/pet/ToT model/lifecycle guards pass; broader native group/combat operation unperformed |
| CB-23 | Complete straight spans beside partial T/X owners | Arm fields partition at source and inherited parallel-ownership boundaries; a short higher-priority source cannot erase the longer source beyond its shared interval |
| CB-24 | Side buttons fit inside minimap/window perimeter | Zero-gap cells; count/scale-aware packing shrinks within two columns to half native size before adding a third; bounded tiny-screen fallback; slot identities retained |
| CB-25 | Stance/pet shell contacts and real reflows | Existing shells join the nearby pass; final consumer layout commits dirty geometry; detach restores original outlines; input/content frames unchanged |
| CB-26 | Stable aura top crest after settling | Finite endpoint UV area stays in duplicated gutters; rectangular aura fields merge to native quads only when geometry/UVs match; cached UVs restored after material paint; r29 transient native FAIL; r30 settled/cycle native visual PASS |
| CB-27 | Restricted class-unit opacity remains paint-only | Public RGB/native Alpha and deferred layout retained; R41 native0work and R43 reported fit PASS; broader native private/combat/taint acceptance remains separate |
| CB-28 | Fixed icon dividers prepared without a selected unit | Shared class-slot and single-divider dimensions/anchors prepared at construction/configured layout; cache unchanged layout; retain last spec geometry while absent; unused spec-only duplicate unpositioned; first/repeated native R39 target/focus0work PASS |
| CB-29 | Flux Window dimensions remain stable | Window content/decorative dimensions stay fixed across embed/side changes; incompatible fixed contacts stay independent; user confirms Window/side presentation: scoped native PASS |
| CB-30 | Hidden duplicate sources cannot remove outlines | Interval-local rectangular/triangle fallback fields are compiled once and switch paint owners on public source/host availability; no transition geometry or resource work |
| CB-31 | Joined fields stay above participating chrome | Each source-parent canvas accumulates the maximum participating strata/level while retaining native source visibility and opacity |
| CB-32 | MicroMenu left stroke and fill match | Cache screen-bound stroke fitting and apply the same fitted bounds to its backdrop without moving button/content roots |
| CB-33 | Cast support includes pet and party paths | Actual header/party cache; pet+2UI Power fill; normal−2UI fill; portrait only changes border extent. R43 reported fill/target-edge native PASS; full client/unit matrix pending |
| CB-34 | Swing and ranged shoot use the same header treatment | Timers follow prepared wider icon/body/fill/cover anchors and R43 corrected fill; reported fill-origin native PASS; broader timer/client comparison pending |
| CB-35 | Combat paint does not rebuild or move committed borders | Fixed-layer/dirty-only scope retained; R48 disabled-alias alpha288→0 and registration Parent/Owner reductions preserve modeled output; native transition/performance acceptance OPEN |
| CB-36 | Load-time preparation and warm affected-part updates across all consumers | R53 reuses unchanged per-operation numeric fallback output after fresh source validation. Full geometry discovery/solve still runs for a genuine changed layout; complete all-consumer affected-part/latency acceptance remains OPEN |
| CB-37 | Complete source drop shadows at every T/X orientation | Restore the source shadow footprint at up/down/left/right T and X joins in both fixed-weight styles, including mixed branch colors. Use the shared, disjoint prepared geometry; retain cap protection, visibility fallback, existing budgets and static settled borders. No new masks, idle work, input or settings. R56: 486,467 shadow checks/56 scenes plus 111,147 material checks PASS; 147 focused scripts PASS. Native comparison deferred by user. |

## R53 local plans and commit-phase owner lookup

The quiet native R52 toggle measured232.41ms: geometry19.01, solve50.60,
plan88.94 and commit73.45ms. It is one real layout rebuild, not an established
repeated-solve storm. R53 keeps fresh native positions, current Source/mask/UV
checks, paint and visibility gates. Only immutable compiled numeric fields
survive a successful commit. One changed split reuses55/56 prepared operations
and reduces fallback compiler calls336 to6 with all72 source reads retained.
Actual minimap/button producer replays retain identical full numeric meshes.

Public owner identities are memoized only after original source paint settles
and cleared before live paint/retirement. Private, missing, cyclic and exhausted
walks cannot cache a negative commit result. Fresh derived-field parent/shown
checks remain; manual hide/reparent/private results still reject reuse. Deep
toggle GetParent work9591 to5562 is a modeled count, not native latency.

Staged warm/local plan CPU improved14-21% but cold preparation regressed1.6/7.1%.
The staged pair-key solve improved14.75% median in8 paired model trials; owner
CPU was small/mixed. These component results cannot be summed or treated as
final native/FPS acceptance.95 focused scripts pass; syntax1170 composes unchanged
prior checks with every changed/new file compiled. No new whole-corpus functional
sweep is claimed. [Exact sources and scope](validation/border-builder-2026-11-16.json).

## R50 adaptive fallback lookup and scoped proofs

`adaptive-fallback-r50` is frozen, following external checkpoint
`border-indexed-fallback-before-20261116T142859Z`. Dedicated1226 checks and Cost74
PASS. Final frozen gate: **467 scripts PASS/0FAIL;1157 Lua syntax PASS**,
changedDuringRun=[]; global Lua5.1 compiler/upvalue scan passes689 runtime files/
24857 prototypes, max57/0fail. The existing index fixture was modified rather
than adding a script, so counts remain the same as R49. No solve optimization
is implemented. All native coordinates remain fresh; readonly noisy
solve timing is not evidence for persistent coordinate caching or further changes.

The first unconditional tuple-index candidate is **REJECTED**: common full CPU
regressed+2.75%/+3.23%, with publication/memory costs. The adopted adaptive path
keeps exact R49 flat publication and unchanged linear lookup for buckets≤4. Only
a queried bucket>4 builds a lazy texture→b→c index. Full numeric comparison/current
paint, generation tokens and existing budgets remain authoritative.

Actual connected24/56-junction proofs preserve exact meshes,49/113 publication
tables and0 index builds for these small common buckets. Retained pre-window heap
is about2.4–2.8KB above baseline; this is not an allocation rate. Three sequential
alternating full-generation CPU pairs (seconds; includes publication) are:

| Fixture | Pair1 before→R50 | Pair2 before→R50 | Pair3 before→R50 | Median change |
|---|---:|---:|---:|---:|
| 24 junctions | .555→.495 | .488→.514 | .485→.480 | +1.43%, mixed |
| 56 junctions | 1.269→1.235 | 1.489→1.347 | 1.436→1.394 | −6.20% |

CPU windows exclude source loading, fixture setup and initial cold/warm passes;
GC remains enabled. Whole-child wall time is separate. Windows os.clock process
CPU may be quantized to15.625ms, and the24-junction result does not establish a
common-case speedup. The separate dense1024 stress median full CPU−78.12% and
lookup probes524800→2560 are **stress-only**, not a real-HUD/native timing claim.
Raw evidence is archived in `border-r50-fallback-adaptive-results.json` and its
`border-r50-fallback-adaptive-realistic-results.json` addendum; the latter replaces an invalid zero-
field56 fixture with actual fallback fields under original fragment budgets.

Native R50 cost is **PENDING**. Wait until **all owned CPU/test/docs checks have
finished** before a quiet repeat, avoiding the confounded early R49 capture.
Last quiet R49 remains207.94ms;208ms hitch and CB36 all-consumer load-ready/warm
changed-part acceptance stay OPEN. Combat/friendly-dispel constructor preparation,
source/private/paint guards, accepted fits and settings are retained. No native
FPS/taint guarantee or new default monitor/profiling preference is introduced.

## R49 localized parts and scoped proofs

`localized-parts-r49` is frozen at the
`border-localized-work-before-20261116T134411Z` external checkpoint lineage.
The user requires load preparation and updates confined to affected parts across
all border/UI consumers. This implementation advances that requirement; it does
not establish complete native acceptance under CB36.

Observer reverse dependencies limit **snapshot refresh only**. A pure-phase
StaticOwner memo reduces360 parent reads to4, while source coordinate reads stay
360→360. All native coordinates are refreshed, with no persistent position cache.
The63-check proof covers private/availability transitions without an observer
signal. A separate pure-plan Source memo reduces73 queries to25 for25 source
textures with exact mesh output across820 checks; cleanup covers errors/budgets,
raw-source restoration and opaque alpha.

Bounded fallback numeric reuse retains exact meshes for both styles across854
checks: cold576 clip/432UV operations become0/0 when warm; one local move uses
24/18, with138 hits/6 misses. Unchanged-operation Draw reuse/preclaims preserve a
connected56-operation scene across9620 checks: warm56 reuse/726 FieldSet calls;
one local move54 reuse/2 misses/948 calls versus roughly6780 calls before reuse.
Opaque A/B changes and rollback after preclaims are covered. These are desktop
production-code/work proofs, not native timings or broad all-consumer acceptance.

An in-progress native reload exposed Lua5.1's60-upvalue limit: Flush had63.
Bookkeeping extraction lowers the measured maximum to57; the focused border
check examines107 functions. The frozen final gate is **467 scripts PASS/0FAIL;
1157 Lua syntax PASS**, source before/after changed=[] stable. A global Lua5.1
compiler/upvalue scan passes689 runtime files/24857 prototypes, max57/0fail. The
user confirmed the native compile error gone; this fixes a meaningful regression
but does not establish native performance acceptance.

The first R49 cost,404.49ms, was captured while owned full-suite/docs CPU jobs ran.
It is **confounded**, not a paired causal regression measurement. After all owned
jobs were held, the quiet repeat reports **207.94ms**:

| Phase | Quiet native R49 ms |
|---|---:|
| Preflight | 0.69 |
| Alignment | 0.20 |
| Geometry | 23.74 |
| Solve | 30.86 |
| Plan | 87.87 |
| Commit | 64.59 |

The repeat has311operations/511fragments/3602triangles; base115hits/2misses;
sourceReads527/sourceHits516; fallback2037hits/10misses. Commit fragments/fallbacks/
mesh/retire are10.71/14.13/37.12/1.20ms. Setter calls/hits/writes are10014/8911/1103;
alphaReads1803/alphaWrites58; basisReads96; drawReuse91. Plan cuts/branches/owners/
cells/fallbackMesh are11.10/13.86/3.40/2.87/56.37ms. R48's216.31ms and this207.94ms
are single captures, not a paired FPS comparison. A208ms hitch and CB36 remain
**OPEN**; private values/source freshness and accepted fits stay guarded.

R50 subsequently implements the scoped adaptive fallback lookup recorded above;
its full/global gates PASS, while native cost remains pending. This R49 result
does not validate that implementation; broader native parity/taint/FPS remain separate.

## R48 prebuilt joins and scoped proofs

The border runtime is frozen as `prebuilt-joins-r48` (Corea6d1ef45). Compiled486
checks/28focused scripts and opacity3482 checks/36focused scripts PASS; independent
read-only review found no actionable issue. Frozen full gate: **462 scripts PASS/
0FAIL;1152 Lua syntax PASS**, with sourceBeforeAfter changed=[] stable. Concurrent
Trinket runtime/new-test changes were present before freeze and remain included/
preserved, not attributed to border work.

The user requires load preparation and warm affected-part updates across every
FluxUI border/UI consumer. An isolated change should not repaint/rebuild unrelated
HUD surfaces; actual global settings or new native data still update affected
parts. This all-consumer native acceptance target remains **OPEN** under CB36.

Bounded base-operation geometry reuse uses the previous successful generation.
The numeric structural guard covers actual ArmSlices, source UV/bounds/gutter,
protected caps and mode. Material validity is checked fresh and current material
is rebound; a valid material path is deliberately outside the numeric fingerprint.
Each reuse has a fresh current paint/operation wrapper, never old color/alpha/op
objects. Tests cover remote/private UV, masks, gutter/subpixel/cap/aura changes,
committed-only publication and error rollback against disabled-cache output.

A connected56-junction replay retains exact meshes/current paint:

| Stage | Base hits | Base misses |
|---|---:|---:|
| Initial build | 0 | 56 |
| One local move | 54 | 2 |
| Warm repeat | 56 | 0 |

Final-alpha logic avoids a public restore-to1 before gating to0. Public source/
ancestor availability memo is local to a commit; opaque native values retain their
existing sink/guard rules. Three paired production-code opacity replays preserve
exact meshes:

| Modeled work | Before | R48 |
|---|---:|---:|
| Alpha writes for144 disabled aliases | 288 | 0 |
| Registration Parent calls | 28392 | 112 |
| Registration Owner calls | 3042 | 14 |

Live color/visibility transitions use zero solves/new resources in these proofs.
Constructor audit already finds combat/dispel frames/clones, finite After(0)
startup preparation and Forever AddAuraSlot immediate batch1 prebuild. Existing
friendly-dispel18618/portrait30240 checks PASS; no unit-frame edit/resources are
added for that already-initialized setup.

Cost72 checks retain five optional cached cost lines, with baseHits/Misses added
to the fields line. No new monitor or profiling preference is introduced. These
are production-code/model correctness and API-work proofs. The subsequent native
R48 report is **216.31ms**, versus R47's286.82ms. These are single unpaired
captures, not an FPS comparison or accepted hitch fix; R48 has313 operations
versus R47's311, with511 fragments/3602 triangles in both. Native base reuse is
115hits/2misses.

| Phase | Native R48 ms |
|---|---:|
| Preflight | 0.69 |
| Alignment | 0.22 |
| Geometry | 26.99 |
| Solve | 34.61 |
| Plan | 65.48 |
| Commit | 88.34 |

Commit fragments/fallbacks/mesh/retire are10.97/15.50/60.62/1.00ms. Setter calls/
hits/writes are31758/31241/517; alpha reads/writes4219/151; basis reads96. Plan
cuts/branches/owners/cells/fallbackMesh are11.52/23.25/3.60/3.53/23.31ms. The reported
build cost improved, but a216ms hitch remains **OPEN**. All-consumer load-readiness/
affected-part acceptance under CB36 and broader parity/taint/FPS remain unverified.

R49 subsequently implements the scoped dependency/plan/fallback/draw work recorded
above, with full/compiler gates PASS and quiet native207.94ms still unresolved.
This earlier R48 capture does not validate the later implementation.

## R47 commit basis and frozen desktop gate

R47 (`render-basis-r47`) is frozen: full459 scripts/1149 Lua syntax and34 focused
scripts PASS with changedDuringRun=[] and stable sources. Basis40/cost70 checks
cover configured-parent public scale/local-origin memoization for one native
commit, including completion/error cleanup. FieldSet's cached unchanged-hit
comparison precedes argument-table construction. Existing live/opaque-color,
source-visibility and retirement policies retain their owners. Geometry reads,
solving and planning keep their existing lifetimes.

Three paired production-code replays per border type preserve exact connected/
hidden-parent meshes (135/146 fields). Modeled getter/allocation work changes:

| Modeled work | Before | R47 |
|---|---:|---:|
| GetLeft calls | 147/158 | 1 |
| GetBottom calls | 147/158 | 1 |
| GetRect calls | 147/158 | 1 |
| Scale reads | 294/316 | 2 |
| Argument tables for1000 cached FieldSet calls | 1000 | 1 |
| Native setter calls in that cached-call case | 1 | 1 |

The two baseline counts reflect the two style fixtures. Counts are modeled API/
argument-table work, not native CPU/GPU/FPS. The unchanged setter count is kept
explicit; argument-table reduction is not an extra native setter reduction.

The optional finite-watch `/fluxborders cost` report has five cached lines:

1. Last phase-cost summary.
2. Peak phase-cost summary.
3. Commit fragments/fallbacks/mesh/retire costs.
4. Setter calls/hits/writes, alpha reads/writes and render-basis reads.
5. Plan cuts/branches/owners/cells/fallback-mesh costs.

Additional costs are captured only while the existing native watch is armed;
there is no default extra clock, new monitor/global hook or profiler preference.
The native R47 report is286.82ms, with311 operations/511 fragments/3602 triangles:

| Phase | Native R47 ms |
|---|---:|
| Preflight | 0.67 |
| Align | 0.22 |
| Geometry | 26.48 |
| Solve | 32.01 |
| Plan | 83.15 |
| Commit | 144.30 |

Commit detail: fragments10.36/fallback20.34/mesh112.53/retire0.95ms. Setter calls
31758/hits31259/writes499; alpha reads5791/writes3165; basis reads96. Plan detail:
cuts10.59/branches43.13/owners3.27/cells3.17/fallbackMesh22.74ms.

This is **NOT an accepted native hitch fix**. R47 returns near the R45 reported
279.73ms baseline after R46's305.49ms; separate reported samples are not a paired
native FPS or exclusive CPU study. Desktop read/argument-table proofs remain
valid but do not establish native performance, full parity or taint safety.

The user now requires combat and friendly-dispel presentation to be prepared
before loading finishes, with those transitions using prepared paint afterward.
That follow-up is **OPEN**; frozen R48 final-alpha/availability/base-geometry
proofs and frozen462/1152 gate are above; native acceptance remains pending. Existing
accepted fits and prior diagnostics/settings must remain. No specific alpha or
color path is declared the measured cause from aggregate counters alone.

## R46 incremental reflow and measured API work

R46 is frozen as `incremental-reflow-r46`: full458 scripts/1148 Lua syntax and33
focused scripts PASS. The full gate's before/after source manifests are identical
(changed=[]). Desktop work comparisons execute the actual code against modeled
widget boundaries; they do not measure native CPU/GPU/FPS or accept the hitch.

Incremental commit tracks active fields by epoch and reuses their public native
setter state. Live RGB changes update that cache; opaque RGB invalidates it.
Retired pooled fields avoid repeated Hide calls. The1670-check regression moves
one separator through8 panels and801 fields. Three paired runs for each border
type preserve exact initial and changed meshes:

| Modeled work per reflow | Archived R45 | R46 |
|---|---:|---:|
| Widget setter writes | 10025 | 143–146 |
| Writes on unrelated fields | 8764 | 0 |
| New textures | 1 | 1 |

Rectangle memoization is limited to a pure read phase, with guarded inputs and
cleanup after errors; no cached rectangle survives a mutation phase.38 checks
with320 pieces/160 hidden hosts reduce GetRect7374→485 while preserving exactly
160 operations/640 fragments/1920 triangles. Safe polygon reuse and strict cap/
fallback rejection pass441 checks and three paired geometry digests:50 iterations
against300 distant caps reduce90000 clipping builds to0. These are API-work and
exact-output results, not measured native speedups.

The real `border.junctions` trigger expands noncombat grid95.788→128.278 and moves
Info x101.656→134.146; reflow is required. R44 pool/layer caching preserves nine
modeled meshes but still measured281.3ms natively. R45 fixes the diagnostic guard
that rejected debugprofilestop timestamps above10000000, using a finite
nonnegative clock instead. Its dated external baseline
`border-incremental-reflow-before-20261116T125123Z` records Core357435e9 and a
279.73ms native peak with311 operations/511 fragments/3602 triangles:

| Phase | Reported R45 ms | Reported R46 ms |
|---|---:|---:|
| Preflight | 0.19 | 0.73 |
| Align | 0.23 | 0.25 |
| Geometry | 24.84 | 26.77 |
| Solve | 32.36 | 32.42 |
| Plan | 85.48 | 85.69 |
| Commit | 136.62 | 159.63 |
| Total | 279.73 | 305.49 |

The subsequent native R46 build is305.49ms with the same311 operations/511
fragments/3602 triangles. Native optimization acceptance is **FAIL**: the matched
modeled setter/getter/clipping reductions did not transfer to this real HUD.
Desktop parity/full458/1148 results remain valid, but they do not override native
cost. These separate reported builds are not a statistical timing or FPS study.

Hitch resolution remains open. R47 commit-basis/setter-hit and expanded optional
costs pass their frozen desktop gate above; native comparison remains pending.
Accepted R43 fit scope remains; no new monitor or profiler/settings changes were
made. Broader native parity/controller/combat/taint/FPS remains unaccepted.

## R43 fill origin, target contour and combat attribution

The inspected casting-bar fill's first artwork column is opaque. Its leading
gap came from normal TimerBar contentLeft+2 sitting3.5/4 UI units inside the
selected border core, not from transparent art or a UV margin. R43 changes only
that normal fill origin to−2; pet's Power-overlay inset remains+2. Existing swing/
Shoot source anchors inherit the fitted row. Actual source-field13422, cast1820
and timer1110 checks PASS. Native R42 icon width is accepted. The user now
confirms the R43 fill origin looks right: scoped native PASS.

The right portrait overlaps the unit body by2 UI units, while the complete outer
box includes its full width. Identical border padding therefore placed its red
right stroke2 units inside the outer stroke; the left portrait had no exterior
mismatch. R43 prepares only portrait.FluxBorderFrame's right extent+2 on RIGHT,
restoring0 on LEFT. It caches completed normal OOC fitting and makes no combat
anchor writes. Original corner/edge anchors, padding metadata, unit body, portrait
model and backdrop owners remain unchanged. The actual constructors, positioning,
tint and shared-factory model passes30240 checks in both types/mirrors/alignments/
scales; archived source fails the right-core alignment check. The user now
confirms the target right red edge looks right: scoped native R43 PASS.

Regen's existing squeeze producer now skips nested layout only when the current
public native width differs from the desired width by less than1/1024 UI unit.
A changed width still updates; settings/global paths retain their forced refresh.
The actual regen route remains inside existing Regen uf.Squeeze timing.190
producer checks PASS; three matched5-frame/10-exit desktop pairs reduce50 nested
writes to0. This is modeled work, not proof of native hitch resolution.

The R42 bounded watch observed one410.7ms Events PLAYER_REGEN_ENABLED callback
near+7.7s and a524ms frame gap. Its owner remained unmapped; the printed report
omitted its saved failed flag. The actual Events timing includes pcall(fn) and
error-handler processing, so the span cannot yet be assigned to successful work
inside any named subscriber. The gap is not automatically exclusive Flux CPU.
No speculative Glow, squeeze or other producer attribution is accepted.

Core Events now caches a bounded registration debugstack once per regen callback
function, when available. The existing optional finite watch uses that origin and
prints failed=true/false. A registration origin identifies the registering source,
not every nested hot callee.290 origin/124 watch/1066 observer checks PASS. There
are no dispatch-time stacks, new monitor/global hooks or profiler preferences.
Frozen R43 full453 scripts/1143 Lua syntax PASS stable. Native fill-origin/target-
right-red-edge comparison is scoped PASS. The subsequent finite watch observes a
305.4ms Scheduler structural.callback near+10.7s with failed=false and a13.2ms
eval.listener with failed=false. Three frame gaps peak at371ms; recorded diagnostic
sections total16.35ms/0.13ms peak. Those sections do not cover all observer seams
or establish exclusive CPU or whole-gap attribution.

The later cached token identifies this structural work as `border.junctions`,
with a real grid-width/Info-position change. A shared owner with the older R42
Events410.7ms span is still not established. R44/R45 native costs and R46 work are
recorded above. Other native pixels/combat/controller/taint/FPS and complete hitch
resolution remain unaccepted.

## R42 wider timer icons and scoped acceptance

The native R41 icon width remained too narrow. R42 adds4 UI pixels to the icon
frame/visible width for every non-pet cast row, leaving its height and the total
header width unchanged; the adjacent body becomes4 pixels narrower. The existing
swing/ranged source anchors follow that row. Pet's padding0 Power overlay remains
without an icon. No other border geometry policy changes in this candidate.

Sixteen focused scripts PASS, including1770 cast,12462 source-field,1110 timer
and775 party checks; all1140 Lua syntax checks PASS. Exactly5 files differ from
the frozen R41 full gate: the Core version marker, CastBar and3 affected fixtures.
The complete450-script suite was run for R41, not this R42 delta. The user later
accepted R42 icon width; fill start and target right-edge alignment remained FAIL
and led to R43. That acceptance does not cover all new pixels.

Three native R41 combat10s intervals each report zero border solves, geometry
reads, panel alignments and full requests. This accepts static border-work
behavior only; the user still reports a slight first-exit hitch. The measured
largest partition is3.43ms and named total6.23ms inside98.86ms wall. That envelope
includes a frame boundary and other unmeasured work, so neither the entire hitch
nor remaining latency is attributed to those named functions or Flux CPU.

The subsequent native check accepted width and used the existing bounded
`/fluxperf watch 60 50`, `/fluxperf watch off` and `/fluxperf spikes`; its slow
callback observation is recorded above. No CVar/profiler change was made. Two prior on-disk
diagnostic files were preserved externally; settings were not edited. Rendering,
controller/combat/taint and complete hitch resolution remain separate acceptance.

## R41 combat and timer remediation

The portrait border now reserves its unit-root+17 layer during CreatePortrait,
after the pet's separate portrait-parent adjustment. Both combat entry and normal
restoration repaint the existing source without moving its frame level. Its
prepared source canvases therefore retain their compiled layers. This also makes
the portrait's normal paint priority consistent from the first solve; native
junction colors and contours still need retesting.

PLAYER_REGEN_ENABLED is a permission boundary rather than an automatic layout
change. The existing scheduler resumes only already-dirty geometry/material work,
without adding a global invalidation. Repeated wakes coalesce; a clean exit does
nothing. Genuine deferred position, UV and style changes still commit once. The
actual lifecycle regression passes20 checks, and the actual portrait constructor/
paint regression passes88, including protected-setter guards. Three matched
desktop pairs with500 unrelated pieces and10 clean combat exits each record R40
10 geometry passes/10 full requests/15050 GetRect calls versus R41 zero of each;
both variants perform zero solves and allocate zero new graphics objects. This
models removed API work, not native CPU/FPS or resolution of the reported lag.

Player swing, offhand and ranged Shoot/Auto Shot use the prepared cast row's icon,
border, fill and HeaderCover anchors. Their timer modes are prepared together;
mode changes reuse those bounds. Cast and ranged-school halo/backdrop art uses a
preallocated FillEffectHost clipped to the fitted fill where SetClipsChildren is
available. No per-cast clipping host or mask is allocated. Existing capability
fallbacks and timer/gameplay ownership remain. Frozen R41 full450 scripts/1140
syntax PASS stable after two fixtures were updated to the requested clean-regen/
no-layer-write contract. Initial448PASS/2old-expectationFAIL outputs stay archived.
Three later native R41 static-work checks PASS as scoped above; first-exit hitch
and icon-width complaints remain. R40 Window/side PASS and cast/combat FAIL retain
their historical scope; R42 changes only the requested width.

## R40 prepared panel and cast corrections

Flux Window is a fixed reference for the bounded nearby-panel pass. Neither its
content nor its decorative box expands when side buttons appear or minimap embed
state changes. Compatible neighboring chrome meets its existing strokes; an
incompatible fixed reference keeps its own outline. Side buttons have zero gaps
between widgets. Their automatic geometry includes current count and scale,
shrinks within two columns down to half the native widget size before adding a
third, and uses a bounded whole-screen fit if even that density cannot fit. Short
lists retain their native size; saved slot order, actions and visibility/flyout
owners remain. Real count, scale and embed commits recompute once.

A retained hidden duplicate previously kept ownership of shared intervals while
its native parent hid the only surviving paint. R40 compiles alternative owner
fields for each cut interval and junction triangle during the structural commit.
Own source and public ancestor availability gates only the affected prepared
fields; partial overlaps restore only their shared interval. Retired fields stay
inactive. The availability walk stops before the retained unit root, leaving
unit-existence visibility and opaque alpha with native parents/sinks. Show/hide,
public opacity and recolor dispatch touch per-source listeners without geometry
reads, solves, new frames or new textures. Structural budgets still bound the
prebuilt alternatives. This is model/work evidence, not a native FPS result.

Raised junction fields remain children of their original source parent. Each
canvas retains the highest participating stratum and frame level across all its
committed joins, preventing a later lower join from lowering earlier paint. The
MicroMenu screen-edge fitter caches its clamped stroke bounds and applies the
same bounds to its sibling backdrop. The shared class divider now uses the
canonical16px vertical canvas in atlas and file-backed construction.

Cast rows cover the actual outer header, rather than the wider detached atlas.
The icon and body touch without reserving an extra gap; style tracks fit their
border, icon and timer fill inside that header. An opaque cast-owned HeaderCover
below icon/fill covers underlying names and separators. Only the four facing
icon/body caps are marked internal, retaining the rounded outside caps. Junction
arm sampling uses the same accepted welded-contact reach as the solver, closing
a reproduced type2 crest gap at effective scale2.5 without bending source fields.
The pet's real padding0 layout remains a full Power-row overlay with no icon.
The actual party wrapper guards public dimensions/anchors, caches unchanged
layout, and uses the existing deferred owner for protected changes.

Frozen R40 full448 scripts/1138 Lua syntax PASS with unchanged sources. Focused
source-field models pass2641 owner-visibility,6480 MicroMenu,24 divider and12462
cast checks. The cast regression samples existing canonical TGA alpha
through actual drawn fragment/triangle UVs for headers20/25/36, both alignments,
both types and effective scales.75–3. It rejects former arm reach and disabled
internal-cap controls. These checks preserve historical R39/R30 scope. The user
accepts Window dimensions and side packing, but rejects cast fitting/start-red
and the broken border left after combat portrait tint, with large combat-exit lag
reported. R41 remediation is described above; the model passes do not override
that native failure.
Other R40 pixels, all-client/controller/combat/taint and measured CPU/FPS remain
unaccepted. The lag report is not a CPU/FPS measurement or proof of taint.

## Geometry, paint and ownership

[FluxBorder.lua](../FluxBorder.lua) registers styles and decorative pieces.
[BorderJunctions.lua](../Core/BorderJunctions.lua) reads public geometry, compares
local parallel neighbours and resolves perpendicular T/X arms. Full eight-piece
outlines can also own extra HP/resource or icon dividers. Source UV coordinates and content/input anchors remain consumer-owned. The bounded
set of named HUD panels may adjust compatible decorative FluxBorderFrame boxes
around fixed references such as Flux Window;
unit bodies, secure roots and content bounds remain unchanged.

The renderer suppresses only the original piece opacity while drawing pooled
rectangular fragments and disjoint branch meshes. Native textures share the alpha
channel between SetAlpha and SetVertexColor (confirmed by the user's Forever
probe: zero then RGBA1 returns alpha1). Every author recolor, including identical
RGBA, now re-suppresses the original synchronously. Author RGBA/alpha is cached
for later rebuilds rather than read back from the suppressed texture. Positive
opacity/color changes forward immediately without geometry work. Retained unit
pieces also keep geometry through zero crossings; ordinary dynamic HUD pieces
still request one coalesced structural update. There are no mask allocations,
mask removals or Texture script hooks. Source UV fields remain affine and straight;
r3/r4 center shearing was removed because it visibly bent borders near junctions.
Perpendicular clipping and longitudinal endpoint splitting prevent neighbouring
atlas cells leaking. Straight internal dividers crop their actual paint rectangle
to logical stroke endpoints, including isolated/L endpoints that produce no T/X.
Previously only topology endpoints were shortened; the full cap field still drew.
UVs are cropped from the original rectangle, preserving source scale/profile. Junctions sample each edge's actual texture; historical
`JunctionWide*` atlases are no longer loaded. All originals/fragments/meshes use
zero texel snapping bias and disabled pixel snapping, matching pinned native
`NineSliceUtil.DisableSharpening`. Protected frame rounding is untouched.

All nearby parallel runs are compared in bounded spatial buckets. A representative
line had hidden the native Grid.Top80.89/Menu.Bottom82.54 contact. Interval ownership
now splits at existing ownership boundaries and resolves the current paint owners,
including a third border behind an already owned intermediary. Ties use stable
registration identities. The graph is directed by one total paint priority;
no cyclic ownership or global center shifting is used.

Opposing overlapping bevel/shadow fields can deduplicate beyond the old close-core
threshold. The losing source's full normal footprint is removed over the shared
interval. Distinct unit owners instead keep both cores/caps and partition facing
shadows without creating a T/X between units. Internal pieces of one unit still
connect. A no-target placeholder and UIParent-owned atlas/separator hosts retain
their logical unit owner.

Target, portrait, atlas and outer chrome retain their original shared-factory
geometry and owners, like player/focus. R11-r16 target-only masks, hardcoded
straight runs and persistent host were removed after native rejection. Backdrops
stay under original unit owners; the no-target placeholder uses its original
independent shared outline and logical target owner. The actual target initializer
matches the verified pre-r11 source, preserving layout, text and gameplay handlers.
Coincident complete outlines also share their corner caps: duplicate edge cuts
alone had stopped at stroke centers and left repeated outer cap/shadow fields.
Matching same-orientation corner rectangles within one physical pixel are removed
from the lower paint owner, only for already compatible shared-edge groups.
Separate units and explicit overlays remain independent. Hide/show restores the
next complete owner; source UVs/frame geometry are unchanged.
R20 additionally distinguishes an actual corner junction from a nearby internal
T/X whose32px window merely overlaps that corner. Such an unrelated L cap stays
intact. Its rectangle is excluded from all branch polygons before UV sampling;
the original and junction cannot stack there. Actual T/X cap replacements and
coincident-outline dedup remain. Protection is bounded64cap rectangles and256
intermediate fields per triangle, with the existing final triangle budget and
original-art fallback. No new native APIs or update owners are introduced.
Pet/target-of-target/member-target blocks connect and deduplicate their own
base/atlas/outer pieces in a logical-unit scope, without joining the underlying
main unit or HUD. Detached atlas hosts resolve to that same scope.

The actual action strip's top edge has explicit paint priority. It remains the
continuous horizontal border below player/target; their sides terminate at that
edge. Its junction meshes and retained top fragments live on a raised, noninteractive
child of the persistent strip, above portraits while inheriting strip visibility. Cast icon/shell
pieces share a separate connection plane, preventing the shared renderer from
raising an underlying name/class/spec separator above the cast fill. Cast fill,
spark, interrupt, shield and gameplay-color owners remain unchanged.

R18 forced a global fill across the target/focus family. The user subsequently
requires unit-class backdrops too: r22 removes that blanket override. R24 uses
unit-class fills for PCs and the configured UI material for NPCs, including
normal portrait/cast restoration. Independent party class/backdrop, dispel and
combat-red policies remain. The broader native NPC/player color and lifecycle comparison remains pending.

R19 aura caps now unconditionally use the common16x17 top/16x16 bottom sizes.
The normal fallback previously used17x17 while compact focus corrected its sizes.
Atlas and legacy paths now share those dimensions without changing aura icon,
caption or faint-alpha policy.

The nearby pass includes strip, Trinket, FluxWindow, combat/noncombat grids,
Info, surrounding envelope, minimap, zone header and side-button host. It has at
most12roots/48edge nodes/66pairs. Only the owned HIGH side host explicitly joins
the HUD plane; unrelated HIGH windows remain separate. Content/input roots keep
their anchors/scales/dimensions. Common floors extend outward; strip top stays
authoritative. Detach/hide/effective-alpha0 restores complete original boxes.

R23 derives nominal strokes directly from root rectangles and the immutable
ApplyTo padding metadata. It no longer recovers them from its own moved textures,
which could feed float-sized readback drift into new alignments. Snapshot tests
use a1/64physical-pixel tolerance and retain their comparison baseline for
cumulative movement. Actual rendering coordinates/UV fields are not rounded.
Repeated no-op callbacks retain committed paint. R24 delayed burst wakes call
Flush without setting fullDirty again. Final bar/embed/side transactions commit
observed changes synchronously; unchanged transactions still stop at preflight.

Aura border boxes use common cap offsets and exact selected-style header tracks.
Normal target/legacy-focus border widths lose the old13-unit decorative overhang,
and their buff border compensates the existing10-unit content offset. Aura icons,
containers, packing and captions retain their original positions. Compact focus
uses a style-dependent nest. Unchanged border anchors are cached; combat defers
new decorative fitting. Short junction arms stop at their real endpoints while
tolerated incoming contacts still reach the common node, preventing a straight
stub reappearing beyond a preserved outside cap.

The user authorized lowering the strip and its inner buttons. R24 lowers the
root by2UI units relative to its existing status floor and the inner content by2
units. Existing size, expansion anchors, sensing offset and saved assignments
remain; both border styles use the same geometry. Native pixel fit is pending.

R25 explicitly retains all native16x17 upper unit caps where an aura stem
meets the unit. A small continuation of the incoming aura source fills the
transparent outside turn below that retained cap. Ordinary unrelated L caps
remain protected. Source UVs, unit tint and aura opacity stay independent. The
actual aura factory also fixes Top17/Bottom16/Left16/Right16 dimensions on every
fallback path; prior fallback edges conflicted with the corrected cap sizes.

R26 introduced a pooled, noninteractive source-parent child canvas; R40 retains
the highest participating stratum/level across all committed joins on that canvas. A retained curved-cap canvas sits two levels above
its source. Sprite pools remain indexed by their original paint owner so live
recoloring still reaches the mesh. This corrects a reproduced sibling-layer
contract, but native r26 feedback rejects the remaining top-middle gap; the
layer change is not proof of its native cause.

R27 replays the exact native six-rectangle sample at0.75scale. Aura top tracks
are226.380physical pixels, with middle vertical tracks853.724 and855.599. The
old diagonal partition introduces a bevel/shadow notch in this software replay.
For a horizontal/down T between two aligned aura Top edges, r27 instead keeps
the horizontal crest through one source pixel inside its track and butt-ends
the vertical stem beneath it. Rectangular branch fields are disjoint; incoming
UVs stay affine. All other node partitions retain their existing treatment.
The user still sees a horizontal top-line gap in game: **unresolved**. R27
committed bits11/28triangles/level1/alpha0.40000003576279, so a missing topology
node does not explain this selected-target sample. The earlier no-target
`hidden or awaiting geometry` diagnostic is expected and not a visual failure.

`/fluxborders aura` reports cached committed Top/middle runs and the active
middle node without a solve or full layout read. It expects a selected target
with visible panels; no-target output is deliberately empty. The first long
chat probes exceeded the native input limit and supplied no layer evidence.
Software draw-list captures are diagnostic renders, not native screenshots.

R28 fixes a separate reproduced coverage failure: a short high-priority
shared source could win the entire arm, then stop before the longer source
resumed. Each arm now partitions at actual run endpoints and inherited parallel
owner boundaries. Source material/tint resumes only where it owns that interval.
The existing128boundary and mesh budgets bound this additional build-time work.
Party instances additionally have their own connection scope, so neutral pieces
cannot bridge separate members or live/preview instances with the same token.
The shared outer host records its logical unit owner like detached atlas hosts.

R28 added stance and pet shells to the bounded nearby pass, which contains
12roots/48nodes/66possible panel pairs. Their final layout paths commit dirty
geometry after their dependent anchoring. The historical R28 side-screen packing and reserved
width were unchanged; widget size lost twice `min(2,cellSize*0.05)` local
units. Thus standard widgets gain2units per edge, with at most12% shrink for
small cells. Embedded widgets keep their established size. Existing flyout and
combat deferral owners remain; native smaller hit-region/controller acceptance
is pending. No new setting, focus stop, action program or binding is added.

R29 addresses singular UV fields: extending an endpoint by repeating exactly
one texture row/column produced zero UV area. A half-texel affine guard inside
the canonical duplicated gutter keeps exact core RGBA; two type1 outer filtering
fringes can change by at most0.25/255alpha. No TGA is modified. The native line
appears briefly and gaps again, so finite sampling alone is NOT accepted.

R30 merges a rectangular aura source field into one ordinary texture quad only
when its triangle union fills the rectangle and every UV agrees with that
rectangle's affine field. Triangular topology evidence remains available; actual
sprite count can be lower. The reported right-of-divider crest sample is covered
by exactly one ordinary quad in the production-widget model. Material forwarding
restores cached UVs after SetTexture, including native negative texture IDs.

Shared unit constructors opt into retained geometry, including initially hidden
units. Geometry ignores ancestor unit visibility/fade and, from R35, individual
unit-piece shown/opacity-zero state while requiring valid public dimensions.
Own piece Hide/Show masks/restores existing follower opacity, so hidden paint
stays hidden without changing topology. These callbacks do not invalidate the
prepared footprints. Relocated unit
branches remain children of their own source's raised canvas, inheriting native
visibility/opacity immediately in or out of combat; strip-owned crossbars keep
continuous crest paint when unit stems hide. Pet/ToT/party scopes remain separate.
The existing no-target placeholder is independent alternate paint, excluded from
prepared target deduplication. Actual size/position/scale, source changes and
settings still use the existing invalidation/atomic commit path. Broader native
lifecycle, hidden feature overlaps and combat acceptance remain pending.

## Refresh and performance

Geometry is prepared before atomic replacement. Transient Hide/Show/zero-opacity
callbacks retain committed art until the final coalesced geometry is checked.
Unit fades, own texture visibility and live colors update without a solve. Temporary combat/highlight
levels do not change paint ownership. Actual Layout moves, new attachments, changed piece positions/sizes, screen metrics
and explicit settings refreshes invalidate geometry. Retained unit frame and
source-piece visibility/fades use native paint without invalidating; combat defers
protected layout changes.

Weak dirty-object snapshots compare only changed owners first. Repeated unchanged
setters/registrations skip the whole-registry scan. Known canonical artwork paths
forward to active fragments and branch meshes in the same Lua call, so a unit's
class-material change does not wait for the structural scheduler. A changed final
geometry/source snapshot commits once; no idle driver continues afterward.

Initial adoption observes each public anchor reference (up to32points), including
siblings and existing SetAllPoints references. New SetPoint/SetAllPoints arguments
add new references; named frames resolve through the addon environment. Private
references are skipped; watched-object guards terminate cycles. There is no idle
polling or new action/cursor handler. Pet/stance/Trinket/grid container geometry
and newly registered pieces feed the same observer. The action-strip's existing
completed Layout.Apply path commits dirty observed geometry only when its
occupancy/drag layout really changed, after dependent layouts complete.

Limits bound4096segments,24000candidate comparisons,32768bucket entries,
2048operations,32fragments per source,8192total fragments and8192junction meshes.
Ownership boundary collection is capped at128. During a genuine layout burst,
geometry passes are coalesced and limited to20Hz. Private/unavailable values retain
original art; foreign masks are never removed. An error restores original paint
and propagates the original failure.

Matched desktop replay executes the actual r8 and current modules through modeled
widgets:100 unchanged setters with1000unrelated pieces produce1002 versus1
GetRect calls and zero solves in both. Repeating100identical native recolors
leaves original alpha1 in r8 and correctly suppressed alpha0 in current code. Visible class-material samples with delayed
paths fall from8/8 to0/8 before any deferred pass. These are API-work/paint-contract
results, not native CPU/GPU/FPS measurements. The user reported r9 performance
normal. Raw reports and exact sources are in the validation record.

## Coverage and native evidence

Existing shared factories cover the named HUD containers and unit subparts.
Direct HP/resource/status/icon/aura edges register semantic pieces. The separate
raid-cell bronze renderer already owns its joined grid/exterior corners; native
raid dispel/selection/aura overlays are not reinterpreted as battlefield borders.
Those distinct surfaces need separate native acceptance.

- R1: native loaded433pieces/nativeAtlas0, but joins remained detached/misplaced:FAIL.
- R2: native placement fixed, seam quality still failed.
- R3/r4: improved but bent profiles/flicker remained:FAIL.
- R5: user confirmed **Straight and stable now**:PASS for that reported defect.
- R6/r7/r8: shared shadows/attachments/no-target/cast/color follow-ups remained open;
  user also reported performance and delayed class hue. R8 audit95edges/16unmatched.
- R9: user reported normal performance; native821pieces/nativeAtlas0,
  37passes/4solves/33unchanged,11geometry reads/26fast skips, no fallback/dirty/queue,
  and73edges/0unmatched. The user still rejected target/unit-bottom and cast pixels.
- R10: user says all looks right except target; raised seam subsequently protects portraits.
- R11: persistent target shell source census: base Right, atlas Top, outer8,
  portrait8 and all three ToT outlines8. Target still FAIL. Native alpha probe1
  confirmed recoloring revived alpha-hidden borders; the previous mocks had
  incorrectly modeled vertex alpha independently from region alpha.
- R12: native alpha fix loaded, target still FAIL.
- R13:829pieces/nativeAtlas0;60passes/5solves/55unchanged;81operations/76fragments/
  520triangles;19geometry reads/41fast skips; no fallback/dirty/queue. Normal portrait
  hidden in target census; ToT still owns three full logical outline sets. FAIL target.
- R14: isolated target-of-target shell and anchor observers; user still reports stale
  action strip and unwanted main-target outlines. Screenshot shows raised teal fill.
- R15: target fill owner restored and actual strip completion invalidation added.
  User: closer but still wrong; latest screenshot shows residual divider stubs.
- R16: user says target-of-target and outer outlines still wrong:FAIL.
- R17: user says target/ToT completely wrong:FAIL despite common source and corner dedup.
- R18: shared background material retains own-class borders; no visible change per user:FAIL.
- R19: user says some nearby joins still wrong and some target/ToT shapes differ:FAIL.
- R20: user reports **Shapes now match** for self-target/ToT outer corners and
  nearby T/X against player/focus in both types: scoped native PASS.
- R21: user reports **These joins now look right** for the nearby HUD joins in
  both types: scoped PASS. Subsequent images reveal smaller remaining defects.
- R22: counters grow1242→1400passes,320→365solves,963→1098alignments in about10s
  unchanged HUD: native static/performance FAIL; no FPS was measured.
- R23: first66passes/6solves/18reads/6alignments, later400passes/9solves/70reads/
  6alignments. Interval unspecified; alignment growth stops, but no full static/FPS
  acceptance. User still reports NPC fill and aura gaps:FAIL.
- R24: native10s idle delta0solves/0alignments/0geometryReads/60checks/0fullRequests:
  scoped idle PASS. User still reports the top-middle aura T gap.
- R25: native10s idle delta0solves/0alignments/0geometryReads/62checks/0fullRequests:
  scoped idle PASS. Remaining gap specifically top-middle aura T; rounded contour
  acceptance was not separately confirmed.
- R26: selected-target cached T bits11/19triangles/level1/alpha0.40000003576279;
  horizontal gap remains:FAIL. Native layer absence is not proven.
- R27: selected-target cached T bits11/28triangles/level1/samealpha; horizontal top
  gap remains:FAIL. No-target cached runs were empty as expected. Exact native
  model crest coverage passes, which does not override the native failure.
- R28: user reports **works now mostly** and singles out the aura top-middle T;
  new screenshots show gaps on target and focus. Scoped improvement for earlier
  party/bar/window/side cases; no exhaustive grouped/combat acceptance implied.
- R29: aura top line appears briefly on targeting, then gaps again:FAIL. User
  renews static load geometry through target/clear and focus/clear.
- R30: ordinary aura quads plus retained unit footprints/source visibility;
  native line stays complete after settling and repeated target/focus clear-return:
  scoped visual PASS. Static transition delta4solves/4reads/0alignments/49checks/
  0fullRequests in10s:FAIL.
- R31: hold prior resource alpha and public layout fact while a unit is absent;
  real producer+solver230checks and20clear/return cycles show zero reads/solves/
  allocations. Native target delta0solves/1read/90checks; focus10solves/78reads/
  506fullRequests/96checks with user-reported lag:FAIL.
- R32: idempotent restricted-paint retirement removes full invalidation storm,
  but focus20solves/21reads/574privateAlpha callbacks; lag remains:FAIL.
- R33: pinned native SetAlpha sink with cached public RGB removes restricted
  opacity from topology; focus17solves/17reads/782privateAlpha callbacks; class-
  colored player focus and target switching still lag:FAIL.
- R34: cached native dirty trace reports source own shown/opacity-zero and
  initial geometry availability changes. Diagnostic names climb to a named
  ancestor; an unkeyed outer-frame label can represent an anchored texture.
- R35: extend static ownership to individual textures and known logical unit
  roots. Prebuild even own hidden/alpha-zero pieces; source Hide/Show forwards
  native opacity to prepared followers. Reproduced trace replay26220checks PASS
  with zero probes/solves/allocations including lockdown. Native focus1solve/1read
  and target0/0; later initial geometry availability still required producer fix.

- R39: first/repeated native target/focus transition counters PASS; exact samples
  and earlier full439/1129 gate retained below.
- R40: Window dimensions and side packing both look right: scoped native PASS.
  Cast fitting and start-red paint still FAIL; combat portrait red leaves broken
  unit borders after combat, with user-reported large combat-exit lag. Remediation
  pending at that revision. No measured CPU/FPS or taint result; other native
  acceptance remains open.
- R41: portrait source layer prepared once; clean combat exits no longer request
  global work; swing/ranged header and clipped school-art remediation implemented.
  Frozen full450/1140 PASS stable after two intentional policy-fixture updates;
  initial448PASS/2FAIL archived. Three native10s combat intervals each0solves/reads/
  alignments/fullRequests PASS; slight first-exit hitch and narrow icon remain.
- R42: non-pet icon width+4UI and body width−4UI preserve height/total header width;
  swing/Shoot follow source anchors.16focused/1140syntax PASS with5files changed
  from the R41 full gate; no full450 R42 claim. Native width later PASS; fill and
  target right edge still FAIL. Watch records410.7ms unmapped regen callback and
  a524ms gap, with failure state not printed.
- R43: fill origin−2 normal/+2 pet; cached target decorative right+2; unchanged
  regen squeeze skip; cached registration-origin/failed reporting. Focused checks
  PASS; frozen full453/1143 PASS stable. Native fill-origin/target right red edge
  both look right: scoped PASS. Remaining watch:305.4ms structural.callback and
  13.2ms eval.listener each failed=false;3gaps/371ms peak. Cached token later proves
  border.junctions real grid/Info reflow; old R42 Events410.7ms is not proven the
  same owner.
- R44: render pool/layer caching preserves nine exact modeled meshes; native281.3ms
  remains. Phase output missing because absolute clock used a geometry limit.
- R45: finite nonnegative clock fixes diagnostics; native279.73ms peak with plan
  85.48ms/commit136.62ms and311ops/511fragments/3602triangles. Hitch unresolved.
- R46: incremental native commit/setter reuse, pure read-phase memo and safe clip
  rejection implemented.1670incremental/38phase/441clip checks;33focused and frozen
  full458/1148 PASS stable. Modeled exact-output work reductions recorded above;
  Native build305.49ms with same311ops/511fragments/3602triangles: optimization
  FAIL; modeled reductions did not transfer to the real HUD. Hitch unresolved.
- R47: commit-basis/setter-hit and five-line cost output; frozen full459/
  1149+34focused PASS; basis40/cost70 and exact three-pair modeled read/allocation
  work recorded above. Native286.82ms remains near R45 279.73ms, not a hitch fix;
  commit144.30ms and detailed counters are recorded above. Combat/friendly-dispel
  load-prebuild follow-up OPEN. R48 prebuilt-joins runtime is frozen with compiled
  486/opacity3482/cost72 and scoped focused proofs PASS; frozen full462/1152 PASS
  stable including preserved concurrent Trinket scope. Native216.31ms versus R47
  286.82ms in single unpaired captures;115basehits/2misses and151alpha writes.
  Reported cost improved, but216ms hitch/all-consumer affected-part acceptance
  remain OPEN under CB36; no FPS or broader native acceptance.
- R49: localized-parts runtime frozen; dependency63/plan820/fallback854/draw9620
  proofs PASS with all coordinates fresh. Lua5.1 Flush63-upvalue regression fixed
  by bookkeeping extraction (107functions/max57), native error gone but lag remains.
  Frozen full467/1157 and global Lua5.1 689files/24857prototypes max57/0fail PASS.
  First404.49ms native cost confounded by owned CPU jobs; quiet repeat207.94ms with
  91drawReuse leaves208ms hitch/CB36 OPEN.
- R50: adaptive large-bucket lookup frozen; dedicated1226/Cost74 PASS, common flat
  publication/small buckets unchanged. Unconditional index rejected; common CPU
  mixed+1.43%/56-junction−6.20%, dense−78.12% stress-only. Frozen full467/1157 PASS
  sourcechanged[]; global Lua5.1 689files/24857prototypes max57/0fail PASS. Native
  PENDING; quiet capture only after all owned CPU/docs/record/validator jobs finish.

The supplied player/target/focus reference images are retained in the validation
record. Native TL UVs and dimensions match across the frames. Negative texture
IDs(-9619/-9620) copy successfully with native SetTexture. Gold and tint sheets
have zero differing alpha pixels. Focus used the tint asset; player/target/ToT
used natural gold at the reported sample. The subsequent target repaint reports
UnitIsPlayer=false and keeps natural gold, which is the expected Forever NPC
policy. It is a different unit state from the self-target reference image; these
probes do not establish a stale player material or resolve the visual complaint.

Selected regression coverage includes14205cap-safe,1404nearby-panel,22static-work,
1067aura geometry,60strip-spacing,4063junction,402dynamic,634types,2420actual
target/ToT initialization and29560color checks PASS. Historical r21 full420/1110
and r23 full421/1111 have stable source manifests. Historical R29 full430scripts/1120syntax PASS with stable normalized source manifests;
R30 full431scripts/1121syntax and R31 full433/1123, R32 full434/1124,
R33 full435/1125 and R35 full436/1126 PASS stable. R28 full427PASS/2fixtureFAIL before intentional
side-inset fixture updates (cell pitch and added config field); both repaired
without altering the requested runtime behavior.
Added1120exact-aura-crest,930unit-contour and140sibling-paint-order checks PASS;
four archived r24/r25/r26 controls reject the old dimension/cap/layer/crest paths.
Five new controls reject the old delayed wake, old NPC fill/aura geometry/strip
spacing and isolated HIGH side plane. Earlier r23 controls reject float feedback
and short-arm overrun. Desktop counts are not native pixel/FPS acceptance.
Native pixels across all surfaces, NPC/player changes, combat transitions, fractional
scales, stance/pet/sidebar visibility, native dropdown/controller, taint and measured
FPS remain separate checks. Software captures are not native screenshots.

The user selected direct implementation and native testing. No foreground, mouse,
keyboard, clipboard or profiler control was used. Existing on-disk Forever sync was
verified read-only; this task performed no manual installation copy or publication.

[Exact checkpoints, source pins, hashes and validation](validation/border-connections-2026-11-15.json).
[Artwork provenance and Blizzard rights notice](../Texture/borders/README.md).

`/fluxborders idle` is an optional, user-invoked finite10s counter check. It
prints solve/alignment/read/full-request deltas without changing profiling or
layout preferences; it does not add a persistent monitor.

Additional styles supply normalized eight-piece art, fixed weight, measured tracks
and complete previews. Their actual source fields automatically feed the join
renderer; no consumer-specific geometry rewrite is required.

Current added coverage:504partial-arm,72party-isolation,1404nearby-panel,
14121side-inset,768finite-UV/native-quad and3204retained-unit checks PASS.
The full suite includes the actual party factories (1075checks), side-layout
controller (50034), visibility (875) and flyout ownership (168with9harmful controls).
R28/r29/r30 archived controls reject prior missing-arm/scope/contact/inset,
singular-UV, absent-hidden-prebuild and displaced-quad paths. Native screenshots
remain authoritative over modeled geometry and raster counts.

The remaining R30 rebuild was reproduced at the power producer: absent watched
units return zero maximum power. That zero was applied to separator alpha and
changed the main-power fact even though an absent slot did not establish a new
resource layout. R31 reuses the existing guarded UnitExists query once and holds
the prior alpha/fact for a publicly absent unit. A held opaque alpha goes directly
to the native sink without comparison. A genuinely present zero-capacity unit
still hides/collapses its resource as before. The integrated regression executes
actual UpdatePower and the actual border solver; the archived R30 producer fails.


R33 verifies the exact Forever pinned `SimpleRegion.SetAlpha` declaration:
`SecretArguments = AllowedWhenTainted`, with Alpha aspect. This permits passing
an opaque scalar directly to that native method; it does not permit inspecting
it or changing protected geometry. Public author RGB comes from setter arguments
because GetVertexColor can itself become restricted after an Alpha-aspect write.
Opaque opacity is never compared, formatted, used in arithmetic or tested as a
Lua boolean. Native RGB restriction still retires the affected component once
and recovers after a coalesced public source. Allocation, anchoring, parenting
and topology commits remain outside lockdown; actual in-game combat/taint
validation is pending. No bindings, secure attributes or click routes changed.

R35's regression starts with individually hidden and alpha-zero unit source
pieces, exercises own Show/Hide and recolor/opacity-zero crossings separately,
and checks both explicit logical ownership and known global unit roots. It
executes both border types, five unit families, three scales and combat states:
26,220 checks PASS, with zero geometry probes, solves or allocations across
repeated paint transitions. A real position change still rebuilds its attachment.
The archived R34 source fails the same test, so this is a measured correction to
the missed case rather than a change to the expected result. Native R35 target
transition had zero reads/solves; its remaining focus read led to R36-R39. Final
R39 transition acceptance supersedes that pending check; desktop counts do not
establish native FPS or taint.


R36 resolves a missing retained-unit GetRect from existing public point anchors
and intrinsic size, using the native relative scale conversion. It tries native
rectangles first, never shows or moves a protected object, and fails closed on
restricted coordinates, sizes or anchor values. Work is limited to8levels,
64regions and32points with per-read memo and cycle guards. The production
regression supplies delayed root/corner/edge GetRect values, then the exact
subsequent native rectangles and origins:7,594checks verify hidden preparation, no geometry
work when rectangles become available, and actual hidden Layout moves still
rebuild. The archived R35 source fails that scenario. R36 rapid target/focus each
had1read/solve. R36 and R37 full437/1127 PASS stable; the later R39 native checks
supersede their pending transition acceptance. The stricter missing-origin model rejects the
intermediate R36 source; R37 reuses the public fallback in group/fragments/branch
origins instead of assuming native GetLeft/GetBottom are available.


R38's finite same-interval trace reports two reads only, for target/focus outer
Left-piece availability, with0full requests. Thus the earlier16full-request sample
was not reproduced and cannot be assigned a producer from its stale why cache.
The registered class-icon separator was created with width18, no height and no
anchor; only the first player update supplied its bounds. The existing default
class slot and its single divider are now prepared by the shared constructor and
configured layout path, without changing their visible position or showing them.
The cache is keyed by public padding/alignment/mirror settings, retains last spec
geometry on absence and guards all protected setters during combat. A previously
unused spec-only duplicate stays unpositioned so it cannot steal a nearby visible
stroke. An actual new spec feature still changes geometry once as intended.

The regression executes the real shared preparation routine, existing divider
paint block and junction solver:576checks cover modern/legacy API shapes, both
styles, target/focus, both alignments/mirrors and three scales. First and30repeated
clear/return cycles use zero reads/solves/resources; actual setting changes still
rebuild. The archived R38 source fails the initial hidden-preparation scenario.
The final full gate is439scripts/1129syntax PASS with no source changes during the
run;33focused scripts PASS. Native R39 checks after clearing both units before
reload: focus119checks and target116checks/994privateAlpha, each0solves/reads/
alignments/full requests. This accepts the requested transition-work behavior,
not native FPS/CPU timing or combat/taint safety across clients.

All supported client families remain in scope. Pinned SimpleScriptRegion getter
contracts, including GetSize(ignoreRect), were verified for Retail, Forever,
Classic progression, Era and Anniversary. The initial Classic web cache miss was
resolved using the GitHub connector; it was never evidence of API removal. Public
geometry/read and native opacity permissions remain separate. Existing private-
value guards and old-client capability paths are retained; actual native operation
on clients other than Forever remains unperformed.

<!-- BORDER-EVENT-REFLOW-R54-20261116 -->
Current border runtime is `event-reflow-r54`: public direct-opacity reuse, bounded
commit-phase observer-pair reuse, fresh matching outer-shell guards, and
roster-only prepared focus-layout reuse. All required paints and notifications
remain. 129 current focused scripts pass; no native latency/FPS/taint acceptance
is inferred. Genuine layout changes still require fresh global discovery/solve.
[Sources, getter tax and native checks](validation/border-event-reflow-2026-11-16.json).
<!-- /BORDER-EVENT-REFLOW-R54-20261116 -->

<!-- ACTION-STRIP-BORDER-R55-20261116 -->
R55 `strip-updates-r55`: matching occupied-swap layouts skip redundant decorative
writes/player-layout fanout using fresh native geometry; nearby strip/envelope
crests align in both types. 144 focused scripts pass. Real packing/expansion and
all mapping/binding recovery remain. Actual drag prefixes had0cache hits, so no
extra cut cache was admitted. Native checks are deferred by the user.
[Requirements](ACTION_STRIP_BORDER_UPDATES.md); [scoped evidence](validation/action-strip-borders-2026-11-16.json).
<!-- /ACTION-STRIP-BORDER-R55-20261116 -->

## R56 source shadow support

The old wide miter could select an arm outside its actual texture footprint,
discarding shadow pixels covered by the other arm. Type 2 also has exactly zero
padding inside its sixteen/seventeen-pixel canvas. R56 partitions each current
owner slice's actual visible band and joins only real horizontal/vertical
intersections. Each resulting field keeps its original UV, material and color.
The accepted horizontal aura/strip crest remains authoritative; the surrounding
shadow uses the same support-aware partition. Original curved caps remain.

Known canonical alpha support is used only with a trusted current native texture
handle and exact canonical UVs. Foreign material/UVs keep full support. A committed
support snapshot makes a real shape change rebuild once; natural/neutral and RGB
changes with the same support stay static. Remote sampled owners join clipping
and fallback ownership, rather than leaving a second original border visible.

Warm idle/recolor tests add no solves, geometry reads or fields. No driver or
mask was added. Logical triangle/actual field costs change: representative T is
11/11 to16/10, X12/12 to20/14. Original profiles can still differ in alpha across a
miter; complete software-sampled footprint coverage is not native visual/FPS
acceptance. [Exact failures, sources, costs and deferral](validation/junction-shadows-2026-11-16.json).

Twenty affected scripts were replayed after a parallel portrait-only Shared
change; Shared syntax and381 prototypes/max20 captures also pass. This is a
scoped post-gate replay, not a new complete functional sweep. See R56 evidence.

## Mini portrait attachments, 17 November

Pet, target-of-target and party-pet keep their overlay bodies and independent unit
scopes. Their open decorative end meets the existing portrait track; the parent
stroke is never removed. Five-piece frame grouping preserves far rounded caps.
Detached scale and deferred public-width recovery reuse cached layout, with no
new recurring work. See [requirements](UNIT_OVERLAY_ATTACHMENTS.md) and
[source identities, regressions and native limits](validation/unit-overlays-active-casts-2026-11-16.json).
