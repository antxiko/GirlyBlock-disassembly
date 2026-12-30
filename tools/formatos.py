#!/usr/bin/env python3
"""Los formatos del cartucho, leidos de la ROM. Sin numpy ni PIL.

  casillas de fondo  32 bytes: 8x8 puntos a 4 bits. Las pantallas (banco 1) las piden con palabras de 16 bits: numero (0-511), banco y espejos
  mapa del mundo     banco 6, 0x8000: 32 x 144 numeros de casilla; las casillas, en el mismo banco desde 0x9200
  sprites            banco 7: patrones de 16x16 en dos planos; se suman los dos colores
  paletas            banco 5: 16 colores de dos bytes, RB y 0G
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TAM = 0x4000
try:
    with open(os.path.join(RAIZ, "girlyblock.rom"), "rb") as _f:
        ROM = _f.read()
except FileNotFoundError:
    raise SystemExit("falta girlyblock.rom en la raiz del repositorio (131072 bytes)")


def B(b, a, n=1):
    """n bytes del banco b en la direccion a, tal como los ve el Z80."""
    o = b * TAM + a - (0x4000 if b == 0 else 0x8000)
    return ROM[o:o + n]


def W(b, a):
    x = B(b, a, 2)
    return x[0] | x[1] << 8


# ---------------------------------------------------------------- fondos
def casilla(banco, dir_):
    """8 filas de 8 colores."""
    x = B(banco, dir_, 32)
    return [[v for c in x[4 * f:4 * f + 4] for v in (c >> 4, c & 15)] for f in range(8)]


def casilla_de_pantalla(p):
    """La palabra de una pantalla (0x7A03): bits 0-8, la casilla; 9-11, el banco menos 2; 12, espejo a los lados; 13, espejo de arriba abajo."""
    b = p >> 9
    c = casilla((b & 7) + 2, 0x8000 + 32 * (p & 0x1FF))
    if b < 7:
        lados, alto = 0, 0
    elif b < 15:
        lados, alto = 1, 0
    elif b < 0x18:
        lados, alto = 0, 1
    else:
        lados, alto = 1, 1
    if lados:
        c = [f[::-1] for f in c]
    return c[::-1] if alto else c


def pantalla(dir_, filas):
    """Una pantalla del banco 1: 32 palabras por fila."""
    o = []
    for f in range(filas):
        cs = [casilla_de_pantalla(W(1, dir_ + 64 * f + 2 * k)) for k in range(32)]
        o += [[v for c in cs for v in c[y]] for y in range(8)]
    return o


FILAS_MUNDO = 144


def mundo():
    """Los numeros de casilla del mapa por el que se anda."""
    return [list(B(6, 0x8000 + 32 * f, 32)) for f in range(FILAS_MUNDO)]


def lamina_del_mundo(f0=0, f1=FILAS_MUNDO):
    o = []
    for fila in mundo()[f0:f1]:
        cs = [casilla(6, 0x9200 + 32 * t) for t in fila]
        o += [[v for c in cs for v in c[y]] for y in range(8)]
    return o


# ---------------------------------------------------------------- colores
def paleta(dir_, n=16):
    """[(r, g, b)], de 0 a 7."""
    x = B(5, dir_, 2 * n)
    return [(x[2 * i] >> 4 & 7, x[2 * i + 1] & 7, x[2 * i] & 7) for i in range(n)]


def rgb(p):
    return [tuple(v * 255 // 7 for v in c) for c in p]


# ---------------------------------------------------------------- textos
def textos(dir_, fin):
    """Letreros de 0x7C0B: fila, columna y letras hasta 0xFF. Otro 0xFF los acaba. El & es el apostrofo."""
    o = []
    a = dir_
    while a < fin and B(0, a)[0] != 0xFF:
        f, c = B(0, a, 2)
        a += 2
        s = ""
        while B(0, a)[0] != 0xFF:
            s += chr(B(0, a)[0])
            a += 1
        a += 1
        o.append((f, c, s))
    return o


# ---------------------------------------------------------------- las puertas del mapa
PUERTAS, RUTINAS = 0x51D8, 0x5009
TIENDA, COMBATE, CASTILLO = 0x5049, 0x504F, 0x5064


def puerta(n):
    """La ficha de la puerta n (0-31; la 32 es donde se empieza)."""
    a = W(0, PUERTAS + 2 * n)
    fila, tope, y, x = B(0, a, 4)
    fila -= 256 if fila > 127 else 0
    d = dict(n=n, dir=a, fila=fila * 4, tope=tope, y=y, x=x, tipo=W(0, RUTINAS + 2 * n) if n < 32 else None, enemigos=[])
    if d["tipo"] in (COMBATE, CASTILLO):
        d["cuantos"], d["suelos"] = B(0, a + 4)[0] & 15, B(0, a + 4)[0] >> 4
        if d["tipo"] == COMBATE:
            d["paleta"], d["fondo"] = B(0, a + 5, 2)
        i, robots = a + 7, 0
        while robots < d["cuantos"]:                 # la bola (4) y el gusano (5) no cuentan
            clase, mont, exp, col = B(0, i, 4)
            d["enemigos"].append(dict(clase=clase, monta=mont, exp=exp, colores=col))
            robots += clase not in (4, 5)
            i += 4
        d["fin"] = i
    return d


def montaje(v):
    """El byte de las piezas -> (piernas, cuerpo, arma, opcion), como lo desmonta 0x6507."""
    return v & 3, v >> 2 & 3, v >> 4 & 3, v >> 6


def donde_esta(n):
    """Fila y columna del 0xC0 + n en el mapa."""
    for f, fila in enumerate(mundo()):
        for c, t in enumerate(fila):
            if t == 0xC0 + n:
                return f, c


SONIDOS = 0x8859


def sonido(n):
    return W(1, SONIDOS + 2 * n)
