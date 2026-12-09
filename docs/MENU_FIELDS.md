<!-- Made by tools/menu_fields.py from engine/**/*.asm and text/menutext/ on 2026-12-08; do not edit. -->

# Menu text fields

Every call of a menu text drawer outside the debug menu, read by `tools/menu_fields.py` (how it reads the code, and the kinds, are in its docstring; the design they feed is [MENU_TEXT_DESIGN.md](MENU_TEXT_DESIGN.md)). Position is row, column (hex) in the tilemap the drawer writes; "JP" is the width in tiles of the Japanese; "EN est." is 2 rows x ceil(1.5 x JP) tiles.

## By file

| File | Fields | fixed | chosen | variable | computed | EN est. tiles (chosen + variable) |
|---|---|---|---|---|---|---|
| `arena/arena.asm` | 9 | 5 | 0 | 4 | 0 | 90 |
| `castle/augury.asm` | 1 | 0 | 1 | 0 | 0 | 18 |
| `castle/castle_screen.asm` | 1 | 0 | 0 | 1 | 0 | 22 |
| `castle/courtyard.asm` | 12 | 5 | 5 | 2 | 0 | 88 |
| `castle/depot.asm` | 1 | 1 | 0 | 0 | 0 | 0 |
| `castle/lists.asm` | 22 | 13 | 5 | 4 | 0 | 294 |
| `castle/shop.asm` | 2 | 2 | 0 | 0 | 0 | 0 |
| `localization/vwf_label_runs.asm` | 2 | 0 | 0 | 0 | 2 | 0 |
| `localization/vwf_menu_text.asm` | 81 | 0 | 0 | 2 | 79 | 44 |
| `map/minimap.asm` | 3 | 0 | 2 | 1 | 0 | 22 |
| `map/phase_banner.asm` | 2 | 1 | 0 | 1 | 0 | 22 |
| `map/popups.asm` | 3 | 1 | 0 | 2 | 0 | 44 |
| `map/windows.asm` | 3 | 0 | 0 | 3 | 0 | 62 |
| `menus/battle_forecast.asm` | 8 | 8 | 0 | 0 | 0 | 0 |
| `menus/data_window.asm` | 22 | 15 | 2 | 5 | 0 | 160 |
| `menus/inventory_full.asm` | 10 | 6 | 2 | 2 | 0 | 122 |
| `menus/item_list.asm` | 3 | 3 | 0 | 0 | 0 | 0 |
| `menus/item_window.asm` | 11 | 6 | 0 | 5 | 0 | 258 |
| `menus/main_map_menu.asm` | 3 | 3 | 0 | 0 | 0 | 0 |
| `menus/map_menu/options.asm` | 6 | 0 | 1 | 5 | 0 | 140 |
| `menus/map_menu/text_boxes.asm` | 2 | 0 | 1 | 1 | 0 | 34 |
| `menus/options_menu.asm` | 29 | 13 | 16 | 0 | 0 | 294 |
| `menus/revive_screen.asm` | 10 | 2 | 6 | 2 | 0 | 166 |
| `menus/skill_window.asm` | 23 | 18 | 2 | 3 | 0 | 172 |
| `menus/status_screen/item_details.asm` | 8 | 5 | 0 | 3 | 0 | 214 |
| `menus/status_screen/skills.asm` | 3 | 1 | 2 | 0 | 0 | 106 |
| `menus/status_screen/stat_page.asm` | 50 | 41 | 2 | 6 | 1 | 158 |
| `menus/unit_menu.asm` | 6 | 4 | 2 | 0 | 0 | 20 |
| `menus/unit_window/open.asm` | 1 | 0 | 0 | 1 | 0 | 22 |
| `menus/unit_window/pages.asm` | 8 | 6 | 0 | 2 | 0 | 46 |
| `menus/unit_window/sorting.asm` | 1 | 1 | 0 | 0 | 0 | 0 |
| **all** | 346 | 160 | 49 | 55 | 82 | |

The tile estimate counts each call once; a list draws its row field once per row, so a list file's real need is its row fields times its visible rows ([MENU_TEXT_DESIGN.md](MENU_TEXT_DESIGN.md) has the measured totals per screen).

## Fields

| File | Line | Routine | Drawer | Position | Kind | Text | JP | EN est. |
|---|---|---|---|---|---|---|---|---|
| `arena/arena.asm` | 348 | `rsArenaMenuStepFightOrQuit` | Menu | computed | fixed | `aArenaFightQuitText` "たたかう　　　やめる　　　　　　　　　　　" | 10 | 30 |
| `arena/arena.asm` | 697 | `rsArenaMenuStepLeaveContinueWeapon` | Menu | computed | fixed | `aArenaLeaveContinueChangeWeaponText` "りだつ　　　けいぞく　　　ぶきもちかえ" | 19 | 58 |
| `arena/arena.asm` | 1451 | `rsDrawArenaOpponent` | Menu | 0A, 0D | fixed | `aArenaEnemyText` "ＥＮＥＭＹ" | 5 | 16 |
| `arena/arena.asm` | 1463 | `rsDrawArenaOpponent` | Menu | 0C, 0E | variable | CharacterNames (`rlGetCharacterNamePointer`) | 7 | 22 |
| `arena/arena.asm` | 1476 | `rsDrawArenaOpponent` | Menu | 0E, 0E | variable | ClassNames (`rlGetClassNamePointer`) | 8 | 24 |
| `arena/arena.asm` | 1488 | `rsDrawArenaOpponent` | Menu | 10, 0E | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `arena/arena.asm` | 1502 | `rsDrawArenaOpponent` | Menu | 12, 0E | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `arena/arena.asm` | 1518 | `rsDrawArenaOpponent` | Menu | 16, 0E | fixed | `aArenaBToQuitText` "☆Ｂボタンでちゅうしできます" | 14 | 42 |
| `arena/arena.asm` | 1531 | `rsDrawArenaOpponent` | Menu | 0E, 17 | fixed | `aArenaLevelText` "ＬＶ" | 2 | 6 |
| `castle/augury.asm` | 178 | `rsDrawAuguryTopics` | Menu | computed | chosen | augury topic texts (`aAuguryTopicTextHandlers`) | 6 | 18 |
| `castle/castle_screen.asm` | 805 | `rlSetupCastleTownDisplay` | Menu | 01, 0C | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `castle/courtyard.asm` | 487 | `rlCastleDrawInfoLine` | Menu | 01, 04 | fixed | `aCastleInfoLineBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 518 | `rlCastleDrawInfoLine` | Menu | 01, 08 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `castle/courtyard.asm` | 534 | `rlCastleDrawInfoLine` | Menu | 01, 10 | fixed | `aCastleInfoLineHPText` "ＨＰ" | 2 | 6 |
| `castle/courtyard.asm` | 544 | `rlCastleDrawInfoLine` | Menu | 01, 15 | fixed | `aCastleInfoLineSlashText` "／" | 1 | 4 |
| `castle/courtyard.asm` | 566 | `rlCastleDrawInfoLine` | Menu | 01, 0C | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `castle/courtyard.asm` | 591 | `rlCastleDrawInfoLine` | Menu | 01, 0E | chosen | one of 7 in `aConditionNamePointers` | 5 | 16 |
| `castle/courtyard.asm` | 605 | `rlCastleDrawInfoLine` | Menu | computed | fixed | `aCastleInfoLineTurnsLeftText` "のこり" | 3 | 10 |
| `castle/courtyard.asm` | 983 | `rsCastleDrawUnitCommandName` | Menu | 19, 03 | chosen | set by one of `aCastleUnitCommandNameHandlers` | 9 | 28 |
| `castle/courtyard.asm` | 2358 | `rsCastleUnitCommandStaff` | Menu | 19, 03 | chosen | `aCastleStaffBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 2439 | `rsCastleUnitCommandDance` | Menu | 19, 03 | chosen | `aCastleDanceBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 2511 | `rsCastleUnitCommandGive` | Menu | 19, 03 | chosen | `aCastleGiveBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 3065 | `rlCastleBlankMissingFacilities` | Menu | 00, 0A | fixed | `aCastleTownFacilityBlankText` "　　　　　　　　" | 0 |  |
| `castle/depot.asm` | 393 | `rsDepotChooseOption` | Menu | computed | fixed | `aDepotOptionsText` "あずける　　ひきだす　　　　　　　　　　　" | 10 | 30 |
| `castle/lists.asm` | 462 | `rsDrawItemDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `castle/lists.asm` | 547 | `rsDrawItemDescription` | Menu | 16, 00 | chosen | `aItemDescriptionBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 894 | `rsDrawCastleUnitMoney` | Menu | 19, 02 | fixed | `aCastleMoneyGText` "Ｇ" | 1 | 4 |
| `castle/lists.asm` | 1502 | `rsDrawStockItemDetails` | Menu | 0A, 00 | chosen | `aStockItemDetailsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 1611 | `rsDrawWeaponStats` | Menu | 14, 00 | fixed | `aWeaponStatsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 1621 | `rsDrawWeaponStats` | Menu | 16, 00 | chosen | `aWeaponStatsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 1635 | `rsDrawWeaponStats` | Menu | 15, 01 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `castle/lists.asm` | 1650 | `rsDrawWeaponStats` | Menu | 10, 07 | fixed | `aWeaponStatsDashText` "ー" | 1 | 4 |
| `castle/lists.asm` | 1823 | `rlDrawInventoryItemDetails` | Menu | 0A, 00 | chosen | `aInventoryItemDetailsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2171 | `rsDrawStockList` | Menu | computed | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2210 | `rsDrawStockListRowName` | Menu | computed | fixed | `aStockListRowNameBlankText` "　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2226 | `rsDrawStockListRowName` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `castle/lists.asm` | 2383 | `rsDrawStockListRowDurability` | Menu | computed | fixed | `aStockListRowDurabilityBlankText` "　　　" | 0 |  |
| `castle/lists.asm` | 2475 | `rsDrawInventoryWithSellPrices` | Menu | 00, 07 | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2508 | `rsDrawInventoryRowName` | Menu | computed | fixed | `aInventoryRowNameBlankText` "　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2527 | `rsDrawInventoryRowName` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `castle/lists.asm` | 2613 | `rsDrawInventoryRowSellPrice` | Menu | computed | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2669 | `rsDrawInventoryRowDurability` | Menu | computed | fixed | `aInventoryRowDurabilityBlankText` "　　　" | 0 |  |
| `castle/lists.asm` | 2758 | `rsDrawInventoryWithRepairCosts` | Menu | 00, 07 | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2845 | `rsClearCastleList` | Menu | 00, 07 | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 3603 | `rsDrawYesNo` | Menu | computed | fixed | `aCastleYesNoText` "　はい　　　いいえ　　　　　　　　　　" | 9 | 28 |
| `castle/lists.asm` | 3637 | `rsDrawArenaChoice` | Menu | computed | chosen | arena choice texts | 19 | 58 |
| `castle/shop.asm` | 847 | `rsShopChooseOption` | Menu | computed | fixed | `aItemShopOptionsText` "かう　　　もちもの" | 9 | 28 |
| `castle/shop.asm` | 1019 | `rsSecondhandShopChooseOption` | Menu | computed | fixed | `aSecondhandShopOptionsText` "うる　　　かう" | 7 | 22 |
| `localization/vwf_label_runs.asm` | 261 | `rsVWFDrawLabelRun` | Menu | computed | computed | from `#`aVWFItemWindowItemHeaderText` |  |  |
| `localization/vwf_label_runs.asm` | 536 | `rsVWFUnitListDrawHeadings` | Menu | computed | computed | from `#`aVWFUnitListHeadingEquipText` |  |  |
| `localization/vwf_menu_text.asm` | 150 | `rlVWFDrawUnitListName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 177 | `rlVWFDrawUnitListClass` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 205 | `rlVWFDrawUnitListWeapon` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 701 | `rlVWFDrawMapUnitName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 718 | `rlVWFDrawMapTerrainName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 812 | `rlVWFDrawMapOverlayLine` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 829 | `rlVWFDrawMapOverlayTwoLines` | TwoMapMenus | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 936 | `rlVWFDrawStatusName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 953 | `rlVWFDrawStatusClass` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 976 | `rlVWFDrawStatusInventoryItem` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 994 | `rlVWFDrawStatusCommander` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1012 | `rlVWFDrawStatusLoverOrFaction` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1030 | `rlVWFDrawStatusTalkPartner` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1047 | `rlVWFDrawStatusCondition` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1086 | `rlVWFDrawStatusDetailName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1103 | `rlVWFDrawStatusDesc` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1150 | `rlVWFDrawStatusSummaryLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1164 | `rlVWFDrawStatusSummaryLabel` | Menu | computed | computed | from `lR18` |  |  |
| `localization/vwf_menu_text.asm` | 1276 | `rsVWFDrawStatusLabelWithEnd` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1397 | `rlVWFDrawInventoryFullItem` | MapMenu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1414 | `rlVWFDrawInventoryReceivedItem` | MapMenu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1675 | `rlVWFDrawDataChapterGoal` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1703 | `rlVWFDrawDataArmy` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1731 | `rlVWFDrawDataLeader` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1759 | `rlVWFDrawDataRelation` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1776 | `rlVWFDrawDataDetailFaction` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1793 | `rlVWFDrawDataDetailCastle` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1810 | `rlVWFDrawDataDetailLeader` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1856 | `rlVWFDrawDataChapterTitle` | Menu | computed | computed | from `aVWFDataChapterTitleTexts,x` |  |  |
| `localization/vwf_menu_text.asm` | 1870 | `rlVWFDrawDataChapterTitle` | Menu | computed | computed | from `lR18` |  |  |
| `localization/vwf_menu_text.asm` | 1927 | `rlVWFDrawDataTurnLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1949 | `rlVWFDrawDataArmyLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1964 | `rlVWFDrawDataArmyLabel` | Menu | computed | computed | from `lR18` |  |  |
| `localization/vwf_menu_text.asm` | 1981 | `rlVWFDrawDataLeaderLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 1998 | `rlVWFDrawDataRelationLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2015 | `rlVWFDrawDataUnitsLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2032 | `rlVWFDrawDataDetailCastleLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2049 | `rlVWFDrawDataDetailLeaderLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2066 | `rlVWFDrawDataDetailEmpty` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2085 | `rlVWFDrawSkillName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2102 | `rlVWFDrawSkillDesc` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2130 | `rlVWFDrawSkillHolderFirst12` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2161 | `rlVWFDrawSkillRow` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2182 | `rlVWFDrawSkillRow` | Menu | computed | computed | from `lR18` |  |  |
| `localization/vwf_menu_text.asm` | 2222 | `rlVWFDrawSkillNoHolders` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2250 | `rlVWFDrawSkillHolderAll` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2281 | `rlVWFDrawReviveName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2310 | `rlVWFDrawReviveConfirmName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2325 | `rlVWFDrawReviveConfirmName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2376 | `rlVWFDrawReviveYesNo` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2553 | `rlVWFItemWindowCopyVisibleRows` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `localization/vwf_menu_text.asm` | 2602 | `rlVWFItemWindowCopyVisibleRows` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `localization/vwf_menu_text.asm` | 2692 | `rlVWFDrawItemInfoName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2711 | `rlVWFDrawItemInfoDesc` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2758 | `rlVWFDrawItemStatLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2777 | `rlVWFDrawItemNoItems` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2798 | `rlVWFDrawItemPressB` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2835 | `rlVWFDrawOptionsLabel` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2872 | `rlVWFDrawOptionsValue` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2891 | `rlVWFDrawOptionsChoice` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2910 | `rlVWFDrawOptionsHighlight` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2929 | `rlVWFDrawOptionsDesc` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2948 | `rlVWFDrawOptionsCaption` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2970 | `rlVWFDrawCastleTitle` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 2990 | `rlVWFDrawCastleInfoName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3009 | `rlVWFDrawCastleCondition` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3028 | `rlVWFDrawCastleCommand` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3058 | `rlVWFDrawCastleListRow` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3077 | `rlVWFDrawCastleDesc` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3094 | `rlVWFDrawCastleTurnsLeft` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3111 | `rlVWFDrawCastleOptionBar` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3129 | `rlVWFDrawArenaSubmenuBar` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3149 | `rlVWFDrawArenaBToQuit` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3166 | `rlVWFDrawUnitListSkillsSort` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3197 | `rlVWFDrawMapSubmenuLine` | MapMenu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3228 | `rlVWFDrawInventoryFullPromptLine` | MapMenu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3247 | `rlVWFDrawArenaOpponentName` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3266 | `rlVWFDrawArenaOpponentClass` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3285 | `rlVWFDrawArenaOpponentWeapon1` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3304 | `rlVWFDrawArenaOpponentWeapon2` | Menu | computed | computed | passed in |  |  |
| `localization/vwf_menu_text.asm` | 3337 | `rlVWFDrawMapMenuOption` | MapMenu | computed | computed | passed in |  |  |
| `map/minimap.asm` | 841 | `rsMinimapShowWarpCastle` | Menu | 04, 0D | chosen | `aMinimapBlankCastleNameText` "　　　　　　　　　" | 0 |  |
| `map/minimap.asm` | 849 | `rsMinimapShowWarpCastle` | Menu | 04, 0D | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `map/minimap.asm` | 1557 | `rlProcMinimapCloseLoadGraphics2` | Menu | 04, 0D | chosen | `aMinimapCloseBlankText` "　　　　　　　　　" | 0 |  |
| `map/phase_banner.asm` | 226 | `rlProcPhaseBannerDrawText` | Menu | computed | variable | FactionNames (`rlGetFactionSlotNamePointer`) | 7 | 22 |
| `map/phase_banner.asm` | 232 | `rlProcPhaseBannerDrawText` | Menu | computed | fixed | `aPhaseBannerPhaseText` "　ＰＨＡＳＥ" | 6 | 18 |
| `map/popups.asm` | 789 | `rlProcGoldPopUpInit` | MapMenu | computed | fixed | `aGoldPopUpText` "　ゴールドてにいれた！" | 11 | 34 |
| `map/popups.asm` | 997 | `rlProcSeizePopUpInit` | TwoMapMenus | 01, 02 | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `map/popups.asm` | 1245 | `rlProcItemPopUpInit` | TwoMapMenus | 01, 02 | variable | ItemNames (the item received, pointer at $000571) | 7 | 22 |
| `map/windows.asm` | 1020 | `rsDrawTerrainName` | Menu | computed | variable | TerrainNames (`rlGetTerrainNamePointer`) | 6 | 18 |
| `map/windows.asm` | 1059 | `rsDrawTerrainWindowCastle` | Menu | computed | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `map/windows.asm` | 1603 | `rsDrawUnitWindowContents` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/battle_forecast.asm` | 109 | `rlProcBattleForecastTargetSetUp` | MapMenu | 07, 02 | fixed | `aBattleForecastLevelText` "ＬＶ" | 2 | 6 |
| `menus/battle_forecast.asm` | 118 | `rlProcBattleForecastTargetSetUp` | MapMenu | 09, 01 | fixed | `aBattleForecastHPText` "ＨＰ" | 2 | 6 |
| `menus/battle_forecast.asm` | 128 | `rlProcBattleForecastTargetSetUp` | MapMenu | 09, 02 | fixed | `aBattleForecastHPText` "ＨＰ" | 2 | 6 |
| `menus/battle_forecast.asm` | 417 | `rlBattleForecastDrawTarget` | MapMenu | 01, 01 | fixed | `aBattleForecastBlankText` "　　　　　　　　" | 0 |  |
| `menus/battle_forecast.asm` | 423 | `rlBattleForecastDrawTarget` | MapMenu | 03, 01 | fixed | `aBattleForecastBlankText` "　　　　　　　　" | 0 |  |
| `menus/battle_forecast.asm` | 429 | `rlBattleForecastDrawTarget` | MapMenu | 05, 01 | fixed | `aBattleForecastBlankText` "　　　　　　　　" | 0 |  |
| `menus/battle_forecast.asm` | 471 | `rlBattleForecastDrawTarget` | MapMenu | 09, 06 | fixed | `aBattleForecastSlashText` "／" | 1 | 4 |
| `menus/battle_forecast.asm` | 495 | `rlBattleForecastDrawTarget` | MapMenu | 0B, 06 | fixed | `aBattleForecastDoubleDashText` "−−" | 2 | 6 |
| `menus/data_window.asm` | 333 | `rsDataWindowDrawText` | Menu | computed | fixed | `aDataWindowGoalText` "もくてき" | 4 | 12 |
| `menus/data_window.asm` | 353 | `rsDataWindowDrawText` | Menu | computed | chosen | one of 12 in `aDataWindowChapterGoals` | 11 | 34 |
| `menus/data_window.asm` | 365 | `rsDataWindowDrawText` | Menu | computed | fixed | `aDataWindowTurnText` "ターンすう" | 5 | 16 |
| `menus/data_window.asm` | 395 | `rsDataWindowDrawText` | Menu | computed | fixed | `aDataWindowTurnSuffixText` "ターンめ" | 4 | 12 |
| `menus/data_window.asm` | 498 | `rsDataWindowDrawArmyNames` | Menu | computed | fixed | `aDataWindowArmyText` "せいりょく" | 5 | 16 |
| `menus/data_window.asm` | 525 | `rsDataWindowDrawArmyNames` | Menu | computed | variable | FactionNames (`rlGetFactionSlotNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1358 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowLeaderText` "リーダー" | 4 | 12 |
| `menus/data_window.asm` | 1369 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowRelationText` "かんけい" | 4 | 12 |
| `menus/data_window.asm` | 1384 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowUnitsText` "ユニット" | 4 | 12 |
| `menus/data_window.asm` | 1412 | `rlDataWindowDrawListColumns` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1444 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowNoLeaderText` "ーーーーーー" | 6 | 18 |
| `menus/data_window.asm` | 1479 | `rlDataWindowDrawListColumns` | Menu | computed | chosen | one of 4 in `aDataWindowRelationNames` | 5 | 16 |
| `menus/data_window.asm` | 1587 | `rlDataWindowDrawDetails` | Menu | computed | variable | FactionNames (`rlGetFactionSlotNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1599 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowCastleText` "ほん城" | 3 | 10 |
| `menus/data_window.asm` | 1628 | `rlDataWindowDrawDetails` | Menu | computed | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `menus/data_window.asm` | 1651 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowNoUnitsText` "この軍にはひとりもいません" | 13 | 40 |
| `menus/data_window.asm` | 1665 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowNoLeaderUnitText` "この軍にリーダーはいません" | 13 | 40 |
| `menus/data_window.asm` | 1679 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowLeaderUnitText` "リーダーユニット" | 8 | 24 |
| `menus/data_window.asm` | 1695 | `rlDataWindowDrawDetails` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1704 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowLevelText` "ＬＶ" | 2 | 6 |
| `menus/data_window.asm` | 1717 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowHPText` "ＨＰ　　　／" | 6 | 18 |
| `menus/data_window.asm` | 1737 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowAttackText` "ＡＴＣ" | 3 | 10 |
| `menus/inventory_full.asm` | 843 | `rsInventoryFullMenuDrawItems` | MapMenu | computed | fixed | `aInventoryFullMenuEquippedText` "Ｅ" | 1 | 4 |
| `menus/inventory_full.asm` | 857 | `rsInventoryFullMenuDrawItems` | MapMenu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/inventory_full.asm` | 1037 | `rlProcInventoryFullConfirmInit` | MapMenu | 01, 01 | chosen | `aInventoryFullConfirmText` "このアイテムをあずけますか？" | 14 | 42 |
| `menus/inventory_full.asm` | 1047 | `rlProcInventoryFullConfirmInit` | MapMenu | 03, 03 | fixed | `aInventoryFullConfirmYesText` "はい" | 2 | 6 |
| `menus/inventory_full.asm` | 1057 | `rlProcInventoryFullConfirmInit` | MapMenu | 03, 08 | fixed | `aInventoryFullConfirmNoText` "いいえ" | 3 | 10 |
| `menus/inventory_full.asm` | 1235 | `rlProcInventoryFullMessageInit` | MapMenu | 01, 01 | chosen | `aInventoryFullMessageText1` "もちものが　いっぱいです" | 12 | 36 |
| `menus/inventory_full.asm` | 1245 | `rlProcInventoryFullMessageInit` | MapMenu | 03, 01 | fixed | `aInventoryFullMessageText2` "あずけるアイテムをえらん" | 12 | 36 |
| `menus/inventory_full.asm` | 1255 | `rlProcInventoryFullMessageInit` | MapMenu | 05, 01 | fixed | `aInventoryFullMessageText3` "でください" | 5 | 16 |
| `menus/inventory_full.asm` | 1413 | `rlProcInventoryItemWindowInit` | MapMenu | 01, 0C | fixed | `aInventoryItemWindowEquippedText` "Ｅ" | 1 | 4 |
| `menus/inventory_full.asm` | 1424 | `rlProcInventoryItemWindowInit` | MapMenu | 01, 04 | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/item_list.asm` | 1330 | `rsDrawStatChangeArrow` | MapMenu | computed | fixed | `aItemListDownArrowText` "↓" | 1 | 4 |
| `menus/item_list.asm` | 1339 | `rsDrawStatChangeArrow` | MapMenu | computed | fixed | `aItemListUpArrowText` "↑" | 1 | 4 |
| `menus/item_list.asm` | 1348 | `rsDrawStatChangeArrow` | MapMenu | computed | fixed | `aItemListBlankArrowText` "　" | 0 |  |
| `menus/item_window.asm` | 295 | `rsItemWindowDrawHeader` | Menu | 0A, 02 | fixed | `aItemWindowNoItemsText` "わが軍のアイテムはありません" | 14 | 42 |
| `menus/item_window.asm` | 305 | `rsItemWindowDrawHeader` | Menu | 0D, 03 | fixed | `aItemWindowPressBText` "Ｂボタンをおしてください" | 12 | 36 |
| `menus/item_window.asm` | 1512 | `rlItemWindowDrawItemInfo` | Menu | 07, 15 | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/item_window.asm` | 1565 | `rlItemWindowDrawItemInfo` | Menu | 0B, 14 | fixed | `aItemWindowHitLabelText` "めいちゅう" | 5 | 16 |
| `menus/item_window.asm` | 1575 | `rlItemWindowDrawItemInfo` | Menu | 0D, 15 | fixed | `aItemWindowMightLabelText` "いりょく" | 4 | 12 |
| `menus/item_window.asm` | 1585 | `rlItemWindowDrawItemInfo` | Menu | 0F, 15 | fixed | `aItemWindowRangeLabelText` "しゃてい" | 4 | 12 |
| `menus/item_window.asm` | 1595 | `rlItemWindowDrawItemInfo` | Menu | 11, 16 | fixed | `aItemWindowWeightLabelText` "おもさ" | 3 | 10 |
| `menus/item_window.asm` | 2607 | `rlItemWindowDrawList` | Menu | 25, 80 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/item_window.asm` | 2638 | `rlItemWindowDrawList` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/item_window.asm` | 2764 | `rsItemWindowDrawItemDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/item_window.asm` | 2872 | `rsItemWindowDrawItemDescription2` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/main_map_menu.asm` | 65 | `rlProcSavePromptInit` | MapMenu | 01, 02 | fixed | `aSavePromptText` "セーブ　しますか？" | 9 | 28 |
| `menus/main_map_menu.asm` | 75 | `rlProcSavePromptInit` | MapMenu | 03, 03 | fixed | `aSavePromptYesText` "はい" | 2 | 6 |
| `menus/main_map_menu.asm` | 85 | `rlProcSavePromptInit` | MapMenu | 03, 08 | fixed | `aSavePromptNoText` "いいえ" | 3 | 10 |
| `menus/map_menu/options.asm` | 1207 | `rlDrawMenuOptions` | MapMenu | computed | chosen | the option names of the current list (unit menu, main map menu, ...) | 9 | 28 |
| `menus/map_menu/options.asm` | 1379 | `rlDrawSelectedUnitNameInMapMenu` | MapMenu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/map_menu/options.asm` | 1398 | `rlDrawSelectedUnitClassInMapMenu` | MapMenu | computed | variable | ClassNames (`rlGetSelectedUnitClassNamePointer`) | 8 | 24 |
| `menus/map_menu/options.asm` | 1428 | `rlDrawSelectedUnitFactionInMapMenu` | MapMenu | computed | variable | FactionNames (`rlGetSelectedUnitFactionNamePointer`) | 7 | 22 |
| `menus/map_menu/options.asm` | 1457 | `rlDrawItemNameInMapMenu` | MapMenu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/map_menu/options.asm` | 1487 | `rlDrawCastleNameInMapMenu` | MapMenu | computed | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `menus/map_menu/text_boxes.asm` | 309 | `rlProcMapTextBoxDraw` | TwoMapMenus | 01, 01 | chosen | map battle text box messages (`lMapBattleTextBoxText1`) | 11 | 34 |
| `menus/map_menu/text_boxes.asm` | 895 | `rlDrawItemDescription` | MapMenu | computed | variable | ItemDescriptions (8 characters a line, through $7E8BF6) |  |  |
| `menus/options_menu.asm` | 281 | `rsDrawOptionsMenuLabels` | Menu | 04, 04 | fixed | `aOptionsMenuAnimationLabel` "アニメせってい" | 7 | 22 |
| `menus/options_menu.asm` | 291 | `rsDrawOptionsMenuLabels` | Menu | 06, 04 | fixed | `aOptionsMenuTerrainWindowLabel` "ちけいウィンドウ" | 8 | 24 |
| `menus/options_menu.asm` | 301 | `rsDrawOptionsMenuLabels` | Menu | 08, 04 | fixed | `aOptionsMenuUnitWindowLabel` "ユニットウィンドウ" | 9 | 28 |
| `menus/options_menu.asm` | 311 | `rsDrawOptionsMenuLabels` | Menu | 0A, 04 | fixed | `aOptionsMenuMessageSpeedLabel` "メッセージスピード" | 9 | 28 |
| `menus/options_menu.asm` | 321 | `rsDrawOptionsMenuLabels` | Menu | 0C, 04 | fixed | `aOptionsMenuEnemySpeedLabel` "てきいどうスピード" | 9 | 28 |
| `menus/options_menu.asm` | 331 | `rsDrawOptionsMenuLabels` | Menu | 0E, 04 | fixed | `aOptionsMenuSoundSettingLabel` "サウンドせってい" | 8 | 24 |
| `menus/options_menu.asm` | 341 | `rsDrawOptionsMenuLabels` | Menu | 10, 04 | fixed | `aOptionsMenuAutoSaveLabel` "オートセーブ" | 6 | 18 |
| `menus/options_menu.asm` | 351 | `rsDrawOptionsMenuLabels` | Menu | 12, 04 | fixed | `aOptionsMenuAutoCursorLabel` "オートカーソル" | 7 | 22 |
| `menus/options_menu.asm` | 363 | `rsDrawOptionsMenuLabels` | Menu | 14, 04 | fixed | `aOptionsMenuCleverModeLabel` "てきのあたまのよさ" | 9 | 28 |
| `menus/options_menu.asm` | 1225 | `rlOptionsMenuDrawChoices` | Menu | 12, 15 | chosen | one of 9 in `aOptionsMenuChoiceLists` | 9 | 28 |
| `menus/options_menu.asm` | 1457 | `rsOptionsMenuHighlightAnimation3` | Menu | 14, 1C | fixed | `aOptionsMenuText3` "３" | 1 | 4 |
| `menus/options_menu.asm` | 1514 | `rsOptionsMenuHighlightOnOff` | Menu | 14, 15 | chosen | `aOptionsMenuOnText` "ＯＮ　　" | 2 | 6 |
| `menus/options_menu.asm` | 1641 | `rsOptionsMenuHighlightMessageSpeedText` | Menu | 14, 1D | chosen | `aOptionsMenuText5` "５" | 1 | 4 |
| `menus/options_menu.asm` | 1738 | `rsOptionsMenuHighlightEnemySpeedText` | Menu | 14, 1B | fixed | `aOptionsMenuFastText` "はやい" | 3 | 10 |
| `menus/options_menu.asm` | 1868 | `rsOptionsMenuHighlightSoundText` | Menu | 14, 1C | fixed | `aOptionsMenuText3` "３" | 1 | 4 |
| `menus/options_menu.asm` | 1995 | `rsOptionsMenuHighlightAutoSaveText` | Menu | 14, 1D | chosen | `aOptionsMenuText4` "４" | 1 | 4 |
| `menus/options_menu.asm` | 2073 | `rsOptionsMenuHighlightNormalAI` | Menu | 14, 15 | chosen | `aOptionsMenuNormalText` "ふつう　" | 3 | 10 |
| `menus/options_menu.asm` | 2096 | `rsOptionsMenuHighlightCleverAI` | Menu | 14, 1A | fixed | `aOptionsMenuCleverText` "かしこい" | 4 | 12 |
| `menus/options_menu.asm` | 2160 | `rlOptionsMenuDrawValues` | Menu | 04, 0E | chosen | one of 3 in `aOptionsMenuAnimationValues` | 3 | 10 |
| `menus/options_menu.asm` | 2176 | `rlOptionsMenuDrawValues` | Menu | 06, 0E | chosen | one of 2 in `aOptionsMenuOnOffValues` | 3 | 10 |
| `menus/options_menu.asm` | 2192 | `rlOptionsMenuDrawValues` | Menu | 08, 0E | chosen | one of 2 in `aOptionsMenuOnOffValues` | 3 | 10 |
| `menus/options_menu.asm` | 2208 | `rlOptionsMenuDrawValues` | Menu | 0A, 0E | chosen | one of 5 in `aOptionsMenuMessageSpeedValues` | 1 | 4 |
| `menus/options_menu.asm` | 2224 | `rlOptionsMenuDrawValues` | Menu | 0C, 0E | chosen | one of 2 in `aOptionsMenuEnemySpeedValues` | 3 | 10 |
| `menus/options_menu.asm` | 2240 | `rlOptionsMenuDrawValues` | Menu | 0E, 0E | chosen | one of 3 in `aOptionsMenuSoundValues` | 4 | 12 |
| `menus/options_menu.asm` | 2256 | `rlOptionsMenuDrawValues` | Menu | 10, 0E | chosen | one of 5 in `aOptionsMenuAutoSaveValues` | 4 | 12 |
| `menus/options_menu.asm` | 2272 | `rlOptionsMenuDrawValues` | Menu | 12, 0E | chosen | one of 2 in `aOptionsMenuAutoCursorValues` | 3 | 10 |
| `menus/options_menu.asm` | 2290 | `rlOptionsMenuDrawValues` | Menu | 14, 0E | chosen | one of 2 in `aOptionsMenuEnemyAIValues` | 4 | 12 |
| `menus/options_menu.asm` | 2488 | `rlOptionsMenuDrawDescription` | Menu | 00, 00 | chosen | one of 9 in `aOptionsMenuDescriptionPointers` | 41 | 124 |
| `menus/options_menu.asm` | 2573 | `rlOptionsMenuDrawDescription` | Menu | 12, 15 | chosen | one of 9 in `aOptionsMenuChoiceCaptions` | 9 | 28 |
| `menus/revive_screen.asm` | 330 | `rsReviveScreenDrawNames` | Menu | 02, 03 | chosen | `aReviveScreenWhomText` "だれをいきかえらせますか" | 12 | 36 |
| `menus/revive_screen.asm` | 349 | `rsReviveScreenDrawNames` | Menu | 00, 00 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/revive_screen.asm` | 422 | `rsReviveScreenDrawNobodyDead` | Menu | 02, 03 | chosen | `aReviveScreenNobodyText` "だれもしんでません" | 9 | 28 |
| `menus/revive_screen.asm` | 835 | `rsReviveScreenChooseUnit` | Menu | 02, 03 | chosen | `aReviveMenuBlankLine` "　　　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `menus/revive_screen.asm` | 851 | `rsReviveScreenChooseUnit` | Menu | 02, 03 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/revive_screen.asm` | 870 | `rsReviveScreenChooseUnit` | Menu | computed | fixed | `aReviveMenuReviveThemText` "をいきかえらせますか" | 10 | 30 |
| `menus/revive_screen.asm` | 884 | `rsReviveScreenChooseUnit` | Menu | 02, 03 | chosen | `aReviveMenuConfirmText` "よろしいですか" | 7 | 22 |
| `menus/revive_screen.asm` | 896 | `rsReviveScreenChooseUnit` | Menu | 02, 15 | fixed | `aReviveMenuYesNoText` "はい　　　いいえ" | 8 | 24 |
| `menus/revive_screen.asm` | 1123 | `rsReviveScreenConfirm` | Menu | 02, 03 | chosen | `aReviveMenuBlankLine2` "　　　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `menus/revive_screen.asm` | 1130 | `rsReviveScreenConfirm` | Menu | 02, 03 | chosen | `aReviveMenuWhomText` "だれをいきかえらせますか" | 12 | 36 |
| `menus/skill_window.asm` | 362 | `rsSkillWindowDrawSkillList` | Menu | 00, 00 | fixed | `aSkillWindowPaviseRowText` "おおたて　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 372 | `rsSkillWindowDrawSkillList` | Menu | 02, 00 | fixed | `aSkillWindowWrathRowText` "いかり　　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 382 | `rsSkillWindowDrawSkillList` | Menu | 04, 00 | fixed | `aSkillWindowPursuitRowText` "ついげき　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 392 | `rsSkillWindowDrawSkillList` | Menu | 06, 00 | fixed | `aSkillWindowAdeptRowText` "れんぞく　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 402 | `rsSkillWindowDrawSkillList` | Menu | 08, 00 | fixed | `aSkillWindowStealRowText` "ぬすむ　　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 412 | `rsSkillWindowDrawSkillList` | Menu | 0A, 00 | fixed | `aSkillWindowDanceRowText` "おどる　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 422 | `rsSkillWindowDrawSkillList` | Menu | 0C, 00 | fixed | `aSkillWindowCharmRowText` "カリスマ　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 432 | `rsSkillWindowDrawSkillList` | Menu | 0E, 00 | fixed | `aSkillWindowNihilRowText` "みきり　　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 442 | `rsSkillWindowDrawSkillList` | Menu | 10, 00 | fixed | `aSkillWindowMiracleRowText` "いのり　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 452 | `rsSkillWindowDrawSkillList` | Menu | 12, 00 | fixed | `aSkillWindowCriticalRowText` "ひっさつ　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 462 | `rsSkillWindowDrawSkillList` | Menu | 14, 00 | fixed | `aSkillWindowVantageRowText` "まちぶせ　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 472 | `rsSkillWindowDrawSkillList` | Menu | 16, 00 | fixed | `aSkillWindowAccostRowText` "とつげき　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 482 | `rsSkillWindowDrawSkillList` | Menu | 18, 00 | fixed | `aSkillWindowAstraRowText` "りゅうせい剣　とくしゅ剣" | 12 | 36 |
| `menus/skill_window.asm` | 492 | `rsSkillWindowDrawSkillList` | Menu | 1A, 00 | fixed | `aSkillWindowLunaRowText` "げっこう剣　　とくしゅ剣" | 12 | 36 |
| `menus/skill_window.asm` | 502 | `rsSkillWindowDrawSkillList` | Menu | 1C, 00 | fixed | `aSkillWindowSolRowText` "たいよう剣　　とくしゅ剣" | 12 | 36 |
| `menus/skill_window.asm` | 512 | `rsSkillWindowDrawSkillList` | Menu | 1E, 00 | fixed | `aSkillWindowRenewalRowText` "ライブ　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 522 | `rsSkillWindowDrawSkillList` | Menu | 20, 00 | fixed | `aSkillWindowParagonRowText` "エリート　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 532 | `rsSkillWindowDrawSkillList` | Menu | 22, 00 | fixed | `aSkillWindowBargainRowText` "ねぎり　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 1298 | `rlSkillWindowDrawSkillName` | Menu | 04, 15 | chosen | one of 18 in `aSkillNameTextPointers` | 6 | 18 |
| `menus/skill_window.asm` | 1344 | `rlSkillWindowDrawSkillDescription` | Menu | 00, 00 | chosen | one of 18 in `aSkillDescriptionPointers` | 29 | 88 |
| `menus/skill_window.asm` | 1428 | `rlSkillWindowDrawHolderNames` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/skill_window.asm` | 1448 | `rlSkillWindowDrawHolderNames` | Menu | 13, 13 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/skill_window.asm` | 2106 | `rsSkillWindowDrawAllHolderNames` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/status_screen/item_details.asm` | 37 | `rlStatusScreenDrawItemDetails` | Menu | 0B, 04 | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/status_screen/item_details.asm` | 103 | `rlStatusScreenDrawItemDetails` | Menu | 0F, 03 | fixed | `aStatusScreenItemHitLabel` "めいちゅう" | 5 | 16 |
| `menus/status_screen/item_details.asm` | 113 | `rlStatusScreenDrawItemDetails` | Menu | 11, 04 | fixed | `aStatusScreenItemMightLabel` "いりょく" | 4 | 12 |
| `menus/status_screen/item_details.asm` | 123 | `rlStatusScreenDrawItemDetails` | Menu | 13, 04 | fixed | `aStatusScreenItemRangeLabel` "しゃてい" | 4 | 12 |
| `menus/status_screen/item_details.asm` | 133 | `rlStatusScreenDrawItemDetails` | Menu | 15, 05 | fixed | `aStatusScreenItemWeightLabel` "おもさ" | 3 | 10 |
| `menus/status_screen/item_details.asm` | 185 | `rlStatusScreenDrawItemDetails` | Menu | 11, 09 | fixed | `aStatusScreenNoMightText` "ーー" | 2 | 6 |
| `menus/status_screen/item_details.asm` | 608 | `rsStatusScreenDrawItemDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/status_screen/item_details.asm` | 722 | `rsStatusScreenDrawWeaponDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/status_screen/skills.asm` | 284 | `rsStatusScreenDrawSkillDescription` | Menu | 1D, 05 | chosen | one of 18 in `aSkillNameTextPointers` | 6 | 18 |
| `menus/status_screen/skills.asm` | 307 | `rsStatusScreenDrawSkillDescription` | Menu | 00, 00 | chosen | one of 18 in `aSkillDescriptionPointers` | 29 | 88 |
| `menus/status_screen/skills.asm` | 366 | `rsStatusScreenDrawSkillDescription` | Menu | 27, 04 | fixed | `aStatusScreenPersonalSkillText` "こじんスキル" | 6 | 18 |
| `menus/status_screen/stat_page.asm` | 30 | `rlStatusScreenDrawSummary` | Menu | 01, 02 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/status_screen/stat_page.asm` | 42 | `rlStatusScreenDrawSummary` | Menu | 03, 04 | variable | ClassNames (`rlGetSelectedUnitClassNamePointer`) | 8 | 24 |
| `menus/status_screen/stat_page.asm` | 107 | `rlStatusScreenDrawSummary` | Menu | 01, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 170 | `rlStatusScreenDrawSummary` | Menu | 01, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 172 | `rlStatusScreenDrawSummary` | Menu | 03, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 174 | `rlStatusScreenDrawSummary` | Menu | 05, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 205 | `rlStatusScreenDrawSummary` | Menu | 01, F4 | fixed | `aStatusScreenMinusSign` "ー" | 1 | 4 |
| `menus/status_screen/stat_page.asm` | 225 | `rlStatusScreenDrawSummary` | Menu | 05, 08 | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 412 | `rlStatusScreenDrawStatsAndInventory` | Menu | 00, 0C | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/status_screen/stat_page.asm` | 461 | `rlStatusScreenDrawStatsAndInventory` | Menu | computed | fixed | `aStatusScreenEquippedMark` "Ｅ" | 1 | 4 |
| `menus/status_screen/stat_page.asm` | 529 | `rlStatusScreenDrawPersonalData` | Menu | 1E, 08 | variable | CharacterNames (`rlGetCharacterNamePointer`) | 7 | 22 |
| `menus/status_screen/stat_page.asm` | 544 | `rlStatusScreenDrawPersonalData` | Menu | 1E, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 569 | `rlStatusScreenDrawPersonalData` | Menu | 20, 08 | variable | FactionNames (`rlGetSelectedUnitFactionNamePointer`) | 7 | 22 |
| `menus/status_screen/stat_page.asm` | 597 | `rlStatusScreenDrawPersonalData` | Menu | 20, 08 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/status_screen/stat_page.asm` | 647 | `rlStatusScreenDrawPersonalData` | Menu | 22, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 689 | `rlStatusScreenDrawPersonalData` | Menu | 2A, 08 | fixed | `aStatusScreenDeadText` "しぼう" | 3 | 10 |
| `menus/status_screen/stat_page.asm` | 717 | `rlStatusScreenDrawPersonalData` | Menu | 2A, 08 | computed | from `aVWFStatusConditionPointers,x` |  |  |
| `menus/status_screen/stat_page.asm` | 851 | `rlStatusScreenDrawPersonalData` | Menu | 22, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 857 | `rlStatusScreenDrawPersonalData` | Menu | 28, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 938 | `rlStatusScreenDrawSummaryLabels` | Menu | 05, 07 | fixed | `aStatusScreenHPBrackets` "（　　）" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 960 | `rlStatusScreenDrawSummaryLabels` | Menu | 07, 07 | fixed | `aStatusScreenSlash` "／" | 1 | 4 |
| `menus/status_screen/stat_page.asm` | 969 | `rlStatusScreenDrawSummaryLabels` | Menu | 01, 14 | fixed | `aStatusScreenAttackLabel` "こうげき" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 979 | `rlStatusScreenDrawSummaryLabels` | Menu | 03, 13 | fixed | `aStatusScreenHitLabel` "めいちゅう" | 5 | 16 |
| `menus/status_screen/stat_page.asm` | 989 | `rlStatusScreenDrawSummaryLabels` | Menu | 05, 14 | fixed | `aStatusScreenRangeLabel` "しゃてい" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 999 | `rlStatusScreenDrawSummaryLabels` | Menu | 07, 14 | fixed | `aStatusScreenAvoidLabel` "かいひち" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1109 | `rlStatusScreenDrawStatLabels` | Menu | 0D, 06 | fixed | `aStatusScreenStrengthLabel` "ちから" | 3 | 10 |
| `menus/status_screen/stat_page.asm` | 1119 | `rlStatusScreenDrawStatLabels` | Menu | 0F, 05 | fixed | `aStatusScreenMagicLabel` "まりょく" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1129 | `rlStatusScreenDrawStatLabels` | Menu | 11, 07 | fixed | `aStatusScreenSkillLabel` "わざ" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1139 | `rlStatusScreenDrawStatLabels` | Menu | 13, 05 | fixed | `aStatusScreenSpeedLabel` "すばやさ" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1149 | `rlStatusScreenDrawStatLabels` | Menu | 15, 04 | fixed | `aStatusScreenLuckLabel` "うんのよさ" | 5 | 16 |
| `menus/status_screen/stat_page.asm` | 1159 | `rlStatusScreenDrawStatLabels` | Menu | 17, 03 | fixed | `aStatusScreenDefenseLabel` "しゅびりょく" | 6 | 18 |
| `menus/status_screen/stat_page.asm` | 1169 | `rlStatusScreenDrawStatLabels` | Menu | 19, 02 | fixed | `aStatusScreenResistanceLabel` "まほうぼうぎょ" | 7 | 22 |
| `menus/status_screen/stat_page.asm` | 1311 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 1E, 03 | fixed | `aStatusScreenCommanderLabel` "しきかん" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1323 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 03 | chosen | `aStatusScreenArmyLabel` "しょぞく" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1337 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 03 | chosen | `aStatusScreenLoverLabel` "こいびと" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1349 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 22, 04 | fixed | `aStatusScreenTalkLabel` "かいわ" | 3 | 10 |
| `menus/status_screen/stat_page.asm` | 1359 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 24, 04 | fixed | `aStatusScreenMoveLabel` "いどう" | 3 | 10 |
| `menus/status_screen/stat_page.asm` | 1369 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 26, 02 | fixed | `aStatusScreenGoldLabel` "しょじきん" | 5 | 16 |
| `menus/status_screen/stat_page.asm` | 1379 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 28, 02 | fixed | `aStatusScreenArenaLevelLabel` "とうぎＬＶ" | 5 | 16 |
| `menus/status_screen/stat_page.asm` | 1389 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 2A, 02 | fixed | `aStatusScreenConditionLabel` "じょうたい" | 5 | 16 |
| `menus/status_screen/stat_page.asm` | 1399 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 1E, 12 | fixed | `aStatusScreenSwordLabel` "けん" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1409 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 12 | fixed | `aStatusScreenLanceLabel` "やり" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1419 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 22, 12 | fixed | `aStatusScreenAxeLabel` "おの" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1429 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 24, 12 | fixed | `aStatusScreenBowLabel` "ゆみ" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1439 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 26, 12 | fixed | `aStatusScreenStaffLabel` "つえ" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1449 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 1E, 19 | fixed | `aStatusScreenFireLabel` "ほのお" | 3 | 10 |
| `menus/status_screen/stat_page.asm` | 1459 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 19 | fixed | `aStatusScreenThunderLabel` "いかずち" | 4 | 12 |
| `menus/status_screen/stat_page.asm` | 1469 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 22, 19 | fixed | `aStatusScreenWindLabel` "かぜ" | 2 | 6 |
| `menus/status_screen/stat_page.asm` | 1479 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 24, 19 | fixed | `aStatusScreenLightLabel` "ひかり" | 3 | 10 |
| `menus/status_screen/stat_page.asm` | 1489 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 26, 19 | fixed | `aStatusScreenDarkLabel` "やみ" | 2 | 6 |
| `menus/unit_menu.asm` | 78 | `rlProcUnitAnimationMenuInit` | MapMenu | 01, 01 | fixed | `aUnitAnimationMenuTitle` "アニメせってい" | 7 | 22 |
| `menus/unit_menu.asm` | 88 | `rlProcUnitAnimationMenuInit` | MapMenu | 03, 02 | chosen | `aUnitAnimationMenuRealText` "リアル" | 3 | 10 |
| `menus/unit_menu.asm` | 98 | `rlProcUnitAnimationMenuInit` | MapMenu | 05, 02 | fixed | `aUnitAnimationMenuMapText` "マップ" | 3 | 10 |
| `menus/unit_menu.asm` | 108 | `rlProcUnitAnimationMenuInit` | MapMenu | 07, 02 | fixed | `aUnitAnimationMenuEveryoneText` "ぜんいん" | 4 | 12 |
| `menus/unit_menu.asm` | 380 | `rlProcAllUnitsAnimationMenuSetUp` | MapMenu | 01, 02 | fixed | `aAllUnitsAnimationMenuRealText` "リアル" | 3 | 10 |
| `menus/unit_menu.asm` | 390 | `rlProcAllUnitsAnimationMenuSetUp` | MapMenu | 03, 02 | chosen | `aAllUnitsAnimationMenuMapText` "マップ" | 3 | 10 |
| `menus/unit_window/open.asm` | 1139 | `rlUnitWindowDrawUnitNames` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/unit_window/pages.asm` | 321 | `rsUnitWindowDrawPage1` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/unit_window/pages.asm` | 338 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText6` "ーーーーーー" | 6 | 18 |
| `menus/unit_window/pages.asm` | 376 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText2` "ーー" | 2 | 6 |
| `menus/unit_window/pages.asm` | 412 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText3` "ーーー" | 3 | 10 |
| `menus/unit_window/pages.asm` | 452 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText1` "ー" | 1 | 4 |
| `menus/unit_window/pages.asm` | 804 | `rsUnitWindowDrawPage3` | Menu | computed | fixed | `aUnitWindowNoValueText4` "ーーーー" | 4 | 12 |
| `menus/unit_window/pages.asm` | 1263 | `rsUnitWindowDrawPage0` | Menu | computed | variable | ClassNames (`rlGetSelectedUnitClassNamePointer`) | 8 | 24 |
| `menus/unit_window/pages.asm` | 1343 | `rsUnitWindowDrawPage0` | Menu | computed | fixed | `aUnitWindowHPSlashText` "／" | 1 | 4 |
| `menus/unit_window/sorting.asm` | 1345 | `rsUnitWindowDrawSkillsSortLabel` | Menu | 00, 00 | fixed | `aUnitWindowSkillsSortLabelText` "スキル" | 3 | 10 |
