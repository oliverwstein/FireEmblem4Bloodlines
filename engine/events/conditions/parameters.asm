; Chapter event conditions (engine/events/chapter_events.asm):
; Matching event parameters (rlCheckEventParameters), units in areas, and the
; Generation 2 character IDs treated as one.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventParametersSection

      .al
      .xl


      rlCheckEventParameters ; 86/9B4D

        .al
        .autsiz
        .databank ?

        phb
        php
        phk
        plb
        phx
        sep #$20
        cmp bEventActionIdentifier,b
        bne _CLC

          rep #$20

          ora #0
          bmi _SEC

            asl a
            tax
            jsr (aEventCheckParametersByIdentifier,x)
            bcc _CLC

          _SEC
          plx
          plp
          plb
          sec
          rtl
        
        _CLC
        plx
        plp
        plb
        clc
        rtl

        .databank 0

      aEventCheckParametersByIdentifier ; 86/9B71

        .word <>rsEventTrue ; $00
        .word <>rsEventCheck2Parameters ; $01
        .word <>rsEventCheck2Parameters ; $02
        .word <>rsEventCheckUnitInArea ; $03
        .word <>rsEventTrue ; $04
        .word <>rsEventTrue ; $05
        .word <>rsEventCheck2Parameters ; $06
        .word <>rsEventCheck2Parameters ; $07
        .word <>rsEventCheck2Parameters ; $08
        .word <>rsEventCheck2Parameters ; $09
        .word <>rsEventCheck2Parameters ; $0A
        .word <>rsEventTrue ; $0B
        .word <>rsEventTrue ; $0C
        .word <>rsEventTrue ; $0D
        .word <>rsEventTrue ; $0E
        .word <>rsEventTrue ; $0F
        .word <>rsEventTrue ; $10
        .word <>rsEventTrue ; $11
        .word <>rsEventTrue ; $12
        .word <>rsEventTrue ; $13
        .word <>rsEventTrue ; $14
        .word <>rsEventTrue ; $15
        .word <>rsEventTrue ; $16
        .word <>rsEventTrue ; $17
        .word <>rsEventTrue ; $18
        .word <>rsEventTrue ; $19
        .word <>rsEventCheck2Parameters ; $1A
        .word <>rsEventCheck1Parameter ; $1B
        .word <>rsEventCheck2Parameters ; $1C
        .word <>rsEventCheck1Parameter ; $1D
        .word <>rsEventTrue ; $1E
        .word <>rsEventTrue ; $1F
        .word <>rsEventCheck1Parameter ; $20
        .word <>rsEventCheck4Parameters ; $21 - turn event stuff?
        .word <>rsEventTrue ; $22
        .word <>rsEventTrue ; $23
        .word <>rsEventTrue ; $24
        .word <>rsEventTrue ; $25
        .word <>rsEventCheck3Parameters ; $26
        .word <>rsEventTrue ; $27

      rsEventTrue ; 86/9BC1

        .al
        .autsiz
        .databank ?

        sec
        rts

        .databank 0

      rsEventCheck1Parameter ; 86/9BC3

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi _SEC

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne +

        _SEC
        sec
        rts

        +
        clc
        rts

        .databank 0

      rsEventCheck2Parameters ; 86/9BD4

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne _CLC

        +
        lda wEventEngineParameter2,b
        bmi _SEC

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter2,b
          bne _CLC

        _SEC
        sec
        rts
        
        _CLC
        clc
        rts

        .databank 0

      rsEventCheck3Parameters ; 86/9BF2

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne _CLC
        
        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter2,b
          bne _CLC
        
        +
        lda wEventEngineParameter3,b
        bmi +

          lda wEventEngineArgument3,b
          cmp wEventEngineParameter3,b
          bne _CLC
        
        +
        sec
        rts
        
        _CLC
        clc
        rts

        .databank 0

      rsEventCheck4Parameters ; 86/9C1D

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne _CLC
        
        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter2,b
          bne _CLC
        
        +
        lda wEventEngineParameter3,b
        bmi +

          lda wEventEngineArgument3,b
          cmp wEventEngineParameter3,b
          bne _CLC
        
        +
        lda wEventEngineParameter4,b 
        bmi +

          lda wEventEngineArgument4,b
          cmp wEventEngineParameter4,b
          bne _CLC
        
        +
        sec
        rts
        
        _CLC
        clc
        rts

        .databank 0

      rsEventCheckUnitInArea ; 86/9C55

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter4,b
        bmi +

          lda wEventEngineArgument4,b
          cmp wEventEngineParameter4,b
          bne _CLC
        
        +
        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne _CLC
        
        +
        sep #$20
        lda wEventEngineArgument2,b
        cmp wEventEngineParameter2,b
        bmi _CLC

          dec a
          cmp wEventEngineParameter3,b
          bpl _CLC

            lda wEventEngineArgument3,b
            cmp wEventEngineParameter2+1,b
            bmi _CLC

              dec a
              cmp wEventEngineParameter3+1,b
              bpl _CLC

        rep #$20
        sec
        rts
        
        _CLC
        rep #$20
        clc
        rts

        .databank 0

      rsEventUnifyGen2CharacterIds ; 86/9C95

        .al
        .autsiz
        .databank ?

        phy
        sec
        sbc #Seliph
        tax
        lda aEventsUnifiedGen2CharacterIds,x
        and #$00FF
        clc
        ply
        rts

        .databank 0

      aEventsUnifiedGen2CharacterIds ; 86/9CA5

        .byte Seliph ; Seliph
        .byte Shannan ; Shannan
        .byte Dalvin ; Dalvin
        .byte Asaello ; Asaello
        .byte Leif ; Leif
        .byte Iuchar ; Iuchar
        .byte Charlot ; Charlot
        .byte Hawk ; Hawk
        .byte Tristan ; Tristan
        .byte AdultFinn ; AdultFinn
        .byte Deimne ; Deimne
        .byte Hannibal ; Hannibal
        .byte Ares ; Ares
        .byte Amid ; Amid
        .byte Oifey ; Oifey
        .byte Daisy ; Daisy
        .byte Creidne ; Creidne
        .byte Muirne ; Muirne
        .byte Julia ; Julia
        .byte Altena ; Altena
        .byte Hermina ; Hermina
        .byte Linda ; Linda
        .byte Laylea ; Laylea
        .byte Jeanne ; Jeanne
        .byte Iucharba ; Iucharba
        .byte Dalvin ; Scathach
        .byte Asaello ; Febal
        .byte Charlot ; Coirpre
        .byte Hawk ; Ced
        .byte Tristan ; Diarmuid
        .byte Deimne ; Lester
        .byte Amid ; Arthur
        .byte Daisy ; Patty
        .byte Creidne ; Larcei
        .byte Muirne ; Lana
        .byte Hermina ; Fee
        .byte Linda ; Tine
        .byte Laylea ; Lene
        .byte Jeanne ; Nanna

      ; 86/9CCC

    .endsection ChapterEventParametersSection
