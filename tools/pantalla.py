#!/usr/bin/env python3
"""De colores del MSX a RGB, y a fichero."""
from PIL import Image

PALETA = [(0, 0, 0), (0, 0, 0), (33, 200, 66), (94, 220, 120), (84, 85, 237), (125, 118, 252), (212, 82, 77), (66, 235, 245), (252, 85, 84),
          (255, 121, 120), (212, 193, 84), (230, 206, 128), (33, 176, 59), (201, 91, 186), (204, 204, 204), (255, 255, 255)]


def imagen(l, z=1):
    im = Image.new("P", (len(l[0]), len(l)))
    im.putpalette([v for c in PALETA for v in c])
    im.putdata([c for f in l for c in f])
    return im.resize((im.width * z, im.height * z), Image.NEAREST) if z != 1 else im


def guarda(l, ruta, z=1):
    imagen(l, z).save(ruta, optimize=True)


def pantalla_vram(v, borde=1):
    """La pantalla entera desde la VRAM en SCREEN 2, como la dejan los registros del juego (0x3963)."""
    out = [[1] * 256 for _ in range(192)]
    for y in range(192):
        for x in range(32):
            n = v[0x1800 + (y >> 3) * 32 + x] + ((y >> 6) << 8)
            p, c = v[n * 8 + (y & 7)], v[0x2000 + n * 8 + (y & 7)]
            for i in range(8):
                k = c >> 4 if p >> (7 - i) & 1 else c & 15
                out[y][x * 8 + i] = k or borde
    return out
