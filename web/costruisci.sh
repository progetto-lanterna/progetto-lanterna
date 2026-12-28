#!/bin/sh
# Prepara il sito in dist/: la home (index.html), la pagina di gioco
# (gioca.html), l'interprete WebAssembly e i giochi.
#
#   web/costruisci.sh            (poi: cd dist && python -m http.server 8000)
#
# Richiede il target wasm32-unknown-unknown di Rust e ZILF (variabile ZILF per
# la cartella bin, se non è nella posizione predefinita).
set -e
cd "$(dirname "$0")/.."
ZILF_BIN=${ZILF:-$LOCALAPPDATA/Programs/zilf-1.10.0/bin}
GIOCHI="zork1 zork2 zork3 colossal"
# Su Windows il primo "python" può essere l'alias del Microsoft Store, che non
# funziona: si prende il primo che parte davvero.
PY=$(for p in python python3 py; do command -v "$p" >/dev/null && "$p" -c "" 2>/dev/null && { command -v "$p"; break; }; done)
[ -n "$PY" ] || { echo "costruisci.sh: serve Python"; exit 1; }

( cd motore && cargo build --release -p lanterna-web --target wasm32-unknown-unknown )

mkdir -p dist && rm -rf dist/* && mkdir -p dist/giochi
cp web/*.html web/*.css web/*.js web/robots.txt web/sitemap.xml dist/
"$PY" web/feed.py web/diario.html dist/feed.xml dist/sitemap.xml   # il feed del diario
"$PY" web/enciclopedia/genera.py dist   # pagine, foto e righe della sitemap
rm dist/sw.js   # si genera qui sotto, con l'elenco dei file
# gioca.html è il modello delle pagine dei giochi (/zork1/, sotto): al suo posto
# resta un rimando, per i vecchi link gioca.html?gioco=zork1.
mv dist/rimanda.html dist/gioca.html
cp -r web/vendor dist/
mkdir -p dist/grafica/icone && cp web/grafica/*.svg web/grafica/*.txt dist/grafica/
cp web/grafica/*.webp web/grafica/*.woff2 dist/grafica/   # schermate e carattere ZX81 della Grotta Colossale
cp web/grafica/icone/*.png dist/grafica/icone/
# Illustrazioni dei luoghi: si scaricano solo quando servono (vedi sw.js).
mkdir -p dist/illustrazioni && cp web/illustrazioni/*.webp dist/illustrazioni/
# Quelle di Zork I (e _buio, comune a tutti) stanno nella cartella principale,
# quelle degli altri giochi in una sottocartella con il loro nome.
for G in $GIOCHI; do
  if [ -d "web/illustrazioni/$G" ]; then
    mkdir -p "dist/illustrazioni/$G" && cp "web/illustrazioni/$G"/*.webp "dist/illustrazioni/$G/"
  fi
done
"$PY" web/marchia.py dist   # autore e licenza dentro le immagini
cp motore/target/wasm32-unknown-unknown/release/lanterna_web.wasm dist/lanterna.wasm

for G in $GIOCHI; do
  DIR="build/web-$G"
  rm -rf "$DIR" && mkdir -p "$DIR" && cp -r giochi/comune/. "$DIR" && cp -r "giochi/$G/." "$DIR"
  sed -i 's/^<VERSION ZIP>/<VERSION XZIP>/' "$DIR/$G.zil"
  ( cd "$DIR" && "$ZILF_BIN/zilf" "$G.zil" > zilf.log 2>&1 ) || { cat "$DIR/zilf.log"; exit 1; }
  # Il numero di serie (6 cifre, aammgg) è fisso: ZILF ci scrive la data di oggi, e
  # un salvataggio vale solo per lo stesso numero, quindi ogni pubblicazione li
  # renderebbe inutili. Va aggiornato solo quando cambia il gioco (i salvataggi
  # vecchi vengono comunque rifiutati, per il checksum). Sta nell'intestazione, ai
  # byte 18-23, che nel checksum non contano.
  case $G in
    zork1) SERIE=261225 ;;
    zork2) SERIE=261225 ;;
    zork3) SERIE=261225 ;;
    colossal) SERIE=261227 ;;
    *) echo "costruisci.sh: manca il numero di serie di $G"; exit 1 ;;
  esac
  "$PY" -c "import sys; d = bytearray(open(sys.argv[1], 'rb').read()); d[18:24] = sys.argv[3].encode('ascii'); assert len(sys.argv[3]) == 6; open(sys.argv[2], 'wb').write(d)" \
    "$DIR/$G.z5" "dist/giochi/$G.z5" "$SERIE"
  # Dati per la mappa: il numero della variabile globale HERE (il luogo del
  # giocatore), contando le .GVAR nell'ordine in cui ZILF le dichiara.
  N=$(grep -E '^\s*\.GVAR ' "$DIR/${G}_data.zap" | grep -n -E '\.GVAR HERE=' | cut -d: -f1)
  [ -n "$N" ] || { echo "HERE non trovata in ${G}_data.zap"; exit 1; }
  # Le posizioni dei luoghi (web/mappe/<gioco>.txt) e i suggerimenti
  # (web/aiuti/<gioco>.txt) indicano i luoghi per nome ZIL: diventano numeri di
  # oggetto, cioè l'ordine delle .OBJECT nel file di dati di ZILF.
  # Le illustrazioni: Zork I in web/illustrazioni, gli altri in una sottocartella.
  ILL=web/illustrazioni; [ "$G" = zork1 ] || ILL="web/illustrazioni/$G"
  "$PY" web/mappe/posizioni.py "$DIR/${G}_data.zap" "web/mappe/$G.txt" $((N - 1))     "web/aiuti/$G.txt" "$ILL" > "dist/giochi/$G.json"
  # Le versioni già pubblicate, per chi ha un salvataggio fatto con quelle.
  "$PY" web/versioni.py prepara "$G"

  # Ogni gioco è un'app installabile a sé, che si apre sul gioco: /zork1/ con la
  # pagina (da gioca.html, con <base> alla radice così i percorsi restano quelli),
  # il manifest (da gioco.webmanifest) e il service worker (più sotto).
  case $G in
    zork1) NOME="Zork I: Il Grande Impero Sotterraneo"; BREVE="Zork I" ;;
    zork2) NOME="Zork II: Lo Stregone di Frobozz"; BREVE="Zork II" ;;
    zork3) NOME="Zork III: Il Signore del Sotterraneo"; BREVE="Zork III" ;;
    colossal) NOME="La Grotta Colossale"; BREVE="La Grotta Colossale" ;;
    *) echo "costruisci.sh: manca il nome di $G"; exit 1 ;;
  esac
  # Titolo e descrizione della pagina di gioco: dicono che lì si gioca, per
  # distinguerla dalla presentazione (/zork1.html). Niente "&" o "#" nei testi:
  # finiscono in un'espressione di sed.
  A="a $BREVE"; INVITO="a $NOME"; TEMA=tema-msdos; FONTE=""
  if [ "$G" = colossal ]; then
    A="alla Grotta Colossale"; INVITO="$A"; TEMA=tema-vt100
    FONTE="Da Colossal Cave Adventure di Will Crowther e Don Woods, versione Open Adventure, <a href=\"colossal/licenza.txt\">licenza BSD</a>."
  fi
  TITOLO="Gioca $A in italiano nel browser · Progetto Lanterna"
  DESCRIZIONE="Gioca gratis $INVITO in italiano, nel browser o come app, con mappa e salvataggi. Traduzione amatoriale non ufficiale."
  # L'anteprima social di ogni gioco (grafica/social/post_zork2.py): una per gioco, sempre.
  [ -f "web/grafica/icone/$G-anteprima.png" ] || { echo "costruisci.sh: manca l'anteprima social di $G"; exit 1; }
  mkdir -p "dist/$G"
  if [ "$G" = colossal ]; then   # la BSD chiede di dare insieme al gioco la nota di copyright e la licenza
    { printf 'La Grotta Colossale: traduzione amatoriale non ufficiale di Colossal Cave Adventure.\n\n'
      printf 'Copyright (c) 1977, 2005 Will Crowther and Don Woods\nCopyright (c) Eric S. Raymond (Open Adventure)\n'
      printf 'Italian translation and Z-machine version: Copyright (c) 2026 Cristian Castellari\n\n'
      cat giochi/colossal/originale/COPYING; } > "dist/$G/licenza.txt"
  fi
  sed -e "s#^<html lang=\"it\"#& data-gioco=\"$G\" data-sw=\"$G/sw.js\"#" \
      -e 's#^<meta charset="utf-8">#&\n<base href="../">#' \
      -e "s#href=\"manifest.webmanifest\"#href=\"$G/manifest.webmanifest\"#" \
      -e "s#gioca.html?gioco=zork1#$G/#g" \
      -e "s#^<title>.*</title>#<title>$TITOLO</title>#" \
      -e "s#^<meta name=\"description\" content=\"[^\"]*\">#<meta name=\"description\" content=\"$DESCRIZIONE\">#" \
      -e "s#^<meta property=\"og:title\" content=\"[^\"]*\">#<meta property=\"og:title\" content=\"$NOME, in italiano\">#" \
      -e "s#^<meta property=\"og:description\" content=\"[^\"]*\">#<meta property=\"og:description\" content=\"Gioca $A in italiano nel browser, su telefono e tablet. Gratis.\">#" \
      -e "s#\"apple-mobile-web-app-title\" content=\"[^\"]*\"#\"apple-mobile-web-app-title\" content=\"$BREVE\"#" \
      -e "s#grafica/icone/apple-touch-icon.png#grafica/icone/$G-apple-touch-icon.png#" \
      -e "s#grafica/icone/anteprima.png#grafica/icone/$G-anteprima.png#" \
      -e "s#^<body class=\"tema-msdos\">#<body class=\"$TEMA\">#" \
      ${FONTE:+-e "s#Sorgenti originali di Infocom, pubblicati da Microsoft con licenza MIT\.#$FONTE#"} \
      web/gioca.html > "dist/$G/index.html"
  sed -e "s/__GIOCO__/$G/g" -e "s/__NOME__/$NOME/g" -e "s/__BREVE__/$BREVE/g" \
      web/gioco.webmanifest > "dist/$G/manifest.webmanifest"
done

# Service worker (PWA): l'elenco di tutti i file del sito da tenere offline e
# una versione che cambia quando cambia qualunque file. Le illustrazioni no:
# sono tante, il service worker le tiene man mano che si visitano i luoghi. E nemmeno
# le versioni vecchie dei giochi: servono solo a chi ha un salvataggio di quelle.
# L'Enciclopedia si legge in rete: non si fa scaricare a chi installa un gioco.
# Un service worker per il sito (/sw.js) e uno per ogni gioco (/zork1/sw.js),
# con lo stesso elenco (percorsi assoluti) e cache separate.
FILE=$(cd dist && find . -type f | sed 's#^\./##' | grep -v -e '^illustrazioni/' -e '^enciclopedia/' -e '^giochi/versioni/' | sort)
VERSIONE=$(cd dist && echo "$FILE" | xargs sha256sum | sha256sum | cut -c1-12)
ELENCO=$( { echo "$FILE"; for G in $GIOCHI; do echo "$G/"; done; } | sed 's#.*#"/&"#' | paste -sd, -)
for A in sito $GIOCHI; do
  if [ "$A" = sito ]; then SW=dist/sw.js; else SW="dist/$A/sw.js"; fi
  sed -e "s/__VERSIONE__/$VERSIONE/" -e "s/__AMBITO__/$A/" -e "s#__FILE__#[$ELENCO]#" web/sw.js > "$SW"
done
echo "service worker: versione $VERSIONE, $(echo "$FILE" | wc -l) file"
ls -l dist dist/giochi
