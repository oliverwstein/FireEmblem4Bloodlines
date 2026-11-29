; Made by tools/vwf_slots.py from the jpn build and engine/arena/arena.asm, engine/battle/map_battle_hud.asm, engine/castle/augury.asm, engine/castle/castle_screen.asm, engine/castle/courtyard.asm, engine/castle/depot.asm, engine/castle/lists.asm, engine/castle/shop.asm, engine/map/minimap.asm, engine/map/phase_banner.asm, engine/map/popups.asm, engine/map/windows.asm, engine/menus/battle_forecast.asm, engine/menus/data_window.asm, engine/menus/inventory_full.asm, engine/menus/item_list.asm, engine/menus/item_window.asm, engine/menus/main_map_menu.asm, engine/menus/map_menu.asm, engine/menus/options_menu.asm, engine/menus/revive_screen.asm, engine/menus/skill_window.asm, engine/menus/status_screen.asm, engine/menus/unit_menu.asm, engine/menus/unit_window.asm on 2026-11-29; do not edit.
; Menu text tile slots of the localized builds: the BG3 tile number of each slot
; (W top tiles, then W bottom tiles). See tools/vwf_slots.py.

    .section VWFSlotsSection

      ; UnitList: the unit list (unit_window.asm): 11 rows drawn, the 10 in view and one below (VWF_UNIT_LIST_ROWS), slot = line mod 11. 694 tiles free, 66 left over.

      aVWFUnitListNameSlots ; 11 slots of 6 tiles by 2
        .word 208, 80, 656, 754, 341, 485, 128, 140, 152, 164, 176

      aVWFUnitListNameSlotsWidth = 6

      aVWFUnitListPageSlots ; 11 slots of 8 tiles by 2
        .word 224, 720, 736, 384, 400, 416, 432, 448, 464, 96, 112

      aVWFUnitListPageSlotsWidth = 8

      aVWFUnitListSkillsSortSlot ; 1 slots of 5 tiles by 2
        .word 501

      aVWFUnitListSkillsSortSlotWidth = 5

      aVWFUnitListSortLabelSlot ; 1 slots of 5 tiles by 2
        .word 514

      aVWFUnitListSortLabelSlotWidth = 5

      aVWFUnitListHeadingW5Slots ; 4 slots of 5 tiles by 2
        .word 524, 534, 544, 554

      aVWFUnitListHeadingW5SlotsWidth = 5

      aVWFUnitListHeadingW4Slots ; 4 slots of 4 tiles by 2
        .word 358, 374, 564, 572

      aVWFUnitListHeadingW4SlotsWidth = 4

      aVWFUnitListHeadingW3Slots ; 12 slots of 3 tiles by 2
        .word 256, 240, 248, 580, 586, 592, 598, 604, 610, 616, 622, 628

      aVWFUnitListHeadingW3SlotsWidth = 3

      aVWFUnitListHeadingW6Slots ; 1 slots of 6 tiles by 2
        .word 188

      aVWFUnitListHeadingW6SlotsWidth = 6

      aVWFUnitListTitleSlots ; 6 slots of 12 tiles by 2
        .word 317, 1, 25, 49, 672, 696

      aVWFUnitListTitleSlotsWidth = 12

      ; Map: the map screen (unit and terrain windows, battle forecast, map battle HUD, phase banner, minimap, popups). 276 tiles free, 132 left over.

      aVWFMapUnitWindowSlot ; 1 slots of 7 tiles by 2
        .word 80

      aVWFMapUnitWindowSlotWidth = 7

      aVWFMapTerrainWindowSlot ; 1 slots of 7 tiles by 2
        .word 128

      aVWFMapTerrainWindowSlotWidth = 7

      aVWFMapForecastNameSlot ; 1 slots of 8 tiles by 2
        .word 224

      aVWFMapForecastNameSlotWidth = 8

      aVWFMapForecastClassSlot ; 1 slots of 8 tiles by 2
        .word 37

      aVWFMapForecastClassSlotWidth = 8

      aVWFMapForecastItemSlot ; 1 slots of 8 tiles by 2
        .word 53

      aVWFMapForecastItemSlotWidth = 8

      aVWFMapBattleNameSlots ; 2 slots of 8 tiles by 2
        .word 96, 112

      aVWFMapBattleNameSlotsWidth = 8

      aVWFMapOverlaySlot ; 1 slots of 18 tiles by 2
        .word 1

      aVWFMapOverlaySlotWidth = 18

      ; StatusScreen: the status screen (status_screen.asm): summary, 7 inventory slots, personal data, 28 permanent labels, and mutually exclusive item/skill detail + description box. 690 tiles free, 100 left over.

      aVWFStatusNameSlot ; 1 slots of 6 tiles by 2
        .word 65

      aVWFStatusNameSlotWidth = 6

      aVWFStatusClassSlot ; 1 slots of 8 tiles by 2
        .word 337

      aVWFStatusClassSlotWidth = 8

      aVWFStatusInventorySlots ; 7 slots of 8 tiles by 2
        .word 224, 176, 384, 400, 430, 446, 462

      aVWFStatusInventorySlotsWidth = 8

      aVWFStatusCommanderSlot ; 1 slots of 6 tiles by 2
        .word 192

      aVWFStatusCommanderSlotWidth = 6

      aVWFStatusLoverFactionSlot ; 1 slots of 8 tiles by 2
        .word 1

      aVWFStatusLoverFactionSlotWidth = 8

      aVWFStatusTalkSlot ; 1 slots of 6 tiles by 2
        .word 208

      aVWFStatusTalkSlotWidth = 6

      aVWFStatusConditionSlot ; 1 slots of 6 tiles by 2
        .word 416

      aVWFStatusConditionSlotWidth = 6

      aVWFStatusDetailNameSlot ; 1 slots of 8 tiles by 2
        .word 17

      aVWFStatusDetailNameSlotWidth = 8

      aVWFStatusDescSlot ; 1 slots of 40 tiles by 2
        .word 96

      aVWFStatusDescSlotWidth = 40

      aVWFStatusLabelW6Slots ; 1 slots of 6 tiles by 2
        .word 80

      aVWFStatusLabelW6SlotsWidth = 6

      aVWFStatusLabelW5Slots ; 6 slots of 5 tiles by 2
        .word 501, 321, 485, 673, 737, 747

      aVWFStatusLabelW5SlotsWidth = 5

      aVWFStatusLabelW4Slots ; 8 slots of 4 tiles by 2
        .word 358, 374, 757, 513, 521, 529, 537, 545

      aVWFStatusLabelW4SlotsWidth = 4

      aVWFStatusLabelW3Slots ; 13 slots of 3 tiles by 2
        .word 256, 478, 240, 553, 559, 565, 571, 577, 583, 589, 595, 601, 607

      aVWFStatusLabelW3SlotsWidth = 3

      aVWFStatusTitleSlots ; 5 slots of 8 tiles by 2
        .word 33, 49, 689, 705, 721

      aVWFStatusTitleSlotsWidth = 8

      aVWFStatusLvHpSlots ; 2 slots of 2 tiles by 2
        .word 368, 331

      aVWFStatusLvHpSlotsWidth = 2

      ; MapItemList: map item lists and inventory-full menus (item_list.asm, inventory_full.asm, procItemDescriptionBox): 7 item slots and 4 wrapped 8-tile description rows (row 0 shared with received-item window). 276 tiles free, 100 left over.

      aVWFMapItemListSlots ; 7 slots of 8 tiles by 2
        .word 224, 1, 17, 33, 49, 96, 112

      aVWFMapItemListSlotsWidth = 8

      aVWFMapItemDescRowSlots ; 4 slots of 8 tiles by 2
        .word 128, 144, 160, 176

      aVWFMapItemDescRowSlotsWidth = 8

      ; DataWindow: the data window (data_window.asm): chapter goal, up to 7 armies (faction, leader, relation), fixed labels, detail empty message (detail fields reuse LeaderSlots) and the chapter title (two strips of up to 30 tiles); tiles 384-511, the jpn build's dialogue-drawn title, are free. 649 tiles free, 111 left over.

      aVWFDataArmySlots ; 7 slots of 8 tiles by 2
        .word 61, 224, 513, 545, 577, 609, 641

      aVWFDataArmySlotsWidth = 8

      aVWFDataLeaderSlots ; 7 slots of 8 tiles by 2
        .word 673, 705, 737, 96, 112, 128, 144

      aVWFDataLeaderSlotsWidth = 8

      aVWFDataRelationSlots ; 7 slots of 6 tiles by 2
        .word 417, 208, 80, 529, 561, 593, 625

      aVWFDataRelationSlotsWidth = 6

      aVWFDataChapterGoalSlot ; 1 slots of 16 tiles by 2
        .word 385

      aVWFDataChapterGoalSlotWidth = 16

      aVWFDataGoalLabelSlot ; 1 slots of 4 tiles by 2
        .word 358

      aVWFDataGoalLabelSlotWidth = 4

      aVWFDataTurnLabelSlot ; 1 slots of 4 tiles by 2
        .word 374

      aVWFDataTurnLabelSlotWidth = 4

      aVWFDataArmyLabelSlot ; 1 slots of 4 tiles by 2
        .word 753

      aVWFDataArmyLabelSlotWidth = 4

      aVWFDataLeaderLabelSlot ; 1 slots of 6 tiles by 2
        .word 657

      aVWFDataLeaderLabelSlotWidth = 6

      aVWFDataRelationLabelSlot ; 1 slots of 5 tiles by 2
        .word 689

      aVWFDataRelationLabelSlotWidth = 5

      aVWFDataUnitsLabelSlot ; 1 slots of 5 tiles by 2
        .word 721

      aVWFDataUnitsLabelSlotWidth = 5

      aVWFDataDetailEmptySlot ; 1 slots of 11 tiles by 2
        .word 490

      aVWFDataDetailEmptySlotWidth = 11

      aVWFDataChapterTitleSlots ; 2 slots of 30 tiles by 2
        .word 1, 430

      aVWFDataChapterTitleSlotsWidth = 30

      ; SkillWindow: the skill window (skill_window.asm): selected skill name, 30-tile description, up to 24 skill holder names, 18 skill list rows, 3 shared types, and no-holders label. 712 tiles free, 80 left over.

      aVWFSkillNameSlot ; 1 slots of 8 tiles by 2
        .word 61

      aVWFSkillNameSlotWidth = 8

      aVWFSkillDescSlot ; 1 slots of 30 tiles by 2
        .word 1

      aVWFSkillDescSlotWidth = 30

      aVWFSkillHolderSlots ; 24 slots of 6 tiles by 2
        .word 208, 80, 314, 326, 338, 96, 108, 120, 132, 144, 156, 168, 180, 192, 384, 396, 408, 420, 432, 444, 456, 468, 480, 492

      aVWFSkillHolderSlotsWidth = 6

      aVWFSkillListRowW6Slots ; 5 slots of 6 tiles by 2
        .word 504, 516, 528, 540, 552

      aVWFSkillListRowW6SlotsWidth = 6

      aVWFSkillListRowW5Slots ; 6 slots of 5 tiles by 2
        .word 636, 646, 656, 666, 676, 686

      aVWFSkillListRowW5SlotsWidth = 5

      aVWFSkillListRowW4Slots ; 6 slots of 4 tiles by 2
        .word 358, 374, 696, 704, 712, 720

      aVWFSkillListRowW4SlotsWidth = 4

      aVWFSkillListRowW3Slots ; 1 slots of 3 tiles by 2
        .word 256

      aVWFSkillListRowW3SlotsWidth = 3

      aVWFSkillListTypeSlots ; 3 slots of 6 tiles by 2
        .word 564, 576, 588

      aVWFSkillListTypeSlotsWidth = 6

      aVWFSkillNoHoldersSlot ; 1 slots of 11 tiles by 2
        .word 224

      aVWFSkillNoHoldersSlotWidth = 11

      aVWFSkillHeaderSlots ; 2 slots of 6 tiles by 2
        .word 600, 612

      aVWFSkillHeaderSlotsWidth = 6

      aVWFSkillTitleSlot ; 1 slots of 6 tiles by 2
        .word 624

      aVWFSkillTitleSlotWidth = 6

      ; ReviveScreen: the revive screen (revive_screen.asm): up to 24 dead unit names (8 tiles wide) and confirmation name; BG3 tiles 384-767 are empty VRAM. 651 tiles free, 211 left over.

      aVWFReviveNameSlots ; 24 slots of 8 tiles by 2
        .word 224, 545, 577, 609, 641, 673, 705, 737, 1, 17, 33, 49, 96, 112, 128, 144, 160, 176, 384, 400, 416, 432, 448, 464

      aVWFReviveNameSlotsWidth = 8

      aVWFReviveConfirmNameSlot ; 1 slots of 8 tiles by 2
        .word 480

      aVWFReviveConfirmNameSlotWidth = 8

      aVWFRevivePromptSlot ; 1 slots of 12 tiles by 2
        .word 513

      aVWFRevivePromptSlotWidth = 12

      aVWFReviveYesNoSlot ; 1 slots of 8 tiles by 2
        .word 496

      aVWFReviveYesNoSlotWidth = 8

      ; ItemWindow: the item window (item_window.asm): 13 visible/scrolling item and owner rows, selected item name, 4 weapon stat labels, and 6x8 description box. 652 tiles free, 78 left over.

      aVWFItemListItemSlots ; 13 slots of 8 tiles by 2
        .word 224, 1, 17, 33, 49, 689, 705, 721, 737, 96, 112, 128, 144

      aVWFItemListItemSlotsWidth = 8

      aVWFItemListOwnerSlots ; 13 slots of 6 tiles by 2
        .word 500, 65, 192, 208, 80, 484, 513, 673, 753, 529, 541, 553, 565

      aVWFItemListOwnerSlotsWidth = 6

      aVWFItemInfoNameSlot ; 1 slots of 8 tiles by 2
        .word 160

      aVWFItemInfoNameSlotWidth = 8

      aVWFItemInfoDescSlot ; 1 slots of 48 tiles by 2
        .word 385

      aVWFItemInfoDescSlotWidth = 48

      aVWFItemStatLabelSlots ; 4 slots of 4 tiles by 2
        .word 358, 374, 627, 635

      aVWFItemStatLabelSlotsWidth = 4

      aVWFItemHeaderSlots ; 2 slots of 5 tiles by 2
        .word 577, 587

      aVWFItemHeaderSlotsWidth = 5

      aVWFItemSortSlots ; 3 slots of 5 tiles by 2
        .word 597, 607, 617

      aVWFItemSortSlotsWidth = 5

      aVWFItemTitleSlot ; 1 slots of 8 tiles by 2
        .word 176

      aVWFItemTitleSlotWidth = 8

      ; OptionsMenu: the options menu (options_menu.asm): 9 option labels, 9 value slots, choice list, highlight overlay, choice caption, and 5x9 description box. 658 tiles free, 198 left over.

      aVWFOptionsLabelSlots ; 9 slots of 9 tiles by 2
        .word 186, 404, 1, 19, 37, 55, 431, 449, 467

      aVWFOptionsLabelSlotsWidth = 9

      aVWFOptionsValueSlots ; 9 slots of 6 tiles by 2
        .word 208, 80, 517, 529, 541, 553, 565, 577, 589

      aVWFOptionsValueSlotsWidth = 6

      aVWFOptionsChoiceSlot ; 1 slots of 10 tiles by 2
        .word 224

      aVWFOptionsChoiceSlotWidth = 10

      aVWFOptionsHighlightSlot ; 1 slots of 6 tiles by 2
        .word 601

      aVWFOptionsHighlightSlotWidth = 6

      aVWFOptionsCaptionSlot ; 1 slots of 10 tiles by 2
        .word 384

      aVWFOptionsCaptionSlotWidth = 10

      aVWFOptionsDescSlot ; 1 slots of 45 tiles by 2
        .word 96

      aVWFOptionsDescSlotWidth = 45

      aVWFOptionsHeaderSlots ; 2 slots of 8 tiles by 2
        .word 752, 485

      aVWFOptionsHeaderSlotsWidth = 8

      aVWFOptionsTitleSlot ; 1 slots of 8 tiles by 2
        .word 501

      aVWFOptionsTitleSlotWidth = 8

      ; CastleCourtyard: castle screen and courtyard (castle_screen.asm, courtyard.asm): castle title, info-line name/castle, condition, and unit command. 217 tiles free, 149 left over.

      aVWFCastleTitleSlot ; 1 slots of 8 tiles by 2
        .word 1

      aVWFCastleTitleSlotWidth = 8

      aVWFCastleInfoNameSlot ; 1 slots of 6 tiles by 2
        .word 116

      aVWFCastleInfoNameSlotWidth = 6

      aVWFCastleConditionSlot ; 1 slots of 6 tiles by 2
        .word 156

      aVWFCastleConditionSlotWidth = 6

      aVWFCastleCommandSlot ; 1 slots of 10 tiles by 2
        .word 96

      aVWFCastleCommandSlotWidth = 10

      aVWFCastleTurnsLeftSlot ; 1 slots of 4 tiles by 2
        .word 208

      aVWFCastleTurnsLeftSlotWidth = 4

      ; CastleFacility: castle shops, depot, augury, and arena (lists.asm, shop.asm, depot.asm, augury.asm, arena.asm): 8 list/augury rows (slots 0-3 shared with arena opponent) and 6x8 description box; tiles >= 512 reserved for keeper dialogue. 370 tiles free, 158 left over.

      aVWFCastleListRowSlots ; 8 slots of 8 tiles by 2
        .word 435, 451, 467, 96, 112, 128, 144, 160

      aVWFCastleListRowSlotsWidth = 8

      aVWFCastleDescSlot ; 1 slots of 32 tiles by 2
        .word 1

      aVWFCastleDescSlotWidth = 32

      aVWFCastleOptionBarSlot ; 1 slots of 10 tiles by 2
        .word 224

      aVWFCastleOptionBarSlotWidth = 10

      ; MapMenu: map and castle option menus (map_menu.asm rlDrawMenuOptions): up to 8 visible option rows of 7 tiles, disjoint from Map unit/terrain windows and CastleCourtyard. 188 tiles free, 76 left over.

      aVWFMapMenuOptionSlots ; 8 slots of 7 tiles by 2
        .word 142, 224, 168, 182, 17, 31, 45, 59

      aVWFMapMenuOptionSlotsWidth = 7

    .endsection VWFSlotsSection
