; Menu strings drawn by engine/menus/unit_window.asm. Each is used there as `.text strName`
; with .enc "SJIS" (include/encodings/SJIS.h) active. "\n" ends a string.

strUnitWindowHPSlashText = "／\n"
strUnitWindowNoValueText2 = "ーー\n"
strUnitWindowNoValueText6 = "ーーーーーー\n"
strUnitWindowNoValueText1 = "ー\n"
strUnitWindowNoValueText3 = "ーーー\n"
strUnitWindowNoValueText4 = "ーーーー\n"
strUnitWindowSkillsSortLabelText = "スキル"

; Column headings of pages 2-4 that the jpn build shows as label art in the page
; tilemaps (gUnitWindowPage1-3Tilemap). Only localized builds draw them as text
; (rlVWFUnitListPageHeader, engine/localization/vwf_label_runs.asm); the Japanese names
; what the art shows. 力 is padded to 4 bytes, the size of a menu text descriptor.
strUnitWindowEquipHeadingText = "装備"
strUnitWindowAttackHeadingText = "攻撃"
strUnitWindowHitHeadingText = "命中値"
strUnitWindowAvoidHeadingText = "回避値"
strUnitWindowStrengthHeadingText = "力　"
strUnitWindowMagicHeadingText = "魔力"
strUnitWindowSkillHeadingText = "わざ"
strUnitWindowSpeedHeadingText = "速さ"
strUnitWindowLuckHeadingText = "幸運"
strUnitWindowDefenseHeadingText = "守備"
strUnitWindowResistanceHeadingText = "魔防"
strUnitWindowMoveHeadingText = "移動"
strUnitWindowGoldHeadingText = "所持金"
strUnitWindowArenaHeadingText = "闘技場"
strUnitWindowTalkHeadingText = "会話"

; Page titles and the remaining column headings and sort labels, which the jpn build
; shows as English label art (the full-width text names what the art says).
strUnitWindowNameHeadingText = "ＮＡＭＥ"
strUnitWindowClassHeadingText = "ＣＬＡＳＳ"
strUnitWindowLevelHeadingText = "ＬＶ"
strUnitWindowExperienceHeadingText = "ＥＸ"
strUnitWindowHPHeadingText = "ＨＰ／ＭＨＰ"
strUnitWindowMaxHPHeadingText = "ＭＨＰ"
strUnitWindowPage0TitleText = "Ｉｍｐｏｒｔａｎｃｅ　Ｄａｔａ"
strUnitWindowPage1TitleText = "Ｅｑｕｉｐｍｅｎｔ　Ｄａｔａ"
strUnitWindowPage2TitleText = "Ｆｉｇｈｔｉｎｇ　Ｓｋｉｌｌ"
strUnitWindowPage3TitleText = "Ｐｅｒｓｏｎａｌ　Ｄａｔａ"
strUnitWindowPage4TitleText = "Ｗｅａｐｏｎ　Ｌｅｖｅｌ"
strUnitWindowPage5TitleText = "Ｓｐｅｃｉａｌ　Ｓｋｉｌｌ"
