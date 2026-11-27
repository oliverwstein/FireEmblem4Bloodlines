; Kerning pairs for dialogue font page 0, read by
; rsDialogueAdjustCharacterWidthByNextCharacter (engine/dialogue/dialogue.asm)
; when the next character has no flag in DialogueAdjustPriorCharacterWidth.asm.
; aDialogueCustomWidthAdjustTable has a word pointer (bank $91) for each next
; character ($10 on); the routine reads bytes on from it until the word $0200
; and takes 1 pixel off the current character if one of them is that
; character. The lists run on into each other up to the first $00 $02, so a
; list holds every byte up to aDialogueCustomWidth78.

aDialogueCustomWidth00 ; 91/9F71

  .byte $09
  .byte $4B
  .byte $02

aDialogueCustomWidth01 ; 91/9F74

  .byte $09
  .byte $4B
  .byte $02

aDialogueCustomWidth02 ; 91/9F77

  .byte $09
  .byte $13
  .byte $35
  .byte $3A
  .byte $4C
  .byte $2D
  .byte $02

aDialogueCustomWidth03 ; 91/9F7E

  .byte $09
  .byte $1D
  .byte $1F
  .byte $25
  .byte $3E
  .byte $41
  .byte $02

aDialogueCustomWidth04 ; 91/9F85

  .byte $09
  .byte $22
  .byte $1F
  .byte $24
  .byte $25
  .byte $37
  .byte $3E
  .byte $4B
  .byte $4C
  .byte $02

aDialogueCustomWidth05 ; 91/9F8F

  .byte $09
  .byte $20
  .byte $22
  .byte $25
  .byte $3E
  .byte $46
  .byte $4B
  .byte $4D
  .byte $4E
  .byte $02

aDialogueCustomWidth06 ; 91/9F99

  .byte $09
  .byte $1D
  .byte $1F
  .byte $22
  .byte $25
  .byte $37
  .byte $3E
  .byte $48
  .byte $4B
  .byte $4D
  .byte $4E
  .byte $50
  .byte $02

aDialogueCustomWidth07 ; 91/9FA6

  .byte $09
  .byte $18
  .byte $1C
  .byte $1D
  .byte $1F
  .byte $20
  .byte $22
  .byte $25
  .byte $4B
  .byte $51
  .byte $02

aDialogueCustomWidth08 ; 91/9FB1

  .byte $09
  .byte $43
  .byte $56
  .byte $02

aDialogueCustomWidth09 ; 91/9FB5

  .byte $09
  .byte $22
  .byte $3E
  .byte $43
  .byte $4B
  .byte $4C
  .byte $02

aDialogueCustomWidth0A ; 91/9FBC

  .byte $09
  .byte $48
  .byte $02

aDialogueCustomWidth0B ; 91/9FBF

  .word $0200

aDialogueCustomWidth0C ; 91/9FC1

  .byte $09
  .byte $1F
  .byte $29
  .byte $23
  .byte $25
  .byte $37
  .byte $3C
  .byte $4B
  .byte $02

aDialogueCustomWidth0D ; 91/9FCA

  .byte $09
  .byte $1F
  .byte $24
  .byte $25
  .byte $2F
  .byte $4B
  .byte $02

aDialogueCustomWidth0E ; 91/9FD1

  .byte $09
  .byte $43
  .byte $4B
  .byte $02

aDialogueCustomWidth0F ; 91/9FD5

  .byte $09
  .byte $13
  .byte $18
  .byte $4B
  .byte $4E
  .byte $02

aDialogueCustomWidth10 ; 91/9FDB

  .byte $09
  .byte $13
  .byte $18
  .byte $1F
  .byte $4B
  .byte $4C
  .byte $02

aDialogueCustomWidth11 ; 91/9FE2

  .byte $09
  .byte $16
  .byte $18
  .byte $1D
  .byte $20
  .byte $25
  .byte $37
  .byte $38
  .byte $3C
  .byte $4D
  .byte $4F
  .byte $02

aDialogueCustomWidth12 ; 91/9FEE

  .word $0200

aDialogueCustomWidth13 ; 91/9FF0

  .byte $09
  .byte $13
  .byte $18
  .byte $25
  .byte $4E
  .byte $02

aDialogueCustomWidth14 ; 91/9FF6

  .byte $09
  .byte $13
  .byte $18
  .byte $1F
  .byte $25
  .byte $4B
  .byte $4C
  .byte $4D
  .byte $02

aDialogueCustomWidth15 ; 91/9FFF

  .byte $09
  .byte $13
  .byte $18
  .byte $4B
  .byte $4D
  .byte $02

aDialogueCustomWidth16 ; 91/A005

  .byte $09
  .byte $18
  .byte $1D
  .byte $4D
  .byte $02

aDialogueCustomWidth17 ; 91/A00A

  .byte $09
  .byte $13
  .byte $1C
  .byte $18
  .byte $1D
  .byte $1F
  .byte $25
  .byte $48
  .byte $4B
  .byte $4D
  .byte $02

aDialogueCustomWidth18 ; 91/A015

  .byte $09
  .byte $1F
  .byte $22
  .byte $4B
  .byte $4C
  .byte $4E
  .byte $02

aDialogueCustomWidth19 ; 91/A01C

  .byte $09
  .byte $13
  .byte $25
  .byte $4B
  .byte $02

aDialogueCustomWidth1A ; 91/A021

  .word $0200

aDialogueCustomWidth1B ; 91/A023

  .byte $09
  .byte $22
  .byte $02

aDialogueCustomWidth1C ; 91/A026

  .word $0200

aDialogueCustomWidth1D ; 91/A028

  .byte $09
  .byte $1F
  .byte $22
  .byte $1D
  .byte $42
  .byte $43
  .byte $4D
  .byte $02

aDialogueCustomWidth1E ; 91/A030

  .byte $09
  .byte $13
  .byte $1F
  .byte $20
  .byte $22
  .byte $23
  .byte $25
  .byte $39
  .byte $3D
  .byte $48
  .byte $4B
  .byte $4C
  .byte $4F
  .byte $02

aDialogueCustomWidth1F ; 91/A03E

  .byte $09
  .byte $18
  .byte $29
  .byte $37
  .byte $22
  .byte $02

aDialogueCustomWidth20 ; 91/A044

  .word $0200

aDialogueCustomWidth21 ; 91/A046

  .byte $09
  .byte $11
  .byte $18
  .byte $1C
  .byte $1D
  .byte $25
  .byte $37
  .byte $41
  .byte $48
  .byte $4B
  .byte $4D
  .byte $02

aDialogueCustomWidth22 ; 91/A052

  .byte $09
  .byte $18
  .byte $1D
  .byte $1F
  .byte $20
  .byte $37
  .byte $41
  .byte $4D
  .byte $53
  .byte $02

aDialogueCustomWidth23 ; 91/A05C

  .byte $09
  .byte $13
  .byte $15
  .byte $53
  .byte $54
  .byte $02

aDialogueCustomWidth24 ; 91/A062

  .byte $09
  .byte $13
  .byte $18
  .byte $1C
  .byte $1D
  .byte $1F
  .byte $22
  .byte $41
  .byte $4B
  .byte $4C
  .byte $4D
  .byte $4E
  .byte $02

aDialogueCustomWidth25 ; 91/A06F

  .byte $09
  .byte $18
  .byte $41
  .byte $48
  .byte $4C
  .byte $4D
  .byte $4F
  .byte $51
  .byte $02

aDialogueCustomWidth26 ; 91/A078

  .byte $09
  .byte $1D
  .byte $35
  .byte $48
  .byte $4C
  .byte $4D
  .byte $4E
  .byte $02

aDialogueCustomWidth27 ; 91/A080

  .byte $09
  .byte $1F
  .byte $43
  .byte $4B
  .byte $4C
  .byte $4D
  .byte $02

aDialogueCustomWidth28 ; 91/A087

  .byte $09
  .byte $13
  .byte $18
  .byte $1D
  .byte $25
  .byte $37
  .byte $6C
  .byte $02

aDialogueCustomWidth29 ; 91/A08F

  .byte $09
  .byte $1C
  .byte $1D
  .byte $1E
  .byte $22
  .byte $3E
  .byte $41
  .byte $43
  .byte $46
  .byte $47
  .byte $4C
  .byte $4D
  .byte $4F
  .byte $02

aDialogueCustomWidth2A ; 91/A09D

  .byte $09
  .byte $13
  .byte $18
  .byte $1F
  .byte $20
  .byte $48
  .byte $4E
  .byte $02

aDialogueCustomWidth2B ; 91/A0A5

  .byte $09
  .byte $1C
  .byte $02

aDialogueCustomWidth2C ; 91/A0A8

  .byte $09
  .byte $1C
  .byte $02

aDialogueCustomWidth2D ; 91/A0AB

  .byte $09
  .byte $1F
  .byte $02

aDialogueCustomWidth2E ; 91/A0AE

  .byte $09
  .byte $22
  .byte $02

aDialogueCustomWidth2F ; 91/A0B1

  .word $0200

aDialogueCustomWidth30 ; 91/A0B3

  .byte $09
  .byte $18
  .byte $02

aDialogueCustomWidth31 ; 91/A0B6

  .byte $09
  .byte $13
  .byte $1D
  .byte $1F
  .byte $29
  .byte $2F
  .byte $36
  .byte $02

aDialogueCustomWidth32 ; 91/A0BE

  .byte $09
  .byte $13
  .byte $1F
  .byte $38
  .byte $02

aDialogueCustomWidth33 ; 91/A0C3

  .byte $09
  .byte $1C
  .byte $1F
  .byte $02

aDialogueCustomWidth34 ; 91/A0C7

  .byte $09
  .byte $18
  .byte $4B
  .byte $4D
  .byte $4F
  .byte $02

aDialogueCustomWidth35 ; 91/A0CD

  .word $0200

aDialogueCustomWidth36 ; 91/A0CF

  .byte $09
  .byte $18
  .byte $02

aDialogueCustomWidth37 ; 91/A0D2

  .byte $09
  .byte $18
  .byte $02

aDialogueCustomWidth38 ; 91/A0D5

  .word $0200

aDialogueCustomWidth39 ; 91/A0D7

  .byte $09
  .byte $18
  .byte $1F
  .byte $02

aDialogueCustomWidth3A ; 91/A0DB

  .word $0200

aDialogueCustomWidth3B ; 91/A0DD

  .byte $09
  .byte $25
  .byte $1F
  .byte $02

aDialogueCustomWidth3C ; 91/A0E1

  .word $0200

aDialogueCustomWidth3D ; 91/A0E3

  .byte $09
  .byte $4B
  .byte $02

aDialogueCustomWidth3E ; 91/A0E6

  .word $0200

aDialogueCustomWidth3F ; 91/A0E8

  .byte $09
  .byte $13
  .byte $1F
  .byte $20
  .byte $22
  .byte $23
  .byte $24
  .byte $46
  .byte $48
  .byte $4C
  .byte $4D
  .byte $02

aDialogueCustomWidth40 ; 91/A0F4

  .word $0200

aDialogueCustomWidth41 ; 91/A0F6

  .byte $09
  .byte $66
  .byte $02

aDialogueCustomWidth42 ; 91/A0F9

  .byte $09
  .byte $74
  .byte $90
  .byte $02

aDialogueCustomWidth43 ; 91/A0FD

  .byte $09
  .byte $88
  .byte $02

aDialogueCustomWidth44 ; 91/A100

  .word $0200

aDialogueCustomWidth45 ; 91/A102

  .byte $09
  .byte $61
  .byte $86
  .byte $93
  .byte $A3
  .byte $A8
  .byte $02

aDialogueCustomWidth46 ; 91/A109

  .word $0200

aDialogueCustomWidth47 ; 91/A10B

  .byte $09
  .byte $89
  .byte $92
  .byte $02

aDialogueCustomWidth48 ; 91/A10F

  .word $0200

aDialogueCustomWidth49 ; 91/A111

  .byte $09
  .byte $6C
  .byte $02

aDialogueCustomWidth4A ; 91/A114

  .byte $09
  .byte $6C
  .byte $88
  .byte $02

aDialogueCustomWidth4B ; 91/A118

  .byte $09
  .byte $73
  .byte $02

aDialogueCustomWidth4C ; 91/A11B

  .byte $09
  .byte $73
  .byte $9B
  .byte $02

aDialogueCustomWidth4D ; 91/A11F

  .word $0200

aDialogueCustomWidth4E ; 91/A121

  .byte $09
  .byte $6C
  .byte $02

aDialogueCustomWidth4F ; 91/A124

  .byte $09
  .byte $6C
  .byte $02

aDialogueCustomWidth50 ; 91/A127

  .word $0200

aDialogueCustomWidth51 ; 91/A129

  .byte $09
  .byte $6C
  .byte $A2
  .byte $02

aDialogueCustomWidth52 ; 91/A12D

  .byte $09
  .byte $6C
  .byte $A2
  .byte $A4
  .byte $02

aDialogueCustomWidth53 ; 91/A132

  .byte $09
  .byte $6C
  .byte $02

aDialogueCustomWidth54 ; 91/A135

  .word $0200

aDialogueCustomWidth55 ; 91/A137

  .byte $09
  .byte $74
  .byte $A8
  .byte $02

aDialogueCustomWidth56 ; 91/A13B

  .word $0200

aDialogueCustomWidth57 ; 91/A13D

  .byte $09
  .byte $88
  .byte $02

aDialogueCustomWidth58 ; 91/A140

  .word $0200

aDialogueCustomWidth59 ; 91/A142

  .byte $09
  .byte $88
  .byte $02

aDialogueCustomWidth5A ; 91/A145

  .word $0200

aDialogueCustomWidth5B ; 91/A147

  .byte $09
  .byte $97
  .byte $A2
  .byte $02

aDialogueCustomWidth5C ; 91/A14B

  .word $0200

aDialogueCustomWidth5D ; 91/A14D

  .byte $09
  .byte $6C
  .byte $90
  .byte $9E
  .byte $A2
  .byte $02

aDialogueCustomWidth5E ; 91/A153

  .byte $09
  .byte $6C
  .byte $02

aDialogueCustomWidth5F ; 91/A156

  .byte $09
  .byte $72
  .byte $90
  .byte $94
  .byte $95
  .byte $97
  .byte $9E
  .byte $A2
  .byte $A4
  .byte $02

aDialogueCustomWidth60 ; 91/A160

  .word $0200

aDialogueCustomWidth61 ; 91/A162

  .byte $09
  .byte $88
  .byte $94
  .byte $02

aDialogueCustomWidth62 ; 91/A166

  .word $0200

aDialogueCustomWidth63 ; 91/A168

  .byte $09
  .byte $66
  .byte $02

aDialogueCustomWidth64 ; 91/A16B

  .word $0200

aDialogueCustomWidth65 ; 91/A16D

  .byte $09
  .byte $A2
  .byte $02

aDialogueCustomWidth66 ; 91/A170

  .word $0200

aDialogueCustomWidth67 ; 91/A172

  .byte $09
  .byte $88
  .byte $02

aDialogueCustomWidth68 ; 91/A175

  .word $0200

aDialogueCustomWidth69 ; 91/A177

  .word $0200

aDialogueCustomWidth6A ; 91/A179

  .byte $09
  .byte $88
  .byte $02

aDialogueCustomWidth6B ; 91/A17C

  .word $0200

aDialogueCustomWidth6C ; 91/A17E

  .byte $09
  .byte $88
  .byte $02

aDialogueCustomWidth6D ; 91/A181

  .word $0200

aDialogueCustomWidth6E ; 91/A183

  .byte $09
  .byte $88
  .byte $89
  .byte $02

aDialogueCustomWidth6F ; 91/A187

  .word $0200

aDialogueCustomWidth70 ; 91/A189

  .byte $09
  .byte $A1
  .byte $02

aDialogueCustomWidth71 ; 91/A18C

  .byte $09
  .byte $A1
  .byte $02

aDialogueCustomWidth72 ; 91/A18F

  .word $0200

aDialogueCustomWidth73 ; 91/A191

  .byte $09
  .byte $A1
  .byte $02

aDialogueCustomWidth74 ; 91/A194

  .byte $09
  .byte $A1
  .byte $02

aDialogueCustomWidth75 ; 91/A197

  .byte $09
  .byte $97
  .byte $A1
  .byte $02

aDialogueCustomWidth76 ; 91/A19B

  .byte $09
  .byte $A1
  .byte $02

aDialogueCustomWidth77 ; 91/A19E

  .byte $09
  .byte $A1
  .byte $02

aDialogueCustomWidth78 ; 91/A1A1

  .word $0200

aDialogueCustomWidth79 ; 91/A1A3

  .word $0200

aDialogueCustomWidthAdjustTable ; 91/A1A5

  .word <>aDialogueCustomWidth00 ; "あ"
  .word <>aDialogueCustomWidth01 ; "い"
  .word <>aDialogueCustomWidth02 ; "う"
  .word <>aDialogueCustomWidth03 ; "え"
  .word <>aDialogueCustomWidth04 ; "お"
  .word <>aDialogueCustomWidth05 ; "か"
  .word <>aDialogueCustomWidth06 ; "き"
  .word <>aDialogueCustomWidth07 ; "く"
  .word <>aDialogueCustomWidth08 ; "け"
  .word <>aDialogueCustomWidth09 ; "こ"
  .word <>aDialogueCustomWidth0A ; "さ"
  .word <>aDialogueCustomWidth0B ; "し"
  .word <>aDialogueCustomWidth0C ; "す"
  .word <>aDialogueCustomWidth0D ; "せ"
  .word <>aDialogueCustomWidth0E ; "そ"
  .word <>aDialogueCustomWidth0F ; "た"
  .word <>aDialogueCustomWidth10 ; "ち"
  .word <>aDialogueCustomWidth11 ; "つ"
  .word <>aDialogueCustomWidth12 ; "て"
  .word <>aDialogueCustomWidth13 ; "と"
  .word <>aDialogueCustomWidth14 ; "な"
  .word <>aDialogueCustomWidth15 ; "に"
  .word <>aDialogueCustomWidth16 ; "ぬ"
  .word <>aDialogueCustomWidth17 ; "ね"
  .word <>aDialogueCustomWidth18 ; "の"
  .word <>aDialogueCustomWidth19 ; "は"
  .word <>aDialogueCustomWidth1A ; "ひ"
  .word <>aDialogueCustomWidth1A ; "ふ"
  .word <>aDialogueCustomWidth1A ; "へ"
  .word <>aDialogueCustomWidth1A ; "ほ"
  .word <>aDialogueCustomWidth1A ; "ま"
  .word <>aDialogueCustomWidth1B ; "み"
  .word <>aDialogueCustomWidth1C ; "む"
  .word <>aDialogueCustomWidth1D ; "め"
  .word <>aDialogueCustomWidth1E ; "も"
  .word <>aDialogueCustomWidth1F ; "や"
  .word <>aDialogueCustomWidth20 ; "ゆ"
  .word <>aDialogueCustomWidth21 ; "よ"
  .word <>aDialogueCustomWidth22 ; "ら"
  .word <>aDialogueCustomWidth23 ; "り"
  .word <>aDialogueCustomWidth24 ; "る"
  .word <>aDialogueCustomWidth25 ; "れ"
  .word <>aDialogueCustomWidth26 ; "ろ"
  .word <>aDialogueCustomWidth27 ; "わ"
  .word <>aDialogueCustomWidth28 ; "を"
  .word <>aDialogueCustomWidth29 ; "ん"
  .word <>aDialogueCustomWidth2A ; "が"
  .word <>aDialogueCustomWidth2B ; "ぎ"
  .word <>aDialogueCustomWidth2C ; "ぐ"
  .word <>aDialogueCustomWidth2D ; "げ"
  .word <>aDialogueCustomWidth2E ; "ご"
  .word <>aDialogueCustomWidth2F ; "ざ"
  .word <>aDialogueCustomWidth30 ; "じ"
  .word <>aDialogueCustomWidth31 ; "ず"
  .word <>aDialogueCustomWidth32 ; "ぜ"
  .word <>aDialogueCustomWidth33 ; "ぞ"
  .word <>aDialogueCustomWidth34 ; "だ"
  .word <>aDialogueCustomWidth35 ; "ぢ"
  .word <>aDialogueCustomWidth35 ; "づ"
  .word <>aDialogueCustomWidth35 ; "で"
  .word <>aDialogueCustomWidth36 ; "ど"
  .word <>aDialogueCustomWidth37 ; "ば"
  .word <>aDialogueCustomWidth38 ; "び"
  .word <>aDialogueCustomWidth39 ; "ぶ"
  .word <>aDialogueCustomWidth3A ; "べ"
  .word <>aDialogueCustomWidth3A ; "ぼ"
  .word <>aDialogueCustomWidth3B ; "ぱ"
  .word <>aDialogueCustomWidth3C ; "ぴ"
  .word <>aDialogueCustomWidth3C ; "ぷ"
  .word <>aDialogueCustomWidth3C ; "ぺ"
  .word <>aDialogueCustomWidth3C ; "ぽ"
  .word <>aDialogueCustomWidth3C ; "ぁ"
  .word <>aDialogueCustomWidth3C ; "ぃ"
  .word <>aDialogueCustomWidth3C ; "ぅ"
  .word <>aDialogueCustomWidth3D ; "ぇ"
  .word <>aDialogueCustomWidth3E ; "ぉ"
  .word <>aDialogueCustomWidth3F ; "っ"
  .word <>aDialogueCustomWidth40 ; "ゃ"
  .word <>aDialogueCustomWidth40 ; "ゅ"
  .word <>aDialogueCustomWidth40 ; "ょ"
  .word <>aDialogueCustomWidth41 ; "ア"
  .word <>aDialogueCustomWidth42 ; "イ"
  .word <>aDialogueCustomWidth43 ; "ウ"
  .word <>aDialogueCustomWidth44 ; "エ"
  .word <>aDialogueCustomWidth45 ; "オ"
  .word <>aDialogueCustomWidth46 ; "カ"
  .word <>aDialogueCustomWidth46 ; "キ"
  .word <>aDialogueCustomWidth47 ; "ク"
  .word <>aDialogueCustomWidth48 ; "ケ"
  .word <>aDialogueCustomWidth49 ; "コ"
  .word <>aDialogueCustomWidth4A ; "サ"
  .word <>aDialogueCustomWidth4B ; "シ"
  .word <>aDialogueCustomWidth4C ; "ス"
  .word <>aDialogueCustomWidth4D ; "セ"
  .word <>aDialogueCustomWidth4D ; "ソ"
  .word <>aDialogueCustomWidth4E ; "タ"
  .word <>aDialogueCustomWidth4F ; "チ"
  .word <>aDialogueCustomWidth50 ; "ツ"
  .word <>aDialogueCustomWidth51 ; "テ"
  .word <>aDialogueCustomWidth52 ; "ト"
  .word <>aDialogueCustomWidth53 ; "ナ"
  .word <>aDialogueCustomWidth54 ; "ニ"
  .word <>aDialogueCustomWidth54 ; "ヌ"
  .word <>aDialogueCustomWidth54 ; "ネ"
  .word <>aDialogueCustomWidth55 ; "ノ"
  .word <>aDialogueCustomWidth56 ; "ハ"
  .word <>aDialogueCustomWidth56 ; "ヒ"
  .word <>aDialogueCustomWidth57 ; "フ"
  .word <>aDialogueCustomWidth58 ; "ヘ"
  .word <>aDialogueCustomWidth58 ; "ホ"
  .word <>aDialogueCustomWidth59 ; "マ"
  .word <>aDialogueCustomWidth5A ; "ミ"
  .word <>aDialogueCustomWidth5A ; "ム"
  .word <>aDialogueCustomWidth5B ; "メ"
  .word <>aDialogueCustomWidth5C ; "モ"
  .word <>aDialogueCustomWidth5C ; "ヤ"
  .word <>aDialogueCustomWidth5C ; "ユ"
  .word <>aDialogueCustomWidth5C ; "ヨ"
  .word <>aDialogueCustomWidth5D ; "ラ"
  .word <>aDialogueCustomWidth5E ; "リ"
  .word <>aDialogueCustomWidth5F ; "ル"
  .word <>aDialogueCustomWidth60 ; "レ"
  .word <>aDialogueCustomWidth60 ; "ロ"
  .word <>aDialogueCustomWidth60 ; "ワ"
  .word <>aDialogueCustomWidth60 ; "ン"
  .word <>aDialogueCustomWidth60 ; "ガ"
  .word <>aDialogueCustomWidth60 ; "ギ"
  .word <>aDialogueCustomWidth61 ; "グ"
  .word <>aDialogueCustomWidth62 ; "ゲ"
  .word <>aDialogueCustomWidth62 ; "ゴ"
  .word <>aDialogueCustomWidth63 ; "ザ"
  .word <>aDialogueCustomWidth64 ; "ジ"
  .word <>aDialogueCustomWidth65 ; "ズ"
  .word <>aDialogueCustomWidth66 ; "ゼ"
  .word <>aDialogueCustomWidth66 ; "ゾ"
  .word <>aDialogueCustomWidth67 ; "ダ"
  .word <>aDialogueCustomWidth68 ; "ヂ"
  .word <>aDialogueCustomWidth68 ; "ヅ"
  .word <>aDialogueCustomWidth68 ; "デ"
  .word <>aDialogueCustomWidth68 ; "ド"
  .word <>aDialogueCustomWidth69 ; "バ"
  .word <>aDialogueCustomWidth69 ; "ビ"
  .word <>aDialogueCustomWidth69 ; "ブ"
  .word <>aDialogueCustomWidth6A ; "ベ"
  .word <>aDialogueCustomWidth6B ; "ボ"
  .word <>aDialogueCustomWidth6C ; "ヴ"
  .word <>aDialogueCustomWidth6D ; "パ"
  .word <>aDialogueCustomWidth6D ; "ピ"
  .word <>aDialogueCustomWidth6E ; "プ"
  .word <>aDialogueCustomWidth6F ; "ペ"
  .word <>aDialogueCustomWidth6F ; "ポ"
  .word <>aDialogueCustomWidth70 ; "ァ"
  .word <>aDialogueCustomWidth71 ; "ィ"
  .word <>aDialogueCustomWidth72 ; "ゥ"
  .word <>aDialogueCustomWidth73 ; "ェ"
  .word <>aDialogueCustomWidth74 ; "ォ"
  .word <>aDialogueCustomWidth75 ; "ッ"
  .word <>aDialogueCustomWidth76 ; "ャ"
  .word <>aDialogueCustomWidth77 ; "ュ"
  .word <>aDialogueCustomWidth78 ; "ョ"
  .word <>aDialogueCustomWidth79 ; "ー"
  .word <>aDialogueCustomWidth79 ; "０"
  .word <>aDialogueCustomWidth79 ; "１"
  .word <>aDialogueCustomWidth79 ; "２"
  .word <>aDialogueCustomWidth79 ; "３"
  .word <>aDialogueCustomWidth79 ; "４"
  .word <>aDialogueCustomWidth79 ; "５"
  .word <>aDialogueCustomWidth79 ; "６"
  .word <>aDialogueCustomWidth79 ; "７"
  .word <>aDialogueCustomWidth79 ; "８"
  .word <>aDialogueCustomWidth79 ; "９"
  .word <>aDialogueCustomWidth79 ; "､"
  .word <>aDialogueCustomWidth79 ; "｡"
  .word <>aDialogueCustomWidth79 ; "！"
  .word <>aDialogueCustomWidth79 ; "？"
  .word <>aDialogueCustomWidth79 ; "･"
  .word <>aDialogueCustomWidth79 ; "｢"
  .word <>aDialogueCustomWidth79 ; "｣"
  .word <>aDialogueCustomWidth79 ; "（"
  .word <>aDialogueCustomWidth79 ; "）"
  .word <>aDialogueCustomWidth79 ; "～"
  .word <>aDialogueCustomWidth79 ; "　"
  .word <>aDialogueCustomWidth79 ; "𝑨"
  .word <>aDialogueCustomWidth79 ; "Ｂ"
  .word <>aDialogueCustomWidth79 ; "𝑪"
  .word <>aDialogueCustomWidth79 ; "𝑫"
  .word <>aDialogueCustomWidth79 ; "Ｅ"
  .word <>aDialogueCustomWidth79 ; "𝑩"
  .word <>aDialogueCustomWidth79 ; "Ｇ"
  .word <>aDialogueCustomWidth79 ; "𝑬"
  .word <>aDialogueCustomWidth79 ; "𝑺"
  .word <>aDialogueCustomWidth79 ; "Ｊ"
  .word <>aDialogueCustomWidth79 ; "Ｋ"
  .word <>aDialogueCustomWidth79 ; "Ｌ"
  .word <>aDialogueCustomWidth79 ; "Ｍ"
  .word <>aDialogueCustomWidth79 ; "Ｎ"
  .word <>aDialogueCustomWidth79 ; "Ｏ"
  .word <>aDialogueCustomWidth79 ; "Ｐ"
  .word <>aDialogueCustomWidth79 ; "Ｑ"
  .word <>aDialogueCustomWidth79 ; "Ｒ"
  .word <>aDialogueCustomWidth79 ; "Ｓ"
  .word <>aDialogueCustomWidth79 ; "Ｔ"
  .word <>aDialogueCustomWidth79 ; "Ｕ"
  .word <>aDialogueCustomWidth79 ; "Ｖ"
  .word <>aDialogueCustomWidth79 ; "Ｗ"
  .word <>aDialogueCustomWidth79 ; "Ｘ"
  .word <>aDialogueCustomWidth79 ; "Ｙ"
  .word <>aDialogueCustomWidth79 ; "Ｚ"
  .word <>aDialogueCustomWidth79 ; "，"
  .word <>aDialogueCustomWidth79 ; "一"
  .word <>aDialogueCustomWidth79 ; "二"
  .word <>aDialogueCustomWidth79 ; "三"
  .word <>aDialogueCustomWidth79 ; "四"
  .word <>aDialogueCustomWidth79 ; "五"
  .word <>aDialogueCustomWidth79 ; "六"
  .word <>aDialogueCustomWidth79 ; "七"
  .word <>aDialogueCustomWidth79 ; "八"
  .word <>aDialogueCustomWidth79 ; "九"
  .word <>aDialogueCustomWidth79 ; "十"
  .word <>aDialogueCustomWidth79 ; "𝐆"
  .word <>aDialogueCustomWidth79 ; "."
  .word <>aDialogueCustomWidth79 ; "A"
  .word <>aDialogueCustomWidth79 ; "B"
  .word <>aDialogueCustomWidth79 ; "C"
  .word <>aDialogueCustomWidth79 ; "D"
  .word <>aDialogueCustomWidth79 ; "E"
  .word <>aDialogueCustomWidth79 ; "F"
  .word <>aDialogueCustomWidth79 ; "G"
  .word <>aDialogueCustomWidth79 ; "H"
  .word <>aDialogueCustomWidth79 ; "I"
  .word <>aDialogueCustomWidth79 ; "J"
  .word <>aDialogueCustomWidth79 ; "K"
  .word <>aDialogueCustomWidth79 ; "L"
  .word <>aDialogueCustomWidth79 ; "M"
  .word <>aDialogueCustomWidth79 ; "N"
  .word <>aDialogueCustomWidth79 ; "O"
  .word <>aDialogueCustomWidth79 ; "P"
  .word <>aDialogueCustomWidth79 ; "Q"
  .word <>aDialogueCustomWidth79 ; "R"
  .word <>aDialogueCustomWidth79 ; "S"
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth78
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
  .word <>aDialogueCustomWidth79
