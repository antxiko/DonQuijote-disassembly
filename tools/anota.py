#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/<modulo>.mano) y con lo que se deduce solo.

  - una linea "0f1a texto" comenta la instruccion de esa direccion; "= 0f1a a|b||c" reparte comentarios entre las que siguen;
  - las demas (L, B, D, F) pasan tal cual; tools/notas_datos.py anade las de los datos que tienen formato;
  - lo que queda sin comentar y lee o escribe una variable lleva su nombre (src/variables.txt); las llamadas, lo que hace la rutina
    (src/rutinas.txt);
  - los listados que son el mismo codigo que otro (COMO, en tools/modulos.py) copian de el lo escrito a mano, corrido lo que haga falta;
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import COMO, MODULOS, raw  # noqa: E402
from z80trace import Tracer  # noqa: E402
import notas_datos  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
class Modulo:
    def __init__(self, m):
        self.raw, self.org = raw(m), MODULOS[m][0]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def corre(ln, desde, hasta, d):
    """Una linea escrita a mano para otro listado, con su direccion corrida; None si no cae en el trozo."""
    x = re.match(r"(= |[LBDF] 0x|)([0-9a-f]{4})(.*)$", ln)
    a = int(x.group(2), 16)
    if not desde <= a < hasta:
        return None
    r = x.group(3)
    if x.group(1) == "D 0x":
        p = r.split(" ", 2)
        r = " 0x%04x %s" % (int(p[1], 16) + d, p[2])
    return "%s%04x%s" % (x.group(1), a + d, r)


def lee(n):
    """src/<n>.mano y sus continuaciones, y lo que comparte con otro listado."""
    out = []
    for _m, otro, desde, hasta, d in [c for c in COMO if c[0] == n]:
        out += [x for x in (corre(ln, desde, hasta, d) for ln in lee(otro)) if x]
    for p in [n] + ["%s_%d" % (n, k) for k in range(2, 9)]:
        p = os.path.join(S, p + ".mano")
        if os.path.exists(p):
            with open(p, encoding="utf-8") as f:
                out += [re.sub(r"^([LBDF]) (?!0x)", r"\1 0x", x.rstrip("\n")) for x in f if x.strip() and not x.startswith("#")]
    return out


MAL = []


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                MAL.append("%s: no es el principio de una instruccion: %s" % (nombre, ln))
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables(fichero="variables.txt"):
    v = {}
    with open(os.path.join(S, fichero), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def nombres(m, mod, hechos, va):
    """Los comentarios que salen solos: el campo o la variable que se toca y lo que hace la rutina a la que se va."""
    out = []
    ru = variables("rutinas.txt")
    for a in mod.ins:
        if a in hechos:
            continue
        n = mod.t.ilen(a)
        op, op2 = mod.b(a), mod.b(a, 1) if n > 1 else 0
        if op in (0xFD, 0xDD) and n >= 3 and op2 not in (0x21, 0x22, 0x2A):
            continue
        v = mod.oper(a)
        if v is not None and (op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4)):
            if v in ru:
                out.append("C 0x%04x %s" % (a, ru[v]))
            continue
        if v is None:
            continue
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73)) or (op in (0xDD, 0xFD) and op2 == 0x22)
        if v in va:
            out.append("C 0x%04x %s%s" % (a, "guarda " if guarda else "", va[v]))
        elif v in mod.dentro and guarda:
            out.append("C 0x%04x lo escribe dentro de la instruccion de 0x%04X" % (a, mod.dentro[v]))
    return out


PUERTOS = {(0xD3, 0x98): "un byte a la VRAM", (0xDB, 0x98): "un byte de la VRAM", (0xD3, 0x99): "al VDP", (0xDB, 0x99): "el estado del VDP, que ademas quita el aviso",
           (0xD3, 0xA0): "que registro del PSG", (0xD3, 0xA1): "su valor", (0xDB, 0xA2): "lo que dice ese registro", (0xD3, 0xA8): "las ranuras primarias",
           (0xDB, 0xA8): "las ranuras primarias", (0xDB, 0xA9): "la fila del teclado: un 0 en cada tecla apretada", (0xD3, 0xAA): "que fila del teclado", (0xDB, 0xAA): "el puerto C del teclado",
           (0xD3, 0xAB): "un bit del puerto C: el motor de la cinta"}
DOBLA = {(0x29,): ("HL por", 1), (0x87,): ("A por", 1), (0xCB, 0x27): ("A por", 1), (0xCB, 0x3F): ("A entre", 1), (0xCB, 0x3B): ("E entre", 1), (0xCB, 0x38): ("B entre", 1),
         (0xCB, 0x3C, 0xCB, 0x1D): ("HL entre", 2), (0xCB, 0x3C, 0x1F): ("HL entre", 2), (0xCB, 0x3A, 0xCB, 0x1B): ("DE entre", 2)}


def seguidas(mod, hechos, D):
    """Lo que se deduce de la propia instruccion: el puerto que toca, por cuanto multiplica una ristra de sumas, y a que tabla apunta."""
    out, k = [], 0
    ins = mod.ins
    while k < len(ins):
        a = ins[k]
        n = mod.t.ilen(a)
        op = mod.b(a)
        if op in (0xD3, 0xDB) and (op, mod.b(a, 1)) in PUERTOS and a not in hechos:
            out.append("C 0x%04x %s" % (a, PUERTOS[op, mod.b(a, 1)]))
        v = mod.oper(a)
        if a not in hechos and v in D and op in (0x01, 0x11, 0x21, 0xDD, 0xFD) and (op < 0x80 or mod.b(a, 1) == 0x21):
            out.append("C 0x%04x %s" % (a, D[v]))
        salto = 1
        for pat, (t, cuantas) in DOBLA.items():
            j = k
            while j + cuantas <= len(ins) and tuple(mod.raw[ins[j] - mod.org:ins[j] - mod.org + len(pat)]) == pat and (cuantas == 1 or ins[j + 1] == ins[j] + 2):
                j += cuantas
            veces = (j - k) // cuantas
            if veces > 1:
                fin = ins[j - 1]
                if fin not in hechos:
                    out.append("C 0x%04x %s %d" % (fin, t, 2 ** veces))
                salto = j - k
                break
        k += salto
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    mods = {m: Modulo(m) for m in MODULOS}
    for m in MODULOS:
        reparte(lee(m), mods[m], m)
    if MAL:
        raise SystemExit("\n".join(MAL))
    for m, mod in mods.items():
        L = reparte(lee(m), mod, m) + notas_datos.notas(m)
        L += nombres(m, mod, {int(x.split()[1], 16) for x in L if x[0] == "C"}, variables("variables.txt"))
        D = {int(x.split()[1], 16): x.split(None, 4)[4].split(". ")[0].split(": ")[0][:88] for x in L if x[0] == "D" and len(x.split()) > 4}
        L += seguidas(mod, {int(x.split()[1], 16) for x in L if x[0] == "C"}, D)
        L += etiquetas(mod, L)
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/*.mano y tools/notas_datos.py. No se edita.\n" + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
