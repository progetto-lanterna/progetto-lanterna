"""Anteprime social (Open Graph, 1200x630) dell'Enciclopedia, una per voce, col titolo
della voce e la sua frase: web/enciclopedia/anteprime/<voce>.png. Stesso cielo, cornice
e lanterna delle anteprime dei giochi (post_zork2.py). Niente foto: quelle dell'Enciclopedia
sono di altri autori, con le loro licenze.

Uso (dalla radice del repo, su Windows: usa il carattere Cascadia Mono):
    py grafica/social/enciclopedia.py [voce ...]      senza nomi le rifà tutte
"""
import re
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

sys.path[:0] = [str(Path(__file__).resolve().parent), str(Path(__file__).resolve().parents[2] / "web/enciclopedia")]
import genera as enc
from post_zork2 import CREMA, ORO, fondo, larghezza, piede, testo

W, H = 1200, 630
ALTRE = {"index": ("Enciclopedia", "Le persone, i giochi e le macchine che hanno inventato le avventure testuali."),
         "bibliografia": ("Bibliografia", "Da dove viene quello che scriviamo.")}


def carattere(misura, peso):
    f = ImageFont.truetype("CascadiaMono.ttf", misura)
    f.set_variation_by_axes([peso])
    return f


def righe(d, t, f, largo):
    """A capo entro la larghezza; poi si stringe finché le righe non aumentano, così vengono pari."""
    r = a_capo(d, t, f, largo)
    while len(r) > 1 and len(p := a_capo(d, t, f, largo - 20)) == len(r) and largo > 200:
        r, largo = p, largo - 20
    return r


def a_capo(d, t, f, largo):
    fuori = [""]
    for p in t.split():
        prova = (fuori[-1] + " " + p).strip()
        if d.textlength(prova, f) <= largo or not fuori[-1]:
            fuori[-1] = prova
        else:
            fuori.append(p)
    return fuori


def genera(voce):
    titolo, frase = ALTRE.get(voce) or enc.VOCI[voce][:2]
    frase = re.sub("<[^>]+>", "", frase)
    d = ImageDraw.Draw(Image.new("RGB", (1, 1)))     # solo per misurare
    misura = 84     # il titolo sta su una riga, o al massimo su due
    while len(rt := righe(d, titolo, ft := carattere(misura, 700), 1000)) > 1 and misura > 60:
        misura -= 4
    fs = carattere(33, 400)
    rs = righe(d, frase, fs, 960)
    assert len(rt) <= 2 and len(rs) <= 3, voce
    alto = 60 + len(rt) * misura * 1.15 + 18 + len(rs) * 45
    y = 78 + (340 - alto) / 2
    # Le stelle stanno intorno alle scritte, non dietro.
    mezzo = max(d.textlength(r, f) for f, l in ((ft, rt), (fs, rs)) for r in l) / 2 + 30
    img, d = fondo(W, H, lambda x, Y: (y - 20 < Y < y + alto + 20 and abs(x - W / 2) < mezzo)
                   or (425 < Y < 580 and 310 < x < 960))
    if voce != "index":
        testo(d, "ENCICLOPEDIA", (W - larghezza("ENCICLOPEDIA") * 4) // 2, int(y), 4, ORO)
    y += 60
    for r in rt:
        d.text((W / 2 + 4, y + 4), r, "#05080f", ft, "ma")
        d.text((W / 2, y), r, "#ffb43c", ft, "ma")
        y += misura * 1.15
    y += 18
    for r in rs:
        d.text((W / 2, y), r, CREMA, fs, "ma")
        y += 45
    piede(d, W, 438, "STORIE DI AVVENTURE TESTUALI")
    img.quantize(64, dither=0).save(enc.QUI / "anteprime" / f"{voce}.png", optimize=True)


voci = sys.argv[1:] or [*ALTRE, *enc.VOCI]
(enc.QUI / "anteprime").mkdir(exist_ok=True)
for v in voci:
    genera(v)
print(len(voci), "anteprime")
