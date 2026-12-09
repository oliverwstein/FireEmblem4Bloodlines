; Moving through the unit window's list (see open.asm): to the first or last unit,
; a page up or down, redrawing the rows' item icons; and swapping two units' places.


    .section UnitWindowMoveToLastUnitSection

      .al
      .xl

      rsUnitWindowMoveToLastUnit ; 8B/B596

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowFE4MoveToLastUnit.

        phk
        plb
        .databank $8B
        lda wUnitWindowCurrentLine
        sta wR0
        lda wUnitWindowMaxRows
        sta wUnitWindowCurrentLine
        cmp #$000A
        bpl _B5E3
        lda #$0000
        sta wUnitWindowScrolledLines
        lda wUnitWindowMaxRows
        dec a
        sta wUnitWindowCurrentHighlightLine
        asl a
        tax
        lda @l aUnitWindowPageCursorYPositions,x
        sta wUnitWindowCursorYCoordinate
        lda wUnitWindowScrolledLines
        asl a
        tax
        lda @l aUnitWindowRowScrollOffsets,x
        sta wUnitWindowScrollPixels
        lda wR0
        cmp wUnitWindowMaxRows
        beq _B5E2
        lda #$0006
        jsl rlPlaySoundEffect

        _B5E2
        rts


        _B5E3
        lda wUnitWindowMaxRows
        sec
        sbc #$000A
        sta wUnitWindowScrolledLines
        lda #$0009
        sta wUnitWindowCurrentHighlightLine
        lda #$00CA
        sta wUnitWindowCursorYCoordinate
        lda wUnitWindowScrolledLines
        asl a
        tax
        lda @l aUnitWindowRowScrollOffsets,x
        sta wUnitWindowScrollPixels
        lda wR0
        cmp wUnitWindowMaxRows
        beq _B61A
        lda #$0006
        jsl rlPlaySoundEffect

        _B61A
        rts

        .databank 0

        ; 8B/B61B

    .endsection UnitWindowMoveToLastUnitSection


    .section Data8BB61BSection

      .al
      .xl

      aUnitWindowRowScrollOffsets ; 8B/B61B

        ; Read by rsUnitWindowMoveToLastUnit, rsUnitWindowMoveToNextPage, rsUnitWindowMoveToPreviousPage.

        .word $0000, $0010, $0020, $0030, $0040, $0050, $0060, $0070
        .word $0080, $0090, $00A0, $00B0, $00C0, $00D0, $00E0, $00F0

        ; 8B/B63B

    .endsection Data8BB61BSection


    .section UnitWindowMoveToNextPageSection

      .al
      .xl

      rsUnitWindowMoveToNextPage ; 8B/B63B

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowFE4MoveToNextPage.

        lda wUnitWindowCurrentLine
        sta wR0
        lda wUnitWindowScrolledLines
        clc
        adc #$000A
        cmp wUnitWindowCanScrollDownFlag
        beq _B655
        bcc _B655
        jml _B659


        _B655
        jml _B6E1


        _B659
        lda wUnitWindowScrolledLines
        cmp wUnitWindowCanScrollDownFlag
        beq _B68F
        lda wUnitWindowCanScrollDownFlag
        sta wUnitWindowScrolledLines
        lda wUnitWindowScrolledLines
        clc
        adc wUnitWindowCurrentHighlightLine
        inc a
        sta wUnitWindowCurrentLine
        lda wUnitWindowScrolledLines
        asl a
        tax
        lda aUnitWindowRowScrollOffsets,x
        sta wUnitWindowScrollPixels
        lda #$0006
        jsl rlPlaySoundEffect
        rts


        _B68F
        lda wUnitWindowMaxRows
        sta wUnitWindowCurrentLine
        lda wUnitWindowMaxRows
        cmp #$000B
        bmi _B6BE
        lda #$0009
        sta wUnitWindowCurrentHighlightLine
        lda #$00CA
        sta wUnitWindowCursorYCoordinate
        lda wR0
        cmp wUnitWindowMaxRows
        beq _B6BD
        lda #$0006
        jsl rlPlaySoundEffect

        _B6BD
        rts


        _B6BE
        lda wUnitWindowMaxRows
        dec a
        sta wUnitWindowCurrentHighlightLine
        asl a
        tax
        lda aUnitWindowPageCursorYPositions,x
        sta wUnitWindowCursorYCoordinate
        lda wR0
        cmp wUnitWindowMaxRows
        beq _B6E0
        lda #$0006
        jsl rlPlaySoundEffect

        _B6E0
        rts


        _B6E1
        lda wUnitWindowCurrentLine
        clc
        adc #$000A
        sta wUnitWindowCurrentLine
        lda wUnitWindowScrolledLines
        clc
        adc #$000A
        sta wUnitWindowScrolledLines
        asl a
        tax
        lda aUnitWindowRowScrollOffsets,x
        sta wUnitWindowScrollPixels
        lda #$0006
        jsl rlPlaySoundEffect
        rts

        .databank 0

        ; 8B/B70B

    .endsection UnitWindowMoveToNextPageSection


    .section Data8BB70BSection

      .al
      .xl

      aUnitWindowPageCursorYPositions ; 8B/B70B

        ; Read by rsUnitWindowMoveToLastUnit, rsUnitWindowMoveToNextPage.

        .word $003A, $004A, $005A, $006A, $007A, $008A, $009A, $00AA
        .word $00BA, $00CA

        ; 8B/B71F

    .endsection Data8BB70BSection


    .section UnitWindowMoveToFirstUnitSection

      .al
      .xl

      rsUnitWindowMoveToFirstUnit ; 8B/B71F

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowFE4MoveToFirstUnit.

        lda wUnitWindowCurrentLine
        sta wR0
        lda #$0000
        sta wUnitWindowScrolledLines
        sta wUnitWindowCurrentHighlightLine
        sta wUnitWindowScrollPixels
        lda #$003A
        sta wUnitWindowCursorYCoordinate
        lda #$0001
        sta wUnitWindowCurrentLine
        lda wR0
        cmp #$0001
        beq _B750
        lda #$0006
        jsl rlPlaySoundEffect

        _B750
        rts

        .databank 0

        ; 8B/B751

      rsUnitWindowMoveToPreviousPage ; 8B/B751

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowFE4MoveToPreviousPage.

        lda wUnitWindowScrolledLines
        sec
        sbc #$000A
        beq _B7A9
        bpl _B7A9
        lda wUnitWindowScrolledLines
        beq _B77F
        lda #$0000
        sta wUnitWindowScrolledLines
        sta wUnitWindowScrollPixels
        lda wUnitWindowCurrentHighlightLine
        inc a
        sta wUnitWindowCurrentLine
        lda #$0006
        jsl rlPlaySoundEffect
        rts


        _B77F
        lda wUnitWindowCurrentLine
        sta wR0
        lda #$0001
        sta wUnitWindowCurrentLine
        lda #$0000
        sta wUnitWindowCurrentHighlightLine
        lda #$003A
        sta wUnitWindowCursorYCoordinate
        lda wR0
        cmp #$0001
        beq _B7A8
        lda #$0006
        jsl rlPlaySoundEffect

        _B7A8
        rts


        _B7A9
        lda wUnitWindowCurrentLine
        sec
        sbc #$000A
        sta wUnitWindowCurrentLine
        lda wUnitWindowScrolledLines
        sec
        sbc #$000A
        sta wUnitWindowScrolledLines
        asl a
        tax
        lda aUnitWindowRowScrollOffsets,x
        sta wUnitWindowScrollPixels
        lda #$0006
        jsl rlPlaySoundEffect
        rts

        .databank 0

        ; 8B/B7D3

      rsUnitWindowRenderItemIcons ; 8B/B7D3

        .al
        .xl
        .autsiz
        .databank ?

        ; Renders the units' equipped weapon icons. FE5: rsUnitWindowFE4RenderItemIcons.

        phk
        plb
        .databank $8B
        stz wR15
        stz wR5
        stz wR0

        _B7DB
        lda wR15
        cmp wUnitWindowMaxRows
        beq _B809
        lda wR15
        asl a
        tax
        lda @l aUnitWindowItemIconYCoordinates,x
        sec
        sbc wUnitWindowScrollPixels
        sta wR1
        lda aUnitWindowSpriteSlots,x
        asl a
        tax
        lda @l aUnitWindowItemIconTiles,x
        sta wR4
        ldy #<>aUnitWindowItemIconSprite
        jsl rlPushToOAMBuffer
        inc wR15
        bra _B7DB


        _B809
        rts

        .databank 0

        ; 8B/B80A

      aUnitWindowItemIconSprite ; 8B/B80A

        _Sprites := [[(  79,    0), $21, SpriteLarge, $000, 2, 3, false, false]]

        .structSpriteArray aUnitWindowItemIconSprite._Sprites

    .endsection UnitWindowMoveToFirstUnitSection


    .section Data8BB811Section

      .al
      .xl

      aUnitWindowItemIconTiles ; 8B/B811

        ; Read by rsUnitWindowRenderItemIcons.

        .word $00E0, $00E2, $00E4, $00E6, $00E8, $00EA, $00EC, $00EE
        .word $0100, $0102, $0104, $0106, $0108, $010A, $010C, $010E
        .word $0120, $0122, $0124, $0126, $0128, $012A, $012C, $012E

        ; 8B/B841

      aUnitWindowItemIconYCoordinates ; 8B/B841

        ; Read by rsUnitWindowRenderItemIcons.

        .word $0037, $0047, $0057, $0067, $0077, $0087, $0097, $00A7
        .word $00B7, $00C7, $00D7, $00E7, $00F7, $0107, $0117, $0127
        .word $0137, $0147, $0157, $0167, $0177, $0187, $0197, $01A7

        ; 8B/B871

    .endsection Data8BB811Section


    .section UnitWindowHandleUnitSwapSection

      .al
      .xl

      rsUnitWindowHandleUnitSwap ; 8B/C391

        .al
        .xl
        .autsiz
        .databank ?

        ; Input while swapping two units: A or Y swaps the selected unit with the one picked first (rsUnitWindowSwapUnits) and resets the sort, B cancels.

        lda wUnitWindowUnitSwapStep
        cmp #$0002
        beq _C3A3
        cmp #$0003
        beq _C3A7
        jml _C3AB


        _C3A3
        jml _C40B


        _C3A7
        jml _C42B


        _C3AB
        lda wJoy1New
        bit #$8000
        bne _C3F1
        bit #$4080
        bne _C3B8

        _C3B7
        rts


        _C3B8
        lda wUnitWindowCurrentLine
        cmp wUnitWindowUnitSwapStartSlot
        beq _C3F1
        lda #$000A
        jsl rlPlaySoundEffect
        lda wUnitWindowCurrentLine
        dec a
        tax
        lda wUnitWindowUnitSwapStartSlot
        dec a
        jsr rsUnitWindowSwapUnits
        jsl rlUnitWindowGetPromotionFlagsAndWeapons
        lda #UNIT_WINDOW_SORT_JOIN_ORDER
        sta wUnitWindowSortType
        sta wUnitWindowSortDirection
        lda #$0002
        sta wUnitWindowUnitSwapStep
        jml _C3B7


        _C3F1
        lda #$0021
        jsl rlPlaySoundEffect

        _C3F8
        lda #$0000
        sta wUnitWindowUnitSwapStep
        sta wUnitWindowUnitSwapStartCursorYCoordinate
        sta wUnitWindowUnitSwapStartSlot
        jml _C3B7


        _C40B
        ldx #$01C8
        lda #$0030
        .if LANG == "jpn"
          ldy #$0005
        .else
          ldy #$0006                          ; English name slots are 6 tiles wide (cols 4-9); same size
        .endif
        jsl rlClearTilemapRect
        jsl rlUnitWindowDrawUnitNames
        jsl rlUnitWindowDrawPage
        lda #$0003
        sta wUnitWindowUnitSwapStep
        jml _C3B7


        _C42B
        jsl rlUnitWindowDrawUnitSkills
        lda #$0000
        sta wUnitWindowUnitSwapStep
        jml _C3F8

        .databank 0

        ; 8B/C43A

    .endsection UnitWindowHandleUnitSwapSection


    .section UnitWindowSwapUnitsSection

      .al
      .xl

      rsUnitWindowSwapUnits ; 8B/C9B6

        .al
        .xl
        .autsiz
        .databank ?

        ; A, X: two lines, counted from 0. Swaps their deployment and sprite slots, then renumbers aUnitJoinOrder from the new order.

        asl a
        tay
        txa
        asl a
        tax
        sta wR1
        lda aUnitWindowDeploymentSlots,x
        sta wR0
        tyx
        lda aUnitWindowDeploymentSlots,x
        ldx wR1
        sta aUnitWindowDeploymentSlots,x
        lda wR0
        tyx
        sta aUnitWindowDeploymentSlots,x
        ldx wR1
        lda aUnitWindowSpriteSlots,x
        sta wR0
        tyx
        lda aUnitWindowSpriteSlots,x
        ldx wR1
        sta aUnitWindowSpriteSlots,x
        lda wR0
        tyx
        sta aUnitWindowSpriteSlots,x
        lda #$0001
        sta wR0
        stz wR2

        _C9F6
        lda wR2
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        beq _CA19
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitGenerationID
        dec a
        tax
        sep #$20
        lda wR0
        sta aUnitJoinOrder[0],x
        rep #$20
        inc wR0
        inc wR2
        bra _C9F6


        _CA19
        rts

        .databank 0

        ; 8B/CA1A

    .endsection UnitWindowSwapUnitsSection
