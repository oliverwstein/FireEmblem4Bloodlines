; Map menu effects (see core.asm): the text colours and window palette, the
; window gradient (HDMA on COLDATA), and the opening animation that widens a
; window. procMapTextBox (text_boxes.asm) sits at the end of the last opening
; style's section.


    .section SetMapMenuTextColorsSection

      .al
      .xl

      rlSetMapMenuTextColors ; 85/9B2A

        .al
        .xl
        .autsiz
        .databank ?

        ; Saves BG colours 5-7 (in $7FEB0A) and sets aMapMenuTextColors.

        phx
        ldx #$0004

        _9B2E
        lda $010A,b,x
        sta $7FEB0A,x
        lda aMapMenuTextColors,x
        sta $010A,b,x
        dec x
        dec x
        bpl _9B2E
        plx
        rtl

        .databank 0

        ; 85/9B42

    .endsection SetMapMenuTextColorsSection


    .section MapMenuTextColorsSection

      .al
      .xl

      aMapMenuTextColors ; 85/9B42

        ; Read by rlSetMapMenuTextColors.

        .word $39AA, $7BDA, $0C21

        ; 85/9B48

    .endsection MapMenuTextColorsSection


    .section RestoreMapMenuTextColorsSection

      .al
      .xl

      rlRestoreMapMenuTextColors ; 85/9B48

        .al
        .xl
        .autsiz
        .databank ?

        phx
        ldx #$0004

        _9B4C
        lda $7FEB0A,x
        sta $010A,b,x
        dec x
        dec x
        bpl _9B4C
        plx
        rtl

        .databank 0

        ; 85/9B59

    .endsection RestoreMapMenuTextColorsSection


    .section LoadWindowPaletteColorsSection

      .al
      .xl

      rlLoadWindowPaletteColors ; 85/9BBD

        .al
        .xl
        .autsiz
        .databank ?

        ; Copies colours 8-15 of aWindowPalette into BG palette 0.

        phx
        ldx #$0010

        _9BC1
        lda aWindowPalette,x
        sta aBGPaletteBuffer,b,x
        inc x
        inc x
        cpx #$0020
        bmi _9BC1
        plx
        rtl

        .databank 0

        ; 85/9BD1

    .endsection LoadWindowPaletteColorsSection


    .section MapMenuGradientHDMAInfoSection

      .al
      .xl

      aMapMenuGradientHDMAInfo .dstruct structHDMAIndirectEntryInfo, rlMapMenuGradientHDMAInit, rlMapMenuGradientHDMACycle, aMapMenuGradientHDMACode, wDialogueBoxHDMAYPixelPosition, PPU_REG_BASE + $32, $40, `aMapMenuGradientNone ; 85/9D88

    .endsection MapMenuGradientHDMAInfoSection


    .section MapMenuGradientHDMAInitSection

      .al
      .xl

      rlMapMenuGradientHDMAInit ; 85/9D94

        .al
        .xl
        .autsiz
        .databank ?

        ; Subtracts the fixed colour from BG2 and builds a COLDATA table in wDialogueBoxHDMA: wR43 = first line and height, wR42 = steps and shape.

        sep #$20
        lda #$00
        sta bBufferCGWSEL
        lda #$82
        sta bBufferCGADSUB
        rep #$20
        lda wR43
        xba
        and #$00FF
        sta wR7
        lda wR43
        and #$00FF
        sta wR5
        lda wR42
        xba
        and #$00FF
        sta wR6
        lda wR42
        and #$00FF
        sta wR4
        phx
        ldx #$0000
        jsr rsMapMenuGradientSkipLines
        jsr rsMapMenuGradientBuild
        plx
        rtl

        .databank 0

        ; 85/9DCA

      rlMapMenuGradientHDMACycle ; 85/9DCA

        .al
        .xl
        .autsiz
        .databank ?

        rtl

        .databank 0

        ; 85/9DCB


      aMapMenuGradientHDMACode ; 85/9DCB

        HDMA_HALT

    .endsection MapMenuGradientHDMAInitSection


    .section MapMenuGradientSkipLinesSection

      .al
      .xl

      rsMapMenuGradientSkipLines ; 85/9DCD

        .al
        .xl
        .autsiz
        .databank ?

        lda wR7
        beq _9E06
        cmp #$0080
        bmi _9DF2
        lda wR7
        sec
        sbc #$007F
        sta wR7
        sep #$20
        lda #$7F
        sta wDialogueBoxHDMAYPixelPosition,x
        rep #$20
        inc x
        lda #<>aMapMenuGradientNone
        sta wDialogueBoxHDMAYPixelPosition,x
        inc x
        inc x

        _9DF2
        sep #$20
        lda wR7
        sta wDialogueBoxHDMAYPixelPosition,x
        rep #$20
        inc x
        lda #<>aMapMenuGradientNone
        sta wDialogueBoxHDMAYPixelPosition,x
        inc x
        inc x

        _9E06
        rts

        .databank 0

        ; 85/9E07


      aMapMenuGradientNone ; 85/9E07

        .byte $E0

    .endsection MapMenuGradientSkipLinesSection


    .section MapMenuGradientBuildSection

      .al
      .xl

      rsMapMenuGradientBuild ; 85/9E08

        .al
        .xl
        .autsiz
        .databank ?

        lda wR5
        sta wR13
        lda wR4
        and #$00FF
        sta wR14
        jsl rlUnsignedDivide16By8
        lda wR13
        sta wR3
        jsr rsMapMenuGradientChooseShape
        rts

        .databank 0

        ; 85/9E1F

      rsMapMenuGradientChooseShape ; 85/9E1F

        .al
        .xl
        .autsiz
        .databank ?

        ldy #$0000
        lda wR6
        cmp #$0003
        beq _9E58
        cmp #$0002
        beq _9E41
        cmp #$0001
        beq _9E3A
        jsr rsWriteMapMenuGradientTop
        jsr rsTerminateMapMenuGradientHDMA
        rts


        _9E3A
        jsr rsWriteMapMenuGradientMiddle
        jsr rsTerminateMapMenuGradientHDMA
        rts


        _9E41
        lda wR3
        lsr a
        sta wR3
        lda wR4
        sta wR0
        jsr rsWriteMapMenuGradientMiddle
        lda wR0
        sta wR4
        jsr rsWriteMapMenuGradientTop
        jsr rsTerminateMapMenuGradientHDMA
        rts


        _9E58
        jsr rsWriteMapMenuGradientBottom
        jsr rsTerminateMapMenuGradientHDMA
        rts

        .databank 0

        ; 85/9E5F

      rsWriteMapMenuGradientTop ; 85/9E5F

        .al
        .xl
        .autsiz
        .databank ?

        ldy #$0000
        stz wR2
        stz wR1

        _9E66
        jsr rsStepMapMenuGradientScanlineHeight
        jsr rsWriteMapMenuGradientScanlineCount
        lda <>aMapMenuGradientSteps,b,y
        sta wDialogueBoxHDMAYPixelPosition,x
        inc x
        inc x
        dec wR4
        beq _9E7D
        inc y
        inc y
        bra _9E66


        _9E7D
        rts

        .databank 0

        ; 85/9E7E

      rsWriteMapMenuGradientMiddle ; 85/9E7E

        .al
        .xl
        .autsiz
        .databank ?

        stz wR2
        stz wR1
        lda #$0014
        sec
        sbc wR4
        asl a
        tay

        _9E8A
        jsr rsStepMapMenuGradientScanlineHeight
        jsr rsWriteMapMenuGradientScanlineCount
        lda <>aMapMenuGradientSteps+$40,b,y
        sta wDialogueBoxHDMAYPixelPosition,x
        inc x
        inc x
        dec wR4
        beq _9EA1
        inc y
        inc y
        bra _9E8A


        _9EA1
        rts

        .databank 0

        ; 85/9EA2

      rsWriteMapMenuGradientBottom ; 85/9EA2

        .al
        .xl
        .autsiz
        .databank ?

        stz wR2
        stz wR1
        lda wR4
        lsr a
        sta wR0
        lda #$000A
        sec
        sbc wR0
        asl a
        tay

        _9EB3
        jsr rsStepMapMenuGradientScanlineHeight
        jsr rsWriteMapMenuGradientScanlineCount
        lda <>aMapMenuGradientSteps+$68,b,y
        sta wDialogueBoxHDMAYPixelPosition,x
        inc x
        inc x
        dec wR4
        beq _9ECA
        inc y
        inc y
        bra _9EB3


        _9ECA
        rts

        .databank 0

        ; 85/9ECB

      rsTerminateMapMenuGradientHDMA ; 85/9ECB

        .al
        .xl
        .autsiz
        .databank ?

        sep #$20
        lda #$01
        sta wDialogueBoxHDMAYPixelPosition,x
        rep #$20
        inc x
        lda #<>aMapMenuGradientColors
        sta wDialogueBoxHDMAYPixelPosition,x
        inc x
        inc x
        lda #$0000
        sta wDialogueBoxHDMAYPixelPosition,x
        rts

        .databank 0

        ; 85/9EE7


      aMapMenuGradientSteps ; 85/9EE7

        .word <>aMapMenuGradientColors, <>aMapMenuGradientColors+1, <>aMapMenuGradientColors+2, <>aMapMenuGradientColors+3, <>aMapMenuGradientColors+4, <>aMapMenuGradientColors+5, <>aMapMenuGradientColors+6, <>aMapMenuGradientColors+7
        .word <>aMapMenuGradientColors+8, <>aMapMenuGradientColors+9, <>aMapMenuGradientColors+10, <>aMapMenuGradientColors+11, <>aMapMenuGradientColors+12, <>aMapMenuGradientColors+13, <>aMapMenuGradientColors+14, <>aMapMenuGradientColors+15
        .word <>aMapMenuGradientColors+16, <>aMapMenuGradientColors+17, <>aMapMenuGradientColors+18, <>aMapMenuGradientColors+19, <>aMapMenuGradientColors+20, <>aMapMenuGradientColors+21, <>aMapMenuGradientColors+22, <>aMapMenuGradientColors+23
        .word <>aMapMenuGradientColors+24, <>aMapMenuGradientColors+25, <>aMapMenuGradientColors+26, <>aMapMenuGradientColors+27, <>aMapMenuGradientColors+28, <>aMapMenuGradientColors+29, <>aMapMenuGradientColors+30, <>aMapMenuGradientColors+31
        .word <>aMapMenuGradientColors+19, <>aMapMenuGradientColors+18, <>aMapMenuGradientColors+17, <>aMapMenuGradientColors+16, <>aMapMenuGradientColors+15, <>aMapMenuGradientColors+14, <>aMapMenuGradientColors+13, <>aMapMenuGradientColors+12
        .word <>aMapMenuGradientColors+11, <>aMapMenuGradientColors+10, <>aMapMenuGradientColors+9, <>aMapMenuGradientColors+8, <>aMapMenuGradientColors+7, <>aMapMenuGradientColors+6, <>aMapMenuGradientColors+5, <>aMapMenuGradientColors+4
        .word <>aMapMenuGradientColors+3, <>aMapMenuGradientColors+2, <>aMapMenuGradientColors+1, <>aMapMenuGradientColors, <>aMapMenuGradientColors+19, <>aMapMenuGradientColors+16, <>aMapMenuGradientColors+13, <>aMapMenuGradientColors+10
        .word <>aMapMenuGradientColors+7, <>aMapMenuGradientColors+5, <>aMapMenuGradientColors+3, <>aMapMenuGradientColors+2, <>aMapMenuGradientColors+1, <>aMapMenuGradientColors, <>aMapMenuGradientColors, <>aMapMenuGradientColors+1
        .word <>aMapMenuGradientColors+2, <>aMapMenuGradientColors+3, <>aMapMenuGradientColors+5, <>aMapMenuGradientColors+7, <>aMapMenuGradientColors+10, <>aMapMenuGradientColors+13, <>aMapMenuGradientColors+16, <>aMapMenuGradientColors+19

      aMapMenuGradientColors ; 85/9F77

        .byte $E0, $E1, $E2, $E3, $E4, $E5, $E6, $E7, $E8, $E9, $EA, $EB, $EC, $ED, $EE, $EF
        .byte $F0, $F1, $F2, $F3, $F4, $F5, $F6, $F7, $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF

    .endsection MapMenuGradientBuildSection


    .section WriteMapMenuGradientScanlineCountSection

      .al
      .xl

      rsWriteMapMenuGradientScanlineCount ; 85/9F97

        .al
        .xl
        .autsiz
        .databank ?

        sep #$20
        lda wR3
        sta wDialogueBoxHDMAYPixelPosition,x
        rep #$20
        inc x
        rts

        .databank 0

        ; 85/9FA3

      rsStepMapMenuGradientScanlineHeight ; 85/9FA3

        .al
        .xl
        .autsiz
        .databank ?

        lda wR1
        beq _9FAB
        dec wR3
        stz wR1

        _9FAB
        lda wR2
        clc
        adc wR10
        sta wR2
        cmp #$000A
        bmi _9FC4
        sec
        sbc #$000A
        sta wR2
        inc wR3
        lda #$FFFF
        sta wR1

        _9FC4
        rts

        .databank 0

        ; 85/9FC5

    .endsection WriteMapMenuGradientScanlineCountSection


    .section StartMapMenuGradientSection

      .al
      .xl

      rlStartMapMenuGradient ; 85/9FCD

        .al
        .xl
        .autsiz
        .databank ?

        ; wR42/wR43 as rlMapMenuGradientHDMAInit: replaces HDMA entry 0 with the gradient.

        jsl rlFreeHDMAEntry0
        lda #$0000
        sta wR40
        lda #(`aMapMenuGradientHDMAInfo)<<8
        sta lR44+1
        lda #<>aMapMenuGradientHDMAInfo
        sta lR44
        jsl rlHDMAEngineCreateEntryByIndex
        rtl

        .databank 0

        ; 85/9FE5

      rlFreeHDMAEntryByIndex2 ; 85/9FE5

        .al
        .xl
        .autsiz
        .databank ?

        ; The same as rlFreeHDMAEntryByIndex. Nothing in the build reaches this.

        jsl rlHDMAEngineFreeEntryByIndex
        rtl

        .databank 0

        ; 85/9FEA

    .endsection StartMapMenuGradientSection


    .section BeginMapMenuOpeningSection

      .al
      .xl

      rlBeginMapMenuOpening ; 85/9FEA

        .al
        .xl
        .autsiz
        .databank ?

        ; A = style: 0 widens from the right edge, 1 and 2 from the left; the window starts 4 tiles wide.

        pha
        lda #$0000
        sta @l $001057,x
        pla
        asl a
        phx
        tax
        jsr (aMapMenuOpeningStyles,x)
        plx
        rtl

        .databank 0

        ; 85/9FFB

    .endsection BeginMapMenuOpeningSection


    .section MapMenuOpeningStylesSection

      .al
      .xl

      aMapMenuOpeningStyles ; 85/9FFB

        ; Jump table of rlBeginMapMenuOpening. (tools/sweep.py had started a routine at
        ; $85/A004, three bytes into this table.)
        .word <>rsBeginMapMenuOpeningFromRight
        .word <>rsBeginMapMenuOpeningFromLeft
        .word <>rsBeginMapMenuOpeningStyle2
        .word <>rsBeginMapMenuOpeningNone
        .word <>rsBeginMapMenuOpeningNone
        .word <>rsBeginMapMenuOpeningNone

      rsBeginMapMenuOpeningFromRight ; 85/A007

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetMapMenuTilemapArea
        sta wR0
        and #$FF00
        ora #$0004
        jsl rlSetMapMenuTilemapArea
        lda wR0
        and #$00FF
        sec
        sbc #$0004
        sta wR0
        jsl rlGetMapMenuPosition
        clc
        adc wR0
        jsl rlSetMapMenuPosition
        rts

        .databank 0

        ; 85/A02E

    .endsection MapMenuOpeningStylesSection


    .section BeginMapMenuOpeningFromLeftSection

      .al
      .xl

      rsBeginMapMenuOpeningFromLeft ; 85/A02E

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetMapMenuTilemapArea
        and #$FF00
        ora #$0004
        jsl rlSetMapMenuTilemapArea
        rts

        .databank 0

        ; 85/A03D

    .endsection BeginMapMenuOpeningFromLeftSection


    .section BeginMapMenuOpeningStyle2Section

      .al
      .xl

      rsBeginMapMenuOpeningStyle2 ; 85/A03D

        .al
        .xl
        .autsiz
        .databank ?

        bra rsBeginMapMenuOpeningFromLeft

        .databank 0

        ; 85/A03F

      rsBeginMapMenuOpeningUnused ; 85/A03F

        .al
        .xl
        .autsiz
        .databank ?

        ; An rts nothing reaches, between two opening styles.

        rts

        .databank 0

        ; 85/A040

    .endsection BeginMapMenuOpeningStyle2Section


    .section BeginMapMenuOpeningNoneSection

      .al
      .xl

      rsBeginMapMenuOpeningNone ; 85/A040

        .al
        .xl
        .autsiz
        .databank ?

        rts

        .databank 0

        ; 85/A041

    .endsection BeginMapMenuOpeningNoneSection


    .section StepMapMenuOpeningSection

      .al
      .xl

      rlStepMapMenuOpening ; 85/A041

        .al
        .xl
        .autsiz
        .databank ?

        ; A = full width and height, Y = steps and style: widens the window one step (aBody4 counts). Carry set (and A = full size) once done.

        phx
        sta wR7
        tya
        and #$00FF
        sta wR5
        tya
        xba
        and #$00FF
        sta wR6
        lda wR5
        cmp aProcSystem.aBody4,b,x
        bmi _A074
        lda aProcSystem.aBody4,b,x
        sta wR3
        lda wR6
        asl a
        phx
        tax
        jsr (aMapMenuOpeningStepStyles,x)
        plx
        inc aProcSystem.aBody4,b,x
        lda wR4
        pha
        jsl rlSetMapMenuTilemapArea
        pla
        plx
        clc
        rtl


        _A074
        plx
        lda wR7
        sec
        rtl

        .databank 0

        ; 85/A079

    .endsection StepMapMenuOpeningSection


    .section MapMenuOpeningStepStylesSection

      .al
      .xl

      aMapMenuOpeningStepStyles ; 85/A079

        .word <>rsStepMapMenuOpeningFromRight, <>rsGetMapMenuOpeningWidth, <>rsStepMapMenuOpeningFromLeft
        .word <>rsGetMapMenuClosingWidth, <>rsStepMapMenuClosingFromRight, <>rsStepMapMenuOpeningNone

      rsStepMapMenuOpeningFromRight ; 85/A085

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetMapMenuTilemapArea
        sta wR0
        jsr rsGetMapMenuOpeningWidth
        lda wR4
        sec
        sbc wR0
        sta wR0
        jsl rlGetMapMenuPosition
        sec
        sbc wR0
        jsl rlSetMapMenuPosition
        rts

        .databank 0

    .endsection MapMenuOpeningStepStylesSection


    .section GetMapMenuOpeningWidthSection

      .al
      .xl

      rsGetMapMenuOpeningWidth ; 85/A0A1

        .al
        .xl
        .autsiz
        .databank ?

        lda wR7
        and #$00FF
        sec
        sbc #$0004
        sta wR10
        lda wR3
        sta wR11
        jsl rlUnsignedMultiply16By16
        lda wR12
        sta wR13
        lda wR5
        sta wR14
        jsl rlUnsignedDivide16By8
        lda wR7
        and #$FF00
        ora wR13
        clc
        adc #$0004
        sta wR4
        rts

        .databank 0

        ; 85/A0CE

    .endsection GetMapMenuOpeningWidthSection


    .section StepMapMenuOpeningFromLeftSection

      .al
      .xl

      rsStepMapMenuOpeningFromLeft ; 85/A0CE

        .al
        .xl
        .autsiz
        .databank ?

        bra rsGetMapMenuOpeningWidth

        .databank 0

        ; 85/A0D0

    .endsection StepMapMenuOpeningFromLeftSection


    .section GetMapMenuClosingWidthSection

      .al
      .xl

      rsGetMapMenuClosingWidth ; 85/A0D0

        .al
        .xl
        .autsiz
        .databank ?

        lda wR5
        sec
        sbc wR3
        sta wR3
        bra rsGetMapMenuOpeningWidth

        .databank 0

        ; 85/A0D9

      rsStepMapMenuClosingFromRight ; 85/A0D9

        .al
        .xl
        .autsiz
        .databank ?

        jsl rlGetMapMenuTilemapArea
        sta wR0
        jsr rsGetMapMenuClosingWidth
        lda wR0
        sec
        sbc wR4
        sta wR0
        jsl rlGetMapMenuPosition
        clc
        adc wR0
        jsl rlSetMapMenuPosition
        rts

        .databank 0

        ; 85/A0F5

    .endsection GetMapMenuClosingWidthSection


    .section StepMapMenuOpeningNoneSection

      .al
      .xl

      rsStepMapMenuOpeningNone ; 85/A0F5

        .al
        .xl
        .autsiz
        .databank ?

        rts

        .databank 0

      aMapTextBoxTilemapData ; 85/A0F6

        .structMapMenuTilemapData 32, 4, aBG3TilemapBuffer, 0, $7FCE4A

      aMapTextBoxData ; 85/A0FF

        .long 0, 0, aMapTextBoxTilemapData
        .byte 0, 1, 1

      procMapTextBox ; 85/A10B

        .structProcInfo "PW", rlProcMapTextBoxInit, rlProcMapTextBoxDraw, aProcDialogueBoxCode
        .long aMapTextBoxData
        .byte 0

    .endsection StepMapMenuOpeningNoneSection
