#!/usr/bin/env python3
"""Las imagenes y los GIF del juego en marcha: cada escena se coloca con tools/jugador.py, poniendo en la memoria lo que dice el listado, y desde ahi se
graba el propio juego. Uso: escenas.py <carpeta> [nombres...]"""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from jugador import COMBUSTIBLE, FICHA_YO, OBJETOS, RIVAL, VIDA, YO, Juego, clave, pieza  # noqa: E402

CAMPO = (0, 10, 256, 202)                            # las 192 lineas del juego
RIVAL_TIPO, OBJ = 0xE0C0, 0xE180
J = Juego()
M = J.m
HECHO = {}


def escena(f):
    HECHO[f.__name__] = f
    return f


def graba(sal, nombre, n, cada=None, paso=3, caja=CAMPO):
    """n cuadros del MSX, uno de cada `paso`; cada(i) se llama antes de cada cuadro."""
    M.pinta()
    fs = []
    for i in range(n):
        if cada:
            cada(i)
        M.corre(1)
        if i % paso == 0:
            fs.append(M.foto().crop(caja))
    M.tecla()
    M.pinta(False)
    guarda_gif(fs, os.path.join(sal, nombre + ".gif"), paso)
    return fs


def guarda_gif(fs, ruta, paso):
    qs = [f.quantize(64, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE) for f in fs]
    ms, dur = [], []
    ant = None
    for q, f in zip(qs, fs):
        b = f.tobytes()
        if b == ant:
            dur[-1] += paso * 1000 / 60
        else:
            ms.append(q)
            dur.append(paso * 1000 / 60)
        ant = b
    acum, ds = 0.0, []                               # el GIF cuenta en centesimas: se reparte el redondeo
    for d in dur:
        a = round(acum / 10)
        acum += d
        ds.append((round(acum / 10) - a) * 10)
    ms[0].save(ruta, save_all=True, append_images=ms[1:], duration=ds, loop=0, optimize=False, disposal=1)


def foto(sal, nombre, caja=CAMPO):
    M.pinta()
    M.corre(2)
    M.foto().crop(caja).save(os.path.join(sal, nombre + ".png"))
    M.pinta(False)


def tranquilo(premios=False):
    """Sin bombas ni premios, y con la vida llena."""
    M.pon(0xE490, 0xF0)
    if not premios:
        M.pon(0xE4B0, 0, 2)
    M.pon(YO + VIDA, M.b(YO + 0x33), M.b(YO + 0x33))


def teclas(*tramos):
    """[(hasta que cuadro, teclas...)]"""
    def f(i):
        for t in tramos:
            if i < t[0]:
                M.tecla(*t[1:])
                return
        M.tecla()
    return f


# ---------------------------------------------------------------- pantallas
@escena
def pantallas(sal):
    M2 = J.m
    J.menu()
    foto(sal, "menu")
    J.pulsa("A", suelta=2)
    M2.hasta(0x4146, tope=2000)
    M2.hasta(0x418A, tope=2000)
    M2.corre(40)
    foto(sal, "menu_uno")
    J.titulo()
    foto(sal, "titulo")
    for n, pc, vidas in (("gana", 0x425E, 3), ("pierde", 0x4272, 3), ("fin_de_partida", 0x4272, 1)):
        J.calle(31 if n == "gana" else 8, 0, 33)
        M2.hasta(0x4E26)
        M2.vr[23] = 0
        M2.pon(0xE4FF, 0)
        M2.pon(0xE449, vidas)
        M2.z.pc = pc
        M2.hasta(0x45F5)
        M2.corre(60)
        foto(sal, n)
    J.calle(8, 0, 33)
    M2.vr[23] = 0
    M2.pon(0xE4FF, 0)
    M2.pon(0xE44A, 0xFF)
    M2.z.pc = 0x429B
    M2.hasta(0x418A)
    M2.corre(60)
    foto(sal, "continuar")
    J.menu()
    M2.pon(0xE448, 0xFF)
    M2.pon(0xE430, 0)
    M2.z.sp, M2.z.pc = 0xF27E, 0x7522
    M2.hasta(0x75CC)
    M2.corre(30)
    foto(sal, "pide_clave")
    J.menu()
    M2.pon(FICHA_YO + 2, 77, pieza(3, 1, 2, 1))
    M2.pon(0xE430, 0)
    M2.z.sp, M2.z.pc = 0xF27E, 0x74F5
    M2.hasta(0x4626)
    M2.corre(60)
    foto(sal, "clave")


@escena
def presenta(sal):
    J.m.corre(1)
    k = Juego()
    k.m.hasta(0x4225, tope=3000)
    k.m.corre(40)
    foto(sal, "presenta")


@escena
def suma_mal(sal):
    rom = bytearray(F.ROM)
    rom[0x14000] ^= 1                                # un bit cambiado en un dibujo
    k = Juego(rom=bytes(rom))
    k.m.hasta(0x4225, tope=3000)
    k.m.corre(40)
    foto(sal, "suma_mal")
    Juego()                                          # la ROM buena otra vez: solo hay una maquina por proceso


@escena
def taller(sal):
    J.menu()
    M.pon(0xE448, 0xFF)
    M.pon(0xE430, 0)
    M.z.sp, M.z.pc = 0xF27E, 0x4836
    M.hasta(0x4B72)
    M.corre(40)
    fs = []

    def pulsa(*t):
        M.tecla(*t)
        for i in range(30):
            if i == 5:
                M.tecla()
            M.pinta()
            M.corre(1)
            if i % 5 == 0:
                fs.append(M.foto().crop(CAMPO))
    pulsa()
    for k, n in enumerate(("piernas", "cuerpos", "armas", "opciones")):
        foto(sal, "taller_" + n)
        pulsa("abajo")
        pulsa()
        if k & 1:
            pulsa("abajo")
        pulsa("A")
        pulsa()
        pulsa()
    pulsa()
    guarda_gif(fs, os.path.join(sal, "taller.gif"), 5)


# ---------------------------------------------------------------- la calle
@escena
def calle(sal):
    J.calle(32)
    J.m.corre(40)
    graba(sal, "calle", 300, teclas((210, "arriba"), (300, "derecha")), 4)


@escena
def calle_todo(sal):
    """El fondo de cada combate, con su contrario recien salido."""
    for n in range(32):
        p = F.puerta(n)
        if p["tipo"] == F.TIENDA:
            continue
        J.combate(n)
        M.corre(60)
        foto(sal, "combate_%02d" % n)


# ---------------------------------------------------------------- combates
@escena
def combate(sal):
    J.combate(3, pieza(0, 1, 1, 0), 40)
    M.corre(100)
    graba(sal, "combate", 480, lambda i: (tranquilo(), teclas((20, "derecha"), (26, "A"), (40, "derecha"), (46, "derecha", "A"), (60, "derecha"), (90, "arriba", "derecha"), (96, "A"), (120,), (126, "A"), (150, "izquierda"),
          (170, "arriba"), (200, "derecha"), (206, "derecha", "A"), (240, "derecha"), (246, "A"), (290, "arriba"), (296, "A"), (330, "izquierda"), (340, "derecha"), (346, "A"), (380, "arriba", "derecha"), (420,), (426, "A"), (480, "derecha"))(i)), 4)


@escena
def dos_jugadores(sal):
    J.dos(pieza(1, 2, 3), 64, pieza(3, 3, 2), 64)
    M.corre(100)

    def f(i):
        t = [x for a, z, x in ((0, 40, "derecha"), (60, 90, "arriba"), (100, 106, "A"), (130, 160, "derecha"), (170, 176, "A"), (200, 206, "A"), (220, 240, "arriba")) if a <= i < z]
        M.tecla(*t)
        M.mando[1] = 0x3F
        for a, z, b in ((10, 50, 2), (30, 36, 4), (70, 130, 0), (90, 96, 4), (140, 170, 3), (180, 240, 0), (190, 196, 4)):
            if a <= i < z:
                M.mando[1] &= ~(1 << b) & 0xFF
        M.pon(0xE490, 0xF0)
    graba(sal, "dos_jugadores", 260, f, 4)
    M.mando[1] = 0x3F


@escena
def armas(sal):
    for a in range(4):
        J.dos(pieza(0, a, a), 0xC0, pieza(0, 0, 0), 0)
        M.corre(100)
        graba(sal, "arma_%d" % a, 260, lambda i: (tranquilo(), M.pon(RIVAL + VIDA, 100), teclas((6,), (12, "A"), (70,), (76, "A"), (84,), (90, "A"), (98,), (104, "A"), (112,), (118, "A"), (160,), (166, "arriba", "A"), (186,), (192, "arriba", "A"), (212,), (218, "arriba", "A"))(i)), 3)


@escena
def piernas(sal):
    for p in range(4):
        J.dos(pieza(p, 0, 0), 0, 0, 0)
        M.corre(100)
        graba(sal, "piernas_%d" % p, 300, lambda i: (tranquilo(), M.pon(RIVAL + 7, 0xE0), teclas((50, "derecha"), (90, "izquierda"), (100,), (150, "arriba"), (200,), (240, "abajo") if p == 2 else (240, "arriba", "derecha"), (300, "izquierda"))(i)), 3)


@escena
def cosas(sal):
    # una bomba
    J.dos(0, 0, 0, 0)
    M.corre(100)
    M.hasta(0x5522)
    M.pon(0xE490, 1, 0xFE)
    graba(sal, "bomba", 150, lambda i: M.pon(0xE4B0, 0, 2), 3)
    # un premio, y se coge
    J.dos(0, 0, 0, 0)
    M.corre(100)
    M.hasta(0x5522)
    M.pon(YO + VIDA, 40, 40)
    M.pon(0xE438, 0x37, 0x10)
    M.pon(0xE4B0, 1, 0)

    def f(i):
        M.pon(0xE490, 0xF0)
        x = next((M.b(OBJ + 32 * k + 7) for k in range(12) if M.b(OBJ + 32 * k) == 0x32), None)
        yo = M.b(YO + 7) + 6
        M.tecla(*([] if x is None or abs(x - yo) < 3 else ["derecha"] if x > yo else ["izquierda"]))
    graba(sal, "premio", 260, f, 3)
    # los ladrillos
    J.combate(4, 0, 0)
    M.corre(90)
    M.hasta(0x5522)

    def g(i):
        tranquilo()
        M.pon(RIVAL_TIPO, 0x3B)
        M.pon(RIVAL_TIPO + 0x1C, 200)
        if i == 0:
            b = [M.b(OBJ + 32 * k + 7) for k in range(12) if M.b(OBJ + 32 * k) == 0x3C]
            M.pon(YO + 5, 0x20)
            M.pon(YO + 7, b[0])
            M.pon(YO + 8, 0, 0)
            M.pon(YO + 1, M.b(YO + 1) & 0xFE)
    graba(sal, "ladrillos", 240, g, 4)
    # el disparo grande
    J.combate(12, 0, 0x40)
    M.corre(140)
    M.hasta(0x5522)
    M.pon(0xE488, F.puerta(12)["dir"] + 7 + 8 & 255, F.puerta(12)["dir"] + 7 + 8 >> 8)
    M.pon(RIVAL + 0x2C, 10, 0x60)
    M.pon(RIVAL + 0x3A, 2)
    graba(sal, "rayo", 200, lambda i: (tranquilo()), 3)
    # un robot que cae
    J.combate(9, pieza(1, 1, 1, 0), 0x60)
    M.corre(150)
    M.hasta(0x5522)
    M.pon(RIVAL + VIDA, 0)
    M.pon(RIVAL + 0x26, 0x29, 12)
    M.pon(RIVAL + 1, M.b(RIVAL + 1) | 4)
    graba(sal, "robot_cae", 330, lambda i: tranquilo(), 4)


@escena
def bichos(sal):
    for n, t, puerta in (("bola", 0x1A, 4), ("gusano", 0x19, 8)):
        J.combate(puerta, pieza(0, 1, 1, 0), 0x40)
        M.corre(60)
        M.hasta(0x5522)
        M.pon(RIVAL, *([0] * 64))
        M.pon(RIVAL, t)
        graba(sal, n, 300, lambda i: (tranquilo(), M.tecla(*(("A",) if i % 24 < 5 else ("arriba", "A") if i % 80 > 70 else ()))), 4)


@escena
def jefe(sal):
    J.combate(31, pieza(0, 3, 1, 0), 0xC0)
    M.corre(60)
    M.hasta(0x5522)
    M.pon(RIVAL, *([0] * 64))
    M.pon(RIVAL, 0x13)
    M.corre(20)
    graba(sal, "jefe", 620, lambda i: (tranquilo(), M.tecla(*(("A", "arriba") if i % 30 < 5 else ("arriba",) if i % 90 > 60 else ()))), 5)
    M.pinta()
    while not 0xD0 < M.b(0xE0E2) < 0xE8:
        tranquilo()
        M.corre(1)
    M.hasta(0x5522)
    M.pon(RIVAL + VIDA, 1)
    M.pon(RIVAL + 0x26, 0x29, 12)
    M.pon(RIVAL + 1, M.b(RIVAL + 1) | 4)
    graba(sal, "jefe_cae", 420, lambda i: (tranquilo(), M.pon(0xE4C4, 1) if M.b(0xE4C4) > 1 else None), 5)


def main(sal, que):
    os.makedirs(sal, exist_ok=True)
    for n in que or HECHO:
        HECHO[n](sal)
        print(n, flush=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
