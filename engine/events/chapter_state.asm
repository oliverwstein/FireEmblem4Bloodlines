; Starting a chapter's events and the chapter state that events change (see
; chapter_events.asm): the chapter event pointers, map change events and the
; active map changes, tile changes, area restrictions, and the saved turn count.


    .section AreaRestrictionSetBitmasksSection

      .al
      .xl

      aAreaRestrictionSetBitmasks ; 81/B45B

        ; Read by rlSetAreaRestrictionBit.

        .byte $04, $08, $10, $20, $40, $80

        ; 81/B461

    .endsection AreaRestrictionSetBitmasksSection


    .section AreaRestrictionClearBitmasksSection

      .al
      .xl

      aAreaRestrictionClearBitmasks ; 81/B47D

        ; Read by rlClearAreaRestrictionBit.

        .byte $FB, $F7, $EF, $DF, $BF, $7F

        ; 81/B483

    .endsection AreaRestrictionClearBitmasksSection


    .section ChapterEventDataSection

      .al
      .xl

      rlStartChapterEvents ; 86/C4C4

        .al
        .autsiz
        .databank ?

        ; Loads aChapterEventPointers[A*3], calls rlBeginChapterEvents, and clears $7E52EE

        ; Input:
        ; A = current chapter

        phx

        sta lR18
        asl a
        clc
        adc lR18
        tax
        lda aChapterEventPointers+1,x
        sta lR18+1
        lda aChapterEventPointers,x
        beq +

          sta lR18
          jsl rlBeginChapterEvents

          lda #0
          sta $7E52EE
          sta $7E52EE+1

        +
        plx
        rtl

        .databank 0

      rlRefreshChapterEventPointers ; 86/C4EB

        .al
        .autsiz
        .databank ?

        ; Refreshes EventPointer for every entry in aChapterEventRAMData from aChapterEventPointers

        phb
        php
        phk
        plb
        phx
        phy

        ldx #1

          _Loop
          txa
          jsl rlGetChapterEventRAMEntryPointerByID
          bcs _End

            phx
            ldy lChapterEventRAMDataEntryPointer,b

            sep #$20
            lda lChapterEventRAMDataEntryPointer+2,b
            pha
            rep #$20
            plb

            lda structChapterEventRAMEntry.Chapter,b,y
            asl a
            clc
            adc structChapterEventRAMEntry.Chapter,b,y
            tax

            lda aChapterEventPointers+1,x
            sta structChapterEventRAMEntry.EventPointer+1,b,y
            lda aChapterEventPointers,x
            sta structChapterEventRAMEntry.EventPointer,b,y
            plx
            inc x
            bra _Loop

        _End
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      rlSetChapterEventDataPointerByID ; 86/C528

        .al
        .autsiz
        .databank ?

        ; Input:
        ; A = chapter ID

        phb
        php
        phk
        plb
        phx
        sta lR18

        asl a
        clc
        adc lR18
        tax

        lda aChapterEventDataPointers+1,x
        sta lR18+1
        lda aChapterEventDataPointers,x
        sta lR18
        jsl rlSetChapterEventDataPointer

        plx
        plp
        plb
        rtl

        .databank 0

      rlClearChapterActiveMapChanges ; 86/C548

        .al
        .autsiz
        .databank ?

        ; Clears aChapterActiveMapChanges

        phb
        php
        phk
        plb

        lda #0
        sta aChapterActiveMapChanges
        sta aChapterActiveMapChanges+2

        plp
        plb
        rtl

        .databank 0

      rlGetFactionGroupPointerByID ; 86/C55A

        .al
        .autsiz
        .databank ?

        ; Input:
        ; A = ID

        ; Output:
        ; Y = Pointer

        phx
        phk
        plb

        pha
        asl a
        clc
        adc #1,s
        tax
        pla

        sep #$20
        lda aFactionGroupPointers+2,x
        pha
        rep #$20
        plb

        lda aFactionGroupPointers,x
        tay

        plx
        rtl

        .databank 0

      rlUpdateMapChangeEvents ; 86/C575

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        jsl rlGetChapterMapChangesPointer

        lda lR18
        beq _End

          ldy lR18
          sep #$20
          lda lR18+2
          pha
          rep #$20
          plb

          ldx #0
          
          _Loop
          lda structChapterMapChangeEntry.ChapterID,b,y
          cmp #$FFFF
          beq _End

            pha
            lda structChapterMapChangeEntry.Flag,b,y
            and #$00FF
            sta wEventEngineParameter1,b
            pla

            jsl rlCheckIfEventFlagOfSpecifiedChapterSet
            bcc +

              txa
              jsr rsCheckIfChapterMapChanceActive
              bcs +

                txa
                jsr rsSetChapterMapChangeActive
                lda structChapterMapChangeEntry.XPosition,b,y
                and #$00FF
                sta wR0
                lda structChapterMapChangeEntry.YPosition,b,y
                and #$00FF
                sta wR1
                lda structChapterMapChangeEntry.MapChangeData,b,y
                jsl rlApplyMapTileChange

            +
            tya
            clc
            adc #size(structChapterMapChangeEntry)
            tay
            inc x
            bra _Loop

        _End
        jsl rlRedrawVisibleMapTilemap
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      rsCheckIfChapterMapChanceActive ; 86/C5DC

        .al
        .autsiz
        .databank `aActiveMapChangesLookupTable

        ; Input:
        ; A = Map change ID

        phb
        phk
        plb
        phx
        phy
        pha
        lsr a
        lsr a
        lsr a
        tax
        pla
        and #$0007
        tay
        lda aChapterActiveMapChanges,x
        and #$00FF
        and aActiveMapChangesLookupTable,y
        bne +

        clc
        
        -
        ply
        plx
        plb
        rts
        
        +
        sec
        bra -

        .databank 0

      rsSetChapterMapChangeActive ; 86/C5FF

        .al
        .autsiz
        .databank `aActiveMapChangesLookupTable

        ; Input:
        ; A = Map change ID

        phb
        phk
        plb
        phx
        phy
        pha
        lsr a
        lsr a
        lsr a
        tax
        pla
        and #$0007
        tay
        sep #$20
        lda aChapterActiveMapChanges,x
        ora aActiveMapChangesLookupTable,y
        sta aChapterActiveMapChanges,x
        rep #$20
        ply
        plx
        plb
        rts

        .databank 0

      aActiveMapChangesLookupTable ; 86/C621

        .byte $01
        .byte $02
        .byte $04
        .byte $08
        .byte $10
        .byte $20
        .byte $40
        .byte $80

        ; 86/C629

    .endsection ChapterEventDataSection


    .section ApplyMapTileChangeSection

      .al
      .xl

      rlApplyMapTileChange ; 86/C6E8

        .al
        .autsiz
        .databank ?

        phx
        phy
        tay
        lda wR1
        xba
        lsr a
        lsr a
        clc
        adc wR0
        asl a
        tax
        lda $0000,b,y
        and #$00FF
        sta wR12
        lda $0001,b,y
        and #$00FF
        sta wR11

        lda #64
        sec
        sbc wR12
        asl a
        sta wR13
        
          _OuterLoop
          lda wR12
          sta wR10
          
            _InnerLoop
            lda $0002,b,y
            bmi +

              lda aMapData,x
              and #$FC00
              ora $0002,b,y
              sta aMapData,x

            +
            inc y
            inc y
            inc x
            inc x
            dec wR10
            bne _InnerLoop

          txa
          clc
          adc wR13
          tax
          dec wR11
          bne _OuterLoop

        ply
        plx
        rtl

        .databank 0

        ; 86/C739

    .endsection ApplyMapTileChangeSection


    .section SaveChapterTurncountSection

      .al
      .xl

      rlSaveChapterTurncount ; 81/B2AA

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        lda wCurrentChapter,b
        cmp #5
        beq +

        cmp #11
        bne ++

        +
        lda #FS_Player
        jsl rlCountUnitsInFactionSlotAlive
        clc
        adc wTotalAlivePlayerUnitCount
        sta wTotalAlivePlayerUnitCount

        +
        lda wCurrentChapter,b
        asl a
        tax
        lda wCurrentTurn,b
        sta aChapterTurncounts,b,x
        lda #$FFFF
        sta wCurrentTurn,b
        lda #$0400
        tsb wChapterFlags,b
        jsl rlClearUnitWindowAndTerrainWindowProcs

        lda wCurrentChapter,b
        cmp #11
        beq +

          lda wActiveUnitDeploymentOffset,b
          sta wUnitRelocationDeploymentOffset,b
          lda #UNIT_RELOCATION_SAVE_PROMPT
          sta wUnitRelocationType,b
          bra +

        +
        plx
        plp
        plb
        rtl

        .databank 0

        ; 81/B301

    .endsection SaveChapterTurncountSection


    .section SetAreaRestrictionBitSection

      .al
      .xl

      rlSetAreaRestrictionBit ; 81/B43F

        .al
        .autsiz
        .databank ?

        ; Sets bit (A-1)+2 in wAreaRestrictionBitfield

        phb
        php
        phk
        plb
        dec a
        cmp #6
        bcs +

          tax
          sep #$20
          lda wAreaRestrictionBitfield,b
          ora aAreaRestrictionSetBitmasks,x
          sta wAreaRestrictionBitfield,b
          rep #$20

        +
        plp
        plb
        rtl

        .databank 0

        ; 81/B45B

    .endsection SetAreaRestrictionBitSection


    .section ClearAreaRestrictionBitSection

      .al
      .xl

      rlClearAreaRestrictionBit ; 81/B461

        .al
        .autsiz
        .databank ?

        ; Clears bit (A-1)+2 in wAreaRestrictionBitfield


        phb
        php
        phk
        plb
        dec a
        cmp #6
        bcs +

          tax
          sep #$20
          lda wAreaRestrictionBitfield,b
          and aAreaRestrictionClearBitmasks,x
          sta wAreaRestrictionBitfield,b
          rep #$20

        +
        plp
        plb
        rtl

        .databank 0

        ; 81/B47D

    .endsection ClearAreaRestrictionBitSection


    .section MapChangeBitmasksSection

      .al
      .xl

      aMapChangeBitmasks ; 86/C69A

        ; Read by rsCheckMapChangeActive.

        .word $0201, $0804, $2010, $8040

        ; 86/C6A2

    .endsection MapChangeBitmasksSection


    .section ApplyAllActiveMapChangesSection

      .al
      .xl

      rlApplyAllActiveMapChanges ; 86/C629

        .al
        .xl
        .autsiz
        .databank ?

        ; Re-applies all active map tile changes for the current chapter

        phb
        php
        phk
        plb
        .databank $86
        phx
        phy
        jsl rlGetChapterMapChangesPointer
        lda lR18
        beq _C672
        ldy lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb
        .databank ?
        ldx #$0000

        _C644
        lda $0000,b,y
        cmp #$FFFF
        beq _C672
        txa
        jsr rsCheckMapChangeActive
        bcc _C669
        lda $0003,b,y
        and #$00FF
        sta wR0
        lda $0004,b,y
        and #$00FF
        sta wR1
        lda $0005,b,y
        jsl rlApplyMapTileChange

        _C669
        tya
        clc
        adc #$0007
        tay
        inc x
        bra _C644


        _C672
        ply
        plx
        plp
        plb
        .databank ?
        rtl

        .databank 0

        ; 86/C677

      rsCheckMapChangeActive ; 86/C677

        .al
        .xl
        .autsiz
        .databank ?

        ; Returns carry set if map change index A is active in aChapterActiveMapChanges

        phb
        phk
        plb
        .databank $86
        phx
        phy
        pha
        lsr a
        lsr a
        lsr a
        tax
        pla
        and #$0007
        tay
        lda aChapterActiveMapChanges,x
        and #$00FF
        and <>aMapChangeBitmasks,b,y
        bne _C695
        clc
        bra _C696


        _C695
        sec

        _C696
        ply
        plx
        plb
        .databank ?
        rts

        .databank 0

        ; 86/C69A

    .endsection ApplyAllActiveMapChangesSection
