"""Immagini col titolo del gioco: i post Facebook che presentano Zork II e III (1280x720)
e le anteprime social (Open Graph) delle pagine di ogni gioco (1200x630), in
web/grafica/icone/<gioco>-anteprima.png, più quella della home coi tre titoli
(home-anteprima.png).

Il titolo scolpito delle copertine del sito (web/grafica/copertina-<gioco>.svg),
il sottotitolo nel font 5x7 di genera.py, il cielo blu notte con le stelle e la
cornice oro e blu della nuova immagine del profilo. In basso la lanterna e il sito.

Uso (dalla radice del repo):  py grafica/social/post_zork2.py
"""
import random
import re
from pathlib import Path

from PIL import Image, ImageDraw

RADICE = Path(__file__).resolve().parents[2]
GRAFICA = RADICE / "web" / "grafica"
POST = Path(__file__).resolve().parent / "post"

P = 4          # un «pixel» del fondo e della cornice
BLU, BLU2, ORO, ORO_SCURO = "#0f1a3d", "#2a3c7a", "#c8902c", "#8a5a14"
CREMA, STELLA, STELLA_BLU = "#ffe9a8", "#fff1b8", "#6f86c8"

# Font 5x7 di genera.py, con le lettere che lì non servivano.
FONT = {
    'A': ["01110", "10001", "10001", "11111", "10001", "10001", "10001"],
    'B': ["11110", "10001", "10001", "11110", "10001", "10001", "11110"],
    'C': ["01110", "10001", "10000", "10000", "10000", "10001", "01110"],
    'D': ["11110", "10001", "10001", "10001", "10001", "10001", "11110"],
    'E': ["11111", "10000", "10000", "11110", "10000", "10000", "11111"],
    'F': ["11111", "10000", "10000", "11110", "10000", "10000", "10000"],
    'G': ["01110", "10001", "10000", "10111", "10001", "10001", "01111"],
    'I': ["111", "010", "010", "010", "010", "010", "111"],
    'L': ["10000", "10000", "10000", "10000", "10000", "10000", "11111"],
    'M': ["10001", "11011", "10101", "10101", "10001", "10001", "10001"],
    'N': ["10001", "11001", "10101", "10011", "10001", "10001", "10001"],
    'O': ["01110", "10001", "10001", "10001", "10001", "10001", "01110"],
    'P': ["11110", "10001", "10001", "11110", "10000", "10000", "10000"],
    'R': ["11110", "10001", "10001", "11110", "10100", "10010", "10001"],
    'S': ["01111", "10000", "10000", "01110", "00001", "00001", "11110"],
    'T': ["11111", "00100", "00100", "00100", "00100", "00100", "00100"],
    'U': ["10001", "10001", "10001", "10001", "10001", "10001", "01110"],
    'V': ["10001", "10001", "10001", "10001", "10001", "01010", "00100"],
    'W': ["10001", "10001", "10001", "10101", "10101", "10101", "01010"],
    'Z': ["11111", "00001", "00010", "00100", "01000", "10000", "11111"],
    '.': ["0", "0", "0", "0", "0", "0", "1"],
    '>': ["10000", "01000", "00100", "00010", "00100", "01000", "10000"],
    ' ': ["000"] * 7,
}


def rettangoli(svg):
    return [(int(x), int(y), int(w), int(h), f) for x, y, w, h, f in re.findall(
        r'x="(\d+)" y="(\d+)" width="(\d+)" height="(\d+)" fill="(#\w+)"',
        (GRAFICA / svg).read_text(encoding="utf-8"))]


def larghezza(testo):
    return sum(len(FONT[c][0]) + 1 for c in testo) - 1


def testo(d, t, x0, y0, k, colore, ombra=None):
    for passo, col in ((1, ombra), (0, colore)) if ombra else ((0, colore),):
        x = x0
        for c in t:
            for j, riga in enumerate(FONT[c]):
                for i, b in enumerate(riga):
                    if b == "1":
                        X, Y = x + i * k + passo * k, y0 + j * k + passo * k
                        d.rectangle([X, Y, X + k - 1, Y + k - 1], fill=col)
            x += (len(FONT[c][0]) + 1) * k


def disegno(d, rett, x0, y0, k, colore=None):
    for x, y, w, h, f in rett:
        d.rectangle([x0 + x * k, y0 + y * k, x0 + (x + w) * k - 1, y0 + (y + h) * k - 1],
                    fill=colore or f)


def fondo(W, H, occupato, coperto=lambda x, y: False):
    """Cielo con le stelle e cornice; occupato(x, y) dice dove le stelle non vanno.
    coperto fa lo stesso, ma dopo il sorteggio del colore: toglie una stella senza cambiare le altre."""
    img = Image.new("RGB", (W, H), BLU)
    d = ImageDraw.Draw(img)

    # Stelle, sempre le stesse (seme fisso), lontane dalle scritte.
    rnd = random.Random(1981)
    for _ in range(70):
        x, y = rnd.randrange(18, W // P - 18), rnd.randrange(18, H // P - 18)
        if occupato(x * P, y * P):
            continue
        col = rnd.choice([STELLA, STELLA_BLU, STELLA_BLU, "#3a4c8a"])
        if coperto(x * P, y * P):
            continue
        d.rectangle([x * P, y * P, x * P + P - 1, y * P + P - 1], fill=col)

    # Cornice: oro, blu, oro sottile, con gli angoli smussati a gradini.
    for spess, rientro, col in ((3, 6, ORO), (2, 10, BLU2), (1, 13, ORO_SCURO)):
        a, b = rientro, rientro + spess
        for x0, y0, x1, y1 in (
            (a + 4, a, W // P - a - 4, b), (a + 4, H // P - b, W // P - a - 4, H // P - a),
            (a, a + 4, b, H // P - a - 4), (W // P - b, a + 4, W // P - a, H // P - a - 4),
        ):
            d.rectangle([x0 * P, y0 * P, x1 * P - 1, y1 * P - 1], fill=col)
        for cx, cy, sx, sy in ((a, a, 1, 1), (W // P - a, a, -1, 1), (a, H // P - a, 1, -1),
                               (W // P - a, H // P - a, -1, -1)):
            for t in range(4):   # gradini dell'angolo
                for s in range(spess):
                    x, y = cx + sx * (t + s), cy + sy * (4 - t - 1 + s)
                    X, Y = (x if sx > 0 else x - 1) * P, (y if sy > 0 else y - 1) * P
                    d.rectangle([X, Y, X + P - 1, Y + P - 1], fill=col)

    return img, d


def piede(d, W, ly, sotto="GIOCA GRATIS NEL BROWSER"):
    """Lanterna con l'alone, sito e «gioca gratis», centrati; ly è la cima della lanterna."""
    k4 = 6
    blocco = 12 * k4 + 40 + larghezza("> PROGETTOLANTERNA.COM") * 3
    lx = (W - blocco) // 2
    cx, cy = lx + 6 * k4, ly + 9 * k4
    for r, col in ((9, "#16295c"), (7, "#203a78"), (5, "#2c4a94")):
        for gy in range(-r, r + 1):
            for gx in range(-r, r + 1):
                if (gx + .5) ** 2 + (gy + .5) ** 2 < r * r:
                    X, Y = cx + gx * k4, cy + gy * k4
                    d.rectangle([X, Y, X + k4 - 1, Y + k4 - 1], fill=col)
    disegno(d, [(x, y, w, h, "#120c06" if f == "#3a2a14" else f)
                for x, y, w, h, f in rettangoli("lanterna.svg")], lx, ly, k4)
    testo(d, "> PROGETTOLANTERNA.COM", lx + 12 * k4 + 40, ly + 42, 3, CREMA)
    testo(d, sotto, lx + 12 * k4 + 40, ly + 80, 3, STELLA_BLU)


def genera(gioco, sotto, W, H, uscita, k=9):
    dy = (720 - H) * 2 // 5     # le altezze sono pensate per 720: quanto alzare tutto se è più bassa

    # Titolo scolpito, alto 16 e ingrandito 9 volte, centrato.
    # La Grotta Colossale sta su due righe: k più piccolo.
    yt = (120 if k == 9 else 124) - dy
    titolo = rettangoli(f"copertina-{gioco}.svg")
    xt = (W - max(x + w for x, y, w, h, f in titolo) * k) // 2

    def occupato(x, y):
        y += dy
        return (90 < y < 420 and 240 < x < 1040         # titolo e sottotitolo
                or 440 < y < 600 and 420 < x < 1020)    # lanterna e sito

    def coperto(x, y):      # un titolo largo (Zork III)
        return 90 < y + dy < 300 and xt - 20 < x < W - xt + 20

    img, d = fondo(W, H, occupato, coperto)
    disegno(d, titolo, xt + k, yt + k, k, "#05080f")   # ombra
    disegno(d, titolo, xt, yt, k)

    # Sottotitolo e riga «in italiano».
    k2 = 5
    testo(d, sotto, (W - larghezza(sotto) * k2) // 2, 318 - dy, k2, CREMA, ombra="#05080f")
    riga = "IN ITALIANO"
    k3 = 3
    testo(d, riga, (W - larghezza(riga) * k3) // 2, 382 - dy, k3, ORO)

    piede(d, W, 470 - dy)

    img.save(uscita)
    print(uscita)


def genera_home(W, H, uscita):
    """I titoli dei giochi uno sotto l'altro, col sottotitolo accanto."""
    k, k2, stacco, passo, y0 = 5, 3, 40, 104, 78
    titoli = [(rettangoli(f"copertina-{g}.svg"), s) for g, s in GIOCHI.items()]
    largo = max(x + w for t, _ in titoli for x, y, w, h, f in t) * k
    x0 = (W - largo - stacco - max(larghezza(s) for _, s in titoli) * k2) // 2
    img, d = fondo(W, H, lambda x, y: 60 < y < 445 and x0 - 20 < x < W - x0 + 20
                   or 430 < y < 580 and 340 < x < 940)
    for i, (t, s) in enumerate(titoli):
        y = y0 + i * passo
        disegno(d, t, x0 + k, y + k, k, "#05080f")   # ombra
        disegno(d, t, x0, y, k)
        testo(d, s, x0 + largo + stacco, y + (16 * k - 7 * k2) // 2, k2, CREMA, ombra="#05080f")
    riga = "LA TRILOGIA IN ITALIANO"
    testo(d, riga, (W - larghezza(riga) * 4) // 2, y0 + 3 * passo + 4, 4, ORO)
    piede(d, W, 448)
    img.save(uscita)
    print(uscita)


GIOCHI = {"zork1": "IL GRANDE IMPERO SOTTERRANEO", "zork2": "LO STREGONE DI FROBOZZ",
          "zork3": "IL SIGNORE DEL SOTTERRANEO"}
if __name__ == "__main__":
    for gioco, sottotitolo in GIOCHI.items():
        genera(gioco, sottotitolo, 1200, 630, GRAFICA / "icone" / f"{gioco}-anteprima.png")
    for gioco in ("zork2", "zork3"):
        genera(gioco, GIOCHI[gioco], 1280, 720, POST / f"{gioco}-1-titolo.png")
    genera("colossal", "COLOSSAL CAVE ADVENTURE", 1200, 630, GRAFICA / "icone" / "colossal-anteprima.png", k=5)
    genera_home(1200, 630, GRAFICA / "icone" / "home-anteprima.png")
