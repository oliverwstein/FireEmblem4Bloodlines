; The status screen's sprites on the stat page (see open.asm): the portrait and map
; sprite, the inventory cursor, the promotion and drop markers, the weapon rank
; icons and leadership stars, the inventory icons, and the scroll arrow.


    .section StatusScreenDrawPortraitAndMapSpriteSection

      .al
      .xl

      rsStatusScreenDrawPortraitAndMapSprite ; 89/89AD

        .al
        .xl
        .autsiz
        .databank ?

        ; Every frame: the portrait (twelve 16x16 sprites, aStatusScreenPortraitSprites) and the unit's map sprite (rsStatusScreenDrawMapSprite).

        sep #$20
        lda #$89
        pha
        plb
        .databank $89
        rep #$20
        lda #$0062
        sta wR0
        lda #$000C
        sta wR1
        stz wR4
        stz wR5
        ldy #<>aStatusScreenPortraitSprites
        jsl rlPushToOAMBuffer
        jsr rsStatusScreenDrawMapSprite
        rts

        .databank 0

        ; 89/89CE

    .endsection StatusScreenDrawPortraitAndMapSpriteSection


    .section StatusScreenDrawItemCursorSection

      .al
      .xl

      rsStatusScreenDrawItemCursor ; 89/89CE

        .al
        .xl
        .autsiz
        .databank ?

        ; The hand cursor beside the inventory row wStatusScreenTemp0885.

        phb
        php
        phk
        plb
        .databank $89
        lda #$0076
        sta wR0
        lda wStatusScreenTemp0885,b
        clc
        adc #$006A
        sta wR1
        lda #$0000
        jsl rlDrawHandCursor
        plp
        plb
        .databank $89
        rts

        .databank 0

        ; 89/89EA

    .endsection StatusScreenDrawItemCursorSection


    .section StatusScreenDrawMapSpriteSection

      .al
      .xl

      rsStatusScreenDrawMapSprite ; 89/89EA

        .al
        .xl
        .autsiz
        .databank ?

        ; The promotion marker (rsStatusScreenDrawPromotionMarker), then the unit's map sprite, animated by rlUploadSelectedUnitMapSpriteFrame unless the unit is dead or captive; a large (mounted) map sprite uses the array with its top half.

        phb
        php
        phk
        plb
        .databank $89
        jsr rsStatusScreenDrawPromotionMarker
        lda wStatusScreenGreyIndex
        cmp #$0008
        beq _89FE
        jsl rlUploadSelectedUnitMapSpriteFrame

        _89FE
        phk
        plb
        .databank $89
        lda #$000B
        sta wR0
        .if LANG == "jpn"
          lda #$0016
        .else
          lda #$0014                ; 2 px higher, level with the class name
        .endif
        sta wR1
        stz wR4
        stz wR5
        ldx wActiveUnitDeploymentOffset,b
        jsl rlGetSelectedUnitMapSprite
        and #$8000
        bne _8A1F
        ldy #<>aStatusScreenSmallMapSprite
        bra _8A22


        _8A1F
        ldy #<>aStatusScreenLargeMapSprite

        _8A22
        jsl rlPushToOAMBuffer
        plp
        plb
        .databank $89
        rts

        .databank 0

        ; 89/8A29


      aStatusScreenSmallMapSprite ; 89/8A29

        _Sprites := [[(   4,    4), $21, SpriteLarge, $0E0, 3, 1, false, false]]

        .structSpriteArray aStatusScreenSmallMapSprite._Sprites

      aStatusScreenLargeMapSprite ; 89/8A30

        _Sprites := [[(   4,    6), $21, SpriteLarge, $0E0, 3, 1, false, false]]
        _Sprites ..= [[(   4,   -2), $00, SpriteSmall, $0F2, 3, 1, false, false]]
        _Sprites ..= [[(  12,   -2), $00, SpriteSmall, $0F3, 3, 1, false, false]]

        .structSpriteArray aStatusScreenLargeMapSprite._Sprites

    .endsection StatusScreenDrawMapSpriteSection


    .section StatusScreenDrawPromotionMarkerSection

      .al
      .xl

      rsStatusScreenDrawPromotionMarker ; 89/8A41

        .al
        .xl
        .autsiz
        .databank ?

        ; Blinks aStatusScreenPromotionMarker beside the portrait when the unit is at its promotion level (wStatusScreenCanPromote).

        lda wStatusScreenCanPromote
        cmp #$0001
        bne _8A60
        lda wVBlankEnabledFramecount
        and #$0018
        beq _8A60
        stz wR0
        stz wR1
        stz wR4
        stz wR5
        ldy #<>aStatusScreenPromotionMarker
        jsl rlPushToOAMBuffer

        _8A60
        rts

        .databank 0

        ; 89/8A61

    .endsection StatusScreenDrawPromotionMarkerSection


    .section Data898A61Section

      .al
      .xl

      aStatusScreenData898A61Unused ; 89/8A61

        ; Nothing reads these twelve bytes.

        .byte $00, $01, $02, $01, $00, $01, $02, $03, $04, $03, $02, $01

      aStatusScreenPromotionMarker ; 89/8A6D

        _Sprites := [[(  13,   36), $00, SpriteSmall, $004, 3, 2, false, false]]
        _Sprites ..= [[(  21,   36), $00, SpriteSmall, $005, 3, 2, false, false]]
        _Sprites ..= [[(  29,   36), $00, SpriteSmall, $006, 3, 2, false, false]]

        .structSpriteArray aStatusScreenPromotionMarker._Sprites

        ; 89/8A7E

    .endsection Data898A61Section


    .section StatusScreenDrawRankIconsAndStarsSection

      .al
      .xl

      rsStatusScreenDrawRankIconsAndStars ; 89/8A7E

        .al
        .xl
        .autsiz
        .databank ?

        ; Every frame on the stat page: the leadership stars (none if the unit has a commander, or in step $08), and the ten weapon type icons beside the weapon ranks, which scroll with BG3.

        lda wGameStateStep,b
        cmp #STATUS_SCREEN_STEP_SKILL_DETAILS
        beq _8A9A
        lda wStatusScreenCommander
        bne _8A9A
        lda wStatusScreenLeadership
        ldx #$003F
        ldy #$00F3
        jsl rlStatusScreenDrawLeadershipStars

        _8A9A
        sep #$20
        lda #$89
        pha
        plb
        .databank $89
        rep #$20
        ldy #<>aStatusScreenWeaponRankIcons
        lda #$007E
        sta wR0
        lda #$00F1
        sec
        sbc wBufferBG3VOFS
        sta wR1
        lda #$0000
        sta wR4
        lda #$2000
        sta wR5
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 89/8AC1


      aStatusScreenWeaponRankIcons ; 89/8AC1

        _Sprites := [[(   1,    0), $21, SpriteLarge, $100, 2, 6, false, false]]
        _Sprites ..= [[(   1,   16), $21, SpriteLarge, $102, 2, 6, false, false]]
        _Sprites ..= [[(   1,   32), $21, SpriteLarge, $104, 2, 6, false, false]]
        _Sprites ..= [[(   1,   48), $21, SpriteLarge, $106, 2, 6, false, false]]
        _Sprites ..= [[(   1,   64), $21, SpriteLarge, $108, 2, 6, false, false]]
        _Sprites ..= [[(  57,    0), $21, SpriteLarge, $10A, 2, 6, false, false]]
        _Sprites ..= [[(  57,   16), $21, SpriteLarge, $10C, 2, 6, false, false]]
        _Sprites ..= [[(  57,   32), $21, SpriteLarge, $10E, 2, 6, false, false]]
        _Sprites ..= [[(  57,   48), $21, SpriteLarge, $120, 2, 6, false, false]]
        _Sprites ..= [[(  57,   64), $21, SpriteLarge, $122, 2, 6, false, false]]

        .structSpriteArray aStatusScreenWeaponRankIcons._Sprites

    .endsection StatusScreenDrawRankIconsAndStarsSection


    .section StatusScreenDrawEquippedWeaponIconSection

      .al
      .xl

      rsStatusScreenDrawEquippedWeaponIcon ; 89/8AF5

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; The weapon type icon of the first weapon the unit can use, beside the attack figures.

        jsl rlGetFirstEquippableWeaponInInventory
        lda wCurrentItemDataROMPointer,b
        beq _8B29
        jsl rlGetItemWeaponType
        tax
        sep #$20
        lda #$89
        pha
        plb
        .databank $89
        rep #$20
        lda #$00C8
        sta wR0
        lda #$0049
        sta wR1
        lda @l aStatusScreenWeaponTypeIconTiles,x
        and #$00FF
        sta wR4
        stz wR5
        phk
        plb
        .databank $89
        ldy #<>aStatusScreenWeaponTypeIcon
        jsl rlPushToOAMBuffer

        _8B29
        rts

        .databank 0

        ; 89/8B2A

    .endsection StatusScreenDrawEquippedWeaponIconSection


    .section StatusScreenWeaponTypeIconTilesSection

      .al
      .xl

      aStatusScreenWeaponTypeIconTiles ; 89/8B2A

        ; Read by rsStatusScreenDrawEquippedWeaponIcon: a byte per weapon type, added to the
        ; icon sprite's tile.

        .byte $00, $02, $04, $06, $08, $0A, $0C, $0E, $20, $22

      aStatusScreenWeaponTypeIcon ; 89/8B34

        _Sprites := [[(   0,  -64), $21, SpriteLarge, $100, 3, 6, false, false]]

        .structSpriteArray aStatusScreenWeaponTypeIcon._Sprites

        ; 89/8B3B

    .endsection StatusScreenWeaponTypeIconTilesSection


    .section StatusScreenDrawInventoryIconsSection

      .al
      .xl

      rsStatusScreenDrawInventoryIcons ; 89/8B3B

        .al
        .xl
        .autsiz
        .databank ?

        ; The drop marker (rsStatusScreenDrawDropMarker), then an item icon for each of the wCastleListSubCount items, scrolling with BG3. rlLoadUnitInventoryIcons loaded the icons into consecutive sprite tiles.

        jsr rsStatusScreenDrawDropMarker
        lda wCastleListSubCount,b
        sec
        sbc #$0001
        bmi _8B7F
        tax

        _8B48
        sep #$20
        lda #$89
        pha
        plb
        .databank $89
        rep #$20
        ldy #<>aStatusScreenInventoryIcon
        lda #$0086
        sta wR0
        lda @l aStatusScreenInventoryRowY,x
        and #$00FF
        clc
        adc #$00A9
        sec
        sbc wBufferBG3VOFS
        sta wR1
        lda @l aStatusScreenInventoryIconTiles,x
        and #$00FF
        sta wR4
        lda #$0000
        sta wR5
        phx
        jsl rlPushToOAMBuffer
        plx
        dec x
        bpl _8B48

        _8B7F
        rts

        .databank 0

        ; 89/8B80

    .endsection StatusScreenDrawInventoryIconsSection


    .section StatusScreenInventoryRowYSection

      .al
      .xl

      aStatusScreenInventoryRowY ; 89/8B80

        ; A byte per inventory row: its Y on the page.

        .byte $00, $10, $20, $30, $40, $50, $60, $70

        ; 89/8B88

    .endsection StatusScreenInventoryRowYSection


    .section Data898B88Section

      .al
      .xl

      aStatusScreenInventoryIconTiles ; 89/8B88

        ; A byte per inventory row: the tile offset of its item icon (rlLoadUnitInventoryIcons loaded
        ; the icons in that order).

        .byte $00, $02, $04, $06, $08, $0A, $0C, $0E

      aStatusScreenInventoryIcon ; 89/8B90

        _Sprites := [[(   0,  -64), $21, SpriteLarge, $060, 2, 3, false, false]]

        .structSpriteArray aStatusScreenInventoryIcon._Sprites

        ; 89/8B97

    .endsection Data898B88Section


    .section StatusScreenDrawDropMarkerSection

      .al
      .xl

      rsStatusScreenDrawDropMarker ; 89/933C

        .al
        .xl
        .autsiz
        .databank ?

        ; A marker beside the inventory row of the item the unit drops when defeated or holds as unique (wStatusScreenDropItemSlot), if any.

        phk
        plb
        .databank $89
        lda wStatusScreenDropItemSlot
        beq _935E
        tax
        lda @l aStatusScreenDropMarkerY,x
        and #$00FF
        sec
        sbc wBufferBG3VOFS
        sta wR1
        stz wR0
        stz wR4
        stz wR5
        ldy #<>aStatusScreenDropMarker
        jsl rlPushToOAMBuffer

        _935E
        rts

        .databank 0

        ; 89/935F

    .endsection StatusScreenDrawDropMarkerSection


    .section Data89935FSection

      .al
      .xl

      aStatusScreenDropMarkerY ; 89/935F

        ; A byte per inventory slot (0-7 from wStatusScreenDropItemSlot): the marker's Y.

        .byte $00, $00, $10, $20, $30, $40, $50, $60

      aStatusScreenDropMarker ; 89/9367

        _Sprites := [[( 214,  105), $21, SpriteLarge, $007, 2, 3, false, false]]

        .structSpriteArray aStatusScreenDropMarker._Sprites

        ; 89/936E

    .endsection Data89935FSection


    .section StatusScreenDrawScrollArrowSection

      .al
      .xl

      rsStatusScreenDrawScrollArrow ; 89/94B8

        .al
        .xl
        .autsiz
        .databank ?

        ; Game state routine $07's work, every frame: a blinking arrow that points down at the top of the stat page and up at the bottom.

        phk
        plb
        .databank $89
        lda wVBlankEnabledFramecount
        and #$0018
        beq _9508
        lda wStatusScreenScroll
        beq _94EE
        cmp #STATUS_SCREEN_SCROLL_BOTTOM
        bne _9508
        lda wGameStateStep,b
        cmp #STATUS_SCREEN_STEP_BOTTOM_PAGE
        bne _9508
        lda #$0075
        sta wR0
        lda #$0055
        sta wR1
        stz wR4
        lda #$8000
        sta wR5
        ldy #<>aStatusScreenScrollArrow
        jsl rlPushToOAMBuffer
        bra _9508


        _94EE
        lda wGameStateStep,b
        bne _9508
        lda #$0075
        sta wR0
        lda #$00D3
        sta wR1
        stz wR4
        stz wR5
        ldy #<>aStatusScreenScrollArrow
        jsl rlPushToOAMBuffer

        _9508
        rts

        .databank 0

        ; 89/9509


      aStatusScreenScrollArrow ; 89/9509

        _Sprites := [[(   0,    0), $21, SpriteLarge, $00C, 2, 0, false, false]]

        .structSpriteArray aStatusScreenScrollArrow._Sprites

    .endsection StatusScreenDrawScrollArrowSection


    .section StatusScreenDrawLeadershipStarsSection

      .al
      .xl

      rlStatusScreenDrawLeadershipStars ; 89/9FA1

        .al
        .xl
        .autsiz
        .databank ?

        ; A star sprites in a row from X, Y (Y scrolls with BG3), 11 pixels apart.

        cmp #$0000
        beq _9FD4
        phk
        plb
        .databank $89
        sty wR12
        stx wR13
        sta wR14
        stz wR15
        stz wR4
        stz wR5

        _9FB4
        lda wR12
        sec
        sbc wBufferBG3VOFS
        sta wR1
        lda wR13
        sta wR0
        clc
        adc #$000B
        sta wR13
        ldy #<>aStatusScreenLeadershipStar
        jsl rlPushToOAMBuffer
        inc wR15
        lda wR15
        cmp wR14
        bne _9FB4

        _9FD4
        rtl

        .databank 0

        ; 89/9FD5


      aStatusScreenLeadershipStar ; 89/9FD5

        _Sprites := [[(   0,    0), $21, SpriteLarge, $00E, 3, 0, false, false]]

        .structSpriteArray aStatusScreenLeadershipStar._Sprites

    .endsection StatusScreenDrawLeadershipStarsSection


    .section SpriteArray89A72ESection

      .al
      .xl

      aStatusScreenPortraitSprites ; 89/A72E

        _Sprites := [[(  32,   48), $21, SpriteLarge, $004A, 3, 4, false, false]]
        _Sprites ..= [[(  16,   48), $21, SpriteLarge, $0048, 3, 4, false, false]]
        _Sprites ..= [[(   0,   48), $21, SpriteLarge, $0046, 3, 4, false, false]]
        _Sprites ..= [[(  32,   32), $21, SpriteLarge, $002A, 3, 4, false, false]]
        _Sprites ..= [[(  16,   32), $21, SpriteLarge, $0028, 3, 4, false, false]]
        _Sprites ..= [[(   0,   32), $21, SpriteLarge, $0026, 3, 4, false, false]]
        _Sprites ..= [[(  32,   16), $21, SpriteLarge, $0044, 3, 4, false, false]]
        _Sprites ..= [[(  16,   16), $21, SpriteLarge, $0042, 3, 4, false, false]]
        _Sprites ..= [[(   0,   16), $21, SpriteLarge, $0040, 3, 4, false, false]]
        _Sprites ..= [[(  32,    0), $21, SpriteLarge, $0024, 3, 4, false, false]]
        _Sprites ..= [[(  16,    0), $21, SpriteLarge, $0022, 3, 4, false, false]]
        _Sprites ..= [[(   0,    0), $21, SpriteLarge, $0020, 3, 4, false, false]]

        .structSpriteArray aStatusScreenPortraitSprites._Sprites

        ; 89/A76C

    .endsection SpriteArray89A72ESection
