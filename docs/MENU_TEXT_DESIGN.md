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
- **Slot groups** (`include/Localization.h`): a range of tiles (`wVWFNextTile` up to `wVWFTileEnd`, two RAM words nothing used) that the code drawing a string opens just before and closes after. (The first prototype opened one group per routine; the unit list now opens one fixed slot per line, below.) With no group open a descriptor draws nothing, so a screen without slots shows its English strings blank rather than overwriting tiles: the status screen and the map's unit and terrain windows, for now.

Learned from it:

- **The unit list draws all its rows at once** (up to 24 names into a 64-row tilemap that HDMA scrolls), and every row's page column. All 24 rows would need about 670 tiles. So the English build draws only the rows that can be seen (below).
- Fills and data that run across a bank make 64tass warn; the strips start each bank with a new origin, and the ExHiROM fills go a bank at a time.

## The unit list, all rows (2026-11-27)

- **Only the drawn rows get text.** The rows from the visible top (`wUnitWindowScrollPixels` / 16) to ten below it: the ten in view and the next, so a row is drawn before it scrolls in. A line's text goes in slot line mod 11. A line scroll moves 8 pixels a frame: going down, the top changes once the row leaving is out of view; going up, on the first frame, and the row coming in takes the slot of the hidden row below; a jump (page, first, last) draws everything again. `rlVWFUnitListUpkeep` draws names and the current page again whenever the top changes or a string couldn't be queued.
- **Slots** (`tools/vwf_slots.py` → `engine/localization/vwf_slots.asm`): 11 name slots of 6 tiles and 11 page-column slots of 8, packed into this screen's free tiles: the font's kana and kanji tiles, unused capitals (`Ｄ`–`Ｚ`—`Ａ`/`Ｂ`/`Ｃ` are preserved for the weapon-rank page via `aUnitWindowWeaponRankTiles`), and the label sheet's tiles the unit list never shows (138: label tiles 384-767 less every tile its ROM tilemaps and code use). 459 tiles, 151 left over.
- **Widths.** Names get the 6 columns the layout gives them (48 px). The page column gets 8 tiles (64 px): the class column has 9 (columns 10-18) and the weapon column 8, but 11 rows of 6 + 9 don't pack (at most 9 name slots fit beside 11 page slots; checked exactly), so classes are held to 8 (decided 2026-11-27). A string wider than its slot isn't drawn; `tools/menu_vwf.py` lists them (`too_wide.txt`, 164 of the placeholders, among them one real name, "Scathach", 7 tiles).
- **No waiting in the drawer, byte budget, and 22-slot cache.** Menu screens run their game state routines inside the VBlank handler (`rsRunMenuScreenVBlank`), so the drawer can't wait for VBlank. Instead, `rlDrawVWFMenuTextLine` checks both the 28-entry queue limit and a `VWF_VBLANK_DMA_BUDGET` (`$0480` bytes in `aDMAArray` when `wVWFSlotCacheIndex != 0`) *before* advancing `wVWFNextTile` or writing tilemap entries, deferring overflow to the next frame (`wVWFDrawFailed`). A 22-slot cache (`aVWFUnitListSlotCache` at `$7F8444`, indexed by `wVWFSlotCacheIndex - 1` so `0` is safely inactive from cold boot) skips DMA uploads when a slot already holds the same descriptor, so multi-row redraws converge monotonically without overflowing VBlank.

## The map screen (2026-11-27)

- **Slots** (`tools/vwf_slots.py` → `engine/localization/vwf_slots.asm`): `Map` allocates strictly from the 276 kana/kanji-only font tiles (`0..383`, `free_capitals=False`, `use_labels=False`), leaving 152 tiles free:
  - `aVWFMapUnitWindowSlot` (7 tiles): map unit window (`windows.asm`).
  - `aVWFMapTerrainWindowSlot` (7 tiles): map terrain / castle window (`windows.asm`).
  - `aVWFMapForecastNameSlot`, `aVWFMapForecastClassSlot`, `aVWFMapForecastItemSlot` (8 tiles each): battle forecast (`battle_forecast.asm`).
  - `aVWFMapBattleNameSlots` (2 slots of 8 tiles): map battle HUD (`map_battle_hud.asm`, types 3 and 4).
  - `aVWFMapOverlaySlot` (8 tiles): shared by the minimap warp castle (`minimap.asm`) and seize/item popups (`popups.asm`). The phase banner no longer uses it: its army name is drawn as full-width capitals in the vanilla menu font, the face of the PHASE beside it (`engine/localization/phase_banner_names.asm`; `build.py` writes `text/menutext/FactionBannerNames.asm` from the language's `FactionNames.asm`, so faction names there must be letters and spaces).
- **`MapItemList` (`item_list.asm`, `inventory_full.asm`, `procItemDescriptionBox`):** Mutually exclusive with the idle map windows and overlays, using the same 276 font-only tiles (176 used, 100 left over):
  - `aVWFMapItemListSlots` (7 slots of 8 tiles): up to 7 unit/convoy/inventory-full item rows.
  - `aVWFMapItemDescRowSlots` (4 slots of 8 tiles): up to 4 wrapped 8-tile description rows drawn by `rlVWFDrawMapItemDescription` (row 0 is shared with `inventory_full.asm`'s received-item box).
- **Hooks must not grow the code.** The first version of these hooks added bytes to the unit window's code in bank `$8B`, whose block ends at `$8B/E03C` with no free space after it: the hooks pushed its end over the next pinned block, 64tass said nothing, and the game later ran the overwritten code (a BRK in an event's BG3 scroll, found in Mesen). Every hook in the vanilla code now replaces instructions of the same size: a `jsl` to a routine in bank `$40` for a `jsl`, or a `jml` for four bytes at a routine's start, which bank `$40` executes and jumps back after. The `eng` build's vanilla code is now at the same addresses as `jpn`'s (only the name tables in bank `$83`, the kerning data in bank `$91` and the stubbed dialogue in bank `$B1` move, all shrinking).
- Checked in Mesen (`tools/mesen_screens.py`, with a WRAM poke to scroll the four-unit Prologue list): names and classes on page 1, names on page 2 (its weapons are Japanese: the item names aren't translated), and after a one-row scroll and back, the rows drawn again in their slots.

## The status screen (2026-11-27)

- **Tracking `rlDrawBG3TileRun`.** `rlDrawBG3TileRun` (`menu_text.asm`) draws `wR0` tiles starting at raw BG3 tile `wR2` (`wR2 + k` above `wR2 + $10 + k`), whose `< $2000` tile numbers were previously skipped by `tools/vwf_slots.py`. Teaching `screen_tiles` to scan `rlDrawBG3TileRun` calls protects `"LV"`, `"HP"`, `"Parameter"`, `"Possession Item"`, `"Personal Data"`, `"Weapon Level"`, `"Fighting Skill"`, `"~"`, and the unit list's sort labels.
- **Solved budget (526 free tiles, 206 left over).** Including unused `g2bppMenuLabels` tiles (`384..767`, `use_labels=True`, `free_capitals=False`) solves the ~40-tile shortfall noted earlier without touching the font's capital tiles:
  - `aVWFStatusNameSlot`, `aVWFStatusClassSlot`, `aVWFStatusInventorySlots` (7 × 8), `aVWFStatusCommanderSlot`, `aVWFStatusLoverFactionSlot` (mutually exclusive lover/faction), `aVWFStatusTalkSlot`, `aVWFStatusConditionSlot`, `aVWFStatusDetailNameSlot` (mutually exclusive item/skill detail name), and `aVWFStatusDescSlot` (48 tiles, shared by item, weapon, and skill descriptions).

## Full-screen menu windows: Data, Skill, Revive (2026-11-27)

- **Forced-blank DMA flush guard.** Multi-row forced-blank screens (`DataWindow` after portraits/banners, `ReviveScreen` with up to 24 dead units) can queue more than 28 DMA entries in a single setup call; `rlDrawVWFMenuTextLine` now flushes `aDMAArray` via `rlProcessDMAStructArray` when `bBufferINIDISP & $80 != 0` and `wDMAArrayPosition >= $100 - 9 - 1`.
- **`DataWindow` (`data_window.asm`):** Reserves BG3 tiles `384..511` (VRAM `$0C00..$0FFF`) for the 16 px chapter title and allocates from font + `512..767` (524 free tiles, 136 left over) for 7 army/leader/relation rows, the chapter goal (16 tiles), and army-detail faction/castle/leader slots.
- **`SkillWindow` (`skill_window.asm`):** Allocates from font + `g2bppMenuLabels` (`384..767`, 627 free tiles, 263 left over) for the skill name (8 tiles), description (30 tiles), and 24 holder slots (6 tiles each).
- **`ReviveScreen` (`revive_screen.asm`):** Allocates from font + empty VRAM `384..767` (651 free tiles, 251 left over) for 24 dead-unit name slots (8 tiles each) and the confirmation name slot.

## Remaining screens: ItemWindow, OptionsMenu, CastleCourtyard, CastleFacility (2026-11-28)

- **Relocated shared slot cache (`include/Localization.h`):** `wVWFSlotCacheIndex` moved from `$7F8442` to `$7F456A` (inside an unused 4-byte gap in `aMapAction`, next to `wVWFTileEnd`) and the cache array moved from `$7F8444` to `aVWFSlotCache` (`$7FB180`, 26 entries × 4 bytes, shared by `UnitList` and `ItemWindow`) so `options_menu.asm`'s `aOptionsMenuDescriptionBuffer` (`$7F842E-$7F8547`) and `item_window.asm` (`$7F8467+`) cannot overwrite it. `rlVWFDrawUnitListName`/`Class`/`Weapon` also clear `wVWFSlotCacheIndex` after Shift-JIS fallbacks.
- **Fill-tile & `ignore` fixes in `tools/vwf_slots.py`:** `screen_tiles` now protects the BG3 fill tile passed to `rlUnitWindowFillBG3Buffer` (preserving `$02EF`/751 on `OptionsMenu`, `$00CE`/206 on `ItemWindow`, and `$010B`/267 on `DataWindow`/`ReviveScreen`) and respects `ignore` for `.word` tables in `wide` as well as `narrow`.
- **`ItemWindow` (`item_window.asm`):** Allocates from font + `g2bppMenuLabels` (`384..767`, 604 free tiles, 128 left over) for 13 visible/scrolling item slots (8 tiles) and owner slots (6 tiles) using the 26-slot `aVWFSlotCache` with `rlVWFItemWindowUpkeep` retry on VBlank DMA budget deferral, plus `aVWFItemInfoNameSlot` (8 tiles) and `aVWFItemInfoDescSlot` (48 tiles).
- **`OptionsMenu` (`options_menu.asm`):** Allocates from font + `g2bppMenuLabels` (`384..767`, 636 free tiles, 386 left over) for 9 option value slots (6 tiles), choice list (10 tiles), highlight overlay (6 tiles), choice caption (10 tiles), and 5×9 description box (45 tiles).
- **`CastleCourtyard` (`castle_screen.asm`, `courtyard.asm`):** Font-only (`extra_range=None`, 217 free tiles, 149 left over) for castle title (8 tiles), info-line name/castle (8 tiles), status condition (8 tiles), and unit command (10 tiles).
- **`CastleFacility` (`lists.asm`, `shop.asm`, `depot.asm`, `augury.asm`, `arena.asm`):** Allocates from font + unused `g2bppItemStatLabels` (`384..511`, reserving `>= 512` for keeper dialogue, 370 free tiles, 146 left over) for 8 list/augury rows (8 tiles each; slots 0–3 shared with `rsDrawArenaOpponent`) and the 6×8 item description box (`aVWFCastleDescSlot`, 48 tiles).

## Fixed menu strings and compact 4-byte descriptors (2026-11-28)

- **Compact 4-byte descriptors (`$F1..$FF`):** Valid Shift-JIS lead bytes in `include/MenuText.h` never exceed `$EA`. Descriptors now use `.byte $F0 | (bank - $40), W ; .word <>strip` (4 bytes total, `$F1..$FF` for banks `$41..$4F`, plus `$00` padding to match vanilla string byte lengths). Every `>= 2`-character string in `text/menutext/strings/` fits in its exact vanilla size with zero address shift anywhere in banks `$80-$8F`.
- **Fixed menu strings (`tools/menu_vwf.py` + `build.py`):** Translating any subset of `locales/<lang>/text/menutext/strings/<File>.asm` compiles those constants into exact-length `x"..."` descriptors (with strips in `VWFStrips.asm`, verified by `.cerror * != $...`) while leaving untranslated constants as vanilla Shift-JIS. Strings using only kept-font glyphs (`KEPT_SJIS`, e.g., `−` U+2212, digits, `／`) pass through as verbatim Shift-JIS at zero VWF tile cost. Multi-line descriptions (`strSkillDescription*`, `strOptionsMenu*Description`, `ItemDescriptions`) support explicit `|` breaks and automatic word wrapping.
- **`MapMenu` (`map_menu.asm rlDrawMenuOptions`):** Allocates 8 × 7-tile option slots (`aVWFMapMenuOptionSlots`, 184 free tiles, 72 left over) kept disjoint from `Map` unit/terrain windows and `CastleCourtyard` via `RESERVE_FROM` in `tools/vwf_slots.py`.
- **All 7 menu name tables (`locales/eng/text/menutext/*.asm`):** Completed all 730 entries across `CharacterNames` (364), `ClassNames` (71), `ItemNames` (111), `ItemDescriptions` (57), `FactionNames` (55), `CastleNames` (46), and `TerrainNames` (26), plus tightened all 164 placeholder `ClassNames`/`CharacterNames` widths so `too_wide.txt` has **0** entries across all 990 rendered menu strings.
- **All gameplay-visible fixed menu strings (`locales/eng/text/menutext/strings/*.asm`):** Completed all 18 gameplay string files (`Arena`, `CastleAugury`, `CastleCourtyard`, `CastleDepot`, `CastleLists`, `CastleShop`, `DataWindow`, `InventoryFull`, `ItemWindow`, `MainMapMenu`, `MapBattle`, `MapPopups`, `OptionsMenu`, `ReviveScreen`, `SkillWindow`, `StatusScreen`, `UnitMenu`, `UnitWindow`), using `@<col>` tab stops in `tools/menu_vwf.py` for horizontal option bars and small bank-`$40` VWF wrappers (`rlVWFDrawUnitListSkillsSort`, `rlVWFDrawCastleTurnsLeft`, `rlVWFDrawCastleOptionBar`, `rlVWFDrawArenaSubmenuBar`, `rlVWFDrawArenaBToQuit`, `rlVWFDrawRevivePrompt`, `rlVWFDrawReviveYesNo`, `rlVWFDrawMapSubmenuLine`, `rlVWFDrawInventoryFullPromptLine`, `rlVWFDrawMapOverlayLine`, `rlVWFDrawMapOverlayTwoLines`).
- **All 300 dialogue-engine name/system `.txt` files (`locales/eng/text/dialogue/`):** Translated `CharacterNames` (63), `ClassNames` (71), `ItemNames` (110), `CastleNames` (46), `BattleScene` (4 translatable), and `General` (6), moving `CharacterNames`/`ClassNames`/`ItemNames`/`CastleNames` to ExHiROM stubs (`DIALOGUE_KEEP_IN_PLACE = {'BattleScene'}` in `build.py`).
- **Remaining:** Phase 4–5 (baked-in UI/title/world-map/battle-scene graphics, alphabetical `ItemSortOrder.asm`, runtime word-order handling) and story dialogue.

## Kind-1 fixed labels on BG3 VWF slots: all five dense windows (2026-11-28)

With `g2bppMenuLabels` (`384..767`) and slot reuse for mutually exclusive detail panes, all five dense windows fit 100% of their kind-1 fixed English labels directly on BG3 VWF slots — keeping every label translator-editable in `locales/<lang>/text/menutext/strings/*.asm` without baking text into BG1/BG2 window artwork:

- **`OptionsMenu` (`options_menu.asm`):** Added `aVWFOptionsLabelSlots` (9 × 9 tiles, `224` tiles left over) and `rlVWFDrawOptionsLabel` for all 9 option labels (`Battle Anim` .. `Enemy AI`).
- **`DataWindow` (`data_window.asm`):** Detail view reuses `aVWFDataLeaderSlots[0..4]` (since pressing B always redraws `Leader`/`Status`), freeing room for `aVWFDataTurnLabelSlot`, `aVWFDataArmyLabelSlot`, `aVWFDataLeaderLabelSlot`, `aVWFDataRelationLabelSlot`, `aVWFDataUnitsLabelSlot`, and `aVWFDataDetailEmptySlot`. The goal box is one line, "Goal: <goal>" in each goal string, from column 3, with "Turn:" and the number below it; the Goal label is not drawn in localized builds (2026-12-01).
- **`ItemWindow` (`item_window.asm`):** Added `aVWFItemStatLabelSlots` (4 × 4 tiles, `96` tiles left over) for `Hit`, `Might`, `Range`, `Wt.`, and `rlVWFDrawItemNoItems`/`rlVWFDrawItemPressB` reusing `aVWFItemInfoDescSlot` when `wItemWindowItemCount == 0`.
- **`StatusScreen` (`status_screen.asm`):** Freed unused `gcHiraganaFont` capitals (`'ＡＢＣＥＧ'` kept for weapon ranks, `E`, `G`), excluded `ldx #$xxxx` menu-text coordinates from `wide` and COLDATA HDMA gradients, tightened name/commander/talk/condition slots to 6 tiles and `aVWFStatusDescSlot` to 40 tiles (5×8), and added 28 permanent label slots (`aVWFStatusLabelW6Slots`, `W5`, `W4`, `W3`: `576` free tiles, `76` left over) for `Attack`/`Hit`/`Range`/`Avoid`, `Str`..`Res`, `Leader`..`Status`, and `Sword`..`Dark` (with left rank letter moved to col `$16` in `eng` so `Sword`..`Staff` leave weapon icons uncovered). Mutually exclusive `Hit`/`Might`/`Range`/`Wt.` and `Personal Skill`/`Class Skill` reuse the tail of `aVWFStatusDescSlot`.
- **`SkillWindow` (`skill_window.asm`):** Freed all capitals (`free_capitals=True`, `679` free tiles, `83` left over), compiled `strSkillWindow*RowText` as 2-part `Name|Type` descriptors with deduplicated `Combat`/`General`/`Special` strips (`tools/menu_vwf.py`), and added `aVWFSkillListRowW{6,5,4,3}Slots`, `aVWFSkillListTypeSlots` (3 × 6), and `aVWFSkillNoHoldersSlot` (11 tiles).

## Open questions

- **Fixed menu strings in English.** The 452 constants in `text/menutext/strings/` (`strName = "..."`, emitted with `.text strName` inside engine code and records such as the unit menu options) have no English path: `tools/menu_vwf.py` handles only the name tables (`Label .text "..."`). They need one: for example, a language's strings file whose constants are the descriptor bytes, with the strips in `VWFStrips.asm`. Checked with 64tass: `.text` under `.enc "SJIS"` emits a bytes value unencoded (`bytes([$FF, 5]) .. bytes([$34, $12, $41])` gave `FF 05 34 12 41`), but an appended `bytes([0, 0])` came out empty, so the closing zeros need another form; the strip's address must also become bytes (a label's value). Until then they draw as Shift-JIS from the font, whose kana tiles the English strips may have overwritten (the unit list's "ーー" dashes show as garbage).
- **Untranslated tables.** Only `CharacterNames` and `ClassNames` have (placeholder) English; item names, item descriptions, factions, castles and terrain are Japanese.
- Whether the 52 capital tiles and some of the 22 unreached tiles are drawn directly anywhere; each one freed is one more tile.
- Map dialogue boxes put their text tiles at VRAM `$4000`/`$4800`, over the menu font: check how menus get the font back after a dialogue (`rlLoadMenuFontGraphics`) and do the same for field tiles.
- The screens not captured yet (above).

## Plan

1. The field table: done ([MENU_FIELDS.md](MENU_FIELDS.md)); still to do, captures of the remaining screens with `tools/mesen_screens.py`.
2. `tools/menu_vwf.py`: done (renderer, descriptor compiler, field-width report `too_wide.txt`; add a screen's fields to `FIELD_WIDTHS` when it gets slots).
3. The drawer and slots: done for all menu and castle screens (`UnitList`, `Map`, `MapItemList`, `StatusScreen`, `DataWindow`, `SkillWindow`, `ReviveScreen`, `ItemWindow`, `OptionsMenu`, `CastleCourtyard`, `CastleFacility`, plus `hud.asm`), with `tools/vwf_slots.py` and same-size hooks into bank `$40`.
4. The fixed strings' English path: done (`tools/menu_vwf.py` + `locales/<lang>/text/menutext/strings/*.asm` with compact 4-byte `$F1..$FF` descriptors).
5. Kind-1 fixed labels on BG3 VWF slots: done for all five dense windows (`OptionsMenu`, `DataWindow`, `ItemWindow`, `StatusScreen`, `SkillWindow`), replacing Phase 4 BG1/BG2 window-artwork edits for menu text.

## Two fonts: labels and text (2026-11-29)

The English menus use two faces, as the vanilla game used label art beside plain text. **Every fixed label** — window titles, column headings, field labels, sort labels — is set in Alagard (titles at full width, the rest in a condensed face kept as a pixel sheet, `tools/label_font.py`), in the vanilla label art's colours (1 edge above/left, 2 ink, 3 shadow below/right), so each label takes the palette of its tilemap entry as the art did. **Everything else** (names, values, descriptions, option names, menu commands) stays in the Ark Pixel menu font. `tools/menu_vwf.py` picks the face per string constant from `locales/<lang>/fonts/label_font.json`; both render into the same 2-row strips and slots.

The vanilla label art comes from code tile runs (`rlDrawBG3TileRun`) and from the unit window's page tilemaps. A localized build replaces them (`engine/localization/vwf_label_runs.asm`): code runs through a per-screen table (item, options, skill and status windows, the unit window's sort label), keyed by the run's first tile, with a column and a centring area per label; the unit window's page headers by a hook on their DMA, which copies the header rows, centres each label in its area with the art's attributes, and DMAs the result, the labels having been drawn once when the window opens. `tools/vwf_slots.py` (`REPLACED_LABEL_RUNS`) gives the replaced art's tiles to each screen's slots. Wording follows the space: Mt/Rng beside Hit/Wt., Swd/Lnc/Stf and Thdr/Lght beside the weapon ranks (the vanilla labels were single kanji), Side for the data window's relation column, Unit Skill/Class Skill.

## Narrow names and the dark style (2026-11-29)

Names sit in fields the Japanese filled with 7 kanji, often with the next field (owner, uses) in the very next tile, and in Ark 43 of the English item names passed 7 tiles. The name tables (`menu_font.json` `names.tables`) are set in a narrower face, `locales/<lang>/fonts/ark-pixel/narrow-names.png`: Ark's glyphs a column narrower where they were 5 or more wide (lowercase mostly 4 px, capitals 5), hand-fixed, in `tools/label_font.py`'s sheet format, read by `menu_vwf.read_narrow_face` in place of the BDF. "Steel Sword" went from 63 px to 55. `FIELD_RIGHT_EDGES` keeps item names at pixel 61 or less, so 2 px stay clear before the owner (item window) or uses column (status screen); the item window's detail draws the uses count a column further right (29-30) in localized builds, giving names its full 8-tile slot. Menu text was then drawn dark (colour 3) with a grey drop shadow (colour 1) (`style: shadow`); see "The three-tone style" below for what replaced it.

## The menu-8x16 tone sheet (2026-12-01)

`locales/<lang>/fonts/menu-8x16/menu-8x16.png` (and its narrow cut, `menu-8x16-narrow.png`) is a pixel sheet whose glyphs carry their own edge, ink and shadow (`tools/tone_font.py`), in the vanilla menu font's 8x16 look. It is used where text is shown one item at a time and large:

- the data window's goal box, the options menu's value column, and units' conditions (narrow, to fit the courtyard's 6-tile field): `faces` in `label_font.json`;
- names on the status screen (name, leader, lover or faction, talk partner; character names 2 px higher) and castle names on the castle screens: `tone` in `menu_font.json`. The name tables are rendered a second time into `Tone<Table>.asm`, entry for entry, and the wrappers that draw those fields call `rlVWFToneName` (or `rlVWFToneCastleName`, which leaves unit names alone), which points `lR18` at the same entry of the copy. Each name is set in the regular sheet if it fits its field (64 px), else the narrow one, else the narrow one with a gap of -1. Every other screen keeps the shared Ark tables.

- every label and title (column headings, field labels, sort labels, window titles), which were Alagard: `tone` in `label_font.json`. They keep the Alagard labels' baseline (row 11), so the existing `down` offsets mean what they meant. A few use the narrow cut where a slot is a tile short or neighbours run together (`narrow`). The data window's Army is drawn three tile rows tall so its y keeps its tail 3 px down (`tall`; rlVWFDrawDataArmyLabel draws the second strip). The status screen's Range, 4 px down beside its number, puts its g's tail on the empty top rows of Avoid's strip below it (`carry`). The status screen draws Lv and HP in the palette of Attack/Hit/Range/Avoid in localized builds; the item window's Hit/Mt/Rng/Wt. all start at column 20 (rlVWFDrawItemStatLabel);
- the save menu, through the SaveMenu dialogue face (`font.json` `faces`, `"tone": true`), its title centred in its box with blanks (`SaveMenu/Header.txt`);
- the status screen's conditions in the regular cut, from its own copies of the strings (`strStatusScreenCondition*Text`, `aVWFStatusConditionPointers`); the courtyard keeps the narrow ones. The status screen's class name stays in the Ark names face.

- placement from the 2026-12-01 review: the data window's Leader and Side headings 3 px left (drawn a column left, `left` 6); the options value column a column (8 px) left, drawn so by rlVWFDrawOptionsValue (4 px was asked for, but ON, OFF and the digits are vanilla glyphs that move by whole tiles, and the column must line up) and its Setting heading 2 px left; the skill window's title is its own string (`strSkillWindowTitleText`) centred by pixel in its bar; the item window spells out Might, Range and Weight, its values a column right (27; the range's "~" at 28); the status screen's name starts above the class (column 4) and the map sprite is 2 px higher; Attack, Hit and Range carry their bottom shadow rows into the label below and Avoid is drawn tall, so all keep every pixel 4 px down. Tone labels no longer drop a last shadow-only column (Swd and Bow lost theirs): the five left weapon labels moved to 4-tile slots.
- not the map unit window's name: its HP line is 8 px art, and menu-8x16 dwarfs it (STATUS.md).

The sheet's baseline sits on strip row 12 like the Ark text (`clip` drops a descender's last shadow row): the options screen's BG3VOFS HDMA stretches the 8 scanlines between lines, so ink in rows 0-1 of a strip comes apart there. Vanilla glyphs drawn beside it (digits, ON/OFF, the turn number) sit about 2 px lower.

## The three-tone style (2026-11-29)

All menu text in the Ark face (names, values, descriptions, options, commands) is drawn in the vanilla menu font's colours (`menu_font.json` `style: three-tone`): ink in colour 2, a shadow in colour 3 right of and below it, an edge in colour 1 left of and above it, the shadow winning the column two letters share. These are the roles the Japanese glyphs use, so each string takes the palette of its tilemap entry as they did: light ink with a dark shadow on the parchment (palette 0), dark brown on the map unit window (palette 1, beside the HP). The dark style it replaces (ink 3, shadow 1) was thin and greyed against the Japanese, and wrong in any palette whose colours 1 and 3 are light (the unit window's name was pale until it was moved to palette 0; that workaround is gone). Widths are unchanged: same face, same advance. A bigger face (Ark 16, the dialogue's) where fields allow is a possible next step; in it 44 of the fixed strings would overflow (names excluded). EB Garamond at the same 9 px capitals (`locales/eng/fonts/eb-garamond/eb-garamond-9px.png`) was tried as the menu face on 2026-11-29 and turned down: Ark reads more clearly at this size (Garamond stays on the save menu, `SaveMenuFont`).

## The data window's chapter title (2026-11-29)

The jpn build draws "<number>  <title>" on the data window's top bar with the dialogue engine (rlBuildChapterTitleString, the strings in save_menu.asm's aChapterTitleTexts). A localized build draws the title alone (`rlVWFDrawDataChapterTitle`, a same-size hook in data_window.asm) as the fixed menu string `strDataWindowChapterNNTitleText`, whose text `tools/menu_vwf.py` takes from `locales/<lang>/text/ChapterTitles.txt`, the title cards' source, and renders in the cards' font: `label_font.json` `faces` (EB Garamond 15 px, light ink, grey edge, dark shadow). The line is three tile rows tall, so its descriptor is two: the top 16 rows on tile row 2 and the rest on row 4, each in one of `aVWFDataChapterTitleSlots` (BG3 is scrolled 5 px up on this screen; the capitals start at y 12, where the jpn ink does). Strips are an even number of tiles wide with the line centred, so column (32 - W) / 2 centres them to the pixel. The data window's slots now also use tiles 384-511, which held the jpn build's dialogue-drawn title. The save menu still shows the jpn strings.
