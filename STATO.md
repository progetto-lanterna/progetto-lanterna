# Stato del progetto

Aggiornare questo file alla fine di ogni sessione di lavoro.

## 7/12/2026: prima sessione sul PC di casa

- Rust 1.99.1 già installato: build e test ok; Zork I gira, salva/carica ok.
- `git init` (branch main) e `.gitattributes` (LF, binari .z3/.zip/.qzl).
- Decisioni: org GitHub dedicata e repo pubblico (più avanti, per ora solo locale),
  titoli "Zork I/II/III: <sottotitolo italiano>", Buy Me a Coffee da valutare.
- Da sistemare: `save` non chiede il nome del file (usa sempre `<gioco>.qzl`).

## 7/12/2026: avvio (sessione nel cloud)

Fatto:
- Struttura del repository, licenze (MIT), NOTICE, README, piano e glossario.
- Sorgenti originali di Zork I-III copiati in `giochi/` senza modifiche (commit di
  origine in `riferimento/COMMIT-ORIGINALI.txt`).
- Interprete Z-machine in Rust (`motore/zmachine`): versioni 3/4/5/7/8, oggetti,
  dizionario e tokenizzazione, finestre (riga di stato v3, finestra superiore v5),
  stream 3, salvataggi Quetzal (CMem/UMem), annulla, accenti italiani nella
  tabella ZSCII predefinita. Nessuna dipendenza esterna.
- Frontend da terminale (`motore/lanterna-cli`) con `--script`, `--seed`, `--save-dir`.
- Verificato: Zork I, II e III originali partono e rispondono; salva e carica
  funzionano su Zork I.

Non verificato:
- Opcode tipici della v5 (finestra superiore, stream 3, undo) su una story v5
  reale: non c'era una story v5 disponibile. Da provare appena ZILF produce la prima build.
- Partite complete: mancano gli script di soluzione.

Prossimi passi (vedi `docs/PIANO.md`):
1. Primo commit in locale (solo a nome di Cristian). GitHub (org dedicata, repo pubblico) più avanti.
2. Installare ZILF sul PC e ricompilare gli originali, prima in v3 e poi in v5.
3. Scrivere gli script di soluzione completa per i test.
4. Progettare il parser italiano.
