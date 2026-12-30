#!/usr/bin/env python3
"""Traza el cartucho entero, banco a banco.

MegaROM de 128 KB con mapper ASCII de 16 KB. El banco 0 se queda fijo en 0x4000; escribir en 0x7000 pone otro en 0x8000-0xBFFF, y cual hay se
apunta en 0xE42A (0x7F16). Llevan programa el 0 (el juego) y el principio del 1 (el sonido); lo demas son datos.
`!tabla DIR CUANTAS` en src/bN.entries siembra las direcciones de una tabla de rutinas y la deja como datos.

Uso:  bancos.py            traza y escribe work/bN.{blocks,trace.json}
      bancos.py ciegos     los saltos por registro sin resolver
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import z80trace as Z  # noqa: E402

N, TAM = 8, 0x4000
ORG = [0x4000] + [0x8000] * 7
CON_CODIGO = (0, 1)
AJENOS = {0x44FF}                                   # llama al adaptador de red, que en ese momento esta en la pagina 1
SALTOS = (0xCD, 0xC3, 0xC2, 0xCA, 0xD2, 0xDA, 0xC4, 0xCC, 0xD4, 0xDC, 0xF2, 0xFA)
TITULOS = {0: "fijo en 0x4000: el juego", 1: "sonido, partituras y pantallas", 2: "casillas de los fondos 0, 1 y 2", 3: "casillas de los fondos 2, 3 y 4", 4: "casillas del jefe y del taller",
           5: "casillas del titulo, paletas y letras", 6: "el mapa y las fotos del taller", 7: "sprites"}


def titulo(b):
    return "GIRLY BLOCK - MSX2 (The Links) - banco %d: %s" % (b, TITULOS[b])



def rom():
    with open(os.path.join(RAIZ, "girlyblock.rom"), "rb") as f:
        return f.read()


def banco(d, b):
    return d[b * TAM:(b + 1) * TAM]


def lee(b, ext):
    o, ruta = [], os.path.join(RAIZ, "src", "b%d.%s" % (b, ext))
    if not os.path.exists(ruta):
        return o
    for ln in open(ruta, encoding="utf-8"):
        t, _, c = ln.partition("#")
        if t.strip():
            o.append((t.split(), c.strip()))
    return o


def entradas(d, b):
    o, nocode, t = set(), [(int(p[0], 0), int(p[1], 0)) for p, _ in lee(b, "nocode")], banco(d, b)

    def palabras(x, n):
        x -= ORG[b]
        return {t[x + 2 * i] | t[x + 2 * i + 1] << 8 for i in range(n)}
    for p, _ in lee(b, "entries"):
        if p[0] == "!tabla":
            a, n = int(p[1], 0), int(p[2], 0)
            o |= palabras(a, n)
            nocode.append((a, a + 2 * n))
        else:
            o.add(int(p[0], 0))
    return o, nocode


def traza(d, b, extra):
    e, nocode = entradas(d, b)
    t = Z.Tracer(banco(d, b), ORG[b], nocode=nocode, saltos={}, ajenos=AJENOS if b == 0 else set())
    t.trace(sorted(a for a in (e | extra) if ORG[b] <= a < ORG[b] + TAM))
    return t


def todo():
    d, extra = rom(), {b: set() for b in range(N)}
    while True:
        ts, nuevas = {b: traza(d, b, extra[b]) for b in range(N)}, 0
        for b in CON_CODIGO[1:]:                                       # llamadas directas al banco fijo
            for pc in ts[b].starts:
                if ts[b].byte(pc) in SALTOS:
                    w = ts[b].word(pc + 1)
                    if 0x4000 <= w < 0x8000 and w not in extra[0]:
                        extra[0].add(w)
                        nuevas += 1
        if not nuevas:
            return d, ts


def main(argv):
    if argv[1:2] == ["titulo"]:
        print(titulo(int(argv[2])))
        return
    if argv[1:2] == ["org"]:
        print("0x%04X" % ORG[int(argv[2])])
        return
    d, ts = todo()
    if argv[1:] == ["ciegos"]:
        for b in CON_CODIGO:
            print("b%d" % b, " ".join("%04X" % a for a, _ in ts[b].blind))
        return
    for b in range(N):
        t, pre = ts[b], os.path.join(RAIZ, "work", "b%d" % b)
        with open(pre + ".bin", "wb") as f:
            f.write(banco(d, b))
        bl, r = t.blocks(), t.report()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind], params=[], externos=[[a, b2] for a, b2 in t.externos],
                           blocks=[[k, a, b2] for k, a, b2 in bl]), f, indent=1)
        print("b%-2d org %#06x  codigo %5d (%5.1f %%)  ciegos %d" % (b, ORG[b], r["code_bytes"], r["coverage"] * 100, r["blind_jumps"]))


if __name__ == "__main__":
    main(sys.argv)
