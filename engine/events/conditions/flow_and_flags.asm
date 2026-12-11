; Chapter event conditions (engine/events/chapter_events.asm):
; RUN_ASM, chapter and permanent flags, jumps and breaks, EVENT, battle and death
; quotes, removing chapter structs, and the chapter event counters.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionFlowSection

      .al
      .xl


      rsChapterEventConditionCommandRunASM ; 86/8CE1

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          sta lEventPointer,b
          lda $0001,b,y
          sta lEventPointer+1,b
          phk
          pea #<>(+)-1
          jml [lEventPointer]

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetFlag ; 86/8CFA

        .al
        .autsiz
        .databank ?

        ; SET_FLAG

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlSetEventFlag

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandUnsetFlag ; 86/8D08

        .al
        .autsiz
        .databank ?

        ; UNSET_FLAG

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlUnsetEventFlag

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckFlagSet ; 86/8D16

        .al
        .autsiz
        .databank ?

        ; CHECK_FLAG_SET

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlCheckEventFlagSet
          bcc rsEventFindStateCheckBreak

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckFlagUnset ; 86/8D26

        .al
        .autsiz
        .databank ?

        ; CHECK_FLAG_UNSET

        bcs +

          lda $0000,b,y
          and #$00FF  
          jsl rlCheckEventFlagSet
          bcs rsEventFindStateCheckBreak

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandJump ; 86/8D36

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          tay

          -
          rts

        +
        inc y
        inc y
        bra -

        .databank 0

      rsChapterEventConditionCommandCheckAllFlagsInListSet ; 86/8D41

        .al
        .autsiz
        .databank ?

        ; CHECK_ALL_FLAGS_IN_LIST_SET

        bcs _Skip

          -
          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq _End

            jsl rlCheckEventFlagSet
            bcc rsEventFindStateCheckBreak

              inc y
              bra -

          _End
          inc y
          rts

          _Skip
          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            inc y
            bra _Skip

        +
        bra _End

        .databank 0

      rsChapterEventConditionCommandCheckFlagInListSet ; 86/8D69

        .al
        .autsiz
        .databank ?

        ; CHECK_FLAG_IN_LIST_SET

        bcs _Skip
        
          -
          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlCheckEventFlagSet
            bcs _Skip

              inc y
              bra -

          +
          bra rsEventFindStateCheckBreak

          _End
          inc y
          rts

        _Skip
        lda $0000,b,y
        and #$00FF
        cmp #$00FF
        beq +

          inc y
          bra _Skip

        +
        bra _End

      rsEventFindStateCheckBreak ; 86/8D93

        .al
        .autsiz
        .databank ?

        ; Scans forward byte by byte to the next state break ($2E or $2F followed by $6666)
        ; and continues after it. Every failed state check (flags, permanent flags, counters,
        ; alive, married) jumps here; it is also opcode $2F's handler, which no list uses.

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
        cmp #$2E
        beq +

        cmp #$2F
        bne -

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandBreak ; 86/8DB2

        .al
        .autsiz
        .databank ?

        ; $20, $25 and $2E

        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandEvent ; 86/8DB5

        .al
        .autsiz
        .databank ?

        bcs _End

          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlCheckEventFlagSet
            bcs _End

          +
          lda $0001,b,y
          jsl rlStartChapterEventByID
          bcs +

            lda $0000,b,y
            and #$00FF
            jsl rlSetEventFlag
            bra _End

          +
          nop

        _End
        tya
        clc
        adc #3
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSetBattleOrDeathQuote ; 86/8DE5

        .al
        .autsiz
        .databank ?

        ; SET_BATTLE_OR_DEATH_QUOTE

        bcs _End

        ldx wSelectedUnitDataRAMPointer,b

        ; If death quote flag set, always change the quote, 
        ; for battle quote check if they can talk
        lda $0004,b,y
        and #$00FF
        bne +

          lda aActionStructUnit2.UnitRAMPointer
          beq _End

            sta wSelectedUnitDataRAMPointer,b
            jsl rlGetSelectedUnitStatus
            cmp #StatusSilence
            beq _CantTalk

              cmp #StatusSleep
              beq _CantTalk

        +
        lda $0000,b,y
        and #$00FF
        cmp #$00FF
        beq +

          jsl rlCheckEventFlagSet
          bcs _End

            lda $0000,b,y
            and #$00FF
            jsl rlSetEventFlag

        +
        lda $0001,b,y
        sta lR18
        lda $0001+1,b,y
        sta lR18+1
        lda $0004,b,y
        and #$00FF
        jsl rlSetBattleDeathQuotes

        _CantTalk
        stx wSelectedUnitDataRAMPointer,b
        
        _End
        tya
        clc
        adc #5
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSetPrecombatDialogue ; 86/8E42

        .al
        .autsiz
        .databank ?

        ; SET_PRECOMBAT_DIALOGUE

        bcs _End

          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlCheckEventFlagSet
            bcs _End

              lda $0000,b,y
              and #$00FF
              jsl rlSetEventFlag

          +
          phx
          phy
          lda wSelectedUnitDataRAMPointer,b
          pha

          lda $0001,b,y
          sta lR18
          lda $0001+1,b,y
          sta lR18+1
          lda $0004,b,y
          jsl rlRunInlineDialogueEventScript

          pla
          sta wSelectedUnitDataRAMPointer,b
          ply
          plx

        _End
        tya
        clc
        adc #6
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandRemoveCurrentChapterStruct ; 86/8E83

        .al
        .autsiz
        .databank ?

        bcs +

          jsl rlRemoveCurrentChapterRAMStruct

        +
        rts

        .databank 0

      rsChapterEventConditionCommandRemoveChapterStruct ; 86/8E8A

        .al
        .autsiz
        .databank ?

        ; REMOVE_CHAPTER_STRUCT

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlRemoveChapterRAMStruct
          inc y

        +
        rts

        .databank 0

      rsChapterEventConditionCommand35 ; 86/8E98

        .al
        .autsiz
        .databank ?

        bcs _Skip

          lda lChapterEventRAMDataEntryPointer,b
          pha
          lda lChapterEventRAMDataEntryPointer+1,b
          pha

          lda $0000+1,b,y
          sta lR18+1
          lda $0000,b,y
          sta lR18

          jsl rlBeginChapterEvents

          pla
          sta lChapterEventRAMDataEntryPointer+1,b
          pla
          sta lChapterEventRAMDataEntryPointer,b

        _Skip
        tya
        clc
        adc #3
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSetPermanentFlag ; 86/8EBF

        .al
        .autsiz
        .databank ?

        ; SET_PERMANENT_FLAG

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlSetPermanentEventFlag

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandUnsetPermanentFlag ; 86/8ECD

        .al
        .autsiz
        .databank ?

        ; UNSET_PERMANENT_FLAG

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlUnsetPermanentEventFlag

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckPermanentFlagSet ; 86/8EDB

        .al
        .autsiz
        .databank ?

        ; CHECK_PERMANENT_FLAG_SET

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlCheckPermanentEventFlagSet
          bcs +

            jml rsEventFindStateCheckBreak

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckPermanentFlagUnset ; 86/8EEF

        .al
        .autsiz
        .databank ?

        ; CHECK_PERMANENT_FLAG_UNSET

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlCheckPermanentEventFlagSet
          bcc +

            jml rsEventFindStateCheckBreak

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckAllPermanentFlagsInListSet ; 86/8F03

        .al
        .autsiz
        .databank ?

        ; CHECK_ALL_PERMANENT_FLAGS_IN_LIST_SET

        bcs _Skip
        
          -
          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq _End

            jsl rlCheckPermanentEventFlagSet
            bcs +

              jml rsEventFindStateCheckBreak

            +
            inc y
            bra -

          _End
          inc y
          rts

        _Skip
        lda $0000,b,y
        and #$00FF
        cmp #$00FF
        beq +

          inc y
          bra _Skip

        +
        bra _End

        .databank 0

      rsChapterEventConditionCommandSetChapterEventCounter ; 86/8F2F

        .al
        .autsiz
        .databank ?

        ; SET_CHAPTER_EVENT_COUNTER

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wEventEngineParameter1,b
          lda $0001,b,y
          and #$00FF
          jsl rlSetChapterEventCounter

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandAddChapterEventCounter ; 86/8F47

        .al
        .autsiz
        .databank ?

        ; ADD_CHAPTER_EVENT_COUNTER

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wEventEngineParameter1,b
          jsl rlGetChapterEventCounter

          sep #$20
          clc
          adc $0001,b,y
          rep #$20

          and #$00FF
          jsl rlSetChapterEventCounter

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandIncrementChapterEventCounter ; 86/8F68

        .al
        .autsiz
        .databank ?

        ; INCREMENT_CHAPTER_EVENT_COUNTER

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wEventEngineParameter1,b
          jsl rlIncrementChapterEventCounter

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandDecrementChapterEventCounter ; 86/8F79

        .al
        .autsiz
        .databank ?

        ; DECREMENT_CHAPTER_EVENT_COUNTER

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wEventEngineParameter1,b
          jsl rlDecrementChapterEventCounter

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckChapterEventCounterEqual ; 86/8F8A

        .al
        .autsiz
        .databank ?

        ; CHECK_CHAPTER_EVENT_COUNTER_EQUAL

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wEventEngineParameter1,b
          jsl rlGetChapterEventCounter

          sep #$20
          cmp $0001,b,y
          rep #$20
          beq +

            jml rsEventFindStateCheckBreak

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandCheckChapterEventCounterNotEqual ; 86/8FA9

        .al
        .autsiz
        .databank ?

        ; CHECK_CHAPTER_EVENT_COUNTER_NOT_EQUAL

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wEventEngineParameter1,b
          jsl rlGetChapterEventCounter

          sep #$20
          cmp $0001,b,y
          rep #$20
          bne +

            jml rsEventFindStateCheckBreak
        
        +
        inc y
        inc y
        rts

        .databank 0

    .endsection ChapterEventConditionFlowSection
