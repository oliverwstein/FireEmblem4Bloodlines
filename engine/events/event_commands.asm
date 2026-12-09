; The event script commands (aEventCommandPointers; see event_script_engine.asm),
; and the unnamed helpers only they use: BG modes and layers, map menu uploads,
; the world map dialogue slot, the simple map menu frame.


    .section EventCommandSection

      .al
      .xl

      rsEventCommand00 ; 91/BDD2

        .al
        .autsiz
        .databank ?

        ; EVENT_00

        phy
        lda [lR22],y
        and #$00FF
        pha

        lda #(`procEventNoOp)<<8
        sta lR44+1
        lda #<>procEventNoOp
        sta lR44

        jsl rlEventEngineCreateProc

        pla
        sta wR0

        pla
        clc
        adc wR0
        tay
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandJump ; 91/BDF4

        .al
        .autsiz
        .databank ?

        ; JUMP

        lda [lR22],y
        sec
        sbc lR22
        tay
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandJumpTrue ; 91/BDFF

        .al
        .autsiz
        .databank ?

        ; JUMP_TRUE

        lda wEventEngineTruthFlag,b
        bne +

          inc y
          inc y
          bra ++

        +
        lda [lR22],y
        sec
        sbc lR22
        tay

        +
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandJumpFalse ; 91/BE13

        .al
        .autsiz
        .databank ?

        ; JUMP_FALSE

        lda wEventEngineTruthFlag,b
        beq +

          inc y
          inc y
          bra ++

        +
        lda [lR22],y
        sec
        sbc lR22
        tay

        +
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandJumpRelativeTrue ; 91/BE27

        .al
        .autsiz
        .databank ?

        ; JUMP_RELATIVE_TRUE

        lda wEventEngineTruthFlag,b
        bne +

          inc y
          inc y
          bra ++

        +
        lda [lR22],y
        clc
        adc wActiveEventOffset,b
        tay

        +
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandJumpRelativeFalse ; 91/BE3C

        .al
        .autsiz
        .databank ?

        ; JUMP_RELATIVE_FALSE

        lda wEventEngineTruthFlag,b
        beq +

          inc y
          inc y
          bra ++

        +
        lda [lR22],y
        clc
        adc wActiveEventOffset,b
        tay

        +
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandTestPermanentFlagSet ; 91/BE51

        .al
        .autsiz
        .databank ?

        ; TEST_PERMANENT_FLAG_SET

        phy
        lda [lR22],y
        and #$00FF
        jsl rlCheckPermanentEventFlagSet

        lda #0
        rol a
        sta wEventEngineTruthFlag,b

        ply
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandTestFlagInChapterSet ; 91/BE69

        .al
        .autsiz
        .databank ?

        ; CHECK_FLAG_IN_CHAPTER_SET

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
          jsl rlCheckEventFlagSet

          lda #0
          rol a
          sta wEventEngineTruthFlag,b

        +
        ply
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandChangePaletteProc ; 91/BE94

        .al
        .autsiz
        .databank ?

        ; CHANGE_PALETTE_PROC

        phy

        lda #(`procEventCyclePalette)<<8
        sta lR44+1
        lda #<>procEventCyclePalette
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #6
        tay
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommand0A ; 91/BEAE

        .al
        .autsiz
        .databank ?

        ; EVENT_0A

        phb
        php
        phk
        plb
        phx
        phy

        jsl rlInitMapMenus
        jsl rlEnableMapMenuUploads
        jsl rlResetDialogueEngine

        ply
        plx
        plp
        plb

        clc
        rts

        .databank 0

      aEventScriptData91BEC6Unused ; 91/BEC6

        ; Unreferenced.

        .word $2000
        .word $4000
        .word $2B01
        .word $C00A
        .word $0B00
        .word $4880
        .word $7B01
        .word $C019

      rsEventCommand0B ; 91/BED6

        .al
        .autsiz
        .databank ?

        phy
        jsl rlDisableMapMenuUploads
        ply

        clc
        rts

        .databank 0

      rsEventCommandDialogue ; 91/BEDE

        .al
        .autsiz
        .databank ?

        ; DIALOGUE

        phy
        lda #0
        jsl rlDialogueUpdateSlotOffset

        lda #(`procDialogue)<<8
        sta lR44+1
        lda #<>procDialogue
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandCastleName ; 91/BEFD

        .al
        .autsiz
        .databank ?

        ; CASTLE_NAME

        phy
        lda #(`procCastleNamePopUp)<<8
        sta lR44+1
        lda #<>procCastleNamePopUp
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        inc y
        inc y
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandPlaySong ; 91/BF17

        .al
        .autsiz
        .databank ?

        phy
        lda [lR22],y
        and #$00FF
        sta wMusicID,b

        lda #(`procEventWaitMapBattleEnd)<<8
        sta lR44+1
        lda #<>procEventWaitMapBattleEnd
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        inc y
        sty wActiveEventOffset,b

        sec
        rts

        .databank 0

      rsEventCommand0F ; 91/BF35

        .al
        .autsiz
        .databank ?

        phy
        lda [lR22],y
        and #$00FF
        jsl rlPlaySoundEffect

        ply
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommand10 ; 91/BF46

        .al
        .autsiz
        .databank ?

        phy
        lda [lR22],y
        and #$00FF
        jsl rlPlaySoundEffect

        ply
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandPlaySFXByte ; 91/BF57

        .al
        .autsiz
        .databank ?

        ; PLAY_SFX_BYTE

        phy
        lda [lR22],y
        and #$00FF
        jsl rlPlaySoundEffect2

        ply
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandPlaySFXWord ; 91/BF68

        .al
        .autsiz
        .databank ?

        ; PLAY_SFX_WORD

        phy
        lda [lR22],y
        jsl rlSendSoundCommand

        ply
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandRestorePhaseMusic ; 91/BF77

        .al
        .autsiz
        .databank ?

        ; RESTORE_PHASE_MUSIC

        phy
        jsl rlResumePhaseMusic

        lda #(`procEventWaitMapBattleEnd)<<8
        sta lR44+1
        lda #<>procEventWaitMapBattleEnd
        sta lR44
        jsl rlEventEngineCreateProc

        ply
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandDialogueWithBG ; 91/BF90

        .al
        .autsiz
        .databank ?

        ; DIALOGUE_WITH_BG

        php
        phy

        lda #CONVERSATION_EXIT_COURTYARD
        sta wConversationExitMode,b

        lda #(`procDialogueWithBG)<<8
        sta lR44+1
        lda #<>procDialogueWithBG
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #6
        sta wActiveEventOffset,b

        tay
        plp

        clc
        rts

        .databank 0

      rsEventCommand15 ; 91/BFB2

        .al
        .autsiz
        .databank ?

        ; EVENT_15

        php
        phy

        lda #CONVERSATION_EXIT_TOWN
        sta wConversationExitMode,b

        lda #(`procDialogueWithBG)<<8
        sta lR44+1
        lda #<>procDialogueWithBG
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #6
        sta wActiveEventOffset,b

        tay
        plp

        clc
        rts

        .databank 0

      rsEventCommandLoverHomeCastle ; 91/BFD4

        .al
        .autsiz
        .databank ?

        php
        phy
        jsl rlTryStartLoverHomeCastleConversation

        lda #(`procEventDialogueWithBG)<<8
        sta lR44+1
        lda #<>procEventDialogueWithBG
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        sta wActiveEventOffset,b

        tay
        plp

        clc
        rts

        .databank 0

      rsEventCommandBerserkCast ; 91/BFF0

        .al
        .autsiz
        .databank ?

        ; BERSERK_CAST

        php
        phy

        lda #(`procEventBerserkCast)<<8
        sta lR44+1
        lda #<>procEventBerserkCast
        sta lR44
        jsl rlEventEngineCreateProc

        pla
        clc
        adc #2
        sta wActiveEventOffset,b

        tay
        plp

        clc
        rts

        .databank 0

      rsEventCommand19 ; 91/C00C

        .al
        .autsiz
        .databank ?

        ; EVENT_19

        phy
        jsl rlSetupUpperDialogueBox
        ply

        phy
        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1
        inc y
        inc y
        lda [lR22],y
        tax

        lda #(`aDecompressionBuffer)<<8
        sta lR19+1
        lda #<>aDecompressionBuffer
        sta lR19

        ; Routine does nothing
        jsl rlDialogueCastleNameStub

        pla
        clc
        adc #5
        tay
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommand1A ; 91/C03A

        .al
        .autsiz
        .databank ?

        ; EVENT_1A

        phy
        jsl rlUploadDialogueSlot0FontTiles
        ply

        clc
        rts

        .databank 0

      rsEventCommand1B ; 91/C042

        .al
        .autsiz
        .databank ?

        ; EVENT_1B

        phy
        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        jsl rlSetDialogueFontTilesPointer

        ply
        inc y
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommandChangeDialogue ; 91/C059

        .al
        .autsiz
        .databank ?

        ; CHANGE_DIALOGUE

        phy
        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1

        jsl rlSetDialogueActivePointer

        ply
        inc y
        inc y
        inc y
        sty wActiveEventOffset,b

        clc
        rts

        .databank 0

      rsEventCommand1D ; 91/C070

        .al
        .autsiz
        .databank ?

        ; EVENT_1D

        jsl rlEnableActiveSpriteEngine
        jsl rlClearMovingMapSpritesAndSound

        clc
        rts

        .databank 0

      rsEventCommandCreateHDMA ; 91/C07A

        .al
        .autsiz
        .databank ?

        ; CREATE_HDMA

        phy
        lda [lR22],y
        sta lR44
        inc y
        lda [lR22],y
        sta lR44+1

        jsl rlHDMAEngineCreateEntry

        pla
        clc
        adc #3
        sta wActiveEventOffset,b
        tay

        clc
        rts

        .databank 0

      rsEventCommand20 ; 91/C093

        .al
        .autsiz
        .databank ?

        ; EVENT_20

        php
        phy
        jsl rlActiveSpriteEngineReset
        jsl rlEnableActiveSpriteEngine
        jsl rlActiveSpriteEngineRenderOnScreenOnly
        jsl rlActiveSpriteEngineSetFlag2000

        lda [lR22],y
        sta lR18
        inc y
        lda [lR22],y
        sta lR18+1
        inc y
        inc y

        lda [lR22],y
        sta wR1
        inc y
        inc y
        lda [lR22],y
        sta wR0

        jsl rlDMAByPointer

        pla
        clc
        adc #7
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rsEventCommandCreateSprite ; 91/C0CA

        .al
        .autsiz
        .databank ?

        ; CREATE_SPRITE

        php
        phy
        lda [lR22],y
        sta lR44
        inc y
        lda [lR22],y
        sta lR44+1

        inc y
        inc y
        lda [lR22],y
        tax

        inc y
        inc y
        lda [lR22],y
        tay

        jsl rlActiveSpriteEngineCreateSpriteHighestSlot

        pla
        clc
        adc #7
        sta wActiveEventOffset,b
        tay

        plp
        clc
        rts

        .databank 0

      rlEventCommandUnused91C0EF ; 91/C0EF

        .al
        .autsiz
        .databank ?

        ; Unreferenced stub (php/rep #$30/plp/rtl)

        php
        rep #$30
        plp
        rtl

        .databank 0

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

    .endsection EventCommandSection


    .section EventNoOp80B63FSection

      .al
      .xl

      rlEventNoOp80B63F ; 80/B63F

        .al
        .xl
        .autsiz
        .databank ?

        ; No-op stub (rtl) called from event proc

        rtl

        .databank 0

        ; 80/B640

      rsEventUnusedStub80B640 ; 80/B640

        ; Unreferenced: a lone rts.

        rts

    .endsection EventNoOp80B63FSection


    .section SetMapBGModeAndLayerPositionsSection

      .al
      .xl

      rlSetMapBGModeAndLayerPositions ; 80/C32C

        .al
        .autsiz
        .databank ?

        ; Sets BGMODE $09 and calls rlSetLayerPositionsAndSizes

        php
        sep #$20
        lda #$09
        sta bBufferBGMODE
        rep #$20

        lda #0
        sta wR1
        sta wR2
        lda #$8000 >> 1
        sta wR3
        sta wR4
        lda #$C000 >> 1
        sta wR5
        lda #$A000 >> 1
        sta wR6
        lda #$A800 >> 1
        sta wR7
        lda #$B000 >> 1
        sta wR8
        jsl rlSetLayerPositionsAndSizes
        plp
        rtl

        .databank 0

    .endsection SetMapBGModeAndLayerPositionsSection


    .section SetMode3LayerPositionsSection

      .al
      .xl

      rlSetMode3LayerPositions ; 80/C35D

        .al
        .autsiz
        .databank ?

        ; Sets BGMODE $03, BG1SC/BG2SC 0, and calls rlSetLayerPositionsAndSizes

        php
        sep #$20
        lda #3
        sta BGMODE,b
        sta bBufferBGMODE
        lda #0
        sta BG1SC,b
        sta bBufferBG1SC
        sta BG2SC,b
        sta bBufferBG2SC
        rep #$20

        lda #$2000 >> 1
        sta wR1
        sta wR2
        lda #$0000 >> 1
        sta wR3
        sta wR4
        lda #$0000 >> 1
        sta wR5
        lda #$E000 >> 1
        sta wR6
        sta wR7
        lda #$0000 >> 1
        sta wR8
        jsl rlSetLayerPositionsAndSizes
        plp
        rtl

        .databank 0

        ; 80/C39A

    .endsection SetMode3LayerPositionsSection


    .section RunMapMenuUploadIfEnabledSection

      .al
      .xl

      rlRunMapMenuUploadIfEnabled ; 85/8728

        .al
        .autsiz
        .databank ?

        ; Uploads dirty map menu rows if needed and runs rlMapMenuVBlankUpload when bMapMenuFlags allows

        phb
        php
        phk
        plb
        lda bMapMenuFlags,b
        bit #$0080
        beq _End

          bit #$0020
          bne _End

            lda wChapterFlags,b
            bit #$0001
            beq +

              jsr rsUploadDirtyMapMenuRows
              lda #$0001
              trb wChapterFlags,b

            +
            jsl rlMapMenuVBlankUpload

        _End
        plp
        plb
        rtl

        .databank 0

        ; 85/8751

    .endsection RunMapMenuUploadIfEnabledSection


    .section UploadDirtyMapMenuRowsSection

      .al
      .xl

      rsUploadDirtyMapMenuRows ; 85/8D18

        .al
        .xl
        .autsiz
        .databank ?

        ; DMAs dirty map menu tilemap rows (wMapMenuDirtyTop..Bottom) to VRAM $5400

        phb
        php
        phk
        plb
        .databank $85
        lda wMapMenuDirtyTop,b
        cmp wMapMenuDirtyBottom,b
        bcs _8D5F
        lda wMapMenuDirtyTop,b
        cmp #$0020
        bcs _8D5F
        lda wMapMenuDirtyBottom,b
        cmp #$0020
        bcs _8D5F
        lda #$7E7B
        sta lR18+1
        lda wMapMenuDirtyTop,b
        xba
        lsr a
        lsr a
        pha
        clc
        adc #$7B88
        sta lR18
        lda wMapMenuDirtyBottom,b
        sec
        sbc wMapMenuDirtyTop,b
        inc a
        xba
        lsr a
        lsr a
        sta wR0
        pla
        lsr a
        clc
        adc #$5400
        sta wR1
        jsl rlDMAByPointer

        _8D5F
        plp
        plb
        .databank ?
        rts

        .databank 0

        ; 85/8D62

    .endsection UploadDirtyMapMenuRowsSection


    .section InitWorldMapDialogueSlotSection

      .al
      .xl

      rlInitWorldMapDialogueSlot ; 8B/91F6

        .al
        .autsiz
        .databank ?

        ; Initializes aDialogue slot for BG3 overlay / world-map dialogue at VRAM $9000

        lda #DialogueStatusPreventASpeedUp
        tsb aDialogue.wStatus,b

        lda #3
        sta aDialogue.wTextSpeed,b
        lda #2
        sta aDialogue.wTextSound,b

        lda wCurrentChapter,b
        cmp #-1
        bne +

          lda #4
          sta aDialogue.wSlowScrollRate,b
          lda #6
          sta aDialogue.wTextSpeed,b
          lda #0
          sta aDialogue.wTextSound,b

        +
        lda #2
        sta aDialogue.wMode,b
        lda #(4 << 8 | 30)
        sta aDialogue._Slot[0].wDisplayArea,b,x
        lda #$9000 >> 1
        sta aDialogue._Slot[0].wVRAMAddress,b,x
        lda #(`aBG3TilemapBuffer)<<8
        sta aDialogue._Slot[0].lBGBufferPosition+1,b,x
        lda #<>aBG3TilemapBuffer
        sta aDialogue._Slot[0].lBGBufferPosition,b,x

        ; Is this supposed to be X indexed?
        lda #TilemapEntry($100, 0, true, false, false)
        sta aDialogue.wBaseTile,b,x
        lda #$1604
        sta wR1

        sep #$20
        lda #0
        sta wR0+1
        xba
        lda wR1
        sta wR0
        lda wR1+1
        xba
        rep #$20

        lsr a
        lsr a
        clc
        adc wR0
        sta wR0

        ldx aDialogue.wSlotOffset,b
        lda #(`aBG3TilemapBuffer)<<8
        sta aDialogue._Slot[0].lBGBufferPosition+1,b,x
        lda #<>aBG3TilemapBuffer
        clc
        adc wR0
        sta aDialogue._Slot[0].lBGBufferPosition,b,x
        rtl

        .databank 0

      rlWorldMapDialogueHDMA ; 8B/9275

        .al
        .autsiz
        .databank ?

        ; Builds HDMA table for BG3 overlay / world-map dialogue

        php
        lda #$7E00
        sta $24+1
        ldy #$FF00

        lda aDialogue.wFreeHDMATable,b
        and #$0001
        bne +

        ldy #$FF80
        
        +
        sty $24

        ldy #0
        lda $18D4,b
        sec
        sbc #$8388
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        pha

        asl a
        asl a
        asl a
        cmp #$007F
        bcc +
        beq +

        pha
        lda $87
        sta $00
        lda $89
        sta $02
        lda #$007F
        jsl rlDialogueWriteHDMADataEntry
        pla
        sec
        sbc #$007F
        
        +
        pha
        lda $87
        sta $00
        lda $89
        sta $02
        pla
        jsl rlDialogueWriteHDMADataEntry
        jsl rlDialogueGetSlot1BoxPixelHeight
        sta $27
        sec
        sbc #$0010
        cmp $18E1,b
        bcs _9352

        sta $2D
        lda #$0100
        clc
        adc #0
        sta $00

        lda $27
        tax
        lda $18E1,b
        sec
        sbc $2D
        jsl rlDivideWR13ByWR14
        txa
        beq _9352

        sta $2A
        clc
        adc #0
        sta $02
        lda $27
        sec
        sbc $2A
        jsl rlDialogueWriteHDMADataEntry
        lda $2A
        cmp #$0010
        bcc +

        lda #$0100
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc #0
        sta $02

        lda $2A
        and #$FFF0
        jsl rlDialogueWriteHDMADataEntry

        +
        lda $2A
        and #$000F
        sta $2A
        beq _9366
        
        -
        lda #$0100
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc #0
        sta $02
        lda #1
        jsl rlDialogueWriteHDMADataEntry
        dec $2A
        bne -
        bra _9366
        
        _9352
        lda #$0100
        clc
        adc #0
        sta $00
        lda #0
        sta $02
        lda $27
        jsl rlDialogueWriteHDMADataEntry
        
        _9366
        pla
        clc
        adc $18DC,b
        sta $00

        lda aDialogue.wStatus,b
        bit #$1000
        bne +

        jml rlWorldMapDialogueHDMA._942F
        
        +
        lda $18ED,b
        sec
        sbc #$8388
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        sec
        sbc $00
        asl a
        asl a
        asl a
        pha
        lda $87
        sta $00
        lda $89
        sta $02
        pla
        jsl rlDialogueWriteHDMADataEntry
        jsl rlDialogueGetSlot2BoxPixelHeight
        sta $27
        sec
        sbc #$0010
        cmp $18FA,b
        bcs _941D

        sta $2D
        lda $87
        clc
        adc #0
        sta $00
        lda $27
        tax
        lda $18FA,b
        sec
        sbc $2D
        jsl rlDivideWR13ByWR14
        txa
        beq _941D

        sta $2A
        clc
        adc $89
        sta $02
        lda $27
        sec
        sbc $2A
        jsl rlDialogueWriteHDMADataEntry

        lda $2A
        cmp #$0010
        bcc +

        lda $87
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc $89
        sta $02
        lda $2A
        and #$FFF0
        jsl rlDialogueWriteHDMADataEntry
        
        +
        lda $2A
        and #$000F
        sta $2A
        beq _942F
        
        -
        lda $87
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc $89
        sta $02
        lda #1
        jsl rlDialogueWriteHDMADataEntry
        dec $2A
        bne -
        bra _942F
        
        _941D
        lda $87
        clc
        adc #0
        sta $00
        lda $89
        sta $02
        lda $27
        jsl rlDialogueWriteHDMADataEntry
        
        _942F
        lda #1
        pha
        lda #$0100
        sta $00
        lda #0
        sta $02
        pla
        jsl rlDialogueWriteHDMADataEntry
        lda #0
        sta [$24],y
        plp
        rtl

        .databank 0

        ; 8B/9449

    .endsection InitWorldMapDialogueSlotSection


    .section FillAndUploadBG3TilemapSection

      .al
      .xl

      rlFillAndUploadBG3Tilemap ; 91/A7BC

        .al
        .autsiz
        .databank ?

        ; Fills aBG3TilemapBuffer with A, DMAs to VRAM $B000, and disables map menu uploads

        ; A = fill value

        php
        ldx #$07FE

          -
          sta aBG3TilemapBuffer,x
          dec x
          dec x
          bpl -

        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $0800, $80, $B000

        nop
        nop
        nop
        nop
        jsl rlDisableMapMenuUploads
        plp
        rtl

        .databank 0

    .endsection FillAndUploadBG3TilemapSection


    .section EnableMapMenuLayerFlagsSection

      .al
      .xl

      rlEnableMapMenuLayerFlags ; 91/A7DF

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets $0084 in bMapMenuFlags

        php
        rep #$30
        lda #$0084
        tsb bMapMenuFlags,b
        plp
        rtl

        .databank 0

        ; 91/A7EA

    .endsection EnableMapMenuLayerFlagsSection


    .section Unreferenced91A7EASection

      .al
      .xl

      rlFreeNonDemoEventProcs ; 91/A7EA

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced; frees all procs except $8865 and resets wEventProcBanks

        ldx #$001E

        _A7ED
        lda aProcSystem.aHeaderTypeOffset,b,x
        cmp #$8865
        beq _A808
        lda #$FFFF
        sta wEventProcBanks,b,x
        lda aProcSystem.aHeaderTypeOffset,b,x
        beq _A808
        phx
        txa
        lsr a
        jsl rlProcEngineFreeProcByIndex
        plx

        _A808
        dec x
        dec x
        bpl _A7ED
        rtl

        .databank 0

        ; 91/A80D

    .endsection Unreferenced91A7EASection


    .section InitEventSimpleMapMenuFrameSection

      .al
      .xl

      rlInitEventSimpleMapMenuFrame ; 91/A9BB

        .al
        .autsiz
        .databank ?

        ; Loads map menu data, clears map menu tiles, and draws aEventSimpleMapMenuFrameTiles

        jsl rlLoadMapMenuData

        lda #$2000
        sta aCurrentTilemapInfo.wBaseTile,b
        lda #$00FF
        sta wMapMenuTransparentTile,b
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles

        lda #(`aEventSimpleMapMenuFrameTiles)<<8
        sta lR18+1
        lda #<>aEventSimpleMapMenuFrameTiles
        sta lR18
        jsl rlDrawMapMenuSimpleFrame
        rtl

        .databank 0

      aEventSimpleMapMenuFrameTiles ; 91/A9E4

        .word $6106
        .word $2107
        .word $2106
        .word $6108
        .word $2108
        .word $E106
        .word $A107

        .word $A106

      rlDrawFiveDigitNumberInWR4 ; 91/A9F4

        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced; draws A as five digits with lR19 pointing at wR4

        ; Unreferenced: draws the number in A as five digits (rsSplitNumberIntoFiveDigits,
        ; rsDrawFiveDigitNumber) with lR19 pointing at wR4.

        sta wR3
        lda lR19
        pha
        lda lR19+1
        pha
        lda #(`wR4)<<8
        sta lR19+1
        lda #<>wR4
        sta lR19
        lda wR3
        jsr rsSplitNumberIntoFiveDigits
        jsr rsDrawFiveDigitNumber
        pla
        sta lR19+1
        pla
        sta lR19
        rtl

        .databank 0

        ; 91/AA15

    .endsection InitEventSimpleMapMenuFrameSection
