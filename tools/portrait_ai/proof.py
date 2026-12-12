"""Visual proof-sheet renderer for FE4 48x64 portraits."""

from __future__ import annotations

from typing import Sequence

from PIL import Image, ImageDraw

from . import FE4_HEIGHT, FE4_WIDTH, MOUTH_BOX


def _draw_dashed_rect(
    draw: ImageDraw.ImageDraw,
    box: tuple[int, int, int, int],
    color: tuple[int, int, int],
    dash: int = 6,
    gap: int = 4,
) -> None:
    x0, y0, x1, y1 = box
    for x in range(x0, x1, dash + gap):
        draw.line([(x, y0), (min(x + dash, x1), y0)], fill=color, width=1)
        draw.line([(x, y1), (min(x + dash, x1), y1)], fill=color, width=1)
    for y in range(y0, y1, dash + gap):
        draw.line([(x0, y), (x0, min(y + dash, y1))], fill=color, width=1)
        draw.line([(x1, y), (x1, min(y + dash, y1))], fill=color, width=1)


def render_proof_sheet(
    sheet_img: Image.Image,
    bgr555_16: Sequence[Sequence[int]],
    out_path: str,
    name: str = "",
    vanilla_img: Image.Image | None = None,
) -> Image.Image:
    """Render a labeled 1x/4x/mirrored/mouth-guide/palette proof sheet PNG."""
    face_1x = sheet_img.crop((0, 0, FE4_WIDTH, FE4_HEIGHT)).convert("RGB")
    face_mirror_1x = face_1x.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    scale = 4
    face_4x = face_1x.resize((FE4_WIDTH * scale, FE4_HEIGHT * scale), Image.Resampling.NEAREST)
    face_mirror_4x = face_mirror_1x.resize(
        (FE4_WIDTH * scale, FE4_HEIGHT * scale), Image.Resampling.NEAREST
    )

    mouth1_4x = (
        sheet_img.crop((48, 32, 80, 48))
        .convert("RGB")
        .resize((32 * scale, 16 * scale), Image.Resampling.NEAREST)
    )
    mouth2_4x = (
        sheet_img.crop((48, 48, 80, 64))
        .convert("RGB")
        .resize((32 * scale, 16 * scale), Image.Resampling.NEAREST)
    )

    van_1x = None
    van_4x = None
    if vanilla_img is not None:
        van_1x = vanilla_img.crop((0, 0, FE4_WIDTH, FE4_HEIGHT)).convert("RGB")
        van_4x = van_1x.resize((FE4_WIDTH * scale, FE4_HEIGHT * scale), Image.Resampling.NEAREST)

    pad = 16
    header_h = 28
    top_row_h = FE4_HEIGHT * scale + 24
    bottom_row_h = max(16 * scale + 24, 152)

    # Calculate canvas width from top row panels.
    panel_w = (
        FE4_WIDTH  # 1x + 1x mirror stacked
        + pad
        + FE4_WIDTH * scale  # 4x
        + pad
        + FE4_WIDTH * scale  # 4x mouth guide
        + pad
        + FE4_WIDTH * scale  # 4x mirrored
    )
    if van_4x is not None:
        panel_w += pad + FE4_WIDTH + pad + FE4_WIDTH * scale

    canvas_w = max(920, pad * 2 + panel_w)
    canvas_h = header_h + top_row_h + pad + bottom_row_h + pad

    canvas = Image.new("RGB", (canvas_w, canvas_h), (24, 28, 36))
    draw = ImageDraw.Draw(canvas)

    title = f"FE4 Portrait Proof: {name}" if name else "FE4 Portrait Proof"
    draw.text((pad, 8), title, fill=(235, 240, 248))

    y0 = header_h
    x = pad

    # 1x native and 1x mirrored stacked vertically
    draw.text((x, y0), "1x", fill=(180, 190, 205))
    canvas.paste(face_1x, (x, y0 + 16))
    draw.text((x, y0 + 16 + FE4_HEIGHT + 12), "1x Mirror", fill=(180, 190, 205))
    canvas.paste(face_mirror_1x, (x, y0 + 16 + FE4_HEIGHT + 28))
    x += FE4_WIDTH + pad

    # 4x native
    draw.text((x, y0), "4x Native (48x64)", fill=(180, 190, 205))
    canvas.paste(face_4x, (x, y0 + 16))
    x += FE4_WIDTH * scale + pad

    # 4x with dashed mouth box guide
    draw.text((x, y0), "4x + Mouth Box (0,32..31,47)", fill=(255, 210, 120))
    canvas.paste(face_4x, (x, y0 + 16))
    mx, my, mw, mh = MOUTH_BOX
    _draw_dashed_rect(
        draw,
        (
            x + mx * scale,
            y0 + 16 + my * scale,
            x + (mx + mw) * scale - 1,
            y0 + 16 + (my + mh) * scale - 1,
        ),
        color=(255, 220, 90),
    )
    x += FE4_WIDTH * scale + pad

    # 4x mirrored
    draw.text((x, y0), "4x Mirrored (Right Slot)", fill=(180, 190, 205))
    canvas.paste(face_mirror_4x, (x, y0 + 16))
    x += FE4_WIDTH * scale + pad

    # Optional vanilla comparison
    if van_1x is not None and van_4x is not None:
        draw.text((x, y0), "Vanilla 1x", fill=(160, 210, 175))
        canvas.paste(van_1x, (x, y0 + 16))
        x += FE4_WIDTH + pad
        draw.text((x, y0), "Vanilla 4x", fill=(160, 210, 175))
        canvas.paste(van_4x, (x, y0 + 16))

    # Bottom row: Mouth frames + 16-color BGR555 palette legend
    by = header_h + top_row_h + pad
    bx = pad
    draw.text((bx, by), "Mouth Frame 1 (4x)", fill=(180, 190, 205))
    canvas.paste(mouth1_4x, (bx, by + 16))
    bx += 32 * scale + pad

    draw.text((bx, by), "Mouth Frame 2 (4x)", fill=(180, 190, 205))
    canvas.paste(mouth2_4x, (bx, by + 16))
    bx += 32 * scale + pad * 2

    draw.text((bx, by), "16-Color SNES BGR555 Palette", fill=(220, 226, 236))
    cols = 4
    cell_w = 148
    cell_h = 28
    for idx, bgr in enumerate(bgr555_16):
        col = idx % cols
        row = idx // cols
        sx = bx + col * cell_w
        sy = by + 20 + row * cell_h
        rgb = tuple((int(c) * 255) // 31 for c in bgr[:3])
        draw.rectangle([sx, sy, sx + 20, sy + 20], fill=rgb, outline=(120, 130, 145))
        draw.text(
            (sx + 26, sy + 4),
            f"{idx:02d}: ({bgr[0]:2d},{bgr[1]:2d},{bgr[2]:2d})",
            fill=(210, 215, 225),
        )

    canvas.save(out_path)
    return canvas
