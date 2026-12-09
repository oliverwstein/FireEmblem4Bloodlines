; Drawing the status screen's stat page into BG3 (see open.asm): the summary at
; the top, the stats and inventory, the personal data and weapon ranks, and their
; labels. The section of the rank letters (aWeaponRankLetterTiles) also holds the
; next and previous unit steps.


    .section StatusScreenDrawSummarySection

      .al
      .xl

      rlStatusScreenDrawSummary ; 89/9510

        .al
        .xl
        .autsiz
        .databank ?

        ; The top of the page: name, class, level, experience (player units), HP, and the attack, hit, range and avoid of the first weapon the unit can use ("--" without one, for unarmed avoid, and the experience of non-player units).

        lda #$2000
        sta aCurrentTilemapInfo,b
        jsl rlGetSelectedUnitNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        .if LANG == "jpn"
          ldx #$0102
          jsl rlDrawMenuTextLine
        .else
          ldx #$0104                ; above the class name (column 4), not the map sprite
          jsl rlVWFDrawStatusName
        .endif
        jsl rlGetSelectedUnitClassNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$0304
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusClass
        .endif
        jsl rlGetSelectedUnitLevel
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$014A
        jsl rlDrawMenuTextNumber
        lda wStatusScreenFactionSlot
        bne _9570
        jsl rlGetSelectedUnitExperience
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0150
        jsl rlDrawMenuTextNumber

        _9570
        jsl rlGetSelectedUnitCurrentHP
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$01CA
        jsl rlDrawMenuTextNumber
        jsl rlGetSelectedUnitMaxHP
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$01D0
        jsl rlDrawMenuTextNumber
        jsl rlGetFirstEquippableWeaponInInventory
        lda wCurrentItemDataROMPointer,b
        bne _95A7
        jml _9660


        _95A7
        lda #$0000
        sta wRoutineVariable1,b
        jsl rlGetFirstWeaponBattleMight
        cmp #$00FF
        bcs _95C9
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0076
        jsl rlDrawMenuTextNumber
        bra _95E0


        _95C9
        lda #$3800
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenDashes)<<8
        sta lR18+1
        lda #<>aStatusScreenDashes
        sta lR18
        ldx #$011B
        jsl rlDrawMenuTextLine

        _95E0
        ; Hit, then its unit's avoid in brackets (drawn with the avoid below):
        ; "102( 25)" in columns $18-$1E of row 3. Crit takes avoid's row.
        jsl rlGetSelectedUnitFirstWeaponHit
        ldx #$3920
        stx wR5
        ldx #$0003
        stx wR6
        ldx #$00F0
        jsl rlDrawMenuTextNumber
        lda wSelectedInventorySlot,b
        pha
        jsl rlGetSelectedUnitFirstWeaponCrit
        ldx #$3920
        stx wR5
        ldx #$0003
        stx wR6
        ldx #$01F4
        jsl rlDrawMenuTextNumber
        pla
        sta wSelectedInventorySlot,b
        lda wSelectedInventorySlot,b
        sta wStatusScreenSavedInventorySlot
        jsl rlGetFirstEquippableWeaponInInventory
        sta wSelectedInventorySlot,b
        jsl rlGetSelectedItemRange
        lda wR11
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0176
        jsl rlDrawMenuTextNumber
        sta wR11
        lda wStatusScreenSavedInventorySlot
        sta wSelectedInventorySlot,b
        lda #$001B
        sec
        sbc wR11
        asl a
        clc
        adc #$0140
        tax
        lda #$3920
        sta wR5
        lda #$0001
        sta wR6
        lda wR10
        jsl rlDrawMenuTextNumber
        lda #$001C
        sec
        sbc wR11
        asl a
        clc
        adc #$0140
        tax
        lda #$3800
        sta wR1
        lda #$02A0
        sta wR2
        lda #$0001
        sta wR0
        jsl rlDrawBG3TileRun
        bra _968B


        _9660
        lda #$3800
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenDashes)<<8
        sta lR18+1
        lda #<>aStatusScreenDashes
        sta lR18
        ldx #$011B
        jsl rlDrawMenuTextLine
        ldx #$0319                      ; hit
        jsl rlDrawMenuTextLine
        ldx #$071B                      ; crit
        jsl rlDrawMenuTextLine
        ldx #$051B
        jsl rlDrawMenuTextLine
        lda #$2000
        sta aCurrentTilemapInfo,b

        _968B
        lda #$2564                      ; "(" at column $1B, ")" at $1E (the LV row's)
        sta aBG3TilemapBuffer+$F6
        lda #$2574
        sta aBG3TilemapBuffer+$136
        lda #$2565
        sta aBG3TilemapBuffer+$FC
        lda #$2575
        sta aBG3TilemapBuffer+$13C
        lda #$FFFF
        jsl rlGetSelectedUnitFirstWeaponAvoid
        cmp #$0000
        bpl _96DA
        eor #$FFFF
        inc a
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$00F8
        jsl rlDrawMenuTextNumber
        sta $7F83F5
        lda #$001D
        sec
        sbc $7F83F5
        sta $7F83F5
        lda #(`aStatusScreenMinusSign)<<8
        sta lR18+1
        lda #<>aStatusScreenMinusSign
        sta lR18
        lda #$0300
        ora $7F83F5
        tax
        lda #$3800
        sta aCurrentTilemapInfo,b
        jsl rlDrawMenuTextLine
        bra _96EB


        _96DA
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$00F8
        jsl rlDrawMenuTextNumber

        _96EB
        lda wStatusScreenFactionSlot
        beq _9702
        lda #(`aStatusScreenDashes)<<8
        sta lR18+1
        lda #<>aStatusScreenDashes
        sta lR18
        ldx #$0508
        jsl rlDrawMenuTextLine

        _9702
        rtl

        .databank 0

        ; 89/9703

    .endsection StatusScreenDrawSummarySection


    .section StatusScreenDashesSection

      .al
      .xl

      aStatusScreenDashes ; 89/9703

        .enc "SJIS"
        .text strStatusScreenDashes
        .word $0000
        .enc "none"

      aStatusScreenMinusSign ; 89/9709

        .enc "SJIS"
        .text strStatusScreenMinusSign
        .word $0000
        .enc "none"


    .endsection StatusScreenDashesSection


    .section StatusScreenDrawStatsAndInventorySection

      .al
      .xl

      rlStatusScreenDrawStatsAndInventory ; 89/970D

        .al
        .xl
        .autsiz
        .databank ?

        ; The seven stats with their bonuses from items and blood (rlDrawStatBonus), luck as 0 for enemy units, and the inventory: names (grey if the unit cannot use the item), uses for weapons and staves, and the equipped mark on the first usable weapon. Counts the items into wCastleListSubCount.

        jsl rlGetSelectedUnitStrengthBaseAndBonus
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0354
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$000C
        ldy #$000E
        jsl rlDrawStatBonus
        jsl rlGetSelectedUnitMagicBaseAndBonus
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$03D4
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$000C
        ldy #$0010
        jsl rlDrawStatBonus
        jsl rlGetSelectedUnitSkillBaseAndBonus
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0454
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$000C
        ldy #$0012
        jsl rlDrawStatBonus
        jsl rlGetSelectedUnitSpeedBaseAndBonus
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$04D4
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$000C
        ldy #$0014
        jsl rlDrawStatBonus
        lda wStatusScreenUnitType
        cmp #$0003
        bne _979F
        lda #$0000
        bra _97A3


        _979F
        jsl rlGetSelectedUnitLuck

        _97A3
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0554
        jsl rlDrawMenuTextNumber
        jsl rlGetSelectedUnitDefenseBaseAndBonus
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$05D4
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$000C
        ldy #$0018
        jsl rlDrawStatBonus
        jsl rlGetSelectedUnitResistanceBaseAndBonus
        ldx #$3920
        stx wR5
        ldx #$0002
        stx wR6
        ldx #$0654
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$000C
        ldy #$001A
        jsl rlDrawStatBonus
        phk
        plb
        .databank $89
        lda #$0000
        sta wCastleListSubCount,b
        jsl rlGetFirstEquippableWeaponInInventory
        sta wR15
        ldy #$0001

        _9807
        tya
        jsl rlGetItemROMDataByInventorySlot
        lda wCurrentItemDataROMPointer,b
        bne _9815
        jml _98D3


        _9815
        tya
        sta @l $000889
        lda #$2000
        sta aCurrentTilemapInfo,b
        jsl rlGetItemEquipmentType
        cmp #$0000
        beq _9837
        cmp #$0001
        bne _9844
        tya
        jsl rlCheckInventorySlotStaffUsable
        bcs _9844
        bra _983E


        _9837
        tya
        jsl rlCheckWeaponInInventorySlotEquippable
        bcs _9844

        _983E
        lda #$3000
        sta aCurrentTilemapInfo,b

        _9844
        jsl rlGetItemNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        lda <>aStatusScreenInventoryRows,b,y
        and #$00FF
        xba
        clc
        adc #$0013
        tax
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusInventoryItem
        .endif
        phy
        lda wStatusScreenFactionSlot
        bne _98A4
        jsl rlGetItemEquipmentType
        cmp #$0000
        beq _9877
        cmp #$0001
        bne _98A4

        _9877
        tya
        jsl rlGetItemRAMStructEntryByInventorySlot
        jsl rlGetItemCurrentDurability
        sta $7F83F5
        lda <>aStatusScreenInventoryRows,b,y
        and #$00FF
        xba
        lsr a
        lsr a
        clc
        adc #$0036
        tax
        lda #$3920
        sta wR5
        lda #$0002
        sta wR6
        lda $7F83F5
        jsl rlDrawMenuTextNumber

        _98A4
        ply
        cpy wR15
        bne _98C9
        lda #$3400
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenEquippedMark)<<8
        sta lR18+1
        lda #<>aStatusScreenEquippedMark
        sta lR18
        lda <>aStatusScreenInventoryRows,b,y
        and #$00FF
        xba
        clc
        adc #$001D
        tax
        jsl rlDrawMenuTextLine

        _98C9
        inc y
        cpy #$0008
        bcs _98D3
        jml _9807


        _98D3
        rtl

        .databank 0

        ; 89/98D4

    .endsection StatusScreenDrawStatsAndInventorySection


    .section Data8998D4Section

      .al
      .xl

      aStatusScreenInventoryRows ; 89/98D4

        ; A byte per inventory slot (1-8): its row in the BG3 tilemap.

        .byte $00, $0D, $0F, $11, $13, $15, $17, $19, $1B

      aStatusScreenEquippedMark ; 89/98DD

        .enc "SJIS"
        .text strStatusScreenEquippedMark
        .word $0000
        .enc "none"

        ; 89/98E1

    .endsection Data8998D4Section


    .section StatusScreenDrawPersonalDataSection

      .al
      .xl

      rlStatusScreenDrawPersonalData ; 89/98E1

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; The bottom half: commander, lover (or army, for non-player units), movement, talk partner, gold, arena level, condition and its turns, and the ten weapon ranks.

        lda #$2000
        sta aCurrentTilemapInfo,b
        lda wStatusScreenCommander
        beq _9904
        jsl rlGetCharacterNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$1E08
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusCommander
        .endif
        bra _991B


        _9904
        lda wStatusScreenLeadership
        bne _991B
        lda #(`aStatusScreenNoneText)<<8
        sta lR18+1
        lda #<>aStatusScreenNoneText
        sta lR18
        ldx #$1E08
        jsl rlDrawMenuTextLine

        _991B
        lda wStatusScreenFactionSlot
        beq _994F
        jsl rlGetFactionSlotNameID
        cmp #$00FF
        bne _9938
        lda #(`aStatusScreenNoneText)<<8
        sta lRoutineVariable+1,b
        lda #<>aStatusScreenNoneText
        sta lRoutineVariable,b
        bra _993C


        _9938
        jsl rlGetSelectedUnitFactionNamePointer

        _993C
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$2008
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusLoverOrFaction
        .endif
        bra _9989


        _994F
        lda @l wSelectedUnitDataRAMPointer
        pha
        lda #(`aStatusScreenNoneText)<<8
        sta lRoutineVariable+1,b
        lda #<>aStatusScreenNoneText
        sta lRoutineVariable,b
        jsl rlGetSelectedUnitLoverGenerationID
        cmp #$0000
        beq _9973
        jsl rlFindCharacterByGenerationID
        bcs _9973
        jsl rlGetSelectedUnitNamePointer

        _9973
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$2008
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusLoverOrFaction
        .endif
        pla
        sta @l wSelectedUnitDataRAMPointer

        _9989
        jsl rlGetSelectedUnitMovementBaseAndBonus
        ldx #$2120
        stx wR5
        ldx #$0001
        stx wR6
        ldx #$0910
        jsl rlDrawMenuTextNumber
        lda wR34
        ldx #$0009
        ldy #$0025
        jsl rlDrawStatBonus
        lda wStatusScreenFactionSlot
        bne _9A27
        jsl rlDrawStatusScreenTalkPartners
        jsl rlGetSelectedUnitArenaLevel
        cmp #$0007
        beq _9A19
        inc a
        ldx #$2120
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0A10
        jsl rlDrawMenuTextNumber
        bra _9A27


        _9A19
        lda #$39E4
        sta aBG3TilemapBuffer+$A10
        lda #$39F4
        sta aBG3TilemapBuffer+$A50

        _9A27
        jsl rlGetSelectedUnitMoney
        ldx #$2120
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0990
        jsl rlDrawMenuTextNumber
        lda wStatusScreenUnitStates
        bit #UnitStateDead
        beq _9A58
        lda #(`aStatusScreenDeadText)<<8
        sta lR18+1
        lda #<>aStatusScreenDeadText
        sta lR18
        ldx #$2A08
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusCondition
        .endif
        bra _9A94


        _9A58
        lda wStatusScreenCondition
        sta wR0
        asl a
        clc
        adc wR0
        tax
        .if LANG == "jpn"
          lda aConditionNamePointers+1,x
          sta lR18+1
          lda aConditionNamePointers,x
          sta lR18
        .else
          ; The status screen's own copies (the courtyard's field is narrower).
          lda @l aVWFStatusConditionPointers+1,x
          sta lR18+1
          lda @l aVWFStatusConditionPointers,x
          sta lR18
        .endif
        ldx #$2A08
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusCondition
        .endif
        lda wR0
        beq _9A94
        cmp #$0003
        beq _9A94
        jsl rlGetSelectedUnitStatusDuration
        ldx #$3920
        stx wR5
        ldx #$0000
        stx wR6
        ldx #$0A98
        jsl rlDrawMenuTextNumber

        _9A94
        lda #$0000
        jsl rlGetSelectedUnitWeaponRank
        bcc _9AA0
        lda #$0004

        _9AA0
        .if LANG == "jpn"
          ldx #$0015
        .else
          ldx #$0016
        .endif
        ldy #$001E
        jsr rsDrawWeaponRankLetter
        lda #$0001
        jsl rlGetSelectedUnitWeaponRank
        bcc _9AB5
        lda #$0004

        _9AB5
        .if LANG == "jpn"
          ldx #$0015
        .else
          ldx #$0016
        .endif
        ldy #$0020
        jsr rsDrawWeaponRankLetter
        lda #$0002
        jsl rlGetSelectedUnitWeaponRank
        bcc _9ACA
        lda #$0004

        _9ACA
        .if LANG == "jpn"
          ldx #$0015
        .else
          ldx #$0016
        .endif
        ldy #$0022
        jsr rsDrawWeaponRankLetter
        lda #$0003
        jsl rlGetSelectedUnitWeaponRank
        bcc _9ADF
        lda #$0004

        _9ADF
        .if LANG == "jpn"
          ldx #$0015
        .else
          ldx #$0016
        .endif
        ldy #$0024
        jsr rsDrawWeaponRankLetter
        lda #$0004
        jsl rlGetSelectedUnitWeaponRank
        bcc _9AF4
        lda #$0004

        _9AF4
        .if LANG == "jpn"
          ldx #$0015
        .else
          ldx #$0016
        .endif
        ldy #$0026
        jsr rsDrawWeaponRankLetter
        lda #$0005
        jsl rlGetSelectedUnitWeaponRank
        bcc _9B09
        lda #$0004

        _9B09
        ldx #$001D
        ldy #$001E
        jsr rsDrawWeaponRankLetter
        lda #$0006
        jsl rlGetSelectedUnitWeaponRank
        bcc _9B1E
        lda #$0004

        _9B1E
        ldx #$001D
        ldy #$0020
        jsr rsDrawWeaponRankLetter
        lda #$0007
        jsl rlGetSelectedUnitWeaponRank
        bcc _9B33
        lda #$0004

        _9B33
        ldx #$001D
        ldy #$0022
        jsr rsDrawWeaponRankLetter
        lda #$0008
        jsl rlGetSelectedUnitWeaponRank
        bcc _9B48
        lda #$0004

        _9B48
        ldx #$001D
        ldy #$0024
        jsr rsDrawWeaponRankLetter
        lda #$0009
        jsl rlGetSelectedUnitWeaponRank
        bcc _9B5D
        lda #$0004

        _9B5D
        ldx #$001D
        ldy #$0026
        jsr rsDrawWeaponRankLetter
        lda wStatusScreenFactionSlot
        beq _9B8E
        lda #(`aStatusScreenNoneText)<<8
        sta lR18+1
        lda #<>aStatusScreenNoneText
        sta lR18
        ldx #$2208
        jsl rlDrawMenuTextLine
        lda #(`aStatusScreenDash)<<8
        sta lR18+1
        lda #<>aStatusScreenDash
        sta lR18
        .if LANG == "jpn"
          ldx #$2807
        .else
          ldx #$2806
        .endif
        jsl rlDrawMenuTextLine
        lda #(`aStatusScreenDashes)<<8
        sta lR18+1
        lda #<>aStatusScreenDashes
        sta lR18
        ldx #$280C
        jsl rlDrawMenuTextLine

        _9B8E
        rtl

        .databank 0

        ; 89/9B8F

    .endsection StatusScreenDrawPersonalDataSection


    .section StatusScreenDashSection

      .al
      .xl

      aStatusScreenDash ; 89/9B8F

        ; Nothing reads it.

        .enc "SJIS"
        .text strStatusScreenDash
        .word $0000
        .enc "none"

      aStatusScreenNoneText ; 89/9B93

        .enc "SJIS"
        .text strStatusScreenNoneText
        .word $0000
        .enc "none"

      aStatusScreenDeadText ; 89/9B9D

        .enc "SJIS"
        .text strStatusScreenDeadText
        .word $0000
        .enc "none"

      aStatusScreenCritLabel

        .enc "SJIS"
        .text strStatusScreenCritLabel
        .word $0000
        .enc "none"



    .endsection StatusScreenDashSection


    .section StatusScreenDrawSummaryLabelsSection

      .al
      .xl

      rlStatusScreenDrawSummaryLabels ; 89/9BA5

        .al
        .xl
        .autsiz
        .databank ?

        ; Labels of the top of the page: the brackets and slash around HP, and attack, hit, range, avoid.

        lda #$2400
        sta aCurrentTilemapInfo,b
        .if LANG == "jpn"
          lda #$2400
        .else
          lda #$3400                ; the palette of Attack, Hit, Range and Avoid
        .endif
        sta wR1
        lda #$020C
        sta wR2
        lda #$0002
        sta wR0
        ldx #$0144
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #(`aStatusScreenHPBrackets)<<8
        sta lR18+1
        lda #<>aStatusScreenHPBrackets
        sta lR18
        ldx #$0507
        jsl rlDrawMenuTextLine
        .if LANG == "jpn"
          lda #$2400
        .else
          lda #$3400                ; the palette of Attack, Hit, Range and Avoid
        .endif
        sta wR1
        lda #$0220
        sta wR2
        lda #$0002
        sta wR0
        ldx #$01C4
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #(`aStatusScreenSlash)<<8
        sta lR18+1
        lda #<>aStatusScreenSlash
        sta lR18
        ldx #$0707
        jsl rlDrawMenuTextLine
        lda #$3400
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenAttackLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenAttackLabel
        sta lR18
        ldx #$0114
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusSummaryLabel
        .endif
        lda #(`aStatusScreenHitLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenHitLabel
        sta lR18
        ldx #$0313
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusSummaryLabel
        .endif
        lda #(`aStatusScreenRangeLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenRangeLabel
        sta lR18
        ldx #$0514
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusSummaryLabel
        .endif
        lda #(`aStatusScreenCritLabel)<<8   ; crit in avoid's place: avoid is beside hit
        sta lR18+1
        lda #<>aStatusScreenCritLabel
        sta lR18
        ldx #$0714
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusSummaryLabel
        .endif
        rtl

        .databank 0

        ; 89/9C44

    .endsection StatusScreenDrawSummaryLabelsSection


    .section StatusScreenHPBracketsSection

      .al
      .xl

      aStatusScreenHPBrackets ; 89/9C44

        .enc "SJIS"
        .text strStatusScreenHPBrackets
        .word $0000
        .enc "none"

      aStatusScreenSlash ; 89/9C4E

        .enc "SJIS"
        .text strStatusScreenSlash
        .word $0000
        .enc "none"

      aStatusScreenAttackLabel ; 89/9C52

        .enc "SJIS"
        .text strStatusScreenAttackLabel
        .word $0000
        .enc "none"

      aStatusScreenHitLabel ; 89/9C5C

        .enc "SJIS"
        .text strStatusScreenHitLabel
        .word $0000
        .enc "none"

      aStatusScreenRangeLabel ; 89/9C68

        .enc "SJIS"
        .text strStatusScreenRangeLabel
        .word $0000
        .enc "none"

      aStatusScreenAvoidLabel ; 89/9C72

        .enc "SJIS"
        .text strStatusScreenAvoidLabel
        .word $0000
        .enc "none"


    .endsection StatusScreenHPBracketsSection


    .section StatusScreenDrawStatLabelsSection

      .al
      .xl

      rlStatusScreenDrawStatLabels ; 89/9C7C

        .al
        .xl
        .autsiz
        .databank ?

        ; Labels of the seven stats, and their frame.

        lda #$2400
        sta wR1
        lda #$0226
        sta wR2
        lda #$000A
        sta wR0
        ldx #$02C6
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$2400
        sta wR1
        lda #$0240
        sta wR2
        lda #$000C
        sta wR0
        ldx #$02E2
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3400
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenStrengthLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenStrengthLabel
        sta lR18
        ldx #$0D06
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        lda #(`aStatusScreenMagicLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenMagicLabel
        sta lR18
        ldx #$0F05
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        lda #(`aStatusScreenSkillLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenSkillLabel
        sta lR18
        ldx #$1107
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        lda #(`aStatusScreenSpeedLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenSpeedLabel
        sta lR18
        ldx #$1305
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        lda #(`aStatusScreenLuckLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenLuckLabel
        sta lR18
        ldx #$1504
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        lda #(`aStatusScreenDefenseLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenDefenseLabel
        sta lR18
        ldx #$1703
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        lda #(`aStatusScreenResistanceLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenResistanceLabel
        sta lR18
        ldx #$1902
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusStatLabel
        .endif
        rtl

        .databank 0

        ; 89/9D26

    .endsection StatusScreenDrawStatLabelsSection


    .section StatusScreenStrengthLabelSection

      .al
      .xl

      aStatusScreenStrengthLabel ; 89/9D26

        .enc "SJIS"
        .text strStatusScreenStrengthLabel
        .word $0000
        .enc "none"

      aStatusScreenMagicLabel ; 89/9D2E

        .enc "SJIS"
        .text strStatusScreenMagicLabel
        .word $0000
        .enc "none"

      aStatusScreenSkillLabel ; 89/9D38

        .enc "SJIS"
        .text strStatusScreenSkillLabel
        .word $0000
        .enc "none"

      aStatusScreenSpeedLabel ; 89/9D3E

        .enc "SJIS"
        .text strStatusScreenSpeedLabel
        .word $0000
        .enc "none"

      aStatusScreenLuckLabel ; 89/9D48

        .enc "SJIS"
        .text strStatusScreenLuckLabel
        .word $0000
        .enc "none"

      aStatusScreenDefenseLabel ; 89/9D54

        .enc "SJIS"
        .text strStatusScreenDefenseLabel
        .word $0000
        .enc "none"

      aStatusScreenResistanceLabel ; 89/9D62

        .enc "SJIS"
        .text strStatusScreenResistanceLabel
        .word $0000
        .enc "none"


    .endsection StatusScreenStrengthLabelSection


    .section StatusScreenDrawPersonalDataLabelsSection

      .al
      .xl

      rlStatusScreenDrawPersonalDataLabels ; 89/9D72

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Labels of the bottom half: commander, lover or army, talk, movement, gold, arena level, condition, and the ten weapon types.

        lda #$2400
        sta wR1
        lda #$0265
        sta wR2
        lda #$000A
        sta wR0
        ldx #$0706
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$2400
        sta wR1
        lda #$01E5
        sta wR2
        lda #$000B
        sta wR0
        ldx #$0724
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$2400
        sta wR1
        lda #$026F
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0A24
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$2400
        sta wR1
        lda #$0280
        sta wR2
        lda #$0009
        sta wR0
        ldx #$0A26
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFStatusScreenLabelRun     ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3400
        sta aCurrentTilemapInfo,b
        lda #(`aStatusScreenCommanderLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenCommanderLabel
        sta lR18
        ldx #$1E03
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        lda wStatusScreenFactionSlot
        beq _9DFA
        lda #(`aStatusScreenArmyLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenArmyLabel
        sta lR18
        ldx #$2003
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        bra _9E0B


        _9DFA
        lda #(`aStatusScreenLoverLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenLoverLabel
        sta lR18
        ldx #$2003
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif

        _9E0B
        lda #(`aStatusScreenTalkLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenTalkLabel
        sta lR18
        ldx #$2204
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        lda #(`aStatusScreenMoveLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenMoveLabel
        sta lR18
        ldx #$2404
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        lda #(`aStatusScreenGoldLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenGoldLabel
        sta lR18
        ldx #$2602
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        lda #(`aStatusScreenArenaLevelLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenArenaLevelLabel
        sta lR18
        ldx #$2802
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        lda #(`aStatusScreenConditionLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenConditionLabel
        sta lR18
        ldx #$2A02
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusPersonalLabel
        .endif
        lda #(`aStatusScreenSwordLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenSwordLabel
        sta lR18
        ldx #$1E12
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenLanceLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenLanceLabel
        sta lR18
        ldx #$2012
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenAxeLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenAxeLabel
        sta lR18
        ldx #$2212
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenBowLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenBowLabel
        sta lR18
        ldx #$2412
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenStaffLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenStaffLabel
        sta lR18
        ldx #$2612
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenFireLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenFireLabel
        sta lR18
        ldx #$1E19
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenThunderLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenThunderLabel
        sta lR18
        ldx #$2019
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenWindLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenWindLabel
        sta lR18
        ldx #$2219
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenLightLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenLightLabel
        sta lR18
        ldx #$2419
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        lda #(`aStatusScreenDarkLabel)<<8
        sta lR18+1
        lda #<>aStatusScreenDarkLabel
        sta lR18
        ldx #$2619
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusWeaponLabel
        .endif
        rtl

        .databank 0

        ; 89/9F0B

    .endsection StatusScreenDrawPersonalDataLabelsSection


    .section StatusScreenArmyLabelSection

      .al
      .xl

      aStatusScreenArmyLabel ; 89/9F0B

        .enc "SJIS"
        .text strStatusScreenArmyLabel
        .word $0000
        .enc "none"

      aStatusScreenCommanderLabel ; 89/9F15

        .enc "SJIS"
        .text strStatusScreenCommanderLabel
        .word $0000
        .enc "none"

      aStatusScreenTalkLabel ; 89/9F1F

        .enc "SJIS"
        .text strStatusScreenTalkLabel
        .word $0000
        .enc "none"

      aStatusScreenMoveLabel ; 89/9F27

        .enc "SJIS"
        .text strStatusScreenMoveLabel
        .word $0000
        .enc "none"

      aStatusScreenGoldLabel ; 89/9F2F

        .enc "SJIS"
        .text strStatusScreenGoldLabel
        .word $0000
        .enc "none"

      aStatusScreenConditionLabel ; 89/9F3B

        .enc "SJIS"
        .text strStatusScreenConditionLabel
        .word $0000
        .enc "none"

      aStatusScreenLoverLabel ; 89/9F47

        .enc "SJIS"
        .text strStatusScreenLoverLabel
        .word $0000
        .enc "none"

      aStatusScreenArenaLevelLabel ; 89/9F51

        .enc "SJIS"
        .text strStatusScreenArenaLevelLabel
        .word $0000
        .enc "none"

      aStatusScreenSwordLabel ; 89/9F5D

        .enc "SJIS"
        .text strStatusScreenSwordLabel
        .word $0000
        .enc "none"

      aStatusScreenLanceLabel ; 89/9F63

        .enc "SJIS"
        .text strStatusScreenLanceLabel
        .word $0000
        .enc "none"

      aStatusScreenAxeLabel ; 89/9F69

        .enc "SJIS"
        .text strStatusScreenAxeLabel
        .word $0000
        .enc "none"

      aStatusScreenBowLabel ; 89/9F6F

        .enc "SJIS"
        .text strStatusScreenBowLabel
        .word $0000
        .enc "none"

      aStatusScreenStaffLabel ; 89/9F75

        .enc "SJIS"
        .text strStatusScreenStaffLabel
        .word $0000
        .enc "none"

      aStatusScreenFireLabel ; 89/9F7B

        .enc "SJIS"
        .text strStatusScreenFireLabel
        .word $0000
        .enc "none"

      aStatusScreenThunderLabel ; 89/9F83

        .enc "SJIS"
        .text strStatusScreenThunderLabel
        .word $0000
        .enc "none"

      aStatusScreenWindLabel ; 89/9F8D

        .enc "SJIS"
        .text strStatusScreenWindLabel
        .word $0000
        .enc "none"

      aStatusScreenLightLabel ; 89/9F93

        .enc "SJIS"
        .text strStatusScreenLightLabel
        .word $0000
        .enc "none"

      aStatusScreenDarkLabel ; 89/9F9B

        .enc "SJIS"
        .text strStatusScreenDarkLabel
        .word $0000
        .enc "none"


    .endsection StatusScreenArmyLabelSection


    .section DrawStatBonusSection

      .al
      .xl

      rlDrawStatBonus ; 89/A085

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Draws A as a signed bonus ("+3", "-2") at tile X, row Y of the BG3 tilemap buffer, or nothing for 0. The stat screens put the bonus a stat getter left in wR34 beside the stat.

        phk
        plb
        .databank $89
        cmp #$0000
        beq _A106
        sta wStatusScreenTemp1
        tya
        and #$00FF
        xba
        lsr a
        lsr a
        sta wR10
        txa
        and #$001F
        asl a
        ora wR10
        sta wStatusScreenTemp2
        ldx #$0000
        lda wStatusScreenTemp1
        bpl _A0B2
        dec a
        eor #$FFFF
        inc x

        _A0B2
        sta wStatusScreenTemp4
        txa
        sta wStatusScreenTemp3
        ldx #$0000

        _A0BE
        lda wStatusScreenTemp4
        cmp #$000A
        bmi _A0D2
        sec
        sbc #$000A
        sta wStatusScreenTemp4
        inc x
        bra _A0BE


        _A0D2
        sta wR10
        stx wR11
        lda wStatusScreenTemp2
        tax
        ldy #$391B
        lda wStatusScreenTemp3
        bne _A0E7
        ldy #$391A

        _A0E7
        tya
        sta aBG3TilemapBuffer,x
        inc x
        inc x
        lda wR11
        beq _A0FC
        clc
        adc #$3910
        sta aBG3TilemapBuffer,x
        inc x
        inc x

        _A0FC
        lda wR10
        clc
        adc #$3910
        sta aBG3TilemapBuffer,x

        _A106
        rtl

        .databank 0

        ; 89/A107

    .endsection DrawStatBonusSection


    .section DrawWeaponRankLetterSection

      .al
      .xl

      rsDrawWeaponRankLetter ; 89/A5AA

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws weapon rank A (WeaponRankA, B, C, WeaponRankNone as a dash, or 4 for the star rank that major holy blood gives) at tile X, row Y of the BG3 tilemap buffer: two tiles, one above the other, from aWeaponRankLetterTiles.

        pha
        tya
        xba
        lsr a
        lsr a
        sta wR0
        txa
        asl a
        clc
        adc wR0
        tay
        pla
        asl a
        asl a
        tax
        lda aWeaponRankLetterTiles,x
        phx
        tyx
        sta aBG3TilemapBuffer,x
        txy
        plx
        lda aWeaponRankLetterTiles+2,x
        tyx
        sta aBG3TilemapBuffer+$40,x
        rts

        .databank 0

        ; 89/A5D1

    .endsection DrawWeaponRankLetterSection


    .section WeaponRankLetterTilesSection

      .al
      .xl

      aWeaponRankLetterTiles ; 89/A5D1

        ; Five entries of two BG3 tilemap words: rsDrawWeaponRankLetter writes entry A's first word
        ; at the tile it is given and the second word one row below it.

        .word $392A, $393A, $392B, $393B, $392C, $393C, $38FF, $3909
        .word $39E4, $39F4

        ; 89/A5E5

      rsStatusScreenNextUnit ; 89/A5E5

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; R: finds the player unit with the next generation ID (1-$18, wrapping) that is alive and not captive (with Select held, any unit still in faction slot 0, so dead and captured units too), and fades out to reopen the screen for it. Sets carry and does nothing for a non-player unit or when the revive screen opened the status screen.

        lda wSelectedUnitDataRAMPointer,b
        sta wStatusScreenTemp3
        lda wStatusScreenCaller
        cmp #<>rsReviveScreenOpen
        beq _A5FB
        lda wStatusScreenFactionSlot
        beq _A604

        _A5FB
        lda wStatusScreenTemp3
        sta wSelectedUnitDataRAMPointer,b
        sec
        rts


        _A604
        jsl rlGetSelectedUnitGenerationID
        sta wStatusScreenTemp1
        sta wStatusScreenTemp2

        _A610
        lda wStatusScreenTemp1
        inc a
        cmp #$0019
        bne _A61D
        lda #$0001

        _A61D
        cmp wStatusScreenTemp2
        beq _A5FB
        sta wStatusScreenTemp1
        sta @l wRoutineVariable1
        lda #$0000
        jsl rlFindGenerationIDInFactionSlotData
        lda @l wSelectedUnitDataRAMPointer
        beq _A610
        lda wJoy1Input
        bit #JOY_Select
        bne _A651
        jsl rlGetSelectedUnitStates
        bit #UnitStateDead
        bne _A610
        jsl rlGetSelectedUnitStatus
        cmp #StatusCaptive
        beq _A610

        _A651
        lda #$0027
        jsl rlPlaySoundEffect2
        lda @l wSelectedUnitDataRAMPointer
        sta wStatusScreenNextUnit
        lda #$0003
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0C
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #<>rsOpenStatusScreen
        sta wStatusScreenExitRoutine
        lda #STATUS_SCREEN_STEP_LEAVE
        sta wStatusScreenStepAfterFade
        lda wStatusScreenTemp3
        sta wSelectedUnitDataRAMPointer,b
        clc
        rts

        .databank 0

        ; 89/A68C

      rsStatusScreenPushLRIcons

        .al
        .xl
        .autsiz
        .databank ?

        ; Steps $00 and $01: where R and L would show another unit
        ; (rsStatusScreenNextUnit: a player unit, not from the revive screen), the
        ; L and R icons (g4bppBattleForecastMarkers' spare tiles) in sprite tiles
        ; $6E/$6F, palette 6 (aUnitWindowSpritePalette2 here), beside the name.

        lda wStatusScreenCaller
        cmp #<>rsReviveScreenOpen
        beq _End
        lda wStatusScreenFactionSlot
        bne _End
        phb
        lda lR18
        pha
        lda lR18+1
        pha
        lda wR0
        pha
        lda wR1
        pha
        lda #(`g4bppBattleForecastMarkers)<<8
        sta lR18+1
        lda #<>g4bppBattleForecastMarkers+$60
        sta lR18
        lda #$0020
        sta wR0
        lda #$6000 + $6E * 16
        sta wR1
        jsl rlDMAByPointer
        lda #<>g4bppBattleForecastMarkers+$E0
        sta lR18
        lda #$0020
        sta wR0
        lda #$6000 + $6F * 16
        sta wR1
        jsl rlDMAByPointer
        phk
        plb
        stz wR0
        stz wR1
        stz wR4
        stz wR5
        ldy #<>aStatusScreenLRIconSprites
        jsl rlPushToOAMBuffer
        pla
        sta wR1
        pla
        sta wR0
        pla
        sta lR18+1
        pla
        sta lR18
        plb

        _End
        rts

      aStatusScreenLRIconSprites .structSpriteArray [[(18, 12), $21, SpriteSmall, $06E, 3, 6, false, false], [(92, 12), $21, SpriteSmall, $06F, 3, 6, false, false]]


      rsStatusScreenPreviousUnit ; 89/A68C

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; L: as rsStatusScreenNextUnit, going down.

        lda wSelectedUnitDataRAMPointer,b
        sta wStatusScreenTemp3
        lda wStatusScreenCaller
        cmp #<>rsReviveScreenOpen
        beq _A6A2
        lda wStatusScreenFactionSlot
        beq _A6AB

        _A6A2
        lda wStatusScreenTemp3
        sta wSelectedUnitDataRAMPointer,b
        sec
        rts


        _A6AB
        jsl rlGetSelectedUnitGenerationID
        sta wStatusScreenTemp1
        sta wStatusScreenTemp2

        _A6B7
        lda wStatusScreenTemp1
        dec a
        bne _A6C1
        lda #$0018

        _A6C1
        cmp wStatusScreenTemp2
        beq _A6A2
        sta wStatusScreenTemp1
        sta @l wRoutineVariable1
        lda #$0000
        jsl rlFindGenerationIDInFactionSlotData
        lda wSelectedUnitDataRAMPointer,b
        beq _A6B7
        lda wJoy1Input
        bit #JOY_Select
        bne _A6F4
        jsl rlGetSelectedUnitStates
        bit #UnitStateDead
        bne _A6B7
        jsl rlGetSelectedUnitStatus
        cmp #StatusCaptive
        beq _A6B7

        _A6F4
        lda #$0026
        jsl rlPlaySoundEffect2
        lda #$0003
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0C
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_LEAVE
        sta wStatusScreenStepAfterFade
        lda #<>rsOpenStatusScreen
        sta wStatusScreenExitRoutine
        lda wSelectedUnitDataRAMPointer,b
        sta wStatusScreenNextUnit
        lda wStatusScreenTemp3
        sta wSelectedUnitDataRAMPointer,b
        clc
        rts

        .databank 0

        ; 89/A72E

    .endsection WeaponRankLetterTilesSection
