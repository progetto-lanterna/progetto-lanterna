# Stato del progetto

Aggiornare questo file alla fine di ogni sessione di lavoro.

## 7/12/2026: prima sessione sul PC di casa

- Rust 1.99.1 già installato: build e test ok; Zork I gira, salva/carica ok.
- `git init` (branch main) e `.gitattributes` (LF, binari .z3/.zip/.qzl).
- Decisioni: org GitHub dedicata e repo pubblico (più avanti, per ora solo locale),
  titoli "Zork I/II/III: <sottotitolo italiano>", Buy Me a Coffee da valutare.
- Da sistemare: `save` non chiede il nome del file (usa sempre `<gioco>.qzl`).
- .NET SDK 10.0.404 (winget) e ZILF 1.10 in `%LOCALAPPDATA%\Programs\zilf-1.10.0`.
  Si compila copiando il gioco in `build/<gioco>` e lanciando `zilf.exe <gioco>.zil`
  (chiama da solo zapf).
- **Fase 2, v3: fatta.** I tre giochi si ricompilano e si giocano come gli originali.
  Differenze: release/serial (0 / data di build) e l'ordine con cui sono elencati
  alcuni oggetti nella stessa stanza (es. sacco/bottiglia in cucina).
- Zork II: corretto un errore del sorgente originale in `DREARY-ROOM-FCN`
  (`2actions.zil`, clausola `(T <PCHECK> <RFALSE>)` fuori dal COND). Il vecchio
  compilatore la eseguiva comunque: ora è dentro il COND e il comportamento non cambia.
- **Fase 2, v5: compila ma non si gioca ancora.** In ZILF la v5 è `<VERSION XZIP>`
  (`ZIP` = v3). Il codice di Zork dà per scontato il formato v3:
  - `gparser.zil`: `P-PSOFF`/`P-P1OFF` vanno da 4/5 a 6/7 (parole del dizionario
    di 6 byte). Provato: con questa modifica il parser funziona;
  - `gverbs.zil`: uscite delle stanze. In v5 gli oggetti sono a 16 bit, quindi
    UEXIT..DEXIT hanno altre dimensioni e servono GET al posto di GETB (vedi
    `zillib/verbs.zil` di ZILF). Da fare;
  - da controllare gli altri `GETB` su oggetti (GLOBAL, PSEUDO...) e scrivere la
    riga di stato, che in v5 deve disegnare il gioco.
- L'interprete in v5 è verificato con l'esempio Cloak of Darkness di ZILF
  (finestra superiore, parser, undo): ok.
- **Fase 3, Zork I: fatta.** `test/zork1-soluzione.txt` arriva a 350/350 in 403 mosse
  (seme 1) sia sull'originale sia sulla build ZILF. `test/verifica.sh` ricompila,
  gioca e confronta con `test/attesi/zork1.txt`.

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
1. Portare Zork I in v5 (vedi sopra), usando `test/verifica.sh` come controllo.
2. Soluzioni complete di Zork II e III.
3. Progettare il parser italiano.
4. GitHub (org dedicata, repo pubblico) quando Cristian decide.
