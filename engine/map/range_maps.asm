; The range maps: where the selected unit can move and what it can attack. aRangeMap
; is the fill's input (units and the map's edge); aMovementMap is its result: the
; movement left on each tile (1-$7F), $80 for a tile it can only attack, $80 + n for
; a closed area it can cross, $FF for another army's long-range staff reach. Also
; the targets of a weapon.


    .section FindTargetsForSelectedWeaponSection

      .al
      .xl

      rlFindTargetsForSelectedWeapon ; 87/B512

        ; Found by tools/sweep.py.
        .al
        .xl
        .autsiz
        .databank ?

        ; X = deployment offset: the targets in range of the item in wSelectedInventorySlot (rlFindTargetsForItemRange): enemies, or with UnitStateAssault set, enemies at a castle (target filter 4).

        phb
        php
        phk
        plb
        .databank $87
        lda wSelectedInventorySlot,b
        jsl rlGetItemROMDataByInventorySlot
        lda #$0001
        sta wR12
        lda aDeploymentTable._UnitRAMPointer,x
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitStates
        bit #UnitStateAssault
        beq _B537
        lda #$0004
        bra _B53A


        _B537
        lda #$0000

        _B53A
        jsl rlFindTargetsForItemRange
        plp
        plb
        .databank $87
        rtl

        .databank 0

        ; 87/B541

    .endsection FindTargetsForSelectedWeaponSection


    .section BuildSelectedUnitRangeMapsSection

      .al
      .xl

      rlBuildSelectedUnitRangeMaps ; 87/B541

        .al
        .autsiz
        .databank ?

        ; Builds aMovementMap for the selected unit: where it can move and, from its weapons' range flags (none during canto), the tiles it can attack ($80).
        ; A weapon of range 10 gives the fixed range map instead (no movement). Carry set if the unit cannot move.

        phx
        phy
        jsl rlGetSelectedUnitFactionSlot
        sta aAIAction.wMapPointer

        jsl rlGetSelectedUnitStates
        bit #UnitStateCanto
        beq +

          lda #0
          tay
          bra ++

          +
          jsl rlGetInventoryWeaponsRangeFlags

        +
        sta $1A
        sty $08
        cmp #4
        bcc +

          jsl rlBuildFixedRangeMap
          sec
          bra _End

        +
        jsl rlGetSelectedUnitMovementCostPointer
        sta aAIAction.wTargetCount

        jsl rlGetSelectedUnitTotalFieldMovement
        sta $18

        jsl rlBuildSelectedUnitMovementMap

        lda wActiveFactionSlot,b
        bne +

          lda aAIAction.wMapPointer
          beq +

            lda $08
            bit #$0004
            beq +

              jsl rlMarkMaxRangeDiamond

        +
        jsl rlCheckSelectedUnitCannotMove

        _End
        ply
        plx
        rtl

        .databank 0

      rlBuildSelectedUnitMovementMap ; 87/B59D

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb

        sep #$20
        lda #$7F
        pha
        rep #$20
        plb
        .databank $7F

        jsr rsSetRangeMapOrigin
        jsr rsClearMovementMap
        jsr rsClearRangeMap
        jsr rsMarkUnitsOnRangeMap
        jsr rsMarkRangeMapBorders
        stz $22
        jsr rsFloodFillMovementMap

        lda $1A
        beq _End

        sep #$20
        ldx #$0100

          -
          cpx $06
          beq +

          ldy $894C,b,x
          jsr rsExpandAttackRangeNeighbors

          inc x
          inc x
          inc x
          inc x
          cpx $06
          bra -

        +
        rep #$20
        
        _End
        plp
        plb
        rtl

        .databank 0

    .endsection BuildSelectedUnitRangeMapsSection


    .section FloodFillMovementMapSection

      .al
      .xl

      rsFloodFillMovementMap ; 87/B5DD

        .al
        .autsiz
        .databank $7F

        ; Fills aMovementMap from the unit's tile with wR12 movement, a bucket queue: one list per
        ; amount left (heads at $7F894A, 4-byte entries of next and tile from $7F8A4A, wR3 the next
        ; free entry), taken from the most left down, so a tile's first value is its best.
        ; wR17 nonzero is a fixed cost per tile in place of the terrain's.

        ldx #64 - 2
        lda #$FFFF
        
          -
          sta $894A + (64 * 0),b,x
          sta $894A + (64 * 1),b,x
          sta $894A + (64 * 2),b,x
          sta $894A + (64 * 3),b,x
          dec x
          dec x
          bpl -

        lda #32
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc #32
        tay

        lda $18
        sep #$20
        sta aMovementMap,y
        rep #$20
        sta $04
        asl a
        tax
        lda #$0100
        sta $894A,b,x

        lda #$FFFF
        sta $894A,b + $100
        tya
        sta $894A,b + $102

        lda #$0104
        sta $06
        
          -
          lda $04
          cmp #7
          bcc _End

            asl 
            tax
            
              -
              lda $894A,b,x
              bmi +

                tax
                ldy $894A+2,b,x
                jsr rsSpreadMovementToNeighbours
                bra -

          +
          dec $04
          bra --
        
        _End
        rts

        .databank 0

        ; 87/B63F

    .endsection FloodFillMovementMapSection


    .section SpreadMovementToNeighboursSection

      .al
      .xl

      rsSpreadMovementToNeighbours ; 87/B63F

        .al
        .xl
        .autsiz
        .databank ?

        ; The four neighbours of a tile, with their movement costs.

        sep #$20
        phx
        lda $750A,b,y
        bne _B692
        lda $650A,b,y
        bmi _B692
        rep #$20
        lda #$FFC0
        jsr rsGetTileMovementCost
        sep #$20
        bmi _B692
        lda wR2
        sec
        sbc wR0
        bcc _B692
        beq _B692
        pha
        jsr rsCheckTileAreaRestriction
        pla
        bcc _B66A
        ora #$80

        _B66A
        sta $750A,b,y
        rep #$20
        and #$007F
        asl a
        tax
        lda $894A,b,x
        pha
        lda wR3
        sta $894A,b,x
        tax
        clc
        adc #$0004
        sta wR3
        pla
        sta $894A,b,x
        tya
        clc
        adc #$FFC0
        sta $894C,b,x
        sep #$20

        _B692
        lda $7549,b,y
        bne _B6E2
        lda $6549,b,y
        bmi _B6E2
        rep #$20
        lda #$FFFF
        jsr rsGetTileMovementCost
        sep #$20
        bmi _B6E2
        lda wR2
        sec
        sbc wR0
        bcc _B6E2
        beq _B6E2
        pha
        jsr rsCheckTileAreaRestriction
        pla
        bcc _B6BA
        ora #$80

        _B6BA
        sta $7549,b,y
        rep #$20
        and #$007F
        asl a
        tax
        lda $894A,b,x
        pha
        lda wR3
        sta $894A,b,x
        tax
        clc
        adc #$0004
        sta wR3
        pla
        sta $894A,b,x
        tya
        clc
        adc #$FFFF
        sta $894C,b,x
        sep #$20

        _B6E2
        lda $754B,b,y
        bne _B732
        lda $654B,b,y
        bmi _B732
        rep #$20
        lda #$0001
        jsr rsGetTileMovementCost
        sep #$20
        bmi _B732
        lda wR2
        sec
        sbc wR0
        bcc _B732
        beq _B732
        pha
        jsr rsCheckTileAreaRestriction
        pla
        bcc _B70A
        ora #$80

        _B70A
        sta $754B,b,y
        rep #$20
        and #$007F
        asl a
        tax
        lda $894A,b,x
        pha
        lda wR3
        sta $894A,b,x
        tax
        clc
        adc #$0004
        sta wR3
        pla
        sta $894A,b,x
        tya
        clc
        adc #$0001
        sta $894C,b,x
        sep #$20

        _B732
        lda $758A,b,y
        bne _B782
        lda $658A,b,y
        bmi _B782
        rep #$20
        lda #$0040
        jsr rsGetTileMovementCost
        sep #$20
        bmi _B782
        lda wR2
        sec
        sbc wR0
        bcc _B782
        beq _B782
        pha
        jsr rsCheckTileAreaRestriction
        pla
        bcc _B75A
        ora #$80

        _B75A
        sta $758A,b,y
        rep #$20
        and #$007F
        asl a
        tax
        lda $894A,b,x
        pha
        lda wR3
        sta $894A,b,x
        tax
        clc
        adc #$0004
        sta wR3
        pla
        sta $894A,b,x
        tya
        clc
        adc #$0040
        sta $894C,b,x
        sep #$20

        _B782
        plx
        rep #$20
        rts

        .databank 0

        ; 87/B786

    .endsection SpreadMovementToNeighboursSection


    .section SetRangeMapOriginSection

      .al
      .xl

      rsSetRangeMapOrigin ; 87/B786

        .al
        .autsiz
        .databank ?

        ; $14, $16 = the unit's tile.

        ; $14 = X pos
        ; $16 = Y pos

        lda $14
        sec
        sbc #$0020
        sta $1C

        lda $16
        sec
        sbc #$0020
        sta $1E
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc $1C
        sta $20
        rts

        .databank 0

      rsClearMovementMap ; 87/B7A2

        .al
        .autsiz
        .databank ?

        lda #`aMovementMap
        ldx #<>aMovementMap
        ldy #0
        jsl rlFillMapBuffer
        rts

        .databank 0

      rsClearRangeMap ; 87/B7B0

        .al
        .autsiz
        .databank ?

        lda #`aRangeMap
        ldx #<>aRangeMap
        ldy #0
        jsl rlFillMapBuffer
        rts

        .databank 0

      rsMarkUnitsOnRangeMap ; 87/B7BE

        .al
        .autsiz
        .databank $7F

        ; Marks each living, visible unit in aRangeMap: 1 for the selected unit's army and its allies (passable), $FF for enemies and neutrals (walls).

        ldx #(72 - 1) * size(word)
        
        -
        lda aDeploymentTable._State,x
        bit #DeploymentStateAlive
        beq _Next

          bit #DeploymentStateHidden
          bne _Next

            bit #DeploymentStateDefeated
            bne _Next

              lda aDeploymentTable._XTilePosition,x
              sec
              sbc $1C
              sta aAIAction.wTargetXPosition
              cmp #$0040
              bcs _Next

                lda aDeploymentTable._YTilePosition,x
                sec
                sbc $1E
                sta aAIAction.wTargetYPosition
                cmp #$0040
                bcs _Next

                  jsr rsGetRangeMapUnitMark

                  pha
                  lda aAIAction.wTargetYPosition
                  asl a
                  asl a
                  asl a
                  asl a
                  asl a
                  asl a
                  clc
                  adc aAIAction.wTargetXPosition
                  tay
                  pla
                  sep #$20
                  sta aRangeMap,y
                  rep #$20

        _Next
        dec x
        dec x
        bpl -

        rts

        .databank 0

      rsGetRangeMapUnitMark ; 87/B811

        .al
        .autsiz
        .databank ?

        phx
        lda aDeploymentTable._FactionSlot,x
        tax

        lda $442A,b
        bmi ++

          jsl rlGetFactionRelation
          plx
          cmp #AllegianceNeutral
          beq +

            cmp #AllegianceEnemy
            bne ++

          ; neutral, enemy
          +
          lda #$00FF
          rts

        ; own, allied
        +
        lda #1
        rts

        .databank 0

      rsMarkRangeMapBorders ; 87/B833

        .al
        .autsiz
        .databank ?

        ; Marks the edges of the map as walls.

        ; write map boundaries?

        lda wR14
        bmi +

          lda #$003F
          sec
          sbc wR14
          jsr rsMarkRangeMapColumnBorder

          lda wR14
          bne ++

        +
        eor #$FFFF
        inc a
        jsr rsMarkRangeMapColumnBorder
        
        +
        lda wCurrentChapter
        beq +

          lda wR15
          bmi _B86D

            lda #$003F
            bne ++

        +
        lda #$001F

        +
        sec
        sbc wR15
        jsr rsMarkRangeMapRowBorder

        lda wCurrentChapter
        beq _B86D

          lda wR15
          bne +

            _B86D
            lda wR15
            eor #$FFFF
            inc a
            jsr rsMarkRangeMapRowBorder
        
        +
        rts

        .databank 0

    .endsection SetRangeMapOriginSection


    .section MarkRangeMapColumnBorderSection

      .al
      .xl

      rsMarkRangeMapColumnBorder ; 87/B877

        .al
        .autsiz
        .databank ?

        ; write vertical boundaries?

        tay
        ldx #64
        
          -
          lda #$00FE
          sep #$20
          sta $654A,b,y
          rep #$20
          tya
          clc
          adc #64
          tay
          dec x
          bne -

        rts

        .databank 0

      rsMarkRangeMapRowBorder ; 87/B88F

        .al
        .autsiz
        .databank $7F

        ; write horizonal boundaries?

        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        tay

        sep #$20
        ldx #64
        
          -
          lda #$FE
          sta aRangeMap,y
          inc y
          dec x
          bne -

        rep #$20
        rts

        .databank 0

        ; 87/B8A7

    .endsection MarkRangeMapColumnBorderSection


    .section GetTileMovementCostSection

      .al
      .xl

      rsGetTileMovementCost ; 87/B8A7

        .al
        .xl
        .autsiz
        .databank ?

        phx
        phy
        sta wR0
        lda wR17
        bne _B8E6
        tya
        clc
        adc wR0
        clc
        adc wR16
        asl a
        tax
        lda $2400,b,x
        sta wR1
        and #$03FF
        tax
        lda $2000,b,x
        and #$00FF
        cmp #$001A
        bcc _B8CF
        lda #$0000

        _B8CF
        clc
        adc $442C,b
        tax
        lda $830000,x
        and #$00FF
        bit #$0080
        bne _B8E6
        asl a
        tax
        lda aTileMovementCosts,x

        _B8E6
        ply
        plx
        sta wR0
        cmp #$0000
        rts

        .databank 0

        ; 87/B8EE

    .endsection GetTileMovementCostSection


    .section TileMovementCostsSection

      .al
      .xl

      aTileMovementCosts ; 87/B8EE

        ; Read by rsGetTileMovementCost.

        .word $0007, $000A, $0014, $001E, $0028, $0032, $003C, $0046

        ; 87/B8FE

    .endsection TileMovementCostsSection


    .section CheckTileAreaRestrictionSection

      .al
      .xl

      rsCheckTileAreaRestriction ; 87/B8FE

        .as
        .xl
        .autsiz
        .databank ?

        lda wR17
        bne _B91A
        lda aAIAction.wMapPointer
        bne _B91A
        lda wR1+1
        and #$FC
        beq _B91A
        sta wR1+1
        and @l wAreaRestrictionBitfield
        cmp wR1+1
        beq _B91A
        sec
        rts


        _B91A
        clc
        rts

        .databank 0

        ; 87/B91C

      rsExpandAttackRangeNeighbors ; 87/B91C

        .as
        .xl
        .autsiz
        .databank ?

        lda $754A,b,y
        bpl _B925
        jml _BA0A


        _B925
        lda $654A,b,y
        beq _B92E
        jml _BA0A


        _B92E
        lda wR13
        and #$01
        beq _B978
        lda $750A,b,y
        bne _B945
        lda $650A,b,y
        cmp #$FE
        beq _B945
        lda #$80
        sta $750A,b,y

        _B945
        lda $758A,b,y
        bne _B956
        lda $658A,b,y
        cmp #$FE
        beq _B956
        lda #$80
        sta $758A,b,y

        _B956
        lda $7549,b,y
        bne _B967
        lda $6549,b,y
        cmp #$FE
        beq _B967
        lda #$80
        sta $7549,b,y

        _B967
        lda $754B,b,y
        bne _B978
        lda $654B,b,y
        cmp #$FE
        beq _B978
        lda #$80
        sta $754B,b,y

        _B978
        lda wR13
        and #$02
        bne _B982
        jml _BA0A


        _B982
        lda $7509,b,y
        bne _B993
        lda $6509,b,y
        cmp #$FE
        beq _B993
        lda #$80
        sta $7509,b,y

        _B993
        lda $750B,b,y
        bne _B9A4
        lda $650B,b,y
        cmp #$FE
        beq _B9A4
        lda #$80
        sta $750B,b,y

        _B9A4
        lda $7548,b,y
        bne _B9B5
        lda $6548,b,y
        cmp #$FE
        beq _B9B5
        lda #$80
        sta $7548,b,y

        _B9B5
        lda $754C,b,y
        bne _B9C6
        lda $654C,b,y
        cmp #$FE
        beq _B9C6
        lda #$80
        sta $754C,b,y

        _B9C6
        lda $7589,b,y
        bne _B9D7
        lda $6589,b,y
        cmp #$FE
        beq _B9D7
        lda #$80
        sta $7589,b,y

        _B9D7
        lda $758B,b,y
        bne _B9E8
        lda $658B,b,y
        cmp #$FE
        beq _B9E8
        lda #$80
        sta $758B,b,y

        _B9E8
        lda $74CA,b,y
        bne _B9F9
        lda $64CA,b,y
        cmp #$FE
        beq _B9F9
        lda #$80
        sta $74CA,b,y

        _B9F9
        lda $75CA,b,y
        bne _BA0A
        lda $65CA,b,y
        cmp #$FE
        beq _BA0A
        lda #$80
        sta $75CA,b,y

        _BA0A
        rts

        .databank 0

        ; 87/BA0B

      rlBuildFixedRangeMap ; 87/BA0B

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $87
        sep #$20
        lda #$7F
        pha
        rep #$20
        plb
        .databank $7F
        jsr rsSetRangeMapOrigin
        jsr rsClearMovementMap
        jsr rsClearRangeMap
        jsr rsMarkRangeMapBorders
        lda #$0065
        sta wR12
        lda #$000A
        sta wR17
        jsr rsFloodFillMovementMap
        lda #$0065
        sta wR2

        _BA35
        lda wR2
        asl a
        tax

        _BA39
        lda $894A,b,x
        bmi _BA47
        tax
        ldy $894C,b,x
        jsr rsMarkFixedRangeTile
        bra _BA39


        _BA47
        lda wR2
        sec
        sbc wR17
        sta wR2
        bpl _BA35
        plp
        plb
        .databank $7F
        clc
        rtl

        .databank 0

        ; 87/BA54

      rsMarkFixedRangeTile ; 87/BA54

        .al
        .xl
        .autsiz
        .databank ?

        sep #$20
        lda wR2
        cmp #$65
        beq _BA68
        cmp #$5B
        beq _BA6C
        cmp #$51
        beq _BA74

        _BA64
        lda #$80
        bra _BA7C


        _BA68
        lda #$01
        bra _BA7C


        _BA6C
        lda wR13
        and #$01
        bne _BA64
        bra _BA7A


        _BA74
        lda wR13
        and #$02
        bne _BA64

        _BA7A
        lda #$00

        _BA7C
        sta $754A,b,y
        rep #$20
        rts

        .databank 0

        ; 87/BA82

      rlMarkMaxRangeDiamond ; 87/BA82

        .al
        .xl
        .autsiz
        .databank ?

        ; Marks $FF on every empty tile within 10 of the unit (another army's unit with a Silence, Sleep, Berserk or Thief staff, seen on the player's phase).

        phb
        php
        phk
        plb
        .databank $87
        sep #$20
        lda #$7F
        pha
        rep #$20
        plb
        .databank $7F
        ldx #$0000

        _BA91
        lda aMaxRangeDiamondRows,x
        beq _BAB7
        tay
        lda aMaxRangeDiamondRows+2,x
        inc x
        inc x
        inc x
        inc x
        phx
        tax
        phx
        phy

        _BAA4
        jsr rsMarkRangeTileIfEmpty
        inc x
        dec y
        bne _BAA4
        ply
        plx

        _BAAD
        jsr rsMarkRangeTileIfEmpty
        dec x
        dec y
        bne _BAAD
        plx
        bra _BA91


        _BAB7
        plp
        plb
        .databank ?
        clc
        rtl

        .databank 0

        ; 87/BABB

      rsMarkRangeTileIfEmpty ; 87/BABB

        .al
        .xl
        .autsiz
        .databank ?

        sep #$20
        lda $754A,b,x
        bne _BACE
        lda $654A,b,x
        cmp #$FE
        beq _BACE
        lda #$FF
        sta $754A,b,x

        _BACE
        rep #$20
        rts

        .databank 0

        ; 87/BAD1

    .endsection CheckTileAreaRestrictionSection


    .section MaxRangeDiamondRowsSection

      .al
      .xl

      aMaxRangeDiamondRows ; 87/BAD1

        ; Read by rlMarkMaxRangeDiamond: per row, a half-width and the row's centre index in aMovementMap, 1 to 11 to 1 (radius 10).

        .word $0001, $05A0, $0002, $05E0, $0003, $0620, $0004, $0660
        .word $0005, $06A0, $0006, $06E0, $0007, $0720, $0008, $0760
        .word $0009, $07A0, $000A, $07E0, $000B, $0820, $000A, $0860
        .word $0009, $08A0, $0008, $08E0, $0007, $0920, $0006, $0960
        .word $0005, $09A0, $0004, $09E0, $0003, $0A20, $0002, $0A60
        .word $0001, $0AA0, $0000

        ; 87/BB27

    .endsection MaxRangeDiamondRowsSection


    .section CheckSelectedUnitCannotMoveSection

      .al
      .xl

      rlCheckSelectedUnitCannotMove ; 87/BB27

        .al
        .xl
        .autsiz
        .databank ?

        ; Carry set if none of the four tiles next to the unit's (the centre of aMovementMap) is one it can move to (1-$7F).

        sep #$20
        lda $7F7D2A
        bmi _BB31
        bne _BB4C

        _BB31
        lda $7F7DAA
        bmi _BB39
        bne _BB4C

        _BB39
        lda $7F7D69
        bmi _BB41
        bne _BB4C

        _BB41
        lda $7F7D6B
        bmi _BB49
        bne _BB4C

        _BB49
        sec
        bra _BB4D


        _BB4C
        clc

        _BB4D
        rep #$20
        rtl

        .databank 0

        ; 87/BB50

    .endsection CheckSelectedUnitCannotMoveSection


    .section DangerZoneHelpersSection

      .al
      .xl

      rlBuildDangerZoneMap

        .al
        .xl
        .autsiz
        .databank ?

        ; Builds the global enemy danger zone in aUnitMap ($7FA54A, 64x64):
        ; $80 = enemy weapon or siege attack range, $FF = enemy offensive staff-only range.

        phb
        php
        phx
        phy

        lda wSelectedUnitDataRAMPointer,b
        pha
        lda wMapScratch,b
        pha
        lda $06
        pha
        lda $08
        pha
        lda $14
        pha
        lda $16
        pha
        lda $18
        pha
        lda $1A
        pha
        lda $1C
        pha
        lda $1E
        pha
        lda $20
        pha
        lda $22
        pha
        lda @l aAIAction.wMapPointer
        pha
        lda @l aAIAction.wTargetCount
        pha
        lda @l aAIAction.wTargetXPosition
        pha
        lda @l aAIAction.wTargetYPosition
        pha

        sep #$20
        lda #$7F
        pha
        rep #$20
        plb
        .databank $7F

        lda #`aUnitMap
        ldx #<>aUnitMap
        ldy #$0000
        jsl rlFillMapBuffer

        lda @l wCurrentChapter
        beq +
        lda #$0040
        bra ++
        +
        lda #$0020
        +
        sta wMapScratch,b

        ldx #(72 - 1) * 2

        _UnitLoop
        lda @l aDeploymentTable._State,x
        bit #DeploymentStateAlive
        bne +
        jmp _NextUnit
        +
        bit #DeploymentStateHidden
        beq +
        jmp _NextUnit
        +
        bit #DeploymentStateDefeated
        beq +
        jmp _NextUnit
        +

        phx
        lda @l aDeploymentTable._FactionSlot,x
        sta aAIAction.wMapPointer
        tax
        lda wActiveFactionSlot,b
        jsl rlGetFactionRelation
        plx
        cmp #AllegianceEnemy
        beq +
        jmp _NextUnit
        +

        lda @l aDeploymentTable._UnitRAMPointer,x
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitStatus
        cmp #StatusSleep
        bne +
        jmp _NextUnit
        +

        jsl rlGetInventoryWeaponsRangeFlags
        ; A = weapon range flags (bit 0: rng 1, bit 1: rng 2, bit 2: rng 3-10)
        ; Y = offensive staff flags (bit 2: rng 1-10)
        bne _HasWeaponOrStaff
        tya
        bne +
        jmp _NextUnit
        +
        lda #$0000
        _HasWeaponOrStaff
        phx
        pha                             ; stack: weaponFlags
        phy                             ; stack: weaponFlags, staffFlags

        lda @l aDeploymentTable._XTilePosition,x
        sta $14
        lda @l aDeploymentTable._YTilePosition,x
        sta $16

        ; Normal melee / 2-range weapons
        lda 3,s                         ; weaponFlags
        bit #$0003
        beq _CheckSiege

        jsl rlGetSelectedUnitMovementCostPointer
        sta aAIAction.wTargetCount
        jsl rlGetSelectedUnitTotalFieldMovement
        sta $18
        stz $1A
        jsl rlBuildSelectedUnitMovementMap

        ldx #$0100

        _QueueLoop
        cpx $06
        beq _CheckSiege
        ldy $894C,b,x
        lda aMovementMap,y
        and #$00FF
        bit #$0080
        bne _QueueNext
        cpy #$0820
        beq +
        lda aRangeMap,y
        and #$00FF
        bne _QueueNext
        +
        tya
        and #$003F
        clc
        adc $1C
        sta aAIAction.wTargetXPosition
        tya
        and #$0FC0
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        clc
        adc $1E
        sta aAIAction.wTargetYPosition

        lda 3,s                         ; weaponFlags
        bit #$0001
        beq +
        jsr rsDangerZoneMarkRange1
        +
        lda 3,s                         ; weaponFlags
        bit #$0002
        beq _QueueNext
        jsr rsDangerZoneMarkRange2

        _QueueNext
        inx
        inx
        inx
        inx
        bra _QueueLoop

        _CheckSiege
        lda 3,s                         ; weaponFlags
        bit #$0004
        beq _CheckStaff
        lda #$0003
        sta $18
        lda #$0080
        sta $1A
        jsr rsDangerZoneMarkDiamond

        _CheckStaff
        lda 1,s                         ; staffFlags
        bit #$0004
        beq _DoneUnit
        lda #$0001
        sta $18
        lda #$00FF
        sta $1A
        jsr rsDangerZoneMarkDiamond

        _DoneUnit
        pla                             ; staffFlags
        pla                             ; weaponFlags
        plx

        _NextUnit
        dex
        dex
        bmi +
        jml _UnitLoop
        +

        pla
        sta @l aAIAction.wTargetYPosition
        pla
        sta @l aAIAction.wTargetXPosition
        pla
        sta @l aAIAction.wTargetCount
        pla
        ; Set aAIAction.wMapPointer = 1 so staff-only ($FF) pulses cyan/teal
        lda #$0001
        sta @l aAIAction.wMapPointer
        pla
        sta $22
        pla
        sta $20
        pla
        sta $1E
        pla
        sta $1C
        pla
        sta $1A
        pla
        sta $18
        pla
        sta $16
        pla
        sta $14
        pla
        sta $08
        pla
        sta $06
        pla
        sta wMapScratch,b
        pla
        sta wSelectedUnitDataRAMPointer,b

        ply
        plx
        plp
        plb
        rtl

        .databank $7F

      rsDangerZoneMarkRange1

        .al
        .xl
        .autsiz
        .databank $7F

        phx
        lda aAIAction.wTargetXPosition
        ldy aAIAction.wTargetYPosition
        dey
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        ldy aAIAction.wTargetYPosition
        iny
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        dec a
        ldy aAIAction.wTargetYPosition
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        inc a
        ldy aAIAction.wTargetYPosition
        jsr rsDangerZoneMarkWeaponTile
        plx
        rts

      rsDangerZoneMarkRange2

        .al
        .xl
        .autsiz
        .databank $7F

        phx
        lda aAIAction.wTargetXPosition
        ldy aAIAction.wTargetYPosition
        dey
        dey
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        ldy aAIAction.wTargetYPosition
        iny
        iny
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        dec a
        dec a
        ldy aAIAction.wTargetYPosition
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        inc a
        inc a
        ldy aAIAction.wTargetYPosition
        jsr rsDangerZoneMarkWeaponTile

        lda aAIAction.wTargetXPosition
        dec a
        ldy aAIAction.wTargetYPosition
        dey
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        inc a
        ldy aAIAction.wTargetYPosition
        dey
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        dec a
        ldy aAIAction.wTargetYPosition
        iny
        jsr rsDangerZoneMarkWeaponTile
        lda aAIAction.wTargetXPosition
        inc a
        ldy aAIAction.wTargetYPosition
        iny
        jsr rsDangerZoneMarkWeaponTile
        plx
        rts

      rsDangerZoneMarkWeaponTile

        .al
        .xl
        .autsiz
        .databank $7F

        ; A = X tile, Y = Y tile
        cmp #$0040
        bcs _Skip
        cpy wMapScratch,b
        bcs _Skip
        pha
        tya
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc 1,s
        tax
        pla
        sep #$20
        lda #$80
        sta aUnitMap,x
        rep #$20

        _Skip
        rts

      rsDangerZoneMarkDiamond

        .al
        .xl
        .autsiz
        .databank $7F

        ; $14 = unit X, $16 = unit Y, $18 = minRange (1 or 3), $1A = value ($80 or $FF)

        lda #$FFF6                      ; dy = -10
        sta $20

        _DyLoop
        lda $20
        bpl +
        eor #$FFFF
        inc a
        +
        sta $22                         ; abs(dy)
        lda #$000A
        sec
        sbc $22
        sta $1C                         ; maxDx = 10 - abs(dy)
        eor #$FFFF
        inc a                           ; dx = -maxDx

        _DxLoop
        pha                             ; stack: dx
        bpl +
        eor #$FFFF
        inc a
        +
        clc
        adc $22                         ; abs(dx) + abs(dy)
        cmp $18
        bcc _NextDx

        lda 1,s
        clc
        adc $14
        cmp #$0040
        bcs _NextDx
        sta aAIAction.wTargetXPosition

        lda $20
        clc
        adc $16
        cmp wMapScratch,b
        bcs _NextDx
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc aAIAction.wTargetXPosition
        tax
        sep #$20
        lda $1A
        cmp #$FF
        bne +
        lda aUnitMap,x
        bne ++
        lda #$FF
        +
        sta aUnitMap,x
        +
        rep #$20

        _NextDx
        pla                             ; dx
        inc a
        cmp $1C
        bmi _DxLoop
        beq _DxLoop

        inc $20
        lda $20
        cmp #$000B
        bmi _DyLoop
        rts

        .databank 0

      rlGetRangeOverlayTileValue

        .al
        .xl
        .autsiz
        .databank ?

        ; In: wTempVariable1,b = X tile, wTempVariable2,b = Y tile.
        ; Out: A = $0000..$00FF range overlay value (Z set if 0). Preserves Y and wR0.

        lda wUnitSelectedFlag,b
        bne _UnitSelected

        _DangerZoneOnly
        lda wTempVariable1,b
        cmp #$0040
        bcs _Zero
        lda wTempVariable2,b
        cmp #$0040
        bcs _Zero
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc wTempVariable1,b
        tax
        lda @l aUnitMap,x
        and #$00FF
        rtl

        _Zero
        lda #$0000
        rtl

        _UnitSelected
        lda wTempVariable2,b
        cmp wMovementMapWindowTop,b
        bcc _CheckDZ
        cmp wMovementMapWindowBottom,b
        bcs _CheckDZ
        lda wTempVariable1,b
        cmp wMovementMapWindowLeft,b
        bcc _CheckDZ
        cmp wMovementMapWindowRight,b
        bcs _CheckDZ

        sec
        sbc wMovementMapWindowRight,b
        and #$003F
        sta wMapScratch,b
        lda wTempVariable2,b
        sec
        sbc wMovementMapWindowBottom,b
        and #$003F
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc wMapScratch,b
        tax
        lda @l aMovementMap,x
        and #$00FF
        beq _CheckDZ

        bit #$0080
        bne _RetA
        pha
        lda wMapSystemFlags,b
        bit #$0100
        beq _PopRetA
        lda wTempVariable1,b
        cmp #$0040
        bcs _PopRetA
        lda wTempVariable2,b
        cmp #$0040
        bcs _PopRetA
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc wTempVariable1,b
        tax
        lda @l aUnitMap,x
        and #$00FF
        beq _PopRetA
        lda @l aAIAction.wMapPointer
        bne _PopRetA
        pla
        lda #$0081
        rtl

        _PopRetA
        pla

        _RetA
        ora #$0000
        rtl

        _CheckDZ
        lda wMapSystemFlags,b
        bit #$0100
        bne +
        jmp _Zero
        +
        jmp _DangerZoneOnly

        .databank 0

    .endsection DangerZoneHelpersSection


