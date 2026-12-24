#!/usr/bin/env python3
"""Lo que dibuja tools/pantallas.py desde la cinta, contra la VRAM del juego ejecutado (tools/maquina.py).

    coteja.py            las pantallas fijas y la carrera de work/limpia.pkl, 12 vueltas cada 100 metros
"""
import os
import pickle
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import pantallas as Q  # noqa: E402
import vdp  # noqa: E402
from maquina import Maquina  # noqa: E402


def distintos(g, v):
    a, b = vdp.tela(bytes(g.vdp.vram), bytes(g.vdp.regs)), v.tela()
    return sum(x != y for p, q in zip(a, b) for x, y in zip(p, q))


def fijas():
    """{pantalla: pixeles distintos}. El letrero puede estar en cualquiera de sus dos estados."""
    g, r = Maquina(), {}
    for n, f, pc in (("titulo", Q.titulo, 0xDC8E), ("teclas", Q.teclas, 0xDD1C), ("mando", Q.mando, 0xDE19)):
        g.hasta_pc(pc)
        g.cuadros(300)
        r[n] = min(distintos(g, f(x)) for x in (True, False))
    g = Maquina()
    g.cuadros(40)
    g.pulsa("espacio")
    g.hasta_pc(0xD958)
    g.pulsa()
    for _ in range(8):
        g.hasta_pc(0xDA0E)
        c = g.mem[0x8C87]
        r["calle %d" % c] = min(distintos(g, Q.eleccion(c, x)) for x in (0x3A, 0x4B))
    g.pulsa("espacio")
    g.hasta_pc(0xDAAC)
    r["buena suerte"] = distintos(g, Q.eleccion(g.mem[0x8C87], suerte=True))
    return r


def carrera(g, n):
    """Pixeles distintos en n vueltas seguidas. Sin tocar nada desde donde este."""
    return [distintos(g, Q.carrera(Q.vuelta(g))) for _ in range(n)]


def main():
    r = fijas()
    for k, v in r.items():
        print("  %-14s %d pixeles distintos" % (k, v))
    with open(os.path.join(os.path.dirname(AQUI), "work", "limpia.pkl"), "rb") as f:
        fotos = pickle.load(f)[0]
    n = mal = 0
    for m in sorted(k for k in fotos if isinstance(k, int)):
        g = Maquina()
        g.vuelve(fotos[m])
        for i, d in enumerate(carrera(g, 12)):
            n += 1
            if d:
                mal += 1
                print("  metro %d, vuelta %d: %d" % (100 * m, i, d))
    print("  carrera: %d cuadros cotejados, %d con algun pixel distinto" % (n, mal))
    return 1 if mal or any(r.values()) else 0


if __name__ == "__main__":
    sys.exit(main())
