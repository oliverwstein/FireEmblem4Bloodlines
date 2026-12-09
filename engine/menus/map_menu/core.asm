; Map menus: the windows drawn on BG3 over the map. Loading their data, the list
; of open menus (lMapMenuListHead), drawing, moving, hiding and redrawing them,
; their frames (aMapMenuTypePointers), the option list menu procs, numbers and
; gauges, the window gradient and opening animation, text boxes and the item
; description box. See docs/reference/menus.md.
;
; The code is in this folder:
;   core.asm        loading a menu's data, the list of open menus, positions,
;                   tilemap entries, palettes and graphics; setting up and
;                   unlinking menus
;   display.asm     moving, hiding, showing, resizing and drawing menus; the BG3
;                   buffer's rows and their upload in VBlank
;   frames.asm      the frames on BG2 (frame types 0-6)
;   options.asm     the menu option stack, option input, the list menu procs,
;                   drawing the options and the list cursor
;   effects.asm     text colours, the window gradient HDMA, the opening animation
;   text_boxes.asm  the dialogue box menu type, the map text box, the item
;                   description box
;   drawing.asm     drawing into a menu's tiles: tile strings, numbers, gauges,
;                   frames and patterns


    .section LoadMapMenuDataFromProcSection

      .al
      .xl

      rlLoadMapMenuDataFromProc ; 85/8280

        .al
        .autsiz
        .databank ?

        jsl rlEnableMapMenuUploads

        lda $0000+size(structProcInfo),b,y
        sta lR18
        lda $0001+size(structProcInfo),b,y
        sta lR18+1
        jsl rlLoadMapMenuData

        lda lMapMenuRAMEntryPointer,b
        sta aProcSystem.aBody0,b,x
        lda lMapMenuRAMEntryPointer+2,b
        and #$00FF
        sta aProcSystem.aBody1,b,x
        rtl

        .databank 0

        ; 85/82A1

    .endsection LoadMapMenuDataFromProcSection


    .section MapMenuSaveMapStateSection

      .al
      .xl

      rlMapMenuSaveMapState ; 85/82A2

        .al
        .autsiz
        .databank ?

        ; X = proc: keeps wGameStateRoutine1 in the proc's aBody3 and sets it to 0, so the
        ; screen's step (on the map, rlMapStep, and with it the AI) stops while the menu is
        ; open. rlMapMenuCloseAndRestoreMapState puts it back.

        lda wGameStateRoutine1,b
        sta aProcSystem.aBody3,b,x
        stz wGameStateRoutine1,b
        rtl

        .databank 0

      rlLoadMapMenuEntryPointerFromProcBody ; 85/82AC

        .al
        .autsiz
        .databank ?

        lda aProcSystem.aBody1,b,x
        xba
        sta lMapMenuRAMEntryPointer+1,b
        lda aProcSystem.aBody0,b,x
        sta lMapMenuRAMEntryPointer,b
        rtl

        .databank 0

      rlMapMenuCloseAndRestoreMapState ; 85/82BA

        .al
        .autsiz
        .databank ?

        ; X = proc: closes the proc's map menu and puts back the wGameStateRoutine1 that
        ; rlMapMenuSaveMapState kept in its body.

        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlCloseMapMenu
        lda aProcSystem.aBody3,b,x
        beq +

          sta wGameStateRoutine1,b

        +
        rtl

        .databank 0

        ; 85/82CB

      rlBringProcMapMenuToFront ; 85/82CB

        .al
        .xl
        .autsiz
        .databank ?

        ; X = proc: brings its map menu to the front. Nothing in the build reaches this.

        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlBringMapMenuToFront
        rtl

        .databank 0

        ; 85/82D4

    .endsection MapMenuSaveMapStateSection


    .section StallProcUntilMapMenuDataLoadedSection

      .al
      .xl

      rlStallProcUntilMapMenuDataLoaded ; 85/8341

        .al
        .autsiz
        .databank ?

        ; Loads the long and byte after a proc struct that belongs to map menu data,
        ; handles its palette/decomp/dma stuff by changing the proc cycle and writes
        ; the original proc cycle back once this is done.

        jsl rlLoadMapMenuDataFromProc

        lda aProcSystem.aHeaderOnCycle,b,x
        sta aProcSystem.aBody2,b,x

        lda #<>rlProcCycleMapMenuWaitForPaletteGraphicFinish
        sta aProcSystem.aHeaderOnCycle,b,x

        lda $0003 + size(structProcInfo),b,y
        and #$00FF
        beq +

          jsl rlMapMenuSaveMapState
          bra _End

        +
        lda #0
        sta aProcSystem.aBody3,b,x

        _End
        rtl

        .databank 0

    .endsection StallProcUntilMapMenuDataLoadedSection


    .section ProcCycleMapMenuWaitForPaletteGraphicFinishSection

      .al
      .xl

      rlProcCycleMapMenuWaitForPaletteGraphicFinish ; 85/8366

        .al
        .autsiz
        .databank ?

        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlHandleMapMenuPaletteGraphicsData
        bcc +

          rtl

        +
        lda aProcSystem.aBody2,b,x
        sta aProcSystem.aHeaderOnCycle,b,x
        sta wR40
        jmp (wR40)

        .databank 0

        ; 85/837C

      rlProcMapMenuWaitForButtonDraw ; 85/837C

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the proc's map menu and goes on to rlProcMapMenuWaitForButtonCycle.

        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlDrawMapMenuBG3
        lda #<>rlProcMapMenuWaitForButtonCycle
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/838B

      rlProcMapMenuWaitForButtonCycle ; 85/838B

        .al
        .xl
        .autsiz
        .databank ?

        ; Any button closes the menu (and puts back the game state) and frees the proc.

        lda wJoy1New
        beq _8397
        jsl rlMapMenuCloseAndRestoreMapState
        jsl rlProcEngineFreeProc

        _8397
        rtl

        .databank 0

        ; 85/8398

    .endsection ProcCycleMapMenuWaitForPaletteGraphicFinishSection


    .section ProcScript858398Section

      .al
      .xl

      aProcDialogueBoxCode ; 85/8398

        PROC_HALT


        ; 85/839A


      aUnitMenuTilemapData ; 85/839A

        .structMapMenuTilemapData 9, 2, aBG3TilemapBuffer, 0, $7FCD4A

      aUnitMenuData ; 85/83A3

        .long 0, 0, aUnitMenuTilemapData
        .byte 2, 4, 6

      aUnitMenuUnusedOptions ; 85/83AF

        ; Read only by the unreferenced procUnitMenuUnused. rlLoadMapMenuData copies 15 bytes from the
        ; 12-byte aUnitMenuData, so the first 3 land in the new menu's Next, which rlAppendMapMenuToList clears.

        .word 0, 1

      procUnitMenuUnused ; 85/83B3

        .structProcInfo "PM", rlListMenuProcInit, rlListMenuProcSetUp, aProcListMenuCode
        .long aUnitMenuData
        .byte 1
        .long aUnitMenuUnusedOptions

    .endsection ProcScript858398Section


    .section MapMenuBuildTilemapSection

      .al
      .xl

      rlMapMenuBuildTilemap ; 85/895C

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        lda wR10
        pha
        lda wR11
        pha
        lda wR12
        pha
        lda wR13
        pha

        lda #$0001
        tsb wChapterFlags,b

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.Position,b,y
        bmi _End

          jsl rlGetMapMenuYPositions

          lda wR10
          cmp wR13
          beq +
          bge _End

          +
          lda wR11
          cmp wR12
          blt _End

            phb
            php
            phk
            plb
            jsl rlGetMapMenuType
            asl a
            tax
            jsr (aMapMenuTypePointers,x)
            plp
            plb

        _End
        pla
        sta wR13
        pla
        sta wR12
        pla
        sta wR11
        pla
        sta wR10
        plx
        plp
        plb
        rtl

        .databank 0

      aMapMenuTypePointers ; 85/89B5

        .word <>rsDrawMapMenuFrameType0
        .word <>rsDrawMapMenuFrameType1
        .word <>rsDrawMapMenuFrameType2
        .word <>rsDrawMapMenuFrameType3
        .word <>rsDrawMapMenuFrameType4
        .word <>rsDrawMapMenuFrameType5
        .word <>rsDrawMapMenuFrameType6
        .word <>rsMapMenuTypeDialogue

        ; 85/89C5

    .endsection MapMenuBuildTilemapSection


    .section DialogueBoxMapMenuTilemapDataSection

      .al
      .xl

      aDialogueBoxMapMenuTilemapData ; 85/9BD1

        .structMapMenuTilemapData 8, 10, aBG3TilemapBuffer, 0, None

    .endsection DialogueBoxMapMenuTilemapDataSection


    .section DialogueBoxMapMenuDataSection

      .al
      .xl

      aDialogueBoxMapMenuData ; 85/9BDA

        ; A structMapMenu without its last field (Next): no palette or graphics data,
        ; tilemap aDialogueBoxMapMenuTilemapData, type 7, position (1, 1).
        .long 0, 0, aDialogueBoxMapMenuTilemapData
        .byte 7, 1, 1


; lands at 7ffcf0

; .long 0
; .long 0
; .long $859BD1
; .byte 7 ; index for 85/89B5
; .byte 1
; .byte 1

; size 12

    .endsection DialogueBoxMapMenuDataSection


    .section MapMenu8780F9Section

      .al
      .xl

      rlAppendMapMenuToList ; 87/80F9

        .al
        .autsiz
        .databank ?

        ; Adds the current map menu at the end of the list of open menus (lMapMenuListHead, linked through structMapMenu.Next); the end is drawn last, in front.

        phb
        php
        phk
        plb
        phy
        lda #$0027
        jsl rlFindLastMapMenu
        bcs +

          ldy lR19
          sep #$20
          lda lR19+2
          pha
          rep #$20
          plb

          lda lMapMenuRAMEntryPointer
          sta structMapMenu.Next,b,y
          lda lMapMenuRAMEntryPointer+1
          sta structMapMenu.Next+1,b,y
          bra ++

        +
        lda lMapMenuRAMEntryPointer,b
        sta lMapMenuListHead,b
        lda lMapMenuRAMEntryPointer+1,b
        sta lMapMenuListHead+1,b

        +
        phk
        plb

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda #0
        sta structMapMenu.Next,b,y
        sta structMapMenu.Next+1,b,y
        ply
        plp
        plb
        rtl

        .databank 0

        ; 87/8148

    .endsection MapMenu8780F9Section


    .section FindLastMapMenuSection

      .al
      .xl

      rlFindLastMapMenu ; 87/819A

        .al
        .autsiz
        .databank ?

        ; A = direct page address to receive a long pointer: the last open map menu. Carry set if none is open.

        phb
        php
        phk
        plb
        phx
        phy

        tax
        lda lMapMenuListHead,b
        ora lMapMenuListHead+1,b
        beq _SEC

        lda lMapMenuListHead,b
        sta @l $000000,x
        lda lMapMenuListHead+1,b
        sta @l $000000+1,x
        
          _Loop
          lda @l $000000,x
          tay
          sep #$20
          lda @l $000000+2,x
          pha
          rep #$20
          plb

          lda $000C,b,y
          ora $000C+1,b,y
          beq _CLC

          lda $000C,b,y
          sta @l $000000,x
          lda $000C+1,b,y
          sta @l $000000+1,x
          bra _Loop

        _CLC
        ply
        plx
        plp
        plb
        clc
        rtl
        
        _SEC
        ply
        plx
        plp
        plb
        sec
        rtl

        .databank 0

    .endsection FindLastMapMenuSection


    .section LoadMapMenuDataSection

      .al
      .xl

      rlLoadMapMenuData ; 87/81EA

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        lda #size(structMapMenu) ; 15
        jsl rlAllocateRAMArea

        lda #size(structMapMenu)
        ldx #lR18
        jsl rlCopyDataToRAMArea

        lda lR25
        sta lMapMenuRAMEntryPointer,b
        lda lR25+1
        sta lMapMenuRAMEntryPointer+1,b

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.TilemapDataPointer,b,y
        sta lR18
        lda structMapMenu.TilemapDataPointer+1,b,y
        sta lR18+1
        jsl rlLoadMapMenuTilemapData

        jsl rlReplaceMapMenuTilemapROMWithRAMPointer
        jsl rlAppendMapMenuToList
        ply
        plx
        plp
        plb
        rtl

        .databank 0

    .endsection LoadMapMenuDataSection


    .section LoadMapMenuTilemapDataSection

      .al
      .xl

      rlLoadMapMenuTilemapData ; 87/8232

        .al
        .autsiz
        .databank ?

        ; Input:
        ; lR18 = map menu tilemap data source

        ; Output:
        ; lR25 = RAM entry pointer

        phb
        php
        phk
        plb
        phx

        lda #size(structMapMenuTilemapData)
        jsl rlAllocateRAMArea

        lda #size(structMapMenuTilemapData)
        ldx #lR18
        jsl rlCopyDataToRAMArea

        lda lR25
        sta lMapMenuTilemapRAMEntryPointer,b
        lda lR25+1
        sta lMapMenuTilemapRAMEntryPointer+1,b
        plx
        plp
        plb
        rtl

        .databank 0

        ; 87/8256

    .endsection LoadMapMenuTilemapDataSection


    .section GetMapMenuYPositionsSection

      .al
      .xl

      rlGetMapMenuYPositions ; 87/8517

        .al
        .autsiz
        .databank ?

        ; Output:
        ; wR10 = Y pos
        ; wR11 = Y pos + height

        jsl rlGetMapMenuTilemapArea
        xba
        and #$00FF
        sta wR11
        jsl rlGetMapMenuPosition
        xba
        and #$00FF
        sta wR10
        clc
        adc wR11
        sta wR11
        rtl

        .databank 0

        ; 87/8531


; 85839A

; 09 ; width?
; 02 ; height?
; 88 83 7E 
; 00 
; 4A CD 7F


; 8583A3

; .long $000000
; .long $000000
; .long $85839A
; .byte $02 ; type
; .byte $04 ; x pos
; .byte $06 ; y pos


; mapunitmenuproc 85E1CC

; 50 57 
; DB E1 
; ED E1 
; AA 84 

; A3 83 85 
; 01


; 85DCE2
; 09 
; 10 
; 88 83 7E 
; 00 
; 4A CD 7F


; 85DCEB

; .long $000000
; .long $000000
; .long $85DCE2
; .byte $02 
; .byte $04 
; .byte $06


; mapmenuproc 85DDDB

; 50 4D 
; F9 DD 
; 13 DE 
; AA 84 
; EB DC 85 
; 01


; 8D9892

; 22 99 
; 2B 99 
; 33 99 
; 3B 99 43 99 4B 99 53 99 5B 99 64 99 6D 99 6D 99 74 99 7B 99 85 99 8D 99 96 99 A0 99 A9 99 B3 99 BD 99 C6 99 D0 99 D9 99 E3 99 EC 99 F3 99 FB 99 02 9A 09 9A 0E 9A 15 9A 1F 9A 29 9A 30 9A 3A 9A 40 9A 49 9A 51 9A 5A 9A 62 9A 6C 9A 76 9A 7D 9A 83 9A 8A 9A 93 9A 9D 9A A3 9A AA 9A B4 9A BA 9A C3 9A CA 9A CF 9A D8 9A E4 9A ED 9A F6 9A FD 9A 02 9B 07 9B 0E 9B 16 9B 1D 9B 22 9B 2C 9B 33 9B 3A 9B 42 9B 4B 9B 53 9B 5C 9B


; 8D9922 dialogueClassCavalier

    .endsection GetMapMenuYPositionsSection


    .section HandleMapMenuPaletteGraphicsDataSection

      .al
      .xl

      rlHandleMapMenuPaletteGraphicsData ; 87/86BA

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        ; Handles copying palettes
        lda structMapMenu.PaletteDataPointer+1,b,y
        beq +

          sta lR19+1
          lda structMapMenu.PaletteDataPointer,b,y
          sta lR19
          jsl rlApplyMapMenuPaletteData

        ; Handles decompression and dma of graphics
        +
        lda structMapMenu.GraphicsDataPointer+1,b,y
        beq +

          sta lR19+1
          lda structMapMenu.GraphicsDataPointer,b,y
          sta lR19
          jsl rlHandleMapMenuDecompressionDMA
          bcs _SEC

        +
        sep #$20
        lda bMapMenuFlags
        and #~$20
        sta bMapMenuFlags
        rep #$20
        ply
        plp
        plb
        clc
        rtl

        _SEC
        lda bMapMenuFlags
        ora #$0020
        sta bMapMenuFlags
        ply
        plp
        plb
        sec
        rtl

        .databank 0

      rlGetMapMenuType ; 87/8710

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.Type,b,y
        and #$00FF
        ply
        plp
        plb
        rtl

        .databank 0

        ; 87/872B

    .endsection HandleMapMenuPaletteGraphicsDataSection


    .section GetMapMenuPositionSection

      .al
      .xl

      rlGetMapMenuPosition ; 87/8749

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.Position,b,y
        ply
        plp
        plb
        rtl

        .databank 0

      rlSetMapMenuPosition ; 87/8761

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy
        pha

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        pla
        sta structMapMenu.Position,b,y

        ply
        plp
        plb
        rtl

        .databank 0

      rlGetMapMenuTilemapArea ; 87/877B

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy
        jsl rlGetMapMenuTilemapRAMEntryPointer

        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenuTilemapData.Area,b,y
        ply
        plp
        plb
        rtl

        .databank 0

      rlSetMapMenuTilemapArea ; 87/8797

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy

        pha
        jsl rlGetMapMenuTilemapRAMEntryPointer

        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        pla
        sta structMapMenuTilemapData.Area,b,y

        ply
        plp
        plb
        rtl

        .databank 0

    .endsection GetMapMenuPositionSection


    .section GetMapMenuTilemapRAMEntryPointerSection

      .al
      .xl

      rlGetMapMenuTilemapRAMEntryPointer ; 87/87B5

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.TilemapDataPointer,b,y
        sta lMapMenuTilemapRAMEntryPointer
        lda structMapMenu.TilemapDataPointer+1,b,y
        sta lMapMenuTilemapRAMEntryPointer+1

        ply
        plp
        plb
        rtl

        .databank 0

      rlReplaceMapMenuTilemapROMWithRAMPointer ; 87/87D8

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        lda lMapMenuTilemapRAMEntryPointer,b
        pha
        lda lMapMenuTilemapRAMEntryPointer+1,b
        pha
        lda lR18
        pha
        lda lR18+1
        pha
        phy

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.TilemapDataPointer,b,y
        sta lR18
        lda structMapMenu.TilemapDataPointer+1,b,y
        sta lR18+1

        lda lMapMenuTilemapRAMEntryPointer
        sta structMapMenu.TilemapDataPointer,b,y
        lda lMapMenuTilemapRAMEntryPointer+1
        sta structMapMenu.TilemapDataPointer+1,b,y

        lda lR18
        sta lMapMenuTilemapRAMEntryPointer
        lda lR18+1
        sta lMapMenuTilemapRAMEntryPointer+1
        jsl rlRemoveMapMenuTilemapRAMEntry

        ply
        pla
        sta lR18+1
        pla
        sta lR18
        pla
        sta lMapMenuTilemapRAMEntryPointer+1
        pla
        sta lMapMenuTilemapRAMEntryPointer
        plp
        plb
        rtl

        .databank 0

        ; 87/8833

      rlGetNextMapMenu ; 87/8833

        .al
        .xl
        .autsiz
        .databank ?

        ; lR19 = the open map menu after the current one (structMapMenu.Next).
        ; Nothing in the build reaches this.

        phb
        php
        phk
        plb
        phy
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        lda structMapMenu.Next,b,y
        sta lR19
        lda structMapMenu.Next+1,b,y
        sta lR19+1
        ply
        plp
        plb
        rtl

        .databank 0

        ; 87/8852

    .endsection GetMapMenuTilemapRAMEntryPointerSection


    .section GetMapMenuTileIndexSection

      .al
      .xl

      rlGetMapMenuTileIndex ; 87/88B3

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy
        lda wR0
        pha

        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenu.XPosition,b,y
        and #$00FF
        sta wR0
        lda structMapMenu.YPosition,b,y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc wR0
        asl a
        ply
        sty wR0
        ply
        plp
        plb
        rtl

        .databank 0

      rlClearMapMenuTiles ; 87/88E5

        .al
        .autsiz
        .databank ?

        ; Fills the current map menu's tiles with wMapMenuClearTile.

        jsl rlGetMapMenuTilemapRAMEntryPointer
        jsl rlClearTilemapEntryTiles
        rtl

        .databank 0

      rlDrawMapMenuSimpleFrame ; 87/88EE

        .al
        .autsiz
        .databank ?

        ; lR18 = 8 tiles (corners and edges): draws them round the edge of the current map menu's tiles.

        jsl rlGetMapMenuTilemapRAMEntryPointer
        jsl rlDrawSimpleFrameToTilemapEntry
        rtl

        .databank 0

        ; 87/88F7

    .endsection GetMapMenuTileIndexSection


    .section ApplyMapMenuPaletteDataSection

      .al
      .xl

      rlApplyMapMenuPaletteData ; 87/892A

        .al
        .autsiz
        .databank ?

        php
        phb
        phx
        phy

        ldy lR19
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb

        lda structMapMenuPaletteData.Size,b,y
        sta wR0
        lda structMapMenuPaletteData.Palette,b,y
        and #$00FF
        asl a
        asl a
        asl a
        asl a
        asl a
        sta wR1
        lda structMapMenuPaletteData.Color,b,y
        and #$00FF
        asl a
        clc
        adc wR1
        sta wR1
        tax

        lda structMapMenuPaletteData.Source,b,y
        pha
        sep #$20
        lda structMapMenuPaletteData.Source+2,b,y
        pha
        rep #$20
        plb
        ply

          _Loop
          lda $0000,b,y
          sta aBGPaletteBuffer,x
          inc y
          inc y
          inc x
          inc x
          dec wR0
          bne _Loop

        ply
        plx
        plb
        plp
        rtl

        .databank 0

    .endsection ApplyMapMenuPaletteDataSection


    .section HandleMapMenuDecompressionDMASection

      .al
      .xl

      rlHandleMapMenuDecompressionDMA ; 87/8979

        .al
        .autsiz
        .databank $00

        phb
        php
        phk
        plb
        phx
        phy
        lda bMapMenuDMABusyFlags,b
        and #$00FF
        beq _Free

          lda #7,s
          cmp lMapMenuDMADataPointer,b
          bne +

            lda #7+1,s
            cmp lMapMenuDMADataPointer+1
            bne +

              lda bMapMenuDMABusyFlags,b
              bit #$0001
              bne _8A17

              bit #$0002
              beq +

                jml _8A98

          +
          ply
          plx
          plp
          plb
          sec
          rtl

        _Free ; 87/89AC
        lda #7,s
        sta lMapMenuDMADataPointer,b
        lda #7+1,s
        sta lMapMenuDMADataPointer+1,b
        lda bMapMenuDMABusyFlags,b
        ora #$0080
        sta bMapMenuDMABusyFlags,b

        ldy lR19
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb

        lda $0004,b,y
        and #$00FF
        beq _CheckDMA

          ldx wDecompressionArrayPosition,b
          lda $0005,b,y
          sta aDecompressionArray + structDecompressionEntry.Source,b,x
          lda $0005+1,b,y
          sta aDecompressionArray + structDecompressionEntry.Source+1,b,x
          lda #<>aDecompressionBuffer
          sta aDecompressionArray + structDecompressionEntry.Dest,b,x
          lda #aDecompressionBuffer >> 8
          sta aDecompressionArray + structDecompressionEntry.Dest+1,b,x
          lda #0
          sta aDecompressionArray + size(structDecompressionEntry),b,x
          sta aDecompressionArray + size(structDecompressionEntry)+1,b,x
          txa
          clc
          adc #size(structDecompressionEntry)
          sta wDecompressionArrayPosition,b
          sep #$20
          lda #1
          sta bDecompressionArrayFlag,b

          lda bBufferINIDISP
          bpl +

            jsl rlDecompressByList

          +
          rep #$20
          lda bMapMenuDMABusyFlags,b
          ora #$0001
          sta bMapMenuDMABusyFlags,b

          _8A17
          lda bDecompressionArrayFlag,b
          and #$00FF
          beq _CheckDMA

            ply
            plx
            plp
            plb
            sec
            rtl

        _CheckDMA ; 87/8A25
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb
        ldy lR19

        ldx wDMAArrayPosition,b
        sep #$20
        lda #DMAToVRAM
        sta aDMAArray + structDMAToVRAM.TransferType,b,x
        rep #$20

        lda $0004,b,y
        bne +

          lda $0005,b,y
          sta aDMAArray + structDMAToVRAM.Source,b,x
          lda $0005+1,b,y
          sta aDMAArray + structDMAToVRAM.Source+1,b,x
          bra ++

        +
        lda #<>aDecompressionBuffer
        sta aDMAArray + structDMAToVRAM.Source,b,x
        lda #aDecompressionBuffer >> 8
        sta aDMAArray + structDMAToVRAM.Source+1,b,x

        +
        lda $0000,b,y
        sta aDMAArray + structDMAToVRAM.Count,b,x

        sep #$20
        lda #$80
        sta aDMAArray + structDMAToVRAM.Mode,b,x
        rep #$20

        lda $0002,b,y
        sta aDMAArray + structDMAToVRAM.Destination,b,x
        lda #0
        sta aDMAArray + size(structDMAToVRAM),b,x
        txa
        clc
        adc #size(structDMAToVRAM)
        sta wDMAArrayPosition,b
        sep #$20
        lda #1
        sta bDMAArrayFlag,b

        lda bBufferINIDISP
        bpl +

          jsl rlProcessDMAStructArray

        +
        lda bMapMenuDMABusyFlags,b
        and #~$01
        ora #$02
        sta bMapMenuDMABusyFlags,b
        rep #$20

        _8A98
        lda bDMAArrayFlag,b
        and #$00FF
        beq _CLC

          ply
          plx
          plp
          plb
          sec
          rtl

        _CLC
        lda bMapMenuDMABusyFlags,b
        and #$FF00
        sta bMapMenuDMABusyFlags,b
        ply
        plx
        plp
        plb
        clc
        rtl

        .databank 0

        ; 87/8AB5

    .endsection HandleMapMenuDecompressionDMASection


    .section RemoveMapMenuTilemapRAMEntrySection

      .al
      .xl

      rlRemoveMapMenuTilemapRAMEntry ; 87/8B83

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        lda lMapMenuTilemapRAMEntryPointer,b
        sta lR25
        lda lMapMenuTilemapRAMEntryPointer+1,b
        sta lR25+1
        jsl rlRemoveRAMAreaEntry
        plp
        plb
        rtl

        .databank 0

      rlClearTilemapEntryTiles ; 87/8B98

        .al
        .autsiz
        .databank ?

        ; Fills the tiles of lMapMenuTilemapRAMEntryPointer with wMapMenuClearTile.

        phb
        php
        phk
        plb
        phx
        phy
        lda wMapMenuClearTile,b
        sta wR0

        ldy lMapMenuTilemapRAMEntryPointer,b
        sep #$20
        lda lMapMenuTilemapRAMEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structMapMenuTilemapData.TilesPointer,b,y
        sta lR20
        lda structMapMenuTilemapData.TilesPointer+1,b,y
        sta lR20+1

        ; Width * Height
        sep #$20
        lda structMapMenuTilemapData.Width,b,y
        sta WRMPYA
        lda structMapMenuTilemapData.Height,b,y
        sta WRMPYB
        nop
        nop
        nop
        rep #$20
        lda RDMPY
        dec a
        tax

        asl a
        clc
        adc lR20
        tay

        sep #$20
        lda lR20+2
        pha
        rep #$20
        plb

        lda wR0

          -
          sta $0000,b,y
          dec y
          dec y
          dec x
          bpl -

        ply
        plx
        plp
        plb
        rtl

        .databank 0

        ; 87/8BF0

    .endsection RemoveMapMenuTilemapRAMEntrySection


    .section MapMenuEmptyHookSection

      .al
      .xl

      rlMapMenuEmptyHook ; 85/EA64

        .al
        .xl
        .autsiz
        .databank ?

        ; Does nothing (rtl); bank $88 calls it at three places.

        rtl

        .databank 0

        ; 85/EA65

    .endsection MapMenuEmptyHookSection


    .section InitMapMenusSection

      .al
      .xl

      rlInitMapMenus ; 87/80AA

        .al
        .autsiz
        .databank ?

        ; Clears the map menu variables ($0516-$053F), and points them at aBG3TilemapBuffer and BG3's VRAM tilemap.

        phb
        php
        phk
        plb
        ldx #$0029
        sep #$20
        lda #0

          -
          sta wMapMenuVRAMTilemap,b,x
          dec x
          bpl -

        rep #$20

        lda bBufferBG3SC
        and #BGSC_Address
        xba
        sta wMapMenuVRAMTilemap,b
        lda #(`aBG3TilemapBuffer)<<8
        sta lMapMenuBGBuffer+1,b
        lda #<>aBG3TilemapBuffer
        sta lMapMenuBGBuffer,b
        lda #0
        sta wMapMenuTransparentTile,b
        jsl rlResetMapMenuDirtyRows
        plp
        plb
        rtl

        .databank 0

    .endsection InitMapMenusSection


    .section EnableMapMenuUploadsSection

      .al
      .xl

      rlEnableMapMenuUploads ; 87/80DF

        .al
        .autsiz
        .databank ?

        ; Sets bit 7 of bMapMenuFlags.

        phb
        php
        phk
        plb
        lda #$0080
        tsb bMapMenuFlags,b
        plp
        plb
        rtl

        .databank 0

      rlDisableMapMenuUploads ; 87/80EC

        .al
        .autsiz
        .databank ?

        ; Clears bit 7 of bMapMenuFlags.

        phb
        php
        phk
        plb
        lda #$0080
        trb bMapMenuFlags,b
        plp
        plb
        rtl

        .databank 0

        ; 87/80F9

    .endsection EnableMapMenuUploadsSection


    .section UnlinkMapMenuSection

      .al
      .xl

      rlUnlinkMapMenu ; 87/8148

        .al
        .xl
        .autsiz
        .databank ?

        ; Takes the current map menu out of the list of open menus.

        phb
        php
        phk
        plb
        .databank $87
        phy
        ldy lMapMenuRAMEntryPointer,b
        sep #$20
        lda lMapMenuRAMEntryPointer+2,b
        pha
        rep #$20
        plb
        .databank ?
        lda structMapMenu.Next,b,y
        sta lR20
        lda structMapMenu.Next+1,b,y
        sta lR20+1
        jsl rlFindPreviousMapMenu
        bcs _817F
        ldy lR19
        sep #$20
        lda lR19+2
        pha
        rep #$20
        plb
        .databank ?
        lda lR20
        sta $000C,b,y
        lda lR20+1
        sta $000D,b,y
        bra _818B


        _817F
        lda lR20
        sta @l lMapMenuListHead
        lda lR20+1
        sta @l lMapMenuListHead+1

        _818B
        lda @l bMapMenuFlags
        ora #$0008
        sta @l bMapMenuFlags
        ply
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 87/819A

    .endsection UnlinkMapMenuSection
