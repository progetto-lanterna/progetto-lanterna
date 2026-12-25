# Brief per il generatore di immagini: Zork II (Gemini / Nano Banana)

Stesso metodo di Zork I (`grafica/BRIEF.md`), con tre differenze:
- **stile 16 bit, Amiga**: le immagini verranno ridotte da `pixelizza.py --gioco zork2` a
  320x180 con 64 colori scelti per ogni immagine (vedi `docs/GRAFICA.md`);
- i sorgenti vanno in **`grafica/sorgenti/zork2/<luogo>.png`**, le conversioni in
  `web/illustrazioni/zork2/`, gli alias in `web/illustrazioni/zork2/alias.txt`;
- i luoghi sono divisi **per zone**: conviene fare una zona per chat, così luce e
  materiali restano coerenti dentro la zona.

Ogni chat nuova (**non** quella di Zork I: le sue regole a 16 colori si scontrano con queste):
1. Incolla il **messaggio iniziale**. Se usi un Gem o un notebook con dei file, carica
   questo `BRIEF-ZORK2.md` al posto di `BRIEF.md`.
2. Allega come riferimento di stile due sorgenti di Zork I: `grafica/sorgenti/troll-room.png`
   (caverna alla luce della lanterna) e `grafica/sorgenti/path.png` (scena illuminata). Per la
   zona 1 allega anche `stone-barrow.png` (il tumulo visto da fuori, alla fine di Zork I).
3. Passa **un luogo alla volta**: incolla **solo il riquadro di codice** del luogo (comincia
   con «Genera un'immagine»), mai il titolo o la descrizione della zona, altrimenti Gemini
   risponde con del testo invece che con l'immagine.
4. Se un'immagine somiglia troppo alla precedente, scrivi: «No, è la stessa scena di prima.
   Genera un'immagine completamente nuova e diversa», e incolla di nuovo il prompt.
5. Salva l'immagine come `grafica/sorgenti/zork2/<luogo>.png`, oppure incollala a Claude
   dicendo il luogo: la salva, la converte e la confronta col testo del gioco.

Regole che valgono come per Zork I:
- **Niente oggetti che si possono prendere** (lanterna, spada, tesori, dolcetti...): se il
  giocatore li raccoglie, l'immagine li mostrerebbe ancora.
- **Niente personaggi**: né lo Stregone, né il drago, né la principessa, né Cerbero, né il
  serpente, né il robot. I luoghi si mostrano vuoti; i personaggi li racconta il testo.
- **Niente scritte leggibili**: cartelli e iscrizioni sì, ma con segni illeggibili.
- Nei prompt non vanno mai citati Zork, Infocom o le loro confezioni.

## Messaggio iniziale

```
Ti chiederò una serie di illustrazioni per i luoghi di un'avventura testuale fantasy, ambientata in un grande regno sotterraneo pieno di magia, in rovina.
Regole per tutte le immagini:
- Stile: illustrazione di un'avventura grafica per home computer a 16 bit (Amiga, fine anni '80), pixel art a bassa risoluzione (circa 320x180, pixel grandi e ben visibili), palette di circa 64 colori con sfumature morbide, contorni scuri netti, poco dithering, nessun anti-aliasing. Non un'illustrazione dipinta, non pixel art moderna e liscia.
- Formato orizzontale largo, 16:9. Lascia un po' di spazio sopra e sotto il soggetto principale, perché l'immagine verrà ritagliata.
- Nessun personaggio, nessuna creatura, nessuna scritta leggibile, nessun logo, nessuna cornice.
- Mostra solo il luogo, non oggetti sparsi che si potrebbero raccogliere.
- Atmosfera misteriosa e un po' fiabesca, con un filo di ironia; mai macabra.
- I luoghi sono quasi tutti sottoterra. Se indico «luogo buio», la scena è illuminata solo dalla luce calda di una lanterna tenuta da chi guarda, e i bordi sfumano nell'oscurità. Se indico «luogo illuminato», la luce viene dal luogo stesso (muschi luminosi, fuoco, magia) come descritto.
Se allego immagini, usale come riferimento per lo stile e la palette.
Rispondi a ogni mia richiesta con una sola immagine, senza testo. Ora non generare niente: rispondi solo «Pronto».
```

## Riepilogo

87 immagini chieste qui, 92 in tutto, per 86 luoghi (gli altri sono alias). Le cinque in più:
`glacier-room-sciolta`, `menhir-room-fluttua`, `riddle-room-aperta`, `pool-room-svuotata` e
`teller-east` (`teller-west` specchiata). Spunta `[x]` quando l'immagine è in
`grafica/sorgenti/zork2/`.

| Zona | Immagini |
|---|---|
| 1. Il tumulo e la grande caverna | 6 |
| 2. Il giardino sotterraneo | 4 |
| 3. La gola e il torrente | 6 |
| 4. Il drago e il ghiaccio | 8 |
| 5. La giostra e la cava | 8 |
| 6. Il pozzo e la sala da tè | 9 |
| 7. Il vulcano | 8 |
| 8. La Banca | 7 |
| 9. Lo Stregone e la cripta | 27 |
| 10. Le stanze della nebbia | 4 |

---

## Zona 1: il tumulo e la grande caverna

Una grande caverna di calcare, rischiarata da muschi fosforescenti sul soffitto (luce
fioca verde-azzurra): qui la lanterna non serve. La galleria buia è l'unico luogo scuro.

### [x] `inside-barrow`: Dentro il tumulo (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: inside-barrow. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

L'interno di un antico tumulo di pietra, lo stesso dell'immagine stone-barrow allegata ma visto da dentro: una camera bassa di grandi lastre di pietra sovrapposte, con il pavimento di terra. Alle spalle di chi guarda la porta è chiusa. Sul lato opposto la camera si apre in una galleria stretta, in fondo alla quale si intravede un debole bagliore verdastro. La luce entra appena dalle fessure fra le pietre. Pavimento vuoto: nessun oggetto.
```

### [x] `narrow-tunnel`: Galleria stretta (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: narrow-tunnel. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato. Scena completamente nuova: non usare più l'immagine del tumulo come riferimento, da qui siamo in una grande caverna naturale (niente lastre di pietra).

Chi guarda è allo sbocco di una galleria stretta, che si apre su un'enorme caverna. La caverna è rischiarata dalla luce fioca, verde-azzurra, di muschi fosforescenti attaccati all'altissimo soffitto. Una gola profonda serpeggia attraverso la caverna, con un piccolo torrente sul fondo; le pareti della gola sono ripide e friabili. Più avanti una passerella di legno attraversa la gola.
```

### [x] `foot-bridge`: Passerella (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: foot-bridge. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Inquadratura in prima persona: chi guarda è in piedi a metà di una passerella di legno, rozza ma robusta, sospesa sopra una gola profonda dentro una caverna enorme. In primo piano le assi che si allungano davanti verso l'altra sponda, con i corrimano di corda e pali ai lati. Fra le assi si vede il vuoto della gola e, molto in basso, il torrente. Stessa luce fioca verde-azzurra dei muschi fosforescenti, ma inquadratura chiaramente diversa da narrow-tunnel: niente sbocco di galleria intorno, siamo sospesi sopra la gola.
```

### [x] `great-cavern`: Grande caverna (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: great-cavern. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Il centro di una grande caverna scavata nel calcare, con stalattiti e stalagmiti di ogni dimensione dappertutto. La caverna brilla della luce fioca dei muschi fosforescenti sul soffitto e strane ombre si allungano fra le colonne di roccia. Uno stretto sentiero serpeggia fra le stalagmiti verso sinistra, un altro verso destra.
```

### [x] `shallow-ford`: Guado basso (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: shallow-ford. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Il margine di una grande caverna di calcare. Davanti a chi guarda un torrente poco profondo si attraversa a guado su sassi piatti; oltre il guado si apre una galleria buia, che un tempo è stata allargata e levigata dall'uomo: le pareti all'imbocco sono lisce e squadrate. Alle spalle stalagmiti e la luce fioca dei muschi luminosi.
```

### [x] `dark-tunnel`: Galleria buia (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: dark-tunnel. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una galleria liscia e regolare, scavata dall'uomo, ma polverosa e piena di ramoscelli e foglie secche portati dal vento. Più avanti i detriti si fanno più fitti e la galleria si divide in due: un ampio corridoio verso sinistra e uno più stretto verso destra. Alle spalle di chi guarda, lontana, una luce fioca.
```

---

## Zona 2: il giardino sotterraneo

Un giardino all'italiana dentro una caverna: siepi alte che nascondono le pareti, e una
luce da giornata nuvolosa che viene da una distesa di muschi luminosi sulla volta. Tutta
la zona ha la stessa luce.

### [x] `garden-north`: Giardino, lato nord (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: garden-north. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

L'estremità nord di un giardino all'italiana, dentro una caverna: alte siepi nascondono le pareti di roccia, e se non si guarda in alto sembra di essere all'aperto in una giornata nuvolosa. La luce bianca e diffusa viene da una grande distesa di muschi luminosi sulla volta della grotta, appena visibile in alto. Al centro, in mezzo a un'aiuola di rose, un piccolo gazebo aperto dipinto di bianco. Un sentiero curatissimo di ghiaia bianca va verso chi guarda. Sul fondo un varco nella siepe, quasi coperto dalla vegetazione.
```

### [x] `gazebo-room`: Gazebo (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: gazebo-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

L'interno di un piccolo gazebo di legno dipinto di bianco, con colonnine sottili e il tetto a cupola, in mezzo a un giardino all'italiana. Al centro un tavolino da tè rotondo, vuoto, con una tovaglia. Fra le colonnine si vedono siepi e rose, e la stessa luce bianca e diffusa del giardino. Fresco e riposante.
```

### [x] `formal-garden`: Giardino all'italiana (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: formal-garden. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

La parte centrale dello stesso giardino all'italiana sotterraneo. Un sentiero di piccoli sassi bianchi frantumati serpeggia fra cespugli e aiuole fiorite, chiuso fra alte siepi. Lontano, sul fondo, si intravede il gazebo bianco. Dall'altra parte si scorgono cespugli dalle forme bizzarre. In una siepe laterale c'è un piccolo varco. Stessa luce bianca e diffusa, dall'alto.
```

### [x] `topiary-room`: Siepi scolpite (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: topiary-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

L'estremità sud del giardino all'italiana sotterraneo: siepi potate a forma di creature fantastiche, disposte con precisione geometrica. Si riconoscono un drago, un unicorno, un grande serpente, un enorme cane deforme e alcune figure umane, tutte di foglie verdi, un po' spettinate perché non vengono potate da tempo. Sul lato sinistro il sentiero passa sotto un pergolato di rose ed entra in una galleria. Stessa luce del giardino.
```

---

## Zona 3: la gola e il torrente

Il fondo di una gola profonda, buio, con il torrente gelido. Lo stanzino e la stanza tetra
sono i due lati della stessa porta.

### [x] `stream-path`: Sentiero lungo il torrente (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: stream-path. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Un sentiero che corre sul bordo di una gola profonda, sottoterra; sul fondo della gola scorre un torrente. A destra un antico arco di pietra in rovina, soffocato da radici e vegetazione pallida. A sinistra una galleria che si restringe fino a diventare un cunicolo angusto.
```

### [x] `marble-hall`: Salone di marmo (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: marble-hall. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Un salone a volta di marmo pregiato, bianco e venato, sottoterra. In primo piano il salone finisce di colpo su un torrente: qui il pavimento di marmo è crepato e spezzato, come dopo un'alluvione o un crollo. Sul fondo il salone si apre su una grande stanza buia. Grandioso ma in rovina.
```

### [x] `deep-ford`: Guado profondo (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: deep-ford. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Chi guarda è in mezzo a un torrente gelido, con l'acqua alta fino alla vita, sul fondo di una gola profonda. Le pareti di roccia salgono a destra e a sinistra. Lungo una parete corre una piccola sporgenza. Davanti, sulla riva, l'ingresso di un salone di marmo ben costruito ma un po' in rovina.
```

### [x] `ravine-ledge`: Sporgenza nella gola (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: ravine-ledge. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una stretta sporgenza di roccia sulla parete di una gola profonda, poco sopra il torrente. La sporgenza prosegue verso sinistra lungo la parete. Più in alto, raggiungibile solo con un'arrampicata rischiosa, si vede un'altra sporgenza minuscola. Sotto, a pochi metri, l'acqua scura del torrente.
```

### [x] `tiny-room`: Stanzino (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: tiny-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Uno stanzino scavato nella parete di una gola, appena largo per una persona. Sul fondo una massiccia porta di legno con una finestrella sbarrata da grate di ferro; nello stipite una robusta serratura a catenaccio, con il buco della serratura coperto da un sottile coperchio di metallo. Da dietro la finestrella filtra una luce rossastra.
```

### [x] `dreary-room`: Stanza tetra (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: dreary-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una stanzetta tetra, illuminata in modo inquietante da un bagliore rosso che esce da una crepa in una parete. La luce rossa cade su un tavolo di legno polveroso al centro della stanza, vuoto. Su un lato una massiccia porta di legno con una finestrella sbarrata da grate di ferro e una robusta serratura a catenaccio. Ombre lunghe.
```

---

## Zona 4: il drago e il ghiaccio

Caverne annerite dal fuoco, odore di fuliggine; poi il freddo e la nebbia verso il
ghiacciaio. Il drago non si vede mai.

### [x] `ledge-tunnel`: Fine della sporgenza (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: ledge-tunnel. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Qui finisce una stretta sporgenza di roccia che arriva da destra lungo la parete di una gola. Nella parete si apre una galleria che entra nella roccia; dall'imbocco esce un filo di fumo e aria tiepida, e le rocce intorno sono leggermente annerite.
```

### [x] `dragon-room`: Stanza del drago (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: dragon-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una grande caverna piena di pietre spezzate, con le pareti annerite dal fuoco e graffi profondi sul pavimento, come di artigli enormi. Un sentiero lastricato attraversa la caverna e prosegue su un enorme ponte di pietra. Su un lato una galleria buia da cui esce del fumo; sull'altro una piccola crepa nella roccia. Nessuna creatura: la stanza è vuota, ma si capisce che qualcosa di molto grande vive qui.
```

### [x] `dragon-lair`: Tana del drago (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: dragon-lair. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La tana di un drago: una caverna dalle pareti di roccia segnate da fiammate, il pavimento coperto di cenere e di ossa vecchie, senza dettagli macabri. Sul fondo una porta di legno annerita dal fuoco. Nessun tesoro, nessuna creatura.
```

### [x] `fresco-room`: Stanza degli affreschi (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: fresco-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Un corridoio largo che attraversa una sala decorata con splendidi affreschi colorati: cavalieri che combattono draghi e salvano fanciulle. Proprio le figure degli eroi sono annerite e crepate da un calore intenso, così non si capisce chi siano. Il sentiero attraversa la sala da sinistra a destra.
```

### [x] `stone-bridge`: Ponte di pietra (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: stone-bridge. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Chi guarda è a metà di un ponte di pietra in rovina ma ancora imponente, sopra un baratro profondo; molto più in basso scorre l'acqua. Il ponte porta davanti a una galleria piena di nebbia bianca. Alle spalle si intuisce un grande spazio aperto.
```

### [x] `cool-room`: Stanza fresca (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cool-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una caverna fresca e umida, con l'aria nebbiosa. Un sentiero tortuoso arriva verso chi guarda e qui si divide: da una parte verso un ampio ponte di pietra, dall'altra verso una galleria stretta da cui escono freddo e nebbia. Toni freddi, azzurrini, gocce sulle pareti.
```

### [x] `glacier-room`: Stanza del ghiaccio (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: glacier-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una grande sala di lava antica, scura, con le pareti levigate dal movimento di un ghiacciaio. Su un lato un'enorme massa di ghiaccio azzurro chiude un passaggio. Sull'altro un ampio passaggio esce dalla sala. In alto, in cima a un ammasso di rocce crollate, si apre l'imbocco di un condotto lavico che sale. Contrasto fra la roccia nera e il ghiaccio azzurro.
```

### [x] `lava-room`: Stanza della lava (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: lava-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una piccola stanza le cui pareti sono formate da un'antica colata di lava solidificata, nera e lucida, con pieghe e bolle. Due uscite, una sul fondo e una di lato. Inquadratura diversa dalla glacier-room: stanza piccola e raccolta.
```

---

## Zona 5: la giostra e la cava

Il cuore del sotterraneo: la stanza circolare che gira, la cava del menhir, i corridoi
delle ragnatele.

### [x] `carousel-room`: Stanza della giostra (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: carousel-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una grande stanza perfettamente circolare, di pietra, con il soffitto altissimo che si perde nell'oscurità. Tutto intorno, a distanze uguali, si aprono otto passaggi ad arco identici. Un leggero effetto di vertigine: la stanza sembra quasi ruotare (qualche linea di movimento appena accennata sul pavimento).
```

### [x] `menhir-room`: Stanza del menhir (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: menhir-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una grande stanza che un tempo era una cava di calcare: grossi blocchi sparsi alla rinfusa, alcuni grezzi, altri lisci e squadrati. Da un lato si cavavano blocchi da costruzione, dall'altro si producevano menhir. Contro una parete è appoggiato un menhir enorme, alto almeno sei metri, che chiude un'apertura buia; sulla sua faccia è scolpito un grande simbolo decorativo e arzigogolato. Due passaggi escono dalla stanza.
```

### [x] `kennel`: Canile (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: kennel. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una stanza di pietra che sembra un vecchio canile per un cane gigantesco: una ciotola enorme rovesciata, una catena spezzata fissata al muro e ossa grandissime, che andrebbero bene per un dinosauro. Tutto è coperto da uno spesso strato di polvere: nessuno ci viene da tempo. Una sola uscita in un angolo.
```

### [x] `cobwebby-corridor`: Corridoio delle ragnatele (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cobwebby-corridor. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Un corridoio tortuoso di roccia pieno di ragnatele, che brillano alla luce della lanterna. Alcune sono rotte e la polvere sul pavimento è smossa, come se qualcuno fosse passato di recente. In alto, su un lato di una curva, una stretta crepa nella roccia. Nessun ragno visibile.
```

### [x] `room-8`: Stanza 8 (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: room-8. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una piccola camera scavata nella roccia, in fondo a un breve cunicolo. Sulla parete di fondo è inciso rozzamente, grande, il numero 8 (solo la cifra, nient'altro). La stanza è vuota.
```

### [x] `riddle-room`: Stanza dell'indovinello (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: riddle-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una stanza di pietra completamente spoglia. Sul fondo una grande porta di pietra chiusa, con sopra un'iscrizione incisa su più righe (segni illeggibili). In un angolo un'apertura nel pavimento con dei gradini che scendono.
```

### [x] `pearl-room`: Stanza della perla (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: pearl-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Un piccolo ripostiglio delle scope scavato nella roccia, con mensole vuote, qualche gancio alla parete e due uscite, una a destra e una a sinistra. Ironico e banale, in mezzo a tante sale grandiose. Nessuna scopa, nessun oggetto.
```

### [x] `lava-tube`: Condotto lavico (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: lava-tube. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

L'interno di uno stretto camino verticale di lava solidificata, visto da metà altezza: il condotto sale per una trentina di metri verso il buio e scende fino a una grande stanza molto più in basso. Su un lato si apre una grande crepa nella roccia. Pareti nere e lucide.
```

---

## Zona 6: il pozzo e la sala da tè

Una zona fiabesca, un po' «Alice»: il pozzo di mattoni, la sala da tè dei matti, la
stanza dei pali vista da piccolissimi, la pozza di acqua salata, poi i macchinari.

### [x] `well-bottom`: Stanza circolare (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: well-bottom. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Il fondo di un pozzo largo: una stanza circolare e umida con le pareti di mattoni e malta, che salgono nel buio senza che se ne veda la fine. Sulle pareti si intravedono delle incisioni. Da un lato un passaggio esce dalla stanza. Nessun secchio.
```

### [x] `well-top`: Cima del pozzo (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: well-top. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La cima dello stesso pozzo di mattoni, vista dal bordo: sotto, il pozzo scende nel buio. Sulle pareti del pozzo ci sono delle incisioni. Sul pavimento, all'ingresso di una stanza laterale, una piccola crepa che si scavalca facilmente. Nessun secchio.
```

### [x] `tea-room`: Sala da tè (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: tea-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una piccola stanza con un grande tavolo oblungo apparecchiato per il tè del pomeriggio in modo disordinato e un po' folle: teiere sbilenche, tazze spaiate, tovaglioli stropicciati, sedie diverse tra loro. Nessun dolce e nessun cibo. In un angolo, alla base del muro, un buchetto alto pochi centimetri. Due passaggi escono dalla stanza. Luce calda, atmosfera da fiaba strampalata.
```

### [x] `posts-room`: Stanza dei pali (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: posts-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una stanza enorme, vista da chi è diventato piccolissimo: al centro quattro pali di legno giganteschi, torniti, delimitano un'area rettangolare sotto quello che sembra un immenso tetto di legno (in realtà, senza dirlo, sono le gambe e il piano di un tavolo). Tutto ha dimensioni anormali. Sul fondo un passaggio; ai lati del pavimento si aprono grandi voragini.
```

### [x] `pool-room`: Stanza della pozza (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: pool-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una grande stanza di pietra con metà del pavimento più in basso, occupata da una pozza d'acqua. Da una grossa falla nel soffitto scende un filo continuo di acqua salata che cade nella pozza. Una sola uscita, alle spalle di chi guarda.
```

### [x] `magnet-room`: Stanza bassa (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: magnet-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una stanza circolare di metallo e pietra con il soffitto molto basso, quasi opprimente, illuminata da una luce fredda. Due uscite. Sulle pareti e sul pavimento qualche limatura di ferro disposta in strane linee curve, come attirata da una forza invisibile.
```

### [x] `machine-room`: Sala macchine (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: machine-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una grande stanza piena di macchinari pesanti di ogni tipo, ingranaggi, tubi e quadri elettrici antiquati, che ronzano. Su una parete tre grandi pulsanti in fila: uno rotondo, uno triangolare e uno quadrato. Sopra i pulsanti piccole targhette con segni incomprensibili e un grande cartello di pericolo con un simbolo di fulmine (nessuna parola leggibile). Odore di bruciato: qualche filo di fumo.
```

### [x] `cage-room`: Sgabuzzino sudicio (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cage-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Uno sgabuzzino sudicio accanto a una stanza più grande. Su una parete sono scolpite alcune righe di parole, illeggibili. Pavimento sporco, ragnatele, soffitto in ombra. Nessuna gabbia: è una trappola a sorpresa.
```

### [x] `in-cage`: Gabbia (illuminato)

```
Modifica l'ultima immagine (rispondi solo con l'immagine, senza testo). Stessa stanza, ma chi guarda è intrappolato dentro una solida gabbia d'acciaio caduta dal soffitto: in primo piano le grosse sbarre viste dall'interno, senza porta né serratura. Dal pavimento comincia a uscire un gas verdastro, basso e sottile.
```

---

## Zona 7: il vulcano

Dentro un vulcano spento: dal fondo si vede il cielo attraverso il cratere. Si sale con
una mongolfiera (non va mostrata, tranne la vista dalla cesta).

### [x] `volcano-bottom`: Fondo del vulcano (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: volcano-bottom. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Il fondo di un grande vulcano spento: un pavimento di lava antica e cenere, circondato da pareti altissime di roccia scura che salgono a cono. In alto, molto lontano, la luce del giorno entra dal cratere, un piccolo cerchio di cielo. Su un lato l'unica uscita. Nessuna mongolfiera.
```

### [x] `vair-1`: Dentro il vulcano, in mongolfiera (vale per `vair-1`…`vair-4`)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: vair-1. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Vista dall'interno della cesta di vimini di una mongolfiera che sale dentro un vulcano spento: in primo piano il bordo della cesta e qualche corda. Intorno le pareti scure del cono vulcanico, con alcune sporgenze di roccia a diverse altezze. In alto l'orlo del cratere e il cielo aperto, da cui scende la luce. Nessuna persona.
```

### [x] `ledge-1`: Sporgenza stretta (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: ledge-1. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una sporgenza di roccia dentro un vecchio vulcano spento, più o meno a metà altezza fra il fondo e l'orlo. Davanti a chi guarda si apre il vuoto del cono vulcanico: in basso il fondo, in alto il cerchio di cielo del cratere. Nella roccia della sporgenza è piantato un vecchio gancio di ferro. Alle spalle un'apertura nella parete. Nessuna mongolfiera.
```

### [x] `ledge-2`: Sporgenza larga (buio: lanterna)

```
Genera un'immagine completamente nuova (rispondi solo con l'immagine, senza testo). Luogo: ledge-2. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una sporgenza ampia, in alto nello stesso vulcano spento, vicina all'orlo del cratere. Di fronte una porticina bassa nella parete di roccia, unica uscita. A sinistra il bordo e uno strapiombo fino al fondo. Un piccolo gancio di ferro piantato nella roccia. Nessuna mongolfiera.
```

### [x] `library`: Biblioteca (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: library. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Quella che era una grande biblioteca reale, scavata nella roccia: alti scaffali di legno lavorato, tutti rosicchiati e ridotti a pezzi, schegge e trucioli sul pavimento. Nessun libro intero. Un'unica uscita. Malinconico e un po' comico.
```

### [x] `volcano-view`: Vista sul vulcano (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: volcano-view. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Da una sporgenza a metà di un grande vulcano spento, chi guarda vede tutto l'interno del cono: sotto il fondo, sopra l'orlo del cratere e il cielo, e sull'altro lato due sporgenze più piccole, una più in alto e una più in basso. Vista ampia e vertiginosa. Inquadratura diversa da ledge-1: qui domina il panorama del vulcano.
```

### [x] `safe-room`: Stanza polverosa (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: safe-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una vecchia stanza polverosa e spoglia, con una sola uscita. Incassata nella parete di fondo c'è una piccola cassaforte d'acciaio arrugginita, chiusa. La luce entra di sbieco dall'uscita e illumina la polvere sospesa nell'aria.
```

### [x] `safe-room-esplosa`: Stanza polverosa dopo l'esplosione (variante, illuminato)

```
Modifica l'immagine di safe-room: stessa stanza e stessa inquadratura, ma lo sportello della cassaforte è stato divelto da un'esplosione. Interno buio e vuoto, bordi piegati e anneriti. Nessun tesoro.
```


---

## Zona 8: la Banca

La banca più grande del regno sotterraneo, sfarzosa ma saccheggiata: marmo, ottone,
legni scuri, tutto rovinato.

### [x] `bank-entrance`: Ingresso della banca (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: bank-entrance. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

L'atrio sfarzoso di una grande banca antica, sotterranea: pavimento di marmo, colonne, ottoni. Quasi tutto il mobilio è stato devastato da saccheggiatori: banconi rovesciati, sedie rotte, carte sparse. Negli angoli di fondo due cartelli con frecce che indicano due passaggi (scritte illeggibili). L'uscita, sfarzosa ma di buon gusto, è alle spalle.
```

### [x] `teller-west`: Sportello (buio: lanterna; `teller-east` è la stessa specchiata)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: teller-west. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una stanzetta dietro lo sportello di una banca antica, usata dagli impiegati per andare a prendere le cassette di sicurezza dei clienti. Un vecchio bancone di legno scuro con la grata d'ottone, una porta aperta con un cartello sopra e un altro cartello su un'altra parete (scritte illeggibili). Polvere, cassetti vuoti.
```

### [x] `viewing-west`: Sala consultazione (buio: lanterna; vale anche per `viewing-east`)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: viewing-west. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una saletta privata di una banca antica, dove i clienti esaminavano il contenuto delle cassette di sicurezza: un tavolino, una sedia imbottita consunta, pareti rivestite di legno scuro. Su una parete un cartello incorniciato con un lungo testo (illeggibile). Un'uscita.
```

### [x] `depository`: Deposito di sicurezza (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: depository. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una grande stanza rettangolare: le pareti laterali sono piene di nicchie vuote, da cui le cassette di sicurezza sono state asportate. La parete di fondo non è un muro ma una cortina di luce scintillante, che illumina tutta la stanza. Al centro un grande cubo di pietra di circa tre metri di lato, con una scritta incisa su un lato (illeggibile). Aperture ai lati.
```

### [x] `small-room`: Stanzetta (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: small-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una stanzetta di pietra completamente spoglia e senza uscite visibili: quattro pareti lisce, pavimento e soffitto. Nient'altro. Un senso di trappola silenziosa.
```

### [x] `vault`: Caveau (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: vault. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Il caveau di una grande banca antica: una stanza blindata con pareti di acciaio rivettato e pietra, che non ha nessuna porta. Scaffali metallici vuoti. Freddo e opprimente. Nessun denaro, nessun oggetto.
```

### [x] `office`: Ufficio del presidente (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: office. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

L'ufficio del presidente di una grande banca antica, ampiamente vandalizzato: una grande scrivania di legno pregiato sfregiata, una poltrona di pelle sventrata, un ritratto strappato alla parete, cassetti rovesciati, carte sul tappeto. Un'unica uscita.
```

---

## Zona 9: lo Stregone e la cripta

La parte più profonda: la scalinata di marmo, le stanze dagli angoli strani, la cripta dei
re e il laboratorio dello Stregone, pieno di magia e cianfrusaglie.

### [x] `stairway-top`: Scalinata (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: stairway-top. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La cima di un'ampia scalinata di marmo bianco che scende nell'oscurità. Alle spalle di chi guarda, un passaggio nella roccia. Solenne e misterioso.
```

### [x] `diamond-1`: Stanze dagli angoli strani (buio: lanterna; vale per `diamond-1`…`diamond-9`, tranne `diamond-5`)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: diamond-1. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una piccola stanza con pareti di una sostanza vetrosa e scura, dagli angoli strani, a forma di rombo, che fanno perdere l'orientamento. Da ogni lato e da ogni angolo partono passaggi in tutte le direzioni. Al centro del pavimento una minuscola finestra a forma di diamante, debolmente luminosa. Un senso di labirinto geometrico.
```

### [x] `diamond-5`: Stanza centrale dagli angoli strani (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: diamond-5. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La stanza centrale dello stesso labirinto vetroso: stesse pareti e passaggi in tutte le direzioni, ma senza finestra nel pavimento. Una scalinata di marmo bianco sale verso l'alto. Il pavimento ai suoi piedi è chiuso.
```

### [x] `diamond-5-aperta`: Stanza centrale con il passaggio segreto (variante, buio: lanterna)

```
Modifica l'immagine di diamond-5: stessa stanza e stessa inquadratura, ma ai piedi della scalinata il pavimento si è abbassato e rivela un passaggio che scende nel buio assoluto.
```

### [x] `cerberus-room`: Stanza di Cerbero (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: cerberus-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

L'ingresso di un'enorme cripta reale: un grande arco di marmo scolpito, da cui sale una scalinata di marmo. Il pavimento davanti all'arco è segnato da graffi di grossi artigli. Nessuna creatura. Solenne e minaccioso.
```

### [x] `crypt-anteroom`: Anticamera della cripta (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: crypt-anteroom. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una grande anticamera vuota, di marmo. Sulle pareti bassorilievi di marmo raffigurano re dalla testa curiosamente piatta, nei loro giorni gloriosi e in un aldilà molto ottimista. Sul fondo un'enorme porta di marmo chiusa, con sopra una breve iscrizione (illeggibile). Un'uscita laterale.
```

### [x] `crypt-anteroom-aperta`: Anticamera con la porta aperta (variante, buio: lanterna)

```
Modifica l'immagine di crypt-anteroom: stessa stanza e stessa inquadratura, ma l'enorme porta di marmo è aperta verso l'interno e oltre la soglia si vede solo il buio.
```

### [x] `crypt-room`: Cripta (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: crypt-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La cripta dei re: una sala di marmo dove, invece di urne e sarcofagi, ci sono dodici teste di pietra piuttosto piatte, ognuna fissata in cima a un palo, in fila. Grottesco ma comico, non macabro. Su una parete una scritta scolpita (illeggibile). Sul fondo la porta di marmo aperta verso l'anticamera.
```

### [x] `crypt-room-segreta`: Cripta con la porta segreta (variante)

```
Modifica l'immagine di crypt-room: stessa stanza e stessa inquadratura, ma quasi al buio. Sulla parete di fondo un debole rettangolo di luce, come se filtrasse attorno a una porta, con al centro una lettera F che brilla debolmente.
```

### [x] `zork3`: Pianerottolo (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: zork3. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Un pianerottolo di pietra coperto di rune magiche disegnate con cura. Sopra le rune ondeggiano ampie linee di luce verde, di enorme potenza, come serpenti luminosi. Oltre il pianerottolo una scala scavata rozzamente nella roccia scende nel buio. Magico e solenne.
```

### [x] `guardian-room`: Stanza sorvegliata (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: guardian-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

Una stanza piena di ragnatele, dall'aria chiusa, ma con impronte fresche nella polvere del pavimento. Sul fondo una porta di legno macchiata e malconcia, ma molto robusta, rinforzata col ferro. Alle spalle esce un corridoio.
```

### [x] `guardian-room-aperta`: Stanza sorvegliata con la porta aperta (variante, buio: lanterna)

```
Modifica l'immagine di guardian-room: stessa stanza e stessa inquadratura, ma la porta è aperta e oltre la soglia c'è il buio. La testa di lucertola sulla porta dorme, con gli occhi chiusi.
```

### [x] `wizards-workshop`: Laboratorio dello Stregone, atrio (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: wizards-workshop. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

L'atrio del laboratorio di un mago: un piccolo vestibolo di pietra con una porta di legno aperta, sopra la quale sono dipinti simboli di stelle e lune. Da qui partono due corridoi bui; da uno esce un filo di fumo di incenso o di candela.
```

### [x] `workbench-room`: Stanza di lavoro dello Stregone (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: workbench-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

La stanza di lavoro di un mago. Alle pareti molti scaffali e rastrelliere pieni di vasetti e strumenti. A dominare la stanza un grande banco da lavoro di legno scuro e pesante rinforzato col ferro, macchiato, bruciacchiato e solcato da tagli profondi, come di artigli. Sul banco alambicchi, mortaio e pestello, coltellini, ritagli di pergamena, candele accese. Al centro del banco, in uno spazio sgombro, tre piccoli supporti disposti a triangolo: uno di rubino, uno di zaffiro, uno di diamante, vuoti. Luce calda di candela.
```

### [x] `trophy-room`: Sala dei trofei (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: trophy-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La sala dei trofei di un mago: su una parete un diploma incorniciato (scritta illeggibile), una rastrelliera di vecchie bacchette magiche, una raccolta di spade spuntate e scheggiate appesa al muro, piccole bottiglie con strane creature sotto spirito e, su un trespolo, un gufo impagliato. Ironico e polveroso.
```

### [x] `pentagram-room`: Stanza del pentacolo (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: pentagram-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Una stanza di pietra spoglia: sul pavimento è tracciato col gesso nero un grande pentacolo, e al centro c'è un cerchio nero. Una luce fioca e innaturale sembra venire dal pentacolo stesso. Un'uscita sul fondo.
```

### [x] `aquarium-room`: Stanza dell'acquario (illuminato; vale anche per `in-aquarium`)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: aquarium-room. Segui le regole del messaggio iniziale. Formato 16:9. Luogo illuminato.

Un corridoio buio che svolta, con una stanza buia da un lato. Metà della stanza è occupata da un enorme acquario di vetro, pieno di acqua torbida e verdastra, con il fondo di sabbia: dentro non si vede nessuna creatura, solo bolle e ombre. Da una parte una luce intermittente.
```

### [x] `aquarium-room-rotta`: Stanza dell'acquario in frantumi (variante, illuminato)

```
Modifica l'immagine di aquarium-room: stessa stanza e stessa inquadratura, ma la parete di vetro è in frantumi, l'acqua si è rovesciata sul pavimento con la sabbia e il serpente marino giace morto, raggomitolato. Sul fondo della vasca restano sabbia e vetri rotti.
```

### [x] `wizards-quarters`: Alloggi dello Stregone (buio: lanterna)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: wizards-quarters. Segui le regole del messaggio iniziale. Formato 16:9. Luogo buio.

La camera di un mago che cambia arredamento a ogni sguardo, vista a metà di una trasformazione: grotta, palme e amaca, cella da monaco, Luigi XIV, serraglio, cameretta anni '50, astronave, soffitto di nuvole. Di riserva: il gioco descrive uno di questi otto stili a caso (WIZQLAST), ognuno con la sua immagine qui sotto. Nessuna persona.
```

### [x] `wizards-quarters-1`: Alloggi dello Stregone, cella da monaco (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: cella da monaco.
```

### [x] `wizards-quarters-2`: Alloggi dello Stregone, serraglio da fiaba araba (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: serraglio da fiaba araba.
```

### [x] `wizards-quarters-3`: Alloggi dello Stregone, Luigi XIV (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: Luigi XIV.
```

### [x] `wizards-quarters-4`: Alloggi dello Stregone, palme, liane e amaca (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: palme, liane e amaca.
```

### [x] `wizards-quarters-5`: Alloggi dello Stregone, nuvole (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: nuvole.
```

### [x] `wizards-quarters-6`: Alloggi dello Stregone, plancia di astronave (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: plancia di astronave.
```

### [x] `wizards-quarters-7`: Alloggi dello Stregone, cameretta anni '50 con letti a castello (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: cameretta anni '50 con letti a castello.
```

### [x] `wizards-quarters-8`: Alloggi dello Stregone, grotta con pellicce e ossa (variante, buio: lanterna)

```
Stessa inquadratura delle altre versioni, con la stella a otto punte al centro della parete di fondo. Stile: grotta con pellicce e ossa.
```

---

## Zona 10: le stanze della nebbia

Dopo la morte si finisce dentro le sfere di cristallo, una per colore: rossa, blu, bianca
e nera, con la nebbia che verso ovest (a sinistra) prende il colore della sfera successiva.
Stessa inquadratura per tutte. Fuori si vede solo una stanza sfocata e indefinita, perché
il gioco descrive il posto dove si trova la sfera, che cambia. La nera si vede solo a fine
partita: chi ci entra torna subito nel tumulo, o la partita finisce.

### [x] `dead-palantir-1`: Stanza della nebbia rossa (illuminato)

```
Genera un'immagine (rispondi solo con l'immagine, senza testo). Luogo: dead-palantir-1. Formato 16:9.

L'interno di un'enorme sfera di cristallo, vista da dentro: nebbia rossa, che a sinistra diventa blu.
```

### [x] `dead-palantir-2`: Stanza della nebbia blu (illuminato)

```
Modifica l'immagine di dead-palantir-1 (rispondi solo con l'immagine, senza testo). Luogo: dead-palantir-2. Formato 16:9.

L'interno di un'enorme sfera di cristallo, vista da dentro: nebbia blu, che a sinistra diventa bianca.
```

### [x] `dead-palantir-3`: Stanza della nebbia bianca (illuminato)

```
Modifica l'immagine di dead-palantir-2 (rispondi solo con l'immagine, senza testo). Luogo: dead-palantir-3. Formato 16:9.

L'interno di un'enorme sfera di cristallo, vista da dentro: nebbia bianca, che a sinistra diventa nera.
```

### [x] `dead-palantir-4`: Stanza della nebbia nera (illuminato)

```
Modifica l'immagine di dead-palantir-3 (rispondi solo con l'immagine, senza testo). Luogo: dead-palantir-4. Formato 16:9.

L'interno di un'enorme sfera di cristallo, vista da dentro: pareti nere e nebbia nera, vuota, con pochi riflessi violacei.
```

---

## Alias (da scrivere in `web/illustrazioni/zork2/alias.txt` quando l'immagine c'è)

```
vair-2 vair-1
vair-3 vair-1
vair-4 vair-1
viewing-east viewing-west
diamond-2 diamond-1
diamond-3 diamond-1
diamond-4 diamond-1
diamond-6 diamond-1
diamond-7 diamond-1
diamond-8 diamond-1
diamond-9 diamond-1
in-aquarium aquarium-room
```

## Correzioni utili

- Troppo moderno o troppo liscio: «più pixel art 16 bit anni '80: pixel più grandi, contorni scuri, meno sfumature».
- Troppo «8 bit» o troppo poveri di colori: «più colori e sfumature morbide, come un gioco Amiga».
- Scritte comparse nell'immagine: «togli ogni scritta, anche decorativa».
- Creature o persone comparse: «togli ogni creatura: il luogo deve essere vuoto».
- Risponde con del testo invece dell'immagine: «Genera l'immagine adesso, senza testo.» Se insiste a dire che non può creare immagini, apri una chat nuova.
