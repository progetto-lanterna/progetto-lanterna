# Test di non regressione

`zork1-soluzione.txt` è la soluzione completa di Zork I: 350 punti su 350 in 403
mosse, fino all'ingresso nel tumulo. Va giocata con `--seed 1`, perché i duelli
(troll e ladro) dipendono dal caso. Le dieci `wait` prima della tana del ladro
servono proprio a far vincere il duello con questo seme.

```sh
test/verifica.sh zork1              # v3: ricompila, gioca, confronta
test/verifica.sh zork1 v5           # lo stesso, compilando in v5 (XZIP)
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
