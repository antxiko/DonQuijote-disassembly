#!/usr/bin/env python3
"""Los GIF: como se dibujan las pantallas y unos trozos de partida, al ritmo del MSX (una imagen cada PASO cuadros de 50 Hz, con su tiempo real).
uso: escenas.py CARPETA

En los de dibujar se pone el numero del sitio en la memoria; en los de partida, ademas, las marcas y los objetos que dice ESCENAS. Las frases se
teclean letra a letra, cinco por segundo, y tras cada respuesta se espera dos segundos.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla as V  # noqa: E402
from partida import LEE, Partida  # noqa: E402

PASO = 6
# nombre: (cara, sitio, estado, ordenes). Sin ordenes: se graba como se dibuja
ESCENAS = {
    "dibuja_biblioteca": ("a", 1, {}, []), "dibuja_calle": ("a", 32, {}, []), "dibuja_cocina": ("a", 4, {}, []), "dibuja_carro": ("b", 2, dict(marcas=[27, 62]), []),
    "dibuja_molinos": ("b", 4, {}, []), "dibuja_cueva": ("b", 41, {}, []),
    "partida_empieza": ("a", 1, {}, ["EXAMINAR LIBROS", "LEER LIBROS", "SUR"]),
    "partida_alacena": ("a", 4, dict(marcas=[8, 9, 10]), ["ABRIR ALACENA", "EXAMINAR ALACENA", "COGER LLAVE"]),
    "muerte_alacena": ("a", 4, dict(marcas=[8, 10]), ["ABRIR ALACENA"]),
    "partida_velar_armas": ("a", 10, dict(marcas=[8, 26], llevas=[10, 12]), ["VELAR ARMAS"]),
    "final_parte1": ("a", 27, dict(marcas=[8, 24], llevas=[11]), ["ESTE"]),
    "partida_barbero": ("b", 13, dict(marcas=[27, 62]), ["CANTAR", "COGER BACIA", "PONER BACIA"]),
    "muerte_molino": ("b", 4, dict(marcas=[27, 62]), ["LUCHAR MOLINO"]),
    "partida_balsamo": ("b", 41, dict(marcas=[20, 21, 22, 23, 24, 28, -27, 62], llevas=[12]), ["MEZCLAR INGREDIENTES", "BEBER BALSAMO"]),
    "final_parte2": ("b", 12, dict(marcas=[6, 26, 27, 62]), ["MIRAR"]),
}


class Graba:
    def __init__(self, m):
        self.m, self.f, self.t = m, [], []

    def corre(self, cuadros=None, hasta=None, limite=20000):
        """Graba tantos cuadros, o hasta que el programa pase por una direccion."""
        n = 0
        while n < (cuadros or limite):
            p = self.m.un_cuadro(*([hasta] if hasta else []))
            if p == hasta and hasta:
                return True
            n += 1
            if n % PASO == 0:
                self.toma()
        return False

    def toma(self):
        b = bytes(self.m.cuadro)
        if self.f and self.f[-1] == b:
            self.t[-1] += PASO
        else:
            self.f.append(b)
            self.t.append(PASO)

    def guarda(self, ruta):
        from PIL import Image
        paleta = [v for c in V.PALETA for v in c]
        ims = []
        for b in self.f:
            im = Image.frombytes("P", (256, 192), b)
            im.putpalette(paleta)
            ims.append(im)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[20 * t for t in self.t], loop=0, optimize=False, disposal=1)
        return len(ims), sum(self.t) / 50


def graba(P, nombre, d):
    _c, s, e, ordenes = ESCENAS[nombre]
    P.en(s, sigue=bool(ordenes), **e)
    g = Graba(P.m)
    if not ordenes:
        g.corre(hasta=LEE)
        seg = sum(g.t) / 50
        g.corre(100)
    else:
        g.corre(75)
        seg = 0
        for o in ordenes:
            for letra in o:
                P.m.teclea(letra)
                g.corre(10)
            P.m.teclea("\r")
            P.m.hasta_pc(0x71B7)
            g.corre(hasta=LEE, limite=300)                    # si es el final no vuelve a preguntar: seis segundos y basta
            g.corre(100)
    n, t = g.guarda(os.path.join(d, nombre + ".gif"))
    print("%-22s %4d imagenes  %5.1f s%s" % (nombre, n, t, "   se dibuja en %.1f s" % seg if seg else ""))
    return seg


def main(d):
    os.makedirs(d, exist_ok=True)
    for c in "ab":
        P = Partida(c)
        for k, x in ESCENAS.items():
            if x[0] == c:
                graba(P, k, d)


if __name__ == "__main__":
    main(sys.argv[1])
