"""FE4 AI-cel to 4bpp portrait conversion and proof-sheet workflow.

Adapts Polyglobe's connected-ink rasterizer concepts for Fire Emblem 4's
48x64 busts inside 80x64 indexed (16-color BGR555) portrait sheets.
"""

FE4_WIDTH = 48
FE4_HEIGHT = 64
SHEET_WIDTH = 80
SHEET_HEIGHT = 64
MOUTH_BOX = (0, 32, 32, 16)
BG_BGR555 = (0, 0, 14)

__all__ = [
    "BG_BGR555",
    "FE4_HEIGHT",
    "FE4_WIDTH",
    "MOUTH_BOX",
    "SHEET_HEIGHT",
    "SHEET_WIDTH",
]
