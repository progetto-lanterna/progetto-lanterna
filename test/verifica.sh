#!/bin/sh
# Ricompila un gioco con ZILF, gioca la soluzione completa e confronta l'output
# con quello atteso.
#
#   test/verifica.sh [gioco] [v3|v5] [--aggiorna]     (predefiniti: zork1 v5)
#
# ZILF va indicato con la variabile ZILF (cartella bin), se non è nella
# posizione predefinita.
set -e
cd "$(dirname "$0")/.."
GIOCO=zork1; VER=v5; AGGIORNA=
for a in "$@"; do
  case "$a" in
    v3|v5) VER=$a ;;
    --aggiorna) AGGIORNA=1 ;;
    *) GIOCO=$a ;;
  esac
done
SEME=1
ZILF_BIN=${ZILF:-$LOCALAPPDATA/Programs/zilf-1.10.0/bin}
LANTERNA=motore/target/release/lanterna
DIR="build/$GIOCO-$VER"
# La v3 è l'originale inglese; la v5 ha già parti in italiano, e un suo
# output atteso.
if [ "$VER" = v5 ]; then ATTESO="test/attesi/$GIOCO-v5.txt"; else ATTESO="test/attesi/$GIOCO.txt"; fi

# Prima i file comuni, poi quelli del gioco (che possono sostituirli).
rm -rf "$DIR" && mkdir -p "$DIR" && cp -r giochi/comune/. "$DIR" && cp -r "giochi/$GIOCO/." "$DIR"
# Il sorgente può dichiarare l'una o l'altra versione: si forza quella richiesta.
if [ "$VER" = v5 ]; then
  sed -i 's/^<VERSION ZIP>/<VERSION XZIP>/' "$DIR/$GIOCO.zil"
else
  sed -i 's/^<VERSION XZIP>/<VERSION ZIP>/' "$DIR/$GIOCO.zil"
fi
( cd "$DIR" && "$ZILF_BIN/zilf" "$GIOCO.zil" > zilf.log 2>&1 ) \
  || { cat "$DIR/zilf.log"; exit 1; }
STORY=$(ls "$DIR/$GIOCO".z[0-9])

# Si tolgono la riga con release e numero di serie (cambia a ogni build) e la
# riga di stato, che in v3 la scrive l'interprete e in v5 il gioco.
"$LANTERNA" "$STORY" --script "test/$GIOCO-soluzione.txt" --seed $SEME \
  --save-dir "$DIR" > "$DIR/uscita-completa.txt"
grep -v -e '^Release ' -e '^Versione [0-9]' -e '^\[.*\(Punti\|Score\):' "$DIR/uscita-completa.txt" \
  > "$DIR/uscita.txt" || true

if [ -n "$AGGIORNA" ]; then
  cp "$DIR/uscita.txt" "$ATTESO"
  echo "aggiornato $ATTESO"
fi
# Il punteggio massimo: 350 in Zork I, 400 in Zork II, 7 in Zork III. Zork I lo
# scrive con "is", Zork II (che chiude da solo la partita) con "would be"; Zork
# III lo chiama "potential", con una frase sua.
case "$GIOCO" in zork2) MAX=400 ;; zork3) MAX=7 ;; *) MAX=350 ;; esac
grep -q -e "Your score \(is\|would be\) $MAX (total of $MAX points)" \
        -e "punteggio \(è\|sarebbe\) $MAX (su un totale di $MAX punti)" \
        -e "Your potential is $MAX of a possible $MAX," \
        -e "potenziale è $MAX su un massimo di $MAX," "$DIR/uscita.txt" \
  || { echo "ERRORE: la soluzione non arriva a $MAX punti"; exit 1; }
# In Zork III i 7 punti si prendono anche senza finire il gioco: si controlla
# di essere arrivati alla Tesoreria.
if [ "$GIOCO" = zork3 ]; then
  grep -q -e "^Treasury of Zork" -e "^Tesoreria di Zork" "$DIR/uscita.txt" \
    || { echo "ERRORE: la soluzione non arriva alla fine"; exit 1; }
fi
diff -u "$ATTESO" "$DIR/uscita.txt" > "$DIR/differenze.txt" \
  || { echo "ERRORE: l'output è cambiato, vedi $DIR/differenze.txt"; exit 1; }
echo "ok: $GIOCO $VER ($STORY) arriva a $MAX punti e l'output è quello atteso"

# In v5 c'è anche la soluzione con i comandi in italiano: è la stessa partita,
# quindi le risposte devono essere identiche a quelle in inglese.
IT="test/$GIOCO-soluzione-it.txt"
if [ "$VER" = v5 ] && [ -f "$IT" ]; then
  "$LANTERNA" "$STORY" --script "$IT" --seed $SEME --save-dir "$DIR" \
    > "$DIR/uscita-it.txt"
  sed 's/^>.*/>/' "$DIR/uscita-completa.txt" > "$DIR/risposte-en.txt"
  sed 's/^>.*/>/' "$DIR/uscita-it.txt" > "$DIR/risposte-it.txt"
  diff -u "$DIR/risposte-en.txt" "$DIR/risposte-it.txt" > "$DIR/differenze-it.txt" \
    || { echo "ERRORE: la soluzione italiana va diversamente, vedi $DIR/differenze-it.txt"; exit 1; }
  echo "ok: $GIOCO $VER, la soluzione in italiano dà le stesse risposte"
fi

# In v5, l'elenco degli oggetti con articoli e desinenze ($oggetti).
OGG="test/attesi/$GIOCO-oggetti.txt"
if [ "$VER" = v5 ]; then
  printf '$oggetti
' > "$DIR/oggetti-script.txt"
  "$LANTERNA" "$STORY" --script "$DIR/oggetti-script.txt" | grep ' / '     | grep -v -e '^Release ' -e '^Versione [0-9]' > "$DIR/oggetti.txt" || true
  [ -n "$AGGIORNA" ] && cp "$DIR/oggetti.txt" "$OGG" && echo "aggiornato $OGG"
  diff -u "$OGG" "$DIR/oggetti.txt" > "$DIR/differenze-oggetti.txt"     || { echo "ERRORE: nomi o articoli cambiati, vedi $DIR/differenze-oggetti.txt"; exit 1; }
  echo "ok: $GIOCO $VER, nomi e articoli degli oggetti come attesi"
fi
