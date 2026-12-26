# Test di non regressione

`zork1-soluzione.txt` è la soluzione completa di Zork I: 350 punti su 350 in 403
mosse, fino all'ingresso nel tumulo. Va giocata con `--seed 1`, perché i duelli
(troll e ladro) dipendono dal caso. Le dieci `wait` prima della tana del ladro
servono proprio a far vincere il duello con questo seme.

`zork1-soluzione-it.txt` è la stessa partita con i comandi in italiano (verbi
e frasi variati apposta: prendi/prendo/raccogli, nel/nella, pulsante giallo...).
In v5 `verifica.sh` la gioca e controlla che le risposte siano identiche a
quelle della soluzione inglese.

Output attesi: `attesi/zork1.txt` è quello della v3 (l'originale inglese),
`attesi/zork1-v5.txt` quello della v5, che cambia man mano che la traduzione
avanza. `attesi/zork1-oggetti.txt` è l'elenco degli oggetti con articoli e
desinenze (comando `$oggetti`): è anche la lista da rileggere per i nomi.

```sh
test/verifica.sh zork1              # v5: ricompila, gioca, confronta
test/verifica.sh zork1 v3           # lo stesso, compilando in v3 (ZIP)
test/verifica.sh zork1 --aggiorna   # accetta l'output attuale come nuovo riferimento
```

Lo script copia il gioco in `build/`, lo compila con ZILF, gioca la soluzione e
controlla due cose: che si arrivi a 350 punti e che l'output sia identico a
`attesi/zork1.txt`. Dal confronto restano fuori la riga con release e numero di
serie e la riga di stato (in v3 la scrive l'interprete, in v5 il gioco), così lo
stesso file vale per entrambe le versioni.
ZILF si cerca in `%LOCALAPPDATA%\Programs\zilf-1.10.0\bin` oppure nella
variabile `ZILF`.

Note:
- La soluzione funziona anche sullo story file originale (`riferimento/zork1.z3`).
  Rispetto alla build ZILF cambia solo l'ordine con cui sono elencati alcuni
  oggetti nella stessa stanza.
- Quando il testo diventerà italiano, l'output atteso andrà rigenerato e i
  comandi della soluzione tradotti. Conviene tenere entrambe le versioni.

## Zork II

`zork2-soluzione.txt` è la soluzione completa di Zork II: 400 punti su 400 in
338 mosse, fino alle scale per Zork III ("Master Adventurer"). Anche questa va
giocata con `--seed 1`: lo Stregone compare a caso e lancia incantesimi
(Fumble fa cadere oggetti, Filch li ruba appena li tocchi), e la soluzione è
costruita per schivarli con questo seme. Per esempio le cinque `wait` nella
banca aspettano che finisca l'effetto di Filch. Se si cambia un comando, gli
incantesimi possono cadere altrove e la soluzione va ritoccata.

```sh
test/verifica.sh zork2              # v5
test/verifica.sh zork2 v3           # v3, l'originale inglese ricompilato
```

Funziona anche sullo story file originale (`riferimento/zork2.z3`), con le
stesse risposte a parte l'ordine di alcuni oggetti. Il controllo dei punti
cerca 400 per Zork II, 350 per Zork I, 7 per Zork III.

## Zork III

`zork3-soluzione.txt` è la soluzione completa di Zork III: 7 punti su 7, fino al Tesoro
di Zork. Anche questa va giocata con `--seed 1`. Dipendono dal caso il duello con la
figura incappucciata (i dieci `look` prima servono solo a far uscire i colpi giusti), il
momento del terremoto, la comparsa del vecchio e i pericoli del lago. L'acquedotto va
attraversato prima del terremoto, il museo si apre solo dopo.

```sh
test/verifica.sh zork3              # v5
test/verifica.sh zork3 v3           # v3, l'originale inglese ricompilato
```

Funziona anche su `riferimento/zork3.z3`: cambiano solo l'ordine di un oggetto e un
refuso ("suprisingly") che nei sorgenti è già corretto.

## Parser italiano

```sh
python test/parser.py               # compila Zork I in v5 e prova test/parser-it.txt
```

`parser-it.txt` contiene coppie `frase = riferimento`: il gioco deve capirle
allo stesso modo (stessa azione, stessi oggetti). Le coppie si provano con la
modalità di analisi (comando `$analisi`, solo v5), in cui il gioco stampa
come ha capito la frase, per esempio `[96: small mailbox /]`, senza eseguirla
e senza far passare il tempo. Le righe `> comando` invece vengono eseguite
davvero, per portare il gioco nella situazione giusta.
