; The save menu's slot line in localized builds (LANG != "jpn"; build.asm
; assembles this file only there, in bank $40).
;
; A slot's line is one row of 24 columns (rsSaveMenuDrawRowTiles), drawn by
; the dialogue engine (rlStartTextToTiles). The jpn build puts the chapter and
; turn in its first ten columns, "第5章（012）": rlBuildSaveSlotChapterString
; copies a "第0章" template and adds the chapter to the digit's byte, then
; appends "（000）" and adds the turn's digits; rsSaveMenuRenderSlotTitle puts
; the chapter title from column 10. An English title doesn't fit those 14
; columns, so a localized line is "Chapter 5 (12)" and no title:
; rlBuildSaveSlotChapterString starts with a jml here, and
; rlGetSaveSlotChapterTitle returns at once (save_menu.asm), which leaves the
; caller's empty text.

    .section SaveMenuTextSection

      .al
      .xl

      rlLocalizedBuildSaveSlotChapterString

        .al
        .xl
        .autsiz
        .databank ?

        ; Builds save slot A's line as text in aDecompressionBuffer: its chapter
        ; (aSaveSlotChapterTexts) and, unless the slot was saved between
        ; chapters, the turn in parentheses (at most 999). A slot saved between
        ; chapters (turn $FFFF) shows the next chapter, as in jpn.

        php
        rep #$30

        ; The renderer draws into aCharacterGraphicsBuffer and uploads a tile
        ; column past the text, and nothing clears it between strings: a line
        ; shorter than the slot above it would show that line's end. (The jpn
        ; slot lines all end in the same column.)
        pha
        ldx #size(aDialogue.aCharacterGraphicsBuffer) - 2
        lda #0
        -
          sta @l aDialogue.aCharacterGraphicsBuffer,x
          dex
          dex
          bpl -
        pla

        pha
        jsl rlGetSaveSlotTurn
        tax
        pla
        phx
        jsl rlGetSaveSlotChapter
        plx
        cpx #$FFFF
        bne +
          inc a
          ldx #0
        +
        phx                         ; the turn (0: none)

        asl a
        tax
        lda #(`aSaveSlotChapterTexts)<<8
        sta lR18+1
        lda @l aSaveSlotChapterTexts,x
        sta lR18
        ldx #0
        jsr _Append

        pla
        beq _End
        cmp #1000
        bcc +
          lda #999
        +
        pha
        lda #(`aSaveSlotTurnText)<<8
        sta lR18+1
        lda #<>aSaveSlotTurnText
        sta lR18
        jsr _Append
        pla
        phx
        jsl rlSplitNumberIntoDigits     ; wR2 hundreds, wR1 tens, wR0 ones
        plx
        sep #$20
        lda wR2
        beq +
          jsr _Digit
        +
        lda wR2
        ora wR1
        beq +
          lda wR1
          jsr _Digit
        +
        lda wR0
        jsr _Digit
        lda @l aSaveSlotTurnEnd
        sta @l aDecompressionBuffer,x
        inx
        rep #$20

        _End
        sep #$20
        ; A full-width space, as the jpn strings end with: it pushes out the
        ; renderer's last, part-filled tile, which would otherwise keep old
        ; pixels.
        lda @l aSaveSlotEndSpace
        sta @l aDecompressionBuffer,x
        inx
        lda #$01                    ; DIALOGUE_EOF
        sta @l aDecompressionBuffer,x
        ; The caller renders lR18, which the jpn routine leaves at the buffer.
        rep #$20
        lda #(`aDecompressionBuffer)<<8
        sta lR18+1
        lda #<>aDecompressionBuffer
        sta lR18
        plp
        rtl

        _Append
        ; Copies the text at lR18 (up to its $01) to aDecompressionBuffer+X; X
        ; is left after it.
        sep #$20
        ldy #0
        -
          lda [lR18],y
          cmp #$01
          beq +
          sta @l aDecompressionBuffer,x
          inx
          iny
          bra -
        +
        rep #$20
        rts

        _Digit
        ; Appends digit A (8-bit A) at aDecompressionBuffer+X.
        .as
        clc
        adc @l aSaveSlotDigit0
        sta @l aDecompressionBuffer,x
        inx
        rts

        .al

        .databank 0

      aSaveSlotChapterTexts

        ; By chapter (0 prologue, 11 final). Each starts with DIALOGUE_FONT_0.

        .word <>_Prologue, <>_Chapter1, <>_Chapter2, <>_Chapter3, <>_Chapter4
        .word <>_Chapter5, <>_Chapter6, <>_Chapter7, <>_Chapter8, <>_Chapter9
        .word <>_Chapter10, <>_Final

        .enc "DialoguePage0"
        _Prologue  .byte $09
          .text "Prologue"
          .byte $01
        _Chapter1  .byte $09
          .text "Chapter 1"
          .byte $01
        _Chapter2  .byte $09
          .text "Chapter 2"
          .byte $01
        _Chapter3  .byte $09
          .text "Chapter 3"
          .byte $01
        _Chapter4  .byte $09
          .text "Chapter 4"
          .byte $01
        _Chapter5  .byte $09
          .text "Chapter 5"
          .byte $01
        _Chapter6  .byte $09
          .text "Chapter 6"
          .byte $01
        _Chapter7  .byte $09
          .text "Chapter 7"
          .byte $01
        _Chapter8  .byte $09
          .text "Chapter 8"
          .byte $01
        _Chapter9  .byte $09
          .text "Chapter 9"
          .byte $01
        _Chapter10 .byte $09
          .text "Chapter 10"
          .byte $01
        _Final     .byte $09
          .text "Epilogue"
          .byte $01

      aSaveSlotTurnText
        .text " ("
        .byte $01

      aSaveSlotTurnEnd
        .text ")"

      aSaveSlotDigit0
        .text "0"

      aSaveSlotEndSpace
        .text "　"

      dialogueChapterFinalEddaSeizedClaudsChildrenTogetherStartEng
        .enc "DialoguePage0"
        DIALOGUE_UNIT1_NAME
        .text " and "
        DIALOGUE_UNIT2_NAME
        .text "."
        DIALOGUE_STACK_NL
        DIALOGUE_STACK_EOF
        .enc "none"

    .endsection SaveMenuTextSection


    .section SaveMenuFontSection

      .al
      .xl

      rlResetDialogueEngineSaveMenuFont

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of the save menu's four jsl rlResetDialogueEngine: resets
        ; the engine, then points it at the save menu's own face
        ; (g2bppSaveMenuFont, aSaveMenuFontWidth: tools/dialogue_font.py's
        ; font.json "faces", in bank $73), which stays until the next reset.
        ; The Jugdral history, which also draws with rlStartTextToTiles, resets
        ; the engine itself and keeps the dialogue font.

        jsl rlResetDialogueEngine
        php
        rep #$20
        lda #(`g2bppSaveMenuFont)<<8
        sta aDialogue.lFontGraphics+1,b
        lda #<>g2bppSaveMenuFont
        sta aDialogue.lFontGraphics,b
        lda #(`aSaveMenuFontWidth)<<8
        sta aDialogue.lFontWidthTable+1,b
        lda #<>aSaveMenuFontWidth
        sta aDialogue.lFontWidthTable,b
        plp
        rtl

    .endsection SaveMenuFontSection


    .section SaveMenuConfirmSpritesLocalizedSection

      aLocalizedSaveMenuConfirmSprites

        ; The save menu's confirm frame (aSaveMenuConfirmSprites) a column
        ; wider: a middle column more at x 32 and the right edge at 48, around
        ; the fifth column of text rsSaveMenuDrawFourTiles shows in a
        ; localized build ("Erase", "Back"). rlPushToOAMBuffer reads WRAM
        ; through the data bank, so this lives in a bank with the low-RAM
        ; mirror ($85, build.asm), not in bank $40.

        _Sprites := [[(   8,    0), $00, SpriteSmall, $100, 3, 0, false, false]]
        _Sprites ..= [[(   8,   16), $00, SpriteSmall, $110, 3, 0, false, false]]
        _Sprites ..= [[(   8,   32), $00, SpriteSmall, $120, 3, 0, false, false]]
        _Sprites ..= [[(  24,    0), $00, SpriteSmall, $102, 3, 0, false, false]]
        _Sprites ..= [[(  24,   16), $00, SpriteSmall, $112, 3, 0, false, false]]
        _Sprites ..= [[(  24,   32), $00, SpriteSmall, $122, 3, 0, false, false]]
        _Sprites ..= [[(  32,    0), $00, SpriteSmall, $102, 3, 0, false, false]]
        _Sprites ..= [[(  32,   16), $00, SpriteSmall, $112, 3, 0, false, false]]
        _Sprites ..= [[(  32,   32), $00, SpriteSmall, $122, 3, 0, false, false]]
        _Sprites ..= [[(  48,    0), $00, SpriteSmall, $106, 3, 0, false, false]]
        _Sprites ..= [[(  48,   16), $00, SpriteSmall, $116, 3, 0, false, false]]
        _Sprites ..= [[(  48,   32), $00, SpriteSmall, $126, 3, 0, false, false]]

        .structSpriteArray aLocalizedSaveMenuConfirmSprites._Sprites

    .endsection SaveMenuConfirmSpritesLocalizedSection
