; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; The world map: fades, scrolling, markers, portraits, dialogue and highlights.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandWorldMapSection

      .al
      .xl

      rsEventCommandWMFadeIn ; 91/CC15

        .al
        .autsiz
        .databank ?

        php
        phb
        phy

        lda #<>rsSetupWorldMapScreen
        sta aProcSystem.wInput0,b

        lda #(`procMainLoopChangeFade)<<8
        sta lR44+1
        lda #<>procMainLoopChangeFade
        sta lR44
        jsl rlProcEngineCreateProc

        ply
        plb
        plp
        
        clc
        rts

        .databank 0

      rsEventCommandWMFadeOut ; 91/CC31

        .al
        .autsiz
        .databank ?

        ; Leaves the world map: fades out to the chapter intro, or in the
        ; epilogue (wCurrentChapter $FFFF) moves on to the credits
        ; (rlStartEpilogueCredits).

        php
        phb
        phy

        lda wCurrentChapter,b
        cmp #$FFFF
        beq +

          stz wGameStateRoutine1,b

          lda #<>rsOpenChapterIntroScreen
          sta aProcSystem.wInput0,b
          lda #2
          sta wScreenFadingProcInput,b

          lda #(`procMainLoopChangeFadeByTimer)<<8
          sta lR44+1
          lda #<>procMainLoopChangeFadeByTimer
          sta lR44
          jsl rlProcEngineCreateProc

          _End
          ply
          plb
          plp

          clc
          rts

        +
        jsl rlStartEpilogueCredits
        bra _End

        .databank 0

      rsEventCommandWMScroll ; 91/CC64

        .al
        .autsiz
        .databank ?

        ; WM_SCROLL

        php
        phy

        lda #(`procWorldMapScroll)<<8
        sta lR44+1
        lda #<>procWorldMapScroll
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #4
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rsEventCommandWMMarker ; 91/CC80

        .al
        .autsiz
        .databank ?

        ; WM_MARKER

        php
        phb
        phy

        lda [lR22],y
        and #$00FF
        sta wR0

        inc y
        lda [lR22],y
        and #$00FF
        sta wR1

        inc y
        lda [lR22],y
        and #$00FF
        tax

        inc y
        lda [lR22],y
        and #$00FF
        tay

        jsl rlLoadWorldMapMarkerData

        ply
        inc y
        inc y
        inc y
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMClearMarker ; 91/CCAD

        .al
        .autsiz
        .databank ?

        ; WM_CLEAR_MARKER

        php
        phb
        phy

        lda [lR22],y
        and #$00FF
        tax

        jsl rlClearWorldMapMarker

        ply
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMLoadPortrait ; 91/CCC0

        .al
        .autsiz
        .databank ?

        ; WM_LOAD_PORTRAIT

        php
        phb
        phy

        lda [lR22],y
        and #$00FF
        tax

        inc y
        lda [lR22],y

        jsl rlLoadWorldMapPortraitIntoSlot

        ply
        inc y
        inc y
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMFadeInPortrait ; 91/CCD8

        .al
        .autsiz
        .databank ?

        ; WM_FADE_IN_PORTRAIT

        php
        phb
        phy

        lda [lR22],y
        and #$00FF
        tax

        inc y
        lda [lR22],y
        and #$00FF
        sta wR0

        inc y
        lda [lR22],y
        and #$00FF
        sta wR1

        jsl rlFadeInWorldMapPortraitSlot

        ply
        inc y
        inc y
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMFadeOutPortrait ; 91/CCFD

        .al
        .autsiz
        .databank ?

        ; WM_FADE_OUT_PORTRAIT

        php
        phb
        phy

        lda [lR22],y
        and #$00FF
        tax

        jsl rlFadeOutWorldMapPortraitSlot

        ply
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMMovePortrait ; 91/CD10

        .al
        .autsiz
        .databank ?

        ; WM_MOVE_PORTRAIT

        php
        phb
        phy

        lda [lR22],y
        and #$00FF
        tax

        inc y
        lda [lR22],y
        and #$00FF
        sta wR0

        inc y
        lda [lR22],y
        and #$00FF
        sta wR1

        jsl rlMoveWorldMapPortraitSlot

        ply
        inc y
        inc y
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMDialogue ; 91/CD35

        .al
        .autsiz
        .databank ?

        ; WM_DIALOGUE

        php
        phb
        phy

        phy
        jsl rlResetDialogueEngine
        ply

        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        lda #0
        jsl rlDialogueStartTextAndHDMA

        lda #(`rlWorldMapDialogueHDMA)<<8
        sta aDialogue.lHDMARoutine+1,b
        lda #<>rlWorldMapDialogueHDMA
        sta aDialogue.lHDMARoutine,b

        ldx #0
        jsl rlInitWorldMapDialogueSlot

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

      rsEventCommand59 ; 91/CD79

        .al
        .autsiz
        .databank ?

        php
        phb

        phy
        jsl rlWorldMapMarkersUnusedStub
        ply

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMClearDialogue ; 91/CD85

        .al
        .autsiz
        .databank ?

        ; Clears BG3HOFS hdma?

        php
        phb

        phy
        jsl rlClearWorldMapHighlightLayer
        ply

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMHighlight ; 91/CD91

        .al
        .autsiz
        .databank ?

        ; WM_HIGHLIGHT

        php
        phb
        phy

        lda [lR22],y
        and #$00FF

        jsl rlHighlightWorldMapPart

        ply
        inc y

        plb
        plp

        clc
        rts

        .databank 0

      rsEventCommandWMClearHighlight ; 91/CDA3

        .al
        .autsiz
        .databank ?

        ; WM_CLEAR_HIGHLIGHT

        php
        phb

        phy
        jsl rlClearHighlightWorldMapPart
        ply

        plb
        plp

        clc
        rts

        .databank 0

    .endsection EventCommandWorldMapSection
