; Item and weapon rank icons and their sprite palettes. They sit among the unit
; window's code (see open.asm), but the item window, the item lists, the castle's
; shops and lists, the arena and others use them too.


    .section CopyItemIconSection

      .al
      .xl

      rlCopyItemIcon ; 8B/BE68

        .al
        .xl
        .autsiz
        .databank ?

        ; A: item ID ($FFFF for none, which copies a blank icon), X: icon slot. Copies the item's 16x16 icon to the sprite tiles for that slot. Used by the unit window, shops and status screens. FE5: rlUnitWindowFE4CopyItemIcon.

        phx
        phy
        php
        tay
        txa
        asl a
        asl a
        asl a
        asl a
        sta wR0
        lda bBufferOBSEL
        and #$001F
        asl a
        tax
        lda aItemIconBlankAndVRAMBases+3,x
        clc
        adc wR0
        pha
        tya
        cmp #$FFFF
        bne _BE96
        lda aItemIconBlankAndVRAMBases+1
        sta lR18+1
        lda aItemIconBlankAndVRAMBases
        sta lR18
        bra _BEAC


        _BE96
        lda #(`g4bppItemIcons)<<8
        sta lR18+1
        lda #<>g4bppItemIcons
        sta lR18
        tya
        asl a
        tax
        lda aItemIconOffsets,x
        clc
        adc lR18
        sta lR18

        _BEAC
        lda #$0040
        sta wR0
        pla
        sta wR1
        pha
        jsl rlDMAByPointer
        lda lR18
        clc
        adc #$0200
        sta lR18
        lda #$0040
        sta wR0
        pla
        clc
        adc #$0100
        sta wR1
        jsl rlDMAByPointer
        plp
        ply
        plx
        rtl

        .databank 0

        ; 8B/BED5

    .endsection CopyItemIconSection


    .section ItemIconBlankAndVRAMBasesSection

      .al
      .xl

      aItemIconBlankAndVRAMBases ; 8B/BFED

        ; Read by rlCopyItemIcon.

        .byte $80, $06, $DE, $00, $00, $00, $20, $00, $40, $00, $60, $00, $00, $00, $20, $00
        .byte $40, $00, $60, $00, $08, $00, $28, $00, $48, $00, $68, $00, $08, $00, $28, $00
        .byte $48, $00, $68, $00, $10, $00, $30, $00, $50, $00, $70, $00, $10, $00, $30, $00
        .byte $50, $00, $70, $00, $18, $00, $38, $00, $58, $00, $78, $00, $18, $00, $38, $00
        .byte $58, $00, $78

        ; 8B/C030

    .endsection ItemIconBlankAndVRAMBasesSection


    .section UnitWindowCopyWeaponRankIconSection

      .al
      .xl

      rlUnitWindowCopyWeaponRankIcon ; 8B/C030

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowFE4CopyWeaponRankIcon.

        phx
        phy
        php
        cmp #$FFFF
        bne _C03B
        lda #$000A

        _C03B
        tay
        txa
        asl a
        asl a
        asl a
        asl a
        sta wR0
        lda bBufferOBSEL
        and #$001F
        asl a
        tax
        lda aUnitWindowWeaponRankIconOffsets,x
        clc
        adc wR0
        pha
        tya
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda aUnitWindowWeaponRankIconPointers+1,x
        sta lR18+1
        lda aUnitWindowWeaponRankIconPointers,x
        sta lR18
        lda #$0040
        sta wR0
        pla
        sta wR1
        pha
        jsl rlDMAByPointer
        lda lR18
        clc
        adc #$0200
        sta lR18
        lda #$0040
        sta wR0
        pla
        clc
        adc #$0100
        sta wR1
        jsl rlDMAByPointer
        plp
        ply
        plx
        rtl

        .databank 0

        ; 8B/C08F

    .endsection UnitWindowCopyWeaponRankIconSection


    .section UnitWindowWeaponRankIconPointersSection

      .al
      .xl

      aUnitWindowWeaponRankIconPointers ; 8B/C08F

        ; Read by rlUnitWindowCopyWeaponRankIcon.

        .byte $00, $02, $DE, $40, $02, $DE, $80, $02, $DE, $C0, $02, $DE, $00, $03, $DE, $40
        .byte $03, $DE, $80, $03, $DE, $C0, $03, $DE, $00, $06, $DE, $40, $06, $DE, $80, $06
        .byte $DE

        ; 8B/C0B0

    .endsection UnitWindowWeaponRankIconPointersSection


    .section Data8BC0B0Section

      .al
      .xl

      aUnitWindowWeaponRankIconOffsets ; 8B/C0B0

        ; Read by rlUnitWindowCopyWeaponRankIcon.

        .word $0000, $2000, $4000, $6000, $0000, $2000, $4000, $6000
        .word $0800, $2800, $4800, $6800, $0800, $2800, $4800, $6800
        .word $1000, $3000, $5000, $7000, $1000, $3000, $5000, $7000
        .word $1800, $3800, $5800, $7800, $1800, $3800, $5800, $7800

        ; 8B/C0F0

    .endsection Data8BC0B0Section


    .section UnitWindowCopySpritePalette1Section

      .al
      .xl

      rlUnitWindowCopySpritePalette1 ; 8B/C43A

        .al
        .xl
        .autsiz
        .databank ?

        ; A: sprite palette. Copies aItemIconPalette (the item icons' colours) into that sprite palette of the palette buffer.

        asl a
        tax
        lda aUnitWindowSpritePaletteOffsets,x
        tay
        ldx #$001E

        _C444
        lda aItemIconPalette,x
        dec x
        dec x
        phx
        tyx
        sta @l aBGPaletteBuffer,x
        dec x
        dec x
        txy
        plx
        bpl _C444
        rtl

        .databank 0

        ; 8B/C457

    .endsection UnitWindowCopySpritePalette1Section


    .section UnitWindowSpritePaletteOffsetsSection

      .al
      .xl

      aUnitWindowSpritePaletteOffsets ; 8B/C457

        ; Read by rlUnitWindowCopySpritePalette1, rlUnitWindowCopySpritePalette2.

        .word $011E, $013E, $015E, $017E, $019E, $01BE, $01DE, $01FE

        ; 8B/C467

    .endsection UnitWindowSpritePaletteOffsetsSection


    .section UnitWindowCopySpritePalette2Section

      .al
      .xl

      rlUnitWindowCopySpritePalette2 ; 8B/C467

        .al
        .xl
        .autsiz
        .databank ?

        ; A: sprite palette. Copies aUnitWindowSpritePalette2 (the colours of g4bppWeaponTypeIcons: the weapon type and rank icons) into that sprite palette of the palette buffer.

        asl a
        tax
        lda aUnitWindowSpritePaletteOffsets,x
        tay
        ldx #$001E

        _C471
        lda aUnitWindowSpritePalette2,x
        dec x
        dec x
        phx
        tyx
        sta @l aBGPaletteBuffer,x
        dec x
        dec x
        txy
        plx
        bpl _C471
        rtl

        .databank 0

        ; 8B/C484

    .endsection UnitWindowCopySpritePalette2Section


    .section ItemIconPaletteSection

      .al
      .xl

      aItemIconPalette ; DD/7FB0

        ; The colours of g4bppItemIcons. Copied into a sprite palette by
        ; rlUnitWindowCopySpritePalette1.

        .word $3800, $7BFF, $56D7, $35EF, $0462, $02FB, $000B, $5C40
        .word $6D25, $7E0F, $0140, $1EC5, $10EA, $298F, $0487, $0134

      aUnitWindowSpritePalette2 ; DD/7FD0

        ; The colours of g4bppWeaponTypeIcons (the weapon type and rank icons).
        ; Copied into a sprite palette by rlUnitWindowCopySpritePalette2.

        .word $3800, $0012, $013A, $02FB, $7E6A, $7504, $0120, $0280
        .word $7FFF, $56D7, $35EF, $08A6, $190A, $256C, $4232, $0842

        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000

        ; DD/8000

    .endsection ItemIconPaletteSection
