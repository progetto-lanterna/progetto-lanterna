"""Progetto Lanterna: archivio delle versioni pubblicate dei giochi.

    python web/versioni.py archivia     mette in archivio i giochi di build/ (prima di pubblicare)
    python web/versioni.py controlla    esce con errore se un gioco di build/ non è in archivio
    python web/versioni.py prepara G    copia in dist/ le versioni vecchie del gioco G

Un salvataggio vale solo per il file di gioco con cui è stato fatto: basta una
virgola in un testo e il gioco nuovo lo rifiuta. Per questo le versioni pubblicate
si conservano in web/versioni/<gioco>/, e chi ha una partita vecchia la finisce con
la versione con cui l'ha cominciata (vedi cambiaVersione in lanterna.js).

Di ogni versione si tengono due file: <id>.z5, il gioco, e <id>.nomi, l'elenco di
oggetti, variabili e attributi nell'ordine di ZILF. Con i nomi si rifanno a ogni
build i dati della mappa, dei suggerimenti e delle illustrazioni, sempre aggiornati.
L'id è <release>-<numero di serie>-<checksum>, cioè quello che il motore confronta.
"""
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
ARCHIVIO, DIST = RADICE / "web/versioni", RADICE / "dist/giochi"
GIOCHI = ("zork1", "zork2", "zork3", "colossal")


def id_versione(story):
    b = story.read_bytes()
    return f"{int.from_bytes(b[2:4], 'big')}-{b[18:24].decode('ascii')}-{b[28:30].hex()}"


def nomi(zap):
    """Le sole righe che servono a posizioni.py, nello stesso formato."""
    out = []
    for riga in zap.read_text(encoding="utf-8", errors="replace").splitlines():
        m = (re.match(r"\s*(\.OBJECT [A-Z0-9?-]+,)", riga) or re.match(r"\s*(\.GVAR [A-Z0-9?-]+=)", riga)
             or re.match(r"\s*((?:[A-Z0-9-]+BIT|INVISIBLE)=\d+)\s*$", riga))
        if m:
            out.append(m.group(1))
    return "\n".join(out) + "\n"


def archivia():
    for g in GIOCHI:
        story, dove = DIST / f"{g}.z5", ARCHIVIO / g
        i = id_versione(story)
        gia = dove / f"{i}.z5"
        if gia.exists():
            if gia.read_bytes() != story.read_bytes():
                sys.exit(f"{g}: due giochi diversi con lo stesso id {i}: cambiare il numero di serie in costruisci.sh")
            print(f"{g}: {i} è già in archivio")
            continue
        dove.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(story, gia)
        (dove / f"{i}.nomi").write_text(nomi(RADICE / f"build/web-{g}/{g}_data.zap"), encoding="utf-8", newline="\n")
        print(f"{g}: archiviata {i}")


def controlla():
    for g in GIOCHI:
        story = DIST / f"{g}.z5"
        gia = ARCHIVIO / g / f"{id_versione(story)}.z5"
        if not gia.exists() or gia.read_bytes() != story.read_bytes():
            sys.exit(f"{g}: la versione {id_versione(story)} non è in archivio. Prima di pubblicare: "
                     "python web/versioni.py archivia, e commit di web/versioni/")
    print("versioni: tutte in archivio")


def prepara(g):
    attuale = id_versione(DIST / f"{g}.z5")
    vecchie = [f for f in sorted((ARCHIVIO / g).glob("*.z5")) if f.stem != attuale]
    if not vecchie:
        return
    dove = DIST / "versioni" / g
    dove.mkdir(parents=True, exist_ok=True)
    ill = "web/illustrazioni" + ("" if g == "zork1" else f"/{g}")
    for f in vecchie:
        if id_versione(f) != f.stem:
            sys.exit(f"{f}: il nome non corrisponde al contenuto")
        elenco = f.with_suffix(".nomi")
        globali = re.findall(r"^\.GVAR (.+)=$", elenco.read_text(encoding="utf-8"), re.M)
        dati = subprocess.run([sys.executable, "web/mappe/posizioni.py", str(elenco), f"web/mappe/{g}.txt",
                               str(globali.index("HERE")), f"web/aiuti/{g}.txt", ill],
                              cwd=RADICE, stdout=subprocess.PIPE, check=True).stdout
        shutil.copyfile(f, dove / f.name)
        (dove / f"{f.stem}.json").write_bytes(dati)
    principale = DIST / f"{g}.json"
    dati = json.loads(principale.read_text(encoding="utf-8"))
    dati["versioni"] = [f.stem for f in vecchie]
    principale.write_text(json.dumps(dati, separators=(",", ":")) + "\n", encoding="utf-8", newline="\n")
    print(f"{g}: {len(vecchie)} versioni vecchie per i salvataggi")


if __name__ == "__main__":
    if sys.argv[1:] == ["archivia"]:
        archivia()
    elif sys.argv[1:] == ["controlla"]:
        controlla()
    elif len(sys.argv) == 3 and sys.argv[1] == "prepara":
        prepara(sys.argv[2])
    else:
        sys.exit(__doc__)
