; Map menu options (see core.asm): the menu option stack, input on the options,
; the list menu procs, drawing the options, and the names and the list cursor
; drawn in them. A few number drawers (four and six digits, the "100" of a rate)
; share the options' sections; the others are in drawing.asm.


    .section ResetMenuOptionStackSection

      .al
      .xl

      rlResetMenuOptionStack ; 82/F211

        .al
        .autsiz
        .databank ?

        ; Empties the menu option stack: zeroes lMenuOptionPointer..lMenuOptionListTop ($0540-$0549).

        phb
        php
        phk
        plb
        sep #$20
        ldx #9
        lda #0
        
          -
          sta lMenuOptionPointer,b,x
          dec x
          bpl -

        rep #$20
        plp
        plb
        rtl

        .databank 0

        ; 82/F227

    .endsection ResetMenuOptionStackSection


    .section PushMenuOptionListSection

      .al
      .xl

      rlPushMenuOptionList ; 82/F227

        .al
        .xl
        .autsiz
        .databank ?

        ; Pushes a new menu option list. lMenuOptionPointer points at its template: +0 a word kept in the block,
        ; +2 the capacity, +3 the number of initial options, then 5 bytes per option (X, Y, a long pointer
        ; to its definition). The new block (allocated RAM) holds the word, the previous lMenuOptionListTop
        ; and a RAM struct of 3-byte entries; it becomes lMenuOptionListTop and gets the initial options.

        phb
        php
        phk
        plb
        .databank $82
        lda wR0
        pha
        lda wR1
        pha
        phx
        phy
        ldx lMenuOptionPointer,b
        sep #$20
        lda lMenuOptionPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        sep #$20
        lda $0002,b,x
        asl a
        clc
        adc $0002,b,x
        rep #$20
        and #$00FF
        clc
        adc #$0009
        jsl rlAllocateRAMArea
        sep #$20
        ldy #$0000
        lda $0000,b,x
        sta [lR25],y
        ldy #$0001
        lda $0001,b,x
        sta [lR25],y
        rep #$20
        ldy #$0002
        lda lMenuOptionListTop,b
        sta [lR25],y
        ldy #$0003
        lda lMenuOptionListTop+1,b
        sta [lR25],y
        lda lR25+1
        sta lR18+1
        lda lR25
        clc
        adc #$0005
        sta lR18
        lda $0002,b,x
        and #$00FF
        sta wR0
        lda #$0003
        sta wR1
        jsl rlBuildRAMStructHeader
        lda lR25
        sta @l lMenuOptionListTop
        lda lR25+1
        sta @l lMenuOptionListTop+1
        lda $0003,b,x
        and #$00FF
        beq _F2D8
        sta wR0

        _F2AD
        lda $0004,b,x
        and #$00FF
        sta wMenuOptionX,b
        lda $0005,b,x
        and #$00FF
        sta wMenuOptionY,b
        lda $0006,b,x
        sta lMenuOptionPointer,b
        lda $0007,b,x
        sta lMenuOptionPointer+1,b
        jsl rlAddMenuOption
        inc x
        inc x
        inc x
        inc x
        inc x
        dec wR0
        bne _F2AD

        _F2D8
        ply
        plx
        pla
        sta wR1
        pla
        sta wR0
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 82/F2E3

    .endsection PushMenuOptionListSection


    .section PopMenuOptionListSection

      .al
      .xl

      rlPopMenuOptionList ; 82/F2E3

        .al
        .xl
        .autsiz
        .databank ?

        ; Pops the top menu option list: frees its options and its block, and makes the block's saved
        ; previous top the current lMenuOptionListTop.

        phb
        php
        phk
        plb
        .databank $82
        lda wR0
        pha
        lda lMenuOptionListTop,b
        ora lMenuOptionListTop+1,b
        beq _F33D
        jsl rlGetCurrentMenuOptionCount
        ora #$0000
        beq _F315
        sta wR0

        _F2FD
        lda wR0
        jsl rlSelectMenuOptionByIndex
        lda lMenuOptionPointer,b
        sta lR25
        lda lMenuOptionPointer+1,b
        sta lR25+1
        jsl rlRemoveRAMAreaEntry
        dec wR0
        bne _F2FD

        _F315
        lda lMenuOptionListTop,b
        sta lR25
        lda lMenuOptionListTop+1,b
        sta lR25+1
        jsl rlRemoveRAMAreaEntry
        ldy lMenuOptionListTop,b
        sep #$20
        lda lMenuOptionListTop+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda $0002,b,y
        sta @l lMenuOptionListTop
        lda $0003,b,y
        sta @l lMenuOptionListTop+1

        _F33D
        pla
        sta wR0
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 82/F343

    .endsection PopMenuOptionListSection


    .section AddMenuOptionSection

      .al
      .xl

      rlAddMenuOption ; 82/F343

        .al
        .xl
        .autsiz
        .databank ?

        ; Allocate 7-byte menu option (handlerPtr, X, Y, W, H) and append to current list

        phb
        php
        phk
        plb
        .databank $82
        phx
        phy
        lda #$0007
        jsl rlAllocateRAMArea
        ldx lMenuOptionPointer,b
        sep #$20
        lda lMenuOptionPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        ldy #$0000
        lda lMenuOptionPointer,b
        sta [lR25],y
        ldy #$0001
        lda lMenuOptionPointer+1,b
        sta [lR25],y
        sep #$20
        ldy #$0003
        lda wMenuOptionX,b
        sta [lR25],y
        ldy #$0004
        lda wMenuOptionY,b
        sta [lR25],y
        ldy #$0005
        lda $0003,b,x
        sta [lR25],y
        ldy #$0006
        lda $0004,b,x
        sta [lR25],y
        rep #$20
        jsl rlLoadCurrentMenuOptionRAMStruct
        lda lR25
        sta lStructPointer1,b
        lda lR25+1
        sta lStructPointer1+1,b
        jsl rlAppendNewStructEntry
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 82/F3A7

    .endsection AddMenuOptionSection


    .section LoadCurrentMenuOptionRAMStructSection

      .al
      .xl

      rlLoadCurrentMenuOptionRAMStruct ; 82/F3A7

        .al
        .xl
        .autsiz
        .databank ?

        ; Set lStructPointer2 to $0547 + 5 (current container option RAMStruct)

        phb
        php
        phk
        plb
        .databank $82
        lda lMenuOptionListTop+1,b
        sta lStructPointer2+1,b
        lda lMenuOptionListTop,b
        clc
        adc #$0005
        sta lStructPointer2,b
        plp
        plb
        .databank $82
        rtl

        .databank 0

        ; 82/F3BE

      rlGetCurrentMenuOptionCount ; 82/F3BE

        .al
        .xl
        .autsiz
        .databank ?

        ; Return option count of current menu container

        jsl rlLoadCurrentMenuOptionRAMStruct
        jsl rlGetRAMStructCurrentStructCount
        rtl

        .databank 0

        ; 82/F3C7

      rlSelectMenuOptionByIndex ; 82/F3C7

        .al
        .xl
        .autsiz
        .databank ?

        ; Load 1-based option index A pointer into lMenuOptionPointer

        phb
        php
        phk
        plb
        .databank $82
        sta wStructIndex,b
        jsl rlLoadCurrentMenuOptionRAMStruct
        jsl rlLoadRAMStructDataByIndex
        lda lStructPointer1,b
        sta lMenuOptionPointer,b
        lda lStructPointer1+1,b
        sta lMenuOptionPointer+1,b
        plp
        plb
        .databank $82
        rtl

        .databank 0

        ; 82/F3E5

    .endsection LoadCurrentMenuOptionRAMStructSection


    .section HandleMenuOptionInputSection

      .al
      .xl

      rlHandleMenuOptionInput ; 82/F3E5

        .al
        .autsiz
        .databank ?

        ; Find option containing (wR0, wR1) + container origin and invoke its handler

        phb
        php
        phk
        plb
        phx
        phy
        ldy lMenuOptionListTop,b
        sep #$20
        lda $0547+2,b
        pha
        rep #$20
        plb

        sep #$20
        lda $0000,b,y
        sta wR2
        lda $0001,b,y
        sta wR2+1
        rep #$20

        jsl rlGetCurrentMenuOptionCount
        ora #$0000
        beq _F463

        sta wR5
        ldx #1
        
        _Loop
        txa
        jsl rlSelectMenuOptionByIndex
        phk
        plb

        ldy lMenuOptionPointer,b
        sep #$20
        lda lMenuOptionPointer+2,b
        pha
        rep #$20
        plb

        sep #$20
        lda $0003,b,y
        clc
        adc wR2
        sta wR3

        lda $0004,b,y
        clc
        adc wR2+1
        sta wR4

        lda $0005,b,y
        sta wR3+1
        lda $0006,b,y
        sta wR4+1

        lda wR0
        sec
        sbc wR3
        cmp wR3+1
        bcs +

        lda wR1
        sec
        sbc wR4
        cmp wR4+1
        bcs +

        rep #$20
        jsl rlRunSelectedMenuOptionHandler
        bra _F468

        +
        rep #$20
        inc x
        dec wR5
        bne _Loop

        _F463
        ply
        plx
        plp
        plb
        rtl
        
        _F468
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      rlRunSelectedMenuOptionHandler ; 82/F46D

        .al
        .autsiz
        .databank ?

        ; Call selected option callback from lMenuOptionPointer via rlCallIndirectRoutineFromTable (preserving lR18)

        lda lR18
        pha
        lda lR18+1
        pha

        jsl rlGetSelectedMenuOptionHandlerPointer
        ldx #$0024
        lda #0
        jsl rlCallIndirectRoutineFromTable

        pla
        sta lR18+1
        pla
        sta lR18
        rtl

        .databank 0

      rlGetSelectedMenuOptionHandlerPointer ; 82/F488

        .al
        .autsiz
        .databank ?

        ; Load 24-bit handler pointer pointer at [lMenuOptionPointer]+0 into lR18

        phb
        php
        phk
        plb
        phx

        ldx lMenuOptionPointer,b
        sep #$20
        lda $0540+2,b
        pha
        rep #$20
        plb

        lda $0000,b,x
        sta lR18
        lda $0001,b,x
        sta lR18+1

        plx
        plp
        plb
        rtl

        .databank 0

        ; 82/F4A7

    .endsection HandleMenuOptionInputSection


    .section GetSelectedMenuOptionCoordinatesSection

      .al
      .xl

      rlGetSelectedMenuOptionCoordinates ; 82/F4A7

        .al
        .xl
        .autsiz
        .databank ?

        ; Load packed X/Y coordinate word at [lMenuOptionPointer]+3 into A

        phb
        php
        phk
        plb
        .databank $82
        phx
        ldx lMenuOptionPointer,b
        sep #$20
        lda lMenuOptionPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda $0003,b,x
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 82/F4BF

    .endsection GetSelectedMenuOptionCoordinatesSection


    .section Unreferenced82F4BFSection

      .al
      .xl

      rlSetMapMenuDummyPairUnused ; 82/F4BF

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $82
        phy
        ldy lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?
        lda #$0004
        sta $0000,b,y
        lda #$0005
        sta $0002,b,y
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 82/F4DE

    .endsection Unreferenced82F4BFSection


    .section MoveMapMenuToCursorSection

      .al
      .xl

      rlMoveMapMenuToCursor ; 85/82D4

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; X = proc. Moves its map menu to the cursor's tile, kept on screen (30x28 tiles) for its size; nothing in the build reaches this.

        lda lR18
        pha
        lda lR18+1
        pha
        lda wR40
        pha
        lda wR41
        pha
        lda wR42
        pha
        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlGetMapMenuTilemapArea
        sta wR42
        sep #$20
        lda #$1E
        sec
        sbc wR42
        sta wR40
        lda #$1C
        sec
        sbc wR42+1
        sta wR41
        lda @l wCursorXOffset
        lsr a
        lsr a
        lsr a
        cmp wR40
        bcc _830A
        lda wR40

        _830A
        sta @l $000534
        lda @l wCursorYOffset
        lsr a
        lsr a
        lsr a
        cmp wR41
        bcc _831B
        lda wR41

        _831B
        sta @l $000535
        rep #$20
        jsl rlMoveMapMenuBG3
        pla
        sta wR42
        pla
        sta wR41
        pla
        sta wR40
        pla
        sta lR18+1
        pla
        sta lR18
        rtl

        .databank 0

        ; 85/8335

      procMapMenuWaitForButton ; 85/8335

        ; A proc that shows a map menu (none given here: the menu data pointer
        ; is 0) and closes it on any button. Nothing in the build creates it.
        .structProcInfo "PW", rlStallProcUntilMapMenuDataLoaded, rlProcMapMenuWaitForButtonDraw, aProcDialogueBoxCode
        .long 0
        .byte 0

    .endsection MoveMapMenuToCursorSection


    .section ListMenuProcInitSection

      .al
      .xl

      rlListMenuProcInit ; 85/83C2

        .al
        .xl
        .autsiz
        .databank ?

        ; Init of a list menu proc: saves the game state (rlMapMenuSaveMapState) and holds the on-cycle routine back for one frame.

        jsl rlMapMenuSaveMapState
        lda aProcSystem.aHeaderOnCycle,b,x
        sta aProcSystem.aBody2,b,x
        lda #<>rlListMenuProcFirstCycle
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/83D3

    .endsection ListMenuProcInitSection


    .section ListMenuProcFirstCycleSection

      .al
      .xl

      rlListMenuProcFirstCycle ; 85/83D3

        .al
        .xl
        .autsiz
        .databank ?

        ; Puts back the on-cycle routine that rlListMenuProcInit held back.

        lda aProcSystem.aBody2,b,x
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/83DA

    .endsection ListMenuProcFirstCycleSection


    .section ListMenuProcSetUpSection

      .al
      .xl

      rlListMenuProcSetUp ; 85/83DA

        .al
        .xl
        .autsiz
        .databank ?

        ; Loads the menu named in the proc's header, pushes its option list, draws the options and goes on to rlListMenuProcHandleInput.

        lda #$0009
        jsl rlPlaySoundEffect
        lda aProcSystem.aHeaderTypeOffset,b,x
        tay
        jsl rlLoadMapMenuDataFromProc
        jsl rlListMenuProcPushOptions
        jsl rlDrawMenuOptions
        lda #<>rlListMenuProcHandleInput
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/83F8

    .endsection ListMenuProcSetUpSection


    .section ListMenuProcHandleInputSection

      .al
      .xl

      rlListMenuProcHandleInput ; 85/83F8

        .al
        .autsiz
        .databank ?

        ; While the menu is on top: A closes it and runs the option under the cursor (aBody6, 1-based), B closes it, Up and Down move the cursor (wrapping on a new press).

        php
        phb
        phy
        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlCheckListMenuIdle
        beq +

          jml _849A

        +
        lda wJoy1New
        bit #JOY_A
        beq +

          lda #$000A
          jsl rlPlaySoundEffect
          
          jsl rlMapMenuCloseAndRestoreMapState
          lda #1
          sta $00
          lda aProcSystem.aBody6,b,x
          sta $02
          jsl rlHandleMenuOptionInput
          jsr rsListMenuProcEnd
          bra _End

        +
        lda wJoy1New
        bit #JOY_B
        beq +

          lda #$0021
          jsl rlPlaySoundEffect

          jsl rlMapMenuCloseAndRestoreMapState
          jsr rsListMenuProcEnd
          bra _End
        
        +
        jsl rlGetCurrentMenuOptionCount
        asl a
        sta $00

        lda wJoy1Repeated
        bit #JOY_Up
        beq _8472

          lda aProcSystem.aBody6,b,x
          sec
          sbc #2
          bpl +

            lda wJoy1New
            bit #JOY_Up
            beq _8472

              lda $00
              dec a

          +
          sta aProcSystem.aBody6,b,x
          lda #6
          jsl rlPlaySoundEffect
          bra _849A
        
        _8472
        lda wJoy1Repeated
        bit #JOY_Down
        beq _849A

          lda aProcSystem.aBody6,b,x
          clc
          adc #2
          cmp $00
          beq +
          bcc +

            lda wJoy1New
            bit #JOY_Down
            beq _849A

              lda #1

          +
          sta aProcSystem.aBody6,b,x
          lda #6
          jsl rlPlaySoundEffect
        
        _849A
        jsr rsListMenuDrawCursor
        
        _End
        ply
        plb
        plp
        rtl

        .databank 0

        ; 85/84A1

    .endsection ListMenuProcHandleInputSection


    .section ListMenuProcEndSection

      .al
      .xl

      rsListMenuProcEnd ; 85/84A1

        .al
        .xl
        .autsiz
        .databank ?

        ; Pops the option list and frees the proc.

        jsl rlListMenuPopOptions
        jsl rlProcEngineFreeProc
        rts

        .databank 0

        ; 85/84AA

    .endsection ListMenuProcEndSection


    .section ProcScript8584AASection

      .al
      .xl

      aProcListMenuCode ; 85/84AA

        PROC_HALT


        ; 85/84AC

    .endsection ProcScript8584AASection


    .section ListMenuProcPushOptionsSection

      .al
      .xl

      rlListMenuProcPushOptions ; 85/84AC

        .al
        .xl
        .autsiz
        .databank ?

        ; Y = proc header: pushes the option list at +$0C, keeps it in aBody4/aBody5 and puts the cursor (aBody6) on option 1.

        lda $000C,b,y
        sta lMenuOptionPointer,b
        lda $000D,b,y
        sta lMenuOptionPointer+1,b
        jsl rlPushMenuOptionList
        lda lMenuOptionListTop,b
        sta aProcSystem.aBody4,b,x
        lda lMenuOptionListTop+1,b
        sta aProcSystem.aBody5,b,x
        lda #$0001
        sta aProcSystem.aBody6,b,x
        rtl

        .databank 0

        ; 85/84CF

      rlListMenuProcRestoreOptions ; 85/84CF

        .al
        .xl
        .autsiz
        .databank ?

        ; Makes the proc's option list (aBody4/aBody5) the top one again. Nothing in the build reaches this.

        lda aProcSystem.aBody4,b,x
        sta lMenuOptionListTop,b
        lda aProcSystem.aBody5,b,x
        sta lMenuOptionListTop+1,b
        rtl

        .databank 0

        ; 85/84DC

    .endsection ListMenuProcPushOptionsSection


    .section KeepUnitMenuAwayFromCursorSection

      .al
      .xl

      rlKeepUnitMenuAwayFromCursor ; 85/84DC

        .al
        .xl
        .autsiz
        .databank ?

        ; Moves the current map menu to column $13 when the cursor is on the left side of the screen (bit 2 of wMapStateFlags remembers which side).

        lda wCursorXOffset,b
        cmp #$0070
        bcc _84F1
        cmp #$0090
        bcs _8503
        lda wMapStateFlags,b
        bit #$0004
        beq _8503

        _84F1
        lda #$0004
        tsb wMapStateFlags,b
        jsl rlGetMapMenuPosition
        and #$FF00
        ora #$0013
        bra _850B


        _8503
        lda #$0004
        trb wMapStateFlags,b
        bra _8515


        _850B
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        jsr rsListMenuDrawCursor

        _8515
        rtl

        .databank 0

        ; 85/8516

    .endsection KeepUnitMenuAwayFromCursorSection


    .section CheckListMenuIdleSection

      .al
      .xl

      rlCheckListMenuIdle ; 85/8516

        .al
        .xl
        .autsiz
        .databank ?

        ; A = 1 (nonzero) while the screen is blanked or dimmed or another option list is above this proc's (aBody4/aBody5), else 0.

        lda bBufferINIDISP
        bit #$0080
        bne _8539
        eor #$FFFF
        bit #$000F
        bne _8539
        lda aProcSystem.aBody5,b,x
        cmp lMenuOptionListTop+1,b
        bne _8539
        lda aProcSystem.aBody4,b,x
        cmp lMenuOptionListTop,b
        bne _8539
        lda #$0000
        rtl


        _8539
        lda #$0001
        rtl

        .databank 0

        ; 85/853D

      rlListMenuPopOptions ; 85/853D

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlPopMenuOptionList
        rtl

        .databank 0

        ; 85/8542

      rsListMenuDrawCursor ; 85/8542

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the pointing hand at option aBody6 of the current map menu.

        phx
        jsl rlGetMapMenuPosition
        sep #$20
        asl a
        asl a
        asl a
        sta wR0
        xba
        clc
        adc aProcSystem.aBody6,b,x
        asl a
        asl a
        asl a
        clc
        adc #$02
        sta wR1
        rep #$20
        lda #$FF00
        trb wR0
        trb wR1
        jsl rlCheckListMenuIdle
        jsl rlDrawHandCursor
        plx
        rts

        .databank 0

        ; 85/856E

    .endsection CheckListMenuIdleSection


    .section DrawMenuOptionsSection

      .al
      .xl

      rlDrawMenuOptions ; 85/856E

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the text of each option of the current list into the current map menu, draws the menu, and turns on BG2 and BG3.

        phx
        phy
        jsl rlClearMapMenuTiles
        jsl rlGetCurrentMenuOptionCount
        ora #$0000
        beq _859B
        tay

        _857E
        tya
        jsl rlSelectMenuOptionByIndex
        jsl rlGetSelectedMenuOptionHandlerPointer
        lda lR18
        clc
        adc #$0005
        sta lR18
        jsl rlGetSelectedMenuOptionCoordinates
        tax
        .if LANG == "jpn"
          jsl rlDrawMapMenuTextLine
        .else
          jsl rlVWFDrawMapMenuOption
        .endif
        dec y
        bne _857E

        _859B
        ply
        plx
        jsl rlDrawMapMenu
        lda wChapterFlags,b
        bit #$0020
        bne _85AD
        jsl rlFreeHDMAEntry0

        _85AD
        lda #$0006
        tsb bBufferTM
        rtl

        .databank 0

        ; 85/85B3

      rlDrawMapMenuFourDigitNumber ; 85/85B3

        .al
        .xl
        .autsiz
        .databank ?

        ; A = 0-9999, X = row and column: two pairs of two-row digits. Nothing in the build reaches this.

        sta wR13
        lda #$0064
        sta wR14
        jsl rlUnsignedDivide16By8
        lda wR13
        jsl rlDrawMapMenuTallTwoDigitNumber
        txa
        clc
        adc #$0002
        tax
        lda wR10
        and #$00FF
        jsl rlDrawMapMenuTallTwoDigitNumber
        rtl

        .databank 0

        ; 85/85D4

      rlDrawMapMenuSixDigitNumber ; 85/85D4

        .al
        .xl
        .autsiz
        .databank ?

        ; A = a number, X = row and column: three pairs of two-row digits. Nothing in the build reaches this.

        sta wR13
        lda #$2710
        sta wR14
        jsl rlUnsignedDivide16By16R13
        lda wR13
        jsl rlDrawMapMenuTallTwoDigitNumber
        txa
        clc
        adc #$0002
        tax
        lda wR10
        sta wR13
        lda #$0064
        sta wR14
        jsl rlUnsignedDivide16By8
        lda wR13
        jsl rlDrawMapMenuTallTwoDigitNumber
        txa
        clc
        adc #$0002
        tax
        lda wR10
        and #$00FF
        jsl rlDrawMapMenuTallTwoDigitNumber
        rtl

        .databank 0

        ; 85/860E

    .endsection DrawMenuOptionsSection


    .section DrawMapMenuNumber100Section

      .al
      .xl

      rsDrawMapMenuNumber100 ; 85/860E

        .al
        .xl
        .autsiz
        .databank ?

        ; X = row and column: draws the three-tile "100" (two rows), for a hit or critical rate of 100.

        phx
        lda aCurrentTilemapInfo,b
        pha
        lda #$2500
        sta aCurrentTilemapInfo,b
        lda #(`aMapMenuNumber100Tiles)<<8
        sta lR18+1
        lda #<>aMapMenuNumber100Tiles
        sta lR18
        jsl rlDrawMapMenuTileString
        txa
        clc
        adc #$0100
        tax
        lda #$2510
        sta aCurrentTilemapInfo,b
        lda #(`aMapMenuNumber100Tiles)<<8
        sta lR18+1
        lda #<>aMapMenuNumber100Tiles
        sta lR18
        jsl rlDrawMapMenuTileString
        pla
        sta aCurrentTilemapInfo,b
        plx
        rts

        .databank 0

        ; 85/8647

    .endsection DrawMapMenuNumber100Section


    .section MapMenuNumber100TilesSection

      .al
      .xl

      aMapMenuNumber100Tiles ; 85/8647
        .byte $AC, $AD, $AE, $00

    .endsection MapMenuNumber100TilesSection


    .section DrawSelectedUnitNameInMapMenuSection

      .al
      .xl

      rlDrawSelectedUnitNameInMapMenu ; 85/864B

        .al
        .xl
        .autsiz
        .databank ?

        ; X = row and column.

        jsl rlGetSelectedUnitNamePointer
        lda lRoutineVariable+1,b
        sta lR18+1
        lda lRoutineVariable,b
        sta lR18
        jsl rlDrawMapMenuTextLine
        rtl

        .databank 0

        ; 85/865E

      rlDrawSelectedUnitClassInMapMenu ; 85/865E

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetSelectedUnitClassNamePointer
        lda lRoutineVariable+1,b
        sta lR18+1
        lda lRoutineVariable,b
        sta lR18
        jsl rlDrawMapMenuTextLine
        rtl

        .databank 0

        ; 85/8671

    .endsection DrawSelectedUnitNameInMapMenuSection


    .section DrawSelectedUnitFactionInMapMenuSection

      .al
      .xl

      rlDrawSelectedUnitFactionInMapMenu ; 85/8671

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; X = row and column. Nothing in the build reaches this.

        jsl rlGetSelectedUnitFactionNamePointer
        lda lRoutineVariable+1,b
        sta lR18+1
        lda lRoutineVariable,b
        sta lR18
        jsl rlDrawMapMenuTextLine
        rtl

        .databank 0

        ; 85/8684

    .endsection DrawSelectedUnitFactionInMapMenuSection


    .section DrawItemNameInMapMenuSection

      .al
      .xl

      rlDrawItemNameInMapMenu ; 85/8684

        .al
        .xl
        .autsiz
        .databank ?

        ; X = row and column; the item in wCurrentItemDataROMPointer.

        jsl rlGetItemNamePointer
        lda lRoutineVariable+1,b
        sta lR18+1
        lda lRoutineVariable,b
        sta lR18
        jsl rlDrawMapMenuTextLine
        rtl

        .databank 0

        ; 85/8697

    .endsection DrawItemNameInMapMenuSection


    .section DrawCastleNameInMapMenuSection

      .al
      .xl

      rlDrawCastleNameInMapMenu ; 85/8697

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; X = row and column; the location in wEventLocationEntry. Nothing in the build reaches this.

        jsl rlGetEventLocationEntryCastleName
        lda lRoutineVariable+1,b
        sta lR18+1
        lda lRoutineVariable,b
        sta lR18
        jsl rlDrawMapMenuTextLine
        rtl

        .databank 0

        ; 85/86AA

    .endsection DrawCastleNameInMapMenuSection


    .section DrawListCursorAtIndexSection

      .al
      .xl

      rlDrawListCursorAtIndex ; 85/86AA

        .al
        .xl
        .autsiz
        .databank ?

        ; A = 1-based entry, wR0/wR1 = column step and entries per column: draws the pointing hand at that entry of the current map menu.

        phx
        sta wR13
        jsl rlLoadMapMenuEntryPointerFromProcBody
        lda wR1
        sta wR14
        jsl rlUnsignedDivide16By8
        lda wR10
        bne _86BF
        lda wR1

        _86BF
        dec a
        asl a
        xba
        clc
        adc wR0
        sta wR0
        jsl rlGetMapMenuPosition
        clc
        adc wR0
        sep #$20
        asl a
        asl a
        asl a
        sta wR0
        xba
        asl a
        asl a
        asl a
        clc
        adc #$02
        sta wR1
        rep #$20
        lda #$FF00
        trb wR0
        trb wR1
        lda #$0027
        jsl rlFindLastMapMenu
        lda lR19
        sec
        sbc lMapMenuRAMEntryPointer,b
        jsl rlDrawHandCursor
        plx
        rtl

        .databank 0

        ; 85/86FA

    .endsection DrawListCursorAtIndexSection
