# Menu text in English: design note (Phase 3b)

The design note that [LOCALIZATION_PLAN.md](LOCALIZATION_PLAN.md) Phase 3b asks for before any code: how the game draws menu text now, how much BG3 tile space each menu screen has, how much English needs, and the design that follows. Measured on the `jpn` build with `tools/mesen_screens.py` (2026-11-27).

## Summary

- English menu text has to be rendered into tiles (proportional, Ark Pixel 12 px with an outline, two tile rows high). Unlike the Japanese, whose characters share one tile per glyph, every English string needs its own tiles: about **3 tiles per Japanese character it replaces** (2 rows × ~1.5× the width).
- The English build can give English text the **277 menu-font tiles only kana and kanji use**, the same on every screen. No other BG3 tile is free: every screen's BG3 tiles hold data.
- With all text rendered, the map menus, unit list, unit command menu and castle screen fit. The item list (1.3×), status screen (1.4×), data window (1.6×), options (2.1×) and skill window (2.7×) do not.
- So menu text splits three ways. **Fixed text always shown** (labels, option names, the skill list) goes into each screen's window artwork, as the existing English labels ("NAME", "Item List", "Fighting Skill") already are. **Fixed text shown one at a time** (help lines, option values, descriptions) and **variable text** (names, classes, items, factions) are rendered and placed in tiles reserved per field.
- The engine change is concentrated: about 360 call sites in 26 files go through `rlDrawMenuTextLine`, `rlDrawMapMenuTextLine` and `rlGetMenuFontTilesForChar`.
- The field table is done ([MENU_FIELDS.md](MENU_FIELDS.md)): 263 fields, all resolved. Next: `tools/menu_vwf.py` and a prototype on the unit list, which fits with variable text only.

## How menu text is drawn now

Strings are Shift-JIS (`include/MenuText.h`), two bytes a character, ending `$00 $00`. [rlDrawMenuTextLine](../engine/menus/menu_text.asm) and `rlGetMenuFontTilesForChar` look each character up: the lead byte (`$81`-`$83`) picks a base word in `aMenuFontBankOffsets`, and the trail byte indexes a table that interleaves eight top-tile words with eight bottom-tile words (`aMenuFontBottomTiles` is the bottom half of the first group). Lead bytes `$84` and up go through `aMenuFontKanjiOverrides` (15 kanji). Each character becomes two tilemap entries, one above the other, with `aCurrentTilemapInfo` (palette and tile base) added. Nothing is uploaded: the glyphs are already in VRAM.

The glyphs are the menu font, `gcHiraganaFont` (`gfx/build/C00A2B/`, 384 tiles of 8×8, 2bpp), loaded to the start of BG3's tiles. Kana are 8×8 (bottom tile), with a shared blank or dakuten tile above; digits and the font's own Latin capitals are 8×16. Characters share tiles: one あ tile serves every あ on screen.

Text drawers by file (references to the lookup tables or calls of the three routines): `status_screen.asm` 61, `options_menu.asm` 29, `skill_window.asm` 23, `data_window.asm` 22, `castle/lists.asm` 22, `courtyard.asm` 12, `item_window.asm` 11, `unit_window.asm` 10, `revive_screen.asm` 10, `map_menu.asm` 10, `inventory_full.asm` 10, `arena.asm` 9, `battle_forecast.asm` 8, `unit_menu.asm` 6, and 1-3 each in `main_map_menu.asm`, `item_list.asm`, `windows.asm`, `minimap.asm`, `phase_banner.asm`, `shop.asm`, `battle_scene/hud.asm`, `popups.asm`, `depot.asm`, `castle_screen.asm`, `augury.asm` (and 87 in the debug menu). The battle scene also loads the font for names (`rsBattleSceneLoadNameFont`), as do the map battle quotes.

## BG3 tile space per screen

`rlSetLayerPositionsAndSizes` sets each screen's BG3 tile base and tilemap. BG3 is 2bpp, so its 1,024 tile numbers cover `$2000` words from the base; a tilemap inside that range cuts it short.

| Screen | BG3 tiles | BG3 tilemap | Usable tiles |
|---|---|---|---|
| map (and its menus, unit window, unit command menu), status screen, castle screen, castle shops/depot/augury/class change/arena | `$4000` | `$5800` (castle facilities: `$3800`) | 768 |
| item window, skill window, data window, options, revive screen | `$0000` | `$1800`-`$2800` | 768-1,024 |

On every captured screen the menu font is at the start of BG3's tiles, and every usable tile holds data (731-1,018 of them; the rest are a few blank runs under 16 tiles). Of the font's 384 tiles:

- **277** are reached only by kana and kanji through the lookup: free in English.
- **85** are reached by digits, Latin capitals, `！％（）＋／＼` and arrows: kept. Number and gauge drawers use the digits directly (`rlDrawMenuTextNumber`: digit n at `wR5 + n`, its lower half `$10` on). The 52 capital tiles may be freeable later if nothing draws them directly.
- **22** are not reached by text (tiles 78-79, 94-95, 222, 247, 255, 262-281 in part, 367, 383): other drawers' tiles, kept.

Two of the free tiles are fill tiles on some screens (tile 0 on the map, tile 206 in the unit list): the clear tile a window is filled with. Those stay blank.

## Demand

Measured from the BG3 tilemap of each screen: the cells showing a kana or kanji tile on the visible page (a 32×28 area; the status screen and options have two pages), fill tiles left out. English needs about three tiles per such cell.

| Screen | Japanese text cells | English tiles needed | Free | |
|---|---|---|---|---|
| map, idle (terrain and unit windows) | 12 | 36 | 276 | fits |
| main map menu | 44 | 132 | 276 | fits |
| unit command menu | 12 | 36 | 277 | fits |
| unit list | 76 | 228 | 276 | fits |
| castle screen | 11 | 33 | 277 | fits |
| item list | 121 | 363 | 275 | 1.3× over |
| status screen | 128 (page 1), 91 (page 2) | 384 | 277 | 1.4× over |
| data window | 148 | 444 | 276 | 1.6× over |
| options | 188, 191 | 573 | 277 | 2.1× over |
| skill window | 250 | 750 | 276 | 2.7× over |

Not captured yet: shops, arena, battle forecast, castle lists, inventory full, revive screen, battle scene names (`mesen_screens.py` needs their button sequences).

The 1.5× width factor is an estimate from names (シグルド 32 px → "Sigurd" ~39 px; はがねの剣 40 px → "Steel Sword" ~66 px); the real factor comes with the translation.

## Design

**Three kinds of menu text.**

1. *Fixed and always shown* in a fixed place: column headings, option names, stat names, the skill window's list of skills and types, the data window's headings. These go into the screen's window artwork: BG1/BG2, 4bpp, with room to spare, authored as the screen's `gfx/ui/layouts/*.scene.json` like the existing English labels ("NAME", "CLASS", "Item List", "Config", "Fighting Skill", "Possession Item"). That is a Phase 4 task per screen, and it takes the options, skill and data windows and most of the status screen's labels off BG3.
2. *Fixed but chosen at run time*: help lines, option values (リアル/マップ, ON/OFF), skill and item descriptions. Rendered at build time; one field slot each, sized for its longest value.
3. *Variable*: character, class, item, faction, castle and terrain names, and strings with names inserted. Rendered at build time from `text/menutext/*Names.asm` (every name is known in advance), placed in field slots.

**Field slots, not a general allocator.** A string is always drawn at a known place (a menu row, a window field), so tiles can be reserved per field: a table, generated at build time, gives each screen's fields their tile ranges within the 277, sized as columns × 2 rows for the field's longest string. Drawing a string into a field uploads its tiles into that field's range and writes the tilemap entries; redrawing the field (a list scrolling, a window refreshing) reuses the range. Nothing is ever freed, so nothing can leak or fragment, and the build can prove a screen fits by adding up its fields.

**String data.** In the English build a string in `text/menutext/` compiles (new `tools/menu_vwf.py`) to a small descriptor: width in tiles and a long pointer to its rendered tiles in banks `$41-$4F`. The name tables in bank `$83` (reached through `aMainDataOffsets`'s 16-bit offsets) hold descriptors, smaller than the Shift-JIS text, so bank `$83` has room.

**Engine change**, under `LANG != "jpn"`: `rlDrawMenuTextLine`, `rlDrawMapMenuTextLine` and `rlGetMenuFontTilesForChar` take a descriptor and a field instead of a Shift-JIS string; they queue the tile upload (2bpp, 16 bytes a tile) and write `width` × 2 tilemap entries. A full unit list page is about 228 tiles, 3.6 KB: spread over a few frames through the existing DMA queue (each VBlank has room for about `$0C00` bytes besides the rest). Each call site passes its field: about 360 sites, most of them in per-screen routines that draw a fixed set of fields.

**Other users of the font**: the battle scene's names and the map battle quotes load the same font; they get their own fields.

## The field table

[MENU_FIELDS.md](MENU_FIELDS.md), generated by `tools/menu_fields.py` from the code: all 263 calls of the menu text drawers outside the debug menu (266 calls, less 3 inside the drawers' own wrappers), each with its file, routine, position, string and width. Every one is resolved:

| Kind | Fields | What they are |
|---|---|---|
| fixed | 160 | one fixed string at its place; 42 of them at a computed place (list rows, loops) |
| chosen | 50 | one of several fixed strings: option values and help, condition names, skill names and descriptions, unit menu options, map battle messages |
| variable | 53 | names from `text/menutext/`: characters (19), items (17), classes, factions, castles, terrain, item descriptions |

What it shows:

- **Descriptions dominate.** Item descriptions are up to 32 Japanese characters, skill descriptions 29, option help similar: about 90 English tiles each. Each screen shows one at a time in one box (the status screen's item, weapon and skill descriptions share theirs), so each box is one slot.
- **Names are short:** the longest character, item, faction and castle names are 7 Japanese characters, classes 8, terrain 6 (about 22-24 English tiles a field).
- **The status screen is still over.** Page 1 with its labels in artwork: name 22, class 24, up to eight item rows 8 × 22, one description 96: about 318 tiles against 277. Ways to close it, cheapest first: free the font's 52 capital tiles if nothing draws them directly (329 tiles), share tiles between identical strings (an item held twice), or give the description box tiles of its own outside the font area.
- Writing the tool turned up four more pieces of source that broke when anything moved: `aItemShopOptionsText` was Shift-JIS left as raw bytes (Phase 0 missed it), and `aSkillNameTextPointers` (18 skill names) and `aEpilogueCharacterSceneDialogue` (39 epilogue scripts) were tables of raw long pointers. All three are labels now, byte-identical.

## Prototype: the unit list (2026-11-27)

Working in the `eng` build, checked in Mesen: the unit list shows its names and classes in proportional English (placeholder names from the table labels), drawn into freed font tiles, with levels, HP and the window art unchanged.

- `tools/menu_vwf.py` renders `locales/eng/text/menutext/<Table>.asm` (same labels as the vanilla tables) with Ark Pixel 12 px and the outline into strips, and writes the table with a 7-byte descriptor per label: `$FF`, width in tiles, a long pointer to the strip, `$00 $00`. Strips go in banks `$41-$4F`, none crossing a bank; `build.py` runs it when a language has menu tables.
- `rlDrawMenuTextLine` and `rlGetMenuTextStringLength` (under `LANG != "jpn"`) hand a descriptor to `engine/localization/vwf_menu_text.asm` (bank `$40`) and draw Shift-JIS as before, so untranslated strings still work. `rlDrawVWFMenuTextLine` takes 2W tiles from the open slot group, writes W top entries over W bottom ones, and queues the strip through `rlDMAByPointer`, waiting for VBlank when the 28-entry DMA queue is nearly full and the screen is on.
- **Slot groups** (`include/Localization.h`): a run of freed tiles and two words of RAM (`wVWFNextTile`, `wVWFTileEnd`, in two words nothing used). The routine that draws a set of strings opens its group and closes it before returning: `rlUnitWindowDrawUnitNames` takes tiles 96-204 for names, `rsUnitWindowDrawPage0` tiles 1-77 for classes. With no group open a descriptor draws nothing, so a screen without groups shows its English strings blank rather than overwriting tiles (the status screen and the map's unit window, for now).

Learned from it:

- **The unit list draws all its rows at once** (up to 24 names into a 64-row tilemap that HDMA scrolls), and classes for every row. At about 10 tiles per name, 24 names need 240 tiles, more than the names group's 109. The Prologue's four units fit; a full army doesn't. The unit list needs either groups sized for 24 rows (most of the 277), names drawn only for the visible rows, or a narrower budget per name. The same holds for any list drawn whole.
- Fills and data that run across a bank make 64tass warn; the strips start each bank with a new origin, and the ExHiROM fills go a bank at a time.

## Open questions

- The unit list's 24 rows (above).

- Settle the status screen's last 40 tiles (above).
- Whether the 52 capital tiles and some of the 22 unreached tiles are drawn directly anywhere; each one freed is one more tile.
- Map dialogue boxes put their text tiles at VRAM `$4000`/`$4800`, over the menu font: check how menus get the font back after a dialogue (`rlLoadMenuFontGraphics`) and do the same for field tiles.
- The screens not captured yet (above).

## Plan

1. The field table: done ([MENU_FIELDS.md](MENU_FIELDS.md)); still to do, captures of the remaining screens with `tools/mesen_screens.py`.
2. `tools/menu_vwf.py`: done (the renderer and descriptor compiler); the field-width checks are still to add.
3. The drawer and slot groups: done and proved on the unit list (Prologue); next, the unit list's full 24 rows, then the map menus, the map's unit window and the castle screens.
4. The kind-1 text into window artwork for the item, status, data, options and skill windows (with Phase 4), then their kind-2 and kind-3 fields.
