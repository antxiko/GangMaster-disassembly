#!/usr/bin/env python3
"""Jugar la aventura entera, solo con el teclado. El piloto sabe la respuesta: la lee de la variable Q$ del BASIC.

    p = Partida()          se queda en la primera viñeta
    p.sigue(hasta)         juega hasta que se cumpla `hasta(linea)`; pone las fichas, abre lo que haya que abrir y pasa los letreros
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

# donde va la ficha I del intento HH en cada prueba: las DEFFN del programa, por la linea del intento
SITIOS = {340: lambda h, i: (i * 40 + 24, h * 16 + 64), 560: lambda h, i: (i * 24 + 40, h * 16 + 40), 780: lambda h, i: (i * 24 + 40, h * 16 + 40),
          920: lambda h, i: (h * 16 + 40, i * 16 + 96), 1180: lambda h, i: (i * 16 + (88 if h == 5 else 0), h * 16 + 104 - (64 if h == 5 else 0)),
          1500: lambda h, i: (16 + (16 if i % 2 == 0 else 0) + (40 if h % 2 == 0 else 0), 120 + (16 if i > 2 else 0) + (32 if h > 2 else 0)),
          2600: lambda h, i: (i * 16 - 8 + (96 if h > 3 else 0), h * 16 + 120 - (48 if h > 3 else 0)), 2860: lambda h, i: (i * 16 + 8, h * 16 + 32),
          3220: lambda h, i: (i * 24 - 8 - (88 if i > 4 else 0), 104 + (40 if i > 4 else 0))}
VINETAS = ((260, 340), (520, 560), (730, 780), (850, 920), (1090, 1180), (1420, 1500), (1680, 1180), (2020, 1180), (2490, 2600), (2680, 2860), (3050, 3220))  # linea en que empieza, y su prueba
TECLA = {(0, -1): ("arriba",), (1, -1): ("arriba", "derecha"), (1, 0): ("derecha",), (1, 1): ("derecha", "abajo"), (0, 1): ("abajo",), (-1, 1): ("abajo", "izquierda"),
         (-1, 0): ("izquierda",), (-1, -1): ("izquierda", "arriba")}


class Partida:
    def __init__(self, m=None, antes=0):
        m = self.m = m or Maquina()
        self.mira, self.cuando = lambda: None, lambda n: None
        self.donde, self.prueba, self.jugadas = 0, None, 0
        m.enciende()
        self.espera(lambda n: n == 5390 or n == 5380, 40000)
        self.anda(60 + antes)
        m.pulsa("espacio")
        self.espera(lambda n: 70 <= n <= 174 or 4310 <= n < 4360 or 4480 <= n < 4590)
        m.pulsa()

    def anda(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            self.mira()

    def espera(self, f, tope=20000):
        for _ in range(tope):
            if f(self.m.linea()):
                return
            self.anda(1)
        raise AssertionError("esperando, en la linea %d" % self.m.linea())

    def dispara(self):
        self.m.pulsa("espacio")
        self.espera(lambda n: n == 6800, 300)
        self.m.pulsa()
        self.espera(lambda n: n != 6800, 300)

    def lleva(self, x, y, margen=3):
        """La mano, a ese punto. Al dejar apretado va cada vez mas deprisa: cerca, un toque cada vez."""
        m = self.m
        while True:
            self.espera(lambda n: 6630 <= n <= 6700)
            dx, dy = x - m.valor("X"), y - m.valor("Y")
            if abs(dx) < margen and abs(dy) < margen:
                m.pulsa()
                self.anda(4)
                if abs(x - m.valor("X")) < margen and abs(y - m.valor("Y")) < margen:
                    return
                continue
            hs = self.valor("HS", 1)
            d = tuple(0 if abs(e) < margen else 1 if e > 0 else -1 for e in (dx, dy))
            cerca = min(abs(e) for e in (dx, dy) if abs(e) >= margen)
            m.pulsa(*(TECLA[d] if hs <= max(1, cerca) else ()))
            self.anda(1)

    def coloca(self, respuesta):
        """Un intento: las fichas de `respuesta`, una por una, y Ok."""
        m, h = self.m, int(self.m.valor("HH"))
        for i, c in enumerate(respuesta):
            k = c - 0x31
            self.lleva(200 + k // 4 * 32, (k % 4 + 8) * 16)
            self.dispara()
            self.espera(lambda n: 3820 <= n <= 3820 or 6630 <= n <= 6700, 600)
            self.lleva(*SITIOS[self.prueba](h, i + 1))
            self.dispara()
            self.anda(10)
        self.lleva(224, 92)
        self.dispara()

    def sigue(self, hasta=lambda n: False, respuesta=None):
        """Juega. `respuesta(p)` da las fichas de cada intento; si no, las buenas."""
        m = self.m
        while True:
            n = m.linea()
            if hasta(n):
                return n
            self.cuando(n)
            for a, b in VINETAS:
                if a <= n < 3400 and not (1120 <= n < 1350 and self.donde >= 1680):      # las lineas 1120 a 1340 son de tres pruebas
                    self.donde, self.prueba = a, b
            if n == 4400 or n == 3460:
                if n == 3460:
                    return n
                self.anda(30)
                m.pulsa("espacio")
                self.espera(lambda q: q != 4400)
                m.pulsa()
            elif 6630 <= n <= 6700:
                if m.valor("HA") == 1 and self.puertas():
                    dn = int(m.valor("DN"))
                    x, y = self.puertas()(dn - 1)
                    self.lleva(x, y)
                    self.dispara()
                else:
                    self.jugadas += 1
                    self.coloca(respuesta(self) if respuesta else m.valor("Q$"))
            else:
                self.anda(1)

    def valor(self, n, si_no):
        try:
            return self.m.valor(n)
        except KeyError:
            return si_no

    def puertas(self):
        """Si toca elegir puerta, armario, caja o llave: donde esta cada una."""
        h = self.valor("HH", 0)
        if self.donde >= 1090 and (h > 5 and self.prueba == 1180 or h == 5 and self.prueba == 1500):
            return {1090: lambda i: (i * 40 + 32, 80), 1420: lambda i: (36 + 40 * (i % 2), 52 + 40 * (i > 1)), 1680: lambda i: (i * 32 + 35, 64), 2020: lambda i: (i * 32 + 42, 92)}[self.donde]
        return None
