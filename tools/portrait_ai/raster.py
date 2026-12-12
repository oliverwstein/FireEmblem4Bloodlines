"""Connected-ink FE4 portrait rasterizer adapted from Polyglobe's ai-portrait-workflow."""

from __future__ import annotations

from collections import deque
from typing import Any, Sequence

import numpy as np
from PIL import Image

from . import FE4_HEIGHT, FE4_WIDTH, MOUTH_BOX, SHEET_HEIGHT, SHEET_WIDTH

SAMPLES_PER_AXIS = 5
MAX_OUTLINE_LUMINANCE = 64.0
MAX_INK_LUMINANCE = 106.0
MIN_INK_CONTRAST = 32.0

_NEIGHBORS_8 = [
    (-1, -1), (0, -1), (1, -1),
    (-1, 0),           (1, 0),
    (-1, 1),  (0, 1),  (1, 1),
]
_ACROSS_STROKE = [(1, 0), (0, 1), (1, 1), (1, -1)]


def ink_luminance(rgb: Sequence[float] | np.ndarray) -> float:
    """Compute perceptual luminance matching Polyglobe's (54*R + 183*G + 19*B) / 256."""
    return (54.0 * float(rgb[0]) + 183.0 * float(rgb[1]) + 19.0 * float(rgb[2])) / 256.0


def _parse_bg_color(bg_key: Any, rgba_array: np.ndarray) -> tuple[int, int, int]:
    if bg_key == "auto":
        h, w = rgba_array.shape[:2]
        corners = [
            rgba_array[0, 0, :3],
            rgba_array[0, w - 1, :3],
            rgba_array[h - 1, 0, :3],
            rgba_array[h - 1, w - 1, :3],
        ]
        # Pick the median corner color to be robust to one noisy corner.
        med = np.median(np.stack(corners, axis=0), axis=0)
        return int(med[0]), int(med[1]), int(med[2])
    if isinstance(bg_key, str):
        s = bg_key.strip().lstrip("#")
        if len(s) != 6:
            raise ValueError(f"Expected #RRGGBB hex color for bgKey, got {bg_key!r}")
        return int(s[0:2], 16), int(s[2:4], 16), int(s[4:6], 16)
    if isinstance(bg_key, (list, tuple)) and len(bg_key) == 3:
        return int(bg_key[0]), int(bg_key[1]), int(bg_key[2])
    raise ValueError(f"Unsupported bgKey value: {bg_key!r}")


def apply_bg_key(
    rgba_array: np.ndarray, bg_key: Any = None, tolerance: float = 28.0
) -> np.ndarray:
    """Border flood-fill chroma key: clears connected border pixels matching bg_key."""
    if not bg_key:
        return rgba_array
    out = rgba_array.copy()
    h, w = out.shape[:2]
    target = np.array(_parse_bg_color(bg_key, out), dtype=np.float32)
    rgb = out[:, :, :3].astype(np.float32)
    dist = np.linalg.norm(rgb - target, axis=2)
    eligible = (dist <= float(tolerance)) & (out[:, :, 3] > 0)

    visited = np.zeros((h, w), dtype=bool)
    queue: deque[tuple[int, int]] = deque()

    for x in range(w):
        if eligible[0, x] and not visited[0, x]:
            visited[0, x] = True
            queue.append((0, x))
        if eligible[h - 1, x] and not visited[h - 1, x]:
            visited[h - 1, x] = True
            queue.append((h - 1, x))
    for y in range(h):
        if eligible[y, 0] and not visited[y, 0]:
            visited[y, 0] = True
            queue.append((y, 0))
        if eligible[y, w - 1] and not visited[y, w - 1]:
            visited[y, w - 1] = True
            queue.append((y, w - 1))

    while queue:
        cy, cx = queue.popleft()
        out[cy, cx, 3] = 0
        for dy, dx in ((-1, 0), (1, 0), (0, -1), (0, 1)):
            ny, nx = cy + dy, cx + dx
            if 0 <= ny < h and 0 <= nx < w and not visited[ny, nx] and eligible[ny, nx]:
                visited[ny, nx] = True
                queue.append((ny, nx))
    return out


def auto_bust_window(rgba_array: np.ndarray) -> dict[str, int]:
    """Compute a 3:4 sourceWindowInPixels centered on opaque pixels with ~6% headroom."""
    h, w = rgba_array.shape[:2]
    ys, xs = np.where(rgba_array[:, :, 3] >= 128)
    if len(xs) == 0:
        # Fallback to centered 3:4 window of the full canvas.
        win_w = min(w, (h * 3) // 4)
        win_h = (win_w * 4) // 3
        return {
            "x": (w - win_w) // 2,
            "y": (h - win_h) // 2,
            "width": max(3, win_w),
            "height": max(4, win_h),
        }

    min_x, max_x = int(xs.min()), int(xs.max())
    min_y, max_y = int(ys.min()), int(ys.max())
    box_w = max_x - min_x + 1
    box_h = max_y - min_y + 1

    # Add ~6% headroom above top of hair/head, align bottom to opaque bottom edge.
    headroom = max(1, round(box_h * 0.06))
    win_h = max(4, box_h + headroom)
    win_w = max(3, round(win_h * FE4_WIDTH / FE4_HEIGHT))
    if win_w < box_w:
        win_w = box_w
        win_h = round(win_w * FE4_HEIGHT / FE4_WIDTH)

    center_x = (min_x + max_x + 1) / 2.0
    win_x = round(center_x - win_w / 2.0)
    win_y = (max_y + 1) - win_h
    return {
        "x": int(win_x),
        "y": int(win_y),
        "width": int(win_w),
        "height": int(win_h),
    }


def _crop_with_transparent_pad(rgba_array: np.ndarray, window: dict[str, int]) -> np.ndarray:
    """Crop window from rgba_array, padding out-of-bounds areas with transparent zero."""
    src_h, src_w = rgba_array.shape[:2]
    wx, wy, ww, wh = int(window["x"]), int(window["y"]), int(window["width"]), int(window["height"])
    if ww <= 0 or wh <= 0:
        raise ValueError(f"Window dimensions must be positive, got {window}")

    out = np.zeros((wh, ww, 4), dtype=np.uint8)
    sx0 = max(0, wx)
    sy0 = max(0, wy)
    sx1 = min(src_w, wx + ww)
    sy1 = min(src_h, wy + wh)
    if sx0 < sx1 and sy0 < sy1:
        dx0 = sx0 - wx
        dy0 = sy0 - wy
        out[dy0 : dy0 + (sy1 - sy0), dx0 : dx0 + (sx1 - sx0)] = rgba_array[sy0:sy1, sx0:sx1]
    return out


def _premultiplied_lanczos_resize(rgba_array: np.ndarray, target_w: int, target_h: int) -> np.ndarray:
    """Downscale RGBA with premultiplied alpha using Lanczos to avoid dark/light halo fringes."""
    arr = rgba_array.astype(np.float32)
    alpha = arr[:, :, 3:4] / 255.0
    premul_rgb = np.clip(np.round(arr[:, :, :3] * alpha), 0, 255).astype(np.uint8)
    alpha_u8 = rgba_array[:, :, 3]

    rgb_img = Image.fromarray(premul_rgb, mode="RGB").resize(
        (target_w, target_h), Image.Resampling.LANCZOS
    )
    a_img = Image.fromarray(alpha_u8, mode="L").resize(
        (target_w, target_h), Image.Resampling.LANCZOS
    )

    out_rgb = np.asarray(rgb_img, dtype=np.float32)
    out_a = np.asarray(a_img, dtype=np.float32)
    out = np.zeros((target_h, target_w, 4), dtype=np.uint8)
    nonzero = out_a > 0
    scale = np.where(nonzero, 255.0 / np.maximum(out_a, 1.0), 0.0)
    out[:, :, :3] = np.clip(np.round(out_rgb * scale[:, :, None]), 0, 255).astype(np.uint8)
    out[:, :, 3] = np.clip(np.round(out_a), 0, 255).astype(np.uint8)
    return out


def crop_and_prepare(
    rgba_array: np.ndarray, window: dict[str, int] | None = None, work_scale: float = 2.0
) -> tuple[np.ndarray, dict[str, int]]:
    """Crop bust window and pre-downscale to working resolution (default 96x128)."""
    resolved = dict(window) if window is not None else auto_bust_window(rgba_array)
    cropped = _crop_with_transparent_pad(rgba_array, resolved)
    work_w = max(FE4_WIDTH, round(FE4_WIDTH * float(work_scale)))
    work_h = max(FE4_HEIGHT, round(FE4_HEIGHT * float(work_scale)))
    if cropped.shape[1] > work_w or cropped.shape[0] > work_h:
        cropped = _premultiplied_lanczos_resize(cropped, work_w, work_h)
    return cropped, resolved


def index_source(
    working_rgba: np.ndarray, fg_palette_rgb: Sequence[Sequence[int]]
) -> tuple[np.ndarray, np.ndarray]:
    """Map alpha < 128 to 0 and opaque pixels to 1..N nearest palette colors."""
    h, w = working_rgba.shape[:2]
    labels = np.zeros((h, w), dtype=np.uint8)
    luminance = np.zeros((h, w), dtype=np.float32)
    opaque = working_rgba[:, :, 3] >= 128
    if not np.any(opaque):
        return labels, luminance

    pal = np.asarray(fg_palette_rgb, dtype=np.float32)  # (N, 3)
    rgb = working_rgba[opaque][:, :3].astype(np.float32)  # (M, 3)
    diff = rgb[:, None, :] - pal[None, :, :]  # (M, N, 3)
    dist = 2.0 * diff[:, :, 0] ** 2 + 4.0 * diff[:, :, 1] ** 2 + 3.0 * diff[:, :, 2] ** 2
    best = np.argmin(dist, axis=1).astype(np.uint8) + 1
    labels[opaque] = best
    luminance[opaque] = (54.0 * rgb[:, 0] + 183.0 * rgb[:, 1] + 19.0 * rgb[:, 2]) / 256.0
    return labels, luminance


def find_dark_strokes(labels: np.ndarray, luminance: np.ndarray) -> np.ndarray:
    """Detect narrow dark strokes bordered by brighter opaque pixels on both sides."""
    h, w = labels.shape
    support = np.zeros((h, w), dtype=np.float32)
    if h < 5 or w < 5:
        return support

    center_lbl = labels[2 : h - 2, 2 : w - 2]
    center_lum = luminance[2 : h - 2, 2 : w - 2]
    opaque_center = center_lbl != 0
    max_contrast = np.zeros_like(center_lum)

    for dx, dy in _ACROSS_STROKE:
        l1 = labels[2 - dy : h - 2 - dy, 2 - dx : w - 2 - dx]
        l2 = labels[2 - 2 * dy : h - 2 - 2 * dy, 2 - 2 * dx : w - 2 - 2 * dx]
        r1 = labels[2 + dy : h - 2 + dy, 2 + dx : w - 2 + dx]
        r2 = labels[2 + 2 * dy : h - 2 + 2 * dy, 2 + 2 * dx : w - 2 + 2 * dx]
        valid = opaque_center & (l1 != 0) & (l2 != 0) & (r1 != 0) & (r2 != 0)

        bright_left = np.maximum(
            luminance[2 - dy : h - 2 - dy, 2 - dx : w - 2 - dx],
            luminance[2 - 2 * dy : h - 2 - 2 * dy, 2 - 2 * dx : w - 2 - 2 * dx],
        )
        bright_right = np.maximum(
            luminance[2 + dy : h - 2 + dy, 2 + dx : w - 2 + dx],
            luminance[2 + 2 * dy : h - 2 + 2 * dy, 2 + 2 * dx : w - 2 + 2 * dx],
        )
        contrast = np.where(valid, np.minimum(bright_left, bright_right) - center_lum, 0.0)
        max_contrast = np.maximum(max_contrast, contrast)

    support[2 : h - 2, 2 : w - 2] = np.clip((max_contrast - 21.0) / 36.0, 0.0, 1.0)
    return support


def supersample_to_fe4(
    labels: np.ndarray,
    luminance: np.ndarray,
    stroke: np.ndarray,
    fg_palette_rgb: Sequence[Sequence[int]],
    stroke_weight: float = 1.0,
) -> tuple[np.ndarray, np.ndarray]:
    """5x5 supersampling onto 48x64 with stroke-boosted voting and binary coverage."""
    src_h, src_w = labels.shape
    num_fg = len(fg_palette_rgb)
    pal_levels = np.array([ink_luminance(c) for c in fg_palette_rgb], dtype=np.float32)

    face = np.zeros((FE4_HEIGHT, FE4_WIDTH), dtype=np.uint8)
    fill_labels = np.zeros((FE4_HEIGHT, FE4_WIDTH), dtype=np.uint8)

    for y in range(FE4_HEIGHT):
        for x in range(FE4_WIDTH):
            votes = np.zeros(num_fg, dtype=np.float32)
            opaque_samples = 0
            for sy in range(SAMPLES_PER_AXIS):
                src_y = int(np.floor((y + (sy + 0.5) / SAMPLES_PER_AXIS) * src_h / FE4_HEIGHT))
                if src_y < 0 or src_y >= src_h:
                    continue
                for sx in range(SAMPLES_PER_AXIS):
                    src_x = int(np.floor((x + (sx + 0.5) / SAMPLES_PER_AXIS) * src_w / FE4_WIDTH))
                    if src_x < 0 or src_x >= src_w:
                        continue
                    lbl = int(labels[src_y, src_x])
                    if lbl == 0:
                        continue
                    opaque_samples += 1
                    votes[lbl - 1] += 1.0 + float(stroke_weight) * float(stroke[src_y, src_x])

            if 2 * opaque_samples < SAMPLES_PER_AXIS * SAMPLES_PER_AXIS:
                continue

            selected_idx = int(np.argmax(votes))
            face[y, x] = selected_idx + 1
            if pal_levels[selected_idx] <= MAX_INK_LUMINANCE:
                fill_vote = 4.0
                for lbl_idx in range(num_fg):
                    if votes[lbl_idx] <= fill_vote:
                        continue
                    if pal_levels[lbl_idx] < pal_levels[selected_idx] + MIN_INK_CONTRAST:
                        continue
                    fill_vote = float(votes[lbl_idx])
                    fill_labels[y, x] = lbl_idx + 1

    return face, fill_labels


def _dark_ridges(working_rgba: np.ndarray, luminance: np.ndarray) -> np.ndarray:
    """Find dark ridge pixels in the working source image that have bright interior contrast."""
    h, w = luminance.shape
    ridge = np.zeros((h, w), dtype=np.uint8)
    alpha_ok = working_rgba[:, :, 3] >= 128
    for y in range(3, h - 3):
        for x in range(3, w - 3):
            if not alpha_ok[y, x]:
                continue
            center = float(luminance[y, x])
            if center > MAX_INK_LUMINANCE:
                continue
            for dx, dy in _ACROSS_STROKE:
                left = 0.0
                right = 0.0
                left_clear = False
                right_clear = False
                for dist in (1, 2, 3):
                    ay, ax = y - dy * dist, x - dx * dist
                    by, bx = y + dy * dist, x + dx * dist
                    if alpha_ok[ay, ax]:
                        left = max(left, float(luminance[ay, ax]) - center)
                    else:
                        left_clear = True
                    if alpha_ok[by, bx]:
                        right = max(right, float(luminance[by, bx]) - center)
                    else:
                        right_clear = True
                if (left >= MIN_INK_CONTRAST and (right >= MIN_INK_CONTRAST or right_clear)) or (
                    right >= MIN_INK_CONTRAST and left_clear
                ):
                    ridge[y, x] = 1
                    break
    return ridge


def _remove_diagonal_doubles(
    pixels: dict[tuple[int, int], dict[str, Any]],
    face: np.ndarray,
    fill_labels: np.ndarray,
) -> None:
    """Drop weak 1-support spurs adjacent to clean 45-degree ink runs."""
    for (x, y), node in pixels.items():
        fill = int(fill_labels[y, x])
        if not node["ink"] or fill == 0 or node["support"] != 1:
            continue
        adj = [n for n in node["adjacent"] if n["ink"]]
        if len(adj) != 2:
            continue
        a, b = adj
        dx = b["x"] - a["x"]
        dy = b["y"] - a["y"]
        if abs(dx) != 1 or abs(dy) != 1:
            continue
        before = (a["x"] - dx, a["y"] - dy)
        after = (b["x"] + dx, b["y"] + dy)
        if not pixels.get(before, {}).get("ink") or not pixels.get(after, {}).get("ink"):
            continue
        face[y, x] = fill
        node["ink"] = False


def _uf_root(node: dict[str, Any]) -> dict[str, Any]:
    while node["parent"] is not node:
        node = node["parent"]
    return node


def _uf_join(a: dict[str, Any], b: dict[str, Any]) -> None:
    ra, rb = _uf_root(a), _uf_root(b)
    if ra is rb:
        return
    if ra["size"] < rb["size"]:
        ra["parent"] = rb
        rb["size"] += ra["size"]
    else:
        rb["parent"] = ra
        ra["size"] += rb["size"]


def _repair_component(
    pixels: dict[tuple[int, int], dict[str, Any]],
    face: np.ndarray,
    pal_levels: np.ndarray,
    fill_labels: np.ndarray,
) -> None:
    for (x, y), node in pixels.items():
        node["parent"] = node
        node["size"] = 1
        node["adjacent"] = [
            pixels[(x + dx, y + dy)]
            for dx, dy in _NEIGHBORS_8
            if (x + dx, y + dy) in pixels
        ]
        lbl = int(face[y, x])
        level = float(pal_levels[lbl - 1]) if lbl > 0 else 255.0
        node["ink"] = level <= min(MAX_INK_LUMINANCE, node["level"] + 14.0)
        node["has_contrast"] = (level - node["level"]) >= MIN_INK_CONTRAST

    _remove_diagonal_doubles(pixels, face, fill_labels)

    for node in pixels.values():
        if not node["ink"]:
            continue
        for adj in node["adjacent"]:
            if adj["ink"]:
                _uf_join(node, adj)

    gaps = sorted(
        (n for n in pixels.values() if not n["ink"] and n["has_contrast"]),
        key=lambda n: (-n["support"], n["y"] * FE4_WIDTH + n["x"]),
    )
    for node in gaps:
        ends = [c for c in node["links"] if c["ink"]]
        if len(ends) < 2:
            continue
        first_root = _uf_root(ends[0])
        if not any(_uf_root(c) is not first_root for c in ends[1:]):
            continue
        face[node["y"], node["x"]] = node["label"]
        node["ink"] = True
        for adj in node["adjacent"]:
            if adj["ink"]:
                _uf_join(node, adj)


def repair_connected_ink(
    working_rgba: np.ndarray,
    labels: np.ndarray,
    luminance: np.ndarray,
    face: np.ndarray,
    fg_palette_rgb: Sequence[Sequence[int]],
    fill_labels: np.ndarray,
) -> None:
    """Trace source dark-ridge components and reconnect broken 1-px stroke gaps on 48x64."""
    src_h, src_w = labels.shape
    ridge = _dark_ridges(working_rgba, luminance)
    pal_levels = np.array([ink_luminance(c) for c in fg_palette_rgb], dtype=np.float32)

    for sy in range(src_h):
        for sx in range(src_w):
            if not ridge[sy, sx]:
                continue
            ridge[sy, sx] = 0
            queue: deque[tuple[int, int]] = deque([(sx, sy)])
            pixels: dict[tuple[int, int], dict[str, Any]] = {}
            projected: dict[tuple[int, int], dict[str, Any]] = {}

            while queue:
                cx, cy = queue.popleft()
                src_neighbors = [
                    (cx + dx, cy + dy)
                    for dx, dy in _NEIGHBORS_8
                    if 0 <= cx + dx < src_w and 0 <= cy + dy < src_h
                ]
                for nx, ny in src_neighbors:
                    if ridge[ny, nx]:
                        ridge[ny, nx] = 0
                        queue.append((nx, ny))

                tx = int(np.floor((cx + 0.5) * FE4_WIDTH / src_w))
                ty = int(np.floor((cy + 0.5) * FE4_HEIGHT / src_h))
                if not (0 <= tx < FE4_WIDTH and 0 <= ty < FE4_HEIGHT):
                    continue
                if face[ty, tx] == 0:
                    continue

                lbl = int(labels[cy, cx])
                if lbl == 0:
                    continue
                level = float(pal_levels[lbl - 1])
                if level > MAX_INK_LUMINANCE:
                    continue

                node = pixels.get((tx, ty))
                if node is None:
                    node = {
                        "x": tx,
                        "y": ty,
                        "label": lbl,
                        "level": level,
                        "support": 0,
                        "links": set(),
                    }
                    pixels[(tx, ty)] = node
                node["support"] += 1
                if level < node["level"]:
                    node["label"] = lbl
                    node["level"] = level
                projected[(cx, cy)] = node

                for npos in src_neighbors:
                    other = projected.get(npos)
                    if other is not None and other is not node:
                        node["links"].add(id(other))
                        other["links"].add(id(node))

            if len(pixels) >= 3:
                # Resolve stored link IDs back to node dicts before repair.
                by_id = {id(n): n for n in pixels.values()}
                for n in pixels.values():
                    n["links"] = [by_id[lid] for lid in n["links"]]
                _repair_component(pixels, face, pal_levels, fill_labels)


def connect_portrait_outline(
    face: np.ndarray, fg_palette_rgb: Sequence[Sequence[int]]
) -> None:
    """Close small ink gaps along interior silhouette boundaries (ignoring frame edges)."""
    h, w = face.shape
    pal_levels = np.array([ink_luminance(c) for c in fg_palette_rgb], dtype=np.float32)

    # 0 = not silhouette, 1 = outlineGap, 2 = outlineInk
    silhouette = np.zeros((h, w), dtype=np.uint8)
    for y in range(h):
        for x in range(w):
            lbl = int(face[y, x])
            if lbl == 0:
                continue
            # Only interior transparent neighbors count; do NOT outline bust crop edges.
            borders_interior_bg = (
                (x > 0 and face[y, x - 1] == 0)
                or (x < w - 1 and face[y, x + 1] == 0)
                or (y > 0 and face[y - 1, x] == 0)
                or (y < h - 1 and face[y + 1, x] == 0)
            )
            if borders_interior_bg:
                silhouette[y, x] = 2 if pal_levels[lbl - 1] <= MAX_OUTLINE_LUMINANCE else 1

    visited = np.zeros((h, w), dtype=bool)
    for sy in range(h):
        for sx in range(w):
            if silhouette[sy, sx] == 0 or visited[sy, sx]:
                continue
            visited[sy, sx] = True
            contour: list[tuple[int, int]] = [(sx, sy)]
            ink: list[tuple[int, int]] = []
            idx = 0
            while idx < len(contour):
                cx, cy = contour[idx]
                idx += 1
                if silhouette[cy, cx] == 2:
                    ink.append((cx, cy))
                for dx, dy in _NEIGHBORS_8:
                    nx, ny = cx + dx, cy + dy
                    if 0 <= nx < w and 0 <= ny < h and silhouette[ny, nx] != 0 and not visited[ny, nx]:
                        visited[ny, nx] = True
                        contour.append((nx, ny))

            if len(ink) * 2 < len(contour) or len(ink) == len(contour):
                continue

            i = 0
            while i < len(ink):
                cx, cy = ink[i]
                i += 1
                for dx, dy in _NEIGHBORS_8:
                    nx, ny = cx + dx, cy + dy
                    if 0 <= nx < w and 0 <= ny < h and silhouette[ny, nx] == 1:
                        silhouette[ny, nx] = 2
                        ink.append((nx, ny))
                        face[ny, nx] = face[cy, cx]


def rasterize_fe4_portrait(
    source_img: Image.Image,
    palette_rgb16: Sequence[Sequence[int]],
    window: dict[str, int] | None = None,
    work_scale: float = 2.0,
    stroke_weight: float = 1.0,
    bg_key: Any = None,
    bg_tolerance: float = 28.0,
    repair_ink: bool = True,
    connect_outline: bool = True,
) -> tuple[np.ndarray, dict[str, int]]:
    """Convert a high-res source image + 16-color palette into a 48x64 index array (0..15)."""
    rgba = np.asarray(source_img.convert("RGBA"), dtype=np.uint8)
    if bg_key:
        rgba = apply_bg_key(rgba, bg_key=bg_key, tolerance=bg_tolerance)

    working_rgba, used_window = crop_and_prepare(rgba, window=window, work_scale=work_scale)
    fg_palette = list(palette_rgb16[1:16])
    labels, luminance = index_source(working_rgba, fg_palette)
    stroke = find_dark_strokes(labels, luminance)
    face, fill_labels = supersample_to_fe4(
        labels, luminance, stroke, fg_palette, stroke_weight=stroke_weight
    )
    if repair_ink:
        repair_connected_ink(working_rgba, labels, luminance, face, fg_palette, fill_labels)
    if connect_outline:
        connect_portrait_outline(face, fg_palette)
    return face, used_window


def pack_fe4_sheet(
    face_indices: np.ndarray,
    palette_rgb16: Sequence[Sequence[int]],
    mouth1_indices: np.ndarray | None = None,
    mouth2_indices: np.ndarray | None = None,
) -> Image.Image:
    """Assemble an 80x64 indexed (mode 'P') FE4 portrait sheet ready for portrait_pack.py."""
    if face_indices.shape != (FE4_HEIGHT, FE4_WIDTH):
        raise ValueError(f"Expected ({FE4_HEIGHT}, {FE4_WIDTH}) face array, got {face_indices.shape}")
    if len(palette_rgb16) != 16:
        raise ValueError(f"Expected 16 palette colors, got {len(palette_rgb16)}")

    mx, my, mw, mh = MOUTH_BOX
    default_mouth = face_indices[my : my + mh, mx : mx + mw]
    m1 = default_mouth if mouth1_indices is None else mouth1_indices
    m2 = default_mouth if mouth2_indices is None else mouth2_indices
    if m1.shape != (mh, mw) or m2.shape != (mh, mw):
        raise ValueError(f"Mouth frames must be ({mh}, {mw})")

    sheet = np.zeros((SHEET_HEIGHT, SHEET_WIDTH), dtype=np.uint8)
    sheet[:, :FE4_WIDTH] = face_indices
    sheet[32:48, 48:80] = m1
    sheet[48:64, 48:80] = m2

    img = Image.fromarray(sheet, mode="P")
    flat_pal = [int(c) for rgb in palette_rgb16 for c in rgb[:3]]
    img.putpalette(flat_pal + [0] * (768 - len(flat_pal)))
    return img
