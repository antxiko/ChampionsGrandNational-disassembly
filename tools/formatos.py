#!/usr/bin/env python3
"""Champions - Grand National (Pony Inc., 1984, cinta): donde esta cada cosa y como se lee.

La cinta lleva dos ficheros llamados GN: un programa BASIC con los creditos y el juego, un binario de 0x9000 a 0xEADF que
arranca en 0xB300. G(a, n) da n bytes del binario por su direccion en la memoria del MSX.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import cinta  # noqa: E402

CINTA = os.path.join(RAIZ, "grandnational.cas")
ORG, FIN, ARRANCA = 0x9000, 0xEADF, 0xB300
BASIC_ORG = 0x8001


def ficheros():
    """Los dos ficheros de la cinta: {"basic": bytes, "binario": bytes, "cabecera": (inicio, final, arranque)}."""
    with open(CINTA, "rb") as f:
        d = f.read()
    b = cinta.bloques(d)
    assert [x[1][:1] for x in b[::2]] == [b"\xd3", b"\xd0"], "esta no es la cinta"
    p = b[3][1]
    cab = tuple(p[i] | p[i + 1] << 8 for i in (0, 2, 4))
    return {"todo": d, "basic": b[1][1], "binario": p[6:], "cabecera": cab}


BIN = ficheros()["binario"]


def G(a, n):
    """n bytes del juego desde la direccion a."""
    assert ORG <= a and a + n <= FIN + 1, hex(a)
    return BIN[a - ORG:a - ORG + n]


def P(a):
    """La palabra que hay en a."""
    x = G(a, 2)
    return x[0] | x[1] << 8


def textos(a):
    """Una lista de textos: (primer dibujo, cuantos se colorean, color, letras) de cada uno."""
    n, p, o = G(a, 1)[0], a + 1, []
    for _ in range(n):
        t, c, color = G(p, 3)
        q = p + 3
        while G(q, 1)[0] != 0xFF:
            q += 1
        o.append((t, c, color, G(p + 3, q - p - 3)))
        p = q + 1
    return o
