; Title screen logo helpers in localized builds (LANG != "jpn"; build.asm
; assembles this file in bank $40).
;
; The localized English title logo ("FIRE EMBLEM / Genealogy of the Holy War")
; uses different tile positions and subtitle reveal geometry than the Japanese
; logo, so rlDecompressTitleGraphics and rlStepTitleLogoGlintScroll jump here
; from fixed-size hooks in their vanilla banks.

    .section TitleLogoLocalizedSection

      .al
      .xl

      rlLocalizedTitleLogoMaskSetup

        .al
        .xl
        .autsiz
        .databank ?

        ; Clears the localized subtitle reveal mask region in the $7F7800 BG2
        ; tilemap copy using blank tile #$000B, restores tile #$2C70 at $7F7D44,
        ; and returns to rlDecompressTitleGraphics._EF0F with A = #$000B.

        lda #$000B
        sta $7F7BBA
        sta $7F7BBC
        ldx #$0000

        -
        sta $7F7D40,x
        inx
        inx
        cpx #$0180
        bcc -

        lda #$2C70
        sta $7F7D44
        lda #$000B
        jml rlDecompressTitleGraphics._EF0F

      rlLocalizedStepTitleLogoGlintScroll

        .al
        .xl
        .autsiz
        .databank ?

        ; Steps the BG3 title logo glint scroll with a vertical offset bump at
        ; HOFS == $0044 to align with the localized logo layout.

        lda wBufferBG3HOFS
        sec
        sbc #$000C
        cmp #$0044
        bne +

          lda #$0407
          sta wBufferBG3VOFS
          lda #$003C

        +
        and #$01FF
        sta wBufferBG3HOFS
        cmp #$0100
        bne +

          sep #$20
          lda #$00
          sta bBufferTS
          sta bBufferCGADSUB
          sta aTitleTimelineSlots.bActive,x
          rep #$20

        +
        rtl

    .endsection TitleLogoLocalizedSection
