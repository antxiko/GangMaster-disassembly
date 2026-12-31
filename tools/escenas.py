#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada: la aventura entera, jugada en el cartucho solo con las teclas por un piloto que sabe
la respuesta. Los sprites salen de la ROM.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def dibujos():
    w = Image.new("RGB", (11 * 40 + 8, 2 * 40 + 8), (24, 24, 32))
    for i in range(22):
        a = 0x3AFC + 32 * i
        im = Image.new("RGB", (16, 16))
        for y in range(16):
            for x in range(16):
                if ROM[a + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                    im.putpixel((x, y), (255, 255, 255))
        w.paste(im.resize((32, 32), Image.NEAREST), (8 + 40 * (i % 11), 8 + 40 * (i // 11)))
    w.resize((w.width * 2, w.height * 2), Image.NEAREST).save(os.path.join(CAR, "sprites.png"))


def portada():
    m = Maquina()
    m.enciende()
    m.espera(5210, 4480, 4570, tope=3000)
    c = Cinta(m)
    m.sonidos()
    a, s0 = m.reloj, m.cuadro
    while m.linea() != 5320:
        m.cuadros(1)
        c()
    o = onda(m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, "portada.mp3"))
    print("portada %.1f s" % ((m.cuadro - s0) / 60))
    for _ in range(300):
        m.cuadros(1)
        c()
    gif(c.t, "portada_anima", pausa=1500)
    png(m, "portada")


def aventura():
    """De la portada al final. Una imagen en cada parada y otra de cada prueba resuelta."""
    p = J.Partida()
    m = p.m
    n, visto, hechas = [0], [None], []
    ini = m.cuadro
    son = {}

    def cuando(q):
        if q == 4400 and visto[0] != 4400:
            n[0] += 1
            m.cuadros(2)
            png(m, "vineta_%02d" % n[0])
        elif 6630 <= q <= 6700 and p.valor("HA", 0) == 1:
            if p.puertas():
                if visto[0] != "puerta":
                    n[0] += 1
                    png(m, "vineta_%02d" % n[0])
                visto[0] = "puerta"
                return
        elif q == 4120 or q == 4110:
            if visto[0] != "prueba":
                pass
        visto[0] = q if q == 4400 or 6630 <= q <= 6700 else None
    p.cuando = cuando
    coloca = p.coloca

    def con_foto(r):
        k = len(hechas) + 1
        hechas.append(bytes(r).decode())
        if k == 2:
            p.mira = Cinta(m)
        coloca(r)
        png(m, "prueba_%02d" % k)
        if k == 2:
            p.anda(150)
            gif(p.mira.t, "prueba", pausa=1000)
            p.mira = lambda: None
        elif k == 1:
            while not 4110 <= m.linea() <= 4120:
                m.cuadros(1)
            graba(m, "musica_bien", lambda: m.cuadros(330))
    p.coloca = con_foto
    p.sigue(lambda q: 3420 <= q < 3440)
    m.espera(4400, 4380)
    m.cuadros(30)
    png(m, "final")
    MED["aventura"] = [hechas, n[0], m.cuadro - ini]
    print(MED["aventura"])


def fallos():
    """La primera prueba mal contestada, y la puerta equivocada."""
    p = J.Partida()
    m = p.m
    p.sigue(lambda q: 3420 <= q < 3440, respuesta=lambda p: b"12" if p.m.valor("Q$") not in (b"12",) else b"34")
    m.espera(4400)
    m.cuadros(3)
    png(m, "mal")
    m.cuadros(20)
    m.pulsa("espacio")
    p.espera(lambda q: q != 4400)
    m.pulsa()
    m.espera(3460)
    m.cuadros(3)
    png(m, "game_over")
    p = J.Partida()
    m = p.m
    p.sigue(lambda q: 6630 <= q <= 6700 and p.puertas())
    dn = int(m.valor("DN"))
    p.lleva(*p.puertas()(dn % 4))
    p.dispara()
    m.espera(4400)
    m.cuadros(3)
    png(m, "preso")
    while m.linea() == 4400:
        m.pulsa("espacio")
        m.cuadros(1)
    m.pulsa()


def sonidos():
    p = J.Partida()
    m = p.m
    p.sigue(lambda q: 6630 <= q <= 6700)
    p.lleva(200, 128)
    m.pulsa("espacio")
    p.espera(lambda q: q == 6800, 300)
    m.pulsa()
    graba(m, "coge", lambda: m.cuadros(60))
    p.lleva(64, 80)
    m.pulsa("espacio")
    p.espera(lambda q: q == 6800, 300)
    m.pulsa()
    graba(m, "deja", lambda: m.cuadros(60))


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["dibujos", "portada", "aventura", "fallos", "sonidos"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
