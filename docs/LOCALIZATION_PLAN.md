# FE4 Multi-Language Localization Plan (`jpn` / `eng`)

A plan for building both the vanilla Japanese ROM (`jpn`, the default, byte-identical to `fe4.sfc`) and an English 8 MB ExHiROM ROM (`eng`) from this repository. [Lil' Nordion](https://github.com/Miacidae/Lil-Nordion-Public) is the reference for what an English FE4 needs; this plan builds it from source instead of on a pre-patched base ROM.

Every phase's "proved when" includes: `python3 build.py` (`jpn`) is still byte-identical to `fe4.sfc` and `python3 build.py test` passes.

## Status (2026-11-30)

| Phase | State |
|---|---|
| 0 — inline menu strings | **Done.** 452 strings from 26 engine files are string constants in `text/menutext/strings/<Screen>.asm` (`strName = "..."`), included through `text/menutext/Strings.asm` from `include/fe4.h`; the engine writes `.text strName`, so records such as the unit menu options keep their layout. The per-field list is [MENU_FIELDS.md](MENU_FIELDS.md) (Phase 3). A language replaces them in `locales/<lang>/text/menutext/strings/*.asm`, compiled to exact size by `tools/menu_vwf.py`; all 18 gameplay-visible files are in English. |
| 1 — build plumbing, ExHiROM | **Done.** `python3 build.py --lang eng` writes `FE4Disassembly_eng.sfc` (8 MB, map mode `$35`); `python3 build.py --lang eng test` builds and verifies it. Proved in Mesen with `tools/mesen_boot.py`: Mesen maps it as ExHiROM (`$40:0000` is new data, `$00:FFD5` reads `$35` from the copy at `$408000`), and with SRAM zeroed its WRAM after 1,800 frames matches the `jpn` build's except the stack block that differs between two `jpn` runs. The `eng` ROM differs from `jpn` in the lower 4 MB only in 4 header bytes, the header checksum and 42 SRAM bank bytes (`$30` → `$B0`). Saving and reloading pass in Mesen for both builds (`tools/mesen_save_test.py`), though Mesen also maps SRAM at `$30:6000` for ExHiROM and so can't tell the two addresses apart. Not yet tried: other emulators, a flash cart. |
| 2 — English dialogue | **Done.** `tools/dialogue_font.py eng` builds page 0 of the dialogue font from Ark Pixel 16 px (`locales/eng/fonts/`: BDF, OFL, `font.json`, `charset.txt`; 121 glyphs) in the vanilla style (grey smoothing in the inside corners of staircase steps, the rule found by re-deriving the vanilla grey: 89% recall, 82% precision; shadow cast by ink and grey) with empty kerning tables, the English `DialogueFont.txt` and `Dialogue.h`; `tools/dialogue_width.py` checks line widths (224 px, the map box's 28 tiles; the Japanese text reaches exactly that); the kerning pair lists moved out of `dialogue.asm` into `data/dialogue/DialogueCustomWidthAdjust.asm` (byte-identical) so a language can replace them. A draft English `ChapterPrologue/Opening1.txt` builds and renders in Mesen (driven headless to the scene and screenshotted). Untranslated files keep their Japanese bytes; the kana in the 121 English slots show as English letters, the rest as in Japanese. The page 0 slots past the charset keep their vanilla glyph and width: a width-0 glyph there stalled the castle name pop-up (an untranslated name; found with Mesen). Translated scripts are placed in banks `$50–$6F` (below). **Left:** the translation itself; until a file is translated, its Japanese text shows garbled in `eng`, since the English glyphs replace 121 kana. |
| 3 — English menu text | **Done.** Ark 12 px proportional with outline for text, Alagard (full and condensed) for fixed labels; descriptor drawer in bank `$40`, VWF slots and same-size hooks for every menu, castle, revive, arena and pop-up screen and the five dense windows; all 7 name tables (730 entries) and 18 string files in English, **0** `too_wide.txt` entries across 990 strings; battle HUD names. Checked in Mesen (`tools/mesen_screens.py` and the per-screen runs in STATUS.md). **Left:** `CharacterNames.asm` and `ClassNames.asm` are placeholders until the glossary is settled. |
| 4 — localized graphics | **Done except the world map's names.** Done: opening credits, title intro captions, genealogy plaque, chapter title cards, ranking screen, warning screens, menu label art, forecast and weapon selector labels, castle town buttons; battle HUD and level-up art kept (already English). **Left:** the world map's names (item 9: the art is already English; the names are their own picture, `gfx/scenes/worldmap/WorldMapLabels.png`, which a locale replaces; spellings such as GRANDBELL, ISAAC and AUGUSTRIA wait for the user's choice of names). Not yet seen in Mesen: castle town buttons (rendered offline only), the forecast labels on a forecast (VRAM only). |
| 5 — sorting and layout | **Mostly done.** Item name sort alphabetical (checked in Mesen); pop-up word order (gold, revive) done but not seen in Mesen. **Left:** the castle info line's "<condition> Left <n>" (not seen: the Prologue courtyard is empty); shop and battle messages are dialogue text, part of the script. |
| 6 — tests and emulator checks | **Partly.** `build.py --lang eng test` and per-screen Mesen runs exist. **Left:** the one batched checklist, which needs a save past the Prologue to reach the castle town, pop-ups, castle info line and the epilogue credits (bank `$8D` raw-pointer fix, not seen on screen). |

**Generators per language.** `generate_overlay()` in `build.py` rebuilds, into `.build/<lang>.gen/`, the outputs whose inputs a language replaces: its dialogue `.txt` files (with its `DialogueFont.txt`), its CSV tables (`c2a.py`), and plain `.2bpp`/`.4bpp` sheets; they are linked into `.build/<lang>/`. A language's menu name tables (`text/menutext/<Table>.asm`) go through `tools/menu_vwf.py` instead (same labels, so the generated offset tables still hold). Not yet per language (overriding their inputs prints a warning and has no effect): `FE4c2a.py`, `gen_offsets.py` for `ClassMapSpriteAssignment.asm`, the `gfx/` packers and `stream_layout.py` (Phase 4), `palettes.py`. Files that are inputs of a tool rather than of the build (like `locales/eng/fonts/`) sit outside the mirrored paths.

---

## 1. Decisions

| Decision | Choice | Rationale |
|---|---|---|
| **Build switch** | `python3 build.py [--lang jpn\|eng]` (`jpn` default) | `jpn` stays byte-identical. `eng` takes the existing `mod` path (no `fe4.sfc`, checksums updated by `tools/checksums.py`). |
| **Overlay** | `locales/<lang>/` mirrors the repository's paths (`text/`, `gfx/`, `data/`, `engine/`). `build.py` materializes `.build/<lang>/` as a shadow tree and runs 64tass there. | A file missing from `locales/eng/` falls back to the vanilla one, so a partial translation still builds. See §3.1 for why `-I` can't do this. |
| **ROM mapping (`eng`)** | 8 MB ExHiROM (map mode `$35`, ROM size `$0D`, country `$01`) | Power-of-two size; room for English text, menu graphics and later mods. |
| **Dialogue** | Same VWF renderer, English font and width table swapped in as data files; text compiled by `tools/process_dialogue.py`. Font: Ark Pixel 16px proportional (OFL 1.1, release 2026.09.01), converted with the game's grey smoothing and shadow (decided 2026-11-27) | The engine already draws dialogue with a variable-width 2bpp font. Ark Pixel 16 px has the vanilla glyphs' 11-row capitals and reads best of the open fonts tried. |
| **Menu text** | Proportional (VWF) menu text with per-window VRAM slots (Phase 3b), in Ark Pixel 12px with a full dark outline (decided 2026-11-27). The fixed-width stopgap (3a) is dropped. | Fixed 8 px cells gave uneven spacing and can't hold the outlined letters (6 px left for ink); see §4, Phase 3. |
| **Localized graphics** | Overrides of authored `gfx/` sources under `locales/eng/gfx/` | Reuses `scene_pack.py`, `stream_layout.py` and the other `gfx/` tools. |

### Open before work starts

- **Dialogue font (settled 2026-11-27).** [Lil-Nordion-Public](https://github.com/Miacidae/Lil-Nordion-Public) has no license (GitHub reports none; no LICENSE or COPYING file; the README credits Miacis, LilinaGaming, Ultimage, Zane Avernathy and "the Lil' Nordion and Project Naga teams" and says the files let you "translate ... or make mods without having to start from scratch", but grants nothing). With no license, copying its files into this public repository isn't permitted. Its dialogue font (`Graphics/DialogueFont/Dialogue_Font.2bpp`, `Slim_Font.2bpp`, `Font_Width_Table.asm`) arrived in the initial commit (2025-05-04) of a project built on the Project Naga patch, so it likely comes from Project Naga, whose authors would need to agree too. Two routes: ask Miacis (repository manager) for written permission or a license, naming where the font came from; or draw our own glyphs, or adapt a pixel font under an open license (OFL, CC0) to the renderer's 16×16 2bpp cells. **Decision (2026-11-27): use Ark Pixel; Lil' Nordion's font is not used.** Candidates checked against the bundled license files and rendered in the vanilla glyph area (12×13 px of the 16×16 cell, letter + edge + one-pixel shadow down-right, so a 1-bit font plus a generated shadow fits): **[Ark Pixel](https://github.com/TakWolf/ark-pixel-font) proportional** (OFL 1.1, BDF release) is the choice, at **16 px** (release 2026.09.01, the last with that cut; chosen over 12 px on a side-by-side with the Japanese text: its 11-row capitals match the vanilla ones, at the cost of about 14% wider lines, ~29 characters per 224 px line; É and À don't fit the cell and are left out); [Pixel Operator](https://notabug.org/HarvettFox96/ttf-pixeloperator) 16px (CC0, no obligations, but a terminal look) is the fallback; Pixeloid Sans 9px (OFL) is small for a 16-px line. OFL terms for Ark Pixel: ship OFL.txt and the copyright with the font (`locales/eng/fonts/`), and since converting it and adding the shadow makes a Modified Version, don't call ours "Ark Pixel" (its Reserved Font Name).
- **The English script.** Nothing here imports Lil' Nordion's script, so the dialogue and menu text must be translated from `text/` directly. Who writes it, and in what order (Prologue first), decides how far Phases 2–3 can be tested.

---

## 2. Comparison with Lil' Nordion

| Area | Lil' Nordion | This repository |
|---|---|---|
| **Base ROM** | A pre-patched 6 MB Project Naga `FE4.sfc`; engine changes live in that binary. | Both builds assembled from source; no base ROM. |
| **Placement & pointers** | Fixed `* = $550A60` blocks, hand repoints (`Chapter N Pointers.asm`, `$00B623`, `$098293`). | Labels; 64tass resolves every pointer, and build tools pack the regions. |
| **Dialogue** | 1-byte Latin encoding, 2bpp VWF font, width table. | Same model, which matches `rlRunDialogueCycle`; plus a build-time pixel-width check. |
| **Menu text** | ~860 KB of hand-drawn `.2bpp` bitmaps and tilemap `.asm` in banks `$44–$5B`. | Plain-text sources; build-time VWF strips and per-screen VRAM slots. |
| **Graphics** | ~10 groups replaced as raw `.2bpp`/`.4bpp`/`.tilemap` binaries. | Overrides of the authored PNG / `.scene.json` / CSV sources. |
| **Languages** | English only. | One flag, separate build trees. |

---

## 3. Build architecture

### 3.1 Shadow tree

64tass looks for an included file in the including file's directory first and tries `-I` paths only when it isn't there. Every vanilla include exists next to its includer, so `-I .build/eng` would never override anything. Instead, for a non-`jpn` build `build.py`:

1. Mirrors the source tree into `.build/<lang>/` as real directories of file symlinks (sources only: `build.asm`, `engine/`, `include/`, `data/`, `text/`, `gfx/`, `events/`, `audio/`; about 12,800 files, a second to link). The directories can't be links: through one, a path like `include/../text` resolves back into the main tree.
2. Replaces each symlink with the `locales/<lang>/` file where one exists.
3. Runs 64tass inside `.build/<lang>/`. Per-language generators (dialogue, CSV tables, plain tile sheets, `menu_vwf.py`) write to `.build/<lang>.gen/` and are linked into `.build/<lang>/` without touching the `jpn` tree; `gfx/` packers and `palettes.py` still need per-language support (see Status).
4. Writes `FE4Disassembly_<lang>.sfc` at the root.

64tass gets `-D LANG="eng"`; `build.asm` defines `LANG = "jpn"` as a `.weak` default, so `jpn` builds (and tools that run 64tass themselves) need no flag. Prefer file overrides to `.if` blocks; use `.if` only where a vanilla file must change in place (the header, SRAM base, placement blocks in `build.asm`).

### 3.2 Overlay layout

```text
locales/
  eng/
    README.md                   # attribution, status
    text/
      dialogue/
        Dialogue.h              # English .enc tables (overrides text/dialogue/Dialogue.h)
        DialogueFont.txt        # glyph -> font page for process_dialogue.py
        Chapter01/ ...          # translated .txt files
      menutext/                 # translated menu strings (see Phase 0)
    gfx/
      fonts/                    # English DialogueFont*.2bpp.png, menu font sheet
      scenes/, ui/              # localized scene and UI sources
      eng.streams               # ExHiROM stream region for streams that outgrow theirs
    data/
      dialogue/
        DialogueFontWidth.asm   # replaces aDialogueFontWidth
        DialogueAdjustPriorCharacterWidth.asm   # English kerning (or none)
      ItemSortOrder.asm         # generated alphabetical sort scores
    engine/                     # whole-file overrides, only where unavoidable
```

### 3.3 8 MB ExHiROM memory map (`eng`)

In ExHiROM, file `$000000–$3FFFFF` appears at `$C0–$FF` (whole banks) and `$80–$BF:8000–FFFF`. File `$400000–$7DFFFF` appears at `$40–$7D` (whole banks) and `$00–$3D:8000–FFFF`. File `$7E0000–$7FFFFF` is reachable only through `$3E–$3F:8000–FFFF`, because `$7E–$7F` are WRAM. All built code uses banks `$80`–`$FF`, so none of it changes meaning.

The CPU reads the header and vectors at `$00:FFB0–FFFF`, which is file `$40FFB0`: that is the header ExHiROM detection uses. It also runs the vector targets in bank `$00`, which is file `$408000–$40FFFF`, not bank `$80`.

| File range | CPU banks | Contents (`eng`) |
|---|---|---|
| `$000000–$3FFFFF` | `$C0–$FF`, `$80–$BF` upper | Vanilla layout; space freed by moved text is reused or left. Header kept at `$00FFB0` as a copy. |
| `$400000–$407FFF` | `$40` lower | Free (tables, small hooks). |
| `$408000–$40FFFF` | `$40` upper = `$00:8000–FFFF` | A copy of file `$008000–$00FFFF` (bank `$80`'s upper half), including the header and vectors at `$40FFB0`. See Phase 1. |
| `$410000–$4FFFFF` | `$41–$4F` | Localized graphics streams (`eng.streams`), menu font and menu VWF data. |
| `$500000–$6FFFFF` | `$50–$6F` | English dialogue, packed with no string crossing a bank. |
| `$700000–$7DFFFF` | `$70–$7D` | Free for later work. |
| `$7E0000–$7FFFFF` | `$3E–$3F` upper only | Unused (lower halves unreachable). |

Compressed streams placed here follow the same 32 KB-half rule as everywhere else (§5, item 3), so `stream_layout.py` packs them unchanged.

---

## 4. Phases

### Phase 0 — Move inline menu strings into `text/menutext/` (`jpn`, byte-identical)

`text/menutext/` holds only character, class, item, item description, faction, terrain and castle names. About 330 other menu strings are inline `.enc "SJIS"` text in 26 engine files: `status_screen.asm` (89), `options_menu.asm` (56), `unit_menu.asm` (32), `skill_window.asm` (19), `courtyard.asm` (17), `lists.asm` (15), `main_map_menu.asm` (11), and the rest in castle, arena, battle and map files. Skill, status and command names are among them.

- **Deliverables:** move each inline string to a `text/menutext/*.asm` file grouped by screen, included where the string was, labels unchanged. List which strings are drawn by which routine and how many tiles each field allows (needed by Phase 3).
- **Proved when:** `grep -r '.enc "SJIS"' engine` finds only the include of the moved files; build byte-identical.

### Phase 1 — Build plumbing and 8 MB ExHiROM

- **Deliverables:**
  - `build.py` / `build.sh`: `--lang {jpn,eng}` for `build`, `mod`, `clean`, `test`; the shadow tree (§3.1); `eng` goes through the `mod` path.
  - [header.asm](../engine/core/frame/header.asm) under `.if LANG != "jpn"`: map mode `$35`, ROM size `$0D`, country `$01`.
  - **Bank `$00` copy** (done by `tools/checksums.py --update` on an 8 MB ROM, after the code checksums and before the header checksum). The vectors point to `rlReset` (`$8D56`), `rlVBlank` (`$81B6`) and `rlIRQ` (`$81FD`), which the CPU runs in bank `$00`. `rlReset` also compares `$FFFC,b` (DBR = 0) against its own address and hangs on a mismatch ([boot.asm](../engine/core/frame/boot.asm)). Place an exact copy of file `$008000–$00FFFF` at `$408000–$40FFFF` (an `.binclude` of the built range, or a post-assembly copy before checksumming). Each entry point jumps on into bank `$80` within a few instructions, so only these bytes need to exist in bank `$00`, but the full copy is simplest and keeps the header and vectors identical.
  - **SRAM.** `aSRAM` is at `$30:6000` ([SRAM.h](../include/SRAM.h)), which HiROM maps. ExHiROM boards map SRAM at `$80–$BF:6000–7FFF`, so bank `$30` may read as open bus. Under `.if LANG != "jpn"` move it to `$B0:6000`, which both mappings cover. Check all SRAM accesses go through `aSRAM`.
  - [checksums.py](../tools/checksums.py): header checksum over the full 8 MB, written to both header copies; the internal code checksums (`include/Checksums.h`) recomputed as now. `rlReset` and the boot code are inside the checksummed range, so the bank `$00` copy must be made from the final bytes.
  - [build.asm](../build.asm): `.if LANG != "jpn"` placement blocks for `$400000–$7DFFFF`.
- **Proved when:** `python3 build.py --lang eng` with no translated files writes an 8 MB ROM that Mesen detects as ExHiROM, boots past the checksum checks to the title screen, and saves and reloads a game.

### Phase 2 — English dialogue

- **Deliverables:**
  - **Ark Pixel conversion.** A tool reads `ark-pixel-16px-proportional-latin.bdf` (release asset, kept with `OFL.txt` under `locales/eng/fonts/ark-pixel/`; done: `tools/dialogue_font.py`), places each glyph's ink in rows 2–15 of its 16×16 cell (baseline 12), adds the vanilla grey edge smoothing and one-pixel shadow, and writes the English `DialogueFont.2bpp.png` and `DialogueFontWidth.asm` (advance widths from the BDF's `DWIDTH`). Name the result something other than "Ark Pixel" (OFL Reserved Font Name), and credit it in `locales/eng/README.md`.
  - **Font and widths as data.** `rlResetDialogueEngine` loads `g2bppDialogueFont` and `aDialogueFontWidth` by label ([dialogue.asm](../engine/dialogue/dialogue.asm), around line 84), and the kerning table is `data/dialogue/DialogueAdjustPriorCharacterWidth.asm`. The English font PNG, width table and kerning table are overrides in `locales/eng/`; no engine change. The glyph cell size and page layout stay as the renderer expects (it combines `bFontPage` with the character byte).
  - **Encoding.** `locales/eng/text/dialogue/Dialogue.h` maps Latin characters to `$10–$FF` on page 0 (`DIALOGUE_FONT_0`, `$09`); a narrow variant, if wanted, on page 1 (`$0A`). `locales/eng/text/dialogue/DialogueFont.txt` assigns pages so `process_dialogue.py` inserts page switches only when needed.
  - **Width check.** Done: `tools/dialogue_width.py` (`--root .build/eng --check`), run on the language's dialogue files by `python3 build.py --lang eng test`.
  - **Placement (done).** Dialogue sits in the upper halves of banks `$8A`, `$8C`–`$90`, `$9D`, `$AE`–`$B3`, each filled to its end, with about 11 KB free across them; English takes roughly twice the bytes of Japanese. So `build.py` compiles each translated script whole to `<name>.full.dialogue.txt`, places it in banks `$50–$6F` (`.build/<lang>.gen/text/dialogue/ExHiROMLayout.asm`, included by `build.asm`; `DIALOGUE_EXHIROM_ALIGN` in `include/Dialogue.h` starts a script that would cross a bank at the next one, because the engine steps with 16-bit increments, and skips `$xx3F00`), and replaces the script's own file with a stub: `DIALOGUE_SET_TEXT` to the copy, `DIALOGUE_EOF`, then the script's first `DIALOGUE_LOAD_PORTRAIT` (10 bytes). `DIALOGUE_SET_TEXT` (`rsDialogueCommand2A`) pushes the return pointer and the copy's `DIALOGUE_EOF` pops it (`rsDialogueCommand01`), so the stub then ends the scene. The portrait command after the stub's end is never run: it is what `rlDialogueFindPortraitIDInText` / `rlDialogueFindRawPortraitIDInText` find, since they scan 256 bytes from the label for `$00 $3F`, past the end; the battle scene scans battle and death quotes this way, and all 399 open with their portrait. Kept in place (`DIALOGUE_KEEP_IN_PLACE` in `build.py`): the name lists (a stub saves nothing) and `BattleScene/` (the battle scene's messages, scanned for a portrait they don't have, so the scan runs into the scripts after them, which in place stay the same). `tools/dialogue_stubs.py` checks every stub and copy (run by `--lang eng test`). Proved with a stand-in translation of all 1,676 movable scripts (each character doubled, codes kept): 1,676 copies in banks `$50–$56`, all stubs checked, and the ROM plays the intro, the Prologue narration and both opening scenes from the copies in Mesen. That test also found three tables with raw 16-bit self-pointers (`aSaveMenuRowTexts`, the Fenrir DMA list, an HDMA entry), which broke when bank `$8D` shrank; fixed byte-identically (`e56af2cb`). Translations must not keep `{DIALOGUE_FONT_1}`–`{_5}` (the build stops with the file and line); special glyphs are typed directly (`locales/eng/README.md` lists them).
  - Character names in dialogue (`text/dialogue/CharacterNames/`) are translated here; their menu counterparts in Phase 3.
- **Proved when:** the Prologue's dialogue renders in Mesen with proportional spacing and the width check reports nothing.

### Phase 3 — English menu text

How menu text works now: strings are 2-byte Shift-JIS (`include/MenuText.h`). [rlDrawMenuTextLine](../engine/menus/menu_text.asm) and `rlGetMenuFontTilesForChar` turn each character into a top and bottom tile through `aMenuFontBankOffsets`, `aMenuFontBottomTiles` and `aMenuFontKanjiOverrides`, and write tilemap entries only. The tiles come from one fixed sheet, `gcHiraganaFont` (`$1800` bytes at VRAM `$4000`), with `gcMenuLabelsAndIcons` right after it at `$4C00`. No screen reserves VRAM tiles for its strings. Names are also read through `aMainDataOffsets` (16-bit offsets into bank `$83`).

#### Menu font style (decided 2026-11-27)

Ark Pixel 12px proportional (the same Latin BDF family as the dialogue font; OFL), each letter in colour 1 (white) with a one-pixel outline in colour 3 (dark) on all eight sides; letters set proportionally, neighbours sharing an outline column (advance = ink width + 1). Chosen from sheets of nine styles: the game's own Latin capitals (`gcHiraganaFont` has bold, ornate `Ａ`–`Ｚ` and digits, no lowercase) clashed with any lowercase and look odd on plain letters like `W`; mixed weights looked uneven; the outlined style is what players know from earlier FE4 translations. An outline leaves 6 px of an 8 px cell for ink, too narrow for `A M O Q T V W X Y m w` at 12 px, which is why the fixed-width route is dropped.

#### Phase 3a — Fixed-width English (dropped)

Kept for the record; replaced by 3b with the style above.


- **Deliverables:**
  - An English menu font sheet replacing `gcHiraganaFont` in `locales/eng/gfx/`: one 8×16 glyph per Latin letter, digit and punctuation mark, in tile slots the existing lookup tables reach.
  - An English `MenuText.h` (`.enc "SJIS"` override) mapping Latin characters to those codes, so translated `text/menutext/*.asm` assembles with the vanilla drawers.
  - A build check that each string fits its field's tile count (from Phase 0's list), with abbreviations where it doesn't.
  - If the translated names outgrow bank `$83`, move the name tables to another bank and give their readers 24-bit pointers under `.if` (list the readers of `CharacterNameOffsets`, `ClassNameOffsets`, `ItemNameOffsets`, `ItemDescriptionOffsets`, `FactionNameOffsets`, the terrain and castle name tables first).
- **Proved when:** every menu screen shows English, nothing overruns its window, and no bank `$83` overflow.

#### Phase 3b — VWF menu text (new renderer)

Fixed-width glyphs cap names at one letter per tile (`Mystletainn` needs 11). Proportional menu text means a new system:

- `tools/menu_vwf.py` renders each string with a proportional menu font into a `.2bpp` tile strip plus a `(tile_count, long_ptr)` descriptor, stored in `$41–$4F`.
- A VRAM slot allocator for each window: which BG3 tile range each string uses, when it is uploaded, and when it is freed. List screens (unit window, item lists, shops) draw many names at once and scroll, so their budgets decide the design.
- Replacements for `rlDrawMenuTextLine` and the other drawers that DMA a strip and write its tiles to the tilemap.

**Design note: [MENU_TEXT_DESIGN.md](MENU_TEXT_DESIGN.md)** (done 2026-11-27; it replaces the sketch above with field slots and moves fixed text into window artwork). It was to give: the BG3 VRAM map of each menu screen (what the font sheet, icons, dialogue slots and window graphics occupy), the free tiles on each, and the largest number of strings each screen shows at once. Budget the phase from that.

- **Proved when:** the unit, item, skill and data windows, status screen, battle forecast and castle shops show proportional English with no field truncated and no tile overwritten.

### Phase 4 — Localized graphics

- **Deliverables:**
  - The shadow tree already makes `locales/eng/gfx/` files override `gfx/` ones. Add an `eng.streams` region in `$41–$4F` for streams that compress larger than their vanilla region allows, packed by `stream_layout.py`.
  - Translated sources for:
    1. `OpeningCreditsPage1–8` (`gfx/scenes/screens/`). The vanilla staff credits are already romanized English; the `eng` page 2 only corrects the original's "Cheaf Conductor" to "Chief" (its `i` taken from "Super Advisor"; done 2026-11-29). The build packs all eight pages afresh as one scene (the font sheet shrinks to 387 tiles; `aOpeningCreditsFont` still copies `$3000` bytes, the rest unread). Checked in Mesen.
    2. `TitleIntroCaption01–13` (`gfx/scenes/screens/`). **Done** (2026-11-29); see "Title intro captions" below.
    3. `GenealogyWheel` (`gfx/ui/layouts/`). **Done**: the plaque reads "Bloodlines" (`tools/genealogy_title.py`).
    4. `ChapterIntroBanners` (`gfx/ui/layouts/`). **Done** as chapter title cards; see below.
    5. `EpilogueRankingBG1–2` (`gfx/scenes/screens/`). **Done** (2026-11-29); see "Ranking screen" below.
    6. `BattleStats`, `BattleLevelUp`, `MapBattleLevelUpText` (`gfx/ui/`, `gfx/effects/battle_scene/`). **Kept as they are** (decided 2026-11-29): the vanilla art is already English (HIT/ATC/DEF/LEV on the battle HUD, `gcBattleSceneStatLabels`; MHP STR MGC SKL SPD LCK DEF MDF and LVUP! on level-up, `MapBattleStatNames`), though the menus say Atk/Mag/Res/Lv.
    7. `AntiPiracyWarning`, `AbnormalityWarning` (`gfx/scenes/screens/`). **Done** (2026-11-29): each vanilla screen has a Japanese box over Nintendo's own English one, so the `eng` pictures keep only the English box (with its WARNING header on the piracy screen), moved up 56 lines (a multiple of 8, so no tile mixes palettes) to sit centred in the visible lines 1-224. Packed afresh as scene pictures. Checked in Mesen with `tools/mesen_warnings.py`, which boots into the real anti-tamper path.
    8. `gcMenuLabelsAndIcons` (menu labels drawn as graphics). The menu label art (`MenuLabels.2bpp` runs and page tilemaps) is **done** as text in the label font; see MENU_TEXT_DESIGN.md, "Two fonts". The battle forecast's labels (攻撃/守備/命中 in `gcMenuLabelsAndIcons`) are **done** as Atk/Def/Hit, and the weapon selector's 属性/回避 beside them (`aWeaponStatsLabel*Tiles`, item_list.asm) as Wpn/Avo, redrawn in the sheet's own tiles by `tools/label_art.py` from `locales/<lang>/fonts/label_art.json` (the forecast's LV and HP are full-width Latin in the vanilla font already). The castle town's six buttons (`ShopLabels.2bpp`, `CastleTownButton.csv`) are **done** the same way, as Repair, Pawnshop, Depot, Arena, Augury and Shop, each centred on its button with tiles from the sheet's free rows; `aCastleTownFacilityButtonColumn` moves two of the missing-facility blanks a column right so they still cover the wider labels. The sheet's 買う/売る/占い屋 row is untouched: no layout CSV places it, and what draws it (if anything) is not found yet; the shops' Buy/Sell options are menu strings. Still to check: the epilogue ratings.
    9. `WorldMap` (`gcWorldMapTiles`, `gcWorldMapTilemap`, `gcWorldMapTileset`): `WorldMap.scene.json` packs the bare map, the city dots and the names as three pictures; `locales/<lang>/gfx/scenes/worldmap/WorldMapLabels.png` replaces the names, packed afresh into bank `$71` (the bare map with the cities needs 427 of 768 tiles, so about 340 are left for the names; the vanilla names take about 190)
- **Proved when:** each localized source builds and is shown in Mesen, with no change to vanilla `gfx/` files.

#### Compressed sheet and tilemap overrides (done 2026-11-29)

`build.py`'s `generate_overlay` handles two more kinds of `gfx/` source under `locales/<lang>/`:

- **A compressed sheet**: a `gfx/build/<dir>/NAME.[24]bpp.png` that `<dir>`'s `.streams` manifest names. It is converted and compressed afresh, and the stream moves to bank `$71`: an edited sheet rarely compresses to its old size, and every bank region is full to its end (`$DD`'s ends at `$DD6655` exactly). The language's `gfx/build/localized/Localized.streams` is the committed, empty `jpn` one plus a line per moved sheet; `stream_layout.py` lays it out (it now maps banks `$40-$7D` to their ExHiROM file offsets) and `build.asm` includes the result at `$71:0000` for every language but jpn. The region is the lower halves of banks `$71` and `$72` ("bank `$71`" below means both): a stream that reaches `$xx8000` is read on from the next bank's `$0000`, so `stream_layout.py` splits it there. That rule was tested on 2026-11-29: laid out straight through `$71:8000`, the caption that crossed it came out garbled in Mesen; split, it reads. The save menu's face moved from bank `$72` to `$73` to make room. The region's own `Layout.asm` is copied with the moved stream's label taken off, so its vanilla bytes stay where they were, unread, and nothing after them moves (raw pointers).
- **A grid tilemap**: a layout CSV that a `.scene.json` names as a `grid` layer, built to its `.bin` as `scene_pack.py` builds it; a compressed one moves to bank `$71` like a sheet.
- **A scene picture**: a PNG a `.scene.json` names as a `png` layer, packed afresh (see "Title intro captions").

The genealogy wheel's title uses both: the sheet with the plaque redrawn, and the two wheel tilemaps with tiles `$100-$103` (blank, unreferenced) where the plain parchment `$119`/`$129` stood, so the text has 72 px instead of 56.

#### Title intro captions (done 2026-11-29)

The intro's thirteen captions are 256×16 strips of BG1 under the scenes, one sheet and one compressed 32×2 tilemap each; `aTitleLoadList` copies a caption's tiles to VRAM word `$7800` with the jpn sheet's exact size, and `aTitleCaptionScrolls` centres the jpn text, drawn from the strip's left edge. The English lines (`locales/eng/text/IntroCaptions.txt`) are wider than any jpn caption's tiles, so:

- `tools/intro_captions.py render eng` draws them in EB Garamond 14 px (16 px makes three lines too wide), centred, anti-aliased onto the grey ramp the screen holds (CGRAM 0-15: index 15 is 25/31 grey, index 1 black).
- `build.py` (generate_overlay, section 4) packs any scene picture a language overrides, that is a PNG a `.scene.json` names as a `png` layer, with `scene_pack.pack_scene(..., layer_pngs, fresh=True)`: the manifest's own writable sheets start empty, so only the new art's tiles count against `max_tiles` (64 here, `$7800-$7BFF`). Its compressed outputs, sheets and tilemaps alike, move to bank `$71` as compressed sheet overrides do. The epilogue rankings and warning screens can use the same path.
- In localized builds every caption scrolls 0 and the load list copies `TITLE_CAPTION_TILES_BYTES` (`$0800`, the whole budget) for each sheet (`include/Localization.h`).

Checked in Mesen headless (`tools/mesen_title.py`): all thirteen, centred, no stray tiles.

The lines (draft C3, 2026-11-30) are loose iambic tetrameter, one caption each; the source, a faithful translation, the earlier drafts and the reasons for each line are in `locales/eng/translation/opening_crawl.md`.

| | Japanese | English |
|---|---|---|
| 1 | 記憶の彼方の時代 | An age beyond all memory: |
| 2 | 魔王の闇が世を満たし | The Demon King’s dark filled the world, |
| 3 | 世界は悪夢の中にあった | And all the world in nightmare lay. |
| 4 | 果てしない嘆きの日々 | Days of mourning without end. |
| 5 | むなしく見上げる天は暗い | They looked to heaven and found it dark. |
| 6 | 十二の神、天より来たり | Then down from heaven twelve gods came, |
| 7 | 邪悪な闇に立ち向かい | Arrayed against the wicked dark, |
| 8 | 光を呼び、魔を焼きつくし | Called forth the light, burned demons out — |
| 9 | 失われし希望が | And hope that had so long been lost |
| 10 | 再びこの世によみがえった | Awoke again throughout the world. |
| 11 | そして今、 | And now, |
| 12 | 無数の昼と夜がめぐり | As countless days and nights wheel round, |
| 13 | 全ては伝説の中へ | All passes into legend. |

魔王 is "the Demon King" (Loptous, not named here), echoed by 魔 as "demons" in line 8, and 十二の神 "twelve gods", kept apart from 聖戦士: the glossary should agree.

#### Ranking screen (done 2026-11-29)

Only BG2's layout (`EpilogueRankingBG2.csv`, drawn on BG3 in 2bpp) has Japanese: the five labels 攻略評価, 経験評価, 生存評価, 戦闘評価 and 総合評価, four 12 px kanji in two columns of 48 px. `rsDrawRankingScreenRankings` writes each grade (a letter two tiles square whose left tile holds the dash) into fixed cells beside them. "Experience" is 72 px in the condensed label face, so the English screen has one centred column, Tactics, Experience, Survival, Combat and, after a blank row, Overall, each right-aligned before the blank spacer at column 19 with its grade at columns 20-21:

- the grade cells are `RANKING_GRADE_*` in `include/Localization.h` (jpn's reproduce the original addresses);
- `tools/label_art.py` draws the labels into the sheet's blank tiles `$A0-$FF` (`gcRankingScreenTiles`, recompressed into bank `$71`) and writes the CSV; it learned right-aligned runs (`right`) and fixed `cells` for the spacer and grade placeholders;
- `build.py` now moves a compressed grid tilemap to bank `$71` too (`acEpilogueRankingBG2Tilemap`).

PLAYER RANK, TIME, CLEAR, the digits and the password letters were already Latin. Checked in Mesen headless with `tools/mesen_rankings.py`, which starts the epilogue from a Prologue savestate: jpn and eng give the same grades and play time.

#### Chapter title cards (done 2026-11-29)

Vanilla draws one line of three tile rows per chapter: `rsLoadChapterIntroGraphics` loads a 512-tile sheet holding all twelve titles (`g4bppcChapterIntroBG1Tiles`, VRAM word `$0000`), and the chapter's routine in `aChapterIntroTitleDMATable` copies its rows of `acChapterIntroBannerTilemaps` to BG1 rows 12-14. The English cards have two lines, as Project Naga and Lil' Nordion do: a label ("Prologue", "Chapter One" … "Chapter Ten", "Final Chapter"; numbers spelled out, as 第五章 uses kanji numerals) in spaced Cinzel capitals over the title in EB Garamond, BG1 rows 11-16. The art is ours, drawn by `tools/chapter_titles.py` from `locales/eng/text/ChapterTitles.txt` in the vanilla banner style (palette 4: white-to-grey letters lit from the top left, black outline); neither patch's art is used.

Twelve such cards take about 1,200 tiles, more than BG1 can address beside the vanilla sheet, so each card has its own (92–131 tiles), uncompressed in bank `$70`. On this screen BG1 tiles 512-1023 (VRAM words `$2000-$3FFF`) are free: BG2's tiles (the revive screen's) start at word `$4000`. So the card's tiles load there and the vanilla sheet still loads below, keeping the screen's fill tile `$53` blank. The engine side ([chapter_title_cards.asm](../engine/localization/chapter_title_cards.asm)) is three same-size hooks in [chapter_intro.asm](../engine/worldmap/chapter_intro.asm): the `jsr` through the title table becomes `jsl rlLoadChapterTitleCard` (two `rlDMAByPointer` calls: tiles, then the 6×32 tilemap); the BG1HOFS HDMA's init calls `rlFillChapterTitleCardHOFSTable` (one entry per scanline of the card, the vanilla slide offsets once per line); and `rsSlideChapterIntroTitle`'s table end is `CHAPTER_INTRO_HOFS_TABLE_END` (`$4B` in jpn, `$93`). The table grows from `$4E` to `$96` bytes, to `$7F8424`, over scratch values of the unit window, status screen and options menu that each set on entry. Checked in Mesen headless: all twelve cards, and both lines slide in and meet as the Japanese title does.

The titles are iambic tetrameter, with a first-foot inversion where the name begins on a stress:

| | Japanese | English |
|---|---|---|
| Prologue | 聖騎士誕生 | Behold, a Holy Knight Is Born |
| 1 | 精霊の森の少女 | The Maiden of the Spirit Wood |
| 2 | アグストリアの動乱 | Upheaval in Agustria |
| 3 | 獅子王エルトシャン | Eldigan, Lion-Hearted King |
| 4 | 空に舞う | To Dance Upon the Open Sky |
| 5 | 運命の扉 | The Door of Fate Is Opened Wide |
| 6 | 光をつぐもの | Those Born to Carry On the Light |
| 7 | 砂漠を越えて | Across the Desert, Ever On |
| 8 | トラキアの竜騎士 | The Dragon Knights of Thracia Ride |
| 9 | 誰がために | For Whom Now Tolls the Battle Bell |
| 10 | 光と闇と | Of Light, and Dark, and All Between |
| Final | 最後の聖戦 | The Last of All the Holy Wars |

What the titles commit the script and glossary to:

- 聖騎士 is the rank "Holy Knight" (Ch. 1: グランベルの聖騎士シグルド), kept apart from 聖戦士, the twelve legendary warriors.
- 精霊の森 is a place name in the dialogue (精霊の森と呼ばれる深い森): call it "the Spirit Wood" there too.
- The Prologue's closing narration (こうして運命の扉は開かれた, `ChapterPrologue/WorldMap6.txt`) should read "And so the door of fate was opened", which is the title's echo (Claude repeats it in Ch. 4, `SigurdClaudTalk.txt`).
- Names follow the official English forms where they exist, as the disassembly's labels do (Eldigan, not the romanized Eltshan; decided 2026-11-29); romanizations go in the glossary as notes.
- The names must keep the meter: Thracia as two syllables (THRAY-sha), Agustria with the stress on GUS, and "Holy War" for 聖戦 to match the game's title.
- Line 9 deliberately makes the allusion explicit: 誰がために cuts off 誰がために鐘は鳴る, the Japanese title of *For Whom the Bell Tolls*.

### Phase 5 — Sorting and layout

- **Deliverables:**
  - **Item sort.** **Done (2026-11-29).** `rsItemWindowGetNameSortScores` scores by `aItemWindowNameSortScores`, one byte per effective item ID (the `ItemData.csv` rows, broken weapons included), lower first; the jpn values follow the kana order. The table is now `data/item/ItemNameSortScores.asm` (byte-identical, each byte commented with its item), and `build.py` generates a language's copy from its `ItemNames.asm`: alphabetical rank of the displayed name, case-insensitive, equal names sharing a value. Checked in Mesen (`item_list_name`). The depot has no name sort.
  - **Layout.** Fix English label alignment (level-up stat columns and the like) in the authored tilemaps under `locales/eng/gfx/`.
  - **Word order.** **Pop-ups done (2026-11-29).** The fixed strings that attach to a name or number drawn before them (Japanese strings starting with a particle or with ゴールド) are the map pop-ups (gold, seize, item), the map battle results (item obtained, weapon broke, gold obtained, gold stolen), the revive prompt, the inventory-full lines and the castle info line's turns left. Name-first English reads fine for seize, items and the broken weapon ("<item> received!", "<item> broke!"); gold now reads "<n> gold obtained!" / "<n> gold stolen!" (the pop-up sizes its window from the digit count and draws the digits first, so the number stays first). The revive prompt reads "Revive <name>": `rlVWFDrawReviveConfirmName` draws the verb (`strReviveMenuReviveVerbText`, a constant the jpn build defines but doesn't use) and the name after it, and `rlVWFDrawRevivePrompt` draws nothing (a "?" after the name would sit 1-7 px off by tile alignment; the Yes/No below makes it a question). Still to check: the castle info line, "<condition> Left <n>" (not seen: the Prologue courtyard is empty). Shops and battle messages are dialogue-engine text with name codes, part of the script translation.
- **Proved when:** the item window and convoy sort A–Z and the level-up, shop and popup screens line up.

### Phase 6 — Tests and emulator checks

- **Deliverables:**
  - `python3 build.py test`: `jpn` byte-identical plus the existing self-tests; `--lang eng` builds cleanly, checksums verify, the dialogue width check and the menu field check pass.
  - One batched Mesen checklist: boot, save and reload, title and intro captions, Prologue opening and map dialogue, map menus and item sort, status/unit/item/skill/data windows, battle forecast, battle scene and level-up, castle shops/arena/augury, world map, epilogue and rankings.

---

## 5. Pitfalls

1. **Bank `$00` and the header.** The CPU fetches vectors from file `$40FFE0` and runs their targets from `$408000–$40FFFF`. `rlReset` reads `$00:FFFC` and hangs if it doesn't hold `rlReset`'s address. Phase 1's copy handles all three; any later change to bank `$80`'s upper half must be copied again (make the copy part of the build, not a one-off).
2. **SRAM bank.** `$30:6000` is not SRAM on ExHiROM. Moving `aSRAM` to `$B0:6000` must also cover anything that addresses SRAM by raw address.
3. **Compressed streams.** `rlDecompressor` reads a stream in 32 KB halves: when a stream reaches the end of a half it carries on in the same half of the next bank. `stream_layout.py` already splits streams that way, and banks `$40–$7D` behave like `$C0–$FD`. Never let a region end at `$7D`/`$7E`.
4. **Bank `$83` offsets.** `aMainDataOffsets` holds 16-bit offsets into bank `$83`. Longer English names may not fit there; moving them means changing every reader to a 24-bit pointer.
5. **Menu VRAM.** BG3's character area holds the menu font, labels and icons, and dialogue slots use VRAM too. Phase 3b can't start until each screen's free tiles are known.
6. **Attribution and license.** Settle Lil' Nordion's license before any of its assets are committed; record attribution in `locales/eng/README.md` and `README.md`.
