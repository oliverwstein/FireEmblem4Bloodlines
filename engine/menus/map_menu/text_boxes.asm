; Map text boxes (see core.asm): the dialogue box menu type, the map text box
; (two texts on a line), the item description box, and centring a box.


    .section DialogueBoxTilemapSection

      .al
      .xl

      aDialogueBoxTilemap .binary "../../../gfx/build/ui/tilemaps/DialogueBoxTilemap.bin" ; 85/8000

    .endsection DialogueBoxTilemapSection


    .section MapMenuTypeDialogueSection

      .al
      .xl

      rsMapMenuTypeDialogue ; 85/8CD3

        .al
        .autsiz
        .databank ?

        phy
        jsl rlBuildMapMenuDialogueBox

        lda aProcSystem.wInput0,b
        bmi _End
        bne _Bottom

          ; Copy the 2x2 dialogue box tail to the correct spot

          ; Top
          jsl rlGetMapMenuTileIndex
          clc
          adc #C2I((10, 8), 32) * size(word)
          tax

          ; Load downwards facing tail
          ldy #TilemapEntry(C2I((10, 2)) + C2I((0, 48)), 0, true, false, false) 
          bra +

          _Bottom
          jsl rlGetMapMenuTileIndex
          clc
          adc #C2I((18, 0), 32) * size(word) ; $0024
          tax

          ; Load upwards facing tail
          ldy #TilemapEntry(C2I((8, 2)) + C2I((0, 48)), 0, true, false, false) 

          +
          tya
          sta aBG2TilemapBuffer.Page1,x
          tya
          inc a
          sta aBG2TilemapBuffer.Page1+2,x
          tya
          clc
          adc #C2I((0, 1))
          sta aBG2TilemapBuffer.Page1+$40,x
          tya
          clc
          adc #C2I((1, 1))
          sta aBG2TilemapBuffer.Page1+$40+2,x
        
        _End
        ply
        rts

        .databank 0

        ; 85/8D18

    .endsection MapMenuTypeDialogueSection


    .section BuildMapMenuDialogueBoxSection

      .al
      .xl

      rlBuildMapMenuDialogueBox ; 85/B81D

        .al
        .autsiz
        .databank ?

        phy
        phx
        jsl rlGetMapMenuTilemapArea
        and #$00FF
        sta wR5
        cmp #32
        beq _FullWidth

        lda aProcSystem.wInput0,b
        bne _Bottom

        ; Top
        lda #32
        sec
        sbc wR5
        pha
        sta wR13
        lda #3
        sta wR14
        jsl rlUnsignedDivide16By8
        pla
        lsr a
        sta wR10

        lda wR13
        sec
        sbc wR10
        bra _B870

        _FullWidth
        lda #0
        bra _B870

        _Bottom
        lda #32
        sec
        sbc wR5
        pha
        sta wR13
        lda #3
        sta wR14
        jsl rlUnsignedDivide16By8
        pla
        lsr a
        sta wR10
        lda wR13
        asl a
        sec
        sbc wR10

        _B870
        ; Get the middle of the box as the destination tile
        asl a
        sta wR3
        jsl rlGetMapMenuTileIndex
        clc
        adc #size(aDialogueBoxTilemap) - 2
        sec
        sbc #32
        clc
        adc wR5
        clc
        adc wR3
        sta wR7

        ; Source offset
        lda #size(aDialogueBoxTilemap) - 2
        sta wR6

          _Loop
          ; Write the right part to the tilemap
          lda wR6
          tay

          lda wR5
          lsr a
          dec a
          sta wR4
          ldx wR7
          jsr rsDialogueBoxWriteToBG2

          ; Write the left part to the tilemap
          lda wR6
          sec
          sbc #32 * size(word)
          clc
          adc wR5
          tay

          lda wR5
          lsr a
          dec a
          sta wR4
          jsr rsDialogueBoxWriteToBG2

          lda wR7
          sec
          sbc #32 * size(word)
          sta wR7
          lda wR6
          sec
          sbc #32 * size(word)
          sta wR6
          bpl _Loop

        plx
        ply
        rtl

        .databank 0

      rsDialogueBoxWriteToBG2 ; 85/B8C2

        .al
        .autsiz
        .databank $85

        ; Y = source offset
        ; X = destination offset
        ; wR4 = count

          _Loop
          lda aDialogueBoxTilemap,y
          clc
          adc #$0300
          sta aBG2TilemapBuffer.Page1,x
          dec x
          dec x
          dec y
          dec y
          dec wR4
          bpl _Loop

        rts

        .databank 0

        ; 85/B8D6

    .endsection BuildMapMenuDialogueBoxSection


    .section ProcMapTextBoxInitSection

      .al
      .xl

      rlProcMapTextBoxInit ; 85/A117

        .al
        .xl
        .autsiz
        .databank ?

        ; lR18, lR19 = two texts (kept at $7FEAAA, $7FEAAE); wInput0 = tile base, wInput1 = flags (bit 15: keep the tiles), wInput2 = size, wInput3 = position.

        phx
        lda lR18
        sta lMapBattleTextBoxText1
        lda lR18+1
        sta lMapBattleTextBoxText1+1
        lda lR19
        sta lMapBattleTextBoxText2
        lda lR19+1
        sta lMapBattleTextBoxText2+1
        jsl rlStallProcUntilMapMenuDataLoaded
        lda aProcSystem.wInput1,b
        sta aProcSystem.aBody7,b,x
        lda aProcSystem.wInput3,b
        jsl rlSetMapMenuPosition
        lda aProcSystem.wInput2,b
        jsl rlSetMapMenuTilemapArea
        jsl rlHideMapMenu
        plx
        phx
        lda aProcSystem.wInput0,b
        sta aProcSystem.aBody6,b,x
        lda aProcSystem.aBody7,b,x
        bit #$8000
        bne _A166
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles

        _A166
        plx
        rtl

        .databank 0

        ; 85/A168

      rlProcMapTextBoxDraw ; 85/A168

        .al
        .xl
        .autsiz
        .databank ?

        ; Draws the two texts on one line, shows the window, and goes on to rlProcMapTextBoxCycle.

        phx
        jsl rlLoadMapMenuEntryPointerFromProcBody
        lda aProcSystem.aBody6,b,x
        sta aCurrentTilemapInfo,b
        lda aProcSystem.aBody7,b,x
        bit #$8000
        bne _A19A
        lda lMapBattleTextBoxText1
        sta lR18
        lda lMapBattleTextBoxText1+1
        sta lR18+1
        lda lMapBattleTextBoxText2
        sta lR19
        lda lMapBattleTextBoxText2+1
        sta lR19+1
        ldx #$0101
        .if LANG == "jpn"
          jsl rlDrawTwoMapMenuTextLines
        .else
          jsl rlVWFDrawMapOverlayTwoLines
        .endif

        _A19A
        jsl rlShowMapMenu
        jsl rlShowMapMenuLayers
        plx
        lda #<>rlProcMapTextBoxCycle
        sta aProcSystem.aHeaderOnCycle,b,x
        rtl

        .databank 0

        ; 85/A1AA

    .endsection ProcMapTextBoxInitSection


    .section ProcMapTextBoxCycleSection

      .al
      .xl

      rlProcMapTextBoxCycle ; 85/A1AA

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; Bit 1 of the proc's bitfield: close; bit 2: clear and draw the texts again.

        lda aProcSystem.aHeaderBitfield,b,x
        bit #$0002
        bne _A1B8
        bit #$0004
        bne _A1C5
        rtl


        _A1B8
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc
        jsl rlFreeHDMAEntry0
        rtl


        _A1C5
        lda aProcSystem.aHeaderBitfield,b,x
        and #$FFFB
        sta aProcSystem.aHeaderBitfield,b,x
        lda #<>rlProcMapTextBoxDraw
        sta aProcSystem.aHeaderOnCycle,b,x
        jsl rlLoadMapMenuEntryPointerFromProcBody
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles
        jsl rlDrawMapMenuBG3
        rtl

        .databank 0

        ; 85/A1E7

    .endsection ProcMapTextBoxCycleSection


    .section DrawTwoMapMenuTextLinesSection

      .al
      .xl

      rlDrawTwoMapMenuTextLines ; 85/A1E7

        .al
        .autsiz
        .databank ?

        ; X = row and column: draws lR18, then lR19 right after it.

        phx
        jsl rlDrawMapMenuTextLine
        jsl rlGetMenuTextStringLength
        plx
        phx
        txa
        clc
        adc wR10
        tax
        lda lR19
        sta lR18
        lda lR19+1
        sta lR18+1
        jsl rlDrawMapMenuTextLine
        plx
        rtl

        .databank 0

    .endsection DrawTwoMapMenuTextLinesSection


    .section HideMapMenuLayersSection

      .al
      .xl

      rlHideMapMenuLayers ; 85/A227

        .al
        .xl
        .autsiz
        .databank ?

        ; Turns BG2 and BG3 off on the main screen.

        pha
        sep #$20
        lda bBufferTM
        and #$F9
        sta bBufferTM
        rep #$20
        pla
        rtl

        .databank 0

        ; 85/A234

      rlShowMapMenuLayers ; 85/A234

        .al
        .xl
        .autsiz
        .databank ?

        ; Turns BG2 and BG3 on on the main screen.

        pha
        sep #$20
        lda bBufferTM
        ora #$06
        sta bBufferTM
        rep #$20
        pla
        rtl

        .databank 0

        ; 85/A241


      rlOpenMapTextBoxWithGradient ; 85/A241

        .al
        .xl
        .autsiz
        .databank ?

        pha
        phx
        and #$FF00
        asl a
        asl a
        asl a
        sta wR0
        txa
        and #$FF00
        asl a
        asl a
        asl a
        xba
        ora wR0
        sta wR43
        lda #$000F
        sta wR42
        jsl rlStartMapMenuGradient
        plx
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #(`aMapMenuBlankSpaceText)<<8
        sta lR18+1
        lda #<>aMapMenuBlankSpaceText
        sta lR18
        lda #(`aMapMenuBlankSpaceText)<<8
        sta lR19+1
        lda #<>aMapMenuBlankSpaceText
        sta lR19
        ldy #$8000
        pla
        jsl rlCreateMapTextBox
        rtl

        .databank 0

      aMapMenuBlankSpaceText ; 85/A284

        .enc "SJIS"
        .text strMapMenuBlankSpaceText
        .enc "none"

      rlOpenMapTextBox ; 85/A288

        .al
        .xl
        .autsiz
        .databank ?

        pha
        lda #$2000
        sta aCurrentTilemapInfo,b
        pla
        jsl rlCreateMapTextBox
        rtl

        .databank 0

      rlCreateMapTextBox ; 85/A295

        .al
        .xl
        .autsiz
        .databank ?

        sta aProcSystem.wInput3,b
        stx aProcSystem.wInput2,b
        sty aProcSystem.wInput1,b
        lda aCurrentTilemapInfo,b
        sta aProcSystem.wInput0,b
        lda #(`procMapTextBox)<<8
        sta lR44+1
        lda #<>procMapTextBox
        sta lR44
        jsl rlProcEngineCreateProc
        rtl

        .databank 0

      rlCloseMapTextBox ; 85/A2B3

        .al
        .xl
        .autsiz
        .databank ?

        lda #(`procMapTextBox)<<8
        sta lR44+1
        lda #<>procMapTextBox
        sta lR44
        jsl rlProcEngineFindProc
        bcc _A2CC
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0002
        sta aProcSystem.aHeaderBitfield,b,x

        _A2CC
        rtl

        .databank 0

      rlChangeMapTextBox ; 85/A2CD

        .al
        .xl
        .autsiz
        .databank ?

        lda #(`procMapTextBox)<<8
        sta lR44+1
        lda #<>procMapTextBox
        sta lR44
        jsl rlProcEngineFindProc
        bcc _A2FE
        lda aProcSystem.aHeaderBitfield,b,x
        ora #$0004
        sta aProcSystem.aHeaderBitfield,b,x
        lda lR18
        sta lMapBattleTextBoxText1
        lda lR18+1
        sta lMapBattleTextBoxText1+1
        lda lR19
        sta lMapBattleTextBoxText2
        lda lR19+1
        sta lMapBattleTextBoxText2+1

        _A2FE
        rtl

        .databank 0

      aItemDescriptionBoxTilemapData ; 85/A2FF

        .structMapMenuTilemapData 10, 12, aBG3TilemapBuffer, 0, $7FCD4A

      aItemDescriptionBoxData ; 85/A308

        .long 0, 0, aItemDescriptionBoxTilemapData
        .byte 0, 1, 1

    .endsection HideMapMenuLayersSection


    .section ProcItemDescriptionBoxSection

      .al
      .xl

      procItemDescriptionBox ; 85/A314

        .structProcInfo "PW", rlProcItemDescriptionBoxInit, rlProcItemDescriptionBoxCycle, aProcDialogueBoxCode


        .long aItemDescriptionBoxData
        .byte 0

    .endsection ProcItemDescriptionBoxSection


    .section ProcItemDescriptionBoxInitSection

      .al
      .xl

      rlProcItemDescriptionBoxInit ; 85/A320

        .al
        .xl
        .autsiz
        .databank ?

        ; lR18 = the description, wInput3 = position.

        phx
        lda lR18
        sta aProcSystem.aBody5,b,x
        lda lR18+1
        sta aProcSystem.aBody6,b,x
        jsl rlStallProcUntilMapMenuDataLoaded
        lda aProcSystem.wInput3,b
        jsl rlSetMapMenuPosition
        plx
        phx
        lda #$4000
        sta aProcSystem.aBody7,b,x
        lda #$0000
        sta wBufferBG3VOFS
        sta wBufferBG3HOFS
        plx
        rtl

        .databank 0

        ; 85/A347

      rlProcItemDescriptionBoxCycle ; 85/A347

        .al
        .xl
        .autsiz
        .databank ?

        ; aBody7 bit 15: close; bit 14: draw the description in aBody5/aBody6.

        phx
        jsl rlLoadMapMenuEntryPointerFromProcBody
        lda aProcSystem.aBody7,b,x
        bit #$8000
        bne _A35B
        bit #$4000
        bne _A365

        _A359
        plx
        rtl


        _A35B
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc
        bra _A359


        _A365
        eor #$4000
        sta aProcSystem.aBody7,b,x
        phx
        lda #$2000
        sta aCurrentTilemapInfo,b
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles
        plx
        lda aProcSystem.aBody5,b,x
        sta lR18
        lda aProcSystem.aBody6,b,x
        sta lR18+1
        ldx #$0101
        .if LANG == "jpn"
          jsl rlDrawItemDescription
        .else
          jsl rlVWFDrawMapItemDescription
        .endif
        jsl rlMapDrawDescriptionBoxKills
        jsl rlDrawMapMenu
        bra _A359

        .databank 0

        ; 85/A394

      rlOpenItemDescriptionBox ; 85/A394

        .al
        .xl
        .autsiz
        .databank ?

        ; A = position, lR18 = the description.

        sta aProcSystem.wInput3,b
        lda #(`procItemDescriptionBox)<<8
        sta lR44+1
        lda #<>procItemDescriptionBox
        sta lR44
        jsl rlProcEngineCreateProc
        rtl

        .databank 0

        ; 85/A3A6

    .endsection ProcItemDescriptionBoxInitSection


    .section CloseItemDescriptionBoxSection

      .al
      .xl

      rlCloseItemDescriptionBox ; 85/A3A6

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        phx
        lda #(`procItemDescriptionBox)<<8
        sta lR44+1
        lda #<>procItemDescriptionBox
        sta lR44
        jsl rlProcEngineFindProc
        bcc _A3D3
        lda lMapMenuRAMEntryPointer,b
        pha
        lda lMapMenuRAMEntryPointer+1,b
        pha
        jsl rlLoadMapMenuEntryPointerFromProcBody
        jsl rlCloseMapMenuFromProc
        jsl rlProcEngineFreeProc
        pla
        sta lMapMenuRAMEntryPointer+1,b
        pla
        sta lMapMenuRAMEntryPointer,b

        _A3D3
        plx
        rtl

        .databank 0

        ; 85/A3D5

    .endsection CloseItemDescriptionBoxSection


    .section ChangeItemDescriptionBoxSection

      .al
      .xl

      rlChangeItemDescriptionBox ; 85/A3D5

        .al
        .xl
        .autsiz
        .databank ?

        ; lR18 = the new description.

        phx
        lda #(`procItemDescriptionBox)<<8
        sta lR44+1
        lda #<>procItemDescriptionBox
        sta lR44
        jsl rlProcEngineFindProc
        bcc _A3F6
        lda #$4000
        sta aProcSystem.aBody7,b,x
        lda lR18
        sta aProcSystem.aBody5,b,x
        lda lR18+1
        sta aProcSystem.aBody6,b,x

        _A3F6
        plx
        rtl

        .databank 0

        ; 85/A3F8

      rlDrawItemDescription ; 85/A3F8

        .al
        .xl
        .autsiz
        .databank ?

        ; X = row and column: draws the text 8 characters to a line, two rows apart, through a buffer at $7E8BF6.

        stx wR7
        stz wR6
        phb
        php
        phk
        plb
        .databank $85
        phx
        ldx lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?

        _A40B
        ldy #$0000

        _A40E
        lda $0000,b,x
        sta wR5
        phb
        sep #$20
        lda #$7E
        pha
        plb
        .databank $7E
        rep #$20
        lda wR5
        sta $8BF6,b,y
        plb
        .databank $7E
        cmp #$0000
        bne _A42C
        lda #$FFFF
        sta wR6

        _A42C
        inc x
        inc x
        inc y
        inc y
        cpy #$0010
        bmi _A40E
        phx
        phb
        sep #$20
        lda #$7E
        pha
        plb
        .databank $7E
        rep #$20
        lda #$0000
        sta $8BF6,b,y
        plb
        .databank $7E
        lda #$7E00
        sta lR18+1
        lda #$8BF6
        sta lR18
        ldx wR7
        jsl rlDrawMapMenuTextLine
        lda wR7
        clc
        adc #$0200
        sta wR7
        plx
        lda wR6
        cmp #$0000
        beq _A40B
        plx
        plp
        plb
        .databank $7E
        rtl

        .databank 0

        ; 85/A46A

    .endsection ChangeItemDescriptionBoxSection


    .section GetCenteredTextBoxPlacementSection

      .al
      .xl

      rlGetCenteredTextBoxPlacement ; 85/B7D1

        .al
        .xl
        .autsiz
        .databank ?

        ; A = row, X = height, lR18 and lR19 = two texts: A = position and X = size of a box that holds both on one line, centred.

        and #$FF00
        sta wR7
        txa
        and #$FF00
        sta wR6
        lda lR18
        pha
        lda lR18+1
        pha
        jsl rlGetMenuTextStringLength
        lda wR10
        pha
        lda lR19
        sta lR18
        lda lR19+1
        sta lR18+1
        jsl rlGetMenuTextStringLength
        pla
        clc
        adc #$0002
        clc
        adc wR10
        pha
        and #$00FF
        tsb wR6
        pla
        sta wR0
        lda #$0020
        sec
        sbc wR0
        lsr a
        and #$00FF
        tsb wR7
        pla
        sta lR18+1
        pla
        sta lR18
        lda wR7
        ldx wR6
        rtl

        .databank 0

        ; 85/B81D

    .endsection GetCenteredTextBoxPlacementSection
