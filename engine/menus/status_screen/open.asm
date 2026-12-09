; The status screen: one unit's full record, opened from the unit window, the map,
; the castle courtyard and the revive screen. rsOpenStatusScreen (bank $80) builds
; the screen; game state routines $08 (rlStatusScreenSetup, once), $09
; (rlStatusScreenStep, the steps in aStatusScreenSteps) and $07
; (rlStatusScreenUpkeep, every frame) run it. The stat page is one tall BG3 page
; scrolled between its top half (summary, stats, inventory) and its bottom half
; (personal data, weapon ranks, skills); A shows the holy blood page, X puts a
; cursor on the inventory or the skills, R and L show the next or previous unit by
; fading out and reopening the screen. Closing it returns to whoever opened it
; (wStatusScreenCaller). Banks $80 and $89; also the condition names and skill
; descriptions, which the castle reads too. Variables at $7F8183 (include/wram/Bank7F.h),
; constants in include/Menus.h.
;
; The screen's code is in this folder:
;   open.asm             opening it (and rsRunMenuScreenVBlank, which other menu
;                        screens share), the BG and HDMA split and gradient, the
;                        portrait, the fades
;   steps.asm            game state routines $07-$09 and the steps: the two halves
;                        of the stat page, the holy blood page, the inventory and
;                        skill cursors, leaving
;   stat_page.asm        drawing the stat page: summary, stats and inventory,
;                        personal data and weapon ranks, their labels; also the
;                        next/previous unit steps (in the section of the rank letters)
;   item_details.asm     the selected item's details, sprites and description
;   skills.asm           the skill icons and the skill cursor's description
;   holy_blood_page.asm  the holy blood page: loading it, the crest ring and glints
;   sprites.asm          the stat page's sprites: portrait, map sprite, markers,
;                        rank icons, stars, inventory icons, scroll arrow
;   names.asm            the condition names and skill names and descriptions


    .section RunMenuScreenVBlankSection

      .al
      .xl

      rsRunMenuScreenVBlank ; 80/BB9B

        .al
        .xl
        .autsiz
        .databank ?

        ; Shared menu VBlank used by unit/item/skill/data windows, revive, status, debug, options screens

        sep #$20
        lda #$80
        sta $2100,b
        rep #$20
        jsl rlProcessDMAStructArray
        jsl rlDMAPaletteAndOAMBuffer
        jsl rlHandlePossibleHDMA
        jsl rlCopyPPURegisterBuffer
        jsl rlSendSoundQueuesToAPU
        jsl rlGetJoypadInput
        jsl rlIncreaseFrameCounters
        jsl rlClearSpriteExtBuffer
        jsl rlRunVBlankHooks
        jsl rlRunGameStateRoutines
        jsl rlHideSprites
        jsl rlMapMenuVBlankUpload
        jsl rlUpdateSound
        rts

        .databank 0

        ; 80/BBD9

      rsOpenStatusScreen ; 80/BBD9

        .al
        .xl
        .autsiz
        .databank ?

        ; Opens status screen (game state 8/7), initializes vars, loads display, sets BG settings

        php
        sep #$20
        lda #$80
        sta bBufferINIDISP
        rep #$20
        lda #<>rsRunMenuScreenVBlank
        sta wVBlankPointer
        jsl rlHaltUntilVBlank
        jsl rlDisableVBlank
        jsl rlHardwareResetScreenPosMathHDMA
        jsl rlHardwareResetScreenRegisters
        lda #$0000
        sta wR1
        lda #$0000
        sta wR2
        lda #$4000
        sta wR3
        lda #$6000
        sta wR5
        lda #$2000
        sta wR6
        lda #$2800
        sta wR7
        lda #$5800
        sta wR8
        jsl rlSetLayerPositionsAndSizes
        jsl rlClearUnitWindowAndTerrainWindowProcs
        jsl rlActiveSpriteEngineReset
        jsl rlResetIRQEngine
        jsl rlResetHDMAEngine
        jsr rsInitializeStatusScreenVariables
        jsl rlLoadStatusScreenDisplay
        jsr rsSetStatusScreenBGSettings
        lda #GAMESTATE_STATUS_SCREEN_SETUP
        sta wGameStateRoutine1,b
        lda #GAMESTATE_STATUS_SCREEN_UPKEEP
        sta wGameStateRoutine2,b
        stz wGameStateStep,b
        lda #<>rsRunFrameTasks
        sta wMainLoopPointer
        jsl rlEnableVBlank
        plp
        rts

        .databank 0

        ; 80/BC52

      rsInitializeStatusScreenVariables ; 80/BC52

        .al
        .xl
        .autsiz
        .databank ?

        ; Fills the status screen variables: the unit, its holy bloods, commander or leadership, faction, skills, promotion, the item it drops, its states and condition; keeps the scroll when reopening on the holy blood page.

        lda wStatusScreenReopenMode
        cmp #STATUS_SCREEN_REOPEN_HOLY_BLOOD
        beq _BC66
        lda #$0000
        sta wStatusScreenScroll
        sta wStatusScreenSavedScroll

        _BC66
        lda #STATUS_SCREEN_STEP_TOP_PAGE
        sta wStatusScreenStepAfterFade
        sta wStatusScreenItemSlot
        stz wItemDescViewMode,b
        lda #$0050
        sta wStatusScreenTemp0885,b
        lda #$FFFF
        sta wTempVariable1,b
        lda #$0000
        tax

        _BC81
        sta aStatusScreenGlintFrameIDs,x
        sta aStatusScreenGlintTimers,x
        inc x
        inc x
        cpx #$0068
        bne _BC81
        jsl rlGetSelectedUnitCharacterID
        sta wStatusScreenCharacter
        jsl rlStatusScreenGetHolyBloodLevels
        jsl rlGetSelectedUnitCommanderCharacterID
        sta wStatusScreenCommander
        cmp #$0000
        bne _BCB1
        jsl rlGetSelectedUnitLeadershipStars
        sta wStatusScreenLeadership

        _BCB1
        lda #$000C
        jsl rlCheckForSpecifiedHolyBlood
        sta wStatusScreenLoptousBlood
        jsl rlGetSelectedUnitFactionSlot
        sta wStatusScreenFactionSlot
        jsl rlGetUnitType
        sta wStatusScreenUnitType
        jsl rlStatusScreenBuildSkillList
        lda #$0000
        sta wStatusScreenCanPromote
        lda wStatusScreenFactionSlot
        bne _BCE9
        jsl rlGetPromotedClassIfAvailable
        lda $7E2000
        sta wStatusScreenCanPromote

        _BCE9
        jsl rlCheckForValidUniqueItemOrDrops
        bcc _BCF2
        lda #$0000

        _BCF2
        sta wStatusScreenDropItemSlot
        jsl rlGetSelectedUnitStates
        sta wStatusScreenUnitStates
        jsl rlGetSelectedUnitStatus
        sta wStatusScreenCondition
        lda #$0000
        sta wStatusScreenGreyIndex
        lda wStatusScreenUnitStates
        bit #UnitStateDead
        bne _BD1F
        lda wStatusScreenCondition
        cmp #StatusCaptive
        bne _BD26

        _BD1F
        lda #$0008
        sta wStatusScreenGreyIndex

        _BD26
        rts

        .databank 0

        ; 80/BD27

      rlLoadStatusScreenDisplay ; 80/BD27

        .al
        .xl
        .autsiz
        .databank ?

        ; Loads status screen VRAM/palettes/tilemaps, draws bank $89 UI, relation palette, portrait, 3 HDMAs

        lda #(`aStatusScreenBG3TilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aStatusScreenBG3TilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda #$0001
        sta wStatusScreenReopened
        lda wStatusScreenReopenMode
        beq _BD44
        jml _BE18


        _BD44
        lda #$0000
        sta wStatusScreenReopened
        lda #$0000
        sta wStatusScreenHolyBloodLoaded
        jsl rlDMAByStruct

          .structDMAToVRAM g4bppMenuCursorSprites, $0400, $80, $C000

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppWeaponTypeIcons, $0800, $80, $E000

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppSkillIcons, $0C00, $80, $D000

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppStatusScreenHolyBloodIcons, $0C00, $80, $E800

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppWindowFrames, $0C00, $80, $6000

        jsl rlDMAByStruct

          .structDMAToVRAM g2bppMenuLabels, $1800, $80, $9800

        lda #(`aDecompressionDMAEntry80BEF9)<<8
        sta lR19+1
        lda #<>aDecompressionDMAEntry80BEF9
        sta lR19
        jsl rlHandleMapMenuDecompressionDMA
        lda #$030F
        jsl rlUnitWindowFillBG3Buffer
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $1000, $80, $4000

        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $1000, $80, $5000

        jsl rlDMAByStruct

          .structDMAToVRAM gStatusScreenTilemap1, $02C0, $80, $4000

        jsl rlDMAByStruct

          .structDMAToVRAM gStatusScreenTilemap2, $08C0, $80, $5280

        jsl rlDMAByStruct

          .structDMAToVRAM gStatusScreenTilemap3, $0440, $80, $5B40

        ldx #$0200

        _BDF9
        lda aStatusScreenBGPalettes-2,x
        sta wJoy2RepeatTimer,x
        dec x
        dec x
        bne _BDF9
        lda #$0006
        jsl rlUnitWindowCopySpritePalette2
        ldx #$0020

        _BE0D
        lda aWindowPalette+190,x
        sta $02DE,b,x
        dec x
        dec x
        bne _BE0D

        _BE18
        lda wStatusScreenLoptousBlood
        cmp #MajorHolyBlood
        beq _BE30
        jsl rlDMAByStruct

          .structDMAToVRAM gGenealogyWheelTilemap, $0440, $80, $4800

        bra _BE3D


        _BE30
        jsl rlDMAByStruct

          .structDMAToVRAM gGenealogyWheelLoptousTilemap, $0440, $80, $4800


        _BE3D
        lda #$004E
        jsl rlUnitWindowFillBG3Buffer
        jsl rlStatusScreenDrawSummaryLabels
        jsl rlStatusScreenDrawStatLabels
        jsl rlStatusScreenDrawPersonalDataLabels
        jsl rlStatusScreenDrawSummary
        jsl rlStatusScreenDrawStatsAndInventory
        jsl rlStatusScreenDrawPersonalData
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $1000, $80, $B000

        sep #$20
        lda #$00
        pha
        plb
        .databank $00
        rep #$20
        lda wStatusScreenCondition
        cmp #StatusSleep
        beq _BE92
        lda wStatusScreenGreyIndex
        beq _BE83
        tax
        bra _BEA4


        _BE83
        lda wStatusScreenFactionSlot
        bne _BE97
        lda wStatusScreenUnitStates
        bit #UnitStateMoved
        beq _BE97

        _BE92
        ldx #$0008
        bra _BEA4


        _BE97
        lda wStatusScreenFactionSlot
        ldx #$0000
        jsl rlGetFactionRelation
        asl a
        tax

        _BEA4
        lda aStatusScreenSpritePaletteOffsets,x
        tax
        ldy #$0000

        _BEAC
        lda aUnitRelationOAMPalettes,x
        sta aOAMPaletteBuffer.aPalette1,b,y
        inc x
        inc x
        inc y
        inc y
        cpy #$0020
        bne _BEAC
        jsl rlStatusScreenLoadPortrait
        jsl rlLoadUnitInventoryIcons
        lda #(`aStatusScreenBG3SplitHDMA)<<8
        sta lR44+1
        lda #<>aStatusScreenBG3SplitHDMA
        sta lR44
        jsl rlHDMAEngineCreateEntry
        lda #(`aStatusScreenBG1SplitHDMA)<<8
        sta lR44+1
        lda #<>aStatusScreenBG1SplitHDMA
        sta lR44
        jsl rlHDMAEngineCreateEntry
        lda #(`aStatusScreenGradientHDMA)<<8
        sta lR44+1
        lda #<>aStatusScreenGradientHDMA
        sta lR44
        jsl rlHDMAEngineCreateEntry
        rtl

        .databank 0

        ; 80/BEEF

    .endsection RunMenuScreenVBlankSection


    .section Data80BEEFSection

      .al
      .xl

      aStatusScreenSpritePaletteOffsets ; 80/BEEF

        ; Read by rlLoadStatusScreenDisplay.

        .word $0120, $0140, $0160, $0180, $01E0

        ; 80/BEF9


      ; Entries for rlHandleMapMenuDecompressionDMA.
      aDecompressionDMAEntry80BEF9 .structDecompressionDMAEntry gcHiraganaFont, $1800, $4000 ; 80/BEF9

    .endsection Data80BEEFSection


    .section SetStatusScreenBGSettingsSection

      .al
      .xl

      rsSetStatusScreenBGSettings ; 80/BF01

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets TM=$17, TS=0, BG1-3SC |= 2, CGADSUB=$83, clears BG1-3 H/V scrolls for status screen

        sep #$20
        stz bBufferW12SEL
        stz bBufferW34SEL
        stz bBufferWOBJSEL
        lda #$17
        sta bBufferTM
        lda #$00
        sta bBufferTS
        lda bBufferBG1SC
        and #$FC
        ora #$02
        sta bBufferBG1SC
        lda bBufferBG2SC
        and #$FC
        ora #$02
        sta bBufferBG2SC
        lda bBufferBG3SC
        and #$FC
        ora #$02
        sta bBufferBG3SC
        lda #$00
        sta bBufferCGWSEL
        lda #$83
        sta bBufferCGADSUB
        rep #$20
        stz wBufferBG1VOFS
        stz wBufferBG2VOFS
        stz wBufferBG3VOFS
        stz wBufferBG1HOFS
        stz wBufferBG2HOFS
        stz wBufferBG3HOFS
        rts

        .databank 0

        ; 80/BF40

    .endsection SetStatusScreenBGSettingsSection


    .section StatusScreenBG3SplitHDMASection

      .al
      .xl

      aStatusScreenBG3SplitHDMA .dstruct structHDMADirectEntryInfo, rlStatusScreenBuildBG3SplitTable, rlStatusScreenBuildBG3SplitTable, aStatusScreenHDMAHalt, $0008C8, PPU_REG_BASE + $12, $02 ; 89/9140

    .endsection StatusScreenBG3SplitHDMASection


    .section StatusScreenBuildBG3SplitTableSection

      .al
      .xl

      rlStatusScreenBuildBG3SplitTable ; 89/914B

        .al
        .xl
        .autsiz
        .databank ?

        ; HDMA table for BG3's vertical scroll at $08C8: the top $57 lines stay put, the lines below scroll by wBufferBG3VOFS. The page header stays while the stats scroll.

        sep #$20
        lda #$57
        sta $08C8,b
        rep #$20
        lda #$FFFF
        sta $08C9,b
        sep #$20
        lda #$01
        sta $08CB,b
        rep #$20
        lda wBufferBG3VOFS
        sta $08CC,b
        sep #$20
        lda #$00
        sta $08CE,b
        rep #$20
        lda #$0000
        sta $08CF,b
        rtl

        .databank 0

        ; 89/9178

    .endsection StatusScreenBuildBG3SplitTableSection


    .section StatusScreenHDMAHaltSection

      .al
      .xl

      aStatusScreenHDMAHalt ; 89/9178
        HDMA_HALT

      aStatusScreenBG1SplitHDMA .dstruct structHDMADirectEntryInfo, rlStatusScreenBuildBG1SplitTable, rlStatusScreenBuildBG1SplitTable, aStatusScreenHDMAHalt, aStatusScreenBG1SplitTable, PPU_REG_BASE + $0E, $02 ; 89/917A

    .endsection StatusScreenHDMAHaltSection


    .section StatusScreenBuildBG1SplitTableSection

      .al
      .xl

      rlStatusScreenBuildBG1SplitTable ; 89/9185

        .al
        .xl
        .autsiz
        .databank ?

        ; As rlStatusScreenBuildBG3SplitTable, for BG1 (table at $7FB160, scrolled by wBufferBG1VOFS-1).

        sep #$20
        lda #$57
        sta aStatusScreenBG1SplitTable
        rep #$20
        lda #$FFFF
        sta aStatusScreenBG1SplitTable+1
        sep #$20
        lda #$01
        sta aStatusScreenBG1SplitTable+3
        rep #$20
        lda wBufferBG1VOFS
        dec a
        sta aStatusScreenBG1SplitTable+4
        sep #$20
        lda #$00
        sta aStatusScreenBG1SplitTable+6
        rep #$20
        lda #$0000
        sta aStatusScreenBG1SplitTable+7
        rtl

        .databank 0

        ; 89/91B9

    .endsection StatusScreenBuildBG1SplitTableSection


    .section StatusScreenGradientHDMASection

      .al
      .xl

      aStatusScreenGradientHDMA .dstruct structHDMADirectEntryInfo, rlStatusScreenInitGradientHDMA, rlStatusScreenGradientHDMAIdle, aStatusScreenHDMAHalt, aStatusScreenGradientTable, PPU_REG_BASE + $32, $00 ; 89/91B9

    .endsection StatusScreenGradientHDMASection


    .section StatusScreenInitGradientHDMASection

      .al
      .xl

      rlStatusScreenInitGradientHDMA ; 89/91C4

        .al
        .xl
        .autsiz
        .databank ?

        ; The gradient HDMA's start: writes the stat page's colour table (as if in step $01).

        lda #STATUS_SCREEN_STEP_BOTTOM_PAGE
        sta wGameStateStep,b
        jsl rlStatusScreenSetGradient
        stz wGameStateStep,b
        rtl

        .databank 0

        ; 89/91D2

      rlStatusScreenGradientHDMAIdle ; 89/91D2

        .al
        .xl
        .autsiz
        .databank ?

        ; The gradient HDMA's per-frame routine: nothing.

        rtl

        .databank 0

        ; 89/91D3

      rlStatusScreenBuildBG2SplitTableUnused ; 89/91D3

        .al
        .xl
        .autsiz
        .databank ?

        ; Nothing calls it. Builds an HDMA table for BG2's scroll at $08BC, as rlStatusScreenBuildBG3SplitTable does for BG3: $57 lines at 0, then wBufferBG2VOFS.

        sep #$20
        lda #$57
        sta $08BC,b
        rep #$20
        lda #$0000
        sta $08BD,b
        sep #$20
        lda #$01
        sta $08BF,b
        rep #$20
        lda wBufferBG2VOFS
        sta $08C0,b
        sep #$20
        lda #$00
        sta $08C2,b
        rep #$20
        lda #$0000
        sta $08C3,b
        rtl

        .databank 0

        ; 89/9200

    .endsection StatusScreenInitGradientHDMASection


    .section StatusScreenSetGradientSection

      .al
      .xl

      rlStatusScreenSetGradient ; 89/9200

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the background gradient for the current page into the COLDATA HDMA table at $7FB0B6: one for the stat page, one for the holy blood page, and another for the holy blood page of a unit with major Loptous blood.

        ldx #$0000
        lda wGameStateStep,b
        cmp #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        beq _9219

        _920B
        lda aStatusScreenStatPageGradient,x
        sta aStatusScreenGradientTable,x
        beq _923E
        inc x
        inc x
        bra _920B


        _9219
        lda wStatusScreenLoptousBlood
        cmp #MajorHolyBlood
        beq _9230

        _9222
        lda aStatusScreenHolyBloodPageGradient,x
        sta aStatusScreenGradientTable,x
        beq _923E
        inc x
        inc x
        bra _9222


        _9230
        lda aStatusScreenLoptousPageGradient,x
        sta aStatusScreenGradientTable,x
        beq _923E
        inc x
        inc x
        bra _9230


        _923E
        rtl

        .databank 0

        ; 89/923F

    .endsection StatusScreenSetGradientSection


    .section Data89923FSection

      .al
      .xl

      aStatusScreenStatPageGradient ; 89/923F

        ; Read by rlStatusScreenSetGradient.

        .word $E016, $E110, $E20D, $E30B, $E40A, $E508, $E508, $E801
        .word $E601, $E401, $E214, $E312, $E412, $E512, $E610, $E70E
        .word $E80D, $E910, $0000

        ; 89/9265

      aStatusScreenHolyBloodPageGradient ; 89/9265

        ; Read by rlStatusScreenSetGradient.

        .word $E016, $E110, $E20D, $E30B, $E40A, $E508, $E508, $E801
        .word $E601, $E401, $E118, $E214, $E414, $E512, $E612, $E711
        .word $E810, $0000

        ; 89/9289

      aStatusScreenLoptousPageGradient ; 89/9289

        ; Read by rlStatusScreenSetGradient.

        .word $E016, $E110, $E20D, $E30B, $E40A, $E508, $E508, $E801
        .word $E601, $E401, $E415, $E514, $E614, $E714, $E812, $E912
        .word $EA10, $0000

        ; 89/92AD

    .endsection Data89923FSection


    .section StatusScreenLoadPortraitSection

      .al
      .xl

      rlStatusScreenLoadPortrait ; 89/A138

        ; Runs on into built code at the end.
        .al
        .xl
        .autsiz
        .databank ?

        ; Loads the unit's portrait into sprite VRAM; character $2B uses portrait $2B4 when shown as an enemy.

        lda wStatusScreenCharacter
        cmp #$002B
        bne _A14C
        lda wStatusScreenFactionSlot
        beq _A14C
        lda #$02B4
        bra rlLoadPortraitAsSprites


        _A14C
        lda wStatusScreenCharacter

        .databank 0

        ; 89/A150

    .endsection StatusScreenLoadPortraitSection


    .section LoadPortraitAsSpritesSection

      .al
      .xl

      rlLoadPortraitAsSprites ; 89/A150

        .al
        .autsiz
        .databank ?

        ; Decompresses portrait A, sends it to sprite VRAM at $6200 and its palette to sprite palette 4; the last colour becomes $35AD unless the portrait data ID is $F3.

        ; portrait stuff for research

        ; A = portrait ID

        jsl rlDecompressDialoguePortrait

        lda #$0800
        sta wR0

        txa
        asl a
        tay
        lda #$6200
        sta wR1
        phx
        jsl rlDMAByPointer

        plx
        ldx #$001E
        ldy #$001E
        
          -
          lda [$27],y
          sta aOAMPaletteBuffer.aPalette4,b,y
          dec x
          dec x
          dec y
          dec y
          bpl -

        lda wStatusScreenCharacter
        jsl rlGetCharacterPortraitDataID
        cmp #$00F3
        beq +

          lda #$35AD
          sta $029C,b
        
        +
        rtl

        .databank 0

        ; 89/A18C

    .endsection LoadPortraitAsSpritesSection


    .section StatusScreenFadeInSection

      .al
      .xl

      rsStatusScreenFadeIn ; 89/A2ED

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Step $09: brightens by wStatusScreenFadeStep a frame; at full brightness goes to step wStatusScreenStepAfterFade.

        sep #$20
        lda bBufferINIDISP
        clc
        adc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        and #$00FF
        cmp #$000F
        bcc _A311
        sep #$20
        lda #$0F
        sta bBufferINIDISP
        rep #$20
        lda wStatusScreenStepAfterFade
        sta wGameStateStep,b

        _A311
        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        lda wStatusScreenStepAfterFade
        cmp #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        beq _A32A
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _A32A
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rts

        .databank 0

        ; 89/A32E

      rsStatusScreenFadeOut ; 89/A32E

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Step $0A: darkens by wStatusScreenFadeStep a frame; at black goes to step wStatusScreenStepAfterFade, and if another unit is to be shown (wStatusScreenReopenMode set) selects it (wStatusScreenNextUnit).

        sep #$20
        lda bBufferINIDISP
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        bpl _A35B
        sep #$20
        lda #$80
        sta bBufferINIDISP
        rep #$20
        lda wStatusScreenStepAfterFade
        sta wGameStateStep,b
        lda wStatusScreenReopenMode
        beq _A35B
        lda wStatusScreenNextUnit
        sta @l wSelectedUnitDataRAMPointer
        rts


        _A35B
        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        lda wBufferBG2VOFS
        cmp #$0110
        beq _A372
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _A372
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rts

        .databank 0

        ; 89/A376

    .endsection StatusScreenFadeInSection
