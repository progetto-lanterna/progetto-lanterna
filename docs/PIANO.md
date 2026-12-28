# Piano di lavoro

## Scelte tecniche

1. **Traduzione alla fonte.** I giochi si traducono direttamente nei sorgenti ZIL
   originali (`giochi/`), non nello story file compilato. La logica resta quella
   originale e le stringhe diventano italiane.
2. **Parser italiano.** Il parser originale (`gparser.zil`, `gsyntax.zil`,
   `gverbs.zil`) è pensato per l'inglese. Va riscritto per gestire articoli
   (il, lo, la, l', un, uno, una...), preposizioni articolate (nel, sul, dal,
   col...), verbi all'imperativo e all'infinito (apri/aprire), elisioni
   (l'ascia), accenti facoltativi (giù/giu) e messaggi d'errore chiari.
   L'obiettivo è una libreria comune (`giochi/comune/`) riusabile per altri
   giochi della linea.
3. **Compilazione con ZILF** verso **Z-machine versione 5** (non 3): i testi
   italiani sono più lunghi dell'inglese, la v3 ha un limite di 128 KB contro i
   256 KB della v5, e la v5 supporta bene le lettere accentate e l'annulla.
4. **Interprete proprio in Rust** (`motore/zmachine`), senza dipendenze, con
   salvataggi Quetzal standard. Frontend previsti:
   - terminale (`lanterna-cli`), per sviluppo e test automatici;
   - web: compilazione in WebAssembly, interfaccia HTML/JS, salvataggi nel
     browser (localStorage) più esportazione/importazione su file;
   - desktop: app Tauri per Windows (exe), salvataggi su disco.
5. **Extra dell'interfaccia** (senza toccare la logica dei giochi): illustrazioni
   originali dei luoghi, mappa automatica, cronologia dei comandi, temi
   (fosforo verde, ambra, carta), aiuto per i nuovi giocatori (fatto: comando
   AIUTO/HELP, solo come si scrivono i comandi).
   - Indizi graduali stile InvisiClues: comando INDIZIO che dà un aiuto vago
     sulla stanza o sull'enigma in corso, sempre più esplicito se ripetuto.
   - Colori e stili: l'interprete deve passare ai frontend anche lo stile del
     testo (grassetto, fisso, corsivo), poi ogni frontend lo colora (nomi delle
     stanze, comandi del giocatore, indizi). Da fare insieme alla grafica.

## Fasi

1. [fatto] Interprete Rust v3/v5 con salvataggi; gira sugli originali.
2. Toolchain: installare ZILF sul PC, ricompilare gli originali senza modifiche
   (prima in v3, poi in v5) e verificare che si giochino uguali.
3. Test di non regressione: script di soluzione completa per ciascun gioco
   (`test/`), eseguiti sull'originale e sulle nostre build.
4. Parser italiano + traduzione di Zork I (prima i testi del motore e dei verbi,
   poi luoghi e oggetti, poi le azioni).
5. Frontend web (WASM) e pubblicazione del sito.
6. App desktop (Tauri).
7. Zork II e Zork III.
8. Altri giochi con licenza libera (vedi `docs/CANDIDATI.md`):
   - Colossal Cave Adventure (BSD, Open Adventure): secondo titolo, vedi sotto;
   - Avventura nel Castello: solo se gli autori danno il permesso (vedi `docs/CANDIDATI.md`);
   - Mystery House (Sierra, pubblico dominio): prima avventura grafica, da reimplementare;
   - **Supernova** (Apogee, GPL): il prossimo, deciso il 29/12/2026. Prima fantascienza del sito, e si presta alle immagini;
   - Beyond the Titanic (Apogee, GPL);
   - Dungeon, lo Zork mainframe del 1977 (pubblico dominio / MIT): più avanti, quinto o sesto, come «bonus» accanto alla
     trilogia, perché ne ripete gran parte.
9. 2027: un'avventura originale del Progetto Lanterna, ad ambientazione spaziale.

## Prossimo gioco: La Grotta Colossale (Colossal Cave Adventure, dopo l'uscita di Zork III)

Fonte: Open Adventure (https://gitlab.com/esr/open-adventure), la versione 2.5 del 1995 (430 punti),
BSD a 2 clausole, licenza letta nel file `COPYING` il 26/12/2026. Alla pubblicazione vanno tenuti la nota
di copyright e il testo della licenza.

Misure: 185 luoghi (36 nei labirinti), 70 oggetti di cui 20 tesori, 57 azioni, 10 indizi già
nel gioco. I testi e la mappa sono in un solo file di dati (`adventure.yaml`, 4240 righe), la logica in circa
4700 righe di C. C'è una cartella `tests` con le partite di prova.

Proposta tecnica: riscriverlo in ZIL per il nostro motore, non portare il C nel browser. Così restano
validi parser italiano, mappa, suggerimenti, salvataggi, illustrazioni e temi. Confermato con la prova del 27/12/2026.

1. Sorgente in `giochi/colossal/`, con la licenza; versione C compilata in locale come riferimento.
2. Prova: uno script genera luoghi e oggetti in ZIL da `adventure.yaml`; ci si muove nei primi luoghi.
   **Fatto il 27/12/2026**, per tutti i luoghi e con lo stesso comportamento dell'originale.
3. Logica in inglese: nani, pirata, lampada, tesori, chiusura della caverna, punteggio.
   **Fatto il 27/12/2026.**
4. Confronto con l'originale: le stesse partite devono dare le stesse risposte e lo stesso punteggio.
   **Fatto il 27/12/2026**: 93 partite registrate su 93, più quelle a caso (`test/colossal/`).
5. Comandi in italiano col parser comune. **Fatto il 27/12/2026.**
6. Traduzione, glossario, soluzione completa in italiano. **Fatto il 27/12/2026** (`giochi/colossal/testi.yaml`);
   resta la rilettura di Cristian giocando.
7. Mappa, suggerimenti, pagina nel sito. **Online dal 28/12/2026.**
8. **Niente illustrazioni nel gioco** (deciso da Cristian il 28/12/2026: resta solo testo, vedi `STATO.md`). Piano precedente,
   superato: **due epoche** (deciso da Cristian il 27/12/2026): il gioco parte nel **1977** (VT100, solo testo) e un
   pulsante porta agli **Anni '80**, illustrati nello spirito dello Spectrum. 83 immagini più una quindicina di varianti:
   stile, elenco e prompt in `grafica/BRIEF-COLOSSAL.md`. Si comincia dalla prova.

Stile deciso (26/12/2026): **«Terminale»**, un monitor a fosfori del 1976-77 a tutto schermo. Fosforo verde o
ambra, alone e righe del tubo, testo che compare come su una linea lenta (un tasto salta l'effetto; niente
effetto con `prefers-reduced-motion`). Mappa e suggerimenti chiusi finché non si chiedono. Niente
illustrazioni nell'epoca 1977 (superato per il resto: vedi il punto 8). Alone e righe si potranno offrire anche nei temi Fosforo e
Ambra degli Zork. L'idea viene da Avventura nel Castello JS: si fa tutto da zero, senza prenderne
codice, testi o disegni.

Aggiunte del 27/12/2026, chieste da Cristian dopo la prima prova: titolo dorato scolpito come gli Zork (quello a
fosfori verdi stonava col sito), carattere VT323, temi VT100 e ZX81 oltre a verde e ambra, suono sintetizzato che
accompagna il testo (si spegne dal menu Tema), riga `.R ADVENT` all'avvio.

Titolo italiano deciso il 27/12/2026: **La Grotta Colossale**. I comandi originali di una o due
parole, in inglese, restano validi accanto alle frasi italiane.

## Enciclopedia del sito

Una piccola wikipedia interna, con una voce nel menu: giochi, persone, aziende, macchine, linguaggi, parole. Dal
29/12/2026 è in `web/enciclopedia/`: 38 voci, l'indice e la bibliografia, costruite da `genera.py` (vedi le note in testa).
- testi scritti da noi e con le fonti, niente copie; foto solo con licenza libera, autore e licenza in didascalia e in `NOTICE.md`;
- persone viventi: fatti con fonte, tono neutro, niente vita privata;
- poche voci fatte bene: le pagine scarne o tutte uguali non aiutano nelle ricerche.

Voci possibili: fumetti in edicola, Artematica, Explorer e Viking, The Hobbit, Mystery House, Planetfall, Trinity, Curses,
The Quill, TADS.

## Decisioni prese

- Per ora si lavora solo in locale. Poi: org GitHub dedicata (da configurare,
  con icone originali), repository `progetto-lanterna` **pubblico**, sito su
  GitHub Pages.
- Titoli: "Zork I: Il Grande Impero Sotterraneo", "Zork II: Lo Stregone di
  Frobozz", "Zork III: Il Signore del Sotterraneo". Il progetto resta
  "Progetto Lanterna".
- Donazioni: link "Buy Me a Coffee" da valutare al momento della pubblicazione.
- Interfaccia: un'unica UI web (HTML/CSS/JS) sopra l'interprete in WASM; l'app
  Tauri riusa la stessa UI e cambia solo dove salva. Layout: riga di stato in
  alto, testo al centro, riga di comando con cronologia in basso, pannello
  laterale chiudibile con illustrazione della stanza e mappa automatica.
  Temi: fosforo verde, ambra, carta.
- Ogni extra si può spegnere dalle opzioni: mappa automatica, illustrazioni,
  cronologia dei comandi, aiuto per i nuovi giocatori. Una scelta rapida
  "Come nel 1980" li spegne tutti, per chi vuole giocare come allora e
  disegnarsi la mappa a mano.
- Illustrazioni: stile ancora da scegliere fra incisione al tratto in due colori
  e pixel art anni '80. Quando sarà il momento se ne preparano due per tipo e
  si decide.

## Domande aperte

- Nome dell'org GitHub.
- Identità dei commit (consigliata l'email noreply di GitHub).

## Salvataggi per nome (idea, dopo Zork III)

Oggi un salvataggio è una copia della memoria e vale solo per la versione che l'ha fatto; le versioni vecchie si
conservano (`web/versioni/`). Il passo dopo è un salvataggio che dice le cose per nome: dove sta ogni oggetto, i suoi
attributi e proprietà, le variabili, gli eventi a tempo. Il gioco nuovo parte da capo e riceve quello stato.

- I nomi li dà già ZILF: oggetti, variabili e attributi (`.nomi`); le tabelle e le routine con `zapf -L`.
- Oggetti, attributi e variabili numeriche (99 su 161 in Zork I) sono la parte facile. Vanno tradotti i valori che
  sono indirizzi: tabelle, testi e le routine degli eventi a tempo (`C-TABLE`: lampada, candele, ladro).
- Prova: rigiocare le soluzioni, convertire a ogni mossa e controllare che il seguito sia identico.
- Se una conversione non riesce, si riprende con la versione vecchia, come oggi.
- Il file resta Quetzal, con un blocco in più come la mappa (`LMAP`).
