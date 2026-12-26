#!/usr/bin/env python3
"""Lo unico que suena en la aventura: el pitido de la BIOS (BEEP, 0x00C0) que da el motor a cada tecla (0x713F). Se ejecuta y se apunta lo que
escribe en el PSG, cuadro a cuadro. tests/test_juego.py mide que en una partida no suena nada mas.  uso: sonidos.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from maquina import HZ  # noqa: E402
from partida import Partida  # noqa: E402
from psg_sintesis import MUESTREO, a_mp3, sintetiza  # noqa: E402


def pitido():
    """Las escrituras de cada cuadro desde que se teclea una letra."""
    P = Partida("a").en(1)
    P.m.al_psg()
    t0 = P.m.ciclos
    P.m.teclea("A")
    for _ in range(12):
        P.m.un_cuadro()
    v, c = P.m.al_psg(), HZ / 50
    n = int((v[-1][0] - t0) / c) + 1
    return [[(r, x) for t, r, x in v if int((t - t0) / c) == k] for k in range(n)]


def main(d):
    os.makedirs(d, exist_ok=True)
    c = pitido()
    m = sintetiza(c, 50)
    a_mp3(np.concatenate([m, np.zeros(max(int(MUESTREO * 0.5) - len(m), 2000), np.int16)]), os.path.join(d, "pitido_tecla.mp3"))
    print("pitido_tecla.mp3", len(c), "cuadros", [x for x in c if x], os.path.getsize(os.path.join(d, "pitido_tecla.mp3")), "bytes")


if __name__ == "__main__":
    main(sys.argv[1])
