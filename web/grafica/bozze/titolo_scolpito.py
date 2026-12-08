"""Bozza per la copertina / il menu dei tre giochi (non per lo schermo di gioco):
lettere romane con grazie, scolpite. Genera anteprime PNG (serve Pillow)."""
from PIL import Image, ImageDraw

S = str(__import__("pathlib").Path(__file__).parent) + "/"

G = {
    'Z': ["111111111111",
          "111111111111",
          "110000011110",
          "100000111100",
          "000001111000",
          "000001111000",
          "000011110000",
          "000111100000",
          "000111100000",
          "001111000000",
          "011110000000",
          "011110000001",
          "111100000011",
          "111111111111",
          "111111111111"],
    'O': ["000111111000",
          "001111111100",
          "011110011110",
          "111100001111",
          "111100001111",
          "111100001111",
          "111100001111",
          "111100001111",
          "111100001111",
          "111100001111",
          "111100001111",
          "111100001111",
          "011110011110",
          "001111111100",
          "000111111000"],
    'R': ["111111111000",
          "111111111100",
          "011110011110",
          "011110001111",
          "011110001111",
          "011110011110",
          "011111111100",
          "011111111000",
          "011110111100",
          "011110011110",
          "011110011110",
          "011110001111",
          "011110001111",
          "111111001111",
          "111111000111"],
    'K': ["111111001111",
          "111111001111",
          "011110011110",
          "011110111100",
          "011111111000",
          "011111110000",
          "011111100000",
          "011111110000",
          "011111111000",
          "011110111100",
          "011110011110",
          "011110001111",
          "011110001111",
          "111111001111",
          "111111001111"],
    'I': ["11111111",
          "11111111"] + ["00111100"] * 11 + ["11111111", "11111111"],
    ' ': ["00000"] * 15,
}


def griglia(testo, spazio=2):
    r = [""] * 15
    for i, c in enumerate(testo):
        for y in range(15):
            r[y] += G[c][y] + ("0" * spazio if i < len(testo) - 1 else "")
    return r


def scolpisci(righe, prof=1, retino=False):
    h, w = len(righe), len(righe[0])
    on = lambda y, x: 0 <= y < h and 0 <= x < w and righe[y][x] == "1"
    g = [["." for _ in range(w + prof)] for _ in range(h + prof)]
    for d in range(prof, 0, -1):
        for y in range(h):
            for x in range(w):
                if on(y, x):
                    g[y + d][x + d] = "o"
    for y in range(h):
        for x in range(w):
            if not on(y, x):
                continue
            if not on(y - 1, x) or not on(y, x - 1):
                c = "h"
            elif not on(y + 1, x) or not on(y, x + 1):
                c = "s"
            else:
                c = "m"
                # retino 8 bit nella metà bassa: pietra più scura verso il basso
                if retino and y >= h // 2 and (x + y) % 2 == 0:
                    c = "s"
            g[y][x] = c
    return ["".join(r) for r in g]


TEMI = {
    "fosforo": ("#0b120b", {"h": "#d4ffd8", "m": "#7dff8a", "s": "#2f8a3a", "o": "#14301a"}),
    "ambra": ("#120c04", {"h": "#ffe2a8", "m": "#ffb43c", "s": "#9a6a1e", "o": "#3a2608"}),
    "amiga": ("#0055aa", {"h": "#ffffff", "m": "#ffbb66", "s": "#ff8800", "o": "#000022"}),
    "c64": ("#40318d", {"h": "#ffffff", "m": "#7869c4", "s": "#352879", "o": "#000000"}),
    "msdos": ("#000000", {"h": "#ffffff", "m": "#aaaaaa", "s": "#555555", "o": "#222222"}),
    "spectrum": ("#d7d7d7", {"h": "#ffffff", "m": "#000000", "s": "#000000", "o": "#a0a0a0"}),
    "carta": ("#f4efe2", {"h": "#8a7a62", "m": "#4a3e30", "s": "#2b2620", "o": "#c9bfa9"}),
}

for retino, nome_file in [(False, "titolo5.png"), (True, "titolo5-retino.png")]:
    t = scolpisci(griglia("ZORK I"), prof=1, retino=retino)
    px = 6
    H = len(t) * px + 24
    img = Image.new("RGB", (len(t[0]) * px + 40, H * len(TEMI)), "#000")
    d = ImageDraw.Draw(img)
    for k, (nome, (sf, col)) in enumerate(TEMI.items()):
        oy = k * H + 12
        d.rectangle([0, k * H, img.width, (k + 1) * H], fill=sf)
        for y, r in enumerate(t):
            for x, c in enumerate(r):
                if c in col:
                    d.rectangle([20 + x * px, oy + y * px, 20 + (x + 1) * px - 1, oy + (y + 1) * px - 1], fill=col[c])
    img.save(S + nome_file)
print("ok")
