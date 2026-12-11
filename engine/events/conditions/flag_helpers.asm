; Chapter event conditions (engine/events/chapter_events.asm):
; Setting, clearing and testing chapter event flags, and the chapter event counters.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventFlagHelpersSection

      .al
      .xl


      rlSetEventFlag ; 86/99D6

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        cmp #80
        bcs +

          pha

          ; This grabs the byte to modify

          lsr a
          lsr a
          lsr a
          clc
          adc lChapterEventRAMDataEntryPointer,b
          tay

          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          ; The bit to modify grabs the corresponding mask

          pla
          and #$0007
          tax
          sep #$20
          lda structChapterEventRAMEntry.TemporaryEventFlags,b,y
          ora aSetEventFlagMask,x
          sta structChapterEventRAMEntry.TemporaryEventFlags,b,y
          rep #$20

        +
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      aSetEventFlagMask ; 86/9A0B

        .byte $01
        .byte $02
        .byte $04
        .byte $08
        .byte $10
        .byte $20
        .byte $40
        .byte $80

      rlUnsetEventFlag ; 86/9A13

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        cmp #80
        bcs +

          pha

          lsr a
          lsr a
          lsr a
          clc
          adc lChapterEventRAMDataEntryPointer,b
          tay

          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          pla
          and #$0007
          tax
          sep #$20
          lda structChapterEventRAMEntry.TemporaryEventFlags,b,y
          and aUnsetEventFlagMask,x
          sta structChapterEventRAMEntry.TemporaryEventFlags,b,y
          rep #$20

        +
        ply
        plx
        plp
        plb
        rtl

        .databank 0

      aUnsetEventFlagMask ; 86/9A48

        .byte ~$01
        .byte ~$02
        .byte ~$04
        .byte ~$08
        .byte ~$10
        .byte ~$20
        .byte ~$40
        .byte ~$80

      rlCheckEventFlagSet ; 86/9A50

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        phy
        cmp #80
        bcs +

          pha

          lsr a
          lsr a
          lsr a
          clc
          adc lChapterEventRAMDataEntryPointer,b
          tay

          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          pla
          and #$0007
          tax
          lda structChapterEventRAMEntry.TemporaryEventFlags,b,y
          and #$00FF
          and aCheckEventFlagSetMask,x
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

      aCheckEventFlagSetMask ; 86/9A8A

        .byte $01
        .byte $02
        .byte $04
        .byte $08
        .byte $10
        .byte $20
        .byte $40
        .byte $80

      rlGetChapterEventCounter ; 86/9A92

        .al
        .autsiz
        .databank ?

        ; Input:
        ; wEventEngineParameter1 = 0 or 1

        ; Output:
        ; A = value

        phb
        php
        phk
        plb
        phy
        lda wEventEngineParameter1,b
        cmp #2
        bcs _End

          ldy lChapterEventRAMDataEntryPointer,b
          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          tya
          clc
          adc wEventEngineParameter1
          tay
          lda structChapterEventRAMEntry.Counter1,b,y
          and #$00FF

        _End
        ply
        plp
        plb
        rtl

        .databank 0

      rlSetChapterEventCounter ; 86/9ABC

        .al
        .autsiz
        .databank ?

        ; Input:
        ; A = value to set
        ; wEventEngineParameter1 = 0 or 1

        phb
        php
        phk
        plb
        phy
        pha
        lda wEventEngineParameter1,b
        cmp #2
        bcs _End

          ldy lChapterEventRAMDataEntryPointer,b
          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          tya
          clc
          adc wEventEngineParameter1
          tay
          pla
          sep #$20
          sta structChapterEventRAMEntry.Counter1,b,y
          rep #$20

        _End
        ply
        plp
        plb
        rtl

        .databank 0

      rlIncrementChapterEventCounter ; 86/9AE9

        .al
        .autsiz
        .databank ?

        ; Input:
        ; wEventEngineParameter1 = 0 or 1

        ; Output:
        ; A = value

        phb
        php
        phk
        plb
        phy
        lda wEventEngineParameter1,b
        cmp #2
        bcs _End

          ldy lChapterEventRAMDataEntryPointer,b
          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          tya
          clc
          adc wEventEngineParameter1
          tay
          sep #$20
          lda structChapterEventRAMEntry.Counter1,b,y
          inc a
          sta structChapterEventRAMEntry.Counter1,b,y
          rep #$20
          and #$00FF

        _End
        ply
        plp
        plb
        rtl

        .databank 0

      rlDecrementChapterEventCounter ; 86/9B1B

        .al
        .autsiz
        .databank ?

        ; Input:
        ; wEventEngineParameter1 = 0 or 1

        ; Output:
        ; A = value

        phb
        php
        phk
        plb
        phy
        lda wEventEngineParameter1,b
        cmp #2
        bcs _End

          ldy lChapterEventRAMDataEntryPointer,b
          sep #$20
          lda lChapterEventRAMDataEntryPointer+2,b
          pha
          rep #$20
          plb

          tya
          clc
          adc wEventEngineParameter1
          tay
          sep #$20
          lda structChapterEventRAMEntry.Counter1,b,y
          dec a
          sta structChapterEventRAMEntry.Counter1,b,y
          rep #$20
          and #$00FF

        _End
        ply
        plp
        plb
        rtl

        .databank 0

    .endsection ChapterEventFlagHelpersSection
