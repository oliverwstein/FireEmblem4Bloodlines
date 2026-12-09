; Menu strings drawn by engine/menus/item_window.asm. Each is used there as `.text strName`
; with .enc "SJIS" (include/encodings/SJIS.h) active. "\n" ends a string.

strItemWindowNoItemsText = "わが軍のアイテムはありません"
strItemWindowPressBText = "Ｂボタンをおしてください"
strItemWindowHitLabelText = "めいちゅう"
strItemWindowMightLabelText = "いりょく"
strItemWindowRangeLabelText = "しゃてい"
strItemWindowWeightLabelText = "おもさ"
strItemWindowItemLabelText = "アイテム"

; Column headings and sort modes that the jpn build draws as label art (g2bppMenuLabels
; tile runs, rlDrawBG3TileRun). Only localized builds draw them as text
; (engine/localization/vwf_label_runs.asm); the Japanese here names what the art shows.
strItemWindowOwnerHeaderText = "所在"
strItemWindowPawnShopOwnerText = "ちゅうこ"
strItemWindowSortByNameText = "５０音別"
strItemWindowSortByTypeText = "種類別"
strItemWindowSortByOwnerText = "所有者別"
strItemWindowTitleText = "Ｉｔｅｍ　Ｌｉｓｔ"
