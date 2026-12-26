"""Las notas de los datos con formato: cada texto, cada palabra, cada objeto, cada dibujo y cada linea del BASIC, con lo que es al lado.
Lo que hace cada linea IF ... THEN lo dice tools/aventura.py, y aqui se le pone nombre a las marcas."""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic  # noqa: E402
from aventura import memoria  # noqa: E402
from modulos import MODULOS, raw  # noqa: E402
from partes import MARCAS, SITIOS, TABLAS, VARIABLES, abre  # noqa: E402

LINEAS = {
    1: "Empieza por la 9", 2: "No la usa nadie", 3: "El salto a la tabla del sitio: la 90 escribe aqui el numero de linea, sitio x 100", 4: "Pone el DATA en el dibujo del sitio: la 7000 escribe aqui el numero, 7100 + sitio",
    9: "0xFBB1 a 1 deja sin efecto CTRL+STOP; si algo falla, a la linea de los errores", 10: "La pantalla y las diez USR, que son los puentes del listado dibuja", 25: "Prepara la letra y los sitios, y borra el hueco del dibujo",
    30: "El titulo, linea a linea", 31: "Espera un rato o una tecla", 33: "Describe el sitio y lo dibuja", 35: "Apunta la linea 3 a la tabla del sitio", 36: "Vuelta: primero lo que pasa solo",
    37: "Lee una frase y saca el verbo (VE), la segunda palabra (N1) y la ultima (AD)", 38: "A la tabla del sitio", 39: "Nada del sitio vale: a las ordenes que valen en todas partes", 40: "Otra orden",
    70: "Pide el nombre para grabar o cargar", 71: "Espera una tecla", 72: "Borrar y RETURN", 73: "Hasta seis letras", 74: "Otra tecla", 75: "Graba en la cinta las marcas, los sitios, lo que llevas y donde estas", 76: "Carga una partida",
    77: "El objeto OB pasa al sitio RD", 80: "Cambia de sitio", 90: "Escribe en la linea 3 el numero de linea del sitio (0x8018-0x801A)", 91: "Parte un numero en dos bytes", 92: "Se acaba: <<pulsa una tecla>> y vuelta al titulo",
    93: "M = la marca M", 94: "Pone la marca M", 95: "Quita la marca M", 96: "Una pausa", 97: "H = si el objeto esta aqui", 98: "A = si el objeto esta aqui o lo llevas", 99: "C = si llevas el objeto",
    7000: "Si hay dibujos, borra el hueco y busca el DATA del sitio", 7001: "Lee la direccion de un trozo; 255, ya no hay mas", 7002: "Lo dibuja"}
SUELTAS = {
    "a": {32: "Borra las marcas y el hambre", 6100: "Otra orden", 7300: "Cualquier error del BASIC acaba aqui, sea de la cinta o no", 7301: "Un RETURN que puede no tener de donde volver", 6101: "Objeto y mensaje de EXAMINAR",
          6102: "Lo que se come sin morir", 6103: "Nombre y mensaje de EXAMINAR en las calles (sitios 31 a 39)", 6104: "Nombre y mensaje de EXAMINAR bajo techo (menos de 20)", 6105: "Nombre y mensaje de EXAMINAR en el bosque (41 a 49)",
          6106: "Nombre y mensaje de EXAMINAR en los caminos (21 a 29)"},
    "b": {32: "Borra las marcas y los contadores y da el vino, la espada y la camisa", 6600: "Otra orden", 8000: "La puerta de la segunda parte: ensena el texto 201 y lee una frase",
          8001: "Solo vale si no hay verbo y la segunda palabra y la ultima son las dos la numero 47 (BALSAMO, FIERABRAS, INGREDIENTES, POCIMA o SOPA)", 8002: "Cualquier error del BASIC acaba aqui, sea de la cinta o no",
          8003: "Un RETURN que puede no tener de donde volver", 6601: "Objeto y mensaje de EXAMINAR", 6602: "Lo que se come y lo que se dice"}}
CARGADOR = {1: "El BASIC, por debajo del que dibuja; 0xFCAB a 1: mayusculas", 2: "Carga MENU sin arrancarlo, y SLOT, que busca donde esta la RAM y la deja en 0xDFCC",
            3: "Prepara lo mismo a mano, en 0xDFC9-0xDFCB: las ranuras con la RAM delante y las que hay ahora", 4: "La pantalla, los textos, los dibujos y la aventura"}


def limpio(t):
    return "".join(c if 32 <= ord(c) < 127 else "." for c in t)


def fichas(L, A, p, que):
    r, fin = A.fichas(p)
    for a, n, t in r:
        nom = {"sitio": "Sitio %d" % n, "mensaje": "Mensaje %d" % n}[que]
        L.append("D 0x%04x 0x%04x %s_%d %s: %s" % (a, a + len(t) + 4, que, n, nom, limpio(t)))
        L.append("F 0x%04x 3,%d,1" % (a, max(len(t), 1)))
    L.append("D 0x%04x 0x%04x fin_%ss el final de la lista" % (fin, fin + 1, que))
    return fin + 1


def palabras(L, A, p, que):
    r, fin = A.palabras(p)
    for a, n, v in r:
        q = p2 = a + A.m[a + 2] + 4
        L.append("D 0x%04x 0x%04x %s_%d %s %d: %s" % (a, q, que, n, que.capitalize(), n, ", ".join(v)))
        L.append("F 0x%04x 3,%d,1" % (a, p2 - a - 4))
    L.append("D 0x%04x 0x%04x fin_%ss el final de la lista" % (fin, fin + 1, que))
    return fin + 1


def textos(cara, m):
    A, T, L = abre(cara), TABLAS[cara], []
    a = fichas(L, A, T["localidades"], "sitio")
    assert a == T["mensajes"]
    a = fichas(L, A, a, "mensaje")
    fin = T["nombres"] if cara == "a" else a
    L.append("B 0x%04x Las descripciones de los sitios. Cada ficha: el numero, el largo (dos bytes), el texto y un 0." % T["localidades"])
    L.append("B 0x%04x Los mensajes, con el mismo formato." % T["mensajes"])
    let = T["letra"]
    L.append("D 0x%04x 0x%04x letra La letra: 60 dibujos de 8 x 8, del espacio (0x20) en adelante, que se copian a la VRAM en 0x1000" % (let, let + 0x1DA if cara == "a" else let + 0x1DB))
    L.append("F 0x%04x 8" % let)
    a = palabras(L, A, T["nombres"], "nombre")
    a = palabras(L, A, T["verbos"], "verbo")
    L.append("B 0x%04x Las palabras que no son verbos: el numero, cuantas hay, el largo, las palabras con una coma detras de cada una y un 0." % T["nombres"])
    L.append("B 0x%04x Los verbos, con el mismo formato." % T["verbos"])
    return L, fin, a


def dibujos(cara, m):
    A, L, org = abre(cara), [], MODULOS[m][0]
    quien = {}
    for s, v in A.dibujos().items():
        for p in v:
            quien.setdefault(p, []).append(s)
    p, k, hasta = org, 0, org + MODULOS[m][1]
    while p < hasta:
        o, fin = A.dibujo(p)
        s = quien.get(p)
        k += 1
        nom = "Lo usa%s: %s" % ("n" if s and len(s) > 1 else "", ", ".join("%d (%s)" % (x, SITIOS[cara][x][0]) for x in s)) if s else "No lo pide ningun DATA"
        L.append("D 0x%04x 0x%04x dibujo_%04X %d ordenes. %s" % (p, fin + 1, p, len(o), nom))
        w, i = [], 0
        for _a, _n, x in o:
            w.append(str(1 + len(x)))
        L.append("F 0x%04x %s" % (p, ",".join(w + ["1"])))
        p = fin + 1
    L.append("B 0x%04x Los dibujos: ordenes seguidas y 0xFF al final. 1 PAINT x,y; 2 LINE x,y-x,y y modo (0 raya, 1 caja, 2 caja llena); 3 LINE hasta x,y y modo; 4 COLOR;" % org)
    L.append("B 0x%04x 5 CIRCLE x,y,radio; 6 PSET x,y. El listado dibuja se las pasa a las rutinas del propio BASIC." % org)
    return L


def con_marcas(t, cara):
    return re.sub(r"marca (\d+)", lambda x: "la marca %s%s" % (x.group(1), " (%s)" % MARCAS[cara][int(x.group(1))] if int(x.group(1)) in MARCAS[cara] else ""), t.replace("la marca", "marca"))


def programa(m, dicho, cara=None):
    org, d = MODULOS[m][0], raw(m)
    mem = memoria([(d, org)])
    reglas = {r["linea"]: r for r in abre(cara).reglas()} if cara else {}
    L = ["D 0x%04x 0x%04x cero el 0 que va delante de un programa en BASIC" % (org, org + 1)]
    for a, n, b, t in basic.lineas(mem, org + 1):
        q = dicho.get(n, "")
        if n in reglas:
            r = reglas[n]
            si = con_marcas(r["si"], cara)
            q = "Si %s: %s" % (si, con_marcas("; ".join(r["hace"]), cara) or "sigue")
            if r["sitio"]:
                q = "[%s] " % SITIOS[cara][r["sitio"]][0] + q
        elif cara and 7100 < n < 7300 and t.startswith("DATA"):
            q = "Los dibujos de: %s" % SITIOS[cara][n - 7100][0]
        elif not q and cara and t.startswith("GOTO39"):
            q = "Nada de este sitio vale: a las ordenes de todas partes"
        L.append("D 0x%04x 0x%04x linea_%d %d %s%s" % (a, a + len(b), n, n, limpio(t), "  ==> " + limpio(q) if q else ""))
        fin = a + len(b)
    L.append("D 0x%04x 0x%04x fin_del_programa el enlace a 0 que acaba el programa" % (fin, fin + 2))
    return L, fin + 2


def motor(cara, m):
    A, T, L = abre(cara), TABLAS[cara], []
    n = T["objetos"] - T["sitios"]
    L.append("D 0x%04x 0x%04x sitios Los numeros de los sitios (%d, con el 0, que es <<ninguna parte>>), en el orden en que tienen su ficha en la memoria" % (T["sitios"], T["objetos"], n))
    o = A.objetos()
    N = {x: t for _p, x, t in A.letreros()}
    for p, s, x, w in o:
        L.append("D 0x%04x 0x%04x objeto_%d %s: %s, pesa %d" % (p, p + 3, x, N.get(x, x), "empieza en %d (%s)" % (s, SITIOS[cara][s][0]) if s else "todavia no esta en ninguna parte", w))
    f = o[-1][0] + 3
    L.append("D 0x%04x 0x%04x fin_objetos el final de la lista" % (f, f + 1))
    L.append("B 0x%04x Donde empieza cada objeto: sitio, objeto y peso." % T["objetos"])
    p = 0
    for p, x, t in A.letreros():
        L.append("D 0x%04x 0x%04x letrero_%d Objeto %d: %s" % (p, p + len(t) + 2, x, x, t))
        L.append("F 0x%04x 1,%d,1" % (p, len(t)))
        p += len(t) + 2
    L.append("D 0x%04x 0x%04x fin_letreros el final de la lista" % (p, p + 1))
    L.append("B 0x%04x El nombre de cada objeto: su numero, el texto y un 0." % T["letreros"])
    return L, p + 1


def notas(m):
    cara = m[-1]
    fin = MODULOS[m][0] + MODULOS[m][1]
    if m.startswith("textos"):
        return textos(cara, m)[0]
    if m.startswith("dibujos"):
        return dibujos(cara, m)
    if m.startswith("programa"):
        return programa(m, {**LINEAS, **SUELTAS[cara]}, cara)[0]
    if m.startswith("arranque"):
        L, p = programa(m, CARGADOR)
        return L + (["D 0x%04x 0x%04x detras un byte de mas" % (p, fin)] if p < fin else [])
    if m.startswith("motor"):
        return motor(cara, m)[0]
    if m == "molino_b":
        d = raw(m)
        t = d[3:-1].decode("latin1")
        return ["D 0x%04x 0x%04x sitio_11 Sitio 11 (dentro del molino): %s" % (fin - len(d), fin, t), "F 0x%04x 3,%d,1" % (fin - len(d), len(t)),
                "B 0x%04x La descripcion del interior del molino. Esta en la cinta, delante de las demas, pero muda1_b empieza a copiar en 0x8E20, justo detras:" % (fin - len(d)),
                "B 0x%04x no llega nunca a la memoria del juego, y al entrar en el molino no se describe nada." % (fin - len(d))]
    return []
