; Moving, hiding, showing, resizing and drawing map menus (see core.asm): BG3's
; buffer, the rows that need redrawing, their upload in VBlank, and the order of
; the open menus.


    .section CloseMapMenuFromProcSection

      .al
      .xl

      rlCloseMapMenuFromProc ; 85/86FA

        .al
        .xl
        .autsiz
        .databank ?

        ; Calls rlMapMenuCloseAndRestoreMapState; map menu procs call it just before
        ; freeing themselves.

        jsl rlMapMenuCloseAndRestoreMapState
        rtl

        .databank 0

        ; 85/86FF

    .endsection CloseMapMenuFromProcSection


    .section InitMapMenuProcAndTileBaseSection

      .al
      .xl

      rlInitMapMenuProcAndTileBase ; 85/86FF

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Like rlInitMapMenuProc, and sets the tile base to $20F0 (the number tiles).

        jsl rlStallProcUntilMapMenuDataLoaded
        lda #$20F0
        sta aCurrentTilemapInfo,b
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles
        lda #$0000
        sta wBufferBG3VOFS
        sta wBufferBG3HOFS
        rtl

        .databank 0

        ; 85/871B

      rlCloseMapMenuOnAnyButton ; 85/871B

        ; Nothing in the build reaches this; it did not run in fe4.cdl.
        ; Closes the map menu and frees the proc when a button is pressed.
        .al
        .xl
        .autsiz
        .databank ?

        ; Nothing in the build reaches this; it did not run in fe4.cdl. Closes the map menu and frees the proc when a button is pressed.

        lda wJoy1New
        beq _8727
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc

        _8727
        rtl

        .databank 0

        ; 85/8728

    .endsection InitMapMenuProcAndTileBaseSection


    .section MoveMapMenuSection

      .al
      .xl

      rlMoveMapMenu ; 85/8751

        .al
        .xl
        .autsiz
        .databank ?

        ; Moves the current map menu to wMapMenuNewPosition (bit 15 set hides it) and redraws the rows it left and entered on both layers: BG3 (text) and the frames in aBG2TilemapBuffer.Page1.

        jsl rlGetMapMenuRows
        lda wR12
        pha
        lda wR13
        pha
        jsl rlMoveMapMenuBG3
        pla
        sta wR13
        pla
        sta wR12
        jsl rlRedrawMapMenuFrameRows
        lda wR10
        cmp @l wR12
        bcc _8779
        lda @l wR13
        cmp wR11
        bcs _877D

        _8779
        jsl rlDrawMapMenu

        _877D
        rtl

        .databank 0

        ; 85/877E

      rlHideMapMenu ; 85/877E

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets bit 15 of the current map menu's position (hidden) and redraws.

        phb
        php
        phk
        plb
        .databank $85
        jsl rlGetMapMenuPosition
        ora #$8000
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        plp
        plb
        .databank $85
        rtl

        .databank 0

        ; 85/8793

    .endsection MoveMapMenuSection


    .section ShowMapMenuSection

      .al
      .xl

      rlShowMapMenu ; 85/8793

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears bit 15 of the current map menu's position and redraws.

        phb
        php
        phk
        plb
        .databank $85
        jsl rlGetMapMenuPosition
        and #$7FFF
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenu
        plp
        plb
        .databank $85
        rtl

        .databank 0

        ; 85/87A8

    .endsection ShowMapMenuSection


    .section ResizeMapMenuSection

      .al
      .xl

      rlResizeMapMenu ; 85/87A8

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; A = new width and height of the current map menu; redraws both layers. Nothing in the build reaches this.

        phb
        php
        phk
        plb
        .databank $85
        sta wMapMenuNewPosition,b
        jsl rlGetMapMenuRows
        lda wR12
        pha
        lda wR13
        pha
        lda wMapMenuNewPosition,b
        jsl rlResizeMapMenuBG3
        pla
        sta wR13
        pla
        sta wR12
        jsl rlRedrawMapMenuFrameRows
        lda wR10
        cmp @l wR12
        bcc _87DA
        lda @l wR13
        cmp wR11
        bcs _87DE

        _87DA
        jsl rlDrawMapMenu

        _87DE
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 85/87E1

    .endsection ResizeMapMenuSection


    .section DrawMapMenuSection

      .al
      .xl

      rlDrawMapMenu ; 85/87E1

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the current map menu: its tiles on BG3 and its frame on BG2.

        phb
        php
        phk
        plb
        .databank $85
        phy
        jsl rlDrawMapMenuBG3
        jsl rlMapMenuBuildTilemap
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 85/87F2

    .endsection DrawMapMenuSection


    .section MapMenuVBlankUploadSection

      .al
      .xl

      rlMapMenuVBlankUpload ; 87/8256

        .al
        .xl
        .autsiz
        .databank ?

        ; Called by the VBlank routines: while map menus are on (bit 7 of bMapMenuFlags) and not held (bit 5), uploads the dirty rows if bits 1-4 say something changed.

        phb
        php
        phk
        plb
        .databank $87
        lda bMapMenuFlags,b
        and #$00FF
        bit #$0080
        beq _827A
        bit #$0020
        bne _827A
        pha
        sep #$20
        and #$E1
        sta bMapMenuFlags,b
        rep #$20
        pla
        bit #$001E
        bne _8283

        _827A
        plp
        plb
        .databank ?
        rtl

        _827F

        ; Unreachable: it follows the rtl, nothing branches or points here, and fe4.cdl
        ; never ran it. Redraws every map menu, then joins the upload below.

        jsl rlRedrawAllMapMenus
        bra _8283


        _8283
        jsr rsUploadMapMenuDirtyRows
        jsl rlResetMapMenuDirtyRows
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/828D

      rlResetMapMenuDirtyRows ; 87/828D

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets the rows to upload to none (top 32, bottom 0).

        lda #$0020
        sta wMapMenuDirtyTop,b
        lda #$0000
        sta wMapMenuDirtyBottom,b
        rtl

        .databank 0

        ; 87/829A

    .endsection MapMenuVBlankUploadSection


    .section GetMapMenuRowsSection

      .al
      .xl

      rlGetMapMenuRows ; 87/829A

        .al
        .autsiz
        .databank ?

        ; wR12 = the current map menu's top row, wR13 = its bottom row; widens the rows to upload (wMapMenuDirtyTop/wMapMenuDirtyBottom) to include them.

        phb
        php
        phk
        plb

        ; Get the height into wR13
        jsl rlGetMapMenuTilemapArea
        xba
        and #$00FF
        sta wR13

        jsl rlGetMapMenuPosition
        xba
        and #$00FF
        cmp #33
        bge +

          cmp wMapMenuDirtyTop,b
          bge +

            sta wMapMenuDirtyTop,b

        +
        sta wR12
        clc
        adc wR13
        cmp #33
        bge +

          cmp wMapMenuDirtyBottom,b
          blt +

            sta wMapMenuDirtyBottom,b

        +
        sta wR13
        plp
        plb
        rtl

        .databank 0

        ; 87/82D4

    .endsection GetMapMenuRowsSection


    .section GetAllMapMenuRowsSection

      .al
      .xl

      rlGetAllMapMenuRows ; 87/82D4

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Sets the rows to upload to those that any open map menu covers.

        phb
        php
        phk
        plb
        .databank $87
        phy
        lda #$0020
        sta wMapMenuDirtyTop,b
        lda #$0000
        sta wMapMenuDirtyBottom,b
        lda lMapMenuListHead,b
        sta lMapMenuRAMEntryPointer,b
        lda lMapMenuListHead+1,b
        sta lMapMenuRAMEntryPointer+1,b

        _82F1
        phk
        plb
        .databank $87
        jsl rlGetMapMenuYPositions
        lda @l wR10
        cmp wMapMenuDirtyTop,b
        bcs _8303
        sta wMapMenuDirtyTop,b

        _8303
        lda @l wR11
        cmp wMapMenuDirtyBottom,b
        bcc _830F
        sta wMapMenuDirtyBottom,b

        _830F
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenu.Next,b,y
        ora structMapMenu.Next+1,b,y
        beq _8333
        lda structMapMenu.Next,b,y
        sta @l lMapMenuRAMEntryPointer
        lda structMapMenu.Next+1,b,y
        sta @l lMapMenuRAMEntryPointer+1
        bra _82F1


        _8333
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8337

    .endsection GetAllMapMenuRowsSection


    .section ClearMapMenuRowsSection

      .al
      .xl

      rlClearMapMenuRows ; 87/8337

        .al
        .xl
        .autsiz
        .databank ?

        ; Fills rows wR12-wR13 of the BG3 buffer (lMapMenuBGBuffer) with the transparent tile wMapMenuTransparentTile.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        lda wR13
        sec
        sbc wR12
        bcc _8395
        asl a
        tay
        lda wR12
        xba
        lsr a
        lsr a
        clc
        adc lMapMenuBGBuffer,b
        tax
        sep #$20
        lda lMapMenuBGBuffer+2,b
        pha
        rep #$20
        plb
        .databank ?

        _8359
        lda wMapMenuTransparentTile,b
        sta $0000,b,x
        sta $0002,b,x
        sta $0004,b,x
        sta $0006,b,x
        sta $0008,b,x
        sta $000A,b,x
        sta $000C,b,x
        sta $000E,b,x
        sta $0010,b,x
        sta $0012,b,x
        sta $0014,b,x
        sta $0016,b,x
        sta $0018,b,x
        sta $001A,b,x
        sta $001C,b,x
        sta $001E,b,x
        txa
        clc
        adc #$0020
        tax
        dec y
        bne _8359

        _8395
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/839A

      rlRedrawMapMenuRows ; 87/839A

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears rows wR12-wR13 of BG3 and copies the tiles of every open map menu that overlaps them, back to front.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        lda lMapMenuListHead,b
        ora lMapMenuListHead+1,b
        beq _83F3
        lda wR12
        cmp #$0020
        bcs _83F3
        lda wR13
        cmp #$0020
        bcs _83F3
        jsl rlClearMapMenuRows
        lda lMapMenuRAMEntryPointer,b
        pha
        lda lMapMenuRAMEntryPointer+1,b
        pha
        phb
        lda lMapMenuListHead,b
        sta lMapMenuRAMEntryPointer,b
        lda lMapMenuListHead+1,b
        sta lMapMenuRAMEntryPointer+1,b

        _83CF
        jsr rsDrawMapMenuIfInRows
        lda $000C,b,y
        ora $000D,b,y
        beq _83EA
        lda $000C,b,y
        sta @l lMapMenuRAMEntryPointer
        lda $000D,b,y
        sta @l lMapMenuRAMEntryPointer+1
        bra _83CF


        _83EA
        plb
        .databank ?
        pla
        sta lMapMenuRAMEntryPointer+1,b
        pla
        sta lMapMenuRAMEntryPointer,b

        _83F3
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/83F8

    .endsection ClearMapMenuRowsSection


    .section RedrawAllMapMenusSection

      .al
      .xl

      rlRedrawAllMapMenus ; 87/83F8

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Redraws every open map menu on BG3. Nothing in the build reaches this.

        phb
        php
        phk
        plb
        .databank $87
        lda lMapMenuListHead,b
        ora lMapMenuListHead+1,b
        beq _840C
        jsl rlGetAllMapMenuRows
        jsl rlRedrawMapMenuRows

        _840C
        plp
        plb
        .databank $87
        rtl

        .databank 0

        ; 87/840F

    .endsection RedrawAllMapMenusSection


    .section UploadMapMenuDirtyRowsSection

      .al
      .xl

      rsUploadMapMenuDirtyRows ; 87/840F

        .al
        .xl
        .autsiz
        .databank ?

        ; DMAs the rows wMapMenuDirtyTop-wMapMenuDirtyBottom of the BG3 buffer to VRAM.

        phb
        php
        phk
        plb
        .databank $87
        lda wMapMenuDirtyTop,b
        cmp wMapMenuDirtyBottom,b
        bcs _8456
        lda wMapMenuDirtyTop,b
        cmp #$0020
        bcs _8456
        lda wMapMenuDirtyBottom,b
        cmp #$0020
        bcs _8456
        lda lMapMenuBGBuffer+1,b
        sta lR18+1
        lda wMapMenuDirtyTop,b
        xba
        lsr a
        lsr a
        pha
        clc
        adc lMapMenuBGBuffer,b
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
        adc wMapMenuVRAMTilemap,b
        sta wR1
        jsl rlDMAByPointer

        _8456
        plp
        plb
        .databank ?
        rts

        .databank 0

        ; 87/8459

    .endsection UploadMapMenuDirtyRowsSection


    .section MarkAllMapMenuRowsDirtySection

      .al
      .xl

      rlMarkAllMapMenuRowsDirty ; 87/8459

        .al
        .autsiz
        .databank ?

        ; Marks rows 0-31 for upload (bit 1 of bMapMenuFlags).

        phb
        php
        phk
        plb
        lda #0
        sta wMapMenuDirtyTop,b
        lda #$001F
        sta wMapMenuDirtyBottom,b
        lda #$0002
        tsb bMapMenuFlags,b
        plp
        plb
        rtl

        .databank 0

        ; 87/8472

    .endsection MarkAllMapMenuRowsDirtySection


    .section MoveMapMenuBG3Section

      .al
      .xl

      rlMoveMapMenuBG3 ; 87/8472

        .al
        .xl
        .autsiz
        .databank ?

        ; The BG3 half of rlMoveMapMenu: writes wMapMenuNewPosition into the menu, redraws the rows it covered and draws it at its new place.

        phb
        php
        phk
        plb
        .databank $87
        phy
        jsl rlGetMapMenuRows
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda @l $000534
        sta $000A,b,y
        phk
        plb
        .databank $87
        jsl rlRedrawMapMenuRows
        jsl rlGetMapMenuYPositions
        lda wR10
        cmp wR12
        bcc _84A4
        lda wR13
        cmp wR11
        bcs _84A8

        _84A4
        jsl rlDrawMapMenuBG3

        _84A8
        lda @l bMapMenuFlags
        ora #$0004
        sta @l bMapMenuFlags
        ply
        plp
        plb
        .databank $87
        rtl

        .databank 0

        ; 87/84B7

      rlHideMapMenuBG3 ; 87/84B7

        .al
        .xl
        .autsiz
        .databank ?

        ; Hides the current map menu on BG3 (bit 15 of its position) and redraws the rows it covered.

        phb
        php
        phk
        plb
        .databank $87
        jsl rlGetMapMenuPosition
        ora #$8000
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenuBG3
        plp
        plb
        .databank $87
        rtl

        .databank 0

        ; 87/84CC

      rlShowMapMenuBG3 ; 87/84CC

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears bit 15 of the current map menu's position and redraws BG3.
        ; Nothing in the build reaches this.

        phb
        php
        phk
        plb

        .databank $87

        jsl rlGetMapMenuPosition
        and #$7FFF
        sta wMapMenuNewPosition,b
        jsl rlMoveMapMenuBG3
        plp
        plb
        rtl

        .databank 0

        ; 87/84E1

    .endsection MoveMapMenuBG3Section


    .section ResizeMapMenuBG3Section

      .al
      .xl

      rlResizeMapMenuBG3 ; 87/84E1

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; A = new width and height of the current map menu; redraws BG3.

        phb
        php
        phk
        plb
        .databank $87
        phy
        pha
        jsl rlGetMapMenuRows
        pla
        jsl rlSetMapMenuTilemapArea
        jsl rlRedrawMapMenuRows
        jsl rlGetMapMenuYPositions
        lda wR10
        cmp wR12
        bcc _8504
        lda wR13
        cmp wR11
        bcs _8508

        _8504
        jsl rlDrawMapMenuBG3

        _8508
        lda @l bMapMenuFlags
        ora #$0004
        sta @l bMapMenuFlags
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8517

    .endsection ResizeMapMenuBG3Section


    .section BringMapMenuToFrontSection

      .al
      .xl

      rlBringMapMenuToFront ; 87/8531

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Moves the current map menu to the end of the list (drawn last, in front) and redraws it.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        lda #$0027
        jsl rlFindLastMapMenu
        ldx lR19
        cpx lMapMenuRAMEntryPointer,b
        beq _859F
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda @l lMapMenuRAMEntryPointer
        sta $000C,b,x
        lda @l lMapMenuRAMEntryPointer+1
        sta $000D,b,x
        jsl rlFindPreviousMapMenu
        bcs _8575
        ldx lR19
        lda $000C,b,y
        sta $000C,b,x
        lda $000D,b,y
        sta $000D,b,x
        bra _8583


        _8575
        lda $000C,b,y
        sta @l lMapMenuListHead
        lda $000D,b,y
        sta @l lMapMenuListHead+1

        _8583
        lda #$0000
        sta $000C,b,y
        sta $000D,b,y
        jsl rlGetMapMenuRows
        jsl rlRedrawMapMenuRows
        lda @l bMapMenuFlags
        ora #$0008
        sta @l bMapMenuFlags

        _859F
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/85A4

    .endsection BringMapMenuToFrontSection


    .section RemoveMapMenuSection

      .al
      .xl

      rlRemoveMapMenu ; 87/85A4

        .al
        .xl
        .autsiz
        .databank ?

        ; Frees the current map menu's tilemap entry and its RAM area entry, after
        ; rlHideMapMenuBG3 and rlUnlinkMapMenu.

        phb
        php
        phk
        plb
        .databank $87
        phy
        jsl rlHideMapMenuBG3
        jsl rlUnlinkMapMenu
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenu.TilemapDataPointer,b,y
        sta @l lMapMenuTilemapRAMEntryPointer
        lda structMapMenu.TilemapDataPointer+1,b,y
        sta @l lMapMenuTilemapRAMEntryPointer+1
        jsl rlRemoveMapMenuTilemapRAMEntry
        phk
        plb
        .databank $87
        lda lMapMenuRAMEntryPointer,b
        sta lR25
        lda lMapMenuRAMEntryPointer+1,b
        sta lR25+1
        jsl rlRemoveRAMAreaEntry
        ply
        plp
        plb
        .databank $87
        rtl

        .databank 0

        ; 87/85E3

      rlDrawMapMenuBG3 ; 87/85E3

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the current map menu's tiles to BG3, and the menus after it in the list (in front of it) when bit 6 of bMapMenuFlags is set.

        phb
        php
        phk
        plb
        .databank $87
        phx
        phy
        jsl rlGetMapMenuRows
        jsr rsDrawMapMenuIfInRows
        lda @l bMapMenuFlags
        bit #$0040
        beq _8628
        lda lMapMenuRAMEntryPointer,b
        pha
        lda lMapMenuRAMEntryPointer+1,b
        pha
        phb
        bra _8607


        _8604
        jsr rsDrawMapMenuIfInRows

        _8607
        lda $000C,b,y
        ora $000D,b,y
        beq _861F
        lda $000C,b,y
        sta @l lMapMenuRAMEntryPointer
        lda $000D,b,y
        sta @l lMapMenuRAMEntryPointer+1
        bra _8604


        _861F
        plb
        .databank ?
        pla
        sta lMapMenuRAMEntryPointer+1,b
        pla
        sta lMapMenuRAMEntryPointer,b

        _8628
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/862D

      rsDrawMapMenuIfInRows ; 87/862D

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies the current map menu's tiles to BG3 if it is shown, has tiles, and overlaps rows wR12-wR13.

        phk
        plb
        .databank $87
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda $000A,b,y
        bmi _8696
        jsl rlGetMapMenuYPositions
        lda wR10
        cmp wR13
        beq _864C
        bcs _8696

        _864C
        lda wR11
        cmp wR12
        bcc _8696
        lda $0007,b,y
        sta @l lMapMenuTilemapRAMEntryPointer+1
        lda $0006,b,y
        sta @l lMapMenuTilemapRAMEntryPointer
        jsr rsCheckMapMenuHasNoTiles
        bcs _8696
        lda $000A,b,y
        and #$00FF
        cmp #$0020
        bcs _8696
        sta wR0
        lda $000B,b,y
        and #$00FF
        cmp #$0020
        bcs _8696
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc wR0
        asl a
        tax
        jsl rlCopyTilemapEntryToBG
        lda @l bMapMenuFlags
        ora #$0010
        sta @l bMapMenuFlags

        _8696
        rts

        .databank 0

        ; 87/8697

      rsCheckMapMenuHasNoTiles ; 87/8697

        .al
        .xl
        .autsiz
        .databank ?

        ; Carry set if the current tilemap entry has no tile buffer.

        phb
        php
        phk
        plb
        .databank $87
        phy
        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        ora structMapMenuTilemapData.TilesPointer,b,y
        beq _86B5
        ply
        plp
        plb
        .databank ?
        clc
        rts


        _86B5
        ply
        plp
        plb
        .databank ?
        sec
        rts

        .databank 0

        ; 87/86BA

    .endsection RemoveMapMenuSection


    .section SetMapMenuTypeSection

      .al
      .xl

      rlSetMapMenuType ; 87/872B

        .al
        .xl
        .autsiz
        .databank ?

        ; A = the current map menu's type (its frame style, aMapMenuTypePointers).

        phb
        php
        phk
        plb
        .databank $87
        phy
        pha
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        pla
        sep #$20
        sta structMapMenu.Type,b,y
        rep #$20
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/8749

    .endsection SetMapMenuTypeSection


    .section FindPreviousMapMenuSection

      .al
      .xl

      rlFindPreviousMapMenu ; 87/8852

        .al
        .xl
        .autsiz
        .databank ?

        ; lR19 = the open map menu before the current one. Carry set if the current one is first or not in the list.

        phb
        php
        phk
        plb
        .databank $87
        phy
        lda lMapMenuListHead,b
        ora lMapMenuListHead+1,b
        beq _88A9
        lda lMapMenuListHead,b
        sta lR19
        lda lMapMenuListHead+1,b
        sta lR19+1
        lda lMapMenuListHead,b
        cmp lMapMenuRAMEntryPointer,b
        bne _8879
        lda lMapMenuListHead+1,b
        cmp lMapMenuRAMEntryPointer+1,b
        beq _88A9

        _8879
        ldy lR19
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb
        .databank ?
        lda $000C,b,y
        ora $000D,b,y
        beq _88A9
        lda $000C,b,y
        cmp @l lMapMenuRAMEntryPointer
        bne _889D
        lda $000D,b,y
        cmp @l lMapMenuRAMEntryPointer+1
        beq _88AE

        _889D
        lda $000C,b,y
        sta lR19
        lda $000D,b,y
        sta lR19+1
        bra _8879


        _88A9
        ply
        plp
        plb
        .databank ?
        sec
        rtl


        _88AE
        ply
        plp
        plb
        .databank ?
        clc
        rtl

        .databank 0

        ; 87/88B3

    .endsection FindPreviousMapMenuSection
