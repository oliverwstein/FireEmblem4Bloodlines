; The battle forecast: the target's and the attacker's windows while a target is chosen.


    .section BattleForecastTargetTilemapDataSection

      .al
      .xl

      aBattleForecastTargetTilemapData ; 85/8D62
        .byte $0A, $13, $88, $83, $7E, $00, $4A, $C5, $7F

      aBattleForecastTargetData ; 85/8D6B
        .long $000000
        .long $000000
        .long aBattleForecastTargetTilemapData
        .byte $00, $02, $01

      procBattleForecastTarget ; 85/8D77
        .structProcInfo "PW", rlProcBattleForecastTargetInit, rlProcBattleForecastTargetFirstCycle, aProcDialogueBoxCode
        .long aBattleForecastTargetData
        .byte $00

    .endsection BattleForecastTargetTilemapDataSection


    .section ProcBattleForecastTargetInitSection

      .al
      .xl

      rlProcBattleForecastTargetInit ; 85/8D83

        ; Found through fe4.cdl.
        .al
        .xl
        .autsiz
        .databank ?

        ; Shows the target's side of the forecast: aActionStructUnit2. For a staff (wMapActionTargetType 1) the window is shorter.

        jsl rlInitMapMenuProc
        lda #<>aActionStructUnit2
        sta aProcSystem.aBody4,b,x
        lda #$0000
        sta aProcSystem.aBody5,b,x
        sta aProcSystem.aBody6,b,x      ; sprite flags (rsBattleForecastSetSpriteFlags)
        lda wMapActionTargetType,b
        cmp #MAP_ACTION_STAFF
        bne _8DA2
        jsr rsIsStatusStaff
        bcc +
        lda #$0F0A
        bra ++
        +
        lda #$0D0A
        +
        jsl rlSetMapMenuTilemapArea

        _8DA2
        jsl rlSetMapMenuTextColors
        jsl rlHideMapMenuLayers
        rtl

        .databank 0

        ; 85/8DAB

      rlProcBattleForecastTargetFirstCycle ; 85/8DAB

        ; Found through fe4.cdl.
        .al
        .xl
        .autsiz
        .databank ?

        jsr rsBattleForecastCheckClose
        lda #<>rlProcBattleForecastTargetSetUp
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/8DB5

      rlProcBattleForecastTargetSetUp ; 85/8DB5

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the labels (LV, HP and the stat icons), the numbers, and places the window away from the cursor.

        lda wMapCursorState,b
        cmp #MAP_CURSOR_TO_TARGET
        bne _8DC1
        jml _8EA0


        _8DC1
        jsr rsBattleForecastCheckClose
        bcc _8DCA
        jml _8EA0


        _8DCA
        jsl rlBattleForecastLoadSprites
        jsl rlLoadMapMenuEntryPointerFromProcBody
        phx
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastLevelText)<<8
        sta lR18+1
        lda #<>aBattleForecastLevelText
        sta lR18
        ldx #$0702
        jsl rlDrawMapMenuTextLine
        lda wMapActionTargetType,b
        cmp #MAP_ACTION_STAFF
        bne _8E01
        lda #(`aBattleForecastHPText)<<8
        sta lR18+1
        lda #<>aBattleForecastHPText
        sta lR18
        ldx #$0901
        jsl rlDrawMapMenuTextLine
        bra _8E7E


        _8E01
        lda #(`aBattleForecastHPText)<<8
        sta lR18+1
        lda #<>aBattleForecastHPText
        sta lR18
        ldx #$0901
        jsl rlDrawMapMenuTextLine
        lda #(`aBattleForecastDmgLabelText)<<8
        sta lR18+1
        lda #<>aBattleForecastDmgLabelText
        sta lR18
        ldx #$0B01
        lda #$0000
        jsl rlBattleForecastDrawLabel
        lda #(`aBattleForecastHitLabelText)<<8
        sta lR18+1
        lda #<>aBattleForecastHitLabelText
        sta lR18
        ldx #$0D01
        lda #$0001
        jsl rlBattleForecastDrawLabel
        lda #(`aBattleForecastCritLabelText)<<8
        sta lR18+1
        lda #<>aBattleForecastCritLabelText
        sta lR18
        ldx #$0F01
        lda #$0002
        jsl rlBattleForecastDrawLabel
        bra _8E7E

        _8E7E
        plx
        jsl rlBattleForecastDrawTarget
        jsl rlBattleForecastAvoidCursor
        bcc _8E92
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        bra _8E96


        _8E92
        jsl rlDrawMapMenu

        _8E96
        jsl rlShowMapMenuLayers
        lda #<>rlProcBattleForecastTargetCycle
        sta aProcSystem.aHeaderOnCycle,b,x

        _8EA0
        rtl

        .databank 0

        ; 85/8EA1

    .endsection ProcBattleForecastTargetInitSection


    .section BattleForecastLevelTextSection

      .al
      .xl

      aBattleForecastLevelText ; 85/8EA1

        .enc "SJIS"
        .text strBattleForecastLevelText
        .word $0000
        .enc "none"

      aBattleForecastHPText ; 85/8EA7

        .enc "SJIS"
        .text strBattleForecastHPText
        .word $0000
        .enc "none"


      aBattleForecastLabel0TopTiles ; 85/8EAD
        .byte $44, $45, $46, $00

      aBattleForecastLabel0BottomTiles ; 85/8EB1
        .byte $54, $55, $56, $00

      aBattleForecastLabel1TopTiles ; 85/8EB5
        .byte $47, $48, $49, $00

      aBattleForecastLabel1BottomTiles ; 85/8EB9
        .byte $57, $58, $59, $00

      aBattleForecastLabel2TopTiles ; 85/8EBD
        .byte $4A, $4B, $4C, $00

      aBattleForecastLabel2BottomTiles ; 85/8EC1
        .byte $5A, $5B, $5C, $00

    .endsection BattleForecastLevelTextSection


    .section ProcBattleForecastTargetCycleSection

      .al
      .xl

      rlProcBattleForecastTargetCycle ; 85/8EC5

        .al
        .xl
        .autsiz
        .databank ?

        ; Bit 0 of the proc's bitfield: redraw the numbers (the target changed); bit 1: close.

        lda wMapCursorState,b
        cmp #MAP_CURSOR_TO_TARGET
        beq _8ED3
        jsl rlShowMapMenuLayers
        bra _8ED7


        _8ED3
        jsl rlHideMapMenuLayers

        _8ED7
        lda aProcSystem.aHeaderBitfield,b,x
        bit #$0002
        bne _8F03
        bit #$0001
        beq _8F0F
        and #$FFFE
        sta aProcSystem.aHeaderBitfield,b,x
        jsl rlBattleForecastDrawTarget
        jsl rlBattleForecastAvoidCursor
        bcc _8EFD
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        bra _8F0F


        _8EFD
        jsl rlDrawMapMenuBG3
        bra _8F0F


        _8F03
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc
        jsl rlRestoreMapMenuTextColors
        rtl

        _8F0F
        lda #$0000
        jsl rlBattleForecastPushSprites
        rtl

        .databank 0

        ; 85/8F10

    .endsection ProcBattleForecastTargetCycleSection


    .section BattleForecastCheckCloseSection

      .al
      .xl

      rsBattleForecastCheckClose ; 85/8F10

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Bit 1 of the proc's bitfield: closes the window, frees the proc and puts back the text colours; carry set.

        lda aProcSystem.aHeaderBitfield,b,x
        bit #$0002
        beq _8F26
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc
        jsl rlRestoreMapMenuTextColors
        sec
        rts


        _8F26
        clc
        rts

        .databank 0

        ; 85/8F28

    .endsection BattleForecastCheckCloseSection


    .section BattleForecastAvoidCursorSection

      .al
      .xl

      rlBattleForecastAvoidCursor ; 85/8F28

        .al
        .xl
        .autsiz
        .databank ?

        ; Carry set and A = a new position (column 2 or $12) when the window should change sides to stay away from the cursor; aBody5 remembers the side.

        lda wCursorXOffset,b
        cmp #$0080
        bcc _8F47
        lda aProcSystem.aBody5,b,x
        beq _8F5F
        lda #$0000
        sta aProcSystem.aBody5,b,x
        jsl rlGetMapMenuPosition
        and #$FF00
        ora #$0002
        bra _8F5C


        _8F47
        lda aProcSystem.aBody5,b,x
        bne _8F5F
        lda #$0001
        sta aProcSystem.aBody5,b,x
        jsl rlGetMapMenuPosition
        and #$FF00
        ora #$000E

        _8F5C
        sec
        bra _8F60


        _8F5F
        clc

        _8F60
        rtl

        .databank 0

        ; 85/8F61

      rlBattleForecastDrawTarget ; 85/8F61

        .al
        .xl
        .autsiz
        .databank ?

        ; Name, class, weapon and level; then HP over max HP for a staff, or HP, might ("−−" from $FF), defense and adjusted hit (the "100" glyph at 100).

        phb
        php
        phk
        plb
        .databank $85
        phx
        phy
        jsl rlLoadMapMenuEntryPointerFromProcBody
        ldy aProcSystem.aBody4,b,x
        sep #$20
        lda #$7E
        pha
        rep #$20
        plb
        .databank $7E
        lda $0006,b,y
        sta wSelectedUnitDataRAMPointer,b
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastBlankText)<<8
        sta lR18+1
        lda #<>aBattleForecastBlankText
        sta lR18
        ldx #$0101
        jsl rlDrawMapMenuTextLine
        lda #(`aBattleForecastBlankText)<<8
        sta lR18+1
        lda #<>aBattleForecastBlankText
        sta lR18
        ldx #$0301
        jsl rlDrawMapMenuTextLine
        lda #(`aBattleForecastBlankText)<<8
        sta lR18+1
        lda #<>aBattleForecastBlankText
        sta lR18
        ldx #$0501
        jsl rlDrawMapMenuTextLine
        ldx #$0101
        .if LANG == "jpn"
          jsl rlDrawSelectedUnitNameInMapMenu
        .else
          jsl rlVWFDrawForecastName           ; engine/localization; same size
        .endif
        ldx #$0301
        .if LANG == "jpn"
          jsl rlDrawSelectedUnitClassInMapMenu
        .else
          jsl rlVWFDrawForecastClass          ; engine/localization; same size
        .endif
        lda $0028,b,y
        jsl rlGetItemDataROMPointer
        ldx #$0501
        .if LANG == "jpn"
          jsl rlDrawItemNameInMapMenu
        .else
          jsl rlVWFDrawForecastItem           ; engine/localization; same size
        .endif
        lda #$24F0
        sta aCurrentTilemapInfo,b
        jsl rlGetSelectedUnitLevel
        ldx #$0706
        jsl rlDrawMapMenuNumber
        lda wMapActionTargetType,b
        cmp #MAP_ACTION_STAFF
        beq +
        jml _9017
        +
        lda $0010,b,y
        ldx #$0904
        jsl rlDrawMapMenuNumber
        lda $0012,b,y
        ldx #$0907
        jsl rlDrawMapMenuNumber
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastSlashText)<<8
        sta lR18+1
        lda #<>aBattleForecastSlashText
        sta lR18
        ldx #$0906
        jsl rlDrawMapMenuTextLine
        jsr rsIsStatusStaff
        bcs +
        jml _9073
        +
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastBlankText)<<8
        sta lR18+1
        lda #<>aBattleForecastBlankText
        sta lR18
        ldx #$0B01
        jsl rlDrawMapMenuTextLine
        lda wSelectedUnitDataRAMPointer,b
        pha
        lda aActionStructUnit2.UnitRAMPointer
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitTotalResistance
        sta wR0
        lda aActionStructUnit1.UnitRAMPointer
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitTotalMagic
        cmp wR0
        beq _StatusImmune
        bcc _StatusImmune
        pla
        sta wSelectedUnitDataRAMPointer,b
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastStatusHitText)<<8
        sta lR18+1
        lda #<>aBattleForecastStatusHitText
        sta lR18
        bra _DrawStatusText

        _StatusImmune
        pla
        sta wSelectedUnitDataRAMPointer,b
        lda #$2400
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastImmuneText)<<8
        sta lR18+1
        lda #<>aBattleForecastImmuneText
        sta lR18

        _DrawStatusText
        ldx #$0B02
        .if LANG == "jpn"
          jsl rlDrawMapMenuTextLine
        .else
          jsl rlVWFDrawForecastStatus
        .endif
        bra _9073


        _9017
        jsl rlBattleForecastDrawTargetCombatStats
        bra _9073

        _9073
        ply
        plx
        plp
        plb
        .databank $7E
        rtl

        .databank 0

        ; 85/9078

    .endsection BattleForecastAvoidCursorSection


    .section BattleForecastSlashTextSection

      .al
      .xl

      aBattleForecastSlashText ; 85/9078

        .enc "SJIS"
        .text strBattleForecastSlashText
        .word $0000
        .enc "none"

      aBattleForecastDashText ; 85/907C

        .enc "SJIS"
        .text strBattleForecastDashText
        .word $0000
        .enc "none"

      aBattleForecastBlankText ; 85/9080

        .enc "SJIS"
        .text strBattleForecastBlankText
        .word $0000
        .enc "none"

      aBattleForecastDoubleDashText ; 85/9092

        .enc "SJIS"
        .text strBattleForecastDoubleDashText
        .word $0000
        .enc "none"

      aBattleForecastImmuneText

        .enc "SJIS"
        .text strBattleForecastImmuneText
        .word $0000
        .enc "none"

      aBattleForecastStatusHitText

        .enc "SJIS"
        .text strBattleForecastStatusHitText
        .word $0000
        .enc "none"


      rsIsStatusStaff

        .al
        .xl
        .autsiz
        .databank ?

        ; Carry set if aActionStructUnit1's staff is Silence ($0C), Sleep ($0D), or Berserk ($0E).

        lda wCurrentItemDataROMPointer,b
        pha
        lda aActionStructUnit1.WeaponID
        jsl rlGetItemDataROMPointer
        jsl rlGetItemStaffEffect
        cmp #$000C
        bcc _NotStatusStaff
        cmp #$000F
        bcs _NotStatusStaff
        pla
        sta wCurrentItemDataROMPointer,b
        sec
        rts

        _NotStatusStaff
        pla
        sta wCurrentItemDataROMPointer,b
        clc
        rts


      aBattleForecastAttackerTilemapData ; 85/9098
        .byte $04, $0A, $88, $83, $7E, $00, $4A, $C9, $7F

      aBattleForecastAttackerData ; 85/90A1
        .long $000000
        .long $000000
        .long aBattleForecastAttackerTilemapData
        .byte $01, $0A, $09

      procBattleForecastAttacker ; 85/90AD
        .structProcInfo "PW", rlProcBattleForecastAttackerInit, rlProcBattleForecastAttackerFirstCycle, aProcBattleForecastAttackerCode
        .long aBattleForecastAttackerData
        .byte $00

    .endsection BattleForecastSlashTextSection


    .section ProcBattleForecastAttackerInitSection

      .al
      .xl

      rlProcBattleForecastAttackerInit ; 85/90B9

        ; Found through fe4.cdl.
        .al
        .xl
        .autsiz
        .databank ?

        ; The attacker's side of the forecast: aActionStructUnit1's HP, might, defense and adjusted hit.

        jsl rlInitMapMenuProc
        lda #$0000
        sta aProcSystem.aBody5,b,x
        sta aProcSystem.aBody6,b,x      ; sprite flags (rsBattleForecastSetSpriteFlags)
        jsl rlHideMapMenuLayers
        rtl

        .databank 0

        ; 85/90C8

      rlProcBattleForecastAttackerFirstCycle ; 85/90C8

        ; Found through fe4.cdl.
        .al
        .xl
        .autsiz
        .databank ?

        jsr rsBattleForecastCheckClose
        lda #<>rlProcBattleForecastAttackerSetUp
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/90D2

      rlProcBattleForecastAttackerSetUp ; 85/90D2

        .al
        .xl
        .autsiz
        .databank ?

        lda wMapCursorState,b
        cmp #MAP_CURSOR_TO_TARGET
        beq _9107
        jsr rsBattleForecastCheckClose
        bcs _9107
        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsr rsBattleForecastDrawAttacker
        jsl rlBattleForecastAvoidCursor
        bcc _90F9
        clc
        adc #$0008
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        bra _90FD


        _90F9
        jsl rlDrawMapMenu

        _90FD
        jsl rlShowMapMenuLayers
        lda #<>rlProcBattleForecastAttackerCycle
        sta aProcSystem.aHeaderOnCycle,b,x

        _9107
        rtl

        .databank 0

        ; 85/9108

    .endsection ProcBattleForecastAttackerInitSection


    .section ProcBattleForecastAttackerCycleSection

      .al
      .xl

      rlProcBattleForecastAttackerCycle ; 85/9108

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlLoadMapMenuEntryPointerFromProcBody
        lda aProcSystem.aHeaderBitfield,b,x
        bit #$0002
        bne _914F
        lda aProcSystem.aHeaderBitfield,b,x
        bit #$0001
        bne _9121
        bit #$0008
        bne _9157

        _9121
        and #$FFFB
        ora #$0008
        sta aProcSystem.aHeaderBitfield,b,x
        jsr rsBattleForecastDrawAttacker
        lda aProcSystem.aHeaderBitfield,b,x
        and #$FFFE
        sta aProcSystem.aHeaderBitfield,b,x
        jsl rlBattleForecastAvoidCursor
        bcc _9149
        clc
        adc #$0008
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        bra _9157


        _9149
        jsl rlDrawMapMenu
        bra _9157


        _914F
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc
        rtl

        _9157
        lda #$0001
        jsl rlBattleForecastPushSprites
        rtl

        .databank 0

        ; 85/9158

      aProcBattleForecastAttackerCode ; 85/9158

        PROC_HALT

    .endsection ProcBattleForecastAttackerCycleSection


    .section BattleForecastDrawAttackerSection

      .al
      .xl

      rsBattleForecastDrawAttacker ; 85/915A

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $85
        phy
        phx
        jsl rlLoadMapMenuEntryPointerFromProcBody
        ldy #<>aActionStructUnit1
        sep #$20
        lda #$7E
        pha
        rep #$20
        plb
        .databank $7E
        lda #$24F0
        sta aCurrentTilemapInfo,b
        jsl rlBattleForecastDrawAttackerCombatStats
        plx
        ply
        plp
        plb
        .databank $7E
        rts

        .databank 0

        ; 85/91B2

      rlShowBattleForecast ; 85/91B2

        .al
        .xl
        .autsiz
        .databank ?

        ; Unless wMapActionTargetType is 2-4: computes the battle stats and opens or refreshes the target's window, and the attacker's unless it is a staff (type 1).

        phb
        php
        phk
        plb
        .databank $85
        phx
        lda wMapActionTargetType,b
        cmp #MAP_ACTION_HELP
        beq _9219
        cmp #MAP_ACTION_GIVE_GOLD
        beq _9219
        cmp #MAP_ACTION_TALK
        beq _9219
        jsl rlActionStructGetBattleStats
        lda #(`procBattleForecastTarget)<<8
        sta lR44+1
        lda #<>procBattleForecastTarget
        sta lR44
        jsl rlProcEngineFindProc
        bcs _91E6
        lda #$0005
        jsl rlProcEngineCreateProcByIndex
        bra _91EF


        _91E6
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0001
        sta aProcSystem.aHeaderBitfield,b,x

        _91EF
        lda wMapActionTargetType,b
        cmp #MAP_ACTION_STAFF
        beq _9219
        lda #(`procBattleForecastAttacker)<<8
        sta lR44+1
        lda #<>procBattleForecastAttacker
        sta lR44
        jsl rlProcEngineFindProc
        bcs _9210
        lda #$0004
        jsl rlProcEngineCreateProcByIndex
        bra _9219


        _9210
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0001
        sta aProcSystem.aHeaderBitfield,b,x

        _9219
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 85/921D

      rlCloseBattleForecast ; 85/921D

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets bit 1 (close) in both forecast procs and runs them once.

        phb
        php
        phk
        plb
        .databank $85
        phx
        lda wR0
        pha
        lda wR1
        pha
        lda #(`procBattleForecastTarget)<<8
        sta lR44+1
        lda #<>procBattleForecastTarget
        sta lR44
        jsl rlProcEngineFindProc
        bcc _9262
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0002
        sta aProcSystem.aHeaderBitfield,b,x
        jsl rlProcBattleForecastTargetCycle
        lda #(`procBattleForecastAttacker)<<8
        sta lR44+1
        lda #<>procBattleForecastAttacker
        sta lR44
        jsl rlProcEngineFindProc
        bcc _9262
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0002
        sta aProcSystem.aHeaderBitfield,b,x
        jsl rlProcBattleForecastAttackerCycle

        _9262
        pla
        sta wR1
        pla
        sta wR0
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 85/926C

    .endsection BattleForecastDrawAttackerSection


    .section BattleForecastHelpersSection

      .al
      .xl

      aBattleForecastShortBlankText
        .enc "SJIS"
        .text strBattleForecastShortBlankText
        .word $0000
        .enc "none"

      aBattleForecastTripleSpaceText
        .enc "SJIS"
        .text strBattleForecastTripleSpaceText
        .word $0000
        .enc "none"

      aBattleForecastQuadSpaceText
        .enc "SJIS"
        .text strBattleForecastQuadSpaceText
        .word $0000
        .enc "none"

      aBattleForecastDmgLabelText
        .enc "SJIS"
        .text strBattleForecastDmgLabel
        .word $0000
        .enc "none"

      aBattleForecastHitLabelText
        .enc "SJIS"
        .text strBattleForecastHitLabel
        .word $0000
        .enc "none"

      aBattleForecastCritLabelText
        .enc "SJIS"
        .text strBattleForecastCritLabel
        .word $0000
        .enc "none"

      aBattleForecastTimes2Text
        .enc "SJIS"
        .text strBattleForecastTimes2
        .word $0000
        .enc "none"

      aBattleForecastTimes4Text
        .enc "SJIS"
        .text strBattleForecastTimes4
        .word $0000
        .enc "none"

      aBattleForecastWTAdvText
        .enc "SJIS"
        .text strBattleForecastWTAdv
        .word $0000
        .enc "none"

      aBattleForecastWTDisText
        .enc "SJIS"
        .text strBattleForecastWTDis
        .word $0000
        .enc "none"

      aBattleForecastEffText
        .enc "SJIS"
        .text strBattleForecastEff
        .word $0000
        .enc "none"

      aBattleForecastWTAdvEffText
        .enc "SJIS"
        .text strBattleForecastWTAdvEff
        .word $0000
        .enc "none"

      aBattleForecastWTDisEffText
        .enc "SJIS"
        .text strBattleForecastWTDisEff
        .word $0000
        .enc "none"

      rlBattleForecastDrawLabel

        .al
        .xl
        .autsiz
        .databank ?

        .if LANG == "jpn"
          jsl rlDrawMapMenuTextLine
        .else
          jsl rlVWFDrawForecastLabel
        .endif
        rtl

      rlBattleForecastDrawTargetCombatStats

        .al
        .xl
        .autsiz
        .databank $7E

        ; Y = aActionStructUnit2 (Target)
        ldx #<>aActionStructUnit1
        lda #$0000
        jsr rsBattleForecastDrawCombatSide
        rtl

      rlBattleForecastDrawAttackerCombatStats

        .al
        .xl
        .autsiz
        .databank $7E

        ; Y = aActionStructUnit1 (Attacker)
        ldx #<>aActionStructUnit2
        lda #$0001
        jsr rsBattleForecastDrawCombatSide
        rtl

      rsBattleForecastDrawCombatSide

        .al
        .xl
        .autsiz
        .databank $7E

        ; In: Y = unit action struct, X = opponent action struct, A = side (0 Target, 1 Attacker)
        ; Preserves Y, DB=$7E, wSelectedUnitDataRAMPointer, wCurrentItemDataROMPointer.

        pha                             ; stack: side
        phx                             ; stack: side, opp
        phy                             ; stack: side, opp, unit
        lda wSelectedUnitDataRAMPointer,b
        pha
        lda wCurrentItemDataROMPointer,b
        pha
        ; Stack layout:
        ;   1,s: saved wCurrentItemDataROMPointer
        ;   3,s: saved wSelectedUnitDataRAMPointer
        ;   5,s: unit (Y)
        ;   7,s: opp (X)
        ;   9,s: side (0 Target, 1 Attacker)

        ; --- Sprites: clear this side's flags, copy its weapon's icon ---
        ldx aProcSystem.wOffset,b
        stz aProcSystem.aBody6,b,x
        lda 9,s
        asl a
        clc
        adc #$0060                      ; icon tiles $60 (target), $62 (attacker)
        tax
        lda 5,s
        tay
        lda structActionStructEntry.WeaponID,b,y
        bmi +
        jsl rlCopyItemIcon
        lda #BattleForecastSpriteWeapon
        jsr rsBattleForecastSetSpriteFlags
        lda 9,s
        beq +                           ; the attacker's side only
        lda wMapActionTargetType,b
        cmp #MAP_ACTION_BATTLE
        bne +
        jsl rlMapCanCycleTargetWeapon
        bcc +
        lda #BattleForecastSpriteCycle
        jsr rsBattleForecastSetSpriteFlags
        +

        ; --- Clear stat & text rows ---
        lda 9,s
        bne _ClearAttacker

        ; Clear Target cols 4..7 on rows $0B, $0D, $0F and cols 1..6 on rows $11, $13, $15
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastQuadSpaceText)<<8
        sta lR18+1
        lda #<>aBattleForecastQuadSpaceText
        sta lR18
        ldx #$0B04
        jsl rlDrawMapMenuTextLine
        ldx #$0D04
        jsl rlDrawMapMenuTextLine
        ldx #$0F04
        jsl rlDrawMapMenuTextLine

        bra _DrawHP

        _ClearAttacker
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastTripleSpaceText)<<8
        sta lR18+1
        lda #<>aBattleForecastTripleSpaceText
        sta lR18
        ldx #$0300
        jsl rlDrawMapMenuTextLine
        ldx #$0500
        jsl rlDrawMapMenuTextLine
        ldx #$0700
        jsl rlDrawMapMenuTextLine

        _DrawHP
        lda #$24F0
        sta aCurrentTilemapInfo,b
        ldx #$0905
        lda 9,s
        beq +
        ldx #$0101
        +
        lda 5,s
        tay
        lda structActionStructEntry.CurrentHP,b,y
        jsl rlDrawMapMenuNumber

        ; --- Check if unit can attack ---
        lda 5,s
        tay
        lda structActionStructEntry.BattleMight,b,y
        cmp #$00FF
        bcs _CannotAttack
        lda structActionStructEntry.WeaponInventorySlot,b,y
        beq _CannotAttack
        lda structActionStructEntry.WeaponID,b,y
        bmi _CannotAttack
        bra _CanAttack

        _CannotAttack
        lda #$2400
        sta aCurrentTilemapInfo,b
        lda #(`aBattleForecastDoubleDashText)<<8
        sta lR18+1
        lda #<>aBattleForecastDoubleDashText
        sta lR18
        lda 9,s
        bne +
        ldx #$0B05
        jsl rlDrawMapMenuTextLine
        ldx #$0D05
        jsl rlDrawMapMenuTextLine
        ldx #$0F05
        jsl rlDrawMapMenuTextLine
        jmp _DrawTagAndSkills
        +
        ldx #$0301
        jsl rlDrawMapMenuTextLine
        ldx #$0501
        jsl rlDrawMapMenuTextLine
        ldx #$0701
        jsl rlDrawMapMenuTextLine
        jmp _DrawTagAndSkills

        _CanAttack
        ; --- Net Damage = max(1, Unit.BattleMight - Opp.BattleDefense - Opp.BattleBonusAtkDef) ---
        lda #$24F0
        sta aCurrentTilemapInfo,b
        lda 5,s
        tay
        lda 7,s
        tax
        lda structActionStructEntry.BattleMight,b,y
        sec
        sbc structActionStructEntry.BattleDefense,b,x
        sec
        sbc structActionStructEntry.BattleBonusAtkDef,b,x
        cmp #$0001
        bpl +
        lda #$0001
        +
        ldx #$0B05
        pha
        lda 11,s
        beq +
        ldx #$0301
        +
        pla
        jsl rlDrawMapMenuNumber

        ; --- Strike count (1, 2, or 4 from Brave & Pursuit) ---
        lda #$0001
        pha                             ; stack+2: strikes
        lda 7,s
        tay
        lda structActionStructEntry.WeaponID,b,y
        jsl rlGetItemDataROMPointer
        jsl rlGetItemWeaponTraits
        cmp #WeaponTraitBrave
        bne +
        lda 1,s
        asl a
        sta 1,s
        +
        lda 7,s
        tay
        lda 9,s
        tax
        lda structActionStructEntry.TriggerableSkills,b,y
        bit #CombatSkillFlagPursuit
        beq +
        lda structActionStructEntry.BattleAttackSpeed,b,x
        cmp structActionStructEntry.BattleAttackSpeed,b,y
        bpl +
        lda 1,s
        asl a
        sta 1,s
        +
        pla                             ; A = strikes: 1, 2 or 4
        lsr a                           ; 0, 1 (x2) or 2 (x4)
        beq +
        jsr rsBattleForecastSetSpriteFlags
        +

        _DrawHit
        lda #$24F0
        sta aCurrentTilemapInfo,b
        lda 5,s
        tay
        lda structActionStructEntry.BattleAdjustedHit,b,y
        cmp #$0064
        beq _Hit100
        ldx #$0D05
        pha
        lda 11,s
        beq +
        ldx #$0501
        +
        pla
        jsl rlDrawMapMenuNumber
        bra _DrawCrit

        _Hit100
        ldx #$0D04
        lda 9,s
        beq +
        ldx #$0500
        +
        jsr rsDrawMapMenuNumber100

        _DrawCrit
        lda #$24F0
        sta aCurrentTilemapInfo,b
        lda 5,s
        tay
        lda 7,s
        tax
        lda structActionStructEntry.TriggerableSkills,b,x
        bit #CombatSkillFlagNihil
        beq +
        lda #$0000
        bra _GotCrit
        +
        lda structActionStructEntry.TriggerableSkills,b,y
        bit #CombatSkillFlagWrath
        beq +
        lda structActionStructEntry.MaxHP,b,y
        lsr a
        cmp structActionStructEntry.CurrentHP,b,y
        bcc +
        lda #$0064
        bra _GotCrit
        +
        lda structActionStructEntry.BattleCrit,b,y
        cmp #$0065
        bcc _GotCrit
        lda #$0064

        _GotCrit
        cmp #$0064
        beq _Crit100
        ldx #$0F05
        pha
        lda 11,s
        beq +
        ldx #$0701
        +
        pla
        jsl rlDrawMapMenuNumber
        bra _DrawTagAndSkills

        _Crit100
        ldx #$0F04
        lda 9,s
        beq +
        ldx #$0700
        +
        jsr rsDrawMapMenuNumber100

        _DrawTagAndSkills
        ; Weapon triangle, effectiveness and skills are drawn as sprites
        ; (rlBattleForecastPushSprites); here they only set this side's flags.
        ; --- Weapon Triangle & Effectiveness ---
        lda 5,s
        tay
        lda 7,s
        tax
        lda structActionStructEntry.WeaponID,b,y
        bpl +
        jmp _DrawSkills
        +
        ; Check WT (0 neutral, 1 adv, 2 dis)
        lda #$0000
        pha                             ; stack+2: wtState
        lda structActionStructEntry.WeaponID,b,x
        bmi _CheckEff
        lda structActionStructEntry.WeaponType,b,x
        xba
        ora structActionStructEntry.WeaponType,b,y
        jsl rlGetWeaponTriangleBonus
        ora #$0000
        beq _CheckEff
        bmi +
        lda #$0001
        bra ++
        +
        lda #$0002
        +
        sta 1,s

        _CheckEff
        lda #$0000
        pha                             ; stack+4: effFlag (0 or 4)
        lda 11,s                        ; opp (base 5 + 2 words = 7+4=11)
        tax
        lda structActionStructEntry.UnitRAMPointer,b,x
        beq _SelectTag
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetClassWeakness
        pha                             ; stack+6: classWeakness
        lda 11,s                        ; unit (base 5 + 3 words = 5+6=11)
        tay
        lda structActionStructEntry.WeaponID,b,y
        jsl rlGetItemDataROMPointer
        jsl rlGetItemEffectiveness
        and 1,s
        plx                             ; pop classWeakness
        cmp #$0000                      ; plx set the flags from X, not the AND
        beq _SelectTag
        lda #$0004
        sta 1,s

        _SelectTag
        pla                             ; effFlag (0 or 4)
        ora 1,s                         ; combine with wtState (0..2) -> 0..6
        plx                             ; pop wtState
        asl a
        asl a                           ; WT adv $04, WT dis $08, effective $10
        beq _DrawSkills
        jsr rsBattleForecastSetSpriteFlags

        _DrawSkills
        ; --- Triggerable Combat Skills (up to 2 rows) ---
        ; Determine canAttack (bit 0) and oppCanAttack (bit 1) and oppHasNihil (bit 2)
        lda #$0000
        pha                             ; stack+2: contextFlags
        lda 7,s
        tay
        lda structActionStructEntry.BattleMight,b,y
        cmp #$00FF
        bcs +
        lda structActionStructEntry.WeaponInventorySlot,b,y
        beq +
        lda structActionStructEntry.WeaponID,b,y
        bmi +
        lda 1,s
        ora #$0001
        sta 1,s
        +
        lda 9,s
        tax
        lda structActionStructEntry.BattleMight,b,x
        cmp #$00FF
        bcs +
        lda structActionStructEntry.WeaponInventorySlot,b,x
        beq +
        lda structActionStructEntry.WeaponID,b,x
        bmi +
        lda 1,s
        ora #$0002
        sta 1,s
        +
        lda structActionStructEntry.TriggerableSkills,b,x
        bit #CombatSkillFlagNihil
        beq +
        lda 1,s
        ora #$0004
        sta 1,s
        +
        lda #$0000
        pha                             ; stack+4: drawnCount (0..2)
        ldx #$0000                      ; table byte offset (8 bytes per entry)

        _SkillLoop
        lda @l aBattleForecastSkillTable,x
        bne +
        jmp _DoneSkills
        +
        pha
        lda 11,s                        ; unit (2 words + 1 word pushed!)
        tay
        pla
        and structActionStructEntry.TriggerableSkills,b,y
        bne +
        jmp _NextSkill
        +

        ; Check requirements byte in +2
        lda @l aBattleForecastSkillTable+2,x
        ; bit 0: needs own attack, bit 1: needs opp attack, bit 2: blocked by opp Nihil, bit 3: Target-only (Vantage)
        bit #$0001
        beq +
        lda 3,s                         ; contextFlags
        bit #$0001
        beq _NextSkill
        lda @l aBattleForecastSkillTable+2,x
        +
        bit #$0002
        beq +
        lda 3,s
        bit #$0002
        beq _NextSkill
        lda @l aBattleForecastSkillTable+2,x
        +
        bit #$0004
        beq +
        lda 3,s
        bit #$0004
        bne _NextSkill
        lda @l aBattleForecastSkillTable+2,x
        +
        bit #$0008
        beq +
        lda 13,s                        ; side (0 Target, 1 Attacker)
        bne _NextSkill
        +

        ; Copy this skill's icon to tiles $64/$66 (target) or $68/$6A (attacker)
        phx
        lda 15,s                        ; side (phx pushed 1 word: 13+2=15)
        asl a
        clc
        adc 3,s                         ; + drawnCount (1+2=3) -> slot 0..3
        asl a
        clc
        adc #$0064
        pha                             ; OBJ tile
        lda #(`g4bppSkillIcons)<<8
        sta lR18+1
        lda @l aBattleForecastSkillTable+7,x
        and #$00FF                      ; the icon's tile in g4bppSkillIcons
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc #<>g4bppSkillIcons
        sta lR18
        pla
        jsr rsBattleForecastCopyIcon
        plx

        lda 1,s                         ; drawnCount
        inc a
        sta 1,s
        cmp #$0002
        bcs _DoneSkills

        _NextSkill
        txa
        clc
        adc #$0008
        tax
        jmp _SkillLoop

        _DoneSkills
        pla                             ; pop drawnCount
        xba                             ; skill icons in bits 8-9
        jsr rsBattleForecastSetSpriteFlags
        pla                             ; pop contextFlags

        _EndCombatSide
        pla
        sta wCurrentItemDataROMPointer,b
        pla
        sta wSelectedUnitDataRAMPointer,b
        ply
        plx
        pla
        rts

      aBattleForecastSkillTable
        ; .word CombatSkillFlag, ReqFlags (1=atk, 2=oppAtk, 4=noNihil, 8=defenderOnly), .long aSkillName*,
        ; .byte icon tile in g4bppSkillIcons (as aUnitWindowSkillIconTiles) (8 bytes/entry)
        .word CombatSkillFlagVantage, $0009
        .long aSkillNameVantage
        .byte $22
        .word CombatSkillFlagWrath, $0005
        .long aSkillNameWrath
        .byte $00
        .word CombatSkillFlagPavise, $0002
        .long aSkillNameGreatShield
        .byte $06
        .word CombatSkillFlagMiracle, $0002
        .long aSkillNameMiracle
        .byte $0E
        .word CombatSkillFlagNihil, $0000
        .long aSkillNameNihil
        .byte $0C
        .word CombatSkillFlagAstra, $0005
        .long aSkillNameAstra
        .byte $26
        .word CombatSkillFlagLuna, $0005
        .long aSkillNameLuna
        .byte $28
        .word CombatSkillFlagSol, $0005
        .long aSkillNameSol
        .byte $2A
        .word CombatSkillFlagAdept, $0001
        .long aSkillNameAdept
        .byte $04
        .word CombatSkillFlagAccost, $0001
        .long aSkillNameAccost
        .byte $24
        .word CombatSkillFlagSteal, $0001
        .long aSkillNameSteal
        .byte $44
        .word $0000


      ; Sprite rows, in pixels from each window's top left.
      BattleForecastTargetIconX   = -8
      BattleForecastTargetIconY   = 36      ; beside the weapon name
      BattleForecastTargetDmgY    = 86
      BattleForecastAttackerIconX = 8
      BattleForecastAttackerIconY = -12     ; on the top border
      BattleForecastAttackerDmgY  = 22

      ; Sprite flags of a forecast side, in its proc's aBody6.
      BattleForecastSpriteStrikes = $0003   ; 1 = x2, 2 = x4
      BattleForecastSpriteWTAdv   = $0004
      BattleForecastSpriteWTDis   = $0008
      BattleForecastSpriteEff     = $0010
      BattleForecastSpriteWeapon  = $0020   ; the weapon icon is loaded
      BattleForecastSpriteSkills  = $0300   ; skill icons loaded (0-2)
      BattleForecastSpriteCycle   = $0800   ; L and R would switch the attacker's weapon

      ; OBJ tiles (the map menus' scratch area $60-$7F): weapon icons $60
      ; (target) and $62 (attacker), skill icons $64/$66 and $68/$6A, the
      ; markers (g4bppBattleForecastMarkers) $6C-$6E and $7C-$7E.

      rsBattleForecastSetSpriteFlags

        .al
        .xl
        .autsiz
        .databank ?

        ; A = flags to set in the running proc's aBody6. Clobbers X.

        ldx aProcSystem.wOffset,b
        ora aProcSystem.aBody6,b,x
        sta aProcSystem.aBody6,b,x
        rts

      rsBattleForecastGetOBJTileVRAM

        .al
        .xl
        .autsiz
        .databank ?

        ; A = OBJ tile; returns A = its VRAM word address (as rlCopyItemIcon). Clobbers X, wR1.

        asl a
        asl a
        asl a
        asl a
        sta wR1
        lda @l bBufferOBSEL
        and #$001F
        asl a
        tax
        lda @l aItemIconBlankAndVRAMBases+3,x
        clc
        adc wR1
        rts

      rsBattleForecastCopyIcon

        .al
        .xl
        .autsiz
        .databank ?

        ; lR18 = a 16x16 icon's top left tile in a 16-tile-wide sheet, A = OBJ tile.
        ; Clobbers X, wR0, wR1, lR18.

        jsr rsBattleForecastGetOBJTileVRAM
        pha
        lda #$0040
        sta wR0
        lda 1,s
        sta wR1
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
        rts

      rlBattleForecastLoadSprites

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the markers to OBJ tiles $6C-$6F and $7C-$7F and the sprite palettes:
        ; 5 for the markers (aUnitWindowSpritePalette2, as the weapon rank icon),
        ; 6 for the weapon and skill icons (aItemIconPalette).

        phx
        phy
        lda #(`g4bppBattleForecastMarkers)<<8
        sta lR18+1
        lda #<>g4bppBattleForecastMarkers
        sta lR18
        lda #$006C
        jsr rsBattleForecastGetOBJTileVRAM
        pha
        lda #$0080
        sta wR0
        lda 1,s
        sta wR1
        jsl rlDMAByPointer
        lda lR18
        clc
        adc #$0080
        sta lR18
        lda #$0080
        sta wR0
        pla
        clc
        adc #$0100
        sta wR1
        jsl rlDMAByPointer
        lda #$0005
        jsl rlUnitWindowCopySpritePalette2
        lda #$0006
        jsl rlUnitWindowCopySpritePalette1
        ply
        plx
        rtl

      rlBattleForecastPushSprites

        .al
        .xl
        .autsiz
        .databank ?

        ; A = side (0 target, 1 attacker). Called each frame by the side's proc:
        ; draws the weapon icon with its triangle arrow and effectiveness arrows,
        ; the x2/x4 marker by Dmg and the skill icons, from the proc's aBody6.

        phb
        phk
        plb
        .databank `*
        phx
        phy
        asl a
        pha                             ; 3,s: side * 2
        lda wMapCursorState,b
        cmp #MAP_CURSOR_TO_TARGET
        bne +
        jmp _End
        +
        ldx aProcSystem.wOffset,b
        lda aProcSystem.aBody6,b,x
        bne +
        jmp _End
        +
        pha                             ; 1,s: flags
        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlGetMapMenuPosition
        pha
        and #$00FF
        asl a
        asl a
        asl a
        sta wR0
        pla
        xba
        and #$00FF
        asl a
        asl a
        asl a
        sta wR1
        stz wR5

        ; Arrows first, so they are drawn over the icon.
        lda 1,s
        and #BattleForecastSpriteEff
        beq +
        stz wR4
        lda 3,s
        tax
        ldy aBattleForecastEffSprites,x
        jsl rlPushToOAMBuffer
        +
        lda 1,s
        and #BattleForecastSpriteWTAdv | BattleForecastSpriteWTDis
        beq +
        lsr a
        lsr a
        lsr a                           ; up 0, down 1
        sta wR4
        lda 3,s
        tax
        ldy aBattleForecastWTSprites,x
        jsl rlPushToOAMBuffer
        +
        lda 1,s
        and #BattleForecastSpriteStrikes
        beq +
        dec a                           ; x2 0, x4 1
        sta wR4
        lda wR0
        pha
        lda wR1
        pha                             ; 5,s: flags, 7,s: side * 2
        lda wVBlankEnabledFramecount,b  ; idle motion: a small circle, a step every 4 frames
        lsr a
        lsr a
        and #$000F
        asl a
        tax
        lda aBattleForecastStrikeCircleX,x
        clc
        adc wR0
        sta wR0
        lda aBattleForecastStrikeCircleY,x
        clc
        adc wR1
        sta wR1
        lda 7,s
        tax
        ldy aBattleForecastStrikeDigitSprites,x
        jsl rlPushToOAMBuffer
        stz wR4
        lda 7,s
        tax
        ldy aBattleForecastStrikeTimesSprites,x
        jsl rlPushToOAMBuffer
        pla
        sta wR1
        pla
        sta wR0
        +
        stz wR4
        lda 1,s
        and #BattleForecastSpriteCycle
        beq +
        lda 3,s
        tax
        ldy aBattleForecastCycleSprites,x
        jsl rlPushToOAMBuffer
        +
        lda 1,s
        and #BattleForecastSpriteWeapon
        beq +
        lda 3,s
        tax
        ldy aBattleForecastWeaponSprites,x
        jsl rlPushToOAMBuffer
        +
        lda 1,s
        and #BattleForecastSpriteSkills
        beq _Done
        cmp #$0200
        bcc +
        lda 3,s
        tax
        ldy aBattleForecastSkill2Sprites,x
        jsl rlPushToOAMBuffer
        +
        lda 3,s
        tax
        ldy aBattleForecastSkill1Sprites,x
        jsl rlPushToOAMBuffer

        _Done
        pla
        _End
        pla
        ply
        plx
        plb
        rtl

        ; Positions are from the window's top left (rlGetMapMenuPosition * 8).
        ; The target's icons hang off its window's left edge, the attacker's off its right.

      ; The x2/x4 marker's idle circle (radius 2), one step every 4 frames.
      aBattleForecastStrikeCircleX .sint 2, 2, 1, 1, 0, -1, -1, -2, -2, -2, -1, -1, 0, 1, 1, 2
      aBattleForecastStrikeCircleY .sint 0, 1, 1, 2, 2, 2, 1, 1, 0, -1, -1, -2, -2, -2, -1, -1

      aBattleForecastWeaponSprites      .word <>_TargetWeapon, <>_AttackerWeapon
      aBattleForecastWTSprites          .word <>_TargetWT, <>_AttackerWT
      aBattleForecastEffSprites         .word <>_TargetEff, <>_AttackerEff
      aBattleForecastStrikeTimesSprites .word <>_TargetTimes, <>_AttackerTimes
      aBattleForecastStrikeDigitSprites .word <>_TargetDigit, <>_AttackerDigit
      aBattleForecastSkill1Sprites      .word <>_TargetSkill1, <>_AttackerSkill1
      aBattleForecastSkill2Sprites      .word <>_TargetSkill2, <>_AttackerSkill2
      aBattleForecastCycleSprites       .word <>_AttackerCycle, <>_AttackerCycle


      _TargetWeapon   .structSpriteArray [[(BattleForecastTargetIconX, BattleForecastTargetIconY), $21, SpriteLarge, $060, 3, 6, false, false]]
      _AttackerWeapon .structSpriteArray [[(BattleForecastAttackerIconX, BattleForecastAttackerIconY), $21, SpriteLarge, $062, 3, 6, false, false]]
      _TargetWT       .structSpriteArray [[(BattleForecastTargetIconX + 9, BattleForecastTargetIconY + 9), $21, SpriteSmall, $07C, 3, 5, false, false]]
      _AttackerWT     .structSpriteArray [[(BattleForecastAttackerIconX + 9, BattleForecastAttackerIconY + 9), $21, SpriteSmall, $07C, 3, 5, false, false]]
      _TargetEff      .structSpriteArray [[(BattleForecastTargetIconX + 4, BattleForecastTargetIconY - 4), $21, SpriteSmall, $07E, 3, 5, false, false], [(BattleForecastTargetIconX + 11, BattleForecastTargetIconY - 4), $21, SpriteSmall, $07E, 3, 5, false, false]]
      _AttackerEff    .structSpriteArray [[(BattleForecastAttackerIconX + 4, BattleForecastAttackerIconY - 4), $21, SpriteSmall, $07E, 3, 5, false, false], [(BattleForecastAttackerIconX + 11, BattleForecastAttackerIconY - 4), $21, SpriteSmall, $07E, 3, 5, false, false]]
      _TargetTimes    .structSpriteArray [[(53, BattleForecastTargetDmgY - 2), $21, SpriteSmall, $06C, 3, 5, false, false]]
      _AttackerTimes  .structSpriteArray [[(21, BattleForecastAttackerDmgY - 2), $21, SpriteSmall, $06C, 3, 5, false, false]]
      _TargetDigit    .structSpriteArray [[(59, BattleForecastTargetDmgY - 2), $21, SpriteSmall, $06D, 3, 5, false, false]]
      _AttackerDigit  .structSpriteArray [[(27, BattleForecastAttackerDmgY - 2), $21, SpriteSmall, $06D, 3, 5, false, false]]
      _TargetSkill1   .structSpriteArray [[(-12, BattleForecastTargetDmgY), $21, SpriteLarge, $064, 3, 6, false, false]]
      _TargetSkill2   .structSpriteArray [[(-12, BattleForecastTargetDmgY + 16), $21, SpriteLarge, $066, 3, 6, false, false]]
      _AttackerSkill1 .structSpriteArray [[(32, BattleForecastAttackerDmgY + 16), $21, SpriteLarge, $068, 3, 6, false, false]]
      _AttackerCycle  .structSpriteArray [[(BattleForecastAttackerIconX - 9, BattleForecastAttackerIconY + 4), $21, SpriteSmall, $06F, 3, 5, false, false], [(BattleForecastAttackerIconX + 17, BattleForecastAttackerIconY + 4), $21, SpriteSmall, $07F, 3, 5, false, false]]
      _AttackerSkill2 .structSpriteArray [[(32, BattleForecastAttackerDmgY + 32), $21, SpriteLarge, $06A, 3, 6, false, false]]

        .databank 0

    .endsection BattleForecastHelpersSection


