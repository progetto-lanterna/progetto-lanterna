# Stato del progetto

Aggiornare questo file alla fine di ogni sessione di lavoro.

## 31/12/2026: il parser comune capisce il parlato

- `giochi/comune/normalizza.zil`, per tutti i giochi: «vorrei/voglio/posso/devo aprire...», «per favore», «ed», «ad»,
  «dove sono?», «dov'è X», «cosa c'è (nella cassetta)?», «cosa posso fare?», «dai un'occhiata alla casa», «butta (via) X»,
  «torna a nord», «gira intorno alla casa». Elenco in `docs/PARSER.md`, 34 coppie nuove in `test/parser-it.txt`.
- «torna indietro» risponde ancora «ho poca memoria»: il gioco non ricorda da dove sei venuto.
- `butta X` senza dire dove o a chi vuol dire `lascia X` (deciso da Cristian); `lancia X` e `getta X` restano come nell'originale: lo tiri addosso a te stesso e muori.
- Soluzioni di tutti e cinque i giochi identiche a prima. Numero di serie 261231 per Zork I, II, III e la Grotta, versioni archiviate in `web/versioni/`.
- «Prendi la lanterna e la spada» non funzionava in Zork II: «e» è anche EST, che lì è un aggettivo (parete est), e il parser scambiava le parole. Corretto in `normalizza.zil`; prova in `test/zork2/parser-it.txt`.
- Idea nata dalla segnalazione di un giocatore su Facebook.

## Zork I: parole mancanti nel canyon (31/12/2026)

- In «Vista sul canyon» il gioco ora conosce caverna, cascate, canyon, Fiume «Frigido», foresta e montagne, che descriveva
  soltanto. Oggetti nuovi solo in v5 (la v3 resta l'originale); numero di serie 261231, versione archiviata in `web/versioni/zork1/`.
- Sito, README e NOTICE dicono che anche il codice è scritto con l'aiuto dell'AI.

## Home ed Enciclopedia (31/12/2026)

- Home: «In più rispetto all'originale» aggiornato a quattro avventure complete e una in lavorazione.
- Enciclopedia: 44 voci, nuove Terry Nagy, PC IBM e «CGA, EGA, VGA e SVGA». Il confronto fra le schede grafiche si rifà con
  `py web/enciclopedia/modalita.py` (parte da un'illustrazione di Supernova, originale nel repo privato).

## 29/12/2026: l'Enciclopedia online

- **38 voci in `web/enciclopedia/`**, più indice e bibliografia. `genera.py` le scrive in `dist/` durante la build e le aggiunge
  alla sitemap. Per una voce nuova: testo in `voci*.py`, `CAT`, `TITOLI`, anteprima con `py grafica/social/enciclopedia.py`.
- SEO: titoli e descrizioni propri, anteprima social per ogni voce, dati strutturati (Article, briciole). Accorciate le
  descrizioni di home, Grotta, Zork II e III; tag social anche alla pagina privacy.
- Menu: nuova voce «Enciclopedia»; «Domande» diventa «FAQ» (l'indirizzo resta `domande.html`).
- L'Enciclopedia non entra nella cache offline dei giochi (`sw.js`): si legge in rete.
- Voci rilette da Cristian, pubblicata il 29/12. Quando si corregge una voce, aggiungere la data in `AGGIORNATE` (`genera.py`).
- **Prossimi passi**: guardare il menu da un telefono vero e che cosa dice il seo-monitor di sabato 2/1.

## 28/12/2026: la Grotta Colossale resta solo testo

- **Decisione di Cristian: niente immagini nel gioco.** La grotta la immagina chi gioca; il VT100, il testo lento e i bip le
  danno già la sua identità. La trilogia è illustrata, la Grotta no: è una scelta. Superate le «due epoche» del 27/12.
- Prove fatte, tutte in locale: stile Spectrum a 15 colori (resa troppo povera dopo Zork III) e illustrazioni ricche in
  bianco e nero, colorate dallo schermo (belle su VT100, Fosforo e Ambra; sullo ZX81 le immagini non funzionano).
- **Illustrazioni in pausa, non buttate**: `l-start-ricca.png` e `l-misthall-ricca.png` in `grafica/sorgenti/colossal/`
  (ancora da committare nel repository privato). Idea: usarle fuori dal gioco, nella pagina di presentazione o nei post.
- `grafica/social/post/`: aggiunte `trilogia-titolo.png` e `colossal-1-titolo.png`, copie delle anteprime del sito.
- **Prossimo passo**: Cristian rilegge i testi della Grotta giocando.
- Da controllare: su uno schermo stretto (500 px) il titolo a # sembrava tagliato a destra, visto solo nella copia di prova.

## 27/12/2026 (notte): La Grotta Colossale online, si passa alle illustrazioni

- **La Grotta Colossale è online**, voce del diario con data 28/12. Testi del diario: d'ora in poi li legge prima Cristian.
- **Decisione: due epoche.** Il gioco parte nel 1977 (com'è ora, VT100, solo testo); un pulsante ben visibile porta agli
  Anni '80, illustrati con pochi colori accesi e forme piatte, nello spirito dello Spectrum.
- Brief pronto: `grafica/BRIEF-COLOSSAL.md`, con 83 immagini per 162 luoghi (le prime 25 ne coprono 87), le varianti, il
  messaggio iniziale e i prompt della prova.
- **Prossimi passi**:
  1. Cristian genera la prova: `l-start`, `l-misthall`, `l-kinghall`, poi `l-kinghall-serpente` (originali in `grafica/sorgenti/colossal/`).
  2. Aggiungere a `web/grafica/pixelizza.py` lo stile Spectrum (15 colori; provare i due colori per quadretto 8x8) e
     mostrargli il confronto. Lo stile si fissa lì.
  3. Solo dopo: pulsante delle due epoche in `lanterna.js`, tema a colori, immagine che si disegna un pezzo alla volta, e il resto delle immagini.
- Da discutere: l'**Enciclopedia** del sito (giochi, autori, case editrici), vedi `docs/PIANO.md`.
- Da rileggere giocando: i testi del gioco (non ancora fatto da Cristian).

## 27/12/2026: annuncio della trilogia, anteprima della home, prossimo gioco

- **Post Facebook sulla trilogia completa** scritto da Cristian. Immagini in `grafica/social/post/zork3-1…5`: titolo,
  `zork-iv`, `nirvana`, `aq-view`, `flathead-ocean` (1280×720).
- **Anteprima social della home** coi tre titoli: `web/grafica/icone/home-anteprima.png`. Online. Le altre pagine
  tengono la lanterna, i giochi la loro.
- `grafica/social/post_zork2.py` ora fa i post di Zork II e III, le anteprime dei giochi e quella della home
  (`fondo()` e `piede()` in comune). Da Zork III tolta una stella mezza coperta dal titolo.
- **Licenze dei prossimi giochi ricontrollate alla fonte**: tabella in `docs/CANDIDATI.md`. Il più sicuro resta
  Colossal Cave (BSD).
- **Prova di Colossal Cave riuscita** (`giochi/colossal/`, solo locale, in inglese): 184 luoghi e 69 oggetti generati
  da `adventure.yaml` con `genera.py`, 877 regole di movimento, libreria comune usata senza modifiche. Story v5 di 82 KB.
  Confronto con l'originale in C (`test/colossal/confronta.sh`): ogni moto da ogni luogo, stati degli oggetti e
  «torna indietro», 122.836 righe identiche.
- **La Grotta Colossale** è il titolo italiano (deciso da Cristian). **Logica completa** in ZIL, ancora in inglese e con
  i comandi a due parole: liquidi, tesori, uccellino, drago, troll e ponte, orso, tappeto, nani, pirata, morte,
  suggerimenti, lanterna e batterie, chiusura della caverna, finale, punteggio. Story v5 di 103 KB.
  - Prove: 93 partite registrate dell'originale su 93 (`test/colossal/partite.py`; altre 14 saltate perché provano i
    file di salvataggio o le opzioni del programma in C). Partite a caso (`casuali.py`) uguali all'originale, tranne
    un errore di memoria del C che non abbiamo copiato.
  - Differenze volute, elencate in `giochi/colossal/README.md`: tra queste, salvare non costa 5 punti.
- **La Grotta Colossale, comandi in italiano** (`comandi.zil`, parole in `italiano.yaml`): frasi intere col parser
  comune, che resta senza modifiche; valgono ancora i comandi inglesi di una o due parole. Story v5 di 118 KB.
  - Prove: 93 partite su 93 coi comandi originali, 92 su 92 con gli stessi comandi in italiano, 900 a caso su 900,
    movimenti ancora identici, 136 coppie di frasi (`parser-it.txt`), 60.000 comandi italiani a caso senza blocchi
    (`frasi.py`, che ha trovato un crash su frasi come «vimini argento», corretto).
  - `test/parser.py` usa `test/<gioco>/parser-it.txt` se c'è. Zork I ancora 148 su 148.
  - Difetto minore: dopo «prendi tutto», «accendila» vale per l'ultimo oggetto preso, non per la lanterna.
- **La Grotta Colossale, testi tutti in italiano** (`testi.yaml`): luoghi, oggetti, messaggi, suggerimenti, morti, gradi,
  finale. Tono approvato da Cristian sul primo tratto. Termini in `docs/GLOSSARIO.md`. Story v5 di 120 KB.
  - `test/colossal/compila.sh` compila la versione italiana e quella coi testi originali (`build/colossal-en`), su cui si
    fanno i confronti. `genera.py` avvisa se un testo che serve è rimasto in inglese.
  - `lingue.py`: 107 partite giocate nelle due lingue, stessi punti e mosse, niente inglese; visti in gioco 666 testi su 695.
  - `soluzione-it.txt`: soluzione completa coi comandi in italiano, 430 punti su 430.
  - Prossimo passo: rilettura di Cristian giocando; poi mappa, suggerimenti, stile «Terminale», illustrazioni o disegni di
    caratteri, pagina nel sito.

- **La Grotta Colossale, pagina del sito** (online dal 28/12/2026): gioco in `/colossal/`, presentazione in
  `web/colossal.html`, scheda e riga Novità in home, crediti (Il progetto, `NOTICE.md`), licenza in `colossal/licenza.txt`.
  - Stile «Terminale» (`TERMINALE` in `lanterna.js`, `.terminale` in `stile.css`): VT100 (di partenza), Fosforo verde, Ambra e ZX81, con preferenze
    separate da quelle degli Zork; testo lento (240 caratteri al secondo, mai più di 3,5 secondi), si salta con un tasto e si spegne dal menu Tema.
  - Mappa (`web/mappe/colossal.txt`, 162 luoghi) e 34 suggerimenti (`web/aiuti/colossal.txt`), chiusi all'inizio.
  - Al buio il gioco mette in HERE l'oggetto BUIO (`DOVE-SEI`): la mappa resta all'ultimo luogo visto.
  - Suono: bip sintetizzati (`bip()` in `lanterna.js`), solo col testo lento e dopo il primo tasto (regola dei browser).
    Carattere VT323 ridotto in `web/vendor/vt323` (OFL). «Tutto maiuscolo» facoltativo; lo ZX81 lo è sempre e ha un
    carattere suo a quadretti 8x8, 32 per riga, disegnato in `web/grafica/carattere_zx81.py`. In home lo schermo è il VT100
    (`colossal-home.webp`).
  - Grafica: titolo `#` in `genera.py`, titolo dorato in `copertine.py`, icone in `icone.py`, anteprima social in
    `grafica/social/post_zork2.py`; le due
    schermate `web/grafica/colossal-*.webp` sono fatte a mano dal gioco.
  - Corretto `test/colossal/lingue.py`: le partite in parallelo si scambiavano il salvataggio.
  - Versione pubblicata in `web/versioni/colossal/`: se cambia un testo, prima di pubblicare rifare `python web/versioni.py archivia`.

## 26/12/2026: illustrazioni di Zork III iniziate, feed e licenza delle immagini

- **Illustrazioni di Zork III: 60 su 60** più le varianti (`varianti.txt`), tutte le zone complete (Scala Infinita, Incrocio, Cunicolo
  sinistro, Stanza nebbiosa, Strettoia, Grotta di cristallo, Passaggio umido, Vicolo cieco) più le cinque della Terra delle Ombre e le sei della scogliera, le sei del lago, le cinque dell'acquedotto; zona 6: `wide-hall`, `museum-ante`, `museum-entrance`. Lista,
  regole e prompt in `grafica/BRIEF-ZORK3.md`. Fatta la variante `museum-entrance-chiusa`. Fatta `jewel-room`. Fatta `tech-museum`. Fatte `cp-ante` con la variante bloccata, `cp` e `cp-out` con la variante aperta. Fatta `old-museum-entrance`. Fatta `old-jewel-room`. Fatta `old-tech-museum`: **Museo Reale completo** (niente immagine per `dark-1/2`: lì è sempre buio). Prima di pubblicare si va avanti con le immagini. Zona 7: fatta `mstairs` con la variante `mstairs-aperta`. Fatta `mr-ante`. Fatta `mreye`. Fatta `mra`. Con lo specchio a nord: `mra-specchio` e `mreye-specchio` (questa montata da noi). Fatta `mrg`; `mrc` montata da noi (i Guardiani in lontananza su `mra`). Fatta `mrd`. Fatta `mraw` (ribaltata da noi in `mrae`). Fatta `in-mirror`: **zona 7 completa**. Zona 8, il Sotterraneo: fatta `front-door`. Fatta `behind-door`. Fatta `south-corridor`. Con la porta di bronzo: `south-corridor-bronzo`. Fatta `east-corridor` (ribaltata da noi in `west-corridor`). Fatta `north-corridor`. Fatta `parapet`. Fatte `nirvana`, `good-cell`, `cell` e `prison-cell` (che serve anche a `cell` con la porta chiusa). Fatte anche le varianti `good-cell-aperta` e `north-corridor-aperta` (vano montato da noi sull'originale). Fatti `zork-iv` e le riconversioni da Zork I e II per le vedute del tavolo: **le illustrazioni di Zork III sono finite**. Prompt
  nel brief.
- **Stile VGA a 256 colori** (`pixelizza.py --tutto --gioco zork3`). I posti che il median cut lascia
  vuoti nella palette vanno ai colori resi peggio: prima i riflessi colorati diventavano grigi.
  Vale solo per la VGA: le immagini di controllo di Zork I e II restano identiche.
- **Già online, su `main`** (questo ramo non le contiene ancora, vanno unite prima di pubblicare
  Zork III): voce del diario del 26/12, feed Atom (`web/feed.py`), licenza CC BY-NC-ND delle immagini
  con metadati (`web/marchia.py`), blocco dei bot AI in `robots.txt`.
- **Originali delle immagini**: ora in un repository privato, clonato in `grafica/sorgenti/`. Mai nel
  pubblico; la cronologia pubblica è stata riscritta, quindi non unire rami con quella vecchia.
- **Salvataggi delle versioni vecchie** (26/12): ogni gioco pubblicato si conserva in `web/versioni/<gioco>/`
  (`<id>.z5` e `<id>.nomi`, script `web/versioni.py`). Se un testo cambia, chi ha un salvataggio lo riprende
  con la versione di prima (`cambiaVersione` in `lanterna.js`); RICOMINCIA passa a quella nuova.
  **Prima di ogni pubblicazione che cambia un gioco, e per l'uscita di Zork III**: build,
  `python web/versioni.py archivia`, commit di `web/versioni/`. GitHub si ferma se manca.
  Idea di Cristian per dopo: salvataggi «per nome» (luogo, oggetti, variabili), che passano da una versione
  all'altra. Fattibile: vedi `docs/PIANO.md`.
- **Zork III è online dal 26/12/2026**, con tutte le illustrazioni (nel diario la data è 27/12, scelta di Cristian).
  - *Fatto*: test dei tre giochi (v3 e v5) a posto; soluzione completa rigiocata nel sito, con immagini,
    varianti e alias giusti (non visti in gioco: `aq-view`, `shadow-2`, `mid-museum-entrance`); testi di
    `zork3.html`, `domande.html` e diario aggiornati a immagini complete. Rifatto tutto a immagini finite:
    sei soluzioni ok, partita completa col motore del sito, nessun luogo illuminato senza immagine.
  - *Corretto `web/sw.js`*: nell'elenco di ogni gioco la sua pagina c'era due volte e `cache.addAll`
    falliva, quindi i service worker di `/zork1/` e `/zork2/` non si sono mai installati (difetto già
    online) e ogni versione lasciava una cache vuota. Ora si attivano e le vecchie si cancellano. **Online dal 26/12.**
  - *Da fare*: rilettura di Cristian giocando; prova sull'iPhone (mappa, cursori, tastiera); risposta alla issue #1.
- **Sito, usciti con Zork III**:
  - *Home*: un'illustrazione in cima a ogni scheda (`.veduta` in `sito.css`), testi accorciati a un
    paragrafo, tolto «Disponibile» (la storia intera è nelle pagine dei giochi).
  - *Clic sull'illustrazione* nel gioco: a tutta finestra (`ingrandisci()` in `lanterna.js`); clic o un
    tasto per chiudere, le lettere finiscono già nella riga di comando. Una lente
    nell'angolo dice che si può. Risponde a una critica: issue #1.
  - *Home, «In più rispetto all'originale»*: aggiunti illustrazioni, suggerimenti e mappa cliccabile.
  - *Menu Grafica* (era un interruttore): accanto al testo (predefinita), grandi sopra il testo,
    nascoste. Classe `vista-sopra` su `<html>`, chiave `lanterna:vista`; solo sopra gli 800px.
    Scegliendola la mappa si chiude (si può riaprire) e torna con la vista normale. È la
    prova per la issue #1: ok di Cristian, che lascia «Accanto al testo» come predefinita.
  - *Galleria* nelle pagine dei giochi: sei luoghi per gioco, senza soluzioni; clic per ingrandire,
    frecce per scorrere (`web/galleria.js`, `.galleria` in `sito.css`).
  - *«Continua»* in home e nelle pagine dei giochi se c'è un salvataggio (`web/continua.js`, chiave
    `lanterna:ultimo`): apre `/zorkN/#continua`, e `lanterna.js` scrive CARICA da solo.
  - *Illustrazioni sul telefono* (fino a 800px): nel testo, sotto il nome del luogo, la prima volta e
    con GUARDA (`illustraTesto()`, `.ill-testo`). Menu Grafica: «Nel testo» o «Nascoste». Con la
    tastiera aperta (classe `tastiera`) sparisce il piè di pagina. Da provare su un telefono vero.
  - *Menu del sito sul telefono* (fino a 640px): barra a schede su una riga, con i nomi corti
    («Progetto», «Guida»). Ok di Cristian.
  - *Temi Ambra e Fosforo* rifatti come monitor a fosfori (alone, righe del tubo, barra piena, cursore a
    blocco). Ambra: ok di Cristian. Fosforo: stessa base, verde più freddo e alone più largo; ok anche questo.
  - *Cursori d'epoca* disegnati da noi (`cursore()` in `lanterna.js`, `#cursore` in `stile.css`), uguali in
    tutti i browser: prima dove `caret-shape` manca restava una barretta. Da provare su iPhone.
  - *Da pensare, dopo Zork III*: crescita del sito (pagina «Giochi», schede su autori e case) e
    prossima avventura: Colossal Cave Adventure, in stile «Terminale» (tappe in `docs/PIANO.md`).
    Avventura nel Castello solo col permesso degli autori (`docs/CANDIDATI.md`).
- **Rimandati**: nuovo layout del sito e parte mobile (insieme, per ultimi), blog.

## 25/12/2026 (sera): inizia Zork III (ramo `zork3`, solo locale)

- **Zork III compila in v3 e in v5.** Aggiunti a `zork3.zil` vocabolario, normalizzatore e
  libreria italiana; in v5 corretti i `GETB` sulle uscite e le parole troncate a 6 lettere.
  La v3 è identica byte per byte prima e dopo le correzioni v5 (87840 byte).
- **Soluzione completa inglese**: `test/zork3-soluzione.txt`, 7 punti su 7, 247 mosse. Va su
  v3, v5 e sull'originale (`riferimento/zork3.z3`). `verifica.sh`, README e workflow estesi.
- **Zork III è tradotto per intero** (oggetti, luoghi e testi): la v3
  resta identica. La soluzione arriva alla Tesoreria con 7 su 7 in 247 mosse, e
  `test/zork3-soluzione-it.txt` dà le stesse risposte dell'inglese. Glossario aggiornato.
- **Parser**: in `normalizza.zil`, solo per Zork III (Zork I e II restano identici byte per
  byte), «spingi la macchina sud» tiene la direzione e «su 776» funziona. In fondo a
  `3actions.zil`: gira/imposta la manopola su N, di' al Signore «...», togli il cappuccio.
- `verifica.sh` per zork3 controlla anche l'arrivo alla Tesoreria: i 7 punti si prendono
  pure senza finire il gioco.
- **Introduzione**: dopo il sogno `ATTENDI-TASTO` (solo v5) aspetta un tasto, pulisce lo schermo e
  poi escono titolo e resto. Con `--script` il terminale risponde Invio da solo. Nel sito i testi
  più lunghi dello schermo si fermano sulla prima riga nuova (`scorri()` in `lanterna.js`), e la
  fascia del titolo si stringe se manca spazio.
- **Mappa nuova, per tutti e tre i giochi** (i giochi non cambiano, `web/mappa.js` + `web/lanterna.js`):
  - *Stile «pietra»*: lastre in rilievo, corridoi larghi, scalette per i passaggi irregolari, lanterna
    su «sei qui» (spenta al buio). Zone a retino con nome, che compaiono entrandoci: righe
    `@ retino Nome: LUOGHI` in `web/mappe/zork3.txt`.
  - *Clicca e vai* (`CAMMINO`): cammina un comando alla volta, per passaggi già percorsi in
    quel verso; se non bastano prova il ritorno nella direzione opposta («ritorno mai provato»,
    tratteggiato), e si ricorda se non va. Non entra mai nei luoghi delle righe `! LUOGHI` in
    `web/mappe/zork3.txt` (il lago fa perdere tutto). Si ferma se il passaggio è chiuso, se finisce altrove, al buio, se il gioco scrive una
    riga mai vista in quel luogo, o a un tasto. Parte solo dal prompt normale (a una domanda «s»
    varrebbe «sì»). Sul touch: tocco, poi «Vai».
  - *Oggetti visti* (`OGGETTI`): un rombo per oggetto, i nomi nella riga sotto la mappa. È l'ultimo
    posto in cui si sono visti, non dove sono davvero. Usa la nuova `lt_object_relative`.
  - Vale per tutti i giochi: una morte non viene più segnata come passaggio.
  - Col mouse su un rombo (o toccandolo) si legge il nome di quell'oggetto.
  - Estesa a Zork I e II il 25/12: zone e righe `! LUOGHI` in `web/mappe/zork1.txt` e `zork2.txt`
    (non entra da solo in gas, torrente, fiume, acquario, pianerottolo finale). Un gioco nuovo va
    aggiunto a `CAMMINO` e `OGGETTI`. Provate circa 550 camminate a caso nei tre giochi, senza morti.
  - Salvataggi fatti con la versione online: si riprendono con la loro mappa; gli oggetti compaiono
    ripassando nei luoghi, e la prima volta il testo di un luogo non conta come «nuovo».
  - Da fare: zoom e trascinamento; prova su un telefono vero; etichette «attraversa» sovrapposte
    nella Banca di Zork II (c'erano già).
- **Titolo**: `TITOLO-ZORK` in `3actions.zil` (solo v5), stampato dopo il sogno iniziale e
  subito prima di «ZORK III: …», perché il sito prende da lì il sottotitolo. Titolo in pixel
  art per tutti i temi (`genera.py`, `web/grafica/zork3*`, misure in `stile.css`).
- **Mappa** (`web/mappe/zork3.txt`): tutti gli 89 luoghi, Incrocio al centro, stile «ombra»
  come Zork II. Il museo del passato sta in due blocchi a parte a est.
- **Suggerimenti** (`web/aiuti/zork3.txt`): 35 domande. Provati in gioco anche marinaio e
  fiala, FROTZ OZMOO e cella sbagliata.
- **Sito**: `web/zork3.html`, scheda «Disponibile» e riga Novità in home, Domande, link da
  Zork II, sitemap, README, icona (`icone.py`), anteprima social (`post_zork2.py`);
  `costruisci.sh` conosce zork3 (serie 261225, da aggiornare se il gioco cambia dopo la
  pubblicazione). Provato in locale; i file di Zork I e II sono identici a quelli online.
- **Piantina del Puzzle Reale**: in v5 `FIXED-FONT-ON/OFF` usano HLIGHT 8, che il sito
  mostra a larghezza fissa. Allineata anche su telefono.
- **Prossimo passo**: rilettura di Cristian in locale, poi diario, date della sitemap e
  pubblicazione (merge in `main`), solo su sua richiesta. Dopo, le illustrazioni.

## 25/12/2026: illustrazioni di Zork II finite

- **Illustrazioni di Zork II: complete, 92 immagini.** Tutti gli 86 luoghi ne hanno una;
  18 immagini sono varianti che compaiono quando cambia la storia (`varianti.txt`).
- Scheda di Zork II, diario («Il regalo: Zork II, tutto illustrato»), README e sitemap aggiornati.
- **Anteprime social (Open Graph) per gioco**: `web/grafica/icone/<gioco>-anteprima.png`, da
  `grafica/social/post_zork2.py`; usate da `zorkN.html` e `/zorkN/`. Le altre pagine tengono il
  logo. Per Zork III: aggiungerlo a `GIOCHI` nello script.
- **Immagine promozionale per i social (Zork II)**: `wizards-quarters-5`, la stanza di nuvole
  (`grafica/sorgenti/zork2/wizards-quarters-5.png`, piena risoluzione). Scelta da Cristian.
- **Immagini che cambiano**: `web/illustrazioni/zork2/varianti.txt` («luogo VARIABILE
  immagine»); `posizioni.py` le mette nel JSON e `lanterna.js` le usa quando la globale del
  gioco è vera. Vale anche «OGGETTO:ATTRIBUTO» (`lt_object_attr`), per le porte aperte. E «VARIABILE=numero», con più righe per lo stesso luogo (vale la prima vera): serve per gli otto stili di `wizards-quarters` (WIZQLAST=1…8); le righe si aggiungono man mano che arrivano le immagini. La prima: `glacier-room-sciolta`, quando il drago scioglie il ghiaccio.
- **Indovinello di Zork II**: accetta la risposta anche senza virgolette (`rispondi pozzo`,
  `rispondi è un pozzo`, `di' pozzo`); clausola in `gparser.zil`, solo Zork II e solo v5.
- **Numero di serie fisso** in `web/costruisci.sh` (`SERIE`): prima era la data della
  build, e ogni pubblicazione in un giorno nuovo annullava i salvataggi. Ora si perdono solo
  quando il gioco cambia davvero; in quel caso aggiornare `SERIE` di quel gioco.
- **Il sito le legge**: `costruisci.sh` copia `web/illustrazioni/<gioco>/`; `posizioni.py`
  scrive nel JSON il nome con la sottocartella (`zork2/foot-bridge`) e legge gli alias da lì.
  `lanterna.js` non è cambiato. Pubblicato il 25/12;
  i luoghi senza immagine non mostrano il riquadro.
- **Prompt**: prima di darli vanno controllati con la bussola del gioco. Nel brief destra e
  sinistra erano invertite in `topiary-room` e `stream-path`; quelli usati davvero erano
  corretti in chat, nel brief è rimasto il testo vecchio.
- Luoghi bui con i bordi già scuri nel sorgente: `lanterna=0.4` in `parametri.txt`.
- **Mappa, segnalazione di un giocatore** (nel labirinto «est» non riporta indietro): il gioco è
  giusto, le uscite dei 110 luoghi di Zork I sono identiche all'originale. Era la mappa a
  ingannare. Ora (`web/mappa.js`, vale per tutti e due i giochi): freccia sulla linea
  continua finché si è percorso un verso solo; fra riquadri vicini le etichette dei due versi
  sono separate e con la freccina («O←», «N→»), prima si coprivano; i rimandi ai luoghi
  lontani escono dal lato della direzione presa. Spostati GRATING-ROOM, SMALL-CAVE e
  TOPIARY-ROOM; gli altri disallineamenti sono quasi tutti contraddizioni del gioco.
  Spiegazione aggiunta in `come-si-gioca.html`.

## 19/12/2026: ritocchi al sito, nuova grafica Facebook, post su Zork II

- **Mappa di Zork II**: l'ombra dei riquadri è sempre `--tenue`, anche sul luogo
  attuale (prima era `--testo`, che nei temi con `--barra` == `--testo`, cioè MS-DOS,
  Carta, Amiga e Spectrum, la fondeva con il riquadro). Bordi `crispEdges`.
- **Link fra le schede** (proposta P3 del SEO Monitor): «Zork I» linkato in
  `zork2.html`; in `zork1.html` la riga «Il seguito: Zork II…». Le schede sono
  scritte a mano, non le genera `costruisci.sh`: per Zork III il link va aggiunto a mano.
- **Home**: sotto «Gioca a Zork I» la riga «Novità: Zork II, Lo Stregone di Frobozz →»
  (classe `.novita` in `sito.css`). Decisione: un solo pulsante principale, Zork I;
  la riga Novità si aggiorna quando esce Zork III.
- **Facebook**: profilo e copertina nuovi, fatti da Cristian con Nano Banana
  (`grafica/social/profilo.png`, stemma blu notte e oro con «> accendi lanterna»;
  `copertina-facebook.jpg`, 2688x1512, su Facebook riposizionata a mano perché
  tagliava il titolo). La copertina vecchia è `copertina-illustrazioni.png`,
  rigenerata da `copertina.py`.
- **Post di presentazione di Zork II**: immagine `grafica/social/post/zork2-1-titolo.png`
  da `post_zork2.py` (titolo scolpito, sottotitolo nel font 5x7, cielo e cornice
  come lo stemma).
- **Diario**: voce del 19/12 (nuova faccia su Facebook, ritocchi). Sitemap aggiornata.
- **Illustrazioni in stile Amiga (16 bit)**: dopo un confronto EGA / Amiga 32 / Amiga 64
  su sei luoghi, decisione di Cristian: **Zork I a 32 colori, Zork II a 64**. In
  `pixelizza.py` le palette adattive `amiga` e `amiga64` (median cut, colori arrotondati
  ai 4096 dell'Amiga) e `--tutto --gioco zork1|zork2 [--solo ...]`. Zork I riconvertito
  tutto (77 immagini a colori; mono e `_buio` invariati); colore da circa 0,8 a 1,7 MB.
  In `parametri.txt` le correzioni `colore.saturazione/contrasto` (tarate sull'EGA) non
  valgono più con l'Amiga; nuove `amiga.saturazione` per l'arcobaleno (aragain-falls,
  end-of-rainbow). Dettagli in `docs/GRAFICA.md`. Voce del Diario «Zork I passa ai 16 bit».
- **Palette adattiva corretta**: arrotondando ai 4096 colori i toni vicini si fondevano (Zork I
  usava circa 20 colori invece di 32). Ora `palette_adattiva` chiede più colori finché arriva
  al numero previsto; Zork I riconvertito di nuovo (71 immagini cambiate, colore 1,9 MB).
- **Illustrazioni di Zork II, avviate**: prompt in `grafica/BRIEF-ZORK2.md` (68 immagini per 86
  luoghi, 10 zone, alias in fondo). Ogni prompt comincia con «Genera un'immagine...»; va usata
  una chat nuova di Gemini (non quella di Zork I) e incollato solo il riquadro del luogo.
  Gemini tende a rifare l'immagine precedente quando due luoghi si somigliano: chiedere
  un'inquadratura diversa (es. `foot-bridge` in prima persona sulle assi). Fatte 5 su 68
  (zona 1: `inside-barrow`, `narrow-tunnel`, `foot-bridge`, `great-cavern`, `shallow-ford`),
  sorgenti in `grafica/sorgenti/zork2/`, conversioni a 64 colori in `web/illustrazioni/zork2/`,
  correzioni in `grafica/sorgenti/zork2/parametri.txt`. **Non ancora sul sito**: `costruisci.sh`
  copia solo `web/illustrazioni/*.webp` e `lanterna.js` non conosce la sottocartella.
- **Prossimo**: `dark-tunnel` (ultima della zona 1), poi le altre zone; adattare `costruisci.sh`,
  `lanterna.js` e `posizioni.py` alla sottocartella `web/illustrazioni/zork2/`.

## 16/12/2026: Zork II pubblicato (mappa, suggerimenti, «apri con la chiave», sito)

- **Mappa** (`web/mappe/zork2.txt`): tutti gli 86 luoghi in un blocco solo, nomi
  italiani nei commenti. A mano:
  - vulcano: Stanza della lava a ovest del ghiaccio, Fondo del vulcano sotto; la
    colonna della mongolfiera (VAIR-1..4) a ovest del fondo, le sporgenze a ovest
    della colonna con Biblioteca e Stanza polverosa a sud; Condotto lavico,
    Corridoio delle ragnatele e blocco dello Stregone spostati di una colonna;
  - banca: Stanzetta sopra il Deposito, Caveau accanto (ci si arriva dal Deposito
    attraversando la cortina, non dalla Stanzetta); Ufficio un po' storto;
  - pozzo: Cima accanto al fondo, poi Sala da tè, Stanza bassa, Sala macchine,
    Sgabuzzino e Gabbia; Pali e Pozza a est della sala da tè;
  - stanze della nebbia (dopo la morte) in fila accanto al Tumulo, dove si torna.
  Restano storti i passaggi già storti nel gioco e due inevitabili (Stanza bassa ->
  Sala macchine, Sportello est -> Deposito): escono tratteggiati con l'etichetta.
- **Suggerimenti** (`web/aiuti/zork2.txt`): 34 domande, dal tumulo alla cripta, più
  Stregone e morte. Comandi presi dalla soluzione italiana.
  - Stanze dagli angoli strani = campo da baseball (la clava è una mazza, lo
    Stregone parla di «basi»): il primo passo è a caso; quando la finestrella è
    «fioca e tremolante» si va SE, NE, NO, SO, poi alla scalinata e GIÙ.
  - Banca: la cortina porta dove dice la direzione con cui si è entrati nel
    Deposito; nel caveau non si resta (allo scadere del tempo si muore).
- **Stile della mappa per Zork II**: scelta la variante «ombra a blocchi» (riquadri
  squadrati, bordo chiaro, ombra piena spostata come i menu; sul luogo attuale
  l'ombra prende il colore del testo). `creaMappa(svg, fisse, stile)` in
  `web/mappa.js`, attivata in `web/lanterna.js` solo per `zork2`; regole
  `#mappa.m-ombra` in `web/stile.css`. Zork I resta com'era. Pagina di confronto
  delle cinque varianti: artifact «Stili mappa Zork II».
- **«Apri la porta con la chiave»** ora sblocca e apre: `PRE-APRI-CON` in
  `italiano.zil` (solo v5), attaccata a tutte le SYNTAX di V-OPEN in `gsyntax.zil`
  (ZILF prende la preazione dalla prima SYNTAX del verbo: messa solo su OPEN ... WITH
  non partiva). Scatta solo se l'oggetto «con» ha KEY fra i sinonimi e quello da
  aprire è chiuso. Provato su porta dello stanzino e porta della lucertola.
  Corretto anche «The door is unlocked» (era «La porta è aperta»). v3 identiche,
  test di Zork I e II verdi.
- **Zork II sul sito** (online su `main` dal 16/12 sera):
  - `costruisci.sh`: `GIOCHI="zork1 zork2"`, nome «Zork II: Lo Stregone di Frobozz»,
    breve «Zork II»; pagina `/zork2/`, manifest e service worker propri. La build ora
    sostituisce anche og:title e og:description della pagina di gioco. Le
    illustrazioni (`web/illustrazioni`, tutte di Zork I) si passano solo a zork1.
  - Titolo all'avvio in caratteri # (`TITOLO-ZORK` in `2actions.zil`, solo v5),
    sostituito dal sito con la pixel art. `genera.py` fa i titoli per ogni gioco
    (`zork2.svg`, `-blocchi.txt`, `-dos.txt`); ZORK II è largo 84 pixel: misure a
    parte in `stile.css` (`.titolo-gioco[data-gioco="zork2"]`, fascia Spectrum di
    13 quadretti).
  - Icona dell'app: «II» disegnato a mano (due aste con le grazie unite, 9x14) in
    `NUMERI` di `icone.py`; le icone di Zork I non cambiano.
  - `zork2.html` (presentazione), scheda in home «Disponibile», sitemap. Domande
    aggiornate («E Zork III?», e gli aiuti ci sono). Il pulsante grande in cima alla
    home resta «Gioca a Zork I».
  - Diario: voce «Zork II parla italiano» del 16/12.
  - Merge di `zork2` in `main`, push, deploy riuscito; il ramo `zork2` è cancellato.
- **Prossimo (17/12): illustrazioni di Zork II.** 86 luoghi; con gli alias ne
  servono circa 66-70:
  - stanze dagli angoli strani DIAMOND-1..9: 1 sola immagine;
  - stanze della nebbia (DEAD-PALANTIR-1..4): 2 (nebbia colorata, stanza nera
    con il volto), o 4 se si vogliono i colori diversi;
  - mongolfiera nel vulcano VAIR-1..4: 1 o 2; sporgenza stretta e larga: 1;
  - sportelli ovest/est: 1; sale consultazione ovest/est: 1; gabbia = sgabuzzino;
  - eventualmente anche galleria stretta/buia e i due guadi.
  Con Zork I non si condivide nulla (luoghi diversi; Dentro il tumulo non è il Tumulo
  di pietra visto da fuori), salvo `_buio`. Attenzione: MACHINE-ROOM esiste in tutti
  e due i giochi (miniera di Zork I, pulsanti di Zork II) e `web/illustrazioni` è una
  cartella sola. Decisione di Cristian: **una sottocartella per gioco**
  (`web/illustrazioni/zork2/`, con il suo `alias.txt`); quelle di Zork I restano dove
  sono. Prima di cominciare adattare `posizioni.py`, `costruisci.sh` e `lanterna.js`.

## 14/12/2026: inizia Zork II (ramo `zork2`, solo locale)

- **Ramo `zork2`** creato da `main`, non pubblicato. Nel Diario del sito la prima data
  di Zork II sarà il **16/12** (oggi è troppo vicino al rilascio di ieri).
- Ricompilazione con ZILF ricontrollata: v3 e v5 arrivano a 400/400.
- **Nomi degli oggetti di Zork II** (come il passo 3b+4 di Zork I): in `2dungeon.zil` tutti
  i 145 oggetti hanno parole italiane in SYNONYM/ADJECTIVE (`%<ITA ...>`), DESC italiana
  (`%<TRAD ...>`) e genere/numero. Tabella in fondo a `docs/GLOSSARIO.md`.
  La v3 è identica byte per byte a quella di prima; aggiornati `test/attesi/zork2-v5.txt`
  e `zork2-oggetti.txt` (frasi miste: "The giornale burns inside the receptacle.").
  Parole che in v5 si fondono per le 9 lettere, tutte innocue (stesso oggetto):
  bottiglie/bottigliette, fiammiferi/fiammifero, fosforescente/i, pentagram/pentagramma,
  repellent/repellente.
- **Palantir**: il nome resta (decisione di Cristian: rimanda subito al Signore degli
  Anelli). Maschile: «il palantir rosso/blu/trasparente/nero»; «sfera» e «palla» restano
  fra i sinonimi.
- **Nomi delle stanze**: tutte le 86 stanze con `%<TRAD ...>` (tabella «Stanze di Zork II»
  nel glossario). Scelte: Formal Garden = «Giardino all'italiana», Topiary = «Siepi
  scolpite», i tre punti nel vulcano = «Vulcano presso la sporgenza piccola / il
  belvedere / la sporgenza larga» (senza virgola, perché in mongolfiera si aggiunge
  «, nella cesta»). v3 ancora identica byte per byte.
- **Testi**: tradotti tutti i testi di `2dungeon.zil` (LDESC/FDESC/TEXT) e di
  `2actions.zil`, con `%<TRAD ...>`. v3 identica byte per byte, v5 a 400/400, attesi
  aggiornati, test di Zork I ancora verdi (`vocabolario.zil`: aggiunti ATTERRA/ATTERRARE
  ecc. a LAND, per l'etichetta della mongolfiera «di' ATTERRA»).
  Scelte da far vedere a Cristian:
  - «Well done» = «Ben fatto, anzi: ben pozzo»; l'indovinello accetta anche POZZO (solo v5).
  - Torte: «Evapora / Esplodi / Espandi» (restano le E); porta della cripta «Fai pure»
    (resta la F); esclamazioni dello Stregone con la F: «Friggi! Follie! Fluoresci!
    Fondente! Fuori! Fifa!».
  - GUE Tech = «Politecnico GIS»; incisioni del pozzo POZZO/MAGICO; cubo della banca
    «Banca di Zork / CAVEAU / *722 GIS*».
  - Parole PSEUDO italiane aggiunte (stalattiti, crepa, tomba, mortaio, gufo, buco...).
  - Punteggio: Zork II dice sempre «sarebbe» (come «would be» dell'originale);
    `verifica.sh` ora accetta «è» e «sarebbe».
- **Incantesimi dello Stregone** (decisione di Cristian: in italiano, sempre con la F):
  Fiacca (Feeble), Frolla (Fumble), Fifa (Fear), Frega (Filch), Fermo (Freeze),
  Frana (Fall), Fiasco (Ferment), Feroce (Fierce), Fluttua (Float), Fiammifugo
  (Fireproof), Fossato (Fence), Fantastica (Fantasize); più Friggi/Fluoresci/Fondente
  per Fry/Fluoresce/Fudge («Fosforesci» cozzava con FOSFORESCENTE alle 9 lettere).
  Solo in v5: sono BUZZ in `gsyntax.zil` e `V-INCANT` (`gverbs.zil`) traduce la parola
  detta in quella inglese con le tabelle INCANTESIMI-IT/EN di `2actions.zil`, così il
  resto del codice (W?FLOAT...) non cambia. Battuta del robot: «Fluttua» e processore
  «a virgola fluttuante». Aggiunto DI' fra i sinonimi di SAY (`vocabolario.zil`):
  «di' "fluttua"» solleva il menhir.
  Funziona anche senza virgolette (di' fluttua, dici fluttua, say float): in v5, se
  manca la virgoletta, `V-INCANT` cerca nella frase una parola d'incantesimo
  (nell'originale senza virgolette la bacchetta si spegneva senza effetto).
- **Soluzione italiana** `test/zork2-soluzione-it.txt`: stessa partita di quella
  inglese, comandi in italiano misti (imperativo, infinito, prima persona);
  `verifica.sh zork2 v5` controlla che dia le stesse risposte. Per farla passare, nel
  parser italiano (valgono anche per Zork I, i cui test restano verdi):
  - «contro» = AT (lancia il ritratto contro l'acquario);
  - agita X verso Y (WAVE ... TO) e metti X al Y (PUT ... TO = PUT-ON, il collare al
    cane), in `vocabolario.zil`;
  - pronome attaccato -mi = ME, e consonante doppia dei monosillabi (dammi -> dai me,
    dallo -> dai it), in `normalizza.zil`: «demone, dammi la bacchetta»;
  - «riempi X d'acqua»: dopo RIEMPI il «di» diventa WITH (`AZIONE-PRIMA`);
  - Zork II v5: attraversare la cortina o le pareti del deposito = passarci
    attraverso (`V-CROSS`).
  Da fare: «apri la porta con la chiave» non sblocca (in soluzione c'è «sblocca»).  [Fatto il 16/12.]
- **Prossimo**: mappa (`web/mappe/zork2.txt`) e suggerimenti (`web/aiuti/zork2.txt`).

## 13/12/2026: Zork I tutto illustrato, Facebook, mappa per partita

- **Illustrazioni complete**: 78 immagini per i 110 luoghi di Zork I (gli altri con
  `web/illustrazioni/alias.txt`). Seconda serie di prompt in `grafica/BRIEF.md`, tutte
  spuntate. Online su `main`.
- **Il ramo `grafica` non c'è più**: unito in `main` e cancellato (anche su GitHub).
  Per Zork II (non prima del 15/12) si apre un ramo nuovo, es. `zork2`.
- Regole emerse sulle immagini:
  - Figure chiare su sfondo chiaro (fantasmi, pipistrelli) spariscono nella conversione:
    si chiede a Gemini sfondo scuro e figure ben staccate, oppure si scuriscono nel
    sorgente con una maschera (fatto per `bat-room`).
  - Sabbia chiara al buio: `luminosita=1.05` (con 1.3 si brucia).
  - Gemini a volte aggiunge bande nere sopra e sotto: vanno tagliate (`treasure-room`).
- **Pagina Facebook** (facebook.com/progettolanterna): link nel footer di tutte le pagine,
  in Contatti e nel JSON-LD della home. Primi due post pubblicati. Materiale in
  `grafica/social/`.
- **Diario**: voci del 9/12 (inizia la grafica), 13/12 (Facebook) e 13/12 (Zork I illustrato).
- **Mappa**:
  - I passaggi fra luoghi lontani sulla griglia (la botola soggiorno-cantina) diventano
    due monconi con etichetta invece di una lunga diagonale.
  - La mappa vale per la partita: parte vuota, si salva dentro il salvataggio (blocco
    Quetzal `LMAP`, ignorato dagli altri interpreti) e torna con CARICA, si svuota con
    RICOMINCIA. La vecchia chiave `lanterna:<gioco>:mappa` viene cancellata.
  - Pulsante Ricentra al posto di Azzera.
- Interprete: `take_restarted()` / `lt_restarted()`; `complete_restore` restituisce se
  la partita è stata ripresa (`lt_complete_restore` → 1/0).

## 10/12/2026: illustrazioni della diga

- `dam-lobby` (Gemini, rigenerata sottoterra): saturazione e contrasto 1.2 come `dam-room`.
- **Decisione: la diga è sottoterra**, in una caverna immensa illuminata da lampade (come
  `dam-room`): bacino, deep-canyon e torrente sono bui (niente ONBIT) e il bacino nel BRIEF
  è già in caverna; il cielo compare solo più a valle (canyon, cascate). `dam-lobby` e
  `dam-base` erano all'aperto: prompt corretti nel BRIEF; entrambe rigenerate.
- `maintenance-room` (Gemini): saturazione e contrasto 1.2, `lanterna=0.4` (bordi già scuri).
- `dam-base` (Gemini, rigenerata sottoterra): saturazione 1.0 (con 1.2 puntini gialli sulle scogliere bianche), contrasto 1.2.
- `reservoir-south` (Gemini), anche per `reservoir` e `reservoir-north` (alias): molto buia,
  il lago spariva nel nero. Nuova opzione `luminosita` di `pixelizza.py` (gamma, schiarisce
  le ombre): qui 1.6 con `lanterna=0.4`; 2.0 appiattisce tutto in grigio.
- `stream-view` (Gemini), anche per `in-stream` (alias): `luminosita=1.3`, `lanterna=0.4`
  (con 1.6 l'acqua diventa grigia come la roccia).
- `atlantis-room` (Gemini): saturazione e contrasto 1.2, `lanterna=0.4` (con saturazione
  piena diventa tutta arancione).
- Bilancio: 6 immagini nuove e 2 rifatte oggi (43 sorgenti), 50 luoghi coperti su 110 con gli alias
  (`reservoir`, `reservoir-north`, `in-stream`). Zona della diga completa.
- **Regola emersa**: se Gemini fa un luogo buio già molto scuro, il lanternino del
  convertitore non basta a salvarlo: `luminosita` 1.3-1.6 in `parametri.txt` (oltre 1.6
  l'acqua e la roccia diventano dello stesso grigio).
- **Prossimo**: i gruppi con alias, prompt pronti in `grafica/BRIEF.md` (8 immagini per 31
  luoghi: labirinto, vicoli ciechi, stanza della grata, fiume in barca, Bianche Scogliere,
  miniera). Restano poi 29 luoghi singoli ancora senza prompt (es. stone-barrow, ciclope,
  stanza del tesoro, Ade, cascate, arcobaleno, stanze della miniera).

## 9/12/2026 (sera, PC di casa): app per gioco, 20 illustrazioni nuove

- **Un'app installabile per ogni gioco** (online su `main`): `/zork1/` è la pagina di
  gioco con manifest e service worker propri (scope `/zork1/`), generata dalla build da
  `gioca.html` con `<base href="../">` e da `web/gioco.webmanifest`. Si apre sul gioco.
  `gioca.html?gioco=zork1` è diventata un rimando (`web/rimanda.html`) per i link già
  condivisi. Cache separate per ambito (`lanterna-sito-…`, `lanterna-zork1-…`).
  Salvataggi e preferenze restano condivisi (stessa origine). Per un nuovo gioco: nome
  nel `case` di `costruisci.sh`, numero romano in `GIOCHI` di `web/grafica/icone.py`.
- **Icona di Zork I**: «ZORK» nel font 5x7, lanterna e «I» grande, giallo fiamma
  (`icone.py`, file `icone/zork1-*.png`). «II» e «III» non ci stanno così: da disegnare.
- **Diario**: date delle prime voci anticipate (si comincia il 1/12, parser 3/12,
  Zork I in italiano 6/12, sito 8/12). Git e `STATO.md` restano con le date vere.
- `costruisci.sh` salta l'alias di Python del Microsoft Store. Su questo PC serviva
  anche `pip install numpy` per `pixelizza.py`.
- **Illustrazioni** (ramo `grafica`): 20 nuove (37 in tutto), 41 luoghi coperti su 110 (con gli alias
  delle foreste, `mirror-room-2`, `small-cave`). Regole emerse: se Gemini scurisce già i bordi,
  `lanterna=0.4` in `parametri.txt`; per pitture e colori forti (egypt-room,
  cold-passage) saturazione predefinita; incisioni: saturazione 0.9, contrasto 1.5.
  Gemini nella stessa chat tende a ricopiare le inquadrature precedenti (troll-room,
  east-of-chasm): si chiede esplicitamente un'inquadratura diversa.
- **Prossimo**: i prompt pronti in `grafica/BRIEF.md` (dam-lobby, maintenance-room,
  dam-base, reservoir, stream-view, atlantis-room); poi i gruppi con alias (labirinto,
  fiume, miniera, scogliere). Circa 50 immagini in tutto ancora da fare.

## 9/12/2026: inizia la grafica (PC dell'ufficio)

- **Il lavoro sulla grafica è nel ramo `grafica`** (non ancora online: il sito si
  pubblica solo da `main`). Per riprenderlo: `git fetch && git switch grafica`.

- Ambiente di sviluppo anche sul PC dell'ufficio: ZILF 1.10 (zip Windows dalle release
  GitHub `taradinoc/zilf`) in `%LOCALAPPDATA%\Programs\zilf-1.10.0`; Rust con target
  wasm e Python c'erano già. `sh web/costruisci.sh` e server su `dist/` alla porta 8000.
- Tema predefinito del gioco: MS-DOS (prima Fosforo). Chi ha già scelto un tema lo tiene.
- **Illustrazioni dei luoghi**: metodo e decisioni in `docs/GRAFICA.md`, strumenti e prompt
  in `grafica/README.md`. `pixelizza.py --tutto` produce per ogni luogo `colore` (EGA) e
  `mono` (4 grigi, da ricolorare nel browser) in WebP; i vecchi PNG per tema sono stati
  tolti. Prime tre immagini: `west-of-house`, `path`, `east-of-house`.
- I commit non portano la riga `Co-Authored-By` di Claude (il commit `b18f4c1` la ha
  ancora: `main` è protetto dal force push).
- **Pannello illustrazione** (prova, non ancora online): colonna a destra con
  l'immagine sopra la mappa; pulsante "Grafica"; ingrandimento a multipli interi;
  temi Fosforo/Ambra/Carta con la versione mono ricolorata da filtri SVG; luogo senza
  immagine = riquadro chiuso, buio (`LIT` = 0) = riquadro nero. Sul telefono niente
  grafica. `posizioni.py` scrive nel JSON l'elenco luogo → illustrazione e il numero
  di `LIT`; il service worker non precarica le illustrazioni ma le tiene in cache
  quando servono. Giudizio di Cristian sulla prova: "90% soddisfatto".
- Mappa aperta di default su desktop (si chiude col pulsante e la scelta resta).
- **Formato 16:9 (320x180)** invece di 4:3: sopra la mappa l'immagine toglieva troppo
  spazio. Al massimo il 40% dell'altezza della colonna con la mappa aperta; 2x o più se
  ci sta, altrimenti scala che riempie. Prompt di stile aggiornato (16:9).
- Prompt pronti per sei nuovi luoghi (north/south-of-house, kitchen, living-room,
  up-a-tree, grating-clearing): Cristian li passa a Copilot.
- Pomeriggio: si passa a **Gemini** (notebook con `grafica/BRIEF.md` e due immagini di
  riferimento; promo 1,29 €/mese). `BRIEF.md` ha i prompt completi da incollare. Fatti 17
  luoghi (casa, foresta, canyon); `alias.txt` per i luoghi che condividono un'immagine
  (foreste); parametri EGA a saturazione ridotta per interni in legno e roccia.
- **Luoghi bui**: effetto lanterna automatico (`pixelizza.py`, luoghi senza ONBIT) e
  immagine `_buio` con due occhi al buio pesto (`web/grafica/buio.py`).
- **Fine giornata (9/12)**: 17 immagini, 19 luoghi coperti (con gli alias delle foreste):
  la casa dentro e fuori, soffitta, cantina, foresta, radure, albero, canyon. Prossimi
  prompt pronti in `grafica/BRIEF.md`: `troll-room`, `east-of-chasm`, `gallery`, `studio`,
  `ew-passage`, `round-room`.
- **Per riprendere da casa**: `git fetch && git switch grafica`, poi
  `sh web/costruisci.sh` e `cd dist && python -m http.server 8000`. Per una nuova
  immagine: salvarla in `grafica/sorgenti/<luogo>.png` (o incollarla a Claude col nome),
  `python web/grafica/pixelizza.py --tutto`, rifare la build. Interni in legno e roccia:
  saturazione ridotta in `parametri.txt` (vedi le righe già presenti). Dopo ogni
  conversione serve rifare la build, se no il gioco non vede l'immagine nuova.
- Da decidere/fare: versioni dedicate C64/Spectrum, stile dei prossimi luoghi, mobile,
  proposte per i luoghi bui (quando ci si arriva); poi le immagini degli altri luoghi.

## 8/12/2026 (sera): mappa, suggerimenti, primo lancio sui social

- **Sito, pagina di gioco**: menu "Partita" (Esporta/Importa salvataggio, anche con
  F5/F6), "Tema grafico", pulsante "Mappa" (apre e chiude), riga di stato allineata
  alla colonna del testo. Testi della home e privacy rivisti (privacy al plurale,
  link del piè di pagina senza sottolineato).
- **Aiuto nel gioco** riscritto senza colonne: le direzioni sono comandi da
  scrivere, non tasti (un amico l'aveva frainteso sul telefono).
- **Mappa con posizioni fisse**: `web/mappe/zork1.txt` (nome ZIL → X Y). Casa e
  foresta a mano, il resto da `web/mappe/disponi.py` (legge le uscite dal sorgente,
  ottimizza la griglia; `!` = posizione bloccata, `^` = luogo all'aperto). La build
  (`web/mappe/posizioni.py`) traduce i nomi in numeri di oggetto dal `_data.zap`.
  Linea continua = la direzione torna col disegno; altrimenti tratteggiata con la
  direzione di ogni verso percorso; le linee girano attorno ai riquadri.
- **Suggerimenti**: `web/aiuti/zork1.txt` (32 domande, testi nostri; formato
  `@ LUOGHI` / `? domanda` / `- indizio`). Pulsante "Suggerimenti" e comando
  SUGGERIMENTO (intercettato dal sito, non arriva al gioco). Si vedono solo le domande
  dei luoghi visitati; indizi uno alla volta, ricordati nel browser.
- Zork I: aggiunto «coltellaccio» al vocabolario (la DESC c'era, la parola no).
- **Salvataggi**: l'interprete controlla anche il checksum. Due build dello stesso
  giorno hanno lo stesso serial: prima un salvataggio vecchio si caricava e
  corrompeva la partita, ora viene rifiutato. Conseguenza: ogni release che cambia il
  gioco invalida i salvataggi della precedente.
- Cristian ha presentato il progetto su Facebook e LinkedIn.
- **Prossima release (Zork II): non pubblicarla prima del 15/12/2026** (decisione di
  Cristian: almeno una settimana dal lancio di Zork I). Si lavora in locale.
- Da fare: tradurre Zork II, con mappa (`web/mappe/zork2.txt`) e suggerimenti
  (`web/aiuti/zork2.txt`); aggiungerlo a `GIOCHI` in `web/costruisci.sh` solo al
  momento di pubblicarlo.

## 8/12/2026 (pomeriggio): Zork II pronto da tradurre

- Parser: "cos'è un grue?" e simili diventano ESAMINA (anche "what is a grue").
- **Zork II in v5**: `zork2.zil` dichiara `XZIP` e include VOCABOLARIO, NORMALIZZA,
  ITALIANO. Corretti i punti che in v5 si rompevano (stessi rimedi di Zork I):
  uscite lette con `GET/B`/`,UEXIT` invece di `GETB`/`1` (la mongolfiera non
  "atterrava" sul ledge e poi usciva dal vulcano), `OBJLIST-MEMQ` per il ponte,
  parole troncate a 6 lettere (PLACEM, NORTHE, SOUTHE). L'acqua ha FEMBIT/MASSABIT.
  La build v3 resta identica byte per byte a prima (sha256 `6ca732d4...`).
- **Soluzione completa** `test/zork2-soluzione.txt`: 400/400 in 338 mosse, Master
  Adventurer, in v5, in v3 e sull'originale Infocom. `verifica.sh` ora vale per
  zork1 (350) e zork2 (400); il workflow del sito prova anche Zork II.
  Attenzione: lo Stregone lancia incantesimi a caso (Fumble, Filch); la soluzione
  li schiva con `--seed 1`, vedi `test/README.md`.
- PWA (dopo la prova di Cristian sul telefono): nell'app installata c'è il tasto
  "‹ Indietro" nella testata (lo aggiunge `pwa.js`, solo in modalità app e non in
  home); la riga di stato v5 si divide in luogo e punti/mosse, così su un telefono
  il punteggio resta visibile.
- Da fare: tradurre Zork II; aiuti progressivi (bozza in corso); Zork III.

## 8/12/2026: il sito va online

- **Online: https://progettolanterna.com** (GitHub Pages, org `progetto-lanterna`,
  repo pubblico `progetto-lanterna/progetto-lanterna`). Il workflow `.github/workflows/sito.yml`
  a ogni push su `main` compila (Rust → wasm, ZILF 1.10 Linux: binari autonomi, niente
  .NET), rigioca `test/verifica.sh zork1 v5` e `v3` e pubblica `dist/` solo se passano.
- Domini: `progettolanterna.com` principale (Cloudflare, DNS only verso GitHub, HTTPS
  forzato, dominio verificato nella org). `www` → 301. `progetto-lanterna.it` su
  Cloudflare con Redirect Rule 301 verso il .com. Posta: `info@progettolanterna.com`
  inoltrata a Gmail (Cloudflare Email Routing).
- Org e repo: 2FA obbligatorio, solo gli owner creano repo, Actions consentite solo di
  GitHub + `dtolnay/rust-toolchain` e `Swatinem/rust-cache` (se se ne aggiunge una, va
  messa in Impostazioni org → Actions), secret scanning e push protection, avvisi
  Dependabot (non le PR automatiche: Cristian vuole essere l'unico contributor),
  segnalazione privata delle vulnerabilità, ruleset "Proteggi main" (no force push,
  no cancellazione).
- **PWA**: manifest, `web/sw.js` (elenco file e versione li scrive `costruisci.sh`),
  `pwa.js` (link "Installa l'app"), icone da `web/grafica/icone.py`. Gioco offline.
  Telefono/tablet: pagina sopra la tastiera, "Tocca per continuare" per i tasti singoli.
- Pagine: home, `zork1.html`, `come-si-gioca.html`, `domande.html`, `diario.html`
  (nuove voci in cima), `contatti.html`, `privacy.html`, `404.html` (lanterna spenta).
  Piede comune con condivisione (link semplici, `condividi.js`). Testi riscritti con
  Cristian: tono di racconto, niente frasi "da AI".
- Cookie banner: CookieConsent v3 in `web/vendor/` (offline), GA4 `G-76D0GY8TNY` caricato
  solo dopo il consenso e solo su progettolanterna.com (`consenso.js`). Search Console
  verificata (proprietà Dominio). SEO: canonical, Open Graph (`grafica/icone/anteprima.png`),
  JSON-LD VideoGame su zork1, `sitemap.xml`, `robots.txt`.
- Zork I: nomi propri dal manuale italiano già noto ai giocatori (Testapiatta, Stoltonio...;
  tabella in GLOSSARIO.md; dal manuale solo i nomi, il testo è Infocom/Activision).
  VERSIONE mostra i crediti di Cristian e "Versione 1" (`RELEASEID 1` solo in v5).
  Il numero sale di uno a ogni rilascio pubblicato.
- Da fare: parser che capisca "cos'è un grue"; aiuti progressivi per gli enigmi (nostri,
  non gli Invisiclues); prova su un telefono vero; Zork II.

## 7/12/2026: prima sessione sul PC di casa

- Rust 1.99.1 già installato: build e test ok; Zork I gira, salva/carica ok.
- `git init` (branch main) e `.gitattributes` (LF, binari .z3/.zip/.qzl).
- Decisioni: org GitHub dedicata e repo pubblico (più avanti, per ora solo locale),
  titoli "Zork I/II/III: <sottotitolo italiano>", Buy Me a Coffee da valutare.
- Da sistemare: `save` non chiede il nome del file (usa sempre `<gioco>.qzl`).
- .NET SDK 10.0.404 (winget) e ZILF 1.10 in `%LOCALAPPDATA%\Programs\zilf-1.10.0`.
  Si compila copiando il gioco in `build/<gioco>` e lanciando `zilf.exe <gioco>.zil`
  (chiama da solo zapf).
- **Fase 2, v3: fatta.** I tre giochi si ricompilano e si giocano come gli originali.
  Differenze: release/serial (0 / data di build) e l'ordine con cui sono elencati
  alcuni oggetti nella stessa stanza (es. sacco/bottiglia in cucina).
- Zork II: corretto un errore del sorgente originale in `DREARY-ROOM-FCN`
  (`2actions.zil`, clausola `(T <PCHECK> <RFALSE>)` fuori dal COND). Il vecchio
  compilatore la eseguiva comunque: ora è dentro il COND e il comportamento non cambia.
- **Zork I in v5: fatto.** Lo stesso sorgente compila in v3 (`<VERSION ZIP>`) e in v5
  (`<VERSION XZIP>`; `test/verifica.sh zork1 v5` lo fa da solo). Le differenze
  sono raccolte in macro in fondo a `gmacros.zil` (`GET/B`, `OBJLIST-MEMQ`,
  `ADJ-VALUE`, `READ-INPUT`, `TANDY?`) e in costanti condizionate (uscite in
  `gverbs.zil`, offset del dizionario in `gparser.zil`). In v5 la riga di stato la
  disegna `STATUS-LINE`. Parole troncate a 6 lettere scritte per intero (NORTHEAST,
  SOUTHEAST, INFLATE, BEAUTIFUL, COLONIAL, INFLATED/INFLATABLE). La soluzione dà lo
  stesso output, riga per riga, in v3 e in v5 (tolta la riga di stato).
  Da ora `zork1.zil` dichiara `<VERSION XZIP>`: la v5 è quella predefinita.
- Progetto del parser italiano in `docs/PARSER.md` (decisi: prima persona sì,
  comandi inglesi sempre accettati).
- **File G riuniti in `giochi/comune/`** (passo 1 di PARSER.md): Zork II e III
  ricompilati con la copia comune danno story file identici byte per byte agli
  originali ricompilati; Zork I passa i test in v5 e v3.
- **Normalizzazione dell'input** (passo 2): `giochi/comune/normalizza.zil`, solo
  v5. Accenti, elisioni (`l'` resta una parola), trattini, pronomi attaccati
  (`prendilo`, `accenderla`) e staccati (`prendi la`), `i` articolo. Comando di
  debug `$analisi`; test `python test/parser.py` (28/28). Primi verbi italiani:
  prendi/prendere/prendo, apri/aprire/apro. L'interprete converte `’` in `'`.
- **Vocabolario italiano** (passo 3a): `giochi/comune/vocabolario.zil`, solo v5,
  incluso subito dopo `GSYNTAX` (che torna identico all'originale). Articoli,
  preposizioni (nel, sul, dal, col...), direzioni (nord, no, so, su, giù...),
  ~100 verbi con imperativo/infinito/prima persona, e frasi nuove: `guarda X`,
  `sali`/`scendi`, `entra in X`, `parla con X`, `bussa alla porta`.
  `normalizza.zil` sistema le parole con più ruoli (e, a, verso, su, di).
  Test del parser: 116/116.
- **Nomi italiani degli oggetti** (passo 3b): in `1dungeon.zil` e `gglobals.zil`
  con la macro `%<ITA ...>` (solo v5). Aggettivi anche dopo il nome, "tutto",
  "tranne", "poi". `test/zork1-soluzione-it.txt`: la soluzione con i comandi
  in italiano, stesse risposte di quella inglese (controllata da `verifica.sh`).
  Test del parser: 133/133. Elenco dei nomi in `docs/GLOSSARIO.md`.
- **Genere e articoli** (passo 4): `giochi/comune/italiano.zil`. In v5 gli
  oggetti hanno il nome italiano (`%<TRAD "lanterna d'ottone" "brass lantern">`)
  e genere/numero (`FEMBIT`, `PLURALBIT`); i messaggi sono ancora inglesi, quindi
  per ora la v5 stampa frasi miste ("There is a piccola cassetta delle lettere
  here."). La v3 resta l'originale. `test/attesi/zork1-v5.txt` è l'output v5
  atteso; `test/attesi/zork1-oggetti.txt` l'elenco di articoli (`$oggetti`).
- **Messaggi del parser e dei verbi** (passo 5): `gparser`, `gmain`, `gverbs`,
  `gglobals` tradotti. In v5 ora si legge «C'è una chiave scheletro (Skeleton Key)
  qui.», «Porti con te:», «Cosa vuoi prendere?»; restano in inglese stanze,
  punteggio e morte (`1actions.zil`, passo 6). v3 identica byte per byte
  all'originale ZILF, Zork II/III v3 invariati, parser 137/137.
- **Testi di Zork I** (passo 6): stanze, oggetti, azioni, combattimenti, morte e
  punteggio in italiano. La soluzione completa (inglese e italiana) arriva a
  350 punti senza una parola d'inglese; «eco» risolve la Stanza del frastuono.
- L'interprete in v5 è verificato con l'esempio Cloak of Darkness di ZILF
  (finestra superiore, parser, undo): ok.
- **Fase 3, Zork I: fatta.** `test/zork1-soluzione.txt` arriva a 350/350 in 403 mosse
  (seme 1) sia sull'originale sia sulla build ZILF. `test/verifica.sh` ricompila,
  gioca e confronta con `test/attesi/zork1.txt`.
- **Versione web** (fase 5, primo passo): crate `motore/lanterna-web` (cdylib
  wasm32, funzioni `lt_*` in C, niente wasm-bindgen) e pagina statica in `web/`
  (riga di stato, cronologia comandi con le frecce, temi fosforo/ambra/carta).
  SALVA/CARICA usano il localStorage; i pulsanti esportano e importano il file
  .qzl. `web/costruisci.sh` prepara `dist/` (wasm 124 KB + zork1.z5); si prova con
  `cd dist && python -m http.server 8000`. Temi: Fosforo, Ambra, Carta, Amiga,
  Commodore 64, MS-DOS, ZX Spectrum (con tocchi disegnati da noi, niente loghi).
- **Stili del testo**: l'interprete ora tiene conto di `set_text_style`
  (`take_output_styled`, `upper_window_styled`; `take_output` invariato, quindi
  CLI e test non cambiano). In v5 i nomi dei luoghi sono in grassetto
  (`HLIGHT 2` in `DESCRIBE-ROOM`); la pagina web mostra grassetto, corsivo, inverso.
- **Mappa automatica** (`web/mappa.js`): legge il luogo dalla globale HERE
  (`Machine::global`; il numero lo ricava `costruisci.sh` da `zork1_data.zap` e
  lo scrive in `giochi/zork1.json`). Collega i luoghi con le direzioni digitate
  (italiano e inglese), tratteggia su/giù/dentro/fuori e gli altri passaggi,
  mostra solo ciò che si è visto. Si salva nel localStorage; pulsante Azzera.
- **Logo e sito** (8/12/2026): lanterna e scritta in pixel art
  (`web/grafica/genera.py`), favicon. Il titolo ZORK I cambia con il tema, come
  l'avrebbe mostrato quella macchina: blocchi ▀▄█ (Fosforo, Ambra), `#`
  originale (Carta), ANSI con retino (MS-DOS), pixel con ombra (C64, Amiga),
  fascia nera 8x8 (Spectrum). `?tema=` nell'indirizzo sceglie il tema.
  Home del progetto in `web/index.html` (il gioco è in `gioca.html`), con le
  copertine scolpite di `web/grafica/copertine.py`.
  Da fare: nome dell'org GitHub (link nel sito) e pubblicazione su GitHub
  Pages, rilettura dei testi del sito, illustrazioni.

## 7/12/2026: avvio (sessione nel cloud)

Fatto:
- Struttura del repository, licenze (MIT), NOTICE, README, piano e glossario.
- Sorgenti originali di Zork I-III copiati in `giochi/` senza modifiche (commit di
  origine in `riferimento/COMMIT-ORIGINALI.txt`).
- Interprete Z-machine in Rust (`motore/zmachine`): versioni 3/4/5/7/8, oggetti,
  dizionario e tokenizzazione, finestre (riga di stato v3, finestra superiore v5),
  stream 3, salvataggi Quetzal (CMem/UMem), annulla, accenti italiani nella
  tabella ZSCII predefinita. Nessuna dipendenza esterna.
- Frontend da terminale (`motore/lanterna-cli`) con `--script`, `--seed`, `--save-dir`.
- Verificato: Zork I, II e III originali partono e rispondono; salva e carica
  funzionano su Zork I.

Non verificato:
- Opcode tipici della v5 (finestra superiore, stream 3, undo) su una story v5
  reale: non c'era una story v5 disponibile. Da provare appena ZILF produce la prima build.
- Partite complete: mancano gli script di soluzione.

Prossimi passi (vedi `docs/PIANO.md`):
1. Rigiocare Zork I in italiano e rivedere i testi (passo 6 fatto il 7/12/2026:
   `1dungeon` e `1actions` tradotti, v5 118 KB).
2. Soluzioni complete e porting v5 di Zork II e III (stesso metodo).
3. GitHub (org dedicata, repo pubblico) quando Cristian decide.
