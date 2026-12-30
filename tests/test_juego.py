"""Lo que hace el juego en marcha, en tools/maquina.c. Hacen falta numpy, PIL y las ROM de un MSX2 (MSX2_ROMS); sin ellas, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
from jugador import COMBUSTIBLE, FICHA_YO, NIVEL, RIVAL, TOPE, VIDA, YO, Juego, clave, pieza  # noqa: E402

J = Juego()
M = J.m
BUCLE = 0x5522
OBJ8 = 0xE180 + 32 * 8


def bytes_de(filas):
    return b"".join(bytes(a << 4 | b for a, b in zip(f[::2], f[1::2])) for f in filas)


def numeros(montaje, exp=0):
    J.combate(0, montaje, exp)
    M.corre(5)
    return M.b(YO + TOPE), M.w(YO + 0x0E), 65536 - M.w(YO + 0x28)


class LosDibujos(unittest.TestCase):
    def test_el_mapa_es_el_que_pinta_el_juego(self):
        total = 0
        for n in (0, 3, 8, 14, 20, 26, 32):
            J.calle(n)
            f = F.puerta(n)["fila"]
            lam = [fila for k in range(32) if 0 <= f + k < F.FILAS_MUNDO for fila in F.lamina_del_mundo(f + k, f + k + 1)]
            ini = 8 * max(0, -f)
            v = bytes(M.vram[128 * ini:128 * (ini + len(lam))])
            self.assertEqual(v, bytes_de(lam), n)
            total += len(lam) // 8 * 32
        self.assertEqual(total, 6912)

    def test_los_fondos_de_los_25_combates(self):
        k = 0
        for n in range(31):
            p = F.puerta(n)
            if p["tipo"] != F.COMBATE:
                continue
            J.combate(n)
            self.assertEqual(bytes(M.vram[32 * 128:160 * 128]), bytes_de(F.pantalla(0x9B00 + 1024 * p["fondo"], 16)), n)
            k += 1
        self.assertEqual(k, 25)


class ElRobot(unittest.TestCase):
    def test_el_cuerpo_no_cambia_nada(self):
        self.assertEqual({numeros(pieza(0, c, 0, 1)) for c in range(4)}, {(100, 240, 1000)})

    def test_las_piernas(self):
        self.assertEqual([numeros(pieza(p, 0, 0, 1))[1] for p in range(4)], [240, 300, 150, 180])

    def test_las_opciones_y_los_niveles(self):
        self.assertEqual([numeros(pieza(0, 0, 0, o)) for o in range(4)], [(120, 240, 1000), (100, 240, 1000), (100, 240, 1256), (100, 240, 1000)])
        self.assertEqual([numeros(pieza(0, 0, 0, 1), 32 * n) for n in range(8)], [(100 + 16 * n, 240 + 32 * n, 1000 + 8 * n) for n in range(8)])

    def golpe(self, opcion, vida):
        J.combate(0, pieza(0, 0, 0, opcion))
        M.corre(5)
        M.hasta(BUCLE)
        M.pon(YO + VIDA, vida)
        M.pon(YO + 0x26, 0x2D, 12)
        M.pon(YO + 1, M.b(YO + 1) | 4)
        M.corre(2)
        return M.b(YO), M.b(YO + VIDA)

    def test_el_escudo_y_el_ultimo_golpe(self):
        self.assertEqual([self.golpe(o, 100)[1] for o in range(4)], [88, 88, 88, 94])
        self.assertEqual(self.golpe(1, 5), (0x24, 0))                    # sin vida, y sigue
        self.assertEqual(self.golpe(1, 0)[0], 0x23)                      # el siguiente es el que lo tira

    def test_cada_salto_y_cada_disparo_gastan_uno(self):
        for tecla in ("arriba", "A"):
            J.dos()
            M.corre(100)
            a = M.b(YO + COMBUSTIBLE)
            J.pulsa(tecla, dura=4, suelta=20)
            self.assertEqual(M.b(YO + COMBUSTIBLE), a - 1, tecla)

    def test_el_boton_gasta_aunque_no_salga_el_tiro(self):
        J.dos(pieza(0, 0, 1))
        M.corre(100)
        a = M.b(YO + COMBUSTIBLE)
        J.pulsa("A", dura=4, suelta=6)
        J.pulsa("A", dura=4, suelta=6)
        self.assertEqual(M.b(YO + COMBUSTIBLE), a - 2)
        self.assertEqual(sum(M.b(0xE040 + 32 * k) == 0x29 for k in range(4)), 1)

    def test_lo_que_quita_cada_arma(self):
        quita = []
        for a in range(4):
            J.dos(pieza(0, 0, a), 0, pieza(0, 0, 0, 1), 0)
            M.corre(100)
            v = M.b(RIVAL + VIDA)
            M.pon(YO + 7, 0x98)
            J.pulsa("A", dura=4, suelta=0)
            for _ in range(150):
                M.pon(0xE490, 0xF0)
                M.corre(1)
                if M.b(RIVAL + VIDA) != v:
                    break
            quita.append(v - M.b(RIVAL + VIDA))
        self.assertEqual(quita, [16, 12, 8, 12])

    def test_el_rayo_quita_100(self):
        J.combate(12, pieza(0, 0, 0, 0), 0x40)
        M.corre(140)
        M.hasta(BUCLE)
        lista = F.puerta(12)["dir"] + 7 + 8
        M.pon(0xE488, lista & 255, lista >> 8)
        M.pon(RIVAL + 0x2C, 2, 0x60)
        v = M.b(YO + VIDA)
        for _ in range(200):
            M.pon(0xE490, 0xF0)
            M.pon(YO + 5, 0x78, 0, 0x20)
            M.corre(1)
            if M.b(YO + VIDA) != v:
                break
        self.assertEqual(v - M.b(YO + VIDA), 100)

    def test_nueve_vidas_como_mucho(self):
        J.combate(0, 0, 255)
        M.corre(5)
        M.hasta(BUCLE)
        M.pon(0xE449, 9)
        M.pon(YO + 0x26, 0x32)
        M.pon(YO + 1, M.b(YO + 1) | 4)
        M.corre(2)
        self.assertEqual((M.b(YO + NIVEL), M.b(0xE449)), (224, 9))

    def test_la_experiencia_255_mas_uno(self):
        J.combate(0, 0, 255)
        M.corre(5)
        M.hasta(BUCLE)
        M.pon(YO + 0x26, 0x32)
        M.pon(YO + 1, M.b(YO + 1) | 4)
        M.corre(2)
        self.assertEqual((M.b(YO + NIVEL), M.b(0xE449)), (224, 4))


class LasBombas(unittest.TestCase):
    def pedazo(self, tipo):
        J.combate(0) if tipo == 0x27 else J.dos()
        M.corre(200)
        M.hasta(BUCLE)
        q = YO if tipo == 0x24 else RIVAL
        self.assertEqual(M.b(q), tipo)
        a = M.b(q + VIDA)
        f = bytearray(32)
        f[0], f[5], f[7], f[16], f[17], f[18] = 0x31, M.b(q + 5) + 8, M.b(q + 7) + 4, 12, 12, 1
        M.pon(OBJ8, *f)
        M.corre(3)
        return a - M.b(q + VIDA)

    def test_a_la_maquina_no_le_hacen_nada(self):
        self.assertEqual([self.pedazo(t) for t in (0x24, 0x26, 0x27)], [12, 12, 0])


class LosGrandes(unittest.TestCase):
    def test_el_gusano_se_va_y_la_bola_se_cansa(self):
        for tipo, puerta, a, z in ((0x19, 8, 880, 920), (0x1A, 4, 4090, 4130)):
            J.combate(puerta)
            M.corre(5)
            M.hasta(BUCLE)
            quedan, lista, c = M.b(0xE4C4), M.w(0xE488), M.cuadro
            M.pon(RIVAL, *([0] * 64))
            M.pon(RIVAL, tipo)
            while M.w(0xE488) == lista and M.cuadro - c < 6000:
                M.hasta(BUCLE)
                M.pon(YO + VIDA, 100)
                M.pon(YO + 4, 0, 0x18, 0, 0x20, 0, 0, 0, 0)
                M.corre(1)
            self.assertTrue(a < M.cuadro - c < z, M.cuadro - c)
            self.assertEqual((M.b(0xE4C4), M.w(0xE488)), (quedan, lista + 4))

    def test_el_jefe_aguanta_128(self):
        J.combate(31)
        M.corre(5)
        M.hasta(BUCLE)
        M.pon(RIVAL, *([0] * 64))
        M.pon(RIVAL, 0x13)
        M.corre(3)
        n, v = 0, 255
        while M.b(RIVAL) == 0x33 and n < 300:
            M.hasta(BUCLE)
            M.pon(YO + VIDA, 100)
            M.pon(0xE490, 0xF0)
            M.pon(RIVAL + 1, M.b(RIVAL + 1) | 4)
            M.hasta(BUCLE + 6)                           # todas las fichas, una vez
            n += M.b(RIVAL + VIDA) != v or M.b(RIVAL) != 0x33
            v = M.b(RIVAL + VIDA)
        self.assertEqual(n, 128)


class LosPuntosYLaClave(unittest.TestCase):
    def test_los_puntos_salen_de_una_cuenta(self):
        J.combate(0)
        for puerta, exp, puntos in ((31, 0, 63488), (31, 1, 65528), (31, 32, 65280), (31, 255, 63496), (3, 0, 6144), (3, 1, 8184)):
            M.pon(0xE44D, 0, puerta)
            M.pon(FICHA_YO + 2, exp)
            M.llama(0x4338)
            self.assertEqual(M.w(FICHA_YO), puntos)

    def test_las_claves(self):
        J.combate(0)
        for exp in (0, 32, 77, 224, 255):
            for mont in (0x10, 0x40, 0x43, 0xB1, 0x99):
                for llave in (1, 200):
                    c = clave(exp, mont, llave)
                    M.pon(0xE3D0, *c.encode())
                    M.pon(0xE430, 0)
                    M.pon(FICHA_YO + 2, 1, 1)
                    M.llama(0x76BE)
                    self.assertEqual((M.b(FICHA_YO + 2), M.b(FICHA_YO + 3), M.z.f & 1), (exp, mont, 0), c)

    def test_una_clave_mala(self):
        J.combate(0)
        M.pon(0xE3D0, *b"GIRLYBLO")
        M.llama(0x76BE)
        self.assertEqual(M.z.f & 1, 1)


if __name__ == "__main__":
    unittest.main()
