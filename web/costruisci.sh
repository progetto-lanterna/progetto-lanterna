#!/bin/sh
# Prepara il sito giocabile in dist/: interprete WebAssembly, pagina e giochi.
#
#   web/costruisci.sh            (poi: cd dist && python -m http.server 8000)
#
# Richiede il target wasm32-unknown-unknown di Rust e ZILF (variabile ZILF per
# la cartella bin, se non è nella posizione predefinita).
set -e
cd "$(dirname "$0")/.."
ZILF_BIN=${ZILF:-$LOCALAPPDATA/Programs/zilf-1.10.0/bin}
GIOCHI="zork1"

( cd motore && cargo build --release -p lanterna-web --target wasm32-unknown-unknown )

rm -rf dist && mkdir -p dist/giochi
cp web/index.html web/stile.css web/lanterna.js dist/
cp motore/target/wasm32-unknown-unknown/release/lanterna_web.wasm dist/lanterna.wasm

for G in $GIOCHI; do
  DIR="build/web-$G"
  rm -rf "$DIR" && mkdir -p "$DIR" && cp -r giochi/comune/. "$DIR" && cp -r "giochi/$G/." "$DIR"
  sed -i 's/^<VERSION ZIP>/<VERSION XZIP>/' "$DIR/$G.zil"
  ( cd "$DIR" && "$ZILF_BIN/zilf" "$G.zil" > zilf.log 2>&1 ) || { cat "$DIR/zilf.log"; exit 1; }
  cp "$DIR/$G.z5" "dist/giochi/$G.z5"
done
ls -l dist dist/giochi
