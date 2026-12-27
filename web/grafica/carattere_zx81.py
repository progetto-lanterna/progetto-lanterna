"""Il carattere del tema ZX81 della Grotta Colossale: lettere sottili in quadretti 8x8, disegnate da zero.

Come su quella macchina ci sono solo le maiuscole (le minuscole usano lo stesso disegno) e il testo
sta in caselle quadrate. Le accentate e le virgolette basse lì non c'erano: qui servono all'italiano.
Il cancelletto, che lo ZX81 non aveva, è il suo quadretto pieno: con quello è scritto il titolo.

    pip install fonttools brotli
    python web/grafica/carattere_zx81.py      # scrive web/grafica/quadretti.woff2
"""
from pathlib import Path
from fontTools.fontBuilder import FontBuilder
from fontTools.pens.ttGlyphPen import TTGlyphPen

# Sei righe da sei pixel, separate da spazi (righe 1-6 e colonne 1-6 della casella).
LETTERE = {
    "A": ".####. #....# #....# ###### #....# #....#", "B": "#####. #....# #####. #....# #....# #####.",
    "C": ".####. #....# #..... #..... #....# .####.", "D": "####.. #...#. #....# #....# #...#. ####..",
    "E": "###### #..... #####. #..... #..... ######", "F": "###### #..... #####. #..... #..... #.....",
    "G": ".####. #....# #..... #..### #....# .####.", "H": "#....# #....# ###### #....# #....# #....#",
    "I": ".##### ...#.. ...#.. ...#.. ...#.. .#####", "J": ".....# .....# .....# #....# #....# .####.",
    "K": "#...#. #..#.. ###... #..#.. #...#. #....#", "L": "#..... #..... #..... #..... #..... ######",
    "M": "#....# ##..## #.##.# #....# #....# #....#", "N": "#....# ##...# #.#..# #..#.# #...## #....#",
    "O": ".####. #....# #....# #....# #....# .####.", "P": "#####. #....# #....# #####. #..... #.....",
    "Q": ".####. #....# #....# #.#..# #..#.# .####.", "R": "#####. #....# #....# #####. #...#. #....#",
    "S": ".####. #..... .####. .....# #....# .####.", "T": "#####. ..#... ..#... ..#... ..#... ..#...",
    "U": "#....# #....# #....# #....# #....# .####.", "V": "#....# #....# #....# #....# .#..#. ..##..",
    "W": "#....# #....# #....# #.##.# ##..## #....#", "X": "#....# .#..#. ..##.. ..##.. .#..#. #....#",
    "Y": "#...#. .#.#.. ..#... ..#... ..#... ..#...", "Z": "###### ....#. ...#.. ..#... .#.... ######",
    "0": ".####. #...## #..#.# #.#..# ##...# .####.", "1": "..##.. .#.#.. ...#.. ...#.. ...#.. .#####",
    "2": ".####. #....# .....# .####. #..... ######", "3": ".####. #....# ...##. .....# #....# .####.",
    "4": "...#.. ..##.. .#.#.. #..#.. ###### ...#..", "5": "###### #..... #####. .....# #....# .####.",
    "6": ".####. #..... #####. #....# #....# .####.", "7": "###### .....# ....#. ...#.. ..#... ..#...",
    "8": ".####. #....# .####. #....# #....# .####.", "9": ".####. #....# #....# .##### .....# .####.",
    ".": "...... ...... ...... ...... ..##.. ..##..", ",": "...... ...... ...... ...#.. ...#.. ..#...",
    ";": "..#... ...... ...... ..#... ..#... .#....", ":": "...... ..#... ...... ...... ..#... ......",
    "!": "..#... ..#... ..#... ..#... ...... ..#...", "?": ".####. #....# ....#. ..##.. ...... ..##..",
    "'": "...#.. ..#... ...... ...... ...... ......", '"': ".#..#. .#..#. ...... ...... ...... ......",
    "(": "....#. ...#.. ...#.. ...#.. ...#.. ....#.", ")": ".#.... ..#... ..#... ..#... ..#... .#....",
    "[": "..###. ..#... ..#... ..#... ..#... ..###.", "]": ".###.. ...#.. ...#.. ...#.. ...#.. .###..",
    "-": "...... ...... .####. ...... ...... ......", "+": "...... ..#... ..#... #####. ..#... ..#...",
    "*": "...... #.#.#. .###.. #####. .###.. #.#.#.", "/": ".....# ....#. ...#.. ..#... .#.... #.....",
    "=": "...... ...... ###### ...... ###### ......", "<": "....#. ...#.. ..#... ...#.. ....#. ......",
    ">": ".#.... ..#... ...#.. ..#... .#.... ......", "_": "...... ...... ...... ...... ...... ######",
    "%": "#....# ....#. ...#.. ..#... .#.... #....#", "&": ".##... #..#.. .##... #..#.# #...#. .###.#",
    "«": "...... ..#..# .#..#. #..#.. .#..#. ..#..#", "»": "...... #..#.. .#..#. ..#..# .#..#. #..#..",
    "…": "...... ...... ...... ...... ...... #.#.#.", "·": "...... ...... ..##.. ..##.. ...... ......",
}
GRAVE, ACUTO = ".##... ...#..".split(), "...##. ..#...".split()
UGUALI = {"’": "'", "‘": "'", "“": '"', "”": '"', "–": "-", "—": "-"}
P = 100  # un pixel


def pixel(car):
    """Le otto righe della casella."""
    if car == "#":
        return ["#" * 8] * 8
    if car == " ":
        return ["." * 8] * 8
    if car in "ÀÈÉÌÒÙ":   # l'accento prende le prime due righe, la lettera si accorcia di una
        base = LETTERE[dict(zip("ÀÈÉÌÒÙ", "AEEIOU"))[car]].split()
        doppia = {"A": 1, "E": 3, "I": 2, "O": 2, "U": 2}[dict(zip("ÀÈÉÌÒÙ", "AEEIOU"))[car]]
        righe = (ACUTO if car == "É" else GRAVE) + [r for i, r in enumerate(base) if i != doppia]
    else:
        righe = ["." * 6] + LETTERE[car].split()
    assert all(len(r) == 6 for r in righe) and len(righe) == 7, car
    return ["." + r + "." for r in righe] + ["." * 8]


def glifo(car):
    penna = TTGlyphPen(None)
    for y, riga in enumerate(pixel(car)):
        x = 0
        while x < 8:
            fine = x
            while fine < 8 and riga[fine] == "#":
                fine += 1
            if fine > x:
                a, b, su, giu = x * P, fine * P, (7 - y) * P, (6 - y) * P
                penna.moveTo((a, giu)); penna.lineTo((a, su)); penna.lineTo((b, su)); penna.lineTo((b, giu))
                penna.closePath()
            x = fine + 1
    return penna.glyph()


def main():
    caratteri = [" ", "#", *LETTERE, *"ÀÈÉÌÒÙ"]
    nome = {c: f"uni{ord(c):04X}" for c in caratteri}
    mappa = {ord(c): n for c, n in nome.items()}
    mappa |= {ord(c.lower()): n for c, n in nome.items()}
    mappa |= {ord(a): nome[b] for a, b in UGUALI.items()} | {0xA0: nome[" "]}
    f = FontBuilder(8 * P, isTTF=True)
    f.setupGlyphOrder([".notdef", *nome.values()])
    f.setupCharacterMap(mappa)
    f.setupGlyf({".notdef": glifo(" "), **{n: glifo(c) for c, n in nome.items()}})
    f.setupHorizontalMetrics({n: (8 * P, 0) for n in [".notdef", *nome.values()]})
    f.setupHorizontalHeader(ascent=7 * P, descent=-P)
    f.setupOS2(sTypoAscender=7 * P, sTypoDescender=-P, sTypoLineGap=0, usWinAscent=7 * P, usWinDescent=P)
    f.setupNameTable({"familyName": "Quadretti", "styleName": "Regular", "copyright": "Copyright (c) 2026 Cristian Castellari, MIT"})
    f.setupPost(isFixedPitch=1)
    f.font.recalcTimestamp = False
    f.font["head"].created = f.font["head"].modified = 0
    f.font.flavor = "woff2"
    f.font.save(Path(__file__).with_name("quadretti.woff2"))


if __name__ == "__main__":
    main()
