"""Genera le icone PNG del sito (PWA, iPhone/iPad, avatar della org GitHub).

    python web/grafica/icone.py      (richiede Pillow)

Parte da lanterna.svg (fatto da genera.py): la lanterna in pixel art, nitida,
sullo sfondo scuro del sito con un alone a quadretti intorno alla fiamma.
- icone/icona-192.png, icone/icona-512.png   icone normali (lanterna all'80%)
- icone/icona-mask-512.png                   «maskable»: la lanterna resta nella
                                             zona sicura anche se Android ritaglia
                                             l'icona a cerchio
- icone/apple-touch-icon.png                 180x180 per iPhone e iPad
- avatar-org.png                             500x500, l'avatar della org GitHub
"""
import re
from pathlib import Path

from PIL import Image, ImageDraw

QUI = Path(__file__).parent
SFONDO = "#0e0b07"
ALONE = [(5.5, "#2c1d0a"), (7.5, "#211609"), (9.5, "#171008")]

RETTANGOLI = [
    (int(x), int(y), int(w), int(h), f)
    for x, y, w, h, f in re.findall(
        r'x="(\d+)" y="(\d+)" width="(\d+)" height="(\d+)" fill="(#\w+)"',
        (QUI / "lanterna.svg").read_text(encoding="utf-8"))
]


def icona(lato, quadretti):
    """Un'icona lato x lato su una griglia di quadretti x quadretti.
    La lanterna (12x16) sta al centro; i pixel restano quadrati e interi."""
    s = lato // quadretti
    margine = (lato - quadretti * s) // 2
    img = Image.new("RGB", (lato, lato), SFONDO)
    d = ImageDraw.Draw(img)
    ox, oy = (quadretti - 12) // 2, (quadretti - 16) // 2
    cx, cy = ox + 6, oy + 9   # la fiamma
    for y in range(quadretti):
        for x in range(quadretti):
            r = ((x + .5 - cx) ** 2 + (y + .5 - cy) ** 2) ** .5
            colore = next((c for raggio, c in ALONE if r < raggio), None)
            if colore:
                x0, y0 = margine + x * s, margine + y * s
                d.rectangle([x0, y0, x0 + s - 1, y0 + s - 1], fill=colore)
    for x, y, w, h, f in RETTANGOLI:
        x0, y0 = margine + (ox + x) * s, margine + (oy + y) * s
        d.rectangle([x0, y0, x0 + w * s - 1, y0 + h * s - 1], fill=f)
    return img


(QUI / "icone").mkdir(exist_ok=True)
icona(192, 20).save(QUI / "icone/icona-192.png")
icona(512, 20).save(QUI / "icone/icona-512.png")
icona(512, 26).save(QUI / "icone/icona-mask-512.png")
icona(180, 20).save(QUI / "icone/apple-touch-icon.png")
icona(500, 20).save(QUI / "avatar-org.png")
print("icone generate")


# ---- icone dei giochi (ogni gioco è un'app installabile a sé) ----------------
# «ZORK» in alto nel font 5x7 di genera.py, la lanterna in basso a sinistra e il
# numero romano a destra, alto il doppio. Tutto nel giallo della fiamma, con un
# bordo del colore dello sfondo. Il disegno sta in 28x28 quadretti.
FIAMMA = "#ffd23c"
FONT = {  # da genera.py
    'I': ["111", "010", "010", "010", "010", "010", "111"],
    'K': ["10001", "10010", "10100", "11000", "10100", "10010", "10001"],
    'O': ["01110", "10001", "10001", "10001", "10001", "10001", "01110"],
    'R': ["11110", "10001", "10001", "11110", "10100", "10010", "10001"],
    'Z': ["11111", "00001", "00010", "00100", "01000", "10000", "11111"],
}
GIOCHI = {"zork1": "I", "zork2": "II", "zork3": "III"}
# Numeri romani disegnati a mano, quando ingranditi del doppio non ci stanno: alti
# quanto la «I» grande (14 quadretti) e larghi al massimo 10, con le grazie unite.
NUMERI = {
    "II": ["111111111"] * 2 + ["011000110"] * 10 + ["111111111"] * 2,
    "III": ["1111111111"] * 2 + ["0110110110"] * 10 + ["1111111111"] * 2,
}


def punti(testo, x0, y0, k=1):
    """I quadretti accesi di un testo nel font 5x7, ingrandito k volte."""
    out, x = [], x0
    for c in testo:
        righe = FONT[c]
        for j, r in enumerate(righe):
            for i, b in enumerate(r):
                if b == "1":
                    out += [(x + i * k + a, y0 + j * k + b2) for a in range(k) for b2 in range(k)]
        x += (len(righe[0]) + 1) * k
    return out


def icona_gioco(lato, quadretti, numero):
    """Icona di un gioco, lato x lato su quadretti x quadretti (almeno 28)."""
    g = {}
    m = (quadretti - 28) // 2          # il disegno 28x28 al centro
    ox, oy = m + 3, m + 11             # la lanterna (12x16)
    cx, cy = ox + 6, oy + 9            # la fiamma
    for y in range(quadretti):
        for x in range(quadretti):
            r = ((x + .5 - cx) ** 2 + (y + .5 - cy) ** 2) ** .5
            colore = next((c for raggio, c in ALONE if r < raggio), None)
            if colore:
                g[x, y] = colore
    for x, y, w, h, f in RETTANGOLI:
        for j in range(h):
            for i in range(w):
                g[ox + x + i, oy + y + j] = f
    if numero in NUMERI:
        x0 = m + 27 - len(NUMERI[numero][0])   # allineato a destra con «ZORK»
        num = [(x0 + i, m + 13 + j) for j, r in enumerate(NUMERI[numero])
               for i, b in enumerate(r) if b == "1"]
    else:
        num = punti(numero, m + 18, m + 13, k=2)
    testo = punti("ZORK", m + 3, m + 2) + num
    if max(x for x, _ in testo) > m + 26:
        raise SystemExit(f"icone.py: il numero «{numero}» non ci sta")
    for x, y in testo:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                g[x + dx, y + dy] = SFONDO
    for p in testo:
        g[p] = FIAMMA
    s = lato // quadretti
    margine = (lato - quadretti * s) // 2
    img = Image.new("RGB", (lato, lato), SFONDO)
    d = ImageDraw.Draw(img)
    for (x, y), colore in g.items():
        if 0 <= x < quadretti and 0 <= y < quadretti:
            x0, y0 = margine + x * s, margine + y * s
            d.rectangle([x0, y0, x0 + s - 1, y0 + s - 1], fill=colore)
    return img


# La «maskable» ha più margine: Android la ritaglia a cerchio (zona sicura: il
# cerchio di diametro 80%) e gli angoli di «ZORK» devono restarci dentro.
for gioco, numero in GIOCHI.items():
    icona_gioco(192, 32, numero).save(QUI / f"icone/{gioco}-192.png")
    icona_gioco(512, 32, numero).save(QUI / f"icone/{gioco}-512.png")
    icona_gioco(512, 42, numero).save(QUI / f"icone/{gioco}-mask-512.png")
    icona_gioco(180, 32, numero).save(QUI / f"icone/{gioco}-apple-touch-icon.png")
print("icone dei giochi generate")


def icona_terminale(lato, quadretti):
    """La Grotta Colossale: la lanterna e sotto il prompt di un terminale, col cursore
    a blocco. Il disegno sta in 20x24 quadretti."""
    g = {}
    m = (quadretti - 24) // 2
    ox, oy = (quadretti - 12) // 2, m + 1
    cx, cy = ox + 6, oy + 9
    for y in range(quadretti):
        for x in range(quadretti):
            r = ((x + .5 - cx) ** 2 + (y + .5 - cy) ** 2) ** .5
            colore = next((c for raggio, c in ALONE if r < raggio), None)
            if colore:
                g[x, y] = colore
    for x, y, w, h, f in RETTANGOLI:
        for j in range(h):
            for i in range(w):
                g[ox + x + i, oy + y + j] = f
    y0 = m + 18
    for j, r in enumerate(["1000", "0100", "0010", "0100", "1000"]):
        for i, b in enumerate(r):
            if b == "1":
                g[ox + 1 + i, y0 + j] = FIAMMA
    for j in range(5):
        for i in range(4):
            g[ox + 7 + i, y0 + j] = FIAMMA
    s = lato // quadretti
    margine = (lato - quadretti * s) // 2
    img = Image.new("RGB", (lato, lato), SFONDO)
    d = ImageDraw.Draw(img)
    for (x, y), colore in g.items():
        x0, y0 = margine + x * s, margine + y * s
        d.rectangle([x0, y0, x0 + s - 1, y0 + s - 1], fill=colore)
    return img


for nome, lato, q in (("192", 192, 28), ("512", 512, 28), ("mask-512", 512, 36), ("apple-touch-icon", 180, 28)):
    icona_terminale(lato, q).save(QUI / f"icone/colossal-{nome}.png")
print("icone della Grotta Colossale generate")


def anteprima():
    """Immagine 1200x630 per le anteprime sui social (Open Graph): lanterna con
    l'alone a sinistra, la scritta «PROGETTO LANTERNA» a destra."""
    img = Image.new("RGB", (1200, 630), SFONDO)
    img.paste(icona(500, 20), (60, 65))
    d = ImageDraw.Draw(img)
    s = 6  # un pixel della scritta (99x7) = 6x6: larga 594
    x0, y0 = 560, 294
    for x, y, w, h, _ in [
        (int(x), int(y), int(w), int(h), f)
        for x, y, w, h, f in re.findall(
            r'x="(\d+)" y="(\d+)" width="(\d+)" height="(\d+)" fill="(#\w+)"',
            (QUI / "scritta.svg").read_text(encoding="utf-8"))
    ]:
        d.rectangle([x0 + x * s, y0 + y * s, x0 + (x + w) * s - 1, y0 + (y + h) * s - 1], fill="#e8dcc0")
    img.save(QUI / "icone/anteprima.png")


anteprima()
print("anteprima generata")


def lanterna_spenta():
    """lanterna-spenta.svg per la pagina 404: vetro scuro, niente fiamma,
    ottone smorzato."""
    colori = {"#ffe9a8": "#2e2a22", "#ffd23c": "#2e2a22", "#ff8a1c": "#3a3328",
              "#fffbe6": "#2e2a22", "#f2c766": "#7a6438", "#c8902c": "#6e5426"}
    svg = (QUI / "lanterna.svg").read_text(encoding="utf-8")
    for da, a in colori.items():
        svg = svg.replace(f'fill="{da}"', f'fill="{a}"')
    (QUI / "lanterna-spenta.svg").write_text(svg, encoding="utf-8")


lanterna_spenta()
print("lanterna spenta generata")
