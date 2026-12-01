# The Jugdral history: working file

The scrolling chronology shown after New Game is chosen, before the Prologue (`text/JugdralHistory.txt`, translated in `locales/eng/text/JugdralHistory.txt`: one file, one line of it per line of the scroll, compiled by `tools/jugdral_history.py`). The title above it, JUGDRAL CHRONOLOGY, is English in the original: tiles, not text (`aJugdralHistoryEraTiles`).

First draft 2026-11-30. Seen in Mesen headless, scrolled through to the world map.

## The line

Much tighter than a dialogue box, and set by the engine, not the screen (details in `engine/save/jugdral_history.asm`):

- A line gets about 160 px of tiles, trailing blank included. Text past that is overwritten by the next line, and near the end of the tile run it corrupts the background. `python3 build.py --lang eng` fails on a wider line and names it.
- That is about 20 characters, so the English is in the clipped headline style of annals: articles dropped where they must be, one fact a line.
- Lines keep the Japanese layout: continuation lines are indented with a full-width space (`　`, 8 px), and every line ends with one, which blanks the tile column the renderer uploads past the text.
- Text28 drops the Japanese `{DIALOGUE_NL}` at its end. With a longer line before it, the newline used up the time Text29 needed, and only "mar" of "marches on Isaach" was drawn.

## The chronology

| Year | Japanese | English |
|---|---|---|
| | ユグドラル大陸史 | History of Jugdral |
| 1 | ユン河の西にグラン王国成立 | Grann born on the Yun |
| 230 | 共和制への移行 | Grann made a republic |
| 310 | 領土の拡大､盛栄の時代 | The realm grows rich |
| 440 | 大司教ガレに暗黒神が降臨 | Dark god takes Galle |
| | ｢ロプト教団｣の胎動 | The Loptr Cult stirs |
| 447 | 十二魔将の乱 | Twelve Demons rebel |
| | 共和国グランの滅亡 | The Republic falls |
| 448 | ガレ大司教､帝位につく | Galle made emperor |
| | ロプト帝国の成立 | Loptr Empire founded |
| 449 | 大粛清 (大帚清) | The Great Purge |
| | 犠牲者十万人以上 | Over 100,000 dead |
| 452 | ミレトスの嘆き | Lament of Miletos |
| | 暗黒神へのいけにえとして | To the dark god, |
| | 多数の子供が火に投じられる | many children burn |
| 453 | エッダの虐殺 | The Massacre of Edda |
| | 犠牲者､数万人にもおよぶ | Many thousands die |
| 535 | 皇族マイラの反乱 | Prince Maera rebels |
| 611 | 各地に自由解放軍が興る | Free armies rise up |
| 632 | ダーナ砦の奇跡 | The Miracle of Dahna |
| | 解放軍の戦士に神が降臨し | Gods descend, |
| | 十二聖戦士が誕生する | Crusaders are born |
| 633 | 聖戦の始まり | The Holy War begins |
| 648 | ロプト帝国の滅亡 | Loptr Empire falls |
| | 十二聖戦士､ | The Twelve found |
| | グランベル七公国と | Grannvale's seven |
| | 周辺五王国を建国する | duchies, five realms |
| 649 | グランベル王国の成立 | Kingdom of Grannvale |
| 757 | グランベル国軍 | Grannvale's army |
| | 東方の国イザークへ遠征 | marches on Isaach |
| | 動乱の幕開け (慕開け) | Dawn of turmoil |

## Judgment calls

- **Typos in the source.** 大帚清 for 大粛清 (the Great Purge); 慕開け for 幕開け.
- **Cut for room.** "West of" the Yun (line 1); the quotation marks round the Loptr Cult (168 px with them); "Archbishop" before Galle (it is in 440's line only as "Dark god takes Galle"); "of Grann" after the Republic; "east" before Isaach; "tens of" thousands at Edda, now "Many thousands die"; "the liberation army's warriors" at Dahna, now "Gods descend, / Crusaders are born", with "the Twelve" carried into 648.
- **Terms.** ロプト教団 is "the Loptr Cult", beside Chapter 1's Dark Cult (暗黒教団). 十二魔将 is "the Twelve Demons", set against the Twelve Crusaders. 皇族マイラ is "Prince Maera" (of the imperial house). 自由解放軍 is "free armies". 周辺五王国 is "five realms", to fit.
- **452.** "To the dark god, / many children burn" keeps the Japanese order: the sacrifice first, then the children.

## Open questions

1. **The world map art.** The map the history hands off to is labelled in English in the original art: "Kingdom of GRANDBELL", "Barhara", "Velthomer", "Freege", "Jungby", "Dosel". The translation and the castle list say Grannvale, Belhalla, Friege, Yngvi and Dozel (Velthomer agrees). Redraw those labels to match (an asset job, like the title cards), or leave the art as it is?
