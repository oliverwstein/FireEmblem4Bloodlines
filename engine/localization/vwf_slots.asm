; Made by tools/vwf_slots.py from the jpn build and engine/menus/unit_window.asm on 2026-11-27; do not edit.
; Menu text tile slots of the localized builds: the BG3 tile number of each slot
; (W top tiles, then W bottom tiles). See tools/vwf_slots.py.

    .section VWFSlotsSection

      ; UnitList: the unit list (unit_window.asm): 11 rows drawn, the 10 in view and one below (VWF_UNIT_LIST_ROWS), slot = line mod 11. 459 tiles free, 151 left over.

      aVWFUnitListNameSlots ; 11 slots of 6 tiles by 2
        .word 528, 576, 592, 65, 208, 80, 144, 156, 168, 180, 192

      aVWFUnitListNameSlotsWidth = 6

      aVWFUnitListPageSlots ; 11 slots of 8 tiles by 2
        .word 730, 224, 317, 333, 1, 17, 33, 49, 96, 112, 128

      aVWFUnitListPageSlotsWidth = 8

    .endsection VWFSlotsSection
