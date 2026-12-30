#!/usr/bin/env python3
"""Coloca el juego donde haga falta, sobre tools/maquina.py: el titulo, los menus, la calle y un combate cualquiera, poniendo en la memoria lo que
dice el listado (que puerta, que robot, cuanta vida)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import Maquina  # noqa: E402

YO, RIVAL, OBJETOS = 0xE000, 0xE0C0, 0xE000
VIDA, COMBUSTIBLE, NIVEL, TOPE = 0x30, 0x31, 0x32, 0x33
FICHA_YO, FICHA_RIVAL = 0xE3A0, 0xE3B0               # +2, la experiencia; +3, el montaje
BUCLE_CALLE, BUCLE_COMBATE = 0x4E26, 0x5522


def pieza(piernas=0, cuerpo=0, arma=0, opcion=0):
    return piernas | cuerpo << 2 | arma << 4 | opcion << 6


class Juego:
    def __init__(self, **k):
        self._hecho = {}
        self.m = Maquina(ciega=True, **k)

    def guardado(self, nombre, como):
        if nombre in self._hecho:
            self.m.carga(self._hecho[nombre])
        else:
            como()
            self._hecho[nombre] = self.m.guarda()
        return self

    def titulo(self):
        def f():
            self.m.hasta(0x424C)                     # el titulo, esperando un boton
            self.m.corre(20)
        return self.guardado("titulo", f)

    def pulsa(self, *t, dura=4, suelta=12):
        m = self.m
        m.tecla(*t)
        m.corre(dura)
        m.tecla()
        m.corre(suelta)

    def menu(self):
        """1 PLAYER / 2 PLAYERS."""
        def f():
            self.titulo()
            self.pulsa("A", suelta=2)
            self.m.hasta(0x418A)
            self.m.corre(20)
        return self.guardado("menu", f)

    def calle(self, puerta=32, montaje=0, exp=0):
        """La partida de un jugador, saliendo de esa puerta."""
        self.menu()
        m = self.m
        m.pon(0xE44E, puerta)
        m.pon(FICHA_YO + 2, exp, montaje)
        m.pon(0xE448, 0xFF)
        m.z.sp = 0xF27E
        m.z.pc = 0x4E1D
        m.hasta(BUCLE_CALLE)
        return self

    def combate(self, puerta, montaje=0, exp=0):
        """El combate de esa puerta, entrando por donde entra el juego al pisarla (0x4FF3)."""
        self.entra(puerta, montaje, exp)
        self.m.hasta(BUCLE_COMBATE)
        return self

    def entra(self, puerta, montaje=0, exp=0):
        self.calle(puerta, montaje, exp)
        self.m.z.sp = 0xF27C
        self.m.z.pc = 0x4FF3
        return self

    def dos(self, uno=0, exp1=0, otro=0, exp2=0):
        """BATTLE MODE, dos jugadores."""
        self.menu()
        m = self.m
        m.pon(FICHA_YO + 2, exp1, uno)
        m.pon(FICHA_RIVAL + 2, exp2, otro)
        m.pon(0xE448, 0)
        m.pon(0xE44D, 0)
        m.z.sp = 0xF27E
        m.z.pc = 0x40DB
        m.hasta(BUCLE_COMBATE)
        return self


LETRAS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"


def _azar(st):
    """0x7767, con la semilla (0xE438) en st. Lo que hay en 0xE43A se suma, pero es siempre cero."""
    x = st[0] * 5 & 0xFFFF
    e, d = x >> 8, x & 0xFF
    x = (x + (d << 8 | e)) & 0xFFFF
    st[0] = x
    return x >> 8


def clave(exp, montaje, llave=1):
    """Las ocho letras que da el juego (0x767E) para esa experiencia y ese montaje; con otra llave, otras ocho."""
    st = [llave]
    v = [llave] + [(b + _azar(st)) & 0xFF for b in (exp, montaje, (llave + exp + montaje) & 0xFF)]
    return "".join(LETRAS[b & 31] + LETRAS[b >> 3] for b in v)
