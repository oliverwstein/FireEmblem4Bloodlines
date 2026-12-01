# Chapter 3: working file

Chapter 3's dialogue and narration (`text/dialogue/Chapter03/`), translated into `locales/eng/text/dialogue/Chapter03/`. Conventions as in the [Prologue](prologue.md), [Chapter 1](chapter01.md) and [Chapter 2](chapter02.md).

First draft 2026-11-30: all 65 scripts the game uses. Left in Japanese: `UnusedEdainBrigidTalk`, `UnusedLachesisEldiganBattleQuote`. No boxes were added. Every control code is the Japanese one, apart from `{DIALOGUE_NL}`, which moves within a box and is sometimes added (never to a fourth line). Checks: `dialogue_width.py --check` (all lines ≤ 224 px), a box-and-code comparison against the Japanese, and `python3 build.py --lang eng test` (passes). Not yet seen in Mesen.

## Character sheets

New speakers. Everyone else keeps their earlier sheet.

| Character | Japanese | English |
|---|---|---|
| **Brigid** | Two voices. With her pirates, あたし and a tough woman's よ/ね (お黙り, 承知しないよ). With Sigurd and Midir, 私 and a curt masculine だ/ぞ (おまえは誰だ). When her memory returns, a lady's わ/なの and お父様. | Pirate captain: "Shut it, Duvall!", "It's my creed", "honest thieves". With strangers: short and wary ("Who are you?!", "Odd fellow."). After Yewfelle: soft and old-fashioned ("Ah… my heart is burning…", "Is Father well?"). The shift in register is the scene. |
| **Duvall** | 俺, ですぜ/やす to Brigid (a pirate's mock deference), けっ, やがる when he turns on her. | Dropped g's and "Boss": "war's brewin' down south", "Feh, that's enough outta you!!" |
| **Pizare** | 俺, じゃねぇ, こたぁない; schemer. | Cockney-ish: "That woman ain't the old boss's real daughter, see." "She don't know it." |
| **Jacobi** | 俺, つまらぬ, 承知した; a mercenary swordsman of few words. | Terse, no contractions with Chagall: "Done… Dull work, but it pays." |
| **Claud** | 私; polite です/ます; シグルド公子 and シグルドどの; a fond, slightly weary priest with Tailtiu (はいはい, ですよ, ね). | "Lord Sigurd"; measured and kind; "Dear me… she is a trial." Explains the Aegir until Tailtiu yawns. |
| **Tailtiu** | あたし; childish and bubbly (さまぁ, わかんない, ふぁーい); calls Claud 神父様. | "Father Claaaud", "I'm bored!", "That stuff's too hard for me." Kin to Silvia's "I'm Silviaaa!" |
| **Travant** | 心配いらぬ, 義理はない; cold, classical negatives. | No contractions: "I will not share Agustria's grave." |
| **Papillon** (label Papilio) | Commander's orders. | "Make the world ring with Thracia's name!" |
| **Reptor** | わし, おった, ねばならぬ; old schemer, sneering. | Older words ("slew"), no contractions: "Heh. Lombard has some gall…" |
| **Lombard** | Proclamation (告ぐ, 容赦するな). | Herald's commands: "Now, hear me, all of you!" |
| **Mahnya** (label Annand) | 私, 申します, ございません; formal knight. | "Lord Sigurd"; formal, no contractions. |
| **Manfroy** | わし, じゃ, あきらめよ (classical imperative). | As in Chapter 1: "Yield to it…" |
| **Villagers** | Old woman (きなすった, なされ, じゃ), old man (ほっほー, そなた), young woman (あたし, へへっ). | "Oh, you came, bless you."; "Ho ho!"; "My beau is a Cross Knight himself!" |

Speakers whose voice moves in this chapter:

- **Sigurd** uses ぼく with Deirdre (Opening5): the only place he does. The English stays warm and plain; "I'll be back soon. I promise."
- **Eldigan** speaks 貴様 to Sigurd on the field (SigurdEldiganBattleQuote, SigurdEldiganCloseByTalk): "Have at you, Sigurd!"
- **Chagall** shifts between わし and 私 at random in the Japanese. The English doesn't mark it.

## Terms

| Japanese | English | Note |
|---|---|---|
| オーガヒルの海賊 | the Orgahil pirates; Orgahil's pirates | |
| おかしら | Boss | The pirates' word for their captain. |
| 女頭目 | chief | "their chief, that Brigid woman" |
| 義賊 | honest thieves | Robin Hood's kind. |
| ブラギの塔 | the Tower of Bragi | |
| 聖者ブラギ, ブラギ神 | Saint Bragi; Bragi | As Saint Maera. |
| 神父 | Father | Claud is "Father Claud" to everyone, Sigurd included (see judgment calls). |
| 竜騎士団, 竜騎士 (Thracia) | the Dragon Knights of Thracia | Capitalized, like the Cross Knights. Arion's squad name in the Japanese is the loanword ドラゴンナイツ, and the Chapter 8 title card already says "The Dragon Knights of Thracia". The order's name; the classes are Dragon Rider, Draconier (the Dragon Knight class, formed like Cavalier) and Dragon Lord (decided 2026-11-30). |
| 天馬騎士団 | our pegasus knights | Annand's order. |
| クロスナイツ | the Cross Knights | As in Chapter 1. |
| アグストリアの聖騎士 | a Holy Knight of Agustria | Eldigan's rank, the same word as Sigurd's. |
| 反王子派 | the prince's foes | |
| 公爵 | duke | "the dukes Reptor and Lombard", "Duke Reptor" |
| 聖遺物 | holy relic | |
| 神の弓 / 神の武器 | holy bow; holy weapon | Edain's 神の弓イチイバル is "holy bow, Yewfelle", as 聖弓 was in Chapter 1. |
| エーギル | Aegir | The life force each person is born with; after Ægir, the Norse sea-giant, beside Ullr, Baldr and Loptr (decided 2026-11-30). |
| 神の御心のままに | as Heaven wills | Claud; Heaven as for Edain. |
| 罰が当たる | Heaven will punish | |
| マナナン王 | King Mananan of Isaach | |
| Items | Bolt Sword (いかずちの剣), Earth Sword (大地の剣), Brave Sword, Gae Bolg, Yewfelle, Valkyrie staff, Restore staff, Wingclipper, Mystletainn | Menu names; the menu abbreviates "Earth Swd". |

Names: Duvall (ドバール), Pizare (ピサール), Jacobi (ジャコバン), Papillon (パピヨン), Mahnya (マーニャ), Travant, Claud, Tailtiu, Reptor, Lombard, Kurth, Byron, Rahna, Altena, Andrey.

## Judgment calls

- **Typos in the source.** 堅え面 for 吠え面 again (Opening1: "I'll make them howl", as in Chapter 2). 疾命 for 宿命 (SigurdEldiganBattleQuote), as in Chapter 1. 意譏 for 意識 (ClaudSigurdTalk, twice: 邪悪な意識, "an evil will"). 使えなけば for 使えなければ (VillageWingclipper).
- **Opening3, Brigid.** 義賊でならした､オーガヒルの海賊の名が泣くよ: "the name of the Orgahil pirates, famed as noble thieves, would weep". Rendered "Orgahil's pirates made their name as honest thieves. Don't you dare shame it!" The oxymoron carries 義賊.
- **Opening4 and OrgahilSpawn1.** Both pirates tell the same secret (Brigid is a foundling). Pizare says it as a schemer ("see"), Duvall as a taunt ("Don't make me laugh!", for かたはらいたい).
- **Opening5.** あなた from Deirdre to Sigurd is a wife's address: "Dearest". Elsewhere she says シグルド様: "Lord Sigurd", as in Chapter 2.
- **Opening5, Shannan.** "Ha! Never short of fight, are you, Shannan?" for いつも元気がいいな.
- **MadinoSeized2 and after: Father Claud.** Sigurd calls him クロード様 to his face and クロード神父 to Tailtiu; Oifey says クロード神父. The English uses "Father Claud" throughout. "Lord Claud" would keep 様, but a priest's title is the warmer and clearer English address.
- **MadinoSeized2, Claud.** 王子殺害のうたがいはバイロン卿…つまり､あなたのお父上にかかっています: "The murder is laid at Lord Byron's door… that is, at your father's…" The pause before "your father" is the Japanese one.
- **MadinoSeized2, Tailtiu.** クロードさまぁ: "Father Claaaud".
- **MadinoSeized3, Shannan.** 赤ちゃんの面倒をみるなんて男のすることじゃないもん: "Minding babies is no job for a man!" A small boy's joke, kept.
- **MadinoSeized4.** シグル…ド…さま…: "…Ah… Lord… Sigur…d…"; the title moves to the front so the name can break.
- **EldiganDeathSigurdResponse.** なぜエルトシャンを殺さなければならなかったのか has no subject. "Why did we have to kill Eldigan…": the army, whoever struck him.
- **SigurdEldiganCloseByTalk.** わが魔剣ミストルティン､きさまにやぶれるか: "Can you break my demon sword, Mystletainn?!"
- **TravantLeave.** アグストリアと心中する義理はない (心中, a double suicide): "I will not share Agustria's grave."
- **PizareBattleQuote.** たっぷり楽しませてやるぜ is ironic ("we'll entertain you plenty"): "Let the Orgahil pirates show you a real good time!"
- **VillageStrength.** これでおまえさんも､もっと働けるぞ is the old woman's joke: "Now you can work all day!"
- **VillageWingclipper.** 空を飛ぶものに必殺をあたえる: "a magic blade that strikes flying foes with deadly blows". The rhyme is mine, for an old man pleased with his gift.
- **DewBragiTower3.** キョロキョロ…もらっとこ: "Hmm… nobody lookin'…? …Finders keepers."
- **ClaudTailtiuSpawn.** ふぁーい is はーい ("okay") through a yawn: "Okaaay… *yawn*". The asterisks are new to the script; another way to mark the yawn would do as well.
- **SigurdBrigidTalk.** そうだ､きみがほしい ("Yes, I want you") is "I would. I want you with us." The bare "I want you" reads as romantic in English; the Japanese is strong but means recruitment, and Brigid's "You're a strange one…" works either way.
- **MidirBrigidTalk.** あの方より美しい人がいたなんて: "Lovelier even than my lady…". Midir, sworn to Edain, is struck by her twin.
- **Ending3, Reptor.** The lore is kept whole: Lombard killed Kurth with his own hands and wounded Byron when he resisted; Arvis talked the king round; Arvis planned it all; the blame is laid on Chalphy; Reptor and Lombard were promised kingdoms.
- **ClaudSigurdTalk vs Ending3.** Claud says Reptor used Lombard; Reptor says Arvis planned it. Both are kept as written: Bragi's sight stops at the "evil will" behind them.
- **Village4.** The young woman says あたし before the war and 私 after her beau dies. The English doesn't mark the shift.

## Open questions

None.

Decided 2026-11-30:

- ジャコバン stays Jacobi, the label (the kana read Jacoban or Jacobin).
- パピヨン is Papillon, as the kana have it (label Papilio, the Latin genus). The menu name has changed too.
- マーニャ is Mahnya, from the kana (label Annand, which shares nothing with them). The menu names have changed too: her unit, her pegasus squad and the unused copy.
- 竜騎士 is Dragon Knights. The placeholder class names change from "Wyv." to Dragon Rider, Draconier and Dragon Lord, and Arion's squad from "Wyvern" to "Dragon". The Dragon Knight class is the Draconier, formed like Cavalier (the user's coinage); "Dragon Knight" in full would need 9 tiles in an 8-tile slot. The order in the dialogue stays the Dragon Knights.
- エーギル is Aegir.
- Pizare and Duvall keep their labels.
