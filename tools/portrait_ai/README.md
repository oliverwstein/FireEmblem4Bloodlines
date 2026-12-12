# `tools/portrait_ai/` — AI Cel to FE4 `48×64` Portrait Pipeline

Adapts Polyglobe's connected-ink portrait rasterizer (`ai-portrait-workflow`) for Fire Emblem 4's **`48×64` busts inside `80×64` 4bpp indexed sheets** and **16-color SNES `BGR555` palettes**.

## Why not run `ai-portrait-workflow` unmodified?

1. **Resolution & Scale:** Polyglobe targets `320×416` (`1.25×` shrink). FE4 targets `48×64` (`16×` shrink from `768×1024`), so we pre-downscale with premultiplied-alpha Lanczos to `96×128` (`workScale: 2.0`) before dark-stroke boosting and connected-ink repair.
2. **Palette Budget:** FE4 allows 16 `BGR555` colors, with index `0` locked to FE4's opaque navy dialogue backdrop `bgr555(0, 0, 14)`.
3. **Bust Framing & Mouth Box:** `connect_portrait_outline` ignores the `x=0/47` and `y=0/63` frame boundaries so cropped shoulders/cloaks are never outlined along the bottom edge. Mouth frames 1 & 2 (`32×16` each) patch `(0, 32)..(31, 47)`.

## Quickstart

Run from the `FireEmblem4Bloodlines/` repository root:

```sh
# 1. Scaffold a character workspace (recipe.json, prompt.txt, vanilla_ref.png)
python3 tools/portrait_ai/cli.py init Seliph --out-dir /tmp/seliph_ai

# 2. Preview or run Nano Banana 3 generation (requires gemini-api CLI + API key)
python3 tools/portrait_ai/cli.py generate /tmp/seliph_ai/recipe.json --use-ref --dry-run
# Or omit --dry-run to call gemini-api, or drop your own transparent 3:4 PNG at /tmp/seliph_ai/source.png

# 3. Rasterize to 80x64 indexed PNG + visual proof sheet + BGR555 asm block
python3 tools/portrait_ai/cli.py render /tmp/seliph_ai/recipe.json /tmp/seliph_out --overwrite

# 4. Inspect /tmp/seliph_out/proof.png, retouch /tmp/seliph_out/Seliph.png at 1x (and draw mouth frames),
#    then rebuild the proof sheet from your edited 80x64 PNG:
python3 tools/portrait_ai/cli.py recrop /tmp/seliph_ai/recipe.json /tmp/seliph_out/Seliph.png /tmp/seliph_recrop --overwrite

# 5. Install into gfx/portraits/ (and print PortraitPalettes.asm diff if palette changed)
python3 tools/portrait_ai/cli.py install /tmp/seliph_out/Seliph.png Seliph --dry-run
```

## Palette Modes (`paletteMode` in `recipe.json`)

| Mode | Behavior |
|---|---|
| `fe4-skin` *(default)* | Locks index `0` (`0,0,14`), outline `(3,3,3)`, and FE4's 5-shade warm skin ramp; clusters remaining 9 slots from the cel. |
| `vanilla` | Locks to the character's existing 16-color palette in `data/portraits/PortraitPalettes.asm` (zero ASM edits needed). |
| `auto` | Locks index `0` (`0,0,14`) and clusters all 15 foreground colors from the cel. |
| `custom` | Uses explicit `palette` RGB or `bgr555` triplets from `recipe.json`. |

## Self-Test

```sh
python3 tools/portrait_ai/cli.py --self-test
```

*Attribution: Connected-ink stroke boosting, diagonal-double spur pruning, ridge gap bridging, and weighted palette grouping are adapted from Polyglobe's `ai-portrait-workflow`.*
