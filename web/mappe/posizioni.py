"""Progetto Lanterna: dati della mappa per il sito.

    python web/mappe/posizioni.py GIOCO_data.zap web/mappe/GIOCO.txt HERE [web/aiuti/GIOCO.txt [web/illustrazioni]]

Scrive il JSON letto da lanterna.js: il numero della variabile HERE e, se i
file ci sono, la posizione di ogni luogo, i suggerimenti e le illustrazioni,
con i luoghi indicati per numero di oggetto. Se il gioco ha la variabile LIT
(il luogo è illuminato), scrive anche il suo numero: al buio niente illustrazione.
Se ha l'oggetto BUIO, che al buio prende il posto del luogo, scrive quello.
Nel file delle posizioni «@ retino Nome della zona: LUOGO LUOGO...» raggruppa dei
luoghi in una zona della mappa (retini: punti, onde, diagonali, mattoni, griglia, radi);
«! LUOGO LUOGO...» sono i luoghi in cui «clicca e vai» non entra mai da solo.
"""
import json
import re
import sys
from pathlib import Path

zap, txt, here = sys.argv[1], Path(sys.argv[2]), int(sys.argv[3])
numeri, globali, attributi = {}, [], {}
for riga in Path(zap).read_text(encoding="utf-8", errors="replace").splitlines():
    m = re.match(r"\s*\.OBJECT ([A-Z0-9?-]+),", riga)
    if m:
        numeri[m.group(1)] = len(numeri) + 1
    m = re.match(r"\s*\.GVAR ([A-Z0-9?-]+)=", riga)
    if m:
        globali.append(m.group(1))
    # Gli attributi: «OPENBIT=7», con accanto «FX?OPENBIT=256» (la maschera).
    m = re.match(r"\s*([A-Z0-9-]+BIT|INVISIBLE)=(\d+)\s*$", riga)
    if m:
        attributi[m.group(1)] = int(m.group(2))
dati = {"here": here}
if "BUIO" in numeri:   # la Grotta Colossale: al buio il luogo è questo oggetto
    dati["buio"] = numeri["BUIO"]
    # La lanterna sulla mappa si accende con quella del gioco: il suo stato e il luogo
    # sono nelle tabelle STATO e DOVE, alla posizione N-LAMP. Anche per le versioni vecchie.
    cdati = (Path(__file__).parents[2] / "giochi/colossal/cdati.zil").read_text(encoding="utf-8")
    costante = lambda n: int(re.search(rf"<CONSTANT {n} (\d+)>", cdati).group(1))
    dati["lume"] = {"n": costante("N-LAMP"), "accesa": costante("S-LAMP-BRIGHT"),
                    **{t.lower(): globali.index(t) for t in ("STATO", "DOVE", "QUI")}}
elif "LIT" in globali:
    dati["lit"] = globali.index("LIT")
# Per gli oggetti sulla mappa: il giocatore e gli attributi che servono.
SERVONO = ("TAKEBIT", "INVISIBLE", "NDESCBIT", "OPENBIT", "TRANSBIT", "ACTORBIT")
if "ADVENTURER" in numeri and all(a in attributi for a in SERVONO):
    dati["io"] = numeri["ADVENTURER"]
    dati["attr"] = {a: attributi[a] for a in SERVONO}
RETINI = ("punti", "onde", "diagonali", "mattoni", "griglia", "radi")
if txt.exists():
    stanze, zone, evita = {}, [], []
    for riga in txt.read_text(encoding="utf-8").splitlines():
        if riga.startswith("@"):
            testa, _, luoghi = riga[1:].partition(":")
            retino, _, nome = testa.strip().partition(" ")
            sconosciuti = [l for l in luoghi.split() if l not in numeri]
            if retino not in RETINI or not nome or sconosciuti:
                sys.exit(f"{txt}: zona non valida: {riga} {sconosciuti}")
            zone.append({"nome": nome.strip(), "retino": retino, "luoghi": [numeri[l] for l in luoghi.split()]})
            continue
        if riga.startswith("!"):
            luoghi = riga[1:].split("#")[0].split()
            sconosciuti = [l for l in luoghi if l not in numeri]
            if not luoghi or sconosciuti:
                sys.exit(f"{txt}: riga non valida: {riga} {sconosciuti}")
            evita += [numeri[l] for l in luoghi]
            continue
        p = riga.split("#")[0].split()
        if len(p) >= 3:
            if p[0] not in numeri:
                sys.exit(f"{txt}: luogo sconosciuto {p[0]}")
            stanze[numeri[p[0]]] = [int(p[1]), int(p[2])]
    dati["stanze"] = stanze
    if zone:
        dati["zone"] = zone
    if evita:
        dati["evita"] = evita

# Suggerimenti: «@ LUOGHI», «? domanda», «- indizio» (vedi web/aiuti/).
aiuti = Path(sys.argv[4]) if len(sys.argv) > 4 else None
if aiuti and aiuti.exists():
    elenco, luoghi = [], []
    for n, riga in enumerate(aiuti.read_text(encoding="utf-8").splitlines(), 1):
        riga = riga.strip()
        if not riga or riga.startswith("#"):
            continue
        tipo, testo = riga[0], riga[1:].strip()
        if tipo == "@":
            luoghi = []
            for nome in testo.split():
                if nome == "*":
                    luoghi.append(0)
                elif nome in numeri:
                    luoghi.append(numeri[nome])
                else:
                    sys.exit(f"{aiuti}:{n}: luogo sconosciuto {nome}")
        elif tipo == "?":
            elenco.append({"luoghi": luoghi, "domanda": testo, "indizi": []})
        elif tipo == "-" and elenco:
            elenco[-1]["indizi"].append(testo)
        else:
            sys.exit(f"{aiuti}:{n}: riga non valida")
    dati["aiuti"] = elenco
# Illustrazioni: web/illustrazioni/<luogo>-colore.webp (nome ZIL in minuscolo),
# oppure in una sottocartella per gioco (web/illustrazioni/zork2/): in quel caso
# il nome scritto nel JSON comprende la sottocartella («zork2/foot-bridge»).
cartella = Path(sys.argv[5]) if len(sys.argv) > 5 else None
if cartella and cartella.is_dir():
    ill = {}
    prefisso = "" if cartella.name == "illustrazioni" else cartella.name + "/"
    # varianti.txt: «<luogo> <VARIABILE> <immagine>», l'immagine che prende il
    # posto di quella del luogo quando la variabile globale del gioco è vera.
    # Al posto della variabile può esserci «OGGETTO:ATTRIBUTO» (RIDDLE-DOOR:OPENBIT),
    # o «!OGGETTO:ATTRIBUTO», vero quando l'oggetto non ce l'ha (!CANDY:INVISIBLE),
    # o «VARIABILE=numero», vero quando la variabile ha quel valore (WIZQLAST=3).
    # o «VARIABILE=OGGETTO», vero quando la variabile punta a quell'oggetto (MLOC=MRB).
    # Un luogo può avere più righe: vale la prima vera.
    varianti, nomi_varianti = {}, set()
    elenco_varianti = cartella / "varianti.txt"
    if elenco_varianti.exists():
        for n, riga in enumerate(elenco_varianti.read_text(encoding="utf-8").splitlines(), 1):
            p = riga.split("#")[0].split()
            if not p:
                continue
            ogg, _, attr = p[1].partition(":") if len(p) == 3 else ("", "", "")
            var, uguale, valore = p[1].partition("=") if len(p) == 3 else ("", "", "")
            nega = bool(attr) and ogg.startswith("!")
            ogg = ogg[1:] if nega else ogg
            nota = (var in globali and (valore.isdecimal() or valore in numeri) if uguale
                    else ogg in numeri and attr in attributi if attr else ogg in globali)
            if p[0].upper() not in numeri or not nota:
                sys.exit(f"{elenco_varianti}:{n}: riga non valida")
            if not (cartella / f"{p[2]}-colore.webp").exists():
                sys.exit(f"{elenco_varianti}:{n}: manca l'immagine {p[2]}")
            varianti.setdefault(numeri[p[0].upper()], []).append(
                [globali.index(var), prefisso + p[2], -1, int(valore) if valore.isdecimal() else numeri[valore]] if uguale
                else [numeri[ogg], prefisso + p[2], attributi[attr], *([1] if nega else [])] if attr
                else [globali.index(ogg), prefisso + p[2]])
            nomi_varianti.add(p[2])
    for f in sorted(cartella.glob("*-colore.webp")):
        if f.name.startswith("_"):   # immagini speciali (es. _buio), non luoghi
            continue
        nome = f.name[: -len("-colore.webp")]
        if nome in nomi_varianti:
            continue
        if nome.upper() not in numeri:
            sys.exit(f"{f}: luogo sconosciuto {nome.upper()}")
        ill[numeri[nome.upper()]] = prefisso + nome
    # alias.txt: «<luogo> <luogo-con-immagine>», per i luoghi quasi uguali.
    alias = cartella / "alias.txt"
    if alias.exists():
        for n, riga in enumerate(alias.read_text(encoding="utf-8").splitlines(), 1):
            p = riga.split("#")[0].split()
            if not p:
                continue
            if len(p) != 2 or p[0].upper() not in numeri or p[1].upper() not in numeri:
                sys.exit(f"{alias}:{n}: riga non valida")
            if not (cartella / f"{p[1]}-colore.webp").exists():
                sys.exit(f"{alias}:{n}: manca l'immagine di {p[1]}")
            ill[numeri[p[0].upper()]] = prefisso + p[1]
    dati["illustrazioni"] = ill
    if varianti:
        dati["varianti"] = varianti
print(json.dumps(dati, separators=(",", ":")))
