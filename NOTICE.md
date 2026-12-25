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

## Codice del Progetto Lanterna

Interprete, frontend, strumenti e traduzioni: licenza MIT (vedi `LICENSE` nella
radice), Copyright (c) 2026 Cristian Castellari.

## Immagini

Illustrazioni, logo e grafica del progetto non sono coperti dalla licenza MIT: licenza
CC BY-NC-ND 4.0, Copyright (c) 2026 Cristian Castellari. Condizioni ed elenco in
[LICENSE-IMMAGINI.md](LICENSE-IMMAGINI.md). Le illustrazioni sono generate con l'AI e poi
rielaborate.

## Componenti di terzi

- Compilatore ZILF (https://github.com/taradinoc/zilf): usato solo come strumento
  di build, non è incluso nel repository.
