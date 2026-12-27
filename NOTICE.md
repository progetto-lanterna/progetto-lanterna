# Note sulle licenze e sui componenti di terzi

## Sorgenti dei giochi

Le cartelle `giochi/zork1`, `giochi/zork2` e `giochi/zork3` derivano dai sorgenti
ZIL originali di Infocom pubblicati da Microsoft il 20 novembre 2025 con licenza MIT:

- https://github.com/historicalsource/zork1
- https://github.com/historicalsource/zork2
- https://github.com/historicalsource/zork3

Copyright (c) 2025 Microsoft. Il testo della licenza originale è nel file `LICENSE`
di ciascuna cartella e va conservato. I file generici condivisi dai tre giochi (parser,
verbi, macro) sono stati riuniti in `giochi/comune`, partendo dalla copia di
Zork I: vedi `giochi/comune/README.md`. I commit di partenza sono elencati in
`riferimento/COMMIT-ORIGINALI.txt`; gli story file originali (`riferimento/*.z3`)
servono solo come riferimento per i test.

La pubblicazione di Microsoft riguarda solo il codice: non concede diritti su
marchi, nomi commerciali, confezioni, materiale pubblicitario o grafica originale.
Per questo il nome e il logo del progetto sono "Progetto Lanterna", non
"Zork" o "Infocom", e tutta la grafica è originale. Le traduzioni portano il
titolo del gioco da cui derivano (es. "Zork I: Il Grande Impero Sotterraneo")
per identificarlo, con l'avviso che si tratta di una traduzione amatoriale non
ufficiale. "Zork" è un marchio dei rispettivi proprietari.

La cartella `giochi/colossal` deriva da Open Adventure
(https://gitlab.com/esr/open-adventure), la versione di Colossal Cave Adventure curata da
Eric S. Raymond: Copyright (c) 1977, 2005 Will Crowther e Don Woods, Copyright (c) Eric S.
Raymond, licenza BSD a 2 clausole. I dati originali e il testo della licenza sono in
`giochi/colossal/originale` e vanno conservati; il sito li pubblica insieme al gioco, in
`colossal/licenza.txt`. La versione ZIL e la traduzione sono del progetto, licenza MIT.

## Codice del Progetto Lanterna

Interprete, frontend, strumenti e traduzioni: licenza MIT (vedi `LICENSE` nella
radice), Copyright (c) 2026 Cristian Castellari.

## Immagini

Illustrazioni, logo e grafica del progetto non sono coperti dalla licenza MIT: licenza
CC BY-NC-ND 4.0, Copyright (c) 2026 Cristian Castellari. Condizioni ed elenco in
[LICENSE-IMMAGINI.md](LICENSE-IMMAGINI.md). Le illustrazioni sono generate con l'AI e poi
rielaborate.

## Componenti di terzi

- Carattere VT323 (`web/vendor/vt323`), Copyright 2011 The VT323 Project Authors, SIL Open
  Font License 1.1 (`OFL.txt`): nel sito c'è una versione ridotta alle lettere usate.
- Compilatore ZILF (https://github.com/taradinoc/zilf): usato solo come strumento
  di build, non è incluso nel repository.
