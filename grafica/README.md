# Grafica: prompt per Copilot e convertitore 8-bit

Le decisioni generali (7 temi, due file per luogo, peso, PWA) sono in `docs/GRAFICA.md`.
Qui ci sono gli strumenti pratici.

## Cartelle

- `grafica/sorgenti/<luogo>.png`: immagine originale del generatore AI (1536x1024).
  Il nome è quello ZIL del luogo, in minuscolo (WEST-OF-HOUSE → `west-of-house`).
- `grafica/sorgenti/parametri.txt`: correzioni per singola immagine (es. il ritaglio).
- `web/illustrazioni/<luogo>-<versione>.webp`: le conversioni 320x180 (16:9) usate dal sito,
  in WebP senza perdita. Versioni: `colore` (EGA, 16 colori) e `mono` (4 livelli di
  grigio, che il sito ricolora con i colori del tema).

## Prompt per Copilot (Designer)

Si lavora sempre nella **stessa chat**, così lo stile resta coerente. Prima si incolla lo
stile, poi una scena alla volta. Se il risultato viene troppo "moderno", conviene tradurre
il prompt in inglese.

### Stile (da incollare per primo)

```
Per le prossime immagini usa sempre questo stile: illustrazione di un'avventura grafica per home computer degli anni '80, pixel art a bassa risoluzione (circa 320x180, pixel grandi e ben visibili), palette limitata di 16 colori, contorni neri un po' abbozzati come uno schizzo, dithering per le sfumature, nessun anti-aliasing. Formato orizzontale largo, 16:9. Nessun personaggio, nessuna scritta, nessun logo, nessuna cornice. Atmosfera misteriosa ma non cupa. Lascia un po' di spazio sopra e sotto il soggetto principale.
```

### west-of-house: A ovest della casa

```
Un campo aperto erboso. Sulla destra c'è una casa bianca di legno a due piani, in stile coloniale americano, con la porta d'ingresso sbarrata da assi inchiodate. In primo piano a sinistra c'è una piccola cassetta delle lettere su un palo. Intorno, il margine di una foresta. Luce del giorno, cielo leggermente velato.
```

### path: Sentiero nella foresta (il grande albero)

```
Un sentiero che si snoda in una foresta poco illuminata e corre verso chi guarda. Sul bordo del sentiero c'è un albero particolarmente grande e antico, con alcuni rami bassi a cui ci si potrebbe arrampicare. La luce filtra a chiazze tra le foglie.
```

### east-of-house: Dietro la casa (la finestra)

```
Il retro della stessa casa bianca di legno. In un angolo della parete c'è una piccola finestra socchiusa, l'unica apertura. Un sentiero parte dalla casa e porta verso est, dentro la foresta. Stessa luce e stessa palette delle immagini precedenti.
```

Correzione usata per la versione buona:

```
È la stessa casa a due piani della prima immagine, vista da dietro. La piccola finestra è nell'angolo in basso a destra della parete, senza persiane, socchiusa: si vede chiaramente che è un po' aperta.
```

### Prompt pronti per i prossimi luoghi (9/12)

Fatto: `north-of-house`. Copilot ha un limite giornaliero di immagini: i seguenti sono
ancora da generare. In una chat nuova: prima lo stile, poi allegare `west-of-house`
come riferimento (o descrivere la casa: coloniale americana bianca di legno a due piani,
tetto grigio, persiane verde scuro, comignolo di mattoni su un lato corto).
Niente oggetti che si possono prendere (lampada, spada, nido, sacco, foglie della grata).

- `south-of-house`: Il lato sud della stessa casa bianca di legno a due piani. Nessuna porta, tutte le finestre sbarrate da assi inchiodate. Davanti alla casa un po' di prato, e intorno il margine della foresta. Il sole è più alto e più caldo che nelle altre scene, le ombre sono corte. Stessa palette.
- `kitchen`: L'interno della cucina della stessa casa, una vecchia cucina di campagna in legno. Al centro un tavolo di legno usato di recente per preparare da mangiare (briciole, un tagliere), ma senza oggetti sopra. Sulla parete di destra una piccola finestra aperta, da cui entra la luce del giorno. Sul fondo, un passaggio verso un'altra stanza; in un angolo una scala di legno stretta che sale nel buio, e la bocca annerita di una vecchia canna fumaria. Luce calda, interni in penombra.
- `living-room`: Il soggiorno della stessa casa, arredato in stile antico. Al centro del pavimento c'è un grande tappeto orientale. Contro una parete una teca dei trofei in legno e vetro, vuota. Sulla parete di sinistra una vecchia porta di legno inchiodata, con sopra una strana scritta in caratteri gotici (illeggibile, solo decorativa). Sulla destra un'apertura verso la cucina, da cui entra un po' di luce. Atmosfera silenziosa, polvere nell'aria.
- `up-a-tree`: Vista dall'alto di un grande albero antico, a circa tre metri da terra, come se chi guarda fosse seduto fra i rami. In primo piano grossi rami nodosi e foglie; più in alto un ramo fuori portata. Sotto, fra le foglie, si vede il sentiero della foresta che passa ai piedi dell'albero. Luce del sole filtrata dalle foglie, stessa palette dell'immagine del sentiero.
- `grating-clearing`: Una piccola radura chiusa da ogni lato da una foresta fitta e scura, che sembra impenetrabile. Il terreno è coperto di foglie secche e muschio. Un solo sentiero esce dalla radura verso chi guarda. Luce del giorno che scende dall'alto, al centro della radura, circondata dall'ombra degli alberi.

Dopo: radura a est (`clearing`), foresta (`forest-1`, forse una sola immagine per
le foreste simili), canyon (`canyon-view`, `cliff-middle`, `canyon-bottom`,
`end-of-rainbow`). Primo luogo buio: la soffitta (`attic`).

### Regole per i nuovi luoghi

- Si parte dal testo italiano del luogo (`LDESC` e routine in `giochi/zork1/1dungeon.zil` e
  `1actions.zil`), e si descrive solo ciò che il giocatore vede all'arrivo.
- Si aggiungono i riferimenti di coerenza ("la stessa casa della prima immagine").
- Prima di accettare l'immagine la si confronta con il testo: posizione e stato degli
  oggetti (aperto/chiuso), numero di piani, direzioni.
- Mai citare Zork, Infocom o le loro confezioni.

## Il convertitore: `web/grafica/pixelizza.py`

Richiede Python 3, Pillow e numpy (`pip install pillow numpy`).

### Uso normale: tutta la cartella

```
python web/grafica/pixelizza.py --tutto
```

Converte ogni immagine di `grafica/sorgenti/` nelle due versioni per il sito,
`web/illustrazioni/<luogo>-colore.webp` e `<luogo>-mono.webp`, con i parametri fissi:

| Versione | Parametri |
|----------|-----------|
| `colore` | `--palette ega --larghezza 320 --dither floyd --forza 0.8 --saturazione 1.8 --contrasto 1.15` |
| `mono`   | `--palette mono --larghezza 320 --dither floyd --forza 0.8 --contrasto 1.15` |

Circa 2 secondi per luogo. Le correzioni per una sola immagine vanno in
`grafica/sorgenti/parametri.txt`, una riga per luogo:

```
west-of-house ritaglio=0.5,0.3      # taglia più sotto che sopra (il comignolo è in alto)
path mono.contrasto=1.3             # solo per la versione mono
```

### Una sola immagine (prove)

```
python web/grafica/pixelizza.py ingresso.png uscita.webp [opzioni]
```

| Opzione | Default | Cosa fa |
|---------|---------|---------|
| `--palette` | `ega` | `ega`, `c64`, `zx` (16/15 colori), `mono` (4 grigi), `ambra`, `fosforo`, `carta` (4 livelli già colorati, per anteprime) |
| `--larghezza` | `320` | larghezza in pixel reali. L'altezza segue `--aspetto` (320 → 180) |
| `--dither` | `floyd` | `floyd` (Floyd-Steinberg, più naturale), `bayer` (retino regolare), `nessuno` |
| `--forza` | `0.8` | intensità del dithering (0 = nessuno, 1 = pieno) |
| `--saturazione` | `1.0` | aumenta i colori prima della conversione (serve con EGA) |
| `--contrasto` | `1.0` | aumenta il contrasto prima della conversione |
| `--aspetto` | `16:9` | formato dell'immagine (es. `4:3`) |
| `--ritaglio` | `0.5` | centro del ritaglio, da 0 (sinistra) a 1 (destra); `X,Y` per il verticale |
| `--scala` | `1` | ingrandimento a pixel netti, solo per anteprime. Sul sito ingrandisce il browser (`image-rendering: pixelated`) |

L'uscita è sempre a palette: `.webp` senza perdita oppure `.png` indicizzato.

Cosa fa, in ordine:
1. Regola saturazione e contrasto.
2. Ritaglia nel formato scelto, 16:9 di default (le immagini di Copilot sono 3:2), nel punto scelto con `--ritaglio`.
3. Riduce alla risoluzione scelta (Lanczos).
4. Per le palette mono passa alla luminosità e la normalizza su tutta la gamma.
5. Sceglie per ogni pixel il colore più vicino della palette (distanza pesata sulla
   percezione: 30% rosso, 59% verde, 11% blu), con il dithering scelto.

Con i parametri di prima il risultato è identico pixel per pixel alle prove del 9/12
(verificato su `west-of-house-colore` ed `east-of-house-fosforo`).

### Prove fatte

- C64 a 160x120 con dither floyd 0.75, saturazione 1.3 e contrasto 1.1: bell'effetto
  "pixel grosso", ma i dettagli piccoli (la finestra) si perdono.
- WebP: `method=6` risparmia circa 1 KB per immagine ma impiega 4-7 secondi invece di
  0,05. Si usa `method=4`.
- PNG indicizzato: circa 30 KB a colori e 15 KB mono, contro 20 e 12 del WebP.
