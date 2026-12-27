#!/bin/sh
# Compila La Grotta Colossale due volte, insieme: in italiano (build/colossal-v5) e coi testi
# originali (build/colossal-en, per i confronti di partite.py).
#
#   sh test/colossal/compila.sh        PYTHON=python3 e ZILF=cartella, se servono
set -e
cd "$(dirname "$0")/../.."
PY=${PYTHON:-py}
ZILF_BIN=${ZILF:-$LOCALAPPDATA/Programs/zilf-1.10.0/bin}
compila() {
  ( cd "$1" && "$ZILF_BIN/zilf" colossal.zil > zilf.log 2>&1 ) || { grep -v '^\[warn' "$1/zilf.log"; return 1; }
  echo "$1/colossal.z5: $(wc -c < "$1/colossal.z5") byte"
}
$PY giochi/colossal/genera.py
for D in build/colossal-v5 build/colossal-en; do
  rm -rf "$D" && mkdir -p "$D" && cp giochi/comune/*.zil giochi/colossal/*.zil "$D"
done
$PY giochi/colossal/genera.py --inglese build/colossal-en/cdati.zil > /dev/null
compila build/colossal-v5 & A=$!
compila build/colossal-en & B=$!
wait $A && wait $B
