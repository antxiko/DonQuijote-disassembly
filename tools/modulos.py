"""Los listados de las dos cintas: nombre -> (org, largo, cara, bloque de la cinta, posicion dentro del bloque, titulo).

Cada fichero BIN de la cinta trae datos que se copian a otro sitio y, detras, el trozo que los copia. El listado de unos datos va en la
direccion donde se usan; el del trozo que los mueve, donde se carga. Lo que comparten las dos caras (ranura y pantalla) sale de la A y
tests/test_listado.py comprueba que en la B es igual.
"""
MODULOS = {
    "arranque_a":  (0x8000, 0xE3, "a", 8, 6, "el programa que carga todo, en BASIC (QUIJ1, cara A)"),
    "arranca_a":   (0x88E3, 0x14, "a", 8, 0xE9, "pone en marcha el BASIC que carga (QUIJ1, cara A)"),
    "dibuja_a":    (0xD956, 0x68C, "a", 10, 6, "el que dibuja y los puentes con el BASIC (MENU, cara A)"),
    "ranura":      (0x9000, 0x88, "a", 12, 6, "busca la RAM (SLOT, las dos caras)"),
    "pantalla":    (0x8800, 0x1C02, "a", 14, 6, "la pantalla de carga (SCREEN, las dos caras)"),
    "textos_a":    (0x4000, 0x2A49, "a", 16, 6, "los textos, las palabras y la letra (QUIJ1, cara A)"),
    "motor_a":     (0x7000, 0x7D0, "a", 16, 6 + 0x2A49, "el motor: frases, sitios y objetos (QUIJ1, cara A)"),
    "muda1_a":     (0xC039, 0x1D, "a", 16, 6 + 0x3219, "lleva a su sitio los textos y el motor (QUIJ1, cara A)"),
    "dibujos_a":   (0x0000, 0x3FE2, "a", 18, 6, "los dibujos (BLOQUE, cara A)"),
    "dibujos2_a":  (0x6A4A, 0x5A3, "a", 18, 6 + 0x3FE2, "el dibujo de los campos (BLOQUE, cara A)"),
    "dibujos3_a":  (0x77D0, 0x66A, "a", 18, 6 + 0x4585, "el dibujo de la cocina (BLOQUE, cara A)"),
    "muda2_a":     (0xD3EF, 0x28, "a", 18, 6 + 0x4BEF, "lleva a su sitio los dibujos (BLOQUE, cara A)"),
    "programa_a":  (0x8000, 0x2E38, "a", 20, 6, "la aventura, en BASIC (QUIJ2, cara A)"),
    "muda3_a":     (0xB638, 0x16, "a", 20, 6 + 0x2E38, "pone en marcha la aventura (QUIJ2, cara A)"),
    "arranque_b":  (0x8000, 0xE3, "b", 7, 6, "el programa que carga todo, en BASIC (QUIJ2, cara B)"),
    "arranca_b":   (0x88E3, 0x14, "b", 7, 0xE9, "pone en marcha el BASIC que carga (QUIJ2, cara B)"),
    "dibuja_b":    (0xD800, 0x7E2, "b", 9, 6, "el que dibuja y los puentes con el BASIC (MENU, cara B)"),
    "molino_b":    (0x8DA9, 0x77, "b", 15, 6, "la descripcion del molino, que se queda sin copiar (QUIJ1, cara B)"),
    "textos_b":    (0x4AEA, 0x2513, "b", 15, 6 + 0x77, "los textos, las palabras y la letra (QUIJ1, cara B)"),
    "motor_b":     (0x7000, 0x839, "b", 15, 6 + 0x258A, "el motor: frases, sitios y objetos (QUIJ1, cara B)"),
    "muda1_b":     (0xBB6C, 0x1D, "b", 15, 6 + 0x2DC3, "lleva a su sitio los textos y el motor (QUIJ1, cara B)"),
    "dibujos_b":   (0x0000, 0x4946, "b", 17, 6, "los dibujos (BLOQUE, cara B)"),
    "muda2_b":     (0xD146, 0x12, "b", 17, 6 + 0x4946, "lleva a su sitio los dibujos (BLOQUE, cara B)"),
    "programa_b":  (0x8000, 0x2A0F, "b", 19, 6, "la aventura, en BASIC (QUIJ2, cara B)"),
    "muda3_b":     (0xB20F, 0x15, "b", 19, 6 + 0x2A0F, "pone en marcha la aventura (QUIJ2, cara B)"),
}
JUEGO = "DON QUIJOTE - MSX (Dinamic) - "
# los listados que son el mismo codigo que otro: sus notas se copian de alli (tools/anota.py). (listado, del que sale, desde, hasta, cuanto se corre)
COMO = [("arranca_b", "arranca_a", 0x88E3, 0x88F7, 0), ("motor_b", "motor_a", 0x7000, 0x76A6, 0), ("dibuja_b", "dibuja_a", 0xD956, 0xDADE, -0x156),
        ("dibuja_b", "dibuja_a", 0xDF59, 0xDFE2, 0), ("muda1_b", "muda1_a", 0xC039, 0xC056, -0x4CD)]
# los ficheros de cada cara, en su orden: (nombre en la cinta, donde se carga, donde arranca, listados que lo llenan)
FICHEROS = {
    "a": [("QUIJ1 ", 0x8800, 0x88E3, ["arranque_a", "arranca_a"]), ("MENU  ", 0xD956, 0xD956, ["dibuja_a"]), ("SLOT  ", 0x9000, 0x9000, ["ranura"]),
          ("SCREEN", 0x8800, 0x8800, ["pantalla"]), ("QUIJ1 ", 0x8E20, 0xC039, ["textos_a", "motor_a", "muda1_a"]),
          ("BLOQUE", 0x8800, 0xD3EF, ["dibujos_a", "dibujos2_a", "dibujos3_a", "muda2_a"]), ("QUIJ2 ", 0x8800, 0xB639, ["programa_a", "muda3_a"])],
    "b": [("QUIJ2 ", 0x8800, 0x88E3, ["arranque_b", "arranca_b"]), ("MENU  ", 0xD800, 0xD800, ["dibuja_b"]), ("SLOT  ", 0x9000, 0x9000, ["ranura"]),
          ("SCREEN", 0x8800, 0x8800, ["pantalla"]), ("QUIJ1 ", 0x8DA9, 0xBB6C, ["molino_b", "textos_b", "motor_b", "muda1_b"]),
          ("BLOQUE", 0x8800, 0xD146, ["dibujos_b", "muda2_b"]), ("QUIJ2 ", 0x8800, 0xB210, ["programa_b", "muda3_b"])]}
SHA = {"a": "0008e44465922950cece8b9afedf3073af6e183e55e9f4a9c482efd12ad8bc2e", "b": "9b3c3519b55dd92d48e8c185dc89e6f8ded32afcafd8264a009d0d03dab24100"}


def bloque(cara, n):
    import os
    w = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
    with open(os.path.join(w, "cinta_" + cara, "block%02d.raw" % n), "rb") as f:
        return f.read()


def raw(m):
    """Los bytes de un listado, sacados de la cinta (hacen falta los bloques de `make cinta`)."""
    _org, n, cara, blq, p = MODULOS[m][:5]
    return bloque(cara, blq)[p:p + n]


if __name__ == "__main__":
    import sys
    que, mod = sys.argv[1:3]
    print({"org": "0x%04X" % MODULOS[mod][0], "tam": "0x%X" % MODULOS[mod][1], "titulo": JUEGO + MODULOS[mod][5]}[que])
