; Made by tools/dialogue_font.py from locales/eng/fonts/eb-garamond/eb-garamond-11px.png over the eng dialogue font on 2026-11-29; do not edit.
; The SaveMenu dialogue face (font.json "faces"): its graphics, glyphs 0-511 at
; the start of a bank (the engine adds a bank per 512 glyphs), then its
; advance widths, page 0 from the sheet (ink + gap + shadow), the rest the font's.

g2bppSaveMenuFont .binary "../../gfx/fonts/SaveMenuFont.2bpp"

aSaveMenuFontWidth
  .byte $04 ; " "
  .byte $04 ; "!"
  .byte $09 ; "#"
  .byte $09 ; "$"
  .byte $0C ; "%"
  .byte $0D ; "&"
  .byte $03 ; "'"
  .byte $05 ; "("
  .byte $05 ; ")"
  .byte $07 ; "*"
  .byte $0A ; "+"
  .byte $04 ; ","
  .byte $06 ; "-"
  .byte $04 ; "."
  .byte $08 ; "/"
  .byte $0A ; "0"
  .byte $06 ; "1"
  .byte $09 ; "2"
  .byte $08 ; "3"
  .byte $0A ; "4"
  .byte $08 ; "5"
  .byte $08 ; "6"
  .byte $09 ; "7"
  .byte $08 ; "8"
  .byte $09 ; "9"
  .byte $04 ; ":"
  .byte $04 ; ";"
  .byte $09 ; "<"
  .byte $09 ; "="
  .byte $08 ; ">"
  .byte $06 ; "?"
  .byte $0D ; "@"
  .byte $0D ; "A"
  .byte $0A ; "B"
  .byte $0C ; "C"
  .byte $0C ; "D"
  .byte $0A ; "E"
  .byte $09 ; "F"
  .byte $0C ; "G"
  .byte $0C ; "H"
  .byte $06 ; "I"
  .byte $08 ; "J"
  .byte $0C ; "K"
  .byte $0A ; "L"
  .byte $0E ; "M"
  .byte $0E ; "N"
  .byte $0D ; "O"
  .byte $0A ; "P"
  .byte $0F ; "Q"
  .byte $0B ; "R"
  .byte $09 ; "S"
  .byte $0C ; "T"
  .byte $0C ; "U"
  .byte $0C ; "V"
  .byte $11 ; "W"
  .byte $0D ; "X"
  .byte $0C ; "Y"
  .byte $0B ; "Z"
  .byte $08 ; "^"
  .byte $0A ; "_"
  .byte $04 ; "`"
  .byte $08 ; "a"
  .byte $0A ; "b"
  .byte $08 ; "c"
  .byte $0A ; "d"
  .byte $08 ; "e"
  .byte $09 ; "f"
  .byte $09 ; "g"
  .byte $09 ; "h"
  .byte $05 ; "i"
  .byte $05 ; "j"
  .byte $09 ; "k"
  .byte $04 ; "l"
  .byte $0C ; "m"
  .byte $09 ; "n"
  .byte $09 ; "o"
  .byte $09 ; "p"
  .byte $0A ; "q"
  .byte $07 ; "r"
  .byte $07 ; "s"
  .byte $06 ; "t"
  .byte $09 ; "u"
  .byte $09 ; "v"
  .byte $0D ; "w"
  .byte $08 ; "x"
  .byte $09 ; "y"
  .byte $08 ; "z"
  .byte $04 ; "|"
  .byte $08 ; "~"
  .byte $09 ; "“"
  .byte $09 ; "”"
  .byte $06 ; "‘"
  .byte $06 ; "’"
  .byte $11 ; "—"
  .byte $09 ; "–"
  .byte $0C ; "…"
  .byte $08 ; "é"
  .byte $08 ; "è"
  .byte $08 ; "ê"
  .byte $08 ; "ë"
  .byte $08 ; "á"
  .byte $08 ; "à"
  .byte $08 ; "â"
  .byte $08 ; "ä"
  .byte $05 ; "í"
  .byte $05 ; "ì"
  .byte $05 ; "î"
  .byte $05 ; "ï"
  .byte $08 ; "ó"
  .byte $08 ; "ò"
  .byte $08 ; "ô"
  .byte $08 ; "ö"
  .byte $08 ; "ú"
  .byte $08 ; "ù"
  .byte $08 ; "û"
  .byte $08 ; "ü"
  .byte $08 ; "ç"
  .byte $08 ; "ñ"
  .byte $09 ; "«"
  .byte $09 ; "»"
  .byte $06 ; "·"
  .byte $0B ; "レ"
  .byte $0B ; "ロ"
  .byte $0B ; "ワ"
  .byte $0B ; "ン"
  .byte $0C ; "ガ"
  .byte $0C ; "ギ"
  .byte $0C ; "グ"
  .byte $0D ; "ゲ"
  .byte $0C ; "ゴ"
  .byte $0D ; "ザ"
  .byte $0C ; "ジ"
  .byte $0D ; "ズ"
  .byte $0D ; "ゼ"
  .byte $0D ; "ゾ"
  .byte $0D ; "ダ"
  .byte $0D ; "ヂ"
  .byte $0D ; "ヅ"
  .byte $0B ; "デ"
  .byte $0B ; "ド"
  .byte $0C ; "バ"
  .byte $0B ; "ビ"
  .byte $0D ; "ブ"
  .byte $0C ; "ベ"
  .byte $0D ; "ボ"
  .byte $0C ; "ヴ"
  .byte $0D ; "パ"
  .byte $0B ; "ピ"
  .byte $0D ; "プ"
  .byte $0C ; "ペ"
  .byte $0D ; "ポ"
  .byte $0B ; "ァ"
  .byte $0B ; "ィ"
  .byte $0A ; "ゥ"
  .byte $0A ; "ェ"
  .byte $0A ; "ォ"
  .byte $0A ; "ッ"
  .byte $0B ; "ャ"
  .byte $0B ; "ュ"
  .byte $0A ; "ョ"
  .byte $0A ; "ー"
  .byte $0A ; "０"
  .byte $0A ; "１"
  .byte $0A ; "２"
  .byte $0A ; "３"
  .byte $0A ; "４"
  .byte $0A ; "５"
  .byte $0A ; "６"
  .byte $0A ; "７"
  .byte $0A ; "８"
  .byte $0A ; "９"
  .byte $0A ; "､"
  .byte $0A ; "｡"
  .byte $06 ; "！"
  .byte $0B ; "？"
  .byte $06 ; "･"
  .byte $06 ; "｢"
  .byte $06 ; "｣"
  .byte $06 ; "（"
  .byte $06 ; "）"
  .byte $0C ; "～"
  .byte $08 ; "　"
  .byte $0B ; "𝑨"
  .byte $0A ; "Ｂ"
  .byte $0B ; "𝑪"
  .byte $0A ; "𝑫"
  .byte $0A ; "Ｅ"
  .byte $09 ; "𝑩"
  .byte $0B ; "Ｇ"
  .byte $0A ; "Ｈ"
  .byte $04 ; "𝑺"
  .byte $08 ; "Ｊ"
  .byte $0A ; "Ｋ"
  .byte $09 ; "Ｌ"
  .byte $0C ; "Ｍ"
  .byte $0A ; "Ｎ"
  .byte $0B ; "Ｏ"
  .byte $0A ; "Ｐ"
  .byte $0C ; "Ｑ"
  .byte $0A ; "Ｒ"
  .byte $0A ; "Ｓ"
  .byte $0A ; "Ｔ"
  .byte $0A ; "Ｕ"
  .byte $0B ; "Ｖ"
  .byte $0E ; "Ｗ"
  .byte $0A ; "Ｘ"
  .byte $0A ; "Ｙ"
  .byte $0A ; "Ｚ"
  .byte $04 ; "，"
  .byte $0C ; "一"
  .byte $0C ; "二"
  .byte $0C ; "三"
  .byte $0C ; "四"
  .byte $0D ; "五"
  .byte $0C ; "六"
  .byte $0C ; "七"
  .byte $0C ; "八"
  .byte $0D ; "九"
  .byte $0D ; "十"
  .byte $0A ; "𝐆"
  .byte $05 ; "[jpn .]"
  .byte $0B ; "[jpn A]"
  .byte $0A ; "[jpn B]"
  .byte $0A ; "[jpn C]"
  .byte $0A ; "[jpn D]"
  .byte $09 ; "[jpn E]"
  .byte $09 ; "[jpn F]"
  .byte $0A ; "[jpn G]"
  .byte $0A ; "[jpn H]"
  .byte $05 ; "[jpn I]"
  .byte $0A ; "[jpn J]"
  .byte $0A ; "[jpn K]"
  .byte $09 ; "[jpn L]"
  .byte $0B ; "[jpn M]"
  .byte $0A ; "[jpn N]"
  .byte $0A ; "[jpn O]"
  .byte $0A ; "[jpn P]"
  .byte $0A ; "[jpn Q]"
  .byte $0A ; "[jpn R]"
  .byte $0A ; "[jpn S]"
  .byte $09
  .byte $0A
  .byte $0A
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0A
  .byte $04
  .byte $01
  .byte $0C
  .byte $0B
  .byte $0A
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0B
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0B
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0B
  .byte $0C
  .byte $0D
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0B
  .byte $0D
  .byte $0C
  .byte $0B
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0B
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0E
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0B
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0B
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0E
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0C
  .byte $0B
  .byte $0C
  .byte $0D
  .byte $0C
  .byte $0C
  .byte $0D
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
  .byte $02
