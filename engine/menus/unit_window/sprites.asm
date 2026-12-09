; The unit window's sprites (see open.asm): the page and scroll sprites, the sort
; icons and cursors, the swap cursors, the weapon rank page's icons, the units' map
; sprites, and the colours of the highlight on the selected line.


    .section UnitWindowRenderPageSpritesSection

      .al
      .xl

      rlUnitWindowRenderPageSprites ; 8B/B469

        .al
        .xl
        .autsiz
        .databank ?

        ; Renders the sort icon, the current page's blinking sprite, and the scroll arrows when the list is longer than the window.

        jsr rsUnitWindowRenderWeaponRankSortIcon
        lda wVBlankEnabledFramecount
        and #$0018
        beq _B48B
        stz wR0
        stz wR1
        stz wR4
        stz wR5
        phk
        plb
        .databank $8B
        lda wGameStateStep,b
        asl a
        tax
        lda @l aUnitWindowPageSprites1,x
        tay
        jsl rlPushToOAMBuffer

        _B48B
        lda wUnitWindowMaxRows
        cmp #$000B
        bcc _B4C6
        lda wVBlankEnabledFramecount
        and #$0008
        beq _B4C6
        stz wR0
        stz wR4
        stz wR5
        lda #$0080
        sta wR1
        ldy #$0000
        lda wUnitWindowScrolledLines
        cmp wUnitWindowCanScrollDownFlag
        beq _B4BC
        inc y
        inc y
        cmp #$0000
        bne _B4BC
        inc y
        inc y

        _B4BC
        phk
        plb
        .databank $8B
        lda <>aUnitWindowPageSprites2,b,y
        tay
        jsl rlPushToOAMBuffer

        _B4C6
        rtl

        .databank 0

        ; 8B/B4C7

    .endsection UnitWindowRenderPageSpritesSection


    .section Data8BB4C7Section

      .al
      .xl

      aUnitWindowPageSprites1 ; 8B/B4C7

        ; Read by rlUnitWindowRenderPageSprites.

        .word $B4D3, $B4DA, $B4DA, $B4DA, $B4DA, $B4E6, $0001, $C2F1
        .word $0A21, $0270, $0000, $21C2, $300A, $C2F1, $0A21, $0170
        .word $0000, $21C2, $300A

        ; 8B/B4ED

      aUnitWindowPageSprites2 ; 8B/B4ED

        ; Read by rlUnitWindowRenderPageSprites.

        .word $B4F3, $B4FA, $B506, $0001, $C201, $0CAF, $02B0, $0100
        .word $AFC2, $B00C, $C201, $0C52, $0130, $0100, $52C2, $300C

        ; 8B/B50D

    .endsection Data8BB4C7Section


    .section UnitWindowRenderWeaponRankSortIconSection

      .al
      .xl

      rsUnitWindowRenderWeaponRankSortIcon ; 8B/B50D

        .al
        .xl
        .autsiz
        .databank ?

        ; Renders the icon of the weapon type being sorted by. FE5: rlUnitWindowRenderWeaponRankWeaponRankSortIcon.

        lda wUnitWindowSortType
        sec
        sbc #UNIT_WINDOW_SORT_WEAPON_RANK
        bmi _B533
        cmp #$000A
        bpl _B533
        asl a
        tax
        lda aUnitWindowWeaponRankSortIconTiles,x
        sta wR4
        stz wR0
        stz wR1
        stz wR5
        phk
        plb
        .databank $8B
        ldy #<>aUnitWindowWeaponRankSortIconSprite
        jsl rlPushToOAMBuffer

        _B533
        rts

        .databank 0

        ; 8B/B534

      aUnitWindowWeaponRankSortIconSprite ; 8B/B534

        _Sprites := [[(  29,    8), $21, SpriteLarge, $040, 3, 5, false, false]]

        .structSpriteArray aUnitWindowWeaponRankSortIconSprite._Sprites

    .endsection UnitWindowRenderWeaponRankSortIconSection


    .section Data8BB53BSection

      .al
      .xl

      aUnitWindowWeaponRankSortIconTiles ; 8B/B53B

        ; Read by rsUnitWindowRenderWeaponRankSortIcon.

        .word $0000, $0002, $0004, $0006, $0008, $000A, $000C, $000E
        .word $0020, $0022

        ; 8B/B54F

    .endsection Data8BB53BSection


    .section UnitWindowRenderUnitSwapCursorsSection

      .al
      .xl

      rlUnitWindowRenderUnitSwapCursors ; 8B/B54F

        .al
        .xl
        .autsiz
        .databank ?

        ; The cursors shown while swapping two units' places in the list. FE5: rlUnitWindowFE4RenderUnitSwapCursors.

        lda wUnitWindowCursorYCoordinate
        dec a
        sta wR1
        lda #$0000
        sta wR0
        lda wUnitWindowSortTypeFlag
        jsl rlDrawHandCursor
        lda wUnitWindowUnitSwapStep
        beq _B58E
        lda wVBlankEnabledFramecount
        and #$0001
        bne _B58E
        lda wUnitWindowUnitSwapStartCursorYCoordinate
        dec a
        sec
        sbc wUnitWindowScrollPixels
        sta wR1
        lda #$0000
        sta wR0
        stz wR4
        stz wR5
        phk
        plb
        .databank $8B
        ldy #<>aUnitWindowUnitSwapCursorSprite
        jsl rlPushToOAMBuffer

        _B58E
        rtl

        .databank 0

        ; 8B/B58F

      aUnitWindowUnitSwapCursorSprite ; 8B/B58F

        _Sprites := [[(   0,    0), $21, SpriteLarge, $002, 2, 0, false, false]]

        .structSpriteArray aUnitWindowUnitSwapCursorSprite._Sprites

    .endsection UnitWindowRenderUnitSwapCursorsSection


    .section UnitWindowRenderWeaponRankIconsSection

      .al
      .xl

      rsUnitWindowRenderWeaponRankIcons ; 8B/B871

        .al
        .xl
        .autsiz
        .databank ?

        ; Renders the weapon type icons of the weapon rank page (page 4). FE5: rsUnitWindowRenderWeaponRankIcons.

        stz wR0
        stz wR1
        stz wR4
        stz wR5
        lda #<>aUnitWindowWeaponRankIconSprites
        tay
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 8B/B882

      aUnitWindowWeaponRankIconSprites ; 8B/B882

        ; The ten weapon type icons of the weapon rank page (rsUnitWindowRenderWeaponRankIcons).

        _Sprites := [[(  84,   33), $21, SpriteLarge, $040, 3, 5, false, false]]
        _Sprites ..= [[( 100,   33), $21, SpriteLarge, $042, 3, 5, false, false]]
        _Sprites ..= [[( 116,   33), $21, SpriteLarge, $044, 3, 5, false, false]]
        _Sprites ..= [[( 132,   33), $21, SpriteLarge, $046, 3, 5, false, false]]
        _Sprites ..= [[( 148,   33), $21, SpriteLarge, $048, 3, 5, false, false]]
        _Sprites ..= [[( 164,   33), $21, SpriteLarge, $04A, 3, 5, false, false]]
        _Sprites ..= [[( 180,   33), $21, SpriteLarge, $04C, 3, 5, false, false]]
        _Sprites ..= [[( 196,   33), $21, SpriteLarge, $04E, 3, 5, false, false]]
        _Sprites ..= [[( 212,   33), $21, SpriteLarge, $060, 3, 5, false, false]]
        _Sprites ..= [[( 228,   33), $21, SpriteLarge, $062, 3, 5, false, false]]

        .structSpriteArray aUnitWindowWeaponRankIconSprites._Sprites

        ; 8B/B8B6

    .endsection UnitWindowRenderWeaponRankIconsSection


    .section UnitWindowCopyLineHighlightColorsSection

      .al
      .xl

      rsUnitWindowCopyLineHighlightColors ; 8B/B8B6

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the colours of the highlight on the selected line; runs every frame. FE5: rsUnitWindowFE4CopyLineHighlightColors.

        lda wUnitWindowSortTypeFlag
        ora wUnitWindowUnitSwapStep
        beq _B8C4
        jml _B9C5


        _B8C4
        phk
        plb
        .databank $8B
        sep #$20
        ldx #$001A
        lda #$10

        _B8CD
        sta aUnitWindowHighlightLineCounts,x
        dec x
        bpl _B8CD
        rep #$20
        lda wUnitWindowCurrentHighlightLine
        and #$00FF
        tax
        sep #$20
        ldy #$0010
        lda #$01

        _B8E5
        sta aUnitWindowHighlightLineCounts,x
        inc x
        dec y
        bne _B8E5
        rep #$20
        stz wR3
        stz wR4

        _B8F3
        lda wUnitWindowCurrentHighlightLine
        cmp wR3
        beq _B926
        lda wR3
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda <>aUnitWindowLineHighlightColors2+1,b,x
        phx
        pha
        lda wR4
        tax
        pla
        sta aUnitWindowHighlightLineColors + 1,x
        txy
        plx
        lda @l aUnitWindowLineHighlightColors2,x
        tyx
        sta aUnitWindowHighlightLineColors,x
        lda wR4
        clc
        adc #$0003
        sta wR4
        bra _B95A


        _B926
        ldx #$0000

        _B929
        lda aUnitWindowHighlightColors+1,x
        phx
        pha
        lda wR4
        tax
        pla
        sta aUnitWindowHighlightLineColors + 1,x
        plx
        lda aUnitWindowHighlightColors,x
        phx
        pha
        lda wR4
        tax
        pla
        sta aUnitWindowHighlightLineColors,x
        txa
        clc
        adc #$0003
        sta wR4
        plx
        inc x
        inc x
        inc x
        cpx #$0030
        beq _B95A
        jml _B929


        _B95A
        lda wR3
        inc a
        sta wR3
        cmp #$000B
        beq _B968
        jml _B8F3


        _B968
        lda wUnitWindowHighlightCounter
        bne _B9B3
        lda wUnitWindowHighlightStep
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda #$0000
        sta wR0
        ldy #$0010

        _B981
        phx
        lda <>aUnitWindowLineHighlightColors1+1,b,x
        ldx wR0
        sta aUnitWindowHighlightColors+1,x
        plx
        lda <>aUnitWindowLineHighlightColors1,b,x
        phx
        ldx wR0
        sta aUnitWindowHighlightColors,x
        inc x
        inc x
        inc x
        stx wR0
        plx
        inc x
        inc x
        inc x
        dec y
        bne _B981
        lda wUnitWindowHighlightStep
        inc a
        cmp #$0016
        bne _B9AF
        lda #$0000

        _B9AF
        sta wUnitWindowHighlightStep

        _B9B3
        lda wUnitWindowHighlightCounter
        inc a
        cmp #$0006
        bne _B9C0
        lda #$0000

        _B9C0
        sta wUnitWindowHighlightCounter
        rts


        _B9C5
        sep #$20
        ldx #$001A
        lda #$10

        _B9CC
        sta aUnitWindowHighlightLineCounts,x
        dec x
        bpl _B9CC
        rep #$20
        ldx #$0000

        _B9D8
        lda @l aUnitWindowLineHighlightColors2+1,x
        sta aUnitWindowHighlightLineColors + 1,x
        lda @l aUnitWindowLineHighlightColors2,x
        sta aUnitWindowHighlightLineColors,x
        inc x
        inc x
        inc x
        cpx #$0024
        bne _B9D8
        lda #$0000
        sta aUnitWindowHighlightLineColors + 1,x
        sta aUnitWindowHighlightLineColors,x
        rts

        .databank 0

        ; 8B/B9FC

    .endsection UnitWindowCopyLineHighlightColorsSection


    .section Data8BB9FCSection

      .al
      .xl

      aUnitWindowLineHighlightColors1 ; 8B/B9FC

        ; Read by rsUnitWindowCopyLineHighlightColors.

        .word $8001, $0163, $6280, $8001, $0162, $6280, $8001, $0161
        .word $6180, $8001, $8160, $6081, $8281, $8160, $6083, $8381
        .word $8160, $6084, $8481, $8160, $6083, $8381, $8160, $6082
        .word $8181, $0160, $6080, $8001, $0161, $6180, $8001, $0162
        .word $6280, $8001, $0163, $6280, $8001, $0162, $6280, $8001
        .word $0161, $6180, $8001, $8160, $6081, $8281, $8160, $6083
        .word $8381, $8160, $6084, $8481, $8160, $6083, $8381, $8160
        .word $6082, $8181, $0160, $6080, $8001, $0161, $6180, $8001
        .word $0162, $6280

        ; 8B/BA80

      aUnitWindowLineHighlightColors2 ; 8B/BA80

        ; Read by rsUnitWindowCopyLineHighlightColors.

        .word $0081, $81E1, $E200, $0081, $81E3, $E400, $0081, $81E5
        .word $E600, $0081, $81E7, $E800, $0081, $81E9, $EA00, $0081
        .word $01EB, $EF00

        ; 8B/BAA4

    .endsection Data8BB9FCSection


    .section UnitWindowGetUnitSpriteInfosSection

      .al
      .xl

      rlUnitWindowGetUnitSpriteInfos ; 8B/BAA4

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowFE4GetUnitSpriteInfos.

        ldx #$008E

        _BAA7
        lda #$FFFF
        sta aDeploymentTable._MapSpriteID,x
        dec x
        dec x
        bpl _BAA7
        lda #$0017
        sta wRoutineVariable1,b
        ldx #$002E

        _BABB
        phx
        lda wRoutineVariable1,b
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        sta wSelectedUnitDataRAMPointer,b
        plx
        lda wSelectedUnitDataRAMPointer,b
        beq _BAE1
        jsl rlGetSelectedUnitMapSprite
        bit #$8000
        bne _BADD
        sta aDeploymentTable._MapSpriteID,x
        bra _BAE1


        _BADD
        sta aDeploymentTable._MapSpriteID + $60,x

        _BAE1
        dec wRoutineVariable1,b
        dec x
        dec x
        bpl _BABB
        rtl

        .databank 0

        ; 8B/BAE9

    .endsection UnitWindowGetUnitSpriteInfosSection


    .section UnitWindowRenderSpritesSection

      .al
      .xl

      rsUnitWindowRenderSprites ; 8B/BAE9

        .al
        .xl
        .autsiz
        .databank ?

        ; Renders the sort direction cursor, the "ready to promote" sprites and the map sprites. FE5: rsUnitWindowFE4RenderSprites.

        stz wR0
        stz wR1
        stz wR4
        stz wR5
        lda wUnitWindowSortDirection
        bne _BAFC
        ldy #<>aUnitWindowSortDescendingArrowSprite
        bra _BAFF


        _BAFC
        ldy #<>aUnitWindowSortAscendingArrowSprite

        _BAFF
        jsl rlPushToOAMBuffer
        lda wVBlankEnabledFramecount
        and #$0018
        beq _BB38
        lda #$0000

        _BB0D
        sta wR15
        asl a
        tax
        lda aUnitWindowReadyToPromoteFlags,x
        beq _BB2F
        lda aUnitWindowRowYCoordinates,x
        sec
        sbc wUnitWindowScrollPixels
        sta wR1
        stz wR0
        stz wR4
        stz wR5
        ldy #<>aUnitWindowReadyToPromoteSprite
        jsl rlPushToOAMBuffer

        _BB2F
        lda wR15
        inc a
        cmp wUnitWindowMaxRows
        bne _BB0D

        _BB38
        jsr rsUnitWindowGetCurrentLineUnit
        phk
        plb
        .databank $8B
        ldx #$002E
        lda wUnitWindowCurrentLine
        dec a
        asl a
        sta wR0

        _BB48
        cpx wR0
        beq _BB50
        dec x
        dec x
        bra _BB48


        _BB50
        lda wUnitWindowUnitSwapStartSlot
        dec a
        asl a
        sta wR0
        cpx wR0
        bne _BB67
        lda wVBlankEnabledFramecount
        and #$0001
        beq _BB67
        jml _BBE1


        _BB67
        phx
        lda aUnitWindowSpriteSlots,x
        asl a
        tax
        lda aDeploymentTable._MapSpriteID + $60,x
        cmp #$FFFF
        beq _BB83
        lda aTallMapSpriteSlotTiles2,x
        sta wR4
        lda #<>aUnitWindowTallMapSprite
        tay
        bra _BB8D


        _BB83
        lda aShortMapSpriteSlotTiles,x
        sta wR4
        lda #<>aUnitWindowMapSprite
        tay

        _BB8D
        plx
        phx
        phy
        ldy #$2C00
        cpx #$0000
        bne _BBA1
        lda wUnitWindowScrollPixels
        bne _BBA1
        ldy #$3C00

        _BBA1
        tya
        sta wR5
        lda wUnitWindowCurrentLine
        dec a
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitStates
        bit #UnitStateMoved
        bne _BBC4
        jsl rlGetSelectedUnitStatus
        cmp #StatusSleep
        bne _BBCE

        _BBC4
        lda wR5
        and #$F1FF
        ora #$0E00
        sta wR5

        _BBCE
        ply
        plx
        stz wR0
        lda @l aUnitWindowRowYCoordinates,x
        sec
        sbc wUnitWindowScrollPixels
        sta wR1
        jsl rlPushToOAMBuffer

        _BBE1
        lda wUnitWindowMaxRows
        dec a
        asl a
        tax

        _BBE8
        phx
        lda wUnitWindowCurrentLine
        dec a
        asl a
        sta wR0
        cpx wR0
        bne _BBF9
        jml _BC7D


        _BBF9
        lda wUnitWindowUnitSwapStartSlot
        dec a
        asl a
        sta wR0
        cpx wR0
        bne _BC10
        lda wVBlankEnabledFramecount
        and #$0001
        beq _BC10
        jml _BC7D


        _BC10
        phx
        lda aUnitWindowSpriteSlots,x
        asl a
        tax
        lda aDeploymentTable._MapSpriteID + $60,x
        plx
        cmp #$FFFF
        beq _BC7D
        ldy #$2C00
        cpx #$0000
        bne _BC32
        lda wUnitWindowScrollPixels
        bne _BC32
        ldy #$3C00

        _BC32
        tya
        sta wR5
        lda aUnitWindowDeploymentSlots,x
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitStates
        bit #UnitStateMoved
        bne _BC4E
        jsl rlGetSelectedUnitStatus
        cmp #StatusSleep
        bne _BC58

        _BC4E
        lda wR5
        and #$F1FF
        ora #$0E00
        sta wR5

        _BC58
        plx
        phx
        lda aUnitWindowSpriteSlots,x
        asl a
        tax
        lda aTallMapSpriteSlotTiles2,x
        plx
        sta wR4
        lda #<>aUnitWindowTallMapSprite
        tay
        stz wR0
        lda @l aUnitWindowRowYCoordinates,x
        sec
        sbc wUnitWindowScrollPixels
        sta wR1
        phx
        jsl rlPushToOAMBuffer

        _BC7D
        plx
        dec x
        dec x
        bmi _BC86
        jml _BBE8


        _BC86
        lda wUnitWindowMaxRows
        dec a
        asl a
        tax

        _BC8D
        lda wUnitWindowCurrentLine
        dec a
        asl a
        sta wR0
        cpx wR0
        bne _BC9D
        jml _BD29


        _BC9D
        lda wUnitWindowUnitSwapStartSlot
        dec a
        asl a
        sta wR0
        cpx wR0
        bne _BCB4
        lda wVBlankEnabledFramecount
        and #$0001
        beq _BCB4
        jml _BD29


        _BCB4
        phx
        lda aUnitWindowSpriteSlots,x
        asl a
        tax
        lda aDeploymentTable._MapSpriteID,x
        plx
        cmp #$FFFF
        beq _BD29
        phy
        phx
        ldy #$2C00
        cpx #$0000
        bne _BCD8
        lda wUnitWindowScrollPixels
        bne _BCD8
        ldy #$3C00

        _BCD8
        tya
        sta wR5
        plx
        lda aUnitWindowDeploymentSlots,x
        sta wSelectedUnitDataRAMPointer,b
        phx
        jsl rlGetSelectedUnitStates
        bit #UnitStateMoved
        bne _BCF6
        jsl rlGetSelectedUnitStatus
        cmp #StatusSleep
        bne _BD00

        _BCF6
        lda wR5
        and #$F1FF
        ora #$0E00
        sta wR5

        _BD00
        plx
        ply
        phx
        lda aUnitWindowSpriteSlots,x
        asl a
        tax
        lda aShortMapSpriteSlotTiles,x
        plx
        sta wR4
        lda #<>aUnitWindowMapSprite
        tay
        stz wR0
        lda @l aUnitWindowRowYCoordinates,x
        sec
        sbc wUnitWindowScrollPixels
        sta wR1
        phy
        phx
        jsl rlPushToOAMBuffer
        plx
        ply

        _BD29
        dec x
        dec x
        bmi _BD31
        jml _BC8D


        _BD31
        lda wUnitWindowCurrentLine
        dec a
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        sta wSelectedUnitDataRAMPointer,b
        rts

        .databank 0

        ; 8B/BD40

    .endsection UnitWindowRenderSpritesSection


    .section Data8BBD40Section

      .al
      .xl

      aUnitWindowRowYCoordinates ; 8B/BD40

        ; Read by rsUnitWindowRenderSprites.

        .byte $38, $00, $48, $00, $58, $00, $68, $00, $78, $00, $88, $00, $98, $00, $A8, $00
        .byte $B8, $00, $C8, $00, $D8, $00, $E8, $00, $F8, $00, $08, $01, $18, $01, $28, $01
        .byte $38, $01, $48, $01, $58, $01, $68, $01, $78, $01, $88, $01, $98, $01, $A8, $01

      aUnitWindowMapSprite ; 8B/BD70

        _Sprites := [[(  16,    0), $21, SpriteLarge, $080, 0, 0, false, false]]

        .structSpriteArray aUnitWindowMapSprite._Sprites

        ; 8B/BD77

      aUnitWindowTallMapSprite ; 8B/BD77

        _Sprites := [[(  16,    0), $21, SpriteLarge, $140, 0, 0, false, false]]
        _Sprites ..= [[(  16,  -16), $21, SpriteLarge, $142, 0, 0, false, false]]

        .structSpriteArray aUnitWindowTallMapSprite._Sprites

        ; 8B/BD83

      aUnitWindowReadyToPromoteSprite ; 8B/BD83

        _Sprites := [[(  12,    6), $21, SpriteLarge, $004, 2, 4, false, false]]
        _Sprites ..= [[(  28,    6), $00, SpriteSmall, $006, 2, 4, false, false]]

        .structSpriteArray aUnitWindowReadyToPromoteSprite._Sprites

        ; 8B/BD8F

      aUnitWindowSortAscendingArrowSprite ; 8B/BD8F

        _Sprites := [[(  58,    9), $00, SpriteSmall, $009, 3, 4, false, false]]
        _Sprites ..= [[(  58,   17), $00, SpriteSmall, $019, 3, 4, false, false]]

        .structSpriteArray aUnitWindowSortAscendingArrowSprite._Sprites

        ; 8B/BD9B

      aUnitWindowSortDescendingArrowSprite ; 8B/BD9B

        _Sprites := [[(  58,   17), $00, SpriteSmall, $009, 3, 4, false, true]]
        _Sprites ..= [[(  58,    9), $00, SpriteSmall, $019, 3, 4, false, true]]

        .structSpriteArray aUnitWindowSortDescendingArrowSprite._Sprites

        ; 8B/BDA7

    .endsection Data8BBD40Section


    .section UnitWindowGetCurrentLineUnitSection

      .al
      .xl

      rsUnitWindowGetCurrentLineUnit ; 8B/BDA7

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowFE4GetCurrentLineUnit.

        lda wUnitWindowPageScrollFlag
        bne _BDEF
        lda wUnitWindowSortTypeFlag
        bne _BDEF
        ora wUnitWindowUnitSwapStep
        bne _BDEF
        lda wUnitWindowCurrentLine
        dec a
        asl a
        sta wUnitWindowCurrentLineSlotOffset
        tax
        lda aUnitWindowDeploymentSlots,x
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitStates
        bit #UnitStateMoved
        bne _BDEF
        jsl rlGetSelectedUnitStatus
        cmp #StatusSleep
        beq _BDEF
        lda wUnitWindowCurrentLineSlotOffset
        lda aUnitWindowSpriteSlots,x
        asl a
        sta wUnitWindowCurrentLineSlotOffset
        tax
        jsl rlAnimateUnitWindowLineSprite

        _BDEF
        rts

        .databank 0

        ; 8B/BDF0

    .endsection UnitWindowGetCurrentLineUnitSection


    .section UnitWindowRenderSortSelectorCursorSection

      .al
      .xl

      rsUnitWindowRenderSortSelectorCursor ; 8B/C0F0

        .al
        .xl
        .autsiz
        .databank ?

        ; The cursor over the column being picked as the sort. FE5: rlUnitWindowRenderSortSelectorCursor.

        phk
        plb
        .databank $8B
        lda wGameStateStep,b
        xba
        lsr a
        lsr a
        lsr a
        sta wR0
        lda wUnitWindowCurrentColumn
        asl a
        clc
        adc wR0
        tax
        lda @l aUnitWindowSortCursorXPositions,x
        sta wR0
        lda #$0011
        sta wR1
        stz wR4
        stz wR5
        lda wVBlankEnabledFramecount
        lsr a
        lsr a
        lsr a
        and #$0003
        asl a
        tax
        lda @l aUnitWindowSortCursorSprites,x
        tay
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 8B/C127

    .endsection UnitWindowRenderSortSelectorCursorSection


    .section Data8BC127Section

      .al
      .xl

      aUnitWindowSortCursorSprites ; 8B/C127

        ; Read by rsUnitWindowRenderSortSelectorCursor.

        .word $C12F, $C13B, $C147, $C153, $0002, $C200, $0C05, $0032
        .word $1BC2, $B20C, $0002, $C200, $0C04, $0032, $1CC2, $B20C
        .word $0002, $C200, $0C05, $0032, $1BC2, $B20C, $0002, $C200
        .word $0C06, $0032, $1AC2, $B20C

        ; 8B/C15F

      aUnitWindowSortCursorXPositions ; 8B/C15F

        ; Read by rsUnitWindowRenderSortSelectorCursor.

        .word $0020, $005C, $0098, $00B0, $00C8, $00E0, $0000, $0000
        .word $00A0, $00B0, $00C0, $00D0, $00E0, $00F0, $0100, $0110
        .word $0020, $0063, $00A0, $00BC, $00DC, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0020, $0050, $0068, $0080, $0098, $00B0, $00C8, $00E0
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0020, $0058, $0084, $00AC, $00D0, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0020, $0055, $0065, $0075, $0085, $0095, $00A5, $00B5
        .word $00C5, $00D5, $00E5, $0000, $0000, $0000, $0000, $0000
        .word $0020, $0068, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000

        ; 8B/C21F

    .endsection Data8BC127Section
