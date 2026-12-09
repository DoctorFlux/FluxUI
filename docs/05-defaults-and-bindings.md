# Game defaults, keyboard template and scale

30 November. First-load verification covers supported scalar and bitfield
defaults after the native world entry. A new character uses the client's
character CVar scope. Blizzard's **These Settings** reapplies Flux defaults
for the selected category, and the Keybindings category and **All Settings**
restore the keyboard template in the active native set on the next frame
out of combat, while the panel is open. CVar writes wait for the panel to
close and for combat or Edit Mode to finish.
[Client sources and validation](CLIENT_VALIDATION.md#first-load-defaults-and-blizzard-resets).

Retail Sticky Targeting now uses Blizzard's registered inverted Controls
setting when available, then verifies `deselectOnClick=1`; the raw CVar path
remains for clients without the setting. General modern Settings callbacks
for protected raid/nameplate frames remain guarded.
[Historical comparison](RETAIL_CONTROLS_CAMERA_FIX.md).

Retail Sticky Targeting uses native `deselectOnClick=1` for an unchecked
control. The first-load audit now checks it, and Retail without an engine
camera maximum uses a 2.6 factor. A previous failed audit receives one
settings-only retry. [Retail follow-up](RETAIL_CONTROLS_CAMERA_FIX.md).

The first-account and new-character settings pass starts on the first world
entry, then verifies supported nonbinding CVars after native startup. This
includes Controls and character-stored nameplate values. It reports one
completion message, with a bounded failure message if verification cannot
finish. [First-load completion evidence](NONBINDING_FIRST_LOAD.md). The
older login-timing description below records earlier behavior.

Current first-account binding setup completes clear, assignment, verification,
native save/load and re-verification in one call. Modern clients use Blizzard's
per-action binding context; wrong keys receive at most three immediate
attempts. [Atomic-context follow-up](BINDING_ATOMIC_CONTEXT.md). The older
eight-write batching description below records the previous implementation.

[FluxDefaultSettings.lua](../FluxDefaultSettings.lua) owns game-setting setup, the keyboard template, reset detection and shared horizontal squeeze. These differ from AceDB option defaults and conditional Binding documents. See [09-persistence.md](09-persistence.md), [13-binding-system.md](13-binding-system.md) and [31-commands-and-bindings.md](31-commands-and-bindings.md).

## Automatic application

Full settings apply on first account login when FluxUI_DB.accountDefaultsApplied is false. Encountered characters are recorded in FluxUI_DB.characters[charKey]. A later new character receives ApplyCharacterFirstLogin: character-stored CVars, nameplate bitfields, raid setup and chat class colors. The first-account keyboard pass starts on the first world-entry frame. It loads the native account binding set, clears the assignments and applies the supported Flux template, then restores the character set if it was active before setup. It records saved6 after SaveBindings(1), LoadBindings(1) and full key verification, then confirms version 6 after the next login restores the four bridge bindings. Older version-4/5 accounts with missing native bridge keys receive one migration repair; already bound and unmarked existing accounts keep their bindings. Unknown CVar scope is skipped so account preferences are preserved. The path accepts both C_CVar.GetCVarInfo table results and legacy GetCVarInfo tuples; unsupported CVars remain no-ops. Dynamic UI scale and camera maximum are recalculated before the character-scope filter. [Binding persistence rewrite](BINDING_PERSISTENCE_REWRITE.md).

There is no opt-in installer prompt in this flow. `Apply(force)` skips an already-applied account unless forced. Full application calls setting packs, keybind application, modified-click setup, raid/profile setup and chat setup, then marks the account flag. The first character is now marked seen only after `Apply` succeeds and sets that flag; a new character is marked seen only after its queued character CVar work completes without a Lua error. Some work is protected/deferred; the flags do not prove that every individual write succeeded.

The event frame also tracks display/UI scale changes and compact raid profile readiness. Regen handling is armed for pending key/scale/squeeze work. A five-second login grace period suppresses reset detection; `VerifyPostLoginDefaults` runs afterward, retrying during combat.

## Keyboard template

`DefaultKeyTemplate` contains exact `SetBinding` commands. Representative assignments follow; its source table is authoritative, including locale-sensitive key tokens.

| Keys | Default command |
|---|---|
| `W/S/A/D`, Space | Forward/back/strafe and jump. |
| `1–5`, `½`, `Q/E/R/T/F/G` | Action buttons 1–12. |
| Mouse 5/4/3, `<`, `Z/X/C` | Seven extra columns using existing multiaction commands. |
| `F1–F4`, Shift-F1–F4 | Stance/shapeshift buttons 1–8. |
| `F5` | Flux reload; customized assignments are preserved by automatic verification. |
| `Y/7/6` | Smart mount/hearth/vendor mount. |
| `U/I/F7/F8` | Utility slots 1–4. |
| Alt-D/Alt-A, `K` | Food, water/combined and consumables. |
| Alt-E/S/Z/Q/C | Heal potion, bandage, healthstone, mana potion and mana gem. |
| `8/9`, F10/F11/F12, Shift-F11 | Teleport, mage TP/portal toggle, conjures and refreshment. |
| Alt-wheel up/down | Trinket 1/2. |
| `B/0/H/P/Shift-P/N/L/J/M/O` | Bags, character, PVP, spellbook, pet book, talents, quest log, guild, map and social. |

ApplyKeybinds scans the native registry once, clears every bound key in batches of eight, applies every supported Flux template assignment, verifies the keys, saves the active set, loads that saved set and verifies again. The automatic first-account path selects the account set; an explicit manual reset retains the selected native set. A failed write/save restores the old set and records a failed state without an automatic reload loop. An interrupted unsaved pass can resume on the next login. [Binding persistence rewrite](BINDING_PERSISTENCE_REWRITE.md).

`PrepareAccountBindingBootstrap` arms the full reset only on the first account load or when that first attempt is still pending. `EnsureDefaultFluxBindings` waits for all Flux commands to register, then applies the template to the current native binding set. Version `4` records account-wide completion after a verified save. Older completed character markers migrate without another reset; existing accounts without pending setup are also left alone. Combat and an in-progress full-template batch defer the first-account pass. See [the regression record](ACCOUNT_BINDINGS_ONCE.md).

Bulk suppression prevents each `UPDATE_BINDINGS` from rebuilding every consumer. `FlushBindingRefreshAfterBulk` consolidates bar, mouseover, Extra Buttons, utility and trinket refresh, followed by guard release and a final late Extra Button refresh.

[Bindings.xml](../Bindings.xml) declares the default keys for the 24 Flux commands with a chord in the template. The Single-Button Assistant remains available for manual assignment. The Lua template also covers Blizzard commands and supplies the full layout on first account setup and after explicit resets. Conjure labels update from preferred available spells. `Flux.Hotkey` formats abbreviations and bundled mouse/scroll/Space glyphs. Shift takes display-prefix priority over Control; Alt is not a paging prefix. Conditional spell/chord routing is a separate Binding subsystem.

## Settings packs and write routes

`FLUX_DEFAULTS` groups controls, mouse/camera, names, interface, raid/PVP, action bars, combat, social/chat and UI scale. Examples include auto-loot, combined bags, key-down actions, numeric cooldowns, compact party/power/heal displays, camera zoom and classic inline whispers. The native Nameplates preset uses Size 2, 100% aura scale, enemy-only stacking and zero debuff padding. The one-time migration from size `3` to `2` still applies. Supported values follow each client's CVar and Settings contracts. [Screenshot preset](19-nameplates.md#screenshot-nameplate-defaults).

| Owner | Actual behavior |
|---|---|
| [BlizzardSettings/Write.lua](../BlizzardSettings/Write.lua) | `Run(key, fn)` queues keyed work in combat or while SettingsPanel is open; flushes on regen/after hide. Low-level `CVar`/`Bit` check combat, existence and equality. Settings-sensitive callers must use the queued route. |
| [Nameplates.lua](../BlizzardSettings/Nameplates.lua) | Scalars, NPC flags, class colors and enum bitfields. Full pack runs on setup/reset/request; only health amount/percent bits reassert on world entry. |
| [Raid.lua](../BlizzardSettings/Raid.lua) | Tutorials, raid/PVP CVars and available active raid-profile fields. Classic profile writes remain pending until an active profile exists, then the full pack reapplies. Retail/Forever native compact-frame writes remain guarded for taint safety; Flux-owned raid frames use their own options. Flux raid enablement affects Blizzard layout defaults. |
| `Flux.CVar` / legacy `FluxSetCVar` | General guarded routes block selected coupled nameplate/raid/target-cast settings. They are distinct from curated packs. |
| `FluxDefaultSettings` methods | Controls, combat, bars, camera/interface/chat and modified-click packs, with client exclusions and guarded helpers. |

On modern Retail/Forever, `Write.MayUseSettingsAPI()` is false: it avoids `Settings.SetValue`/`NotifyUpdate` callback chains. Curated CVar packs still apply with Settings closed and outside combat. Classic paths may refresh corresponding Settings controls. `Write.IsSecretClient` is a client-policy predicate, not a guarantee that every value is secret.

Camera maximum zoom is resolved by `GetMaxCameraDistanceZoomFactor`; the table's 2.6 is not universal. Mouseover Cast also has an exception: wrap clients keep native mouseover off, while current Forever code leaves its native CVar to Blizzard's checkbox and updates Flux attributes. See [08-shared-services.md](08-shared-services.md).

Forever polls Settings visibility only while the native panel is open
and the soft-target or cast-bar default reassertion is pending. The
owned frame detaches at close and the existing write runs on the
next frame after the normal combat check.
[Evidence](PASSIVE_IDLE_2026-11-24.md#forever-idle-settings-watcher).

The shared CVar writer observes closes while a Forever settings job
is pending. Once the queue finishes, its reusable frame parks. Keyed
work and the existing combat and Edit Mode write conditions apply.
[Evidence](PASSIVE_IDLE_2026-11-24.md#shared-settings-queue-idle-watcher).

Classic Raid Self Highlight uses `findYourselfAnywhere`, `findYourselfModeCircle`, and `findYourselfModeIcon`. Combat text uses the client’s supported `floatingCombatText..._v2` settings. Action Bar locking and cooldown numbers are native CVars. Blizzard owns Disable Chat and Block Guild Invites through native Social settings proxies. [Classic Combat settings](https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_SettingsDefinitions_Frame/Classic/CombatOverrides.lua) [Classic Social settings](https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_SettingsDefinitions_Frame/Social.lua).

Controls Auto Loot and Action Bars pickup both use Shift through the native `AUTOLOOTTOGGLE` and `PICKUPACTION` modified clicks. The pending binding save reapplies only the queued modifiers when the native binding set is refreshed. A Loot or Action Bars reset therefore preserves custom Self Cast and Focus Cast modifiers. [Modified-click save path](../FluxDefaultSettings.lua).

## Reset detection and state semantics

Official Settings reset callbacks use Blizzard's category identity and the variables it registered to that category. Flux applies matching CVar recommendations and their proxy values after Settings closes. The Keybindings category, the dedicated Keybindings reset and All Settings restore and save the template on the next frame out of combat. Blizzard refreshes the visible rows from its binding-update event. Ordinary binding updates continue to refresh the addon without replaying the template.

`GetState()` labels a small critical-CVar sample `FRESH`/`MODIFIED` by comparing to **Blizzard `GetCVarDefault`**, rather than the full Flux recommendation table. It is not an audit that Flux defaults are intact.

Automatic `VerifyPostLoginDefaults` and binding-change verification preserve customized keybindings. A different F5 assignment no longer reapplies keys or triggers a CVar reset. The three-CVar post-login sentinel currently requires four mismatches, so it cannot automatically repair a later client reset; this remains a separate pending fix because broad replay could overwrite customized settings. Explicit reset-to-Flux-defaults still applies the keyboard template. Existing first-account setup and explicit Blizzard reset handling are separate paths; see the [implementation report](43-startup-optimization.md).

## Commands and reset boundaries

| `/fluxdefaults` argument | Effect |
|---|---|
| none / unknown | State/debug output and usage. |
| `apply`, `force` | Both call `Apply(true)`: forced full settings/key application. |
| `keybinds` | Keyboard template only. |
| `cvars` | CVar-only flow. |
| `reset` | Clears the account-applied flag, not every setting or character flag. |
| `resetchar` | Clears this character's seen flag; when account setup is marked, next login runs character-only setup. |

There is no Defaults tab. Action Bars exposes keyboard reset/binding mode, feature tabs expose individual resets, and Ace profile/Layout resets have different storage boundaries.

## Scale and horizontal squeeze

`MIN_UI_SCALE` is 0.75. `GetOptimalUIScale` tries physical screen size, then `gxResolution`, then 1920×1080. It computes `0.75 - (1.90 - aspectRatio) * 0.442`, clamps to `[0.75, 1]`, and formats two decimals. This policy differs from a feature's local frame scale.

Global `FluxUILayoutSqueeze` supplies console geometry helpers. Squeeze is considered only with custom UI scaling at/below the floor. Solvers compare logical row width to the available right boundary, include margins/slack, and clamp horizontal factors to `[0.4, 1]`. Nil means geometry is unavailable or compression is unnecessary. Height stays native; dependent widths follow the action bar's X factor.

Dynamic targets consider shown Flux Window/map/trinket dimensions. Cached emulated full 19-column geometry stabilizes unit-frame-dependent width so transient minirow contents do not resize unit frames repeatedly. `RequestRefresh` coalesces resolution/UI scale/UIParent size changes onto the layout tier, including unchanged-uiScale resolution changes. Combat defers named work.

`NotifyLayoutDependents` refreshes grid/trinket anchors, utilities/flyout arrows, chat, badges, buffs/auras, pet/stance bars and related unit placement with a recursion guard. Independent unit-frame scale helpers and aura caches narrow which updates propagate. Placement and flow diagrams are in [06-layout.md](06-layout.md).
## Complete literal default tables

The tables below reproduce every literal entry from `DefaultKeyTemplate` and `FLUX_DEFAULTS` in [FluxDefaultSettings.lua](../FluxDefaultSettings.lua), in source order. They describe configured recommendations, not unconditional successful writes. Dynamic UI scale/camera overrides, modified-click setup, enum bitfields and client guards above still apply. Regenerate these rows if those source tables change.

### Keyboard assignments (83)

| Chord | SetBinding command |
|---|---|
| `W` | `MOVEFORWARD` |
| `S` | `MOVEBACKWARD` |
| `A` | `STRAFELEFT` |
| `D` | `STRAFERIGHT` |
| `SPACE` | `JUMP` |
| `-` | `SITORSTAND` |
| `'` | `TOGGLEAUTORUN` |
| `+` | `TOGGLERUN` |
| `ESCAPE` | `TOGGLEGAMEMENU` |
| `B` | `OPENALLBAGS` |
| `0` | `TOGGLECHARACTER0` |
| `H` | `TOGGLECHARACTER4` |
| `P` | `TOGGLESPELLBOOK` |
| `SHIFT-P` | `TOGGLEPETBOOK` |
| `N` | `TOGGLETALENTS` |
| `L` | `TOGGLEQUESTLOG` |
| `J` | `TOGGLEGUILDTAB` |
| `M` | `TOGGLEWORLDMAP` |
| `1` | `ACTIONBUTTON1` |
| `2` | `ACTIONBUTTON2` |
| `3` | `ACTIONBUTTON3` |
| `4` | `ACTIONBUTTON4` |
| `5` | `ACTIONBUTTON5` |
| `½` | `ACTIONBUTTON6` |
| `Q` | `ACTIONBUTTON7` |
| `E` | `ACTIONBUTTON8` |
| `R` | `ACTIONBUTTON9` |
| `T` | `ACTIONBUTTON10` |
| `F` | `ACTIONBUTTON11` |
| `G` | `ACTIONBUTTON12` |
| `BUTTON5` | `MULTIACTIONBAR2BUTTON8` |
| `BUTTON4` | `MULTIACTIONBAR2BUTTON9` |
| `BUTTON3` | `MULTIACTIONBAR2BUTTON10` |
| `<` | `MULTIACTIONBAR2BUTTON11` |
| `Z` | `MULTIACTIONBAR2BUTTON12` |
| `X` | `MULTIACTIONBAR4BUTTON8` |
| `C` | `MULTIACTIONBAR4BUTTON9` |
| `TAB` | `TARGETNEARESTENEMY` |
| `SHIFT-TAB` | `TARGETPREVIOUSENEMY` |
| `CTRL-TAB` | `TARGETNEARESTFRIEND` |
| `CTRL-SHIFT-TAB` | `TARGETPREVIOUSFRIEND` |
| `SHIFT-V` | `INTERACTTARGET` |
| `MOUSEWHEELUP` | `CAMERAZOOMIN` |
| `MOUSEWHEELDOWN` | `CAMERAZOOMOUT` |
| `ENTER` | `OPENCHAT` |
| `PRINTSCREEN` | `SCREENSHOT` |
| `V` | `TOGGLEPINGLISTENER` |
| `F6` | `NAMEPLATES` |
| `SHIFT-F6` | `FRIENDNAMEPLATES` |
| `CTRL-F6` | `ALLNAMEPLATES` |
| `F1` | `SHAPESHIFTBUTTON1` |
| `F2` | `SHAPESHIFTBUTTON2` |
| `F3` | `SHAPESHIFTBUTTON3` |
| `F4` | `SHAPESHIFTBUTTON4` |
| `SHIFT-F1` | `SHAPESHIFTBUTTON5` |
| `SHIFT-F2` | `SHAPESHIFTBUTTON6` |
| `SHIFT-F3` | `SHAPESHIFTBUTTON7` |
| `SHIFT-F4` | `SHAPESHIFTBUTTON8` |
| `F5` | `FLUXRELOADUI` |
| `Y` | `FLUXGRIDSMARTMOUNT` |
| `7` | `FLUXGRIDHEARTH` |
| `6` | `FLUXGRIDVENDORMOUNT` |
| `I` | `FLUXSPELLBOOKSLOT2` |
| `U` | `FLUXSPELLBOOKSLOT1` |
| `O` | `TOGGLESOCIAL` |
| `F7` | `FLUXSPELLBOOKSLOT3` |
| `F8` | `FLUXSPELLBOOKSLOT4` |
| `ALT-D` | `FLUXGRID_FOOD_OR_RECUP` |
| `ALT-A` | `FLUXGRID_WATER_OR_COMBINED` |
| `K` | `FLUXGRID_CONSUMABLES` |
| `ALT-E` | `FLUXCOMBAT_HEALPOT` |
| `ALT-S` | `FLUXCOMBAT_BANDAGE` |
| `ALT-Z` | `FLUXCOMBAT_HEALTHSTONE` |
| `ALT-Q` | `FLUXCOMBAT_MANAPOT` |
| `ALT-C` | `FLUXCOMBAT_MANAGEM` |
| `8` | `FLUXCLASS_TELEPORT` |
| `9` | `FLUXMAGE_TOGGLE_TPPT` |
| `F10` | `FLUXMAGE_CONJURE_MANAGEM` |
| `F11` | `FLUXMAGE_CONJURE_FOOD` |
| `F12` | `FLUXMAGE_CONJURE_WATER` |
| `SHIFT-F11` | `FLUXMAGE_RITUAL_OF_REFRESHMENT` |
| `ALT-MOUSEWHEELUP` | `FLUXTRINKET1` |
| `ALT-MOUSEWHEELDOWN` | `FLUXTRINKET2` |

### Scalar CVar recommendations (146)

| CVar | Literal recommendation |
|---|---|
| `autoClearAFK` | `1` |
| `autoDismountFlying` | `0` |
| `interactOnLeftClick` | `0` |
| `lootUnderMouse` | `1` |
| `autoLootDefault` | `1` |
| `autoLootKey` | `3` |
| `softTargetInteract` | `3` |
| `softTargettingInteractKeySound` | `0` |
| `stickyTargeting` | `0` |
| `deselectOnClick` | `1` |
| `combinedBags` | `1` |
| `ClipCursor` | `0` |
| `mouseInvertPitch` | `0` |
| `mouseLookSpeed` | `5.5` |
| `cameraYawMoveSpeed` | `180` |
| `cameraPitchMoveSpeed` | `90` |
| `enableMouseSpeed` | `0` |
| `autointeract` | `0` |
| `cameraWaterCollision` | `0` |
| `cameraFollowSpeed` | `5.5` |
| `cameraYawSmoothSpeed` | `180` |
| `cameraPitchSmoothSpeed` | `45` |
| `cameraSmoothStyle` | `0` |
| `cameraDistanceMaxZoomFactor` | `2.6` |
| `cameraTerrainTilt` | `0` |
| `cameraBobbing` | `0` |
| `cameraPivot` | `1` |
| `unitNameOwn` | `0` |
| `UnitNameNPC` | `1` |
| `UnitNameFriendlySpecialNPCName` | `0` |
| `UnitNameHostleNPC` | `0` |
| `UnitNameInteractiveNPC` | `0` |
| `ShowQuestUnitCircles` | `1` |
| `UnitNameNonCombatCreatureName` | `1` |
| `UnitNameFriendlyPlayerName` | `1` |
| `UnitNameFriendlyMinionName` | `1` |
| `UnitNameEnemyPlayerName` | `1` |
| `UnitNameEnemyMinionName` | `1` |
| `showTutorials` | `0` |
| `Outline` | `2` |
| `statusTextDisplay` | `BOTH` |
| `statusText` | `1` |
| `chatBubbles` | `1` |
| `chatBubblesParty` | `1` |
| `chatBubblesRaid` | `0` |
| `ReplaceOtherPlayerPortraits` | `0` |
| `ReplaceMyPlayerPortrait` | `0` |
| `displayHelm` | `1` |
| `displayCloak` | `1` |
| `instantQuestText` | `1` |
| `autoQuestWatch` | `1` |
| `displayFreeBagSlots` | `1` |
| `consolidateBuffs` | `0` |
| `hideOutdoorWorldState` | `0` |
| `rotateMinimap` | `0` |
| `showMinimapClock` | `1` |
| `showNewbieTips` | `1` |
| `showLoadingScreenTips` | `1` |
| `showDetailedTooltips` | `1` |
| `threatShowNumeric` | `1` |
| `threatWarning` | `3` |
| `showTargetCastbar` | `1` |
| `showEnemyCastbar` | `1` |
| `showSwingTimer` | `0` |
| `ShowDynamicBuffSize` | `1` |
| `alwaysShowRuneIcons` | `0` |
| `UseClassicGuildUI` | `0` |
| `UberTooltips` | `1` |
| `unitFramesDisplayIncomingHeals` | `1` |
| `useCompactPartyFrames` | `1` |
| `raidFramesDisplayPowerBars` | `1` |
| `raidFramesDisplayClassColor` | `1` |
| `raidFramesHealthText` | `perc` |
| `raidFramesDisplayIncomingHeals` | `1` |
| `raidFramesDisplayDebuffs` | `1` |
| `raidFramesDisplayBuffs` | `1` |
| `raidFramesDisplayOnlyDispellableDebuffs` | `1` |
| `raidFramesFadeOutOfRange` | `1` |
| `raidFramesDisplayInOtherPhase` | `1` |
| `raidOptionDisplayMainTankAndAssist` | `1` |
| `raidOptionDisplayPets` | `0` |
| `raidFramesDisplayOnlyHealerPowerBars` | `0` |
| `raidFramesDisplayAggroHighlight` | `1` |
| `raidFramesDisplayLargerRoleSpecificDebuffs` | `1` |
| `raidFramesCenterBigDefensive` | `1` |
| `pvpFramesDisplayPowerBars` | `1` |
| `pvpFramesDisplayClassColor` | `1` |
| `pvpFramesHealthText` | `perc` |
| `pvpFramesDisplayOnlyHealerPowerBars` | `0` |
| `pvpOptionDisplayPets` | `0` |
| `alwaysShowActionBars` | `1` |
| `lockActionBars` | `0` |
| `countdownForCooldowns` | `1` |
| `enableMultiActionBars` | `0` |
| `multiBarLeft` | `0` |
| `multiBarRight` | `0` |
| `multiBarBottomLeft` | `0` |
| `multiBarBottomRight` | `0` |
| `ActionButtonUseKeyDown` | `1` |
| `raidSelfHighlight` | `0` |
| `findYourselfAnywhere` | `0` |
| `findYourselfModeCircle` | `0` |
| `findYourselfModeIcon` | `0` |
| `findYourselfModeOutline` | `0` |
| `showTargetOfTarget` | `1` |
| `doNotFlashLowHealthWarning` | `0` |
| `lossOfControl` | `1` |
| `autoSelfCast` | `1` |
| `occludedSilhouettePlayer` | `1` |
| `assistedCombatHighlight` | `0` |
| `cooldownViewerEnabled` | `0` |
| `empowerTapControls` | `1` |
| `softTargetEnemy` | `1` |
| `profanityFilter` | `0` |
| `guildMemberNotify` | `1` |
| `blockTrades` | `0` |
| `restrictCalendarInvites` | `0` |
| `blockChannelInvites` | `1` |
| `showToastOnline` | `1` |
| `showToastOffline` | `1` |
| `showToastBroadcast` | `0` |
| `showToastFriendRequest` | `1` |
| `showToastWindow` | `0` |
| `chatStyle` | `classic` |
| `whisperMode` | `inline` |
| `showTimestamps` | `none` |
| `useUIScale` | `1` |
| `enableFloatingCombatText` | `0` |
| `floatingCombatTextFloatMode_v2` | `1` |
| `floatingCombatTextLowManaHealth_v2` | `1` |
| `floatingCombatTextAuras_v2` | `0` |
| `floatingCombatTextAuraFade_v2` | `0` |
| `floatingCombatTextCombatState_v2` | `0` |
| `floatingCombatTextDodgeParryMiss_v2` | `0` |
| `floatingCombatTextDamageReduction_v2` | `0` |
| `floatingCombatTextRepChanges_v2` | `0` |
| `floatingCombatTextReactives_v2` | `1` |
| `floatingCombatTextFriendlyHealers_v2` | `0` |
| `floatingCombatTextComboPoints_v2` | `0` |
| `floatingCombatTextEnergyGains_v2` | `0` |
| `floatingCombatTextHonorGains_v2` | `0` |
| `floatingCombatTextCombatDamage_v2` | `1` |
| `floatingCombatTextCombatLogPeriodicSpells_v2` | `1` |
| `floatingCombatTextPetMeleeDamage_v2` | `1` |
| `floatingCombatTextCombatHealing_v2` | `1` |
| `autoRangedCombat` | `1` |

### Nameplate enum bitfields

[BlizzardSettings/Nameplates.lua](../BlizzardSettings/Nameplates.lua), `BITFIELDS`, enables the following enum keys and disables other positive numeric keys in each available enum group. Missing CVars/groups are skipped.

| CVar | Enabled keys |
|---|---|
| `nameplateInfoDisplay` | CurrentHealthPercent, CurrentHealthValue, RarityIcon. |
| `nameplateCastBarDisplay` | SpellName, SpellIcon, SpellTarget, HighlightImportantCasts, HighlightWhenCastTarget. |
| `nameplateThreatDisplay` | Progressive, Flash, HealthBarColor. |
| `nameplateEnemyNpcAuraDisplay` | Buffs, Debuffs, CrowdControl. |
| `nameplateEnemyPlayerAuraDisplay` | Buffs, Debuffs, LossOfControl. |
| `nameplateFriendlyPlayerAuraDisplay` | Buffs, Debuffs, LossOfControl. |
| `nameplateSimplifiedTypes` | Minion, MinusMob. |
| `nameplateStackingTypes` | Enemy. |

The raid/PVP table also associates scalar values with typed Settings values and writes active profile options through [Raid.lua](../BlizzardSettings/Raid.lua), `CVARS`/`ApplyProfile`. Self/focus modified-click setup and dynamic camera limits remain defined by the named pack functions; they are not extra literal rows in FLUX_DEFAULTS.
