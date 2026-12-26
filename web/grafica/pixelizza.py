#!/usr/bin/env python3
"""Converte un'immagine in vera grafica 8-bit: bassa risoluzione, palette fissa, dithering.

Una sola immagine:
  pixelizza.py ingresso.png uscita.webp [--palette ega|c64|zx|mono|ambra|fosforo|carta]
               [--larghezza 320] [--dither floyd|bayer|nessuno] [--forza 0.8]
               [--saturazione 1.0] [--contrasto 1.0] [--luminosita 1.0] [--aspetto 16:9] [--ritaglio 0.5[,0.5]] [--scala 1]

Tutta la cartella dei sorgenti di un gioco (le due versioni per il sito, «colore» e «mono»):
  pixelizza.py --tutto --gioco zork1|zork2|zork3 [--solo luogo1,luogo2]
  (zork1: Amiga 32 colori, zork2: Amiga 64, zork3: VGA 256; senza --gioco: EGA, cartelle di Zork I)

L'uscita è a palette: WebP senza perdita (.webp) o PNG indicizzato (.png).
La versione «mono» ha 4 livelli di grigio: il sito la ricolora con i colori del
tema (fosforo, ambra, carta) senza rifare il dithering.
"""
import argparse
import pathlib
import sys

import numpy as np
from PIL import Image, ImageEnhance, ImageFilter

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
    # 4 livelli di grigio: la base che il sito ricolora per i temi monocromatici
    "mono": ["000000", "555555", "AAAAAA", "FFFFFF"],
    # Monitor monocromatici già colorati (per prove e anteprime)
    "ambra": ["1A0F00", "6B3F00", "C27400", "FFB000"],
    "fosforo": ["001A05", "0B5A1E", "21A83C", "66FF66"],
    "carta": ["2B2118", "6E5B45", "B8A48A", "F2E8D5"],
    # Amiga (16 bit): nessuna palette fissa, ogni immagine sceglie i suoi colori fra
    # i 4096 della macchina (12 bit). 32 = modo normale, 64 = Extra Half-Brite (semplificato).
    "amiga": [], "amiga64": [],
    # VGA (modo 13h): 256 colori scelti fra 262144 (18 bit, 64 livelli per canale).
    "vga": [],
}
ADATTIVE = {"amiga": 32, "amiga64": 64, "vga": 256}
LIVELLI = {"vga": 64}   # livelli per canale; se non c'è, i 16 dell'Amiga
MONO = ("mono", "ambra", "fosforo", "carta")

# Le due versioni per il sito (vedi docs/GRAFICA.md). La «colore» dipende dal gioco:
# dal 19/12/2026 Zork I è in stile Amiga a 32 colori, Zork II a 64 (EHB), Zork III in VGA a 256.
VERSIONI = {
    "colore": dict(palette="ega", saturazione=1.8, contrasto=1.15),
    "mono": dict(palette="mono", contrasto=1.15),
}
COLORE_ADATTIVO = dict(saturazione=1.2, contrasto=1.1, forza=0.5)
COMUNI = dict(larghezza=320, dither="floyd", forza=0.8, aspetto=16 / 9)  # 320x180
GIOCHI = {
    "zork1": dict(palette="amiga", sorgenti="grafica/sorgenti", uscita="web/illustrazioni",
                  zil="giochi/zork1/1dungeon.zil"),
    "zork2": dict(palette="amiga64", sorgenti="grafica/sorgenti/zork2", uscita="web/illustrazioni/zork2",
                  zil="giochi/zork2/2dungeon.zil"),
    # I luoghi di Zork III sono divisi fra i due file.
    "zork3": dict(palette="vga", sorgenti="grafica/sorgenti/zork3", uscita="web/illustrazioni/zork3",
                  zil="giochi/zork3/3dungeon.zil,giochi/zork3/3actions.zil"),
}

BAYER8 = np.array([
    [0, 32, 8, 40, 2, 34, 10, 42], [48, 16, 56, 24, 50, 18, 58, 26],
    [12, 44, 4, 36, 14, 46, 6, 38], [60, 28, 52, 20, 62, 30, 54, 22],
    [3, 35, 11, 43, 1, 33, 9, 41], [51, 19, 59, 27, 49, 17, 57, 25],
    [15, 47, 7, 39, 13, 45, 5, 37], [63, 31, 55, 23, 61, 29, 53, 21]]) / 64.0 - 0.5

PESI = np.array([0.30, 0.59, 0.11])  # distanza pesata sulla percezione (più peso al verde)


def colori(nome):
    return np.array([[int(h[i:i + 2], 16) for i in (0, 2, 4)] for h in PALETTE[nome]], float)


def vicino(px, pal):
    d = (((px[..., None, :] - pal[None, None, :, :]) ** 2) * PESI).sum(-1)
    return d.argmin(-1)


def floyd(img, pal, forza):
    """Floyd-Steinberg in Python puro (con numpy pixel per pixel è molto più lento)."""
    alt, larg = img.shape[:2]
    buf = img.tolist()
    pl = pal.tolist()
    wr, wg, wb = PESI
    tanti = len(pl) > 64
    idx = np.zeros((alt, larg), np.uint8)
    for y in range(alt):
        riga, sotto = buf[y], buf[y + 1] if y + 1 < alt else None
        for x in range(larg):
            r, g, b = riga[x]
            if tanti:   # con molti colori conviene numpy
                best = int((((pal - (r, g, b)) ** 2) @ PESI).argmin())
            best, bd = (best, -1) if tanti else (0, 1e18)
            for i, (pr, pg, pb) in enumerate(() if tanti else pl):
                d = wr * (r - pr) ** 2 + wg * (g - pg) ** 2 + wb * (b - pb) ** 2
                if d < bd:
                    best, bd = i, d
            idx[y, x] = best
            pr, pg, pb = pl[best]
            er, eg, eb = (r - pr) * forza, (g - pg) * forza, (b - pb) * forza
            for (dx, k, dst) in ((1, 7 / 16, riga), (-1, 3 / 16, sotto), (0, 5 / 16, sotto), (1, 1 / 16, sotto)):
                if dst is None or not 0 <= x + dx < larg:
                    continue
                c = dst[x + dx]
                c[0] += er * k; c[1] += eg * k; c[2] += eb * k
    return idx


def palette_adattiva(small, n, livelli=16):
    """I colori migliori per questa immagine (median cut di Pillow), arrotondati a
    quelli della macchina: 16 livelli per canale (0, 17, 34 ... 255) per l'Amiga, 64 per la VGA."""
    img = Image.fromarray(np.clip(small, 0, 255).astype(np.uint8), "RGB")
    passo = 255 / (livelli - 1)

    def prova(m):
        q = img.quantize(m, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
        pal = np.array(q.getpalette()[:m * 3], float).reshape(-1, 3)
        return np.unique(np.round(np.round(pal / passo) * passo), axis=0)

    # Arrotondando, i colori vicini (immagini spente: roccia, terra) si fondono e ne
    # restano molti meno di n: si chiedono più colori finché si arriva a n, senza superarli.
    pal, m = prova(n), n
    while len(pal) < n and m < 256:
        m += 4
        nuova = prova(m)
        if len(nuova) > n:
            break
        pal = nuova
    if livelli > 16:
        # VGA: il median cut trascura i colori rari (un riflesso colorato in fondo a una
        # grotta diventava grigio). I posti rimasti vuoti vanno ai pixel resi peggio.
        px = np.unique(np.round(np.round(np.clip(small, 0, 255).reshape(-1, 3) / passo) * passo), axis=0)
        d = np.full(len(px), np.inf)
        for c in pal:
            d = np.minimum(d, ((px - c) ** 2) @ PESI)
        while len(pal) < n and d.max() > 0:
            c = px[d.argmax()]
            pal = np.vstack([pal, c])
            d = np.minimum(d, ((px - c) ** 2) @ PESI)
    return pal


def maschera_lanterna(larghezza, altezza, forza):
    """Luogo buio visto alla luce di una lanterna: piena luce al centro (un po' in
    basso, dove c'è la lanterna), poi i bordi sfumano nel nero."""
    y, x = np.mgrid[0:altezza, 0:larghezza]
    dx = (x + 0.5) / larghezza * 2 - 1
    dy = ((y + 0.5) / altezza - 0.55) * 2
    r = np.sqrt(dx ** 2 + dy ** 2)
    t = np.clip((r - 0.45) / (1.25 - 0.45), 0, 1)
    return 1 - forza * 0.92 * t * t * (3 - 2 * t)


def luoghi_bui(zil):
    """I luoghi senza ONBIT nei sorgenti ZIL (nomi in minuscolo): al buio senza lampada."""
    import re
    testo = "\n\n".join(pathlib.Path(f).read_text(encoding="utf-8") for f in zil.split(","))
    return {n.lower() for n, corpo in re.findall(r"<ROOM ([A-Z0-9-]+)(.*?)>\s*\n\s*\n", testo, re.S)
            if "ONBIT" not in corpo}


def converti(img, palette="ega", larghezza=320, dither="floyd", forza=0.8, saturazione=1.0,
             contrasto=1.0, ritaglio=(0.5, 0.5), aspetto=4 / 3, lanterna=0.0, luminosita=1.0,
             dettaglio=0.0):
    """Restituisce un'immagine a palette («P») alla risoluzione reale."""
    img = img.convert("RGB")
    if luminosita != 1.0:
        # gamma: sopra 1 schiarisce le ombre senza bruciare le luci (immagini già molto scure)
        img = img.point([round(255 * (v / 255) ** (1 / luminosita)) for v in range(256)] * 3)
    img = ImageEnhance.Contrast(ImageEnhance.Color(img).enhance(saturazione)).enhance(contrasto)
    w, h = img.size
    # ritaglio al formato richiesto; ritaglio = centro della finestra (0 = sinistra/alto, 1 = destra/basso)
    if w / h > aspetto:
        nw = int(h * aspetto)
        x0 = int((w - nw) * ritaglio[0])
        img = img.crop((x0, 0, x0 + nw, h))
    else:
        nh = int(w / aspetto)
        y0 = int((h - nh) * ritaglio[1])
        img = img.crop((0, y0, w, y0 + nh))
    altezza = round(larghezza / aspetto)
    small = np.asarray(img.resize((larghezza, altezza), Image.LANCZOS), float)
    if lanterna:
        small = small * maschera_lanterna(larghezza, altezza, lanterna)[..., None]
    if palette in ADATTIVE:
        pal = palette_adattiva(small, ADATTIVE[palette], LIVELLI.get(palette, 16))
    else:
        pal = colori(palette)
    if palette in MONO:
        # monocromatico: lavora sulla luminosità, stirata su tutta la gamma
        lum = small @ PESI
        lum = (lum - lum.min()) / max(1, lum.max() - lum.min()) * 255
        if dettaglio:
            # incisioni e trame fini: rinforza lo scarto di ogni pixel dalla media dei vicini
            media = np.asarray(Image.fromarray(lum.astype(np.uint8)).filter(ImageFilter.BoxBlur(3)), float)
            lum = np.clip(lum + dettaglio * (lum - media), 0, 255)
        small = np.repeat(lum[..., None], 3, -1)
        pal_l = pal @ PESI
        pal_cmp = np.repeat(((pal_l - pal_l.min()) / (pal_l.max() - pal_l.min()) * 255)[:, None], 3, -1)
    else:
        pal_cmp = pal
    if dither == "floyd":
        idx = floyd(small, pal_cmp, forza)
    elif dither == "bayer":
        passo = 255 / (len(pal) ** (1 / 3) if len(pal) > 4 else len(pal) - 1)
        t = np.tile(BAYER8, (altezza // 8 + 1, larghezza // 8 + 1))[:altezza, :larghezza]
        idx = vicino(np.clip(small + (t * passo * forza)[..., None], 0, 255), pal_cmp)
    else:
        idx = vicino(small, pal_cmp)
    out = Image.fromarray(idx.astype(np.uint8), "P")
    out.putpalette(pal.astype(np.uint8).flatten().tolist())
    return out


def salva(img, percorso, scala=1):
    if scala > 1:
        img = img.resize((img.width * scala, img.height * scala), Image.NEAREST)
    percorso = pathlib.Path(percorso)
    if percorso.suffix.lower() == ".webp":
        # method=6 risparmia appena 1 KB ma è cento volte più lento (4-7 s per immagine)
        img.save(percorso, lossless=True, quality=100, method=4)
    else:
        img.save(percorso, optimize=True)


def leggi_ritaglio(testo):
    v = [float(x) for x in str(testo).split(",")]
    return (v[0], v[1] if len(v) > 1 else 0.5)


def leggi_aspetto(testo):
    a, _, b = str(testo).partition(":")
    return float(a) / float(b) if b else float(a)


def leggi_parametri(cartella):
    """parametri.txt: «<luogo> chiave=valore ...» per correggere una sola immagine.
    Esempio: «west-of-house ritaglio=0.8». Le righe con # sono commenti."""
    f = pathlib.Path(cartella) / "parametri.txt"
    par = {}
    if f.exists():
        for riga in f.read_text(encoding="utf-8").splitlines():
            riga = riga.split("#", 1)[0].split()
            if riga:
                par[riga[0]] = dict(kv.split("=", 1) for kv in riga[1:])
    return par


def tutto(sorgenti, uscita, formato, zil=None, palette="ega", solo=None):
    """Converte i sorgenti nelle due versioni. Con una palette adattiva (amiga) le
    correzioni «colore.saturazione» e «colore.contrasto» di parametri.txt, tarate
    sull'EGA, non valgono; valgono invece quelle col nome della palette
    («amiga.saturazione=1.4»)."""
    sorgenti, uscita = pathlib.Path(sorgenti), pathlib.Path(uscita)
    uscita.mkdir(parents=True, exist_ok=True)
    par = leggi_parametri(sorgenti)
    # I luoghi bui (senza ONBIT) hanno l'effetto lanterna, salvo «lanterna=0» in parametri.txt.
    bui = luoghi_bui(zil) if zil and all(pathlib.Path(f).exists() for f in zil.split(",")) else set()
    file = sorted(p for p in sorgenti.iterdir() if p.suffix.lower() in (".png", ".jpg", ".jpeg", ".webp"))
    if solo:
        file = [p for p in file if p.stem in solo]
    adattiva = palette in ADATTIVE
    for p in file:
        extra = par.get(p.stem, {})
        img = Image.open(p)
        for versione, base in VERSIONI.items():
            if versione == "colore" and palette != "ega":
                base = {**base, "palette": palette, **(COLORE_ADATTIVO if adattiva else {})}
            opz = {**COMUNI, **base, "lanterna": 1.0 if p.stem in bui else 0.0}
            for k, v in extra.items():
                # «mono.contrasto=1.3» vale solo per quella versione, «contrasto=1.3» per tutte,
                # «amiga.contrasto=1.3» solo per la versione colore con quella palette
                if "." in k:
                    ver, k = k.split(".", 1)
                    if ver == palette and versione == "colore":
                        pass
                    elif ver != versione or (adattiva and k in ("saturazione", "contrasto")):
                        continue
                opz[k] = (leggi_ritaglio(v) if k == "ritaglio" else leggi_aspetto(v) if k == "aspetto"
                          else v if k in ("palette", "dither") else float(v))
            opz["larghezza"] = int(opz["larghezza"])
            dest = uscita / f"{p.stem}-{versione}.{formato}"
            salva(converti(img, **opz), dest)
            print(f"{dest}  {dest.stat().st_size // 1024} KB")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("ingresso", nargs="?"); p.add_argument("uscita", nargs="?")
    p.add_argument("--tutto", action="store_true", help="converte tutta la cartella dei sorgenti")
    p.add_argument("--gioco", choices=GIOCHI, help="con --tutto: cartelle, luoghi bui e palette del gioco")
    p.add_argument("--solo", help="con --tutto: solo questi luoghi, separati da virgole")
    p.add_argument("--sorgenti", default="grafica/sorgenti")
    p.add_argument("--formato", default="webp", choices=["webp", "png"], help="con --tutto")
    p.add_argument("--zil", default="giochi/zork1/1dungeon.zil", help="con --tutto: da qui i luoghi bui")
    p.add_argument("--lanterna", type=float, default=0.0, help="effetto lanterna (0..1), per i luoghi bui")
    p.add_argument("--palette", default="ega", choices=PALETTE)
    p.add_argument("--larghezza", type=int, default=320)
    p.add_argument("--dither", default="floyd", choices=["bayer", "floyd", "nessuno"])
    p.add_argument("--forza", type=float, default=0.8)
    p.add_argument("--saturazione", type=float, default=1.0)
    p.add_argument("--contrasto", type=float, default=1.0)
    p.add_argument("--luminosita", type=float, default=1.0, help="gamma: sopra 1 schiarisce le ombre")
    p.add_argument("--aspetto", default="16:9", help="formato dell'immagine, es. 16:9 o 4:3")
    p.add_argument("--ritaglio", default="0.5", help="centro del ritaglio: X oppure X,Y (0..1)")
    p.add_argument("--scala", type=int, default=1, help="ingrandimento a pixel netti (solo anteprime)")
    a = p.parse_args()
    if a.tutto:
        g = GIOCHI.get(a.gioco, {})
        tutto(g.get("sorgenti", a.sorgenti), a.uscita or g.get("uscita", "web/illustrazioni"), a.formato,
              g.get("zil", a.zil), g.get("palette", "ega"), a.solo and a.solo.split(","))
    elif a.ingresso and a.uscita:
        img = converti(Image.open(a.ingresso), a.palette, a.larghezza, a.dither, a.forza,
                       a.saturazione, a.contrasto, leggi_ritaglio(a.ritaglio), leggi_aspetto(a.aspetto),
                       a.lanterna, a.luminosita)
        salva(img, a.uscita, a.scala)
    else:
        p.print_help(); sys.exit(1)
