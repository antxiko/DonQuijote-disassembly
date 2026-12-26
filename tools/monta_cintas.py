#!/usr/bin/env python3
"""Las dos cintas, en los dos sentidos.

  prepara         de los bloques sacados por tsx_parse.py (work/cinta_a, work/cinta_b) a los binarios que se desensamblan
                  (work/<modulo>.raw), segun tools/modulos.py
  monta CARPETA   de lo ensamblado (CARPETA/<modulo>.bin) y los dos cargadores (src/cargador_a.bas y src/cargador_b.bas) a las dos cintas
                  enteras; compara su sha256 con el de las originales. src/cinta_X.json guarda los metadatos del volcado (velocidades y pausas)
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import FICHEROS, MODULOS, SHA, raw  # noqa: E402

W = os.path.join(RAIZ, "work")
NOMBRE = {"a": b"Quij_1", "b": b"Quij_2"}


def prepara():
    for m in MODULOS:
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(raw(m))
    for c in "ab":                                             # los metadatos del volcado, sin los datos
        with open(os.path.join(W, "cinta_" + c, "manifest.json"), encoding="utf-8") as f:
            man = json.load(f)
        for b in man["blocks"]:
            b.pop("data", None)
        with open(os.path.join(RAIZ, "src", "cinta_%s.json" % c), "w", encoding="utf-8", newline="\n") as f:
            json.dump(man, f, indent=1)
            f.write("\n")


def ascii_(nombre):
    """Un fichero de BASIC en ASCII: un bloque de 256 bytes, con 0x1A detras del texto."""
    with open(os.path.join(RAIZ, "src", nombre), "rb") as f:
        bas = f.read().replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
    return bas + bytes([0x1A] * (256 - len(bas)))


def bloques(cara, carpeta):
    def lee(m):
        with open(os.path.join(carpeta, m + ".bin"), "rb") as f:
            return f.read()
    out = [bytes([0xEA] * 10) + NOMBRE[cara], ascii_("cargador_%s.bas" % cara)]
    if cara == "a":
        out.append(ascii_("cargador_sobra.bas"))               # el resto de otro cargador, que el BASIC se salta
    for nombre, carga, arranca, mods in FICHEROS[cara]:
        d = b"".join(lee(m) for m in mods)
        out += [bytes([0xD0] * 10) + nombre.encode(), struct.pack("<HHH", carga, carga + len(d) - 1, arranca) + d]
    return out


def monta(cara, carpeta):
    with open(os.path.join(RAIZ, "src", "cinta_%s.json" % cara), encoding="utf-8") as f:
        man = json.load(f)
    datos = iter(bloques(cara, carpeta))
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(datos)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    mal = 0
    for cara in "ab":
        t = monta(cara, sys.argv[2])
        h = hashlib.sha256(t).hexdigest()
        mal += h != SHA[cara]
        print("  cinta %s: %d bytes  %s  %s" % (cara, len(t), h, "IDENTICA a la original" if h == SHA[cara] else "DISTINTA"))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
