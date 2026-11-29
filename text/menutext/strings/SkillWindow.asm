; Menu strings drawn by engine/menus/skill_window.asm. Each is used there as `.text strName`
; with .enc "SJIS" (include/MenuText.h) active. "\n" ends a string.

strSkillWindowPaviseRowText = "おおたて　　　せんとう"
strSkillWindowWrathRowText = "いかり　　　　せんとう"
strSkillWindowPursuitRowText = "ついげき　　　せんとう"
strSkillWindowAdeptRowText = "れんぞく　　　せんとう"
strSkillWindowStealRowText = "ぬすむ　　　　せんとう"
strSkillWindowDanceRowText = "おどる　　　　いっぱん"
strSkillWindowCharmRowText = "カリスマ　　　いっぱん"
strSkillWindowNihilRowText = "みきり　　　　せんとう"
strSkillWindowMiracleRowText = "いのり　　　　いっぱん"
strSkillWindowCriticalRowText = "ひっさつ　　　せんとう"
strSkillWindowVantageRowText = "まちぶせ　　　せんとう"
strSkillWindowAccostRowText = "とつげき　　　せんとう"
strSkillWindowAstraRowText = "りゅうせい剣　とくしゅ剣"
strSkillWindowLunaRowText = "げっこう剣　　とくしゅ剣"
strSkillWindowSolRowText = "たいよう剣　　とくしゅ剣"
strSkillWindowRenewalRowText = "ライブ　　　　いっぱん"
strSkillWindowParagonRowText = "エリート　　　いっぱん"
strSkillWindowBargainRowText = "ねぎり　　　　いっぱん"
strSkillWindowNoHoldersText = "だれももっていません\n"

; Column headings and sort modes that the jpn build draws as label art (g2bppMenuLabels
; tile runs, rlDrawBG3TileRun). Only localized builds draw them as text
; (engine/localization/vwf_label_runs.asm); the Japanese here names what the art shows.
strSkillWindowSkillHeaderText = "スキル"
strSkillWindowTypeHeaderText = "タイプ"
