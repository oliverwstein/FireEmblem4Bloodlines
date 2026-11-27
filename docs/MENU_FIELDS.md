<!-- Made by tools/menu_fields.py from engine/**/*.asm and text/menutext/ on 2026-11-27; do not edit. -->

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
| `menus/map_menu.asm` | 8 | 0 | 2 | 6 | 0 | 174 |
| `menus/options_menu.asm` | 29 | 13 | 16 | 0 | 0 | 294 |
| `menus/revive_screen.asm` | 10 | 2 | 6 | 2 | 0 | 166 |
| `menus/skill_window.asm` | 23 | 18 | 2 | 3 | 0 | 172 |
| `menus/status_screen.asm` | 61 | 47 | 5 | 9 | 0 | 494 |
| `menus/unit_menu.asm` | 6 | 4 | 2 | 0 | 0 | 20 |
| `menus/unit_window.asm` | 10 | 7 | 0 | 3 | 0 | 68 |
| **all** | 263 | 160 | 50 | 53 | 0 | |

The tile estimate counts each call once; a list draws its row field once per row, so a list file's real need is its row fields times its visible rows ([MENU_TEXT_DESIGN.md](MENU_TEXT_DESIGN.md) has the measured totals per screen).

## Fields

| File | Line | Routine | Drawer | Position | Kind | Text | JP | EN est. |
|---|---|---|---|---|---|---|---|---|
| `arena/arena.asm` | 347 | `rsArenaMenuStepFightOrQuit` | Menu | computed | fixed | `aArenaFightQuitText` "たたかう　　　やめる　　　　　　　　　　　" | 10 | 30 |
| `arena/arena.asm` | 692 | `rsArenaMenuStepLeaveContinueWeapon` | Menu | computed | fixed | `aArenaLeaveContinueChangeWeaponText` "りだつ　　　けいぞく　　　ぶきもちかえ" | 19 | 58 |
| `arena/arena.asm` | 1443 | `rsDrawArenaOpponent` | Menu | 0A, 0D | fixed | `aArenaEnemyText` "ＥＮＥＭＹ" | 5 | 16 |
| `arena/arena.asm` | 1454 | `rsDrawArenaOpponent` | Menu | 0C, 0E | variable | CharacterNames (`rlGetCharacterNamePointer`) | 7 | 22 |
| `arena/arena.asm` | 1463 | `rsDrawArenaOpponent` | Menu | 0E, 0E | variable | ClassNames (`rlGetClassNamePointer`) | 8 | 24 |
| `arena/arena.asm` | 1471 | `rsDrawArenaOpponent` | Menu | 10, 0E | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `arena/arena.asm` | 1481 | `rsDrawArenaOpponent` | Menu | 12, 0E | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `arena/arena.asm` | 1493 | `rsDrawArenaOpponent` | Menu | 16, 0E | fixed | `aArenaBToQuitText` "☆Ｂボタンでちゅうしできます" | 14 | 42 |
| `arena/arena.asm` | 1503 | `rsDrawArenaOpponent` | Menu | 0E, 17 | fixed | `aArenaLevelText` "ＬＶ" | 2 | 6 |
| `castle/augury.asm` | 177 | `rsDrawAuguryTopics` | Menu | computed | chosen | augury topic texts (`aAuguryTopicTextHandlers`) | 6 | 18 |
| `castle/castle_screen.asm` | 804 | `rlSetupCastleTownDisplay` | Menu | 01, 0C | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `castle/courtyard.asm` | 487 | `rlCastleDrawInfoLine` | Menu | 01, 04 | fixed | `aCastleInfoLineBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 517 | `rlCastleDrawInfoLine` | Menu | 01, 08 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `castle/courtyard.asm` | 530 | `rlCastleDrawInfoLine` | Menu | 01, 10 | fixed | `aCastleInfoLineHPText` "ＨＰ" | 2 | 6 |
| `castle/courtyard.asm` | 540 | `rlCastleDrawInfoLine` | Menu | 01, 15 | fixed | `aCastleInfoLineSlashText` "／" | 1 | 4 |
| `castle/courtyard.asm` | 561 | `rlCastleDrawInfoLine` | Menu | 01, 0C | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `castle/courtyard.asm` | 582 | `rlCastleDrawInfoLine` | Menu | 01, 0E | chosen | one of 7 in `aConditionNamePointers` | 5 | 16 |
| `castle/courtyard.asm` | 592 | `rlCastleDrawInfoLine` | Menu | 01, 14 | fixed | `aCastleInfoLineTurnsLeftText` "のこり" | 3 | 10 |
| `castle/courtyard.asm` | 966 | `rsCastleDrawUnitCommandName` | Menu | 19, 03 | chosen | set by one of `aCastleUnitCommandNameHandlers` | 9 | 28 |
| `castle/courtyard.asm` | 2338 | `rsCastleUnitCommandStaff` | Menu | 19, 03 | chosen | `aCastleStaffBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 2419 | `rsCastleUnitCommandDance` | Menu | 19, 03 | chosen | `aCastleDanceBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 2491 | `rsCastleUnitCommandGive` | Menu | 19, 03 | chosen | `aCastleGiveBlankText` "　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/courtyard.asm` | 3045 | `rlCastleBlankMissingFacilities` | Menu | 00, 0A | fixed | `aCastleTownFacilityBlankText` "　　　　　　　　" | 0 |  |
| `castle/depot.asm` | 392 | `rsDepotChooseOption` | Menu | computed | fixed | `aDepotOptionsText` "あずける　　ひきだす　　　　　　　　　　　" | 10 | 30 |
| `castle/lists.asm` | 461 | `rsDrawItemDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `castle/lists.asm` | 543 | `rsDrawItemDescription` | Menu | 16, 00 | chosen | `aItemDescriptionBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 890 | `rsDrawCastleUnitMoney` | Menu | 19, 02 | fixed | `aCastleMoneyGText` "Ｇ" | 1 | 4 |
| `castle/lists.asm` | 1498 | `rsDrawStockItemDetails` | Menu | 0A, 00 | chosen | `aStockItemDetailsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 1607 | `rsDrawWeaponStats` | Menu | 14, 00 | fixed | `aWeaponStatsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 1617 | `rsDrawWeaponStats` | Menu | 16, 00 | chosen | `aWeaponStatsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 1630 | `rsDrawWeaponStats` | Menu | 15, 01 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `castle/lists.asm` | 1642 | `rsDrawWeaponStats` | Menu | 10, 07 | fixed | `aWeaponStatsDashText` "ー" | 1 | 4 |
| `castle/lists.asm` | 1815 | `rlDrawInventoryItemDetails` | Menu | 0A, 00 | chosen | `aInventoryItemDetailsBlankText` "　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2163 | `rsDrawStockList` | Menu | computed | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2202 | `rsDrawStockListRowName` | Menu | computed | fixed | `aStockListRowNameBlankText` "　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2217 | `rsDrawStockListRowName` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `castle/lists.asm` | 2371 | `rsDrawStockListRowDurability` | Menu | computed | fixed | `aStockListRowDurabilityBlankText` "　　　" | 0 |  |
| `castle/lists.asm` | 2463 | `rsDrawInventoryWithSellPrices` | Menu | 00, 07 | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2496 | `rsDrawInventoryRowName` | Menu | computed | fixed | `aInventoryRowNameBlankText` "　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2514 | `rsDrawInventoryRowName` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `castle/lists.asm` | 2597 | `rsDrawInventoryRowSellPrice` | Menu | computed | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2653 | `rsDrawInventoryRowDurability` | Menu | computed | fixed | `aInventoryRowDurabilityBlankText` "　　　" | 0 |  |
| `castle/lists.asm` | 2742 | `rsDrawInventoryWithRepairCosts` | Menu | 00, 07 | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 2829 | `rsClearCastleList` | Menu | 00, 07 | fixed | `aCastleListBlankLineText` "　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `castle/lists.asm` | 3586 | `rsDrawYesNo` | Menu | computed | fixed | `aCastleYesNoText` "　はい　　　いいえ　　　　　　　　　　" | 9 | 28 |
| `castle/lists.asm` | 3616 | `rsDrawArenaChoice` | Menu | computed | chosen | arena choice texts | 19 | 58 |
| `castle/shop.asm` | 846 | `rsShopChooseOption` | Menu | computed | fixed | `aItemShopOptionsText` "かう　　　もちもの" | 9 | 28 |
| `castle/shop.asm` | 1014 | `rsSecondhandShopChooseOption` | Menu | computed | fixed | `aSecondhandShopOptionsText` "うる　　　かう" | 7 | 22 |
| `map/minimap.asm` | 841 | `rsMinimapShowWarpCastle` | Menu | 04, 0D | chosen | `aMinimapBlankCastleNameText` "　　　　　　　　　" | 0 |  |
| `map/minimap.asm` | 848 | `rsMinimapShowWarpCastle` | Menu | 04, 0D | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `map/minimap.asm` | 1552 | `rlProcMinimapCloseLoadGraphics2` | Menu | 04, 0D | chosen | `aMinimapCloseBlankText` "　　　　　　　　　" | 0 |  |
| `map/phase_banner.asm` | 220 | `rlProcPhaseBannerDrawText` | Menu | computed | variable | FactionNames (`rlGetFactionSlotNamePointer`) | 7 | 22 |
| `map/phase_banner.asm` | 226 | `rlProcPhaseBannerDrawText` | Menu | computed | fixed | `aPhaseBannerPhaseText` "　ＰＨＡＳＥ" | 6 | 18 |
| `map/popups.asm` | 788 | `rlProcGoldPopUpInit` | MapMenu | computed | fixed | `aGoldPopUpText` "　ゴールドてにいれた！" | 11 | 34 |
| `map/popups.asm` | 992 | `rlProcSeizePopUpInit` | TwoMapMenus | 01, 02 | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `map/popups.asm` | 1236 | `rlProcItemPopUpInit` | TwoMapMenus | 01, 02 | variable | ItemNames (the item received, pointer at $000571) | 7 | 22 |
| `map/windows.asm` | 1019 | `rsDrawTerrainName` | Menu | computed | variable | TerrainNames (`rlGetTerrainNamePointer`) | 6 | 18 |
| `map/windows.asm` | 1054 | `rsDrawTerrainWindowCastle` | Menu | computed | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `map/windows.asm` | 1594 | `rsDrawUnitWindowContents` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/battle_forecast.asm` | 109 | `rlProcBattleForecastTargetSetUp` | MapMenu | 07, 02 | fixed | `aBattleForecastLevelText` "ＬＶ" | 2 | 6 |
| `menus/battle_forecast.asm` | 118 | `rlProcBattleForecastTargetSetUp` | MapMenu | 09, 01 | fixed | `aBattleForecastHPText` "ＨＰ" | 2 | 6 |
| `menus/battle_forecast.asm` | 128 | `rlProcBattleForecastTargetSetUp` | MapMenu | 09, 02 | fixed | `aBattleForecastHPText` "ＨＰ" | 2 | 6 |
| `menus/battle_forecast.asm` | 417 | `rlBattleForecastDrawTarget` | MapMenu | 01, 01 | fixed | `aBattleForecastBlankText` "　　　　　　　　" | 0 |  |
| `menus/battle_forecast.asm` | 423 | `rlBattleForecastDrawTarget` | MapMenu | 03, 01 | fixed | `aBattleForecastBlankText` "　　　　　　　　" | 0 |  |
| `menus/battle_forecast.asm` | 429 | `rlBattleForecastDrawTarget` | MapMenu | 05, 01 | fixed | `aBattleForecastBlankText` "　　　　　　　　" | 0 |  |
| `menus/battle_forecast.asm` | 459 | `rlBattleForecastDrawTarget` | MapMenu | 09, 06 | fixed | `aBattleForecastSlashText` "／" | 1 | 4 |
| `menus/battle_forecast.asm` | 483 | `rlBattleForecastDrawTarget` | MapMenu | 0B, 06 | fixed | `aBattleForecastDoubleDashText` "−−" | 2 | 6 |
| `menus/data_window.asm` | 322 | `rsDataWindowDrawText` | Menu | computed | fixed | `aDataWindowGoalText` "もくてき" | 4 | 12 |
| `menus/data_window.asm` | 334 | `rsDataWindowDrawText` | Menu | computed | chosen | one of 12 in `aDataWindowChapterGoals` | 11 | 34 |
| `menus/data_window.asm` | 340 | `rsDataWindowDrawText` | Menu | computed | fixed | `aDataWindowTurnText` "ターンすう" | 5 | 16 |
| `menus/data_window.asm` | 360 | `rsDataWindowDrawText` | Menu | computed | fixed | `aDataWindowTurnSuffixText` "ターンめ" | 4 | 12 |
| `menus/data_window.asm` | 462 | `rsDataWindowDrawArmyNames` | Menu | computed | fixed | `aDataWindowArmyText` "せいりょく" | 5 | 16 |
| `menus/data_window.asm` | 485 | `rsDataWindowDrawArmyNames` | Menu | computed | variable | FactionNames (`rlGetFactionSlotNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1314 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowLeaderText` "リーダー" | 4 | 12 |
| `menus/data_window.asm` | 1320 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowRelationText` "かんけい" | 4 | 12 |
| `menus/data_window.asm` | 1326 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowUnitsText` "ユニット" | 4 | 12 |
| `menus/data_window.asm` | 1350 | `rlDataWindowDrawListColumns` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1379 | `rlDataWindowDrawListColumns` | Menu | computed | fixed | `aDataWindowNoLeaderText` "ーーーーーー" | 6 | 18 |
| `menus/data_window.asm` | 1413 | `rlDataWindowDrawListColumns` | Menu | computed | chosen | one of 4 in `aDataWindowRelationNames` | 5 | 16 |
| `menus/data_window.asm` | 1517 | `rlDataWindowDrawDetails` | Menu | computed | variable | FactionNames (`rlGetFactionSlotNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1525 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowCastleText` "ほん城" | 3 | 10 |
| `menus/data_window.asm` | 1550 | `rlDataWindowDrawDetails` | Menu | computed | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `menus/data_window.asm` | 1569 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowNoUnitsText` "この軍にはひとりもいません" | 13 | 40 |
| `menus/data_window.asm` | 1579 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowNoLeaderUnitText` "この軍にリーダーはいません" | 13 | 40 |
| `menus/data_window.asm` | 1589 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowLeaderUnitText` "リーダーユニット" | 8 | 24 |
| `menus/data_window.asm` | 1601 | `rlDataWindowDrawDetails` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/data_window.asm` | 1607 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowLevelText` "ＬＶ" | 2 | 6 |
| `menus/data_window.asm` | 1620 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowHPText` "ＨＰ　　　／" | 6 | 18 |
| `menus/data_window.asm` | 1640 | `rlDataWindowDrawDetails` | Menu | computed | fixed | `aDataWindowAttackText` "ＡＴＣ" | 3 | 10 |
| `menus/inventory_full.asm` | 843 | `rsInventoryFullMenuDrawItems` | MapMenu | computed | fixed | `aInventoryFullMenuEquippedText` "Ｅ" | 1 | 4 |
| `menus/inventory_full.asm` | 856 | `rsInventoryFullMenuDrawItems` | MapMenu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/inventory_full.asm` | 1032 | `rlProcInventoryFullConfirmInit` | MapMenu | 01, 01 | chosen | `aInventoryFullConfirmText` "このアイテムをあずけますか？" | 14 | 42 |
| `menus/inventory_full.asm` | 1038 | `rlProcInventoryFullConfirmInit` | MapMenu | 03, 03 | fixed | `aInventoryFullConfirmYesText` "はい" | 2 | 6 |
| `menus/inventory_full.asm` | 1044 | `rlProcInventoryFullConfirmInit` | MapMenu | 03, 08 | fixed | `aInventoryFullConfirmNoText` "いいえ" | 3 | 10 |
| `menus/inventory_full.asm` | 1218 | `rlProcInventoryFullMessageInit` | MapMenu | 01, 01 | chosen | `aInventoryFullMessageText1` "もちものが　いっぱいです" | 12 | 36 |
| `menus/inventory_full.asm` | 1224 | `rlProcInventoryFullMessageInit` | MapMenu | 03, 01 | fixed | `aInventoryFullMessageText2` "あずけるアイテムをえらん" | 12 | 36 |
| `menus/inventory_full.asm` | 1230 | `rlProcInventoryFullMessageInit` | MapMenu | 05, 01 | fixed | `aInventoryFullMessageText3` "でください" | 5 | 16 |
| `menus/inventory_full.asm` | 1385 | `rlProcInventoryItemWindowInit` | MapMenu | 01, 0C | fixed | `aInventoryItemWindowEquippedText` "Ｅ" | 1 | 4 |
| `menus/inventory_full.asm` | 1395 | `rlProcInventoryItemWindowInit` | MapMenu | 01, 04 | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/item_list.asm` | 1326 | `rsDrawStatChangeArrow` | MapMenu | computed | fixed | `aItemListDownArrowText` "↓" | 1 | 4 |
| `menus/item_list.asm` | 1335 | `rsDrawStatChangeArrow` | MapMenu | computed | fixed | `aItemListUpArrowText` "↑" | 1 | 4 |
| `menus/item_list.asm` | 1344 | `rsDrawStatChangeArrow` | MapMenu | computed | fixed | `aItemListBlankArrowText` "　" | 0 |  |
| `menus/item_window.asm` | 294 | `rsItemWindowDrawHeader` | Menu | 0A, 02 | fixed | `aItemWindowNoItemsText` "わが軍のアイテムはありません" | 14 | 42 |
| `menus/item_window.asm` | 300 | `rsItemWindowDrawHeader` | Menu | 0D, 03 | fixed | `aItemWindowPressBText` "Ｂボタンをおしてください" | 12 | 36 |
| `menus/item_window.asm` | 1462 | `rlItemWindowDrawItemInfo` | Menu | 07, 15 | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/item_window.asm` | 1505 | `rlItemWindowDrawItemInfo` | Menu | 0B, 14 | fixed | `aItemWindowHitLabelText` "めいちゅう" | 5 | 16 |
| `menus/item_window.asm` | 1511 | `rlItemWindowDrawItemInfo` | Menu | 0D, 15 | fixed | `aItemWindowMightLabelText` "いりょく" | 4 | 12 |
| `menus/item_window.asm` | 1517 | `rlItemWindowDrawItemInfo` | Menu | 0F, 15 | fixed | `aItemWindowRangeLabelText` "しゃてい" | 4 | 12 |
| `menus/item_window.asm` | 1523 | `rlItemWindowDrawItemInfo` | Menu | 11, 16 | fixed | `aItemWindowWeightLabelText` "おもさ" | 3 | 10 |
| `menus/item_window.asm` | 2502 | `rlItemWindowDrawList` | Menu | 25, 80 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/item_window.asm` | 2533 | `rlItemWindowDrawList` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/item_window.asm` | 2658 | `rsItemWindowDrawItemDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/item_window.asm` | 2762 | `rsItemWindowDrawItemDescription2` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/main_map_menu.asm` | 64 | `rlProcSavePromptInit` | MapMenu | 01, 02 | fixed | `aSavePromptText` "セーブ　しますか？" | 9 | 28 |
| `menus/main_map_menu.asm` | 70 | `rlProcSavePromptInit` | MapMenu | 03, 03 | fixed | `aSavePromptYesText` "はい" | 2 | 6 |
| `menus/main_map_menu.asm` | 76 | `rlProcSavePromptInit` | MapMenu | 03, 08 | fixed | `aSavePromptNoText` "いいえ" | 3 | 10 |
| `menus/map_menu.asm` | 2984 | `rlDrawMenuOptions` | MapMenu | computed | chosen | the option names of the current list (unit menu, main map menu, ...) | 9 | 28 |
| `menus/map_menu.asm` | 3153 | `rlDrawSelectedUnitNameInMapMenu` | MapMenu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/map_menu.asm` | 3172 | `rlDrawSelectedUnitClassInMapMenu` | MapMenu | computed | variable | ClassNames (`rlGetSelectedUnitClassNamePointer`) | 8 | 24 |
| `menus/map_menu.asm` | 3202 | `rlDrawSelectedUnitFactionInMapMenu` | MapMenu | computed | variable | FactionNames (`rlGetSelectedUnitFactionNamePointer`) | 7 | 22 |
| `menus/map_menu.asm` | 3231 | `rlDrawItemNameInMapMenu` | MapMenu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/map_menu.asm` | 3261 | `rlDrawCastleNameInMapMenu` | MapMenu | computed | variable | CastleNames (`rlGetEventLocationEntryCastleName`) | 7 | 22 |
| `menus/map_menu.asm` | 5403 | `rlProcMapTextBoxDraw` | TwoMapMenus | 01, 01 | chosen | map battle text box messages (`lMapBattleTextBoxText1`) | 11 | 34 |
| `menus/map_menu.asm` | 5982 | `rlDrawItemDescription` | MapMenu | computed | variable | ItemDescriptions (8 characters a line, through $7E8BF6) |  |  |
| `menus/options_menu.asm` | 268 | `rsDrawOptionsMenuLabels` | Menu | 04, 04 | fixed | `aOptionsMenuAnimationLabel` "アニメせってい" | 7 | 22 |
| `menus/options_menu.asm` | 274 | `rsDrawOptionsMenuLabels` | Menu | 06, 04 | fixed | `aOptionsMenuTerrainWindowLabel` "ちけいウィンドウ" | 8 | 24 |
| `menus/options_menu.asm` | 280 | `rsDrawOptionsMenuLabels` | Menu | 08, 04 | fixed | `aOptionsMenuUnitWindowLabel` "ユニットウィンドウ" | 9 | 28 |
| `menus/options_menu.asm` | 286 | `rsDrawOptionsMenuLabels` | Menu | 0A, 04 | fixed | `aOptionsMenuMessageSpeedLabel` "メッセージスピード" | 9 | 28 |
| `menus/options_menu.asm` | 292 | `rsDrawOptionsMenuLabels` | Menu | 0C, 04 | fixed | `aOptionsMenuEnemySpeedLabel` "てきいどうスピード" | 9 | 28 |
| `menus/options_menu.asm` | 298 | `rsDrawOptionsMenuLabels` | Menu | 0E, 04 | fixed | `aOptionsMenuSoundSettingLabel` "サウンドせってい" | 8 | 24 |
| `menus/options_menu.asm` | 304 | `rsDrawOptionsMenuLabels` | Menu | 10, 04 | fixed | `aOptionsMenuAutoSaveLabel` "オートセーブ" | 6 | 18 |
| `menus/options_menu.asm` | 310 | `rsDrawOptionsMenuLabels` | Menu | 12, 04 | fixed | `aOptionsMenuAutoCursorLabel` "オートカーソル" | 7 | 22 |
| `menus/options_menu.asm` | 318 | `rsDrawOptionsMenuLabels` | Menu | 14, 04 | fixed | `aOptionsMenuCleverModeLabel` "てきのあたまのよさ" | 9 | 28 |
| `menus/options_menu.asm` | 1176 | `rlOptionsMenuDrawChoices` | Menu | 12, 15 | chosen | one of 9 in `aOptionsMenuChoiceLists` | 9 | 28 |
| `menus/options_menu.asm` | 1404 | `rsOptionsMenuHighlightAnimation3` | Menu | 14, 1C | fixed | `aOptionsMenuText3` "３" | 1 | 4 |
| `menus/options_menu.asm` | 1457 | `rsOptionsMenuHighlightOnOff` | Menu | 14, 15 | chosen | `aOptionsMenuOnText` "ＯＮ　　" | 2 | 6 |
| `menus/options_menu.asm` | 1580 | `rsOptionsMenuHighlightMessageSpeedText` | Menu | 14, 1D | chosen | `aOptionsMenuText5` "５" | 1 | 4 |
| `menus/options_menu.asm` | 1673 | `rsOptionsMenuHighlightEnemySpeedText` | Menu | 14, 1B | fixed | `aOptionsMenuFastText` "はやい" | 3 | 10 |
| `menus/options_menu.asm` | 1799 | `rsOptionsMenuHighlightSoundText` | Menu | 14, 1C | fixed | `aOptionsMenuText3` "３" | 1 | 4 |
| `menus/options_menu.asm` | 1922 | `rsOptionsMenuHighlightAutoSaveText` | Menu | 14, 1D | chosen | `aOptionsMenuText4` "４" | 1 | 4 |
| `menus/options_menu.asm` | 1996 | `rsOptionsMenuHighlightNormalAI` | Menu | 14, 15 | chosen | `aOptionsMenuNormalText` "ふつう　" | 3 | 10 |
| `menus/options_menu.asm` | 2015 | `rsOptionsMenuHighlightCleverAI` | Menu | 14, 1A | fixed | `aOptionsMenuCleverText` "かしこい" | 4 | 12 |
| `menus/options_menu.asm` | 2075 | `rlOptionsMenuDrawValues` | Menu | 04, 0E | chosen | one of 3 in `aOptionsMenuAnimationValues` | 3 | 10 |
| `menus/options_menu.asm` | 2087 | `rlOptionsMenuDrawValues` | Menu | 06, 0E | chosen | one of 2 in `aOptionsMenuOnOffValues` | 3 | 10 |
| `menus/options_menu.asm` | 2099 | `rlOptionsMenuDrawValues` | Menu | 08, 0E | chosen | one of 2 in `aOptionsMenuOnOffValues` | 3 | 10 |
| `menus/options_menu.asm` | 2111 | `rlOptionsMenuDrawValues` | Menu | 0A, 0E | chosen | one of 5 in `aOptionsMenuMessageSpeedValues` | 1 | 4 |
| `menus/options_menu.asm` | 2123 | `rlOptionsMenuDrawValues` | Menu | 0C, 0E | chosen | one of 2 in `aOptionsMenuEnemySpeedValues` | 3 | 10 |
| `menus/options_menu.asm` | 2135 | `rlOptionsMenuDrawValues` | Menu | 0E, 0E | chosen | one of 3 in `aOptionsMenuSoundValues` | 4 | 12 |
| `menus/options_menu.asm` | 2147 | `rlOptionsMenuDrawValues` | Menu | 10, 0E | chosen | one of 5 in `aOptionsMenuAutoSaveValues` | 4 | 12 |
| `menus/options_menu.asm` | 2159 | `rlOptionsMenuDrawValues` | Menu | 12, 0E | chosen | one of 2 in `aOptionsMenuAutoCursorValues` | 3 | 10 |
| `menus/options_menu.asm` | 2173 | `rlOptionsMenuDrawValues` | Menu | 14, 0E | chosen | one of 2 in `aOptionsMenuEnemyAIValues` | 4 | 12 |
| `menus/options_menu.asm` | 2367 | `rlOptionsMenuDrawDescription` | Menu | 00, 00 | chosen | one of 9 in `aOptionsMenuDescriptionPointers` | 41 | 124 |
| `menus/options_menu.asm` | 2448 | `rlOptionsMenuDrawDescription` | Menu | 12, 15 | chosen | one of 9 in `aOptionsMenuChoiceCaptions` | 9 | 28 |
| `menus/revive_screen.asm` | 329 | `rsReviveScreenDrawNames` | Menu | 02, 03 | chosen | `aReviveScreenWhomText` "だれをいきかえらせますか" | 12 | 36 |
| `menus/revive_screen.asm` | 344 | `rsReviveScreenDrawNames` | Menu | 00, 00 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/revive_screen.asm` | 413 | `rsReviveScreenDrawNobodyDead` | Menu | 02, 03 | chosen | `aReviveScreenNobodyText` "だれもしんでません" | 9 | 28 |
| `menus/revive_screen.asm` | 823 | `rsReviveScreenChooseUnit` | Menu | 02, 03 | chosen | `aReviveMenuBlankLine` "　　　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `menus/revive_screen.asm` | 838 | `rsReviveScreenChooseUnit` | Menu | 02, 03 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/revive_screen.asm` | 853 | `rsReviveScreenChooseUnit` | Menu | computed | fixed | `aReviveMenuReviveThemText` "をいきかえらせますか" | 10 | 30 |
| `menus/revive_screen.asm` | 863 | `rsReviveScreenChooseUnit` | Menu | 02, 03 | chosen | `aReviveMenuConfirmText` "よろしいですか" | 7 | 22 |
| `menus/revive_screen.asm` | 871 | `rsReviveScreenChooseUnit` | Menu | 02, 15 | fixed | `aReviveMenuYesNoText` "はい　　　いいえ" | 8 | 24 |
| `menus/revive_screen.asm` | 1095 | `rsReviveScreenConfirm` | Menu | 02, 03 | chosen | `aReviveMenuBlankLine2` "　　　　　　　　　　　　　　　　　　　　　　　　　　" | 0 |  |
| `menus/revive_screen.asm` | 1101 | `rsReviveScreenConfirm` | Menu | 02, 03 | chosen | `aReviveMenuWhomText` "だれをいきかえらせますか" | 12 | 36 |
| `menus/skill_window.asm` | 345 | `rsSkillWindowDrawSkillList` | Menu | 00, 00 | fixed | `aSkillWindowPaviseRowText` "おおたて　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 351 | `rsSkillWindowDrawSkillList` | Menu | 02, 00 | fixed | `aSkillWindowWrathRowText` "いかり　　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 357 | `rsSkillWindowDrawSkillList` | Menu | 04, 00 | fixed | `aSkillWindowPursuitRowText` "ついげき　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 363 | `rsSkillWindowDrawSkillList` | Menu | 06, 00 | fixed | `aSkillWindowAdeptRowText` "れんぞく　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 369 | `rsSkillWindowDrawSkillList` | Menu | 08, 00 | fixed | `aSkillWindowStealRowText` "ぬすむ　　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 375 | `rsSkillWindowDrawSkillList` | Menu | 0A, 00 | fixed | `aSkillWindowDanceRowText` "おどる　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 381 | `rsSkillWindowDrawSkillList` | Menu | 0C, 00 | fixed | `aSkillWindowCharmRowText` "カリスマ　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 387 | `rsSkillWindowDrawSkillList` | Menu | 0E, 00 | fixed | `aSkillWindowNihilRowText` "みきり　　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 393 | `rsSkillWindowDrawSkillList` | Menu | 10, 00 | fixed | `aSkillWindowMiracleRowText` "いのり　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 399 | `rsSkillWindowDrawSkillList` | Menu | 12, 00 | fixed | `aSkillWindowCriticalRowText` "ひっさつ　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 405 | `rsSkillWindowDrawSkillList` | Menu | 14, 00 | fixed | `aSkillWindowVantageRowText` "まちぶせ　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 411 | `rsSkillWindowDrawSkillList` | Menu | 16, 00 | fixed | `aSkillWindowAccostRowText` "とつげき　　　せんとう" | 11 | 34 |
| `menus/skill_window.asm` | 417 | `rsSkillWindowDrawSkillList` | Menu | 18, 00 | fixed | `aSkillWindowAstraRowText` "りゅうせい剣　とくしゅ剣" | 12 | 36 |
| `menus/skill_window.asm` | 423 | `rsSkillWindowDrawSkillList` | Menu | 1A, 00 | fixed | `aSkillWindowLunaRowText` "げっこう剣　　とくしゅ剣" | 12 | 36 |
| `menus/skill_window.asm` | 429 | `rsSkillWindowDrawSkillList` | Menu | 1C, 00 | fixed | `aSkillWindowSolRowText` "たいよう剣　　とくしゅ剣" | 12 | 36 |
| `menus/skill_window.asm` | 435 | `rsSkillWindowDrawSkillList` | Menu | 1E, 00 | fixed | `aSkillWindowRenewalRowText` "ライブ　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 441 | `rsSkillWindowDrawSkillList` | Menu | 20, 00 | fixed | `aSkillWindowParagonRowText` "エリート　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 447 | `rsSkillWindowDrawSkillList` | Menu | 22, 00 | fixed | `aSkillWindowBargainRowText` "ねぎり　　　　いっぱん" | 11 | 34 |
| `menus/skill_window.asm` | 1209 | `rlSkillWindowDrawSkillName` | Menu | 04, 15 | chosen | one of 18 in `aSkillNameTextPointers` | 6 | 18 |
| `menus/skill_window.asm` | 1251 | `rlSkillWindowDrawSkillDescription` | Menu | 00, 00 | chosen | one of 18 in `aSkillDescriptionPointers` | 29 | 88 |
| `menus/skill_window.asm` | 1331 | `rlSkillWindowDrawHolderNames` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/skill_window.asm` | 1347 | `rlSkillWindowDrawHolderNames` | Menu | 13, 13 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/skill_window.asm` | 2001 | `rsSkillWindowDrawAllHolderNames` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 1634 | `rlStatusScreenDrawItemDetails` | Menu | 0B, 04 | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 1696 | `rlStatusScreenDrawItemDetails` | Menu | 0F, 03 | fixed | `aStatusScreenItemHitLabel` "めいちゅう" | 5 | 16 |
| `menus/status_screen.asm` | 1702 | `rlStatusScreenDrawItemDetails` | Menu | 11, 04 | fixed | `aStatusScreenItemMightLabel` "いりょく" | 4 | 12 |
| `menus/status_screen.asm` | 1708 | `rlStatusScreenDrawItemDetails` | Menu | 13, 04 | fixed | `aStatusScreenItemRangeLabel` "しゃてい" | 4 | 12 |
| `menus/status_screen.asm` | 1714 | `rlStatusScreenDrawItemDetails` | Menu | 15, 05 | fixed | `aStatusScreenItemWeightLabel` "おもさ" | 3 | 10 |
| `menus/status_screen.asm` | 1763 | `rlStatusScreenDrawItemDetails` | Menu | 11, 09 | fixed | `aStatusScreenNoMightText` "ーー" | 2 | 6 |
| `menus/status_screen.asm` | 3757 | `rsStatusScreenDrawItemDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/status_screen.asm` | 3867 | `rsStatusScreenDrawWeaponDescription` | Menu | 00, 00 | variable | ItemDescriptions (`rlGetItemDescriptionPointer`) | 32 | 96 |
| `menus/status_screen.asm` | 3984 | `rlStatusScreenDrawSummary` | Menu | 01, 02 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 3991 | `rlStatusScreenDrawSummary` | Menu | 03, 04 | variable | ClassNames (`rlGetSelectedUnitClassNamePointer`) | 8 | 24 |
| `menus/status_screen.asm` | 4053 | `rlStatusScreenDrawSummary` | Menu | 01, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen.asm` | 4116 | `rlStatusScreenDrawSummary` | Menu | 01, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen.asm` | 4118 | `rlStatusScreenDrawSummary` | Menu | 03, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen.asm` | 4120 | `rlStatusScreenDrawSummary` | Menu | 05, 1B | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen.asm` | 4151 | `rlStatusScreenDrawSummary` | Menu | 01, F4 | fixed | `aStatusScreenMinusSign` "ー" | 1 | 4 |
| `menus/status_screen.asm` | 4171 | `rlStatusScreenDrawSummary` | Menu | 05, 08 | fixed | `aStatusScreenDashes` "ーー" | 2 | 6 |
| `menus/status_screen.asm` | 4357 | `rlStatusScreenDrawStatsAndInventory` | Menu | 00, 0C | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 4403 | `rlStatusScreenDrawStatsAndInventory` | Menu | computed | fixed | `aStatusScreenEquippedMark` "Ｅ" | 1 | 4 |
| `menus/status_screen.asm` | 4468 | `rlStatusScreenDrawPersonalData` | Menu | 1E, 08 | variable | CharacterNames (`rlGetCharacterNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 4480 | `rlStatusScreenDrawPersonalData` | Menu | 1E, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen.asm` | 4504 | `rlStatusScreenDrawPersonalData` | Menu | 20, 08 | variable | FactionNames (`rlGetSelectedUnitFactionNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 4528 | `rlStatusScreenDrawPersonalData` | Menu | 20, 08 | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/status_screen.asm` | 4574 | `rlStatusScreenDrawPersonalData` | Menu | 22, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen.asm` | 4612 | `rlStatusScreenDrawPersonalData` | Menu | 2A, 08 | fixed | `aStatusScreenDeadText` "しぼう" | 3 | 10 |
| `menus/status_screen.asm` | 4628 | `rlStatusScreenDrawPersonalData` | Menu | 2A, 08 | chosen | one of 7 in `aConditionNamePointers` | 5 | 16 |
| `menus/status_screen.asm` | 4739 | `rlStatusScreenDrawPersonalData` | Menu | 22, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen.asm` | 4745 | `rlStatusScreenDrawPersonalData` | Menu | 28, 08 | fixed | `aStatusScreenNoneText` "ーーーー" | 4 | 12 |
| `menus/status_screen.asm` | 4818 | `rlStatusScreenDrawSummaryLabels` | Menu | 05, 07 | fixed | `aStatusScreenHPBrackets` "（　　）" | 4 | 12 |
| `menus/status_screen.asm` | 4832 | `rlStatusScreenDrawSummaryLabels` | Menu | 07, 07 | fixed | `aStatusScreenSlash` "／" | 1 | 4 |
| `menus/status_screen.asm` | 4840 | `rlStatusScreenDrawSummaryLabels` | Menu | 01, 14 | fixed | `aStatusScreenAttackLabel` "こうげき" | 4 | 12 |
| `menus/status_screen.asm` | 4846 | `rlStatusScreenDrawSummaryLabels` | Menu | 03, 13 | fixed | `aStatusScreenHitLabel` "めいちゅう" | 5 | 16 |
| `menus/status_screen.asm` | 4852 | `rlStatusScreenDrawSummaryLabels` | Menu | 05, 14 | fixed | `aStatusScreenRangeLabel` "しゃてい" | 4 | 12 |
| `menus/status_screen.asm` | 4858 | `rlStatusScreenDrawSummaryLabels` | Menu | 07, 14 | fixed | `aStatusScreenAvoidLabel` "かいひち" | 4 | 12 |
| `menus/status_screen.asm` | 4956 | `rlStatusScreenDrawStatLabels` | Menu | 0D, 06 | fixed | `aStatusScreenStrengthLabel` "ちから" | 3 | 10 |
| `menus/status_screen.asm` | 4962 | `rlStatusScreenDrawStatLabels` | Menu | 0F, 05 | fixed | `aStatusScreenMagicLabel` "まりょく" | 4 | 12 |
| `menus/status_screen.asm` | 4968 | `rlStatusScreenDrawStatLabels` | Menu | 11, 07 | fixed | `aStatusScreenSkillLabel` "わざ" | 2 | 6 |
| `menus/status_screen.asm` | 4974 | `rlStatusScreenDrawStatLabels` | Menu | 13, 05 | fixed | `aStatusScreenSpeedLabel` "すばやさ" | 4 | 12 |
| `menus/status_screen.asm` | 4980 | `rlStatusScreenDrawStatLabels` | Menu | 15, 04 | fixed | `aStatusScreenLuckLabel` "うんのよさ" | 5 | 16 |
| `menus/status_screen.asm` | 4986 | `rlStatusScreenDrawStatLabels` | Menu | 17, 03 | fixed | `aStatusScreenDefenseLabel` "しゅびりょく" | 6 | 18 |
| `menus/status_screen.asm` | 4992 | `rlStatusScreenDrawStatLabels` | Menu | 19, 02 | fixed | `aStatusScreenResistanceLabel` "まほうぼうぎょ" | 7 | 22 |
| `menus/status_screen.asm` | 5114 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 1E, 03 | fixed | `aStatusScreenCommanderLabel` "しきかん" | 4 | 12 |
| `menus/status_screen.asm` | 5122 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 03 | chosen | `aStatusScreenArmyLabel` "しょぞく" | 4 | 12 |
| `menus/status_screen.asm` | 5132 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 03 | chosen | `aStatusScreenLoverLabel` "こいびと" | 4 | 12 |
| `menus/status_screen.asm` | 5140 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 22, 04 | fixed | `aStatusScreenTalkLabel` "かいわ" | 3 | 10 |
| `menus/status_screen.asm` | 5146 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 24, 04 | fixed | `aStatusScreenMoveLabel` "いどう" | 3 | 10 |
| `menus/status_screen.asm` | 5152 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 26, 02 | fixed | `aStatusScreenGoldLabel` "しょじきん" | 5 | 16 |
| `menus/status_screen.asm` | 5158 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 28, 02 | fixed | `aStatusScreenArenaLevelLabel` "とうぎＬＶ" | 5 | 16 |
| `menus/status_screen.asm` | 5164 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 2A, 02 | fixed | `aStatusScreenConditionLabel` "じょうたい" | 5 | 16 |
| `menus/status_screen.asm` | 5170 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 1E, 12 | fixed | `aStatusScreenSwordLabel` "けん" | 2 | 6 |
| `menus/status_screen.asm` | 5176 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 12 | fixed | `aStatusScreenLanceLabel` "やり" | 2 | 6 |
| `menus/status_screen.asm` | 5182 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 22, 12 | fixed | `aStatusScreenAxeLabel` "おの" | 2 | 6 |
| `menus/status_screen.asm` | 5188 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 24, 12 | fixed | `aStatusScreenBowLabel` "ゆみ" | 2 | 6 |
| `menus/status_screen.asm` | 5194 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 26, 12 | fixed | `aStatusScreenStaffLabel` "つえ" | 2 | 6 |
| `menus/status_screen.asm` | 5200 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 1E, 19 | fixed | `aStatusScreenFireLabel` "ほのお" | 3 | 10 |
| `menus/status_screen.asm` | 5206 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 20, 19 | fixed | `aStatusScreenThunderLabel` "いかずち" | 4 | 12 |
| `menus/status_screen.asm` | 5212 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 22, 19 | fixed | `aStatusScreenWindLabel` "かぜ" | 2 | 6 |
| `menus/status_screen.asm` | 5218 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 24, 19 | fixed | `aStatusScreenLightLabel` "ひかり" | 3 | 10 |
| `menus/status_screen.asm` | 5224 | `rlStatusScreenDrawPersonalDataLabels` | Menu | 26, 19 | fixed | `aStatusScreenDarkLabel` "やみ" | 2 | 6 |
| `menus/status_screen.asm` | 5914 | `rsStatusScreenDrawSkillDescription` | Menu | 1D, 05 | chosen | one of 18 in `aSkillNameTextPointers` | 6 | 18 |
| `menus/status_screen.asm` | 5933 | `rsStatusScreenDrawSkillDescription` | Menu | 00, 00 | chosen | one of 18 in `aSkillDescriptionPointers` | 29 | 88 |
| `menus/status_screen.asm` | 5988 | `rsStatusScreenDrawSkillDescription` | Menu | 27, 04 | fixed | `aStatusScreenPersonalSkillText` "こじんスキル" | 6 | 18 |
| `menus/unit_menu.asm` | 77 | `rlProcUnitAnimationMenuInit` | MapMenu | 01, 01 | fixed | `aUnitAnimationMenuTitle` "アニメせってい" | 7 | 22 |
| `menus/unit_menu.asm` | 83 | `rlProcUnitAnimationMenuInit` | MapMenu | 03, 02 | chosen | `aUnitAnimationMenuRealText` "リアル" | 3 | 10 |
| `menus/unit_menu.asm` | 89 | `rlProcUnitAnimationMenuInit` | MapMenu | 05, 02 | fixed | `aUnitAnimationMenuMapText` "マップ" | 3 | 10 |
| `menus/unit_menu.asm` | 95 | `rlProcUnitAnimationMenuInit` | MapMenu | 07, 02 | fixed | `aUnitAnimationMenuEveryoneText` "ぜんいん" | 4 | 12 |
| `menus/unit_menu.asm` | 363 | `rlProcAllUnitsAnimationMenuSetUp` | MapMenu | 01, 02 | fixed | `aAllUnitsAnimationMenuRealText` "リアル" | 3 | 10 |
| `menus/unit_menu.asm` | 369 | `rlProcAllUnitsAnimationMenuSetUp` | MapMenu | 03, 02 | chosen | `aAllUnitsAnimationMenuMapText` "マップ" | 3 | 10 |
| `menus/unit_window.asm` | 1120 | `rlUnitWindowDrawUnitNames` | Menu | computed | variable | CharacterNames (`rlGetSelectedUnitNamePointer`) | 7 | 22 |
| `menus/unit_window.asm` | 1608 | `rsUnitWindowDrawPage1` | Menu | computed | variable | ItemNames (`rlGetItemNamePointer`) | 7 | 22 |
| `menus/unit_window.asm` | 1622 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText6` "ーーーーーー" | 6 | 18 |
| `menus/unit_window.asm` | 1660 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText2` "ーー" | 2 | 6 |
| `menus/unit_window.asm` | 1696 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText3` "ーーー" | 3 | 10 |
| `menus/unit_window.asm` | 1736 | `rsUnitWindowDrawPage1` | Menu | computed | fixed | `aUnitWindowNoValueText1` "ー" | 1 | 4 |
| `menus/unit_window.asm` | 2080 | `rsUnitWindowDrawPage3` | Menu | computed | fixed | `aUnitWindowNoValueText4` "ーーーー" | 4 | 12 |
| `menus/unit_window.asm` | 5548 | `rsUnitWindowDrawSkillsSortLabel` | Menu | 00, 01 | fixed | `aUnitWindowSkillsSortLabelText` "スキル" | 3 | 10 |
| `menus/unit_window.asm` | 7513 | `rsUnitWindowDrawPage0` | Menu | computed | variable | ClassNames (`rlGetSelectedUnitClassNamePointer`) | 8 | 24 |
| `menus/unit_window.asm` | 7590 | `rsUnitWindowDrawPage0` | Menu | computed | fixed | `aUnitWindowHPSlashText` "／" | 1 | 4 |
