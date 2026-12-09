; Column headings drawn as text in localized builds (LANG != "jpn"; build.asm
; assembles this file only there, in bank $40).
;
; Some screens draw their headings as label art: rlDrawBG3TileRun puts a run of
; g2bppMenuLabels tiles (N tiles from wR2, and the N tiles 16 below them) on
; BG3. A heading in kanji can't take English, so at those calls a localized
; build jsl's here instead (same size). The screen's table lists the runs that
; are headings by their first tile; such a run is drawn as a fixed menu string
; (text/menutext/strings/, the English in locales/<lang>/) in a menu text slot
; (tools/vwf_slots.py), at the run's place and with its attributes (wR1). A run
; whose text is 0 is the second half of a heading drawn in two runs (所在's 在)
; and draws nothing. Any other run (English label art such as "Item List") goes
; on to rlDrawBG3TileRun. tools/vwf_slots.py (REPLACED_LABEL_RUNS) gives the
; tiles of the replaced runs to the screen's slots.

    .section VWFLabelRunsSection

      .al
      .xl

      ; Entries: first tile, text (0: draw nothing), slot, slot width, the row of
      ; that slot (a run on row R, two rows on from it, uses the slot after: (R - that
      ; row) / 2 slots on), the column to draw at ($FFFF: the run's own), and the
      ; width of the area to centre the label in, from that column (0: start there).

      aVWFItemWindowLabelRuns
        .word $0205, <>aVWFItemWindowTitleText, <>aVWFItemTitleSlot, aVWFItemTitleSlotWidth, 1, 20, 10
        .word $0289, <>aVWFItemWindowItemHeaderText, <>aVWFItemHeaderSlots, aVWFItemHeaderSlotsWidth, 1, $FFFF, 0
        .word $028D, <>aVWFItemWindowOwnerHeaderText, <>aVWFItemHeaderSlots+2, aVWFItemHeaderSlotsWidth, 1, $FFFF, 0
        .word $01C5, 0, 0, 0, 0, $FFFF, 0
        .word $01E0, <>aVWFItemWindowSortByNameText, <>aVWFItemSortSlots, aVWFItemSortSlotsWidth, 4, $FFFF, 0
        .word $01CF, 0, 0, 0, 0, $FFFF, 0
        .word $01CC, <>aVWFItemWindowSortByTypeText, <>aVWFItemSortSlots, aVWFItemSortSlotsWidth, 4, $FFFF, 0
        .word $01C8, <>aVWFItemWindowSortByOwnerText, <>aVWFItemSortSlots, aVWFItemSortSlotsWidth, 4, $FFFF, 0
        .word 0

      aVWFOptionsMenuLabelRuns
        .word $02CB, <>aVWFOptionsMenuTitleText, <>aVWFOptionsTitleSlot, aVWFOptionsTitleSlotWidth, 1, 20, 10
        .word $02E2, <>aVWFOptionsMenuSettingHeaderText, <>aVWFOptionsHeaderSlots, aVWFOptionsHeaderSlotsWidth, 1, 3, 0
        .word $02E0, <>aVWFOptionsMenuValueHeaderText, <>aVWFOptionsHeaderSlots+2, aVWFOptionsHeaderSlotsWidth, 1, 12, 0   ; a column left, ink 7 px in: 2 px left of 13
        .word 0

      aVWFSkillWindowLabelRuns
        .word $026F, <>aVWFSkillWindowTitleText, <>aVWFSkillTitleSlot, aVWFSkillTitleSlotWidth, 1, 19, 0   ; centred by its own `center` (label_font.json)
        .word $0280, 0, 0, 0, 0, $FFFF, 0
        .word $02E6, <>aVWFSkillWindowSkillHeaderText, <>aVWFSkillHeaderSlots, aVWFSkillHeaderSlotsWidth, 1, $FFFF, 0
        .word $02E9, <>aVWFSkillWindowTypeHeaderText, <>aVWFSkillHeaderSlots+2, aVWFSkillHeaderSlotsWidth, 1, $FFFF, 0
        .word 0

      ; The status screen's label art (rlStatusScreenDrawSummaryLabels, DrawStatLabels,
      ; DrawPersonalDataLabels): LV and HP, and the titles of its two pages, which are
      ; centred in the art's width. "Special Skill" is two runs; the second draws nothing.

      aVWFStatusScreenLabelRuns
        .word $020C, <>aVWFStatusLevelText, <>aVWFStatusLvHpSlots, aVWFStatusLvHpSlotsWidth, 5, $FFFF, 0
        .word $0220, <>aVWFStatusHPText, <>aVWFStatusLvHpSlots+2, aVWFStatusLvHpSlotsWidth, 7, $FFFF, 0
        .word $0226, <>aVWFUnitListPage2TitleText, <>aVWFStatusTitleSlots, aVWFStatusTitleSlotsWidth, 11, $FFFF, 10
        .word $0240, <>aVWFStatusScreenItemsTitleText, <>aVWFStatusTitleSlots+2, aVWFStatusTitleSlotsWidth, 11, $FFFF, 12
        .word $0265, <>aVWFUnitListPage3TitleText, <>aVWFStatusTitleSlots+4, aVWFStatusTitleSlotsWidth, 28, $FFFF, 10
        .word $01E5, <>aVWFUnitListPage4TitleText, <>aVWFStatusTitleSlots+8, aVWFStatusTitleSlotsWidth, 28, $FFFF, 12
        .word $026F, <>aVWFUnitListPage5TitleText, <>aVWFStatusTitleSlots+6, aVWFStatusTitleSlotsWidth, 40, $FFFF, 10
        .word $0280, 0, 0, 0, 0, $FFFF, 0
        .word 0

      .enc "SJIS"
      aVWFItemWindowItemHeaderText      .text strItemWindowItemLabelText
        .word 0
      aVWFItemWindowOwnerHeaderText     .text strItemWindowOwnerHeaderText
        .word 0
      aVWFItemWindowSortByNameText      .text strItemWindowSortByNameText
        .word 0
      aVWFItemWindowSortByTypeText      .text strItemWindowSortByTypeText
        .word 0
      aVWFItemWindowSortByOwnerText     .text strItemWindowSortByOwnerText
        .word 0
      aVWFOptionsMenuSettingHeaderText  .text strOptionsMenuSettingHeaderText
        .word 0
      aVWFOptionsMenuValueHeaderText    .text strOptionsMenuValueHeaderText
        .word 0
      aVWFSkillWindowSkillHeaderText    .text strSkillWindowSkillHeaderText
        .word 0
      aVWFSkillWindowTypeHeaderText     .text strSkillWindowTypeHeaderText
        .word 0
      .enc "none"

      rlVWFItemWindowLabelRun

        .al
        .xl
        .autsiz
        .databank ?

        ; Replaces rlDrawBG3TileRun in item_window.asm.

        phy
        phx
        ldx #<>aVWFItemWindowLabelRuns
        jmp rsVWFDrawLabelRun

        .databank 0

      rlVWFStatusScreenLabelRun

        .al
        .xl
        .autsiz
        .databank ?

        ; Replaces rlDrawBG3TileRun in status_screen/ (stat_page.asm, item_details.asm).

        phy
        phx
        ldx #<>aVWFStatusScreenLabelRuns
        jmp rsVWFDrawLabelRun

        .databank 0

      rlVWFOptionsMenuLabelRun

        .al
        .xl
        .autsiz
        .databank ?

        ; Replaces rlDrawBG3TileRun in options_menu.asm.

        phy
        phx
        ldx #<>aVWFOptionsMenuLabelRuns
        jmp rsVWFDrawLabelRun

        .databank 0

      rlVWFSkillWindowLabelRun

        .al
        .xl
        .autsiz
        .databank ?

        ; Replaces rlDrawBG3TileRun in skill_window.asm.

        phy
        phx
        ldx #<>aVWFSkillWindowLabelRuns
        jmp rsVWFDrawLabelRun

        .databank 0

      rsVWFDrawLabelRun

        .al
        .xl
        .autsiz
        .databank ?

        ; In: X = a screen's table above; on the stack, the caller's Y, then
        ; its X (the BG3 tilemap buffer offset: row * $40 + column * 2). wR0
        ; tiles from tile wR2 with attributes wR1, as for rlDrawBG3TileRun.
        ; Keeps X, Y, lR18 and aCurrentTilemapInfo; wR0-wR2 are the call's own.

        phb
        phk
        plb

        .databank `aVWFItemWindowLabelRuns

        -
        lda $0000,b,x
        beq _NotAHeading
        cmp wR2
        beq _Heading
        txa
        clc
        adc #14
        tax
        bra -

        _NotAHeading
        plb
        plx
        ply
        jml rlDrawBG3TileRun

        _Heading
        lda $0002,b,x
        bne _Draw

          plb
          plx
          ply
          rtl

        _Draw
        pei (lR18+2)
        pei (lR18)
        sta lR18
        sep #$20
        lda #`aVWFItemWindowItemHeaderText
        sta lR18+2
        rep #$20
        lda @l aCurrentTilemapInfo
        pha
        lda wR1
        sta @l aCurrentTilemapInfo

        ; The tilemap offset (8,s: above it the attributes, lR18 and the data bank).
        lda $000A,b,x
        bpl +
          lda 8,s
          and #$003F
          lsr a
        +
        sta wR0                     ; column
        lda $000C,b,x
        beq +
          ; Centre the label in the area: its strip's width (W) is its
          ; descriptor's second byte. Column += (area - W) / 2.
          sta wR1
          lda $0002,b,x
          tay
          lda $0001,b,y
          and #$00FF
          eor #$FFFF
          sec
          adc wR1
          lsr a
          clc
          adc wR0
          sta wR0
        +
        lda 8,s
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        sta wR2                     ; row

        ; The slot: slot 0's row and the rows after it, two apart, one slot (word) each.
        sec
        sbc $0008,b,x
        clc
        adc $0004,b,x
        tay
        lda $0000,b,y
        sta @l wVWFNextTile
        sta wR1
        lda $0006,b,x
        asl a
        clc
        adc wR1
        sta @l wVWFTileEnd

        ; rlDrawMenuTextLine takes the row in X's high byte and the column in its low.
        lda wR2
        xba
        ora wR0
        tax
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd

        pla
        sta @l aCurrentTilemapInfo
        pla
        sta lR18
        pla
        sta lR18+2
        plb
        plx
        ply
        rtl

        .databank 0


      ; The unit window's sort label (rsUnitWindowDrawSortLabel's drawers: a heading
      ; in at most two runs on buffer row 0, copied to the box left of NAME). The
      ; label goes in one 5-tile slot at column 0, the box's width. 魔力 and 魔防
      ; share their first run (魔), so they are told apart by their second.

      aVWFUnitListLabelRuns
        .word $024C, <>aVWFUnitListHeadingNameText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0260, <>aVWFUnitListHeadingClassText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $020C, <>aVWFUnitListHeadingLevelText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $020D, 0, 0, 0, 0, $FFFF, 0
        .word $020E, <>aVWFUnitListHeadingExperienceText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $020F, 0, 0, 0, 0, $FFFF, 0
        .word $0220, <>aVWFUnitListHeadingHPText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0221, 0, 0, 0, 0, $FFFF, 0
        .word $01C1, <>aVWFUnitListHeadingMaxHPText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01A9, <>aVWFUnitListHeadingEquipText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01AA, 0, 0, 0, 0, $FFFF, 0
        .word $0180, <>aVWFUnitListHeadingAttackText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0181, 0, 0, 0, 0, $FFFF, 0
        .word $0182, <>aVWFUnitListHeadingHitText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0184, <>aVWFUnitListHeadingAvoidText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0188, 0, 0, 0, 0, $FFFF, 0
        .word $01C4, <>aVWFUnitListHeadingStrengthText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $018D, 0, 0, 0, 0, $FFFF, 0
        .word $018E, <>aVWFUnitListHeadingMagicText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01A3, <>aVWFUnitListHeadingResistanceText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01C6, <>aVWFUnitListHeadingSkillText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01C7, 0, 0, 0, 0, $FFFF, 0
        .word $018F, <>aVWFUnitListHeadingSpeedText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01A0, 0, 0, 0, 0, $FFFF, 0
        .word $0189, <>aVWFUnitListHeadingLuckText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $018A, 0, 0, 0, 0, $FFFF, 0
        .word $01A1, <>aVWFUnitListHeadingDefenseText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01A2, 0, 0, 0, 0, $FFFF, 0
        .word $01A6, <>aVWFUnitListHeadingGoldText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0186, <>aVWFUnitListHeadingMoveText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $0187, 0, 0, 0, 0, $FFFF, 0
        .word $02EC, <>aVWFUnitListHeadingArenaText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01AF, <>aVWFUnitListHeadingTalkText, <>aVWFUnitListSortLabelSlot, aVWFUnitListSortLabelSlotWidth, 0, 0, 0
        .word $01C0, 0, 0, 0, 0, $FFFF, 0
        .word 0

      ; The page headers' labels, for each page tilemap (gUnitWindowPage0-5Tilemap):
      ; column, row (0: the title's two rows, 3: the headings'), the width of the
      ; area the label is centred in (the art there is cleared), slot, text. Every
      ; label has a slot of its own: rlVWFUnitListInitAndDrawNames draws them all
      ; when the window opens, and turning a page only writes tilemap entries.

      aVWFUnitListPageHeadings
        .word <>gUnitWindowPage0Tilemap, <>aVWFUnitListPage0Labels
        .word <>gUnitWindowPage1Tilemap, <>aVWFUnitListPage1Labels
        .word <>gUnitWindowPage2Tilemap, <>aVWFUnitListPage2Labels
        .word <>gUnitWindowPage3Tilemap, <>aVWFUnitListPage3Labels
        .word <>gUnitWindowPage4Tilemap, <>aVWFUnitListPage4Labels
        .word <>gUnitWindowPage5Tilemap, <>aVWFUnitListPage5Labels
        .word 0

      aVWFUnitListPage0Labels
        .word 10, 0, 12, <>aVWFUnitListTitleSlots+0, <>aVWFUnitListPage0TitleText
        .word 3, 3, 5, <>aVWFUnitListHeadingW5Slots+4, <>aVWFUnitListHeadingNameText
        .word 10, 3, 5, <>aVWFUnitListHeadingW5Slots+6, <>aVWFUnitListHeadingClassText
        .word 19, 3, 3, <>aVWFUnitListHeadingW3Slots+20, <>aVWFUnitListHeadingLevelText
        .word 22, 3, 3, <>aVWFUnitListHeadingW3Slots+22, <>aVWFUnitListHeadingExperienceText
        .word 25, 3, 6, <>aVWFUnitListHeadingW6Slots+0, <>aVWFUnitListHeadingHPText
        .word $FFFF

      aVWFUnitListPage1Labels
        .word 10, 0, 12, <>aVWFUnitListTitleSlots+2, <>aVWFUnitListPage1TitleText
        .word 3, 3, 5, <>aVWFUnitListHeadingW5Slots+4, <>aVWFUnitListHeadingNameText
        .word 12, 3, 8, <>aVWFUnitListHeadingW5Slots+0, <>aVWFUnitListHeadingEquipText
        .word 20, 3, 3, <>aVWFUnitListHeadingW3Slots+0, <>aVWFUnitListHeadingAttackText
        .word 23, 3, 4, <>aVWFUnitListHeadingW4Slots+6, <>aVWFUnitListHeadingHitText
        .word 27, 3, 4, <>aVWFUnitListHeadingW3Slots+4, <>aVWFUnitListHeadingAvoidText
        .word $FFFF

      aVWFUnitListPage2Labels
        .word 10, 0, 12, <>aVWFUnitListTitleSlots+4, <>aVWFUnitListPage2TitleText
        .word 3, 3, 5, <>aVWFUnitListHeadingW5Slots+4, <>aVWFUnitListHeadingNameText
        .word 10, 3, 3, <>aVWFUnitListHeadingW3Slots+6, <>aVWFUnitListHeadingStrengthText
        .word 13, 3, 3, <>aVWFUnitListHeadingW3Slots+8, <>aVWFUnitListHeadingMagicText
        .word 16, 3, 3, <>aVWFUnitListHeadingW3Slots+10, <>aVWFUnitListHeadingSkillText
        .word 19, 3, 3, <>aVWFUnitListHeadingW3Slots+12, <>aVWFUnitListHeadingSpeedText
        .word 22, 3, 3, <>aVWFUnitListHeadingW3Slots+14, <>aVWFUnitListHeadingLuckText
        .word 25, 3, 3, <>aVWFUnitListHeadingW3Slots+16, <>aVWFUnitListHeadingDefenseText
        .word 28, 3, 3, <>aVWFUnitListHeadingW3Slots+18, <>aVWFUnitListHeadingResistanceText
        .word $FFFF

      aVWFUnitListPage3Labels
        .word 10, 0, 12, <>aVWFUnitListTitleSlots+6, <>aVWFUnitListPage3TitleText
        .word 3, 3, 5, <>aVWFUnitListHeadingW5Slots+4, <>aVWFUnitListHeadingNameText
        .word 11, 3, 5, <>aVWFUnitListHeadingW4Slots+0, <>aVWFUnitListHeadingMoveText
        .word 16, 3, 5, <>aVWFUnitListHeadingW4Slots+2, <>aVWFUnitListHeadingGoldText
        .word 21, 3, 5, <>aVWFUnitListHeadingW5Slots+2, <>aVWFUnitListHeadingArenaText
        .word 26, 3, 4, <>aVWFUnitListHeadingW4Slots+4, <>aVWFUnitListHeadingTalkText
        .word $FFFF

      aVWFUnitListPage4Labels
        .word 10, 0, 12, <>aVWFUnitListTitleSlots+8, <>aVWFUnitListPage4TitleText
        .word 3, 3, 5, <>aVWFUnitListHeadingW5Slots+4, <>aVWFUnitListHeadingNameText
        .word $FFFF

      aVWFUnitListPage5Labels
        .word 10, 0, 12, <>aVWFUnitListTitleSlots+10, <>aVWFUnitListPage5TitleText
        .word 3, 3, 5, <>aVWFUnitListHeadingW5Slots+4, <>aVWFUnitListHeadingNameText
        .word $FFFF

      .enc "SJIS"
      aVWFUnitListHeadingEquipText .text strUnitWindowEquipHeadingText
        .word 0
      aVWFUnitListHeadingAttackText .text strUnitWindowAttackHeadingText
        .word 0
      aVWFUnitListHeadingHitText .text strUnitWindowHitHeadingText
        .word 0
      aVWFUnitListHeadingAvoidText .text strUnitWindowAvoidHeadingText
        .word 0
      aVWFUnitListHeadingStrengthText .text strUnitWindowStrengthHeadingText
        .word 0
      aVWFUnitListHeadingMagicText .text strUnitWindowMagicHeadingText
        .word 0
      aVWFUnitListHeadingSkillText .text strUnitWindowSkillHeadingText
        .word 0
      aVWFUnitListHeadingSpeedText .text strUnitWindowSpeedHeadingText
        .word 0
      aVWFUnitListHeadingLuckText .text strUnitWindowLuckHeadingText
        .word 0
      aVWFUnitListHeadingDefenseText .text strUnitWindowDefenseHeadingText
        .word 0
      aVWFUnitListHeadingResistanceText .text strUnitWindowResistanceHeadingText
        .word 0
      aVWFUnitListHeadingMoveText .text strUnitWindowMoveHeadingText
        .word 0
      aVWFUnitListHeadingGoldText .text strUnitWindowGoldHeadingText
        .word 0
      aVWFUnitListHeadingArenaText .text strUnitWindowArenaHeadingText
        .word 0
      aVWFUnitListHeadingTalkText .text strUnitWindowTalkHeadingText
        .word 0
      aVWFUnitListHeadingNameText .text strUnitWindowNameHeadingText
        .word 0
      aVWFUnitListHeadingClassText .text strUnitWindowClassHeadingText
        .word 0
      aVWFUnitListHeadingLevelText .text strUnitWindowLevelHeadingText
        .word 0
      aVWFUnitListHeadingExperienceText .text strUnitWindowExperienceHeadingText
        .word 0
      aVWFUnitListHeadingHPText .text strUnitWindowHPHeadingText
        .word 0
      aVWFUnitListHeadingMaxHPText .text strUnitWindowMaxHPHeadingText
        .word 0
      aVWFUnitListPage0TitleText .text strUnitWindowPage0TitleText
        .word 0
      aVWFUnitListPage1TitleText .text strUnitWindowPage1TitleText
        .word 0
      aVWFUnitListPage2TitleText .text strUnitWindowPage2TitleText
        .word 0
      aVWFUnitListPage3TitleText .text strUnitWindowPage3TitleText
        .word 0
      aVWFUnitListPage4TitleText .text strUnitWindowPage4TitleText
        .word 0
      aVWFUnitListPage5TitleText .text strUnitWindowPage5TitleText
        .word 0
      aVWFSkillWindowTitleText .text strSkillWindowTitleText
        .word 0
      aVWFStatusScreenItemsTitleText .text strStatusScreenItemsTitleText
        .word 0
      aVWFStatusLevelText .text strStatusScreenLevelLabel
        .word 0
      aVWFStatusHPText .text strStatusScreenHPLabel
        .word 0
      aVWFItemWindowTitleText .text strItemWindowTitleText
        .word 0
      aVWFOptionsMenuTitleText .text strOptionsMenuTitleText
        .word 0
      .enc "none"

      rlVWFUnitListLabelRun

        .al
        .xl
        .autsiz
        .databank ?

        ; Replaces rlDrawBG3TileRun in unit_window/sorting.asm's sort label drawers.

        phy
        phx
        ldx #<>aVWFUnitListLabelRuns
        jmp rsVWFDrawLabelRun

        .databank 0

      rsVWFUnitListDrawHeadings

        .al
        .xl
        .autsiz
        .databank ?

        ; From rlVWFUnitListInitAndDrawNames, in forced blank: draws every page
        ; header label in its slot. The drawer writes tilemap entries where
        ; lMapMenuTilemapRAMEntryPointer says (here the unit list's rows), so it
        ; points at BG3's buffer meanwhile; the entries land on rows 0-4, which
        ; nothing copies to VRAM after the window opens (rlVWFUnitListPageHeader
        ; places the labels itself).

        phb
        phk
        plb

        .databank `aVWFUnitListPageHeadings

        pei (lR18+2)
        pei (lR18)
        lda @l lMapMenuTilemapRAMEntryPointer+1
        pha
        lda @l lMapMenuTilemapRAMEntryPointer
        pha
        lda #(`aItemWindowBG3TilemapEntry) << 8
        sta @l lMapMenuTilemapRAMEntryPointer+1
        lda #<>aItemWindowBG3TilemapEntry
        sta @l lMapMenuTilemapRAMEntryPointer
        ldy #0

        _Page
        lda aVWFUnitListPageHeadings,y
        bne +
          jmp _Done
        +
        lda aVWFUnitListPageHeadings+2,y
        tax

        _Label
        lda $0000,b,x
        bpl +
          jmp _NextPage
        +
        phx
        phy
        lda $0006,b,x
        tay
        lda $0000,b,y
        sta @l wVWFNextTile
        sta wR1
        lda #2 * 12                 ; the widest slot
        clc
        adc wR1
        sta @l wVWFTileEnd
        lda $0008,b,x
        sta lR18
        sep #$20
        lda #`aVWFUnitListHeadingEquipText
        sta lR18+2
        rep #$20
        lda $0002,b,x               ; row
        xba
        ora $0000,b,x               ; column
        tax
        jsl rlDrawMenuTextLine
        lda #0
        sta @l wVWFTileEnd
        ply
        plx
        txa
        clc
        adc #10
        tax
        bra _Label

        _NextPage
        iny
        iny
        iny
        iny
        jmp _Page

        _Done
        pla
        sta @l lMapMenuTilemapRAMEntryPointer
        pla
        sta @l lMapMenuTilemapRAMEntryPointer+1
        pla
        sta lR18
        pla
        sta lR18+2
        plb
        rts

        .databank 0

      rlVWFUnitListPageHeader

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of the jsl rlDMAByStruct before .structDMAToVRAM
        ; gUnitWindowPageNTilemap, $0140, $80, $B040, whose inline struct stays
        ; and is skipped on return: copies the page's header rows to
        ; aVWFUnitListHeaderBuffer, replaces the label art with the page's labels
        ; (drawn when the window opened), and DMAs that instead. A label takes
        ; the attributes of the first art in its area and is centred in it; its
        ; strip's width is its descriptor's second byte. Keeps the registers,
        ; lR18 and wR0-wR5, as rlDMAByStruct does.

        php
        phb
        phk
        plb

        .databank `aVWFUnitListPageHeadings

        rep #$30
        phx
        phy
        pei (lR18+2)
        pei (lR18)
        pei (wR0)
        pei (wR1)
        pei (wR2)
        pei (wR3)
        pei (wR4)
        pei (wR5)

        ; The inline struct starts after the return address (23,s); Source is
        ; its bytes 1-3.
        lda 23,s
        inc a
        sta lR18
        sep #$20
        lda 25,s
        sta lR18+2
        rep #$20
        ldy #1
        lda [lR18],y
        sta wR0                     ; the page tilemap
        ldy #2
        lda [lR18],y
        xba
        and #$00FF
        sta wR1                     ; its bank
        lda wR0
        sta lR18
        sep #$20
        lda wR1
        sta lR18+2
        rep #$20

        ldy #$0140 - 2
        -
        lda [lR18],y
        tyx
        sta @l aVWFUnitListHeaderBuffer,x
        dey
        dey
        bpl -

        ; This page's labels.
        ldy #0
        -
        lda aVWFUnitListPageHeadings,y
        bne +
          jmp _DMA
        +
        cmp wR0
        beq +
        iny
        iny
        iny
        iny
        bra -
        +
        lda aVWFUnitListPageHeadings+2,y
        tax

        _Label
        lda $0000,b,x
        bpl +
          jmp _DMA
        +
        phx

        ; wR2 = the area's first entry's offset: row * $40 + column * 2.
        lda $0002,b,x
        xba
        lsr a
        lsr a
        sta wR2
        lda $0000,b,x
        asl a
        clc
        adc wR2
        sta wR2

        ; wR4 = the attributes of the first art in the area (else the fill's).
        lda $0004,b,x
        sta wR3                     ; area width, counted down
        lda $0008,b,x
        tay                         ; the text
        ldx wR2
        lda #$2000
        sta wR4
        -
        lda @l aVWFUnitListHeaderBuffer,x
        and #$03FF
        cmp #$00CE
        beq +
          lda @l aVWFUnitListHeaderBuffer,x
          and #$FC00
          sta wR4
          bra ++
        +
        inc x
        inc x
        dec wR3
        bne -
        +

        ; Clear the area on both rows to the fill tile.
        lda 1,s
        tax
        lda $0004,b,x
        sta wR3
        ldx wR2
        lda #$00CE
        -
        sta @l aVWFUnitListHeaderBuffer,x
        sta @l aVWFUnitListHeaderBuffer + $40,x
        inc x
        inc x
        dec wR3
        bne -

        ; The strip's width W, and its first column: the area's + (area - W) / 2.
        lda $0001,b,y
        and #$00FF
        sta wR5                     ; W
        lda 1,s
        tax
        lda $0004,b,x
        sec
        sbc wR5
        bpl +
          lda #0
        +
        lsr a
        asl a
        clc
        adc wR2
        sta wR2                     ; the strip's first entry's offset
        lda $0006,b,x
        tay
        lda $0000,b,y               ; the slot's first tile
        ora wR4
        sta wR4
        lda wR5
        sta wR3
        ldx wR2
        -
        lda wR4
        sta @l aVWFUnitListHeaderBuffer,x
        clc
        adc wR5                     ; the slot's bottom row: W tiles on
        sta @l aVWFUnitListHeaderBuffer + $40,x
        inc wR4
        inc x
        inc x
        dec wR3
        bne -

        plx
        txa
        clc
        adc #10
        tax
        jmp _Label

        _DMA
        lda #$0140
        sta wR0
        lda #$B040 >> 1
        sta wR1
        lda #<>aVWFUnitListHeaderBuffer
        sta lR18
        sep #$20
        lda #`aVWFUnitListHeaderBuffer
        sta lR18+2
        rep #$20
        jsl rlDMAByPointer

        pla
        sta wR5
        pla
        sta wR4
        pla
        sta wR3
        pla
        sta wR2
        pla
        sta wR1
        pla
        sta wR0
        pla
        sta lR18
        pla
        sta lR18+2
        ply
        plx
        ; Return past the inline struct (9 bytes).
        lda 3,s
        clc
        adc #9
        sta 3,s
        plb
        plp
        rtl

        .databank 0

    .endsection VWFLabelRunsSection
