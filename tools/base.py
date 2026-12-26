#!/usr/bin/env python3
"""Escribe la base de datos entera de cada cara, para leerla: CARPETA/base_a.txt y base_b.txt.  uso: base.py CARPETA"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from aventura import escribe  # noqa: E402
from partes import abre  # noqa: E402

for c in "ab":
    with open(os.path.join(sys.argv[1], "base_%s.txt" % c), "w", encoding="utf-8", newline="\n") as f:
        escribe(abre(c).modelo(), f)
