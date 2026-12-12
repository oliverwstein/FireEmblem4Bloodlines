"""Self-contained unit and integration tests for tools/portrait_ai."""

from __future__ import annotations

import json
import os
import sys
import tempfile
import unittest

import numpy as np
from PIL import Image, ImageDraw

_THIS_DIR = os.path.dirname(os.path.abspath(__file__))
_TOOLS_DIR = os.path.dirname(_THIS_DIR)
if _TOOLS_DIR not in sys.path:
    sys.path.insert(0, _TOOLS_DIR)

import portrait_pack  # noqa: E402
from portrait_ai import BG_BGR555, FE4_HEIGHT, FE4_WIDTH, SHEET_HEIGHT, SHEET_WIDTH  # noqa: E402
from portrait_ai.cli import main as cli_main  # noqa: E402
from portrait_ai.palette import (  # noqa: E402
    FE4_OUTLINE_BGR555,
    FE4_SKIN_RAMP_BGR555,
    bgr555_to_rgb,
    build_palette,
    format_asm_palette,
    load_vanilla_palette,
    parse_portrait_palettes_asm,
    rgb_to_bgr555,
)
from portrait_ai.raster import (  # noqa: E402
    apply_bg_key,
    crop_and_prepare,
    index_source,
    pack_fe4_sheet,
    rasterize_fe4_portrait,
    repair_connected_ink,
)


def _draw_synthetic_bust(width: int = 768, height: int = 1024, bg_rgba=(0, 0, 0, 0)) -> Image.Image:
    """Draw a clean anime-style bust cel with dark ink outlines, skin, hair, eyes, mouth, and shoulders."""
    img = Image.new("RGBA", (width, height), bg_rgba)
    draw = ImageDraw.Draw(img)

    ink = (24, 24, 24, 255)
    skin_light = (255, 222, 140, 255)
    skin_mid = (238, 197, 131, 255)
    skin_shadow = (214, 164, 98, 255)
    hair_mid = (30, 80, 200, 255)
    hair_hi = (80, 140, 245, 255)
    hair_dark = (15, 45, 130, 255)
    cloak = (20, 60, 150, 255)
    collar_gold = (235, 190, 80, 255)
    white = (245, 245, 250, 255)

    # Shoulders / torso extending all the way to bottom edge (y = height), open at bottom (no bottom outline)
    draw.polygon(
        [(130, height), (210, 740), (558, 740), (638, height)],
        fill=cloak,
    )
    draw.line([(130, height), (210, 740), (558, 740), (638, height)], fill=ink, width=12)
    draw.polygon(
        [(290, 730), (384, 860), (478, 730), (455, 700), (315, 700)],
        fill=collar_gold,
        outline=ink,
        width=10,
    )

    # Neck
    draw.rectangle([320, 600, 448, 750], fill=skin_shadow, outline=ink, width=10)

    # Head / jaw
    draw.ellipse([215, 210, 545, 635], fill=skin_mid, outline=ink, width=12)
    # Cheek highlight
    draw.ellipse([240, 290, 420, 520], fill=skin_light)

    # Hair crown + bangs
    draw.ellipse([180, 110, 595, 460], fill=hair_mid, outline=ink, width=12)
    draw.arc([210, 135, 550, 320], start=190, end=340, fill=hair_hi, width=28)
    draw.polygon([(195, 290), (245, 460), (285, 300)], fill=hair_dark, outline=ink, width=10)
    draw.polygon([(475, 290), (520, 520), (575, 310)], fill=hair_dark, outline=ink, width=10)

    # Eyes (in upper-mid face)
    draw.ellipse([255, 375, 325, 425], fill=white, outline=ink, width=8)
    draw.ellipse([275, 385, 310, 420], fill=hair_dark)
    draw.ellipse([395, 375, 475, 425], fill=white, outline=ink, width=8)
    draw.ellipse([415, 385, 455, 420], fill=hair_dark)

    # Nose & mouth (mouth around 56% down, slightly left of center -> inside (0,32)..(31,47))
    draw.line([(345, 430), (332, 495), (350, 502)], fill=ink, width=8)
    draw.line([(322, 555), (382, 555)], fill=ink, width=10)

    return img


class TestPalette(unittest.TestCase):
    def test_bgr555_round_trip(self):
        for v in range(32):
            rgb = bgr555_to_rgb((v, 31 - v, (v * 3) % 32))
            back = rgb_to_bgr555(rgb)
            self.assertEqual(back, (v, 31 - v, (v * 3) % 32))

    def test_load_vanilla_palettes(self):
        all_pals = parse_portrait_palettes_asm()
        self.assertGreater(len(all_pals), 50)
        for name in ("Seliph", "Sigurd", "AdultFinn", "Ishtar"):
            bgr, rgb = load_vanilla_palette(name)
            self.assertEqual(len(bgr), 16)
            self.assertEqual(len(rgb), 16)
            self.assertEqual(bgr[0], BG_BGR555)

    def test_format_asm_palette_round_trip(self):
        bgr, _ = load_vanilla_palette("Seliph")
        asm_text = format_asm_palette("aPortraitPaletteTest", bgr)
        with tempfile.NamedTemporaryFile("w", suffix=".asm", delete=False) as tf:
            tf.write(asm_text)
            tmp_path = tf.name
        try:
            parsed = parse_portrait_palettes_asm(tmp_path)
            self.assertEqual(parsed["aPortraitPaletteTest"], bgr)
        finally:
            os.remove(tmp_path)

    def test_build_palette_modes(self):
        bust = _draw_synthetic_bust(192, 256)
        working = np.asarray(bust, dtype=np.uint8)

        # vanilla
        bgr_v, _ = build_palette(None, mode="vanilla", vanilla_name="Seliph")
        self.assertEqual(len(bgr_v), 16)
        self.assertEqual(bgr_v[0], BG_BGR555)

        # custom
        custom = [(24, 24, 24), (240, 200, 140), (30, 80, 200)]
        bgr_c, _ = build_palette(None, mode="custom", custom_palette=custom, palette_format="rgb")
        self.assertEqual(len(bgr_c), 16)
        self.assertEqual(bgr_c[0], BG_BGR555)

        # fe4-skin keeps outline + skin ramp
        bgr_s, _ = build_palette(working, mode="fe4-skin")
        self.assertEqual(len(bgr_s), 16)
        self.assertEqual(bgr_s[0], BG_BGR555)
        self.assertIn(FE4_OUTLINE_BGR555, bgr_s)
        for skin_c in FE4_SKIN_RAMP_BGR555:
            self.assertIn(skin_c, bgr_s)

        # auto
        bgr_a, _ = build_palette(working, mode="auto")
        self.assertEqual(len(bgr_a), 16)
        self.assertEqual(bgr_a[0], BG_BGR555)


class TestRasterAndConnectedInk(unittest.TestCase):
    def test_high_res_bust_rasterize_and_bottom_edge(self):
        bust = _draw_synthetic_bust(768, 1024)
        rgba = np.asarray(bust, dtype=np.uint8)
        working, win = crop_and_prepare(rgba, work_scale=2.0)
        bgr16, rgb16 = build_palette(working, mode="fe4-skin")
        face, used_win = rasterize_fe4_portrait(bust, rgb16, window=win, work_scale=2.0)
        self.assertEqual(face.shape, (FE4_HEIGHT, FE4_WIDTH))
        self.assertTrue(np.all(face <= 15))
        self.assertGreater(int(np.sum(face > 0)), 500)
        self.assertEqual(used_win, win)

        # Bottom row (y=63) inside the cloak should keep cloak color, NOT be overwritten by outline ink
        cloak_idx = int(face[63, 24])
        self.assertNotEqual(cloak_idx, 0)
        self.assertGreater(sum(rgb16[cloak_idx]), 120)

    def test_connected_ink_spur_and_gap_repair(self):
        # 96x128 working image with a 45-degree dark stroke that has a 1-px gap in 48x64
        w_src, h_src = 96, 128
        working = np.zeros((h_src, w_src, 4), dtype=np.uint8)
        working[:, :, :3] = (240, 210, 160)
        working[:, :, 3] = 255
        # Draw a diagonal dark ridge in source space
        for i in range(10, 40):
            working[i, i, :3] = (20, 20, 20)
            working[i, i + 1, :3] = (20, 20, 20)

        fg_pal = [(20, 20, 20), (240, 210, 160)]
        labels, lum = index_source(working, fg_pal)

        # Construct a 48x64 face with a 1-pixel gap at (12, 12) along the diagonal (10,10)..(14,14)
        face = np.full((FE4_HEIGHT, FE4_WIDTH), 2, dtype=np.uint8)
        fill = np.full((FE4_HEIGHT, FE4_WIDTH), 2, dtype=np.uint8)
        for i in range(6, 19):
            if i != 12:
                face[i, i] = 1
        repair_connected_ink(working, labels, lum, face, fg_pal, fill)
        self.assertEqual(int(face[12, 12]), 1)

    def test_bg_key_flood_fill_preserves_interior(self):
        # Solid navy background with matching navy hair accent inside the head
        img = _draw_synthetic_bust(768, 1024, bg_rgba=(10, 20, 90, 255))
        arr = np.array(img, dtype=np.uint8)
        # Paint an interior pixel inside the enclosed head with exact same navy color
        arr[350, 384] = (10, 20, 90, 255)
        keyed = apply_bg_key(arr, bg_key="auto", tolerance=20)
        self.assertEqual(int(keyed[0, 0, 3]), 0)
        self.assertEqual(int(keyed[350, 384, 3]), 255)

    def test_pack_fe4_sheet_and_portrait_pack_round_trip(self):
        bust = _draw_synthetic_bust(384, 512)
        rgba = np.asarray(bust, dtype=np.uint8)
        working, win = crop_and_prepare(rgba, work_scale=2.0)
        _, rgb16 = build_palette(working, mode="fe4-skin")
        face, _ = rasterize_fe4_portrait(bust, rgb16, window=win, work_scale=2.0)
        sheet = pack_fe4_sheet(face, rgb16)
        self.assertEqual(sheet.size, (SHEET_WIDTH, SHEET_HEIGHT))
        self.assertEqual(sheet.mode, "P")

        with tempfile.TemporaryDirectory() as tmp:
            png_path = os.path.join(tmp, "TestUnit.png")
            sheet.save(png_path)
            raw_4bpp = portrait_pack.portrait_to_bpp(png_path)
            self.assertEqual(len(raw_4bpp), portrait_pack.PORTRAIT_BYTES)

            # Verify top-right 32x32 is strictly index 0
            px = Image.open(png_path).load()
            for y in range(32):
                for x in range(48, SHEET_WIDTH):
                    self.assertEqual(px[x, y], 0)

            # Round-trip back via bpp_to_portrait
            unpacked = portrait_pack.bpp_to_portrait(raw_4bpp, rgb16)
            self.assertTrue(np.array_equal(np.asarray(unpacked), np.asarray(Image.open(png_path))))


class TestCLI(unittest.TestCase):
    def test_init_generate_render_recrop_install(self):
        with tempfile.TemporaryDirectory() as tmp:
            ws = os.path.join(tmp, "seliph_ws")
            out_dir = os.path.join(tmp, "out")
            recrop_dir = os.path.join(tmp, "recrop")

            self.assertEqual(cli_main(["init", "Seliph", "--out-dir", ws]), 0)
            recipe_path = os.path.join(ws, "recipe.json")
            self.assertTrue(os.path.isfile(recipe_path))
            self.assertTrue(os.path.isfile(os.path.join(ws, "prompt.txt")))
            self.assertTrue(os.path.isfile(os.path.join(ws, "vanilla_ref.png")))

            self.assertEqual(cli_main(["generate", recipe_path, "--use-ref", "--dry-run"]), 0)

            # Supply synthetic cel at source.png
            _draw_synthetic_bust(768, 1024).save(os.path.join(ws, "source.png"))
            self.assertEqual(cli_main(["render", recipe_path, out_dir]), 0)

            rendered_png = os.path.join(out_dir, "Seliph.png")
            self.assertTrue(os.path.isfile(rendered_png))
            self.assertTrue(os.path.isfile(os.path.join(out_dir, "proof.png")))
            self.assertTrue(os.path.isfile(os.path.join(out_dir, "palette.asm")))
            self.assertTrue(os.path.isfile(os.path.join(out_dir, "manifest.json")))

            with open(os.path.join(out_dir, "manifest.json"), encoding="utf-8") as fh:
                manifest = json.load(fh)
            self.assertEqual(manifest["name"], "Seliph")
            self.assertEqual(len(manifest["bgr555Palette"]), 16)

            self.assertEqual(cli_main(["recrop", recipe_path, rendered_png, recrop_dir]), 0)
            self.assertTrue(os.path.isfile(os.path.join(recrop_dir, "proof.png")))

            self.assertEqual(cli_main(["install", rendered_png, "Seliph", "--dry-run"]), 0)

    def test_generate_external_ref_dry_run(self):
        import contextlib
        import io

        with tempfile.TemporaryDirectory() as tmp:
            ws = os.path.join(tmp, "custom_ws")
            custom_ref = os.path.join(tmp, "external_art.png")
            _draw_synthetic_bust(256, 256).save(custom_ref)
            self.assertEqual(
                cli_main(["init", "CustomHero", "--out-dir", ws, "--description", "a noble knight"]),
                0,
            )
            self.assertFalse(os.path.exists(os.path.join(ws, "vanilla_ref.png")))
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                rc = cli_main(["generate", os.path.join(ws, "recipe.json"), "--ref", custom_ref, "--dry-run"])
            self.assertEqual(rc, 0)
            out = buf.getvalue()
            self.assertIn("-i", out)
            self.assertIn("external_art.png", out)
            with open(os.path.join(ws, "prompt.txt"), encoding="utf-8") as fh:
                self.assertIn("a noble knight", fh.read())


if __name__ == "__main__":
    unittest.main()
