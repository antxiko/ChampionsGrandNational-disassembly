#!/usr/bin/env python3
"""La cinta, desmontada y vuelta a montar.

    monta_cinta.py extrae CARPETA    saca los dos ficheros: cargador.bin (el BASIC) y grandnational.bin (el juego)
    monta_cinta.py monta CARPETA     con los dos ya REENSAMBLADOS vuelve a montar el .cas y lo compara byte a byte

Como va: marca de 8 bytes, cabecera de 16 (diez veces el tipo y seis letras de nombre), marca y contenido. El BASIC lleva
detras ceros hasta el siguiente multiplo de 8; el binario empieza por tres direcciones (donde empieza, donde acaba y donde
arranca) y con su ultimo byte se acaba la cinta.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402
import formatos as F  # noqa: E402


def monta(basic, binario):
    o = bytearray()
    for tipo, d in ((0xD3, basic), (0xD0, binario)):
        o += cinta.SINCRO + bytes([tipo]) * 10 + b"GN    " + cinta.SINCRO
        if tipo == 0xD0:
            for w in (F.ORG, F.ORG + len(d) - 1, F.ARRANCA):
                o += w.to_bytes(2, "little")
        o += d
        if tipo == 0xD3:
            o += bytes(-len(o) % 8)
    return bytes(o)


def main(orden, carpeta):
    os.makedirs(carpeta, exist_ok=True)
    k = F.ficheros()
    if orden == "extrae":
        for n, d in (("cargador", k["basic"]), ("grandnational", k["binario"])):
            with open(os.path.join(carpeta, n + ".bin"), "wb") as g:
                g.write(d)
        return 0
    b = []
    for n in ("cargador", "grandnational"):
        with open(os.path.join(carpeta, n + ".bin"), "rb") as g:
            b.append(g.read())
    m = monta(*b)
    print("  %d bytes montados, %d en la cinta: %s" % (len(m), len(k["todo"]), "IGUALES" if m == k["todo"] else "DISTINTAS"))
    return 0 if m == k["todo"] else 1


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
