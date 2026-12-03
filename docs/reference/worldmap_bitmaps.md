# World map bitmaps and the redrawn map

Two 1024×1024 bitmaps describe the world map (BG1, `gfx/scenes/worldmap/`): which nation each pixel belongs to, and what terrain it is. From them `tools/world_map_render.py` draws a new map for a language that has its own labels (English): `build.py` packs its three pictures in place of vanilla's `WorldMap.png`, `WorldMapCities.png` and `WorldMapLabels.png`. The Japanese build keeps vanilla's.

`gfx/scenes/worldmap/WorldMapTerrain.png` is the source: paint it by hand, in its palette (the indices in `WorldMapTerrain.json`). The region bitmap is made from it on every render (`tools/world_map_bitmaps.py`, step 8 below), so it always follows the paint. To look at a change:

```
python3 tools/world_map_render.py --lang eng      # the map, to .build/eng.worldmap/, and its tile count
python3 tools/world_map_grid.py                   # the same with its tile grid, tiles used once tinted
python3 tools/world_map_bitmaps.py regions        # the regions and previews, to .build/worldmap/
```

The terrain was first made automatically (steps 1–7 below) from the map's terrain layer, the region highlights, and a high-resolution terrain map of Jugdral made outside this project, then painted by hand. That one-time code (`generate` in `wip/worldmap_bitmaps/build_bitmaps.py`) was removed once the terrain was painted; it is in git history (`e4dc26fd`). The tools need numpy and scipy as well as Pillow.

## Files

| File | Contents |
|---|---|
| `gfx/scenes/worldmap/WorldMapTerrain.png` | Indexed PNG; each pixel's index is its terrain. Names in `WorldMapTerrain.json`. The source: painted by hand. |
| `locales/eng/gfx/scenes/worldmap/WorldMapLabels.json` | The labels: fonts and styles, each city's label (its name from the locale's CastleNames, placed beside its dot), and the nation and region names. Format in its `_comment`. |
| `gfx/scenes/worldmap/WorldMapCities.json` | The cities: each one's plate is stamped at its centre (and `tools/world_map_cities.py check` keeps the scripts' rings on them). |
| `engine/worldmap/markers.asm` | `aWorldMapMarkerShadowBluePalette`: BG palettes 2-4, with five colours changed for the redrawn map under `.if LANG == "jpn"`. |
| `wip/worldmap_bitmaps/WorldMapSprings.json` | The springs that rivers start from: position and a note each (placed from the chapter maps and the terrain map). A spring is painted as a small Lake in the terrain; so far only spring 5 is. Not read by the build yet. |
| `tools/world_map_render.py` | Draws the map (below). In the build, the three pictures go to `.build/LANG.gen/gfx/scenes/worldmap/` and are redrawn when an input changes. |
| `tools/world_map_bitmaps.py` | The region bitmap from the terrain (`regions_from_terrain`); `regions` writes it with previews: the regions over the map, the terrain with the nations, their borders and names, and the springs with the game's cities. |
| `tools/world_map_grid.py` | The render enlarged with its tile grid, each tile's coordinates and number; tiles nothing else shares tinted magenta, tiles used 2-3 times blue: where the tile budget goes. |

Regions: 0 Ocean, 1 Lake (Verdane's), 2 Orgahil, 3 Verdane, 4 Agustria, 5 Silesse, 6 Aed, 7 Isaach, 8 Munster, 9 Thracia, 10 Miletos, 11 Grannvale.

Terrain: 0 Ocean, 1 Lake, 2 Rocky coast, 3 Plains, 4 Forest, 5 Desert, 6 Mountains, 8 Beach. Index 7 (Rocks) is retired; see step 6.

The region bitmap follows the terrain's land and water (step 8). One difference is deliberate: Lake terrain is a kind of ground, and the Lake region is a body of water no nation owns. So Verdane's lake is Lake in both, but any other Lake terrain, such as a spring, is its nation's land in the region bitmap.

## Where the map comes from

The world map is BG1: 8×8 tiles, 4 bits per pixel, one of four 16-colour palettes per tile, grouped into 16×16 metatiles; the 1024×1024 map is 64×64 metatiles. Its source is three pictures in `gfx/scenes/worldmap/`, drawn in this order by `WorldMap.scene.json`:

- `WorldMap.png`: terrain and coastlines (retouched by hand; the stitched quadrants it came from are in git history, `wip/worldmap/` at `e4dc26fd`).
- `WorldMapCities.png`: the 46 city dots on their plates.
- `WorldMapLabels.png`: the place names, which a language replaces.

`tools/scene_pack.py` packs them into the tiles, metatiles and tilemap (its "metatiles" and "overlays" layer keys), and the three together rebuild the original ROM byte for byte. `tools/world_map_split.py` lifted the labels and the cities out of the original picture (one-time steps).

The region highlights are a separate layer (BG2, `WorldMapHighlights.scene.json`): eleven 256×256 screen pictures, each drawn while the map is scrolled to a given place. They trace the coastline exactly, which is what makes them useful here.

## How the bitmaps are built

Steps 1–7 were made once (the code is in git history); step 8 runs on every render (`regions_from_terrain`).

### 1. Regions from the highlights

Water is the sea stipple's five colours. The ocean is the stipple connected to the map's edge; the lake is the largest enclosed area. One other enclosed area, the inlet between Grannvale and Munster, is cut off from the sea only where its coast lines meet, so it joins the ocean. Everything else is land, including the two sea-coloured squares on Orgahil.

Each highlight is placed at the map scroll it is drawn at (`HIGHLIGHT_POS`). Those positions were found by matching each highlight's edges to the coastline on the 8-pixel grid; for the two the Prologue shows, they equal the `WM_SCROLL` before its `WM_HIGHLIGHT`. Land one highlight claims goes to that country.

A highlight bigger than the screen is cut off in a straight line at the screen's edge, leaving land no highlight covers. Those gaps belong to the country they extend: north of Thracia (between the ocean, Munster and Thracia), two north of Grannvale, a very small one east of Agustria, two north of Aed, and the land bridge east of Silesse (which Silesse's highlight stops short of, though no screen edge cuts it). Each gap goes to the country whose cut edge it touches, not to whichever region is nearest.

Orgahil is the island no highlight touches. Anything left (one-pixel slivers where a highlight's edge and the coast differ, the 1,119 pixels two highlights both claim) takes the nearest region. Last, a detached bit of one country that touches another country's main part along a border under 8 pixels goes to that country; that moved a smear of pale pixels off Agustria's coast out of Silesse.

The brown lines on the map are country borders, not rivers: they miss almost every river Jugdral has. They are not used. The region bitmap's borders replace them.

### 2. Terrain from the map's colours

Plains are the pale land colour, forest the grey-green patches, mountains the tan, desert the yellow (the Yied, and also patches on Orgahil and in northeastern Agustria). Coast is the dark line, orange edge and foam spikes within 12 pixels of the water. Land under the brown border lines takes the terrain around it. Land specks off the coast (odd-coloured pixels in the sea stipple) were Rocks.

### 3. The Jugdral terrain map, warped onto the game's land

The other map is 6144×3456 in nine colour-coded classes (sea, grass, road, mountain, hill, cliff, desert, beach, river; no forest). Its coasts are its own: at the best scale and offset (0.136 across, 0.166 down: the game map is taller for its width, partly the SNES's non-square pixels) its land lines up with the game's only 76%. A smooth warp ("demons" registration on the two maps' distance-from-coast fields, coarse to fine) brings that to 92.5% without folding the map anywhere. It is a guide for what lies along each stretch of coast, not a source to copy.

### 4. Beaches

Each stretch of the game's coast becomes Beach where the other map's land beside it is mostly beach, and stays rocky where it is cliff, mountain or hill; a smoothing pass along the shore stops it flickering. This is the part of the other map that earned its keep.

Rivers came through too, but broken into pieces at this scale; they are left for semi-manual work.

### 5. Coast thickness

A sandy coast is 2 to 6 pixels thick and a rocky one 1 to 3, varying with the width of the game's old coast band at that point: the narrowest 5% of the old band gives the thinnest coast, the widest 5% the thickest, smoothed along the shore. The rest of the old band, and the rivers, take the inland terrain beside them. Patches of plains, forest, desert or mountains near the shore that don't reach more than 12 pixels inland were foam-spike leftovers and go the same way. "Rocks" inside the lake were the remains of the "Verdane" label and become lake.

### 6. Islands

The rock specks go back to sea. In their place come the islands of the other map that land wholly in the game's sea, clear of its coasts: 35 of them, 2 to 39 pixels each. Each pixel takes the other map's terrain there (beach to Beach, cliff to Rocky coast, mountain and hill to Mountains, desert to Desert, road and river to Plains), except grass, which becomes Forest on islands. That gives 28 sandy islands, 5 rocky and 2 wooded.

### 7. Cleanup

Plains enclosed by a single other terrain and under 300 pixels take that terrain: the border lines left holes in the mountain ranges. Inland patches under 6 pixels take the commonest terrain around them. Nothing touching water or coast changes.

### Painting

After step 7 the terrain was painted by hand. So far: a small mountain range (x 556–572, y 561–581) on the Grannvale side of the border with Munster, east of Edda, which the chapter maps have and the world map lacks, placed from a chapter map with judgment (the chapter map's distances squeezed about 0.13 across and 0.22 down to fit between Edda and the inlet); and spring 5's lake (20 px of Lake terrain) against the ridge's south-east corner.

### 8. Regions follow the terrain

The region bitmap is step 1's, made to follow the painted terrain. Ocean terrain is ocean. The Lake region is the Lake terrain that overlaps Verdane's lake; any other Lake terrain (a spring) stays its nation's land. Land that step 1 called water (the islands, and anything painted on water, such as a peninsula or an island in a lake) joins a nation as a whole, nearest first: the piece closest to land with a nation takes that nation, then counts as its land for the next. Islands in a chain off one coast join that coast's nation; 12 of the 35 islands joined by way of another island.

## The tile budget

The map has 768 distinct 8×8 tiles to spend (a tile and its flips count once). The first render, with pixel-exact terrain patches and borders and the first label styles, needed 1215: 687 for the terrain, coast and borders, and 528 more for the labels. Vanilla needs 621 (452 and 169).

A tile is new wherever its pixels differ. An edge that runs through tiles at any pixel (a forest's outline, a border) makes nearly every tile it crosses new, and so does text, wherever it lies. What `world_map_render.py` does about it, measured on this map:

Each step in turn, from the 1215:

| Step | Setting | Tiles after |
|---|---|---|
| Terrain patches and borders drawn from samples at the corners of a 4-pixel grid: each 4×4 cell is a function of its four corners, so cells repeat (`corner_grid`) | `TERRAIN_GRID`, `BORDER_GRID` = 4 | 1096 |
| Labels moved up to 3 px to cover the fewest tiles | `snap` in `WorldMapLabels.json` | 1080 |
| City names in 10 px italic (were 11 px; weight now 400; 9 px gives 15 fewer tiles in the end but smudges; 9 px small capitals, 36 more) | the `city` style | 944 |
| Nation names at 13 px, "Kingdom of" and region names at 10 px (were 16 and 12) | the `nation`, `nation-small`, `region` styles | 879 |
| A tile without text or plate within 5 differing pixels of a more common one becomes it (most of these are coast and border tiles the grid made nearly alike) | `MERGE_PIXELS` = 5 | 716 |
| The borders rounded instead: each nation blurred (a Gaussian of 4 px), sampled on an 8-pixel grid, and each corner's weight kept in 3 steps, so a border crosses a cell's side at a third or two thirds as well as the middle and bends, where one weight per corner gave only straight runs, 45° and square turns | `BORDER_GRID` = 8, `BORDER_SIGMA` = 4, `BORDER_LEVELS` = 3 | 719 |
| The line's steps softened: the pale pixel in the inside corner of a step C59C6A, the line pixel on the outside corner AC8352 (both in palette 4 beside the border's colours) | `BORDER_SOFT_INNER`, `BORDER_SOFT_OUTER` | 721 |

A terrain grid of 8 instead of 4 saves about 50 more, but the patches turn into octagons, the borders into 45° runs, and patches under 8 px go.

That gives 721 (with 4 weight steps for the borders, 728 before the softening, a little rounder still); 713 since the inlet south of Dahna to Melgen counts as vanilla water (its coast lines pinch it shut near the mouth, so it was taken for land: it got our plain rocky ramp instead of vanilla's coast, and water filled by distance from the shore, in streaks). Then the nation names went back up, to 15 px with "Kingdom of" at 11 px, near vanilla's size: 755 (14/11: 736; 16/11, the first size: 764; 16/12: 774). Labels are about 70% of it: each nation name with its "Kingdom of" costs 30 to 60 tiles, a city name 3 to 7, the terrain, coast and borders together about 210. So a new or longer label, or a larger style, is where the budget goes; check the count after any label edit.

Then closer to vanilla, at 756 tiles: the coast keeps vanilla's dark line and all of its shading on the land side (`COAST_LAND` 8, `COAST_LIGHTER` only 4A3120 to 412918, as palette 4 lost 4A3120; 8 costs fewer tiles than 5 or 6, since more tiles stay vanilla's own and repeat), and every label is regular weight (400). The borders follow vanilla's own border lines (`follow_vanilla_borders`, `BORDER_VANILLA`): within 10 px of our border each nation floods out from its land and may not cross vanilla's brown line, so the border lies on vanilla's line where it has one and halfway where its line stops short. They are drawn as they are (`BORDER_GRID` 0): the grid smoothed away the meander for 5 tiles saved. The line itself is now built like vanilla's, three pixels across: a mid brown (AC8352) on the upper-left side (`BORDER_HALO`), one dark pixel (`BORDER_WIDTH` 1), and the light on the lower right; a 1-pixel dark line alone read too faint, and the 2-pixel one hard. That costs about 11 tiles, won back by merging near-duplicates at 6 differing pixels instead of 5 (`MERGE_PIXELS`; 210 pixels in 37 tiles change): 749. Then the borders take vanilla's own tiles where ours follow its line (`vanilla_border_tiles`, `BORDER_VANILLA_TILES`): vanilla drew its 198 border tiles from only 50 distinct ones, ours were 110 distinct in 228, 73 of them used once. In the 164 tiles where our line runs within 2 px of vanilla's, our line comes out and vanilla's stroke (its line colours and the pale ones lining them, clear of the city plates) goes in over our ground; where the ground matches vanilla's the tile is vanilla's own and repeats. 726. Elsewhere (where vanilla's line stops short, or ours leaves it) our own line stays. In the build, 732: vanilla's sea and coast now come from `WorldMap.png` under `WorldMapCities.png` (the hand-cleaned stitch they came from before differs in a few coast pixels), and tiles a city plate covers no longer merge (a plate's edge pixels can match the ground, and a merged tile under an unchanged plate drew wrong). `scene_pack.py` packs it into 722, as two tiles alike but for their palette are one tile.

Not worth it: lining up the five "Kingdom of" lines on the same grid phase (11 tiles, as the terrain under each differs), sharing tiles across palettes (the colours sit in different slots; none would share), and the city plates (8 tiles; they already sit on the grid).

More room needs the engine. BG1's tiles are VRAM `$0000-$2FFF` (words); BG12NBA is `$30`, so BG2's (the highlights') start at `$3000` and are BG1 tiles 768-895. `rlInitWorldMapGraphics` clears `$3000-$3FFF` and loads only 128 highlight tiles, so BG1 tiles 896-1022 (`$3800-$3FEF`) are free (seen empty through the Prologue's world map in Mesen); tile 1023 must stay blank, as BG2's and BG3's empty entries are tile `$FF`. Using them needs a second upload: one `$8000`-byte upload won't do, as the decompression buffer (`$7E8B88`) ends at `$7EFFFF` and DMA does not cross banks. A hook on the overlay's `jsl rlHandleMapMenuDecompressionDMA` that also loads the extra tiles, and a second sheet in `WorldMap.scene.json` at base 896, would make the budget 895.

Every tile fits one of the palettes: `fit_palettes`, last of all, recolours the few that don't (vanilla coast browns of palette 3 beside plains; label ink or the border's light on desert beside the coast's pale sand) to the palette they miss by fewest pixels, nearest colour each, in the labels layer where the pixel is a label's or a plate's. Still open: the city name VERDANE touches the lake's shore, and Melgen's label runs over the inlet.

## Open

- Rivers, drawn semi-manually from the springs in `WorldMapSprings.json`. Decided so far: the Grannvale spring is a karst or artesian spring lake; the river in northwest Agustria rises at its spring and runs behind the dunes (the chapter map's north-east end to be closed with sand and cliffs); the Silesse channels are sea sounds, not rivers.
- Whether the yellow patches on Orgahil and in northeastern Agustria are desert.
- Consolidating islands.
