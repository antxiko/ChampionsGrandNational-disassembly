#!/usr/bin/env python3
"""Un jugador que lleva el caballo con las teclas y las reglas del listado, para grabar carreras de verdad.

  0xB75A   el latigo: izquierda y derecha alternadas, una en cada vuelta del bucle, son una pulsacion nueva cada vez
  0xBC9A   espacio con el obstaculo a la vista: saltar. Desde donde, lo dice tools/salto.py con las tablas de la cinta
  0xBE99   A y Z cambian de calle de dos en dos pixeles; en el aire no se puede (0xBD38)
  0xBDD7   en las curvas el caballo se va hacia abajo: en la de tipo 2 (metros 1730 y 5330), 5 pixeles cada 2 vueltas a mas de 80 y
           cada 4 por debajo. Subir solo da 2 por vuelta, asi que hay que frenar y entrar por arriba
  0xC0B3   un rival tira al jugador si coinciden a 98 <= X < 126 y a menos de 3 lineas
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import salto  # noqa: E402
from formatos import G, P  # noqa: E402
from maquina import Maquina  # noqa: E402

BUCLE = 0xCCE3
CIERRE = [(P(a), G(a + 2, 1)[0], P(a + 4)) for a in range(0xE5D2, 0xE61A, 8)]          # (metro, tipo, metro en que acaba) de cada curva
SE_ABRE = G(0xE61E, 7)


class Partida(Maquina):
    def __init__(self, calle=4):
        super().__init__()
        self.lado = 0
        self.saltos = []
        self.cuadros(40)
        self.pulsa("espacio")
        self.hasta_pc(0xD958)
        self.pulsa()
        self.elige(calle)

    def elige(self, calle):
        while True:
            self.hasta_pc(0xDA0E)
            if self.mem[0x8C87] == calle and self.w(0x8938) > 1:
                break
        self.pulsa("espacio")
        self.hasta_pc(0xDA80)
        self.pulsa()
        self.hasta_pc(BUCLE)

    def rivales(self):
        """(pixeles por delante, Y) de cada rival."""
        yo = self.w(0x8803) * 16 + self.mem[0x8805]
        for a in range(0x8940, 0x8940 + 39 * 20, 20):
            yield (self.w(a + 2) * 16 + self.mem[a + 4] - yo) / 2, self.mem[a + 1], self.mem[a + 9]

    def curva(self):
        """Los pixeles que se abre la curva en la que esta o que llega en menos de 40 metros."""
        m = self.w(0x8803)
        return max([SE_ABRE[t] for a, t, b in CIERRE if a - 40 <= m < b] + [0])

    def calle_buena(self):
        """La Y sin nadie delante a la que se llega sin cruzarse con un rival que esta al lado."""
        y, c = self.mem[0x891E], self.curva()
        cerca = [(dx, ry, max(12, 9 + c)) for dx, ry, _ in self.rivales() if -34 < dx < 110]
        abajo = 0x58 if c < 2 else 0x40 if c < 5 else 0x24
        mejor = None
        for t in range(12, 0x59, 2):
            coste = abs(t - y) + max(0, t - abajo) * 3
            for dx, ry, h in cerca:
                if abs(ry - t) < h:
                    coste += (h - abs(ry - t)) * (12 if dx < 60 else 5)
                if abs(dx) < 32 and min(y, t) - 4 < ry < max(y, t) + 4:
                    coste += 400
            if mejor is None or coste < mejor[0]:
                mejor = (coste, t)
        return mejor[1]

    def teclas_del_piloto(self, tope=95, saltar=True):
        m = self.mem
        t = []
        self.lado ^= 1
        v, x = m[0x887F], m[0x8925]
        hay = m[0x8802] and not m[0x8D6C] and not m[0x891F]
        if self.curva() >= 5 and not hay and not m[0x891F]:
            tope = 78
        if v < tope:
            t.append(("izq", "der")[self.lado])
        if hay and saltar:
            k = (self.w(0x8851) - 0xDEE6) // 16
            if x in salto.ventana(k, v):
                t.append("espacio")
                self.saltos.append((self.w(0x8803), k, v, x))
        if not m[0x891F]:
            d = self.calle_buena() - m[0x891E]
            if m[0x891E] > 13 and self.mem[0x8932] and -2 < d < 2 or abs(d) >= 2:
                t.append("a" if d < 2 else "z")
        return t

    def vuelta(self, *teclas, tope=95, saltar=True, piloto=True):
        """Una vuelta del bucle con las teclas que diga el piloto (o las que se le den)."""
        self.pulsa(*(self.teclas_del_piloto(tope, saltar) if piloto else teclas))
        self.hasta_pc((BUCLE, 0xCDD7, 0xDABD))


if __name__ == "__main__":
    import pickle
    import time
    nombre = sys.argv[1] if len(sys.argv) > 1 else "carrera"
    g, t0 = Partida(), time.time()
    fotos, caidas, ant = {}, [], 0
    if len(sys.argv) > 2:                                              # seguir desde los N x 100 metros de esa carrera
        with open("work/%s.pkl" % nombre, "rb") as f:
            fotos, caidas, g.saltos, ej = pickle.load(f)
        n = int(sys.argv[2])
        g.vuelve(fotos[n])
        g.ejecutado = set(ej)
        fotos = {k: v for k, v in fotos.items() if k <= n}
    while g.pc not in (0xCDD7, 0xDABD):
        m = g.w(0x8803)
        if m // 100 not in fotos:
            fotos[m // 100] = g.guarda()
            with open("work/%s.pkl" % nombre, "wb") as f:
                pickle.dump((fotos, caidas, g.saltos, sorted(g.ejecutado)), f)
            print(m, "puesto", g.mem[0x887D], "v", g.mem[0x887F], "fuerza", g.mem[0x887E], "limpios", g.mem[0x8D73], "tiempo", g.w(0x8880),
                  "puntos", bytes(g.mem[0x8C4D:0x8C50]).hex(), "%.0f s" % (time.time() - t0), flush=True)
        if g.mem[0x8911] == 1 and ant == 0:
            caidas.append((m, g.mem[0x8802], g.mem[0x891E], g.mem[0x8922], g.mem[0x8925]))
            print("caida", caidas[-1], g.saltos[-1:], flush=True)
        ant = g.mem[0x8911]
        g.vuelta()
    print("saltos", g.saltos)
    fotos["meta"] = g.guarda()
    with open("work/%s.pkl" % nombre, "wb") as f:
        pickle.dump((fotos, caidas, g.saltos, sorted(g.ejecutado)), f)
