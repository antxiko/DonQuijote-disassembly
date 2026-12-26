#!/usr/bin/env python3
"""La solucion de las dos partes, leida del listado, y las pruebas de lo que se cuenta del juego: cada orden se escribe en la aventura de verdad.

SOLUCION: cada paso es "orden" o "orden>sitio". En la segunda parte la pierna lleva su cuenta: cuando aprieta, juega() duerme.
PRUEBAS: (cara, sitio, estado, [ordenes], mensajes que tienen que salir, sitio al acabar o "fin").
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from partida import Partida  # noqa: E402

SOLUCION = {
    "a": """LEER LIBROS;SUR>2;BAJAR>5;SUR>7;COGER PAN;NORTE>5;NORTE>4;NORTE>3;EXAMINAR BAUL;COGER ARMADURA;PONER ARMADURA;SUR>4;ABRIR ALACENA;EXAMINAR ALACENA;
COGER LLAVE;SUR>5;EXAMINAR ESCALONES;COGER TABLON;ESTE>6;ABRIR PUERTA;ESTE>32;SUR>33;SUR>34;OESTE>45;DEJAR TABLON;OESTE>46;COGER PEDRUSCO;ESTE>45;ESTE>34;
NORTE>33;NORTE>32;ESTE>31;ESTE>44;NORTE>43;NORTE>42;NORTE>41;OESTE>22;DEJAR PEDRUSCO;SUBIR PEDRUSCO;COMER PAN;ESCALAR MURO>21;COGER BOTELLA;ESTE>22;ESTE>41;
SUR>42;SUR>43;SUR>44;OESTE>31;OESTE>32;SUR>33;SUR>34;SUR>25;OESTE>26;SUR>27;LUCHAR OVEJAS;ESTE>fin""",
    "b": """ESTE>2;ESPERAR;COGER PAPIRO;LEER PAPIRO;DEJAR PAPIRO;DEJAR ESPADA;SUR>21;ESTE>22;SUR>25;COGER MORAS;OESTE>24;COGER ROMERO;SUR>26;OESTE>31;SUR>33;OESTE>32;NORTE>5;NORTE>4;NORTE>3;
COGER PALA;SUR>4;ENTRAR MOLINO CUIDADO>11;COGER SAL;COGER PAN;COMER PAN;OESTE>4;SUR>5;SUR>32;ESTE>33;SUR>34;SUR>13;CANTAR;COGER BACIA;PONER BACIA;NORTE>34;NORTE>33;NORTE>31;
ESTE>26;ESTE>27;ESTE>28;SUR>14;ESTE>15;ESTE>16;HACER CAMA;COGER LLAVE;OESTE>15;OESTE>14;NORTE>28;OESTE>27;OESTE>26;OESTE>31;SUR>33;SUR>34;ABRIR PUERTA;DEJAR BACIA;
DEJAR LLAVE;OESTE>12;COGER ACEITE;ESTE>34;NORTE>33;NORTE>31;ESTE>26;ESTE>27;ESTE>28;ESTE>29;COMER MORAS;SUBIR>60;COGER RAMITA;BAJAR>29;NORTE>47;NORTE>46;NORTE>45;OESTE>44;NORTE>42;
CANTAR;OESTE>41;CAVAR;DEJAR VINO;DEJAR SAL;DEJAR ROMERO;DEJAR ACEITE;MEZCLAR INGREDIENTES;BEBER BALSAMO;ESTE>42;SUR>44;ESTE>45;SUR>46;SUR>47;SUR>29;OESTE>28;OESTE>27;
OESTE>26;OESTE>31;SUR>33;SUR>34;OESTE>12;MIRAR>fin"""}


def pasos(c):
    return [(x.split(">") + [None])[:2] for x in SOLUCION[c].replace("\n", "").split(";")]


def juega(c, cada=None):
    """[(orden, sitio al acabar, mensajes)] de la solucion entera, desde el principio de la parte."""
    P, o = Partida(c), []
    P.en(1)
    M = P.m.mem

    def di(f):
        m = P.di(f)
        o.append((f, P.sitio(), m, P.textos()))
        if cada:
            cada(P)
        return m
    for f, s in pasos(c):
        if c == "b" and not P.marca(27) and M[0xD9ED] >= 18:
            di("DORMIR")
        di(f)
        if s == "fin":
            if not P.fin:
                raise AssertionError("%s: tenia que acabar" % f)
        elif P.fin or s and P.sitio() != int(s):
            raise AssertionError("%s: esta en %d y esperaba %s %s" % (f, P.sitio(), s, P.textos()))
    return P, o


PRUEBAS = [
    # muertes de la primera parte
    ("a", 1, {}, ["ENTRAR VENTANA"], [12], "fin"),
    ("a", 4, dict(marcas=[8, 10]), ["ABRIR ALACENA"], [31], "fin"),
    ("a", 4, dict(marcas=[8, 9, 10]), ["ABRIR ALACENA", "EXAMINAR ALACENA"], [32, 29], 4),
    ("a", 10, dict(marcas=[8, 26], llevas=[10]), ["VELAR ARMAS"], [242], 10),
    ("a", 10, dict(marcas=[8, 26], llevas=[12]), ["VELAR ARMAS"], [95], 10),
    ("a", 10, dict(marcas=[8, 26]), ["DORMIR"], [94], "fin"),
    ("a", 10, dict(marcas=[8, 26], llevas=[10, 12]), ["VELAR ARMAS", "VELAR ARMAS"], [91, 92], 10),
    ("a", 21, {}, ["SUR"], [], "fin"),
    ("a", 22, {}, ["SUR"], [], "fin"),
    ("a", 42, {}, ["OESTE"], [], "fin"),
    ("a", 27, {}, ["LUCHAR OVEJAS", "LUCHAR OVEJAS"], [84, 85], "fin"),
    ("a", 27, {}, ["LUCHAR OVEJAS", "ESTE"], [84, 87], 27),
    ("a", 27, dict(marcas=[24], llevas=[11]), ["ESTE"], [83], "fin"),
    ("a", 43, {}, ["GOLPEAR ARBOL", "GOLPEAR ARBOL"], [80, 119], "fin"),
    ("a", 45, {}, ["OESTE"], [62], "fin"),
    ("a", 42, dict(llevas=[5]), ["COMER AMANITA"], [], "fin"),
    ("a", 43, {}, ["SUBIR ARBOL"], [58], "fin"),
    ("a", 25, dict(contadores=[(0xDADE, 38)]), ["MIRAR"], [123], 25),
    ("a", 25, dict(contadores=[(0xDADE, 48)]), ["MIRAR"], [124], "fin"),
    # lo que se puede hacer sin que haga falta
    ("a", 9, dict(marcas=[8]), ["SUR", "ABRIR PUERTA", "ARREGLAR CERRADURA"], [35, 89, 39], 9),
    ("a", 9, dict(marcas=[8], llevas=[13]), ["ARREGLAR CERRADURA", "SUR"], [38, 121], 10),
    ("a", 16, dict(llevas=[11]), ["LUCHAR ODRES", "EXAMINAR ODRES", "BEBER VINO"], [70, 71, 73], 16),
    ("a", 41, {}, ["ABRIR PUERTA", "LLAMAR PUERTA"], [69, 68], 18),
    ("a", 32, {}, ["LEER BANDO"], [47], 32),
    # respuestas graciosas
    ("a", 1, {}, ["DEJAR CAMISA", "MIERDA", "ROMPER LIBROS", "AYUDAR"], [156, 120, 157, 1], 1),
    ("a", 2, {}, ["DORMIR"], [207], 2),
    ("a", 2, {}, ["ENTRAR CAMA"], [20], 2),
    ("a", 44, {}, ["ATRAVESAR"], [242], 44),
    # muertes de la segunda
    ("b", 1, {}, ["OESTE", "LUCHAR OVEJAS"], [1, 2], "fin"),
    ("b", 2, dict(marcas=[27, 62], llevas=[7]), ["HABLAR MONJES", "COGER DONCELLA", "LUCHAR MONJES"], [5, 9, 4], "fin"),
    ("b", 4, {}, ["LUCHAR MOLINO"], [13], "fin"),
    ("b", 4, {}, ["ENTRAR MOLINO"], [12], "fin"),
    ("b", 42, {}, ["OESTE"], [33], "fin"),
    ("b", 42, {}, ["CANTAR", "CANTAR"], [35, 46], "fin"),
    ("b", 60, {}, ["NORTE"], [235], "fin"),
    ("b", 24, {}, ["GOLPEAR ARBOLES"], [223], "fin"),
    ("b", 24, {}, ["ESCALAR ARBOLES"], [236], "fin"),
    ("b", 21, {}, ["GOLPEAR ARBOLES", "GOLPEAR ARBOLES"], [224, 223], "fin"),
    ("b", 26, dict(marcas=[-27], contadores=[(0xD9ED, 13)]), ["MIRAR"], [160], 26),
    ("b", 26, dict(marcas=[-27], contadores=[(0xD9ED, 18)]), ["MIRAR"], [161], "fin"),
    ("b", 26, dict(marcas=[-27], contadores=[(0xD9EC, 8)]), ["DORMIR"], [162, 161], "fin"),
    ("b", 26, dict(marcas=[27], contadores=[(0xD9EB, 48)]), ["MIRAR"], [164], 26),
    ("b", 26, dict(marcas=[27], contadores=[(0xD9EB, 58)]), ["MIRAR"], [165], "fin"),
    ("b", 12, dict(marcas=[6]), ["MIRAR"], [17], "fin"),
    # y sus respuestas
    ("b", 5, {}, ["DEJAR CAMISA", "MIERDA", "ROMPER PUERTA", "CANTAR", "AYUDAR", "BEBER VINO"], ["HACE DEMASIADO FRIO.", 197, 198, 120, 199, 157], 5),
    ("b", 14, {}, ["ESTE", "HABLAR VIGILANTE", "LEER CARTEL", "EXAMINAR CARTEL"], [21, 22, 242, 23], 14),
    ("b", 13, {}, ["TOSER", "CANTAR", "EXAMINAR ESPEJO"], [18, 19, 20], 13),
]


def prueba(P, x):
    """Escribe las ordenes y devuelve (mensajes, donde acaba)."""
    _c, s, e, ord_, _m, _f = x
    P.en(s, **e)
    dicho = []
    for f in ord_:
        dicho += [k for k in P.di(f) if k != 243]
        if P.fin:
            break
    return dicho, "fin" if P.fin else P.sitio()


def main():
    mal = 0
    for c in "ab":
        P, o = juega(c)
        print("== solucion", c, len(o), "ordenes")
        for f, s, _m, t in o:
            print("  %-28s %3d  %s" % (f, s, " / ".join(t)))
        for x in PRUEBAS:
            if x[0] == c:
                r = prueba(P, x)
                bien = r == (x[4], x[5])
                mal += not bien
                print("  %s %s %s %s -> %s%s" % ("ok " if bien else "MAL", c, x[1], x[3], r, "" if bien else "   esperaba %s" % ((x[4], x[5]),)))
    return mal


if __name__ == "__main__":
    sys.exit(main())
