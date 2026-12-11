; Menu text for localized builds (LANG != "jpn"; build.asm assembles this file
; only there, in bank $40). tools/menu_vwf.py turns each translated menu
; string into a 4-byte descriptor:
;
;   .byte $F0 | (bank - $40), W ; $F1..$FF (bank $41..$4F) can't start a Shift-JIS string; W = width in tiles
;   .word <>strip               ; 16-bit offset of strip in that bank (W top tiles, then W bottom tiles, 2bpp)
;   (.byte $00, $00 / padding)  ; so code that scans to a string's end still stops
;
; rlDrawMenuTextLine and rlGetMenuTextStringLength (menu_text.asm) start with a
; jml to the entry routines here, which take a descriptor and give Shift-JIS
; text back to the routine. Every hook in the vanilla code replaces
; instructions of the same size (a jsl or jml for four bytes of code): the
; banks are full, and a hook that grew its block would overwrite the next one
; (64tass doesn't warn). A descriptor's tiles come from the open slot group
; (include/Localization.h): a run of the menu font's tiles that only kana and
; kanji use, opened by the routine that draws a set of strings. See
; docs/MENU_TEXT_DESIGN.md.
;
; Bank $40 doesn't mirror low WRAM, so this code sets the data bank to $7E
; and reads the descriptor through lR18 (direct page).

    .section VWFMenuTextSection

      .al
      .xl

      rlVWFDrawMenuTextLineEntry

        .al
        .xl
        .autsiz
        .databank ?

        ; Jumped to from the start of rlDrawMenuTextLine. A descriptor goes to
        ; rlDrawVWFMenuTextLine; Shift-JIS text goes back to the routine after
        ; the four instructions the jml replaced (phb, php, phk, plb: the
        ; data bank becomes $87, the routine's bank).

        php
        lda [lR18]
        and #$00FF
        cmp #$00F1
        bcc +

          plp
          jml rlDrawVWFMenuTextLine

        +
        plp
        phb
        php
        pea #(`rlDrawMenuTextLineBody << 8) | `rlDrawMenuTextLineBody
        plb
        plb
        jml rlDrawMenuTextLineBody

        .databank 0

      rlVWFGetMenuTextStringLengthEntry

        .al
        .autsiz
        .databank ?

        ; Jumped to from the start of rlGetMenuTextStringLength. For a
        ; descriptor: wR10 = its width in tiles, and back to the caller, A and
        ; X kept. For Shift-JIS text: the four instructions the jml replaced
        ; (pha, phx, phb, php), then back to the routine.

        php
        pha
        lda [lR18]
        and #$00FF
        cmp #$00F1
        bcc +

          lda [lR18]
          xba
          and #$00FF
          sta wR10
          pla
          plp
          rtl

        +
        pla
        plp
        pha
        phx
        phb
        php
        jml rlGetMenuTextStringLengthBody

        .databank 0

      rlVWFUnitListInitAndDrawNames

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rsUnitWindowBuildList's jsl rlUnitWindowDrawUnitNames:
        ; clears the 22-slot VRAM cache, sets wVWFUnitListDrawnTop from the
        ; initial scroll position, draws the page headings into their slots, and
        ; draws the unit names.

        phx
        lda #0
        ldx #(VWF_UNIT_LIST_SLOTS * 4) - 2
        -
          sta @l aVWFSlotCache,x
          dex
          dex
          bpl -
        lda @l wUnitWindowScrollPixels
        lsr a
        lsr a
        lsr a
        lsr a
        sta @l wVWFUnitListDrawnTop
        lda #0
        sta @l wVWFDrawFailed
        sta @l wVWFSlotCacheIndex
        jsr rsVWFUnitListDrawHeadings   ; the column headings of pages 2-4 (vwf_label_runs.asm)
        plx
        jml rlUnitWindowDrawUnitNames

        .databank 0

      rlVWFDrawUnitListName

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlUnitWindowDrawUnitNames' jsl rlDrawMenuTextLine: draws
        ; the name of line wUnitWindowCurrentNameLine / 2 in its slot if the line
        ; is among the drawn rows (rlVWFOpenUnitListSlot), and nothing if not.

        phy
        lda @l wUnitWindowCurrentNameLine
        lsr a
        ldy #0
        jsl rlVWFOpenUnitListSlot
        ply
        bcs +

          jsl rlDrawMenuTextLine
          lda #0
          sta @l wVWFTileEnd
          sta @l wVWFSlotCacheIndex

        +
        rtl

        .databank 0

      rlVWFDrawUnitListClass

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rsUnitWindowDrawPage0's jsl rlDrawMenuTextLine for the
        ; class: line wR15, in its page slot if drawn.

        phy
        lda wR15
        ldy #2
        jsl rlVWFOpenUnitListSlot
        ply
        bcs +

          jsl rlDrawMenuTextLine
          lda #0
          sta @l wVWFTileEnd
          sta @l wVWFSlotCacheIndex

        +
        rtl

        .databank 0

      rlVWFDrawUnitListWeapon

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rsUnitWindowDrawPage1's jsl rlDrawMenuTextLine for the
        ; equipped weapon: line wR15 / 2, in its page slot if drawn.

        phy
        lda wR15
        lsr a
        ldy #2
        jsl rlVWFOpenUnitListSlot
        ply
        bcs +

          jsl rlDrawMenuTextLine
          lda #0
          sta @l wVWFTileEnd
          sta @l wVWFSlotCacheIndex

        +
        rtl

        .databank 0

      rlDrawVWFMenuTextLine

        .al
        .xl
        .autsiz
        .databank ?

        ; Entered by jml from rlVWFDrawMenuTextLineEntry when [lR18] is a descriptor, and
        ; returns to its caller, keeping what it keeps (X, Y, wR0-wR2, lR18).
        ; X = row (high byte) and column of the first tile in the tilemap that
        ; lMapMenuTilemapRAMEntryPointer describes, as for rlDrawMenuTextLine.
        ; Takes 2W tiles from the open slot group, writes the W top tiles'
        ; tilemap entries and the W bottom tiles' a row below them
        ; (aCurrentTilemapInfo + tile), and queues the strip's upload to those
        ; tiles. With no group open, or no room left in it, draws nothing.

        phb
        php
        rep #$30
        phx
        phy
        lda wR0
        pha
        lda wR1
        pha
        lda wR2
        pha
        lda wR3
        pha
        lda wR4
        pha
        lda wR5
        pha
        lda lR18
        pha
        lda lR18+1
        pha
        lda lR23
        pha
        lda lR23+1
        pha
        stx wR1

        pea #$7E7E
        plb
        plb

        .databank $7E

        ; W and 2W, and check whether the open slot group fits 2W tiles.
        ldy #1
        lda [lR18],y
        and #$00FF
        sta wR3
        asl a
        sta wR5
        lda @l wVWFNextTile
        sta wR4
        clc
        adc wR5
        cmp @l wVWFTileEnd
        beq +
        bcc +

          jmp _End

        +
        ; In forced blank, always upload (flush aDMAArray first if nearly full).
        lda bBufferINIDISP,b
        and #$0080
        beq +

          lda wDMAArrayPosition,b
          cmp #$100 - 9 - 1
          bcc _FlushDone
            jsl rlProcessDMAStructArray
          _FlushDone
          jmp _DoUpload

        +
        ; If a unit-list slot cache entry matches this descriptor, reuse its
        ; VRAM tiles and skip the DMA upload. When wVWFSlotCacheIndex == 0
        ; (uncached one-shot callers such as map windows), skip both the cache
        ; and the unit-list VBlank byte-budget deferral.
        lda @l wVWFSlotCacheIndex
        beq _CheckQueueOnly

        dec a
        asl a
        asl a
        tax
        lda @l aVWFSlotCache,x
        cmp lR18
        bne _CheckBudget
        lda @l aVWFSlotCache+2,x
        cmp lR18+1
        bne _CheckBudget

          lda wR4
          clc
          adc wR5
          sta @l wVWFNextTile
          jsr _WriteTilemapEntries
          jmp _End

        _CheckQueueOnly
        lda wDMAArrayPosition,b
        cmp #$100 - 9 - 1
        bcs _QueueFull
        bra _DoUpload

        _CheckBudget
        ; Screen is on and we need to upload. Check both the 28-entry queue
        ; limit and the VBlank DMA byte budget BEFORE touching wVWFNextTile or
        ; the tilemap, so a deferred strip never leaves stale tilemap entries.
        lda wDMAArrayPosition,b
        cmp #$100 - 9 - 1             ; aDMAArray is $100 bytes; an entry and the end byte
        bcs _QueueFull

        stz wR0                       ; total bytes already queued in aDMAArray
        ldy #0

          _SumLoop
          cpy wDMAArrayPosition,b
          bcs _SumDone
          lda aDMAArray,b,y
          and #$00FF
          beq _SumDone
          pha
          lda aDMAArray+4,b,y         ; all 4 DMA entry types store byte count at +4
          clc
          adc wR0
          sta wR0
          pla
          cmp #1
          beq _Step7
          cmp #4
          beq _Step11
          tya
          clc
          adc #9
          tay
          bra _SumLoop

          _Step7
          tya
          clc
          adc #7
          tay
          bra _SumLoop

          _Step11
          tya
          clc
          adc #11
          tay
          bra _SumLoop

        _SumDone
        lda wR5
        asl a
        asl a
        asl a
        asl a                         ; 2W * 16 bytes
        clc
        adc wR0
        cmp #VWF_VBLANK_DMA_BUDGET + 1
        bcc _DoUpload

        _QueueFull
        lda #1
        sta @l wVWFDrawFailed
        jmp _End

        _DoUpload
        lda wR4
        clc
        adc wR5
        sta @l wVWFNextTile
        jsr _WriteTilemapEntries

        lda wR5
        asl a
        asl a
        asl a
        asl a
        sta wR0

        lda bBufferBG34NBA,b
        and #$000F                    ; BG3 tile base, in $1000-word steps
        xba
        asl a
        asl a
        asl a
        asl a
        sta wR1
        lda wR4
        asl a
        asl a
        asl a
        clc
        adc wR1
        sta wR1

        ; Record original descriptor pointer in slot cache before overwriting lR18.
        lda @l wVWFSlotCacheIndex
        beq +
        dec a
        asl a
        asl a
        tax
        lda lR18
        sta @l aVWFSlotCache,x
        lda lR18+1
        sta @l aVWFSlotCache+2,x

        +
        ldy #2
        lda [lR18],y
        pha
        lda [lR18]
        and #$000F
        ora #$0040
        sep #$20
        sta lR18+2
        rep #$20
        pla
        sta lR18
        jsl rlDMAByPointer

        _End
        lda #0
        sta @l wVWFSlotCacheIndex
        pla
        sta lR23+1
        pla
        sta lR23
        pla
        sta lR18+1
        pla
        sta lR18
        pla
        sta wR5
        pla
        sta wR4
        pla
        sta wR3
        pla
        sta wR2
        pla
        sta wR1
        pla
        sta wR0
        ply
        plx
        plp
        plb
        rtl

      _WriteTilemapEntries

        .al
        .xl
        .databank $7E

        ; Writes W top tilemap entries (tile wR4 + i) over W bottom entries
        ; (tile wR4 + W + i) at position wR1 in lMapMenuTilemapRAMEntryPointer.
        ; Clobbers wR0, wR2, lR23, Y.

        lda lMapMenuTilemapRAMEntryPointer,b
        sta lR23
        lda lMapMenuTilemapRAMEntryPointer+1,b
        sta lR23+1
        ldy #structMapMenuTilemapData.Width
        lda [lR23],y
        and #$00FF
        sta wR2
        ldy #structMapMenuTilemapData.TilesPointer
        lda [lR23],y
        sta wR0
        iny
        lda [lR23],y
        sta lR23+1
        lda wR0
        sta lR23

        sep #$20
        lda wR1+1
        sta @l WRMPYA
        lda wR2
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        sta wR0
        lda wR1
        and #$00FF
        clc
        adc wR0
        asl a
        tay
        lda wR2
        asl a
        sta wR2

        stz wR0

          _Entry
          lda aCurrentTilemapInfo,b
          clc
          adc wR4
          adc wR0
          sta [lR23],y
          phy
          pha
          tya
          clc
          adc wR2
          tay
          pla
          clc
          adc wR3
          sta [lR23],y
          ply
          iny
          iny
          inc wR0
          lda wR0
          cmp wR3
          bcc _Entry

        rts

        .databank 0

      rlVWFOpenUnitListSlot

        .al
        .xl
        .autsiz
        .databank ?

        ; A = a unit list line (0-23), Y = 0 for its name, 2 for its page
        ; column. If the line is among the drawn rows (from the visible top,
        ; wUnitWindowScrollPixels / 16, to VWF_UNIT_LIST_ROWS - 1 below it),
        ; opens its slot (line mod VWF_UNIT_LIST_ROWS, vwf_slots.asm), sets
        ; wVWFSlotCacheIndex, and clears carry; else sets carry, clears
        ; wVWFSlotCacheIndex to $FFFF, and opens nothing. Keeps X and Y.

        phx
        phy
        pha
        lda @l wUnitWindowScrollPixels
        lsr a
        lsr a
        lsr a
        lsr a
        eor #$FFFF
        inc a
        clc
        adc 1,s                         ; line - top
        cmp #VWF_UNIT_LIST_ROWS
        bcs _NotDrawn                   ; above the top it's negative: large unsigned

        lda 1,s
        -
          cmp #VWF_UNIT_LIST_ROWS
          bcc +
          sbc #VWF_UNIT_LIST_ROWS
          bra -
        +
        pha                             ; save slot (0..10)
        asl a
        tax
        lda 5,s                         ; Y arg (0 = name, 2 = page)
        bne _Page

          lda 1,s
          inc a                         ; 1..11
          sta @l wVWFSlotCacheIndex
          lda @l aVWFUnitListNameSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFUnitListNameSlotsWidth
          bra _Open

        _Page
          lda 1,s
          clc
          adc #VWF_UNIT_LIST_ROWS + 1   ; 12..22
          sta @l wVWFSlotCacheIndex
          lda @l aVWFUnitListPageSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFUnitListPageSlotsWidth

        _Open
        sta @l wVWFTileEnd
        pla                             ; pop slot
        pla
        ply
        plx
        clc
        rtl

        _NotDrawn
        lda #0
        sta @l wVWFSlotCacheIndex
        pla
        ply
        plx
        sec
        rtl

        .databank 0

      rlVWFUnitListUpkeep

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlUnitWindowHandleInput's jsl rlUnitWindowRenderUnitSwapCursors
        ; (each frame without a sort selection), which it jumps to at the end.
        ; When the visible top
        ; (wUnitWindowScrollPixels / 16) isn't the one the rows were drawn for,
        ; or a string couldn't be queued (wVWFDrawFailed), draws the names and
        ; the current page again (rlUnitWindowDrawPage uploads the tilemap),
        ; while no fade, page turn or sort selection is running. A line scroll
        ; moves 8 pixels a frame: going down, the top changes when the row
        ; that leaves is out of view; going up, on the first frame, and the
        ; row coming in takes the slot of the hidden row below.

        lda @l wUnitWindowAction
        ora @l wUnitWindowPageScrollFlag
        bne _End

        lda @l wUnitWindowScrollPixels
        lsr a
        lsr a
        lsr a
        lsr a
        cmp @l wVWFUnitListDrawnTop
        bne +

          lda @l wVWFDrawFailed
          beq _End

        +
        lda @l wUnitWindowScrollPixels
        lsr a
        lsr a
        lsr a
        lsr a
        sta @l wVWFUnitListDrawnTop
        lda #0
        sta @l wVWFDrawFailed
        jsl rlUnitWindowDrawUnitNames
        jsl rlUnitWindowDrawPage

        _End
        jml rlUnitWindowRenderUnitSwapCursors

        .databank 0

      ; Map screen VWF wrappers (called via 4-byte jsl hooks; slots in vwf_slots.asm).
      ; Each opens its fixed slot with wVWFSlotCacheIndex = 0, calls the vanilla drawer,
      ; and closes wVWFTileEnd = 0.

      rlVWFDrawMapUnitName

        .al
        .xl
        .autsiz
        .databank ?

        ; The name stays in the Ark names face: the window's HP line below it is
        ; 8 px art (aUnitWindowHPLabelTiles, small digits), and menu-8x16 dwarfs it.
        lda @l aVWFMapUnitWindowSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapUnitWindowSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapTerrainName

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapTerrainWindowSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapTerrainWindowSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastName

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapForecastNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawSelectedUnitNameInMapMenu
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastClass

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapForecastClassSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastClassSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawSelectedUnitClassInMapMenu
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastItem

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapForecastItemSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastItemSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawItemNameInMapMenu
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastStatus

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapForecastStatusSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastStatusSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; A = label slot index (0..2), X = row/col, lR18 = text pointer.
        phx
        asl a
        tax
        lda @l aVWFMapForecastLabelSlots,x
        plx
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastLabelSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastTag

        .al
        .xl
        .autsiz
        .databank ?

        ; A = tag slot index (0..1), X = row/col, lR18 = text pointer.
        phx
        asl a
        tax
        lda @l aVWFMapForecastTagSlots,x
        plx
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastTagSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawForecastSkill

        .al
        .xl
        .autsiz
        .databank ?

        ; A = skill slot index (0..3), X = row/col, lR18 = text pointer.
        phx
        asl a
        tax
        lda @l aVWFMapForecastSkillSlots,x
        plx
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapForecastSkillSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapBattleName

        .al
        .xl
        .autsiz
        .databank ?

        phx
        jsl rlGetMapMenuType
        cmp #$0004
        beq +
          lda @l aVWFMapBattleNameSlots
          bra ++
        +
          lda @l aVWFMapBattleNameSlots + 2
        +
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapBattleNameSlotsWidth
        sta @l wVWFTileEnd
        plx
        jsl rlDrawSelectedUnitNameInMapMenu
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapOverlayLine

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapOverlaySlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapOverlaySlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapOverlayTwoLines

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapOverlaySlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapOverlaySlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawTwoMapMenuTextLines
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFToneName

        .al
        .xl
        .autsiz
        .databank ?

        ; If lR18 points at an entry of a name table that has a tone copy
        ; (aCharacterNames, aFactionNames, aCastleNames: bank $83),
        ; points it at the same entry of the copy (aToneCharacterNames and on,
        ; build.asm), so the name draws in the menu-8x16 tone sheet. The status
        ; screen's names and the castle screen's title call it; other pointers
        ; (a fixed string such as "----") stay as they are.
        ; rlVWFToneCastleName does the same for castle names alone (the
        ; courtyard's info line, which shows unit names too).

        php
        phx
        ldx #0
        bra rlVWFToneNameFromTable

      rlVWFToneCastleName

        .al
        .xl
        .autsiz
        .databank ?

        php
        phx
        ldx #2 * 6

      rlVWFToneNameFromTable

        ; X: the offset in aVWFToneNameTables of the first table to try.

        lda lR18+1
        and #$FF00
        cmp #(`aCharacterNames)<<8
        bne _Done

        _Next
        lda lR18
        sec
        sbc @l aVWFToneNameTables,x
        cmp @l aVWFToneNameTables+2,x
        bcc _Found

        txa
        clc
        adc #6
        tax
        cpx #aVWFToneNameTablesEnd - aVWFToneNameTables
        bcc _Next
        bra _Done

        _Found
        clc
        adc @l aVWFToneNameTables+4,x
        sta lR18
        lda lR18+1
        and #$00FF
        ora #(`aToneCharacterNames)<<8
        sta lR18+1

        _Done
        plx
        plp
        rtl

      aVWFToneNameTables

        ; Per table: its start, its size, and its copy's start.

        .word <>aCharacterNames, aToneCharacterNamesEnd - aToneCharacterNames, <>aToneCharacterNames
        .word <>aFactionNames, aToneFactionNamesEnd - aToneFactionNames, <>aToneFactionNames
        .word <>aCastleNames, aToneCastleNamesEnd - aToneCastleNames, <>aToneCastleNames

      aVWFToneNameTablesEnd

      .cerror `aFactionNames != `aCharacterNames || `aCastleNames != `aCharacterNames, "rlVWFToneName: the name tables are in one bank"
      .cerror `aToneFactionNames != `aToneCharacterNames || `aToneCastleNamesEnd != `aToneCharacterNames, "rlVWFToneName: the tone copies are in one bank"

      ; Status screen VWF wrappers (called via 4-byte jsl hooks; slots in vwf_slots.asm).
      ; Each opens its fixed slot with wVWFSlotCacheIndex = 0, calls rlDrawMenuTextLine,
      ; and closes wVWFTileEnd = 0.

      rlVWFDrawStatusName

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlVWFToneName
        lda @l aVWFStatusNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusClass

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFStatusClassSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusClassSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusInventoryItem

        .al
        .xl
        .autsiz
        .databank ?

        phx
        tya
        dec a
        asl a
        tax
        lda @l aVWFStatusInventorySlots,x
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusInventorySlotsWidth
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusCommander

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlVWFToneName
        lda @l aVWFStatusCommanderSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusCommanderSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusLoverOrFaction

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlVWFToneName
        lda @l aVWFStatusLoverFactionSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusLoverFactionSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusTalkPartner

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlVWFToneName
        lda @l aVWFStatusTalkSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusTalkSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusTalkPartnerSlice

        .al
        .xl
        .autsiz
        .databank ?

        ; A = max tile width, Y = tile offset in aVWFStatusTalkSlot, X = row/col, lR18 = name ptr.
        asl a
        pha                             ; 1,s = 2 * maxWidth
        tya
        asl a
        clc
        adc @l aVWFStatusTalkSlot
        sta @l wVWFNextTile
        clc
        adc 1,s
        sta @l wVWFTileEnd
        pla
        jsl rlVWFToneName
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusCondition

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFStatusConditionSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusConditionSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      aVWFStatusConditionPointers

        ; In place of aConditionNamePointers on the status screen: the same
        ; conditions in the status screen's own strings, drawn in the regular
        ; menu-8x16 sheet (the courtyard's 6-tile field takes the narrow one).

        .long aVWFStatusConditionHealthyText
        .long aVWFStatusConditionCuredText
        .long aVWFStatusConditionFreelancerText
        .long aVWFStatusConditionCaptiveText
        .long aVWFStatusConditionSilenceText
        .long aVWFStatusConditionSleepText
        .long aVWFStatusConditionBerserkText

      aVWFStatusConditionHealthyText .text strStatusScreenConditionHealthyText
      aVWFStatusConditionCuredText .text strStatusScreenConditionCuredText
      aVWFStatusConditionFreelancerText .text strStatusScreenConditionFreelancerText
      aVWFStatusConditionCaptiveText .text strStatusScreenConditionCaptiveText
      aVWFStatusConditionSilenceText .text strStatusScreenConditionSilenceText
      aVWFStatusConditionSleepText .text strStatusScreenConditionSleepText
      aVWFStatusConditionBerserkText .text strStatusScreenConditionBerserkText

      rlVWFDrawStatusDetailName

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFStatusDetailNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusDetailNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawStatusDesc

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFStatusDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusDescSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawStatusSummaryLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($01, $03, $05, $07); force col $13, a column left
        ; of the vanilla labels, so Attack ends clear of the weapon icon (the
        ; label font's `left` puts the ink 3 px left of where column $14 had it).
        txa
        and #$FF00
        ora #$0013
        pha
        xba
        and #$0007
        dec a
        asl a                         ; idx * 4 (0, 4, 8, 12)
        tax
        cpx #12
        beq _Avoid
        lda @l _SummarySlotTable,x
        tay
        lda @l _SummarySlotTable+2,x
        jmp rsVWFDrawStatusLabelPtrWidth

        _Avoid

        ; Avoid is three tile rows tall (label_font.json tone "tall"): 4 px
        ; down, its bottom shadow row falls on row 9. Two descriptors, the
        ; second drawn two rows down in a slot of its own. (Attack, Hit and
        ; Range put theirs on the empty top of the label below: "carry".)

        lda @l aVWFStatusSummaryLabelSlots+6
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusSummaryLabelSlotsWidth
        sta @l wVWFTileEnd
        lda 1,s
        tax
        jsl rlDrawMenuTextLine
        lda lR18
        clc
        adc #4
        sta lR18
        lda @l aVWFStatusSummaryLabelSlots+8
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusSummaryLabelSlotsWidth
        sta @l wVWFTileEnd
        pla
        clc
        adc #$0200
        tax
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      _SummarySlotTable
        .word <>aVWFStatusSummaryLabelSlots+0, 2 * aVWFStatusSummaryLabelSlotsWidth   ; Attack
        .word <>aVWFStatusSummaryLabelSlots+2, 2 * aVWFStatusSummaryLabelSlotsWidth   ; Hit
        .word <>aVWFStatusSummaryLabelSlots+4, 2 * aVWFStatusSummaryLabelSlotsWidth   ; Range
        .word <>aVWFStatusSummaryLabelSlots+6, 2 * aVWFStatusSummaryLabelSlotsWidth   ; Crit (Avoid's place)

      rlVWFDrawStatusStatLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($0D..$19, step 2); force col $05.
        txa
        and #$FF00
        ora #$0005
        pha
        xba
        and #$00FF
        sec
        sbc #$000D
        and #$00FE                    ; 2 * idx (0, 2, ..., 12)
        tax
        lda @l aVWFStatusLabelW3Slots,x
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFStatusLabelW3SlotsWidth
        jmp rsVWFDrawStatusLabelWithEnd

      rlVWFDrawStatusPersonalLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($1E..$2A, step 2); force col $02.
        txa
        and #$FF00
        ora #$0002
        pha
        xba
        and #$00FF
        sec
        sbc #$001E
        and #$00FE
        asl a                         ; 4 * idx (0..24)
        tax
        lda @l _PersonalSlotTable,x
        tay
        lda @l _PersonalSlotTable+2,x
        jmp rsVWFDrawStatusLabelPtrWidth

      _PersonalSlotTable
        .word <>aVWFStatusLabelW6Slots+0, 2 * aVWFStatusLabelW6SlotsWidth   ; Leader
        .word <>aVWFStatusLabelW5Slots+0, 2 * aVWFStatusLabelW5SlotsWidth   ; Army / Lover
        .word <>aVWFStatusLabelW4Slots+0, 2 * aVWFStatusLabelW4SlotsWidth   ; Talk
        .word <>aVWFStatusLabelW4Slots+2, 2 * aVWFStatusLabelW4SlotsWidth   ; Move
        .word <>aVWFStatusLabelW4Slots+4, 2 * aVWFStatusLabelW4SlotsWidth   ; Gold
        .word <>aVWFStatusLabelW5Slots+2, 2 * aVWFStatusLabelW5SlotsWidth   ; Arena
        .word <>aVWFStatusLabelW6Slots+2, 2 * aVWFStatusLabelW6SlotsWidth   ; Status

      rlVWFDrawStatusWeaponLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($1E..$26, step 2); low byte is $12 (left) or $19 (right).
        phx
        txa
        and #$00FF
        cmp #$0019
        beq +
          lda #0
          bra ++
        +
          lda #20
        +
        sta wR0
        lda 1,s
        xba
        and #$00FF
        sec
        sbc #$001E
        and #$00FE
        asl a
        clc
        adc wR0
        tax
        lda @l aVWFStatusWeaponSlotTable,x
        tay
        lda @l aVWFStatusWeaponSlotTable+2,x

      rsVWFDrawStatusLabelPtrWidth
        sta wR0
        tyx
        lda @l (`aVWFStatusLabelW4Slots) << 16,x   ; the slot tables' bank; X: the slot's address in it
        sta @l wVWFNextTile
        clc
        adc wR0

      rsVWFDrawStatusLabelWithEnd
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      aVWFStatusWeaponSlotTable
        .word <>aVWFStatusLabelW4Slots+16, 2 * aVWFStatusLabelW4SlotsWidth   ; Sword
        .word <>aVWFStatusLabelW4Slots+18, 2 * aVWFStatusLabelW4SlotsWidth   ; Lance
        .word <>aVWFStatusLabelW4Slots+20, 2 * aVWFStatusLabelW4SlotsWidth   ; Axe
        .word <>aVWFStatusLabelW4Slots+22, 2 * aVWFStatusLabelW4SlotsWidth   ; Bow
        .word <>aVWFStatusLabelW4Slots+24, 2 * aVWFStatusLabelW4SlotsWidth   ; Staff
        .word <>aVWFStatusLabelW4Slots+6, 2 * aVWFStatusLabelW4SlotsWidth   ; Fire
        .word <>aVWFStatusLabelW4Slots+12, 2 * aVWFStatusLabelW4SlotsWidth   ; Thunder
        .word <>aVWFStatusLabelW4Slots+8, 2 * aVWFStatusLabelW4SlotsWidth   ; Wind
        .word <>aVWFStatusLabelW4Slots+14, 2 * aVWFStatusLabelW4SlotsWidth   ; Light
        .word <>aVWFStatusLabelW4Slots+10, 2 * aVWFStatusLabelW4SlotsWidth   ; Dark

      rlVWFDrawStatusItemLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; Mutually exclusive with full item descriptions: reuses aVWFStatusDescSlot + 52..80.
        ; X high byte is row ($0F, $11, $13, $15); force col $03.
        txa
        and #$FF00
        ora #$0003
        pha
        xba
        and #$00FF
        sec
        sbc #$000F
        and #$00FE
        asl a                         ; 4 * idx (0, 4, 8, 12)
        tax
        lda @l aVWFStatusDescSlot
        clc
        adc @l _ItemSlotOffsets,x
        sta @l wVWFNextTile
        clc
        adc @l _ItemSlotOffsets+2,x
        jmp rsVWFDrawStatusLabelWithEnd

      _ItemSlotOffsets
        .word 52, 2 * 3               ; Hit
        .word 58, 2 * 4               ; Might
        .word 66, 2 * 4               ; Range
        .word 74, 2 * 3               ; Wt.

      rlVWFDrawStatusSkillType

        .al
        .xl
        .autsiz
        .databank ?

        ; Mutually exclusive with item descriptions: reuses aVWFStatusDescSlot + 60..80 (10 tiles)
        ; right after the 30-tile skill description.
        phx
        lda @l aVWFStatusDescSlot
        clc
        adc #60
        sta @l wVWFNextTile
        clc
        adc #2 * 10
        jmp rsVWFDrawStatusLabelWithEnd

      ; Map item list, inventory full, and item description box VWF wrappers.

      rlVWFDrawMapItemListItem

        .al
        .xl
        .autsiz
        .databank ?

        phx
        cpy #7
        bcs +
          tya
          asl a
          tax
          lda @l aVWFMapItemListSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFMapItemListSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawItemNameInMapMenu
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawInventoryFullItem

        .al
        .xl
        .autsiz
        .databank ?

        ; Y = 2 * slot_index ($0C down to $00).
        phx
        cpy #14
        bcs +
          tyx
          lda @l aVWFMapItemListSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFMapItemListSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawInventoryReceivedItem

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFMapItemDescRowSlots
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapItemDescRowSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapItemDescription

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlDrawItemDescription: Shift-JIS falls through to vanilla;
        ; VWF descriptors wrap across up to 4 rows of 8 tiles using aVWFMapItemDescRowSlots.

        php
        rep #$20
        lda [lR18]
        and #$00FF
        cmp #$00F1
        bcs +
          plp
          jml rlDrawItemDescription
        +
        plp

        phb
        php
        rep #$30
        phx
        phy
        lda wR0
        pha
        lda wR1
        pha
        lda wR2
        pha
        lda wR3
        pha
        lda wR4
        pha
        lda wR5
        pha
        lda wR6
        pha
        lda wR7
        pha
        lda lR18
        pha
        lda lR18+1
        pha
        lda lR19
        pha
        lda lR19+1
        pha
        lda lR23
        pha
        lda lR23+1
        pha

        ; 3 local words: 5,s = strip_bot_offset, 3,s = col_byte_off, 1,s = row_idx.
        pha
        pha
        pha

        pea #$7E7E
        plb
        plb

        .databank $7E

        phx
        jsl rlGetMapMenuTilemapRAMEntryPointer
        plx
        stx wR6

        ldy #1
        lda [lR18],y
        and #$00FF
        sta wR7                       ; remaining tiles
        asl a
        asl a
        asl a
        asl a
        sta 5,s                       ; strip_bot_offset = total_W * 16

        ldy #2
        lda [lR18],y
        sta lR19
        lda [lR18]
        and #$000F
        ora #$0040
        sep #$20
        sta lR19+2
        rep #$20

        lda bBufferBG34NBA,b
        and #$000F
        xba
        asl a
        asl a
        asl a
        asl a
        sta wR5                       ; BG3 VRAM base

        lda #0
        sta 3,s                       ; col_byte_off = 0
        sta 1,s                       ; row_idx = 0

        _DescRowLoop
          lda wR7
          bne +
            jmp _DescDone
          +
          lda 1,s
          cmp #8
          bcc +
            jmp _DescDone
          +

          ; row_W = min(8, remaining) -> wR3
          lda wR7
          cmp #9
          bcc +
            lda #8
          +
          sta wR3

          lda bBufferINIDISP,b
          and #$0080
          bne +
            lda wDMAArrayPosition,b
            cmp #$100 - 18 - 1
            bcc +
              jmp _DescDone
          +

          lda 1,s
          tax
          lda @l aVWFMapItemDescRowSlots,x
          sta wR4

          lda wR6
          sta wR1
          jsr rlDrawVWFMenuTextLine._WriteTilemapEntries

          lda wR3
          asl a
          asl a
          asl a
          asl a
          pha                         ; 1,s = row_bytes; locals at +2 (3,s / 5,s / 7,s)
          sta wR0
          lda wR4
          asl a
          asl a
          asl a
          clc
          adc wR5
          sta wR1
          lda lR19+1
          sta lR18+1
          lda lR19
          clc
          adc 5,s                     ; + col_byte_off
          sta lR18
          jsl rlDMAByPointer

          lda 1,s
          sta wR0
          lda wR4
          clc
          adc wR3
          asl a
          asl a
          asl a
          clc
          adc wR5
          sta wR1
          lda lR19+1
          sta lR18+1
          lda lR19
          clc
          adc 7,s                     ; + strip_bot_offset
          clc
          adc 5,s                     ; + col_byte_off
          sta lR18
          jsl rlDMAByPointer

          pla
          clc
          adc 3,s
          sta 3,s
          lda wR7
          sec
          sbc wR3
          sta wR7
          lda wR6
          clc
          adc #$0200
          sta wR6
          lda 1,s
          clc
          adc #2
          sta 1,s
          jmp _DescRowLoop

        _DescDone
        pla
        pla
        pla
        pla
        sta lR23+1
        pla
        sta lR23
        pla
        sta lR19+1
        pla
        sta lR19
        pla
        sta lR18+1
        pla
        sta lR18
        pla
        sta wR7
        pla
        sta wR6
        pla
        sta wR5
        pla
        sta wR4
        pla
        sta wR3
        pla
        sta wR2
        pla
        sta wR1
        pla
        sta wR0
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      ; Data window VWF wrappers (data_window.asm).

      rlVWFDrawDataChapterGoal

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataChapterGoalSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataChapterGoalSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataArmy

        .al
        .xl
        .autsiz
        .databank ?

        phx
        lda @l wDataWindowTemp1
        cmp #7
        bcs +
          asl a
          tax
          lda @l aVWFDataArmySlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFDataArmySlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataLeader

        .al
        .xl
        .autsiz
        .databank ?

        phx
        cpy #7
        bcs +
          tya
          asl a
          tax
          lda @l aVWFDataLeaderSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFDataLeaderSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataRelation

        .al
        .xl
        .autsiz
        .databank ?

        phx
        cpy #7
        bcs +
          tya
          asl a
          tax
          lda @l aVWFDataRelationSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFDataRelationSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataDetailFaction

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataLeaderSlots
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataLeaderSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataDetailCastle

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataLeaderSlots+2
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataLeaderSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataDetailLeader

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataLeaderSlots+4
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataLeaderSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataChapterTitle

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws chapter A's title (0 prologue, 11 final) on the window's top bar,
        ; in place of the jpn build's dialogue-engine run of "<number>  <title>"
        ; (rlBuildChapterTitleString). The title, alone, is a fixed menu string
        ; (strDataWindowChapterNNTitleText, rendered from the title cards'
        ; ChapterTitles.txt in their font) three tile rows tall: two descriptors,
        ; its top 16 rows (drawn on row 2) and the rest (row 4), each in a slot of
        ; its own. BG3 is scrolled 5 pixels up here, so row 2 starts at y 11 and
        ; the capitals at y 12, where the jpn title's ink starts. It is an even number of tiles wide with the line centred in it,
        ; so drawing it from column (32 - width) / 2 centres it on the bar.
        ; aCurrentTilemapInfo is already $2000.

        asl a
        tax
        lda #(`aVWFDataChapterTitleTexts)<<8
        sta lR18+1
        lda @l aVWFDataChapterTitleTexts,x
        sta lR18
        ldy #1
        lda [lR18],y
        and #$00FF
        eor #$FFFF
        sec
        adc #32
        lsr a
        pha                         ; the column

        lda @l aVWFDataChapterTitleSlots
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataChapterTitleSlotsWidth
        sta @l wVWFTileEnd
        lda 1,s
        ora #$0200
        tax
        jsl rlDrawMenuTextLine

        lda lR18
        clc
        adc #4
        sta lR18
        lda @l aVWFDataChapterTitleSlots+2
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataChapterTitleSlotsWidth
        sta @l wVWFTileEnd
        pla
        ora #$0400
        tax
        jsl rlDrawMenuTextLine

        lda #0
        sta @l wVWFTileEnd
        rtl

      aVWFDataChapterTitleTexts
        .word <>aVWFDataChapter00TitleText
        .word <>aVWFDataChapter01TitleText
        .word <>aVWFDataChapter02TitleText
        .word <>aVWFDataChapter03TitleText
        .word <>aVWFDataChapter04TitleText
        .word <>aVWFDataChapter05TitleText
        .word <>aVWFDataChapter06TitleText
        .word <>aVWFDataChapter07TitleText
        .word <>aVWFDataChapter08TitleText
        .word <>aVWFDataChapter09TitleText
        .word <>aVWFDataChapter10TitleText
        .word <>aVWFDataChapter11TitleText

      aVWFDataChapter00TitleText .text strDataWindowChapter00TitleText
        .word 0
      aVWFDataChapter01TitleText .text strDataWindowChapter01TitleText
        .word 0
      aVWFDataChapter02TitleText .text strDataWindowChapter02TitleText
        .word 0
      aVWFDataChapter03TitleText .text strDataWindowChapter03TitleText
        .word 0
      aVWFDataChapter04TitleText .text strDataWindowChapter04TitleText
        .word 0
      aVWFDataChapter05TitleText .text strDataWindowChapter05TitleText
        .word 0
      aVWFDataChapter06TitleText .text strDataWindowChapter06TitleText
        .word 0
      aVWFDataChapter07TitleText .text strDataWindowChapter07TitleText
        .word 0
      aVWFDataChapter08TitleText .text strDataWindowChapter08TitleText
        .word 0
      aVWFDataChapter09TitleText .text strDataWindowChapter09TitleText
        .word 0
      aVWFDataChapter10TitleText .text strDataWindowChapter10TitleText
        .word 0
      aVWFDataChapter11TitleText .text strDataWindowChapter11TitleText
        .word 0

      rlVWFDrawDataTurnLabel

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataTurnLabelSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataTurnLabelSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataArmyLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; Army is three tile rows tall (label_font.json tone "tall": its y's
        ; tail, the label 3 px lower): two descriptors, the line's top 16 rows
        ; at X and the rest two rows down, each in a slot of its own.

        phx
        lda @l aVWFDataArmyLabelSlots
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataArmyLabelSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine

        lda lR18
        clc
        adc #4
        sta lR18
        lda @l aVWFDataArmyLabelSlots+2
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataArmyLabelSlotsWidth
        sta @l wVWFTileEnd
        pla
        clc
        adc #$0200
        tax
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataLeaderLabel

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataLeaderLabelSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataLeaderLabelSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataRelationLabel

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataRelationLabelSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataRelationLabelSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataUnitsLabel

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataUnitsLabelSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataUnitsLabelSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataDetailCastleLabel

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataLeaderSlots+6
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataLeaderSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataDetailLeaderLabel

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataLeaderSlots+8
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataLeaderSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawDataDetailEmpty

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFDataDetailEmptySlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFDataDetailEmptySlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      ; Skill window VWF wrappers (skill_window.asm).

      rlVWFDrawSkillName

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFSkillNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFSkillNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawSkillDesc

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFSkillDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFSkillDescSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawSkillHolderFirst12

        .al
        .xl
        .autsiz
        .databank ?

        phx
        lda wR0
        cmp #24
        bcs +
          asl a
          tax
          lda @l aVWFSkillHolderSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFSkillHolderSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawSkillRow

        .al
        .xl
        .autsiz
        .databank ?

        ; X is $0000, $0200, ..., $2200 (row i = X >> 9). lR18 points to 4-byte Name + 4-byte Type.
        txa
        pha                           ; 3,s = saved X ($rr00)
        xba
        and #$00FE                    ; 2 * i (0..34)
        asl a                         ; 4 * i (0..68)
        pha                           ; 1,s = 4 * i
        tax
        lda @l _SkillRowSlotTable+2,x
        sta wR0
        lda @l _SkillRowSlotTable,x
        tax
        lda @l (`aVWFSkillListRowW5Slots) << 16,x  ; the slot tables' bank; X: the slot's address in it
        sta @l wVWFNextTile
        clc
        adc wR0
        sta @l wVWFTileEnd
        lda 3,s
        tax
        jsl rlDrawMenuTextLine

        ; Advance lR18 to the Type descriptor (+4 bytes, within bank $80).
        lda lR18
        clc
        adc #4
        sta lR18

        pla                           ; 4 * i
        lsr a                         ; 2 * i
        tax
        lda @l _SkillRowTypeTable,x   ; 0, 2, or 4
        tax
        lda @l aVWFSkillListTypeSlots,x
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFSkillListTypeSlotsWidth
        sta @l wVWFTileEnd
        pla                           ; saved X ($rr00)
        ora #$0006                    ; type column 6
        tax
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      _SkillRowSlotTable
        .word <>aVWFSkillListRowW5Slots+0,  2 * 5  ; 0 Pavise
        .word <>aVWFSkillListRowW5Slots+2,  2 * 5  ; 1 Wrath
        .word <>aVWFSkillListRowW5Slots+4,  2 * 5  ; 2 Pursuit
        .word <>aVWFSkillListRowW4Slots+0,  2 * 4  ; 3 Adept
        .word <>aVWFSkillListRowW4Slots+2,  2 * 4  ; 4 Steal
        .word <>aVWFSkillListRowW4Slots+4,  2 * 4  ; 5 Dance
        .word <>aVWFSkillListRowW5Slots+6,  2 * 5  ; 6 Charm
        .word <>aVWFSkillListRowW4Slots+6,  2 * 4  ; 7 Nihil
        .word <>aVWFSkillListRowW5Slots+8,  2 * 5  ; 8 Miracle
        .word <>aVWFSkillListRowW6Slots+0,  2 * 6  ; 9 Critical
        .word <>aVWFSkillListRowW6Slots+2,  2 * 6  ; 10 Vantage
        .word <>aVWFSkillListRowW5Slots+10, 2 * 5  ; 11 Accost
        .word <>aVWFSkillListRowW4Slots+8,  2 * 4  ; 12 Astra
        .word <>aVWFSkillListRowW4Slots+10, 2 * 4  ; 13 Luna
        .word <>aVWFSkillListRowW3Slots+0,  2 * 3  ; 14 Sol
        .word <>aVWFSkillListRowW6Slots+4,  2 * 6  ; 15 Renewal
        .word <>aVWFSkillListRowW6Slots+6,  2 * 6  ; 16 Paragon
        .word <>aVWFSkillListRowW6Slots+8,  2 * 6  ; 17 Bargain

      _SkillRowTypeTable
        .word 0, 0, 0, 0, 0, 2, 2, 0, 2, 0, 0, 0, 4, 4, 4, 2, 2, 2

      rlVWFDrawSkillNoHolders

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFSkillNoHoldersSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFSkillNoHoldersSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawSkillHolderAll

        .al
        .xl
        .autsiz
        .databank ?

        phx
        lda wR15
        cmp #24
        bcs +
          asl a
          tax
          lda @l aVWFSkillHolderSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFSkillHolderSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      ; Revive screen VWF wrappers (revive_screen.asm).

      rlVWFDrawReviveName

        .al
        .xl
        .autsiz
        .databank ?

        ; Caller (rsReviveScreenDrawNames) pushed loop index (0, 2, ..., 46) before jsl;
        ; after phx here it sits at 6,s (2 phx + 3 jsl + 1).
        phx
        lda 6,s
        cmp #48
        bcs +
          tax
          lda @l aVWFReviveNameSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFReviveNameSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawReviveConfirmName

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of the revive screen's confirm-line name (revive_screen.asm):
        ; X = row and column, lR18 = the unit's name. English puts the verb
        ; first, "Revive <name>": draws aLocalizedReviveVerbText at X (in the
        ; prompt slot) and the name after it; rlVWFDrawRevivePrompt draws
        ; nothing. lR18 is left as it came.

        phx
        lda lR18+1
        pha
        lda lR18
        pha
        jsr rsVWFSetReviveVerb
        lda @l aVWFRevivePromptSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFRevivePromptSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        jsl rlGetMenuTextStringLength   ; wR10 = the verb's width in tiles
        pla
        sta lR18
        pla
        sta lR18+1
        pla
        clc
        adc wR10
        tax
        lda @l aVWFReviveConfirmNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFReviveConfirmNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawRevivePrompt

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of the confirm line's prompt: nothing. "Revive <name>" (drawn
        ; by rlVWFDrawReviveConfirmName) is the whole line; a "?" after the name
        ; would land 1-7 px after it, by where the name's last tile ends, and
        ; the Yes/No below makes it a question.

        rtl

      rsVWFSetReviveVerb

        .al
        .xl
        .autsiz
        .databank ?

        lda #(`aLocalizedReviveVerbText)<<8
        sta lR18+1
        lda #<>aLocalizedReviveVerbText
        sta lR18
        rts

      aLocalizedReviveVerbText

        .enc "SJIS"
        .text strReviveMenuReviveVerbText
        .word $0000
        .enc "none"

      rlVWFDrawReviveYesNo

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFReviveYesNoSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFReviveYesNoSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      ; Item window VWF wrappers (item_window.asm).

      rlVWFItemWindowInitAndDrawList

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlItemWindowSort's jsl rlItemWindowDrawList: clears the
        ; shared 26-slot VRAM cache before building the item list tilemap.

        phx
        lda #0
        ldx #(VWF_ITEM_LIST_SLOTS * 4) - 2
        -
          sta @l aVWFSlotCache,x
          dex
          dex
          bpl -
        sta @l wVWFDrawFailed
        sta @l wVWFSlotCacheIndex
        plx
        jml rlItemWindowDrawList

        .databank 0

      rlVWFItemWindowCopyVisibleRows

        .al
        .xl
        .autsiz
        .databank ?

        ; Entered by jml from the start of rlItemWindowCopyVisibleRows.
        ; Draws VWF owner and item names for the 13 visible/scrolling rows
        ; (wItemWindowScrollOffset / 2 .. + 12) into aItemWindowListTilemap
        ; using the 26-slot VRAM cache (1..13 owner, 14..26 item), then jumps
        ; to rlItemWindowCopyVisibleRowsBody to copy them to aBG3TilemapBuffer.

        phb
        php
        rep #$30
        phx
        phy
        lda wR0
        pha
        lda wR1
        pha
        lda wR2
        pha
        lda wR14
        pha
        lda wR15
        pha
        lda lR18
        pha
        lda lR18+1
        pha

        pea #$7E7E
        plb
        plb

        .databank $7E

        lda lMapMenuTilemapRAMEntryPointer,b
        pha
        lda lMapMenuTilemapRAMEntryPointer+1,b
        pha
        lda aCurrentTilemapInfo,b
        pha
        lda wCurrentItemDataRAMPointer,b
        pha
        lda wCurrentItemDataROMPointer,b
        pha
        lda wSelectedUnitDataRAMPointer,b
        pha

        lda @l wItemWindowItemCount
        bne +
          jmp _ItemListDone
        +

        lda #(`aItemWindowListTilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aItemWindowListTilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b

        ; Push end = min(top + VWF_ITEM_LIST_ROWS, wItemWindowItemCount)
        ; and r = top (wItemWindowScrollOffset >> 1) onto the stack.
        lda @l wItemWindowScrollOffset
        lsr a
        pha                             ; 3,s = r (will be under end, wait: push end first)
        clc
        adc #VWF_ITEM_LIST_ROWS
        cmp @l wItemWindowItemCount
        bcc +
          lda @l wItemWindowItemCount
        +
        ; Stack currently has r at 1,s; swap so end is at 3,s and r is at 1,s.
        plx                             ; X = top
        pha                             ; 3,s = end
        phx                             ; 1,s = r

        _ItemRowLoop
          lda 1,s                       ; r
          cmp 3,s                       ; end
          bcc +
            jmp _ItemRowLoopDone
          +

          ; Look up item RAM/ROM pointers for row r.
          tax
          lda @l aItemWindowList,x
          and #$00FF
          asl a
          tax
          lda @l aItemWindowItemRAMPointers,x
          sta wCurrentItemDataRAMPointer,b
          lda @l aItemWindowItemROMPointers,x
          sta wCurrentItemDataROMPointer,b
          jsl rlGetItemRAMStateAndOwner
          lda wR0
          cmp #1
          beq +
          cmp #2
          beq +
          cmp #ItemStatePawnbroker
          beq +
            jmp _NextItemRow
          +
          pha                           ; save item state (1, 2, or 5) on stack

          ; Compute slot = r mod VWF_ITEM_LIST_ROWS in wR2.
          lda 3,s                       ; r (under saved state)
          -
            cmp #VWF_ITEM_LIST_ROWS
            bcc +
            sbc #VWF_ITEM_LIST_ROWS
            bra -
          +
          sta wR2                       ; slot (0..12)

          ; Draw owner name into owner slot (cache index = slot + 1).
          lda #$2000
          sta aCurrentTilemapInfo,b
          lda 1,s
          cmp #ItemStatePawnbroker
          bne _OwnerIsUnit
            lda #<>aItemWindowPawnShopOwnerText
            sta lR18
            lda #(`aItemWindowPawnShopOwnerText)<<8
            sta lR18+1
            bra _OwnerPtrReady

          _OwnerIsUnit
          lda wR1
          sta wSelectedUnitDataRAMPointer,b
          jsl rlGetSelectedUnitNamePointer
          lda lRoutineVariable,b
          sta lR18
          lda lRoutineVariable+1,b
          sta lR18+1

          _OwnerPtrReady
          lda wR2
          inc a
          sta @l wVWFSlotCacheIndex
          lda wR2
          asl a
          tax
          lda @l aVWFItemListOwnerSlots,x
          sta @l wVWFNextTile
          clc
          lda 1,s
          cmp #2
          bne +
            lda @l wVWFNextTile
            adc #2 * (aVWFItemListOwnerSlotsWidth - 1)
            bra ++
          +
            lda @l wVWFNextTile
            adc #2 * aVWFItemListOwnerSlotsWidth
          +
          sta @l wVWFTileEnd

          lda 3,s
          asl a
          and #$00FF
          xba
          ora #$000A
          tax
          jsl rlDrawMenuTextLine
          lda #0
          sta @l wVWFTileEnd
          sta @l wVWFSlotCacheIndex

          pla                           ; A = item state (1, 2, or 5)
          cmp #2
          bne _CheckPawnPal
            lda 1,s
            asl a
            asl a
            asl a
            asl a
            asl a
            asl a
            ora #$001E
            tax
            lda #$3DE3
            sta @l aItemWindowListTilemap,x
            lda #$3DF3
            sta @l aItemWindowListTilemap + $20,x
            bra _CheckEquipPal

          _CheckPawnPal
          cmp #ItemStatePawnbroker
          beq _ItemPalReady

          _CheckEquipPal
          ; Determine item palette ($2000 equippable/other, $2400 unequippable).
          jsl rlGetItemEquipmentType
          cmp #0
          beq _CheckEquipWeapon
          cmp #1
          bne _ItemPalReady
          jsl rlCheckStaffEquippable
          bcs _ItemPalReady
          bra _ItemNotEquippable

          _CheckEquipWeapon
          jsl rlCheckWeaponEquippable
          bcs _ItemPalReady

          _ItemNotEquippable
          lda #$2400
          sta aCurrentTilemapInfo,b

          _ItemPalReady
          jsl rlGetItemNamePointer
          lda lRoutineVariable,b
          sta lR18
          lda lRoutineVariable+1,b
          sta lR18+1

          lda wR2
          clc
          adc #VWF_ITEM_LIST_ROWS + 1
          sta @l wVWFSlotCacheIndex
          lda wR2
          asl a
          tax
          lda @l aVWFItemListItemSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFItemListItemSlotsWidth
          sta @l wVWFTileEnd

          lda 1,s
          asl a
          and #$00FF
          xba
          ora #$0002
          tax
          jsl rlDrawMenuTextLine
          lda #0
          sta @l wVWFTileEnd
          sta @l wVWFSlotCacheIndex

        _NextItemRow
          lda 1,s
          inc a
          sta 1,s
          jmp _ItemRowLoop

        _ItemRowLoopDone
        pla                             ; pop r
        pla                             ; pop end

        _ItemListDone
        pla
        sta wSelectedUnitDataRAMPointer,b
        pla
        sta wCurrentItemDataROMPointer,b
        pla
        sta wCurrentItemDataRAMPointer,b
        pla
        sta aCurrentTilemapInfo,b
        pla
        sta lMapMenuTilemapRAMEntryPointer+1,b
        pla
        sta lMapMenuTilemapRAMEntryPointer,b

        pla
        sta lR18+1
        pla
        sta lR18
        pla
        sta wR15
        pla
        sta wR14
        pla
        sta wR2
        pla
        sta wR1
        pla
        sta wR0
        ply
        plx
        plp
        plb
        lda @l wItemWindowScrollOffset
        jml rlItemWindowCopyVisibleRowsBody

        .databank 0

      rlVWFItemWindowUpkeep

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlItemWindowRender's jsl rlDrawMenuTextNumber: draws the
        ; line number, then retries rlItemWindowCopyVisibleRows if any row
        ; was deferred by the VBlank DMA budget.

        jsl rlDrawMenuTextNumber
        lda @l wVWFDrawFailed
        beq +
        lda @l wItemWindowItemCount
        beq +
          lda #0
          sta @l wVWFDrawFailed
          phb
          jsl rlItemWindowCopyVisibleRows
          plb
        +
        rtl

        .databank 0

      rlVWFDrawItemInfoName

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFItemInfoNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFItemInfoNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawItemInfoDesc

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFItemInfoDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFItemInfoDescSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawItemStatLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($0B, $0D, $0F, $11); slot word offset = (row - $0B) & $FE
        ; (Hit, Might, Range; Weight, row $11, has its own slot).
        phx
        txa
        xba
        and #$00FF
        sec
        sbc #$000B
        and #$00FE
        cmp #6
        beq _Weight
        bcs +
          tax
          lda @l aVWFItemStatLabelSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFItemStatLabelSlotsWidth
          bra ++
        +
          lda #0
          bra +

        _Weight                     ; Weight, the widest, has a 6-tile slot of its own
          lda @l aVWFItemWeightLabelSlot
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFItemWeightLabelSlotWidth
        +
        sta @l wVWFTileEnd
        pla
        and #$FF00                  ; all four from column 20: the vanilla columns
        ora #20                     ; (20-22) right-aligned the Japanese labels
        tax
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawItemNoItems

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFItemInfoDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * 16
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawItemPressB

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFItemInfoDescSlot
        clc
        adc #32
        sta @l wVWFNextTile
        clc
        adc #2 * 16
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      ; Options menu VWF wrappers (options_menu.asm).

      rlVWFDrawOptionsLabel

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($04, $06, ..., $14); slot index = (row - 4).
        phx
        txa
        xba
        and #$00FF
        sec
        sbc #4
        and #$00FE
        cmp #18
        bcs +
          tax
          lda @l aVWFOptionsLabelSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFOptionsLabelSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawOptionsValue

        .al
        .xl
        .autsiz
        .databank ?

        ; X high byte is row ($04, $06, ..., $14); slot index = (row - 4).
        phx
        txa
        xba
        and #$00FF
        sec
        sbc #4
        and #$00FE
        cmp #18
        bcs +
          tax
          lda @l aVWFOptionsValueSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFOptionsValueSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        pla
        dec a                       ; a column left of vanilla (8 px), clear of the bar:
        tax                         ; ON, OFF and the digits are vanilla glyphs, whole tiles
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawOptionsChoice

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFOptionsChoiceSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFOptionsChoiceSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawOptionsHighlight

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFOptionsHighlightSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFOptionsHighlightSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawOptionsDesc

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFOptionsDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFOptionsDescSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawOptionsCaption

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFOptionsCaptionSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFOptionsCaptionSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      ; Castle courtyard VWF wrappers (castle_screen.asm, courtyard.asm).

      rlVWFDrawCastleTitle

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlVWFToneName
        lda @l aVWFCastleTitleSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleTitleSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawCastleInfoName

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlVWFToneCastleName
        lda @l aVWFCastleInfoNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleInfoNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawCastleFacilityUnitName

        .al
        .xl
        .autsiz
        .databank ?

        ; The castle facilities' unit name (rsCastleDrawFacilityUnitName).

        jsl rlVWFToneCastleName
        lda @l aVWFCastleFacilityUnitNameSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleFacilityUnitNameSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawCastleCondition

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleConditionSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleConditionSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawCastleCommand

        .al
        .xl
        .autsiz
        .databank ?

        ; The command's name on row $19 (X = $1903), then the rest of its slot's
        ; cells blanked: the text sets only its own width, and a facility's text
        ; may since have reused the slot's tiles (aVWFCastleCommandSlot shares
        ; them with list rows), which a longer name's cells would show.

        phx
        lda [lR18]                      ; descriptor: $F4, width in tiles
        tay
        and #$00FF
        cmp #$00F4
        beq +
        ldy #$FFFF                      ; not a descriptor: leave the row alone
        +
        tya
        xba
        and #$00FF
        pha                             ; 1,s: width, 3,s: X
        lda @l aVWFCastleCommandSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleCommandSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        pla
        cmp #aVWFCastleCommandSlotWidth
        bcs _Done
        clc
        adc #$0003                      ; first column after the text
        asl a
        clc
        adc #$19 * $40
        tax
        lda @l aCastleCommandTilemapRow + 2 * (3 + aVWFCastleCommandSlotWidth)
        pha                             ; the bar's background, past the slot

        -
        lda 1,s
        sta @l aCastleCommandTilemapRow - $19 * $40,x
        sta @l aCastleCommandTilemapRow - $19 * $40 + $40,x
        inx
        inx
        cpx #$19 * $40 + 2 * (3 + aVWFCastleCommandSlotWidth)
        bcc -
        pla

        _Done
        plx
        rtl

      aCastleCommandTilemapRow = aBG3TilemapBuffer.Page0 + $19 * $40   ; aCastleMenuTilemapData's buffer, row $19

        .databank 0

      ; Castle facility & arena VWF wrappers (lists.asm, augury.asm, arena.asm).

      rlVWFDrawCastleListRow

        .al
        .xl
        .autsiz
        .databank ?

        phx
        cpy #16
        bcs +
          tyx
          lda @l aVWFCastleListRowSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFCastleListRowSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawCastleDesc

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleDescSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawCastleTurnsLeft

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleTurnsLeftSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleTurnsLeftSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawCastleOptionBar

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleOptionBarSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleOptionBarSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawArenaSubmenuBar

        .al
        .xl
        .autsiz
        .databank ?

        ; Unused during Arena: reuses aVWFCastleDescSlot + 0..34 (17 tiles).
        lda @l aVWFCastleDescSlot
        sta @l wVWFNextTile
        clc
        adc #2 * 17
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawArenaBToQuit

        .al
        .xl
        .autsiz
        .databank ?

        ; Unused during Arena: reuses aVWFCastleDescSlot + 34..58 (12 tiles).
        lda @l aVWFCastleDescSlot
        clc
        adc #34
        sta @l wVWFNextTile
        clc
        adc #2 * 12
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawUnitListSkillsSort

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFUnitListSkillsSortSlot
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFUnitListSkillsSortSlotWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapSubmenuLine

        .al
        .xl
        .autsiz
        .databank ?

        ; Reuses aVWFMapMenuOptionSlots[0..3] (7 tiles each) by X row ($01,$03,$05,$07) or $0308->2.
        phx
        txa
        cmp #$0308
        bne +
          lda #4
          bra ++
        +
          xba
          and #$0007
          dec a
        +
        tax
        lda @l aVWFMapMenuOptionSlots,x
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapMenuOptionSlotsWidth
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawMapSubmenuLine2

        .al
        .xl
        .autsiz
        .databank ?

        ; Child submenu of rlVWFDrawMapSubmenuLine (e.g. procAllUnitsAnimationMenu over procUnitAnimationMenu):
        ; uses aVWFMapMenuOptionSlots[4..7] by X row ($01,$03,$05,$07) to avoid clobbering slots 0..3.
        phx
        txa
        xba
        and #$0007
        dec a
        tax
        lda @l aVWFMapMenuOptionSlots + 8,x
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapMenuOptionSlotsWidth
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

      rlVWFDrawInventoryFullPromptLine

        .al
        .xl
        .autsiz
        .databank ?

        ; Reuses aVWFMapItemDescRowSlots[1..3] (8 tiles each) by X row ($01,$03,$05) or $0308->3.
        phx
        txa
        cmp #$0308
        bne +
          lda #6
          bra ++
        +
          xba
          and #$0007
          inc a
        +
        tax
        lda @l aVWFMapItemDescRowSlots,x
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFMapItemDescRowSlotsWidth
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawArenaOpponentName

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleListRowSlots
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleListRowSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawArenaOpponentClass

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleListRowSlots+2
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleListRowSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawArenaOpponentWeapon1

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleListRowSlots+4
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleListRowSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      rlVWFDrawArenaOpponentWeapon2

        .al
        .xl
        .autsiz
        .databank ?

        lda @l aVWFCastleListRowSlots+6
        sta @l wVWFNextTile
        clc
        adc #2 * aVWFCastleListRowSlotsWidth
        sta @l wVWFTileEnd
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      ; Map menu options VWF wrapper (map_menu/options.asm rlDrawMenuOptions).

      rlVWFDrawMapMenuOption

        .al
        .xl
        .autsiz
        .databank ?

        phx
        lda @l aProcSystem.wOffset
        tax
        lda @l aProcSystem.aHeaderTypeOffset,x
        cmp #<>procItemUseMenu
        beq _ItemUseMenu
        tya
        dec a
        cmp #8
        bcs +
          asl a
          tax
          lda @l aVWFMapMenuOptionSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFMapMenuOptionSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        _ItemUseMenu
        ; procItemUseMenu (Use / Discard) opens over procMapItemList after
        ; rlCloseItemDescriptionBox, so use aVWFMapItemDescRowSlots[0..3]
        ; (disjoint from aVWFMapItemListSlots).
        tya
        dec a
        cmp #4
        bcs +
          asl a
          tax
          lda @l aVWFMapItemDescRowSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFMapItemDescRowSlotsWidth
          bra ++
        +
          lda #0
        +
        sta @l wVWFTileEnd
        plx
        jsl rlDrawMapMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        rtl

        .databank 0

      ; Battle scene HUD name/weapon wrappers (called from hud.asm rsBattleSceneRenderNames).
      ; Each resolves the pointer, checks if it's a VWF descriptor ($FF), and either:
      ;   - renders the 2bpp strip into $7EAC88 + X (8-tile row, $80 bytes/half) and returns SEC; or
      ;   - computes Shift-JIS length (up to 8) in wR0, leaves lR18 set, and returns CLC
      ;     so the caller's vanilla rsBattleSceneDraw* routine runs.

      rlVWFBattleSceneTryNameRight

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetCharacterNamePointer
        lda #1                        ; bit 0 = right-align, bit 1 = character name
        bra rlVWFBattleSceneTryCommon

      rlVWFBattleSceneTryNameLeft

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetCharacterNamePointer
        lda #0                        ; left-align, character name
        bra rlVWFBattleSceneTryCommon

      rlVWFBattleSceneTryWeaponNameRight

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetItemNamePointerByItemID
        lda #3                        ; bit 0 = right-align, bit 1 = weapon (2px up)
        bra rlVWFBattleSceneTryCommon

      rlVWFBattleSceneTryWeaponNameLeft

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetItemNamePointerByItemID
        lda #2                        ; left-align, weapon (2px up)

      rlVWFBattleSceneTryCommon

        .al
        .xl
        .autsiz
        .databank ?

        ; A = flags (bit 0: right-align, bit 1: weapon 2px shift), X = $7EAC88 offset.
        phb
        phy
        phx
        pha                           ; save flags on stack (1,s)
        pea #$7E7E
        plb
        plb

        .databank $7E

        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1

        lda [lR18]
        and #$00FF
        cmp #$00F1
        bcs _BattleSceneIsVWF

        ; Shift-JIS fallback: replicate rsBattleSceneGetTextLength (wR0 = min(len, 8)).
        ldy #0
        -
          lda [lR18],y
          beq +
          iny
          iny
          cpy #$0010
          bcc -
        +
        tya
        lsr a
        sta wR0
        pla                           ; pop flags
        plx
        ply
        plb
        clc
        rtl

      _BattleSceneIsVWF

        .al
        .xl
        .databank $7E

        lda wR1
        pha
        lda wR2
        pha
        lda wR3
        pha
        lda wR4
        pha
        lda lR19
        pha
        lda lR19+1
        pha
        ; Stack now:
        ;   1,s: lR19+1
        ;   3,s: lR19
        ;   5,s: wR4
        ;   7,s: wR3
        ;   9,s: wR2
        ;  11,s: wR1
        ;  13,s: flags
        ;  15,s: base X ($0000/$0100/$0200/$0300)

        ; Clear the 8-tile x 2-row buffer ($100 bytes) at $7EAC88 + base X.
        lda 15,s
        tax
        ldy #$0100
        lda #0
        -
          sta $7EAC88,x
          inx
          inx
          dey
          dey
          bne -

        ; raw_W = [lR18]+1 & $FF; wR4 = raw_W * 16 (bottom-row byte offset in strip).
        ldy #1
        lda [lR18],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        sta wR4

        ; Clamped W = min(raw_W, 8) in wR1.
        ldy #1
        lda [lR18],y
        and #$00FF
        cmp #9
        bcc +
          lda #8
        +
        sta wR1                       ; W_clamped (1..8)

        ; Strip pointer -> lR19.
        ldy #2
        lda [lR18],y
        sta lR19
        lda [lR18]
        and #$000F
        ora #$0040
        sep #$20
        sta lR19+2
        rep #$20

        ; pad = right_align ? (8 - W_clamped) * 16 : 0 -> wR2 = dst_base = base X + pad.
        lda 13,s
        bit #1
        beq _BSLeft
          lda #8
          sec
          sbc wR1
          asl a
          asl a
          asl a
          asl a
          bra +
        _BSLeft
          lda #0
        +
        clc
        adc 15,s
        sta wR2                       ; dst_base

        ; Weapon (bit 1 set) vs Character name (bit 1 clear).
        lda 13,s
        bit #2
        bne _BSWeapon

        ; Character name: copy W*16 bytes top -> dst_base, W*16 bytes bottom -> dst_base + $80.
        lda wR1
        asl a
        asl a
        asl a
        asl a
        sta wR3                       ; byte count = W * 16

        ldx wR2
        ldy #0
        -
          lda [lR19],y
          sta $7EAC88,x
          inx
          inx
          iny
          iny
          cpy wR3
          bcc -

        lda wR2
        clc
        adc #$0080
        tax
        ldy wR4                       ; raw_W * 16
        lda wR3
        clc
        adc wR4
        sta wR3                       ; end offset in strip = raw_W*16 + W*16
        -
          lda [lR19],y
          sta $7EAC88,x
          inx
          inx
          iny
          iny
          cpy wR3
          bcc -

        bra _BSDone

      _BSWeapon
        ; Weapon name: shifted 2 pixels up (matches rsBattleSceneDrawWeaponNameCharacter).
        ; Loop W_clamped tiles: for each tile t,
        ;   dst_top (wR2):  12 bytes from src_top+4, then 4 bytes from src_bot+0
        ;   dst_bot (wR2+$80): 12 bytes from src_bot+4 (last 4 bytes stay 0)
        stz wR3                       ; src_top = 0

        _BSWeaponTileLoop
          ; Top tile: 12 bytes from src_top + 4 -> dst_top + 0..11
          lda wR3
          clc
          adc #4
          tay
          ldx wR2
          lda #6
          _WCopy1
            pha
            lda [lR19],y
            sta $7EAC88,x
            inx
            inx
            iny
            iny
            pla
            dec a
            bne _WCopy1

          ; Top tile: 4 bytes from src_bot + 0 -> dst_top + 12..15
          ldy wR4
          lda [lR19],y
          sta $7EAC88,x
          iny
          iny
          lda [lR19],y
          sta $7EAC8A,x

          ; Bottom tile: 12 bytes from src_bot + 4 -> dst_bot + 0..11
          lda wR4
          clc
          adc #4
          tay
          lda wR2
          clc
          adc #$0080
          tax
          lda #6
          _WCopy2
            pha
            lda [lR19],y
            sta $7EAC88,x
            inx
            inx
            iny
            iny
            pla
            dec a
            bne _WCopy2

          lda wR3
          clc
          adc #16
          sta wR3
          lda wR4
          clc
          adc #16
          sta wR4
          lda wR2
          clc
          adc #16
          sta wR2
          dec wR1
          bne _BSWeaponTileLoop

      _BSDone
        pla
        sta lR19+1
        pla
        sta lR19
        pla
        sta wR4
        pla
        sta wR3
        pla
        sta wR2
        pla
        sta wR1
        pla                           ; pop flags
        plx
        ply
        plb
        sec
        rtl

        .databank 0

    .endsection VWFMenuTextSection
