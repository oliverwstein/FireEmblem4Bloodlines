# Prologue: working file

The Prologue's dialogue and narration (`text/dialogue/ChapterPrologue/`), translated into `locales/eng/text/dialogue/ChapterPrologue/`. This file holds the character sheets the [statement](statement.md) asks for, the terms the draft settled on, and the judgment calls to review.

First draft 2026-11-30: all 33 scripts the game uses. The five `Unused*` scripts are left in Japanese.

## The box

- A line is at most 224 px, about 28 characters in the dialogue font: lowercase letters are mostly 8 px, `m` and `w` 11, a space 4. A Japanese line usually says more than 28 English characters can, so most lines were cut to fit.
- A map box shows three lines. The draft keeps every control code of the Japanese and adds only `{DIALOGUE_NL}` and new boxes (`{DIALOGUE_WAIT_PRESS}{DIALOGUE_SCROLL}`), never a fourth line in a box. Adding boxes is allowed (decided 2026-11-30): cut words, not sense, and when the sense won't fit, give it another box.
- The world map's narration box shows two lines. The draft holds it to 224 px too.
- `…` (12 px) replaces `･･･`, and `……` replaces the longer runs of dots. Apostrophes and quotes are curly, as in the crawl.
- Checks: `python3 tools/dialogue_width.py --root .build/eng --check FILE`, and `python3 build.py --lang eng test` (passes). Not yet seen in Mesen.

## Character sheets

How each speaker's Japanese maps to English. "First person" is the Japanese pronoun.

| Character | Japanese | English |
|---|---|---|
| **Sigurd** | 私. Plain だ/ぞ to his knights, Oifey and Ethlyn (おまえ); きみ to Quan, Azelle, Lex, Midir; polite です/下さい to Arvis and the king's envoy. Laughs at his sister (ははは). | Warm and direct, short sentences. Contractions with friends and family, fewer with Arvis. Says "Father", "Mother". |
| **Naoise** | 私, polite 下さい/ます to Sigurd, われら. | A knight's formal speech: "Lord Sigurd", "my lord", few contractions, vows in plain words ("We ride with you"). |
| **Alec** | Casual だろ/ぜ/かな among the knights, です to Sigurd. Glib; passes the credit to Oifey. | Easy and quick, contractions, "Sure", banter. |
| **Arden** | 俺, rough ねぇ/だよ, but switches to 私 and 下さいよ when he answers Sigurd. | Blunt and short; grumbles. The switch to Sigurd shows as "my lord" and a wheedling "Just let me out now and then!" |
| **Oifey** (14) | ぼく, polite throughout. | An eager squire: polite, "my lord", exclamation marks. |
| **Edain** | 私, soft formal のです; prays. | No contractions, gentle imperatives ("Let it be"), "Heaven". |
| **Midir** | 私, humble polite (いたします, おれません). | Formal and devoted: "Lady Edain", "We shall keep you, or die." |
| **Quan** | 私, plain だ/だろう; きみ to Sigurd, おまえ to Ethlyn. | Warm and sure of himself; contractions with Sigurd, firmer with Ethlyn ("I will not let you fight alone"). |
| **Ethlyn** | 私/わたし; 兄上 and polite verbs to her brother while she scolds him. | "Brother"; polite in form and tart in substance. |
| **Finn** | Polite and brief; キュアン様, エスリン様. | "my lord, my lady"; one line of duty. |
| **Arvis** | 私, plain with classical negatives (せねばならぬ, やむをえぬ), 貴様 when alone. | No contractions, older words ("bade"), clipped, cold. |
| **Azelle** | ぼく; polite to Sigurd, casual with Lex (だよ), stammers when teased. | Shy and polite with Sigurd; stammers with Lex ("D-don't be ridiculous!"). |
| **Lex** | 俺/俺様; rough with Azelle (じゃねえ, ぜ); mock-polite with Sigurd (ましてね, ですよ), slipping to あんた; his father is オヤジ. | Sardonic, contractions, "my old man"; politeness to Sigurd with an edge. |
| **Munnir** | おれ, very rough (てめえ, やがる, んでぇ). | Coarse and short: "Oi", "you lot", "Fine piece, isn't she?" |
| **Daire** (DiMaggio) | 俺様 to the enemy; へい, わかりやした to Munnir. | Braggart to the enemy, "Aye, sir!" to his prince. |
| **Gerrard** | Rough ねぇ; へい to Munnir; cries foul at arrows. | Bluster and self-pity. |
| **Cimbaeth** | へい. | "Aye, sir." |
| **Narrator** | Chronicle である; one classical touch per passage at most. | Grave; older words ("tidings", "host", "in the stead of"), modern grammar. |
| **Old man** (villages) | Elder's speech: じゃ, なされ, いかぬ. | Rustic elder: "Mark me well", "Yngvi's a house of archers". |
| **Old woman** (Speed Ring) | そなた, かえ, じゃ. | A fond old villager: "Come at last to save us?" |
| **Envoy** | そなた in a formal court register (でありました). | "Sir Sigurd", formal, "you". |

## Terms

Provisional, for the glossary.

| Japanese | English | Note |
|---|---|---|
| 公子, 公女 | Lord, Lady | In narration, "heir of Chalphy". |
| 〜様 (from retainers) | Lord X, Lady X; "my lord" | |
| 〜卿 | Lord X | |
| 〜殿 | Sir X | Only the envoy uses it. |
| 王子 | Prince | |
| 聖戦士 | Crusader; the Twelve Crusaders | Kept apart from 聖騎士. |
| 聖騎士 | Holy Knight | Ending2: "names you a Holy Knight of the realm" (王国聖騎士), the chapter title's echo. |
| 近衛軍 | the Royal Guard | |
| 宰相 | chancellor | |
| 士官学校 | the officers' academy | |
| 蛮族 | barbarians | |
| ランスリッター | Lanzenritter | German, like the other knightly orders (decided 2026-11-30). |
| そなた | you | Not thee/thou: そなた is the speech of a superior or elder to someone below them, and English thou in that use reads as archaic, not condescending (decided 2026-11-30). |
| グラン暦 | Grann Year | "Grann Year 757." |
| 神よ (Edain) | Heaven | Leaves open which gods she prays to. |
| 弓神ウル, 光神バルド | Ullr, the god of the bow; Baldr, the god of light | |
| 聖剣ティルフィング | the holy sword Tyrfing | |
| ライブ | "my staff" | Ethlyn's Heal staff; the item is "Heal" in the menus. |
| 軍用金 | war funds | |
| イード砂漠 | the Yied | |
| ユン川 | the Yun | |

Names follow the disassembly's labels: Munnir (ガンドルフ), Cimbaeth (キンボイス), Gerrard (ゲラルド). Rhing (リング), not the label's Ring, to keep him apart from the rings in the item list (decided 2026-11-30). デマジオ is Daire (DAW-ruh; label DiMaggio, romanized Demajio): an Irish name to stand beside Munnir and Cimbaeth, after Dáire mac Fiachna of the *Táin*, keeping the D of デマジオ (decided 2026-11-30). Names with no label: Susarl (スサール), Andrey (アンドレイ).

## Judgment calls

- **Opening2, Arden.** 固い､強い､おそい！三拍子そろってる: "hard, strong, slow: he has all three". 三拍子そろう is an idiom for having every quality a thing needs. Rebuilt as similes, so Arden can take two of them back: "Hard as iron, strong as an ox, / slow as a hay cart!" / "Iron and ox, I'll grant you. / The hay cart I can do without."
- **Village2, the old man.** ただし､タダというわけにはいかぬ puns on ただし ("however") and タダ ("free"). Rebuilt as "The cure is free, mind, / but the fee isn't: 5 gold an HP."
- **WorldMap6.** 父､バイロン卿から国の守りを託され／わずかな部下とともに城に残った／シアルフィ公国のシグルド公子は､ is one relative clause on シグルド公子: "Sigurd, who had been left by his father Lord Byron to guard the land and stayed at the castle with a few men". The sentence about Edain ends at ただ一人｡ before it, and Edain's portrait fades as the clause's box closes. The English keeps the clause first: "Left by his father, Lord Byron, / to hold the land with few men, / Sigurd, heir of Chalphy, / was stricken by the news."
- **WorldMap6, the title's echo.** "And so the door of fate was opened" (253 px) is too wide for one line, so the box reads "Grann Year 757. And so / the door of fate was opened."
- **WorldMap5 and VillageSpeedRing.** 廃 (in 廃であった, 廃じゃよ) is a misprint for 筈 (hazu, "should").
- **WorldMap4–5.** The sentence runs across the two scripts, and the map's highlight clears between them: "But Agustria to the west" / "and Verdane to the southwest / were both its allies, / and none need fear for the land / the army had left behind."
- **Ending2.** The envoy's lesson says 城 (castle) and then 破壊されるごとに ("each time it is destroyed") without a subject. The English keeps the gap: "but for each one the enemy / destroys, the sum will shrink."
- **MidirGerrardBattleQuote.** 飛び道具とはひきょうだぞ: "Arrows are for cowards!" The joke is Gerrard's: a bandit crying foul.
- **Opening1.** 命にかえても､お守りいたします: "We shall keep you, or die."
- **ArvisSpawn.** 貴様もしょせんはそのていどの男か: "So that is the measure of you…"

## Open questions

None. The `Unused*` scripts are left in Japanese for now (decided 2026-11-30).
