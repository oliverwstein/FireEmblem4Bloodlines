; The dialogue boxes' line spacing in localized builds (LANG != "jpn";
; build.asm assembles this file only there, in bank $40).
;
; A map or conversation box is 60 px tall inside its frame and shows three
; 16 px lines from its eighth pixel. With Latin capitals (cell rows 2-12) that
; leaves 8 px above the first line, 5 between lines and 9 below the last
; baseline. The boxes' BG3 scroll already comes from an HDMA table
; (rlDialogueUpdateHDMATable), so here the three lines get a scroll each: the
; first 1 px higher, then one every 18 px, which makes the gaps 7, 7, 7 and 6.
;
; A line's extra 2 px repeat the top two rows of the next line's cell. Those
; rows must be blank: in the English font only $ ( ) / | reach them.
;
; While a box scrolls (wScrollOffset past its height less a line), the vanilla
; table is used, at the vanilla spacing. Other text windows (pop-ups, world
; map, save menu, battle scene) are not at these rows or not this tall, and
; keep theirs.

    .section DialogueLineSpacingSection

      .al
      .xl

      rlDialogueWriteUpperBoxLines

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlDialogueWriteHDMADataEntry for dialogue slot 0's text.
        ; Input: A = the text area's height in px; wR0, wR1 = BG3's scroll;
        ; [lR18],y = the HDMA table.

        pha
        lda aDialogue._Slot[0].lBGBufferPosition,b
        sec
        sbc #<>aBG3TilemapBuffer
        and #$FF80
        cmp #2 * 32 * size(word)            ; tile row 2 (or 3)
        beq rlDialogueWriteBoxLines
        bra rlDialogueWriteBoxLines._Vanilla

      rlDialogueWriteLowerBoxLines

        .al
        .xl
        .autsiz
        .databank ?

        ; The same for slot 1.

        pha
        lda aDialogue._Slot[1].lBGBufferPosition,b
        sec
        sbc #<>aBG3TilemapBuffer
        and #$FF80
        cmp #20 * 32 * size(word)           ; tile row 20 (map) or 21 (conversation)
        bne rlDialogueWriteBoxLines._Vanilla

      rlDialogueWriteBoxLines

        .al
        .xl
        .autsiz
        .databank ?

        lda $01,s
        cmp #3 * 16
        bne _Vanilla

          pla
          inc wR1                           ; line 1, 1 px up, and 2 blank rows
          lda #17
          jsl rlDialogueWriteHDMADataEntry
          dec wR1
          dec wR1                           ; line 2, 1 px down, and 2 blank rows
          lda #18
          jsl rlDialogueWriteHDMADataEntry
          dec wR1
          dec wR1                           ; line 3, 3 px down: 3 px past the area
          lda #16
          jsl rlDialogueWriteHDMADataEntry
          rtl

        _Vanilla
        pla
        jsl rlDialogueWriteHDMADataEntry
        rtl

        .databank 0

      rlDialogueWriteBoxGap

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlDialogueWriteHDMADataEntry for the lines between the two
        ; boxes' text: 3 fewer if the upper box's lines were spread (the last two
        ; entries are 18 and 16 lines, which the vanilla scroll never writes).

        pha
        phy
        tya
        sec
        sbc #5
        tay
        lda [lR18],y
        and #$00FF
        cmp #16
        bne _Vanilla

          tya
          sec
          sbc #5
          tay
          lda [lR18],y
          and #$00FF
          cmp #18
          bne _Vanilla

            ply
            pla
            sec
            sbc #3
            jsl rlDialogueWriteHDMADataEntry
            rtl

        _Vanilla
        ply
        pla
        jsl rlDialogueWriteHDMADataEntry
        rtl

        .databank 0

    .endsection DialogueLineSpacingSection
