#!/usr/bin/env python3
"""Las pantallas de Champions - Grand National, dibujadas desde los bytes de la cinta.

Cada funcion hace lo mismo que la rutina del juego que cita, sobre 16 KB de memoria de video propia. El emulador solo se usa para
cotejar (tests/test_juego.py).

    titulo(), teclas(), mando(), eleccion(calle)      las pantallas fijas
    carrera(estado)                                   un cuadro de la carrera; estado(maquina) saca lo que hace falta de la RAM
    obstaculo(ficha, columna, fino)                   un obstaculo con sus postes
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

G, P = F.G, F.P
REGS = bytes(G(0xC55F, 7)) + b"\xf1"                                   # el 7 lo deja el COLOR 15,1,1 del cargador
CARRERA, MARCADOR, ELECCION, TITULO, INSTRUCCIONES = 0xE02C, 0xE0DF, 0xE120, 0xE1E5, 0xE27C


class Vram:
    def __init__(self):                                                # 0xC537
        self.v = bytearray(0x4000)
        self.v[0x2000:0x3800] = b"\xf0" * 0x1800
        self.borra()

    def borra(self):                                                   # 0xC8CC
        self.v[0x1800:0x1B00] = b"\xff" * 0x300
        self.v[0x1B00:0x1B80] = b"\xc8\0\0\0" * 32

    def pon(self, donde, d):
        self.v[donde:donde + len(d)] = d

    def lista(self, a, tercio):
        """Una lista de textos en un tercio (0xC6BC)."""
        for t, n, color, letras in F.textos(a):
            for i, c in enumerate(letras):
                self.pon(tercio * 0x800 + ((t + i) & 0xFF) * 8, G(0x9200 + 8 * c, 8))
            self.pon(0x2000 + tercio * 0x800 + t * 8, bytes([color]) * (8 * n))

    def seguidos(self, col, fila, dibujo, n):                          # 0xC5AA
        self.pon(0x1800 + 32 * fila + col, bytes((dibujo + i) & 0xFF for i in range(n)))

    def rejilla(self, col, fila, ancho, d):
        for i in range(0, len(d), ancho):
            self.pon(0x1800 + 32 * (fila + i // ancho) + col, d[i:i + ancho])

    def sprite(self, n, y, x, dibujo, color):
        self.pon(0x1B00 + 4 * n, bytes([y & 0xFF, x & 0xFF, dibujo, color]))

    def graficos(self):                                                # 0xC6DD
        for t in (0, 0x800):
            self.pon(0x400 + t, G(0x9000, 0x200))
            self.pon(0x2400 + t, b"\x30" * 0x200)
            self.pon(0x600 + t, G(0x9400, 0x198))
            self.pon(0x2600 + t, G(0x9598, 0x198))
        for vram, d, n, color in ((0x1400, 0x97E0, 0x240, 0xE0), (0x1640, 0x9DC0, 0x100, 0xA0), (0x1740, 0x9F90, 0x90, 0x80),
                                  (0x1370, 0xAA20, 0x48, 0x91), (0x13B8, 0xAA20, 0x48, 0xA4), (0x10E8, 0x9EC0, 0xD0, 0xF0)):
            self.pon(vram, G(d, n))
            self.pon(0x2000 + vram, bytes([color]) * n)
        self.pon(0x3800, G(0x99C0, 0x400))
        self.pon(0x3C00, G(0xAE70, 0x400))
        self.borra_casillas()
        self.lista(CARRERA, 0)
        self.lista(CARRERA, 1)
        self.lista(MARCADOR, 2)

    def borra_casillas(self):
        self.v[0x1800:0x1B00] = b"\xff" * 0x300
        self.v[0x1860:0x19C0] = b"\xc0" * 0x160                        # 0xC9CC

    def tela(self):
        import vdp
        return vdp.tela(bytes(self.v), REGS)

    def imagen(self, escala=1):
        import vdp
        return vdp.imagen(bytes(self.v), REGS, escala)


def titulo(letrero=True):                                              # 0xDC8E
    v = Vram()
    for t in range(3):
        v.lista(TITULO, t)
    for t in (0, 0x800):
        v.pon(0x1E8 + t, G(0xAA70, 0x400))
        v.pon(0x21E8 + t, b"\x60" * 0x400)
    v.seguidos(0, 4, 0x3D, 128)
    for x in ((1, 19, 0, 31), (1, 21, 31, 31), (8, 14, 0xDF, 15), (8, 16, 0xF1, 6), (14, 16, 0x16, 9), (8, 11, 0xBD if letrero else 0xCE, 17)):
        v.seguidos(*x)
    return v


def _instrucciones(uso):
    v = Vram()
    for t in range(3):
        v.lista(INSTRUCCIONES, t)
    v.seguidos(10, 3, 0, 12)
    v.seguidos(8, 7, uso, 17)
    return v


def teclas(letrero=True):                                              # 0xDD1C
    v = _instrucciones(0x0C if letrero else 0x2E)
    for x in ((2, 11, 0x3F, 3), (2, 12, 0x45, 8), (2, 13, 0x42, 3), (3, 14, 0x3F, 3), (3, 15, 0x4D, 10), (3, 16, 0x42, 3), (23, 11, 0x57, 6),
              (23, 12, 0x5D, 6), (23, 13, 0x63, 6), (22, 14, 0x69, 8), (9, 17, 0x71, 13), (9, 18, 0x7E, 13), (9, 19, 0x8B, 13), (10, 20, 0x98, 12)):
        v.seguidos(*x)
    return v


def mando(letrero=True):                                               # 0xDE19
    v = _instrucciones(0x1D if letrero else 0x2E)
    for x in ((2, 16, 0xA4, 8), (10, 15, 0x98, 4), (11, 16, 0x9D, 2), (10, 17, 0xA0, 4), (17, 13, 0xAC, 3), (21, 13, 0x69, 8), (18, 16, 0xAF, 1),
              (18, 18, 0xB0, 1), (21, 16, 0x4B, 2), (21, 18, 0x53, 4)):
        v.seguidos(*x)
    return v


def eleccion(calle=5, push=0x3A, suerte=False, completa=True):         # 0xD958
    v = Vram()
    for t in range(3):
        v.lista(ELECCION, t)
    v.pon(0xB90, G(0x9ED0, 0x80))
    v.pon(0x2B90, b"\xf0" * 0x80)
    for x in ((9, 3, 0, 14), (3, 5, 0x91, 11), (15, 5, 0x18, 14)):
        v.seguidos(*x)
    if completa:
        for x in ((6, 9, 0x26, 20), (13, 11, 0x82, 5), (13, 12, 0x87, 5), (13, 13, 0x87, 5), (13, 14, 0x8C, 5), (8, 16, push, 17)):
            v.seguidos(*x)
        d = 0x72 + 2 * (calle - 1)
        v.pon(0x1800 + 32 * 12 + 15, bytes([d]))
        v.pon(0x1800 + 32 * 13 + 15, bytes([d + 1]))
    if suerte:
        v.seguidos(5, 19, 0x5C, 22)
    return v


# ---------------------------------------------------------------- la carrera

def ficha(k):
    f = G(0xDEE6 + 16 * k, 16)
    s = lambda b: b - 256 if b > 127 else b                            # noqa: E731
    return {"poste1": s(f[0]), "poste2": f[1], "forma": f[2], "color1": f[3], "color2": f[4], "dibujo1": f[5], "dibujo2": f[6], "pieza": f[7],
            "ancho": f[8], "altura": f[9], "borde": f[10], "cartel": f[11], "color": f[12], "puntos": int("%02X%02X" % (f[13], f[14])) * 10}


def casillas_obstaculo(v, forma, columna, fino):                       # 0xB30A
    d = G(0xA820 + 64 * forma + 8 * fino, 8)
    if columna < 0:
        d, columna = d[-columna:], 0
    d = d[:32 - columna]
    for f in range(11):
        v.pon(0x1860 + 32 * f + columna, d)


def postes(v, k, columna, fino):
    """Los 15 sprites de un obstaculo recien salido (0xB4E3) o ya corrido (0xB3FC)."""
    f = ficha(k)
    x0 = columna * 8 + (8 - fino)
    n, pos = 16, []
    for lado in (1, 2):
        x = x0 + f["poste%d" % lado]
        color, dib = f["color%d" % lado], f["dibujo%d" % lado]
        pos.append(x)
        fuera = x > 255 or x < -16
        for i, d in enumerate([dib] + [dib + 4] * 5 + [dib + 8]):
            xx, c = (x + 32, color | 0x80) if x < 0 else (x, color)
            v.sprite(n, 0xCF if fuera else 7 + 16 * i, xx, d, c)
            n += 1
    x = pos[1]
    v.sprite(30, 0xCF if x > 255 or x < -16 else 7, x + 32 if x < 0 else x, f["pieza"], 0x81 if x < 0 else 1)


def obstaculo(k, columna=12, fino=0):
    v = Vram()
    v.graficos()
    arboles(v, 0)
    casillas_obstaculo(v, ficha(k)["forma"], columna, fino)
    postes(v, k, columna, fino)
    return v


def arboles(v, paso):                                                  # 0xCEC7
    d = G(0xA020 + 64 * paso, 64)
    v.pon(0x1820, d)
    v.pon(0x19C0, d)


def cifras(n, ancho, hueco=10, cero=True):
    """Con los ceros de la izquierda en blanco; la ultima cifra, siempre."""
    s = str(n).rjust(ancho)
    return bytes(hueco if c == " " else int(c) for c in s)


def marcador(v, e):
    for x in ((1, 0, 0x0B, 5), (13, 0, 0x10, 8), (11, 16, 0x0B, 5), (11, 19, 0x10, 5), (11, 22, 0x19, 4), (1, 22, 0x15, 4), (9, 22, 0x37, 1),
              (16, 22, 0x39, 5)):                                      # 0xC875
        v.seguidos(*x)
    v.rejilla(0, 16, 10, bytes(range(0x80, 0xBC)))                     # 0xC7E7
    v.rejilla(24, 16, 8, G(0xDFF2, 40))
    v.rejilla(28, 19, 2, bytes([0x33, 0x35, 0x34, 0x36]))              # 0xC8E6
    v.rejilla(25, 21, 6, G(0xE01A, 18))
    v.pon(0x1800 + 28, bytes([0x22] * min(3, e["reservas"]) + [10] * (3 - min(3, e["reservas"]))))
    for n, fila, base in ((e["fuerza"], 17, 0x6E), (e["velocidad"], 20, 0x77)):            # 0xC95A
        v.pon(0x1800 + 32 * fila + 11, bytes(base + max(0, min(8, n - 8 * i)) for i in range(12)))
    for n, col in ((e["puntos"], 6), (e["record"], 21)):               # 0xC9E9
        v.pon(0x1800 + col, cifras(n, 6))
    v.v[0x1AFF] = 10                                                   # 0xCEBC: la casilla con la que gasta tiempo
    v.pon(0x1800 + 32 * 22 + 5, cifras(max(0, 7220 - e["metro"]), 4))
    v.pon(0x1800 + 32 * 22 + 15, cifras(e["tiempo"] // 10, 4))
    v.pon(0x1800 + 32 * 22 + 20, bytes([e["tiempo"] % 10]))
    d, u = divmod(e["puesto"], 10)
    d = 0x1D + 2 * (d or 10)
    v.rejilla(26, 19, 2, bytes([d, 0x1D + 2 * u, d + 1, 0x1E + 2 * u]))


def orden_de_sprites(jugador, lista, cajones):
    """0xB82B: por altura mientras se ven los cajones; despues, el jugador en medio."""
    if cajones:
        r, q = [], [list(x) for x in lista + [jugador]]
        for _ in range(len(q)):
            m = max(q, key=lambda x: x[0])
            m = [x for x in q if x[0] == m[0]][-1]                     # a igual altura, el ultimo de la lista
            r.append(tuple(m))
            m[0] = 0
        return r[:16]
    delante = [x for x in lista if x[0] > jugador[0]]
    detras = [x for x in lista if x[0] <= jugador[0]]
    return (delante[::-1] + [jugador] + detras)[:16]


def carrera(e):
    v = Vram()
    v.graficos()
    arboles(v, e["arboles"])
    if e["obstaculo"]:
        k, col, fino = e["obstaculo"]
        casillas_obstaculo(v, ficha(k)["forma"], col, fino)
    for fila, col in e["matas"]:                                       # 0xCF4D
        d = G(0xE38E + 4 * e["fino"], 4)
        if col < 0:
            d, col = d[-col:], 0
        v.pon(0x1800 + 32 * fila + col, d[:32 - col])
    marcador(v, e)
    if e.get("letrero"):
        v.seguidos(*e["letrero"])
    for i, s in enumerate(orden_de_sprites(e["jugador"], e["lista"], e["cajones"])):
        v.sprite(i, *s)
    if e["obstaculo"]:
        postes(v, *e["obstaculo"])
    if e["meta"] is not None:                                          # 0xC37F
        for i in range(6):
            v.sprite(16 + i, 24 + 16 * i, e["meta"], 0x7C if i == 5 else 0x78, 3)
    x, y = G(e["marca"], 2)
    v.sprite(31, y, x, 0x6C, 9 if e["encendida"] else 1)               # 0xB668
    return v


def vuelta(g):
    """Una vuelta del bucle de la carrera: estado(g) al acabarla, con la lista de sprites tal como estaba antes de ordenarla
    (la ordenacion la borra, 0xB877)."""
    g.hasta_pc(0xCF81)                                                 # lo que se siembre ahora no se pinta hasta la vuelta siguiente
    matas, meta, velocidad = estado(g)["matas"], g.mem[0x8C55], g.mem[0x887F]     # el choque se mira despues de pintar la barra
    g.hasta_pc(0xB82B)
    lista = [tuple(g.mem[0x888C + 4 * i:0x8890 + 4 * i]) for i in range(g.mem[0x890C])]
    g.hasta_pc(0xCDC8)
    e = estado(g)
    e["lista"], e["matas"], e["velocidad"] = lista, matas, velocidad
    if not meta:                                                       # la meta que asoma ahora tampoco
        e["meta"] = None
    return e


def estado(g):
    """Lo que hay en la RAM al acabar una vuelta del bucle (0xCDC8)."""
    m, w = g.mem, g.w
    bcd = lambda a: int(bytes(m[a:a + 3]).hex()) * 10                  # noqa: E731
    s = lambda b: b - 256 if b > 127 else b                            # noqa: E731
    e = {"arboles": m[0x8801], "fino": m[0x880B], "obstaculo": None, "matas": [], "puntos": bcd(0x8C4D), "record": bcd(0x8C50),
         "reservas": m[0x8934], "fuerza": m[0x887E], "velocidad": m[0x887F], "metro": w(0x8803), "tiempo": w(0x8D60) * 10 + m[0x8D62],
         "puesto": m[0x887D], "jugador": tuple(m[0x8D0C:0x8D10]), "cajones": m[0x888A], "meta": m[0x8C56] if m[0x8C55] else None,
         "marca": w(0x885B), "encendida": m[0x885E]}
    if m[0x8802] and m[0x8850]:
        c = m[0x8809]
        e["obstaculo"] = ((w(0x8851) - 0xDEE6) // 16, c - 256 if c > 0xE0 else c, m[0x880B])
    for i in range(m[0x8865]):
        e["matas"].append((m[0x8866 + 2 * i], s(m[0x8867 + 2 * i])))
    e["lista"] = [tuple(m[0x888C + 4 * i:0x8890 + 4 * i]) for i in range(m[0x890C])]
    if m[0x8D71]:
        e["letrero"] = (11, 8, 0x18, 10)
    return e
