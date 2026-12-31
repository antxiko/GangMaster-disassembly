"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "gangmaster.rom"), "rb") as _f:
    ROM = _f.read()
LS, FIN = B.lineas(B.leido())
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "1ce1ebbb0f62224aa776c4523e2ef708154e7b52")
        self.assertEqual((ROM[:4], ROM[8] | ROM[9] << 8), (b"AB\0\0", 0x8012))

    def test_294_lineas(self):
        self.assertEqual((len(LS), LS[0][0], FIN), (294, 0x8013, 0xB1CD))

    def test_el_texto_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "gangmaster.bas"))
        self.assertEqual((len(t), t), (12732, B.leido()[:len(t)]))

    def test_todas_las_lineas_explicadas(self):
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_ni_un_byte_sin_explicar(self):
        a = 0x8000
        for x, y in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", lee("src", "gangmaster.notes"), re.M):
            self.assertEqual(int(x, 16), a)
            a = int(y, 16)
        self.assertEqual(a, 0xC000)

    def test_sin_codigo_maquina(self):
        self.assertFalse([n for n, t in TEXTO.items() if re.search(r"USR|BLOAD|POKE &|CALL", t)])

    def test_la_firma(self):
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x3F90:0x3F99]), (0xBF90, b"ASCII-MSX"))

    def test_los_dibujos_van_seguidos(self):
        """Cada guion acaba en 255 y las lineas que los usan apuntan a su principio."""
        largo = {200: 5, 201: 5, 202: 3, 203: 4, 204: 1, 205: 2, 206: 5}
        w = sorted({int(x, 16) for t in TEXTO.values() for x in re.findall(r"W=&H(B[0-9A-F]{3})", t)} - {0xB70D, 0xBAFC})
        self.assertEqual(len(w), 16)
        for a in w:
            b = a
            while ROM[b - 0x8000] != 255:
                b += 1 + largo.get(ROM[b - 0x8000], 1)
            self.assertIn(b + 1, w + [0xBAFC, 0xBF89])

    def test_el_trozo_de_otro_juego(self):
        self.assertEqual(ROM[0x3344:0x3360], b" 333366637333333333333773333"[:28])
        self.assertIn(b"5,450,228,87,20,167", ROM[0x3340:0x3700])

    def test_la_letra_o(self):
        self.assertIn("IFST=O", TEXTO[4380])
        self.assertIn("I=O", TEXTO[7020])


if __name__ == "__main__":
    unittest.main()
