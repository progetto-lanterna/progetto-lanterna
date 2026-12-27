"""Genera la grafica in pixel art del Progetto Lanterna (SVG).

    python web/grafica/genera.py

Tutto è disegnato qui, pixel per pixel: la lanterna e un font 5x7 nostro.
- lanterna.svg   la lanterna a colori (logo e favicon)
- scritta.svg    «PROGETTO LANTERNA», una sola tinta: la pagina la usa come
                 maschera CSS, così prende il colore del tema
- zork1.svg      il titolo «ZORK I», anche questo come maschera
- zork2.svg      il titolo «ZORK II», idem (più i titoli di piattaforma .txt)
- zork3.svg      il titolo «ZORK III», idem
- colossal-hash.txt        «LA GROTTA COLOSSALE» fatto di #, per lo stile «Terminale»
"""
from pathlib import Path

QUI = Path(__file__).parent

# ---- font 5x7 (I è larga 3) ----------------------------------------------------
FONT = {
    'A': ["01110", "10001", "10001", "11111", "10001", "10001", "10001"],
    'C': ["01110", "10001", "10000", "10000", "10000", "10001", "01110"],
    'E': ["11111", "10000", "10000", "11110", "10000", "10000", "11111"],
    'G': ["01110", "10001", "10000", "10111", "10001", "10001", "01111"],
    'I': ["111", "010", "010", "010", "010", "010", "111"],
    'K': ["10001", "10010", "10100", "11000", "10100", "10010", "10001"],
    'L': ["10000", "10000", "10000", "10000", "10000", "10000", "11111"],
    'N': ["10001", "11001", "10101", "10011", "10001", "10001", "10001"],
    'O': ["01110", "10001", "10001", "10001", "10001", "10001", "01110"],
    'P': ["11110", "10001", "10001", "11110", "10000", "10000", "10000"],
    'R': ["11110", "10001", "10001", "11110", "10100", "10010", "10001"],
    'S': ["01111", "10000", "10000", "01110", "00001", "00001", "11110"],
    'T': ["11111", "00100", "00100", "00100", "00100", "00100", "00100"],
    'Z': ["11111", "00001", "00010", "00100", "01000", "10000", "11111"],
    ' ': ["000"] * 7,
}


def scritta(testo, spazio=1):
    """Righe di '0'/'1' per un testo nel font 5x7."""
    righe = [""] * 7
    for i, c in enumerate(testo):
        g = FONT[c]
        for r in range(7):
            righe[r] += g[r] + ("0" * spazio if i < len(testo) - 1 else "")
    return righe


def grassetto(righe):
    """Ogni pixel acceso accende anche quello alla sua destra."""
    out = []
    for r in righe:
        r = r + "0"
        out.append("".join("1" if c == "1" or (i and r[i - 1] == "1") else "0" for i, c in enumerate(r)))
    return out


def ingrandisci(righe, k):
    return ["".join(c * k for c in r) for r in righe for _ in range(k)]


def svg(righe, colori, scala=1):
    """SVG da una griglia di caratteri; `colori` mappa carattere → colore.
    Le righe orizzontali dello stesso colore diventano un solo rettangolo."""
    h, w = len(righe), max(len(r) for r in righe)
    pezzi = []
    for y, riga in enumerate(righe):
        x = 0
        while x < len(riga):
            c = riga[x]
            if c not in colori:
                x += 1
                continue
            x0 = x
            while x < len(riga) and riga[x] == c:
                x += 1
            pezzi.append(f'<rect x="{x0}" y="{y}" width="{x - x0}" height="1" fill="{colori[c]}"/>')
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" '
            f'width="{w * scala}" height="{h * scala}" shape-rendering="crispEdges">'
            + "".join(pezzi) + "</svg>\n")


# ---- la lanterna (12x16) --------------------------------------------------------
# k contorno, b ottone, h riflesso, g vetro illuminato, y/o fiamma, w cuore della fiamma
LANTERNA = [
    "....kkkk....",
    "...k....k...",
    "....kkkk....",
    "...kbbbbk...",
    "..kbhhhhbk..",
    ".kkkkkkkkkk.",
    ".kbggggggbk.",
    ".kbggyyggbk.",
    ".kbgyooygbk.",
    ".kbgyowygbk.",
    ".kbggyyggbk.",
    ".kbggkkggbk.",
    ".kkkkkkkkkk.",
    "..kbhbbhbk..",
    ".kbbbbbbbbk.",
    "..kkkkkkkk..",
]
COLORI_LANTERNA = {
    'k': "#3a2a14", 'b': "#c8902c", 'h': "#f2c766",
    'g': "#ffe9a8", 'y': "#ffd23c", 'o': "#ff8a1c", 'w': "#fffbe6",
}

# Il titolo: font in grassetto, a pixel doppi.
TITOLI = {"zork1": "ZORK I", "zork2": "ZORK II", "zork3": "ZORK III"}


# ---- titoli «di piattaforma» ---------------------------------------------------
# Ogni tema mostra il titolo come l'avrebbe potuto mostrare quella macchina:
# terminali monocromatici e DOS solo con caratteri; C64, Amiga e Spectrum
# usano zork1.svg (pixel a un colore) con ombre o fasce diverse nel CSS.

def mezzi_blocchi(righe):
    """Testo con ▀ ▄ █: ogni carattere copre due pixel in verticale."""
    if len(righe) % 2:
        righe = righe + ["0" * len(righe[0])]
    out = []
    for y in range(0, len(righe), 2):
        a, b = righe[y], righe[y + 1]
        out.append("".join(" ▀▄█"[(a[x] == "1") + 2 * (b[x] == "1")] for x in range(len(a))).rstrip())
    return "\n".join(out) + "\n"


def blocchi_dos(righe):
    """Modo testo DOS: ogni pixel è «██», con l'ombra a retino «▒▒» in basso a destra."""
    h, w = len(righe), len(righe[0])
    on = lambda y, x: 0 <= y < h and 0 <= x < w and righe[y][x] == "1"
    out = []
    for y in range(h + 1):
        r = ""
        for x in range(w + 1):
            r += "██" if on(y, x) else ("▒▒" if on(y - 1, x - 1) else "  ")
        out.append(r.rstrip())
    return "\n".join(out) + "\n"


def due_righe(sopra, sotto, stacco=2):
    """Due scritte una sopra l'altra, centrate."""
    a, b = scritta(sopra), scritta(sotto)
    w = max(len(a[0]), len(b[0]))
    centra = lambda r: r.rjust((w + len(r)) // 2, "0").ljust(w, "0")
    return [centra(r) for r in a] + ["0" * w] * stacco + [centra(r) for r in b]


if __name__ == "__main__":
    (QUI / "lanterna.svg").write_text(svg(LANTERNA, COLORI_LANTERNA, scala=2), encoding="utf-8", newline="\n")
    (QUI / "scritta.svg").write_text(
        svg(scritta("PROGETTO LANTERNA"), {'1': "#000"}, scala=2), encoding="utf-8", newline="\n")
    # Il titolo; l'ombra la aggiunge il CSS, con un secondo livello spostato.
    for gioco, nome in TITOLI.items():
        righe = scritta(nome, 2)
        (QUI / f"{gioco}.svg").write_text(
            svg(ingrandisci(grassetto(righe), 2), {'1': "#000"}, scala=5), encoding="utf-8", newline="\n")
        # Titoli di piattaforma.
        (QUI / f"{gioco}-blocchi.txt").write_text(mezzi_blocchi(grassetto(righe)), encoding="utf-8", newline="\n")
        (QUI / f"{gioco}-dos.txt").write_text(blocchi_dos(righe), encoding="utf-8", newline="\n")
    # La Grotta Colossale.
    righe = due_righe("LA GROTTA", "COLOSSALE")
    (QUI / "colossal-hash.txt").write_text(
        "\n".join(r.replace("1", "#").replace("0", " ").rstrip() for r in righe) + "\n", encoding="utf-8", newline="\n")
    print("ok")
