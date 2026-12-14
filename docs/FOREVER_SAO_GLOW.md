# Forever SpellActivationOverlay button glow — 6 November 2026

## 11 December 2026 secure proc animation

After the first patch, the live client reported `GetForbiddenObjectTable`
during `AddAuraSlot` at 19:16:26. The first script-free loop assigned its
texture through an addon-written Lua child key. Blizzard validates the group
and resolves each region target inside the AuraContainer environment. Bind
the alpha and flipbook animations directly to their texture with `SetTarget`
before handing the group to Blizzard. The native start/stop path and proc
art are preserved. [AuraContainer target validation](https://raw.githubusercontent.com/Gethe/wow-ui-source/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_AuraContainer/Blizzard_AuraContainerUtil.lua#L336)

Updated source SHA-256 `1b9762aa0a7563f33a33a04e947b3c67995468b6864e6ee0daee6435f463e76e`
matches the installed Forever file. The immediately prior file was copied to
`forever-sao-target-source-20261211T181718Z` and the underlying history bundle
was verified again. The restricted target model rejects that first script-free
build and passes the direct-target build on Lua 5.1.5 and 5.4.6.

With SpellActivationOverlay 3.1.5 on Forever 1.60.1.71346, the client log
recorded pairs of blocked `OnHide` assignments from `ActionButtonSpellAlerts.xml`.
FluxUI had inherited that template under Blizzard's aura-controlled button or
stack bar. The Forever XML binds both script entries to `OnHide`. That placement
inherits secret aspects and the registrations can be rejected.
[Forever alert XML](https://raw.githubusercontent.com/Gethe/wow-ui-source/forever/Interface/AddOns/Blizzard_ActionBar/Shared/ActionButtonSpellAlerts.xml)

The restricted display now uses a script-free FluxUI child with the same
Blizzard atlas, 6×5 flipbook, one-second loop and 1.4× size. Blizzard still
starts and stops it through `AddAuraShownAnimation`. Existing aura rules,
stack gates, face routing, ordinary procs and SAO preferences keep their owners.
[Forever aura button source](https://raw.githubusercontent.com/Gethe/wow-ui-source/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_AuraContainer/Blizzard_CustomAuraButton.lua)

Baseline `Glow.lua` SHA-256 `8e3cf3b5c622a219455039d9f3e1e8415d07568eea23c7ab50fa7efeb832bab2`.
The first script-free candidate was `ed3cbec62d53831c898df79f4a82f6116719db6c01e8915074cb7e6ddcfeed84`.
The verified external checkpoint
`forever-sao-source-history-20261211T181122Z` holds both original copies and
the Git history from main `7a7a8d5737b3426de59940073b5bc83f1f479c90`.
Five FluxUI and one SAO saved-variable files were available for verification.
[Client validation](CLIENT_VALIDATION.md#11-december-2026---forever-sao-secure-proc-animation)

## Combat-safe SAO glow visibility

The user reported that `Glow.lua:1686` called `IsVisible` on a forbidden
object and the button glow stopped. Forever 1.60.1.71037 marks the native
aura button and its display children inaccessible to tainted code while
auras are secret. The previous rendered-display sampler hit that boundary
before it could apply the returned visibility.

FluxUI now creates its own supported native aura slots for protected SAO
effects. SAO's plain registration supplies the unit, aura IDs, filter,
stack threshold, and enabled state. The installed 3.0.0 definitions
supply the same rules if the addon's private registration is unavailable.
The client drives the secure animations, and FluxUI applies the public
SAO center-frame visibility and opacity. Ordinary SAO overlays still use
their rendered visibility and opacity. The scoped target refresh handles
switching targets without a fresh aura event.

Enabled stack variants with identical aura candidates share the lowest
applicable threshold. Freeze and Fingers of Frost use separate native
slots because they watch different units. Five paired desktop replays
reproduced the reported error on the checkpoint and passed on the candidate.
The eight focused suites passed 979 checks on each Lua runtime. The
candidate source matches the installed Forever copy. Native combat
verification, including how the two animations look together, remains pending.
[Source and replay evidence](validation/forever-sao-secure-visibility-2026-11-22.json).

## Buttons follow the rendered SAO alert

Historical candidate. Live Forever rejected access to the protected
application bar. See the combat-safe visibility entry above.

The user reported that a button stayed lit after the center alert was gone.
The earlier implementation had its own aura assignment and could also
accept an independent button event. Forever now uses the actual SAO display
for each mapped effect. For secure alerts it reads the rendered application
bar, which follows SAO's target, stack, and display choices. For ordinary
alerts it follows the active frame from SAO's render pool and its visible
opacity. When SAO fades the center frame to zero, the button glow clears.

The FluxUI button owns one animation. The client combines the visibility of
matching displays through its secret-safe alpha function. Freeze and Fingers
of Frost can both feed Ice Lance, and the displayed Heating Up and Maelstrom
variants follow the same rule at every shown stack. Mongoose Bite, Riposte,
Overpower, Revenge, and Victory Rush also have matching center alerts.
Button-only effects use their existing button signals.

One shared display observer samples the mapped faces and stops when none
are assigned. The glow frame stays under its FluxUI button for positioning,
scale, and parent visibility. The installed target is Forever 1.60.1.71037
and SAO 3.0.0. Native combat, appearance, and timing checks are pending.
[Source and replay evidence](validation/forever-sao-displayed-procs-2026-11-22.json).

## Ice Lance follows SAO's current-target Freeze overlay

The earlier Freeze watcher listened for aura changes on `target`. Selecting
another unit can change that token without delivering an aura change, so the
watcher could keep the previous target's assignment. SAO already requests a
secure full aura refresh when the selected target changes. FluxUI now does
the same for its Ice Lance Freeze slots. The refresh clears the old target's
aura candidates and evaluates the current target, including an empty target.

FluxUI takes the accepted harmful aura IDs from SAO's registered Freeze
overlay and follows its enabled state. If SAO uses its ordinary renderer,
FluxUI takes the alias IDs from that registered Freeze effect. SAO's **Spell
Alerts**, **Freeze**, and **Glowing Buttons** settings govern the Freeze
glow. Fingers of Frost uses its independent player-aura trigger and its own
button preference. The installed Freeze alert was enabled when checked.

[Source and replay evidence](validation/forever-sao-freeze-target-2026-11-22.json),
[native acceptance](CLIENT_VALIDATION.md#forever-ice-lance-current-freeze-target).

## SpellActivationOverlay 3.0.0 coverage on Forever

The 22 November request covers procs across all of FluxUI's action faces.
SpellActivationOverlay (SAO) 3.0.0 uses Blizzard's secure aura containers
for its Forever screen effects. Its regular button callbacks cover action
counters and direct glows. Its aura callbacks skip restricted combat aura
data, which left eligible FluxUI buttons dark when only the screen effect
was registered.

The FluxUI bridge prepares the possible aura slots for each action face
outside combat. Blizzard starts and stops each alert for the assigned aura.
The secure application bar displays the alert at three Heating Up stacks
or five Maelstrom Weapon stacks. FluxUI uses the current spell ID to select
which prepared alerts are visible when a face changes. Column rows share
the union of their reachable auras. Reverse badges use the auras reachable
from their own slot.

| Class | Aura-driven FluxUI button coverage | Existing SAO button route |
| --- | --- | --- |
| Druid | Eclipse → Starfire | |
| Hunter | Rapid Killing → damaging Shots | Counterattack, Mongoose Bite |
| Mage | Missile Barrage → Arcane Missiles. Fingers of Frost or a frozen target → Ice Lance. Heating Up at three stacks → Pyroblast. | Ice Barrier |
| Paladin | Infusion of Light → Holy Light | Exorcism, Hammer of Wrath, Holy Shock |
| Priest | Holy Purpose from Searing Light → Holy Nova | |
| Rogue | Remorseless Attacks → Sinister Strike, Backstab, Ambush, Mutilate, Ghostly Strike | Riposte |
| Shaman | Elemental Focus → eligible elemental damage spells. Maelstrom Weapon at five stacks → Lightning Bolt. | Stormstrike |
| Warlock | Nightfall → Shadow Bolt. Decimation → Soul Fire. | |
| Warrior | | Execute, Overpower, Revenge, Victory Rush |

The audit includes the seven class-specific Revelation alerts, Druid Omen
of Clarity and Nature's Grace, Mage Clearcasting, Paladin Unsealed Wrath,
Priest Martyrdom, Shaman's Stormstrike target alert and Warlock Eye of
Kilrogg. SAO defines these as screen alerts for broad spell categories,
timed buffs, passive effects or target states. They have no defined SAO
button rule. The current Blizzard notes also remove Cutthroat from Forever.

The bridge follows SAO's global **Glowing Buttons** preference and explicit
applicable spell entries. The 408505 Lightning Bolt entry in SAO's default
database belongs to its Season of Discovery button declaration. On Forever
its new five-stack rule uses the global preference. The verified client is
1.60.1.71037, interface 16001. Blizzard's secure aura exports support the
include filters, animation binding and minimum-stack visibility used here.
The glow is a passive layer on the existing mouse and controller controls.

Five paired desktop replays gave Ice Lance zero prepared aura slots on the
checkpoint and two on the candidate in every pair. The eight targeted
scripts passed 969 checks on each of Lua 5.1 and 5.4. The workspace suite
compiled 1,275 files and passed 562 scripts. Its 17 failures reproduced on
the baseline. The five runtime sources match all five installations. The
native combat test still needs to check overlap brightness when two valid
triggers drive the same face. Each trigger clears its own art independently.

[SAO 3.0.0 source](https://github.com/ennvina/spellactivationoverlay/commit/ea2748a760a71251b07c8a445559fa5da92ef6ad),
[Forever UI source](https://github.com/Gethe/wow-ui-source/commit/734f065329cff4992835b01a84f210a297db91b6),
[Blizzard class notes](https://us.forums.blizzard.com/en/wow/t/2360696/9),
[source and replay evidence](validation/forever-sao-proc-2026-11-22.json),
[client acceptance](CLIENT_VALIDATION.md#forever-spellactivationoverlay-proc-buttons).

## Badge handoff and combat row icon follow-up (current)

The user retested the prior candidate: the Retail proc art follows main↔mini
modifier paging in combat, but bar→badge lost the glow. A badge attached to a
bar action also lost its icon and other paint when that action moved between
main and mini rows in combat. After this follow-up was installed, the user
confirmed that the modern glow follows bar↔badge in both directions and clears
when Missile Barrage ends. The badge icon, count and cooldown also follow the
action's main↔mini combat swap.

Two separate paths caused these failures. A reverse badge may inherit the
bar's Arcane Missiles spell without naming it in its saved badge spell or
macro, so the previous candidate did not prepare its secure aura slot.
The corner SlotFrame also clipped the Retail alert beyond the icon edge.
For the missing icon, dormant-row badges were created out of combat but not
given an action face; `SetAction` is unavailable when they first become
visible in combat, and the icon paint erased their temporary texture.

The candidate now prepares every reusable badge position for a proc-capable
bar slot before combat, keeps the Retail alert border unclipped on those
badges, and uses the badge's published current identity when it changes face.
The badge's own show/hide path reveals or masks its prepared secure art in
either swap direction. For any spell or item badge that first appears on a
dormant row in combat, the paint face fields are filled directly without
changing secure click attributes; icon, count and cooldown can then repaint.

External source/history checkpoint:
`FluxUI-forever-badge-handoff-20261106` at main
`75cf2bcba83adfea0501934f4eeb2a980c46fdf8`; the on-disk SAO glow setting
was present. Candidate SHA-256 identities: `Bars/Effects.lua`
`7157f719602a74eb3912077c0b63ed6e4e1eb8f8892dc857e214983968bf286e`,
`Bars/BadgeHost.lua`
`f6472f1113f315c2ed45c8965cfb3a58884c0aa5a080f0ca90afdb9dbeb3ee6c`,
and `ExtraButtonSystem/Engine/Badge.lua`
`713c2d1b6e27664d0a56a0a76bdde6e6d07bce4fbbcff461a3e9d207d236a58c`.
The old BadgeHost fails the loaded combat row-swap fixture at the
missing mini badge icon and lacks the new reverse badge preparation call.
Candidate tests pass 11 face paging, 25 badge preparation, 7 combat row swap,
and 77 glow checks. Full desktop validation passes 190 scripts and 852 Lua
syntax files with zero failures:
[manifest](validation/forever-sao-badge-row-swap-2026-11-06.json).
Those native checks accept the observed Forever behavior for this proc and
badge configuration. Other SAO spells, combat taint, pixel comparison, matched
frame time and other clients remain unverified.

## Main/mini and badge handoff follow-up (newest)

The user confirmed that the preceding secure AuraContainer candidate now
shows the Retail proc art during Missile Barrage combat. The same native check
found that moving Arcane Missiles between main and mini rows with a modifier,
or between a badge and its action bar, does not follow the displayed face
properly. Proc-end clearing, taint, pixels and frame time were not separately
confirmed. This is a partial native acceptance for combat start only.

Cause: the first secure slot was created only on a widget whose *current*
out-of-combat spell was Arcane Missiles. A combat modifier can move that spell
to a mini or badge with no prepared slot. The old widget's slot remains bound
to the aura even after it displays another action. The ordinary `Glow.Want`
transfer path cannot repair this because the combat aura is secret.

The follow-up prewarms main and both mini widgets of any column with a
potential Arcane Missiles action slot or conditional macro, and all reusable
badges of a configured slot that may show the spell. It keeps each secure aura
slot subscribed to the player while SAO glow is enabled. Existing column and
Extra Button paint passes reveal the art with container alpha only on the
widget currently displaying Arcane Missiles; the previous face is masked in
the same pass. Badge alpha additionally hides a parked badge. Slot/drive
program changes invalidate the out-of-combat candidate scan; a normal combat
swap creates no frame, changes no unit, and calls no protected `Show`.

External checkpoint: `FluxUI-forever-secure-proc-paging-20261106`, main HEAD
`75cf2bcba83adfea0501934f4eeb2a980c46fdf8`. The focused paging model
rejects the saved baseline at its first three-row preparation assertion and
passes 9 candidate checks. The glow model passes 77 checks. The full desktop
runner passes 187 scripts and 849 Lua syntax files with zero failures;
[manifest](validation/forever-sao-face-paging-2026-11-06.json). This follow-up
still needs native modifier and badge handoff checks, proc-end clearing,
combat taint, pixel comparison and matched frame-time measurement.

## Secure AuraContainer button animation candidate (latest)

The user retested the preceding screen, event, and SAO slot hooks: the button
still glows only after combat. The in-combat readouts never reached
`modernShow`, and the latest reported `want5143=0`. The installed SAO Forever
Missile Barrage effect (400589) defines screen art but no button entry; its
SoD/Wrath counterparts associate Arcane Missiles (5143). Retail and Forever
Blizzard action buttons use `ActionButtonSpellAlertTemplate`, with the
`UI-HUD-ActionBar-Proc-Loop-Flipbook` atlas. Forever's secret aura button uses
`CustomAuraButtonPrivateMixin:ApplyVisibility`, which sets shown state from a
secret value and starts/stops registered `auraShownAnimations` securely.

Flux now prepares a `CustomAuraContainerTemplate` slot on each resolved Arcane
Missiles bar, Extra Button, or badge widget outside combat. Its static helpful
filter is aura 400589; the slot's child is the Retail alert template, and its
`ProcLoop` is registered through `AddAuraShownAnimation`. The secure aura
assignment starts and stops that loop in combat without Flux reading the aura
or calling `Show` on a protected child. The former readable 400589 fallback is
suppressed once a secure slot is ready, preventing duplicate post-combat art.
Changing a widget to another spell outside combat disables its slot; changing
back reenables it. Existing generic native/SAO glow paths remain for other
procs. The SAO glow-enabled preference gates this bridge. No SAO or saved
settings files were changed.

Checkpoint: external `FluxUI-forever-secure-proc-20261106`, source HEAD
`75cf2bcba83adfea0501934f4eeb2a980c46fdf8`, pre-edit Glow.lua SHA-256
`443a49339391f907cbd2368380a94a49ab493be369547e4af8ebded38534d17e`.
Installed SAO AuraContainer source SHA-256
`58565be48ee5ee36202315405fa9818bda9c5a1d0623e7b4f6491779ef1912ce`;
Forever Blizzard CustomAuraButton source SHA-256
`e583c0306774cb209a7a4d1b4c29a96f39dab0761da965af173b843ef61704c5`.
Installed SAO saved glow setting was read as enabled. The focused glow test
passes 69 checks and the full desktop runner passes 186 scripts / 848 Lua
syntax files, 0 failures; [manifest](validation/forever-secure-proc-glow-2026-11-06.json).
This is a source-backed candidate. Native Forever combat rendering, proc-end
clearing, action paging, taint, pixel appearance, and frame time remain pending.
The new diagnostic suffix is `secure=ready/failed`.

## Retail-style combat callback candidate

The user tested the prepared Classic LBG candidate after `/reload` and again
reported that Arcane Missiles glowed only after combat. The user then requested
that button glow start with SAO's screen overlay and use the modern Retail proc
art. This is a new, unconfirmed candidate; the earlier live failures remain
recorded below.

Forever now pre-acquires and anchors the existing LibCustomGlow `ProcGlow`
flipbook outside combat when both Retail proc atlases exist. SAO and native glow
show/hide notifications carry a reason through the shared glow service. On
Forever combat callbacks, Bars.Effects settles the 19 columns synchronously,
and standalone Extra Buttons run their existing glow-only paint immediately.
SAO's 400589 screen show and hide trigger the same callback, while generic
`AddGlow`/`AddGlowNumber`/`RemoveGlow` and native button events cover the other
SAO-supported procs. Other clients retain their deferred refresh cadence.
The modern frame stays shown at zero alpha on its secure button between procs;
combat activation changes alpha and starts the existing Retail animation
script, avoiding a protected child `Show()` call. Each destination uses its own
frame when paging. If the client lacks the Retail atlases or the
library fails to prepare, the existing Classic LBG path remains as fallback.
The installed SAO files, settings, secure attributes and saved data are untouched.

The first native diagnostic returned `SAO screen=0/0 notify=128
modern=158/0/0 failed=0 classic=0` while the large overlay was visible in
combat. This proves the Retail frames were prepared but the screen hook never
delivered an activation to Flux; it does not prove the art can render. Flux now
reads the installed SAO frame's `overlaysInUse[400589]` directly when the
player aura changes, then checks again one frame later so SAO's event ordering
cannot leave the button dark. A failed unit-event registration falls back to
the shared event bus. The same global frame and `animOut` state clear the
button as the screen overlay fades. This replaces dependence on a hook for
Missile Barrage; generic SAO button procs still use their existing hooks.

The user retested the global-frame/alpha candidate and still saw the button
only after combat. Its in-combat counters were `screen=0/0 notify=330
modern=158/0/0 failed=0 classic=0 aura=7/1 frame=334`. Player aura events
and the global frame lookup are running, but no modern frame received a show
request. The single aura transition may have been the initial inactive state.
The next diagnostic is SAO's actual live `overlaysInUse` keys, Flux's
`Want(5143)`, and the bar paint counters during the visible proc.

The user ran that check: `want5143=0`, and no keys printed from SAO's
`overlaysInUse` table during the visible alert. This rules out that SAO frame
as the source of this particular on-screen effect. Forever's pinned
`SPELL_ACTIVATION_OVERLAY_SHOW`/`HIDE` events carry a spell ID, and the
installed SAO addon itself registers them. Flux now observes those native
screen events and maps 400589, base Arcane Missiles 5143, or its named ranks
to the missing button association. A nil hide clears the mapped state. The
empty SAO frame list no longer overrides an active event marker. This
native-event candidate still needs a fresh combat test; the event ID and
whether the Retail frame reveals remain unverified in the running client.

The native-event retest also failed: `screen=0/1`, `native=0/15/0`,
`aura=1/0`, `modern=158/0/0`, `want5143=0`, `bars=0/342/0/0`.
Installed SAO uses Blizzard AuraContainer slots for secret Forever auras:
`components/display.lua` sends those overlays to its AuraContainer item,
which bypasses the legacy screen show function and native show event. The
first candidate hooked the mapped buttons through SAO's private namespace,
but the next live test reported `container=0/0/0`, `want5143=0`, and
`modern=158/0/0`. Flux now reads Blizzard's global
`SpellActivationOverlayAuraContainer.auraSlotManager.auraSlots`, selects
slots whose static `includeSpellIDs` filter contains 400589, and hooks their
AuraButton show/hide edges OOC. This works without capturing SAO's private
namespace. The final hidden half clears the proc. The global registry path
passes 12 focused checks and still needs native acceptance.

Exact inspected source SHA-256: installed SAO `components/auracontainer.lua`
`58565be48ee5ee36202315405fa9818bda9c5a1d0623e7b4f6491779ef1912ce`;
installed `components/display.lua`
`b8459bdbcbe67d30908b67aa8973c2686007efa605d172e9a1caa776e1684056`;
installed `components/events.lua`
`e4755640829e2b048e1ffc3b8e030186063a8acc1e80aac3accdf9c056a2478f`;
inspected Forever Blizzard `Blizzard_CustomAuraButton.lua`
`e583c0306774cb209a7a4d1b4c29a96f39dab0761da965af173b843ef61704c5`;
`Blizzard_CustomAuraContainer.lua`
`4a47de0e56ba97acbea4e6a65916e9974b98303b4e7ffe6c305a98d62bba0f1`;
`Blizzard_AuraContainerSlots.lua`
`d883dfe3d2fcf71989c7fd8ad1dc085cbf1c7750ef89f75959692a9fc84a1ce8`;
`Blizzard_ManagedAuraContainer.lua`
`a31f6e6c79a2166fabdcdb945bb44abf0cf8854dcc39221a9271e7c9eb907363`.

Focused desktop checks: modern preparation/show/hide 60; low-level screen
signal, native screen event and global-frame fallback 20; secure AuraContainer
slot lifecycle 12; standalone Extra Button immediate
refresh 10; bar immediate refresh
7; Bars smoke 17,454 plus contract checks. The current full desktop suite passes
166 scripts and 823 Lua syntax files. These model callbacks and frame
ownership, not native pixels or taint. The full desktop manifest is
[modern combat validation](validation/forever-sao-modern-combat-2026-11-06.json).
Native combat appearance, proc clearing, atlas availability, startup memory,
frame time, and Era/Anniversary regression remain pending. An optional
`/run print(FluxEffectGlow.Diagnostics())` readout reports cumulative SAO
screen show/hide, modern frame preparation/show/hide and bar paint counters
without changing settings or taking control of the client.

**FOREVER-SAO-GLOW-01:** When the installed SpellActivationOverlay activates a
spell, its glow must appear on matching Flux action bar, Extra Button and badge
faces. It must clear on deactivation or a changed face, transfer with paging,
and keep the existing animation cadence. Era and Anniversary behavior stays on
their existing renderer.

The installed Forever companion is SpellActivationOverlay 2.8.9 (TOC interface
16001). Its `components/glow.lua` keeps `GlowingSpells` private, calls
`AddGlowNumber`/`RemoveGlow`, and paints its buttons with LibButtonGlow. The
saved `SpellActivationOverlayDB.glow.enabled` is `true` (read only). Flux already
captures the private namespace and distributes membership through `Glow.Want`.
Its paint path tried a native alert template first and could accept a shown
frame without a visible SAO glow. That render result did not match Forever's
installed companion. The correction uses the companion's LibButtonGlow renderer
for Flux faces on Forever, with the existing template/LCG fallback if the library
is unavailable. It moves the LBG owner flag with a transferred overlay and lets
LBG release its own pooled frame on hide. `skipBirth` finishes its intro when a
spell was already active. No SAO globals, protected attributes, settings or
companion files are changed; the established events and refresh cadence remain.

Source identities (SHA-256): installed `SpellActivationOverlay.toc`
`c564aab5f5cfcbc1d37768ef06a392f59bc7666296e9d73e7abfd12bbf54a366`;
installed `components/glow.lua`
`f2fd1e234fdaefe996ba846716fb8fd4a2fcd7ed7fc29680ee5a303227709671`;
installed `libs/LibButtonGlow-1.0/LibButtonGlow-1.0.lua`
`7c34efbb281b95e83d043b16cf17752d315a053d4eda5c777c51e1079d0986e9`.
Main baseline is `a07c449b1783a7bc876943e5909c3573cfec267a`; the dated
external `FluxUI-forever-sao-20261106` checkpoint holds the pre-edit Glow.lua
(SHA-256 `6062c9b9310b2980eb2c0a98e6daef6fe8d2d2a4e2a49cc98c16ea4a01dbdb2c`)
and a verified all-ref history bundle
(SHA-256 `f8ce33384b6f1e982a2a6aa2d303ad7224a5dae8e1a5c4fe9687996b662d5e9d`).
The previously recorded [Forever UI source checkpoint](https://github.com/Gethe/wow-ui-source/commit/eac30af597e5aaa43a60f6675ef5fdcea100375f)
is retained; the installed SAO files above are the integration contract here.

`lua tests/forever_sao_glow.lua` passes 25 checks for private SAO membership,
bar/Extra/badge LBG paint, fade reversal, skipBirth and transfer/hide ownership.
The same fixture fails on the saved pre-edit source at the bar-render assertion.
`lua Bars/_tmp_barsmoke.lua` passes 17,454 refresh checks and its existing
contract/owner checks. Earlier SAO-stage validation: 819 Lua syntax files pass;
160/162 scripts pass. The two failures are `Core/_tmp_coresmoke.lua` meter
centering/gamepad anchor assertions and `tests/native_meter_skin.lua` title/menu
assertions in unrelated in-progress meter work. Neither script loads Glow.lua.
The subsequent combined [meter/native-boundary run](validation/meter-timer-native-boundary-2026-11-06.json)
passes all 162 scripts /819 syntax files with unchanged source hashes.

## Follow-up after the live report

The user reported that the renderer correction still produced no Forever button
glow, using Missile Barrage as the example and requiring the bridge to work for
all spells and procs supported by SAO. Inspection of the installed 2.8.9
`classes/mage.lua` (SHA-256
`07fa4e56891363a619eb8e1827a947d99c7caa9b86c2a97cef2c6eea48ff7afa`)
shows why this example escapes the generic SAO button path: its Forever
`missile_barrage` effect has an overlay for aura 400589 but no `button` entry;
its SoD and Wrath definitions explicitly glow Arcane Missiles. The generic
`AddGlowNumber` hook therefore never receives a Forever Arcane Missiles ID from
that effect. Flux now checks that player aura for Arcane Missiles, including
ranked IDs by spell name, and refreshes on player `UNIT_AURA` only when its
active state changes. SAO's explicit button glows and the client native glow
events/API remain the general route for other supported spells and procs.
Opaque native API results and event spell IDs are guarded before Lua condition
or table use, so they cannot abort a shared glow refresh. The existing icon
identity check and LibButtonGlow paint path continue to own bars, Extra Buttons
and badges.

The pre-edit source and private saved settings are held in the dated external
`FluxUI-forever-sao-followup-20261106` checkpoint, outside AddOns, with verified
main history bundle. Baseline main was `b6cb2c7bdff70e88b3bdca4bc2de7d753352eac9`;
pre-edit Glow.lua SHA-256 is
`02f770f7758b3879838ccd284b2c720daa460c34aec8fa3b4b28406afcb48a99`,
and the bundle SHA-256 is
`924f15fc5a8b50d044a65c301b1b7982d3bbca361781aeecb71aa1920f8c7fcd`.
The saved SAO glow switch was enabled; no saved settings were
changed. The revised focused fixture passes 41 checks, including the missing
Missile Barrage trigger, ranked spell, clearing, secret native value, native
show/hide and generic SAO `AddGlowNumber`. The saved pre-edit source fails the
Missile Barrage assertion. The [follow-up desktop manifest](validation/forever-sao-glow-followup-2026-11-06.json)
passes 162 scripts and 819 Lua syntax files. Real Forever proc rendering and
taint, plus Era/Anniversary regression, are still pending in-client checks.

These desktop fixtures establish code paths, not actual
pixel output or client security. Native checks remain pending: reload Forever
with SAO enabled, trigger a real proc on each face type, compare SAO art on a
stock button, test paging and macro/icon changes, then verify clearing, taint
and frame time. Test Era and Anniversary separately for regression. Leave WoW
in the background and keep the saved profiler and diagnostic roots intact.

## Combat button-glow correction

The user clarified that the missing effect is the glow **around action bar
buttons in combat**, while SAO's large Missile Barrage screen overlay does
appear. That proves SAO received the proc. The first live retest found the
button still dark in combat, then glowing after combat if the proc remained.
SAO caches the overlay functions on its private table during load and calls
`self.ShowAllOverlays`/`self.HideOverlays`; the first hook on their global
names missed those calls. Flux now hooks the table methods after their
original calls, using the resolved 400589 screen activation as the
combat-readable signal for Arcane Missiles. The direct aura query remains an
initial-state fallback. The hooks filter to source-backed missing button
associations and refresh the shared bar, Extra Button and badge owners only on
state changes. SAO's existing `AddGlowNumber` and native glow paths remain the
general path for its other supported button procs.

The user reloaded and retested the private-table candidate: the button still
glowed only after combat and remained lit after the proc ended. Flux now also
hooks `SpellActivationOverlay_ShowOverlay`, which the cached SAO method looks
up globally for each screen overlay, and
`SpellActivationOverlayTexture_TerminateOverlay`, which SAO's fade-out callback
calls. This lower-level pair does not depend on capturing SAO's private table.
When that table is available, `Glow.Want` checks SAO's live `overlaysInUse`
list and animation-out state, so a stale show marker cannot hold the button
glow after the screen overlay fades. The direct aura query remains an
initial-state fallback when no SAO overlay signal was seen. The
[five-check low-level fixture](../tests/forever_sao_combat_signal.lua) models a
restricted combat aura with no private SAO namespace: show lights the button,
and termination clears it. The saved pre-edit source fails its show assertion.

The user retested the low-level signal candidate: the action button still
began glowing only after combat ended. The remaining combat boundary was the
renderer. Flux's secure button host code already requires child frames and
anchors to exist before combat (`Bars/Hosts.lua` charge edge). LBG's first
`ShowOverlayGlow` creates, parents and anchors its animation frame; doing
that on a Flux secure action button during combat can fail while the proc
state remains active. Flux now prepares the Classic-style LBG frame in
`Glow.InstallSAO` while out of combat, hides it in the same startup tick,
and retains it through fade-out. Combat show/hide only plays its existing
animations. Prepared frames stay with their button during paging; the
destination uses its own frame and skips the birth animation. The shared
LBG post-hook ignores the one-time preparation, so startup does not schedule
a full glow refresh per button. The 53-check fixture models a secure button
whose LBG create/parent call fails in combat and verifies that its prepared
frame can show, hide and show again without calling that path then. This
adds one hidden LBG frame per Forever Flux button; native startup memory,
frame time and in-combat pixels remain unmeasured.

Standalone Extra Buttons also lacked a `Glow.OnChange` subscription, so a
proc could wait for a later generic refresh. EBS now requests `ebs.glow` on
the existing eval lane whenever the shared glow state changes; bar-hosted
badges stay under Bars.Effects ownership. The focused 8-check EBS fixture
models an in-combat proc refresh and verifies that repeat startup does not
duplicate the listener. The saved HEAD EBS.Init source fails its missing-listener
assertion.

Combat spell texture APIs may yield unreadable values. `FaceShowsSpell` now
returns an unknown result for these rather than a false icon mismatch. A known
spell ID remains eligible to glow; a nil-ID face still needs a readable icon
match before retaining a previous glow. The same guard is applied to bar,
badge and standalone Extra Button paint. This preserves the macro/icon-change
clearance when an actual different icon is readable.

The Forever paint path still calls LibButtonGlow with the same
`IconAlert`/`IconAlertAnts` artwork and 18 animation setup calls as the installed
Classic Era SAO library. The installed Forever SAO
`SpellActivationOverlay.lua` has SHA-256
`72cb648d96ae50b1860643820d4262b1a5c9fe784f35930b49e83fdd23c6ebcc`.
Main baseline remained `b6cb2c7bdff70e88b3bdca4bc2de7d753352eac9`;
the dated external `FluxUI-forever-combat-glow-20261106` checkpoint holds the
pre-edit Glow.lua (SHA-256
`0dcfcf1e2a2a614919dccb76656ec24046f72780138b2c7159752559f2d0e2e7`),
private SAO settings, HEAD copies of the other changed sources, and a verified
all-ref history bundle (SHA-256
`d2abedc9994ff302bb6123afa9b8f18a7d8bdc8171082c6a28d20a2104138a60`)
outside AddOns. No saved settings or SAO files changed.
The HEAD source baselines in that checkpoint are Bars/Effects.lua SHA-256
`167c272993fd6b6b3e1a092c5266a1b88320d2ddaa26c8ec2e9139ab7bb80c42`,
ExtraButtonSystem/Engine/Paint.lua SHA-256
`d6e089f508c97bba4c15fe53c3b1acc317085d7ade3d46d7828ebb54c87bab90`,
and ExtraButtonSystem/Init.lua SHA-256
`5272a73080d63f3584055c25f469733a786ec31b1b07ef648bd85a5544822a5c`.

The 53-check fixture covers SAO screen show/hide in a modeled combat state,
generic SAO button activation, unknown versus different icons, LBG paint on
bar/Extra/badge and glow cleanup. The
[combat desktop manifest](validation/forever-sao-combat-glow-2026-11-06.json)
passes 164/164 scripts and 821/821 Lua syntax files in the current combined
tree. An intermediate run had two failures in concurrently edited meter tests;
those were resolved before this final run and did not load the glow service.
The saved pre-edit Glow.lua fails
the unreadable-combat-icon assertion. The verified Forever process/window was PID 37088,
`F:\World of Warcraft\_forever_\Wow.exe`, window title `World of Warcraft`.
That process started before this file change; no input, focus, reload or native
combat check was performed by Codex. The user reloaded and tested the earlier
global-hook candidate, reporting no glow until combat ended. The second
private-table candidate also failed and left stale glow after the proc. The
low-level signal candidate also failed to show in combat; the prepared-frame
renderer candidate still needs a fresh in-client retest;
appearance, taint, frame time and Era/Anniversary regression remain pending.
The user subsequently retested the prepared-frame candidate after reload and
again reported that the button glowed only after combat. The Retail/direct
callback candidate described at the top of this document received the same
post-combat-only report. The first in-combat diagnostic command called its
readout but failed inside the readout before printing counters. The readout was
simplified to plain counters and a fresh reload/read is pending. The disk copy
of Glow.lua matches the installed Forever copy byte-for-byte; the TOC lists it.
