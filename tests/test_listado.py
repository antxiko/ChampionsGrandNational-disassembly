"""Lo que se afirma de la cinta, comprobado contra sus bytes y su listado. Sin numpy ni PIL."""

import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic  # noqa: E402
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import pantallas as Q  # noqa: E402
import salto  # noqa: E402

INS = {}
with open(os.path.join(RAIZ, "src", "grandnational.asm"), encoding="utf-8") as _f:
    for _ln in _f:
        _g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", _ln)
        if _g and not _g.group(1).startswith("def"):
            INS[int(_g.group(2), 16)] = re.sub(r"\s+", " ", _g.group(1)).strip()


def quien(texto):
    return sorted(a for a, i in INS.items() if texto in i)


def lista(a, fin):
    """Una lista de entradas (metro, tipo) de cuatro bytes."""
    o = []
    while a < fin and F.P(a) != 0xFFFF:
        o.append((F.P(a), F.G(a + 2, 1)[0]))
        a += 4
    return o


RECORRIDO = lista(0xDF76, 0xDFF2)


class Cinta(unittest.TestCase):
    def test_ficheros(self):
        k = F.ficheros()
        self.assertEqual(hashlib.sha256(k["todo"]).hexdigest()[:8], "0830bed9")
        self.assertEqual((len(k["todo"]), len(k["basic"]), len(k["binario"])), (23838, 504, 23264))
        self.assertEqual(k["cabecera"], (0x9000, 0xEADF, 0xB300))
        self.assertEqual(monta_cinta.monta(k["basic"], k["binario"]), k["todo"])

    def test_cargador(self):
        ls = {n: s for _, _, n, s in basic.todo()[0]}
        self.assertEqual(len(ls), 17)
        self.assertIn("Written by M.Ichinoseki", ls[130])
        self.assertIn("EMBASSY PICTURES", ls[140])
        self.assertIn("1984.8.21", ls[160])
        self.assertIn("K35X5068", ls[170])
        self.assertIn("** Cargando el programa **", ls[290])
        self.assertEqual(ls[310].strip(), 'BLOAD "CAS:",R')
        self.assertEqual(sorted(ls)[-5:], [220, 230, 290, 300, 310])

    def test_un_solo_salto_indirecto(self):
        self.assertEqual(quien("jp (hl)"), [0xD10F])

    def test_nadie_llama_a_quita_interrupcion(self):
        self.assertEqual(quien("quita_interrupcion"), [])
        self.assertNotIn(b"\x7e\xce", F.BIN)


class Carrera(unittest.TestCase):
    def test_recorrido(self):
        t = [k for _, k in RECORRIDO]
        self.assertEqual(len(t), 30)
        self.assertEqual(t[16:], t[:14])                               # la segunda vuelta repite los catorce primeros
        self.assertEqual(sorted(set(t)), [0, 1, 2, 3, 5, 6, 7, 8])     # la ficha 4 no sale
        self.assertEqual((RECORRIDO[0][0], RECORRIDO[-1][0]), (535, 6755))
        self.assertEqual([m for m, _ in RECORRIDO], sorted(m for m, _ in RECORRIDO))

    def test_la_ficha_que_sobra(self):
        rivales = lista(0xEA0F, 0xEAD7)
        self.assertEqual([k for _, k in rivales if k < 128], [k for _, k in RECORRIDO])
        self.assertEqual(sum(k > 127 for _, k in rivales), 20)
        self.assertEqual((Q.ficha(4)["puntos"], Q.ficha(4)["altura"]), (2000, 14))
        self.assertEqual([k for k in range(9) if Q.ficha(k)["cartel"] == 0x58], [4])

    def test_puntos(self):
        self.assertEqual([Q.ficha(k)["puntos"] for k in range(9)], [500, 1000, 300, 1000, 2000, 500, 3000, 4000, 1000])
        self.assertEqual(sum(Q.ficha(k)["puntos"] for _, k in RECORRIDO[:28]), 25700)

    def test_saltos(self):
        self.assertEqual([len(salto.pasos(k)) for k in range(7)], [21, 16, 18, 15, 17, 15, 16])
        self.assertEqual([max(h for _, h in salto.pasos(k)) for k in range(7)], [9, 9, 10, 11, 13, 14, 15])
        self.assertTrue(all(salto.pasos(k)[-1][1] == 0 for k in range(7)))

    def test_hace_falta_velocidad(self):
        """Limpio, solo desde 72; los tres de altura 14, desde 88."""
        for k in range(9):
            v = min(v for v in range(40, 96) if salto.ventana(k, v))
            self.assertEqual(v, 88 if Q.ficha(k)["altura"] == 14 else 72, k)
        self.assertEqual(salto.ventana(1, 88), [153, 154, 155, 156])

    def test_premios(self):
        p = [int("%04X" % F.P(0xE9BF + 2 * i)) * 10 for i in range(40)]
        self.assertEqual(p[:5], [50000, 40000, 35000, 30000, 25000])
        self.assertEqual((p[29], p[30], p[34], p[35], p[39]), (1000, 500, 500, 0, 0))

    def test_rivales(self):
        fichas = [F.G(0xE677 + 20 * i, 20) for i in range(39)]
        self.assertEqual(sum(f[2] == 0 and f[3] == 0 for f in fichas), 7)
        self.assertEqual(max(f[2] | f[3] << 8 for f in fichas), 471)
        self.assertEqual(0xE677 + 39 * 20, 0xE983)

    def test_latigo(self):
        t = F.G(0xE3AE, 96)
        self.assertEqual((t[0], t[95]), (50, 0))
        self.assertEqual(list(t), sorted(t, reverse=True))


class Secretos(unittest.TestCase):
    def test_mensaje(self):
        d = F.G(0xB270, 0x90)
        t = d.decode("shift_jis")
        self.assertIn("Champions", t)
        self.assertIn("Program ver 1.02", t)
        self.assertIn("(P) M.Ichinoseki", t)
        self.assertIn("ﾌﾟﾛｸﾞﾗﾑ ｦ", t)
        self.assertIn("ｺﾋﾟｰ ｼﾁｬ ｲｹﾅｲﾖ!", t)

    def test_nadie_senala_el_mensaje(self):
        for i in INS.values():
            for x in re.findall(r"0([0-9a-f]{4})h", i):
                self.assertFalse(0xB270 <= int(x, 16) < 0xB300, i)
        self.assertEqual(INS[0xC7D1], "ld hl,0ae70h")                  # la copia de al lado acaba justo antes
        self.assertEqual(INS[0xC7D7], "ld bc,00400h")

    def test_obstace(self):
        t = F.textos(0xE120)
        s = lambda b: "".join(chr(54 + c) if 11 <= c < 37 else " " if c == 10 else "?" for c in b)   # noqa: E731
        self.assertEqual((t[1][0], s(t[1][3])), (0x0E, "OBSTACE "))
        self.assertEqual((t[12][0], s(t[12][3])), (0x91, "OBSTACLE "))
        self.assertEqual(INS[0xD96D], "ld a,091h")

    def test_firma_en_los_sprites(self):
        usados = {0x44, 0x48, 0x68, 0x6C, 0x70, 0x74, 0x78, 0x7C, 0x64, 0xFC, 0xEC} | set(range(0x80, 0x9C, 4)) | set(range(0xC8, 0xD8, 4))
        usados |= {d for k in range(7) for d, _ in salto.pasos(k)} | set(F.G(0xE647, 48)) | {F.G(a, 1)[0] for a in range(0xE677 + 10, 0xE983, 20)}
        for k in range(9):
            f = Q.ficha(k)
            usados |= {f["pieza"], f["cartel"]} | {f[d] + i for d in ("dibujo1", "dibujo2") for i in (0, 4, 8)}
        self.assertEqual([n for n in range(0, 256, 4) if n not in usados], [0xF8])

    def test_fight(self):
        self.assertEqual((INS[0xBB9E], INS[0xBBA2], INS[0xBBA3]), ("ld a,(08937h)", "ret z", "ld a,064h"))

    def test_campeones_siempre(self):
        """Entre la meta y el letrero nadie mira el puesto."""
        self.assertFalse([a for a in quien("(0887dh)") if 0xDABD <= a < 0xDB2D])

    def test_puntillo(self):
        self.assertEqual([INS[a] for a in (0xD0EC, 0xD0ED, 0xD0EE, 0xD0F0)], ["add a,a", "add a,a", "sla b", "sub b"])

    def test_paso_25(self):
        self.assertEqual((0xE677 - 0xE647) // 2, 24)
        self.assertEqual(F.G(0xE677, 1)[0], 0)


class Datos(unittest.TestCase):
    def test_efectos(self):
        a = 0xD58A
        for i in range(35):
            self.assertEqual(F.P(0xD544 + 2 * i), a)
            while F.G(a, 1)[0]:
                a += 9
            a += 1
        self.assertEqual(a, 0xD7D2)

    def test_textos_pegados(self):
        fin = {0xE02C: 0xE0DF, 0xE0DF: 0xE120, 0xE120: 0xE1E5, 0xE1E5: 0xE27C, 0xE27C: 0xE38E}
        for a, b in fin.items():
            self.assertEqual(a + 1 + sum(len(t[3]) + 4 for t in F.textos(a)), b)

    def test_arboles(self):
        """32 pasos: cada uno, el mismo dibujo un pixel mas alla."""
        for p in range(32):
            d = F.G(0xA020 + 64 * p, 64)
            self.assertEqual(d[0], 0x80 + 8 * (p % 8) + 2 * (p // 8))
            self.assertEqual(bytes(x + 1 for x in d[:32]), d[32:])


if __name__ == "__main__":
    unittest.main()
