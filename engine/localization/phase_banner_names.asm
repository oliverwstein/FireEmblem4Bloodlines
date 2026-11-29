; The phase banner's army name in localized builds (LANG != "jpn"; build.asm
; assembles this file only there, in bank $40).
;
; rlProcPhaseBannerDrawText (phase_banner.asm) draws the active army's name
; and then aPhaseBannerPhaseText, "　ＰＨＡＳＥ", full-width capitals in the
; vanilla menu font, centring the pair by their length in characters. A
; localized build's faction names are proportional strips (VWF descriptors),
; a smaller face than PHASE beside them, so the banner takes its name from a
; table of its own instead: each faction name as full-width capitals
; ("ＣＨＡＬＰＨＹ"), which the vanilla drawer centres and draws as it draws
; PHASE. build.py writes the table (text/menutext/FactionBannerNames.asm,
; FactionBannerNamesSection, also in bank $40) from the language's
; text/menutext/FactionNames.asm.

    .section PhaseBannerNamesSection

      .al
      .xl

      rlGetFactionSlotBannerNamePointer

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlProcPhaseBannerDrawText's jsl rlGetFactionSlotNamePointer.
        ; Input: A = FactionSlot.
        ; Output: lRoutineVariable = the army's banner name. A name the table
        ; doesn't list (strFactionNameNone, strFactionNameNPC: vanilla
        ; strings) is returned as rlGetFactionSlotNamePointer gives it.

        jsl rlGetFactionSlotNamePointer
        php
        rep #$30
        phx

        lda lRoutineVariable+2,b
        and #$00FF
        cmp #`aFactionNames
        bne _Done

        ldx #0

        -
        cpx #aFactionBannerNamePairsEnd - aFactionBannerNamePairs
        bcs _Done

          lda lRoutineVariable,b
          cmp @l aFactionBannerNamePairs,x
          beq _Found

          inx
          inx
          inx
          inx
          bra -

        _Found
        lda @l aFactionBannerNamePairs+2,x
        sta lRoutineVariable,b
        sep #$20
        lda #`aFactionBannerNamePairs
        sta lRoutineVariable+2,b

        _Done
        rep #$30
        plx
        plp
        rtl

    .endsection PhaseBannerNamesSection
