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
radice), Copyright (c) 2026 Cristian Castellari. Il codice è scritto con l'aiuto dell'AI.

## Immagini

Illustrazioni, logo e grafica del progetto non sono coperti dalla licenza MIT: licenza
CC BY-NC-ND 4.0, Copyright (c) 2026 Cristian Castellari. Condizioni ed elenco in
[LICENSE-IMMAGINI.md](LICENSE-IMMAGINI.md). Le illustrazioni sono generate con l'AI e poi
rielaborate.

## Foto dell'Enciclopedia

Le foto in `web/enciclopedia/foto` vengono da Wikimedia Commons e da Flickr e restano dei loro autori, con
la licenza indicata qui e nella didascalia di ogni pagina. Sono state ridimensionate e convertite
in WebP; alcune sono ritagliate. Sono del progetto solo `casetta.webp`, `sala-delle-nebbie.webp`
e le quattro `modalita-*.webp`, ricavate da un'illustrazione di Supernova.

- `brian-moriarty.webp`: B. Moriarty, CC BY-SA 3.0, https://commons.wikimedia.org/wiki/File:Brian_Moriarty,_Infocom_(1984).jpg
- `bruce-daniels.webp`: B in the Hood, CC BY-SA 3.0, https://commons.wikimedia.org/wiki/File:Bruce_Daniels.jpg
- `colossal-vt100.webp`: Autopilot, CC BY-SA 3.0, https://commons.wikimedia.org/wiki/File:Colossal_Cave_Adventure_on_VT100_terminal.jpg
- `dave-lebling.webp`: Ben Collins-Sussman, CC BY 2.0, https://commons.wikimedia.org/wiki/File:Dave_Lebling.jpg
- `don-woods.webp`: Ben Collins-Sussman, CC BY 2.0, https://www.flickr.com/photos/bcollsuss/4477612755/
- `douglas-adams.webp`: Michael Hughes, CC BY-SA 2.0, https://commons.wikimedia.org/wiki/File:Douglas_adams_portrait_cropped.jpg
- `ivan-venturi.webp`: Ivan Venturi, CC BY 4.0, https://commons.wikimedia.org/wiki/File:Ivan-Venturi.jpg
- `marc-blank.webp`: Fancy-cats-are-happy-cats, uso libero con attribuzione, https://commons.wikimedia.org/wiki/File:MBlank2018.jpg
- `pdp-10.webp`: Michael L. Umbricht, CC BY-SA 3.0, https://commons.wikimedia.org/wiki/File:PDP-10_1090.jpg
- `roberta-williams.webp`: Guywelch2000, CC BY 4.0, https://commons.wikimedia.org/wiki/File:Roberta_Williams_Adventure_Game_Fan_Fair_Tacoma_Washington_July_2024_(cropped).jpg
- `sierra-sede.webp`: Guywelch2000, CC BY-SA 4.0, https://commons.wikimedia.org/wiki/File:Sierra_Online_Headquarters.jpg
- `simulmondo-master.webp`: SunOfErat, CC BY-SA 4.0, https://commons.wikimedia.org/wiki/File:Cineteca_Bologna,_Biblioteca_Renzo_Renzi_-_Simulmondo_masters.jpg
- `steve-meretzky.webp`: Official GDC, CC BY 4.0, https://commons.wikimedia.org/wiki/File:Steve_Meretzky_GDC_2026_(cropped).jpg
- `will-crowther.webp`: Nancyscrowther, CC0, https://commons.wikimedia.org/wiki/File:Will_Crowther_Fall_2012.jpg
- `zork-kaypro.webp`: Marcin Wichary, CC BY 2.0, https://commons.wikimedia.org/wiki/File:Zork_photo.jpg

## Componenti di terzi

- Carattere VT323 (`web/vendor/vt323`), Copyright 2011 The VT323 Project Authors, SIL Open
  Font License 1.1 (`OFL.txt`): nel sito c'è una versione ridotta alle lettere usate.
- Compilatore ZILF (https://github.com/taradinoc/zilf): usato solo come strumento
  di build, non è incluso nel repository.
