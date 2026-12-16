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
   FIN obj    o a i e          (Pres<FIN> -> Presa, apert<FIN> -> aperta)
   IS obj     è / sono
 E la routine SP per le altre forme: <SP ,OBJ \"ha\" \"hanno\">."

<VERSION? (ZIP) (T

<PROPDEF ARTICOLO 0>

;"Nome originale da mostrare fra parentesi la prima volta che si vede
  l'oggetto e nell'inventario: (ORIGINALE "Skeleton Key")."
<PROPDEF ORIGINALE 0>

<ROUTINE NOME-ORIGINALE (OBJ "AUX" STR)
	<COND (<AND <SET STR <GETP .OBJ ,P?ORIGINALE>>
		    <OR <NOT <FSET? .OBJ ,TOUCHBIT>> <IN? .OBJ ,WINNER>>>
	       <TELL " (" .STR ")">)>>

;"Forma singolare o plurale secondo l'oggetto: <SP ,OBJ \"ha\" \"hanno\">."
<ROUTINE SP (OBJ S P) <COND (<FSET? .OBJ ,PLURALBIT> .P) (T .S)>>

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

;"Indeterminativo: un uno una un'; al plurale e per i nomi non numerabili
  (MASSABIT: acqua, sabbia) il partitivo: dei degli delle, dell' della.
  CAP = maiuscola."
<ROUTINE A-NOME (OBJ "OPT" (CAP <>) "AUX" (C <ART-CODICE .OBJ>))
	<COND (<AND <FSET? .OBJ ,MASSABIT> <NOT <FSET? .OBJ ,PLURALBIT>>>
	       <COND (.CAP <PRINTC 68>) (T <PRINTC 100>)>	;"D d"
	       <COND (<EQUAL? .C ,ART-L> <PRINTI "ell'">)
		     (<EQUAL? .C ,ART-LA> <PRINTI "ella ">)
		     (<EQUAL? .C ,ART-LO> <PRINTI "ello ">)
		     (T <PRINTI "el ">)>)
	      (<FSET? .OBJ ,PLURALBIT>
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

"Domande del parser. Il parser inglese ristampa il verbo scritto dal
 giocatore (What do you want to take?); in italiano serve l'infinito
 (Cosa vuoi prendere?), che si cerca per azione. Per alcune azioni c'è la
 domanda intera (Su cosa vuoi salire?)."

<CONSTANT INFINITI
	<PLTABLE V?ALARM "svegliare" V?ANSWER "rispondere" V?ATTACK "attaccare"
		 V?BLAST "far saltare" V?BREATHE "soffiare" V?BRUSH "spazzolare"
		 V?BURN "bruciare" V?CLIMB-FOO "scalare" V?CLOSE "chiudere"
		 V?COMMAND "comandare" V?COUNT "contare" V?CROSS "attraversare"
		 V?CURSES "maledire" V?CUT "tagliare" V?DEFLATE "sgonfiare"
		 V?DIG "scavare" V?DISENCHANT "disincantare" V?DRINK "bere"
		 V?DROP "lasciare" V?EAT "mangiare" V?ENCHANT "incantare"
		 V?EXAMINE "esaminare" V?EXORCISE "esorcizzare" V?FILL "riempire"
		 V?FIND "trovare" V?FOLLOW "seguire" V?GIVE "dare" V?SGIVE "dare"
		 V?HATCH "covare" V?HELLO "salutare" V?INFLATE "gonfiare"
		 V?KICK "prendere a calci" V?KISS "baciare" V?LAMP-OFF "spegnere"
		 V?LAMP-ON "accendere" V?LAUNCH "varare" V?LEAP "saltare"
		 V?LEAVE "lasciare" V?LISTEN "ascoltare" V?LOCK "chiudere a chiave"
		 V?LOOK "guardare" V?LOWER "abbassare" V?MAKE "fare"
		 V?MELT "sciogliere" V?MOVE "spostare" V?MUNG "distruggere"
		 V?OIL "lubrificare" V?OPEN "aprire" V?OVERBOARD "gettare fuori bordo"
		 V?PICK "scassinare" V?PLAY "suonare" V?PLUG "tappare"
		 V?POUR-ON "versare" V?PUMP "gonfiare" V?PUSH "spingere"
		 V?PUSH-TO "spingere" V?PUT "mettere" V?PUT-BEHIND "mettere"
		 V?PUT-ON "mettere" V?PUT-UNDER "mettere" V?RAISE "sollevare"
		 V?RAPE "molestare" V?READ "leggere" V?READ-PAGE "leggere"
		 V?RING "suonare" V?RUB "toccare" V?SAY "dire" V?SEARCH "perquisire"
		 V?SHAKE "scuotere" V?SMELL "annusare" V?SPIN "far girare"
		 V?SPRAY "spruzzare" V?SSPRAY "spruzzare" V?SQUEEZE "stringere"
		 V?STAB "pugnalare" V?STRIKE "colpire" V?SWING "brandire"
		 V?SWIM "attraversare a nuoto" V?TAKE "prendere" V?THROW "lanciare"
		 V?THROW-OFF "lanciare" V?TIE "legare" V?TIE-UP "legare"
		 V?TURN "girare" V?UNLOCK "aprire" V?UNTIE "slegare"
		 V?WAVE "agitare" V?WEAR "indossare" V?WIND "caricare">>

<CONSTANT DOMANDE
	<PLTABLE V?TELL "Con chi vuoi parlare" V?REPLY "A chi vuoi rispondere"
		 V?BOARD "Su cosa vuoi salire" V?CLIMB-ON "Su cosa vuoi salire"
		 V?CLIMB-UP "Su cosa vuoi salire" V?SALI-SU "Su cosa vuoi salire"
		 V?CLIMB-DOWN "Da dove vuoi scendere"
		 V?DISEMBARK "Da cosa vuoi scendere" V?SCENDI-DA "Da cosa vuoi scendere"
		 V?ENTER "Dove vuoi entrare" V?THROUGH "Dove vuoi passare"
		 V?EXIT "Da dove vuoi uscire" V?WALK "Dove vuoi andare"
		 V?WALK-TO "Dove vuoi andare" V?WALK-AROUND "Intorno a cosa vuoi girare"
		 V?KNOCK "Dove vuoi bussare" V?LEAN-ON "A cosa vuoi appoggiarti"
		 V?LOOK-INSIDE "Dentro cosa vuoi guardare"
		 V?LOOK-UNDER "Sotto cosa vuoi guardare"
		 V?LOOK-BEHIND "Dietro cosa vuoi guardare"
		 V?LOOK-ON "Sopra cosa vuoi guardare" V?DRINK-FROM "Da cosa vuoi bere"
		 V?SEND "Chi vuoi mandare a chiamare" V?STAND "Dove vuoi alzarti">>

;"Cerca l'azione A in una tabella di coppie: la stringa, o falso."
<ROUTINE CERCA-AZIONE (TBL A "AUX" (I 1) (N <GET .TBL 0>))
	<REPEAT ()
		<COND (<G? .I .N> <RFALSE>)
		      (<EQUAL? <GET .TBL .I> .A> <RETURN <GET .TBL <+ .I 1>>>)>
		<SET I <+ .I 2>>>>

<ROUTINE STAMPA-INFINITO (A "AUX" S)
	<COND (<SET S <CERCA-AZIONE ,INFINITI .A>> <PRINT .S>)
	      (T <PRINTI "fare">)>>

;"Preposizioni: maiuscola per le domande, prefisso e preposizione
  articolata per gli oggetti (99 = solo l'articolo):
  (con la lanterna), (nella teca), (intorno al tavolo)."
<CONSTANT PREPOSIZIONI
	<PLTABLE PR?WITH "Con" "con " 99   PR?IN "In" 0 21   PR?ON "Su" 0 28
		 PR?TO "A" 0 7   PR?AT "A" 0 7   PR?FROM "Da" 0 14
		 PR?OFF "Da" 0 14   PR?OUT "Fuori da" "fuori " 14
		 PR?UNDER "Sotto" "sotto " 99   PR?BEHIND "Dietro" "dietro " 99
		 PR?OVER "Sopra" "sopra " 99   PR?ACROSS "Attraverso" "attraverso " 99
		 PR?AROUND "Intorno a" "intorno " 7   PR?FOR "Per" "per " 99
		 PR?UP "Su per" "su per " 99   PR?DOWN "Giù per" "giù per " 99
		 PR?ABOUT "Di" 0 0   PR?AWAY "Via da" "via " 14>>

<ROUTINE CERCA-PREP (PREP "AUX" (I 1) (N <GET ,PREPOSIZIONI 0>))
	<REPEAT ()
		<COND (<G? .I .N> <RFALSE>)
		      (<EQUAL? <GET ,PREPOSIZIONI .I> .PREP> <RETURN .I>)>
		<SET I <+ .I 4>>>>

;"Preposizione + oggetto: nella teca, con la lanterna."
<ROUTINE PREP-OGG (PREP OBJ "AUX" (I <CERCA-PREP .PREP>) P C)
	<COND (<ZERO? .I> <THE-NOME .OBJ> <RTRUE>)>
	<COND (<SET P <GET ,PREPOSIZIONI <+ .I 2>>> <PRINT .P>)>
	<SET C <GET ,PREPOSIZIONI <+ .I 3>>>
	<COND (<EQUAL? .C 99> <THE-NOME .OBJ>)
	      (T <PREP-NOME .C .OBJ>)>>

;"La domanda per l'oggetto che manca. SYN è la sintassi scelta, IND? vero
  se manca l'oggetto indiretto (Con cosa vuoi uccidere il troll?)."
<ROUTINE DOMANDA-ORFANA (SYN IND? "AUX" (A <GETB .SYN ,P-SACTION>) S I CHI?)
	<COND (<AND <NOT .IND?> <SET S <CERCA-AZIONE ,DOMANDE .A>>>
	       <PRINT .S>
	       <RTRUE>)>
	<SET CHI? <EQUAL? <GETB .SYN <COND (.IND? ,P-SFWIM2) (T ,P-SFWIM1)>>
			  ,ACTORBIT>>
	<COND (<AND .IND? <SET I <CERCA-PREP <GETB .SYN ,P-SPREP2>>>>
	       <PRINT <GET ,PREPOSIZIONI <+ .I 1>>>
	       <COND (.CHI? <TELL " chi">) (T <TELL " cosa">)>)
	      (.CHI? <TELL "Chi">)
	      (T <TELL "Cosa">)>
	<TELL " vuoi ">
	<STAMPA-INFINITO .A>
	<COND (.IND? <TELL " "> <ARTICOLO-SCRITTO> <THING-PRINT T>)>>

;"Il parser salta gli articoli prima del nome: per ristampare la frase del
  giocatore (uccidi il troll) si guarda la parola prima del nome."
<ROUTINE ARTICOLO-SCRITTO ("AUX" (BEG <GET ,P-ITBL ,P-NC1>) W)
	<COND (<ZERO? .BEG> <RFALSE>)>
	<SET W <GET <- .BEG 4> 0>>
	<COND (<EQUAL? .W ,W?IL ,W?LO ,W?LA ,W?GLI>
	       <PRINTB .W> <TELL " ">)
	      (<EQUAL? .W ,W?LE ,W?UN ,W?UNO ,W?UNA>
	       <PRINTB .W> <TELL " ">)
	      (<EQUAL? .W ,W?L\' ,W?UN\'>
	       <PRINTB .W>)>>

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


;"AIUTO: come si scrivono i comandi (nessun indizio sulla soluzione)."
<ROUTINE V-AIUTO ()
	<TELL CR
"Come si gioca: scrivi cosa vuoi fare, in italiano, e premi Invio. Per esempio APRI LA CASSETTA, PRENDI LA LANTERNA, METTI LA SPADA NELLA TECA. Vanno bene anche i comandi in inglese." CR CR
"Per muoverti scrivi la direzione: NORD, SUD, EST, OVEST (o solo N, S, E, O), NE, NO, SE, SO, SU, GIÙ, ENTRA, ESCI, oppure VAI A NORD." CR CR
"Per guardarti intorno: GUARDA (o L), ESAMINA LA SPADA (o X SPADA), LEGGI IL VOLANTINO, INVENTARIO (o I)." CR CR
"Con gli oggetti: PRENDI, LASCIA, APRI, CHIUDI, METTI ... NEL/SUL, DAI ... A, ACCENDI, SPEGNI." CR CR
"Altre azioni: ATTACCA IL TROLL CON LA SPADA, LEGA, SPINGI, GIRA, SALI, ASPETTA (o Z)." CR CR
"Più cose insieme: PRENDI TUTTO, PRENDI TUTTO TRANNE LA CORDA, APRI LA PORTA E VAI A NORD." CR CR
"La partita: SALVA, CARICA, RICOMINCIA, FINE, PUNTEGGIO, ANCORA (o G) per ripetere l'ultimo comando." CR>>

;"APRI LA PORTA CON LA CHIAVE: con una chiave (un oggetto che fra i sinonimi
  ha KEY) e qualcosa di chiuso, prima si sblocca e poi, se serve, si apre.
  Nell'originale OPEN ... WITH apriva soltanto, e una porta chiusa a chiave
  restava chiusa."
<ROUTINE PRE-APRI-CON ("AUX" S)
	<COND (<AND ,PRSI
		    <NOT <FSET? ,PRSO ,OPENBIT>>
		    <SET S <GETPT ,PRSI ,P?SYNONYM>>
		    <OBJLIST-MEMQ ,W?KEY .S>>
	       <PERFORM ,V?UNLOCK ,PRSO ,PRSI>
	       <COND (<NOT <FSET? ,PRSO ,OPENBIT>>
		      <PERFORM ,V?OPEN ,PRSO>)>
	       <RTRUE>)>>

)>
