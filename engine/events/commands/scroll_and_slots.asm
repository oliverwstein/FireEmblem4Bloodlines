; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; Map scrolling, the event unit slots, faction unit deaths, RUN_ASM, fades and pauses.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandScrollAndSlotsSection

      .al
      .xl

      rsEventCommandScriptedMapScroll ; 91/C834

        .al
        .autsiz
        .databank ?

        ; SCRIPTED_MAP_SCROLL

        php
        phy
        lda [lR22],y
        sta wEventMapScrollScript,b
        inc y
        lda [lR22],y
        sta wEventMapScrollScript+1,b

        inc y
        inc y
        lda [lR22],y
        and #$00FF
        sta wEventMapScrollSpeed,b

        lda #(`procMapScroll)<<8
        sta lR44+1
        lda #<>procMapScroll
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

      rsEventCommandMapScroll ; 91/C865

        .al
        .autsiz
        .databank ?

        ; MAP_SCROLL

        php
        phy

        lda wMapScrollXPixels,b
        lsr a
        lsr a
        lsr a
        lsr a
        sta wR2

        lda wMapScrollYPixels,b
        lsr a
        lsr a
        lsr a
        lsr a
        sta wR3

        lda [lR22],y
        and #$00FF
        sta wR4

        inc y
        lda [lR22],y
        and #$00FF
        sta wR5

        inc y
        lda [lR22],y
        and #$00FF
        sta wR1

        jsl rlCreateMapScrollScriptFromCoordinates

        lda lR18
        sta wEventMapScrollScript,b
        lda lR18+1
        sta wEventMapScrollScript+1,b

        lda #(`procMapScroll)<<8
        sta lR44+1
        lda #<>procMapScroll
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #3
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rsEventCommandMapScrollToEventUnitSlot1 ; 91/C8B8

        .al
        .autsiz
        .databank ?

        php
        phy

        lda wEventUnitSlot1XCoordinate
        cmp #$FFFF
        beq _End

          lda wEventUnitSlot1YCoordinate
          cmp #$FFFF
          beq _End

            lda wEventUnitSlot1XCoordinate
            sta wR0
            lda wEventUnitSlot1YCoordinate
            sta wR1

            jsl rlGetCameraCenteredOnTile

            lda wR0
            sta wR4
            lda wR1
            sta wR5

            lda wMapScrollXPixels,b
            lsr a
            lsr a
            lsr a
            lsr a
            sta wR2

            lda wMapScrollYPixels,b
            lsr a
            lsr a
            lsr a
            lsr a
            sta wR3

            lda [lR22],y
            and #$00FF
            sta wR1

            jsl rlCreateMapScrollScriptFromCoordinates

            lda lR18
            sta wEventMapScrollScript,b
            lda lR18+1
            sta wEventMapScrollScript+1,b

            lda #(`procMapScroll)<<8
            sta lR44+1
            lda #<>procMapScroll
            sta lR44
            jsl rlEventEngineCreateProc

        _End
        pla
        clc
        adc #1
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rsEventCommandFillEventUnitSlot ; 91/C925

        .al
        .autsiz
        .databank ?

        ; FILL_EVENT_UNIT_SLOT

        php
        lda [lR22],y
        tax

        inc y
        inc y
        lda [lR22],y
        and #$00FF

        inc y
        phy

        cmp #0
        bne +

          txa
          jsl rlFillEventUnitSlot1
          bra ++

        +
        txa
        jsl rlFillEventUnitSlot2

        +
        ply
        plp

        clc
        rts

        .databank 0

      rlFillEventUnitSlot1 ; 91/C947

        .al
        .autsiz
        .databank ?

        jsl rlGetUnitRAMDataPointerByID
        bcs +

          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnitSlot1Pointer,b
          jsl rlGetSelectedUnitDeploymentOffset

          tax
          lda aDeploymentTable._XTilePosition,x
          sta wEventUnitSlot1XCoordinate
          lda aDeploymentTable._YTilePosition,x
          sta wEventUnitSlot1YCoordinate
          bra ++

        +
        lda #$FFFF
        sta wEventUnitSlot1XCoordinate
        sta wEventUnitSlot1YCoordinate
        stz wEventUnitSlot1Pointer,b

        +
        rtl

        .databank 0

      rlFillEventUnitSlot2 ; 91/C979

        .al
        .autsiz
        .databank ?

        jsl rlGetUnitRAMDataPointerByID
        bcs +

          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnitSlot2Pointer,b
          jsl rlGetSelectedUnitDeploymentOffset

          tax
          lda aDeploymentTable._XTilePosition,x
          sta wEventUnitSlot2XCoordinate
          lda aDeploymentTable._YTilePosition,x
          sta wEventUnitSlot2YCoordinate
          bra ++

        +
        lda #$FFFF
        sta wEventUnitSlot2XCoordinate
        sta wEventUnitSlot2YCoordinate
        stz wEventUnitSlot2Pointer,b
        
        +
        rtl

        .databank 0

      rsEventCommandFillEventUnitSlotByCoords ; 91/C9AB

        .al
        .autsiz
        .databank ?

        ; 3rd value => 0 = wEventUnitSlot1Pointer, 1 = wEventUnitSlot2Pointer

        php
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

        bne +

        stz wEventUnitSlot1Pointer,b
        bra ++

        +
        stz wEventUnitSlot2Pointer,b

        +
        inc y
        phy

        phx
        jsl rlGetUnitByCoordinates
        plx
        bcs _End

        lda wSelectedUnitDataRAMPointer,b
        cpx #0
        bne +

        sta wEventUnitSlot1Pointer,b
        bra _End

        +
        sta wEventUnitSlot2Pointer,b

        _End
        ply 
        plp

        clc
        rts

        .databank 0

      rsEventCommandFactionUnitDeath ; 91/C9EA

        .al
        .autsiz
        .databank ?

        ; FACTION_UNIT_DEATH

        php
        lda [lR22],y
        and #$00FF
        sta aProcSystem.wInput0,b

        inc y
        lda [lR22],y
        and #$00FF
        cmp #$00FF
        bne +

          lda #$FFFF

        +
        sta aProcSystem.wInput1,b

        inc y
        lda [lR22],y
        sta aProcSystem.wInput2,b

        inc y
        inc y
        phy

        lda #(`procFactionSlotUnitDeath)<<8
        sta lR44+1
        lda #<>procFactionSlotUnitDeath
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        plp

        clc
        rts

        .databank 0

      rsEventCommandRunASM ; 91/CA1F

        .al
        .autsiz
        .databank ?

        ; RUN_ASM

        php
        phy
        rep #$30
        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        jsl +

        pla
        clc
        adc #3
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        +
        jml [lR18]

        .databank 0

      rsEventCommand48 ; 91/CA3F

        .al
        .autsiz
        .databank ?

        php
        phy

        phy
        lda wMapMenuTransparentTile,b
        sta $7EA7C5
        lda #$00FF
        sta wMapMenuTransparentTile,b
        ply

        lda [lR22],y
        and #$00FF
        sta wR0
        asl a
        clc
        adc wR0
        tax

        inc y
        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        phx
        jsl rlInitEventSimpleMapMenuFrame
        plx

        lda lMapMenuRAMEntryPointer,b
        sta $7E93AA,x
        lda lMapMenuRAMEntryPointer+1,b
        sta $7E93AB,x

        lda #3
        ora bBufferW34SEL
        sta bBufferW34SEL

        lda bBufferTM
        ora #$0004
        sta bBufferTM

        lda bBufferTMW
        ora #$0004
        sta bBufferTMW

        sep #$20
        lda bBufferBGMODE
        ora #$08
        sta bBufferBGMODE
        rep #$20

        jsl rlEnableMapMenuLayerFlags

        pla
        clc
        adc #4
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rsEventCommand49 ; 91/CAA9

        .al
        .autsiz
        .databank ?

        php
        phy
        rep #$30
        lda [lR22],y
        and #$00FF
        sta wR0
        asl a
        clc
        adc wR0
        tax

        lda $7E93AA,x
        sta lMapMenuRAMEntryPointer,b
        lda $7E93AB,x
        sta lMapMenuRAMEntryPointer+1,b

        lda #0
        sta $7E93AA,x
        rep #$20

        jsl rlRemoveMapMenu

        ply
        inc y
        sty wActiveEventOffset,b

        plp
        clc
        rts

        .databank 0

      rsEventCommandFadeInByTimer ; 91/CADC

        .al
        .autsiz
        .databank ?

        php
        phy
        jsl rlClearAllFadeProcs

        lda #(`procEventFadeInByTimer)<<8
        sta lR44+1
        lda #<>procEventFadeInByTimer
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        sty wActiveEventOffset,b

        plp
        clc
        rts

        .databank 0

      rsEventCommandFadeOutByTimer ; 91/CAF8

        .al
        .autsiz
        .databank ?

        php
        phy
        jsl rlClearAllFadeProcs

        lda #(`procEventFadeOutByTimer)<<8
        sta lR44+1
        lda #<>procEventFadeOutByTimer
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        sty wActiveEventOffset,b

        plp
        clc
        rts

        .databank 0

      rsEventCommandPause ; 91/CB14

        .al
        .autsiz
        .databank ?

        ; PAUSE

        php
        phy

        lda #(`procEventPause)<<8
        sta lR44+1
        lda #<>procEventPause
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        inc y
        sty wActiveEventOffset,b

        plp
        clc
        rts

        .databank 0

      rsEventCommand35 ; 91/CB2D

        .al
        .autsiz
        .databank ?

        php
        phy
        rep #$30

        lda #(`procEventWaitButtonPress)<<8
        sta lR44+1
        lda #<>procEventWaitButtonPress
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        plp

        clc
        rts

        .databank 0

      rsEventCommand36 ; 91/CB43

        .al
        .autsiz
        .databank ?

        php
        phy
        rep #$30

        lda #(`procEventWaitTimerOrButtonPress)<<8
        sta lR44+1
        lda #<>procEventWaitTimerOrButtonPress
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        inc y
        sty wActiveEventOffset,b

        plp
        clc
        rts

        .databank 0

    .endsection EventCommandScrollAndSlotsSection
