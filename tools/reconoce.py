"""Como reconoce una palabra el motor (0x72F7), en Python: del numero 100 al 1, y dentro de cada uno en el orden de la lista. Sirve para saber que
palabras del vocabulario tapa otra con el numero mas alto."""


def casa(escrita, palabra):
    """La comparacion de 0x7319: letras iguales por delante; con cinco o mas puede fallar una."""
    c = 0
    for x, y in zip(escrita + "\0" * 40, palabra):
        if x != y:
            break
        c += 1
    if len(palabra) < 5:
        return c == len(palabra) == len(escrita)
    return len(palabra) - c < 2 and abs(len(escrita) - c) < 2


def numero(escrita, lista):
    """lista: [(direccion, numero, palabras)]."""
    d = {n: v for _p, n, v in lista}
    for n in range(100, 0, -1):
        if any(casa(escrita[:15], w) for w in d.get(n, [])):
            return n
    return 0


def tapadas(lista):
    """[(palabra, su numero, el que sale)] de las que no se reconocen como lo que son."""
    return [(w, n, numero(w, lista)) for _p, n, v in lista for w in v if numero(w, lista) != n]


if __name__ == "__main__":
    from partes import TABLAS, abre
    for c in "ab":
        A = abre(c)
        for t in ("verbos", "nombres"):
            print(c, t, tapadas(A.palabras(TABLAS[c][t])[0]))
