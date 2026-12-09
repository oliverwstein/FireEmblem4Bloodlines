; The unit window: the sortable list of units opened from the map menu, with pages,
; sort orders (by stat, weapon rank, skill...), unit swapping, item and weapon rank
; icons, map sprites and its own HDMA effects. Code in banks $80 and $8B.
;
; rsUnitWindowOpen sets it up as a main loop routine; then game state routines
; $20 (rlUnitWindowHandleInput), $21 (rlUnitWindowShow) and $22
; (rlUnitWindowRunPageTurnInput) run it, with wGameStateStep as the page (0-5).
; Its variables are at $7F82C7-$7F8438 (include/wram/Bank7F.h); other screens reuse
; that RAM, such as the item, skill and data windows (item_window.asm,
; skill_window.asm, data_window.asm).
;
; FE5 kept this code, and the FE5 disassembly (github.com/ZaneAvernathy/FireEmblem5)
; names it UnitWindowFE4...; the routines named here were matched with it by their code.
; Its descriptions of the FE4 behaviour are a good guide to these routines.
; rlAddToUnitJoinOrder and rlRemoveFromUnitJoinOrder sit in the middle of this code
; but are in engine/units/join_order.asm.
;
; The window's code is in this folder:
;   open.asm        opening it: variables, graphics, BG and HDMA, building the list
;                   (units, names, skill icons)
;   input.asm       game state routines $20-$22: input, actions, closing
;   pages.asm       the six pages: turning them and drawing their columns
;   navigation.asm  moving through the list, and swapping two units' places
;   sorting.asm     picking a sort, the sort labels and scores, the saved order
;   sprites.asm     the OAM: cursors, map sprites, page and weapon rank sprites,
;                   the line highlight colours
;   icons.asm       item and weapon rank icons and their palettes, which many other
;                   screens use too (rlCopyItemIcon, rlUnitWindowCopySpritePalette1/2)


    .section UnitWindowOpenSection

      .al
      .xl

      rsUnitWindowOpen ; 80/C3E6

        .al
        .xl
        .autsiz
        .databank ?

        ; Main loop routine that opens the unit window (rlMapMenuOpenUnitWindow in the map menu installs it): resets the screen and the engines, sets up the window's variables, BG and HDMA, then hands the main loop on. Not matched in FE5; named from its callees.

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
        lda #$2800
        sta wR6
        lda #$1000
        sta wR7
        lda #$5800
        sta wR8
        jsl rlSetLayerPositionsAndSizes
        jsl rlClearUnitWindowAndTerrainWindowProcs
        jsl rlActiveSpriteEngineReset
        jsl rlResetHDMAEngine
        jsl rlResetIRQEngine
        lda wUnitWindowCaller
        cmp #<>rsOpenStatusScreen
        beq _C447
        jsr rsUnitWindowInitializeLineVariables

        _C447
        jsr rsUnitWindowInitializeVariables
        jsr rsUnitWindowCopyGraphics
        jsr rsUnitWindowSetBGSettings
        jsr rsUnitWindowSetHDMA
        jsr rsUnitWindowBuildList
        jsl rlUploadAllStandingMapSprites
        lda #GAMESTATE_UNIT_WINDOW_SETUP
        sta wGameStateRoutine1,b
        lda #GAMESTATE_UNIT_WINDOW_UPKEEP
        sta wGameStateRoutine2,b
        lda #<>rsRunFrameTasks
        sta wMainLoopPointer
        jsl rlEnableVBlank
        plp
        rts

        .databank 0

        ; 80/C471

      rsUnitWindowInitializeVariables ; 80/C471

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowInitializeVariables.

        lda wUnitWindowPage
        sta wGameStateStep,b
        lda #$0000
        sta wUnitWindowCurrentNameLine
        sta $7F83F7
        sta $7F83F9
        sta wUnitWindowProcessingHighlightLine
        sta wUnitWindowProcessingHighlightOffset
        sta wUnitWindowCurrentLineSlotOffset
        sta $7F8401
        sta wDebugMenuScreenIndex+1
        sta wUnitWindowCurrentItemIconSlot
        sta wUnitWindowLastScrolledFlag
        sta $7F82D7
        sta wUnitWindowScrollingStep
        sta wUnitWindowScrollingFlag
        sta wUnitWindowHighlightCounter
        sta wUnitWindowPageScrollFlag
        sta wUnitWindowAction
        sta wUnitWindowSortTypeFlag
        sta wUnitWindowUnitSwapStep
        sta wUnitWindowUnitSwapStartSlot
        sta wUnitWindowUnitSwapStartCursorYCoordinate
        lda #$0000
        tax

        _C4CF
        sta aUnitWindowSpriteSlots,x
        inc a
        inc x
        inc x
        cmp #$0018
        bne _C4CF
        lda #$0000
        ldx #$0000

        _C4E1
        sta aUnitWindowSortScores,x
        inc x
        inc x
        cpx #$0030
        bne _C4E1
        jsr rsUnitWindowGetUnits
        jsl rlUnitWindowGetPromotionFlagsAndWeapons
        rts

        .databank 0

        ; 80/C4F4

      rsUnitWindowInitializeLineVariables ; 80/C4F4

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowInitializeFE4LineVariables.

        jsl rlSaveDeploymentMapSprites
        lda #$0000
        sta wUnitWindowCaller
        sta wStatusScreenCaller
        sta wUnitWindowCurrentHighlightLine
        sta wUnitWindowScrolledLines
        sta wUnitWindowScrollPixels
        sta wUnitWindowCurrentColumn
        lda #$0001
        sta wUnitWindowCurrentLine
        lda #$003A
        sta wUnitWindowCursorYCoordinate
        lda #$0000
        sta wUnitWindowHighlightStep
        lda #$00E8
        sta aUnitWindowHighlightColors
        rts

        .databank 0

        ; 80/C530

      rsUnitWindowCopyGraphics ; 80/C530

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the window's tiles and tilemaps to VRAM and its palettes to the palette buffer, then the equipped weapon icons. FE5: rlUnitWindowCopyGraphics.

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppWindowFrames, $0C00, $80, $6000

        lda #(`aDecompressionDMAEntry80C5BE)<<8
        sta lR19+1
        lda #<>aDecompressionDMAEntry80C5BE
        sta lR19
        jsl rlHandleMapMenuDecompressionDMA
        jsl rlDMAByStruct

          .structDMAToVRAM g2bppMenuLabels, $1800, $80, $9800

        jsl rlClearVRAM6000
        jsl rlDMAByStruct

          .structDMAToVRAM g4bppMenuCursorSprites, $0400, $80, $C000

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppWeaponTypeIcons, $0800, $80, $C800

        jsl rlDMAByStruct

          .structDMAToVRAM g4bppSkillIcons, $0C00, $80, $0000

        ldx #$0200

        _C586
        lda aWindowPalette-2,x
        sta aBGPaletteBuffer-2,x
        dec x
        dec x
        bne _C586
        lda #$0000
        sta aBGPaletteBuffer,b
        ldx #$001E

        _C599
        lda aPortraitAndMapUIOAMPalettes+2,x
        sta aOAMPaletteBuffer.aPalette6,b,x
        dec x
        dec x
        bpl _C599
        ldx #$001E

        _C5A7
        lda aMenuSpritePalette7Slice+2,x
        sta aOAMPaletteBuffer.aPalette7,b,x
        dec x
        dec x
        bpl _C5A7
        lda #$0005
        jsl rlUnitWindowCopySpritePalette2
        jsl rlUnitWindowCopyAllEquippedWeaponIcons
        rts

        .databank 0

        ; 80/C5BE


      ; Entries for rlHandleMapMenuDecompressionDMA.
      aDecompressionDMAEntry80C5BE .structDecompressionDMAEntry gcHiraganaFont, $1800, $4000 ; 80/C5BE

    .endsection UnitWindowOpenSection


    .section UnitWindowCopyAllEquippedWeaponIconsSection

      .al
      .xl

      rlUnitWindowCopyAllEquippedWeaponIcons ; 80/C5C6

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowFE4CopyAllEquippedWeaponIcons.

        lda #$0000

        _C5C9
        sta wUnitWindowCurrentItemIconSlot
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        beq _C5F7
        sta wSelectedUnitDataRAMPointer,b
        jsl rlUnitWindowGetEquippedWeaponID
        pha
        lda wUnitWindowCurrentItemIconSlot
        asl a
        tax
        lda aUnitWindowWeaponIconTiles,x
        tax
        pla
        jsl rlCopyItemIcon
        lda wUnitWindowCurrentItemIconSlot
        inc a
        cmp #$0018
        bne _C5C9

        _C5F7
        rtl

        .databank 0

        ; 80/C5F8

    .endsection UnitWindowCopyAllEquippedWeaponIconsSection


    .section Data80C5F8Section

      .al
      .xl

      aUnitWindowWeaponIconTiles ; 80/C5F8

        ; Read by rlUnitWindowCopyAllEquippedWeaponIcons.

        .word $00E0, $00E2, $00E4, $00E6, $00E8, $00EA, $00EC, $00EE
        .word $0100, $0102, $0104, $0106, $0108, $010A, $010C, $010E
        .word $0120, $0122, $0124, $0126, $0128, $012A, $012C, $012E

        ; 80/C628

    .endsection Data80C5F8Section


    .section UnitWindowSetBGSettingsSection

      .al
      .xl

      rsUnitWindowSetBGSettings ; 80/C628

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rsUnitWindowSetBGSettings.

        sep #$20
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
        lda #$15
        sta bBufferTM
        lda #$00
        sta bBufferTS
        lda #$00
        sta bBufferTMW
        lda #$00
        sta bBufferTSW
        lda #$00
        sta bBufferW12SEL
        lda #$00
        sta bBufferW34SEL
        lda #$00
        sta bBufferWOBJSEL
        lda #$00
        sta bBufferWH0
        lda #$FF
        sta bBufferWH1
        lda #$00
        sta bBufferWH2
        sta bBufferWH3
        lda #$00
        sta bBufferWBGLOG
        sta bBufferWOBJLOG
        lda #$00
        sta bBufferCGWSEL
        lda #$81
        sta bBufferCGADSUB
        lda #$E0
        sta bBufferCOLDATA_1
        sta bBufferCOLDATA_2
        sta bBufferCOLDATA_3
        rep #$20
        stz wBufferBG1HOFS
        stz wBufferBG3HOFS
        stz wBufferBG2HOFS
        stz wBufferBG2VOFS
        lda #$0000
        sta wBufferBG1VOFS
        sta wBufferBG3VOFS
        rts

        .databank 0

        ; 80/C694

      rsUnitWindowSetHDMA ; 80/C694

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets up the HDMA that scrolls the BG layers. FE5: rlUnitWindowFE4SetHDMA.

        lda #(`aUnitWindowBG3VOFSHDMAInfo)<<8
        sta lR44+1
        lda #<>aUnitWindowBG3VOFSHDMAInfo
        sta lR44
        jsl rlHDMAEngineCreateEntry
        lda #(`aUnitWindowBG1VOFSHDMAInfo)<<8
        sta lR44+1
        lda #<>aUnitWindowBG1VOFSHDMAInfo
        sta lR44
        jsl rlHDMAEngineCreateEntry
        lda #(`aUnitWindowCGADSUBHDMAInfo)<<8
        sta lR44+1
        lda #<>aUnitWindowCGADSUBHDMAInfo
        sta lR44
        jsl rlHDMAEngineCreateEntry
        lda #(`aUnitWindowBG2VOFSHDMAInfo)<<8
        sta lR44+1
        lda #<>aUnitWindowBG2VOFSHDMAInfo
        sta lR44
        jsl rlHDMAEngineCreateEntry
        rts

        .databank 0

        ; 80/C6CD

    .endsection UnitWindowSetBGSettingsSection


    .section UnitWindowBG3VOFSHDMAInfoSection

      .al
      .xl

      aUnitWindowBG3VOFSHDMAInfo .dstruct structHDMADirectEntryInfo, rlUnitWindowBG3VOFSHDMAInit, rlUnitWindowBG3VOFSHDMACycle, aUnitWindowBG3VOFSHDMACode, aUnitWindowBG3VOFSHDMATable, PPU_REG_BASE + $12, $02 ; 80/C6CD

    .endsection UnitWindowBG3VOFSHDMAInfoSection


    .section UnitWindowBG3VOFSHDMAInitSection

      .al
      .xl

      rlUnitWindowBG3VOFSHDMAInit ; 80/C6D8

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowBG3VOFSHDMAInit.

        rtl

        .databank 0

        ; 80/C6D9

      rlUnitWindowBG3VOFSHDMACycle ; 80/C6D9

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowBG3VOFSHDMAOnCycle.

        lda wUnitWindowPageScrollFlag
        bne _C715
        sep #$20
        lda #$35
        sta aUnitWindowBG3VOFSHDMATable
        rep #$20
        lda #$0000
        sta aUnitWindowBG3VOFSHDMATable + 1
        sep #$20
        lda #$01
        sta aUnitWindowBG3VOFSHDMATable + 3
        rep #$20
        lda wUnitWindowScrollPixels
        inc a
        inc a
        sta aUnitWindowBG3VOFSHDMATable + 4
        sep #$20
        lda #$00
        sta aUnitWindowBG3VOFSHDMATable + 6
        rep #$20
        lda #$0000
        sta aUnitWindowBG3VOFSHDMATable + 7

        _C715
        rtl

        .databank 0

        ; 80/C716

    .endsection UnitWindowBG3VOFSHDMAInitSection


    .section UnitWindowBG3VOFSHDMACodeSection

      .al
      .xl

      aUnitWindowBG3VOFSHDMACode ; 80/C716
        HDMA_HALT

      aUnitWindowBG1VOFSHDMAInfo .dstruct structHDMADirectEntryInfo, rlUnitWindowBG1VOFSHDMAInit, rlUnitWindowBG1VOFSHDMACycle, aUnitWindowBG1VOFSHDMACode, aUnitWindowBG1VOFSHDMATable, PPU_REG_BASE + $0E, $02 ; 80/C718

    .endsection UnitWindowBG3VOFSHDMACodeSection


    .section UnitWindowBG1VOFSHDMAInitSection

      .al
      .xl

      rlUnitWindowBG1VOFSHDMAInit ; 80/C723

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowBG1VOFSHDMAInit.

        rtl

        .databank 0

        ; 80/C724

      rlUnitWindowBG1VOFSHDMACycle ; 80/C724

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowBG1VOFSHDMAOnCycle.

        lda wUnitWindowPageScrollFlag
        bne _C75F
        sep #$20
        lda #$35
        sta aUnitWindowBG1VOFSHDMATable
        rep #$20
        lda #$FFFF
        sta aUnitWindowBG1VOFSHDMATable + 1
        sep #$20
        lda #$01
        sta aUnitWindowBG1VOFSHDMATable + 3
        rep #$20
        lda wUnitWindowScrollPixels
        dec a
        sta aUnitWindowBG1VOFSHDMATable + 4
        sep #$20
        lda #$00
        sta aUnitWindowBG1VOFSHDMATable + 6
        rep #$20
        lda #$0000
        sta aUnitWindowBG1VOFSHDMATable + 7

        _C75F
        rtl

        .databank 0

        ; 80/C760

    .endsection UnitWindowBG1VOFSHDMAInitSection


    .section UnitWindowBG1VOFSHDMACodeSection

      .al
      .xl

      aUnitWindowBG1VOFSHDMACode ; 80/C760
        HDMA_HALT

      aUnitWindowCGADSUBHDMAInfo .dstruct structHDMADirectEntryInfo, rlUnitWindowCGADSUBHDMAInit, rlUnitWindowCGADSUBHDMACycle, aUnitWindowCGADSUBHDMACode, aUnitWindowCGADSUBHDMATable, PPU_REG_BASE + $31, $03 ; 80/C762

    .endsection UnitWindowBG1VOFSHDMACodeSection


    .section UnitWindowCGADSUBHDMAInitSection

      .al
      .xl

      rlUnitWindowCGADSUBHDMAInit ; 80/C76D

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowCGADSUBHDMAInit.

        rtl

        .databank 0

        ; 80/C76E

      rlUnitWindowCGADSUBHDMACycle ; 80/C76E

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowCGADSUBHDMAOnCycle.

        lda wUnitWindowPageScrollFlag
        beq _C778
        jml _C889


        _C778
        ldx #$0000
        sep #$20
        lda #$08
        sta aUnitWindowCGADSUBHDMATable
        rep #$20
        lda #$0000
        sta aUnitWindowCGADSUBHDMATable + 1
        lda #$E000
        sta aUnitWindowCGADSUBHDMATable + 3
        inc x
        inc x
        inc x
        inc x
        inc x
        sep #$20
        lda #$10
        sta aUnitWindowCGADSUBHDMATable,x
        rep #$20
        lda #$8181
        sta aUnitWindowCGADSUBHDMATable + 1,x
        lda #$E000
        sta aUnitWindowCGADSUBHDMATable + 3,x
        inc x
        inc x
        inc x
        inc x
        inc x
        sep #$20
        lda #$0A
        sta aUnitWindowCGADSUBHDMATable,x
        rep #$20
        lda #$8181
        sta aUnitWindowCGADSUBHDMATable + 1,x
        lda #$E100
        sta aUnitWindowCGADSUBHDMATable + 3,x
        inc x
        inc x
        inc x
        inc x
        inc x
        sep #$20
        lda #$10
        sta aUnitWindowCGADSUBHDMATable,x
        rep #$20
        lda #$8181
        sta aUnitWindowCGADSUBHDMATable + 1,x
        lda #$E100
        sta aUnitWindowCGADSUBHDMATable + 3,x
        inc x
        inc x
        inc x
        inc x
        inc x
        sep #$20
        lda #$05
        sta aUnitWindowCGADSUBHDMATable,x
        rep #$20
        lda #$8181
        sta aUnitWindowCGADSUBHDMATable + 1,x
        lda #$E200
        sta aUnitWindowCGADSUBHDMATable + 3,x
        inc x
        inc x
        inc x
        inc x
        inc x
        lda #$0000
        sta wUnitWindowProcessingHighlightLine
        lda #$0000
        sta wUnitWindowProcessingHighlightOffset

        _C81A
        phx
        lda wUnitWindowProcessingHighlightLine
        tax
        lda aUnitWindowHighlightLineCounts,x
        sta wR0
        inc x
        txa
        sta wUnitWindowProcessingHighlightLine
        plx
        lda wR0
        and #$00FF
        sep #$20
        sta aUnitWindowCGADSUBHDMATable,x
        rep #$20
        phx
        lda wUnitWindowProcessingHighlightOffset
        tax
        tay
        lda aUnitWindowHighlightLineColors,x
        plx
        sep #$20
        sta aUnitWindowCGADSUBHDMATable + 1,x
        sta aUnitWindowCGADSUBHDMATable + 2,x
        rep #$20
        phx
        tyx
        lda aUnitWindowHighlightLineColors + 1,x
        sta @l wR0
        txa
        clc
        adc #$0003
        sta wUnitWindowProcessingHighlightOffset
        plx
        lda @l wR0
        sta aUnitWindowCGADSUBHDMATable + 3,x
        inc x
        inc x
        inc x
        inc x
        inc x
        cpx #$00A0
        bne _C81A
        sep #$20
        lda #$00
        sta aUnitWindowCGADSUBHDMATable,x
        rep #$20
        lda #$0000
        sta aUnitWindowCGADSUBHDMATable + 1,x

        _C889
        rtl

        .databank 0

        ; 80/C88A

    .endsection UnitWindowCGADSUBHDMAInitSection


    .section UnitWindowCGADSUBHDMACodeSection

      .al
      .xl

      aUnitWindowCGADSUBHDMACode ; 80/C88A
        HDMA_HALT

      aUnitWindowBG2VOFSHDMAInfo .dstruct structHDMADirectEntryInfo, rlUnitWindowBG2VOFSHDMAInit, rlUnitWindowBG2VOFSHDMACycle, aUnitWindowBG2VOFSHDMACode, aUnitWindowBG1VOFSHDMATable + 12, PPU_REG_BASE + $10, $02 ; 80/C88C

    .endsection UnitWindowCGADSUBHDMACodeSection


    .section UnitWindowBG2VOFSHDMAInitSection

      .al
      .xl

      rlUnitWindowBG2VOFSHDMAInit ; 80/C897

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowBG2VOFSHDMAInit.

        rtl

        .databank 0

        ; 80/C898

      rlUnitWindowBG2VOFSHDMACycle ; 80/C898

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowBG2VOFSHDMAOnCycle.

        lda wUnitWindowPageScrollFlag
        bne _C8D2
        sep #$20
        lda #$35
        sta aUnitWindowBG1VOFSHDMATable + 12
        rep #$20
        lda #$FFFF
        sta aUnitWindowBG1VOFSHDMATable + 13
        sep #$20
        lda #$01
        sta aUnitWindowBG1VOFSHDMATable + 15
        rep #$20
        lda wUnitWindowScrollPixels
        sta aUnitWindowBG1VOFSHDMATable + $10
        sep #$20
        lda #$00
        sta aUnitWindowBG1VOFSHDMATable + $12
        rep #$20
        lda #$0000
        sta aUnitWindowBG1VOFSHDMATable + $13

        _C8D2
        rtl

        .databank 0

        ; 80/C8D3


      aUnitWindowBG2VOFSHDMACode ; 80/C8D3

        HDMA_HALT

    .endsection UnitWindowBG2VOFSHDMAInitSection


    .section UnitWindowGetUnitsSection

      .al
      .xl

      rsUnitWindowGetUnits ; 80/C8D5

        .al
        .xl
        .autsiz
        .databank ?

        ; Gets the unit count and deployment slots for the list. FE5: rsUnitWindowFE4GetUnits.

        lda #$0000
        sta wR0
        sta wR1
        jsl rlGetFactionSlotUnitCount
        sta wUnitWindowMaxRows
        lda #$0001
        sta wRoutineVariable1,b

        _C8EA
        lda #$0000
        jsl rlGetUnitRAMDataPointerByFactionSlotEntryID
        lda wSelectedUnitDataRAMPointer,b
        beq _C919
        jsl rlGetSelectedUnitStatus
        cmp #StatusCaptive
        beq _C908
        jsl rlGetSelectedUnitStates
        bit #UnitStateDead
        beq _C90C

        _C908
        inc wR1
        bra _C919


        _C90C
        lda wR0
        asl a
        tax
        lda wSelectedUnitDataRAMPointer,b
        sta aUnitWindowDeploymentSlots,x
        inc wR0

        _C919
        lda wRoutineVariable1,b
        inc a
        sta wRoutineVariable1,b
        cmp #$0019
        bne _C8EA
        lda wR1
        sta wUnitWindowSkippedUnitCount
        lda wUnitWindowMaxRows
        sec
        sbc wR1
        sta wUnitWindowMaxRows
        sec
        sbc #$000A
        bpl _C93F
        lda #$0000

        _C93F
        sta wUnitWindowCanScrollDownFlag
        lda wUnitWindowMaxRows
        asl a
        tax
        lda #$0000
        sta aUnitWindowDeploymentSlots,x
        rts

        .databank 0

        ; 80/C951

      rsUnitWindowBuildList ; 80/C951

        .al
        .xl
        .autsiz
        .databank ?

        ; Builds the list: draws the window's BG3 and row tilemaps for wUnitWindowMaxRows rows, restores the order saved by rlUnitWindowSaveListOrder if the window was open before, sorts by wUnitWindowSortType and wUnitWindowSortDirection, then draws names and skills.

        lda #$00CE
        jsl rlUnitWindowFillBG3Buffer
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $1000, $80, $B000

        jsl rlDMAByStruct

          .structDMAToVRAM gUnitWindowListTilemap, $01C0, $80, $5000

        lda wUnitWindowMaxRows
        cmp #$000A
        bcs _C97E
        lda #$000A

        _C97E
        xba
        lsr a
        sec
        sbc #$0040
        sta wR0
        phk
        plb
        .databank $80
        ldx #$0000
        ldy #$0000

        _C98E
        cpy #$00C0
        bne _C996
        ldy #$0000

        _C996
        lda <>aUnitWindowListHeaderTiles0,b,y
        sta aBG2TilemapBuffer.Page0 + $1C0,x
        inc x
        inc x
        inc y
        inc y
        txa
        cmp @l wR0
        bne _C98E
        phk
        plb
        .databank $80
        ldy #$0000

        _C9AD
        lda <>aUnitWindowListHeaderTiles1,b,y
        sta aBG2TilemapBuffer.Page0 + $1C0,x
        inc x
        inc x
        inc y
        inc y
        cpy #$0080
        bne _C9AD
        jsl rlUnitWindowGetUnitSpriteInfos
        lda bUnitWindowHasSavedOrder
        and #$00FF
        beq _C9E9
        lda wUnitWindowSortType
        sta $7F82F7
        lda #UNIT_WINDOW_SORT_SAVED_ORDER
        sta wUnitWindowSortType
        jsl rlUnitWindowGetSortScores
        jsl rlUnitWindowSetSortDescending
        lda $7F82F7
        sta wUnitWindowSortType

        _C9E9
        jsl rlUnitWindowGetSortScores
        lda wUnitWindowSortDirection
        bne _C9F9
        jsl rlUnitWindowSetSortDescending
        bra _C9FD


        _C9F9
        jsl rlUnitWindowSetSortAscending

        _C9FD
        sep #$20
        lda #$01
        sta bUnitWindowHasSavedOrder
        rep #$20
        jsl rlUnitWindowGetPromotionFlagsAndWeapons
        .if LANG == "jpn"
          jsl rlUnitWindowDrawUnitNames
        .else
          jsl rlVWFUnitListInitAndDrawNames   ; engine/localization; same size
        .endif
        jsl rlUnitWindowDrawPage
        jsl rlDMAByStruct

          .structDMAToVRAM aBG2TilemapBuffer.Page0 + $1C0, $0E40, $80, $51C0

        jsl rlUnitWindowDrawUnitSkills
        rts

        .databank 0

        ; 80/CA25

    .endsection UnitWindowGetUnitsSection


    .section Data80CA25Section

      .al
      .xl

      aUnitWindowListHeaderTiles0 ; 80/CA25

        ; Read by rsUnitWindowBuildList.

        .word $0322, $0308, $0309, $030A, $030B, $030C, $030D, $030E
        .word $0308, $0309, $030A, $030B, $030C, $030D, $030E, $0308
        .word $0309, $030A, $030B, $030C, $030D, $030E, $0308, $0309
        .word $030A, $030B, $030C, $030D, $030E, $0308, $0309, $0323
        .word $0322, $0318, $0319, $031A, $031B, $031C, $031D, $031E
        .word $0318, $0319, $031A, $031B, $031C, $031D, $031E, $0318
        .word $0319, $031A, $031B, $031C, $031D, $031E, $0318, $0319
        .word $031A, $031B, $031C, $031D, $031E, $0318, $0319, $0323
        .word $0322, $0328, $0329, $032A, $032B, $032C, $032D, $032E
        .word $0328, $0329, $032A, $032B, $032C, $032D, $032E, $0328
        .word $0329, $032A, $032B, $032C, $032D, $032E, $0328, $0329
        .word $032A, $032B, $032C, $032D, $032E, $0328, $0329, $0323
        .word $0322, $0338, $0339, $033A, $033B, $033C, $033D, $033E
        .word $0338, $0339, $033A, $033B, $033C, $033D, $033E, $0338
        .word $0339, $033A, $033B, $033C, $033D, $033E, $0338, $0339
        .word $033A, $033B, $033C, $033D, $033E, $0338, $0339, $0323

        ; 80/CB25

      aUnitWindowListHeaderTiles1 ; 80/CB25

        ; Read by rsUnitWindowBuildList.

        .word $0304, $0305, $0308, $0309, $030A, $030B, $030C, $030D
        .word $030C, $030D, $030E, $0308, $0309, $030A, $030B, $030C
        .word $030D, $030E, $0308, $0309, $030A, $030B, $030C, $030D
        .word $030E, $0308, $0309, $030A, $030B, $030C, $0306, $0307
        .word $0314, $0315, $0321, $0321, $0321, $0321, $0321, $0321
        .word $0321, $0321, $0321, $0321, $0321, $0321, $0321, $0321
        .word $0321, $0321, $0321, $0321, $0321, $0321, $0321, $0321
        .word $0321, $0321, $0321, $0321, $0321, $0321, $0316, $0317

        ; 80/CBA5

    .endsection Data80CA25Section


    .section UnitWindowDrawUnitNamesSection

      .al
      .xl

      rlUnitWindowDrawUnitNames ; 80/CBA5

        .al
        .xl
        .autsiz
        .databank ?

        ; FE5: rlUnitWindowFE4DrawUnitNames.

        phk
        plb
        .databank $80


        lda #(`aUnitWindowBG3TilemapEntry)<<8
        sta lMapMenuTilemapRAMEntryPointer+1,b
        lda #<>aUnitWindowBG3TilemapEntry
        sta lMapMenuTilemapRAMEntryPointer,b
        lda #$0000

        _CBB6
        sta wUnitWindowCurrentNameLine
        tax
        lda aUnitWindowDeploymentSlots,x
        beq _CC04
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitNamePointer
        lda #$2000
        sta aCurrentTilemapInfo,b
        jsl rlGetSelectedUnitStates
        bit #UnitStateMoved
        bne _CBE0
        jsl rlGetSelectedUnitStatus
        cmp #StatusSleep
        bne _CBE6

        _CBE0
        lda #$2400
        sta aCurrentTilemapInfo,b

        _CBE6
        lda wUnitWindowCurrentNameLine
        tay
        ldx <>aUnitWindowUnitNamePositions,b,y
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawUnitListName           ; engine/localization; same size
        .endif
        lda wUnitWindowCurrentNameLine
        inc a
        inc a
        bra _CBB6


        _CC04
        rtl

        .databank 0

        ; 80/CC05

    .endsection UnitWindowDrawUnitNamesSection


    .section Data80CC05Section

      .al
      .xl

      aUnitWindowUnitNamePositions ; 80/CC05

        ; Read by rlUnitWindowDrawUnitNames.

        .word $0704, $0904, $0B04, $0D04, $0F04, $1104, $1304, $1504
        .word $1704, $1904, $1B04, $1D04, $1F04, $2104, $2304, $2504
        .word $2704, $2904, $2B04, $2D04, $2F04, $3104, $3304, $3504

        ; 80/CC35

    .endsection Data80CC05Section


    .section UnitWindowDrawUnitSkillsSection

      .al
      .xl

      rlUnitWindowDrawUnitSkills ; 80/CC35

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the units' skill icons. FE5: rlUnitWindowFE4DrawUnitSkills.

        lda #$0324
        ldx #$1000

        _CC3B
        sta aBG2TilemapBuffer - 2,x
        dec x
        dec x
        bne _CC3B
        lda #$0000

        _CC46
        sta wR15
        asl a
        tax
        lda aUnitWindowDeploymentSlots,x
        beq _CCC5
        sta wSelectedUnitDataRAMPointer,b
        jsl rlCollectSelectedUnitIconSkills
        lda $7E2000
        beq _CCBD
        lda #$0000
        sta wR12

        _CC62
        sta wR14
        tax
        lda $7E2002,x
        and #$00FF
        sta wR13
        beq _CCB5
        txa
        asl a
        tax
        lda aUnitWindowSkillIconTiles,x
        beq _CCB5
        sta wR13
        lda wR12
        asl a
        tax
        lda aUnitWindowSkillIconColumnOffsets,x
        sta wR0
        lda wR15
        asl a
        tax
        lda aUnitWindowSkillIconRowOffsets,x
        ora wR0
        sta wR0
        lda wR13
        ldx wR0
        sta aBG2TilemapBuffer,x
        inc a
        sta aBG2TilemapBuffer.Page0 + 2,x
        txa
        clc
        adc #$0040
        tax
        lda wR13
        clc
        adc #$0010
        sta aBG2TilemapBuffer,x
        inc a
        sta aBG2TilemapBuffer.Page0 + 2,x
        inc wR12

        _CCB5
        lda wR14
        inc a
        cmp #$001D
        bne _CC62

        _CCBD
        lda wR15
        inc a
        cmp #$0018
        bne _CC46

        _CCC5
        jsl rlDMAByStruct

          .structDMAToVRAM aBG2TilemapBuffer.Page0 + $1C0, $0C80, $80, $21C0

        rtl

        .databank 0

        ; 80/CCD3

    .endsection UnitWindowDrawUnitSkillsSection


    .section Data80CCD3Section

      .al
      .xl

      aUnitWindowSkillIconColumnOffsets ; 80/CCD3

        ; Read by rlUnitWindowDrawUnitSkills.

        .word $001A, $0020, $0026, $002C, $0032, $0038, $003A, $003C

        ; 80/CCE3

      aUnitWindowSkillIconRowOffsets ; 80/CCE3

        ; Read by rlUnitWindowDrawUnitSkills.

        .byte $C0, $01, $40, $02, $C0, $02, $40, $03, $C0, $03, $40, $04, $C0, $04, $40, $05
        .byte $C0, $05, $40, $06, $C0, $06, $40, $07, $C0, $07, $40, $08, $C0, $08, $40, $09
        .byte $C0, $09, $40, $0A, $C0, $0A, $40, $0B, $C0, $0B, $40, $0C, $C0, $0C, $40, $0D

      aItemWindowBG3TilemapEntry ; 80/CD13
        .byte $20, $20, $00, $00, $00, $00, $88, $83, $7E

      aItemWindowListTilemapEntry ; 80/CD1C
        .byte $10, $00, $00, $00, $00, $00, $D0, $89, $7F

      aItemWindowDescTilemapEntry ; 80/CD25
        .byte $30, $01, $00, $00, $00, $00, $50, $AF, $7F

        ; 80/CD2E

    .endsection Data80CCD3Section


    .section UnitWindowGetPromotionFlagsAndWeaponsSection

      .al
      .xl

      rlUnitWindowGetPromotionFlagsAndWeapons ; 8B/CD89

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; For each line: whether the unit can promote now (aUnitWindowReadyToPromoteFlags) and its equipped weapon's data pointer ($7F835F).

        ldx #$0000

        _CD8C
        lda aUnitWindowDeploymentSlots,x
        beq _CDB4
        sta wSelectedUnitDataRAMPointer,b
        ldy #$0000
        jsl rlGetPromotedClassIfAvailable
        lda $7E2000
        cmp #$0001
        bne _CDA8
        ldy #$0001

        _CDA8
        tya
        sta aUnitWindowReadyToPromoteFlags,x
        inc x
        inc x
        cpx #$0030
        bne _CD8C

        _CDB4
        lda #$0000
        sta wR15

        _CDB9
        ldx wR15
        lda aUnitWindowDeploymentSlots,x
        beq _CDD7
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetFirstEquippableWeaponInInventory
        ldx wR15
        lda wCurrentItemDataROMPointer,b
        sta aUnitWindowEquippedWeaponPointers,x
        inc wR15
        inc wR15
        bra _CDB9


        _CDD7
        rtl

        .databank 0

        ; 8B/CDD8

    .endsection UnitWindowGetPromotionFlagsAndWeaponsSection


    .section Data8BCECASection

      .al
      .xl

      aUnitWindowSkillIconTiles ; 8B/CECA

        ; Read by rlUnitWindowDrawUnitSkills, rsUnitWindowGetSkillsSortScores.

        .word $0000, $0000, $3806, $3800, $3802, $3804, $3844, $0000
        .word $3846, $0000, $0000, $0000, $3808, $0000, $380C, $380E
        .word $3820, $3822, $3824, $3826, $3828, $382A, $382C, $382E
        .word $3840, $3842, $0000, $0000, $3848, $384A, $0000, $0000

        ; 8B/CF0A

    .endsection Data8BCECASection


    .section UnitWindowBG3TilemapEntrySection

      .al
      .xl

      aUnitWindowBG3TilemapEntry ; 80/C3DD
        .byte $20, $40, $00, $00, $00, $00, $88, $83, $7E

    .endsection UnitWindowBG3TilemapEntrySection
