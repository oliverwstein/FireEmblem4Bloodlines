; Chapter event conditions (engine/events/chapter_events.asm):
; Checks of the game's state: the home castle, unobtained items, destroyed castles,
; dead factions, marriages, living units and children.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionStateChecksSection

      .al
      .xl


      rsChapterEventConditionCommandCheckIfInHomeCastle ; 86/8FC8

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsl rlCheckCharacterWaitingInHomeCastle
          bcs +

            jml rsEventFindStateCheckBreak

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckItemUnobtained ; 86/8FDA

        .al
        .autsiz
        .databank ?

        bcs +

          lda wR0
          pha
          lda wR1
          pha

          lda $0000,b,y
          jsl rlGetItemRAMStructEntryByPlayerItemIndex
          jsl rlGetItemRAMStateAndOwner

          lda wR0
          cmp #ItemStateUnobtained
          beq +

            pla
            sta wR1
            pla
            sta wR0
            jml rsEventFindStateCheckBreak

        +
        pla
        sta wR1
        pla
        sta wR0
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckNoCastleDestroyed ; 86/9007

        .al
        .autsiz
        .databank ?

        ; CHECK_NO_CASTLE_DESTROYED

        bcs _End
        
          lda wEventLocationEntry,b
          pha
          ldx #0

          _Loop
          txa
          jsl rlGetLocationEventDataEntry
          bcs +

            jsl rlGetEventLocationEntryType
            cmp #LocationTypeCastle
            bne _Next

              jsl rlCheckLocationDestroyed
              bcs _Destroyed

            _Next
            inc x
            bra _Loop

          +
          pla
          sta wEventLocationEntry,b

        _End
        rts

        _Destroyed
        pla
        sta wEventLocationEntry,b
        jml rsEventFindStateCheckBreak

        .databank 0

      rsChapterEventConditionCommandCheckEveryoneInFactionDead ; 86/9036

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlCountUnitsInFactionSlotAlive
          cmp #0
          beq +

            jml rsEventFindStateCheckBreak

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckUnitsMarried ; 86/904D

        .al
        .autsiz
        .databank ?

        ; CHECK_UNITS_MARRIED

        lda wR0
        pha

        lda wSelectedUnitDataRAMPointer,b
        pha

        bcs _End

          lda $0000,b,y
          and #$00FF
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            jsl rlGetSelectedUnitLoverGenerationID
            sta wR0
            cmp #0
            beq +

              lda $0001,b,y
              and #$00FF
              cmp #$00FF
              beq _End

                jsl rlGetUnitRAMDataPointerByID
                bcs +

                  jsl rlGetSelectedUnitGenerationID
                  cmp wR0
                  beq _End

          +
          pla
          sta wSelectedUnitDataRAMPointer,b
          pla
          sta wR0
          jml rsEventFindStateCheckBreak

        _End
        pla
        sta wSelectedUnitDataRAMPointer,b
        pla
        sta wR0
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckUnitAlive ; 86/909B

        .al
        .autsiz
        .databank ?

        ; CHECK_UNIT_ALIVE

        lda wSelectedUnitDataRAMPointer,b
        pha

        bcs _End

          lda $0000,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            jsl rlGetSelectedUnitStates
            bit #UnitStateDead
            beq _End

          +
          pla
          sta wSelectedUnitDataRAMPointer,b
          jml rsEventFindStateCheckBreak

        _End
        pla
        sta wSelectedUnitDataRAMPointer,b
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckFathersChildAlive ; 86/90C2

        .al
        .autsiz
        .databank ?

        ; CHECK_FATHERS_CHILD_ALIVE

        lda wSelectedUnitDataRAMPointer,b
        pha

        bcs _End

          stz wEventUnit1Pointer,b
          stz wEventUnit2Pointer,b

          lda $0000,b,y
          jsl rlGetFatherUnitsChildrenRAMPointers

          lda $7E2000
          beq _NoChildren

            sta wSelectedUnitDataRAMPointer,b
            jsl rlGetSelectedUnitStates
            bit #UnitStateDead
            bne +

              lda wSelectedUnitDataRAMPointer,b
              sta wEventUnit1Pointer,b

            +
            lda $7E2002
            beq _NoChildren

              sta wSelectedUnitDataRAMPointer,b
              jsl rlGetSelectedUnitStates
              bit #UnitStateDead
              bne +

                lda wSelectedUnitDataRAMPointer,b
                sta wEventUnit2Pointer,b

              +
              lda wEventUnit1Pointer,b
              ora wEventUnit2Pointer,b
              bne _End

          _NoChildren
          pla
          sta wSelectedUnitDataRAMPointer,b
          jml rsEventFindStateCheckBreak

        _End
        pla
        sta wSelectedUnitDataRAMPointer,b
        inc y
        inc y
        rts

        .databank 0

    .endsection ChapterEventConditionStateChecksSection
