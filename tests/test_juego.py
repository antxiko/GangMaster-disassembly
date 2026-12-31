"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_la_aventura_entera(self):
        p = J.Partida()
        p.sigue(lambda q: 3420 <= q < 3440)
        self.assertEqual(p.jugadas, 11)
        self.assertTrue(p.m.valor("A$").startswith(b"CONGRATULATIONS!"))


if __name__ == "__main__":
    unittest.main()
