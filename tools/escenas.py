#!/usr/bin/env python3
"""Los GIF: el juego ejecutado y jugado con las teclas (tools/partida.py), al ritmo que sale de contar los ciclos.

Las escenas de la carrera parten de una carrera ya jugada, que se guarda cada 100 metros: `partida.py limpia` la escribe en
work/limpia.pkl. Donde se cambia algo en la memoria para que una escena salga antes, lo dice su descripcion, y tambien la web.

Uso: escenas.py <carpeta> [escena ...]
"""
import os
import pickle
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import pantallas as Q  # noqa: E402
import salto  # noqa: E402
from imagenes import recorrido  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import BUCLE, Partida  # noqa: E402
from vdp import Gif  # noqa: E402

CARRERA = os.path.join(os.path.dirname(AQUI), "work", "limpia.pkl")
FIN = (0xCDD7, 0xDABD)


class Camara:
    """Una imagen por cada vuelta del bucle (o por cada tantos cuadros), con los cuadros que ha durado."""

    def __init__(self, g):
        self.g, self.gif, self.ant = g, Gif(), None

    def foto(self):
        g = self.g
        if self.ant:
            self.gif.pon(self.ant[0], g.cuadro - self.ant[1])
        self.ant = (g.imagen(1), g.cuadro)

    def guarda(self, ruta, cola=0):
        self.gif.pon(self.ant[0], self.g.cuadro - self.ant[1] + cola)
        self.gif.guarda(ruta)
        print("%-24s %4d imagenes, %5.1f s, %d KB" % (os.path.basename(ruta), len(self.gif), sum(self.gif.durs) / 1000, os.path.getsize(ruta) // 1024),
              flush=True)


def desde(metro):
    """La carrera guardada, en el centenar de metros anterior."""
    with open(CARRERA, "rb") as f:
        fotos = pickle.load(f)[0]
    g = Partida.__new__(Partida)
    Maquina.__init__(g)
    g.lado, g.saltos = 0, []
    g.vuelve(fotos[max(k for k in fotos if isinstance(k, int) and k * 100 <= metro)])
    return g


def hasta(g, que, cam=None, tope=4000, **k):
    n = 0
    while not que(g):
        g.vuelta(**k)
        if cam:
            cam.foto()
        n += 1
        assert n < tope, "no pasa"
    return n


def sigue(g, n, cam, **k):
    for _ in range(n):
        g.vuelta(**k)
        cam.foto()


def a_saltar(g, que):
    """Las teclas del piloto, pero saltando desde donde sale `que`."""
    t = [x for x in g.teclas_del_piloto(saltar=False)]
    if g.mem[0x8802] and not g.mem[0x8D6C] and not g.mem[0x891F]:
        k = (g.w(0x8851) - 0xDEE6) // 16
        if g.mem[0x8925] in salto.ventana(k, g.mem[0x887F], que):
            t.append("espacio")
    return t


def metro_de(k, n=0):
    return [m for m, f in recorrido() if f == k][n]


def presentacion(d):
    """El titulo y las dos pantallas de instrucciones, enteras."""
    g = Maquina()
    g.hasta_pc(0xDCEA)
    c = Camara(g)
    while 0xCA95 not in g.ejecutado:
        c.foto()
        g.un_cuadro()
    c.guarda(d + "presentacion.gif")


def demostracion(d):
    """El final de la demostracion: el quinto salto, el sexto obstaculo sin saltar y vuelta al titulo."""
    g = Maquina()
    g.hasta_pc(BUCLE, 5000)
    while g.w(0x8803) < 1060:
        g.hasta_pc(BUCLE)
    c = Camara(g)
    while g.mem[0x8911] != 2:
        g.hasta_pc((BUCLE, 0xDC72))
        c.foto()
    c.guarda(d + "demostracion.gif", 120)


def eleccion(d):
    g = Maquina()
    g.lado = 0
    g.cuadros(40)
    g.pulsa("espacio")
    g.hasta_pc(0xD958)
    g.pulsa()
    g.hasta_pc(0xD98A)
    c = Camara(g)
    ini = g.cuadro
    while not (g.pc == 0xDA0E and g.mem[0x8C87] == 4 and g.cuadro > ini + 380):
        c.foto()
        g.para = (0xDA0E,)
        g.un_cuadro()
    g.para = ()
    g.pulsa("espacio")
    while 0xDAB9 not in g.ejecutado:
        c.foto()
        g.un_cuadro()
    c.guarda(d + "eleccion.gif")


def salida(d):
    """Los ocho caballos entran, suena la llamada, se abren los cajones y a correr."""
    g = Maquina()
    g.lado, g.saltos = 0, []
    g.__class__ = Partida
    g.cuadros(40)
    g.pulsa("espacio")
    g.hasta_pc(0xD958)
    g.pulsa()
    while True:
        g.hasta_pc(0xDA0E)
        if g.mem[0x8C87] == 4 and g.w(0x8938) > 1:
            break
    g.pulsa("espacio")
    g.hasta_pc(0xDA80)
    g.pulsa()
    g.hasta_pc(0xCBE6)
    c = Camara(g)
    while g.pc != 0xCCC4:
        c.foto()
        g.para = (0xCCC4,)
        g.un_cuadro()
    g.hasta_pc(BUCLE)
    c.foto()
    sigue(g, 110, c)
    c.guarda(d + "salida.gif")


def _obstaculo(d, k):
    """La ficha 4 no esta en el recorrido (0xDF76): se cambia la del siguiente obstaculo en 0x8851 y 0x8856."""
    m = metro_de(k if k != 4 else 7)
    g = desde(m - 15)
    hasta(g, lambda g: g.w(0x8803) >= m - 8)
    if k == 4:
        g.mem[0x8851:0x8853] = (0xDEE6 + 16 * k).to_bytes(2, "little")
        g.mem[0x8856] = Q.ficha(k)["forma"]
    c = Camara(g)
    hasta(g, lambda g: g.mem[0x8802] and not g.mem[0x8D6C], c)
    hasta(g, lambda g: g.mem[0x8D6C] == 1, c)
    assert not g.mem[0x8927], "no ha sido limpio"
    sigue(g, 34, c)
    c.guarda(d + "salta_%d.gif" % k)


def chapoteo(d):
    """Saltar demasiado pronto un obstaculo con agua: dentro."""
    m = metro_de(6)
    g = desde(m - 15)
    hasta(g, lambda g: g.w(0x8803) >= m - 8)
    c = Camara(g)
    for _ in range(90):
        g.pulsa(*a_saltar(g, "agua"))
        g.hasta_pc(BUCLE)
        c.foto()
    assert g.mem[0x8D6C] or not g.mem[0x8802]
    c.guarda(d + "chapoteo.gif")


def roce(d):
    m = metro_de(0)
    g = desde(m - 15)
    hasta(g, lambda g: g.w(0x8803) >= m - 8)
    c = Camara(g)
    for _ in range(75):
        g.pulsa(*a_saltar(g, "roce"))
        g.hasta_pc(BUCLE)
        c.foto()
    c.guarda(d + "roce.gif")


def caida(d):
    """No saltar: la caida entera, los tres segundos en el suelo y otra vez a caballo."""
    m = metro_de(5)
    g = desde(m - 15)
    hasta(g, lambda g: g.w(0x8803) >= m - 8)
    c = Camara(g)
    hasta(g, lambda g: g.mem[0x8911] == 2, c, saltar=False)
    hasta(g, lambda g: g.mem[0x8911] == 0, c)
    sigue(g, 60, c)
    c.guarda(d + "caida.gif")


def fight(d):
    """Un salto limpio y, con los puntos todavia a la vista, fuera de la pista por arriba: al levantarse sale el cartel FIGHT."""
    m = metro_de(5)
    g = desde(m - 60)
    while g.w(0x8803) < m - 8:
        t = [x for x in g.teclas_del_piloto(saltar=False) if x not in "az"]
        y = g.mem[0x891E]
        t += ["a"] if y > 15 else []
        g.pulsa(*t)
        g.hasta_pc(BUCLE)
        assert not g.mem[0x8911]
    c = Camara(g)
    while not g.mem[0x8911]:
        t = [x for x in g.teclas_del_piloto() if x not in "az"]
        if g.mem[0x8937]:
            t.append("a")
        g.pulsa(*t)
        g.hasta_pc(BUCLE)
        c.foto()
    assert g.mem[0x8937] == 1
    hasta(g, lambda g: g.mem[0x8911] == 0, c)
    assert g.mem[0x893E] == 0x64
    sigue(g, 60, c)
    c.guarda(d + "fight.gif")


def rival(d):
    """Irse a la calle de un rival mas lento que va justo delante."""
    g = desde(1100)
    c, cerca, n = Camara(g), 0, 0
    while not g.mem[0x8911]:
        t = [x for x in g.teclas_del_piloto() if x not in "az"]
        r = [(dx, y) for dx, y, v in g.rivales() if -12 < dx < 200 and v < 90]
        if r and not g.mem[0x891F]:
            y = min(r)[1] - g.mem[0x891E]
            t += ["z"] if y > 1 else ["a"] if y < -1 else []
        g.pulsa(*t)
        g.hasta_pc(BUCLE)
        cerca = cerca + 1 if r else 0
        if not cerca:
            c = Camara(g)                                              # se graba desde que hay uno a la vista
        c.foto()
        n += 1
        assert n < 1500
    hasta(g, lambda g: g.mem[0x8911] == 2, c)
    c.guarda(d + "rival.gif", 40)


def curva(d):
    """La curva cerrada del metro 5330 sin frenar y sin tocar las direcciones: el caballo se va hacia abajo hasta salirse."""
    g = desde(5300)
    hasta(g, lambda g: g.w(0x8803) >= 5322)
    c = Camara(g)
    while g.mem[0x8911] != 2:
        g.lado ^= 1
        g.pulsa(("izq", "der")[g.lado])
        g.hasta_pc(BUCLE)
        c.foto()
    c.guarda(d + "curva.gif", 40)


def latigo(d):
    """La velocidad cae sin pulsar; cada golpe de espacio suma 8 y se mantiene cuatro vueltas."""
    g = desde(2700)
    c = Camara(g)
    for i in range(130):
        g.pulsa(*(["espacio"] if 60 <= i and i % 6 == 0 else []))
        g.hasta_pc(BUCLE)
        c.foto()
        assert not g.mem[0x8911]
    c.guarda(d + "latigo.gif")


def veintinueve(d):
    """El obstaculo 29 pasado limpiamente, con los 28 anteriores tambien limpios: 10.000 puntos."""
    m = recorrido()[28][0]
    g = desde(m - 15)
    hasta(g, lambda g: g.w(0x8803) >= m - 8)
    assert g.mem[0x8D73] == 28
    c = Camara(g)
    hasta(g, lambda g: g.mem[0x8802] and not g.mem[0x8D6C], c)
    hasta(g, lambda g: g.mem[0x8D6C] == 1, c)
    assert g.mem[0x893E] == 0xFC
    sigue(g, 34, c)
    c.guarda(d + "veintinueve.gif")


def meta(d):
    """La meta, los premios y el final."""
    g = desde(7190)
    c = Camara(g)
    hasta(g, lambda g: g.pc == 0xDABD, c)
    while g.pc != 0xDC72:
        g.para = (0xDC72,)
        g.un_cuadro()
        c.foto()
    c.guarda(d + "meta.gif")
    print("premios", g.w(0x8D64), g.w(0x8D66), "%04x %04x %04x" % (g.w(0x8D64), g.w(0x8D66), g.w(0x8D68)), "puesto", g.mem[0x887D],
          bytes(g.mem[0x8C4D:0x8C53]).hex())


def game_over(d):
    """Una caida sin caballos de reserva (se ponen a 0 en 0x8934)."""
    m = metro_de(5)
    g = desde(m - 15)
    g.mem[0x8934] = 0
    hasta(g, lambda g: g.w(0x8803) >= m - 8)
    c = Camara(g)
    hasta(g, lambda g: g.pc == 0xCDD7, c, saltar=False)
    while g.pc != 0xDC72:
        g.para = (0xDC72,)
        g.un_cuadro()
        c.foto()
    c.guarda(d + "game_over.gif")


def quieto(d):
    """Sin moverse de la salida. Escribe doblado.gif (los rivales, que ya sacan 3600 metros, pasan en rojo) y tiempo_agotado.gif
    (a los 500 segundos, caida y GAME OVER). Tarda unos diez minutos."""
    g, fin, c, n = Partida(4), None, None, 0
    while g.pc != 0xCDD7:
        g.vuelta(piloto=False)
        n += 1
        if c is None and any(g.mem[0x888C + 4 * i + 3] & 15 == 9 for i in range(g.mem[0x890C])):
            c, k = Camara(g), n
        if c and n < k + 230:
            c.foto()
            if n == k + 229:
                c.guarda(d + "doblado.gif")
        if g.w(0x8880) == 499 and not fin:
            fin = Camara(g)
        if fin:
            fin.foto()
    while g.pc != 0xDC72:
        g.para = (0xDC72,)
        g.un_cuadro()
        fin.foto()
    fin.guarda(d + "tiempo_agotado.gif")


def cambiado(d):
    """La fuerza se acaba justo en lo mas alto del salto mas alto (se deja a 1 en 0x887E y a 999 en 0x8C53 en ese momento). El
    paso 25 de la caida no existe en la tabla de 0xE647 (24) y se lee el primer byte de la de los rivales: un trozo de poste."""
    m = metro_de(5)
    g = desde(m - 15)
    c = Camara(g)
    hasta(g, lambda g: g.mem[0x891F] and g.mem[0x8922] == 15, c)
    g.mem[0x887E], g.mem[0x8C53], g.mem[0x8C54] = 1, 999 & 255, 999 >> 8
    hasta(g, lambda g: g.mem[0x8911] == 2, c)
    g.vuelta()
    c.foto()
    print("paso", g.mem[0x891B], "dibujo", hex(g.mem[0x8D0E]))
    sigue(g, 60, c)
    c.guarda(d + "cambiado.gif")


def partida(d):
    """Un cuadro del salto del tercer obstaculo, dibujado desde la cinta (tools/pantallas.py) con los sitios que dice la RAM."""
    g = desde(metro_de(0) - 15)
    hasta(g, lambda g: g.mem[0x8922] > 13)
    e = Q.vuelta(g)
    v = Q.carrera(e)
    from coteja import distintos
    assert distintos(g, v) == 0
    v.imagen(2).save(d + "partida.png")
    print("partida.png")


ESCENAS = {f.__name__: f for f in (presentacion, demostracion, eleccion, salida, chapoteo, roce, caida, fight, rival, curva, latigo, veintinueve, meta, cambiado, quieto, partida,
                                   game_over)}
for _k in range(9):
    ESCENAS["salta_%d" % _k] = lambda d, k=_k: _obstaculo(d, k)


if __name__ == "__main__":
    d = sys.argv[1].rstrip("/") + "/"
    os.makedirs(d, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        try:
            ESCENAS[n](d)
        except AssertionError as e:
            print("FALLA", n, repr(e), flush=True)
