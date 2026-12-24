#!/usr/bin/env python3
"""Las imagenes fijas y las figuras en movimiento, dibujadas desde los bytes de la cinta (tools/pantallas.py, tools/formatos.py).
No ejecuta el juego.

Uso: imagenes.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantallas as Q  # noqa: E402
import salto  # noqa: E402
from vdp import PALETA, Gif  # noqa: E402
from PIL import Image  # noqa: E402

G, P = F.G, F.P
VERDE, NEGRO = 12, 1


def dibujo(n):
    """Los 32 bytes del sprite n."""
    return G(0x99C0 + 8 * n, 32) if n < 0x80 else G(0xAE70 + 8 * (n - 0x80), 32)


def sprite(im, x, y, n, color):
    d = dibujo(n)
    for i in range(32):
        for b in range(8):
            px, py = x + 8 * (i // 16) + b, y + i % 16
            if d[i] & 0x80 >> b and 0 <= px < im.width and 0 <= py < im.height:
                im.putpixel((px, py), PALETA[color])


def lienzo(w, h, fondo=VERDE):
    return Image.new("RGB", (w, h), PALETA[fondo])


def amplia(im, z):
    return im.resize((im.width * z, im.height * z), Image.NEAREST)


def tira(d, dibujos, color, por_fila=8, fondo=VERDE, z=3):
    im = lienzo(18 * min(por_fila, len(dibujos)) + 2, 18 * -(-len(dibujos) // por_fila) + 2, fondo)
    for i, n in enumerate(dibujos):
        sprite(im, 2 + 18 * (i % por_fila), 2 + 18 * (i // por_fila), n, color)
    amplia(im, z).save(d)


def gif(ruta, cuadros, z=3):
    g = Gif()
    for im, n in cuadros:
        g.pon(amplia(im, z), n)
    g.guarda(ruta)


def casillas(a, n, columnas, color, fondo=NEGRO, dobles=False):
    """n casillas de 8 x 8 en filas; dobles: van de dos en dos, una encima de otra."""
    filas = -(-n // columnas) if not dobles else 2 * -(-(n // 2) // columnas)
    im = lienzo(8 * columnas, 8 * filas, fondo)
    for i in range(n):
        x, y = (i % columnas, i // columnas) if not dobles else (i // 2 % columnas, i // 2 // columnas * 2 + i % 2)
        for f, v in enumerate(G(a + 8 * i, 8)):
            for b in range(8):
                if v & 0x80 >> b:
                    im.putpixel((8 * x + b, 8 * y + f), PALETA[color])
    return im


def punto_del_plano(metro):
    """Donde esta la marca en ese metro: 0xB5CF, un punto cada 50 metros y las dos rectas del final."""
    a, vuelta2 = 0x9730, False
    for m in range(50, metro + 1, 50):
        a += 2
        if a == 0x97B2 and vuelta2:
            a = 0x97C6
        elif a == 0x97C6 and m < 4000:
            a, vuelta2 = 0x9736, True
    if metro >= 7220:
        a = 0x97D8
    return tuple(G(a, 2))


def recorrido():
    """Los 30 obstaculos: (metro, ficha)."""
    o, a = [], 0xDF76
    while P(a) != 0xFFFF:
        o.append((P(a), G(a + 2, 1)[0]))
        a += 4
    return o


def plano(d):
    v = Q.Vram()
    v.graficos()
    v.rejilla(0, 16, 10, bytes(range(0x80, 0xBC)))
    im = v.imagen(1).convert("RGB").crop((0, 128, 80, 176))
    im.save(d + "plano.png")
    z = amplia(im, 8)
    from PIL import ImageDraw
    dr = ImageDraw.Draw(z)
    for i, (m, k) in enumerate(recorrido()[:16]):
        x, y = punto_del_plano(m)
        x, y = 8 * x + 8, 8 * (y + 1 - 128) + 8
        dr.ellipse((x - 9, y - 9, x + 9, y + 9), fill=PALETA[9])
        t = str(i + 1)
        dr.text((x - 3 * len(t), y - 6), t, fill=PALETA[15])
    z.save(d + "plano_obstaculos.png")


def fotograma_obstaculo(k):
    f = Q.ficha(k)
    im = Q.obstaculo(k, 12, 0).imagen(1).convert("RGB").crop((64, 8, 192, 128))
    sprite(im, 100, 50, f["cartel"], f["color"])
    return im


def obstaculos(d):
    ims = [fotograma_obstaculo(k) for k in range(9)]
    for k, im in enumerate(ims):
        amplia(im, 2).save(d + "obstaculo_%d.png" % k)
    t = lienzo(3 * 132 - 4, 3 * 124 - 4, 0)
    for k, im in enumerate(ims):
        t.paste(im, (k % 3 * 132, k // 3 * 124))
    amplia(t, 2).save(d + "obstaculos.png")


def saltos(d):
    """Los siete saltos, cada paso donde cae: el suelo corre tantos pixeles por vuelta como diga la velocidad."""
    alto = 34
    im = lienzo(98, 7 * alto)
    for k in range(7):
        v = 40 + 8 * k
        px, suelo = salto.pixeles(v), alto * k + alto - 18
        for x in range(im.width):
            im.putpixel((x, suelo + 16), PALETA[2])
        for i, (n, h) in enumerate(salto.pasos(k)):
            if i % 3 == 0 or i == len(salto.pasos(k)) - 1:
                sprite(im, 2 + i * px, suelo - h, n, 15 if i % 2 == 0 else 14)
    amplia(im, 3).save(d + "saltos.png")
    c = []
    for n, h in salto.pasos(6):
        f = lienzo(24, 40)
        sprite(f, 4, 22 - h, n, 15)
        c.append((f, 2))
    c.append((f, 20))
    gif(d + "salto_maximo.gif", c, 5)


def animaciones(d):
    def anima(dibujos, color, cuadros):
        r = []
        for n in dibujos:
            f = lienzo(20, 20)
            sprite(f, 2, 2, n, color)
            r.append((f, cuadros))
        return r
    galope = list(range(0x80, 0x9C, 4))
    v = G(0xE62B, 6)                                                   # vueltas por dibujo, segun la velocidad / 16
    gif(d + "galope.gif", anima(galope, 15, 2 * v[5]), 5)
    gif(d + "galope_despacio.gif", anima(galope, 15, 2 * v[1]), 5)
    gif(d + "paso.gif", anima([0xC8, 0xCC, 0xD0, 0xD4], 11, 10), 5)
    tira(d + "hoja_galope.png", galope, 15)
    tira(d + "hoja_salto.png", list(range(0x9C, 0xC8, 4)), 15, 11)
    tira(d + "hoja_caida.png", [0xD8, 0xDC, 0xE0, 0xE4], 15)
    tira(d + "hoja_jinete.png", [0xE8, 0xEC, 0xF0, 0xF4], 15)
    tira(d + "sprites_cinta.png", list(range(0, 0x100, 4)), 15, 16, NEGRO, 3)
    gif(d + "agua.gif", anima([0x70, 0x74], 15, 8), 5)
    im = lienzo(18 * 6 + 2, 20)
    vistos = []
    for k in range(9):
        f = Q.ficha(k)
        if (f["cartel"], f["color"]) not in vistos:
            vistos.append((f["cartel"], f["color"]))
    im = lienzo(18 * (len(vistos) + 1) + 2, 20)
    for i, (n, c) in enumerate(vistos + [(0xFC, vistos[-1][1])]):
        sprite(im, 2 + 18 * i, 2, n, c)
    amplia(im, 4).save(d + "carteles.png")
    im = lienzo(20, 20)
    sprite(im, 2, 2, 0x64, 15)
    amplia(im, 8).save(d + "fight.png")
    im = lienzo(20, 20)
    sprite(im, 2, 2, 0x68, 15)
    amplia(im, 8).save(d + "you.png")
    im = lienzo(20, 20, NEGRO)
    sprite(im, 2, 2, 0xF8, 15)
    amplia(im, 8).save(d + "firma.png")


def sueltos(d):
    amplia(casillas(0x9200, 64, 16, 15), 4).save(d + "letras.png")
    amplia(casillas(0x9EC0, 26, 13, 15, NEGRO, True), 4).save(d + "cifras.png")
    v = Q.Vram()
    v.graficos()
    v.rejilla(24, 16, 8, G(0xDFF2, 40))
    v.rejilla(28, 19, 2, bytes([0x33, 0x35, 0x34, 0x36]))
    v.rejilla(26, 19, 2, bytes([0x1D + 2 * 10, 0x1F, 0x1E + 2 * 10, 0x20]))
    v.rejilla(25, 21, 6, G(0xE01A, 18))
    amplia(v.imagen(1).convert("RGB").crop((192, 128, 256, 192)), 4).save(d + "herradura.png")
    c = []
    for n in list(range(96, -1, -2)) + [0] * 5:                        # las dos barras, vaciandose
        v = Q.Vram()
        v.graficos()
        for fila, base in ((1, 0x6E), (4, 0x77)):
            v.pon(0x1800 + 32 * (16 + fila) + 11, bytes(base + max(0, min(8, n - 8 * i)) for i in range(12)))
        v.seguidos(11, 16, 0x0B, 5)
        v.seguidos(11, 19, 0x10, 5)
        c.append((v.imagen(1).convert("RGB").crop((84, 124, 188, 172)), 4))
    gif(d + "barras.gif", c, 3)
    c = []
    for p in range(32):                                                # los arboles, a tope de velocidad
        v = Q.Vram()
        v.graficos()
        Q.arboles(v, p)
        c.append((v.imagen(1).convert("RGB").crop((0, 6, 256, 30)), 2))
    gif(d + "arboles.gif", c, 2)


def pantallas(d):
    for n, v in (("titulo", Q.titulo()), ("teclas", Q.teclas()), ("mando", Q.mando()), ("eleccion", Q.eleccion(5)),
                 ("buena_suerte", Q.eleccion(5, suerte=True))):
        v.imagen(2).save(d + n + ".png")


def todas(d):
    os.makedirs(d, exist_ok=True)
    pantallas(d)
    plano(d)
    obstaculos(d)
    saltos(d)
    animaciones(d)
    sueltos(d)


if __name__ == "__main__":
    todas((sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes").rstrip("/") + "/")
