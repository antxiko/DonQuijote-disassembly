#!/usr/bin/env python3
"""La aventura ejecutada entera en un MSX1 pequeno escrito en C (tools/z80msx.c), que se compila solo la primera vez con gcc.

Se enciende con la BIOS de verdad (la ROM de un MSX1 europeo, variable MSX_BIOS) y se carga la cinta como en el MSX: se escribe RUN"CAS:" y
las rutinas de cinta de la BIOS (TAPION, TAPIN y TAPIOF) reciben los bytes de work/cinta_X. Lo demas lo hacen el BASIC y el propio juego.
El tiempo son ciclos, a 3.579.545 por segundo, y cuadros de 313 lineas (50 Hz) o de 262 (60 Hz). El tiempo de la cinta no cuenta.
"""
import ctypes
import json
import os
import subprocess
import sys
import zlib

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

HZ = 3579545
ESTADO = 16 + 8 * 192                                    # lo que guarda saca() en tools/z80msx.c
# la matriz del teclado del MSX: fila y bit
TECLA = {"return": (7, 7), "bs": (7, 5), "shift": (6, 0), "espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7)}
for _i in range(8):
    TECLA["%d" % _i] = (0, _i)
TECLA.update({"8": (1, 0), "9": (1, 1), "A": (2, 6), "B": (2, 7)})
for _i, _c in enumerate("CDEFGHIJKLMNOPQRSTUVWXYZ"):
    TECLA[_c] = (3 + _i // 8, _i % 8)


class _Z(ctypes.Structure):
    _fields_ = [(n, ctypes.c_uint16) for n in ("pc", "sp", "ix", "iy")] + \
               [(n, ctypes.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


def bios():
    r = os.environ.get("MSX_BIOS") or "C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom"
    if not os.path.exists(r):
        raise SystemExit("falta la BIOS de un MSX1: pon su ruta en MSX_BIOS")
    with open(r, "rb") as f:
        return f.read()[:0x8000]


def _dll():
    c = os.path.join(AQUI, "z80msx.c")
    with open(c, "rb") as f:
        marca = "%08x" % zlib.crc32(f.read())                 # una por version: la de antes puede estar en uso
    o = os.path.join(RAIZ, "work", "z80msx_%s.%s" % (marca, "dll" if os.name == "nt" else "so"))
    if not os.path.exists(o):
        gcc = next((g for g in ("C:/msys64/mingw64/bin/gcc.exe",) if os.path.exists(g)), "gcc")
        env = dict(os.environ, PATH=os.path.dirname(gcc) + os.pathsep + os.environ["PATH"], TMP=os.path.dirname(o), TEMP=os.path.dirname(o))
        subprocess.run([gcc, "-O2", "-shared", "-static-libgcc", "-o", o, c], check=True, env=env)
    return ctypes.CDLL(o)


L = _dll()
L.corre.argtypes, L.corre.restype = [ctypes.c_int64], ctypes.c_int64


def _tira(n, tam, tipo=ctypes.c_uint8):
    return (tipo * tam).in_dll(L, n)


def _int(n, tipo=ctypes.c_int):
    return tipo.in_dll(L, n)


class Maquina:
    """Solo puede haber una a la vez: la memoria es la de la DLL."""

    def __init__(self, hz=50):
        L.prepara()
        self.hz = hz
        self.mem, self.rom, self.vram, self.vr = _tira("ram", 65536), _tira("rom", 32768), _tira("vram", 16384), _tira("vr", 8)
        self.psg, self.teclas, self.para = _tira("psg", 16), _tira("teclas", 16), _tira("para", 65536)
        self.fue, self.leida, self.escrita = _tira("fue", 65536), _tira("leida", 65536), _tira("escrita", 65536)
        self.cuadro, self.pintada = _tira("cuadro", 49152), _tira("pintada", 49152)
        self._esc = _tira("escrito", 1 << 20, ctypes.c_int64)
        self._npsg, self._reloj, self._a8 = _int("n_psg"), _int("reloj", ctypes.c_int64), _int("a8", ctypes.c_uint8)
        self._ref, self._mal, self._parado = _int("refresco"), _int("desconocida"), _int("parado")
        self._lin, self._tlin, self._ncua, self._pcua = _int("linea"), _int("t_linea", ctypes.c_int64), _int("n_cuadros"), _int("para_en_cuadro")
        self.z = _Z.in_dll(L, "z")
        for t in (self.mem, self.vram, self.vr, self.psg, self.para, self.fue, self.leida, self.escrita, self.z, self.cuadro, self.pintada):
            ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
        self.rom[:] = bios()
        _int("lineas").value = 313 if hz == 50 else 262
        self._a8.value, self._npsg.value, self._reloj.value, self._ref.value, self._mal.value = 0xF0, 0, 0, 0, -1
        self._lin.value, self._tlin.value, self._ncua.value, self._pcua.value = 0, 0, 0, 0
        L.mete(bytes(ESTADO))
        self.pulsa()
        self.bloques, self.bloque, self.pos, self.leidos, self.pedidos, self.cara = [], -1, 0, 0, [], ""

    ciclos = property(lambda s: s._reloj.value)
    a8 = property(lambda s: s._a8.value)
    cuadros = property(lambda s: s._ncua.value)
    pc = property(lambda s: s.z.pc)

    def _corre(self, tope):
        L.corre(tope)
        if not self._parado.value:
            raise RuntimeError("no llega: pc=%04X, opcode sin hacer %X" % (self.z.pc, self._mal.value & 0xFFFFF))

    def hasta_pc(self, *pcs, tope=400_000_000):
        """Hasta que toque ejecutar una de esas direcciones; si ya esta en ella, hasta la proxima vez."""
        for p in pcs:
            self.para[p] = 1 if p < 0x4000 else 2             # las de la BIOS; las demas, solo si ahi esta la RAM
        try:
            self._corre(tope)
        finally:
            for p in pcs:
                self.para[p] = 0
        return self.z.pc

    def un_cuadro(self, *pcs):
        """Hasta que el haz acabe la imagen siguiente. Con direcciones, tambien se para en ellas: devuelve la que sea, o None si es el cuadro."""
        for p in pcs:
            self.para[p] = 1 if p < 0x4000 else 2             # las de la BIOS; las demas, solo si ahi esta la RAM
        self._pcua.value = 1
        try:
            self._corre(2_000_000)
        finally:
            self._pcua.value = 0
            for p in pcs:
                self.para[p] = 0
        return self.z.pc if self._parado.value == 1 else None

    def llama(self, d, a=None, bc=None, de=None, hl=None, ix=None):
        """call d con esos registros, hasta que vuelve."""
        z, pc = self.z, self.z.pc
        if a is not None:
            z.a = a
        for r, v in (("bc", bc), ("de", de), ("hl", hl)):
            if v is not None:
                setattr(z, r[0], v >> 8), setattr(z, r[1], v & 255)
        if ix is not None:
            z.ix = ix
        z.sp -= 2
        self.mem[z.sp], self.mem[z.sp + 1] = 0xF6, 0xFF
        z.pc = d
        self.hasta_pc(0xFFF6)
        z.pc = pc

    def pon(self, a, datos):
        self.mem[a:a + len(datos)] = bytes(datos)

    # ------------------------------------------------------------ la cinta
    def _vuelve_bios(self, acarreo=0, a=None):
        """Un ret, con lo que devuelve la rutina de la BIOS."""
        if a is not None:
            self.z.a = a
        self.z.f = self.z.f & 0xFE | acarreo
        sp = self.z.sp
        self.z.pc = self.mem[sp] | self.mem[sp + 1] << 8
        self.z.sp = sp + 2

    def cinta(self, cara, desde=0):
        """Pone en la pletina una cara; `desde` es cuantos bloques se han pasado ya (0: rebobinada)."""
        d = os.path.join(RAIZ, "work", "cinta_" + cara)
        with open(os.path.join(d, "manifest.json"), encoding="utf-8") as f:
            man = json.load(f)
        self.bloques = []
        for b in man["blocks"]:
            if b.get("data"):
                with open(os.path.join(d, b["data"]), "rb") as f:
                    self.bloques.append(f.read())
        self.bloque, self.pos, self.cara = desde - 1, 0, cara
        return self

    def con_cinta(self, *hasta, tope=4_000_000_000):
        """hasta_pc, dando los bytes de la cinta puesta a TAPION, TAPIN y TAPIOF."""
        while True:
            pcs = () if self.a8 & 3 else (0x00E1, 0x00E4, 0x00E7)
            p = self.hasta_pc(*pcs, *hasta, tope=tope)
            if p in hasta:
                return p
            if p == 0x00E1:                                    # TAPION: el tono siguiente
                self.bloque, self.pos = self.bloque + 1, 0
                if self.bloque >= len(self.bloques):
                    raise RuntimeError("la cinta se ha acabado: el juego sigue esperando")
                self._vuelve_bios()
            elif p == 0x00E4:                                  # TAPIN
                b = self.bloques[self.bloque]
                if self.pos >= len(b):
                    self._vuelve_bios(1)
                    continue
                self._vuelve_bios(0, b[self.pos])
                self.pos += 1
                self.leidos += 1
            elif p == 0x00E7:
                self._vuelve_bios()

    def enciende(self):
        """La BIOS desde cero hasta que el BASIC espera una orden (el gancho H.CHGE, 0xFDC2)."""
        self.z.pc = 0
        self.hasta_pc(0xFDC2)
        return self

    def teclea(self, texto):
        """Letras en el buffer del teclado de la BIOS (KEYBUF)."""
        d = texto.encode("latin1")
        self.mem[0xFBF0:0xFBF0 + len(d)] = d
        put = 0xFBF0 + len(d)
        self.mem[0xF3FA], self.mem[0xF3FB], self.mem[0xF3F8], self.mem[0xF3F9] = 0xF0, 0xFB, put & 255, put >> 8

    def carga(self, cara, hasta):
        """RUN"CAS:" con una cara, hasta una direccion."""
        self.enciende()
        self.teclea('RUN"CAS:"\r')
        self.cinta(cara)
        self.con_cinta(hasta)
        return self

    def guarda(self):
        o = ctypes.create_string_buffer(ESTADO)
        L.saca(o)
        return (bytes(self.mem), bytes(self.vram), bytes(self.vr), bytes(self.psg), bytes(self.z), o.raw, self.ciclos, self._ref.value, self._a8.value,
                self._lin.value, self._tlin.value, self._ncua.value, bytes(self.pintada), bytes(self.cuadro), bytes(self.teclas))

    def vuelve(self, f):
        for t, b in zip((self.mem, self.vram, self.vr, self.psg), f):
            ctypes.memmove(ctypes.addressof(t), b, len(b))
        ctypes.memmove(ctypes.addressof(self.z), f[4], len(f[4]))
        L.mete(f[5])
        self._reloj.value, self._ref.value, self._a8.value, self._lin.value, self._tlin.value, self._ncua.value = f[6:12]
        for t, b in zip((self.pintada, self.cuadro, self.teclas), f[12:]):
            ctypes.memmove(ctypes.addressof(t), b, len(b))
        self._npsg.value, self._mal.value = 0, -1
        return self

    def pulsa(self, *teclas):
        self.teclas[:] = bytes([0xFF]) * 16
        for t in teclas:
            f, b = TECLA[t] if isinstance(t, str) else t
            self.teclas[f] &= ~(1 << b) & 0xFF

    def al_psg(self, vacia=True):
        """[(ciclo, registro, valor)] desde la ultima vez."""
        v = [(x >> 16, x >> 8 & 255, x & 255) for x in self._esc[:self._npsg.value]]
        if vacia:
            self._npsg.value = 0
        return v

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def indices(self):
        """La pantalla, desde la VRAM y los registros del VDP, en colores del MSX."""
        import pantalla
        return pantalla.pantalla_vram(self.vram, self.vr[7] & 15)

    def lo_que_se_ve(self):
        """La ultima imagen que ha pintado el haz."""
        b = bytes(self.cuadro)
        return [list(b[y * 256:y * 256 + 256]) for y in range(192)]


if __name__ == "__main__":
    g = Maquina().carga("a", 0x700B)
    print("cargado: %d bytes de cinta, pc=%04X sp=%04X" % (g.leidos, g.pc, g.z.sp))
