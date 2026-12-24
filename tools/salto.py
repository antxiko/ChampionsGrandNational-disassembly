#!/usr/bin/env python3
"""El salto, calculado con las tablas de la cinta y las reglas del listado: desde donde hay que saltar cada obstaculo.

Las reglas, por vuelta del bucle (0xCCE3):
  0xBCC1  al pulsar, el salto (velocidad / 8 - 5) da ya su primer paso; con el obstaculo a menos de 128 no hay puntos
  0xB9CA  cada vuelta, un paso: dibujo y cambio de altura. Cuando el siguiente es 0xFF, esta en el suelo
  0xBA01  y ahi se juzga: borde de delante >= 112, corto; borde de detras - 4 >= 112, dentro del agua o del seto; si no, pasado
  0xB395  el obstaculo corre velocidad / 16 pixeles (6 desde 94)
  0xBD5C  entre los dos bordes de la zona de choque: si faltan 5 o mas de altura, al suelo; de 1 a 4, un roce
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from pantallas import ficha  # noqa: E402


def pasos(k):
    """El salto k, de 0 a 6: [(dibujo, altura)] de cada paso."""
    a, h, o = 0xE40E + 64 * k, 0, []
    while F.G(a, 1)[0] != 0xFF:
        d, c = F.G(a, 2)
        h -= c - 256 if c > 127 else c
        o.append((d, h))
        a += 2
    return o


def pixeles(v):
    return 6 if v >= 0x5E else v >> 4


def prueba(k, v, x):
    """Saltar el obstaculo k a velocidad v con el borde de delante en x: "limpio", "tarde", "roce", "corto", "agua", "caida" o "no salta"."""
    f, n = ficha(k), v // 8 - 5
    if n < 0:
        return "no salta"
    p, tarde, roce = pasos(n), x < 128, False
    largo = f["borde"] - 4                                             # 8926 - 8925
    for i, (_, h) in enumerate(p):
        if i == len(p) - 1:                                            # el ultimo paso ya es el suelo
            h = 0
            if x >= 112:
                return "corto"
            if x + largo - 4 >= 112:
                return "agua"
            return "roce" if roce else "tarde" if tarde else "limpio"
        x -= pixeles(v)
        if x < 0:
            return "pasado"
        if x < 128 and x + f["ancho"] >= 112 and h < f["altura"]:
            if f["altura"] - h >= 5:
                return "caida"
            roce = True


def ventana(k, v, que="limpio"):
    return [x for x in range(100, 256) if prueba(k, v, x) == que]


if __name__ == "__main__":
    for k in range(9):
        f = ficha(k)
        print(k, "forma", f["forma"], "puntos", f["puntos"], "altura", f["altura"], "ancho", f["ancho"], "borde", f["borde"])
        for v in range(40, 96, 8):
            r = {}
            for x in range(100, 256):
                r.setdefault(prueba(k, v, x), []).append(x)
            print("   v %2d-%d %d px  " % (v, v + 7, pixeles(v)), {q: (a[0], a[-1], len(a)) for q, a in r.items() if q != "corto"})
