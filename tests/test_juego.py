"""El juego ejecutado en el emulador de tools/, contra lo que se afirma de el. Necesita la BIOS de un MSX1 (MSX_BIOS): sin ella, falla."""

import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import pantallas as Q  # noqa: E402
import salto  # noqa: E402
import sonidos  # noqa: E402
from imagenes import punto_del_plano  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import BUCLE, Partida  # noqa: E402


class Juego(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        g = Partida(4)
        cls.salida = g.guarda()
        while g.w(0x8803) < 525:
            g.vuelta()
        cls.antes = g.guarda()                                         # 10 metros antes del primer obstaculo

    def desde(self, foto):
        g = Partida.__new__(Partida)
        Maquina.__init__(g)
        g.lado, g.saltos = 0, []
        g.vuelve(foto)
        return g

    def hasta(self, g, que, tope=2000, **k):
        while not que(g):
            g.vuelta(**k)
            tope -= 1
            self.assertTrue(tope, "no pasa")

    def test_pantallas_fijas(self):
        self.assertEqual(set(coteja.fijas().values()), {0})

    def test_carrera_pixel_a_pixel(self):
        self.assertEqual(sum(coteja.carrera(self.desde(self.salida), 30)), 0)
        self.assertEqual(sum(coteja.carrera(self.desde(self.antes), 80)), 0)

    def test_la_marca_del_plano(self):
        g = self.desde(self.antes)
        self.assertEqual(tuple(g.mem[g.w(0x885B):g.w(0x885B) + 2]), punto_del_plano(g.w(0x8803)))

    def test_salto_limpio(self):
        g = self.desde(self.antes)
        self.hasta(g, lambda g: g.mem[0x8802] and g.mem[0x8D6C])
        self.assertEqual((g.mem[0x8927], g.mem[0x8D73], g.w(0x893A)), (0, 1, 0x30))

    def test_las_nueve_fichas_como_dice_la_tabla(self):
        """Cada obstaculo saltado desde el medio de su ventana: limpio. Dos pixeles antes de que se abra: no."""
        for k in range(9):
            for que in ("limpio", "caida"):
                g = self.desde(self.antes)
                g.mem[0x8851:0x8853] = (0xDEE6 + 16 * k).to_bytes(2, "little")
                g.mem[0x8856] = Q.ficha(k)["forma"]
                hecho = False
                for _ in range(200):
                    t = [x for x in g.teclas_del_piloto(saltar=False)]
                    x = g.mem[0x8925]
                    if g.mem[0x8802] and not hecho and x in salto.ventana(k, g.mem[0x887F], que) and x > 128:
                        t.append("espacio")
                        hecho = True
                    g.pulsa(*t)
                    g.hasta_pc(BUCLE)
                    if g.mem[0x8911] or hecho and g.mem[0x8802] and g.mem[0x8D6C]:
                        break
                self.assertTrue(hecho, (k, que))
                self.assertEqual(g.mem[0x8911], 1 if que == "caida" else 0, (k, que))
                if que == "limpio":
                    self.assertEqual((g.mem[0x8927], g.mem[0x893E]), (0, Q.ficha(k)["cartel"]), k)

    def test_caida(self):
        g = self.desde(self.antes)
        f = g.mem[0x887E]
        self.hasta(g, lambda g: g.mem[0x8911] == 2, saltar=False)
        c = g.cuadro
        self.assertIn(f - g.mem[0x887E], (8, 9))
        self.hasta(g, lambda g: g.mem[0x8911] == 0)
        self.assertIn(g.cuadro - c, range(178, 186))
        self.assertEqual((g.mem[0x8934], g.mem[0x891E], g.mem[0x8802]), (1, 0x12, 0))      # y el obstaculo ya no esta

    def test_fight(self):
        g = self.desde(self.antes)
        self.hasta(g, lambda g: g.mem[0x8937] == 1)
        g.mem[0x891E] = 4                                              # fuera de la pista por arriba
        self.hasta(g, lambda g: g.mem[0x8911] == 1)
        self.hasta(g, lambda g: g.mem[0x8911] == 0)
        self.assertEqual(g.mem[0x893E], 0x64)

    def test_paso_25_de_la_caida(self):
        g = self.desde(self.antes)
        self.hasta(g, lambda g: g.mem[0x8922] == 15)
        g.mem[0x887E], g.mem[0x8C53], g.mem[0x8C54] = 1, 999 & 255, 999 >> 8
        self.hasta(g, lambda g: g.mem[0x8911] == 2)
        g.vuelta()
        self.assertEqual((g.mem[0x891B], g.mem[0x8D0E]), (25, 0))

    def test_campeones_en_el_ultimo_puesto(self):
        """Todos los rivales puestos en el metro 7300 y el jugador en el 7200: llega el 40 y sale YOU ARE CHAMPIONS !!"""
        g = self.desde(self.antes)
        g.mem[0x8803:0x8805] = (7200).to_bytes(2, "little")
        g.mem[0x8806:0x8808] = b"\xff\xff"
        for a in range(0x8940, 0x8940 + 39 * 20, 20):
            g.mem[a + 2:a + 4] = (7300).to_bytes(2, "little")
            g.mem[a + 13:a + 15] = b"\xff\xff"
        self.hasta(g, lambda g: g.pc == 0xDABD)
        g.hasta_pc(0xDB46)
        self.assertEqual(g.mem[0x887D], 40)
        self.assertEqual(bytes(g.vdp.vram[0x1800 + 4 * 32 + 6:0x1800 + 4 * 32 + 26]), bytes(range(0x2D, 0x41)))
        g.hasta_pc(0xDC1C)
        self.assertEqual(g.w(0x8D64), 0)

    def test_quinientos_segundos(self):
        g = self.desde(self.antes)
        g.mem[0x8880:0x8882] = (499).to_bytes(2, "little")
        self.hasta(g, lambda g: g.mem[0x8911] == 2)
        self.assertEqual(g.mem[0x8D6E], 1)
        self.hasta(g, lambda g: g.pc == 0xCDD7)
        self.assertEqual(g.mem[0x8934], 2)                             # y quedaban los dos caballos

    def test_dos_cuadros_por_vuelta(self):
        g = self.desde(self.salida)
        c = g.cuadro
        for _ in range(150):
            g.vuelta()
        self.assertTrue(2 <= (g.cuadro - c) / 150 < 2.5)                # con muchos caballos a la vista, alguna vuelta gasta tres


class Sonido(unittest.TestCase):
    def test_todos_suenan_y_acaban(self):
        r = sonidos.todos()
        self.assertEqual({n: len(c) for n, c in r.items() if n.startswith("musica")},
                         {"musica_eleccion": 178, "musica_buena_suerte": 178, "musica_salida": 369, "musica_llegada": 643, "musica_game_over": 178})
        for n, c in r.items():
            self.assertTrue(any(v & 31 for e in c for reg, v in e if reg in (8, 9, 10)), n)

    def test_el_puntillo_dobla(self):
        g = Maquina()
        t = b"T100S0M1000o4C4.D4E4\0"
        g.mem[0x8E00:0x8E00 + len(t)] = t
        g.mem[0x8D53] = 1
        g.h, g.l = 0x8E, 0
        g.llama(0xCFE6)
        notas = []
        for n in range(400):
            g.psg_escr = []
            g.llama(0xCFDF)
            if any(r == 0 for r, _ in g.psg_escr):
                notas.append(n)
            if not g.mem[0x8D4A]:
                break
        self.assertEqual((notas[1] - notas[0], notas[2] - notas[1]), (81, 40))


if __name__ == "__main__":
    unittest.main()
