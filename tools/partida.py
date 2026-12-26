#!/usr/bin/env python3
"""Poner la aventura en un sitio y con un estado cualquiera, y escribirle ordenes.

La partida se para la primera vez que el BASIC pide describir el sitio (linea 33, USR0(&H753F)). Ahi se cambian en la memoria el sitio (0xDF54), las
marcas, los contadores y los objetos, y se sigue: el juego describe, dibuja y pregunta como si se hubiera llegado andando.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402
from partes import TABLAS, abre  # noqa: E402

DESCRIBE, LEE, MENSAJE, CADENA = 0x753F, 0x712F, 0x7694, 0x74BA
MARCAS = {"a": 0xDADF, "b": 0xD9EF}
FICHAS = {"a": (0xDB00, 33, 33, 16), "b": (0xDA10, 39, 34, 19)}           # donde empiezan, lo que ocupa cada una, cuantas y sus huecos
LLEVAS = {"a": (0xDF42, 16), "b": (0xDF3F, 19)}
CLAVE = "EL BALSAMO DE FIERABRAS"


class Partida:
    def __init__(self, cara):
        self.cara, self.m, self.A = cara, Maquina(), abre(cara)
        self.men = {n: t for _p, n, t in self.A.fichas(TABLAS[cara]["mensajes"])[0]}
        self.pesos = {o: w for _p, _s, o, w in self.A.objetos()}
        self.nombres = {o: t for _p, o, t in self.A.letreros()}
        m = self.m
        if cara == "a":
            m.carga("a", DESCRIBE)
        else:
            m.carga("b", LEE)
            self.titulo = m.guarda()
            self.escribe(CLAVE)
            m.hasta_pc(DESCRIBE)
        self.cero = m.guarda()
        self.dicho = []

    # ------------------------------------------------------------ el estado
    def marca(self, k, v=None):
        a = MARCAS[self.cara] + k // 8
        if v is not None:
            self.m.mem[a] = self.m.mem[a] & ~(1 << (k & 7)) & 255 | (v << (k & 7))
        return self.m.mem[a] >> (k & 7) & 1

    def marcas(self):
        return [k for k in range(256 if self.cara == "a" else 136) if self.marca(k)]

    def ficha(self, s):
        a, n, k, h = FICHAS[self.cara]
        return next((a + n * i for i in range(k) if self.m.mem[a + n * i] == s), None)

    def donde(self, o):
        """El sitio de un objeto; "llevas" si lo llevas; None si no esta en ningun lado."""
        a, n, k, h = FICHAS[self.cara]
        b, c = LLEVAS[self.cara]
        if o in self.m.mem[b:b + c]:
            return "llevas"
        for i in range(k):
            if o in self.m.mem[a + n * i + 1:a + n * i + 1 + 2 * h:2]:
                return self.m.mem[a + n * i]
        return None

    def llevas(self):
        b, c = LLEVAS[self.cara]
        return [x for x in self.m.mem[b:b + c] if x]

    def pon(self, o, s):
        """Deja el objeto o en el sitio s ("llevas": encima), sin preguntar por el peso."""
        a, n, k, h = FICHAS[self.cara]
        b, c = LLEVAS[self.cara]
        M = self.m.mem
        for i in range(k):
            for j in range(h):
                q = a + n * i + 1 + 2 * j
                if M[q] == o:
                    M[q] = M[q + 1] = 0
        for q in range(b, b + c):
            if M[q] == o:
                M[q] = 0
                M[0xDF53] -= self.pesos[o]
        if s == "llevas":
            q = next(q for q in range(b, b + c) if not M[q])
            M[q] = o
            M[0xDF53] += self.pesos[o]
        else:
            q = next(q for q in range(self.ficha(s) + 1, self.ficha(s) + 1 + 2 * h, 2) if not M[q])
            M[q], M[q + 1] = o, self.pesos[o]

    def en(self, s, marcas=(), llevas=(), dejados=(), contadores=(), sigue=True):
        """Partida nueva puesta en el sitio s con ese estado, ya descrita y dibujada. Una marca en negativo se quita. dejados: [(objeto, sitio)]; contadores: [(direccion, valor)]."""
        m = self.m
        m.vuelve(self.cero)
        m.vram[0x1A00:0x1B00] = bytes(256)                      # lo que quedaba del titulo en la ventana de texto
        m.mem[0x709E] = 0
        m.mem[0xDF54] = s
        for k in marcas:
            self.marca(abs(k), int(k > 0))
        for o in llevas:
            self.pon(o, "llevas")
        for o, d in dejados:
            self.pon(o, d)
        for a, v in contadores:
            m.mem[a] = v
        self.fin = False
        if sigue:
            self.espera()
        return self

    # ------------------------------------------------------------ hablar
    def escribe(self, frase):
        self.m.teclea(frase + "\r")

    def espera(self, cuadros=None):
        """Hasta que pregunte otra vez, o hasta que se acabe la partida. Devuelve lo que ha dicho: numeros de mensaje, o la cadena entera."""
        m, o = self.m, []
        while True:
            p = m.hasta_pc(LEE, MENSAJE, CADENA, tope=6_000_000_000)
            if p == LEE:
                break
            if p == CADENA:
                a = m.w(0xF7F8)
                o.append(bytes(m.mem[m.w(a + 1):m.w(a + 1) + m.mem[a]]).decode("latin1").strip())
                continue
            o.append(m.mem[0xF7F8])
            if o[-1] == 243:                                   # <<Pulsa una tecla...>>
                self.fin = True
                m.hasta_pc(DESCRIBE, 0x769D)
                break
        self.dicho = o
        return o

    def di(self, frase):
        self.escribe(frase)
        self.m.un_cuadro()
        self.m.hasta_pc(0x71B7)                                # RETURN
        return self.espera()

    def sitio(self):
        return self.m.mem[0xDF54]

    def textos(self, o=None):
        return [self.men.get(x, "?") if isinstance(x, int) else x for x in (self.dicho if o is None else o)]
