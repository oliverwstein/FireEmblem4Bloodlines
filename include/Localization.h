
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

  ; Shared list slot cache and index: moved out of $7F8442-$7F849B so
  ; options_menu.asm ($7F842E-$7F8547) and item_window.asm ($7F8467+) never
  ; collide with it.
  wVWFSlotCacheIndex    = $7F456A     ; 0 = no cache active (safe on cold boot), 1..26 = list slot + 1
  aVWFSlotCache         = $7FB180     ; 26 entries x 4 bytes ($7FB180-$7FB1E7): (lR18, lR18+1), shared by unit & item lists

  ; Unit-list-only VWF state in the unused tail of the unit window's RAM block
  ; ($7F8439-$7F873F; the unit window's (unit_window/) end at $7F8438).
  wVWFUnitListDrawnTop  = $7F8440     ; visible top (wUnitWindowScrollPixels / 16)
  aVWFUnitListHeaderBuffer = $7F8450  ; $140 bytes to $7F858F: a page header with its English headings (rlVWFUnitListPageHeader)

  ; The unit list draws the rows from the visible top to 10 below it: ten in
  ; view and one more, so a row is drawn before it scrolls in from below. A
  ; line's slot is line mod VWF_UNIT_LIST_ROWS (engine/localization/vwf_slots.asm).
  VWF_UNIT_LIST_ROWS  = 11
  VWF_UNIT_LIST_SLOTS = 22

  ; The item window draws 12 visible rows + 1 scrolling in during 8px half-row scroll.
  VWF_ITEM_LIST_ROWS  = 13
  VWF_ITEM_LIST_SLOTS = 26

  ; Max VBlank DMA bytes queued in aDMAArray during active display before
  ; rlDrawVWFMenuTextLine defers remaining strips to the next frame. Leaves room
  ; for rsUnitWindowDrawPage0/1's $0D40 tilemap DMAs plus $0420 OAM/CGRAM.
  VWF_VBLANK_DMA_BUDGET = $0480

  ; The chapter title cards (engine/localization/chapter_title_cards.asm,
  ; tools/chapter_titles.py). The jpn card is one line of three tile rows, BG1
  ; rows 12-14; a localized card is two (label, then title), BG1 rows 11-16,
  ; with its own tiles from BG1 tile 512 (VRAM word $2000, free on this
  ; screen). The title slide (aChapterIntroBG1HOFSTable) gives each scanline of
  ; the card its own HDMA entry: 3 bytes for the lines above the card, 3 per
  ; card line, 3 for the end.
  .if LANG == "jpn"
    CHAPTER_INTRO_TITLE_LINES = 24
  .else
    CHAPTER_INTRO_TITLE_LINES = 48
  .endif
  CHAPTER_INTRO_HOFS_TABLE_END  = 3 + 3 * CHAPTER_INTRO_TITLE_LINES  ; $4B in jpn: the end entry
  CHAPTER_INTRO_HOFS_TABLE_SIZE = CHAPTER_INTRO_HOFS_TABLE_END + 3

  ; The title intro's captions (tools/intro_captions.py). aTitleLoadList copies
  ; each caption's tiles to VRAM word $7800 with the jpn sheet's exact size; a
  ; localized sheet is packed afresh to its own size, so the copy takes the
  ; whole 64-tile budget, up to the BG1 tilemap at $7C00. Tiles past a
  ; caption's own are whatever the decompression buffer held; its tilemap
  ; never names them. The captions are drawn centred, so every scroll in
  ; aTitleCaptionScrolls is 0.
  TITLE_CAPTION_TILES_BYTES = 64 * 32

  ; The ranking screen's grades (rsDrawRankingScreenRankings): the byte offset
  ; in aBG3TilemapBuffer of each grade's top left tile (row * $40 + column * 2).
  ; jpn sets two columns of labels four kanji wide; a localized screen has one
  ; column, each label right-aligned before its "-" (tools/label_art.py,
  ; locales/<lang>/fonts/label_art.json), as its words are wider.
  .if LANG == "jpn"
    RANKING_GRADE_TACTICS    =  7 * $40 + 14 * 2
    RANKING_GRADE_EXPERIENCE =  7 * $40 + 24 * 2
    RANKING_GRADE_SURVIVAL   =  9 * $40 + 14 * 2
    RANKING_GRADE_COMBAT     =  9 * $40 + 24 * 2
    RANKING_GRADE_OVERALL    = 13 * $40 + 23 * 2
  .else
    RANKING_GRADE_TACTICS    =  7 * $40 + 20 * 2
    RANKING_GRADE_EXPERIENCE =  9 * $40 + 20 * 2
    RANKING_GRADE_SURVIVAL   = 11 * $40 + 20 * 2
    RANKING_GRADE_COMBAT     = 13 * $40 + 20 * 2
    RANKING_GRADE_OVERALL    = 16 * $40 + 20 * 2
  .endif

  CHAPTER_TITLE_CARD_FIRST_ROW = 11
  CHAPTER_TITLE_CARD_ROWS      = 6
  CHAPTER_TITLE_CARD_VRAM_TILES = $2000   ; VRAM word address of BG1 tile 512
  CHAPTER_INTRO_BG1_TILEMAP     = $5000   ; VRAM word address (rsOpenChapterIntroScreen)
