; Talk events: whether a talk event is available, and the conditions it can
; check (always, never, or enough money).

    .section GetChapterTalkEventsPointerSection

      .al
      .xl

      rlGetChapterTalkEventsPointer ; 81/B4E4

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phy

        lda lChapterEventDataPointer+1,b
        sta lR18+1

        ldy lChapterEventDataPointer,b
        sep #$20
        lda lChapterEventDataPointer+2,b
        pha
        rep #$20
        plb

        lda structChapterEventData.TalkEventsPointer,b,y
        sta lR18

        ply
        plp
        plb
        rtl

        .databank 0

        ; 81/B503

    .endsection GetChapterTalkEventsPointerSection


    .section CheckTalkEventEntryAvailableSection

      .al
      .xl

      rlCheckTalkEventEntryAvailable ; 87/9E42

        .al
        .autsiz
        .databank ?

        ; Returns SEC if a talk entry is possible
        ; Returns the CostsMoneyFlag in A

        phb
        phk 
        plb
        phx
        phy

        lda wR0
        pha
        lda wR1
        pha
        lda lR18
        pha
        lda lR18+1
        pha

        jsl rlGetChapterTalkEventsPointer

        lda lR18
        beq _End

          ldy wSelectedUnitDataRAMPointer,b

          lda wRoutineVariable1,b
          sta wSelectedUnitDataRAMPointer,b
          jsl rlGetSelectedUnitCharacterID
          sta wR1

          sty wSelectedUnitDataRAMPointer,b

          jsl rlGetSelectedUnitCharacterID
          sta wR0

          ldy lR18
          sep #$20
          lda lR18+2
          pha
          rep #$20
          plb
          
          _Loop
          lda structChapterTalkEventEntry.Chapter,b,y
          cmp #$FFFF
          beq _CLC

            pha

            lda structChapterTalkEventEntry.Flag,b,y
            and #$00FF
            sta wEventEngineParameter1,b

            pla

            jsl rlCheckIfEventFlagOfSpecifiedChapterSet
            bcs _Next

              lda structChapterTalkEventEntry.ActiveUnit,b,y
              cmp #$FFFF
              beq +

                cmp wR0
                bne _Next
              
              +
              lda structChapterTalkEventEntry.TargetUnit,b,y
              cmp wR1
              bne _Next

                ; This is a routine index and not a flag, but a flag simplifies things.
                lda structChapterTalkEventEntry.CostsMoneyFlag,b,y
                and #$00FF
                asl a
                tax
                jsr (aTalkEventRoutinePointers,x)
                bcs _SEC

            _Next
            tya
            clc
            adc #size(structChapterTalkEventEntry)
            tay
            bra _Loop

          _CLC
          clc
        
        _End
        plx
        stx lR18+1
        plx
        stx lR18
        plx
        stx wR1
        plx
        stx wR0

        ply
        plx
        plb
        rtl

        _SEC
        txa
        lsr a
        sec
        bra _End

        .databank 0

      aTalkEventRoutinePointers ; 87/9ED4

        .word <>rsTalkEventRoutineAlways
        .word <>rsTalkEventRoutineCheckMoney

      rsTalkEventRoutineAlways ; 87/9ED8

        .al
        .autsiz
        .databank ?

        sec
        rts

        .databank 0

      rsTalkEventRoutineNever ; 87/9EDA

        .al
        .autsiz
        .databank ?

        clc
        rts

        .databank 0

      rsTalkEventRoutineCheckMoney ; 87/9EDC

        .al
        .autsiz
        .databank ?

        jsl rlGetSelectedUnitMoney
        cmp #10000
        bcc rsTalkEventRoutineNever
        bra rsTalkEventRoutineAlways

        .databank 0

        ; 87/9EE7

    .endsection CheckTalkEventEntryAvailableSection


    .section TalkIndicatorsSection

      .al
      .xl

      ; aTalkPartners (include/wram/Bank7F.h): up to 10 partner unit RAM pointers

      aTalkSeparatorText
        .enc "SJIS"
        .text "・"
        .word $0000
        .enc "none"

      aStatusScreenPlusNTexts
        .enc "SJIS"
        .text "＋１"
        .word $0000
        .text "＋２"
        .word $0000
        .text "＋３"
        .word $0000
        .text "＋４"
        .word $0000
        .text "＋５"
        .word $0000
        .text "＋６"
        .word $0000
        .text "＋７"
        .word $0000
        .text "＋８"
        .word $0000
        .text "＋９"
        .word $0000
        .enc "none"

      rsIsSelectedUnitAliveAndFree

        .al
        .xl
        .autsiz
        .databank ?

        ; Carry set if wSelectedUnitDataRAMPointer is nonzero, not UnitStateDead, and not StatusCaptive.
        lda wSelectedUnitDataRAMPointer,b
        beq _DeadOrCaptive
        jsl rlGetSelectedUnitStates
        bit #UnitStateDead
        bne _DeadOrCaptive
        jsl rlGetSelectedUnitStatus
        cmp #StatusCaptive
        beq _DeadOrCaptive
        sec
        rts

        _DeadOrCaptive
        clc
        rts

      rlCollectUnitTalkPartners

        .al
        .xl
        .autsiz
        .databank ?

        ; In: wSelectedUnitDataRAMPointer = player unit RAM pointer.
        ; Out: A = count (0..10), @l aTalkPartners+2*i = unique living partner RAM pointers.

        phb
        php
        phk
        plb
        .databank $85
        phx
        phy
        lda wSelectedUnitDataRAMPointer,b
        pha                             ; 3,s = unitA RAM pointer
        lda wRoutineVariable1,b
        pha                             ; 1,s = saved wRoutineVariable1
        lda #$0000
        pha                             ; 1,s = count (shifts above: 3,s=wRV1, 5,s=unitA)

        ; Step A: Event-script TalkTarget
        jsl rlGetSelectedUnitLivingTalkTarget
        beq _ScanDeployment
        jsl rlGetUnitRAMDataPointerByID
        jsr rsIsSelectedUnitAliveAndFree
        bcc _ScanDeployment
        lda wSelectedUnitDataRAMPointer,b
        sta @l aTalkPartners
        lda #$0001
        sta 1,s

        _ScanDeployment
        ldx #$0000

        _DeployLoop
        lda 5,s
        sta wSelectedUnitDataRAMPointer,b
        lda @l aDeploymentTable._State,x
        bit #DeploymentStateAlive
        beq _NextDeploy
        bit #DeploymentStateDefeated
        bne _NextDeploy
        lda @l aDeploymentTable._UnitRAMPointer,x
        beq _NextDeploy
        cmp 5,s
        beq _NextDeploy
        sta wSelectedUnitDataRAMPointer,b
        jsr rsIsSelectedUnitAliveAndFree
        bcc _NextDeploy
        lda wSelectedUnitDataRAMPointer,b
        sta wRoutineVariable1,b
        lda 5,s
        sta wSelectedUnitDataRAMPointer,b
        jsl rlCheckTalkEventEntryAvailable
        bcc _NextDeploy

        ; Deduplicate against aTalkPartners .. aTalkPartners + 2*count
        lda wRoutineVariable1,b
        ldy #$0000

        _DedupLoop
        tya
        cmp 1,s
        bcs _AppendPartner
        phx
        tya
        asl a
        tax
        lda @l aTalkPartners,x
        plx
        cmp wRoutineVariable1,b
        beq _NextDeploy
        iny
        bra _DedupLoop

        _AppendPartner
        lda 1,s
        cmp #$000A
        bcs _NextDeploy
        asl a
        phx
        tax
        lda wRoutineVariable1,b
        sta @l aTalkPartners,x
        plx
        lda 1,s
        inc a
        sta 1,s

        _NextDeploy
        inx
        inx
        cpx #$0090
        bcc _DeployLoop

        pla                             ; A = count
        plx
        stx wRoutineVariable1,b
        plx
        stx wSelectedUnitDataRAMPointer,b
        ply
        plx
        plp
        plb
        rtl

      rlDrawStatusScreenTalkPartners

        .al
        .xl
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        .databank $85
        phx
        phy
        lda @l wSelectedUnitDataRAMPointer
        pha                             ; saved unitRAM

        jsl rlCollectUnitTalkPartners   ; A = count, aTalkPartners = partners
        pha                             ; 1,s = count
        lda #$2000
        sta aCurrentTilemapInfo,b

        lda 1,s
        bne _AtLeastOne

        ; 0 partners: None
        lda #(`aStatusScreenNoneText)<<8
        sta lR18+1
        lda #<>aStatusScreenNoneText
        sta lR18
        ldx #$2208
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusTalkPartner
        .endif
        jmp _DoneStatusTalk

        _AtLeastOne
        cmp #$0001
        bne _TwoOrMore

        ; 1 partner: draw full name in slot
        lda @l aTalkPartners
        sta @l wSelectedUnitDataRAMPointer
        jsl rlGetSelectedUnitNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        ldx #$2208
        .if LANG == "jpn"
          jsl rlDrawMenuTextLine
        .else
          jsl rlVWFDrawStatusTalkPartner
        .endif
        jmp _DoneStatusTalk

        _TwoOrMore
        ; Draw partner[0] at $2208
        lda @l aTalkPartners
        sta @l wSelectedUnitDataRAMPointer
        jsl rlGetSelectedUnitNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        .if LANG == "jpn"
          jsl rlGetMenuTextStringLength
        .else
          jsl rlMeasureToneNameWidth
        .endif
        lda 1,s
        cmp #$0002
        beq +
        lda #$0004
        bra ++
        +
        lda #$0005
        +
        cmp wR10
        bcc +
        lda wR10
        +
        cmp #$0001
        bcs +
        lda #$0001
        +
        pha                             ; 1,s = w1, 3,s = count
        ldy #$0000
        ldx #$2208
        .if LANG == "jpn"
          jsl rlDrawStatusTalkNameCappedJP
        .else
          jsl rlVWFDrawStatusTalkPartnerSlice
        .endif

        ; Draw "・" at $2200 | (8 + w1)
        lda #$0008
        clc
        adc 1,s
        ora #$2200
        tax
        lda #(`aTalkSeparatorText)<<8
        sta lR18+1
        lda #<>aTalkSeparatorText
        sta lR18
        jsl rlDrawMenuTextLine

        ; Draw partner[1] at $2200 | (9 + w1), max width = 8 - w1 (or 7 - w1 if count >= 3? Keep 8 - w1, since col=9+8=17, +N at 17..18!)
        lda @l aTalkPartners + 2
        sta @l wSelectedUnitDataRAMPointer
        jsl rlGetSelectedUnitNamePointer
        lda lRoutineVariable,b
        sta lR18
        lda lRoutineVariable+1,b
        sta lR18+1
        .if LANG == "jpn"
          jsl rlGetMenuTextStringLength
        .else
          jsl rlMeasureToneNameWidth
        .endif
        lda #$0008
        sec
        sbc 1,s                         ; 8 - w1
        tax
        lda 3,s
        cmp #$0003
        txa
        bcc +
        ; Reserve 1 extra tile if w1==4 so col+w2 <= 17 (leaving 17..18 for +N)
        cmp #$0004
        bcc +
        lda #$0003
        +
        cmp wR10
        bcc +
        lda wR10
        +
        cmp #$0001
        bcs +
        lda #$0001
        +
        pha                             ; 1,s = w2, 3,s = w1, 5,s = count
        lda 3,s
        tay                             ; Y = tile offset w1 in aVWFStatusTalkSlot
        lda #$0009
        clc
        adc 3,s
        ora #$2200
        tax                             ; X = $2200 | (9 + w1)
        lda 1,s                         ; A = w2
        .if LANG == "jpn"
          jsl rlDrawStatusTalkNameCappedJP
        .else
          jsl rlVWFDrawStatusTalkPartnerSlice
        .endif

        ; If count >= 3, draw "+N" at $2200 | (9 + w1 + w2)
        lda 5,s
        cmp #$0003
        bcc _PopWidths
        sec
        sbc #$0002
        cmp #$000A
        bcc +
        lda #$0009
        +
        dec a                           ; 0..8
        asl a
        sta wR0
        asl a
        clc
        adc wR0                         ; * 6 bytes per entry
        clc
        adc #<>aStatusScreenPlusNTexts
        sta lR18
        lda #(`aStatusScreenPlusNTexts)<<8
        sta lR18+1
        lda #$0009
        clc
        adc 3,s
        clc
        adc 1,s
        ora #$2200
        tax
        jsl rlDrawMenuTextLine

        _PopWidths
        pla                             ; w2
        pla                             ; w1

        _DoneStatusTalk
        pla                             ; count
        pla
        sta @l wSelectedUnitDataRAMPointer
        ply
        plx
        plp
        plb
        rtl

      .if LANG == "jpn"

        rlDrawStatusTalkNameCappedJP

          .al
          .xl
          .autsiz
          .databank ?

          ; A = max tiles (SJIS chars), X = row/col, lR18 = SJIS ptr.
          ; The capped copy is built in 32 bytes of stack (bank 0), wR1 = its start.
          phb
          php
          rep #$30
          sta wR0
          tsc
          sec
          sbc #$0020
          tcs
          inc a
          sta wR1
          lda wR0
          phx
          phy
          asl a                         ; max bytes (2 per fullwidth char)
          cmp #$001E                    ; leave room for the terminator
          bcc +
          lda #$001E
          +
          sta wR0
          ldy #$0000

          _CopyJP
          cpy wR0
          bcs _TermJP
          lda [lR18],y
          beq _TermJP
          cmp #$000A
          beq _TermJP
          and #$00FF
          cmp #$000A
          beq _TermJP
          tya
          clc
          adc wR1
          tax
          lda [lR18],y
          sta @l $000000,x
          iny
          iny
          bra _CopyJP

          _TermJP
          tya
          clc
          adc wR1
          tax
          lda #$0000
          sta @l $000000,x
          sta lR18+1                    ; bank 0
          lda wR1
          sta lR18
          ply
          plx
          jsl rlDrawMenuTextLine
          rep #$30
          tsc
          clc
          adc #$0020
          tcs
          plp
          plb
          rtl

      .else

        rlMeasureToneNameWidth

          .al
          .xl
          .autsiz
          .databank ?

          jsl rlVWFToneName
          jsl rlGetMenuTextStringLength
          rtl

      .endif

        .databank 0

    .endsection TalkIndicatorsSection
