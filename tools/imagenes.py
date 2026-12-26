#!/usr/bin/env python3
"""Las pantallas: la de carga, el titulo de cada parte y una por sitio, tal como las dibuja el juego (dibujo y texto). uso: imagenes.py CARPETA

Las de los sitios salen de poner el numero del sitio en la memoria y dejar que el juego lo describa y lo dibuje (tools/partida.py).
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla as V  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import CADENA, Partida  # noqa: E402

DIB = 128                                                      # las filas de arriba, que son las del dibujo


def guarda(l, ruta, z=2):
    V.guarda(l, ruta, z)


def main(d):
    os.makedirs(d, exist_ok=True)
    m = Maquina().carga("a", 0xC039)                           # ya pintada; aqui empieza el fichero siguiente
    guarda(m.indices(), os.path.join(d, "pantalla_de_carga.png"))
    sin = {}
    for c in "ab":
        P = Partida(c)
        if c == "b":
            P.m.vuelve(P.titulo)
            P.m.un_cuadro()
            guarda(P.m.indices(), os.path.join(d, "titulo_parte2.png"))
        for s in P.A.sitios():
            if not s:
                continue
            P.en(s, marcas=[27, 62] if c == "b" else [])
            l = P.m.indices()
            guarda(l, os.path.join(d, "loc_%s_%02d.png" % (c, s)))
            if not any(v != 1 for f in l[:DIB] for v in f):
                sin.setdefault(c, []).append(s)
        if c == "a":                                           # la laguna no es un sitio: su texto sale al caer en ella
            P.en(22)
            P.di("SUR")
            guarda(P.m.indices(), os.path.join(d, "loc_a_80.png"))
    m = Maquina().carga("a", CADENA)                           # el titulo de la primera, que se escribe linea a linea
    m.hasta_pc(0x753F)
    guarda(m.indices(), os.path.join(d, "titulo_parte1.png"))
    print("sin dibujo:", sin)
    return sin


if __name__ == "__main__":
    main(sys.argv[1])
