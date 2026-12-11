; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; The demo and the title screen.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandDemoSection

      .al
      .xl

      rsEventCommand01 ; 91/CDAF

        .al
        .autsiz
        .databank ?

        ; EVENT_01

        lda #2
        sta wEventEngineState,b

        clc
        rts

        .databank 0

      rsEventCommandDemoAllowSkip ; 91/CDB7

        .al
        .autsiz
        .databank ?

        ; Event command $5D (DEMO_ALLOW_SKIP): sets $1832 (to 0 when $0CC2 is 0 and wDemoIndex is 0 or 1, with sound command $D0) and starts procDemoSkipFadeOut, which ends the opening when the event ends or Start is pressed.

        php
        phb
        phy

        stz wSavedMapStep,b
        lda #1
        sta $1832,b

        lda wDemoBattlePair,b
        bne +

          lda wDemoIndex,b
          and #$FFFE
          bne +

            stz $1832,b
            lda #$00D0
            jsl rlSendSoundCommand

        +
        lda #(`procDemoSkipFadeOut)<<8
        sta lR44+1
        lda #<>procDemoSkipFadeOut
        sta lR44
        jsl rlEventEngineCreateProc

        lda #$8000
        tsb wEventEngineFlags,b

        lda #$0010
        tsb wMapSystemFlags,b

        lda bSoundFlags,b
        ora #$0005
        sta bSoundFlags,b

        ply
        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandOpenTitleScreen ; 91/CE02

        .al
        .autsiz
        .databank ?

        ; Event command $5E (OPEN_TITLE_SCREEN): flashes in the title screen (rlFlashToTitleScreen, rsOpenTitleScreen).

        php
        phb
        phy

        stz wGameStateRoutine1,b
        lda #<>rsOpenTitleScreen
        sta aProcSystem.wInput0,b

        lda #(`procMainLoopChangeFade)<<8
        sta lR44+1
        lda #<>procMainLoopChangeFade
        sta lR44
        jsl rlProcEngineCreateProc

        lda bSoundFlags,b
        and #$FFFA
        sta bSoundFlags,b

        ply
        plb
        plp

        clc
        rts

        .databank 0

      rlEventCommandUnusedStub91CE2A ; 91/CE2A

        .al
        .autsiz
        .databank ?

        ; Unreferenced stub (rtl)

        rtl
        
        .databank 0

        ; 91/CE2B

    .endsection EventCommandDemoSection
