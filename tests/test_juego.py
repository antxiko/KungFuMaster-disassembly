"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_los_tres_niveles_son_la_misma_escalera(self):
        for n, fase in ((1, 1), (2, 5), (3, 9)):
            p = J.Partida()
            p.empieza(n)
            self.assertEqual((p.b(0xE1AC), p.b(0xE1BA), p.faltan()), (n, fase, 8))

    def test_veintiocho_vasijas_y_de_dos_clases(self):
        p = J.Partida()
        p.empieza(2, 2)
        v = p.m.vram[0x1800:0x1B00]
        self.assertEqual((v.count(0x6D), v.count(0x75), p.b(0xE19D)), (14, 14, 7))

    def test_la_primera_fase_se_acaba_con_las_teclas(self):
        p = J.Partida()
        p.empieza(2, 1)
        for _ in range(140):
            p.juega()
            if p.fin:
                break
        self.assertEqual((p.fin, p.faltan(), p.b(0xE18D)), ("hecha", 0, 0))


if __name__ == "__main__":
    unittest.main()
