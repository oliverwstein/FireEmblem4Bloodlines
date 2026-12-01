# The Jugdral history: working file

The scrolling chronology shown after New Game is chosen, before the Prologue (`text/JugdralHistory.txt`, translated in `locales/eng/text/JugdralHistory.txt`). The title above the Japanese one, JUGDRAL CHRONOLOGY, is English in the original: tiles, not text (`aJugdralHistoryEraTiles`).

First draft 2026-11-30, in the dialogue font. Redrawn 2026-12-01 as pre-rendered rows in EB Garamond; seen in Mesen headless, scrolled through to the world map.

## The scroll

The English build doesn't type the history with the dialogue engine. `tools/jugdral_history_render.py` draws every 16 px row at build time, and `engine/localization/jugdral_history.asm` copies each row's tiles to VRAM as it scrolls in. Settings are in `locales/eng/fonts/jugdral_history.json`.

- **Layout.** The heading, then per entry: a blank row, the year with a rule to the right margin, then the text. A line of the source file starts a new row; a long line wraps, with the breaks balanced so no word sits alone.
- **The line.** 192 px between the margins (screen x 32-224, clear of the parchment's torn rim), about 32 characters of Garamond 14 px. The build fails on a word wider than that. The vanilla line was 160 px of the dialogue font, about 20 characters.
- **Colours.** Dark-brown ink (BG3 palette 0), and a parchment palette that flattens the middle and keeps the dark rim (BG palette 6, which the file menu reloads for itself). The vanilla blue cloud layer, which colour math subtracted from the text, is set to black.
- **Length.** 78 rows against the vanilla 52, so the scroll runs about 42 seconds instead of 28. Start still skips it.

The 2026-11-30 draft's notes on the dialogue-font line (160 px, full-width indents, Text28's dropped newline) no longer apply.

## The chronology

The Japanese is itself in the nominal style of annals: most lines end on a noun (成立 "establishment", 移行 "transition", 滅亡 "fall", 胎動 "stirring"), not a verb. "Literal" glosses it word for word; "Scroll" is the 2026-11-30 draft in the dialogue font, kept for reference (the current text is `JugdralHistory.txt`, drawn from the prose below).

| Year | Japanese | Literal | Scroll |
|---|---|---|---|
| | ユグドラル大陸史 | History of the Jugdral continent | History of Jugdral |
| 1 | ユン河の西にグラン王国成立 | Kingdom of Grann established west of the Yun River | Grann rose on the Yun |
| 230 | 共和制への移行 | Transition to a republic | It became a republic |
| 310 | 領土の拡大､盛栄の時代 | Expansion of territory; an age of prosperity | It grew wide and rich |
| 440 | 大司教ガレに暗黒神が降臨 | The dark god descends upon Archbishop Galle | A dark god took Galle |
| | ｢ロプト教団｣の胎動 | The first stirrings of the "Loptr cult" | Loptr’s cult stirred |
| 447 | 十二魔将の乱 | Revolt of the Twelve Demon Generals | Twelve Demons rose |
| | 共和国グランの滅亡 | Fall of the Republic of Grann | and the republic fell |
| 448 | ガレ大司教､帝位につく | Archbishop Galle takes the imperial throne | Galle took the throne |
| | ロプト帝国の成立 | Loptr Empire established | of the Loptr Empire |
| 449 | 大粛清 (大帚清) | The Great Purge | The Great Purge |
| | 犠牲者十万人以上 | Over 100,000 victims | Over 100,000 slain |
| 452 | ミレトスの嘆き | The Lament of Miletos | The Grief of Miletos |
| | 暗黒神へのいけにえとして | As sacrifices to the dark god, | Its children burned, |
| | 多数の子供が火に投じられる | many children are cast into the fire | fed to the dark god |
| 453 | エッダの虐殺 | The Massacre of Edda | The Massacre at Edda |
| | 犠牲者､数万人にもおよぶ | Victims number in the tens of thousands | Myriads slain |
| 535 | 皇族マイラの反乱 | Revolt of Maera, of the imperial house | Prince Maera rebelled |
| 611 | 各地に自由解放軍が興る | Free liberation armies rise in every land | Free armies rise up |
| 632 | ダーナ砦の奇跡 | The Miracle of Fort Dahna | The Miracle at Dahna |
| | 解放軍の戦士に神が降臨し | Gods descend upon warriors of the liberation army, | Gods took twelve |
| | 十二聖戦士が誕生する | and the Twelve Crusaders are born | as their Crusaders |
| 633 | 聖戦の始まり | Beginning of the Holy War | The Holy War began |
| 648 | ロプト帝国の滅亡 | Fall of the Loptr Empire | The Loptr Empire fell |
| | 十二聖戦士､ | The Twelve Crusaders | The Twelve founded |
| | グランベル七公国と | found Grannvale's seven duchies | seven duchies, and |
| | 周辺五王国を建国する | and the five surrounding kingdoms | five realms around |
| 649 | グランベル王国の成立 | Kingdom of Grannvale established | Grannvale united |
| 757 | グランベル国軍 | Grannvale's royal army | Grannvale’s army |
| | 東方の国イザークへ遠征 | marches on Isaach, a land in the east | marched on Isaach |
| | 動乱の幕開け (慕開け) | The curtain rises on an age of upheaval | So began the turmoil |

## The history in prose

The source of the scroll: every line above in full sentences, nothing cut for room, and nothing added that the Japanese does not say. The scroll is cut down from this.

In the year 1, the Kingdom of Grann was founded west of the Yun River. 
In 230 it became a republic, and from 310 the republic widened its lands and entered an age of prosperity.

In 440 the dark god descended upon Archbishop Galle, and the Loptr cult began to stir. In 447 the Twelve Demon Generals rose in revolt, and the Republic of Grann fell. In 448 Archbishop Galle took the imperial throne, and the Loptr Empire was founded.

In 449 came the Great Purge, which took more than a hundred thousand lives. In 452 many children were cast into the fire as sacrifices to the dark god, an atrocity remembered as the Lament of Miletos. In 453 the Massacre of Edda took tens of thousands more.

In 535 Maera, a prince of the imperial house, revolted. In 611 liberation armies rose across the land. In 632, at Fort Dahna, the gods descended upon warriors of the liberation army, and the Twelve Crusaders were born: the Miracle of Dahna. In 633 the Holy War began.

In 648 the Loptr Empire fell. The Twelve Crusaders founded the seven duchies of Grannvale and the five kingdoms around them, and in 649 the Kingdom of Grannvale was established.

In 757 Grannvale's army marched east against Isaach, and an age of upheaval began.

## Background (not the script)

A fan summary of the lore (TV Tropes, given 2026-12-01), for reading the lines, not for adding to them. What it settles:

- **Galle** is a person: the archbishop who made a pact with the dark god Loptous and became his first host. Each emperor after him was possessed in turn. The summary calls him "Bishop Gair"; the script says 大司教, archbishop.
- **310** is an era heading, not an event: Grann's long peace and prosperity before 440.
- **十二魔将** are the Twelve Deadlords in older fan English, Galle's generals.
- **Maera** was Galle XVII's younger brother. He opposed the empire's cruelties and revolted against his brother; the revolt failed, but it inspired the uprisings of 611. His descendants hid in the Spirit Forest.
- **Dahna** was where the last twelve rebels were holed up when the gods (dragons, Naga among them) came down. The summary calls it a town; the script says 砦, fort.
- **648–649.** Heim founded Grannvale with Belhalla at its centre and gave six duchies to his companions (Chalphy, Yngvi, Velthomer, Friege, Dozel, Edda). Thracia, Munster, Silesse, Isaach and Agustria were founded by the other Crusaders; Verdane and Miletos grew up on their own.

## Judgment calls

- **Typos in the source.** 大帚清 for 大粛清 (the Great Purge); 慕開け for 幕開け.
- **Cut for room** (the 2026-11-30 draft; the current text restores these). "West of" the Yun (line 1); the quotation marks round the Loptr Cult (168 px with them); "Archbishop" before Galle (it is in 440's line only as "Dark god takes Galle"); "of Grann" after the Republic; "east" before Isaach; "tens of" thousands at Edda, now "Many thousands die"; "the liberation army's warriors" at Dahna, now "Gods descend, / Crusaders are born", with "the Twelve" carried into 648.
- **Terms.** ロプト教団 is "the Loptr Cult", beside Chapter 1's Dark Cult (暗黒教団). 十二魔将 is "the Twelve Demons", set against the Twelve Crusaders. 皇族マイラ is "Prince Maera" (of the imperial house). 自由解放軍 is "free armies". 周辺五王国 is "five realms", to fit.
- **452.** "To the dark god, / many children burn" keeps the Japanese order: the sacrifice first, then the children.

## Open questions

1. **The world map art.** The map the history hands off to is labelled in English in the original art: "Kingdom of GRANDBELL", "Barhara", "Velthomer", "Freege", "Jungby", "Dosel". The translation and the castle list say Grannvale, Belhalla, Friege, Yngvi and Dozel (Velthomer agrees). Redraw those labels to match (an asset job, like the title cards), or leave the art as it is?
