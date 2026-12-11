; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; Loading event units and moving their map sprites, with their sound.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandEventUnitsSection

      .al
      .xl

      rsEventSetupMovingSpriteWithFollow ; 91/C0F4

        .al
        .autsiz
        .databank ?

        ; Sets moving-sprite mode 1 (follow) and falls through to rsEventSetupMovingSprite

        lda #1
        sta aMovingMapSprites.wMapSpriteFlags,b
        jml +

      rsEventSetupMovingSprite ; 91/C0FE

        .al
        .autsiz
        .databank ?

        ; Reads 7-byte moving sprite entry from [lR18], resolves slot 1/2 coords, and spawns mover

        lda #0
        sta aMovingMapSprites.wMapSpriteFlags,b

        +
        phx
        stx aMovingMapSprites.wOffset,b
        stz aMovingMapSprites.wMapSpriteOverrideID,b

        ldy #0
        lda [lR18],y
        sta wR0
        inc y
        inc y
        lda [lR18],y
        and #$00FF
        sta wR2
        inc y
        lda [lR18],y
        and #$00FF
        sta wR3
        inc y
        lda [lR18],y
        and #$00FF
        sta wR4
        inc y
        lda [lR18],y
        and #$00FF
        sta wR5
        inc y
        lda [lR18],y
        and #$00FF
        sta wR1
        inc y
        lda [lR18],y
        and #$00FF
        sta wR6
        inc y
        phy

        lda wR1
        bit #$0020
        beq _SkipSlot1

        lda wEventUnitSlot1XCoordinate
        cmp #$FFFF
        beq _End

          sta wR2
          lda wEventUnitSlot1YCoordinate
          cmp #$FFFF
          beq _End

            sta wR3
            bra _Continue

              _SkipSlot1
              lda wR1
              bit #$0040
              beq _Continue

                lda wEventUnitSlot2XCoordinate
                cmp #$FFFF
                beq _End

                  sta wR4
                  lda wEventUnitSlot2YCoordinate
                  cmp #$FFFF
                  beq _End

                    sta wR5

            _Continue
            lda #0
            sta wR7
            jsl rlSpawnMovingMapSprite
            jsr rsEventInitMovingSpriteCommon

        _End
        ply
        plx
        clc
        rts

        .databank 0

      rsEventSetupLoadUnitByGroup ; 91/C191

        .al
        .autsiz
        .databank ?

        ; Reads unit group entry and spawns unit/mover for LOAD_UNIT_BY_GROUP

        ; LOAD_UNIT_BY_GROUP ?

        phx
        stx aMovingMapSprites.wOffset,b
        stz aMovingMapSprites.wMapSpriteOverrideID,b
        lda #2
        sta aMovingMapSprites.wMapSpriteFlags,b

        ldy #0
        lda [lR18],y
        and #$00FF
        sta wR0

        inc y
        lda [lR18],y
        sta wRoutineVariable1,b

        inc y
        inc y
        lda [lR18],y
        and #$00FF
        sta wR2

        inc y
        lda [lR18],y
        and #$00FF
        sta wR3

        inc y
        lda [lR18],y
        and #$00FF
        sta wR1

        inc y
        lda [lR18],y
        and #$00FF
        sta wR6

        inc y
        phy

        lda wR1
        pha
        lda wR2
        pha
        lda wR3
        pha
        lda wR0

        phx
        jsl rlLoadUNITAsHidden
        bcc +

          brk

        +
        plx
        sta aMovingMapSprites.aMovingMapSpriteUnitSlot,b,x

        ; Grab the X coordinate
        lda wR1
        and #$00FF
        sta wR4

        ; and the Y coordinate
        lda wR1
        xba
        and #$00FF
        sta wR5

        phx
        ldx wR2
        lda aEventUnitAllegianceValues,x
        and #$00FF
        sta wR6
        plx

        pla
        sta wR3
        pla
        sta wR2
        pla
        sta wR1

        lda #1
        sta wR7
        jsl rlSpawnMovingMapSprite
        jsr rsEventInitMovingSpriteCommon

        ply
        plx
        clc
        rts

        .databank 0

      aEventUnitAllegianceValues ; 91/C21D

        ; Indexed with allegiance

        .byte $02
        .byte $04
        .byte $06
        .byte $08

      rsEventCommandLoadUnitByGroupSilent ; 91/C221

        .al
        .autsiz
        .databank ?

        ; LOAD_UNIT_BY_GROUP_SILENT

        lda [lR22],y
        and #$00FF
        sta wR0
        inc y
        lda [lR22],y
        sta wRoutineVariable1,b
        inc y
        inc y
        phy

        lda wR0
        jsl rlLoadUNITAsHidden
        bcc +

          brk

        +
        tax
        jsl rlDeployedUnitUnsetHiddenIfAlive

        ply
        rts

        .databank 0

      rsEventSetupLoadUnitDirect ; 91/C241

        .al
        .autsiz
        .databank ?

        ; Reads 9-byte direct unit entry (mode 4) and spawns unit/mover for LOAD_UNIT_DIRECT

        ; LOAD_UNIT_DIRECT ?

        phx
        stx aMovingMapSprites.wOffset,b
        stz aMovingMapSprites.wMapSpriteOverrideID,b

        lda #4
        sta aMovingMapSprites.wMapSpriteFlags,b

        ldy #0
        lda [lR18],y
        sta wR0

        inc y
        inc y
        lda [lR18],y
        and #$00FF
        sta aMovingMapSprites.wLoadUnitMoverOffset,b
        sta wR7

        inc y
        lda [lR18],y
        and #$00FF
        sta wR2

        inc y
        lda [lR18],y
        and #$00FF
        sta wR3

        inc y
        lda [lR18],y
        and #$00FF
        sta wR4

        inc y
        lda [lR18],y
        and #$00FF
        sta wR5

        inc y
        lda [lR18],y
        and #$00FF
        sta wR1

        inc y
        lda [lR18],y
        and #$00FF
        sta wR6

        inc y
        lda [lR18],y
        and #$00FF
        sta aMovingMapSprites.wLoadUnitFlags,b

        inc y
        phy

        lda wR0
        pha
        lda wR1
        pha
        lda wR2
        pha
        lda wR3
        pha
        lda wR4
        pha
        lda wR5
        pha
        lda wR6
        pha
        lda wR7
        pha
        phx

        lda #0
        sta wR7
        jsl rlSpawnMovingMapSprite

        plx

        phx
        lda wR4
        pha
        lda wR5
        pha

        jsr rsEventInitMovingSpriteCommon

        pla
        sta wR8
        pla
        sta wR9
        plx

        pla
        sta wR7
        pla
        sta wR6
        pla
        sta wR5
        pla
        sta wR4
        pla
        sta wR3
        pla
        sta wR2
        pla
        sta wR1
        pla
        sta wR0

        phx
        lda wR8
        xba
        ora wR9
        sta wRoutineVariable1,b

        lda wR0
        ldx wR7
        plx
        sta aMovingMapSprites.aMovingMapSpriteUnitSlot,b,x

        ply
        plx

        clc
        rts

        .databank 0

      rsEventSetupMovingSpriteWithClass ; 91/C2FD

        .al
        .autsiz
        .databank ?

        ; Reads 9-byte entry with class sprite override (mode 8) and spawns mover

        phx
        stx aMovingMapSprites.wOffset,b
        lda #8
        sta aMovingMapSprites.wMapSpriteFlags,b
        ldy #0
        lda [lR18],y
        sta wR0

        inc y
        inc y
        lda [lR18],y
        and #$00FF
        sta wR2

        inc y
        lda [lR18],y
        and #$00FF
        sta wR3

        inc y
        lda [lR18],y
        and #$00FF
        sta wR4

        inc y
        lda [lR18],y
        and #$00FF
        sta wR5

        inc y
        lda [lR18],y
        and #$00FF
        sta wR1

        inc y
        lda [lR18],y
        and #$00FF
        sta wR6

        inc y
        lda [lR18],y
        and #$00FF
        sta wR7

        inc y
        lda [lR18],y
        sta wR8
        sta aMovingMapSprites.wMapSpriteOverrideID,b
        inc y
        inc y
        phy

        lda wR6
        pha
        lda wR7
        pha
        lda wR8
        pha

        phx
        lda #1
        sta wR7
        jsl rlSpawnMovingMapSprite
        plx

        phx
        jsr rsEventInitMovingSpriteCommon
        plx

        pla
        sta wR8
        pla
        sta wR7
        pla
        sta wR6

        lda wR7
        sta aMovingMapSprites.aMovingMapSpriteUnitSlot,b,x
        lda wR8
        sta aMovingMapSprites.aMovingMapSpriteClassID,b,x
        ply
        plx
        clc
        rts

        .databank 0

      rsEventSetupMovingSpriteByScript ; 91/C382

        .al
        .autsiz
        .databank ?

        ; Clears moving-sprite mode/override and falls through to rsEventInitMovingSpriteCommon

        lda #0
        sta aMovingMapSprites.wMapSpriteFlags
        stz aMovingMapSprites.wMapSpriteOverrideID,b

      rsEventInitMovingSpriteCommon ; 91/C38C

        .al
        .autsiz
        .databank ?

        ; Resolves map sprite, queues decompression, sets sound, spawn pixel coords, and speed for mover X

        ; X = mover ID

        phx
        stx aMovingMapSprites.wOffset,b
        phx
        ldy #aMovingMapSpriteData[0].wCharacterID - aMovingMapSpriteData[0]

        lda aMovingMapSprites.wMapSpriteOverrideID,b
        bne _C3CA

          ; Check if the character is already in RAM
          lda [lR18],y
          pha
          jsl rlGetUnitRAMDataPointerByID
          pla
          bcc +

            ; Is a new unit
            jsl rlGetCharacterMapSprite
            bra _C3CA

          +
          ldy #aMovingMapSpriteData[0].bFlags - aMovingMapSpriteData[0]
          lda [lR18],y
          bit #$0080
          beq +

            jsl rlGetSelectedUnitStates
            bit #UnitStateDead
            beq +

              tya
              clc
              adc #9
              tay
              plx
              brl _End

          +
          jsl rlGetSelectedUnitMapSprite

        _C3CA
        plx
        sta aMovingMapSpritesMapSprites,b,x

        phx
        phy
        phb
        jsl rsMovingMapSpriteAppendDecomp
        plb
        ply
        plx

        ; Sound
        jsr rsEventSetMovingSpriteSound
        jsl rlStartMovingSpriteSound

        ldy #aMovingMapSpriteData[0].aSpawnCoordinates - aMovingMapSpriteData[0]
        lda [lR18],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        sta aMovingMapSprites.wXPixelPosition,b,x
        inc y

        lda [lR18],y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        sta aMovingMapSprites.wYPixelPosition,b,x
        inc y

        lda [lR18],y
        and #$000F
        sta aMovingMapSprites.wSpeed,b,x

        lda [lR18],y
        and #$00F0
        bit #$0010
        beq +

          lda aMovingMapSprites.wMapSpriteFlags
          ora #$0010
          sta aMovingMapSprites.wMapSpriteFlags

        +
        inc y

        ; sprite color

        lda [lR18],y
        and #$003E
        xba
        sta aMovingMapSprites.aMovingMapSpriteArrayOffset,b,x
        inc y

        lda [lR18],y
        sta aMovingMapSprites.wPathScriptAddress,b,x
        inc y

        lda [lR18],y
        sta aMovingMapSprites.wPathScriptBank,b,x

        stz aMovingMapSprites.wPathScriptOffset,b,x
        inc y
        inc y

        phy
        lda #(`asMapSprite)<<8
        sta lR44+1
        lda #<>asMapSprite
        sta lR44
        jsl rlActiveSpriteEngineCreateSpriteHighestSlot
        ply

        _End
        plx
        clc
        rts

        .databank 0

      rsEventSetMovingSpriteSound ; 91/C447

        .al
        .autsiz
        .databank ?

        ; Looks up character map sprite movement sound, assigns channel, and stores wMovingSound

        ; Sound stuff

        pha
        phx
        phy

        lda lR18
        pha
        lda lR18+1
        pha
        php

        phx
        ldy #0
        lda [lR18],y
        jsl rlGetCharacterMapSprite
        jsl rlGetMapSpriteMovementSound
        jsl rlAssignMovingSpriteSoundChannel

        plx
        sta aMovingMapSprites.wMovingSound,b,x

        plp
        pla
        sta lR18+1
        pla
        sta lR18

        ply
        plx
        pla
        rts

        .databank 0

      rlAssignMovingSpriteSoundChannel ; 91/C472

        .al
        .autsiz
        .databank ?

        ; Assigns channel $0100/$0200 for moving sprite sound A and clears prior user

        ; Input:
        ; A = map sprite movement sound

        phx
        pha
        stz wR0

        ldx #0

          -
          lda aMovingMapSprites.wMovingSound,b,x
          and #$FF00
          ora wR0
          sta wR0
          inc x
          inc x
          cpx #8
          bne -

        lda wR0
        cmp #$0300
        beq +

          ldx #$0100
          cmp #$0200
          beq ++

            ldx #$0200
            bra ++

        +
        inc aMovingMapSprites.wSoundChannelCounter,b
        lda aMovingMapSprites.wSoundChannelCounter,b
        and #$0001
        inc a
        xba
        tax

        +
        stx wR0

        ldx #0

          -
          lda aMovingMapSprites.wMovingSound,b,x
          and #$FF00
          cmp wR0
          bne +

            lda aMovingMapSprites.wMovingSound,b,x
            and #$00FF
            sta aMovingMapSprites.wMovingSound,b,x

          +
          inc x
          inc x
          cpx #8
          bne -

        pla
        ora wR0
        plx
        rtl

        .databank 0

      rlStartMovingSpriteSound ; 91/C4CE

        .al
        .autsiz
        .databank ?

        ; Starts sound channel fade for moving sprite X when no BGM is playing

        ; Something with the playing song and the movement sound.

        phx
        lda wMusicID,b
        beq +

          lda aMovingMapSprites.wMovingSound,b,x
          and #$00FF
          sta aMovingMapSprites.wMovingSound,b,x
          bra _End

        +
        lda aMovingMapSprites.wMovingSound,b,x
        sta wR0
        and #$FF00
        beq _End

          xba
          tax
          lda wR0
          and #$00FF
          dec x
          bne +

            sta aSoundChannelFadeState.bMode,b
            stz aSoundChannelFadeTarget,b
            bra _End

          +
          sta aSoundChannelFadeState2,b
          stz aSoundChannelFadeTarget2,b

        _End
        plx
        rtl

        .databank 0

      rsEventCommandMoveTemporaryByScript ; 91/C503

        .al
        .autsiz
        .databank ?

        ; MOVE_TEMPORARY_BY_SCRIPT

        lda #0
        jml +

        .databank 0

      rsEventCommandMoveTemporaryToCoords ; 91/C50A

        .al
        .autsiz
        .databank ?

        ; MOVE_TEMPORARY_TO_COORDS

        lda #1
        jml +

        .databank 0

      rsEventCommandLoadUnitByGroup ; 91/C511

        .al
        .autsiz
        .databank ?

        ; LOAD_UNIT_BY_GROUP

        lda #2
        jml +

        .databank 0

      rsEventCommandLoadUnitDirect ; 91/C518

        .al
        .autsiz
        .databank ?

        ; LOAD_UNIT_DIRECT

        lda #3
        jml +

        .databank 0

      rsEventCommandMoveTemporaryToCoordsFollow ; 91/C51F

        .al
        .autsiz
        .databank ?

        ; MOVE_TEMPORARY_TO_COORDS_FOLLOW

        lda #4
        jml +

        .databank 0

      rsEventCommandMoveTemporaryToCoordsClass ; 91/C526

        .al
        .autsiz
        .databank ?

        ; MOVE_TEMPORARY_TO_COORDS_CLASS

        lda #5
        jml +

        +
        phy
        sta wR0

        ; Wait until any decomps finished
        lda bDecompressionArrayFlag,b
        bne _SEC

          ; Wait until the move engine is free
          lda aMovingMapSprites.wState,b
          cmp #0
          bne _SEC

            lda lR22+1
            sta lR18+1

            tya
            clc
            adc lR22
            sta lR18

            ldx #6

              -
              lda aMovingMapSprites.wActiveSpriteOffset,b,x
              cmp #$FFFF
              beq +

                dec x
                dec x
                bpl -

        _SEC
        ply
        dec y
        sec
        bra _End

        +
        lda wR0
        jsr rsDispatchEventUnitMoveHandler
        sty wR0

        pla
        clc
        adc wR0
        tay
        sty wActiveEventOffset,b

        clc
        
        _End
        rts

        .databank 0

      rsDispatchEventUnitMoveHandler ; 91/C56C

        .al
        .autsiz
        .databank ?

        ; Dispatches event unit move/load handler A via aEventUnitMoveHandlers

        ; Unit movement?

        phx
        asl a
        tax
        lda aEventUnitMoveHandlers,x
        sta lR23
        plx

        pea #<>(+)-1
        jmp (lR23)
        
        +
        rts

        .databank 0

      aEventUnitMoveHandlers ; 91/C57D

        .word <>rsEventSetupMovingSpriteByScript
        .word <>rsEventSetupMovingSprite
        .word <>rsEventSetupLoadUnitByGroup
        .word <>rsEventSetupLoadUnitDirect
        .word <>rsEventSetupMovingSpriteWithFollow
        .word <>rsEventSetupMovingSpriteWithClass

      rsEventCommandWaitUnitSpriteDecompressed ; 91/C589

        .al
        .autsiz
        .databank ?

        ; WAIT_UNIT_SPRITE_DECOMPRESSED

        lda bDecompressionArrayFlag,b
        bne _SEC

          lda aMovingMapSprites.wState,b
          cmp #0
          bne _SEC

            clc
            bra +

        _SEC
        dec y
        sec

        +
        rts

        .databank 0

      rsEventCommandWaitUntilMapSpritesHalting ; 91/C59C

        .al
        .autsiz
        .databank ?

        ; WAIT_UNTIL_MAP_SPRITES_HALTING

        phy
        ldx #6

        -
        lda aMovingMapSprites.wActiveSpriteOffset,b,x
        cmp #$FFFF
        bne +

          dec x
          dec x
          bpl -
          bra _End

        +
        lda #(`procEventWaitMapSpritesHalting)<<8
        sta lR44+1
        lda #<>procEventWaitMapSpritesHalting
        sta lR44
        jsl rlEventEngineCreateProc

        _End
        ply
        clc
        rts

        .databank 0

      rsEventCommandContinueFormMapSpriteHalt ; 91/C5BF

        .al
        .autsiz
        .databank ?

        ; CONTINUE_FORM_MAP_SPRITE_HALT

        phx
        phy
        ldy #6

          _Loop
          lda aMovingMapSprites.wActiveSpriteOffset,b,y
          cmp #$FFFF
          beq _Next

            tax
            lda aMoverSpriteFlags,b,x
            ora #$8000
            sta aMoverSpriteFlags,b,x

            tyx
            lda aMovingMapSprites.wMovingSound,b,x
            and #$FF00
            bne +

              lda aMovingMapSprites.wMovingSound,b,x
              jsl rlAssignMovingSpriteSoundChannel
              sta aMovingMapSprites.wMovingSound,b,x

            +
            jsl rlStartMovingSpriteSound

        _Next
        dec y
        dec y
        bpl _Loop

        ply
        plx
        rts

        .databank 0

      rsEventCommand2C ; 91/C5F4

        .al
        .autsiz
        .databank ?

        ; EVENT_2C

        phx
        phy
        ldy #6
        
          _Loop
          lda aMovingMapSprites.wActiveSpriteOffset,b,y
          cmp #$FFFF
          beq +

            tax
            stz aActiveSpriteSystem.aTypeOffset,b,x

          +
          dec y
          dec y
          bpl _Loop

        jsl rlClearMovingMapSpritesAndSound

        ply
        plx
        clc
        rts

        .databank 0

      rlClearMovingMapSpritesAndSound ; 91/C611

        .al
        .autsiz
        .databank ?

        ; Clears all 4 moving map sprite slots and resets map sprite sound panning

        lda #$FFFF
        sta aMovingMapSprites.wActiveSpriteOffset,b 
        sta aMovingMapSprites.wActiveSpriteOffset+2,b
        sta aMovingMapSprites.wActiveSpriteOffset+4,b
        sta aMovingMapSprites.wActiveSpriteOffset+6,b

        sep #$20
        lda #$10
        sta aSoundChannelFadeState.bMode,b
        rep #$20

        ldx #0
        jsl rlUpdateMapSpriteSoundPanning

        sep #$20
        lda #$10
        sta aSoundChannelFadeState2,b
        rep #$20

        ldx #3
        jsl rlUpdateMapSpriteSoundPanning
        rtl

        .databank 0

    .endsection EventCommandEventUnitsSection
