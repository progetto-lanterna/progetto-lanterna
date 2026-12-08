"""Progetto Lanterna: dati della mappa per il sito.

    python web/mappe/posizioni.py GIOCO_data.zap web/mappe/GIOCO.txt HERE

Scrive il JSON letto da lanterna.js: il numero della variabile HERE e, se il
file delle posizioni c'è, la posizione di ogni luogo per numero di oggetto.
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
print(json.dumps(dati, separators=(",", ":")))
