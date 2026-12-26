#!/usr/bin/env python3
"""El mapa de cada parte: work/web/mapa_a.json y mapa_b.json, y los mismos en PNG. Los textos, las salidas y los objetos salen de la cinta; la
cuadricula y el nombre corto de cada sitio son nuestros.  uso: mapas.py CARPETA   (con las pantallas ya hechas en CARPETA/imagenes)
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import textos_en as T  # noqa: E402
from modulos import raw  # noqa: E402
from partes import SITIOS, TABLAS, abre  # noqa: E402

REJILLA = {
    "a": {1: (0, 4), 2: (0, 5), 3: (2, 3), 4: (2, 4), 5: (2, 5), 6: (3, 5), 7: (2, 6), 8: (1, 7), 9: (1, 8), 10: (1, 9), 12: (2, 8), 13: (2, 9), 14: (7, 0), 15: (8, 0), 16: (9, 0), 17: (7, 1),
          18: (7, 2), 21: (4, 2), 22: (5, 2), 25: (4, 8), 26: (3, 8), 27: (3, 9), 31: (5, 5), 32: (4, 5), 33: (4, 6), 34: (4, 7), 41: (6, 2), 42: (6, 3), 43: (6, 4), 44: (6, 5), 45: (3, 7),
          46: (2, 7), 80: (5, 3)},
    "b": {1: (1, 1), 2: (2, 1), 3: (0, 2), 4: (0, 3), 5: (0, 4), 11: (1, 3), 12: (0, 6), 13: (1, 7), 14: (4, 5), 15: (5, 5), 16: (6, 5), 17: (5, 6), 21: (2, 2), 22: (3, 2), 23: (4, 2), 24: (2, 3),
          25: (3, 3), 26: (2, 4), 27: (3, 4), 28: (4, 4), 29: (5, 4), 31: (1, 4), 32: (0, 5), 33: (1, 5), 34: (1, 6), 41: (3, 0), 42: (4, 0), 43: (5, 0), 44: (4, 1), 45: (5, 1), 46: (5, 2),
          47: (5, 3), 60: (6, 4)}}
POR = {1: ("norte", "north"), 2: ("sur", "south"), 3: ("este", "east"), 4: ("oeste", "west"), 5: ("subir", "up"), 6: ("bajar", "down")}
# las salidas que no son una direccion, por su linea del BASIC
OTRAS = {("a", 2204): ("escalar el muro", "climb the wall"), ("a", 4100): ("llamar a la puerta", "knock at the door"), ("b", 401): ("entrar en el molino con cuidado", "enter the mill carefully")}
SOBRAN = {("a", 2206), ("b", 402), ("b", 2900)}                # la misma salida dicha de otra manera
SI = {("a", 107): ("despues de LEER LIBROS", "after LEER LIBROS (read the books)"),
      ("a", 601): ("con el porton abierto: ABRIR PUERTA teniendo la llave", "with the front door open: ABRIR PUERTA carrying the key"),
      ("a", 900): ("con la cerradura arreglada: ARREGLAR CERRADURA teniendo el martillo", "with the lock mended: ARREGLAR CERRADURA carrying the hammer"),
      ("a", 2204): ("subido al pedrusco: DEJAR PEDRUSCO y SUBIR PEDRUSCO", "standing on the boulder: DEJAR PEDRUSCO, then SUBIR PEDRUSCO"),
      ("a", 4501): ("con el tablon puesto (DEJAR TABLON); sin el, te matas", "with the plank in place (DEJAR TABLON); without it, you die"),
      ("b", 201): ("cuando el carro se aparta: ESPERAR", "once the cart moves aside: ESPERAR (wait)"),
      ("b", 401): ("ENTRAR MOLINO CUIDADO; sin CUIDADO, te matas", "ENTRAR MOLINO CUIDADO; without CUIDADO, you die"),
      ("b", 1401): ("con la bacia puesta: PONER BACIA", "wearing the basin: PONER BACIA"),
      ("b", 3400): ("con la casa abierta: ABRIR PUERTA teniendo la llave", "with the house open: ABRIR PUERTA carrying the key"),
      ("b", 4201): ("con el leon amansado: CANTAR; si no, te mata", "with the lion tamed: CANTAR (sing); otherwise it kills you")}
MUERTE = {"a": {21: (2, ), 22: (2, ), 42: (4, )}, "b": {}}      # las que dan a la laguna (lineas 2101, 2209 y 4207)
SALE = {"a": {7: (3, "EXAMINAR BAUL"), 8: (4, "EXAMINAR ALACENA"), 9: (5, "EXAMINAR ESCALONES"), 10: (7, "EXAMINAR PARED"), 12: (17, "COGER VELA"), 5: (42, "CORTAR AMANITA"), 2: (43, "GOLPEAR ARBOL"),
              4: (44, "CORTAR NISCALO")},
        "b": {5: (2, "ESPERAR"), 3: (11, "EXAMINAR SACOS"), 14: (11, "COGER PAN"), 15: (12, "COGER BACALAO"), 1: (13, "CANTAR"), 2: (16, "HACER CAMA"), 17: (21, "GOLPEAR ARBOLES"), 4: (24, "COGER ROMERO"),
              16: (25, "COGER MORAS"), 13: (41, "CAVAR"), 10: (41, "DEJAR VINO"), 11: (41, "DEJAR ACEITE")}}


def molino():
    d = raw("molino_b")
    return d[3:-1].decode("latin1")


def mapa(c):
    A = abre(c)
    loc = {n: t for _p, n, t in A.fichas(TABLAS[c]["localidades"])[0]}
    if c == "b":
        loc[11] = molino()
        del loc[201]
    N = {o: t for _p, o, t in A.letreros()}
    sal = {}
    for r in A.reglas():
        k = (c, r["linea"])
        if r["sitio"] and r["va"] and r["verbos"] and k not in SOBRAN:
            es, en = OTRAS.get(k) or POR[r["verbos"][0]]
            a, b = SI.get(k, ("", ""))
            sal.setdefault(r["sitio"], []).append({"por_es": es, "por_en": en, "a": r["va"], "si_es": a, "si_en": b})
    for s, v in MUERTE[c].items():
        for d in v:
            sal[s].append({"por_es": POR[d][0], "por_en": POR[d][1], "a": 80, "si_es": "te ahogas en la laguna: se acaba la partida", "si_en": "you drown in the lagoon: the game ends"})
    o = []
    for n in sorted(loc):
        es, en = [], []
        for _p, s, x, _w in A.objetos():
            if s == n:
                es.append(N[x].lower())
                en.append(T.OBJETOS[c][x])
            elif x in SALE[c] and SALE[c][x][0] == n:
                es.append("%s (con %s)" % (N[x].lower(), SALE[c][x][1]))
                en.append("%s (with %s)" % (T.OBJETOS[c][x], SALE[c][x][1]))
        if c == "a" and n == 1:
            es.append("una camisa (la llevas puesta)")
            en.append("a shirt (you are wearing it)")
        if c == "b" and n == 1:
            es += ["una botella de vino, una espada y una camisa (los llevas al empezar)"]
            en += ["a bottle of wine, a sword and a shirt (you start with them)"]
        x, y = REJILLA[c][n]
        o.append({"n": n, "nombre_es": SITIOS[c][n][0], "nombre_en": SITIOS[c][n][1], "texto_es": loc[n], "texto_en": T.SITIOS[c][n], "x": x, "y": y, "salidas": sal.get(n, []), "objetos_es": es,
                  "objetos_en": en})
    return o


def pinta(c, m, d, en):
    """El mapa en PNG: cada sitio con su pantalla (el dibujo, o el texto si no lo tiene) a tamano real, y las salidas."""
    from PIL import Image, ImageDraw, ImageFont
    AN, AL, MX, MY = 256, 128, 74, 96
    F = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 25)
    G = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 22)
    nx, ny = max(p["x"] for p in m) + 1, max(p["y"] for p in m) + 1
    im = Image.new("RGB", (nx * (AN + MX) + MX, ny * (AL + MY) + MY), (24, 26, 36))
    dr = ImageDraw.Draw(im)
    caja = {p["n"]: (MX + p["x"] * (AN + MX), MY // 2 + 20 + p["y"] * (AL + MY)) for p in m}
    otros = {p["n"]: p for p in m}
    for p in m:                                                # primero las rayas
        x, y = caja[p["n"]]
        for s in p["salidas"]:
            q = caja[s["a"]]
            vuelve = any(t["a"] == p["n"] for t in otros[s["a"]]["salidas"])
            color = (250, 190, 70) if s["si_es"] else (150, 160, 185)
            if s["a"] == 80:
                color = (230, 80, 80)
            a, b = (x + AN // 2, y + AL // 2), (q[0] + AN // 2, q[1] + AL // 2)
            dr.line([a, b], fill=color, width=6)
            if not vuelve or s["si_es"]:                       # una flecha a mitad de camino
                import math
                t = math.atan2(b[1] - a[1], b[0] - a[0])
                dx, dy = b[0] - a[0], b[1] - a[1]
                # donde la raya entra en la caja de llegada
                k = min((AN / 2 + 6) / abs(dx) if dx else 9, (AL / 2 + 6) / abs(dy) if dy else 9)
                px, py = b[0] - dx * k, b[1] - dy * k - (30 if dy > 0 else 0)
                dr.polygon([(px, py), (px - 24 * math.cos(t - .5), py - 24 * math.sin(t - .5)), (px - 24 * math.cos(t + .5), py - 24 * math.sin(t + .5))], fill=color)
    for p in m:
        x, y = caja[p["n"]]
        fr = Image.open(os.path.join(d, "imagenes", "loc_%s_%02d.png" % (c, p["n"]))).convert("RGB")
        fr = fr.resize((256, 192), Image.NEAREST)
        alto = fr.crop((0, 0, 256, 128))
        dr.rectangle([x - 4, y - 32, x + AN + 3, y + AL + 3], fill=(70, 80, 120))
        if alto.getextrema() == ((0, 0), ) * 3:
            alto = Image.new("RGB", (256, 128))
            alto.paste(fr.crop((0, 128, 256, 192)), (0, 32))
        im.paste(alto, (x, y))
        t = "%d %s" % (p["n"], p["nombre_en" if en else "nombre_es"])
        f = F
        while dr.textlength(t, font=f) > AN:
            f = G if f is F else ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", f.size - 1)
        dr.text((x + 2, y - 31), t, font=f, fill=(255, 255, 255))
    base = os.path.join(d, "imagenes", "mapa_parte%d%s" % (1 if c == "a" else 2, "_en" if en else ""))
    im.save(base + ".png", optimize=True)
    im.resize((im.width // 2, im.height // 2), Image.BOX).save(base + "_peq.png", optimize=True)
    return im.size


def main(d):
    for c in "ab":
        m = mapa(c)
        with open(os.path.join(d, "mapa_%s.json" % c), "w", encoding="utf-8", newline="\n") as f:
            json.dump(m, f, ensure_ascii=False, indent=1)
        print(c, len(m), "sitios", sum(len(p["salidas"]) for p in m), "salidas", pinta(c, m, d, False), pinta(c, m, d, True))


if __name__ == "__main__":
    main(sys.argv[1])
