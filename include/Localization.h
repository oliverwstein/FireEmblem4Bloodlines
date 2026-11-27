
  ; Names for the localized (LANG != "jpn") builds' menu text: see
  ; docs/MENU_TEXT_DESIGN.md and engine/localization/vwf_menu_text.asm. They
  ; define no bytes, so the jpn build is unchanged.

  ; The open slot group: the next free tile and the end of the group's tile
  ; range (exclusive), in BG3 tile numbers. A group is open only while the
  ; routine that draws its strings runs; it sets both, and sets wVWFTileEnd
  ; to 0 again before it returns. With no group open (end 0), a menu text
  ; descriptor draws nothing. Two words nothing in the game uses.
  wVWFNextTile = aDialogue.wDialogueUnused1886   ; $001886
  wVWFTileEnd  = aMapAction.wMapActionUnused7F455C ; $7F455C

  ; Slot groups. Each is a run of the menu font's tiles that only kana and
  ; kanji use (tools/mesen_screens.py --analyze), so English text can have
  ; them; tile 0 is left alone (a fill tile on several screens).
  VWF_UNIT_LIST_NAMES_START   = 96            ; rlUnitWindowDrawUnitNames
  VWF_UNIT_LIST_NAMES_END     = 205
  VWF_UNIT_LIST_CLASSES_START = 1             ; rsUnitWindowDrawPage0
  VWF_UNIT_LIST_CLASSES_END   = 78
