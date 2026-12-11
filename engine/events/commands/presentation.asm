; Event script commands (aEventCommandPointers; see engine/events/event_script_engine.asm):
; Dialogue, the castle name, music and sound, HDMA and event sprites.
; The groups follow each other in bank $91 in the order of engine/events/commands/
; in build.asm (EventCommand...Section).


    .section EventCommandPresentationSection

      .al
      .xl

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

    .endsection EventCommandPresentationSection
