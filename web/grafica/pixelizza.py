#!/usr/bin/env python3
"""Converte un'immagine in vera grafica 8-bit: bassa risoluzione, palette fissa, dithering.

Uso: pixelizza.py ingresso.png uscita.png [--palette c64|ega|zx|ambra|fosforo|carta]
                  [--larghezza 160] [--dither bayer|floyd|nessuno] [--forza 0.6] [--scala 4]
"""
import argparse
import numpy as np
from PIL import Image, ImageEnhance

PALETTE = {
    # Commodore 64 (Pepto)
    "c64": ["000000", "FFFFFF", "68372B", "70A4B2", "6F3D86", "588D43", "352879", "B8C76F",
            "6F4F25", "433900", "9A6759", "444444", "6C6C6C", "9AD284", "6C5EB5", "959595"],
    # IBM EGA, 16 colori
    "ega": ["000000", "0000AA", "00AA00", "00AAAA", "AA0000", "AA00AA", "AA5500", "AAAAAA",
            "555555", "5555FF", "55FF55", "55FFFF", "FF5555", "FF55FF", "FFFF55", "FFFFFF"],
    # ZX Spectrum (normale + brillante)
    "zx": ["000000", "0000D7", "D70000", "D700D7", "00D700", "00D7D7", "D7D700", "D7D7D7",
           "0000FF", "FF0000", "FF00FF", "00FF00", "00FFFF", "FFFF00", "FFFFFF"],
    # Monitor monocromatici: 4 livelli
    "ambra": ["1A0F00", "6B3F00", "C27400", "FFB000"],
    "fosforo": ["001A05", "0B5A1E", "21A83C", "66FF66"],
    "carta": ["2B2118", "6E5B45", "B8A48A", "F2E8D5"],
}

BAYER8 = np.array([
    [0, 32, 8, 40, 2, 34, 10, 42], [48, 16, 56, 24, 50, 18, 58, 26],
    [12, 44, 4, 36, 14, 46, 6, 38], [60, 28, 52, 20, 62, 30, 54, 22],
    [3, 35, 11, 43, 1, 33, 9, 41], [51, 19, 59, 27, 49, 17, 57, 25],
    [15, 47, 7, 39, 13, 45, 5, 37], [63, 31, 55, 23, 61, 29, 53, 21]]) / 64.0 - 0.5


def colori(nome):
    return np.array([[int(h[i:i + 2], 16) for i in (0, 2, 4)] for h in PALETTE[nome]], float)


def vicino(px, pal):
    # distanza pesata sulla percezione (più peso al verde)
    w = np.array([0.30, 0.59, 0.11])
    d = (((px[..., None, :] - pal[None, None, :, :]) ** 2) * w).sum(-1)
    return d.argmin(-1)


def converti(img, palette="c64", larghezza=160, dither="bayer", forza=0.6, scala=4, aspetto=4 / 3, saturazione=1.0, contrasto=1.0):
    img = img.convert("RGB")
    img = ImageEnhance.Contrast(ImageEnhance.Color(img).enhance(saturazione)).enhance(contrasto)
    w, h = img.size
    # ritaglio centrale al formato richiesto
    if w / h > aspetto:
        nw = int(h * aspetto)
        img = img.crop(((w - nw) // 2, 0, (w - nw) // 2 + nw, h))
    else:
        nh = int(w / aspetto)
        img = img.crop((0, (h - nh) // 2, w, (h - nh) // 2 + nh))
    altezza = round(larghezza / aspetto)
    small = np.asarray(img.resize((larghezza, altezza), Image.LANCZOS), float)
    pal = colori(palette)
    if palette in ("ambra", "fosforo", "carta"):
        # monocromatico: lavora sulla luminosità
        lum = small @ np.array([0.30, 0.59, 0.11])
        lum = (lum - lum.min()) / max(1, lum.max() - lum.min()) * 255
        small = np.repeat(lum[..., None], 3, -1)
        pal_l = pal @ np.array([0.30, 0.59, 0.11])
        pal_cmp = np.repeat(((pal_l - pal_l.min()) / (pal_l.max() - pal_l.min()) * 255)[:, None], 3, -1)
    else:
        pal_cmp = pal
    passo = 255 / max(2, len(pal) ** (1 / 3) if len(pal) > 4 else len(pal) - 1)
    if dither == "bayer":
        t = np.tile(BAYER8, (altezza // 8 + 1, larghezza // 8 + 1))[:altezza, :larghezza]
        idx = vicino(np.clip(small + (t * passo * forza)[..., None], 0, 255), pal_cmp)
    elif dither == "floyd":
        buf = small.copy()
        idx = np.zeros((altezza, larghezza), int)
        for y in range(altezza):
            for x in range(larghezza):
                old = buf[y, x]
                i = vicino(old[None, None, :], pal_cmp)[0, 0]
                idx[y, x] = i
                err = (old - pal_cmp[i]) * forza
                if x + 1 < larghezza: buf[y, x + 1] += err * 7 / 16
                if y + 1 < altezza:
                    if x > 0: buf[y + 1, x - 1] += err * 3 / 16
                    buf[y + 1, x] += err * 5 / 16
                    if x + 1 < larghezza: buf[y + 1, x + 1] += err * 1 / 16
    else:
        idx = vicino(small, pal_cmp)
    out = Image.fromarray(pal[idx].astype(np.uint8))
    return out.resize((larghezza * scala, altezza * scala), Image.NEAREST)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("ingresso"); p.add_argument("uscita")
    p.add_argument("--palette", default="c64", choices=PALETTE)
    p.add_argument("--larghezza", type=int, default=160)
    p.add_argument("--dither", default="bayer", choices=["bayer", "floyd", "nessuno"])
    p.add_argument("--forza", type=float, default=0.6)
    p.add_argument("--scala", type=int, default=4)
    p.add_argument("--saturazione", type=float, default=1.0)
    p.add_argument("--contrasto", type=float, default=1.0)
    a = p.parse_args()
    converti(Image.open(a.ingresso), a.palette, a.larghezza, a.dither, a.forza, a.scala, saturazione=a.saturazione, contrasto=a.contrasto).save(a.uscita)
