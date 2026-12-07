#!/bin/sh
# Ricompila un gioco con ZILF, gioca la soluzione completa e confronta l'output
# con quello atteso. Uso: test/verifica.sh [zork1] [--aggiorna]
# ZILF va indicato con la variabile ZILF (cartella bin), se non è nel PATH.
set -e
cd "$(dirname "$0")/.."
GIOCO=${1:-zork1}
SEME=1
ZILF_BIN=${ZILF:-$LOCALAPPDATA/Programs/zilf-1.10.0/bin}
LANTERNA=motore/target/release/lanterna

rm -rf "build/$GIOCO" && mkdir -p build && cp -r "giochi/$GIOCO" "build/$GIOCO"
( cd "build/$GIOCO" && "$ZILF_BIN/zilf" "$GIOCO.zil" > zilf.log 2>&1 ) \
  || { cat "build/$GIOCO/zilf.log"; exit 1; }
STORY=$(ls "build/$GIOCO/$GIOCO".z[0-9])

# La riga con release e numero di serie cambia a ogni build: la si toglie.
"$LANTERNA" "$STORY" --script "test/$GIOCO-soluzione.txt" --seed $SEME \
  --save-dir "build/$GIOCO" | grep -v '^Release ' > "build/$GIOCO/uscita.txt"

if [ "$2" = "--aggiorna" ]; then
  cp "build/$GIOCO/uscita.txt" "test/attesi/$GIOCO.txt"
  echo "aggiornato test/attesi/$GIOCO.txt"
fi
grep -q 'Your score is 350 (total of 350 points)' "build/$GIOCO/uscita.txt" \
  || { echo "ERRORE: la soluzione non arriva a 350 punti"; exit 1; }
diff -u "test/attesi/$GIOCO.txt" "build/$GIOCO/uscita.txt" > "build/$GIOCO/differenze.txt" \
  || { echo "ERRORE: l'output è cambiato, vedi build/$GIOCO/differenze.txt"; exit 1; }
echo "ok: $GIOCO ($STORY) arriva a 350 punti e l'output è quello atteso"
