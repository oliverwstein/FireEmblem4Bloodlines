# World map bitmaps

Two 1024×1024 bitmaps describe the world map (BG1, `gfx/scenes/worldmap/`): which nation each pixel belongs to, and what terrain it is. Nothing in the build reads them yet. They partition the map so later work (new terrain art, rivers, a redrawn map) has something exact to stand on.

`build_bitmaps.py` makes everything in this folder from the map's terrain layer, the region highlights, and a high-resolution terrain map of Jugdral made outside this project. It needs numpy and scipy as well as Pillow, and takes about 35 seconds:

```
python3 wip/worldmap_bitmaps/build_bitmaps.py [--terrain-map PATH] [--out DIR]
```

## Files

| File | Contents |
|---|---|
| `WorldMapRegions.png` | Indexed PNG; each pixel's index is its region. Names in `WorldMapRegions.json`. |
| `WorldMapTerrain.png` | Indexed PNG; each pixel's index is its terrain. Names in `WorldMapTerrain.json`. |
| `WorldMapRegionsPreview.png` | The regions at 30% over the map's terrain layer. |
| `WorldMapTerrainPreview.png` | The terrain bitmap in its palette. |
| `WorldMapTerrainRegionsPreview.png` | The terrain with the nations at 40%, their borders, and their names. |

Regions: 0 Ocean, 1 Lake (Verdane's), 2 Orgahil, 3 Verdane, 4 Agustria, 5 Silesse, 6 Aed, 7 Isaach, 8 Munster, 9 Thracia, 10 Miletos, 11 Grannvale.

Terrain: 0 Ocean, 1 Lake, 2 Rocky coast, 3 Plains, 4 Forest, 5 Desert, 6 Mountains, 8 Beach. Index 7 (Rocks) is retired; see step 6.

The two bitmaps agree on land and water pixel for pixel: every land pixel in one is land in the other, and the lake is the same in both.

## Where the map comes from

The world map is BG1: 8×8 tiles, 4 bits per pixel, one of four 16-colour palettes per tile, grouped into 16×16 metatiles; the 1024×1024 map is 64×64 metatiles. Its source is three pictures in `gfx/scenes/worldmap/`, drawn in this order by `WorldMap.scene.json`:

- `WorldMap.png`: terrain and coastlines (retouched by hand; the stitched quadrants are in `wip/worldmap/`).
- `WorldMapCities.png`: the 46 city dots on their plates.
- `WorldMapLabels.png`: the place names, which a language replaces.

`tools/scene_pack.py` packs them into the tiles, metatiles and tilemap (its "metatiles" and "overlays" layer keys), and the three together rebuild the original ROM byte for byte. `tools/world_map_split.py` lifted the labels and the cities out of the original picture (one-time steps).

The region highlights are a separate layer (BG2, `WorldMapHighlights.scene.json`): eleven 256×256 screen pictures, each drawn while the map is scrolled to a given place. They trace the coastline exactly, which is what makes them useful here.

## How the bitmaps are built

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

### 8. Regions follow the terrain

The region bitmap takes the terrain bitmap's water. Each new island joins a nation as a whole, nearest first: the island closest to land with a nation takes that nation, then counts as its land for the next. Islands in a chain off one coast join that coast's nation; 12 of the 35 joined by way of another island.

## Open

- Rivers, drawn semi-manually.
- Whether the yellow patches on Orgahil and in northeastern Agustria are desert.
- Consolidating islands.
