# GitHub publication - 29 October 2026

## 14 December 2026 - Retail working snapshot

The current checkout supplies 127 updated and new FluxUI files for GitHub main,
including account inventory, Stockpile, mail storage, acquisition-cost tracking,
tests, client evidence and the packaging script. The parent is
`7a7a8d5737b3426de59940073b5bc83f1f479c90`. The installed `.git` pointer
resolves to `F:/WoW-Addon-Git/_FluxUI.git`.

The external `FluxUI-publication-2026-12-14-imj2vp2f` checkpoint holds the
changed source, verified Git history bundle and original index. The source
archive SHA-256 is `cf8326e3d594277a2243fc09d701e8395fdc09f94e2eaa998eb870da508ff802`.
Two non-empty Retail settings files were observed on disk. Private settings,
loose planning notes and generated `luac.out` stay local. The existing client
ledger records the scope of native verification.

## 11 December 2026 - Retail working snapshot

The current Retail checkout supplies 33 updated Lua files for GitHub main,
including action bars, bindings, inventory, integrations and unit frames.
The parent is `2b0adc588e27cfefbb8611437633092182729663`. The installed
`.git` pointer still resolves to `F:/WoW-Addon-Git/_FluxUI.git`.

The external `FluxUI-publication-2026-12-11-_yuv33bi` checkpoint contains
the updated source, a verified history bundle and the original index. The
changed-source archive SHA-256 is
`1ee4ace8fd23931f67d6ee1ab3b4e94f7e8c5594cae54a244e32f1bcfee103c5`.
Two non-empty Retail addon settings files were observed on disk. The loose
planning notes and generated `luac.out` remain local. Native launch and
client behavior remain pending for this snapshot.

## 9 December 2026 - Retail working snapshot

The current Retail `_FluxUI` checkout is the source for this publication to
`DoctorFlux/FluxUI` main. GitHub main and local main shared the parent
`920d0d8c4fb203673190bf532b38d744084f2534` before the snapshot. The installed
`.git` pointer resolves to `F:/WoW-Addon-Git/_FluxUI.git`. The external Git
directory and its publication hooks are used from the existing checkout.

The external `FluxUI-publication-2026-12-09-u62a3mnt` checkpoint contains a
verified history bundle, index and source archive of 3,547 files. Source archive
SHA-256 `cd43376f83f715a96db7923eb28c75a5af755966f6f80241c0ebfcb28af3b47c`.
Two non-empty Retail addon settings files were observed on disk. Private
settings, four loose planning notes and generated `luac.out` stay local.
The installed TOC resolves all 562 file references. Consult the existing client
and performance ledgers for the scope of native acceptance.

1 November passive trinket tint publication: payload
`01391dd4780e684339915b521604e955e729e008` was pushed to main and
read back from the remote ref. Unrelated local chat/durability edits stayed
unstaged. Equipped trinkets without an
on-use spell now dim, while ready on-use trinkets remain bright. The revised
10-check loaded-paint fixture and isolated 112-test/757-Lua desktop suite
pass; native acceptance remains pending.
[Evidence](TRINKET_EQUIPPED_USABILITY.md).

31 October equipped trinket tint publication: payload
`4056cef1ef2ac88eb55b635aeb4daa9633c6c0b9` was pushed to main and
`git ls-remote origin refs/heads/main` read back that exact commit. The
unrelated local chat/durability edits remained unstaged. The managed
`/use 13|14` face uses the equipped-item ownership fallback, restoring bright
color for ready equipped trinkets while leaving truly unusable spells and combat-grid
gem/stone tint intact. Focused checks and the isolated published-source
112-test/757-Lua desktop suite pass; native acceptance remains pending.
[Evidence](TRINKET_EQUIPPED_USABILITY.md).

31 October secret-channel fallback publication: payload
`e6782e4e3ffcbb6fa7521d06651bd9f6d63625ed` was pushed to main and
`git ls-remote origin refs/heads/main` read back that exact commit. Secret
or missing channel spell IDs retain the native/default cast appearance;
readable magic schools keep their themes. The isolated staged payload passed
111 desktop tests and 756 Lua syntax files with zero failures. Native
Retail/Forever visual and taint acceptance remains pending.
[Evidence](SECRET_CHANNEL_FALLBACK.md).

31 October secret-channel fallback: explicit nameplate channel-ID selection
avoids boolean-testing secret values. The baseline fails the adjacent-field
fixture; 56 nameplate checks pass. Unknown/physical/item casts retain default
appearance, and native Retail/Forever acceptance remains pending.
[Evidence](SECRET_CHANNEL_FALLBACK.md).

31 October nameplate backdrop correction: payload
`48f35b6a4732d1a369647c7299b2d9f35afc18a8` was pushed to main and
the remote ref was read back at that exact commit. The artwork is placed behind
Blizzard cast and health chrome while the fill, tip, halo and particles keep
their existing layers. Baseline fails the focused layer assertion; full
desktop validation passes 112 tests/757 Lua syntax files. Native visual,
combat and performance acceptance remains pending.
[Evidence](NAMEPLATE_BACKDROP_LAYER.md).

31 October combat grid usability publication: payload
`155fa8aafda5169a23eae1a06df42eafb696b756` was pushed to main and the
remote ref was read back at that exact commit. The working tree was clean
after publication. Mana gem and healthstone item
faces now darken on death/ghost and when the settled live item result is
unusable. The 14-check loaded-paint fixture and full 111-test/756-Lua desktop
suite pass. Native tint, input, taint, pixels and frame time remain pending.
[Evidence](COMBAT_GRID_CONJURED_USABILITY.md).

31 October cast fill/tip correction: the published nameplate integration
regressed unit-frame fill geometry and left the nameplate source opaque.
The current main candidate restores fill visibility and tints the native
moving Spark to the school. The baseline fails the focused regression;
full desktop 110-test/755-Lua validation passes. Native acceptance is
pending. [Evidence](CAST_SCHOOL_FILL_TIP_FIX.md).

31 October 2026 school-theme batch: current local main adds the shared Flux
school colors and effects to Blizzard's own nameplate cast bars on Retail,
Forever, Era and Anniversary. The 110-test/755-Lua desktop report passes;
native taint, pixels and performance remain pending. The verified source/
history and four settings checkpoint is outside AddOns. See
[the implementation record](NAMEPLATE_CASTBAR_SCHOOLS.md).

Completed: payload `421c05a4beee3570e3e43f93044b1389265fb649` was pushed atomically
to main and the retained development branch. Both GitHub refs were read back and
matched that commit; local main tracked origin/main with zero commits ahead/behind
and a clean working tree. The receipt update changes documentation only; all 735
published Lua hashes still match the passing 94-script publication report.

The user authorized uploading the complete current addon to DoctorFlux/FluxUI and
explicitly allowed main to be updated. This supersedes the earlier hold on main
for this publication. Keep the development branch and all existing commit history;
no force push, new repository, second addon, settings reset or separate release.

Remote main was checked and fetched at
`7436820453d2248c84c99fff71507553efc47c19`. The development history descends from
that commit, allowing a fast-forward publication after the final records commit.
Target both main and the existing development branch through ordinary Git push.

The previously uncommitted objective-tracker fix/test and focused records are now
included in `73ca9d25a40422943450778542dbe456ffb0d352`, source tree
`4de1edd0c0dda0da2419c20f1f569604a912837b`. Its 40 checks pass again. The complete
addon has the same 735 normalized Lua hashes as the earlier passing 94-script
actual-workspace report. A fresh [publication validation](validation/github-publication-2026-10-29.json)
records the combined corpus; generated references are reconciled before upload.
Native evidence retains its original scope and pending checks; authorization to
publish does not establish universal client, FPS, combat or leak-free acceptance.

Verified external `Publish-recovery-20261029T183933Z` covers 1,295 actual files,
uncommitted/untracked work, all Git refs and 404 on-disk settings files. ZIP entries
and history verify. Source archive SHA-256:
`aa5a5c570bd72bae11adcd0e5a2dc536935598fda0bed5968bf7ac1e2a8d11ac`.
The settings snapshot excludes unsaved client state. Existing games/sync are left
alone; no runtime code or live preferences are changed during publication.

The outgoing file tree and new history blobs were checked for credentials,
private account paths and backup archives. Private WTF/settings, captures,
recovery archives and ignored local helpers remain outside Git. Do not force-add
ignored local files to interpret "whole addon" as unrelated private data.

Verify GitHub main/development refs against the final local commit after push,
and confirm a clean working tree. The Git refs identify the exact published commit;
this file describes the prepared payload without embedding its own future hash.

## Current local files and main only

The user subsequently requested no other branch and clarified that the actual
current local files are authoritative for this upload. The development branch
pointed to the same b45eb5e commit as main and was deleted locally and on GitHub;
all published history remains reachable from main. Main is the sole branch.

Include the current teleport count/interruption fix, tests and records from the
working tree along with current generated references. Its full95-script/736-file
report matched every current Lua hash before upload, and527 focused checks pass
again. The fresh [local snapshot validation](validation/main-local-snapshot-2026-10-29.json)
records the complete publication payload. Do not replace local code with an older
Git checkout. Native teleport acceptance remains pending as recorded.

Verified external `Main-only-recovery-20261029T191346Z` preserves1,302 actual files,
all pending/untracked work, history and404 on-disk settings files. Source ZIP SHA
`cd0efe60d25291476223af5f022a230ef08ced34e199863831984a64f716b26a`.
Private archives/settings/captures and ignored local helpers remain outside Git.
Existing games and sync remain untouched. Use an ordinary push to main and verify
the remote commit and clean working tree afterward.

## 30 October 2026 - unit power visibility publication

User authorized uploading the current unit-frame changes to GitHub. The
prepublication external checkpoint `Publish-unit-power-20261030T101822`
contains the 25 changed source/test/documentation files and a verified history
bundle. Its source ZIP SHA-256 is
`a3556e58cec4ef3d6bc4d9a7cb1cee2421b6cffdd17e0ccdd4abf8db174bf6a9`.
No private settings, archive or credential-pattern match entered the payload.
The 96-script/737-Lua validation and documentation validator passed.

GitHub main was `058efb8192b537d73e7e1e7f1a7e6afe2fbde575` before upload.
An ordinary push advanced it to
`c313dc98a1e782aee1224554c347cd616f3ad7af`; GitHub ref readback matched
that SHA and the local worktree was clean. Native all-client rendering, combat
and secret-value acceptance is still pending. This receipt is documentation
only and does not change game state or settings.

## 30 October 2026 - combined local updates publication

User requested all current updates on main again. The publication includes the
local unit-frame scale controls and alignment fixes, vehicle/durability placement,
status-bar changes, vendor denomination messages, tests and their records.
The fresh [combined validation](validation/main-publication-2026-10-30.json)
passes 100 scripts and 741 Lua syntax files with zero failures. Native acceptance
retains the pending scope recorded in the feature chapters. No game/settings
interaction or runtime edits were made for publication.

Remote main matched parent `021b524893229fece34eff503a8ac1cf66388363`.
External checkpoint `Publish-all-20261030T104001Z` preserves 1,314 actual local
files and verified Git history. Source ZIP SHA-256:
`f7fb816f0651d264fbd30e9187afb2af8e17170aa39da02580d785b44c5f2176`.
Private archives/settings/captures and ignored local sync helpers stay outside Git.
Publish by ordinary push to main and verify remote identity and worktree status.

## 30 October 2026 - first-load defaults and binding publication

The user authorized uploading the current local addon files to GitHub main.
The 56-file payload includes first-load settings, one-call account keybinding
setup, raid/nameplate updates, focused tests and continuity records. The
[binding validation](validation/binding-atomic-context-2026-10-30.json) passes
105 scripts and 747 Lua syntax files; documentation validation passes. The
staged Lua hashes matched that report. Private settings, backup archives and
ignored texture assets were not staged. Native Mariosuper Era and Pandasans
Retail acceptance remains pending because their windows were unavailable to
this workspace.

Remote main matched parent `efee8006391876687898f7c90f6e0cbd8c22fb1a`.
An ordinary push advanced main to payload commit
`224fa6112b5239a75a866f31b78ad2ac75154b49`; GitHub ref readback matched.
The dated external `binding-native-failure-checkpoint-20261030` preserves
pre-edit source and Git history outside AddOns. This receipt changes only
documentation and does not alter game state or settings.

## 30 October 2026 - latest local updates publication

User requested another upload of all current local updates to main. This batch
includes first-load nonbinding settings reconciliation, Retail Sticky Targeting
and camera follow-ups, capability detection and Hearthstone editor load-order /
item-info fixes, plus their tests and documentation. The fresh combined report
`docs/validation/main-publication-latest-2026-10-30.json` passes 106 desktop
scripts and 748 Lua syntax files, with zero failures. Native checks retain
their pending status; no game input, settings changes or runtime edits were
performed for publication.

Remote main matched parent `52659bd8d22559dc0943ddd999e681d84d705d8e`.
External checkpoint `Publish-all-20261030T180617Z` preserves 1,350 actual
local files and verified Git history; source ZIP SHA-256
`0c5cb6547bf035eb33ec362603ca544f53079e71f6d31e0e5185d24ef80422d7`.
Private settings/captures/archives and ignored local helpers remain outside Git.
Use an ordinary push on main and verify remote identity and clean status.

## 30 October 2026 - cursor loot publication

User requested uploading all current local updates to main again. Include the
cursor loot and fast-pickup module, Tools / Loot options, money alert coin art,
profile callback correction, tests and evidence. Native post-fix acceptance
remains pending as documented in `docs/LOOT_CURSOR.md`. Publication makes no
runtime edits and does not interact with the game or saved settings.

External checkpoint `Publish-loot-20261030T190738Z` preserves 1,363 actual
local files and verified Git history, including untracked work. Source archive
SHA-256: `ef98ebb61f9e132697f5b69b699b544b82059444c436c4d56c8123cfd8af24d3`.
GitHub main matched parent `b68f2545fa53e83a7eb8482b73e2c0569ecdcc38`.
The combined publication evidence is `docs/validation/loot-publication-2026-10-30.json`.
Private settings, archives, captures and ignored local helpers stay outside Git.
Use an ordinary main push, verify remote identity and preserve history.

Fresh combined desktop validation: **107 scripts /751 Lua syntax files, zero failures**.

## 30 October 2026 - stance, loot and Micro Menu publication

User requested uploading all current local updates to main. The complete payload
includes attached stance scaling, loot source filtering / cursor pinning / delayed
source routing, the Micro Menu nil-center fix, tests and their records. All 753
current normalized Lua hashes exactly match the passing 109-test combined report
`docs/validation/micromenu-nil-center-full-2026-10-30.json`; no Lua file is missing
from that report. Reused this verified combined evidence without rerunning an
unchanged suite. Documentation references and verification index are refreshed.
Native pending checks retain their stated scope; no game/settings interaction
or runtime edits were made for publication.

External checkpoint `Publish-updates-20261030T202520Z` preserves 1,376 actual
local files and verified complete Git history. Source ZIP SHA-256:
`f6351660aa5a58daffb70c8aa9c3d2a70d5774f1eb112d8ae36d4f8070c1025b`.
GitHub main matched parent `57a252e0e2b467cf7788c3f52aa5d1dd8d83779e`.
Private settings/captures/archives and ignored local helpers remain outside Git.
Publish by ordinary push to main, then verify remote identity and clean status.

## 1 November 2026 - GitHub feature overview and current local publication

1 November 2026 GitHub publication: added a root README with a compact feature
overview covering the current inventory, links to all detailed feature controls,
client-specific availability, companion integrations, installation and command
entry points. The complete local payload includes the pending chat durability
loading-screen correction. Fresh combined desktop validation passes 113 scripts
and 758 Lua syntax files; native pending checks retain their recorded scope.

The README describes shipped feature families, not every historical specification
as implemented. Existing detailed feature/options/commands/integration references
remain authoritative for controls and client gates; no new competing inventory
or universal client-certification claim was added. No runtime edits, live game
interaction, settings/profiler changes or excluded callback work in this task.

External checkpoint `Publish-readme-20261101T130027Z` preserves 1,396 actual
files and verified Git history, including all pending/untracked work. Source
archive SHA-256: `5981eedb563317b7e56ea089022528741a966a4ec72ac3672a5c3aef6a6b873f`.
Remote main matched parent `0e73e74a6e782a30fd04289bc84bbf551c440fd8`.
The [fresh publication report](validation/github-readme-publication-2026-11-01.json)
covers the complete local Lua source. Publish all current addon/test/docs and the
new README by ordinary push to main, then read back the remote identity. Private
settings, recoveries, captures and ignored sync helpers stay outside Git.

## 4 November 2026 - publish current local mail work

User requested all current local updates on GitHub main. Include the built-in
mail modules, TOC/settings wiring, tests, README feature summary and existing
implementation/validation records. All 777 current normalized Lua hashes and
the complete Lua file set match the passing 122-script report
`docs/validation/mail-integration-2026-11-04.json`; no runtime edit or repeat
full suite was needed for publication. Mail attachment forwarding, repeat send,
advanced completion and native acceptance retain their documented pending scope.

External checkpoint `Publish-all-20261104T175541Z` preserves 1,421 actual
local files and verified complete Git history, including untracked work.
Source ZIP SHA-256: `fe1f8879d41952e1cc9debc30c000fef49fdcaa6f1dddb09295ca7994e1b76ef`.
GitHub main matched parent `1b319d19aa00fffa7e798a66d045e55902af6706`.
Private recoveries/settings/captures and ignored local helpers remain outside
Git. Use an ordinary push to main; verify remote identity and clean status.
No game, settings, sync-job or profiler interaction during publication.

## 5 November 2026 - Syndicator consumable update fix

User authorized publishing the fix on main. The payload retains all bag
identity changes and dirty bags across batched Syndicator callbacks. Baseline
`223e95024727ad2935a52bba3f0ddc6a4cfef7eb` fails 200 of400 source-driven
checks; candidate passes400, including 200-callback bursts, with three rejected
mutations and five alternating matched pairs. Full validation:123 scripts/778
Lua syntax files, zero failures. Native checks retain their pending scope.

Recovery `Syndicator-grid-20261105T062052Z` covers actual source/history and
133 on-disk settings files outside AddOns. Exact hashes and raw evidence are
in [the fix record](SYNDICATOR_CONSUMABLE_UPDATES.md). GitHub main matched the
local baseline before publication. Keep normal main history, no force push or
other branch; read back the remote commit and verify clean status after push.
Private recoveries/settings/captures remain outside Git; no client interaction.

## 5 November 2026 - live-zero consumable reset

5 November live-zero follow-up: exhausted food/water/potion/bandage buttons
now reset from reliable live bags before Syndicator's delayed cache callback.
The painter retains the verified count; loading holds and combat deferral
remain. Button-level375 checks pass (baseline200 failures), three mutations
rejected; full124 scripts/779 Lua syntax pass. Native acceptance pending.

The prior notification regression did not cover provider-cache delay. Keep
external inventory ownership but verify these stack counts through the existing
live-count adapter; reuse the shared watcher and existing reset/combat paths.
The previous upload authorization remains applicable to this follow-up.
[Exact source, recovery and limitations](SYNDICATOR_CONSUMABLE_UPDATES.md).
No settings reset, native interaction or excluded callback change.
