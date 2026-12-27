# La Grotta Colossale (Colossal Cave Adventure)

Il gioco di Will Crowther e Don Woods riscritto in ZIL sulla libreria comune, partendo da
[Open Adventure](https://gitlab.com/esr/open-adventure) (la versione da 430 punti). La logica è completa e
risponde come l'originale. I comandi si danno in italiano, con frasi intere («prendi la lanterna e le chiavi»), ma
valgono ancora quelli inglesi di una o due parole. I testi sono tutti in italiano.

- `originale/`: file dei testi (`adventure.yaml`) e licenza BSD a 2 clausole (`COPYING`).
- `italiano.yaml`: le parole italiane di movimenti, verbi e oggetti.
- `testi.yaml`: i testi in italiano.
- `genera.py`: da `adventure.yaml`, `italiano.yaml` e `testi.yaml` a `cdati.zil`, che non va modificato a mano.
- `comandi.zil`: legge la frase col parser comune e la riduce al comando a due parole dell'originale.
- `stato.zil`: stato del gioco, spostamento degli oggetti, numeri casuali, stampa dei messaggi.
- `caverna.zil`: movimenti e descrizioni.
- `azioni.zil`: i verbi.
- `turno.zil`: ciclo dei comandi, nani e pirata, suggerimenti, lanterna, chiusura, morte, punteggio.
- `mancanti.zil`: quello che la libreria comune nomina e qui non serve.
- `prova.zil`: solo per il confronto dei movimenti, fuori dal gioco.

Differenze volute dall'originale: i salvataggi sono quelli della Z-machine e non costano 5 punti; una riga di
soli spazi non fa passare un turno; `take` da solo davanti alla grata o alla scala non le prende (nell'originale
è un errore di memoria). Una frase italiana non capita non fa passare il turno, e «prendi tutto» ne vale uno solo.
Con `$originale` si torna alla lettura dei comandi del 1977, usata nei confronti.

Controlli, in `test/colossal/`: `compila.sh` (compila la versione italiana e quella coi testi originali, che
serve ai confronti), `partite.py` (le partite registrate dell'originale; con `--italiano` gli stessi
comandi in italiano), `casuali.py` (partite a caso), `confronta.sh` (ogni moto da ogni luogo), `lingue.py` (le stesse partite in italiano e in inglese: punti
e mosse uguali, nessun testo rimasto in inglese), `soluzione-it.txt` (430 punti su 430), `frasi.py` (frasi
italiane a caso, per cercare blocchi), `parser-it.txt` (frasi equivalenti, si prova con `py test/parser.py colossal`).

Licenza: BSD a 2 clausole per il gioco e i testi, (c) 1977, 2005 Will Crowther e Don Woods, e
(c) Eric S. Raymond; MIT per la versione ZIL.
