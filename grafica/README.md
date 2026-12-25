# Grafica: prompt per Copilot e convertitore 8-bit

Le decisioni generali (7 temi, due file per luogo, peso, PWA) sono in `docs/GRAFICA.md`.
Qui ci sono gli strumenti pratici.

## Cartelle

Gli originali in alta risoluzione (`grafica/sorgenti/`) non sono pubblici: stanno in un
repository privato, clonato in quella cartella. Il sito si costruisce anche senza: servono
solo per rifare le conversioni.

- `grafica/sorgenti/<luogo>.png`: immagine originale del generatore AI (1536x1024).
  Il nome è quello ZIL del luogo, in minuscolo (WEST-OF-HOUSE → `west-of-house`).
- `grafica/sorgenti/parametri.txt`: correzioni per singola immagine (es. il ritaglio).
- `web/illustrazioni/alias.txt`: luoghi quasi uguali che usano l'immagine di un altro
  (es. `forest-2 forest-1`).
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

### Prompt pronti per i prossimi luoghi

Sono in **`grafica/BRIEF.md`**, insieme al messaggio iniziale da incollare in ogni chat
nuova (stile, regole, descrizione fissa della casa) e alle immagini da allegare come
riferimento. Va bene per Copilot e per qualunque altro generatore.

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
| `--luminosita` | `1.0` | gamma: sopra 1 schiarisce le ombre senza bruciare le luci, per le immagini già molto scure (es. `reservoir-south` 1.6) |
| `--aspetto` | `16:9` | formato dell'immagine (es. `4:3`) |
| `--lanterna` | `0` | effetto lanterna per i luoghi bui (0..1): bordi che sfumano nel nero. Con `--tutto` vale 1 da solo per i luoghi senza ONBIT (`--zil`), salvo `lanterna=0` in `parametri.txt` |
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
