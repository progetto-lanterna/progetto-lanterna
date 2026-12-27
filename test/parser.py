#!/usr/bin/env python3
"""Test del parser italiano.

Legge test/parser-it.txt (o test/<gioco>/parser-it.txt, se c'è), compila il gioco in v5 e controlla che ogni
frase venga capita come quella di riferimento.

Formato del file:
    # commento
    > comando          eseguito davvero (per spostarsi, aprire, prendere...)
    frase = riferimento

Le coppie vengono provate in modalità di analisi ($analisi): il gioco non le
esegue, stampa solo azione e oggetti, e il tempo non passa.

Uso: python test/parser.py [gioco]      (predefinito: zork1)
"""
import os
import shutil
import subprocess
import sys

RADICE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ZILF = os.environ.get(
    "ZILF", os.path.join(os.environ.get("LOCALAPPDATA", ""), "Programs", "zilf-1.10.0", "bin"))
LANTERNA = os.path.join(RADICE, "motore", "target", "release", "lanterna")


def compila(gioco):
    cartella = os.path.join(RADICE, "build", f"{gioco}-parser")
    shutil.rmtree(cartella, ignore_errors=True)
    shutil.copytree(os.path.join(RADICE, "giochi", "comune"), cartella)
    shutil.copytree(os.path.join(RADICE, "giochi", gioco), cartella, dirs_exist_ok=True)
    principale = os.path.join(cartella, f"{gioco}.zil")
    with open(principale, encoding="latin-1") as f:
        testo = f.read().replace("<VERSION ZIP>", "<VERSION XZIP>")
    with open(principale, "w", encoding="latin-1", newline="") as f:
        f.write(testo)
    r = subprocess.run([os.path.join(ZILF, "zilf"), f"{gioco}.zil"], cwd=cartella,
                       capture_output=True, text=True)
    storia = os.path.join(cartella, f"{gioco}.z5")
    if r.returncode != 0 or not os.path.exists(storia):
        sys.exit(r.stdout + r.stderr)
    return cartella, storia


def leggi_casi(percorso):
    """Restituisce i passi: ('cmd', riga, testo) o ('coppia', riga, frase, rif)."""
    passi = []
    with open(percorso, encoding="utf-8") as f:
        for n, riga in enumerate(f, 1):
            riga = riga.strip()
            if not riga or riga.startswith("#"):
                continue
            if riga.startswith(">"):
                passi.append(("cmd", n, riga[1:].strip()))
            elif "=" in riga:
                frase, rif = (s.strip() for s in riga.split("=", 1))
                passi.append(("coppia", n, frase, rif))
            else:
                sys.exit(f"riga {n}: formato non valido: {riga}")
    return passi


def main():
    gioco = sys.argv[1] if len(sys.argv) > 1 else "zork1"
    casi = os.path.join(RADICE, "test", gioco, "parser-it.txt")
    if not os.path.exists(casi):
        casi = os.path.join(RADICE, "test", "parser-it.txt")
    passi = leggi_casi(casi)
    cartella, storia = compila(gioco)

    # Script per il gioco: l'analisi si accende prima delle coppie e si spegne
    # prima dei comandi veri.
    comandi, attesa = [], []      # attesa: per ogni comando, a quale passo appartiene
    analisi = False
    for i, p in enumerate(passi):
        voglio = p[0] == "coppia"
        if voglio != analisi:
            comandi.append("$analisi")
            attesa.append(None)
            analisi = voglio
        if p[0] == "cmd":
            comandi.append(p[2])
            attesa.append(None)
        else:
            comandi += [p[2], p[3]]
            attesa += [(i, 0), (i, 1)]
    script = os.path.join(cartella, "parser-script.txt")
    with open(script, "w", encoding="utf-8") as f:
        f.write("\n".join(comandi) + "\n")
    uscita = subprocess.run([LANTERNA, storia, "--script", script, "--seed", "1",
                             "--save-dir", cartella], capture_output=True, text=True,
                            encoding="utf-8").stdout

    # Ogni comando produce un blocco che comincia con ">comando". Si tengono
    # solo le righe di risposta, senza la riga di stato.
    blocchi = uscita.split("\n>")[1:]
    if len(blocchi) < len(comandi):
        sys.exit(f"il gioco ha risposto a {len(blocchi)} comandi su {len(comandi)}")
    risposte = {}
    for blocco, a in zip(blocchi, attesa):
        if a is None:
            continue
        righe = [r for r in blocco.split("\n")[1:] if r.strip() and not r.startswith("[ ")]
        risposte[a] = " | ".join(righe)

    errori = 0
    coppie = 0
    for i, p in enumerate(passi):
        if p[0] != "coppia":
            continue
        coppie += 1
        a, b = risposte[(i, 0)], risposte[(i, 1)]
        if a != b or not a.startswith("["):
            errori += 1
            print(f"riga {p[1]}: \"{p[2]}\" -> {a}")
            print(f"{' ' * (len(str(p[1])) + 6)}\"{p[3]}\" -> {b}")
    print(f"{coppie - errori} coppie su {coppie} capite come il riferimento")
    sys.exit(1 if errori else 0)


if __name__ == "__main__":
    main()
