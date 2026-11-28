
  ; Names for the localized (LANG != "jpn") builds' menu text: see
  ; docs/MENU_TEXT_DESIGN.md and engine/localization/vwf_menu_text.asm. They
  ; define no bytes, so the jpn build is unchanged.

  ; The open slot group: the next free tile and the end of the group's tile
  ; range (exclusive), in BG3 tile numbers. The routine that draws a set of
  ; strings opens a group (sets both) and sets wVWFTileEnd to 0 again before
  ; it returns. With no group open (end 0), a menu text descriptor draws
  ; nothing.
  wVWFNextTile = aDialogue.wDialogueUnused1886        ; $001886, nothing uses it
  wVWFTileEnd  = aMapAction.wMapActionUnused7F455C    ; $7F455C, nothing uses it

  ; Set when a string couldn't be queued (the DMA queue or VBlank byte budget
  ; was full), so its owner draws again next frame.
  wVWFDrawFailed = aAIAction.wAIActionUnused7F4432   ; $7F4432, nothing uses it

  ; Unit-list-only VWF state in the unused tail of the unit window's RAM block
  ; ($7F8439-$7F873F; unit_window.asm ends at $7F8438).
  wVWFUnitListDrawnTop  = $7F8440     ; visible top (wUnitWindowScrollPixels / 16)
  wVWFSlotCacheIndex    = $7F8442     ; 0 = no cache active (safe on cold boot), 1..22 = unit list slot + 1
  aVWFUnitListSlotCache = $7F8444     ; 22 entries x 4 bytes ($7F8444-$7F849B): (lR18, lR18+1)

  ; The unit list draws the rows from the visible top to 10 below it: ten in
  ; view and one more, so a row is drawn before it scrolls in from below. A
  ; line's slot is line mod VWF_UNIT_LIST_ROWS (engine/localization/vwf_slots.asm).
  VWF_UNIT_LIST_ROWS  = 11
  VWF_UNIT_LIST_SLOTS = 22

  ; Max VBlank DMA bytes queued in aDMAArray during active display before
  ; rlDrawVWFMenuTextLine defers remaining strips to the next frame. Leaves room
  ; for rsUnitWindowDrawPage0/1's $0D40 tilemap DMAs plus $0420 OAM/CGRAM.
  VWF_VBLANK_DMA_BUDGET = $0480
