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
