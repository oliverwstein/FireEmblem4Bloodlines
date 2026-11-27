; Menu text for localized builds (LANG != "jpn"; build.asm assembles this file
; only there, in bank $40). tools/menu_vwf.py turns each translated menu
; string into a descriptor:
;
;   .byte $FF, W          ; $FF can't start a Shift-JIS string; W = width in tiles
;   .long strip           ; W top tiles, then W bottom tiles, 2bpp
;   .byte $00, $00        ; so code that scans to a string's end still stops
;
; rlDrawMenuTextLine and rlGetMenuTextStringLength (menu_text.asm) start with a
; jml to the entry routines here, which take a descriptor and give Shift-JIS
; text back to the routine. Every hook in the vanilla code replaces
; instructions of the same size (a jsl or jml for four bytes of code): the
; banks are full, and a hook that grew its block would overwrite the next one
; (64tass doesn't warn). A
; descriptor's tiles come from the open slot group (include/Localization.h):
; a run of the menu font's tiles that only kana and kanji use, opened by the
; routine that draws a set of strings. See docs/MENU_TEXT_DESIGN.md.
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
        cmp #$00FF
        bne +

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
        cmp #$00FF
        bne +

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

        ; W and 2W, and the group's next tiles.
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
        sta @l wVWFNextTile

        ; The tilemap: its width, and where entry X is.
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

        ; Tile base + i over tile base + W + i.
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

        ; The upload. With the screen on, the DMA queue has room for 28
        ; entries and nothing checks it; menu screens run their game state
        ; routines inside the VBlank handler (rsRunMenuScreenVBlank), so
        ; waiting for VBlank here would never end. When it is nearly full the
        ; string isn't queued: wVWFDrawFailed tells its owner to draw again.
        ; In forced blank rlDMAByPointer sends at once.
        lda bBufferINIDISP,b
        and #$0080
        bne +

          lda wDMAArrayPosition,b
          cmp #$100 - 9 - 1             ; aDMAArray is $100 bytes; an entry and the end byte
          bcc +

            lda #1
            sta @l wVWFDrawFailed
            jmp _End

        +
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

        ldy #2
        lda [lR18],y
        pha
        ldy #3
        lda [lR18],y
        sta lR18+1
        pla
        sta lR18
        jsl rlDMAByPointer

        _End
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

        .databank 0

      rlVWFOpenUnitListSlot

        .al
        .xl
        .autsiz
        .databank ?

        ; A = a unit list line (0-23), Y = 0 for its name, 2 for its page
        ; column. If the line is among the drawn rows (from the visible top,
        ; wUnitWindowScrollPixels / 16, to VWF_UNIT_LIST_ROWS - 1 below it),
        ; opens its slot (line mod VWF_UNIT_LIST_ROWS, vwf_slots.asm) as the
        ; slot group and clears carry; else sets carry and opens nothing, and
        ; the caller doesn't draw the string. Keeps X and Y.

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
        asl a
        tax
        lda 3,s
        bne _Page

          lda @l aVWFUnitListNameSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFUnitListNameSlotsWidth
          bra _Open

        _Page
          lda @l aVWFUnitListPageSlots,x
          sta @l wVWFNextTile
          clc
          adc #2 * aVWFUnitListPageSlotsWidth

        _Open
        sta @l wVWFTileEnd
        pla
        ply
        plx
        clc
        rtl

        _NotDrawn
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

    .endsection VWFMenuTextSection
