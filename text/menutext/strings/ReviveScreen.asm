; Menu strings drawn by engine/menus/revive_screen.asm. Each is used there as `.text strName`
; with .enc "SJIS" (include/encodings/SJIS.h) active. "\n" ends a string.

strReviveScreenWhomText = "だれをいきかえらせますか\n"
strReviveScreenNobodyText = "だれもしんでません\n"
strReviveMenuReviveThemText = "をいきかえらせますか\n"
strReviveMenuYesNoText = "はい　　　いいえ\n"
strReviveMenuConfirmText = "よろしいですか\n"
strReviveMenuBlankLine = "　　　　　　　　　　　　　　　　　　　　　　　　　　\n"
strReviveMenuWhomText = "だれをいきかえらせますか\n"
strReviveMenuBlankLine2 = "　　　　　　　　　　　　　　　　　　　　　　　　　　\n"

; Localized builds only (the jpn build doesn't use it): the verb drawn before the
; name in the confirm line, "Revive <name>?" (engine/localization/
; vwf_menu_text.asm, rlVWFDrawReviveConfirmName). Its size bounds a translation's
; descriptor.
strReviveMenuReviveVerbText = "　　　　"
