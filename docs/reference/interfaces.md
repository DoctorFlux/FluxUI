# Source interface and event index

Generated discovery index for [API/event contracts](../33-api-and-events.md). Function declarations are syntactic candidates: table-local methods are included, and assigned aliases/dynamically generated functions may not appear. This is not a promise that every name is globally accessible. Stable contracts and callback payloads are documented in the architecture/system chapters.

## Event and subscription sites

Literal and dynamic event expressions are preserved. Shared-bus subscription methods can subscribe to non-WoW notifications; method names alone do not establish event semantics.

| Source | Method | Arguments |
|---|---|---|
| [AddonOptions/AceGUIWidget-FluxSpellBookSlotsPanel.lua:410](../../AddonOptions/AceGUIWidget-FluxSpellBookSlotsPanel.lua#L410) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [AddonOptions/FluxOptions.lua:1600](../../AddonOptions/FluxOptions.lua#L1600) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptions.lua:1646](../../AddonOptions/FluxOptions.lua#L1646) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [AddonOptions/FluxOptionsActionBars.lua:67](../../AddonOptions/FluxOptionsActionBars.lua#L67) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsBattlezone.lua:282](../../AddonOptions/FluxOptionsBattlezone.lua#L282) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsBinding.lua:27](../../AddonOptions/FluxOptionsBinding.lua#L27) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsChat.lua:141](../../AddonOptions/FluxOptionsChat.lua#L141) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsGameMenu.lua:40](../../AddonOptions/FluxOptionsGameMenu.lua#L40) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [AddonOptions/FluxOptionsGameMenu.lua:41](../../AddonOptions/FluxOptionsGameMenu.lua#L41) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsGeneral.lua:105](../../AddonOptions/FluxOptionsGeneral.lua#L105) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsInfo.lua:173](../../AddonOptions/FluxOptionsInfo.lua#L173) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsLayout.lua:76](../../AddonOptions/FluxOptionsLayout.lua#L76) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsLoot.lua:66](../../AddonOptions/FluxOptionsLoot.lua#L66) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsMicroMenu.lua:312](../../AddonOptions/FluxOptionsMicroMenu.lua#L312) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsNameplatePreview.lua:752](../../AddonOptions/FluxOptionsNameplatePreview.lua#L752) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [AddonOptions/FluxOptionsNameplates.lua:459](../../AddonOptions/FluxOptionsNameplates.lua#L459) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsShell.lua:956](../../AddonOptions/FluxOptionsShell.lua#L956) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [AddonOptions/FluxOptionsStatusBars.lua:536](../../AddonOptions/FluxOptionsStatusBars.lua#L536) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsUnitFrames.lua:2085](../../AddonOptions/FluxOptionsUnitFrames.lua#L2085) | `RegisterEvent` | `"ADDON_LOADED"` |
| [AddonOptions/FluxOptionsWindows.lua:274](../../AddonOptions/FluxOptionsWindows.lua#L274) | `RegisterEvent` | `"ADDON_LOADED"` |
| [BaganatorCompat/FluxBaganator_BankRestock.lua:295](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L295) | `RegisterEvent` | `"BANKFRAME_OPENED"` |
| [BaganatorCompat/FluxBaganator_BankRestock.lua:296](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L296) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [BaganatorCompat/FluxBaganator_BankRestock.lua:298](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L298) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [BaganatorCompat/FluxBaganator_GearSets.lua:555](../../BaganatorCompat/FluxBaganator_GearSets.lua#L555) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [BaganatorCompat/FluxBaganator_GearSetShield.lua:222](../../BaganatorCompat/FluxBaganator_GearSetShield.lua#L222) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [BaganatorCompat/FluxBaganator_Protection.lua:327](../../BaganatorCompat/FluxBaganator_Protection.lua#L327) | `RegisterEvent` | `"MERCHANT_SHOW"` |
| [BaganatorCompat/FluxBaganator_Protection.lua:328](../../BaganatorCompat/FluxBaganator_Protection.lua#L328) | `RegisterEvent` | `"MERCHANT_CLOSED"` |
| [BaganatorCompat/FluxBaganator_Protection.lua:329](../../BaganatorCompat/FluxBaganator_Protection.lua#L329) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [BaganatorCompat/Loader.lua:91](../../BaganatorCompat/Loader.lua#L91) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [BaganatorCompat/Loader.lua:125](../../BaganatorCompat/Loader.lua#L125) | `RegisterEvent` | `"ADDON_LOADED"` |
| [BaganatorCompat/Loader.lua:126](../../BaganatorCompat/Loader.lua#L126) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Bars/Blizzard.lua:756](../../Bars/Blizzard.lua#L756) | `RegisterEvent` | `STOCK_STANCE_LEFTOVER_EVENTS[i]` |
| [Bars/Blizzard.lua:758](../../Bars/Blizzard.lua#L758) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Bars/ProgramFace.lua:1612](../../Bars/ProgramFace.lua#L1612) | `Subscribe` | `ProgramFace.OnContext` |
| [Battlezonemap/FluxBattlefieldMap.lua:203](../../Battlezonemap/FluxBattlefieldMap.lua#L203) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxBattlefieldMap.lua:204](../../Battlezonemap/FluxBattlefieldMap.lua#L204) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Battlezonemap/FluxBattlefieldMap.lua:205](../../Battlezonemap/FluxBattlefieldMap.lua#L205) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxBattlefieldMap.lua:606](../../Battlezonemap/FluxBattlefieldMap.lua#L606) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxBattlefieldMap.lua:607](../../Battlezonemap/FluxBattlefieldMap.lua#L607) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [Battlezonemap/FluxBattlefieldMap.lua:608](../../Battlezonemap/FluxBattlefieldMap.lua#L608) | `RegisterEvent` | `"NEW_WMO_CHUNK"` |
| [Battlezonemap/FluxBattlefieldMap.lua:951](../../Battlezonemap/FluxBattlefieldMap.lua#L951) | `RegisterEvent` | `AREA_POI_EVENT` |
| [Battlezonemap/FluxBattlefieldMap.lua:1016](../../Battlezonemap/FluxBattlefieldMap.lua#L1016) | `RegisterEvent` | `AREA_POI_EVENT` |
| [Battlezonemap/FluxBattlefieldMap.lua:1038](../../Battlezonemap/FluxBattlefieldMap.lua#L1038) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [Battlezonemap/FluxBattlefieldMap.lua:1039](../../Battlezonemap/FluxBattlefieldMap.lua#L1039) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxBattlefieldMap.lua:1040](../../Battlezonemap/FluxBattlefieldMap.lua#L1040) | `RegisterEvent` | `"ZONE_CHANGED"` |
| [Battlezonemap/FluxBattlefieldMap.lua:1041](../../Battlezonemap/FluxBattlefieldMap.lua#L1041) | `RegisterEvent` | `"ZONE_CHANGED_INDOORS"` |
| [Battlezonemap/FluxBattlefieldMap.lua:1042](../../Battlezonemap/FluxBattlefieldMap.lua#L1042) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxBattlefieldMap.lua:1043](../../Battlezonemap/FluxBattlefieldMap.lua#L1043) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxBattlefieldMap.lua:1045](../../Battlezonemap/FluxBattlefieldMap.lua#L1045) | `RegisterEvent` | `"ADDON_RESTRICTION_STATE_CHANGED"` |
| [Battlezonemap/FluxBattlefieldMapPinRouter.lua:849](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L849) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [Battlezonemap/FluxBattlefieldMapPinRouter.lua:850](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L850) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxBattlefieldMapPinRouter.lua:851](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L851) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxBattlefieldMapPinRouter.lua:852](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L852) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxBattlefieldMapWorldFeatures.lua:923](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L923) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxBattlefieldMapWorldFeatures.lua:924](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L924) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxBattlefieldMapWorldFeatures.lua:1262](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1262) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxBattlefieldMapWorldFeatures.lua:1263](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1263) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxBattlefieldMapWorldFeatures.lua:1264](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1264) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxBattlefieldWorldMap.lua:72](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L72) | `RegisterEvent` | `event` |
| [Battlezonemap/FluxBattlefieldWorldMap.lua:88](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L88) | `RegisterEvent` | `event` |
| [Battlezonemap/FluxBattlefieldWorldMap.lua:806](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L806) | `RegisterEvent` | `event` |
| [Battlezonemap/FluxBattlefieldWorldMap.lua:809](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L809) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxBattlefieldWorldMap.lua:810](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L810) | `RegisterEvent` | `"ADDON_RESTRICTION_STATE_CHANGED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1576](../../Battlezonemap/FluxBlizzardMeter.lua#L1576) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1577](../../Battlezonemap/FluxBlizzardMeter.lua#L1577) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1579](../../Battlezonemap/FluxBlizzardMeter.lua#L1579) | `RegisterEvent` | `"EDIT_MODE_LAYOUTS_UPDATED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1581](../../Battlezonemap/FluxBlizzardMeter.lua#L1581) | `RegisterEvent` | `"ADDON_RESTRICTION_STATE_CHANGED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1664](../../Battlezonemap/FluxBlizzardMeter.lua#L1664) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1665](../../Battlezonemap/FluxBlizzardMeter.lua#L1665) | `RegisterEvent` | `"VARIABLES_LOADED"` |
| [Battlezonemap/FluxBlizzardMeter.lua:1666](../../Battlezonemap/FluxBlizzardMeter.lua#L1666) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxDetails.lua:242](../../Battlezonemap/FluxDetails.lua#L242) | `RegisterEvent` | `"DETAILS_INSTANCE_OPEN", lightRefreshIfEmbedded` |
| [Battlezonemap/FluxDetails.lua:243](../../Battlezonemap/FluxDetails.lua#L243) | `RegisterEvent` | `"DETAILS_PROFILE_APPLYED", function() -- Profiles reset instances_amount (default 5); Flux needs up to 6 panes. EnsureDetailsMaxWindows() lightRefreshIfEmbedded() end` |
| [Battlezonemap/FluxDetails.lua:1873](../../Battlezonemap/FluxDetails.lua#L1873) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxDetails.lua:1874](../../Battlezonemap/FluxDetails.lua#L1874) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxDetailsForever.lua:195](../../Battlezonemap/FluxDetailsForever.lua#L195) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Battlezonemap/FluxDetailsForever.lua:196](../../Battlezonemap/FluxDetailsForever.lua#L196) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxDetailsWoWSkinTint.lua:152](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L152) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxMeterLayout.lua:2669](../../Battlezonemap/FluxMeterLayout.lua#L2669) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Battlezonemap/FluxMeterReadout.lua:181](../../Battlezonemap/FluxMeterReadout.lua#L181) | `RegisterEvent` | `"DAMAGE_METER_COMBAT_SESSION_UPDATED"` |
| [Battlezonemap/FluxMeterReadout.lua:182](../../Battlezonemap/FluxMeterReadout.lua#L182) | `RegisterEvent` | `"DAMAGE_METER_CURRENT_SESSION_UPDATED"` |
| [Battlezonemap/FluxMeterReadout.lua:183](../../Battlezonemap/FluxMeterReadout.lua#L183) | `RegisterEvent` | `"DAMAGE_METER_RESET"` |
| [Battlezonemap/FluxMeterReadout.lua:184](../../Battlezonemap/FluxMeterReadout.lua#L184) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxMeterReadout.lua:185](../../Battlezonemap/FluxMeterReadout.lua#L185) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxMeterReadout.lua:186](../../Battlezonemap/FluxMeterReadout.lua#L186) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxThreat.lua:41](../../Battlezonemap/FluxThreat.lua#L41) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxThreat.lua:209](../../Battlezonemap/FluxThreat.lua#L209) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [Battlezonemap/FluxThreat.lua:210](../../Battlezonemap/FluxThreat.lua#L210) | `RegisterUnitEvent` | `"UNIT_TARGET", "target"` |
| [Battlezonemap/FluxThreat.lua:211](../../Battlezonemap/FluxThreat.lua#L211) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxThreat.lua:212](../../Battlezonemap/FluxThreat.lua#L212) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxThreat.lua:930](../../Battlezonemap/FluxThreat.lua#L930) | `RegisterEvent` | `"UNIT_THREAT_LIST_UPDATE"` |
| [Battlezonemap/FluxThreat.lua:931](../../Battlezonemap/FluxThreat.lua#L931) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [Battlezonemap/FluxThreat.lua:1000](../../Battlezonemap/FluxThreat.lua#L1000) | `RegisterEvent` | `Threat, "COMBAT_PLAYER_ENTER"` |
| [Battlezonemap/FluxThreat.lua:1001](../../Battlezonemap/FluxThreat.lua#L1001) | `RegisterEvent` | `Threat, "COMBAT_PLAYER_LEAVE"` |
| [Battlezonemap/FluxThreat.lua:1002](../../Battlezonemap/FluxThreat.lua#L1002) | `RegisterEvent` | `Threat, "DETAILS_INSTANCE_ENDRESIZE"` |
| [Battlezonemap/FluxThreat.lua:1003](../../Battlezonemap/FluxThreat.lua#L1003) | `RegisterEvent` | `Threat, "DETAILS_INSTANCE_SIZECHANGED"` |
| [Battlezonemap/FluxThreat.lua:1004](../../Battlezonemap/FluxThreat.lua#L1004) | `RegisterEvent` | `Threat, "DETAILS_INSTANCE_STARTSTRETCH"` |
| [Battlezonemap/FluxThreat.lua:1005](../../Battlezonemap/FluxThreat.lua#L1005) | `RegisterEvent` | `Threat, "DETAILS_INSTANCE_ENDSTRETCH"` |
| [Battlezonemap/FluxThreat.lua:1006](../../Battlezonemap/FluxThreat.lua#L1006) | `RegisterEvent` | `Threat, "DETAILS_OPTIONS_MODIFIED"` |
| [Battlezonemap/FluxThreat.lua:1008](../../Battlezonemap/FluxThreat.lua#L1008) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [Battlezonemap/FluxThreat.lua:1009](../../Battlezonemap/FluxThreat.lua#L1009) | `RegisterUnitEvent` | `"UNIT_TARGET", "target"` |
| [Battlezonemap/FluxThreat.lua:1010](../../Battlezonemap/FluxThreat.lua#L1010) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Battlezonemap/FluxThreat.lua:1011](../../Battlezonemap/FluxThreat.lua#L1011) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxThreatMeter.lua:333](../../Battlezonemap/FluxThreatMeter.lua#L333) | `RegisterEvent` | `event` |
| [Battlezonemap/FluxThreatMeter.lua:334](../../Battlezonemap/FluxThreatMeter.lua#L334) | `RegisterUnitEvent` | `"UNIT_TARGET", "target"` |
| [Battlezonemap/FluxWindowFrame.lua:1694](../../Battlezonemap/FluxWindowFrame.lua#L1694) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Battlezonemap/FluxWindowFrame.lua:1695](../../Battlezonemap/FluxWindowFrame.lua#L1695) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Battlezonemap/FluxWindowFrame.lua:1696](../../Battlezonemap/FluxWindowFrame.lua#L1696) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Battlezonemap/FluxWindowFrame.lua:1697](../../Battlezonemap/FluxWindowFrame.lua#L1697) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Battlezonemap/FluxWindowFrame.lua:1698](../../Battlezonemap/FluxWindowFrame.lua#L1698) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [Battlezonemap/FluxWindowFrame.lua:1699](../../Battlezonemap/FluxWindowFrame.lua#L1699) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [Binding/Boot.lua:40](../../Binding/Boot.lua#L40) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Boot.lua:41](../../Binding/Boot.lua#L41) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Binding/Boot.lua:51](../../Binding/Boot.lua#L51) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Binding/Core/Apply.lua:2416](../../Binding/Core/Apply.lua#L2416) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Binding/Core/Apply.lua:2417](../../Binding/Core/Apply.lua#L2417) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Binding/Core/Apply.lua:2434](../../Binding/Core/Apply.lua#L2434) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Binding/Core/Apply.lua:2444](../../Binding/Core/Apply.lua#L2444) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Core/Apply.lua:2484](../../Binding/Core/Apply.lua#L2484) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [Binding/Core/ChordMap.lua:211](../../Binding/Core/ChordMap.lua#L211) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Binding/Core/ChordMap.lua:212](../../Binding/Core/ChordMap.lua#L212) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Core/Conditions.lua:607](../../Binding/Core/Conditions.lua#L607) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [Binding/Core/Conditions.lua:608](../../Binding/Core/Conditions.lua#L608) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Binding/Core/Conditions.lua:626](../../Binding/Core/Conditions.lua#L626) | `RegisterEvent` | `"UNIT_PET"` |
| [Binding/Core/Engraving.lua:270](../../Binding/Core/Engraving.lua#L270) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Binding/Core/Engraving.lua:272](../../Binding/Core/Engraving.lua#L272) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [Binding/Core/Forms.lua:258](../../Binding/Core/Forms.lua#L258) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORMS"` |
| [Binding/Core/Forms.lua:259](../../Binding/Core/Forms.lua#L259) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Core/Placement.lua:2459](../../Binding/Core/Placement.lua#L2459) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Binding/Core/Placement.lua:2460](../../Binding/Core/Placement.lua#L2460) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Core/PushPress.lua:436](../../Binding/Core/PushPress.lua#L436) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [Binding/Core/PushPress.lua:775](../../Binding/Core/PushPress.lua#L775) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [Binding/Core/PushPress.lua:866](../../Binding/Core/PushPress.lua#L866) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Core/PushPress.lua:867](../../Binding/Core/PushPress.lua#L867) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Binding/Input/FluxMouseoverKeybind.lua:2276](../../Binding/Input/FluxMouseoverKeybind.lua#L2276) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Binding/Input/FluxMouseoverKeybind.lua:2277](../../Binding/Input/FluxMouseoverKeybind.lua#L2277) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Binding/Input/FluxMouseoverKeybind.lua:2278](../../Binding/Input/FluxMouseoverKeybind.lua#L2278) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Binding/Input/FluxMouseoverKeybind.lua:2279](../../Binding/Input/FluxMouseoverKeybind.lua#L2279) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Binding/Input/FluxMouseoverKeybind.lua:2280](../../Binding/Input/FluxMouseoverKeybind.lua#L2280) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [Binding/Respec.lua:364](../../Binding/Respec.lua#L364) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Binding/UI/Browser/Core.lua:1894](../../Binding/UI/Browser/Core.lua#L1894) | `RegisterEvent` | `"ACTIONBAR_SLOT_CHANGED"` |
| [Binding/UI/Browser/Core.lua:1895](../../Binding/UI/Browser/Core.lua#L1895) | `RegisterEvent` | `"UPDATE_MACROS"` |
| [Binding/UI/Browser/Core.lua:1896](../../Binding/UI/Browser/Core.lua#L1896) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Binding/UI/Browser/Core.lua:1897](../../Binding/UI/Browser/Core.lua#L1897) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Binding/UI/Browser/Core.lua:1898](../../Binding/UI/Browser/Core.lua#L1898) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Binding/UI/Editor/Core.lua:717](../../Binding/UI/Editor/Core.lua#L717) | `RegisterEvent` | `"ACTIONBAR_SLOT_CHANGED"` |
| [Binding/UI/Editor/Core.lua:718](../../Binding/UI/Editor/Core.lua#L718) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Binding/UI/Editor/Core.lua:719](../../Binding/UI/Editor/Core.lua#L719) | `RegisterEvent` | `"UPDATE_MACROS"` |
| [Binding/UI/Editor/Core.lua:720](../../Binding/UI/Editor/Core.lua#L720) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Binding/UI/Editor/Core.lua:721](../../Binding/UI/Editor/Core.lua#L721) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Binding/UI/KeyVisualizer/Core.lua:1954](../../Binding/UI/KeyVisualizer/Core.lua#L1954) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [Binding/UI/KeyVisualizer/Core.lua:1955](../../Binding/UI/KeyVisualizer/Core.lua#L1955) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Binding/UI/KeyVisualizer/Core.lua:1956](../../Binding/UI/KeyVisualizer/Core.lua#L1956) | `RegisterEvent` | `"ACTIONBAR_SLOT_CHANGED"` |
| [Binding/UI/KeyVisualizer/Core.lua:1957](../../Binding/UI/KeyVisualizer/Core.lua#L1957) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [Binding/UI/SpellbookBindingHooks.lua:216](../../Binding/UI/SpellbookBindingHooks.lua#L216) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Binding/UI/SpellbookBindingHooks.lua:468](../../Binding/UI/SpellbookBindingHooks.lua#L468) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Binding/UI/SpellbookBindingHooks.lua:469](../../Binding/UI/SpellbookBindingHooks.lua#L469) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Binding/UI/SpellbookBindingHooks.lua:470](../../Binding/UI/SpellbookBindingHooks.lua#L470) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Blizzard/Hide.lua:46](../../Blizzard/Hide.lua#L46) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Blizzard/Hide.lua:247](../../Blizzard/Hide.lua#L247) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [BlizzardSettings/Nameplates.lua:261](../../BlizzardSettings/Nameplates.lua#L261) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [BlizzardSettings/Nameplates.lua:262](../../BlizzardSettings/Nameplates.lua#L262) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [BlizzardSettings/Write.lua:258](../../BlizzardSettings/Write.lua#L258) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [CharacterInfo/ItemLevel.lua:305](../../CharacterInfo/ItemLevel.lua#L305) | `RegisterEvent` | `"ADDON_LOADED"` |
| [CharacterInfo/ItemLevel.lua:306](../../CharacterInfo/ItemLevel.lua#L306) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/ItemLevel.lua:307](../../CharacterInfo/ItemLevel.lua#L307) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [CharacterInfo/ItemLevel.lua:308](../../CharacterInfo/ItemLevel.lua#L308) | `RegisterEvent` | `"GET_ITEM_INFO_RECEIVED"` |
| [CharacterInfo/PaperDollQuality.lua:164](../../CharacterInfo/PaperDollQuality.lua#L164) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/PaperDollQuality.lua:165](../../CharacterInfo/PaperDollQuality.lua#L165) | `RegisterEvent` | `"UNIT_INVENTORY_CHANGED"` |
| [CharacterInfo/PaperDollSecondaryName.lua:369](../../CharacterInfo/PaperDollSecondaryName.lua#L369) | `RegisterEvent` | `"CVAR_UPDATE"` |
| [CharacterInfo/PaperDollSecondaryName.lua:370](../../CharacterInfo/PaperDollSecondaryName.lua#L370) | `RegisterEvent` | `"UNIT_NAME_UPDATE"` |
| [CharacterInfo/PaperDollVisibility.lua:201](../../CharacterInfo/PaperDollVisibility.lua#L201) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/PaperDollVisibility.lua:202](../../CharacterInfo/PaperDollVisibility.lua#L202) | `RegisterEvent` | `"VARIABLES_LOADED"` |
| [CharacterInfo/PaperDollVisibility.lua:203](../../CharacterInfo/PaperDollVisibility.lua#L203) | `RegisterEvent` | `"UNIT_MODEL_CHANGED"` |
| [CharacterInfo/RetailPane.lua:650](../../CharacterInfo/RetailPane.lua#L650) | `RegisterEvent` | `"PLAYER_AVG_ITEM_LEVEL_UPDATE"` |
| [CharacterInfo/StatsCritCalculator.lua:398](../../CharacterInfo/StatsCritCalculator.lua#L398) | `RegisterUnitEvent` | `"UNIT_AURA", "player"` |
| [CharacterInfo/StatsCritCalculator.lua:402](../../CharacterInfo/StatsCritCalculator.lua#L402) | `RegisterEvent` | `"UNIT_AURA"` |
| [CharacterInfo/StatsCritCalculator.lua:406](../../CharacterInfo/StatsCritCalculator.lua#L406) | `RegisterEvent` | `"COMBAT_LOG_EVENT_UNFILTERED"` |
| [CharacterInfo/StatsCritCalculator.lua:412](../../CharacterInfo/StatsCritCalculator.lua#L412) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/StatsCustomExtensions.lua:400](../../CharacterInfo/StatsCustomExtensions.lua#L400) | `RegisterEvent` | `"ADDON_LOADED"` |
| [CharacterInfo/StatsCustomExtensions.lua:401](../../CharacterInfo/StatsCustomExtensions.lua#L401) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/StatsCustomExtensions.lua:421](../../CharacterInfo/StatsCustomExtensions.lua#L421) | `RegisterEvent` | `"ADDON_LOADED"` |
| [CharacterInfo/StatsCustomExtensions.lua:422](../../CharacterInfo/StatsCustomExtensions.lua#L422) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/StatsEra.lua:447](../../CharacterInfo/StatsEra.lua#L447) | `RegisterEvent` | `"ADDON_LOADED"` |
| [CharacterInfo/StatsEra.lua:448](../../CharacterInfo/StatsEra.lua#L448) | `RegisterEvent` | `"PLAYER_LOGOUT"` |
| [CharacterInfo/StatsEra.lua:449](../../CharacterInfo/StatsEra.lua#L449) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/StatsEra.lua:488](../../CharacterInfo/StatsEra.lua#L488) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [CharacterInfo/StatsEra.lua:491](../../CharacterInfo/StatsEra.lua#L491) | `RegisterUnitEvent` | `"UNIT_AURA", "player"` |
| [CharacterInfo/StatsEra.lua:494](../../CharacterInfo/StatsEra.lua#L494) | `RegisterEvent` | `"UNIT_AURA"` |
| [CharacterInfo/StatsEra.lua:497](../../CharacterInfo/StatsEra.lua#L497) | `RegisterEvent` | `"PLAYER_DAMAGE_DONE_MODS"` |
| [CharacterInfo/StatsEra.lua:498](../../CharacterInfo/StatsEra.lua#L498) | `RegisterEvent` | `"SKILL_LINES_CHANGED"` |
| [CharacterInfo/StatsEra.lua:499](../../CharacterInfo/StatsEra.lua#L499) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [CharacterInfo/StatsEra.lua:500](../../CharacterInfo/StatsEra.lua#L500) | `RegisterEvent` | `"UNIT_DAMAGE"` |
| [CharacterInfo/StatsEra.lua:501](../../CharacterInfo/StatsEra.lua#L501) | `RegisterEvent` | `"UNIT_ATTACK_SPEED"` |
| [CharacterInfo/StatsEra.lua:502](../../CharacterInfo/StatsEra.lua#L502) | `RegisterEvent` | `"UNIT_RANGEDDAMAGE"` |
| [CharacterInfo/StatsEra.lua:503](../../CharacterInfo/StatsEra.lua#L503) | `RegisterEvent` | `"UNIT_ATTACK"` |
| [CharacterInfo/StatsEra.lua:504](../../CharacterInfo/StatsEra.lua#L504) | `RegisterEvent` | `"UNIT_RESISTANCES"` |
| [CharacterInfo/StatsEra.lua:505](../../CharacterInfo/StatsEra.lua#L505) | `RegisterEvent` | `"UNIT_STATS"` |
| [CharacterInfo/StatsEra.lua:506](../../CharacterInfo/StatsEra.lua#L506) | `RegisterEvent` | `"UNIT_MAXHEALTH"` |
| [CharacterInfo/StatsEra.lua:507](../../CharacterInfo/StatsEra.lua#L507) | `RegisterEvent` | `"UNIT_ATTACK_POWER"` |
| [CharacterInfo/StatsEra.lua:508](../../CharacterInfo/StatsEra.lua#L508) | `RegisterEvent` | `"UNIT_RANGED_ATTACK_POWER"` |
| [CharacterInfo/StatsEra.lua:509](../../CharacterInfo/StatsEra.lua#L509) | `RegisterEvent` | `"COMBAT_RATING_UPDATE"` |
| [CharacterInfo/StatsEra.lua:510](../../CharacterInfo/StatsEra.lua#L510) | `RegisterEvent` | `"VARIABLES_LOADED"` |
| [CharacterInfo/StatsProgression.lua:870](../../CharacterInfo/StatsProgression.lua#L870) | `RegisterEvent` | `"ADDON_LOADED"` |
| [CharacterInfo/StatsProgression.lua:871](../../CharacterInfo/StatsProgression.lua#L871) | `RegisterEvent` | `"PLAYER_LOGOUT"` |
| [CharacterInfo/StatsProgression.lua:872](../../CharacterInfo/StatsProgression.lua#L872) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [CharacterInfo/StatsProgression.lua:923](../../CharacterInfo/StatsProgression.lua#L923) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [CharacterInfo/StatsProgression.lua:926](../../CharacterInfo/StatsProgression.lua#L926) | `RegisterUnitEvent` | `"UNIT_AURA", "player"` |
| [CharacterInfo/StatsProgression.lua:929](../../CharacterInfo/StatsProgression.lua#L929) | `RegisterEvent` | `"UNIT_AURA"` |
| [CharacterInfo/StatsProgression.lua:932](../../CharacterInfo/StatsProgression.lua#L932) | `RegisterEvent` | `"PLAYER_DAMAGE_DONE_MODS"` |
| [CharacterInfo/StatsProgression.lua:933](../../CharacterInfo/StatsProgression.lua#L933) | `RegisterEvent` | `"SKILL_LINES_CHANGED"` |
| [CharacterInfo/StatsProgression.lua:934](../../CharacterInfo/StatsProgression.lua#L934) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [CharacterInfo/StatsProgression.lua:935](../../CharacterInfo/StatsProgression.lua#L935) | `RegisterEvent` | `"UNIT_DAMAGE"` |
| [CharacterInfo/StatsProgression.lua:936](../../CharacterInfo/StatsProgression.lua#L936) | `RegisterEvent` | `"UNIT_ATTACK_SPEED"` |
| [CharacterInfo/StatsProgression.lua:937](../../CharacterInfo/StatsProgression.lua#L937) | `RegisterEvent` | `"UNIT_RANGEDDAMAGE"` |
| [CharacterInfo/StatsProgression.lua:938](../../CharacterInfo/StatsProgression.lua#L938) | `RegisterEvent` | `"UNIT_ATTACK"` |
| [CharacterInfo/StatsProgression.lua:939](../../CharacterInfo/StatsProgression.lua#L939) | `RegisterEvent` | `"UNIT_RESISTANCES"` |
| [CharacterInfo/StatsProgression.lua:940](../../CharacterInfo/StatsProgression.lua#L940) | `RegisterEvent` | `"UNIT_STATS"` |
| [CharacterInfo/StatsProgression.lua:941](../../CharacterInfo/StatsProgression.lua#L941) | `RegisterEvent` | `"UNIT_MAXHEALTH"` |
| [CharacterInfo/StatsProgression.lua:942](../../CharacterInfo/StatsProgression.lua#L942) | `RegisterEvent` | `"UNIT_ATTACK_POWER"` |
| [CharacterInfo/StatsProgression.lua:943](../../CharacterInfo/StatsProgression.lua#L943) | `RegisterEvent` | `"UNIT_RANGED_ATTACK_POWER"` |
| [CharacterInfo/StatsProgression.lua:944](../../CharacterInfo/StatsProgression.lua#L944) | `RegisterEvent` | `"COMBAT_RATING_UPDATE"` |
| [CharacterInfo/StatsProgression.lua:945](../../CharacterInfo/StatsProgression.lua#L945) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [CharacterInfo/StatsProgression.lua:946](../../CharacterInfo/StatsProgression.lua#L946) | `RegisterEvent` | `"VARIABLES_LOADED"` |
| [CharacterInfo/TacoTip.lua:64](../../CharacterInfo/TacoTip.lua#L64) | `RegisterEvent` | `"ADDON_LOADED"` |
| [CharacterInfo/TacoTip.lua:65](../../CharacterInfo/TacoTip.lua#L65) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ConsoleportCompat/Loader.lua:48](../../ConsoleportCompat/Loader.lua#L48) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ConsoleportCompat/Loader.lua:49](../../ConsoleportCompat/Loader.lua#L49) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ConsoleportCompat/Loader.lua:50](../../ConsoleportCompat/Loader.lua#L50) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/API/Container.lua:318](../../Core/API/Container.lua#L318) | `RegisterEvent` | `event` |
| [Core/BorderJunctions.lua:6334](../../Core/BorderJunctions.lua#L6334) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/BorderJunctions.lua:6335](../../Core/BorderJunctions.lua#L6335) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Core/BorderJunctions.lua:6336](../../Core/BorderJunctions.lua#L6336) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [Core/BorderJunctions.lua:6337](../../Core/BorderJunctions.lua#L6337) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [Core/ButtonFX/Overlay.lua:1891](../../Core/ButtonFX/Overlay.lua#L1891) | `RegisterEvent` | `"GLOBAL_MOUSE_UP"` |
| [Core/ButtonFX/Overlay.lua:2137](../../Core/ButtonFX/Overlay.lua#L2137) | `RegisterEvent` | `"GLOBAL_MOUSE_UP"` |
| [Core/Capabilities.lua:158](../../Core/Capabilities.lua#L158) | `RegisterEvent` | `"COMBAT_LOG_EVENT_UNFILTERED"` |
| [Core/Capabilities.lua:195](../../Core/Capabilities.lua#L195) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_RETICLE_TARGET", "player"` |
| [Core/Capabilities.lua:198](../../Core/Capabilities.lua#L198) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_RETICLE_CLEAR", "player"` |
| [Core/Capabilities.lua:526](../../Core/Capabilities.lua#L526) | `RegisterUnitEvent` | `"UNIT_HEALTH", "focus"` |
| [Core/Client_Camelot.lua:171](../../Core/Client_Camelot.lua#L171) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Core/Engine/Combat.lua:231](../../Core/Engine/Combat.lua#L231) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/Engine/Context.lua:283](../../Core/Engine/Context.lua#L283) | `Subscribe` | `fn` |
| [Core/Engine/Context.lua:566](../../Core/Engine/Context.lua#L566) | `RegisterEvent` | `"UPDATE_MOUSEOVER_UNIT"` |
| [Core/Engine/Context.lua:567](../../Core/Engine/Context.lua#L567) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [Core/Engine/Context.lua:568](../../Core/Engine/Context.lua#L568) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/Engine/Context.lua:569](../../Core/Engine/Context.lua#L569) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Core/Engine/Modifier.lua:94](../../Core/Engine/Modifier.lua#L94) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [Core/Engine/Restricted.lua:359](../../Core/Engine/Restricted.lua#L359) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [Core/Engine/Restricted.lua:360](../../Core/Engine/Restricted.lua#L360) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [Core/Engine/Restricted.lua:361](../../Core/Engine/Restricted.lua#L361) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Core/Engine/Restricted.lua:362](../../Core/Engine/Restricted.lua#L362) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/Engine/Restricted.lua:363](../../Core/Engine/Restricted.lua#L363) | `RegisterEvent` | `"UNIT_PET"` |
| [Core/Engine/Restricted.lua:364](../../Core/Engine/Restricted.lua#L364) | `RegisterEvent` | `"UNIT_TARGET"` |
| [Core/Engine/Restricted.lua:365](../../Core/Engine/Restricted.lua#L365) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [Core/Engine/Restricted.lua:366](../../Core/Engine/Restricted.lua#L366) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [Core/Engine/Restricted.lua:367](../../Core/Engine/Restricted.lua#L367) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [Core/Engine/Restricted.lua:368](../../Core/Engine/Restricted.lua#L368) | `RegisterEvent` | `"ACTIONBAR_PAGE_CHANGED"` |
| [Core/Engine/Restricted.lua:369](../../Core/Engine/Restricted.lua#L369) | `RegisterEvent` | `"UPDATE_BONUS_ACTIONBAR"` |
| [Core/Engine/Restricted.lua:370](../../Core/Engine/Restricted.lua#L370) | `RegisterEvent` | `"UPDATE_STEALTH"` |
| [Core/Flux.lua:173](../../Core/Flux.lua#L173) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Core/Flux.lua:174](../../Core/Flux.lua#L174) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Core/Flux.lua:175](../../Core/Flux.lua#L175) | `RegisterEvent` | `"VARIABLES_LOADED"` |
| [Core/Flux.lua:176](../../Core/Flux.lua#L176) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Core/Flux.lua:203](../../Core/Flux.lua#L203) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/FluxAPI/Auras.lua:396](../../Core/FluxAPI/Auras.lua#L396) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Core/FluxAPI/Capabilities.lua:59](../../Core/FluxAPI/Capabilities.lua#L59) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_RETICLE_TARGET", "player"` |
| [Core/FluxAPI/Capabilities.lua:62](../../Core/FluxAPI/Capabilities.lua#L62) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_RETICLE_CLEAR", "player"` |
| [Core/FluxAPI/Capabilities.lua:321](../../Core/FluxAPI/Capabilities.lua#L321) | `RegisterUnitEvent` | `"UNIT_HEALTH", "focus"` |
| [Core/FluxAPI/FluxAPI_Boot.lua:12](../../Core/FluxAPI/FluxAPI_Boot.lua#L12) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Core/FluxAPI/UI.lua:503](../../Core/FluxAPI/UI.lua#L503) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Core/FluxAPI/UI.lua:504](../../Core/FluxAPI/UI.lua#L504) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Core/FluxAPI/UI.lua:1347](../../Core/FluxAPI/UI.lua#L1347) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Core/FluxAPI/UI.lua:1348](../../Core/FluxAPI/UI.lua#L1348) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Core/FluxAPI/UI.lua:1349](../../Core/FluxAPI/UI.lua#L1349) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Core/FluxAPI/UI.lua:1350](../../Core/FluxAPI/UI.lua#L1350) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [Core/FluxAPI/UI.lua:1351](../../Core/FluxAPI/UI.lua#L1351) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [Core/FluxAPI/UI.lua:1352](../../Core/FluxAPI/UI.lua#L1352) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [Core/FluxAPI/UI.lua:1353](../../Core/FluxAPI/UI.lua#L1353) | `RegisterUnitEvent` | `"UNIT_MAXPOWER", "player"` |
| [Core/SecureClickProxy.lua:227](../../Core/SecureClickProxy.lua#L227) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Core/Slash.lua:158](../../Core/Slash.lua#L158) | `RegisterEvent` | `"UNIT_SPELLCAST_SENT"` |
| [Core/Slash.lua:159](../../Core/Slash.lua#L159) | `RegisterEvent` | `"UNIT_SPELLCAST_SUCCEEDED"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua:337](../../ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua#L337) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua:338](../../ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua#L338) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua:339](../../ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua#L339) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua:340](../../ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua#L340) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua:341](../../ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua#L341) | `RegisterEvent` | `"UPDATE_INVENTORY_DURABILITY"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua:219](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L219) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua:220](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L220) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua:253](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L253) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua:235](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L235) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua:236](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L236) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua:275](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L275) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/CombatGrid/GridManager.lua:342](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L342) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/CombatGrid/GridManager.lua:343](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L343) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/CombatGrid/GridManager.lua:344](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L344) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:2022](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2022) | `RegisterEvent` | `"TRADE_SKILL_SHOW"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:2834](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2834) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:2835](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2835) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:2836](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2836) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:2837](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2837) | `RegisterEvent` | `"BAG_UPDATE_COOLDOWN"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:3795](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3795) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:3796](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3796) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/Engine/ConsumableBind.lua:3797](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3797) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/ExtraButtons/Buttons.lua:122](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L122) | `RegisterEvent` | `"CURSOR_CHANGED"` |
| [ExtraButtonSystem/ExtraButtons/UI.lua:579](../../ExtraButtonSystem/ExtraButtons/UI.lua#L579) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/ExtraButtons/UI.lua:758](../../ExtraButtonSystem/ExtraButtons/UI.lua#L758) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ExtraButtonSystem/ExtraButtons/UI.lua:759](../../ExtraButtonSystem/ExtraButtons/UI.lua#L759) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ExtraButtonSystem/ExtraButtons/UI.lua:760](../../ExtraButtonSystem/ExtraButtons/UI.lua#L760) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:1486](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1486) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:1487](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1487) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6391](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6391) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6392](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6392) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6394](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6394) | `RegisterUnitEvent` | `"UNIT_AURA", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6397](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6397) | `RegisterEvent` | `"UNIT_AURA"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6401](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6401) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6404](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6404) | `RegisterEvent` | `"UNIT_SPELLCAST_SUCCEEDED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6407](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6407) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6408](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6408) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6410](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6410) | `RegisterEvent` | `"PLAYER_DEAD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6411](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6411) | `RegisterEvent` | `"PLAYER_ALIVE"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6412](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6412) | `RegisterEvent` | `"PLAYER_UNGHOST"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6413](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6413) | `RegisterEvent` | `"SPELL_UPDATE_COOLDOWN"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6414](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6414) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6415](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6415) | `RegisterEvent` | `"WEAPON_ENCHANT_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6417](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6417) | `RegisterUnitEvent` | `"UNIT_INVENTORY_CHANGED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua:6420](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6420) | `RegisterEvent` | `"UNIT_INVENTORY_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua:1164](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1164) | `RegisterEvent` | `"SPELL_UPDATE_COOLDOWN"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua:1165](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1165) | `RegisterEvent` | `"ACTIONBAR_SLOT_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua:1199](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1199) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua:1200](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1200) | `RegisterUnitEvent` | `"UNIT_AURA", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua:550](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L550) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua:551](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L551) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua:561](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L561) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2130](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2130) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2131](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2131) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2132](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2132) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2133](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2133) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2134](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2134) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_START", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2135](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2135) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_STOP", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2136](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2136) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2137](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2137) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_INTERRUPTED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2138](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2138) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_FAILED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2140](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2140) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SENT", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua:2143](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2143) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_CHANNEL_START", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3317](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3317) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3318](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3318) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3319](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3319) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3320](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3320) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3322](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3322) | `RegisterEvent` | `"PLAYER_LEAVING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3323](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3323) | `RegisterEvent` | `"PLAYER_CONTROL_LOST"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3324](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3324) | `RegisterEvent` | `"PLAYER_CONTROL_GAINED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3325](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3325) | `RegisterEvent` | `"PLAYER_DEAD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3326](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3326) | `RegisterEvent` | `"PLAYER_ALIVE"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3327](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3327) | `RegisterEvent` | `"PLAYER_UNGHOST"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3336](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3336) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3340](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3340) | `RegisterEvent` | `"SKILL_LINES_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3343](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3343) | `RegisterEvent` | `"SKILL_LINES_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3348](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3348) | `RegisterEvent` | `"MOUNT_JOURNAL_USABILITY_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3349](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3349) | `RegisterEvent` | `"NEW_MOUNT_ADDED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3352](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3352) | `RegisterEvent` | `"COLLECTIONS_UPDATED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3354](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3354) | `RegisterEvent` | `"COLLECTIONS_UPDATED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3357](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3357) | `RegisterEvent` | `"COMPANION_LEARNED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3361](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3361) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_START", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3362](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3362) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_STOP", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3363](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3363) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3364](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3364) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_INTERRUPTED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3365](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3365) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_FAILED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua:3366](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3366) | `RegisterEvent` | `"PLAYER_MOUNT_DISPLAY_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua:816](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L816) | `RegisterEvent` | `"ITEM_DATA_LOAD_RESULT"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua:817](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L817) | `RegisterEvent` | `"GET_ITEM_INFO_RECEIVED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2890](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2890) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2891](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2891) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2899](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2899) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2902](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2902) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_START", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2903](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2903) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2904](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2904) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_STOP", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2905](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2905) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_INTERRUPTED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua:2906](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2906) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_FAILED", "player"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua:179](../../ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua#L179) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua:180](../../ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua#L180) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua:213](../../ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua#L213) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua:390](../../ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua#L390) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua:797](../../ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua#L797) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua:798](../../ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua#L798) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua:1130](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L1130) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua:1147](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L1147) | `RegisterEvent` | `"ADDON_LOADED"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua:1148](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L1148) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua:1149](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L1149) | `RegisterEvent` | `"NEW_MOUNT_ADDED"` |
| [ExtraButtonSystem/NonCombatGrid/GridInit.lua:142](../../ExtraButtonSystem/NonCombatGrid/GridInit.lua#L142) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/GridInit.lua:143](../../ExtraButtonSystem/NonCombatGrid/GridInit.lua#L143) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua:832](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L832) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1184](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1184) | `RegisterEvent` | `"CURSOR_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1185](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1185) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1186](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1186) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1187](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1187) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1189](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1189) | `RegisterEvent` | `"TRANSMOG_OUTFITS_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1190](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1190) | `RegisterEvent` | `"TRANSMOG_DISPLAYED_OUTFIT_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1194](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1194) | `RegisterEvent` | `"SPELL_UPDATE_CHARGES"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1199](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1199) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1201](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1201) | `RegisterEvent` | `"BAG_UPDATE_COOLDOWN"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1202](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1202) | `RegisterEvent` | `"CURRENT_SPELL_CAST_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1203](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1203) | `RegisterEvent` | `"ACTIONBAR_UPDATE_STATE"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1204](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1204) | `RegisterEvent` | `"COMPANION_UPDATE"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1206](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1206) | `RegisterEvent` | `"PET_JOURNAL_LIST_UPDATE"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1208](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1208) | `RegisterEvent` | `"PLAYER_MOUNT_DISPLAY_CHANGED"` |
| [ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua:1210](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1210) | `RegisterUnitEvent` | `"UNIT_PET", "player"` |
| [ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua:626](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L626) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/Shared/HotkeyUtil.lua:442](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L442) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/Shared/HotkeyUtil.lua:443](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L443) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [ExtraButtonSystem/Shared/HotkeyUtil.lua:444](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L444) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua:872](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L872) | `RegisterEvent` | `"GLOBAL_MOUSE_UP"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua:873](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L873) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:153](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L153) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:154](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L154) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:155](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L155) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:156](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L156) | `RegisterEvent` | `"ACTIONBAR_UPDATE_COOLDOWN"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:157](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L157) | `RegisterEvent` | `"BAG_UPDATE_COOLDOWN"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:158](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L158) | `RegisterEvent` | `"SPELL_UPDATE_USABLE"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:159](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L159) | `RegisterEvent` | `"ACTIONBAR_UPDATE_STATE"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:160](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L160) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:161](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L161) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:162](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L162) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:163](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L163) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:164](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L164) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:168](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L168) | `RegisterEvent` | `"PET_BATTLE_OPENING_START"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:169](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L169) | `RegisterEvent` | `"PET_BATTLE_CLOSE"` |
| [ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua:378](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L378) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [FluxBorder.lua:33](../../FluxBorder.lua#L33) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [FluxDefaultSettings.lua:56](../../FluxDefaultSettings.lua#L56) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [FluxDefaultSettings.lua:57](../../FluxDefaultSettings.lua#L57) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [FluxDefaultSettings.lua:58](../../FluxDefaultSettings.lua#L58) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [FluxDefaultSettings.lua:59](../../FluxDefaultSettings.lua#L59) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [FluxDefaultSettings.lua:79](../../FluxDefaultSettings.lua#L79) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [FluxDefaultSettings.lua:1306](../../FluxDefaultSettings.lua#L1306) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [FluxDefaultSettings.lua:3024](../../FluxDefaultSettings.lua#L3024) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [FluxDefaultSettings.lua:3025](../../FluxDefaultSettings.lua#L3025) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [FluxDefaultSettings.lua:3026](../../FluxDefaultSettings.lua#L3026) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [FluxDefaultSettings.lua:3028](../../FluxDefaultSettings.lua#L3028) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [FluxDefaultSettings.lua:3031](../../FluxDefaultSettings.lua#L3031) | `RegisterEvent` | `"COMPACT_UNIT_FRAME_PROFILES_LOADED"` |
| [Inventory/Builtin/FluxClassicCombinedBag.lua:1165](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L1165) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Inventory/Builtin/FluxClassicCombinedBag.lua:2425](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2425) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Builtin/FluxClassicCombinedBag.lua:2426](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2426) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Inventory/Builtin/FluxClassicCombinedBag.lua:2427](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2427) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Inventory/Builtin/FluxClassicCombinedBag.lua:2428](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2428) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Inventory/Builtin/FluxClassicCombinedBag.lua:2429](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2429) | `RegisterEvent` | `"CURSOR_CHANGED"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:500](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L500) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:501](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L501) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:502](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L502) | `RegisterEvent` | `"BANKFRAME_OPENED"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:503](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L503) | `RegisterEvent` | `"BANKFRAME_CLOSED"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:504](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L504) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:505](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L505) | `RegisterEvent` | `"PLAYERBANKSLOTS_CHANGED"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:506](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L506) | `RegisterEvent` | `"PLAYERBANKBAGSLOTS_CHANGED"` |
| [Inventory/Builtin/FluxClassicCombinedBank.lua:507](../../Inventory/Builtin/FluxClassicCombinedBank.lua#L507) | `RegisterEvent` | `"PLAYER_MONEY"` |
| [Inventory/Builtin/Mail.lua:462](../../Inventory/Builtin/Mail.lua#L462) | `RegisterEvent` | `"MAIL_SEND_SUCCESS"` |
| [Inventory/Builtin/Mail.lua:463](../../Inventory/Builtin/Mail.lua#L463) | `RegisterEvent` | `"MAIL_FAILED"` |
| [Inventory/Builtin/Mail.lua:489](../../Inventory/Builtin/Mail.lua#L489) | `RegisterEvent` | `"MAIL_SUCCESS"` |
| [Inventory/Builtin/Mail.lua:490](../../Inventory/Builtin/Mail.lua#L490) | `RegisterEvent` | `"MAIL_FAILED"` |
| [Inventory/CreateSpells.lua:441](../../Inventory/CreateSpells.lua#L441) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Inventory/CreateSpells.lua:457](../../Inventory/CreateSpells.lua#L457) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:651](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L651) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:652](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L652) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:653](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L653) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:654](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L654) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:655](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L655) | `RegisterEvent` | `"SKILL_LINES_CHANGED"` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:658](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L658) | `RegisterEvent` | `event` |
| [Inventory/FluxConsumableBest/FluxConsumableBest.lua:753](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L753) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [Inventory/FluxItemClass.lua:743](../../Inventory/FluxItemClass.lua#L743) | `RegisterEvent` | `"ITEM_DATA_LOAD_RESULT"` |
| [Inventory/FluxItemClass.lua:744](../../Inventory/FluxItemClass.lua#L744) | `RegisterEvent` | `"GET_ITEM_INFO_RECEIVED"` |
| [Inventory/Init.lua:322](../../Inventory/Init.lua#L322) | `RegisterEvent` | `"ITEM_DATA_LOAD_RESULT"` |
| [Inventory/Restock/Auction/FluxAuctionRestockUI.lua:616](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L616) | `Subscribe` | `"auction-restock-view", function(_, reason) if reason ~= "inventory" and f:IsShown() then A.SettingsChanged() end end` |
| [Inventory/Restock/Bank/FluxBankRestock.lua:517](../../Inventory/Restock/Bank/FluxBankRestock.lua#L517) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Inventory/Restock/Bank/FluxBankRestock.lua:518](../../Inventory/Restock/Bank/FluxBankRestock.lua#L518) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Inventory/Restock/Bank/FluxBankRestock.lua:519](../../Inventory/Restock/Bank/FluxBankRestock.lua#L519) | `RegisterEvent` | `"ITEM_UNLOCKED"` |
| [Inventory/Restock/Bank/FluxBankRestock.lua:520](../../Inventory/Restock/Bank/FluxBankRestock.lua#L520) | `RegisterEvent` | `"PLAYERBANKBAGSLOTS_CHANGED"` |
| [Inventory/Restock/Bank/FluxBankRestock.lua:2394](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2394) | `RegisterEvent` | `"UI_ERROR_MESSAGE"` |
| [Inventory/Restock/Bank/FluxBankRestockButton.lua:448](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L448) | `Subscribe` | `"FluxBankRestockButton.queue", function() if btn:IsShown() then Button.Refresh() end end` |
| [Inventory/Restock/Core/FluxRestockList.lua:1758](../../Inventory/Restock/Core/FluxRestockList.lua#L1758) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Inventory/Restock/Core/FluxRestockList.lua:1775](../../Inventory/Restock/Core/FluxRestockList.lua#L1775) | `Subscribe` | `"FluxUIOwnerTargets", function(_, reason) if reason == "inventory" then return end FV.InvalidateRestockOptionsPanelCache() Registry.InvalidateBankTargetsCache() local bank = _G.FluxBankRestock if bank and bank.InvalidateCanRunCache then bank.InvalidateCanRunC…` |
| [Inventory/Restock/Core/FluxRestockPolicy.lua:85](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L85) | `Subscribe` | `key, callback` |
| [Inventory/Restock/Core/FluxRestockPolicy.lua:636](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L636) | `Subscribe` | `"actions:" .. surface, function() dropdown:SetShown(Policy.IsPlannerRegistered()) end` |
| [Inventory/Restock/Core/FluxRestockPolicy.lua:758](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L758) | `Subscribe` | `"FluxLogisticsManagedDemand", function(_, reason) if reason == "coverage" then return end if not CanRunManagedRestock() then managedPass = nil return end local mode = Policy.GetMode() if not managedPass or managedPass.mode ~= mode then managedPass = { mode = …` |
| [Inventory/Restock/Core/FluxRestockSettings.lua:232](../../Inventory/Restock/Core/FluxRestockSettings.lua#L232) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Restock/Junk/FluxJunk.lua:1741](../../Inventory/Restock/Junk/FluxJunk.lua#L1741) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Inventory/Restock/Junk/FluxJunk.lua:1742](../../Inventory/Restock/Junk/FluxJunk.lua#L1742) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [Inventory/Restock/Junk/FluxJunkOverlay.lua:1881](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1881) | `RegisterEvent` | `ev` |
| [Inventory/Restock/Junk/FluxJunkOverlay.lua:1965](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1965) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Inventory/Restock/Junk/FluxJunkOverlay.lua:1966](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1966) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Inventory/Restock/Junk/FluxJunkOverlay.lua:1967](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1967) | `RegisterEvent` | `"MERCHANT_SHOW"` |
| [Inventory/Restock/Junk/FluxJunkOverlay.lua:1968](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1968) | `RegisterEvent` | `"MERCHANT_CLOSED"` |
| [Inventory/Restock/Junk/FluxVendorJunkPanel.lua:714](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L714) | `RegisterEvent` | `"ITEM_DATA_LOAD_RESULT"` |
| [Inventory/Restock/Junk/FluxVendorJunkPanel.lua:760](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L760) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua:156](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L156) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Restock/Vendor/FluxAlreadyKnown.lua:496](../../Inventory/Restock/Vendor/FluxAlreadyKnown.lua#L496) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Restock/Vendor/FluxAlreadyKnown.lua:497](../../Inventory/Restock/Vendor/FluxAlreadyKnown.lua#L497) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua:574](../../Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua#L574) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua:94](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L94) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua:1950](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1950) | `Subscribe` | `"vendor-queued-restock-button", function(_, reason) if MerchantFrame and MerchantFrame:IsShown() and (reason == "coverage" or reason == "merchant" or not reason) then uiState.restockSettingsDirty = true ScheduleMerchantUpdate("data") end end` |
| [Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua:3486](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3486) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua:3487](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3487) | `RegisterEvent` | `"MERCHANT_SHOW"` |
| [Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua:3488](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3488) | `RegisterEvent` | `"MERCHANT_CLOSED"` |
| [Inventory/Restock/Vendor/FluxVendorBuy.lua:1907](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1907) | `RegisterEvent` | `"MERCHANT_SHOW"` |
| [Inventory/Restock/Vendor/FluxVendorBuy.lua:1908](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1908) | `RegisterEvent` | `"MERCHANT_UPDATE"` |
| [Inventory/Restock/Vendor/FluxVendorBuy.lua:1909](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1909) | `RegisterEvent` | `"MERCHANT_CLOSED"` |
| [Inventory/Restock/Vendor/FluxVendorBuy.lua:1910](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1910) | `RegisterEvent` | `"UI_ERROR_MESSAGE"` |
| [Inventory/Restock/Vendor/FluxVendorBuy.lua:1918](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1918) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Inventory/Restock/Vendor/FluxVendorRestockPanel.lua:1089](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L1089) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Inventory/Restock/Vendor/FluxVendorRestockPanel.lua:1210](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L1210) | `Subscribe` | `"vendor-restock-view", function(_, reason) if reason ~= "inventory" then Panel.InvalidateListCache() end if panelFrame:IsShown() then ScheduleRefreshList() end end` |
| [Inventory/Restock/Vendor/FluxVendorRestockPanel.lua:1286](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L1286) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Layout/UnifiedBorder.lua:909](../../Layout/UnifiedBorder.lua#L909) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Layout/UnifiedBorder.lua:910](../../Layout/UnifiedBorder.lua#L910) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Layout/UnifiedBorder.lua:911](../../Layout/UnifiedBorder.lua#L911) | `RegisterEvent` | `"ACTIONBAR_SLOT_CHANGED"` |
| [Layout/UnifiedBorder.lua:912](../../Layout/UnifiedBorder.lua#L912) | `RegisterEvent` | `"CURSOR_CHANGED"` |
| [Mail/CategoryAttach.lua:170](../../Mail/CategoryAttach.lua#L170) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/CategoryAttach.lua:171](../../Mail/CategoryAttach.lua#L171) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/Contacts.lua:278](../../Mail/Contacts.lua#L278) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Mail/Contacts.lua:279](../../Mail/Contacts.lua#L279) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/Contacts.lua:280](../../Mail/Contacts.lua#L280) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/Contacts.lua:281](../../Mail/Contacts.lua#L281) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/Contacts.lua:282](../../Mail/Contacts.lua#L282) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [Mail/Contacts.lua:283](../../Mail/Contacts.lua#L283) | `RegisterEvent` | `"MAIL_SEND_SUCCESS"` |
| [Mail/Contacts.lua:284](../../Mail/Contacts.lua#L284) | `RegisterEvent` | `"MAIL_FAILED"` |
| [Mail/Conveniences.lua:191](../../Mail/Conveniences.lua#L191) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/Conveniences.lua:192](../../Mail/Conveniences.lua#L192) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/Conveniences.lua:193](../../Mail/Conveniences.lua#L193) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/Conveniences.lua:194](../../Mail/Conveniences.lua#L194) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [Mail/Conveniences.lua:195](../../Mail/Conveniences.lua#L195) | `RegisterEvent` | `"MAIL_INBOX_UPDATE"` |
| [Mail/Conveniences.lua:196](../../Mail/Conveniences.lua#L196) | `RegisterEvent` | `"MAIL_SEND_SUCCESS"` |
| [Mail/Conveniences.lua:197](../../Mail/Conveniences.lua#L197) | `RegisterEvent` | `"PLAYER_LEAVING_WORLD"` |
| [Mail/DoNotWant.lua:101](../../Mail/DoNotWant.lua#L101) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/DoNotWant.lua:102](../../Mail/DoNotWant.lua#L102) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/DoNotWant.lua:103](../../Mail/DoNotWant.lua#L103) | `RegisterEvent` | `"MAIL_INBOX_UPDATE"` |
| [Mail/DoNotWant.lua:104](../../Mail/DoNotWant.lua#L104) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/DoNotWant.lua:105](../../Mail/DoNotWant.lua#L105) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [Mail/OpenAll.lua:130](../../Mail/OpenAll.lua#L130) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/OpenAll.lua:131](../../Mail/OpenAll.lua#L131) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/OpenAll.lua:132](../../Mail/OpenAll.lua#L132) | `RegisterEvent` | `"MAIL_INBOX_UPDATE"` |
| [Mail/OpenAll.lua:133](../../Mail/OpenAll.lua#L133) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/OpenAll.lua:134](../../Mail/OpenAll.lua#L134) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [Mail/QuickAttach.lua:73](../../Mail/QuickAttach.lua#L73) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/QuickAttach.lua:74](../../Mail/QuickAttach.lua#L74) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/QuickAttach.lua:75](../../Mail/QuickAttach.lua#L75) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/QuickAttach.lua:76](../../Mail/QuickAttach.lua#L76) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [Mail/QuickAttach.lua:77](../../Mail/QuickAttach.lua#L77) | `RegisterEvent` | `"PLAYER_LEAVING_WORLD"` |
| [Mail/Restock.lua:289](../../Mail/Restock.lua#L289) | `RegisterEvent` | `event` |
| [Mail/Select.lua:470](../../Mail/Select.lua#L470) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/Select.lua:471](../../Mail/Select.lua#L471) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/Select.lua:472](../../Mail/Select.lua#L472) | `RegisterEvent` | `"MAIL_INBOX_UPDATE"` |
| [Mail/Select.lua:473](../../Mail/Select.lua#L473) | `RegisterEvent` | `"MAIL_FAILED"` |
| [Mail/Select.lua:474](../../Mail/Select.lua#L474) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/Select.lua:475](../../Mail/Select.lua#L475) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [Mail/Select.lua:476](../../Mail/Select.lua#L476) | `RegisterEvent` | `"PLAYER_LEAVING_WORLD"` |
| [Mail/Settings.lua:334](../../Mail/Settings.lua#L334) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/Settings.lua:335](../../Mail/Settings.lua#L335) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/TradeBlock.lua:30](../../Mail/TradeBlock.lua#L30) | `RegisterEvent` | `"MAIL_SHOW"` |
| [Mail/TradeBlock.lua:31](../../Mail/TradeBlock.lua#L31) | `RegisterEvent` | `"MAIL_CLOSED"` |
| [Mail/TradeBlock.lua:32](../../Mail/TradeBlock.lua#L32) | `RegisterEvent` | `"PLAYER_LEAVING_WORLD"` |
| [Mail/TradeBlock.lua:33](../../Mail/TradeBlock.lua#L33) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_SHOW"` |
| [Mail/TradeBlock.lua:34](../../Mail/TradeBlock.lua#L34) | `RegisterEvent` | `"PLAYER_INTERACTION_MANAGER_FRAME_HIDE"` |
| [MicroMenu/FluxAddonMicroButton.lua:103](../../MicroMenu/FluxAddonMicroButton.lua#L103) | `RegisterEvent` | `"PLAYER_STARTED_MOVING"` |
| [MicroMenu/FluxAddonMicroButton.lua:638](../../MicroMenu/FluxAddonMicroButton.lua#L638) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxAddonMicroButton.lua:639](../../MicroMenu/FluxAddonMicroButton.lua#L639) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [MicroMenu/FluxBagMicroButton.lua:160](../../MicroMenu/FluxBagMicroButton.lua#L160) | `RegisterEvent` | `"PLAYER_STARTED_MOVING"` |
| [MicroMenu/FluxBagMicroButton.lua:503](../../MicroMenu/FluxBagMicroButton.lua#L503) | `RegisterEvent` | `"ADDON_LOADED"` |
| [MicroMenu/FluxBagMicroButton.lua:742](../../MicroMenu/FluxBagMicroButton.lua#L742) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxBagMicroButton.lua:746](../../MicroMenu/FluxBagMicroButton.lua#L746) | `RegisterEvent` | `"BAG_UPDATE"` |
| [MicroMenu/FluxBagMicroButton.lua:747](../../MicroMenu/FluxBagMicroButton.lua#L747) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [MicroMenu/FluxCombinedBagHeader.lua:1079](../../MicroMenu/FluxCombinedBagHeader.lua#L1079) | `RegisterEvent` | `"ADDON_LOADED"` |
| [MicroMenu/FluxCombinedBagHeader.lua:1080](../../MicroMenu/FluxCombinedBagHeader.lua#L1080) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxCombinedBagHeader.lua:1081](../../MicroMenu/FluxCombinedBagHeader.lua#L1081) | `RegisterEvent` | `"BAG_UPDATE"` |
| [MicroMenu/FluxCombinedBagHeader.lua:1082](../../MicroMenu/FluxCombinedBagHeader.lua#L1082) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [MicroMenu/FluxLFGMicroButton.lua:153](../../MicroMenu/FluxLFGMicroButton.lua#L153) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxLFGMicroButton.lua:154](../../MicroMenu/FluxLFGMicroButton.lua#L154) | `RegisterEvent` | `"ADDON_LOADED"` |
| [MicroMenu/FluxLFGMicroButton.lua:422](../../MicroMenu/FluxLFGMicroButton.lua#L422) | `RegisterEvent` | `"LFG_LIST_ACTIVE_ENTRY_UPDATE"` |
| [MicroMenu/FluxLFGMicroButton.lua:423](../../MicroMenu/FluxLFGMicroButton.lua#L423) | `RegisterEvent` | `"LFG_LIST_APPLICANT_UPDATED"` |
| [MicroMenu/FluxLFGMicroButton.lua:424](../../MicroMenu/FluxLFGMicroButton.lua#L424) | `RegisterEvent` | `"LFG_UPDATE"` |
| [MicroMenu/FluxLFGMicroButton.lua:425](../../MicroMenu/FluxLFGMicroButton.lua#L425) | `RegisterEvent` | `"LFG_QUEUE_STATUS_UPDATE"` |
| [MicroMenu/FluxLFGMicroButton.lua:426](../../MicroMenu/FluxLFGMicroButton.lua#L426) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxLFGMicroButton.lua:427](../../MicroMenu/FluxLFGMicroButton.lua#L427) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [MicroMenu/FluxLFGMicroButton.lua:465](../../MicroMenu/FluxLFGMicroButton.lua#L465) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [MicroMenu/FluxLFGMicroButton.lua:466](../../MicroMenu/FluxLFGMicroButton.lua#L466) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxMicroMenu.lua:435](../../MicroMenu/FluxMicroMenu.lua#L435) | `RegisterEvent` | `"UNIT_PORTRAIT_UPDATE"` |
| [MicroMenu/FluxMicroMenu.lua:436](../../MicroMenu/FluxMicroMenu.lua#L436) | `RegisterEvent` | `"PORTRAITS_UPDATED"` |
| [MicroMenu/FluxMicroMenu.lua:437](../../MicroMenu/FluxMicroMenu.lua#L437) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxMicroMenu.lua:3110](../../MicroMenu/FluxMicroMenu.lua#L3110) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [MicroMenu/FluxMicroMenu.lua:3111](../../MicroMenu/FluxMicroMenu.lua#L3111) | `RegisterEvent` | `"ADDON_LOADED"` |
| [MicroMenu/FluxMicroMenu.lua:3112](../../MicroMenu/FluxMicroMenu.lua#L3112) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [MicroMenu/FluxMicroMenu.lua:3113](../../MicroMenu/FluxMicroMenu.lua#L3113) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [MicroMenu/FluxMicroMenu.lua:3114](../../MicroMenu/FluxMicroMenu.lua#L3114) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxMicroMenu.lua:3115](../../MicroMenu/FluxMicroMenu.lua#L3115) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [MicroMenu/FluxMicroMenu.lua:3116](../../MicroMenu/FluxMicroMenu.lua#L3116) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [MicroMenu/FluxMicroMenuConfigUI.lua:451](../../MicroMenu/FluxMicroMenuConfigUI.lua#L451) | `RegisterEvent` | `"PLAYER_STARTED_MOVING"` |
| [MicroMenu/FluxMinimapToMicro.lua:751](../../MicroMenu/FluxMinimapToMicro.lua#L751) | `RegisterEvent` | `"PLAYER_STARTED_MOVING"` |
| [MicroMenu/FluxMinimapToMicro.lua:1327](../../MicroMenu/FluxMinimapToMicro.lua#L1327) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [MicroMenu/FluxMinimapToMicro.lua:1328](../../MicroMenu/FluxMinimapToMicro.lua#L1328) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxTradeSkillMicro.lua:703](../../MicroMenu/FluxTradeSkillMicro.lua#L703) | `RegisterEvent` | `"PLAYER_STARTED_MOVING"` |
| [MicroMenu/FluxTradeSkillMicro.lua:1076](../../MicroMenu/FluxTradeSkillMicro.lua#L1076) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [MicroMenu/FluxTradeSkillMicro.lua:1077](../../MicroMenu/FluxTradeSkillMicro.lua#L1077) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [MicroMenu/FluxTradeSkillMicro.lua:1078](../../MicroMenu/FluxTradeSkillMicro.lua#L1078) | `RegisterEvent` | `"SKILL_LINES_CHANGED"` |
| [MicroMenu/FluxTradeSkillMicro.lua:1079](../../MicroMenu/FluxTradeSkillMicro.lua#L1079) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [MicroMenu/FluxTradeSkillMicro.lua:1083](../../MicroMenu/FluxTradeSkillMicro.lua#L1083) | `RegisterEvent` | `"LEARNED_SPELL_IN_SKILL_LINE"` |
| [MicroMenu/FluxTradeSkillMicro.lua:1084](../../MicroMenu/FluxTradeSkillMicro.lua#L1084) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [Minimap/FluxBuffDebuffFrames.lua:111](../../Minimap/FluxBuffDebuffFrames.lua#L111) | `RegisterEvent` | `event` |
| [Minimap/FluxMinimap.lua:74](../../Minimap/FluxMinimap.lua#L74) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Minimap/FluxMinimap.lua:75](../../Minimap/FluxMinimap.lua#L75) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Minimap/FluxMinimap.lua:76](../../Minimap/FluxMinimap.lua#L76) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Minimap/FluxMinimap.lua:77](../../Minimap/FluxMinimap.lua#L77) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxMinimap.lua:79](../../Minimap/FluxMinimap.lua#L79) | `RegisterEvent` | `"UPDATE_INSTANCE_INFO"` |
| [Minimap/FluxMinimap.lua:80](../../Minimap/FluxMinimap.lua#L80) | `RegisterEvent` | `"PLAYER_DIFFICULTY_CHANGED"` |
| [Minimap/FluxMinimap.lua:81](../../Minimap/FluxMinimap.lua#L81) | `RegisterEvent` | `"INSTANCE_GROUP_SIZE_CHANGED"` |
| [Minimap/FluxMinimap.lua:82](../../Minimap/FluxMinimap.lua#L82) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [Minimap/FluxMinimap.lua:83](../../Minimap/FluxMinimap.lua#L83) | `RegisterEvent` | `"MINIMAP_UPDATE_TRACKING"` |
| [Minimap/FluxMinimap.lua:85](../../Minimap/FluxMinimap.lua#L85) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [Minimap/FluxMinimap.lua:86](../../Minimap/FluxMinimap.lua#L86) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [Minimap/FluxMinimap.lua:448](../../Minimap/FluxMinimap.lua#L448) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Minimap/FluxMinimap.lua:449](../../Minimap/FluxMinimap.lua#L449) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [Minimap/FluxMinimap.lua:450](../../Minimap/FluxMinimap.lua#L450) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [Minimap/FluxMinimap.lua:452](../../Minimap/FluxMinimap.lua#L452) | `RegisterEvent` | `"EDIT_MODE_LAYOUTS_UPDATED"` |
| [Minimap/FluxMinimap.lua:885](../../Minimap/FluxMinimap.lua#L885) | `RegisterEvent` | `"UPDATE_PENDING_MAIL"` |
| [Minimap/FluxMinimap.lua:886](../../Minimap/FluxMinimap.lua#L886) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Minimap/FluxMinimap.lua:1281](../../Minimap/FluxMinimap.lua#L1281) | `RegisterEvent` | `"UPDATE_BATTLEFIELD_STATUS"` |
| [Minimap/FluxMinimap.lua:1282](../../Minimap/FluxMinimap.lua#L1282) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Minimap/FluxMinimap.lua:1283](../../Minimap/FluxMinimap.lua#L1283) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxMinimap.lua:1284](../../Minimap/FluxMinimap.lua#L1284) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [Minimap/FluxMinimap.lua:1285](../../Minimap/FluxMinimap.lua#L1285) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [Minimap/FluxMinimap.lua:1286](../../Minimap/FluxMinimap.lua#L1286) | `RegisterEvent` | `"EDIT_MODE_LAYOUTS_UPDATED"` |
| [Minimap/FluxMinimap.lua:1287](../../Minimap/FluxMinimap.lua#L1287) | `RegisterEvent` | `"PVPQUEUE_ANYWHERE_SHOW"` |
| [Minimap/FluxMinimap.lua:1288](../../Minimap/FluxMinimap.lua#L1288) | `RegisterEvent` | `"PVPQUEUE_ANYWHERE_UPDATE_AVAILABLE"` |
| [Minimap/FluxMinimap.lua:1989](../../Minimap/FluxMinimap.lua#L1989) | `RegisterEvent` | `"ZONE_CHANGED"` |
| [Minimap/FluxMinimap.lua:1990](../../Minimap/FluxMinimap.lua#L1990) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [Minimap/FluxMinimap.lua:1991](../../Minimap/FluxMinimap.lua#L1991) | `RegisterEvent` | `"ZONE_CHANGED_INDOORS"` |
| [Minimap/FluxMinimap.lua:1992](../../Minimap/FluxMinimap.lua#L1992) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Minimap/FluxMinimap.lua:2402](../../Minimap/FluxMinimap.lua#L2402) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxMinimap.lua:2641](../../Minimap/FluxMinimap.lua#L2641) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxMinimapButtons.lua:785](../../Minimap/FluxMinimapButtons.lua#L785) | `RegisterEvent` | `"CURSOR_CHANGED"` |
| [Minimap/FluxMinimapButtons.lua:826](../../Minimap/FluxMinimapButtons.lua#L826) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Minimap/FluxMinimapButtons.lua:827](../../Minimap/FluxMinimapButtons.lua#L827) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Minimap/FluxMinimapButtons.lua:828](../../Minimap/FluxMinimapButtons.lua#L828) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxMinimapButtons.lua:829](../../Minimap/FluxMinimapButtons.lua#L829) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [Minimap/FluxMinimapButtons.lua:830](../../Minimap/FluxMinimapButtons.lua#L830) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [Minimap/FluxObjectiveTrackerScroll.lua:248](../../Minimap/FluxObjectiveTrackerScroll.lua#L248) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxObjectiveTrackerScroll.lua:630](../../Minimap/FluxObjectiveTrackerScroll.lua#L630) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Minimap/FluxObjectiveTrackerScroll.lua:1089](../../Minimap/FluxObjectiveTrackerScroll.lua#L1089) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Minimap/FluxObjectiveTrackerScroll.lua:1299](../../Minimap/FluxObjectiveTrackerScroll.lua#L1299) | `RegisterEvent` | `"QUEST_LOG_UPDATE"` |
| [Minimap/FluxObjectiveTrackerScroll.lua:1533](../../Minimap/FluxObjectiveTrackerScroll.lua#L1533) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Minimap/FluxQuestie.lua:9](../../Minimap/FluxQuestie.lua#L9) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Minimap/FluxQuestie.lua:10](../../Minimap/FluxQuestie.lua#L10) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Minimap/FluxQuestie.lua:11](../../Minimap/FluxQuestie.lua#L11) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Minimap/FluxQuestie.lua:12](../../Minimap/FluxQuestie.lua#L12) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [NamePlates/ComboPoints.lua:138](../../NamePlates/ComboPoints.lua#L138) | `RegisterEvent` | `event` |
| [NamePlates/ComboPoints.lua:142](../../NamePlates/ComboPoints.lua#L142) | `RegisterUnitEvent` | `event, "player", "vehicle"` |
| [NamePlates/ComboPoints.lua:145](../../NamePlates/ComboPoints.lua#L145) | `RegisterUnitEvent` | `"UNIT_POWER_POINT_CHARGE", "player", "vehicle"` |
| [NamePlates/Core.lua:615](../../NamePlates/Core.lua#L615) | `RegisterEvent` | `"NAME_PLATE_UNIT_ADDED"` |
| [NamePlates/Core.lua:616](../../NamePlates/Core.lua#L616) | `RegisterEvent` | `"NAME_PLATE_UNIT_REMOVED"` |
| [NamePlates/Core.lua:617](../../NamePlates/Core.lua#L617) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [NamePlates/Core.lua:618](../../NamePlates/Core.lua#L618) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [NamePlates/Core.lua:619](../../NamePlates/Core.lua#L619) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [NamePlates/Core.lua:620](../../NamePlates/Core.lua#L620) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Other/FluxArenaFramePosition.lua:133](../../Other/FluxArenaFramePosition.lua#L133) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxArenaFramePosition.lua:134](../../Other/FluxArenaFramePosition.lua#L134) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxArenaFramePosition.lua:135](../../Other/FluxArenaFramePosition.lua#L135) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxArenaFramePosition.lua:136](../../Other/FluxArenaFramePosition.lua#L136) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxBossFramePosition.lua:131](../../Other/FluxBossFramePosition.lua#L131) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxBossFramePosition.lua:132](../../Other/FluxBossFramePosition.lua#L132) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxBossFramePosition.lua:133](../../Other/FluxBossFramePosition.lua#L133) | `RegisterEvent` | `"INSTANCE_ENCOUNTER_ENGAGE_UNIT"` |
| [Other/FluxBossFramePosition.lua:134](../../Other/FluxBossFramePosition.lua#L134) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxChatColumnMicros.lua:609](../../Other/FluxChatColumnMicros.lua#L609) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxChatColumnMicros.lua:610](../../Other/FluxChatColumnMicros.lua#L610) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxChatColumnMicros.lua:611](../../Other/FluxChatColumnMicros.lua#L611) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatColumnMicros.lua:857](../../Other/FluxChatColumnMicros.lua#L857) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatColumnMicros.lua:858](../../Other/FluxChatColumnMicros.lua#L858) | `RegisterEvent` | `"BAG_UPDATE"` |
| [Other/FluxChatColumnMicros.lua:859](../../Other/FluxChatColumnMicros.lua#L859) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Other/FluxChatColumnMicros.lua:1038](../../Other/FluxChatColumnMicros.lua#L1038) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxChatColumnMicros.lua:1088](../../Other/FluxChatColumnMicros.lua#L1088) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxChatColumnMicros.lua:1135](../../Other/FluxChatColumnMicros.lua#L1135) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxChatColumnMicros.lua:1136](../../Other/FluxChatColumnMicros.lua#L1136) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatColumnMicros.lua:1261](../../Other/FluxChatColumnMicros.lua#L1261) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxChatColumnMicros.lua:1262](../../Other/FluxChatColumnMicros.lua#L1262) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatColumnMicros.lua:1345](../../Other/FluxChatColumnMicros.lua#L1345) | `RegisterEvent` | `"UPDATE_INVENTORY_DURABILITY"` |
| [Other/FluxChatColumnMicros.lua:1346](../../Other/FluxChatColumnMicros.lua#L1346) | `RegisterEvent` | `"UPDATE_INVENTORY_ALERTS"` |
| [Other/FluxChatColumnMicros.lua:1347](../../Other/FluxChatColumnMicros.lua#L1347) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Other/FluxChatColumnMicros.lua:1348](../../Other/FluxChatColumnMicros.lua#L1348) | `RegisterEvent` | `"UNIT_INVENTORY_CHANGED"` |
| [Other/FluxChatColumnMicros.lua:1349](../../Other/FluxChatColumnMicros.lua#L1349) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatColumnMicros.lua:1350](../../Other/FluxChatColumnMicros.lua#L1350) | `RegisterEvent` | `"UNIT_PORTRAIT_UPDATE"` |
| [Other/FluxChatColumnMicros.lua:1351](../../Other/FluxChatColumnMicros.lua#L1351) | `RegisterEvent` | `"PORTRAITS_UPDATED"` |
| [Other/FluxChatCopyPaste.lua:611](../../Other/FluxChatCopyPaste.lua#L611) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxChatCopyPaste.lua:990](../../Other/FluxChatCopyPaste.lua#L990) | `RegisterEvent` | `"GUILD_ROSTER_UPDATE"` |
| [Other/FluxChatCopyPaste.lua:991](../../Other/FluxChatCopyPaste.lua#L991) | `RegisterEvent` | `"PLAYER_GUILD_UPDATE"` |
| [Other/FluxChatCopyPaste.lua:992](../../Other/FluxChatCopyPaste.lua#L992) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatCopyPaste.lua:1134](../../Other/FluxChatCopyPaste.lua#L1134) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxChatCopyPaste.lua:1135](../../Other/FluxChatCopyPaste.lua#L1135) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatCopyPaste.lua:1136](../../Other/FluxChatCopyPaste.lua#L1136) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxChatCopyPaste.lua:1304](../../Other/FluxChatCopyPaste.lua#L1304) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxChatFrame.lua:1457](../../Other/FluxChatFrame.lua#L1457) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxChatFrame.lua:1458](../../Other/FluxChatFrame.lua#L1458) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxChatFrame.lua:1459](../../Other/FluxChatFrame.lua#L1459) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [Other/FluxChatFrame.lua:1460](../../Other/FluxChatFrame.lua#L1460) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxDurationBars.lua:101](../../Other/FluxDurationBars.lua#L101) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxDurationBars.lua:102](../../Other/FluxDurationBars.lua#L102) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxDurationBars.lua:103](../../Other/FluxDurationBars.lua#L103) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxExtraAbilityHUD.lua:209](../../Other/FluxExtraAbilityHUD.lua#L209) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxHUDTooltip.lua:161](../../Other/FluxHUDTooltip.lua#L161) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxLoot.lua:454](../../Other/FluxLoot.lua#L454) | `RegisterEvent` | `"LOOT_READY"` |
| [Other/FluxLoot.lua:457](../../Other/FluxLoot.lua#L457) | `RegisterEvent` | `event` |
| [Other/FluxLoot.lua:543](../../Other/FluxLoot.lua#L543) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxLootRollPosition.lua:40](../../Other/FluxLootRollPosition.lua#L40) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Other/FluxLootRollPosition.lua:84](../../Other/FluxLootRollPosition.lua#L84) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxLootRollPosition.lua:85](../../Other/FluxLootRollPosition.lua#L85) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxPerfCapture.lua:786](../../Other/FluxPerfCapture.lua#L786) | `RegisterEvent` | `event` |
| [Other/FluxTalkingHead.lua:193](../../Other/FluxTalkingHead.lua#L193) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxTalkingHead.lua:215](../../Other/FluxTalkingHead.lua#L215) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Other/FluxTalkingHead.lua:216](../../Other/FluxTalkingHead.lua#L216) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxTradeFoodWater.lua:629](../../Other/FluxTradeFoodWater.lua#L629) | `RegisterEvent` | `"TRADE_SHOW"` |
| [Other/FluxTradeFoodWater.lua:630](../../Other/FluxTradeFoodWater.lua#L630) | `RegisterEvent` | `"TRADE_UPDATE"` |
| [Other/FluxTradeFoodWater.lua:631](../../Other/FluxTradeFoodWater.lua#L631) | `RegisterEvent` | `"TRADE_CLOSED"` |
| [Other/FluxTradeFoodWater.lua:633](../../Other/FluxTradeFoodWater.lua#L633) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Other/FluxTradeFoodWater.lua:634](../../Other/FluxTradeFoodWater.lua#L634) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [Other/FluxTradeFoodWater.lua:678](../../Other/FluxTradeFoodWater.lua#L678) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Other/FluxVehicleExitButton.lua:151](../../Other/FluxVehicleExitButton.lua#L151) | `RegisterEvent` | `"UPDATE_BONUS_ACTIONBAR"` |
| [Other/FluxVehicleExitButton.lua:152](../../Other/FluxVehicleExitButton.lua#L152) | `RegisterEvent` | `"UPDATE_MULTI_CAST_ACTIONBAR"` |
| [Other/FluxVehicleExitButton.lua:153](../../Other/FluxVehicleExitButton.lua#L153) | `RegisterEvent` | `"UPDATE_OVERRIDE_ACTIONBAR"` |
| [Other/FluxVehicleExitButton.lua:154](../../Other/FluxVehicleExitButton.lua#L154) | `RegisterEvent` | `"UNIT_ENTERED_VEHICLE"` |
| [Other/FluxVehicleExitButton.lua:155](../../Other/FluxVehicleExitButton.lua#L155) | `RegisterEvent` | `"UNIT_EXITED_VEHICLE"` |
| [Other/FluxVehicleExitButton.lua:156](../../Other/FluxVehicleExitButton.lua#L156) | `RegisterEvent` | `"VEHICLE_UPDATE"` |
| [Other/FluxVehicleExitButton.lua:157](../../Other/FluxVehicleExitButton.lua#L157) | `RegisterEvent` | `"PLAYER_CONTROL_GAINED"` |
| [Other/FluxVehicleExitButton.lua:158](../../Other/FluxVehicleExitButton.lua#L158) | `RegisterEvent` | `"PLAYER_CONTROL_LOST"` |
| [Other/FluxVehicleExitButton.lua:160](../../Other/FluxVehicleExitButton.lua#L160) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Other/FluxVehicleExitButton.lua:161](../../Other/FluxVehicleExitButton.lua#L161) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [RaidFrame/FluxRaidFrame_BigDebuffs.lua:152](../../RaidFrame/FluxRaidFrame_BigDebuffs.lua#L152) | `RegisterEvent` | `"ADDON_LOADED"` |
| [RaidFrame/FluxRaidHoTs.lua:201](../../RaidFrame/FluxRaidHoTs.lua#L201) | `RegisterEvent` | `"UNIT_AURA"` |
| [RaidFrame/FluxRaidHoTs.lua:321](../../RaidFrame/FluxRaidHoTs.lua#L321) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SENT", "player"` |
| [RaidFrame/FluxRaidHoTs.lua:322](../../RaidFrame/FluxRaidHoTs.lua#L322) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [RaidFrame/FluxRaidHoTs.lua:326](../../RaidFrame/FluxRaidHoTs.lua#L326) | `RegisterEvent` | `event` |
| [RaidFrame/FluxRaidPreview.lua:1026](../../RaidFrame/FluxRaidPreview.lua#L1026) | `RegisterEvent` | `"CVAR_UPDATE"` |
| [RaidFrame/FluxRaidPreview.lua:1047](../../RaidFrame/FluxRaidPreview.lua#L1047) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [RaidFrame/FluxRaidPreview.lua:1048](../../RaidFrame/FluxRaidPreview.lua#L1048) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [RaidFrame/FluxRaidPreview.lua:1049](../../RaidFrame/FluxRaidPreview.lua#L1049) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [RaidFrame/FluxRaidPreview.lua:1050](../../RaidFrame/FluxRaidPreview.lua#L1050) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [RaidFrame/FluxRaidUnit.lua:29](../../RaidFrame/FluxRaidUnit.lua#L29) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Respec/FluxRespec_ActionBars.lua:826](../../Respec/FluxRespec_ActionBars.lua#L826) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:403](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L403) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:404](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L404) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:405](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L405) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:406](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L406) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_START", "player"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:407](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L407) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:408](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L408) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_STOP", "player"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:409](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L409) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_INTERRUPTED", "player"` |
| [Respec/FluxRespec_AtieshDualSpecFix.lua:410](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L410) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_FAILED", "player"` |
| [Respec/FluxRespec_Core.lua:730](../../Respec/FluxRespec_Core.lua#L730) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Respec/FluxRespec_Core.lua:731](../../Respec/FluxRespec_Core.lua#L731) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_Core.lua:855](../../Respec/FluxRespec_Core.lua#L855) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [Respec/FluxRespec_Core.lua:858](../../Respec/FluxRespec_Core.lua#L858) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [Respec/FluxRespec_Core.lua:859](../../Respec/FluxRespec_Core.lua#L859) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [Respec/FluxRespec_Core.lua:860](../../Respec/FluxRespec_Core.lua#L860) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Respec/FluxRespec_Core.lua:861](../../Respec/FluxRespec_Core.lua#L861) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Respec/FluxRespec_Core.lua:899](../../Respec/FluxRespec_Core.lua#L899) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_Equipment.lua:1713](../../Respec/FluxRespec_Equipment.lua#L1713) | `RegisterEvent` | `"ITEM_LOCK_CHANGED"` |
| [Respec/FluxRespec_Equipment.lua:1714](../../Respec/FluxRespec_Equipment.lua#L1714) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Respec/FluxRespec_Equipment.lua:1715](../../Respec/FluxRespec_Equipment.lua#L1715) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Respec/FluxRespec_Equipment.lua:1811](../../Respec/FluxRespec_Equipment.lua#L1811) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Respec/FluxRespec_EquipmentPresets.lua:365](../../Respec/FluxRespec_EquipmentPresets.lua#L365) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Respec/FluxRespec_EquipmentPresets.lua:366](../../Respec/FluxRespec_EquipmentPresets.lua#L366) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_EquipmentSets.lua:639](../../Respec/FluxRespec_EquipmentSets.lua#L639) | `RegisterEvent` | `"EQUIPMENT_SWAP_FINISHED"` |
| [Respec/FluxRespec_EquipmentSets.lua:960](../../Respec/FluxRespec_EquipmentSets.lua#L960) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_EquipmentSets.lua:961](../../Respec/FluxRespec_EquipmentSets.lua#L961) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Respec/FluxRespec_EquipmentSets.lua:962](../../Respec/FluxRespec_EquipmentSets.lua#L962) | `RegisterEvent` | `"EQUIPMENT_SETS_CHANGED"` |
| [Respec/FluxRespec_GearSetEquipGuard.lua:252](../../Respec/FluxRespec_GearSetEquipGuard.lua#L252) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_GearSetIndex.lua:701](../../Respec/FluxRespec_GearSetIndex.lua#L701) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_GearSetLock.lua:730](../../Respec/FluxRespec_GearSetLock.lua#L730) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_GearSetLock.lua:733](../../Respec/FluxRespec_GearSetLock.lua#L733) | `RegisterEvent` | `"MERCHANT_SHOW"` |
| [Respec/FluxRespec_GearSetLock.lua:734](../../Respec/FluxRespec_GearSetLock.lua#L734) | `RegisterEvent` | `"MERCHANT_CLOSED"` |
| [Respec/FluxRespec_GearSetLock.lua:735](../../Respec/FluxRespec_GearSetLock.lua#L735) | `RegisterEvent` | `"SPELL_UPDATE_USABLE"` |
| [Respec/FluxRespec_GearSetLock.lua:736](../../Respec/FluxRespec_GearSetLock.lua#L736) | `RegisterEvent` | `"CURRENT_SPELL_CAST_CHANGED"` |
| [Respec/FluxRespec_GearSetLock.lua:738](../../Respec/FluxRespec_GearSetLock.lua#L738) | `RegisterEvent` | `"UNIT_SPELLCAST_SENT"` |
| [Respec/FluxRespec_GearSetOverlay.lua:215](../../Respec/FluxRespec_GearSetOverlay.lua#L215) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_GearSetTooltip.lua:322](../../Respec/FluxRespec_GearSetTooltip.lua#L322) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_IconPicker.lua:475](../../Respec/FluxRespec_IconPicker.lua#L475) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Respec/FluxRespec_Register.lua:38](../../Respec/FluxRespec_Register.lua#L38) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_Register.lua:39](../../Respec/FluxRespec_Register.lua#L39) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Respec/FluxRespec_RunePresets.lua:678](../../Respec/FluxRespec_RunePresets.lua#L678) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Respec/FluxRespec_RunePresets.lua:679](../../Respec/FluxRespec_RunePresets.lua#L679) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Respec/FluxRespec_Runes.lua:19](../../Respec/FluxRespec_Runes.lua#L19) | `RegisterEvent` | `"RUNE_UPDATED"` |
| [Respec/FluxRespec_Runes.lua:266](../../Respec/FluxRespec_Runes.lua#L266) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Respec/FluxRespec_Runes.lua:268](../../Respec/FluxRespec_Runes.lua#L268) | `RegisterEvent` | `"UNIT_SPELLCAST_SUCCEEDED"` |
| [Respec/FluxRespec_Talents.lua:651](../../Respec/FluxRespec_Talents.lua#L651) | `RegisterEvent` | `"CHARACTER_POINTS_CHANGED"` |
| [Respec/FluxRespec_Talents.lua:652](../../Respec/FluxRespec_Talents.lua#L652) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [Respec/FluxRespec_Talents.lua:756](../../Respec/FluxRespec_Talents.lua#L756) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [Respec/FluxRespec_Talents.lua:757](../../Respec/FluxRespec_Talents.lua#L757) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [Respec/FluxRespec_Talents.lua:1417](../../Respec/FluxRespec_Talents.lua#L1417) | `RegisterEvent` | `"GOSSIP_SHOW"` |
| [Respec/FluxRespec_Talents.lua:1418](../../Respec/FluxRespec_Talents.lua#L1418) | `RegisterEvent` | `"GOSSIP_CLOSED"` |
| [Respec/FluxRespec_Talents.lua:1419](../../Respec/FluxRespec_Talents.lua#L1419) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Respec/FluxRespec_Talents.lua:1420](../../Respec/FluxRespec_Talents.lua#L1420) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [Respec/FluxRespec_Talents.lua:1421](../../Respec/FluxRespec_Talents.lua#L1421) | `RegisterEvent` | `"GOSSIP_CONFIRM"` |
| [Respec/FluxRespec_Talents.lua:1422](../../Respec/FluxRespec_Talents.lua#L1422) | `RegisterEvent` | `"CONFIRM_TALENT_WIPE"` |
| [Respec/FluxRespec_TalentsRetail.lua:532](../../Respec/FluxRespec_TalentsRetail.lua#L532) | `RegisterEvent` | `"TRAIT_CONFIG_UPDATED"` |
| [Respec/FluxRespec_TalentsRetail.lua:593](../../Respec/FluxRespec_TalentsRetail.lua#L593) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [Respec/FluxRespec_UI.lua:3114](../../Respec/FluxRespec_UI.lua#L3114) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [Respec/FluxRespec_UI.lua:3115](../../Respec/FluxRespec_UI.lua#L3115) | `RegisterEvent` | `"CHARACTER_POINTS_CHANGED"` |
| [Respec/FluxRespec_UI.lua:3116](../../Respec/FluxRespec_UI.lua#L3116) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Respec/FluxRespec_UI.lua:3117](../../Respec/FluxRespec_UI.lua#L3117) | `RegisterEvent` | `"ACTIONBAR_SLOT_CHANGED"` |
| [Respec/FluxRespec_UI.lua:3118](../../Respec/FluxRespec_UI.lua#L3118) | `RegisterEvent` | `"PET_BAR_UPDATE"` |
| [Respec/FluxRespec_UI.lua:3119](../../Respec/FluxRespec_UI.lua#L3119) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [Respec/FluxRespec_UI.lua:3120](../../Respec/FluxRespec_UI.lua#L3120) | `RegisterEvent` | `"UPDATE_BINDINGS"` |
| [Respec/FluxRespec_UI.lua:3126](../../Respec/FluxRespec_UI.lua#L3126) | `RegisterEvent` | `"RUNE_UPDATED"` |
| [Respec/FluxRespec_UI.lua:3129](../../Respec/FluxRespec_UI.lua#L3129) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [Respec/FluxRespec_UI.lua:3130](../../Respec/FluxRespec_UI.lua#L3130) | `RegisterEvent` | `"BANKFRAME_OPENED"` |
| [Respec/FluxRespec_UI.lua:3131](../../Respec/FluxRespec_UI.lua#L3131) | `RegisterEvent` | `"BANKFRAME_CLOSED"` |
| [Respec/FluxRespec_UI.lua:3132](../../Respec/FluxRespec_UI.lua#L3132) | `RegisterEvent` | `"GET_ITEM_INFO_RECEIVED"` |
| [Respec/FluxRespec_UI.lua:3133](../../Respec/FluxRespec_UI.lua#L3133) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [Respec/FluxRespec_UI.lua:3134](../../Respec/FluxRespec_UI.lua#L3134) | `RegisterEvent` | `"TRAIT_CONFIG_UPDATED"` |
| [Respec/FluxRespec_UI.lua:3145](../../Respec/FluxRespec_UI.lua#L3145) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [Salvage/FluxSalvage.lua:46](../../Salvage/FluxSalvage.lua#L46) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [Salvage/FluxSalvage.lua:47](../../Salvage/FluxSalvage.lua#L47) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [Salvage/FluxSalvage.lua:48](../../Salvage/FluxSalvage.lua#L48) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [Salvage/FluxSalvage.lua:49](../../Salvage/FluxSalvage.lua#L49) | `RegisterEvent` | `"ADDON_LOADED"` |
| [Salvage/FluxSalvage_Overlay.lua:72](../../Salvage/FluxSalvage_Overlay.lua#L72) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [Salvage/FluxSalvage_Overlay.lua:867](../../Salvage/FluxSalvage_Overlay.lua#L867) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [Salvage/FluxSalvage_Overlay.lua:868](../../Salvage/FluxSalvage_Overlay.lua#L868) | `RegisterEvent` | `"MODIFIER_STATE_CHANGED"` |
| [StatusBars/FluxGoldLedger.lua:1343](../../StatusBars/FluxGoldLedger.lua#L1343) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [StatusBars/FluxGoldLedger.lua:1344](../../StatusBars/FluxGoldLedger.lua#L1344) | `RegisterEvent` | `"PLAYER_LOGOUT"` |
| [StatusBars/FluxGoldLedger.lua:1345](../../StatusBars/FluxGoldLedger.lua#L1345) | `RegisterEvent` | `"ADDON_LOADED"` |
| [StatusBars/FluxGoldLedger.lua:1415](../../StatusBars/FluxGoldLedger.lua#L1415) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [StatusBars/FluxInfoFrame.lua:4992](../../StatusBars/FluxInfoFrame.lua#L4992) | `RegisterEvent` | `"ZONE_CHANGED"` |
| [StatusBars/FluxInfoFrame.lua:4993](../../StatusBars/FluxInfoFrame.lua#L4993) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [StatusBars/FluxInfoFrame.lua:4994](../../StatusBars/FluxInfoFrame.lua#L4994) | `RegisterEvent` | `"PLAYER_UPDATE_RESTING"` |
| [StatusBars/FluxInfoFrame.lua:4995](../../StatusBars/FluxInfoFrame.lua#L4995) | `RegisterEvent` | `"PLAYER_EQUIPMENT_CHANGED"` |
| [StatusBars/FluxInfoFrame.lua:4996](../../StatusBars/FluxInfoFrame.lua#L4996) | `RegisterEvent` | `"UPDATE_INVENTORY_ALERTS"` |
| [StatusBars/FluxInfoFrame.lua:4997](../../StatusBars/FluxInfoFrame.lua#L4997) | `RegisterUnitEvent` | `"UNIT_AURA", "player"` |
| [StatusBars/FluxInfoFrame.lua:4998](../../StatusBars/FluxInfoFrame.lua#L4998) | `RegisterEvent` | `"COMBAT_RATING_UPDATE"` |
| [StatusBars/FluxInfoFrame.lua:4999](../../StatusBars/FluxInfoFrame.lua#L4999) | `RegisterEvent` | `"MASTERY_UPDATE"` |
| [StatusBars/FluxInfoFrame.lua:5000](../../StatusBars/FluxInfoFrame.lua#L5000) | `RegisterEvent` | `"SPELL_POWER_CHANGED"` |
| [StatusBars/FluxInfoFrame.lua:5001](../../StatusBars/FluxInfoFrame.lua#L5001) | `RegisterUnitEvent` | `"UNIT_STATS", "player"` |
| [StatusBars/FluxInfoFrame.lua:5002](../../StatusBars/FluxInfoFrame.lua#L5002) | `RegisterEvent` | `"PLAYER_DAMAGE_DONE_MODS"` |
| [StatusBars/FluxInfoFrame.lua:5004](../../StatusBars/FluxInfoFrame.lua#L5004) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [StatusBars/FluxInfoFrame.lua:5005](../../StatusBars/FluxInfoFrame.lua#L5005) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [StatusBars/FluxInfoFrame.lua:5006](../../StatusBars/FluxInfoFrame.lua#L5006) | `RegisterUnitEvent` | `"UNIT_SPELL_HASTE", "player"` |
| [StatusBars/FluxInfoFrame.lua:5261](../../StatusBars/FluxInfoFrame.lua#L5261) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [StatusBars/FluxInfoFrame.lua:5262](../../StatusBars/FluxInfoFrame.lua#L5262) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [StatusBars/FluxInfoFrame.lua:6522](../../StatusBars/FluxInfoFrame.lua#L6522) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [StatusBars/FluxInfoFrame.lua:6523](../../StatusBars/FluxInfoFrame.lua#L6523) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [StatusBars/FluxItemCurrencyTracking.lua:906](../../StatusBars/FluxItemCurrencyTracking.lua#L906) | `RegisterEvent` | `"GET_ITEM_INFO_RECEIVED"` |
| [StatusBars/FluxItemCurrencyTracking.lua:909](../../StatusBars/FluxItemCurrencyTracking.lua#L909) | `RegisterEvent` | `"ITEM_DATA_LOAD_RESULT"` |
| [StatusBars/FluxItemCurrencyTracking.lua:912](../../StatusBars/FluxItemCurrencyTracking.lua#L912) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [StatusBars/FluxItemCurrencyTracking.lua:956](../../StatusBars/FluxItemCurrencyTracking.lua#L956) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [StatusBars/FluxPVPObjectiveMover.lua:388](../../StatusBars/FluxPVPObjectiveMover.lua#L388) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [StatusBars/FluxPVPObjectiveMover.lua:389](../../StatusBars/FluxPVPObjectiveMover.lua#L389) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [StatusBars/FluxPVPObjectiveMover.lua:390](../../StatusBars/FluxPVPObjectiveMover.lua#L390) | `RegisterEvent` | `"UPDATE_UI_WIDGET"` |
| [StatusBars/FluxPVPObjectiveMover.lua:395](../../StatusBars/FluxPVPObjectiveMover.lua#L395) | `RegisterEvent` | `"UPDATE_UI_WIDGET"` |
| [StatusBars/FluxPVPTracking.lua:370](../../StatusBars/FluxPVPTracking.lua#L370) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [StatusBars/FluxPVPTracking.lua:371](../../StatusBars/FluxPVPTracking.lua#L371) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [StatusBars/FluxPVPTracking.lua:372](../../StatusBars/FluxPVPTracking.lua#L372) | `RegisterEvent` | `"ADDON_LOADED"` |
| [StatusBars/FluxStatusBar.lua:2565](../../StatusBars/FluxStatusBar.lua#L2565) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [StatusBars/FluxStatusBar.lua:2926](../../StatusBars/FluxStatusBar.lua#L2926) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [StatusBars/FluxStatusBar.lua:2927](../../StatusBars/FluxStatusBar.lua#L2927) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [StatusBars/FluxStatusBar.lua:2928](../../StatusBars/FluxStatusBar.lua#L2928) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [StatusBars/FluxStatusBar.lua:2929](../../StatusBars/FluxStatusBar.lua#L2929) | `RegisterEvent` | `"ADDON_LOADED"` |
| [StatusBars/FluxStatusBar.lua:2930](../../StatusBars/FluxStatusBar.lua#L2930) | `RegisterEvent` | `"PLAYER_XP_UPDATE"` |
| [StatusBars/FluxStatusBar.lua:2931](../../StatusBars/FluxStatusBar.lua#L2931) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [StatusBars/FluxStatusBar.lua:2932](../../StatusBars/FluxStatusBar.lua#L2932) | `RegisterEvent` | `"UPDATE_EXHAUSTION"` |
| [StatusBars/FluxStatusBar.lua:2933](../../StatusBars/FluxStatusBar.lua#L2933) | `RegisterEvent` | `"PLAYER_UPDATE_RESTING"` |
| [StatusBars/FluxStatusBar.lua:2934](../../StatusBars/FluxStatusBar.lua#L2934) | `RegisterEvent` | `"UPDATE_FACTION"` |
| [StatusBars/FluxStatusBar.lua:2935](../../StatusBars/FluxStatusBar.lua#L2935) | `RegisterEvent` | `"QUEST_LOG_UPDATE"` |
| [StatusBars/FluxStatusBar.lua:2936](../../StatusBars/FluxStatusBar.lua#L2936) | `RegisterEvent` | `"PLAYER_MONEY"` |
| [StatusBars/FluxStatusBar.lua:2937](../../StatusBars/FluxStatusBar.lua#L2937) | `RegisterEvent` | `"CURRENCY_DISPLAY_UPDATE"` |
| [StatusBars/FluxStatusBar.lua:2938](../../StatusBars/FluxStatusBar.lua#L2938) | `RegisterEvent` | `"UPDATE_INVENTORY_ALERTS"` |
| [UnitFrames/FluxCastBar.lua:3054](../../UnitFrames/FluxCastBar.lua#L3054) | `RegisterUnitEvent` | `event, unit` |
| [UnitFrames/FluxCastBar.lua:3087](../../UnitFrames/FluxCastBar.lua#L3087) | `RegisterEvent` | `"UNIT_SPELLCAST_SENT"` |
| [UnitFrames/FluxCastBar.lua:3831](../../UnitFrames/FluxCastBar.lua#L3831) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [UnitFrames/FluxCastBar.lua:3832](../../UnitFrames/FluxCastBar.lua#L3832) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxCastBarThemes.lua:983](../../UnitFrames/FluxCastBarThemes.lua#L983) | `RegisterEvent` | `"SPELLS_CHANGED"` |
| [UnitFrames/FluxCastBarThemes.lua:984](../../UnitFrames/FluxCastBarThemes.lua#L984) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxClassPower.lua:713](../../UnitFrames/FluxClassPower.lua#L713) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxClassPower.lua:714](../../UnitFrames/FluxClassPower.lua#L714) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [UnitFrames/FluxClassPower.lua:715](../../UnitFrames/FluxClassPower.lua#L715) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [UnitFrames/FluxClassPower.lua:716](../../UnitFrames/FluxClassPower.lua#L716) | `RegisterEvent` | `"UNIT_DISPLAYPOWER"` |
| [UnitFrames/FluxClassPower.lua:722](../../UnitFrames/FluxClassPower.lua#L722) | `RegisterEvent` | `"UNIT_POWER_UPDATE"` |
| [UnitFrames/FluxClassPower.lua:724](../../UnitFrames/FluxClassPower.lua#L724) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [UnitFrames/FluxClassPower.lua:725](../../UnitFrames/FluxClassPower.lua#L725) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxClassPower.lua:726](../../UnitFrames/FluxClassPower.lua#L726) | `RegisterEvent` | `"PLAYER_TOTEM_UPDATE"` |
| [UnitFrames/FluxClassPower.lua:727](../../UnitFrames/FluxClassPower.lua#L727) | `RegisterEvent` | `"RUNE_POWER_UPDATE"` |
| [UnitFrames/FluxFlightPath.lua:531](../../UnitFrames/FluxFlightPath.lua#L531) | `RegisterEvent` | `"ADDON_LOADED"` |
| [UnitFrames/FluxFlightPath.lua:532](../../UnitFrames/FluxFlightPath.lua#L532) | `RegisterEvent` | `"TAXIMAP_OPENED"` |
| [UnitFrames/FluxFlightPath.lua:533](../../UnitFrames/FluxFlightPath.lua#L533) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxFlightPath.lua:534](../../UnitFrames/FluxFlightPath.lua#L534) | `RegisterEvent` | `"PLAYER_LEAVING_WORLD"` |
| [UnitFrames/FluxFlightPath.lua:535](../../UnitFrames/FluxFlightPath.lua#L535) | `RegisterEvent` | `"PLAYER_LOGOUT"` |
| [UnitFrames/FluxFlightPath.lua:536](../../UnitFrames/FluxFlightPath.lua#L536) | `RegisterEvent` | `"PLAYER_CONTROL_LOST"` |
| [UnitFrames/FluxFlightPath.lua:537](../../UnitFrames/FluxFlightPath.lua#L537) | `RegisterEvent` | `"PLAYER_CONTROL_GAINED"` |
| [UnitFrames/FluxFlightPath.lua:538](../../UnitFrames/FluxFlightPath.lua#L538) | `RegisterEvent` | `"PLAYER_DEAD"` |
| [UnitFrames/FluxForeverComboPoints.lua:121](../../UnitFrames/FluxForeverComboPoints.lua#L121) | `RegisterEvent` | `event` |
| [UnitFrames/FluxForeverComboPoints.lua:125](../../UnitFrames/FluxForeverComboPoints.lua#L125) | `RegisterUnitEvent` | `event, "player", "vehicle"` |
| [UnitFrames/FluxLegacyComboPoints.lua:165](../../UnitFrames/FluxLegacyComboPoints.lua#L165) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxLegacyComboPoints.lua:166](../../UnitFrames/FluxLegacyComboPoints.lua#L166) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxLegacyComboPoints.lua:167](../../UnitFrames/FluxLegacyComboPoints.lua#L167) | `RegisterEvent` | `"COMBO_TARGET_CHANGED"` |
| [UnitFrames/FluxLegacyComboPoints.lua:168](../../UnitFrames/FluxLegacyComboPoints.lua#L168) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [UnitFrames/FluxLegacyComboPoints.lua:169](../../UnitFrames/FluxLegacyComboPoints.lua#L169) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxLegacyComboPoints.lua:170](../../UnitFrames/FluxLegacyComboPoints.lua#L170) | `RegisterEvent` | `"UNIT_ENTERED_VEHICLE"` |
| [UnitFrames/FluxLegacyComboPoints.lua:171](../../UnitFrames/FluxLegacyComboPoints.lua#L171) | `RegisterEvent` | `"UNIT_EXITED_VEHICLE"` |
| [UnitFrames/FluxLegacyComboPoints.lua:174](../../UnitFrames/FluxLegacyComboPoints.lua#L174) | `RegisterUnitEvent` | `"UNIT_POWER_FREQUENT", "player", "vehicle"` |
| [UnitFrames/FluxLegacyComboPoints.lua:175](../../UnitFrames/FluxLegacyComboPoints.lua#L175) | `RegisterUnitEvent` | `"UNIT_POWER_UPDATE", "player", "vehicle"` |
| [UnitFrames/FluxLegacyComboPoints.lua:176](../../UnitFrames/FluxLegacyComboPoints.lua#L176) | `RegisterUnitEvent` | `"UNIT_MAXPOWER", "player", "vehicle"` |
| [UnitFrames/FluxLegacyComboPoints.lua:178](../../UnitFrames/FluxLegacyComboPoints.lua#L178) | `RegisterEvent` | `"UNIT_POWER_FREQUENT"` |
| [UnitFrames/FluxLegacyComboPoints.lua:179](../../UnitFrames/FluxLegacyComboPoints.lua#L179) | `RegisterEvent` | `"UNIT_POWER_UPDATE"` |
| [UnitFrames/FluxLegacyComboPoints.lua:180](../../UnitFrames/FluxLegacyComboPoints.lua#L180) | `RegisterEvent` | `"UNIT_MAXPOWER"` |
| [UnitFrames/FluxMP5Overlay.lua:362](../../UnitFrames/FluxMP5Overlay.lua#L362) | `RegisterUnitEvent` | `"UNIT_SPELLCAST_SUCCEEDED", "player"` |
| [UnitFrames/FluxMP5Overlay.lua:363](../../UnitFrames/FluxMP5Overlay.lua#L363) | `RegisterUnitEvent` | `"UNIT_POWER_UPDATE", "player"` |
| [UnitFrames/FluxMP5Overlay.lua:364](../../UnitFrames/FluxMP5Overlay.lua#L364) | `RegisterUnitEvent` | `"UNIT_POWER_FREQUENT", "player"` |
| [UnitFrames/FluxMP5Overlay.lua:365](../../UnitFrames/FluxMP5Overlay.lua#L365) | `RegisterUnitEvent` | `"UNIT_DISPLAYPOWER", "player"` |
| [UnitFrames/FluxMP5Overlay.lua:366](../../UnitFrames/FluxMP5Overlay.lua#L366) | `RegisterUnitEvent` | `"UNIT_MAXPOWER", "player"` |
| [UnitFrames/FluxMP5Overlay.lua:367](../../UnitFrames/FluxMP5Overlay.lua#L367) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxMP5Overlay.lua:368](../../UnitFrames/FluxMP5Overlay.lua#L368) | `RegisterEvent` | `"PLAYER_ALIVE"` |
| [UnitFrames/FluxMP5Overlay.lua:369](../../UnitFrames/FluxMP5Overlay.lua#L369) | `RegisterEvent` | `"PLAYER_UNGHOST"` |
| [UnitFrames/FluxPowerCostOverlay.lua:893](../../UnitFrames/FluxPowerCostOverlay.lua#L893) | `RegisterUnitEvent` | `event, unit` |
| [UnitFrames/FluxPowerCostOverlay.lua:1058](../../UnitFrames/FluxPowerCostOverlay.lua#L1058) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxPowerCostOverlay.lua:1061](../../UnitFrames/FluxPowerCostOverlay.lua#L1061) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxSwingTimer.lua:1959](../../UnitFrames/FluxSwingTimer.lua#L1959) | `RegisterEvent` | `"COMBAT_LOG_EVENT_UNFILTERED"` |
| [UnitFrames/FluxSwingTimer.lua:2275](../../UnitFrames/FluxSwingTimer.lua#L2275) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxSwingTimer.lua:2276](../../UnitFrames/FluxSwingTimer.lua#L2276) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [UnitFrames/FluxSwingTimer.lua:2278](../../UnitFrames/FluxSwingTimer.lua#L2278) | `RegisterEvent` | `"PLAYER_ENTER_COMBAT"` |
| [UnitFrames/FluxSwingTimer.lua:2281](../../UnitFrames/FluxSwingTimer.lua#L2281) | `RegisterEvent` | `"PLAYER_LEAVE_COMBAT"` |
| [UnitFrames/FluxSwingTimer.lua:2283](../../UnitFrames/FluxSwingTimer.lua#L2283) | `RegisterEvent` | `"UNIT_INVENTORY_CHANGED"` |
| [UnitFrames/FluxSwingTimer.lua:2284](../../UnitFrames/FluxSwingTimer.lua#L2284) | `RegisterEvent` | `"GET_ITEM_INFO_RECEIVED"` |
| [UnitFrames/FluxSwingTimer.lua:2285](../../UnitFrames/FluxSwingTimer.lua#L2285) | `RegisterEvent` | `"START_AUTOREPEAT_SPELL"` |
| [UnitFrames/FluxSwingTimer.lua:2286](../../UnitFrames/FluxSwingTimer.lua#L2286) | `RegisterEvent` | `"STOP_AUTOREPEAT_SPELL"` |
| [UnitFrames/FluxSwingTimer.lua:2287](../../UnitFrames/FluxSwingTimer.lua#L2287) | `RegisterEvent` | `"UNIT_SPELLCAST_SUCCEEDED"` |
| [UnitFrames/FluxSwingTimer.lua:2288](../../UnitFrames/FluxSwingTimer.lua#L2288) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxSwingTimer.lua:2290](../../UnitFrames/FluxSwingTimer.lua#L2290) | `RegisterUnitEvent` | `"UNIT_ATTACK_SPEED", "player"` |
| [UnitFrames/FluxSwingTimer.lua:2293](../../UnitFrames/FluxSwingTimer.lua#L2293) | `RegisterUnitEvent` | `"UNIT_COMBAT", "target"` |
| [UnitFrames/FluxSwingTimer.lua:2297](../../UnitFrames/FluxSwingTimer.lua#L2297) | `RegisterEvent` | `"PLAYER_SWING"` |
| [UnitFrames/FluxSwingTimer.lua:2300](../../UnitFrames/FluxSwingTimer.lua#L2300) | `RegisterEvent` | `"PLAYER_SWING_RANGE_UPDATE"` |
| [UnitFrames/FluxSwingTimer.lua:2303](../../UnitFrames/FluxSwingTimer.lua#L2303) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxSwingTimer.lua:2306](../../UnitFrames/FluxSwingTimer.lua#L2306) | `RegisterEvent` | `"WEAPON_SLOT_CHANGED"` |
| [UnitFrames/FluxSwingTimer.lua:2309](../../UnitFrames/FluxSwingTimer.lua#L2309) | `RegisterEvent` | `"ADDON_LOADED"` |
| [UnitFrames/FluxSwingTimer.lua:2325](../../UnitFrames/FluxSwingTimer.lua#L2325) | `RegisterEvent` | `"ADDON_RESTRICTION_STATE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2550](../../UnitFrames/FluxUnitFrames_Auras.lua#L2550) | `RegisterUnitEvent` | `"UNIT_AURA", frame.unit` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2551](../../UnitFrames/FluxUnitFrames_Auras.lua#L2551) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2552](../../UnitFrames/FluxUnitFrames_Auras.lua#L2552) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2553](../../UnitFrames/FluxUnitFrames_Auras.lua#L2553) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2555](../../UnitFrames/FluxUnitFrames_Auras.lua#L2555) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2557](../../UnitFrames/FluxUnitFrames_Auras.lua#L2557) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2602](../../UnitFrames/FluxUnitFrames_Auras.lua#L2602) | `RegisterEvent` | `"PLAYER_LOGOUT"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2659](../../UnitFrames/FluxUnitFrames_Auras.lua#L2659) | `RegisterEvent` | `"PLAYER_LOGIN"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2660](../../UnitFrames/FluxUnitFrames_Auras.lua#L2660) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2661](../../UnitFrames/FluxUnitFrames_Auras.lua#L2661) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Auras.lua:2662](../../UnitFrames/FluxUnitFrames_Auras.lua#L2662) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_DebuffTint.lua:346](../../UnitFrames/FluxUnitFrames_DebuffTint.lua#L346) | `RegisterEvent` | `event` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:321](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L321) | `RegisterUnitEvent` | `event, unpack(registration, 2)` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:323](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L323) | `RegisterEvent` | `event` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:416](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L416) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:417](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L417) | `RegisterEvent` | `"UNIT_ENTERED_VEHICLE"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:418](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L418) | `RegisterEvent` | `"UNIT_EXITED_VEHICLE"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:674](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L674) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:675](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L675) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:676](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L676) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:677](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L677) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua:678](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L678) | `RegisterEvent` | `"UNIT_PET"` |
| [UnitFrames/FluxUnitFrames_Focus.lua:237](../../UnitFrames/FluxUnitFrames_Focus.lua#L237) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Focus.lua:238](../../UnitFrames/FluxUnitFrames_Focus.lua#L238) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:82](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L82) | `RegisterEvent` | `event` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:181](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L181) | `RegisterUnitEvent` | `"UNIT_CONNECTION", "focustarget"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:182](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L182) | `RegisterUnitEvent` | `"UNIT_FLAGS", "focustarget"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:183](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L183) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:197](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L197) | `RegisterUnitEvent` | `"UNIT_HEALTH", "focustarget"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:198](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L198) | `RegisterUnitEvent` | `"UNIT_MAXHEALTH", "focustarget"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:230](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L230) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_FocusTarget.lua:231](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L231) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Party.lua:579](../../UnitFrames/FluxUnitFrames_Party.lua#L579) | `RegisterUnitEvent` | `event, unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:582](../../UnitFrames/FluxUnitFrames_Party.lua#L582) | `RegisterUnitEvent` | `"UNIT_TARGET", owner.unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:727](../../UnitFrames/FluxUnitFrames_Party.lua#L727) | `RegisterUnitEvent` | `"UNIT_NAME_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:728](../../UnitFrames/FluxUnitFrames_Party.lua#L728) | `RegisterUnitEvent` | `"UNIT_PORTRAIT_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:729](../../UnitFrames/FluxUnitFrames_Party.lua#L729) | `RegisterUnitEvent` | `"UNIT_MODEL_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:730](../../UnitFrames/FluxUnitFrames_Party.lua#L730) | `RegisterUnitEvent` | `"UNIT_CONNECTION", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:731](../../UnitFrames/FluxUnitFrames_Party.lua#L731) | `RegisterEvent` | `"UNIT_PET"` |
| [UnitFrames/FluxUnitFrames_Party.lua:732](../../UnitFrames/FluxUnitFrames_Party.lua#L732) | `RegisterUnitEvent` | `"UNIT_FLAGS", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:733](../../UnitFrames/FluxUnitFrames_Party.lua#L733) | `RegisterUnitEvent` | `"PLAYER_FLAGS_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:734](../../UnitFrames/FluxUnitFrames_Party.lua#L734) | `RegisterUnitEvent` | `"UNIT_FACTION", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:735](../../UnitFrames/FluxUnitFrames_Party.lua#L735) | `RegisterUnitEvent` | `"UNIT_LEVEL", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:736](../../UnitFrames/FluxUnitFrames_Party.lua#L736) | `RegisterUnitEvent` | `"UNIT_CLASSIFICATION_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Party.lua:737](../../UnitFrames/FluxUnitFrames_Party.lua#L737) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Party.lua:745](../../UnitFrames/FluxUnitFrames_Party.lua#L745) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [UnitFrames/FluxUnitFrames_Party.lua:761](../../UnitFrames/FluxUnitFrames_Party.lua#L761) | `RegisterEvent` | `"CVAR_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Party.lua:765](../../UnitFrames/FluxUnitFrames_Party.lua#L765) | `RegisterUnitEvent` | `"UNIT_AURA", unit` |
| [UnitFrames/FluxUnitFrames_Pet.lua:201](../../UnitFrames/FluxUnitFrames_Pet.lua#L201) | `RegisterEvent` | `"UNIT_PET"` |
| [UnitFrames/FluxUnitFrames_Pet.lua:202](../../UnitFrames/FluxUnitFrames_Pet.lua#L202) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_PetAuraTooltip.lua:679](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L679) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_PetAuraTooltip.lua:680](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L680) | `RegisterEvent` | `"UNIT_PET"` |
| [UnitFrames/FluxUnitFrames_PetAuraTooltip.lua:681](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L681) | `RegisterUnitEvent` | `"UNIT_AURA", "pet"` |
| [UnitFrames/FluxUnitFrames_PetAuraTooltip.lua:683](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L683) | `RegisterEvent` | `"UNIT_AURA"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:104](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L104) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:173](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L173) | `RegisterUnitEvent` | `"UNIT_HEALTH", "pettarget"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:174](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L174) | `RegisterUnitEvent` | `"UNIT_MAXHEALTH", "pettarget"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:177](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L177) | `RegisterUnitEvent` | `"UNIT_CONNECTION", "pettarget"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:178](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L178) | `RegisterUnitEvent` | `"UNIT_FLAGS", "pettarget"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:179](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L179) | `RegisterUnitEvent` | `"UNIT_FACTION", "pettarget"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:180](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L180) | `RegisterUnitEvent` | `"UNIT_TARGET", "pet"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:181](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L181) | `RegisterUnitEvent` | `"UNIT_PET", "player"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:182](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L182) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_PetTarget.lua:183](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L183) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1027](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1027) | `RegisterEvent` | `"BAG_UPDATE_DELAYED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1028](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1028) | `RegisterEvent` | `"BANKFRAME_OPENED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1029](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1029) | `RegisterEvent` | `"BANKFRAME_CLOSED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1182](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1182) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1183](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1183) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1184](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1184) | `RegisterEvent` | `"ACTIVE_TALENT_GROUP_CHANGED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1185](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1185) | `RegisterEvent` | `"PLAYER_SPECIALIZATION_CHANGED"` |
| [UnitFrames/FluxUnitFrames_PlayerSpecClick.lua:1186](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1186) | `RegisterEvent` | `"PLAYER_TALENT_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:276](../../UnitFrames/FluxUnitFrames_Shared.lua#L276) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:277](../../UnitFrames/FluxUnitFrames_Shared.lua#L277) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:278](../../UnitFrames/FluxUnitFrames_Shared.lua#L278) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:1445](../../UnitFrames/FluxUnitFrames_Shared.lua#L1445) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:5330](../../UnitFrames/FluxUnitFrames_Shared.lua#L5330) | `RegisterUnitEvent` | `"UNIT_TARGET", "player"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:5332](../../UnitFrames/FluxUnitFrames_Shared.lua#L5332) | `RegisterEvent` | `"UNIT_TARGET"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:6173](../../UnitFrames/FluxUnitFrames_Shared.lua#L6173) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:6174](../../UnitFrames/FluxUnitFrames_Shared.lua#L6174) | `RegisterEvent` | `"PLAYER_FLAGS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:6220](../../UnitFrames/FluxUnitFrames_Shared.lua#L6220) | `RegisterEvent` | `"RAID_TARGET_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:7580](../../UnitFrames/FluxUnitFrames_Shared.lua#L7580) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:9462](../../UnitFrames/FluxUnitFrames_Shared.lua#L9462) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10142](../../UnitFrames/FluxUnitFrames_Shared.lua#L10142) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10143](../../UnitFrames/FluxUnitFrames_Shared.lua#L10143) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10144](../../UnitFrames/FluxUnitFrames_Shared.lua#L10144) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10145](../../UnitFrames/FluxUnitFrames_Shared.lua#L10145) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10187](../../UnitFrames/FluxUnitFrames_Shared.lua#L10187) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10188](../../UnitFrames/FluxUnitFrames_Shared.lua#L10188) | `RegisterEvent` | `"UI_SCALE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10189](../../UnitFrames/FluxUnitFrames_Shared.lua#L10189) | `RegisterEvent` | `"DISPLAY_SIZE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10190](../../UnitFrames/FluxUnitFrames_Shared.lua#L10190) | `RegisterEvent` | `"UPDATE_SHAPESHIFT_FORM"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10191](../../UnitFrames/FluxUnitFrames_Shared.lua#L10191) | `RegisterUnitEvent` | `"UNIT_HEALTH", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10192](../../UnitFrames/FluxUnitFrames_Shared.lua#L10192) | `RegisterUnitEvent` | `"UNIT_MAXHEALTH", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10193](../../UnitFrames/FluxUnitFrames_Shared.lua#L10193) | `RegisterUnitEvent` | `"UNIT_POWER_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10194](../../UnitFrames/FluxUnitFrames_Shared.lua#L10194) | `RegisterUnitEvent` | `"UNIT_MAXPOWER", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10195](../../UnitFrames/FluxUnitFrames_Shared.lua#L10195) | `RegisterUnitEvent` | `"UNIT_DISPLAYPOWER", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10203](../../UnitFrames/FluxUnitFrames_Shared.lua#L10203) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10204](../../UnitFrames/FluxUnitFrames_Shared.lua#L10204) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10208](../../UnitFrames/FluxUnitFrames_Shared.lua#L10208) | `RegisterUnitEvent` | `"UNIT_NAME_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10210](../../UnitFrames/FluxUnitFrames_Shared.lua#L10210) | `RegisterUnitEvent` | `"UNIT_CLASSIFICATION_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10211](../../UnitFrames/FluxUnitFrames_Shared.lua#L10211) | `RegisterUnitEvent` | `"UNIT_LEVEL", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10212](../../UnitFrames/FluxUnitFrames_Shared.lua#L10212) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10213](../../UnitFrames/FluxUnitFrames_Shared.lua#L10213) | `RegisterEvent` | `"UNIT_THREAT_LIST_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10215](../../UnitFrames/FluxUnitFrames_Shared.lua#L10215) | `RegisterUnitEvent` | `"UNIT_NAME_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10216](../../UnitFrames/FluxUnitFrames_Shared.lua#L10216) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10217](../../UnitFrames/FluxUnitFrames_Shared.lua#L10217) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10220](../../UnitFrames/FluxUnitFrames_Shared.lua#L10220) | `RegisterUnitEvent` | `"UNIT_TARGET", "target"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10225](../../UnitFrames/FluxUnitFrames_Shared.lua#L10225) | `RegisterUnitEvent` | `"UNIT_CLASSIFICATION_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10226](../../UnitFrames/FluxUnitFrames_Shared.lua#L10226) | `RegisterUnitEvent` | `"UNIT_LEVEL", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10231](../../UnitFrames/FluxUnitFrames_Shared.lua#L10231) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10233](../../UnitFrames/FluxUnitFrames_Shared.lua#L10233) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10235](../../UnitFrames/FluxUnitFrames_Shared.lua#L10235) | `RegisterUnitEvent` | `"UNIT_NAME_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10236](../../UnitFrames/FluxUnitFrames_Shared.lua#L10236) | `RegisterUnitEvent` | `"UNIT_CLASSIFICATION_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10237](../../UnitFrames/FluxUnitFrames_Shared.lua#L10237) | `RegisterUnitEvent` | `"UNIT_LEVEL", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10238](../../UnitFrames/FluxUnitFrames_Shared.lua#L10238) | `RegisterEvent` | `"PLAYER_LEVEL_UP"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10239](../../UnitFrames/FluxUnitFrames_Shared.lua#L10239) | `RegisterEvent` | `"UNIT_THREAT_LIST_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10241](../../UnitFrames/FluxUnitFrames_Shared.lua#L10241) | `RegisterUnitEvent` | `"UNIT_NAME_UPDATE", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10245](../../UnitFrames/FluxUnitFrames_Shared.lua#L10245) | `RegisterEvent` | `"PLAYER_FOCUS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10247](../../UnitFrames/FluxUnitFrames_Shared.lua#L10247) | `RegisterUnitEvent` | `"UNIT_TARGET", "focus"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10248](../../UnitFrames/FluxUnitFrames_Shared.lua#L10248) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10250](../../UnitFrames/FluxUnitFrames_Shared.lua#L10250) | `RegisterUnitEvent` | `"UNIT_CLASSIFICATION_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10251](../../UnitFrames/FluxUnitFrames_Shared.lua#L10251) | `RegisterUnitEvent` | `"UNIT_LEVEL", unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10254](../../UnitFrames/FluxUnitFrames_Shared.lua#L10254) | `RegisterEvent` | `"UNIT_PET"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10259](../../UnitFrames/FluxUnitFrames_Shared.lua#L10259) | `RegisterUnitEvent` | `"UNIT_NAME_UPDATE", "player", "pet"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10263](../../UnitFrames/FluxUnitFrames_Shared.lua#L10263) | `RegisterEvent` | `"PLAYER_REGEN_DISABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10264](../../UnitFrames/FluxUnitFrames_Shared.lua#L10264) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10265](../../UnitFrames/FluxUnitFrames_Shared.lua#L10265) | `RegisterEvent` | `"PLAYER_UPDATE_RESTING"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10266](../../UnitFrames/FluxUnitFrames_Shared.lua#L10266) | `RegisterEvent` | `"PLAYER_FLAGS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10270](../../UnitFrames/FluxUnitFrames_Shared.lua#L10270) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10271](../../UnitFrames/FluxUnitFrames_Shared.lua#L10271) | `RegisterEvent` | `"RAID_ROSTER_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10272](../../UnitFrames/FluxUnitFrames_Shared.lua#L10272) | `RegisterEvent` | `"PARTY_LEADER_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10276](../../UnitFrames/FluxUnitFrames_Shared.lua#L10276) | `RegisterEvent` | `"PARTY_LOOT_METHOD_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10280](../../UnitFrames/FluxUnitFrames_Shared.lua#L10280) | `RegisterUnitEvent` | `"UNIT_FACTION", frame.unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10281](../../UnitFrames/FluxUnitFrames_Shared.lua#L10281) | `RegisterUnitEvent` | `"PLAYER_FLAGS_CHANGED", frame.unit` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10285](../../UnitFrames/FluxUnitFrames_Shared.lua#L10285) | `RegisterEvent` | `"ZONE_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10286](../../UnitFrames/FluxUnitFrames_Shared.lua#L10286) | `RegisterEvent` | `"ZONE_CHANGED_NEW_AREA"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10287](../../UnitFrames/FluxUnitFrames_Shared.lua#L10287) | `RegisterEvent` | `"ZONE_CHANGED_INDOORS"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10288](../../UnitFrames/FluxUnitFrames_Shared.lua#L10288) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Shared.lua:10490](../../UnitFrames/FluxUnitFrames_Shared.lua#L10490) | `RegisterEvent` | `"CVAR_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Target.lua:19](../../UnitFrames/FluxUnitFrames_Target.lua#L19) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Target.lua:20](../../UnitFrames/FluxUnitFrames_Target.lua#L20) | `RegisterEvent` | `"UNIT_HEALTH"` |
| [UnitFrames/FluxUnitFrames_Target.lua:22](../../UnitFrames/FluxUnitFrames_Target.lua#L22) | `RegisterEvent` | `"UNIT_LEVEL"` |
| [UnitFrames/FluxUnitFrames_Target.lua:24](../../UnitFrames/FluxUnitFrames_Target.lua#L24) | `RegisterEvent` | `"UNIT_FACTION"` |
| [UnitFrames/FluxUnitFrames_Target.lua:26](../../UnitFrames/FluxUnitFrames_Target.lua#L26) | `RegisterEvent` | `"UNIT_CLASSIFICATION_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Target.lua:29](../../UnitFrames/FluxUnitFrames_Target.lua#L29) | `RegisterEvent` | `"PLAYER_FLAGS_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Target.lua:31](../../UnitFrames/FluxUnitFrames_Target.lua#L31) | `RegisterEvent` | `"GROUP_ROSTER_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Target.lua:32](../../UnitFrames/FluxUnitFrames_Target.lua#L32) | `RegisterEvent` | `"RAID_TARGET_UPDATE"` |
| [UnitFrames/FluxUnitFrames_Target.lua:34](../../UnitFrames/FluxUnitFrames_Target.lua#L34) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Target.lua:35](../../UnitFrames/FluxUnitFrames_Target.lua#L35) | `RegisterUnitEvent` | `"UNIT_AURA", unit` |
| [UnitFrames/FluxUnitFrames_Target.lua:36](../../UnitFrames/FluxUnitFrames_Target.lua#L36) | `RegisterUnitEvent` | `"UNIT_TARGET", unit` |
| [UnitFrames/FluxUnitFrames_Target.lua:39](../../UnitFrames/FluxUnitFrames_Target.lua#L39) | `RegisterUnitEvent` | `"UNIT_TARGETABLE_CHANGED", unit` |
| [UnitFrames/FluxUnitFrames_Target.lua:67](../../UnitFrames/FluxUnitFrames_Target.lua#L67) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Target.lua:68](../../UnitFrames/FluxUnitFrames_Target.lua#L68) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Target.lua:318](../../UnitFrames/FluxUnitFrames_Target.lua#L318) | `RegisterEvent` | `"PLAYER_TARGET_CHANGED"` |
| [UnitFrames/FluxUnitFrames_Target.lua:319](../../UnitFrames/FluxUnitFrames_Target.lua#L319) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |
| [UnitFrames/FluxUnitFrames_Target.lua:320](../../UnitFrames/FluxUnitFrames_Target.lua#L320) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [UnitFrames/FluxUnitFrames_TargetOfTarget.lua:130](../../UnitFrames/FluxUnitFrames_TargetOfTarget.lua#L130) | `RegisterEvent` | `"PLAYER_REGEN_ENABLED"` |
| [WindowMover/Engine.lua:991](../../WindowMover/Engine.lua#L991) | `RegisterEvent` | `"ADDON_LOADED"` |
| [WindowMover/Engine.lua:992](../../WindowMover/Engine.lua#L992) | `RegisterEvent` | `"PLAYER_ENTERING_WORLD"` |

## Declared interface candidates

Each source heading links back to its owning chapter. Use search for a particular method; use the chapter to understand its lifecycle and data invariants.

### AddonOptions/AceGUIWidget-FluxExtraButtonVisibility.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxExtraButtonVisibilityPanel_OnOptionsClosed` | [L366](../../AddonOptions/AceGUIWidget-FluxExtraButtonVisibility.lua#L366) |

### AddonOptions/AceGUIWidget-FluxInfoStatOrder.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxInfoStatOrder_RequestRefresh` | [L279](../../AddonOptions/AceGUIWidget-FluxInfoStatOrder.lua#L279) |

### AddonOptions/AceGUIWidget-FluxItemCurrencySlots.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxItemCurrencyTrackingifFthenF._RefreshSlotsUIFromAce` | [L566](../../AddonOptions/AceGUIWidget-FluxItemCurrencySlots.lua#L566) |

### AddonOptions/AceGUIWidget-FluxNCFlyoutPanel.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxNCFlyoutPanel_RequestRefresh` | [L1061](../../AddonOptions/AceGUIWidget-FluxNCFlyoutPanel.lua#L1061) |
| `_G.FluxNCFlyoutPanel_OnOptionsClosed` | [L1072](../../AddonOptions/AceGUIWidget-FluxNCFlyoutPanel.lua#L1072) |

### AddonOptions/AceGUIWidget-FluxRestockPanel.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxRestockPanel_OnOptionsClosed` | [L324](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L324) |
| `SchedulePanelRebuild` | [L367](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L367) |
| `ConfirmResetTierReference` | [L968](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L968) |
| `ScheduleBagCellRefresh` | [L2384](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2384) |
| `_G.FluxRestockPanel_RequestRefresh` | [L2585](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2585) |
| `_G.FluxRestockPanel_OnSpellReagentCacheReady` | [L2593](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2593) |
| `_G.FluxRestockPanel_IsTabVisible` | [L2603](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2603) |
| `_G.FluxRestockPanel_IsActive` | [L2607](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2607) |
| `_G.FluxRestockPanel_RefreshMerchantAvailability` | [L2611](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2611) |
| `_G.FluxRestockPanel_RefreshJunkLists` | [L2620](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2620) |
| `_G.FluxRestockPanel_RefreshCellData` | [L2627](../../AddonOptions/AceGUIWidget-FluxRestockPanel.lua#L2627) |

### AddonOptions/AceGUIWidget-FluxSpellBlacklistPanel.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxSpellBlacklistPanel_OnOptionsClosed` | [L595](../../AddonOptions/AceGUIWidget-FluxSpellBlacklistPanel.lua#L595) |

### AddonOptions/AceGUIWidget-FluxSpellBookSlotsPanel.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `trueendself._refreshHandler` | [L382](../../AddonOptions/AceGUIWidget-FluxSpellBookSlotsPanel.lua#L382) |
| `_G.FluxSpellBookSlotsPanel_OnOptionsClosed` | [L478](../../AddonOptions/AceGUIWidget-FluxSpellBookSlotsPanel.lua#L478) |

### AddonOptions/AceGUIWidget-FluxStanceBarOrderPanel.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxStanceBarOrderPanel_RequestRefresh` | [L845](../../AddonOptions/AceGUIWidget-FluxStanceBarOrderPanel.lua#L845) |
| `_G.FluxStanceBarOrderPanel_OnOptionsClosed` | [L856](../../AddonOptions/AceGUIWidget-FluxStanceBarOrderPanel.lua#L856) |

### AddonOptions/FluxLayoutPreviewUI.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `UI:DrawPreview` | [L1107](../../AddonOptions/FluxLayoutPreviewUI.lua#L1107) |
| `UI:OnPreviewFrameResize` | [L1442](../../AddonOptions/FluxLayoutPreviewUI.lua#L1442) |
| `UI:AttachToAceWidget` | [L1449](../../AddonOptions/FluxLayoutPreviewUI.lua#L1449) |
| `UI:DetachFromAceWidget` | [L1519](../../AddonOptions/FluxLayoutPreviewUI.lua#L1519) |
| `_G.FluxLayoutPreviewUI_OnOptionsClosed` | [L1552](../../AddonOptions/FluxLayoutPreviewUI.lua#L1552) |

### AddonOptions/FluxOptions.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `FluxOptions:IsOptionsUIReady` | [L78](../../AddonOptions/FluxOptions.lua#L78) |
| `FluxOptions:EnsureOptionsUI` | [L83](../../AddonOptions/FluxOptions.lua#L83) |
| `FluxOptions:GetModuleGen` | [L91](../../AddonOptions/FluxOptions.lua#L91) |
| `FluxOptions:ResolveModuleOptions` | [L96](../../AddonOptions/FluxOptions.lua#L96) |
| `FluxOptions:GetProfilesOptions` | [L115](../../AddonOptions/FluxOptions.lua#L115) |
| `FluxOptions:RefreshOpenPage` | [L122](../../AddonOptions/FluxOptions.lua#L122) |
| `FluxOptions:RegisterModuleOptions` | [L134](../../AddonOptions/FluxOptions.lua#L134) |
| `FluxOptions:GetDB` | [L149](../../AddonOptions/FluxOptions.lua#L149) |
| `FluxOptions:GetCharacterProfileName` | [L158](../../AddonOptions/FluxOptions.lua#L158) |
| `FluxOptions:IsCharacterProfileNameReady` | [L173](../../AddonOptions/FluxOptions.lua#L173) |
| `FluxOptions:EnforceProfileForLogin` | [L184](../../AddonOptions/FluxOptions.lua#L184) |
| `FluxOptions:IsCharacterSpecific` | [L225](../../AddonOptions/FluxOptions.lua#L225) |
| `FluxOptions:SetCharacterSpecific` | [L230](../../AddonOptions/FluxOptions.lua#L230) |
| `FluxOptions:IsActionbarsCharacterSpecific` | [L282](../../AddonOptions/FluxOptions.lua#L282) |
| `FluxOptions:GetActionbarsDB` | [L290](../../AddonOptions/FluxOptions.lua#L290) |
| `FluxOptions:SetActionbarsCharacterSpecific` | [L308](../../AddonOptions/FluxOptions.lua#L308) |
| `FluxOptions:RefreshActionbarsScopedModules` | [L349](../../AddonOptions/FluxOptions.lua#L349) |
| `FluxOptions:RefreshActionbarsAfterProfileChange` | [L390](../../AddonOptions/FluxOptions.lua#L390) |
| `FluxOptions:MigrateMicroMenuSettingsScopeFromLayoutOnce` | [L413](../../AddonOptions/FluxOptions.lua#L413) |
| `FluxOptions:IsMicroMenuSettingsCharacterSpecific` | [L427](../../AddonOptions/FluxOptions.lua#L427) |
| `FluxOptions:IsMicroMenuLayoutCharacterSpecific` | [L436](../../AddonOptions/FluxOptions.lua#L436) |
| `FluxOptions:GetMicroMenuDB` | [L440](../../AddonOptions/FluxOptions.lua#L440) |
| `FluxOptions:SetMicroMenuSettingsCharacterSpecific` | [L459](../../AddonOptions/FluxOptions.lua#L459) |
| `FluxOptions:SetMicroMenuLayoutCharacterSpecific` | [L493](../../AddonOptions/FluxOptions.lua#L493) |
| `FluxOptions:IsLayoutCharacterSpecific` | [L509](../../AddonOptions/FluxOptions.lua#L509) |
| `FluxOptions:GetLayoutDB` | [L517](../../AddonOptions/FluxOptions.lua#L517) |
| `FluxOptions:SetLayoutCharacterSpecific` | [L534](../../AddonOptions/FluxOptions.lua#L534) |
| `FluxOptions:ResetLayoutToDefaults` | [L563](../../AddonOptions/FluxOptions.lua#L563) |
| `FluxOptions:IsWindowMoverCharacterSpecific` | [L602](../../AddonOptions/FluxOptions.lua#L602) |
| `FluxOptions:GetWindowMoverDB` | [L610](../../AddonOptions/FluxOptions.lua#L610) |
| `FluxOptions:SetWindowMoverCharacterSpecific` | [L633](../../AddonOptions/FluxOptions.lua#L633) |
| `FluxOptions:ResetWindowMoverToDefaults` | [L661](../../AddonOptions/FluxOptions.lua#L661) |
| `FluxOptions:RefreshWindowMoverDependents` | [L682](../../AddonOptions/FluxOptions.lua#L682) |
| `FluxOptions:GetMicroMenuLayoutPosition` | [L691](../../AddonOptions/FluxOptions.lua#L691) |
| `FluxOptions:IsMicroMenuDetachedVerticalLayout` | [L707](../../AddonOptions/FluxOptions.lua#L707) |
| `FluxOptions:GetMicroMenuMinimapStripExpanded` | [L713](../../AddonOptions/FluxOptions.lua#L713) |
| `FluxOptions:SetMicroMenuMinimapStripExpanded` | [L719](../../AddonOptions/FluxOptions.lua#L719) |
| `FluxOptions:GetMicroMenuBesideChatColumns` | [L728](../../AddonOptions/FluxOptions.lua#L728) |
| `FluxOptions:GetInfoFramePlacement` | [L749](../../AddonOptions/FluxOptions.lua#L749) |
| `FluxOptions:GetInfoStatusSlot` | [L763](../../AddonOptions/FluxOptions.lua#L763) |
| `FluxOptions:GetStatusBarPosition` | [L773](../../AddonOptions/FluxOptions.lua#L773) |
| `FluxOptions:GetPlayerTargetPlacement` | [L789](../../AddonOptions/FluxOptions.lua#L789) |
| `FluxOptions:GetStanceBarPlacement` | [L802](../../AddonOptions/FluxOptions.lua#L802) |
| `FluxOptions:RefreshLayoutDependents` | [L821](../../AddonOptions/FluxOptions.lua#L821) |
| `FluxOptions:RefreshMicroMenuScopedModules` | [L825](../../AddonOptions/FluxOptions.lua#L825) |
| `FluxOptions:ResetMicroMenuLayoutToDefaults` | [L942](../../AddonOptions/FluxOptions.lua#L942) |
| `FluxOptions:RefreshMicroMenuAfterProfileChange` | [L959](../../AddonOptions/FluxOptions.lua#L959) |
| `FluxOptions:RefreshLayoutScopedModulesAfterProfileChange` | [L964](../../AddonOptions/FluxOptions.lua#L964) |
| `FluxOptions:IsRaidFramesCharacterSpecific` | [L985](../../AddonOptions/FluxOptions.lua#L985) |
| `FluxOptions:GetRaidFrameDB` | [L992](../../AddonOptions/FluxOptions.lua#L992) |
| `FluxOptions:SetRaidFrameCharacterSpecific` | [L1009](../../AddonOptions/FluxOptions.lua#L1009) |
| `FluxOptions:RefreshRaidFrameScopedModules` | [L1037](../../AddonOptions/FluxOptions.lua#L1037) |
| `FluxOptions:ResetRaidFramesToDefaults` | [L1046](../../AddonOptions/FluxOptions.lua#L1046) |
| `FluxOptions:RefreshRaidFramesAfterProfileChange` | [L1063](../../AddonOptions/FluxOptions.lua#L1063) |
| `FluxOptions:IsUnitFramesCharacterSpecific` | [L1084](../../AddonOptions/FluxOptions.lua#L1084) |
| `FluxOptions:GetUnitFrameDB` | [L1091](../../AddonOptions/FluxOptions.lua#L1091) |
| `FluxOptions:SetUnitFrameCharacterSpecific` | [L1108](../../AddonOptions/FluxOptions.lua#L1108) |
| `FluxOptions:RefreshUnitFrameScopedModules` | [L1136](../../AddonOptions/FluxOptions.lua#L1136) |
| `FluxOptions:ResetUnitFramesToDefaults` | [L1145](../../AddonOptions/FluxOptions.lua#L1145) |
| `FluxOptions:RefreshUnitFramesAfterProfileChange` | [L1162](../../AddonOptions/FluxOptions.lua#L1162) |
| `FluxOptions:GetItemCurrencyDB` | [L1188](../../AddonOptions/FluxOptions.lua#L1188) |
| `FluxOptions:IsStatusBarsCharacterSpecific` | [L1273](../../AddonOptions/FluxOptions.lua#L1273) |
| `FluxOptions:GetStatusBarSettingsDB` | [L1281](../../AddonOptions/FluxOptions.lua#L1281) |
| `FluxOptions:SetStatusBarsCharacterSpecific` | [L1298](../../AddonOptions/FluxOptions.lua#L1298) |
| `_G.FluxStatusBar_ScheduleActionStripAnchorSettle` | [L1358](../../AddonOptions/FluxOptions.lua#L1358) |
| `FluxOptions:RefreshStatusBarScopedModules` | [L1381](../../AddonOptions/FluxOptions.lua#L1381) |
| `FluxOptions:ResetStatusBarsToDefaults` | [L1385](../../AddonOptions/FluxOptions.lua#L1385) |
| `FluxOptions:RefreshStatusBarsAfterProfileChange` | [L1416](../../AddonOptions/FluxOptions.lua#L1416) |
| `FluxOptions:GetConfigStatusText` | [L1460](../../AddonOptions/FluxOptions.lua#L1460) |
| `FluxOptions_ApplyConfigWindowAppearance` | [L1465](../../AddonOptions/FluxOptions.lua#L1465) |
| `_G.FluxOptions_OnOptionsClosed` | [L1477](../../AddonOptions/FluxOptions.lua#L1477) |
| `FluxOptions:ShowConfig` | [L1509](../../AddonOptions/FluxOptions.lua#L1509) |
| `FluxOptions:ToggleConfig` | [L1519](../../AddonOptions/FluxOptions.lua#L1519) |
| `FluxOptions:CloseConfig` | [L1534](../../AddonOptions/FluxOptions.lua#L1534) |
| `FluxOptions:OpenToMicroMenuTab` | [L1542](../../AddonOptions/FluxOptions.lua#L1542) |
| `FluxOptions:OpenToVendorTab` | [L1547](../../AddonOptions/FluxOptions.lua#L1547) |
| `FluxOptions:OpenToSalvageTab` | [L1552](../../AddonOptions/FluxOptions.lua#L1552) |
| `FluxOptions:OpenToStatusBarsTab` | [L1557](../../AddonOptions/FluxOptions.lua#L1557) |
| `FluxOptions:OpenToBindingTab` | [L1562](../../AddonOptions/FluxOptions.lua#L1562) |
| `FluxOptions:OpenToRaidFrameTab` | [L1567](../../AddonOptions/FluxOptions.lua#L1567) |
| `FluxOptions:OpenToActionBarsTab` | [L1572](../../AddonOptions/FluxOptions.lua#L1572) |
| `FluxOptions:OpenToActionBarsBindingsTab` | [L1576](../../AddonOptions/FluxOptions.lua#L1576) |
| `FluxOptions:OpenToFluxWindowTab` | [L1581](../../AddonOptions/FluxOptions.lua#L1581) |
| `FluxOptions:OpenToDamageMeterTab` | [L1586](../../AddonOptions/FluxOptions.lua#L1586) |
| `FluxOptions:OpenBlizzardOptions` | [L1592](../../AddonOptions/FluxOptions.lua#L1592) |
| `ACR:NotifyChange` | [L1747](../../AddonOptions/FluxOptions.lua#L1747) |
| `FluxOptions.EnsureSavedConfiguration` | [L1830](../../AddonOptions/FluxOptions.lua#L1830) |

### AddonOptions/FluxOptionsActionBars.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `AB.ActionbarsDB` | [L9](../../AddonOptions/FluxOptionsActionBars.lua#L9) |
| `AB.Notify` | [L16](../../AddonOptions/FluxOptionsActionBars.lua#L16) |
| `AB.RankSupported` | [L23](../../AddonOptions/FluxOptionsActionBars.lua#L23) |
| `AB.IsPreDF` | [L29](../../AddonOptions/FluxOptionsActionBars.lua#L29) |
| `AB.MouseoverCast` | [L39](../../AddonOptions/FluxOptionsActionBars.lua#L39) |

### AddonOptions/FluxOptionsActionBars_Bar.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `AB.GetBarGroup` | [L20](../../AddonOptions/FluxOptionsActionBars_Bar.lua#L20) |

### AddonOptions/FluxOptionsActionBars_Bindings.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `AB.GetBindingsGroup` | [L5](../../AddonOptions/FluxOptionsActionBars_Bindings.lua#L5) |

### AddonOptions/FluxOptionsActionBars_Extra.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `AB.GetExtraGroup` | [L5](../../AddonOptions/FluxOptionsActionBars_Extra.lua#L5) |

### AddonOptions/FluxOptionsActionBars_Stance.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `AB.GetStanceGroup` | [L5](../../AddonOptions/FluxOptionsActionBars_Stance.lua#L5) |

### AddonOptions/FluxOptionsCatalog.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `C.HelpText` | [L303](../../AddonOptions/FluxOptionsCatalog.lua#L303) |

### AddonOptions/FluxOptionsFramePreview.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `Preview.Create` | [L431](../../AddonOptions/FluxOptionsFramePreview.lua#L431) |
| `ui.retryPreview` | [L436](../../AddonOptions/FluxOptionsFramePreview.lua#L436) |
| `ui:Update` | [L494](../../AddonOptions/FluxOptionsFramePreview.lua#L494) |
| `ui:SelectPart` | [L498](../../AddonOptions/FluxOptionsFramePreview.lua#L498) |

### AddonOptions/FluxOptionsNameplatePreview.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `Preview.Create` | [L766](../../AddonOptions/FluxOptionsNameplatePreview.lua#L766) |
| `ui:Update` | [L832](../../AddonOptions/FluxOptionsNameplatePreview.lua#L832) |
| `ui:SelectPart` | [L839](../../AddonOptions/FluxOptionsNameplatePreview.lua#L839) |
| `ui:HoverSetting` | [L852](../../AddonOptions/FluxOptionsNameplatePreview.lua#L852) |

### AddonOptions/FluxOptionsNameplates.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `option.setoption.set` | [L144](../../AddonOptions/FluxOptionsNameplates.lua#L144) |

### AddonOptions/FluxOptionsNavigation.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `N.Route` | [L6](../../AddonOptions/FluxOptionsNavigation.lua#L6) |
| `N.FramePartRoute` | [L18](../../AddonOptions/FluxOptionsNavigation.lua#L18) |
| `N.Generation` | [L62](../../AddonOptions/FluxOptionsNavigation.lua#L62) |
| `endifcheckAvailabilityortab.checkAvailabilityornottab.noticeandnottab.actionthenview.hidden` | [L99](../../AddonOptions/FluxOptionsNavigation.lua#L99) |
| `N.Resolve` | [L107](../../AddonOptions/FluxOptionsNavigation.lua#L107) |
| `viewendifentry.checkAvailabilitythengroup.hidden` | [L135](../../AddonOptions/FluxOptionsNavigation.lua#L135) |

### AddonOptions/FluxOptionsRaidFrame.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `ns.FluxOptionsBuildPartyRaidTab` | [L93](../../AddonOptions/FluxOptionsRaidFrame.lua#L93) |

### AddonOptions/FluxOptionsRender.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `endrow.Refresh` | [L547](../../AddonOptions/FluxOptionsRender.lua#L547) |
| `endrow.Refresh` | [L655](../../AddonOptions/FluxOptionsRender.lua#L655) |
| `more.Refresh` | [L743](../../AddonOptions/FluxOptionsRender.lua#L743) |
| `R.SourceHidden` | [L805](../../AddonOptions/FluxOptionsRender.lua#L805) |
| `R.ListSubpages` | [L809](../../AddonOptions/FluxOptionsRender.lua#L809) |
| `R.Search` | [L857](../../AddonOptions/FluxOptionsRender.lua#L857) |
| `R.Build` | [L891](../../AddonOptions/FluxOptionsRender.lua#L891) |
| `page:ContentWidth` | [L911](../../AddonOptions/FluxOptionsRender.lua#L911) |
| `page:Layout` | [L921](../../AddonOptions/FluxOptionsRender.lua#L921) |
| `page:Refresh` | [L1114](../../AddonOptions/FluxOptionsRender.lua#L1114) |
| `page:SetQuery` | [L1118](../../AddonOptions/FluxOptionsRender.lua#L1118) |
| `page:FocusPart` | [L1123](../../AddonOptions/FluxOptionsRender.lua#L1123) |
| `page:SetActive` | [L1138](../../AddonOptions/FluxOptionsRender.lua#L1138) |
| `page:Release` | [L1174](../../AddonOptions/FluxOptionsRender.lua#L1174) |

### AddonOptions/FluxOptionsSalvage.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `_G.FluxOptionsSalvageGroup` | [L82](../../AddonOptions/FluxOptionsSalvage.lua#L82) |

### AddonOptions/FluxOptionsShell.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `Shell:IsShown` | [L51](../../AddonOptions/FluxOptionsShell.lua#L51) |
| `Shell:SetStatus` | [L55](../../AddonOptions/FluxOptionsShell.lua#L55) |
| `Shell:ApplyFluxBorder` | [L61](../../AddonOptions/FluxOptionsShell.lua#L61) |
| `Shell:ApplyAccent` | [L66](../../AddonOptions/FluxOptionsShell.lua#L66) |
| `Shell:PaintSelection` | [L75](../../AddonOptions/FluxOptionsShell.lua#L75) |
| `Shell:PaintTabs` | [L87](../../AddonOptions/FluxOptionsShell.lua#L87) |
| `Shell:ContentWidth` | [L99](../../AddonOptions/FluxOptionsShell.lua#L99) |
| `Shell:ViewHeight` | [L106](../../AddonOptions/FluxOptionsShell.lua#L106) |
| `Shell:ReleaseCache` | [L113](../../AddonOptions/FluxOptionsShell.lua#L113) |
| `Shell:OnHidden` | [L144](../../AddonOptions/FluxOptionsShell.lua#L144) |
| `Shell:Hide` | [L156](../../AddonOptions/FluxOptionsShell.lua#L156) |
| `Shell:Remember` | [L163](../../AddonOptions/FluxOptionsShell.lua#L163) |
| `Shell:ResolveGroup` | [L171](../../AddonOptions/FluxOptionsShell.lua#L171) |
| `Shell:SubpagesFor` | [L189](../../AddonOptions/FluxOptionsShell.lua#L189) |
| `Shell:Query` | [L200](../../AddonOptions/FluxOptionsShell.lua#L200) |
| `Shell:PageMatches` | [L207](../../AddonOptions/FluxOptionsShell.lua#L207) |
| `Shell:ContentQuery` | [L242](../../AddonOptions/FluxOptionsShell.lua#L242) |
| `Shell:NavMatches` | [L259](../../AddonOptions/FluxOptionsShell.lua#L259) |
| `Shell:ToggleCategory` | [L278](../../AddonOptions/FluxOptionsShell.lua#L278) |
| `Shell:FilterSidebar` | [L284](../../AddonOptions/FluxOptionsShell.lua#L284) |
| `Shell:SearchChanged` | [L353](../../AddonOptions/FluxOptionsShell.lua#L353) |
| `Shell:LayoutContent` | [L378](../../AddonOptions/FluxOptionsShell.lua#L378) |
| `Shell:RefreshFramePreview` | [L426](../../AddonOptions/FluxOptionsShell.lua#L426) |
| `Shell:SelectFramePreviewPart` | [L435](../../AddonOptions/FluxOptionsShell.lua#L435) |
| `Shell:EditFramePart` | [L441](../../AddonOptions/FluxOptionsShell.lua#L441) |
| `Shell:LayoutTabs` | [L456](../../AddonOptions/FluxOptionsShell.lua#L456) |
| `Shell:ShowPage` | [L527](../../AddonOptions/FluxOptionsShell.lua#L527) |
| `page.onLayout` | [L640](../../AddonOptions/FluxOptionsShell.lua#L640) |
| `thenpage.onPartSelected` | [L646](../../AddonOptions/FluxOptionsShell.lua#L646) |
| `Shell:Select` | [L670](../../AddonOptions/FluxOptionsShell.lua#L670) |
| `Shell:RefreshOpenPageNow` | [L687](../../AddonOptions/FluxOptionsShell.lua#L687) |
| `Shell:RefreshOpenPage` | [L714](../../AddonOptions/FluxOptionsShell.lua#L714) |
| `Shell:Relayout` | [L730](../../AddonOptions/FluxOptionsShell.lua#L730) |
| `Shell:BuildSidebar` | [L745](../../AddonOptions/FluxOptionsShell.lua#L745) |
| `Shell:EnsureFrame` | [L990](../../AddonOptions/FluxOptionsShell.lua#L990) |
| `Shell:Show` | [L1285](../../AddonOptions/FluxOptionsShell.lua#L1285) |
| `Shell:Open` | [L1307](../../AddonOptions/FluxOptionsShell.lua#L1307) |

### AddonOptions/FluxOptionsSkin.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `Skin.IsForever` | [L7](../../AddonOptions/FluxOptionsSkin.lua#L7) |
| `Skin.CreateWindow` | [L38](../../AddonOptions/FluxOptionsSkin.lua#L38) |
| `Skin.CreateInset` | [L58](../../AddonOptions/FluxOptionsSkin.lua#L58) |
| `Skin.PaintTab` | [L62](../../AddonOptions/FluxOptionsSkin.lua#L62) |
| `Skin.CreateTab` | [L76](../../AddonOptions/FluxOptionsSkin.lua#L76) |
| `Skin.SetTabText` | [L84](../../AddonOptions/FluxOptionsSkin.lua#L84) |
| `Skin.SizeTab` | [L88](../../AddonOptions/FluxOptionsSkin.lua#L88) |
| `Skin.StyleHeader` | [L99](../../AddonOptions/FluxOptionsSkin.lua#L99) |
| `row.SetExpanded` | [L110](../../AddonOptions/FluxOptionsSkin.lua#L110) |
| `Skin.StyleScrollBar` | [L115](../../AddonOptions/FluxOptionsSkin.lua#L115) |
| `Skin.StyleCategory` | [L132](../../AddonOptions/FluxOptionsSkin.lua#L132) |
| `Skin.StyleSystemButton` | [L141](../../AddonOptions/FluxOptionsSkin.lua#L141) |
| `Skin.PaintNav` | [L146](../../AddonOptions/FluxOptionsSkin.lua#L146) |

### AddonOptions/FluxOptionsUnitFrames.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `ns.FluxOptionsThreatVisibilityOption` | [L170](../../AddonOptions/FluxOptionsUnitFrames.lua#L170) |
| `opt.set` | [L298](../../AddonOptions/FluxOptionsUnitFrames.lua#L298) |

### AddonOptions/FluxOptionsWidgets.lua

Owner: [26-options-map.md](../26-options-map.md).

| Declaration | Source |
|---|---|
| `W.Solid` | [L24](../../AddonOptions/FluxOptionsWidgets.lua#L24) |
| `W.Accent` | [L28](../../AddonOptions/FluxOptionsWidgets.lua#L28) |
| `W.OnAccent` | [L36](../../AddonOptions/FluxOptionsWidgets.lua#L36) |
| `W.ReleaseAccent` | [L42](../../AddonOptions/FluxOptionsWidgets.lua#L42) |
| `W.RefreshAccent` | [L46](../../AddonOptions/FluxOptionsWidgets.lua#L46) |
| `W.HasAtlas` | [L52](../../AddonOptions/FluxOptionsWidgets.lua#L52) |
| `W.ApplyBackdrop` | [L79](../../AddonOptions/FluxOptionsWidgets.lua#L79) |
| `W.HideTooltip` | [L93](../../AddonOptions/FluxOptionsWidgets.lua#L93) |
| `W.ShowTooltip` | [L99](../../AddonOptions/FluxOptionsWidgets.lua#L99) |
| `W.CreateRow` | [L121](../../AddonOptions/FluxOptionsWidgets.lua#L121) |
| `W.PaintStripe` | [L131](../../AddonOptions/FluxOptionsWidgets.lua#L131) |
| `W.CreateHeader` | [L142](../../AddonOptions/FluxOptionsWidgets.lua#L142) |
| `row.SetExpanded` | [L161](../../AddonOptions/FluxOptionsWidgets.lua#L161) |
| `row:SetPartSelected` | [L162](../../AddonOptions/FluxOptionsWidgets.lua#L162) |
| `textrow.SetLabel` | [L175](../../AddonOptions/FluxOptionsWidgets.lua#L175) |
| `W.CreateDescription` | [L183](../../AddonOptions/FluxOptionsWidgets.lua#L183) |
| `textrow.SetBody` | [L192](../../AddonOptions/FluxOptionsWidgets.lua#L192) |
| `endrow.LayoutHeight` | [L203](../../AddonOptions/FluxOptionsWidgets.lua#L203) |
| `W.CreateSectionCard` | [L216](../../AddonOptions/FluxOptionsWidgets.lua#L216) |
| `W.CreateEmpty` | [L224](../../AddonOptions/FluxOptionsWidgets.lua#L224) |
| `W.CreateToggle` | [L249](../../AddonOptions/FluxOptionsWidgets.lua#L249) |
| `row.SetLabel` | [L288](../../AddonOptions/FluxOptionsWidgets.lua#L288) |
| `endrow.SetDescription` | [L292](../../AddonOptions/FluxOptionsWidgets.lua#L292) |
| `endrow.SetValue` | [L295](../../AddonOptions/FluxOptionsWidgets.lua#L295) |
| `endrow.GetValue` | [L299](../../AddonOptions/FluxOptionsWidgets.lua#L299) |
| `returnvalueendrow.SetDisabled` | [L302](../../AddonOptions/FluxOptionsWidgets.lua#L302) |
| `endrow.SetOnChange` | [L307](../../AddonOptions/FluxOptionsWidgets.lua#L307) |
| `W.CloseDropdown` | [L335](../../AddonOptions/FluxOptionsWidgets.lua#L335) |
| `W.CreateDropdown` | [L364](../../AddonOptions/FluxOptionsWidgets.lua#L364) |
| `item.valueinfo.func` | [L523](../../AddonOptions/FluxOptionsWidgets.lua#L523) |
| `row.SetLabel` | [L541](../../AddonOptions/FluxOptionsWidgets.lua#L541) |
| `endrow.SetDescription` | [L545](../../AddonOptions/FluxOptionsWidgets.lua#L545) |
| `endrow.SetGetter` | [L548](../../AddonOptions/FluxOptionsWidgets.lua#L548) |
| `endrow.SetValue` | [L552](../../AddonOptions/FluxOptionsWidgets.lua#L552) |
| `endrow.SetDisabled` | [L556](../../AddonOptions/FluxOptionsWidgets.lua#L556) |
| `endrow.SetOnChange` | [L560](../../AddonOptions/FluxOptionsWidgets.lua#L560) |
| `W.CreateSlider` | [L584](../../AddonOptions/FluxOptionsWidgets.lua#L584) |
| `row.SetLabel` | [L680](../../AddonOptions/FluxOptionsWidgets.lua#L680) |
| `endrow.SetDescription` | [L684](../../AddonOptions/FluxOptionsWidgets.lua#L684) |
| `endrow.Configure` | [L687](../../AddonOptions/FluxOptionsWidgets.lua#L687) |
| `endrow.SetValue` | [L706](../../AddonOptions/FluxOptionsWidgets.lua#L706) |
| `endrow.SetDisabled` | [L716](../../AddonOptions/FluxOptionsWidgets.lua#L716) |
| `endrow.SetOnChange` | [L721](../../AddonOptions/FluxOptionsWidgets.lua#L721) |
| `fnendrow.SetOnCommit` | [L724](../../AddonOptions/FluxOptionsWidgets.lua#L724) |
| `W.CreateColor` | [L733](../../AddonOptions/FluxOptionsWidgets.lua#L733) |
| `hasAlphaandtrueorfalseColorPickerFrame.func` | [L804](../../AddonOptions/FluxOptionsWidgets.lua#L804) |
| `endColorPickerFrame.cancelFunc` | [L808](../../AddonOptions/FluxOptionsWidgets.lua#L808) |
| `row.SetLabel` | [L823](../../AddonOptions/FluxOptionsWidgets.lua#L823) |
| `endrow.SetDescription` | [L827](../../AddonOptions/FluxOptionsWidgets.lua#L827) |
| `endrow.SetHasAlpha` | [L830](../../AddonOptions/FluxOptionsWidgets.lua#L830) |
| `vandtrueorfalseendrow.SetValue` | [L833](../../AddonOptions/FluxOptionsWidgets.lua#L833) |
| `endrow.SetDisabled` | [L840](../../AddonOptions/FluxOptionsWidgets.lua#L840) |
| `endrow.SetOnChange` | [L845](../../AddonOptions/FluxOptionsWidgets.lua#L845) |
| `W.CreateButton` | [L852](../../AddonOptions/FluxOptionsWidgets.lua#L852) |
| `row.SetLabel` | [L899](../../AddonOptions/FluxOptionsWidgets.lua#L899) |
| `endrow.SetButtonText` | [L903](../../AddonOptions/FluxOptionsWidgets.lua#L903) |
| `endrow.SetDescription` | [L907](../../AddonOptions/FluxOptionsWidgets.lua#L907) |
| `endrow.SetDisabled` | [L910](../../AddonOptions/FluxOptionsWidgets.lua#L910) |
| `endrow.SetOnClick` | [L915](../../AddonOptions/FluxOptionsWidgets.lua#L915) |
| `W.CreateInput` | [L921](../../AddonOptions/FluxOptionsWidgets.lua#L921) |
| `row.SetLabel` | [L962](../../AddonOptions/FluxOptionsWidgets.lua#L962) |
| `endrow.SetDescription` | [L966](../../AddonOptions/FluxOptionsWidgets.lua#L966) |
| `endrow.SetValue` | [L969](../../AddonOptions/FluxOptionsWidgets.lua#L969) |
| `endrow.SetDisabled` | [L972](../../AddonOptions/FluxOptionsWidgets.lua#L972) |
| `endrow.SetOnCommit` | [L978](../../AddonOptions/FluxOptionsWidgets.lua#L978) |
| `W.CreateMoreButton` | [L984](../../AddonOptions/FluxOptionsWidgets.lua#L984) |
| `endrow.SetOpen` | [L994](../../AddonOptions/FluxOptionsWidgets.lua#L994) |
| `row.SetOnClick` | [L1004](../../AddonOptions/FluxOptionsWidgets.lua#L1004) |
| `W.CreateScroll` | [L1012](../../AddonOptions/FluxOptionsWidgets.lua#L1012) |
| `api:SetContentHeight` | [L1066](../../AddonOptions/FluxOptionsWidgets.lua#L1066) |
| `api:GetContentWidth` | [L1078](../../AddonOptions/FluxOptionsWidgets.lua#L1078) |
| `api:GetViewHeight` | [L1085](../../AddonOptions/FluxOptionsWidgets.lua#L1085) |
| `api:ResetScroll` | [L1088](../../AddonOptions/FluxOptionsWidgets.lua#L1088) |
| `api:ScrollTo` | [L1091](../../AddonOptions/FluxOptionsWidgets.lua#L1091) |

### BaganatorCompat/FluxBaganator_BankRestock.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.ForEachBaganatorBankView` | [L77](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L77) |
| `Compat.GetActiveBaganatorBankView` | [L126](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L126) |
| `Compat.SyncBaganatorBankLive` | [L148](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L148) |
| `Compat.AttachBankRestockButton` | [L173](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L173) |
| `bankView.UpdateTransferButtonbankView.UpdateTransferButton` | [L193](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L193) |
| `bankView.OnTabFinishedbankView.OnTabFinished` | [L203](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L203) |
| `Compat.FinalizeBankRestock` | [L265](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L265) |
| `Compat.InitBankRestock` | [L271](../../BaganatorCompat/FluxBaganator_BankRestock.lua#L271) |

### BaganatorCompat/FluxBaganator_CategoryIcons.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `origfontString.GetUnboundedStringWidth` | [L65](../../BaganatorCompat/FluxBaganator_CategoryIcons.lua#L65) |
| `Compat.ApplyCategoryLabelIcon` | [L129](../../BaganatorCompat/FluxBaganator_CategoryIcons.lua#L129) |
| `label.SetWidthlabel.SetWidth` | [L174](../../BaganatorCompat/FluxBaganator_CategoryIcons.lua#L174) |
| `Compat.InitCategoryIcons` | [L222](../../BaganatorCompat/FluxBaganator_CategoryIcons.lua#L222) |

### BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.FilterProtectedVendorMatches` | [L16](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L16) |
| `view.RunActionview.RunAction` | [L94](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L94) |
| `view.Transferview.Transfer` | [L107](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L107) |
| `view.TransferCategoryview.TransferCategory` | [L120](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L120) |
| `mixin.OnClickmixin.OnClick` | [L137](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L137) |
| `mixin.OnEntermixin.OnEnter` | [L147](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L147) |
| `mixin.OnLeavemixin.OnLeave` | [L161](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L161) |
| `Compat.WrapExistingBaganatorViews` | [L214](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L214) |
| `Compat.RefreshFluxCategoryLabels` | [L218](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L218) |
| `Compat.InitCategoryVendorBlock` | [L222](../../BaganatorCompat/FluxBaganator_CategoryVendorBlock.lua#L222) |

### BaganatorCompat/FluxBaganator_ConsumablesCategories.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.SyncConsumablesCategories` | [L231](../../BaganatorCompat/FluxBaganator_ConsumablesCategories.lua#L231) |
| `Compat.InitConsumablesCategories` | [L375](../../BaganatorCompat/FluxBaganator_ConsumablesCategories.lua#L375) |

### BaganatorCompat/FluxBaganator_EquipmentSetSection.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.EnsureEquipmentSetSection` | [L147](../../BaganatorCompat/FluxBaganator_EquipmentSetSection.lua#L147) |
| `Compat.InitEquipmentSetSection` | [L192](../../BaganatorCompat/FluxBaganator_EquipmentSetSection.lua#L192) |

### BaganatorCompat/FluxBaganator_GearSetContext.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.ShouldFadeProtectedGearSetAtVendor` | [L40](../../BaganatorCompat/FluxBaganator_GearSetContext.lua#L40) |
| `Compat.InstallBaganatorItemContextOverride` | [L77](../../BaganatorCompat/FluxBaganator_GearSetContext.lua#L77) |
| `button.GetItemContextMatchResultbutton.GetItemContextMatchResult` | [L84](../../BaganatorCompat/FluxBaganator_GearSetContext.lua#L84) |
| `Compat.InitGearSetContext` | [L101](../../BaganatorCompat/FluxBaganator_GearSetContext.lua#L101) |

### BaganatorCompat/FluxBaganator_GearSets.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.GetCategoryIcon` | [L58](../../BaganatorCompat/FluxBaganator_GearSets.lua#L58) |
| `Compat.IsFluxManagedSetName` | [L65](../../BaganatorCompat/FluxBaganator_GearSets.lua#L65) |
| `Compat.IsFluxRespecCategorySourceKey` | [L72](../../BaganatorCompat/FluxBaganator_GearSets.lua#L72) |
| `Compat.RebuildGearSetInfo` | [L374](../../BaganatorCompat/FluxBaganator_GearSets.lua#L374) |
| `Compat.InitGearSets` | [L506](../../BaganatorCompat/FluxBaganator_GearSets.lua#L506) |

### BaganatorCompat/FluxBaganator_GearSetShield.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.RefreshShieldOnBaganatorButton` | [L90](../../BaganatorCompat/FluxBaganator_GearSetShield.lua#L90) |
| `Compat.RefreshVisibleGearSetShields` | [L94](../../BaganatorCompat/FluxBaganator_GearSetShield.lua#L94) |
| `Compat.RequestGearSetShieldRefresh` | [L104](../../BaganatorCompat/FluxBaganator_GearSetShield.lua#L104) |
| `Compat.ConfigureBaganatorGearSetCorners` | [L158](../../BaganatorCompat/FluxBaganator_GearSetShield.lua#L158) |
| `Compat.InitGearSetShield` | [L200](../../BaganatorCompat/FluxBaganator_GearSetShield.lua#L200) |

### BaganatorCompat/FluxBaganator_ItemViews.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.TrackBaganatorView` | [L43](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L43) |
| `Compat.ForEachVisibleBaganatorView` | [L66](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L66) |
| `Compat.ResolveBaganatorItemButtonSlot` | [L95](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L95) |
| `Compat.ForEachRegisteredBaganatorItemButton` | [L164](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L164) |
| `Compat.ForEachBaganatorItemButton` | [L190](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L190) |
| `Compat.ForEachVisibleItemButton` | [L280](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L280) |
| `Compat.InitBaganatorViewTracking` | [L307](../../BaganatorCompat/FluxBaganator_ItemViews.lua#L307) |

### BaganatorCompat/FluxBaganator_Junk.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.RequestBaganatorRefresh` | [L25](../../BaganatorCompat/FluxBaganator_Junk.lua#L25) |
| `Compat.RequestBaganatorCategoryDataRefresh` | [L46](../../BaganatorCompat/FluxBaganator_Junk.lua#L46) |
| `Compat.ConfigureBaganatorJunkDetector` | [L81](../../BaganatorCompat/FluxBaganator_Junk.lua#L81) |
| `Compat.InitJunk` | [L112](../../BaganatorCompat/FluxBaganator_Junk.lua#L112) |

### BaganatorCompat/FluxBaganator_Protection.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.InvalidateBaganatorProtectionCache` | [L57](../../BaganatorCompat/FluxBaganator_Protection.lua#L57) |
| `Compat.InstallBaganatorItemButtonProtection` | [L168](../../BaganatorCompat/FluxBaganator_Protection.lua#L168) |
| `Compat.InstallBaganatorItemButtonListeners` | [L184](../../BaganatorCompat/FluxBaganator_Protection.lua#L184) |
| `Compat.RefreshBaganatorClickGuards` | [L221](../../BaganatorCompat/FluxBaganator_Protection.lua#L221) |
| `Compat.RefreshBaganatorGearSetProtection` | [L227](../../BaganatorCompat/FluxBaganator_Protection.lua#L227) |
| `Compat.RequestBaganatorProtectionRefresh` | [L235](../../BaganatorCompat/FluxBaganator_Protection.lua#L235) |
| `_G.SellCursorItem_G.SellCursorItem` | [L257](../../BaganatorCompat/FluxBaganator_Protection.lua#L257) |
| `Compat.FinalizeBaganatorIntegration` | [L285](../../BaganatorCompat/FluxBaganator_Protection.lua#L285) |
| `Compat.InitProtection` | [L296](../../BaganatorCompat/FluxBaganator_Protection.lua#L296) |

### BaganatorCompat/Loader.lua

Owner: [24-baganator-compat.md](../24-baganator-compat.md).

| Declaration | Source |
|---|---|
| `Compat.Init` | [L16](../../BaganatorCompat/Loader.lua#L16) |

### Bars/BadgeHost.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `BadgeHost.PrepareSecureAuraForSlot` | [L648](../../Bars/BadgeHost.lua#L648) |
| `BadgeHost.SetSlotBadges` | [L839](../../Bars/BadgeHost.lua#L839) |
| `BadgeHost.ApplyMap` | [L858](../../Bars/BadgeHost.lua#L858) |
| `BadgeHost.ClearSlot` | [L872](../../Bars/BadgeHost.lua#L872) |
| `BadgeHost.GetSlotBadges` | [L876](../../Bars/BadgeHost.lua#L876) |
| `BadgeHost.HasAny` | [L880](../../Bars/BadgeHost.lua#L880) |
| `BadgeHost.EachIndexedBody` | [L884](../../Bars/BadgeHost.lua#L884) |
| `BadgeHost.NotifyDisplay` | [L905](../../Bars/BadgeHost.lua#L905) |
| `BadgeHost.RefreshFormVisibility` | [L948](../../Bars/BadgeHost.lua#L948) |
| `BadgeHost.OnIdentityChange` | [L1004](../../Bars/BadgeHost.lua#L1004) |
| `BadgeHost.SyncShownFaces` | [L1037](../../Bars/BadgeHost.lua#L1037) |
| `BadgeHost.RefreshOccupancyVisibility` | [L1067](../../Bars/BadgeHost.lua#L1067) |
| `BadgeHost.NotifyModifierPaging` | [L1084](../../Bars/BadgeHost.lua#L1084) |
| `BadgeHost.RefreshDisplays` | [L1156](../../Bars/BadgeHost.lua#L1156) |
| `BadgeHost.RefreshMouseoverDisplays` | [L1170](../../Bars/BadgeHost.lua#L1170) |
| `BadgeHost.GetVisibleBadgesForButton` | [L1199](../../Bars/BadgeHost.lua#L1199) |
| `BadgeHost.RefreshLayout` | [L1251](../../Bars/BadgeHost.lua#L1251) |
| `BadgeHost.FlushCombatQueue` | [L1280](../../Bars/BadgeHost.lua#L1280) |

### Bars/BindingMode.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `BM:ShouldForceShowAllExtraSlots` | [L12](../../Bars/BindingMode.lua#L12) |
| `BM:IsActive` | [L15](../../Bars/BindingMode.lua#L15) |
| `BM:RegisterButton` | [L18](../../Bars/BindingMode.lua#L18) |
| `BM:Activate` | [L20](../../Bars/BindingMode.lua#L20) |
| `BM:Deactivate` | [L22](../../Bars/BindingMode.lua#L22) |
| `KeyBound:Set` | [L146](../../Bars/BindingMode.lua#L146) |
| `Binder:SetKey` | [L163](../../Bars/BindingMode.lua#L163) |
| `Binder:OnEnter` | [L180](../../Bars/BindingMode.lua#L180) |
| `BM:ShouldForceShowAllExtraSlots` | [L189](../../Bars/BindingMode.lua#L189) |
| `BM:IsActive` | [L193](../../Bars/BindingMode.lua#L193) |
| `widget:GetHotkey` | [L208](../../Bars/BindingMode.lua#L208) |
| `widget:GetBindings` | [L216](../../Bars/BindingMode.lua#L216) |
| `widget:SetKey` | [L229](../../Bars/BindingMode.lua#L229) |
| `widget:ClearBindings` | [L233](../../Bars/BindingMode.lua#L233) |
| `widget:GetActionName` | [L239](../../Bars/BindingMode.lua#L239) |
| `BM:RegisterButton` | [L256](../../Bars/BindingMode.lua#L256) |
| `BM:SetBindingModeActive` | [L418](../../Bars/BindingMode.lua#L418) |
| `BM:Activate` | [L458](../../Bars/BindingMode.lua#L458) |
| `BM:Deactivate` | [L485](../../Bars/BindingMode.lua#L485) |
| `BM:Toggle` | [L500](../../Bars/BindingMode.lua#L500) |

### Bars/Blizzard.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Blizzard.GetHider` | [L129](../../Bars/Blizzard.lua#L129) |
| `Blizzard.GetActionButton` | [L140](../../Bars/Blizzard.lua#L140) |
| `Blizzard.QueueLeftoverMouse` | [L718](../../Bars/Blizzard.lua#L718) |
| `Blizzard.HideStockButtons` | [L863](../../Bars/Blizzard.lua#L863) |
| `Blizzard.KillLeftoverMouse` | [L888](../../Bars/Blizzard.lua#L888) |
| `Blizzard.HideUnusedBars` | [L931](../../Bars/Blizzard.lua#L931) |
| `widget.UpdateButtonArtwidget.UpdateButtonArt` | [L1120](../../Bars/Blizzard.lua#L1120) |
| `Blizzard.SkinButton` | [L1132](../../Bars/Blizzard.lua#L1132) |
| `Blizzard.Prepare` | [L1147](../../Bars/Blizzard.lua#L1147) |
| `Blizzard.Reassert` | [L1153](../../Bars/Blizzard.lua#L1153) |
| `Blizzard.QuietGrid` | [L1159](../../Bars/Blizzard.lua#L1159) |

### Bars/BlizzardOptions.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Options.SetupBindingDisplayNames` | [L80](../../Bars/BlizzardOptions.lua#L80) |
| `KeybindingsOverrides.AddBindingCategoriesKeybindingsOverrides.AddBindingCategories` | [L237](../../Bars/BlizzardOptions.lua#L237) |
| `ActionBarsOverrides.CreateActionBarVisibilitySettingsActionBarsOverrides.CreateActionBarVisibilitySettings` | [L257](../../Bars/BlizzardOptions.lua#L257) |
| `ActionBarsOverrides.AdjustActionBarSettingsActionBarsOverrides.AdjustActionBarSettings` | [L315](../../Bars/BlizzardOptions.lua#L315) |

### Bars/Clicks.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Clicks.UseKeyDown` | [L42](../../Bars/Clicks.lua#L42) |
| `Clicks.Prepare` | [L52](../../Bars/Clicks.lua#L52) |
| `Clicks.ApplyRegistration` | [L68](../../Bars/Clicks.lua#L68) |
| `Clicks.InheritKeyerActions` | [L126](../../Bars/Clicks.lua#L126) |
| `Clicks.ReassertEmpower` | [L190](../../Bars/Clicks.lua#L190) |
| `Clicks.InvalidateKeys` | [L236](../../Bars/Clicks.lua#L236) |
| `Clicks.RefreshKeys` | [L260](../../Bars/Clicks.lua#L260) |
| `Clicks.OnCVar` | [L356](../../Bars/Clicks.lua#L356) |
| `Clicks.Start` | [L378](../../Bars/Clicks.lua#L378) |

### Bars/Effects.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Effects.GlowDiagnostics` | [L17](../../Bars/Effects.lua#L17) |
| `Effects.SetGlow` | [L257](../../Bars/Effects.lua#L257) |
| `Effects.InvalidateSecureAuraCandidates` | [L374](../../Bars/Effects.lua#L374) |
| `Effects.SyncColumn` | [L434](../../Bars/Effects.lua#L434) |
| `Effects.Refresh` | [L640](../../Bars/Effects.lua#L640) |
| `Effects.RefreshAll` | [L660](../../Bars/Effects.lua#L660) |
| `Effects.Start` | [L667](../../Bars/Effects.lua#L667) |

### Bars/Flyout.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Flyout.HasSpellFlyout` | [L34](../../Bars/Flyout.lua#L34) |
| `Flyout.Hide` | [L38](../../Bars/Flyout.lua#L38) |
| `Flyout.Attach` | [L45](../../Bars/Flyout.lua#L45) |
| `Flyout.IsFlyoutSlot` | [L57](../../Bars/Flyout.lua#L57) |
| `Flyout.Update` | [L90](../../Bars/Flyout.lua#L90) |

### Bars/Hosts.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Hosts.MiniCountFontSize` | [L42](../../Bars/Hosts.lua#L42) |
| `Hosts.ResolveParts` | [L65](../../Bars/Hosts.lua#L65) |
| `Hosts.BindingCommand` | [L97](../../Bars/Hosts.lua#L97) |
| `Hosts.LiveSlot` | [L107](../../Bars/Hosts.lua#L107) |
| `Hosts.IndexSlot` | [L124](../../Bars/Hosts.lua#L124) |
| `Hosts.ForSlot` | [L168](../../Bars/Hosts.lua#L168) |
| `Hosts.UpdateTooltip` | [L472](../../Bars/Hosts.lua#L472) |
| `Hosts.RefreshHoverTooltip` | [L512](../../Bars/Hosts.lua#L512) |
| `Hosts.CreateSurface` | [L523](../../Bars/Hosts.lua#L523) |
| `Hosts.Skin` | [L848](../../Bars/Hosts.lua#L848) |
| `Hosts.FinishSurface` | [L858](../../Bars/Hosts.lua#L858) |
| `Hosts.Build` | [L895](../../Bars/Hosts.lua#L895) |
| `Hosts.ApplyChrome` | [L952](../../Bars/Hosts.lua#L952) |
| `Hosts.InvalidateKeys` | [L958](../../Bars/Hosts.lua#L958) |
| `Hosts.RefreshKeys` | [L964](../../Bars/Hosts.lua#L964) |
| `Hosts.PrepareClicks` | [L970](../../Bars/Hosts.lua#L970) |

### Bars/Init.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Bars.GetHost` | [L37](../../Bars/Init.lua#L37) |
| `Bars.GetMain` | [L41](../../Bars/Init.lua#L41) |
| `Bars.ForEach` | [L46](../../Bars/Init.lua#L46) |
| `Bars.ForEachHost` | [L57](../../Bars/Init.lua#L57) |
| `Bars.ForEachStatic` | [L76](../../Bars/Init.lua#L76) |
| `Bars.RequestLayout` | [L119](../../Bars/Init.lua#L119) |
| `Bars.RequestStockSweep` | [L172](../../Bars/Init.lua#L172) |
| `Bars.RequestPaint` | [L193](../../Bars/Init.lua#L193) |
| `Bars.ApplyLayout` | [L241](../../Bars/Init.lua#L241) |
| `Bars.Start` | [L295](../../Bars/Init.lua#L295) |
| `Bars.ApplyPerformanceSettings` | [L390](../../Bars/Init.lua#L390) |
| `Bars.ApplyActionbarsOptions` | [L417](../../Bars/Init.lua#L417) |
| `Bars.TraceColumn` | [L553](../../Bars/Init.lua#L553) |
| `Bars.TraceNextKey` | [L596](../../Bars/Init.lua#L596) |
| `Bars.AuditMainRow` | [L638](../../Bars/Init.lua#L638) |
| `Bars.RestoreMainRow` | [L683](../../Bars/Init.lua#L683) |

### Bars/Layout.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Layout.HasContentInAnyState` | [L75](../../Bars/Layout.lua#L75) |
| `Layout.HasContentOnMain` | [L94](../../Bars/Layout.lua#L94) |
| `Layout.IsColumnEmpty` | [L110](../../Bars/Layout.lua#L110) |
| `Layout.GetPromotedMode` | [L130](../../Bars/Layout.lua#L130) |
| `Layout.IsExpanding` | [L152](../../Bars/Layout.lua#L152) |
| `Layout.SetBindingMode` | [L173](../../Bars/Layout.lua#L173) |
| `Layout.MiniAtBottom` | [L184](../../Bars/Layout.lua#L184) |
| `Layout.InvalidateMappings` | [L194](../../Bars/Layout.lua#L194) |
| `Layout.ApplyMappings` | [L237](../../Bars/Layout.lua#L237) |
| `Layout.RevealEmptyInCombat` | [L308](../../Bars/Layout.lua#L308) |
| `Layout.AnyMiniVisible` | [L432](../../Bars/Layout.lua#L432) |
| `Layout.VisibleCount` | [L442](../../Bars/Layout.lua#L442) |
| `Layout.ApplyVisual` | [L508](../../Bars/Layout.lua#L508) |
| `Layout.Invalidate` | [L637](../../Bars/Layout.lua#L637) |
| `Layout.Apply` | [L642](../../Bars/Layout.lua#L642) |
| `Layout.Request` | [L693](../../Bars/Layout.lua#L693) |
| `Layout.HasPendingDragPose` | [L719](../../Bars/Layout.lua#L719) |
| `Layout.OnDragHover` | [L731](../../Bars/Layout.lua#L731) |
| `Layout.OnCursor` | [L757](../../Bars/Layout.lua#L757) |
| `Layout.Start` | [L776](../../Bars/Layout.lua#L776) |

### Bars/MacrotextDisplay.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Display.Request` | [L17](../../Bars/MacrotextDisplay.lua#L17) |
| `Display.RequestMouseover` | [L24](../../Bars/MacrotextDisplay.lua#L24) |
| `Display.RefreshForColumns` | [L31](../../Bars/MacrotextDisplay.lua#L31) |
| `Display.GetStats` | [L35](../../Bars/MacrotextDisplay.lua#L35) |
| `Display.ResetStats` | [L43](../../Bars/MacrotextDisplay.lua#L43) |
| `Display.HookUnitFramePeek` | [L50](../../Bars/MacrotextDisplay.lua#L50) |
| `Display.MouseoverReactionClass` | [L57](../../Bars/MacrotextDisplay.lua#L57) |

### Bars/Minis.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Minis.Build` | [L11](../../Bars/Minis.lua#L11) |

### Bars/Paint.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Paint.ShownSpellId` | [L203](../../Bars/Paint.lua#L203) |
| `Paint.UpdateName` | [L498](../../Bars/Paint.lua#L498) |
| `Paint.UpdateIcon` | [L538](../../Bars/Paint.lua#L538) |
| `Paint.UpdateCount` | [L865](../../Bars/Paint.lua#L865) |
| `Paint.UpdateCooldown` | [L1207](../../Bars/Paint.lua#L1207) |
| `Paint.UpdateUsable` | [L1303](../../Bars/Paint.lua#L1303) |
| `Paint.NotePlayerCast` | [L1402](../../Bars/Paint.lua#L1402) |
| `Paint.NeedsRange` | [L1471](../../Bars/Paint.lua#L1471) |
| `Paint.UpdateRange` | [L1551](../../Bars/Paint.lua#L1551) |
| `Paint.ApplySlotRange` | [L1575](../../Bars/Paint.lua#L1575) |
| `Paint.SweepLitChecked` | [L1708](../../Bars/Paint.lua#L1708) |
| `Paint.ArmCheckedPoll` | [L1732](../../Bars/Paint.lua#L1732) |
| `Paint.UpdateFlash` | [L1748](../../Bars/Paint.lua#L1748) |
| `Paint.UpdateChecked` | [L1774](../../Bars/Paint.lua#L1774) |
| `Paint.UpdateEquipped` | [L1851](../../Bars/Paint.lua#L1851) |
| `Paint.AbbreviateKey` | [L1962](../../Bars/Paint.lua#L1962) |
| `Paint.UpdateHotkey` | [L1976](../../Bars/Paint.lua#L1976) |
| `Paint.UpdateAssistedCombat` | [L2105](../../Bars/Paint.lua#L2105) |
| `rot.OnUpdate` | [L2138](../../Bars/Paint.lua#L2138) |
| `Paint.UpdateAssistedHighlight` | [L2213](../../Bars/Paint.lua#L2213) |
| `Paint.PaintAssistedHighlights` | [L2298](../../Bars/Paint.lua#L2298) |
| `Paint.PaintAssistedHosts` | [L2310](../../Bars/Paint.lua#L2310) |
| `Paint.UpdateDisplay` | [L2332](../../Bars/Paint.lua#L2332) |
| `Paint.UpdateAll` | [L2349](../../Bars/Paint.lua#L2349) |
| `Paint.HostIsLive` | [L2359](../../Bars/Paint.lua#L2359) |
| `Paint.MarkDirty` | [L2375](../../Bars/Paint.lua#L2375) |
| `Paint.Dirty` | [L2383](../../Bars/Paint.lua#L2383) |
| `Paint.EachDirty` | [L2388](../../Bars/Paint.lua#L2388) |
| `Paint.Flush` | [L2589](../../Bars/Paint.lua#L2589) |
| `Paint.ClearCache` | [L2597](../../Bars/Paint.lua#L2597) |

### Bars/Pet/Init.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Pet.GetFrame` | [L55](../../Bars/Pet/Init.lua#L55) |
| `Pet.GetButton` | [L59](../../Bars/Pet/Init.lua#L59) |
| `Pet.GetAllButtons` | [L63](../../Bars/Pet/Init.lua#L63) |
| `Pet.ForAll` | [L67](../../Bars/Pet/Init.lua#L67) |
| `Pet.UpdatePosition` | [L118](../../Bars/Pet/Init.lua#L118) |
| `Pet.SetBindingModeFrameOverride` | [L167](../../Bars/Pet/Init.lua#L167) |
| `Pet.FlushBindingModePending` | [L191](../../Bars/Pet/Init.lua#L191) |
| `Pet.ApplyVisibility` | [L200](../../Bars/Pet/Init.lua#L200) |
| `f.GetFrame` | [L214](../../Bars/Pet/Init.lua#L214) |
| `endf.GetButton` | [L217](../../Bars/Pet/Init.lua#L217) |
| `endf.GetAllButtons` | [L220](../../Bars/Pet/Init.lua#L220) |
| `endf.ForAll` | [L223](../../Bars/Pet/Init.lua#L223) |
| `endf.UpdatePosition` | [L226](../../Bars/Pet/Init.lua#L226) |
| `endf.SetupKeybindings` | [L229](../../Bars/Pet/Init.lua#L229) |
| `endendf.SetBindingModeFrameOverride` | [L234](../../Bars/Pet/Init.lua#L234) |
| `Pet.Start` | [L284](../../Bars/Pet/Init.lua#L284) |

### Bars/Pet/Keys.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Pet.SetupKeybindings` | [L12](../../Bars/Pet/Keys.lua#L12) |

### Bars/Pet/Layout.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Pet.LayoutButtons` | [L159](../../Bars/Pet/Layout.lua#L159) |

### Bars/Pet/Watch.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Watch.Start` | [L41](../../Bars/Pet/Watch.lua#L41) |

### Bars/ProgramFace.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `ProgramFace.BodyForSlot` | [L111](../../Bars/ProgramFace.lua#L111) |
| `ProgramFace.NoteFace` | [L149](../../Bars/ProgramFace.lua#L149) |
| `ProgramFace.ClassifyBody` | [L238](../../Bars/ProgramFace.lua#L238) |
| `ProgramFace.CastBodyForSlot` | [L355](../../Bars/ProgramFace.lua#L355) |
| `ProgramFace.InvalidateIndex` | [L368](../../Bars/ProgramFace.lua#L368) |
| `ProgramFace.RebuildIndex` | [L378](../../Bars/ProgramFace.lua#L378) |
| `ProgramFace.Needs` | [L496](../../Bars/ProgramFace.lua#L496) |
| `ProgramFace.KindWanted` | [L529](../../Bars/ProgramFace.lua#L529) |
| `ProgramFace.ProbeFlags` | [L533](../../Bars/ProgramFace.lua#L533) |
| `ProgramFace.EachExtraMatching` | [L546](../../Bars/ProgramFace.lua#L546) |
| `ProgramFace.TranslateAll` | [L605](../../Bars/ProgramFace.lua#L605) |
| `ProgramFace.EachBody` | [L624](../../Bars/ProgramFace.lua#L624) |
| `ProgramFace.RequestRosterRefresh` | [L867](../../Bars/ProgramFace.lua#L867) |
| `ProgramFace.RegisterRosterRefresh` | [L876](../../Bars/ProgramFace.lua#L876) |
| `ProgramFace.RequestTarget` | [L886](../../Bars/ProgramFace.lua#L886) |
| `ProgramFace.NoteMouseoverEvent` | [L905](../../Bars/ProgramFace.lua#L905) |
| `ProgramFace.ArmMouseoverPoll` | [L939](../../Bars/ProgramFace.lua#L939) |
| `ProgramFace.WakeMouseoverPoll` | [L991](../../Bars/ProgramFace.lua#L991) |
| `ProgramFace.SetMouseoverPollInterval` | [L1004](../../Bars/ProgramFace.lua#L1004) |
| `ProgramFace.SetMinFlushInterval` | [L1017](../../Bars/ProgramFace.lua#L1017) |
| `ProgramFace.FlushPending` | [L1031](../../Bars/ProgramFace.lua#L1031) |
| `ProgramFace.Request` | [L1100](../../Bars/ProgramFace.lua#L1100) |
| `ProgramFace.RequestConditionalRefresh` | [L1131](../../Bars/ProgramFace.lua#L1131) |
| `ProgramFace.HasAny` | [L1135](../../Bars/ProgramFace.lua#L1135) |
| `ProgramFace.SyncHost` | [L1152](../../Bars/ProgramFace.lua#L1152) |
| `ProgramFace.TranslateHost` | [L1216](../../Bars/ProgramFace.lua#L1216) |
| `ProgramFace.ShownForSlot` | [L1256](../../Bars/ProgramFace.lua#L1256) |
| `ProgramFace.Shown` | [L1280](../../Bars/ProgramFace.lua#L1280) |
| `ProgramFace.RequestHoverPeek` | [L1433](../../Bars/ProgramFace.lua#L1433) |
| `ProgramFace.OnContext` | [L1508](../../Bars/ProgramFace.lua#L1508) |
| `ProgramFace.ContextOwnsDisplay` | [L1600](../../Bars/ProgramFace.lua#L1600) |
| `ProgramFace.Start` | [L1605](../../Bars/ProgramFace.lua#L1605) |

### Bars/SlotMath.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `M.Pack` | [L7](../../Bars/SlotMath.lua#L7) |
| `M.Unpack` | [L16](../../Bars/SlotMath.lua#L16) |
| `M.Resolve` | [L55](../../Bars/SlotMath.lua#L55) |
| `M.MainSlot` | [L152](../../Bars/SlotMath.lua#L152) |
| `M.SecondarySlot` | [L156](../../Bars/SlotMath.lua#L156) |
| `M.TertiarySlot` | [L164](../../Bars/SlotMath.lua#L164) |
| `M.SelfTest` | [L178](../../Bars/SlotMath.lua#L178) |

### Bars/SlotProgram.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `SlotHost.GetAllBarSlots` | [L264](../../Bars/SlotProgram.lua#L264) |
| `SlotProgram.Apply` | [L353](../../Bars/SlotProgram.lua#L353) |
| `SlotProgram.ApplyMap` | [L392](../../Bars/SlotProgram.lua#L392) |
| `SlotProgram.Get` | [L421](../../Bars/SlotProgram.lua#L421) |
| `SlotProgram.GetIdle` | [L425](../../Bars/SlotProgram.lua#L425) |
| `SlotProgram.GetMode` | [L433](../../Bars/SlotProgram.lua#L433) |
| `SlotProgram.GetAll` | [L437](../../Bars/SlotProgram.lua#L437) |
| `SlotProgram.ClickButtonName` | [L441](../../Bars/SlotProgram.lua#L441) |
| `SlotProgram.ClickButton` | [L452](../../Bars/SlotProgram.lua#L452) |
| `SlotProgram.HasAny` | [L459](../../Bars/SlotProgram.lua#L459) |
| `SlotProgram.SetHover` | [L463](../../Bars/SlotProgram.lua#L463) |
| `SlotProgram.ApplyHoverMap` | [L475](../../Bars/SlotProgram.lua#L475) |
| `SlotProgram.GetHover` | [L513](../../Bars/SlotProgram.lua#L513) |
| `SlotProgram.GetAllHover` | [L517](../../Bars/SlotProgram.lua#L517) |
| `SlotProgram.HasHover` | [L521](../../Bars/SlotProgram.lua#L521) |
| `SlotProgram.RefreshDisplays` | [L548](../../Bars/SlotProgram.lua#L548) |
| `SlotProgram.ApplyStripDisplayOverrides` | [L585](../../Bars/SlotProgram.lua#L585) |
| `SlotProgram.ReassertAll` | [L605](../../Bars/SlotProgram.lua#L605) |
| `SlotProgram.FlushCombatQueue` | [L624](../../Bars/SlotProgram.lua#L624) |

### Bars/SpellRank.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `ApplyRankDesaturation` | [L613](../../Bars/SpellRank.lua#L613) |
| `UpdateHostDesaturation` | [L654](../../Bars/SpellRank.lua#L654) |
| `UpdateFluxButtonDesaturation` | [L661](../../Bars/SpellRank.lua#L661) |
| `UpdateAllButtonDesaturation` | [L671](../../Bars/SpellRank.lua#L671) |
| `SpellRank:RankUpAllSpells` | [L1016](../../Bars/SpellRank.lua#L1016) |
| `SpellRank:IsRankFeaturesSupported` | [L1402](../../Bars/SpellRank.lua#L1402) |
| `SpellRank:IsLowerRankSpell` | [L1406](../../Bars/SpellRank.lua#L1406) |
| `SpellRank:ApplyRankDesaturation` | [L1413](../../Bars/SpellRank.lua#L1413) |
| `SpellRank:RefreshColumnSurfaces` | [L1434](../../Bars/SpellRank.lua#L1434) |
| `SpellRank:RefreshColumnSurfacesPaging` | [L1464](../../Bars/SpellRank.lua#L1464) |
| `SpellRank:RefreshColumnAllRows` | [L1468](../../Bars/SpellRank.lua#L1468) |
| `SpellRank:RefreshColumnUsable` | [L1496](../../Bars/SpellRank.lua#L1496) |
| `SpellRank:ClearHostRankState` | [L1530](../../Bars/SpellRank.lua#L1530) |
| `SpellRank:ReassertDesaturation` | [L1548](../../Bars/SpellRank.lua#L1548) |
| `SpellRank:GetAutoRankUpEnabled` | [L1590](../../Bars/SpellRank.lua#L1590) |
| `SpellRank:SetAutoRankUpEnabled` | [L1597](../../Bars/SpellRank.lua#L1597) |
| `SpellRank:GetBlacklistSpellIDs` | [L1619](../../Bars/SpellRank.lua#L1619) |
| `SpellRank:ToggleSpellBlacklist` | [L1654](../../Bars/SpellRank.lua#L1654) |
| `SpellRank:ClearSpellFromBlacklist` | [L1661](../../Bars/SpellRank.lua#L1661) |
| `SpellRank:SetSpellBlacklistPanelRefreshHandler` | [L1681](../../Bars/SpellRank.lua#L1681) |
| `SpellRank:NotifySpellBlacklistPanelRefresh` | [L1685](../../Bars/SpellRank.lua#L1685) |
| `SpellRank:RefreshSpellBookRankUI` | [L1689](../../Bars/SpellRank.lua#L1689) |
| `SpellRank:RefreshAfterActionbarsScopedStorageChange` | [L1701](../../Bars/SpellRank.lua#L1701) |
| `SpellRank.RefreshAll` | [L1711](../../Bars/SpellRank.lua#L1711) |

### Bars/Stance/Extras.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Stance.InvalidateExtras` | [L225](../../Bars/Stance/Extras.lua#L225) |
| `Stance.GetMageArmorIds` | [L231](../../Bars/Stance/Extras.lua#L231) |
| `Stance.GetActivePetSpell` | [L235](../../Bars/Stance/Extras.lua#L235) |
| `Stance.NoteMageArmorCast` | [L591](../../Bars/Stance/Extras.lua#L591) |
| `Stance.IsMageArmorSpell` | [L607](../../Bars/Stance/Extras.lua#L607) |
| `Stance.GetActiveMageArmor` | [L629](../../Bars/Stance/Extras.lua#L629) |
| `Stance.ArmorPollSignature` | [L686](../../Bars/Stance/Extras.lua#L686) |
| `Stance.BeginExtraVisualPass` | [L713](../../Bars/Stance/Extras.lua#L713) |
| `Stance.EnsureAuraCountdown` | [L981](../../Bars/Stance/Extras.lua#L981) |
| `Stance.SyncAuraCountdown` | [L1095](../../Bars/Stance/Extras.lua#L1095) |
| `Stance.CustomTrackSpell` | [L1275](../../Bars/Stance/Extras.lua#L1275) |
| `Stance.IsTrackedCustomSpell` | [L1309](../../Bars/Stance/Extras.lua#L1309) |
| `Stance.NoteCustomCast` | [L1414](../../Bars/Stance/Extras.lua#L1414) |
| `Stance.CustomAuraPollSignature` | [L1441](../../Bars/Stance/Extras.lua#L1441) |
| `Stance.ApplyExtraActiveVisual` | [L1467](../../Bars/Stance/Extras.lua#L1467) |
| `Stance.GetAvailableSpells` | [L1734](../../Bars/Stance/Extras.lua#L1734) |
| `Stance.ShouldShowExtra` | [L1847](../../Bars/Stance/Extras.lua#L1847) |
| `Stance.ShouldShowCustom` | [L1880](../../Bars/Stance/Extras.lua#L1880) |

### Bars/Stance/Forms.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Stance.GetDonor` | [L19](../../Bars/Stance/Forms.lua#L19) |
| `Stance.EnsureDonor` | [L23](../../Bars/Stance/Forms.lua#L23) |
| `Stance.GetFormButton` | [L49](../../Bars/Stance/Forms.lua#L49) |
| `Stance.GetExtraButton` | [L53](../../Bars/Stance/Forms.lua#L53) |
| `Stance.EnsureFormButton` | [L57](../../Bars/Stance/Forms.lua#L57) |
| `Stance.EnsureExtraButton` | [L102](../../Bars/Stance/Forms.lua#L102) |
| `Stance.AttachReorderControls` | [L158](../../Bars/Stance/Forms.lua#L158) |
| `Stance.AttachHideControls` | [L204](../../Bars/Stance/Forms.lua#L204) |
| `Stance.ForEachPooled` | [L208](../../Bars/Stance/Forms.lua#L208) |
| `Stance.TagFormArmor` | [L219](../../Bars/Stance/Forms.lua#L219) |
| `Stance.PaintFormVisuals` | [L256](../../Bars/Stance/Forms.lua#L256) |
| `Stance.PaintExtraVisuals` | [L318](../../Bars/Stance/Forms.lua#L318) |

### Bars/Stance/Init.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Stance.GetFrame` | [L54](../../Bars/Stance/Init.lua#L54) |
| `Stance.UsesFluxPlayerFrame` | [L58](../../Bars/Stance/Init.lua#L58) |
| `Stance.ShouldAnchorToPlayerBorder` | [L62](../../Bars/Stance/Init.lua#L62) |
| `Stance.ApplyBorderChrome` | [L72](../../Bars/Stance/Init.lua#L72) |
| `Stance.ToggleSlotHidden` | [L105](../../Bars/Stance/Init.lua#L105) |
| `Stance.GetSlotOrderDescriptors` | [L110](../../Bars/Stance/Init.lua#L110) |
| `Stance.GetSlotOrderEditorRows` | [L161](../../Bars/Stance/Init.lua#L161) |
| `Stance.GetCanonicalToShapeshiftButtonBindingIndexMap` | [L176](../../Bars/Stance/Init.lua#L176) |
| `Stance.ReassignBindings` | [L210](../../Bars/Stance/Init.lua#L210) |
| `f.GetFrame` | [L270](../../Bars/Stance/Init.lua#L270) |
| `endf.Flux_ReanchorToLayout` | [L273](../../Bars/Stance/Init.lua#L273) |
| `endendf.RequestLayout` | [L285](../../Bars/Stance/Init.lua#L285) |
| `endendf.RequestSizeOnly` | [L290](../../Bars/Stance/Init.lua#L290) |
| `endendf.ReassignBindings` | [L295](../../Bars/Stance/Init.lua#L295) |
| `endf.ApplySavedSlotOrderAndRefresh` | [L298](../../Bars/Stance/Init.lua#L298) |
| `endendf.UpdateLayout` | [L303](../../Bars/Stance/Init.lua#L303) |
| `endendf.GetSlotOrderDescriptors` | [L308](../../Bars/Stance/Init.lua#L308) |
| `endf.GetSlotOrderEditorRows` | [L311](../../Bars/Stance/Init.lua#L311) |
| `endf.GetCanonicalToShapeshiftButtonBindingIndexMap` | [L314](../../Bars/Stance/Init.lua#L314) |
| `endf.ToggleStanceSlotHidden` | [L317](../../Bars/Stance/Init.lua#L317) |
| `endf.RemoveCustomSlot` | [L320](../../Bars/Stance/Init.lua#L320) |
| `endf.AddCustomFromCursor` | [L323](../../Bars/Stance/Init.lua#L323) |
| `Stance.Start` | [L330](../../Bars/Stance/Init.lua#L330) |

### Bars/Stance/Layout.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Stance.ComputeLayoutMetrics` | [L90](../../Bars/Stance/Layout.lua#L90) |
| `Stance.Anchor` | [L210](../../Bars/Stance/Layout.lua#L210) |
| `Stance.ApplyLayout` | [L308](../../Bars/Stance/Layout.lua#L308) |
| `Stance.RequestLayout` | [L474](../../Bars/Stance/Layout.lua#L474) |
| `Stance.RequestSizeOnly` | [L499](../../Bars/Stance/Layout.lua#L499) |
| `Stance.RequestStripLayout` | [L543](../../Bars/Stance/Layout.lua#L543) |
| `Stance.RequestFormsVisual` | [L555](../../Bars/Stance/Layout.lua#L555) |
| `Stance.RequestExtrasVisual` | [L575](../../Bars/Stance/Layout.lua#L575) |
| `Stance.RequestDiscover` | [L595](../../Bars/Stance/Layout.lua#L595) |

### Bars/Stance/Order.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Stance.MakeSlotKey` | [L19](../../Bars/Stance/Order.lua#L19) |
| `Stance.GetSavedOrder` | [L45](../../Bars/Stance/Order.lua#L45) |
| `Stance.SetSavedOrder` | [L50](../../Bars/Stance/Order.lua#L50) |
| `Stance.GetHiddenSlots` | [L58](../../Bars/Stance/Order.lua#L58) |
| `Stance.IsSlotHidden` | [L63](../../Bars/Stance/Order.lua#L63) |
| `Stance.SetSlotHidden` | [L71](../../Bars/Stance/Order.lua#L71) |
| `Stance.BuildPermutation` | [L96](../../Bars/Stance/Order.lua#L96) |
| `Stance.ReorderKey` | [L125](../../Bars/Stance/Order.lua#L125) |
| `Stance.ApplyHiddenToShouldShow` | [L154](../../Bars/Stance/Order.lua#L154) |
| `Stance.CustomIcon` | [L238](../../Bars/Stance/Order.lua#L238) |
| `Stance.GetSavedCustomSlots` | [L296](../../Bars/Stance/Order.lua#L296) |
| `Stance.SetSavedCustomSlots` | [L315](../../Bars/Stance/Order.lua#L315) |
| `Stance.HasCustomSlots` | [L336](../../Bars/Stance/Order.lua#L336) |
| `Stance.GetCustomEntries` | [L340](../../Bars/Stance/Order.lua#L340) |
| `Stance.Catalog` | [L369](../../Bars/Stance/Order.lua#L369) |
| `Stance.BuiltinHasSpell` | [L377](../../Bars/Stance/Order.lua#L377) |
| `Stance.AddCustomSlot` | [L444](../../Bars/Stance/Order.lua#L444) |
| `Stance.AddCustomFromCursor` | [L464](../../Bars/Stance/Order.lua#L464) |
| `Stance.ReplaceCustomSpellId` | [L476](../../Bars/Stance/Order.lua#L476) |
| `Stance.RemoveCustomSlot` | [L548](../../Bars/Stance/Order.lua#L548) |

### Bars/Stance/Watch.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Watch.Start` | [L14](../../Bars/Stance/Watch.lua#L14) |

### Bars/State.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `State.GetSecondarySlot` | [L78](../../Bars/State.lua#L78) |
| `State.GetTertiarySlot` | [L82](../../Bars/State.lua#L82) |
| `State.GetMainSlot` | [L86](../../Bars/State.lua#L86) |
| `State.ResolveSlot` | [L90](../../Bars/State.lua#L90) |
| `State.GetCurrentPage` | [L113](../../Bars/State.lua#L113) |
| `State.GetMinirowPosition` | [L133](../../Bars/State.lua#L133) |
| `State.BuildNativeDriver` | [L203](../../Bars/State.lua#L203) |
| `State.SyncMainKeyer` | [L668](../../Bars/State.lua#L668) |
| `State.Attach` | [L752](../../Bars/State.lua#L752) |
| `State.HeaderFor` | [L790](../../Bars/State.lua#L790) |
| `State.Create` | [L895](../../Bars/State.lua#L895) |
| `State.RegisterDrivers` | [L924](../../Bars/State.lua#L924) |
| `State.CurrentSwap` | [L1077](../../Bars/State.lua#L1077) |
| `State.ResolveCurrentSlot` | [L1090](../../Bars/State.lua#L1090) |
| `State.IndexLiveSlots` | [L1108](../../Bars/State.lua#L1108) |
| `State.ApplySlotsInsecure` | [L1156](../../Bars/State.lua#L1156) |
| `State.OnModFallback` | [L1203](../../Bars/State.lua#L1203) |
| `State.ForceApply` | [L1211](../../Bars/State.lua#L1211) |
| `State.GetClassStances` | [L1253](../../Bars/State.lua#L1253) |

### Bars/Strip.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Strip.GetBottomScreenOffset` | [L19](../../Bars/Strip.lua#L19) |
| `Strip.UpdatePosition` | [L35](../../Bars/Strip.lua#L35) |
| `Strip.Metrics` | [L48](../../Bars/Strip.lua#L48) |
| `Strip.ComputeExtraScale` | [L87](../../Bars/Strip.lua#L87) |
| `Strip.ComputeXFactor` | [L116](../../Bars/Strip.lua#L116) |
| `Strip.ComputeLook` | [L137](../../Bars/Strip.lua#L137) |
| `Strip.Create` | [L143](../../Bars/Strip.lua#L143) |
| `Strip.ApplyAppearanceAccent` | [L177](../../Bars/Strip.lua#L177) |
| `Strip.GetSlot` | [L189](../../Bars/Strip.lua#L189) |
| `Strip.RefreshClearance` | [L216](../../Bars/Strip.lua#L216) |
| `Strip.SyncVisibility` | [L273](../../Bars/Strip.lua#L273) |
| `Strip.ApplyGamepadHud` | [L307](../../Bars/Strip.lua#L307) |
| `Strip.WatchGamepad` | [L337](../../Bars/Strip.lua#L337) |
| `Strip.Layout` | [L389](../../Bars/Strip.lua#L389) |

### Bars/Vehicle.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `endendVehicle.OnReplacementsReady` | [L115](../../Bars/Vehicle.lua#L115) |
| `Vehicle.Apply` | [L138](../../Bars/Vehicle.lua#L138) |
| `Vehicle.QueueApply` | [L166](../../Bars/Vehicle.lua#L166) |
| `Vehicle.Start` | [L204](../../Bars/Vehicle.lua#L204) |

### Bars/Watch.lua

Owner: [11-action-bars.md](../11-action-bars.md).

| Declaration | Source |
|---|---|
| `Watch.SyncRangeSlots` | [L132](../../Bars/Watch.lua#L132) |
| `Watch.SyncRange` | [L165](../../Bars/Watch.lua#L165) |
| `Watch.SetActionUsableMinInterval` | [L184](../../Bars/Watch.lua#L184) |
| `Watch.IsRangeArmed` | [L198](../../Bars/Watch.lua#L198) |
| `Watch.GetAssistantManagerRate` | [L207](../../Bars/Watch.lua#L207) |
| `Watch.SyncAssistantTicker` | [L286](../../Bars/Watch.lua#L286) |
| `Watch.InvalidateColumnStamps` | [L314](../../Bars/Watch.lua#L314) |
| `Watch.Start` | [L341](../../Bars/Watch.lua#L341) |

### Battlezonemap/FluxBattlefieldMap.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxBattlefieldMap:SecureHideBlizzardMap` | [L176](../../Battlezonemap/FluxBattlefieldMap.lua#L176) |
| `mapFrame.OnEventmapFrame.OnEvent` | [L749](../../Battlezonemap/FluxBattlefieldMap.lua#L749) |
| `mapFrame.OnShowmapFrame.OnShow` | [L770](../../Battlezonemap/FluxBattlefieldMap.lua#L770) |
| `mapFrame.HidemapFrame.Hide` | [L781](../../Battlezonemap/FluxBattlefieldMap.lua#L781) |
| `FluxBattlefieldMap:Initialize` | [L1251](../../Battlezonemap/FluxBattlefieldMap.lua#L1251) |
| `FluxBattlefieldMap:Show` | [L1269](../../Battlezonemap/FluxBattlefieldMap.lua#L1269) |
| `FluxBattlefieldMap:Hide` | [L1345](../../Battlezonemap/FluxBattlefieldMap.lua#L1345) |
| `FluxBattlefieldMap:SetScaling` | [L1368](../../Battlezonemap/FluxBattlefieldMap.lua#L1368) |
| `FluxBattlefieldMap:GetScaling` | [L1380](../../Battlezonemap/FluxBattlefieldMap.lua#L1380) |
| `FluxBattlefieldMap:UpdateLayout` | [L1385](../../Battlezonemap/FluxBattlefieldMap.lua#L1385) |
| `FluxBattlefieldMap:SetParent` | [L1403](../../Battlezonemap/FluxBattlefieldMap.lua#L1403) |
| `FluxBattlefieldMap:IsActive` | [L1413](../../Battlezonemap/FluxBattlefieldMap.lua#L1413) |
| `FluxBattlefieldMap:GetMapFrame` | [L1418](../../Battlezonemap/FluxBattlefieldMap.lua#L1418) |
| `FluxBattlefieldMap:SetWorldMapFeaturesEnabled` | [L1422](../../Battlezonemap/FluxBattlefieldMap.lua#L1422) |
| `FluxBattlefieldMap:GetWorldMapFeaturesEnabled` | [L1428](../../Battlezonemap/FluxBattlefieldMap.lua#L1428) |
| `FluxBattlefieldMap:Refresh` | [L1436](../../Battlezonemap/FluxBattlefieldMap.lua#L1436) |
| `FluxBattlefieldMap:Cleanup` | [L1463](../../Battlezonemap/FluxBattlefieldMap.lua#L1463) |

### Battlezonemap/FluxBattlefieldMapPinRouter.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxBattlefieldMapPinRouter:IsLibrarySupported` | [L57](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L57) |
| `FluxBattlefieldMapPinRouter:ShouldRouteToBattlefield` | [L118](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L118) |
| `FluxBattlefieldMapPinRouter:IsHBDAvailable` | [L137](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L137) |
| `FluxBattlefieldMapPinRouter:IsHBDWorldProvider` | [L141](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L141) |
| `FluxBattlefieldMapPinRouter:GetRouteLabel` | [L160](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L160) |
| `canvaspool.createFunc` | [L225](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L225) |
| `frame.OnAcquiredframe.OnAcquired` | [L240](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L240) |
| `endendendreturnframeendpool.resetFunc` | [L251](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L251) |
| `canvaspool.createFunc` | [L319](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L319) |
| `route.battlefieldProvider.RefreshAllDataroute.battlefieldProvider.RefreshAllData` | [L567](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L567) |
| `endendworldProvider.HandlePin` | [L576](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L576) |
| `endworldProvider.RefreshAllData` | [L579](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L579) |
| `FluxBattlefieldMapPinRouter:RefreshAllThirdPartyPins` | [L702](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L702) |
| `FluxBattlefieldMapPinRouter:RequestRefresh` | [L733](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L733) |
| `FluxBattlefieldMapPinRouter:ScheduleKickstart` | [L745](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L745) |
| `FluxBattlefieldMapPinRouter:Install` | [L769](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L769) |
| `FluxBattlefieldMapPinRouter:Uninstall` | [L800](../../Battlezonemap/FluxBattlefieldMapPinRouter.lua#L800) |

### Battlezonemap/FluxBattlefieldMapPinTooltips.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxBattlefieldMapPinTooltips:OnHBDPinAcquired` | [L121](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L121) |
| `FluxBattlefieldMapPinTooltips:IsInstalled` | [L140](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L140) |
| `FluxBattlefieldMapPinTooltips:GetDiagnostics` | [L144](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L144) |
| `provider.GetMapprovider.GetMap` | [L160](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L160) |
| `provider.RemoveAllData` | [L169](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L169) |
| `FluxBattlefieldMapPinTooltips:Install` | [L230](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L230) |
| `FluxBattlefieldMapPinTooltips:Uninstall` | [L245](../../Battlezonemap/FluxBattlefieldMapPinTooltips.lua#L245) |

### Battlezonemap/FluxBattlefieldMapProviders.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `provider:ShouldShowQuest` | [L257](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L257) |
| `provider:RefreshAllData` | [L506](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L506) |
| `provider:OnHighlightedQuestPOIChange` | [L530](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L530) |
| `provider:OnCanvasSizeChanged` | [L538](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L538) |
| `pin:OnCanvasSizeChanged` | [L653](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L653) |
| `pin:OnMapChanged` | [L656](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L656) |
| `pin:Refresh` | [L659](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L659) |
| `provider:RefreshAllData` | [L781](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L781) |
| `provider:PingPin` | [L793](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L793) |
| `provider:GetPinTemplateFromTask` | [L809](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L809) |
| `FluxBattlefieldMapProviders:Attach` | [L1118](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L1118) |
| `FluxBattlefieldMapProviders:Detach` | [L1143](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L1143) |
| `FluxBattlefieldMapProviders:IsAttached` | [L1166](../../Battlezonemap/FluxBattlefieldMapProviders.lua#L1166) |

### Battlezonemap/FluxBattlefieldMapWorldFeatures.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `cloneworldProvider.RefreshAllData` | [L174](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L174) |
| `FluxBattlefieldMapWorldFeatures:IsEnabled` | [L317](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L317) |
| `FluxBattlefieldMapWorldFeatures:SetEnabled` | [L342](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L342) |
| `FluxBattlefieldMapWorldFeatures:RefreshBattlefieldMapPublic` | [L530](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L530) |
| `FluxBattlefieldMapWorldFeatures:RefreshShadowClones` | [L534](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L534) |
| `FluxBattlefieldMapWorldFeatures:ClearShadowClonesOnBattlefield` | [L548](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L548) |
| `FluxBattlefieldMapWorldFeatures:StripCombatUnsafeProviders` | [L694](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L694) |
| `mapFrame.AddDataProvidermapFrame.AddDataProvider` | [L754](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L754) |
| `FluxBattlefieldMapWorldFeatures:RefreshToggleLayout` | [L954](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L954) |
| `FluxBattlefieldMapWorldFeatures:Activate` | [L1061](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1061) |
| `FluxBattlefieldMapWorldFeatures:Deactivate` | [L1089](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1089) |
| `FluxBattlefieldMapWorldFeatures:OnMapShown` | [L1117](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1117) |
| `FluxBattlefieldMapWorldFeatures:OnMapHidden` | [L1132](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1132) |
| `FluxBattlefieldMapWorldFeatures:SyncIfMapActive` | [L1142](../../Battlezonemap/FluxBattlefieldMapWorldFeatures.lua#L1142) |

### Battlezonemap/FluxBattlefieldWorldMap.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `Surface:Activate` | [L745](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L745) |
| `Surface:Deactivate` | [L758](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L758) |
| `Surface:Sync` | [L765](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L765) |
| `Surface:IsEmbedded` | [L766](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L766) |
| `Surface:OwnsLayout` | [L767](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L767) |
| `Surface:IsActive` | [L772](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L772) |
| `Surface:IsRequested` | [L773](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L773) |
| `Surface:GetDiagnostics` | [L774](../../Battlezonemap/FluxBattlefieldWorldMap.lua#L774) |

### Battlezonemap/FluxBlizzardMeter.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxBlizzardMeter:IsSupportedClient` | [L232](../../Battlezonemap/FluxBlizzardMeter.lua#L232) |
| `FluxBlizzardMeter:IsAvailable` | [L239](../../Battlezonemap/FluxBlizzardMeter.lua#L239) |
| `FluxBlizzardMeter:EnsureEnabled` | [L263](../../Battlezonemap/FluxBlizzardMeter.lua#L263) |
| `FluxBlizzardMeter:IsContentAvailable` | [L270](../../Battlezonemap/FluxBlizzardMeter.lua#L270) |
| `FluxBlizzardMeter:IsEmbedded` | [L280](../../Battlezonemap/FluxBlizzardMeter.lua#L280) |
| `FluxBlizzardMeter:ResetAllSessionsIfOutOfCombat` | [L288](../../Battlezonemap/FluxBlizzardMeter.lua#L288) |
| `FluxBlizzardMeter:OpenNativeMenu` | [L630](../../Battlezonemap/FluxBlizzardMeter.lua#L630) |
| `FluxBlizzardMeter:GetPaneDisplay` | [L709](../../Battlezonemap/FluxBlizzardMeter.lua#L709) |
| `FluxBlizzardMeter:GetNativeTypeChoices` | [L743](../../Battlezonemap/FluxBlizzardMeter.lua#L743) |
| `FluxBlizzardMeter:SelectNativeType` | [L763](../../Battlezonemap/FluxBlizzardMeter.lua#L763) |
| `FluxBlizzardMeter:ApplyRequestedTypes` | [L782](../../Battlezonemap/FluxBlizzardMeter.lua#L782) |
| `FluxBlizzardMeter:QueueUserLayoutApply` | [L797](../../Battlezonemap/FluxBlizzardMeter.lua#L797) |
| `FluxBlizzardMeter:ApplyCurrentSegments` | [L803](../../Battlezonemap/FluxBlizzardMeter.lua#L803) |
| `FluxBlizzardMeter:Embed` | [L1205](../../Battlezonemap/FluxBlizzardMeter.lua#L1205) |
| `FluxBlizzardMeter:SyncGeometryFromLayout` | [L1304](../../Battlezonemap/FluxBlizzardMeter.lua#L1304) |
| `FluxBlizzardMeter:RefreshEmbeddedLayout` | [L1324](../../Battlezonemap/FluxBlizzardMeter.lua#L1324) |
| `FluxBlizzardMeter:GetLayoutStatus` | [L1335](../../Battlezonemap/FluxBlizzardMeter.lua#L1335) |
| `FluxBlizzardMeter:GetCallBoundaryStatus` | [L1367](../../Battlezonemap/FluxBlizzardMeter.lua#L1367) |
| `FluxBlizzardMeter:TestCurrentSelection` | [L1415](../../Battlezonemap/FluxBlizzardMeter.lua#L1415) |
| `FluxBlizzardMeter:GetCurrentSelectionTestStatus` | [L1419](../../Battlezonemap/FluxBlizzardMeter.lua#L1419) |
| `FluxBlizzardMeter:Hide` | [L1429](../../Battlezonemap/FluxBlizzardMeter.lua#L1429) |
| `FluxBlizzardMeter:Show` | [L1461](../../Battlezonemap/FluxBlizzardMeter.lua#L1461) |
| `FluxBlizzardMeter:Cleanup` | [L1493](../../Battlezonemap/FluxBlizzardMeter.lua#L1493) |

### Battlezonemap/FluxDetails.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxDetails:GetEffectiveLayoutPresetId` | [L103](../../Battlezonemap/FluxDetails.lua#L103) |
| `FluxDetails:IsDetailsUIReady` | [L137](../../Battlezonemap/FluxDetails.lua#L137) |
| `ApplyLightEmbedChrome` | [L168](../../Battlezonemap/FluxDetails.lua#L168) |
| `ScheduleLightChromeRefresh` | [L184](../../Battlezonemap/FluxDetails.lua#L184) |
| `EnsureDetailsSkinHooks` | [L202](../../Battlezonemap/FluxDetails.lua#L202) |
| `EnsureDetailsEventListener` | [L230](../../Battlezonemap/FluxDetails.lua#L230) |
| `EnsureDetailsMaxWindows` | [L258](../../Battlezonemap/FluxDetails.lua#L258) |
| `tbl.RefreshLinetbl.RefreshLine` | [L361](../../Battlezonemap/FluxDetails.lua#L361) |
| `SuppressDetailsInstanceChrome` | [L381](../../Battlezonemap/FluxDetails.lua#L381) |
| `SuppressDetailsStretchButton` | [L402](../../Battlezonemap/FluxDetails.lua#L402) |
| `w.SetParentw.ClearAllPoints` | [L675](../../Battlezonemap/FluxDetails.lua#L675) |
| `endw.SetPoint` | [L686](../../Battlezonemap/FluxDetails.lua#L686) |
| `endw.SetParent` | [L699](../../Battlezonemap/FluxDetails.lua#L699) |
| `inst.ReajustaGumpendinst.ReajustaGump` | [L848](../../Battlezonemap/FluxDetails.lua#L848) |
| `inst.RestoreMainWindowPositionendinst.RestoreMainWindowPosition` | [L864](../../Battlezonemap/FluxDetails.lua#L864) |
| `inst.RestoreMainWindowPositionNoResizeendinst.RestoreMainWindowPositionNoResize` | [L877](../../Battlezonemap/FluxDetails.lua#L877) |
| `D.RestoreMainWindowPositionD.RestoreMainWindowPosition` | [L896](../../Battlezonemap/FluxDetails.lua#L896) |
| `D.RestoreMainWindowPositionNoResizeD.RestoreMainWindowPositionNoResize` | [L912](../../Battlezonemap/FluxDetails.lua#L912) |
| `D.AtivarInstanciaD.AtivarInstancia` | [L927](../../Battlezonemap/FluxDetails.lua#L927) |
| `FluxDetails:Embed` | [L1463](../../Battlezonemap/FluxDetails.lua#L1463) |
| `FluxDetails:CopyLayoutPreset` | [L1635](../../Battlezonemap/FluxDetails.lua#L1635) |
| `FluxDetails:Hide` | [L1657](../../Battlezonemap/FluxDetails.lua#L1657) |
| `FluxDetails:IsEmbedded` | [L1694](../../Battlezonemap/FluxDetails.lua#L1694) |
| `FluxDetails:ApplyPostLoginState` | [L1701](../../Battlezonemap/FluxDetails.lua#L1701) |
| `FluxDetails:RefreshEmbeddedLayout` | [L1730](../../Battlezonemap/FluxDetails.lua#L1730) |
| `FluxDetails:SyncGeometryFromLayout` | [L1750](../../Battlezonemap/FluxDetails.lua#L1750) |
| `FluxDetails:StabilizeAfterLayoutChange` | [L1777](../../Battlezonemap/FluxDetails.lua#L1777) |
| `FluxDetails:ResetAllDataIfOutOfCombat` | [L1792](../../Battlezonemap/FluxDetails.lua#L1792) |

### Battlezonemap/FluxDetailsForever.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `trueparser.UpdateDamageMeterSwap` | [L116](../../Battlezonemap/FluxDetailsForever.lua#L116) |
| `thenDF.IsAddonApocalypseWow` | [L152](../../Battlezonemap/FluxDetailsForever.lua#L152) |
| `Details:IsUsingBlizzardAPI` | [L157](../../Battlezonemap/FluxDetailsForever.lua#L157) |
| `privateNs.UpdateIsAllowed` | [L164](../../Battlezonemap/FluxDetailsForever.lua#L164) |

### Battlezonemap/FluxDetailsWoWSkinTint.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxDetailsWoWSkinTint.GetPlayerClassRGB` | [L20](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L20) |
| `FluxDetailsWoWSkinTint.HidePaneBorder` | [L54](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L54) |
| `FluxDetailsWoWSkinTint.ApplyPaneBorder` | [L64](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L64) |
| `FluxDetailsWoWSkinTint.ApplyToInstance` | [L78](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L78) |
| `FluxDetailsWoWSkinTint.RefreshAllEmbeddedInstances` | [L112](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L112) |
| `FluxDetailsWoWSkinTint.EnsureInstanceColorHook` | [L123](../../Battlezonemap/FluxDetailsWoWSkinTint.lua#L123) |

### Battlezonemap/FluxMeterLayout.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxMeterLayout.IsDetailsAddonLoaded` | [L159](../../Battlezonemap/FluxMeterLayout.lua#L159) |
| `FluxMeterLayout.HasBlizzardDamageMeterClient` | [L172](../../Battlezonemap/FluxMeterLayout.lua#L172) |
| `FluxMeterLayout.GetMeterBackend` | [L187](../../Battlezonemap/FluxMeterLayout.lua#L187) |
| `FluxMeterLayout.IsBlizzardBackend` | [L197](../../Battlezonemap/FluxMeterLayout.lua#L197) |
| `FluxMeterLayout.IsDetailsBackend` | [L201](../../Battlezonemap/FluxMeterLayout.lua#L201) |
| `FluxMeterLayout.HasMeterBackend` | [L205](../../Battlezonemap/FluxMeterLayout.lua#L205) |
| `FluxMeterLayout.HasStandaloneThreat` | [L210](../../Battlezonemap/FluxMeterLayout.lua#L210) |
| `FluxMeterLayout.IsThreatSlot` | [L214](../../Battlezonemap/FluxMeterLayout.lua#L214) |
| `FluxMeterLayout.GetMaxPanes` | [L218](../../Battlezonemap/FluxMeterLayout.lua#L218) |
| `FluxMeterLayout.GetBuiltinLabels` | [L370](../../Battlezonemap/FluxMeterLayout.lua#L370) |
| `FluxMeterLayout.NormalizeSlot` | [L738](../../Battlezonemap/FluxMeterLayout.lua#L738) |
| `FluxMeterLayout.NormalizeColFracs` | [L742](../../Battlezonemap/FluxMeterLayout.lua#L742) |
| `FluxMeterLayout.CopyLayout` | [L746](../../Battlezonemap/FluxMeterLayout.lua#L746) |
| `FluxMeterLayout.GetWorkingLayout` | [L750](../../Battlezonemap/FluxMeterLayout.lua#L750) |
| `FluxMeterLayout.GetActiveLayoutId` | [L756](../../Battlezonemap/FluxMeterLayout.lua#L756) |
| `FluxMeterLayout.GetUserLayouts` | [L761](../../Battlezonemap/FluxMeterLayout.lua#L761) |
| `FluxMeterLayout.GetBuiltinCount` | [L766](../../Battlezonemap/FluxMeterLayout.lua#L766) |
| `FluxMeterLayout.ApplyBuiltin` | [L773](../../Battlezonemap/FluxMeterLayout.lua#L773) |
| `FluxMeterLayout.LoadUser` | [L783](../../Battlezonemap/FluxMeterLayout.lua#L783) |
| `FluxMeterLayout.SaveWorkingAsNew` | [L795](../../Battlezonemap/FluxMeterLayout.lua#L795) |
| `FluxMeterLayout.SaveWorkingOverActive` | [L806](../../Battlezonemap/FluxMeterLayout.lua#L806) |
| `FluxMeterLayout.RenameActive` | [L824](../../Battlezonemap/FluxMeterLayout.lua#L824) |
| `FluxMeterLayout.DeleteActive` | [L839](../../Battlezonemap/FluxMeterLayout.lua#L839) |
| `FluxMeterLayout.SetTopColCount` | [L866](../../Battlezonemap/FluxMeterLayout.lua#L866) |
| `FluxMeterLayout.SetBottomColCount` | [L890](../../Battlezonemap/FluxMeterLayout.lua#L890) |
| `FluxMeterLayout.CanSetTopColCount` | [L919](../../Battlezonemap/FluxMeterLayout.lua#L919) |
| `FluxMeterLayout.CanSetBottomColCount` | [L928](../../Battlezonemap/FluxMeterLayout.lua#L928) |
| `FluxMeterLayout.SetSlot` | [L937](../../Battlezonemap/FluxMeterLayout.lua#L937) |
| `FluxMeterLayout.SetTopRowFrac` | [L966](../../Battlezonemap/FluxMeterLayout.lua#L966) |
| `FluxMeterLayout.SetColFracs` | [L974](../../Battlezonemap/FluxMeterLayout.lua#L974) |
| `FluxMeterLayout.SlotIcon` | [L1012](../../Battlezonemap/FluxMeterLayout.lua#L1012) |
| `FluxMeterLayout.BuildCatalog` | [L1121](../../Battlezonemap/FluxMeterLayout.lua#L1121) |
| `FluxMeterLayout.SlotShortLabel` | [L1236](../../Battlezonemap/FluxMeterLayout.lua#L1236) |
| `FluxMeterLayout.SlotColor` | [L1249](../../Battlezonemap/FluxMeterLayout.lua#L1249) |
| `FluxMeterLayout.CancelPendingWork` | [L1347](../../Battlezonemap/FluxMeterLayout.lua#L1347) |
| `FluxMeterLayout.ReembedQuiet` | [L1363](../../Battlezonemap/FluxMeterLayout.lua#L1363) |
| `FluxMeterLayout.ScheduleReembed` | [L1367](../../Battlezonemap/FluxMeterLayout.lua#L1367) |
| `FluxMeterLayout.OnNativeMeterTypeChanged` | [L1373](../../Battlezonemap/FluxMeterLayout.lua#L1373) |
| `FluxMeterLayout.OpenNativeMenu` | [L1391](../../Battlezonemap/FluxMeterLayout.lua#L1391) |
| `FluxMeterLayout.SelectNativeType` | [L1403](../../Battlezonemap/FluxMeterLayout.lua#L1403) |
| `FluxMeterLayout.CommitUserLayout` | [L1426](../../Battlezonemap/FluxMeterLayout.lua#L1426) |
| `FluxMeterLayout.GetPickerGroups` | [L1457](../../Battlezonemap/FluxMeterLayout.lua#L1457) |
| `FluxMeterLayout.IsEditorOpen` | [L1508](../../Battlezonemap/FluxMeterLayout.lua#L1508) |
| `FluxMeterLayout.CloseEditor` | [L1512](../../Battlezonemap/FluxMeterLayout.lua#L1512) |
| `b:SetActive` | [L1846](../../Battlezonemap/FluxMeterLayout.lua#L1846) |
| `f:RefreshPicker` | [L2133](../../Battlezonemap/FluxMeterLayout.lua#L2133) |
| `f:RebuildLibList` | [L2237](../../Battlezonemap/FluxMeterLayout.lua#L2237) |
| `f:RefreshCanvas` | [L2320](../../Battlezonemap/FluxMeterLayout.lua#L2320) |
| `f:Refresh` | [L2427](../../Battlezonemap/FluxMeterLayout.lua#L2427) |
| `FluxMeterLayout.DetachFromHost` | [L2514](../../Battlezonemap/FluxMeterLayout.lua#L2514) |
| `FluxMeterLayout.AttachToHost` | [L2526](../../Battlezonemap/FluxMeterLayout.lua#L2526) |
| `FluxMeterLayout.FitEditorToHost` | [L2574](../../Battlezonemap/FluxMeterLayout.lua#L2574) |
| `FluxMeterLayout.AttachToAceWidget` | [L2604](../../Battlezonemap/FluxMeterLayout.lua#L2604) |
| `FluxMeterLayout.DetachFromAceWidget` | [L2627](../../Battlezonemap/FluxMeterLayout.lua#L2627) |
| `FluxMeterLayout.IsEmbeddedInOptions` | [L2634](../../Battlezonemap/FluxMeterLayout.lua#L2634) |
| `FluxMeterLayout.OpenEditor` | [L2638](../../Battlezonemap/FluxMeterLayout.lua#L2638) |
| `FluxMeterLayout.Init` | [L2664](../../Battlezonemap/FluxMeterLayout.lua#L2664) |

### Battlezonemap/FluxMeterReadout.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `Readout:IsAvailable` | [L26](../../Battlezonemap/FluxMeterReadout.lua#L26) |
| `Readout:GetPane` | [L215](../../Battlezonemap/FluxMeterReadout.lua#L215) |

### Battlezonemap/FluxMeterSkin.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `Skin:GetGridPixelCoordinates` | [L51](../../Battlezonemap/FluxMeterSkin.lua#L51) |
| `Skin:SnapGridOffset` | [L62](../../Battlezonemap/FluxMeterSkin.lua#L62) |
| `Skin:StyleFont` | [L115](../../Battlezonemap/FluxMeterSkin.lua#L115) |
| `Skin:StyleTitleFont` | [L125](../../Battlezonemap/FluxMeterSkin.lua#L125) |
| `Skin:StyleRowBackground` | [L129](../../Battlezonemap/FluxMeterSkin.lua#L129) |
| `Skin:ApplyToEntry` | [L140](../../Battlezonemap/FluxMeterSkin.lua#L140) |
| `Skin:ApplyPaneBorder` | [L198](../../Battlezonemap/FluxMeterSkin.lua#L198) |
| `Skin:SetPaneNeighbors` | [L251](../../Battlezonemap/FluxMeterSkin.lua#L251) |
| `Skin:HidePaneBorder` | [L264](../../Battlezonemap/FluxMeterSkin.lua#L264) |
| `ifnotstate.repairHeaderControlsthenstate.repairHeaderControls` | [L589](../../Battlezonemap/FluxMeterSkin.lua#L589) |
| `Skin:RefreshHeaderControls` | [L661](../../Battlezonemap/FluxMeterSkin.lua#L661) |
| `Skin:SyncNativeTimer` | [L888](../../Battlezonemap/FluxMeterSkin.lua#L888) |
| `Skin:SetOwnedTimerText` | [L925](../../Battlezonemap/FluxMeterSkin.lua#L925) |
| `Skin:ApplyToWindow` | [L967](../../Battlezonemap/FluxMeterSkin.lua#L967) |
| `Skin:ApplyToOwnedPane` | [L991](../../Battlezonemap/FluxMeterSkin.lua#L991) |
| `Skin:RefreshTheme` | [L1052](../../Battlezonemap/FluxMeterSkin.lua#L1052) |
| `Skin:ReleaseWindow` | [L1060](../../Battlezonemap/FluxMeterSkin.lua#L1060) |
| `Skin:ReleaseAllNative` | [L1089](../../Battlezonemap/FluxMeterSkin.lua#L1089) |

### Battlezonemap/FluxThreat.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `Threat:OnDetailsEvent` | [L140](../../Battlezonemap/FluxThreat.lua#L140) |
| `Threat:UpdateContainers` | [L226](../../Battlezonemap/FluxThreat.lua#L226) |
| `Threat:UpdateRowWidths` | [L232](../../Battlezonemap/FluxThreat.lua#L232) |
| `Threat:HideBars` | [L238](../../Battlezonemap/FluxThreat.lua#L238) |
| `Threat:SizeChanged` | [L426](../../Battlezonemap/FluxThreat.lua#L426) |
| `Threat:RefreshRow` | [L454](../../Battlezonemap/FluxThreat.lua#L454) |
| `Threat:RefreshRows` | [L475](../../Battlezonemap/FluxThreat.lua#L475) |
| `Threat:NewRow` | [L481](../../Battlezonemap/FluxThreat.lua#L481) |
| `Threat:TargetChanged` | [L808](../../Battlezonemap/FluxThreat.lua#L808) |
| `Threat:Start` | [L815](../../Battlezonemap/FluxThreat.lua#L815) |
| `Threat:Stop` | [L822](../../Battlezonemap/FluxThreat.lua#L822) |
| `Threat:Cancel` | [L827](../../Battlezonemap/FluxThreat.lua#L827) |
| `Threat:OnThreatListOrRosterEvent` | [L846](../../Battlezonemap/FluxThreat.lua#L846) |
| `Threat:SyncThreatPollingScript` | [L918](../../Battlezonemap/FluxThreat.lua#L918) |
| `Threat:SetCombatListEvents` | [L925](../../Battlezonemap/FluxThreat.lua#L925) |
| `Threat:OnEvent` | [L941](../../Battlezonemap/FluxThreat.lua#L941) |

### Battlezonemap/FluxThreatMeter.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `Meter:IsAvailable` | [L50](../../Battlezonemap/FluxThreatMeter.lua#L50) |
| `Meter:RefreshLayout` | [L371](../../Battlezonemap/FluxThreatMeter.lua#L371) |
| `Meter:Embed` | [L384](../../Battlezonemap/FluxThreatMeter.lua#L384) |
| `Meter:GetFrame` | [L396](../../Battlezonemap/FluxThreatMeter.lua#L396) |
| `Meter:Show` | [L398](../../Battlezonemap/FluxThreatMeter.lua#L398) |
| `Meter:Hide` | [L406](../../Battlezonemap/FluxThreatMeter.lua#L406) |
| `Meter:Cleanup` | [L411](../../Battlezonemap/FluxThreatMeter.lua#L411) |

### Battlezonemap/FluxWindowFrame.lua

Owner: [10-flux-window.md](../10-flux-window.md).

| Declaration | Source |
|---|---|
| `FluxWindowFrame:ApplyBottomLiftFromStatusBar` | [L225](../../Battlezonemap/FluxWindowFrame.lua#L225) |
| `FluxWindowFrame:GetFrame` | [L236](../../Battlezonemap/FluxWindowFrame.lua#L236) |
| `FluxWindowFrame:SetMeterPerimeterLayer` | [L286](../../Battlezonemap/FluxWindowFrame.lua#L286) |
| `FluxWindowFrame:Show` | [L309](../../Battlezonemap/FluxWindowFrame.lua#L309) |
| `FluxWindowFrame:Hide` | [L323](../../Battlezonemap/FluxWindowFrame.lua#L323) |
| `FluxWindowFrame:Toggle` | [L337](../../Battlezonemap/FluxWindowFrame.lua#L337) |
| `FluxWindowFrame:SetSize` | [L348](../../Battlezonemap/FluxWindowFrame.lua#L348) |
| `FluxWindowFrame:SetOffset` | [L367](../../Battlezonemap/FluxWindowFrame.lua#L367) |
| `FluxWindowFrame:GetContentFrame` | [L380](../../Battlezonemap/FluxWindowFrame.lua#L380) |
| `FluxWindowFrame:SetBorderColor` | [L390](../../Battlezonemap/FluxWindowFrame.lua#L390) |
| `FluxWindowFrame:SetBackdropColor` | [L401](../../Battlezonemap/FluxWindowFrame.lua#L401) |
| `FluxWindowFrame:SetClassColor` | [L410](../../Battlezonemap/FluxWindowFrame.lua#L410) |
| `FluxWindowFrame:ShowMeterLayoutMenu` | [L423](../../Battlezonemap/FluxWindowFrame.lua#L423) |
| `FluxWindowFrame:IsMeterEditMode` | [L427](../../Battlezonemap/FluxWindowFrame.lua#L427) |
| `FluxWindowFrame:ExitMeterEditMode` | [L431](../../Battlezonemap/FluxWindowFrame.lua#L431) |
| `FluxWindowFrame:ReembedMeterQuiet` | [L437](../../Battlezonemap/FluxWindowFrame.lua#L437) |
| `FluxWindowFrame:AddTab` | [L712](../../Battlezonemap/FluxWindowFrame.lua#L712) |
| `FluxWindowFrame:SwitchToTab` | [L873](../../Battlezonemap/FluxWindowFrame.lua#L873) |
| `FluxWindowFrame:RemoveTab` | [L927](../../Battlezonemap/FluxWindowFrame.lua#L927) |
| `FluxWindowFrame:GetTabContent` | [L961](../../Battlezonemap/FluxWindowFrame.lua#L961) |
| `FluxWindowFrame:GetActiveTab` | [L966](../../Battlezonemap/FluxWindowFrame.lua#L966) |
| `FluxWindowFrame:GetManagedTabNames` | [L1037](../../Battlezonemap/FluxWindowFrame.lua#L1037) |
| `FluxWindowFrame:GetTabOrder` | [L1041](../../Battlezonemap/FluxWindowFrame.lua#L1041) |
| `FluxWindowFrame:IsTabEnabled` | [L1046](../../Battlezonemap/FluxWindowFrame.lua#L1046) |
| `FluxWindowFrame:GetFirstEnabledTab` | [L1055](../../Battlezonemap/FluxWindowFrame.lua#L1055) |
| `FluxWindowFrame:CountEnabledTabs` | [L1069](../../Battlezonemap/FluxWindowFrame.lua#L1069) |
| `FluxWindowFrame:RepositionTabs` | [L1080](../../Battlezonemap/FluxWindowFrame.lua#L1080) |
| `FluxWindowFrame:ApplyTabConfig` | [L1142](../../Battlezonemap/FluxWindowFrame.lua#L1142) |
| `FluxWindowFrame:ReleaseMinimapEmbedIfMapDisabled` | [L1149](../../Battlezonemap/FluxWindowFrame.lua#L1149) |
| `FluxWindowFrame:SetTabEnabled` | [L1169](../../Battlezonemap/FluxWindowFrame.lua#L1169) |
| `FluxWindowFrame:MoveTabInOrder` | [L1193](../../Battlezonemap/FluxWindowFrame.lua#L1193) |
| `FluxWindowFrame:SetTabOrder` | [L1220](../../Battlezonemap/FluxWindowFrame.lua#L1220) |
| `FluxWindowFrame:ResetTabConfigDefaults` | [L1250](../../Battlezonemap/FluxWindowFrame.lua#L1250) |
| `FluxWindowFrame:GetMeterLayoutConfig` | [L1261](../../Battlezonemap/FluxWindowFrame.lua#L1261) |
| `FluxWindowFrame:GetMeterPresetIndex` | [L1280](../../Battlezonemap/FluxWindowFrame.lua#L1280) |
| `FluxWindowFrame:SetMeterPresetIndex` | [L1286](../../Battlezonemap/FluxWindowFrame.lua#L1286) |
| `FluxWindowFrame_RefreshTabAccent` | [L1810](../../Battlezonemap/FluxWindowFrame.lua#L1810) |

### Binding/Core/Action.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Action.SpellDataCached` | [L42](../../Binding/Core/Action.lua#L42) |
| `Action.RequestSpellData` | [L59](../../Binding/Core/Action.lua#L59) |
| `Action.NoteSpellDataLoaded` | [L74](../../Binding/Core/Action.lua#L74) |
| `Action.Spell` | [L115](../../Binding/Core/Action.lua#L115) |
| `Action.PetSpell` | [L131](../../Binding/Core/Action.lua#L131) |
| `Action.IsPetSpell` | [L140](../../Binding/Core/Action.lua#L140) |
| `Action.Item` | [L144](../../Binding/Core/Action.lua#L144) |
| `Action.EquipSlot` | [L152](../../Binding/Core/Action.lua#L152) |
| `Action.Macro` | [L158](../../Binding/Core/Action.lua#L158) |
| `Action.Extra` | [L164](../../Binding/Core/Action.lua#L164) |
| `Action.FromCursor` | [L175](../../Binding/Core/Action.lua#L175) |
| `Action.FromSpellbookRow` | [L240](../../Binding/Core/Action.lua#L240) |
| `Action.SpellNameKey` | [L273](../../Binding/Core/Action.lua#L273) |
| `Action.ShouldOfferRankSync` | [L289](../../Binding/Core/Action.lua#L289) |
| `Action.IsRankSyncByName` | [L293](../../Binding/Core/Action.lua#L293) |
| `Action.Key` | [L303](../../Binding/Core/Action.lua#L303) |
| `Action.FamilyKey` | [L320](../../Binding/Core/Action.lua#L320) |
| `Action.SlotActionKey` | [L330](../../Binding/Core/Action.lua#L330) |
| `Action.KeysMatch` | [L341](../../Binding/Core/Action.lua#L341) |
| `Action.GetRankSubtext` | [L361](../../Binding/Core/Action.lua#L361) |
| `Action.GetNameWithRank` | [L369](../../Binding/Core/Action.lua#L369) |
| `Action.SetRankSyncByName` | [L448](../../Binding/Core/Action.lua#L448) |
| `Action.RemoveRank` | [L543](../../Binding/Core/Action.lua#L543) |
| `Action.GetName` | [L589](../../Binding/Core/Action.lua#L589) |
| `Action.GetIcon` | [L626](../../Binding/Core/Action.lua#L626) |
| `Action.InvalidateSpellBookCache` | [L715](../../Binding/Core/Action.lua#L715) |
| `Action.IsAvailable` | [L732](../../Binding/Core/Action.lua#L732) |
| `Action.GetCount` | [L803](../../Binding/Core/Action.lua#L803) |
| `Action.MacroToken` | [L822](../../Binding/Core/Action.lua#L822) |

### Binding/Core/Apply.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `FluxBinding.BindingHasLivePlace` | [L309](../../Binding/Core/Apply.lua#L309) |
| `FluxBinding.IsBindingRespecRelevant` | [L383](../../Binding/Core/Apply.lua#L383) |
| `FluxBinding.PrunePristineBindings` | [L390](../../Binding/Core/Apply.lua#L390) |
| `_G.FluxActionBarPeekSlotOccupancyChanged` | [L1073](../../Binding/Core/Apply.lua#L1073) |
| `_G.FluxActionBarPeekSlotOccupancyPrevious` | [L1093](../../Binding/Core/Apply.lua#L1093) |
| `_G.FluxActionBarConsumeOccupancyDirty` | [L1101](../../Binding/Core/Apply.lua#L1101) |
| `_G.FluxActionBarConsumeAllOccupancyDirty` | [L1110](../../Binding/Core/Apply.lua#L1110) |
| `_G.FluxActionBarSeedSlotOccupancyCache` | [L1118](../../Binding/Core/Apply.lua#L1118) |
| `_G.FluxActionBarPeekSlotOccupancy_ClearCache` | [L1129](../../Binding/Core/Apply.lua#L1129) |
| `FluxBinding.HasActiveWork` | [L2495](../../Binding/Core/Apply.lua#L2495) |
| `FluxBinding.GetActiveWorkInfo` | [L2508](../../Binding/Core/Apply.lua#L2508) |
| `FluxBinding.RequestApplyAll` | [L2526](../../Binding/Core/Apply.lua#L2526) |
| `FluxBinding.NotifyOccupancyChanged` | [L2547](../../Binding/Core/Apply.lua#L2547) |
| `FluxBinding.NotifyBarSlotChanged` | [L2596](../../Binding/Core/Apply.lua#L2596) |
| `FluxBinding.NotifyBarSlotsChanged` | [L2605](../../Binding/Core/Apply.lua#L2605) |
| `FluxBinding.NotifyBindingChanged` | [L2619](../../Binding/Core/Apply.lua#L2619) |
| `FluxBinding.NotifyBindingsAvailabilityChanged` | [L2636](../../Binding/Core/Apply.lua#L2636) |
| `FluxBinding.NormalizeChord` | [L2644](../../Binding/Core/Apply.lua#L2644) |
| `FluxBinding.GetWorldChordTarget` | [L2650](../../Binding/Core/Apply.lua#L2650) |
| `FluxBinding.FindColumnForChord` | [L2657](../../Binding/Core/Apply.lua#L2657) |
| `FluxBinding.RegisterApplied` | [L2661](../../Binding/Core/Apply.lua#L2661) |
| `FluxBinding.GetLastApplyStats` | [L2665](../../Binding/Core/Apply.lua#L2665) |
| `FluxBinding.CanUseMultiCastExtras` | [L2672](../../Binding/Core/Apply.lua#L2672) |
| `FluxBinding.GetPeersForChord` | [L2818](../../Binding/Core/Apply.lua#L2818) |
| `FluxBinding.GetEditorOverlap` | [L2868](../../Binding/Core/Apply.lua#L2868) |
| `FluxBinding.GetPreviewForBinding` | [L2939](../../Binding/Core/Apply.lua#L2939) |
| `FluxBinding.Debug` | [L3050](../../Binding/Core/Apply.lua#L3050) |

### Binding/Core/BindingTooltip.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `BT.AppendForButton` | [L385](../../Binding/Core/BindingTooltip.lua#L385) |
| `BT.OnLabTooltip` | [L676](../../Binding/Core/BindingTooltip.lua#L676) |
| `BT.InstallHooks` | [L708](../../Binding/Core/BindingTooltip.lua#L708) |

### Binding/Core/ChordMap.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `ChordMap.Parse` | [L40](../../Binding/Core/ChordMap.lua#L40) |
| `ChordMap.Normalize` | [L61](../../Binding/Core/ChordMap.lua#L61) |
| `ChordMap.IsMouseChord` | [L72](../../Binding/Core/ChordMap.lua#L72) |
| `ChordMap.Invalidate` | [L104](../../Binding/Core/ChordMap.lua#L104) |
| `ChordMap.FindColumnForChord` | [L108](../../Binding/Core/ChordMap.lua#L108) |
| `ChordMap.Route` | [L123](../../Binding/Core/ChordMap.lua#L123) |
| `ChordMap.SlotsForChord` | [L186](../../Binding/Core/ChordMap.lua#L186) |

### Binding/Core/Conditions.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Conditions.CanOfferModAlt` | [L88](../../Binding/Core/Conditions.lua#L88) |
| `Conditions.CanOfferModShiftCtrl` | [L95](../../Binding/Core/Conditions.lua#L95) |
| `Conditions.ResolvedModFlags` | [L115](../../Binding/Core/Conditions.lua#L115) |
| `Conditions.SubHasModCondition` | [L133](../../Binding/Core/Conditions.lua#L133) |
| `Conditions.SanitizeModLoadOptions` | [L139](../../Binding/Core/Conditions.lua#L139) |
| `Conditions.MacroTokensForSub` | [L159](../../Binding/Core/Conditions.lua#L159) |
| `Conditions.SubHasMacroCondition` | [L189](../../Binding/Core/Conditions.lua#L189) |
| `Conditions.SummarizeSub` | [L198](../../Binding/Core/Conditions.lua#L198) |
| `Conditions.SubPassesLoadGates` | [L469](../../Binding/Core/Conditions.lua#L469) |
| `Conditions.IsActive` | [L514](../../Binding/Core/Conditions.lua#L514) |
| `Conditions.IsParked` | [L541](../../Binding/Core/Conditions.lua#L541) |
| `Conditions.DiffAvailability` | [L553](../../Binding/Core/Conditions.lua#L553) |
| `Conditions.InvalidateAvailability` | [L573](../../Binding/Core/Conditions.lua#L573) |
| `Conditions.EnsureInventoryListener` | [L584](../../Binding/Core/Conditions.lua#L584) |

### Binding/Core/DB.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `DB.NewFormSubProfile` | [L56](../../Binding/Core/DB.lua#L56) |
| `DB.NewBinding` | [L121](../../Binding/Core/DB.lua#L121) |
| `DB.SetDocumentOverride` | [L161](../../Binding/Core/DB.lua#L161) |
| `DB.GetDocumentOverride` | [L170](../../Binding/Core/DB.lua#L170) |
| `DB.IsOverrideActive` | [L174](../../Binding/Core/DB.lua#L174) |
| `DB.Ensure` | [L178](../../Binding/Core/DB.lua#L178) |
| `DB.EnsureLive` | [L192](../../Binding/Core/DB.lua#L192) |
| `DB.IsReady` | [L205](../../Binding/Core/DB.lua#L205) |
| `DB.Get` | [L209](../../Binding/Core/DB.lua#L209) |
| `DB.All` | [L214](../../Binding/Core/DB.lua#L214) |
| `DB.SortedUids` | [L219](../../Binding/Core/DB.lua#L219) |
| `DB.Add` | [L229](../../Binding/Core/DB.lua#L229) |
| `DB.Remove` | [L242](../../Binding/Core/DB.lua#L242) |
| `DB.EnsureFormSub` | [L264](../../Binding/Core/DB.lua#L264) |
| `DB.NormalizeMacroExtras` | [L300](../../Binding/Core/DB.lua#L300) |
| `DB.IsMacroExtraAvailable` | [L322](../../Binding/Core/DB.lua#L322) |
| `DB.FilterMacroExtras` | [L350](../../Binding/Core/DB.lua#L350) |
| `DB.GetMacroExtras` | [L368](../../Binding/Core/DB.lua#L368) |
| `DB.ClampMainCastIndex` | [L374](../../Binding/Core/DB.lua#L374) |
| `DB.GetMainCastIndex` | [L388](../../Binding/Core/DB.lua#L388) |
| `DB.SetMainCastIndex` | [L396](../../Binding/Core/DB.lua#L396) |
| `DB.SetMacroExtras` | [L406](../../Binding/Core/DB.lua#L406) |
| `DB.SplitMacroExtrasAroundMain` | [L416](../../Binding/Core/DB.lua#L416) |
| `DB.BuildMultiCastOrderRows` | [L432](../../Binding/Core/DB.lua#L432) |
| `DB.ApplyMultiCastOrderRows` | [L456](../../Binding/Core/DB.lua#L456) |
| `DB.GetMacroExtraIcon` | [L478](../../Binding/Core/DB.lua#L478) |
| `DB.GetMacroExtraLabel` | [L509](../../Binding/Core/DB.lua#L509) |
| `DB.MacroExtraMatchesAction` | [L553](../../Binding/Core/DB.lua#L553) |
| `DB.MacroExtraToAction` | [L578](../../Binding/Core/DB.lua#L578) |
| `DB.DefaultBadgeOpts` | [L597](../../Binding/Core/DB.lua#L597) |
| `DB.FindBindingForMacroExtra` | [L613](../../Binding/Core/DB.lua#L613) |
| `DB.GetBadgeOptsForMacroExtra` | [L674](../../Binding/Core/DB.lua#L674) |
| `DB.FindBindingsUsingMacroExtra` | [L690](../../Binding/Core/DB.lua#L690) |
| `DB.GetMacroExtrasDisplay` | [L727](../../Binding/Core/DB.lua#L727) |
| `DB.GetFormSub` | [L750](../../Binding/Core/DB.lua#L750) |
| `DB.HasDedicatedFormSub` | [L755](../../Binding/Core/DB.lua#L755) |
| `DB.IsCustomActiveForForm` | [L763](../../Binding/Core/DB.lua#L763) |
| `DB.DeepCopyFormSub` | [L777](../../Binding/Core/DB.lua#L777) |
| `DB.CopyFormSub` | [L789](../../Binding/Core/DB.lua#L789) |
| `DB.GetChordStackOrder` | [L849](../../Binding/Core/DB.lua#L849) |
| `DB.GetBadgeCornerOrder` | [L853](../../Binding/Core/DB.lua#L853) |
| `DB.SetChordStackOrder` | [L857](../../Binding/Core/DB.lua#L857) |
| `DB.SetBadgeCornerOrder` | [L861](../../Binding/Core/DB.lua#L861) |
| `DB.IsFormPageEnabled` | [L869](../../Binding/Core/DB.lua#L869) |
| `DB.SetFormPageEnabled` | [L874](../../Binding/Core/DB.lua#L874) |
| `DB.UidsForActionKey` | [L892](../../Binding/Core/DB.lua#L892) |
| `DB.FindUidForPlace` | [L910](../../Binding/Core/DB.lua#L910) |
| `DB.FindUnplacedUidForActionKey` | [L949](../../Binding/Core/DB.lua#L949) |
| `DB.GetRankSyncNames` | [L962](../../Binding/Core/DB.lua#L962) |
| `DB.IsRankSyncName` | [L966](../../Binding/Core/DB.lua#L966) |
| `DB.SetRankSyncName` | [L971](../../Binding/Core/DB.lua#L971) |

### Binding/Core/Engraving.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Engraving.Refresh` | [L117](../../Binding/Core/Engraving.lua#L117) |
| `Engraving.ResolveLearnedSpellId` | [L129](../../Binding/Core/Engraving.lua#L129) |
| `Engraving.MapSavedRuneId` | [L157](../../Binding/Core/Engraving.lua#L157) |
| `Engraving.IsEquippedRuneAbility` | [L173](../../Binding/Core/Engraving.lua#L173) |
| `Engraving.IsOwnedRuneAbility` | [L180](../../Binding/Core/Engraving.lua#L180) |
| `Engraving.IsRuneAbilitySpell` | [L191](../../Binding/Core/Engraving.lua#L191) |
| `Engraving.ResolveCastIdAndName` | [L197](../../Binding/Core/Engraving.lua#L197) |
| `Engraving.MigrateBindingDB` | [L216](../../Binding/Core/Engraving.lua#L216) |

### Binding/Core/Forms.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Forms.Invalidate` | [L91](../../Binding/Core/Forms.lua#L91) |
| `Forms.GetTokens` | [L97](../../Binding/Core/Forms.lua#L97) |
| `Forms.GetTokenInfo` | [L101](../../Binding/Core/Forms.lua#L101) |
| `Forms.HasMultipleForms` | [L106](../../Binding/Core/Forms.lua#L106) |
| `Forms.PageForToken` | [L112](../../Binding/Core/Forms.lua#L112) |
| `Forms.MacroCondition` | [L122](../../Binding/Core/Forms.lua#L122) |
| `Forms.TokenHasMacroCondition` | [L153](../../Binding/Core/Forms.lua#L153) |
| `Forms.HasMacroConditionForms` | [L159](../../Binding/Core/Forms.lua#L159) |
| `Forms.ConditionGroupsForTokens` | [L175](../../Binding/Core/Forms.lua#L175) |
| `Forms.GetCurrentToken` | [L219](../../Binding/Core/Forms.lua#L219) |
| `Forms.GetTokenIcon` | [L243](../../Binding/Core/Forms.lua#L243) |

### Binding/Core/MacroFactory.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Factory.MacrotextMax` | [L34](../../Binding/Core/MacroFactory.lua#L34) |
| `Factory.IsFactoryMouseover` | [L711](../../Binding/Core/MacroFactory.lua#L711) |
| `Factory.IdleMacroText` | [L733](../../Binding/Core/MacroFactory.lua#L733) |
| `Factory.HasPeerOverlay` | [L794](../../Binding/Core/MacroFactory.lua#L794) |
| `Factory.NeedsHiddenClick` | [L810](../../Binding/Core/MacroFactory.lua#L810) |
| `Factory.StripOverlayMode` | [L854](../../Binding/Core/MacroFactory.lua#L854) |
| `Factory.BuildForward` | [L1067](../../Binding/Core/MacroFactory.lua#L1067) |
| `Factory.BuildHover` | [L1161](../../Binding/Core/MacroFactory.lua#L1161) |
| `Factory.BuildStaticBadge` | [L1178](../../Binding/Core/MacroFactory.lua#L1178) |
| `Factory.BuildReverse` | [L1226](../../Binding/Core/MacroFactory.lua#L1226) |

### Binding/Core/Placement.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Placement.PlaceId` | [L237](../../Binding/Core/Placement.lua#L237) |
| `Placement.CatalogBarSlotSet` | [L355](../../Binding/Core/Placement.lua#L355) |
| `Placement.DescribeBarSlot` | [L565](../../Binding/Core/Placement.lua#L565) |
| `Placement.FormatBarSlots` | [L706](../../Binding/Core/Placement.lua#L706) |
| `Placement.IndexExtra` | [L1803](../../Binding/Core/Placement.lua#L1803) |
| `Placement.IndexStance` | [L1816](../../Binding/Core/Placement.lua#L1816) |
| `Placement.IndexMultiCast` | [L1957](../../Binding/Core/Placement.lua#L1957) |
| `Placement.CollectForEntry` | [L2040](../../Binding/Core/Placement.lua#L2040) |
| `Placement.FormatPlaces` | [L2056](../../Binding/Core/Placement.lua#L2056) |
| `Placement.PrimaryChord` | [L2074](../../Binding/Core/Placement.lua#L2074) |
| `Placement.LabelForPlaceId` | [L2091](../../Binding/Core/Placement.lua#L2091) |
| `Placement.ChordForPlaceId` | [L2145](../../Binding/Core/Placement.lua#L2145) |
| `Placement.PlaceActionOnSlot` | [L2250](../../Binding/Core/Placement.lua#L2250) |
| `Placement.TryPlaceActionOnChord` | [L2312](../../Binding/Core/Placement.lua#L2312) |

### Binding/Core/PushPress.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `PushPress.SetIconColor` | [L208](../../Binding/Core/PushPress.lua#L208) |
| `PushPress.ReleaseIfUp` | [L429](../../Binding/Core/PushPress.lua#L429) |
| `PushPress.ClearAll` | [L431](../../Binding/Core/PushPress.lua#L431) |
| `PushPress.HookButton` | [L528](../../Binding/Core/PushPress.lua#L528) |
| `PushPress.EnsureBarButtonPushHooks` | [L590](../../Binding/Core/PushPress.lua#L590) |
| `PushPress.HookKeyer` | [L603](../../Binding/Core/PushPress.lua#L603) |
| `PushPress.WakeUfHoverFromUnitFrame` | [L788](../../Binding/Core/PushPress.lua#L788) |
| `PushPress.ParkUfHoverFromUnitFrame` | [L794](../../Binding/Core/PushPress.lua#L794) |
| `PushPress.WipeUfHover` | [L801](../../Binding/Core/PushPress.lua#L801) |
| `PushPress.RegisterUfHover` | [L807](../../Binding/Core/PushPress.lua#L807) |
| `PushPress.BindButton` | [L843](../../Binding/Core/PushPress.lua#L843) |
| `PushPress.OnApplyComplete` | [L860](../../Binding/Core/PushPress.lua#L860) |

### Binding/Core/SecurePool.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Pool.Acquire` | [L41](../../Binding/Core/SecurePool.lua#L41) |
| `Pool.ArmMacroDelegate` | [L86](../../Binding/Core/SecurePool.lua#L86) |
| `Pool.Retire` | [L122](../../Binding/Core/SecurePool.lua#L122) |
| `Pool.GetStats` | [L130](../../Binding/Core/SecurePool.lua#L130) |

### Binding/Core/SpellLibrary.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `SpellLibrary.GetSpellbookSpells` | [L321](../../Binding/Core/SpellLibrary.lua#L321) |
| `SpellLibrary.InvalidatePetAbilityGate` | [L407](../../Binding/Core/SpellLibrary.lua#L407) |
| `SpellLibrary.PlayerCanUsePetAbilities` | [L444](../../Binding/Core/SpellLibrary.lua#L444) |
| `SpellLibrary.IsPetAbilitySpell` | [L595](../../Binding/Core/SpellLibrary.lua#L595) |
| `SpellLibrary.RememberPetAbilitySpell` | [L610](../../Binding/Core/SpellLibrary.lua#L610) |
| `SpellLibrary.SeedPetAbilitiesFromBindings` | [L619](../../Binding/Core/SpellLibrary.lua#L619) |
| `SpellLibrary.GetPetSpellbookSpells` | [L631](../../Binding/Core/SpellLibrary.lua#L631) |
| `SpellLibrary.PruneSpellRanks` | [L725](../../Binding/Core/SpellLibrary.lua#L725) |
| `SpellLibrary.GetRelevantItems` | [L841](../../Binding/Core/SpellLibrary.lua#L841) |
| `SpellLibrary.GetBoundMacros` | [L885](../../Binding/Core/SpellLibrary.lua#L885) |
| `SpellLibrary.IndexBars` | [L937](../../Binding/Core/SpellLibrary.lua#L937) |
| `SpellLibrary.FormatBarSlots` | [L1001](../../Binding/Core/SpellLibrary.lua#L1001) |
| `SpellLibrary.GetCatalog` | [L1064](../../Binding/Core/SpellLibrary.lua#L1064) |
| `SpellLibrary.CoalescePetCatalogEntries` | [L1281](../../Binding/Core/SpellLibrary.lua#L1281) |
| `SpellLibrary.ExpandByPlace` | [L1333](../../Binding/Core/SpellLibrary.lua#L1333) |
| `SpellLibrary.AppendDraftInstances` | [L1424](../../Binding/Core/SpellLibrary.lua#L1424) |
| `SpellLibrary.GroupByTab` | [L1509](../../Binding/Core/SpellLibrary.lua#L1509) |

### Binding/Input/FluxMouseoverKeybind.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `FluxMouseoverKeybind:HasHoverRoutingActive` | [L2056](../../Binding/Input/FluxMouseoverKeybind.lua#L2056) |
| `FluxMouseoverKeybind:IsHovercastPeekMouseContext` | [L2060](../../Binding/Input/FluxMouseoverKeybind.lua#L2060) |
| `FluxMouseoverKeybind:RegisterFrame` | [L2074](../../Binding/Input/FluxMouseoverKeybind.lua#L2074) |
| `FluxMouseoverKeybind:IsFrameRegistered` | [L2078](../../Binding/Input/FluxMouseoverKeybind.lua#L2078) |
| `FluxMouseoverKeybind:SyncNativePlayerSuppression` | [L2082](../../Binding/Input/FluxMouseoverKeybind.lua#L2082) |
| `FluxMouseoverKeybind:UnregisterBlizzardCompactRaidFrames` | [L2088](../../Binding/Input/FluxMouseoverKeybind.lua#L2088) |
| `FluxMouseoverKeybind:RefreshKeybinds` | [L2120](../../Binding/Input/FluxMouseoverKeybind.lua#L2120) |
| `FluxMouseoverKeybind:ReapplyAllRegisteredFrames` | [L2127](../../Binding/Input/FluxMouseoverKeybind.lua#L2127) |
| `FluxMouseoverKeybind:SetUfHoverRouting` | [L2136](../../Binding/Input/FluxMouseoverKeybind.lua#L2136) |
| `FluxMouseoverKeybind:SetSpellHoverKeys` | [L2165](../../Binding/Input/FluxMouseoverKeybind.lua#L2165) |
| `FluxMouseoverKeybind:FlushPendingHoverRouting` | [L2199](../../Binding/Input/FluxMouseoverKeybind.lua#L2199) |
| `FluxMouseoverKeybind:HasPendingHoverRouting` | [L2214](../../Binding/Input/FluxMouseoverKeybind.lua#L2214) |
| `FluxMouseoverKeybind:DebugRouting` | [L2218](../../Binding/Input/FluxMouseoverKeybind.lua#L2218) |
| `end_G.FluxMouseoverKeybind_DebugRouting` | [L2258](../../Binding/Input/FluxMouseoverKeybind.lua#L2258) |
| `FluxMouseoverKeybind_G.FluxRaidRegisterAllMouseoverKeybindFrames` | [L2265](../../Binding/Input/FluxMouseoverKeybind.lua#L2265) |
| `headerClique.UpdateRegisteredClicks` | [L2296](../../Binding/Input/FluxMouseoverKeybind.lua#L2296) |

### Binding/Respec.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `_G.FluxSpellBindings_CaptureDocSnapshot` | [L186](../../Binding/Respec.lua#L186) |
| `_G.FluxSpellBindings_CancelPendingApply` | [L369](../../Binding/Respec.lua#L369) |
| `_G.FluxSpellBindings_EmptySnapshot` | [L376](../../Binding/Respec.lua#L376) |
| `_G.FluxSpellBindings_CaptureSnapshot` | [L389](../../Binding/Respec.lua#L389) |
| `_G.FluxSpellBindings_MatchesSnapshot` | [L396](../../Binding/Respec.lua#L396) |
| `_G.FluxSpellBindings_IsLegacySnapshot` | [L408](../../Binding/Respec.lua#L408) |
| `_G.FluxSpellBindings_IsV3Snapshot` | [L416](../../Binding/Respec.lua#L416) |
| `_G.FluxSpellBindings_CountBoundSpells` | [L423](../../Binding/Respec.lua#L423) |
| `_G.FluxSpellBindings_CountKeyedBindings` | [L435](../../Binding/Respec.lua#L435) |
| `_G.FluxSpellBindings_CountCustomizedBindings` | [L449](../../Binding/Respec.lua#L449) |
| `_G.FluxSpellBindings_ApplySnapshot` | [L464](../../Binding/Respec.lua#L464) |

### Binding/UI/Browser/Core.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Browser.TryListMouseWheel` | [L148](../../Binding/UI/Browser/Core.lua#L148) |
| `end_G.FluxBindingBrowser_TryListMouseWheel` | [L158](../../Binding/UI/Browser/Core.lua#L158) |
| `Browser.TryTabMouseWheel` | [L163](../../Binding/UI/Browser/Core.lua#L163) |
| `thenreturntrueendendreturnfalseend_G.FluxBindingBrowser_TryTabMouseWheel` | [L197](../../Binding/UI/Browser/Core.lua#L197) |
| `Browser.ActivateLiveSource` | [L725](../../Binding/UI/Browser/Core.lua#L725) |
| `Browser.ActivateProfilePreview` | [L729](../../Binding/UI/Browser/Core.lua#L729) |
| `Browser.PersistPreview` | [L777](../../Binding/UI/Browser/Core.lua#L777) |
| `Browser.UpdatePreviewNote` | [L806](../../Binding/UI/Browser/Core.lua#L806) |
| `Browser.SelectAction` | [L1186](../../Binding/UI/Browser/Core.lua#L1186) |
| `endreturntrueend_G.FluxBindingBrowser_SelectAction` | [L1410](../../Binding/UI/Browser/Core.lua#L1410) |
| `Browser.QueueOpenArg` | [L1415](../../Binding/UI/Browser/Core.lua#L1415) |
| `Browser.ConsumePendingOpen` | [L1421](../../Binding/UI/Browser/Core.lua#L1421) |
| `Browser.RefreshList` | [L1463](../../Binding/UI/Browser/Core.lua#L1463) |
| `endend_G.FluxBindingBrowser_Refresh` | [L1533](../../Binding/UI/Browser/Core.lua#L1533) |
| `endend_G.FluxBindingBrowser_OnEditorCommit` | [L1537](../../Binding/UI/Browser/Core.lua#L1537) |
| `Browser.Show` | [L1916](../../Binding/UI/Browser/Core.lua#L1916) |
| `Browser.Hide` | [L1960](../../Binding/UI/Browser/Core.lua#L1960) |
| `Browser.AttachToAceWidget` | [L1987](../../Binding/UI/Browser/Core.lua#L1987) |
| `Browser.FitToHost` | [L2013](../../Binding/UI/Browser/Core.lua#L2013) |
| `Browser.OnHostResized` | [L2030](../../Binding/UI/Browser/Core.lua#L2030) |
| `Browser.DetachFromAceWidget` | [L2093](../../Binding/UI/Browser/Core.lua#L2093) |
| `end_G.FluxBindingBrowser_Attach` | [L2098](../../Binding/UI/Browser/Core.lua#L2098) |
| `end_G.FluxBindingBrowser_Detach` | [L2102](../../Binding/UI/Browser/Core.lua#L2102) |
| `end_G.FluxBindingBrowser_OnHostResized` | [L2106](../../Binding/UI/Browser/Core.lua#L2106) |
| `Browser.IsShown` | [L2110](../../Binding/UI/Browser/Core.lua#L2110) |
| `Browser.AddTab` | [L2115](../../Binding/UI/Browser/Core.lua#L2115) |

### Binding/UI/Editor/Chrome.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Editor.BuildToolbar` | [L73](../../Binding/UI/Editor/Chrome.lua#L73) |
| `Editor.BuildSharedKeyRow` | [L319](../../Binding/UI/Editor/Chrome.lua#L319) |
| `Editor.BuildFormStrip` | [L544](../../Binding/UI/Editor/Chrome.lua#L544) |

### Binding/UI/Editor/Core.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Editor.IsEmbedded` | [L47](../../Binding/UI/Editor/Core.lua#L47) |
| `Editor.IsStancePlace` | [L82](../../Binding/UI/Editor/Core.lua#L82) |
| `Editor.IsUtilityPlace` | [L90](../../Binding/UI/Editor/Core.lua#L90) |
| `Editor.IsConsumableExtraPlace` | [L100](../../Binding/UI/Editor/Core.lua#L100) |
| `Editor.IsExtraButtonPlace` | [L121](../../Binding/UI/Editor/Core.lua#L121) |
| `Editor.SupportsBindingTabs` | [L141](../../Binding/UI/Editor/Core.lua#L141) |
| `Editor.SupportsBindingInstances` | [L158](../../Binding/UI/Editor/Core.lua#L158) |
| `Editor.SupportsKeyEditor` | [L166](../../Binding/UI/Editor/Core.lua#L166) |
| `Editor.GetBinding` | [L180](../../Binding/UI/Editor/Core.lua#L180) |
| `Editor.GetSub` | [L187](../../Binding/UI/Editor/Core.lua#L187) |
| `Editor.EnsureEditableSub` | [L200](../../Binding/UI/Editor/Core.lua#L200) |
| `Editor.Redraw` | [L223](../../Binding/UI/Editor/Core.lua#L223) |
| `Editor.Commit` | [L237](../../Binding/UI/Editor/Core.lua#L237) |
| `Editor.SyncAfterPrune` | [L268](../../Binding/UI/Editor/Core.lua#L268) |
| `Editor.PruneOrphans` | [L324](../../Binding/UI/Editor/Core.lua#L324) |
| `Editor.SetSubject` | [L388](../../Binding/UI/Editor/Core.lua#L388) |
| `Editor.EnsureBindingRow` | [L479](../../Binding/UI/Editor/Core.lua#L479) |
| `Editor.AddInstance` | [L515](../../Binding/UI/Editor/Core.lua#L515) |
| `Editor.GetInheritedChord` | [L531](../../Binding/UI/Editor/Core.lua#L531) |
| `Editor.IsExtraSystemKeyLocked` | [L547](../../Binding/UI/Editor/Core.lua#L547) |
| `Editor.SubjectHasPhysicalPlace` | [L576](../../Binding/UI/Editor/Core.lua#L576) |
| `Editor.RefreshInheritedChord` | [L621](../../Binding/UI/Editor/Core.lua#L621) |
| `Editor.SetInheritWatchEnabled` | [L714](../../Binding/UI/Editor/Core.lua#L714) |
| `Editor.RemoveInstance` | [L729](../../Binding/UI/Editor/Core.lua#L729) |
| `Editor.AcceptCursorSubject` | [L767](../../Binding/UI/Editor/Core.lua#L767) |
| `Editor.GetContentRoot` | [L798](../../Binding/UI/Editor/Core.lua#L798) |
| `Editor.AttachHost` | [L827](../../Binding/UI/Editor/Core.lua#L827) |
| `Editor.DetachHost` | [L871](../../Binding/UI/Editor/Core.lua#L871) |
| `Editor.Rebuild` | [L896](../../Binding/UI/Editor/Core.lua#L896) |
| `_G.FluxSpellBindingEditor_Open` | [L1022](../../Binding/UI/Editor/Core.lua#L1022) |
| `_G.FluxSpellBindingEditor_ReloadLiveSession` | [L1068](../../Binding/UI/Editor/Core.lua#L1068) |
| `Editor.OpenSharedPeer` | [L1084](../../Binding/UI/Editor/Core.lua#L1084) |
| `Editor.OpenInHost` | [L1119](../../Binding/UI/Editor/Core.lua#L1119) |

### Binding/UI/Editor/Panels.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `falsescroll.FixScroll` | [L78](../../Binding/UI/Editor/Panels.lua#L78) |
| `nilendscroll.MoveScroll` | [L123](../../Binding/UI/Editor/Panels.lua#L123) |
| `Editor.BuildTabs` | [L147](../../Binding/UI/Editor/Panels.lua#L147) |
| `Editor.BuildCastPanel` | [L261](../../Binding/UI/Editor/Panels.lua#L261) |
| `Editor.BuildMultiCastPanel` | [L820](../../Binding/UI/Editor/Panels.lua#L820) |
| `Editor.BuildTargetsPanel` | [L955](../../Binding/UI/Editor/Panels.lua#L955) |
| `Editor.BuildConditionsPanel` | [L1114](../../Binding/UI/Editor/Panels.lua#L1114) |
| `Editor.BuildFormsPanel` | [L1323](../../Binding/UI/Editor/Panels.lua#L1323) |
| `Editor.BuildStatusPanel` | [L1506](../../Binding/UI/Editor/Panels.lua#L1506) |
| `Editor.BuildBadgesPanel` | [L1808](../../Binding/UI/Editor/Panels.lua#L1808) |

### Binding/UI/Editor/Theme.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Theme.ApplyAceFrame` | [L6](../../Binding/UI/Editor/Theme.lua#L6) |
| `Theme.ApplyCompactLabelFont` | [L59](../../Binding/UI/Editor/Theme.lua#L59) |

### Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `methods:OnAcquire` | [L29](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L29) |
| `methods:OnRelease` | [L38](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L38) |
| `methods:SetDisabled` | [L44](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L44) |
| `methods:SetLabel` | [L60](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L60) |
| `methods:SetText` | [L80](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L80) |
| `methods:SetList` | [L84](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L84) |
| `methods:SetValue` | [L101](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L101) |
| `methods:GetValue` | [L107](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L107) |
| `widget.disabledandtrueorfalseinfo.func` | [L171](../../Binding/UI/Editor/Widgets/AceGUIWidget-FluxBlizzardDropdown.lua#L171) |

### Binding/UI/Editor/Widgets/FluxBindingFrame.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:OnAcquire` | [L19](../../Binding/UI/Editor/Widgets/FluxBindingFrame.lua#L19) |
| `Methods:MoveToFront` | [L26](../../Binding/UI/Editor/Widgets/FluxBindingFrame.lua#L26) |
| `Methods:SetMinWidth` | [L30](../../Binding/UI/Editor/Widgets/FluxBindingFrame.lua#L30) |
| `Methods:SetMinHeight` | [L35](../../Binding/UI/Editor/Widgets/FluxBindingFrame.lua#L35) |
| `Methods:OnWidthSet` | [L40](../../Binding/UI/Editor/Widgets/FluxBindingFrame.lua#L40) |
| `Methods:OnHeightSet` | [L46](../../Binding/UI/Editor/Widgets/FluxBindingFrame.lua#L46) |

### Binding/UI/Editor/Widgets/FluxBindingTabGroup.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:SetTabs` | [L9](../../Binding/UI/Editor/Widgets/FluxBindingTabGroup.lua#L9) |

### Binding/UI/Editor/Widgets/FluxKeyCapture.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:OnAcquire` | [L106](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L106) |
| `Methods:SetKey` | [L114](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L114) |
| `Methods:GetKey` | [L119](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L119) |
| `Methods:SetMarker` | [L123](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L123) |
| `Methods:SetInherited` | [L129](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L129) |
| `Methods:IsInherited` | [L134](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L134) |
| `Methods:SetLocked` | [L139](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L139) |
| `Methods:IsLocked` | [L147](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L147) |
| `Methods:UpdateText` | [L151](../../Binding/UI/Editor/Widgets/FluxKeyCapture.lua#L151) |

### Binding/UI/Editor/Widgets/FluxSectionHeading.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:OnAcquire` | [L21](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L21) |
| `Methods:SetText` | [L29](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L29) |
| `Methods:SetLabel` | [L34](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L34) |
| `Methods:SetDisabled` | [L38](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L38) |
| `Methods:SetValue` | [L51](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L51) |
| `Methods:SetLabelColor` | [L57](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L57) |
| `Methods:GetValue` | [L61](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L61) |
| `Methods:ToggleChecked` | [L65](../../Binding/UI/Editor/Widgets/FluxSectionHeading.lua#L65) |

### Binding/UI/Editor/Widgets/FluxTargetRow.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:OnAcquire` | [L37](../../Binding/UI/Editor/Widgets/FluxTargetRow.lua#L37) |
| `Methods:SetMoveUpButton` | [L44](../../Binding/UI/Editor/Widgets/FluxTargetRow.lua#L44) |
| `Methods:SetMoveDownButton` | [L48](../../Binding/UI/Editor/Widgets/FluxTargetRow.lua#L48) |
| `Methods:LayoutFinished` | [L52](../../Binding/UI/Editor/Widgets/FluxTargetRow.lua#L52) |
| `Methods:OnWidthSet` | [L56](../../Binding/UI/Editor/Widgets/FluxTargetRow.lua#L56) |
| `Methods:OnHeightSet` | [L61](../../Binding/UI/Editor/Widgets/FluxTargetRow.lua#L61) |

### Binding/UI/KeyVisualizer/AceGUIContainer-FluxKeyVisualizerTreeGroup.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:GetContentWidth` | [L13](../../Binding/UI/KeyVisualizer/AceGUIContainer-FluxKeyVisualizerTreeGroup.lua#L13) |
| `Methods:GetContentHeight` | [L18](../../Binding/UI/KeyVisualizer/AceGUIContainer-FluxKeyVisualizerTreeGroup.lua#L18) |
| `Methods:LayoutFinished` | [L23](../../Binding/UI/KeyVisualizer/AceGUIContainer-FluxKeyVisualizerTreeGroup.lua#L23) |

### Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Methods:OnAcquire` | [L159](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L159) |
| `Methods:SetKey` | [L169](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L169) |
| `Methods:FitActionIcon` | [L190](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L190) |
| `Methods:SetActionCount` | [L205](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L205) |
| `Methods:SetIcon` | [L214](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L214) |
| `Methods:SetDesaturated` | [L221](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L221) |
| `Methods:SetBadges` | [L229](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L229) |
| `Methods:SetVisible` | [L271](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L271) |
| `Methods:SetHighlight` | [L280](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L280) |
| `Methods:GetKey` | [L289](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L289) |
| `Methods:IsVisible` | [L293](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L293) |
| `Methods:IsHighlighted` | [L297](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L297) |
| `Methods:OnWidthSet` | [L301](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L301) |
| `Methods:OnHeightSet` | [L310](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L310) |
| `widget:SetBadges` | [L389](../../Binding/UI/KeyVisualizer/AceGUIWidget-FluxKeyVisualizerButton.lua#L389) |

### Binding/UI/KeyVisualizer/Core.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `KeyVisualizer:SetKeyboardLayout` | [L1877](../../Binding/UI/KeyVisualizer/Core.lua#L1877) |
| `KeyVisualizer:Open` | [L1981](../../Binding/UI/KeyVisualizer/Core.lua#L1981) |
| `KeyVisualizer:Close` | [L2181](../../Binding/UI/KeyVisualizer/Core.lua#L2181) |
| `KeyVisualizer:Redraw` | [L2189](../../Binding/UI/KeyVisualizer/Core.lua#L2189) |
| `KeyVisualizer:IsOpen` | [L2196](../../Binding/UI/KeyVisualizer/Core.lua#L2196) |

### Binding/UI/KeyVisualizer/KeyLayouts.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `KeyButtonMixin:GetId` | [L42](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L42) |
| `KeyButtonMixin:GetAbbreviation` | [L47](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L47) |
| `KeyLayouts:GetKeyboardLayouts` | [L519](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L519) |
| `KeyLayouts:GetKeyboardSizes` | [L536](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L536) |
| `KeyLayouts:GetKeyboardLayout` | [L626](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L626) |
| `KeyLayouts:GetMouseLayout` | [L652](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L652) |
| `KeyLayouts:GetMouseLayoutKeys` | [L733](../../Binding/UI/KeyVisualizer/KeyLayouts.lua#L733) |

### Binding/UI/Media/Media.lua

Owner: [13-binding-system.md](../13-binding-system.md).

| Declaration | Source |
|---|---|
| `Media.UseMonoFont` | [L15](../../Binding/UI/Media/Media.lua#L15) |

### Blizzard/Hide.lua

Owner: [07-runtime-architecture.md](../07-runtime-architecture.md).

| Declaration | Source |
|---|---|
| `Blizz.SetMouseSuppressed` | [L228](../../Blizzard/Hide.lua#L228) |
| `Blizz.IsMouseSuppressed` | [L271](../../Blizzard/Hide.lua#L271) |
| `Blizz.Hide` | [L279](../../Blizzard/Hide.lua#L279) |
| `Blizz.Unhide` | [L312](../../Blizzard/Hide.lua#L312) |
| `Blizz.IsHidden` | [L321](../../Blizzard/Hide.lua#L321) |

### BlizzardSettings/Nameplates.lua

Owner: [05-defaults-and-bindings.md](../05-defaults-and-bindings.md).

| Declaration | Source |
|---|---|
| `Nameplates.ApplyScalars` | [L117](../../BlizzardSettings/Nameplates.lua#L117) |
| `Nameplates.ApplyClassColor` | [L121](../../BlizzardSettings/Nameplates.lua#L121) |
| `Nameplates.ApplyNpcNames` | [L125](../../BlizzardSettings/Nameplates.lua#L125) |
| `Nameplates.ApplyBitfields` | [L129](../../BlizzardSettings/Nameplates.lua#L129) |
| `Nameplates.Differs` | [L143](../../BlizzardSettings/Nameplates.lua#L143) |
| `Nameplates.ApplyNow` | [L167](../../BlizzardSettings/Nameplates.lua#L167) |
| `Nameplates.ApplyHealthText` | [L192](../../BlizzardSettings/Nameplates.lua#L192) |
| `Nameplates.Apply` | [L210](../../BlizzardSettings/Nameplates.lua#L210) |

### BlizzardSettings/Raid.lua

Owner: [05-defaults-and-bindings.md](../05-defaults-and-bindings.md).

| Declaration | Source |
|---|---|
| `Raid.ApplyTutorials` | [L50](../../BlizzardSettings/Raid.lua#L50) |
| `Raid.ApplyProfile` | [L57](../../BlizzardSettings/Raid.lua#L57) |
| `Raid.ApplyNow` | [L98](../../BlizzardSettings/Raid.lua#L98) |
| `Raid.Apply` | [L133](../../BlizzardSettings/Raid.lua#L133) |
| `Raid.OnProfilesLoaded` | [L140](../../BlizzardSettings/Raid.lua#L140) |

### BlizzardSettings/Write.lua

Owner: [05-defaults-and-bindings.md](../05-defaults-and-bindings.md).

| Declaration | Source |
|---|---|
| `Write.IsSecretClient` | [L18](../../BlizzardSettings/Write.lua#L18) |
| `Write.MayUseSettingsAPI` | [L26](../../BlizzardSettings/Write.lua#L26) |
| `Write.Get` | [L38](../../BlizzardSettings/Write.lua#L38) |
| `Write.Exists` | [L48](../../BlizzardSettings/Write.lua#L48) |
| `Write.Matches` | [L53](../../BlizzardSettings/Write.lua#L53) |
| `Write.CanWriteNow` | [L74](../../BlizzardSettings/Write.lua#L74) |
| `Write.CVar` | [L80](../../BlizzardSettings/Write.lua#L80) |
| `Write.Bit` | [L99](../../BlizzardSettings/Write.lua#L99) |
| `Write.SetSetting` | [L123](../../BlizzardSettings/Write.lua#L123) |
| `Write.SetShownValue` | [L133](../../BlizzardSettings/Write.lua#L133) |
| `Write.SetStickyTargetingOff` | [L143](../../BlizzardSettings/Write.lua#L143) |
| `Write.RefreshShown` | [L158](../../BlizzardSettings/Write.lua#L158) |
| `Write.Notify` | [L174](../../BlizzardSettings/Write.lua#L174) |
| `Write.Run` | [L250](../../BlizzardSettings/Write.lua#L250) |
| `Write.IsQueued` | [L267](../../BlizzardSettings/Write.lua#L267) |
| `Write.Flush` | [L271](../../BlizzardSettings/Write.lua#L271) |

### CharacterInfo/GearScore.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `_G.FluxCSC_GetPlayerGearScore` | [L245](../../CharacterInfo/GearScore.lua#L245) |
| `_G.FluxCSC_GetGearScoreQualityRGB` | [L254](../../CharacterInfo/GearScore.lua#L254) |

### CharacterInfo/Init.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `CI.TryInstall` | [L19](../../CharacterInfo/Init.lua#L19) |

### CharacterInfo/ItemLevel.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `_G.FluxCSC_GetPlayerItemLevel` | [L36](../../CharacterInfo/ItemLevel.lua#L36) |
| `_G.FluxCSC_ApplyPaperDollItemLevelSetting` | [L274](../../CharacterInfo/ItemLevel.lua#L274) |
| `module.InstallItemLevel` | [L296](../../CharacterInfo/ItemLevel.lua#L296) |

### CharacterInfo/PaperDollQuality.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `module.InstallQuality` | [L159](../../CharacterInfo/PaperDollQuality.lua#L159) |

### CharacterInfo/PaperDollSecondaryName.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `module.InstallSecondaryName` | [L385](../../CharacterInfo/PaperDollSecondaryName.lua#L385) |

### CharacterInfo/PaperDollVisibility.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `module.InstallVisibility` | [L215](../../CharacterInfo/PaperDollVisibility.lua#L215) |

### CharacterInfo/RetailPane.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `_G.FluxAnniversarySpellPowerTooltip` | [L451](../../CharacterInfo/RetailPane.lua#L451) |
| `statFrame._fluxAnniversarySpellEnterthenreturnendlocalwrappedwrapped` | [L486](../../CharacterInfo/RetailPane.lua#L486) |
| `statFrame._fluxAnniversarySpellEnterthenreturnendlocalwrappedwrapped` | [L694](../../CharacterInfo/RetailPane.lua#L694) |
| `BindForeverStatRows` | [L719](../../CharacterInfo/RetailPane.lua#L719) |
| `module.InstallRetailPane` | [L784](../../CharacterInfo/RetailPane.lua#L784) |

### CharacterInfo/Shared.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `module.IsCharacterUiAddon` | [L26](../../CharacterInfo/Shared.lua#L26) |
| `module.HasCharacterFrame` | [L32](../../CharacterInfo/Shared.lua#L32) |
| `module.HasClassicAttributes` | [L36](../../CharacterInfo/Shared.lua#L36) |
| `module.GetModeKey` | [L51](../../CharacterInfo/Shared.lua#L51) |
| `module.GetGlobalDB` | [L61](../../CharacterInfo/Shared.lua#L61) |
| `module.GetCharacterDB` | [L69](../../CharacterInfo/Shared.lua#L69) |
| `module.QueuePlayerStatRefresh` | [L100](../../CharacterInfo/Shared.lua#L100) |

### CharacterInfo/StatsCritCalculator.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `CSC_ScanAuraCritBonuses` | [L529](../../CharacterInfo/StatsCritCalculator.lua#L529) |
| `CSC_BuildSpellCritData` | [L694](../../CharacterInfo/StatsCritCalculator.lua#L694) |
| `CSC_UpdateSpellCritStatFrameFromCalculator` | [L754](../../CharacterInfo/StatsCritCalculator.lua#L754) |
| `CSC_GetDisplayMeleeCritPercent` | [L784](../../CharacterInfo/StatsCritCalculator.lua#L784) |
| `CSC_GetDisplayRangedCritPercent` | [L795](../../CharacterInfo/StatsCritCalculator.lua#L795) |
| `CSC_GetDisplayRangedCritPercent_G.CSC_InfoFrame_BuildSpellCritData` | [L814](../../CharacterInfo/StatsCritCalculator.lua#L814) |

### CharacterInfo/StatsCustomExtensions.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `GetRingRuneSpellHitBonuses` | [L66](../../CharacterInfo/StatsCustomExtensions.lua#L66) |

### CharacterInfo/StatsEra.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `UIConfig:InitializeStatsFrames` | [L216](../../CharacterInfo/StatsEra.lua#L216) |
| `UIConfig:SetCharacterStats` | [L241](../../CharacterInfo/StatsEra.lua#L241) |
| `UIConfig:CreateMenu` | [L285](../../CharacterInfo/StatsEra.lua#L285) |
| `UIConfig:UpdateStats` | [L305](../../CharacterInfo/StatsEra.lua#L305) |
| `UIConfig:InitializeLeftStatsDropdown` | [L322](../../CharacterInfo/StatsEra.lua#L322) |
| `UIConfig:InitializeRightStatsDropdown` | [L332](../../CharacterInfo/StatsEra.lua#L332) |
| `UIConfig:SetupDropdown` | [L342](../../CharacterInfo/StatsEra.lua#L342) |
| `UIConfig:SetStatsPanelVisibile` | [L361](../../CharacterInfo/StatsEra.lua#L361) |
| `module.InstallClassicStatsPanel` | [L453](../../CharacterInfo/StatsEra.lua#L453) |
| `dbLoader:OnEvent` | [L466](../../CharacterInfo/StatsEra.lua#L466) |
| `CSC_QueuedUpdate` | [L550](../../CharacterInfo/StatsEra.lua#L550) |
| `CSC_HideStatsPanel` | [L555](../../CharacterInfo/StatsEra.lua#L555) |
| `CSC_ShowStatsPanel` | [L563](../../CharacterInfo/StatsEra.lua#L563) |
| `CSC_GetPlayerWeaponSkill` | [L736](../../CharacterInfo/StatsEra.lua#L736) |
| `CSC_GetPlayerMissChances` | [L768](../../CharacterInfo/StatsEra.lua#L768) |
| `CSC_HasEnchant` | [L800](../../CharacterInfo/StatsEra.lua#L800) |
| `CSC_GetAttackPowerFromArgentDawnItems` | [L814](../../CharacterInfo/StatsEra.lua#L814) |
| `CSC_GetSpellkPowerFromArgentDawnItems` | [L856](../../CharacterInfo/StatsEra.lua#L856) |
| `CSC_CacheAPFromADItems` | [L898](../../CharacterInfo/StatsEra.lua#L898) |
| `CSC_GetDefense` | [L902](../../CharacterInfo/StatsEra.lua#L902) |
| `CSC_PaperDollFrame_SetPrimaryStats` | [L936](../../CharacterInfo/StatsEra.lua#L936) |
| `CSC_PaperDollFrame_SetDamage` | [L1003](../../CharacterInfo/StatsEra.lua#L1003) |
| `CSC_PaperDollFrame_SetAttackBothHands` | [L1144](../../CharacterInfo/StatsEra.lua#L1144) |
| `CSC_PaperDollFrame_SetMeleeAttackPower` | [L1167](../../CharacterInfo/StatsEra.lua#L1167) |
| `CSC_PaperDollFrame_SetRangedAttackPower` | [L1183](../../CharacterInfo/StatsEra.lua#L1183) |
| `CSC_PaperDollFrame_SetCritChance` | [L1213](../../CharacterInfo/StatsEra.lua#L1213) |
| `CSC_PaperDollFrame_SetRangedCritChance` | [L1227](../../CharacterInfo/StatsEra.lua#L1227) |
| `CSC_PaperDollFrame_SetSpellCritChance` | [L1242](../../CharacterInfo/StatsEra.lua#L1242) |
| `CSC_PaperDollFrame_SetHitChance` | [L1256](../../CharacterInfo/StatsEra.lua#L1256) |
| `CSC_PaperDollFrame_SetRangedHitChance` | [L1294](../../CharacterInfo/StatsEra.lua#L1294) |
| `CSC_PaperDollFrame_SetSpellHitChance` | [L1324](../../CharacterInfo/StatsEra.lua#L1324) |
| `CSC_PaperDollFrame_SetAttackSpeed` | [L1355](../../CharacterInfo/StatsEra.lua#L1355) |
| `CSC_PaperDollFrame_SetRangedAttackSpeed` | [L1373](../../CharacterInfo/StatsEra.lua#L1373) |
| `CSC_PaperDollFrame_SetArmor` | [L1390](../../CharacterInfo/StatsEra.lua#L1390) |
| `CSC_PaperDollFrame_SetDefense` | [L1416](../../CharacterInfo/StatsEra.lua#L1416) |
| `CSC_PaperDollFrame_SetDodge` | [L1439](../../CharacterInfo/StatsEra.lua#L1439) |
| `CSC_PaperDollFrame_SetParry` | [L1447](../../CharacterInfo/StatsEra.lua#L1447) |
| `CSC_GetBlockValue` | [L1455](../../CharacterInfo/StatsEra.lua#L1455) |
| `CSC_PaperDollFrame_SetBlock` | [L1509](../../CharacterInfo/StatsEra.lua#L1509) |
| `CSC_PaperDollFrame_SetSpellPower` | [L1524](../../CharacterInfo/StatsEra.lua#L1524) |
| `CSC_PaperDollFrame_SetManaRegen` | [L1582](../../CharacterInfo/StatsEra.lua#L1582) |
| `CSC_PaperDollFrame_SetHealing` | [L1633](../../CharacterInfo/StatsEra.lua#L1633) |
| `CSC_GetTalentInfo` | [L1688](../../CharacterInfo/StatsEra.lua#L1688) |
| `CSC_TalentPoints` | [L1698](../../CharacterInfo/StatsEra.lua#L1698) |
| `CSC_GetMageCritStatsFromTalents` | [L1703](../../CharacterInfo/StatsEra.lua#L1703) |
| `CSC_GetMageSpellHitFromTalents` | [L1726](../../CharacterInfo/StatsEra.lua#L1726) |
| `CSC_GetWarlockSpellHitFromTalents` | [L1742](../../CharacterInfo/StatsEra.lua#L1742) |
| `CSC_GetWarlockCritStatsFromTalents` | [L1753](../../CharacterInfo/StatsEra.lua#L1753) |
| `CSC_GetPriestCritStatsFromTalents` | [L1761](../../CharacterInfo/StatsEra.lua#L1761) |
| `CSC_GetPriestBonusHealingModifierFromTalents` | [L1784](../../CharacterInfo/StatsEra.lua#L1784) |
| `CSC_GetPaladinCritStatsFromTalents` | [L1791](../../CharacterInfo/StatsEra.lua#L1791) |
| `CSC_GetPaladinImprovedBoWModifier` | [L1814](../../CharacterInfo/StatsEra.lua#L1814) |
| `CSC_IsBoWSpellId` | [L1822](../../CharacterInfo/StatsEra.lua#L1822) |
| `CSC_GetDefenseFromTalents` | [L1846](../../CharacterInfo/StatsEra.lua#L1846) |
| `CSC_GetShapeshiftForm` | [L1861](../../CharacterInfo/StatsEra.lua#L1861) |
| `CSC_GetShamanHitFromTalents` | [L1874](../../CharacterInfo/StatsEra.lua#L1874) |
| `CSC_GetShamanCallOfThunderCrit` | [L1881](../../CharacterInfo/StatsEra.lua#L1881) |
| `CSC_GetShamanTidalMasteryCrit` | [L1896](../../CharacterInfo/StatsEra.lua#L1896) |
| `CSC_GetMP5ModifierFromTalents` | [L1903](../../CharacterInfo/StatsEra.lua#L1903) |
| `CSC_GetMP5ModifierFromSetBonus` | [L1923](../../CharacterInfo/StatsEra.lua#L1923) |
| `CSC_GetShamanT2SpellCrit` | [L1953](../../CharacterInfo/StatsEra.lua#L1953) |
| `CSC_GetHolyCritFromBenediction` | [L1976](../../CharacterInfo/StatsEra.lua#L1976) |
| `CSC_GetBlockValueFromWarriorZGEnchants` | [L1987](../../CharacterInfo/StatsEra.lua#L1987) |
| `CSC_GetMp5FromPriestZGEnchants` | [L2001](../../CharacterInfo/StatsEra.lua#L2001) |
| `CSC_CharacterDamageFrame_OnEnter` | [L2018](../../CharacterInfo/StatsEra.lua#L2018) |
| `CSC_CharacterSpellDamageFrame_OnEnter` | [L2037](../../CharacterInfo/StatsEra.lua#L2037) |
| `CSC_CharacterSpellCritFrame_OnEnter` | [L2062](../../CharacterInfo/StatsEra.lua#L2062) |
| `CSC_CharacterManaRegenFrame_OnEnter` | [L2080](../../CharacterInfo/StatsEra.lua#L2080) |
| `CSC_CharacterBlock_OnEnter` | [L2089](../../CharacterInfo/StatsEra.lua#L2089) |
| `CSC_CharacterHitChanceFrame_OnEnter` | [L2112](../../CharacterInfo/StatsEra.lua#L2112) |
| `CSC_CharacterRangedHitChanceFrame_OnEnter` | [L2130](../../CharacterInfo/StatsEra.lua#L2130) |
| `CSC_CharacterSpellHitChanceFrame_OnEnter` | [L2148](../../CharacterInfo/StatsEra.lua#L2148) |
| `CSC_CharacterMeleeCritFrame_OnEnter` | [L2169](../../CharacterInfo/StatsEra.lua#L2169) |
| `CSC_CharacterDefenseFrame_OnEnter` | [L2212](../../CharacterInfo/StatsEra.lua#L2212) |

### CharacterInfo/StatsProgression.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `UIConfig:LayoutPaperStatRows` | [L390](../../CharacterInfo/StatsProgression.lua#L390) |
| `UIConfig:InitializeStatsFrames` | [L421](../../CharacterInfo/StatsProgression.lua#L421) |
| `UIConfig:SetCharacterStats` | [L452](../../CharacterInfo/StatsProgression.lua#L452) |
| `UIConfig:InitializeSideStatsCategory` | [L505](../../CharacterInfo/StatsProgression.lua#L505) |
| `UIConfig:InitializeSideStatsCategories` | [L543](../../CharacterInfo/StatsProgression.lua#L543) |
| `UIConfig:SetCharacterSideStats` | [L564](../../CharacterInfo/StatsProgression.lua#L564) |
| `UIConfig:InitializeSideStatsFrame` | [L607](../../CharacterInfo/StatsProgression.lua#L607) |
| `UIConfig:CreateMenu` | [L639](../../CharacterInfo/StatsProgression.lua#L639) |
| `UIConfig:UpdateStats` | [L677](../../CharacterInfo/StatsProgression.lua#L677) |
| `UIConfig:UpdateSideStats` | [L686](../../CharacterInfo/StatsProgression.lua#L686) |
| `UIConfig:InitializeLeftStatsDropdown` | [L704](../../CharacterInfo/StatsProgression.lua#L704) |
| `UIConfig:InitializeRightStatsDropdown` | [L714](../../CharacterInfo/StatsProgression.lua#L714) |
| `UIConfig:SetupDropdown` | [L724](../../CharacterInfo/StatsProgression.lua#L724) |
| `UIConfig:ToggleSideStatsFrame` | [L743](../../CharacterInfo/StatsProgression.lua#L743) |
| `UIConfig:SetStatsPanelVisibile` | [L747](../../CharacterInfo/StatsProgression.lua#L747) |
| `module.InstallClassicStatsPanel` | [L893](../../CharacterInfo/StatsProgression.lua#L893) |
| `dbLoader:OnEvent` | [L900](../../CharacterInfo/StatsProgression.lua#L900) |
| `CSC_QueuedUpdate` | [L976](../../CharacterInfo/StatsProgression.lua#L976) |
| `CSC_HideStatsPanel` | [L981](../../CharacterInfo/StatsProgression.lua#L981) |
| `CSC_ShowStatsPanel` | [L989](../../CharacterInfo/StatsProgression.lua#L989) |
| `CSC_GetCombatRatingPerUnitBonus` | [L1002](../../CharacterInfo/StatsProgression.lua#L1002) |
| `CSC_TalentPoints` | [L1023](../../CharacterInfo/StatsProgression.lua#L1023) |
| `CSC_GetTalentRankByName` | [L1031](../../CharacterInfo/StatsProgression.lua#L1031) |
| `CSC_GetSpellHitModifier` | [L1049](../../CharacterInfo/StatsProgression.lua#L1049) |
| `CSC_GetHitPercentFromGearByType` | [L1086](../../CharacterInfo/StatsProgression.lua#L1086) |
| `CSC_GetSpellHitPercentFromGear` | [L1115](../../CharacterInfo/StatsProgression.lua#L1115) |
| `CSC_GetTotalSpellHastePercent` | [L1120](../../CharacterInfo/StatsProgression.lua#L1120) |
| `CSC_GetDisplayHastePercent` | [L1132](../../CharacterInfo/StatsProgression.lua#L1132) |
| `CSC_FormatSpellHasteTooltipLine` | [L1141](../../CharacterInfo/StatsProgression.lua#L1141) |
| `CSC_GetPhysicalHitPercentFromGear` | [L1148](../../CharacterInfo/StatsProgression.lua#L1148) |
| `CSC_GetTotalMeleeHitPercent` | [L1154](../../CharacterInfo/StatsProgression.lua#L1154) |
| `CSC_GetTotalSpellHitPercent` | [L1161](../../CharacterInfo/StatsProgression.lua#L1161) |
| `CSC_GetPriestShadowFocusSpellHit` | [L1192](../../CharacterInfo/StatsProgression.lua#L1192) |
| `CSC_GetSpellHitSharedBase` | [L1215](../../CharacterInfo/StatsProgression.lua#L1215) |
| `CSC_GetAppropriateDamage` | [L1233](../../CharacterInfo/StatsProgression.lua#L1233) |
| `CSC_GetAppropriateAttackSpeed` | [L1242](../../CharacterInfo/StatsProgression.lua#L1242) |
| `CSC_GetAppropriateAttackRaiting` | [L1251](../../CharacterInfo/StatsProgression.lua#L1251) |
| `CSC_PaperDollFrame_SetLabelAndText` | [L1279](../../CharacterInfo/StatsProgression.lua#L1279) |
| `CSC_PaperDollFormatStat` | [L1301](../../CharacterInfo/StatsProgression.lua#L1301) |
| `CSC_HasEnchant` | [L1333](../../CharacterInfo/StatsProgression.lua#L1333) |
| `CSC_GetPlayerWeaponSkill` | [L1431](../../CharacterInfo/StatsProgression.lua#L1431) |
| `CSC_GetPlayerMissChances` | [L1463](../../CharacterInfo/StatsProgression.lua#L1463) |
| `CSC_GetPlayerCritCap` | [L1494](../../CharacterInfo/StatsProgression.lua#L1494) |
| `CSC_GetAttackPowerFromArgentDawnItems` | [L1519](../../CharacterInfo/StatsProgression.lua#L1519) |
| `CSC_GetSpellkPowerFromArgentDawnItems` | [L1561](../../CharacterInfo/StatsProgression.lua#L1561) |
| `CSC_CacheAPFromADItems` | [L1603](../../CharacterInfo/StatsProgression.lua#L1603) |
| `CSC_GetDefense` | [L1607](../../CharacterInfo/StatsProgression.lua#L1607) |
| `CSC_PaperDollFrame_SetPrimaryStats` | [L1641](../../CharacterInfo/StatsProgression.lua#L1641) |
| `CSC_PaperDollFrame_SetDamage` | [L1771](../../CharacterInfo/StatsProgression.lua#L1771) |
| `CSC_PaperDollFrame_SetAttackBothHands` | [L1909](../../CharacterInfo/StatsProgression.lua#L1909) |
| `CSC_PaperDollFrame_SetMeleeAttackPower` | [L1941](../../CharacterInfo/StatsProgression.lua#L1941) |
| `CSC_PaperDollFrame_SetRangedAttackPower` | [L1957](../../CharacterInfo/StatsProgression.lua#L1957) |
| `CSC_PaperDollFrame_SetCritChance` | [L1985](../../CharacterInfo/StatsProgression.lua#L1985) |
| `CSC_PaperDollFrame_SetRangedCritChance` | [L2000](../../CharacterInfo/StatsProgression.lua#L2000) |
| `CSC_UpdateSpellCritStatFrame` | [L2021](../../CharacterInfo/StatsProgression.lua#L2021) |
| `CSC_PaperDollFrame_SetSpellCritChance` | [L2080](../../CharacterInfo/StatsProgression.lua#L2080) |
| `CSC_PaperDollFrame_SetHitChance` | [L2104](../../CharacterInfo/StatsProgression.lua#L2104) |
| `CSC_GetTotalRangedHitPercent` | [L2137](../../CharacterInfo/StatsProgression.lua#L2137) |
| `CSC_PaperDollFrame_SetHitRating` | [L2142](../../CharacterInfo/StatsProgression.lua#L2142) |
| `CSC_PaperDollFrame_SetExpertise` | [L2188](../../CharacterInfo/StatsProgression.lua#L2188) |
| `CSC_PaperDollFrame_SetRangedHitChance` | [L2213](../../CharacterInfo/StatsProgression.lua#L2213) |
| `CSC_PaperDollFrame_SetSpellHitChance` | [L2231](../../CharacterInfo/StatsProgression.lua#L2231) |
| `CSC_PaperDollFrame_SetAttackSpeed` | [L2258](../../CharacterInfo/StatsProgression.lua#L2258) |
| `CSC_PaperDollFrame_SetRangedAttackSpeed` | [L2277](../../CharacterInfo/StatsProgression.lua#L2277) |
| `CSC_PaperDollFrame_GetArmorReduction` | [L2294](../../CharacterInfo/StatsProgression.lua#L2294) |
| `CSC_PaperDollFrame_SetArmor` | [L2313](../../CharacterInfo/StatsProgression.lua#L2313) |
| `CSC_PaperDollFrame_SetDefense` | [L2332](../../CharacterInfo/StatsProgression.lua#L2332) |
| `CSC_PaperDollFrame_SetDodge` | [L2358](../../CharacterInfo/StatsProgression.lua#L2358) |
| `CSC_PaperDollFrame_SetParry` | [L2365](../../CharacterInfo/StatsProgression.lua#L2365) |
| `CSC_GetBlockValue` | [L2372](../../CharacterInfo/StatsProgression.lua#L2372) |
| `CSC_PaperDollFrame_SetBlock` | [L2426](../../CharacterInfo/StatsProgression.lua#L2426) |
| `CSC_PaperDollFrame_SetSpellPower` | [L2440](../../CharacterInfo/StatsProgression.lua#L2440) |
| `CSC_PaperDollFrame_SetManaRegen` | [L2497](../../CharacterInfo/StatsProgression.lua#L2497) |
| `CSC_PaperDollFrame_SetSpellHaste` | [L2528](../../CharacterInfo/StatsProgression.lua#L2528) |
| `CSC_PaperDollFrame_SetPaperSpellPenetration` | [L2548](../../CharacterInfo/StatsProgression.lua#L2548) |
| `CSC_PaperDollFrame_SetPaperArmorPenetration` | [L2573](../../CharacterInfo/StatsProgression.lua#L2573) |
| `CSC_PaperDollFrame_SetResilience` | [L2614](../../CharacterInfo/StatsProgression.lua#L2614) |
| `CSC_SideFrame_SetMissChance` | [L2624](../../CharacterInfo/StatsProgression.lua#L2624) |
| `CSC_SideFrame_SetCritCap` | [L2654](../../CharacterInfo/StatsProgression.lua#L2654) |
| `CSC_SideFrame_SetMeleeHitChance` | [L2669](../../CharacterInfo/StatsProgression.lua#L2669) |
| `CSC_SideFrame_SetMeleeCritRating` | [L2680](../../CharacterInfo/StatsProgression.lua#L2680) |
| `CSC_SideFrame_SetMeleeHasteRating` | [L2686](../../CharacterInfo/StatsProgression.lua#L2686) |
| `CSC_SideFrame_SetArmorPenetration` | [L2693](../../CharacterInfo/StatsProgression.lua#L2693) |
| `CSC_SideFrame_SetRangedHitChance` | [L2704](../../CharacterInfo/StatsProgression.lua#L2704) |
| `CSC_SideFrame_SetRangedCritRating` | [L2720](../../CharacterInfo/StatsProgression.lua#L2720) |
| `CSC_SideFrame_SetRangedHasteRating` | [L2731](../../CharacterInfo/StatsProgression.lua#L2731) |
| `CSC_SideFrame_SetSpellHitChance` | [L2744](../../CharacterInfo/StatsProgression.lua#L2744) |
| `CSC_SideFrame_SetSpellCritRating` | [L2755](../../CharacterInfo/StatsProgression.lua#L2755) |
| `CSC_SideFrame_SetSpellHastePercent` | [L2761](../../CharacterInfo/StatsProgression.lua#L2761) |
| `CSC_SideFrame_SetSpellPenetration` | [L2773](../../CharacterInfo/StatsProgression.lua#L2773) |
| `CSC_SideFrame_SetDefenseRating` | [L2783](../../CharacterInfo/StatsProgression.lua#L2783) |
| `CSC_SideFrame_SetDodgeRating` | [L2792](../../CharacterInfo/StatsProgression.lua#L2792) |
| `CSC_SideFrame_SetParryRating` | [L2799](../../CharacterInfo/StatsProgression.lua#L2799) |
| `CSC_SideFrame_SetBlockRating` | [L2806](../../CharacterInfo/StatsProgression.lua#L2806) |
| `CSC_SideFrame_SetChanceToBeCrittedBy70` | [L2812](../../CharacterInfo/StatsProgression.lua#L2812) |
| `CSC_SideFrame_SetChanceToBeCrittedBy73` | [L2835](../../CharacterInfo/StatsProgression.lua#L2835) |
| `CSC_SideFrame_SetAvoidance` | [L2858](../../CharacterInfo/StatsProgression.lua#L2858) |
| `CSC_SideFrame_SetDefenseUncritableCap` | [L2880](../../CharacterInfo/StatsProgression.lua#L2880) |
| `CSC_SideFrame_SetResilienceUncritableCap` | [L2904](../../CharacterInfo/StatsProgression.lua#L2904) |
| `CSC_GetMageCritStatsFromTalents` | [L2937](../../CharacterInfo/StatsProgression.lua#L2937) |
| `CSC_GetMageSpellHitFromTalents` | [L2958](../../CharacterInfo/StatsProgression.lua#L2958) |
| `CSC_GetWarlockSpellHitFromTalents` | [L2967](../../CharacterInfo/StatsProgression.lua#L2967) |
| `CSC_GetWarlockCritStatsFromTalents` | [L2972](../../CharacterInfo/StatsProgression.lua#L2972) |
| `CSC_GetPriestCritStatsFromTalents` | [L2980](../../CharacterInfo/StatsProgression.lua#L2980) |
| `CSC_GetPriestBonusHealingModifierFromTalents` | [L2997](../../CharacterInfo/StatsProgression.lua#L2997) |
| `CSC_GetPaladinCritStatsFromTalents` | [L3005](../../CharacterInfo/StatsProgression.lua#L3005) |
| `CSC_GetPaladinImprovedBoWModifier` | [L3028](../../CharacterInfo/StatsProgression.lua#L3028) |
| `CSC_IsBoWSpellId` | [L3036](../../CharacterInfo/StatsProgression.lua#L3036) |
| `CSC_GetDefenseFromTalents` | [L3060](../../CharacterInfo/StatsProgression.lua#L3060) |
| `CSC_GetShapeshiftForm` | [L3075](../../CharacterInfo/StatsProgression.lua#L3075) |
| `CSC_GetShamanHitFromTalents` | [L3089](../../CharacterInfo/StatsProgression.lua#L3089) |
| `CSC_GetShamanHitFromElementalPrecision` | [L3094](../../CharacterInfo/StatsProgression.lua#L3094) |
| `CSC_GetShamanCallOfThunderCrit` | [L3100](../../CharacterInfo/StatsProgression.lua#L3100) |
| `CSC_GetShamanTidalMasteryCrit` | [L3106](../../CharacterInfo/StatsProgression.lua#L3106) |
| `CSC_GetMP5ModifierFromTalents` | [L3112](../../CharacterInfo/StatsProgression.lua#L3112) |
| `CSC_GetMP5FromSetBonus` | [L3133](../../CharacterInfo/StatsProgression.lua#L3133) |
| `CSC_GetMP5ModifierFromSetBonus` | [L3163](../../CharacterInfo/StatsProgression.lua#L3163) |
| `CSC_GetShamanT2SpellCrit` | [L3192](../../CharacterInfo/StatsProgression.lua#L3192) |
| `CSC_GetHolyCritFromBenediction` | [L3215](../../CharacterInfo/StatsProgression.lua#L3215) |
| `CSC_GetBlockValueFromWarriorZGEnchants` | [L3226](../../CharacterInfo/StatsProgression.lua#L3226) |
| `CSC_GetMp5FromPriestZGEnchants` | [L3240](../../CharacterInfo/StatsProgression.lua#L3240) |
| `CSC_CharacterDamageFrame_OnEnter` | [L3257](../../CharacterInfo/StatsProgression.lua#L3257) |
| `CSC_CharacterSpellDamageFrame_OnEnter` | [L3276](../../CharacterInfo/StatsProgression.lua#L3276) |
| `CSC_CharacterSpellCritFrame_OnEnter` | [L3292](../../CharacterInfo/StatsProgression.lua#L3292) |
| `CSC_CharacterManaRegenFrame_OnEnter` | [L3328](../../CharacterInfo/StatsProgression.lua#L3328) |
| `CSC_CharacterBlock_OnEnter` | [L3337](../../CharacterInfo/StatsProgression.lua#L3337) |
| `CSC_CharacterHitChanceFrame_OnEnter` | [L3361](../../CharacterInfo/StatsProgression.lua#L3361) |
| `CSC_CharacterRangedHitChanceFrame_OnEnter` | [L3379](../../CharacterInfo/StatsProgression.lua#L3379) |
| `CSC_CharacterSpellHitChanceFrame_OnEnter` | [L3397](../../CharacterInfo/StatsProgression.lua#L3397) |
| `CSC_CharacterHitRatingFrame_OnEnter` | [L3438](../../CharacterInfo/StatsProgression.lua#L3438) |
| `CSC_CharacterMeleeCritFrame_OnEnter` | [L3522](../../CharacterInfo/StatsProgression.lua#L3522) |
| `CSC_CharacterRangedCritFrame_OnEnter` | [L3566](../../CharacterInfo/StatsProgression.lua#L3566) |
| `CSC_CharacterDefenseFrame_OnEnter` | [L3599](../../CharacterInfo/StatsProgression.lua#L3599) |
| `CSC_CharacterMeleeHitChanceSideFrame_OnEnter` | [L3610](../../CharacterInfo/StatsProgression.lua#L3610) |

### CharacterInfo/TacoTip.lua

Owner: [27-character-info.md](../27-character-info.md).

| Declaration | Source |
|---|---|
| `module.InstallTacoTip` | [L58](../../CharacterInfo/TacoTip.lua#L58) |

### ConsoleportCompat/CombatQueue.lua

Owner: [29-integrations.md](../29-integrations.md).

| Declaration | Source |
|---|---|
| `Compat.RunOrDefer` | [L15](../../ConsoleportCompat/CombatQueue.lua#L15) |
| `Compat.HasDeferredWork` | [L30](../../ConsoleportCompat/CombatQueue.lua#L30) |
| `Compat.FlushDeferred` | [L34](../../ConsoleportCompat/CombatQueue.lua#L34) |

### ConsoleportCompat/Loader.lua

Owner: [29-integrations.md](../29-integrations.md).

| Declaration | Source |
|---|---|
| `Compat.ApplyAllSuppression` | [L24](../../ConsoleportCompat/Loader.lua#L24) |
| `Compat.ApplyIfReady` | [L33](../../ConsoleportCompat/Loader.lua#L33) |

### ConsoleportCompat/MicroMenuHooks.lua

Owner: [29-integrations.md](../29-integrations.md).

| Declaration | Source |
|---|---|
| `popoutFrame.SetPropspopoutFrame.SetProps` | [L136](../../ConsoleportCompat/MicroMenuHooks.lua#L136) |
| `truepopoutFrame.MoveMicroButtons` | [L152](../../ConsoleportCompat/MicroMenuHooks.lua#L152) |
| `Compat.ApplyMicroMenuSuppression` | [L238](../../ConsoleportCompat/MicroMenuHooks.lua#L238) |

### ConsoleportCompat/StatusBarHooks.lua

Owner: [29-integrations.md](../29-integrations.md).

| Declaration | Source |
|---|---|
| `Compat.ApplyStatusBarSuppression` | [L152](../../ConsoleportCompat/StatusBarHooks.lua#L152) |

### Core/API/Action.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Action.GetTexture` | [L48](../../Core/API/Action.lua#L48) |
| `Action.IsUsable` | [L55](../../Core/API/Action.lua#L55) |
| `Action.IsConsumable` | [L62](../../Core/API/Action.lua#L62) |
| `Action.IsStackable` | [L69](../../Core/API/Action.lua#L69) |
| `Action.IsItem` | [L76](../../Core/API/Action.lua#L76) |
| `Action.IsEquipped` | [L83](../../Core/API/Action.lua#L83) |
| `Action.UnpackCharges` | [L93](../../Core/API/Action.lua#L93) |
| `Action.UnpackCooldown` | [L110](../../Core/API/Action.lua#L110) |
| `Action.GetCharges` | [L122](../../Core/API/Action.lua#L122) |
| `Action.GetCount` | [L129](../../Core/API/Action.lua#L129) |
| `Action.GetCooldown` | [L136](../../Core/API/Action.lua#L136) |
| `Action.GetChargeDuration` | [L143](../../Core/API/Action.lua#L143) |
| `Action.GetInfo` | [L150](../../Core/API/Action.lua#L150) |
| `Action.OccupancyKey` | [L159](../../Core/API/Action.lua#L159) |
| `Action.GetText` | [L168](../../Core/API/Action.lua#L168) |
| `Action.HasAction` | [L175](../../Core/API/Action.lua#L175) |
| `Action.IsAttack` | [L189](../../Core/API/Action.lua#L189) |
| `Action.IsAutoRepeat` | [L193](../../Core/API/Action.lua#L193) |
| `Action.IsCurrent` | [L197](../../Core/API/Action.lua#L197) |
| `Action.IsAssistedCombat` | [L201](../../Core/API/Action.lua#L201) |
| `Action.GetAssistedNextSpell` | [L213](../../Core/API/Action.lua#L213) |
| `Action.IsAssistedHighlightActive` | [L236](../../Core/API/Action.lua#L236) |
| `Action.GetAssistedHighlightSpell` | [L253](../../Core/API/Action.lua#L253) |
| `Action.SpellForAssistedHighlight` | [L276](../../Core/API/Action.lua#L276) |
| `Action.GetDisplayCount` | [L309](../../Core/API/Action.lua#L309) |
| `Action.GetCooldownDuration` | [L319](../../Core/API/Action.lua#L319) |
| `Action.EnableRangeCheck` | [L326](../../Core/API/Action.lua#L326) |
| `Action.LeaveBlizzardCollector` | [L351](../../Core/API/Action.lua#L351) |
| `Action.WithRegistrationSuppressed` | [L357](../../Core/API/Action.lua#L357) |
| `Action.NilFromCollector` | [L364](../../Core/API/Action.lua#L364) |
| `Action.SweepFluxFromCollectors` | [L412](../../Core/API/Action.lua#L412) |
| `Action.DetachFromCollectors` | [L434](../../Core/API/Action.lua#L434) |

### Core/API/AddOn.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `AddOn.IsLoaded` | [L27](../../Core/API/AddOn.lua#L27) |
| `AddOn.GetMetadata` | [L35](../../Core/API/AddOn.lua#L35) |
| `AddOn.Load` | [L46](../../Core/API/AddOn.lua#L46) |
| `AddOn.Enable` | [L54](../../Core/API/AddOn.lua#L54) |
| `AddOn.GetInfo` | [L61](../../Core/API/AddOn.lua#L61) |
| `AddOn.Exists` | [L75](../../Core/API/AddOn.lua#L75) |
| `AddOn.IsLoadable` | [L98](../../Core/API/AddOn.lua#L98) |

### Core/API/Aura.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Aura.NormalizeDispelType` | [L52](../../Core/API/Aura.lua#L52) |
| `Aura.GetDispelTypeColor` | [L56](../../Core/API/Aura.lua#L56) |
| `Aura.LayoutDispelTypeIcon` | [L67](../../Core/API/Aura.lua#L67) |
| `Aura.CreateDispelTypeIcon` | [L75](../../Core/API/Aura.lua#L75) |
| `Aura.CreateDispelTypeBorder` | [L82](../../Core/API/Aura.lua#L82) |
| `Aura.GetNameplateAuraColor` | [L101](../../Core/API/Aura.lua#L101) |
| `Aura.CreateNameplateAuraBorder` | [L106](../../Core/API/Aura.lua#L106) |
| `Aura.CreateNameplateAuraArt` | [L113](../../Core/API/Aura.lua#L113) |
| `Aura.LayoutNameplateAuraArt` | [L129](../../Core/API/Aura.lua#L129) |
| `Aura.StyleNameplateAuraCooldown` | [L136](../../Core/API/Aura.lua#L136) |
| `Aura.SetDispelTypeIcon` | [L149](../../Core/API/Aura.lua#L149) |
| `Aura.BindDispelTypeIcon` | [L171](../../Core/API/Aura.lua#L171) |
| `Aura.GetSlots` | [L191](../../Core/API/Aura.lua#L191) |
| `Aura.GetDataBySlot` | [L220](../../Core/API/Aura.lua#L220) |
| `Aura.GetDataByIndex` | [L237](../../Core/API/Aura.lua#L237) |
| `Aura.GetDataByInstanceID` | [L280](../../Core/API/Aura.lua#L280) |
| `Aura.GetPlayerAuraBySpellID` | [L296](../../Core/API/Aura.lua#L296) |
| `Aura.GetCooldownAuraBySpellID` | [L311](../../Core/API/Aura.lua#L311) |
| `Aura.GetAuraDuration` | [L331](../../Core/API/Aura.lua#L331) |
| `Aura.UnitHealth` | [L352](../../Core/API/Aura.lua#L352) |
| `Aura.UnitHealthMax` | [L356](../../Core/API/Aura.lua#L356) |
| `Aura.UnitPower` | [L360](../../Core/API/Aura.lua#L360) |
| `Aura.UnitPowerMax` | [L364](../../Core/API/Aura.lua#L364) |

### Core/API/Container.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Container.GetNumSlots` | [L32](../../Core/API/Container.lua#L32) |
| `Container.GetItemInfo` | [L87](../../Core/API/Container.lua#L87) |
| `Container.GetItemID` | [L154](../../Core/API/Container.lua#L154) |
| `Container.GetItemLink` | [L169](../../Core/API/Container.lua#L169) |
| `Container.PickupItem` | [L194](../../Core/API/Container.lua#L194) |
| `Container.UseItem` | [L208](../../Core/API/Container.lua#L208) |
| `Container.SplitItem` | [L222](../../Core/API/Container.lua#L222) |
| `Container.GetNumFreeSlots` | [L240](../../Core/API/Container.lua#L240) |
| `Container.GetTotalFreeBagSlots` | [L260](../../Core/API/Container.lua#L260) |
| `Container.RequestFreeBagSlotsRefresh` | [L298](../../Core/API/Container.lua#L298) |
| `Container.WatchFreeBagSlots` | [L308](../../Core/API/Container.lua#L308) |

### Core/API/CVar.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `CVar.IsBlocked` | [L57](../../Core/API/CVar.lua#L57) |
| `CVar.IsThreatBitfieldCVar` | [L64](../../Core/API/CVar.lua#L64) |
| `CVar.SetBitfield` | [L68](../../Core/API/CVar.lua#L68) |
| `CVar.Get` | [L86](../../Core/API/CVar.lua#L86) |
| `CVar.GetDefault` | [L95](../../Core/API/CVar.lua#L95) |
| `CVar.GetBool` | [L104](../../Core/API/CVar.lua#L104) |
| `CVar.Set` | [L112](../../Core/API/CVar.lua#L112) |

### Core/API/Item.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Item.GetInfo` | [L10](../../Core/API/Item.lua#L10) |
| `Item.GetIcon` | [L20](../../Core/API/Item.lua#L20) |
| `Item.GetCount` | [L63](../../Core/API/Item.lua#L63) |
| `Item.IsUsable` | [L89](../../Core/API/Item.lua#L89) |
| `Item.IsEquipped` | [L133](../../Core/API/Item.lua#L133) |
| `Item.UsesConsumableCharges` | [L169](../../Core/API/Item.lua#L169) |
| `Item.IsConsumable` | [L200](../../Core/API/Item.lua#L200) |
| `Item.IsCurrent` | [L239](../../Core/API/Item.lua#L239) |
| `Item.CanCheckRange` | [L262](../../Core/API/Item.lua#L262) |
| `Item.IsInRange` | [L274](../../Core/API/Item.lua#L274) |
| `Item.GetSpell` | [L310](../../Core/API/Item.lua#L310) |
| `Item.GetQuality` | [L342](../../Core/API/Item.lua#L342) |
| `Item.DoesExist` | [L350](../../Core/API/Item.lua#L350) |
| `Item.GetCooldown` | [L361](../../Core/API/Item.lua#L361) |

### Core/API/Name.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `PlayerName.GetSurnameSeparator` | [L50](../../Core/API/Name.lua#L50) |
| `PlayerName.UsesRegionalUniqueNames` | [L59](../../Core/API/Name.lua#L59) |
| `PlayerName.GetUnitNameParts` | [L77](../../Core/API/Name.lua#L77) |
| `PlayerName.GetFirstName` | [L101](../../Core/API/Name.lua#L101) |
| `PlayerName.GetFullName` | [L116](../../Core/API/Name.lua#L116) |
| `PlayerName.ShouldDisplaySurname` | [L143](../../Core/API/Name.lua#L143) |
| `PlayerName.SetDisplaySurname` | [L169](../../Core/API/Name.lua#L169) |
| `PlayerName.GetDisplayName` | [L184](../../Core/API/Name.lua#L184) |
| `PlayerName.GetRealmDisplay` | [L208](../../Core/API/Name.lua#L208) |
| `PlayerName.GetRealmToken` | [L224](../../Core/API/Name.lua#L224) |
| `PlayerName.IsCharacterIdentityReady` | [L242](../../Core/API/Name.lua#L242) |
| `PlayerName.GetCharKey` | [L254](../../Core/API/Name.lua#L254) |
| `PlayerName.SplitCharKey` | [L289](../../Core/API/Name.lua#L289) |
| `PlayerName.NamesEqual` | [L304](../../Core/API/Name.lua#L304) |
| `PlayerName.IsUnitPlayer` | [L339](../../Core/API/Name.lua#L339) |
| `PlayerName.MigrateKeyedTable` | [L353](../../Core/API/Name.lua#L353) |
| `PlayerName.GetLegacyCharKeys` | [L392](../../Core/API/Name.lua#L392) |
| `PlayerName.MigrateCurrentCharacterKeys` | [L448](../../Core/API/Name.lua#L448) |
| `PlayerName.MigrateCurrentCharacterAccountData` | [L462](../../Core/API/Name.lua#L462) |

### Core/API/Pet.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Pet.GetActionInfo` | [L25](../../Core/API/Pet.lua#L25) |
| `Pet.GetActionCooldown` | [L36](../../Core/API/Pet.lua#L36) |
| `Pet.IsSlotUsable` | [L47](../../Core/API/Pet.lua#L47) |
| `Pet.IsAttackAction` | [L63](../../Core/API/Pet.lua#L63) |

### Core/API/Secrets.lua

Owner: [03-midnight-constraints.md](../03-midnight-constraints.md).

| Declaration | Source |
|---|---|
| `Secrets.CanAccessValue` | [L30](../../Core/API/Secrets.lua#L30) |
| `Secrets.IsSecretValue` | [L34](../../Core/API/Secrets.lua#L34) |
| `Secrets.CanAccessSecrets` | [L40](../../Core/API/Secrets.lua#L40) |
| `Secrets.AurasRestricted` | [L48](../../Core/API/Secrets.lua#L48) |
| `Secrets.IsSecretTable` | [L83](../../Core/API/Secrets.lua#L83) |
| `Secrets.CanAccessTable` | [L91](../../Core/API/Secrets.lua#L91) |
| `Secrets.SafeAccessibleString` | [L99](../../Core/API/Secrets.lua#L99) |
| `Secrets.SafeGetNumber` | [L113](../../Core/API/Secrets.lua#L113) |
| `Secrets.KeepLastNumber` | [L142](../../Core/API/Secrets.lua#L142) |
| `Secrets.CoerceNumberLoose` | [L167](../../Core/API/Secrets.lua#L167) |
| `Secrets.SafeCompare` | [L215](../../Core/API/Secrets.lua#L215) |
| `Secrets.SafeEqualForCache` | [L229](../../Core/API/Secrets.lua#L229) |
| `Secrets.SafeGUIDsEqual` | [L238](../../Core/API/Secrets.lua#L238) |
| `Secrets.SafeGUIDChangedForRefresh` | [L248](../../Core/API/Secrets.lua#L248) |
| `Secrets.AccessibleGUIDForUnit` | [L256](../../Core/API/Secrets.lua#L256) |
| `Secrets.SafeBooleanTest` | [L278](../../Core/API/Secrets.lua#L278) |
| `Secrets.NormalizeTriBool` | [L299](../../Core/API/Secrets.lua#L299) |
| `Secrets.SafeCountKey` | [L340](../../Core/API/Secrets.lua#L340) |
| `Secrets.SafeLooksEmpty` | [L367](../../Core/API/Secrets.lua#L367) |
| `Secrets.AuraUpdateInfoIsNoop` | [L397](../../Core/API/Secrets.lua#L397) |
| `Secrets.AuraUpdateInfoHasSecrets` | [L428](../../Core/API/Secrets.lua#L428) |

### Core/API/Shapeshift.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Shapeshift.GetNumForms` | [L25](../../Core/API/Shapeshift.lua#L25) |
| `Shapeshift.GetForm` | [L39](../../Core/API/Shapeshift.lua#L39) |
| `Shapeshift.GetFormInfo` | [L49](../../Core/API/Shapeshift.lua#L49) |
| `Shapeshift.GetFormCooldown` | [L60](../../Core/API/Shapeshift.lua#L60) |
| `Shapeshift.MatchesActiveForm` | [L73](../../Core/API/Shapeshift.lua#L73) |
| `Shapeshift.ActiveSpellId` | [L94](../../Core/API/Shapeshift.lua#L94) |

### Core/API/Spec.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Spec.GetSpecialization` | [L22](../../Core/API/Spec.lua#L22) |
| `Spec.GetRole` | [L38](../../Core/API/Spec.lua#L38) |
| `Spec.IsPlayerEffectivelyTank` | [L71](../../Core/API/Spec.lua#L71) |
| `Spec.InstallRoleCompat` | [L93](../../Core/API/Spec.lua#L93) |
| `thenreturnfalseend_G.GetSpecializationRole` | [L104](../../Core/API/Spec.lua#L104) |

### Core/API/Spell.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `C_Spell.GetSpellInfo_GetSpellInfoRaw` | [L16](../../Core/API/Spell.lua#L16) |
| `Spell.GetInfo` | [L79](../../Core/API/Spell.lua#L79) |
| `Spell.GetName` | [L103](../../Core/API/Spell.lua#L103) |
| `Spell.GetIcon` | [L108](../../Core/API/Spell.lua#L108) |
| `Spell.GetConditionalIcon` | [L167](../../Core/API/Spell.lua#L167) |
| `Spell.GetTexture` | [L209](../../Core/API/Spell.lua#L209) |
| `Spell.GetSubtext` | [L232](../../Core/API/Spell.lua#L232) |
| `Spell.GetCooldown` | [L242](../../Core/API/Spell.lua#L242) |
| `Spell.GetCooldownDuration` | [L271](../../Core/API/Spell.lua#L271) |
| `Spell.GetCount` | [L282](../../Core/API/Spell.lua#L282) |
| `Spell.GetCharges` | [L316](../../Core/API/Spell.lua#L316) |
| `Spell.GetChargeDuration` | [L357](../../Core/API/Spell.lua#L357) |
| `Spell.GetDisplayCount` | [L371](../../Core/API/Spell.lua#L371) |
| `Spell.IsUsable` | [L421](../../Core/API/Spell.lua#L421) |
| `Spell.IsInRange` | [L482](../../Core/API/Spell.lua#L482) |
| `Spell.GetBaseSpell` | [L517](../../Core/API/Spell.lua#L517) |
| `Spell.GetOverrideSpell` | [L527](../../Core/API/Spell.lua#L527) |
| `Spell.IdsMatch` | [L547](../../Core/API/Spell.lua#L547) |
| `Spell.ClearLiveFaceCache` | [L574](../../Core/API/Spell.lua#L574) |
| `Spell.GetLiveFace` | [L731](../../Core/API/Spell.lua#L731) |
| `Spell.IsCurrent` | [L825](../../Core/API/Spell.lua#L825) |
| `Spell.IsAutoRepeat` | [L832](../../Core/API/Spell.lua#L832) |
| `Spell.IsIdCast` | [L839](../../Core/API/Spell.lua#L839) |
| `Spell.FormatCastAttribute` | [L844](../../Core/API/Spell.lua#L844) |
| `Spell.BuildCastAttribute` | [L858](../../Core/API/Spell.lua#L858) |
| `Spell.GetFlyoutInfo` | [L923](../../Core/API/Spell.lua#L923) |
| `Spell.GetFlyoutSlotInfo` | [L941](../../Core/API/Spell.lua#L941) |
| `Spell.FlyoutSlotCastID` | [L966](../../Core/API/Spell.lua#L966) |
| `Spell.FlyoutHasSpell` | [L971](../../Core/API/Spell.lua#L971) |
| `Spell.FindFlyoutSlotCastID` | [L1002](../../Core/API/Spell.lua#L1002) |
| `Spell.ClearCache` | [L1058](../../Core/API/Spell.lua#L1058) |

### Core/API/Threat.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Threat.GetVisibilityMode` | [L36](../../Core/API/Threat.lua#L36) |
| `Threat.IsVisibilityAllowed` | [L45](../../Core/API/Threat.lua#L45) |
| `Threat.SetVisibilityMode` | [L53](../../Core/API/Threat.lua#L53) |
| `Threat.HasLeadSituation` | [L134](../../Core/API/Threat.lua#L134) |
| `Threat.HasPercentageOfLead` | [L138](../../Core/API/Threat.lua#L138) |
| `Threat.ShouldDownscaleValues` | [L143](../../Core/API/Threat.lua#L143) |
| `Threat.ShouldStateBeSecret` | [L156](../../Core/API/Threat.lua#L156) |
| `Threat.ShouldValuesBeSecret` | [L166](../../Core/API/Threat.lua#L166) |
| `Threat.UnitExists` | [L176](../../Core/API/Threat.lua#L176) |
| `Threat.UnitCanAttack` | [L187](../../Core/API/Threat.lua#L187) |
| `Threat.UnitIsPlayer` | [L198](../../Core/API/Threat.lua#L198) |
| `Threat.IsEnemyNpc` | [L209](../../Core/API/Threat.lua#L209) |
| `Threat.PlayerInCombat` | [L219](../../Core/API/Threat.lua#L219) |
| `Threat.IsWarningEnabled` | [L234](../../Core/API/Threat.lua#L234) |
| `Threat.ShowNumeric` | [L251](../../Core/API/Threat.lua#L251) |
| `Threat.SetShowNumeric` | [L273](../../Core/API/Threat.lua#L273) |
| `Threat.HasNumericCVar` | [L310](../../Core/API/Threat.lua#L310) |
| `Threat.HasNameplateDisplayCVar` | [L314](../../Core/API/Threat.lua#L314) |
| `Threat.HasWarningCVar` | [L318](../../Core/API/Threat.lua#L318) |
| `Threat.NameplateDisplayEnabled` | [L342](../../Core/API/Threat.lua#L342) |
| `Threat.SetNameplateDisplay` | [L358](../../Core/API/Threat.lua#L358) |
| `Threat.GetNameplateDisplayMask` | [L380](../../Core/API/Threat.lua#L380) |
| `Threat.SetNameplateDisplayMask` | [L395](../../Core/API/Threat.lua#L395) |
| `Threat.GetWarningMode` | [L410](../../Core/API/Threat.lua#L410) |
| `Threat.SetWarningMode` | [L419](../../Core/API/Threat.lua#L419) |
| `Threat.GetSituation` | [L433](../../Core/API/Threat.lua#L433) |
| `Threat.GetLeadSituation` | [L449](../../Core/API/Threat.lua#L449) |
| `Threat.GetPercentageOfLead` | [L460](../../Core/API/Threat.lua#L460) |
| `Threat.GetDetailed` | [L480](../../Core/API/Threat.lua#L480) |
| `Threat.GetNumericDisplay` | [L532](../../Core/API/Threat.lua#L532) |
| `Threat.ShouldShowNumericOnUnit` | [L559](../../Core/API/Threat.lua#L559) |
| `Threat.IsExcludedThreatUnit` | [L570](../../Core/API/Threat.lua#L570) |
| `Threat.DisplayNumber` | [L588](../../Core/API/Threat.lua#L588) |
| `Threat.ShouldShowThreat` | [L610](../../Core/API/Threat.lua#L610) |
| `Threat.GetForeverFrameDisplay` | [L628](../../Core/API/Threat.lua#L628) |
| `Threat.IsNameplateThreatTarget` | [L656](../../Core/API/Threat.lua#L656) |
| `Threat.GetForeverNameplateStatus` | [L674](../../Core/API/Threat.lua#L674) |
| `Threat.HasNonZeroDisplay` | [L684](../../Core/API/Threat.lua#L684) |
| `Threat.AccessibleNumber` | [L701](../../Core/API/Threat.lua#L701) |
| `Threat.SetBarValue` | [L712](../../Core/API/Threat.lua#L712) |
| `Threat.GetStatusColor` | [L739](../../Core/API/Threat.lua#L739) |
| `Threat.GetPercentColor` | [L776](../../Core/API/Threat.lua#L776) |
| `Threat.GetTintColor` | [L796](../../Core/API/Threat.lua#L796) |
| `Threat.SetPercentText` | [L821](../../Core/API/Threat.lua#L821) |
| `Threat.SetRankPercentText` | [L849](../../Core/API/Threat.lua#L849) |
| `Threat.GetPlayerRank` | [L1004](../../Core/API/Threat.lua#L1004) |
| `Threat.GetPlayerRankForNameplateBatch` | [L1009](../../Core/API/Threat.lua#L1009) |
| `Threat.GetMeterRow` | [L1046](../../Core/API/Threat.lua#L1046) |

### Core/BorderJunctions.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `J._FieldLists` | [L44](../../Core/BorderJunctions.lua#L44) |
| `J._ColorLists` | [L49](../../Core/BorderJunctions.lua#L49) |
| `Above` | [L109](../../Core/BorderJunctions.lua#L109) |
| `FieldPaint.Texture` | [L164](../../Core/BorderJunctions.lua#L164) |
| `FieldPaint.Layer` | [L176](../../Core/BorderJunctions.lua#L176) |
| `FieldPaint.Color` | [L188](../../Core/BorderJunctions.lua#L188) |
| `J._FieldGeometry.Box` | [L211](../../Core/BorderJunctions.lua#L211) |
| `J._FieldGeometry.Follow` | [L249](../../Core/BorderJunctions.lua#L249) |
| `J._FieldGeometry.Vertices` | [L280](../../Core/BorderJunctions.lua#L280) |
| `J._FieldGeometry.Color` | [L352](../../Core/BorderJunctions.lua#L352) |
| `J:Solve` | [L385](../../Core/BorderJunctions.lua#L385) |
| `J:ReleaseAll` | [L730](../../Core/BorderJunctions.lua#L730) |
| `J:ReleaseFor` | [L762](../../Core/BorderJunctions.lua#L762) |
| `J._PublicAncestorGetters` | [L1105](../../Core/BorderJunctions.lua#L1105) |
| `J._RefreshObserverLinks` | [L1621](../../Core/BorderJunctions.lua#L1621) |
| `J:PaintChanged` | [L1632](../../Core/BorderJunctions.lua#L1632) |
| `J:Adopt` | [L1729](../../Core/BorderJunctions.lua#L1729) |
| `J:Forget` | [L1856](../../Core/BorderJunctions.lua#L1856) |
| `J:SetOverlay` | [L1868](../../Core/BorderJunctions.lua#L1868) |
| `J:Recolor` | [L1889](../../Core/BorderJunctions.lua#L1889) |
| `J:Subtract` | [L2142](../../Core/BorderJunctions.lua#L2142) |
| `J._ReadPreparedSource` | [L2282](../../Core/BorderJunctions.lua#L2282) |
| `J:AlignNearbyPanels` | [L2394](../../Core/BorderJunctions.lua#L2394) |
| `J:GetArrowBorderLevel` | [L2531](../../Core/BorderJunctions.lua#L2531) |
| `J._ArrowCanvasChanged` | [L2555](../../Core/BorderJunctions.lua#L2555) |
| `J._RetireArrowCanvasLevels` | [L2558](../../Core/BorderJunctions.lua#L2558) |
| `J._PublishArrowLayers` | [L2569](../../Core/BorderJunctions.lua#L2569) |
| `J:Triangles` | [L2790](../../Core/BorderJunctions.lua#L2790) |
| `J:_ClearBranchCompileCache` | [L3021](../../Core/BorderJunctions.lua#L3021) |
| `J:_PublishBranchCompileCache` | [L3024](../../Core/BorderJunctions.lua#L3024) |
| `J:BranchTriangles` | [L3160](../../Core/BorderJunctions.lua#L3160) |
| `prepared.inputsendreturnresultendBranches` | [L3462](../../Core/BorderJunctions.lua#L3462) |
| `J:_PrepareUnitBranchFallbacks` | [L3851](../../Core/BorderJunctions.lua#L3851) |
| `J:_UnitFallbackProfileMatches` | [L3957](../../Core/BorderJunctions.lua#L3957) |
| `J:_TrimUnitBranchFallbackRects` | [L3986](../../Core/BorderJunctions.lua#L3986) |
| `J:_BeginFallbackCompileGeneration` | [L4024](../../Core/BorderJunctions.lua#L4024) |
| `J:_ClearFallbackCompileCache` | [L4028](../../Core/BorderJunctions.lua#L4028) |
| `J:_PublishFallbackCompileCache` | [L4031](../../Core/BorderJunctions.lua#L4031) |
| `J._FallbackDisjoint` | [L4138](../../Core/BorderJunctions.lua#L4138) |
| `J:_ClearFallbackPlanCache` | [L4242](../../Core/BorderJunctions.lua#L4242) |
| `J:_ClearAlternatePlans` | [L4245](../../Core/BorderJunctions.lua#L4245) |
| `J:_PublishFallbackPlanCache` | [L4248](../../Core/BorderJunctions.lua#L4248) |
| `J:_CompileFallbackPlans` | [L4339](../../Core/BorderJunctions.lua#L4339) |
| `J:_PreparePlan` | [L4599](../../Core/BorderJunctions.lua#L4599) |
| `Spatial.Copy` | [L4807](../../Core/BorderJunctions.lua#L4807) |
| `Spatial.Eligible` | [L4859](../../Core/BorderJunctions.lua#L4859) |
| `Spatial.IsScoped` | [L4889](../../Core/BorderJunctions.lua#L4889) |
| `Spatial.MarkGroup` | [L4892](../../Core/BorderJunctions.lua#L4892) |
| `Spatial.ScopeBounds` | [L4905](../../Core/BorderJunctions.lua#L4905) |
| `Spatial.RectCells` | [L4931](../../Core/BorderJunctions.lua#L4931) |
| `Spatial.Owners` | [L4942](../../Core/BorderJunctions.lua#L4942) |
| `Spatial.Changed` | [L4947](../../Core/BorderJunctions.lua#L4947) |
| `Spatial.Intersection` | [L4977](../../Core/BorderJunctions.lua#L4977) |
| `Spatial.ClipTriangle` | [L4989](../../Core/BorderJunctions.lua#L4989) |
| `Spatial.TileSource` | [L5057](../../Core/BorderJunctions.lua#L5057) |
| `Spatial.CopyDrawOperation` | [L5067](../../Core/BorderJunctions.lua#L5067) |
| `Spatial.PrepareCell` | [L5080](../../Core/BorderJunctions.lua#L5080) |
| `Spatial.IndexRegions` | [L5138](../../Core/BorderJunctions.lua#L5138) |
| `Spatial.VisitTiles` | [L5160](../../Core/BorderJunctions.lua#L5160) |
| `Spatial.TouchesHalo` | [L5194](../../Core/BorderJunctions.lua#L5194) |
| `Spatial.Query` | [L5199](../../Core/BorderJunctions.lua#L5199) |
| `Spatial.TouchesRegion` | [L5236](../../Core/BorderJunctions.lua#L5236) |
| `Spatial.Affects` | [L5239](../../Core/BorderJunctions.lua#L5239) |
| `Spatial.AddToRegion` | [L5244](../../Core/BorderJunctions.lua#L5244) |
| `Spatial.RouteRegions` | [L5249](../../Core/BorderJunctions.lua#L5249) |
| `Spatial.Hide` | [L5266](../../Core/BorderJunctions.lua#L5266) |
| `Spatial.Pop` | [L5277](../../Core/BorderJunctions.lua#L5277) |
| `Spatial.Push` | [L5285](../../Core/BorderJunctions.lua#L5285) |
| `J._RemoveRegionalFragment` | [L5288](../../Core/BorderJunctions.lua#L5288) |
| `Spatial.DetachListener` | [L5291](../../Core/BorderJunctions.lua#L5291) |
| `Spatial.Detach` | [L5305](../../Core/BorderJunctions.lua#L5305) |
| `Spatial.PruneListenerIndices` | [L5324](../../Core/BorderJunctions.lua#L5324) |
| `Spatial.Attach` | [L5332](../../Core/BorderJunctions.lua#L5332) |
| `Spatial.Reset` | [L5381](../../Core/BorderJunctions.lua#L5381) |
| `J:_ForgetLocality` | [L5391](../../Core/BorderJunctions.lua#L5391) |
| `Spatial.Acquire` | [L5405](../../Core/BorderJunctions.lua#L5405) |
| `Spatial.Tick` | [L5420](../../Core/BorderJunctions.lua#L5420) |
| `Spatial.Levels` | [L5431](../../Core/BorderJunctions.lua#L5431) |
| `Spatial.ApplyLevels` | [L5484](../../Core/BorderJunctions.lua#L5484) |
| `Spatial.Budget` | [L5495](../../Core/BorderJunctions.lua#L5495) |
| `Spatial.Commit` | [L5525](../../Core/BorderJunctions.lua#L5525) |
| `Spatial.MatchLayoutPose` | [L5685](../../Core/BorderJunctions.lua#L5685) |
| `Spatial.CopyPoseOperations` | [L5714](../../Core/BorderJunctions.lua#L5714) |
| `Spatial.SaveLayoutPose` | [L5724](../../Core/BorderJunctions.lua#L5724) |
| `Spatial.PruneLayoutPoses` | [L5764](../../Core/BorderJunctions.lua#L5764) |
| `Spatial.FindLayoutPose` | [L5774](../../Core/BorderJunctions.lua#L5774) |
| `Spatial.RememberLayoutPose` | [L5782](../../Core/BorderJunctions.lua#L5782) |
| `Spatial.SaveLayoutPlan` | [L5827](../../Core/BorderJunctions.lua#L5827) |
| `Spatial.RestoreLayoutPlan` | [L5874](../../Core/BorderJunctions.lua#L5874) |
| `Spatial.Try` | [L5923](../../Core/BorderJunctions.lua#L5923) |
| `J:_LocalSegment` | [L6028](../../Core/BorderJunctions.lua#L6028) |
| `Spatial.ReadFilter` | [L6043](../../Core/BorderJunctions.lua#L6043) |
| `J:Flush` | [L6050](../../Core/BorderJunctions.lua#L6050) |
| `J:CommitLayout` | [L6283](../../Core/BorderJunctions.lua#L6283) |
| `J:Invalidate` | [L6287](../../Core/BorderJunctions.lua#L6287) |
| `endendSlashCmdList.FLUXBORDERS` | [L6504](../../Core/BorderJunctions.lua#L6504) |

### Core/ButtonFX/Cast.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Cast.IsSpellCastVFXEnabled` | [L34](../../Core/ButtonFX/Cast.lua#L34) |
| `ButtonFX.BeginSlotPass` | [L244](../../Core/ButtonFX/Cast.lua#L244) |
| `ButtonFX.EndSlotPass` | [L252](../../Core/ButtonFX/Cast.lua#L252) |
| `ButtonFX.WithSlotPassCleanup` | [L266](../../Core/ButtonFX/Cast.lua#L266) |
| `ButtonFX.SpellIdFromAction` | [L399](../../Core/ButtonFX/Cast.lua#L399) |
| `ButtonFX.SpellIdFromEBS` | [L419](../../Core/ButtonFX/Cast.lua#L419) |
| `ButtonFX.SpellIdsMatch` | [L723](../../Core/ButtonFX/Cast.lua#L723) |
| `Cast.PickAllMatching` | [L791](../../Core/ButtonFX/Cast.lua#L791) |
| `Cast.PickOwners` | [L809](../../Core/ButtonFX/Cast.lua#L809) |
| `Cast.PickOwner` | [L836](../../Core/ButtonFX/Cast.lua#L836) |
| `Cast.PickOwnerByName` | [L841](../../Core/ButtonFX/Cast.lua#L841) |
| `Cast.FollowColumn` | [L1673](../../Core/ButtonFX/Cast.lua#L1673) |
| `Cast.FollowExtra` | [L1765](../../Core/ButtonFX/Cast.lua#L1765) |
| `Cast.NoteChannelTimes` | [L1867](../../Core/ButtonFX/Cast.lua#L1867) |
| `StopReticleWatch` | [L2265](../../Core/ButtonFX/Cast.lua#L2265) |
| `Cast.Start` | [L2516](../../Core/ButtonFX/Cast.lua#L2516) |
| `Cast.RefreshFromOptions` | [L2520](../../Core/ButtonFX/Cast.lua#L2520) |
| `Cast.SpellBlockedAsCurrent` | [L2536](../../Core/ButtonFX/Cast.lua#L2536) |
| `Cast.NoteTargeting` | [L2543](../../Core/ButtonFX/Cast.lua#L2543) |
| `Cast.Debug` | [L2590](../../Core/ButtonFX/Cast.lua#L2590) |
| `Cast.Register` | [L2607](../../Core/ButtonFX/Cast.lua#L2607) |
| `Cast.AdoptFace` | [L2635](../../Core/ButtonFX/Cast.lua#L2635) |

### Core/ButtonFX/Charges.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Charges.Ensure` | [L294](../../Core/ButtonFX/Charges.lua#L294) |
| `Charges.Apply` | [L368](../../Core/ButtonFX/Charges.lua#L368) |
| `Charges.ClearCache` | [L468](../../Core/ButtonFX/Charges.lua#L468) |

### Core/ButtonFX/Click.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Click.SyncCVars` | [L117](../../Core/ButtonFX/Click.lua#L117) |
| `Click.MirrorTypeRelease` | [L181](../../Core/ButtonFX/Click.lua#L181) |
| `Click.UsesWrap` | [L199](../../Core/ButtonFX/Click.lua#L199) |
| `Click.Apply` | [L207](../../Core/ButtonFX/Click.lua#L207) |

### Core/ButtonFX/Flash.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Flash.Ensure` | [L131](../../Core/ButtonFX/Flash.lua#L131) |
| `Flash.Set` | [L236](../../Core/ButtonFX/Flash.lua#L236) |
| `Flash.InMeleeCombat` | [L265](../../Core/ButtonFX/Flash.lua#L265) |
| `Flash.WantSlot` | [L283](../../Core/ButtonFX/Flash.lua#L283) |
| `Flash.WantSpell` | [L308](../../Core/ButtonFX/Flash.lua#L308) |
| `Flash.WantItem` | [L345](../../Core/ButtonFX/Flash.lua#L345) |
| `Flash.OnChange` | [L380](../../Core/ButtonFX/Flash.lua#L380) |
| `Flash.Start` | [L386](../../Core/ButtonFX/Flash.lua#L386) |

### Core/ButtonFX/Glow.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Glow.OnChange` | [L44](../../Core/ButtonFX/Glow.lua#L44) |
| `Glow.IsLive` | [L83](../../Core/ButtonFX/Glow.lua#L83) |
| `Glow.Set` | [L467](../../Core/ButtonFX/Glow.lua#L467) |
| `Glow.Transfer` | [L605](../../Core/ButtonFX/Glow.lua#L605) |
| `Glow.ShouldSkipBirth` | [L667](../../Core/ButtonFX/Glow.lua#L667) |
| `Glow.NoteShown` | [L674](../../Core/ButtonFX/Glow.lua#L674) |
| `Glow.NoteHidden` | [L684](../../Core/ButtonFX/Glow.lua#L684) |
| `Glow.FaceShowsSpell` | [L716](../../Core/ButtonFX/Glow.lua#L716) |
| `Glow.SaoMembership` | [L856](../../Core/ButtonFX/Glow.lua#L856) |
| `Glow.Want` | [L910](../../Core/ButtonFX/Glow.lua#L910) |
| `Glow.AnyWanted` | [L931](../../Core/ButtonFX/Glow.lua#L931) |
| `Glow.SilenceMixin` | [L939](../../Core/ButtonFX/Glow.lua#L939) |
| `Glow.Diagnostics` | [L1086](../../Core/ButtonFX/Glow.lua#L1086) |
| `Glow.DiagnosticsWanted` | [L1094](../../Core/ButtonFX/Glow.lua#L1094) |
| `Glow.DiagnosticsBars` | [L1102](../../Core/ButtonFX/Glow.lua#L1102) |
| `Glow.CollectSecureAuraSpell` | [L1529](../../Core/ButtonFX/Glow.lua#L1529) |
| `Glow.CanPrepareSecureAura` | [L1540](../../Core/ButtonFX/Glow.lua#L1540) |
| `Glow.CollectSecureAuraText` | [L1549](../../Core/ButtonFX/Glow.lua#L1549) |
| `Glow.CollectSecureAuraSlot` | [L1568](../../Core/ButtonFX/Glow.lua#L1568) |
| `Glow.SyncSecureAura` | [L1874](../../Core/ButtonFX/Glow.lua#L1874) |
| `Glow.EnsureSecureAura` | [L2020](../../Core/ButtonFX/Glow.lua#L2020) |
| `Glow.InstallSAO` | [L2027](../../Core/ButtonFX/Glow.lua#L2027) |
| `trueframe.__sao.DoesIgnoreNative` | [L2034](../../Core/ButtonFX/Glow.lua#L2034) |
| `returnfalseendframe.__sao.GetGlowID` | [L2037](../../Core/ButtonFX/Glow.lua#L2037) |
| `endframe.__sao.EnableGlow` | [L2040](../../Core/ButtonFX/Glow.lua#L2040) |
| `endframe.__sao.DisableGlow` | [L2048](../../Core/ButtonFX/Glow.lua#L2048) |
| `Glow.NotifySAO` | [L2062](../../Core/ButtonFX/Glow.lua#L2062) |
| `Glow.Start` | [L2069](../../Core/ButtonFX/Glow.lua#L2069) |

### Core/ButtonFX/Overlay.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Overlay._tickNativeFill` | [L591](../../Core/ButtonFX/Overlay.lua#L591) |
| `Overlay._tickFinish` | [L633](../../Core/ButtonFX/Overlay.lua#L633) |
| `Overlay.WatchNativeFill` | [L673](../../Core/ButtonFX/Overlay.lua#L673) |
| `Overlay.UnwatchNativeFill` | [L684](../../Core/ButtonFX/Overlay.lua#L684) |
| `Overlay.HideCooldownCover` | [L734](../../Core/ButtonFX/Overlay.lua#L734) |
| `StopAttachedReticlewidget.ClearInterruptDisplay` | [L852](../../Core/ButtonFX/Overlay.lua#L852) |
| `endendwidget.StopSpellCastAnim` | [L864](../../Core/ButtonFX/Overlay.lua#L864) |
| `endwidget.PlaySpellInterruptedAnim` | [L868](../../Core/ButtonFX/Overlay.lua#L868) |
| `endwidget.PlayTargettingReticleAnim` | [L872](../../Core/ButtonFX/Overlay.lua#L872) |
| `endendwidget.PlaySpellCastAnim` | [L897](../../Core/ButtonFX/Overlay.lua#L897) |
| `Overlay.StopClassicFill` | [L1175](../../Core/ButtonFX/Overlay.lua#L1175) |
| `Overlay._classicOnUpdate` | [L1204](../../Core/ButtonFX/Overlay.lua#L1204) |
| `Overlay.PlayClassicFill` | [L1363](../../Core/ButtonFX/Overlay.lua#L1363) |
| `Overlay.PlayClassicFinish` | [L1383](../../Core/ButtonFX/Overlay.lua#L1383) |
| `Overlay.PlayClassicInterrupt` | [L1408](../../Core/ButtonFX/Overlay.lua#L1408) |
| `Overlay.HideCastFill` | [L1487](../../Core/ButtonFX/Overlay.lua#L1487) |
| `Overlay.PlayBurst` | [L1507](../../Core/ButtonFX/Overlay.lua#L1507) |
| `Overlay.PlayCast` | [L1560](../../Core/ButtonFX/Overlay.lua#L1560) |
| `Overlay.StopCast` | [L1621](../../Core/ButtonFX/Overlay.lua#L1621) |
| `Overlay.PlayInterrupt` | [L1720](../../Core/ButtonFX/Overlay.lua#L1720) |
| `Overlay.PlayReticle` | [L1759](../../Core/ButtonFX/Overlay.lua#L1759) |
| `Overlay.ClearReticle` | [L1798](../../Core/ButtonFX/Overlay.lua#L1798) |
| `Overlay.ForEachPressed` | [L1875](../../Core/ButtonFX/Overlay.lua#L1875) |
| `Overlay.NotePressed` | [L1884](../../Core/ButtonFX/Overlay.lua#L1884) |
| `Overlay.ReleasePress` | [L1895](../../Core/ButtonFX/Overlay.lua#L1895) |
| `Overlay.IsCheckedSuppressed` | [L1974](../../Core/ButtonFX/Overlay.lua#L1974) |
| `Overlay.EnsureCheckedTexture` | [L2018](../../Core/ButtonFX/Overlay.lua#L2018) |
| `Overlay.CheckedVisualOn` | [L2044](../../Core/ButtonFX/Overlay.lua#L2044) |
| `Overlay.ApplyChecked` | [L2072](../../Core/ButtonFX/Overlay.lua#L2072) |
| `Overlay.IsPushed` | [L2108](../../Core/ButtonFX/Overlay.lua#L2108) |
| `Overlay.FollowChrome` | [L2126](../../Core/ButtonFX/Overlay.lua#L2126) |
| `Overlay.ResetTargetChrome` | [L2158](../../Core/ButtonFX/Overlay.lua#L2158) |
| `Overlay.IsLiveBurst` | [L2355](../../Core/ButtonFX/Overlay.lua#L2355) |
| `Overlay.IsLiveCast` | [L2368](../../Core/ButtonFX/Overlay.lua#L2368) |
| `Overlay.IsLiveReticle` | [L2391](../../Core/ButtonFX/Overlay.lua#L2391) |
| `Overlay.IsLiveInterrupt` | [L2417](../../Core/ButtonFX/Overlay.lua#L2417) |
| `Overlay.ShouldHideCooldown` | [L2429](../../Core/ButtonFX/Overlay.lua#L2429) |
| `Overlay.ForceClear` | [L2434](../../Core/ButtonFX/Overlay.lua#L2434) |
| `Overlay.SyncCast` | [L2478](../../Core/ButtonFX/Overlay.lua#L2478) |
| `Overlay.SyncInterrupt` | [L2499](../../Core/ButtonFX/Overlay.lua#L2499) |
| `Overlay.SyncBurst` | [L2512](../../Core/ButtonFX/Overlay.lua#L2512) |
| `Overlay.TickFill` | [L2524](../../Core/ButtonFX/Overlay.lua#L2524) |
| `Overlay.TransferCast` | [L2538](../../Core/ButtonFX/Overlay.lua#L2538) |
| `Overlay.TransferReticle` | [L2603](../../Core/ButtonFX/Overlay.lua#L2603) |
| `Overlay.TransferInterrupt` | [L2628](../../Core/ButtonFX/Overlay.lua#L2628) |
| `Overlay.Transfer` | [L2668](../../Core/ButtonFX/Overlay.lua#L2668) |
| `endwidget.MatchesActiveButtonSpellID` | [L2721](../../Core/ButtonFX/Overlay.lua#L2721) |
| `Overlay.Attach` | [L2731](../../Core/ButtonFX/Overlay.lua#L2731) |

### Core/ButtonFX/ThreatGlow.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `math.ceilAnimateTexCoords` | [L188](../../Core/ButtonFX/ThreatGlow.lua#L188) |
| `lib.ButtonGlow_Start` | [L327](../../Core/ButtonFX/ThreatGlow.lua#L327) |
| `lib.ButtonGlow_Stop` | [L415](../../Core/ButtonFX/ThreatGlow.lua#L415) |
| `lib.GetFrame` | [L429](../../Core/ButtonFX/ThreatGlow.lua#L429) |

### Core/Capabilities.lua

Owner: [02-multi-client-matrix.md](../02-multi-client-matrix.md).

| Declaration | Source |
|---|---|
| `Cap.IsGamepadUIEnabled` | [L20](../../Core/Capabilities.lua#L20) |
| `Cap.GamepadHudActive` | [L32](../../Core/Capabilities.lua#L32) |
| `Cap.GetGamepadActionBarFloor` | [L43](../../Core/Capabilities.lua#L43) |
| `Cap.GetMaxBagIndex` | [L211](../../Core/Capabilities.lua#L211) |
| `Cap.HasBlizzardSettingsKeybindings` | [L218](../../Core/Capabilities.lua#L218) |
| `Cap.HasBlizzardActionBarsOverrides` | [L224](../../Core/Capabilities.lua#L224) |
| `Cap.GetFluxBlizzardActionBarUIMode` | [L235](../../Core/Capabilities.lua#L235) |
| `Cap.AllowBlizzardActionBarSettingsReplace` | [L248](../../Core/Capabilities.lua#L248) |
| `Cap.HasUnifiedBankUI` | [L253](../../Core/Capabilities.lua#L253) |
| `Cap.UseLegacyBankSlotsUI` | [L264](../../Core/Capabilities.lua#L264) |
| `Cap.HasWarbandBank` | [L268](../../Core/Capabilities.lua#L268) |
| `Cap.UsesPlayerBagsInBank` | [L279](../../Core/Capabilities.lua#L279) |
| `Cap.GetCharacterBankTabSentinel` | [L292](../../Core/Capabilities.lua#L292) |
| `Cap.GetAccountBankTabSentinel` | [L296](../../Core/Capabilities.lua#L296) |
| `Cap.IsBankTabSentinel` | [L300](../../Core/Capabilities.lua#L300) |
| `Cap.HasReagentBankContainer` | [L311](../../Core/Capabilities.lua#L311) |
| `Cap.GetReagentBankContainerID` | [L322](../../Core/Capabilities.lua#L322) |
| `Cap.IsReagentBankContainer` | [L329](../../Core/Capabilities.lua#L329) |
| `Cap.FetchPurchasedBankTabIDs` | [L354](../../Core/Capabilities.lua#L354) |
| `Cap.EnumerateBankTabIDs` | [L376](../../Core/Capabilities.lua#L376) |
| `Cap.IsUnifiedBankTabBag` | [L403](../../Core/Capabilities.lua#L403) |
| `Cap.HasCompactRaidFrameManager` | [L433](../../Core/Capabilities.lua#L433) |
| `Cap.HasAtlas` | [L437](../../Core/Capabilities.lua#L437) |
| `Cap.ClientSupportsSingleButtonAssistant` | [L468](../../Core/Capabilities.lua#L468) |
| `Cap.ClientSupportsCombatAmmoExtraButton` | [L475](../../Core/Capabilities.lua#L475) |
| `Cap.RefreshFocusUnit` | [L536](../../Core/Capabilities.lua#L536) |
| `Cap.RefreshUnifiedBank` | [L541](../../Core/Capabilities.lua#L541) |
| `Cap.RefreshKeyring` | [L550](../../Core/Capabilities.lua#L550) |
| `Cap.HasVoidStorage` | [L575](../../Core/Capabilities.lua#L575) |
| `Cap.HasGuildBank` | [L579](../../Core/Capabilities.lua#L579) |
| `Cap.HasAuctionHouse` | [L583](../../Core/Capabilities.lua#L583) |
| `Cap.HasLegacyAuctionHouse` | [L593](../../Core/Capabilities.lua#L593) |
| `Cap.RefreshInventoryCaps` | [L616](../../Core/Capabilities.lua#L616) |
| `Cap.RefreshCharacterInfo` | [L626](../../Core/Capabilities.lua#L626) |
| `Cap.IsForeverGamepadUI` | [L662](../../Core/Capabilities.lua#L662) |

### Core/Client.lua

Owner: [02-multi-client-matrix.md](../02-multi-client-matrix.md).

| Declaration | Source |
|---|---|
| `Client.Is` | [L145](../../Core/Client.lua#L145) |
| `Client.Matches` | [L151](../../Core/Client.lua#L151) |

### Core/Client_Camelot.lua

Owner: [02-multi-client-matrix.md](../02-multi-client-matrix.md).

| Declaration | Source |
|---|---|
| `andC_SpellandC_Spell.GetSpellInfothenGetSpellInfo` | [L101](../../Core/Client_Camelot.lua#L101) |
| `andC_UnitAuras.GetAuraDataByIndexthenUnitAura` | [L134](../../Core/Client_Camelot.lua#L134) |
| `andC_UnitAuras.GetBuffDataByIndexthenUnitBuff` | [L139](../../Core/Client_Camelot.lua#L139) |
| `andC_UnitAuras.GetDebuffDataByIndexthenUnitDebuff` | [L144](../../Core/Client_Camelot.lua#L144) |

### Core/DB.lua

Owner: [09-persistence.md](../09-persistence.md).

| Declaration | Source |
|---|---|
| `DB.GetAccount` | [L66](../../Core/DB.lua#L66) |
| `DB.GetOptions` | [L70](../../Core/DB.lua#L70) |
| `DB.GetChar` | [L74](../../Core/DB.lua#L74) |
| `DB.EnsureAll` | [L78](../../Core/DB.lua#L78) |

### Core/Engine/Combat.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Combat.ObserveTiming` | [L28](../../Core/Engine/Combat.lua#L28) |
| `Combat.InLockdown` | [L51](../../Core/Engine/Combat.lua#L51) |
| `Combat.ScheduleRegenQueues` | [L100](../../Core/Engine/Combat.lua#L100) |
| `Combat.RegenDefer` | [L113](../../Core/Engine/Combat.lua#L113) |
| `endend_G.FluxCombatRegenDeferQueue` | [L129](../../Core/Engine/Combat.lua#L129) |
| `end_G.FluxRegenDeferHeavyQueue` | [L133](../../Core/Engine/Combat.lua#L133) |
| `Combat.Defer` | [L138](../../Core/Engine/Combat.lua#L138) |
| `Combat.Flush` | [L153](../../Core/Engine/Combat.lua#L153) |
| `Combat.HasPending` | [L209](../../Core/Engine/Combat.lua#L209) |
| `Combat.PendingCount` | [L213](../../Core/Engine/Combat.lua#L213) |

### Core/Engine/Context.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Context.Fingerprint` | [L268](../../Core/Engine/Context.lua#L268) |
| `Context.MouseoverReactionClass` | [L275](../../Core/Engine/Context.lua#L275) |
| `Context.IsUfPeek` | [L279](../../Core/Engine/Context.lua#L279) |
| `Context.Subscribe` | [L283](../../Core/Engine/Context.lua#L283) |
| `Context.Unsubscribe` | [L294](../../Core/Engine/Context.lua#L294) |
| `Context.HasSubscribers` | [L309](../../Core/Engine/Context.lua#L309) |
| `Context.Request` | [L313](../../Core/Engine/Context.lua#L313) |
| `Context.RequestMouseover` | [L359](../../Core/Engine/Context.lua#L359) |
| `Context.GetStats` | [L420](../../Core/Engine/Context.lua#L420) |
| `Context.ResetStats` | [L424](../../Core/Engine/Context.lua#L424) |
| `thenMK.RegisterFrame` | [L522](../../Core/Engine/Context.lua#L522) |
| `Context.ArmEvents` | [L532](../../Core/Engine/Context.lua#L532) |
| `Context.DisarmEvents` | [L587](../../Core/Engine/Context.lua#L587) |

### Core/Engine/Events.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Events.IsValid` | [L65](../../Core/Engine/Events.lua#L65) |
| `Events.GetCallbackOrigin` | [L94](../../Core/Engine/Events.lua#L94) |
| `Events.IsPlayerUnitEvent` | [L102](../../Core/Engine/Events.lua#L102) |
| `Events.ObserveTiming` | [L125](../../Core/Engine/Events.lua#L125) |
| `Events.SetTrace` | [L197](../../Core/Engine/Events.lua#L197) |
| `Events.Register` | [L201](../../Core/Engine/Events.lua#L201) |
| `Events.Unregister` | [L224](../../Core/Engine/Events.lua#L224) |
| `Events.RegisterUnit` | [L250](../../Core/Engine/Events.lua#L250) |
| `Events.SafeRegister` | [L279](../../Core/Engine/Events.lua#L279) |
| `Events.SafeRegisterUnit` | [L293](../../Core/Engine/Events.lua#L293) |
| `Events.RegisterLearnedSpell` | [L307](../../Core/Engine/Events.lua#L307) |

### Core/Engine/FormStorm.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `FormStorm.Open` | [L89](../../Core/Engine/FormStorm.lua#L89) |
| `FormStorm.IsBursting` | [L110](../../Core/Engine/FormStorm.lua#L110) |
| `FormStorm.IsSettling` | [L116](../../Core/Engine/FormStorm.lua#L116) |
| `FormStorm.GetSnapshot` | [L122](../../Core/Engine/FormStorm.lua#L122) |
| `FormStorm.Reason` | [L126](../../Core/Engine/FormStorm.lua#L126) |
| `FormStorm.OnBurst` | [L130](../../Core/Engine/FormStorm.lua#L130) |
| `FormStorm.OnSettled` | [L140](../../Core/Engine/FormStorm.lua#L140) |
| `FormStorm.Sync` | [L227](../../Core/Engine/FormStorm.lua#L227) |

### Core/Engine/HopLag.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `HopLag.Count` | [L402](../../Core/Engine/HopLag.lua#L402) |
| `HopLag.Begin` | [L417](../../Core/Engine/HopLag.lua#L417) |
| `HopLag.Stop` | [L428](../../Core/Engine/HopLag.lua#L428) |
| `HopLag.Reset` | [L839](../../Core/Engine/HopLag.lua#L839) |
| `HopLag.Enable` | [L873](../../Core/Engine/HopLag.lua#L873) |
| `HopLag.Report` | [L916](../../Core/Engine/HopLag.lua#L916) |
| `HopLag.Slash` | [L982](../../Core/Engine/HopLag.lua#L982) |

### Core/Engine/Identity.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Identity.SlotKey` | [L30](../../Core/Engine/Identity.lua#L30) |
| `Identity.BadgeKey` | [L34](../../Core/Engine/Identity.lua#L34) |
| `Identity.ParseSlotKey` | [L38](../../Core/Engine/Identity.lua#L38) |
| `Identity.ParseBadgeKey` | [L46](../../Core/Engine/Identity.lua#L46) |
| `Identity.Register` | [L59](../../Core/Engine/Identity.lua#L59) |
| `Identity.Unregister` | [L66](../../Core/Engine/Identity.lua#L66) |
| `Identity.Has` | [L75](../../Core/Engine/Identity.lua#L75) |
| `Identity.Publish` | [L80](../../Core/Engine/Identity.lua#L80) |
| `Identity.Get` | [L103](../../Core/Engine/Identity.lua#L103) |
| `Identity.GetRecord` | [L111](../../Core/Engine/Identity.lua#L111) |
| `Identity.SoftSync` | [L116](../../Core/Engine/Identity.lua#L116) |
| `Identity.OnChange` | [L125](../../Core/Engine/Identity.lua#L125) |
| `Identity.GetStats` | [L132](../../Core/Engine/Identity.lua#L132) |
| `Identity.ResetStats` | [L136](../../Core/Engine/Identity.lua#L136) |

### Core/Engine/Modifier.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Modifier.Register` | [L67](../../Core/Engine/Modifier.lua#L67) |
| `Modifier.Unregister` | [L80](../../Core/Engine/Modifier.lua#L80) |
| `Modifier.NotifyActiveChanged` | [L86](../../Core/Engine/Modifier.lua#L86) |
| `Modifier.IsArmed` | [L90](../../Core/Engine/Modifier.lua#L90) |
| `Modifier.SetTrace` | [L108](../../Core/Engine/Modifier.lua#L108) |
| `andfnornilendframe._onUpdate` | [L112](../../Core/Engine/Modifier.lua#L112) |

### Core/Engine/MouseoverCast.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `MouseoverCast.UsesNativeCVar` | [L185](../../Core/Engine/MouseoverCast.lua#L185) |
| `MouseoverCast.IsEnabled` | [L197](../../Core/Engine/MouseoverCast.lua#L197) |
| `MouseoverCast.IsActive` | [L212](../../Core/Engine/MouseoverCast.lua#L212) |
| `MouseoverCast.OpenNativeOptions` | [L224](../../Core/Engine/MouseoverCast.lua#L224) |
| `MouseoverCast.ApplyNativeCheck` | [L256](../../Core/Engine/MouseoverCast.lua#L256) |
| `MouseoverCast.RangeUnit` | [L525](../../Core/Engine/MouseoverCast.lua#L525) |
| `MouseoverCast.SyncDrivers` | [L743](../../Core/Engine/MouseoverCast.lua#L743) |
| `MouseoverCast.RegisterHeader` | [L769](../../Core/Engine/MouseoverCast.lua#L769) |
| `MouseoverCast.AttachHost` | [L796](../../Core/Engine/MouseoverCast.lua#L796) |
| `MouseoverCast.RegisterButton` | [L830](../../Core/Engine/MouseoverCast.lua#L830) |
| `MouseoverCast.SetButtonSpell` | [L858](../../Core/Engine/MouseoverCast.lua#L858) |
| `MouseoverCast.SetButtonItem` | [L882](../../Core/Engine/MouseoverCast.lua#L882) |
| `MouseoverCast.ConfigureUtility` | [L896](../../Core/Engine/MouseoverCast.lua#L896) |
| `MouseoverCast.AttachUtilityKeyer` | [L917](../../Core/Engine/MouseoverCast.lua#L917) |
| `MouseoverCast.UtilityRangeUnit` | [L924](../../Core/Engine/MouseoverCast.lua#L924) |
| `MouseoverCast.Apply` | [L957](../../Core/Engine/MouseoverCast.lua#L957) |
| `MouseoverCast.RefreshSetting` | [L1008](../../Core/Engine/MouseoverCast.lua#L1008) |
| `MouseoverCast.SetEnabled` | [L1043](../../Core/Engine/MouseoverCast.lua#L1043) |
| `MouseoverCast.GetStats` | [L1054](../../Core/Engine/MouseoverCast.lua#L1054) |
| `MouseoverCast.DebugDump` | [L1065](../../Core/Engine/MouseoverCast.lua#L1065) |
| `MouseoverCast.GetSpellBookCheckbox` | [L1153](../../Core/Engine/MouseoverCast.lua#L1153) |
| `MouseoverCast.RefreshSpellBookCheckbox` | [L1160](../../Core/Engine/MouseoverCast.lua#L1160) |
| `PositionSpellBookCheckbox` | [L1212](../../Core/Engine/MouseoverCast.lua#L1212) |
| `MouseoverCast.Start` | [L1342](../../Core/Engine/MouseoverCast.lua#L1342) |

### Core/Engine/Perf.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Perf.Count` | [L20](../../Core/Engine/Perf.lua#L20) |
| `Perf.Begin` | [L25](../../Core/Engine/Perf.lua#L25) |
| `Perf.Stop` | [L32](../../Core/Engine/Perf.lua#L32) |
| `Perf.BeginBurst` | [L108](../../Core/Engine/Perf.lua#L108) |
| `Perf.ExtendBurst` | [L135](../../Core/Engine/Perf.lua#L135) |
| `Perf.IsBursting` | [L145](../../Core/Engine/Perf.lua#L145) |
| `Perf.LastBurst` | [L149](../../Core/Engine/Perf.lua#L149) |
| `Perf.Reset` | [L153](../../Core/Engine/Perf.lua#L153) |
| `Perf.PrintLastBurst` | [L179](../../Core/Engine/Perf.lua#L179) |
| `Perf.IsIdle` | [L207](../../Core/Engine/Perf.lua#L207) |
| `Regen.Active` | [L241](../../Core/Engine/Perf.lua#L241) |
| `Regen.OnRegen` | [L245](../../Core/Engine/Perf.lua#L245) |
| `Regen.NoteFlushKeys` | [L277](../../Core/Engine/Perf.lua#L277) |
| `Regen.Begin` | [L284](../../Core/Engine/Perf.lua#L284) |
| `Regen.Time` | [L295](../../Core/Engine/Perf.lua#L295) |
| `Regen.Last` | [L309](../../Core/Engine/Perf.lua#L309) |
| `Regen.Reset` | [L313](../../Core/Engine/Perf.lua#L313) |
| `Regen.Print` | [L344](../../Core/Engine/Perf.lua#L344) |
| `Regen.InstallHooks` | [L373](../../Core/Engine/Perf.lua#L373) |
| `_G.FluxUnitFrames_SuppressAllBlizzardUnitFramesWhenFluxEnabled_G.FluxUnitFrames_SuppressAllBlizzardUnitFramesWhenFluxEnabled` | [L390](../../Core/Engine/Perf.lua#L390) |
| `_G.FluxUnitFrames_UpdateAllEmulatedHorizontalSqueeze_G.FluxUnitFrames_UpdateAllEmulatedHorizontalSqueeze` | [L396](../../Core/Engine/Perf.lua#L396) |
| `Perf.Snapshot` | [L402](../../Core/Engine/Perf.lua#L402) |

### Core/Engine/Range.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Range.SetInterval` | [L49](../../Core/Engine/Range.lua#L49) |
| `Range.GetInterval` | [L53](../../Core/Engine/Range.lua#L53) |
| `Range.SetExtraInterval` | [L57](../../Core/Engine/Range.lua#L57) |
| `Range.GetExtraInterval` | [L61](../../Core/Engine/Range.lua#L61) |
| `Range.GetUnitRevision` | [L89](../../Core/Engine/Range.lua#L89) |
| `Range.ResolveUnit` | [L164](../../Core/Engine/Range.lua#L164) |
| `Range.CheckSpell` | [L246](../../Core/Engine/Range.lua#L246) |
| `Range.CheckItem` | [L258](../../Core/Engine/Range.lua#L258) |
| `Range.CheckAction` | [L275](../../Core/Engine/Range.lua#L275) |
| `Range.RegisterSweep` | [L293](../../Core/Engine/Range.lua#L293) |
| `Range.Sync` | [L376](../../Core/Engine/Range.lua#L376) |
| `Range.IsArmed` | [L394](../../Core/Engine/Range.lua#L394) |
| `Range.IsHopBurst` | [L400](../../Core/Engine/Range.lua#L400) |
| `Range.Invalidate` | [L411](../../Core/Engine/Range.lua#L411) |
| `Range.InvalidateSweep` | [L418](../../Core/Engine/Range.lua#L418) |
| `Range.UnitReactionClass` | [L431](../../Core/Engine/Range.lua#L431) |
| `Range.TargetReactionClass` | [L454](../../Core/Engine/Range.lua#L454) |
| `Range.Start` | [L480](../../Core/Engine/Range.lua#L480) |

### Core/Engine/Restricted.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Restricted.Works` | [L27](../../Core/Engine/Restricted.lua#L27) |
| `Restricted.PagingWorks` | [L36](../../Core/Engine/Restricted.lua#L36) |
| `Restricted.SetPagingSnippet` | [L54](../../Core/Engine/Restricted.lua#L54) |
| `Restricted.ExecutePaging` | [L60](../../Core/Engine/Restricted.lua#L60) |
| `Restricted.RegisterPagingDriver` | [L66](../../Core/Engine/Restricted.lua#L66) |
| `Restricted.UnregisterPagingDriver` | [L74](../../Core/Engine/Restricted.lua#L74) |
| `Restricted.Execute` | [L82](../../Core/Engine/Restricted.lua#L82) |
| `Restricted.WrapScript` | [L92](../../Core/Engine/Restricted.lua#L92) |
| `Restricted.UnwrapScript` | [L105](../../Core/Engine/Restricted.lua#L105) |
| `Restricted.SetSnippet` | [L115](../../Core/Engine/Restricted.lua#L115) |
| `Restricted.RegisterAttributeDriver` | [L392](../../Core/Engine/Restricted.lua#L392) |
| `Restricted.UnregisterAttributeDriver` | [L415](../../Core/Engine/Restricted.lua#L415) |
| `Restricted.RegisterStateDriver` | [L440](../../Core/Engine/Restricted.lua#L440) |
| `Restricted.UnregisterStateDriver` | [L444](../../Core/Engine/Restricted.lua#L444) |
| `Restricted.RegisterUnitWatch` | [L451](../../Core/Engine/Restricted.lua#L451) |
| `Restricted.UnregisterUnitWatch` | [L466](../../Core/Engine/Restricted.lua#L466) |
| `Restricted.UnitWatchRegistered` | [L481](../../Core/Engine/Restricted.lua#L481) |

### Core/Engine/Scheduler.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Scheduler.GetCallbackOrigin` | [L41](../../Core/Engine/Scheduler.lua#L41) |
| `Scheduler.ObserveTiming` | [L99](../../Core/Engine/Scheduler.lua#L99) |
| `Scheduler.Register` | [L156](../../Core/Engine/Scheduler.lua#L156) |
| `Scheduler.BeginPaging` | [L165](../../Core/Engine/Scheduler.lua#L165) |
| `Scheduler.EndPaging` | [L169](../../Core/Engine/Scheduler.lua#L169) |
| `Scheduler.IsPaging` | [L173](../../Core/Engine/Scheduler.lua#L173) |
| `Scheduler.Request` | [L178](../../Core/Engine/Scheduler.lua#L178) |
| `Scheduler.HasPending` | [L209](../../Core/Engine/Scheduler.lua#L209) |
| `Scheduler.Flush` | [L301](../../Core/Engine/Scheduler.lua#L301) |
| `Scheduler.Stats` | [L351](../../Core/Engine/Scheduler.lua#L351) |

### Core/Engine/SpellBook.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `SpellBook.OnChanged` | [L44](../../Core/Engine/SpellBook.lua#L44) |
| `SpellBook.Sync` | [L160](../../Core/Engine/SpellBook.lua#L160) |

### Core/Engine/SpellBookChrome.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `PollObservers` | [L31](../../Core/Engine/SpellBookChrome.lua#L31) |
| `Chrome.Observe` | [L83](../../Core/Engine/SpellBookChrome.lua#L83) |
| `Chrome.HasLowRankApi` | [L115](../../Core/Engine/SpellBookChrome.lua#L115) |
| `Chrome.HasBlizzardShowAllRanksDropdown` | [L119](../../Core/Engine/SpellBookChrome.lua#L119) |
| `Chrome.GetBlizzardShowAllRanksCheckbox` | [L124](../../Core/Engine/SpellBookChrome.lua#L124) |
| `Chrome.GetFluxShowAllRanksCheckbox` | [L132](../../Core/Engine/SpellBookChrome.lua#L132) |
| `Chrome.EnsureBlizzardShowAllRanks` | [L143](../../Core/Engine/SpellBookChrome.lua#L143) |
| `Chrome.ShouldCreateFluxShowAllRanks` | [L163](../../Core/Engine/SpellBookChrome.lua#L163) |
| `Chrome.RankChromeAllowed` | [L180](../../Core/Engine/SpellBookChrome.lua#L180) |
| `Chrome.GetHost` | [L193](../../Core/Engine/SpellBookChrome.lua#L193) |
| `Chrome.UsesCompactLayout` | [L203](../../Core/Engine/SpellBookChrome.lua#L203) |
| `Chrome.HideRankChrome` | [L244](../../Core/Engine/SpellBookChrome.lua#L244) |
| `Chrome.Layout` | [L316](../../Core/Engine/SpellBookChrome.lua#L316) |

### Core/Engine/Ticker.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Ticker.ObserveTiming` | [L29](../../Core/Engine/Ticker.lua#L29) |
| `Ticker.SetTrace` | [L82](../../Core/Engine/Ticker.lua#L82) |
| `Ticker.Add` | [L100](../../Core/Engine/Ticker.lua#L100) |
| `Ticker.Remove` | [L119](../../Core/Engine/Ticker.lua#L119) |
| `Ticker.IsArmed` | [L137](../../Core/Engine/Ticker.lua#L137) |
| `Ticker.Count` | [L141](../../Core/Engine/Ticker.lua#L141) |
| `Ticker.Ticks` | [L145](../../Core/Engine/Ticker.lua#L145) |
| `Ticker.GetSubscribers` | [L150](../../Core/Engine/Ticker.lua#L150) |

### Core/Engine/Timer.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `handle.Cancel` | [L92](../../Core/Engine/Timer.lua#L92) |
| `Timer.After` | [L106](../../Core/Engine/Timer.lua#L106) |
| `Timer.NewTicker` | [L120](../../Core/Engine/Timer.lua#L120) |
| `Timer.Defer` | [L127](../../Core/Engine/Timer.lua#L127) |
| `Timer.HasPendingPolyfill` | [L131](../../Core/Engine/Timer.lua#L131) |

### Core/Flux.lua

Owner: [07-runtime-architecture.md](../07-runtime-architecture.md).

| Declaration | Source |
|---|---|
| `Flux.AfterLoad` | [L57](../../Core/Flux.lua#L57) |
| `Flux.AfterLogin` | [L66](../../Core/Flux.lua#L66) |
| `Flux.Print` | [L74](../../Core/Flux.lua#L74) |
| `Flux.Safecall` | [L87](../../Core/Flux.lua#L87) |

### Core/FluxAPI/Actions.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `C_Spell.GetSpellInfo_GetSpellInfoRaw` | [L16](../../Core/FluxAPI/Actions.lua#L16) |
| `C_Spell.GetSpellCooldown_GetSpellCooldownImpl` | [L62](../../Core/FluxAPI/Actions.lua#L62) |
| `ns.API.GetNumSpellTabs` | [L121](../../Core/FluxAPI/Actions.lua#L121) |
| `ns.API.GetSpellTabInfo` | [L126](../../Core/FluxAPI/Actions.lua#L126) |
| `ns.API.GetSpellBookItemName` | [L131](../../Core/FluxAPI/Actions.lua#L131) |
| `ns.API.GetSpellBookItemInfo` | [L136](../../Core/FluxAPI/Actions.lua#L136) |
| `ns.API.GetSpellBookItemTexture` | [L141](../../Core/FluxAPI/Actions.lua#L141) |
| `ns.API.IsSpellKnown` | [L146](../../Core/FluxAPI/Actions.lua#L146) |
| `ns.API.GetFlyoutInfo` | [L151](../../Core/FluxAPI/Actions.lua#L151) |
| `ns.API.GetFlyoutSlotInfo` | [L156](../../Core/FluxAPI/Actions.lua#L156) |
| `ns.API.GetSpellDisplayTexture` | [L173](../../Core/FluxAPI/Actions.lua#L173) |
| `ns.API.GetItemInfo` | [L204](../../Core/FluxAPI/Actions.lua#L204) |
| `ns.API.GetAtlasInfo` | [L209](../../Core/FluxAPI/Actions.lua#L209) |
| `ns.API.HasAtlas` | [L217](../../Core/FluxAPI/Actions.lua#L217) |
| `ns.API.GetCurrentTime` | [L221](../../Core/FluxAPI/Actions.lua#L221) |
| `FluxHasAtlas` | [L228](../../Core/FluxAPI/Actions.lua#L228) |
| `FluxGetCurrentTime` | [L232](../../Core/FluxAPI/Actions.lua#L232) |
| `ns.API.GetActionTexture` | [L236](../../Core/FluxAPI/Actions.lua#L236) |
| `ns.API.IsUsableAction` | [L241](../../Core/FluxAPI/Actions.lua#L241) |
| `ns.API.IsConsumableAction` | [L246](../../Core/FluxAPI/Actions.lua#L246) |
| `ns.API.IsStackableAction` | [L251](../../Core/FluxAPI/Actions.lua#L251) |
| `ns.API.IsItemAction` | [L256](../../Core/FluxAPI/Actions.lua#L256) |
| `ns.API.IsEquippedAction` | [L261](../../Core/FluxAPI/Actions.lua#L261) |
| `ns.API.GetActionCharges` | [L266](../../Core/FluxAPI/Actions.lua#L266) |
| `ns.API.GetActionCount` | [L271](../../Core/FluxAPI/Actions.lua#L271) |
| `ns.API.GetActionCooldown` | [L276](../../Core/FluxAPI/Actions.lua#L276) |
| `ns.API.GetActionLossOfControlCooldown` | [L281](../../Core/FluxAPI/Actions.lua#L281) |
| `ns.API.IsActionInRange` | [L286](../../Core/FluxAPI/Actions.lua#L286) |
| `ns.API.NormalizeRangeResult` | [L293](../../Core/FluxAPI/Actions.lua#L293) |
| `ns.API.IsSpellUsable` | [L299](../../Core/FluxAPI/Actions.lua#L299) |
| `FluxGetSpellUsable` | [L354](../../Core/FluxAPI/Actions.lua#L354) |
| `ns.API.IsSpellInRange` | [L378](../../Core/FluxAPI/Actions.lua#L378) |
| `ns.API.CanCheckItemInRange` | [L398](../../Core/FluxAPI/Actions.lua#L398) |
| `ns.API.IsItemInRange` | [L406](../../Core/FluxAPI/Actions.lua#L406) |
| `ns.API.UnitExistsSafe` | [L420](../../Core/FluxAPI/Actions.lua#L420) |
| `ns.API.UnitInRangeSafe` | [L426](../../Core/FluxAPI/Actions.lua#L426) |
| `ns.API.IsAttackAction` | [L446](../../Core/FluxAPI/Actions.lua#L446) |
| `ns.API.IsAutoRepeatAction` | [L451](../../Core/FluxAPI/Actions.lua#L451) |
| `ns.API.IsCurrentAction` | [L456](../../Core/FluxAPI/Actions.lua#L456) |
| `ns.API.HasAction` | [L461](../../Core/FluxAPI/Actions.lua#L461) |
| `ns.API.GetNumShapeshiftForms` | [L466](../../Core/FluxAPI/Actions.lua#L466) |
| `ns.API.GetShapeshiftFormInfo` | [L471](../../Core/FluxAPI/Actions.lua#L471) |
| `ns.API.GetShapeshiftFormCooldown` | [L476](../../Core/FluxAPI/Actions.lua#L476) |
| `ns.API.HasValidStanceTexture` | [L481](../../Core/FluxAPI/Actions.lua#L481) |
| `ns.API.HasValidStances` | [L491](../../Core/FluxAPI/Actions.lua#L491) |
| `ns.API.ShouldUseLegacyComboFrameUI` | [L500](../../Core/FluxAPI/Actions.lua#L500) |
| `ns.API.GetClassPowerInfo` | [L514](../../Core/FluxAPI/Actions.lua#L514) |
| `ns.API.IsUnitPvP` | [L538](../../Core/FluxAPI/Actions.lua#L538) |
| `ns.API.GetUnitFactionGroup` | [L543](../../Core/FluxAPI/Actions.lua#L543) |
| `ns.API.IsWarModeActive` | [L548](../../Core/FluxAPI/Actions.lua#L548) |
| `ns.API.GetWarModeAsset` | [L553](../../Core/FluxAPI/Actions.lua#L553) |
| `ns.API.IsUnitInWarMode` | [L558](../../Core/FluxAPI/Actions.lua#L558) |

### Core/FluxAPI/Auras.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `SafeUnitHealth` | [L10](../../Core/FluxAPI/Auras.lua#L10) |
| `SafeUnitHealthMax` | [L14](../../Core/FluxAPI/Auras.lua#L14) |
| `SafeUnitPower` | [L18](../../Core/FluxAPI/Auras.lua#L18) |
| `SafeUnitPowerMax` | [L22](../../Core/FluxAPI/Auras.lua#L22) |
| `SafeUnitGetIncomingHeals` | [L26](../../Core/FluxAPI/Auras.lua#L26) |
| `SafeUnitGetTotalAbsorbs` | [L34](../../Core/FluxAPI/Auras.lua#L34) |
| `SafeUnitGetTotalHealAbsorbs` | [L43](../../Core/FluxAPI/Auras.lua#L43) |
| `SafeGetAuraSlots` | [L52](../../Core/FluxAPI/Auras.lua#L52) |
| `SafeGetAuraDataBySlot` | [L82](../../Core/FluxAPI/Auras.lua#L82) |
| `SafeUnitTokenAllowsC_UnitAuras` | [L126](../../Core/FluxAPI/Auras.lua#L126) |
| `SafeGetAuraDataByIndex` | [L136](../../Core/FluxAPI/Auras.lua#L136) |
| `SafeGetAuraDataByAuraInstanceID` | [L159](../../Core/FluxAPI/Auras.lua#L159) |
| `SafeGetAuraDuration` | [L190](../../Core/FluxAPI/Auras.lua#L190) |
| `SafeGetAuraApplicationDisplayCount` | [L213](../../Core/FluxAPI/Auras.lua#L213) |
| `RememberSharedRefreshableSpell` | [L245](../../Core/FluxAPI/Auras.lua#L245) |
| `IsSharedRefreshableSpell` | [L253](../../Core/FluxAPI/Auras.lua#L253) |
| `AuraDataHasRefreshPrediction` | [L288](../../Core/FluxAPI/Auras.lua#L288) |
| `AuraDataCanApplyAsOwn` | [L309](../../Core/FluxAPI/Auras.lua#L309) |
| `AuraDataSourceIsPlayerOrPet` | [L320](../../Core/FluxAPI/Auras.lua#L320) |
| `AuraDataTreatAsPlayerHarmful` | [L339](../../Core/FluxAPI/Auras.lua#L339) |
| `AuraDataIsSharedRefreshableForNameplate` | [L361](../../Core/FluxAPI/Auras.lua#L361) |
| `SafeBooleanTest` | [L430](../../Core/FluxAPI/Auras.lua#L430) |
| `SafeHealthPercent` | [L459](../../Core/FluxAPI/Auras.lua#L459) |
| `SafePowerPercent` | [L470](../../Core/FluxAPI/Auras.lua#L470) |
| `GetHealthPercent100` | [L481](../../Core/FluxAPI/Auras.lua#L481) |
| `GetPowerPercent100` | [L498](../../Core/FluxAPI/Auras.lua#L498) |

### Core/FluxAPI/Capabilities.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `ns.API.GetMaxBagIndex` | [L109](../../Core/FluxAPI/Capabilities.lua#L109) |
| `ns.API.hasBlizzardSettingsKeybindings` | [L114](../../Core/FluxAPI/Capabilities.lua#L114) |
| `ns.API.hasBlizzardActionBarsOverrides` | [L124](../../Core/FluxAPI/Capabilities.lua#L124) |
| `ns.API.GetFluxBlizzardActionBarUIMode` | [L133](../../Core/FluxAPI/Capabilities.lua#L133) |
| `FLUX_API.HasUnifiedBankUI` | [L173](../../Core/FluxAPI/Capabilities.lua#L173) |
| `FLUX_API.UseLegacyBankSlotsUI` | [L189](../../Core/FluxAPI/Capabilities.lua#L189) |
| `FLUX_API.UsesPlayerBagsInBank` | [L194](../../Core/FluxAPI/Capabilities.lua#L194) |
| `FLUX_API.HasReagentBankContainer` | [L212](../../Core/FluxAPI/Capabilities.lua#L212) |
| `FLUX_API.GetReagentBankContainerID` | [L226](../../Core/FluxAPI/Capabilities.lua#L226) |
| `FLUX_API.EnumerateBankTabIDs` | [L238](../../Core/FluxAPI/Capabilities.lua#L238) |
| `FLUX_API.IsBankTabSentinel` | [L247](../../Core/FluxAPI/Capabilities.lua#L247) |
| `FLUX_API.IsUnifiedBankTabBag` | [L261](../../Core/FluxAPI/Capabilities.lua#L261) |
| `H.RefreshUnifiedBankUIFlags` | [L270](../../Core/FluxAPI/Capabilities.lua#L270) |
| `FLUX_API.HasCompactRaidFrameManager` | [L292](../../Core/FluxAPI/Capabilities.lua#L292) |
| `FLUX_API.IsAssistedCombatLabButton` | [L297](../../Core/FluxAPI/Capabilities.lua#L297) |
| `FLUX_API.RefreshFocusUnitCapability` | [L334](../../Core/FluxAPI/Capabilities.lua#L334) |
| `FLUX_API.RefreshKeyringContainerState` | [L345](../../Core/FluxAPI/Capabilities.lua#L345) |
| `FLUX_API.ClientSupportsCombatAmmoExtraButton` | [L359](../../Core/FluxAPI/Capabilities.lua#L359) |
| `FLUX_API.ClientSupportsSingleButtonAssistant` | [L378](../../Core/FluxAPI/Capabilities.lua#L378) |
| `FLUX_API.ApplyAssistedCombatCustomActionBarCompat` | [L385](../../Core/FluxAPI/Capabilities.lua#L385) |

### Core/FluxAPI/CVars.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `thenreturntrueendendreturnfalseend_G.FluxGetCVar` | [L56](../../Core/FluxAPI/CVars.lua#L56) |
| `endreturnnilend_G.FluxGetCVarDefault` | [L65](../../Core/FluxAPI/CVars.lua#L65) |
| `endreturnnilend_G.FluxSetCVar` | [L74](../../Core/FluxAPI/CVars.lua#L74) |

### Core/FluxAPI/Events.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `FluxSafeRegisterEvent` | [L60](../../Core/FluxAPI/Events.lua#L60) |
| `FluxSafeRegisterUnitEvent` | [L74](../../Core/FluxAPI/Events.lua#L74) |
| `FluxRegisterLearnedSpellEvents` | [L88](../../Core/FluxAPI/Events.lua#L88) |

### Core/FluxAPI/RetailSecrets.lua

Owner: [03-midnight-constraints.md](../03-midnight-constraints.md).

| Declaration | Source |
|---|---|
| `ns.API.GetSpecializationRoleSafe` | [L22](../../Core/FluxAPI/RetailSecrets.lua#L22) |
| `ns.API.IsPlayerEffectivelyTankSafe` | [L55](../../Core/FluxAPI/RetailSecrets.lua#L55) |
| `ns.API.FluxInstallSpecializationRoleCompat` | [L90](../../Core/FluxAPI/RetailSecrets.lua#L90) |
| `ns.API.GetSpecializationRoleSafe_G.GetSpecializationRole` | [L102](../../Core/FluxAPI/RetailSecrets.lua#L102) |

### Core/FluxAPI/Secrets.lua

Owner: [03-midnight-constraints.md](../03-midnight-constraints.md).

| Declaration | Source |
|---|---|
| `ns.API.CanAccessValue` | [L4](../../Core/FluxAPI/Secrets.lua#L4) |
| `ns.API.SafeAccessibleString` | [L17](../../Core/FluxAPI/Secrets.lua#L17) |
| `ns.API.CanAccessSecrets` | [L31](../../Core/FluxAPI/Secrets.lua#L31) |
| `ns.API.IsSecretValue` | [L38](../../Core/FluxAPI/Secrets.lua#L38) |
| `ns.API.SafeGetNumber` | [L48](../../Core/FluxAPI/Secrets.lua#L48) |
| `ns.API.KeepLastNumber` | [L68](../../Core/FluxAPI/Secrets.lua#L68) |
| `ns.API.CoerceNumberLoose` | [L99](../../Core/FluxAPI/Secrets.lua#L99) |
| `ns.API.SafeCompare` | [L111](../../Core/FluxAPI/Secrets.lua#L111) |
| `ns.API.SafeEqualForCache` | [L138](../../Core/FluxAPI/Secrets.lua#L138) |
| `ns.API.SafeGUIDsEqual` | [L149](../../Core/FluxAPI/Secrets.lua#L149) |
| `ns.API.SafeGUIDChangedForRefresh` | [L159](../../Core/FluxAPI/Secrets.lua#L159) |
| `ns.API.AccessibleGUIDForUnit` | [L167](../../Core/FluxAPI/Secrets.lua#L167) |
| `ns.API.SafeBooleanTest` | [L187](../../Core/FluxAPI/Secrets.lua#L187) |
| `SafeGetNumber` | [L216](../../Core/FluxAPI/Secrets.lua#L216) |
| `SafeNumber` | [L226](../../Core/FluxAPI/Secrets.lua#L226) |
| `SafeCompareValues` | [L230](../../Core/FluxAPI/Secrets.lua#L230) |
| `IsWoWLegacyClient` | [L248](../../Core/FluxAPI/Secrets.lua#L248) |
| `IsWoWModernClient` | [L252](../../Core/FluxAPI/Secrets.lua#L252) |
| `IsTalentTreeClient` | [L256](../../Core/FluxAPI/Secrets.lua#L256) |

### Core/FluxAPI/Timers.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `frame.Cancel` | [L49](../../Core/FluxAPI/Timers.lua#L49) |
| `ns.API.TimerAfter` | [L60](../../Core/FluxAPI/Timers.lua#L60) |
| `ns.API.NewTicker` | [L64](../../Core/FluxAPI/Timers.lua#L64) |
| `FluxTimerAfter` | [L68](../../Core/FluxAPI/Timers.lua#L68) |
| `FluxNewTicker` | [L72](../../Core/FluxAPI/Timers.lua#L72) |
| `FluxSafeDefer` | [L76](../../Core/FluxAPI/Timers.lua#L76) |
| `FluxAPICompat.After` | [L92](../../Core/FluxAPI/Timers.lua#L92) |

### Core/FluxAPI/UI.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `FluxGetContainerItemID` | [L62](../../Core/FluxAPI/UI.lua#L62) |
| `FluxGetContainerItemLink` | [L74](../../Core/FluxAPI/UI.lua#L74) |
| `FluxGetItemCount` | [L86](../../Core/FluxAPI/UI.lua#L86) |
| `FluxIsItemUsable` | [L114](../../Core/FluxAPI/UI.lua#L114) |
| `FluxSafeTooltipSetBagItem` | [L145](../../Core/FluxAPI/UI.lua#L145) |
| `FluxSafeTooltipSetInventoryItem` | [L159](../../Core/FluxAPI/UI.lua#L159) |
| `FluxSafeGameTooltipShow` | [L173](../../Core/FluxAPI/UI.lua#L173) |
| `FluxSafeTooltipSetItemCombatMinimal` | [L180](../../Core/FluxAPI/UI.lua#L180) |
| `FluxSafeSetTooltipOwner` | [L188](../../Core/FluxAPI/UI.lua#L188) |
| `FluxFormatPortraitCombatNumber` | [L198](../../Core/FluxAPI/UI.lua#L198) |
| `FluxOpenMountCollection` | [L221](../../Core/FluxAPI/UI.lua#L221) |
| `FluxOpenCompanionMounts` | [L231](../../Core/FluxAPI/UI.lua#L231) |
| `FluxSecureUIPanelsBlockInsecureWork` | [L244](../../Core/FluxAPI/UI.lua#L244) |
| `FluxRemoveFrameFromEditMode` | [L267](../../Core/FluxAPI/UI.lua#L267) |
| `FluxRemoveFramesFromEditMode` | [L277](../../Core/FluxAPI/UI.lua#L277) |
| `FluxSilenceEditModeSpecLayoutRefresh` | [L285](../../Core/FluxAPI/UI.lua#L285) |
| `FluxEditModeBusy` | [L310](../../Core/FluxAPI/UI.lua#L310) |
| `FluxAfterEditMode` | [L348](../../Core/FluxAPI/UI.lua#L348) |
| `FLUX_API.ClientHasMicroMenuFeature` | [L608](../../Core/FluxAPI/UI.lua#L608) |
| `FLUX_API.ClientHasMinimapGroupFinder` | [L616](../../Core/FluxAPI/UI.lua#L616) |
| `FLUX_API.ClientHasBlizzardMicroGroupFinder` | [L621](../../Core/FluxAPI/UI.lua#L621) |
| `FluxClientHasMicroMenuFeature` | [L634](../../Core/FluxAPI/UI.lua#L634) |
| `FluxClientHasMinimapGroupFinder` | [L635](../../Core/FluxAPI/UI.lua#L635) |
| `FluxClientHasBlizzardMicroGroupFinder` | [L636](../../Core/FluxAPI/UI.lua#L636) |
| `FluxGetStandardMicroButtonSize` | [L641](../../Core/FluxAPI/UI.lua#L641) |
| `FluxStandardizeMicroButton` | [L646](../../Core/FluxAPI/UI.lua#L646) |
| `FluxGetMicroButtonSpacing` | [L659](../../Core/FluxAPI/UI.lua#L659) |
| `FluxDetectMicroButtonTopGap` | [L661](../../Core/FluxAPI/UI.lua#L661) |
| `FluxGetMicroButtonTopGap` | [L668](../../Core/FluxAPI/UI.lua#L668) |
| `FluxShouldApplyMicroButtonTopGapLayout` | [L674](../../Core/FluxAPI/UI.lua#L674) |
| `FluxShouldUseDfStyleVerticalMicroMenuGrid` | [L679](../../Core/FluxAPI/UI.lua#L679) |
| `FluxGetMicroMenuLayoutTopGap` | [L685](../../Core/FluxAPI/UI.lua#L685) |
| `FluxGetMicroMenuLegacyBarHeightExtra` | [L690](../../Core/FluxAPI/UI.lua#L690) |
| `FluxGetMicroButtonLayoutInfo` | [L692](../../Core/FluxAPI/UI.lua#L692) |
| `FluxPlayerCanUseTalentMicroButton` | [L708](../../Core/FluxAPI/UI.lua#L708) |
| `FluxUpdateTalentMicroButtonPreDF` | [L731](../../Core/FluxAPI/UI.lua#L731) |
| `FluxSetupPortraitModel` | [L774](../../Core/FluxAPI/UI.lua#L774) |
| `unitmodel.SetUnit` | [L808](../../Core/FluxAPI/UI.lua#L808) |
| `FluxNeedsPortraitCompat` | [L842](../../Core/FluxAPI/UI.lua#L842) |
| `ns.API.SafeSetAtlas` | [L859](../../Core/FluxAPI/UI.lua#L859) |
| `CreateLegacyBattlefieldBorderPiece` | [L891](../../Core/FluxAPI/UI.lua#L891) |
| `FluxUI_UsesAlternativeBagUI` | [L908](../../Core/FluxAPI/UI.lua#L908) |
| `FluxRegisterSettingsCategory` | [L921](../../Core/FluxAPI/UI.lua#L921) |
| `thenifSettingsandSettings.RegisterCanvasLayoutCategoryandSettings.RegisterAddOnCategorythenInterfaceOptions_AddCategory` | [L945](../../Core/FluxAPI/UI.lua#L945) |
| `FluxAPICompat.GetPlayerHasMana` | [L969](../../Core/FluxAPI/UI.lua#L969) |
| `FluxAPICompat.ResetManaCache` | [L977](../../Core/FluxAPI/UI.lua#L977) |
| `FluxAPICompat.CancelBankOpenWork` | [L1010](../../Core/FluxAPI/UI.lua#L1010) |
| `FluxCancelBankOpenWork` | [L1015](../../Core/FluxAPI/UI.lua#L1015) |
| `FluxAPICompat.DeferBankOpenWork` | [L1017](../../Core/FluxAPI/UI.lua#L1017) |
| `FluxDeferBankOpenWork` | [L1032](../../Core/FluxAPI/UI.lua#L1032) |
| `FluxAPICompat.IsUnifiedBankPaintReady` | [L1034](../../Core/FluxAPI/UI.lua#L1034) |
| `FluxIsUnifiedBankPaintReady` | [L1038](../../Core/FluxAPI/UI.lua#L1038) |
| `FluxAPICompat.DeferBankTransferWork` | [L1047](../../Core/FluxAPI/UI.lua#L1047) |
| `FluxDeferBankTransferWork` | [L1057](../../Core/FluxAPI/UI.lua#L1057) |
| `ns.API.GetNumPlayerTalentGroups` | [L1064](../../Core/FluxAPI/UI.lua#L1064) |
| `ns.API.GetActivePlayerTalentGroup` | [L1076](../../Core/FluxAPI/UI.lua#L1076) |
| `ns.API.SetActivePlayerTalentGroup` | [L1088](../../Core/FluxAPI/UI.lua#L1088) |
| `ns.API.TogglePlayerDualTalentGroup` | [L1098](../../Core/FluxAPI/UI.lua#L1098) |
| `ns.API.GetPlayerSpecFlyoutEntries` | [L1107](../../Core/FluxAPI/UI.lua#L1107) |
| `ns.API.GetPlayerSpecFlyoutEntriesIncludingActive` | [L1129](../../Core/FluxAPI/UI.lua#L1129) |
| `ns.API.TrySetPlayerSpecialization` | [L1144](../../Core/FluxAPI/UI.lua#L1144) |
| `ns.API.CanPlayerUseTalentSpecUI` | [L1153](../../Core/FluxAPI/UI.lua#L1153) |
| `ns.API.GetPlayerSpecSwitchMode` | [L1161](../../Core/FluxAPI/UI.lua#L1161) |
| `ns.API.HasPlayerTransmogOutfitAPI` | [L1170](../../Core/FluxAPI/UI.lua#L1170) |
| `ns.API.GetPlayerTransmogOutfitEntries` | [L1181](../../Core/FluxAPI/UI.lua#L1181) |
| `ns.API.GetPlayerTransmogOutfitAction` | [L1232](../../Core/FluxAPI/UI.lua#L1232) |
| `ns.API.IsPlayerTransmogOutfitActive` | [L1257](../../Core/FluxAPI/UI.lua#L1257) |
| `ns.API.GetPlayerTransmogOutfitIDForSpell` | [L1268](../../Core/FluxAPI/UI.lua#L1268) |
| `ns.API.TryApplyPlayerTransmogOutfit` | [L1277](../../Core/FluxAPI/UI.lua#L1277) |
| `ns.API.TryPickupPlayerTransmogOutfit` | [L1285](../../Core/FluxAPI/UI.lua#L1285) |
| `FluxIsDetailsActorLocalPlayer` | [L1308](../../Core/FluxAPI/UI.lua#L1308) |
| `FluxIsDetailsMeterSourceLocalPlayer` | [L1330](../../Core/FluxAPI/UI.lua#L1330) |

### Core/FluxBlizzardDropdown.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `DD.IsMouseOver` | [L16](../../Core/FluxBlizzardDropdown.lua#L16) |
| `DD.UseClassicMenu` | [L104](../../Core/FluxBlizzardDropdown.lua#L104) |
| `DD.WantsGamepadMenu` | [L110](../../Core/FluxBlizzardDropdown.lua#L110) |
| `DD.InstallGamepadClick` | [L120](../../Core/FluxBlizzardDropdown.lua#L120) |
| `trueinfo.func` | [L171](../../Core/FluxBlizzardDropdown.lua#L171) |
| `DD.Create` | [L179](../../Core/FluxBlizzardDropdown.lua#L179) |
| `dropdown:FluxSetText` | [L208](../../Core/FluxBlizzardDropdown.lua#L208) |
| `dropdown:FluxSetMenu` | [L235](../../Core/FluxBlizzardDropdown.lua#L235) |

### Core/Hotkey.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Hotkey.Path` | [L39](../../Core/Hotkey.lua#L39) |
| `Hotkey.Markup` | [L46](../../Core/Hotkey.lua#L46) |
| `Hotkey.IsOutOfRange` | [L74](../../Core/Hotkey.lua#L74) |
| `Hotkey.SetText` | [L78](../../Core/Hotkey.lua#L78) |
| `Hotkey.SetRange` | [L92](../../Core/Hotkey.lua#L92) |
| `Hotkey.IconFor` | [L112](../../Core/Hotkey.lua#L112) |
| `Hotkey.LivePrefix` | [L117](../../Core/Hotkey.lua#L117) |
| `Hotkey.Format` | [L128](../../Core/Hotkey.lua#L128) |

### Core/Module.lua

Owner: [07-runtime-architecture.md](../07-runtime-architecture.md).

| Declaration | Source |
|---|---|
| `Module.IsEligible` | [L57](../../Core/Module.lua#L57) |
| `Module.Register` | [L71](../../Core/Module.lua#L71) |
| `Module.Enable` | [L92](../../Core/Module.lua#L92) |
| `Module.Disable` | [L121](../../Core/Module.lua#L121) |
| `Module.IsEnabled` | [L133](../../Core/Module.lua#L133) |
| `Module.EnableEligible` | [L137](../../Core/Module.lua#L137) |
| `Module.List` | [L148](../../Core/Module.lua#L148) |

### Core/Optional.lua

Owner: [07-runtime-architecture.md](../07-runtime-architecture.md).

| Declaration | Source |
|---|---|
| `probes.Syndicator` | [L26](../../Core/Optional.lua#L26) |
| `endprobes.Baganator` | [L41](../../Core/Optional.lua#L41) |
| `endprobes.Details` | [L47](../../Core/Optional.lua#L47) |
| `endprobes.BigDebuffs` | [L53](../../Core/Optional.lua#L53) |
| `endprobes.TacoTip` | [L58](../../Core/Optional.lua#L58) |
| `endprobes.ConsolePort` | [L63](../../Core/Optional.lua#L63) |
| `endprobes.Questie` | [L68](../../Core/Optional.lua#L68) |
| `endprobes.Masque` | [L73](../../Core/Optional.lua#L73) |
| `endprobes.Clicked` | [L78](../../Core/Optional.lua#L78) |
| `Optional.Get` | [L83](../../Core/Optional.lua#L83) |
| `Optional.IsLoaded` | [L97](../../Core/Optional.lua#L97) |
| `Optional.IsReady` | [L101](../../Core/Optional.lua#L101) |
| `Optional.Snapshot` | [L105](../../Core/Optional.lua#L105) |

### Core/SecureClickProxy.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `EnsurePoll` | [L133](../../Core/SecureClickProxy.lua#L133) |
| `Proxy.Attach` | [L183](../../Core/SecureClickProxy.lua#L183) |
| `Proxy.Refresh` | [L220](../../Core/SecureClickProxy.lua#L220) |

### Core/Startup.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Startup.Configure` | [L15](../../Core/Startup.lua#L15) |
| `Startup.Mark` | [L22](../../Core/Startup.lua#L22) |
| `Startup.Count` | [L31](../../Core/Startup.lua#L31) |
| `Startup.ObserveOptional` | [L36](../../Core/Startup.lua#L36) |
| `Startup.Layout` | [L70](../../Core/Startup.lua#L70) |
| `Startup.CheckLayout` | [L78](../../Core/Startup.lua#L78) |
| `Startup.IsRecording` | [L82](../../Core/Startup.lua#L82) |
| `Startup.Snapshot` | [L86](../../Core/Startup.lua#L86) |
| `SlashCmdList.FLUXSTARTUP` | [L100](../../Core/Startup.lua#L100) |

### Core/Theme.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Theme.IsBlock` | [L22](../../Core/Theme.lua#L22) |
| `Theme.TrackText` | [L61](../../Core/Theme.lua#L61) |
| `Theme.TrackCountdown` | [L119](../../Core/Theme.lua#L119) |
| `Theme.RefreshTypography` | [L139](../../Core/Theme.lua#L139) |
| `FluxThemeText` | [L157](../../Core/Theme.lua#L157) |
| `Theme.TrackTree` | [L161](../../Core/Theme.lua#L161) |

### ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.Create` | [L168](../../ExtraButtonSystem/CombatGrid/Buttons/Ammo.lua#L168) |

### ExtraButtonSystem/CombatGrid/Buttons/Bandage.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.Create` | [L45](../../ExtraButtonSystem/CombatGrid/Buttons/Bandage.lua#L45) |

### ExtraButtonSystem/CombatGrid/Buttons/HealPotion.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.Create` | [L54](../../ExtraButtonSystem/CombatGrid/Buttons/HealPotion.lua#L54) |

### ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `btn.UpdateTextCountbtn.UpdateTextCount` | [L197](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L197) |
| `Module.UpdateKeybinding` | [L210](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L210) |
| `Module.RefreshCountOnly` | [L257](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L257) |
| `Module.Update` | [L261](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L261) |
| `Module.Create` | [L385](../../ExtraButtonSystem/CombatGrid/Buttons/Healthstone.lua#L385) |

### ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.KnowsAnyConjureSpell` | [L18](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L18) |
| `btn.UpdateTextCountiforiginalUpdateTextCountthenbtn.UpdateTextCount` | [L213](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L213) |
| `Module.UpdateKeybinding` | [L225](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L225) |
| `Module.RefreshCountOnly` | [L279](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L279) |
| `Module.Update` | [L305](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L305) |
| `Module.Create` | [L441](../../ExtraButtonSystem/CombatGrid/Buttons/ManaGem.lua#L441) |

### ExtraButtonSystem/CombatGrid/Buttons/ManaPotion.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.Create` | [L59](../../ExtraButtonSystem/CombatGrid/Buttons/ManaPotion.lua#L59) |

### ExtraButtonSystem/CombatGrid/Grid.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Grid.New` | [L37](../../ExtraButtonSystem/CombatGrid/Grid.lua#L37) |
| `grid:CreateButton` | [L88](../../ExtraButtonSystem/CombatGrid/Grid.lua#L88) |
| `btn:SetPlaceholder` | [L154](../../ExtraButtonSystem/CombatGrid/Grid.lua#L154) |
| `btn:ClearPlaceholder` | [L180](../../ExtraButtonSystem/CombatGrid/Grid.lua#L180) |
| `btn:SetLocked` | [L195](../../ExtraButtonSystem/CombatGrid/Grid.lua#L195) |
| `btn:SetCount` | [L207](../../ExtraButtonSystem/CombatGrid/Grid.lua#L207) |
| `btn:ShowTooltip` | [L230](../../ExtraButtonSystem/CombatGrid/Grid.lua#L230) |
| `btn:OnEnter` | [L237](../../ExtraButtonSystem/CombatGrid/Grid.lua#L237) |
| `btn:OnLeave` | [L246](../../ExtraButtonSystem/CombatGrid/Grid.lua#L246) |
| `btn:FullRefresh` | [L254](../../ExtraButtonSystem/CombatGrid/Grid.lua#L254) |
| `btn:Show` | [L268](../../ExtraButtonSystem/CombatGrid/Grid.lua#L268) |
| `btn:Hide` | [L272](../../ExtraButtonSystem/CombatGrid/Grid.lua#L272) |
| `grid:ComputeDynamicPriorities` | [L340](../../ExtraButtonSystem/CombatGrid/Grid.lua#L340) |
| `grid:ConsolidateColumns` | [L424](../../ExtraButtonSystem/CombatGrid/Grid.lua#L424) |
| `grid:BeginLayout` | [L551](../../ExtraButtonSystem/CombatGrid/Grid.lua#L551) |
| `grid:EndLayout` | [L555](../../ExtraButtonSystem/CombatGrid/Grid.lua#L555) |
| `grid:ScheduleRelayout` | [L563](../../ExtraButtonSystem/CombatGrid/Grid.lua#L563) |
| `grid:Relayout` | [L625](../../ExtraButtonSystem/CombatGrid/Grid.lua#L625) |
| `grid:Relayout` | [L802](../../ExtraButtonSystem/CombatGrid/Grid.lua#L802) |
| `grid:RefreshAllModules` | [L811](../../ExtraButtonSystem/CombatGrid/Grid.lua#L811) |
| `grid:Show` | [L829](../../ExtraButtonSystem/CombatGrid/Grid.lua#L829) |
| `grid:Hide` | [L830](../../ExtraButtonSystem/CombatGrid/Grid.lua#L830) |
| `FluxCombatGrid_ApplyAppearanceAccent` | [L836](../../ExtraButtonSystem/CombatGrid/Grid.lua#L836) |
| `Grid.RefreshAfterVisibilityChange` | [L862](../../ExtraButtonSystem/CombatGrid/Grid.lua#L862) |

### ExtraButtonSystem/CombatGrid/GridManager.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Manager:UpdateAnchor` | [L70](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L70) |
| `Manager:FinalizeLayout` | [L97](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L97) |
| `Manager:InitializeButtons` | [L123](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L123) |
| `Manager:RegisterCombatRefresh` | [L175](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L175) |
| `Manager:UnregisterCombatRefresh` | [L185](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L185) |
| `Manager:_RunCombatRefreshers` | [L191](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L191) |
| `Manager:_StartCombatRefreshTicker` | [L199](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L199) |
| `Manager:_StopCombatRefreshTicker` | [L215](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L215) |
| `Manager:ScheduleAllUpdates` | [L226](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L226) |
| `Manager:GetDebugStats` | [L296](../../ExtraButtonSystem/CombatGrid/GridManager.lua#L296) |

### ExtraButtonSystem/Engine/Action.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Action.ResolveProfessionSpell` | [L393](../../ExtraButtonSystem/Engine/Action.lua#L393) |
| `Action.InvalidateProfessionSpells` | [L399](../../ExtraButtonSystem/Engine/Action.lua#L399) |
| `Action.IsProfessionSpellData` | [L403](../../ExtraButtonSystem/Engine/Action.lua#L403) |
| `Action.GetMountInfo` | [L529](../../ExtraButtonSystem/Engine/Action.lua#L529) |
| `Action.SupportsAssistant` | [L563](../../ExtraButtonSystem/Engine/Action.lua#L563) |
| `Action.GetAssistantActionSpell` | [L571](../../ExtraButtonSystem/Engine/Action.lua#L571) |
| `Action.GetAssistantNextSpell` | [L589](../../ExtraButtonSystem/Engine/Action.lua#L589) |
| `Action.IsAssistantSpell` | [L610](../../ExtraButtonSystem/Engine/Action.lua#L610) |
| `Action.GetAssistantButton` | [L640](../../ExtraButtonSystem/Engine/Action.lua#L640) |
| `Action.LayoutAssistant` | [L710](../../ExtraButtonSystem/Engine/Action.lua#L710) |
| `Action.UpdateAssistantChrome` | [L714](../../ExtraButtonSystem/Engine/Action.lua#L714) |
| `existing.OnUpdate` | [L747](../../ExtraButtonSystem/Engine/Action.lua#L747) |
| `frame.OnUpdate` | [L762](../../ExtraButtonSystem/Engine/Action.lua#L762) |
| `Action.AttachAssistant` | [L801](../../ExtraButtonSystem/Engine/Action.lua#L801) |
| `Action.ClearAssistant` | [L824](../../ExtraButtonSystem/Engine/Action.lua#L824) |
| `Action.SyncAssistant` | [L844](../../ExtraButtonSystem/Engine/Action.lua#L844) |
| `Action.RefreshAssistantIdentity` | [L868](../../ExtraButtonSystem/Engine/Action.lua#L868) |
| `Action.RefreshAssistantChrome` | [L886](../../ExtraButtonSystem/Engine/Action.lua#L886) |
| `Action.PaintAssistantButtons` | [L900](../../ExtraButtonSystem/Engine/Action.lua#L900) |
| `Action.RebindAssistant` | [L917](../../ExtraButtonSystem/Engine/Action.lua#L917) |
| `Action.ClearEnv` | [L965](../../ExtraButtonSystem/Engine/Action.lua#L965) |
| `Action.InvalidateMacroParseCache` | [L1589](../../ExtraButtonSystem/Engine/Action.lua#L1589) |
| `Action.ShownFromBody` | [L1765](../../ExtraButtonSystem/Engine/Action.lua#L1765) |
| `Action.CastFromBody` | [L1777](../../ExtraButtonSystem/Engine/Action.lua#L1777) |
| `Action.CastForRange` | [L1827](../../ExtraButtonSystem/Engine/Action.lua#L1827) |
| `Action.TranslateMacro` | [L1978](../../ExtraButtonSystem/Engine/Action.lua#L1978) |
| `Action.TranslateMatching` | [L2137](../../ExtraButtonSystem/Engine/Action.lua#L2137) |
| `Action.RefreshMacroDisplay` | [L2162](../../ExtraButtonSystem/Engine/Action.lua#L2162) |
| `Action.SyncMacroProbes` | [L2344](../../ExtraButtonSystem/Engine/Action.lua#L2344) |
| `Action.RequestMacroDisplay` | [L2370](../../ExtraButtonSystem/Engine/Action.lua#L2370) |
| `Action.RefreshMacroBindings` | [L2447](../../ExtraButtonSystem/Engine/Action.lua#L2447) |
| `Action.OnMacrosUpdated` | [L2512](../../ExtraButtonSystem/Engine/Action.lua#L2512) |
| `Action.EnableMacroPrune` | [L2521](../../ExtraButtonSystem/Engine/Action.lua#L2521) |
| `Action.ForceMacrosLoaded` | [L2528](../../ExtraButtonSystem/Engine/Action.lua#L2528) |
| `Action.RefreshOutfits` | [L2557](../../ExtraButtonSystem/Engine/Action.lua#L2557) |
| `Action.SetAction` | [L2574](../../ExtraButtonSystem/Engine/Action.lua#L2574) |
| `Action.MouseoverCastSpell` | [L2646](../../ExtraButtonSystem/Engine/Action.lua#L2646) |
| `Action.RefreshProfessions` | [L2657](../../ExtraButtonSystem/Engine/Action.lua#L2657) |
| `Action.RefreshMounts` | [L2697](../../ExtraButtonSystem/Engine/Action.lua#L2697) |
| `Action.Clear` | [L2730](../../ExtraButtonSystem/Engine/Action.lua#L2730) |
| `Action.Pickup` | [L2919](../../ExtraButtonSystem/Engine/Action.lua#L2919) |
| `Action.NoteFlyoutPopupSpell` | [L2982](../../ExtraButtonSystem/Engine/Action.lua#L2982) |
| `Action.NoteFlyoutPopupItem` | [L2991](../../ExtraButtonSystem/Engine/Action.lua#L2991) |
| `Action.OnReceiveDrag` | [L3194](../../ExtraButtonSystem/Engine/Action.lua#L3194) |
| `Action.OnDragStart` | [L3252](../../ExtraButtonSystem/Engine/Action.lua#L3252) |
| `Action.OnEnter` | [L3367](../../ExtraButtonSystem/Engine/Action.lua#L3367) |
| `Action.AppendTooltipExtras` | [L3399](../../ExtraButtonSystem/Engine/Action.lua#L3399) |
| `Action.OnLeave` | [L3425](../../ExtraButtonSystem/Engine/Action.lua#L3425) |
| `Action.UpdateTooltip` | [L3514](../../ExtraButtonSystem/Engine/Action.lua#L3514) |
| `FluxButton:SetAction` | [L3667](../../ExtraButtonSystem/Engine/Action.lua#L3667) |
| `FluxButton:OnEnter` | [L3671](../../ExtraButtonSystem/Engine/Action.lua#L3671) |
| `FluxButton:OnLeave` | [L3678](../../ExtraButtonSystem/Engine/Action.lua#L3678) |
| `FluxButton:FullRefresh` | [L3682](../../ExtraButtonSystem/Engine/Action.lua#L3682) |
| `FluxButton:TranslateFace` | [L3688](../../ExtraButtonSystem/Engine/Action.lua#L3688) |
| `FluxButton:TranslateMacro` | [L3692](../../ExtraButtonSystem/Engine/Action.lua#L3692) |
| `FluxButton:ClearAction` | [L3696](../../ExtraButtonSystem/Engine/Action.lua#L3696) |
| `FluxButton:Pickup` | [L3700](../../ExtraButtonSystem/Engine/Action.lua#L3700) |

### ExtraButtonSystem/Engine/Badge.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Badge.StackCount` | [L19](../../ExtraButtonSystem/Engine/Badge.lua#L19) |
| `Badge.SyncCountFont` | [L95](../../ExtraButtonSystem/Engine/Badge.lua#L95) |
| `Badge.SyncFrameLevel` | [L149](../../ExtraButtonSystem/Engine/Badge.lua#L149) |
| `Badge.Layout` | [L260](../../ExtraButtonSystem/Engine/Badge.lua#L260) |
| `Badge.ShowVisual` | [L356](../../ExtraButtonSystem/Engine/Badge.lua#L356) |
| `Badge.HideVisual` | [L382](../../ExtraButtonSystem/Engine/Badge.lua#L382) |
| `Badge.ApplyVisualSpellTexture` | [L403](../../ExtraButtonSystem/Engine/Badge.lua#L403) |
| `Badge.Clear` | [L426](../../ExtraButtonSystem/Engine/Badge.lua#L426) |
| `Badge.New` | [L440](../../ExtraButtonSystem/Engine/Badge.lua#L440) |
| `endbtn.Layout` | [L473](../../ExtraButtonSystem/Engine/Badge.lua#L473) |
| `endbtn.ShowVisual` | [L476](../../ExtraButtonSystem/Engine/Badge.lua#L476) |
| `endbtn.HideVisual` | [L479](../../ExtraButtonSystem/Engine/Badge.lua#L479) |
| `endbtn.ApplyVisualSpellTexture` | [L482](../../ExtraButtonSystem/Engine/Badge.lua#L482) |
| `endbtn.Clear` | [L485](../../ExtraButtonSystem/Engine/Badge.lua#L485) |

### ExtraButtonSystem/Engine/ConsumableBind.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Bridge.ShouldHoldItemIdentity` | [L89](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L89) |
| `Bridge.KeepConsumableSlot` | [L94](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L94) |
| `Bridge.BagCount` | [L229](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L229) |
| `Bridge.DisplayItemCount` | [L236](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L236) |
| `Bridge.IsManaGemChargeBased` | [L267](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L267) |
| `Bridge.ShouldUseChargeBasedManaGemOnly` | [L274](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L274) |
| `Bridge.KnowsManaGemConjureSpell` | [L377](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L377) |
| `Bridge.IsManaGemConjureFree` | [L401](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L401) |
| `Bridge.ShouldStickyManaGemItem` | [L411](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L411) |
| `Bridge.GetPreferredManaGemItemID` | [L416](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L416) |
| `Bridge.GetNextManaGemConjureSpell` | [L424](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L424) |
| `Bridge.GetBestOwned` | [L511](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L511) |
| `Bridge.GetOwnedLadder` | [L671](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L671) |
| `Bridge.PromoteIfBetter` | [L980](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L980) |
| `Bridge.CanCreate` | [L1040](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1040) |
| `Bridge.GetPreferredCreateSpell` | [L1049](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1049) |
| `Bridge.GetFoodConjureSpell` | [L1060](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1060) |
| `Bridge.GetFoodSecondaryConjureSpell` | [L1068](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1068) |
| `Bridge.GetWaterConjureSpell` | [L1076](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1076) |
| `Bridge.GetWaterSecondaryConjureSpell` | [L1084](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1084) |
| `Bridge.ApplyRightClickMacro` | [L1099](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1099) |
| `Bridge.ResolveSpellName` | [L1118](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1118) |
| `Bridge.ApplyRightClickSpell` | [L1145](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1145) |
| `Bridge.ApplyShiftRightClickSpell` | [L1202](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1202) |
| `Bridge.ApplyCtrlRightClickSpell` | [L1258](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1258) |
| `Bridge.ApplyUseAndConjureBindings` | [L1317](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1317) |
| `Bridge.BuildUseItemMacro` | [L1395](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1395) |
| `Bridge.BuildCastSequenceMacro` | [L1403](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1403) |
| `Bridge.After` | [L1427](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1427) |
| `Bridge.DeleteOneOwned` | [L1438](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1438) |
| `Bridge.IsConjured` | [L1474](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1474) |
| `Bridge.DeleteOneConjuredOwned` | [L1501](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1501) |
| `Bridge.ApplyBinding` | [L1509](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1509) |
| `Bridge.FormatSpellTooltipLine` | [L1542](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1542) |
| `Bridge.ResetFluxTooltipGap` | [L1659](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1659) |
| `Bridge._EnsureFluxTooltipGap` | [L1666](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1666) |
| `Bridge.AppendConjureSpellLines` | [L1674](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1674) |
| `Bridge.AppendTierStatusLines` | [L1824](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1824) |
| `Bridge.AppendDeleteStackHint` | [L1917](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1917) |
| `Bridge.WireRestockEdit` | [L1953](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1953) |
| `Bridge.GetRestockClickHint` | [L1995](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1995) |
| `Bridge.AppendRestockEditHint` | [L1999](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L1999) |
| `Bridge.GetBestCraftable` | [L2091](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2091) |
| `Bridge.CanCraft` | [L2100](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2100) |
| `Bridge.GetCraftMacro` | [L2109](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2109) |
| `Bridge.ApplyCraftOrRestockRightClick` | [L2147](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2147) |
| `Bridge.AppendCraftTooltipLines` | [L2201](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2201) |
| `Bridge.ApplyMiddleClickNoUse` | [L2238](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2238) |
| `Bridge.SuppressCheckedVisual` | [L2281](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2281) |
| `Bridge.SuppressCheckedVisualSettle` | [L2321](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2321) |
| `Bridge.GetConsumableCombatSwap` | [L2361](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2361) |
| `Bridge.SetConsumableCombatSwap` | [L2373](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2373) |
| `Bridge.CombatSwapTooltipKind` | [L2388](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2388) |
| `Bridge.SyncSwapEmptyFace` | [L2505](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2505) |
| `Bridge.ApplyCombatSwap` | [L2602](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2602) |
| `Bridge.RefreshConsumableCombatSwap` | [L2668](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2668) |
| `Bridge.QueueConsumableFaceRefresh` | [L2793](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L2793) |
| `Refresh.Attach` | [L3049](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3049) |
| `Module.Update` | [L3396](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3396) |
| `Module.RefreshCountOnly` | [L3607](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3607) |
| `Module.RefreshCraftState` | [L3671](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3671) |
| `Module.Update` | [L3949](../../ExtraButtonSystem/Engine/ConsumableBind.lua#L3949) |

### ExtraButtonSystem/Engine/Paint.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Paint.InvalidateSpellCaches` | [L52](../../ExtraButtonSystem/Engine/Paint.lua#L52) |
| `Paint.ClearCache` | [L66](../../ExtraButtonSystem/Engine/Paint.lua#L66) |
| `Paint.IsParked` | [L91](../../ExtraButtonSystem/Engine/Paint.lua#L91) |
| `Paint.RequestShown` | [L112](../../ExtraButtonSystem/Engine/Paint.lua#L112) |
| `Paint.HasPendingIcon` | [L133](../../ExtraButtonSystem/Engine/Paint.lua#L133) |
| `Paint.UpdateEmpty` | [L250](../../ExtraButtonSystem/Engine/Paint.lua#L250) |
| `Paint.EnsureAutocast` | [L366](../../ExtraButtonSystem/Engine/Paint.lua#L366) |
| `Paint.UpdateAutocast` | [L397](../../ExtraButtonSystem/Engine/Paint.lua#L397) |
| `Paint.UpdateIcon` | [L715](../../ExtraButtonSystem/Engine/Paint.lua#L715) |
| `Paint.UpdateCount` | [L1186](../../ExtraButtonSystem/Engine/Paint.lua#L1186) |
| `Paint.UpdateCooldown` | [L1882](../../ExtraButtonSystem/Engine/Paint.lua#L1882) |
| `Paint.UpdateAllCooldowns` | [L2039](../../ExtraButtonSystem/Engine/Paint.lua#L2039) |
| `Paint.IsPlayerDeadOrGhost` | [L2331](../../ExtraButtonSystem/Engine/Paint.lua#L2331) |
| `Paint.UpdateUsable` | [L2398](../../ExtraButtonSystem/Engine/Paint.lua#L2398) |
| `Paint.NotePlayerCast` | [L2666](../../ExtraButtonSystem/Engine/Paint.lua#L2666) |
| `Paint.UpdateFlash` | [L3060](../../ExtraButtonSystem/Engine/Paint.lua#L3060) |
| `Paint.FlushFlash` | [L3098](../../ExtraButtonSystem/Engine/Paint.lua#L3098) |
| `Paint.UpdateChecked` | [L3113](../../ExtraButtonSystem/Engine/Paint.lua#L3113) |
| `Paint.FlushIcons` | [L3253](../../ExtraButtonSystem/Engine/Paint.lua#L3253) |
| `Paint.RequestIcon` | [L3277](../../ExtraButtonSystem/Engine/Paint.lua#L3277) |
| `Paint.FlushChecked` | [L3311](../../ExtraButtonSystem/Engine/Paint.lua#L3311) |
| `Paint.ArmCheckedPoll` | [L3386](../../ExtraButtonSystem/Engine/Paint.lua#L3386) |
| `Paint.RequestChecked` | [L3394](../../ExtraButtonSystem/Engine/Paint.lua#L3394) |
| `Paint.RequestCheckedSettle` | [L3410](../../ExtraButtonSystem/Engine/Paint.lua#L3410) |
| `Paint.UpdateGlow` | [L3423](../../ExtraButtonSystem/Engine/Paint.lua#L3423) |
| `Paint.UpdateEquipped` | [L3573](../../ExtraButtonSystem/Engine/Paint.lua#L3573) |
| `Paint.UpdateRange` | [L3720](../../ExtraButtonSystem/Engine/Paint.lua#L3720) |
| `Paint.Update` | [L3742](../../ExtraButtonSystem/Engine/Paint.lua#L3742) |
| `Paint.UpdateLiveFace` | [L3762](../../ExtraButtonSystem/Engine/Paint.lua#L3762) |
| `Paint.FlushEval` | [L3773](../../ExtraButtonSystem/Engine/Paint.lua#L3773) |
| `Paint.FlushCounts` | [L3879](../../ExtraButtonSystem/Engine/Paint.lua#L3879) |
| `FluxButton:UpdateEmptyBackground` | [L3928](../../ExtraButtonSystem/Engine/Paint.lua#L3928) |
| `FluxButton:UpdateUsable` | [L3932](../../ExtraButtonSystem/Engine/Paint.lua#L3932) |
| `FluxButton:UpdateCooldown` | [L3936](../../ExtraButtonSystem/Engine/Paint.lua#L3936) |
| `FluxButton:UpdateEquipped` | [L3940](../../ExtraButtonSystem/Engine/Paint.lua#L3940) |

### ExtraButtonSystem/Engine/Range.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Range.IsArmed` | [L97](../../ExtraButtonSystem/Engine/Range.lua#L97) |
| `Range.RefreshButton` | [L102](../../ExtraButtonSystem/Engine/Range.lua#L102) |
| `Range.RefreshFlags` | [L116](../../ExtraButtonSystem/Engine/Range.lua#L116) |
| `Range.RefreshItemFlags` | [L131](../../ExtraButtonSystem/Engine/Range.lua#L131) |
| `Range.Sync` | [L135](../../ExtraButtonSystem/Engine/Range.lua#L135) |
| `Range.SyncDemand` | [L151](../../ExtraButtonSystem/Engine/Range.lua#L151) |
| `Range.Start` | [L155](../../ExtraButtonSystem/Engine/Range.lua#L155) |

### ExtraButtonSystem/Engine/Style.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Style.UseQuickslotRing` | [L27](../../ExtraButtonSystem/Engine/Style.lua#L27) |
| `Style.StampFace` | [L111](../../ExtraButtonSystem/Engine/Style.lua#L111) |
| `Style.RefreshSqueezeChrome` | [L124](../../ExtraButtonSystem/Engine/Style.lua#L124) |
| `Style.SizeRing` | [L450](../../ExtraButtonSystem/Engine/Style.lua#L450) |
| `Style.RefreshTheme` | [L560](../../ExtraButtonSystem/Engine/Style.lua#L560) |
| `Style.RefreshAccent` | [L588](../../ExtraButtonSystem/Engine/Style.lua#L588) |
| `Style.Apply` | [L595](../../ExtraButtonSystem/Engine/Style.lua#L595) |
| `Style.ApplySlotRing` | [L624](../../ExtraButtonSystem/Engine/Style.lua#L624) |

### ExtraButtonSystem/Engine/Watch.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Watch.SyncAssistantTicker` | [L173](../../ExtraButtonSystem/Engine/Watch.lua#L173) |
| `Watch.Start` | [L192](../../ExtraButtonSystem/Engine/Watch.lua#L192) |

### ExtraButtonSystem/Engine/Widget.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Widget.SyncCVars` | [L12](../../ExtraButtonSystem/Engine/Widget.lua#L12) |
| `Widget.ResolveKind` | [L39](../../ExtraButtonSystem/Engine/Widget.lua#L39) |
| `widget.SetCheckedifnotnativeSetCheckedthenreturnendwidget.SetChecked` | [L81](../../ExtraButtonSystem/Engine/Widget.lua#L81) |
| `Widget.AfterClickPaint` | [L357](../../ExtraButtonSystem/Engine/Widget.lua#L357) |
| `Widget.BindLockedExtraHost` | [L399](../../ExtraButtonSystem/Engine/Widget.lua#L399) |
| `Widget.Attach` | [L448](../../ExtraButtonSystem/Engine/Widget.lua#L448) |
| `Widget.Create` | [L550](../../ExtraButtonSystem/Engine/Widget.lua#L550) |
| `widget:UpdateFlyout` | [L626](../../ExtraButtonSystem/Engine/Widget.lua#L626) |
| `widget:UpdateCooldown` | [L667](../../ExtraButtonSystem/Engine/Widget.lua#L667) |

### ExtraButtonSystem/ExtraButtons/Buttons.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `B:Initialize` | [L114](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L114) |
| `B:SetupCursorMonitoring` | [L120](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L120) |
| `B:UpdateAllDeleteButtonVisibility` | [L137](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L137) |
| `B:CreateButton` | [L145](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L145) |
| `B:CreateDeleteButton` | [L188](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L188) |
| `B:GetButtonFromPool` | [L289](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L289) |
| `B:ReturnButtonToPool` | [L308](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L308) |
| `B:CalculateGridLayout` | [L339](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L339) |
| `B:RenderButtonsForCategory` | [L347](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L347) |
| `btn.OnReceiveDragCallback` | [L410](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L410) |
| `endbtn.OnDelete` | [L423](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L423) |
| `B:ButtonHasContent` | [L459](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L459) |
| `B:SetupDeleteButtonVisibility` | [L466](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L466) |
| `B:UpdateDeleteButtonVisibility` | [L507](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L507) |
| `B:AddButtonToCategory` | [L541](../../ExtraButtonSystem/ExtraButtons/Buttons.lua#L541) |

### ExtraButtonSystem/ExtraButtons/Categories.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `C:Initialize` | [L49](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L49) |
| `C:GetScopeColor` | [L55](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L55) |
| `C:ApplyScopeColoring` | [L72](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L72) |
| `C:CreateCategoryWindow` | [L128](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L128) |
| `C:GetCategoryWindowFromPool` | [L522](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L522) |
| `C:ReturnCategoryWindowToPool` | [L537](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L537) |
| `C:CreateCategory` | [L563](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L563) |
| `C:DeleteCategory` | [L597](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L597) |
| `C:MoveCategory` | [L625](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L625) |
| `C:RenderCategories` | [L653](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L653) |
| `C:RefreshCategories` | [L882](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L882) |
| `C:ShowScopeDropdown` | [L889](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L889) |
| `C:CreateScopeDropdown` | [L975](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L975) |
| `C:ChangeCategoryScope` | [L1061](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L1061) |
| `C:ToggleAll` | [L1112](../../ExtraButtonSystem/ExtraButtons/Categories.lua#L1112) |

### ExtraButtonSystem/ExtraButtons/Core.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `E:GenerateUniqueID` | [L51](../../ExtraButtonSystem/ExtraButtons/Core.lua#L51) |
| `E:LoadSavedVars` | [L56](../../ExtraButtonSystem/ExtraButtons/Core.lua#L56) |
| `E:PopulateDisplayOrder` | [L112](../../ExtraButtonSystem/ExtraButtons/Core.lua#L112) |
| `E:MigrateCategories` | [L144](../../ExtraButtonSystem/ExtraButtons/Core.lua#L144) |
| `E:GetEntriesTableForScope` | [L179](../../ExtraButtonSystem/ExtraButtons/Core.lua#L179) |
| `E:FindCategoryByID` | [L203](../../ExtraButtonSystem/ExtraButtons/Core.lua#L203) |
| `E:GetAllCategoriesInOrder` | [L232](../../ExtraButtonSystem/ExtraButtons/Core.lua#L232) |
| `E:ScopeUsesClassColor` | [L284](../../ExtraButtonSystem/ExtraButtons/Core.lua#L284) |
| `E:GetScopeColor` | [L289](../../ExtraButtonSystem/ExtraButtons/Core.lua#L289) |
| `E:GetScopeBorderColor` | [L298](../../ExtraButtonSystem/ExtraButtons/Core.lua#L298) |
| `E:GetDefaultButtonSize` | [L310](../../ExtraButtonSystem/ExtraButtons/Core.lua#L310) |
| `E:GetCategoryBlockRange` | [L320](../../ExtraButtonSystem/ExtraButtons/Core.lua#L320) |
| `E:GetButtonsForCategory` | [L347](../../ExtraButtonSystem/ExtraButtons/Core.lua#L347) |
| `E:AddButtonToEntriesTable` | [L370](../../ExtraButtonSystem/ExtraButtons/Core.lua#L370) |
| `E:RemoveButtonFromEntriesTable` | [L393](../../ExtraButtonSystem/ExtraButtons/Core.lua#L393) |
| `E:Initialize` | [L417](../../ExtraButtonSystem/ExtraButtons/Core.lua#L417) |

### ExtraButtonSystem/ExtraButtons/UI.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `E.ApplyCategoryUIScale` | [L15](../../ExtraButtonSystem/ExtraButtons/UI.lua#L15) |
| `UI:Initialize` | [L23](../../ExtraButtonSystem/ExtraButtons/UI.lua#L23) |
| `UI:CreateMainFrame` | [L30](../../ExtraButtonSystem/ExtraButtons/UI.lua#L30) |
| `self.scrollFrame.GetVerticalScrollRangeiforiginalGetVerticalScrollRangethenself.scrollFrame.GetVerticalScrollRange` | [L72](../../ExtraButtonSystem/ExtraButtons/UI.lua#L72) |
| `self.scrollFrame.GetVerticalScrolliforiginalGetVerticalScrollthenself.scrollFrame.GetVerticalScroll` | [L85](../../ExtraButtonSystem/ExtraButtons/UI.lua#L85) |
| `self.scrollFrame.SetVerticalScrollself.scrollFrame.SetVerticalScroll` | [L97](../../ExtraButtonSystem/ExtraButtons/UI.lua#L97) |
| `scrollBar.SetValuescrollBar.SetValue` | [L164](../../ExtraButtonSystem/ExtraButtons/UI.lua#L164) |
| `scrollBar.SetEnablediforiginalSetEnabledthenscrollBar.SetEnabled` | [L180](../../ExtraButtonSystem/ExtraButtons/UI.lua#L180) |
| `scrollBar.ScrollUpButton.SetEnabledscrollBar.ScrollUpButton.SetEnabled` | [L191](../../ExtraButtonSystem/ExtraButtons/UI.lua#L191) |
| `scrollBar.ScrollDownButton.SetEnabledscrollBar.ScrollDownButton.SetEnabled` | [L200](../../ExtraButtonSystem/ExtraButtons/UI.lua#L200) |
| `UI:CreateControlButtons` | [L256](../../ExtraButtonSystem/ExtraButtons/UI.lua#L256) |
| `UI:CreateAddCategoryButton` | [L286](../../ExtraButtonSystem/ExtraButtons/UI.lua#L286) |
| `UI:UpdateAddCategoryButtonPosition` | [L302](../../ExtraButtonSystem/ExtraButtons/UI.lua#L302) |
| `UI:UpdateToggleButtonIcon` | [L317](../../ExtraButtonSystem/ExtraButtons/UI.lua#L317) |
| `UI:ShowNewCategoryDialog` | [L338](../../ExtraButtonSystem/ExtraButtons/UI.lua#L338) |
| `UI:CreateNewCategoryDialog` | [L404](../../ExtraButtonSystem/ExtraButtons/UI.lua#L404) |
| `UI:AttachTo` | [L533](../../ExtraButtonSystem/ExtraButtons/UI.lua#L533) |
| `UI:UpdatePosition` | [L684](../../ExtraButtonSystem/ExtraButtons/UI.lua#L684) |
| `UI:SetupInTab` | [L704](../../ExtraButtonSystem/ExtraButtons/UI.lua#L704) |
| `UI:Show` | [L709](../../ExtraButtonSystem/ExtraButtons/UI.lua#L709) |
| `UI:Hide` | [L724](../../ExtraButtonSystem/ExtraButtons/UI.lua#L724) |

### ExtraButtonSystem/FlyoutEngine/Arrow.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Arrow.RefreshArtLayers` | [L38](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L38) |
| `Arrow.LayerNative` | [L50](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L50) |
| `Arrow.ConfigureLayer` | [L83](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L83) |
| `Arrow.Rotation` | [L132](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L132) |
| `Arrow.Anchor` | [L165](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L165) |
| `Arrow.SetTint` | [L198](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L198) |
| `Arrow.ApplyAccent` | [L237](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L237) |
| `Arrow.Ensure` | [L249](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L249) |
| `Arrow.Update` | [L296](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L296) |
| `Arrow.SetOpen` | [L314](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L314) |
| `Arrow.Show` | [L320](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L320) |
| `Arrow.Hide` | [L342](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L342) |
| `Arrow.RefreshAll` | [L357](../../ExtraButtonSystem/FlyoutEngine/Arrow.lua#L357) |

### ExtraButtonSystem/FlyoutEngine/Attach.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Flyout.BindHost` | [L27](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L27) |
| `Flyout.SetButtons` | [L80](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L80) |
| `Flyout.Clear` | [L123](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L123) |
| `Flyout.PlacePopup` | [L150](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L150) |
| `Flyout.Toggle` | [L156](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L156) |
| `Flyout.Close` | [L190](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L190) |
| `Flyout.CloseAll` | [L198](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L198) |
| `Flyout.ApplyAppearanceAccent` | [L207](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L207) |
| `Flyout.RefreshArrowLayers` | [L220](../../ExtraButtonSystem/FlyoutEngine/Attach.lua#L220) |

### ExtraButtonSystem/FlyoutEngine/Chrome.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Chrome.Attach` | [L73](../../ExtraButtonSystem/FlyoutEngine/Chrome.lua#L73) |
| `Chrome.ApplyAccent` | [L120](../../ExtraButtonSystem/FlyoutEngine/Chrome.lua#L120) |
| `Chrome.Layout` | [L141](../../ExtraButtonSystem/FlyoutEngine/Chrome.lua#L141) |

### ExtraButtonSystem/FlyoutEngine/Def.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Def.NormalizeList` | [L80](../../ExtraButtonSystem/FlyoutEngine/Def.lua#L80) |
| `Def.ItemAttr` | [L100](../../ExtraButtonSystem/FlyoutEngine/Def.lua#L100) |

### ExtraButtonSystem/FlyoutEngine/Favorites.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Favorites.RegisterCategory` | [L260](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L260) |
| `Favorites.RegisterListener` | [L267](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L267) |
| `Favorites.RegisterButton` | [L273](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L273) |
| `Favorites.UnregisterButton` | [L283](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L283) |
| `Favorites.GetButtonCategory` | [L292](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L292) |
| `Favorites.GetFavorite` | [L297](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L297) |
| `Favorites.SetFavorite` | [L321](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L321) |
| `Favorites.ClearFavorite` | [L346](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L346) |
| `Favorites.ToggleFavorite` | [L404](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L404) |
| `Favorites.GetBestAvailableFavorite` | [L417](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L417) |
| `Favorites.GetFavoritesTable` | [L436](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L436) |
| `Favorites.PaintKidStar` | [L465](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L465) |
| `Favorites.UpdateAllVisibleStars` | [L482](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L482) |
| `Favorites.PromoteAvailable` | [L497](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L497) |
| `Favorites.IsFavoritedAnyMod` | [L533](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L533) |
| `Favorites.RefreshFlyoutTooltip` | [L565](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L565) |
| `Favorites.AppendTooltip` | [L588](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L588) |
| `Favorites.OnKidRightClick` | [L650](../../ExtraButtonSystem/FlyoutEngine/Favorites.lua#L650) |

### ExtraButtonSystem/FlyoutEngine/HostCompat.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Compat.ShowFlyout` | [L59](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L59) |
| `.onClick` | [L87](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L87) |
| `Compat.CloseFlyoutFor` | [L104](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L104) |
| `Compat.CloseFlyout` | [L111](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L111) |
| `Compat.IsFlyoutOpenFor` | [L117](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L117) |
| `Compat.GetFlyoutForButton` | [L122](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L122) |
| `Compat.GetActiveFlyout` | [L127](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L127) |
| `Compat.ShowArrow` | [L139](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L139) |
| `Compat.HideArrow` | [L153](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L153) |
| `Compat.ShowArrowFor` | [L160](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L160) |
| `Compat.OnDependentsLayoutChanged` | [L164](../../ExtraButtonSystem/FlyoutEngine/HostCompat.lua#L164) |

### ExtraButtonSystem/FlyoutEngine/Init.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Flyout.InLockdown` | [L34](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L34) |
| `Flyout.Defer` | [L41](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L41) |
| `Flyout.Dummy` | [L55](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L55) |
| `Flyout.EnsureDummy` | [L59](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L59) |
| `Flyout.MouseIndex` | [L82](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L82) |
| `Flyout.DirOk` | [L98](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L98) |
| `Flyout.DirPoints` | [L106](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L106) |
| `Flyout.HostOf` | [L120](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L120) |
| `Flyout.GetPopup` | [L127](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L127) |
| `Flyout.GetArrow` | [L132](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L132) |
| `Flyout.IsOpen` | [L140](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L140) |
| `Flyout.OnDependentsLayoutChanged` | [L145](../../ExtraButtonSystem/FlyoutEngine/Init.lua#L145) |

### ExtraButtonSystem/FlyoutEngine/Popup.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Popup.CloseReagentRestockEdit` | [L297](../../ExtraButtonSystem/FlyoutEngine/Popup.lua#L297) |
| `Popup.Ensure` | [L984](../../ExtraButtonSystem/FlyoutEngine/Popup.lua#L984) |
| `Popup.Place` | [L999](../../ExtraButtonSystem/FlyoutEngine/Popup.lua#L999) |
| `Popup.Layout` | [L1037](../../ExtraButtonSystem/FlyoutEngine/Popup.lua#L1037) |

### ExtraButtonSystem/FlyoutEngine/Secure.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Secure.HandlerOnLoad` | [L98](../../ExtraButtonSystem/FlyoutEngine/Secure.lua#L98) |
| `Secure.SetVisibilityParent` | [L104](../../ExtraButtonSystem/FlyoutEngine/Secure.lua#L104) |
| `Secure.InstallOpener` | [L123](../../ExtraButtonSystem/FlyoutEngine/Secure.lua#L123) |
| `Secure.InstallKidClose` | [L176](../../ExtraButtonSystem/FlyoutEngine/Secure.lua#L176) |

### ExtraButtonSystem/Init.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `EBS.RegisterButton` | [L23](../../ExtraButtonSystem/Init.lua#L23) |
| `EBS.UnregisterButton` | [L42](../../ExtraButtonSystem/Init.lua#L42) |
| `EBS.RegisterBadge` | [L60](../../ExtraButtonSystem/Init.lua#L60) |
| `EBS.UnregisterBadge` | [L79](../../ExtraButtonSystem/Init.lua#L79) |
| `EBS.ActiveCount` | [L97](../../ExtraButtonSystem/Init.lua#L97) |
| `EBS.OccupiedCount` | [L101](../../ExtraButtonSystem/Init.lua#L101) |
| `FluxBtn.Create` | [L112](../../ExtraButtonSystem/Init.lua#L112) |
| `FluxBtn.Attach` | [L119](../../ExtraButtonSystem/Init.lua#L119) |
| `FluxButton.New` | [L128](../../ExtraButtonSystem/Init.lua#L128) |
| `FluxBtn.ApplyStyle` | [L132](../../ExtraButtonSystem/Init.lua#L132) |
| `FluxBtn.Register` | [L138](../../ExtraButtonSystem/Init.lua#L138) |
| `FluxBtn.Unregister` | [L142](../../ExtraButtonSystem/Init.lua#L142) |
| `FluxBtn.SafeGetItemCount` | [L146](../../ExtraButtonSystem/Init.lua#L146) |
| `FluxBtn.Compat.After` | [L178](../../ExtraButtonSystem/Init.lua#L178) |
| `EBS.Start` | [L214](../../ExtraButtonSystem/Init.lua#L214) |

### ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Timer.After` | [L317](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L317) |
| `Module.GetData` | [L437](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L437) |
| `Module.GetActivePreset` | [L442](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L442) |
| `Module.IsChronoboonFeatureEnabled` | [L555](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L555) |
| `Module.GetDefaultChronoboonItemID` | [L559](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L559) |
| `Module.GetDefaultSuperChronoboonItemID` | [L566](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L566) |
| `Module.EnsureChronoboonPresetEntry` | [L609](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L609) |
| `Module.GetConfigItems` | [L739](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L739) |
| `Module.SetConfigItems` | [L750](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L750) |
| `Module.GetItems` | [L768](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L768) |
| `Module.GetRefreshThreshold` | [L813](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L813) |
| `Module.GetRefreshTimerInfo` | [L820](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L820) |
| `Module.SetRefreshThreshold` | [L843](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L843) |
| `Module.SetItems` | [L850](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L850) |
| `Module.AddItem` | [L860](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L860) |
| `Module.RemoveItem` | [L885](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L885) |
| `Module.RemoveItemAtIndex` | [L904](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L904) |
| `Module.MoveItem` | [L919](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L919) |
| `Module.AddItemAtIndex` | [L932](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L932) |
| `Module.SetActivePreset` | [L956](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L956) |
| `Module.CreatePreset` | [L967](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L967) |
| `Module.DeletePreset` | [L983](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L983) |
| `Module.GetPresetNames` | [L1003](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1003) |
| `Module.GetCanonicalChronoboonID` | [L1106](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1106) |
| `Module.GetChronoboonRestockTarget` | [L1111](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1111) |
| `Module.SetChronoboonRestockTarget` | [L1159](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1159) |
| `Module.GetPresetRestockTarget` | [L1199](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1199) |
| `Module.SetPresetRestockTarget` | [L1222](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1222) |
| `Module.GetRestockUIItemIDs` | [L1277](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1277) |
| `Module.IsRestockUIItem` | [L1305](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1305) |
| `Module.GetPresetRestockMembership` | [L1320](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1320) |
| `Module.SetPresetRestockMembership` | [L1330](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1330) |
| `Module.GetEffectiveRestockTargets` | [L1345](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1345) |
| `Module.GetItemChargeCount` | [L1381](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1381) |
| `Module.GetPhysicalItemCount` | [L1549](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1549) |
| `Module.GetItemCount` | [L1575](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1575) |
| `Module.IsChronoboonName` | [L1820](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1820) |
| `Module.ClassifyChronoboon` | [L1825](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1825) |
| `Module.NoteChronoboonVariant` | [L1857](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L1857) |
| `Module.GetRegularChronoboonVariantIDs` | [L2076](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2076) |
| `Module.CollectChronoboonIDs` | [L2096](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2096) |
| `Module.GetChronoboonBagCount` | [L2132](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2132) |
| `Module.GetChronoboonBankCount` | [L2139](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2139) |
| `Module.FindChronoboonBankSlotStacks` | [L2151](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2151) |
| `Module.ResolveMerchantRegularChronoboon` | [L2188](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2188) |
| `Module.ReadChronoboonRestockTargetCombined` | [L2214](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2214) |
| `Module.IsChronoboonItem` | [L2245](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2245) |
| `Module.IsSuperchargedChronoboonItem` | [L2258](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2258) |
| `Module.HasSuperchargedChronoboonBuff` | [L2270](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2270) |
| `Module.HasWorldBuff` | [L2358](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2358) |
| `Module.GetWorldBuffCount` | [L2364](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2364) |
| `Module.FindChronoboonItemIDs` | [L2425](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2425) |
| `Module.GetGroundAuraBinding` | [L2547](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2547) |
| `Module.SetGroundAuraBinding` | [L2561](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2561) |
| `Module.ClearGroundAuraBinding` | [L2575](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2575) |
| `Module.IsGroundAuraLearnerArmed` | [L2590](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2590) |
| `Module.IsGroundPlaceableItem` | [L2613](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2613) |
| `Module.FindBuffBySpellID` | [L2645](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2645) |
| `Module.TryProcessGroundAuraLearner` | [L2811](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2811) |
| `Module.OnGroundPlaceableCastSucceeded` | [L2866](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2866) |
| `Module.ItemGrantsWellFed` | [L2901](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2901) |
| `Module.FindWellFedBuff` | [L2943](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L2943) |
| `Module.FindBuffForItem` | [L3060](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3060) |
| `Module.GetWeaponEnchantTargetRule` | [L3433](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3433) |
| `Module.GetConsumableDescription` | [L3468](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3468) |
| `Module.IsWeaponEnchantItem` | [L3499](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3499) |
| `Module.CanEnchantApplyToSlot` | [L3546](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3546) |
| `Module.GetWeaponEnchantSlot` | [L3616](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3616) |
| `Module.FindPreferredBagSlot` | [L3855](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3855) |
| `Module.GetWeaponEnchantSlotWithLowestCharges` | [L3900](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3900) |
| `Module.GetBagSlotWithLowestStack` | [L3904](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L3904) |
| `Module.IsItemEligible` | [L4055](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4055) |
| `Module.GetFirstEligibleItem` | [L4061](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4061) |
| `Module.GetEligibleRegularChronoboonItemID` | [L4087](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4087) |
| `Module.GetChronoboonModifierOverrideChronoID` | [L4101](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4101) |
| `Module.RefreshConsumablesUsability` | [L4116](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4116) |
| `Module.RebindPreferredUseSlot` | [L4295](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4295) |
| `Module.ApplyConsumablesChronoboonModifierVisual` | [L4396](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4396) |
| `Module.ApplyChronoboonModifierLayer` | [L4445](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4445) |
| `Module.ClearChronoboonModifierLayer` | [L4480](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4480) |
| `Module.CheckWispLockState` | [L4500](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4500) |
| `Module.UseNextConsumable` | [L4577](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4577) |
| `Module.UpdateWispLockCooldown` | [L4786](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4786) |
| `Module.SetupRightClickConfig` | [L4837](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4837) |
| `falsebtn.UpdateTextCount` | [L4974](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L4974) |
| `Module.RefreshAuraTimerOverlay` | [L5144](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5144) |
| `Module.UpdateBuffCooldown` | [L5158](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5158) |
| `Module.ApplyPendingChanges` | [L5167](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5167) |
| `Module.UpdateButtonState` | [L5190](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5190) |
| `Module.Register` | [L5500](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5500) |
| `Module.CreateButton` | [L5528](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5528) |
| `truebtn.UpdateUsable` | [L5553](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5553) |
| `btn.SetActionbtn.SetAction` | [L5575](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5575) |
| `btn.ClearActionbtn.ClearAction` | [L5587](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5587) |
| `btn.UpdateTexturebtn.UpdateTexture` | [L5598](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5598) |
| `btn.FullRefreshbtn.FullRefresh` | [L5650](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5650) |
| `btn.UpdateAppearancebtn.UpdateAppearance` | [L5706](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5706) |
| `btn.UpdateTextCountbtn.UpdateTextCount` | [L5758](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5758) |
| `btn.UpdateCooldownbtn.UpdateCooldown` | [L5774](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5774) |
| `Module.SetupClickHandling` | [L5813](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5813) |
| `Module.SetupTooltip` | [L5993](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L5993) |
| `Module.ShowTooltip` | [L6054](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6054) |
| `Module.RefreshTooltip` | [L6263](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6263) |
| `Module.UpdateWeaponEnchantButton` | [L6275](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6275) |
| `Module.RunPostLoginConsumablesRefresh` | [L6309](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6309) |
| `Module.SeedConsumableAuraWatchSig` | [L6379](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6379) |
| `Module.RegisterEvents` | [L6385](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6385) |
| `Module._BuffWatchNeeded` | [L6462](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6462) |
| `Module._StopBuffCheckTicker` | [L6480](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6480) |
| `Module._StartBuffCheckTicker` | [L6487](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6487) |
| `Module._SyncBuffCheckTicker` | [L6494](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6494) |
| `Module.ForceUpdate` | [L6906](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6906) |
| `Module.GetButton` | [L6912](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6912) |
| `Module.UpdateKeybindings` | [L6926](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6926) |
| `Module.ClearKeybindings` | [L6955](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6955) |
| `FluxNCConsumables_OpenConfig` | [L6965](../../ExtraButtonSystem/NonCombatGrid/Buttons/Consumables.lua#L6965) |

### ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Config.ShowDragGhost` | [L72](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L72) |
| `Config.HideDragGhost` | [L96](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L96) |
| `Timer.After` | [L107](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L107) |
| `host.onStructureChanged` | [L162](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L162) |
| `endhost.onDataChanged` | [L171](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L171) |
| `frame.RefreshRestockControls` | [L463](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L463) |
| `Config.ShowChronoboonRestockEdit` | [L512](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L512) |
| `Config.ShowIconTooltip` | [L583](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L583) |
| `Config.RefreshUI` | [L760](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L760) |
| `Config.UpdateIconCooldown` | [L791](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L791) |
| `Config.UpdateAllCooldowns` | [L797](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L797) |
| `Config.UpdateThresholdDisplay` | [L804](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L804) |
| `Config.ApplyThresholdChange` | [L825](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L825) |
| `Config.UpdateAllItemCounts` | [L854](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L854) |
| `Config.HandleItemDrop` | [L865](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L865) |
| `Config.AddItem` | [L875](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L875) |
| `Config.PromptNewPreset` | [L909](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L909) |
| `Config.ConfirmDeletePreset` | [L969](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L969) |
| `Config.Show` | [L1014](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1014) |
| `Config.ShowChronoboonRestockFlyout` | [L1065](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1065) |
| `Config.Hide` | [L1109](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1109) |
| `Config.Toggle` | [L1135](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1135) |
| `Config.IsShown` | [L1147](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1147) |
| `Config.StartUpdateTicker` | [L1156](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1156) |
| `Config.StopUpdateTicker` | [L1186](../../ExtraButtonSystem/NonCombatGrid/Buttons/ConsumablesConfig.lua#L1186) |

### ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.GetRecuperateSpellId` | [L109](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L109) |
| `Module.HasRecuperate` | [L145](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L145) |
| `Module.GetPreferRecuperate` | [L150](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L150) |
| `ns.QueryOwnedRecuperatePreference` | [L161](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L161) |
| `Module.SetPreferRecuperate` | [L172](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L172) |
| `Module.ToggleRecuperate` | [L189](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L189) |
| `Module.Create` | [L468](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L468) |
| `Module.Update` | [L498](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L498) |
| `Module.UpdateKeybinding` | [L529](../../ExtraButtonSystem/NonCombatGrid/Buttons/Food.lua#L529) |

### ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Timer.After` | [L197](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L197) |
| `Module.GetHearthItemId` | [L326](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L326) |
| `Module.IsCharacterSpecific` | [L468](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L468) |
| `Module.GetTeleportItems` | [L481](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L481) |
| `Module.HasTeleportItems` | [L594](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L594) |
| `Module.GetTeleportItemCount` | [L606](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L606) |
| `Module.InvalidateTeleportCache` | [L612](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L612) |
| `Module.LockToItem` | [L705](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L705) |
| `Module.OnTeleportItemPickedFromFlyout` | [L731](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L731) |
| `Module.Unlock` | [L746](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L746) |
| `Module.IsLocked` | [L775](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L775) |
| `Module.GetLockedItem` | [L780](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L780) |
| `Module.UpdateLockedState` | [L785](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L785) |
| `Module.IsItemEquipped` | [L867](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L867) |
| `Module.HandleEquipmentClick` | [L887](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L887) |
| `Module.OnEquipmentChanged` | [L915](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L915) |
| `Module.BuildTeleportFlyoutActions` | [L942](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L942) |
| `Module.HasTeleportItemFlyout` | [L968](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L968) |
| `Module.ShowTeleportFlyout` | [L974](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L974) |
| `Module.RefreshFlyoutIfOpen` | [L1009](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1009) |
| `Module.RegisterForFavorites` | [L1045](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1045) |
| `Module.BuildModifierActions` | [L1082](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1082) |
| `Module.BuildTeleportMacro` | [L1119](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1119) |
| `Module.GetBestTeleportItem` | [L1248](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1248) |
| `Module.SyncTeleportItemOverlays` | [L1364](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1364) |
| `Module.UpdateHotkeyText` | [L1405](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1405) |
| `Module.UpdateHearthKeybinding` | [L1413](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1413) |
| `Module.ClearHearthKeybinding` | [L1433](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1433) |
| `Module.Register` | [L1447](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1447) |
| `btn.UpdateUsable` | [L1526](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1526) |
| `Module.RefreshButtonMode` | [L1590](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1590) |
| `Module.CreateButton` | [L1635](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1635) |
| `Module.SetupMiddleClickToyBox` | [L1738](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1738) |
| `Module.SetupRightClickClassic` | [L1757](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1757) |
| `Module.UpdateClassicHearthstone` | [L1777](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1777) |
| `Module.SetupRightClick` | [L1838](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1838) |
| `Module.SetupPreClick` | [L1858](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1858) |
| `Module.Update` | [L1918](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1918) |
| `Module.UpdateTeleportLayout` | [L1983](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L1983) |
| `Module.SetupTooltip` | [L2499](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2499) |
| `Module.RefreshTooltip` | [L2571](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2571) |
| `Module.UpdateTeleportIcon` | [L2578](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2578) |
| `Module.SetupIconProtection` | [L2653](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2653) |
| `btn.WIcon.SetTexturebtn.WIcon.SetTexture` | [L2662](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L2662) |
| `Module.OnFlyoutButtonClick` | [L3094](../../ExtraButtonSystem/NonCombatGrid/Buttons/Hearthstone.lua#L3094) |

### ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Timer.After` | [L115](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L115) |
| `Module.InvalidateCollectedMountCache` | [L455](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L455) |
| `Module.HasAnyMount` | [L464](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L464) |
| `Module.HasAnyMountInBags` | [L587](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L587) |
| `Module.InvalidateRidingSkillCache` | [L674](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L674) |
| `Module.HasRidingSkill` | [L680](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L680) |
| `Module.HasAnyVendorMount` | [L881](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L881) |
| `Module.GetBestVendorMount` | [L901](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L901) |
| `Module.GetMountConfig` | [L933](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L933) |
| `Module.GetGroundMount` | [L1021](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1021) |
| `Module.GetFlyingMount` | [L1030](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1030) |
| `Module.GetMode` | [L1043](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1043) |
| `Module.SetMode` | [L1071](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1071) |
| `Module.ToggleMode` | [L1111](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1111) |
| `Module.LockToMount` | [L1240](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1240) |
| `Module.Unlock` | [L1262](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1262) |
| `Module.IsLocked` | [L1297](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1297) |
| `Module.GetLockedMount` | [L1302](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1302) |
| `Module.UpdateLockedState` | [L1307](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1307) |
| `Module.GetMountForCurrentModifiers` | [L1381](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1381) |
| `Module.CastSmartMount` | [L1504](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1504) |
| `Module.BuildSmartMountMacro` | [L1526](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1526) |
| `Module.HasBrutosaur` | [L1599](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1599) |
| `Module.HasYak` | [L1605](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1605) |
| `Module.GetBrutosaur` | [L1612](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1612) |
| `Module.GetYak` | [L1618](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1618) |
| `Module.BuildVendorMountMacro` | [L1626](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1626) |
| `Module.GetCurrentMacro` | [L1654](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1654) |
| `Module.CanDisplayMountButton` | [L1734](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1734) |
| `Module.Register` | [L1878](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L1878) |
| `Module.CreateButton` | [L2002](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2002) |
| `falsebtn.UpdateUsable` | [L2050](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2050) |
| `Module.UpdateHotkeyText` | [L2161](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2161) |
| `Module.UpdateMountKeybinding` | [L2169](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2169) |
| `Module.ClearMountKeybinding` | [L2196](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2196) |
| `Module.SetupRightClick` | [L2205](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2205) |
| `Module.SetupMiddleClick` | [L2235](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2235) |
| `Module.SetupPreClick` | [L2260](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2260) |
| `Module.SetupTooltip` | [L2895](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2895) |
| `Module.RefreshTooltip` | [L2934](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2934) |
| `Module.GetCurrentScope` | [L2945](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2945) |
| `Module.UpdateButtonScope` | [L2961](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L2961) |
| `Module.GetOppositeMountModeIconForBindingGhost` | [L3053](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3053) |
| `Module.UpdateTexture` | [L3062](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3062) |
| `Module.Update` | [L3137](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L3137) |
| `Module.GetMountItemId` | [L4178](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4178) |
| `Module.GetBagMountItems` | [L4186](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4186) |
| `Module.BuildMountItemFlyoutActions` | [L4193](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4193) |
| `Module.OnMountPickedFromFlyout` | [L4200](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4200) |
| `Module.ShowMountItemFlyout` | [L4206](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4206) |
| `Module.RefreshFlyoutIfOpen` | [L4212](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4212) |
| `Module.RegisterForFavorites` | [L4218](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4218) |
| `Module.GetBagMountItemsSet` | [L4231](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4231) |
| `Module.GetBestAvailableMount` | [L4238](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4238) |
| `Module.GetAvailableFavorites` | [L4245](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4245) |
| `Module.GetFavoriteMount` | [L4252](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4252) |
| `Module.BuildModifierActions` | [L4278](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4278) |
| `Module.BuildBagMountMacro` | [L4336](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4336) |
| `btn.WIcon.SetTexturebtn.WIcon.SetTexture` | [L4469](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4469) |
| `Module.UpdateJournalMountIcon` | [L4521](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4521) |
| `Module.UpdateBagMountIcon` | [L4541](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4541) |
| `Module.SetupBagMountButton` | [L4661](../../ExtraButtonSystem/NonCombatGrid/Buttons/Mount.lua#L4661) |

### ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Coll.HasMountJournalAPI` | [L48](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L48) |
| `Coll.HasCompanionAPI` | [L55](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L55) |
| `Coll.UsesForeverMounts` | [L59](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L59) |
| `Coll.HasMountUI` | [L67](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L67) |
| `Coll.InvalidateCollectedMountMap` | [L80](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L80) |
| `Coll.GetForeverMount` | [L131](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L131) |
| `Coll.GetFirstUsableForeverMount` | [L137](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L137) |
| `Coll.GetCollectedMountByName` | [L170](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L170) |
| `Coll.HasAnyVendorMount` | [L205](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L205) |
| `Coll.HasBrutosaur` | [L209](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L209) |
| `Coll.HasYak` | [L213](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L213) |
| `Coll.GetBestVendorMount` | [L217](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L217) |
| `Coll.GetBrutosaur` | [L227](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L227) |
| `Coll.GetYak` | [L231](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountCollection.lua#L231) |

### ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Items.InvalidateCache` | [L452](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L452) |
| `Items.InvalidateCacheForSettle` | [L473](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L473) |
| `Items.InvalidateFavoriteMap` | [L495](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L495) |
| `Items.RebuildFavoriteMap` | [L500](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L500) |
| `Items.GetBagMountItems` | [L521](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L521) |
| `Items.GetBagMountItemsSet` | [L594](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L594) |
| `Items.GetBestAvailableMount` | [L609](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L609) |
| `Items.GetAvailableFavorites` | [L625](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L625) |
| `Items.GetBindingFavoriteMounts` | [L649](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L649) |
| `Items.IsMountFlying` | [L675](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L675) |
| `Items.IsFlyableHere` | [L679](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L679) |
| `Items.IsTemporarilyDisabledMount` | [L683](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L683) |
| `Items.GetFavoriteMount` | [L687](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L687) |
| `Items.GetMountItemId` | [L701](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L701) |
| `Items.BuildMountItemFlyoutActions` | [L713](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L713) |
| `Items.HasMountItemFlyout` | [L724](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L724) |
| `Items.OnMountPickedFromFlyout` | [L729](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L729) |
| `Items.ShowMountItemFlyout` | [L746](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L746) |
| `Items.RefreshFlyoutIfOpen` | [L771](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L771) |
| `Items.HasAnyMountInBags` | [L806](../../ExtraButtonSystem/NonCombatGrid/Buttons/MountItems.lua#L806) |

### ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Timer.After` | [L154](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L154) |
| `Module.GetVendorOptionReagentSummary` | [L428](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L428) |
| `Module.GetKnownTeleportSpells` | [L571](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L571) |
| `Module.GetKnownPortalSpells` | [L612](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L612) |
| `Module.HasAnyTeleportSpell` | [L651](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L651) |
| `Module.HasAnyPortalSpell` | [L657](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L657) |
| `Module.HasAnyTeleportOrPortalSpell` | [L663](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L663) |
| `Module.InvalidateCache` | [L677](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L677) |
| `Module.GetFirstKnownSpell` | [L686](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L686) |
| `Module.GetMode` | [L705](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L705) |
| `Module.SetMode` | [L730](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L730) |
| `Module.ToggleMode` | [L757](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L757) |
| `Module.ClearCheckedVisual` | [L809](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L809) |
| `Module.ClearCheckedVisualNow` | [L845](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L845) |
| `Module.RefreshFlyoutIfOpen` | [L878](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L878) |
| `Module.LockToSpell` | [L916](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L916) |
| `Module.Unlock` | [L956](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L956) |
| `Module.IsLocked` | [L1005](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1005) |
| `Module.UpdateLockedState` | [L1010](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1010) |
| `Module.BuildReagentActions` | [L1110](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1110) |
| `Module.GetRestockTarget` | [L1157](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1157) |
| `Module.SetRestockTarget` | [L1173](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1173) |
| `Module.UpdateReagentButtonDisplay` | [L1191](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1191) |
| `Module.UpdateReagentButtonCountText` | [L1213](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1213) |
| `Module.ShowReagentButtonCount` | [L1232](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1232) |
| `Module.BuildFlyoutActions` | [L1246](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1246) |
| `Module.CountVisibleTeleportDestinations` | [L1295](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1295) |
| `Module.HasTeleportFlyout` | [L1308](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1308) |
| `Module.SyncFlyoutEngine` | [L1358](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1358) |
| `Module.ShowFlyout` | [L1388](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1388) |
| `Module.HookFlyoutButtons` | [L1428](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1428) |
| `Module.BuildConditionalCastLine` | [L1476](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1476) |
| `Module.BuildFlyoutMacro` | [L1529](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1529) |
| `Module.Register` | [L1568](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1568) |
| `Module.EnsureButtonForBindingMode` | [L1594](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1594) |
| `Module.CreateButton` | [L1607](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1607) |
| `btn.UpdateUsable` | [L1718](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1718) |
| `endendbtn.UpdateTextCount` | [L1745](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1745) |
| `Module.ApplyMacro` | [L1789](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1789) |
| `Module.SetupIconProtection` | [L1827](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1827) |
| `btn.WIcon.SetTexturebtn.WIcon.SetTexture` | [L1836](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1836) |
| `icon.SetTextureicon.SetTexture` | [L1856](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1856) |
| `Module.GetRightClickReagentItemID` | [L1875](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1875) |
| `Module.SetupClickHandlers` | [L1893](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1893) |
| `Module.SetupMiddleClick` | [L1966](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1966) |
| `Module.SetupRightClick` | [L1970](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1970) |
| `Module.SetupPreClick` | [L1975](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L1975) |
| `Module.SetupTooltip` | [L2090](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2090) |
| `Module.ShowTooltip` | [L2148](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2148) |
| `Module.RefreshTooltip` | [L2286](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2286) |
| `Module.GetSpellForModifier` | [L2299](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2299) |
| `Module.GetOppositeModeDisplaySpell` | [L2387](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2387) |
| `Module.UpdateIcon` | [L2523](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2523) |
| `Module.UpdateTexture` | [L2581](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2581) |
| `Module.UpdateFlyoutArrow` | [L2641](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2641) |
| `Module.Update` | [L2661](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2661) |
| `Module.UpdateTeleportKeybinding` | [L2801](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2801) |
| `Module.ClearTeleportKeybinding` | [L2834](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2834) |
| `Module.UpdateHotkeyText` | [L2844](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L2844) |
| `Module.IsTeleportOrPortalSpell` | [L3105](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L3105) |
| `Module.RefreshReagentCounts` | [L3144](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L3144) |
| `Module.RefreshAllReagentDisplays` | [L3166](../../ExtraButtonSystem/NonCombatGrid/Buttons/TeleportPortal.lua#L3166) |

### ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Module.Create` | [L144](../../ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua#L144) |
| `Module.UpdateKeybinding` | [L171](../../ExtraButtonSystem/NonCombatGrid/Buttons/Water.lua#L171) |

### ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `frame:UpdateDisplay` | [L680](../../ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua#L680) |
| `UnregisterListenerFluxHearthConfig.IsHearthstoneToy` | [L772](../../ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua#L772) |
| `SlashCmdList.FLUXHEARTH` | [L822](../../ExtraButtonSystem/NonCombatGrid/FluxSmartHearthConfig.lua#L822) |

### ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Timer.After` | [L102](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L102) |
| `Config.RegisterListener` | [L403](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L403) |
| `Config.UnregisterListener` | [L408](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L408) |
| `Config.IsUsingCharacterSpecific` | [L421](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L421) |
| `Config.GetMountMode` | [L428](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L428) |
| `Config.SetMountMode` | [L435](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L435) |
| `Config.GetCurrentMountConfig` | [L443](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L443) |
| `Config.GetForeverMountAssignment` | [L456](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L456) |
| `Config.ToggleCharacterSpecific` | [L483](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L483) |
| `Config.SaveMountConfig` | [L520](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L520) |
| `Config.GetGroundMount` | [L545](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L545) |
| `Config.GetFlyingMount` | [L550](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L550) |
| `Config.GetGroundMultiMount` | [L555](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L555) |
| `Config.GetFlyingMultiMount` | [L561](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L561) |
| `Config.GetMultiMount` | [L567](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L567) |
| `Config.GetUtilityMount` | [L576](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L576) |
| `Config.GetSmartMount` | [L580](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L580) |
| `Config.GetVendorMount` | [L593](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L593) |
| `Config.GetVendorMountTexture` | [L607](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L607) |
| `Config.HasAnyVendorMount` | [L619](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L619) |
| `Config.GetMountIconTexture` | [L627](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L627) |
| `Config.OpenMountJournal` | [L699](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L699) |
| `Config.CreateMountConfigUI` | [L723](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L723) |
| `configFrame:UpdateDisplay` | [L1001](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L1001) |
| `Config.DebugPrint` | [L1202](../../ExtraButtonSystem/NonCombatGrid/FluxSmartMountConfig.lua#L1202) |

### ExtraButtonSystem/NonCombatGrid/Grid.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Grid.New` | [L36](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L36) |
| `grid:CreateButton` | [L87](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L87) |
| `btn:SetPlaceholder` | [L151](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L151) |
| `btn:ClearPlaceholder` | [L174](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L174) |
| `btn:SetLocked` | [L189](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L189) |
| `btn:SetCount` | [L201](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L201) |
| `btn:ShowTooltip` | [L248](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L248) |
| `btn:OnEnter` | [L255](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L255) |
| `btn:OnLeave` | [L264](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L264) |
| `btn:FullRefresh` | [L272](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L272) |
| `btn:Show` | [L286](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L286) |
| `btn:Hide` | [L290](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L290) |
| `returnnilendendgrid.SetButtonColumnPriority` | [L309](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L309) |
| `endendgrid.SetButtonOrder` | [L316](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L316) |
| `grid:ComputeDynamicPriorities` | [L378](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L378) |
| `grid:ConsolidateColumns` | [L493](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L493) |
| `grid:BeginLayout` | [L620](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L620) |
| `grid:EndLayout` | [L624](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L624) |
| `grid:ScheduleRelayout` | [L632](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L632) |
| `grid:Relayout` | [L678](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L678) |
| `grid:Relayout` | [L854](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L854) |
| `grid:RefreshAllModules` | [L863](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L863) |
| `grid:Show` | [L881](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L881) |
| `grid:Hide` | [L882](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L882) |
| `FluxNonCombatGrid_ApplyAppearanceAccent` | [L888](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L888) |
| `Grid.RefreshAfterVisibilityChange` | [L911](../../ExtraButtonSystem/NonCombatGrid/Grid.lua#L911) |

### ExtraButtonSystem/NonCombatGrid/GridInit.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `API.UpdateAnchor` | [L57](../../ExtraButtonSystem/NonCombatGrid/GridInit.lua#L57) |
| `API_G.FluxNonCombatGrid_ApplyScreenBottomAnchor` | [L175](../../ExtraButtonSystem/NonCombatGrid/GridInit.lua#L175) |

### ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Assign.GetOutfitInfo` | [L12](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L12) |
| `Assign.PickupOutfit` | [L17](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L17) |
| `Assign.GetOutfitIDForSpell` | [L22](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L22) |
| `Assign.IsOutfitActive` | [L30](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L30) |
| `Assign.GetMaxSlots` | [L52](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L52) |
| `Assign.GetSlots` | [L56](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L56) |
| `Assign.NormalizeModKey` | [L61](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L61) |
| `Assign.GetCurrentModKey` | [L78](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L78) |
| `Assign.ParseCursor` | [L206](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L206) |
| `Assign.HasAssignableCursor` | [L337](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L337) |
| `Assign.Assign` | [L351](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L351) |
| `Assign.AssignFromCursor` | [L373](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L373) |
| `Assign.ClearSlot` | [L385](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L385) |
| `Assign.ClearModifier` | [L395](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L395) |
| `Assign.SlotHasAssignment` | [L409](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L409) |
| `Assign.GetMirrorPrefOrder` | [L434](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L434) |
| `Assign.ResolveNomodEntry` | [L439](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L439) |
| `Assign.GetPreferredEntry` | [L458](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L458) |
| `Assign.MigrateLegacySpellBookSnapshot` | [L510](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L510) |
| `Assign.CaptureSnapshot` | [L546](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L546) |
| `Assign.MatchesSnapshot` | [L553](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L553) |
| `Assign.ApplySnapshot` | [L598](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L598) |
| `Assign.GetBaseSpellID` | [L657](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L657) |
| `Assign.FormatAssignmentTierLabel` | [L682](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L682) |
| `Assign.GetSpellAssignment` | [L704](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L704) |
| `Assign.GetStripImplicitMapKeyForSpell` | [L732](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L732) |
| `Assign.GetAllStripImplicitBindings` | [L816](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L816) |
| `Assign.InvalidateStripImplicitCache` | [L825](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L825) |
| `_G.FluxNCUtilitySlots_GetBaseSpellID` | [L843](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L843) |
| `_G.FluxNCUtilitySlots_GetSpellAssignment` | [L846](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L846) |
| `_G.FluxNCUtilitySlots_FormatAssignmentTierLabel` | [L849](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L849) |
| `_G.FluxNCUtilitySlots_GetAllStripImplicitBindings` | [L852](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L852) |
| `_G.FluxNCUtilitySlots_GetStripImplicitMapKeyForSpell` | [L855](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L855) |
| `_G.FluxNCUtilitySlots_CaptureSnapshot` | [L866](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L866) |
| `_G.FluxNCUtilitySlots_MatchesSnapshot` | [L870](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L870) |
| `_G.FluxNCUtilitySlots_ApplySnapshot` | [L874](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Assign.lua#L874) |

### ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Manager.GetGrid` | [L31](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L31) |
| `Manager.OnNonCombatGridReady` | [L43](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L43) |
| `Manager.BuildMacroText` | [L192](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L192) |
| `Manager.UpdateHotkeys` | [L604](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L604) |
| `Manager.UpdateButton` | [L711](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L711) |
| `btn.UpdateChecked` | [L881](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L881) |
| `Manager.EnsureButtons` | [L887](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L887) |
| `Manager.ShouldShowEmptySlots` | [L974](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L974) |
| `Manager.UpdateVisibility` | [L985](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L985) |
| `Manager._DoUpdateAllSlots` | [L1018](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1018) |
| `Manager.UpdateAllSlots` | [L1072](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1072) |
| `Manager.RefreshProfessions` | [L1087](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1087) |
| `Manager.UpdateBindings` | [L1124](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1124) |
| `ManagerA.OnSlotsChanged` | [L1445](../../ExtraButtonSystem/NonCombatGrid/UtilitySlots/Manager.lua#L1445) |

### ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `GridUI.IsRightClick` | [L98](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L98) |
| `GridUI.GetCursorItemID` | [L102](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L102) |
| `GridUI.IsChargeItem` | [L160](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L160) |
| `GridUI.GetChargeAwareCount` | [L164](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L164) |
| `GridUI.GetChargeAwareBankCount` | [L182](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L182) |
| `GridUI.FormatCellMainLine` | [L217](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L217) |
| `GridUI.FormatCellBankLine` | [L230](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L230) |
| `GridUI.FormatCellCountLines` | [L238](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L238) |
| `GridUI.FormatCellCountText` | [L243](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L243) |
| `GridUI.FormatTierCellCountLines` | [L251](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L251) |
| `GridUI.FormatTierCellCountText` | [L255](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L255) |
| `GridUI.ConfigureCellCountString` | [L290](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L290) |
| `GridUI.ConfigureCellBankCountString` | [L300](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L300) |
| `GridUI.SetCellCountLabelsVisible` | [L333](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L333) |
| `GridUI.FitCellCountDisplay` | [L354](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L354) |
| `GridUI.ApplyCellCountDisplay` | [L406](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L406) |
| `GridUI.LayoutFlowGrid` | [L410](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L410) |
| `GridUI.LayoutGrid` | [L442](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L442) |
| `GridUI.RelayoutSection` | [L446](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L446) |
| `GridUI.ClearSectionCells` | [L484](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L484) |
| `GridUI.BindDropBoxHandlers` | [L494](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L494) |
| `GridUI.CreateSection` | [L549](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L549) |
| `GridUI.SetBoxItems` | [L574](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L574) |
| `GridUI.LayoutSectionAt` | [L592](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L592) |
| `GridUI.AttachCooldownOverlay` | [L670](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L670) |
| `GridUI.UpdateCellCooldown` | [L689](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L689) |
| `GridUI.CreateCellEditBox` | [L776](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L776) |
| `GridUI.SetupCellChrome` | [L790](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L790) |
| `GridUI.RefreshConsumableCell` | [L891](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L891) |
| `GridUI.CreateConsumableCell` | [L930](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L930) |
| `GridUI.RebuildConfigHost` | [L1247](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L1247) |
| `GridUI.RefreshAllCells` | [L1323](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L1323) |
| `GridUI.UpdateAllCooldowns` | [L1339](../../ExtraButtonSystem/Shared/FluxConsumablesGridUI.lua#L1339) |

### ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `EBV.ClientHasAssistedCombat` | [L101](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L101) |
| `EBV.GetOrderedIds` | [L109](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L109) |
| `EBV.GetOptionsIds` | [L129](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L129) |
| `EBV.GetBindingForce` | [L141](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L141) |
| `EBV.PlayerUsesMana` | [L146](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L146) |
| `EBV.ClientHasAmmoSlot` | [L167](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L167) |
| `EBV.GetRawMode` | [L193](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L193) |
| `EBV.SetRawMode` | [L209](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L209) |
| `EBV.GetEffectiveMode` | [L219](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L219) |
| `EBV.QuickGate` | [L236](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L236) |
| `EBV.Apply` | [L270](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L270) |
| `EBV.ApplyConsumables` | [L278](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L278) |
| `EBV.ModeDisplayName` | [L292](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L292) |
| `EBV.GetOptionsModeHelpLine` | [L387](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L387) |
| `EBV.GetOptionsTooltipNote` | [L396](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L396) |
| `EBV.Cycle` | [L403](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L403) |
| `EBV._RegisterOptionPanelWidget` | [L423](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L423) |
| `EBV._UnregisterOptionPanelWidget` | [L429](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L429) |
| `EBV._ClearOptionPanelWidgets` | [L435](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L435) |
| `EBV.RefreshOptionPanelRows` | [L442](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L442) |
| `EBV.ResetToDefaults` | [L460](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L460) |
| `EBV.RequestLayoutNow` | [L568](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L568) |
| `EBV.SetSlotShown` | [L635](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L635) |
| `EBV.NotifyChanged` | [L649](../../ExtraButtonSystem/Shared/FluxExtraButtonVisibility.lua#L649) |

### ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `NFO.EnsureDB` | [L89](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L89) |
| `NFO.GetDB` | [L118](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L118) |
| `NFO.ResetFlyoutLayoutToDefault` | [L124](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L124) |
| `NFO.ApplyClassTeleportSpells` | [L244](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L244) |
| `NFO.ApplyTeleportItemActions` | [L256](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L256) |
| `NFO.ApplyMountItemActions` | [L267](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L267) |
| `NFO.NotifyChanged` | [L299](../../ExtraButtonSystem/Shared/FluxNCFlyoutOptions.lua#L299) |

### ExtraButtonSystem/Shared/FluxTooltipGuard.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Guard.Block` | [L37](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L37) |
| `Guard.Unblock` | [L52](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L52) |
| `Guard.BlockUntilHide` | [L64](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L64) |
| `Guard.GetIsolatedTooltip` | [L77](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L77) |
| `Guard.GetIsolatedTooltipIfExists` | [L86](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L86) |
| `Guard.GetTipForButton` | [L91](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L91) |
| `Guard.HideForButton` | [L98](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L98) |
| `Guard.IsOwnedByWidget` | [L110](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L110) |
| `Guard.FillBlizzardItem` | [L164](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L164) |
| `Guard.FillBlizzardSpell` | [L207](../../ExtraButtonSystem/Shared/FluxTooltipGuard.lua#L207) |

### ExtraButtonSystem/Shared/HotkeyUtil.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `HotkeyUtil.SetText` | [L63](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L63) |
| `HotkeyUtil.SetRange` | [L69](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L69) |
| `HotkeyUtil.GetFormattedKeyFromKey` | [L168](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L168) |
| `HotkeyUtil.GetBindingKeyText` | [L238](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L238) |
| `HotkeyUtil.UpdateHotkeyText` | [L253](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L253) |
| `HotkeyUtil.UpdateHotkeyTextMultiple` | [L295](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L295) |
| `HotkeyUtil.AddTooltipBinding` | [L316](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L316) |
| `HotkeyUtil.AddTooltipBindings` | [L326](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L326) |
| `HotkeyUtil.RefreshAfterBindingChange` | [L359](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L359) |
| `HotkeyUtil.FlushAfterBulkBindings` | [L393](../../ExtraButtonSystem/Shared/HotkeyUtil.lua#L393) |

### ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `TM.GetTrinketInfo` | [L118](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L118) |
| `TM.FindTrinketInBags` | [L172](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L172) |
| `TM.IsPlayerReallyDead` | [L224](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L224) |
| `TM.HideTrinketTooltip` | [L235](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L235) |
| `TM.SlotWidget` | [L251](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L251) |
| `TM.GetVisibleSlotWidget` | [L256](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L256) |
| `TM.RefreshArrowLayersOnBorder` | [L350](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L350) |
| `TM.ApplyHorizontalSqueeze` | [L369](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L369) |
| `TM.CreateGrid` | [L495](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L495) |
| `TM.WidgetForTrinketBind` | [L690](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L690) |
| `TM.SyncKeybindPushWatch` | [L839](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L839) |
| `TM.HookTrinketClickScripts` | [L957](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L957) |
| `TM.SyncEquippedFace` | [L991](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L991) |
| `TM.CreateTrinketButton` | [L1022](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1022) |
| `btn.UpdateUsable` | [L1110](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1110) |
| `endbtn.UpdateEquipped` | [L1114](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1114) |
| `btn.Widget.UpdateTooltip` | [L1123](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1123) |
| `button.UpdateUsable` | [L1214](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1214) |
| `endbutton.UpdateEquipped` | [L1217](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1217) |
| `TM.CreateFlyoutArrow` | [L1276](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1276) |
| `TM.UpdateArrowRotation` | [L1296](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1296) |
| `TM.UpdateArrowVisibility` | [L1310](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1310) |
| `TM.SetupButtonScripts` | [L1382](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1382) |
| `TM.OnTrinketClick` | [L1410](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1410) |
| `TM.ShowTrinketTooltip` | [L1432](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1432) |
| `TM.RestoreTrinketIconColor` | [L1465](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1465) |
| `TM.RestoreTrinketBorderColor` | [L1477](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1477) |
| `TM.HideEquippedGreenBorder` | [L1504](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1504) |
| `TM.EnsureUsabilityTextureRefs` | [L1525](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1525) |
| `TM.ApplyTrinketUsability` | [L1547](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1547) |
| `TM.ApplyMenuTrinketUsability` | [L1606](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1606) |
| `TM.UpdateTrinketButton` | [L1615](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1615) |
| `TM.UpdateTrinketCooldown` | [L1651](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1651) |
| `TM.UpdateAllTrinkets` | [L1685](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1685) |
| `TM.UpdateAllCooldowns` | [L1692](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1692) |
| `TM.UpdateAllUsability` | [L1700](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1700) |
| `TM.CreateMenuFrame` | [L1711](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1711) |
| `TM.ScanBagsForTrinkets` | [L1744](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1744) |
| `TM.SyncFlyoutEngine` | [L1872](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1872) |
| `TM.BuildMenu` | [L1940](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1940) |
| `TM.UpdateMenuButtonCooldown` | [L1965](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1965) |
| `TM.OnMenuTrinketClick` | [L1976](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L1976) |
| `TM.ShowMenuTrinketTooltip` | [L2009](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2009) |
| `TM.StartMenuMouseoverTimer` | [L2042](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2042) |
| `TM.QueueTrinketSwap` | [L2090](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2090) |
| `TM.ProcessCombatQueue` | [L2110](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2110) |
| `TM.EquipTrinket` | [L2126](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2126) |
| `TM.UpdateQueueVisuals` | [L2170](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2170) |
| `TM.UpdateKeybindings` | [L2179](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2179) |
| `TM.Show` | [L2306](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2306) |
| `TM.Hide` | [L2322](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2322) |
| `TM.Toggle` | [L2348](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2348) |
| `TM.HasEquippedTrinkets` | [L2365](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2365) |
| `TM.GetEquippedTrinketSlots` | [L2370](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2370) |
| `TM.GetTrinketVisibilityState` | [L2382](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2382) |
| `TM.UpdateTrinketVisibility` | [L2399](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2399) |
| `FluxTrinketMenu_ApplyAppearanceAccent` | [L2584](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenu.lua#L2584) |

### ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua

Owner: [12-extra-button-system.md](../12-extra-button-system.md).

| Declaration | Source |
|---|---|
| `Manager:UpdateAnchor` | [L73](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L73) |
| `Manager:UpdateStripAnchor` | [L134](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L134) |
| `Manager:GetFrame` | [L430](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L430) |
| `Manager:GetButtons` | [L434](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L434) |
| `Manager:Refresh` | [L438](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L438) |
| `Manager.UpdateKeybindings` | [L447](../../ExtraButtonSystem/TrinketMenu/FluxTrinketMenuManager.lua#L447) |

### FluxBorder.lua

Owner: [04-visual-system.md](../04-visual-system.md).

| Declaration | Source |
|---|---|
| `Border:GetBorderType` | [L46](../../FluxBorder.lua#L46) |
| `Border:GetBorderThickness` | [L52](../../FluxBorder.lua#L52) |
| `Border:IsUntintedAtlasAccent` | [L84](../../FluxBorder.lua#L84) |
| `Border:GetForeverClientChromeRGB` | [L89](../../FluxBorder.lua#L89) |
| `Border:GetForeverClientBackdropRGB` | [L97](../../FluxBorder.lua#L97) |
| `Border:GetDefaultAccentRGB` | [L106](../../FluxBorder.lua#L106) |
| `Border:GetDefaultBackdropRGB` | [L112](../../FluxBorder.lua#L112) |
| `Border:GetAccentColor` | [L124](../../FluxBorder.lua#L124) |
| `Border:RefreshAllAccentedFrames` | [L147](../../FluxBorder.lua#L147) |
| `Border:GetAccentMode` | [L163](../../FluxBorder.lua#L163) |
| `Border:GetThemedVertexRGB` | [L169](../../FluxBorder.lua#L169) |
| `Border:GetThemedBackdropFillRGB` | [L178](../../FluxBorder.lua#L178) |
| `Border:RefreshAppearanceDependents` | [L187](../../FluxBorder.lua#L187) |
| `FluxUI_RefreshAppearance` | [L250](../../FluxBorder.lua#L250) |
| `Border:CanUseAtlases` | [L281](../../FluxBorder.lua#L281) |
| `Border:GetJoinTracks` | [L333](../../FluxBorder.lua#L333) |
| `Border:GetSideTrackOffset` | [L347](../../FluxBorder.lua#L347) |
| `Border:RefreshPaintOwners` | [L420](../../FluxBorder.lua#L420) |
| `Border:RegisterPiece` | [L493](../../FluxBorder.lua#L493) |
| `Border:SetUntinted` | [L526](../../FluxBorder.lua#L526) |
| `Border:SetUnitColor` | [L538](../../FluxBorder.lua#L538) |
| `Border:RefreshBorderType` | [L548](../../FluxBorder.lua#L548) |
| `Border:RefreshAllBorderTypes` | [L572](../../FluxBorder.lua#L572) |
| `Border:GetBorderPreview` | [L593](../../FluxBorder.lua#L593) |
| `Border:GetBorderTypeChoices` | [L606](../../FluxBorder.lua#L606) |
| `Border:CreateTypeOption` | [L614](../../FluxBorder.lua#L614) |
| `Border:ApplyTo` | [L658](../../FluxBorder.lua#L658) |
| `Border:LayoutMeterPane` | [L821](../../FluxBorder.lua#L821) |
| `Border:SetPortraitAttachment` | [L875](../../FluxBorder.lua#L875) |
| `Border:RemoveFrom` | [L925](../../FluxBorder.lua#L925) |
| `Border:SetOverlayLayer` | [L953](../../FluxBorder.lua#L953) |
| `Border:PreparePortraitBackdrop` | [L962](../../FluxBorder.lua#L962) |
| `Border:SetBorderColor` | [L983](../../FluxBorder.lua#L983) |
| `Border:SetNativeUnitColor` | [L1003](../../FluxBorder.lua#L1003) |
| `Border:SetNativeUnitBackdrop` | [L1014](../../FluxBorder.lua#L1014) |
| `Border:SetBackdropColor` | [L1030](../../FluxBorder.lua#L1030) |
| `Border:SetBackdropAlpha` | [L1044](../../FluxBorder.lua#L1044) |
| `Border:SetClassColor` | [L1062](../../FluxBorder.lua#L1062) |
| `Border:HideBackground` | [L1088](../../FluxBorder.lua#L1088) |
| `Border:ShowBackground` | [L1098](../../FluxBorder.lua#L1098) |
| `Border:ApplyCircle` | [L1116](../../FluxBorder.lua#L1116) |
| `Border:RefreshClassColor` | [L1131](../../FluxBorder.lua#L1131) |

### FluxDefaultSettings.lua

Owner: [05-defaults-and-bindings.md](../05-defaults-and-bindings.md).

| Declaration | Source |
|---|---|
| `FluxDefaultSettings.RefreshConjureSharedBindingName` | [L29](../../FluxDefaultSettings.lua#L29) |
| `FluxDefaultSettings.GetMinUIScale` | [L433](../../FluxDefaultSettings.lua#L433) |
| `FluxDefaultSettings.IsUIScaleAtOrBelowMin` | [L438](../../FluxDefaultSettings.lua#L438) |
| `FluxUILayoutSqueeze.SetLastHorizontalSqueezeFactor` | [L456](../../FluxDefaultSettings.lua#L456) |
| `FluxUILayoutSqueeze.GetHorizontalSqueezeFactor` | [L466](../../FluxDefaultSettings.lua#L466) |
| `FluxUILayoutSqueeze.GetActionBarHorizontalSqueezeFactor` | [L474](../../FluxDefaultSettings.lua#L474) |
| `FluxUILayoutSqueeze.GetDependentsHorizontalSqueezeFactor` | [L481](../../FluxDefaultSettings.lua#L481) |
| `FluxUILayoutSqueeze.GetWidgetHorizontalSqueezeFactor` | [L486](../../FluxDefaultSettings.lua#L486) |
| `FluxUILayoutSqueeze.GetDynamicScaleTargets` | [L520](../../FluxDefaultSettings.lua#L520) |
| `FluxUILayoutSqueeze.GetDynamicScaleTargetsEmulated` | [L587](../../FluxDefaultSettings.lua#L587) |
| `FluxUILayoutSqueeze.GetDependentsHorizontalSqueezeFactorFromBarX` | [L652](../../FluxDefaultSettings.lua#L652) |
| `FluxUILayoutSqueeze.GetUnitFrameIndependentScaleTargets` | [L663](../../FluxDefaultSettings.lua#L663) |
| `FluxUILayoutSqueeze.ClampUnitFrameIndependentXSqueeze` | [L707](../../FluxDefaultSettings.lua#L707) |
| `FluxUILayoutSqueeze.ComputeEmulatedFullMainBarSqueezeFactors` | [L731](../../FluxDefaultSettings.lua#L731) |
| `FluxUILayoutSqueeze.GetEmulatedDependentCacheKey` | [L786](../../FluxDefaultSettings.lua#L786) |
| `FluxUILayoutSqueeze.InvalidateEmulatedDependentCache` | [L793](../../FluxDefaultSettings.lua#L793) |
| `FluxUILayoutSqueeze.GetCachedEmulatedDependentXFactorForUnitFrames` | [L799](../../FluxDefaultSettings.lua#L799) |
| `FluxUILayoutSqueeze.GetEffectiveEmulatedDependentXFactorForUnitFrames` | [L815](../../FluxDefaultSettings.lua#L815) |
| `FluxUILayoutSqueeze.ComputeHorizontalSqueezeFactor` | [L824](../../FluxDefaultSettings.lua#L824) |
| `FluxUILayoutSqueeze.ComputeVisibleContentWidth` | [L847](../../FluxDefaultSettings.lua#L847) |
| `FluxUILayoutSqueeze.ComputeHorizontalSqueezeFactorForRow` | [L854](../../FluxDefaultSettings.lua#L854) |
| `FluxUILayoutSqueeze.ComputeHorizontalSqueezeFactorForFrame` | [L878](../../FluxDefaultSettings.lua#L878) |
| `FluxUILayoutSqueeze.CanKeepGridAnchors` | [L923](../../FluxDefaultSettings.lua#L923) |
| `FluxUILayoutSqueeze.CanKeepGridPacking` | [L966](../../FluxDefaultSettings.lua#L966) |
| `FluxUILayoutSqueeze.NewGridPacking` | [L984](../../FluxDefaultSettings.lua#L984) |
| `FluxUILayoutSqueeze.NotifyLayoutDependents` | [L1019](../../FluxDefaultSettings.lua#L1019) |
| `FluxUILayoutSqueeze.EnsureDisplayRefreshHooks` | [L1133](../../FluxDefaultSettings.lua#L1133) |
| `FluxUILayoutSqueeze.RequestRefresh` | [L1149](../../FluxDefaultSettings.lua#L1149) |
| `FluxDefaultSettings.GetState` | [L1197](../../FluxDefaultSettings.lua#L1197) |
| `FluxDefaultSettings.ApplyNameplateScalarDefaults` | [L1371](../../FluxDefaultSettings.lua#L1371) |
| `FluxDefaultSettings.ApplyNameplateClassColorDefault` | [L1375](../../FluxDefaultSettings.lua#L1375) |
| `FluxDefaultSettings.ApplyNameplateNpcNameDefaults` | [L1379](../../FluxDefaultSettings.lua#L1379) |
| `FluxDefaultSettings.ApplyNameplateBitfieldDefaults` | [L1383](../../FluxDefaultSettings.lua#L1383) |
| `FluxDefaultSettings.ApplyNameplateDefaultsPack` | [L1387](../../FluxDefaultSettings.lua#L1387) |
| `FluxDefaultSettings.ScheduleNameplateDefaultsPack` | [L1391](../../FluxDefaultSettings.lua#L1391) |
| `FluxDefaultSettings.ApplySpecialCVarSettings` | [L1411](../../FluxDefaultSettings.lua#L1411) |
| `FluxDefaultSettings.ApplyRaidFrameSettings` | [L1448](../../FluxDefaultSettings.lua#L1448) |
| `FluxDefaultSettings.EnsureNameplateSizeMedium` | [L1453](../../FluxDefaultSettings.lua#L1453) |
| `FluxDefaultSettings.ScheduleRaidArenaFrameDefaultsPack` | [L1470](../../FluxDefaultSettings.lua#L1470) |
| `FluxDefaultSettings.ApplyRaidArenaFrameDefaultsPackNow` | [L1474](../../FluxDefaultSettings.lua#L1474) |
| `FluxDefaultSettings.ApplyRaidArenaFrameDefaultsPack` | [L1478](../../FluxDefaultSettings.lua#L1478) |
| `FluxDefaultSettings.ApplyInterfaceDefaultsPack` | [L1484](../../FluxDefaultSettings.lua#L1484) |
| `FluxDefaultSettings.ApplyStickyTargetingOff` | [L1492](../../FluxDefaultSettings.lua#L1492) |
| `FluxDefaultSettings.GetMaxCameraDistanceZoomFactor` | [L1523](../../FluxDefaultSettings.lua#L1523) |
| `FluxDefaultSettings.ApplyMaxCameraDistance` | [L1546](../../FluxDefaultSettings.lua#L1546) |
| `FluxDefaultSettings.ApplyControlsDefaultsPack` | [L1577](../../FluxDefaultSettings.lua#L1577) |
| `FluxDefaultSettings.ApplyChatSettings` | [L1657](../../FluxDefaultSettings.lua#L1657) |
| `FluxDefaultSettings.ApplySelfCastAndFocusCastDefaults` | [L1703](../../FluxDefaultSettings.lua#L1703) |
| `FluxDefaultSettings.ApplyCombatDefaultsPack` | [L1708](../../FluxDefaultSettings.lua#L1708) |
| `FluxDefaultSettings.ApplyActionBarDefaultsPack` | [L1836](../../FluxDefaultSettings.lua#L1836) |
| `FluxDefaultSettings.ShouldSuppressBindingRefresh` | [L1928](../../FluxDefaultSettings.lua#L1928) |
| `FluxDefaultSettings.FlushBindingRefreshAfterBulk` | [L1943](../../FluxDefaultSettings.lua#L1943) |
| `FluxDefaultSettings.SavePendingModifiedClicks` | [L2024](../../FluxDefaultSettings.lua#L2024) |
| `FluxDefaultSettings.ApplyKeybinds` | [L2075](../../FluxDefaultSettings.lua#L2075) |
| `FluxDefaultSettings.PrepareAccountBindingBootstrap` | [L2347](../../FluxDefaultSettings.lua#L2347) |
| `FluxDefaultSettings.EnsureDefaultFluxBindings` | [L2412](../../FluxDefaultSettings.lua#L2412) |
| `FluxDefaultSettings.ReassertSoftTargetEnemyFromDefaults` | [L2459](../../FluxDefaultSettings.lua#L2459) |
| `FluxDefaultSettings.ScheduleSoftTargetEnemyReassertFromDefaults` | [L2488](../../FluxDefaultSettings.lua#L2488) |
| `FluxDefaultSettings.SyncSettingsRegistryProxies` | [L2497](../../FluxDefaultSettings.lua#L2497) |
| `FluxDefaultSettings.ApplyCharacterFirstLogin` | [L2533](../../FluxDefaultSettings.lua#L2533) |
| `FluxDefaultSettings.VerifyInitialNonBindingDefaults` | [L2567](../../FluxDefaultSettings.lua#L2567) |
| `FluxDefaultSettings.VerifyPostLoginDefaults` | [L2653](../../FluxDefaultSettings.lua#L2653) |
| `FluxDefaultSettings.Apply` | [L2706](../../FluxDefaultSettings.lua#L2706) |
| `FluxDefaultSettings.ApplyCVarsOnly` | [L2987](../../FluxDefaultSettings.lua#L2987) |
| `FluxDefaultSettings.PrintDebug` | [L3430](../../FluxDefaultSettings.lua#L3430) |

### Inventory/Builtin/AuctionPurchases.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `P.TrackRestock` | [L35](../../Inventory/Builtin/AuctionPurchases.lua#L35) |
| `P.FinishRestock` | [L44](../../Inventory/Builtin/AuctionPurchases.lua#L44) |
| `P.AbortRestock` | [L45](../../Inventory/Builtin/AuctionPurchases.lua#L45) |
| `P.ConsumeFailure` | [L51](../../Inventory/Builtin/AuctionPurchases.lua#L51) |
| `P.Start` | [L88](../../Inventory/Builtin/AuctionPurchases.lua#L88) |

### Inventory/Builtin/Auctions.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Auctions.Refresh` | [L317](../../Inventory/Builtin/Auctions.lua#L317) |
| `Auctions.Start` | [L335](../../Inventory/Builtin/Auctions.lua#L335) |

### Inventory/Builtin/Bags.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Bags.MarkDirty` | [L31](../../Inventory/Builtin/Bags.lua#L31) |
| `Bags.Invalidate` | [L47](../../Inventory/Builtin/Bags.lua#L47) |
| `Bags.Refresh` | [L53](../../Inventory/Builtin/Bags.lua#L53) |
| `Bags.GetLastChangeKind` | [L112](../../Inventory/Builtin/Bags.lua#L112) |
| `Bags.GetLastAddedItemIDs` | [L116](../../Inventory/Builtin/Bags.lua#L116) |
| `Bags.GetLastRemovedItemIDs` | [L120](../../Inventory/Builtin/Bags.lua#L120) |
| `Bags.GetLastRefreshedDirtyBags` | [L125](../../Inventory/Builtin/Bags.lua#L125) |
| `Bags.TakeItemSets` | [L130](../../Inventory/Builtin/Bags.lua#L130) |

### Inventory/Builtin/Bank.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Bank.IsOpen` | [L44](../../Inventory/Builtin/Bank.lua#L44) |
| `Bank.SetOpen` | [L48](../../Inventory/Builtin/Bank.lua#L48) |
| `Bank.MarkDirty` | [L63](../../Inventory/Builtin/Bank.lua#L63) |
| `Bank.Invalidate` | [L85](../../Inventory/Builtin/Bank.lua#L85) |
| `Bank.Refresh` | [L206](../../Inventory/Builtin/Bank.lua#L206) |
| `Bank.GetLastChangeKind` | [L242](../../Inventory/Builtin/Bank.lua#L242) |
| `Bank.GetLastAddedItemIDs` | [L246](../../Inventory/Builtin/Bank.lua#L246) |
| `Bank.GetLastRemovedItemIDs` | [L250](../../Inventory/Builtin/Bank.lua#L250) |
| `Bank.GetLastRefreshedDirtyBags` | [L254](../../Inventory/Builtin/Bank.lua#L254) |
| `Bank.ScanOpenContainers` | [L259](../../Inventory/Builtin/Bank.lua#L259) |

### Inventory/Builtin/Currency.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Currency.Refresh` | [L101](../../Inventory/Builtin/Currency.lua#L101) |
| `Currency.Start` | [L120](../../Inventory/Builtin/Currency.lua#L120) |

### Inventory/Builtin/Equip.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Equip.HasChanged` | [L64](../../Inventory/Builtin/Equip.lua#L64) |
| `Equip.MarkDirty` | [L69](../../Inventory/Builtin/Equip.lua#L69) |
| `Equip.Invalidate` | [L73](../../Inventory/Builtin/Equip.lua#L73) |
| `Equip.Refresh` | [L77](../../Inventory/Builtin/Equip.lua#L77) |

### Inventory/Builtin/FluxClassicCombinedBag.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `EnsureEdgeStrips` | [L108](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L108) |
| `frame:SetPortraitToAsset` | [L187](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L187) |
| `frame:SetTitle` | [L218](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L218) |
| `slotRow:Layout` | [L1295](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L1295) |
| `combined:EnumerateValidItems` | [L1729](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L1729) |
| `end_G.FluxRefreshInBagSlots` | [L1891](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L1891) |
| `ToggleAllBags` | [L2017](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2017) |
| `ToggleBackpack` | [L2029](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2029) |
| `ToggleBag` | [L2041](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2041) |
| `OpenBag` | [L2053](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2053) |
| `OpenBackpack` | [L2063](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2063) |
| `OpenAllBags` | [L2072](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2072) |
| `CloseAllBags` | [L2090](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2090) |
| `bar.Layoutbar.Layout` | [L2133](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2133) |
| `hidden:Layout` | [L2222](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2222) |
| `bar.Layoutbar.Layout` | [L2237](../../Inventory/Builtin/FluxClassicCombinedBag.lua#L2237) |

### Inventory/Builtin/Guild.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Guild.Refresh` | [L86](../../Inventory/Builtin/Guild.lua#L86) |
| `Guild.Start` | [L151](../../Inventory/Builtin/Guild.lua#L151) |

### Inventory/Builtin/Mail.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Mail.GetPredictedCount` | [L134](../../Inventory/Builtin/Mail.lua#L134) |
| `Mail.RecordAuctionDelivery` | [L143](../../Inventory/Builtin/Mail.lua#L143) |
| `Mail.IsOpen` | [L210](../../Inventory/Builtin/Mail.lua#L210) |
| `Mail.Refresh` | [L350](../../Inventory/Builtin/Mail.lua#L350) |
| `Mail.Start` | [L418](../../Inventory/Builtin/Mail.lua#L418) |

### Inventory/Builtin/Void.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Void.Refresh` | [L35](../../Inventory/Builtin/Void.lua#L35) |
| `Void.Start` | [L84](../../Inventory/Builtin/Void.lua#L84) |

### Inventory/Builtin/Watch.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Builtin.Flush` | [L25](../../Inventory/Builtin/Watch.lua#L25) |
| `Builtin.Start` | [L319](../../Inventory/Builtin/Watch.lua#L319) |

### Inventory/Containers.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `C.Invalidate` | [L94](../../Inventory/Containers.lua#L94) |
| `C.GetSyndicatorBankIndexes` | [L109](../../Inventory/Containers.lua#L109) |
| `C.GetSyndicatorWarbandIndexes` | [L118](../../Inventory/Containers.lua#L118) |
| `C.GetSyndicatorBagIndexes` | [L127](../../Inventory/Containers.lua#L127) |
| `C.IsLegacyBankLayout` | [L136](../../Inventory/Containers.lua#L136) |
| `C.GetBankMainContainerID` | [L148](../../Inventory/Containers.lua#L148) |
| `C.GetOpenBankScanNumSlots` | [L164](../../Inventory/Containers.lua#L164) |
| `C.BuildLegacyBankContainerIDs` | [L203](../../Inventory/Containers.lua#L203) |
| `C.IsBankReadable` | [L223](../../Inventory/Containers.lua#L223) |
| `C.GetCarriedBagIDs` | [L263](../../Inventory/Containers.lua#L263) |
| `C.GetPlayerRestockBagIDs` | [L293](../../Inventory/Containers.lua#L293) |
| `C.GetCharacterBankIDs` | [L331](../../Inventory/Containers.lua#L331) |
| `C.GetWarbandBankIDs` | [L368](../../Inventory/Containers.lua#L368) |
| `C.IsCarriedBag` | [L400](../../Inventory/Containers.lua#L400) |
| `C.IsCharacterBankContainer` | [L409](../../Inventory/Containers.lua#L409) |
| `C.IsWarbandBankContainer` | [L418](../../Inventory/Containers.lua#L418) |
| `C.IsBankContainer` | [L427](../../Inventory/Containers.lua#L427) |
| `C.GetBankTypeForContainer` | [L431](../../Inventory/Containers.lua#L431) |
| `C.GetKeyringBagID` | [L451](../../Inventory/Containers.lua#L451) |
| `C.GetReagentBagID` | [L470](../../Inventory/Containers.lua#L470) |
| `C.IsKeyringBag` | [L483](../../Inventory/Containers.lua#L483) |
| `C.IsReagentBag` | [L505](../../Inventory/Containers.lua#L505) |
| `C.IsReagentBank` | [L514](../../Inventory/Containers.lua#L514) |
| `C.SkipEquipCandidateBag` | [L533](../../Inventory/Containers.lua#L533) |
| `C.ReadSlot` | [L625](../../Inventory/Containers.lua#L625) |
| `C.PatchSlots` | [L653](../../Inventory/Containers.lua#L653) |
| `C.ScanBag` | [L687](../../Inventory/Containers.lua#L687) |
| `C.CountsFromByBag` | [L725](../../Inventory/Containers.lua#L725) |
| `C.DiffSlots` | [L749](../../Inventory/Containers.lua#L749) |
| `C.ChangedFromDelta` | [L782](../../Inventory/Containers.lua#L782) |
| `C.NewItemSetLog` | [L804](../../Inventory/Containers.lua#L804) |
| `C.NoteItemSets` | [L809](../../Inventory/Containers.lua#L809) |
| `C.TakeItemSets` | [L824](../../Inventory/Containers.lua#L824) |

### Inventory/Craft.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Craft.GetCraftableCount` | [L190](../../Inventory/Craft.lua#L190) |
| `Craft.HasProfessionForKind` | [L342](../../Inventory/Craft.lua#L342) |
| `Craft.GetOutputPerCraft` | [L556](../../Inventory/Craft.lua#L556) |
| `Craft.ListRecipesForKind` | [L587](../../Inventory/Craft.lua#L587) |
| `Craft.InvalidateCanCraftCache` | [L661](../../Inventory/Craft.lua#L661) |
| `Craft.BagChangesAffectKind` | [L667](../../Inventory/Craft.lua#L667) |
| `Craft.GetBestCraftable` | [L680](../../Inventory/Craft.lua#L680) |
| `Craft.CanCraftKind` | [L729](../../Inventory/Craft.lua#L729) |
| `Craft.GetBandageProfessionSpellName` | [L772](../../Inventory/Craft.lua#L772) |
| `Craft.ClearPendingCraft` | [L862](../../Inventory/Craft.lua#L862) |
| `Craft.TryFlushPendingCraft` | [L956](../../Inventory/Craft.lua#L956) |
| `Craft.ExecuteCraft` | [L971](../../Inventory/Craft.lua#L971) |
| `Craft.ExecuteHealPotionCraft` | [L1020](../../Inventory/Craft.lua#L1020) |
| `Craft.ExecuteManaPotionCraft` | [L1024](../../Inventory/Craft.lua#L1024) |
| `Craft.ExecuteBandageCraft` | [L1028](../../Inventory/Craft.lua#L1028) |

### Inventory/CreateSpells.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Spells.Refresh` | [L185](../../Inventory/CreateSpells.lua#L185) |
| `Spells.Invalidate` | [L193](../../Inventory/CreateSpells.lua#L193) |
| `Spells.IsKnown` | [L198](../../Inventory/CreateSpells.lua#L198) |
| `Spells.IsKnownByName` | [L207](../../Inventory/CreateSpells.lua#L207) |
| `Spells.GetCreateItemSpells` | [L245](../../Inventory/CreateSpells.lua#L245) |
| `Spells.GetPreferredCreateSpell` | [L253](../../Inventory/CreateSpells.lua#L253) |
| `Spells.HasCreateKind` | [L290](../../Inventory/CreateSpells.lua#L290) |
| `Spells.GetKindForSpell` | [L296](../../Inventory/CreateSpells.lua#L296) |
| `Spells.GetPreferredGroupConjureSpell` | [L318](../../Inventory/CreateSpells.lua#L318) |
| `Spells.GetPreferredFoodConjureSpell` | [L326](../../Inventory/CreateSpells.lua#L326) |
| `Spells.GetPreferredWaterConjureSpell` | [L338](../../Inventory/CreateSpells.lua#L338) |
| `Spells.GetSecondaryFoodConjureSpell` | [L350](../../Inventory/CreateSpells.lua#L350) |
| `Spells.GetSecondaryWaterConjureSpell` | [L366](../../Inventory/CreateSpells.lua#L366) |
| `Spells.HasConjureFood` | [L382](../../Inventory/CreateSpells.lua#L382) |
| `Spells.HasConjureWater` | [L391](../../Inventory/CreateSpells.lua#L391) |
| `Spells.HasConjureRefreshment` | [L400](../../Inventory/CreateSpells.lua#L400) |
| `Spells.HasRitualOfRefreshment` | [L409](../../Inventory/CreateSpells.lua#L409) |
| `Spells.HasAnyConjureSpell` | [L418](../../Inventory/CreateSpells.lua#L418) |

### Inventory/FluxConsumableBest/FluxConsumableBest.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `ns.RegisterOwnedConsumableListener` | [L175](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L175) |
| `ns.GetOwnedConsumablePendingDemand` | [L187](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L187) |
| `Best.RequestRecompute` | [L204](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L204) |
| `Best.GetBest` | [L247](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L247) |
| `Best.GetBestRef` | [L270](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L270) |
| `Best.GetLadder` | [L374](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L374) |
| `Best.GetBestOwned` | [L393](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L393) |
| `Best.GetAllBest` | [L412](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L412) |
| `Best.FindStacks` | [L432](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L432) |
| `Best.Init` | [L613](../../Inventory/FluxConsumableBest/FluxConsumableBest.lua#L613) |

### Inventory/FluxConsumableBest/Init.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Best.HasEmptyRelevantKind` | [L83](../../Inventory/FluxConsumableBest/Init.lua#L83) |
| `Best.IsLoginScanActive` | [L100](../../Inventory/FluxConsumableBest/Init.lua#L100) |
| `Best.EndLoginScan` | [L112](../../Inventory/FluxConsumableBest/Init.lua#L112) |
| `Best.BeginLoginScan` | [L121](../../Inventory/FluxConsumableBest/Init.lua#L121) |
| `Best.IsSoftHoldKind` | [L168](../../Inventory/FluxConsumableBest/Init.lua#L168) |
| `Best.ShouldSoftHoldOwned` | [L181](../../Inventory/FluxConsumableBest/Init.lua#L181) |
| `Best.EndLoadHold` | [L219](../../Inventory/FluxConsumableBest/Init.lua#L219) |
| `Best.BeginLoadHold` | [L225](../../Inventory/FluxConsumableBest/Init.lua#L225) |
| `Best.ArmPortalSoftHold` | [L243](../../Inventory/FluxConsumableBest/Init.lua#L243) |
| `Best.MergePendingAdded` | [L279](../../Inventory/FluxConsumableBest/Init.lua#L279) |
| `Best.IsConjureArmActive` | [L292](../../Inventory/FluxConsumableBest/Init.lua#L292) |
| `Best.ArmConjureChase` | [L298](../../Inventory/FluxConsumableBest/Init.lua#L298) |
| `Best.IsManaKind` | [L333](../../Inventory/FluxConsumableBest/Init.lua#L333) |
| `Best.IsManaKindRelevant` | [L337](../../Inventory/FluxConsumableBest/Init.lua#L337) |
| `Best.IsValidKind` | [L348](../../Inventory/FluxConsumableBest/Init.lua#L348) |

### Inventory/FluxConsumableBest/Persist.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Persist.GetRoot` | [L26](../../Inventory/FluxConsumableBest/Persist.lua#L26) |
| `Persist.NormalizePotion` | [L30](../../Inventory/FluxConsumableBest/Persist.lua#L30) |
| `Persist.GetRef` | [L123](../../Inventory/FluxConsumableBest/Persist.lua#L123) |
| `Persist.GetAllRefs` | [L128](../../Inventory/FluxConsumableBest/Persist.lua#L128) |
| `Persist.MaybeUpdateRef` | [L194](../../Inventory/FluxConsumableBest/Persist.lua#L194) |
| `Persist.GetVendorSeen` | [L211](../../Inventory/FluxConsumableBest/Persist.lua#L211) |
| `Persist.RememberVendorItem` | [L220](../../Inventory/FluxConsumableBest/Persist.lua#L220) |
| `Persist.GetAllVendorSeen` | [L241](../../Inventory/FluxConsumableBest/Persist.lua#L241) |

### Inventory/FluxConsumableBest/Scan.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Scan.Recompute` | [L592](../../Inventory/FluxConsumableBest/Scan.lua#L592) |
| `Scan.OnItemDataLoaded` | [L1246](../../Inventory/FluxConsumableBest/Scan.lua#L1246) |
| `Best.IsSettled` | [L1306](../../Inventory/FluxConsumableBest/Scan.lua#L1306) |
| `Best.GetPendingLoadCount` | [L1316](../../Inventory/FluxConsumableBest/Scan.lua#L1316) |
| `Best.GetClassifyQueueCount` | [L1326](../../Inventory/FluxConsumableBest/Scan.lua#L1326) |

### Inventory/FluxConsumableBest/Score.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Score.HealthstoneRank` | [L48](../../Inventory/FluxConsumableBest/Score.lua#L48) |
| `Score.GetPools` | [L64](../../Inventory/FluxConsumableBest/Score.lua#L64) |
| `Score.EffectiveFromClassify` | [L86](../../Inventory/FluxConsumableBest/Score.lua#L86) |
| `Score.InvalidateUsableCache` | [L116](../../Inventory/FluxConsumableBest/Score.lua#L116) |
| `Score.IsBelowRequiredLevel` | [L291](../../Inventory/FluxConsumableBest/Score.lua#L291) |
| `Score.IsKnownUnusable` | [L307](../../Inventory/FluxConsumableBest/Score.lua#L307) |
| `Score.IsExcludedFromBest` | [L329](../../Inventory/FluxConsumableBest/Score.lua#L329) |
| `Score.IsBlockedForBest` | [L348](../../Inventory/FluxConsumableBest/Score.lua#L348) |
| `Score.IsUsableForVendor` | [L385](../../Inventory/FluxConsumableBest/Score.lua#L385) |
| `Score.IsUsable` | [L411](../../Inventory/FluxConsumableBest/Score.lua#L411) |
| `Score.GetMaxStack` | [L469](../../Inventory/FluxConsumableBest/Score.lua#L469) |
| `Score.FoodTier` | [L512](../../Inventory/FluxConsumableBest/Score.lua#L512) |
| `Score.WaterDrinkTier` | [L534](../../Inventory/FluxConsumableBest/Score.lua#L534) |
| `Score.IsBetter` | [L556](../../Inventory/FluxConsumableBest/Score.lua#L556) |

### Inventory/FluxConsumableBest/VendorMemory.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `VM.OnMerchantIndex` | [L71](../../Inventory/FluxConsumableBest/VendorMemory.lua#L71) |
| `VM.HookMerchantIndex` | [L134](../../Inventory/FluxConsumableBest/VendorMemory.lua#L134) |
| `VM.GetVendorCandidates` | [L164](../../Inventory/FluxConsumableBest/VendorMemory.lua#L164) |

### Inventory/FluxConsumableClassify.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `C.IsManaGemItem` | [L697](../../Inventory/FluxConsumableClassify.lua#L697) |
| `C.IsCombatUtilityPotion` | [L789](../../Inventory/FluxConsumableClassify.lua#L789) |
| `C.IsHealingPotionName` | [L793](../../Inventory/FluxConsumableClassify.lua#L793) |
| `C.IsManaPotionName` | [L797](../../Inventory/FluxConsumableClassify.lua#L797) |
| `C.ParseFoodWaterRestore` | [L825](../../Inventory/FluxConsumableClassify.lua#L825) |
| `C.GetInvalidationRevision` | [L962](../../Inventory/FluxConsumableClassify.lua#L962) |
| `C.ResetParseBudget` | [L966](../../Inventory/FluxConsumableClassify.lua#L966) |
| `C.InvalidateCache` | [L975](../../Inventory/FluxConsumableClassify.lua#L975) |
| `C.IsPending` | [L987](../../Inventory/FluxConsumableClassify.lua#L987) |
| `C.IsRejected` | [L994](../../Inventory/FluxConsumableClassify.lua#L994) |
| `C.ForceReject` | [L1001](../../Inventory/FluxConsumableClassify.lua#L1001) |
| `C.Classify` | [L1221](../../Inventory/FluxConsumableClassify.lua#L1221) |
| `C.ResolveCombatTierAxes` | [L1462](../../Inventory/FluxConsumableClassify.lua#L1462) |
| `FluxNCItemDetection.ParseFoodWaterRestore` | [L1480](../../Inventory/FluxConsumableClassify.lua#L1480) |
| `endFluxNCItemDetection.ItemGrantsWellFed` | [L1485](../../Inventory/FluxConsumableClassify.lua#L1485) |
| `FluxItemDetection.ResolveCombatTierAxes` | [L1513](../../Inventory/FluxConsumableClassify.lua#L1513) |

### Inventory/FluxEquipSlotCandidates.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Candidates.PlayerCanUseEquipment` | [L330](../../Inventory/FluxEquipSlotCandidates.lua#L330) |
| `Candidates.CanItemGoInInventorySlot` | [L350](../../Inventory/FluxEquipSlotCandidates.lua#L350) |
| `Candidates.SlotHasEquippedItem` | [L401](../../Inventory/FluxEquipSlotCandidates.lua#L401) |
| `Candidates.ShouldOfferEmpty` | [L419](../../Inventory/FluxEquipSlotCandidates.lua#L419) |
| `Candidates.GetEmptySlotTexture` | [L450](../../Inventory/FluxEquipSlotCandidates.lua#L450) |
| `Candidates.UnequipInventorySlot` | [L478](../../Inventory/FluxEquipSlotCandidates.lua#L478) |
| `Candidates.Invalidate` | [L572](../../Inventory/FluxEquipSlotCandidates.lua#L572) |
| `Candidates.GetForInventorySlot` | [L577](../../Inventory/FluxEquipSlotCandidates.lua#L577) |
| `Candidates.HasAlternatives` | [L602](../../Inventory/FluxEquipSlotCandidates.lua#L602) |
| `Candidates.EquipToInventorySlot` | [L610](../../Inventory/FluxEquipSlotCandidates.lua#L610) |

### Inventory/FluxItemClass.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `IC.GetStatic` | [L89](../../Inventory/FluxItemClass.lua#L89) |
| `IC.RequestLoad` | [L166](../../Inventory/FluxItemClass.lua#L166) |
| `IC.GetInfo` | [L180](../../Inventory/FluxItemClass.lua#L180) |
| `IC.IsLoaded` | [L196](../../Inventory/FluxItemClass.lua#L196) |
| `IC.GetName` | [L200](../../Inventory/FluxItemClass.lua#L200) |
| `IC.GetLink` | [L205](../../Inventory/FluxItemClass.lua#L205) |
| `IC.GetQuality` | [L225](../../Inventory/FluxItemClass.lua#L225) |
| `ns.ReadCachedItemQuality` | [L234](../../Inventory/FluxItemClass.lua#L234) |
| `IC.GetSellPrice` | [L245](../../Inventory/FluxItemClass.lua#L245) |
| `IC.GetStackSize` | [L260](../../Inventory/FluxItemClass.lua#L260) |
| `IC.GetIcon` | [L265](../../Inventory/FluxItemClass.lua#L265) |
| `IC.GetClassID` | [L274](../../Inventory/FluxItemClass.lua#L274) |
| `IC.GetSubClassID` | [L279](../../Inventory/FluxItemClass.lua#L279) |
| `IC.GetEquipLoc` | [L284](../../Inventory/FluxItemClass.lua#L284) |
| `IC.IsEquippable` | [L291](../../Inventory/FluxItemClass.lua#L291) |
| `IC.GetTooltipText` | [L396](../../Inventory/FluxItemClass.lua#L396) |
| `ns.WithAuctionRestockBagTooltips` | [L434](../../Inventory/FluxItemClass.lua#L434) |
| `IC.GetRestore` | [L460](../../Inventory/FluxItemClass.lua#L460) |
| `IC.InvalidateRestoreCache` | [L534](../../Inventory/FluxItemClass.lua#L534) |
| `IC.ClassifyConsumable` | [L564](../../Inventory/FluxItemClass.lua#L564) |
| `IC.InvalidateClassification` | [L647](../../Inventory/FluxItemClass.lua#L647) |
| `IC.OnItemDataLoaded` | [L661](../../Inventory/FluxItemClass.lua#L661) |
| `IC.OnItemDataEvent` | [L723](../../Inventory/FluxItemClass.lua#L723) |

### Inventory/FluxItemMover.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Mover.GetCursorItemCount` | [L72](../../Inventory/FluxItemMover.lua#L72) |
| `Mover.GetCursorItemID` | [L98](../../Inventory/FluxItemMover.lua#L98) |
| `Mover.ClearCursor` | [L109](../../Inventory/FluxItemMover.lua#L109) |
| `Mover.IsAnythingLocked` | [L115](../../Inventory/FluxItemMover.lua#L115) |
| `Mover.OnItemLockChanged` | [L137](../../Inventory/FluxItemMover.lua#L137) |
| `Mover.ResetLockTracking` | [L141](../../Inventory/FluxItemMover.lua#L141) |
| `Mover.ItemsCanMerge` | [L175](../../Inventory/FluxItemMover.lua#L175) |
| `Mover.FindFirstEmptyBagSlot` | [L364](../../Inventory/FluxItemMover.lua#L364) |
| `Mover.FindConsolidatedEmptySlot` | [L382](../../Inventory/FluxItemMover.lua#L382) |
| `Mover.GetBestMergeTarget` | [L439](../../Inventory/FluxItemMover.lua#L439) |
| `Mover.GetMaxMergeRoom` | [L483](../../Inventory/FluxItemMover.lua#L483) |
| `Mover.GetTotalMergeRoom` | [L511](../../Inventory/FluxItemMover.lua#L511) |
| `Mover.GetMaxPlaceableAmount` | [L540](../../Inventory/FluxItemMover.lua#L540) |
| `Mover.HasEmptyBagSlot` | [L568](../../Inventory/FluxItemMover.lua#L568) |
| `Mover.HasDestinationRoom` | [L590](../../Inventory/FluxItemMover.lua#L590) |
| `Mover.CanPlaceAmount` | [L594](../../Inventory/FluxItemMover.lua#L594) |
| `Mover.PlaceCursorInContainers` | [L651](../../Inventory/FluxItemMover.lua#L651) |
| `Mover.PlaceCursorInPlayerBags` | [L720](../../Inventory/FluxItemMover.lua#L720) |
| `Mover.PutItemInPlayerBag` | [L739](../../Inventory/FluxItemMover.lua#L739) |
| `Mover.MoveWholeStack` | [L1284](../../Inventory/FluxItemMover.lua#L1284) |
| `Mover.GetActionInterval` | [L1346](../../Inventory/FluxItemMover.lua#L1346) |
| `Mover.SetTurboMode` | [L1356](../../Inventory/FluxItemMover.lua#L1356) |
| `Mover.IsTurboMode` | [L1360](../../Inventory/FluxItemMover.lua#L1360) |
| `Mover.GetBackoffSteps` | [L1381](../../Inventory/FluxItemMover.lua#L1381) |
| `Mover.IsGateOpen` | [L1385](../../Inventory/FluxItemMover.lua#L1385) |
| `Mover.GetGateWaitRemaining` | [L1389](../../Inventory/FluxItemMover.lua#L1389) |
| `Mover.SetLockContainers` | [L1410](../../Inventory/FluxItemMover.lua#L1410) |
| `returninfoandinfo.lockedorfalseendtryPartialMergeIntoSlot` | [L1442](../../Inventory/FluxItemMover.lua#L1442) |
| `Mover.NotePendingBankUnlocked` | [L1756](../../Inventory/FluxItemMover.lua#L1756) |
| `Mover.NoteSplitRejected` | [L1808](../../Inventory/FluxItemMover.lua#L1808) |
| `Mover.NudgeTailMerge` | [L1985](../../Inventory/FluxItemMover.lua#L1985) |
| `Mover.IsActionActive` | [L1999](../../Inventory/FluxItemMover.lua#L1999) |
| `Mover.HasInFlightAction` | [L2003](../../Inventory/FluxItemMover.lua#L2003) |
| `Mover.CancelAction` | [L2008](../../Inventory/FluxItemMover.lua#L2008) |
| `Mover.ProcessActionTick` | [L2037](../../Inventory/FluxItemMover.lua#L2037) |
| `Mover.FlushAction` | [L2046](../../Inventory/FluxItemMover.lua#L2046) |
| `Mover.SubmitAction` | [L3239](../../Inventory/FluxItemMover.lua#L3239) |
| `Mover.RequestStep` | [L3387](../../Inventory/FluxItemMover.lua#L3387) |
| `Mover.AttachRunner` | [L3399](../../Inventory/FluxItemMover.lua#L3399) |
| `Mover.Run` | [L3425](../../Inventory/FluxItemMover.lua#L3425) |
| `Mover.IsRunning` | [L3455](../../Inventory/FluxItemMover.lua#L3455) |
| `Mover.Stop` | [L3459](../../Inventory/FluxItemMover.lua#L3459) |
| `Mover.ExecuteSlotMove` | [L3474](../../Inventory/FluxItemMover.lua#L3474) |

### Inventory/Index.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Index.GetCount` | [L72](../../Inventory/Index.lua#L72) |
| `Index.Find` | [L219](../../Inventory/Index.lua#L219) |
| `Index.GetFirst` | [L287](../../Inventory/Index.lua#L287) |
| `Index.GetUniqueItems` | [L388](../../Inventory/Index.lua#L388) |
| `Index.GetUniqueItemIDs` | [L455](../../Inventory/Index.lua#L455) |
| `Index.UniqueCount` | [L572](../../Inventory/Index.lua#L572) |
| `Index.ForEachLocation` | [L640](../../Inventory/Index.lua#L640) |
| `Index.GetSnapshotGeneration` | [L687](../../Inventory/Index.lua#L687) |
| `Index.GetFirstFreeBagSlot` | [L694](../../Inventory/Index.lua#L694) |
| `Inv.GetCount` | [L717](../../Inventory/Index.lua#L717) |
| `Inv.Find` | [L759](../../Inventory/Index.lua#L759) |
| `Inv.GetFirst` | [L763](../../Inventory/Index.lua#L763) |
| `Inv.GetUniqueItems` | [L767](../../Inventory/Index.lua#L767) |
| `Inv.GetUniqueItemIDs` | [L773](../../Inventory/Index.lua#L773) |
| `rec.linkiflinkthenreturnlinkendendendendendns.InventoryUniqueItemIDQuery.carriedOrBankLink` | [L797](../../Inventory/Index.lua#L797) |
| `Inv.ForEachLocation` | [L845](../../Inventory/Index.lua#L845) |
| `Inv.GetSnapshotGeneration` | [L849](../../Inventory/Index.lua#L849) |
| `Inv.GetFirstFreeBagSlot` | [L853](../../Inventory/Index.lua#L853) |
| `Inv.GetBagGeneration` | [L857](../../Inventory/Index.lua#L857) |
| `Inv.Mail.GetObservedCount` | [L891](../../Inventory/Index.lua#L891) |

### Inventory/Init.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Inv.LoadPersistedBankCounts` | [L62](../../Inventory/Init.lua#L62) |
| `Inv.PersistBankCounts` | [L85](../../Inventory/Init.lua#L85) |
| `Inv.SnapshotCountKeys` | [L120](../../Inventory/Init.lua#L120) |
| `Inv.ClassifyCountKeys` | [L133](../../Inventory/Init.lua#L133) |
| `Inv.MergeChangeKind` | [L181](../../Inventory/Init.lua#L181) |
| `Inv.IsScanPending` | [L212](../../Inventory/Init.lua#L212) |
| `Inv.RequestItemData` | [L330](../../Inventory/Init.lua#L330) |
| `Inv.PruneItemDataForBag` | [L362](../../Inventory/Init.lua#L362) |
| `Inv.NoteItemDataArrived` | [L404](../../Inventory/Init.lua#L404) |
| `Inv.IsBagStorm` | [L484](../../Inventory/Init.lua#L484) |
| `Inv.NotifyBagStorm` | [L512](../../Inventory/Init.lua#L512) |
| `Inv.EndBagStorm` | [L526](../../Inventory/Init.lua#L526) |
| `Inv.OnStormSettled` | [L534](../../Inventory/Init.lua#L534) |
| `Inv.RegisterStormSettled` | [L549](../../Inventory/Init.lua#L549) |
| `Inv.UnregisterStormSettled` | [L556](../../Inventory/Init.lua#L556) |
| `Inv.SetMerchantOpen` | [L560](../../Inventory/Init.lua#L560) |
| `Inv.IsMerchantOpen` | [L564](../../Inventory/Init.lua#L564) |
| `Inv.SetMailboxOpen` | [L569](../../Inventory/Init.lua#L569) |
| `Inv.IsMailboxOpen` | [L589](../../Inventory/Init.lua#L589) |
| `Inv.ShouldDeferHeavyWork` | [L603](../../Inventory/Init.lua#L603) |
| `Inv.GetLastAddedItemIDs` | [L872](../../Inventory/Init.lua#L872) |
| `Inv.Notify` | [L915](../../Inventory/Init.lua#L915) |
| `Inv.Register` | [L981](../../Inventory/Init.lua#L981) |
| `Inv.Unregister` | [L999](../../Inventory/Init.lua#L999) |
| `Inv.GetListenerInfo` | [L1005](../../Inventory/Init.lua#L1005) |
| `Inv.GetSource` | [L1022](../../Inventory/Init.lua#L1022) |
| `Inv.IsReady` | [L1026](../../Inventory/Init.lua#L1026) |
| `Inv.SnapshotLooksCollapsed` | [L1065](../../Inventory/Init.lua#L1065) |
| `Inv.MarkUnreliable` | [L1078](../../Inventory/Init.lua#L1078) |
| `Inv.BeginLoginHold` | [L1112](../../Inventory/Init.lua#L1112) |
| `Inv.IsLoginHold` | [L1139](../../Inventory/Init.lua#L1139) |
| `Inv.NoteLoginBagsDelayed` | [L1151](../../Inventory/Init.lua#L1151) |
| `Inv.IsReliable` | [L1206](../../Inventory/Init.lua#L1206) |
| `Inv.NoteRefreshSettling` | [L1218](../../Inventory/Init.lua#L1218) |
| `Inv.HasWarband` | [L1282](../../Inventory/Init.lua#L1282) |
| `Inv.IsBaganatorBankViewShown` | [L1373](../../Inventory/Init.lua#L1373) |
| `Inv.IsBaganatorBankLiveShown` | [L1394](../../Inventory/Init.lua#L1394) |
| `Inv.RegisterBankStateListener` | [L1413](../../Inventory/Init.lua#L1413) |
| `Inv.ShouldKeepBankOpen` | [L1449](../../Inventory/Init.lua#L1449) |
| `Inv.SetBankOpenLatch` | [L1453](../../Inventory/Init.lua#L1453) |
| `Inv.SetBaganatorBankLive` | [L1484](../../Inventory/Init.lua#L1484) |
| `Inv.IsBaganatorBankLive` | [L1516](../../Inventory/Init.lua#L1516) |
| `Inv.IsBankLive` | [L1522](../../Inventory/Init.lua#L1522) |
| `Inv.CanTakeFromBank` | [L1544](../../Inventory/Init.lua#L1544) |
| `Inv.IsBankOpen` | [L1563](../../Inventory/Init.lua#L1563) |
| `Inv.PrepareHUD` | [L1635](../../Inventory/Init.lua#L1635) |
| `Inv.Start` | [L1648](../../Inventory/Init.lua#L1648) |

### Inventory/Ledger.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Ledger.GetGoldRows` | [L45](../../Inventory/Ledger.lua#L45) |
| `Ledger.GetCurrentMoney` | [L93](../../Inventory/Ledger.lua#L93) |
| `Ledger.GetWarbandMoney` | [L104](../../Inventory/Ledger.lua#L104) |
| `Ledger.GetCurrencyRows` | [L113](../../Inventory/Ledger.lua#L113) |

### Inventory/LegacyBridge.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `FluxInv.RegisterListener` | [L14](../../Inventory/LegacyBridge.lua#L14) |
| `FluxInv.UnregisterListener` | [L21](../../Inventory/LegacyBridge.lua#L21) |
| `FluxInv.OnChanged` | [L28](../../Inventory/LegacyBridge.lua#L28) |
| `FluxInv.IsBagStorm` | [L36](../../Inventory/LegacyBridge.lua#L36) |
| `FluxInv.IsLoginHold` | [L41](../../Inventory/LegacyBridge.lua#L41) |
| `FluxInv.ShouldDeferHeavyWork` | [L47](../../Inventory/LegacyBridge.lua#L47) |
| `FluxInv.OnStormSettled` | [L52](../../Inventory/LegacyBridge.lua#L52) |
| `FluxInv.RegisterStormSettled` | [L61](../../Inventory/LegacyBridge.lua#L61) |
| `FluxInv.UnregisterStormSettled` | [L68](../../Inventory/LegacyBridge.lua#L68) |
| `FluxInv.IsMerchantOpen` | [L75](../../Inventory/LegacyBridge.lua#L75) |
| `FluxInv.IsMailboxOpen` | [L80](../../Inventory/LegacyBridge.lua#L80) |
| `FluxInv.GetCount` | [L85](../../Inventory/LegacyBridge.lua#L85) |
| `FluxInv.GetLiveCount` | [L93](../../Inventory/LegacyBridge.lua#L93) |
| `FluxInv.FindItem` | [L101](../../Inventory/LegacyBridge.lua#L101) |
| `FluxInv.GetFirst` | [L109](../../Inventory/LegacyBridge.lua#L109) |
| `FluxInv.IsBankOpen` | [L117](../../Inventory/LegacyBridge.lua#L117) |
| `FluxInv.HasWarbandBank` | [L122](../../Inventory/LegacyBridge.lua#L122) |
| `FluxInv.GetCarriedBagIDs` | [L213](../../Inventory/LegacyBridge.lua#L213) |
| `FluxInv.GetCharacterBankIDs` | [L221](../../Inventory/LegacyBridge.lua#L221) |
| `FluxInv.GetWarbandBankIDs` | [L229](../../Inventory/LegacyBridge.lua#L229) |
| `FluxInv.CountFreeSlotsInBag` | [L237](../../Inventory/LegacyBridge.lua#L237) |
| `FluxInv.GetTotalFreeBagSlots` | [L244](../../Inventory/LegacyBridge.lua#L244) |
| `FluxInventory.RegisterCountListener` | [L260](../../Inventory/LegacyBridge.lua#L260) |
| `FluxInventory.UnregisterCountListener` | [L264](../../Inventory/LegacyBridge.lua#L264) |

### Inventory/MountFlyable.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Flyable.HasIsFlyableAreaAPI` | [L176](../../Inventory/MountFlyable.lua#L176) |
| `Flyable.HasFlyableMacroCondition` | [L185](../../Inventory/MountFlyable.lua#L185) |
| `Flyable.GetCurrentInstanceMapID` | [L205](../../Inventory/MountFlyable.lua#L205) |
| `Flyable.GetCurrentContinentMapID` | [L215](../../Inventory/MountFlyable.lua#L215) |
| `Flyable.IsOutlandContinent` | [L288](../../Inventory/MountFlyable.lua#L288) |
| `Flyable.IsNorthrendContinent` | [L292](../../Inventory/MountFlyable.lua#L292) |
| `Flyable.IsOutlandOrNorthrendContinent` | [L296](../../Inventory/MountFlyable.lua#L296) |
| `Flyable.IsPlayerInOutlandOrNorthrend` | [L300](../../Inventory/MountFlyable.lua#L300) |
| `Flyable.IsInMountRestrictedInstance` | [L304](../../Inventory/MountFlyable.lua#L304) |
| `Flyable.GetMountItemLocationKey` | [L321](../../Inventory/MountFlyable.lua#L321) |
| `Flyable.BeginMountItemLocationSettle` | [L346](../../Inventory/MountFlyable.lua#L346) |
| `Flyable.EndMountItemLocationSettle` | [L357](../../Inventory/MountFlyable.lua#L357) |
| `Flyable.IsMountItemLocationSettling` | [L362](../../Inventory/MountFlyable.lua#L362) |
| `Flyable.UpdateMountItemLocationSettle` | [L367](../../Inventory/MountFlyable.lua#L367) |
| `Flyable.IsFlyableHere` | [L394](../../Inventory/MountFlyable.lua#L394) |
| `Flyable.CanPreferFlyingMountItem` | [L402](../../Inventory/MountFlyable.lua#L402) |
| `Flyable.PreferFlying` | [L455](../../Inventory/MountFlyable.lua#L455) |
| `Flyable.IsMountFlyingByRidingRequirement` | [L515](../../Inventory/MountFlyable.lua#L515) |
| `Flyable.IsMountTraitUnknown` | [L523](../../Inventory/MountFlyable.lua#L523) |
| `Flyable.IsMountZoneRestrictedToOutlandOrNorthrend` | [L527](../../Inventory/MountFlyable.lua#L527) |
| `Flyable.IsMountUsableInCurrentZone` | [L535](../../Inventory/MountFlyable.lua#L535) |
| `Flyable.InvalidateMountItemsCacheForSettle` | [L558](../../Inventory/MountFlyable.lua#L558) |
| `Flyable.InvalidateMountItemsCache` | [L562](../../Inventory/MountFlyable.lua#L562) |

### Inventory/Professions.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Prof.GetOpenProfessionInfo` | [L33](../../Inventory/Professions.lua#L33) |
| `Prof.GetCharacterKey` | [L265](../../Inventory/Professions.lua#L265) |
| `Prof.GetRecipeLive` | [L963](../../Inventory/Professions.lua#L963) |
| `Prof.GetCompleteness` | [L992](../../Inventory/Professions.lua#L992) |
| `Prof.GetRecipe` | [L1030](../../Inventory/Professions.lua#L1030) |
| `Prof.GetReagents` | [L1060](../../Inventory/Professions.lua#L1060) |
| `Prof.GetOutput` | [L1065](../../Inventory/Professions.lua#L1065) |
| `Prof.IsLearned` | [L1073](../../Inventory/Professions.lua#L1073) |
| `Prof.ListCachedRecipes` | [L1087](../../Inventory/Professions.lua#L1087) |
| `Prof.ListSkillKeys` | [L1099](../../Inventory/Professions.lua#L1099) |
| `Prof.GetSkillInfo` | [L1108](../../Inventory/Professions.lua#L1108) |
| `Prof.OnProfessionEvent` | [L1117](../../Inventory/Professions.lua#L1117) |
| `Prof.ListAllCachedRecipes` | [L1254](../../Inventory/Professions.lua#L1254) |
| `Prof.ListRecipesForOutput` | [L1282](../../Inventory/Professions.lua#L1282) |
| `ns.ListOwnedRecipesByOutput` | [L1333](../../Inventory/Professions.lua#L1333) |
| `Prof.OnProfessionClosed` | [L1362](../../Inventory/Professions.lua#L1362) |
| `Prof.OnEventPulse` | [L1367](../../Inventory/Professions.lua#L1367) |
| `Prof.InvalidateSkillCaches` | [L1455](../../Inventory/Professions.lua#L1455) |
| `Prof.GetProfessionKnowledge` | [L1639](../../Inventory/Professions.lua#L1639) |
| `Prof.GetRecipeKnowledge` | [L1701](../../Inventory/Professions.lua#L1701) |
| `Prof.HasProfessionName` | [L1739](../../Inventory/Professions.lua#L1739) |
| `Prof.GetProfessionRank` | [L1744](../../Inventory/Professions.lua#L1744) |
| `Prof.GetSkillLineRank` | [L1759](../../Inventory/Professions.lua#L1759) |
| `Prof.GetSkillRequirementFromText` | [L1814](../../Inventory/Professions.lua#L1814) |
| `Prof.GetSkillRequirementFromTooltip` | [L1827](../../Inventory/Professions.lua#L1827) |
| `Prof.GetSkillRequirementFromTooltipData` | [L1861](../../Inventory/Professions.lua#L1861) |
| `Prof.GetSkillRequirementFromBagSlot` | [L1889](../../Inventory/Professions.lua#L1889) |
| `Prof.GetItemSkillRequirement` | [L1967](../../Inventory/Professions.lua#L1967) |
| `Prof.ScheduleLoginScan` | [L2074](../../Inventory/Professions.lua#L2074) |
| `Prof.AbortLoginScan` | [L2109](../../Inventory/Professions.lua#L2109) |
| `Prof.ForceScanOpen` | [L2182](../../Inventory/Professions.lua#L2182) |
| `Prof.ResetLoginScanState` | [L2187](../../Inventory/Professions.lua#L2187) |

### Inventory/Restock/Auction/FluxAuctionRestock.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `A.PrintStatus` | [L46](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L46) |
| `A.GetLogisticsState` | [L85](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L85) |
| `A.GetLogisticsRow` | [L97](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L97) |
| `A.Invalidate` | [L172](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L172) |
| `A.IsLegacy` | [L309](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L309) |
| `A.Select` | [L316](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L316) |
| `A.BeginPotionBrowse` | [L806](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L806) |
| `A.PrepareNext` | [L976](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L976) |
| `A.ScanQueue` | [L981](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L981) |
| `A.Primary` | [L1186](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1186) |
| `A.ScanLogisticsBooks` | [L1353](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1353) |
| `A.PrepareLogistics` | [L1469](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1469) |
| `A.ExecuteLogistics` | [L1473](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1473) |
| `A.IsLogisticsPrimaryReady` | [L1483](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1483) |
| `A.ClickPrimary` | [L1492](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1492) |
| `A.GetFollowupOffer` | [L1505](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1505) |
| `A.ClickFollowupOffer` | [L1514](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1514) |
| `A.ShowSession` | [L1545](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1545) |
| `ns.AuctionRestockOnShow` | [L1550](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1550) |
| `A.HideSession` | [L1559](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1559) |
| `A.SettingsChanged` | [L1566](../../Inventory/Restock/Auction/FluxAuctionRestock.lua#L1566) |

### Inventory/Restock/Auction/FluxAuctionRestockCraft.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `A.CraftRecipes` | [L180](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L180) |
| `A.SavedRecipeKnowledge` | [L199](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L199) |
| `A.RefreshCraftRecipes` | [L291](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L291) |
| `A.BookCost` | [L302](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L302) |
| `A.CraftCountsBank` | [L360](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L360) |
| `A.CraftBankFlagsMatch` | [L370](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L370) |
| `A.GetCraftBankAvailable` | [L422](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L422) |
| `A.GetCraftBagAvailable` | [L425](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L425) |
| `A.CompareCraft` | [L446](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L446) |
| `A.ResetCraftPlans` | [L514](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L514) |
| `A.CancelCraftPricing` | [L523](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L523) |
| `A.IsCraftOutput` | [L524](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L524) |
| `A.HasCraftPlans` | [L525](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L525) |
| `A.ClearVendorCraftPlan` | [L527](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L527) |
| `A.GetVendorCraftTargets` | [L559](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L559) |
| `A.MaterialRows` | [L660](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L660) |
| `A.MaterialLimit` | [L726](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L726) |
| `A.CheckCraftSpend` | [L775](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L775) |
| `A.RecordCraftSpend` | [L779](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L779) |
| `A.ReleaseCraftSpend` | [L785](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L785) |
| `A.StartCraftPricing` | [L789](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L789) |
| `A.RouteText` | [L854](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L854) |
| `A.RepriceMaterial` | [L860](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L860) |
| `A.CraftStatus` | [L873](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L873) |
| `A.RecipeDetails` | [L902](../../Inventory/Restock/Auction/FluxAuctionRestockCraft.lua#L902) |

### Inventory/Restock/Auction/FluxAuctionRestockData.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `A.Number` | [L8](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L8) |
| `A.Settings` | [L29](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L29) |
| `A.IsUpgradeEnabled` | [L42](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L42) |
| `A.SetUpgradeEnabled` | [L48](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L48) |
| `A.UpgradeItemID` | [L56](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L56) |
| `A.IsUpgradeBlacklisted` | [L61](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L61) |
| `A.RefreshConsumableExclusions` | [L66](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L66) |
| `A.ExcludesDiscoloredHealing` | [L72](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L72) |
| `A.SetExcludeDiscoloredHealing` | [L73](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L73) |
| `A.SetUpgradeBlacklisted` | [L82](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L82) |
| `A.UpgradeBlacklistItems` | [L92](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L92) |
| `A.GetMaxPrice` | [L100](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L100) |
| `A.IsPriceUnlimited` | [L103](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L103) |
| `A.PriceLimit` | [L114](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L114) |
| `A.PricePolicyMatches` | [L117](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L117) |
| `A.PreferCrafting` | [L121](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L121) |
| `A.SetPreferCrafting` | [L122](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L122) |
| `A.PurchaseLimit` | [L127](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L127) |
| `A.SetMaxPrice` | [L133](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L133) |
| `A.SetPriceUnlimited` | [L146](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L146) |
| `A.ParsePrice` | [L151](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L151) |
| `A.PriceText` | [L169](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L169) |
| `A.VendorSource` | [L178](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L178) |
| `A.HasUnlimitedVendor` | [L199](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L199) |
| `A.IsVendorItem` | [L203](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L203) |
| `A.VendorPrice` | [L206](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L206) |
| `A.VendorTerms` | [L210](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L210) |
| `A.IsFoodWater` | [L227](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L227) |
| `A.SetItemUnits` | [L243](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L243) |
| `A.AllowExcessStacks` | [L287](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L287) |
| `A.IsInventoryReliable` | [L298](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L298) |
| `A.IsReliable` | [L304](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L304) |
| `A.NoteRestockMailbox` | [L312](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L312) |
| `A.RefreshMailFacts` | [L322](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L322) |
| `A.MailUnits` | [L333](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L333) |
| `A.PredictedMailUnits` | [L346](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L346) |
| `A.Pending` | [L380](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L380) |
| `A.GetPolicyCoverage` | [L428](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L428) |
| `A.Need` | [L439](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L439) |
| `A.Reserve` | [L504](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L504) |
| `A.AcceptReservation` | [L514](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L514) |
| `A.Release` | [L522](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L522) |
| `A.RowLess` | [L548](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L548) |
| `A.GetRows` | [L610](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L610) |
| `A.GetVendorScanRows` | [L682](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L682) |
| `A.FindRow` | [L684](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L684) |
| `A.SelectStack` | [L691](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L691) |
| `A.CommodityOffer` | [L718](../../Inventory/Restock/Auction/FluxAuctionRestockData.lua#L718) |

### Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `F.Capture` | [L258](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L258) |
| `F.Purchased` | [L308](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L308) |
| `F.HasWork` | [L323](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L323) |
| `F.IsAutoEnabled` | [L327](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L327) |
| `F.SetAutoEnabled` | [L328](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L328) |
| `F.IsContextOpen` | [L333](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L333) |
| `F.CanAct` | [L355](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L355) |
| `F.GetMailItems` | [L390](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L390) |
| `F.LogisticsMailTaken` | [L408](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L408) |
| `F.MailTakeStarted` | [L414](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L414) |
| `F.MailTakeFinished` | [L427](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L427) |
| `F.MailTakeCancelled` | [L435](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L435) |
| `F.OwnerRejected` | [L442](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L442) |
| `F.MailSnapshotComplete` | [L451](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L451) |
| `F.Planned` | [L482](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L482) |
| `F.Clear` | [L491](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L491) |
| `F.GetState` | [L841](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L841) |
| `F.GetProfessionWindowAction` | [L842](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L842) |
| `F.RegisterProfessionWindowListener` | [L863](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L863) |
| `F.UnregisterProfessionWindowListener` | [L869](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L869) |
| `F.ClickProfessionWindowAction` | [L873](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L873) |
| `F.GetBankTargets` | [L879](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L879) |
| `F.GetVendorTargets` | [L883](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L883) |
| `F.Refresh` | [L888](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L888) |
| `F.RefreshLogistics` | [L978](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L978) |
| `F.RegisterLogisticsCraft` | [L1000](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L1000) |
| `F.RevealCompanionNativeCraft` | [L1020](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L1020) |
| `F.ClickProfession` | [L1029](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L1029) |
| `F.Click` | [L1060](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L1060) |
| `F.Resume` | [L1131](../../Inventory/Restock/Auction/FluxAuctionRestockFollowup.lua#L1131) |

### Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `F.OpenProfession` | [L75](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L75) |
| `F.GetProfessionSpell` | [L109](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L109) |
| `F.GetProfessionToOpen` | [L137](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L137) |
| `F.OpenProfessionTarget` | [L154](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L154) |
| `F.UsesNativeCraftHandoff` | [L159](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L159) |
| `F.GetNativeCraftSelection` | [L177](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L177) |
| `F.SetNativeCraftBatch` | [L185](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L185) |
| `F.CraftIsBusy` | [L254](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L254) |
| `F.CanCraft` | [L395](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L395) |
| `F.CraftClick` | [L399](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupCraft.lua#L399) |

### Inventory/Restock/Auction/FluxAuctionRestockFollowupUI.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `F.RefreshProfessionLayer` | [L313](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupUI.lua#L313) |
| `F.SetProfessionSurfaceReader` | [L317](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupUI.lua#L317) |
| `F.Paint` | [L560](../../Inventory/Restock/Auction/FluxAuctionRestockFollowupUI.lua#L560) |

### Inventory/Restock/Auction/FluxAuctionRestockPotions.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `A.GetUpgradeProposals` | [L28](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L28) |
| `A.ResolveUpgrade` | [L41](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L41) |
| `A.CapturePotionTargets` | [L70](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L70) |
| `A.PotionReplacement` | [L92](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L92) |
| `A.ApplyPotionReplacements` | [L101](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L101) |
| `A.CancelPotionDiscovery` | [L136](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L136) |
| `A.ResetPotionUpgradeChoices` | [L141](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L141) |
| `A.ResetPotionDiscovery` | [L142](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L142) |
| `A.HasPotionCatalog` | [L149](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L149) |
| `A.HasBlockedPotionTargets` | [L155](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L155) |
| `A.PotionRowBlocked` | [L156](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L156) |
| `A.DiscoverPotionUpgrades` | [L239](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L239) |
| `proposal.resolve` | [L336](../../Inventory/Restock/Auction/FluxAuctionRestockPotions.lua#L336) |

### Inventory/Restock/Auction/FluxAuctionRestockPrices.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `A.VendorOfferAllowed` | [L36](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L36) |
| `A.FilterVendorOffers` | [L47](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L47) |
| `A.HasFreshVendorAuctionBook` | [L65](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L65) |
| `A.HasCheaperVendorBook` | [L70](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L70) |
| `A.WatchVendorAuctionExpiry` | [L87](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L87) |
| `A.InvalidateVendorAuctionBooks` | [L98](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L98) |
| `A.CommodityVendorLimit` | [L107](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L107) |
| `A.MarketPrice` | [L116](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L116) |
| `A.LoadMarketHints` | [L130](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L130) |
| `A.PublishPriceBook` | [L133](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L133) |
| `A.FlushAuctionatorPrices` | [L163](../../Inventory/Restock/Auction/FluxAuctionRestockPrices.lua#L163) |

### Inventory/Restock/Auction/FluxAuctionRestockUI.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `A.RegisterLogisticsRows` | [L159](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L159) |
| `A.RefreshLogisticsRows` | [L169](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L169) |
| `f.PaintViewport` | [L322](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L322) |
| `f.Reveal` | [L348](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L348) |
| `f.CreateCell` | [L356](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L356) |
| `cell.EnsureChrome` | [L370](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L370) |
| `cell.Bind` | [L398](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L398) |
| `cell.RefreshTip` | [L438](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L438) |
| `cell.ShowTip` | [L456](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L456) |
| `cell.EnsureUpgrade` | [L486](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L486) |
| `card.BindProposal` | [L515](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L515) |
| `cardcontrol.RefreshTip` | [L522](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L522) |
| `A.UpdateUI` | [L636](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L636) |
| `A.PrepareLogisticsSearch` | [L809](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L809) |
| `A.Toggle` | [L842](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L842) |
| `A.AttachButton` | [L856](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L856) |
| `SlashCmdList.FLUXAUCTIONRESTOCK` | [L903](../../Inventory/Restock/Auction/FluxAuctionRestockUI.lua#L903) |

### Inventory/Restock/Auction/FluxAuctionRestockVendorCatalog.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `catalog.Has` | [L13082](../../Inventory/Restock/Auction/FluxAuctionRestockVendorCatalog.lua#L13082) |
| `catalog.GetTerms` | [L13086](../../Inventory/Restock/Auction/FluxAuctionRestockVendorCatalog.lua#L13086) |
| `catalog.Get` | [L13091](../../Inventory/Restock/Auction/FluxAuctionRestockVendorCatalog.lua#L13091) |

### Inventory/Restock/Bank/FluxBankRestock.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `BR.IsAutoEnabled` | [L859](../../Inventory/Restock/Bank/FluxBankRestock.lua#L859) |
| `BR.SetAutoEnabled` | [L863](../../Inventory/Restock/Bank/FluxBankRestock.lua#L863) |
| `BR.IsRunning` | [L867](../../Inventory/Restock/Bank/FluxBankRestock.lua#L867) |
| `BR.RegisterSessionEndCallback` | [L1783](../../Inventory/Restock/Bank/FluxBankRestock.lua#L1783) |
| `BR.Start` | [L1913](../../Inventory/Restock/Bank/FluxBankRestock.lua#L1913) |
| `BR.StartLogistics` | [L2009](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2009) |
| `BR.Stop` | [L2024](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2024) |
| `BR.RunManual` | [L2044](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2044) |
| `BR.CanAuctionFollowup` | [L2065](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2065) |
| `BR.RunAuctionFollowup` | [L2077](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2077) |
| `BR.GetPendingSummary` | [L2170](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2170) |
| `BR.CanRunNow` | [L2212](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2212) |
| `BR.GetCachedCanRunNow` | [L2222](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2222) |
| `BR.InvalidateCanRunCache` | [L2234](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2234) |
| `BR.GetProgress` | [L2242](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2242) |
| `BR.GetTooltipItems` | [L2256](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2256) |
| `BR.RunFastButtonRefresh` | [L2299](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2299) |
| `BR.CancelIdleCanRunWork` | [L2339](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2339) |
| `BR.RunLiveButtonRefresh` | [L2345](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2345) |
| `BR.RunMovePlanSmokeTest` | [L2445](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2445) |
| `BR.RunSimRegression` | [L2691](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2691) |
| `BR.IsDebug` | [L2715](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2715) |
| `BR.SetDebug` | [L2720](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2720) |
| `BR.DebugDumpSession` | [L2727](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2727) |
| `BR.Debug` | [L2734](../../Inventory/Restock/Bank/FluxBankRestock.lua#L2734) |

### Inventory/Restock/Bank/FluxBankRestockButton.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Button.GetControl` | [L457](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L457) |
| `Button.Refresh` | [L461](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L461) |
| `Button.RefreshIdle` | [L484](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L484) |
| `Button.RefreshLive` | [L504](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L504) |
| `Button.FindBaganatorBankView` | [L527](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L527) |
| `Button.ReleaseBaganatorFooter` | [L694](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L694) |
| `Button.AttachToBaganatorBank` | [L770](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L770) |
| `Button.AttachToBank` | [L895](../../Inventory/Restock/Bank/FluxBankRestockButton.lua#L895) |

### Inventory/Restock/Bank/FluxBankRestockDebug.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Dbg.IsEnabled` | [L147](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L147) |
| `Dbg.GetVerbosity` | [L151](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L151) |
| `Dbg.SetVerbosity` | [L155](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L155) |
| `Dbg.SetEnabled` | [L173](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L173) |
| `Dbg.Toggle` | [L182](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L182) |
| `Dbg.SetCategory` | [L186](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L186) |
| `Dbg.PrintImportant` | [L197](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L197) |
| `Dbg.Print` | [L209](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L209) |
| `Dbg.PrintThrottled` | [L228](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L228) |
| `Dbg.FormatStep` | [L259](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L259) |
| `Dbg.FormatAction` | [L275](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L275) |
| `Dbg.FormatResult` | [L296](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L296) |
| `Dbg.FormatTask` | [L314](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L314) |
| `Dbg.DumpLiveScan` | [L371](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L371) |
| `Dbg.DumpSession` | [L484](../../Inventory/Restock/Bank/FluxBankRestockDebug.lua#L484) |

### Inventory/Restock/Bank/FluxBankRestockInventory.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Inventory.SnapshotContainers` | [L62](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L62) |
| `Inventory.SnapshotPlayerBags` | [L90](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L90) |
| `Inventory.SnapshotBank` | [L94](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L94) |
| `Inventory.MatchItemID` | [L99](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L99) |
| `Inventory.MatchTierKind` | [L107](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L107) |
| `Inventory.FindBestFit` | [L115](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L115) |
| `Inventory.HasEmptyBagSlot` | [L162](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L162) |
| `Inventory.SlotKey` | [L183](../../Inventory/Restock/Bank/FluxBankRestockInventory.lua#L183) |

### Inventory/Restock/Bank/FluxBankRestockLedger.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Ledger.Reset` | [L29](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L29) |
| `Ledger.Reserve` | [L34](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L34) |
| `Ledger.Confirm` | [L53](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L53) |
| `Ledger.Release` | [L63](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L63) |
| `Ledger.MarkSkipped` | [L80](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L80) |
| `Ledger.SetCooldown` | [L89](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L89) |
| `Ledger.ClearSkipped` | [L101](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L101) |
| `Ledger.IsReserved` | [L114](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L114) |
| `Ledger.IsSelectable` | [L125](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L125) |
| `Ledger.HasAnyReserved` | [L152](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L152) |
| `Ledger.ClearStale` | [L161](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L161) |
| `Ledger.ReleaseAll` | [L173](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L173) |
| `Ledger.WipeSkipped` | [L177](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L177) |
| `Ledger.IsSkippedStack` | [L185](../../Inventory/Restock/Bank/FluxBankRestockLedger.lua#L185) |

### Inventory/Restock/Bank/FluxBankRestockMoveContext.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Ctx.GetSlotQuantity` | [L42](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L42) |
| `Ctx.IsSlotLocked` | [L54](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L54) |
| `Ctx.CursorHasItem` | [L63](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L63) |
| `Ctx.GetCursorCount` | [L73](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L73) |
| `Ctx.SourceAcked` | [L81](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L81) |
| `Ctx.SplitSucceededBySource` | [L86](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L86) |
| `Ctx.SplitLooksUnchanged` | [L95](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L95) |
| `Ctx.ClearCursor` | [L101](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L101) |
| `Ctx.ReturnToSource` | [L112](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L112) |
| `Ctx.UseWhole` | [L132](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L132) |
| `Ctx.Split` | [L147](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L147) |
| `Ctx.SplitBag` | [L165](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L165) |
| `Ctx.Place` | [L188](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L188) |
| `Ctx.PickupWhole` | [L205](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L205) |
| `Ctx.SplitPending` | [L219](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L219) |
| `Ctx.FindBagSplitSource` | [L228](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L228) |
| `Ctx.BagStacksLocked` | [L258](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L258) |
| `Ctx.FindEmptyBankSlot` | [L274](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L274) |
| `Ctx.TryBankSplitPlace` | [L305](../../Inventory/Restock/Bank/FluxBankRestockMoveContext.lua#L305) |

### Inventory/Restock/Bank/FluxBankRestockMoveExec.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Exec.Reset` | [L1627](../../Inventory/Restock/Bank/FluxBankRestockMoveExec.lua#L1627) |
| `Exec.Start` | [L1638](../../Inventory/Restock/Bank/FluxBankRestockMoveExec.lua#L1638) |
| `Exec.Stop` | [L1671](../../Inventory/Restock/Bank/FluxBankRestockMoveExec.lua#L1671) |
| `Exec.IsActive` | [L1683](../../Inventory/Restock/Bank/FluxBankRestockMoveExec.lua#L1683) |
| `Exec.OnSplitRejected` | [L1687](../../Inventory/Restock/Bank/FluxBankRestockMoveExec.lua#L1687) |
| `Exec.Wake` | [L1714](../../Inventory/Restock/Bank/FluxBankRestockMoveExec.lua#L1714) |

### Inventory/Restock/Bank/FluxBankRestockMovePlan.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Plan.Build` | [L243](../../Inventory/Restock/Bank/FluxBankRestockMovePlan.lua#L243) |

### Inventory/Restock/Bank/FluxBankRestockMoves.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Moves.UseWholeStackWithVerify` | [L44](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L44) |
| `Moves.ExecuteSlotMove` | [L78](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L78) |
| `Moves.ExecuteWholeStackToSlot` | [L154](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L154) |
| `Moves.GetSlotCount` | [L186](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L186) |
| `Moves.CursorHasItem` | [L200](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L200) |
| `Moves.CanContinueBurst` | [L204](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L204) |
| `Moves.ClearCursor` | [L208](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L208) |
| `Moves.IssueSplit` | [L212](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L212) |
| `Moves.ScanBankFor` | [L227](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L227) |
| `Moves.CheckBagSpace` | [L263](../../Inventory/Restock/Bank/FluxBankRestockMoves.lua#L263) |

### Inventory/Restock/Bank/FluxBankRestockNeed.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Need.BuildFromTasks` | [L13](../../Inventory/Restock/Bank/FluxBankRestockNeed.lua#L13) |
| `Need.Credit` | [L37](../../Inventory/Restock/Bank/FluxBankRestockNeed.lua#L37) |
| `Need.TotalRemaining` | [L60](../../Inventory/Restock/Bank/FluxBankRestockNeed.lua#L60) |

### Inventory/Restock/Bank/FluxBankRestockRules.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Rules.ComputeWithdrawTarget` | [L41](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L41) |
| `Rules.ComputeWithdrawAmount` | [L85](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L85) |
| `Rules.ResolveWithdrawAmount` | [L102](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L102) |
| `Rules.GetChargeMaxAllowed` | [L107](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L107) |
| `Rules.ChargeWithdrawWouldOvershoot` | [L114](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L114) |
| `Rules.PickChargeWithdrawStack` | [L129](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L129) |
| `Rules.HasMergeBankSupply` | [L172](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L172) |
| `Rules.PickStackWithdrawStack` | [L363](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L363) |
| `Rules.ResolveNextStep` | [L541](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L541) |
| `Rules.StepWouldOvershoot` | [L881](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L881) |
| `Rules.ClampStep` | [L899](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L899) |
| `Rules.FindBagConsolidateStep` | [L932](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L932) |
| `Rules.DeriveExecKind` | [L1062](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L1062) |
| `Rules.NeedsMoverLane` | [L1119](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L1119) |
| `Rules.CanBurstExecute` | [L1125](../../Inventory/Restock/Bank/FluxBankRestockRules.lua#L1125) |

### Inventory/Restock/Core/FluxRestockList.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FV.AddRestockItem` | [L33](../../Inventory/Restock/Core/FluxRestockList.lua#L33) |
| `FV.RemoveRestockItem` | [L57](../../Inventory/Restock/Core/FluxRestockList.lua#L57) |
| `FV.SetRestockTarget` | [L73](../../Inventory/Restock/Core/FluxRestockList.lua#L73) |
| `FV.GetRestockTargetForItem` | [L97](../../Inventory/Restock/Core/FluxRestockList.lua#L97) |
| `FV.GetRestockItemFlags` | [L103](../../Inventory/Restock/Core/FluxRestockList.lua#L103) |
| `FV.SetRestockItemFlag` | [L117](../../Inventory/Restock/Core/FluxRestockList.lua#L117) |
| `FV.DismissRestockReagent` | [L138](../../Inventory/Restock/Core/FluxRestockList.lua#L138) |
| `FV.GetRestockShowNotSold` | [L154](../../Inventory/Restock/Core/FluxRestockList.lua#L154) |
| `FV.SetRestockShowNotSold` | [L158](../../Inventory/Restock/Core/FluxRestockList.lua#L158) |
| `FV.SetRestockFoodWaterTarget` | [L192](../../Inventory/Restock/Core/FluxRestockList.lua#L192) |
| `FV.SetRestockCombatTarget` | [L199](../../Inventory/Restock/Core/FluxRestockList.lua#L199) |
| `FV.GetTierCountBankFlag` | [L206](../../Inventory/Restock/Core/FluxRestockList.lua#L206) |
| `FV.SetTierCountBankFlag` | [L211](../../Inventory/Restock/Core/FluxRestockList.lua#L211) |
| `FV.ResetTierReference` | [L218](../../Inventory/Restock/Core/FluxRestockList.lua#L218) |
| `List.CancelSpellReagentCacheWarm` | [L344](../../Inventory/Restock/Core/FluxRestockList.lua#L344) |
| `List.InvalidateSpellReagentCache` | [L347](../../Inventory/Restock/Core/FluxRestockList.lua#L347) |
| `List.OnActiveReagentsFinalized` | [L388](../../Inventory/Restock/Core/FluxRestockList.lua#L388) |
| `FV.IsStaticSpellReagentItem` | [L435](../../Inventory/Restock/Core/FluxRestockList.lua#L435) |
| `FV.IsKnownSpellReagentItem` | [L455](../../Inventory/Restock/Core/FluxRestockList.lua#L455) |
| `FV.IsSpellReagentItem` | [L459](../../Inventory/Restock/Core/FluxRestockList.lua#L459) |
| `List.RecordMerchantPrices` | [L518](../../Inventory/Restock/Core/FluxRestockList.lua#L518) |
| `List.GetItemUnitPrice` | [L551](../../Inventory/Restock/Core/FluxRestockList.lua#L551) |
| `List.GetItemUnitPriceFluxRestock.GetTargetQuantity` | [L575](../../Inventory/Restock/Core/FluxRestockList.lua#L575) |
| `endFluxRestock.SetTargetQuantity` | [L576](../../Inventory/Restock/Core/FluxRestockList.lua#L576) |
| `endFluxRestock.GetRestockCost` | [L577](../../Inventory/Restock/Core/FluxRestockList.lua#L577) |
| `endFluxRestock.IsKnownSpellReagentItem` | [L593](../../Inventory/Restock/Core/FluxRestockList.lua#L593) |
| `endFluxRestock.IsStaticSpellReagentItem` | [L594](../../Inventory/Restock/Core/FluxRestockList.lua#L594) |
| `endFluxRestock.IsSpellReagentItem` | [L595](../../Inventory/Restock/Core/FluxRestockList.lua#L595) |
| `endFluxRestock.InvalidateSpellReagentCache` | [L596](../../Inventory/Restock/Core/FluxRestockList.lua#L596) |
| `FV.InvalidateRestockOptionsPanelCache` | [L723](../../Inventory/Restock/Core/FluxRestockList.lua#L723) |
| `FV.GetRestockTargetItems` | [L728](../../Inventory/Restock/Core/FluxRestockList.lua#L728) |
| `FV.HasAnyRestockTargets` | [L942](../../Inventory/Restock/Core/FluxRestockList.lua#L942) |
| `FV.HasTemporaryVendorTargets` | [L970](../../Inventory/Restock/Core/FluxRestockList.lua#L970) |
| `FV.IsRestockEntrySoldAtVendor` | [L976](../../Inventory/Restock/Core/FluxRestockList.lua#L976) |
| `FV.FilterRestockListForVendor` | [L997](../../Inventory/Restock/Core/FluxRestockList.lua#L997) |
| `FV.SortRestockEntriesByVendorAvailability` | [L1014](../../Inventory/Restock/Core/FluxRestockList.lua#L1014) |
| `FV.GetRestockVendorItems` | [L1033](../../Inventory/Restock/Core/FluxRestockList.lua#L1033) |
| `FV.RefreshRestockCacheEntries` | [L1073](../../Inventory/Restock/Core/FluxRestockList.lua#L1073) |
| `FV.HasRestockNeeded` | [L1167](../../Inventory/Restock/Core/FluxRestockList.lua#L1167) |
| `FV.GetRestockTotalCost` | [L1177](../../Inventory/Restock/Core/FluxRestockList.lua#L1177) |
| `FV.RefreshMerchantOptionsCheckboxes` | [L1194](../../Inventory/Restock/Core/FluxRestockList.lua#L1194) |
| `Registry.InvalidateBankTargetsCache` | [L1246](../../Inventory/Restock/Core/FluxRestockList.lua#L1246) |
| `Registry.RegisterProvider` | [L1251](../../Inventory/Restock/Core/FluxRestockList.lua#L1251) |
| `Registry.UnregisterProvider` | [L1259](../../Inventory/Restock/Core/FluxRestockList.lua#L1259) |
| `Registry.GetBankTargets` | [L1310](../../Inventory/Restock/Core/FluxRestockList.lua#L1310) |
| `Registry.GetBankTargetList` | [L1328](../../Inventory/Restock/Core/FluxRestockList.lua#L1328) |
| `Registry.GetItemMaxStack` | [L1345](../../Inventory/Restock/Core/FluxRestockList.lua#L1345) |
| `Registry.CountItemInBank` | [L1356](../../Inventory/Restock/Core/FluxRestockList.lua#L1356) |
| `Registry.GetSlotCharges` | [L1486](../../Inventory/Restock/Core/FluxRestockList.lua#L1486) |
| `Registry.GetChargeInfo` | [L1567](../../Inventory/Restock/Core/FluxRestockList.lua#L1567) |
| `Registry.IsChargeItem` | [L1628](../../Inventory/Restock/Core/FluxRestockList.lua#L1628) |
| `Registry.GetItemMaxCharges` | [L1650](../../Inventory/Restock/Core/FluxRestockList.lua#L1650) |
| `Registry.GetChargeAwareCount` | [L1668](../../Inventory/Restock/Core/FluxRestockList.lua#L1668) |

### Inventory/Restock/Core/FluxRestockPolicy.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Policy.GetMode` | [L76](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L76) |
| `Policy.GetRevision` | [L81](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L81) |
| `Policy.Subscribe` | [L85](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L85) |
| `Policy.NotifyChanged` | [L91](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L91) |
| `Policy.SetMode` | [L109](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L109) |
| `Policy.GetManaged` | [L118](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L118) |
| `Policy.SetManaged` | [L122](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L122) |
| `Policy.IsPlannerRegistered` | [L131](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L131) |
| `Policy.AllowsPassive` | [L135](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L135) |
| `Policy.IncludesMode` | [L140](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L140) |
| `Policy.RuleID` | [L151](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L151) |
| `Policy.Resolve` | [L160](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L160) |
| `Policy.GetActor` | [L217](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L217) |
| `Policy.GetTrigger` | [L221](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L221) |
| `Policy.SetTrigger` | [L226](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L226) |
| `Policy.DemandForEntry` | [L238](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L238) |
| `Policy.ApplyTierOverlap` | [L285](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L285) |
| `Policy.GetDemands` | [L314](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L314) |
| `Policy.GetDemand` | [L336](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L336) |
| `Policy.IsCraftMaterialProtected` | [L365](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L365) |
| `Policy.RegisterPlanner` | [L369](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L369) |
| `Policy.NotifyCoverageChanged` | [L380](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L380) |
| `Policy.GetReservedSupply` | [L385](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L385) |
| `Policy.Request` | [L399](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L399) |
| `Policy.IsWorkflowBusy` | [L428](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L428) |
| `Policy.GetAcquisitionRequirements` | [L477](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L477) |
| `Policy.AcquireRequirement` | [L499](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L499) |
| `Policy.CanBuyVendorRequirements` | [L512](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L512) |
| `Policy.BuyVendorRequirements` | [L524](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L524) |
| `Policy.GetShoppingRequirements` | [L533](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L533) |
| `Policy.OpenAuctionRequirement` | [L565](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L565) |
| `Policy.CreateActions` | [L576](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L576) |
| `Policy.GetVendorPriceEstimate` | [L640](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L640) |
| `Policy.GetAcquisitions` | [L657](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L657) |
| `Policy.AllowsAutomaticVendorPurchase` | [L686](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L686) |
| `Policy.ExecuteAcquisition` | [L691](../../Inventory/Restock/Core/FluxRestockPolicy.lua#L691) |

### Inventory/Restock/Core/FluxRestockSession.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Session.NotifyItemsRemoved` | [L15](../../Inventory/Restock/Core/FluxRestockSession.lua#L15) |
| `Session.OnMerchantOpen` | [L42](../../Inventory/Restock/Core/FluxRestockSession.lua#L42) |
| `Session.OnMerchantClose` | [L46](../../Inventory/Restock/Core/FluxRestockSession.lua#L46) |
| `Session.OnBankOpen` | [L49](../../Inventory/Restock/Core/FluxRestockSession.lua#L49) |
| `Session.OnBankClose` | [L53](../../Inventory/Restock/Core/FluxRestockSession.lua#L53) |
| `Session.ApplyRemovalOnlyClose` | [L61](../../Inventory/Restock/Core/FluxRestockSession.lua#L61) |

### Inventory/Restock/Core/FluxRestockSettings.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `S.Get` | [L209](../../Inventory/Restock/Core/FluxRestockSettings.lua#L209) |
| `FluxVendorAuto.EnsureSettings` | [L244](../../Inventory/Restock/Core/FluxRestockSettings.lua#L244) |
| `FluxVendorAuto.GetSettings` | [L248](../../Inventory/Restock/Core/FluxRestockSettings.lua#L248) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.NotifyTierCountsOnly` | [L28](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L28) |
| `Tiers.RegisterCountsOnlyHandler` | [L32](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L32) |
| `Tiers.Init` | [L64](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L64) |
| `Combat.GetTarget` | [L244](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L244) |
| `Combat.SetTarget` | [L247](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L247) |
| `Combat.GetCurrentCount` | [L250](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L250) |
| `Combat.GetBankCountForKind` | [L253](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L253) |
| `Combat.IsTierEligible` | [L256](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L256) |
| `Combat.RememberOwnedTiers` | [L259](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L259) |
| `Combat.ApplyVendorTierStatusToEntry` | [L262](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L262) |
| `Combat.PrepareInferiorForRestock` | [L282](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L282) |
| `Combat.GetRestockState` | [L285](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L285) |
| `Combat.ToggleEditBox` | [L292](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L292) |
| `Combat.WireRestockClick` | [L297](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L297) |
| `Combat.AppendRestockTooltipLines` | [L302](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L302) |
| `FFWR.GetTierCount` | [L309](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L309) |
| `FFWR.CountBankForRestockKind` | [L312](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L312) |
| `FFWR.GetTargets` | [L315](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L315) |
| `FFWR.IsEligible` | [L321](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L321) |
| `FFWR.IsWaterEligible` | [L324](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L324) |
| `FFWR.ToggleEditBox` | [L327](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L327) |
| `FFWR.ApplyVendorTierStatusToEntry` | [L332](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L332) |
| `FFWR.VendorHasTierFoodWater` | [L335](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L335) |
| `FFWR.GetVendorTierInfo` | [L340](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L340) |
| `FluxNCFoodWaterRestockUI.ToggleEditBox` | [L346](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L346) |
| `FluxNCFoodWaterRestockUI.SuppressCheckedVisual` | [L351](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L351) |
| `JunkSync.Schedule` | [L360](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L360) |
| `JunkSync.RunNow` | [L363](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L363) |
| `JunkSync.GetInferiorTierReferences` | [L366](../../Inventory/Restock/Core/Tiers/FluxRestockTiers.lua#L366) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_Bank.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.InvalidateBankKindStacksIndex` | [L128](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Bank.lua#L128) |
| `Tiers.FindBankStacksForKind` | [L133](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Bank.lua#L133) |
| `Tiers.SumBankStacksForKind` | [L149](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Bank.lua#L149) |
| `Tiers.GetBankRestockEntries` | [L157](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Bank.lua#L157) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.CancelInferiorPass` | [L250](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L250) |
| `Tiers.RecomputeInferior` | [L274](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L274) |
| `Tiers.BumpVendorSeenGeneration` | [L376](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L376) |
| `Tiers.IsInferiorPassComplete` | [L381](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L381) |
| `Tiers.EnsureInferiorMarksForVendor` | [L385](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L385) |
| `Tiers.RunVendorTierAndInferiorPass` | [L421](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L421) |
| `Tiers.TryMarkAddedItems` | [L453](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L453) |
| `Tiers.TryUnmarkRemovedItems` | [L530](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L530) |
| `Tiers.ItemIsUpgradeInferiorForKinds` | [L562](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L562) |
| `Tiers.HasUpgradeInferiorForKinds` | [L589](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L589) |
| `Tiers.BagsHaveInferiorForPendingKinds` | [L605](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L605) |
| `Tiers.ForcePublishInferiorForKinds` | [L644](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L644) |
| `Tiers.RequestRecompute` | [L696](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L696) |
| `Tiers.TryRunDeferredLoginSettle` | [L791](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L791) |
| `Tiers.RunPulseEndLoginSettle` | [L795](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Inferior.lua#L795) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.GetTierIcon` | [L53](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L53) |
| `Tiers.GetKindLabel` | [L57](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L57) |
| `P.Settings` | [L61](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L61) |
| `P.KindStore` | [L65](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L65) |
| `P.RoundTier` | [L79](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L79) |
| `P.After` | [L88](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L88) |
| `P.Inv` | [L98](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L98) |
| `P.IC` | [L102](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L102) |
| `P.Best` | [L106](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L106) |
| `P.ClassifyMod` | [L110](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L110) |
| `P.FJ` | [L114](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L114) |
| `P.GetSavedTier` | [L118](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L118) |
| `P.SetSavedTier` | [L135](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L135) |
| `P.GetBagCacheGen` | [L160](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L160) |
| `P.GetMerchantCacheGen` | [L168](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L168) |
| `P.IsMerchantFrameOpen` | [L176](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L176) |
| `Tiers.InvalidateTierQueryCache` | [L180](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L180) |
| `Tiers.InvalidateTooltipDisplayCache` | [L195](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L195) |
| `Tiers.IsTierCountPending` | [L204](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L204) |
| `Tiers.FlushTierCountRefresh` | [L208](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L208) |
| `Tiers.CancelPendingRecompute` | [L212](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L212) |
| `Tiers.CancelBackgroundWork` | [L216](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Init.lua#L216) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `P.ClassifyItem` | [L263](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L263) |
| `P.ClassificationForTierCount` | [L268](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L268) |
| `P.TierAxisValue` | [L300](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L300) |
| `Tiers.Classify` | [L304](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L304) |
| `P.MerchantItemLink` | [L309](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L309) |
| `P.ClassifyMerchantItem` | [L323](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L323) |
| `P.ScanVendorBestPurchasable` | [L405](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L405) |
| `Tiers.GetItemTierValue` | [L430](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L430) |
| `Tiers.GetBagOwnedTier` | [L436](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L436) |
| `Tiers.GetOwnedTier` | [L464](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L464) |
| `Tiers.GetJunkReferenceTier` | [L508](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L508) |
| `Tiers.GetEffectiveReferenceTier` | [L563](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L563) |
| `Tiers.GetReferenceTier` | [L606](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L606) |
| `Tiers.RememberOwnedTiers` | [L616](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L616) |
| `Tiers.ResetTierReference` | [L624](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L624) |
| `P.GetVendorBestTier` | [L645](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L645) |
| `Tiers.GetInferiorReferenceTier` | [L650](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L650) |
| `P.GetTierRestockThreshold` | [L678](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L678) |
| `P.IsTierItemUsable` | [L698](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L698) |
| `P.ItemMatchesTier` | [L713](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L713) |
| `P.ItemMatchesTierForBank` | [L734](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L734) |
| `P.ItemMatchesTierLooseForBank` | [L745](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L745) |
| `Tiers.ItemMatchesRestockKind` | [L786](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L786) |
| `Tiers.StackMatchesBankRestockKind` | [L824](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L824) |
| `Tiers.GetTierCount` | [L960](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L960) |
| `P.GetTierCountForRestockList` | [L965](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L965) |
| `Tiers.GetSnapshotTierCount` | [L972](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L972) |
| `Tiers.GetTierBagTotalForBankRestock` | [L1060](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1060) |
| `P.GetBankTierBagTotal` | [L1075](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1075) |
| `Tiers.GetBankCountForKind` | [L1175](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1175) |
| `P.GetBankCountForRestockList` | [L1190](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1190) |
| `Tiers.GetCachedTooltipReferenceTier` | [L1219](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1219) |
| `Tiers.GetTooltipDisplay` | [L1223](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1223) |
| `Tiers.KindsTouchedByItemID` | [L1231](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Match.lua#L1231) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.GetTarget` | [L8](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L8) |
| `Tiers.SetTarget` | [L16](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L16) |
| `Tiers.GetCountBankFlag` | [L35](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L35) |
| `Tiers.SetCountBankFlag` | [L43](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L43) |
| `Tiers.IsMarkInferiorEnabled` | [L54](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L54) |
| `Tiers.IsCarriedUpgradeRequired` | [L62](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L62) |
| `Tiers.SetCarriedUpgradeRequired` | [L67](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L67) |
| `Tiers.SetMarkInferiorEnabled` | [L82](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L82) |
| `Tiers.IsTierEligible` | [L91](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L91) |
| `Tiers.NeedsTierRestockTargets` | [L108](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L108) |
| `Tiers.ApplyAuctionTierUpgrade` | [L119](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L119) |
| `Tiers.EnsureStores` | [L146](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Settings.lua#L146) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_UI.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.ToggleEditBox` | [L101](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_UI.lua#L101) |
| `Tiers.GetRestockProxyMacro` | [L141](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_UI.lua#L141) |
| `Tiers.WireRestockClick` | [L147](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_UI.lua#L147) |
| `Tiers.AppendRestockTooltipLines` | [L172](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_UI.lua#L172) |

### Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Tiers.GetVendorTierStatus` | [L70](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L70) |
| `Tiers.AppendTierReferenceLines` | [L89](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L89) |
| `Tiers.SeedReferenceFromVendor` | [L111](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L111) |
| `Tiers.ApplyVendorTierUpgrades` | [L151](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L151) |
| `Tiers.RefreshTierReferences` | [L211](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L211) |
| `Tiers.GetVendorUpgradeKinds` | [L223](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L223) |
| `Tiers.PeekVendorUpgradeSession` | [L229](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L229) |
| `Tiers.HasPendingVendorUpgradeRestock` | [L240](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L240) |
| `Tiers.ClearPendingVendorUpgradeKinds` | [L244](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L244) |
| `Tiers.HasPendingMerchantTierClassification` | [L302](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L302) |
| `Tiers.ScheduleVendorTierRefresh` | [L321](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L321) |
| `Tiers.WarmMerchantTierItems` | [L373](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L373) |
| `Tiers.ClearMerchantWarmSet` | [L473](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L473) |
| `Tiers.ClearVendorInferiorSnapshot` | [L481](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L481) |
| `Tiers.NotifyTierReferenceUIRefresh` | [L488](../../Inventory/Restock/Core/Tiers/FluxRestockTiers_Vendor.lua#L488) |

### Inventory/Restock/FluxRestock_Inv.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `RI.API` | [L104](../../Inventory/Restock/FluxRestock_Inv.lua#L104) |
| `RI.IsReady` | [L108](../../Inventory/Restock/FluxRestock_Inv.lua#L108) |
| `RI.IsReliable` | [L113](../../Inventory/Restock/FluxRestock_Inv.lua#L113) |
| `RI.IsBankOpen` | [L121](../../Inventory/Restock/FluxRestock_Inv.lua#L121) |
| `RI.IsBankLive` | [L138](../../Inventory/Restock/FluxRestock_Inv.lua#L138) |
| `RI.HasWarband` | [L152](../../Inventory/Restock/FluxRestock_Inv.lua#L152) |
| `RI.GetCarriedBagIDs` | [L158](../../Inventory/Restock/FluxRestock_Inv.lua#L158) |
| `RI.GetBagContainerIDs` | [L166](../../Inventory/Restock/FluxRestock_Inv.lua#L166) |
| `RI.GetPlayerRestockBagIDs` | [L177](../../Inventory/Restock/FluxRestock_Inv.lua#L177) |
| `RI.GetCharacterBankIDs` | [L185](../../Inventory/Restock/FluxRestock_Inv.lua#L185) |
| `RI.GetWarbandBankIDs` | [L193](../../Inventory/Restock/FluxRestock_Inv.lua#L193) |
| `RI.GetCount` | [L216](../../Inventory/Restock/FluxRestock_Inv.lua#L216) |
| `RI.GetUniqueItems` | [L279](../../Inventory/Restock/FluxRestock_Inv.lua#L279) |
| `RI.Bags.GetUniqueItems` | [L289](../../Inventory/Restock/FluxRestock_Inv.lua#L289) |
| `RI.ForEachLocation` | [L312](../../Inventory/Restock/FluxRestock_Inv.lua#L312) |
| `RI.Find` | [L319](../../Inventory/Restock/FluxRestock_Inv.lua#L319) |
| `RI.GetFirst` | [L327](../../Inventory/Restock/FluxRestock_Inv.lua#L327) |
| `RI.GetBagSnapshotGeneration` | [L335](../../Inventory/Restock/FluxRestock_Inv.lua#L335) |
| `RI.GetFirstFreeBagSlot` | [L346](../../Inventory/Restock/FluxRestock_Inv.lua#L346) |
| `RI.FindFirstBagSlot` | [L363](../../Inventory/Restock/FluxRestock_Inv.lua#L363) |
| `RI.FindBagStacks` | [L371](../../Inventory/Restock/FluxRestock_Inv.lua#L371) |
| `RI.ForEachBagSlot` | [L400](../../Inventory/Restock/FluxRestock_Inv.lua#L400) |
| `RI.GetContainerNumSlots` | [L420](../../Inventory/Restock/FluxRestock_Inv.lua#L420) |
| `RI.GetContainerNumFreeSlots` | [L428](../../Inventory/Restock/FluxRestock_Inv.lua#L428) |
| `RI.CountFreeSlotsInBag` | [L436](../../Inventory/Restock/FluxRestock_Inv.lua#L436) |
| `RI.GetTotalFreeBagSlots` | [L462](../../Inventory/Restock/FluxRestock_Inv.lua#L462) |
| `RI.GetContainerItemInfo` | [L547](../../Inventory/Restock/FluxRestock_Inv.lua#L547) |
| `ns.GetRestockTierSlotReader` | [L583](../../Inventory/Restock/FluxRestock_Inv.lua#L583) |
| `RI.GetContainerItemID` | [L593](../../Inventory/Restock/FluxRestock_Inv.lua#L593) |
| `RI.GetContainerItemLink` | [L611](../../Inventory/Restock/FluxRestock_Inv.lua#L611) |
| `RI.GetContainerItemSnapshot` | [L627](../../Inventory/Restock/FluxRestock_Inv.lua#L627) |
| `RI.ItemExistsInInventory` | [L648](../../Inventory/Restock/FluxRestock_Inv.lua#L648) |
| `RI.IsBankContainer` | [L665](../../Inventory/Restock/FluxRestock_Inv.lua#L665) |
| `RI.PickupContainerItem` | [L674](../../Inventory/Restock/FluxRestock_Inv.lua#L674) |
| `RI.GetLastBankUse` | [L705](../../Inventory/Restock/FluxRestock_Inv.lua#L705) |
| `RI.NoteBankUseAfter` | [L709](../../Inventory/Restock/FluxRestock_Inv.lua#L709) |
| `RI.UseContainerItem` | [L718](../../Inventory/Restock/FluxRestock_Inv.lua#L718) |
| `RI.SplitContainerItemPending` | [L804](../../Inventory/Restock/FluxRestock_Inv.lua#L804) |
| `RI.SplitContainerItem` | [L832](../../Inventory/Restock/FluxRestock_Inv.lua#L832) |
| `RI.SetMerchantOpen` | [L868](../../Inventory/Restock/FluxRestock_Inv.lua#L868) |
| `RI.IsMerchantOpen` | [L872](../../Inventory/Restock/FluxRestock_Inv.lua#L872) |
| `RI.IsAutomationQuiet` | [L885](../../Inventory/Restock/FluxRestock_Inv.lua#L885) |
| `RI.NotifyAutomationPulse` | [L903](../../Inventory/Restock/FluxRestock_Inv.lua#L903) |
| `RI.OnQuietSettled` | [L914](../../Inventory/Restock/FluxRestock_Inv.lua#L914) |
| `RI.IsBagStorm` | [L929](../../Inventory/Restock/FluxRestock_Inv.lua#L929) |
| `RI.NotifyBagStorm` | [L950](../../Inventory/Restock/FluxRestock_Inv.lua#L950) |
| `RI.OnStormSettled` | [L961](../../Inventory/Restock/FluxRestock_Inv.lua#L961) |
| `RI.RegisterStormSettled` | [L976](../../Inventory/Restock/FluxRestock_Inv.lua#L976) |
| `RI.UnregisterStormSettled` | [L983](../../Inventory/Restock/FluxRestock_Inv.lua#L983) |
| `RI.ShouldDeferHeavyWork` | [L987](../../Inventory/Restock/FluxRestock_Inv.lua#L987) |
| `RI.NotifyItemsRemoved` | [L994](../../Inventory/Restock/FluxRestock_Inv.lua#L994) |
| `RI.ForceRefreshBagCounts` | [L997](../../Inventory/Restock/FluxRestock_Inv.lua#L997) |
| `RI.FlushExtraButtonIdentityRefresh` | [L1000](../../Inventory/Restock/FluxRestock_Inv.lua#L1000) |
| `Bank.IsOpen` | [L1048](../../Inventory/Restock/FluxRestock_Inv.lua#L1048) |
| `Bank.IsLive` | [L1062](../../Inventory/Restock/FluxRestock_Inv.lua#L1062) |
| `Bank.GetContainerIDs` | [L1079](../../Inventory/Restock/FluxRestock_Inv.lua#L1079) |
| `Bank.GetScanDebug` | [L1097](../../Inventory/Restock/FluxRestock_Inv.lua#L1097) |
| `Bank.IsModernBank` | [L1133](../../Inventory/Restock/FluxRestock_Inv.lua#L1133) |
| `Bank.HasLegacyBankBags` | [L1137](../../Inventory/Restock/FluxRestock_Inv.lua#L1137) |
| `Bank.HasReagentBag` | [L1152](../../Inventory/Restock/FluxRestock_Inv.lua#L1152) |
| `Bank.IsBankContainer` | [L1156](../../Inventory/Restock/FluxRestock_Inv.lua#L1156) |
| `Bank.GetBankTypeForContainer` | [L1160](../../Inventory/Restock/FluxRestock_Inv.lua#L1160) |
| `Bank.Persist` | [L1249](../../Inventory/Restock/FluxRestock_Inv.lua#L1249) |
| `Bank.ForEachLiveStack` | [L1449](../../Inventory/Restock/FluxRestock_Inv.lua#L1449) |
| `Bank.Refresh` | [L1473](../../Inventory/Restock/FluxRestock_Inv.lua#L1473) |
| `Bank.GetCount` | [L1532](../../Inventory/Restock/FluxRestock_Inv.lua#L1532) |
| `Bank.GetCharacterCounts` | [L1569](../../Inventory/Restock/FluxRestock_Inv.lua#L1569) |
| `Bank.GetWarbandCounts` | [L1585](../../Inventory/Restock/FluxRestock_Inv.lua#L1585) |
| `Bank.GetGeneration` | [L1604](../../Inventory/Restock/FluxRestock_Inv.lua#L1604) |
| `Bank.FindStacks` | [L1611](../../Inventory/Restock/FluxRestock_Inv.lua#L1611) |
| `Bank.ForEachOpenStack` | [L1660](../../Inventory/Restock/FluxRestock_Inv.lua#L1660) |
| `Bank.GetItemLink` | [L1692](../../Inventory/Restock/FluxRestock_Inv.lua#L1692) |
| `Bank.RegisterBankOpen` | [L1710](../../Inventory/Restock/FluxRestock_Inv.lua#L1710) |
| `Bank.RegisterBankClose` | [L1717](../../Inventory/Restock/FluxRestock_Inv.lua#L1717) |
| `Bank.RefreshIfOpen` | [L1724](../../Inventory/Restock/FluxRestock_Inv.lua#L1724) |
| `Bank.RequestLiveRefresh` | [L1734](../../Inventory/Restock/FluxRestock_Inv.lua#L1734) |
| `Bank.SchedulePersist` | [L1738](../../Inventory/Restock/FluxRestock_Inv.lua#L1738) |
| `RI.Notify` | [L1772](../../Inventory/Restock/FluxRestock_Inv.lua#L1772) |
| `RI.Register` | [L1915](../../Inventory/Restock/FluxRestock_Inv.lua#L1915) |
| `RI.Unregister` | [L1927](../../Inventory/Restock/FluxRestock_Inv.lua#L1927) |

### Inventory/Restock/Junk/FluxJunk.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FJ.Init` | [L117](../../Inventory/Restock/Junk/FluxJunk.lua#L117) |
| `FJ.GetFilters` | [L121](../../Inventory/Restock/Junk/FluxJunk.lua#L121) |
| `FJ.GetDisplay` | [L125](../../Inventory/Restock/Junk/FluxJunk.lua#L125) |
| `FJ.IsExplicitUseful` | [L142](../../Inventory/Restock/Junk/FluxJunk.lua#L142) |
| `FJ.IsExplicitJunk` | [L153](../../Inventory/Restock/Junk/FluxJunk.lua#L153) |
| `FJ.IsManualRestockItem` | [L186](../../Inventory/Restock/Junk/FluxJunk.lua#L186) |
| `FJ.SetInferiorSet` | [L233](../../Inventory/Restock/Junk/FluxJunk.lua#L233) |
| `FJ.IsUpgradeInferior` | [L289](../../Inventory/Restock/Junk/FluxJunk.lua#L289) |
| `FJ.MarkUpgradeInferior` | [L295](../../Inventory/Restock/Junk/FluxJunk.lua#L295) |
| `FJ.HasUpgradeInferiorEntries` | [L320](../../Inventory/Restock/Junk/FluxJunk.lua#L320) |
| `FJ.AnyUpgradeInferiorInBags` | [L326](../../Inventory/Restock/Junk/FluxJunk.lua#L326) |
| `FJ.ForEachUpgradeInferiorItemID` | [L347](../../Inventory/Restock/Junk/FluxJunk.lua#L347) |
| `FJ.UnmarkUpgradeInferior` | [L354](../../Inventory/Restock/Junk/FluxJunk.lua#L354) |
| `FJ.ClearUpgradeInferiorList` | [L363](../../Inventory/Restock/Junk/FluxJunk.lua#L363) |
| `FJ.InvalidateRules` | [L374](../../Inventory/Restock/Junk/FluxJunk.lua#L374) |
| `FJ.InvalidateItemRules` | [L383](../../Inventory/Restock/Junk/FluxJunk.lua#L383) |
| `FJ.OnItemDataLoaded` | [L393](../../Inventory/Restock/Junk/FluxJunk.lua#L393) |
| `FJ.IsConjuredConsumable` | [L516](../../Inventory/Restock/Junk/FluxJunk.lua#L516) |
| `FJ.IsLowConsumable` | [L534](../../Inventory/Restock/Junk/FluxJunk.lua#L534) |
| `FJ.IsFiltered` | [L678](../../Inventory/Restock/Junk/FluxJunk.lua#L678) |
| `FJ.IsJunk` | [L689](../../Inventory/Restock/Junk/FluxJunk.lua#L689) |
| `FJ.IsJunkForDisplay` | [L713](../../Inventory/Restock/Junk/FluxJunk.lua#L713) |
| `FJ.IsBlizzardVendorJunk` | [L784](../../Inventory/Restock/Junk/FluxJunk.lua#L784) |
| `FJ.NativeJunkCount` | [L829](../../Inventory/Restock/Junk/FluxJunk.lua#L829) |
| `FJ.HasItemInPlayerBags` | [L841](../../Inventory/Restock/Junk/FluxJunk.lua#L841) |
| `FJ.FindBagSlot` | [L846](../../Inventory/Restock/Junk/FluxJunk.lua#L846) |
| `FJ.IterateJunk` | [L931](../../Inventory/Restock/Junk/FluxJunk.lua#L931) |
| `FJ.IterateUpgradeInferiorFast` | [L941](../../Inventory/Restock/Junk/FluxJunk.lua#L941) |
| `FJ.SetUpgradeInferiorKindFilter` | [L957](../../Inventory/Restock/Junk/FluxJunk.lua#L957) |
| `FJ.ClearUpgradeInferiorKindFilter` | [L962](../../Inventory/Restock/Junk/FluxJunk.lua#L962) |
| `FJ.HasUpgradeInferiorForKinds` | [L967](../../Inventory/Restock/Junk/FluxJunk.lua#L967) |
| `FJ.InvalidateJunkWorklist` | [L1025](../../Inventory/Restock/Junk/FluxJunk.lua#L1025) |
| `FJ.IsSlotProtectedFromSell` | [L1029](../../Inventory/Restock/Junk/FluxJunk.lua#L1029) |
| `FJ.BuildJunkSlotWorklist` | [L1038](../../Inventory/Restock/Junk/FluxJunk.lua#L1038) |
| `FJ.EnsureJunkWorklist` | [L1061](../../Inventory/Restock/Junk/FluxJunk.lua#L1061) |
| `FJ.IterateJunkWorklist` | [L1070](../../Inventory/Restock/Junk/FluxJunk.lua#L1070) |
| `FJ.RemoveJunkSlotFromWorklist` | [L1087](../../Inventory/Restock/Junk/FluxJunk.lua#L1087) |
| `FJ.HasJunkWorklistRemaining` | [L1106](../../Inventory/Restock/Junk/FluxJunk.lua#L1106) |
| `FJ.GetUpgradeInferiorSlotCount` | [L1112](../../Inventory/Restock/Junk/FluxJunk.lua#L1112) |
| `FJ.InvalidateJunkSlotCount` | [L1132](../../Inventory/Restock/Junk/FluxJunk.lua#L1132) |
| `FJ.GetJunkSlotCount` | [L1138](../../Inventory/Restock/Junk/FluxJunk.lua#L1138) |
| `FJ.GetJunkSlotCountFast` | [L1142](../../Inventory/Restock/Junk/FluxJunk.lua#L1142) |
| `FJ.RefreshJunkSlotCountFast` | [L1150](../../Inventory/Restock/Junk/FluxJunk.lua#L1150) |
| `FJ.AdjustJunkSlotCount` | [L1154](../../Inventory/Restock/Junk/FluxJunk.lua#L1154) |
| `FJ.RegisterJunkCountListener` | [L1162](../../Inventory/Restock/Junk/FluxJunk.lua#L1162) |
| `FJ.OnBagSnapshotDiff` | [L1167](../../Inventory/Restock/Junk/FluxJunk.lua#L1167) |
| `FJ.AnyJunkInBags` | [L1178](../../Inventory/Restock/Junk/FluxJunk.lua#L1178) |
| `FJ.AnyExplicitJunkInBags` | [L1185](../../Inventory/Restock/Junk/FluxJunk.lua#L1185) |
| `FJ.AnyBlizzardVendorJunkInBags` | [L1202](../../Inventory/Restock/Junk/FluxJunk.lua#L1202) |
| `FJ.HasSellableJunkForButton` | [L1233](../../Inventory/Restock/Junk/FluxJunk.lua#L1233) |
| `FJ.RefreshSellableJunkButtonState` | [L1258](../../Inventory/Restock/Junk/FluxJunk.lua#L1258) |
| `FJ.GetSellButtonStats` | [L1267](../../Inventory/Restock/Junk/FluxJunk.lua#L1267) |
| `FJ.InvalidateSellButtonStats` | [L1303](../../Inventory/Restock/Junk/FluxJunk.lua#L1303) |
| `FJ.GetSellReport` | [L1308](../../Inventory/Restock/Junk/FluxJunk.lua#L1308) |
| `FJ.OnCraftMaterialProtectionChanged` | [L1327](../../Inventory/Restock/Junk/FluxJunk.lua#L1327) |
| `FJ.FireListChanged` | [L1334](../../Inventory/Restock/Junk/FluxJunk.lua#L1334) |
| `FJ.RegisterListChanged` | [L1348](../../Inventory/Restock/Junk/FluxJunk.lua#L1348) |
| `FJ.NotifyVisualRefresh` | [L1353](../../Inventory/Restock/Junk/FluxJunk.lua#L1353) |
| `FJ.RegisterVisualRefresh` | [L1359](../../Inventory/Restock/Junk/FluxJunk.lua#L1359) |
| `FJ.RefreshJunkVisuals` | [L1364](../../Inventory/Restock/Junk/FluxJunk.lua#L1364) |
| `FJ.ToggleJunk` | [L1374](../../Inventory/Restock/Junk/FluxJunk.lua#L1374) |
| `FJ.AddJunk` | [L1388](../../Inventory/Restock/Junk/FluxJunk.lua#L1388) |
| `FJ.MarkUseful` | [L1396](../../Inventory/Restock/Junk/FluxJunk.lua#L1396) |
| `FJ.ForgetJunk` | [L1404](../../Inventory/Restock/Junk/FluxJunk.lua#L1404) |
| `FJ.ClearAutoJunkMark` | [L1414](../../Inventory/Restock/Junk/FluxJunk.lua#L1414) |
| `FJ.InvalidateJunkTabListCache` | [L1435](../../Inventory/Restock/Junk/FluxJunk.lua#L1435) |
| `FJ.GetExplicitJunkList` | [L1460](../../Inventory/Restock/Junk/FluxJunk.lua#L1460) |
| `FJ.GetUsefulList` | [L1475](../../Inventory/Restock/Junk/FluxJunk.lua#L1475) |
| `FJ.GetAutoJunkList` | [L1494](../../Inventory/Restock/Junk/FluxJunk.lua#L1494) |
| `FJ.GetJunkTabList` | [L1515](../../Inventory/Restock/Junk/FluxJunk.lua#L1515) |
| `FJ.RebuildJunkTabListCache` | [L1540](../../Inventory/Restock/Junk/FluxJunk.lua#L1540) |
| `FJ.IsAutoJunk` | [L1545](../../Inventory/Restock/Junk/FluxJunk.lua#L1545) |
| `FJ.OnManualRestockChanged` | [L1562](../../Inventory/Restock/Junk/FluxJunk.lua#L1562) |
| `FJ.GetItemIdFromCursor` | [L1593](../../Inventory/Restock/Junk/FluxJunk.lua#L1593) |
| `FJ.HandleItemDrop` | [L1604](../../Inventory/Restock/Junk/FluxJunk.lua#L1604) |
| `FJ.WarmJunkDisplayCacheForBags` | [L1624](../../Inventory/Restock/Junk/FluxJunk.lua#L1624) |
| `FJ.WarmJunkDisplayCacheThoroughChunked` | [L1625](../../Inventory/Restock/Junk/FluxJunk.lua#L1625) |
| `FJ.IsJunkDisplayCacheWarm` | [L1628](../../Inventory/Restock/Junk/FluxJunk.lua#L1628) |
| `FJ.ResetJunkDisplayCacheWarm` | [L1629](../../Inventory/Restock/Junk/FluxJunk.lua#L1629) |
| `FJ.InvalidateJunkBag` | [L1630](../../Inventory/Restock/Junk/FluxJunk.lua#L1630) |
| `FJ.InvalidateAllJunkBags` | [L1631](../../Inventory/Restock/Junk/FluxJunk.lua#L1631) |
| `FJ.FlushDeferredJunkDisplayCaches` | [L1632](../../Inventory/Restock/Junk/FluxJunk.lua#L1632) |
| `FJ.RelocateBagJunkCache` | [L1633](../../Inventory/Restock/Junk/FluxJunk.lua#L1633) |
| `FJ.RefreshJunkDisplaySlot` | [L1634](../../Inventory/Restock/Junk/FluxJunk.lua#L1634) |
| `FJ.SetJunkDisplayCacheSlot` | [L1635](../../Inventory/Restock/Junk/FluxJunk.lua#L1635) |
| `FJ.BeginVisualPaint` | [L1636](../../Inventory/Restock/Junk/FluxJunk.lua#L1636) |
| `FJ.EndVisualPaint` | [L1637](../../Inventory/Restock/Junk/FluxJunk.lua#L1637) |
| `FJ.IsVisualPaintActive` | [L1638](../../Inventory/Restock/Junk/FluxJunk.lua#L1638) |
| `FJ.RescanAutoJunkRules` | [L1639](../../Inventory/Restock/Junk/FluxJunk.lua#L1639) |
| `FJ.SyncAutoJunkMarks` | [L1640](../../Inventory/Restock/Junk/FluxJunk.lua#L1640) |
| `FJ.ScheduleAutoJunkSync` | [L1641](../../Inventory/Restock/Junk/FluxJunk.lua#L1641) |
| `FJ.ScheduleJunkTabAuthoritativeRefresh` | [L1643](../../Inventory/Restock/Junk/FluxJunk.lua#L1643) |
| `FJ.PromoteMarkedInferiorToAutoJunk` | [L1673](../../Inventory/Restock/Junk/FluxJunk.lua#L1673) |
| `FJ.PromoteInferiorItemsToAutoJunk` | [L1674](../../Inventory/Restock/Junk/FluxJunk.lua#L1674) |
| `FJ.ReconcileUpgradeInferiorMarks` | [L1675](../../Inventory/Restock/Junk/FluxJunk.lua#L1675) |
| `FJ.EnsureInferiorConsumableMarked` | [L1676](../../Inventory/Restock/Junk/FluxJunk.lua#L1676) |
| `FJ.ScheduleConjureInferiorJunkSync` | [L1678](../../Inventory/Restock/Junk/FluxJunk.lua#L1678) |
| `FJ.AppendTierReferenceRestoreLines` | [L1685](../../Inventory/Restock/Junk/FluxJunk.lua#L1685) |
| `FJ.HasConjureJunkFilterAvailable` | [L1692](../../Inventory/Restock/Junk/FluxJunk.lua#L1692) |
| `FJ.ScanInferiorTierConsumables` | [L1716](../../Inventory/Restock/Junk/FluxJunk.lua#L1716) |
| `FJ.PrintInferiorTierScan` | [L1728](../../Inventory/Restock/Junk/FluxJunk.lua#L1728) |

### Inventory/Restock/Junk/FluxJunkOverlay.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Overlay.ArePaintTargetsVisible` | [L629](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L629) |
| `Overlay.ScheduleCharacterBagTransferPaint` | [L798](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L798) |
| `Overlay.UpdateAll` | [L910](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L910) |
| `Overlay.UpdateDirtyBags` | [L947](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L947) |
| `Overlay.UpdateAllBank` | [L1276](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1276) |
| `Overlay.ScheduleMainBankGridRefresh` | [L1285](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1285) |
| `Overlay.ApplyBankInternalContext` | [L1311](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1311) |
| `Overlay.ApplyDispatchContext` | [L1334](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1334) |
| `Overlay.ScheduleBankTransferPaint` | [L1410](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1410) |
| `Overlay.ApplyBankOnlyContext` | [L1424](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1424) |
| `Overlay.MarkBankGridDirty` | [L1434](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1434) |
| `Overlay.RepaintInferiorVisuals` | [L1514](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1514) |
| `Overlay.ScheduleInferiorRepaintBurst` | [L1523](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1523) |
| `Overlay.CancelInferiorRepaintBurst` | [L1579](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1579) |
| `Overlay.OnLoginPulseEndSettled` | [L1584](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1584) |
| `Overlay.FlushDeferredPaint` | [L1632](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1632) |
| `Overlay.NotifyBankActivity` | [L1718](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1718) |
| `Overlay.EnsureHooks` | [L1737](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1737) |
| `Overlay.RegisterSlotDecorator` | [L1890](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1890) |
| `Overlay.InvalidateSlotDecorators` | [L1898](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1898) |
| `Overlay.RepaintSlotDecorators` | [L1911](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1911) |
| `Overlay.RefreshProtectionContext` | [L1926](../../Inventory/Restock/Junk/FluxJunkOverlay.lua#L1926) |

### Inventory/Restock/Junk/FluxSellJunk.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FV.FormatVendorMoney` | [L21](../../Inventory/Restock/Junk/FluxSellJunk.lua#L21) |
| `SJ.RunBatch` | [L133](../../Inventory/Restock/Junk/FluxSellJunk.lua#L133) |
| `SJ.HasRemaining` | [L254](../../Inventory/Restock/Junk/FluxSellJunk.lua#L254) |
| `SJ.Start` | [L351](../../Inventory/Restock/Junk/FluxSellJunk.lua#L351) |
| `SJ.ContinueIfNeeded` | [L415](../../Inventory/Restock/Junk/FluxSellJunk.lua#L415) |
| `SJ.IsSelling` | [L477](../../Inventory/Restock/Junk/FluxSellJunk.lua#L477) |
| `SJ.OnMerchantBusy` | [L483](../../Inventory/Restock/Junk/FluxSellJunk.lua#L483) |
| `SJ.OnMerchantClosed` | [L492](../../Inventory/Restock/Junk/FluxSellJunk.lua#L492) |
| `SJ.TryRepair` | [L516](../../Inventory/Restock/Junk/FluxSellJunk.lua#L516) |
| `FV.IsJunkSellActive` | [L568](../../Inventory/Restock/Junk/FluxSellJunk.lua#L568) |
| `FV.TrySellJunkItems` | [L572](../../Inventory/Restock/Junk/FluxSellJunk.lua#L572) |
| `FV.TrySellUpgradeInferiorItems` | [L576](../../Inventory/Restock/Junk/FluxSellJunk.lua#L576) |
| `FV.ContinueJunkSellIfNeeded` | [L588](../../Inventory/Restock/Junk/FluxSellJunk.lua#L588) |
| `FV.OnJunkSellBusy` | [L592](../../Inventory/Restock/Junk/FluxSellJunk.lua#L592) |
| `FV.SellGrayManual` | [L596](../../Inventory/Restock/Junk/FluxSellJunk.lua#L596) |
| `FV.TriggerAutoSellGray` | [L601](../../Inventory/Restock/Junk/FluxSellJunk.lua#L601) |
| `FV.CountSellableJunkItems` | [L609](../../Inventory/Restock/Junk/FluxSellJunk.lua#L609) |
| `FV.ShouldShowGuildRepairPriorityOption` | [L616](../../Inventory/Restock/Junk/FluxSellJunk.lua#L616) |
| `FV.RepairManual` | [L620](../../Inventory/Restock/Junk/FluxSellJunk.lua#L620) |
| `FV.TriggerAutoRepair` | [L629](../../Inventory/Restock/Junk/FluxSellJunk.lua#L629) |
| `FV.ReportManualRepairDelta` | [L640](../../Inventory/Restock/Junk/FluxSellJunk.lua#L640) |

### Inventory/Restock/Junk/FluxVendorJunkPanel.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Panel:FocusItem` | [L314](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L314) |
| `Panel:NotifyListChanged` | [L358](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L358) |
| `Panel:RefreshList` | [L440](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L440) |
| `Panel:SetSubTab` | [L444](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L444) |
| `Panel:Init` | [L725](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L725) |
| `panelFrameendmerchantTab.OnSelect` | [L748](../../Inventory/Restock/Junk/FluxVendorJunkPanel.lua#L748) |

### Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `M:IsEnabled` | [L61](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L61) |
| `M:IsConfirmLargeEnabled` | [L66](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L66) |
| `M:SetConfirmLargeEnabled` | [L71](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L71) |
| `M:OnLoad` | [L93](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L93) |
| `M:SlashHandler` | [L141](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L141) |
| `M:MerchantFrame_OnHide` | [L163](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L163) |
| `M:CogsFreeBagSpace` | [L171](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L171) |
| `M:MerchantItemButton_OnModifiedClick` | [L178](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L178) |
| `M:AltCurrencyHandling` | [L276](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L276) |
| `M:Show` | [L328](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L328) |
| `M:VerifyPurchase` | [L345](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L345) |
| `M:onUpdate` | [L376](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L376) |
| `M:DoPurchase` | [L403](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L403) |
| `M:AltCurrRounding` | [L434](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L434) |
| `M:UpdateDisplay` | [L455](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L455) |
| `M:DoConfirmation` | [L510](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L510) |
| `M:SetStackClick` | [L515](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L515) |
| `M:DeStackClick` | [L520](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L520) |
| `M:OnClick` | [L531](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L531) |
| `M:OnChar` | [L561](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L561) |
| `M:OnKeyDown` | [L590](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L590) |
| `M:Left_Click` | [L616](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L616) |
| `M:Right_Click` | [L626](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L626) |
| `M:OnEnter` | [L658](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L658) |
| `M:CreateTooltip` | [L669](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L669) |
| `M:OnLeave` | [L683](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L683) |
| `M:OnHide` | [L687](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll.lua#L687) |

### Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll_Compat.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Compat.GetPurchasableBagSpace` | [L70](../../Inventory/Restock/Vendor/BuyEmAll/FluxBuyEmAll_Compat.lua#L70) |

### Inventory/Restock/Vendor/FluxAlreadyKnown.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `f:ADDON_LOADED` | [L503](../../Inventory/Restock/Vendor/FluxAlreadyKnown.lua#L503) |
| `f:PLAYER_ENTERING_WORLD` | [L525](../../Inventory/Restock/Vendor/FluxAlreadyKnown.lua#L525) |
| `SlashCmdList.ALREADYKNOWN` | [L805](../../Inventory/Restock/Vendor/FluxAlreadyKnown.lua#L805) |

### Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `f:ADDON_LOADED` | [L581](../../Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua#L581) |
| `SlashCmdList.ALREADYKNOWN` | [L831](../../Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua#L831) |
| `_hookMerchantAK.RefreshAuctionHouse` | [L857](../../Inventory/Restock/Vendor/FluxAlreadyKnownClassic.lua#L857) |

### Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `AK.GetSettings` | [L19](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L19) |
| `AK.IsStandaloneLoaded` | [L33](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L33) |
| `AK.ShouldRun` | [L37](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L37) |
| `AK.IsEnabled` | [L45](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L45) |
| `AK.IsItemKnown` | [L49](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L49) |
| `AK.ClearKnownCache` | [L57](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L57) |
| `AK.MigrateLegacySettings` | [L63](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L63) |
| `AK.NotifySettingsChanged` | [L81](../../Inventory/Restock/Vendor/FluxAlreadyKnownShared.lua#L81) |

### Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FluxVendorAutoMerchantUI.FlushDeferredRestockDataRefresh` | [L137](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L137) |
| `FluxVendorAutoMerchantUI.DeferRestockDataRefreshForOpen` | [L141](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L141) |
| `FluxVendorAutoMerchantUI.MarkRestockSettingsDirty` | [L1013](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1013) |
| `FluxVendorAutoMerchantUI.IsRestockDataDirty` | [L1017](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1017) |
| `FluxVendorAutoMerchantUI.MarkJunkStatsDirty` | [L1021](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1021) |
| `FluxVendorAutoMerchantUI.IsJunkStatsDirty` | [L1025](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1025) |
| `FluxVendorAutoMerchantUI.OnJunkListChanged` | [L1539](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1539) |
| `FluxVendorAutoMerchantUI.ScheduleJunkUIRefresh` | [L1564](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L1564) |
| `FluxVendorAutoMerchantUI.HookPanelCloseButton` | [L2273](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2273) |
| `FluxVendorAutoMerchantUI.OnBuyTabHidden` | [L2340](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2340) |
| `FluxVendorAutoMerchantUI.OnBuyTabShown` | [L2346](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2346) |
| `LayoutPostDFActionCluster` | [L2443](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2443) |
| `RefreshCheapJunkSlotCount` | [L2537](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2537) |
| `FluxVendorAutoMerchantUI.GetCachedSellJunkTotal` | [L2553](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2553) |
| `FluxVendorAutoMerchantUI.GetCachedJunkSlotCount` | [L2557](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2557) |
| `FluxVendorAutoMerchantUI.MarkVendorBagPulseDone` | [L2597](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2597) |
| `FluxVendorAutoMerchantUI.IsMerchantBuyTabActive` | [L2601](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2601) |
| `ApplyNativeSellJunkButtonState` | [L2605](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2605) |
| `FluxVendorAutoMerchantUI.GetCachedRestockItems` | [L2633](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2633) |
| `FluxVendorAutoMerchantUI.ApplyClassicSellJunkButtonState` | [L2637](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2637) |
| `FluxVendorAutoMerchantUI.RefreshVendorJunkDisplay` | [L2730](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2730) |
| `FluxVendorAutoMerchantUI.UpdateMerchantUI` | [L2832](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2832) |
| `FluxVendorAutoMerchantUI.NeedsMerchantUIDataRefresh` | [L2906](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L2906) |
| `FluxVendorAutoMerchantUI.IsMerchantUIInitialized` | [L3047](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3047) |
| `FluxVendorAutoMerchantUI.PrewarmForVendorOpen` | [L3051](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3051) |
| `FluxVendorAutoMerchantUI.WarmJunkDisplayCacheIfNeeded` | [L3059](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3059) |
| `FluxVendorAutoMerchantUI.RunPipelineLayoutLight` | [L3118](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3118) |
| `FluxVendorAutoMerchantUI.RunIdleOpenLayout` | [L3150](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3150) |
| `FluxVendorAutoMerchantUI.RunPipelineLayoutStep` | [L3197](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3197) |
| `FluxVendorAutoMerchantUI.OnVendorOpenStormSettled` | [L3267](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3267) |
| `FluxVendorAutoMerchantUI.RunPipelineLayout` | [L3286](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3286) |
| `FluxVendorAutoMerchantUI.ApplyRestockPortraitIcon` | [L3372](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3372) |
| `FluxVendorAutoMerchantUI.ApplyJunkPortraitIcon` | [L3382](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3382) |
| `FluxVendorAutoMerchantUI.CreateRestockStyleButton` | [L3435](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3435) |
| `FluxVendorAutoMerchantUI.SetRestockButtonEnabled` | [L3441](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3441) |
| `FluxVendorAutoMerchantUI.ApplyRestockAutoToggleChrome` | [L3445](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3445) |
| `FluxVendorAutoMerchantUI.CreateRestockAutoToggle` | [L3449](../../Inventory/Restock/Vendor/FluxVendorAutoMerchantUI.lua#L3449) |

### Inventory/Restock/Vendor/FluxVendorBuy.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FV.AddBatchCopper` | [L121](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L121) |
| `Buy.MaybeRunAutoVendorBatch` | [L710](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L710) |
| `FV.GetMerchantIndexGeneration` | [L859](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L859) |
| `FV.GetMerchantItemIndex` | [L863](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L863) |
| `FV.IsMerchantIndexBuildPending` | [L883](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L883) |
| `FV.InvalidateMerchantIndex` | [L887](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L887) |
| `FV.RegisterMerchantIndexListener` | [L893](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L893) |
| `FV.ComputeRestockPurchaseQty` | [L1061](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1061) |
| `Buy.OnIndexReady` | [L1445](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1445) |
| `FV.IsRestockBuyActive` | [L1476](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1476) |
| `FV.IsAuctionFollowupBusy` | [L1479](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1479) |
| `FV.DoAuctionFollowup` | [L1488](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1488) |
| `FV.CanAuctionFollowup` | [L1496](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1496) |
| `FV.IsVendorBurstActive` | [L1506](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1506) |
| `FV.GetLogisticsOffer` | [L1551](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1551) |
| `FV.AllowsLogisticsAutomaticPurchase` | [L1571](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1571) |
| `FV.BuyForLogistics` | [L1576](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1576) |
| `FV.DoRestockManual` | [L1597](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1597) |
| `FV.TriggerAutoRestock` | [L1696](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1696) |
| `FV.RunAutoVendorBatch` | [L1746](../../Inventory/Restock/Vendor/FluxVendorBuy.lua#L1746) |

### Inventory/Restock/Vendor/FluxVendorGossip.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FV.IsVendorGossipSupported` | [L15](../../Inventory/Restock/Vendor/FluxVendorGossip.lua#L15) |
| `FV.SetGossipAutoOpen` | [L61](../../Inventory/Restock/Vendor/FluxVendorGossip.lua#L61) |
| `FV.RefreshVendorGossip` | [L144](../../Inventory/Restock/Vendor/FluxVendorGossip.lua#L144) |

### Inventory/Restock/Vendor/FluxVendorItemDisplay.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `FVID.IsPostDragonflight` | [L15](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L15) |
| `FVID.GetItemFields` | [L24](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L24) |
| `FVID.GetQualityRGB` | [L79](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L79) |
| `FVID.GetDisplayText` | [L105](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L105) |
| `FVID.ApplyNameFontString` | [L131](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L131) |
| `FVID.ShowTooltip` | [L142](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L142) |
| `FVID.IsPreDragonflight` | [L168](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L168) |
| `FVID.ApplyPreDFMerchantSecureTabLayers` | [L172](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L172) |
| `FVID.GetJunkSubTabLayout` | [L206](../../Inventory/Restock/Vendor/FluxVendorItemDisplay.lua#L206) |

### Inventory/Restock/Vendor/FluxVendorRepairUI.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `R.Register` | [L18](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L18) |
| `R.NormalizeButton` | [L54](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L54) |
| `R.NeedsLayout` | [L85](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L85) |
| `R.EnsureTogglesReady` | [L106](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L106) |
| `R.UpdateToggles` | [L158](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L158) |
| `R.EnsureClusterReady` | [L192](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L192) |
| `R.CancelRetry` | [L224](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L224) |
| `R.ScheduleRetry` | [L238](../../Inventory/Restock/Vendor/FluxVendorRepairUI.lua#L238) |

### Inventory/Restock/Vendor/FluxVendorRestockPanel.lua

Owner: [20-vendor-restock-junk.md](../20-vendor-restock-junk.md).

| Declaration | Source |
|---|---|
| `Panel.InvalidateListCache` | [L273](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L273) |
| `Panel.RefreshCountsOnly` | [L277](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L277) |
| `Panel:RefreshList` | [L886](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L886) |
| `Panel:OnTabSelected` | [L961](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L961) |
| `Panel:Init` | [L1248](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L1248) |
| `panelFrameendmerchantTab.OnSelect` | [L1272](../../Inventory/Restock/Vendor/FluxVendorRestockPanel.lua#L1272) |

### Inventory/SpellReagents.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Spells.IsBlacklistedReagent` | [L171](../../Inventory/SpellReagents.lua#L171) |
| `Spells.ScheduleReagentWarm` | [L798](../../Inventory/SpellReagents.lua#L798) |
| `Spells.ScheduleWarm` | [L819](../../Inventory/SpellReagents.lua#L819) |
| `Spells.Invalidate` | [L833](../../Inventory/SpellReagents.lua#L833) |
| `Spells.Refresh` | [L841](../../Inventory/SpellReagents.lua#L841) |
| `Spells.AreReagentsWarmed` | [L854](../../Inventory/SpellReagents.lua#L854) |
| `Spells.OnVisibleItemsChanged` | [L867](../../Inventory/SpellReagents.lua#L867) |
| `Spells.UsesReagents` | [L872](../../Inventory/SpellReagents.lua#L872) |
| `Spells.GetReagents` | [L882](../../Inventory/SpellReagents.lua#L882) |
| `Spells.GetReagentItemIDs` | [L888](../../Inventory/SpellReagents.lua#L888) |
| `Spells.GetReagentItemIDSet` | [L900](../../Inventory/SpellReagents.lua#L900) |
| `Spells.IsReagentItem` | [L912](../../Inventory/SpellReagents.lua#L912) |
| `Spells.GetSpellsUsingReagent` | [L989](../../Inventory/SpellReagents.lua#L989) |
| `Spells.GetSpellsUsingReagentLabeled` | [L1013](../../Inventory/SpellReagents.lua#L1013) |

### Inventory/Store.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Store.UsesSyndicator` | [L34](../../Inventory/Store.lua#L34) |
| `Store.SetUsesSyndicator` | [L38](../../Inventory/Store.lua#L38) |
| `Store.GetSyncDB` | [L97](../../Inventory/Store.lua#L97) |
| `Store.GetDB` | [L101](../../Inventory/Store.lua#L101) |
| `Store.GetCharacterFullName` | [L108](../../Inventory/Store.lua#L108) |
| `Store.NormalizeRecipient` | [L143](../../Inventory/Store.lua#L143) |
| `Store.GetCurrentCharacterName` | [L169](../../Inventory/Store.lua#L169) |
| `Store.GetCharacter` | [L179](../../Inventory/Store.lua#L179) |
| `Store.GetAllCharacters` | [L194](../../Inventory/Store.lua#L194) |
| `Store.HasCharacter` | [L210](../../Inventory/Store.lua#L210) |
| `Store.GetGuild` | [L214](../../Inventory/Store.lua#L214) |
| `Store.GetAllGuilds` | [L228](../../Inventory/Store.lua#L228) |
| `Store.GetCurrentGuildName` | [L243](../../Inventory/Store.lua#L243) |
| `Store.GetWarband` | [L255](../../Inventory/Store.lua#L255) |
| `Store.GetCurrentCharacter` | [L285](../../Inventory/Store.lua#L285) |
| `Store.EnsureCurrentCharacter` | [L293](../../Inventory/Store.lua#L293) |
| `Store.EnsureGuild` | [L339](../../Inventory/Store.lua#L339) |
| `Store.SetCurrentGuild` | [L366](../../Inventory/Store.lua#L366) |
| `Store.BindLive` | [L374](../../Inventory/Store.lua#L374) |
| `Store.BindWarbandBank` | [L385](../../Inventory/Store.lua#L385) |
| `Store.MarkPending` | [L395](../../Inventory/Store.lua#L395) |
| `Store.MarkGuildPending` | [L412](../../Inventory/Store.lua#L412) |
| `Store.MarkWarbandPending` | [L419](../../Inventory/Store.lua#L419) |
| `Store.TakeCharacterPending` | [L430](../../Inventory/Store.lua#L430) |
| `Store.TakeGuildPending` | [L444](../../Inventory/Store.lua#L444) |
| `Store.TakeWarbandPending` | [L458](../../Inventory/Store.lua#L458) |
| `Store.PendingBags` | [L472](../../Inventory/Store.lua#L472) |
| `Store.PendingAll` | [L476](../../Inventory/Store.lua#L476) |
| `Store.SetCurrentMoney` | [L480](../../Inventory/Store.lua#L480) |
| `Store.SetWarbandMoney` | [L499](../../Inventory/Store.lua#L499) |
| `Store.SetGoldHidden` | [L515](../../Inventory/Store.lua#L515) |
| `Store.GetConnectedRealms` | [L523](../../Inventory/Store.lua#L523) |
| `Store.GetItemKey` | [L545](../../Inventory/Store.lua#L545) |
| `Store.GetItemKeyByItemID` | [L563](../../Inventory/Store.lua#L563) |
| `Store.ImportGoldLedgerStubs` | [L571](../../Inventory/Store.lua#L571) |
| `Store.IsGoldDeleted` | [L639](../../Inventory/Store.lua#L639) |
| `Store.HydrateSnapshots` | [L698](../../Inventory/Store.lua#L698) |

### Inventory/Summaries.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Summaries.GetTooltipInfo` | [L222](../../Inventory/Summaries.lua#L222) |
| `Summaries.GetTooltipInfoByItemID` | [L301](../../Inventory/Summaries.lua#L301) |
| `Summaries.GetTooltipInfoByLink` | [L313](../../Inventory/Summaries.lua#L313) |

### Inventory/Syndicator/Adapter.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Adapter.RebuildBags` | [L190](../../Inventory/Syndicator/Adapter.lua#L190) |
| `Adapter.RebuildBank` | [L239](../../Inventory/Syndicator/Adapter.lua#L239) |
| `Adapter.GetLastBagsChangeKind` | [L304](../../Inventory/Syndicator/Adapter.lua#L304) |
| `Adapter.GetLastBagsAddedItemIDs` | [L308](../../Inventory/Syndicator/Adapter.lua#L308) |
| `Adapter.GetLastBagsRemovedItemIDs` | [L312](../../Inventory/Syndicator/Adapter.lua#L312) |
| `Adapter.GetLastBagsDirtyBags` | [L316](../../Inventory/Syndicator/Adapter.lua#L316) |
| `Adapter.GetLastBankChangeKind` | [L320](../../Inventory/Syndicator/Adapter.lua#L320) |
| `Adapter.GetLastBankAddedItemIDs` | [L324](../../Inventory/Syndicator/Adapter.lua#L324) |
| `Adapter.GetLastBankRemovedItemIDs` | [L328](../../Inventory/Syndicator/Adapter.lua#L328) |
| `Adapter.GetLastBankDirtyBags` | [L332](../../Inventory/Syndicator/Adapter.lua#L332) |
| `Adapter.TakeBagsItemSets` | [L336](../../Inventory/Syndicator/Adapter.lua#L336) |
| `Adapter.TakeBankItemSets` | [L340](../../Inventory/Syndicator/Adapter.lua#L340) |
| `Adapter.RebuildWarband` | [L344](../../Inventory/Syndicator/Adapter.lua#L344) |
| `Adapter.RebuildEquip` | [L369](../../Inventory/Syndicator/Adapter.lua#L369) |
| `Adapter.RebuildMail` | [L453](../../Inventory/Syndicator/Adapter.lua#L453) |
| `Adapter.RebuildVoid` | [L463](../../Inventory/Syndicator/Adapter.lua#L463) |
| `Adapter.RebuildAuctions` | [L481](../../Inventory/Syndicator/Adapter.lua#L481) |
| `Adapter.RebuildGuild` | [L489](../../Inventory/Syndicator/Adapter.lua#L489) |
| `Adapter.RebuildCurrencies` | [L511](../../Inventory/Syndicator/Adapter.lua#L511) |
| `Adapter.RebuildWarbandCurrency` | [L536](../../Inventory/Syndicator/Adapter.lua#L536) |
| `Adapter.RebuildAll` | [L547](../../Inventory/Syndicator/Adapter.lua#L547) |
| `Adapter.GetObservedMailCount` | [L670](../../Inventory/Syndicator/Adapter.lua#L670) |
| `owner.ScanMaillocalonScript` | [L731](../../Inventory/Syndicator/Adapter.lua#L731) |
| `Adapter.Start` | [L955](../../Inventory/Syndicator/Adapter.lua#L955) |

### Inventory/Syndicator/Sync.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Sync.Restore` | [L103](../../Inventory/Syndicator/Sync.lua#L103) |
| `Sync.NoteCapacity` | [L122](../../Inventory/Syndicator/Sync.lua#L122) |
| `Sync.Bind` | [L310](../../Inventory/Syndicator/Sync.lua#L310) |

### Inventory/Tooltip.lua

Owner: [21-inventory-foundation.md](../21-inventory-foundation.md).

| Declaration | Source |
|---|---|
| `Inv.GetAwarenessOptions` | [L29](../../Inventory/Tooltip.lua#L29) |
| `Tooltip.IsDelegated` | [L66](../../Inventory/Tooltip.lua#L66) |
| `Tooltip.Start` | [L447](../../Inventory/Tooltip.lua#L447) |

### Layout/UnifiedBorder.lua

Owner: [06-layout.md](../06-layout.md).

| Declaration | Source |
|---|---|
| `UnifiedBorder.GamepadStripFrames` | [L171](../../Layout/UnifiedBorder.lua#L171) |
| `UnifiedBorder.UpdateAfterGridLayout` | [L685](../../Layout/UnifiedBorder.lua#L685) |
| `UnifiedBorder.RequestGridLayoutUpdate` | [L715](../../Layout/UnifiedBorder.lua#L715) |
| `UnifiedBorder.GetActionGridBorderTop` | [L1024](../../Layout/UnifiedBorder.lua#L1024) |
| `UnifiedBorder.RefreshGapAppearance` | [L1041](../../Layout/UnifiedBorder.lua#L1041) |

### Mail/CategoryAttach.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.AttachCategory` | [L80](../../Mail/CategoryAttach.lua#L80) |

### Mail/Contacts.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.AddContact` | [L48](../../Mail/Contacts.lua#L48) |
| `Mail.RemoveContact` | [L55](../../Mail/Contacts.lua#L55) |
| `Mail.RecordRecipient` | [L62](../../Mail/Contacts.lua#L62) |
| `Mail.GetRecipients` | [L94](../../Mail/Contacts.lua#L94) |
| `Mail.FillDraft` | [L132](../../Mail/Contacts.lua#L132) |

### Mail/Conveniences.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.ForwardOpenText` | [L139](../../Mail/Conveniences.lua#L139) |

### Mail/OpenAll.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.OpenAll` | [L75](../../Mail/OpenAll.lua#L75) |
| `Mail.OnJobStateChangedMail.OnJobStateChanged` | [L92](../../Mail/OpenAll.lua#L92) |

### Mail/QuickAttach.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.AttachBagItem` | [L29](../../Mail/QuickAttach.lua#L29) |

### Mail/Restock.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `returncompanionandcomplete.companionListorcomplete.ownerListendStart` | [L167](../../Mail/Restock.lua#L167) |
| `Mail.TakeRestockItems` | [L231](../../Mail/Restock.lua#L231) |
| `Mail.IsRestockContextOpen` | [L238](../../Mail/Restock.lua#L238) |
| `Mail.CanTakeRestockItems` | [L241](../../Mail/Restock.lua#L241) |
| `Mail.NotifyRestockTargetsChanged` | [L266](../../Mail/Restock.lua#L266) |
| `Mail.OnJobStateChangedMail.OnJobStateChanged` | [L271](../../Mail/Restock.lua#L271) |

### Mail/Select.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.GetJobGroup` | [L345](../../Mail/Select.lua#L345) |
| `Mail.NotifyRestockSnapshotReady` | [L346](../../Mail/Select.lua#L346) |
| `Mail.StopRestockItems` | [L351](../../Mail/Select.lua#L351) |
| `Mail.ProcessRestockItems` | [L354](../../Mail/Select.lua#L354) |
| `Mail.ProcessSelected` | [L383](../../Mail/Select.lua#L383) |
| `Mail.TakeSelected` | [L406](../../Mail/Select.lua#L406) |

### Mail/Settings.lua

Owner: [34-assets.md](../34-assets.md).

| Declaration | Source |
|---|---|
| `Mail.GetProfileName` | [L58](../../Mail/Settings.lua#L58) |
| `Mail.SwitchProfile` | [L60](../../Mail/Settings.lua#L60) |
| `Mail.CopyProfile` | [L71](../../Mail/Settings.lua#L71) |
| `Mail.ResetProfile` | [L79](../../Mail/Settings.lua#L79) |
| `Mail.DeleteProfile` | [L84](../../Mail/Settings.lua#L84) |
| `Mail.GetSetting` | [L91](../../Mail/Settings.lua#L91) |
| `Mail.SetSetting` | [L103](../../Mail/Settings.lua#L103) |
| `Mail.IsEnabled` | [L120](../../Mail/Settings.lua#L120) |
| `Mail.Print` | [L124](../../Mail/Settings.lua#L124) |
| `Mail.OnSettingsChanged` | [L130](../../Mail/Settings.lua#L130) |
| `Mail.OpenSettingsMenu` | [L135](../../Mail/Settings.lua#L135) |
| `Mail.OpenModuleMenu` | [L141](../../Mail/Settings.lua#L141) |

### MicroMenu/FluxAddonMicroButton.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `FluxAddonSystem.GetMinimapScanRoots` | [L210](../../MicroMenu/FluxAddonMicroButton.lua#L210) |
| `FluxAddonSystem:Scan` | [L349](../../MicroMenu/FluxAddonMicroButton.lua#L349) |
| `FluxAddonSystem:UpdateLayout` | [L363](../../MicroMenu/FluxAddonMicroButton.lua#L363) |
| `FluxAddonSystem.ClampPopupToScreenAndMicroMenu` | [L465](../../MicroMenu/FluxAddonMicroButton.lua#L465) |
| `FluxAddonSystem:ClampContainerToScreen` | [L539](../../MicroMenu/FluxAddonMicroButton.lua#L539) |
| `FluxAddonPopup_RefreshAccent` | [L659](../../MicroMenu/FluxAddonMicroButton.lua#L659) |

### MicroMenu/FluxBagMicroButton.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `bagSlotsWindow:Layout` | [L419](../../MicroMenu/FluxBagMicroButton.lua#L419) |

### MicroMenu/FluxCombinedBagHeader.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `header:Layout` | [L552](../../MicroMenu/FluxCombinedBagHeader.lua#L552) |
| `endend_G.FluxRefreshInBagSlots` | [L971](../../MicroMenu/FluxCombinedBagHeader.lua#L971) |

### MicroMenu/FluxLFGMicroButton.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `_G.ToggleGroupFinderFrame_G.ToggleGroupFinderFrame` | [L133](../../MicroMenu/FluxLFGMicroButton.lua#L133) |

### MicroMenu/FluxMicroMenu.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `FluxMicroMenu:ApplyCustomMicroMouseover` | [L250](../../MicroMenu/FluxMicroMenu.lua#L250) |
| `_G.FluxApplyCustomMicroMouseover` | [L258](../../MicroMenu/FluxMicroMenu.lua#L258) |
| `_G.FluxShowCharacterPortraitGlow` | [L289](../../MicroMenu/FluxMicroMenu.lua#L289) |
| `_G.FluxHideCharacterPortraitGlow` | [L293](../../MicroMenu/FluxMicroMenu.lua#L293) |
| `FluxMicroMenu:ApplyCharacterPortraitMouseover` | [L354](../../MicroMenu/FluxMicroMenu.lua#L354) |
| `_G.FluxApplyCharacterPortraitMouseover` | [L358](../../MicroMenu/FluxMicroMenu.lua#L358) |
| `FluxMicroMenu:CreateMicroButton` | [L465](../../MicroMenu/FluxMicroMenu.lua#L465) |
| `FluxMicroMenu:CreateConfigPreviewMicroButton` | [L684](../../MicroMenu/FluxMicroMenu.lua#L684) |
| `FluxMicroMenu:ShouldLeaveBlizzardButtonShown` | [L857](../../MicroMenu/FluxMicroMenu.lua#L857) |
| `FluxMicroMenu:InvalidateDiscoverCache` | [L974](../../MicroMenu/FluxMicroMenu.lua#L974) |
| `FluxMicroMenu:GetDiscoveredMicroButtonNames` | [L1026](../../MicroMenu/FluxMicroMenu.lua#L1026) |
| `FluxMicroMenu:HasBlizzardGroupFinderMicroButton` | [L1050](../../MicroMenu/FluxMicroMenu.lua#L1050) |
| `FluxMicroMenu:IsNativeRowAvailableOnClient` | [L1084](../../MicroMenu/FluxMicroMenu.lua#L1084) |
| `FluxMicroMenu:GetDefaultUnifiedRowIds` | [L1121](../../MicroMenu/FluxMicroMenu.lua#L1121) |
| `FluxMicroMenu:GetLayoutSpacing` | [L1185](../../MicroMenu/FluxMicroMenu.lua#L1185) |
| `FluxMicroMenu:GetButtonSizeScale` | [L1204](../../MicroMenu/FluxMicroMenu.lua#L1204) |
| `FluxMicroMenu:FitScreenBorder` | [L1295](../../MicroMenu/FluxMicroMenu.lua#L1295) |
| `_G.FluxMicroMenu_GetBesideChatColumnRightX` | [L1493](../../MicroMenu/FluxMicroMenu.lua#L1493) |
| `FluxMicroMenu:RefreshLayout` | [L2661](../../MicroMenu/FluxMicroMenu.lua#L2661) |
| `FluxMicroMenu:Rebuild` | [L3027](../../MicroMenu/FluxMicroMenu.lua#L3027) |

### MicroMenu/FluxMicroMenuConfig.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `C:RegisterCallback` | [L52](../../MicroMenu/FluxMicroMenuConfig.lua#L52) |
| `C:IsMinimapRowId` | [L68](../../MicroMenu/FluxMicroMenuConfig.lua#L68) |
| `C:GetMinimapSourceName` | [L72](../../MicroMenu/FluxMicroMenuConfig.lua#L72) |
| `C:MakeMinimapRowId` | [L77](../../MicroMenu/FluxMicroMenuConfig.lua#L77) |
| `C:GetMinimapMicroGlobalName` | [L81](../../MicroMenu/FluxMicroMenuConfig.lua#L81) |
| `C:IsTradeSkillRowId` | [L86](../../MicroMenu/FluxMicroMenuConfig.lua#L86) |
| `C:GetTradeSkillKey` | [L90](../../MicroMenu/FluxMicroMenuConfig.lua#L90) |
| `C:MakeTradeSkillRowId` | [L95](../../MicroMenu/FluxMicroMenuConfig.lua#L95) |
| `C:GetTradeSkillMicroGlobalName` | [L99](../../MicroMenu/FluxMicroMenuConfig.lua#L99) |
| `C:IsTradeSkillFlyoutRowId` | [L107](../../MicroMenu/FluxMicroMenuConfig.lua#L107) |
| `C:IsTradeSkillRelatedRowId` | [L111](../../MicroMenu/FluxMicroMenuConfig.lua#L111) |
| `C:MigrateTradeSkillNativeToCharacter` | [L116](../../MicroMenu/FluxMicroMenuConfig.lua#L116) |
| `C:EnsureTradeSkillCharacterEnabled` | [L138](../../MicroMenu/FluxMicroMenuConfig.lua#L138) |
| `C:InsertDefaultRowAtCanonicalPosition` | [L152](../../MicroMenu/FluxMicroMenuConfig.lua#L152) |
| `C:InsertRowBeforeAddonMicro` | [L195](../../MicroMenu/FluxMicroMenuConfig.lua#L195) |
| `C:UnifiedRowIdFromGlobalMicroName` | [L225](../../MicroMenu/FluxMicroMenuConfig.lua#L225) |
| `C:ConsolidateMinimapMicroDuplicates` | [L247](../../MicroMenu/FluxMicroMenuConfig.lua#L247) |
| `C:IsNativeAccountEnabled` | [L286](../../MicroMenu/FluxMicroMenuConfig.lua#L286) |
| `C:IsNativeCharacterEnabled` | [L291](../../MicroMenu/FluxMicroMenuConfig.lua#L291) |
| `C:GetNativeMode` | [L296](../../MicroMenu/FluxMicroMenuConfig.lua#L296) |
| `C:GetNativeButtonOrder` | [L313](../../MicroMenu/FluxMicroMenuConfig.lua#L313) |
| `C:SetNativeButtonOrder` | [L323](../../MicroMenu/FluxMicroMenuConfig.lua#L323) |
| `C:EnableNativeForAccount` | [L332](../../MicroMenu/FluxMicroMenuConfig.lua#L332) |
| `C:DisableNativeForAccount` | [L342](../../MicroMenu/FluxMicroMenuConfig.lua#L342) |
| `C:EnableNativeForCharacter` | [L347](../../MicroMenu/FluxMicroMenuConfig.lua#L347) |
| `C:DisableNativeForCharacter` | [L357](../../MicroMenu/FluxMicroMenuConfig.lua#L357) |
| `C:GetNextNativeOrder` | [L362](../../MicroMenu/FluxMicroMenuConfig.lua#L362) |
| `C:CycleNativeMode` | [L378](../../MicroMenu/FluxMicroMenuConfig.lua#L378) |
| `C:NotifyListenersOnly` | [L405](../../MicroMenu/FluxMicroMenuConfig.lua#L405) |
| `C:CopyUnifiedOrderForScopeToggle` | [L437](../../MicroMenu/FluxMicroMenuConfig.lua#L437) |
| `C:GetUnifiedOrderList` | [L469](../../MicroMenu/FluxMicroMenuConfig.lua#L469) |
| `C:SetUnifiedOrderList` | [L477](../../MicroMenu/FluxMicroMenuConfig.lua#L477) |
| `C:NormalizeUnifiedOrderList` | [L483](../../MicroMenu/FluxMicroMenuConfig.lua#L483) |
| `C:PruneQueueStatusFromUnifiedOrder` | [L503](../../MicroMenu/FluxMicroMenuConfig.lua#L503) |
| `C:MigrateLegacyUnifiedRowIds` | [L525](../../MicroMenu/FluxMicroMenuConfig.lua#L525) |
| `C:PruneUnavailableNativeRows` | [L564](../../MicroMenu/FluxMicroMenuConfig.lua#L564) |
| `C:EnsureUnifiedDefaults` | [L680](../../MicroMenu/FluxMicroMenuConfig.lua#L680) |
| `C:MergeNewDiscoveriesIntoUnifiedOrder` | [L713](../../MicroMenu/FluxMicroMenuConfig.lua#L713) |
| `C:MergeNewDiscoveriesIntoUnifiedOrderUnlocked` | [L728](../../MicroMenu/FluxMicroMenuConfig.lua#L728) |
| `C:UpdateUnifiedOrderAfterNativeChange` | [L804](../../MicroMenu/FluxMicroMenuConfig.lua#L804) |
| `C:ShouldShowNativeOnBar` | [L812](../../MicroMenu/FluxMicroMenuConfig.lua#L812) |
| `C:ResolveRowToButtonFrame` | [L816](../../MicroMenu/FluxMicroMenuConfig.lua#L816) |
| `C:BuildOrderedMicroButtons` | [L873](../../MicroMenu/FluxMicroMenuConfig.lua#L873) |
| `C:ShouldIncludeDiscoveredButton` | [L906](../../MicroMenu/FluxMicroMenuConfig.lua#L906) |
| `C:ParkHiddenButtons` | [L946](../../MicroMenu/FluxMicroMenuConfig.lua#L946) |
| `C:NotifyChanged` | [L995](../../MicroMenu/FluxMicroMenuConfig.lua#L995) |
| `C:NotifyLayoutOnly` | [L999](../../MicroMenu/FluxMicroMenuConfig.lua#L999) |
| `C:GetEffectiveRows` | [L1007](../../MicroMenu/FluxMicroMenuConfig.lua#L1007) |
| `C:CycleRowMode` | [L1081](../../MicroMenu/FluxMicroMenuConfig.lua#L1081) |
| `C:ReorderUnifiedRows` | [L1094](../../MicroMenu/FluxMicroMenuConfig.lua#L1094) |
| `C:ReorderUnifiedRowById` | [L1127](../../MicroMenu/FluxMicroMenuConfig.lua#L1127) |
| `C:ReorderUnifiedRowAfter` | [L1149](../../MicroMenu/FluxMicroMenuConfig.lua#L1149) |
| `C:SwapUnifiedRows` | [L1170](../../MicroMenu/FluxMicroMenuConfig.lua#L1170) |
| `C:ResetUnifiedOrderToDefault` | [L1218](../../MicroMenu/FluxMicroMenuConfig.lua#L1218) |
| `C:ResetMicroMenuToFactoryDefaults` | [L1228](../../MicroMenu/FluxMicroMenuConfig.lua#L1228) |

### MicroMenu/FluxMicroMenuConfigUI.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `UI:IsAceEmbedParent` | [L274](../../MicroMenu/FluxMicroMenuConfigUI.lua#L274) |
| `UI:EnsureScrollInternal` | [L279](../../MicroMenu/FluxMicroMenuConfigUI.lua#L279) |
| `UI:EnsureContentContainer` | [L322](../../MicroMenu/FluxMicroMenuConfigUI.lua#L322) |
| `UI:EnsureEmbedResetButtons` | [L351](../../MicroMenu/FluxMicroMenuConfigUI.lua#L351) |
| `UI:EnsureFloatingFrame` | [L386](../../MicroMenu/FluxMicroMenuConfigUI.lua#L386) |
| `UI:AttachToAceWidget` | [L542](../../MicroMenu/FluxMicroMenuConfigUI.lua#L542) |
| `UI:DetachFromAceWidget` | [L564](../../MicroMenu/FluxMicroMenuConfigUI.lua#L564) |
| `UI:ShowStandalone` | [L602](../../MicroMenu/FluxMicroMenuConfigUI.lua#L602) |
| `UI:HideStandalone` | [L626](../../MicroMenu/FluxMicroMenuConfigUI.lua#L626) |
| `UI:ToggleStandalone` | [L656](../../MicroMenu/FluxMicroMenuConfigUI.lua#L656) |
| `UI:RefreshAllModeLabels` | [L1014](../../MicroMenu/FluxMicroMenuConfigUI.lua#L1014) |
| `UI:ScheduleModeLabelRefresh` | [L1022](../../MicroMenu/FluxMicroMenuConfigUI.lua#L1022) |
| `UI:CreateSlot` | [L1051](../../MicroMenu/FluxMicroMenuConfigUI.lua#L1051) |
| `UI:ComputeDropIndexFromCursor` | [L1215](../../MicroMenu/FluxMicroMenuConfigUI.lua#L1215) |
| `UI:HandleDragDropHorizontal` | [L1298](../../MicroMenu/FluxMicroMenuConfigUI.lua#L1298) |
| `UI:RefreshRows` | [L1356](../../MicroMenu/FluxMicroMenuConfigUI.lua#L1356) |

### MicroMenu/FluxMinimapToMicro.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `M:WipeAllButtonSavedState` | [L66](../../MicroMenu/FluxMinimapToMicro.lua#L66) |
| `M:IsAccountEnabled` | [L74](../../MicroMenu/FluxMinimapToMicro.lua#L74) |
| `M:IsCharacterEnabled` | [L80](../../MicroMenu/FluxMinimapToMicro.lua#L80) |
| `M:IsEnabled` | [L86](../../MicroMenu/FluxMinimapToMicro.lua#L86) |
| `M:GetMode` | [L91](../../MicroMenu/FluxMinimapToMicro.lua#L91) |
| `M:EnableForAccount` | [L101](../../MicroMenu/FluxMinimapToMicro.lua#L101) |
| `M:DisableForAccount` | [L143](../../MicroMenu/FluxMinimapToMicro.lua#L143) |
| `M:EnableForCharacter` | [L150](../../MicroMenu/FluxMinimapToMicro.lua#L150) |
| `M:DisableForCharacter` | [L192](../../MicroMenu/FluxMinimapToMicro.lua#L192) |
| `M:GetNextOrder` | [L199](../../MicroMenu/FluxMinimapToMicro.lua#L199) |
| `M:GetNaturalPosition` | [L218](../../MicroMenu/FluxMinimapToMicro.lua#L218) |
| `M:UpdateOrderList` | [L236](../../MicroMenu/FluxMinimapToMicro.lua#L236) |
| `M:GetEnabledButtonsOrdered` | [L269](../../MicroMenu/FluxMinimapToMicro.lua#L269) |
| `M:SetButtonOrder` | [L276](../../MicroMenu/FluxMinimapToMicro.lua#L276) |
| `M:GetButtonOrder` | [L289](../../MicroMenu/FluxMinimapToMicro.lua#L289) |
| `M:CycleMode` | [L300](../../MicroMenu/FluxMinimapToMicro.lua#L300) |
| `M:GetFriendlyMinimapButtonName` | [L399](../../MicroMenu/FluxMinimapToMicro.lua#L399) |
| `M:HarvestNamedMinimapButtons` | [L498](../../MicroMenu/FluxMinimapToMicro.lua#L498) |
| `M:ScanButtons` | [L574](../../MicroMenu/FluxMinimapToMicro.lua#L574) |
| `M:IsMinimapButtonPresent` | [L599](../../MicroMenu/FluxMinimapToMicro.lua#L599) |
| `M:GetButtonIcon` | [L632](../../MicroMenu/FluxMinimapToMicro.lua#L632) |
| `M:GetButtonIconTexture` | [L663](../../MicroMenu/FluxMinimapToMicro.lua#L663) |
| `M:UpdateMicroButtonIconFromMinimap` | [L688](../../MicroMenu/FluxMinimapToMicro.lua#L688) |
| `M:CreateConfigPopup` | [L709](../../MicroMenu/FluxMinimapToMicro.lua#L709) |
| `M:ShowConfigPopup` | [L772](../../MicroMenu/FluxMinimapToMicro.lua#L772) |
| `M:HideConfigPopup` | [L789](../../MicroMenu/FluxMinimapToMicro.lua#L789) |
| `M:CreateConfigButton` | [L800](../../MicroMenu/FluxMinimapToMicro.lua#L800) |
| `M:ApplyModeTint` | [L891](../../MicroMenu/FluxMinimapToMicro.lua#L891) |
| `M:UpdateConfigPopupTints` | [L905](../../MicroMenu/FluxMinimapToMicro.lua#L905) |
| `M:HandleDragDrop` | [L917](../../MicroMenu/FluxMinimapToMicro.lua#L917) |
| `M:ReorderButtons` | [L975](../../MicroMenu/FluxMinimapToMicro.lua#L975) |
| `M:RefreshConfigPopupLayout` | [L1048](../../MicroMenu/FluxMinimapToMicro.lua#L1048) |
| `operation.run` | [L1141](../../MicroMenu/FluxMinimapToMicro.lua#L1141) |
| `M:RebuildMicroButtons` | [L1229](../../MicroMenu/FluxMinimapToMicro.lua#L1229) |
| `M:CreateMicroButtonForMinimap` | [L1259](../../MicroMenu/FluxMinimapToMicro.lua#L1259) |
| `M:ShouldHideFromLeftPopup` | [L1303](../../MicroMenu/FluxMinimapToMicro.lua#L1303) |
| `M:GetEnabledButtonNames` | [L1308](../../MicroMenu/FluxMinimapToMicro.lua#L1308) |
| `FluxMinimapToMicro_RefreshPopupAccent` | [L1414](../../MicroMenu/FluxMinimapToMicro.lua#L1414) |

### MicroMenu/FluxTradeSkillMicro.lua

Owner: [17-micromenu.md](../17-micromenu.md).

| Declaration | Source |
|---|---|
| `M:GetDB` | [L93](../../MicroMenu/FluxTradeSkillMicro.lua#L93) |
| `M:IsEnabled` | [L98](../../MicroMenu/FluxTradeSkillMicro.lua#L98) |
| `M:EnsureRowVisible` | [L104](../../MicroMenu/FluxTradeSkillMicro.lua#L104) |
| `M:BootstrapVisibilityIfNeeded` | [L111](../../MicroMenu/FluxTradeSkillMicro.lua#L111) |
| `M:MakeKey` | [L140](../../MicroMenu/FluxTradeSkillMicro.lua#L140) |
| `M:SafeGlobalKey` | [L158](../../MicroMenu/FluxTradeSkillMicro.lua#L158) |
| `M:GetIndividualGlobalName` | [L162](../../MicroMenu/FluxTradeSkillMicro.lua#L162) |
| `M:GetFlyoutGlobalName` | [L166](../../MicroMenu/FluxTradeSkillMicro.lua#L166) |
| `M:GetSkillDisplayName` | [L170](../../MicroMenu/FluxTradeSkillMicro.lua#L170) |
| `M:IsSkillKnown` | [L184](../../MicroMenu/FluxTradeSkillMicro.lua#L184) |
| `M:ShouldKeepRowInOrder` | [L194](../../MicroMenu/FluxTradeSkillMicro.lua#L194) |
| `M:EnumerateSkills` | [L300](../../MicroMenu/FluxTradeSkillMicro.lua#L300) |
| `M:GetLearnedSkills` | [L386](../../MicroMenu/FluxTradeSkillMicro.lua#L386) |
| `M:ResolvePlacement` | [L397](../../MicroMenu/FluxTradeSkillMicro.lua#L397) |
| `M:ShouldShowFlyoutButton` | [L451](../../MicroMenu/FluxTradeSkillMicro.lua#L451) |
| `M:IsIndividualOnBar` | [L457](../../MicroMenu/FluxTradeSkillMicro.lua#L457) |
| `M:IsRowActiveOnBar` | [L467](../../MicroMenu/FluxTradeSkillMicro.lua#L467) |
| `M:GetActiveBarRowIds` | [L483](../../MicroMenu/FluxTradeSkillMicro.lua#L483) |
| `M:MigrateSavedRowKeys` | [L556](../../MicroMenu/FluxTradeSkillMicro.lua#L556) |
| `M:OpenSkill` | [L625](../../MicroMenu/FluxTradeSkillMicro.lua#L625) |
| `M:OpenSkillByKey` | [L661](../../MicroMenu/FluxTradeSkillMicro.lua#L661) |
| `M:UpdateFlyoutLayout` | [L727](../../MicroMenu/FluxTradeSkillMicro.lua#L727) |
| `M:ClampFlyoutToScreen` | [L799](../../MicroMenu/FluxTradeSkillMicro.lua#L799) |
| `M:ToggleFlyout` | [L858](../../MicroMenu/FluxTradeSkillMicro.lua#L858) |
| `M:HideFlyout` | [L890](../../MicroMenu/FluxTradeSkillMicro.lua#L890) |
| `M:EnsureIndividualButton` | [L905](../../MicroMenu/FluxTradeSkillMicro.lua#L905) |
| `M:EnsureFlyoutButton` | [L944](../../MicroMenu/FluxTradeSkillMicro.lua#L944) |
| `M:SyncButtons` | [L989](../../MicroMenu/FluxTradeSkillMicro.lua#L989) |
| `M:Refresh` | [L1037](../../MicroMenu/FluxTradeSkillMicro.lua#L1037) |

### Minimap/FluxBuffDebuffFrames.lua

Owner: [18-minimap-and-trackers.md](../18-minimap-and-trackers.md).

| Declaration | Source |
|---|---|
| `M:PositionBuffFrames` | [L42](../../Minimap/FluxBuffDebuffFrames.lua#L42) |
| `M:RefreshBlizzardAuraFrames` | [L66](../../Minimap/FluxBuffDebuffFrames.lua#L66) |
| `M:TryInstallBlizzardAuraSqueezeHooks` | [L78](../../Minimap/FluxBuffDebuffFrames.lua#L78) |
| `M:RefreshBlizzardBuffDebuffSqueeze` | [L81](../../Minimap/FluxBuffDebuffFrames.lua#L81) |
| `M:HookConsolidatedBuffs` | [L84](../../Minimap/FluxBuffDebuffFrames.lua#L84) |
| `M:InstallOnMinimap` | [L87](../../Minimap/FluxBuffDebuffFrames.lua#L87) |
| `ifnotminimapthenreturnendminimap.RefreshBlizzardAuraFrames` | [L91](../../Minimap/FluxBuffDebuffFrames.lua#L91) |
| `endminimap.TryInstallBlizzardAuraSqueezeHooks` | [L94](../../Minimap/FluxBuffDebuffFrames.lua#L94) |
| `endminimap.RefreshBlizzardBuffDebuffSqueeze` | [L97](../../Minimap/FluxBuffDebuffFrames.lua#L97) |
| `endminimap.PositionBuffFrames` | [L100](../../Minimap/FluxBuffDebuffFrames.lua#L100) |

### Minimap/FluxMinimap.lua

Owner: [18-minimap-and-trackers.md](../18-minimap-and-trackers.md).

| Declaration | Source |
|---|---|
| `FluxMinimap:Initialize` | [L313](../../Minimap/FluxMinimap.lua#L313) |
| `FluxMinimap:RunEnforcerPass` | [L322](../../Minimap/FluxMinimap.lua#L322) |
| `FluxMinimap:RequestEnforcerBurst` | [L330](../../Minimap/FluxMinimap.lua#L330) |
| `FluxMinimap:CancelEnforcerTicker` | [L338](../../Minimap/FluxMinimap.lua#L338) |
| `FluxMinimap:EnsureEnforcerTicker` | [L347](../../Minimap/FluxMinimap.lua#L347) |
| `FluxMinimap.GetEnforcerBurstRemaining` | [L374](../../Minimap/FluxMinimap.lua#L374) |
| `FluxMinimap:Initialize` | [L383](../../Minimap/FluxMinimap.lua#L383) |
| `FluxMinimap_ApplyAppearanceAccent` | [L467](../../Minimap/FluxMinimap.lua#L467) |
| `FluxMinimap:UpdateStyle` | [L487](../../Minimap/FluxMinimap.lua#L487) |
| `FluxMinimap:CleanupBlizzardFrames` | [L549](../../Minimap/FluxMinimap.lua#L549) |
| `FluxMinimap:CleanupTimeManager` | [L635](../../Minimap/FluxMinimap.lua#L635) |
| `FluxMinimap:EnforcePosition` | [L650](../../Minimap/FluxMinimap.lua#L650) |
| `FluxMinimap:PositionIndicators` | [L691](../../Minimap/FluxMinimap.lua#L691) |
| `FluxMinimap:PositionInstanceDifficulty` | [L983](../../Minimap/FluxMinimap.lua#L983) |
| `FluxMinimap:PositionQueueStatusEye` | [L1168](../../Minimap/FluxMinimap.lua#L1168) |
| `FluxMinimap:EnsureQueueStatusEyeHooks` | [L1214](../../Minimap/FluxMinimap.lua#L1214) |
| `FluxMinimap:HookQuestWatchFramePositioning` | [L1296](../../Minimap/FluxMinimap.lua#L1296) |
| `QuestWatchFrame.SetPointQuestWatchFrame.SetPoint` | [L1331](../../Minimap/FluxMinimap.lua#L1331) |
| `WatchFrame.SetPointWatchFrame.SetPoint` | [L1353](../../Minimap/FluxMinimap.lua#L1353) |
| `FluxMinimap:UpdateQuestTrackerPosition` | [L1366](../../Minimap/FluxMinimap.lua#L1366) |
| `FluxMinimap:HandleEditMode` | [L1723](../../Minimap/FluxMinimap.lua#L1723) |
| `FluxMinimap:CreateInfoBar` | [L1867](../../Minimap/FluxMinimap.lua#L1867) |
| `FluxMinimap:ApplyInfoBarZoneTextFit` | [L2055](../../Minimap/FluxMinimap.lua#L2055) |
| `FluxMinimap:OnInfoBarZoneHitEnter` | [L2094](../../Minimap/FluxMinimap.lua#L2094) |
| `FluxMinimap:OnInfoBarZoneHitLeave` | [L2129](../../Minimap/FluxMinimap.lua#L2129) |
| `FluxMinimap:UpdateInfoBarZoneScroll` | [L2146](../../Minimap/FluxMinimap.lua#L2146) |
| `FluxMinimap:RefreshInfoBarZoneFit` | [L2196](../../Minimap/FluxMinimap.lua#L2196) |
| `FluxMinimap:UpdateInfoBarZone` | [L2200](../../Minimap/FluxMinimap.lua#L2200) |
| `FluxMinimap:UpdateInfoBarTime` | [L2237](../../Minimap/FluxMinimap.lua#L2237) |
| `FluxMinimap:RestoreNormalAnchors` | [L2276](../../Minimap/FluxMinimap.lua#L2276) |
| `FluxMinimap:EmbedInFrame` | [L2307](../../Minimap/FluxMinimap.lua#L2307) |
| `FluxMinimap:RefreshEmbeddedLayout` | [L2561](../../Minimap/FluxMinimap.lua#L2561) |
| `FluxMinimap:CalculateEmbeddedMapSize` | [L2595](../../Minimap/FluxMinimap.lua#L2595) |
| `FluxMinimap:RestoreToNormal` | [L2602](../../Minimap/FluxMinimap.lua#L2602) |
| `FluxMinimap:IsEmbedded` | [L2722](../../Minimap/FluxMinimap.lua#L2722) |
| `FluxMinimap:GetNormalWidth` | [L2727](../../Minimap/FluxMinimap.lua#L2727) |
| `FluxMinimap:HideEmbedded` | [L2739](../../Minimap/FluxMinimap.lua#L2739) |
| `FluxMinimap:ShowEmbedded` | [L2764](../../Minimap/FluxMinimap.lua#L2764) |
| `FluxMinimap.NotifyInfoFrameLayoutChanged` | [L2786](../../Minimap/FluxMinimap.lua#L2786) |
| `FluxMinimap:Refresh` | [L2799](../../Minimap/FluxMinimap.lua#L2799) |
| `Tracking.IsActive` | [L2901](../../Minimap/FluxMinimap.lua#L2901) |
| `Tracking.SetActive` | [L2907](../../Minimap/FluxMinimap.lua#L2907) |

### Minimap/FluxMinimapButtons.lua

Owner: [18-minimap-and-trackers.md](../18-minimap-and-trackers.md).

| Declaration | Source |
|---|---|
| `M:GetSetting` | [L72](../../Minimap/FluxMinimapButtons.lua#L72) |
| `M:SetSetting` | [L87](../../Minimap/FluxMinimapButtons.lua#L87) |
| `M:CanHideInCombat` | [L98](../../Minimap/FluxMinimapButtons.lua#L98) |
| `M:QueueRefresh` | [L275](../../Minimap/FluxMinimapButtons.lua#L275) |
| `M:OnAssignmentChanged` | [L286](../../Minimap/FluxMinimapButtons.lua#L286) |
| `btn.OnReceiveDragCallback` | [L337](../../Minimap/FluxMinimapButtons.lua#L337) |
| `endbtn.OnMacroRebound` | [L344](../../Minimap/FluxMinimapButtons.lua#L344) |
| `endbtn.OnDelete` | [L348](../../Minimap/FluxMinimapButtons.lua#L348) |
| `M:CreateContainer` | [L363](../../Minimap/FluxMinimapButtons.lua#L363) |
| `M:CreateButtons` | [L377](../../Minimap/FluxMinimapButtons.lua#L377) |
| `M:RefreshButtons` | [L390](../../Minimap/FluxMinimapButtons.lua#L390) |
| `M:GetSideWidth` | [L468](../../Minimap/FluxMinimapButtons.lua#L468) |
| `M:GetMinimapOffset` | [L475](../../Minimap/FluxMinimapButtons.lua#L475) |
| `M:GetTrackerOffset` | [L481](../../Minimap/FluxMinimapButtons.lua#L481) |
| `M:GetEmbeddedWidthReserve` | [L489](../../Minimap/FluxMinimapButtons.lua#L489) |
| `M:LayoutSlots` | [L535](../../Minimap/FluxMinimapButtons.lua#L535) |
| `M:UpdateSideBorder` | [L611](../../Minimap/FluxMinimapButtons.lua#L611) |
| `M:RefreshAppearanceAccent` | [L644](../../Minimap/FluxMinimapButtons.lua#L644) |
| `M:Show` | [L733](../../Minimap/FluxMinimapButtons.lua#L733) |
| `M:Hide` | [L740](../../Minimap/FluxMinimapButtons.lua#L740) |
| `M:IsShown` | [L753](../../Minimap/FluxMinimapButtons.lua#L753) |
| `M:PositionInWindow` | [L757](../../Minimap/FluxMinimapButtons.lua#L757) |
| `M:OnEmbedStateChanged` | [L764](../../Minimap/FluxMinimapButtons.lua#L764) |
| `M:RefreshLayout` | [L769](../../Minimap/FluxMinimapButtons.lua#L769) |
| `M:RequestRefresh` | [L795](../../Minimap/FluxMinimapButtons.lua#L795) |
| `M:Initialize` | [L818](../../Minimap/FluxMinimapButtons.lua#L818) |

### Minimap/FluxObjectiveTrackerScroll.lua

Owner: [18-minimap-and-trackers.md](../18-minimap-and-trackers.md).

| Declaration | Source |
|---|---|
| `FluxObjectiveTrackerScroll:UpdateQuestieVisibility` | [L76](../../Minimap/FluxObjectiveTrackerScroll.lua#L76) |
| `FluxObjectiveTrackerScroll.IsActiveFor` | [L192](../../Minimap/FluxObjectiveTrackerScroll.lua#L192) |
| `FluxObjectiveTrackerScroll:GetQuestTimer` | [L196](../../Minimap/FluxObjectiveTrackerScroll.lua#L196) |
| `FluxObjectiveTrackerScroll:PinTopModulePadding` | [L203](../../Minimap/FluxObjectiveTrackerScroll.lua#L203) |
| `FluxObjectiveTrackerScroll:PinLayoutHeight` | [L212](../../Minimap/FluxObjectiveTrackerScroll.lua#L212) |
| `FluxObjectiveTrackerScroll:ReassertDock` | [L259](../../Minimap/FluxObjectiveTrackerScroll.lua#L259) |
| `FluxObjectiveTrackerScroll:RecoverStuckDirty` | [L307](../../Minimap/FluxObjectiveTrackerScroll.lua#L307) |
| `FluxObjectiveTrackerScroll:CollapseModuleTopGap` | [L321](../../Minimap/FluxObjectiveTrackerScroll.lua#L321) |
| `FluxObjectiveTrackerScroll:AnchorHeader` | [L344](../../Minimap/FluxObjectiveTrackerScroll.lua#L344) |
| `mixin:ShouldDisplayQuest` | [L426](../../Minimap/FluxObjectiveTrackerScroll.lua#L426) |
| `tracker:BuildQuestWatchInfos` | [L445](../../Minimap/FluxObjectiveTrackerScroll.lua#L445) |
| `tracker:UpdateSingle` | [L481](../../Minimap/FluxObjectiveTrackerScroll.lua#L481) |
| `_G.SetQuestTitleLevelAndDifficultyColor_G.SetQuestTitleLevelAndDifficultyColor` | [L506](../../Minimap/FluxObjectiveTrackerScroll.lua#L506) |
| `ObjectiveTrackerBlockMixin:UpdateHighlight` | [L539](../../Minimap/FluxObjectiveTrackerScroll.lua#L539) |
| `FluxObjectiveTrackerScroll:DockQuestTimer` | [L553](../../Minimap/FluxObjectiveTrackerScroll.lua#L553) |
| `FluxObjectiveTrackerScroll:MeasureContentHeight` | [L672](../../Minimap/FluxObjectiveTrackerScroll.lua#L672) |
| `FluxObjectiveTrackerScroll:AnchorTrackerRightInScroll` | [L687](../../Minimap/FluxObjectiveTrackerScroll.lua#L687) |
| `FluxObjectiveTrackerScroll:SizeScrollContent` | [L704](../../Minimap/FluxObjectiveTrackerScroll.lua#L704) |
| `FluxObjectiveTrackerScroll:SettleTrackerHeight` | [L755](../../Minimap/FluxObjectiveTrackerScroll.lua#L755) |
| `FluxObjectiveTrackerScroll:EnsureVisibleBody` | [L789](../../Minimap/FluxObjectiveTrackerScroll.lua#L789) |
| `FluxObjectiveTrackerScroll:QueueFullLayout` | [L816](../../Minimap/FluxObjectiveTrackerScroll.lua#L816) |
| `FluxObjectiveTrackerScroll:LayoutScrollArea` | [L847](../../Minimap/FluxObjectiveTrackerScroll.lua#L847) |
| `FluxObjectiveTrackerScroll:_DoSyncAfterUpdate` | [L914](../../Minimap/FluxObjectiveTrackerScroll.lua#L914) |
| `FluxObjectiveTrackerScroll:SyncAfterUpdate` | [L1001](../../Minimap/FluxObjectiveTrackerScroll.lua#L1001) |
| `ObjectiveTrackerContainerMixin.UpdateObjectiveTrackerContainerMixin.Update` | [L1161](../../Minimap/FluxObjectiveTrackerScroll.lua#L1161) |
| `self._fluxSecureDirtyCbthencallback` | [L1165](../../Minimap/FluxObjectiveTrackerScroll.lua#L1165) |
| `FluxObjectiveTrackerScroll:StartForeverLoginPulse` | [L1287](../../Minimap/FluxObjectiveTrackerScroll.lua#L1287) |
| `FluxObjectiveTrackerScroll:InstallForeverCompat` | [L1322](../../Minimap/FluxObjectiveTrackerScroll.lua#L1322) |
| `FluxObjectiveTrackerScroll:ReadyForScrollDock` | [L1338](../../Minimap/FluxObjectiveTrackerScroll.lua#L1338) |
| `FluxObjectiveTrackerScroll:KickScrollLayoutOnce` | [L1354](../../Minimap/FluxObjectiveTrackerScroll.lua#L1354) |
| `FluxObjectiveTrackerScroll:EnsureViewport` | [L1374](../../Minimap/FluxObjectiveTrackerScroll.lua#L1374) |
| `outerViewport:ToggleCollapsed` | [L1419](../../Minimap/FluxObjectiveTrackerScroll.lua#L1419) |
| `FluxObjectiveTrackerScroll:ApplyViewportSize` | [L1490](../../Minimap/FluxObjectiveTrackerScroll.lua#L1490) |
| `FluxObjectiveTrackerScroll:RefreshLayout` | [L1511](../../Minimap/FluxObjectiveTrackerScroll.lua#L1511) |

### Minimap/FluxQuestie.lua

Owner: [18-minimap-and-trackers.md](../18-minimap-and-trackers.md).

| Declaration | Source |
|---|---|
| `FluxQuestie:IsTrackerEnabled` | [L57](../../Minimap/FluxQuestie.lua#L57) |
| `FluxQuestie:RequestLayout` | [L64](../../Minimap/FluxQuestie.lua#L64) |
| `FluxQuestie:HookHeader` | [L84](../../Minimap/FluxQuestie.lua#L84) |
| `FluxQuestie:Initialize` | [L92](../../Minimap/FluxQuestie.lua#L92) |
| `FluxQuestie:UpdateLayout` | [L139](../../Minimap/FluxQuestie.lua#L139) |
| `FluxQuestie:ReleaseQuestTimer` | [L185](../../Minimap/FluxQuestie.lua#L185) |
| `FluxQuestie:DockQuestTimer` | [L194](../../Minimap/FluxQuestie.lua#L194) |
| `FluxQuestie:UpdateScrollRange` | [L228](../../Minimap/FluxQuestie.lua#L228) |
| `FluxQuestie:StyleBaseFrame` | [L249](../../Minimap/FluxQuestie.lua#L249) |
| `FluxQuestie:SizeQuestFrame` | [L331](../../Minimap/FluxQuestie.lua#L331) |
| `FluxQuestie:StyleLines` | [L404](../../Minimap/FluxQuestie.lua#L404) |

### NamePlates/CastBarSchools.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `module.Added` | [L81](../../NamePlates/CastBarSchools.lua#L81) |
| `module.Removed` | [L116](../../NamePlates/CastBarSchools.lua#L116) |
| `module.Refresh` | [L125](../../NamePlates/CastBarSchools.lua#L125) |
| `module.Poll` | [L135](../../NamePlates/CastBarSchools.lua#L135) |

### NamePlates/ComboPoints.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `Combo.Added` | [L127](../../NamePlates/ComboPoints.lua#L127) |
| `Combo.Removed` | [L128](../../NamePlates/ComboPoints.lua#L128) |
| `Combo.Refresh` | [L131](../../NamePlates/ComboPoints.lua#L131) |
| `Combo.RefreshAll` | [L134](../../NamePlates/ComboPoints.lua#L134) |

### NamePlates/Core.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `NP.IsClassicFamily` | [L26](../../NamePlates/Core.lua#L26) |
| `NP.IsSecretClient` | [L43](../../NamePlates/Core.lua#L43) |
| `NP.IsLiveClient` | [L52](../../NamePlates/Core.lua#L52) |
| `NP.PlateTextOffsetY` | [L61](../../NamePlates/Core.lua#L61) |
| `NP.IsThreatSupported` | [L72](../../NamePlates/Core.lua#L72) |
| `NP.IsLevelSupported` | [L76](../../NamePlates/Core.lua#L76) |
| `NP.GetDB` | [L95](../../NamePlates/Core.lua#L95) |
| `NP.IsSecret` | [L125](../../NamePlates/Core.lua#L125) |
| `NP.IsUsable` | [L142](../../NamePlates/Core.lua#L142) |
| `NP.BoolTest` | [L154](../../NamePlates/Core.lua#L154) |
| `NP.GetPlate` | [L171](../../NamePlates/Core.lua#L171) |
| `NP.GetParts` | [L188](../../NamePlates/Core.lua#L188) |
| `NP.CreateHost` | [L213](../../NamePlates/Core.lua#L213) |
| `NP.AttachHost` | [L223](../../NamePlates/Core.lua#L223) |
| `NP.ReleaseHost` | [L246](../../NamePlates/Core.lua#L246) |
| `NP.UsesClassicHealthBar` | [L255](../../NamePlates/Core.lua#L255) |
| `NP.CreateClientPlate` | [L286](../../NamePlates/Core.lua#L286) |
| `NP.FitPlate` | [L301](../../NamePlates/Core.lua#L301) |
| `NP.IsUnitTarget` | [L320](../../NamePlates/Core.lua#L320) |
| `NP.ShowPlate` | [L328](../../NamePlates/Core.lua#L328) |
| `NP.SetThreatTint` | [L352](../../NamePlates/Core.lua#L352) |
| `NP.ThreatTint` | [L365](../../NamePlates/Core.lua#L365) |
| `NP.TintPlateChrome` | [L425](../../NamePlates/Core.lua#L425) |
| `NP.ResetPlateChrome` | [L445](../../NamePlates/Core.lua#L445) |
| `NP.RegisterModule` | [L484](../../NamePlates/Core.lua#L484) |
| `NP.RefreshUnit` | [L564](../../NamePlates/Core.lua#L564) |
| `NP.RefreshAll` | [L572](../../NamePlates/Core.lua#L572) |
| `Quest.Added` | [L982](../../NamePlates/Core.lua#L982) |
| `Quest.Removed` | [L985](../../NamePlates/Core.lua#L985) |
| `Quest.Refresh` | [L989](../../NamePlates/Core.lua#L989) |
| `Quest.RefreshAll` | [L990](../../NamePlates/Core.lua#L990) |
| `Quest.Poll` | [L1002](../../NamePlates/Core.lua#L1002) |

### NamePlates/Countdown.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `Countdown.Added` | [L835](../../NamePlates/Countdown.lua#L835) |
| `Countdown.Removed` | [L839](../../NamePlates/Countdown.lua#L839) |
| `Countdown.Refresh` | [L844](../../NamePlates/Countdown.lua#L844) |
| `Countdown.RefreshAll` | [L848](../../NamePlates/Countdown.lua#L848) |
| `Countdown.Poll` | [L852](../../NamePlates/Countdown.lua#L852) |

### NamePlates/Level.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `Level.Added` | [L224](../../NamePlates/Level.lua#L224) |
| `Level.Removed` | [L230](../../NamePlates/Level.lua#L230) |
| `Level.Refresh` | [L240](../../NamePlates/Level.lua#L240) |
| `Level.Poll` | [L246](../../NamePlates/Level.lua#L246) |

### NamePlates/SecureAuras.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `SecureAuras.Release` | [L86](../../NamePlates/SecureAuras.lua#L86) |
| `SecureAuras.Update` | [L312](../../NamePlates/SecureAuras.lua#L312) |

### NamePlates/Threat.lua

Owner: [19-nameplates.md](../19-nameplates.md).

| Declaration | Source |
|---|---|
| `NP.GetThreatPlateWidth` | [L20](../../NamePlates/Threat.lua#L20) |
| `Threat.Added` | [L299](../../NamePlates/Threat.lua#L299) |
| `Threat.Removed` | [L303](../../NamePlates/Threat.lua#L303) |
| `Threat.Refresh` | [L316](../../NamePlates/Threat.lua#L316) |
| `Threat.Poll` | [L320](../../NamePlates/Threat.lua#L320) |

### Other/FluxChatColumnMicros.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `true_G.CharacterFrame_OnShow` | [L595](../../Other/FluxChatColumnMicros.lua#L595) |
| `true_G.CharacterFrame_OnHide` | [L602](../../Other/FluxChatColumnMicros.lua#L602) |
| `FluxChatColumnMicros.Create` | [L1384](../../Other/FluxChatColumnMicros.lua#L1384) |

### Other/FluxChatCopyPaste.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `FluxCCP.openFluxCCPCopyFrame` | [L109](../../Other/FluxChatCopyPaste.lua#L109) |
| `FluxCCP.createBnetString` | [L178](../../Other/FluxChatCopyPaste.lua#L178) |
| `FluxCCP.removeChatJunk` | [L201](../../Other/FluxChatCopyPaste.lua#L201) |
| `FluxCCP.SocialChatButtonName` | [L435](../../Other/FluxChatCopyPaste.lua#L435) |
| `FluxCCP.IsChatButtonEnabled` | [L445](../../Other/FluxChatCopyPaste.lua#L445) |
| `FluxCCP.AttachColumnToDock` | [L556](../../Other/FluxChatCopyPaste.lua#L556) |
| `FluxCCP.PinClassicButtonFrame` | [L671](../../Other/FluxChatCopyPaste.lua#L671) |
| `FluxCCP.PlaceColumnButtons` | [L721](../../Other/FluxChatCopyPaste.lua#L721) |
| `FluxCCP:UpdateColumnButtons` | [L885](../../Other/FluxChatCopyPaste.lua#L885) |
| `FluxCCP:InstallColumnButtons` | [L915](../../Other/FluxChatCopyPaste.lua#L915) |
| `FluxCCP:loadUrlColor` | [L1162](../../Other/FluxChatCopyPaste.lua#L1162) |
| `FluxCCP.fluxccpChatWebLinks` | [L1184](../../Other/FluxChatCopyPaste.lua#L1184) |
| `ItemRefTooltip:SetHyperlink` | [L1256](../../Other/FluxChatCopyPaste.lua#L1256) |
| `FluxCCP.createUrlLinkFrame` | [L1263](../../Other/FluxChatCopyPaste.lua#L1263) |
| `FluxCCP:updateChatOptions` | [L1267](../../Other/FluxChatCopyPaste.lua#L1267) |
| `FluxCCP:RGBToHex` | [L1290](../../Other/FluxChatCopyPaste.lua#L1290) |

### Other/FluxChatFrame.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `_G.FluxChatFrame_GetPrimaryChatHeight` | [L458](../../Other/FluxChatFrame.lua#L458) |
| `_G.FluxChatFrame_GetPrimaryBottomInsetY` | [L484](../../Other/FluxChatFrame.lua#L484) |
| `_G.FluxChatFrame_GetPrimaryColumnBottomY` | [L490](../../Other/FluxChatFrame.lua#L490) |
| `_G.FluxChatFrame_GetPrimaryTabHeight` | [L495](../../Other/FluxChatFrame.lua#L495) |
| `_G.FluxChatFrame_GetPrimaryColumnTopY` | [L500](../../Other/FluxChatFrame.lua#L500) |
| `_G.FluxChatFrame_GetPrimaryChatTop` | [L505](../../Other/FluxChatFrame.lua#L505) |
| `_G.FluxChatFrame_GetBesideMicromenuGap` | [L534](../../Other/FluxChatFrame.lua#L534) |
| `_G.FluxChatFrame_ApplyPrimaryPosition` | [L901](../../Other/FluxChatFrame.lua#L901) |
| `_G.FluxChatFrame_UpdateAfterStripLayout` | [L908](../../Other/FluxChatFrame.lua#L908) |
| `_G.FluxChatFrame_SetDragHold` | [L915](../../Other/FluxChatFrame.lua#L915) |
| `_G.FluxChatFrame_RefreshSocialLayout` | [L1254](../../Other/FluxChatFrame.lua#L1254) |

### Other/FluxCooldownDefaults.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `Defaults.IsAvailable` | [L33](../../Other/FluxCooldownDefaults.lua#L33) |
| `Defaults.BuildPlan` | [L57](../../Other/FluxCooldownDefaults.lua#L57) |
| `Defaults.BuildDefaults` | [L165](../../Other/FluxCooldownDefaults.lua#L165) |
| `Defaults.GetGeometry` | [L204](../../Other/FluxCooldownDefaults.lua#L204) |
| `Defaults.Request` | [L349](../../Other/FluxCooldownDefaults.lua#L349) |
| `Defaults.TestBoundary` | [L357](../../Other/FluxCooldownDefaults.lua#L357) |
| `Defaults.Status` | [L372](../../Other/FluxCooldownDefaults.lua#L372) |
| `SlashCmdList.FLUXCOOLDOWNS` | [L410](../../Other/FluxCooldownDefaults.lua#L410) |

### Other/FluxEquipSlotFlyout.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `operation:Cancel` | [L51](../../Other/FluxEquipSlotFlyout.lua#L51) |
| `Flyout.CancelHideTimer` | [L63](../../Other/FluxEquipSlotFlyout.lua#L63) |
| `Flyout.CancelShowTimer` | [L67](../../Other/FluxEquipSlotFlyout.lua#L67) |
| `Flyout.IsOpenFor` | [L71](../../Other/FluxEquipSlotFlyout.lua#L71) |
| `Flyout.Hide` | [L84](../../Other/FluxEquipSlotFlyout.lua#L84) |
| `truebtn.SetChecked` | [L248](../../Other/FluxEquipSlotFlyout.lua#L248) |
| `region.Show` | [L274](../../Other/FluxEquipSlotFlyout.lua#L274) |
| `Flyout.ScheduleHideSoon` | [L294](../../Other/FluxEquipSlotFlyout.lua#L294) |
| `Flyout.Show` | [L450](../../Other/FluxEquipSlotFlyout.lua#L450) |
| `Flyout.NotifyEnter` | [L517](../../Other/FluxEquipSlotFlyout.lua#L517) |
| `Flyout.NotifyLeave` | [L537](../../Other/FluxEquipSlotFlyout.lua#L537) |
| `Flyout.SetOnEquipped` | [L542](../../Other/FluxEquipSlotFlyout.lua#L542) |

### Other/FluxHUDTooltip.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `ns.ApplyHUDTooltipPosition` | [L57](../../Other/FluxHUDTooltip.lua#L57) |
| `ns.SetHUDTooltipOwner` | [L88](../../Other/FluxHUDTooltip.lua#L88) |

### Other/FluxInputDebug.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `Debug.Capture` | [L107](../../Other/FluxInputDebug.lua#L107) |
| `Debug.CaptureEditMode` | [L178](../../Other/FluxInputDebug.lua#L178) |
| `Debug.CaptureBags` | [L222](../../Other/FluxInputDebug.lua#L222) |
| `Debug.CaptureTooltip` | [L309](../../Other/FluxInputDebug.lua#L309) |
| `Debug.CaptureCooldown` | [L370](../../Other/FluxInputDebug.lua#L370) |
| `SlashCmdList.FLUXINPUT` | [L437](../../Other/FluxInputDebug.lua#L437) |

### Other/FluxLoot.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `FluxLoot:Refresh` | [L450](../../Other/FluxLoot.lua#L450) |
| `FluxLoot:Preview` | [L476](../../Other/FluxLoot.lua#L476) |

### Other/FluxPerfCapture.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `Capture.Print` | [L233](../../Other/FluxPerfCapture.lua#L233) |
| `Capture.Cancel` | [L277](../../Other/FluxPerfCapture.lua#L277) |
| `Capture.Start` | [L287](../../Other/FluxPerfCapture.lua#L287) |
| `Capture.StopWatch` | [L665](../../Other/FluxPerfCapture.lua#L665) |
| `Capture.WatchStatus` | [L692](../../Other/FluxPerfCapture.lua#L692) |
| `Capture.GetActiveWatchReport` | [L703](../../Other/FluxPerfCapture.lua#L703) |
| `Capture.StartWatch` | [L881](../../Other/FluxPerfCapture.lua#L881) |
| `Capture.PrintSpikes` | [L903](../../Other/FluxPerfCapture.lua#L903) |

### Other/FluxPerfDebug.lua

Owner: [08-shared-services.md](../08-shared-services.md).

| Declaration | Source |
|---|---|
| `P.ResetStats` | [L233](../../Other/FluxPerfDebug.lua#L233) |

### Other/FluxTradeFoodWater.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `Module.CreateButtons` | [L452](../../Other/FluxTradeFoodWater.lua#L452) |
| `Module.UpdateButtonVisibility` | [L555](../../Other/FluxTradeFoodWater.lua#L555) |
| `Module.Initialize` | [L618](../../Other/FluxTradeFoodWater.lua#L618) |

### Other/FluxVehicleExitButton.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `FluxVehicleExitButton:Create` | [L76](../../Other/FluxVehicleExitButton.lua#L76) |
| `FluxVehicleExitButton:RegisterEvents` | [L145](../../Other/FluxVehicleExitButton.lua#L145) |
| `FluxVehicleExitButton:OnEvent` | [L169](../../Other/FluxVehicleExitButton.lua#L169) |
| `FluxVehicleExitButton:CanExitVehicle` | [L200](../../Other/FluxVehicleExitButton.lua#L200) |
| `FluxVehicleExitButton:Update` | [L218](../../Other/FluxVehicleExitButton.lua#L218) |
| `FluxVehicleExitButton:OnClick` | [L258](../../Other/FluxVehicleExitButton.lua#L258) |
| `FluxVehicleExitButton:OnEnter` | [L283](../../Other/FluxVehicleExitButton.lua#L283) |
| `FluxVehicleExitButton:UpdatePosition` | [L328](../../Other/FluxVehicleExitButton.lua#L328) |

### Other/FluxVehicleSeats.lua

Owner: [25-other-qol.md](../25-other-qol.md).

| Declaration | Source |
|---|---|
| `FluxVehicleSeats_UpdateAnchor` | [L329](../../Other/FluxVehicleSeats.lua#L329) |

### RaidFrame/FluxRaidAuras.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `A.OnHiddenGroupBuffsChanged` | [L101](../../RaidFrame/FluxRaidAuras.lua#L101) |
| `A.Setup` | [L538](../../RaidFrame/FluxRaidAuras.lua#L538) |
| `A.Update` | [L791](../../RaidFrame/FluxRaidAuras.lua#L791) |
| `A.UpdateDispel` | [L863](../../RaidFrame/FluxRaidAuras.lua#L863) |
| `A.Refresh` | [L891](../../RaidFrame/FluxRaidAuras.lua#L891) |
| `A.Clear` | [L901](../../RaidFrame/FluxRaidAuras.lua#L901) |
| `A.Diagnostics` | [L910](../../RaidFrame/FluxRaidAuras.lua#L910) |
| `A.DebugDuration` | [L946](../../RaidFrame/FluxRaidAuras.lua#L946) |

### RaidFrame/FluxRaidCompat.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `FluxRaidCompat.UnitTokenValid` | [L71](../../RaidFrame/FluxRaidCompat.lua#L71) |
| `FluxRaidCompat.CallCUF` | [L90](../../RaidFrame/FluxRaidCompat.lua#L90) |
| `FluxRaidCompat.ShouldDisplayBorder` | [L104](../../RaidFrame/FluxRaidCompat.lua#L104) |
| `FluxRaidCompat.HasCompactRaidFrameManager` | [L117](../../RaidFrame/FluxRaidCompat.lua#L117) |
| `FluxRaidCompat.CanPositionRaidManager` | [L126](../../RaidFrame/FluxRaidCompat.lua#L126) |
| `FluxRaidCompat.CanUsePetBattleStateDriver` | [L131](../../RaidFrame/FluxRaidCompat.lua#L131) |
| `FluxRaidCompat.GetChatTabLift` | [L137](../../RaidFrame/FluxRaidCompat.lua#L137) |
| `FluxRaidCompat.ApplyPrivateAuraMixin` | [L142](../../RaidFrame/FluxRaidCompat.lua#L142) |
| `FluxRaidCompat.GetOutOfRange` | [L194](../../RaidFrame/FluxRaidCompat.lua#L194) |
| `FluxRaidCompat.ApplyRangeAlpha` | [L220](../../RaidFrame/FluxRaidCompat.lua#L220) |
| `FluxRaidCompat.BuildVisibleGroupsReverse` | [L281](../../RaidFrame/FluxRaidCompat.lua#L281) |
| `FluxRaidCompat.ComputeReverseColumnLayout` | [L294](../../RaidFrame/FluxRaidCompat.lua#L294) |
| `FluxRaidCompat.IsSecret` | [L335](../../RaidFrame/FluxRaidCompat.lua#L335) |
| `FluxRaidCompat.PlainBool` | [L339](../../RaidFrame/FluxRaidCompat.lua#L339) |
| `FluxRaidCompat.HasHealthPercent` | [L343](../../RaidFrame/FluxRaidCompat.lua#L343) |
| `FluxRaidCompat.HasPowerPercent` | [L349](../../RaidFrame/FluxRaidCompat.lua#L349) |
| `FluxRaidCompat.HasPrivateAuraContainer` | [L355](../../RaidFrame/FluxRaidCompat.lua#L355) |
| `FluxRaidCompat.HasRangeAlphaBoolean` | [L363](../../RaidFrame/FluxRaidCompat.lua#L363) |
| `FluxRaidCompat.GetHealthPercent` | [L370](../../RaidFrame/FluxRaidCompat.lua#L370) |
| `FluxRaidCompat.GetPowerPercent` | [L407](../../RaidFrame/FluxRaidCompat.lua#L407) |

### RaidFrame/FluxRaidFrame.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `FluxRaid_GetCVarBool` | [L7](../../RaidFrame/FluxRaidFrame.lua#L7) |
| `FluxRaid_ShouldClassColorNames` | [L18](../../RaidFrame/FluxRaidFrame.lua#L18) |
| `FluxRaid_DisplayMainTankAndAssistCVarEnabled` | [L26](../../RaidFrame/FluxRaidFrame.lua#L26) |
| `FluxRaid_IsDispelHighlightEnabled` | [L30](../../RaidFrame/FluxRaidFrame.lua#L30) |
| `FluxRaid_IsFluxRaidEnabled` | [L41](../../RaidFrame/FluxRaidFrame.lua#L41) |
| `FluxRaid_ApplyRangePollInterval` | [L52](../../RaidFrame/FluxRaidFrame.lua#L52) |
| `FluxRaid_GetRangePollStats` | [L55](../../RaidFrame/FluxRaidFrame.lua#L55) |
| `FluxRaid_GetMTMAPollStats` | [L59](../../RaidFrame/FluxRaidFrame.lua#L59) |
| `FluxRaid_ApplyOptionsFromDB` | [L75](../../RaidFrame/FluxRaidFrame.lua#L75) |
| `EventHandlers:GROUP_ROSTER_UPDATE` | [L200](../../RaidFrame/FluxRaidFrame.lua#L200) |
| `EventHandlers:PARTY_MEMBERS_CHANGED` | [L208](../../RaidFrame/FluxRaidFrame.lua#L208) |
| `EventHandlers:CVAR_UPDATE` | [L214](../../RaidFrame/FluxRaidFrame.lua#L214) |
| `EventHandlers:PLAYER_ENTERING_WORLD` | [L218](../../RaidFrame/FluxRaidFrame.lua#L218) |
| `EventHandlers:PLAYER_REGEN_ENABLED` | [L225](../../RaidFrame/FluxRaidFrame.lua#L225) |
| `EventHandlers:PLAYER_REGEN_DISABLED` | [L236](../../RaidFrame/FluxRaidFrame.lua#L236) |
| `EventHandlers:SPELLS_CHANGED` | [L244](../../RaidFrame/FluxRaidFrame.lua#L244) |
| `EventHandlers:HIDDEN_GROUP_BUFFS_CHANGED` | [L252](../../RaidFrame/FluxRaidFrame.lua#L252) |
| `EventHandlers:PET_BATTLE_CLOSE` | [L264](../../RaidFrame/FluxRaidFrame.lua#L264) |
| `EventHandlers:COMPACT_UNIT_FRAME_PROFILES_LOADED` | [L268](../../RaidFrame/FluxRaidFrame.lua#L268) |
| `EventHandlers:DISPLAY_SIZE_CHANGED` | [L274](../../RaidFrame/FluxRaidFrame.lua#L274) |
| `EventHandlers:UI_SCALE_CHANGED` | [L280](../../RaidFrame/FluxRaidFrame.lua#L280) |
| `EventHandlers:PLAYER_TARGET_CHANGED` | [L286](../../RaidFrame/FluxRaidFrame.lua#L286) |
| `EventHandlers:PLAYER_ROLES_ASSIGNED` | [L292](../../RaidFrame/FluxRaidFrame.lua#L292) |
| `EventHandlers:READY_CHECK` | [L298](../../RaidFrame/FluxRaidFrame.lua#L298) |
| `EventHandlers:READY_CHECK_CONFIRM` | [L304](../../RaidFrame/FluxRaidFrame.lua#L304) |
| `EventHandlers:READY_CHECK_FINISHED` | [L310](../../RaidFrame/FluxRaidFrame.lua#L310) |
| `EventHandlers:RAID_TARGET_UPDATE` | [L316](../../RaidFrame/FluxRaidFrame.lua#L316) |
| `FluxRaid_OnLoad` | [L325](../../RaidFrame/FluxRaidFrame.lua#L325) |
| `FluxRaid_OnEvent` | [L379](../../RaidFrame/FluxRaidFrame.lua#L379) |

### RaidFrame/FluxRaidFrame_BigDebuffs.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `BigDebuffs:Refresh` | [L119](../../RaidFrame/FluxRaidFrame_BigDebuffs.lua#L119) |

### RaidFrame/FluxRaidHealerExtras.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `E.GetClassBuffFilter` | [L90](../../RaidFrame/FluxRaidHealerExtras.lua#L90) |
| `E.InvalidateClassBuffFilter` | [L108](../../RaidFrame/FluxRaidHealerExtras.lua#L108) |
| `E.Clear` | [L138](../../RaidFrame/FluxRaidHealerExtras.lua#L138) |
| `E.Setup` | [L142](../../RaidFrame/FluxRaidHealerExtras.lua#L142) |
| `E.Update` | [L185](../../RaidFrame/FluxRaidHealerExtras.lua#L185) |
| `E.RefreshLayout` | [L367](../../RaidFrame/FluxRaidHealerExtras.lua#L367) |
| `E.RefreshRoster` | [L383](../../RaidFrame/FluxRaidHealerExtras.lua#L383) |
| `E.OnEvent` | [L405](../../RaidFrame/FluxRaidHealerExtras.lua#L405) |
| `endendE.GetExtraCells` | [L428](../../RaidFrame/FluxRaidHealerExtras.lua#L428) |

### RaidFrame/FluxRaidHoTs.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `H.IsSupported` | [L48](../../RaidFrame/FluxRaidHoTs.lua#L48) |
| `H.Learn` | [L81](../../RaidFrame/FluxRaidHoTs.lua#L81) |
| `H.OnEvent` | [L263](../../RaidFrame/FluxRaidHoTs.lua#L263) |
| `H.Setup` | [L332](../../RaidFrame/FluxRaidHoTs.lua#L332) |
| `H.Update` | [L365](../../RaidFrame/FluxRaidHoTs.lua#L365) |
| `H.Clear` | [L379](../../RaidFrame/FluxRaidHoTs.lua#L379) |
| `H.GetStatus` | [L389](../../RaidFrame/FluxRaidHoTs.lua#L389) |

### RaidFrame/FluxRaidLayout.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `FluxRaid_GetColumnHeight` | [L71](../../RaidFrame/FluxRaidLayout.lua#L71) |
| `FluxRaid_GetMTMAChildStep` | [L75](../../RaidFrame/FluxRaidLayout.lua#L75) |
| `FluxRaid_QueueWork` | [L83](../../RaidFrame/FluxRaidLayout.lua#L83) |
| `FluxRaid_GetMTMARosterCount` | [L181](../../RaidFrame/FluxRaidLayout.lua#L181) |
| `FluxRaid_GetPreviewStackVerticalPosition` | [L325](../../RaidFrame/FluxRaidLayout.lua#L325) |
| `FluxRaidFrame_UpdatePosition` | [L330](../../RaidFrame/FluxRaidLayout.lua#L330) |
| `FluxRaid_ComputeSyntheticGroup2ColumnLeftX` | [L348](../../RaidFrame/FluxRaidLayout.lua#L348) |
| `FluxRaid_GetPlacement2FocusAnchorBottomRight` | [L376](../../RaidFrame/FluxRaidLayout.lua#L376) |
| `FluxRaid_GetFirstGroupNthMemberBottomFromScreen` | [L816](../../RaidFrame/FluxRaidLayout.lua#L816) |
| `FluxRaid_QueueReadinessRetry` | [L941](../../RaidFrame/FluxRaidLayout.lua#L941) |
| `FluxRaid_QueueConfigureAndRefresh` | [L946](../../RaidFrame/FluxRaidLayout.lua#L946) |
| `FluxRaid_InstallManagerHooks` | [L1168](../../RaidFrame/FluxRaidLayout.lua#L1168) |
| `FluxRaid_ScheduleBlizzardGridHideCheck` | [L1190](../../RaidFrame/FluxRaidLayout.lua#L1190) |
| `FluxRaid_ApplyBlizzardCompactGridHidden` | [L1203](../../RaidFrame/FluxRaidLayout.lua#L1203) |
| `FluxRaid_RestoreBlizzardRaidFrames` | [L1231](../../RaidFrame/FluxRaidLayout.lua#L1231) |
| `FluxRaid_RunPendingCombatWork` | [L1254](../../RaidFrame/FluxRaidLayout.lua#L1254) |
| `FluxRaid_OnRosterOrPartyChanged` | [L1295](../../RaidFrame/FluxRaidLayout.lua#L1295) |
| `FluxRaid_InitLayoutFrames` | [L1320](../../RaidFrame/FluxRaidLayout.lua#L1320) |
| `FluxRaid_InstallPetBattleDriver` | [L1354](../../RaidFrame/FluxRaidLayout.lua#L1354) |
| `FluxRaid_DisableBlizzardNow` | [L1402](../../RaidFrame/FluxRaidLayout.lua#L1402) |
| `FluxRaid_PositionContainer` | [L1406](../../RaidFrame/FluxRaidLayout.lua#L1406) |

### RaidFrame/FluxRaidPrediction.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `Prediction.Setup` | [L116](../../RaidFrame/FluxRaidPrediction.lua#L116) |
| `Prediction.Update` | [L262](../../RaidFrame/FluxRaidPrediction.lua#L262) |
| `Prediction.UpdatePowerCost` | [L310](../../RaidFrame/FluxRaidPrediction.lua#L310) |
| `Prediction.Clear` | [L337](../../RaidFrame/FluxRaidPrediction.lua#L337) |

### RaidFrame/FluxRaidPreview.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `FluxRaidPreviewUnit_OnLoad` | [L384](../../RaidFrame/FluxRaidPreview.lua#L384) |
| `FluxRaidPreview_ApplyIdleHighlights` | [L491](../../RaidFrame/FluxRaidPreview.lua#L491) |
| `FluxRaidPreview_RefreshLayout` | [L885](../../RaidFrame/FluxRaidPreview.lua#L885) |
| `FluxRaidPreview.CreateOptionsPreview` | [L922](../../RaidFrame/FluxRaidPreview.lua#L922) |
| `scene:Render` | [L927](../../RaidFrame/FluxRaidPreview.lua#L927) |
| `FluxRaidPreview.PaintPartyAuras` | [L943](../../RaidFrame/FluxRaidPreview.lua#L943) |
| `FluxRaidPreview.Show` | [L952](../../RaidFrame/FluxRaidPreview.lua#L952) |
| `FluxRaidPreview.Hide` | [L966](../../RaidFrame/FluxRaidPreview.lua#L966) |
| `FluxRaidPreview.Toggle` | [L974](../../RaidFrame/FluxRaidPreview.lua#L974) |
| `FluxRaidPreview.IsPartyShown` | [L982](../../RaidFrame/FluxRaidPreview.lua#L982) |
| `FluxRaidPreview.ToggleParty` | [L987](../../RaidFrame/FluxRaidPreview.lua#L987) |
| `FluxRaidPreview.RefreshFromOptions` | [L994](../../RaidFrame/FluxRaidPreview.lua#L994) |
| `FluxRaidPreviewUnit_OnEnter` | [L1003](../../RaidFrame/FluxRaidPreview.lua#L1003) |
| `FluxRaidPreviewUnit_OnLeave` | [L1018](../../RaidFrame/FluxRaidPreview.lua#L1018) |

### RaidFrame/FluxRaidSecure.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `Secure.GetGroupConditionPolicy` | [L35](../../RaidFrame/FluxRaidSecure.lua#L35) |
| `Secure.GetCompanionVisibilityCondition` | [L39](../../RaidFrame/FluxRaidSecure.lua#L39) |
| `Secure.SuspendTargetWatches` | [L164](../../RaidFrame/FluxRaidSecure.lua#L164) |
| `Secure.AttachTarget` | [L187](../../RaidFrame/FluxRaidSecure.lua#L187) |
| `Secure.ConfigureHeader` | [L267](../../RaidFrame/FluxRaidSecure.lua#L267) |
| `Secure.DisableHeader` | [L321](../../RaidFrame/FluxRaidSecure.lua#L321) |
| `Secure.ConfigurePartyFrames` | [L423](../../RaidFrame/FluxRaidSecure.lua#L423) |
| `Secure.DisablePartyFrames` | [L469](../../RaidFrame/FluxRaidSecure.lua#L469) |
| `Secure.GetPartyStates` | [L489](../../RaidFrame/FluxRaidSecure.lua#L489) |
| `Secure.AttachHeaderChild` | [L500](../../RaidFrame/FluxRaidSecure.lua#L500) |
| `Secure.RefreshRosterLayout` | [L529](../../RaidFrame/FluxRaidSecure.lua#L529) |

### RaidFrame/FluxRaidUnit.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `FluxRaid_RefreshJoinedBorders` | [L195](../../RaidFrame/FluxRaidUnit.lua#L195) |
| `FluxRaid_RequestJoinedBorderRefresh` | [L258](../../RaidFrame/FluxRaidUnit.lua#L258) |
| `FluxRaid_ShouldShowPowerBar` | [L272](../../RaidFrame/FluxRaidUnit.lua#L272) |
| `FluxRaid_UpdateHealth` | [L342](../../RaidFrame/FluxRaidUnit.lua#L342) |
| `FluxRaid_UpdatePower` | [L364](../../RaidFrame/FluxRaidUnit.lua#L364) |
| `FluxRaid_UpdateHealPrediction` | [L409](../../RaidFrame/FluxRaidUnit.lua#L409) |
| `FluxRaid_UpdateName` | [L421](../../RaidFrame/FluxRaidUnit.lua#L421) |
| `FluxRaid_UpdateStatusText` | [L459](../../RaidFrame/FluxRaidUnit.lua#L459) |
| `FluxRaid_UpdateSelectionHighlight` | [L516](../../RaidFrame/FluxRaidUnit.lua#L516) |
| `FluxRaid_UpdateAggroHighlight` | [L533](../../RaidFrame/FluxRaidUnit.lua#L533) |
| `FluxRaid_UpdateRoleIcon` | [L577](../../RaidFrame/FluxRaidUnit.lua#L577) |
| `FluxRaid_UpdateCenterStatus` | [L629](../../RaidFrame/FluxRaidUnit.lua#L629) |
| `FluxRaid_UpdateReadyCheck` | [L683](../../RaidFrame/FluxRaidUnit.lua#L683) |
| `FluxRaid_UpdateRange` | [L709](../../RaidFrame/FluxRaidUnit.lua#L709) |
| `FluxRaid_UpdateAuras` | [L716](../../RaidFrame/FluxRaidUnit.lua#L716) |
| `FluxRaid_UpdateDispelHighlight` | [L723](../../RaidFrame/FluxRaidUnit.lua#L723) |
| `FluxRaid_PaintUnit` | [L727](../../RaidFrame/FluxRaidUnit.lua#L727) |
| `ns.FluxRaidQueueMissingBuffRefresh` | [L903](../../RaidFrame/FluxRaidUnit.lua#L903) |
| `ns.FluxRaidQueueRosterPaint` | [L909](../../RaidFrame/FluxRaidUnit.lua#L909) |
| `FluxRaid_BindUnit` | [L958](../../RaidFrame/FluxRaidUnit.lua#L958) |
| `FluxRaid_OnUnitAttributeChanged` | [L997](../../RaidFrame/FluxRaidUnit.lua#L997) |
| `FluxRaidUnit_OnLoad` | [L1008](../../RaidFrame/FluxRaidUnit.lua#L1008) |
| `FluxRaidUnit_OnShow` | [L1054](../../RaidFrame/FluxRaidUnit.lua#L1054) |
| `FluxRaidUnit_OnHide` | [L1068](../../RaidFrame/FluxRaidUnit.lua#L1068) |
| `FluxRaidUnit_OnEnter` | [L1120](../../RaidFrame/FluxRaidUnit.lua#L1120) |
| `FluxRaidUnit_OnLeave` | [L1128](../../RaidFrame/FluxRaidUnit.lua#L1128) |
| `ns.FluxRaidRegisterAllMouseoverKeybindFrames` | [L1135](../../RaidFrame/FluxRaidUnit.lua#L1135) |
| `FluxRaid_ForEachHeaderChild` | [L1154](../../RaidFrame/FluxRaidUnit.lua#L1154) |
| `FluxRaid_SyncHeaderChildUnits` | [L1185](../../RaidFrame/FluxRaidUnit.lua#L1185) |
| `FluxRaid_ApplyChromeToChildren` | [L1198](../../RaidFrame/FluxRaidUnit.lua#L1198) |
| `FluxRaid_SyncAllFluxUnitAuraSettings` | [L1222](../../RaidFrame/FluxRaidUnit.lua#L1222) |
| `FluxRaid_RefreshVisibleUnits` | [L1230](../../RaidFrame/FluxRaidUnit.lua#L1230) |
| `FluxRaid_RefreshSelfDisplayNames` | [L1253](../../RaidFrame/FluxRaidUnit.lua#L1253) |
| `FluxRaid_EnsureRangePoll` | [L1311](../../RaidFrame/FluxRaidUnit.lua#L1311) |
| `FluxRaid_IsMTMAChild` | [L1320](../../RaidFrame/FluxRaidUnit.lua#L1320) |
| `FluxCompactMiniFrameSetup` | [L1357](../../RaidFrame/FluxRaidUnit.lua#L1357) |
| `FluxRaid_AttachOrUpdateMTMATarget` | [L1425](../../RaidFrame/FluxRaidUnit.lua#L1425) |
| `FluxRaid_RefreshMTMATargetAttachments` | [L1467](../../RaidFrame/FluxRaidUnit.lua#L1467) |
| `FluxCompactMiniFrameSetup_G.FluxCompactUnitFrameSetup` | [L1483](../../RaidFrame/FluxRaidUnit.lua#L1483) |

### RaidFrame/FluxRaidVisuals.lua

Owner: [15-raid-frames.md](../15-raid-frames.md).

| Declaration | Source |
|---|---|
| `FluxRaidVisuals.GetBlizzardDefaultSizing` | [L43](../../RaidFrame/FluxRaidVisuals.lua#L43) |
| `FluxRaidVisuals.GetAuraLayout` | [L111](../../RaidFrame/FluxRaidVisuals.lua#L111) |
| `FluxRaidVisuals.GetAuraDurationFontScale` | [L160](../../RaidFrame/FluxRaidVisuals.lua#L160) |
| `FluxRaidVisuals.GetAuraScaleLimit` | [L164](../../RaidFrame/FluxRaidVisuals.lua#L164) |
| `FluxRaidVisuals.GetFrameAuraLayout` | [L169](../../RaidFrame/FluxRaidVisuals.lua#L169) |
| `FluxRaidVisuals.GetFrameAuraAnchor` | [L196](../../RaidFrame/FluxRaidVisuals.lua#L196) |
| `FluxRaidVisuals.EnsurePartyDebuffBorder` | [L205](../../RaidFrame/FluxRaidVisuals.lua#L205) |
| `FluxRaidVisuals.EnsureAuraDebuffBorder` | [L236](../../RaidFrame/FluxRaidVisuals.lua#L236) |
| `FluxRaidVisuals.SetPartyDebuffBorderType` | [L266](../../RaidFrame/FluxRaidVisuals.lua#L266) |
| `FluxRaidVisuals.SetAuraDebuffBorderType` | [L276](../../RaidFrame/FluxRaidVisuals.lua#L276) |
| `FluxRaidVisuals.CreatePartyDispelGlow` | [L292](../../RaidFrame/FluxRaidVisuals.lua#L292) |
| `FluxRaidVisuals.GetAuraDurationFont` | [L336](../../RaidFrame/FluxRaidVisuals.lua#L336) |
| `FluxRaidVisuals.GetAuraDurationFontSize` | [L347](../../RaidFrame/FluxRaidVisuals.lua#L347) |
| `FluxRaidVisuals.GetAuraDurationTextScale` | [L352](../../RaidFrame/FluxRaidVisuals.lua#L352) |
| `FluxRaidVisuals.GetAuraDurationFormatter` | [L409](../../RaidFrame/FluxRaidVisuals.lua#L409) |
| `FluxRaidVisuals.GetAuraDurationFontObject` | [L429](../../RaidFrame/FluxRaidVisuals.lua#L429) |
| `FluxRaidVisuals.StyleAuraDuration` | [L447](../../RaidFrame/FluxRaidVisuals.lua#L447) |
| `FluxRaidVisuals.ApplyRaidFrameTunables` | [L468](../../RaidFrame/FluxRaidVisuals.lua#L468) |
| `FluxRaidVisuals.ApplyRaidHighlightVertexColors` | [L537](../../RaidFrame/FluxRaidVisuals.lua#L537) |
| `FluxRaidVisuals.SafeSetUnitFrameSize` | [L553](../../RaidFrame/FluxRaidVisuals.lua#L553) |
| `FluxRaidVisuals.EnsureFluxOverlays` | [L578](../../RaidFrame/FluxRaidVisuals.lua#L578) |
| `FluxRaidVisuals.GetAuraFocusMode` | [L663](../../RaidFrame/FluxRaidVisuals.lua#L663) |
| `FluxRaidVisuals.GetAuraOrganizationType` | [L675](../../RaidFrame/FluxRaidVisuals.lua#L675) |
| `FluxRaidVisuals.UsesPrivateAuras` | [L706](../../RaidFrame/FluxRaidVisuals.lua#L706) |
| `FluxRaidVisuals.GetFluxRaidOptionTable` | [L715](../../RaidFrame/FluxRaidVisuals.lua#L715) |
| `FluxRaidVisuals.ShouldDisplayOnlyDispellableDebuffs` | [L730](../../RaidFrame/FluxRaidVisuals.lua#L730) |
| `FluxRaidVisuals.UseOwnRaidSettings` | [L743](../../RaidFrame/FluxRaidVisuals.lua#L743) |
| `FluxRaidVisuals.SyncAuraDisplayOptions` | [L748](../../RaidFrame/FluxRaidVisuals.lua#L748) |
| `FluxRaidVisuals.EnsureAuraMaxSlots` | [L788](../../RaidFrame/FluxRaidVisuals.lua#L788) |
| `FluxRaidVisuals.ConfigurePrivateAuras` | [L821](../../RaidFrame/FluxRaidVisuals.lua#L821) |
| `FluxRaidVisuals.UpdatePrivateAuraUnit` | [L877](../../RaidFrame/FluxRaidVisuals.lua#L877) |
| `FluxRaidVisuals.SyncPrivateAuraSettings` | [L903](../../RaidFrame/FluxRaidVisuals.lua#L903) |
| `FluxRaidVisuals.PushAuraDisplayToFrame` | [L931](../../RaidFrame/FluxRaidVisuals.lua#L931) |
| `FluxRaidVisuals.NeutralizeBlizzardSharedUpdateAllSetup` | [L941](../../RaidFrame/FluxRaidVisuals.lua#L941) |
| `FluxRaidVisuals.ResealCompactUnitFrameOnUpdate` | [L944](../../RaidFrame/FluxRaidVisuals.lua#L944) |
| `FluxRaidVisuals.SetUnitName` | [L1195](../../RaidFrame/FluxRaidVisuals.lua#L1195) |
| `FluxRaidVisuals.SetHealthStatus` | [L1207](../../RaidFrame/FluxRaidVisuals.lua#L1207) |
| `FluxRaidVisuals.SetUnitStatus` | [L1238](../../RaidFrame/FluxRaidVisuals.lua#L1238) |
| `FluxRaidVisuals.SetJoinedEdges` | [L1252](../../RaidFrame/FluxRaidVisuals.lua#L1252) |
| `FluxRaidVisuals.ApplyCellChrome` | [L1315](../../RaidFrame/FluxRaidVisuals.lua#L1315) |
| `FluxRaidVisuals.ApplyVisuals` | [L1498](../../RaidFrame/FluxRaidVisuals.lua#L1498) |
| `FluxRaidVisuals.SetupHealAbsorbLayers` | [L1503](../../RaidFrame/FluxRaidVisuals.lua#L1503) |
| `FluxRaidVisuals.SetupReadyCheckIcon` | [L1506](../../RaidFrame/FluxRaidVisuals.lua#L1506) |
| `FluxRaidVisuals.RefreshNeutralBarTracks` | [L1509](../../RaidFrame/FluxRaidVisuals.lua#L1509) |

### Respec/FluxRespec_ActionBars.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `ActionBars.CollectSlots` | [L52](../../Respec/FluxRespec_ActionBars.lua#L52) |
| `ActionBars.RewriteStanceSpellId` | [L279](../../Respec/FluxRespec_ActionBars.lua#L279) |
| `ActionBars.RewriteSavedStanceSpellId` | [L351](../../Respec/FluxRespec_ActionBars.lua#L351) |
| `ActionBars.CaptureStanceLayout` | [L381](../../Respec/FluxRespec_ActionBars.lua#L381) |
| `ActionBars.ApplyStanceLayout` | [L403](../../Respec/FluxRespec_ActionBars.lua#L403) |
| `ActionBars.Capture` | [L448](../../Respec/FluxRespec_ActionBars.lua#L448) |
| `ActionBars.CancelPendingApply` | [L754](../../Respec/FluxRespec_ActionBars.lua#L754) |
| `ActionBars.Apply` | [L801](../../Respec/FluxRespec_ActionBars.lua#L801) |
| `ActionBars.MatchesSnapshot` | [L841](../../Respec/FluxRespec_ActionBars.lua#L841) |
| `ActionBars.FilledCount` | [L870](../../Respec/FluxRespec_ActionBars.lua#L870) |

### Respec/FluxRespec_Apply.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Apply.IsRunning` | [L153](../../Respec/FluxRespec_Apply.lua#L153) |
| `Apply.IsWaitingForRuneEngrave` | [L157](../../Respec/FluxRespec_Apply.lua#L157) |
| `Apply.IsEngraveButtonMode` | [L163](../../Respec/FluxRespec_Apply.lua#L163) |
| `Apply.WillSwitchSpec` | [L173](../../Respec/FluxRespec_Apply.lua#L173) |
| `Apply.Cancel` | [L178](../../Respec/FluxRespec_Apply.lua#L178) |
| `Apply.IsProfileFullyApplied` | [L318](../../Respec/FluxRespec_Apply.lua#L318) |
| `Apply.NextStepLabel` | [L390](../../Respec/FluxRespec_Apply.lua#L390) |
| `Apply.Run` | [L941](../../Respec/FluxRespec_Apply.lua#L941) |

### Respec/FluxRespec_AtieshDualSpecFix.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Fix.OnDualSpecSwitchStart` | [L299](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L299) |
| `origFix._wrappedSetActiveTalentGroup` | [L344](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L344) |
| `CSI.SetActiveSpecGroupFix._wrappedSetActiveSpecGroup` | [L360](../../Respec/FluxRespec_AtieshDualSpecFix.lua#L360) |

### Respec/FluxRespec_Compat.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Compat.IsSoD` | [L20](../../Respec/FluxRespec_Compat.lua#L20) |
| `Compat.HasDualSpec` | [L35](../../Respec/FluxRespec_Compat.lua#L35) |
| `Compat.NeedsTrainerReset` | [L53](../../Respec/FluxRespec_Compat.lua#L53) |
| `Compat.HasTalentLoadouts` | [L65](../../Respec/FluxRespec_Compat.lua#L65) |
| `Compat.CanUseEquipmentSets` | [L71](../../Respec/FluxRespec_Compat.lua#L71) |
| `Compat.EquipmentSlotMax` | [L83](../../Respec/FluxRespec_Compat.lua#L83) |
| `Compat.ClientTag` | [L96](../../Respec/FluxRespec_Compat.lua#L96) |
| `Compat.GetActiveGroup` | [L110](../../Respec/FluxRespec_Compat.lua#L110) |
| `Compat.GetNumGroups` | [L122](../../Respec/FluxRespec_Compat.lua#L122) |
| `Compat.SetActiveGroup` | [L134](../../Respec/FluxRespec_Compat.lua#L134) |
| `Compat.GetContainerNumSlots` | [L148](../../Respec/FluxRespec_Compat.lua#L148) |
| `Compat.GetContainerItemID` | [L160](../../Respec/FluxRespec_Compat.lua#L160) |
| `Compat.GetContainerItemLink` | [L172](../../Respec/FluxRespec_Compat.lua#L172) |
| `Compat.PickupContainerItem` | [L184](../../Respec/FluxRespec_Compat.lua#L184) |
| `Compat.ParseItemID` | [L204](../../Respec/FluxRespec_Compat.lua#L204) |
| `Compat.ShallowCopy` | [L216](../../Respec/FluxRespec_Compat.lua#L216) |
| `Compat.DeepCopy` | [L224](../../Respec/FluxRespec_Compat.lua#L224) |
| `Compat.SecureUIPanelsBlockRespecWork` | [L240](../../Respec/FluxRespec_Compat.lua#L240) |

### Respec/FluxRespec_Consumables.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Consumables.Capture` | [L16](../../Respec/FluxRespec_Consumables.lua#L16) |
| `Consumables.Apply` | [L29](../../Respec/FluxRespec_Consumables.lua#L29) |
| `Consumables.IsDifferent` | [L75](../../Respec/FluxRespec_Consumables.lua#L75) |

### Respec/FluxRespec_Core.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `R.Print` | [L12](../../Respec/FluxRespec_Core.lua#L12) |
| `R.Warn` | [L18](../../Respec/FluxRespec_Core.lua#L18) |
| `R.GetStore` | [L50](../../Respec/FluxRespec_Core.lua#L50) |
| `R.GetPersistedTrainerUnlearnCostCopper` | [L55](../../Respec/FluxRespec_Core.lua#L55) |
| `R.RememberTrainerUnlearnCostCopper` | [L63](../../Respec/FluxRespec_Core.lua#L63) |
| `R.On` | [L77](../../Respec/FluxRespec_Core.lua#L77) |
| `R.Fire` | [L83](../../Respec/FluxRespec_Core.lua#L83) |
| `R.GetProfileNames` | [L99](../../Respec/FluxRespec_Core.lua#L99) |
| `R.GetActiveName` | [L112](../../Respec/FluxRespec_Core.lua#L112) |
| `R.LinkProfilePresets` | [L117](../../Respec/FluxRespec_Core.lua#L117) |
| `R.SetActiveName` | [L137](../../Respec/FluxRespec_Core.lua#L137) |
| `R.HasActiveProfile` | [L158](../../Respec/FluxRespec_Core.lua#L158) |
| `R.GetProfile` | [L163](../../Respec/FluxRespec_Core.lua#L163) |
| `R.CreateProfile` | [L170](../../Respec/FluxRespec_Core.lua#L170) |
| `R.DefaultIcon` | [L222](../../Respec/FluxRespec_Core.lua#L222) |
| `R.GetIcon` | [L231](../../Respec/FluxRespec_Core.lua#L231) |
| `R.SetIcon` | [L244](../../Respec/FluxRespec_Core.lua#L244) |
| `R.DeleteProfile` | [L257](../../Respec/FluxRespec_Core.lua#L257) |
| `R.RenameProfile` | [L278](../../Respec/FluxRespec_Core.lua#L278) |
| `R.DuplicateProfile` | [L308](../../Respec/FluxRespec_Core.lua#L308) |
| `R.SetSection` | [L334](../../Respec/FluxRespec_Core.lua#L334) |
| `R.CaptureInto` | [L346](../../Respec/FluxRespec_Core.lua#L346) |
| `R.LoadProfile` | [L466](../../Respec/FluxRespec_Core.lua#L466) |
| `R.ApplyInfoFrameForProfile` | [L475](../../Respec/FluxRespec_Core.lua#L475) |
| `R.ClearUnitFrameRespecArmed` | [L492](../../Respec/FluxRespec_Core.lua#L492) |
| `R.SetUnitFrameRespecArmed` | [L496](../../Respec/FluxRespec_Core.lua#L496) |
| `R.IsUnitFrameRespecArmedForActiveProfile` | [L506](../../Respec/FluxRespec_Core.lua#L506) |
| `R.SelectActiveProfileOnly` | [L514](../../Respec/FluxRespec_Core.lua#L514) |
| `R.RunLoadProfileButtonAction` | [L540](../../Respec/FluxRespec_Core.lua#L540) |
| `R.ActiveProfileGearMatches` | [L566](../../Respec/FluxRespec_Core.lua#L566) |
| `R.ActiveProfileBuildMatches` | [L618](../../Respec/FluxRespec_Core.lua#L618) |
| `R.GetActiveProfileBuildIcon` | [L633](../../Respec/FluxRespec_Core.lua#L633) |
| `R.SetLoadCheckpoint` | [L652](../../Respec/FluxRespec_Core.lua#L652) |
| `R.ClearLoadCheckpoint` | [L658](../../Respec/FluxRespec_Core.lua#L658) |
| `R.GetLoadCheckpoint` | [L664](../../Respec/FluxRespec_Core.lua#L664) |
| `R.RefreshPlayerSpecIconDecor` | [L674](../../Respec/FluxRespec_Core.lua#L674) |
| `endend_G.FluxRespec_GetPlayerSpecIconOverride` | [L794](../../Respec/FluxRespec_Core.lua#L794) |

### Respec/FluxRespec_Equipment.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Equipment.GetSlotMax` | [L35](../../Respec/FluxRespec_Equipment.lua#L35) |
| `Equipment.IsMainHandTwoHanded` | [L73](../../Respec/FluxRespec_Equipment.lua#L73) |
| `Equipment.ShouldIgnoreOffHandSlot` | [L92](../../Respec/FluxRespec_Equipment.lua#L92) |
| `Equipment.InvalidateItemKeyCache` | [L402](../../Respec/FluxRespec_Equipment.lua#L402) |
| `Equipment.GetItemKeyForInventorySlot` | [L419](../../Respec/FluxRespec_Equipment.lua#L419) |
| `Equipment.GetItemKeyForBagSlot` | [L483](../../Respec/FluxRespec_Equipment.lua#L483) |
| `Equipment.Capture` | [L509](../../Respec/FluxRespec_Equipment.lua#L509) |
| `Equipment.CaptureSlot` | [L537](../../Respec/FluxRespec_Equipment.lua#L537) |
| `Equipment.CaptureSlots` | [L556](../../Respec/FluxRespec_Equipment.lua#L556) |
| `Equipment.IsWantEmpty` | [L571](../../Respec/FluxRespec_Equipment.lua#L571) |
| `Equipment.IsInventorySlotEmpty` | [L576](../../Respec/FluxRespec_Equipment.lua#L576) |
| `Equipment.WantHasSpecificLink` | [L691](../../Respec/FluxRespec_Equipment.lua#L691) |
| `Equipment.WantHasItemKey` | [L695](../../Respec/FluxRespec_Equipment.lua#L695) |
| `Equipment.WantsSameIdentity` | [L700](../../Respec/FluxRespec_Equipment.lua#L700) |
| `Equipment.WantsMatchSavedWant` | [L725](../../Respec/FluxRespec_Equipment.lua#L725) |
| `Equipment.PaperdollSlotMatchesWant` | [L835](../../Respec/FluxRespec_Equipment.lua#L835) |
| `Equipment.StartParallelBankWithdrawForLoad` | [L1350](../../Respec/FluxRespec_Equipment.lua#L1350) |
| `Equipment.BagSlotMatchesSavedWant` | [L1392](../../Respec/FluxRespec_Equipment.lua#L1392) |
| `Equipment.IsBagSlotInSavedGearSet` | [L1397](../../Respec/FluxRespec_Equipment.lua#L1397) |
| `Equipment.CancelPendingApply` | [L1644](../../Respec/FluxRespec_Equipment.lua#L1644) |
| `Equipment.ApplyWithCallback` | [L1833](../../Respec/FluxRespec_Equipment.lua#L1833) |
| `Equipment.Apply` | [L1838](../../Respec/FluxRespec_Equipment.lua#L1838) |
| `Equipment.SlotRelevantToProfileEquipment` | [L1843](../../Respec/FluxRespec_Equipment.lua#L1843) |
| `Equipment.DiffCount` | [L1864](../../Respec/FluxRespec_Equipment.lua#L1864) |
| `Equipment.AnyGearChangeNeeded` | [L1887](../../Respec/FluxRespec_Equipment.lua#L1887) |
| `Equipment.SlotMatchesEntry` | [L1913](../../Respec/FluxRespec_Equipment.lua#L1913) |
| `Equipment.FindBagSlotByItemLink` | [L1926](../../Respec/FluxRespec_Equipment.lua#L1926) |
| `Equipment.GetProfileGearAvailability` | [L1969](../../Respec/FluxRespec_Equipment.lua#L1969) |
| `Equipment.GetSlotGearStatus` | [L2068](../../Respec/FluxRespec_Equipment.lua#L2068) |
| `Equipment.ProfileHasMissingGear` | [L2082](../../Respec/FluxRespec_Equipment.lua#L2082) |
| `Equipment.ProfileHasGearIssue` | [L2092](../../Respec/FluxRespec_Equipment.lua#L2092) |
| `Equipment.GetProfileGearIssueKind` | [L2102](../../Respec/FluxRespec_Equipment.lua#L2102) |
| `Equipment.CanItemGoInInventorySlot` | [L2168](../../Respec/FluxRespec_Equipment.lua#L2168) |
| `Equipment.GetBagCandidatesForInventorySlot` | [L2187](../../Respec/FluxRespec_Equipment.lua#L2187) |
| `Equipment.EquipBagSlotToInventorySlot` | [L2228](../../Respec/FluxRespec_Equipment.lua#L2228) |
| `Equipment.NotifyActiveProfileMayNeedBankWithdraw` | [L2254](../../Respec/FluxRespec_Equipment.lua#L2254) |

### Respec/FluxRespec_EquipmentPresets.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Presets.EnsureStore` | [L36](../../Respec/FluxRespec_EquipmentPresets.lua#L36) |
| `Presets.GetActivePreset` | [L44](../../Respec/FluxRespec_EquipmentPresets.lua#L44) |
| `Presets.SetActivePreset` | [L48](../../Respec/FluxRespec_EquipmentPresets.lua#L48) |
| `Presets.GetPresetNames` | [L61](../../Respec/FluxRespec_EquipmentPresets.lua#L61) |
| `Presets.GetPreset` | [L75](../../Respec/FluxRespec_EquipmentPresets.lua#L75) |
| `Presets.CreatePreset` | [L86](../../Respec/FluxRespec_EquipmentPresets.lua#L86) |
| `Presets.RenamePreset` | [L113](../../Respec/FluxRespec_EquipmentPresets.lua#L113) |
| `Presets.DeletePreset` | [L155](../../Respec/FluxRespec_EquipmentPresets.lua#L155) |
| `Presets.SaveActivePresetFromLive` | [L179](../../Respec/FluxRespec_EquipmentPresets.lua#L179) |
| `Presets.Apply` | [L219](../../Respec/FluxRespec_EquipmentPresets.lua#L219) |
| `Presets.LinkProfileEquipmentPreset` | [L266](../../Respec/FluxRespec_EquipmentPresets.lua#L266) |
| `Presets.MatchesProfileLink` | [L283](../../Respec/FluxRespec_EquipmentPresets.lua#L283) |
| `Presets.IsDefault` | [L294](../../Respec/FluxRespec_EquipmentPresets.lua#L294) |
| `Presets.GetActivePresetEquipment` | [L299](../../Respec/FluxRespec_EquipmentPresets.lua#L299) |
| `Presets.GetTargetEquipmentSnapshot` | [L314](../../Respec/FluxRespec_EquipmentPresets.lua#L314) |
| `Presets.GetTargetEquipmentDiffCount` | [L325](../../Respec/FluxRespec_EquipmentPresets.lua#L325) |
| `Presets.PresetEquipmentMatchLive` | [L342](../../Respec/FluxRespec_EquipmentPresets.lua#L342) |

### Respec/FluxRespec_EquipmentSets.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `EquipmentSets.CanUse` | [L23](../../Respec/FluxRespec_EquipmentSets.lua#L23) |
| `EquipmentSets.NameMaxLetters` | [L47](../../Respec/FluxRespec_EquipmentSets.lua#L47) |
| `EquipmentSets.TruncName` | [L54](../../Respec/FluxRespec_EquipmentSets.lua#L54) |
| `EquipmentSets.GetNum` | [L131](../../Respec/FluxRespec_EquipmentSets.lua#L131) |
| `EquipmentSets.HasQuotaForNew` | [L145](../../Respec/FluxRespec_EquipmentSets.lua#L145) |
| `GetInfo` | [L149](../../Respec/FluxRespec_EquipmentSets.lua#L149) |
| `EquipmentSets.GetInfo` | [L172](../../Respec/FluxRespec_EquipmentSets.lua#L172) |
| `EquipmentSets.GetLink` | [L192](../../Respec/FluxRespec_EquipmentSets.lua#L192) |
| `EquipmentSets.GetIgnoredSlotSet` | [L211](../../Respec/FluxRespec_EquipmentSets.lua#L211) |
| `EquipmentSets.WouldViolateWanted` | [L231](../../Respec/FluxRespec_EquipmentSets.lua#L231) |
| `EquipmentSets.IsMuted` | [L287](../../Respec/FluxRespec_EquipmentSets.lua#L287) |
| `EquipmentSets.PickIcon` | [L315](../../Respec/FluxRespec_EquipmentSets.lua#L315) |
| `EquipmentSets.DisplayIcon` | [L339](../../Respec/FluxRespec_EquipmentSets.lua#L339) |
| `EquipmentSets.DisplayName` | [L359](../../Respec/FluxRespec_EquipmentSets.lua#L359) |
| `EquipmentSets.ResolveId` | [L373](../../Respec/FluxRespec_EquipmentSets.lua#L373) |
| `EquipmentSets.SyncManaged` | [L414](../../Respec/FluxRespec_EquipmentSets.lua#L414) |
| `EquipmentSets.PushIcon` | [L481](../../Respec/FluxRespec_EquipmentSets.lua#L481) |
| `EquipmentSets.PushName` | [L506](../../Respec/FluxRespec_EquipmentSets.lua#L506) |
| `EquipmentSets.DeleteIfManaged` | [L531](../../Respec/FluxRespec_EquipmentSets.lua#L531) |
| `EquipmentSets.QuotaTooltip` | [L557](../../Respec/FluxRespec_EquipmentSets.lua#L557) |
| `EquipmentSets.TryApply` | [L600](../../Respec/FluxRespec_EquipmentSets.lua#L600) |
| `EquipmentSets.SnapshotFromSet` | [L741](../../Respec/FluxRespec_EquipmentSets.lua#L741) |
| `EquipmentSets.ImportBlizzardAsPresets` | [L856](../../Respec/FluxRespec_EquipmentSets.lua#L856) |
| `EquipmentSets.ReconcileAll` | [L922](../../Respec/FluxRespec_EquipmentSets.lua#L922) |

### Respec/FluxRespec_GearPicker.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `P.GetExtraScrollBottom` | [L16](../../Respec/FluxRespec_GearPicker.lua#L16) |
| `P.CancelHideTimer` | [L73](../../Respec/FluxRespec_GearPicker.lua#L73) |
| `P.CancelShowTimer` | [L77](../../Respec/FluxRespec_GearPicker.lua#L77) |
| `P.IsOpenFor` | [L81](../../Respec/FluxRespec_GearPicker.lua#L81) |
| `P.HasAlternatives` | [L94](../../Respec/FluxRespec_GearPicker.lua#L94) |
| `P.Hide` | [L103](../../Respec/FluxRespec_GearPicker.lua#L103) |
| `P.NotifyStripEnter` | [L136](../../Respec/FluxRespec_GearPicker.lua#L136) |
| `P.NotifyStripLeave` | [L154](../../Respec/FluxRespec_GearPicker.lua#L154) |
| `P.ScheduleHideSoon` | [L159](../../Respec/FluxRespec_GearPicker.lua#L159) |
| `P.Show` | [L175](../../Respec/FluxRespec_GearPicker.lua#L175) |

### Respec/FluxRespec_GearSetEquipGuard.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `thenreturnfalseendifguard.ShouldButtonPassThroughthenguard.ShouldButtonPassThrough` | [L132](../../Respec/FluxRespec_GearSetEquipGuard.lua#L132) |
| `EquipGuard.RefreshAll` | [L202](../../Respec/FluxRespec_GearSetEquipGuard.lua#L202) |

### Respec/FluxRespec_GearSetIndex.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `GearSetIndex.Rebuild` | [L75](../../Respec/FluxRespec_GearSetIndex.lua#L75) |
| `GearSetIndex.GetEntries` | [L108](../../Respec/FluxRespec_GearSetIndex.lua#L108) |
| `GearSetIndex.GetEntriesForItemID` | [L112](../../Respec/FluxRespec_GearSetIndex.lua#L112) |
| `GearSetIndex.WantIdentityKey` | [L139](../../Respec/FluxRespec_GearSetIndex.lua#L139) |
| `GearSetIndex.RequiredCopiesForWant` | [L143](../../Respec/FluxRespec_GearSetIndex.lua#L143) |
| `GearSetIndex.AreAllocationsFresh` | [L381](../../Respec/FluxRespec_GearSetIndex.lua#L381) |
| `GearSetIndex.RefreshAllocations` | [L395](../../Respec/FluxRespec_GearSetIndex.lua#L395) |
| `GearSetIndex.IsBagSlotAllocatedForEntry` | [L481](../../Respec/FluxRespec_GearSetIndex.lua#L481) |
| `GearSetIndex.IsInventorySlotAllocatedForEntry` | [L490](../../Respec/FluxRespec_GearSetIndex.lua#L490) |
| `GearSetIndex.IsBagSlotAllocatedForGearSet` | [L500](../../Respec/FluxRespec_GearSetIndex.lua#L500) |
| `GearSetIndex.IsInventorySlotAllocatedForGearSet` | [L507](../../Respec/FluxRespec_GearSetIndex.lua#L507) |
| `GearSetIndex.ForEachAllocatedBagSlot` | [L523](../../Respec/FluxRespec_GearSetIndex.lua#L523) |
| `GearSetIndex.GetMatchingIdentityKeyForBagSlot` | [L553](../../Respec/FluxRespec_GearSetIndex.lua#L553) |
| `GearSetIndex.GetMatchingIdentityKeyForInventorySlot` | [L573](../../Respec/FluxRespec_GearSetIndex.lua#L573) |
| `GearSetIndex.IsBagSlotInSavedGearSet` | [L598](../../Respec/FluxRespec_GearSetIndex.lua#L598) |
| `GearSetIndex.IsInventorySlotInSavedGearSet` | [L608](../../Respec/FluxRespec_GearSetIndex.lua#L608) |
| `GearSetIndex.GetMatchingSetNames` | [L633](../../Respec/FluxRespec_GearSetIndex.lua#L633) |

### Respec/FluxRespec_GearSetLock.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `GearSetLock.IsEnabled` | [L51](../../Respec/FluxRespec_GearSetLock.lua#L51) |
| `GearSetLock.SetEnabled` | [L62](../../Respec/FluxRespec_GearSetLock.lua#L62) |
| `GearSetLock.GetProtectedSlotCount` | [L74](../../Respec/FluxRespec_GearSetLock.lua#L74) |
| `GearSetLock.IsInventorySlotProtected` | [L78](../../Respec/FluxRespec_GearSetLock.lua#L78) |
| `GearSetLock.IsSlotProtected` | [L89](../../Respec/FluxRespec_GearSetLock.lua#L89) |
| `GearSetLock.NotifyBlocked` | [L102](../../Respec/FluxRespec_GearSetLock.lua#L102) |
| `GearSetLock.IsMerchantSellContext` | [L108](../../Respec/FluxRespec_GearSetLock.lua#L108) |
| `GearSetLock.IsSalvageDisenchantHoverContext` | [L189](../../Respec/FluxRespec_GearSetLock.lua#L189) |
| `GearSetLock.IsManualDisenchantTargeting` | [L205](../../Respec/FluxRespec_GearSetLock.lua#L205) |
| `GearSetLock.IsDisenchantContext` | [L224](../../Respec/FluxRespec_GearSetLock.lua#L224) |
| `GearSetLock.ShouldBlockContainerUse` | [L231](../../Respec/FluxRespec_GearSetLock.lua#L231) |
| `GearSetLock.ShouldBlockContainerPickup` | [L238](../../Respec/FluxRespec_GearSetLock.lua#L238) |
| `thenifguard.ShouldButtonPassThroughthenguard.ShouldButtonPassThrough` | [L324](../../Respec/FluxRespec_GearSetLock.lua#L324) |
| `GearSetLock.HideItemButtonClickGuard` | [L342](../../Respec/FluxRespec_GearSetLock.lua#L342) |
| `GearSetLock.UpdateItemButtonClickGuard` | [L349](../../Respec/FluxRespec_GearSetLock.lua#L349) |
| `GearSetLock.ResolveBagSlotFromOwner` | [L404](../../Respec/FluxRespec_GearSetLock.lua#L404) |
| `GearSetLock.ResolveBagSlotFromTooltip` | [L427](../../Respec/FluxRespec_GearSetLock.lua#L427) |
| `GearSetLock.Rebuild` | [L525](../../Respec/FluxRespec_GearSetLock.lua#L525) |
| `GearSetLock.WithContextSnapshot` | [L597](../../Respec/FluxRespec_GearSetLock.lua#L597) |
| `GearSetLock.ShouldShowManualInventoryClickGuard` | [L653](../../Respec/FluxRespec_GearSetLock.lua#L653) |
| `GearSetLock.GetManualInventoryClickGuardMode` | [L663](../../Respec/FluxRespec_GearSetLock.lua#L663) |
| `GearSetLock.ShouldShowManualClickGuard` | [L667](../../Respec/FluxRespec_GearSetLock.lua#L667) |
| `GearSetLock.IsShieldContextActive` | [L690](../../Respec/FluxRespec_GearSetLock.lua#L690) |
| `GearSetLock.ShouldShowShieldVisual` | [L697](../../Respec/FluxRespec_GearSetLock.lua#L697) |
| `GearSetLock.GetManualClickGuardModeForSlot` | [L701](../../Respec/FluxRespec_GearSetLock.lua#L701) |
| `GearSetLock.GetManualClickGuardMode` | [L725](../../Respec/FluxRespec_GearSetLock.lua#L725) |

### Respec/FluxRespec_GearSetOverlay.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `GearOverlay.SetEnabled` | [L198](../../Respec/FluxRespec_GearSetOverlay.lua#L198) |
| `GearOverlay.IsEnabled` | [L203](../../Respec/FluxRespec_GearSetOverlay.lua#L203) |
| `GearOverlay.ApplyDispatchContext` | [L208](../../Respec/FluxRespec_GearSetOverlay.lua#L208) |
| `GearOverlay.ApplyBankInternalContext` | [L211](../../Respec/FluxRespec_GearSetOverlay.lua#L211) |

### Respec/FluxRespec_GearSetTooltip.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `GearSetLock.DecorateProtectedInventoryTooltip` | [L118](../../Respec/FluxRespec_GearSetTooltip.lua#L118) |
| `GearSetLock.DecorateProtectedTooltip` | [L148](../../Respec/FluxRespec_GearSetTooltip.lua#L148) |
| `GearSetLock.InstallTooltipHooks` | [L279](../../Respec/FluxRespec_GearSetTooltip.lua#L279) |

### Respec/FluxRespec_IconPicker.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Picker.RefreshIconsOnly` | [L164](../../Respec/FluxRespec_IconPicker.lua#L164) |
| `Picker.Refresh` | [L377](../../Respec/FluxRespec_IconPicker.lua#L377) |
| `Picker.Open` | [L450](../../Respec/FluxRespec_IconPicker.lua#L450) |
| `Picker.Close` | [L468](../../Respec/FluxRespec_IconPicker.lua#L468) |

### Respec/FluxRespec_Includes.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Includes.Ensure` | [L112](../../Respec/FluxRespec_Includes.lua#L112) |
| `Includes.EnsureEquipmentPreset` | [L141](../../Respec/FluxRespec_Includes.lua#L141) |
| `Includes.EnsureRunePreset` | [L155](../../Respec/FluxRespec_Includes.lua#L155) |
| `Includes.MigrateAll` | [L166](../../Respec/FluxRespec_Includes.lua#L166) |
| `Includes.GetDraft` | [L195](../../Respec/FluxRespec_Includes.lua#L195) |
| `Includes.SectionOwner` | [L210](../../Respec/FluxRespec_Includes.lua#L210) |
| `Includes.ApplyDraftToProfile` | [L220](../../Respec/FluxRespec_Includes.lua#L220) |
| `Includes.SectionEnabled` | [L239](../../Respec/FluxRespec_Includes.lua#L239) |
| `Includes.SetSection` | [L251](../../Respec/FluxRespec_Includes.lua#L251) |
| `Includes.EquipSlotEnabled` | [L273](../../Respec/FluxRespec_Includes.lua#L273) |
| `Includes.SetEquipSlot` | [L285](../../Respec/FluxRespec_Includes.lua#L285) |
| `Includes.RuneSlotEnabled` | [L297](../../Respec/FluxRespec_Includes.lua#L297) |
| `Includes.SetRuneSlot` | [L309](../../Respec/FluxRespec_Includes.lua#L309) |
| `Includes.PresetEquipSlotEnabled` | [L321](../../Respec/FluxRespec_Includes.lua#L321) |
| `Includes.SetPresetEquipSlot` | [L329](../../Respec/FluxRespec_Includes.lua#L329) |
| `Includes.PresetRuneSlotEnabled` | [L342](../../Respec/FluxRespec_Includes.lua#L342) |
| `Includes.SetPresetRuneSlot` | [L350](../../Respec/FluxRespec_Includes.lua#L350) |
| `Includes.ActiveEquipmentPreset` | [L364](../../Respec/FluxRespec_Includes.lua#L364) |
| `Includes.ActiveRunePreset` | [L381](../../Respec/FluxRespec_Includes.lua#L381) |
| `Includes.GearStripOwner` | [L399](../../Respec/FluxRespec_Includes.lua#L399) |
| `Includes.RuneStripOwner` | [L412](../../Respec/FluxRespec_Includes.lua#L412) |
| `Includes.GearStripSlotEnabled` | [L425](../../Respec/FluxRespec_Includes.lua#L425) |
| `Includes.SetGearStripSlot` | [L436](../../Respec/FluxRespec_Includes.lua#L436) |
| `Includes.RuneStripSlotEnabled` | [L447](../../Respec/FluxRespec_Includes.lua#L447) |
| `Includes.SetRuneStripSlot` | [L458](../../Respec/FluxRespec_Includes.lua#L458) |
| `Includes.CopyEnabledEquipment` | [L484](../../Respec/FluxRespec_Includes.lua#L484) |
| `Includes.CopyEnabledPresetEquipment` | [L499](../../Respec/FluxRespec_Includes.lua#L499) |
| `Includes.CopyEnabledRunes` | [L512](../../Respec/FluxRespec_Includes.lua#L512) |
| `Includes.CopyEnabledPresetRunes` | [L527](../../Respec/FluxRespec_Includes.lua#L527) |
| `Includes.MergeEnabledEquipment` | [L541](../../Respec/FluxRespec_Includes.lua#L541) |
| `Includes.MergeEnabledPresetEquipment` | [L556](../../Respec/FluxRespec_Includes.lua#L556) |
| `Includes.MergeEnabledRunes` | [L575](../../Respec/FluxRespec_Includes.lua#L575) |
| `Includes.MergeEnabledPresetRunes` | [L589](../../Respec/FluxRespec_Includes.lua#L589) |
| `Includes.WantedEquipmentSlotSet` | [L607](../../Respec/FluxRespec_Includes.lua#L607) |
| `Includes.WantedPresetEquipmentSlotSet` | [L622](../../Respec/FluxRespec_Includes.lua#L622) |
| `Includes.GetBlizzardSet` | [L637](../../Respec/FluxRespec_Includes.lua#L637) |
| `Includes.InfoFrameMatches` | [L665](../../Respec/FluxRespec_Includes.lua#L665) |
| `Includes.InfoFrameSummary` | [L704](../../Respec/FluxRespec_Includes.lua#L704) |

### Respec/FluxRespec_Inv.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `RI.API` | [L29](../../Respec/FluxRespec_Inv.lua#L29) |
| `RI.IsReady` | [L33](../../Respec/FluxRespec_Inv.lua#L33) |
| `RI.IsBankOpen` | [L38](../../Respec/FluxRespec_Inv.lua#L38) |
| `RI.IsBankLive` | [L43](../../Respec/FluxRespec_Inv.lua#L43) |
| `RI.CanTakeFromBank` | [L52](../../Respec/FluxRespec_Inv.lua#L52) |
| `RI.HasCachedBank` | [L61](../../Respec/FluxRespec_Inv.lua#L61) |
| `RI.GetCachedBankCount` | [L82](../../Respec/FluxRespec_Inv.lua#L82) |
| `RI.HasWarband` | [L99](../../Respec/FluxRespec_Inv.lua#L99) |
| `RI.GetBagIDs` | [L104](../../Respec/FluxRespec_Inv.lua#L104) |
| `RI.GetBankIDs` | [L112](../../Respec/FluxRespec_Inv.lua#L112) |
| `RI.GetGeneration` | [L142](../../Respec/FluxRespec_Inv.lua#L142) |
| `RI.GetBagGeneration` | [L151](../../Respec/FluxRespec_Inv.lua#L151) |
| `RI.Find` | [L207](../../Respec/FluxRespec_Inv.lua#L207) |
| `RI.ForEachLocation` | [L225](../../Respec/FluxRespec_Inv.lua#L225) |
| `RI.GetFirstFreeBagSlot` | [L240](../../Respec/FluxRespec_Inv.lua#L240) |
| `RI.GetItemID` | [L262](../../Respec/FluxRespec_Inv.lua#L262) |
| `RI.GetItemLink` | [L276](../../Respec/FluxRespec_Inv.lua#L276) |
| `RI.IsMerchantOpen` | [L290](../../Respec/FluxRespec_Inv.lua#L290) |
| `RI.Register` | [L348](../../Respec/FluxRespec_Inv.lua#L348) |
| `RI.Unregister` | [L360](../../Respec/FluxRespec_Inv.lua#L360) |

### Respec/FluxRespec_PresetBundle.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Bundle.GetActiveGroup` | [L14](../../Respec/FluxRespec_PresetBundle.lua#L14) |
| `Bundle.GroupLabel` | [L24](../../Respec/FluxRespec_PresetBundle.lua#L24) |
| `Bundle.SkipBarsOnClient` | [L33](../../Respec/FluxRespec_PresetBundle.lua#L33) |
| `Bundle.MigrateLegacyBars` | [L37](../../Respec/FluxRespec_PresetBundle.lua#L37) |
| `Bundle.MigrateLegacyBarsTalent` | [L48](../../Respec/FluxRespec_PresetBundle.lua#L48) |
| `Bundle.MigrateLegacySpellBook` | [L55](../../Respec/FluxRespec_PresetBundle.lua#L55) |
| `Bundle.MigratePreset` | [L84](../../Respec/FluxRespec_PresetBundle.lua#L84) |
| `Bundle.CaptureTalentSnapshot` | [L116](../../Respec/FluxRespec_PresetBundle.lua#L116) |
| `Bundle.TalentTreeLabel` | [L123](../../Respec/FluxRespec_PresetBundle.lua#L123) |
| `Bundle.PresetHasAnyBars` | [L148](../../Respec/FluxRespec_PresetBundle.lua#L148) |
| `Bundle.PresetBarsTalentMatchesAnySpec` | [L160](../../Respec/FluxRespec_PresetBundle.lua#L160) |
| `Bundle.ResolveBarsBundleForPreset` | [L182](../../Respec/FluxRespec_PresetBundle.lua#L182) |
| `Bundle.GetPrimaryTalentSnapshotForPreset` | [L229](../../Respec/FluxRespec_PresetBundle.lua#L229) |
| `Bundle.ApplyBarsSnapshot` | [L248](../../Respec/FluxRespec_PresetBundle.lua#L248) |
| `Bundle.SaveBarsForActiveGroup` | [L258](../../Respec/FluxRespec_PresetBundle.lua#L258) |
| `Bundle.ApplyBarsForActiveGroup` | [L271](../../Respec/FluxRespec_PresetBundle.lua#L271) |
| `Bundle.HasBarsForActiveGroup` | [L279](../../Respec/FluxRespec_PresetBundle.lua#L279) |
| `Bundle.SaveSpellBookForActiveGroup` | [L286](../../Respec/FluxRespec_PresetBundle.lua#L286) |
| `Bundle.ApplySpellBookForActiveGroup` | [L298](../../Respec/FluxRespec_PresetBundle.lua#L298) |
| `Bundle.HasSpellBookForActiveGroup` | [L307](../../Respec/FluxRespec_PresetBundle.lua#L307) |
| `Bundle.SaveSuffixForActiveGroup` | [L315](../../Respec/FluxRespec_PresetBundle.lua#L315) |

### Respec/FluxRespec_Register.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Register.AddTab` | [L11](../../Respec/FluxRespec_Register.lua#L11) |

### Respec/FluxRespec_RunePicker.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `P.GetExtraScrollBottom` | [L26](../../Respec/FluxRespec_RunePicker.lua#L26) |
| `P.CancelHideTimer` | [L82](../../Respec/FluxRespec_RunePicker.lua#L82) |
| `P.CancelShowTimer` | [L86](../../Respec/FluxRespec_RunePicker.lua#L86) |
| `P.IsOpenFor` | [L90](../../Respec/FluxRespec_RunePicker.lua#L90) |
| `P.HasAlternatives` | [L137](../../Respec/FluxRespec_RunePicker.lua#L137) |
| `P.Hide` | [L141](../../Respec/FluxRespec_RunePicker.lua#L141) |
| `P.NotifyStripEnter` | [L162](../../Respec/FluxRespec_RunePicker.lua#L162) |
| `P.NotifyStripLeave` | [L180](../../Respec/FluxRespec_RunePicker.lua#L180) |
| `P.ScheduleHideSoon` | [L185](../../Respec/FluxRespec_RunePicker.lua#L185) |
| `P.Show` | [L201](../../Respec/FluxRespec_RunePicker.lua#L201) |

### Respec/FluxRespec_RunePresets.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Presets.GetBarsApplyChoice` | [L21](../../Respec/FluxRespec_RunePresets.lua#L21) |
| `Presets.SetBarsApplyChoice` | [L25](../../Respec/FluxRespec_RunePresets.lua#L25) |
| `Presets.ShouldSkipBarsOnClient` | [L33](../../Respec/FluxRespec_RunePresets.lua#L33) |
| `Presets.NeedsBarsConfirm` | [L46](../../Respec/FluxRespec_RunePresets.lua#L46) |
| `Presets.ShouldSaveBarsForActivePreset` | [L70](../../Respec/FluxRespec_RunePresets.lua#L70) |
| `Presets.ShouldApplyBarsForPreset` | [L80](../../Respec/FluxRespec_RunePresets.lua#L80) |
| `Presets.ApplyBarsForPreset` | [L97](../../Respec/FluxRespec_RunePresets.lua#L97) |
| `Presets.EnsureStore` | [L134](../../Respec/FluxRespec_RunePresets.lua#L134) |
| `Presets.GetActivePreset` | [L142](../../Respec/FluxRespec_RunePresets.lua#L142) |
| `Presets.SetActivePreset` | [L146](../../Respec/FluxRespec_RunePresets.lua#L146) |
| `Presets.GetPresetNames` | [L159](../../Respec/FluxRespec_RunePresets.lua#L159) |
| `Presets.GetPreset` | [L173](../../Respec/FluxRespec_RunePresets.lua#L173) |
| `Presets.CreatePreset` | [L184](../../Respec/FluxRespec_RunePresets.lua#L184) |
| `Presets.DeletePreset` | [L203](../../Respec/FluxRespec_RunePresets.lua#L203) |
| `Presets.SaveActivePresetFromLive` | [L223](../../Respec/FluxRespec_RunePresets.lua#L223) |
| `Presets.Apply` | [L313](../../Respec/FluxRespec_RunePresets.lua#L313) |
| `Presets.ApplyAndStartEngrave` | [L392](../../Respec/FluxRespec_RunePresets.lua#L392) |
| `Presets.LinkProfilePreset` | [L414](../../Respec/FluxRespec_RunePresets.lua#L414) |
| `Presets.OnApplyQueueStarted` | [L433](../../Respec/FluxRespec_RunePresets.lua#L433) |
| `Presets.GetActivePresetRunes` | [L472](../../Respec/FluxRespec_RunePresets.lua#L472) |
| `Presets.PresetRunesMatchLive` | [L487](../../Respec/FluxRespec_RunePresets.lua#L487) |
| `Presets.GetActivePresetRuneDiffCount` | [L506](../../Respec/FluxRespec_RunePresets.lua#L506) |
| `Presets.GetTargetRunesSnapshotForStrip` | [L520](../../Respec/FluxRespec_RunePresets.lua#L520) |
| `Presets.GetTargetRunesSnapshot` | [L546](../../Respec/FluxRespec_RunePresets.lua#L546) |
| `Presets.GetTargetRunesSnapshotForProfile` | [L555](../../Respec/FluxRespec_RunePresets.lua#L555) |
| `Presets.MatchesProfileLink` | [L564](../../Respec/FluxRespec_RunePresets.lua#L564) |
| `Presets.IsDefault` | [L576](../../Respec/FluxRespec_RunePresets.lua#L576) |
| `Presets.GetTargetRuneDiffCount` | [L581](../../Respec/FluxRespec_RunePresets.lua#L581) |
| `Presets.HandleFlyoutPick` | [L596](../../Respec/FluxRespec_RunePresets.lua#L596) |
| `Presets.ShouldPreserveProfileRunesOnSave` | [L610](../../Respec/FluxRespec_RunePresets.lua#L610) |
| `Presets.AdvanceEngrave` | [L635](../../Respec/FluxRespec_RunePresets.lua#L635) |
| `Presets.ShouldShowUnitFrameRuneGlow` | [L662](../../Respec/FluxRespec_RunePresets.lua#L662) |

### Respec/FluxRespec_Runes.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Runes.Capture` | [L87](../../Respec/FluxRespec_Runes.lua#L87) |
| `Runes.BuildQueue` | [L116](../../Respec/FluxRespec_Runes.lua#L116) |
| `Runes.DiffCount` | [L144](../../Respec/FluxRespec_Runes.lua#L144) |
| `Runes.SlotMatchesSnapshot` | [L150](../../Respec/FluxRespec_Runes.lua#L150) |
| `Runes.EngraveFromProfileSlot` | [L161](../../Respec/FluxRespec_Runes.lua#L161) |
| `Runes.HasActiveQueue` | [L213](../../Respec/FluxRespec_Runes.lua#L213) |
| `Runes.HeadBlockedByProfileGear` | [L219](../../Respec/FluxRespec_Runes.lua#L219) |
| `Runes.GetActiveQueue` | [L241](../../Respec/FluxRespec_Runes.lua#L241) |
| `Runes.ClearQueue` | [L245](../../Respec/FluxRespec_Runes.lua#L245) |
| `Runes.StartQueue` | [L252](../../Respec/FluxRespec_Runes.lua#L252) |
| `Runes.CastNext` | [L299](../../Respec/FluxRespec_Runes.lua#L299) |
| `Runes.CastSkillLineOnSlot` | [L350](../../Respec/FluxRespec_Runes.lua#L350) |
| `Runes.Apply` | [L382](../../Respec/FluxRespec_Runes.lua#L382) |

### Respec/FluxRespec_Talents.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Talents.ReadGroup` | [L56](../../Respec/FluxRespec_Talents.lua#L56) |
| `Talents.SpecIconFromSnapshot` | [L78](../../Respec/FluxRespec_Talents.lua#L78) |
| `Talents.LiveSummaryForUI` | [L207](../../Respec/FluxRespec_Talents.lua#L207) |
| `Talents.ToggleDualSpecGroup` | [L231](../../Respec/FluxRespec_Talents.lua#L231) |
| `Talents.Capture` | [L242](../../Respec/FluxRespec_Talents.lua#L242) |
| `Talents.Matches` | [L285](../../Respec/FluxRespec_Talents.lua#L285) |
| `Talents.WouldSwitchSpec` | [L302](../../Respec/FluxRespec_Talents.lua#L302) |
| `Talents.FindMatchingGroupIndex` | [L319](../../Respec/FluxRespec_Talents.lua#L319) |
| `Talents.ComputeDelta` | [L365](../../Respec/FluxRespec_Talents.lua#L365) |
| `Talents.ComputeDeltaForGroup` | [L374](../../Respec/FluxRespec_Talents.lua#L374) |
| `Talents.CanApplyWithoutTrainerReset` | [L384](../../Respec/FluxRespec_Talents.lua#L384) |
| `Talents.AbortApply` | [L471](../../Respec/FluxRespec_Talents.lua#L471) |
| `Talents.SwitchToMatchingGroup` | [L804](../../Respec/FluxRespec_Talents.lua#L804) |
| `Talents.Apply` | [L865](../../Respec/FluxRespec_Talents.lua#L865) |
| `Talents.RememberUnlearnCost` | [L977](../../Respec/FluxRespec_Talents.lua#L977) |
| `Talents.SetTrainerPayPreauthorized` | [L988](../../Respec/FluxRespec_Talents.lua#L988) |
| `Talents.IsTrainerPayPreauthorized` | [L992](../../Respec/FluxRespec_Talents.lua#L992) |
| `Talents.ClearTrainerPayPreauth` | [L996](../../Respec/FluxRespec_Talents.lua#L996) |
| `Talents.GetTrainerUnlearnCostCopper` | [L1001](../../Respec/FluxRespec_Talents.lua#L1001) |
| `Talents.BuildNeedTrainerPopupText` | [L1028](../../Respec/FluxRespec_Talents.lua#L1028) |
| `Talents.SyncTrainerUnlearnQueueForActiveProfile` | [L1053](../../Respec/FluxRespec_Talents.lua#L1053) |

### Respec/FluxRespec_TalentsRetail.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `TR.Capture` | [L252](../../Respec/FluxRespec_TalentsRetail.lua#L252) |
| `TR.Matches` | [L334](../../Respec/FluxRespec_TalentsRetail.lua#L334) |
| `TR.WouldSwitchSpec` | [L423](../../Respec/FluxRespec_TalentsRetail.lua#L423) |
| `TR.AbortApply` | [L464](../../Respec/FluxRespec_TalentsRetail.lua#L464) |
| `TR.Apply` | [L837](../../Respec/FluxRespec_TalentsRetail.lua#L837) |
| `TR.SpecIconFromSnapshot` | [L912](../../Respec/FluxRespec_TalentsRetail.lua#L912) |
| `TR.LiveSummaryForUI` | [L924](../../Respec/FluxRespec_TalentsRetail.lua#L924) |
| `TR.CanApplyWithoutTrainerReset` | [L950](../../Respec/FluxRespec_TalentsRetail.lua#L950) |
| `TR.FindMatchingGroupIndex` | [L955](../../Respec/FluxRespec_TalentsRetail.lua#L955) |
| `TR.ToggleDualSpecGroup` | [L961](../../Respec/FluxRespec_TalentsRetail.lua#L961) |
| `TR.Summary` | [L966](../../Respec/FluxRespec_TalentsRetail.lua#L966) |

### Respec/FluxRespec_UI.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `UI.RefreshOnEquipChange` | [L1869](../../Respec/FluxRespec_UI.lua#L1869) |
| `dd.Refresh` | [L2009](../../Respec/FluxRespec_UI.lua#L2009) |
| `UI.SyncRespecScrollForFlyout` | [L2273](../../Respec/FluxRespec_UI.lua#L2273) |
| `UI.Refresh` | [L2668](../../Respec/FluxRespec_UI.lua#L2668) |
| `UI.Show` | [L3013](../../Respec/FluxRespec_UI.lua#L3013) |
| `UI.Hide` | [L3044](../../Respec/FluxRespec_UI.lua#L3044) |

### Respec/FluxRespec_UI_Gear.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Gear.AttachSlotChecks` | [L15](../../Respec/FluxRespec_UI_Gear.lua#L15) |
| `Gear.RefreshSlotChecks` | [L59](../../Respec/FluxRespec_UI_Gear.lua#L59) |

### Respec/FluxRespec_UI_Rows.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `Rows.AttachAll` | [L13](../../Respec/FluxRespec_UI_Rows.lua#L13) |
| `Rows.RefreshAll` | [L43](../../Respec/FluxRespec_UI_Rows.lua#L43) |
| `Rows.MakeInfoFrameRow` | [L57](../../Respec/FluxRespec_UI_Rows.lua#L57) |
| `Rows.RefreshInfoFrame` | [L74](../../Respec/FluxRespec_UI_Rows.lua#L74) |

### Respec/FluxRespec_UI_Runes.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `RunesUI.AttachSlotChecks` | [L15](../../Respec/FluxRespec_UI_Runes.lua#L15) |
| `RunesUI.RefreshSlotChecks` | [L59](../../Respec/FluxRespec_UI_Runes.lua#L59) |

### Respec/FluxRespec_UI_Shared.lua

Owner: [23-respec.md](../23-respec.md).

| Declaration | Source |
|---|---|
| `UI.MakeIncludeCheck` | [L14](../../Respec/FluxRespec_UI_Shared.lua#L14) |
| `UI.WireIncludeTooltip` | [L29](../../Respec/FluxRespec_UI_Shared.lua#L29) |
| `UI.AttachSectionCheck` | [L43](../../Respec/FluxRespec_UI_Shared.lua#L43) |
| `UI.RefreshSectionCheck` | [L81](../../Respec/FluxRespec_UI_Shared.lua#L81) |
| `UI.AttachSlotIncludeCheck` | [L98](../../Respec/FluxRespec_UI_Shared.lua#L98) |
| `UI.SetSlotIncludeVisual` | [L110](../../Respec/FluxRespec_UI_Shared.lua#L110) |

### Salvage/FluxSalvage_Classify.lua

Owner: [22-salvage.md](../22-salvage.md).

| Declaration | Source |
|---|---|
| `S.IsCarriedBag` | [L55](../../Salvage/FluxSalvage_Classify.lua#L55) |
| `S.GetContainerItemID` | [L94](../../Salvage/FluxSalvage_Classify.lua#L94) |
| `S.GetContainerItemStackCount` | [L137](../../Salvage/FluxSalvage_Classify.lua#L137) |
| `S.KnowsSpell` | [L195](../../Salvage/FluxSalvage_Classify.lua#L195) |
| `S.InvalidateSpellCache` | [L199](../../Salvage/FluxSalvage_Classify.lua#L199) |
| `S.InvalidateClassifyCache` | [L206](../../Salvage/FluxSalvage_Classify.lua#L206) |
| `S.HintFromTooltipText` | [L312](../../Salvage/FluxSalvage_Classify.lua#L312) |
| `S.GetComprehendSpell` | [L442](../../Salvage/FluxSalvage_Classify.lua#L442) |
| `S.GetComprehendSpellID` | [L484](../../Salvage/FluxSalvage_Classify.lua#L484) |
| `S.IsComprehendSpell` | [L489](../../Salvage/FluxSalvage_Classify.lua#L489) |
| `S.IsComprehensible` | [L549](../../Salvage/FluxSalvage_Classify.lua#L549) |
| `S.IsProspectable` | [L578](../../Salvage/FluxSalvage_Classify.lua#L578) |
| `S.IsMillable` | [L598](../../Salvage/FluxSalvage_Classify.lua#L598) |
| `S.IsCrushable` | [L618](../../Salvage/FluxSalvage_Classify.lua#L618) |
| `S.IsScrappable` | [L626](../../Salvage/FluxSalvage_Classify.lua#L626) |
| `S.IsShatterable` | [L634](../../Salvage/FluxSalvage_Classify.lua#L634) |
| `S.IsTransmutable` | [L642](../../Salvage/FluxSalvage_Classify.lua#L642) |
| `S.NonDisenchantable` | [L650](../../Salvage/FluxSalvage_Classify.lua#L650) |
| `S.IsDisenchantable` | [L654](../../Salvage/FluxSalvage_Classify.lua#L654) |
| `S.IsOpenable` | [L701](../../Salvage/FluxSalvage_Classify.lua#L701) |
| `S.IsSalvageable` | [L735](../../Salvage/FluxSalvage_Classify.lua#L735) |
| `S.IsOpenableProfession` | [L794](../../Salvage/FluxSalvage_Classify.lua#L794) |
| `S.IsBagSlotProtected` | [L818](../../Salvage/FluxSalvage_Classify.lua#L818) |

### Salvage/FluxSalvage_Overlay.lua

Owner: [22-salvage.md](../22-salvage.md).

| Declaration | Source |
|---|---|
| `S.Defer` | [L95](../../Salvage/FluxSalvage_Overlay.lua#L95) |
| `S.DeferMethod` | [L103](../../Salvage/FluxSalvage_Overlay.lua#L103) |
| `S.AnchorOverlayToOwner` | [L151](../../Salvage/FluxSalvage_Overlay.lua#L151) |
| `S.ApplySpellToBagSlot` | [L327](../../Salvage/FluxSalvage_Overlay.lua#L327) |
| `S.ApplySpell` | [L344](../../Salvage/FluxSalvage_Overlay.lua#L344) |
| `S.ApplyItem` | [L378](../../Salvage/FluxSalvage_Overlay.lua#L378) |
| `S.UpdateAttributeDriver` | [L402](../../Salvage/FluxSalvage_Overlay.lua#L402) |
| `S.SetOverlayColor` | [L630](../../Salvage/FluxSalvage_Overlay.lua#L630) |
| `S.HideOverlay` | [L652](../../Salvage/FluxSalvage_Overlay.lua#L652) |
| `S.HandleTooltip` | [L723](../../Salvage/FluxSalvage_Overlay.lua#L723) |
| `S.OnModifierChanged` | [L819](../../Salvage/FluxSalvage_Overlay.lua#L819) |

### Salvage/FluxSalvage_Settings.lua

Owner: [22-salvage.md](../22-salvage.md).

| Declaration | Source |
|---|---|
| `S.IsEnabled` | [L20](../../Salvage/FluxSalvage_Settings.lua#L20) |
| `S.SetEnabled` | [L25](../../Salvage/FluxSalvage_Settings.lua#L25) |
| `S.GetModifier` | [L30](../../Salvage/FluxSalvage_Settings.lua#L30) |
| `S.SetModifier` | [L35](../../Salvage/FluxSalvage_Settings.lua#L35) |
| `S.RegisterModifierCallback` | [L43](../../Salvage/FluxSalvage_Settings.lua#L43) |
| `S.ModifierActive` | [L49](../../Salvage/FluxSalvage_Settings.lua#L49) |
| `S.ModifierReleased` | [L63](../../Salvage/FluxSalvage_Settings.lua#L63) |

### Salvage/FluxSalvage_Tooltip.lua

Owner: [22-salvage.md](../22-salvage.md).

| Declaration | Source |
|---|---|
| `S.ResolveBagSlotFromOwner` | [L17](../../Salvage/FluxSalvage_Tooltip.lua#L17) |
| `S.ResolveBagItem` | [L80](../../Salvage/FluxSalvage_Tooltip.lua#L80) |
| `S.ResolveItemID` | [L112](../../Salvage/FluxSalvage_Tooltip.lua#L112) |
| `S.HandleBagButton` | [L154](../../Salvage/FluxSalvage_Tooltip.lua#L154) |
| `S.HookBagButtons` | [L256](../../Salvage/FluxSalvage_Tooltip.lua#L256) |
| `S.HookTooltip` | [L282](../../Salvage/FluxSalvage_Tooltip.lua#L282) |

### StatusBars/FluxGoldLedger.lua

Owner: [16-status-bars.md](../16-status-bars.md).

| Declaration | Source |
|---|---|
| `G:LedgerKey` | [L124](../../StatusBars/FluxGoldLedger.lua#L124) |
| `G:CharKeyForPlayer` | [L128](../../StatusBars/FluxGoldLedger.lua#L128) |
| `G:FormatCopper` | [L416](../../StatusBars/FluxGoldLedger.lua#L416) |
| `G:SaveCurrentMoney` | [L900](../../StatusBars/FluxGoldLedger.lua#L900) |
| `G:InvalidateCache` | [L986](../../StatusBars/FluxGoldLedger.lua#L986) |
| `G:ShowAccountGoldTooltip` | [L991](../../StatusBars/FluxGoldLedger.lua#L991) |
| `G:GetSummedContext` | [L1053](../../StatusBars/FluxGoldLedger.lua#L1053) |
| `G:GetSortedRowsInScope` | [L1061](../../StatusBars/FluxGoldLedger.lua#L1061) |
| `G:OnAfterGoldBarUpdate` | [L1073](../../StatusBars/FluxGoldLedger.lua#L1073) |
| `G:AttachBagMoneyTooltip` | [L1084](../../StatusBars/FluxGoldLedger.lua#L1084) |
| `G:GetConfigLedgerIndex` | [L1196](../../StatusBars/FluxGoldLedger.lua#L1196) |
| `G:DeleteLedgerEntryByKey` | [L1264](../../StatusBars/FluxGoldLedger.lua#L1264) |
| `G:ConsolidateDuplicateGoldLedger` | [L1294](../../StatusBars/FluxGoldLedger.lua#L1294) |

### StatusBars/FluxInfoFrame.lua

Owner: [16-status-bars.md](../16-status-bars.md).

| Declaration | Source |
|---|---|
| `InfoFrame.GetCharDB` | [L142](../../StatusBars/FluxInfoFrame.lua#L142) |
| `InfoFrame.SerializeRespecProfileSnapshot` | [L147](../../StatusBars/FluxInfoFrame.lua#L147) |
| `InfoFrame._IsCamelotClient` | [L186](../../StatusBars/FluxInfoFrame.lua#L186) |
| `InfoFrame._CamelotCombatStatKey` | [L211](../../StatusBars/FluxInfoFrame.lua#L211) |
| `InfoFrame._FoldCamelotCombatPins` | [L218](../../StatusBars/FluxInfoFrame.lua#L218) |
| `InfoFrame._IsRetailStatClient` | [L251](../../StatusBars/FluxInfoFrame.lua#L251) |
| `InfoFrame._CamelotCombatStatValue` | [L262](../../StatusBars/FluxInfoFrame.lua#L262) |
| `InfoFrame._RetailCombatStatValue` | [L325](../../StatusBars/FluxInfoFrame.lua#L325) |
| `InfoFrame._CamelotLiveCombatText` | [L359](../../StatusBars/FluxInfoFrame.lua#L359) |
| `InfoFrame._RetailLiveCombatText` | [L437](../../StatusBars/FluxInfoFrame.lua#L437) |
| `InfoFrame._RenderCamelotLiveText` | [L453](../../StatusBars/FluxInfoFrame.lua#L453) |
| `InfoFrame._ClassicSpellPinKey` | [L663](../../StatusBars/FluxInfoFrame.lua#L663) |
| `InfoFrame._UseClassicSpellPowerLine` | [L686](../../StatusBars/FluxInfoFrame.lua#L686) |
| `InfoFrame._FoldClassicSpellPins` | [L693](../../StatusBars/FluxInfoFrame.lua#L693) |
| `InfoFrame._PlainStatNumber` | [L735](../../StatusBars/FluxInfoFrame.lua#L735) |
| `InfoFrame._EnsureCamelotSpellSnapshotHooks` | [L761](../../StatusBars/FluxInfoFrame.lua#L761) |
| `InfoFrame._CamelotSpellBonus` | [L768](../../StatusBars/FluxInfoFrame.lua#L768) |
| `InfoFrame._ClassicSpellDamageColorHex` | [L836](../../StatusBars/FluxInfoFrame.lua#L836) |
| `.get` | [L1300](../../StatusBars/FluxInfoFrame.lua#L1300) |
| `.get` | [L1309](../../StatusBars/FluxInfoFrame.lua#L1309) |
| `InfoFrame.GetStatRegistry` | [L1635](../../StatusBars/FluxInfoFrame.lua#L1635) |
| `InfoFrame._RefreshCamelotLiveText` | [L1646](../../StatusBars/FluxInfoFrame.lua#L1646) |
| `InfoFrame.RefreshIntegratedStripBackdrop` | [L1716](../../StatusBars/FluxInfoFrame.lua#L1716) |
| `InfoFrame.IsDockedToActionStrip` | [L1735](../../StatusBars/FluxInfoFrame.lua#L1735) |
| `InfoFrame.GetEffectivePlacement` | [L1739](../../StatusBars/FluxInfoFrame.lua#L1739) |
| `InfoFrame.SetAnchoredByStatusBarColumn` | [L1744](../../StatusBars/FluxInfoFrame.lua#L1744) |
| `_GetTooltipMeasureFS` | [L2993](../../StatusBars/FluxInfoFrame.lua#L2993) |
| `_MeasureTooltipTextWidth` | [L3005](../../StatusBars/FluxInfoFrame.lua#L3005) |
| `_SplitMergedSegments` | [L3016](../../StatusBars/FluxInfoFrame.lua#L3016) |
| `_BuildTooltipLabelKeyMap` | [L3036](../../StatusBars/FluxInfoFrame.lua#L3036) |
| `_StripTooltipCodes` | [L3064](../../StatusBars/FluxInfoFrame.lua#L3064) |
| `_InferKeyFromSegmentText` | [L3069](../../StatusBars/FluxInfoFrame.lua#L3069) |
| `_ResolveTooltipKeysForEntry` | [L3082](../../StatusBars/FluxInfoFrame.lua#L3082) |
| `_BuildSegmentSpansForEntry` | [L3111](../../StatusBars/FluxInfoFrame.lua#L3111) |
| `_GetHoveredKeyFromEntryFS` | [L3230](../../StatusBars/FluxInfoFrame.lua#L3230) |
| `_PositionFluxInfoTooltipAnchor` | [L3352](../../StatusBars/FluxInfoFrame.lua#L3352) |
| `gt.SetOwnergt.SetOwner` | [L3404](../../StatusBars/FluxInfoFrame.lua#L3404) |
| `_InvalidateTooltipStatFrameCache` | [L3448](../../StatusBars/FluxInfoFrame.lua#L3448) |
| `_G.FluxAutoRepairEnabled` | [L3452](../../StatusBars/FluxInfoFrame.lua#L3452) |
| `_G.FluxToggleAutoRepair` | [L3461](../../StatusBars/FluxInfoFrame.lua#L3461) |
| `_SetDurabilityRepairTooltip` | [L3477](../../StatusBars/FluxInfoFrame.lua#L3477) |
| `_SetCompactPairTooltip` | [L3545](../../StatusBars/FluxInfoFrame.lua#L3545) |
| `_SetEquipmentRatingTooltip` | [L3555](../../StatusBars/FluxInfoFrame.lua#L3555) |
| `_GetCompactInfoPairValues` | [L3573](../../StatusBars/FluxInfoFrame.lua#L3573) |
| `_GetTooltipSourceStatFrames` | [L3594](../../StatusBars/FluxInfoFrame.lua#L3594) |
| `_GetTooltipSourceStatFrame` | [L3622](../../StatusBars/FluxInfoFrame.lua#L3622) |
| `InfoFrame._CharacterPanelStatNumber` | [L3628](../../StatusBars/FluxInfoFrame.lua#L3628) |
| `InfoFrame._ShowCamelotSpellPinTooltip` | [L3649](../../StatusBars/FluxInfoFrame.lua#L3649) |
| `_ShowInfoTooltipForKey` | [L3739](../../StatusBars/FluxInfoFrame.lua#L3739) |
| `InfoFrame.StatLabel` | [L3972](../../StatusBars/FluxInfoFrame.lua#L3972) |
| `InfoFrame._CollectVisibleStatKeys` | [L4004](../../StatusBars/FluxInfoFrame.lua#L4004) |
| `InfoFrame._NormalizeStatOrder` | [L4059](../../StatusBars/FluxInfoFrame.lua#L4059) |
| `InfoFrame.HasVisibleLines` | [L4095](../../StatusBars/FluxInfoFrame.lua#L4095) |
| `InfoFrame.GetOrderedVisibleStats` | [L4111](../../StatusBars/FluxInfoFrame.lua#L4111) |
| `InfoFrame.SetStatOrder` | [L4136](../../StatusBars/FluxInfoFrame.lua#L4136) |
| `InfoFrame._FlushPlayerStatRefresh` | [L4379](../../StatusBars/FluxInfoFrame.lua#L4379) |
| `InfoFrame.RequestStatRefresh` | [L4386](../../StatusBars/FluxInfoFrame.lua#L4386) |
| `InfoFrame.PrepareIntegratedStripLayout` | [L4442](../../StatusBars/FluxInfoFrame.lua#L4442) |
| `InfoFrame._SetActionStripDimension` | [L4499](../../StatusBars/FluxInfoFrame.lua#L4499) |
| `InfoFrame._AnchorActionStripSlot` | [L4508](../../StatusBars/FluxInfoFrame.lua#L4508) |
| `InfoFrame.PositionActionStripSlotFrame` | [L4647](../../StatusBars/FluxInfoFrame.lua#L4647) |
| `InfoFrame._LayoutScreenTopLeft` | [L4716](../../StatusBars/FluxInfoFrame.lua#L4716) |
| `InfoFrame.GetFrame` | [L5305](../../StatusBars/FluxInfoFrame.lua#L5305) |
| `InfoFrame.GetStableIntegratedColumnWidth` | [L5310](../../StatusBars/FluxInfoFrame.lua#L5310) |
| `InfoFrame.UpdateAfterStripLayout` | [L5321](../../StatusBars/FluxInfoFrame.lua#L5321) |
| `InfoFrame.ForceUpdatePosition` | [L5335](../../StatusBars/FluxInfoFrame.lua#L5335) |
| `InfoFrame.ForceRebuild` | [L5356](../../StatusBars/FluxInfoFrame.lua#L5356) |
| `InfoFrame.TogglePinnedStat` | [L5379](../../StatusBars/FluxInfoFrame.lua#L5379) |
| `InfoFrame.IsStatPinned` | [L5455](../../StatusBars/FluxInfoFrame.lua#L5455) |
| `_RebuildTooltipStatFrameCache` | [L6134](../../StatusBars/FluxInfoFrame.lua#L6134) |
| `InfoFrame.ResolveStatFramesForTooltip` | [L6202](../../StatusBars/FluxInfoFrame.lua#L6202) |
| `InfoFrame.RefreshAllPinIndicators` | [L6248](../../StatusBars/FluxInfoFrame.lua#L6248) |
| `InfoFrame.ApplyRespecProfileSnapshot` | [L6253](../../StatusBars/FluxInfoFrame.lua#L6253) |
| `InfoFrame.HookClassicCSCStatFrame` | [L6297](../../StatusBars/FluxInfoFrame.lua#L6297) |
| `InfoFrame.HookRetailPaperDollStatFrame` | [L6306](../../StatusBars/FluxInfoFrame.lua#L6306) |
| `InfoFrame.HookRetailPaperDollPoolStatFrame` | [L6317](../../StatusBars/FluxInfoFrame.lua#L6317) |
| `InfoFrame.ReadForeverDisplayText` | [L6330](../../StatusBars/FluxInfoFrame.lua#L6330) |
| `InfoFrame.RememberPinnedStatValue` | [L6381](../../StatusBars/FluxInfoFrame.lua#L6381) |
| `InfoFrame.HookForeverScrollBoxStatFrame` | [L6425](../../StatusBars/FluxInfoFrame.lua#L6425) |
| `InfoFrame.InstallRetailPaperDollHooks` | [L6453](../../StatusBars/FluxInfoFrame.lua#L6453) |
| `InfoFrame.AfterCharacterShown` | [L6459](../../StatusBars/FluxInfoFrame.lua#L6459) |
| `InfoFrame._StartCamelotCharacterWatch` | [L6467](../../StatusBars/FluxInfoFrame.lua#L6467) |
| `InfoFrame.InstallCharacterInfoPinHooks` | [L6544](../../StatusBars/FluxInfoFrame.lua#L6544) |

### StatusBars/FluxInfoFrameStats.lua

Owner: [16-status-bars.md](../16-status-bars.md).

| Declaration | Source |
|---|---|
| `providers.spellPower` | [L156](../../StatusBars/FluxInfoFrameStats.lua#L156) |
| `endproviders.spellPowerOnly` | [L157](../../StatusBars/FluxInfoFrameStats.lua#L157) |
| `endproviders.healPower` | [L158](../../StatusBars/FluxInfoFrameStats.lua#L158) |
| `endendproviders.versatility` | [L166](../../StatusBars/FluxInfoFrameStats.lua#L166) |
| `endproviders.attackPower` | [L197](../../StatusBars/FluxInfoFrameStats.lua#L197) |
| `endproviders.rangedAttackPower` | [L198](../../StatusBars/FluxInfoFrameStats.lua#L198) |
| `endproviders.armor` | [L199](../../StatusBars/FluxInfoFrameStats.lua#L199) |
| `endproviders.health` | [L203](../../StatusBars/FluxInfoFrameStats.lua#L203) |
| `endproviders.power` | [L204](../../StatusBars/FluxInfoFrameStats.lua#L204) |
| `endendproviders.weaponDamage` | [L211](../../StatusBars/FluxInfoFrameStats.lua#L211) |
| `endproviders.rangedWeaponDamage` | [L223](../../StatusBars/FluxInfoFrameStats.lua#L223) |
| `endproviders.weaponSpeed` | [L230](../../StatusBars/FluxInfoFrameStats.lua#L230) |
| `endproviders.rangedWeaponSpeed` | [L235](../../StatusBars/FluxInfoFrameStats.lua#L235) |
| `endproviders.mp5` | [L236](../../StatusBars/FluxInfoFrameStats.lua#L236) |
| `endproviders.speed` | [L243](../../StatusBars/FluxInfoFrameStats.lua#L243) |
| `providers.speedproviders.defense` | [L253](../../StatusBars/FluxInfoFrameStats.lua#L253) |
| `endproviders.resilience` | [L260](../../StatusBars/FluxInfoFrameStats.lua#L260) |
| `Info.GetLiveStatText` | [L275](../../StatusBars/FluxInfoFrameStats.lua#L275) |

### StatusBars/FluxItemCurrencyTracking.lua

Owner: [16-status-bars.md](../16-status-bars.md).

| Declaration | Source |
|---|---|
| `FluxItemCurrencyTracking.MaintainItemCurrencySlotList` | [L15](../../StatusBars/FluxItemCurrencyTracking.lua#L15) |
| `FluxItemCurrencyTracking.EnsureItemCurrencyData` | [L61](../../StatusBars/FluxItemCurrencyTracking.lua#L61) |
| `FluxItemCurrencyTracking.NotifyItemCurrencyChanged` | [L95](../../StatusBars/FluxItemCurrencyTracking.lua#L95) |
| `FluxItemCurrencyTracking.GetItemIdFromCursor` | [L112](../../StatusBars/FluxItemCurrencyTracking.lua#L112) |
| `FluxItemCurrencyTracking.AcceptItemDropOnCurrencyBar` | [L153](../../StatusBars/FluxItemCurrencyTracking.lua#L153) |
| `FluxItemCurrencyTracking.ClearItemCurrencySlot` | [L184](../../StatusBars/FluxItemCurrencyTracking.lua#L184) |
| `FluxItemCurrencyTracking.GetItemIcon` | [L330](../../StatusBars/FluxItemCurrencyTracking.lua#L330) |
| `FluxItemCurrencyTracking.EnsureTrackedIconsLoaded` | [L390](../../StatusBars/FluxItemCurrencyTracking.lua#L390) |
| `FluxItemCurrencyTracking.GetText` | [L437](../../StatusBars/FluxItemCurrencyTracking.lua#L437) |
| `FluxItemCurrencyTracking.GetGoldTextBlockWidth` | [L442](../../StatusBars/FluxItemCurrencyTracking.lua#L442) |
| `FluxItemCurrencyTracking.AnchorGoldBarTextBlock` | [L494](../../StatusBars/FluxItemCurrencyTracking.lua#L494) |
| `FluxItemCurrencyTracking.LayoutGoldItemHovers` | [L625](../../StatusBars/FluxItemCurrencyTracking.lua#L625) |

### StatusBars/FluxPVPTracking.lua

Owner: [16-status-bars.md](../16-status-bars.md).

| Declaration | Source |
|---|---|
| `endendFluxPVPTracking.GetTrackedPVPText` | [L309](../../StatusBars/FluxPVPTracking.lua#L309) |
| `endFluxPVPTracking.ShouldEnable` | [L343](../../StatusBars/FluxPVPTracking.lua#L343) |
| `FluxPVPTracking.SyncHonorArenaCheckboxesFromSavedVars` | [L351](../../StatusBars/FluxPVPTracking.lua#L351) |

### StatusBars/FluxStatusBar.lua

Owner: [16-status-bars.md](../16-status-bars.md).

| Declaration | Source |
|---|---|
| `UpdateExpBar` | [L1760](../../StatusBars/FluxStatusBar.lua#L1760) |
| `UpdateFluxDurabilityFramePosition` | [L2304](../../StatusBars/FluxStatusBar.lua#L2304) |
| `_G.FluxStatusBar_GetLocation2MinBottomOffset` | [L2400](../../StatusBars/FluxStatusBar.lua#L2400) |
| `_G.FluxStatusBar_GetBottomOverlayHeight` | [L2421](../../StatusBars/FluxStatusBar.lua#L2421) |
| `_G.FluxStatusBar_GetBottomOverlayHeightForAlignedChrome` | [L2440](../../StatusBars/FluxStatusBar.lua#L2440) |
| `UpdateLayout` | [L2631](../../StatusBars/FluxStatusBar.lua#L2631) |
| `endend_G.FluxStatusBarUpdateLayout` | [L3089](../../StatusBars/FluxStatusBar.lua#L3089) |

### UnitFrames/FluxCastBar.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `CB.StopCustomTimer` | [L1865](../../UnitFrames/FluxCastBar.lua#L1865) |
| `CB.StartCustomTimer` | [L1885](../../UnitFrames/FluxCastBar.lua#L1885) |
| `CB.ResetCastForUnit` | [L2307](../../UnitFrames/FluxCastBar.lua#L2307) |
| `CB.RefreshCastForUnit` | [L2321](../../UnitFrames/FluxCastBar.lua#L2321) |
| `CB.CreateCastBar` | [L2823](../../UnitFrames/FluxCastBar.lua#L2823) |
| `castBar.SetValue` | [L2871](../../UnitFrames/FluxCastBar.lua#L2871) |
| `endcastBar.GetValue` | [L2872](../../UnitFrames/FluxCastBar.lua#L2872) |
| `castBar.SetMinMaxValues` | [L2874](../../UnitFrames/FluxCastBar.lua#L2874) |
| `endcastBar.GetMinMaxValues` | [L2878](../../UnitFrames/FluxCastBar.lua#L2878) |
| `endcastBar.SetStatusBarColor` | [L2879](../../UnitFrames/FluxCastBar.lua#L2879) |
| `endcastBar.SetStatusBarTexture` | [L2880](../../UnitFrames/FluxCastBar.lua#L2880) |
| `endcastBar.GetStatusBarTexture` | [L2881](../../UnitFrames/FluxCastBar.lua#L2881) |
| `endiftimerBar.SetTimerDurationthencastBar.SetTimerDuration` | [L2907](../../UnitFrames/FluxCastBar.lua#L2907) |
| `endendiftimerBar.GetTimerDurationthencastBar.GetTimerDuration` | [L2913](../../UnitFrames/FluxCastBar.lua#L2913) |
| `RegisterUnitCastEventscastBar.DisablePetCastBar` | [L3296](../../UnitFrames/FluxCastBar.lua#L3296) |
| `endendcastBar.UpdateLayout` | [L3316](../../UnitFrames/FluxCastBar.lua#L3316) |
| `CB.SetOptionsSampleProgress` | [L3533](../../UnitFrames/FluxCastBar.lua#L3533) |
| `CB.PaintOptionsSample` | [L3548](../../UnitFrames/FluxCastBar.lua#L3548) |
| `CB.SyncBlizzardCastBars` | [L3767](../../UnitFrames/FluxCastBar.lua#L3767) |
| `FluxCastBar_ApplyAppearanceAccent` | [L3798](../../UnitFrames/FluxCastBar.lua#L3798) |

### UnitFrames/FluxCastBarSchools.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `Schools.Resolve` | [L69](../../UnitFrames/FluxCastBarSchools.lua#L69) |
| `Schools.Learn` | [L78](../../UnitFrames/FluxCastBarSchools.lua#L78) |
| `Schools.InvalidateAliases` | [L100](../../UnitFrames/FluxCastBarSchools.lua#L100) |

### UnitFrames/FluxCastBarThemes.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FX.ThemeForMask` | [L260](../../UnitFrames/FluxCastBarThemes.lua#L260) |
| `FX.ResolveTheme` | [L300](../../UnitFrames/FluxCastBarThemes.lua#L300) |
| `FX.Layout` | [L442](../../UnitFrames/FluxCastBarThemes.lua#L442) |
| `FX.Reset` | [L570](../../UnitFrames/FluxCastBarThemes.lua#L570) |
| `FX.Update` | [L705](../../UnitFrames/FluxCastBarThemes.lua#L705) |
| `FX.Apply` | [L780](../../UnitFrames/FluxCastBarThemes.lua#L780) |
| `FX.Begin` | [L817](../../UnitFrames/FluxCastBarThemes.lua#L817) |
| `FX.BeginMask` | [L830](../../UnitFrames/FluxCastBarThemes.lua#L830) |
| `FX.Finish` | [L840](../../UnitFrames/FluxCastBarThemes.lua#L840) |
| `FX.Attach` | [L864](../../UnitFrames/FluxCastBarThemes.lua#L864) |
| `FX.Refresh` | [L872](../../UnitFrames/FluxCastBarThemes.lua#L872) |
| `FX.ObserveCast` | [L883](../../UnitFrames/FluxCastBarThemes.lua#L883) |
| `FX.SyncEvents` | [L951](../../UnitFrames/FluxCastBarThemes.lua#L951) |

### UnitFrames/FluxCastBarTradeskills.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `Trades.Resolve` | [L23](../../UnitFrames/FluxCastBarTradeskills.lua#L23) |
| `Trades.Reset` | [L61](../../UnitFrames/FluxCastBarTradeskills.lua#L61) |
| `Trades.Layout` | [L71](../../UnitFrames/FluxCastBarTradeskills.lua#L71) |
| `Trades.Apply` | [L132](../../UnitFrames/FluxCastBarTradeskills.lua#L132) |
| `Trades.Finish` | [L178](../../UnitFrames/FluxCastBarTradeskills.lua#L178) |

### UnitFrames/FluxCastBarVisuals.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `Visuals.Resolve` | [L141](../../UnitFrames/FluxCastBarVisuals.lua#L141) |
| `Visuals.Invalidate` | [L166](../../UnitFrames/FluxCastBarVisuals.lua#L166) |

### UnitFrames/FluxClassPower.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `trueframe.SetScale` | [L61](../../UnitFrames/FluxClassPower.lua#L61) |
| `ns.ClassPower.GetLayoutBounds` | [L168](../../UnitFrames/FluxClassPower.lua#L168) |
| `ns.ClassPower.ApplyVisibility` | [L502](../../UnitFrames/FluxClassPower.lua#L502) |
| `ns.ClassPower.UpdatePosition` | [L522](../../UnitFrames/FluxClassPower.lua#L522) |
| `ns.ClassPower.Initialize` | [L595](../../UnitFrames/FluxClassPower.lua#L595) |

### UnitFrames/FluxFlightPath.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FP.GetNodeName` | [L104](../../UnitFrames/FluxFlightPath.lua#L104) |
| `FP.GetFlightTimeForNodes` | [L111](../../UnitFrames/FluxFlightPath.lua#L111) |
| `FP.SetOverride` | [L115](../../UnitFrames/FluxFlightPath.lua#L115) |
| `FP.ClearOverride` | [L124](../../UnitFrames/FluxFlightPath.lua#L124) |
| `FP.GetFlightHash` | [L148](../../UnitFrames/FluxFlightPath.lua#L148) |
| `FP.GetFlightTime` | [L248](../../UnitFrames/FluxFlightPath.lua#L248) |

### UnitFrames/FluxForeverComboPoints.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `Combo.CanShowForPlayer` | [L21](../../UnitFrames/FluxForeverComboPoints.lua#L21) |
| `Combo.UpdatePoints` | [L58](../../UnitFrames/FluxForeverComboPoints.lua#L58) |
| `Combo.GetValues` | [L87](../../UnitFrames/FluxForeverComboPoints.lua#L87) |
| `Combo.RefreshAll` | [L99](../../UnitFrames/FluxForeverComboPoints.lua#L99) |
| `Combo.CreatePoints` | [L141](../../UnitFrames/FluxForeverComboPoints.lua#L141) |
| `Combo.Initialize` | [L159](../../UnitFrames/FluxForeverComboPoints.lua#L159) |

### UnitFrames/FluxHealthLossOverlay.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `HLO.DisableForHealthBar` | [L301](../../UnitFrames/FluxHealthLossOverlay.lua#L301) |
| `HLO.ResetIdentityForFrame` | [L332](../../UnitFrames/FluxHealthLossOverlay.lua#L332) |
| `HLO.CanKeepVerticalRosterSample` | [L355](../../UnitFrames/FluxHealthLossOverlay.lua#L355) |
| `HLO.OnBeforeHealthValueSet` | [L384](../../UnitFrames/FluxHealthLossOverlay.lua#L384) |
| `HLO.OnAfterHealthValueSet` | [L391](../../UnitFrames/FluxHealthLossOverlay.lua#L391) |
| `HLO.Initialize` | [L483](../../UnitFrames/FluxHealthLossOverlay.lua#L483) |

### UnitFrames/FluxLegacyComboPoints.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `ns.LegacyComboPoints.RefreshAll` | [L132](../../UnitFrames/FluxLegacyComboPoints.lua#L132) |
| `ns.LegacyComboPoints.Initialize` | [L304](../../UnitFrames/FluxLegacyComboPoints.lua#L304) |

### UnitFrames/FluxMP5Overlay.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `MP5.Shutdown` | [L312](../../UnitFrames/FluxMP5Overlay.lua#L312) |
| `MP5.Initialize` | [L332](../../UnitFrames/FluxMP5Overlay.lua#L332) |

### UnitFrames/FluxPortraitCombatFeedback.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.PortraitCombatFeedback_OnCombatEvent` | [L88](../../UnitFrames/FluxPortraitCombatFeedback.lua#L88) |
| `UF.CreatePortraitCombatFeedback` | [L160](../../UnitFrames/FluxPortraitCombatFeedback.lua#L160) |

### UnitFrames/FluxPowerCostOverlay.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `PCO.CreateOverlay` | [L153](../../UnitFrames/FluxPowerCostOverlay.lua#L153) |
| `PCO.ApplySegmentArt` | [L173](../../UnitFrames/FluxPowerCostOverlay.lua#L173) |
| `PCO.UpdateOverlayColor` | [L193](../../UnitFrames/FluxPowerCostOverlay.lua#L193) |
| `PCO.ResetIdentityForFrame` | [L376](../../UnitFrames/FluxPowerCostOverlay.lua#L376) |
| `PCO.RefreshPrediction` | [L444](../../UnitFrames/FluxPowerCostOverlay.lua#L444) |
| `PCO.AfterPowerApplied` | [L805](../../UnitFrames/FluxPowerCostOverlay.lua#L805) |
| `PCO.DisableForFrame` | [L896](../../UnitFrames/FluxPowerCostOverlay.lua#L896) |
| `PCO.Initialize` | [L935](../../UnitFrames/FluxPowerCostOverlay.lua#L935) |

### UnitFrames/FluxSwingTimer.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `ST._ResumeHeaderLayout` | [L159](../../UnitFrames/FluxSwingTimer.lua#L159) |
| `ST._DeferHeaderLayout` | [L163](../../UnitFrames/FluxSwingTimer.lua#L163) |
| `ST.HideForCastBarClaim` | [L1308](../../UnitFrames/FluxSwingTimer.lua#L1308) |
| `ST.OnCastBarSlotReleased` | [L1313](../../UnitFrames/FluxSwingTimer.lua#L1313) |
| `FluxSwingTimer_IsCleuRegistered` | [L1972](../../UnitFrames/FluxSwingTimer.lua#L1972) |
| `ST._ResumeHeaderAttach` | [L2554](../../UnitFrames/FluxSwingTimer.lua#L2554) |
| `ST.AttachToCastBar` | [L2559](../../UnitFrames/FluxSwingTimer.lua#L2559) |
| `ST.SetPlayerSwingTimerEnabled` | [L2697](../../UnitFrames/FluxSwingTimer.lua#L2697) |

### UnitFrames/FluxUnitFrames_Auras.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.GetAuraPackingWidth` | [L274](../../UnitFrames/FluxUnitFrames_Auras.lua#L274) |
| `button.GetFilter` | [L966](../../UnitFrames/FluxUnitFrames_Auras.lua#L966) |
| `UF.GetAuraContentOffsets` | [L1553](../../UnitFrames/FluxUnitFrames_Auras.lua#L1553) |
| `UF.UpdateAuraPosition` | [L1691](../../UnitFrames/FluxUnitFrames_Auras.lua#L1691) |
| `_G.FluxUnitFrames_UpdateFocusAuraLayoutForRaidStack` | [L1735](../../UnitFrames/FluxUnitFrames_Auras.lua#L1735) |
| `UF.PaintOptionsAuraCountdown` | [L2174](../../UnitFrames/FluxUnitFrames_Auras.lua#L2174) |
| `UF.PaintIndividualPreviewAuraValues` | [L2195](../../UnitFrames/FluxUnitFrames_Auras.lua#L2195) |
| `UF.PaintIndividualPreviewAuras` | [L2256](../../UnitFrames/FluxUnitFrames_Auras.lua#L2256) |
| `UF.ApplyAuraOptionsToFrame` | [L2265](../../UnitFrames/FluxUnitFrames_Auras.lua#L2265) |
| `UF.EnableAuras` | [L2290](../../UnitFrames/FluxUnitFrames_Auras.lua#L2290) |
| `UF.DisableAuras` | [L2578](../../UnitFrames/FluxUnitFrames_Auras.lua#L2578) |
| `UF.UpdateAuras` | [L2583](../../UnitFrames/FluxUnitFrames_Auras.lua#L2583) |
| `UF.CleanupAuras` | [L2592](../../UnitFrames/FluxUnitFrames_Auras.lua#L2592) |

### UnitFrames/FluxUnitFrames_AurasEngine.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.UseEngineAuras` | [L38](../../UnitFrames/FluxUnitFrames_AurasEngine.lua#L38) |
| `UF.ContainerUsesEngine` | [L50](../../UnitFrames/FluxUnitFrames_AurasEngine.lua#L50) |
| `UF.FrameUsesEngineAuras` | [L54](../../UnitFrames/FluxUnitFrames_AurasEngine.lua#L54) |
| `UF.PokeEngineAuras` | [L452](../../UnitFrames/FluxUnitFrames_AurasEngine.lua#L452) |
| `UF.SyncEngineAuras` | [L466](../../UnitFrames/FluxUnitFrames_AurasEngine.lua#L466) |
| `UF.AttachEngineAuras` | [L527](../../UnitFrames/FluxUnitFrames_AurasEngine.lua#L527) |

### UnitFrames/FluxUnitFrames_AurasOwn.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `AuraOwn.IsSecretValue` | [L38](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L38) |
| `AuraOwn.IsAccessible` | [L54](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L54) |
| `AuraOwn.HasPackedAuraAPI` | [L68](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L68) |
| `AuraOwn.HasFilterNegation` | [L79](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L79) |
| `AuraOwn.GetHarmfulFilter` | [L86](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L86) |
| `AuraOwn.GetOwnHarmfulFilter` | [L97](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L97) |
| `AuraOwn.GetOtherHarmfulFilter` | [L110](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L110) |
| `AuraOwn.ClampMinScale` | [L129](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L129) |
| `AuraOwn.GetOwnSizeMultiplier` | [L143](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L143) |
| `AuraOwn.GetOwnFitScale` | [L151](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L151) |
| `AuraOwn.GetIconSizes` | [L164](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L164) |
| `AuraOwn.GetAuraInstanceID` | [L178](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L178) |
| `AuraOwn.BuildPlayerDebuffInstanceSet` | [L207](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L207) |
| `AuraOwn.SourceIsPlayerPetOrVehicle` | [L230](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L230) |
| `AuraOwn.IsOwnHarmful` | [L256](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L256) |
| `AuraOwn.SortDebuffsOwnFirst` | [L281](../../UnitFrames/FluxUnitFrames_AurasOwn.lua#L281) |

### UnitFrames/FluxUnitFrames_BigDebuffs.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.SyncBigDebuffsFrameLevelForUnitFrame` | [L165](../../UnitFrames/FluxUnitFrames_BigDebuffs.lua#L165) |

### UnitFrames/FluxUnitFrames_DebuffTint.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.PreviewDebuffTint` | [L287](../../UnitFrames/FluxUnitFrames_DebuffTint.lua#L287) |
| `UF.SetupDebuffTint` | [L321](../../UnitFrames/FluxUnitFrames_DebuffTint.lua#L321) |
| `UF.RefreshDebuffTint` | [L335](../../UnitFrames/FluxUnitFrames_DebuffTint.lua#L335) |

### UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUnitFrames_SetBlizzardPlayerPredictionMuted` | [L268](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L268) |
| `FluxUnitFrames_SuppressBlizzardUnitFrame` | [L435](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L435) |
| `FluxUnitFrames_SuppressAllBlizzardUnitFramesWhenFluxEnabled` | [L457](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L457) |
| `FluxUnitFrames_RefreshBothSidesAfterToggle` | [L528](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L528) |
| `FluxUnitFrames_ApplyFluxVsBlizzardRuntime` | [L623](../../UnitFrames/FluxUnitFrames_FluxVsBlizzardRuntime.lua#L623) |

### UnitFrames/FluxUnitFrames_Focus.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUIPositionFocusFrameDefault` | [L46](../../UnitFrames/FluxUnitFrames_Focus.lua#L46) |
| `FluxUnitFrames_ApplyRuntimeFocus` | [L289](../../UnitFrames/FluxUnitFrames_Focus.lua#L289) |

### UnitFrames/FluxUnitFrames_FocusTarget.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `frame.UpdatePartitionframe.UpdatePartition` | [L114](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L114) |
| `FluxUnitFrames_ApplyRuntimeFocusTarget` | [L251](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L251) |
| `FluxUnitFrames_MatchFocusTargetToFocus` | [L334](../../UnitFrames/FluxUnitFrames_FocusTarget.lua#L334) |

### UnitFrames/FluxUnitFrames_Lifecycle.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.DeferProtected` | [L28](../../UnitFrames/FluxUnitFrames_Lifecycle.lua#L28) |
| `UF.IsInitialized` | [L32](../../UnitFrames/FluxUnitFrames_Lifecycle.lua#L32) |
| `UF.RunInitializer` | [L37](../../UnitFrames/FluxUnitFrames_Lifecycle.lua#L37) |
| `UF.RegisterInitializer` | [L65](../../UnitFrames/FluxUnitFrames_Lifecycle.lua#L65) |

### UnitFrames/FluxUnitFrames_OptionsBridge.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUnitFrames_GetTargetClassHealthColor` | [L11](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L11) |
| `FluxUnitFrames_RefreshTargetHealthColors` | [L32](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L32) |
| `FluxUnitFrames_ShouldUseFlux` | [L38](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L38) |
| `FluxUnitFrames_IsFeatureEnabled` | [L84](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L84) |
| `FluxUnitFrames_ShouldShowPortrait` | [L112](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L112) |
| `FluxUnitFrames_DisplayEnabled` | [L141](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L141) |
| `FluxUnitFrames_GetHealthTextMode` | [L149](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L149) |
| `FluxUnitFrames_ShouldShowCastTime` | [L168](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L168) |
| `FluxUnitFrames_ShouldShowPowerText` | [L172](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L172) |
| `FluxUnitFrames_ShouldShowHealPrediction` | [L178](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L178) |
| `FluxUnitFrames_ShouldShowAbsorbs` | [L182](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L182) |
| `FluxUnitFrames_ShouldShowClassPower` | [L186](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L186) |
| `FluxUnitFrames_GetClassPowerScale` | [L190](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L190) |
| `FluxUnitFrames_GetWholeFrameScale` | [L199](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L199) |
| `FluxUnitFrames_ShouldShowLevel` | [L207](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L207) |
| `FluxUnitFrames_ShouldShowClassIcon` | [L211](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L211) |
| `FluxUnitFrames_ShouldShowPvp` | [L215](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L215) |
| `FluxUnitFrames_ShouldShowCombatIcon` | [L219](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L219) |
| `FluxUnitFrames_ShouldShowRaidIcon` | [L223](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L223) |
| `FluxUnitFrames_ShouldShowPortraitCombat` | [L227](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L227) |
| `FluxUnitFrames_ShouldShowMouseover` | [L231](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L231) |
| `FluxUnitFrames_ShouldShowCastBar` | [L236](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L236) |
| `FluxUnitFrames_ShouldShowPetTooltipAuras` | [L250](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L250) |
| `FluxUnitFrames_ShouldUse3DPortrait` | [L259](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L259) |
| `FluxUnitFrames_IsPortraitCombatTintEnabled` | [L268](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L268) |
| `FluxUnitFrames_RefreshPortraitCombatTint` | [L276](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L276) |
| `FluxUnitFrames_ShouldShowTargetNoTargetPlaceholder` | [L291](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L291) |
| `FluxUnitFrames_RefreshTargetPlaceholderFromDB` | [L299](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L299) |
| `FluxUnitFrames_GetPlayerTargetPlacement` | [L308](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L308) |
| `FluxUnitFrames_GetScreenAnchorCenterOffsetX` | [L318](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L318) |
| `_G.FluxUnitFrames_GetPlayerScreenBottomOffset` | [L367](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L367) |
| `_G.FluxUnitFrames_ApplyPlayerStatusBarLayout` | [L423](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L423) |
| `FluxUnitFrames_SyncTargetChromeForPlacement` | [L436](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L436) |
| `FluxUnitFrames_RefreshTargetOfTargetAnchor` | [L471](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L471) |
| `FluxUnitFrames_ReanchorUnitFrameScreenPosition` | [L496](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L496) |
| `FluxUnitFrames_ApplyThreatBarOptionsFromDB` | [L571](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L571) |
| `FluxUnitFrames_ApplyPortraitOptionsFromDB` | [L617](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L617) |
| `FluxUnitFrames_RefreshPortraitRenderModeFromDB` | [L687](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L687) |
| `FluxUnitFrames_GetAuraConfigTables` | [L738](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L738) |
| `FluxUnitFrames_ApplyAuraLayoutFromDB` | [L800](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L800) |
| `FluxUnitFrames_ApplyOptionsFromDB` | [L836](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L836) |
| `FluxUnitFrames_GetPlayerTargetPlacement2RelativeUIScale` | [L972](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L972) |
| `FluxUnitFrames_UnitFrameStorageToEffectiveDimension` | [L980](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L980) |
| `FluxUnitFrames_UnitFrameEffectiveToStorageDimension` | [L991](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L991) |
| `FluxUnitFrames_EnsureAndGetFrameSizesBucket` | [L1027](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1027) |
| `FluxUnitFrames_GetPlacement1TargetLeftForMicroMenuCap` | [L1054](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1054) |
| `FluxUnitFrames_GetUnitFrameDefaultDimension` | [L1090](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1090) |
| `FluxUnitFrames_GetFocusPresentationSize` | [L1115](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1115) |
| `FluxUnitFrames_GetFocusPresentationScale` | [L1124](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1124) |
| `FluxUnitFrames_GetConfiguredFrameSize` | [L1129](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1129) |
| `FluxUnitFrames_GetConfiguredPetTargetBarWidth` | [L1178](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1178) |
| `FluxUnitFrames_FullUnitFrameLayoutRefresh` | [L1191](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1191) |
| `FluxUnitFrames_GetHealthPartitionPct` | [L1228](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1228) |
| `FluxUnitFrames_RefreshBarPartitionsFromDB` | [L1259](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1259) |
| `FluxUnitFrames_ApplyFrameSizesFromDB` | [L1280](../../UnitFrames/FluxUnitFrames_OptionsBridge.lua#L1280) |

### UnitFrames/FluxUnitFrames_OptionsPreview.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `Scene:PaintSelectedPart` | [L433](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L433) |
| `Scene:SelectPart` | [L484](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L484) |
| `Scene:Render` | [L489](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L489) |
| `Scene:IsAnimating` | [L520](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L520) |
| `Scene:StopAnimation` | [L524](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L524) |
| `Scene:PlayAnimation` | [L531](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L531) |
| `Scene:Hide` | [L547](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L547) |
| `UF.CreateOptionsPreview` | [L552](../../UnitFrames/FluxUnitFrames_OptionsPreview.lua#L552) |

### UnitFrames/FluxUnitFrames_Party.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `Party.GetSizing` | [L22](../../UnitFrames/FluxUnitFrames_Party.lua#L22) |
| `Party.GetScale` | [L28](../../UnitFrames/FluxUnitFrames_Party.lua#L28) |
| `Party.GetStatusText` | [L43](../../UnitFrames/FluxUnitFrames_Party.lua#L43) |
| `Party.StyleText` | [L58](../../UnitFrames/FluxUnitFrames_Party.lua#L58) |
| `Party.LayoutIndicators` | [L82](../../UnitFrames/FluxUnitFrames_Party.lua#L82) |
| `Party.UpdatePvpBadge` | [L135](../../UnitFrames/FluxUnitFrames_Party.lua#L135) |
| `Party.SyncCastCover` | [L139](../../UnitFrames/FluxUnitFrames_Party.lua#L139) |
| `bar._fluxPartyCastResume` | [L170](../../UnitFrames/FluxUnitFrames_Party.lua#L170) |
| `Party.LayoutCastOverlay` | [L220](../../UnitFrames/FluxUnitFrames_Party.lua#L220) |
| `Party.SetThreatColor` | [L252](../../UnitFrames/FluxUnitFrames_Party.lua#L252) |
| `Party.PaintStatus` | [L256](../../UnitFrames/FluxUnitFrames_Party.lua#L256) |
| `Party.ApplyTextModes` | [L267](../../UnitFrames/FluxUnitFrames_Party.lua#L267) |
| `Party.UpdateIndicators` | [L293](../../UnitFrames/FluxUnitFrames_Party.lua#L293) |
| `Party.UpdateThreat` | [L308](../../UnitFrames/FluxUnitFrames_Party.lua#L308) |
| `Party.PaintChrome` | [L350](../../UnitFrames/FluxUnitFrames_Party.lua#L350) |
| `Party.RefreshChrome` | [L396](../../UnitFrames/FluxUnitFrames_Party.lua#L396) |
| `Party.LayoutFocusPresentation` | [L484](../../UnitFrames/FluxUnitFrames_Party.lua#L484) |
| `Party.SetupFocusPresentation` | [L514](../../UnitFrames/FluxUnitFrames_Party.lua#L514) |
| `Party.SetupCompactCastOverlay` | [L529](../../UnitFrames/FluxUnitFrames_Party.lua#L529) |
| `bar.UpdateLayoutbar.UpdateLayout` | [L535](../../UnitFrames/FluxUnitFrames_Party.lua#L535) |
| `Party.QueueRosterUpdate` | [L689](../../UnitFrames/FluxUnitFrames_Party.lua#L689) |
| `Party.RefreshPreview` | [L1031](../../UnitFrames/FluxUnitFrames_Party.lua#L1031) |
| `Party.CreateOptionsPreview` | [L1044](../../UnitFrames/FluxUnitFrames_Party.lua#L1044) |
| `root:Refresh` | [L1051](../../UnitFrames/FluxUnitFrames_Party.lua#L1051) |
| `Party.ApplyOptions` | [L1098](../../UnitFrames/FluxUnitFrames_Party.lua#L1098) |
| `Party.Diagnostics` | [L1147](../../UnitFrames/FluxUnitFrames_Party.lua#L1147) |

### UnitFrames/FluxUnitFrames_Pet.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUnitFrames_ApplyRuntimePet` | [L280](../../UnitFrames/FluxUnitFrames_Pet.lua#L280) |

### UnitFrames/FluxUnitFrames_PetAuraTooltip.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.PaintOptionsPetAuraValues` | [L478](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L478) |
| `UF.PaintOptionsPetAuras` | [L487](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L487) |
| `UF.ShowPetAuraTooltip` | [L629](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L629) |
| `UF.HidePetAuraTooltip` | [L663](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L663) |
| `UF.ShowUnitTooltip` | [L718](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L718) |
| `UF.HideUnitTooltip` | [L730](../../UnitFrames/FluxUnitFrames_PetAuraTooltip.lua#L730) |

### UnitFrames/FluxUnitFrames_PetTarget.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUnitFrames_ApplyRuntimePetTarget` | [L228](../../UnitFrames/FluxUnitFrames_PetTarget.lua#L228) |

### UnitFrames/FluxUnitFrames_Player.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUnitFrames_ApplyRuntimePlayer` | [L207](../../UnitFrames/FluxUnitFrames_Player.lua#L207) |

### UnitFrames/FluxUnitFrames_PlayerSpecClick.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `PSC.HideProfileSubmenu` | [L244](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L244) |
| `PSC.UpdateInteractionState` | [L1115](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1115) |
| `PSC.Initialize` | [L1145](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1145) |
| `trueplayerFrame.UpdateOuterBorder` | [L1202](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1202) |
| `trueplayerFrame.UpdatePartition` | [L1212](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1212) |
| `_G.FluxUnitFrames_PlayerSpecClick_Refresh` | [L1222](../../UnitFrames/FluxUnitFrames_PlayerSpecClick.lua#L1222) |

### UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `PTC.ToggleOutfitFlyout` | [L432](../../UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua#L432) |
| `PTC.UpdateInteractionState` | [L752](../../UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua#L752) |
| `TransmogWatcher_OnUpdatestate.ArmTransmogWatcher` | [L830](../../UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua#L830) |
| `PTC.Initialize` | [L842](../../UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua#L842) |
| `trueplayerFrame.UpdateOuterBorder` | [L878](../../UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua#L878) |
| `trueplayerFrame.UpdatePartition` | [L887](../../UnitFrames/FluxUnitFrames_PlayerTransmogClick.lua#L887) |

### UnitFrames/FluxUnitFrames_PreviewAnimation.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.PlayOptionsPreviewAnimation` | [L32](../../UnitFrames/FluxUnitFrames_PreviewAnimation.lua#L32) |
| `UF.StopOptionsPreviewAnimation` | [L48](../../UnitFrames/FluxUnitFrames_PreviewAnimation.lua#L48) |
| `UF.PlayOptionsGroupAnimation` | [L82](../../UnitFrames/FluxUnitFrames_PreviewAnimation.lua#L82) |

### UnitFrames/FluxUnitFrames_Shared.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `UF.ConfigureUnitMenu` | [L12](../../UnitFrames/FluxUnitFrames_Shared.lua#L12) |
| `UF.ConfigureTargetClickVisibility` | [L33](../../UnitFrames/FluxUnitFrames_Shared.lua#L33) |
| `UF.RegisterUnitFramePoll` | [L227](../../UnitFrames/FluxUnitFrames_Shared.lua#L227) |
| `UF.UnregisterUnitFramePoll` | [L240](../../UnitFrames/FluxUnitFrames_Shared.lua#L240) |
| `FluxUI_GetUnitFramePollStats` | [L247](../../UnitFrames/FluxUnitFrames_Shared.lua#L247) |
| `UF.SyncBigDebuffsFrameLevelForUnitFrame` | [L401](../../UnitFrames/FluxUnitFrames_Shared.lua#L401) |
| `UF.SetFocusUnitWatch` | [L456](../../UnitFrames/FluxUnitFrames_Shared.lua#L456) |
| `UF.UnitTokenIsResolved` | [L492](../../UnitFrames/FluxUnitFrames_Shared.lua#L492) |
| `UF.ShouldShowWatchedUnitFrame` | [L550](../../UnitFrames/FluxUnitFrames_Shared.lua#L550) |
| `UF.HideEmptyUnitPortrait` | [L712](../../UnitFrames/FluxUnitFrames_Shared.lua#L712) |
| `UF.SyncTargetPlaceholderVisibility` | [L734](../../UnitFrames/FluxUnitFrames_Shared.lua#L734) |
| `UF.SyncWatchedUnitFrameVisibility` | [L794](../../UnitFrames/FluxUnitFrames_Shared.lua#L794) |
| `UF.GetHudBarTexture` | [L980](../../UnitFrames/FluxUnitFrames_Shared.lua#L980) |
| `UF.UsesHudUnitBars` | [L988](../../UnitFrames/FluxUnitFrames_Shared.lua#L988) |
| `UF.RecordFrameDimensions` | [L1023](../../UnitFrames/FluxUnitFrames_Shared.lua#L1023) |
| `UF.GetFramePublicDimensions` | [L1033](../../UnitFrames/FluxUnitFrames_Shared.lua#L1033) |
| `UF.GetFramePublicLevel` | [L1043](../../UnitFrames/FluxUnitFrames_Shared.lua#L1043) |
| `UF.SetFramePublicLevel` | [L1062](../../UnitFrames/FluxUnitFrames_Shared.lua#L1062) |
| `UF.RecordRelativeFramePublicLevel` | [L1077](../../UnitFrames/FluxUnitFrames_Shared.lua#L1077) |
| `UF.SetRelativeFramePublicLevel` | [L1084](../../UnitFrames/FluxUnitFrames_Shared.lua#L1084) |
| `UF.SyncPublicHealthGeometry` | [L1112](../../UnitFrames/FluxUnitFrames_Shared.lua#L1112) |
| `UF.GetPowerPredictionColor` | [L1161](../../UnitFrames/FluxUnitFrames_Shared.lua#L1161) |
| `UF.GetPowerStatusAtlas` | [L1180](../../UnitFrames/FluxUnitFrames_Shared.lua#L1180) |
| `UF.UpdateResourceSpark` | [L1234](../../UnitFrames/FluxUnitFrames_Shared.lua#L1234) |
| `pulse:StartAnimIfFull` | [L1452](../../UnitFrames/FluxUnitFrames_Shared.lua#L1452) |
| `pulse:RemoveAnims` | [L1475](../../UnitFrames/FluxUnitFrames_Shared.lua#L1475) |
| `UF.SetFullResourcePulseActive` | [L1518](../../UnitFrames/FluxUnitFrames_Shared.lua#L1518) |
| `UF.UpdateFullResourcePulse` | [L1547](../../UnitFrames/FluxUnitFrames_Shared.lua#L1547) |
| `UF.PowerValueForDisplay` | [L1576](../../UnitFrames/FluxUnitFrames_Shared.lua#L1576) |
| `UF.ApplyResourceBarStyle` | [L1612](../../UnitFrames/FluxUnitFrames_Shared.lua#L1612) |
| `UF.RefreshResourceConnection` | [L1708](../../UnitFrames/FluxUnitFrames_Shared.lua#L1708) |
| `UF.ApplyStaggerBarStyle` | [L1731](../../UnitFrames/FluxUnitFrames_Shared.lua#L1731) |
| `UF.LayoutPetHappinessIcon` | [L1813](../../UnitFrames/FluxUnitFrames_Shared.lua#L1813) |
| `UF.GetNativeUnitClassRGB` | [L2282](../../UnitFrames/FluxUnitFrames_Shared.lua#L2282) |
| `UF.GetUnitNameRGB` | [L2300](../../UnitFrames/FluxUnitFrames_Shared.lua#L2300) |
| `UF.PaintUnitNameColor` | [L2317](../../UnitFrames/FluxUnitFrames_Shared.lua#L2317) |
| `UF.GetUnitNameColorHex` | [L2323](../../UnitFrames/FluxUnitFrames_Shared.lua#L2323) |
| `UF.PaintRestrictedUnitChrome` | [L2331](../../UnitFrames/FluxUnitFrames_Shared.lua#L2331) |
| `UF.GetMiniUnitChromeColor` | [L2356](../../UnitFrames/FluxUnitFrames_Shared.lua#L2356) |
| `UF.PaintMiniUnitChrome` | [L2378](../../UnitFrames/FluxUnitFrames_Shared.lua#L2378) |
| `UF.ForeverNpcChrome` | [L2390](../../UnitFrames/FluxUnitFrames_Shared.lua#L2390) |
| `UF.GetForeverNpcChromePalette` | [L2404](../../UnitFrames/FluxUnitFrames_Shared.lua#L2404) |
| `UF.GetFrameUnitChrome` | [L2438](../../UnitFrames/FluxUnitFrames_Shared.lua#L2438) |
| `UF.LayerIndividualPreviewBackdrop` | [L2447](../../UnitFrames/FluxUnitFrames_Shared.lua#L2447) |
| `UF.GetNormalUnitBackdrop` | [L2458](../../UnitFrames/FluxUnitFrames_Shared.lua#L2458) |
| `UF.GetUnitChromeColors` | [L2467](../../UnitFrames/FluxUnitFrames_Shared.lua#L2467) |
| `AnimatedHealthLossMixin:OnLoad` | [L2543](../../UnitFrames/FluxUnitFrames_Shared.lua#L2543) |
| `AnimatedHealthLossMixin:SetDuration` | [L2551](../../UnitFrames/FluxUnitFrames_Shared.lua#L2551) |
| `AnimatedHealthLossMixin:SetStartDelay` | [L2555](../../UnitFrames/FluxUnitFrames_Shared.lua#L2555) |
| `AnimatedHealthLossMixin:SetPauseDelay` | [L2559](../../UnitFrames/FluxUnitFrames_Shared.lua#L2559) |
| `AnimatedHealthLossMixin:SetPostponeDelay` | [L2563](../../UnitFrames/FluxUnitFrames_Shared.lua#L2563) |
| `AnimatedHealthLossMixin:SetUnitHealthBar` | [L2567](../../UnitFrames/FluxUnitFrames_Shared.lua#L2567) |
| `AnimatedHealthLossMixin:UpdateHealthMinMax` | [L2577](../../UnitFrames/FluxUnitFrames_Shared.lua#L2577) |
| `AnimatedHealthLossMixin:GetHealthLossAnimationData` | [L2582](../../UnitFrames/FluxUnitFrames_Shared.lua#L2582) |
| `AnimatedHealthLossMixin:CancelAnimation` | [L2599](../../UnitFrames/FluxUnitFrames_Shared.lua#L2599) |
| `AnimatedHealthLossMixin:SetDisplayedLoss` | [L2605](../../UnitFrames/FluxUnitFrames_Shared.lua#L2605) |
| `AnimatedHealthLossMixin:BeginAnimation` | [L2615](../../UnitFrames/FluxUnitFrames_Shared.lua#L2615) |
| `AnimatedHealthLossMixin:PostponeStartTime` | [L2624](../../UnitFrames/FluxUnitFrames_Shared.lua#L2624) |
| `AnimatedHealthLossMixin:UpdateHealth` | [L2628](../../UnitFrames/FluxUnitFrames_Shared.lua#L2628) |
| `AnimatedHealthLossMixin:ReadableAbsorbBlocks` | [L2646](../../UnitFrames/FluxUnitFrames_Shared.lua#L2646) |
| `AnimatedHealthLossMixin:UpdateLossAnimation` | [L2654](../../UnitFrames/FluxUnitFrames_Shared.lua#L2654) |
| `AnimatedHealthLossMixin:ShowPixelDriver` | [L2673](../../UnitFrames/FluxUnitFrames_Shared.lua#L2673) |
| `AnimatedHealthLossMixin:UpdateFromPixels` | [L2696](../../UnitFrames/FluxUnitFrames_Shared.lua#L2696) |
| `UF.ApplyHealAbsorbOptionVisibility` | [L3000](../../UnitFrames/FluxUnitFrames_Shared.lua#L3000) |
| `UF.PaintPreviewDamageAbsorb` | [L3026](../../UnitFrames/FluxUnitFrames_Shared.lua#L3026) |
| `UF.UpdateHealPrediction` | [L3060](../../UnitFrames/FluxUnitFrames_Shared.lua#L3060) |
| `UF.UnitIsAFKDisplay` | [L3297](../../UnitFrames/FluxUnitFrames_Shared.lua#L3297) |
| `UF.ShouldShowAFKHealthOverlay` | [L3307](../../UnitFrames/FluxUnitFrames_Shared.lua#L3307) |
| `UF.GetHealthDeadGhostStatusText` | [L3314](../../UnitFrames/FluxUnitFrames_Shared.lua#L3314) |
| `UF.LayoutVerticalTargetHealth` | [L3338](../../UnitFrames/FluxUnitFrames_Shared.lua#L3338) |
| `UF.CreateVerticalTargetAbsorbs` | [L3367](../../UnitFrames/FluxUnitFrames_Shared.lua#L3367) |
| `UF.UpdateVerticalTargetAbsorbs` | [L3406](../../UnitFrames/FluxUnitFrames_Shared.lua#L3406) |
| `UF.UpdateVerticalTargetColor` | [L3458](../../UnitFrames/FluxUnitFrames_Shared.lua#L3458) |
| `UF.ResetVerticalTargetHealth` | [L3475](../../UnitFrames/FluxUnitFrames_Shared.lua#L3475) |
| `UF.ConfigureVerticalTargetHealth` | [L3479](../../UnitFrames/FluxUnitFrames_Shared.lua#L3479) |
| `UF.UpdateVerticalTargetHealth` | [L3518](../../UnitFrames/FluxUnitFrames_Shared.lua#L3518) |
| `UF.PaintHealthLabels` | [L3552](../../UnitFrames/FluxUnitFrames_Shared.lua#L3552) |
| `UF.UpdateHealth` | [L3654](../../UnitFrames/FluxUnitFrames_Shared.lua#L3654) |
| `UF.CreateHealthBar` | [L3714](../../UnitFrames/FluxUnitFrames_Shared.lua#L3714) |
| `UF.UpdateHealthColor` | [L3987](../../UnitFrames/FluxUnitFrames_Shared.lua#L3987) |
| `UF.PaintPowerLabels` | [L4048](../../UnitFrames/FluxUnitFrames_Shared.lua#L4048) |
| `UF.UpdatePower` | [L4124](../../UnitFrames/FluxUnitFrames_Shared.lua#L4124) |
| `UF.CreatePowerBar` | [L4238](../../UnitFrames/FluxUnitFrames_Shared.lua#L4238) |
| `UF.FitPortraitBorderBounds` | [L4519](../../UnitFrames/FluxUnitFrames_Shared.lua#L4519) |
| `UF.FitPortraitOverlay` | [L4547](../../UnitFrames/FluxUnitFrames_Shared.lua#L4547) |
| `UF.CreatePortrait` | [L4628](../../UnitFrames/FluxUnitFrames_Shared.lua#L4628) |
| `UF.PaintIndividualPreviewPortrait` | [L4854](../../UnitFrames/FluxUnitFrames_Shared.lua#L4854) |
| `UF.FrameUsesPortraitLayout` | [L4891](../../UnitFrames/FluxUnitFrames_Shared.lua#L4891) |
| `UF.LayoutBigDebuffsCornerPlaceholder` | [L4908](../../UnitFrames/FluxUnitFrames_Shared.lua#L4908) |
| `UF.ForgetRosterPortrait` | [L5038](../../UnitFrames/FluxUnitFrames_Shared.lua#L5038) |
| `UF.UpdatePortrait` | [L5046](../../UnitFrames/FluxUnitFrames_Shared.lua#L5046) |
| `UF.SyncPortraitModelGeometry` | [L5167](../../UnitFrames/FluxUnitFrames_Shared.lua#L5167) |
| `UF.RefreshPortraitAfterDisplayMetrics` | [L5188](../../UnitFrames/FluxUnitFrames_Shared.lua#L5188) |
| `UF.UpdatePlayerSpecIconOnly` | [L5347](../../UnitFrames/FluxUnitFrames_Shared.lua#L5347) |
| `_G.FluxUnitFrames_RefreshPlayerSpecIcon` | [L5406](../../UnitFrames/FluxUnitFrames_Shared.lua#L5406) |
| `_G.FluxUnitFrames_GetPlayerSpecIcon` | [L5477](../../UnitFrames/FluxUnitFrames_Shared.lua#L5477) |
| `UF.CreateAtlasBorder` | [L5515](../../UnitFrames/FluxUnitFrames_Shared.lua#L5515) |
| `UF.UpdateAtlasBorder` | [L5569](../../UnitFrames/FluxUnitFrames_Shared.lua#L5569) |
| `UF.GetUnitTooltip` | [L5624](../../UnitFrames/FluxUnitFrames_Shared.lua#L5624) |
| `UF.IsUnitTooltipOwner` | [L5638](../../UnitFrames/FluxUnitFrames_Shared.lua#L5638) |
| `UF.BeginUnitTooltip` | [L5644](../../UnitFrames/FluxUnitFrames_Shared.lua#L5644) |
| `UF.SetUnitTooltipRefresh` | [L5654](../../UnitFrames/FluxUnitFrames_Shared.lua#L5654) |
| `UF.ShowUnitTooltip` | [L5660](../../UnitFrames/FluxUnitFrames_Shared.lua#L5660) |
| `UF.HideUnitTooltip` | [L5707](../../UnitFrames/FluxUnitFrames_Shared.lua#L5707) |
| `UF.CreateMouseoverHighlight` | [L5751](../../UnitFrames/FluxUnitFrames_Shared.lua#L5751) |
| `UF.SetIndicatorArt` | [L5833](../../UnitFrames/FluxUnitFrames_Shared.lua#L5833) |
| `UF.CreatePvpBadge` | [L5851](../../UnitFrames/FluxUnitFrames_Shared.lua#L5851) |
| `UF.UpdatePvpBadge` | [L5869](../../UnitFrames/FluxUnitFrames_Shared.lua#L5869) |
| `UF.PrepareClassIconBounds` | [L5915](../../UnitFrames/FluxUnitFrames_Shared.lua#L5915) |
| `UF.CreateOuterBorder` | [L5945](../../UnitFrames/FluxUnitFrames_Shared.lua#L5945) |
| `outerBorderFrame.SetRightClickMenu` | [L6223](../../UnitFrames/FluxUnitFrames_Shared.lua#L6223) |
| `UF.SetFrameLevelIfChanged` | [L6346](../../UnitFrames/FluxUnitFrames_Shared.lua#L6346) |
| `UF.UpdatePortraitCombatTint` | [L6449](../../UnitFrames/FluxUnitFrames_Shared.lua#L6449) |
| `UF.PaintIndividualPreviewChrome` | [L6478](../../UnitFrames/FluxUnitFrames_Shared.lua#L6478) |
| `UF.UpdateBorderColors` | [L6513](../../UnitFrames/FluxUnitFrames_Shared.lua#L6513) |
| `UF.SetNameStripIconSize` | [L6992](../../UnitFrames/FluxUnitFrames_Shared.lua#L6992) |
| `UF.SetNameStripIconDrawLayer` | [L6999](../../UnitFrames/FluxUnitFrames_Shared.lua#L6999) |
| `UF.SetNameStripIconShown` | [L7005](../../UnitFrames/FluxUnitFrames_Shared.lua#L7005) |
| `UF.NameStripIconPointMatches` | [L7012](../../UnitFrames/FluxUnitFrames_Shared.lua#L7012) |
| `UF.SetNameStripIconPoint` | [L7021](../../UnitFrames/FluxUnitFrames_Shared.lua#L7021) |
| `UF.SetNameStripIconHeight` | [L7029](../../UnitFrames/FluxUnitFrames_Shared.lua#L7029) |
| `UF.LayoutNameStripIcon` | [L7035](../../UnitFrames/FluxUnitFrames_Shared.lua#L7035) |
| `UF.SetNameStripIconFrameLevel` | [L7048](../../UnitFrames/FluxUnitFrames_Shared.lua#L7048) |
| `UF.UpdateRaidMarker` | [L7428](../../UnitFrames/FluxUnitFrames_Shared.lua#L7428) |
| `UF.LayoutRaidMarker` | [L7444](../../UnitFrames/FluxUnitFrames_Shared.lua#L7444) |
| `UF.LayoutOuterBorderGeometry` | [L7484](../../UnitFrames/FluxUnitFrames_Shared.lua#L7484) |
| `UF.LayoutUnitName` | [L7522](../../UnitFrames/FluxUnitFrames_Shared.lua#L7522) |
| `UF.UpdateOuterBorder` | [L7558](../../UnitFrames/FluxUnitFrames_Shared.lua#L7558) |
| `UF.PaintIndividualPreviewValues` | [L8074](../../UnitFrames/FluxUnitFrames_Shared.lua#L8074) |
| `UF.PaintIndividualPreview` | [L8112](../../UnitFrames/FluxUnitFrames_Shared.lua#L8112) |
| `UF.UpdateAdditionalPower` | [L8247](../../UnitFrames/FluxUnitFrames_Shared.lua#L8247) |
| `UF.CreateAdditionalPowerBar` | [L8400](../../UnitFrames/FluxUnitFrames_Shared.lua#L8400) |
| `UF.GetThreatBarPosition` | [L8585](../../UnitFrames/FluxUnitFrames_Shared.lua#L8585) |
| `UF.CreateThreatBar` | [L8878](../../UnitFrames/FluxUnitFrames_Shared.lua#L8878) |
| `UF.LayoutThreatBar` | [L8946](../../UnitFrames/FluxUnitFrames_Shared.lua#L8946) |
| `UF.UpdateThreatBar` | [L9078](../../UnitFrames/FluxUnitFrames_Shared.lua#L9078) |
| `UF.UpdateFrameVisualElements` | [L9282](../../UnitFrames/FluxUnitFrames_Shared.lua#L9282) |
| `UF.UpdateFramePartitionSeparators` | [L9378](../../UnitFrames/FluxUnitFrames_Shared.lua#L9378) |
| `UF.GetFluxStylePartitionHealthHeight` | [L9425](../../UnitFrames/FluxUnitFrames_Shared.lua#L9425) |
| `UF.UpdateFramePartition` | [L9439](../../UnitFrames/FluxUnitFrames_Shared.lua#L9439) |
| `UF.QueueRosterChrome` | [L9735](../../UnitFrames/FluxUnitFrames_Shared.lua#L9735) |
| `UF.ApplyEmulatedHorizontalSqueezeForFrame` | [L10113](../../UnitFrames/FluxUnitFrames_Shared.lua#L10113) |
| `UF.UpdateAllEmulatedHorizontalSqueeze` | [L10117](../../UnitFrames/FluxUnitFrames_Shared.lua#L10117) |
| `FluxUnitFrames_UpdateAllEmulatedHorizontalSqueeze` | [L10129](../../UnitFrames/FluxUnitFrames_Shared.lua#L10129) |
| `UF.RegisterEmulatedHorizontalSqueeze` | [L10133](../../UnitFrames/FluxUnitFrames_Shared.lua#L10133) |
| `UF.RegisterBaseFrameEvents` | [L10182](../../UnitFrames/FluxUnitFrames_Shared.lua#L10182) |
| `UF.CreateBaseFrame` | [L10292](../../UnitFrames/FluxUnitFrames_Shared.lua#L10292) |
| `UF.RefreshSelfDisplayNames` | [L10477](../../UnitFrames/FluxUnitFrames_Shared.lua#L10477) |
| `FluxUnitFrames_RefreshAppearanceChrome` | [L10499](../../UnitFrames/FluxUnitFrames_Shared.lua#L10499) |

### UnitFrames/FluxUnitFrames_Target.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `frame:UpdateFluxTargetPlaceholderVisibility` | [L291](../../UnitFrames/FluxUnitFrames_Target.lua#L291) |
| `FluxUnitFrames_RefreshTargetAndTotTogether` | [L342](../../UnitFrames/FluxUnitFrames_Target.lua#L342) |
| `FluxUnitFrames_ApplyRuntimeTarget` | [L413](../../UnitFrames/FluxUnitFrames_Target.lua#L413) |

### UnitFrames/FluxUnitFrames_TargetOfTarget.lua

Owner: [14-unit-frames.md](../14-unit-frames.md).

| Declaration | Source |
|---|---|
| `FluxUnitFrames_RestoreBlizzardTotDefaultParent` | [L287](../../UnitFrames/FluxUnitFrames_TargetOfTarget.lua#L287) |
| `FluxUnitFrames_ApplyRuntimeToT` | [L299](../../UnitFrames/FluxUnitFrames_TargetOfTarget.lua#L299) |

### WindowMover/Catalog.lua

Owner: [28-window-mover.md](../28-window-mover.md).

| Declaration | Source |
|---|---|
| `WindowMover.IsBlacklisted` | [L263](../../WindowMover/Catalog.lua#L263) |
| `WindowMover.ShouldSkip` | [L285](../../WindowMover/Catalog.lua#L285) |
| `WindowMover.Catalog` | [L318](../../WindowMover/Catalog.lua#L318) |

### WindowMover/Engine.lua

Owner: [28-window-mover.md](../28-window-mover.md).

| Declaration | Source |
|---|---|
| `WindowMover.Settings` | [L156](../../WindowMover/Engine.lua#L156) |
| `WindowMover.Apply` | [L321](../../WindowMover/Engine.lua#L321) |
| `WindowMover._OnProxyUpdate` | [L499](../../WindowMover/Engine.lua#L499) |
| `WindowMover.ResetFrame` | [L644](../../WindowMover/Engine.lua#L644) |
| `WindowMover.ResetAll` | [L661](../../WindowMover/Engine.lua#L661) |
| `WindowMover.SetLocked` | [L673](../../WindowMover/Engine.lua#L673) |
| `WindowMover.IsLocked` | [L680](../../WindowMover/Engine.lua#L680) |
| `WindowMover.Attach` | [L842](../../WindowMover/Engine.lua#L842) |
| `WindowMover.Scan` | [L936](../../WindowMover/Engine.lua#L936) |
| `WindowMover.Refresh` | [L964](../../WindowMover/Engine.lua#L964) |
| `WindowMover.Start` | [L981](../../WindowMover/Engine.lua#L981) |
| `WindowMover.AttachedCount` | [L1010](../../WindowMover/Engine.lua#L1010) |
| `WindowMover.Smoke` | [L1020](../../WindowMover/Engine.lua#L1020) |

### WindowMover/Init.lua

Owner: [28-window-mover.md](../28-window-mover.md).

| Declaration | Source |
|---|---|
| `WindowMover.SetEnabled` | [L14](../../WindowMover/Init.lua#L14) |

### WindowMover/Resolve.lua

Owner: [28-window-mover.md](../28-window-mover.md).

| Declaration | Source |
|---|---|
| `WindowMover.IsFrame` | [L21](../../WindowMover/Resolve.lua#L21) |
| `WindowMover.Resolve` | [L25](../../WindowMover/Resolve.lua#L25) |
| `WindowMover.FindDragHandles` | [L79](../../WindowMover/Resolve.lua#L79) |
