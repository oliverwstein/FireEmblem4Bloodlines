; The title screen's data. Bank $97: the load lists (aTitleLoadList) and the
; intro scenes' brightness, window, sprite and scroll data. Bank $99: the intro
; scenes' sprite animations, then the logo sprites' still scripts, frames,
; definitions and motion, its palette effect entries (PALETTE_EFFECT_*,
; include/BattleScene.h) and the caption scrolls.

    .section TitleLoadListsSection

      .al
      .xl

      aTitleLoadList ; 97/F19B

        ; Read by rlRunTitleLoadList via rlStartTitleLoadList.

        .byte $00
        .long gcTitleIntroCaption01, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $0400 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption01Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcTitleSceneTilesF676FE, aDecompressionBuffer
        .word $4000, $4000
        .byte $00
        .long acTitleSceneTilemapF524B7, aDecompressionBuffer
        .word $3800, $1000
        .byte $00
        .long gcTitleIntroCaption02, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $04E0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption02Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long gcTitleIntroCaption03, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $0560 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption03Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcBattleBackgroundTitleIntro, aDecompressionBuffer
        .word $0000, $4000
        .byte $00
        .long acTitleSceneTilemapF5222D, aDecompressionBuffer
        .word $3000, $1000
        .byte $00
        .long g4bppcTitleSceneTilesF47E55, aDecompressionBuffer
        .word $2000, $1000
        .byte $00
        .long acTitleSceneTilemapF527E5, aDecompressionBuffer
        .word $7000, $1000
        .byte $00
        .long g4bppcTitleSceneTilesF50A88, aDecompressionBuffer
        .word $6000, $2000
        .byte $00
        .long gcTitleIntroCaption04, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $04C0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption04Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long acTitleSceneTilemapF03141, aDecompressionBuffer
        .word $2800, $0800
        .byte $00
        .long acTitleSceneTilemapF5299B, aDecompressionBuffer
        .word $2C00, $0800
        .byte $00
        .long gcTitleIntroCaption05, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $05C0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption05Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long gcTitleIntroCaption06, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $0500 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption06Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcTitleSceneTilesF02266, aDecompressionBuffer
        .word $4000, $2000
        .byte $00
        .long g4bppcTitleSceneTilesF019F4, aDecompressionBuffer
        .word $5000, $2000
        .byte $00
        .long gcTitleIntroCaption07, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $04E0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption07Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long acTitleSceneTilemapF02FC1, aDecompressionBuffer
        .word $2000, $0800
        .byte $00
        .long acTitleSceneTilemapF039A2, aDecompressionBuffer
        .word $2400, $0800
        .byte $00
        .long g4bppcTitleSceneTilesF41F38, aDecompressionBuffer
        .word $0000, $3800
        .byte $00
        .long acTitleSceneTilemapF43803, aDecompressionBuffer
        .word $7000, $1000
        .byte $00
        .long g4bppcTitleSceneTilesF03A1C, aDecompressionBuffer
        .word $3000, $2000
        .byte $00
        .long acTitleSceneTilemapF06B78, aDecompressionBuffer
        .word $1C00, $0800
        .byte $00
        .long gcTitleIntroCaption08, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $05C0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption08Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcTitleSceneTilesF30E6F, aDecompressionBuffer
        .word $4000, $4000
        .byte $00
        .long acTitleSceneTilemapF339EB, aDecompressionBuffer
        .word $2800, $1000
        .byte $00
        .long g4bppcTitleSceneTilesF27E72, aDecompressionBuffer
        .word $6000, $1800
        .byte $00
        .long acTitleSceneTilemapF33663, aDecompressionBuffer
        .word $6C00, $0800
        .byte $00
        .long acTitleSceneTilemapF3365D, aDecompressionBuffer
        .word $0000, $0800
        .byte $00
        .long acTitleScreenTilemap94FF6D, aDecompressionBuffer
        .word $0400, $0800
        .byte $00
        .long gcTitleIntroCaption09, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $03C0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption09Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcTitleScreenTiles94E9EE, aDecompressionBuffer
        .word $1000, $2000
        .byte $00
        .long acTitleSceneTilemapF5597A, aDecompressionBuffer
        .word $0800, $0800
        .byte $00
        .long gcTitleIntroCaption10, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $05C0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption10Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcTitleSceneTilesF52B03, aDecompressionBuffer
        .word $3000, $2000
        .byte $00
        .long acTitleSceneTilemapF5580C, aDecompressionBuffer
        .word $0C00, $0800
        .byte $00
        .long g4bppcTitleSceneTilesF547D4, aDecompressionBuffer
        .word $2000, $1800
        .byte $00
        .long gcTitleIntroCaption11, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $0340 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption11Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long g4bppcTitleSceneTilesF55B0E, aDecompressionBuffer
        .word $4000, $2200
        .byte $00
        .long g4bppcTitleSceneTilesF57E44, aDecompressionBuffer
        .word $6000, $2C80
        .byte $00
        .long acTitleSceneTilemapF57B55, aDecompressionBuffer
        .word $5800, $1000
        .byte $00
        .long gcTitleIntroCaption12, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $04E0 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption12Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $00
        .long gcTitleIntroCaption13, aDecompressionBuffer
        .word $7800, LANG == "jpn" ? $0400 : TITLE_CAPTION_TILES_BYTES
        .byte $00
        .long gcTitleIntroCaption13Tilemap, aDecompressionBuffer
        .word $7F20, $0080
        .byte $02
        .long $7F7800
        .word $7C00, $0800
        .byte $00
        .long acTitleSceneTilemapF57C2D, aDecompressionBuffer
        .word $0C00, $0800
        .byte $00
        .long g2bppcTitleSceneTilesF57765, aDecompressionBuffer
        .word $5100, $0B00
        .byte $00
        .long g4bppcSaveMenuMainTiles, aDecompressionBuffer
        .word $2000, $4000
        .byte $00
        .long acSaveMenuBG1Tilemap, $7E9B88
        .word $0000, $0010
        .byte $02
        .long $7F6580
        .word $7EC0, $00C0
        .byte $02
        .long $7F66A0
        .word $7F50, $001A
        .byte $02
        .long $7F63FA
        .word $7DFD, $0004

        ; 97/F45A

      aTitleFadeOutLoadList ; 97/F45A

        ; Read by rlRunTitleLoadList via rlStartTitleFadeOutLoadList.

        .byte $00
        .long acSaveMenuBG1Tilemap, $7F0000
        .word $7800, $0800
        .byte $00
        .long g4bppcSaveMenuMainTiles, $7F1000
        .word $0000, $4000
        .byte $00
        .long acSaveMenuBG2Tilemap, aDecompressionBuffer
        .word $3C00, $0800
        .byte $02
        .long $7F5000
        .word $2000, $0800
        .byte $02
        .long $7F0000
        .word $4000, $1000

        ; 97/F48B

    .endsection TitleLoadListsSection


    .section TitleSceneDataSection

      .al
      .xl

      aTitleSceneFadeInBrightness ; 97/F48B

        .byte $00, $00, $00, $00, $00, $00, $00, $00, $01, $00, $01, $00, $01, $00, $01, $00
        .byte $01, $01, $01, $01, $01, $01, $01, $01, $02, $01, $02, $01, $02, $01, $02, $01
        .byte $02, $02, $02, $02, $02, $02, $02, $02, $03, $02, $03, $02, $03, $02, $03, $02
        .byte $03, $03, $03, $03, $03, $03, $03, $03, $04, $03, $04, $03, $04, $03, $04, $03
        .byte $04, $04, $04, $04, $04, $04, $04, $04, $05, $04, $05, $04, $05, $04, $05, $04
        .byte $05, $05, $05, $05, $05, $05, $05, $05, $06, $05, $06, $05, $06, $05, $06, $05
        .byte $06, $06, $06, $06, $06, $06, $06, $06, $07, $06, $07, $06, $07, $06, $07, $06
        .byte $07, $07, $07, $07, $07, $07, $07, $07, $08, $07, $08, $07, $08, $07, $08, $07
        .byte $08, $08, $08, $08, $08, $08, $08, $08, $09, $08, $09, $08, $09, $08, $09, $08
        .byte $09, $09, $09, $09, $09, $09, $09, $09, $0A, $09, $0A, $09, $0A, $09, $0A, $09
        .byte $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0B, $0A, $0B, $0A, $0B, $0A, $0B, $0A
        .byte $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0C, $0B, $0C, $0B, $0C, $0B, $0C, $0B
        .byte $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0C, $0D, $0C, $0D, $0C, $0D, $0C, $0D, $0C
        .byte $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0D, $0E, $0D, $0E, $0D, $0E, $0D, $0D, $0D
        .byte $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0F, $0E, $0F, $0E, $0F, $0E, $0F, $0E
        .byte $0F, $FF

      aTitleFadeInBrightness ; 97/F57D

        .byte $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $00, $00
        .byte $00, $00, $01, $01, $01, $01, $02, $02, $02, $02, $03, $03, $03, $03, $04, $04
        .byte $04, $04, $05, $05, $05, $05, $06, $06, $06, $06, $07, $07, $07, $07, $08, $08
        .byte $08, $08, $09, $09, $09, $09, $0A, $0A, $0A, $0A, $0B, $0B, $0B, $0B, $0C, $0C
        .byte $0C, $0C, $0D, $0D, $0D, $0D, $0E, $0E, $0E, $0E, $0F, $FF

      aTitleSceneFadeOutBrightness ; 97/F5C7

        .byte $0E, $0F, $0E, $0F
        .byte $0E, $0E, $0E, $0E, $0D, $0E, $0D, $0E, $0D, $0D, $0D, $0D, $0C, $0D, $0C, $0D
        .byte $0C, $0C, $0C, $0C, $0B, $0C, $0B, $0C, $0B, $0B, $0B, $0B, $0A, $0B, $0A, $0B
        .byte $0A, $0A, $0A, $0A, $09, $0A, $09, $0A, $09, $09, $09, $09, $08, $09, $08, $09
        .byte $08, $08, $08, $08, $07, $08, $07, $08, $07, $07, $07, $07, $06, $07, $06, $07
        .byte $06, $06, $06, $06, $05, $06, $05, $06, $05, $05, $05, $05, $04, $05, $04, $05
        .byte $04, $04, $04, $04, $03, $04, $03, $04, $03, $03, $03, $03, $02, $03, $02, $03
        .byte $02, $02, $02, $02, $01, $02, $01, $02, $01, $01, $01, $01, $00, $01, $00, $01
        .byte $80, $FF

      aTitleQuickFadeOutBrightness ; 97/F63D

        .byte $0E, $0D, $0C, $0B, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01
        .byte $00, $80, $FF

      aTitleIntroScene6WindowEffect1Data ; 97/F64E

        ; Read by rlTitleIntroScene6InitWindowEffect1.

        .byte $17, $00, $03, $00, $00, $00, $00, $04, $01, $01, $00, $FD

      aTitleSceneEffectConfig1 ; 97/F65A

        .byte $16, $00, $03, $00
        .byte $00, $00, $00, $04, $01, $01, $00, $FD

      aTitleSceneEffectConfig2 ; 97/F666

        .byte $03, $00, $03, $00, $00, $00, $00, $04
        .byte $02, $38, $00, $01, $80, $00, $00, $81, $80, $00, $00, $00, $80, $00, $00, $00
        .byte $FD

      aTitleSceneWindowData1 ; 97/F67F

        .byte $83, $02, $37, $02, $02, $7F, $00, $00, $82, $80, $00, $00, $00, $80, $80
        .byte $FF, $02, $36, $03, $03, $7F, $00, $00, $83, $7F, $00, $01, $82, $81, $00, $FE
        .byte $02, $34, $06, $06, $7F, $AB, $FF, $85, $7F, $C0, $00, $83, $82, $80, $FD, $02
        .byte $33, $07, $08, $80, $6E, $FF, $87, $80, $6D, $00, $01, $7C, $00, $00, $02, $32
        .byte $09, $08, $81, $25, $FF, $89, $81, $38, $00, $03, $7B, $00, $04, $02, $32, $0B
        .byte $07, $82, $AB, $FE, $8B, $82, $00, $00, $06, $7A, $99, $01, $02, $32, $0D, $04
        .byte $84, $56, $FC, $8D, $84, $C5, $FF, $0B, $79, $CC, $00, $02, $33, $0D, $0D, $79
        .byte $76, $00, $8D, $86, $8A, $FF, $00, $86, $77, $FF, $02, $30, $11, $11, $79, $3C
        .byte $00, $86, $79, $00, $03, $8D, $88, $16, $FF, $02, $2E, $13, $13, $7B, $00, $00
        .byte $8B, $7B, $66, $01, $8A, $89, $72, $FE, $02, $2C, $14, $14, $7D, $C0, $FF, $90
        .byte $7D, $DD, $00, $86, $8A, $67, $FC, $02, $2A, $14, $15, $80, $80, $FF, $94, $80
        .byte $73, $00, $01, $76, $00, $00, $02, $2A, $18, $12, $83, $1F, $FF, $98, $83, $35
        .byte $00, $08, $74, $DB, $02, $02, $2A, $1B, $0F, $86, $93, $FE, $9B, $86, $00, $00
        .byte $0E, $72, $89, $01, $02, $2C, $1C, $08, $8A, $93, $FC, $9C, $8A, $C0, $FF, $16
        .byte $72, $CF, $00, $02, $2F, $1A, $1A, $72, $80, $00, $9A, $8D, $80, $FF, $00, $8D
        .byte $77, $FF, $02, $2A, $20, $20, $74, $38, $00, $8A, $74, $00, $03, $98, $8F, $22
        .byte $FF, $02, $26, $23, $23, $77, $00, $00, $93, $77, $71, $01, $92, $91, $79, $FE
        .byte $02, $23, $23, $23, $7B, $C6, $FF, $9B, $7B, $D8, $00, $8A, $91, $AB, $FC, $02
        .byte $21, $22, $23, $80, $80, $FF, $A2, $80, $78, $00, $01, $6F, $00, $00, $02, $21
        .byte $27, $1E, $85, $24, $FF, $A7, $85, $3B, $00, $0B, $6C, $66, $03, $02, $22, $2B
        .byte $17, $8A, $98, $FE, $AB, $8A, $00, $00, $16, $6B, $79, $01, $02, $25, $2B, $0D
        .byte $8F, $EB, $FC, $AB, $8F, $C5, $FF, $20, $6A, $DE, $00, $02, $2A, $28, $28, $6C
        .byte $79, $00, $A8, $93, $87, $FF, $00, $93, $80, $FF, $02, $24, $2E, $2E, $6F, $37
        .byte $00, $8D, $6F, $40, $03, $A3, $96, $26, $FF, $02, $1F, $31, $31, $73, $00, $00
        .byte $9A, $73, $7A, $01, $99, $98, $76, $FE, $02, $1B, $32, $32, $79, $C3, $FF, $A5
        .byte $79, $DC, $00, $8F, $98, $EE, $FC, $02, $18, $2F, $30, $80, $7E, $FF, $AF, $80
        .byte $7D, $00, $01, $68, $00, $00, $02, $18, $36, $29, $87, $27, $FF, $B6, $87, $38
        .byte $00, $0F, $65, $49, $03, $02, $1B, $39, $1E, $8E, $85, $FE, $B9, $8E, $00, $00
        .byte $1D, $63, $89, $01, $02, $1F, $3A, $11, $94, $F0, $FC, $BA, $94, $C7, $FF, $2B
        .byte $63, $DB, $00, $02, $26, $35, $35, $65, $7D, $00, $B5, $9A, $83, $FF, $00, $9A
        .byte $7E, $FF, $02, $1E, $3D, $3D, $69, $3A, $00, $91, $69, $50, $03, $AE, $9E, $23
        .byte $FF, $02, $17, $41, $41, $6F, $00, $00, $A2, $6F, $7C, $01, $A1, $A0, $78, $FE
        .byte $02, $12, $41, $41, $77, $C5, $FF, $B1, $77, $DA, $00, $92, $A0, $B5, $FC, $02
        .byte $10, $3B, $3C, $80, $7E, $FF, $BB, $80, $7D, $00, $01, $62, $00, $00, $02, $10
        .byte $45, $33, $89, $24, $FF, $C5, $89, $37, $00, $14, $5E, $0D, $03, $02, $13, $49
        .byte $26, $92, $84, $FE, $C9, $92, $00, $00, $25, $5B, $87, $01, $02, $19, $48, $14
        .byte $9A, $BD, $FC, $C8, $9A, $C4, $FF, $36, $5C, $D9, $00, $00, $FD

      aTitleSceneWindowData2 ; 97/F8CB

        .byte $83, $02, $21
        .byte $43, $43, $5F, $7A, $00, $C3, $A0, $86, $FF, $00, $A0, $82, $FF, $02, $17, $4C
        .byte $4C, $64, $39, $00, $96, $64, $18, $03, $B8, $A5, $21, $FF, $02, $0F, $51, $51
        .byte $6C, $00, $00, $AA, $6C, $70, $01, $A9, $A7, $87, $FE, $02, $09, $50, $50, $75
        .byte $C7, $FF, $BC, $75, $D8, $00, $96, $A7, $C4, $FC, $02, $07, $49, $4A, $80, $7F
        .byte $FF, $C9, $80, $7E, $00, $01, $5B, $00, $00, $02, $07, $54, $3E, $8B, $22, $FF
        .byte $D4, $8B, $39, $00, $18, $56, $21, $03, $00, $FF

        ; Palette / battle sprite effect entries ($97/F928-$97/F9C4)
      aTitleSceneSpriteDesc01 ; 97/F928

        .long aTitleSceneSpriteAnimScript1
        .byte $15, $F7, $6E, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc02 ; 97/F935

        .long aTitleSceneSpriteAnimScript1
        .byte $15, $F7, $92, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc03 ; 97/F942

        .long aTitleSceneSpriteAnimScript1
        .byte $15, $F7, $4D, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc04 ; 97/F94F

        .long aTitleSceneSpriteAnimScript1
        .byte $15, $F7, $B3, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc05 ; 97/F95C

        .long aTitleSceneSpriteAnimScript3
        .byte $15, $F7, $3A, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc06 ; 97/F969

        .long aTitleSceneSpriteAnimScript3
        .byte $15, $F7, $C6, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc07 ; 97/F976

        .long aTitleSceneSpriteAnimScript2
        .byte $15, $F7, $3B, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc08 ; 97/F983

        .long aTitleSceneSpriteAnimScript2
        .byte $15, $F7, $C5, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc09 ; 97/F990

        .long aTitleSceneSpriteAnimScript2
        .byte $15, $F7, $4F, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc10 ; 97/F99D

        .long aTitleSceneSpriteAnimScript2
        .byte $15, $F7, $B1, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc11 ; 97/F9AA

        .long aTitleSceneSpriteAnimScript2
        .byte $15, $F7, $71, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneSpriteDesc12 ; 97/F9B7

        .long aTitleSceneSpriteAnimScript2
        .byte $15, $F7, $8F, $00, $F0, $00, $00, $00, $00, $00

      aTitleSceneSpriteDesc13 ; 97/F9C4

        .byte $13, $FE, $9B, $37, $FE, $80, $00, $F0, $00, $00, $00, $00, $00

      aTitleSceneSpriteOffsets ; 97/F9D1

        .byte $00, $00, $62
        .byte $00, $C4, $00, $26, $01, $88, $01, $EA, $01, $AE, $02, $10, $03, $72, $03, $D4
        .byte $03, $36, $04, $98, $04, $4C, $02, $72, $01, $3F, $01, $23, $01, $4C, $01, $58
        .byte $01, $70, $01, $36, $01, $14, $01, $6C, $01, $31, $01, $04, $01, $63, $01, $56
        .byte $04

      aTitleSceneSpriteYVelocities ; 97/FA05

        .byte $18, $00, $18, $00, $11, $00, $11, $00, $06, $00, $06, $00, $FA, $FF, $FA
        .byte $FF, $EF, $FF, $EF, $FF, $E8, $FF, $E8, $FF, $80, $FF
      aTitleSceneSpriteDesc14 ; 97/FA1F

        .long aTitleSceneSpriteAnimScript4
        .long aTitleSceneSpriteAnimScript4
        .long aTitleSceneSpriteAnimScript4
        .long aTitleSceneSpriteAnimScript4
        .long aTitleSceneSpriteAnimScript6
        .long aTitleSceneSpriteAnimScript6
        .long aTitleSceneSpriteAnimScript5
        .long aTitleSceneSpriteAnimScript5
        .long aTitleSceneSpriteAnimScript5
        .long aTitleSceneSpriteAnimScript5
        .long aTitleSceneSpriteAnimScript5
        .long aTitleSceneSpriteAnimScript5
        .byte $1D, $FE, $9B
        .long aTitleSceneCrusaderDesc01
        .long aTitleSceneCrusaderDesc02
        .long aTitleSceneCrusaderDesc03
        .long aTitleSceneCrusaderDesc04
        .long aTitleSceneCrusaderDesc05
        .long aTitleSceneCrusaderDesc06
        .long aTitleSceneCrusaderDesc07
        .long aTitleSceneCrusaderDesc08
        .long aTitleSceneCrusaderDesc09
        .long aTitleSceneCrusaderDesc10
        .long aTitleSceneCrusaderDesc11
        .long aTitleSceneCrusaderDesc12
      aTitleSceneCrusaderDesc01 ; 97/FA6A
        .long aTitleSceneCrusaderAnimScript03
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc02 ; 97/FA77
        .long aTitleSceneCrusaderAnimScript07
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc03 ; 97/FA84
        .long aTitleSceneCrusaderAnimScript06
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc04 ; 97/FA91
        .long aTitleSceneCrusaderAnimScript04
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc05 ; 97/FA9E
        .long aTitleSceneCrusaderAnimScript10
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc06 ; 97/FAAB
        .long aTitleSceneCrusaderAnimScript12
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc07 ; 97/FAB8
        .long aTitleSceneCrusaderAnimScript02
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc08 ; 97/FAC5
        .long aTitleSceneCrusaderAnimScript01
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc09 ; 97/FAD2
        .long aTitleSceneCrusaderAnimScript05
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc10 ; 97/FADF
        .long aTitleSceneCrusaderAnimScript08
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc11 ; 97/FAEC
        .long aTitleSceneCrusaderAnimScript09
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
      aTitleSceneCrusaderDesc12 ; 97/FAF9
        .long aTitleSceneCrusaderAnimScript11
        .byte $6D, $F9, $00, $00, $F0, $00, $00, $00, $00, $00
        .byte $0B, $20, $35, $4B, $60, $75, $8B, $A0, $B5, $CB, $E0, $F5

      aTitleIntroScene1BG2WaveOffsets ; 97/FB12

        ; Read by rlStepTitleIntroScene1BG2WaveHDMA.

        .word $0000, $0000, $0001, $0001, $0001, $0002, $0002, $0002
        .word $0002, $0002, $0002, $0001, $0001, $0001, $0000, $0000
        .word $0000, $0000, -$0001, -$0001, -$0001, -$0002, -$0002, -$0002
        .word -$0002, -$0002, -$0002, -$0001, -$0001, -$0001, $0000, $0000
      aTitleSceneScrollCurve ; 97/FB52

        .word $0000, $0001, $0002, $0003, $0004, $0004, $0005, $0005
        .word $0005, $0005, $0004, $0004, $0003, $0002, $0001, $0000
        .word $0000, -$0001, -$0002, -$0003, -$0004, -$0004, -$0005, -$0005
        .word -$0005, -$0005, -$0004, -$0004, -$0003, -$0002, -$0001, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0001, $0001, $0002, $0002, $0002, $0002
        .word $0001, $0001, $0000, $0000, $0000, $0000, -$0001, -$0001
        .word -$0002, -$0002, -$0002, -$0002, -$0001, -$0001, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0001, $0001
        .word $0002, $0002, $0002, $0002, $0001, $0001, $0000, $0000
        .word $0000, $0000, -$0001, -$0001, -$0002, -$0002, -$0002, -$0002
        .word -$0001, -$0001, $0000, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0001
        .word $0001, $0002, $0002, $0002, $0002, $0001, $0001, $0000
        .word $0000, $0000, $0000, -$0001, -$0001, -$0002, -$0002, -$0002
        .word -$0002, -$0001, -$0001, $0000, $0000, $0000, $0000, $0000
        .word $0000, $0000, $0000, $0000, $0000, $0001, $0001, $0002
        .word $0002, $0003, $0003, $0003, $0003, $0002, $0002, $0001
        .word $0001, $0000, $0000, $0000, $0000, -$0001, -$0001, -$0002
        .word -$0002, -$0003, -$0003, -$0003, -$0003, -$0002, -$0002, -$0001
        .word -$0001, $0000, $0000, $0000, $0000, $0001, $0001, $0002
        .word $0002, $0003, $0003, $0003, $0003, $0002, $0002, $0001
        .word $0001, $0000, $0000, $0000, $0000, -$0001, -$0001, -$0002
        .word -$0002, -$0003, -$0003, -$0003, -$0003, -$0002, -$0002, -$0001
        .word -$0001, $0000, $0000, $0000, $0000, $0001, $0001, $0002
        .word $0002, $0003, $0003, $0003, $0003, $0002, $0002, $0001
        .word $0001, $0000, $0000, $0000, $0000, -$0001, -$0001, -$0002
        .word -$0002, -$0003, -$0003, -$0003, -$0003, -$0002, -$0002, -$0001
        .word -$0001, $0000
        .byte $00, $00, $FE, $FE, $FD, $FB, $EF, $BD, $EE, $ED, $AA, $48, $88, $42, $08, $20
        .byte $40, $80, $80, $80, $40, $20, $10, $08, $04, $02, $01

        ; 97/FDC1

    .endsection TitleSceneDataSection


    .section TitleSceneSpriteAnimationsSection

      .al
      .xl

      aTitleSceneSpriteAnimScript1 ; 99/F6C1
        .byte $01, $03, $02, $03, $03, $03, $04, $03, $80, $04
      aTitleSceneSpriteAnimScript2 ; 99/F6CB
        .byte $05, $03, $06, $03, $07, $03, $08, $03, $80, $04
      aTitleSceneSpriteAnimScript3 ; 99/F6D5
        .byte $09, $03, $0A, $03, $0B, $03, $0C, $03, $80, $04
      aTitleSceneSpriteAnimScript4 ; 99/F6DF
        .byte $01, $03, $02, $03, $03, $03, $04, $03, $0D, $03, $0E, $03, $0F, $03, $10, $03
        .byte $80, $04
      aTitleSceneSpriteAnimScript5 ; 99/F6F1
        .byte $05, $03, $06, $03, $07, $03, $08, $03, $15, $03, $16, $03, $17, $03, $18, $03
        .byte $80, $04
      aTitleSceneSpriteAnimScript6 ; 99/F703
        .byte $09, $03, $0A, $03, $0B, $03, $0C, $03, $19, $03, $1A, $03, $1B, $03, $1C, $03
        .byte $80, $04

      aTitleSceneSpriteFrameTable1 ; 99/F715

        .word _F715_F74D - aTitleSceneSpriteFrameTable1
        .word _F715_F76D - aTitleSceneSpriteFrameTable1
        .word _F715_F78D - aTitleSceneSpriteFrameTable1
        .word _F715_F7AD - aTitleSceneSpriteFrameTable1
        .word _F715_F7CD - aTitleSceneSpriteFrameTable1
        .word _F715_F7D4 - aTitleSceneSpriteFrameTable1
        .word _F715_F7DB - aTitleSceneSpriteFrameTable1
        .word _F715_F7E2 - aTitleSceneSpriteFrameTable1
        .word _F715_F7E9 - aTitleSceneSpriteFrameTable1
        .word _F715_F7F0 - aTitleSceneSpriteFrameTable1
        .word _F715_F7F7 - aTitleSceneSpriteFrameTable1
        .word _F715_F7FE - aTitleSceneSpriteFrameTable1
        .word _F715_F805 - aTitleSceneSpriteFrameTable1
        .word _F715_F825 - aTitleSceneSpriteFrameTable1
        .word _F715_F845 - aTitleSceneSpriteFrameTable1
        .word _F715_F865 - aTitleSceneSpriteFrameTable1
        .word _F715_F885 - aTitleSceneSpriteFrameTable1
        .word _F715_F8A5 - aTitleSceneSpriteFrameTable1
        .word _F715_F8C5 - aTitleSceneSpriteFrameTable1
        .word _F715_F8E5 - aTitleSceneSpriteFrameTable1
        .word _F715_F905 - aTitleSceneSpriteFrameTable1
        .word _F715_F90C - aTitleSceneSpriteFrameTable1
        .word _F715_F913 - aTitleSceneSpriteFrameTable1
        .word _F715_F91A - aTitleSceneSpriteFrameTable1
        .word _F715_F921 - aTitleSceneSpriteFrameTable1
        .word _F715_F928 - aTitleSceneSpriteFrameTable1
        .word _F715_F92F - aTitleSceneSpriteFrameTable1
        .word _F715_F936 - aTitleSceneSpriteFrameTable1

      _F715_F74D ; 99/F74D
        .byte $06, $00, $00, $00, $04, $21, $38, $F8, $01, $04, $20, $38, $00, $00, $FC, $11
        .byte $38, $F8, $01, $FC, $10, $38, $00, $00, $F4, $01, $38, $F8, $01, $F4, $00, $38

      _F715_F76D ; 99/F76D
        .byte $06, $00, $00, $00, $04, $23, $38, $F8, $01, $04, $22, $38, $00, $00, $FC, $13
        .byte $38, $F8, $01, $FC, $12, $38, $00, $00, $F4, $03, $38, $F8, $01, $F4, $02, $38

      _F715_F78D ; 99/F78D
        .byte $06, $00, $00, $00, $04, $25, $38, $F8, $01, $04, $24, $38, $00, $00, $FC, $15
        .byte $38, $F8, $01, $FC, $14, $38, $00, $00, $F4, $05, $38, $F8, $01, $F4, $04, $38

      _F715_F7AD ; 99/F7AD
        .byte $06, $00, $00, $00, $04, $27, $38, $F8, $01, $04, $26, $38, $00, $00, $FC, $17
        .byte $38, $F8, $01, $FC, $16, $38, $00, $00, $F4, $07, $38, $F8, $01, $F4, $06, $38

      _F715_F7CD ; 99/F7CD
        .byte $01, $00, $FC, $01, $FC, $08, $00

      _F715_F7D4 ; 99/F7D4
        .byte $01, $00, $FC, $01, $FC, $0A, $00

      _F715_F7DB ; 99/F7DB
        .byte $01, $00, $FC, $01, $FC, $0C, $00

      _F715_F7E2 ; 99/F7E2
        .byte $01, $00, $FC, $01, $FC, $0E, $00

      _F715_F7E9 ; 99/F7E9
        .byte $01, $00, $FB, $C3, $F6, $18, $38

      _F715_F7F0 ; 99/F7F0
        .byte $01, $00, $FB, $C3, $F6, $1A, $38

      _F715_F7F7 ; 99/F7F7
        .byte $01, $00, $FB, $C3, $F6, $1C, $38

      _F715_F7FE ; 99/F7FE
        .byte $01, $00, $FB, $C3, $F6, $1E, $38

      _F715_F805 ; 99/F805
        .byte $06, $00, $00, $00, $04, $91, $38, $F8, $01, $04, $90, $38, $00, $00, $FC, $81
        .byte $38, $F8, $01, $FC, $80, $38, $00, $00, $F4, $71, $38, $F8, $01, $F4, $70, $38

      _F715_F825 ; 99/F825
        .byte $06, $00, $00, $00, $04, $93, $38, $F8, $01, $04, $92, $38, $00, $00, $FC, $83
        .byte $38, $F8, $01, $FC, $82, $38, $00, $00, $F4, $73, $38, $F8, $01, $F4, $72, $38

      _F715_F845 ; 99/F845
        .byte $06, $00, $00, $00, $04, $95, $38, $F8, $01, $04, $94, $38, $00, $00, $FC, $85
        .byte $38, $F8, $01, $FC, $84, $38, $00, $00, $F4, $75, $38, $F8, $01, $F4, $74, $38

      _F715_F865 ; 99/F865
        .byte $06, $00, $00, $00, $04, $97, $38, $F8, $01, $04, $96, $38, $00, $00, $FC, $87
        .byte $38, $F8, $01, $FC, $86, $38, $00, $00, $F4, $77, $38, $F8, $01, $F4, $76, $38

      _F715_F885 ; 99/F885
        .byte $06, $00, $00, $00, $04, $99, $38, $F8, $01, $04, $98, $38, $00, $00, $FC, $89
        .byte $38, $F8, $01, $FC, $88, $38, $00, $00, $F4, $79, $38, $F8, $01, $F4, $78, $38

      _F715_F8A5 ; 99/F8A5
        .byte $06, $00, $00, $00, $04, $9B, $38, $F8, $01, $04, $9A, $38, $00, $00, $FC, $8B
        .byte $38, $F8, $01, $FC, $8A, $38, $00, $00, $F4, $7B, $38, $F8, $01, $F4, $7A, $38

      _F715_F8C5 ; 99/F8C5
        .byte $06, $00, $00, $00, $04, $9D, $38, $F8, $01, $04, $9C, $38, $00, $00, $FC, $8D
        .byte $38, $F8, $01, $FC, $8C, $38, $00, $00, $F4, $7D, $38, $F8, $01, $F4, $7C, $38

      _F715_F8E5 ; 99/F8E5
        .byte $06, $00, $00, $00, $04, $9F, $38, $F8, $01, $04, $9E, $38, $00, $00, $FC, $8F
        .byte $38, $F8, $01, $FC, $8E, $38, $00, $00, $F4, $7F, $38, $F8, $01, $F4, $7E, $38

      _F715_F905 ; 99/F905
        .byte $01, $00, $FC, $01, $FC, $0E, $80

      _F715_F90C ; 99/F90C
        .byte $01, $00, $FC, $01, $FC, $0A, $80

      _F715_F913 ; 99/F913
        .byte $01, $00, $FC, $01, $FC, $0C, $80

      _F715_F91A ; 99/F91A
        .byte $01, $00, $FC, $01, $FC, $0E, $80

      _F715_F921 ; 99/F921
        .byte $01, $00, $FB, $C3, $F6, $18, $08

      _F715_F928 ; 99/F928
        .byte $01, $00, $FB, $C3, $F6, $1A, $B8

      _F715_F92F ; 99/F92F
        .byte $01, $00, $FB, $C3, $F6, $1C, $B8

      _F715_F936 ; 99/F936
        .byte $01, $00, $FB, $C3, $F6, $1E, $B8

        ; 99/F93D
      aTitleSceneCrusaderAnimScript01 ; 99/F93D
        .byte $01, $10, $80, $01
      aTitleSceneCrusaderAnimScript02 ; 99/F941
        .byte $02, $10, $80, $01
      aTitleSceneCrusaderAnimScript03 ; 99/F945
        .byte $03, $10, $80, $01
      aTitleSceneCrusaderAnimScript04 ; 99/F949
        .byte $04, $10, $80, $01
      aTitleSceneCrusaderAnimScript05 ; 99/F94D
        .byte $05, $10, $80, $01
      aTitleSceneCrusaderAnimScript06 ; 99/F951
        .byte $06, $10, $80, $01
      aTitleSceneCrusaderAnimScript07 ; 99/F955
        .byte $07, $10, $80, $01
      aTitleSceneCrusaderAnimScript08 ; 99/F959
        .byte $08, $10, $80, $01
      aTitleSceneCrusaderAnimScript09 ; 99/F95D
        .byte $09, $10, $80, $01
      aTitleSceneCrusaderAnimScript10 ; 99/F961
        .byte $0A, $10, $80, $01
      aTitleSceneCrusaderAnimScript11 ; 99/F965
        .byte $0B, $10, $80, $01
      aTitleSceneCrusaderAnimScript12 ; 99/F969
        .byte $0C, $10, $80, $01

      aTitleSceneCrusaderFrameTable ; 99/F96D

        .word _F96D_F985 - aTitleSceneCrusaderFrameTable
        .word _F96D_F99B - aTitleSceneCrusaderFrameTable
        .word _F96D_F9B1 - aTitleSceneCrusaderFrameTable
        .word _F96D_F9C7 - aTitleSceneCrusaderFrameTable
        .word _F96D_F9DD - aTitleSceneCrusaderFrameTable
        .word _F96D_F9F3 - aTitleSceneCrusaderFrameTable
        .word _F96D_FA09 - aTitleSceneCrusaderFrameTable
        .word _F96D_FA1F - aTitleSceneCrusaderFrameTable
        .word _F96D_FA35 - aTitleSceneCrusaderFrameTable
        .word _F96D_FA4B - aTitleSceneCrusaderFrameTable
        .word _F96D_FA61 - aTitleSceneCrusaderFrameTable
        .word _F96D_FA77 - aTitleSceneCrusaderFrameTable

      _F96D_F985 ; 99/F985
        .byte $04, $00, $00, $C2, $00, $22, $3E, $F0, $C3, $00, $20, $3E, $00, $C2, $F0, $02
        .byte $3E, $F0, $C3, $F0, $00, $3E

      _F96D_F99B ; 99/F99B
        .byte $04, $00, $00, $C2, $00, $26, $3E, $F0, $C3, $00, $24, $3E, $00, $C2, $F0, $06
        .byte $3E, $F0, $C3, $F0, $04, $3E

      _F96D_F9B1 ; 99/F9B1
        .byte $04, $00, $00, $C2, $00, $2A, $3E, $F0, $C3, $00, $28, $3E, $00, $C2, $F0, $0A
        .byte $3E, $F0, $C3, $F0, $08, $3E

      _F96D_F9C7 ; 99/F9C7
        .byte $04, $00, $00, $C2, $00, $2E, $3E, $F0, $C3, $00, $2C, $3E, $00, $C2, $F0, $0E
        .byte $3E, $F0, $C3, $F0, $0C, $3E

      _F96D_F9DD ; 99/F9DD
        .byte $04, $00, $00, $C2, $00, $62, $3E, $F0, $C3, $00, $60, $3E, $00, $C2, $F0, $42
        .byte $3E, $F0, $C3, $F0, $40, $3E

      _F96D_F9F3 ; 99/F9F3
        .byte $04, $00, $00, $C2, $00, $66, $3E, $F0, $C3, $00, $64, $3E, $00, $C2, $F0, $46
        .byte $3E, $F0, $C3, $F0, $44, $3E

      _F96D_FA09 ; 99/FA09
        .byte $04, $00, $00, $C2, $00, $6A, $3E, $F0, $C3, $00, $68, $3E, $00, $C2, $F0, $4A
        .byte $3E, $F0, $C3, $F0, $48, $3E

      _F96D_FA1F ; 99/FA1F
        .byte $04, $00, $00, $C2, $00, $6E, $3E, $F0, $C3, $00, $6C, $3E, $00, $C2, $F0, $4E
        .byte $3E, $F0, $C3, $F0, $4C, $3E

      _F96D_FA35 ; 99/FA35
        .byte $04, $00, $00, $C2, $00, $A2, $3E, $F0, $C3, $00, $A0, $3E, $00, $C2, $F0, $82
        .byte $3E, $F0, $C3, $F0, $80, $3E

      _F96D_FA4B ; 99/FA4B
        .byte $04, $00, $00, $C2, $00, $A6, $3E, $F0, $C3, $00, $A4, $3E, $00, $C2, $F0, $86
        .byte $3E, $F0, $C3, $F0, $84, $3E

      _F96D_FA61 ; 99/FA61
        .byte $04, $00, $00, $C2, $00, $AA, $3E, $F0, $C3, $00, $A8, $3E, $00, $C2, $F0, $8A
        .byte $3E, $F0, $C3, $F0, $88, $3E

      _F96D_FA77 ; 99/FA77
        .byte $04, $00, $00, $C2, $00, $AE, $3E, $F0, $C3, $00, $AC, $3E, $00, $C2, $F0, $8E
        .byte $3E, $F0, $C3, $F0, $8C, $3E

    .endsection TitleSceneSpriteAnimationsSection


    .section TitleData99Section

      .al
      .xl

      aTitleSpriteStill00 ; 99/FA8D

        .byte $01, $10, $80, $01

      aTitleSpriteStill01 ; 99/FA91

        .byte $02, $01, $80, $01

      aTitleSpriteStill02 ; 99/FA95

        .byte $03, $02
        .byte $80, $01

      aTitleSpriteStill03 ; 99/FA99

        .byte $04, $02, $80, $01

      aTitleSpriteStill04 ; 99/FA9D

        .byte $05, $02, $80, $01

      aTitleSpriteStill05 ; 99/FAA1

        .byte $06, $02, $80, $01

      aTitleSpriteStill06 ; 99/FAA5

        .byte $07, $01
        .byte $80, $01

      aTitleSpriteStill07 ; 99/FAA9

        .byte $08, $02, $80, $01

      aTitleSpriteStill08 ; 99/FAAD

        .byte $09, $01, $80, $01

      aTitleSpriteStill09 ; 99/FAB1

        .byte $0A, $01, $80, $01

      aTitleSpriteStill10 ; 99/FAB5

        .byte $0B, $01
        .byte $80, $01

      aTitleSpriteStill11 ; 99/FAB9

        .byte $0C, $01, $80, $01

      aTitleSpriteStill12 ; 99/FABD

        .byte $0D, $01, $80, $01

        ; 99/FAC1

      aTitleSpriteFrames ; 99/FAC1

        .word _FAC1_FADB - aTitleSpriteFrames
        .word _FAC1_FBA0 - aTitleSpriteFrames
        .word _FAC1_FBF2 - aTitleSpriteFrames
        .word _FAC1_FC1C - aTitleSpriteFrames
        .word _FAC1_FC46 - aTitleSpriteFrames
        .word _FAC1_FC70 - aTitleSpriteFrames
        .word _FAC1_FC9F - aTitleSpriteFrames
        .word _FAC1_FCD3 - aTitleSpriteFrames
        .word _FAC1_FCF8 - aTitleSpriteFrames
        .word _FAC1_FD22 - aTitleSpriteFrames
        .word _FAC1_FD51 - aTitleSpriteFrames
        .word _FAC1_FD7B - aTitleSpriteFrames
        .word _FAC1_FD9B - aTitleSpriteFrames

      _FAC1_FADB ; 99/FADB
        .byte $27, $00, $60, $C2, $07, $42, $24, $58, $00, $0F, $45, $24, $50, $00, $0F, $44
        .byte $24, $50, $C2, $FF, $40, $24, $48, $00, $F7, $33, $24, $40, $00, $F7, $32, $24
        .byte $40, $C2, $FF, $2D, $24, $30, $00, $EF, $0F, $24, $30, $C2, $F7, $20, $24, $E0
        .byte $01, $DF, $55, $24, $D8, $01, $DF, $54, $24, $2C, $00, $FF, $2A, $24, $1D, $00
        .byte $F9, $2A, $24, $0E, $00, $F3, $2A, $24, $FF, $01, $ED, $2A, $24, $24, $C2, $EF
        .byte $2B, $24, $15, $C2, $E9, $2B, $24, $06, $C2, $E3, $2B, $24, $F7, $C3, $DD, $2B
        .byte $24, $E8, $C3, $D7, $2B, $24, $F0, $01, $E7, $2A, $24, $C5, $C3, $E7, $0D, $24
        .byte $B5, $C3, $E7, $0B, $24, $B5, $C3, $D7, $09, $24, $D0, $01, $BF, $03, $24, $C8
        .byte $C3, $AF, $07, $24, $B8, $C3, $AF, $05, $24, $A0, $01, $B7, $14, $24, $90, $01
        .byte $AF, $02, $24, $90, $C3, $B7, $12, $24, $88, $01, $BF, $04, $24, $80, $C3, $AF
        .byte $00, $24, $E0, $C3, $CF, $4C, $24, $D0, $C3, $CF, $4A, $24, $C0, $C3, $CF, $48
        .byte $24, $B0, $C3, $CF, $46, $24, $C0, $C3, $BF, $28, $24, $B0, $C3, $BF, $26, $24
        .byte $A0, $C3, $BF, $24, $24

      _FAC1_FBA0 ; 99/FBA0
        .byte $10, $00, $C5, $C3, $E7, $0D, $24, $B5, $C3, $E7, $0B, $24, $B5, $C3, $D7, $09
        .byte $24, $D0, $01, $BF, $03, $24, $C8, $C3, $AF, $07, $24, $B8, $C3, $AF, $05, $24
        .byte $A0, $01, $B7, $14, $24, $90, $01, $AF, $02, $24, $90, $C3, $B7, $12, $24, $88
        .byte $01, $BF, $04, $24, $80, $C3, $AF, $00, $24, $C0, $C3, $CF, $48, $24, $B0, $C3
        .byte $CF, $46, $24, $C0, $C3, $BF, $28, $24, $B0, $C3, $BF, $26, $24, $A0, $C3, $BF
        .byte $24, $24

      _FAC1_FBF2 ; 99/FBF2
        .byte $08, $00, $8C, $01, $20, $21, $29, $84, $01, $20, $20, $29, $85, $C3, $10, $00
        .byte $29, $8D, $C3, $00, $E0, $28, $96, $C3, $F0, $C0, $28, $96, $C3, $E0, $A0, $28
        .byte $9E, $C3, $D0, $80, $28, $A6, $01, $B8, $1F, $28

      _FAC1_FC1C ; 99/FC1C
        .byte $08, $00, $9C, $01, $20, $23, $29, $94, $01, $20, $22, $29, $95, $C3, $10, $02
        .byte $29, $9D, $C3, $00, $E2, $28, $A6, $C3, $F0, $C2, $28, $A6, $C3, $E0, $A2, $28
        .byte $AE, $C3, $D0, $82, $28, $B0, $C3, $C0, $62, $28

      _FAC1_FC46 ; 99/FC46
        .byte $08, $00, $AC, $01, $20, $25, $29, $A4, $01, $20, $24, $29, $A5, $C3, $10, $04
        .byte $29, $AD, $C3, $00, $E4, $28, $B6, $C3, $F0, $C4, $28, $B6, $C3, $E0, $A4, $28
        .byte $BE, $C3, $D0, $84, $28, $C0, $C3, $C0, $64, $28

      _FAC1_FC70 ; 99/FC70
        .byte $09, $00, $C5, $01, $10, $08, $29, $B5, $C3, $10, $06, $29, $BD, $C3, $00, $E6
        .byte $28, $C6, $C3, $F0, $C6, $28, $C6, $C3, $E0, $A6, $28, $CE, $C3, $D0, $86, $28
        .byte $DC, $01, $B8, $3F, $28, $D4, $01, $B8, $2F, $28, $D0, $C3, $C0, $66, $28

      _FAC1_FC9F ; 99/FC9F
        .byte $0A, $00, $D5, $01, $10, $0A, $29, $CD, $01, $10, $09, $29, $C5, $01, $10, $08
        .byte $29, $CD, $C3, $00, $E8, $28, $D6, $C3, $F0, $C8, $28, $D6, $C3, $E0, $A8, $28
        .byte $DE, $C3, $D0, $88, $28, $E4, $01, $B8, $4F, $28, $DC, $01, $B8, $3F, $28, $E0
        .byte $C3, $C0, $68, $28

      _FAC1_FCD3 ; 99/FCD3
        .byte $07, $00, $DD, $C3, $00, $EA, $28, $D5, $01, $10, $0A, $29, $E6, $C3, $F0, $CA
        .byte $28, $E6, $C3, $E0, $AA, $28, $EE, $C3, $D0, $8A, $28, $F0, $01, $C8, $7A, $28
        .byte $F0, $01, $C0, $6A, $28

      _FAC1_FCF8 ; 99/FCF8
        .byte $08, $00, $FE, $C3, $D0, $8C, $28, $F6, $C3, $E0, $AC, $28, $F6, $C3, $F0, $CC
        .byte $28, $EE, $01, $20, $2D, $29, $E6, $01, $20, $2C, $29, $E6, $C3, $10, $0C, $29
        .byte $D5, $01, $10, $0A, $29, $ED, $C3, $00, $EC, $28

      _FAC1_FD22 ; 99/FD22
        .byte $09, $00, $06, $C2, $F0, $CE, $28, $06, $C2, $E0, $AE, $28, $17, $00, $C8, $6B
        .byte $28, $0E, $C2, $D0, $8E, $28, $FD, $C3, $00, $EE, $28, $FE, $01, $20, $2F, $29
        .byte $F6, $01, $20, $2E, $29, $F6, $C3, $10, $0E, $29, $D5, $01, $10, $0A, $29

      _FAC1_FD51 ; 99/FD51
        .byte $08, $00, $06, $C2, $10, $3E, $29, $0D, $C2, $00, $50, $29, $16, $C2, $F0, $37
        .byte $29, $16, $C2, $E0, $18, $29, $27, $00, $C8, $6D, $28, $1F, $00, $C8, $6C, $28
        .byte $17, $00, $C8, $6B, $28, $1E, $C2, $D0, $30, $29

      _FAC1_FD7B ; 99/FD7B
        .byte $06, $00, $1D, $C2, $00, $52, $29, $26, $C2, $F0, $39, $29, $26, $C2, $E0, $1A
        .byte $29, $37, $00, $C8, $6F, $28, $2F, $00, $C8, $6E, $28, $2E, $C2, $D0, $32, $29

      _FAC1_FD9B ; 99/FD9B
        .byte $05, $00, $4E, $00, $C8, $7D, $28, $46, $00, $C8, $7C, $28, $36, $C2, $F0, $3B
        .byte $29, $3F, $00, $C8, $7B, $28, $3E, $C2, $D0, $34, $29

      aTitleFlashPaletteEffect0Unused ; 99/FDB6

        ; Read only by the unreferenced rlTitleStartFlashPaletteEffectsUnused.

        PALETTE_EFFECT_VALUE $00, $05, $10, $61, $04
      aTitleFlashPaletteEffect1Unused ; 99/FDBB

        ; Read only by the unreferenced rlTitleStartFlashPaletteEffectsUnused.

        PALETTE_EFFECT_VALUE $01, $05, $80, $61, $04

      aTitleFlashPaletteEffect2Unused ; 99/FDC0

        ; Read only by the unreferenced rlTitleStartFlashPaletteEffectsUnused.

        PALETTE_EFFECT_VALUE $02, $05, $F0, $01, $04

      aTitleIntroScene8PaletteEffect1 ; 99/FDC5

        PALETTE_EFFECT_VALUE_DATA $00, $07, $31, $0F, $02, aTitleScreenPalette1

      aTitleIntroScene8FlashPaletteEffect ; 99/FDCD

        PALETTE_EFFECT_VALUE_DATA $00, $07, $31, $0F, $01, aTitleScreenPalette1

      aTitleIntroScene8PaletteEffect2 ; 99/FDD5

        ; Started by rlTitleIntroScene8StartPaletteEffect2 (and the unreferenced rlTitleStartPaletteEffectAndFillBG1Unused).
        PALETTE_EFFECT_VALUE_DATA $02, $07, $21, $0F, $03, aTitleScreenPalette3

      aTitleIntroScene7DimPaletteEffect ; 99/FDDD
        PALETTE_EFFECT_VALUE_DATA $03, $07, $71, $0F, $10, $7FF636

      aTitleIntroScene2FadePaletteEffect ; 99/FDE5
        PALETTE_EFFECT_VALUE $00, $05, $15, $0B, $1E

      aTitleIntroScene7SpritePaletteEffect0 ; 99/FDEA
        PALETTE_EFFECT $00, $01, $F3, $03, aTitleIntroScene7SpritePaletteScript0

      aTitleIntroScene7SpritePaletteEffect1 ; 99/FDF1
        PALETTE_EFFECT $01, $01, $E3, $03, aTitleIntroScene7SpritePaletteScript1

      aTitleIntroScene7SpritePaletteScript0 ; 99/FDF8

        .byte $84, $7F, $FF, $86, $7F, $BA, $80, $7F, $FF
        .byte $84, $7F, $BA, $FE

      aTitleIntroScene7SpritePaletteScript1 ; 99/FE05

        .byte $85, $7F, $15, $83, $7F, $FF, $85, $7F, $BA, $82, $7F, $15
        .byte $89, $7F, $FF, $83, $7F, $BA, $FE

      aTitleLogoPaletteEffect ; 99/FE18
        PALETTE_EFFECT_VALUE_DATA $03, $07, $0D, $01, $00, aTitleLogoPaletteE02753

      aTitleFadeOutPaletteEffect0 ; 99/FE20
        PALETTE_EFFECT_VALUE $00, $05, $11, $38, $00

      aTitleFadeOutPaletteEffect1 ; 99/FE25
        PALETTE_EFFECT_VALUE $01, $05, $A1, $0F, $01

      aTitleFadeOutPaletteEffect2 ; 99/FE2A
        PALETTE_EFFECT_VALUE $02, $05, $C1, $0F, $01
        ; The rest is not read as part of the entry; nothing in the build reads it.
        .byte $80, $80, $80, $80, $80, $80, $80, $01, $02, $03, $05, $07, $09, $0B, $0D, $0F
        .byte $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
        .byte $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
        .byte $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
        .byte $0F, $0D, $0B, $09, $07, $05, $03, $02, $01, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80, $80
        .byte $80, $80, $80

      aTitleSprite0Definition2 ; 99/FE92

        TITLE_SPRITE aTitleSpriteStill00, aTitleSpriteFrames, $0198, $003E, $0000, $0000

      aTitleSprite1Definition2 ; 99/FE9F

        TITLE_SPRITE aTitleSpriteStill01, aTitleSpriteFrames, $0198, $003E, $0000, $0000

      aTitleSpriteDefinitions ; 99/FEAC

        TITLE_SPRITE aTitleSpriteStill00, aTitleSpriteFrames, $0088, $009E, $0000, $0000
        TITLE_SPRITE aTitleSpriteStill02, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill03, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill04, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill05, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill06, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill07, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill08, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill09, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill10, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill11, aTitleSpriteFrames, $009C, $009D, $0000, $0800
        TITLE_SPRITE aTitleSpriteStill12, aTitleSpriteFrames, $009C, $009D, $0000, $0800

      aTitleSprite0Motion ; 99/FF48

        ; X and Y steps for sprite 0 (rlStepTitleIntroScene8Sprite), ended by $80.

        .byte $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0F, $06
        .byte $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0F, $06, $0A, $04, $0A, $04
        .byte $05, $02, $05, $02
        .byte $80

      aTitleFlashSprite ; 99/FF6D

        _Sprites := [[(   0,    8), $00, SpriteSmall, $002, 3, 1, true, false]]
        _Sprites ..= [[(   8,    8), $00, SpriteSmall, $001, 3, 1, true, false]]
        _Sprites ..= [[(  16,    8), $00, SpriteSmall, $000, 3, 1, true, false]]
        _Sprites ..= [[(   0,    0), $00, SpriteSmall, $002, 3, 1, true, false]]
        _Sprites ..= [[(   8,    0), $00, SpriteSmall, $001, 3, 1, true, false]]
        _Sprites ..= [[(  16,    0), $00, SpriteSmall, $000, 3, 1, true, false]]
        _Sprites ..= [[(   0,   -8), $00, SpriteSmall, $002, 3, 1, true, false]]
        _Sprites ..= [[(   8,   -8), $00, SpriteSmall, $001, 3, 1, true, false]]
        _Sprites ..= [[(  16,   -8), $00, SpriteSmall, $000, 3, 1, true, false]]
        _Sprites ..= [[(   0,  -16), $00, SpriteSmall, $002, 3, 1, true, false]]
        _Sprites ..= [[(   8,  -16), $00, SpriteSmall, $001, 3, 1, true, false]]
        _Sprites ..= [[(  16,  -16), $00, SpriteSmall, $000, 3, 1, true, false]]
        _Sprites ..= [[(  -8,    8), $00, SpriteSmall, $002, 3, 1, false, false]]
        _Sprites ..= [[( -16,    8), $00, SpriteSmall, $001, 3, 1, false, false]]
        _Sprites ..= [[( -24,    8), $00, SpriteSmall, $000, 3, 1, false, false]]
        _Sprites ..= [[(  -8,    0), $00, SpriteSmall, $002, 3, 1, false, false]]
        _Sprites ..= [[( -16,    0), $00, SpriteSmall, $001, 3, 1, false, false]]
        _Sprites ..= [[( -24,    0), $00, SpriteSmall, $000, 3, 1, false, false]]
        _Sprites ..= [[(  -8,   -8), $00, SpriteSmall, $002, 3, 1, false, false]]
        _Sprites ..= [[( -16,   -8), $00, SpriteSmall, $001, 3, 1, false, false]]
        _Sprites ..= [[( -24,   -8), $00, SpriteSmall, $000, 3, 1, false, false]]
        _Sprites ..= [[(  -8,  -16), $00, SpriteSmall, $002, 3, 1, false, false]]
        _Sprites ..= [[( -16,  -16), $00, SpriteSmall, $001, 3, 1, false, false]]
        _Sprites ..= [[( -24,  -16), $00, SpriteSmall, $000, 3, 1, false, false]]

        .structSpriteArray aTitleFlashSprite._Sprites

        ; 99/FFE7

        ; 99/FFE7

    .endsection TitleData99Section


    .section Data99FFE7Section

      .al
      .xl

      aTitleCaptionScrolls ; 99/FFE7

        ; Read by rlShowNextTitleCaption: BG1's horizontal scroll for each
        ; caption, which centres the jpn text drawn from the strip's left
        ; edge. A localized build draws its captions centred (TITLE_CAPTION_TILES_BYTES).

        .if LANG == "jpn"
          .byte $BC, $CA, $D1, $C9, $D8, $CD, $CA, $D8, $B4, $D8, $9F, $C9, $BC, $00, $00, $00
        .else
          .fill 16, $00
        .endif
        .byte $00, $00, $00, $00, $00, $00, $00, $00, $00

        ; 9A/0000

    .endsection Data99FFE7Section
