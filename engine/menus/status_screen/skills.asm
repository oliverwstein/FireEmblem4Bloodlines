; The status screen's skills (see open.asm): the row of skill icons on the bottom
; half, and the skill cursor (step $08): the list of skills, the cursor and the
; chosen skill's description.


    .section StatusScreenDrawSkillIconsSection

      .al
      .xl

      rsStatusScreenDrawSkillIcons ; 89/92AD

        .al
        .xl
        .autsiz
        .databank ?

        ; On the bottom half: the icons of the unit's skills in a row, scrolling with BG3.

        lda wStatusScreenSkillCount
        beq _92E6
        phk
        plb
        .databank $89
        lda #$0000

        _92B8
        sta wR15
        asl a
        tax
        lda aStatusScreenSkillIconTiles,x
        sta wR4
        lda wR15
        asl a
        tax
        lda @l aStatusScreenSkillIconX,x
        sta wR0
        lda #$0150
        sec
        sbc wBufferBG3VOFS
        sta wR1
        stz wR5
        ldy #<>aStatusScreenSkillIcon
        jsl rlPushToOAMBuffer
        lda wR15
        inc a
        cmp wStatusScreenSkillCount
        bne _92B8

        _92E6
        rts

        .databank 0

        ; 89/92E7

    .endsection StatusScreenDrawSkillIconsSection


    .section StatusScreenSkillIconXSection

      .al
      .xl

      aStatusScreenSkillIconX ; 89/92E7

        ; A word per skill icon in the row: its X.

        .word $0080, $0094, $00A8, $00BC, $00D0, $00E4, $00F8, $010C

      aStatusScreenSkillIcon ; 89/92F7

        _Sprites := [[(   0,    0), $21, SpriteLarge, $080, 3, 7, false, false]]

        .structSpriteArray aStatusScreenSkillIcon._Sprites

      aStatusScreenSkillIcons ; 89/92FE

        ; A word per skill, as rlCollectSelectedUnitIconSkills numbers them: the tile offset of its icon,
        ; or $FFFF for a skill the status screen does not show.

        .word $FFFF, $FFFF, $0006, $0000, $0002, $0004, $0044, $FFFF
        .word $0046, $FFFF, $FFFF, $FFFF, $0008, $FFFF, $000C, $000E
        .word $0020, $0022, $0024, $0026, $0028, $002A, $002C, $002E
        .word $0040, $0042, $FFFF, $FFFF, $0048, $FFFF, $FFFF

        ; 89/933C

    .endsection StatusScreenSkillIconXSection


    .section StatusScreenSkillDetailsSection

      .al
      .xl

      rsStatusScreenSkillDetails ; 89/A25A

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Step $08, the cursor on the skill icons: Left and Right choose a skill and draw its name, description and kind (wStatusScreenSkillCursor); B puts the personal data back and returns to step $01.

        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        jsr rsStatusScreenDrawRankIconsAndStars
        lda wJoy1Repeated
        bit #$8000
        bne _A27B
        bit #$0100
        bne _A2AE
        bit #$0200
        bne _A2D1
        jsr rsStatusScreenDrawSkillCursor
        jsr rsStatusScreenDrawSkillIcons
        rts


        _A27B
        lda #$0021
        jsl rlPlaySoundEffect
        ldx #$0700
        lda #$0010
        ldy #$0010
        jsl rlClearTilemapRect
        jsl rlStatusScreenDrawPersonalDataLabels
        jsl rlStatusScreenDrawPersonalData
        lda #STATUS_SCREEN_STEP_BOTTOM_PAGE
        sta wGameStateStep,b
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$700, $0400, $80, $B700

        jsr rsStatusScreenDrawSkillIcons
        rts


        _A2AE
        lda wStatusScreenSkillCursor
        inc a
        cmp wStatusScreenSkillCount
        beq _A2CA
        sta wStatusScreenSkillCursor
        lda #$0007
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawSkillDescription
        jsr rsStatusScreenDrawSkillIcons

        _A2CA
        jsr rsStatusScreenDrawSkillCursor
        jsr rsStatusScreenDrawSkillIcons
        rts


        _A2D1
        lda wStatusScreenSkillCursor
        dec a
        bmi _A2E6
        sta wStatusScreenSkillCursor
        lda #$0007
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawSkillDescription

        _A2E6
        jsr rsStatusScreenDrawSkillCursor
        jsr rsStatusScreenDrawSkillIcons
        rts

        .databank 0

        ; 89/A2ED

    .endsection StatusScreenSkillDetailsSection


    .section StatusScreenBuildSkillListSection

      .al
      .xl

      rlStatusScreenBuildSkillList ; 89/A376

        .al
        .xl
        .autsiz
        .databank ?

        ; Lists the unit's skills that have an icon (rlCollectSelectedUnitIconSkills, aStatusScreenSkillIcons): their IDs in aStatusScreenSkillIDs, icon tiles in aStatusScreenSkillIconTiles, the count in wStatusScreenSkillCount.

        stz wR13
        jsl rlCollectSelectedUnitIconSkills
        lda $7E2000
        beq _A3B9
        lda #$0000

        _A385
        sta wR15
        tax
        lda $7E2002,x
        and #$00FF
        sta wR14
        beq _A3B1
        lda wR15
        asl a
        tax
        lda aStatusScreenSkillIcons,x
        bmi _A3B1
        sta wR14
        lda wR13
        asl a
        tax
        lda wR15
        sta aStatusScreenSkillIDs,x
        lda wR14
        sta aStatusScreenSkillIconTiles,x
        inc wR13

        _A3B1
        lda wR15
        inc a
        cmp #$001F
        bne _A385

        _A3B9
        lda wR13
        sta wStatusScreenSkillCount
        rtl

        .databank 0

        ; 89/A3C0

    .endsection StatusScreenBuildSkillListSection


    .section StatusScreenDrawSkillDescriptionSection

      .al
      .xl

      rsStatusScreenDrawSkillDescription ; 89/A3C0

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the skill under the cursor: its name, its description (aSkillDescriptionPointers) and whether it is a personal or a class skill.

        ldx #$0700
        lda #$0010
        ldy #$0010
        jsl rlClearTilemapRect
        lda #$0000
        ldx #$00C0

        _A3D3
        sta aStatusScreenTextBuffer-2,x
        dec x
        dec x
        bne _A3D3
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda wStatusScreenSkillCursor
        asl a
        tax
        lda aStatusScreenSkillIDs,x
        sta wStatusScreenTemp1
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda aSkillNameTextPointers+1,x
        sta lR18+1
        lda aSkillNameTextPointers,x
        sta lR18
        ldx #$1D05
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusDetailName
        .endif
        lda #(`aStatusScreenSkillDescTilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenSkillDescTilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda wStatusScreenSkillCursor
        asl a
        tax
        lda aStatusScreenSkillIDs,x
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda aSkillDescriptionPointers+1,x
        sta lR18+1
        lda aSkillDescriptionPointers,x
        sta lR18
        ldx #$0000
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusDesc
        .endif
        ldx #$0014

        _A43C
        lda aStatusScreenTextBuffer-2,x
        sta aBG3TilemapBuffer+$804,x
        lda aStatusScreenTextBuffer+$76,x
        sta aBG3TilemapBuffer+$844,x
        dec x
        dec x
        bne _A43C
        ldx #$0014

        _A453
        lda aStatusScreenTextBuffer+$12,x
        sta aBG3TilemapBuffer+$884,x
        lda aStatusScreenTextBuffer+$8A,x
        sta aBG3TilemapBuffer+$8C4,x
        dec x
        dec x
        bne _A453
        ldx #$0014

        _A46A
        lda aStatusScreenTextBuffer+$26,x
        sta aBG3TilemapBuffer+$904,x
        lda aStatusScreenTextBuffer+$9E,x
        sta aBG3TilemapBuffer+$944,x
        dec x
        dec x
        bne _A46A
        lda #(`aStatusScreenBG3TilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenBG3TilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda #$3800
        sta aCurrentTilemapInfo,b
        lda wStatusScreenTemp1
        jsl rlCheckIfUnitHasSpecifiedPersonalSkill
        bcs _A4A6
        lda #(`aStatusScreenClassSkillText)<<8
        sta lR18+1
        lda #<>aStatusScreenClassSkillText
        sta lR18
        bra _A4B0


        _A4A6
        lda #(`aStatusScreenPersonalSkillText)<<8
        sta lR18+1
        lda #<>aStatusScreenPersonalSkillText
        sta lR18

        _A4B0
        ldx #$2704
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusSkillType
        .endif
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$700, $0400, $80, $B700

        rts

        .databank 0

        ; 89/A4C5

    .endsection StatusScreenDrawSkillDescriptionSection


    .section StatusScreenPersonalSkillTextSection

      .al
      .xl

      aStatusScreenPersonalSkillText ; 89/A4C5

        .enc "SJIS"
        .text strStatusScreenPersonalSkillText
        .word $0000
        .enc "none"

      aStatusScreenClassSkillText ; 89/A4D3

        .enc "SJIS"
        .text strStatusScreenClassSkillText
        .word $0000
        .enc "none"


    .endsection StatusScreenPersonalSkillTextSection


    .section StatusScreenDrawSkillCursorSection

      .al
      .xl

      rsStatusScreenDrawSkillCursor ; 89/A4E3

        .al
        .xl
        .autsiz
        .databank ?

        ; The cursor above the chosen skill icon (four frames) and the icon of that skill.

        lda wStatusScreenSkillCursor
        asl a
        tax
        lda aStatusScreenSkillCursorX,x
        sta wR0
        lda #$00C9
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
        lda aStatusScreenSkillCursorFrames,x
        tay
        phk
        plb
        .databank $89
        jsl rlPushToOAMBuffer
        lda wStatusScreenSkillCursor
        asl a
        tax
        lda aStatusScreenSkillIDs,x
        asl a
        tax
        lda @l aStatusScreenSkillIconTilesBySkill,x
        sta wR4
        stz wR0
        stz wR1
        stz wR5
        ldy #<>aStatusScreenSkillDetailIcon
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 89/A52D

    .endsection StatusScreenDrawSkillCursorSection


    .section StatusScreenSkillIconTilesBySkillSection

      .al
      .xl

      aStatusScreenSkillIconTilesBySkill ; 89/A52D

        ; A word per skill: the tile offset of its icon in the skill details.

        .word $0000, $0000, $0006, $0000, $0002, $0004, $0044, $0000
        .word $0046, $0000, $0000, $0000, $0008, $000A, $000C, $000E
        .word $0020, $0022, $0024, $0026, $0028, $002A, $002C, $002E
        .word $0040, $0042, $010E, $0000, $0048, $004A, $0000

      aStatusScreenSkillDetailIcon ; 89/A56B

        _Sprites := [[(  20,   98), $21, SpriteLarge, $080, 3, 7, false, false]]

        .structSpriteArray aStatusScreenSkillDetailIcon._Sprites

        ; 89/A572

    .endsection StatusScreenSkillIconTilesBySkillSection


    .section StatusScreenSkillCursorFramesSection

      .al
      .xl

      aStatusScreenSkillCursorFrames ; 89/A572

        ; Four frames of the cursor over the chosen skill.

        .word <>aStatusScreenSkillCursor0
        .word <>aStatusScreenSkillCursor1
        .word <>aStatusScreenSkillCursor2
        .word <>aStatusScreenSkillCursor1

      aStatusScreenSkillCursor0 ; 89/A57A

        _Sprites := [[(   3,    0), $21, SpriteLarge, $00A, 3, 0, true, false]]
        _Sprites ..= [[(  29,    0), $21, SpriteLarge, $00A, 3, 0, false, false]]

        .structSpriteArray aStatusScreenSkillCursor0._Sprites

      aStatusScreenSkillCursor1 ; 89/A586

        _Sprites := [[(   2,    0), $21, SpriteLarge, $00A, 3, 0, true, false]]
        _Sprites ..= [[(  30,    0), $21, SpriteLarge, $00A, 3, 0, false, false]]

        .structSpriteArray aStatusScreenSkillCursor1._Sprites

      aStatusScreenSkillCursor2 ; 89/A592

        _Sprites := [[(   1,    0), $21, SpriteLarge, $00A, 3, 0, true, false]]
        _Sprites ..= [[(  31,    0), $21, SpriteLarge, $00A, 3, 0, false, false]]

        .structSpriteArray aStatusScreenSkillCursor2._Sprites

        ; 89/A59E

    .endsection StatusScreenSkillCursorFramesSection


    .section StatusScreenSkillCursorXSection

      .al
      .xl

      aStatusScreenSkillCursorX ; 89/A59E

        ; Read by rsStatusScreenDrawSkillCursor.

        .word $0070, $0084, $0098, $00AC, $00C0, $00D4

        ; 89/A5AA

    .endsection StatusScreenSkillCursorXSection
