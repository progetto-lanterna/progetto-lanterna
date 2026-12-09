# Brief per il generatore di immagini (Copilot o un'altra AI)

Ogni chat nuova parte da zero: il generatore non ricorda né lo stile né la casa.
Quindi, ogni volta:

1. Incolla il **messaggio iniziale** qui sotto.
2. Allega le **immagini di riferimento** (i sorgenti in `grafica/sorgenti/`):
   - per le scene della casa: `west-of-house.png` e `east-of-house.png` (in `north-of-house`
     il comignolo è sul lato sbagliato, meglio non usarla come riferimento);
   - per la foresta: `path.png`.
   (Se il generatore non accetta allegati, basta il messaggio: la casa è descritta lì.)
3. Passa **un luogo alla volta**, con il suo prompt (elenco più sotto).
4. Salva l'immagine come `grafica/sorgenti/<luogo>.png` (oppure incollala a Claude dicendo
   il luogo: la salva, la converte e la confronta col testo del gioco).

Lo stile finale (16 colori, 320x180, dithering) lo dà `web/grafica/pixelizza.py`: per
questo si può cambiare generatore senza perdere l'uniformità. Conta soprattutto che la
scena sia giusta e coerente con le altre.

## Messaggio iniziale

```
Ti chiederò una serie di illustrazioni per i luoghi di un'avventura testuale fantasy.
Regole per tutte le immagini:
- Stile: illustrazione di un'avventura grafica per home computer degli anni '80, pixel art a bassa risoluzione (circa 320x180, pixel grandi e ben visibili), palette limitata di 16 colori, contorni neri un po' abbozzati come uno schizzo, dithering per le sfumature, nessun anti-aliasing.
- Formato orizzontale largo, 16:9. Lascia un po' di spazio sopra e sotto il soggetto principale, perché l'immagine verrà ritagliata.
- Nessun personaggio, nessuna scritta leggibile, nessun logo, nessuna cornice.
- Atmosfera misteriosa ma non cupa. Stessa luce e stessa palette in tutte le scene all'aperto (giorno, cielo leggermente velato), salvo indicazioni diverse.
- Mostra solo il luogo, non oggetti sparsi che si potrebbero raccogliere.
- La casa che compare in molte scene è sempre la stessa: una casa coloniale americana di legno bianco a due piani, tetto a due falde grigio scuro, persiane verde scuro, un comignolo di mattoni rossi sul lato corto a sud. La porta d'ingresso, sul lato ovest, è sbarrata da assi inchiodate. È circondata da un prato e, più in là, da una foresta di latifoglie e abeti.
Se allego immagini, usale come riferimento per la casa, la palette e lo stile.
Rispondi a ogni mia richiesta con una sola immagine.
```

## Luoghi da fare

Regola: niente oggetti che si possono prendere (il sacchetto e la bottiglia in cucina,
lampada e spada in soggiorno, il nido sull'albero…). Se il giocatore li raccoglie,
l'immagine li mostrerebbe ancora: gli oggetti li racconta il testo.

Ogni prompt è completo: si copia e si incolla così com'è, nella chat del notebook
(che ha già BRIEF.md e le immagini di riferimento). Spunta `[x]` quando l'immagine
è in `grafica/sorgenti/`.

Fatti: `west-of-house`, `path`, `east-of-house`, `north-of-house` (Copilot);
`south-of-house`, `kitchen`, `living-room`, `up-a-tree`, `grating-clearing`, `clearing`, `forest-1`, `cliff-middle`, `canyon-view`, `canyon-bottom`, `end-of-rainbow` (Gemini).

### [x] `kitchen`: Cucina (rifatta il 9/12; la canna fumaria resta un camino: Gemini non la fa scendere)

```
Prossimo luogo: kitchen. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

La cucina di una vecchia casa di campagna di legno. Al centro un tavolo di legno usato di recente per preparare da mangiare (qualche briciola, un tagliere), senza altri oggetti sopra. Sulla parete di destra una piccola finestra aperta, da cui entra la luce del giorno. Sulla parete di sinistra un passaggio senza porta verso un'altra stanza. In un angolo una scala di legno stretta che sale e sparisce nel buio. In un altro angolo l'apertura buia di una vecchia canna fumaria in mattoni anneriti, che scende verso il basso nel pavimento, come un pozzo stretto. Luce calda, interni in penombra.
```

### [x] `living-room`: Soggiorno

```
Prossimo luogo: living-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Il soggiorno di una vecchia casa di campagna di legno, arredato in stile antico. Al centro del pavimento c'è un grande tappeto orientale. Contro la parete di fondo una teca dei trofei in legno e vetro, vuota. Sulla parete di sinistra una vecchia porta di legno inchiodata, con sopra una fascia di strani segni in stile gotico, solo decorativi, nessuna lettera leggibile. Sulla destra un'apertura senza porta verso la cucina, da cui entra un po' di luce: attraverso l'apertura si intravede una cucina rustica, tutta in legno, con un tavolo di legno, senza nessun elemento moderno (niente lavello, piastrelle o pensili). Atmosfera silenziosa, polvere nell'aria.
```

### [x] `up-a-tree`: Su un albero

```
Prossimo luogo: up-a-tree. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Vista da un grande albero antico, a circa tre metri da terra, come se chi guarda fosse seduto fra i rami. In primo piano grossi rami nodosi e foglie; più in alto un ramo fuori portata. Sotto, fra le foglie, si vede un sentiero di terra battuta che passa ai piedi dell'albero, nella foresta. Luce del sole filtrata dalle foglie. Nessun nido e nessun uccello.
```

### [x] `grating-clearing`: Radura (a nord)

```
Prossimo luogo: grating-clearing. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una piccola radura chiusa da ogni lato da una foresta fitta e scura, che sembra impenetrabile. Il terreno è coperto di foglie secche e muschio. Un solo sentiero esce dalla radura verso chi guarda. Luce del giorno che scende dall'alto al centro della radura, circondata dall'ombra degli alberi.
```

### [x] `clearing`: Radura (a est)

```
Prossimo luogo: clearing. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una piccola radura luminosa lungo un sentiero ben tracciato che attraversa la foresta da sinistra a destra. Intorno, alberi di latifoglie e qualche abete. Nessun albero adatto per arrampicarsi, solo tronchi alti e lisci. Luce del giorno, cielo leggermente velato.
```

### [x] `forest-1`: Foresta

```
Prossimo luogo: forest-1. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una foresta fitta di latifoglie e abeti, con alberi in tutte le direzioni e nessun sentiero visibile. Sul lato destro, fra i tronchi, si vede in lontananza la luce del sole. Sottobosco di felci e radici. Atmosfera un po' disorientante, ma non cupa.
```

### [x] `canyon-view`: Vista sul canyon

```
Prossimo luogo: canyon-view. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Vista dal bordo ovest di un grande canyon. Sotto, un fiume impetuoso scorre in fondo alla gola. Dall'altra parte del canyon alte scogliere bianche, e dietro di loro grandi montagne dalla cima piatta. Lontano a sinistra, risalendo il canyon, una grande cascata con un arcobaleno; il fiume esce da una grande caverna buia. Alle spalle di chi guarda la foresta. Luce del giorno, vista ampia e spettacolare.
```

### [x] `cliff-middle`: Sporgenza rocciosa

```
Prossimo luogo: cliff-middle. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una stretta sporgenza di roccia a metà della parete di un canyon. Sotto, molto in basso, il fondo del canyon con il fiume. Sopra, la parete di roccia continua e sembra scalabile. In lontananza il flusso principale di una grande cascata si infila in una gola stretta e inaccessibile. Vertigine, luce del giorno.
```

### [x] `canyon-bottom`: Fondo del canyon

```
Prossimo luogo: canyon-bottom. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Il fondo di un canyon di roccia, ai piedi di pareti alte che forse si possono scalare. Più in basso scorre un ramo minore di una grande cascata, con acqua spumeggiante. Un sentiero stretto parte verso il fondo dell'immagine, lungo il fiume. Luce del giorno che arriva dall'alto, ombre fresche.
```

### [x] `end-of-rainbow`: Fine dell'arcobaleno

```
Prossimo luogo: end-of-rainbow. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una piccola spiaggia rocciosa lungo un fiume, poco a valle di una grande cascata. La spiaggia è stretta perché chiusa da alte scogliere bianche. Qui il canyon si apre e dall'alto entra la luce del sole. Sopra la cascata, a destra, un arcobaleno ampio e luminoso. Un sentiero stretto si allontana verso sinistra, tra le rocce.
```

Poi: la soffitta (`attic`) è il primo luogo buio, da decidere come trattarlo. `forest-2` e
`forest-3` usano l'immagine di `forest-1` (vedi `web/illustrazioni/alias.txt`).

## Correzioni utili

- Troppo moderno o troppo liscio: «più pixel art anni '80: pixel più grandi, meno colori, contorni neri».
- Scritte comparse nell'immagine: «togli ogni scritta, anche decorativa».
- Casa diversa dalle altre: «è la stessa casa delle immagini allegate: stessi colori, stesse persiane, stesso comignolo».
- Il generatore rifiuta o si blocca per il limite giornaliero: si continua il giorno dopo, o
  con un altro generatore, ripartendo dal messaggio iniziale.
