# Built-in mail work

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
