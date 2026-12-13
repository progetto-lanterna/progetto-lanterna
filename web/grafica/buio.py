#!/usr/bin/env python3
"""Disegna l'illustrazione del buio pesto: nero, e in lontananza due occhi che brillano.

  python web/grafica/buio.py   (scrive web/illustrazioni/_buio-colore.webp e _buio-mono.webp)

Disegnata a pixel, senza generatore AI: è una sola immagine per tutto il gioco.
Il trattino basso iniziale la tiene fuori dall'elenco dei luoghi (posizioni.py).
"""
import pathlib

from PIL import Image

L, A = 320, 180

# Occhio sinistro 7x3 pixel, inclinato verso il centro: 2 = iride, 3 = riflesso.
# Il destro è lo specchio.
OCCHIO = [
    "0220000",
    "0232200",
    "0002220",
]


def disegna(colori):
    img = Image.new("P", (L, A), 0)
    tavolozza = [c for rgb in colori for c in rgb]
    img.putpalette(tavolozza + [0] * (768 - len(tavolozza)))
    px = img.load()
    # Un paio di occhi un po' a destra e in basso rispetto al centro.
    for ox, specchio in ((176, False), (190, True)):
        for y, riga in enumerate(OCCHIO):
            for x, c in enumerate(riga[::-1] if specchio else riga):
                if c != "0":
                    px[ox + x, 104 + y] = int(c)
    return img


if __name__ == "__main__":
    uscita = pathlib.Path(__file__).resolve().parent.parent / "illustrazioni"
    # Colore: nero, (indice 1 libero), iride gialla, riflesso bianco: colori EGA.
    disegna([(0, 0, 0), (85, 85, 85), (255, 255, 85), (255, 255, 255)]).save(
        uscita / "_buio-colore.webp", lossless=True, quality=100, method=4)
    # Mono: i 4 livelli di grigio che il sito ricolora con il tema.
    disegna([(0, 0, 0), (85, 85, 85), (170, 170, 170), (255, 255, 255)]).save(
        uscita / "_buio-mono.webp", lossless=True, quality=100, method=4)
    print("scritte", uscita / "_buio-colore.webp", "e _buio-mono.webp")
