; Drawing into a map menu's tiles (see core.asm): tile strings, numbers and gauges,
; frames and patterns, and copying a menu's tiles to the BG buffer.


    .section InitMapMenuProcSection

      .al
      .xl

      rlInitMapMenuProc ; 85/BC9E

        .al
        .autsiz
        .databank ?

        ; Waits for the proc's map menu to load (rlStallProcUntilMapMenuDataLoaded), clears its tiles to $20FF and zeroes BG3's scroll.

        jsl rlStallProcUntilMapMenuDataLoaded
        lda #0
        sta wBufferBG3VOFS
        sta wBufferBG3HOFS
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles
        jsl rlShowMapMenuLayers
        rtl

        .databank 0

        ; 85/BCB8

    .endsection InitMapMenuProcSection


    .section DrawMapMenuGaugeSection

      .al
      .xl

      rlDrawMapMenuGauge ; 85/D9FC

        .al
        .xl
        .autsiz
        .databank ?

        ; A = value, Y = maximum, X = row and column: a bar of 60 steps (6 tiles) with end caps.

        phx
        sta wR10
        lda #$003C
        sta wR11
        jsl rlUnsignedMultiply16By16
        stz wR15
        sty wR14
        jsl rlUnsignedDivide32By32
        lda wR12
        sta wR0
        stx wR1
        lda #$0005
        sta wR2
        jsr rsDrawGaugeStart

        _DA1E
        jsr rsDrawGaugeTile
        dec wR2
        bpl _DA1E
        jsr rsDrawGaugeEnd
        plx
        rtl

        .databank 0

        ; 85/DA2A

      rlDrawMapMenuLongGauge ; 85/DA2A

        .al
        .xl
        .autsiz
        .databank ?

        ; A = value in steps, X = row and column: a bar 11 tiles long.

        phx
        sta wR0
        stx wR1
        lda #$000A
        sta wR2
        jsr rsDrawGaugeStart

        _DA37
        jsr rsDrawGaugeTile
        dec wR2
        bpl _DA37
        jsr rsDrawGaugeEnd
        plx
        rtl

        .databank 0

        ; 85/DA43

      rsDrawGaugeStart ; 85/DA43

        .al
        .xl
        .autsiz
        .databank ?

        lda wR0
        cmp #$0006
        bpl _DA5C
        tax
        lda aGaugeStartTiles,x
        and #$00FF
        ldx wR1
        jsl rlDrawMapMenuTile
        stz wR0
        bra _DA74


        _DA5C
        ldx #$0006
        lda aGaugeStartTiles,x
        and #$00FF
        ldx wR1
        jsl rlDrawMapMenuTile
        lda wR0
        sec
        sbc #$0006
        sta wR0

        _DA74
        inc wR1
        rts

        .databank 0

        ; 85/DA77

    .endsection DrawMapMenuGaugeSection


    .section GaugeStartTilesSection

      .al
      .xl

      aGaugeStartTiles ; 85/DA77

        ; Read by rsDrawGaugeStart.

        .byte $00, $01, $02, $03, $04, $05, $06

        ; 85/DA7E

    .endsection GaugeStartTilesSection


    .section DrawGaugeTileSection

      .al
      .xl

      rsDrawGaugeTile ; 85/DA7E

        .al
        .xl
        .autsiz
        .databank ?

        lda wR0
        cmp #$0008
        bpl _DA97
        tax
        lda aGaugeTiles,x
        and #$00FF
        ldx wR1
        jsl rlDrawMapMenuTile
        stz wR0
        bra _DAAF


        _DA97
        ldx #$0008
        lda aGaugeTiles,x
        and #$00FF
        ldx wR1
        jsl rlDrawMapMenuTile
        lda wR0
        sec
        sbc #$0008
        sta wR0

        _DAAF
        inc wR1
        rts

        .databank 0

        ; 85/DAB2

    .endsection DrawGaugeTileSection


    .section GaugeTilesSection

      .al
      .xl

      aGaugeTiles ; 85/DAB2

        ; Read by rsDrawGaugeTile.

        .byte $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F

        ; 85/DABB

    .endsection GaugeTilesSection


    .section DrawGaugeEndSection

      .al
      .xl

      rsDrawGaugeEnd ; 85/DABB

        .al
        .xl
        .autsiz
        .databank ?

        ldx wR0
        lda aGaugeEndTiles,x
        and #$00FF
        ldx wR1
        jsl rlDrawMapMenuTile
        rts

        .databank 0

        ; 85/DACB

    .endsection DrawGaugeEndSection


    .section GaugeEndTilesSection

      .al
      .xl

      aGaugeEndTiles ; 85/DACB

        ; Read by rsDrawGaugeEnd.

        .byte $18, $19, $1A, $1B, $1C, $1D, $1E

      rlCheckMapBattleHPWindowRightIdle ; 85/DAD2

        .al
        .xl
        .autsiz
        .databank ?

        ; Carry set if wMapBattleHPWindowRightRequest is $FFFF.
        ; Nothing in the build reaches this.

        lda wMapBattleHPWindowRightRequest,b
        cmp #$FFFF
        beq +

          clc
          rtl

        +
        sec
        rtl

        .databank 0

      aMapBattleTextBoxData ; 85/DADE

        ; A structMapMenu without its last field: frame type 5 at (1, 1), the text
        ; box's tilemap data.
        .long 0, 0, aMapTextBoxTilemapData
        .byte 5, 1, 1

        ; 85/DAEA

    .endsection GaugeEndTilesSection


    .section DrawMapMenuTileStringSection

      .al
      .xl

      rlDrawMapMenuTileString ; 87/88F7

        .al
        .xl
        .autsiz
        .databank ?

        ; lR18 = a string of tile numbers ending in 0, X = row and column: draws it into the current map menu, plus aCurrentTilemapInfo.

        jsl rlGetMapMenuTilemapRAMEntryPointer
        jsl rlDrawTileStringToTilemapEntry
        rtl

        .databank 0

        ; 87/8900

    .endsection DrawMapMenuTileStringSection


    .section DrawMapMenuSmallNumberSection

      .al
      .xl

      rlDrawMapMenuSmallNumber ; 87/8900

        .al
        .xl
        .autsiz
        .databank ?

        ; A = 0-99, X = row and column: draws two digit tiles into the current map menu. Carry set if A is 100 or more.

        pha
        jsl rlGetMapMenuTilemapRAMEntryPointer
        pla
        jsl rlDrawSmallNumberToTilemapEntry
        rtl

        .databank 0

        ; 87/890B

      rlDrawMapMenuTallTwoDigitNumber ; 87/890B

        .al
        .xl
        .autsiz
        .databank ?

        ; A = 0-99, X = row and column: two two-row digits in the current map menu.
        ; Nothing in the build reaches this.

        pha
        jsl rlGetMapMenuTilemapRAMEntryPointer
        pla
        jsl rlDrawTallTwoDigitNumberToTilemapEntry
        rtl

        .databank 0

        ; 87/8916

    .endsection DrawMapMenuSmallNumberSection


    .section DrawMapMenuNumberSection

      .al
      .xl

      rlDrawMapMenuNumber ; 87/8916

        .al
        .xl
        .autsiz
        .databank ?

        ; A = a signed number below 1000, X = row and column (of the last digit): draws it in two-row digits, with a minus sign for a negative. Carry set if A is 1000 or more.

        pha
        jsl rlGetMapMenuTilemapRAMEntryPointer
        pla
        jsl rlDrawNumberToTilemapEntry
        rtl

        .databank 0

        ; 87/8921

    .endsection DrawMapMenuNumberSection


    .section DrawMapMenuTextLineSection

      .al
      .xl

      rlDrawMapMenuTextLine ; 87/8921

        .al
        .autsiz
        .databank ?

        ; Draws a line of menu text (lR18, at X as in rlDrawMenuTextLine) into the
        ; current map menu's tilemap (lMapMenuRAMEntryPointer).

        jsl rlGetMapMenuTilemapRAMEntryPointer
        jsl rlDrawMenuTextLine
        rtl

        .databank 0

    .endsection DrawMapMenuTextLineSection


    .section CopyTilemapEntryToBGSection

      .al
      .xl

      rlCopyTilemapEntryToBG ; 87/8AB5

        .al
        .xl
        .autsiz
        .databank ?

        ; X = offset into the entry's BG buffer: copies its tiles there, skipping wMapMenuTransparentTile.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR19+1
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR19
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        sta wR0
        lda structMapMenuTilemapData.Height,b,y
        and #$00FF
        sta wR1
        sta wR3
        txa
        clc
        adc structMapMenuTilemapData.BGBuffer,b,y
        tax
        sep #$20
        lda structMapMenuTilemapData.BGBuffer+2,b,y
        pha
        rep #$20
        plb
        .databank ?
        ldy #$0000
        stx wR4

        _8AF7
        lda wR0
        sta wR2

        _8AFB
        lda [lR19],y
        cmp wMapMenuTransparentTile,b
        beq _8B05
        sta $0000,b,x

        _8B05
        inc y
        inc y
        inc x
        inc x
        dec wR2
        bne _8AFB
        lda wR4
        clc
        adc #$0040
        sta wR4
        tax
        dec wR3
        bne _8AF7
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8B1F

    .endsection CopyTilemapEntryToBGSection


    .section GetTilemapEntrySizeSection

      .al
      .xl

      rlGetTilemapEntrySize ; 87/8B1F

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; Width times height times 2. Nothing in the build reaches this.

        phb
        php
        phk
        plb
        .databank $87
        phy
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        sep #$20
        lda structMapMenuTilemapData.Width,b,y
        sta @l WRMPYA
        lda structMapMenuTilemapData.Height,b,y
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        asl a
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8B4E

    .endsection GetTilemapEntrySizeSection


    .section GetTilemapEntryWidthSection

      .al
      .xl

      rlGetTilemapEntryWidth ; 87/8B4E

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $87
        phy
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8B69

      rlSetTilemapEntryArea ; 87/8B69

        .al
        .xl
        .autsiz
        .databank ?

        ; A = width and height of lMapMenuTilemapRAMEntryPointer.

        phb
        php
        phk
        plb
        .databank $87
        phy
        pha
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        pla
        sta structMapMenuTilemapData.Area,b,y
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8B83

    .endsection GetTilemapEntryWidthSection


    .section FillTilemapEntryWithPatternSection

      .al
      .xl

      rlFillTilemapEntryWithPattern ; 87/8BF0

        .al
        .xl
        .autsiz
        .databank ?

        ; lR18 = width, height (bytes), then width x height tiles: repeats the pattern over the current tilemap entry's tiles, plus aCurrentTilemapInfo.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        lda aCurrentTilemapInfo,b
        sta wR8
        ldy lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?
        lda $0000,b,y
        and #$00FF
        sta wR3
        lda $0001,b,y
        and #$00FF
        sta wR4
        phk
        plb
        .databank $87
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR19
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR19+1
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        sta wR5
        lda structMapMenuTilemapData.Height,b,y
        and #$00FF
        sta wR7
        ldx lR19
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb
        .databank ?
        stz wR0
        lda wR4
        sta wR2

        _8C4D
        ldy wR0
        lda wR3
        sta wR1
        lda wR5
        sta wR6

        _8C57
        lda [lR18],y
        clc
        adc wR8
        sta $0000,b,x
        dec wR1
        bne _8C69
        lda wR3
        sta wR1
        ldy wR0

        _8C69
        inc y
        inc y
        inc x
        inc x
        dec wR6
        bne _8C57
        lda wR3
        asl a
        clc
        adc wR0
        sta wR0
        dec wR2
        bne _8C83
        lda wR4
        sta wR2
        stz wR0

        _8C83
        dec wR7
        bne _8C4D
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8C8C

    .endsection FillTilemapEntryWithPatternSection


    .section DrawSimpleFrameToTilemapEntrySection

      .al
      .xl

      rlDrawSimpleFrameToTilemapEntry ; 87/8C8C

        .al
        .autsiz
        .databank ?

        php
        phb
        phx
        phy

        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb

        lda lR18
        clc
        adc #$000E
        tay

        ldx #$000E

          -
          lda $0000,b,y
          clc
          adc aCurrentTilemapInfo.wBaseTile,b
          sta wR1,x
          dec y
          dec y
          dec x
          dec x
          bpl -

        phk
        plb

        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR18
        lda $0006+1,b,y
        sta lR18+1
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        sta wR9
        lda structMapMenuTilemapData.Height,b,y
        and #$00FF
        sta wR10

        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb

        sep #$20
        lda wR9
        sta WRMPYA
        lda wR10
        dec a
        sta WRMPYB
        nop
        nop
        nop
        rep #$20

        lda RDMPY
        asl a
        clc
        adc lR18
        tay

        ldx lR18
        lda wR1
        sta $0000,b,x
        inc x
        inc x
        lda wR6
        sta $0000,b,y
        inc y
        inc y
        lda wR9
        dec a
        dec a
        sta wR0

          -
          lda wR2
          sta $0000,b,x
          lda wR7
          sta $0000,b,y
          inc x
          inc x
          inc y
          inc y
          dec wR0
          bne -

        lda wR3
        sta $0000,b,x
        lda wR8
        sta $0000,b,y
        asl wR9

        lda wR9
        clc
        adc lR18
        tax

        clc
        adc wR9
        dec a
        dec a
        tay

        lda wR10
        dec a
        dec a
        sta wR0

          -
          lda wR4
          sta $0000,b,x
          lda wR5
          sta $0000,b,y

          txa
          clc
          adc wR9
          tax

          tya
          clc
          adc wR9
          tay
          dec wR0
          bne -

        ply
        plx
        plb
        plp
        rtl

        .databank 0

        ; 87/8D61

    .endsection DrawSimpleFrameToTilemapEntrySection


    .section DrawFancyFrameToTilemapEntrySection

      .al
      .xl

      rlDrawFancyFrameToTilemapEntry ; 87/8D61

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; lR18 = 20 tiles: draws a frame with two-tile corners round the edge of the current tilemap entry's tiles.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR19
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR19+1
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        sta wR13
        lda structMapMenuTilemapData.Height,b,y
        and #$00FF
        sta wR14
        ldy lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?
        lda $0002,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR1
        lda $0006,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR2
        lda $000A,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR3
        lda $000C,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR4
        lda $000E,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR5
        lda $0010,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR6
        lda $0016,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR7
        lda $0018,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR8
        lda $001A,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR9
        lda $001C,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR10
        lda $0020,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR11
        lda $0024,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR12
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb
        .databank ?
        sep #$20
        lda wR13
        sta @l WRMPYA
        lda wR14
        dec a
        dec a
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        asl a
        clc
        adc lR19
        tay
        ldx lR19
        lda wR1
        sta $0002,b,x
        txa
        clc
        adc wR13
        adc wR13
        tax
        lda wR3
        sta $0000,b,x
        lda wR4
        sta $0002,b,x
        dec x
        dec x
        dec x
        dec x
        lda wR2
        sta $0000,b,x
        txa
        clc
        adc wR13
        adc wR13
        tax
        lda wR5
        sta $0000,b,x
        lda wR6
        sta $0002,b,x
        lda wR7
        sta $0000,b,y
        lda wR8
        sta $0002,b,y
        tya
        clc
        adc wR13
        adc wR13
        tay
        lda wR11
        sta $0002,b,y
        dec y
        dec y
        dec y
        dec y
        lda wR9
        sta $0000,b,y
        lda wR10
        sta $0002,b,y
        tya
        clc
        adc wR13
        adc wR13
        tay
        lda wR12
        sta $0000,b,y
        ldy lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?
        lda $0000,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR1
        lda $0004,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR2
        lda $0008,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR3
        lda $0012,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR4
        lda $0014,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR5
        lda $001E,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR6
        lda $0022,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR7
        lda $0026,b,y
        clc
        adc aCurrentTilemapInfo,b
        sta wR8
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb
        .databank ?
        sep #$20
        lda wR13
        sta @l WRMPYA
        lda wR14
        dec a
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        asl a
        clc
        adc lR19
        tay
        ldx lR19
        lda wR1
        sta $0000,b,x
        lda wR6
        sta $0000,b,y
        lda wR13
        sec
        sbc #$0004
        beq _8F2C
        bcc _8F2C
        sta wR0

        _8F1A
        lda wR2
        sta $0004,b,x
        lda wR7
        sta $0004,b,y
        inc x
        inc x
        inc y
        inc y
        dec wR0
        bne _8F1A

        _8F2C
        lda wR3
        sta $0006,b,x
        lda wR8
        sta $0006,b,y
        asl wR13
        lda wR13
        asl a
        clc
        adc lR19
        tax
        clc
        adc wR13
        dec a
        dec a
        tay
        lda wR14
        sec
        sbc #$0004
        beq _8F69
        bcc _8F69
        sta wR0

        _8F51
        lda wR4
        sta $0000,b,x
        lda wR5
        sta $0000,b,y
        txa
        clc
        adc wR13
        tax
        tya
        clc
        adc wR13
        tay
        dec wR0
        bne _8F51

        _8F69
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8F6E

    .endsection DrawFancyFrameToTilemapEntrySection


    .section DrawTileStringToTilemapEntrySection

      .al
      .xl

      rlDrawTileStringToTilemapEntry ; 87/8F6E

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $87
        lda wR0
        pha
        lda wR1
        pha
        phx
        phy
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR23
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR23+1
        stz wR13
        stz wR1
        txa
        sep #$20
        sta wR1
        xba
        sta @l WRMPYA
        lda structMapMenuTilemapData.Width,b,y
        sta wR13
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        clc
        adc wR1
        asl a
        tay
        lda wR13
        sec
        sbc wR1
        sta wR13
        ldx lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?

        _8FC6
        lda $0000,b,x
        and #$00FF
        beq _8FDC
        clc
        adc @l aCurrentTilemapInfo
        sta [lR23],y
        inc x
        inc y
        inc y
        dec wR13
        bne _8FC6

        _8FDC
        ply
        plx
        pla
        sta wR1
        pla
        sta wR0
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8FE7

    .endsection DrawTileStringToTilemapEntrySection


    .section DrawSmallNumberToTilemapEntrySection

      .al
      .xl

      rlDrawSmallNumberToTilemapEntry ; 87/8FE7

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        ldy wR0
        phy
        and #$00FF
        cmp #$0064
        bcs _906C
        asl a
        pha
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR23
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR23+1
        stz wR0
        txa
        sep #$20
        sta wR0
        xba
        sta @l WRMPYA
        lda structMapMenuTilemapData.Width,b,y
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        clc
        adc wR0
        asl a
        clc
        adc lR23
        sta lR23
        plx
        lda aTwoDigitDecimalTable+1,x
        and #$00FF
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23]
        ldy #$0002
        lda aTwoDigitDecimalTable,x
        and #$00FF
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23],y
        pla
        sta wR0
        ply
        plx
        plp
        plb
        .databank ?
        clc

        _906B
        rtl


        _906C
        plx
        stx wR0
        ply
        plx
        plp
        plb
        .databank ?
        sec
        bra _906B

        .databank 0

        ; 87/9076

    .endsection DrawSmallNumberToTilemapEntrySection


    .section TwoDigitDecimalTableSection

      .al
      .xl

      aTwoDigitDecimalTable ; 87/9076

        ; Read by rlDrawSmallNumberToTilemapEntry, rlDrawTallTwoDigitNumberToTilemapEntry, rlDrawNumberToTilemapEntry.

        .word $0000, $0001, $0002, $0003, $0004, $0005, $0006, $0007
        .word $0008, $0009, $0100, $0101, $0102, $0103, $0104, $0105
        .word $0106, $0107, $0108, $0109, $0200, $0201, $0202, $0203
        .word $0204, $0205, $0206, $0207, $0208, $0209, $0300, $0301
        .word $0302, $0303, $0304, $0305, $0306, $0307, $0308, $0309
        .word $0400, $0401, $0402, $0403, $0404, $0405, $0406, $0407
        .word $0408, $0409, $0500, $0501, $0502, $0503, $0504, $0505
        .word $0506, $0507, $0508, $0509, $0600, $0601, $0602, $0603
        .word $0604, $0605, $0606, $0607, $0608, $0609, $0700, $0701
        .word $0702, $0703, $0704, $0705, $0706, $0707, $0708, $0709
        .word $0800, $0801, $0802, $0803, $0804, $0805, $0806, $0807
        .word $0808, $0809, $0900, $0901, $0902, $0903, $0904, $0905
        .word $0906, $0907, $0908, $0909

        ; 87/913E

    .endsection TwoDigitDecimalTableSection


    .section DrawTallTwoDigitNumberToTilemapEntrySection

      .al
      .xl

      rlDrawTallTwoDigitNumberToTilemapEntry ; 87/913E

        .al
        .xl
        .autsiz
        .databank ?

        ; A = 0-99, X = row and column: draws two two-row digits. Carry set if A is 100 or more.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        ldy wR0
        phy
        and #$00FF
        cmp #$0064
        bcc _9153
        jml _91E4


        _9153
        asl a
        pha
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR23
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR23+1
        stz wR0
        txa
        sep #$20
        sta wR0
        xba
        sta @l WRMPYA
        lda structMapMenuTilemapData.Width,b,y
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        clc
        adc wR0
        asl a
        clc
        adc lR23
        sta lR23
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        asl a
        sta wR0
        plx
        lda aTwoDigitDecimalTable+1,x
        and #$00FF
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23]
        clc
        adc #$0010
        ldy wR0
        sta [lR23],y
        ldy #$0002
        lda aTwoDigitDecimalTable,x
        and #$00FF
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23],y
        clc
        adc #$0010
        inc wR0
        inc wR0
        ldy wR0
        sta [lR23],y
        pla
        sta wR0
        ply
        plx
        plp
        plb
        .databank ?
        clc

        _91E3
        rtl


        _91E4
        plx
        stx wR0
        ply
        plx
        plp
        plb
        .databank ?
        sec
        bra _91E3

        .databank 0

        ; 87/91EE

    .endsection DrawTallTwoDigitNumberToTilemapEntrySection


    .section DrawNumberToTilemapEntrySection

      .al
      .xl

      rlDrawNumberToTilemapEntry ; 87/91EE

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        ldy wR0
        phy
        cmp #$03E8
        bmi _9200
        jml _934A


        _9200
        pha
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR23
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR23+1
        stz wR0
        txa
        dec a
        sep #$20
        sta wR0
        xba
        sta @l WRMPYA
        lda structMapMenuTilemapData.Width,b,y
        sta @l WRMPYB
        nop
        nop
        nop
        rep #$20
        lda @l RDMPY
        clc
        adc wR0
        asl a
        clc
        adc lR23
        sta lR23
        lda structMapMenuTilemapData.Width,b,y
        and #$00FF
        asl a
        sta wR0
        pla
        pha
        cmp #$0000
        bpl _9263
        lda #$20FF
        sta [lR23]
        lda #$0019
        clc
        adc @l aCurrentTilemapInfo
        ora #$2000
        ldy wR0
        sta [lR23],y
        bra _926C


        _9263
        lda #$20FF
        sta [lR23]
        ldy wR0
        sta [lR23],y

        _926C
        pla
        cmp #$0000
        bpl _9276
        eor #$FFFF
        inc a

        _9276
        cmp #$0064
        bmi _92D9
        sta wR13
        lda #$0064
        sta wR14
        jsl rlUnsignedDivide16By8
        lda wR13
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23]
        clc
        adc #$0010
        ldy wR0
        sta [lR23],y
        lda wR10
        cmp #$000A
        bpl _92D9
        ldy #$0002
        lda #$0000
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23],y
        inc y
        inc y
        sta [lR23],y
        sta wR13
        lda wR10
        bpl _92DE
        lda wR13
        clc
        adc #$0010
        inc wR0
        inc wR0
        ldy wR0
        sta [lR23],y
        inc y
        inc y
        sta [lR23],y
        jml _9341


        _92D9
        cmp #$000A
        bmi _9306

        _92DE
        asl a
        tax
        ldy #$0002
        lda aTwoDigitDecimalTable+1,x
        and #$00FF
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23],y
        clc
        adc #$0010
        inc wR0
        inc wR0
        ldy wR0
        sta [lR23],y
        bra _931D


        _9306
        pha
        ldy #$0002
        lda #$00FF
        ora #$2000
        sta [lR23],y
        inc wR0
        inc wR0
        ldy wR0
        sta [lR23],y
        pla
        asl a
        tax

        _931D
        ldy #$0004
        lda aTwoDigitDecimalTable,x
        and #$00FF
        clc
        adc @l aCurrentTilemapInfo
        clc
        adc #$0030
        ora #$2000
        sta [lR23],y
        clc
        adc #$0010
        inc wR0
        inc wR0
        ldy wR0
        sta [lR23],y

        _9341
        pla
        sta wR0
        ply
        plx
        plp
        plb
        .databank ?
        clc

        _9349
        rtl


        _934A
        plx
        stx wR0
        ply
        plx
        plp
        plb
        .databank ?
        sec
        bra _9349

        .databank 0

        ; 87/9354

    .endsection DrawNumberToTilemapEntrySection
