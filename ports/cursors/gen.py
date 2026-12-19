"""Recolor the X11 core cursor font into an Xcursor theme.

usage: gen.py cursor.bdf FILL OUTLINE OUTDIR

Each core cursor is a glyph pair in cursor.bdf: the shape, and NAME_mask.
X draws shape bits in the foreground color and mask-only bits in the
background color (black and white by default). FILL and OUTLINE replace
them. For every cursor this writes PNGs at 1x, 2x and 3x (nearest neighbor,
so pixels stay square) and an xcursorgen config, OUTDIR/NAME.cfg.
"""

import os
import struct
import sys
import zlib

SCALES = (1, 2, 3)


def parse_bdf(path):
    glyphs, cur, rows = {}, None, None
    with open(path) as f:
        for line in f:
            w = line.split()
            if not w:
                continue
            if w[0] == "STARTCHAR":
                cur = {"name": w[1]}
            elif w[0] == "BBX":
                cur["w"], cur["h"], cur["x"], cur["y"] = map(int, w[1:5])
            elif w[0] == "BITMAP":
                rows = []
            elif w[0] == "ENDCHAR":
                cur["rows"] = rows
                glyphs[cur["name"]] = cur
                cur, rows = None, None
            elif rows is not None:
                rows.append(int(w[0], 16) << (8 * ((cur["w"] + 7) // 8) - len(w[0]) * 4))
    return glyphs


def bits(g):
    """Set pixels as (x, y) in screen coordinates, origin at the hotspot."""
    nbits = 8 * ((g["w"] + 7) // 8)
    top = -(g["y"] + g["h"])
    out = set()
    for r, row in enumerate(g["rows"]):
        for c in range(g["w"]):
            if row >> (nbits - 1 - c) & 1:
                out.add((g["x"] + c, top + r))
    return out


def png(path, w, h, pixels):
    """pixels: rows of RGBA bytes."""
    raw = b"".join(b"\0" + row for row in pixels)

    def chunk(kind, data):
        c = kind + data
        return struct.pack(">I", len(data)) + c + struct.pack(">I", zlib.crc32(c))

    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n")
        f.write(chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0)))
        f.write(chunk(b"IDAT", zlib.compress(raw, 9)))
        f.write(chunk(b"IEND", b""))


def rgba(hexcolor):
    h = hexcolor.lstrip("#")
    return bytes(int(h[i : i + 2], 16) for i in (0, 2, 4)) + b"\xff"


def main():
    bdf, fill, outline, out = sys.argv[1:5]
    fill, outline, clear = rgba(fill), rgba(outline), b"\0\0\0\0"
    glyphs = parse_bdf(bdf)
    os.makedirs(out, exist_ok=True)
    for name, g in glyphs.items():
        if name.endswith("_mask") or name + "_mask" not in glyphs:
            continue
        shape, mask = bits(g), bits(glyphs[name + "_mask"])
        pts = shape | mask
        x0 = min(x for x, _ in pts)
        y0 = min(y for _, y in pts)
        w = max(x for x, _ in pts) - x0 + 1
        h = max(y for _, y in pts) - y0 + 1
        cfg = []
        for s in SCALES:
            rows = []
            for y in range(h * s):
                row = bytearray()
                for x in range(w * s):
                    p = (x // s + x0, y // s + y0)
                    row += fill if p in shape else outline if p in mask else clear
                rows.append(bytes(row))
            file = f"{name}_{s}x.png"
            png(os.path.join(out, file), w * s, h * s, rows)
            # hotspot is the glyph origin; aim at the middle of its scaled pixel
            cfg.append(f"{16 * s} {-x0 * s + s // 2} {-y0 * s + s // 2} {file}")
        with open(os.path.join(out, name + ".cfg"), "w") as f:
            f.write("\n".join(cfg) + "\n")


main()
