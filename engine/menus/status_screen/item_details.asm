; The status screen's inventory cursor (step $03; see open.asm): the selected
; item's details over the stats, its sprites (icon, uses, weapon triangle), and its
; description.


    .section StatusScreenDrawItemDetailsSection

      .al
      .xl

      rlStatusScreenDrawItemDetails ; 89/876D

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the details of the item in wStatusScreenItemSlot over the stats: name, uses and rank for a staff, and for a weapon also hit, might, range, weight and kills (uses and kills only for a player unit). Ends with the description and a DMA of the area.

        ldx #$02C0
        lda #$0010
        ldy #$0010
        jsl rlClearTilemapRect
        lda wStatusScreenItemSlot
        jsl rlGetItemROMDataByInventorySlot
        lda wCurrentItemDataROMPointer,b
        beq _87B5
        lda #$2000
        sta aCurrentTilemapInfo,b
        jsl rlGetItemNamePointer
        lda lRoutineVariable+1,b
        sta lR18+1
        lda lRoutineVariable,b
        sta lR18
        ldx #$0B04
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusDetailName
        .endif
        lda #$3400
        sta aCurrentTilemapInfo,b
        jsl rlGetItemEquipmentType
        cmp #$0000
        bne _87B6
        jml _8811


        _87B5
        rtl


        _87B6
        cmp #$0001
        beq _87CC
        jsr rsStatusScreenDrawItemDescription
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$2C0, $0400, $80, $B2C0

        rtl


        _87CC
        lda wStatusScreenFactionSlot
        bne _87EB
        lda wStatusScreenItemSlot
        jsl rlGetItemDurabilityOfInventorySlot
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$02D8
        jsl rlDrawMenuTextNumber

        _87EB
        jsl rlGetItemWeaponRank
        cmp #$FFFF
        bne _87F7
        lda #$0004

        _87F7
        ldx #$0005
        ldy #$000D
        jsr rsDrawWeaponRankLetter
        jsr rsStatusScreenDrawItemDescription
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$2C0, $0400, $80, $B2C0

        rtl


        _8811
        lda wItemDescViewMode,b
        beq +
        jml _WeaponPopup
        +
        lda #$3400
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenItemHitLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenItemHitLabel
        sta lR18
        ldx #$0F03
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusItemLabel
        .endif
        lda #(`aStatusScreenItemMightLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenItemMightLabel
        sta lR18
        ldx #$1104
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusItemLabel
        .endif
        lda #(`aStatusScreenItemRangeLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenItemRangeLabel
        sta lR18
        ldx #$1304
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusItemLabel
        .endif
        lda #(`aStatusScreenItemWeightLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenItemWeightLabel
        sta lR18
        ldx #$1505
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusItemLabel
        .endif
        jsl rlGetItemWeaponRank
        cmp #$FFFF
        bne _8867
        lda #$0004

        _8867
        ldx #$0005
        ldy #$000D
        jsr rsDrawWeaponRankLetter
        lda wStatusScreenFactionSlot
        bne _888F
        lda wStatusScreenItemSlot
        jsl rlGetItemDurabilityOfInventorySlot
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$02D8
        jsl rlDrawMenuTextNumber

        _888F
        jsl rlGetItemAccuracy
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$03D2
        jsl rlDrawMenuTextNumber
        jsl rlGetItemMight
        cmp #$00FF
        beq _88C0
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0452
        jsl rlDrawMenuTextNumber
        bra _88DD


        _88C0
        lda #$3800
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenNoMightText)<<8
        sta lR18+1
        lda #<>aStatusScreenNoMightText
        sta lR18
        ldx #$1109
        jsl rlDrawMenuTextLine
        lda #$3400
        sta aCurrentTilemapInfo,b

        _88DD
        lda wSelectedInventorySlot,b
        sta wStatusScreenSavedInventorySlot
        lda wStatusScreenItemSlot
        sta wSelectedInventorySlot,b
        jsl rlGetSelectedItemRange
        lda wR11
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$04D6
        jsl rlDrawMenuTextNumber
        lda wStatusScreenSavedInventorySlot
        sta wSelectedInventorySlot,b
        lda wR10
        ldx #$3920
        stx wR5
        ldx #$0001
        stx wR6
        ldx #$04D2
        jsl rlDrawMenuTextNumber
        lda #$3800
        sta wR1
        lda #$02A0
        sta wR2
        lda #$0001
        sta wR0
        ldx #$04D4
        jsl rlDrawBG3TileRun
        jsl rlGetItemWeight
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0552
        jsl rlDrawMenuTextNumber
        lda wStatusScreenFactionSlot
        bne _8962
        jsl rlGetItemRAMKillCountAndCritAbility
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0352
        jsl rlDrawMenuTextNumber

        _8962
        jsr rsStatusScreenDrawWeaponDescription
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$2C0, $0400, $80, $B2C0

        rtl

        _WeaponPopup
        jsl rlGetItemWeaponRank
        cmp #$FFFF
        bne +
        lda #$0004
        +
        ldx #$0005
        ldy #$000D
        jsr rsDrawWeaponRankLetter
        lda wStatusScreenFactionSlot
        bne +
        lda wStatusScreenItemSlot
        jsl rlGetItemDurabilityOfInventorySlot
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$02D8
        jsl rlDrawMenuTextNumber
        jsl rlGetItemRAMKillCountAndCritAbility
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0352
        jsl rlDrawMenuTextNumber
        +
        jsr rsStatusScreenDrawItemDescription
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$2C0, $0400, $80, $B2C0

        rtl

        .databank 0

        ; 89/8973

    .endsection StatusScreenDrawItemDetailsSection


    .section StatusScreenItemHitLabelSection

      .al
      .xl

      aStatusScreenItemHitLabel ; 89/8973

        .enc "SJIS"
        .text strStatusScreenItemHitLabel
        .word $0000
        .enc "none"

      aStatusScreenItemMightLabel ; 89/897F

        .enc "SJIS"
        .text strStatusScreenItemMightLabel
        .word $0000
        .enc "none"

      aStatusScreenItemRangeLabel ; 89/8989

        .enc "SJIS"
        .text strStatusScreenItemRangeLabel
        .word $0000
        .enc "none"

      aStatusScreenItemWeightLabel ; 89/8993

        .enc "SJIS"
        .text strStatusScreenItemWeightLabel
        .word $0000
        .enc "none"

      aStatusScreenItemUsesLabel ; 89/899B

        ; Nothing reads it.

        .enc "SJIS"
        .text strStatusScreenItemUsesLabel
        .word $0000
        .enc "none"

      aStatusScreenGoldSign ; 89/89A3

        ; Nothing reads it.

        .enc "SJIS"
        .text strStatusScreenGoldSign
        .word $0000
        .enc "none"

      aStatusScreenNoMightText ; 89/89A7

        .enc "SJIS"
        .text strStatusScreenNoMightText
        .word $0000
        .enc "none"


    .endsection StatusScreenItemHitLabelSection


    .section StatusScreenDrawItemDetailSpritesSection

      .al
      .xl

      rsStatusScreenDrawItemDetailSprites ; 89/8B97

        .al
        .xl
        .autsiz
        .databank ?

        ; In step $03: the selected item's icon beside the cursor, the uses marker for a player's weapon, its weapon type icon, and the weapon triangle for it (sword, lance, axe, or fire, thunder, wind), or the light and dark marker.

        phk
        plb
        .databank $89
        ldy #<>aStatusScreenItemDetailIcon
        lda wStatusScreenItemSlot
        tax
        dec x
        lda #$0010
        sta wR0
        lda #$0009
        sta wR1
        lda @l aStatusScreenItemIconTiles,x
        and #$00FF
        sta wR4
        lda #$2600
        sta wR5
        jsl rlPushToOAMBuffer
        lda wStatusScreenItemSlot
        jsl rlGetItemROMDataByInventorySlot
        jsl rlGetItemEquipmentType
        cmp #$0000
        beq _8BD8
        cmp #$0001
        beq _8BF9
        jml _8CBB


        _8BD8
        lda wStatusScreenFactionSlot
        bne _8BF9
        ldy #<>aStatusScreenItemDetailIcon
        lda #$003B
        sta wR0
        lda #$001B
        sta wR1
        lda #$000E
        sta wR4
        lda #$2000
        sta wR5
        jsl rlPushToOAMBuffer

        _8BF9
        jsl rlGetItemWeaponType
        sta wStatusScreenTemp1
        asl a
        tax
        lda @l aStatusScreenItemWeaponTypeTiles,x
        sta wR4
        lda #$0017
        sta wR0
        lda #$0019
        sta wR1
        lda #$3C00
        sta wR5
        ldy #<>aStatusScreenItemDetailIcon
        jsl rlPushToOAMBuffer
        lda wItemDescViewMode,b
        beq +
        jml _8CBB
        +
        lda wStatusScreenTemp1
        cmp #$0005
        bpl _8C65
        cmp #$0003
        bmi _8C31
        jml _8CBB


        _8C31
        lda #$0000
        sta wR0
        sta wR4
        sta wR5
        lda #$004A
        sta wR1
        ldy #<>aStatusScreenTriangleFrame
        jsl rlPushToOAMBuffer
        lda #$0000
        sta wR0
        sta wR4
        sta wR5
        lda #$004A
        sta wR1
        lda wStatusScreenTemp1
        asl a
        tax
        lda @l aStatusScreenPhysicalTriangleSprites,x
        tay
        jsl rlPushToOAMBuffer
        bra _8CBB


        _8C65
        lda wStatusScreenTemp1
        cmp #$0008
        bpl _8CA6
        lda #$0000
        sta wR0
        sta wR4
        sta wR5
        lda #$004A
        sta wR1
        ldy #<>aStatusScreenTriangleFrame
        jsl rlPushToOAMBuffer
        lda #$0000
        sta wR0
        sta wR4
        sta wR5
        lda #$004A
        sta wR1
        lda wStatusScreenTemp1
        sec
        sbc #$0005
        asl a
        tax
        lda @l aStatusScreenMagicTriangleSprites,x
        tay
        jsl rlPushToOAMBuffer
        bra _8CBB


        _8CA6
        lda #$0000
        sta wR0
        sta wR4
        sta wR5
        lda #$004A
        sta wR1
        ldy #<>aStatusScreenLightDarkSprites
        jsl rlPushToOAMBuffer

        _8CBB
        rts

        .databank 0

        ; 89/8CBC

    .endsection StatusScreenDrawItemDetailSpritesSection


    .section Data898CBCSection

      .al
      .xl

      aStatusScreenItemIconTiles ; 89/8CBC

        ; A byte per inventory slot (1-8): the tile offset of its item icon.

        .byte $60, $62, $64, $66, $68, $6A, $6C, $6E

      aStatusScreenItemDetailIcon ; 89/8CC4

        _Sprites := [[(   0,   80), $21, SpriteLarge, $000, 0, 0, false, false]]

        .structSpriteArray aStatusScreenItemDetailIcon._Sprites

      aStatusScreenTriangleFrame ; 89/8CCB

        ; Behind the weapon triangle.

        _Sprites := [[(  24,  112), $21, SpriteLarge, $000, 3, 0, false, false]]
        _Sprites ..= [[(  72,  112), $21, SpriteLarge, $000, 3, 0, false, true]]

        .structSpriteArray aStatusScreenTriangleFrame._Sprites

      aStatusScreenPhysicalTriangleSprites ; 89/8CD7

        ; By weapon type: sword, lance, axe.

        .word <>aStatusScreenSwordTriangle
        .word <>aStatusScreenLanceTriangle
        .word <>aStatusScreenAxeTriangle

      aStatusScreenSwordTriangle ; 89/8CDD

        _Sprites := [[(  40,  112), $21, SpriteLarge, $104, 3, 6, false, false]]
        _Sprites ..= [[(  88,  112), $21, SpriteLarge, $102, 3, 6, false, false]]

        .structSpriteArray aStatusScreenSwordTriangle._Sprites

      aStatusScreenLanceTriangle ; 89/8CE9

        _Sprites := [[(  40,  112), $21, SpriteLarge, $100, 3, 6, false, false]]
        _Sprites ..= [[(  88,  112), $21, SpriteLarge, $104, 3, 6, false, false]]

        .structSpriteArray aStatusScreenLanceTriangle._Sprites

      aStatusScreenAxeTriangle ; 89/8CF5

        _Sprites := [[(  40,  112), $21, SpriteLarge, $102, 3, 6, false, false]]
        _Sprites ..= [[(  88,  112), $21, SpriteLarge, $100, 3, 6, false, false]]

        .structSpriteArray aStatusScreenAxeTriangle._Sprites

      aStatusScreenMagicTriangleSprites ; 89/8D01

        ; By weapon type less 5: fire, thunder, wind.

        .word <>aStatusScreenFireTriangle
        .word <>aStatusScreenThunderTriangle
        .word <>aStatusScreenWindTriangle

      aStatusScreenFireTriangle ; 89/8D07

        _Sprites := [[(  40,  112), $21, SpriteLarge, $10E, 3, 6, false, false]]
        _Sprites ..= [[(  88,  112), $21, SpriteLarge, $10C, 3, 6, false, false]]

        .structSpriteArray aStatusScreenFireTriangle._Sprites

      aStatusScreenThunderTriangle ; 89/8D13

        _Sprites := [[(  40,  112), $21, SpriteLarge, $10A, 3, 6, false, false]]
        _Sprites ..= [[(  88,  112), $21, SpriteLarge, $10E, 3, 6, false, false]]

        .structSpriteArray aStatusScreenThunderTriangle._Sprites

      aStatusScreenWindTriangle ; 89/8D1F

        _Sprites := [[(  40,  112), $21, SpriteLarge, $10C, 3, 6, false, false]]
        _Sprites ..= [[(  88,  112), $21, SpriteLarge, $10A, 3, 6, false, false]]

        .structSpriteArray aStatusScreenWindTriangle._Sprites

      aStatusScreenLightDarkSprites ; 89/8D2B

        ; For light and dark magic, outside the triangles.

        _Sprites := [[(  28,  112), $21, SpriteLarge, $000, 3, 0, false, false]]
        _Sprites ..= [[(  46,  112), $21, SpriteLarge, $10A, 3, 6, false, false]]
        _Sprites ..= [[(  64,  112), $21, SpriteLarge, $10C, 3, 6, false, false]]
        _Sprites ..= [[(  82,  112), $21, SpriteLarge, $10E, 3, 6, false, false]]

        .structSpriteArray aStatusScreenLightDarkSprites._Sprites

      aStatusScreenItemWeaponTypeTiles ; 89/8D41

        ; A word per weapon type: the tile of its icon.

        .word $0100, $0102, $0104, $0106, $0108, $010A, $010C, $010E
        .word $0120, $0122

        ; 89/8D55

    .endsection Data898CBCSection


    .section StatusScreenDrawItemDescriptionSection

      .al
      .xl

      rsStatusScreenDrawItemDescription ; 89/936E

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the selected item's description into the buffer at $7FAF4E and copies its six rows over the stats.

        lda #(`aStatusScreenItemDescTilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenItemDescTilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda #$0000
        ldx #$00C0

        _9380
        sta aStatusScreenTextBuffer-2,x
        dec x
        dec x
        bne _9380
        lda aCurrentTilemapInfo,b
        pha
        lda #$2000
        sta aCurrentTilemapInfo,b
        jsl rlGetItemDescriptionPointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$0000
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusDesc
        .endif
        pla
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenBG3TilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenBG3TilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda wItemDescViewMode,b
        beq +
        jmp _PopupCopy
        +
        ldx #$0000

        _93BA
        lda aStatusScreenTextBuffer+$0,x
        sta aBG3TilemapBuffer+$3C8,x
        lda aStatusScreenTextBuffer+$60,x
        sta aBG3TilemapBuffer+$408,x
        inc x
        inc x
        cpx #$0010
        bne _93BA
        ldx #$0000

        _93D4
        lda aStatusScreenTextBuffer+$10,x
        sta aBG3TilemapBuffer+$448,x
        lda aStatusScreenTextBuffer+$70,x
        sta aBG3TilemapBuffer+$488,x
        inc x
        inc x
        cpx #$0010
        bne _93D4
        ldx #$0000

        _93EE
        lda aStatusScreenTextBuffer+$20,x
        sta aBG3TilemapBuffer+$4C8,x
        lda aStatusScreenTextBuffer+$80,x
        sta aBG3TilemapBuffer+$508,x
        inc x
        inc x
        cpx #$0010
        bne _93EE
        ldx #$0000

        _9408
        lda aStatusScreenTextBuffer+$30,x
        sta aBG3TilemapBuffer+$548,x
        lda aStatusScreenTextBuffer+$90,x
        sta aBG3TilemapBuffer+$588,x
        inc x
        inc x
        cpx #$0010
        bne _9408
        ldx #$0000

        _9422
        lda aStatusScreenTextBuffer+$40,x
        sta aBG3TilemapBuffer+$5C8,x
        lda aStatusScreenTextBuffer+$A0,x
        sta aBG3TilemapBuffer+$608,x
        inc x
        inc x
        cpx #$0010
        bne _9422
        ldx #$0000

        _943C
        lda aStatusScreenTextBuffer+$50,x
        sta aBG3TilemapBuffer+$648,x
        lda aStatusScreenTextBuffer+$B0,x
        sta aBG3TilemapBuffer+$688,x
        inc x
        inc x
        cpx #$0010
        bne _943C
        rts

        _PopupCopy
        ldx #$0000

        _PopupRow0
        lda aStatusScreenTextBuffer+$0,x
        sta aBG3TilemapBuffer+$448,x
        lda aStatusScreenTextBuffer+$60,x
        sta aBG3TilemapBuffer+$488,x
        inc x
        inc x
        cpx #$0010
        bne _PopupRow0
        ldx #$0000

        _PopupRow1
        lda aStatusScreenTextBuffer+$10,x
        sta aBG3TilemapBuffer+$4C8,x
        lda aStatusScreenTextBuffer+$70,x
        sta aBG3TilemapBuffer+$508,x
        inc x
        inc x
        cpx #$0010
        bne _PopupRow1
        ldx #$0000

        _PopupRow2
        lda aStatusScreenTextBuffer+$20,x
        sta aBG3TilemapBuffer+$548,x
        lda aStatusScreenTextBuffer+$80,x
        sta aBG3TilemapBuffer+$588,x
        inc x
        inc x
        cpx #$0010
        bne _PopupRow2
        ldx #$0000

        _PopupRow3
        lda aStatusScreenTextBuffer+$30,x
        sta aBG3TilemapBuffer+$5C8,x
        lda aStatusScreenTextBuffer+$90,x
        sta aBG3TilemapBuffer+$608,x
        inc x
        inc x
        cpx #$0010
        bne _PopupRow3
        rts

        .databank 0

        ; 89/9454

      rsStatusScreenDrawWeaponDescription ; 89/9454

        .al
        .xl
        .autsiz
        .databank ?

        ; As rsStatusScreenDrawItemDescription, but copies only the first row, under a weapon's figures.

        lda #(`aStatusScreenItemDescTilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenItemDescTilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda #$0000
        ldx #$00C0

        _9466
        sta aStatusScreenTextBuffer-2,x
        dec x
        dec x
        bne _9466
        lda aCurrentTilemapInfo,b
        pha
        lda #$2000
        sta aCurrentTilemapInfo,b
        jsl rlGetItemDescriptionPointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$0000
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusDesc
        .endif
        pla
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenBG3TilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenBG3TilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        ldx #$0000

        _94A0
        lda aStatusScreenTextBuffer+$0,x
        sta aBG3TilemapBuffer+$648,x
        lda aStatusScreenTextBuffer+$60,x
        sta aBG3TilemapBuffer+$688,x
        inc x
        inc x
        cpx #$0010
        bne _94A0
        rts

        .databank 0

        ; 89/94B8

    .endsection StatusScreenDrawItemDescriptionSection
