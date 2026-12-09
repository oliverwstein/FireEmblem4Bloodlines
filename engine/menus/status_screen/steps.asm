; The status screen's game state routines and steps (aStatusScreenSteps; see
; open.asm): the top and bottom halves of the stat page, the holy blood page, the
; inventory cursor, leaving for the map or the castle. The next and previous unit
; steps are in stat_page.asm, the skill cursor's in skills.asm, the holy blood
; page's loading in holy_blood_page.asm.


    .section StatusScreenUpkeepSection

      .al
      .xl

      rlStatusScreenUpkeep ; 89/8000

        .al
        .xl
        .autsiz
        .databank ?

        ; Game state routine $07, every frame while the status screen is up: rsStatusScreenDrawScrollArrow.

        jsr rsStatusScreenDrawScrollArrow
        rtl

        .databank 0

        ; 89/8004

      rlStatusScreenSetup ; 89/8004

        .al
        .xl
        .autsiz
        .databank ?

        ; Game state routine $08, once: picks the first step and the fade speed: a reopened screen (wStatusScreenReopenMode) fades in at the page it left; a fresh one fades in at the top at a speed set by its opener (wStatusScreenCaller), or, opened from the map, starts fully bright. Draws the first frame's sprites and moves on to $09. Selected by rsOpenStatusScreen.

        jsl rlUploadSelectedUnitMapSpriteFrame
        lda wStatusScreenReopenMode
        cmp #STATUS_SCREEN_REOPEN_TOP_PAGE
        beq _803A
        cmp #STATUS_SCREEN_REOPEN_BOTTOM_PAGE
        beq _8046
        cmp #STATUS_SCREEN_REOPEN_HOLY_BLOOD
        beq _8064
        lda wStatusScreenCaller
        cmp #<>rsUnitWindowOpen
        beq _8092
        cmp #<>rsReviveScreenOpen
        beq _809E
        cmp #<>rsOpenCastleScreen
        beq _8086
        lda #$000F
        sta wStatusScreenFadeStep
        lda #STATUS_SCREEN_STEP_TOP_PAGE
        bra _80A8


        _803A
        lda #$0003
        sta wStatusScreenFadeStep
        lda #STATUS_SCREEN_STEP_FADE_IN
        bra _80A8


        _8046
        lda #$0003
        sta wStatusScreenFadeStep
        lda #STATUS_SCREEN_SCROLL_BOTTOM
        sta wStatusScreenScroll
        sta wBufferBG3VOFS
        sta wBufferBG2VOFS
        lda #STATUS_SCREEN_STEP_BOTTOM_PAGE
        sta wStatusScreenStepAfterFade
        lda #STATUS_SCREEN_STEP_FADE_IN
        bra _80A8


        _8064
        lda #$0003
        sta wStatusScreenFadeStep
        lda #$0110
        sta wBufferBG3VOFS
        lda #$00AC
        sta wBufferBG1VOFS
        lda #$0110
        sta wBufferBG2VOFS
        lda #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        sta wStatusScreenStepAfterFade
        lda #STATUS_SCREEN_STEP_FADE_IN
        bra _80A8


        _8086
        lda #$0001
        sta wStatusScreenFadeStep
        lda #STATUS_SCREEN_STEP_FADE_IN
        bra _80A8


        _8092
        lda #$0005
        sta wStatusScreenFadeStep
        lda #STATUS_SCREEN_STEP_FADE_IN
        bra _80A8


        _809E
        lda #$0001
        sta wStatusScreenFadeStep
        lda #STATUS_SCREEN_STEP_FADE_IN

        _80A8
        sta wGameStateStep,b
        lda wStatusScreenFadeStep
        sep #$20
        sta bBufferINIDISP
        rep #$20
        lda #$0000
        sta wStatusScreenReopenMode
        inc wGameStateRoutine1,b
        jsl rlStatusScreenSetGradient
        lda wStatusScreenStepAfterFade
        cmp #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        beq _80DC
        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rtl


        _80DC
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rtl

        .databank 0

        ; 89/80E0

      rlStatusScreenStep ; 89/80E0

        .al
        .xl
        .autsiz
        .databank ?

        ; Game state routine $09, every frame: runs the routine for wGameStateStep from aStatusScreenSteps.

        phb
        php
        phk
        plb
        .databank $89
        lda wGameStateStep,b
        asl a
        tax
        jsr (aStatusScreenSteps,x)
        plp
        plb
        .databank $89
        rtl

        .databank 0

        ; 89/80EF

    .endsection StatusScreenUpkeepSection


    .section StatusScreenStepsSection

      .al
      .xl

      aStatusScreenSteps ; 89/80EF

        ; Jump table of rlStatusScreenStep.
        .word <>rsStatusScreenTopPage
        .word <>rsStatusScreenBottomPage
        .word <>rsStatusScreenHolyBloodPage
        .word <>rsStatusScreenItemDetails
        .word <>rsStatusScreenLeave
        .word <>rsStatusScreenLoadHolyBloodPage
        .word <>rsStatusScreenReturnToMap
        .word <>rsStatusScreenReturnToCastle
        .word <>rsStatusScreenSkillDetails
        .word <>rsStatusScreenFadeIn
        .word <>rsStatusScreenFadeOut

    .endsection StatusScreenStepsSection


    .section StatusScreenTopPageSection

      .al
      .xl

      rsStatusScreenTopPage ; 89/8105

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $00, the top half of the stat page. B closes the screen (back to whoever opened it: rsStatusScreenClose), X moves the cursor onto the inventory (step $03), Down scrolls to the bottom half (step $01, $07 lines a frame), A opens the holy blood page (step $05 the first time, to load its graphics, then $02), R and L show the next and previous unit.

        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        jsr rsStatusScreenPushLRIcons
        lda wStatusScreenScroll
        bne _813A
        lda wJoy1New
        bmi _8132
        bit #$0040
        bne _8136
        bit #$0400
        bne _813A
        bit #$0080
        bne _8146
        bit #$0010
        bne _813E
        bit #$0020
        bne _8142
        jsr rsStatusScreenDrawInventoryIcons
        rts


        _8132
        jml _814A


        _8136
        jml _8246


        _813A
        jml _82DC


        _813E
        jml _830C


        _8142
        jml _8311


        _8146
        jml _8271


        _814A
        lda #$0021
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawInventoryIcons
        lda wStatusScreenCaller
        cmp #<>rsUnitWindowOpen
        beq _81A5
        cmp #<>rsReviveScreenOpen
        beq _81DC
        lda wStatusScreenReopened
        beq _816C
        jml _8217


        _816C
        lda wChapterFlags,b
        bit #$0020
        bne _8183

        _8174
        sep #$20
        lda #$80
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_RETURN_TO_MAP
        sta wGameStateStep,b
        rts


        _8183
        lda #$0001
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0F
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_RETURN_TO_CASTLE
        sta wStatusScreenStepAfterFade
        rts


        _81A5
        lda #<>rsOpenStatusScreen
        sta wUnitWindowCaller
        lda #$0000
        sta wStatusScreenCaller
        lda #<>rsUnitWindowOpen
        sta wStatusScreenExitRoutine
        lda #$0005
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0F
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_LEAVE
        sta wStatusScreenStepAfterFade
        rts


        _81DC
        sep #$20
        lda bBufferNMITIMEN
        and #$FE
        sta bBufferNMITIMEN
        rep #$20
        lda wItemWindowCursorRow
        sta wUnitWindowCurrentHighlightLine
        lda #<>rsReviveScreenOpen
        sta wStatusScreenExitRoutine
        lda #$0001
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0F
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_LEAVE
        sta wStatusScreenStepAfterFade
        rts


        _8217
        lda wStatusScreenGreyIndex
        beq _8221
        jml _816C


        _8221
        jsl rlGetSelectedUnitStates
        bit #UnitStateFielded
        beq _823A
        jsl rlGetSelectedUnitDeploymentOffset
        sta @l wActiveUnitDeploymentOffset
        jsl rlSetMapReturnCenterOnUnit
        jml _8174


        _823A
        jsl rlGetSelectedUnitDeploymentOffset
        sta @l wActiveUnitDeploymentOffset
        jml _8183


        _8246
        lda #$0001
        jsl rlGetItemROMDataByInventorySlot
        lda wCurrentItemDataROMPointer,b
        beq _826D
        lda #STATUS_SCREEN_STEP_ITEM_DETAILS
        sta wGameStateStep,b
        lda #$0001
        sta wStatusScreenItemSlot
        stz wItemDescViewMode,b
        jsl rlStatusScreenDrawItemDetails
        stz wStatusScreenTemp0885,b
        lda #$000A
        jsl rlPlaySoundEffect

        _826D
        jsr rsStatusScreenDrawInventoryIcons
        rts


        _8271
        lda #$000A
        jsl rlPlaySoundEffect
        lda wStatusScreenHolyBloodLoaded
        bne _82AB
        sta wStatusScreenHolyBloodDMAStep
        lda #$0001
        sta wStatusScreenHolyBloodLoaded
        lda #STATUS_SCREEN_STEP_LOAD_HOLY_BLOOD
        sta wGameStateStep,b
        jsr rsStatusScreenDrawInventoryIcons
        lda #(`gcGenealogyWheelTiles)<<8
        sta lR18+1
        lda #<>gcGenealogyWheelTiles
        sta lR18
        lda #(`(aDecompressionBuffer+$1000))<<8
        sta lR19+1
        lda #<>(aDecompressionBuffer+$1000)
        sta lR19
        jsl rlAppendDecompList
        rts


        _82AB
        lda #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        sta wGameStateStep,b
        jsl rlStatusScreenSetGradient
        lda #$0110
        sta wBufferBG3VOFS
        lda #$00AC
        sta wBufferBG1VOFS
        lda wBufferBG2VOFS
        sta wStatusScreenSavedScroll
        lda #$0110
        sta wBufferBG2VOFS
        ldx #$0020

        _82CD
        lda aStatusScreenHolyBloodOBJPalette-2,x
        sta $02DE,b,x
        dec x
        dec x
        bne _82CD
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rts


        _82DC
        lda wStatusScreenScroll
        clc
        adc #STATUS_SCREEN_SCROLL_SPEED
        cmp #STATUS_SCREEN_SCROLL_BOTTOM+1
        bmi _82F3
        lda #STATUS_SCREEN_STEP_BOTTOM_PAGE
        sta @l wGameStateStep
        lda #STATUS_SCREEN_SCROLL_BOTTOM

        _82F3
        sta wStatusScreenScroll
        sta wBufferBG3VOFS
        sta wBufferBG2VOFS
        lda #$0011
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _830C
        jsr rsStatusScreenNextUnit
        bra _8314


        _8311
        jsr rsStatusScreenPreviousUnit

        _8314
        jsr rsStatusScreenDrawInventoryIcons
        lda #STATUS_SCREEN_REOPEN_TOP_PAGE
        sta wStatusScreenReopenMode
        rts

        .databank 0

        ; 89/831F

      rsStatusScreenBottomPage ; 89/831F

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $01, the bottom half (personal data, weapon ranks, skills). As the top half, but Up scrolls back up and X, if the unit has skills, moves the cursor onto them (step $08).

        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        jsr rsStatusScreenPushLRIcons
        lda wStatusScreenScroll
        cmp #STATUS_SCREEN_SCROLL_BOTTOM
        bne _8356
        lda wJoy1New
        bmi _8366
        bit #$0080
        bne _8352
        bit #$0800
        bne _8356
        bit #$0040
        bne _835A
        bit #$0010
        bne _835E
        bit #$0020
        bne _8362
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _8352
        jml _8465


        _8356
        jml _84D3


        _835A
        jml _84FC


        _835E
        jml _8520


        _8362
        jml _8525


        _8366
        lda #$0021
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        lda wStatusScreenCaller
        cmp #<>rsUnitWindowOpen
        beq _83C4
        cmp #<>rsReviveScreenOpen
        beq _83FB
        lda wStatusScreenReopened
        beq _838B
        jml _8436


        _838B
        lda wChapterFlags,b
        bit #$0020
        bne _83A2

        _8393
        sep #$20
        lda #$80
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_RETURN_TO_MAP
        sta wGameStateStep,b
        rts


        _83A2
        lda #$0001
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0F
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_RETURN_TO_CASTLE
        sta wStatusScreenStepAfterFade
        rts


        _83C4
        lda #<>rsOpenStatusScreen
        sta wUnitWindowCaller
        lda #$0000
        sta wStatusScreenCaller
        lda #<>rsUnitWindowOpen
        sta wStatusScreenExitRoutine
        lda #$0005
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0F
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_LEAVE
        sta wStatusScreenStepAfterFade
        rts


        _83FB
        sep #$20
        lda bBufferNMITIMEN
        and #$FE
        sta bBufferNMITIMEN
        rep #$20
        lda wItemWindowCursorRow
        sta wUnitWindowCurrentHighlightLine
        lda #<>rsReviveScreenOpen
        sta wStatusScreenExitRoutine
        lda #$0001
        sta wStatusScreenFadeStep
        sep #$20
        lda #$0F
        sec
        sbc wStatusScreenFadeStep
        sta bBufferINIDISP
        rep #$20
        lda #STATUS_SCREEN_STEP_FADE_OUT
        sta wGameStateStep,b
        lda #STATUS_SCREEN_STEP_LEAVE
        sta wStatusScreenStepAfterFade
        rts


        _8436
        lda wStatusScreenGreyIndex
        beq _8440
        jml _838B


        _8440
        jsl rlGetSelectedUnitStates
        bit #UnitStateFielded
        beq _8459
        jsl rlGetSelectedUnitDeploymentOffset
        sta @l wActiveUnitDeploymentOffset
        jsl rlSetMapReturnCenterOnUnit
        jml _8393


        _8459
        jsl rlGetSelectedUnitDeploymentOffset
        sta @l wActiveUnitDeploymentOffset
        jml _83A2


        _8465
        lda #$000A
        jsl rlPlaySoundEffect
        lda wStatusScreenHolyBloodLoaded
        bne _84A2
        sta wStatusScreenHolyBloodDMAStep
        lda #$0001
        sta wStatusScreenHolyBloodLoaded
        lda #STATUS_SCREEN_STEP_LOAD_HOLY_BLOOD
        sta wGameStateStep,b
        lda #(`gcGenealogyWheelTiles)<<8
        sta lR18+1
        lda #<>gcGenealogyWheelTiles
        sta lR18
        lda #(`(aDecompressionBuffer+$1000))<<8
        sta lR19+1
        lda #<>(aDecompressionBuffer+$1000)
        sta lR19
        jsl rlAppendDecompList
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _84A2
        lda #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        sta wGameStateStep,b
        jsl rlStatusScreenSetGradient
        lda #$0110
        sta wBufferBG3VOFS
        lda #$00AC
        sta wBufferBG1VOFS
        lda wBufferBG2VOFS
        sta wStatusScreenSavedScroll
        lda #$0110
        sta wBufferBG2VOFS
        ldx #$0020

        _84C4
        lda aStatusScreenHolyBloodOBJPalette-2,x
        sta $02DE,b,x
        dec x
        dec x
        bne _84C4
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rts


        _84D3
        lda wStatusScreenScroll
        sec
        sbc #STATUS_SCREEN_SCROLL_SPEED
        bpl _84E3
        dec wGameStateStep,b
        lda #$0000

        _84E3
        sta wStatusScreenScroll
        sta wBufferBG3VOFS
        sta wBufferBG2VOFS
        lda #$0012
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _84FC
        lda wStatusScreenSkillCount
        beq _8519
        lda #$0000
        sta wStatusScreenSkillCursor
        lda #$000A
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawSkillDescription
        lda #STATUS_SCREEN_STEP_SKILL_DETAILS
        sta wGameStateStep,b

        _8519
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _8520
        jsr rsStatusScreenNextUnit
        bra _8528


        _8525
        jsr rsStatusScreenPreviousUnit

        _8528
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        lda #STATUS_SCREEN_REOPEN_BOTTOM_PAGE
        sta wStatusScreenReopenMode
        rts

        .databank 0

        ; 89/8536

    .endsection StatusScreenTopPageSection


    .section StatusScreenHolyBloodPageSection

      .al
      .xl

      rsStatusScreenHolyBloodPage ; 89/861B

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $02, the holy blood page: B goes back to the stat page at the scroll position it left (step $00 or $01), R and L show the next and previous unit.

        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        lda wJoy1New
        bit #$8000
        bne _863E
        bit #$0010
        bne _8636
        bit #$0020
        bne _863A
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rts


        _8636
        jml _867D


        _863A
        jml _8682


        _863E
        ldx #$0020

        _8641
        lda aWindowPalette+190,x
        sta $02DE,b,x
        dec x
        dec x
        bne _8641
        ldx #$0000
        lda wStatusScreenScroll
        beq _8656
        inc x

        _8656
        txa
        sta wGameStateStep,b
        stz wBufferBG1VOFS
        jsl rlStatusScreenSetGradient
        lda wStatusScreenSavedScroll
        sta wBufferBG2VOFS
        lda wStatusScreenScroll
        sta wBufferBG3VOFS
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        lda #$0021
        jsl rlPlaySoundEffect
        rts


        _867D
        jsr rsStatusScreenNextUnit
        bra _8685


        _8682
        jsr rsStatusScreenPreviousUnit

        _8685
        jsr rsStatusScreenDrawHolyBloodPageSprites
        lda #STATUS_SCREEN_REOPEN_HOLY_BLOOD
        sta wStatusScreenReopenMode
        rts

        .databank 0

        ; 89/8690

      rsStatusScreenItemDetails ; 89/8690

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $03, the cursor on the inventory: Up and Down choose an item (wStatusScreenItemSlot) and redraw its details; B puts the stats back and returns to step $00.

        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawItemDetailSprites
        lda wJoy1New
        bmi _HandleB
        lda wJoy1Repeated
        bit #$0800
        bne _86AE
        bit #$0400
        bne _86D9
        lda wJoy1New
        bit #JOY_A
        beq +
        jsr _ToggleItemDescPopup
        +
        jsr rsStatusScreenDrawItemCursor
        rts

        _HandleB
        jmp _HandleBImpl

        _ToggleItemDescPopup
        jmp _ToggleItemDescPopupImpl


        _86AE
        lda wStatusScreenItemSlot
        cmp #$0001
        beq _86D5
        lda wStatusScreenTemp0885,b
        sec
        sbc #$0010
        sta wStatusScreenTemp0885,b
        lda wStatusScreenItemSlot
        dec a
        sta wStatusScreenItemSlot
        jsr _SyncPopupOnMove
        jsl rlStatusScreenDrawItemDetails
        lda #$0006
        jsl rlPlaySoundEffect

        _86D5
        jsr rsStatusScreenDrawItemCursor
        rts


        _86D9
        lda wStatusScreenItemSlot
        cmp wCastleListSubCount,b
        beq _8700
        lda wStatusScreenTemp0885,b
        clc
        adc #$0010
        sta wStatusScreenTemp0885,b
        lda wStatusScreenItemSlot
        inc a
        sta wStatusScreenItemSlot
        jsr _SyncPopupOnMove
        jsl rlStatusScreenDrawItemDetails
        lda #$0006
        jsl rlPlaySoundEffect

        _8700
        jsr rsStatusScreenDrawItemCursor
        rts


        _8704
        stz wItemDescViewMode,b
        ldx #$02C0
        lda #$0010
        ldy #$0011
        jsl rlClearTilemapRect
        jsl rlStatusScreenDrawStatLabels
        jsl rlStatusScreenDrawStatsAndInventory
        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer+$2C0, $0400, $80, $B2C0

        lda #STATUS_SCREEN_STEP_TOP_PAGE
        sta wGameStateStep,b
        lda #$0021
        jsl rlPlaySoundEffect
        rts

        _HandleBImpl
        lda wItemDescViewMode,b
        bne +
        jmp _8704
        +
        stz wItemDescViewMode,b
        jsl rlStatusScreenRestoreDescPopupBG2
        jsl rlStatusScreenDrawItemDetails
        lda #$0021
        jsl rlPlaySoundEffect
        jsr rsStatusScreenDrawItemCursor
        rts

        _ToggleItemDescPopupImpl
        lda wStatusScreenItemSlot
        jsl rlGetItemROMDataByInventorySlot
        lda wCurrentItemDataROMPointer,b
        beq _ToggleDone
        jsl rlGetItemEquipmentType
        cmp #$0000
        bne _ToggleDone
        lda wItemDescViewMode,b
        eor #$0001
        sta wItemDescViewMode,b
        beq _ClosePopup
        lda #$000A
        jsl rlPlaySoundEffect
        jsl rlStatusScreenDrawDescPopupBG2
        jsl rlStatusScreenDrawItemDetails
        rts
        _ClosePopup
        lda #$0021
        jsl rlPlaySoundEffect
        jsl rlStatusScreenRestoreDescPopupBG2
        jsl rlStatusScreenDrawItemDetails
        _ToggleDone
        rts

        _SyncPopupOnMove
        lda wItemDescViewMode,b
        beq _SyncDone
        lda wStatusScreenItemSlot
        jsl rlGetItemROMDataByInventorySlot
        lda wCurrentItemDataROMPointer,b
        beq +
        jsl rlGetItemEquipmentType
        cmp #$0000
        beq _SyncDone
        +
        stz wItemDescViewMode,b
        jsl rlStatusScreenRestoreDescPopupBG2
        _SyncDone
        rts

        .databank 0

        ; 89/8734

    .endsection StatusScreenHolyBloodPageSection


    .section StatusScreenLeaveSection

      .al
      .xl

      rsStatusScreenLeave ; 89/8734

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $04, after a fade-out: installs wStatusScreenExitRoutine as the main loop routine, which is the screen that opened the status screen or rsOpenStatusScreen again for another unit.

        lda wStatusScreenExitRoutine
        sta wMainLoopPointer
        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        lda wBufferBG2VOFS
        cmp #$0110
        beq _8751
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _8751
        jsr rsStatusScreenDrawHolyBloodPageSprites
        rts

        .databank 0

        ; 89/8755

    .endsection StatusScreenLeaveSection


    .section StatusScreenReturnToMapSection

      .al
      .xl

      rsStatusScreenReturnToMap ; 89/8755

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $06: back to the map (rsReturnToMapMainLoop) and its music.

        lda #$0001
        sta wMainGameMode,b
        lda #<>rsReturnToMapMainLoop
        sta wMainLoopPointer
        lda #$00E8
        jsl rlQueueSoundCommand
        rts

        .databank 0

        ; 89/8768

    .endsection StatusScreenReturnToMapSection


    .section StatusScreenReturnToCastleSection

      .al
      .xl

      rsStatusScreenReturnToCastle ; 89/8768

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $07: back to the castle screen.

        jsl rlReturnToCastleScreen
        rts

        .databank 0

        ; 89/876D

    .endsection StatusScreenReturnToCastleSection
