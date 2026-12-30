#!/usr/bin/env python3
"""Lo que el reensamblado no puede cazar. Sale con 1 si algo falla:
  - un rango declarado como datos (D de src/bN.notes) que el trazado haya marcado como codigo;
  - una entrada (src/bN.entries) que caiga dentro de un rango de datos;
  - un nombre o un comentario anclado a una direccion que no es principio de instruccion;
  - una rutina a la que alguien llama y que siga sin nombre."""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def main():
    mal = 0
    for b in range(8):
        bl = json.loads(lee("work", "b%d.trace.json" % b))["blocks"]
        cod = [(a, z) for k, a, z in bl if k == "c"]
        notas = [ln.split(None, 4) for ln in lee("src", "b%d.notes" % b).splitlines() if ln[:2] in ("D ", "L ", "C ", "B ")]
        for p in notas:
            if p[0] == "D":
                a, z = int(p[1], 16), int(p[2], 16)
                for x, y in cod:
                    if a < y and x < z:
                        print("b%d %s (%04X-%04X) se ha leido como codigo en %04X" % (b, p[3], a, z, max(a, x)))
                        mal += 1
        asm = lee("src", "girlyblock_b%d.asm" % b)
        ins = {int(m, 16) for m in re.findall(r"(?m)^\t(?!def|org)[^;]+;([0-9a-f]{4})", asm)}
        for p in notas:
            if p[0] in "LCB" and cod and int(p[1], 16) not in ins:
                print("b%d nota en %s, que no es una instruccion: %s" % (b, p[1], " ".join(p[2:])))
                mal += 1
        if cod:
            for p in re.findall(r"(?m)^(0x[0-9A-Fa-f]{4})", lee("src", "b%d.entries" % b)):
                if int(p, 16) not in ins:
                    print("b%d la entrada %s no es una instruccion" % (b, p))
                    mal += 1
        for n in sorted(set(re.findall(r"\bcall (?:\w+,)?(L_[0-9A-F]{4})", asm))):
            print("b%d %s se llama y no tiene nombre" % (b, n))
            mal += 1
    print("datos, entradas, notas y nombres: %s" % ("bien" if not mal else "%d fallos" % mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
