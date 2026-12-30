"""Lo que dicen los listados y los formatos, comprobado contra la ROM. Sin numpy ni PIL ni emulador."""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402

ASM = {}
for _b in range(8):
    with open(os.path.join(RAIZ, "src", "girlyblock_b%d.asm" % _b), encoding="utf-8") as _f:
        ASM[_b] = _f.read()


def instrucciones(b):
    return re.findall(r"(?m)^\t(?!def|org)([^;]+);([0-9a-f]{4})(.*)$", ASM[b])


class LosListados(unittest.TestCase):
    def test_los_bytes_de_datos_son_los_de_la_rom(self):
        for b, t in ASM.items():
            n = 0
            for tipo, vals, a in re.findall(r"(?m)^\tdef([bw]) ([^;]+?)\s*; ([0-9a-f]{4})", t):
                x = b"".join(int(v[:-1], 16).to_bytes(1 if tipo == "b" else 2, "little") for v in vals.split(","))
                self.assertEqual(x, F.B(b, int(a, 16), len(x)), (b, a))
                n += len(x)
            self.assertGreater(n, 3000 if b == 0 else 14000 if b == 1 else 16383)

    def test_solo_dos_bancos_llevan_programa(self):
        self.assertEqual([b for b in ASM if instrucciones(b)], [0, 1])

    def test_al_menos_el_40_por_ciento_en_cada_listado(self):
        for b in (0, 1):
            i = instrucciones(b)
            self.assertGreaterEqual(sum(";" in x[2] for x in i) / len(i), 0.40, b)

    def test_ninguna_rutina_sin_nombre(self):
        for b in ASM:
            self.assertNotRegex(ASM[b], r"(?m)^L_[0-9A-F]{4}:", b)

    def test_lo_que_nadie_llama(self):
        todo = ASM[0] + ASM[1]
        for n in ("marca_puerta", "busca_tiro_mio", "da_a_un_tiro_suyo", "de_la_vram"):
            self.assertRegex(todo, r"(?m)^%s:" % n)
            self.assertNotRegex(todo, r"(?m)^\t(?:jp|jr|call|djnz) (?:\w+,)?%s\b" % n, n)

    def test_el_cuerpo_solo_se_lee_para_elegir_el_dibujo(self):
        usos = [a for t, a, _ in instrucciones(0) if "(ix+037h)" in t and t.split(",")[0].startswith("ld ") and not t.startswith("ld (")]
        self.assertEqual(usos, ["5a37"])


class LaROM(unittest.TestCase):
    def test_las_sumas_de_los_bancos(self):
        for b in range(8):
            self.assertEqual(sum(F.ROM[b * 0x4000:(b + 1) * 0x4000]) & 255, F.B(0, 0x4686 + b)[0], b)

    def test_nadie_firma(self):
        for n in (b"COMPILE", b"TELENET", b"Compile", b"Telenet", b"1988", b"BOTHTEC"):
            self.assertNotIn(n, F.ROM)
        self.assertEqual(F.textos(0x4736, 0x474C), [(11, 7, "THE LINKS PRESENTS")])

    def test_que_toca_y_que_no(self):
        pedidos = set()
        i = instrucciones(0)
        for k, (t, _, _) in enumerate(i):
            if re.search(r"(call|jp) (\w+,)?toca\b", t):
                for q in range(1, 4):
                    m = re.match(r"ld a,0([0-9a-f]{2})h", i[k - q][0])
                    if m:
                        pedidos.add(int(m.group(1), 16))
                        break
        pedidos |= {0x06, 0x1D}                          # 0x5692 y 0x5696, con un salto por medio
        self.assertEqual(sorted(set(range(1, 0x1F)) - pedidos), [0x05, 0x09, 0x0B, 0x10, 0x13, 0x14, 0x17, 0x18, 0x19, 0x1B, 0x1C, 0x1E])


class ElMapa(unittest.TestCase):
    def test_las_puertas(self):
        t = [F.puerta(n)["tipo"] for n in range(32)]
        self.assertEqual((t.count(F.COMBATE), t.count(F.TIENDA), t.count(F.CASTILLO)), (25, 6, 1))

    def test_las_listas_de_enemigos_encajan_byte_a_byte(self):
        for n in range(32):
            p = F.puerta(n)
            if p["enemigos"]:
                self.assertEqual(p["fin"], F.puerta(n + 1)["dir"], n)

    def test_cada_puerta_esta_en_el_mapa(self):
        for n in range(32):
            self.assertIsNotNone(F.donde_esta(n), n)

    def test_la_bola_y_el_gusano_no_cuentan(self):
        e = [x["clase"] for n in range(32) for x in F.puerta(n)["enemigos"]]
        self.assertEqual({c: e.count(c) for c in sorted(set(e))}, CLASES)


CLASES = {1: 59, 2: 22, 3: 8, 4: 22, 5: 28, 6: 1}


if __name__ == "__main__":
    unittest.main()
