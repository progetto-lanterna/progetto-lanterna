"""Progetto Lanterna: dati della mappa per il sito.

    python web/mappe/posizioni.py GIOCO_data.zap web/mappe/GIOCO.txt HERE [web/aiuti/GIOCO.txt]

Scrive il JSON letto da lanterna.js: il numero della variabile HERE e, se i
file ci sono, la posizione di ogni luogo e i suggerimenti, con i luoghi
indicati per numero di oggetto.
"""
import json
import re
import sys
from pathlib import Path

zap, txt, here = sys.argv[1], Path(sys.argv[2]), int(sys.argv[3])
numeri = {}
for riga in Path(zap).read_text(encoding="utf-8", errors="replace").splitlines():
    m = re.match(r"\s*\.OBJECT ([A-Z0-9?-]+),", riga)
    if m:
        numeri[m.group(1)] = len(numeri) + 1
dati = {"here": here}
if txt.exists():
    stanze = {}
    for riga in txt.read_text(encoding="utf-8").splitlines():
        p = riga.split("#")[0].split()
        if len(p) >= 3:
            if p[0] not in numeri:
                sys.exit(f"{txt}: luogo sconosciuto {p[0]}")
            stanze[numeri[p[0]]] = [int(p[1]), int(p[2])]
    dati["stanze"] = stanze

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
print(json.dumps(dati, separators=(",", ":")))
