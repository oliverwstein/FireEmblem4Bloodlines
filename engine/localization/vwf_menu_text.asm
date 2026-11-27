; Menu text for localized builds (LANG != "jpn"; build.asm assembles this file
; only there, in bank $40). tools/menu_vwf.py turns each translated menu
; string into a descriptor:
;
;   .byte $FF, W          ; $FF can't start a Shift-JIS string; W = width in tiles
;   .long strip           ; W top tiles, then W bottom tiles, 2bpp
;   .byte $00, $00        ; so code that scans to a string's end still stops
;
; rlDrawMenuTextLine and rlGetMenuTextStringLength (menu_text.asm) hand a
; descriptor to the routines here and treat Shift-JIS text as before. A
; descriptor's tiles come from the open slot group (include/Localization.h):
; a run of the menu font's tiles that only kana and kanji use, opened by the
; routine that draws a set of strings. See docs/MENU_TEXT_DESIGN.md.
;
; Bank $40 doesn't mirror low WRAM, so this code sets the data bank to $7E
; and reads the descriptor through lR18 (direct page).

    .section VWFMenuTextSection

      .al
      .xl

      rlDrawVWFMenuTextLine

        .al
        .xl
        .autsiz
        .databank ?

        ; Entered by jml from rlDrawMenuTextLine when [lR18] is a descriptor, and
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

        ; The upload: with the screen on, the DMA queue has room for 28
        ; entries and nothing checks it, so wait for VBlank to send it when
        ; it is nearly full. In forced blank rlDMAByPointer sends at once.
        lda bBufferINIDISP,b
        and #$0080
        bne +

          lda wDMAArrayPosition,b
          cmp #$100 - 9 - 1             ; aDMAArray is $100 bytes; an entry and the end byte
          bcc +

            jsl rlHaltUntilVBlank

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

    .endsection VWFMenuTextSection
