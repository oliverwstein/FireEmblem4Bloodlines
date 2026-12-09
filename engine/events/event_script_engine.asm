; The event script interpreter (see chapter_events.asm): starting a script
; (rlStartChapterEventByID, rlStartEventScript), the event engine's states run from
; its per-frame hook (rsRunEventEngineState: begin a script, run its commands), the
; command table and dispatch (aEventCommandPointers, rlRunEventCommand), the procs
; a script starts and waits on, the script loop, and clearing the engine's state,
; procs and sprites (rlResetEventAndSpriteState) and the map menus a script opened
; (rlClearEventMenuWindowList). The section of rsEventFindFreeProcSlot also holds
; procEventCyclePalette.


    .section StartChapterEventByIDSection

      .al
      .xs

      rlStartChapterEventByID ; 80/C1CB

        .al
        .autsiz
        .databank ?

        ; Validates A < $0232 and wEventEngineFlags==0, reads aEventPointers, starts script via rlStartEventScript

        phb
        sta wR0

        lda wEventEngineFlags,b
        bne _SEC

          stz wEventEngineState,b

          lda wR0
          cmp #$0232
          bcs _SEC

            sta wEventChapterIDTemp,b
            asl a
            clc
            adc wEventChapterIDTemp,b
            tax

            lda aEventPointers,x
            sta lR18
            lda aEventPointers+1,x
            sta lR18+1
            jsl rlStartEventScript
            clc
            bra +

        _SEC
        sec

        +
        plb
        rtl

        .databank 0

      rlStartEventScript ; 80/C1FC

        .al
        .autsiz
        .databank ?

        ; Writes lR18 to lActiveEventPointer, zeroes wActiveEventOffset, sets wEventEngineFlags=9

        phb
        lda lR18
        sta lActiveEventPointer,b
        lda lR18+1
        sta lActiveEventPointer+1,b

        stz wActiveEventOffset,b

        lda #9
        sta wEventEngineFlags,b
        plb
        rtl

        .databank 0

        ; 80/C212

    .endsection StartChapterEventByIDSection


    .section ResetEventEngineSection

      .al
      .xl

      rlResetEventEngine ; 91/A3AB

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; The event engine's reset hook (aEventEngineMainActionTable): resets the dialogue engine, the active sprites and the event procs, and clears the event engine's state.

        php
        rep #$20
        jsl rlResetDialogueEngine
        jsl rlActiveSpriteEngineReset
        jsr rsEventEngineClearProcs
        stz wEventEngineState,b
        stz wEventEngineState171E,b
        stz wActiveEventOffset,b
        stz wEventChapterIDTemp,b
        stz wEventEngineFlags,b
        stz aMovingMapSprites.wState,b
        stz $17BA,b
        stz $17BC,b
        sep #$20
        lda #$00
        sta bBufferTM
        plp
        rtl

        .databank 0

        ; 91/A3D9

    .endsection ResetEventEngineSection


    .section EventEngineMainLoopSection

      .al
      .xl

      rlEventEngineMainLoop ; 91/A3D9

        ; Found through fe4.cdl.
        .al
        .xl
        .autsiz
        .databank ?

        ; The event engine's per-frame hook (aEventEngineMainActionTable).

        jsr rsRunEventEngineState
        rtl

        .databank 0

      rlEventEngineStub ; 91/A3DD

        .al
        .xl
        .autsiz
        .databank ?

        rtl

        .databank 0

        ; 91/A3DD

    .endsection EventEngineMainLoopSection


    .section RunEventEngineStateSection

      .al
      .xl

      rsRunEventEngineState ; 91/A3DE

        .al
        .xl
        .autsiz
        .databank ?

        ; While an event runs (wEventEngineFlags bit 0), runs the routine for wEventEngineState from aEventEngineStateRoutines: 0 begin the script, 1 run its commands, 2 end it.

        php
        lda wEventEngineFlags,b
        bit #$0001
        beq _A400
        lda wEventEngineState,b
        asl a
        clc
        adc wEventEngineState,b
        tax
        lda aEventEngineStateRoutines,x
        sta lR19
        lda aEventEngineStateRoutines+1,x
        sta lR19+1
        jsl rlJumpToLongR19

        _A400
        plp
        rts

        .databank 0

        ; 91/A402

      rlJumpToLongR19 ; 91/A402

        .al
        .xl
        .autsiz
        .databank ?

        jml [lR19]

        .databank 0

        ; 91/A405

    .endsection RunEventEngineStateSection


    .section Data91A405Section

      .al
      .xl

      aEventEngineStateRoutines ; 91/A405

        ; Read by rsRunEventEngineState.

        .long rlEventEngineBeginScript   ; 0
        .long rlRunEventCommand         ; 1
        .long rlResetEventAndSpriteState ; 2: end

        ; 91/A40E

    .endsection Data91A405Section


    .section EventScriptEngineSection

      .al
      .xl

      rlEventEngineBeginScript ; 91/A40E

        .al
        .autsiz
        .databank ?

        ; Event engine state 0, the frame after rlStartEventScript: moves to state 1,
        ; clears the event's menu windows, records the skip point (rsGetEventLength),
        ; frees the event procs, the moving map sprites and every active sprite, and runs
        ; the script's first commands at once.

        php
        rep #$30
        inc wEventEngineState,b
        jsl rlZeroEventMenuWindowList
        jsr rsGetEventLength
        jsl rlEventEngineFreeAllProcs
        jsl rlClearMovingMapSpritesAndSound
        jsl rlActiveSpriteEngineClearAllSprites

        lda wGameStateRoutine1,b
        sta wEventSavedGameStateRoutine1,b

        stz wR26

        lda #0
        sta aMovingMapSprites.wState,b

        lda #8
        trb wEventEngineFlags,b

        plp
        jml rlRunEventCommand

        .databank 0

      rsEventEngineClearProcs ; 91/A440

        .al
        .autsiz
        .databank ?

        php
        phx
        ldx #size(wEventProcBanks)-2
        
          -
          lda #$FFFF
          sta wEventProcBanks,b,x
          stz wEventProcOffsets,b,x
          dec x
          dec x
          bpl -

        plx
        plp
        rts

        .databank 0

      rlEventEngineCreateProc ; 91/A455

        .al
        .autsiz
        .databank ?

        ; Creates the proc at lR44 (rlProcEngineCreateProc) and records its definition
        ; under its slot in wEventProcOffsets/wEventProcBanks, so the event engine can
        ; wait for it (rsEventEnginePollBlockingProcs), and sets wEventEngineFlags $0004.
        ; The carry is not checked: with all 16 slots taken, the record goes under the index
        ; left in A (normally the definition offset in slot 0), outside the table.

        php
        lda lR44
        pha
        lda lR44+1
        pha

        jsl rlProcEngineCreateProc
        tax

        pla
        sta lR44+1
        pla
        sta lR44

        lda lR44+1
        and #$FF00
        xba
        sta wEventProcBanks,b,x
        lda lR44
        sta wEventProcOffsets,b,x

        lda #$0004
        tsb wEventEngineFlags,b

        plp
        rtl

        .databank 0

      rlEventEngineFreeProc ; 91/A47D

        .al
        .autsiz
        .databank ?

        ; Frees the running proc (aProcSystem.wOffset).

        php
        ldx aProcSystem.wOffset,b
        jsl rlProcEngineFreeProc
        plp
        rtl

        .databank 0

      rlEventEngineFreeAllProcs ; 91/A487

        .al
        .autsiz
        .databank ?

        php

        rep #$30
        ldx #size(wEventProcOffsets)-2

          -
          lda wEventProcBanks,b,x
          cmp #$FFFF
          beq +

            phx
            txa
            lsr a
            jsl rlProcEngineFreeProcByIndex
            plx

            lda #$FFFF
            sta wEventProcBanks,b,x
            stz wEventProcOffsets,b,x

          +
          dec x
          dec x
          bpl -

        plp
        rtl

        .databank 0

      rlEventEngineMarkProcNonBlocking ; 91/A4AC

        .al
        .autsiz
        .databank ?

        ; Marks event proc X non-blocking ($0200) in wEventProcBanks; returns carry set if $0400 is set

        php
        rep #$30
        lda wEventProcBanks,b,x
        bit #$0200
        beq +

        bit #$0400
        beq ++

        plp
        sec
        rtl

        +
        ora #$0200
        sta wEventProcBanks,b,x

        +
        plp
        clc
        rtl

        .databank 0

      rsEventEnginePollBlockingProcs ; 91/A4C8

        .al
        .autsiz
        .databank ?

        ; Polls blocking event procs in wEventProcBanks and clears finished slots: a slot
        ; whose proc slot no longer holds the same proc definition has ended. Sets $0002
        ; of wEventEngineFlags if no blocking proc is still alive. The table is indexed
        ; like the proc engine's 16 slots.

        lda #$0002
        tsb wEventEngineFlags,b

        ldx #(16 - 1) *2
        
        _Loop
        lda wEventProcBanks,b,x
        cmp #$FFFF
        beq _Next

        lda wEventProcBanks,b,x
        bit #$0200
        bne _Next

        lda wEventProcOffsets,b,x
        cmp aProcSystem.aHeaderTypeOffset,b,x
        bne +

        lda wEventProcBanks,b,x
        and #$00FF
        cmp aProcSystem.aHeaderTypeBank,b,x
        beq ++

        +
        lda #$FFFF
        sta wEventProcBanks,b,x
        stz wEventProcOffsets,b,x

        _Next
        dec x
        dec x
        bpl _Loop

        rts

        +
        lda #$0002
        trb wEventEngineFlags,b
        bra _Next

        .databank 0

      aEventCommandPointers ; 91/A50A

        .word <>rsEventCommand00
        .word <>rsEventCommand01
        .word <>rsEventCommandJump
        .word <>rsEventCommandJumpTrue
        .word <>rsEventCommandJumpFalse
        .word <>rsEventCommandJumpRelativeTrue
        .word <>rsEventCommandJumpRelativeFalse
        .word <>rsEventCommandTestPermanentFlagSet
        .word <>rsEventCommandTestFlagInChapterSet
        .word <>rsEventCommandChangePaletteProc
        .word <>rsEventCommand0A
        .word <>rsEventCommand0B
        .word <>rsEventCommandDialogue
        .word <>rsEventCommandCastleName
        .word <>rsEventCommandPlaySong
        .word <>rsEventCommand0F
        .word <>rsEventCommand10
        .word <>rsEventCommandPlaySFXByte
        .word <>rsEventCommandPlaySFXWord
        .word <>rsEventCommandRestorePhaseMusic
        .word <>rsEventCommandDialogueWithBG
        .word <>rsEventCommand15
        .word <>rsEventCommandLoverHomeCastle
        .word <>rsEventCommandBerserkCast
        .word $0000               ; $18
        .word <>rsEventCommand19
        .word <>rsEventCommand1A
        .word <>rsEventCommand1B
        .word <>rsEventCommandChangeDialogue
        .word <>rsEventCommand1D
        .word $0000               ; $1E
        .word <>rsEventCommandCreateHDMA
        .word <>rsEventCommand20
        .word <>rsEventCommandCreateSprite
        .word <>rsEventCommandMoveTemporaryToCoords
        .word <>rsEventCommandLoadUnitByGroup
        .word <>rsEventCommandLoadUnitDirect
        .word <>rsEventCommandMoveTemporaryToCoordsFollow
        .word <>rsEventCommandMoveTemporaryToCoordsClass
        .word <>rsEventCommandMoveTemporaryByScript
        .word <>rsEventCommandLoadUnitByGroupSilent
        .word <>rsEventCommandWaitUnitSpriteDecompressed
        .word <>rsEventCommandWaitUntilMapSpritesHalting
        .word <>rsEventCommandContinueFormMapSpriteHalt
        .word <>rsEventCommand2C
        .word <>rsEventCommandChangePalette
        .word <>rsEventCommandPaletteSwap
        .word <>rsEventCommandStoreWord
        .word <>rsEventCommand30
        .word <>rsEventCommand31
        .word <>rsEventCommand32
        .word <>rsEventCommandResetSpriteEngine
        .word <>rsEventCommandPause
        .word <>rsEventCommand35
        .word <>rsEventCommand36
        .word <>rsEventCommand37
        .word <>rsEventCommand38
        .word <>rsEventCommandSetCursorToEventUnitSlot1
        .word <>rsEventCommandSetCameraPosition
        .word <>rsEventCommandReloadMapScreen
        .word <>rsEventCommand3C
        .word <>rsEventCommand3D
        .word <>rsEventCommand3E
        .word <>rsEventCommandScriptedMapScroll
        .word <>rsEventCommandMapScroll
        .word <>rsEventCommandMapScrollToEventUnitSlot1
        .word <>rsEventCommandFillEventUnitSlot
        .word <>rsEventCommandFillEventUnitSlotByCoords
        .word <>rsEventCommandFactionUnitDeath
        .word <>rsEventCommandRunASM
        .word <>rsEventCommandFadeInByTimer
        .word <>rsEventCommandFadeOutByTimer
        .word <>rsEventCommand48
        .word <>rsEventCommand49
        .word <>rsEventCommandRunEventCondition
        .word <>rsEventCommandSetFlagIfInChapter
        .word <>rsEventCommandUnsetFlagIfInChapter
        .word <>rsEventCommandRunEventConditionUnskippable
        .word <>rsEventCommand4E
        .word <>rsEventCommandWMFadeIn
        .word <>rsEventCommandWMFadeOut
        .word <>rsEventCommandWMScroll
        .word <>rsEventCommandWMMarker
        .word <>rsEventCommandWMClearMarker
        .word <>rsEventCommandWMLoadPortrait
        .word <>rsEventCommandWMFadeInPortrait
        .word <>rsEventCommandWMFadeOutPortrait
        .word <>rsEventCommandWMMovePortrait
        .word <>rsEventCommandWMDialogue
        .word <>rsEventCommand59
        .word <>rsEventCommandWMClearDialogue
        .word <>rsEventCommandWMHighlight
        .word <>rsEventCommandWMClearHighlight
        .word <>rsEventCommandDemoAllowSkip
        .word <>rsEventCommandOpenTitleScreen
        .word $0000               ; $5F

      rlRunEventCommand ; 91/A5CA

        .al
        .autsiz
        .databank `aEventCommandPointers

        ; Event engine state 1, every frame: returns at once while an event proc the script
        ; is waiting for is alive. Otherwise runs commands from wActiveEventOffset until one
        ; returns carry set or a YIELD ($FD), stepping over SKIP_POINT ($FEFE); END_EVENT
        ; ($FFFF) sets state 2.

        phb
        php
        phk
        plb

        jsr rsEventEngineCheckProcsDone
        bcc _End

          lda lActiveEventPointer+1,b
          sta lR22+1
          lda lActiveEventPointer,b
          sta lR22

          ldy wActiveEventOffset,b
          bra _A5FC

            _Loop
            inc y
            sty wActiveEventOffset,b

            phy
            asl a
            tay

            lda aEventCommandPointers,y
            ply

            sta lR23
            pea #<>(+)-1
            jmp (lR23)

            +
            bcc _A5FC

              sty wActiveEventOffset,b
              bra _End

          _A5FC
          lda [lR22],y
          cmp #$FEFE
          bne +

            inc y
            inc y
            sty wActiveEventOffset,b
            lda [lR22],y

          +
          cmp #$FFFF
          bne +

            lda #2
            sta wEventEngineState,b
            bra _End

          +
          and #$00FF
          cmp #$00FD
          bne _Loop

          inc y
          sty wActiveEventOffset,b

        _End
        stz wMovingMapSpriteActiveMask,b

        plp
        plb
        rtl

        .databank 0

      rsEventEngineCheckProcsDone ; 91/A629

        .al
        .autsiz
        .databank ?

        ; Polls blocking event procs when $0004 is set in wEventEngineFlags; carry set when all done

        lda wEventEngineFlags,b
        bit #$0004
        beq _SEC

          jsr rsEventEnginePollBlockingProcs

          lda #$0002
          bit wEventEngineFlags,b
          beq _CLC

            ora #$0004
            trb wEventEngineFlags,b

        _SEC
        sec
        bra +
        
        _CLC
        clc
        
        +
        rts

        .databank 0

      rsGetEventLength ; 91/A647

        .al
        .autsiz
        .databank ?

        php
        lda lActiveEventPointer,b
        sta lR22
        lda lActiveEventPointer+1,b
        sta lR22+1
        ldy #0

        -
        lda [lR22],y
        cmp #$FEFE
        beq ++

          cmp #$FFFF
          beq +

            inc y
            bra -

          +
          stz wActiveEventLength,b
          bra _End

        +
        inc y
        inc y
        sty wActiveEventLength,b

        _End
        plp
        rts

        .databank 0

    .endsection EventScriptEngineSection


    .section EventCleanupSection

      .al
      .xl

      rsClearEventUIAndProcs ; 91/A670

        .al
        .autsiz
        .databank ?

        ; Clear fades, main-loop fade proc, unit/terrain/map windows, and dialogue HDMA.
        ; Only rsCheckSkipActiveEventUnused calls it.

        php
        jsl rlClearAllFadeProcs
        lda #(`procMainLoopChangeFade)<<8
        sta lR44+1
        lda #<>procMainLoopChangeFade
        sta lR44
        jsl rlProcEngineFindProc
        bcc +

          txa
          lsr a
          jsl rlProcEngineFreeProcByIndex

        +
        jsl rlClearUnitWindowAndTerrainWindowProcs
        jsl rlShowMapWindows
        jsl rlClearDialogueStatusAndTimers
        jsl rlDialogueFreeHDMA
        plp
        rts

        .databank 0

      rsCheckSkipActiveEventUnused ; 91/A69D

        .al
        .autsiz
        .databank ?

        ; Unreferenced (nothing calls it, and the CDL never ran it). On a Start press,
        ; before the script's SKIP_POINT, clears the fades, windows and event procs and
        ; moves the script to the offset after the skip point; returns carry set.

        lda wJoy1New
        bit #JOY_Start
        beq _CLC

          ldy wActiveEventOffset,b
          cpy wActiveEventLength,b
          bcs _CLC

            jsr rsClearEventUIAndProcs
            jsl rlEventEngineFreeAllProcs
            stz wGameStateRoutine1,b
            ldy wActiveEventLength,b
            sty wActiveEventOffset,b
            sec
            rts

        _CLC
        clc
        rts

        .databank 0

      rlResetEventAndSpriteState ; 91/A6C0

        .al
        .autsiz
        .databank ?

        ; Clear event flags $171A-$171E, offset, event procs, active sprites, and map sprite sound

        php
        rep #$30
        stz wEventEngineFlags,b
        stz wEventEngineState,b
        stz wEventEngineState171E,b
        stz wActiveEventOffset,b
        jsl rlEventEngineFreeAllProcs
        jsl rlActiveSpriteEngineClearAllSprites
        jsl rlStopMapSpriteSounds
        plp
        rtl

        .databank 0

    .endsection EventCleanupSection


    .section EventMenuWindowListSection

      .al
      .xl


      rlClearEventMenuWindowList ; 91/A788

        .al
        .autsiz
        .databank ?

        ; Remove open map menus tracked in 9-entry table at $7E93AA

        phx
        ldx #$0018

        _Loop
        lda $7E93AA,x
        beq _Next

          sta lMapMenuRAMEntryPointer,b
          phx
          jsl rlRemoveMapMenu
          plx
          lda #0
          sta lMapMenuRAMEntryPointer,b,x

        _Next
        dec x
        dec x
        dec x
        bpl _Loop

        plx
        rtl

        .databank 0

      rlZeroEventMenuWindowList ; 91/A7A8

        .al
        .autsiz
        .databank ?

        ; Zero the 27-byte 9-entry event map-menu table at $7E93AA

        phb
        phx

        ldx #24
        lda #0

          -
          sta $7E93AA,x
          dec x
          dec x
          dec x
          bpl -

        plx
        plb
        rtl

        .databank 0

        ; 91/A7BC

    .endsection EventMenuWindowListSection


    .section EventScriptLoopStepSection

      .al
      .xl

      rsEventScriptLoopStep ; 82/932C

        .al
        .autsiz
        .databank ?

        ; Executes one iteration of the looped event subroutine and restores script pointer

        php
        lda aProcSystem.aBody2,b,x
        beq _SEC

          cmp #$00FF
          beq +

            dec a
            sta aProcSystem.aBody2,b,x

          +
          lda lActiveEventPointer,b
          sta aProcSystem.aBody3,b,x
          lda wActiveEventOffset,b
          sta aProcSystem.aBody4,b,x
          jsr rsEventFindFreeProcSlot

          ldy #0
          sty wActiveEventOffset,b
          lda lActiveEventPointer+1,b
          sta @l lR22+1
          lda aProcSystem.aBody0,b,x
          sta lActiveEventPointer,b
          sta @l lR22
          phx

          lda [lR22],y
          sta lR23
          inc y
          inc y
          sty wActiveEventOffset,b
          jsl rlCallEventSubroutineR23

          txa
          plx
          lda aProcSystem.aBody3,b,x
          sta lActiveEventPointer,b
          lda aProcSystem.aBody4,b,x
          sta wActiveEventOffset,b
          lda lActiveEventPointer+1,b
          sta @l lR22+1
          lda lActiveEventPointer,b
          sta @l lR22
          plp
          clc
          rts

        _SEC
        plp
        sec
        rts

        .databank 0

    .endsection EventScriptLoopStepSection


    .section EventFindFreeProcSlotSection

      .al
      .xl

      rsEventFindFreeProcSlot ; 82/9391

        .al
        .autsiz
        .databank ?

        ; Finds first free proc slot and stores offset in aBody5 (carry set if full)

        ; Store first free proc offset into aBody5

        phx
        ldx #$001E

        -
        lda aProcSystem.aHeaderTypeOffset,b,x
        beq _CLC

          dec x
          dec x
          bpl -

          lda #$FFFF
          plx
          sta aProcSystem.aBody5,b,x
          sec
          rts

        _CLC
        txa
        plx
        sta aProcSystem.aBody5,b,x
        clc
        rts

        .databank 0

      procEventCyclePalette

        .structProcInfo "CC", rlProcEventCyclePaletteInit, rlProcEventCyclePaletteCycle, aProcEventCyclePaletteCode ; 82/93AE
        .word 0

      rlProcEventCyclePaletteInit ; 82/93B8

        .al
        .autsiz
        .databank ?

        ldy wActiveEventOffset,b
        lda [lR22],y
        sta aProcSystem.aBody0,b,x
        inc y
        lda [lR22],y
        and #$FF00
        sta aProcSystem.aBody2,b,x

        inc y
        inc y
        lda [lR22],y
        sta lR19
        inc y
        inc y

        sep #$20
        lda [lR22],y
        sta aProcSystem.aBody2,b,x
        sta lR19+2
        rep #$20

        lda [lR19]
        and #$00FF
        asl a
        sta aProcSystem.aBody5,b,x

        inc lR19
        lda [lR19]
        and #$00FF
        asl a
        sta aProcSystem.aBody6,b,x

        lda lR19
        inc a
        sta aProcSystem.aBody1,b,x

        stz aProcSystem.aBody3,b,x
        lda #1
        sta aProcSystem.aBody4,b,x

        ldx aProcSystem.wOffset,b
        jsl rlEventEngineMarkProcNonBlocking
        rtl

        .databank 0

      rlProcEventCyclePaletteCycle ; 82/9407

        .al
        .autsiz
        .databank ?

        lda aProcSystem.aBody4,b,x
        dec a
        beq +

          sta aProcSystem.aBody4,b,x
          rtl

        +
        lda aProcSystem.aBody2,b,x
        sta lR18+1
        xba
        sta lR19+1

        lda aProcSystem.aBody0,b,x
        sta lR18
        lda aProcSystem.aBody1,b,x
        sta lR19

        lda aProcSystem.aBody3,b,x
        inc a
        inc a
        
          -
          sta aProcSystem.aBody3,b,x
          tay
          lda [lR19],y
          bit #$FF00
          bne +

            lda #0
            bra -

        +
        phx
        sep #$20
        xba
        sta aProcSystem.aBody4,b,x
        rep #$20
        xba
        and #$00FF
        asl a
        clc
        adc lR18
        sta lR18

        lda #0
        sta lR20+1

        lda #<>aBGPaletteBuffer
        clc
        adc aProcSystem.aBody5,b,x
        sta lR20

        lda aProcSystem.aBody6,b,x
        tay

          -
          lda [lR18],y
          sta [lR20],y
          dec y
          dec y
          bne -

        plx
        rtl

        .databank 0

      aProcEventCyclePaletteCode ; 82/9467

        PROC_HALT

        ; 82/9469

    .endsection EventFindFreeProcSlotSection
