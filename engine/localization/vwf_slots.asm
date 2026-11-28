; Made by tools/vwf_slots.py from the jpn build and engine/battle/map_battle_hud.asm, engine/map/minimap.asm, engine/map/phase_banner.asm, engine/map/popups.asm, engine/map/windows.asm, engine/menus/battle_forecast.asm, engine/menus/data_window.asm, engine/menus/inventory_full.asm, engine/menus/item_list.asm, engine/menus/main_map_menu.asm, engine/menus/map_menu.asm, engine/menus/revive_screen.asm, engine/menus/skill_window.asm, engine/menus/status_screen.asm, engine/menus/unit_menu.asm, engine/menus/unit_window.asm on 2026-11-27; do not edit.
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

      ; DataWindow: the data window (data_window.asm): chapter goal, up to 7 armies (faction, leader, relation), and selected army details; tiles 384-511 reserved for 16px chapter title. 524 tiles free, 136 left over.

      aVWFDataArmySlots ; 7 slots of 8 tiles by 2
        .word 224, 513, 545, 577, 609, 641, 673

      aVWFDataArmySlotsWidth = 8

      aVWFDataLeaderSlots ; 7 slots of 8 tiles by 2
        .word 705, 737, 33, 49, 96, 112, 128

      aVWFDataLeaderSlotsWidth = 8

      aVWFDataRelationSlots ; 7 slots of 6 tiles by 2
        .word 65, 192, 208, 80, 529, 561, 593

      aVWFDataRelationSlotsWidth = 6

      aVWFDataChapterGoalSlot ; 1 slots of 16 tiles by 2
        .word 1

      aVWFDataChapterGoalSlotWidth = 16

      aVWFDataDetailFactionSlot ; 1 slots of 8 tiles by 2
        .word 144

      aVWFDataDetailFactionSlotWidth = 8

      aVWFDataDetailCastleSlot ; 1 slots of 8 tiles by 2
        .word 160

      aVWFDataDetailCastleSlotWidth = 8

      aVWFDataDetailLeaderSlot ; 1 slots of 8 tiles by 2
        .word 176

      aVWFDataDetailLeaderSlotWidth = 8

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

      ; ReviveScreen: the revive screen (revive_screen.asm): up to 24 dead unit names (8 tiles wide) and confirmation name; BG3 tiles 384-767 are empty VRAM. 652 tiles free, 252 left over.

      aVWFReviveNameSlots ; 24 slots of 8 tiles by 2
        .word 224, 513, 545, 577, 609, 641, 673, 705, 737, 1, 17, 33, 49, 96, 112, 128, 144, 160, 176, 384, 400, 416, 432, 448

      aVWFReviveNameSlotsWidth = 8

      aVWFReviveConfirmNameSlot ; 1 slots of 8 tiles by 2
        .word 464

      aVWFReviveConfirmNameSlotWidth = 8

    .endsection VWFSlotsSection
