# Grafica: prompt per Copilot e convertitore 8-bit

Le decisioni generali (7 temi, due file per luogo, peso, PWA) sono in `docs/GRAFICA.md`.
Qui ci sono gli strumenti pratici.

## Cartelle

- `grafica/sorgenti/<luogo>.png`: immagine originale del generatore AI (1536x1024).
  Il nome è quello ZIL del luogo, in minuscolo (WEST-OF-HOUSE → `west-of-house`).
- `web/illustrazioni/<luogo>-<variante>.png`: le conversioni 320x240 usate dal sito.
  Varianti: `colore`, `fosforo`, `ambra`, `carta`.

## Prompt per Copilot (Designer)

Si lavora sempre nella **stessa chat**, così lo stile resta coerente. Prima si incolla lo
stile, poi una scena alla volta. Se il risultato viene troppo "moderno", conviene tradurre
il prompt in inglese.

### Stile (da incollare per primo)

```
Per le prossime immagini usa sempre questo stile: illustrazione di un'avventura grafica per home computer degli anni '80, pixel art a bassa risoluzione (circa 320x200, pixel grandi e ben visibili), palette limitata di 16 colori, contorni neri un po' abbozzati come uno schizzo, dithering per le sfumature, nessun anti-aliasing. Formato 4:3. Nessun personaggio, nessuna scritta, nessun logo, nessuna cornice. Atmosfera misteriosa ma non cupa.
```

### west-of-house: A ovest della casa

```
Un campo aperto erboso. Sulla destra c'è una casa bianca di legno a due piani, in stile coloniale americano, con la porta d'ingresso sbarrata da assi inchiodate. In primo piano a sinistra c'è una piccola cassetta delle lettere su un palo. Intorno, il margine di una foresta. Luce del giorno, cielo leggermente velato.
```

### path: Sentiero nella foresta (il grande albero)

```
Un sentiero che si snoda in una foresta poco illuminata e corre verso chi guarda. Sul bordo del sentiero c'è un albero particolarmente grande e antico, con alcuni rami bassi a cui ci si potrebbe arrampicare. In alto, tra i rami, si intravede appena un nido. La luce filtra a chiazze tra le foglie.
```

### east-of-house: Dietro la casa (la finestra)

```
Il retro della stessa casa bianca di legno. In un angolo della parete c'è una piccola finestra socchiusa, l'unica apertura. Un sentiero parte dalla casa e porta verso est, dentro la foresta. Stessa luce e stessa palette delle immagini precedenti.
```

Correzione usata per la versione buona:

```
È la stessa casa a due piani della prima immagine, vista da dietro. La piccola finestra è nell'angolo in basso a destra della parete, senza persiane, socchiusa: si vede chiaramente che è un po' aperta.
```

### Regole per i nuovi luoghi

- Si parte dal testo italiano del luogo (`LDESC` e routine in `giochi/zork1/1dungeon.zil` e
  `1actions.zil`), e si descrive solo ciò che il giocatore vede all'arrivo.
- Si aggiungono i riferimenti di coerenza ("la stessa casa della prima immagine").
- Prima di accettare l'immagine la si confronta con il testo: posizione e stato degli
  oggetti (aperto/chiuso), numero di piani, direzioni.
- Mai citare Zork, Infocom o le loro confezioni.

## Il convertitore: `web/grafica/pixelizza.py`

Richiede Python 3, Pillow e numpy (`pip install pillow numpy`).

```
python web/grafica/pixelizza.py ingresso.png uscita.png [opzioni]
```

| Opzione | Default | Cosa fa |
|---------|---------|---------|
| `--palette` | `c64` | `c64`, `ega`, `zx` (16/15 colori), `ambra`, `fosforo`, `carta` (4 livelli) |
| `--larghezza` | `160` | larghezza in pixel reali. L'altezza segue il formato 4:3 (320 → 240) |
| `--dither` | `bayer` | `floyd` (Floyd-Steinberg, più naturale), `bayer` (retino regolare), `nessuno` |
| `--forza` | `0.6` | intensità del dithering (0 = nessuno, 1 = pieno) |
| `--saturazione` | `1.0` | aumenta i colori prima della conversione (serve con EGA) |
| `--contrasto` | `1.0` | aumenta il contrasto prima della conversione |
| `--scala` | `4` | ingrandimento finale a pixel netti. Per il sito usare `1`: ingrandisce il browser con `image-rendering: pixelated` |

Cosa fa, in ordine:
1. Regola saturazione e contrasto.
2. Ritaglia al centro in formato 4:3 (le immagini di Copilot sono 3:2).
3. Riduce alla risoluzione scelta (Lanczos).
4. Per le palette mono (ambra, fosforo, carta) passa alla luminosità e la normalizza
   su tutta la gamma.
5. Sceglie per ogni pixel il colore più vicino della palette (distanza pesata sulla
   percezione: 30% rosso, 59% verde, 11% blu), con il dithering scelto.
6. Ingrandisce a pixel netti di `--scala` volte.

### Parametri usati per le illustrazioni (9/12/2026)

```
# colore (MS-DOS, C64, Amiga, Spectrum)
python web/grafica/pixelizza.py grafica/sorgenti/X.png web/illustrazioni/X-colore.png  --palette ega     --larghezza 320 --dither floyd --forza 0.8 --saturazione 1.8 --contrasto 1.15 --scala 1
# fosforo verde
python web/grafica/pixelizza.py grafica/sorgenti/X.png web/illustrazioni/X-fosforo.png --palette fosforo --larghezza 320 --dither floyd --forza 0.8 --contrasto 1.1 --scala 1
# ambra
python web/grafica/pixelizza.py grafica/sorgenti/X.png web/illustrazioni/X-ambra.png   --palette ambra   --larghezza 320 --dither floyd --forza 0.8 --contrasto 1.2 --scala 1
# carta (seppia)
python web/grafica/pixelizza.py grafica/sorgenti/X.png web/illustrazioni/X-carta.png   --palette carta   --larghezza 320 --dither floyd --forza 0.8 --contrasto 1.1 --scala 1
```

Altre prove fatte: C64 a 160x120 con dither floyd 0.75, saturazione 1.3 e contrasto 1.1.
Ha un bell'effetto "pixel grosso", ma i dettagli piccoli (la finestra) si perdono.

### Da migliorare (vedi anche `docs/GRAFICA.md`)

- Salvataggio in PNG indicizzato o WebP lossless (ora è PNG RGB, circa 30-40 KB; indicizzato circa 16-28 KB).
- Un'unica uscita mono, con lo scambio di palette fatto nel browser.
- Modalità a cartella: converte tutto `grafica/sorgenti/` con i parametri qui sopra.
