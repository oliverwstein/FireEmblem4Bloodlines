"""SNES BGR555 palette quantization, PortraitPalettes.asm I/O, and palette building."""

from __future__ import annotations

import math
import os
import re
from typing import Iterable, Sequence

import numpy as np
from PIL import Image

from . import BG_BGR555

FE4_OUTLINE_BGR555 = (3, 3, 3)
FE4_SKIN_RAMP_BGR555 = (
    (31, 27, 17),
    (29, 24, 16),
    (26, 20, 12),
    (18, 12, 5),
    (10, 6, 0),
)

_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DEFAULT_ASM_PATH = os.path.join(_ROOT, "data", "portraits", "PortraitPalettes.asm")

_LABEL_RE = re.compile(r"^(aPortraitPalette\w+)\b")
_BGR555_RE = re.compile(r"bgr555\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*\)")


def clamp_5bit(value: int) -> int:
    """Clamp an integer channel to SNES 5-bit range 0..31."""
    return max(0, min(31, int(value)))


def rgb_to_bgr555(rgb: Sequence[int]) -> tuple[int, int, int]:
    """Quantize an 8-bit RGB triplet to SNES 5-bit (r, g, b) in 0..31."""
    return tuple(clamp_5bit(round(int(c) * 31 / 255)) for c in rgb[:3])  # type: ignore[return-value]


def bgr555_to_rgb(bgr555: Sequence[int]) -> tuple[int, int, int]:
    """Expand a 5-bit BGR555 triplet (r, g, b) to 8-bit RGB matching tools/portraits.py."""
    return tuple((clamp_5bit(c) * 255) // 31 for c in bgr555[:3])  # type: ignore[return-value]


def weighted_color_distance(rgb_a: Sequence[int], rgb_b: Sequence[int]) -> float:
    """Perceptual RGB squared distance (2*dR^2 + 4*dG^2 + 3*dB^2)."""
    dr = int(rgb_a[0]) - int(rgb_b[0])
    dg = int(rgb_a[1]) - int(rgb_b[1])
    db = int(rgb_a[2]) - int(rgb_b[2])
    return float(2 * dr * dr + 4 * dg * dg + 3 * db * db)


def parse_portrait_palettes_asm(asm_path: str | None = None) -> dict[str, list[tuple[int, int, int]]]:
    """Parse all 16-color bgr555 palettes from data/portraits/PortraitPalettes.asm."""
    path = asm_path or DEFAULT_ASM_PATH
    palettes: dict[str, list[tuple[int, int, int]]] = {}
    current_label: str | None = None
    current_colors: list[tuple[int, int, int]] = []

    with open(path, encoding="utf-8") as fh:
        for raw_line in fh:
            code = raw_line.split(";", 1)[0].strip()
            if not code:
                continue
            label_match = _LABEL_RE.match(code)
            if label_match:
                if current_label and len(current_colors) == 16:
                    palettes[current_label] = current_colors
                current_label = label_match.group(1)
                current_colors = []
                continue
            if current_label:
                for m in _BGR555_RE.finditer(code):
                    current_colors.append((int(m.group(1)), int(m.group(2)), int(m.group(3))))
                if len(current_colors) >= 16:
                    palettes[current_label] = current_colors[:16]
                    current_label = None
                    current_colors = []

    if current_label and len(current_colors) == 16:
        palettes[current_label] = current_colors
    return palettes


def load_vanilla_palette(
    name_or_label: str, asm_path: str | None = None
) -> tuple[list[tuple[int, int, int]], list[tuple[int, int, int]]]:
    """Load a vanilla 16-color portrait palette as (bgr555_list, rgb_list)."""
    palettes = parse_portrait_palettes_asm(asm_path)
    key = name_or_label.strip()
    if key in palettes:
        bgr = palettes[key]
        return bgr, [bgr555_to_rgb(c) for c in bgr]

    normalized = key.lower()
    if not normalized.startswith("aportraitpalette"):
        candidate = f"aportraitpalette{normalized}"
    else:
        candidate = normalized

    for label, bgr in palettes.items():
        if label.lower() == candidate or label.lower() == normalized:
            return bgr, [bgr555_to_rgb(c) for c in bgr]

    raise KeyError(f"Vanilla portrait palette not found: {name_or_label!r}")


def format_asm_palette(label: str, bgr555_colors: Sequence[Sequence[int]]) -> str:
    """Format a 16-color BGR555 palette into PortraitPalettes.asm .word lines."""
    if len(bgr555_colors) != 16:
        raise ValueError(f"Expected 16 palette colors, got {len(bgr555_colors)}")
    entries = [
        f"bgr555({clamp_5bit(r):2d}, {clamp_5bit(g):2d}, {clamp_5bit(b):2d})"
        for r, g, b in bgr555_colors
    ]
    line1 = "  .word " + ", ".join(entries[:8])
    line2 = "  .word " + ", ".join(entries[8:])
    return f"{label}\n{line1}\n{line2}\n"


def group_portrait_palette(
    candidates_with_counts: Iterable[tuple[tuple[int, int, int], int]],
    max_colors: int = 15,
    reserved: Iterable[tuple[int, int, int]] = (),
) -> list[tuple[int, int, int]]:
    """Merge low-support BGR555 swatches via weighted RGB distance, preserving reserved colors."""
    reserved_set = {tuple(int(v) for v in c[:3]) for c in reserved}
    if len(reserved_set) > max_colors:
        raise ValueError("Reserved palette size exceeds max_colors")

    merged_counts: dict[tuple[int, int, int], int] = {}
    for color, count in candidates_with_counts:
        key = (clamp_5bit(color[0]), clamp_5bit(color[1]), clamp_5bit(color[2]))
        merged_counts[key] = merged_counts.get(key, 0) + max(0, int(count))

    for res in reserved_set:
        merged_counts.setdefault(res, 1)

    groups = [
        {
            "bgr": color,
            "rgb": bgr555_to_rgb(color),
            "count": count,
            "reserved": color in reserved_set,
        }
        for color, count in merged_counts.items()
    ]

    while len(groups) > max_colors:
        minimum = float("inf")
        src_idx = -1
        dst_idx = -1
        for i, swatch in enumerate(groups):
            if swatch["reserved"]:
                continue
            for j, candidate in enumerate(groups):
                if i == j:
                    continue
                if not candidate["reserved"] and swatch["count"] > candidate["count"]:
                    continue
                cost = weighted_color_distance(swatch["rgb"], candidate["rgb"]) * (
                    2.0 + math.sqrt(swatch["count"])
                )
                if cost < minimum:
                    minimum = cost
                    src_idx = i
                    dst_idx = j
        if src_idx < 0 or dst_idx < 0:
            raise ValueError("Unable to reduce palette below reserved count")
        groups[dst_idx]["count"] += groups[src_idx]["count"]
        groups.pop(src_idx)

    # Order: reserved first (in a stable luminance/input order), then remaining by count descending
    groups.sort(key=lambda g: (0 if g["reserved"] else 1, -g["count"], g["bgr"]))
    return [g["bgr"] for g in groups]


def _extract_candidates(working_rgba: np.ndarray, max_initial: int = 36) -> list[tuple[tuple[int, int, int], int]]:
    """Quantize opaque pixels to BGR555 candidate swatches with pixel counts."""
    alpha_mask = working_rgba[:, :, 3] >= 128
    opaque_rgb = working_rgba[alpha_mask][:, :3]
    if opaque_rgb.shape[0] == 0:
        raise ValueError("Source image has no opaque pixels for palette extraction")

    # Pillow median-cut quantization on a compact 1D-height strip of opaque pixels
    strip = Image.fromarray(opaque_rgb.reshape(1, -1, 3), mode="RGB")
    quantized = strip.quantize(colors=max_initial, method=Image.Quantize.MEDIANCUT)
    raw_pal = quantized.getpalette() or []
    indices = np.asarray(quantized, dtype=np.int32).ravel()
    counts_by_idx = np.bincount(indices, minlength=max_initial)

    bgr_counts: dict[tuple[int, int, int], int] = {}
    for idx, count in enumerate(counts_by_idx):
        if count <= 0 or (idx * 3 + 2) >= len(raw_pal):
            continue
        rgb = (raw_pal[idx * 3], raw_pal[idx * 3 + 1], raw_pal[idx * 3 + 2])
        bgr = rgb_to_bgr555(rgb)
        bgr_counts[bgr] = bgr_counts.get(bgr, 0) + int(count)

    # Ensure darkest ink and brightest highlight extremes from the raw image survive median-cut.
    lums = 54.0 * opaque_rgb[:, 0] + 183.0 * opaque_rgb[:, 1] + 19.0 * opaque_rgb[:, 2]
    darkest_bgr = rgb_to_bgr555(opaque_rgb[int(np.argmin(lums))])
    brightest_bgr = rgb_to_bgr555(opaque_rgb[int(np.argmax(lums))])
    bgr_counts.setdefault(darkest_bgr, 1)
    bgr_counts.setdefault(brightest_bgr, 1)

    return list(bgr_counts.items())


def build_palette(
    working_rgba: np.ndarray | None,
    mode: str = "fe4-skin",
    vanilla_name: str | None = None,
    custom_palette: Sequence[Sequence[int]] | None = None,
    palette_format: str = "rgb",
    asm_path: str | None = None,
) -> tuple[list[tuple[int, int, int]], list[tuple[int, int, int]]]:
    """Build a 16-entry FE4 portrait palette as (bgr555_16, rgb_16) with BG_BGR555 at index 0."""
    if mode == "vanilla":
        if not vanilla_name:
            raise ValueError("paletteMode='vanilla' requires 'vanillaPalette' or character name")
        return load_vanilla_palette(vanilla_name, asm_path=asm_path)

    if mode == "custom":
        if not custom_palette:
            raise ValueError("paletteMode='custom' requires a non-empty 'palette' list")
        converted: list[tuple[int, int, int]] = []
        for entry in custom_palette:
            if len(entry) != 3:
                raise ValueError(f"Expected 3-channel color, got {entry!r}")
            bgr = (
                tuple(clamp_5bit(c) for c in entry)  # type: ignore[misc]
                if palette_format == "bgr555"
                else rgb_to_bgr555(entry)
            )
            converted.append(bgr)  # type: ignore[arg-type]

        if len(converted) == 16:
            bgr16 = list(converted)
        else:
            deduped: list[tuple[int, int, int]] = []
            for c in converted:
                if c != BG_BGR555 and c not in deduped:
                    deduped.append(c)
            if len(deduped) > 15:
                raise ValueError("Custom palette has more than 15 foreground colors")
            bgr16 = [BG_BGR555] + deduped
            while len(bgr16) < 16:
                bgr16.append((0, 0, 0))
        return bgr16, [bgr555_to_rgb(c) for c in bgr16]

    if mode not in ("fe4-skin", "auto"):
        raise ValueError(f"Unsupported palette mode: {mode!r}")
    if working_rgba is None:
        raise ValueError(f"paletteMode={mode!r} requires working_rgba")

    candidates = _extract_candidates(working_rgba, max_initial=36)
    reserved: tuple[tuple[int, int, int], ...] = ()
    if mode == "fe4-skin":
        reserved = (FE4_OUTLINE_BGR555, *FE4_SKIN_RAMP_BGR555)

    fg_bgr = group_portrait_palette(candidates, max_colors=15, reserved=reserved)
    fg_bgr = [c for c in fg_bgr if c != BG_BGR555][:15]
    bgr16 = [BG_BGR555] + fg_bgr
    while len(bgr16) < 16:
        bgr16.append((0, 0, 0))
    return bgr16, [bgr555_to_rgb(c) for c in bgr16]
