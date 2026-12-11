; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; Running event conditions, and setting chapter flags from a script.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandConditionsSection

      .al
      .xl

      rsEventCommandRunEventCondition ; 91/CB5E

        .al
        .autsiz
        .databank ?

        ; RUN_EVENT_CONDITION

        php
        phb

        sep #$20
        lda lR22+2
        pha
        plb
        rep #$20

        tya
        clc
        adc lR22
        tay

        jsl rlTryRunEventConditionCommand

        tya
        sec
        sbc lR22
        tay

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandSetFlagIfInChapter ; 91/CB7A

        .al
        .autsiz
        .databank ?

        ; SET_FLAG_IF_IN_CHAPTER

        php
        phb
        phy
        lda [lR22],y
        and #$00FF
        sta wR0

        inc y
        lda [lR22],y
        and #$00FF
        tax

        lda wR0
        jsl rlGetSpecifiedChaptersRAMPointer
        bcs +

          txa
          jsl rlSetEventFlag

        +
        pla
        clc
        adc #2
        tay

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandUnsetFlagIfInChapter ; 91/CBA2

        .al
        .autsiz
        .databank ?

        ; UNSET_FLAG_IF_IN_CHAPTER

        php
        phb
        phy
        lda [lR22],y
        and #$00FF
        sta wR0

        inc y
        lda [lR22],y
        and #$00FF
        tax

        lda wR0
        jsl rlGetSpecifiedChaptersRAMPointer
        bcs +

          txa
          jsl rlUnsetEventFlag

        +
        pla
        clc
        adc #2
        tay

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandRunEventConditionUnskippable ; 91/CBCA

        .al
        .autsiz
        .databank ?

        ; RUN_EVENT_CONDITION_AND_WAIT

        php
        phb

        jsr rsEventCommandRunEventCondition

        phy
        lda #(`procEventWaitFlag0E7B)<<8
        sta lR44+1
        lda #<>procEventWaitFlag0E7B
        sta lR44
        jsl rlEventEngineCreateProc
        ply

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommand4E ; 91/CBE3

        .al
        .autsiz
        .databank ?

        ; EVENT_4E

        php
        phb
        phy

        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        lda #2
        jsl rlDialogueStartTextAndHDMA
        ldx #0
        jsl rlSetupKeeperDialogueBox

        phy
        lda #(`procEventWaitDialogueEnd)<<8
        sta lR44+1
        lda #<>procEventWaitDialogueEnd
        sta lR44
        jsl rlEventEngineCreateProc
        ply

        ply
        inc y
        inc y
        inc y

        plb
        plp

        clc
        rts

        .databank 0

    .endsection EventCommandConditionsSection
