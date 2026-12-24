#!/usr/bin/env python3
"""Todos los sonidos de Champions - Grand National, sacados ejecutando el motor del juego sesenta veces por segundo (0xCFDF).
Lo que escribe en el PSG va a tools/psg_sintesis.py.

  musicas    0xCFE6 con la direccion de su texto
  efectos    0xD3CD con el numero (0 a 0x22, tabla en 0xD544) y el canal que usa el juego

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

MUSICAS = {"musica_eleccion": 0xD8A4, "musica_buena_suerte": 0xD8DF, "musica_salida": 0xD7D2, "musica_llegada": 0xD82F, "musica_game_over": 0xD918}
# nombre: (efectos, cuadros entre uno y otro, canal)
EFECTOS = {"fx_galope": ([0] * 9, 6, 1), "fx_roce": ([1], 0, 2), "fx_caida": (list(range(2, 0x19)), 8, 2), "fx_golpe": ([0x19], 0, 2),
           "fx_eleccion": ([0x1A, 0x1B, 0x1C] * 4, 6, 2), "fx_cajones": ([0x1D], 0, 2), "fx_agua": ([0x1E], 0, 2), "fx_puntos": ([0x1F], 0, 2),
           "fx_caballo_de_regalo": ([0x20], 0, 2), "fx_29_limpios": ([0x21], 0, 2), "fx_fight": ([0x22], 0, 2)}


def nueva():
    g = Maquina()
    g.mem[0x8800:0x9000] = bytes(0x800)
    g.llama(0xD519)                                                    # el PSG como en la carrera
    return g


def cuadro(g):
    g.psg_escr = []
    g.llama(0xCFDF)
    return g.psg_escr


def musica(a):
    g = nueva()
    g.psg_escr = []
    g.mem[0x8D53] = 1
    g.h, g.l = a >> 8, a & 255
    g.llama(0xCFE6)
    o = [g.psg_escr]
    while g.mem[0x8D4A]:
        o.append(cuadro(g))
        assert len(o) < 3000
    return o


def efectos(lista, cada, canal):
    g = nueva()
    o = [[(r, g.maq.psg[r]) for r in range(14)]]
    f = 0x8D11 if canal == 1 else 0x8D1B
    for k in lista:
        g.a, g.c = k, canal
        g.llama(0xD3CD)
        o.append(cuadro(g))
        n = 1
        while g.mem[f] and (not cada or n < cada):
            o.append(cuadro(g))
            n += 1
        while cada and n < cada:
            o.append([])
            n += 1
    while g.mem[f]:
        o.append(cuadro(g))
    return o


def todos():
    r = {n: musica(a) for n, a in MUSICAS.items()}
    r.update({n: efectos(*x) for n, x in EFECTOS.items()})
    return r


if __name__ == "__main__":
    import psg_sintesis as ps
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    for n, c in todos().items():
        assert not ps.sonido_mudo(c), n
        ps.a_mp3(ps.sintetiza(c + [[]] * 10, 60, {7: 0xBF}), os.path.join(d, n + ".mp3"))
        print("%-22s %4d cuadros, %.1f s" % (n, len(c), len(c) / 60))
