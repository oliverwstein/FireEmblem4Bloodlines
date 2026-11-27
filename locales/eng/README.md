# English (`eng`)

Files here replace the vanilla files at the same paths when building with `python3 build.py --lang eng` (see [docs/LOCALIZATION_PLAN.md](../../docs/LOCALIZATION_PLAN.md)). Anything not here comes from the Japanese source.

| Path | What it is |
|---|---|
| `fonts/` | Sources of the English dialogue font (not build inputs): `font.json`, `charset.txt` (glyph order from byte `$10`), and the Ark Pixel BDF with its license. |
| `gfx/fonts/DialogueFont.2bpp.png`, `data/dialogue/*.asm`, `text/dialogue/DialogueFont.txt`, `text/dialogue/Dialogue.h` | Built from `fonts/` by `tools/dialogue_font.py eng`; do not edit. `python3 build.py --lang eng test` checks they are up to date. |
| `text/dialogue/**/*.txt` | Translated dialogue, in the same format as `text/dialogue/` (check line widths with `python3 tools/dialogue_width.py --root .build/eng --check FILE`). |

Untranslated dialogue still builds, from the Japanese bytes. The English glyphs take the first 121 slots of font page 0, so the kana in those slots show as English letters; the later katakana and all kanji show as in Japanese.

`text/dialogue/ChapterPrologue/Opening1.txt` is a draft written to test the font and the pipeline, not the project's translation.

## Font credit

The dialogue font, "FE4 Dialogue Latin", is derived from **Ark Pixel Font 16px Proportional (Latin)**, release 2026.09.01 (the last with the 16 px cut), Copyright (c) 2021, TakWolf (https://takwolf.com), https://github.com/TakWolf/ark-pixel-font, licensed under the SIL Open Font License 1.1 ([fonts/ark-pixel/OFL.txt](fonts/ark-pixel/OFL.txt)). It was modified (redrawn into 16×16 2bpp cells with the game's grey edge smoothing and drop shadow, and re-encoded), so under the OFL it does not carry the Reserved Font Name "Ark Pixel". The derived font is under the same license.
