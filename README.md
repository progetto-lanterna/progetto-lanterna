# Progetto Lanterna

**Le leggendarie avventure testuali degli anni '80, finalmente in italiano.**

Il Progetto Lanterna porta in italiano le grandi avventure testuali dell'epoca
d'oro, partendo da quelle i cui sorgenti sono stati resi pubblici con una licenza
libera. Tutti i testi sono tradotti e il parser capisce l'italiano di tutti i giorni.
Si gioca dal browser oppure con un'app per PC, e i salvataggi sono compresi.

## Il primo titolo: la trilogia del Grande Impero Sotterraneo

Traduzione italiana di *Zork I*, *Zork II* e *Zork III* (Infocom, 1980-1982),
basata sui sorgenti originali pubblicati da Microsoft con licenza MIT nel 2025.

| Originale | Titolo italiano | Stato |
|-----------|-----------------|-------|
| Zork I: The Great Underground Empire | Zork I: Il Grande Impero Sotterraneo | tradotto e illustrato |
| Zork II: The Wizard of Frobozz | Zork II: Lo Stregone di Frobozz | tradotto e illustrato |
| Zork III: The Dungeon Master | Zork III: Il Signore del Sotterraneo | da tradurre |

## Com'è fatto

- `giochi/`: i sorgenti ZIL dei giochi. Si parte dagli originali e si traducono
  sul posto, così la storia di git mostra ogni modifica rispetto all'originale.
- `motore/`: l'interprete Z-machine scritto in Rust (crate `zmachine`) e i frontend.
  Lo stesso nucleo gira da terminale, nel browser (WebAssembly) e come app desktop.
- `riferimento/`: gli story file originali, usati per i test dell'interprete.
- `docs/`: piano di lavoro, glossario e regole di traduzione.

## Compilare e giocare (sviluppo)

```sh
cd motore
cargo build --release
./target/release/lanterna ../riferimento/zork1.z3
```

Comandi utili del frontend da terminale: `--script file.txt` (esegue i comandi
di un file, una riga per comando), `--seed N` (casualità ripetibile),
`--save-dir DIR` (cartella dei salvataggi).

Versione web (serve il target `wasm32-unknown-unknown` di Rust e ZILF):

```sh
sh web/costruisci.sh
cd dist && python -m http.server 8000     # poi http://localhost:8000
```

## Licenze

Codice del progetto: MIT. Sorgenti dei giochi: MIT, Copyright (c) 2025 Microsoft.
Immagini: CC BY-NC-ND 4.0, **non** MIT (vedi [LICENSE-IMMAGINI.md](LICENSE-IMMAGINI.md)).
Dettagli e limiti (marchi e grafica originale esclusi) in [NOTICE.md](NOTICE.md).

Progetto amatoriale, non ufficiale e non affiliato a Microsoft, Activision o Infocom.
"Zork" è un marchio dei rispettivi proprietari ed è usato solo per identificare
i giochi tradotti.
