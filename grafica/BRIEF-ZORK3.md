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

60 immagini nuove per 89 luoghi, più le varianti. `[x]` quando l'originale c'è. Dopo «vale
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

- [x] `shadow-1` Estremità est, i sentieri nella roccia (buio)
- [x] `shadow-2` Il muro di pietra sgretolato (buio)
- [x] `shadow-3` Colline e ombre (buio); vale anche per `shadow-7`
- [x] `shadow-5` Le sabbie mobili (buio); vale anche per `shadow-4`, `shadow-6`
- [x] `shadow-8` La scogliera sull'oceano (buio)

### Zona 3: la scogliera e l'oceano (6)

- [x] `clearing` Landa desolata (buio)
- [x] `slope` Tornante (buio)
- [x] `cliff` Scogliera, gli alberi al sole (illuminato)
- [x] `cliff-ledge` Sporgenza della scogliera (illuminato)
- [x] `cliff-base` Base della scogliera (illuminato)
- [x] `flathead-ocean` Oceano Testapiatta (illuminato), più la variante `flathead-ocean-nave`

### Zona 4: il lago (6)

- [x] `lake-shore` Riva del lago (illuminato)
- [x] `on-lake` Nel lago (illuminato)
- [x] `in-lake` Sott'acqua (illuminato)
- [x] `far-shore` Riva ovest (illuminato)
- [x] `south-shore` Riva sud (illuminato)
- [x] `view-room` Vista Panoramica (illuminato)

### Zona 5: l'acquedotto (5)

- `dark-1` e `dark-2` Luogo buio: **niente immagine**. Ci si arriva solo a nuoto, e il lago spegne
  lanterna e torcia: si vede sempre l'immagine del buio (`_buio`)
- [x] `key-room` Stanza della chiave (illuminato)
- [x] `aq-view` Vista sull'acquedotto (illuminato)
- [x] `aq-1` Acquedotto (illuminato)
- [x] `aq-2` Arcata alta (illuminato)
- [x] `aq-3` Scivolo d'acqua (illuminato)

### Zona 6: il Museo Reale (11)

- [x] `wide-hall` Sala reale (buio)
- [x] `museum-ante` Grande porta (buio)
- [x] `museum-entrance` Ingresso del museo (illuminato); vale anche per `mid-museum-entrance`
- [x] `jewel-room` Sala dei gioielli (illuminato); vale anche per `mid-jewel-room`
- [x] `tech-museum` Museo della Tecnologia (illuminato); vale anche per `mid-tech-museum`
- [x] `cp-ante` Ingresso del Puzzle Reale (illuminato); `mid-cp-ante` usa la variante `cp-ante-bloccato`
- [x] `cp` Stanza nel puzzle (illuminato)
- [x] `cp-out` Stanza laterale (illuminato); vale anche per `mid-cp-out`
- [x] `old-museum-entrance` Ingresso del museo, non finito (illuminato)
- [x] `old-jewel-room` Sala dei gioielli, non finita (illuminato)
- [x] `old-tech-museum` Museo della Tecnologia, non finito (illuminato)

### Zona 7: il corridoio degli specchi (8)

- [x] `mstairs` Stanza delle incisioni (buio)
- [x] `mr-ante` Stanza del pulsante (illuminato)
- [x] `mreye` Stanza del raggio (illuminato)
- [x] `mra` Corridoio (illuminato); vale anche per `mrb`. `mrc` è la stessa con i Guardiani in lontananza, montati da noi
- [x] `mrg` Corridoio dei Guardiani, le statue (illuminato); vale anche per `mrgw`, `mrge`
- [x] `mrd` Corridoio, davanti alla grande porta (illuminato)
- [x] `mraw` Stanza stretta (illuminato); vale anche per `mrbw`, `mrcw`, `mrdw`; ribaltata (`mrae`) per `mrbe`, `mrce`, `mrde`
- [x] `in-mirror` Dentro lo specchio (illuminato)

### Zona 8: il Sotterraneo (10)

- [x] `front-door` Ingresso del Sotterraneo (illuminato)
- [x] `behind-door` Corridoio stretto (illuminato)
- [x] `south-corridor` Corridoio sud (illuminato)
- [x] `east-corridor` Corridoio est (illuminato); specchiata per `west-corridor`
- [x] `north-corridor` Corridoio nord (illuminato)
- [x] `parapet` Parapetto (illuminato)
- [x] `cell` Cella (illuminato)
- [x] `prison-cell` Cella chiusa (illuminato)
- [x] `good-cell` Cella con la porta di bronzo (illuminato)
- [x] `nirvana` Tesoreria di Zork (illuminato)

### Zona 9: le vedute del tavolo (1 nuova)

Sono luoghi già visti nei primi due giochi: si riconvertono gli originali che ci sono già.

- [x] `zork-iv` Altare sacrificale (illuminato, senza sangue né figure)
- [x] da Zork I: `timber-room`, `ladder-top` (vale anche per `ladder-bottom`), `lower-shaft`,
  `machine-room`, `dead-end-5` (l'originale è `mine-1`)
- [x] da Zork II: `room-8`

### Varianti possibili (si decidono strada facendo)

- [x] `museum-ante-fenditura`: la fenditura nella roccia dopo il terremoto (`CLEFT-FLAG`)
- [x] `aq-2-crollata`: l'arcata crollata dopo il terremoto
- [x] `key-room-aperta`: il tombino spostato (`COVER-MOVED`)
- [x] `museum-entrance-chiusa`: la porta di legno chiusa (`!WOODEN-DOOR:OPENBIT`). Gemini ridisegnava la stanza: porta chiusa montata da noi sull'immagine originale
- [x] `cp-ante-bloccato`: il buco chiuso dall'arenaria (`CPBLOCK-FLAG`; vale anche per `mid-cp-ante`)
- [x] `cp-out-aperta`: la porta d'acciaio aperta (`CP-FLAG`)
- `jewel-room` senza gabbia (`CAGE:INVISIBLE`): riusa `old-jewel-room`
- Attenzione: `alias.txt` non copia le varianti. Le righe di `varianti.txt` vanno ripetute per i luoghi
  `mid-*`; per `mid-cp-ante` l'immagine è sempre quella col buco bloccato
- [x] `mstairs-aperta`: la porta segreta aperta (`SECRET-DOOR:OPENBIT`)
- [x] `mra-specchio`: lo specchio a nord (`mra MLOC=MRB`, `mrb MLOC=MRC`, `mrc MLOC=MRG`)
- [x] `mreye-specchio`: lo stesso specchio montato da noi su `mreye` (`MLOC=MRA`)
- [x] `south-corridor-bronzo`: la porta di bronzo nella parete nord (`LCELL=4`)
- [x] `cliff-corda`: la corda legata all'albero (`ROPE-FLAG`, vera fin dall'inizio)
- [x] `cliff-ledge-corda`: la corda che penzola dall'alto (`ROPE-FLAG`)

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

### [x] `shadow-1`: Terra delle Ombre, estremità est (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/foggy-room.png` (l'apertura a destra dà su
questa terra). Si guarda verso est: pareti a picco a sinistra (nord e nord-est), i due
sentieri al centro (est) e a destra (sud-est). La figura incappucciata non si disegna: va e viene.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shadow-1. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile e il paesaggio di colline scure che si vede dall'apertura a destra. Qui siamo all'aperto dentro una caverna immensa: niente soffitto vicino, niente galleria intorno a chi guarda.

Il margine di una terra desolata e buia, dentro una caverna così grande che il soffitto non si vede. In primo piano, basse colline spoglie e tondeggianti, di terra grigio-violacea, tutte uguali, senza erba né alberi, con ombre lunghe e strane negli avvallamenti. Sullo sfondo la terra finisce contro imponenti pareti di roccia a picco, altissime, che si perdono in alto nel buio: a sinistra sono lisce e compatte, senza nessun passaggio. Due sentieri di terra battuta partono dal primo piano, si dividono fra le colline ed entrano nella roccia attraverso due aperture ben separate: una al centro, stretta e nera, e una a destra, più larga, da cui esce un filo di nebbia grigia. Colori spenti e freddi: grigio, viola scuro, blu notte. Una luce fredda e fioca, senza origine, fa appena distinguere i contorni delle colline e delle pareti; la luce calda della lanterna di chi guarda illumina solo il terreno in primo piano. Nessuna figura umana, nessuna sagoma incappucciata, nessun cielo, nessuna stella, nessuna luna, nessun oggetto.
```

### [x] `shadow-2`: Terra delle Ombre, il muro sgretolato (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/shadow-1.png`. Si guarda verso nord: il muro
costruito dall'uomo attraversa tutta l'immagine, la breccia è al centro (nord, verso la Landa
desolata), il muro è intatto a sinistra (nord-ovest) e a destra (nord-est). Le colline a ovest e
a sud sono ai lati e alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shadow-2. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo le colline, i colori e lo stile, non l'inquadratura, non le pareti di roccia naturale e non i sentieri.

La stessa terra desolata e buia, dentro una caverna così grande che il soffitto non si vede, ma vista davanti al suo confine. Un massiccio muro di pietra costruito dall'uomo in tempi antichissimi attraversa tutta l'immagine da un bordo all'altro, visto quasi di fronte: è molto più alto di una persona, fatto di enormi blocchi squadrati, consumati e corrosi, con crepe e giunture irregolari. Al centro, in un solo punto, il muro si è sgretolato: c'è una breccia dai bordi frastagliati, aperta fino a terra e larga abbastanza da passarci, con un cumulo di blocchi caduti e macerie ai due lati. Attraverso la breccia si intravede una zona piatta, brulla e buia, e un velo sottile di nebbia grigia che striscia fra le macerie. A sinistra e a destra della breccia il muro è intatto, senza altre aperture, e si perde nell'oscurità. In primo piano e ai lati, basse colline ondulate e spoglie, di terra grigio-violacea, con ombre lunghe negli avvallamenti. Colori spenti e freddi: grigio, viola scuro, blu notte. Una luce fredda e fioca, senza origine, fa distinguere bene i blocchi del muro, non troppo scuri; la luce calda della lanterna di chi guarda illumina il terreno in primo piano e sfiora le macerie. Nessuna torre, nessuna porta, nessuna incisione, nessuna figura umana, nessuna sagoma incappucciata, nessun albero, nessun cielo, nessuna stella, nessun oggetto.
```

### [x] `shadow-3`: Terra delle Ombre, colline e ombre (buio: lanterna)

Vale anche per `shadow-7`. Riferimento da allegare: `grafica/sorgenti/zork3/shadow-1.png`. Si
guarda verso sud: solo colline in ogni direzione, nessun confine, nessun sentiero (la discesa di
`shadow-7` verso l'oceano è a ovest e non si mostra). In alto, il soffitto della caverna nella nebbia.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shadow-3. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo le colline, i colori e lo stile, non l'inquadratura, non le pareti di roccia e non i sentieri.

Il cuore di una terra desolata e buia, dentro una caverna immensa, visto dalla cima di una bassa collina. Dolci colline spoglie e tondeggianti, di terra grigio-violacea, si ripetono tutte uguali in ogni direzione, una fila dietro l'altra, fino a un orizzonte lontano e basso che si perde nell'oscurità. Negli avvallamenti si allungano ombre nere e inquietanti, di forma strana, che non corrispondono a niente e non sembrano persone né animali. L'orizzonte sta un po' sotto la metà dell'immagine. In alto, lontanissimo, si distingue appena il soffitto della caverna: una volta immensa di roccia, solcata da nervature e poche stalattiti minuscole per la distanza, quasi del tutto velata da banchi di nebbia grigio-azzurra. La nebbia sta solo in alto, sotto il soffitto, non sul terreno. Colori spenti e freddi: grigio, viola scuro, blu notte. Una luce fredda e fioca, senza origine, fa distinguere i contorni delle colline e i banchi di nebbia, non troppo scuri; la luce calda della lanterna di chi guarda illumina solo il terreno in primo piano. Il senso è quello di essersi persi: nessun punto di riferimento. Nessuna parete, nessun muro, nessuna apertura, nessun sentiero, nessuna figura umana, nessuna sagoma incappucciata, nessun albero, nessun cielo, nessuna stella, nessuna luna, nessun oggetto.
```

### [x] `shadow-5`: Terra delle Ombre, le sabbie mobili (buio: lanterna)

Vale anche per `shadow-4` e `shadow-6`. Riferimento da allegare: `grafica/sorgenti/zork3/shadow-3.png`.
Si guarda verso sud: le sabbie mobili in fondo e ai lati, le colline sono alle spalle (nord). Il
sentiero di `shadow-6` verso il mare è a ovest e non si mostra.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shadow-5. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo i colori, la nebbia in alto e lo stile, non l'inquadratura e non la distesa di colline.

Il confine meridionale di una terra desolata e buia, dentro una caverna immensa: qui le colline finiscono e comincia una distesa piatta di sabbie mobili. Il punto di vista è basso, all'altezza degli occhi di chi si è fermato sull'ultimo lembo di terra. In primo piano una lingua di terreno molle e spugnoso, bruno-grigiastro, umido, con piccoli avvallamenti pieni d'acqua, che si assottiglia e finisce poco più avanti. Oltre, davanti, a sinistra e a destra, le sabbie mobili: una superficie liscia, piatta e lucida, color grigio-bruno, con larghe increspature concentriche, lenti gorghi appena accennati e qualche bolla, che riflette debolmente la luce fredda. Non è acqua: è sabbia densa e fradicia, pesante, e si capisce che non regge il peso di una persona. Si stende a perdita d'occhio e si perde nell'oscurità. Solo ai due bordi estremi dell'immagine si vede il fianco di una bassa collina spoglia, grigio-violacea, che scende verso la sabbia. In alto il buio immenso della caverna, con pochi veli di nebbia grigio-azzurra. Una luce fredda e fioca, senza origine, fa distinguere le increspature, non troppo scure; la luce calda della lanterna di chi guarda illumina il terreno in primo piano e si riflette sul primo tratto di sabbia. Nessun sentiero, nessuna passerella, nessuna pianta, nessuna mano né oggetto che affonda, nessuna crepa nel terreno, nessuna figura umana, nessuna sagoma incappucciata, nessuna creatura, nessun cielo, nessuna stella, nessuna luna, nessun oggetto.
```

### [x] `shadow-8`: Terra delle Ombre, la scogliera sull'oceano (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/shadow-2.png` (il muro è lo stesso). Si guarda
verso ovest: l'oceano in fondo, il muro a destra (nord) che finisce sull'orlo, con le macerie da
scavalcare nel tratto vicino; le colline a sinistra (sud); il sentiero scende a sinistra (sud-ovest).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shadow-8. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di muro, i colori e lo stile, non l'inquadratura. Il muro qui non è di fronte: sta solo sul lato destro.

La cima di una scogliera altissima e ripida, sul bordo di una terra desolata e buia, dentro una caverna immensa. Chi guarda è vicino all'orlo e vede davanti a sé, molto più in basso, un oceano vastissimo e scuro, che riempie il centro dell'immagine e arriva fino a un orizzonte lontano, velato di nebbia. In fondo allo strapiombo, piccola per la distanza, una striscia di spiaggia sabbiosa chiara su cui si rompono file di onde bianche. A destra un alto muro antico di grandi blocchi squadrati e consumati parte dal primo piano, si allontana in prospettiva verso l'oceano e finisce di netto sull'orlo della scogliera, sospeso sul vuoto. Nel tratto più vicino a chi guarda il muro è crollato in un solo punto: un cumulo di macerie, basso abbastanza da poterlo scavalcare. A sinistra, basse colline spoglie, grigio-violacee, con ombre nere e strane negli avvallamenti, arrivano fino al bordo del precipizio. Sempre a sinistra, dall'orlo parte un sentiero stretto scavato nella parete della scogliera, che scende ripido verso la spiaggia e sparisce dietro la roccia. Colori spenti e freddi: grigio, viola scuro, blu notte, con il bianco smorzato della risacca. Una luce fredda e fioca, che viene dalla nebbia sull'oceano, fa distinguere bene le onde, l'orizzonte e il profilo del muro, non troppo scuri; la luce calda della lanterna di chi guarda illumina il terreno in primo piano e le macerie. Nessuna nave, nessuna barca, nessun faro, nessuna scala costruita, nessuna figura umana, nessuna sagoma incappucciata, nessun uccello, nessun albero, nessuna stella, nessuna luna, nessun sole, nessun oggetto.
```

---

## Zona 3: la scogliera e l'oceano

Dal buio alla luce del sole: è l'unico punto del gioco in cui si intravede l'esterno.

### [x] `clearing`: Landa desolata (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/shadow-8.png` (stesso muro). Si guarda verso
ovest: il muro a sinistra (sud) con l'apertura nel tratto lontano (sud-ovest), la vegetazione in
fondo (ovest), il sentiero che scende a destra (nord-ovest); l'incrocio, a est, è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: clearing. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di muro, i colori e lo stile, non l'inquadratura. Niente oceano e niente precipizio; il muro qui sta sul lato sinistro.

Una grande zona pianeggiante e brulla, dentro una caverna immensa. Il terreno è piatto, di terra secca e grigia con poca ghiaia, senza erba e senza colline: uno spazio vuoto e silenzioso. A sinistra un possente muro antico di grandi blocchi squadrati, consumati e cadenti, parte dal primo piano e si allontana in prospettiva verso il fondo. Il tratto vicino è intatto; più avanti, in un solo punto, il muro si è sgretolato e forma un'apertura fra le macerie, da cui esce strisciando sul terreno una nebbia sottile e grigia. In fondo, al centro, lontano, il terreno brullo finisce contro una macchia di vegetazione, come un'oasi: alcuni alberi giganteschi, che sembrano piccoli solo per la distanza, e cespugli ai loro piedi, illuminati da un fascio di luce del sole che scende dall'alto. Quella luce resta laggiù e non arriva fin qui. A destra il terreno si fa roccioso e un sentiero scende bruscamente fra grossi massi, sparendo subito verso il basso. In alto solo il buio della caverna. Colori spenti: grigio, bruno, blu notte, con quel solo tocco lontano di verde e di luce dorata. Una luce fredda e fioca fa distinguere bene il muro e i massi, non troppo scuri; la luce calda della lanterna di chi guarda illumina il terreno in primo piano. Nessun albero vicino, nessuna corda, nessuna figura umana, nessuna creatura, nessun sole visibile, nessuna stella, nessun oggetto.
```

### [x] `slope`: Tornante (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/clearing.png`. Si guarda verso sud, dalla curva:
il sentiero sale a sinistra (sud-est, verso la Landa desolata) e scende a destra (sud-ovest, verso
la base della scogliera).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: slope. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo la roccia, i massi e lo stile, non l'inquadratura. Niente muro costruito, niente alberi, niente raggio di luce.

La curva strettissima di un sentiero angusto e molto ripido, sul fianco roccioso di una scarpata, dentro una caverna immensa. Chi guarda è fermo proprio sul gomito della curva, uno spiazzo piccolo di terra e ghiaia in primo piano, e vede i due rami del sentiero partire davanti a sé in direzioni opposte, a forma di V. Il ramo di sinistra sale: si arrampica ripido verso l'alto, stretto fra le rocce, e arriva in alto a sinistra al ciglio di una pianura spoglia, contro il buio. Il ramo di destra scende: parte dallo spiazzo e precipita verso il basso, sotto il livello di chi guarda, così lo si vede dall'alto mentre serpeggia sul fianco della scarpata e sparisce nell'oscurità in basso a destra. Fra i due rami, al centro, c'è uno sperone di roccia ripido e frastagliato. La differenza di altezza fra i due rami dev'essere evidente. Tutto il sentiero è cosparso di massi di varie dimensioni, alcuni grandi quanto una persona, altri piccoli. Oltre il bordo destro, il vuoto e il buio della caverna. Colori spenti: grigio, bruno, blu notte. Una luce fredda e fioca fa distinguere i due rami e lo sperone, non troppo scuri; la luce calda della lanterna di chi guarda illumina lo spiazzo e i massi vicini. Nessun gradino, nessuna scala, nessuna ringhiera, nessun muro, nessuna vegetazione, nessuna figura umana, nessuna creatura, nessuna stella, nessun oggetto.
```

### [x] `cliff`: Scogliera, gli alberi al sole (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/clearing.png` (l'oasi in fondo è questa, vista da
vicino). Si guarda verso ovest: il precipizio in fondo, il muro a sinistra (sud) con l'apertura nel
tratto lontano (sud-ovest); la Landa desolata, a est, è alle spalle. L'albero isolato vicino
all'orlo serve per la variante con la corda.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cliff. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la luce è quella del sole, che entra dall'alto; non c'è nessuna lanterna e i bordi non sono neri. Scena completamente nuova: è l'oasi che si vede in fondo all'immagine allegata, ma vista da dentro, da vicino. Riprendi solo il tipo di muro, gli alberi e lo stile, non l'inquadratura.

Un'oasi verde e luminosa dentro una caverna immensa e buia, in cima a una scogliera. Altissima sopra la scena, nel soffitto di roccia, si apre una voragine irregolare: se ne vede il bordo in alto, con un pezzo di cielo chiaro, e da lì il sole entra a fiotti, in larghi fasci di luce dorata che attraversano l'aria e arrivano fino a terra. Alberi giganteschi, con tronchi enormi e nodosi e chiome folte, crescono verso quella luce; ai loro piedi erba, felci e muschio, con macchie di sole e ombre di foglie. Gli alberi stanno a destra e in secondo piano; uno solo, robusto, è isolato al centro, vicino all'orlo del precipizio. In fondo il terreno finisce di netto: oltre l'orlo c'è il vuoto, e lontano solo l'oscurità azzurrina della caverna. A sinistra un antico muro minaccioso di grandi blocchi squadrati, che si sgretola per l'età, parte dal primo piano e si allontana verso l'orlo; nel tratto più lontano c'è un'apertura frastagliata, da cui filtra una nebbia sottile e grigia. Colori: verdi pieni ma non accesi, oro della luce, grigio della pietra, blu scuro nelle ombre; è il luogo più vivo e luminoso di tutta la serie, ma resta silenzioso e solenne. Nessun mare visibile, nessuna corda, nessuna liana che penzola, nessun frutto, nessun fiore vistoso, nessuna figura umana fra gli alberi, nessun animale, nessun disco del sole visibile, nessun oggetto.
```

Correzione usata: oltre l'orlo non si deve vedere un'altra sponda (sembrava un crepaccio). Variante
`cliff-corda`, chiesta subito dopo nella stessa chat:

```
Rifai la stessa immagine identica, aggiungendo solo una cosa: una corda robusta di canapa, chiara e ben visibile, legata con un nodo intorno al tronco dell'albero isolato vicino all'orlo. Dal nodo la corda va tesa sull'erba fino al bordo del precipizio, passa oltre l'orlo e penzola nel vuoto lungo la parete della scogliera. Tutto il resto resta uguale: nessuna figura umana, nessun altro oggetto.
```

### [x] `cliff-ledge`: Sporgenza della scogliera (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/cliff.png`. Si guarda verso sud, lungo la
sporgenza: la parete a sinistra (est), il vuoto a destra (ovest), il fondo 4 o 5 metri più giù. Il
forziere non si disegna (si può prendere).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cliff-ledge. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la luce del sole arriva dall'alto, già indebolita; non c'è nessuna lanterna e i bordi non sono neri. Scena completamente nuova: siamo più in basso, sulla parete della scogliera dell'immagine allegata. Riprendi solo il tipo di roccia, i colori e lo stile, non l'inquadratura.

Una larga sporgenza di roccia sul fianco di un'alta scogliera, vista da chi ci sta sopra e guarda nel senso della lunghezza. A sinistra la parete della scogliera sale a picco, altissima, liscia e quasi senza appigli, ed esce dall'immagine in alto; molto in alto, sul ciglio, si vedono piccoli per la distanza un po' d'erba e le fronde degli alberi, in piena luce del sole. La sporgenza occupa il primo piano e il centro: un ripiano piatto e irregolare, cosparso di rocce e sassi caduti dall'alto, che più avanti si restringe e finisce contro la parete. A destra il ripiano si interrompe di netto e si vede il fondo, vicino, quattro o cinque metri più in basso: un terreno di rocce aguzze. Il bordo da quel lato è rotto e irregolare, con qualche appiglio, così che si potrebbe provare a calarsi giù. Più lontano, in basso, le rocce lasciano il posto a un terreno sabbioso che si perde in una foschia grigio-azzurra. Pochi raggi di sole, sottili e pallidi, scendono dall'alto e toccano la parete e una parte del ripiano; il resto è in un'ombra fredda ma leggibile. Colori: grigio e bruno della roccia, blu nelle ombre, un tocco d'oro dove arriva il sole. Nessuna corda, nessuna liana, nessuna scala, nessun muro costruito, nessun albero sulla sporgenza, nessuna acqua, nessuna figura umana, né sulla sporgenza né in cima, nessun animale, nessun forziere, nessun oggetto.
```

Variante `cliff-ledge-corda`, subito dopo nella stessa chat:

```
Rifai la stessa immagine identica, aggiungendo solo una cosa: una lunga corda robusta di canapa, chiara e ben visibile, che penzola dalla cima della scogliera a sinistra. Scende dal ciglio lungo tutta la parete e arriva poco sopra il ripiano, a portata di mano, con il capo libero e senza nodi. È la stessa corda dell'immagine della scogliera vista dall'alto. Tutto il resto resta uguale: nessuna figura umana, nessun altro oggetto.
```

### [x] `cliff-base`: Base della scogliera (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/cliff-ledge.png`. Si guarda verso est, con la
parete di fronte e la sporgenza sopra: il sentiero ripido sale a sinistra (nord-est), la sabbia
comincia a destra (sud).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cliff-base. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la luce del sole arriva solo da molto in alto e qui sotto è una penombra fredda e chiara; non c'è nessuna lanterna e i bordi non sono neri. Scena completamente nuova: siamo ai piedi della scogliera dell'immagine allegata, sotto la sporgenza, e la guardiamo di fronte dal basso. Riprendi solo il tipo di roccia, i colori e lo stile, non l'inquadratura.

I piedi di un'alta scogliera, vista di fronte e dal basso. La parete di roccia a picco occupa il centro dell'immagine e sale fino a uscire in alto, senza appigli. Al centro, qualche metro sopra chi guarda, una larga sporgenza piatta sporge dalla parete come una mensola: se ne vede il bordo spezzato e la parte di sotto, in ombra, non il ripiano. Molto più in alto, oltre la sporgenza, piccolo e lontano, si vede un po' di luce naturale del sole: un chiarore dorato che tocca il ciglio della scogliera. In primo piano, rocce aguzze e massi caduti, su un terreno di ghiaia. A sinistra, fra la parete e i massi, parte un sentiero stretto che sale subito ripido e tortuoso lungo la scarpata e sparisce nel buio in alto a sinistra. A destra le rocce si diradano e il terreno diventa sabbioso, chiaro e piatto: una striscia di sabbia si allontana verso destra, dentro una foschia grigio-azzurra. Colori: grigio e bruno della roccia, blu nelle ombre, sabbia chiara e spenta a destra, un solo tocco d'oro lontano in alto. Nessuna corda, nessuna scala, nessuna grotta, nessun muro costruito, nessun mare visibile, nessuna pianta in basso, nessuna figura umana, nessun animale, nessun osso, nessun forziere, nessun oggetto.
```

Correzione usata: il sentiero non deve portare alla sporgenza, che da terra è irraggiungibile.

### [x] `flathead-ocean`: Oceano Testapiatta (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/shadow-8.png` (è lo stesso mare, visto dall'alto).
Si guarda verso nord, lungo la spiaggia: il mare a sinistra (ovest), la costa ripida a destra (est),
il sentiero verso la base della scogliera in fondo (nord); le sabbie mobili, a sud, sono alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: flathead-ocean. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce fredda, perlacea e diffusa viene dalla nebbia sul mare; non c'è nessuna lanterna e i bordi non sono neri. Scena completamente nuova: siamo sulla spiaggia che nell'immagine allegata si vede in basso, ai piedi della scogliera. Riprendi solo il mare, la sabbia, la roccia e lo stile, non l'inquadratura. Niente muro costruito.

La riva di uno straordinario mare sotterraneo, dentro una caverna così immensa che non se ne vedono né il soffitto né la sponda opposta. Chi guarda è sulla spiaggia, a livello dell'acqua, e la vede allungarsi davanti a sé. A sinistra il mare occupa metà dell'immagine: acqua verde scuro e grigio-blu, onde alte e pesanti che si rompono con forza contro alcuni scogli neri e corrono sulla sabbia in larghe lingue di schiuma bianca. Sopra il mare c'è una nebbia fitta, grigio-perla, che nasconde l'orizzonte e si allunga verso terra. Al centro la striscia di sabbia, bagnata e lucida vicino all'acqua, asciutta più in alto; un sentiero appena segnato la percorre e si allontana diritto verso il fondo, dove, piccola e velata dalla foschia, si intuisce la base rocciosa di una scogliera. A destra la costa sale ripida, con pendii di roccia e terra scura, spogli, fino a basse colline avvolte dalla nebbia. Colori: grigio-perla, verde mare spento, blu notte, sabbia chiara; nessun accento caldo, solo la luce fredda della nebbia. Il senso è di meraviglia e di solitudine: pochi sono arrivati fin qui. Nessuna nave, nessuna barca, nessun relitto, nessun faro, nessuna conchiglia né oggetto sulla sabbia, nessuna impronta, nessuna figura umana, nessun uccello, nessuna creatura, nessun sole, nessuna luna, nessuna stella.
```

Variante `flathead-ocean-nave` (`!VIKING-SHIP:INVISIBLE`: la nave passa per un paio di turni, una
volta sola), subito dopo nella stessa chat. Il marinaio non si disegna, come gli altri personaggi:

```
Rifai la stessa immagine identica, aggiungendo solo una cosa: un'antica nave vichinga che passa lungo la costa, a sinistra, non lontana dalla riva, mezza velata dalla nebbia. È lunga e bassa, di legno scuro e consumato, con la prua alta e ricurva, una sola vela quadrata, sbiadita e rattoppata, senza simboli. Naviga in silenzio, parallela alla spiaggia. Si deve riconoscere bene la sagoma, ma i particolari si perdono nella nebbia. Tutto il resto resta uguale: nessuna figura umana a bordo né a riva, nessuna scritta, nessun altro oggetto.
```

Correzione usata: la prima versione aveva il cielo bianco, come all'aperto. Nei prossimi luoghi
grandi e «illuminati» dire sempre che in alto c'è il buio della caverna, non il cielo.

---

## Zona 4: il lago

Un laghetto gelido in un'ampia caverna, con una luce fioca che scende dall'alto.

### [x] `lake-shore`: Riva del lago (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/foggy-room.png` (da lì si arriva, a nord). Si
guarda verso sud: il lago di fronte, i gradini che scendono a sinistra (sud-est, verso la Vista
sull'acquedotto), la parete a picco a destra (sud-ovest).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: lake-shore. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca e fredda scende dall'alto, da un punto che non si vede; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura e non la galleria.

La riva di un piccolo lago sotterraneo, dentro un'ampia caverna silenziosa. In primo piano una striscia di riva, di ghiaia e roccia umida. Al centro il lago: acqua ferma, scura e gelida, verde-azzurra, liscia come uno specchio, che riflette la luce fioca e le pareti; è piccolo, e sul fondo si intuisce la riva opposta, una spiaggia stretta contro la roccia, con un velo leggero di foschia sull'acqua. A destra una parete di roccia a picco, liscia e altissima, entra direttamente nell'acqua: da quella parte la riva finisce e non si può passare. A sinistra, vicino a chi guarda e ben separati dall'acqua, dei gradini di pietra levigata, chiari e lucidi, chiaramente lavorati dall'uomo, scendono verso il basso dentro un'apertura nella roccia e spariscono nell'ombra: si vedono dall'alto i primi cinque o sei. In alto la volta della caverna, di roccia scura con qualche stalattite, che si perde nel buio; solo al centro un chiarore pallido scende sull'acqua. Colori: grigio pietra, verde-azzurro scuro, blu notte. Atmosfera di quiete e di freddo. Nessuna barca, nessun molo, nessun ponte, nessun pesce, nessuna pianta sulla riva, nessuna figura umana, nessuna creatura, nessun oggetto.
```

Correzione usata: Gemini disegna in salita le scale che scendono. Funziona chiedere una buca
squadrata nel terreno vista dall'alto, col gradino più vicino che è il più alto.

### [x] `on-lake`: Nel lago (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/lake-shore.png`. Si guarda verso sud, a pelo
d'acqua: la palude a sinistra (est), la riva sud di fronte col passaggio buio, la riva ovest a
destra; la riva nord, da cui si parte, è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: on-lake. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca e fredda scende dall'alto; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: è lo stesso lago dell'immagine allegata, ma visto da chi ci nuota in mezzo. Riprendi solo i colori dell'acqua, la roccia, la volta e lo stile, non l'inquadratura. Niente riva in primo piano, niente scala, niente galleria rotonda sul fondo.

La superficie di un piccolo lago sotterraneo, vista da chi galleggia nell'acqua: il punto di vista è bassissimo, pochi centimetri sopra il pelo dell'acqua, che riempie tutta la metà inferiore dell'immagine da un bordo all'altro. L'acqua è scura, gelida, verde-azzurra, con piccole onde vicine e cerchi che si allargano, riflessi pallidi e un velo di vapore freddo. Intorno, a poca distanza, si vedono tre rive diverse. Di fronte, al centro, una spiaggia stretta e chiara contro una parete di rocce, in cui si apre un passaggio buio, piccolo e ripido. A destra un'altra riva, bassa, di terra dura e piatta, con poche canne sottili e malaticce vicino all'acqua. A sinistra il lago non ha una riva: diventa una palude fitta e scura, con acqua torbida, fango, ciuffi di erbe marce e canne spezzate, da cui sale una nebbiolina, e si capisce che di lì non si passa. In alto la volta della caverna, scura, con qualche stalattite, e un chiarore pallido al centro che si riflette sull'acqua. Colori: verde-azzurro scuro, grigio pietra, blu notte, verde spento nella palude. Sensazione di freddo e di isolamento. Nessuna mano né braccio di chi nuota, nessuna barca, nessun pesce, nessuna creatura nell'acqua, nessuna ninfea, nessuna figura umana, nessun oggetto che galleggia.
```

### [x] `in-lake`: Sott'acqua (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/on-lake.png`. Nessuna direzione: da ogni parte si
torna qui, l'unica uscita è in alto. L'oggetto luccicante e il pesce non si disegnano: il primo si
prende, il secondo passa solo ogni tanto.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: in-lake. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: la poca luce arriva dalla superficie dell'acqua, in alto; non c'è nessuna lanterna e i bordi non sono neri. Scena completamente nuova: siamo dentro l'acqua del lago dell'immagine allegata, completamente sommersi. Riprendi solo i colori dell'acqua e lo stile, non l'inquadratura. Niente grotta, niente volta, niente stalattiti, niente rive.

Il fondale di un lago sotterraneo gelido e poco profondo, visto da chi ci nuota sott'acqua. Il fondo è vicino, appena un metro sotto chi guarda: sabbia chiara, grigio-beige, liscia, con piccole increspature regolari e pochi sassi arrotondati. Nella sabbia sono radicate alcune piante acquatiche robuste, a ciuffi, con foglie lunghe e strette che ondeggiano piano, e alghe verde scuro attaccate ai sassi: poche e sparse, non una foresta. In alto si vede da sotto la superficie dell'acqua, vicina: uno specchio tremolante, argentato, con un chiarore pallido al centro, da cui scendono pochi raggi di luce sottili e freddi che disegnano sulla sabbia una rete leggera di riflessi. Tutto intorno l'acqua si fa più densa e scura, verde-azzurra e poi blu notte, e a pochi metri non si vede più niente: nessuna direzione si distingue dalle altre. Qualche bollicina sale verso l'alto e un po' di pulviscolo è sospeso nell'acqua. Colori: verde-azzurro scuro, blu notte, sabbia spenta, un solo punto chiaro in alto. Sensazione di freddo, di silenzio e di poco tempo. Nessun pesce, nessuna creatura, nessun corallo, nessuna conchiglia, nessun oggetto luccicante, niente che brilla nella sabbia, nessun relitto, nessuna rovina, nessuna mano né corpo di chi nuota, nessun oggetto.
```

### [x] `far-shore`: Riva ovest (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/on-lake.png` (è la riva a destra). Si guarda verso
sud: il lago a sinistra (est), il sentiero che entra nella roccia di fronte (sud), la parete a
destra (ovest). È l'unica uscita a piedi, e porta alla Vista Panoramica.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: far-shore. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca e fredda scende dall'alto, da sopra il lago; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: siamo in piedi sulla riva bassa di terra che nell'immagine allegata si vede a destra. Riprendi solo l'acqua, la roccia, le canne e lo stile, non l'inquadratura. Il lago qui sta solo sul lato sinistro.

La riva di un piccolo lago sotterraneo, dentro una caverna silenziosa. Il terreno riempie il primo piano e il centro: una spianata di terra battuta, dura e compatta, grigio-bruna, quasi nuda, con qualche crepa sottile e poca ghiaia. A sinistra il lago, scuro, fermo e gelido, verde-azzurro, arriva fino alla riva con un bordo netto e si allontana sotto un velo di foschia. Vicino all'acqua cresce a fatica qualche canna: poche, sottili, pallide e giallastre, alcune piegate, dall'aria malata. Di fronte, un po' a destra del centro, la spianata finisce contro una parete di roccia alta, in cui si apre un solo passaggio: un'apertura naturale, alta poco più di una persona, buia all'interno. Un sentiero appena segnato attraversa la terra dura ed entra dritto lì dentro, in piano. A destra la parete di roccia continua, compatta e senza altre aperture, e chiude la scena. In alto la volta della caverna, scura, con poche stalattiti, e un chiarore pallido solo dalla parte del lago. Colori: grigio pietra, bruno spento, verde-azzurro scuro, giallo pallido delle canne. Atmosfera spoglia e desolata. Nessuna scala, nessun gradino, nessuna palude, nessuna barca, nessun'altra pianta, nessuna figura umana, nessuna creatura, nessun oggetto.
```

### [x] `south-shore`: Riva sud (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/on-lake.png` (è la spiaggia in fondo). Si guarda
verso sud, col lago alle spalle: la palude a sinistra (est), il passaggio che sale ripido di fronte
(sud), le rocce a destra (ovest).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: south-shore. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca e fredda arriva dall'alto e dalle spalle di chi guarda; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: siamo appena usciti dall'acqua, in piedi sulla spiaggia chiara che nell'immagine allegata si vede in fondo, davanti al passaggio buio, che ora è vicino. Riprendi solo la roccia, la sabbia, la palude e lo stile, non l'inquadratura. Il lago è alle spalle.

Una piccola spiaggia sotterranea, stretta fra l'acqua e la roccia. In primo piano sabbia grigio-beige e ghiaia, bagnata; solo lungo il bordo inferiore dell'immagine si vede l'ultimo orlo d'acqua scura del lago che lambisce la riva. Di fronte, al centro, vicina, la spiaggia finisce contro una grande formazione di roccia, in cui si apre un passaggio buio, alto quanto una persona: il suo pavimento di roccia grezza sale subito molto ripido, come una rampa naturale piena di asperità, e dopo pochi metri sparisce in alto nel nero. Che il passaggio salga si deve capire bene: il fondo della rampa è più in alto dell'ingresso. A destra enormi rocce ammassate una sull'altra arrivano fino all'acqua e chiudono la spiaggia, senza nessun varco. A sinistra la sabbia si perde in una palude sempre più fitta: fango nero, acqua torbida, erbe marce, canne spezzate e intrecciate, con una nebbiolina bassa e verdastra; di lì non si passa. In alto la volta scura della caverna, con poche stalattiti. Colori: grigio pietra, beige spento, verde marcio a sinistra, blu notte. Nessun gradino scolpito, nessuna scala, nessun'altra apertura nella roccia, nessuna barca, nessuna impronta, nessuna figura umana, nessuna creatura, nessun oggetto.
```

### [x] `view-room`: Vista Panoramica (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/far-shore.png` (la roccia è la stessa). Si guarda
verso sud, col tavolo di fronte: l'unica uscita, a nord, è alle spalle. La torcia si può prendere,
quindi si vede solo la sua luce, da fuori campo. L'indicatore cambia (I, II, III, IV): resta senza segni.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: view-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce calda e tremolante di fiamma arriva da sinistra, da fuori dell'immagine; la torcia non si vede e non c'è nessun supporto sulla parete. I bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura. Niente lago, niente caverna aperta, niente stalattiti.

Una piccola camera scavata nella roccia dall'uomo, vista dall'ingresso: bassa, stretta e chiusa, con pareti grezze segnate dai colpi di scalpello, soffitto basso e pavimento di pietra irregolare. Le tre pareti che si vedono sono piene, senza porte, finestre o passaggi. Al centro della parete di fondo, unico elemento della stanza, è fissato un tavolo panoramico, come quelli che nei parchi si trovano davanti ai panorami: un ripiano rettangolare di pietra, largo quanto due braccia aperte, sorretto da due mensole robuste e inclinato verso chi guarda come un leggio. La sua superficie è perfettamente liscia, uniforme e vuota, scura, con un riflesso leggero e strano, freddo e azzurrino, che non corrisponde alla luce della stanza. Sulla parete, appena sopra il tavolo, è incassato un piccolo indicatore rotondo di ottone annerito, con il quadrante vuoto. Il contrasto è voluto: un tavolo da panorama in un buco senza nessun panorama, solo roccia. Colori: grigio e bruno della pietra, luce ambra da sinistra con ombre lunghe verso destra, un solo tocco freddo sul tavolo. Nessuna torcia visibile, nessuna fiamma, nessuna scritta, nessun numero, nessuna lancetta, nessuna mappa, nessuna immagine sul tavolo, nessuna sedia, nessuna figura umana, nessun oggetto.
```

Correzione usata: la luce da sinistra era diventata una rientranza illuminata, che sembrava un'uscita.

---

## Zona 5: l'acquedotto

Le grandi opere dell'Impero, in rovina. Luce fioca dall'alto, senza una sorgente visibile.

### [x] `key-room`: Stanza della chiave (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/south-shore.png` (si arriva da lì). Si guarda verso
nord: il sentiero buio che scende a sinistra (ovest), il tombino a destra. La chiave si può
prendere e non si disegna.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: key-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca e fredda scende dall'alto, da un punto che non si vede; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura. Niente acqua, niente spiaggia, niente piante, niente palude.

Una piccola stanza naturale nella roccia, chiusa e soffocante, come un vicolo cieco fra la pietra e il buio. Le pareti di roccia grigia, massicce e irregolari, incombono da ogni lato e quasi si toccano in alto, dove una luce pallida e fioca filtra e cade al centro della stanza. A sinistra si apre l'unica uscita: un'apertura bassa e nera, da cui parte un sentiero stretto che scende subito; il suo pavimento si inclina verso il basso e sparisce nel buio dopo un paio di metri, più in basso del pavimento della stanza. A destra, nel pavimento di pietra spianata, vicino a chi guarda, c'è un grande tombino rotondo di ferro, largo più di un metro, chiuso, posato a filo del pavimento dentro un anello di blocchi di pietra tagliati con cura: è pesante, arrugginito, con un disegno semplice a rilievo di cerchi e raggi, ed è chiaramente un'opera dell'uomo, l'unica in questa stanza grezza. Il resto del pavimento è roccia nuda e vuota. Colori: grigio pietra, blu notte, ruggine spenta sul tombino. Atmosfera chiusa e silenziosa. Nessuna scala, nessuna porta, nessun'altra apertura, nessuna chiave, nessuna scritta o simbolo sul tombino, nessuna figura umana, nessuna creatura, nessun oggetto.
```

Variante `key-room-aperta`, subito dopo nella stessa chat:

```
Rifai la stessa immagine identica, cambiando solo il tombino: il pesante coperchio di ferro è stato spostato di lato e ora è appoggiato piatto sul pavimento, accanto al foro, verso il fondo della stanza. Al suo posto, dentro l'anello di blocchi di pietra, c'è un foro rotondo aperto e buio, largo quanto il coperchio: si vedono solo i primi blocchi della parete interna, che scende dritta, e poi il nero. Tutto il resto resta uguale: nessuna scala dentro il foro, nessuna luce dal basso, nessun altro oggetto.
```

Correzione usata: chiusa una seconda galleria sul fondo. `key-room.png` è un montaggio: la parete
corretta, col tombino chiuso preso dalla prima versione.

### [x] `aq-view`: Vista sull'acquedotto (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/lake-shore.png` (i gradini sono gli stessi, visti
da sotto). Si guarda verso est: l'acquedotto attraversa la scena da sinistra (nord) a destra (sud),
più in alto del balcone; i gradini salgono a sinistra, verso le spalle (nord-ovest). Qui l'arcata è
sempre intera: il testo del luogo non cambia dopo il terremoto.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: aq-view. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca, fredda e diffusa scende dall'alto, da un punto che non si vede; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di pietra e lo stile, non l'inquadratura. Niente lago, niente acqua, niente galleria.

Una veduta grandiosa e malinconica dentro una caverna immensa. In primo piano, in basso, un piccolo balcone scavato in una scogliera quasi verticale: un pavimento di pietra consumata e un parapetto basso di pietra, semplice, scheggiato, oltre il quale c'è il vuoto. All'estrema sinistra, attaccati alla parete, si vedono i primi gradini di pietra levigata, che salgono verso sinistra ed escono dall'immagine. Oltre il parapetto si apre un baratro roccioso profondissimo, e dal baratro si alza un acquedotto monumentale, che attraversa tutta la scena da un bordo all'altro: una fila di arcate altissime e strette, sorrette da possenti pilastri di pietra che partono dal fondo invisibile, velato di foschia. Il canale in cima corre più in alto del balcone, così l'acquedotto si guarda un po' dal basso, e sembra schiacciare chi lo osserva. Le arcate sono tutte intere, ma alcuni pilastri si stanno sgretolando per l'età: blocchi mancanti, crepe profonde, bordi mangiati, macchie di muschio scuro. A destra l'acquedotto si perde lontano contro una parete di roccia, a sinistra entra nell'ombra. È del tutto asciutto. In alto la volta non si vede: solo buio, con un chiarore pallido che scende dietro le arcate e ne disegna il profilo. Colori: grigio pietra, blu notte, verde spento del muschio, un tocco pallido di luce. Il senso è di perdita e di ammirazione: un'opera superba di un impero caduto. Nessuna acqua, nessuna cascata, nessuna arcata crollata, nessuna statua, nessuno stemma, nessuna scritta, nessuna figura umana, nessun uccello, nessun oggetto.
```

### [x] `aq-1`: Acquedotto (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/aq-view.png` (stessa muratura, vista da dentro il
canale). Si guarda verso sud, dove la cascata è prosciugata; l'uscita, a nord, è alle spalle. In alto
c'è il buco del tombino, irraggiungibile. Il canale è largo tre metri, profondo uno, col fondo
arrotondato.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: aq-1. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca, fredda e diffusa scende dall'alto, da un punto che non si capisce; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo la muratura dell'acquedotto, i colori e lo stile, non l'inquadratura. Niente balcone, niente gradini, niente arcate, niente baratro.

Siamo in piedi dentro il canale asciutto in cima all'acquedotto, nel punto in cui comincia. Il canale di pietra è largo circa tre metri e profondo uno, col fondo arrotondato come una grondaia: parte largo in primo piano, dal bordo inferiore dell'immagine, e corre dritto davanti a noi verso il fondo della scena, tra due sponde basse di grossi blocchi squadrati e consumati. In fondo, al centro, il canale finisce contro un'alta parete di roccia verticale: è una cascata prosciugata da secoli. L'acqua che non c'è più ha lasciato una larga striscia di roccia levigata e scanalata, più chiara, con incrostazioni di calcare a colate e una conca asciutta e consumata alla base, dove cadeva nel canale. La parete è liscia e a strapiombo: si capisce che non si può scalare, e non ci sono aperture né gallerie. Ai lati delle sponde, roccia di caverna che si perde nell'ombra. In alto la volta di roccia, e nella volta, un po' più vicino a noi e ben lontano dal suolo, un piccolo foro rotondo con il bordo di pietre squadrate, buio, irraggiungibile. Sul fondo del canale polvere, crepe, qualche sasso, una vecchia riga scura che segna il livello dell'acqua lungo le sponde, e chiazze di muschio e licheni verde spento. Tutto è asciutto e silenzioso. Colori: grigio pietra, blu notte, calcare pallido, verde spento. Nessuna acqua, nessuna pozza, nessuna scala, nessuna corda, nessuna porta, nessuna statua, nessuna scritta, nessuna figura umana, nessun oggetto.
```

Correzione usata: il calcare chiaro sembrava acqua che scorre; rifatto come scanalatura di roccia
bruna, più scura della parete, con una conca vuota alla base.

### [x] `aq-2`: Arcata alta (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/aq-1.png` (lo stesso canale). Si guarda verso nord:
il canale prosegue dritto, a sinistra (ovest) e molto più in basso c'è il balcone di `aq-view`.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: aq-2. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, ma sotto terra: una luce fioca, fredda e diffusa scende dall'alto, da un punto che non si vede; non c'è nessuna lanterna, nessun cielo, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo il canale di pietra col fondo arrotondato, la muratura, i colori e lo stile. Niente cascata, niente foro nella volta, niente rocce vicine ai lati del canale.

Siamo sulla cima di una delle arcate più alte di un acquedotto monumentale, sospesi nel vuoto di una caverna immensa, decine e decine di metri sopra un baratro roccioso: deve dare le vertigini. Il punto di vista è dentro il canale, un po' rialzato e spostato verso la sponda sinistra. Il canale asciutto, largo e profondo, col fondo arrotondato e le sponde di grossi blocchi squadrati, parte dal bordo inferiore a destra del centro e corre dritto davanti a noi verso il fondo della scena, intero e senza interruzioni, sempre più piccolo, fino a una parete di roccia lontana. Oltre la sponda sinistra si vede dall'alto il fianco dell'acquedotto: le arcate massicce e i pilastri di pietra che scendono nel baratro e spariscono nella foschia. A sinistra, molto più in basso e lontano, su una scogliera quasi verticale, si distingue un piccolo balcone di pietra col parapetto basso e pochi gradini, minuscolo, che dà la misura dell'altezza. A destra solo vuoto, buio e pareti di roccia lontanissime. In fondo al baratro rocce aguzze appena visibili tra la foschia. In alto solo buio, con un chiarore pallido lontano. Sul fondo del canale polvere, crepe, qualche sasso e chiazze di muschio verde spento. Colori: grigio pietra, blu notte, verde spento, un tocco pallido di luce. Nessuna acqua, nessuna arcata crollata, nessuna scala, nessun ponte di corda, nessuna statua, nessuna scritta, nessuna figura umana, nessun uccello, nessun oggetto.
```

Variante `aq-2-crollata` (`AQ-FLAG=0`, dopo il terremoto), da allegare `aq-2`:

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici inquadratura, primo piano del canale, balcone lontano a sinistra, baratro, pareti, luce, colori e stile. Formato 16:9. Cambia solo l'acquedotto davanti a noi: c'è stato un terremoto e un'arcata è crollata. A media distanza il canale si interrompe di colpo, con un bordo spezzato e irregolare di blocchi rotti che sporge sul vuoto. Oltre il bordo c'è un largo varco, impossibile da superare: il pilastro che reggeva quell'arcata si è sbriciolato, ne resta solo un moncone in basso tra la foschia, e l'arcata è precipitata nel baratro. Dall'altra parte del varco, più lontano, l'acquedotto riprende con un altro bordo spezzato e prosegue fino alla parete di roccia. Vicino al bordo, sul fondo del canale, crepe fresche, calcinacci e qualche blocco smosso; un velo leggero di polvere nel varco. Niente fuoco, niente acqua, niente ponte, nessuna figura umana, nessuna scritta, nessun oggetto.
```

### [x] `aq-3`: Scivolo d'acqua (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/aq-2.png` (la stessa muratura). La prima versione,
vista di fronte dall'orlo, sembrava una rampa in salita: ora si guarda di lato, verso est. Il canale
arriva da destra (sud) e precipita a sinistra (nord) nel buco. Il resto dell'acquedotto è fuori campo:
così l'immagine va bene anche dopo il crollo e non serve una variante.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: aq-3. Segui le regole del messaggio iniziale. Formato 16:9.

Soggetto: un canale di pietra per l'acqua, ormai asciutto, che si piega e precipita come uno scivolo dentro un buco nella roccia. Non è una scala: non ci sono gradini da nessuna parte, il fondo è una superficie liscia e continua. L'immagine allegata mostra lo stesso canale in un altro punto: riprendi la muratura, i colori e lo stile, ma l'inquadratura è diversa.

Inquadratura: vista di lato, un po' dall'alto. Il canale attraversa la scena da destra a sinistra.
- A destra, in alto: il canale entra dal bordo destro, quasi in piano. È largo e profondo, a forma di grondaia, col fondo arrotondato e due sponde basse di grossi blocchi squadrati.
- Al centro: l'orlo. Il canale si piega di colpo verso il basso.
- Dal centro verso sinistra: lo scivolo, liscio e ripidissimo, scende in diagonale tra le due sponde. L'interno è ben visibile, coperto di muschi e licheni umidi, verdi e viscidi, sempre più fitti verso il fondo.
- A sinistra, in basso: lo scivolo sparisce in un buco nero e irregolare nella parete di roccia, largo appena più del canale. Il buco è il punto più basso della scena, molto più in basso dell'orlo.

Attorno: a sinistra e sullo sfondo una parete di roccia massiccia che sale e si perde nel buio; sotto il canale, a destra, un robusto pilastro di pietra e il vuoto di una gola con un po' di foschia. Luogo illuminato, ma sotto terra: luce fioca, fredda e diffusa dall'alto, da un punto che non si vede; nessuna lanterna, nessun cielo. Colori: grigio pietra, blu notte, verde umido del muschio, un tocco pallido di luce sull'orlo. Nessuna acqua che scorre, nessun gradino, nessuna scala, nessuna corda, nessun'altra galleria, nessun balcone, nessuna statua, nessuna scritta, nessuna figura umana, nessun oggetto.
```
Correzione usata: lo scivolo finiva sul terreno davanti alla grotta; tolto il terreno, ora cade nel
buio del buco.

---

## Zona 6: il Museo Reale

Dalle caverne si passa all'architettura: sale costruite, pietra squadrata, sfarzo decaduto.

### [x] `wide-hall`: Sala reale (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/junction.png` (solo per la luce della lanterna). Si
guarda verso nord-ovest: a destra l'arco del corridoio piastrellato (nord), a sinistra il Sigillo sulla
parete. Il resto della sala, verso sud, è alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: wide-hall. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio: illuminato solo dalla luce calda di una lanterna tenuta da chi guarda (la lanterna non si vede), con i bordi che sfumano nell'oscurità. Scena completamente nuova: dell'immagine allegata riprendi solo la luce della lanterna e lo stile, non l'inquadratura e non le rocce.

Non è una caverna: è l'estremità di una grande sala costruita, sontuosa e abbandonata, di un palazzo reale sotterraneo. Pareti di grandi blocchi di pietra squadrata e liscia, un alto soffitto a volta con costoloni di pietra che si perdono nel buio, pavimento di lastre consumate, coperto di polvere. Si vede l'angolo della sala, con due pareti.
- Sulla parete di destra, di fronte a noi, si apre un arco altissimo e stretto, incorniciato di pietra scolpita con semplicità: oltre l'arco parte un lungo corridoio dritto, con pavimento e pareti rivestiti di piastrelle quadrate, opache e in parte scheggiate, che si allontana e finisce nel buio.
- Sulla parete di sinistra, grande quasi quanto l'arco, è scolpito nella pietra un enorme sigillo reale rotondo, in bassorilievo, dello stesso colore della parete: al centro il busto di un re pomposo con la testa curiosamente piatta in cima, schiacciata come un tavolo, e una corona pacchiana e troppo grande; intorno a lui, in cerchio, scettri, collane, coppe e gemme, e un bordo carico di decorazioni eccessive. È una scultura di pietra, non una persona. Il bordo non ha lettere né numeri.
La luce calda della lanterna colpisce di lato il sigillo, ne fa risaltare il rilievo, e arriva fino alle prime piastrelle del corridoio. Il resto è ombra blu notte. Colori: grigio pietra, blu notte, piastrelle verde spento e avorio sporco, un solo accento caldo della lanterna. Il senso è di vanità e di silenzio. Nessuna finestra, nessuna porta, nessuna torcia, nessun mobile, nessuna colonna in primo piano, nessun'altra apertura, nessun oro, nessuna scritta, nessuna figura umana viva, nessun oggetto a terra.
```
Correzione usata: il re del Sigillo aveva una testa normale; rifatto tronfio e col cranio più basso.

### [x] `museum-ante`: Grande porta (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/wide-hall.png` (è l'altra estremità della stessa
sala). Si guarda verso est: la porta di ferro è un po' a sinistra del centro, così a destra resta la
parete dove si apre la fenditura nella variante. La sala continua verso nord, a sinistra.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: museum-ante. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio: illuminato solo dalla luce calda di una lanterna tenuta da chi guarda (la lanterna non si vede), con i bordi che sfumano nell'oscurità. È l'altra estremità della sala dell'immagine allegata: riprendi la stessa pietra squadrata, le stesse volte a costoloni, lo stesso pavimento, la luce e lo stile, ma l'inquadratura è diversa. Niente sigillo scolpito, niente arco, niente corridoio piastrellato.

La parete di fondo di una sala monumentale, vista di fronte, più alta e più spoglia. Un po' a sinistra del centro c'è un'enorme porta di ferro a due battenti, altissima, che arriva quasi fino alla volta e fa sembrare piccolo chi la guarda: lastre di ferro massiccio, file di grossi chiodi, cerniere gigantesche, due anelli pesanti al posto delle maniglie, una cornice di pietra severa. È chiusa e completamente bloccata dalla ruggine: croste rossastre, colature color ruggine sul ferro e sulla pietra sotto le cerniere, i due battenti saldati insieme e al pavimento dalla ruggine, nessuna fessura, nessuna luce dietro. A destra della porta c'è un ampio tratto di parete liscia, intatta e vuota, di blocchi di pietra e di roccia viva. A sinistra la sala continua nel buio. Pavimento di lastre consumate, sgombro, coperto di polvere. La luce della lanterna colpisce il centro della porta e accende il rosso della ruggine. Colori: grigio pietra, blu notte, ferro scuro, ruggine, un solo accento caldo. Nessun'altra porta, nessuna crepa nella parete, nessuna maceria, nessuna finestra, nessuna torcia, nessuno stemma, nessuna scritta, nessuna figura umana, nessun oggetto.
```

Variante `museum-ante-fenditura` (`CLEFT-FLAG`, dopo il terremoto), da allegare `museum-ante`:

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici inquadratura, porta di ferro arrugginita e chiusa, volte, parete a sinistra, luce, colori e stile. Formato 16:9. C'è stato un terremoto. Nel tratto di parete a destra della porta la roccia si è squarciata: una fenditura verticale, irregolare e frastagliata, alta quasi il doppio di una persona e larga abbastanza da passarci, più larga in basso e più stretta in alto, con i bordi di pietra spezzata. Dietro la fenditura si intravede uno spazio sgombro, con un pavimento di pietra liscia e una luce tenue e fredda, senza dettagli riconoscibili. Il pavimento della sala è pieno di detriti: blocchi caduti, calcinacci, schegge e polvere, più fitti sotto la fenditura e davanti alla porta, ma con un passaggio libero verso la fenditura. Qualche crepa nella volta e nella parete. La porta non si è mossa ed è ancora intera. Nessun'altra apertura, nessuna figura umana, nessuna scritta, nessun oggetto.
```
### [x] `museum-entrance`: Ingresso del museo (illuminato; vale anche per `mid-museum-entrance`)

Riferimento da allegare: `grafica/sorgenti/zork3/museum-ante.png` (stessa architettura). Si guarda
verso nord-est: porta di legno a sinistra (nord), porta di pietra a destra (est), gradini che scendono
sul bordo destro (sud). La porta di ferro e la fenditura (ovest) restano alle spalle: cambiano con
l'anno, così l'immagine va bene in tutte le epoche. All'inizio la porta di legno è aperta, dopo un
viaggio nel tempo è chiusa: da qui la variante. Quella di pietra si disegna sempre chiusa.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: museum-entrance. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce diffusa, tenue e fredda scende dall'alto della sala, da un punto che non si vede; non c'è nessuna lanterna, nessuna torcia, e i bordi non sono neri. Dell'immagine allegata riprendi la pietra squadrata, le volte a costoloni e lo stile, non l'inquadratura e non la luce. Niente porta di ferro, niente ruggine.

L'atrio di un museo reale sotterraneo, grandioso, elegante e deserto. È una sala costruita, più ricca di quella allegata: pareti di pietra chiara levigata, cornici scolpite, pavimento di marmo a grandi riquadri bianchi e grigio verde, lucido sotto un velo di polvere, alto soffitto a volta. Vediamo l'angolo della sala, con due pareti e due porte ben distinte.
- Sulla parete di sinistra: una grande porta di legno scuro a due battenti, ornata di intagli geometrici e di borchie d'ottone, spalancata verso l'interno. Oltre la soglia si intravede solo un'altra sala in penombra, vuota, senza dettagli riconoscibili.
- Sulla parete di destra: una grande porta di pietra massiccia, un solo lastrone liscio e pesante, chiuso, con una cornice scolpita sontuosa di foglie e di volute. Si capisce che è di pietra e non di legno: grigia, senza maniglia, senza borchie.
- All'estremità destra, in primo piano, il pavimento si interrompe e tre o quattro gradini larghi di marmo scendono verso destra ed escono dall'immagine: li vediamo dall'alto, il gradino più vicino alla sala è il più alto e gli altri vanno sempre più in basso, nell'ombra.
Colori: pietra grigio chiaro, marmo verde spento, blu notte nelle ombre, il legno bruno come unico accento caldo. Il senso è di sfarzo dimenticato. Nessuna teca, nessuna macchina, nessuna statua, nessun quadro, nessuno stemma, nessun cartello, nessuna scritta, nessuna crepa, nessuna maceria, nessuna finestra, nessuna figura umana, nessun oggetto.
```

Variante `museum-entrance-chiusa` (`!WOODEN-DOOR:OPENBIT`), da allegare `museum-entrance`:

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici inquadratura, pareti, volte, pavimento, porta di pietra a destra, gradini, luce, colori e stile. Formato 16:9. Cambia solo la porta di legno a sinistra: adesso è chiusa. I due battenti di legno scuro, con gli stessi intagli geometrici e le stesse borchie d'ottone, sono accostati e riempiono tutta la cornice; non si vede niente dell'altra sala, nessuna fessura e nessuna luce. Nessun'altra modifica, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `jewel-room`: Sala dei gioielli (illuminato; vale anche per `mid-jewel-room`)

Riferimento da allegare: `grafica/sorgenti/zork3/museum-entrance.png`. Si guarda verso est: la porta di
pietra (ovest) è alle spalle. Nel presente i gioielli sono chiusi in gabbia e non si possono prendere,
quindi si disegnano. Se la storia cambia la gabbia sparisce (`CAGE:INVISIBLE`): in quel caso si usa
`old-jewel-room`, che è la stessa sala senza gabbia e non finita.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: jewel-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: un fascio di luce tenue e fredda scende dall'alto sul centro della sala, il resto è in penombra ma non nero; non c'è nessuna lanterna, nessuna torcia. Dell'immagine allegata riprendi la pietra chiara, le cornici scolpite, il marmo del pavimento e lo stile, non l'inquadratura. È un'altra sala dello stesso museo: niente porte, niente gradini.

La sala dei gioielli di un museo reale sotterraneo: piccola, a pianta quadrata, con un soffitto altissimo che si perde nell'ombra. Al centro, ben staccata dalle pareti, c'è un'alta gabbia rotonda d'acciaio, a forma di cilindro con la cima a cupola: sbarre verticali fitte e robuste, anelli di rinforzo, un cancelletto chiuso con una grossa serratura. Dentro la gabbia, al centro, un piedistallo di marmo con un cuscino scuro; sul cuscino, piccoli e lontani, brillano uno scettro d'oro, un pugnale con l'impugnatura ingioiellata e un anello d'oro. Le sbarre passano davanti ai gioielli. Sulla gabbia, in basso, è fissata una piccola targa di bronzo annerita, liscia, senza lettere. Il pavimento intorno è vuoto e coperto da un velo di polvere. Colori: pietra grigia, blu notte, acciaio freddo, un solo accento caldo: l'oro dei gioielli. Il senso è di un tesoro dimenticato da secoli. Nessuna porta, nessuna finestra, nessun'altra teca, nessuna statua, nessuna scritta, nessuna figura umana, nessun oggetto fuori dalla gabbia.
```

### [x] `tech-museum`: Museo della Tecnologia (illuminato; vale anche per `mid-tech-museum`)

Riferimento da allegare: `grafica/sorgenti/zork3/museum-entrance.png`. Si guarda verso nord: la porta di
legno (sud) e la targa sono alle spalle. La macchina d'oro non si disegna, perché la si può spingere via: al centro
resta il posto vuoto.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: tech-museum. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce diffusa, tenue e fredda scende dall'alto; non c'è nessuna lanterna, nessuna torcia, e i bordi non sono neri. Dell'immagine allegata riprendi la pietra chiara, le volte, il marmo del pavimento e lo stile, non l'inquadratura. È un'altra sala dello stesso museo: niente porte, niente gradini.

Una grande sala di museo sotterranea, austera, vista di fronte, chiusa in fondo da una parete piena di blocchi di pietra (nessun corridoio), che ospitava le meraviglie della tecnologia di un impero fantasy. Ci sono solo due macchine, grandi, massicce e ben distinte, una per lato, con molto spazio vuoto in mezzo.
- A sinistra: una macchina grigia di metallo, squadrata e panciuta, alta più di una persona, che ricorda una vecchia asciugatrice industriale: un grande sportello rotondo sul davanti, chiuso, un interruttore massiccio di lato, lamiere imbullonate.
- A destra: una macchina nera dall'aria potente, un groviglio fitto di tubi, cavi, ingranaggi e motori, senza un davanti riconoscibile, larga e irregolare.
Entrambe sono spente, impolverate, con chiazze di ruggine. In mezzo alla sala, in primo piano, il pavimento di marmo è completamente vuoto: è uno spazio largo, come se lì mancasse qualcosa. Colori: pietra grigia, blu notte, metallo spento, la ruggine come unico accento caldo. Il senso è di un progresso dimenticato. Nessuna macchina d'oro, nessuna terza macchina, nessun sedile, nessun cartello, nessuna targa, nessuna scritta, nessun numero, nessuna porta, nessuna finestra, nessuna figura umana, nessun oggetto a terra.
```

### [x] `cp-ante`: Ingresso del Puzzle Reale (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/museum-entrance.png`. Si guarda verso nord-ovest: a
sinistra il passaggio (ovest), a destra i gradini che salgono (nord). Il foglietto non si disegna.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cp-ante. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce diffusa, tenue e fredda, senza sorgente visibile; nessuna lanterna, nessuna torcia, i bordi non sono neri. Dell'immagine allegata riprendi la pietra chiara, il marmo e lo stile, non l'inquadratura.

Una piccola stanza quadrata e spoglia, sotto un museo reale sotterraneo, vista dall'alto di una persona in piedi che guarda un po' verso il basso. Al centro del pavimento, ben visibile e grande, c'è un buco rotondo perfettamente regolare, largo quanto basta per calarsi, con un bordo di pietra liscia appena rialzato. Dentro il buco è buio, ma circa tre metri più sotto si intravede un pavimento di pietra liscia, e pareti di roccia tutt'intorno: è un pozzo con un fondo, non un abisso. Vediamo l'angolo della stanza, con due pareti:
- sulla parete di sinistra, un'apertura rettangolare semplice, senza porta, che dà su una stanza in penombra;
- sulla parete di destra, un'altra apertura con quattro gradini larghi che salgono verso una sala più chiara.
Pareti di pietra levigata, soffitto basso, pavimento di lastre grigie, sgombro. Colori: pietra grigia, blu notte, verde spento. Il senso è di un avvertimento silenzioso. Nessuna scala a pioli, nessuna corda, nessuna ringhiera, nessun foglio, nessun cartello, nessuna scritta, nessuna figura umana, nessun oggetto a terra.
```

Variante `cp-ante-bloccato` (`CPBLOCK-FLAG`), da allegare `cp-ante`. È anche l'immagine di `mid-cp-ante`:
lì l'anno non è quello presente e il buco è sempre bloccato.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici inquadratura, pareti, aperture, gradini, pavimento, luce, colori e stile. Formato 16:9. Cambia solo il buco al centro: adesso è chiuso da una lastra liscia e piatta di arenaria color sabbia, che lo riempie da bordo a bordo poco sotto il livello del pavimento. Il bordo rotondo di pietra resta visibile. Non si vede più il fondo e non c'è nessuna fessura. Nessun'altra modifica, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `cp`: Stanza nel puzzle (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/cp-ante.png` (solo per lo stile). Si guarda verso nord-est,
come all'entrata: marmo a sinistra (nord), arenaria a destra (est). Le pareti si spostano, quindi l'immagine è
volutamente generica: niente buco in alto, niente scale, niente porta.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cp. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce fioca e uniforme scende dall'alto, senza sorgente visibile; nessuna lanterna, nessuna torcia. Scena nuova: dell'immagine allegata riprendi solo lo stile e la luce, niente buco, niente gradini, niente aperture.

L'interno di un gigantesco rompicapo di pietra: siamo in una cella quadrata, stretta e alta, chiusa da enormi blocchi cubici, grandi come una stanza. Vediamo l'angolo davanti a noi, formato da due pareti molto diverse:
- a sinistra, una parete fissa di marmo grigio chiaro, venato, lucido, un tutt'uno con il pavimento;
- a destra, un solo blocco enorme di arenaria color sabbia, opaco e granuloso, con gli spigoli appena consumati: tra il blocco e il pavimento, e tra il blocco e il marmo, corre una fessura sottile e scura, e sul pavimento ci sono lunghi graffi paralleli. Si capisce che quel blocco si può spingere.
Il pavimento è di pietra liscia. In alto le pareti finiscono contro un soffitto piatto e scuro. Il senso è di chiuso, ordinato e pericoloso. Colori: marmo grigio, blu notte, e l'arenaria come unico tono caldo. Nessuna porta, nessuna apertura, nessun buco, nessuna scala, nessuna scritta, nessun simbolo, nessuna figura umana, nessun oggetto.
```

### [x] `cp-out`: Stanza laterale (illuminato; vale anche per `mid-cp-out`)

Riferimento da allegare: `grafica/sorgenti/zork3/cp-ante.png`. Si guarda verso nord-est: a sinistra la scala
che sale (nord), a destra la porta d'acciaio (est).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cp-out. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la luce, fredda e netta, scende dall'alto della stanza e lascia gli angoli in ombra; nessuna lanterna, nessuna torcia, i bordi non sono neri. Dell'immagine allegata riprendi la pietra e lo stile, non l'inquadratura. Niente buco nel pavimento.

Una stanza stretta e alta, di servizio, più spoglia delle sale del museo, con pareti di blocchi di pietra grigia. Vediamo l'angolo davanti a noi, con due pareti:
- a sinistra, una rampa di scale di pietra, ripida e stretta, che sale allontanandosi da noi verso un'apertura in alto;
- a destra, una porta d'acciaio liscia, pesante e chiusa, a filo della parete, con una cornice di metallo imbullonata e nessuna maniglia.
Pavimento di lastre, sgombro. Colori: pietra grigia, blu notte, acciaio freddo; un solo accento caldo, molto tenue, sui gradini più alti. Il senso è di un'uscita di servizio che nessuno usa più. Nessun'altra porta, nessuna finestra, nessuna lampada visibile, nessun cartello, nessuna scritta, nessuna figura umana, nessun oggetto.
```

Variante `cp-out-aperta` (`CP-FLAG`), da allegare `cp-out`:

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici inquadratura, pareti, scala, pavimento, luce, colori e stile. Formato 16:9. Cambia solo la porta d'acciaio a destra: adesso non c'è più, è rientrata del tutto nella parete. Al suo posto, dentro la stessa cornice di metallo, c'è un passaggio aperto che dà su una cella stretta con una parete di arenaria color sabbia, in penombra. Nessun'altra modifica, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `old-museum-entrance`: Ingresso del museo, non finito (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/museum-entrance.png`, stessa inquadratura verso nord-est:
porta a sinistra (nord), porta a destra (est), scala a destra in basso (sud) che non porta da nessuna parte.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Formato 16:9. È lo stesso atrio, con la stessa inquadratura e le stesse due porte nella stessa posizione, ma quasi due secoli prima, quando il museo era ancora in costruzione. Cambia questo:
- le pareti e le volte sono di pietra appena tagliata, più chiara e pulita, e in parte ancora grezza; le cornici scolpite sono solo sbozzate;
- il pavimento di marmo non c'è ancora: lastre di pietra grezza, con polvere bianca di cantiere;
- la porta di legno a sinistra è nuova, chiusa, liscia, senza intagli; la porta di pietra a destra è chiusa, con la cornice ancora senza decorazioni;
- i gradini a destra scendono di poco e finiscono contro la roccia viva: non portano da nessuna parte;
- contro la parete di fondo c'è un'impalcatura di legno, semplice e vuota, e accanto qualche grande blocco di pietra squadrato.
La luce è un po' più chiara e calda di prima. Il senso è di un cantiere fermo, nel silenzio. Nessun attrezzo, nessun secchio, nessuna corda, nessuna scritta, nessuna figura umana, nessun oggetto piccolo.
```

### [x] `old-jewel-room`: Sala dei gioielli, non finita (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/jewel-room.png`, stessa inquadratura. I gioielli qui si possono
prendere, quindi il piedistallo si disegna vuoto. Serve anche a `jewel-room` quando la gabbia non c'è.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni la stessa sala, la stessa inquadratura e lo stesso fascio di luce dall'alto. Formato 16:9. La sala non è ancora finita. Cambia questo:
- la gabbia d'acciaio non c'è: togli tutte le sbarre, la cupola, il cancelletto e la targa;
- al centro resta solo il piedistallo di marmo, completamente vuoto, senza cuscino e senza gioielli;
- le pareti sono di pietra appena squadrata, in parte ancora grezza, senza cornici scolpite;
- il pavimento è di lastre di pietra grezza, con polvere bianca, senza marmo.
Il piedistallo vuoto, sotto la luce, è l'unico soggetto. Nessun gioiello, nessun oro, nessuna gabbia, nessuna impalcatura, nessun attrezzo, nessuna porta, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `old-tech-museum`: Museo della Tecnologia, non finito (illuminato)

Riferimenti da allegare: `grafica/sorgenti/zork3/old-tech-museum.png` (la sala non finita, ancora senza macchine) e
`grafica/sorgenti/zork3/tech-museum.png` (le macchine). Nel 776 il gioco descrive già la macchina grigia e quella
nera (`MUSEUM-PIECES`), senza ruggine: quella d'oro no, perché si può spostare.

```
Modifica la prima immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici la sala in costruzione, l'inquadratura, le colonne, le volte, le pareti di pietra chiara, il pavimento con la polvere bianca, l'impalcatura di legno in fondo, i colori e la luce calda dall'alto. Formato 16:9. Aggiungi solo questo:
- sulla base di pietra a sinistra appoggia la macchina grigia della seconda immagine, con la stessa forma, la stessa grandezza e la stessa posizione;
- sulla base di pietra a destra appoggia la macchina nera della seconda immagine, il groviglio di tubi, fili e motori, con la stessa forma, la stessa grandezza e la stessa posizione.
Le due macchine sono nuove, appena consegnate: metallo pulito e intero, senza ruggine, senza macchie, senza ammaccature. Prendono la luce chiara e calda della prima immagine, con un'ombra morbida a terra. Dalla seconda immagine prendi solo le macchine, non il pavimento a scacchi, né i colori freddi, né il buio. In primo piano, in mezzo alla sala, il pavimento resta vuoto. Nessun'altra macchina, niente oro, nessun attrezzo, nessuna porta, nessun corridoio, nessuna scritta, nessuna figura umana, nessun oggetto piccolo.
```

---

## Zona 7: il corridoio degli specchi

Un corridoio sacro e antico, illuminato da torce fissate in alto e fuori portata. Prima, la stanza buia da cui ci si entra.

### [x] `mstairs`: Stanza delle incisioni (buio: lanterna)

Riferimento da allegare: `grafica/sorgenti/zork3/dead-end.png`, il luogo confinante a sud-est. Si guarda la parete
nord; le uscite sono a sud-ovest e sud-est, cioè ai lati, in primo piano. La porta segreta all'inizio non si vede:
nell'immagine non deve esserci nessuna sagoma di porta. L'angolo resta vuoto: a volte ci dorme il vecchio.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: mstairs. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio. Scena completamente nuova: dell'immagine allegata riprendi solo il tipo di roccia e lo stile, non l'inquadratura.

Una stanza sotterranea antica, non grande, vista di fronte. Tutta la parete di fondo è una grande lastra di pietra liscia, riccamente scolpita da un lato all'altro: fregi, cornici intrecciate, motivi geometrici e fitte file di strane rune incise, segni inventati di una lingua sconosciuta, che non somigliano a nessuna lettera o numero reale. La luce calda della lanterna arriva di lato e fa risaltare i rilievi, con ombre nette nelle incisioni; verso i bordi la parete sfuma nel buio. Le incisioni sono continue e uniformi: nessuna porta, nessuna sagoma di porta, nessuna fessura, nessuna nicchia. Le altre pareti sono di roccia grezza e scura. Vicino a chi guarda, all'estrema sinistra e all'estrema destra dell'immagine, si aprono due passaggi bui scavati nella roccia, visti di scorcio. Il pavimento è di pietra consumata, spoglio, e gli angoli sono vuoti. Le rune sono solo incise nella pietra: non brillano, non sono colorate. Nessuna torcia, nessuna scala, nessuna statua, nessuna figura umana, nessun oggetto.
```

### [x] `mstairs-aperta`: variante con la porta segreta aperta (`SECRET-DOOR:OPENBIT`)

Riferimento da allegare: `grafica/sorgenti/zork3/mstairs.png`, stessa inquadratura. Le scale scendono a nord, verso il
corridoio con le torce (`mr-ante`): le torce non si vedono, solo la loro luce.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici la stanza, l'inquadratura, la roccia, i due passaggi laterali, il pavimento, la luce della lanterna e tutte le incisioni della parete di fondo. Formato 16:9. Cambia una sola cosa: al centro della parete scolpita si è aperta una porta segreta.
- È un'apertura rettangolare, alta e stretta, che parte dal pavimento e arriva poco sopra la metà della parete, con i bordi netti e dritti, tagliati esattamente dentro le rune e i fregi.
- La porta è una lastra di pietra massiccia e spessa, scolpita con le stesse rune della parete, aperta verso l'interno: se ne vede solo il bordo, di scorcio, lungo un lato dell'apertura.
- Oltre la soglia, delle scale di pietra buie e ripide scendono in profondità, dritte, allontanandosi da chi guarda. Si vedono i primi gradini dall'alto.
- In fondo, molto più in basso, si intravede la luce arancione e tremolante di torce lontane, che sfiora gli ultimi gradini e le pareti della scala. Le torce non si vedono.
Il resto della parete resta com'è. Nessuna maniglia, nessuna statua, nessuna figura umana, nessun oggetto.
```

### [x] `mr-ante`: Stanza del pulsante (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/mstairs-aperta.png`, le stesse scale viste da sopra. Si guarda verso
nord, con le scale alle spalle: con i gradini in primo piano Gemini li faceva salire verso il corridoio. Pietra e torce qui danno il modello a tutto il corridoio della zona 7. Il raggio
rosso è nella stanza dopo e lo specchio più avanti ancora: qui non si devono vedere.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: mr-ante. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la luce calda e tremolante viene da torce fissate molto in alto sulle pareti; non c'è nessuna lanterna, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile e la luce arancione che si vede in fondo alle scale, non l'inquadratura.

L'inizio di un corridoio antico e solenne, lunghissimo, largo e alto, visto dalla sua estremità. Il pavimento è tutto in piano, dal bordo inferiore dell'immagine fino in fondo: nessun gradino. Davanti, il corridoio si allontana dritto al centro, in prospettiva. Le pareti sono di grandi blocchi di pietra grigia, squadrati con precisione e levigati, senza incisioni; il soffitto è alto, piano e in ombra; il pavimento è di lastre di pietra lisce, vuoto. Le torce sono poche, in semplici supporti di ferro, a distanza regolare sui due lati, vicinissime al soffitto e chiaramente fuori portata: ognuna lascia un alone caldo sulla pietra, e fra una e l'altra c'è una penombra blu-grigia. In lontananza il corridoio si perde nel buio, senza che si veda la fine. Sulla parete destra, vicino a chi guarda e ad altezza d'uomo, c'è un solo pulsante rosso, rotondo e ben visibile, dentro una semplice piastra di pietra: è l'unico particolare colorato. Il pulsante non è luminoso. Nessuna porta, nessuno specchio, nessun raggio di luce, nessuna statua, nessuna runa, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `mreye`: Stanza del raggio (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/mr-ante.png`, lo stesso corridoio più avanti. Lo specchio all'inizio è
in `MRB` (`MLOC`), due stanze più a nord: da qui non si vede. Il raggio interrotto non si illustra: può
bloccarlo un oggetto qualsiasi.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: mreye. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato dalle torce fissate in alto, senza lanterna, e i bordi non sono neri. È lo stesso corridoio dell'immagine allegata, più avanti: riprendi la stessa pietra, gli stessi pilastri, le stesse torce in alto, gli stessi colori e la stessa prospettiva centrale, ma senza il pulsante rosso e senza la sua piastra.

Un tratto a metà del lungo corridoio. Qui le pareti sono di pietra levigata e lucida, più liscia di prima, con riflessi morbidi delle fiamme; il pavimento è di lastre lisce, in piano e vuoto. Il protagonista è un raggio di luce rossa: una sola linea sottile, dritta e nitida, perfettamente orizzontale, che attraversa il corridoio da una parete all'altra, a pochi centimetri dal pavimento, più o meno a metà della profondità della scena. Esce da un piccolo foro rotondo in basso nella parete sinistra e finisce in un piccolo foro uguale nella parete destra. È intero, senza interruzioni, e lascia sul pavimento subito sotto un tenue riflesso rosso. Il rosso del raggio è l'unico colore acceso oltre alle fiamme. Dietro il raggio il corridoio prosegue dritto e si perde nel buio. Nessun pulsante, nessuna porta, nessuno specchio, nessuna statua, nessun gradino, nessuna runa, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `mra`: Corridoio (illuminato; vale anche per `mrb`, `mrc`)

Riferimento da allegare: `grafica/sorgenti/zork3/mr-ante.png`. Il canale serve a far scorrere lo specchio, che ruota
sopra il foro. Questa è la versione senza specchio. Poi serve la variante `mra-specchio`: all'inizio della
partita lo specchio è in `MRB`, quindi da `mra` si vede subito a nord (condizione sul valore di `MLOC`).
In `mrc` il gioco nomina anche le statue, un po' più a nord: immagine montata da noi con le statue di `mrg`
ridotte al 43% verso il punto di fuga.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: mra. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato dalle torce fissate in alto, senza lanterna, e i bordi non sono neri. È lo stesso lungo corridoio dell'immagine allegata, più avanti: riprendi la stessa pietra, gli stessi pilastri, le stesse torce in alto, gli stessi colori e la stessa prospettiva centrale, ma senza il pulsante rosso e senza la sua piastra.

Un tratto del corridoio con le pareti di pietra squadrata. La novità è nel pavimento. Esattamente al centro corre un canale di pietra poco profondo, stretto e dritto, con i bordi netti: parte dal bordo inferiore dell'immagine e si allontana in prospettiva fino a perdersi nel buio in fondo. In primo piano, al centro della scena, il canale si allarga in un grande foro rotondo e scuro, tagliato con precisione nella pietra. Intorno al foro, incisa nelle lastre, c'è una grande rosa dei venti: una stella a otto punte dentro un cerchio, vista in prospettiva sul pavimento, con le otto punte ben visibili e regolari. È solo incisa nella pietra, dello stesso colore del pavimento, senza lettere, senza numeri e senza colori. Il resto del pavimento è in piano e vuoto. Il corridoio prosegue dritto e si perde nel buio. Nessun pulsante, nessun raggio rosso, nessuna porta, nessuno specchio, nessuna statua, nessuna acqua nel canale, nessun gradino, nessuna runa, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `mra-specchio`: variante con lo specchio a nord

Riferimento da allegare: `grafica/sorgenti/zork3/mra.png`, stessa inquadratura. Lo specchio va da parete a parete: il
gioco dice che sbarra la strada. Vale quando lo specchio è nella stanza subito a nord. Se è girato
di taglio (nord-sud) il testo parla di una parete di legno: caso raro, resta questa immagine.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici il primo tratto del corridoio, l'inquadratura, le pareti, le due torce più vicine, il soffitto, il pavimento, il canale, il foro e la rosa dei venti. Formato 16:9. Cambia una sola cosa: subito dietro la rosa dei venti, all'altezza della prima trave del soffitto, un enorme specchio chiude tutto il corridoio.
- Lo specchio è un'unica grande lastra rettangolare, piana, vista esattamente di fronte. Va dalla parete sinistra alla parete destra e dal pavimento fin quasi al soffitto, senza lasciare passaggi ai lati. Ha una cornice sottile di legno scuro, semplice, senza decorazioni.
- È montato sopra il canale, che ci finisce sotto.
- Nel vetro, leggermente più scuro e freddo, si riflette il corridoio alle spalle di chi guarda: le stesse pareti, le torce accese, il pavimento con il canale e la rosa dei venti, che si allontanano nel buio. Un paio di riflessi chiari e obliqui fanno capire che è uno specchio e non un passaggio.
- Chi guarda non si riflette: nello specchio non c'è nessuna figura umana, nemmeno un'ombra.
Il vetro è intero, senza crepe. Nessuna maniglia, nessuna porta, nessuna statua, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `mrg`: Corridoio dei Guardiani, le statue (illuminato; vale anche per `mrgw`, `mrge`)

Riferimento da allegare: `grafica/sorgenti/zork3/mra.png`, stessa inquadratura. Le statue sono luogo, non personaggi: di
pietra, immobili, impassibili. Chi ci passa davanti senza essere invisibile muore.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici il corridoio, l'inquadratura, le pareti, le torce in alto, il soffitto, il pavimento, il canale, il foro, la rosa dei venti e il fondo buio. Formato 16:9. Aggiungi solo due grandi statue di pietra, una a sinistra e una a destra, che si fronteggiano da una parte all'altra del corridoio.
- Sono identiche e perfettamente simmetriche, una lo specchio dell'altra. Stanno contro le pareti, ai lati della rosa dei venti, sotto le due torce più vicine, ognuna su un piedistallo squadrato e semplice, girate verso il centro del corridoio.
- Rappresentano antichi guerrieri in armatura pesante, massicci, molto più alti di un uomo, con un elmo chiuso che nasconde il volto. Con entrambe le mani stringono una mazza enorme e nodosa, tenuta davanti al petto, pronta a colpire.
- Sono di pietra grigia, la stessa del corridoio, un po' consumata, con gli spigoli segnati dal tempo: si deve capire subito che sono scolpite e non persone vive. Niente occhi luminosi, niente metallo, niente colori.
- La luce calda delle torce le colpisce dall'alto e lascia ombre profonde sotto l'elmo e dietro le spalle.
Il centro del corridoio resta libero e vuoto. L'atmosfera è solenne e minacciosa, silenziosa. Le statue sono intere dentro l'immagine e non coprono le torce. Nessuno specchio, nessuna porta, nessuna scritta sui piedistalli, nessuna figura umana viva, nessun oggetto a terra.
```

### [x] `mrd`: Corridoio, davanti alla grande porta (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/mra.png`, stessa inquadratura. Si guarda a nord: i Guardiani sono a sud,
alle spalle. La porta è quella di `front-door`, la stanza dopo, e lì si vedrà da vicino: qui è lontana.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici il primo tratto del corridoio, l'inquadratura, le pareti, le torce in alto, il soffitto, il pavimento, il foro e la rosa dei venti. Formato 16:9. Cambia una sola cosa: il corridoio non si perde più nel buio, ma finisce. All'altezza della terza coppia di torce c'è una parete di fondo di pietra squadrata, vista esattamente di fronte, che lo chiude.
- Al centro della parete di fondo c'è una grande porta di legno scuro, massiccia e antica, alta quasi quanto il corridoio, rettangolare, a un solo battente, di assi verticali robuste con larghe fasce di ferro. È chiusa.
- Nella porta, più o meno all'altezza della testa di un uomo, c'è un piccolo spioncino quadrato con le sbarre di ferro, buio.
- Le ultime due torce illuminano la porta con una luce calda, così si nota subito in fondo al corridoio.
- Il canale nel pavimento arriva dritto fin quasi davanti alla porta e lì finisce.
La porta è lontana e piccola nella scena, ma ben leggibile: è la meta. Nessuno specchio, nessuna statua, nessuna maniglia vistosa, nessun simbolo e nessuna scritta sulla porta, nessuna figura umana, nessun oggetto.
```

### [x] `mraw`: Stanza stretta (illuminato; vale anche per `mrbw`, `mrcw`, `mrdw`)

Riferimento da allegare: `grafica/sorgenti/zork3/mra-specchio.png`. È il passaggio a ovest fra la roccia e lo specchio,
quando questo è girato di taglio: guardando a nord, lo specchio è a destra e la roccia a sinistra. Per i luoghi a est
(`mrae`, `mrbe`, `mrce`, `mrde`) si usa la stessa immagine ribaltata, `mrae`, fatta da noi. Gemini aveva murato il fondo: riaperto da noi con quello di `mr-ante`.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: mraw. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, senza lanterna, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi lo stile, i colori, il tipo di pietra, le torce in alto e lo specchio con la cornice sottile di legno scuro, non l'inquadratura.

Un passaggio stretto e alto, lungo pochi metri, in cui si passa appena, visto in prospettiva centrale da chi lo sta percorrendo. Ha due lati molto diversi:
- a destra, per tutta la lunghezza del passaggio, c'è un unico enorme specchio piano, dal pavimento fin quasi al soffitto, visto molto di scorcio, con una cornice sottile di legno scuro. Nel vetro, un po' più freddo e scuro, si riflette la parete di fronte, di scorcio, con qualche riflesso chiaro e obliquo che fa capire che è uno specchio;
- a sinistra c'è una parete di roccia compatta, massiccia, senza aperture.
In fondo, dritto davanti a chi guarda, il passaggio si apre sul grande corridoio: se ne vede un tratto, con le pareti di pietra squadrata e due torce accese in alto, da cui arriva una luce calda che entra nel passaggio e sfuma verso chi guarda in una penombra blu-grigia. Il pavimento è di lastre di pietra lisce, in piano e vuoto. Il senso è di essere schiacciati fra la roccia e il vetro. Chi guarda non si riflette: nello specchio non c'è nessuna figura umana, nemmeno un'ombra. Il vetro è intero, senza crepe. Nessuna porta, nessuna statua, nessun canale nel pavimento, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `in-mirror`: Dentro lo specchio (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/mra.png`, per il pavimento. Si guarda il lato opposto all'entrata: i colori
devono stare al posto giusto, servono all'enigma. Pannello bianco e pannello giallo sono alle spalle. Il canale va da
davanti a dietro, come a inizio partita (`MDIR` 270); quando la scatola gira cambia, ma resta questa immagine.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: in-mirror. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce calda e morbida, senza sorgente visibile, rischiara tutto l'interno; non c'è nessuna lanterna, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile, le lastre di pietra del pavimento, il canale e la rosa dei venti, non il corridoio e non le torce.

L'interno di una grande scatola rettangolare di legno, chiusa sui lati e sopra, vista di fronte da chi è appena entrato. È più larga che profonda. I colori e le posizioni sono molto importanti:
- la parete lunga di fronte è divisa in due pannelli di legno dipinto, uguali, che si toccano al centro: quello a sinistra è tutto rosso, quello a destra è tutto nero;
- la parete corta a sinistra, vista di scorcio, è un pannello di mogano intagliato e lucidato, bruno rossastro scuro;
- la parete corta a destra, vista di scorcio, è un pannello di pino intagliato e lucidato, giallo chiaro;
- il soffitto è di legno dipinto di azzurro.
Il pavimento non è di legno: la scatola sotto è aperta e si vedono le lastre di pietra. Al centro un canale di pietra stretto e dritto va da chi guarda verso la parete di fronte; esattamente in mezzo si allarga in una piccola cavità rotonda, con intorno una rosa dei venti incisa, senza lettere.
All'altezza della vita, una robusta barra orizzontale di legno intagliato attraversa tutta la stanza, dalla parete di mogano a quella di pino, davanti ai pannelli rosso e nero. Nella barra passano due pali verticali di legno:
- uno lungo, esattamente al centro, che scende dal soffitto, attraversa la barra e arriva nella cavità rotonda, dove finisce con una corta traversa orizzontale a forma di T rovesciata;
- uno corto, all'estremità sinistra, vicino al mogano, che sporge poco sopra la barra con un'impugnatura e scende fino al pavimento.
Il senso è di essere dentro un antico meccanismo ingegnoso, costruito con cura. I colori dei pannelli sono un po' spenti dal tempo, ma ben distinti. Nessuno specchio, nessuna porta, nessun ingranaggio, nessuna leva di metallo, nessuna lettera, nessuna scritta, nessuna figura umana, nessun oggetto.
```

---

## Zona 8: il Sotterraneo

Oltre la grande porta: corridoi di marmo, le celle, il pozzo di fuoco. È la casa del Signore del Sotterraneo, la fine del viaggio.

### [x] `front-door`: Ingresso del Sotterraneo (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/mrd.png`, la stessa porta vista da lontano. Il corridoio finisce qui, a
nord; le uscite sono alle spalle. Il vecchio compare allo spioncino solo quando si bussa: nell'immagine non c'è.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: front-door. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato dalle torce fissate in alto, senza lanterna, e i bordi non sono neri. È il fondo del corridoio dell'immagine allegata, visto da vicino: riprendi la stessa porta, la stessa pietra squadrata, le stesse torce, gli stessi colori, ma da pochi passi di distanza.

La fine del lungo corridoio, vista esattamente di fronte. La parete di fondo, di grandi blocchi di pietra squadrata, occupa quasi tutta l'immagine; ai lati si vedono di scorcio, stretti, gli ultimi tratti delle due pareti del corridoio. Al centro c'è la grande porta di legno scuro, il soggetto dell'immagine: imponente, massiccia, antichissima, molto più alta di un uomo, rettangolare, a un solo battente, di assi verticali spesse, con larghe fasce orizzontali di ferro e grosse borchie. È chiusa. Più o meno all'altezza della testa di un uomo, al centro della porta, c'è un piccolo spioncino rettangolare con le sbarre di ferro: dietro è tutto buio e non si vede nessuno. La cornice è di pietra liscia, semplice e solenne. Due torce fissate in alto, una per lato, fuori portata, illuminano la porta con una luce calda; sotto, il pavimento di lastre di pietra è in piano e vuoto. Il canale nel pavimento arriva da chi guarda e finisce poco prima della porta. Il senso è di essere arrivati alla meta, davanti a qualcuno che aspetta. Nessuno specchio, nessuna statua, nessun battente a forma di animale, nessun volto dietro le sbarre, nessun simbolo, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `behind-door`: Corridoio stretto (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/front-door.png`, solo per stile e pietra. Si guarda a nord, con la porta
alle spalle. In fondo si incrocia il corridoio sud (`south-corridor`), di marmo: da qui la luce e i materiali
cambiano per tutta la zona. Sulla parete nord del marmo a volte c'è la porta di bronzo: qui non si disegna.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: behind-door. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce chiara, calma e fredda arriva dal fondo; non c'è nessuna lanterna, nessuna torcia, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile e il tipo di pietra squadrata, non la porta, non le torce e non l'inquadratura.

Un corridoio stretto e corto, dritto, visto in prospettiva centrale. Le due pareti sono vicine, di pietra grigia squadrata con grande precisione, lisce e spoglie; il soffitto è una semplice volta a botte di pietra; il pavimento è di lastre lisce, in piano, vuoto e pulito. In fondo, a pochi passi, il corridoio stretto si apre su un altro corridoio più largo e luminoso che lo incrocia ad angolo retto, da sinistra a destra: se ne vedono il pavimento e la parete di fronte, di marmo bianco lucido con venature grigie, liscia e senza aperture. La luce chiara viene da lì, si riflette sul marmo ed entra nel corridoio stretto, sfumando verso chi guarda in un grigio-blu tranquillo. Il contrasto fra la pietra grigia vicina e il marmo luminoso in fondo è il soggetto dell'immagine. Il senso è di essere entrati in un luogo abitato, curato e silenzioso. Nessuna porta, nessuna torcia, nessun canale nel pavimento, nessuna statua, nessuno specchio, nessun mobile, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `south-corridor`: Corridoio sud (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/behind-door.png`, per il marmo in fondo. Si guarda a ovest: a sinistra, al
centro, l'imbocco del corridoio stretto verso sud; a destra la parete nord; in fondo il corridoio piega a
destra, cioè a nord. La porta di bronzo nella parete nord c'è solo quando la cella 4 è al suo posto
(`LCELL=4`): va in una variante, `south-corridor-bronzo`.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: south-corridor. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: una luce chiara, calma e diffusa, senza sorgente visibile; non c'è nessuna lanterna, nessuna torcia, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi solo lo stile e il marmo bianco che si vede in fondo, non l'inquadratura.

Un corridoio di marmo largo, alto e solenne, visto nel senso della lunghezza, in prospettiva centrale. Le pareti sono del marmo più pregiato: grandi lastre bianche lucidissime con venature grigie sottili, zoccolo e cornice semplici, senza decorazioni. Il soffitto è liscio, di marmo più scuro; il pavimento è di lastre di marmo grigio chiaro, lucide, che riflettono appena le pareti.
- La parete destra è liscia e continua per tutta la lunghezza: nessuna porta e nessuna apertura.
- Nella parete sinistra, circa a metà del corridoio, c'è una sola apertura rettangolare, senza porta: l'imbocco di un passaggio stretto, di pietra grigia squadrata, più scuro del corridoio.
- In fondo il corridoio non finisce: piega ad angolo retto verso destra. Di fronte si vede la parete di marmo dell'angolo, e la luce che arriva da destra fa capire che si prosegue da quella parte.
I bianchi non sono abbaglianti: ombre morbide grigio-azzurre danno profondità al marmo. Il senso è di lusso freddo, di pulizia e di silenzio assoluto. Nessuna porta, nessuna torcia, nessuna colonna, nessuna statua, nessuno specchio, nessun mobile, nessuna finestra, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `south-corridor-bronzo`: variante con la porta di bronzo (`LCELL=4`)

Riferimento da allegare: `grafica/sorgenti/zork3/south-corridor.png`, stessa inquadratura. La stessa porta torna, vista da
dentro, in `good-cell`.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici il corridoio, l'inquadratura, tutte le lastre di marmo con le loro venature, le cornici, l'apertura a sinistra, la svolta in fondo, il pavimento e la luce. Formato 16:9. Aggiungi una sola cosa: nella parete destra, a metà del corridoio, proprio di fronte all'apertura di sinistra, c'è una porta di bronzo.
- È vista di scorcio, con la stessa prospettiva della parete, ed è alta quanto l'apertura di sinistra: parte dal pavimento, interrompe lo zoccolo e non tocca la cornice in alto.
- È a un solo battente, massiccia, di bronzo antico color oro scuro e bruno, lucido, con qualche ombra verdastra negli angoli. Ha riquadri semplici e regolari, senza figure e senza simboli, e una cornice sottile dello stesso bronzo.
- È chiusa, incassata nel marmo con precisione. Lascia un leggero riflesso dorato sul pavimento lucido.
Il bronzo è l'unico colore caldo della scena. Nessuna altra porta, nessuna maniglia vistosa, nessuna serratura, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `east-corridor`: Corridoio est (illuminato; ribaltata da noi per `west-corridor`)

Riferimento da allegare: `grafica/sorgenti/zork3/south-corridor.png`. Si guarda a nord: in fondo il corridoio si allarga un
po' e piega a sinistra, cioè a ovest. Nessuna porta lungo le pareti. Il Corridoio ovest è lo stesso ribaltato
(`west-corridor`): lì piega a destra, a est.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: east-corridor. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato: la stessa luce chiara, calma e diffusa dell'immagine allegata, senza sorgente visibile; non c'è nessuna lanterna, nessuna torcia, e i bordi non sono neri. È un altro corridoio dello stesso luogo: riprendi lo stesso marmo bianco lucido con venature grigie, lo stesso zoccolo, la stessa cornice, lo stesso soffitto scuro e lo stesso pavimento lucido, ma non l'inquadratura.

Un corridoio di marmo lungo e più stretto del precedente, visto nel senso della lunghezza da un punto un po' spostato verso destra. È completamente spoglio: le due pareti sono lisce e continue, senza porte e senza aperture. Le lastre di marmo si ripetono regolari e si allontanano in prospettiva per un lungo tratto. In fondo il corridoio si allarga leggermente, come un piccolo slargo, e piega ad angolo retto verso sinistra: di fronte si vede la parete di marmo dell'angolo, e una luce più chiara arriva da sinistra e si riflette sul pavimento. A destra, in fondo, non c'è nessuna uscita.
I bianchi non sono abbaglianti: ombre morbide grigio-azzurre danno profondità. Il senso è di una lunghezza silenziosa e un po' irreale, dove i passi rimbombano. Nessuna porta, nessuna apertura laterale, nessuna torcia, nessuna colonna, nessuna statua, nessuno specchio, nessun mobile, nessuna finestra, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `north-corridor`: Corridoio nord (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/east-corridor.png`. Si guarda a ovest: a destra (nord) la grande apertura sul
parapetto e sulla voragine, a sinistra (sud) la porta della cella, in fondo la svolta a sinistra (sud).
La porta nel gioco si apre: se serve, variante `north-corridor-aperta` (`CELL-DOOR:OPENBIT`).

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: north-corridor. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, senza lanterna e senza torce, e i bordi non sono neri: alla luce chiara e fredda del marmo si aggiunge un bagliore arancione molto forte che arriva da destra. È un altro corridoio dello stesso luogo dell'immagine allegata: riprendi lo stesso marmo bianco lucido con venature grigie, lo stesso zoccolo, la stessa cornice e lo stesso pavimento lucido, ma non l'inquadratura.

Un corridoio di marmo ampio e alto, più largo degli altri, visto nel senso della lunghezza, in prospettiva.
- Nella parete destra, a metà del corridoio, c'è una grandissima apertura, larga e senza porta, che dà su un parapetto all'aperto: si vedono un tratto di pavimento di pietra, un muretto basso di pietra grezza e, subito dietro, alte fiamme arancioni e fumo scuro che salgono da una voragine. È la sorgente della luce calda: il bagliore entra nel corridoio, colora il marmo di fronte e si riflette sul pavimento lucido.
- Nella parete sinistra, proprio di fronte a quell'apertura, c'è una sola porta, chiusa: è di legno scuro, pesante, a un solo battente, con fasce di ferro e una piccola finestrella quadrata con le sbarre, buia. È la porta di una cella e stona con il marmo lussuoso.
- In fondo il corridoio piega ad angolo retto verso sinistra: si vede la parete di marmo dell'angolo, più fredda e in ombra.
Il contrasto è fra il marmo gelido e il fuoco. Il senso è di un lusso che nasconde una prigione. Nessun'altra porta, nessuna statua, nessuna colonna, nessuno specchio, nessuna meridiana, nessun mobile, nessuna scritta, nessuna figura umana, nessun volto dietro le sbarre, nessun oggetto.
```

### [x] `parapet`: Parapetto (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/north-corridor.png`, dove il parapetto si vede di lato. Si guarda a nord, verso
la voragine; la cella è alle spalle. La meridiana con il pulsante è fissa e serve all'enigma: ha otto tacche al posto
dei numeri, e la freccia non si deve notare troppo, perché il giocatore la gira.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: parapet. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato dal fuoco: una luce arancione intensa arriva dal basso e dal fondo; non c'è nessuna lanterna, nessuna torcia, e i bordi non sono neri. Scena completamente nuova: dell'immagine allegata riprendi il muretto di pietra, il pavimento di pietra, le fiamme, il fumo e lo stile, non il corridoio di marmo e non l'inquadratura.

Un parapetto affacciato su un'enorme voragine infuocata, visto da chi ci sta sopra e guarda oltre il muretto.
- In primo piano c'è uno stretto tratto di pavimento di lastre di pietra, poi un muretto basso di pietra grezza, leggermente curvo, che attraversa tutta l'immagine da sinistra a destra.
- Oltre il muretto si apre la voragine: è circolare, larghissima, con le pareti di pietra tagliata rozzamente che scendono a perdita d'occhio. Dal fondo invisibile salgono fiamme altissime e colonne di fumo scuro che la riempiono; il bordo opposto, lontano, si intravede appena attraverso il fumo.
- Davanti al muretto, al centro, su un basso piedistallo di pietra fissato al pavimento, c'è uno strano strumento simile a una meridiana: un disco rotondo di pietra e bronzo, inclinato verso chi guarda, con un grosso pulsante rotondo e liscio al centro, una sottile freccia di bronzo che gli gira intorno e otto tacche uguali incise lungo il bordo. Niente numeri e niente lettere sul disco.
Il contrasto è fra le sagome scure della pietra e il fuoco. Il senso è di un calore insopportabile, di una potenza enorme tenuta a bada da un piccolo strumento. Nessun corridoio, nessuna porta, nessuna statua, nessun ponte, nessuna figura umana, nessuna scritta, nessun numero, nessun oggetto a terra.
```

### [x] `cell`: Cella, con la porta aperta (illuminato)

Riferimento da allegare: `grafica/sorgenti/zork3/north-corridor.png`. Nella cella si entra solo a porta aperta, quindi questa è
l'immagine normale: si guarda a nord, verso il corridoio e il parapetto. A porta chiusa (`!CELL-DOOR:OPENBIT`) si usa
`prison-cell`, che è la stessa cella chiusa. La porta di bronzo, quando c'è, è a sud, alle spalle.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cell. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato, senza lanterna e senza torce, e i bordi non sono neri: la luce arancione del fuoco entra dalla porta aperta e lascia una penombra blu-grigia negli angoli. Scena completamente nuova: dell'immagine allegata riprendi la porta di legno con la finestrella a sbarre, il marmo del corridoio, il parapetto con il muretto, le fiamme e lo stile, non l'inquadratura.

L'interno di una piccola cella di prigione, vista da dentro guardando esattamente verso la porta. Le pareti sono di grossi blocchi di pietra grigia, lisci e nudi; il soffitto è basso, di pietra; il pavimento è di lastre di pietra, vuoto. È completamente spoglia: niente letto, niente catene, niente paglia.
Al centro della parete di fronte c'è il vano della porta, rettangolare, spalancato. La pesante porta di legno scuro con le fasce di ferro e la piccola finestrella quadrata con le sbarre è aperta verso l'interno, contro la parete, a sinistra del vano. Attraverso il vano si vede, in quest'ordine di profondità: una striscia di pavimento di marmo lucido del corridoio che passa di traverso; poi la grande apertura con il parapetto e il muretto basso di pietra; infine le fiamme alte e il fumo scuro della voragine.
La luce del fuoco disegna sul pavimento della cella un rettangolo caldo, con la forma della porta. Il senso è di un posto minuscolo e senza niente, da cui si vede qualcosa di immenso. Nessun'altra porta, nessuna finestra, nessuna meridiana, nessun mobile, nessuna catena, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `prison-cell`: Cella chiusa (illuminato; anche `cell` con la porta chiusa, `!CELL-DOOR:OPENBIT`)

Riferimento da allegare: `grafica/sorgenti/zork3/cell.png`, stessa inquadratura. Dalla finestrella si vedono solo fiamme e
fumo. È anche una variante di `cell`, quindi in `alias.txt` serve la riga `prison-cell prison-cell`.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identici la cella, l'inquadratura, le pareti di pietra, il soffitto, le lastre del pavimento e la cornice di pietra della porta. Formato 16:9. Cambia questo:
- la porta di legno è chiusa: riempie tutto il vano, vista esattamente di fronte. È la stessa porta, con le stesse assi verticali, le stesse due fasce di ferro con le borchie e la stessa piccola finestrella quadrata con le sbarre, all'altezza della testa e al centro. Da questo lato non ha maniglia, né anello, né serratura;
- la porta aperta contro la parete non c'è più: al suo posto si vede la parete di pietra;
- dietro le sbarre della finestrella si vedono solo fiamme arancioni e fumo, vivide e luminose: nessun corridoio e nessun muretto;
- la luce entra solo dalla finestrella e da una fessura sottile sotto la porta: sul pavimento c'è una piccola macchia di luce arancione con l'ombra delle sbarre, e il resto della cella è in una penombra blu-grigia, più scura di prima ma ancora ben leggibile.
Il senso è di essere chiusi dentro. Nessun'altra porta, nessuna finestra, nessuna catena, nessun mobile, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `good-cell`: Cella con la porta di bronzo (illuminato)

Riferimenti da allegare: `grafica/sorgenti/zork3/prison-cell.png` (la cella) e `grafica/sorgenti/zork3/south-corridor-bronzo.png`
(la porta). Si guarda a sud: la porta di legno resta alle spalle e si riconosce dalla luce delle fiamme con l'ombra delle sbarre.
La porta di bronzo è chiusa a chiave, quindi ha la serratura. Variante possibile con la porta aperta (`BRONZE-DOOR:OPENBIT`).

```
Modifica la prima immagine allegata, la cella di pietra (rispondi solo con l'immagine, senza testo). La seconda immagine serve solo per vedere com'è fatta la porta di bronzo. Mantieni identici della prima immagine l'inquadratura, le pareti di pietra, il soffitto, le lastre del pavimento, lo stile e i colori. Formato 16:9. Ora però guardiamo la parete opposta della stessa cella. Cambia questo:
- al posto della porta di legno, nello stesso vano al centro della parete di fondo, c'è la porta di bronzo della seconda immagine, vista esattamente di fronte e chiusa: due pannelli rettangolari in rilievo, uno grande sopra e uno più piccolo sotto, cornice di bronzo, metallo dorato e caldo con un po' di verderame in basso. Riempie tutto il vano. Ha una piccola serratura di bronzo sul lato destro, a metà altezza, con il buco per la chiave. Nessuna maniglia, nessuna finestrella, nessuna fascia di ferro;
- la cornice di pietra intorno al vano resta com'era;
- la luce arriva da dietro di noi, dalla finestrella con le sbarre della porta di legno che non si vede: un riquadro di luce arancione con l'ombra di quattro sbarre verticali cade sulla parte centrale della porta di bronzo e la fa brillare. È l'unica luce della stanza;
- sul pavimento non c'è più la macchia di luce con le sbarre e sotto la porta non c'è più la fessura luminosa: c'è solo un debole riflesso dorato davanti alla porta. Il resto della cella è nella stessa penombra blu-grigia, ben leggibile.
Il senso è di aver trovato una via d'uscita preziosa in un posto misero. Nessuna porta di legno, nessuna fiamma visibile, nessun marmo, nessuna finestra, nessuna catena, nessun mobile, nessuna chiave, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `nirvana`: Tesoreria (illuminato; è il finale del gioco)

Nessun riferimento da allegare: ambiente nuovo. I certificati e la mappa ci sono, ma senza niente di leggibile.

```
Crea un'illustrazione in pixel art dettagliata, nello stile delle avventure grafiche per PC dei primi anni Novanta (VGA a 256 colori), con pixel visibili, contorni scuri netti e colori ricchi. Formato 16:9, a tutta immagine, senza cornice. Rispondi solo con l'immagine, senza testo.
Soggetto: la grande sala del tesoro di un impero sotterraneo scomparso, sfarzosa ma di gusto squisito, vista dall'ingresso, all'altezza degli occhi, in prospettiva centrale. È il finale di un lungo viaggio: deve togliere il fiato.
- La sala è ampia e alta, senza finestre: pareti di marmo chiaro con lesene dorate, soffitto a cassettoni con decorazioni in oro, pavimento di marmo lucido che riflette la luce. Al centro un lungo tappeto rosso scuro porta dritto verso il fondo.
- Ai due lati del tappeto, montagne di monete d'oro alte quanto una persona e forzieri di legno e ferro aperti, pieni di rubini, smeraldi, zaffiri e perle.
- Lungo la parete sinistra, statue antiche di marmo su piedistalli, e fra una statua e l'altra dipinti di paesaggi in cornici dorate.
- Sulla parete destra, bene in vista, una sola grande mappa su pergamena, in una cornice dorata: gallerie, fiumi, laghi e montagne sotterranee, con piccoli segni colorati nei punti importanti, senza parole né lettere. Sotto la mappa, un mobile basso con qualche curiosità: un globo di ottone, un orologio meccanico, una conchiglia, un piccolo automa.
- In fondo, al centro, alla fine del tappeto, un'elegante scrivania di legno scuro con intarsi dorati, vuota tranne un mazzetto ordinato di certificati di carta color crema con il bordo decorato e un sigillo di ceralacca rossa: troppo lontani per leggerci qualcosa.
- Luce calda e dorata da grandi lampadari di cristallo e candelabri, con riflessi scintillanti sulle monete e sulle gemme, e ombre morbide e profonde negli angoli.
Composizione ordinata e leggibile anche in piccolo: tappeto e scrivania al centro, tesori ai lati, pochi elementi grandi e ben distinti invece di tanti dettagli minuti. Nessuna figura umana viva, nessun animale, nessun trono, nessuna arma in primo piano, nessuna scritta, lettera o numero, nessuna porta, nessuna finestra.
```

### [x] `good-cell-aperta`: la porta di bronzo aperta (variante di `good-cell`, `BRONZE-DOOR:OPENBIT`)

Riferimenti da allegare: `grafica/sorgenti/zork3/good-cell.png` (da modificare) e `grafica/sorgenti/zork3/nirvana.png` (la sala
che si intravede). Il gioco dice: «uno stretto passaggio, che si apre su un locale più grande».

```
Modifica la prima immagine allegata, la cella di pietra (rispondi solo con l'immagine, senza testo). La seconda immagine serve solo per vedere la sala che si intravede in lontananza. Mantieni identici della prima immagine l'inquadratura, le pareti di pietra, il soffitto, le lastre del pavimento, la cornice di pietra del vano, lo stile e i colori. Formato 16:9. Cambia questo:
- la porta di bronzo è spalancata verso l'interno della cella: è incernierata sul lato sinistro del vano e si vede di scorcio, a sinistra dell'apertura, davanti alla parete di fondo. È la stessa porta, con i due pannelli in rilievo, il verderame in basso e la piccola serratura sul bordo libero, quello più vicino a noi. Nessuna maniglia;
- sulla porta non c'è più il riquadro di luce con le sbarre;
- oltre il vano si vede un passaggio stretto e dritto, largo quanto la porta, con pareti, soffitto e pavimento di pietra liscia, in ombra vicino a noi e sempre più illuminato verso il fondo;
- in fondo al passaggio, piccola e lontana, un'apertura dà su una sala molto più grande, immersa in una luce dorata: si intravedono solo un tratto di tappeto rosso, il marmo chiaro e il luccichio di qualche mucchio d'oro, senza altri dettagli;
- dalla porta aperta la luce dorata entra nella cella e disegna sul pavimento un rettangolo luminoso che si allarga verso di noi. Il resto della cella rimane nella penombra blu-grigia, ben leggibile.
Il senso è la meta finalmente raggiunta. Nessun'altra porta, nessuna fiamma, nessuna finestra, nessuna catena, nessun mobile nella cella, nessuna chiave, nessuna scritta, nessuna figura umana, nessun oggetto.
```

### [x] `zork-iv`: Altare sacrificale (illuminato; veduta del tavolo)

Nessun riferimento da allegare. Il testo parla di un enorme tempio primitivo, poche torce dalla luce giallastra, l'altare e
dietro la statua di un demone con zanne e artigli; il tavolo aggiunge i blocchi di basalto e i velluti sull'altare. Niente sangue, niente folla, niente figura incappucciata, niente armi.

```
Crea un'illustrazione in pixel art dettagliata, nello stile delle avventure grafiche per PC dei primi anni Novanta (VGA a 256 colori), con pixel visibili, contorni scuri netti e colori ricchi. Formato 16:9, a tutta immagine, senza cornice. Rispondi solo con l'immagine, senza testo.
Soggetto: l'interno di un enorme tempio antico e primitivo, deserto e minaccioso, visto dalla navata, all'altezza degli occhi, in prospettiva centrale.
- Il tempio è costruito in modo rozzo con giganteschi blocchi di basalto, scuri e irregolari, appena sbozzati: due file di pilastri massicci e squadrati ai lati, architravi pesanti, soffitto altissimo che si perde nel buio. Pavimento di grandi lastre consumate e sconnesse.
- Al centro, in fondo a tre gradini bassi, un grande altare: un unico blocco di pietra grezza, massiccio e squadrato, coperto da un drappo di velluto antico color prugna scuro, liso, scolorito e sfrangiato, che ricade sul davanti. Sopra non c'è niente.
- Subito dietro l'altare, enorme, alta quanto il tempio, la statua di basalto di un demone accovacciato, vista di fronte: corna ricurve, fauci spalancate con lunghe zanne, braccia protese in avanti sopra l'altare con artigli affilati, come se volesse afferrare chi guarda. È chiaramente una scultura di pietra, con crepe e scheggiature, non un essere vivo. Occhi vuoti e in ombra.
- Quattro torce accese, in rozzi supporti di ferro: due sui pilastri più vicini e due ai lati dell'altare. Gettano una luce giallastra e malata, che illumina bene l'altare e dal basso la faccia, le zanne e gli artigli della statua, e lascia i lati e il soffitto in ombra profonda.
- Colori: basalto grigio-bruno, ombre quasi nere con una punta di viola, luce giallo zolfo.
Composizione simmetrica, con pochi elementi grandi e la statua ben riconoscibile anche in piccolo. Nessun sangue, nessuna macchia rossa, nessun osso, nessun teschio, nessuna arma, nessuna figura umana, nessuna creatura viva, nessuna scritta o simbolo, nessuna porta, nessuna finestra, nessun oggetto sull'altare o a terra.
```

### [x] `north-corridor-aperta`: la porta della cella aperta (variante di `north-corridor`, `CELL-DOOR:OPENBIT`)

Riferimenti da allegare: `grafica/sorgenti/zork3/north-corridor.png` (da modificare) e `grafica/sorgenti/zork3/cell.png` (la cella).
La porta si apre verso l'interno; come in `cell`, i cardini sono a ovest, cioè sullo stipite più lontano da noi.
Se Gemini ridisegna il corridoio, si monta solo il vano della porta sull'originale.

```
Modifica la prima immagine allegata, il corridoio di marmo (rispondi solo con l'immagine, senza testo). La seconda immagine serve solo per vedere com'è fatta la cella dietro la porta. Mantieni identico tutto il resto della prima immagine: inquadratura, pareti e pavimento di marmo, soffitto, apertura a destra con le fiamme e il muretto, luci e colori. Formato 16:9. Cambia solo l'interno del vano della porta, nella parete di sinistra:
- la porta di legno è spalancata verso l'interno della cella. I cardini sono sullo stipite più lontano da noi, quindi il vano è libero e la porta si vede oltre la soglia, dentro la cella, attaccata allo stipite lontano e girata verso il buio. È la stessa porta, con le assi verticali, le due fasce di ferro con le borchie e la finestrella con le sbarre. Non sporge nel corridoio;
- nella parte del vano più vicina a noi si vede l'interno della cella: una stanza spoglia di grossi blocchi di pietra grigio-blu, in penombra, con il pavimento di lastre di pietra;
- il bagliore arancione del fuoco, che arriva dall'altro lato del corridoio, entra dal vano e disegna una striscia di luce calda sul pavimento della cella, subito oltre la soglia. Più in là la cella è scura;
- il vano, lo stipite e l'architrave di marmo restano della stessa forma, nello stesso punto e della stessa grandezza. Nel riflesso sul pavimento lucido, sotto il vano, non c'è più il legno della porta ma un'ombra scura.
Deve essere chiaro a colpo d'occhio, anche in piccolo, che la porta è aperta. Nessun'altra porta, nessuna finestra, nessun mobile, nessuna catena, nessuna scritta, nessuna figura umana, nessun oggetto.
```
