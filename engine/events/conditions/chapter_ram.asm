; Chapter event conditions (engine/events/chapter_events.asm):
; The chapter event RAM data (aChapterEventRAMData), the permanent event flags, and
; running a chapter's opening and map event conditions (rlRunChapterEventConditions).
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventRAMDataSection

      .al
      .xl


      rlInitiateChapterEventRAMData ; 86/8079

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb

        ldx #33

        sep #$20
        lda #0

          -
          sta bEventStatus,b,x
          dec x
          bpl -

        rep #$20

        ldx #size(aPermanentEventFlags) + size(aChapterEventRAMData) -1
        sep #$20
        lda #0
        
          -
          sta aPermanentEventFlags,x
          dec x
          bpl -

        rep #$20

        lda #0
        sta $7E52EE

        lda #(`aChapterEventRAMData)<<8
        sta lR18+1
        lda #<>aChapterEventRAMData
        sta lR18
        lda #len(aChapterEventRAMData._Entry)
        sta wR0
        lda #size(aChapterEventRAMData._Entry[0])
        sta wR1
        jsl rlBuildRAMStructHeader

        plp
        plb
        rtl

        .databank 0

      rlSetPermanentEventFlag ; 86/80BE

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        cmp #256
        bcs +

          pha

          lsr a
          lsr a
          lsr a
          tay

          sep #$20
          lda #`aPermanentEventFlags
          pha
          rep #$20
          plb

          .databank `aPermanentEventFlags

          pla
          and #$0007
          tax
          sep #$20
          lda aPermanentEventFlags,y
          ora aSetPermanentEventFlagMask,x
          sta aPermanentEventFlags,y
          rep #$20

        +
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      aSetPermanentEventFlagMask ; 86/80EE

        .byte $01
        .byte $02
        .byte $04
        .byte $08
        .byte $10
        .byte $20
        .byte $40
        .byte $80

      rlUnsetPermanentEventFlag ; 86/80F6

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        cmp #256
        bcs +

          pha

          lsr a
          lsr a
          lsr a
          tay

          sep #$20
          lda #`aPermanentEventFlags
          pha
          rep #$20
          plb

          .databank `aPermanentEventFlags

          pla
          and #$0007
          tax
          sep #$20
          lda aPermanentEventFlags,y
          and aUnsetPermanentEventFlagMask,x
          sta aPermanentEventFlags,y
          rep #$20

        +
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      aUnsetPermanentEventFlagMask ; 86/8126

        .byte $FE
        .byte $FD
        .byte $FB
        .byte $F7
        .byte $EF
        .byte $DF
        .byte $BF
        .byte $7F

      rlCheckPermanentEventFlagSet ; 86/812E

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        cmp #256
        bcs +

          pha

          lsr a
          lsr a
          lsr a
          tay

          sep #$20
          lda #`aPermanentEventFlags
          pha
          rep #$20
          plb

          .databank `aPermanentEventFlags

          pla
          and #$0007
          tax
          lda aPermanentEventFlags,y
          and #$00FF
          and aCheckPermanentEventFlagSetMask,x
          bne ++

        +
        ply
        plx
        plp
        plb
        clc
        rtl
        
        +
        ply
        plx
        plp
        plb
        sec
        rtl

        .databank 0

      aCheckPermanentEventFlagSetMask ; 86/8163

        .byte $01
        .byte $02
        .byte $04
        .byte $08
        .byte $10
        .byte $20
        .byte $40
        .byte $80

      rlTryRunEventConditionCommand ; 86/816B

        .al
        .autsiz
        .databank ?

        ; Runs one event condition command at Y unless terminated by $FFFF

        lda $0000,b,y
        cmp #$FFFF
        beq +

          jsr rsRunEventConditionCommand

        +
        rtl

        .databank 0

      rlBeginChapterEvents ; 86/8177

        .al
        .autsiz
        .databank ?

        ; Creates a struct in RAM with the header data, grabs the opening
        ; event pointer and runs it.

        ; Input:
        ; lR18 = Chapter event header pointer

        phb
        php
        phk
        plb
        phy

        lda #1
        tsb bEventStatus,b

        lda #(`aChapterEventRAMData)<<8
        sta lStructPointer2+1,b
        lda #<>aChapterEventRAMData
        sta lStructPointer2,b
        lda #(`aDefaultChapterRAMData)<<8
        sta lStructPointer1+1,b
        lda #<>aDefaultChapterRAMData
        sta lStructPointer1,b
        jsl rlAppendNewStructEntry

        jsl rlGetLatestStructEntryPointer

        ldy lStructPointer1,b

        sep #$20
        lda lStructPointer1+2,b
        pha
        rep #$20
        plb

        lda [lR18]
        sta structChapterEventRAMEntry.Chapter,b,y
        lda lR18
        sta structChapterEventRAMEntry.EventPointer,b,y
        lda lR18+1
        sta structChapterEventRAMEntry.EventPointer+1,b,y

        phk
        plb

        lda lStructPointer1+1,b
        sta lChapterEventRAMDataEntryPointer+1,b
        lda lStructPointer1,b
        sta lChapterEventRAMDataEntryPointer,b
        jsl rlRunChapterOpeningEvents

        lda #1
        trb bEventStatus,b

        lda wEventEngineFlags,b
        bit #$0008
        bne +

        ply
        plp
        plb
        clc

        -
        rtl

        +
        ply
        plp
        plb
        sec
        bra -

        .databank 0

      aDefaultChapterRAMData ; 86/81E8

        .word 0
        .long 0
        .word 0
        .fill 10, 0

      rlRemoveChapterRAMStruct ; 86/81F9

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb

        jsl rlGetSpecifiedChaptersRAMPointer
        bcs +

          sta wStructIndex,b
          lda #(`aChapterEventRAMData)<<8
          sta lStructPointer2+1,b
          lda #<>aChapterEventRAMData
          sta lStructPointer2,b
          jsl rlRemoveRAMStructEntryByID

          plp
          plb
          clc
          rtl

        +
        plp
        plb
        sec
        rtl

        .databank 0

      rlEventEngineUnusedStub ; 86/821E

        .al
        .autsiz
        .databank ?

        ; Unreferenced stub (rtl)

        rtl

        .databank 0

      rlGetSpecifiedChaptersRAMPointer ; 86/821F

        .al
        .autsiz
        .databank ?

        ; I assume they were planning on leaving all chapter RAM data, so
        ; they could check temp flags in later chapters. Or the planned on a free roam mode like Gaiden
        ; and didnt want you to trigger eg. Ch1s brave axe event if you are currently in a Ch5 state.
        ; This routine is mostly useless and will only get the active chapters pointer back.
        ; If the specified chapter matches the current one, return CLC, else SEC.
        ; Always fills lChapterEventRAMDataEntryPointer

        ; Input:
        ; A = ChapterID

        phb
        php
        phk
        plb
        phx

        sta wEventEngineParameter3,b
        lda #(`aChapterEventRAMData)<<8
        sta lStructPointer2+1,b
        lda #<>aChapterEventRAMData
        sta lStructPointer2,b
        ldx #1

        -
        stx wStructIndex,b

        jsl rlGetRAMStructEntryPointerByStructIndex
        bcs _SEC

        lda lStructPointer1,b
        sta lChapterEventRAMDataEntryPointer,b
        lda lStructPointer1+1,b
        sta lChapterEventRAMDataEntryPointer+1,b
        jsl rlGetEventChapterID
        cmp wEventEngineParameter3,b
        beq _CLC

        inc x
        bra -

        _SEC
        lda #0
        plx
        plp
        plb
        sec
        
        -
        rtl
        
        _CLC
        txa
        plx
        plp
        plb
        clc
        bra -

        .databank 0

      rlGetChapterEventRAMEntryPointerByID ; 86/8266

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb

        sta wStructIndex,b
        lda #(`aChapterEventRAMData)<<8
        sta lStructPointer2+1,b
        lda #<>aChapterEventRAMData
        sta lStructPointer2,b
        jsl rlGetRAMStructEntryPointerByStructIndex
        bcs _SEC

        lda lStructPointer1,b
        sta lChapterEventRAMDataEntryPointer,b
        lda lStructPointer1+1,b
        sta lChapterEventRAMDataEntryPointer+1,b
        plp
        plb
        clc
        
        -
        rtl
        
        _SEC
        plp
        plb
        sec
        bra -

        .databank 0

      rlCheckIfEventFlagOfSpecifiedChapterSet ; 86/8294

        .al
        .autsiz
        .databank ?

        ; Accessing anything but the current chapter doesn't work with this. Thanks FE4

        ; Input:
        ; A = ChapterID
        ; wEventEngineParameter1 = EventFlag

        phb
        php
        phk
        plb
        jsl rlGetSpecifiedChaptersRAMPointer
        bcs ++

          lda wEventEngineParameter1,b
          jsl rlCheckEventFlagSet
          bcc +

            lda #0
            plp
            plb
            sec
            rtl

          +
          lda #0
          plp
          plb
          clc
          rtl

        +
        lda #$FFFF
        plp
        plb
        clc
        rtl

        .databank 0

      rlGetAndRunChapterMapEventConditions ; 86/82BC

        .al
        .autsiz
        .databank ?

        ; Announces an action: the caller has written bEventActionIdentifier and
        ; wEventEngineArgument1-4. Runs the map condition list of every entry in
        ; aChapterEventRAMData (one during play). Does nothing while bEventStatus bit 0
        ; (the opening list) or bit 1 (a list already running) is set, so announcements
        ; made from inside a list are dropped. Returns carry set if a script was started
        ; (wEventEngineFlags bit 3), which callers use to wait for it.

        phb
        php
        phk
        plb

        lda lStructPointer1,b
        pha
        lda lStructPointer1+1,b
        pha
        phx

        lda bEventStatus,b
        bit #$0003
        bne _CLC

        lda #2
        tsb bEventStatus,b

        ldx #1

        -
        lda #(`aChapterEventRAMData)<<8
        sta lStructPointer2+1,b
        lda #<>aChapterEventRAMData
        sta lStructPointer2,b
        stx wStructIndex,b
        jsl rlGetRAMStructEntryPointerByStructIndex
        bcs +

          lda lStructPointer1,b
          sta lChapterEventRAMDataEntryPointer,b
          lda lStructPointer1+1,b
          sta lChapterEventRAMDataEntryPointer+1,b
          jsl rlRunChapterMapEventConditions
          inc x
          bra -

        +
        lda #2
        trb bEventStatus,b

        lda wEventEngineFlags,b
        bit #$0008
        bne _SEC
        
        _CLC
        plx
        pla
        sta lStructPointer1+1,b
        pla
        sta lStructPointer1,b
        plp
        plb
        clc
        
        -
        rtl
        
        _SEC
        plx
        pla
        sta lStructPointer1+1,b
        pla
        sta lStructPointer1,b
        plp
        plb
        sec
        bra -

        .databank 0

      rlRemoveCurrentChapterRAMStruct ; 86/832B

        .al
        .autsiz
        .databank ?

        ; Removes the current chapter's entry from aChapterEventRAMData

        jsl rlGetEventChapterID
        jsl rlRemoveChapterRAMStruct
        rtl

        .databank 0

      rlGetCurrentEventPointer ; 86/8334

        .al
        .autsiz
        .databank ?

        ; Input:
        ; lChapterEventRAMDataEntryPointer

        phb
        php
        phk
        plb
        phy

        ldy lChapterEventRAMDataEntryPointer,b

        sep #$20
        lda lChapterEventRAMDataEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structChapterEventRAMEntry.EventPointer,b,y
        sta lEventPointer
        lda structChapterEventRAMEntry.EventPointer+1,b,y
        sta lEventPointer+1

        ply
        plp
        plb
        rtl

        .databank 0

      rlGetEventChapterID ; 86/8357

        .al
        .autsiz
        .databank ?

        ; Input:
        ; lChapterEventRAMDataEntryPointer

        phb
        php
        phk
        plb
        phy
        ldy lChapterEventRAMDataEntryPointer,b

        sep #$20
        lda lChapterEventRAMDataEntryPointer+2,b
        pha
        rep #$20
        plb

        lda structChapterEventRAMEntry.Chapter,b,y
        ply
        plp
        plb
        rtl

        .databank 0

      rlRunChapterOpeningEvents ; 86/836F

        .al
        .autsiz
        .databank ?

        ; Input:
        ; lChapterEventRAMDataEntryPointer

        phb
        php
        phk
        plb
        phx
        phy
        jsl rlGetCurrentEventPointer

        ldx lEventPointer,b

        sep #$20
        lda lEventPointer+2,b
        pha
        rep #$20
        plb

        lda structChapterEventHeader.OpeningEvents,b,x
        tay

        sep #$20
        lda structChapterEventHeader.OpeningEvents+2,b,x
        pha
        rep #$20
        plb

        jsl rlRunChapterEventConditions

        ply
        plx
        plp
        plb
        rtl

        .databank 0

      rlRunChapterMapEventConditions ; 86/839B

        .al
        .autsiz
        .databank ?

        ; Input:
        ; lChapterEventRAMDataEntryPointer

        phb
        php
        phk
        plb
        phx
        phy

        jsl rlGetCurrentEventPointer

        ldx lEventPointer,b

        sep #$20
        lda lEventPointer+2,b
        pha
        rep #$20
        plb

        lda structChapterEventHeader.MapEvents,b,x

        tay
        sep #$20
        lda structChapterEventHeader.MapEvents+2,b,x
        pha
        rep #$20
        plb

        jsl rlRunChapterEventConditions

        ply
        plx
        plp
        plb
        rtl

        .databank 0

      rlCallChapterEventHeaderRoutine8 ; 86/83C7

        .al
        .autsiz
        .databank ?

        ; Unreferenced; calls indirect routine at offset 8 of current chapter event header

        phx
        jsl rlGetCurrentEventPointer
        ldx #<>lEventPointer
        lda #8
        jsl rlCallIndirectRoutineFromTable
        plx
        rtl

        .databank 0

      rlRunChapterEventConditions ; 86/83D8

        .al
        .autsiz
        .databank ?

        ; Runs the condition list at Y until the word $FFFF. Each command's handler is
        ; called in run mode (carry clear) and steps Y past its own bytes.

        -
        lda $0000,b,y
        cmp #$FFFF
        beq +

          jsr rsRunEventConditionCommand
          bra -

        +
        rtl

        .databank 0

      rsRunEventConditionCommand ; 86/83E6

        .al
        .autsiz
        .databank ?

        inc y
        and #$00FF
        asl a
        tax
        clc
        jmp (aChapterEventConditionCommands,x)

        .databank 0

      rsTrySkipEventConditionCommand ; 86/83F0

        .al
        .autsiz
        .databank ?

        ; Calls the handler of the command at Y in skip mode (carry set): it only steps Y
        ; past its parameters, so the list needs no table of command lengths.

        inc y
        and #$00FF
        asl a
        tax
        sec
        jmp (aChapterEventConditionCommands,x)

        .databank 0

    .endsection ChapterEventRAMDataSection
