"""Progetto Lanterna: disposizione dei luoghi per la mappa.

Legge i luoghi (<ROOM ...>) e le uscite dai sorgenti ZIL di un gioco e cerca
una posizione su griglia per ognuno, in modo che il più possibile delle
uscite N/S/E/O... vada davvero in quella direzione sulla mappa. Il risultato
è un punto di partenza da sistemare a mano in web/mappe/<gioco>.txt.

    python web/mappe/disponi.py zork1 [--seme N] [--passi N] [--da FILE]

Con --da si riparte da un file di posizioni già fatto (per rifinirlo); senza,
si parte da una visita in ampiezza dal primo luogo del file.
Stampa le posizioni (NOME X Y) e, su stderr, le uscite che non tornano.
"""
import math
import random
import re
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parents[2]
PASSI = {"NORTH": (0, -1), "SOUTH": (0, 1), "EAST": (1, 0), "WEST": (-1, 0),
         "NE": (1, -1), "NW": (-1, -1), "SE": (1, 1), "SW": (-1, 1)}
ALTRE = {"UP", "DOWN", "IN", "OUT", "LAND"}
# Uscite con una routine (PER): dove portano di solito.
PER = {"GRATING-EXIT": "GRATING-ROOM", "TRAP-DOOR-EXIT": "CELLAR",
       "UP-CHIMNEY-FUNCTION": "KITCHEN"}


def leggi_luoghi(gioco):
    luoghi = {}
    for f in sorted((RADICE / "giochi" / gioco).glob("*.zil")):
        testo = f.read_text(encoding="utf-8")
        for m in re.finditer(r"^<ROOM ([A-Z0-9-]+)(.*?)(?=^<|\Z)", testo, re.S | re.M):
            nome, corpo = m.group(1), m.group(2)
            d = re.search(r'\(DESC\s+(?:%<TRAD\s+)?"([^"]*)"', corpo)
            uscite = []
            for u in re.finditer(r"\((NORTH|SOUTH|EAST|WEST|NE|NW|SE|SW|UP|DOWN|IN|OUT|LAND)\s+"
                                 r"(TO|PER)\s+([A-Z0-9-]+)[^)]*\)\s*(?:;\"to ([A-Z0-9-]+)\")?", corpo):
                dir_, tipo, dove, commento = u.groups()
                if tipo == "PER":
                    dove = commento or PER.get(dove)
                if dove:
                    uscite.append((dir_, dove))
            luoghi[nome] = {"desc": d.group(1) if d else nome, "uscite": uscite}
    for l in luoghi.values():
        l["uscite"] = [(d, a) for d, a in l["uscite"] if a in luoghi]
    return luoghi


def archi(luoghi):
    """Per ogni coppia di luoghi collegati: i passi che la renderebbero giusta."""
    e = {}
    for a, l in luoghi.items():
        for d, b in l["uscite"]:
            if a == b:
                continue
            k = (a, b) if a < b else (b, a)
            r = e.setdefault(k, set())
            if d in PASSI:
                dx, dy = PASSI[d]
                r.add((dx, dy) if k[0] == a else (-dx, -dy))
    return e


def costo_arco(pa, pb, passi, occ):
    dx, dy = pb[0] - pa[0], pb[1] - pa[1]
    dist = max(abs(dx), abs(dy))
    if passi:
        c = 0 if (dx, dy) in passi else 4 + 1.5 * dist
    else:
        c = 2 * max(0, dist - 1)
    # Linea che passa sopra un altro luogo.
    if dist > 1:
        for i in range(1, dist * 2):
            t = i / (dist * 2)
            x, y = round(pa[0] + dx * t), round(pa[1] + dy * t)
            if (x, y) != pa and (x, y) != pb and (x, y) in occ:
                c += 2
                break
    return c


def disponi(luoghi, pos, passi_max, seme, fissi=(), sopra=()):
    rnd = random.Random(seme)
    e = archi(luoghi)
    vicini = {n: [] for n in luoghi}
    for k, p in e.items():
        vicini[k[0]].append(k)
        vicini[k[1]].append(k)
    occ = {v: n for n, v in pos.items()}

    # I luoghi all'aperto (sopra) nella fascia in alto, gli altri sotto: il
    # sottosuolo non finisce in mezzo alla foresta.
    limite = max((pos[n][1] for n in fissi), default=0) + 2 if sopra else None

    def zona(n):
        if limite is None:
            return 0
        y = pos[n][1]
        return 200 if (n in sopra) != (y < limite) else 0

    def costo_di(n):
        return zona(n) + sum(costo_arco(pos[k[0]], pos[k[1]], e[k], occ) for k in vicini[n])

    tot = sum(costo_arco(pos[a], pos[b], p, occ) for (a, b), p in e.items())
    nomi = [n for n in luoghi if n not in fissi]
    T0 = float(sys.argv[sys.argv.index("--t0") + 1]) if "--t0" in sys.argv else 3.0
    for i in range(passi_max):
        T = T0 * (1 - i / passi_max) + 0.01
        n = rnd.choice(nomi)
        if not vicini[n]:
            continue
        x, y = pos[n]
        if rnd.random() < 0.5:
            # Vicino a un luogo collegato, nella direzione giusta se c'è.
            k = rnd.choice(vicini[n])
            altro = k[1] if k[0] == n else k[0]
            ps = list(e[k]) or [(rnd.randint(-1, 1), rnd.randint(-1, 1))]
            dx, dy = rnd.choice(ps)
            if k[0] == n:
                dx, dy = -dx, -dy
            dest = (pos[altro][0] + dx, pos[altro][1] + dy)
        else:
            dest = (x + rnd.randint(-2, 2), y + rnd.randint(-2, 2))
        if dest == (x, y):
            continue
        m = occ.get(dest)
        if m in fissi:
            continue
        prima = costo_di(n) + (costo_di(m) if m else 0)
        del occ[(x, y)]
        if m:
            del occ[dest]
            pos[m] = (x, y)
            occ[(x, y)] = m
        pos[n] = dest
        occ[dest] = n
        dopo = costo_di(n) + (costo_di(m) if m else 0)
        delta = dopo - prima
        if delta <= 0 or rnd.random() < math.exp(-delta / T):
            tot += delta
        else:
            del occ[dest]
            if m:
                del occ[(x, y)]
                pos[m] = dest
                occ[dest] = m
            pos[n] = (x, y)
            occ[(x, y)] = n
    return pos, e


def iniziale(luoghi, pos=None):
    if not pos:
        pos = {next(iter(luoghi)): (0, 0)}
    occ = set(pos.values())
    coda = list(pos)
    while coda:
        a = coda.pop(0)
        for d, b in luoghi[a]["uscite"]:
            if b in pos:
                continue
            dx, dy = PASSI.get(d, (1, 0))
            x, y = pos[a][0] + dx, pos[a][1] + dy
            r = 0
            while (x, y) in occ:
                r += 1
                x, y = pos[a][0] + dx * (r + 1), pos[a][1] + dy * (r + 1)
            pos[b] = (x, y)
            occ.add((x, y))
            coda.append(b)
    # Luoghi non raggiungibili: in fondo.
    y = max(p[1] for p in pos.values()) + 2
    for i, n in enumerate(n for n in luoghi if n not in pos):
        pos[n] = (i, y)
    return pos


def main():
    args = sys.argv[1:]
    gioco = args[0]
    seme = int(args[args.index("--seme") + 1]) if "--seme" in args else 1
    passi = int(args[args.index("--passi") + 1]) if "--passi" in args else 400000
    luoghi = leggi_luoghi(gioco)
    # --da FILE: posizioni di partenza; quelle con «!» (NOME X Y !) restano ferme.
    pos, fissi, sopra = {}, set(), set()
    if "--da" in args:
        for riga in Path(args[args.index("--da") + 1]).read_text(encoding="utf-8").splitlines():
            p = riga.split("#")[0].split()
            if "^" in p:
                sopra.add(p[0])
            if len(p) >= 3 and p[1].lstrip("-").isdigit():
                pos[p[0]] = (int(p[1]), int(p[2]))
                if "!" in p[3:]:
                    fissi.add(p[0])
    pos = iniziale(luoghi, pos)
    pos, e = disponi(luoghi, pos, passi, seme, fissi, sopra | fissi)
    mx, my = min(p[0] for p in pos.values()), min(p[1] for p in pos.values())
    for n in luoghi:
        print(f"{n} {pos[n][0] - mx} {pos[n][1] - my}{' !' if n in fissi else ''}  # {luoghi[n]['desc']}")
    occ = set(pos.values())
    cattivi = [(k, costo_arco(pos[k[0]], pos[k[1]], p, occ)) for k, p in e.items()]
    cattivi = [c for c in cattivi if c[1] > 0]
    print(f"uscite che non tornano: {len(cattivi)} su {len(e)}, costo {sum(c for _, c in cattivi):.0f}",
          file=sys.stderr)
    for (a, b), c in sorted(cattivi, key=lambda x: -x[1]):
        print(f"  {a} - {b}: {c:.1f}", file=sys.stderr)


if __name__ == "__main__":
    main()
