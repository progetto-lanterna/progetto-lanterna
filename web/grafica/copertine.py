"""Titoli delle copertine (home del sito e futuro menu dei giochi).

    python web/grafica/copertine.py

Lettere romane con grazie, «scolpite»: luce in alto a sinistra, ombra in basso
a destra, un pixel di estrusione. Sono per la copertina, non per lo schermo di
gioco (lì il titolo resta quello semplice di genera.py, credibile per le
macchine dell'epoca). Colori fissi, oro antico.

Scrive copertina-zork1.svg, copertina-zork2.svg, copertina-zork3.svg, copertina-colossal.svg.
"""
from pathlib import Path

QUI = Path(__file__).parent

# Font 12x15 (I è larga 8, lo spazio 5).
G = {
    'Z': ["111111111111", "111111111111", "110000011110", "100000111100", "000001111000",
          "000001111000", "000011110000", "000111100000", "000111100000", "001111000000",
          "011110000000", "011110000001", "111100000011", "111111111111", "111111111111"],
    'O': ["000111111000", "001111111100", "011110011110", "111100001111", "111100001111",
          "111100001111", "111100001111", "111100001111", "111100001111", "111100001111",
          "111100001111", "111100001111", "011110011110", "001111111100", "000111111000"],
    'R': ["111111111000", "111111111100", "011110011110", "011110001111", "011110001111",
          "011110011110", "011111111100", "011111111000", "011110111100", "011110011110",
          "011110011110", "011110001111", "011110001111", "111111001111", "111111000111"],
    'K': ["111111001111", "111111001111", "011110011110", "011110111100", "011111111000",
          "011111110000", "011111100000", "011111110000", "011111111000", "011110111100",
          "011110011110", "011110001111", "011110001111", "111111001111", "111111001111"],
    'I': ["11111111", "11111111"] + ["00111100"] * 11 + ["11111111", "11111111"],
    'L': ["111111000000", "111111000000"] + ["011110000000"] * 9 +
         ["011110000001", "011110000011", "111111111111", "111111111111"],
    'A': ["000001100000", "000001100000", "000011110000", "000011110000", "000111111000",
          "000110111000", "001110111100", "001100011100", "001100011100", "011111111110",
          "011111111110", "011000001110", "011000001111", "111100011111", "111100011111"],
    'G': ["000111110010", "001111111110", "011110001110", "111100000110", "111100000010",
          "111100000000", "111100000000", "111100111111", "111100111111", "111100011110",
          "111100011110", "111100011110", "011110011110", "001111111110", "000111110110"],
    'C': ["000111110010", "001111111110", "011110001110", "111100000110", "111100000010",
          "111100000000", "111100000000", "111100000000", "111100000000", "111100000000",
          "111100000001", "111100000011", "011110000110", "001111111100", "000111111000"],
    'S': ["001111110100", "011111111100", "111100011100", "111100001100", "111100000100",
          "111110000000", "011111110000", "001111111100", "000011111110", "000000111110",
          "100000011110", "110000011110", "111000111100", "111111111000", "101111110000"],
    'T': ["111111111111", "111111111111", "110011110011", "100011110001", "000011110000"] +
         ["000011110000"] * 8 + ["001111111100", "001111111100"],
    'E': ["111111111111", "111111111111", "011110000011", "011110000001", "011110000000",
          "011110010000", "011111110000", "011111110000", "011110010000", "011110000000",
          "011110000000", "011110000001", "011110000011", "111111111111", "111111111111"],
    ' ': ["00000"] * 15,
}

COLORI = {"h": "#ffe9a8", "m": "#d99a2b", "s": "#8a5a14", "o": "#2a1a06"}


def griglia(testo, spazio=2):
    r = [""] * 15
    for i, c in enumerate(testo):
        for y in range(15):
            r[y] += G[c][y] + ("0" * spazio if i < len(testo) - 1 else "")
    return r


def scolpisci(righe, prof=1):
    """h = bordo in luce, s = bordo in ombra, m = pieno, o = estrusione."""
    h, w = len(righe), len(righe[0])

    def on(y, x):
        return 0 <= y < h and 0 <= x < w and righe[y][x] == "1"

    g = [["." for _ in range(w + prof)] for _ in range(h + prof)]
    for d in range(prof, 0, -1):
        for y in range(h):
            for x in range(w):
                if on(y, x):
                    g[y + d][x + d] = "o"
    for y in range(h):
        for x in range(w):
            if on(y, x):
                if not on(y - 1, x) or not on(y, x - 1):
                    g[y][x] = "h"
                elif not on(y + 1, x) or not on(y, x + 1):
                    g[y][x] = "s"
                else:
                    g[y][x] = "m"
    return ["".join(r) for r in g]


def svg(righe, scala=6):
    h, w = len(righe), len(righe[0])
    pezzi = []
    for y, riga in enumerate(righe):
        x = 0
        while x < w:
            c = riga[x]
            if c not in COLORI:
                x += 1
                continue
            x0 = x
            while x < w and riga[x] == c:
                x += 1
            pezzi.append(f'<rect x="{x0}" y="{y}" width="{x - x0}" height="1" fill="{COLORI[c]}"/>')
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" '
            f'width="{w * scala}" height="{h * scala}" shape-rendering="crispEdges">'
            + "".join(pezzi) + "</svg>\n")


if __name__ == "__main__":
    for n, testo in [(1, "ZORK I"), (2, "ZORK II"), (3, "ZORK III")]:
        (QUI / f"copertina-zork{n}.svg").write_text(svg(scolpisci(griglia(testo))), encoding="utf-8", newline="\n")
    # Titolo lungo: due righe centrate.
    righe = [griglia("LA GROTTA"), griglia("COLOSSALE")]
    w = max(len(r[0]) for r in righe)
    a, b = ([x.rjust((w + len(x)) // 2, "0").ljust(w, "0") for x in r] for r in righe)
    (QUI / "copertina-colossal.svg").write_text(svg(scolpisci(a + ["0" * w] * 4 + b)), encoding="utf-8", newline="\n")
    print("ok")
