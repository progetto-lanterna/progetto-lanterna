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
`south-of-house`, `kitchen`, `living-room`, `up-a-tree`, `grating-clearing`, `clearing`, `forest-1`, `cliff-middle`, `canyon-view`, `canyon-bottom`, `end-of-rainbow`, `attic`, `cellar`, `troll-room`, `east-of-chasm`, `gallery`, `studio`, `ew-passage`, `round-room`, `loud-room`, `ns-passage`, `chasm-room`, `deep-canyon`, `engravings-cave`, `dome-room`, `torch-room`, `north-temple`, `south-temple`, `egypt-room`, `mirror-room-1`, `tiny-cave`, `cold-passage`, `dam-room` (Gemini).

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

### [x] `attic`: Soffitta (buio: lanterna)

```
Prossimo luogo: attic. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

La soffitta della vecchia casa di legno: travi del tetto inclinate e basse, polvere, ragnatele, vecchie assi del pavimento. Nessuna finestra. L'unica uscita è una scala di legno che scende, con l'apertura nel pavimento in primo piano. Contro una parete un vecchio tavolo di legno, vuoto. Nessun altro oggetto. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `cellar`: Cantina (buio: lanterna)

```
Prossimo luogo: cellar. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una cantina buia e umida, con pareti di pietra grezza e pavimento di terra battuta. Sulla sinistra il fondo di una ripida rampa di metallo liscio che scende dall'alto, impossibile da risalire. Sul fondo un passaggio stretto che si allontana nel buio; sulla destra l'imbocco basso di un cunicolo. Nessun oggetto. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `troll-room`: La stanza del troll (buio: lanterna)

```
Prossimo luogo: troll-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una piccola stanza scavata nella roccia, con un passaggio sul fondo e uno sulla destra, e sulla sinistra un buco irregolare nella parete, dall'aria minacciosa. Le pareti sono sfregiate da graffi profondi, come colpi d'ascia, e da macchie scure. Nessun personaggio e nessuna arma: la stanza è vuota ma inquietante. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `east-of-chasm`: A est del baratro (buio: lanterna)

```
Prossimo luogo: east-of-chasm. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Il bordo di un baratro profondissimo nella roccia, di cui non si vede il fondo: solo nero. Chi guarda è sul bordo est; un sentiero di roccia corre lungo il bordo verso destra, e sulla sinistra si apre un passaggio stretto nella parete. Senso di vertigine. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `gallery`: Galleria

```
Prossimo luogo: gallery. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una galleria d'arte sotterranea, con pareti di pietra intonacate e un pavimento di legno. Alle pareti molte cornici dorate vuote e i segni chiari dove erano appesi i quadri: tutti rubati. Due uscite: un'arcata sul fondo e una porta sulla sinistra. Luce soffusa, come di lampade antiche alle pareti. Nessun quadro.
```

### [x] `studio`: Studio (buio: lanterna)

```
Prossimo luogo: studio. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Lo studio abbandonato di un artista, sotto terra. Pareti e pavimento sono schizzati di vernice di tantissimi colori diversi. Alle pareti niente di appeso. Sul fondo una porta aperta, anch'essa coperta di schizzi di vernice. Sulla destra un vecchio camino da cui sale una canna fumaria buia e stretta. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `ew-passage`: Passaggio est-ovest (buio: lanterna)

```
Prossimo luogo: ew-passage. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Un passaggio stretto nella roccia che corre da sinistra a destra davanti a chi guarda. Sulla parete di fondo, al centro, l'imbocco di una scala stretta di pietra che scende nel buio. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

La prima volta Gemini ha rifatto la troll-room con una scala in fondo. Correzione usata:

```
Rifai ew-passage con un'inquadratura diversa dalla troll-room: non una stanza, ma un corridoio di roccia stretto e basso, visto di lato, che attraversa l'immagine da sinistra a destra e sparisce nel buio a entrambe le estremità. Nella parete di fondo, al centro, l'imbocco stretto di una scala di pietra che scende. Niente aperture ai lati come nella troll-room. Stesso stile e stessa luce di lanterna.
```

### [x] `round-room`: Stanza rotonda (buio: lanterna)

```
Prossimo luogo: round-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una grande stanza circolare di pietra, con aperture ad arco tutto intorno, in ogni direzione. Parecchie aperture sono bloccate da crolli di massi e detriti; alcune restano libere e buie. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `loud-room`: Stanza del frastuono (buio: lanterna)

```
Prossimo luogo: loud-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9, inquadratura diversa dalle stanze di roccia precedenti.

Una sala di roccia enorme e altissima: il soffitto non si vede, le pareti salgono e si perdono nel buio. Un passaggio stretto la attraversa da sinistra a destra, e sul fondo una scala di pietra sale verso l'alto. L'aria sembra vibrare per un rombo assordante d'acqua che scorre da qualche parte: polvere sospesa, piccoli sassi che tremano a terra. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `ns-passage`: Passaggio nord-sud (buio: lanterna)

```
Prossimo luogo: ns-passage. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9, inquadratura diversa dalle stanze di roccia precedenti.

Un passaggio di roccia alto e stretto, visto per il lungo: si allontana dritto davanti a chi guarda. Più avanti, sulla destra, si biforca in un secondo passaggio che piega in diagonale. Pareti verticali, soffitto alto e irregolare. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `chasm-room`: Baratro (buio: lanterna)

```
Prossimo luogo: chasm-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9, inquadratura diversa da east-of-chasm.

Un lungo baratro attraversa la scena in diagonale, dal basso a sinistra verso l'alto a destra, e un sentiero di roccia lo costeggia sul lato più vicino a chi guarda. Il fondo del baratro non si vede. Nella parete di roccia accanto al sentiero si apre una fessura stretta che diventa un passaggio. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `deep-canyon`: Canyon profondo (buio: lanterna)

```
Prossimo luogo: deep-canyon. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Il bordo sud di un canyon sotterraneo profondo: chi guarda è sul ciglio, e dall'altra parte la parete di roccia scende ripida nel buio. Dal basso sale il rumore di acqua che scorre (qualche riflesso lontano in fondo). In primo piano una scala di pietra scende lungo la parete; ai lati si aprono alcuni passaggi. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `engravings-cave`: Grotta delle incisioni (buio: lanterna)

```
Prossimo luogo: engravings-cave. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una grotta bassa, con il soffitto di roccia vicino alla testa. Sulla parete di fondo antiche incisioni consumate dal tempo: figure e simboli astratti, nessuna lettera leggibile. Un passaggio esce a sinistra, in diagonale, e un altro a destra. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `dome-room`: Stanza della cupola (buio: lanterna)

```
Prossimo luogo: dome-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Il bordo di una grande cupola di pietra vista dall'interno, in alto: chi guarda è su una stretta passerella che gira tutto intorno alla cupola, protetta da una ringhiera di legno. Al centro la cupola si apre sul vuoto: molto più in basso, nel buio, si intravede il pavimento di un'altra stanza. Nessuna corda. Vertigine. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `torch-room`: Stanza della torcia (buio: lanterna)

```
Prossimo luogo: torch-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. È la stanza sotto la cupola di dome-room, vista dal basso.

Una grande stanza di pietra. In alto una grande cupola, e lassù, lungo il bordo della cupola, una ringhiera di legno. Al centro della stanza un piedistallo di marmo bianco, vuoto. Sul fondo una porta ben visibile che dà su una scala che scende. Nessuna corda, nessuna torcia. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `north-temple`: Tempio

```
Prossimo luogo: north-temple. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Luogo illuminato, non serve la lanterna.

L'estremità nord di un grande tempio antico e sotterraneo, solenne. Sulla parete di destra un'antica iscrizione incisa nella pietra, in caratteri di una lingua dimenticata (simboli, nessuna lettera leggibile); sotto l'iscrizione una scala che scende. La parete di sinistra è di granito compatto. In fondo, verso chi guarda, enormi colonne di marmo. Luce fioca e calda che sembra venire dal tempio stesso. Nessun oggetto sul pavimento.
```

### [x] `south-temple`: Altare

```
Prossimo luogo: south-temple. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Stesso tempio di north-temple, luogo illuminato.

L'estremità sud del grande tempio sotterraneo. Davanti a chi guarda un altare di pietra, vuoto: niente candele, niente libri. In un angolo del pavimento un piccolo buco scuro che scende nel buio. Colonne e pareti di pietra come in north-temple, luce fioca e calda, atmosfera sacra e silenziosa.
```

### [x] `egypt-room`: Stanza egizia (buio: lanterna)

```
Prossimo luogo: egypt-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una stanza di pietra che sembra una tomba egizia: pareti di blocchi squadrati dipinte con figure in stile egizio e geroglifici (solo decorativi, nessuna scritta leggibile), colori sbiaditi ocra, turchese e rosso. Sulla sinistra una scala che sale. Nessun sarcofago e nessun oggetto: la tomba è vuota. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `mirror-room-1`: Stanza dello specchio (buio: lanterna; vale anche per `mirror-room-2`)

```
Prossimo luogo: mirror-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una grande stanza quadrata di pietra con il soffitto alto. Tutta la parete di fondo è occupata da un enorme specchio antico con una cornice di pietra, che riflette la stanza e la luce della lanterna (ma nessuna persona: il riflesso mostra solo la stanza vuota). Passaggi bui a sinistra, a destra e alle spalle di chi guarda. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `tiny-cave`: Grotta (buio: lanterna; vale anche per `small-cave`)

```
Prossimo luogo: tiny-cave. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9, inquadratura diversa dalle grotte precedenti.

Una grotta minuscola, di roccia, con due ingressi: uno a sinistra e uno sul fondo. In primo piano, nel pavimento, l'imbocco di una scala di pietra stretta che scende in un buio fitto e minaccioso. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `cold-passage`: Passaggio freddo (buio: lanterna)

```
Prossimo luogo: cold-passage. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9, inquadratura diversa dai passaggi precedenti.

Un corridoio di roccia freddo e umido: acqua che gocciola, pareti lucide di umidità, qualche goccia di brina. Il passaggio arriva da destra e piega verso chi guarda, diventando un sentiero che scende. Luce fredda, toni più azzurri delle altre grotte. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `dam-room`: Diga

```
Prossimo luogo: dam-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Luogo illuminato, non serve la lanterna.

La sommità di una grande diga di cemento in una caverna sotterranea immensa, illuminata da lampade industriali vecchio stile. Chi guarda sta sulla passerella in cima alla diga. A sinistra un grande bacino d'acqua scura e calma; a destra, molto più in basso, il letto del fiume. Sulla passerella un pannello di controllo di metallo con un grosso bullone e sopra una piccola bolla di plastica verde. Sentieri che partono dalla diga. Atmosfera da vecchia attrazione turistica abbandonata.
```

### [x] `dam-lobby`: Atrio della diga (rigenerata: la prima versione mostrava la diga all'aperto)

```
Prossimo luogo: dam-lobby. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Luogo illuminato, non serve la lanterna.

La vecchia sala d'attesa per i visitatori di una diga, scavata nella roccia: panche di legno, un bancone vuoto, vecchi manifesti sbiaditi alle pareti (senza scritte leggibili). Due porte aperte, una sul fondo e una a destra, con sopra un cartello "privato" (cartello vuoto, nessuna scritta leggibile). A sinistra un'apertura da cui parte un sentiero verso la cima della diga. Nessun oggetto sul bancone. Luce di lampade elettriche vecchio stile.

Importante: tutto è sottoterra, come nell'immagine dam-room di questa chat. Dall'apertura a sinistra non si vedono cielo, alberi né luce del giorno: si vede l'interno di un'enorme caverna buia, con la sommità della diga di cemento illuminata da lampade industriali vecchio stile.
```

### [x] `maintenance-room`: Sala manutenzione (buio: lanterna)

```
Prossimo luogo: maintenance-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

La sala manutenzione di una vecchia diga, saccheggiata: scaffali di metallo vuoti, armadietti aperti e vuoti, tubi lungo il soffitto. Sulla parete di fondo una fila di quattro grandi pulsanti colorati: blu, giallo, marrone e rosso. Una porta a sinistra e una alle spalle di chi guarda. Nessun attrezzo in giro. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `dam-base`: Base della diga (rigenerata: la prima versione era all'aperto)

```
Prossimo luogo: dam-base. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Luogo illuminato, non serve la lanterna. Inquadratura diversa dall'immagine dam-room.

Ai piedi della stessa grande diga di cemento dell'immagine dam-room, vista dal basso: incombe sullo sfondo, in alto, e sulla sommità si vedono le lampade industriali vecchio stile. Davanti a chi guarda scorre un fiume freddo e scuro che si allontana verso destra. Lungo il fiume si alzano alte scogliere bianche, come pareti gigantesche ai due lati. Una piccola riva di sassi in primo piano.

Importante: tutto è sottoterra, dentro una caverna immensa. Niente cielo, niente vegetazione, niente luce del giorno: sopra le scogliere c'è solo la volta di roccia che si perde nel buio. La luce viene dalle lampade della diga e si riflette sull'acqua.
```

### [x] `reservoir-south`: Bacino (vale anche per `reservoir` e `reservoir-north`)

```
Prossimo luogo: reservoir. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una grande caverna sotterranea con un lago scuro e calmo, troppo largo e profondo per attraversarlo a nuoto. Chi guarda è su una riva di roccia in primo piano; dall'altra parte del lago, lontana, si intravede la riva opposta. Sulla destra, in lontananza, la sagoma della diga che chiude il lago. Riflessi della luce della lanterna sull'acqua. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `stream-view`: Vista sul torrente (buio: lanterna; vale anche per `in-stream`)

```
Prossimo luogo: stream-view. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Un sentiero di roccia accanto a un torrente sotterraneo che scorre placido da sinistra a destra, fra pareti di roccia tortuose. Acqua limpida e scura, qualche sasso. Una piccola spiaggia stretta di sabbia sulla riva. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [x] `atlantis-room`: Stanza di Atlantide (buio: lanterna)

```
Prossimo luogo: atlantis-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una stanza antica rimasta a lungo sott'acqua: colonne e pareti di pietra lavorata, coperte di alghe secche, conchiglie e incrostazioni, pozze d'acqua sul pavimento. Sul fondo un'uscita ad arco; a destra una scala di pietra che sale. Nessun oggetto, nessun tridente. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

## Gruppi: un'immagine per più luoghi

Dopo ogni immagine si aggiungono gli alias in `web/illustrazioni/alias.txt` (es.
`maze-2 maze-1`). Il fiume si fa in barca: la prua della barca resta in basso, sempre uguale.
La diga, il fiume e le Bianche Scogliere sono sottoterra; la luce del giorno compare solo
in `river-5`, verso le cascate.

### [ ] `maze-1`: Labirinto (buio: lanterna; vale per `maze-1`…`maze-15` tranne `grating-room`)

```
Prossimo luogo: maze-1. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Un piccolo incrocio dentro un labirinto di passaggi stretti e tortuosi nella roccia, tutti uguali: tre o quattro cunicoli bassi partono in direzioni diverse e dopo pochi passi curvano e spariscono nel buio. Pareti di roccia grigia senza segni particolari, pavimento di terra battuta. Nessun oggetto, nessuno scheletro. Inquadratura diversa dalla troll-room: non una stanza, ma un nodo di cunicoli che dà un senso di disorientamento. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [ ] `dead-end-1`: Vicolo cieco del labirinto (buio: lanterna; vale per `dead-end-1`…`dead-end-4`)

```
Prossimo luogo: dead-end-1. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Un cunicolo stretto e basso nella roccia, uguale a quelli del labirinto dell'immagine maze-1, che dopo pochi passi finisce contro una parete di roccia compatta. Nessuna uscita se non alle spalle di chi guarda. Nessun oggetto. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [ ] `grating-room`: Stanza della grata (buio: lanterna)

```
Prossimo luogo: grating-room. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una piccola stanza di roccia ai margini del labirinto dell'immagine maze-1, con passaggi stretti che partono verso il buio. Nel soffitto, al centro, una grata di ferro quadrata e robusta, chiusa, da cui filtra un filo sottile di luce del giorno che cade sul pavimento coperto di foglie secche. Nessun oggetto, nessuna chiave. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [ ] `river-1`: Fiume Frigido vicino alla diga (in barca)

```
Prossimo luogo: river-1. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Luogo illuminato, non serve la lanterna.

Chi guarda è seduto in una piccola barca gonfiabile, di cui si vede solo la prua in basso, al centro. La barca è sul Fiume Frigido, un fiume sotterraneo largo e calmo che scorre dentro una caverna immensa, come nelle immagini dam-room e dam-base. Alle spalle, fuori dall'inquadratura, c'è la diga: la sua luce calda, da lampade industriali vecchio stile, si riflette sull'acqua scura. Sulla riva sinistra un piccolo approdo di pietra. Il fiume si allontana verso il buio davanti a chi guarda. Niente cielo, niente vegetazione.
```

### [ ] `river-2`: Fiume Frigido (in barca; buio: lanterna; vale anche per `river-3` e `river-4`)

```
Prossimo luogo: river-2. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Chi guarda è seduto nella stessa piccola barca gonfiabile dell'immagine river-1, di cui si vede solo la prua in basso. Il fiume sotterraneo scorre più veloce e fa una curva dentro la caverna. Sulla riva destra si alzano altissime scogliere bianche, come pareti gigantesche che si perdono nel buio in alto; sulla riva sinistra grossi massi impediscono di approdare. Sotto le scogliere, più avanti, una spiaggia stretta. Niente cielo. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [ ] `river-5`: Fiume Frigido prima delle cascate (in barca)

```
Prossimo luogo: river-5. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9. Luogo illuminato, non serve la lanterna.

Chi guarda è seduto nella stessa piccola barca gonfiabile dell'immagine river-1, di cui si vede solo la prua in basso. Il fiume corre veloce e agitato, con spruzzi e schiuma bianca, verso una grande apertura della caverna da cui entra la luce del giorno: là, poco più avanti, l'acqua sparisce oltre il bordo di un'enorme cascata, e si alza una nebbia di goccioline. Sulla riva destra un ampio approdo di sassi. Sensazione di pericolo imminente e di rombo assordante.
```

### [ ] `white-cliffs-north`: Bianche Scogliere (buio: lanterna; vale anche per `white-cliffs-south`)

```
Prossimo luogo: white-cliffs-north. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Una stretta striscia di spiaggia di sabbia e sassi ai piedi di altissime scogliere bianche, le stesse dell'immagine river-2, dentro una caverna immensa. A sinistra scorre il fiume scuro. Un sentiero stretto corre lungo la base delle scogliere e si allontana verso il fondo dell'immagine. Nella parete delle scogliere, a destra, un passaggio angusto e buio entra nella roccia. Niente cielo, niente barca. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

### [ ] `mine-1`: Miniera di carbone (buio: lanterna; vale per `mine-1`…`mine-4` e `dead-end-5`)

```
Prossimo luogo: mine-1. Segui le regole di BRIEF.md. Stile pixel art anni '80 come l'immagine south-of-house di questa chat: pixel grandi e visibili, 16 colori, dithering, contorni neri. Non un'illustrazione dipinta. Formato 16:9.

Un tratto qualunque di una vecchia miniera di carbone abbandonata: una galleria bassa sostenuta da vecchie travi di legno, pareti nere con venature di carbone lucido, polvere scura sul pavimento. Più avanti la galleria si divide in due o tre cunicoli uguali che spariscono nel buio. Nessun binario, nessun carrello, nessun attrezzo. Inquadratura diversa dal labirinto dell'immagine maze-1: qui si vede il legno delle armature e il nero del carbone. Il luogo è buio: è illuminato solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi della scena sfumano nell'oscurità.
```

Gli alias si aggiungono a `web/illustrazioni/alias.txt` quando l'immagine c'è (già fatti:
`mirror-room-2` → `mirror-room-1`, `small-cave` → `tiny-cave`; `reservoir` e
`reservoir-north` → `reservoir-south`, `in-stream` → `stream-view`). I prompt dei gruppi
(labirinto, fiume in barca, scogliere bianche, miniera) sono qui sopra.

Luoghi bui: il prompt chiede la luce della lanterna e il convertitore scurisce i bordi
da solo. Se Gemini li ha già scuriti molto, l'effetto doppio nasconde mezza scena: in
`parametri.txt` si mette `lanterna=0.4` (come `east-of-chasm`). Gemini tende a riusare
l'inquadratura della troll-room per le stanze di roccia: i nuovi prompt chiedono
un'inquadratura diversa. `forest-2` e
`forest-3` usano l'immagine di `forest-1` (vedi `web/illustrazioni/alias.txt`).

## Correzioni utili

- Troppo moderno o troppo liscio: «più pixel art anni '80: pixel più grandi, meno colori, contorni neri».
- Scritte comparse nell'immagine: «togli ogni scritta, anche decorativa».
- Casa diversa dalle altre: «è la stessa casa delle immagini allegate: stessi colori, stesse persiane, stesso comignolo».
- Il generatore rifiuta o si blocca per il limite giornaliero: si continua il giorno dopo, o
  con un altro generatore, ripartendo dal messaggio iniziale.
