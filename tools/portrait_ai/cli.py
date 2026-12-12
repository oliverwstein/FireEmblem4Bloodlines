#!/usr/bin/env python3
"""CLI for the FE4 AI-cel to 4bpp portrait conversion workflow."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import shlex
import shutil
import subprocess
import sys
import unittest

import numpy as np
from PIL import Image

_THIS_DIR = os.path.dirname(os.path.abspath(__file__))
_TOOLS_DIR = os.path.dirname(_THIS_DIR)
_ROOT = os.path.dirname(_TOOLS_DIR)

if _TOOLS_DIR not in sys.path:
    sys.path.insert(0, _TOOLS_DIR)

import portrait_pack  # noqa: E402
from portrait_ai import BG_BGR555, FE4_HEIGHT, FE4_WIDTH  # noqa: E402
from portrait_ai.palette import (  # noqa: E402
    bgr555_to_rgb,
    build_palette,
    format_asm_palette,
    load_vanilla_palette,
    rgb_to_bgr555,
)
from portrait_ai.proof import render_proof_sheet  # noqa: E402
from portrait_ai.raster import (  # noqa: E402
    apply_bg_key,
    crop_and_prepare,
    pack_fe4_sheet,
    rasterize_fe4_portrait,
)

DEFAULT_MODEL = "gemini-nano-banana-3"


def _sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        while chunk := fh.read(65536):
            h.update(chunk)
    return h.hexdigest()


def _load_recipe(path: str) -> dict:
    with open(path, encoding="utf-8") as fh:
        recipe = json.load(fh)
    if recipe.get("version") != 1:
        raise ValueError(f"{path}: expected recipe version 1")
    if not recipe.get("name"):
        raise ValueError(f"{path}: missing 'name'")
    if not recipe.get("source"):
        raise ValueError(f"{path}: missing 'source'")
    return recipe


def _prepare_out_dir(out_dir: str, overwrite: bool) -> None:
    if os.path.exists(out_dir):
        if not overwrite:
            raise FileExistsError(
                f"Output directory already exists: {out_dir} (pass --overwrite to replace)"
            )
    os.makedirs(out_dir, exist_ok=True)


def _find_gemini_api_bin() -> str | None:
    found = shutil.which("gemini-api")
    if found:
        return found
    for candidate in (
        os.path.expanduser("~/.local/bin/gemini-api"),
        "/opt/homebrew/bin/gemini-api",
        "/usr/local/bin/gemini-api",
    ):
        if os.path.isfile(candidate) and os.access(candidate, os.X_OK):
            return candidate
    return None


def _find_vanilla_portrait(name: str) -> str | None:
    candidate = os.path.join(_ROOT, "gfx", "portraits", f"{name}.png")
    return candidate if os.path.isfile(candidate) else None


def cmd_init(args: argparse.Namespace) -> int:
    out_dir = os.path.abspath(args.out_dir)
    os.makedirs(out_dir, exist_ok=True)

    name = args.name
    vanilla_path = _find_vanilla_portrait(name)
    vanilla_ref_name = None
    if vanilla_path:
        van = Image.open(vanilla_path).convert("RGB")
        face = van.crop((0, 0, FE4_WIDTH, FE4_HEIGHT))
        ref_4x = face.resize((FE4_WIDTH * 4, FE4_HEIGHT * 4), Image.Resampling.NEAREST)
        vanilla_ref_name = "vanilla_ref.png"
        ref_4x.save(os.path.join(out_dir, vanilla_ref_name))

    template_path = os.path.join(_THIS_DIR, "PROMPT_TEMPLATE.md")
    with open(template_path, encoding="utf-8") as fh:
        template_text = fh.read()

    # Extract the main prompt block from PROMPT_TEMPLATE.md or build a clean prompt.txt
    char_desc = (
        args.description.strip()
        if getattr(args, "description", None)
        else "a Fire Emblem: Genealogy of the Holy War character"
    )
    prompt_lines = [
        f"Create one transparent-background 1990s anime character portrait bust of {name}, {char_desc}.",
        "Vertical 3:4 portrait canvas (768x1024). Head-and-shoulders bust facing 3/4 to the left, "
        "with ~6-10% transparent headroom above the hair and cleanly cropped across the upper chest/shoulders at the bottom edge.",
        "Place the closed/neutral mouth 55-68% down from the top and slightly left of center so it fits FE4's (0,32)..(31,47) mouth box.",
        "Crisp 1990s hand-inked Japanese RPG anime cel art: smooth continuous closed dark-ink contour lines (#181818), "
        "flat cel-shading with 2-3 flat tones per material, cohesive 3-4 hue families for a 15-color SNES palette.",
        "No gradients, no airbrushing, no faux pixels, no background scenery, no floor shadow, no gray checkerboard, no text or borders.",
    ]
    if vanilla_ref_name and getattr(args, "use_vanilla_ref", False):
        prompt_lines.append(
            f"Use the attached {vanilla_ref_name} (4x vanilla FE4 bust) as design reference for hair silhouette, eye color, collar, and outfit."
        )

    prompt_file = os.path.join(out_dir, "prompt.txt")
    with open(prompt_file, "w", encoding="utf-8") as fh:
        fh.write("\n\n".join(prompt_lines) + "\n")

    recipe = {
        "version": 1,
        "name": name,
        "source": "source.png",
        "paletteMode": args.palette_mode,
        "vanillaPalette": f"aPortraitPalette{name}",
        "workScale": 2.0,
        "strokeWeight": 1.0,
        "bgKey": None,
        "bgTolerance": 28,
        "promptFile": "prompt.txt",
    }
    recipe_path = os.path.join(out_dir, "recipe.json")
    with open(recipe_path, "w", encoding="utf-8") as fh:
        json.dump(recipe, fh, indent=2)
        fh.write("\n")

    print(f"Initialized {name} workspace in {out_dir}")
    print(f"  recipe: {recipe_path}")
    print(f"  prompt: {prompt_file}")
    if vanilla_ref_name:
        print(f"  ref:    {os.path.join(out_dir, vanilla_ref_name)}")
    if template_text:
        print(f"  guide:  {template_path}")
    return 0


def cmd_generate(args: argparse.Namespace) -> int:
    recipe_path = os.path.abspath(args.recipe)
    recipe_dir = os.path.dirname(recipe_path)
    recipe = _load_recipe(recipe_path)

    prompt_rel = recipe.get("promptFile", "prompt.txt")
    prompt_path = os.path.abspath(os.path.join(recipe_dir, prompt_rel))
    if not os.path.isfile(prompt_path):
        raise FileNotFoundError(f"Prompt file not found: {prompt_path}")
    with open(prompt_path, encoding="utf-8") as fh:
        prompt_text = " ".join(line.strip() for line in fh if line.strip())

    out_path = os.path.abspath(args.out or os.path.join(recipe_dir, recipe["source"]))
    gemini_bin = _find_gemini_api_bin() or "gemini-api"
    cmd = [
        gemini_bin,
        "image",
        prompt_text,
        "-m",
        args.model,
        "--aspect-ratio",
        "3:4",
        "--background",
        "transparent",
        "--output-mime-type",
        "image/png",
        "--out",
        out_path,
    ]
    ref_images = list(recipe.get("refImages") or [])
    for raw_ref in ref_images:
        resolved = raw_ref if os.path.isabs(raw_ref) else os.path.abspath(os.path.join(recipe_dir, raw_ref))
        if not os.path.isfile(resolved):
            raise FileNotFoundError(f"Recipe refImage not found: {resolved}")
        cmd.extend(["-i", resolved])

    for raw_ref in getattr(args, "ref", []) or []:
        resolved = os.path.abspath(raw_ref)
        if not os.path.isfile(resolved):
            raise FileNotFoundError(f"--ref image not found: {resolved}")
        cmd.extend(["-i", resolved])

    ref_path = os.path.join(recipe_dir, "vanilla_ref.png")
    if args.use_ref:
        if not os.path.isfile(ref_path):
            raise FileNotFoundError(f"--use-ref specified, but {ref_path} does not exist")
        cmd.extend(["-i", ref_path])

    if args.dry_run:
        print(shlex.join(cmd))
        return 0

    if not _find_gemini_api_bin():
        print(
            "Error: 'gemini-api' CLI not found on PATH.\n"
            "Install it from the Gemini API plugin or:\n"
            "  curl -fsSL https://raw.githubusercontent.com/google-gemini/gemini-api-cli/main/scripts/install.sh | bash\n"
            "Then configure your key with: gemini-api configure --api-key \"...\"\n"
            "Or run with --dry-run to preview the command.",
            file=sys.stderr,
        )
        return 1

    res = subprocess.run(cmd, check=False)
    return res.returncode


def cmd_render(args: argparse.Namespace) -> int:
    recipe_path = os.path.abspath(args.recipe)
    recipe_dir = os.path.dirname(recipe_path)
    recipe = _load_recipe(recipe_path)
    name = recipe["name"]

    src_path = os.path.abspath(os.path.join(recipe_dir, recipe["source"]))
    if not os.path.isfile(src_path):
        raise FileNotFoundError(f"Source PNG not found: {src_path}")

    out_dir = os.path.abspath(args.out_dir)
    _prepare_out_dir(out_dir, args.overwrite)

    src_img = Image.open(src_path).convert("RGBA")
    rgba = np.asarray(src_img, dtype=np.uint8)
    bg_key = recipe.get("bgKey")
    bg_tol = float(recipe.get("bgTolerance", 28))
    if bg_key:
        rgba = apply_bg_key(rgba, bg_key=bg_key, tolerance=bg_tol)

    work_scale = float(recipe.get("workScale", 2.0))
    stroke_weight = float(recipe.get("strokeWeight", 1.0))
    window = recipe.get("sourceWindowInPixels")
    working_rgba, resolved_window = crop_and_prepare(rgba, window=window, work_scale=work_scale)

    mode = recipe.get("paletteMode", "fe4-skin")
    bgr555_16, rgb_16 = build_palette(
        working_rgba,
        mode=mode,
        vanilla_name=recipe.get("vanillaPalette") or name,
        custom_palette=recipe.get("palette"),
        palette_format=recipe.get("paletteFormat", "rgb"),
    )

    face_indices, _ = rasterize_fe4_portrait(
        src_img,
        rgb_16,
        window=resolved_window,
        work_scale=work_scale,
        stroke_weight=stroke_weight,
        bg_key=bg_key,
        bg_tolerance=bg_tol,
    )

    mouth1 = None
    mouth2 = None
    if recipe.get("mouth1WindowInPixels"):
        m1_full, _ = rasterize_fe4_portrait(
            src_img, rgb_16, window=recipe["mouth1WindowInPixels"],
            work_scale=work_scale, stroke_weight=stroke_weight,
            bg_key=bg_key, bg_tolerance=bg_tol,
        )
        mouth1 = m1_full[32:48, 0:32]
    if recipe.get("mouth2WindowInPixels"):
        m2_full, _ = rasterize_fe4_portrait(
            src_img, rgb_16, window=recipe["mouth2WindowInPixels"],
            work_scale=work_scale, stroke_weight=stroke_weight,
            bg_key=bg_key, bg_tolerance=bg_tol,
        )
        mouth2 = m2_full[32:48, 0:32]

    sheet_img = pack_fe4_sheet(face_indices, rgb_16, mouth1_indices=mouth1, mouth2_indices=mouth2)
    out_png = os.path.join(out_dir, f"{name}.png")
    sheet_img.save(out_png)

    # Validate via tools/portrait_pack.py
    bpp = portrait_pack.portrait_to_bpp(out_png)
    if len(bpp) != portrait_pack.PORTRAIT_BYTES:
        raise RuntimeError(f"Unexpected 4bpp size: {len(bpp)}")

    vanilla_path = _find_vanilla_portrait(name)
    vanilla_img = Image.open(vanilla_path) if vanilla_path else None
    proof_path = os.path.join(out_dir, "proof.png")
    render_proof_sheet(sheet_img, bgr555_16, proof_path, name=name, vanilla_img=vanilla_img)

    asm_label = recipe.get("vanillaPalette") or f"aPortraitPalette{name}"
    asm_path = os.path.join(out_dir, "palette.asm")
    with open(asm_path, "w", encoding="utf-8") as fh:
        fh.write(format_asm_palette(asm_label, bgr555_16))

    hist_vals = np.bincount(face_indices.ravel(), minlength=16).tolist()
    manifest = {
        "name": name,
        "source": os.path.relpath(src_path, out_dir),
        "sourceSha256": _sha256_file(src_path),
        "outputPng": f"{name}.png",
        "outputSha256": _sha256_file(out_png),
        "paletteMode": mode,
        "resolvedWindowInPixels": resolved_window,
        "bgr555Palette": [list(c) for c in bgr555_16],
        "faceIndexHistogram": {str(i): hist_vals[i] for i in range(16)},
    }
    with open(os.path.join(out_dir, "manifest.json"), "w", encoding="utf-8") as fh:
        json.dump(manifest, fh, indent=2)
        fh.write("\n")

    print(f"Wrote {out_png} ({len(bpp)} bytes 4bpp verified)")
    print(f"Wrote {proof_path}")
    print(f"Wrote {asm_path}")
    return 0


def cmd_recrop(args: argparse.Namespace) -> int:
    recipe = _load_recipe(os.path.abspath(args.recipe))
    name = recipe["name"]
    edited_path = os.path.abspath(args.edited_png)
    if not os.path.isfile(edited_path):
        raise FileNotFoundError(f"Edited PNG not found: {edited_path}")

    # Validate edited 80x64 indexed PNG directly via portrait_pack
    bpp = portrait_pack.portrait_to_bpp(edited_path)
    sheet_img = Image.open(edited_path)
    raw_pal = sheet_img.getpalette() or []
    bgr555_16 = [
        rgb_to_bgr555((raw_pal[i * 3], raw_pal[i * 3 + 1], raw_pal[i * 3 + 2]))
        if i * 3 + 2 < len(raw_pal)
        else (0, 0, 0)
        for i in range(16)
    ]

    out_dir = os.path.abspath(args.out_dir)
    _prepare_out_dir(out_dir, args.overwrite)

    out_png = os.path.join(out_dir, f"{name}.png")
    sheet_img.save(out_png)

    vanilla_path = _find_vanilla_portrait(name)
    vanilla_img = Image.open(vanilla_path) if vanilla_path else None
    proof_path = os.path.join(out_dir, "proof.png")
    render_proof_sheet(sheet_img, bgr555_16, proof_path, name=name, vanilla_img=vanilla_img)

    asm_label = recipe.get("vanillaPalette") or f"aPortraitPalette{name}"
    asm_path = os.path.join(out_dir, "palette.asm")
    with open(asm_path, "w", encoding="utf-8") as fh:
        fh.write(format_asm_palette(asm_label, bgr555_16))

    print(f"Recropped {out_png} ({len(bpp)} bytes 4bpp verified)")
    print(f"Wrote {proof_path}")
    return 0


def cmd_install(args: argparse.Namespace) -> int:
    src_png = os.path.abspath(args.rendered_png)
    if not os.path.isfile(src_png):
        raise FileNotFoundError(f"Rendered PNG not found: {src_png}")

    bpp = portrait_pack.portrait_to_bpp(src_png)
    img = Image.open(src_png)
    raw_pal = img.getpalette() or []
    new_bgr = [
        rgb_to_bgr555((raw_pal[i * 3], raw_pal[i * 3 + 1], raw_pal[i * 3 + 2]))
        if i * 3 + 2 < len(raw_pal)
        else (0, 0, 0)
        for i in range(16)
    ]
    if new_bgr[0] != BG_BGR555:
        print(
            f"Warning: palette index 0 is {new_bgr[0]}, expected FE4 backdrop {BG_BGR555}.",
            file=sys.stderr,
        )

    name = args.name
    dest = os.path.join(_ROOT, "gfx", "portraits", f"{name}.png")
    if args.dry_run:
        print(f"[dry-run] Validated {src_png} ({len(bpp)} bytes 4bpp) -> would copy to {dest}")
    else:
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        shutil.copyfile(src_png, dest)
        print(f"Installed {dest} ({len(bpp)} bytes 4bpp)")

    try:
        vanilla_bgr, _ = load_vanilla_palette(name)
        if vanilla_bgr != new_bgr:
            print("\nPalette differs from vanilla PortraitPalettes.asm. Update with:")
            print(format_asm_palette(f"aPortraitPalette{name}", new_bgr).rstrip())
    except KeyError:
        print("\nNew palette block for data/portraits/PortraitPalettes.asm:")
        print(format_asm_palette(f"aPortraitPalette{name}", new_bgr).rstrip())

    print("\nNext step: python3 tools/portrait_pack.py build (or ./build.sh)")
    return 0


def cmd_self_test() -> int:
    suite = unittest.defaultTestLoader.discover(_THIS_DIR, pattern="test_*.py", top_level_dir=_TOOLS_DIR)
    runner = unittest.TextTestRunner(verbosity=2)
    result = runner.run(suite)
    return 0 if result.wasSuccessful() else 1


def build_parser() -> argparse.ArgumentParser:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--self-test", action="store_true", help="Run portrait_ai unit tests")
    sub = ap.add_subparsers(dest="cmd")

    p_init = sub.add_parser("init", help="Scaffold a character recipe, prompt, and 4x vanilla reference")
    p_init.add_argument("name", help="Character name (e.g. Seliph, AdultFinn)")
    p_init.add_argument("--out-dir", required=True, help="Directory to initialize")
    p_init.add_argument(
        "--palette-mode",
        choices=["fe4-skin", "vanilla", "auto"],
        default="fe4-skin",
        help="Initial palette mode in recipe.json",
    )
    p_init.add_argument("--description", help="Optional character description for prompt.txt")
    p_init.add_argument(
        "--use-vanilla-ref",
        action="store_true",
        help="Include vanilla_ref.png guidance sentence in prompt.txt",
    )

    p_gen = sub.add_parser("generate", help="Run or preview gemini-api Nano Banana image generation")
    p_gen.add_argument("recipe", help="Path to recipe.json")
    p_gen.add_argument("--out", help="Output PNG path (defaults to recipe source)")
    p_gen.add_argument("--model", default=DEFAULT_MODEL, help=f"Image model (default: {DEFAULT_MODEL})")
    p_gen.add_argument("--ref", action="append", default=[], help="Attach external reference image(s) via -i (repeatable)")
    p_gen.add_argument("--use-ref", action="store_true", help="Attach vanilla_ref.png via -i")
    p_gen.add_argument("--dry-run", action="store_true", help="Print the gemini-api command without running it")

    p_ren = sub.add_parser("render", help="Convert high-res cel PNG to 80x64 FE4 portrait + proof sheet")
    p_ren.add_argument("recipe", help="Path to recipe.json")
    p_ren.add_argument("out_dir", help="Output directory")
    p_ren.add_argument("--overwrite", action="store_true", help="Allow writing into an existing directory")

    p_rec = sub.add_parser("recrop", help="Rebuild proof.png and palette.asm from an edited 80x64 PNG")
    p_rec.add_argument("recipe", help="Path to recipe.json")
    p_rec.add_argument("edited_png", help="Edited 80x64 indexed PNG")
    p_rec.add_argument("out_dir", help="Output directory")
    p_rec.add_argument("--overwrite", action="store_true", help="Allow writing into an existing directory")

    p_inst = sub.add_parser("install", help="Validate and copy rendered 80x64 PNG to gfx/portraits/<Name>.png")
    p_inst.add_argument("rendered_png", help="Rendered 80x64 indexed PNG")
    p_inst.add_argument("name", help="Portrait filename stem (e.g. Seliph)")
    p_inst.add_argument("--dry-run", action="store_true", help="Validate and print actions without copying")

    return ap


def main(argv: list[str] | None = None) -> int:
    ap = build_parser()
    args = ap.parse_args(argv)
    if args.self_test:
        return cmd_self_test()
    if args.cmd == "init":
        return cmd_init(args)
    if args.cmd == "generate":
        return cmd_generate(args)
    if args.cmd == "render":
        return cmd_render(args)
    if args.cmd == "recrop":
        return cmd_recrop(args)
    if args.cmd == "install":
        return cmd_install(args)
    ap.print_help()
    return 0


if __name__ == "__main__":
    sys.exit(main())
