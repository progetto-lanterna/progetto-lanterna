# Brief per il generatore di immagini: Zork III (Gemini / Nano Banana)

Stesso metodo di Zork II (`grafica/BRIEF-ZORK2.md`: come si usa la chat, regole, correzioni
utili). Cosa cambia:
- gli originali vanno in **`grafica/sorgenti/zork3/<luogo>.png`**, cioè nel repository
  **privato** `progetto-lanterna/originali`; le conversioni in `web/illustrazioni/zork3/`;
- **stile VGA, fino a 256 colori** (deciso il 26/12/2026): Zork I ha 32 colori, Zork II 64.
  Si converte con `pixelizza.py --tutto --gioco zork3`;
- **tono**: più ombre, più silenzio. Luoghi grandi, vuoti, antichi. Meno fiaba, niente ironia.

Regole che non cambiano: niente oggetti che si possono prendere (lanterna, spada, torcia,
chiave, forziere...), niente personaggi (la figura incappucciata, il vecchio, il marinaio, il
Signore del Sotterraneo), niente scritte leggibili, e nei prompt mai Zork, Infocom o le loro
confezioni.

## Messaggio iniziale

```
Ti chiederò una serie di illustrazioni per i luoghi di un'avventura testuale fantasy, ambientata nelle profondità di un antico impero sotterraneo ormai caduto. È l'ultimo capitolo di una trilogia: l'avventuriero è solo, i luoghi sono grandi, silenziosi e quasi vuoti.
Regole per tutte le immagini:
- Stile: illustrazione di un'avventura grafica per PC dei primi anni '90 (VGA, 256 colori), pixel art a bassa risoluzione (circa 320x180, pixel grandi e ben visibili), fondali dipinti a mano e ridotti in pixel, sfumature morbide, contorni scuri dove servono, poco dithering, nessun anti-aliasing. Non un'illustrazione moderna ad alta definizione, non pixel art liscia di oggi.
- Colori: tavolozza sobria, con pietre grigie, blu notte e verdi spenti, e un solo accento caldo per volta (torcia, fuoco, luce della lanterna).
- Formato orizzontale largo, 16:9. Lascia un po' di spazio sopra e sotto il soggetto principale, perché l'immagine verrà ritagliata.
- Nessun personaggio, nessuna creatura, nessuna scritta leggibile, nessun logo, nessuna cornice.
- Mostra solo il luogo, non oggetti sparsi che si potrebbero raccogliere.
- Atmosfera solenne, malinconica e misteriosa; inquietante sì, macabra mai.
- Se indico «luogo buio», la scena è illuminata solo dalla luce calda di una lanterna tenuta da chi guarda (la lanterna non si vede), e i bordi sfumano nell'oscurità. Se indico «luogo illuminato», la luce viene dal luogo stesso, come descritto.
Se allego immagini, usale come riferimento per l'atmosfera, non per il numero di colori.
Rispondi a ogni mia richiesta con una sola immagine, senza testo. Ora non generare niente: rispondi solo «Pronto».
```

## Elenco

61 immagini nuove per 89 luoghi, più le varianti. `[x]` quando l'originale c'è. Dopo «vale
anche per» ci sono i luoghi che useranno la stessa immagine (alias).

### Zona 1: l'incrocio e le gallerie (8)

- [x] `zork2-stair` Scala Infinita (illuminato)
- [x] `junction` Incrocio (buio)
- [x] `creepy-crawl` Cunicolo sinistro (buio)
- [x] `foggy-room` Stanza nebbiosa (buio)
- [x] `tight-squeeze` Strettoia (buio)
- [x] `rocky-room` Grotta di cristallo (illuminato)
- [x] `damp-passage` Passaggio umido (buio)
- [x] `dead-end` Vicolo cieco (buio)

### Zona 2: la Terra delle Ombre (5)

- [ ] `shadow-1` Estremità est, i sentieri nella roccia (buio)
- [ ] `shadow-2` Il muro di pietra sgretolato (buio)
- [ ] `shadow-3` Colline e ombre (buio); vale anche per `shadow-7`
- [ ] `shadow-5` Le sabbie mobili (buio); vale anche per `shadow-4`, `shadow-6`
- [ ] `shadow-8` La scogliera sull'oceano (buio)

### Zona 3: la scogliera e l'oceano (6)

- [ ] `clearing` Landa desolata (buio)
- [ ] `slope` Tornante (buio)
- [ ] `cliff` Scogliera, gli alberi al sole (illuminato)
- [ ] `cliff-ledge` Sporgenza della scogliera (illuminato)
- [ ] `cliff-base` Base della scogliera (illuminato)
- [ ] `flathead-ocean` Oceano Testapiatta (illuminato)

### Zona 4: il lago (6)

- [ ] `lake-shore` Riva del lago (illuminato)
- [ ] `on-lake` Nel lago (illuminato)
- [ ] `in-lake` Sott'acqua (illuminato)
- [ ] `far-shore` Riva ovest (illuminato)
- [ ] `south-shore` Riva sud (illuminato)
- [ ] `view-room` Vista Panoramica (illuminato)

### Zona 5: l'acquedotto (6)

- [ ] `dark-1` Luogo buio (buio); vale anche per `dark-2`
- [ ] `key-room` Stanza della chiave (illuminato)
- [ ] `aq-view` Vista sull'acquedotto (illuminato)
- [ ] `aq-1` Acquedotto (illuminato)
- [ ] `aq-2` Arcata alta (illuminato)
- [ ] `aq-3` Scivolo d'acqua (illuminato)

### Zona 6: il Museo Reale (11)

- [ ] `wide-hall` Sala reale (buio)
- [ ] `museum-ante` Grande porta (buio)
- [ ] `museum-entrance` Ingresso del museo (illuminato); vale anche per `mid-museum-entrance`
- [ ] `jewel-room` Sala dei gioielli (illuminato); vale anche per `mid-jewel-room`
- [ ] `tech-museum` Museo della Tecnologia (illuminato); vale anche per `mid-tech-museum`
- [ ] `cp-ante` Ingresso del Puzzle Reale (illuminato); vale anche per `mid-cp-ante`
- [ ] `cp` Stanza nel puzzle (illuminato)
- [ ] `cp-out` Stanza laterale (illuminato); vale anche per `mid-cp-out`
- [ ] `old-museum-entrance` Ingresso del museo, non finito (illuminato)
- [ ] `old-jewel-room` Sala dei gioielli, non finita (illuminato)
- [ ] `old-tech-museum` Museo della Tecnologia, non finito (illuminato)

### Zona 7: il corridoio degli specchi (8)

- [ ] `mstairs` Stanza delle incisioni (buio)
- [ ] `mr-ante` Stanza del pulsante (illuminato)
- [ ] `mreye` Stanza del raggio (illuminato)
- [ ] `mra` Corridoio (illuminato); vale anche per `mrb`, `mrc`
- [ ] `mrg` Corridoio dei Guardiani, le statue (illuminato); vale anche per `mrgw`, `mrge`
- [ ] `mrd` Corridoio, davanti alla grande porta (illuminato)
- [ ] `mraw` Stanza stretta (illuminato); vale anche per `mrae`, `mrbw`, `mrbe`, `mrcw`, `mrce`, `mrdw`, `mrde`
- [ ] `in-mirror` Dentro lo specchio (illuminato)

### Zona 8: il Sotterraneo (10)

- [ ] `front-door` Ingresso del Sotterraneo (illuminato)
- [ ] `behind-door` Corridoio stretto (illuminato)
- [ ] `south-corridor` Corridoio sud (illuminato)
- [ ] `east-corridor` Corridoio est (illuminato); specchiata per `west-corridor`
- [ ] `north-corridor` Corridoio nord (illuminato)
- [ ] `parapet` Parapetto (illuminato)
- [ ] `cell` Cella (illuminato)
- [ ] `prison-cell` Cella chiusa (illuminato)
- [ ] `good-cell` Cella con la porta di bronzo (illuminato)
- [ ] `nirvana` Tesoreria di Zork (illuminato)

### Zona 9: le vedute del tavolo (1 nuova)

Sono luoghi già visti nei primi due giochi: si riconvertono gli originali che ci sono già.

- [ ] `zork-iv` Altare sacrificale (illuminato, senza sangue né figure)
- da Zork I: `timber-room`, `ladder-top` (vale anche per `ladder-bottom`), `lower-shaft`,
  `machine-room`, `dead-end-5` (l'originale è `mine-1`)
- da Zork II: `room-8`

### Varianti possibili (si decidono strada facendo)

- `museum-ante`: la fenditura nella roccia dopo il terremoto
- `aq-2`: l'arcata crollata dopo il terremoto
- `key-room`: il tombino spostato
- `mstairs`: la porta segreta aperta
- `cliff` e `cliff-ledge`: la corda legata all'albero

---

## Zona 1: l'incrocio e le gallerie

Gallerie strette e umide, scavate nella roccia grigia. Quasi tutto è buio.

### [x] `zork2-stair`: Scala Infinita (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork2/zork3.png`, il pianerottolo da cui si scende
alla fine di Zork II.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: zork2-stair. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

I piedi di una scala immensa, scavata rozzamente nella roccia, vista dal basso: i gradini di pietra consumati salgono tortuosi, curvano e si perdono in alto nell'oscurità, tanto che la scala sembra infinita. Una luce misteriosa, fredda e tenue, arriva da ogni parte senza una sorgente visibile e getta sulle pareti strane ombre allungate, che non corrispondono a niente. In primo piano il pavimento di roccia, spoglio. Da un lato, in basso, si apre l'imbocco di un sentiero buio e tortuoso. È la stessa scala dell'immagine allegata, ma vista dal fondo: niente rune, niente linee verdi luminose, niente luce rossa. Il senso è quello di essere scesi molto in profondità e di non poter tornare indietro. Pavimento vuoto: nessun oggetto, nessuna lanterna.
```

### [x] `junction`: Incrocio (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/zork2-stair.png`. La roccia resta sempre,
la spada no (si può prendere): si vede solo la fessura.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: junction. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura.

Un incrocio di gallerie sotterranee, dove si incontrano quattro passaggi. Al centro, in primo piano, una grande roccia grigia e massiccia, alta fino al petto, con una stretta fessura verticale nella parte superiore: la fessura è vuota, non c'è conficcato niente. Dietro la roccia, sul fondo, una galleria diritta in fondo alla quale si distinguono appena, piccoli e lontani, i primi gradini di una scala di pietra, in una luce fredda e tenue. A sinistra si apre un sentiero più largo degli altri, che va verso uno spazio aperto e buio. A destra un passaggio angusto, basso e irregolare. La luce calda della lanterna di chi guarda illumina la roccia centrale e il pavimento intorno, e si spegne ai bordi. Nessuna spada, nessuna arma, nessun oggetto.
```

### [x] `creepy-crawl`: Cunicolo sinistro (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/junction.png`. Si guarda verso sud: est a
sinistra, sud in fondo, sud-ovest a destra; il nord è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: creepy-crawl. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura.

Un cunicolo basso, stretto e sinistro, visto da chi avanza quasi carponi: il punto di vista è vicino al pavimento e il soffitto di roccia incombe a poca distanza. Le pareti sono contorte e irregolari, con sporgenze e cavità scure che gettano ombre lunghe e inquietanti, senza formare volti o figure. Dal cunicolo partono tre passaggi: a sinistra una fenditura molto stretta, appena sufficiente per una persona; al centro, sul fondo, una galleria bassa in cui ristagna un velo sottile di nebbia grigia; a destra, in diagonale, un'apertura più ampia oltre la quale si intuisce soltanto un buio vasto e vuoto. La luce calda della lanterna di chi guarda illumina la roccia vicina e il pavimento, e si spegne presto. Nessuna creatura, nessun occhio nel buio, nessuna ragnatela, nessun osso, nessun oggetto.
```

### [x] `foggy-room`: Stanza nebbiosa (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/creepy-crawl.png`. Si guarda verso sud: il
sentiero largo in fondo, la Terra delle Ombre a destra (ovest); il nord è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: foggy-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura.

Un passaggio sotterraneo umido, pieno di una nebbia leggera. Veli sottili di nebbia grigio-azzurra galleggiano a mezz'aria e strisciano sul pavimento, ma lasciano vedere la roccia dietro. Le pareti sono bagnate e lucide, con gocce e piccole pozze d'acqua per terra che riflettono la luce. Al centro, un sentiero largo prosegue diritto verso il fondo e si perde nella nebbia, dove si intuisce appena un chiarore freddo e lontano. A destra la parete di roccia si interrompe in una grande apertura irregolare: fuori si vede un paesaggio cupo e spoglio di basse colline scure, quasi solo sagome, sotto un buio immenso senza cielo né stelle. La luce calda della lanterna di chi guarda si diffonde nella nebbia vicina e illumina il primo piano. Nessuna figura nella nebbia, nessuna creatura, nessun albero, nessun oggetto.
```

### [x] `tight-squeeze`: Strettoia (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/creepy-crawl.png`. Si guarda verso est: in
fondo i riflessi della Grotta di cristallo; l'ovest è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: tight-squeeze. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura. Niente caverna ad arco vista di fronte.

Un passaggio bassissimo e strettissimo nella roccia, visto da chi ci striscia dentro, con il punto di vista a pochi centimetri dal pavimento. Due enormi lastre di roccia quasi si toccano: quella del soffitto, inclinata, pesa su tutta la metà superiore dell'immagine e scende verso destra; il pavimento, ruvido e coperto di ghiaia, riempie la parte bassa. In mezzo resta solo una fessura orizzontale irregolare, larga e schiacciata, che si restringe andando verso il fondo. La fessura è l'unica via: nessun'altra apertura, nessun bivio. In fondo, piccolo e lontano, si vede uno spiraglio con un debole riflesso di luce colorata, azzurro, verde e viola, che sfiora appena i bordi della roccia. La luce calda della lanterna di chi guarda colpisce di striscio le lastre vicine e ne mette in risalto le asperità. Nessun cristallo visibile, nessuna mano, nessuna creatura, nessun oggetto.
```

### [x] `rocky-room`: Grotta di cristallo (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/tight-squeeze.png`. Si guarda verso sud: il
passaggio scavato in fondo, l'apertura della Strettoia a destra (ovest).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: rocky-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la luce viene dai cristalli e dai muschi, non c'è nessuna lanterna e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile e i colori del riflesso in fondo, non l'inquadratura.

Una grotta di una bellezza mozzafiato, alta e ampia come una sala. Dal pavimento si alzano possenti stalagmiti, alcune molto più alte di una persona, incrostate di cristalli che brillano e scintillano di tutti i colori dell'arcobaleno: rosso, arancio, giallo, verde, azzurro e viola. Tra le rocce crescono muschi fosforescenti verde-azzurri, che danno una luce morbida a tutta la grotta. Dall'alto cade un sottile rivolo d'acqua, che scorre lungo le rocce e bagna i muschi. Sul fondo, un po' a sinistra, parte un passaggio chiaramente scavato dall'uomo: squadrato, con pareti lisce e diritte, ben diverso dalla roccia naturale. A destra, in basso, c'è una piccola apertura naturale, bassa e stretta. I cristalli sono tutti attaccati alla roccia: nessuna gemma sciolta per terra, nessuna creatura, nessun oggetto.
```

### [x] `damp-passage`: Passaggio umido (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/foggy-room.png`. Si guarda verso est: i due
passaggi in fondo (nord-est a sinistra, est a destra), il canale scende da destra (sud) e
finisce contro le macerie a sinistra (nord); l'incrocio, a ovest, è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: damp-passage. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia bagnata e lo stile, non l'inquadratura e non la nebbia.

Una stanza sotterranea umidissima, con le pareti che gocciolano, attraversata da un vecchio canale di pietra costruito dall'uomo: una specie di scivolo largo circa tre metri e profondo uno, dal fondo arrotondato, fatto di blocchi squadrati, che un tempo portava acqua e ora è asciutto. Il canale entra in alto a destra, scende molto ripido nella stanza, la attraversa in primo piano da destra a sinistra e finisce contro un'apertura ad arco nella parete di sinistra, completamente ostruita da un'enorme frana di massi e detriti. Tutto il canale è coperto di muschi e licheni viscidi e lucidi, verde scuro e verde-giallastro, che non emettono luce. Sulla parete di fondo, oltre il canale, si aprono due gallerie naturali buie, vicine e quasi uguali: una a sinistra e una a destra. La luce calda della lanterna di chi guarda illumina il canale e la frana, e si spegne ai bordi. Nessuna acqua che scorre, nessun cristallo, nessuna creatura, nessun oggetto.
```

### [x] `dead-end`: Vicolo cieco (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/creepy-crawl.png`. Si guarda verso ovest,
dal fondo cieco: i due passaggi vicini sono a ovest (sinistra) e a nord-ovest (destra).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: dead-end. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura.

Il punto in cui due gallerie sotterranee finiscono insieme contro la roccia. Chi guarda è nell'angolo cieco, con la schiena alla parete, e vede partire davanti a sé i due passaggi, uno accanto all'altro, separati solo da un grosso sperone di roccia verticale, affilato come la prua di una nave, che sta al centro dell'immagine, vicino e in piena luce. Il passaggio di sinistra va diritto e si perde nel buio; quello di destra parte in diagonale e curva subito, così se ne vede solo l'inizio. Ai due lati dell'immagine le pareti di roccia sono compatte, molto vicine e senza aperture: lo spazio è piccolo e chiuso. Il pavimento è di terra e ghiaia, asciutto. La luce calda della lanterna di chi guarda illumina lo sperone e si spegne presto dentro i due passaggi. Nessun'altra uscita, nessuna muratura, nessuna creatura, nessun oggetto.
```

### [ ] `shadow-1`: Terra delle Ombre, estremità est (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/foggy-room.png` (l'apertura a destra dà su
questa terra). Si guarda verso est: pareti a picco a sinistra (nord e nord-est), i due
sentieri al centro (est) e a destra (sud-est). La figura incappucciata non si disegna: va e viene.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shadow-1. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile e il paesaggio di colline scure che si vede dall'apertura a destra. Qui siamo all'aperto dentro una caverna immensa: niente soffitto vicino, niente galleria intorno a chi guarda.

Il margine di una terra desolata e buia, dentro una caverna così grande che il soffitto non si vede. In primo piano, basse colline spoglie e tondeggianti, di terra grigio-violacea, tutte uguali, senza erba né alberi, con ombre lunghe e strane negli avvallamenti. Sullo sfondo la terra finisce contro imponenti pareti di roccia a picco, altissime, che si perdono in alto nel buio: a sinistra sono lisce e compatte, senza nessun passaggio. Due sentieri di terra battuta partono dal primo piano, si dividono fra le colline ed entrano nella roccia attraverso due aperture ben separate: una al centro, stretta e nera, e una a destra, più larga, da cui esce un filo di nebbia grigia. Colori spenti e freddi: grigio, viola scuro, blu notte. Una luce fredda e fioca, senza origine, fa appena distinguere i contorni delle colline e delle pareti; la luce calda della lanterna di chi guarda illumina solo il terreno in primo piano. Nessuna figura umana, nessuna sagoma incappucciata, nessun cielo, nessuna stella, nessuna luna, nessun oggetto.
```
