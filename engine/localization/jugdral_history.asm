; The Jugdral history in localized builds (LANG != "jpn"; build.asm
; assembles this file only there, in bank $40).
;
; The vanilla scroll (engine/save/jugdral_history.asm) draws each 16 px row
; in twelve steps: its parchment row on BG2, then (step 2,
; rsJugdralHistoryDrawEntry) its year in menu-font digits and the start of
; its text, which the dialogue engine types into about 160 px of BG3 tiles
; over steps 3-9, and the BG3 tilemap upload in step 10. A localized build
; draws every row at build time instead (tools/jugdral_history_render.py,
; from text/JugdralHistory.txt and fonts/jugdral_history.json): step 2
; copies the row's finished tiles to VRAM and points its tilemap row at them,
; and steps 3-9 do nothing.
;
; VRAM: the 16 rows that can be on screen at once each own 2 *
; JUGDRAL_HISTORY_COLUMNS BG3 tiles (top and bottom tile of each column, in
; column order), in a ring by entry index: the row 16 entries back is
; 256 px up, off screen, when its tiles are reused. They start at BG3 tile 0
; (VRAM $5000), over the menu font the vanilla years used; tile $3FF stays
; the blank tile the tilemap is cleared to.

    .section JugdralHistoryRowsSection

      .al
      .xl

      rlJugdralHistoryDrawRow

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rsJugdralHistoryDrawEntry's year and text, after it
        ; has cleared the line's tilemap row.
        ; Input: Y = entry index (aJugdralHistoryEntries).
        ; Queues a DMA of the row's tiles and writes its tilemap row into
        ; the BG3 tilemap buffer, which step 10 uploads. A blank row (row
        ; number 0) draws nothing, nor does the $FFFF entry that ends the
        ; table: rlScrollJugdralHistory runs a line's steps before it checks
        ; for the end, so the terminator's line gets here too, and its $FFFF
        ; taken as a row number queued one DMA sized by whatever its "row
        ; data" held, which stalled the game for about 36 frames and wrote
        ; over VRAM until the fade (found 2026-12-01 in Mesen).

        tya
        sta wR2
        asl a
        clc
        adc wR2
        asl a
        tax
        lda @l aJugdralHistoryEntries+4,x
        beq +
        cmp #$FFFF
        bne ++

        +
          rtl

        +
        dec a
        sta wR3
        asl a
        clc
        adc wR3
        tax
        lda @l aJugdralHistoryRowPointers,x
        sta lR18
        lda @l aJugdralHistoryRowPointers+1,x
        sta lR18+1

        ; A row: first tile column, column count, then the tiles.

        lda [lR18]
        and #$00FF
        sta wR5
        lda [lR18]
        xba
        and #$00FF
        sta wR6
        inc lR18
        inc lR18

        ; The row's first tile: its ring slot's tiles, then 2 per column
        ; from the first column a row may use.

        lda wR2
        and #$000F
        tax
        lda #0

        -
        cpx #0
        beq +

          clc
          adc #JUGDRAL_HISTORY_COLUMNS * 2
          dex
          bra -

        +
        sta wR3
        lda wR5
        sec
        sbc #JUGDRAL_HISTORY_FIRST_COLUMN
        asl a
        clc
        adc wR3
        sta wR3

        ; DMA the row's columns there: 32 bytes a column, to BG3's tiles
        ; (BG34NBA $55: VRAM word $5000, 8 words a tile).

        asl a
        asl a
        asl a
        clc
        adc #$5000
        sta wR1
        lda wR6
        asl a
        asl a
        asl a
        asl a
        asl a
        sta wR0
        jsl rlDMAByPointer

        ; The tilemap row, as rsJugdralHistoryLineOffset finds it: lines
        ; 0-15 of each 32 take the buffer's second 32x32 page ($800),
        ; 16-31 the first, two tilemap rows ($80 bytes) a line.

        lda wR2
        and #$000F
        xba
        lsr a
        sta wR4
        lda wR2
        and #$0010
        eor #$0010
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc wR4
        sta wR4
        lda wR5
        asl a
        clc
        adc wR4
        tax

        lda wR3
        ora #$2000
        ldy wR6

        -
        sta @l aDecompressionBuffer+$1000,x
        inc a
        sta @l aDecompressionBuffer+$1000+$40,x
        inc a
        inx
        inx
        dey
        bne -

        rtl

        .databank 0

      rlSetJugdralHistoryParchmentColors

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlSetJugdralHistoryBackgroundColors: the language's
        ; BG palettes 4 and 6 (fonts/jugdral_history.json). Palette 4 is
        ; the clouds on BG1, which colour math subtracts from the text: the
        ; vanilla blues tint it cream and make it shimmer as BG1 scrolls,
        ; and black leaves the text as drawn. Palette 6 is the parchment
        ; (BG2). The file menu shares palette 6; rlLoadSaveMenuScreen loads
        ; it afresh from acSaveMenuPalettes.

        ldx #0

        -
        lda @l aJugdralHistoryCloudColors,x
        sta @l aBGPaletteBuffer.aPalette4,x
        lda @l aJugdralHistoryParchmentColors,x
        sta @l aBGPaletteBuffer.aPalette6,x
        inx
        inx
        cpx #size(Palette)
        bne -

        rtl

        .databank 0

    .endsection JugdralHistoryRowsSection
