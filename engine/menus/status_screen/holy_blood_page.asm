; The status screen's holy blood page (see open.asm): loading it (step $05), the
; ring of twelve crests, the glints of each blood the unit has, and Loptous's crest.


    .section StatusScreenLoadHolyBloodPageSection

      .al
      .xl

      rsStatusScreenLoadHolyBloodPage ; 89/8536

        .al
        .xl
        .autsiz
        .databank ?

        ; Step $05, once per screen: waits for the decompression of gcGenealogyWheelTiles that A started, sends it to VRAM in five pieces over five frames (wStatusScreenHolyBloodDMAStep), then shows the holy blood page (step $02).

        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        lda bDecompressionArrayFlag,b
        beq _854B
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _854B
        lda wStatusScreenHolyBloodDMAStep
        cmp #$0005
        beq _856A
        cmp #$0004
        beq _85C6
        cmp #$0003
        beq _85B0
        cmp #$0002
        beq _859A
        cmp #$0001
        beq _8584
        bra _856E


        _856A
        jml _85E4


        _856E
        jsl rlDMAByStruct

          .structDMAToVRAM aDecompressionBuffer+$1000, $0800, $80, $0000

        lda #$0001
        sta wStatusScreenHolyBloodDMAStep
        bra _85DA


        _8584
        jsl rlDMAByStruct

          .structDMAToVRAM aDecompressionBuffer+$1800, $0800, $80, $0800

        lda #$0002
        sta wStatusScreenHolyBloodDMAStep
        bra _85DA


        _859A
        jsl rlDMAByStruct

          .structDMAToVRAM aDecompressionBuffer+$2000, $0800, $80, $1000

        lda #$0003
        sta wStatusScreenHolyBloodDMAStep
        bra _85DA


        _85B0
        jsl rlDMAByStruct

          .structDMAToVRAM aDecompressionBuffer+$2800, $0800, $80, $1800

        lda #$0004
        sta wStatusScreenHolyBloodDMAStep
        bra _85DA


        _85C6
        jsl rlDMAByStruct

          .structDMAToVRAM aDecompressionBuffer+$3000, $0600, $80, $2000

        lda #$0005
        sta wStatusScreenHolyBloodDMAStep

        _85DA
        jsr rsStatusScreenDrawInventoryIcons
        jsr rsStatusScreenDrawRankIconsAndStars
        jsr rsStatusScreenDrawSkillIcons
        rts


        _85E4
        ldx #$0020

        _85E7
        lda aStatusScreenHolyBloodOBJPalette-2,x
        sta $02DE,b,x
        dec x
        dec x
        bne _85E7
        jsr rsStatusScreenDrawHolyBloodPageSprites
        jsr rsStatusScreenDrawPortraitAndMapSprite
        jsr rsStatusScreenDrawEquippedWeaponIcon
        lda #STATUS_SCREEN_STEP_HOLY_BLOOD_PAGE
        sta wGameStateStep,b
        jsl rlStatusScreenSetGradient
        lda #$0110
        sta wBufferBG3VOFS
        lda #$00AC
        sta wBufferBG1VOFS
        lda wBufferBG2VOFS
        sta wStatusScreenSavedScroll
        lda #$0110
        sta wBufferBG2VOFS
        rts

        .databank 0

        ; 89/861B

    .endsection StatusScreenLoadHolyBloodPageSection


    .section StatusScreenDrawHolyBloodPageSpritesSection

      .al
      .xl

      rsStatusScreenDrawHolyBloodPageSprites ; 89/8D55

        .al
        .xl
        .autsiz
        .databank ?

        ; Every frame on the holy blood page: the ring of twelve crests, the glints of each blood the unit has, and Loptous's crest.

        jsr rsStatusScreenDrawHolyBloodRing
        jsr rsStatusScreenDrawHolyBloodGlints
        jsr rsStatusScreenDrawLoptousCrest
        rts

        .databank 0

        ; 89/8D5F

      rsStatusScreenDrawLoptousCrest ; 89/8D5F

        .al
        .xl
        .autsiz
        .databank ?

        ; Major Loptous blood (wStatusScreenLoptousBlood 2): the crest and two glint animations; minor: one glint; none: nothing.

        lda wStatusScreenLoptousBlood
        cmp #MajorHolyBlood
        beq _8D6C
        jml _8E14


        _8D6C
        lda #$0078
        sta wR0
        lda #$00B0
        sta wR1
        stz wR4
        stz wR5
        phk
        plb
        .databank $89
        ldy #<>aStatusScreenLoptousCrest
        jsl rlPushToOAMBuffer
        lda wStatusScreenLoptousGlintTimer
        bne _8DA8
        lda #$0006
        sta wStatusScreenLoptousGlintTimer
        lda wStatusScreenLoptousGlintFrame
        inc a
        cmp #$0004
        bcc _8DA4
        lda #$000F
        sta wStatusScreenLoptousGlintTimer
        lda #$0000

        _8DA4
        sta wStatusScreenLoptousGlintFrame

        _8DA8
        lda wStatusScreenLoptousGlintTimer
        dec a
        sta wStatusScreenLoptousGlintTimer
        lda #$007C
        sta wR0
        lda #$00A0
        sta wR1
        stz wR4
        stz wR5
        lda wStatusScreenLoptousGlintFrame
        asl a
        tax
        lda @l aStatusScreenLoptousGlintFrames,x
        tay
        jsl rlPushToOAMBuffer
        lda wStatusScreenLoptousGlint2Timer
        bne _8DEC
        lda #$0003
        sta wStatusScreenLoptousGlint2Timer
        lda wStatusScreenLoptousGlint2Frame
        inc a
        cmp #$0004
        bcc _8DE8
        lda #$0000

        _8DE8
        sta wStatusScreenLoptousGlint2Frame

        _8DEC
        lda wStatusScreenLoptousGlint2Timer
        dec a
        sta wStatusScreenLoptousGlint2Timer
        lda #$0078
        sta wR0
        lda #$009C
        sta wR1
        stz wR4
        stz wR5
        lda wStatusScreenLoptousGlint2Frame
        asl a
        tax
        lda @l aStatusScreenLoptousGlint2Frames,x
        tay
        jsl rlPushToOAMBuffer
        bra _8E64


        _8E14
        cmp #$0000
        beq _8E64
        lda wStatusScreenLoptousGlintTimer
        bne _8E3E
        lda #$000B
        sta wStatusScreenLoptousGlintTimer
        lda wStatusScreenLoptousGlintFrame
        inc a
        cmp #$0004
        bcc _8E3A
        lda #$0019
        sta wStatusScreenLoptousGlintTimer
        lda #$0000

        _8E3A
        sta wStatusScreenLoptousGlintFrame

        _8E3E
        lda wStatusScreenLoptousGlintTimer
        dec a
        sta wStatusScreenLoptousGlintTimer
        lda #$007C
        sta wR0
        lda #$00A0
        sta wR1
        stz wR4
        stz wR5
        lda wStatusScreenLoptousGlintFrame
        asl a
        tax
        lda @l aStatusScreenLoptousGlintFrames,x
        tay
        jsl rlPushToOAMBuffer

        _8E64
        rts

        .databank 0

        ; 89/8E65

    .endsection StatusScreenDrawHolyBloodPageSpritesSection


    .section SpriteArray898E65Section

      .al
      .xl

      aStatusScreenLoptousCrest ; 89/8E65

        _Sprites := [[(   0,    0), $21, SpriteLarge, $168, 3, 7, false, false]]

        .structSpriteArray aStatusScreenLoptousCrest._Sprites

        ; 89/8E6C

    .endsection SpriteArray898E65Section


    .section StatusScreenLoptousGlintFramesSection

      .al
      .xl

      aStatusScreenLoptousGlintFrames ; 89/8E6C

        ; Four frames of the first glint on Loptous's crest.

        .word <>aStatusScreenLoptousGlintA0
        .word <>aStatusScreenLoptousGlintA1
        .word <>aStatusScreenLoptousGlintA2
        .word <>aStatusScreenLoptousGlintA3

      aStatusScreenLoptousGlintA0 ; 89/8E74

        _Sprites := [[(   0,    0), $00, SpriteSmall, $199, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintA0._Sprites

      aStatusScreenLoptousGlintA1 ; 89/8E7B

        _Sprites := [[(   0,    0), $00, SpriteSmall, $188, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintA1._Sprites

      aStatusScreenLoptousGlintA2 ; 89/8E82

        _Sprites := [[(   0,    0), $00, SpriteSmall, $189, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintA2._Sprites

      aStatusScreenLoptousGlintA3 ; 89/8E89

        _Sprites := [[(   0,    0), $00, SpriteSmall, $198, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintA3._Sprites

        ; 89/8E90

    .endsection StatusScreenLoptousGlintFramesSection


    .section StatusScreenLoptousGlint2FramesSection

      .al
      .xl

      aStatusScreenLoptousGlint2Frames ; 89/8E90

        ; Four frames of the second glint (major blood only).

        .word <>aStatusScreenLoptousGlintB0
        .word <>aStatusScreenLoptousGlintB1
        .word <>aStatusScreenLoptousGlintB2
        .word <>aStatusScreenLoptousGlintB3

      aStatusScreenLoptousGlintB0 ; 89/8E98

        _Sprites := [[(   0,    0), $21, SpriteLarge, $18A, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintB0._Sprites

      aStatusScreenLoptousGlintB1 ; 89/8E9F

        _Sprites := [[(   0,    0), $21, SpriteLarge, $18C, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintB1._Sprites

      aStatusScreenLoptousGlintB2 ; 89/8EA6

        _Sprites := [[(   0,    0), $21, SpriteLarge, $18E, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintB2._Sprites

      aStatusScreenLoptousGlintB3 ; 89/8EAD

        _Sprites := [[(   0,    0), $21, SpriteLarge, $18C, 3, 5, false, false]]

        .structSpriteArray aStatusScreenLoptousGlintB3._Sprites

        ; 89/8EB4

    .endsection StatusScreenLoptousGlint2FramesSection


    .section StatusScreenDrawHolyBloodRingSection

      .al
      .xl

      rsStatusScreenDrawHolyBloodRing ; 89/8EB4

        .al
        .xl
        .autsiz
        .databank ?

        ; The ring of twelve crests on the holy blood page.

        sep #$20
        lda #$89
        pha
        plb
        .databank $89
        rep #$20
        ldy #<>aStatusScreenHolyBloodRingSprites
        lda #$007E
        sta wR0
        lda #$00AC
        sta wR1
        lda #$0000
        sta wR4
        lda #$2000
        sta wR5
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 89/8ED8


      aStatusScreenHolyBloodRingSprites ; 89/8ED8

        _Sprites := [[(  32,   32), $21, SpriteLarge, $14E, 3, 7, false, false]]
        _Sprites ..= [[(  48,   16), $21, SpriteLarge, $160, 3, 7, false, false]]
        _Sprites ..= [[(  56,    0), $21, SpriteLarge, $164, 3, 7, false, false]]
        _Sprites ..= [[(  56,  -24), $21, SpriteLarge, $144, 3, 7, false, false]]
        _Sprites ..= [[(  48,  -48), $21, SpriteLarge, $14C, 3, 7, false, false]]
        _Sprites ..= [[(  32,  -64), $21, SpriteLarge, $14A, 3, 7, false, false]]
        _Sprites ..= [[( -40,   32), $21, SpriteLarge, $148, 3, 7, false, false]]
        _Sprites ..= [[( -56,   16), $21, SpriteLarge, $140, 3, 7, false, false]]
        _Sprites ..= [[( -64,    0), $21, SpriteLarge, $142, 3, 7, false, false]]
        _Sprites ..= [[( -64,  -24), $21, SpriteLarge, $166, 3, 7, false, false]]
        _Sprites ..= [[( -56,  -48), $21, SpriteLarge, $162, 3, 7, false, false]]
        _Sprites ..= [[( -40,  -64), $21, SpriteLarge, $146, 3, 7, false, false]]

        .structSpriteArray aStatusScreenHolyBloodRingSprites._Sprites

    .endsection StatusScreenDrawHolyBloodRingSection


    .section StatusScreenDrawHolyBloodGlintsSection

      .al
      .xl

      rsStatusScreenDrawHolyBloodGlints ; 89/8F16

        .al
        .xl
        .autsiz
        .databank ?

        ; For each of the twelve bloods in the ring: a glint for minor or major blood, and a second one for major.

        lda #$0000

        _8F19
        sta wStatusScreenTemp1
        asl a
        tax
        lda aStatusScreenHolyBloodLevels,x
        beq _8F38
        jsr rsStatusScreenDrawHolyBloodGlint
        lda wStatusScreenTemp1
        asl a
        tax
        lda aStatusScreenHolyBloodLevels,x
        dec a
        beq _8F38
        jsr rsStatusScreenDrawMajorBloodGlint

        _8F38
        lda wStatusScreenTemp1
        inc a
        cmp #$000C
        bne _8F19
        rts

        .databank 0

        ; 89/8F43

    .endsection StatusScreenDrawHolyBloodGlintsSection


    .section StatusScreenHolyBloodRingXSection

      .al
      .xl

      aStatusScreenHolyBloodRingX ; 89/8F43

        ; Read by rsStatusScreenDrawHolyBloodGlint, rsStatusScreenDrawMajorBloodGlint.

        .word $0071, $0054, $009B, $0060, $0088, $00A5, $0054, $0089
        .word $009A, $0060, $00A6, $0071

        ; 89/8F5B

    .endsection StatusScreenHolyBloodRingXSection


    .section StatusScreenHolyBloodRingYSection

      .al
      .xl

      aStatusScreenHolyBloodRingY ; 89/8F5B

        ; Read by rsStatusScreenDrawHolyBloodGlint, rsStatusScreenDrawMajorBloodGlint.

        .word $0081, $00A1, $008E, $00CB, $0081, $00A0, $00B8, $00D6
        .word $00CB, $008D, $00B8, $00D6

        ; 89/8F73

    .endsection StatusScreenHolyBloodRingYSection


    .section StatusScreenDrawHolyBloodGlintSection

      .al
      .xl

      rsStatusScreenDrawHolyBloodGlint ; 89/8F73

        .al
        .xl
        .autsiz
        .databank ?

        ; The first glint of the blood in wStatusScreenTemp1: four frames, each held for the blood's time in aStatusScreenGlintFrameTimes; after the last frame the pause in aStatusScreenGlintPauseTimes.

        lda wStatusScreenTemp1
        asl a
        tax
        lda aStatusScreenGlintTimers,x
        bne _8FA0
        lda aStatusScreenGlintFrameTimes,x
        sta aStatusScreenGlintTimers,x
        lda aStatusScreenGlintFrameIDs,x
        inc a
        cmp #$0004
        bne _8F9C
        lda aStatusScreenGlintPauseTimes,x
        sta aStatusScreenGlintTimers,x
        lda #$0000

        _8F9C
        sta aStatusScreenGlintFrameIDs,x

        _8FA0
        lda aStatusScreenGlintTimers,x
        dec a
        sta aStatusScreenGlintTimers,x
        lda aStatusScreenHolyBloodRingX,x
        sec
        sbc #$0001
        sta wR0
        lda aStatusScreenHolyBloodRingY,x
        sec
        sbc #$0004
        sta wR1
        lda #$0000
        sta wR4
        sta wR5
        lda aStatusScreenGlintFrameIDs,x
        asl a
        tax
        lda aStatusScreenGlintFrames,x
        tay
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 89/8FD4

    .endsection StatusScreenDrawHolyBloodGlintSection


    .section StatusScreenGlintFrameTimesSection

      .al
      .xl

      aStatusScreenGlintFrameTimes ; 89/8FD4

        ; Read by rsStatusScreenDrawHolyBloodGlint.

        .word $000B, $0008, $000D, $0009, $000E, $000A, $0008, $000A
        .word $000C, $0009, $0008, $000B

        ; 89/8FEC

    .endsection StatusScreenGlintFrameTimesSection


    .section StatusScreenGlintPauseTimesSection

      .al
      .xl

      aStatusScreenGlintPauseTimes ; 89/8FEC

        ; Read by rsStatusScreenDrawHolyBloodGlint.

        .word $0019, $0013, $001A, $0020, $0018, $0015, $001B, $0012
        .word $0025, $0019, $000F, $001B

        ; 89/9004

    .endsection StatusScreenGlintPauseTimesSection


    .section StatusScreenGlintFramesSection

      .al
      .xl

      aStatusScreenGlintFrames ; 89/9004

        ; Four frames of a blood's first glint.

        .word <>aStatusScreenGlint0
        .word <>aStatusScreenGlint1
        .word <>aStatusScreenGlint2
        .word <>aStatusScreenGlint3

      aStatusScreenGlint0 ; 89/900C

        _Sprites := [[(   0,   -8), $00, SpriteSmall, $191, 3, 5, false, false]]

        .structSpriteArray aStatusScreenGlint0._Sprites

      aStatusScreenGlint1 ; 89/9013

        _Sprites := [[(   0,   -8), $00, SpriteSmall, $180, 3, 5, false, false]]

        .structSpriteArray aStatusScreenGlint1._Sprites

      aStatusScreenGlint2 ; 89/901A

        _Sprites := [[(   0,   -8), $00, SpriteSmall, $181, 3, 5, false, false]]

        .structSpriteArray aStatusScreenGlint2._Sprites

      aStatusScreenGlint3 ; 89/9021

        _Sprites := [[(   0,   -8), $00, SpriteSmall, $190, 3, 5, false, false]]

        .structSpriteArray aStatusScreenGlint3._Sprites

        ; 89/9028

    .endsection StatusScreenGlintFramesSection


    .section StatusScreenDrawMajorBloodGlintSection

      .al
      .xl

      rsStatusScreenDrawMajorBloodGlint ; 89/9028

        .al
        .xl
        .autsiz
        .databank ?

        ; The second glint of a major blood in wStatusScreenTemp1, on its own timer (aStatusScreenMajorGlintFrameTimes).

        lda wStatusScreenTemp1
        asl a
        tax
        lda aStatusScreenMajorGlintTimers,x
        bne _904D
        lda aStatusScreenMajorGlintFrameTimes,x
        sta aStatusScreenMajorGlintTimers,x
        lda aStatusScreenMajorGlintIDs,x
        inc a
        cmp #$0004
        bne _9049
        lda #$0000

        _9049
        sta aStatusScreenMajorGlintIDs,x

        _904D
        lda aStatusScreenMajorGlintTimers,x
        dec a
        sta aStatusScreenMajorGlintTimers,x
        lda aStatusScreenHolyBloodRingX,x
        sec
        sbc #$0001
        sta wR0
        lda aStatusScreenHolyBloodRingY,x
        sec
        sbc #$0004
        sta wR1
        lda #$0000
        sta wR4
        sta wR5
        lda aStatusScreenMajorGlintIDs,x
        asl a
        tax
        lda aStatusScreenMajorGlintFrames,x
        tay
        jsl rlPushToOAMBuffer
        rts

        .databank 0

        ; 89/9081

    .endsection StatusScreenDrawMajorBloodGlintSection


    .section StatusScreenMajorGlintFrameTimesSection

      .al
      .xl

      aStatusScreenMajorGlintFrameTimes ; 89/9081

        ; Read by rsStatusScreenDrawMajorBloodGlint.

        .word $0007, $0008, $0007, $0009, $0007, $0009, $0008, $0007
        .word $0008, $0009, $0008, $0007

        ; 89/9099

    .endsection StatusScreenMajorGlintFrameTimesSection


    .section Data899099Section

      .al
      .xl

      aStatusScreenMajorGlintFrames ; 89/9099

        ; Four frames of a major blood's second glint.

        .word <>aStatusScreenMajorGlint0
        .word <>aStatusScreenMajorGlint1
        .word <>aStatusScreenMajorGlint2
        .word <>aStatusScreenMajorGlint3

      aStatusScreenMajorGlint0 ; 89/90A1

        _Sprites := [[(  -4,  -12), $21, SpriteLarge, $182, 3, 5, false, false]]

        .structSpriteArray aStatusScreenMajorGlint0._Sprites

      aStatusScreenMajorGlint1 ; 89/90A8

        _Sprites := [[(  -4,  -12), $21, SpriteLarge, $184, 3, 5, false, false]]

        .structSpriteArray aStatusScreenMajorGlint1._Sprites

      aStatusScreenMajorGlint2 ; 89/90AF

        _Sprites := [[(  -4,  -12), $21, SpriteLarge, $186, 3, 5, false, false]]

        .structSpriteArray aStatusScreenMajorGlint2._Sprites

      aStatusScreenMajorGlint3 ; 89/90B6

        _Sprites := [[(  -4,  -12), $21, SpriteLarge, $184, 3, 5, false, false]]

        .structSpriteArray aStatusScreenMajorGlint3._Sprites

        ; 89/90BD

    .endsection Data899099Section


    .section StatusScreenGetHolyBloodLevelsSection

      .al
      .xl

      rlStatusScreenGetHolyBloodLevels ; 89/90BD

        .al
        .xl
        .autsiz
        .databank ?

        ; Fills aStatusScreenHolyBloodLevels with the unit's level (0 none, 1 minor, 2 major) of each of the 13 holy bloods.

        lda #$0000

        _90C0
        sta wR0
        jsl rlCheckForSpecifiedHolyBlood
        tay
        lda wR0
        asl a
        tax
        tya
        sta aStatusScreenHolyBloodLevels,x
        lda wR0
        inc a
        cmp #$000D
        bne _90C0
        rtl

        .databank 0

        ; 89/90D9

      aStatusScreenPadRTLUnused ; 89/90D9

        ; A second rtl after the routine's own; nothing reaches it.

        .byte $6B

        ; 89/90DA

    .endsection StatusScreenGetHolyBloodLevelsSection
