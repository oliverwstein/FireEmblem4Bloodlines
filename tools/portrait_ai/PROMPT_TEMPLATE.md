# FE4 Portrait Cel Prompt Template

Use this prompt structure with **Nano Banana 3** (`gemini-nano-banana-3`) or any transparent-PNG image generator. It is tuned for downscaling into Fire Emblem 4's `48×64` 16-color (`BGR555`) dialogue busts.

## Template

> Create one transparent-background 1990s anime character portrait bust of **{CHARACTER_NAME}**, {CHARACTER_DESCRIPTION}.
>
> **Framing & Aspect:** Vertical 3:4 portrait canvas (`768×1024` or similar 3:4). Head-and-shoulders bust facing 3/4 to the left, with eyes looking slightly left toward the viewer's left. Leave ~6–10% transparent headroom above the hair/crown, and crop cleanly across the upper chest/shoulders at the bottom edge of the frame.
>
> **Mouth Placement (Important):** Place the closed or calm-neutral mouth roughly 55–68% down from the top of the frame and slightly left of center so it aligns cleanly with the SNES talking-mouth overlay box.
>
> **Linework & Cel Shading:** Crisp 1990s hand-inked Japanese RPG anime cel art for later conversion into a `48×64` pixel-art sprite. Smooth, continuous, closed dark-ink contour lines (deep charcoal `#181818`, medium-bold outer silhouette and clean readable interior lines for eyes, nose bridge, jaw, and collar). Strictly flat cel-shading with **2–3 flat tones per material** (warm light/mid/shadow skin tones, 3 tones for hair, 2–3 tones for armor/cloak/collar). Keep total hues cohesive (**3–4 color families**) so the character fits cleanly into a 15-color SNES palette.
>
> **Avoid:** No gradients, no airbrushing, no soft bloom, no painterly brush texture, no faux pixels or pre-pixelation, no background scenery, no floor shadow, no gray checkerboard pattern, no text, frames, or borders. All space outside the character bust must be genuinely transparent alpha.

## Optional Reference-Guided Edit (Upgrading a Vanilla FE4 Portrait)

Pass the `4×` `vanilla_ref.png` created by `init` with `-i`:

```sh
gemini-api image "$(cat prompt.txt)" \
  -m gemini-nano-banana-3 \
  -i vanilla_ref.png \
  --aspect-ratio 3:4 \
  --background transparent \
  --output-mime-type image/png \
  --out source.png
```

When using `-i vanilla_ref.png`, add to the prompt:
> Use the attached `4×` pixel portrait as a design reference for hair silhouette, bangs, eye color, collar, armor trim, and expression, redrawing it as a clean, high-resolution 1990s anime cel bust with smooth continuous ink lines and flat shading.
