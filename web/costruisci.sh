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
GIOCHI="zork1"
PY=$(command -v python || command -v python3)

( cd motore && cargo build --release -p lanterna-web --target wasm32-unknown-unknown )

mkdir -p dist && rm -rf dist/* && mkdir -p dist/giochi
cp web/*.html web/*.css web/*.js web/manifest.webmanifest web/robots.txt web/sitemap.xml dist/
rm dist/sw.js   # si genera qui sotto, con l'elenco dei file
cp -r web/vendor dist/
mkdir -p dist/grafica/icone && cp web/grafica/*.svg web/grafica/*.txt dist/grafica/
cp web/grafica/icone/*.png dist/grafica/icone/
# Illustrazioni dei luoghi: si scaricano solo quando servono (vedi sw.js).
mkdir -p dist/illustrazioni && cp web/illustrazioni/*.webp dist/illustrazioni/
cp motore/target/wasm32-unknown-unknown/release/lanterna_web.wasm dist/lanterna.wasm

for G in $GIOCHI; do
  DIR="build/web-$G"
  rm -rf "$DIR" && mkdir -p "$DIR" && cp -r giochi/comune/. "$DIR" && cp -r "giochi/$G/." "$DIR"
  sed -i 's/^<VERSION ZIP>/<VERSION XZIP>/' "$DIR/$G.zil"
  ( cd "$DIR" && "$ZILF_BIN/zilf" "$G.zil" > zilf.log 2>&1 ) || { cat "$DIR/zilf.log"; exit 1; }
  cp "$DIR/$G.z5" "dist/giochi/$G.z5"
  # Dati per la mappa: il numero della variabile globale HERE (il luogo del
  # giocatore), contando le .GVAR nell'ordine in cui ZILF le dichiara.
  N=$(grep -E '^\s*\.GVAR ' "$DIR/${G}_data.zap" | grep -n -E '\.GVAR HERE=' | cut -d: -f1)
  [ -n "$N" ] || { echo "HERE non trovata in ${G}_data.zap"; exit 1; }
  # Le posizioni dei luoghi (web/mappe/<gioco>.txt) e i suggerimenti
  # (web/aiuti/<gioco>.txt) indicano i luoghi per nome ZIL: diventano numeri di
  # oggetto, cioè l'ordine delle .OBJECT nel file di dati di ZILF.
  "$PY" web/mappe/posizioni.py "$DIR/${G}_data.zap" "web/mappe/$G.txt" $((N - 1))     "web/aiuti/$G.txt" web/illustrazioni > "dist/giochi/$G.json"
done

# Service worker (PWA): l'elenco di tutti i file del sito da tenere offline e
# una versione che cambia quando cambia qualunque file. Le illustrazioni no:
# sono tante, il service worker le tiene man mano che si visitano i luoghi.
FILE=$(cd dist && find . -type f | sed 's#^\./##' | grep -v '^illustrazioni/' | sort)
VERSIONE=$(cd dist && echo "$FILE" | xargs sha256sum | sha256sum | cut -c1-12)
ELENCO=$(echo "$FILE" | sed 's/.*/"&"/' | paste -sd, -)
sed -e "s/__VERSIONE__/$VERSIONE/" -e "s#__FILE__#[$ELENCO]#" web/sw.js > dist/sw.js
echo "service worker: versione $VERSIONE, $(echo "$FILE" | wc -l) file"
ls -l dist dist/giochi
