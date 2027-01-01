#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Las partidas van con el teclado, con el piloto de partida.py; cuando se
quiere una fase que no es la primera, se escribe su numero en la memoria. Los sonidos los toca la rutina del juego, pidiendoselos por su tabla.
Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import Maquina, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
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
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))


def portada():
    m = Maquina()
    m.hasta(0x825A, tope=3000)
    png(m, "portada")
    m.hasta(0x827F, tope=3000)
    m.cuadros(2)
    png(m, "menu")


def corta(t, a, b):
    """De un cuadro a otro."""
    return [z for z in t if a <= z[0] <= b]


def salas():
    """La primera fase, entera, en el nivel normal."""
    p = J.Partida()
    c = Cinta(p.m, 3)
    p.empieza(2, 1)
    m, p.ve, vio, cambio = p.m, c, {}, []
    while not p.fin:
        k = p.b(0xE0F4)
        if k not in vio and p.b(0xE111) > 100:
            vio[k] = m.cuadro
            png(m, "sala_%d" % (len(vio)))
        a = p.b(0xE18A), p.b(0xE18C)
        p.juega()
        if (p.b(0xE18A), p.b(0xE18C)) != a:
            cambio.append(m.cuadro)
    print("salas", vio, "cambios", cambio[:9], "fin", p.fin, flush=True)
    for _ in range(150):
        m.cuadros(1)
        c()
    gif(c.t, "salas")
    gif(corta(c.t, c.t[0][0], c.t[0][0] + 540), "pelea", corte=(0, 24, 256, 192))


def vasijas():
    """La segunda fase: las vasijas, los trozos y la llave."""
    p = J.Partida()
    c = Cinta(p.m, 3)
    p.empieza(2, 2)
    m, p.ve, ini, marcas = p.m, c, p.m.cuadro, []
    png(m, "vasijas")
    antes = None
    while True:
        p.juega()
        a = p.b(0xE17E), p.b(0xE17F) - 0x20, bool(p.b(0xE182)), p.fin
        if a != antes:
            marcas.append((m.cuadro - ini,) + a)
            antes = a
        if p.fin:
            f, p.fin = p.fin, None
            m.pulsa()
            if f == "hecha":
                break
            if p.hasta(J.READY, J.FINAL, tope=6000) == J.FINAL:
                print("se acaba la partida")
                break
            p.musica()
    for _ in range(150):
        m.cuadros(1)
        c()
    print("marcas", marcas, flush=True)
    import pickle
    pickle.dump((ini, marcas, c.t), open("work/vasijas.bin", "wb"))
    gif([z for z in c.t if z[0] <= ini + 600], "vasijas_partida")
    gif([z for z in c.t if z[0] >= m.cuadro - 900], "llave")


def nivel3():
    """El nivel de arcade: la estrella, el cuchillo y los que aguantan dos golpes."""
    p = J.Partida()
    c = Cinta(p.m, 3)
    p.empieza(3, 1)
    m, p.ve, ini, vio = p.m, c, p.m.cuadro, []
    while m.cuadro < ini + 60 * 60:
        p.juega()
        vio.append((m.cuadro - ini, p.b(0xE15F), p.b(0xE105), [p.ficha(n)[:3] for n in range(1, 20) if p.ficha(n)[3]]))
        if p.fin:
            break
    if p.fin == "muere":
        for _ in range(420):
            m.cuadros(1)
            c()
    import pickle
    pickle.dump((ini, vio, c.t), open("work/nivel3.bin", "wb"))
    print("nivel3", p.fin, m.cuadro - ini, "puntos", vio[-1], flush=True)
    gif(c.t, "arcade")


def armas():
    """La estrella y el cuchillo, sin esperar: se le escribe un 1 a la cuenta de cada uno y el piloto sigue a lo suyo."""
    for n, cuenta, vuela in (("estrella", 0xE104, 0xE15F), ("cuchillo", 0xE164, 0xE105)):
        p = J.Partida()
        p.empieza(3, 1)
        m, visto = p.m, 0
        c = p.ve = Cinta(m, 2)
        while not p.fin and m.cuadro < 9000 and not (visto and m.cuadro > visto + 200):
            if not visto and m.mem[cuenta] > 1:
                m.mem[cuenta] = 1
            p.juega(cuantas=1)
            if not visto and not p.b(vuela):
                visto = m.cuadro
        print(n, visto, m.cuadro, p.fin, flush=True)
        gif([z for z in c.t if z[0] > visto - 90], n, corte=(0, 24, 256, 192))


def final():
    """Quieto, con un solo maestro: hasta el letrero del final."""
    p = J.Partida()
    p.empieza(2, 1)
    m = p.m
    c = Cinta(m, 3)
    while p.b(0xE106):
        m.cuadros(1)
        c()
    c.t = c.t[-60:]
    for _ in range(420):
        m.cuadros(1)
        c()
    gif(c.t, "muere")


def figuras():
    """Los 64 dibujos que hay cargados, en blanco y negro: el color se lo pone el juego."""
    w = Image.new("RGB", (16 * 40 + 8, 4 * 40 + 8), (70, 70, 70))
    px = w.load()
    for g, fase in enumerate((1,)):
        p = J.Partida()
        p.empieza(2, fase)
        for n in range(64):
            x0, y0 = 8 + 40 * (n % 16), 8 + 168 * g + 40 * (n // 16)
            for y in range(32):
                for x in range(32):
                    v = p.m.vram[0x3800 + 32 * n + y // 2 + 16 * (x // 16)] >> (7 - x // 2 % 8) & 1
                    px[x0 + x, y0 + y] = (255, 255, 255) if v else (0, 0, 0)
        v = p.m.vram[0x1800:0x1B00]
        print("figuras", fase, [hex(z) for z in p.m.vr[:8]], "vasijas", v.count(0x6D), v.count(0x75), flush=True)
    w.save(os.path.join(CAR, "figuras.png"))


SON_DOS = {"empezar": (0xBE3D, 2), "fase_hecha": (0xBDF1, 2), "perder": (0xBDDF, 2), "morir": (0xBF19, 2), "golpe": (0xBEE5, 1),
           "romper": (0xBEFB, 1), "maestro_mas": (0xBF59, 1), "poco_tiempo": (0xBF77, 1), "llave": (0xBF85, 1), "vuela": (0xBF99, 1),
           "paso": (0xBFC9, 1), "paso_sala": (0xBFD2, 1)}


def sonidos():
    """Cada uno por la tabla del cartucho, con las voces calladas antes y sin nadie mas que suene."""
    p = J.Partida()
    p.empieza(2, 1)
    m = p.m
    e = m.guarda()
    with open("kungfumaster.rom", "rb") as f:
        rom = f.read()
    for n, (a, v) in SON_DOS.items():
        m.recupera(e)
        for k in range(27):
            m.mem[0xE270 + k] = 0
        for r in (8, 9, 10):
            m.psg[r] = 0
        for k in range(9 * v):
            m.mem[0xE270 + k] = rom[a + k - 0x8000]

        def corre():
            """Solo el motor, una vez por cuadro."""
            for q in range(60 * 12):
                m.z.pc, m.z.sp = 0xBBD1, 0xF300
                m.mem[0xF300], m.mem[0xF301] = 0xF0, 0xF2
                m.mem[0xF2F0], m.mem[0xF2F1] = 0x18, 0xFE                           # se queda ahi hasta el cuadro siguiente
                m.cuadros(1)
                if not any(m.mem[0xE270 + 9 * k] for k in range(3)):
                    break
        graba(m, n, corre)


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    for q in sys.argv[3:] or ["portada", "salas", "vasijas", "nivel3", "armas", "final", "figuras", "sonidos"]:
        globals()[q]()
