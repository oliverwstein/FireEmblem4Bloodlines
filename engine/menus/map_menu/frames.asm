; The map menus' frames on BG2 (see core.asm): moving, resizing and redrawing
; them, and the frame types (aMapMenuTypePointers).


    .section MoveMapMenuFrameSection

      .al
      .xl

      rlMoveMapMenuFrame ; 85/87F2

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Sets the current map menu's position to wMapMenuNewPosition and redraws only the frame layer. Nothing in the build reaches this.

        phb
        php
        phk
        plb
        .databank $85
        jsl rlGetMapMenuRows
        lda wMapMenuNewPosition,b
        jsl rlSetMapMenuPosition
        jsl rlRedrawMapMenuFrameRows
        jsl rlGetMapMenuYPositions
        lda wR10
        cmp @l wR12
        bcc _8819
        lda @l wR13
        cmp wR11
        bcs _881D

        _8819
        jsl rlDrawMapMenuFrame

        _881D
        plp
        plb
        .databank $85
        rtl

        .databank 0

        ; 85/8820

      rlHideMapMenuFrame ; 85/8820

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $85
        jsl rlGetMapMenuPosition
        ora #$8000
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenuFrame
        plp
        plb
        .databank $85
        rtl

        .databank 0

        ; 85/8835

      rlShowMapMenuFrame ; 85/8835

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $85
        jsl rlGetMapMenuPosition
        and #$7FFF
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenuFrame
        plp
        plb
        .databank $85
        rtl

        .databank 0

        ; 85/884A

    .endsection MoveMapMenuFrameSection


    .section ResizeMapMenuFrameSection

      .al
      .xl

      rlResizeMapMenuFrame ; 85/884A

        .al
        .xl
        .autsiz
        .databank ?

        ; A = new width and height of the current map menu; redraws only the frame layer.

        phb
        php
        phk
        plb
        .databank $85
        phy
        pha
        jsl rlGetMapMenuRows
        pla
        jsl rlSetMapMenuTilemapArea
        jsl rlRedrawMapMenuFrameRows
        jsl rlGetMapMenuYPositions
        lda wR10
        cmp @l wR12
        bcc _8871
        lda @l wR13
        cmp wR11
        bcs _8875

        _8871
        jsl rlDrawMapMenuFrame

        _8875
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 85/8879

      rlDrawMapMenuFrame ; 85/8879

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the current map menu's frame on BG2 (rlMapMenuBuildTilemap).

        jsl rlGetMapMenuRows
        jsl rlMapMenuBuildTilemap
        rtl

        .databank 0

        ; 85/8882

      rlCloseMapMenu ; 85/8882

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets $0534 to $FFFF, runs rlMoveMapMenu (works with the menu's rectangle in
        ; wR10-wR13), then rlRemoveMapMenu.

        lda #$FFFF
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        jsl rlRemoveMapMenu
        rtl

        .databank 0

        ; 85/8891

      rlClearMapMenuFrameRows ; 85/8891

        .al
        .xl
        .autsiz
        .databank ?

        ; Fills rows wR12-wR13 of the frame layer (aBG2TilemapBuffer.Page1) with tile $030F.

        phb
        php
        phk
        plb
        .databank $85
        phx
        phy
        lda wR13
        sec
        sbc wR12
        bcc _88EE
        asl a
        tay
        lda wR12
        xba
        lsr a
        lsr a
        clc
        adc #$7B88
        tax
        sep #$20
        lda #$7E
        pha
        rep #$20
        plb
        .databank $7E

        _88B2
        lda #$030F
        sta $0000,b,x
        sta $0002,b,x
        sta $0004,b,x
        sta $0006,b,x
        sta $0008,b,x
        sta $000A,b,x
        sta $000C,b,x
        sta $000E,b,x
        sta $0010,b,x
        sta $0012,b,x
        sta $0014,b,x
        sta $0016,b,x
        sta $0018,b,x
        sta $001A,b,x
        sta $001C,b,x
        sta $001E,b,x
        txa
        clc
        adc #$0020
        tax
        dec y
        bne _88B2

        _88EE
        ply
        plx
        plp
        plb
        .databank $7E
        rtl

        .databank 0

        ; 85/88F3

      rlRedrawMapMenuFrameRows ; 85/88F3

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears rows wR12-wR13 of the frame layer and draws the frame of every open map menu, back to front.

        phb
        php
        phk
        plb
        .databank $85
        phx
        phy
        lda lMapMenuListHead,b
        ora lMapMenuListHead+1,b
        beq _8957
        lda wR12
        cmp #$0020
        bcs _8957
        lda wR13
        cmp #$0020
        bcs _8957
        jsl rlClearMapMenuFrameRows
        lda lMapMenuRAMEntryPointer,b
        pha
        lda lMapMenuRAMEntryPointer+1,b
        pha
        phb
        lda lMapMenuListHead,b
        sta lMapMenuRAMEntryPointer,b
        lda lMapMenuListHead+1,b
        sta lMapMenuRAMEntryPointer+1,b

        _8928
        jsl rlMapMenuBuildTilemap
        sep #$20
        lda @l lMapMenuRAMEntryPointer+2
        pha
        rep #$20
        plb
        .databank ?
        lda $000C,b,y
        ora $000D,b,y
        beq _894E
        lda $000C,b,y
        sta @l lMapMenuRAMEntryPointer
        lda $000D,b,y
        sta @l lMapMenuRAMEntryPointer+1
        bra _8928


        _894E
        plb
        .databank ?
        pla
        sta lMapMenuRAMEntryPointer+1,b
        pla
        sta lMapMenuRAMEntryPointer,b

        _8957
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 85/895C

    .endsection ResizeMapMenuFrameSection


    .section BeginMapMenuFrameSection

      .al
      .xl

      rsBeginMapMenuFrame ; 85/89C5

        .al
        .xl
        .autsiz
        .databank ?

        ; Creates a tilemap entry for the frame, as large as the menu, from aMapMenuFrameTilemapData.

        jsl rlGetMapMenuTilemapArea
        pha
        lda #(`aMapMenuFrameTilemapData)<<8
        sta lR18+1
        lda #<>aMapMenuFrameTilemapData
        sta lR18
        jsl rlLoadMapMenuTilemapData
        pla
        jsl rlSetTilemapEntryArea
        rts

        .databank 0

        ; 85/89DE

    .endsection BeginMapMenuFrameSection


    .section MapMenuFrameTilemapDataSection

      .al
      .xl

      aMapMenuFrameTilemapData ; 85/89DE
        .byte $00, $00, $88, $7B, $7E, $00, $4A, $D5, $7F

    .endsection MapMenuFrameTilemapDataSection


    .section EndMapMenuFrameSection

      .al
      .xl

      rsEndMapMenuFrame ; 85/89E7

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the frame's tiles into the frame layer at the menu's position and frees its tilemap entry.

        jsl rlGetMapMenuTileIndex
        tax
        jsl rlCopyTilemapEntryToBG
        jsl rlRemoveMapMenuTilemapRAMEntry
        rts

        .databank 0

        ; 85/89F5

      rsDrawMapMenuFrameType0 ; 85/89F5

        .al
        .xl
        .autsiz
        .databank ?

        jsr rsBeginMapMenuFrame
        stz aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType0Fill)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType0Fill
        sta lR18
        jsl rlFillTilemapEntryWithPattern
        lda #(`aMapMenuFrameType0Border)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType0Border
        sta lR18
        jsl rlDrawFancyFrameToTilemapEntry
        jsr rsEndMapMenuFrame
        rts

        .databank 0

        ; 85/8A1B

    .endsection EndMapMenuFrameSection


    .section MapMenuFrameType0FillSection

      .al
      .xl

      aMapMenuFrameType0Fill ; 85/8A1B
        .byte $07, $03
        .word $236C, $236D, $236C, $236D, $236D, $236C, $236D, $236C
        .word $236C, $236D, $236C, $236C, $236D, $236C, $236C, $236C
        .word $236D, $236C, $236D, $236D, $236C

      aMapMenuFrameType0Border ; 85/8A47
        .word $2368, $2369, $2369, $2369, $236A, $236B, $236C, $236D
        .word $2376, $2377, $2376, $2377, $236C, $236D, $236E, $2378
        .word $236F, $236F, $2379, $237A

    .endsection MapMenuFrameType0FillSection


    .section DrawMapMenuFrameType1Section

      .al
      .xl

      rsDrawMapMenuFrameType1 ; 85/8A6F

        .al
        .xl
        .autsiz
        .databank ?

        jsr rsBeginMapMenuFrame
        stz aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType1Fill)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType1Fill
        sta lR18
        jsl rlFillTilemapEntryWithPattern
        lda #(`aMapMenuFrameType1Border)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType1Border
        sta lR18
        jsl rlDrawFancyFrameToTilemapEntry
        jsr rsEndMapMenuFrame
        rts

        .databank 0

        ; 85/8A95

    .endsection DrawMapMenuFrameType1Section


    .section MapMenuFrameType1FillSection

      .al
      .xl

      aMapMenuFrameType1Fill ; 85/8A95
        .byte $04, $03
        .word $236C, $236D, $236C, $236D, $236C, $236C, $236D, $236C
        .word $236C, $236C, $236D, $236C

      aMapMenuFrameType1Border ; 85/8AAF
        .word $237B, $237C, $2369, $2369, $236A, $237D, $236C, $236D
        .word $2376, $2377, $2376, $2377, $236C, $236D, $236E, $237E
        .word $237F, $236F, $2379, $237A

    .endsection MapMenuFrameType1FillSection


    .section DrawMapMenuFrameType2Section

      .al
      .xl

      rsDrawMapMenuFrameType2 ; 85/8AD7

        .al
        .xl
        .autsiz
        .databank ?

        jsr rsBeginMapMenuFrame
        stz aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType2Fill)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType2Fill
        sta lR18
        jsl rlFillTilemapEntryWithPattern
        lda #(`aMapMenuFrameType2Border)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType2Border
        sta lR18
        jsl rlDrawFancyFrameToTilemapEntry
        jsr rsEndMapMenuFrame
        rts

        .databank 0

        ; 85/8AFD

    .endsection DrawMapMenuFrameType2Section


    .section MapMenuFrameType2FillSection

      .al
      .xl

      aMapMenuFrameType2Fill ; 85/8AFD
        .byte $07, $03
        .word $236C, $236D, $236C, $236D, $236D, $236C, $236D, $236C
        .word $236C, $236D, $236C, $236C, $236D, $236C, $236C, $236C
        .word $236D, $236C, $236D, $236D, $236C

      aMapMenuFrameType2Border ; 85/8B29
        .word $2368, $2369, $2369, $2369, $236A, $236B, $236C, $236D
        .word $2376, $2377, $2376, $2377, $236C, $236D, $236E, $2378
        .word $236F, $236F, $2379, $237A

    .endsection MapMenuFrameType2FillSection


    .section DrawMapMenuFrameType3Section

      .al
      .xl

      rsDrawMapMenuFrameType3 ; 85/8B51

        .al
        .xl
        .autsiz
        .databank ?

        lda #$1800
        sta aCurrentTilemapInfo,b
        bra rsDrawMapMenuFrameType4._8B5F

        .databank 0

        ; 85/8B59

      rsDrawMapMenuFrameType4 ; 85/8B59

        .al
        .xl
        .autsiz
        .databank ?

        lda #$1C00
        sta aCurrentTilemapInfo,b

        _8B5F
        jsr rsBeginMapMenuFrame
        lda #(`aMapMenuFrameType3Fill)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType3Fill
        sta lR18
        jsl rlFillTilemapEntryWithPattern
        lda #$2340
        tsb aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType3TopEdge)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType3TopEdge
        sta lR18
        ldx #$0101
        jsl rlDrawTileStringToTilemapEntry
        lda #$23FF
        trb aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType3Border)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType3Border
        sta lR18
        jsl rlDrawFancyFrameToTilemapEntry
        jsl rlGetTilemapEntryWidth
        and #$00FF
        cmp #$000C
        bcc _8BCF
        lda #$2340
        tsb aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType3WideEdge1)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType3WideEdge1
        sta lR18
        ldx #$0001
        jsl rlDrawTileStringToTilemapEntry
        lda #(`aMapMenuFrameType3WideEdge2)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType3WideEdge2
        sta lR18
        ldx #$0101
        jsl rlDrawTileStringToTilemapEntry

        _8BCF
        jsr rsEndMapMenuFrame
        rts

        .databank 0

        ; 85/8BD3

    .endsection DrawMapMenuFrameType3Section


    .section MapMenuFrameType3FillSection

      .al
      .xl

      aMapMenuFrameType3Fill ; 85/8BD3
        .byte $06, $03
        .word $2345, $2346, $2347, $2348, $2349, $234A, $2348, $2349
        .word $234A, $2355, $2356, $2357, $2355, $2356, $2357, $2345
        .word $2346, $2347

      aMapMenuFrameType3WideEdge1 ; 85/8BF9
        .byte $0B, $0C, $0D, $0E, $0E, $0C, $0E, $0D, $0F, $00

      aMapMenuFrameType3WideEdge2 ; 85/8C03
        .byte $1B, $1C, $1D, $1E, $1D, $1C, $1E, $1D, $1F, $00

      aMapMenuFrameType3TopEdge ; 85/8C0D
        .byte $18, $19, $18, $14, $19, $14, $18, $14, $19, $18, $19, $14, $18, $19, $14, $19
        .byte $14, $18, $19, $14, $18, $19, $14, $19, $00

      aMapMenuFrameType3Border ; 85/8C26
        .word $2343, $2344, $2344, $6344, $6343, $2353, $2354, $6354
        .word $6353, $2350, $2352, $A350, $A351, $E351, $A352, $A340
        .word $A341, $A341, $A341, $A342

    .endsection MapMenuFrameType3FillSection


    .section DrawMapMenuFrameType5Section

      .al
      .xl

      rsDrawMapMenuFrameType5 ; 85/8C4E

        .al
        .xl
        .autsiz
        .databank ?

        lda #$1800
        sta aCurrentTilemapInfo,b
        bra rsDrawMapMenuFrameType6._8C5C

      rsDrawMapMenuFrameType6 ; 85/8C56

        .al
        .xl
        .autsiz
        .databank ?

        ; Type 5's frame with the tile base $1C00. No menu found uses type 6.

        lda #$1C00
        sta aCurrentTilemapInfo,b

        _8C5C
        jsr rsBeginMapMenuFrame
        lda #(`aMapMenuFrameType5Fill)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType5Fill
        sta lR18
        jsl rlFillTilemapEntryWithPattern
        lda #$23FF
        trb aCurrentTilemapInfo,b
        lda #(`aMapMenuFrameType5Border)<<8
        sta lR18+1
        lda #<>aMapMenuFrameType5Border
        sta lR18
        jsl rlDrawFancyFrameToTilemapEntry
        jsr rsEndMapMenuFrame
        rts

        .databank 0

        ; 85/8C85

    .endsection DrawMapMenuFrameType5Section


    .section MapMenuFrameType5FillSection

      .al
      .xl

      aMapMenuFrameType5Fill ; 85/8C85
        .byte $06, $03
        .word $2345, $2346, $2347, $2348, $2349, $234A, $2348, $2349
        .word $234A, $2355, $2356, $2357, $2355, $2356, $2357, $2345
        .word $2346, $2347

      aMapMenuFrameType5Border ; 85/8CAB
        .word $2340, $2341, $2341, $6341, $2342, $2350, $2351, $6351
        .word $2352, $2350, $2352, $A350, $A351, $E351, $A352, $A340
        .word $A341, $A341, $A341, $A342

    .endsection MapMenuFrameType5FillSection
