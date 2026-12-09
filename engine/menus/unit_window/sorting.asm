; Sorting the unit window's list (see open.asm): picking the sort column, the sort
; label drawn for each sort type, the sort scores, and the list order saved between
; openings (rlUnitWindowSaveListOrder, rlResetUnitWindowSettings).


    .section UnitWindowHandleSortSelectionSection

      .al
      .xl

      rsUnitWindowHandleSortSelection ; 8B/C21F

        .al
        .xl
        .autsiz
        .databank ?

        ; Input while picking a sort: left and right move between columns and pages, A sorts descending and X ascending (rsUnitWindowUpdateSort), B and down leave.

        jsl rlUnitWindowRenderPageSprites
        lda wUnitWindowSortTypeFlag
        cmp #$0002
        beq _C238
        cmp #$0003
        beq _C23C
        cmp #$0004
        beq _C240
        bra _C250


        _C238
        jml _C34B


        _C23C
        jml _C36B


        _C240
        jml _C37A


        _C244
        jml _C317


        _C248
        jml _C32B


        _C24C
        jml _C33F


        _C250
        lda wJoy1New
        bit #$0400
        bne _C244
        bit #$8000
        bne _C248
        bit #$00C0
        bne _C24C
        lda wJoy1Repeated
        bit #$0100
        bne _C271
        bit #$0200
        bne _C2B6
        jml _C2EE


        _C271
        lda wUnitWindowCurrentColumn
        inc a
        sta wUnitWindowCurrentColumn
        lda wGameStateStep,b
        asl a
        tax
        lda aUnitWindowSortColumnCounts,x
        cmp wUnitWindowCurrentColumn
        bcs _C2E7
        sta wUnitWindowCurrentColumn
        lda wGameStateStep,b
        inc a
        cmp #$0006
        beq _C2EE
        sta wGameStateStep,b
        lda #$0000
        sta wUnitWindowCurrentColumn
        jsl rlUnitWindowDrawPage
        lda wGameStateStep,b
        cmp #$0005
        bne _C2B4
        sep #$20
        lda #$17
        sta bBufferTM
        rep #$20

        _C2B4
        bra _C2E7


        _C2B6
        lda wUnitWindowCurrentColumn
        dec a
        sta wUnitWindowCurrentColumn
        bpl _C2E7
        sep #$20
        lda #$15
        sta bBufferTM
        rep #$20
        lda #$0000
        sta wUnitWindowCurrentColumn
        lda wGameStateStep,b
        dec a
        bmi _C2EE
        sta wGameStateStep,b
        asl a
        tax
        lda aUnitWindowSortColumnCounts,x
        sta wUnitWindowCurrentColumn
        jsl rlUnitWindowDrawPage

        _C2E7
        lda #$0007
        jsl rlPlaySoundEffect

        _C2EE
        lda #$0001
        sta wR0
        lda #$000A
        sta wR1
        lda #$0000
        jsl rlDrawHandCursor
        jsr rsUnitWindowRenderSortSelectorCursor

        _C302
        lda wGameStateStep,b
        dec a
        bne _C30B
        jsr rsUnitWindowRenderItemIcons

        _C30B
        lda wGameStateStep,b
        cmp #$0004
        bne _C316
        jsr rsUnitWindowRenderWeaponRankIcons

        _C316
        rts


        _C317
        lda #$0006
        jsl rlPlaySoundEffect
        lda #UNIT_WINDOW_SORT_JOIN_ORDER
        sta wUnitWindowSortTypeFlag
        sta wUnitWindowCurrentColumn
        bra _C302


        _C32B
        lda #$0021
        jsl rlPlaySoundEffect
        lda #UNIT_WINDOW_SORT_JOIN_ORDER
        sta wUnitWindowSortTypeFlag
        sta wUnitWindowCurrentColumn
        bra _C302


        _C33F
        lda #$000A
        jsl rlPlaySoundEffect
        jsr rsUnitWindowUpdateSort
        bra _C2EE


        _C34B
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
        sta wUnitWindowSortTypeFlag
        jml _C2EE


        _C36B
        jsl rlUnitWindowDrawUnitSkills
        lda #$0001
        sta wUnitWindowSortTypeFlag
        jml _C2EE


        _C37A
        lda #$0001
        sta wUnitWindowSortTypeFlag
        jml _C2EE

        .databank 0

        ; 8B/C385

    .endsection UnitWindowHandleSortSelectionSection


    .section Data8BC385Section

      .al
      .xl

      aUnitWindowSortColumnCounts ; 8B/C385

        ; Read by rsUnitWindowHandleSortSelection.

        .word $0005, $0004, $0007, $0004, $000A, $0001

        ; 8B/C391

    .endsection Data8BC385Section


    .section UnitWindowGetEquippedWeaponIDSection

      .al
      .xl

      rlUnitWindowGetEquippedWeaponID ; 8B/C484

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Returns the selected unit's equipped weapon's item ID with carry clear, or $FFFF with carry set if it has none.

        phx
        jsl rlGetFirstEquippableWeaponInInventory
        tax
        lda wCurrentItemDataROMPointer,b
        beq _C499
        txa
        jsl rlGetItemIDByInventorySlot
        bcs _C499
        clc
        plx
        rtl


        _C499
        lda #$FFFF
        sec
        plx
        rtl

        .databank 0

        ; 8B/C49F

      rsUnitWindowUpdateSort ; 8B/C49F

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Sets wUnitWindowSortType from the column picked (aUnitWindowPageSortTypePointers) and the direction from the button (X ascending), then sorts. FE5: rlUnitWindowUpdateSort.

        lda wGameStateStep,b
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda aUnitWindowPageSortTypePointers+1,x
        sta lR18+1
        lda aUnitWindowPageSortTypePointers,x
        sta lR18
        lda wUnitWindowCurrentColumn
        tay
        lda [lR18],y
        and #$00FF
        sta wUnitWindowSortType
        ldx #$0000
        lda wJoy1New
        bit #$0040
        beq _C4CE
        inc x

        _C4CE
        txa
        sta wUnitWindowSortDirection
        jsl rlUnitWindowGetSortScores
        lda wUnitWindowSortDirection
        bne _C4E3
        jsl rlUnitWindowSetSortDescending
        bra _C4E7


        _C4E3
        jsl rlUnitWindowSetSortAscending

        _C4E7
        jsl rlUnitWindowGetPromotionFlagsAndWeapons
        lda #$0002
        sta wUnitWindowSortTypeFlag
        rts

        .databank 0

        ; 8B/C4F3

      ; The sort type (wUnitWindowSortType) of each column on each page, one byte
      ; per column (wUnitWindowCurrentColumn); aUnitWindowPageSortTypePointers points
      ; at the list for each page. Column 0 is the unit's name, which sorts by type 0.

      aUnitWindowPage0SortTypes ; 8B/C4F3
        .byte UNIT_WINDOW_SORT_JOIN_ORDER, UNIT_WINDOW_SORT_CLASS, UNIT_WINDOW_SORT_LEVEL, UNIT_WINDOW_SORT_EXPERIENCE, UNIT_WINDOW_SORT_HP, UNIT_WINDOW_SORT_MAX_HP
      aUnitWindowPage1SortTypes ; 8B/C4F9
        .byte UNIT_WINDOW_SORT_JOIN_ORDER, UNIT_WINDOW_SORT_WEAPON, UNIT_WINDOW_SORT_MIGHT, UNIT_WINDOW_SORT_HIT, UNIT_WINDOW_SORT_AVOID
      aUnitWindowPage2SortTypes ; 8B/C4FE
        .byte UNIT_WINDOW_SORT_JOIN_ORDER, UNIT_WINDOW_SORT_STRENGTH, UNIT_WINDOW_SORT_MAGIC, UNIT_WINDOW_SORT_SKILL, UNIT_WINDOW_SORT_SPEED, UNIT_WINDOW_SORT_LUCK, UNIT_WINDOW_SORT_DEFENSE, UNIT_WINDOW_SORT_RESISTANCE
      aUnitWindowPage3SortTypes ; 8B/C506
        .byte UNIT_WINDOW_SORT_JOIN_ORDER, UNIT_WINDOW_SORT_MOVEMENT, UNIT_WINDOW_SORT_GOLD, UNIT_WINDOW_SORT_ARENA_LEVEL, UNIT_WINDOW_SORT_TALK_TARGET
      aUnitWindowPage4SortTypes ; 8B/C50B
        .byte UNIT_WINDOW_SORT_JOIN_ORDER, UNIT_WINDOW_SORT_WEAPON_RANK, UNIT_WINDOW_SORT_WEAPON_RANK+1, UNIT_WINDOW_SORT_WEAPON_RANK+2, UNIT_WINDOW_SORT_WEAPON_RANK+3, UNIT_WINDOW_SORT_WEAPON_RANK+4, UNIT_WINDOW_SORT_WEAPON_RANK+5, UNIT_WINDOW_SORT_WEAPON_RANK+6, UNIT_WINDOW_SORT_WEAPON_RANK+7, UNIT_WINDOW_SORT_WEAPON_RANK+8, UNIT_WINDOW_SORT_WEAPON_RANK+9
      aUnitWindowPage5SortTypes ; 8B/C516
        .byte UNIT_WINDOW_SORT_JOIN_ORDER, UNIT_WINDOW_SORT_SKILLS

        ; 8B/C518

    .endsection UnitWindowGetEquippedWeaponIDSection


    .section UnitWindowPageSortTypePointersSection

      .al
      .xl

      aUnitWindowPageSortTypePointers ; 8B/C518

        ; One long pointer per page (wGameStateStep) to its column sort types; read by rsUnitWindowUpdateSort.

        .long aUnitWindowPage0SortTypes
        .long aUnitWindowPage1SortTypes
        .long aUnitWindowPage2SortTypes
        .long aUnitWindowPage3SortTypes
        .long aUnitWindowPage4SortTypes
        .long aUnitWindowPage5SortTypes

        ; 8B/C52A

    .endsection UnitWindowPageSortTypePointersSection


    .section UnitWindowSetSortDescendingSection

      .al
      .xl

      rlUnitWindowSetSortDescending ; 8B/C52A

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowSetSortDescending.

        lda wUnitWindowMaxRows
        cmp #$0001
        beq _C56C
        asl a
        sta wR15
        sec
        sbc #$0002
        sta wR14
        lda #$007F
        sep #$20
        pha
        rep #$20
        plb
        .databank $7F
        ldy #$0000

        _C548
        tyx
        inc x
        inc x

        _C54B
        lda $8407,b,y
        cmp @l aUnitWindowSortScores,x
        bcs _C560
        phx
        phy
        txa
        lsr a
        tax
        tya
        lsr a
        jsr rsUnitWindowSwapSortSlots
        ply
        plx

        _C560
        inc x
        inc x
        cpx wR15
        bne _C54B
        inc y
        inc y
        cpy wR14
        bne _C548

        _C56C
        phk
        plb
        .databank $8B
        rtl

        .databank 0

        ; 8B/C56F

      rlUnitWindowSetSortAscending ; 8B/C56F

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowSetSortAscending.

        lda wUnitWindowMaxRows
        cmp #$0001
        beq _C5C3
        asl a
        sta wR15
        sec
        sbc #$0002
        sta wR14
        lda #$007F
        sep #$20
        pha
        rep #$20
        plb
        .databank $7F
        ldy #$0000

        _C58D
        tyx
        inc x
        inc x

        _C590
        lda $8407,b,y
        inc a
        eor #$FFFF
        inc a
        sta wR12
        lda @l aUnitWindowSortScores,x
        inc a
        eor #$FFFF
        inc a
        sta wR11
        lda wR12
        cmp wR11
        bcs _C5B7
        phx
        phy
        txa
        lsr a
        tax
        tya
        lsr a
        jsr rsUnitWindowSwapSortSlots
        ply
        plx

        _C5B7
        inc x
        inc x
        cpx wR15
        bne _C590
        inc y
        inc y
        cpy wR14
        bne _C58D

        _C5C3
        phk
        plb
        .databank $8B
        rtl

        .databank 0

        ; 8B/C5C6

    .endsection UnitWindowSetSortDescendingSection


    .section UnitWindowDrawSortLabelSection

      .al
      .xl

      rlUnitWindowDrawSortLabel ; 8B/C5C6

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the label of wUnitWindowSortType through the jump table after this routine. FE5: rlUnitWindowFE4DrawSortLabels.

        lda #$0000
        sta aBG3TilemapBuffer
        sta aBG3TilemapBuffer.Page0 + 2
        sta aBG3TilemapBuffer.Page0 + 4
        sta aBG3TilemapBuffer.Page0 + 6
        sta aBG3TilemapBuffer.Page0 + 8
        sta aBG3TilemapBuffer.Page0 + $40
        sta aBG3TilemapBuffer.Page0 + $42
        sta aBG3TilemapBuffer.Page0 + $44
        sta aBG3TilemapBuffer.Page0 + $46
        sta aBG3TilemapBuffer.Page0 + $48
        lda wUnitWindowSortType
        cmp #$0026
        bmi _C5FC

        _C5FA
        bra _C5FA


        _C5FC
        asl a
        tax
        jsr (aUnitWindowSortLabelDrawers,x)
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $000A, $80, $B044

        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer.Page0 + $40, $000C, $80, $B084

        rtl

        .databank 0

        ; 8B/C61C

    .endsection UnitWindowDrawSortLabelSection


    .section UnitWindowSortLabelDrawers8BC61CSection

      .al
      .xl

      aUnitWindowSortLabelDrawers ; 8B/C61C

        ; One per sort type (wUnitWindowSortType); $0000 marks an unused type.
        .word <>rsUnitWindowDrawJoinOrderSortLabel
        .word <>rsUnitWindowDrawClassSortLabel
        .word <>rsUnitWindowDrawLevelSortLabel
        .word <>rsUnitWindowDrawExperienceSortLabel
        .word <>rsUnitWindowDrawCurrentHPSortLabel
        .word <>rsUnitWindowDrawMaxHPSortLabel
        .word <>rsUnitWindowDrawWeaponSortLabel
        .word <>rsUnitWindowDrawMightSortLabel
        .word <>rsUnitWindowDrawHitSortLabel
        .word <>rsUnitWindowDrawAvoidSortLabel
        .word <>rsUnitWindowDrawStrengthSortLabel
        .word <>rsUnitWindowDrawMagicSortLabel
        .word <>rsUnitWindowDrawSkillSortLabel
        .word <>rsUnitWindowDrawSpeedSortLabel
        .word <>rsUnitWindowDrawLuckSortLabel
        .word <>rsUnitWindowDrawDefenseSortLabel
        .word <>rsUnitWindowDrawResistanceSortLabel
        .word $0000
        .word $0000
        .word $0000
        .word $0000
        .word $0000
        .word <>rsUnitWindowDrawMoneySortLabel
        .word $0000
        .word <>rsUnitWindowDrawMovementSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawNoSortLabel
        .word <>rsUnitWindowDrawSkillsSortLabel
        .word <>rsUnitWindowDrawArenaLevelSortLabel
        .word <>rsUnitWindowDrawTalkTargetSortLabel

    .endsection UnitWindowSortLabelDrawers8BC61CSection


    .section UnitWindowDrawJoinOrderSortLabelSection

      .al
      .xl

      rsUnitWindowDrawJoinOrderSortLabel ; 8B/C668

        .al
        .xl
        .autsiz
        .databank ?

        ; Entry 0 (sort type 0) of rlUnitWindowDrawSortLabel's table.

        lda #$3000
        sta wR1
        lda #$024C
        sta wR2
        lda #$0004
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C67F

    .endsection UnitWindowDrawJoinOrderSortLabelSection


    .section UnitWindowSortLabelDrawersSection

      .al
      .xl

      rsUnitWindowDrawClassSortLabel ; 8B/C67F

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 1 (class).

        lda #$3000
        sta wR1
        lda #$0260
        sta wR2
        lda #$0005
        sta wR0
        ldx #$0000
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C696

      rsUnitWindowDrawLevelSortLabel ; 8B/C696

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 2 (level).

        lda #$3000
        sta wR1
        lda #$020C
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$020D
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C6C3

      rsUnitWindowDrawExperienceSortLabel ; 8B/C6C3

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 3 (experience).

        lda #$3000
        sta wR1
        lda #$020E
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$020F
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C6F0

      rsUnitWindowDrawCurrentHPSortLabel ; 8B/C6F0

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 4 (current HP).

        lda #$3000
        sta wR1
        lda #$0220
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$0221
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C71D

      rsUnitWindowDrawMaxHPSortLabel ; 8B/C71D

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 5 (maximum HP).

        lda #$3000
        sta wR1
        lda #$01C1
        sta wR2
        lda #$0003
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C734

      rsUnitWindowDrawWeaponSortLabel ; 8B/C734

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 6 (equipped weapon).

        lda #$3000
        sta wR1
        lda #$01A9
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$01AA
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C761

      rsUnitWindowDrawMightSortLabel ; 8B/C761

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 7 (might).

        lda #$3000
        sta wR1
        lda #$0180
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$0181
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C78E

      rsUnitWindowDrawHitSortLabel ; 8B/C78E

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 8 (hit).

        lda #$3000
        sta wR1
        lda #$0182
        sta wR2
        lda #$0002
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$0188
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C7BB

      rsUnitWindowDrawAvoidSortLabel ; 8B/C7BB

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 9 (avoid).

        lda #$3000
        sta wR1
        lda #$0184
        sta wR2
        lda #$0002
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$0188
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C7E8

      rsUnitWindowDrawStrengthSortLabel ; 8B/C7E8

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 10 (strength).

        lda #$3000
        sta wR1
        lda #$01C4
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0004
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C7FF

      rsUnitWindowDrawMagicSortLabel ; 8B/C7FF

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 11 (magic).

        lda #$3000
        sta wR1
        lda #$018D
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$018E
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C82C

      rsUnitWindowDrawSkillSortLabel ; 8B/C82C

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 12 (skill stat).

        lda #$3000
        sta wR1
        lda #$01C6
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$01C7
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C859

      rsUnitWindowDrawSpeedSortLabel ; 8B/C859

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 13 (speed).

        lda #$3000
        sta wR1
        lda #$018F
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$01A0
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C886

      rsUnitWindowDrawLuckSortLabel ; 8B/C886

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 14 (luck).

        lda #$3000
        sta wR1
        lda #$0189
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$018A
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C8B3

      rsUnitWindowDrawDefenseSortLabel ; 8B/C8B3

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 15 (defense).

        lda #$3000
        sta wR1
        lda #$01A1
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$01A2
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C8E0

      rsUnitWindowDrawResistanceSortLabel ; 8B/C8E0

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 16 (resistance).

        lda #$3000
        sta wR1
        lda #$018D
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$01A3
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C90D

      rsUnitWindowDrawMoneySortLabel ; 8B/C90D

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 22 (gold).

        lda #$3000
        sta wR1
        lda #$01A6
        sta wR2
        lda #$0003
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C924

      rsUnitWindowDrawMovementSortLabel ; 8B/C924

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 24 (movement).

        lda #$3000
        sta wR1
        lda #$0186
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$0187
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C951

      rsUnitWindowDrawNoSortLabel ; 8B/C951

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort types 25-34 (the weapon ranks): no label; the weapon rank icon is drawn as a sprite instead (rsUnitWindowRenderWeaponRankSortIcon).

        rts

        .databank 0

        ; 8B/C952

      rsUnitWindowDrawSkillsSortLabel ; 8B/C952

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 35 (skills): draws the text スキル.

        lda #$3000
        sta aCurrentTilemapInfo,b
        lda #(`aUnitWindowSkillsSortLabelText)<<8
        sta lR18+1
        lda #<>aUnitWindowSkillsSortLabelText
        sta lR18
        .if LANG == "jpn"
          ldx #$0001
        .else
          ldx #$0000                ; the box's full 5 tiles for the English label
        .endif
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawUnitListSkillsSort
        .endif
        rts

        .databank 0

        ; 8B/C96A

    .endsection UnitWindowSortLabelDrawersSection


    .section UnitWindowSkillsSortLabelTextSection

      .al
      .xl

      aUnitWindowSkillsSortLabelText ; 8B/C96A

        .enc "SJIS"
        .text strUnitWindowSkillsSortLabelText
        .word $0000
        .enc "none"


    .endsection UnitWindowSkillsSortLabelTextSection


    .section UnitWindowSortLabelDrawers2Section

      .al
      .xl

      rsUnitWindowDrawArenaLevelSortLabel ; 8B/C972

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 36 (arena level).

        lda #$3000
        sta wR1
        lda #$02EC
        sta wR2
        lda #$0004
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C989

      rsUnitWindowDrawTalkTargetSortLabel ; 8B/C989

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 37 (talk target, the lover).

        lda #$3000
        sta wR1
        lda #$01AF
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0002
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        lda #$3000
        sta wR1
        lda #$01C0
        sta wR2
        lda #$0001
        sta wR0
        ldx #$0006
        .if LANG == "jpn"
          jsl rlDrawBG3TileRun
        .else
          jsl rlVWFUnitListLabelRun        ; the label as text (vwf_label_runs.asm)
        .endif
        rts

        .databank 0

        ; 8B/C9B6

    .endsection UnitWindowSortLabelDrawers2Section


    .section UnitWindowGetSortScoresSection

      .al
      .xl

      rlUnitWindowGetSortScores ; 8B/CA1A

        .al
        .xl
        .autsiz
        .databank ?

        ; Fills the sort scores for wUnitWindowSortType through aUnitWindowSortScoreGetters. FE5: rlUnitWindowGetSortScores.

        lda wUnitWindowSortType
        bmi _CA30
        lda wUnitWindowSortType
        cmp #$0027
        bmi _CA2B

        _CA29
        bra _CA29


        _CA2B
        asl a
        tax
        jsr (aUnitWindowSortScoreGetters,x)

        _CA30
        rtl

        .databank 0

        ; 8B/CA31

    .endsection UnitWindowGetSortScoresSection


    .section UnitWindowSortScoreGetters8BCA31Section

      .al
      .xl

      aUnitWindowSortScoreGetters ; 8B/CA31

        ; One per sort type (wUnitWindowSortType); $0000 marks an unused type.
        .word <>rsUnitWindowGetJoinOrderSortScores
        .word <>rsUnitWindowGetClassSortScores
        .word <>rsUnitWindowGetLevelSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetWeaponSortScores
        .word <>rsUnitWindowGetMightSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetAvoidSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word $0000
        .word $0000
        .word $0000
        .word $0000
        .word $0000
        .word <>rsUnitWindowGetStatSortScores
        .word $0000
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetWeaponRankSortScores
        .word <>rsUnitWindowGetSkillsSortScores
        .word <>rsUnitWindowGetStatSortScores
        .word <>rsUnitWindowGetTalkTargetSortScores
        .word <>rsUnitWindowGetSavedOrderSortScores

    .endsection UnitWindowSortScoreGetters8BCA31Section


    .section UnitWindowGetJoinOrderSortScoresSection

      .al
      .xl

      rsUnitWindowGetJoinOrderSortScores ; 8B/CA7F

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 0: scores are each unit's place in aUnitJoinOrder, negated.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CA89
        stx wR14
        lda aUnitWindowDeploymentSlots,x
        beq _CAB3
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitGenerationID
        dec a
        tax
        lda aUnitJoinOrder[0],x
        and #$00FF
        eor #$FFFF
        inc a
        ldx wR14
        sta aUnitWindowSortScores,x
        ldx wR14
        inc x
        inc x
        cpx wR15
        bne _CA89

        _CAB3
        rts

        .databank 0

        ; 8B/CAB4

    .endsection UnitWindowGetJoinOrderSortScoresSection


    .section UnitWindowGetSavedOrderSortScoresSection

      .al
      .xl

      rsUnitWindowGetSavedOrderSortScores ; 8B/CAB4

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type $26: scores are the order rlUnitWindowSaveListOrder saved.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CABE
        stx wR14
        lda aUnitWindowDeploymentSlots,x
        beq _CAE4
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitGenerationID
        dec a
        tax
        lda aUnitWindowSavedOrder[0],x
        and #$00FF
        ldx wR14
        sta aUnitWindowSortScores,x
        ldx wR14
        inc x
        inc x
        cpx wR15
        bne _CABE

        _CAE4
        rts

        .databank 0

        ; 8B/CAE5

    .endsection UnitWindowGetSavedOrderSortScoresSection


    .section UnitWindowLevelSortScoresSection

      .al
      .xl

      rsUnitWindowGetLevelSortScores ; 8B/CAE5

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 2: sorts by experience first, then scores by level, so units of the same level stay in experience order.

        lda #UNIT_WINDOW_SORT_EXPERIENCE
        sta wUnitWindowSortType
        jsr rsUnitWindowGetStatSortScores
        lda wUnitWindowSortDirection
        bne _CAFB
        jsl rlUnitWindowSetSortDescending
        bra _CAFF


        _CAFB
        jsl rlUnitWindowSetSortAscending

        _CAFF
        lda #UNIT_WINDOW_SORT_LEVEL
        sta wUnitWindowSortType
        jsr rsUnitWindowGetStatSortScores
        rts

        .databank 0

        ; 8B/CB0A

      rsUnitWindowGetStatSortScores ; 8B/CB0A

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort types that score by one stat: each unit's score is what rlUnitWindowGetSortStat returns.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CB14
        lda aUnitWindowDeploymentSlots,x
        beq _CB2D
        sta wSelectedUnitDataRAMPointer,b
        phx
        jsl rlUnitWindowGetSortStat
        plx
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CB14

        _CB2D
        rts

        .databank 0

        ; 8B/CB2E

      rlUnitWindowGetSortStat ; 8B/CB2E

        .al
        .xl
        .autsiz
        .databank ?

        ; Jumps to wUnitWindowSortType's getter in aUnitWindowSortStatGetters for the selected unit.

        lda wUnitWindowSortType
        sta wR0
        asl a
        clc
        adc wR0
        tax
        lda aUnitWindowSortStatGetters+1,x
        sta lR18+1
        lda aUnitWindowSortStatGetters,x
        sta lR18
        jml [lR18]

        .databank 0

      aUnitWindowSortStatGetters ; 8B/CB48

        ; One long pointer per sort type (wUnitWindowSortType) for the types
        ; whose score is one getter's value for the unit; $000000 for the rest.
        .long $000000
        .long $000000
        .long rlGetSelectedUnitLevel
        .long rlGetSelectedUnitExperience
        .long rlGetSelectedUnitCurrentHP
        .long rlGetSelectedUnitMaxHP
        .long $000000
        .long $000000
        .long rlGetSelectedUnitFirstWeaponHit
        .long $000000
        .long rlGetSelectedUnitTotalStrength
        .long rlGetSelectedUnitTotalMagic
        .long rlGetSelectedUnitTotalSkill
        .long rlGetSelectedUnitTotalSpeed
        .long rlGetSelectedUnitLuck
        .long rlGetSelectedUnitTotalDefense
        .long rlGetSelectedUnitTotalResistance
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long rlGetSelectedUnitMoney
        .long rlGetSelectedUnitStatus
        .long rlGetSelectedUnitTotalMovement
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long $000000
        .long rlGetSelectedUnitArenaLevel
        .long $000000

        ; 8B/CBBA

    .endsection UnitWindowLevelSortScoresSection


    .section UnitWindowSortScoreGettersSection

      .al
      .xl

      rsUnitWindowGetWeaponSortScores ; 8B/CBBA

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 6: each unit's score is its equipped weapon's entry in aItemTypeSortRanks (bank $89), or $75 with no weapon.

        phb
        php
        phk
        plb
        .databank $8B
        sep #$20
        lda #$89
        pha
        plb
        .databank $89
        rep #$20
        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CBD0
        lda aUnitWindowDeploymentSlots,x
        beq _CBF5
        sta wSelectedUnitDataRAMPointer,b
        jsl rlUnitWindowGetEquippedWeaponID
        bcc _CBE4
        lda #$0075
        bra _CBEB


        _CBE4
        tay
        lda <>aItemTypeSortRanks,b,y
        and #$00FF

        _CBEB
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CBD0

        _CBF5
        plp
        plb
        .databank $89
        rts

        .databank 0

        ; 8B/CBF8

      rsUnitWindowGetWeaponRankSortScores ; 8B/CBF8

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort types 25-34: the score is the weapon rank of type (sort type - 25), negated so better ranks sort first.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        lda wUnitWindowSortType
        sec
        sbc #UNIT_WINDOW_SORT_WEAPON_RANK
        sta wR14
        ldx #$0000

        _CC0C
        lda aUnitWindowDeploymentSlots,x
        beq _CC30
        sta wSelectedUnitDataRAMPointer,b
        lda wR14
        jsl rlGetSelectedUnitWeaponRank
        php
        inc a
        inc a
        eor #$FFFF
        inc a
        plp
        adc #$0000
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CC0C

        _CC30
        rts

        .databank 0

        ; 8B/CC31

      rsUnitWindowGetClassSortScores ; 8B/CC31

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 1: the score is the negated class ID + 1, so classes sort in ID order.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CC3B
        lda aUnitWindowDeploymentSlots,x
        beq _CC57
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitClassID
        inc a
        eor #$FFFF
        inc a
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CC3B

        _CC57
        rts

        .databank 0

        ; 8B/CC58

      rsUnitWindowGetSkillsSortScores ; 8B/CC58

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 35: the score is how many of the unit's skills have an icon in aUnitWindowSkillIconTiles.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CC62
        lda aUnitWindowDeploymentSlots,x
        beq _CCA8
        sta wSelectedUnitDataRAMPointer,b
        jsl rlCollectSelectedUnitIconSkills
        lda $7E2000
        beq _CC9E
        phx
        lda #$0000
        sta wR13
        sta wR14

        _CC7D
        tax
        lda $7E2002,x
        and #$00FF
        beq _CC92
        txa
        asl a
        tax
        lda aUnitWindowSkillIconTiles,x
        beq _CC92
        inc wR14

        _CC92
        inc wR13
        lda wR13
        cmp #$001F
        bne _CC7D
        lda wR14
        plx

        _CC9E
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CC62

        _CCA8
        rts

        .databank 0

        ; 8B/CCA9

      rsUnitWindowGetMightSortScores ; 8B/CCA9

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 7: the score is the battle might of the unit's first weapon.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CCB3
        lda aUnitWindowDeploymentSlots,x
        beq _CCD0
        sta wSelectedUnitDataRAMPointer,b
        lda #$0000
        sta wRoutineVariable1,b
        jsl rlGetFirstWeaponBattleMight
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CCB3

        _CCD0
        rts

        .databank 0

        ; 8B/CCD1

      rsUnitWindowGetAvoidSortScores ; 8B/CCD1

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 9: the score is the unit's battle avoid + $80, keeping it positive.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CCDB
        lda aUnitWindowDeploymentSlots,x
        beq _CCF9
        sta wSelectedUnitDataRAMPointer,b
        lda #$FFFF
        jsl rlGetSelectedUnitFirstWeaponAvoid
        clc
        adc #$0080
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CCDB

        _CCF9
        rts

        .databank 0

        ; 8B/CCFA

      rsUnitWindowGetTalkTargetSortScores ; 8B/CCFA

        .al
        .xl
        .autsiz
        .databank ?

        ; Sort type 37: the score is the negated character ID of the unit's living talk target.

        lda wUnitWindowMaxRows
        asl a
        sta wR15
        ldx #$0000

        _CD04
        lda aUnitWindowDeploymentSlots,x
        beq _CD1F
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitLivingTalkTarget
        eor #$FFFF
        inc a
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx wR15
        bne _CD04

        _CD1F
        rts

        .databank 0

        ; 8B/CD20

    .endsection UnitWindowSortScoreGettersSection


    .section UnitWindowSwapSortSlotsSection

      .al
      .xl

      rsUnitWindowSwapSortSlots ; 8B/CD20

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowSwapSortSlots (FE4's version handles two lists).

        sta wR0
        cpx wR0
        bpl _CD29
        tay
        txa
        tyx

        _CD29
        sta wR3
        stx wR4
        asl a
        sta wR1
        txa
        asl a
        sta wR2
        ldx wR2
        lda aUnitWindowDeploymentSlots,x
        sta wR0

        _CD3C
        lda aUnitWindowDeploymentSlots-2,x
        sta aUnitWindowDeploymentSlots,x
        dec x
        dec x
        cpx wR1
        bne _CD3C
        lda wR0
        sta aUnitWindowDeploymentSlots,x
        ldx wR2
        lda aUnitWindowSpriteSlots,x
        sta wR0

        _CD58
        lda aUnitWindowSpriteSlots-2,x
        sta aUnitWindowSpriteSlots,x
        dec x
        dec x
        cpx wR1
        bne _CD58
        lda wR0
        sta aUnitWindowSpriteSlots,x
        ldx wR2
        lda aUnitWindowSortScores,x
        sta wR0

        _CD74
        lda wUnitWindowCurrentItemIconSlot,x
        sta aUnitWindowSortScores,x
        dec x
        dec x
        cpx wR1
        bne _CD74
        lda wR0
        sta aUnitWindowSortScores,x
        rts

        .databank 0

        ; 8B/CD89

    .endsection UnitWindowSwapSortSlotsSection


    .section UnitWindowSaveListOrderSection

      .al
      .xl

      rlUnitWindowSaveListOrder ; 8B/CE29

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Saves each listed unit's place, negated, at aUnitWindowSavedOrder by generation ID, so the list can reopen in the same order. FE5: 90/DF80.

        lda wSelectedUnitDataRAMPointer,b
        sta wR1
        sep #$20
        lda #$00
        ldx #$0017

        _CE35
        sta aUnitWindowSavedOrder[0],x
        dec x
        bne _CE35
        rep #$20
        lda #$0001

        _CE41
        sta wR0
        dec a
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        beq _CE6B
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitGenerationID
        dec a
        tax
        lda wR0
        eor #$FFFF
        inc a
        sep #$20
        sta aUnitWindowSavedOrder[0],x
        rep #$20
        lda wR0
        inc a
        cmp #$0019
        bne _CE41

        _CE6B
        lda wR1
        sta wSelectedUnitDataRAMPointer,b
        rtl

        .databank 0

        ; 8B/CE71

    .endsection UnitWindowSaveListOrderSection


    .section ResetUnitWindowSettingsSection

      .al
      .xl

      rlResetUnitWindowSettings ; 8B/CE71

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears the saved page, sort, list order and saved order. Run for a new game and when units are reset for a chapter.

        phb
        php
        phk
        plb
        .databank $8B
        lda #$0000
        sta wUnitWindowPage
        sta wUnitWindowSortType
        sta wUnitWindowSortDirection
        sta wItemWindowSortMode
        sep #$20
        lda #$00
        ldx #$0017

        _CE8F
        sta aUnitJoinOrder[0],x
        dec x
        bpl _CE8F
        lda #$00
        ldx #$0017

        _CE9B
        sta aUnitWindowSavedOrder[0],x
        dec x
        bne _CE9B
        lda #$00
        sta bUnitWindowHasSavedOrder
        rep #$20
        plp
        plb
        .databank $8B
        rtl

        .databank 0

        ; 8B/CEAD

      rlUnitWindowClearSavedListOrder ; 8B/CEAD

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears the order rlUnitWindowSaveListOrder saved. Run after loading a save.

        phb
        php
        phk
        plb
        .databank $8B
        sep #$20
        lda #$00
        sta bUnitWindowHasSavedOrder
        lda #$00
        ldx #$0017

        _CEBE
        sta aUnitWindowSavedOrder[0],x
        dec x
        bne _CEBE
        rep #$20
        plp
        plb
        .databank $8B
        rtl

        .databank 0

        ; 8B/CECA

    .endsection ResetUnitWindowSettingsSection
