; Made by tools/dialogue_font.py from locales/eng/fonts/menu-8x16/menu-8x16.png over the eng dialogue font on 2026-12-01; do not edit.
; The SaveMenu dialogue face (font.json "faces"): its graphics, glyphs 0-511 at
; the start of a bank (the engine adds a bank per 512 glyphs), then its
; advance widths, page 0 from the sheet (ink + gap + shadow), the rest the font's.

g2bppSaveMenuFont .binary "../../gfx/fonts/SaveMenuFont.2bpp"

aSaveMenuFontWidth
  .byte $04 ; " "
  .byte $04 ; "!"
  .byte $08 ; "#"
  .byte $08 ; "$"
  .byte $09 ; "%"
  .byte $09 ; "&"
  .byte $04 ; "'"
  .byte $05 ; "("
  .byte $05 ; ")"
  .byte $09 ; "*"
  .byte $08 ; "+"
  .byte $04 ; ","
  .byte $07 ; "-"
  .byte $04 ; "."
  .byte $08 ; "/"
  .byte $08 ; "0"
  .byte $08 ; "1"
  .byte $08 ; "2"
  .byte $08 ; "3"
  .byte $08 ; "4"
  .byte $08 ; "5"
  .byte $08 ; "6"
  .byte $08 ; "7"
  .byte $08 ; "8"
  .byte $08 ; "9"
  .byte $04 ; ":"
  .byte $04 ; ";"
  .byte $07 ; "<"
  .byte $08 ; "="
  .byte $07 ; ">"
  .byte $08 ; "?"
  .byte $09 ; "@"
  .byte $08 ; "A"
  .byte $08 ; "B"
  .byte $08 ; "C"
  .byte $08 ; "D"
  .byte $08 ; "E"
  .byte $08 ; "F"
  .byte $08 ; "G"
  .byte $08 ; "H"
  .byte $06 ; "I"
  .byte $07 ; "J"
  .byte $08 ; "K"
  .byte $08 ; "L"
  .byte $08 ; "M"
  .byte $08 ; "N"
  .byte $08 ; "O"
  .byte $08 ; "P"
  .byte $08 ; "Q"
  .byte $08 ; "R"
  .byte $08 ; "S"
  .byte $08 ; "T"
  .byte $08 ; "U"
  .byte $08 ; "V"
  .byte $08 ; "W"
  .byte $08 ; "X"
  .byte $08 ; "Y"
  .byte $08 ; "Z"
  .byte $08 ; "^"
  .byte $09 ; "_"
  .byte $04 ; "`"
  .byte $08 ; "a"
  .byte $08 ; "b"
  .byte $08 ; "c"
  .byte $08 ; "d"
  .byte $08 ; "e"
  .byte $08 ; "f"
  .byte $08 ; "g"
  .byte $08 ; "h"
  .byte $05 ; "i"
  .byte $05 ; "j"
  .byte $08 ; "k"
  .byte $06 ; "l"
  .byte $09 ; "m"
  .byte $08 ; "n"
  .byte $08 ; "o"
  .byte $08 ; "p"
  .byte $08 ; "q"
  .byte $06 ; "r"
  .byte $08 ; "s"
  .byte $07 ; "t"
  .byte $08 ; "u"
  .byte $08 ; "v"
  .byte $09 ; "w"
  .byte $08 ; "x"
  .byte $08 ; "y"
  .byte $08 ; "z"
  .byte $04 ; "|"
  .byte $09 ; "~"
  .byte $07 ; "“"
  .byte $07 ; "”"
  .byte $04 ; "‘"
  .byte $04 ; "’"
  .byte $0C ; "—"
  .byte $08 ; "–"
  .byte $0A ; "…"
  .byte $08 ; "é"
  .byte $08 ; "è"
  .byte $08 ; "ê"
  .byte $08 ; "ë"
  .byte $08 ; "á"
  .byte $08 ; "à"
  .byte $08 ; "â"
  .byte $08 ; "ä"
  .byte $06 ; "í"
  .byte $06 ; "ì"
  .byte $06 ; "î"
  .byte $07 ; "ï"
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
  .byte $08 ; "«"
  .byte $08 ; "»"
  .byte $04 ; "·"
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
