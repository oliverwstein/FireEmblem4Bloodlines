; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; Palettes, stored values, event subroutines, the sprite engine, the cursor, the camera and reloading the map screen.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandScreenSection

      .al
      .xl

      rsEventChangePalette ; 91/C641

        .al
        .autsiz
        .databank ?

        php
        rep #$30
        cpy #$0201
        bcs _End

          sty wR0
          ldy #0

            _Loop
            lda [lR18],y
            sta aBGPaletteBuffer,b,x
            inc x
            inc x
            inc y
            inc y
            cpy wR0
            bcc _Loop

        _End
        plp
        rts

        .databank 0

      rsEventCommandChangePalette ; 91/C65D

        .al
        .autsiz
        .databank ?

        ; CHANGE_PALETTE

        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        inc y
        inc y
        lda [lR22],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        asl a
        tax

        inc y
        phy

        lda [lR22],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        asl a
        tay

        jsr rsEventChangePalette

        ply
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandPaletteSwap ; 91/C68A

        .al
        .autsiz
        .databank ?

        ; PALETTE_SWAP

        php
        phy

        lda #(`procEventPaletteSwap)<<8
        sta lR44+1
        lda #<>procEventPaletteSwap
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #11
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rsEventCommandStoreWord ; 91/C6A6

        .al
        .autsiz
        .databank ?

        ; STORE_WORD

        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        inc y
        inc y
        lda [lR22],y
        sta [lR18]
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommand30 ; 91/C6BC

        .al
        .autsiz
        .databank ?

        php
        phy

        lda #(`procEventRunScriptLoop)<<8
        sta lR44+1
        lda #<>procEventRunScriptLoop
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

      rlCallEventSubroutineR23 ; 91/C6D8

        .al
        .autsiz
        .databank ?

        ; Calls indirect subroutine at (lR23) and returns rtl

        pea #<>(+)-1
        jmp (lR23)

        +
        rtl

        .databank 0

      rsEventCommand32 ; 91/C6DF

        .al
        .autsiz
        .databank ?

        clc
        rts

        .databank 0

      rsEventCommandResetSpriteEngine ; 91/C6E1

        .al
        .autsiz
        .databank ?

        php
        phy
        rep #$30
        jsl rlActiveSpriteEngineReset
        ply
        plp

        clc
        rts

        .databank 0

      rsEventCommand31 ; 91/C6ED

        .al
        .autsiz
        .databank ?

        php
        phy
        rep #$30
        ply
        plp
        clc
        rts

        .databank 0

      rsEventCommand37 ; 91/C6F5

        .al
        .autsiz
        .databank ?

        php
        phy

        jsl rlSetMapBGModeAndLayerPositions

        stz wBufferBG1HOFS
        stz wBufferBG1VOFS
        stz wBufferBG2HOFS
        stz wBufferBG2VOFS
        stz wBufferBG3HOFS
        stz wBufferBG3VOFS

        lda #$00FF
        jsl rlFillAndUploadBG3Tilemap

        sep #$20
        lda #$17
        sta bBufferTM
        sta bBufferTMW
        rep #$20

        jsl rlInitMapMenus

        ply
        plp

        clc
        rts

        .databank 0

      rsEventCommand38 ; 91/C720

        .al
        .autsiz
        .databank ?

        php
        phy

        jsl rlSetMode3LayerPositions

        stz wBufferBG1HOFS
        stz wBufferBG1VOFS
        stz wBufferBG2HOFS
        stz wBufferBG2VOFS

        sep #$20
        lda #$11
        sta bBufferTM
        sta bBufferTMW
        lda #0
        sta bBufferW12SEL
        lda bBufferOBSEL
        and #(OBSEL_Gap | OBSEL_Base)
        sta OBSEL,b
        sta bBufferOBSEL
        rep #$20

        ply
        plp

        clc
        rts

        .databank 0

      rsEventCommandSetCursorToEventUnitSlot1 ; 91/C749

        .al
        .autsiz
        .databank ?

        ; SET_CURSOR_TO_EVENT_UNIT_SLOT_1

        php
        lda wEventUnitSlot1XCoordinate
        cmp #$FFFF
        beq +

          lda wEventUnitSlot1YCoordinate
          cmp #$FFFF
          beq +

            lda wEventUnitSlot1XCoordinate
            asl a
            asl a
            asl a
            asl a
            sec
            sbc wMapScrollXPixels,b
            sta wCursorXOffset,b

            lda wEventUnitSlot1YCoordinate
            asl a
            asl a
            asl a
            asl a
            sec
            sbc wMapScrollYPixels,b
            sta wCursorYOffset,b

        +
        plp
        clc
        rts

        .databank 0

      rsEventCommandSetCameraPosition ; 91/C77D

        .al
        .autsiz
        .databank ?

        ; SET_CAMERA_POSITION

        php
        lda [lR22],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        sta wMapXOffset,b

        inc y
        lda [lR22],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        sta wMapYOffset,b

        inc y
        sty wActiveEventOffset,b

        lda #$0080
        sta wCursorXOffset,b
        sta wCursorYOffset,b

        plp
        clc
        rts

        .databank 0

      rsEventCommandReloadMapScreen ; 91/C7A7

        .al
        .autsiz
        .databank ?

        ; RELOAD_MAP_SCREEN: fades out over (Mode & $3F) frames, then rebuilds the map
        ; through rsReturnToMapMainLoop (procMainLoopChangeFadeByTimer) with wMainGameMode
        ; 3 if bit 7 of Mode is set, 2 if bit 6, else 0; procEventWaitFadeToMap holds the
        ; script until then.

        php
        phy
        lda [lR22],y
        and #$003F
        sta wScreenFadingProcInput,b

        lda [lR22],y
        ldx #3
        bit #$0080
        bne +

          ldx #2
          bit #$0040
          bne +

            ldx #0

        +
        stx wMainGameMode,b

        lda #<>rsReturnToMapMainLoop
        sta aProcSystem.wInput0,b

        lda #(`procMainLoopChangeFadeByTimer)<<8
        sta lR44+1
        lda #<>procMainLoopChangeFadeByTimer
        sta lR44
        jsl rlProcEngineCreateProc

        lda #(`procEventWaitFadeToMap)<<8
        sta lR44+1
        lda #<>procEventWaitFadeToMap
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y

        plp
        clc
        rts

        .databank 0

      rsEventCommand3C ; 91/C7F0

        .al
        .autsiz
        .databank ?

        php
        phy

        lda #(`procEventShowMapAndScroll)<<8
        sta lR44+1
        lda #<>procEventShowMapAndScroll
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        plp
        clc
        rts

        .databank 0

      rsEventCommand3D ; 91/C804

        .al
        .autsiz
        .databank ?

        php
        phy

        lda #(`procEventShowEmptyMap)<<8
        sta lR44+1
        lda #<>procEventShowEmptyMap
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        plp
        clc
        rts

        .databank 0

      rsEventCommand3E ; 91/C818

        .al
        .autsiz
        .databank ?

        php
        phy

        lda #(`procEventSmoothMapScroll)<<8
        sta lR44+1
        lda #<>procEventSmoothMapScroll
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

    .endsection EventCommandScreenSection
