#!/usr/bin/env python3
"""Que bytes del juego no se leen ni se ejecutan en una pasada por la demostracion, la eleccion, la salida, trozos de la carrera de
work/limpia.pkl y los premios. No estar aqui no prueba que algo se use; estar, solo que en esta pasada no.

Uso: lecturas.py
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import Partida  # noqa: E402


def nueva(leido, ejecutado):
    g = Partida.__new__(Partida)
    Maquina.__init__(g)
    g.lado, g.saltos, g.leido, g.ejecutado = 0, [], leido, ejecutado
    return g


def pasada():
    L, X = set(), set()
    nueva(L, X).cuadros(6500)
    g = nueva(L, X)
    g.cuadros(40)
    g.pulsa("espacio")
    g.hasta_pc(0xD958)
    g.pulsa()
    g.elige(4)
    for _ in range(60):
        g.vuelta()
    for m in (500, 800, 1000, 1300, 1700, 2000, 2150, 2300, 3400, 4600, 5300, 6600, 7190):
        g = E.desde(m)
        g.leido, g.ejecutado = L, X
        for _ in range(160 if m == 7190 else 110):
            g.vuelta(saltar=m != 1300)
            if g.pc == 0xDABD:
                break
    g.cuadros(2600)
    return L, X


if __name__ == "__main__":
    L, X = pasada()
    visto = L | X | {x + i for x in X for i in range(4)}
    a = F.ORG
    while a <= F.FIN:
        b = a
        while b <= F.FIN and b not in visto:
            b += 1
        if b > a:
            print("  %04X-%04X  %4d bytes" % (a, b - 1, b - a))
        a = b + 1
