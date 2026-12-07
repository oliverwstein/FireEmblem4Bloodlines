# English (`eng`)

Files here replace the vanilla files at the same paths when building with `python3 build.py --lang eng`. Anything not here comes from the Japanese source.

| Path | What it is |
|---|---|
| `fonts/` | Sources of the English dialogue font (not build inputs): `font.json`, `charset.txt` (glyph order from byte `$10`), and the Ark Pixel BDF with its license. |
| `gfx/fonts/DialogueFont.2bpp.png`, `data/dialogue/*.asm`, `text/dialogue/DialogueFont.txt`, `text/dialogue/Dialogue.h` | Built from `fonts/` by `tools/dialogue_font.py eng`; do not edit. `python3 build.py --lang eng test` checks they are up to date. |
| `fonts/menu_font.json`, `fonts/ark-pixel/ark-pixel-12px-proportional-latin.bdf`, `fonts/ark-pixel/narrow-names.png` | The menu font (`tools/menu_vwf.py`): Ark Pixel 12 px, dark ink (colour 3) with a grey drop shadow (colour 1) (`style`). The name tables (`names.tables`: characters, classes, items, terrain, castles, factions) use a narrower face derived from it, `ark-pixel/narrow-names.png`, a pixel sheet in `tools/label_font.py`'s format you can edit. |
| `text/menutext/CharacterNames.asm`, `ClassNames.asm` | **Placeholders**: each label split into words, for the menu text prototype. Not the translation. |
| `text/menutext/strings/*.asm` | Fixed menu string overrides (`strName = "..."`, compiled by `tools/menu_vwf.py` to exact-size 4-byte `$F1..$FF` descriptors or kept-font Shift-JIS symbols; use `|` for explicit line breaks in wrapped description boxes). |
| `text/ChapterTitles.txt`, `fonts/chapter_titles.json`, `fonts/cinzel/`, `fonts/eb-garamond/` | The chapter title cards: one `Label \| Title` line per chapter, and the fonts and sizes they are set in (Cinzel capitals for the label, EB Garamond for the title). `tools/chapter_titles.py render eng` draws them into `gfx/ui/ChapterTitleCards.png`. |
| `text/IntroCaptions.txt`, `fonts/intro_captions.json`, `gfx/scenes/screens/TitleIntroCaption01-13.png` | The title intro's captions, one line each, in iambic tetrameter like the chapter titles, set in EB Garamond 14 px. `tools/intro_captions.py render eng` draws the PNGs; `build.py` packs each afresh into its caption's sheet and tilemap, which move to bank `$71`. |
| `gfx/scenes/screens/OpeningCreditsPage2.png` | The opening staff credits' page 2 with the original's "Cheaf Conductor" corrected to "Chief Conductor", by hand from the vanilla page (the `i` from "Super Advisor" above it, the line recentred). `build.py` repacks all eight credit pages with it. |
| `gfx/build/D05673/gcRankingScreenTiles.2bpp.png`, `gfx/scenes/screens/EpilogueRankingBG2.csv` | The ranking screen's labels (Tactics, Experience, Survival, Combat, Overall) in one column. Made by `tools/label_art.py eng` from `fonts/label_art.json`; the grades' cells are `RANKING_GRADE_*` in `include/Localization.h`. |
| `gfx/scenes/screens/AntiPiracyWarning.png`, `gfx/scenes/screens/AbnormalityWarning.png` | The anti-tamper warning screens: the vanilla pictures with the Japanese box removed and the English box moved up 56 lines to the centre. `build.py` packs them afresh. |
| `fonts/menu-8x16/` | The menu-8x16 tone sheets (`tools/tone_font.py`: glyphs drawn with their own edge, ink and shadow), regular and narrow. Used by the Jugdral history, the save menu (`font.json` `faces`), every label and title (`label_font.json` `tone`), the data window's goal box, the options menu's values and units' conditions (`label_font.json` `faces`), and the status screen's and castle screens' names (`menu_font.json` `tone`, which renders those tables a second time). |
| `fonts/label_font.json`, `fonts/alagard/` | The label font: every fixed label (window titles, column headings, field labels, sort labels) is set in it, everything else in the menu font. Since 2026-12-01 its `tone` sets every label and title in the menu-8x16 sheet (a few, listed in `narrow`, in its narrow cut); `center`, `left` and `down` place them, `tall` lets a tail run into a third tile row, and `carry` puts one label's tail on the empty top of the strip below it. The label art tools (`label_art.py`, `genealogy_title.py`) draw in the same sheet, its narrow cut where a run is too narrow (Bloodlines). The Alagard faces (16 px titles, the condensed `alagard/condensed-revised.png`) are only the fallback for a language without `tone`. `strings` and `title_strings` list which constants are labels; `kern` applies to Alagard only. |
| `fonts/label_art.json`, `gfx/build/C00A2B/gcMenuLabelsAndIcons.2bpp.png`, `gfx/ui/ShopLabels.2bpp.png`, `gfx/ui/layouts/CastleTownButton.csv` | Label art in vanilla sheets, redrawn in the label font: the battle forecast's Atk/Def/Hit, the weapon selector's Wpn/Atk/Hit/Avo, and the castle town's buttons (Repair, Pawnshop, Depot, Arena, Augury, Shop). Edit the JSON and run `tools/label_art.py eng`; the sheet is its output. |
| `gfx/build/DD0000/gcGenealogyWheelTiles.4bpp.png`, `gfx/ui/layouts/GenealogyWheel.csv`, `gfx/ui/layouts/GenealogyWheelLoptous.csv` | The genealogy wheel with its title, "Bloodlines", in place of 神々の系図. Made by `tools/genealogy_title.py eng Bloodlines` from the vanilla files; run it again to change the title, rather than editing these. `build.py` recompresses the sheet into bank `$71`. |
| `gfx/fonts/SaveMenuFont.2bpp.png`, `data/dialogue/SaveMenuFont.asm` | The save menu's face: the menu-8x16 tone sheet (`fonts/menu-8x16/menu-8x16.png`); `tools/dialogue_font.py eng` (font.json `faces`, `"tone": true`) redraws page 0 of a copy of the dialogue font from it, glyphs copied with their own tones, and writes the other two. Glyphs the sheet lacks keep Ark's. It was EB Garamond at 11 px (`fonts/eb-garamond/eb-garamond-11px.png`) until 2026-12-01. |
| `gfx/ui/ChapterTitleCards.png` | The chapter title cards as art (palette 4 of the chapter intro screen, 12 cards of 256×48). Rendered by the line above, then the source: touch it up by hand if a glyph needs it, and render again only to start over. `build.py` packs it into each card's tiles. |
| `text/JugdralHistory.txt` | The chronology that scrolls after New Game, one line of the file per line of the scroll (label, year, text between bars). `tools/jugdral_history.py` compiles it; the build fails on a line over 160 px, the tiles a line gets. |
| `text/dialogue/*.md` | Translated dialogue, in the same Markdown as `text/dialogue/` and with the same grouping; a file holds only the scripts English translates (the rest build from the Japanese). The build expands each script to `.build/dialogue/eng/` for the encoder. `python3 tools/dialogue_lint.py --lang eng FILE.md` checks the formatting; `tools/mesen_dialogue.py` shows a script in game. |

Untranslated dialogue still builds, from the Japanese bytes. The English glyphs take the first 121 slots of font page 0, so the kana in those slots show as English letters; the later katakana and all kanji show as in Japanese.

`text/dialogue/ChapterPrologue/` holds the first draft of the Prologue.

## Writing dialogue

- Write the text as in `text/dialogue/`: control codes in `{…}`, `{DIALOGUE_NL}` between lines. Keep every control code of the Japanese script except `{DIALOGUE_FONT_1}`–`{DIALOGUE_FONT_5}`: those switch to the kanji pages and the build stops if one is left in. `{DIALOGUE_FONT_0}` can stay. The compiler switches pages itself when a glyph needs another page.
- `"`, `\`, `[ ]` and `{ }` can't be typed: use `“ ”` for quotes.
- A line must be narrower than its box: at most 223 px on the map (about 29 characters), 239 in conversations and on the world map: `python3 tools/dialogue_width.py --root .build/eng --check FILE`. A line of exactly 224 px sends the next line of its box into the wrong tiles, so an earlier line shows the later one's text (see `tools/dialogue_width.py`).
- Battle and death quotes (`*BattleQuote.txt`, `DeathQuote/`) also play in the battle scene's message window, right of the portrait: there a line is at most 159 px (about 21 characters; `--limit 160`), and the box shows 3 lines. `tools/dialogue_lint.py` checks every limit, and `build.py --lang eng test` runs it.

## Special glyphs

Glyphs from the Japanese font that a translation may want, typed as shown. Widths are the advance in pixels; the English letters run 4–12.

| Type | Width | What it is | In the Japanese script |
|---|---|---|---|
| `♥` | 12 | Heart | 11 uses: affection or teasing; carry the tone over |
| `～` | 12 | Wave dash | 26 uses: a drawn-out syllable or sing-song tone; English `~` (in the English font) or a spelling change |
| `⅛` | 1 | Blank, 1 px | 504 uses, mostly inside words (`か⅛し`): hand kerning of kana pairs; not needed for English |
| `[n1]`–`[n4]` | 2 | Blank, 2 px | Unused |
| `½` | 4 | Blank, 4 px | 5 uses: spacing |
| `　` | 8 | Japanese full-width space | 566 uses: pauses and alignment in narration; English uses ` ` (4 px) |
| `¼` | 10 | Blank, 10 px | 11 uses: spacing |

The Japanese punctuation has English glyphs: `･･･` (9,471 uses of `･`, the trailing-off dots) → `...` or `…`; `､` → `,`; `｡` → `.`; `！` `？` → `!` `?`; `｢` `｣` → `“` `”`. The Japanese font's full-width digits `０`–`９` and letters `Ａ`–`Ｚ`, and a bold set of capitals (`[jpn A]`–`[jpn S]` in `text/dialogue/DialogueFont.txt`; unused in dialogue), are there too, but the English font's own letters and digits are the ones to use.

## Font credit

The menu font, "FE4 Menu Latin", is derived from a Latin/symbol subset of Ark Pixel Font 12px Proportional (Latin), release 2026.11.10, under the same license and terms as the dialogue font below.

The dialogue font, "FE4 Dialogue Latin", is derived from **Ark Pixel Font 16px Proportional (Latin)**, release 2026.09.01 (the last with the 16 px cut), Copyright (c) 2021, TakWolf (https://takwolf.com), https://github.com/TakWolf/ark-pixel-font, licensed under the SIL Open Font License 1.1 ([fonts/ark-pixel/OFL.txt](fonts/ark-pixel/OFL.txt)). It was modified (redrawn into 16×16 2bpp cells with the game's grey edge smoothing and drop shadow, and re-encoded), so under the OFL it does not carry the Reserved Font Name "Ark Pixel". The derived font is under the same license.

The chapter title cards are set in **Cinzel** (Copyright 2020 The Cinzel Project Authors, https://github.com/NDISCOVER/Cinzel) and **EB Garamond** (Copyright 2017 The EB Garamond Project Authors, https://github.com/octaviopardo/EBGaramond12), both under the SIL Open Font License 1.1 ([fonts/cinzel/OFL.txt](fonts/cinzel/OFL.txt), [fonts/eb-garamond/OFL.txt](fonts/eb-garamond/OFL.txt)), from the variable fonts in the Google Fonts repository (https://github.com/google/fonts, `ofl/cinzel`, `ofl/ebgaramond`, fetched 2026-11-29). The fonts ship unmodified; the cards are pictures drawn with them.

The menu labels are set in **Alagard** by Hewett Tsoi (Pix3M), a free font from dafont's bitmap section, and in a condensed face derived from it by hand (`fonts/alagard/condensed-revised.png`).
