
  ; Names for the localized (LANG != "jpn") builds' menu text: see
  ; docs/MENU_TEXT_DESIGN.md and engine/localization/vwf_menu_text.asm. They
  ; define no bytes, so the jpn build is unchanged. The RAM is five words the
  ; game never reads (WRAM.h says so of each).

  ; The open slot group: the next free tile and the end of the group's tile
  ; range (exclusive), in BG3 tile numbers. The routine that draws a set of
  ; strings opens a group (sets both) and sets wVWFTileEnd to 0 again before
  ; it returns. With no group open (end 0), a menu text descriptor draws
  ; nothing.
  wVWFNextTile = aDialogue.wDialogueUnused1886        ; $001886, nothing uses it
  wVWFTileEnd  = aMapAction.wMapActionUnused7F455C    ; $7F455C, nothing uses it

  ; Set when a string couldn't be queued (the DMA queue was nearly full), so
  ; its owner draws again next frame.
  wVWFDrawFailed = aMapAction.wEffectParam            ; $7F455A, written by map actions, never read

  ; The unit list's drawn rows: the visible top (wUnitWindowScrollPixels / 16)
  ; they were drawn for (rlVWFUnitListUpkeep).
  wVWFUnitListDrawnTop = aAIAction.wAIActionUnused7F4432 ; $7F4432, nothing uses it

  ; The unit list draws the rows from the visible top to 10 below it: ten in
  ; view and one more, so a row is drawn before it scrolls in from below. A
  ; line's slot is line mod VWF_UNIT_LIST_ROWS (engine/localization/vwf_slots.asm).
  VWF_UNIT_LIST_ROWS = 11
