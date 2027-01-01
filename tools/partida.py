#!/usr/bin/env python3
"""Un piloto con las reglas leidas: los enemigos rojos caen con el puno y los azules con la patada, a la distancia justa. Ensaya cada
jugada en una copia de la maquina y se queda con la mejor. Solo usa teclas: los cursores, el espacio y GRAPH."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

VUELTA, READY, FINAL = 0x8118, 0x9224, 0x9691
LADO = ("arriba", "derecha", "abajo", "izquierda")


class Partida:
    def __init__(self, m=None):
        self.m = m or Maquina()
        self.ve, self.fin = None, None

    def b(self, a):
        return self.m.mem[a]

    def hasta(self, *a, tope=3000):
        for _ in range(tope):
            r = self.m.hasta(*a, tope=1)
            if self.ve:
                self.ve()
            if r:
                return r
        raise RuntimeError("no llega a %s; pc %04X" % ([hex(x) for x in a], self.m.z.pc))

    def cuadros(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()

    def empieza(self, nivel=2, fase=1):
        """Con el numero del menu; si se pide otra fase, se escribe en la memoria."""
        m = self.m
        m.hasta(0x827F, tope=3000)
        m.pulsa(str(nivel))
        m.hasta(0x8319, tope=900)
        m.pulsa()
        m.hasta(READY, tope=3000)
        if fase > 1:
            m.mem[0xE1B4], m.mem[0xE1B5] = 0x30 + (fase - 1) // 10, 0x30 + (fase - 1) % 10
        self.musica()

    def musica(self):
        """Hasta que el juego hace caso."""
        self.hasta(VUELTA)
        while not self.b(0xE10E):
            self.cuadros(1)

    def ficha(self, n):
        """Linea, columna, color y si se ve, de la cosa N."""
        a = 0xE000
        for _ in range(20):
            if self.b(a) == n:
                p = self.m.w(a + 1)
                return self.b(p + 1), self.b(p + 2), self.b(p + 4), self.b(p) == 0
            a = self.m.w(a + 3)
        return 0, 0, 0, False

    def yo(self):
        return self.b(0xE110), self.b(0xE111)

    def enemigos(self):
        o = []
        for n in (7, 9, 11):
            y, x, c, v = self.ficha(n)
            if v:
                o.append((x, y, c))
        return o

    def cifras(self, fila, col, n):
        return int("".join(chr(self.m.vram[0x1800 + 32 * fila + col + k]) for k in range(n)))

    def puntos(self):
        return self.cifras(0, 2, 6)

    def faltan(self):
        return self.cifras(0, 11, 2)

    def jugada(self, n, *teclas):
        self.m.pulsa(*teclas)
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()
            if not self.b(0xE106):
                self.fin = "muere"
            elif self.b(0xE262) != 0x80 or not self.b(0xE171) and self.b(0xE17F) == 0x23 and not self.faltan():
                self.fin = "hecha"
            if self.fin:
                self.m.pulsa()
                return

    def meta(self):
        """Lo que le gustaria estar: en las salas, subiendo por el medio."""
        x, y = self.yo()
        if self.b(0xE171):
            k = 1 if self.faltan() else 4
            raya = 8 * (self.b(0xE18B) - 1) + self.b(0xE18C)
            return -abs(x - 124) / 8 - k * (12 * raya + 3 * self.b(0xE18A) + 1.2 * self.b(0xE114)) - (y - 116) / 8
        d = self.lejos()
        return (-(d.get((x, y & 0xFC), 60)) / 4 + 15 * self.b(0xE17A) + 400 * (self.b(0xE17F) - 0x20)
                + (0 if self.b(0xE17E) else 200) + (60 if self.b(0xE182) and not self.b(0xE17E) else 0))

    def lejos(self):
        """Los pasos que hay desde cada sitio hasta donde le conviene ir en la fase de las vasijas: a tiro de una vasija, al trozo de
        llave o, si lo lleva, a su hueco. Se pisa donde pisa el juego: los dos caracteres de debajo de los pies."""
        v = bytes(self.m.vram[0x1800:0x1B00])
        trozo, lleva = not self.b(0xE17E), self.b(0xE182) and not self.b(0xE17E)
        c = v[96:], trozo, lleva, self.ficha(self.b(0xE17F))[:2] if trozo else 0
        if c == getattr(self, "_c", None):
            return self._d
        met = []
        if lleva:
            k = self.b(0xE17F) - 0x20
            met = [(self.b(0xE19B) + 16 * k + 2 + q, self.b(0xE19A) - 16) for q in (0, 2, 4)]
        elif trozo:
            y, x = c[3]
            met = [(x + q, (y - 16) & 0xFC) for q in (-4, -2, 0, 2, 4)]
        else:
            for f in range(4, 23):
                for q in range(1, 31):
                    t = v[32 * f + q]
                    if t in (0x6D, 0x71):
                        met += [(8 * q - 14, y) for y in (8 * f - 4, 8 * f)] + [(8 * q + 16, y) for y in (8 * f - 4, 8 * f)]
                    elif t in (0x75, 0x79):
                        met += [(8 * q - 22, y) for y in (8 * f - 12, 8 * f - 8)] + [(8 * q + 20, y) for y in (8 * f - 12, 8 * f - 8)]
        malo = set(range(0x6D, 0x7D)) | {0x9D}

        def cabe(x, y):
            if not (8 <= x <= 232 and 4 <= y < 160):
                return False
            f = 32 * (((y + 24) >> 3) + 1) + (x >> 3)
            return f + 1 >= 768 or (v[f] not in malo and v[f + 1] not in malo)
        d = {z: 0 for z in met if cabe(*z)}
        cola = list(d)
        for z in cola:
            for a, b in ((2, 0), (-2, 0), (0, 4), (0, -4)):
                w = z[0] + a, z[1] + b
                if w not in d and cabe(*w):
                    d[w] = d[z] + (1 if a else 2)
                    cola.append(w)
        self._c, self._d = c, d
        return d

    def nota(self, p0, m0, f0):
        if self.fin == "muere":
            return -9999
        v = (self.puntos() - p0) / (2 if f0 else 20) + (40 if self.b(0xE171) else 10) * (f0 - self.faltan()) + self.meta() - m0
        x, y = self.yo()
        for a, b, _ in self.enemigos():
            if max(abs(a - x), abs(b - y)) < 30:
                v -= 1
        if self.fin == "hecha":
            v += 500
        return v

    def juega(self, hondo=5, ancho=10, n=8, cuantas=2):
        m, ve = self.m, self.ve
        self.ve = None
        e0, p0, m0, f0 = m.guarda(), self.puntos(), self.meta(), self.faltan()
        ops = [()] + [(t,) for t in LADO] + [("espacio",), ("graph",)]
        haz = [(0, [], e0, None)]
        for _ in range(hondo):
            nuevo, vistos = [], set()
            for v, js, e, fin in haz:
                if fin:
                    nuevo.append((v, js, e, fin))
                    continue
                for o in ops:
                    m.recupera(e)
                    self.fin = None
                    self.jugada(n, *o)
                    c = self.yo(), self.b(0xE112), self.b(0xE103), self.puntos(), tuple(self.enemigos()), self.b(0xE114), self.b(0xE18A), self.b(0xE0F3) < 4, self.ficha(1)[2]
                    if c in vistos:
                        continue
                    vistos.add(c)
                    nuevo.append((self.nota(p0, m0, f0), js + [o], m.guarda(), self.fin))
            nuevo.sort(key=lambda z: -z[0])
            haz = nuevo[:ancho]
        m.recupera(e0)
        self.ve, self.fin = ve, None
        for o in haz[0][1][:cuantas]:
            self.jugada(n, *o)
            if self.fin:
                return
