#!/bin/sh
# Confronta i movimenti della versione ZIL con quelli dell'originale in C.
#
#   OPEN_ADVENTURE=cartella [CC=gcc] [ESEGUI="wsl -d Debian --"] sh test/colossal/confronta.sh
#
# OPEN_ADVENTURE è una copia di https://gitlab.com/esr/open-adventure in cui è già
# stato lanciato make_dungeon.py. Serve anche l'intestazione di libedit; ZILF come in
# verifica.sh. Si lavora in build/colossal-prova, su una copia del gioco che al posto di
# GIOCO fa partire la prova (prova.zil).
set -e
cd "$(dirname "$0")/../.."
RADICE=$PWD
D=build/colossal-prova
ZILF_BIN=${ZILF:-$LOCALAPPDATA/Programs/zilf-1.10.0/bin}
rm -rf "$D" && mkdir -p "$D" && cp -r giochi/comune/. "$D" && cp giochi/colossal/*.zil "$D"
echo '<INSERT-FILE "PROVA" T>' >> "$D/colossal.zil"
sed -i 's/<GIOCO>/<PROVA>/' "$D/mancanti.zil"
( cd "$D" && "$ZILF_BIN/zilf" colossal.zil > zilf.log 2>&1 ) || { cat "$D/zilf.log"; exit 1; }
echo avanti > "$D/prova.txt"
motore/target/release/lanterna "$D/colossal.z5" --script "$D/prova.txt" | tr -d '\r' \
  | grep -E '^([A-F]|FINE|D [0-9 ]+|[0-9]+ [0-9]+ [-0-9 #s]+)$' > "$D/nostro.txt"
( cd "$OPEN_ADVENTURE" && ${CC:-cc} -O1 -std=c99 -w -D_DEFAULT_SOURCE -DVERSION='"prova"' $CFLAGS -I. \
  -o "$RADICE/$D/originale" "$RADICE/test/colossal/originale.c" \
  init.c actions.c score.c misc.c saveresume.c dungeon.c $LIBS )
( cd "$D" && $ESEGUI ./originale > originale.txt )
[ "$(tail -n 1 "$D/nostro.txt")" = FINE ] || { echo "ERRORE: la prova non è arrivata in fondo"; exit 1; }
diff "$D/originale.txt" "$D/nostro.txt" > "$D/differenze.txt" \
  || { echo "ERRORE: movimenti diversi, vedi $D/differenze.txt"; exit 1; }
echo "ok: $(wc -l < "$D/nostro.txt") righe identiche all'originale"
