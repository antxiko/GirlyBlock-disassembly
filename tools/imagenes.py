#!/usr/bin/env python3
"""Las imagenes que se dibujan leyendo la ROM, sin ejecutarla: el mapa, los robots y lo que no se usa. Uso: imagenes.py <carpeta>"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402


def de_colores(filas, pal):
    im = Image.new("RGB", (len(filas[0]), len(filas)))
    im.putdata([pal[v] for f in filas for v in f])
    return im


def mapa():
    return de_colores(F.lamina_del_mundo(), F.rgb(F.paleta(0xBAA0)))


COLOR = {F.COMBATE: (220, 40, 40), F.TIENDA: (30, 110, 230), F.CASTILLO: (150, 40, 190)}


def mapa_con_numeros(k):
    """k veces mas grande, con el numero de cada puerta: rojo, combate; azul, garaje; morado, el jefe."""
    im = mapa()
    im = im.resize((im.width * k, im.height * k), Image.Resampling.NEAREST)
    d = ImageDraw.Draw(im)
    r = 9 * k if k > 1 else 9
    fu = ImageFont.load_default(size=11 * k)
    for n in range(32):
        f, c = F.donde_esta(n)
        x, y = (c * 8 + 28) * k, (f * 8 + 8) * k
        d.ellipse((x - r, y - r, x + r, y + r), fill=COLOR[F.puerta(n)["tipo"]], outline="white", width=max(1, k))
        d.text((x, y), str(n), fill="white", font=fu, anchor="mm")
    return im


ROBOT = F.rgb(F.paleta(0xBC90, 8))


def pon_sprite(im, x, y, dir_, pal, c1=1, c2=2):
    """Un 16x16 de dos planos; donde coinciden, se suman los colores."""
    a, b = F.B(7, dir_, 32), F.B(7, dir_ + 32, 32)
    for f in range(16):
        for k in range(16):
            i, m = f + 16 * (k >> 3), 0x80 >> (k & 7)
            v = (c1 if a[i] & m else 0) | (c2 if b[i] & m else 0)
            if v:
                im.putpixel((x + k, y + f), pal[v])


def robot(piernas, cuerpo, arma, dib=1, paso=1):
    im = Image.new("RGB", (32, 32), (24, 24, 40))
    a = 0x8000 + 1024 * cuerpo + 256 * arma + 128 * dib
    b = 0x9000 + 384 * piernas + 128 * paso
    for k in range(2):
        pon_sprite(im, 16 * k, 0, a + 64 * k, ROBOT)
        pon_sprite(im, 16 * k, 16, b + 64 * k, ROBOT)
    return im


def robots():
    """Los 64: en cada fila, un cuerpo con unas piernas; en cada columna, un arma con cada cuerpo."""
    im = Image.new("RGB", (16 * 36 + 4, 4 * 36 + 4), (24, 24, 40))
    for p in range(4):
        for c in range(4):
            for a in range(4):
                im.paste(robot(p, c, a, paso=0 if p == 3 else 1), (4 + 36 * (4 * c + a), 4 + 36 * p))
    return im.resize((im.width * 2, im.height * 2), Image.Resampling.NEAREST)


SIN_USAR = (0x9900, 0x99C0, 0x9A00, 0x9A40, 0x9A80, 0x9D00, 0x9D40)


def sin_usar():
    im = Image.new("RGB", (20 * len(SIN_USAR) + 4, 24), (24, 24, 40))
    for i, a in enumerate(SIN_USAR):
        pon_sprite(im, 4 + 20 * i, 4, a, ROBOT)
    return im.resize((im.width * 4, im.height * 4), Image.Resampling.NEAREST)


def pieza_sola(que, n):
    """La foto del taller: 32x16."""
    b = 0xB000 + 0x400 * que + 256 * n
    fs = [[v for k in range(4) for v in F.casilla(6, b + 128 * f + 32 * k)[y]] for f in range(2) for y in range(8)]
    im = de_colores(fs, F.rgb(F.paleta(0xBA60)))
    return im.resize((64, 32), Image.Resampling.NEAREST)


def logotipo():
    im = de_colores(F.pantalla(0xB900, 10), F.rgb(F.paleta(0xBA20)))
    return im.crop(im.getbbox())


def main(sal):
    os.makedirs(sal, exist_ok=True)
    g = lambda im, n: im.save(os.path.join(sal, n + ".png"))  # noqa: E731
    g(mapa_con_numeros(2), "mapa")
    g(mapa_con_numeros(1), "mapa_peq")
    g(robots(), "robots")
    g(sin_usar(), "sin_usar")
    g(logotipo(), "logotipo")
    for q, t in enumerate(("piernas", "cuerpo", "arma", "opcion")):
        for n in range(4):
            g(pieza_sola(q, n), "pieza_%s_%d" % (t, n))


if __name__ == "__main__":
    main(sys.argv[1])
