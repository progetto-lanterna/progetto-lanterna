# Illustrazioni dei luoghi

Note decise il 9/12/2026 dopo le prime prove su tre luoghi di Zork I (A ovest della
casa, Sentiero nella foresta, Dietro la casa).

## Come si fanno

1. **Schizzo con un generatore AI** (per ora Copilot Designer), tutto nella stessa chat
   per tenere lo stile coerente. Copilot da solo non fa vera pixel art (colori sfumati,
   pixel di misure diverse), ma va benissimo come base.
2. **Conversione in vera grafica 8-bit** con `web/grafica/pixelizza.py`: ritaglio 16:9 (320x180),
   risoluzione fissa, palette fissa e dithering. È questo passaggio che dà uno stile
   uguale a tutte le stanze.
3. **Ritocchi a mano** dove serve (PhotoCraft o Aseprite).
4. Prima di accettarla, l'immagine va confrontata con il testo del gioco. Esempio: la
   finestra "in un angolo" e "socchiusa" di Dietro la casa, e la casa deve essere la stessa
   in tutte le scene.

Nel NOTICE va scritto che le illustrazioni sono generate con l'AI e poi rielaborate.
Nei prompt non vanno mai citati Zork, Infocom o le loro confezioni.

## Prompt di stile (da incollare per primo in Copilot)

```
Per le prossime immagini usa sempre questo stile: illustrazione di un'avventura grafica
per home computer degli anni '80, pixel art a bassa risoluzione (circa 320x180, pixel
grandi e ben visibili), palette limitata di 16 colori, contorni neri un po' abbozzati
come uno schizzo, dithering per le sfumature, nessun anti-aliasing. Formato orizzontale largo, 16:9. Nessun
personaggio, nessuna scritta, nessun logo, nessuna cornice. Atmosfera misteriosa ma non cupa.
```

Per ogni luogo si descrive la scena partendo dal testo italiano del gioco, e si aggiungono
i dettagli che servono alla coerenza ("è la stessa casa a due piani della prima immagine").

## Stile Amiga, 16 bit (deciso il 19/12)

Fino al 18/12 la versione a colori era EGA (16 colori fissi, molto dithering). Dal 19/12,
dopo un confronto su sei luoghi, si passa allo stile Amiga: niente palette fissa, ogni
immagine sceglie i suoi colori (median cut) fra i 4096 della macchina (12 bit).
- **Zork III: VGA, fino a 256 colori** per immagine, scelti fra i 262144 della scheda (18 bit).
- **Zork I: 32 colori** (modo normale dell'Amiga). Riconvertite tutte dai sorgenti.
- **Zork II: 64 colori** (Extra Half-Brite, semplificato: 64 colori liberi).
- Dithering più leggero (forza 0.5), saturazione 1.2, contrasto 1.1. Le correzioni
  `colore.saturazione/contrasto` di `parametri.txt` erano per l'EGA e non valgono più;
  per l'Amiga si usa `amiga.chiave=valore`.
- Comando: `python web/grafica/pixelizza.py --tutto --gioco zork1` (o `zork2`, con
  sorgenti in `grafica/sorgenti/zork2/` e uscita in `web/illustrazioni/zork2/`).
- Peso: la versione a colori passa da circa 10 a circa 22 KB per luogo.
- La versione mono non cambia.

## Formato: 16:9 (deciso il 9/12)

Le prime prove erano 4:3 (320x240). Nel gioco, sopra la mappa, l'immagine toglieva
troppo spazio alla mappa, che per giocare conta di più. Si è passati a 16:9 (320x180),
come le strisce larghe sopra il testo delle avventure Magnetic Scrolls. Dai sorgenti 3:2
di Copilot si taglia solo un po' sopra e sotto. Nel gioco l'immagine usa al massimo il
40% dell'altezza della colonna quando sotto c'è la mappa: 2x o più se ci sta, altrimenti
la scala che riempie lo spazio.

## Luoghi bui (deciso il 9/12)

In Zork I 76 luoghi su 110 sono bui (senza ONBIT): il sottosuolo e la soffitta.
- **Con la lampada** (`LIT` = 1) si vede l'illustrazione del luogo, ma "alla luce della
  lanterna": il prompt chiede la scena illuminata solo dalla lanterna di chi guarda, e
  `pixelizza.py --tutto` scurisce i bordi in modo uniforme (opzione `lanterna`), da solo
  per i luoghi senza ONBIT (li legge da `giochi/zork1/1dungeon.zil`).
- **Al buio pesto** (`LIT` = 0) un'unica immagine, `_buio`: nero e due occhi inclinati che
  brillano. Disegnata a pixel da `web/grafica/buio.py`, niente AI. Il grue non viene
  mai mostrato, solo suggerito.
- Labirinto, vicoli ciechi e passaggi quasi uguali condividono le immagini (`alias.txt`).

## I 7 temi e le immagini

I temi del sito sono 7: Fosforo, Ambra, Carta, MS-DOS, C64, Amiga, Spectrum.
Per non moltiplicare le immagini si usano **due file per luogo**:

| File | Come si genera | Temi |
|------|----------------|------|
| `<luogo>-colore` | Zork I: `--palette amiga` (32 colori), Zork II: `--palette amiga64`; `--dither floyd --forza 0.5 --saturazione 1.2 --contrasto 1.1` | MS-DOS, C64, Amiga, Spectrum, Carta |
| `<luogo>-mono` | `--palette mono --larghezza 320 --dither floyd --forza 0.8 --contrasto 1.15` | Fosforo, Ambra (forse Carta) |

L'immagine mono ha solo 4 livelli, quindi il browser la colora con la palette del
tema (scambio di palette): verde o ambra, senza rifare il dithering. Più avanti si può
valutare una versione a colori dedicata per C64 o Spectrum, con le loro palette
(`--palette c64` / `zx`).

## Peso (misurato il 9/12 sulle tre prove)

- Immagine a colori 320x180: circa 15 KB in WebP lossless (a 320x240 erano 19 KB).
- Immagine mono 320x180: circa 9 KB in WebP lossless (a 320x240 erano 12 KB).
- Quindi circa 31 KB per luogo. Zork I ha 110 luoghi (circa 3,4 MB), Zork II 86, Zork III 35:
  tutta la trilogia sta intorno ai 7 MB.
- L'interprete in WebAssembly pesa 124 KB (45 KB compresso con gzip).

Le immagini vanno salvate alla risoluzione reale (320x180) e ingrandite dal browser con
`image-rendering: pixelated`, mai ingrandite nel file. Nella PWA il service worker **non**
deve precaricarle tutte: le scarica quando si entra nel luogo e poi le tiene in cache.
Così l'installazione resta leggera e il gioco funziona offline nei luoghi già visitati.
In alternativa si può offrire un pulsante "Scarica tutte le illustrazioni per giocare offline".

## Da fare

- Fatto il 9/12: `pixelizza.py --tutto` converte tutta la cartella nelle versioni
  `colore` e `mono` in WebP senza perdita a 320x180, con correzioni per singola
  immagine in `grafica/sorgenti/parametri.txt` (vedi `grafica/README.md`).
- Pannello illustrazione nella UI (su desktop: sopra la mappa), con scambio di palette
  per i temi mono e opzione per spegnerlo. Prima una prova con le tre immagini, per
  decidere come rende.
- Decidere se Carta usa `colore` o `mono` ricolorata in seppia (si vede nella prova).
- Mobile: da ragionare a parte; in alternativa grafica spenta di default.
- Immagini per i luoghi al buio e per gli oggetti che cambiano stato (la finestra aperta).
- Lista dei luoghi con il prompt di ciascuno (generata dai sorgenti ZIL).
