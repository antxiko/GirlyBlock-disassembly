#!/usr/bin/env python3
"""Las musicas y los efectos, tocados por el propio cartucho: se enciende la maquina, se pide el sonido con la rutina del juego (0x7D41) y se
apunta lo que la interrupcion escribe en el PSG. tools/fmsynth.c lo sintetiza. El juego no usa ningun otro chip.

Uso: sonidos.py <carpeta>
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from jugador import Juego  # noqa: E402
from maquina import CUADRO, GCC  # noqa: E402

SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = (0.9, 0.90)
MUSICAS = (1, 2, 3, 4, 5, 6, 7, 8, 9, 0x1D, 0x1E)
FICHAS, LARGO, VOCES = 0xEC10, 0x26, 6


def prepara():
    """La maquina en el titulo, con el sonido apagado."""
    j = Juego()
    j.titulo()
    m = j.m
    m.llama(0x7D2C)
    m.corre(4)
    return m


def estado(m):
    """Por donde va cada voz: volumen, transporte, partitura, tiempos de la nota, la nota y las vueltas. Cuando se repite, la musica ha dado la vuelta.
    La fraccion del tempo se queda fuera: no vuelve a coincidir hasta mucho mas tarde y no cambia mas que un cuadro."""
    f = m.trozo(FICHAS, LARGO * VOCES)
    return bytes(f[LARGO * i + k] if f[LARGO * i] else 0 for i in range(VOCES) for k in (0, 1, 4, 7, 8, 10, 11, 12, 16, 17))


def toca(m, base, n, tope):
    """[(ciclo, registro, valor)], cuadros, y la vuelta: (cuadro al que vuelve, cuadro)."""
    m.carga(base)
    m.sonidos()
    ini = m.reloj
    m.llama(0x7D41, a=n)
    m.z.sp = 0xF27C
    m.pon(0xF290, 0x18, 0xFE)                        # un `jr $`: solo trabaja la interrupcion
    m.z.pc, m.z.iff = 0xF290, 1
    ev, k, visto, ant = m.sonidos(), 0, {}, None
    while k < tope:
        m.corre(1)
        k += 1
        ev += m.sonidos()
        e = estado(m)
        if not any(m.b(FICHAS + LARGO * i) for i in range(VOCES)):
            return ev_desde(ev, ini), k, None
        if n in MUSICAS and e != ant:                    # hay cuadros en los que ninguna voz avanza
            ant = e
            if e in visto:
                return ev_desde(ev, ini), k, (visto[e], k)
            visto[e] = k
    return ev_desde(ev, ini), k, None


def ev_desde(ev, ini):
    return [(max(c - ini, 0), r, v) for c, r, v in ev]


def sintetiza(ev, cuadros):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = os.path.join(RAIZ, "work", "fm_ev.bin"), os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    return np.fromfile(sal, dtype=np.int16).astype(float)


def mp3(x, ruta):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x)) if len(x) else 0
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(96), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta), pico


def main(carpeta):
    os.makedirs(carpeta, exist_ok=True)
    m = prepara()
    base = m.guarda()
    for n in range(1, 0x1F):
        tope = 60 * 240 if n in MUSICAS else 60 * 6
        ev, k, vuelta = toca(m, base, n, tope)
        nom = "%s_%02X.mp3" % ("musica" if n in MUSICAS else "efecto", n)
        b, pico = mp3(sintetiza(ev, k + 30), os.path.join(carpeta, nom))
        print("%s: %.1f s, %s, volumenes %d, pico %d, %d bytes" % (nom, k / 59.92, "vuelve al cuadro %d" % vuelta[0] if vuelta else "se acaba" if k < tope else "cortado",
              sum(1 for _, r, v in ev if r in (8, 9, 10) and v), pico, b), flush=True)


if __name__ == "__main__":
    main(sys.argv[1])
