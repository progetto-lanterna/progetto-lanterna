# Illustrazioni dei luoghi

Note decise il 9/12/2026 dopo le prime prove su tre luoghi di Zork I (A ovest della
casa, Sentiero nella foresta, Dietro la casa).

## Come si fanno

1. **Schizzo con un generatore AI** (per ora Copilot Designer), tutto nella stessa chat
   per tenere lo stile coerente. Copilot da solo non fa vera pixel art (colori sfumati,
   pixel di misure diverse), ma va benissimo come base.
2. **Conversione in vera grafica 8-bit** con `web/grafica/pixelizza.py`: ritaglio 4:3,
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
per home computer degli anni '80, pixel art a bassa risoluzione (circa 320x200, pixel
grandi e ben visibili), palette limitata di 16 colori, contorni neri un po' abbozzati
come uno schizzo, dithering per le sfumature, nessun anti-aliasing. Formato 4:3. Nessun
personaggio, nessuna scritta, nessun logo, nessuna cornice. Atmosfera misteriosa ma non cupa.
```

Per ogni luogo si descrive la scena partendo dal testo italiano del gioco, e si aggiungono
i dettagli che servono alla coerenza ("è la stessa casa a due piani della prima immagine").

## I 7 temi e le immagini

I temi del sito sono 7: Fosforo, Ambra, Carta, MS-DOS, C64, Amiga, Spectrum.
Per non moltiplicare le immagini si usano **due file per luogo**:

| File | Come si genera | Temi |
|------|----------------|------|
| `<luogo>-colore` | `--palette ega --larghezza 320 --dither floyd --forza 0.8 --saturazione 1.8 --contrasto 1.15` | MS-DOS, C64, Amiga, Spectrum, Carta |
| `<luogo>-mono` | 4 livelli di grigio, 320x240, dither floyd | Fosforo, Ambra |

L'immagine mono ha solo 4 livelli, quindi il browser la colora con la palette del
tema (scambio di palette): verde o ambra, senza rifare il dithering. Più avanti si può
valutare una versione a colori dedicata per C64 o Spectrum, con le loro palette
(`--palette c64` / `zx`).

## Peso (misurato il 9/12 sulle tre prove)

- Immagine a colori 320x240: circa 19 KB in WebP lossless (28 KB in PNG indicizzato).
- Immagine mono 320x240: circa 12 KB in WebP lossless (16 KB in PNG).
- Quindi circa 31 KB per luogo. Zork I ha 110 luoghi (circa 3,4 MB), Zork II 86, Zork III 35:
  tutta la trilogia sta intorno ai 7 MB.
- L'interprete in WebAssembly pesa 124 KB (45 KB compresso con gzip).

Le immagini vanno salvate alla risoluzione reale (320x240) e ingrandite dal browser con
`image-rendering: pixelated`, mai ingrandite nel file. Nella PWA il service worker **non**
deve precaricarle tutte: le scarica quando si entra nel luogo e poi le tiene in cache.
Così l'installazione resta leggera e il gioco funziona offline nei luoghi già visitati.
In alternativa si può offrire un pulsante "Scarica tutte le illustrazioni per giocare offline".

## Da fare

- Aggiungere a `pixelizza.py` l'uscita mono (4 livelli) e il salvataggio in WebP a
  risoluzione reale. Generazione in blocco di tutta la cartella sorgenti.
- Cartella degli originali AI (`grafica/sorgenti/`, fuori dal sito) e delle uscite (`web/illustrazioni/`).
- Pannello illustrazione nella UI, con scambio di palette per i temi mono e opzione per spegnerlo.
- Lista dei luoghi con il prompt di ciascuno (generata dai sorgenti ZIL).
