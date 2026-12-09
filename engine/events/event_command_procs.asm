; Procs that event script commands start and wait on (see event_script_engine.asm):
; waiting for map sprites, fades, dialogue, map battles and buttons; palette swaps
; and the Berserk cast; map scrolling and the empty map; the script loop proc; the
; event Berserk magic effect. Other procs that event scripts start are in
; event_procs.asm.


    .section ProcEventWaitMapSpritesHaltingSection

      .al
      .xl

      procEventWaitMapSpritesHalting ; 82/8431

        .structProcInfo "UA", rlProcEventWaitMapSpritesHaltingInit, rlProcEventWaitMapSpritesHaltingCycle, aProcEventWaitMapSpritesHaltingCode

      rlProcEventWaitMapSpritesHaltingInit ; 82/8439

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      rlProcEventWaitMapSpritesHaltingCycle ; 82/843A

        .al
        .autsiz
        .databank ?

        stz wR7
        ldx #6

          -
          lda aMovingMapSprites.wActiveSpriteOffset,b,x
          cmp #$FFFF
          beq +

            tay
            lda aMoverSpriteFlags,b,y
            tsb wR7

          +
          dec x
          dec x
          bpl -

        lda wR7
        bit #$8000
        bne +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitMapSpritesHaltingCode ; 82/845D

        PROC_HALT

    .endsection ProcEventWaitMapSpritesHaltingSection


    .section ProcEventWaitFadeToMapSection

      .al
      .xl

      procEventWaitFadeToMap ; 82/8A30

        .structProcInfo "TT", rlProcEventWaitFadeToMapInit, rlProcEventWaitFadeToMapCycle1, aProcEventWaitFadeToMapCode

        .word 0

      rlProcEventWaitFadeToMapInit ; 82/8A3A

        .al
        .autsiz
        .databank ?

        ldy wActiveEventOffset,b
        lda lActiveEventPointer,b
        sta @l lR22
        lda lActiveEventPointer+1,b
        sta @l lR22+1
        lda [lR22],y
        sta aProcSystem.aBody0,b,x
        rtl

        .databank 0

      rlProcEventWaitFadeToMapCycle1 ; 82/8A51

        .al
        .autsiz
        .databank ?

        lda bBufferINIDISP
        and #INIDISP_Brightness
        cmp #INIDISP_Setting(false, 0)
        bne _End

          lda aProcSystem.aBody0,b,x
          bit #$0080
          bne +

            lda #<>rlProcEventWaitFadeToMapCycle2
            sta aProcSystem.aHeaderOnCycle,b,x
            bra _End

          +
          lda bBufferINIDISP
          bit #INIDISP_ForcedBlank
          bne _End

            jsl rlEventEngineFreeProc

        _End
        rtl

        .databank 0

      rlProcEventWaitFadeToMapCycle2 ; 82/8A77

        .al
        .autsiz
        .databank ?

        lda bBufferINIDISP
        and #INIDISP_Brightness
        cmp #INIDISP_Setting(false, 15)
        bne +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitFadeToMapCode ; 82/8A86

        PROC_HALT

      procEventDialogueWithBG ; 82/8A88

        .structProcInfo "LL", rlProcEventDialogueWithBGInit, rlProcDialogueWithBGCycle1, aProcDialogueWithBGCode

        .word 0

      rlProcEventDialogueWithBGInit ; 82/8A92

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      procEventWaitFlag0E7B ; 82/8A93

        .structProcInfo "TT", rlProcEventWaitFlag0E7BInit, rlProcEventWaitFlag0E7BCycle1, aProcEventWaitFlag0E7BCode

        .word 0

      rlProcEventWaitFlag0E7BInit ; 82/8A9D

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      rlProcEventWaitFlag0E7BCycle1 ; 82/8A9E

        .al
        .autsiz
        .databank ?

        lda bAIEngineFlags,b
        bit #$0001
        bne +

          lda #4
          sta aProcSystem.aBody0,b,x
          lda #<>rlProcEventWaitFlag0E7BCycle2
          sta aProcSystem.aHeaderOnCycle,b,x

        +
        rtl

        .databank 0

      rlProcEventWaitFlag0E7BCycle2 ; 82/8AB3

        .al
        .autsiz
        .databank ?

        lda aProcSystem.aBody0,b,x
        dec a
        sta aProcSystem.aBody0,b,x
        bne +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitFlag0E7BCode ; 82/8AC1

        PROC_HALT

      procEventWaitDialogueEnd ; 82/8AC3

        .structProcInfo "ME", rlProcEventWaitDialogueEndInit, rlProcEventWaitDialogueEndCycle, aProcEventWaitDialogueEndCode

        .word 0

      rlProcEventWaitDialogueEndInit ; 82/8ACD

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      rlProcEventWaitDialogueStartCycle ; 82/8ACE

        .al
        .autsiz
        .databank ?

        ; Sets wTextSound = 1 and switches to rlProcEventWaitDialogueEndCycle once DialogueStatusEnabled is set

        lda #1
        sta aDialogue.wTextSound,b

        lda aDialogue.wStatus,b
        bit #DialogueStatusEnabled
        beq +

          lda #<>rlProcEventWaitDialogueEndCycle
          sta aProcSystem.aHeaderOnCycle,b,x

        +
        rtl

        .databank 0

      rlProcEventWaitDialogueEndCycle ; 82/8AE3

        .al
        .autsiz
        .databank ?

        lda aDialogue.wStatus,b
        bit #DialogueStatusEnabled
        bne +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitDialogueEndCode ; 82/8AF0

        PROC_HALT

      procEventWaitMapBattleEnd ; 82/8AF2

        .structProcInfo "ME", rlProcEventWaitMapBattleEndInit, rlProcEventWaitMapBattleEndCycle, aProcEventWaitMapBattleEndCode

        .word 0

      rlProcEventWaitMusicEndInit ; 82/8AFC

        .al
        .autsiz
        .databank ?

        ; Unreferenced, with rlProcEventWaitMusicEndCycle and its code: no proc
        ; definition points here (procEventWaitMapBattleEnd uses the map battle routines).
        ; Empty rtl init

        rtl

        .databank 0

      rlProcEventWaitMusicEndCycle ; 82/8AFD

        .al
        .autsiz
        .databank ?

        ; Frees event proc when wMusicID becomes 0

        lda wMusicID,b
        bne +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitMusicEndCode ; 82/8B07

        PROC_HALT

      procEventWaitMapBattleEndAlt ; 82/8B09

        .structProcInfo "ME", rlProcEventWaitMapBattleEndInit, rlProcEventWaitMapBattleEndCycle, aProcEventWaitMapBattleEndCode

        .word 0

      rlProcEventWaitMapBattleEndInit ; 82/8B13

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      rlProcEventWaitMapBattleEndCycle ; 82/8B14
      
        .al
        .autsiz
        .databank ?

        lda #(`procMapBattle)<<8
        sta lR44+1
        lda #<>procMapBattle
        sta lR44
        jsl rlProcEngineFindProc
        bcs +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitMapBattleEndCode ; 82/8B29

        PROC_HALT

      ; 82/8B2B

    .endsection ProcEventWaitFadeToMapSection


    .section ProcScript828B61Section

      .al
      .xl

      procEventBerserkCast ; 82/8B61

        .structProcInfo "ME", rlProcEventBerserkCastInit, rlProcEventBerserkCastCycle, aProcEventBerserkCastCode

        ; Unused: 2 zero bytes.
        .fill 2, $00

    .endsection ProcScript828B61Section


    .section ProcEventBerserkCastInitSection

      .al
      .xl

      rlProcEventBerserkCastInit ; 82/8B6B

        .al
        .xl
        .autsiz
        .databank ?

        ldy wActiveEventOffset,b
        lda lActiveEventPointer,b
        sta @l lR22
        lda lActiveEventPointer+1,b
        sta @l lR22+1
        lda [lR22],y
        and #$00FF
        sta aProcSystem.wInput0,b
        inc y
        lda [lR22],y
        and #$00FF
        sta aProcSystem.wInput1,b
        jsl rlStartEventBerserkMagicEffect
        rtl

        .databank 0

        ; 82/8B92

      rlProcEventBerserkCastCycle ; 82/8B92

        .al
        .xl
        .autsiz
        .databank ?

        lda #(`procEventBerserkMagicEffect)<<8
        sta lR44+1
        lda #<>procEventBerserkMagicEffect
        sta lR44
        jsl rlProcEngineFindProc
        bcs _8BA6
        jsl rlEventEngineFreeProc

        _8BA6
        rtl

        .databank 0

        ; 82/8BA7

    .endsection ProcEventBerserkCastInitSection


    .section ProcScript828BA7Section

      .al
      .xl

      aProcEventBerserkCastCode ; 82/8BA7

        PROC_HALT


        ; 82/8BA9

    .endsection ProcScript828BA7Section


    .section ProcEventPaletteSwapSection

      .as
      .xl

      procEventPaletteSwap  ; 82/8BEA

        .structProcInfo "CC", rlProcEventPaletteSwapInit, rlProcEventPaletteSwapCycle, aProcEventPaletteSwapCode
        .word 0

    .endsection ProcEventPaletteSwapSection


    .section ProcEventPaletteSwapInitSection

      .al
      .xl

      rlProcEventPaletteSwapInit ; 82/8BF4

        .al
        .autsiz
        .databank ?

        ldy wActiveEventOffset,b
        sep #$20
        lda [lR22],y
        sta aProcSystem.aBody0,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody0+1,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody2,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody1,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody1+1,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody2+1,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody3,b,x
        rep #$20
        inc y
        lda [lR22],y
        sta aProcSystem.aBody6,b,x
        inc y
        inc y
        lda [lR22],y
        sta aProcSystem.aBody7,b,x

        stz aProcSystem.aBody4,b,x
        stz aProcSystem.aBody5,b,x
        rtl

        .databank 0

      rlProcEventPaletteSwapCycle ; 82/8C38

        .al
        .autsiz
        .databank ?

        ldx aProcSystem.wOffset,b
        jsl rlEventEngineMarkProcNonBlocking

        lda aProcSystem.aBody4,b,x
        cmp aProcSystem.aBody3,b,x
        bcs +

          inc a
          sta aProcSystem.aBody4,b,x
          rtl

        +
        lda aProcSystem.aBody5,b,x
        beq +

          sep #$20
          lda aProcSystem.aBody0,b,x
          sta lR18
          lda aProcSystem.aBody0+1,b,x
          sta lR18+1
          lda aProcSystem.aBody2,b,x
          sta lR18+2
          bra ++

          +
          sep #$20
          lda aProcSystem.aBody1,b,x
          sta lR18
          lda aProcSystem.aBody1+1,b,x
          sta lR18+1
          lda aProcSystem.aBody2+1,b,x
          sta lR18+2

        +
        rep #$20
        ldy aProcSystem.aBody6,b,x
        phy
        tya
        clc
        adc aProcSystem.aBody7,b,x
        sta wR0
        plx

          -
          lda [lR18],y
          sta aBGPaletteBuffer,x
          inc x
          inc x
          inc y
          inc y
          cpy wR0
          bcc -

        ldx aProcSystem.wOffset,b
        lda aProcSystem.aBody5,b,x
        eor #1
        sta aProcSystem.aBody5,b,x
        stz aProcSystem.aBody4,b,x
        rtl

        .databank 0

      aProcEventPaletteSwapCode ; 82/8CA1

        PROC_HALT

      procEventShowMapAndScroll ; 82/8CA3

        .structProcInfo "BM", rlProcEventShowMapAndScrollInit, rlProcEventShowMapAndScrollCycle, aProcEventShowMapAndScrollCode
        .word 0

      rlProcEventShowMapAndScrollInit ; 82/8CAD

        .al
        .autsiz
        .databank ?

        sep #$20
        lda #$01
        ora bBufferTM
        sta bBufferTM
        lda #$01
        ora bBufferTMW
        sta bBufferTMW
        rep #$20

        stz aProcSystem.aBody0,b,x

        lda wMapScrollXPixels,b
        sta wBufferBG1HOFS
        lda wMapScrollYPixels,b
        sta wBufferBG1VOFS
        rtl

        .databank 0

      rlProcEventShowMapAndScrollCycle ; 82/8CCB

        .al
        .autsiz
        .databank ?

        lda aProcSystem.aBody0,b,x
        cmp #2
        beq _8D01

          cmp #1
          beq +

            lda bBufferINIDISP
            bit #$0080
            bne _8CF3

              ora #$0080
              sta bBufferINIDISP

              lda #1
              sta aProcSystem.aBody0,b,x
              bra _8D05

          +
          lda bBufferINIDISP
          eor #$0080
          sta bBufferINIDISP

          _8CF3
          phx
          jsl rlSetUpChapterMapDisplay
          plx
          lda #2
          sta aProcSystem.aBody0,b,x
          bra _8D05
        
        _8D01
        jsl rlContinueMapScroll

        _8D05
        ldx aProcSystem.wOffset,b
        jsl rlEventEngineMarkProcNonBlocking
        bcc +

          jsr rsProcEventShowMapAndScrollEnd

        +
        rtl

        .databank 0

      rsProcEventShowMapAndScrollEnd ; 82/8D12

        .al
        .autsiz
        .databank ?

        ; Toggles BG1 off in bBufferTM and ends proc

        lda bBufferTM
        eor #$0001
        sta bBufferTM
        ldx aProcSystem.wOffset,b
        jsr rsProcCodeEnd

      aProcEventShowMapAndScrollCode ; 82/8D1F

        PROC_HALT

        ; 82/8D21

      procEventFadeInByTimerOld ; 82/8D21

        ; Unreferenced: an older copy of procEventFadeInByTimer. Its header
        ; points at that proc's routines; the two routines after it are an
        ; older init (it also sets wScreenFadingFlag) and the same cycle.

        .structProcInfo "EI", rlProcEventFadeInByTimerInit, rlProcEventFadeInByTimerCycle, aProcEventFadeInByTimerCode

        .word 0

      rlProcEventFadeInByTimerOldInit ; 82/8D2B

        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced: an older rlProcEventFadeInByTimerInit.

        php
        sep #$20
        lda #$FF
        sta wScreenFadingFlag,b
        rep #$20
        ldy wActiveEventOffset,b
        lda [lR22],y
        and #$00FF
        sta aProcSystem.aBody0,b,x
        plp
        rtl

        .databank 0

        ; 82/8D42

      rlProcEventFadeInByTimerOldCycle ; 82/8D42

        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced: the same as rlProcEventFadeInByTimerCycle.

        lda aProcSystem.aBody0,b,x
        jsl rlFadeInByTimer
        bcc _8D4F
        jsl rlEventEngineFreeProc

        _8D4F
        rtl

        .databank 0

        ; 82/8D50

      aProcEventFadeInByTimerOldCode ; 82/8D50

        PROC_HALT

    .endsection ProcEventPaletteSwapInitSection


    .section ProcEventSmoothMapScrollSection

      .al
      .xl

      procEventSmoothMapScroll ; 82/8D52

        .structProcInfo "MS", rlProcEventSmoothMapScrollInit, rlProcEventSmoothMapScrollCycle, aProcEventSmoothMapScrollCode
        .word 0

      rlProcEventSmoothMapScrollInit ; 82/8D5C

        .al
        .autsiz
        .databank ?

        php
        rep #$30
        lda #0
        sta aProcSystem.aBody2,b,x
        ldy wActiveEventOffset,b
        lda [lR22],y
        sta aProcSystem.aBody0,b,x
        inc y
        inc y
        lda [lR22],y
        and #$00FF
        sta aProcSystem.aBody1,b,x
        jsr rsInitEventSmoothMapScrollStep
        bcs +

          lda #0
          sta aProcSystem.aBody1,b,x

        +
        plp
        rtl

        .databank 0

      rlProcEventSmoothMapScrollCycle ; 82/8D84

        .al
        .autsiz
        .databank ?

        php
        phb
        lda wGameStateRoutine1,b
        cmp #GAMESTATE_MAP_STEP
        beq +

          cmp #GAMESTATE_WORLD_MAP_STEP
          bne _End

        +
        ldx aProcSystem.wOffset,b
        lda aProcSystem.aBody6,b,x
        inc a
        sta aProcSystem.aBody6,b,x
        cmp aProcSystem.aBody3,b,x
        beq _8DE8

        sta wR12
        lda #0
        sta wR13
        lda $175F,b
        sta wR10
        lda $1761,b
        sta wR11
        jsl rlUnsignedMultiply32By32

        ldx aProcSystem.wOffset,b
        lda wR15
        sec
        sbc aProcSystem.aBody5,b,x
        sta wMapScrollSpeed,b
        lda wR15
        sta aProcSystem.aBody5,b,x

        lda aProcSystem.aBody7,b,x
        sta wR0

        lda wR0
        cmp #9
        bmi +

          -
          bra -

        +
        asl a
        tax
        jsr (aEventMapScrollDirectionHandlers,x)

        lda wMapScrollXPixels,b
        sta wBufferBG1HOFS
        lda wMapScrollYPixels,b
        sta wBufferBG1VOFS

        _End
        plb
        plp
        rtl

        _8DE8
        lda aProcSystem.aBody4,b,x
        sec
        sbc aProcSystem.aBody5,b,x
        sta wMapScrollSpeed,b

        lda aProcSystem.aBody7,b,x
        sta wR0

        lda wR0
        cmp #9
        bmi +

          -
          bra -

        +
        asl a
        tax
        jsr (aEventMapScrollDirectionHandlers,x)
        jsr rsInitEventSmoothMapScrollStep
        bcs _End

        jsl rlCheckPointInScreenMargins
        bcc +

          lda #$0080
          sta wCursorXOffset,b
          sta wCursorYOffset,b

        +
        jsl rlEventEngineFreeProc
        bra _End

        .databank 0

      aEventMapScrollDirectionHandlers ; 82/8E1F

        .addr rsEventMapScrollUp
        .addr rsEventMapScrollDown
        .addr rsEventMapScrollLeft
        .addr rsEventMapScrollRight
        .addr rsEventMapScrollUpLeft
        .addr rsEventMapScrollDownLeft
        .addr rsEventMapScrollUpRight
        .addr rsEventMapScrollDownRight
        .addr rsEventMapScrollNone

      rsEventMapScrollUp ; 82/8E31

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollUp
        rts
 
        .databank 0

      rsEventMapScrollDown ; 82/8E36

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollDown
        rts

        .databank 0

      rsEventMapScrollLeft ; 82/8E3B

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollLeft
        rts

        .databank 0

      rsEventMapScrollRight ; 82/8E40

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollRight
        rts

        .databank 0

      rsEventMapScrollUpLeft ; 82/8E45

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollUpLeft
        rts

        .databank 0

      rsEventMapScrollDownLeft ; 82/8E4A

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollDownLeft
        rts

        .databank 0

      rsEventMapScrollUpRight ; 82/8E4F

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollUpRight
        rts

        .databank 0

      rsEventMapScrollDownRight ; 82/8E54

        .al
        .autsiz
        .databank ?

        jsl rlStartMapScrollDownRight
        rts

        .databank 0

      rsEventMapScrollNone ; 82/8E59

        .al
        .autsiz
        .databank ?

        jsl rlEventMapScrollNoOp
        rts

        .databank 0

      rlEventMapScrollNoOp ; 82/8E5E

        .al
        .autsiz
        .databank ?

        ; No-op (rtl) for direction 8

        rtl

        .databank 0

      aProcEventSmoothMapScrollCode ; 82/8E5F

        PROC_HALT

    .endsection ProcEventSmoothMapScrollSection


    .section InitEventSmoothMapScrollStepSection

      .as
      .xl

      rsInitEventSmoothMapScrollStep ; 82/8E61

        .al
        .autsiz
        .databank ?

        ; Computes next smooth map scroll target, direction, and duration

        php
        rep #$30
        ldx aProcSystem.wOffset,b
        lda aProcSystem.aBody1,b,x
        xba
        sta lR18+1
        lda aProcSystem.aBody0,b,x
        sta lR18
        ldy aProcSystem.aBody2,b,x

        lda [lR18],y
        cmp #$00FF
        beq _CLC

          lda [lR18],y
          sta aProcSystem.aBody7,b,x
          inc y
          inc y
          lda [lR18],y
          sta aProcSystem.aBody4,b,x
          sta wR13
          inc y
          inc y
          lda [lR18],y
          sta aProcSystem.aBody3,b,x
          sta wR14

          lda aProcSystem.aBody7,b,x
          cmp #8
          bne +

            stz aProcSystem.aBody4,b,x

          +
          inc y
          inc y
          tya
          sta aProcSystem.aBody2,b,x
          lda #0
          sta wR12
          sta wR15
          jsl rlUnsignedDivide32By32

          lda wR12
          sta $175F,b
          lda wR13
          sta $1761,b
          ldx aProcSystem.wOffset,b
          lda #0
          sta aProcSystem.aBody5,b,x
          sta aProcSystem.aBody6,b,x
          plp
          sec
          rts

        _CLC
        plp
        clc
        rts

        .databank 0

    .endsection InitEventSmoothMapScrollStepSection


    .section ProcEventShowEmptyMapSection

      .al
      .xl

      procEventShowEmptyMap ; 82/8ECB

        .structProcInfo "CM", rlProcEventShowEmptyMapInit, rlProcEventShowEmptyMapCycle, aProcEventShowEmptyMapCode
        .word 0

      rlProcEventShowEmptyMapInit ; 82/8ED5

        .al
        .autsiz
        .databank ?

        sep #$20
        lda #$01
        ora bBufferTM
        sta bBufferTM
        lda #$01
        ora bBufferTMW
        sta bBufferTMW
        rep #$20
        stz aProcSystem.aBody0,b,x
        rtl

        .databank 0

      rlProcEventShowEmptyMapCycle ; 82/8EE9

        .al
        .autsiz
        .databank ?

        lda aProcSystem.aBody0,b,x
        cmp #2
        beq _8F1F

          cmp #1
          beq +

            lda bBufferINIDISP
            bit #$0080
            bne _8F11

              ora #$0080
              sta bBufferINIDISP

              lda #1
              sta aProcSystem.aBody0,b,x
              bra _8F23

          +
          lda bBufferINIDISP
          eor #$0080
          sta bBufferINIDISP

          _8F11
          phx
          jsl rlMapEmptyRoutine
          plx
          lda #2
          sta aProcSystem.aBody0,b,x
          bra _8F23

        _8F1F
        jsl rlEventNoOp80B63F

        _8F23
        ldx aProcSystem.wOffset,b
        jsl rlEventEngineMarkProcNonBlocking
        bcc +

          jsr rsProcEventShowEmptyMapEnd

        +
        rtl

        .databank 0

      rsProcEventShowEmptyMapEnd ; 82/8F30

        .al
        .autsiz
        .databank ?

        lda bBufferTM
        eor #$0001
        sta bBufferTM
        ldx aProcSystem.wOffset,b
        jsr rsProcCodeEnd

        .databank 0

      aProcEventShowEmptyMapCode ; 82/8F3D

        PROC_HALT

        ; 82/8F3F

    .endsection ProcEventShowEmptyMapSection


    .section ProcEventWaitButtonPressSection

      .al
      .xl

      procEventWaitButtonPress ; 82/9245

        .structProcInfo "e0", rlProcEventWaitButtonPressInit, rlProcEventWaitButtonPressCycle, aProcEventWaitButtonPressCode
        .word 2

      rlProcEventWaitButtonPressInit ; 82/924F

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      rlProcEventWaitButtonPressCycle ; 82/9250

        .al
        .autsiz
        .databank ?

        lda wJoy1New
        bit #JOY_ABXY
        beq +

          jsl rlEventEngineFreeProc

        +
        rtl

        .databank 0

      aProcEventWaitButtonPressCode ; 82/925C

        PROC_HALT

      procEventWaitTimerOrButtonPress ; 82/925E

        .structProcInfo "e0", rlProcEventWaitTimerOrButtonPressInit, rlProcEventWaitTimerOrButtonPressCycle, aProcEventWaitTimerOrButtonPressCode
        .word 2

      rlProcEventWaitTimerOrButtonPressInit ; 82/9268

        .al
        .autsiz
        .databank ?

        ldy wActiveEventOffset,b
        lda [lR22],y
        sta aProcSystem.aBody0,b,x
        rtl

        .databank 0

      rlProcEventWaitTimerOrButtonPressCycle ; 82/9271

        .al
        .autsiz
        .databank ?

        dec aProcSystem.aBody0,b,x
        beq +

          lda wJoy1New
          bit #JOY_ABXY
          bne +

            rtl

        +
        jsl rlEventEngineFreeProc
        rtl

        .databank 0

      aProcEventWaitTimerOrButtonPressCode ; 82/9283

        PROC_HALT

      procEventFillBG3Tilemap ; 82/9285

        ; Unreferenced: nothing creates this event proc. Its script calls
        ; rlFillAndUploadBG3Tilemap and ends; init and cycle do nothing.

        .structProcInfo "e0", rlProcEventFillBG3TilemapNoOp, rlProcEventFillBG3TilemapNoOp, aProcEventFillBG3TilemapCode

        .word 0

      aProcEventFillBG3TilemapCode ; 82/928F

        PROC_CALL rlFillAndUploadBG3Tilemap
        PROC_END

      rlProcEventFillBG3TilemapNoOp ; 82/9296

        .al
        .xl
        .autsiz
        .databank ?

        rtl

        .databank 0

      procEventEnableMapMenuLayers ; 82/9297

        ; Unreferenced: as procEventFillBG3Tilemap, calling rlEnableMapMenuLayerFlags.

        .structProcInfo "e1", rlProcEventEnableMapMenuLayersNoOp, rlProcEventEnableMapMenuLayersNoOp, aProcEventEnableMapMenuLayersCode

        .word 0

      aProcEventEnableMapMenuLayersCode ; 82/92A1

        PROC_CALL rlEnableMapMenuLayerFlags
        PROC_END

      rlProcEventEnableMapMenuLayersNoOp ; 82/92A8

        .al
        .xl
        .autsiz
        .databank ?

        rtl

        .databank 0

    .endsection ProcEventWaitButtonPressSection


    .section ProcEventNoOpSection

      .al
      .xl

      procEventNoOp ; 82/92A9

        .structProcInfo "NP", rlProcEventNoOpInit, rlProcEventNoOpInit, aProcEventNoOpCode
        .word 0

    .endsection ProcEventNoOpSection


    .section ProcEventNoOpInitSection

      .al
      .xl

      rlProcEventNoOpInit ; 82/92B3

        .al
        .autsiz
        .databank ?

        rtl

        .databank 0

      aProcEventNoOpCode ; 82/92B4

        PROC_END

      procEventRunScriptLoop ; 82/92B6

        .structProcInfo "RS", rlProcEventRunScriptLoopInit, rlProcEventRunScriptLoopCycle, aProcEventRunScriptLoopCode ; 82/92A9
        .word 0

      rlProcEventRunScriptLoopInit ; 82/92C0

        .al
        .autsiz
        .databank ?

        php
        ldy wActiveEventOffset,b
        lda [lR22],y
        sta aProcSystem.aBody0,b,x
        inc y
        lda [lR22],y
        sta aProcSystem.aBody1,b,x
        inc y
        inc y
        lda [lR22],y
        and #$00FF
        sta aProcSystem.aBody2,b,x
        cmp #$00FF
        bne +

          ldx aProcSystem.wOffset,b
          jsl rlEventEngineMarkProcNonBlocking

        +
        lda #$FFFF
        sta aProcSystem.aBody5,b,x
        plp
        rtl

        .databank 0

      rlProcEventRunScriptLoopCycle ; 82/92ED

        .al
        .autsiz
        .databank ?

        php
        jsr rsEventScriptLoopWaitFreeProc
        bcc +

          jsr rsEventScriptLoopStep
          bcc +

            lda #0
            sta aProcSystem.aBody2,b,x
            jsl rlEventEngineFreeProc

        +
        plp
        rtl

        .databank 0

      aProcEventRunScriptLoopCode ; 82/9304

        PROC_HALT

      rsEventScriptLoopWaitFreeProc ; 82/9306

        .al
        .autsiz
        .databank ?

        ; Returns carry set when reserved proc slot aBody5 is free

        php
        phx
        lda aProcSystem.aBody5,b,x
        cmp #$FFFE
        beq _SEC

          cmp #$FFFF
          bne +

            dec a
            sta aProcSystem.aBody5,b,x
            bra _CLC

          +
          tax
          lda aProcSystem.aHeaderBitfield,b,x
          bit #$2000
          bne _SEC

          _CLC
          plx
          plp
          clc
          rts
        
        _SEC
        plx
        plp
        sec
        rts

        .databank 0

    .endsection ProcEventNoOpInitSection


    .section Unreferenced829469Section

      .al
      .xl

      rlCreateProcEventWaitMapBattleEndAlt ; 82/9469

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced; creates blocking procEventWaitMapBattleEndAlt

        lda #(`procEventWaitMapBattleEndAlt)<<8
        sta lR44+1
        lda #<>procEventWaitMapBattleEndAlt
        sta lR44
        jsl rlEventEngineCreateProc
        rtl

        .databank 0

        ; 82/9478

    .endsection Unreferenced829469Section


    .section StartEventBerserkMagicEffectSection

      .al
      .xl

      rlStartEventBerserkMagicEffect ; 9E/EC95

        .al
        .xl
        .autsiz
        .databank ?

        ; Creates procEventBerserkMagicEffect

        lda #(`procEventBerserkMagicEffect)<<8
        sta lR44+1
        lda #<>procEventBerserkMagicEffect
        sta lR44
        jsl rlProcEngineCreateProc
        rtl

        .databank 0

        ; 9E/ECA4

    .endsection StartEventBerserkMagicEffectSection


    .section ProcScript9EECA4Section

      .al
      .xl

      procEventBerserkMagicEffect ; 9E/ECA4

        .structProcInfo "ON", rlProcEventBerserkMagicEffectInit, rlProcEventBerserkMagicEffectCycle1, aProcEventBerserkMagicEffectCode

    .endsection ProcScript9EECA4Section


    .section ProcEventBerserkMagicEffectInitSection

      .al
      .xl

      rlProcEventBerserkMagicEffectInit ; 9E/ECAC

        .al
        .xl
        .autsiz
        .databank ?

        phy
        phx
        sep #$20
        lda #$00
        sta $7E4EA9
        rep #$20
        lda #$FFFF
        sta aActionStructUnit2
        lda aProcSystem.wInput0,b
        sta wR4
        sta wR6
        sta aMapAction.wAttackerXTile
        lda aProcSystem.wInput1,b
        sta wR5
        sta wR7
        sta aMapAction.wAttackerYTile
        ldx aProcSystem.wInput0,b
        ldy aProcSystem.wInput1,b
        lda aActionStructUnit1.UnitRAMPointer
        jsl rlGetMapBattleUnitScreenPosition
        lda #$0000
        sta wMapMagicFlags
        lda wR1
        xba
        ora wR0
        sta wMapMagicTargetPixel
        lda #$0027
        sta wMapMagicEffect
        plx
        lda #$0000
        sta aProcSystem.aHeaderBitfield,b,x
        sta wMapMagicStart
        sta wMapMagicDone
        sta wMapAnimationSignals
        lda wGameStateRoutine1,b
        sta aProcSystem.aBody7,b,x
        stz wGameStateRoutine1,b
        sep #$20
        lda bBufferBG2SC
        sta $7F57EA
        lda #$5C
        sta bBufferBG2SC
        lda bBufferTM
        sta $7F57EC
        lda #$15
        sta bBufferTM
        rep #$20
        ply
        rtl

        .databank 0

        ; 9E/ED30

      rlProcEventBerserkMagicEffectCycle1 ; 9E/ED30

        .al
        .xl
        .autsiz
        .databank ?

        rtl

        .databank 0

        ; 9E/ED31

    .endsection ProcEventBerserkMagicEffectInitSection


    .section ProcScript9EED31Section

      .al
      .xl

      aProcEventBerserkMagicEffectCode ; 9E/ED31

        PROC_YIELD 1
        PROC_SET_ONCYCLE rlQueueMapMagicBackgroundAll
        PROC_YIELD 16
        PROC_CALL rlUploadMapMagicBackgroundTiles
        PROC_YIELD 4
        PROC_CALL rlUploadMapMagicBackgroundTilemap
        PROC_YIELD 2
        PROC_CALL rlCopyMapMagicBackgroundColors
        PROC_YIELD 2
        PROC_CALL rlStartMapMagicEffect
        PROC_YIELD 16
        PROC_CALL rlSetEventBerserkMagicStart
        _ED5A
        PROC_YIELD 1
        PROC_CALL rlWaitEventBerserkMagicDone
        PROC_JUMP_IF_BITS_UNSET _ED5A, $0004
        PROC_CALL rlEndMapMagicEffect
        PROC_CALL rlRestoreMapMagicScreenRegisters
        PROC_YIELD 1
        PROC_CALL rlRestoreEventBerserkScreenRegisters
        PROC_YIELD 1
        PROC_END


        ; 9E/ED7C

    .endsection ProcScript9EED31Section


    .section SetEventBerserkMagicStartSection

      .al
      .xl

      rlSetEventBerserkMagicStart ; 9E/ED7C

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets wMapMagicStart = 1

        lda #$0001
        sta wMapMagicStart
        rtl

        .databank 0

        ; 9E/ED84

      rlWaitEventBerserkMagicDone ; 9E/ED84

        .al
        .xl
        .autsiz
        .databank ?

        ; Waits for wMapMagicDone != 0, then restores cycle and sets proc bit $0004

        lda wMapMagicDone
        beq _ED99
        lda #<>rlProcEventBerserkMagicEffectCycle1
        sta aProcSystem.aHeaderOnCycle,b,x
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0004
        sta aProcSystem.aHeaderBitfield,b,x

        _ED99
        rtl

        .databank 0

        ; 9E/ED9A

      rlRestoreEventBerserkScreenRegisters ; 9E/ED9A

        .al
        .xl
        .autsiz
        .databank ?

        ; Restores bBufferBG2SC, bBufferTM, and wGameStateRoutine1 after event Berserk effect

        sep #$20
        lda $7F57EA
        sta bBufferBG2SC
        lda $7F57EC
        sta bBufferTM
        sta $7F57EC
        rep #$20
        lda aProcSystem.aBody7,b,x
        sta wGameStateRoutine1,b
        rtl

        .databank 0

        ; 9E/EDB5

    .endsection SetEventBerserkMagicStartSection
