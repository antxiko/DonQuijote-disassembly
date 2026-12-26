"""Lo que solo se ve ejecutando la aventura: necesita la BIOS de un MSX1 (MSX_BIOS), gcc, PIL y numpy. Sin BIOS, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from PIL import Image  # noqa: E402
import pantalla as V  # noqa: E402
import partida as P  # noqa: E402
import solucion as S  # noqa: E402
import sonidos  # noqa: E402


def ventana(p):
    """Las ocho lineas de texto, desde la VRAM."""
    v = p.m.vram
    return ["".join(chr(c + 32) for c in v[0x1A00 + 32 * i:0x1A20 + 32 * i]).rstrip() for i in range(8)]


def imagen(f):
    """La publicada, o la recien hecha si todavia no hay web."""
    r = os.path.join(RAIZ, "docs", "imagenes", f)
    return r if os.path.exists(r) else os.path.join(RAIZ, "work", "web", "imagenes", f)


class Juego(unittest.TestCase):
    def parte(self, c):
        return P.Partida(c)

    def test_soluciones(self):
        _p, a = S.juega("a")
        _q, b = S.juega("b")
        self.assertEqual((len(a), len(b)), (56, 102))
        self.assertEqual((a[-1][2], b[-1][2]), ([83, 243], [17, 243]))

    def test_pruebas(self):
        for c in "ab":
            p = self.parte(c)
            for x in S.PRUEBAS:
                if x[0] == c:
                    self.assertEqual(S.prueba(p, x), (x[4], x[5]), x[:4])

    def test_la_clave(self):
        p = self.parte("b")
        r = {}
        for k in ("EL BALSAMO DE FIERABRAS", "LA SOPA", "UN BALSAMO", "SOPA", "BEBER SOPA", "HOLA"):
            p.m.vuelve(p.titulo)
            p.escribe(k)
            p.m.un_cuadro()
            p.m.hasta_pc(0x71B7)
            r[k] = p.m.hasta_pc(P.DESCRIBE, P.MENSAJE) == P.DESCRIBE
        self.assertEqual(r, {"EL BALSAMO DE FIERABRAS": True, "LA SOPA": True, "UN BALSAMO": True, "SOPA": False, "BEBER SOPA": False, "HOLA": False})

    def test_el_molino_sale_sin_describir(self):
        p = self.parte("b").en(4)
        p.di("ENTRAR MOLINO CUIDADO")
        self.assertEqual(p.sitio(), 11)
        self.assertFalse(any("SACOS" in x for x in ventana(p)))
        self.assertEqual(ventana(p)[6], ".")

    def test_la_botella_llena_no_se_ve(self):
        p = self.parte("a").en(16, marcas=[22], llevas=[11])
        self.assertEqual(p.di("EXAMINAR BOTELLA"), [125])

    def test_subir_piedra_no_vale(self):
        p = self.parte("a").en(22, dejados=[(15, 22)])
        self.assertEqual(p.di("SUBIR PIEDRA"), [128])
        self.assertEqual(p.di("SUBIR PEDRUSCO"), [53])

    def test_coger_pan_sin_poder(self):
        p = self.parte("b").en(11, llevas=[8])
        self.assertEqual(p.di("COGER PAN"), [248, 254])
        self.assertEqual((p.donde(14), p.marca(91)), (11, 1))

    def test_sin_vino_no_hay_balsamo(self):
        p = self.parte("b").en(41, marcas=[20])
        self.assertEqual(p.di("BEBER VINO"), [157])
        self.assertEqual(p.donde(6), 0)
        self.assertEqual(p.di("DEJAR VINO"), [246])

    def test_las_pantallas_publicadas(self):
        for c, s in (("a", 1), ("a", 26), ("a", 4), ("b", 2), ("b", 24), ("b", 41)):
            p = self.parte(c).en(s, marcas=[27, 62] if c == "b" else [])
            with Image.open(imagen("loc_%s_%02d.png" % (c, s))) as im:
                b = im.convert("RGB").resize((256, 192), Image.NEAREST).tobytes()
            self.assertEqual(b, V.imagen(p.m.indices()).convert("RGB").tobytes(), (c, s))
            h = p.m.un_cuadro() or p.m.un_cuadro()             # y lo que pinta el haz es lo mismo que dice la VRAM
            self.assertIsNone(h)
            self.assertEqual([[x or 1 for x in f] for f in p.m.lo_que_se_ve()], [[x or 1 for x in f] for f in p.m.indices()])

    def test_solo_suena_el_pitido(self):
        """Las dos soluciones enteras: todo lo que va al PSG es de los registros del pitido y del mezclador."""
        c = sonidos.pitido()
        self.assertEqual(sorted({r for x in c for r, _v in x}), [0, 1, 7, 8, 9, 10])
        for cara in "ab":
            p = self.parte(cara).en(1)
            p.m.al_psg()
            for f, _s in S.pasos(cara)[:12]:
                n = len(f) + 1
                p.di(f)
                v = [x for x in p.m.al_psg() if x[1] == 8 and x[2]]
                self.assertEqual(len(v), n, f)


if __name__ == "__main__":
    unittest.main()
