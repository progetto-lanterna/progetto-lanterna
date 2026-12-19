"""Genera la copertina fatta con le illustrazioni del sito (1640x624, formato Facebook).
La copertina in uso su Facebook ora è copertina-facebook.jpg (Nano Banana, 19/12/2026).

A sinistra la casa bianca (west-of-house), a destra il fiume con il gommone
e la cascata (river-5), uniti da una dissolvenza. Le illustrazioni 320x180
vengono ingrandite 4x senza interpolazione, per restare in stile pixel.

Uso (dalla radice del repo):  py grafica/social/copertina.py
"""
from pathlib import Path
import numpy as np
from PIL import Image

RADICE = Path(__file__).resolve().parents[2]
ILL = RADICE / "web" / "illustrazioni"
USCITA = Path(__file__).resolve().parent / "copertina-illustrazioni.png"

def grande(nome, k=4):
    im = Image.open(ILL / f"{nome}-colore.webp").convert("RGB")
    return np.asarray(im.resize((320 * k, 180 * k), Image.NEAREST)).astype(float)

W, H = 1640, 624
OV = 160            # larghezza della dissolvenza
WL = 740            # pannello sinistro
WR = W - WL + OV    # pannello destro

casa, fiume = grande("west-of-house"), grande("river-5")
L = casa[0:H, 1280 - WL:1280]
x0r = (1280 - WR) // 2
R = fiume[96:96 + H, x0r:x0r + WR]

out = np.zeros((H, W, 3))
x0 = WL - OV
out[:, :WL] = L
x = np.arange(OV) / (OV - 1)
aL = np.clip(1 - x * 1.6, 0, 1)[None, :, None]
aR = np.clip((x - 0.4) * 1.6, 0, 1)[None, :, None]
out[:, x0:WL] = L[:, x0:] * aL + R[:, :OV] * aR
out[:, WL:] = R[:, OV:]

Image.fromarray(out.clip(0, 255).astype(np.uint8)).save(USCITA)
print(USCITA)
