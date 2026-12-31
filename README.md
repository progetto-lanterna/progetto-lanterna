# Progetto Lanterna

**Le leggendarie avventure testuali degli anni '80, finalmente in italiano.**

Il Progetto Lanterna porta in italiano le grandi avventure testuali dell'epoca
d'oro, partendo da quelle i cui sorgenti sono stati resi pubblici con una licenza
libera. Tutti i testi sono tradotti e il parser capisce l'italiano di tutti i giorni.
Si gioca nel browser, dal computer o dal telefono, su
[progettolanterna.com](https://progettolanterna.com). Il sito si può installare come
app e i salvataggi sono compresi.

## Il primo titolo: la trilogia del Grande Impero Sotterraneo

Traduzione italiana di *Zork I*, *Zork II* e *Zork III* (Infocom, 1980-1982),
basata sui sorgenti originali pubblicati da Microsoft con licenza MIT nel 2025.

| Originale | Titolo italiano | Stato | Gioca online |
|-----------|-----------------|-------|--------------|
| Zork I: The Great Underground Empire | [Zork I: Il Grande Impero Sotterraneo](https://progettolanterna.com/zork1.html) | tradotto e illustrato | [Gioca a Zork I in italiano](https://progettolanterna.com/zork1/) |
| Zork II: The Wizard of Frobozz | [Zork II: Lo Stregone di Frobozz](https://progettolanterna.com/zork2.html) | tradotto e illustrato | [Gioca a Zork II in italiano](https://progettolanterna.com/zork2/) |
| Zork III: The Dungeon Master | [Zork III: Il Signore del Sotterraneo](https://progettolanterna.com/zork3.html) | tradotto e illustrato | [Gioca a Zork III in italiano](https://progettolanterna.com/zork3/) |

## La Grotta Colossale

*Colossal Cave Adventure* di Will Crowther e Don Woods (1977), dalla versione
[Open Adventure](https://gitlab.com/esr/open-adventure) con licenza BSD: riscritta in ZIL per lo stesso
motore e tradotta in italiano. [Gioca alla Grotta Colossale](https://progettolanterna.com/colossal/). Com'è fatta: [giochi/colossal/README.md](giochi/colossal/README.md).

## Com'è fatto

- `giochi/`: i sorgenti ZIL dei giochi. Si parte dagli originali e si traducono
  sul posto, così la storia di git mostra ogni modifica rispetto all'originale.
- `motore/`: l'interprete Z-machine scritto in Rust (crate `zmachine`) e i frontend.
  Lo stesso nucleo gira da terminale e nel browser (WebAssembly). Un'app desktop
  a sé (Tauri) è in programma, ma non c'è ancora.
- `web/`: il sito e la versione da browser. In `web/versioni/` ci sono i giochi in
  italiano già compilati.
- `riferimento/`: gli story file originali **in inglese**, usati solo per i test.
- `docs/`: piano di lavoro, glossario e regole di traduzione.

## Giocare da terminale

Serve solo [Rust](https://rustup.rs). I giochi in italiano sono già compilati:

```sh
cd motore
cargo build --release
./target/release/lanterna ../web/versioni/zork1/1-261225-2dd7.z5    # Zork I
./target/release/lanterna ../web/versioni/zork2/0-261225-ade4.z5    # Zork II
./target/release/lanterna ../web/versioni/zork3/0-261225-201f.z5    # Zork III
```

Sono le versioni pubblicate sul sito. I file `riferimento/*.z3`, invece, sono gli
originali: con quelli si gioca in inglese.

Opzioni: `--script file.txt` (esegue i comandi di un file, uno per riga),
`--seed N` (casualità ripetibile), `--save-dir DIR` (cartella dei salvataggi).

## Ricompilare i giochi

Serve se si modificano i testi o i sorgenti in `giochi/`. Oltre a Rust ci vuole
[ZILF](https://github.com/taradinoc/zilf/releases) 1.10, il compilatore ZIL. La
variabile `ZILF` indica la sua cartella `bin`. Su Linux (x64):

```sh
curl -LO https://github.com/taradinoc/zilf/releases/download/1.10/zilf-1.10.0-linux-x64.tar.gz
tar xzf zilf-1.10.0-linux-x64.tar.gz -C ~
export ZILF=~/zilf-1.10.0-linux-x64/bin
```

Su Windows, da Git Bash, la variabile non serve se ZILF è in
`%LOCALAPPDATA%\Programs\zilf-1.10.0`.

Poi, dalla cartella principale del repository e con l'interprete già compilato:

```sh
sh test/verifica.sh zork1                                     # o zork2, zork3
./motore/target/release/lanterna build/zork1-v5/zork1.z5      # il gioco appena compilato
```

`verifica.sh` compila il gioco, gioca la soluzione completa e segnala ogni differenza
nei testi. Se la differenza è voluta, si accetta con `--aggiorna` (vedi
[test/README.md](test/README.md)).

## Versione web

Servono anche Python e il target WebAssembly di Rust:

```sh
rustup target add wasm32-unknown-unknown
sh web/costruisci.sh
cd dist && python3 -m http.server 8000     # poi http://localhost:8000
```

## Licenze

Codice del progetto: MIT, scritto con l'aiuto dell'AI. Sorgenti dei giochi: MIT, Copyright (c) 2025 Microsoft.
Immagini: CC BY-NC-ND 4.0, **non** MIT (vedi [LICENSE-IMMAGINI.md](LICENSE-IMMAGINI.md)).
Dettagli e limiti (marchi e grafica originale esclusi) in [NOTICE.md](NOTICE.md).

Progetto amatoriale, non ufficiale e non affiliato a Microsoft, Activision o Infocom.
"Zork" è un marchio dei rispettivi proprietari ed è usato solo per identificare
i giochi tradotti.
