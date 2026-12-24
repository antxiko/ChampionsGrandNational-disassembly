#!/usr/bin/env python3
"""Champions - Grand National ejecutado entero en un Z80 escrito en Python (tools/z80run.py), con los ciclos de tools/ciclos.py.

El juego es un binario de cinta: va a la RAM de 0x9000 a 0xEADF, tal como lo deja el BLOAD, y se salta a 0xB300 con el color
que pone el cargador (COLOR 15,1,1: el registro 7 del VDP a 0xF1). Hace falta la ROM de una BIOS de MSX1 (variable MSX_BIOS, o
la de la ruta de abajo), que se ejecuta instruccion a instruccion.

Un cuadro: 262 lineas de 228 ciclos (59.736, 60 Hz) y una interrupcion. El juego cuenta una decima cada 6 cuadros (0xCE34), asi
que esta hecho para 60 Hz.
"""
import os
import pickle
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from ciclos import ciclos  # noqa: E402
from z80run import Z80  # noqa: E402

CICLOS_CUADRO = 228 * 262
ESPERA = 0xCD78                                                        # el bucle que espera la interrupcion
TECLA = {"espacio": (8, 0), "izq": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "der": (8, 7), "a": (2, 6), "z": (5, 7)}


def bios():
    """Los 32 KB de una BIOS de MSX1 (con el BASIC detras), o se para."""
    for r in (os.environ.get("MSX_BIOS"), os.path.expanduser(
            "~/Documents/FERPECT/FERPECT MSX1/MSX MSX - Firmware/Sony HB-201P BASIC BIOS (1984)(Sony)(JP).rom")):
        if r and os.path.exists(r):
            with open(r, "rb") as f:
                return f.read()[:0x4000]
    raise SystemExit("falta la BIOS de un MSX1: pon su ruta en MSX_BIOS")


class Maquina(Z80):
    def __init__(self):
        super().__init__()
        self.mem[:0x4000] = bios()
        self.carga(F.BIN, F.ORG)
        self.mem[0xFD9A:0xFFCA] = bytes([0xC9]) * (0xFFCA - 0xFD9A)      # los ganchos
        self.vdp.regs[:] = bytes([0x00, 0xE0, 0x00, 0x00, 0x01, 0x00, 0x00, 0xF1])
        self.iff, self.pend = True, False
        self.ciclos = self.cuadro = self.vueltas = 0
        self.ocupado = []                                              # ciclos de cada vuelta de la carrera, sin la espera
        self.ejecutado = set()
        self.leido = None                                              # si es un conjunto, las direcciones leidas como datos
        self.psg_escr, self.psg_cuadro = [], []
        self.para = ()
        self.estado = 0
        self.saltar_espera = True
        self._psg_reg = 0
        self._puertos()
        self.sp = 0x87F0
        self.pc = F.ARRANCA

    def _puertos(self):
        maq, escribe, lee = self.maq, type(self.maq).escribe, type(self.maq).lee

        def sale(p, v):
            p &= 0xFF
            if p == 0xA0:
                self._psg_reg = v & 15
            elif p == 0xA1 and self._psg_reg < 14:
                self.psg_escr.append((self._psg_reg, v))
            escribe(maq, p, v)

        def entra(p):
            p &= 0xFF
            if p == 0x99:
                self.vdp.medio = None
                v, self.estado = self.estado, 0
                return v
            if p == 0xA8:
                return 0xF0
            if p == 0xAA:
                return maq.fila
            return lee(maq, p)
        maq.escribe, maq.lee = sale, entra

    def guarda(self):
        """Una foto del estado entero, para volver a ella."""
        d = {k: v for k, v in self.__dict__.items() if k not in ("maq", "vdp", "ejecutado", "leido", "psg_escr", "psg_cuadro", "para")}
        return pickle.dumps((d, bytes(self.vdp.vram), bytes(self.vdp.regs), self.vdp.dir, self.vdp.medio, bytes(self.maq.psg), self.maq.psg_reg,
                             self.maq.fila, bytes(self.maq.teclado)))

    def vuelve(self, foto):
        d, vr, rg, di, me, ps, pr, fi, te = pickle.loads(foto)
        self.__dict__.update(d)
        self.vdp.vram[:], self.vdp.regs[:], self.vdp.dir, self.vdp.medio = vr, rg, di, me
        self.maq.psg[:], self.maq.psg_reg, self.maq.fila = ps, pr, fi
        self.maq.teclado[:] = te
        self.psg_escr = []

    def _escribir(self, d, v):
        d &= 0xFFFF
        if d >= 0x8000:
            self.mem[d] = v & 0xFF

    def _leer(self, d):
        if self.leido is not None:
            self.leido.add(d & 0xFFFF)
        return self.mem[d & 0xFFFF]

    def paso(self):
        pc = self.pc
        op = self.mem[pc]
        if op == 0xF3:
            self.iff = False
        elif op == 0xFB:
            self.iff = True
        if pc >= 0x9000:
            self.ejecutado.add(pc)
        bc = self.bc
        self._una()
        if op == 0xED:                                                 # cada vuelta de ldir y otir son otros dos M1
            q = self.mem[(pc + 1) & 0xFFFF]
            if q in (0xB0, 0xB8, 0xB1):
                self.refresco = (self.refresco + 2 * ((bc - self.bc - 1) & 0xFFFF)) & 0x7F
            elif q in (0xB3, 0xBB):
                self.refresco = (self.refresco + 2 * (((bc >> 8) - 1) & 0xFF)) & 0x7F
        self.ciclos += ciclos(self.mem, pc, self.pc, bc, self.bc)

    def un_cuadro(self):
        """Un cuadro entero, o lo que quede hasta self.para (devuelve True si ha parado ahi)."""
        while self.ciclos < CICLOS_CUADRO:
            if self.pend and self.iff and self.mem[(self.pc - 1) & 0xFFFF] != 0xFB:
                self.pend = False
                self.iff = False
                self.refresco = (self.refresco + 1) & 0x7F
                self.estado = 0x80
                self._push(self.pc)
                self.pc = 0x0038
            if self.pc == ESPERA and self.saltar_espera and not self.mem[0x887C] and not self.pend:
                n = max(0, (CICLOS_CUADRO - self.ciclos) // 32)        # tres instrucciones, 32 ciclos y 3 M1 por vuelta
                self.ocupado.append(self.ciclos)
                self.refresco = (self.refresco + 3 * n) & 0x7F
                self.ciclos = CICLOS_CUADRO
                self.vueltas += 1
                break
            self.paso()
            if self.pc in self.para:
                return True
        self.ciclos -= CICLOS_CUADRO
        self.cuadro += 1
        self.pend = True
        self.psg_cuadro, self.psg_escr = self.psg_escr, []
        return False

    def hasta_pc(self, pc, tope=3000):
        """Hasta que toque ejecutar pc, o uno de ellos (si ya esta en el, hasta la proxima vez)."""
        self.para = pc if isinstance(pc, tuple) else (pc,)
        while not self.un_cuadro():
            tope -= 1
            assert tope, "no llega a %s" % pc
        self.para = ()

    def cuadros(self, n, cada=None):
        for _ in range(n):
            self.un_cuadro()
            if cada:
                cada(self)

    def hasta(self, condicion, cada=None, tope=30000):
        """Cuadros enteros hasta que condicion(self) sea cierta."""
        n = 0
        while not condicion(self):
            self.un_cuadro()
            if cada:
                cada(self)
            n += 1
            assert n < tope, "no llega"
        return n

    def llama(self, d):
        """call d, sin interrupciones, hasta que vuelve."""
        self.sp = 0x8FF0
        self._push(0xFFF0)
        self.pc = d
        while self.pc != 0xFFF0:
            self.paso()

    def pulsa(self, *teclas):
        self.maq.teclado[:] = bytes([0xFF]) * 12
        for t in teclas:
            f, b = TECLA[t]
            self.maq.teclado[f] &= ~(1 << b) & 0xFF

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def imagen(self, escala=1):
        import vdp
        return vdp.imagen(bytes(self.vdp.vram), bytes(self.vdp.regs), escala)
