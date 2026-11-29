; Chapter title cards for localized builds (LANG != "jpn"; build.asm assembles
; this file only there, in bank $40).
;
; The chapter intro screen (engine/worldmap/chapter_intro.asm) shows the
; chapter's number and title on BG1. In jpn, rsLoadChapterIntroGraphics loads a
; 512-tile sheet holding all twelve titles (g4bppcChapterIntroBG1Tiles, to VRAM
; word $0000) and copies the chapter's three tile rows to BG1 rows 12-14. A
; localized card has two lines of three rows, label over title, and its art
; doesn't fit one sheet, so each chapter's card has its own tiles
; (tools/chapter_titles.py, gfx/ui/ChapterTitleCards/ in bank $70). They load
; above the vanilla sheet, which still loads: BG1 tiles 512-1023 (VRAM words
; $2000-$3FFF) are free on this screen (BG2's tiles start at $4000), and the
; vanilla sheet keeps the screen's fill tile ($53) blank.
;
; Two same-size hooks in chapter_intro.asm reach this file: the jsr through
; aChapterIntroTitleDMATable becomes a jsl to rlLoadChapterTitleCard, and the
; BG1HOFS HDMA's init calls rlFillChapterTitleCardHOFSTable. The slide's step
; (rsSlideChapterIntroTitle) needs only its table end, CHAPTER_INTRO_HOFS_TABLE_END
; (include/Localization.h).

    .section ChapterTitleCardsSection

      .al
      .xl

      rlLoadChapterTitleCard

        .al
        .xl
        .autsiz
        .databank ?

        ; Called by rsLoadChapterIntroGraphics with A = wCurrentChapter (0-11;
        ; the routine hangs on bigger values before it gets here), in forced
        ; blank. DMAs the chapter's card: its tiles to BG1 tile 512 on, its
        ; tilemap to BG1 rows CHAPTER_TITLE_CARD_FIRST_ROW on. rlDMAByPointer
        ; runs the DMA queue at once in forced blank, after what the routine
        ; queued before.

        php
        rep #$30
        asl a
        tax

        lda @l aChapterTitleCardTileSizes,x
        sta wR0
        lda #CHAPTER_TITLE_CARD_VRAM_TILES
        sta wR1
        lda #(`aChapterTitleCardTiles) << 8
        sta lR18+1
        lda @l aChapterTitleCardTiles,x
        sta lR18
        phx
        jsl rlDMAByPointer
        plx

        lda #CHAPTER_TITLE_CARD_ROWS * 32 * size(word)
        sta wR0
        lda #CHAPTER_INTRO_BG1_TILEMAP + CHAPTER_TITLE_CARD_FIRST_ROW * 32
        sta wR1
        lda #(`aChapterTitleCardTilemaps) << 8
        sta lR18+1
        lda @l aChapterTitleCardTilemaps,x
        sta lR18
        jsl rlDMAByPointer

        plp
        rtl

        .databank 0

      rlFillChapterTitleCardHOFSTable

        .al
        .xl
        .autsiz
        .databank ?

        ; rlFillChapterIntroBG1HOFSTable for the two-line card: an entry of
        ; offset 0 for the lines above the card, one entry per card line, then
        ; the end. The card's lines take the vanilla slide offsets
        ; (aChapterIntroTitleSlideOffsets, one per line of the jpn title) twice,
        ; once for the label's lines and once for the title's, so each line
        ; slides in as the jpn title does.

        php
        rep #$30
        sep #$20
        lda #CHAPTER_TITLE_CARD_FIRST_ROW * 8
        sta @l aChapterIntroBG1HOFSTable
        rep #$20
        lda #0
        sta @l aChapterIntroBG1HOFSTable+1

        ldx #3
        ldy #0

        -
        sep #$20
        lda #1
        sta @l aChapterIntroBG1HOFSTable,x
        rep #$20
        phx
        tyx
        lda @l aChapterIntroTitleSlideOffsets,x
        plx
        sta @l aChapterIntroBG1HOFSTable+1,x
        inc x
        inc x
        inc x
        iny
        iny
        cpy #24 * size(word)
        bne +

          ldy #0

        +
        cpx #CHAPTER_INTRO_HOFS_TABLE_END
        bne -

        sep #$20
        lda #0
        sta @l aChapterIntroBG1HOFSTable,x
        rep #$20
        lda #0
        sta @l aChapterIntroBG1HOFSTable+1,x
        plp
        rtl

        .databank 0

    .endsection ChapterTitleCardsSection
