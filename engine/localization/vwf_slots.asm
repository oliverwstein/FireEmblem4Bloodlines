; Made by tools/vwf_slots.py from the jpn build and engine/arena/arena.asm, engine/battle/map_battle_hud.asm, engine/castle/augury.asm, engine/castle/castle_screen.asm, engine/castle/courtyard.asm, engine/castle/depot.asm, engine/castle/lists.asm, engine/castle/shop.asm, engine/map/minimap.asm, engine/map/phase_banner.asm, engine/map/popups.asm, engine/map/windows.asm, engine/menus/battle_forecast.asm, engine/menus/data_window.asm, engine/menus/inventory_full.asm, engine/menus/item_list.asm, engine/menus/item_window.asm, engine/menus/main_map_menu.asm, engine/menus/map_menu.asm, engine/menus/options_menu.asm, engine/menus/revive_screen.asm, engine/menus/skill_window.asm, engine/menus/status_screen.asm, engine/menus/unit_menu.asm, engine/menus/unit_window.asm on 2026-11-28; do not edit.
; Menu text tile slots of the localized builds: the BG3 tile number of each slot
; (W top tiles, then W bottom tiles). See tools/vwf_slots.py.

    .section VWFSlotsSection

      ; UnitList: the unit list (unit_window.asm): 11 rows drawn, the 10 in view and one below (VWF_UNIT_LIST_ROWS), slot = line mod 11. 452 tiles free, 144 left over.

      aVWFUnitListNameSlots ; 11 slots of 6 tiles by 2
        .word 528, 576, 592, 65, 208, 80, 144, 156, 168, 180, 192

      aVWFUnitListNameSlotsWidth = 6

      aVWFUnitListPageSlots ; 11 slots of 8 tiles by 2
        .word 730, 224, 317, 333, 1, 17, 33, 49, 96, 112, 128

      aVWFUnitListPageSlotsWidth = 8

      ; Map: the map screen (unit and terrain windows, battle forecast, map battle HUD, phase banner, minimap, popups). 276 tiles free, 152 left over.

      aVWFMapUnitWindowSlot ; 1 slots of 7 tiles by 2
        .word 80

      aVWFMapUnitWindowSlotWidth = 7

      aVWFMapTerrainWindowSlot ; 1 slots of 7 tiles by 2
        .word 112

      aVWFMapTerrainWindowSlotWidth = 7

      aVWFMapForecastNameSlot ; 1 slots of 8 tiles by 2
        .word 224

      aVWFMapForecastNameSlotWidth = 8

      aVWFMapForecastClassSlot ; 1 slots of 8 tiles by 2
        .word 1

      aVWFMapForecastClassSlotWidth = 8

      aVWFMapForecastItemSlot ; 1 slots of 8 tiles by 2
        .word 17

      aVWFMapForecastItemSlotWidth = 8

      aVWFMapBattleNameSlots ; 2 slots of 8 tiles by 2
        .word 33, 49

      aVWFMapBattleNameSlotsWidth = 8

      aVWFMapOverlaySlot ; 1 slots of 8 tiles by 2
        .word 96

      aVWFMapOverlaySlotWidth = 8

      ; StatusScreen: the status screen (status_screen.asm): summary, 7 inventory slots, personal data, and mutually exclusive item/skill detail + description box. 526 tiles free, 206 left over.

      aVWFStatusNameSlot ; 1 slots of 8 tiles by 2
        .word 224

      aVWFStatusNameSlotWidth = 8

      aVWFStatusClassSlot ; 1 slots of 8 tiles by 2
        .word 384

      aVWFStatusClassSlotWidth = 8

      aVWFStatusInventorySlots ; 7 slots of 8 tiles by 2
        .word 400, 430, 446, 462, 1, 17, 33

      aVWFStatusInventorySlotsWidth = 8

      aVWFStatusCommanderSlot ; 1 slots of 8 tiles by 2
        .word 49

      aVWFStatusCommanderSlotWidth = 8

      aVWFStatusLoverFactionSlot ; 1 slots of 8 tiles by 2
        .word 689

      aVWFStatusLoverFactionSlotWidth = 8

      aVWFStatusTalkSlot ; 1 slots of 8 tiles by 2
        .word 705

      aVWFStatusTalkSlotWidth = 8

      aVWFStatusConditionSlot ; 1 slots of 8 tiles by 2
        .word 721

      aVWFStatusConditionSlotWidth = 8

      aVWFStatusDetailNameSlot ; 1 slots of 8 tiles by 2
        .word 737

      aVWFStatusDetailNameSlotWidth = 8

      aVWFStatusDescSlot ; 1 slots of 48 tiles by 2
        .word 96

      aVWFStatusDescSlotWidth = 48

      ; MapItemList: map item lists and inventory-full menus (item_list.asm, inventory_full.asm, procItemDescriptionBox): 7 item slots and 4 wrapped 8-tile description rows (row 0 shared with received-item window). 276 tiles free, 100 left over.

      aVWFMapItemListSlots ; 7 slots of 8 tiles by 2
        .word 224, 1, 17, 33, 49, 96, 112

      aVWFMapItemListSlotsWidth = 8

      aVWFMapItemDescRowSlots ; 4 slots of 8 tiles by 2
        .word 128, 144, 160, 176

      aVWFMapItemDescRowSlotsWidth = 8

      ; DataWindow: the data window (data_window.asm): chapter goal, up to 7 armies (faction, leader, relation), fixed labels, and detail empty message (detail fields reuse LeaderSlots); tiles 384-511 reserved for 16px chapter title. 523 tiles free, 109 left over.

      aVWFDataArmySlots ; 7 slots of 8 tiles by 2
        .word 513, 545, 577, 609, 641, 673, 705

      aVWFDataArmySlotsWidth = 8

      aVWFDataLeaderSlots ; 7 slots of 8 tiles by 2
        .word 737, 33, 49, 96, 112, 128, 144

      aVWFDataLeaderSlotsWidth = 8

      aVWFDataRelationSlots ; 7 slots of 6 tiles by 2
        .word 65, 208, 80, 529, 561, 593, 625

      aVWFDataRelationSlotsWidth = 6

      aVWFDataChapterGoalSlot ; 1 slots of 16 tiles by 2
        .word 1

      aVWFDataChapterGoalSlotWidth = 16

      aVWFDataGoalLabelSlot ; 1 slots of 4 tiles by 2
        .word 358

      aVWFDataGoalLabelSlotWidth = 4

      aVWFDataTurnLabelSlot ; 1 slots of 4 tiles by 2
        .word 374

      aVWFDataTurnLabelSlotWidth = 4

      aVWFDataArmyLabelSlot ; 1 slots of 4 tiles by 2
        .word 721

      aVWFDataArmyLabelSlotWidth = 4

      aVWFDataLeaderLabelSlot ; 1 slots of 5 tiles by 2
        .word 657

      aVWFDataLeaderLabelSlotWidth = 5

      aVWFDataRelationLabelSlot ; 1 slots of 5 tiles by 2
        .word 689

      aVWFDataRelationLabelSlotWidth = 5

      aVWFDataUnitsLabelSlot ; 1 slots of 4 tiles by 2
        .word 753

      aVWFDataUnitsLabelSlotWidth = 4

      aVWFDataDetailEmptySlot ; 1 slots of 11 tiles by 2
        .word 224

      aVWFDataDetailEmptySlotWidth = 11

      ; SkillWindow: the skill window (skill_window.asm): selected skill name, 30-tile description, and up to 24 skill holder names (6 tiles wide). 627 tiles free, 263 left over.

      aVWFSkillNameSlot ; 1 slots of 8 tiles by 2
        .word 61

      aVWFSkillNameSlotWidth = 8

      aVWFSkillDescSlot ; 1 slots of 30 tiles by 2
        .word 1

      aVWFSkillDescSlotWidth = 30

      aVWFSkillHolderSlots ; 24 slots of 6 tiles by 2
        .word 208, 80, 624, 224, 665, 677, 689, 701, 713, 725, 96, 108, 120, 132, 144, 156, 168, 180, 192, 513, 525, 537, 549, 561

      aVWFSkillHolderSlotsWidth = 6

      ; ReviveScreen: the revive screen (revive_screen.asm): up to 24 dead unit names (8 tiles wide) and confirmation name; BG3 tiles 384-767 are empty VRAM. 651 tiles free, 251 left over.

      aVWFReviveNameSlots ; 24 slots of 8 tiles by 2
        .word 224, 513, 545, 577, 609, 641, 673, 705, 737, 1, 17, 33, 49, 96, 112, 128, 144, 160, 176, 384, 400, 416, 432, 448

      aVWFReviveNameSlotsWidth = 8

      aVWFReviveConfirmNameSlot ; 1 slots of 8 tiles by 2
        .word 464

      aVWFReviveConfirmNameSlotWidth = 8

      ; ItemWindow: the item window (item_window.asm): 13 visible/scrolling item and owner rows, selected item name, 4 weapon stat labels, and 6x8 description box. 604 tiles free, 96 left over.

      aVWFItemListItemSlots ; 13 slots of 8 tiles by 2
        .word 224, 385, 401, 417, 433, 1, 17, 33, 49, 689, 705, 721, 737

      aVWFItemListItemSlotsWidth = 8

      aVWFItemListOwnerSlots ; 13 slots of 6 tiles by 2
        .word 484, 500, 65, 192, 208, 80, 673, 753, 556, 568, 580, 592, 604

      aVWFItemListOwnerSlotsWidth = 6

      aVWFItemInfoNameSlot ; 1 slots of 8 tiles by 2
        .word 540

      aVWFItemInfoNameSlotWidth = 8

      aVWFItemInfoDescSlot ; 1 slots of 48 tiles by 2
        .word 96

      aVWFItemInfoDescSlotWidth = 48

      aVWFItemStatLabelSlots ; 4 slots of 4 tiles by 2
        .word 358, 374, 654, 616

      aVWFItemStatLabelSlotsWidth = 4

      ; OptionsMenu: the options menu (options_menu.asm): 9 option labels, 9 value slots, choice list, highlight overlay, choice caption, and 5x9 description box. 636 tiles free, 224 left over.

      aVWFOptionsLabelSlots ; 9 slots of 9 tiles by 2
        .word 186, 404, 1, 19, 37, 55, 431, 449, 467

      aVWFOptionsLabelSlotsWidth = 9

      aVWFOptionsValueSlots ; 9 slots of 6 tiles by 2
        .word 208, 80, 485, 497, 509, 521, 533, 545, 557

      aVWFOptionsValueSlotsWidth = 6

      aVWFOptionsChoiceSlot ; 1 slots of 10 tiles by 2
        .word 224

      aVWFOptionsChoiceSlotWidth = 10

      aVWFOptionsHighlightSlot ; 1 slots of 6 tiles by 2
        .word 569

      aVWFOptionsHighlightSlotWidth = 6

      aVWFOptionsCaptionSlot ; 1 slots of 10 tiles by 2
        .word 384

      aVWFOptionsCaptionSlotWidth = 10

      aVWFOptionsDescSlot ; 1 slots of 45 tiles by 2
        .word 96

      aVWFOptionsDescSlotWidth = 45

      ; CastleCourtyard: castle screen and courtyard (castle_screen.asm, courtyard.asm): castle title, info-line name/castle, condition, and unit command. 217 tiles free, 149 left over.

      aVWFCastleTitleSlot ; 1 slots of 8 tiles by 2
        .word 1

      aVWFCastleTitleSlotWidth = 8

      aVWFCastleInfoNameSlot ; 1 slots of 8 tiles by 2
        .word 17

      aVWFCastleInfoNameSlotWidth = 8

      aVWFCastleConditionSlot ; 1 slots of 8 tiles by 2
        .word 33

      aVWFCastleConditionSlotWidth = 8

      aVWFCastleCommandSlot ; 1 slots of 10 tiles by 2
        .word 96

      aVWFCastleCommandSlotWidth = 10

      ; CastleFacility: castle shops, depot, augury, and arena (lists.asm, shop.asm, depot.asm, augury.asm, arena.asm): 8 list/augury rows (slots 0-3 shared with arena opponent) and 6x8 description box; tiles >= 512 reserved for keeper dialogue. 370 tiles free, 146 left over.

      aVWFCastleListRowSlots ; 8 slots of 8 tiles by 2
        .word 224, 435, 451, 467, 1, 17, 33, 49

      aVWFCastleListRowSlotsWidth = 8

      aVWFCastleDescSlot ; 1 slots of 48 tiles by 2
        .word 96

      aVWFCastleDescSlotWidth = 48

      ; MapMenu: map and castle option menus (map_menu.asm rlDrawMenuOptions): up to 8 visible option rows of 7 tiles, disjoint from Map unit/terrain windows and CastleCourtyard. 184 tiles free, 72 left over.

      aVWFMapMenuOptionSlots ; 8 slots of 7 tiles by 2
        .word 224, 49, 63, 126, 140, 154, 168, 182

      aVWFMapMenuOptionSlotsWidth = 7

    .endsection VWFSlotsSection
