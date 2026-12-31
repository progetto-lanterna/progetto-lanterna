# Il parser italiano: progetto

Questo documento descrive come far capire l'italiano ai giochi del Progetto
Lanterna, a partire da Zork I. È il riferimento per il lavoro della fase 4:
va aggiornato quando una scelta cambia.

## 1. Cosa deve capire

Il giocatore deve poter scrivere come scriverebbe a una persona, senza
imparare una sintassi speciale. Esempi che devono funzionare:

| Frase | Equivale a |
|-------|------------|
| `prendi la lanterna` / `prendere la lanterna` | TAKE LANTERN |
| `prendi l'ascia` / `prendi l' ascia` | TAKE AXE |
| `accendi la lanterna d'ottone` | TURN ON BRASS LANTERN |
| `metti la spada nella teca` | PUT SWORD IN CASE |
| `lega la corda alla ringhiera` | TIE ROPE TO RAILING |
| `uccidi il troll con la spada` | KILL TROLL WITH SWORD |
| `dai l'uovo al ladro` | GIVE EGG TO THIEF |
| `premi il bottone giallo` | PUSH YELLOW BUTTON |
| `prendila`, `aprilo`, `accenderla` | TAKE IT, OPEN IT, TURN ON IT |
| `prendi tutto tranne il sacco` | TAKE ALL BUT SACK |
| `prendi la spada e la lanterna` | TAKE SWORD AND LANTERN |
| `vai a nord`, `nord`, `n` | NORTH |
| `scendi`, `giù`, `giu`, `vai giù` | DOWN |
| `ESAMINA LA CASSETTA`, `esamina cassetta` | EXAMINE MAILBOX |
| `cos'è un grue?`, `che cos'è il grue`, `chi è il ladro` | EXAMINE GRUE / THIEF |

Le domande (`cos'è`, `cosa è`, `che cos'è`, `chi è`, `cosa sono` all'inizio
della frase) diventano ESAMINA in `normalizza.zil`; `?` e `!` si ignorano.
"Cose" senza apostrofo non vale: è anche il plurale di "cosa".

Il parlato si riduce a comandi in `normalizza.zil`, prima dei pronomi:
- `PAROLE-IN-PIU` (tutta la riga): toglie `vorrei`, `voglio`, `posso`, `devo`,
  `potrei` all'inizio di un comando, `per favore` e `per piacere`; `ed` e `ad`
  valgono `e` e `a`; `butta X` e `butta via X` sono LASCIA, se non si
  dice dove o a chi (THROW da solo il parser lo completa con «a te stesso», e
  ci si rompe il collo; `lancia X` è rimasto così, come nell'originale).
- `FRASI-FATTE` (inizio della riga): `dove sono`, `dov'è X`, `cosa c'è (in X)`,
  `cosa posso fare`, `dai un'occhiata (a X)`, `torna a nord`, `gira intorno a X`.

Regole generali:
- **Forme del verbo:** imperativo (`prendi`), infinito (`prendere`) e
  prima persona (`prendo`).
- **Gli articoli sono facoltativi.** `prendi lanterna` va bene come
  `prendi la lanterna`.
- **Gli accenti sono facoltativi.** `giu` e `giù`, `si` e `sì`.
- **Le preposizioni articolate** (nel, sulla, dagli, col...) valgono come
  la preposizione semplice.
- **L'ordine nome/aggettivo è libero:** `bottone giallo` e `giallo bottone`.
  Il parser di Zork non guarda l'ordine, quindi questo è già gratis.
- **Messaggi d'errore utili e in buon italiano:** "Non conosco la parola
  «trombone».", "Cosa vuoi prendere?", "Quale intendi, la lanterna d'ottone
  o la lanterna rotta?".

## 2. I vincoli della Z-machine

- **Lettura e divisione in parole.** L'interprete legge la riga (`READ`),
  la porta in minuscolo e la divide in parole. Dividono solo lo spazio e i
  separatori del dizionario, cioè `. , "`. L'apostrofo non divide:
  `l'ascia` arriva come una parola sola, sconosciuta.
- **Lunghezza delle parole.** In v5 il dizionario confronta i primi 9
  caratteri Z. Una lettera accentata (à è é ì ò ù) ne occupa 4, quindi
  `giù` vale 6 caratteri e `perché` ne vale 9. Basta poco per far
  diventare uguali due parole diverse.
- **Ritokenizzazione.** In v5 c'è l'istruzione `tokenise` (`LEX` in ZIL),
  che rifà la divisione in parole su un buffer modificato dal gioco.
  È questo che permette di normalizzare l'input prima di analizzarlo.

## 3. Architettura

Il parser originale di Zork (`gparser.zil`) resta il motore. È collaudato,
e riscriverlo da zero metterebbe a rischio la logica dei giochi.
Davanti gli mettiamo una fase di **normalizzazione**, e dentro gli cambiamo
vocabolario e messaggi.

```
READ  ->  NORMALIZZA  ->  LEX  ->  ENCLITICHE  ->  parser di Zork  ->  azione
          (buffer)        (v5)     (+ LEX)         (vocabolario it.)
```

**NORMALIZZA** lavora sul buffer di testo, carattere per carattere:
- lettere accentate -> lettera semplice (`à`->`a`, `è`/`é`->`e`, ...);
- dopo un apostrofo si aggiunge uno spazio: `l'ascia` -> `l' ascia`,
  `d'ottone` -> `d' ottone` (l'apostrofo tipografico `’` lo converte già
  l'interprete);
- trattino -> niente: `nord-est` -> `nordest`.

Tutte le parole del dizionario sono quindi **senza accenti**. Gli accenti
restano solo nei testi stampati. Così si evitano anche i problemi del limite
dei 9 caratteri.

**ENCLITICHE.** Dopo `LEX`, per ogni parola che non è nel dizionario si
controlla se finisce con un pronome attaccato: `-lo -la -li -le -ne`, e le
doppie come `-glielo` (da decidere se gestirle). Se togliendo il suffisso
resta un verbo noto, si riscrive il buffer come "verbo + esso" e si rifà
`LEX`.
- Per l'infinito bisogna rimettere la `e` finale: `accenderla` ->
  `accender` + `la` -> `accendere esso`.
- Lo stesso vale per i pronomi staccati: `lo/la/li/le` in fondo alla frase
  o davanti a una preposizione diventano `esso` (`prendi la` -> TAKE IT).
  Altrove sono articoli e il parser li ignora.

**Il resto del parser** non cambia struttura:
- articoli e "di" nelle frasi nominali diventano parole da ignorare (`BUZZ`);
- le preposizioni articolate diventano sinonimi di quelle semplici;
- i verbi si definiscono in `gsyntax.zil` con le loro forme;
- i messaggi passano per le routine di § 6.

## 4. Vocabolario

**Parole da ignorare (BUZZ):** il lo la i gli le l' un uno una un'.
L'apostrofo resta nella parola (`l'`, `un'`, `dell'`...): la normalizzazione
aggiunge solo uno spazio dopo, così `l'` non si confonde con la `l` inglese
(LOOK) e `all'` con ALL. E anche
`di` con le sue forme articolate (del dello della dell' d' dei degli delle),
dentro le frasi nominali: `lanterna di ottone`, `cassetta delle lettere`.
In ZIL il nome è l'ultima parola e quelle prima sono aggettivi, in italiano
il nome viene prima: la normalizzazione scambia le parole intorno a `di`
(`cassetta delle lettere` -> `lettere cassetta`), quindi `lettere` va
dichiarato come aggettivo della cassetta.

**Preposizioni** (ognuna è sinonimo della preposizione inglese che i
`SYNTAX` già usano):

| Senso | Forme |
|-------|-------|
| IN | in, nel, nello, nella, nell, nei, negli, nelle, dentro |
| ON | su, sul, sullo, sulla, sull, sui, sugli, sulle, sopra |
| TO | a, al, allo, alla, all, ai, agli, alle, verso |
| FROM | da, dal, dallo, dalla, dall, dai, dagli, dalle |
| WITH | con, col, coi, usando |
| UNDER | sotto |
| BEHIND | dietro |
| ACROSS | attraverso |
| AROUND | intorno, attorno |
| FOR | per |
| OUT | fuori |

**Direzioni:**

| Inglese | Italiano |
|---------|----------|
| north, n | nord, n |
| northeast, ne | nordest, ne |
| east, e | est, e |
| northwest, nw | nordovest, no |
| west, w | ovest, o |
| up, u | su, alto, sali |
| down, d | giu, basso, scendi |
| in / out | dentro, entra / fuori, esci |

**Parole con due ruoli** (vanno gestite apposta nel parser):
Le sistema `PRONOMI` in `normalizza.zil`, guardando la parola prima e
quella dopo:
- `e`: "est" all'inizio, dopo `vai` o dopo una virgola; altrove `AND`
  (`prendi la spada e la lanterna`, `nord e sud`).
- `o`: sempre "ovest" (la congiunzione "o" in un comando non serve).
- `a`, `verso`: spariscono prima di una direzione (`vai a nord`). Altrove
  `a` diventa TO, tranne dopo un verbo o una preposizione, dove resta
  l'articolo inglese (`take a lamp`).
- `su`: preposizione ON se dopo c'è un'altra parola (`metti la lampada su
  il tavolo`), altrimenti la direzione UP (`su`, `vai su`).
- `la/lo/le/li`: articolo o pronome (vedi ENCLITICHE).
- `i`: articolo dopo la prima parola, INVENTORY da sola.
- `no`: "nordovest" (la risposta alle domande sì/no si sistema con i
  messaggi, passo 5).
- `carica`: da sola ripristina una partita, con un oggetto è WIND (`carica
  il canarino`).

**Comandi di servizio:** salva, carica, ricomincia, fine/esci, punti,
annulla, ancora/r, ops, verboso, breve, superbreve, diagnosi, aspetta/z,
inventario/i, guarda/g, esamina/x. Riprendono la tabella del glossario.

**Durante la traduzione il vocabolario è bilingue.** Le parole inglesi
restano accanto a quelle italiane, così `test/zork1-soluzione.txt` continua a
funzionare e a verificare la logica mentre i testi cambiano. Restano anche
nella versione finale (§ 9).

## 5. Verbi e sintassi

Ogni `SYNTAX` di `gsyntax.zil` (267 in Zork I) si traduce mantenendo
l'azione (`V-TAKE`, `V-PUT`...). Esempi:

```
<SYNTAX PRENDI OBJECT (FIND TAKEBIT) (ON-GROUND IN-ROOM MANY) = V-TAKE PRE-TAKE>
<SYNONYM PRENDI PRENDERE PRENDO RACCOGLI RACCOGLIERE RACCOLGO AFFERRA AFFERRARE AFFERRO>

<SYNTAX METTI OBJECT (HELD MANY) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX METTI OBJECT (HELD MANY) ON OBJECT = V-PUT-ON PRE-PUT>
<SYNONYM METTI METTERE METTO INSERISCI INSERIRE INSERISCO POSA POSARE POSO>

<SYNTAX ACCENDI OBJECT (FIND LIGHTBIT) = V-LAMP-ON>
<SYNONYM ACCENDI ACCENDERE ACCENDO>
```

I verbi frasali inglesi spesso diventano un verbo solo:
`turn on` -> `accendi`, `turn off` -> `spegni`, `pick up` -> `prendi`.

Per le domande del parser ("Cosa vuoi prendere?") serve l'**infinito** del
verbo, mentre il parser inglese ristampa la parola scritta dal giocatore.
Aggiungiamo una tabella azione -> infinito (`V?TAKE` -> "prendere"), usata
nei messaggi.

## 6. Genere, numero e articoli

Ogni oggetto dichiara nel sorgente genere e numero, e se serve l'articolo:

```
<OBJECT LAMP
	(DESC "lanterna d'ottone")
	(FLAGS TAKEBIT LIGHTBIT FEMBIT)       ;"femminile"
	...>

<OBJECT SWORD (DESC "spada") (FLAGS ... FEMBIT) ...>
<OBJECT STAIRS (DESC "scale") (FLAGS ... FEMBIT PLURALBIT) ...>
<OBJECT ZORKMID (DESC "zorkmid") (ARTICOLO "lo") ...>   ;"eccezioni"
```

**Routine comuni:**
- `ART-DET obj`: il / lo / la / l' / i / gli / le. Lo calcola da genere,
  numero e lettera iniziale (vocale -> l'; s+consonante, z, gn, ps, x ->
  lo/gli), a meno che l'oggetto non abbia la proprietà `ARTICOLO`.
- `ART-IND obj`: un / uno / una / un'.
- `ART-PREP prep obj`: le preposizioni articolate per i messaggi
  ("nella teca", "dal ladro").
- `DESINENZA obj`: o / a / i / e, per gli aggettivi e i participi
  ("Pres**a**.", "è apert**o**").

**Nuovi segnaposto per `TELL`** (la macro sta in `gmacros.zil`; ci sono
anche `CA` = "Una", e `DEL AL DAL NEL SUL` per le preposizioni articolate):

```
<TELL "Hai preso " THE ,PRSO "." CR>        ; Hai preso la lanterna d'ottone.
<TELL CTHE ,PRSO " è apert" FIN ,PRSO "." CR> ; Il sacco è aperto.
<TELL "C'è " A ,OBJ " qui." CR>             ; C'è una spada qui.
```

Le 63 frasi `"The " D ...` di Zork I e simili passano a `CTHE`/`THE`.
È un lavoro meccanico ma da fare una per una, perché spesso cambia anche
il resto della frase.

## 7. Messaggi del parser

I messaggi del parser vanno tradotti con cura, perché il giocatore li legge
più spesso di tutti gli altri. Esempi:

| Inglese | Italiano |
|---------|----------|
| I don't know the word "X". | Non conosco la parola «X». |
| There seems to be a noun missing in that sentence! | Manca qualcosa: di quale oggetto parli? |
| There was no verb in that sentence! | Non c'è un verbo in questa frase. |
| What do you want to take? | Cosa vuoi prendere? |
| Which do you mean, the X or the Y? | Quale intendi, la X o il Y? |
| You can't see any X here! | Qui non vedi nessun X. (concordato) |
| I beg your pardon? | Prego? |
| You can't use multiple direct objects with "X". | Con «X» puoi indicare un solo oggetto. |

## 8. Dove sta il codice

I file G (`gparser`, `gsyntax`, `gverbs`, `gmain`, `gclock`, `gmacros`,
`gglobals`) sono già condivisi fra i tre Zork: Infocom usava `ZORK-NUMBER`
per le differenze. Il piano è:

1. [fatto] **Unificare i file G** in `giochi/comune/`, portando nella versione
   comune le modifiche v5 fatte su Zork I. Poi `zork1.zil`, `zork2.zil` e
   `zork3.zil` li includono da lì, e la soluzione di Zork I deve dare ancora
   lo stesso output.
2. **Parser italiano** in `giochi/comune/`:
   - `normalizza.zil`: normalizzazione ed enclitiche;
   - `vocabolario.zil`: articoli, preposizioni, direzioni, verbi (sinonimi
     dei verbi inglesi, più qualche `SYNTAX` nuova: `guarda X`, `sali`,
     `scendi`, `entra in X`...);
   - `italiano.zil`: articoli, desinenze, macro `TELL`.
   `gsyntax.zil` resta quello originale.
   La libreria resta riusabile per altri giochi della linea.

## 9. Domande aperte

1. ~~Prima persona~~ **Decisa: sì.** `prendo la lanterna` vale come
   `prendi la lanterna`; ogni verbo ha imperativo, infinito e prima persona.
2. ~~Comandi inglesi nella versione finale~~ **Decisa: restano sempre
   accettati**, in silenzio e senza un'opzione apposita. La modalità "Come
   nel 1980" riguarda gli aiuti dell'interfaccia, non la lingua.
3. **Pronomi doppi** (`daglielo`, `mettiglielo`): li gestiamo da subito o
   solo se servono?
4. **Cortesia e plurale** (`prendete`, `prenda`): probabilmente no.

## 10. Passi e verifiche

1. [fatto] Unificazione dei file G in `giochi/comune/`.
   Verifica: `test/verifica.sh zork1` (v5 e v3) uguale a prima; Zork II e
   III compilano ancora in v3.
2. [fatto] Normalizzazione + enclitiche (`giochi/comune/normalizza.zil`),
   con il comando `$analisi` che stampa come è stata capita la frase.
   Verifica: `python test/parser.py` con le frasi di `test/parser-it.txt`.
3. Vocabolario bilingue.
   a. [fatto] Preposizioni, articoli, direzioni, verbi
      (`giochi/comune/vocabolario.zil`). Verifica: soluzione inglese ok in
      v5 e v3, `python test/parser.py` 116/116.
   b. [fatto] Nomi e aggettivi italiani degli oggetti di Zork I, con la
      macro `ITA` (`gmacros.zil`): in v3 non aggiunge nulla, così la v3
      resta l'originale. Aggettivi anche dopo il nome (`pulsante giallo`).
      Verifica: `test/zork1-soluzione-it.txt` fa la stessa partita della
      soluzione inglese, con le stesse risposte (`test/verifica.sh`).
4. [fatto] Genere e articoli (`giochi/comune/italiano.zil`): `FEMBIT` e
   `PLURALBIT` (solo v5: in v3 i 32 flag sono già tutti usati), nomi
   italiani degli oggetti con `%<TRAD "italiano" "originale">`, token
   `THE CTHE A CA DEL AL DAL NEL SUL FIN` nella macro `TELL` di
   `gmacros.zil`. L'articolo si ricava dalle prime lettere del nome, letto
   con lo stream 3; `(ARTICOLO 8)` = nessun articolo (te stesso).
   Verifica: `$oggetti` elenca tutti gli oggetti con articoli e desinenze,
   confrontato con `test/attesi/zork1-oggetti.txt`.
5. [fatto] Messaggi del parser e dei verbi: `gparser`, `gmain`, `gverbs`,
   `gglobals` (`gclock` non ha testi). Ogni testo è `%<TRAD "it" "en">` o
   `%<TRAD '<TELL ...it...> '<TELL ...en...>>`; codice solo italiano con
   `%<ITA ...>` (in v3 non genera niente: le story v3 restano identiche byte
   per byte). Domande orfane con l'infinito («Cosa vuoi prendere?»),
   elenchi con «e», «C'è un'ascia qui.», partitivo per le sostanze
   (`MASSABIT`: «dell'acqua»), nome originale fra parentesi la prima volta e
   nell'inventario (`(ORIGINALE "Skeleton Key")`), sì/no con SI, S, YES, Y.
   Restano in inglese i testi di `1actions.zil` (punteggio, morte, stanze):
   passo 6. Quando si traduce `V-SCORE`, va aggiornato il controllo dei 350
   punti in `test/verifica.sh`.
6. [fatto, da rivedere giocando] Testi di stanze e oggetti (`1dungeon.zil`) e
   azioni (`1actions.zil`), seguendo `GLOSSARIO.md`. Nomi delle stanze in
   italiano (anche nella riga di stato: Punti, Mosse). Combattimenti: nelle
   tabelle v5 i segnaposto `F-TUO`/`F-CTUO` stampano «il tuo»/«la tua» secondo
   l'arma, `F-FIN` la desinenza. Stanza del frastuono: legge con
   `READ-INPUT` e capisce le parole italiane (ECO, vai, ovest...).
   La soluzione inglese non mostra più testo inglese.

Dopo ogni passo: compilare, giocare le soluzioni (inglese finché c'è, poi
italiana) e controllare che arrivino a 350 punti.
