"ITALIANO - Progetto Lanterna (MIT, (c) 2026 Cristian Castellari)

 Articoli, preposizioni articolate e desinenze per i messaggi in italiano.
 Solo v5. Vedi docs/PARSER.md, paragrafo 6.

 Ogni oggetto dichiara genere e numero con i flag FEMBIT e PLURALBIT
 (maschile singolare se non ne ha). L'articolo si ricava dalle prime lettere
 del nome (DESC), che si legge stampandolo in una tabella (stream 3); un
 oggetto può imporlo con la proprietà ARTICOLO (codice + 1, vedi sotto).

 Nei TELL (token aggiunti alla macro TELL di gmacros.zil):
   THE obj    la lanterna      CTHE obj   La lanterna
   A obj      una lanterna     CA obj     Una lanterna
   DEL obj    della lanterna   (anche AL, DAL, NEL, SUL)
   FIN obj    o a i e          (Pres<FIN> -> Presa, apert<FIN> -> aperta)"

<VERSION? (ZIP) (T

<PROPDEF ARTICOLO 0>

;"Codici: 0 il, 1 lo, 2 la, 3 l' (sing.), 4 i, 5 gli, 6 le, 7 nessuno
  (te stesso: ARTICOLO 8)."
<CONSTANT ART-IL 0>
<CONSTANT ART-LO 1>
<CONSTANT ART-LA 2>
<CONSTANT ART-L 3>
<CONSTANT ART-I 4>
<CONSTANT ART-GLI 5>
<CONSTANT ART-LE 6>
<CONSTANT ART-NO 7>

<CONSTANT ART-DET-TBL <TABLE "il" "lo" "la" "l'" "i" "gli" "le">>
<CONSTANT ART-CDET-TBL <TABLE "Il" "Lo" "La" "L'" "I" "Gli" "Le">>
<CONSTANT ART-PREP-TBL
	<TABLE "del" "dello" "della" "dell'" "dei" "degli" "delle"
	       "al" "allo" "alla" "all'" "ai" "agli" "alle"
	       "dal" "dallo" "dalla" "dall'" "dai" "dagli" "dalle"
	       "nel" "nello" "nella" "nell'" "nei" "negli" "nelle"
	       "sul" "sullo" "sulla" "sull'" "sui" "sugli" "sulle">>
<CONSTANT PREP-SOLA-TBL <TABLE "di" 0 0 0 0 0 0 "a" 0 0 0 0 0 0 "da" 0 0 0 0 0 0
			      "in" 0 0 0 0 0 0 "su">>
<CONSTANT PREP-DI 0>
<CONSTANT PREP-A 7>
<CONSTANT PREP-DA 14>
<CONSTANT PREP-IN 21>
<CONSTANT PREP-SU 28>

;"Il nome stampato: parola 0 = lunghezza, poi i caratteri."
<GLOBAL NOME-BUF <ITABLE 64 0>>

<ROUTINE NOME-IN-BUF (OBJ)
	<DIROUT 3 ,NOME-BUF>
	<PRINTD .OBJ>
	<DIROUT -3>>

;"Carattere I del nome (da 0), in minuscolo e senza accento; 0 se manca."
<ROUTINE NOME-CAR (I "AUX" C)
	<COND (<NOT <L? .I <GET ,NOME-BUF 0>>> <RFALSE>)>
	<SET C <GETB ,NOME-BUF <+ .I 2>>>
	<COND (<AND <G? .C 64> <L? .C 91>> <SET C <+ .C 32>>)
	      (<AND <G? .C 154> <L? .C 224>
		    <NOT <ZERO? <GETB ,NORM-ACCENTI <- .C 155>>>>>
	       <SET C <GETB ,NORM-ACCENTI <- .C 155>>>)>
	.C>

<ROUTINE VOCALE? (C) <EQUAL? .C 97 101 105 111 117>>	;"a e i o u"

;"Le parole che vogliono lo/gli/uno: s + consonante, z, x, y, gn, ps, pn."
<ROUTINE LO? ("AUX" (C1 <NOME-CAR 0>) (C2 <NOME-CAR 1>))
	<COND (<EQUAL? .C1 122 120 121> <RTRUE>)		;"z x y"
	      (<AND <EQUAL? .C1 115> .C2 <NOT <VOCALE? .C2>>> <RTRUE>) ;"s+cons"
	      (<AND <EQUAL? .C1 103> <EQUAL? .C2 110>> <RTRUE>)	;"gn"
	      (<AND <EQUAL? .C1 112> <EQUAL? .C2 115 110>> <RTRUE>)>> ;"ps pn"

<ROUTINE ART-CODICE (OBJ "AUX" P V)
	<COND (<SET P <GETP .OBJ ,P?ARTICOLO>> <RETURN <- .P 1>>)>
	<NOME-IN-BUF .OBJ>
	<SET V <VOCALE? <NOME-CAR 0>>>
	<COND (<FSET? .OBJ ,FEMBIT>
	       <COND (<FSET? .OBJ ,PLURALBIT> ,ART-LE)
		     (.V ,ART-L)
		     (T ,ART-LA)>)
	      (<FSET? .OBJ ,PLURALBIT>
	       <COND (<OR .V <LO?>> ,ART-GLI) (T ,ART-I)>)
	      (.V ,ART-L)
	      (<LO?> ,ART-LO)
	      (T ,ART-IL)>>

;"Stampa un articolo o una preposizione articolata, con lo spazio dopo se
  non finisce con l'apostrofo."
<ROUTINE STAMPA-ART (STR COD)
	<PRINT .STR>
	<COND (<NOT <EQUAL? .COD ,ART-L>> <PRINTC 32>)>>

<ROUTINE THE-NOME (OBJ "AUX" (C <ART-CODICE .OBJ>))
	<COND (<NOT <EQUAL? .C ,ART-NO>> <STAMPA-ART <GET ,ART-DET-TBL .C> .C>)>
	<PRINTD .OBJ>>

<ROUTINE CTHE-NOME (OBJ "AUX" (C <ART-CODICE .OBJ>))
	<COND (<EQUAL? .C ,ART-NO> <MAIUSCOLO .OBJ>)
	      (T <STAMPA-ART <GET ,ART-CDET-TBL .C> .C> <PRINTD .OBJ>)>>

;"Il nome con la prima lettera maiuscola (per gli oggetti senza articolo)."
<ROUTINE MAIUSCOLO (OBJ "AUX" (I 1) C (N 0))
	<NOME-IN-BUF .OBJ>
	<SET N <GET ,NOME-BUF 0>>
	<COND (<ZERO? .N> <RTRUE>)>
	<SET C <GETB ,NOME-BUF 2>>
	<COND (<AND <G? .C 96> <L? .C 123>> <SET C <- .C 32>>)>
	<PRINTC .C>
	<REPEAT ()
		<COND (<NOT <L? .I .N>> <RETURN>)>
		<PRINTC <GETB ,NOME-BUF <+ .I 2>>>
		<SET I <+ .I 1>>>>

<ROUTINE PREP-NOME (PREP OBJ "AUX" (C <ART-CODICE .OBJ>))
	<COND (<EQUAL? .C ,ART-NO>
	       <PRINT <GET ,PREP-SOLA-TBL .PREP>>
	       <PRINTC 32>)
	      (T <STAMPA-ART <GET ,ART-PREP-TBL <+ .PREP .C>> .C>)>
	<PRINTD .OBJ>>

;"Indeterminativo: un uno una un'; al plurale il partitivo (dei, degli,
  delle). CAP = maiuscola."
<ROUTINE A-NOME (OBJ "OPT" (CAP <>) "AUX" (C <ART-CODICE .OBJ>))
	<COND (<FSET? .OBJ ,PLURALBIT>
	       <COND (.CAP <PRINTC 68>) (T <PRINTC 100>)>	;"D d"
	       <COND (<EQUAL? .C ,ART-LE> <PRINTI "elle ">)
		     (<EQUAL? .C ,ART-GLI> <PRINTI "egli ">)
		     (T <PRINTI "ei ">)>)
	      (<EQUAL? .C ,ART-NO>
	       <COND (.CAP <MAIUSCOLO .OBJ> <RTRUE>)>)
	      (<FSET? .OBJ ,FEMBIT>
	       <COND (<EQUAL? .C ,ART-L>
		      <COND (.CAP <PRINTI "Un'">) (T <PRINTI "un'">)>)
		     (.CAP <PRINTI "Una ">)
		     (T <PRINTI "una ">)>)
	      (<EQUAL? .C ,ART-LO>
	       <COND (.CAP <PRINTI "Uno ">) (T <PRINTI "uno ">)>)
	      (.CAP <PRINTI "Un ">)
	      (T <PRINTI "un ">)>
	<PRINTD .OBJ>>

<ROUTINE FIN (OBJ)
	<COND (<FSET? .OBJ ,FEMBIT>
	       <COND (<FSET? .OBJ ,PLURALBIT> <PRINTC 101>) (T <PRINTC 97>)>)
	      (<FSET? .OBJ ,PLURALBIT> <PRINTC 105>)
	      (T <PRINTC 111>)>>

"$OGGETTI: elenca gli oggetti (non le stanze) con articoli e desinenze, per
 controllare nomi e generi. Va in test/attesi/zork1-oggetti.txt."

;"Gli oggetti finiscono dove comincia la prima tabella delle proprietà:
  ogni voce (v5) è lunga 14 byte e la parola 6 punta alle proprietà."
<ROUTINE V-OGGETTI ("AUX" (O 1) (TBL <+ <GET 0 5> 126>) (MINP 32767) E)
	<REPEAT ()
		<SET E <+ .TBL <* <- .O 1> 14>>>
		<COND (<NOT <L? .E .MINP>> <RETURN>)>
		<COND (<L? <GET .E 6> .MINP> <SET MINP <GET .E 6>>)>
		<COND (<AND <NOT <IN? .O ,ROOMS>>
			    <NOT <EQUAL? .O ,ROOMS ,GLOBAL-OBJECTS ,LOCAL-GLOBALS>>
			    <NOT <EQUAL? .O ,PSEUDO-OBJECT>>>
		       <TELL CTHE .O " / " A .O " / " NEL .O " / "
			     DAL .O " / apert" FIN .O CR>)>
		<SET O <+ .O 1>>>>

)>
