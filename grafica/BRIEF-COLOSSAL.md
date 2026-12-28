# Brief per il generatore di immagini: La Grotta Colossale (Gemini / Nano Banana)

> **In pausa dal 28/12/2026.** Cristian ha deciso che la Grotta Colossale resta solo testo: la grotta la immagina chi gioca.
> Se un giorno si riprende, lo stile Spectrum descritto qui sotto è scartato: si riparte dalle illustrazioni ricche in bianco e
> nero, colorate dallo schermo (`l-start-ricca.png` e `l-misthall-ricca.png` negli originali), e i prompt vanno riscritti.
> Restano validi l'elenco dei luoghi e la regola del ruscello.

Stesso metodo degli Zork (`grafica/BRIEF-ZORK2.md`: come si usa la chat, regole, correzioni utili).

## Le due epoche (deciso da Cristian il 27/12/2026)

Un solo gioco, due modi di giocarlo, con un pulsante ben visibile per passare dall'uno all'altro:
- **1977**, quella di partenza: com'è adesso, VT100, solo testo, col suono;
- **Anni '80**: illustrata. L'immagine sta sopra il testo e si disegna un pezzo alla volta.

Cosa cambia rispetto agli Zork:
- gli originali vanno in **`grafica/sorgenti/colossal/<luogo>.png`** (repository privato); le conversioni in
  `web/illustrazioni/colossal/`;
- **stile da computer di casa dei primi anni '80**, nello spirito dello ZX Spectrum: forme piatte, contorni neri, pochi
  colori accesi. Zork I ha 32 colori, Zork II 64, Zork III 256: qui i 15 dello Spectrum. La conversione
  (`web/grafica/pixelizza.py`) va aggiunta: tavolozza vera e, da provare, due colori per quadretto 8x8;
- i giochi illustrati di allora (Level 9 e altri) sono solo un'idea di stile: **non si allegano e non si copiano**.

Regole che non cambiano: niente oggetti che si possono prendere, niente personaggi, niente scritte leggibili (salvo
«Y2», che è scritto sulla roccia). Le creature compaiono solo nelle varianti. Nei prompt mai il titolo del gioco.

### Il ruscello, filo da seguire (deciso da Cristian il 28/12/2026)

All'aperto il ruscello porta dalla casetta alla grata: chi guarda le immagini deve poterlo seguire. Scorre sempre
**dall'alto a sinistra al basso a destra** (a valle = in basso a destra), ciano, col contorno nero e della stessa larghezza.

| Luogo | Cosa si vede |
|---|---|
| `l-start` | esce dalla casetta e scende a destra, nel canalone |
| `l-valley` | scorre a balzi su un letto di sassi e attraversa tutta l'immagine |
| `l-slit` | tutta l'acqua si butta in una fessura stretta della roccia; oltre, a valle, il letto è roccia nuda e asciutta |
| `l-grate` | solo il letto asciutto, grigio chiaro, che arriva da in alto a sinistra e finisce alla grata; niente acqua |

Negli altri luoghi all'aperto (`l-forest1`, `l-forest2`, `l-hill`, `l-roadend`, `l-cliff`, `l-ledge`) il ruscello **non si vede**:
se manca, si è fuori strada. Per i tre luoghi dopo `l-start` conviene allegare l'immagine precedente già approvata e
aggiungere al prompt: «Il ruscello è lo stesso dell'immagine allegata: stesso colore, stessa larghezza, stessa direzione».

## Messaggio iniziale

```
Ti chiederò una serie di illustrazioni per i luoghi di un'avventura testuale: una casetta di mattoni in una foresta e, lì sotto, una grotta enorme piena di meraviglie.
Regole per tutte le immagini:
- Stile: schermata di un'avventura illustrata per un computer di casa dei primi anni '80, a bassa risoluzione (circa 256x144, pixel grandi e ben visibili). Forme piatte e semplici, riempite con un colore solo, contorni neri netti spessi un pixel. Nessuna sfumatura, nessun anti-aliasing, nessuna trama fine. Per le ombre usa il nero pieno o, poco, un retino a scacchiera. Non un'illustrazione moderna, non pixel art dettagliata di oggi.
- Colori: solo nero, bianco, grigio chiaro, blu, rosso, magenta, verde, ciano e giallo, accesi, più la versione un po' più scura di ognuno. Tre o quattro colori per immagine, in zone grandi e ben separate. Niente marroni, niente arancioni, niente tinte pastello.
- Composizione: pochi elementi grandi, riconoscibili a colpo d'occhio anche in piccolo.
- Formato orizzontale largo, 16:9. Lascia un po' di spazio sopra e sotto il soggetto principale, perché l'immagine verrà ritagliata.
- Nessun personaggio, nessuna creatura, nessuna scritta, nessun logo, nessuna cornice.
- Mostra solo il luogo, non oggetti sparsi che si potrebbero raccogliere.
- Atmosfera: curiosità e meraviglia, un po' ingenua. Mai macabra.
- Se indico «luogo all'aperto», è giorno. Se indico «grotta», il fondo è nero e le rocce hanno un colore acceso, diverso da zona a zona.
Rispondi a ogni mia richiesta con una sola immagine, senza testo. Ora non generare niente: rispondi solo «Pronto».
```

## La prova: tre luoghi e una variante

Servono a fissare lo stile. Finché non è approvato non si va avanti con gli altri.

### [ ] `l-start`: Davanti alla casetta (all'aperto)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: l-start. Segui le regole del messaggio iniziale. Formato 16:9. Luogo all'aperto.

La fine di una strada sterrata, davanti a una casetta di mattoni, nella foresta.
- Al centro, un po' a destra, la casetta: piccola, bassa, a un solo piano, con le pareti di mattoni rossi segnate da poche righe nere, il tetto grigio chiaro a due spioventi e una porta aperta, nera all'interno.
- La strada gialla arriva dal basso a sinistra, si restringe in prospettiva e finisce davanti alla porta.
- Un ruscelletto ciano esce dalla base della casetta, sul lato destro, e scende verso il basso a destra, dove il terreno si apre in un piccolo canalone.
- Intorno, un prato verde piatto e una fila di alberi dalla chioma tonda, verde più scuro, col contorno nero e il tronco nero. Dietro, il cielo ciano senza nuvole.
Nessuna persona, nessun animale, nessuna scritta, nessuna torre, nessun oggetto a terra.
```

### [ ] `l-misthall`: Sala delle Nebbie (grotta)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: l-misthall. Segui le regole del messaggio iniziale. Formato 16:9. Grotta.

Una sala sotterranea immensa, vista da un'estremità: si allunga davanti a noi fin dove si perde nel nero.
- Le pareti di roccia blu, sfaccettate in grandi piani piatti col contorno nero, convergono verso il fondo in prospettiva. Il soffitto è altissimo e nero.
- Nelle due pareti, a sinistra e a destra, si apre qualche passaggio ad arco, nero all'interno.
- In primo piano, un po' a sinistra, un'ampia scalinata di pietra grigio chiaro scende nel pavimento, verso il buio.
- Fili di nebbia bianca, lunghi, sottili e ondulati, attraversano la sala a mezza altezza e strisciano sul pavimento. Sono strisce piatte dal bordo netto, senza trasparenze, e sembrano quasi vive.
Colori: blu, nero, bianco e grigio chiaro. Nessuna persona, nessuna creatura, nessun volto nella nebbia, nessuna torcia, nessun oggetto a terra.
```

### [ ] `l-kinghall`: Antro del Re della Montagna (grotta)

È l'immagine di quando il serpente non c'è più. Si genera per prima, poi da lei si ricava la variante.

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: l-kinghall. Segui le regole del messaggio iniziale. Formato 16:9. Grotta.

Un grande antro solenne, scavato dalla natura ma simile alla sala di un trono, da cui partono passaggi in tutte le direzioni.
- Pareti di roccia magenta, in grandi piani piatti col contorno nero, con costoloni di pietra che salgono come colonne e si uniscono in alto in una volta.
- Tre grandi aperture ad arco, nere all'interno: una al centro in fondo, una a sinistra e una a destra.
- Pavimento giallo di lastre larghe, segnate da poche righe nere in prospettiva, sgombro al centro.
- Il soffitto si perde nel nero.
Composizione quasi simmetrica, con molto spazio libero al centro del pavimento. Colori: magenta, giallo e nero. Nessun trono, nessuna persona, nessuna creatura, nessuna scritta, nessun oggetto a terra.
```

### [ ] `l-kinghall-serpente`: col serpente (variante di `l-kinghall`, la prima che si vede)

Riferimento da allegare: `grafica/sorgenti/colossal/l-kinghall.png`.

```
Modifica l'immagine allegata (rispondi solo con l'immagine, senza testo). Mantieni identico tutto il resto: inquadratura, pareti, archi, pavimento, colori e stile. Formato 16:9. Aggiungi solo un enorme serpente verde al centro del pavimento, che sbarra la strada:
- il corpo è grosso e arrotolato in due o tre spire larghe, la testa è alzata e rivolta verso di noi, con la bocca aperta, due denti e la lingua rossa biforcuta;
- è disegnato come il resto: verde piatto e acceso, contorno nero netto, poche macchie di verde più scuro, occhi gialli;
- copre in parte l'arco centrale, mentre i due archi laterali restano visibili.
Feroce ma da fiaba, non realistico. Nessun sangue, nessun osso, nessuna persona, nessun altro animale.
```

## Elenco

**83 immagini per 162 luoghi**, più le varianti. Le prime 25 (blocco 1) coprono 87 luoghi. `[x]` quando
l'originale c'è. «Vale anche per» = stessa immagine (alias); «ribaltata per» = la stessa allo specchio. Gli alias dei
canyon e dei corridoi sono una proposta: se due luoghi si rivelano troppo diversi, si dividono.

### Blocco 1: le ripetute (5)

- [ ] `l-forest1` Foresta; vale anche per `l-forest3`, `l-forest5`, `l-forest7`, `l-forest9`, `l-forest11`, `l-forest13`, `l-forest15`, `l-forest17`, `l-forest19`, `l-forest21`
- [ ] `l-forest2` Foresta; vale anche per `l-forest4`, `l-forest6`, `l-forest8`, `l-forest10`, `l-forest12`, `l-forest14`, `l-forest16`, `l-forest18`, `l-forest20`, `l-forest22`
- [ ] `l-alike1` Labirinto; vale anche per `l-alike2`, `l-alike3`, `l-alike4`, `l-alike5`, `l-alike6`, `l-alike7`, `l-alike8`, `l-alike9`, `l-alike10`, `l-alike11`, `l-alike12`, `l-alike13`, `l-alike14`
- [ ] `l-different1` Labirinto; vale anche per `l-different2`, `l-different3`, `l-different4`, `l-different5`, `l-different6`, `l-different7`, `l-different8`, `l-different9`, `l-different10`, `l-different11`
- [ ] `l-mazeend1` Vicolo cieco; vale anche per `l-mazeend2`, `l-mazeend3`, `l-mazeend4`, `l-mazeend5`, `l-mazeend6`, `l-mazeend8`, `l-mazeend9`, `l-mazeend10`, `l-mazeend11`, `l-mazeend12`, `l-deadend13`, `l-deadend7`, `l-deadcrawl`, `l-culdesac`, `l-reachdead`

### Blocco 1: i luoghi più belli (20)

- [ ] `l-start` Davanti alla casetta
- [ ] `l-building` Nella casetta
- [ ] `l-grate` Fuori dalla grata
- [ ] `l-birdchamber` Camera dell'uccellino
- [ ] `l-misthall` Sala delle Nebbie
- [ ] `l-eastbank` Crepaccio, lato est; ribaltata per `l-westbank`
- [ ] `l-kinghall` Antro del Re della Montagna
- [ ] `l-y2` Y2
- [ ] `l-window1` Finestra sul pozzo; vale anche per `l-window2`
- [ ] `l-giantroom` Stanza del Gigante
- [ ] `l-waterfall` Caverna della cascata
- [ ] `l-eastend` Due Pozzi, lato est; ribaltata per `l-westend`
- [ ] `l-oriental` Stanza Orientale
- [ ] `l-mirrorcanyon` Canyon dello Specchio
- [ ] `l-reservoir` Bacino, lato sud
- [ ] `l-swchasm` Baratro, lato sud-ovest; ribaltata per `l-nechasm`
- [ ] `l-breathtaking` Panorama mozzafiato
- [ ] `l-barrenroom` Stanza Brulla
- [ ] `l-softroom` Stanza Morbida
- [ ] `l-shellroom` Stanza delle Conchiglie

### Blocco 2: fuori e galleria d'ingresso (11)

- [ ] `l-hill` Collina
- [ ] `l-roadend` Fine della strada
- [ ] `l-valley` Valle
- [ ] `l-slit` Fessura nel ruscello
- [ ] `l-cliff` Orlo del dirupo
- [ ] `l-ledge` Sporgenza
- [ ] `l-belowgrate` Sotto la grata
- [ ] `l-cobble` Passaggio dei ciottoli
- [ ] `l-debris` Stanza dei detriti
- [ ] `l-awkward` Canyon scomodo
- [ ] `l-pittop` In cima al piccolo pozzo

### Blocco 3: intorno all'Antro del Re e alle due sale (16)

- [ ] `l-nugget` Stanza della pepita
- [ ] `l-mistwest` Sala delle Nebbie, lato ovest
- [ ] `l-jumble` Ammasso di rocce; vale anche per `l-boulders1`
- [ ] `l-floorhole` Buco nel pavimento
- [ ] `l-westside` Camera laterale ovest; vale anche per `l-southside`
- [ ] `l-broken` Passaggio sporco; vale anche per `l-crossover`, `l-roughhewn`, `l-corridor`
- [ ] `l-dusty` Stanza delle rocce polverose
- [ ] `l-smallpitbrink` Orlo del pozzetto
- [ ] `l-smallpit` Fondo del pozzetto
- [ ] `l-longeast` Lunga sala, lato est; ribaltata per `l-longwest`
- [ ] `l-westpit` Pozzo ovest
- [ ] `l-eastpit` Pozzo est
- [ ] `l-incline` Ripido pendio
- [ ] `l-immense` Passaggio immenso
- [ ] `l-cavein` Frana
- [ ] `l-narrow` Corridoio stretto

### Blocco 4: Trapunta, canyon e stanze nascoste (19)

- [ ] `l-bedquilt` Trapunta
- [ ] `l-swisscheese` Stanza del Groviera
- [ ] `l-slab` Stanza del Lastrone
- [ ] `l-complex` Incrocio complicato
- [ ] `l-arched` Sala ad arco
- [ ] `l-anteroom` Anticamera
- [ ] `l-wittsend` Disperazione di Witt
- [ ] `l-lowroom` Grande stanza bassa; vale anche per `l-large`
- [ ] `l-storeroom` Dispensa dell'orco
- [ ] `l-secret1` Canyon segreto; vale anche per `l-secret2`, `l-secret3`, `l-secret4`, `l-secret5`, `l-secret6`, `l-wideplace`
- [ ] `l-tall` Canyon alto; vale anche per `l-tightplace`
- [ ] `l-threejunction` Incrocio dei tre canyon
- [ ] `l-sloping1` Corridoio in pendenza; vale anche per `l-winding`, `l-treacherous`, `l-steep`
- [ ] `l-topstalactite` In cima alla stalattite
- [ ] `l-misty` Caverna nebbiosa
- [ ] `l-alcove` Alcova
- [ ] `l-plover` Stanza del Piviere
- [ ] `l-darkroom` Camera oscura
- [ ] `l-pitbrink` Orlo del pozzo

### Blocco 5: bacino, parete, vulcano e deposito (12)

- [ ] `l-resbottom` Fondo del bacino
- [ ] `l-resnorth` Bacino, lato nord
- [ ] `l-cliffbase` Base della parete
- [ ] `l-clifface` Sulla parete
- [ ] `l-cliffledge` Cornice di roccia
- [ ] `l-fork` Bivio
- [ ] `l-warmwalls` Incrocio delle pareti calde
- [ ] `l-limestone` Passaggio di calcare
- [ ] `l-boulders2` Camera dei Macigni
- [ ] `l-barrenfront` Davanti alla Stanza Brulla
- [ ] `l-ne` Deposito, lato nord-est
- [ ] `l-sw` Deposito, lato sud-ovest

### Varianti possibili (una quindicina, da decidere strada facendo)

- [ ] `l-kinghall-serpente`: col serpente
- [ ] `l-grate-aperta`: la grata aperta
- [ ] `l-eastbank-ponte`: il ponte di cristallo (ribaltata per `l-westbank`)
- [ ] `l-westpit` con la pianta piccola, alta e gigantesca (3); `l-eastend` con la cima della pianta che spunta
- [ ] il canyon segreto col drago e quello senza (`l-secret4` e `l-secret5`: controllare quali nei sorgenti)
- [ ] `l-swchasm-ponte`, col troll e senza (il ponte può crollare)
- [ ] `l-barrenroom-orso`
- [ ] `l-reservoir-aperto`: le acque divise
- [ ] `l-immense`: la porta arrugginita aperta
