; Helpers the event script commands (engine/events/commands/) use, placed
; in other banks: BG modes and layers, map menu uploads, the world map
; dialogue slot, the simple map menu frame.



    .section EventNoOp80B63FSection

      .al
      .xl

      rlEventNoOp80B63F ; 80/B63F

        .al
        .xl
        .autsiz
        .databank ?

        ; No-op stub (rtl) called from event proc

        rtl

        .databank 0

        ; 80/B640

      rsEventUnusedStub80B640 ; 80/B640

        ; Unreferenced: a lone rts.

        rts

    .endsection EventNoOp80B63FSection


    .section SetMapBGModeAndLayerPositionsSection

      .al
      .xl

      rlSetMapBGModeAndLayerPositions ; 80/C32C

        .al
        .autsiz
        .databank ?

        ; Sets BGMODE $09 and calls rlSetLayerPositionsAndSizes

        php
        sep #$20
        lda #$09
        sta bBufferBGMODE
        rep #$20

        lda #0
        sta wR1
        sta wR2
        lda #$8000 >> 1
        sta wR3
        sta wR4
        lda #$C000 >> 1
        sta wR5
        lda #$A000 >> 1
        sta wR6
        lda #$A800 >> 1
        sta wR7
        lda #$B000 >> 1
        sta wR8
        jsl rlSetLayerPositionsAndSizes
        plp
        rtl

        .databank 0

    .endsection SetMapBGModeAndLayerPositionsSection


    .section SetMode3LayerPositionsSection

      .al
      .xl

      rlSetMode3LayerPositions ; 80/C35D

        .al
        .autsiz
        .databank ?

        ; Sets BGMODE $03, BG1SC/BG2SC 0, and calls rlSetLayerPositionsAndSizes

        php
        sep #$20
        lda #3
        sta BGMODE,b
        sta bBufferBGMODE
        lda #0
        sta BG1SC,b
        sta bBufferBG1SC
        sta BG2SC,b
        sta bBufferBG2SC
        rep #$20

        lda #$2000 >> 1
        sta wR1
        sta wR2
        lda #$0000 >> 1
        sta wR3
        sta wR4
        lda #$0000 >> 1
        sta wR5
        lda #$E000 >> 1
        sta wR6
        sta wR7
        lda #$0000 >> 1
        sta wR8
        jsl rlSetLayerPositionsAndSizes
        plp
        rtl

        .databank 0

        ; 80/C39A

    .endsection SetMode3LayerPositionsSection


    .section RunMapMenuUploadIfEnabledSection

      .al
      .xl

      rlRunMapMenuUploadIfEnabled ; 85/8728

        .al
        .autsiz
        .databank ?

        ; Uploads dirty map menu rows if needed and runs rlMapMenuVBlankUpload when bMapMenuFlags allows

        phb
        php
        phk
        plb
        lda bMapMenuFlags,b
        bit #$0080
        beq _End

          bit #$0020
          bne _End

            lda wChapterFlags,b
            bit #$0001
            beq +

              jsr rsUploadDirtyMapMenuRows
              lda #$0001
              trb wChapterFlags,b

            +
            jsl rlMapMenuVBlankUpload

        _End
        plp
        plb
        rtl

        .databank 0

        ; 85/8751

    .endsection RunMapMenuUploadIfEnabledSection


    .section UploadDirtyMapMenuRowsSection

      .al
      .xl

      rsUploadDirtyMapMenuRows ; 85/8D18

        .al
        .xl
        .autsiz
        .databank ?

        ; DMAs dirty map menu tilemap rows (wMapMenuDirtyTop..Bottom) to VRAM $5400

        phb
        php
        phk
        plb
        .databank $85
        lda wMapMenuDirtyTop,b
        cmp wMapMenuDirtyBottom,b
        bcs _8D5F
        lda wMapMenuDirtyTop,b
        cmp #$0020
        bcs _8D5F
        lda wMapMenuDirtyBottom,b
        cmp #$0020
        bcs _8D5F
        lda #$7E7B
        sta lR18+1
        lda wMapMenuDirtyTop,b
        xba
        lsr a
        lsr a
        pha
        clc
        adc #$7B88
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
        adc #$5400
        sta wR1
        jsl rlDMAByPointer

        _8D5F
        plp
        plb
        .databank ?
        rts

        .databank 0

        ; 85/8D62

    .endsection UploadDirtyMapMenuRowsSection


    .section InitWorldMapDialogueSlotSection

      .al
      .xl

      rlInitWorldMapDialogueSlot ; 8B/91F6

        .al
        .autsiz
        .databank ?

        ; Initializes aDialogue slot for BG3 overlay / world-map dialogue at VRAM $9000

        lda #DialogueStatusPreventASpeedUp
        tsb aDialogue.wStatus,b

        lda #3
        sta aDialogue.wTextSpeed,b
        lda #2
        sta aDialogue.wTextSound,b

        lda wCurrentChapter,b
        cmp #-1
        bne +

          lda #4
          sta aDialogue.wSlowScrollRate,b
          lda #6
          sta aDialogue.wTextSpeed,b
          lda #0
          sta aDialogue.wTextSound,b

        +
        lda #2
        sta aDialogue.wMode,b
        lda #(4 << 8 | 30)
        sta aDialogue._Slot[0].wDisplayArea,b,x
        lda #$9000 >> 1
        sta aDialogue._Slot[0].wVRAMAddress,b,x
        lda #(`aBG3TilemapBuffer)<<8
        sta aDialogue._Slot[0].lBGBufferPosition+1,b,x
        lda #<>aBG3TilemapBuffer
        sta aDialogue._Slot[0].lBGBufferPosition,b,x

        ; Is this supposed to be X indexed?
        lda #TilemapEntry($100, 0, true, false, false)
        sta aDialogue.wBaseTile,b,x
        lda #$1604
        sta wR1

        sep #$20
        lda #0
        sta wR0+1
        xba
        lda wR1
        sta wR0
        lda wR1+1
        xba
        rep #$20

        lsr a
        lsr a
        clc
        adc wR0
        sta wR0

        ldx aDialogue.wSlotOffset,b
        lda #(`aBG3TilemapBuffer)<<8
        sta aDialogue._Slot[0].lBGBufferPosition+1,b,x
        lda #<>aBG3TilemapBuffer
        clc
        adc wR0
        sta aDialogue._Slot[0].lBGBufferPosition,b,x
        rtl

        .databank 0

      rlWorldMapDialogueHDMA ; 8B/9275

        .al
        .autsiz
        .databank ?

        ; Builds HDMA table for BG3 overlay / world-map dialogue

        php
        lda #$7E00
        sta $24+1
        ldy #$FF00

        lda aDialogue.wFreeHDMATable,b
        and #$0001
        bne +

        ldy #$FF80
        
        +
        sty $24

        ldy #0
        lda $18D4,b
        sec
        sbc #$8388
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        pha

        asl a
        asl a
        asl a
        cmp #$007F
        bcc +
        beq +

        pha
        lda $87
        sta $00
        lda $89
        sta $02
        lda #$007F
        jsl rlDialogueWriteHDMADataEntry
        pla
        sec
        sbc #$007F
        
        +
        pha
        lda $87
        sta $00
        lda $89
        sta $02
        pla
        jsl rlDialogueWriteHDMADataEntry
        jsl rlDialogueGetSlot1BoxPixelHeight
        sta $27
        sec
        sbc #$0010
        cmp $18E1,b
        bcs _9352

        sta $2D
        lda #$0100
        clc
        adc #0
        sta $00

        lda $27
        tax
        lda $18E1,b
        sec
        sbc $2D
        jsl rlDivideWR13ByWR14
        txa
        beq _9352

        sta $2A
        clc
        adc #0
        sta $02
        lda $27
        sec
        sbc $2A
        jsl rlDialogueWriteHDMADataEntry
        lda $2A
        cmp #$0010
        bcc +

        lda #$0100
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc #0
        sta $02

        lda $2A
        and #$FFF0
        jsl rlDialogueWriteHDMADataEntry

        +
        lda $2A
        and #$000F
        sta $2A
        beq _9366
        
        -
        lda #$0100
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc #0
        sta $02
        lda #1
        jsl rlDialogueWriteHDMADataEntry
        dec $2A
        bne -
        bra _9366
        
        _9352
        lda #$0100
        clc
        adc #0
        sta $00
        lda #0
        sta $02
        lda $27
        jsl rlDialogueWriteHDMADataEntry
        
        _9366
        pla
        clc
        adc $18DC,b
        sta $00

        lda aDialogue.wStatus,b
        bit #$1000
        bne +

        jml rlWorldMapDialogueHDMA._942F
        
        +
        lda $18ED,b
        sec
        sbc #$8388
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        sec
        sbc $00
        asl a
        asl a
        asl a
        pha
        lda $87
        sta $00
        lda $89
        sta $02
        pla
        jsl rlDialogueWriteHDMADataEntry
        jsl rlDialogueGetSlot2BoxPixelHeight
        sta $27
        sec
        sbc #$0010
        cmp $18FA,b
        bcs _941D

        sta $2D
        lda $87
        clc
        adc #0
        sta $00
        lda $27
        tax
        lda $18FA,b
        sec
        sbc $2D
        jsl rlDivideWR13ByWR14
        txa
        beq _941D

        sta $2A
        clc
        adc $89
        sta $02
        lda $27
        sec
        sbc $2A
        jsl rlDialogueWriteHDMADataEntry

        lda $2A
        cmp #$0010
        bcc +

        lda $87
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc $89
        sta $02
        lda $2A
        and #$FFF0
        jsl rlDialogueWriteHDMADataEntry
        
        +
        lda $2A
        and #$000F
        sta $2A
        beq _942F
        
        -
        lda $87
        clc
        adc #0
        sta $00
        lda $2A
        sec
        sbc $27
        clc
        adc $89
        sta $02
        lda #1
        jsl rlDialogueWriteHDMADataEntry
        dec $2A
        bne -
        bra _942F
        
        _941D
        lda $87
        clc
        adc #0
        sta $00
        lda $89
        sta $02
        lda $27
        jsl rlDialogueWriteHDMADataEntry
        
        _942F
        lda #1
        pha
        lda #$0100
        sta $00
        lda #0
        sta $02
        pla
        jsl rlDialogueWriteHDMADataEntry
        lda #0
        sta [$24],y
        plp
        rtl

        .databank 0

        ; 8B/9449

    .endsection InitWorldMapDialogueSlotSection


    .section FillAndUploadBG3TilemapSection

      .al
      .xl

      rlFillAndUploadBG3Tilemap ; 91/A7BC

        .al
        .autsiz
        .databank ?

        ; Fills aBG3TilemapBuffer with A, DMAs to VRAM $B000, and disables map menu uploads

        ; A = fill value

        php
        ldx #$07FE

          -
          sta aBG3TilemapBuffer,x
          dec x
          dec x
          bpl -

        jsl rlDMAByStruct

          .structDMAToVRAM aBG3TilemapBuffer, $0800, $80, $B000

        nop
        nop
        nop
        nop
        jsl rlDisableMapMenuUploads
        plp
        rtl

        .databank 0

    .endsection FillAndUploadBG3TilemapSection


    .section EnableMapMenuLayerFlagsSection

      .al
      .xl

      rlEnableMapMenuLayerFlags ; 91/A7DF

        .al
        .xl
        .autsiz
        .databank ?

        ; Sets $0084 in bMapMenuFlags

        php
        rep #$30
        lda #$0084
        tsb bMapMenuFlags,b
        plp
        rtl

        .databank 0

        ; 91/A7EA

    .endsection EnableMapMenuLayerFlagsSection


    .section Unreferenced91A7EASection

      .al
      .xl

      rlFreeNonDemoEventProcs ; 91/A7EA

        ; Found by tools/sweep.py: nothing in the build reaches this.
        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced; frees all procs except $8865 and resets wEventProcBanks

        ldx #$001E

        _A7ED
        lda aProcSystem.aHeaderTypeOffset,b,x
        cmp #$8865
        beq _A808
        lda #$FFFF
        sta wEventProcBanks,b,x
        lda aProcSystem.aHeaderTypeOffset,b,x
        beq _A808
        phx
        txa
        lsr a
        jsl rlProcEngineFreeProcByIndex
        plx

        _A808
        dec x
        dec x
        bpl _A7ED
        rtl

        .databank 0

        ; 91/A80D

    .endsection Unreferenced91A7EASection


    .section InitEventSimpleMapMenuFrameSection

      .al
      .xl

      rlInitEventSimpleMapMenuFrame ; 91/A9BB

        .al
        .autsiz
        .databank ?

        ; Loads map menu data, clears map menu tiles, and draws aEventSimpleMapMenuFrameTiles

        jsl rlLoadMapMenuData

        lda #$2000
        sta aCurrentTilemapInfo.wBaseTile,b
        lda #$00FF
        sta wMapMenuTransparentTile,b
        lda #$20FF
        sta wMapMenuClearTile,b
        jsl rlClearMapMenuTiles

        lda #(`aEventSimpleMapMenuFrameTiles)<<8
        sta lR18+1
        lda #<>aEventSimpleMapMenuFrameTiles
        sta lR18
        jsl rlDrawMapMenuSimpleFrame
        rtl

        .databank 0

      aEventSimpleMapMenuFrameTiles ; 91/A9E4

        .word $6106
        .word $2107
        .word $2106
        .word $6108
        .word $2108
        .word $E106
        .word $A107

        .word $A106

      rlDrawFiveDigitNumberInWR4 ; 91/A9F4

        .al
        .xl
        .autsiz
        .databank ?

        ; Unreferenced; draws A as five digits with lR19 pointing at wR4

        ; Unreferenced: draws the number in A as five digits (rsSplitNumberIntoFiveDigits,
        ; rsDrawFiveDigitNumber) with lR19 pointing at wR4.

        sta wR3
        lda lR19
        pha
        lda lR19+1
        pha
        lda #(`wR4)<<8
        sta lR19+1
        lda #<>wR4
        sta lR19
        lda wR3
        jsr rsSplitNumberIntoFiveDigits
        jsr rsDrawFiveDigitNumber
        pla
        sta lR19+1
        pla
        sta lR19
        rtl

        .databank 0

        ; 91/AA15

    .endsection InitEventSimpleMapMenuFrameSection
