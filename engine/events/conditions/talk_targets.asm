; Chapter event conditions (engine/events/chapter_events.asm):
; Setting talk targets, for parents and children, married and unmarried.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionTalkTargetsSection

      .al
      .xl


      rsChapterEventConditionCommandSetTalkTarget ; 86/964D

        .al
        .autsiz
        .databank ?

        ; SET_TALK_TARGET

        bcs _End

          lda wSelectedUnitDataRAMPointer,b
          pha

          lda $0000,b,y
          and #$00FF
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            lda $0001,b,y
            and #$00FF
            jsl rlSetSelectedUnitTalkTarget

          +
          pla
          sta wSelectedUnitDataRAMPointer,b

        _End
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetTalkTargetIfUnmarried ; 86/9670

        .al
        .autsiz
        .databank ?

        ; SET_TALK_TARGET_IF_UNMARRIED

        bcs _End

          lda wSelectedUnitDataRAMPointer,b
          pha

          lda $0000,b,y
          and #$00FF
          sta wR0
          lda $0002,b,y
          and #$00FF
          sta wR1
          jsr rsEventGetExistingUnitRAMPointer
          bcs +

            jsl rlGetSelectedUnitLoverGenerationID
            ora #0
            bne +

              ldx wSelectedUnitDataRAMPointer,b
              lda $0001,b,y
              and #$00FF
              sta wR0
              lda $0003,b,y
              and #$00FF
              sta wR1
              jsr rsEventGetExistingUnitRAMPointer
              bcs +

                jsl rlGetSelectedUnitLoverGenerationID
                ora #0
                bne +

                  jsl rlGetSelectedUnitCharacterID
                  stx wSelectedUnitDataRAMPointer,b
                  jsl rlSetSelectedUnitTalkTarget

          +
          pla
          sta wSelectedUnitDataRAMPointer,b

        _End
        tya
        clc
        adc #4
        tay
        rts

        .databank 0

      rsEventGetExistingUnitRAMPointer ; 86/96CB

        .al
        .autsiz
        .databank ?

        ; If first character exists, return their pointer.
        ; If not, check 2nd character.
        ; If neither exist, exit with SEC.

        ; Input:
        ; wR0 = CharacterID 1
        ; wR1 = CharacterID 2 or $FF if ignored

        ; Output:
        ; filled wSelectedUnitDataRAMPointer if successful
        ; CLC if either unit exists
        ; SEC if none of them exist

        lda wR0
        jsl rlGetUnitRAMDataPointerByID
        bcc +

          lda wR1
          cmp #$00FF
          beq _SEC

            jsl rlGetUnitRAMDataPointerByID
            bcs _SEC

        +
        rts

        _SEC
        sec
        rts

        .databank 0

      rsChapterEventConditionCommandSetChildTalkTarget ; 86/96E3

        .al
        .autsiz
        .databank ?

        ; SET_CHILD_TALK_TARGET

        bcs _End

          lda $0000,b,y
          and #$00FF
          sta wR0
          lda $0002,b,y
          and #$00FF
          sta wR1
          jsr rsEventGetExistingUnitRAMPointer
          bcs _End

            ldx wSelectedUnitDataRAMPointer,b
            lda $0001,b,y
            and #$00FF
            jsl rlGetUnitRAMDataPointerByID
            bcc _TalkToFirst

              lda $0003,b,y
              and #$00FF
              cmp #$00FF
              beq _End

                jsl rlGetUnitRAMDataPointerByID
                bcs _End
                bra _TalkToSecond

            _TalkToFirst
            stx wSelectedUnitDataRAMPointer,b
            lda $0001,b,y
            and #$00FF
            jsl rlSetSelectedUnitTalkTarget
            bra _End

            _TalkToSecond
            stx wSelectedUnitDataRAMPointer,b
            lda $0003,b,y
            and #$00FF
            jsl rlSetSelectedUnitTalkTarget

        _End
        tya
        clc
        adc #4
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSetTalkTargetIfMarried ; 86/973F

        .al
        .autsiz
        .databank ?

        ; SET_TALK_TARGET_IF_MARRIED

        bcs _End

          lda $0000,b,y
          and #$00FF
          jsl rlCheckEventFlagSet
          bcs _End

            lda $0001,b,y
            and #$00FF
            sta wR0
            lda $0002,b,y
            and #$00FF
            sta wR1
            jsl rlCheckUnitsMarriedToEachOther
            bcs +

        _End
        tya
        clc
        adc #3
        tay
        rts

        +
        lda $0000,b,y
        and #$00FF
        jsl rlSetEventFlag
        inc y
        clc
        jml rsChapterEventConditionCommandSetTalkTarget

        .databank 0

      rsChapterEventConditionCommandSetTalkTargetIfChildrenMarried ; 86/977A

        .al
        .autsiz
        .databank ?

        bcs _End

          lda $0000,b,y
          and #$00FF
          jsl rlCheckEventFlagSet
          bcs _End

            lda $0001,b,y
            and #$00FF
            sta wR0
            lda $0002,b,y
            and #$00FF
            sta wR1
            jsl rlCheckUnitsMarriedToEachOther
            bcs _97FB

            lda $0003,b,y
            and #$00FF
            cmp #$00FF
            beq +

              sta wR0
              lda $0002,b,y
              and #$00FF
              sta wR1
              jsl rlCheckUnitsMarriedToEachOther
              bcs _97FB

            +
            lda $0001,b,y
            and #$00FF
            sta wR0
            lda $0004,b,y
            and #$00FF
            cmp #$00FF
            beq +

              sta wR1
              jsl rlCheckUnitsMarriedToEachOther
              bcs _97FB

            +
            lda $0003,b,y
            and #$00FF
            cmp #$00FF
            beq _End

              sta wR0
              lda $0004,b,y
              and #$00FF
              cmp #$00FF
              beq _End

                sta wR1
                jsl rlCheckUnitsMarriedToEachOther
                bcs _97FB

        _End
        tya
        clc
        adc #5
        tay
        rts

        _97FB
        lda $0000,b,y
        and #$00FF
        jsl rlSetEventFlag
        inc y
        clc
        jml rsChapterEventConditionCommandSetChildTalkTarget

        .databank 0

    .endsection ChapterEventConditionTalkTargetsSection
