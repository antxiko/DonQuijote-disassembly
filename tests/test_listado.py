"""Lo que se puede comprobar con los listados y la cinta, sin ejecutar el juego. Solo la biblioteca de Python."""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import mapas  # noqa: E402
import monta_cintas as MC  # noqa: E402
import textos_en  # noqa: E402
from modulos import FICHEROS, JUEGO, MODULOS, SHA, bloque, raw  # noqa: E402
from partes import TABLAS, abre  # noqa: E402
from reconoce import numero, tapadas  # noqa: E402

CON_CODIGO = ["arranca_a", "arranca_b", "dibuja_a", "dibuja_b", "ranura", "pantalla", "motor_a", "motor_b", "muda1_a", "muda1_b", "muda2_a", "muda2_b", "muda3_a", "muda3_b"]


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def asm(m):
    return lee("src", m + ".asm")


def instrucciones(m):
    r = []
    for ln in asm(m).splitlines():
        x = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})\b\s*(;.*)?$", ln)
        if x and not re.match(r"def[bwm]\s", x.group(1)):
            r.append((int(x.group(2), 16), x.group(1), x.group(3) or ""))
    return r


class Cintas(unittest.TestCase):
    def test_sha_de_las_cintas(self):
        for c in "ab":
            with open(os.path.join(RAIZ, "quijote_%s.tsx" % c), "rb") as f:
                self.assertEqual(hashlib.sha256(f.read()).hexdigest(), SHA[c])

    def test_los_listados_rehacen_las_cintas(self):
        d = os.path.join(RAIZ, "work", "prueba")
        os.makedirs(d, exist_ok=True)
        pasmo = shutil.which("pasmo") or os.path.expanduser("~/AppData/Local/Programs/pasmo/pasmo.exe")
        for m in MODULOS:
            subprocess.run([pasmo, "--bin", os.path.join("src", m + ".asm"), os.path.join(d, m + ".bin")], check=True, capture_output=True, cwd=RAIZ)
        for c in "ab":
            self.assertEqual(hashlib.sha256(MC.monta(c, d)).hexdigest(), SHA[c])

    def test_lo_que_comparten_las_dos_caras(self):
        self.assertEqual(bloque("a", 12), bloque("b", 11))
        self.assertEqual(bloque("a", 14), bloque("b", 13))

    def test_los_ficheros_miden_lo_que_dicen(self):
        for c in "ab":
            for _n, _carga, _arranca, ms in FICHEROS[c]:
                self.assertTrue(all(m in MODULOS for m in ms))


class Listado(unittest.TestCase):
    def test_segunda_linea(self):
        for m in MODULOS:
            self.assertEqual(asm(m).splitlines()[1], "; " + JUEGO + MODULOS[m][5])

    def test_comentado(self):
        i = [x for m in CON_CODIGO for x in instrucciones(m)]
        self.assertGreater(len(i), 2300)
        self.assertGreaterEqual(sum(1 for x in i if x[2]) / len(i), 0.5)

    def test_rutinas_llamadas_con_nombre(self):
        for m in MODULOS:
            self.assertEqual(re.findall(r"^\tcall (?:\w+,)?(L_[0-9A-F]{4})", asm(m), re.M), [], m)

    def test_ni_un_byte_sin_explicar(self):
        for m in MODULOS:
            self.assertNotIn("sin identificar", asm(m), m)

    def test_no_sobra_ningun_listado(self):
        self.assertEqual(sorted(x[:-4] for x in os.listdir(os.path.join(RAIZ, "src")) if x.endswith(".asm")), sorted(MODULOS))

    def test_ni_un_nombre_de_otro_juego(self):
        otros = ["Turbo " + "Girl", "Narco " + "Police", "West " + "Bank", "Navy " + "Moves", "Capitan " + "Trueno", "Freddy " + "Hardest", "Jaba" + "to", "Cozu" + "mel"]
        for c in ("src", "tools", "tests"):
            for f in os.listdir(os.path.join(RAIZ, c)):
                if f.endswith((".py", ".asm", ".mano", ".notes", ".txt", ".c", ".sh")) and f != "test_web.py":
                    t = lee(c, f).lower()
                    for o in otros:
                        self.assertNotIn(o.lower(), t, f)

    def test_la_herramienta_general_no_nombra_este_juego(self):
        t = lee("tools", "aventura.py").lower()
        for x in ("quijote", "sancho", "0x5009", "0x59db"):
            self.assertNotIn(x, t)


class Datos(unittest.TestCase):
    def setUp(self):
        self.A = {c: abre(c) for c in "ab"}

    def test_cuantos_hay(self):
        r = {}
        for c, A in self.A.items():
            T = TABLAS[c]
            r[c] = [len(x) for x in (A.fichas(T["localidades"])[0], A.fichas(T["mensajes"])[0], A.palabras(T["nombres"])[0], A.palabras(T["verbos"])[0], A.sitios(), A.objetos(), A.programa())]
        self.assertEqual(r, {"a": [33, 145, 60, 39, 33, 16, 340], "b": [33, 115, 47, 44, 34, 19, 301]})

    def test_todos_los_mensajes_que_pide_el_basic_existen(self):
        for c, A in self.A.items():
            men = {n for _p, n, _t in A.fichas(TABLAS[c]["mensajes"])[0]}
            pide = {int(x) for _a, _n, _b, t in A.programa() for x in re.findall(r"USR2\((\d+)", t)}
            self.assertEqual(pide - men, set())

    def test_traducidos_todos(self):
        for c, A in self.A.items():
            self.assertEqual({n for _p, n, _t in A.fichas(TABLAS[c]["mensajes"])[0]}, set(textos_en.MENSAJES[c]))
            self.assertEqual({p["n"] for p in mapas.mapa(c)} - set(textos_en.SITIOS[c]), set())

    def test_palabras_tapadas(self):
        """PIEDRA casa antes con PIEDRAS (42), y en la segunda parte ARRANCAR con el verbo 32, que no usa nadie."""
        r = {(c, t): tapadas(A.palabras(TABLAS[c][t])[0]) for c, A in self.A.items() for t in ("nombres", "verbos")}
        self.assertEqual(r, {("a", "nombres"): [("PIEDRA", 15, 42)], ("a", "verbos"): [], ("b", "nombres"): [], ("b", "verbos"): [("ARRANCAR", 7, 32)]})
        v = self.A["a"].palabras(TABLAS["a"]["verbos"])[0]
        self.assertEqual([numero(x, v) for x in ("EXAMINA", "MIRA", "ABRE", "COGE", "COGIENDO")], [16, 9, 0, 7, 0])

    def test_el_molino_no_se_copia(self):
        """La ficha 11 esta en 0x8DA9 y muda1_b copia desde 0x8E20."""
        d = raw("molino_b")
        self.assertEqual((d[0], d[1] | d[2] << 8, len(d)), (11, 0x73, 0x77))
        self.assertNotIn(11, {n for _p, n, _t in self.A["b"].fichas(TABLAS["b"]["localidades"])[0]})
        self.assertIn(11, self.A["b"].sitios())
        self.assertIn(bytes([0x21, 0x20, 0x8E]), raw("muda1_b"))

    def test_la_linea_6017_no_puede_cumplirse(self):
        """M% vale 64 (la marca 22 es el bit 6) y A% vale 1: el AND del BASIC es de bits y da 0. Por eso no salta el parentesis que le falta."""
        t = {n: t for _a, n, _b, t in self.A["a"].programa()}[6017]
        self.assertEqual(t, "IFVE%=16ANDN1%=11ANDM%ANDA%THENA=USR2(114:GOTO36")
        self.assertEqual(-1 & -1 & (1 << (22 & 7)) & 1, 0)

    def test_dibujos(self):
        self.assertEqual([len({p for v in A.dibujos().values() for p in v}) for A in self.A.values()], [17, 17])

    def test_mapa(self):
        d = {"norte": (0, -1), "sur": (0, 1), "este": (1, 0), "oeste": (-1, 0)}
        for c in "ab":
            m = mapas.mapa(c)
            P = {p["n"]: (p["x"], p["y"]) for p in m}
            self.assertEqual(len(P), 33)
            self.assertEqual(len(set(P.values())), 33)
            for p in m:
                for s in p["salidas"]:
                    if s["por_es"] in d and (p["n"], s["a"]) != (21, 80):
                        self.assertEqual((P[s["a"]][0] - p["x"], P[s["a"]][1] - p["y"]), d[s["por_es"]], (c, p["n"], s))


if __name__ == "__main__":
    unittest.main()
