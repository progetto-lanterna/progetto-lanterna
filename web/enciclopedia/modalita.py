"""La stessa scena in CGA, EGA, VGA e Super VGA, per la voce «CGA, EGA, VGA e SVGA».

    py web/enciclopedia/modalita.py

Parte da un'illustrazione di Supernova (originale nel repo privato, grafica/sorgenti)
e la riduce con i limiti veri di ogni scheda: punti, tavolozza, colori contemporanei.
Scrive web/enciclopedia/foto/modalita-*.webp a 1280x960: gli schermi erano 4:3, quindi
i punti a 320x200 sono un po' più alti che larghi, come allora.
"""
from pathlib import Path

import numpy as np
from PIL import Image, ImageEnhance

RADICE = Path(__file__).resolve().parents[2]
SCENA = RADICE / "grafica/sorgenti/supernova/lg-21.jpg"
FOTO = Path(__file__).resolve().parent / "foto"
CGA = ["000000", "55ffff", "ff55ff", "ffffff"]          # tavolozza 1, alta intensità
EGA = ["000000", "0000aa", "00aa00", "00aaaa", "aa0000", "aa00aa", "aa5500", "aaaaaa",
       "555555", "5555ff", "55ff55", "55ffff", "ff5555", "ff55ff", "ffff55", "ffffff"]   # i 16 di partenza
BAYER = (np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) + .5) / 16 - .5


def rgb(l):
    return np.array([[int(c[i:i + 2], 16) for i in (0, 2, 4)] for c in l], float)


def fissa(img, colori, retino):
    """Ogni punto prende il colore più vicino della tavolozza, col retino a scacchiera di allora."""
    a = np.asarray(img, float)
    h, l = a.shape[:2]
    a = a + (np.tile(BAYER, (h // 4 + 1, l // 4 + 1))[:h, :l, None] * retino)
    pesi = np.array([.3, .59, .11]) ** .5
    d = (((a[:, :, None] - colori[None, None]) * pesi) ** 2).sum(-1)
    return Image.fromarray(colori[d.argmin(-1)].astype("uint8"))


def scelti(img, n):
    """n colori scelti sull'immagine, fra i 262.144 della VGA (sei bit per canale)."""
    sei = lambda i: Image.fromarray((np.asarray(i) >> 2 << 2) | (np.asarray(i) >> 6))
    return sei(sei(img).quantize(n, Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE).convert("RGB"))


def scrivi(nome, img):
    l, h = img.size
    grande = img.resize((1280, h * -(-960 // h)), Image.Resampling.NEAREST).resize((1280, 960), Image.Resampling.BOX)
    grande.save(FOTO / f"modalita-{nome}.webp", quality=88, method=6)
    print(nome, img.size, len(img.getcolors(1 << 20)), "colori", (FOTO / f"modalita-{nome}.webp").stat().st_size // 1024, "KB")


if __name__ == "__main__":
    o = Image.open(SCENA).convert("RGB")
    l, h = o.size
    x = int(l * .09)
    o = o.crop((x, 0, x + h * 4 // 3, h))
    piccola, media = (o.resize(m, Image.Resampling.LANCZOS) for m in ((320, 200), (640, 480)))
    vivace = ImageEnhance.Contrast(ImageEnhance.Color(piccola).enhance(1.3)).enhance(1.25)
    scrivi("cga", fissa(vivace, rgb(CGA), 150))
    scrivi("ega", fissa(vivace, rgb(EGA), 70))
    scrivi("vga", scelti(piccola, 256))
    scrivi("svga", scelti(media, 256))
