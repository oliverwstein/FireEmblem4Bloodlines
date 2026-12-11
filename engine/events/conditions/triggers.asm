; Chapter event conditions (engine/events/chapter_events.asm):
; The trigger checks: player phase, seizing castles, villages, talks, entering
; castles, areas, distances, fights, deaths, love, arena wins, special criticals,
; turns and phases.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionTriggersSection

      .al
      .xl


      rsChapterEventConditionCommandStartPlayerPhase ; 86/897C

        .al
        .autsiz
        .databank ?

        lda #$20
        jml rsEventConditionCheck1Param

        .databank 0

      rsChapterEventConditionCommandCheckSeizingCastle ; 86/8983

        .al
        .autsiz
        .databank ?

        ; CHECK_SEIZING_CASTLE

        ; wEventEngineArgument1 = new owner faction
        ; wEventEngineArgument2 = locationID

        lda #1
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommandCheckVillageDestroyed ; 86/898A

        .al
        .autsiz
        .databank ?

        ; CHECK_VILLAGE_DESTROYED

        ; wEventEngineArgument1 = destroyer faction slot
        ; wEventEngineArgument2 = location id

        lda #$02
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommandCheckTalk ; 86/8991

        .al
        .autsiz
        .databank ?

        ; CHECK_TALK

        ; wEventEngineArgument1 = initiator CharacterID
        ; wEventEngineArgument1 = target CharacterID
        ; wEventEngineArgument3 = CostsMoneyFlag, only works if there is a structChapterTalkEventEntry with the flag set

        lda #$0A
        jml rsEventCheckTalk

        .databank 0

      rsChapterEventConditionCommandCheckEnteringHomeCastle ; 86/8998

        .al
        .autsiz
        .databank ?

        ; CHECK_ENTERING_HOME_CASTLE

        ; wEventEngineArgument1 = CharacterID
        ; wEventEngineArgument2 = Home castle locationID

        lda #4
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommand06 ; 86/899F

        .al
        .autsiz
        .databank ?

        lda #$05
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommandCheckEnteringCastleMenu ; 86/89A6

        .al
        .autsiz
        .databank ?

        lda #$06
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommand08 ; 86/89AD

        .al
        .autsiz
        .databank ?

        lda #$07
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommand09 ; 86/89B4

        .al
        .autsiz
        .databank ?

        lda #$08
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommandVisitVillage ; 86/89BB

        .al
        .autsiz
        .databank ?

        ; VISIT_VILLAGE

        lda #$09
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommandCheckUnitInArea ; 86/89C2

        .al
        .autsiz
        .databank ?

        ; CHECK_UNIT_IN_AREA

        php
        lda #8
        sta wEventCommandLength,b
        lda #<>rsEventConditionTestUnitInArea
        sta lEventPointer,b
        lda #$03
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTestUnitInArea ; 86/89D7

        .al
        .autsiz
        .databank ?

        ; Reads 4 area/unit parameters, runs rlCheckEventParameters $03, and sets wEventUnit1Pointer

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b

        lda $0007,b,y
        bit #$0080
        bne +

          and #$007F
          bra ++
          
          +
          ora #$FF80

        +
        sta wEventEngineParameter4,b

        lda #$03
        jsl rlCheckEventParameters
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsChapterEventConditionCommandCheckUnitsWithinDistance ; 86/8A1A

        .al
        .autsiz
        .databank ?

        php
        lda #7
        sta wEventCommandLength,b
        lda #<>rsEventConditionTestUnitsWithinDistance
        sta lEventPointer,b
        lda #$03
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTestUnitsWithinDistance ; 86/8A2F

        .al
        .autsiz
        .databank ?

        ; Checks two units' deployment offsets and Manhattan distance for CHECK_UNITS_WITHIN_DISTANCE

        ; CHECK_UNITS_WITHIN_DISTANCE

        ; wEventEngineArgument1 = CharacterID
        ; wEventEngineArgument2 = XPosition
        ; wEventEngineArgument3 = YPosition
        ; wEventEngineArgument4 = Faction

        ldx wSelectedUnitDataRAMPointer,b

        lda $0006,b,y
        and #$00FF
        cmp #$00FF
        beq +

          cmp wEventEngineArgument4,b
          bne _CLC

        +
        lda $0001,b,y
        cmp #$FFFF
        beq +

          cmp wEventEngineArgument1,b
          bne _CLC

        +
        jsl rlFindCharactersDeploymentOffset

        stx wSelectedUnitDataRAMPointer,b
        ora #0
        bmi _CLC

          sta wR0
          lda $0003,b,y
          jsl rlFindCharactersDeploymentOffset
          stx wSelectedUnitDataRAMPointer,b
          ora #0
          bmi _CLC

            sta wR1
            tax
            lda aDeploymentTable._State,x
            bit #DeploymentStateAlive
            beq _CLC

              bit #DeploymentStateDefeated
              bne _CLC

                jsl rlGetUnitsDistance
                dec a
                sep #$20
                cmp $0005,b,y
                rep #$20
                bcs _CLC

                  sec
                  rts

        _CLC
        clc
        rts

        .databank 0

      rsChapterEventConditionCommandCheckUnitsFighting ; 86/8A8F

        .al
        .autsiz
        .databank ?

        ; CHECK_UNITS_FIGHTING

        lda #$14
        jml rsEventCheckUnitsFighting

        .databank 0

      rsChapterEventConditionCommandCheckUnitsFighting1to2range ; 86/8A96

        .al
        .autsiz
        .databank ?

        ; CHECK_UNITS_FIGHTING_1TO2RANGE

        php
        ldx #9
        stx wEventCommandLength,b
        ldx #<>rsEventCheckUnitsFighting1To2RangeCallback
        stx lEventPointer,b
        lda #$14
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventCheckUnitsFighting1To2RangeCallback ; 86/8AAB

        .al
        .autsiz
        .databank ?

        lda wBattleDistance
        cmp #3
        bcs +

          lda $0001,b,y
          sta wEventEngineParameter1,b
          lda $0003,b,y
          sta wEventEngineParameter2,b
          lda $0005,b,y
          sta wEventEngineParameter3,b
          lda $0007,b,y
          sta wEventEngineParameter4,b
          jsr rsEventCheckUnitsFightingCallbackEffect

          rts

        +
        clc
        rts

        .databank 0

      rsChapterEventConditionCommandCheckUnitDied ; 86/8AD2

        .al
        .autsiz
        .databank ?

        ; CHECK_UNIT_DIED

        ; wEventEngineArgument1 = CharacterID
        ; wEventEngineArgument2 = FactionSlot

        lda #$17
        jml rsEventConditionCheck2Params

        .databank 0

      rsChapterEventConditionCommandCheckUnitDiedTo ; 86/8AD9

        .al
        .autsiz
        .databank ?

        ; CHECK_UNIT_DIED_TO

        lda #$18
        jml rsEventConditionCheck2Params

        .databank 0

      rsChapterEventConditionCommandCheckFellInLove ; 86/8AE0

        .al
        .autsiz
        .databank ?

        ; CHECK_FELL_IN_LOVE

        lda #$11
        jml rsEventConditionCheck2Params

        .databank 0

      rsChapterEventConditionCommand11 ; 86/8AE7

        .al
        .autsiz
        .databank ?

        lda #$06
        php
        ldx #7
        stx wEventCommandLength,b
        ldx #<>rsEventConditionCheckGenderSetUnit1
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionCheckGenderSetUnit1 ; 86/8AFC

        .al
        .autsiz
        .databank ?

        ; Reads 3 params and tests unit gender; sets wEventUnit1Pointer on match

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        jsr rsEventConditionTestUnitsAndGender
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          stx wEventUnit1Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsChapterEventConditionCommand12 ; 86/8B28

        .al
        .autsiz
        .databank ?

        lda #$0A
        php
        ldx #7
        stx wEventCommandLength,b
        ldx #<>rsEventConditionCheckGenderSetBothUnits
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionCheckGenderSetBothUnits ; 86/8B3D

        .al
        .autsiz
        .databank ?

        ; Reads 3 params and tests unit gender; sets both event unit pointers on match

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        jsr rsEventConditionTestUnitsAndGender
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          lda wEventEngineArgument2,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit2Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventConditionTestUnitsAndGender ; 86/8B76

        .al
        .autsiz
        .databank ?

        ; Checks Arg1/Arg2 against Param1/Param2 and Arg1 unit gender against Param3

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne _CLC

        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter2,b
          bne _CLC

        +
        lda wEventEngineParameter3,b
        bmi +

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          jsl rlGetSelectedUnitGender
          cmp wEventEngineParameter3,b
          bne _CLC

        +
        sec
        rts

        _CLC
        clc
        rts

        .databank 0

      rsChapterEventConditionCommandCheckChildEnteringHomeCastle ; 86/8BA9

        .al
        .autsiz
        .databank ?

        lda #$04
        jml rsEventConditionCheck2ParamsGen2SetUnit1

        .databank 0

      rsChapterEventConditionCommandCheckChildEnteringCastleMenu ; 86/8BB0

        .al
        .autsiz
        .databank ?

        lda #$06
        jml rsEventConditionCheck2ParamsGen2SetUnit1

        .databank 0

      rsChapterEventConditionCommand15 ; 86/8BB7

        .al
        .autsiz
        .databank ?

        lda #$0A
        jml rsEventConditionCheck2ParamsGen2SetBothUnits

        .databank 0

      rsChapterEventConditionCommandCheckChildTalk ; 86/8BBE

        .al
        .autsiz
        .databank ?

        ; CHECK_CHILD_TALK

        lda #$0A
        jml rsEventCheckChildTalk

        .databank 0

      rsChapterEventConditionCommandCheckChildUnitDied ; 86/8BC5

        .al
        .autsiz
        .databank ?

        lda #$17
        jml rsEventConditionCheck1Gen2Char

        .databank 0

      rsChapterEventConditionCommandCheckChildUnitDiedTo ; 86/8BCC

        .al
        .autsiz
        .databank ?

        lda #$18
        jml rsEventConditionCheck2Gen2Chars

        .databank 0

      rsChapterEventConditionCommandCheckChildFellInLove ; 86/8BD3

        .al
        .autsiz
        .databank ?

        lda #$11
        jml rsEventConditionCheck2Gen2Chars

        .databank 0

      rsChapterEventConditionCommandCheckChildUnitsFighting ; 86/8BDA

        .al
        .autsiz
        .databank ?

        lda #$14
        jml rsEventConditionCheck4ParamsGen2

        .databank 0

      rsChapterEventConditionCommandRescueCivilian ; 86/8BE1

        .al
        .autsiz
        .databank ?

        ; RESCUE_CIVILIAN

        ; wEventEngineArgument1 = CharacterID
        ; wEventEngineArgument2 = FormationID + 1

        lda #$1A
        jml rsEventCheckInteraction

        .databank 0

      rsChapterEventConditionCommandCheckPlayerUncapturedIfSeizing ; 86/8BE8

        .al
        .autsiz
        .databank ?

        ; CHECK_PLAYER_UNCAPTURED_IF_SEIZING

        lda #$1B
        jml rsEventConditionCheck1Param

        .databank 0

      rsChapterEventConditionCommandCheckWonInArena ; 86/8BEF

        .al
        .autsiz
        .databank ?

        php
        lda #$1C
        ldx #7
        stx wEventCommandLength,b
        ldx #<>rsEventCheckWonInArenaCallback
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventCheckWonInArenaCallback ; 86/8C04

        .al
        .autsiz
        .databank ?

        ; Arg1 = player CharacterID
        ; Arg2 = LocationID
        ; Arg3 = target CharacterID

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        jsr rsEventCheck3Parameters
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsChapterEventConditionCommandCheckSpecialCrit ; 86/8C30

        .al
        .autsiz
        .databank ?

        ; CHECK_SPECIAL_CRIT

        lda #$1D
        jml rsEventConditionCheck2Params

        .databank 0

      rsEventFindConditionBreak ; 86/8C37

        .al
        .autsiz
        .databank ?

        ; Scans forward in condition script for $20/$6666 break marker

        -
        lda $0001,b,y
        cmp #$6666
        beq +
        
        -
        inc y
        bra --
        
        +
        lda $0000,b,y
        and #$00FF  
        cmp #$20
        bne -

        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckTurnPhaseAIActor ; 86/8C51

        .al
        .autsiz
        .databank ?

        bcs _End

        lda $0000,b,y
        bit #$0080
        bne +

          and #$007F
          bra ++

          +
          ora #$FF80
        
        +
        sta wEventEngineParameter1,b

        lda $0001,b,y
        bit #$0080
        bne +

          and #$007F
          bra ++

          +
          ora #$FF80
        
        +
        sta wEventEngineParameter2,b

        lda $0002,b,y
        bit #$0080
        bne +

          and #$007F
          bra ++

          +
          ora #$FF80

        +
        sta wEventEngineParameter3,b

        lda $0003,b,y
        sta wEventEngineParameter4,b
        lda #$21
        jsl rlCheckEventParameters
        bcs _End

          jml rsEventFindTurnCheckBreak

        _End
        tya
        clc
        adc #5
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSkipIfStartPlayerPhase ; 86/8CA6

        .al
        .autsiz
        .databank ?

        lda #$20
        jml rsSkipUnlessEventAction

        .databank 0

      rsChapterEventConditionCommand23 ; 86/8CAD

        .al
        .autsiz
        .databank ?

        lda #$25
        jml rsSkipUnlessEventAction

        .databank 0

      rsChapterEventConditionCommand24 ; 86/8CB4

        .al
        .autsiz
        .databank ?

        lda #$26
        jml rsSkipUnlessEventAction

        .databank 0

      rsSkipUnlessEventAction ; 86/8CBB

        .al
        .autsiz
        .databank ?

        ; Skips to turn-check break ($25/$6666) unless bEventActionIdentifier equals A

        bcs +

          sep #$20
          cmp bEventActionIdentifier,b
          rep #$20

            bne rsEventFindTurnCheckBreak
        
        +
        rts

        .databank 0

      rsEventFindTurnCheckBreak ; 86/8CC7

        .al
        .autsiz
        .databank ?

        -
        lda $0001,b,y
        cmp #$6666
        beq +

        -
        inc y
        bra --

        +
        lda $0000,b,y
        and #$00FF
        cmp #$25
        bne -

        inc y
        inc y
        inc y
        rts

        .databank 0

    .endsection ChapterEventConditionTriggersSection
