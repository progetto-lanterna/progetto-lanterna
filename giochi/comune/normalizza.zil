"NORMALIZZA - Progetto Lanterna (MIT, (c) 2026 Cristian Castellari)

 Prepara l'input italiano prima che lo analizzi il parser di Zork.
 Funziona solo in v5, dove il gioco può ridividere la riga in parole (LEX).
 Vedi docs/PARSER.md, paragrafo 3.

 1. Sul testo: lettere accentate -> lettera semplice; dopo un apostrofo si
    aggiunge uno spazio (l'ascia -> l' ascia); i trattini spariscono
    (nord-est -> nordest). Poi si rifà la divisione in parole.
 1b. Le parole di troppo e le frasi fatte del parlato (vorrei aprire, per
    favore, cosa c'è nella cassetta?) diventano comandi.
 2. Sulle parole sconosciute: un pronome attaccato al verbo diventa una
    parola a parte (prendilo -> prendi it, accenderla -> accendere it).
 3. Sulle parole note: lo/la/li/le in fondo alla frase, o prima di una
    preposizione, sono pronomi (prendi la -> prendi it); 'i' dopo la prima
    parola è un articolo, non INVENTORY."

<VERSION? (ZIP) (T

<CONSTANT NORM-MAX 120>

;"Testo di lavoro (formato v5: byte 0 = massimo, byte 1 = lunghezza, poi i
  caratteri) e una lexv piccola per cercare una parola nel dizionario."
<GLOBAL NORM-BUF <ITABLE 122 (BYTE) 0>>
<GLOBAL NORM-LEX <ITABLE 2 (LEXV) 0 #BYTE 0 #BYTE 0>>

;"Lettera semplice per i caratteri ZSCII 155-223 della tabella Unicode
  predefinita; 0 = carattere lasciato com'è."
<CONSTANT NORM-ACCENTI
	<TABLE (BYTE)
	       97 111 117  97 111 117   0   0   0 101 105 121 101 105  ;"155-168"
	       97 101 105 111 117 121  97 101 105 111 117 121           ;"169-180"
	       97 101 105 111 117  97 101 105 111 117                   ;"181-190 à..Ù"
	       97 101 105 111 117  97 101 105 111 117                   ;"191-200"
	       97  97 111 111  97 110 111  97 110 111                   ;"201-210"
	        0   0  99  99   0   0   0   0   0   0   0   0   0>>     ;"211-223"

<ROUTINE NORMALIZZA (BUF LEX "AUX" (LEN <GETB .BUF 1>) (I 0) (J 0) C
				   (CAMBIATO <>))
	<REPEAT ()
		<COND (<NOT <L? .I .LEN>> <RETURN>)>
		<SET C <GETB .BUF <+ .I 2>>>
		<SET I <+ .I 1>>
		<COND (<AND <G? .C 154> <L? .C 224>
			    <NOT <ZERO? <GETB ,NORM-ACCENTI <- .C 155>>>>>
		       <SET C <GETB ,NORM-ACCENTI <- .C 155>>>
		       <SET CAMBIATO T>)>
		<COND (<EQUAL? .C 63 33>		;"? e !: spazio"
		       <SET C 32>
		       <SET CAMBIATO T>)>
		<COND (<EQUAL? .C 45>			;"trattino: via"
		       <SET CAMBIATO T>)
		      (<L? .J ,NORM-MAX>
		       <PUTB ,NORM-BUF <+ .J 2> .C>
		       <SET J <+ .J 1>>
		       <COND (<AND <EQUAL? .C 39>	;"apostrofo"
				   <L? .I .LEN>
				   <NOT <EQUAL? <GETB .BUF <+ .I 2>> 32>>
				   <L? .J ,NORM-MAX>>
			      <PUTB ,NORM-BUF <+ .J 2> 32>
			      <SET J <+ .J 1>>
			      <SET CAMBIATO T>)>)>>
	<COND (.CAMBIATO
	       <SET I 0>
	       <REPEAT ()
		       <COND (<NOT <L? .I .J>> <RETURN>)>
		       <PUTB .BUF <+ .I 2> <GETB ,NORM-BUF <+ .I 2>>>
		       <SET I <+ .I 1>>>
	       <PUTB .BUF 1 .J>
	       <LEX .BUF .LEX>)>
	<PAROLE-IN-PIU .LEX>
	<FRASI-FATTE .LEX>
	<ENCLITICHE .BUF .LEX>
	<PRONOMI .LEX>>

"Come si parla davvero. PAROLE-IN-PIU, su tutta la riga:
   vorrei voglio posso devo potrei   via, all'inizio di un comando
   per favore, per piacere           via, con la virgola che li separa
   ed, ad                            come 'e' e 'a'
   butta X, butta via X              lascia X, se non si dice dove o a chi
                                     (THROW da solo il parser lo tira
                                     addosso a te stesso)
   intorno alla casa                 intorno casa
 FRASI-FATTE, solo all'inizio della riga:
   dove sono, dove mi trovo          guarda
   dov'è X, dove sono X              trova X
   cosa c'è (nella cassetta)         guarda (nella cassetta)
   cosa posso (devo) fare            aiuto
   dai un'occhiata (alla casa)       guarda (casa)
   torna indietro, torna a nord      indietro, vai a nord
   gira intorno a X                  vai intorno a X"

<ROUTINE PAROLE-IN-PIU (LEX "AUX" (K 0) N W NW PW)
	<REPEAT ()
		<SET N <GETB .LEX 1>>
		<COND (<NOT <L? .K .N>> <RETURN>)>
		<SET W <VOCE-LEX .LEX .K>>
		<SET NW <VOCE-LEX .LEX <+ .K 1>>>
		<SET PW <VOCE-LEX .LEX <- .K 1>>>
		<COND (<AND <EQUAL? .W ,W?PER>
			    <EQUAL? .NW ,W?FAVORE ,W?PIACERE>>
		       <TOGLI-VOCE .LEX .K>
		       <TOGLI-VOCE .LEX .K>
		       <SET NW <VOCE-LEX .LEX .K>>
		       <COND (<AND <EQUAL? .PW ,W?COMMA>
				   <OR <NOT <L? .K <GETB .LEX 1>>>
				       <EQUAL? .NW ,W?COMMA ,W?PERIOD>>>
			      <SET K <- .K 1>>
			      <TOGLI-VOCE .LEX .K>)
			     (<AND <ZERO? .K> <EQUAL? .NW ,W?COMMA>>
			      <TOGLI-VOCE .LEX 0>)>)
		      (<AND <L? <+ .K 1> .N>
			    <OR <EQUAL? .W ,W?VORREI ,W?VOGLIO ,W?POSSO>
				<EQUAL? .W ,W?DEVO ,W?POTREI>>
			    <OR <ZERO? .K>
				<EQUAL? .PW ,W?COMMA ,W?PERIOD ,W?THEN>
				<EQUAL? .PW ,W?POI ,W?E ,W?AND>>>
		       <TOGLI-VOCE .LEX .K>)
		      (<AND <EQUAL? .W ,W?VIA>
			    <G? .K 0>
			    <EQUAL? <AZIONE-PRIMA .LEX .K> ,ACT?THROW>>
		       <TOGLI-VOCE .LEX .K>
		       <REPEAT ()
			       <SET K <- .K 1>>
			       <COND (<TIPO? <VOCE-LEX .LEX .K> ,PS?VERB>
				      <PUT .LEX <+ 1 <* .K 2>> ,W?LASCIA>
				      <RETURN>)>>)
		      (T
		       <COND (<AND <EQUAL? .W ,W?BUTTA ,W?BUTTARE ,W?BUTTO>
				   <L? <+ .K 1> .N>
				   <NOT <CON-META? .LEX .K>>>
			      <PUT .LEX <+ 1 <* .K 2>> ,W?LASCIA>)
			     (<EQUAL? .W ,W?ED>
			      <PUT .LEX <+ 1 <* .K 2>> ,W?AND>)
			     (<EQUAL? .W ,W?AD>
			      <PUT .LEX <+ 1 <* .K 2>> ,W?A>)
			     (<AND <EQUAL? .W ,W?INTORNO ,W?ATTORNO>
				   <AL? .NW>>
			      <TOGLI-VOCE .LEX <+ .K 1>>)>
		       <SET K <+ .K 1>>)>>>

;"Dopo il verbo K, prima del comando successivo, c'è una preposizione?
  (butta la spada e l'ascia al troll)"
<ROUTINE CON-META? (LEX K "AUX" W (PW 0))
	<REPEAT ()
		<SET K <+ .K 1>>
		<COND (<NOT <L? .K <GETB .LEX 1>>> <RFALSE>)>
		<SET W <VOCE-LEX .LEX .K>>
		<COND (<OR <EQUAL? .W ,W?PERIOD ,W?THEN ,W?POI>
			   <AND <EQUAL? .PW ,W?E ,W?ED ,W?COMMA>
				<TIPO? .W ,PS?VERB>>>
		       <RFALSE>)
		      (<OR <TIPO? .W ,PS?PREPOSITION> <AL? .W>> <RTRUE>)>
		<SET PW .W>>>

<ROUTINE FRASI-FATTE (LEX "AUX" (N <GETB .LEX 1>) W A B)
	<COND (<L? .N 1> <RTRUE>)>
	<COND (<AND <EQUAL? <VOCE-LEX .LEX 0> ,W?CHE>
		    <EQUAL? <VOCE-LEX .LEX 1> ,W?COS\' ,W?COSA>>
	       <TOGLI-VOCE .LEX 0>			;"che cosa c'è -> cosa c'è"
	       <SET N <- .N 1>>)>
	<SET W <VOCE-LEX .LEX 0>>
	<SET A <VOCE-LEX .LEX 1>>
	<SET B <VOCE-LEX .LEX 2>>
	<COND (<EQUAL? .W ,W?COSA ,W?CHE>
	       <COND (<AND <EQUAL? .A ,W?C\'> <EQUAL? .B ,W?E ,W?E\'>>
		      <FRASE-FATTA .LEX ,W?GUARDA 2>)
		     (<AND <EQUAL? .N 3>
			   <EQUAL? .A ,W?POSSO ,W?DEVO>
			   <EQUAL? .B ,W?FARE>>
		      <FRASE-FATTA .LEX ,W?AIUTO 2>)>)
	      (<EQUAL? .W ,W?DOVE ,W?DOV\'>
	       <COND (<AND <EQUAL? .N 2> <EQUAL? .A ,W?SONO>>
		      <FRASE-FATTA .LEX ,W?GUARDA 1>)
		     (<AND <EQUAL? .N 3>
			   <EQUAL? .A ,W?MI>
			   <EQUAL? .B ,W?TROVO>>
		      <FRASE-FATTA .LEX ,W?GUARDA 2>)
		     (<AND <G? .N 2> <EQUAL? .A ,W?E ,W?E\' ,W?SONO>>
		      <FRASE-FATTA .LEX ,W?TROVA 1>)>)
	      (<AND <EQUAL? .W ,W?DAI ,W?DARE ,W?DO>
		    <EQUAL? .A ,W?UN\'>
		    <EQUAL? .B ,W?OCCHIATA>>
	       <FRASE-FATTA .LEX ,W?GUARDA 2>
	       <COND (<AL? <VOCE-LEX .LEX 1>> <TOGLI-VOCE .LEX 1>)>)
	      (<AND <EQUAL? .W ,W?VAI ,W?ANDARE ,W?VADO>
		    <EQUAL? .A ,W?INDIETRO>>
	       <TOGLI-VOCE .LEX 0>)
	      (<EQUAL? .W ,W?TORNA ,W?TORNARE ,W?TORNO>
	       <COND (<EQUAL? .A ,W?INDIETRO> <TOGLI-VOCE .LEX 0>)
		     (<EQUAL? .N 1> <PUT .LEX 1 ,W?INDIETRO>)
		     ;"la Grotta Colossale ha già il suo TORNA (TORNA-SUO)"
		     %<COND (<GASSIGNED? TORNA-SUO> '(T T))
			    (T '(T <PUT .LEX 1 ,W?VAI>))>>)
	      (<AND <EQUAL? .W ,W?GIRA ,W?GIRARE ,W?GIRO>
		    <EQUAL? .A ,W?INTORNO ,W?ATTORNO>>
	       <PUT .LEX 1 ,W?VAI>)>>

;"La prima parola diventa W e si tolgono le Q successive."
<ROUTINE FRASE-FATTA (LEX W Q)
	<PUT .LEX 1 .W>
	<REPEAT ()
		<TOGLI-VOCE .LEX 1>
		<COND (<DLESS? Q 1> <RTRUE>)>>>

;"La parola K della lexv, da 0; 0 se è sconosciuta o se non c'è."
<ROUTINE VOCE-LEX (LEX K)
	<COND (<OR <L? .K 0> <NOT <L? .K <GETB .LEX 1>>>> <RFALSE>)>
	<GET .LEX <+ 1 <* .K 2>>>>

<ROUTINE AL? (W)
	<COND (<ZERO? .W> <RFALSE>)>
	<OR <EQUAL? .W ,W?A ,W?AD ,W?AL>
	    <EQUAL? .W ,W?ALLO ,W?ALLA ,W?ALL\'>
	    <EQUAL? .W ,W?AI ,W?AGLI ,W?ALLE>>>

"Pronomi attaccati: per ogni parola sconosciuta che finisce in -lo -la -li
 -le -ne, se il resto è un verbo (o un infinito senza la 'e' finale) si
 divide in verbo + IT; con -mi in verbo + ME (dammi -> dai me)."

<GLOBAL NORM-VERBO <>>
<GLOBAL NORM-PRONOME <>>	;"IT (-lo -la...) o ME (-mi)"

<ROUTINE ENCLITICHE (BUF LEX "AUX" (K 0) N PTR)
	<REPEAT ()
		<SET N <GETB .LEX 1>>
		<COND (<NOT <L? .K .N>> <RETURN>)>
		<SET PTR <REST .LEX <+ 2 <* .K 4>>>>
		<COND (<AND <ZERO? <GET .PTR 0>>
			    <L? .N <GETB .LEX 0>>
			    <STACCA-PRONOME .BUF <GETB .PTR 2> <GETB .PTR 3>>>
		       <INSERISCI-IT .LEX .K>
		       <SET K <+ .K 1>>)>
		<SET K <+ .K 1>>>>

;"LEN e POS sono lunghezza e posizione della parola nel buffer. Se la
  parola è verbo + pronome, mette il verbo in NORM-VERBO e torna vero."
<ROUTINE STACCA-PRONOME (BUF LEN POS "AUX" C1 C2 (SLEN <- .LEN 2>) (I 0))
	<COND (<L? .SLEN 2> <RFALSE>)>
	<SET C1 <GETB .BUF <+ .POS .SLEN>>>
	<SET C2 <GETB .BUF <+ .POS .SLEN 1>>>
	<COND (<AND <EQUAL? .C1 109> <EQUAL? .C2 105>>		;"mi"
	       <SETG NORM-PRONOME ,W?ME>)
	      (<NOT <OR <AND <EQUAL? .C1 108>			;"l"
			     <EQUAL? .C2 111 97 105 101>>	;"o a i e"
			<AND <EQUAL? .C1 110> <EQUAL? .C2 101>>>>	;"ne"
	       <RFALSE>)
	      (T <SETG NORM-PRONOME ,W?IT>)>
	<REPEAT ()
		<COND (<NOT <L? .I .SLEN>> <RETURN>)>
		<PUTB ,NORM-BUF <+ .I 2> <GETB .BUF <+ .POS .I>>>
		<SET I <+ .I 1>>>
	<COND (<CERCA-VERBO .SLEN> <RTRUE>)
	      (<EQUAL? <GETB ,NORM-BUF <+ .SLEN 1>> 114>	;"...r: infinito"
	       <PUTB ,NORM-BUF <+ .SLEN 2> 101>		;"+ e"
	       <CERCA-VERBO <+ .SLEN 1>>)
	      (<AND <EQUAL? .SLEN 3>
		    <EQUAL? <GETB ,NORM-BUF 4> .C1>>
	       ;"consonante doppia dei monosillabi: dammi -> dai + me, dallo -> dai + it"
	       <PUTB ,NORM-BUF 4 105>				;"i"
	       <CERCA-VERBO 3>)>>

<ROUTINE CERCA-VERBO (LEN "AUX" W)
	<PUTB ,NORM-BUF 0 ,NORM-MAX>
	<PUTB ,NORM-BUF 1 .LEN>
	<LEX ,NORM-BUF ,NORM-LEX>
	<COND (<AND <G? <GETB ,NORM-LEX 1> 0>
		    <SET W <GET ,NORM-LEX 1>>
		    <WT? .W ,PS?VERB>>
	       <SETG NORM-VERBO .W>
	       <RTRUE>)>>

;"Divide la voce K della lexv in verbo (NORM-VERBO) + IT: sposta avanti di
  una posizione le voci successive. Il pronome occupa gli ultimi 2
  caratteri della parola, così i messaggi d'errore restano giusti."
<ROUTINE INSERISCI-IT (LEX K "AUX" (N <GETB .LEX 1>) (I .N) SRC DST LEN POS)
	<REPEAT ()
		<COND (<NOT <G? .I <+ .K 1>>> <RETURN>)>
		<SET SRC <REST .LEX <+ 2 <* <- .I 1> 4>>>>
		<SET DST <REST .LEX <+ 2 <* .I 4>>>>
		<PUT .DST 0 <GET .SRC 0>>
		<PUTB .DST 2 <GETB .SRC 2>>
		<PUTB .DST 3 <GETB .SRC 3>>
		<SET I <- .I 1>>>
	<SET SRC <REST .LEX <+ 2 <* .K 4>>>>
	<SET DST <REST .SRC 4>>
	<SET LEN <GETB .SRC 2>>
	<SET POS <GETB .SRC 3>>
	<PUT .SRC 0 ,NORM-VERBO>
	<PUTB .SRC 2 <- .LEN 2>>
	<PUT .DST 0 ,NORM-PRONOME>
	<PUTB .DST 2 2>
	<PUTB .DST 3 <+ .POS <- .LEN 2>>>
	<PUTB .LEX 1 <+ .N 1>>>

"Parole note con più ruoli. Si guarda la parola precedente (PW) e la
 successiva (NW):
   lo la li le  pronome (IT) in fondo o prima di una preposizione
   i            articolo (IL) dopo la prima parola, non INVENTORY
   e            EST all'inizio, dopo 'vai' o dopo una virgola; se no AND
   a verso      spariscono prima di una direzione (vai a nord); 'a' è TO
                se non segue un verbo o una preposizione (in inglese è
                l'articolo: take a lamp)
   su           ON se segue qualcosa (metti X su Y), se no UP (vai su)
   di del...    X di Y -> Y X: in italiano il nome è il primo, in ZIL
                l'ultimo (cassetta delle lettere -> lettere cassetta)
   aggettivi    dopo il nome passano prima (pulsante giallo -> giallo
                pulsante); se sono anche nomi, solo quando il primo non può
                essere un aggettivo (chiave scheletro -> scheletro chiave)
 Domande all'inizio: cos'è X, cosa è X, che cos'è X, chi è X, cosa sono
 X -> ESAMINA X (in inglese c'era già: what is X).
 E le parole di servizio: tutto -> ALL, tranne -> EXCEPT, poi -> THEN,
 ancora -> AGAIN, ops -> OOPS."

<ROUTINE PRONOMI (LEX "AUX" (K 0) N W NW PW)
	<REPEAT ()
		<SET N <GETB .LEX 1>>
		<COND (<NOT <L? .K .N>> <RETURN>)>
		<SET W <GET .LEX <+ 1 <* .K 2>>>>
		<COND (<L? <+ .K 1> .N> <SET NW <GET .LEX <+ 3 <* .K 2>>>>)
		      (T <SET NW 0>)>
		<COND (<G? .K 0> <SET PW <GET .LEX <- <* .K 2> 1>>>)
		      (T <SET PW 0>)>
		<COND (<EQUAL? .W ,W?TUTTO ,W?TUTTI ,W?TUTTE>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?ALL>)
		      (<EQUAL? .W ,W?TRANNE ,W?ECCETTO>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?EXCEPT>)
		      (<EQUAL? .W ,W?POI>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?THEN>)
		      (<EQUAL? .W ,W?ANCORA>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?AGAIN>)
		      (<EQUAL? .W ,W?OPS>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?OOPS>)
		      (<AND <ZERO? .K>
			    <EQUAL? .W ,W?CHE>
			    <EQUAL? .NW ,W?COS\' ,W?COSA>>
		       <TOGLI-VOCE .LEX .K>			;"che cos'è -> cos'è"
		       <SET K -1>)
		      (<AND <ZERO? .K>
			    <EQUAL? .W ,W?COS\' ,W?COSA ,W?CHI>
			    <EQUAL? .NW ,W?E ,W?E\' ,W?SONO>>
		       <PUT .LEX 1 ,W?ESAMINA>		;"cos'è X -> esamina X"
		       <TOGLI-VOCE .LEX 1>)
		      (<ZERO? .K>)
		      ;"Zork III: 'spingi la macchina sud' resta così (sud è la
			direzione); 'parete sud' e 'porta est' si scambiano"
		      %<COND (<==? ,ZORK-NUMBER 3>
			      '(<AND <TIPO? .W ,PS?OBJECT>
				     <TIPO? .NW ,PS?DIRECTION>
				     <NOT <EQUAL? .W ,W?WALL ,W?PARETE ,W?MURO>>
				     <NOT <EQUAL? .W ,W?DOOR ,W?PORTA>>>))
			     (T #SPLICE ())>
		      ;"E è anche EST, che in Zork II è un aggettivo: in 'la lanterna e la spada' è la congiunzione"
		      (<AND <TIPO? .W ,PS?OBJECT>
			    <TIPO? .NW ,PS?ADJECTIVE>
			    <NOT <EQUAL? .NW ,W?E>>
			    <OR <NOT <TIPO? .NW ,PS?OBJECT>>
				<NOT <TIPO? .W ,PS?ADJECTIVE>>>>
		       <SCAMBIA-VOCI .LEX .K <+ .K 1>>)
		      (<AND <EQUAL? .W ,W?LO ,W?LA ,W?LI ,W?LE>
			    <OR <ZERO? .NW>
				<EQUAL? .NW ,W?AND ,W?COMMA ,W?PERIOD ,W?THEN>
				<TIPO? .NW ,PS?PREPOSITION>>>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?IT>)
		      (<EQUAL? .W ,W?I>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?IL>)
		      (<EQUAL? .W ,W?E>
		       <COND (<OR <EQUAL? .PW ,W?COMMA ,W?PERIOD ,W?THEN>
				  <AND <TIPO? .PW ,PS?VERB>
				       <EQUAL? <WT? .PW ,PS?VERB ,P1?VERB>
					       ,ACT?WALK>>>)
			     (T <PUT .LEX <+ 1 <* .K 2>> ,W?AND>)>)
		      (<AND <EQUAL? .W ,W?A ,W?VERSO>
			    <TIPO? .NW ,PS?DIRECTION>>
		       <TOGLI-VOCE .LEX .K>
		       <SET K <- .K 1>>)
		      (<AND <EQUAL? .W ,W?A>
			    <NOT <TIPO? .PW ,PS?VERB>>
			    <NOT <TIPO? .PW ,PS?PREPOSITION>>
			    <NOT <EQUAL? .PW ,W?AND ,W?COMMA ,W?IS>>>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?TO>)
		      (<AND <EQUAL? .W ,W?SU>
			    ;"i numeri non sono nel dizionario: in Zork III 'su 776'"
			    %<COND (<==? ,ZORK-NUMBER 3> '<L? <+ .K 1> .N>)
				   (T '<NOT <ZERO? .NW>>)>
			    <NOT <EQUAL? .NW ,W?AND ,W?COMMA ,W?PERIOD ,W?THEN>>>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?ON>)
		      (<AND <DI? .W>
			    <NOT <ZERO? .NW>>
			    <TIPO? .PW ,PS?OBJECT>
			    <EQUAL? <AZIONE-PRIMA .LEX .K> ,ACT?FILL>>
		       <PUT .LEX <+ 1 <* .K 2>> ,W?WITH>)	;"riempi X d'acqua"
		      (<AND <DI? .W>
			    <NOT <ZERO? .NW>>
			    <TIPO? .PW ,PS?OBJECT>>
		       <SCAMBIA-DI .LEX .K>)>
		<SET K <+ .K 1>>>>

;"L'azione del verbo più vicino prima della voce K (0 se non c'è)."
<ROUTINE AZIONE-PRIMA (LEX K "AUX" W)
	<REPEAT ()
		<SET K <- .K 1>>
		<COND (<L? .K 0> <RFALSE>)>
		<SET W <GET .LEX <+ 1 <* .K 2>>>>
		<COND (<EQUAL? .W ,W?COMMA> <RFALSE>)
		      (<TIPO? .W ,PS?VERB>
		       <RETURN <WT? .W ,PS?VERB ,P1?VERB>>)>>>

<ROUTINE TIPO? (W PS)
	<COND (<ZERO? .W> <RFALSE>)
	      (<WT? .W .PS> <RTRUE>)>>

<ROUTINE DI? (W)
	<OR <EQUAL? .W ,W?DI ,W?DEL ,W?DELLO ,W?DELLA>
	    <EQUAL? .W ,W?DEI ,W?DEGLI ,W?DELLE>
	    <EQUAL? .W ,W?D\' ,W?DELL\'>>>

;"Voce K della lexv: toglie la voce e sposta indietro le successive."
<ROUTINE TOGLI-VOCE (LEX K "AUX" (N <GETB .LEX 1>) SRC DST)
	<REPEAT ()
		<COND (<NOT <L? <+ .K 1> .N>> <RETURN>)>
		<SET DST <REST .LEX <+ 2 <* .K 4>>>>
		<SET SRC <REST .DST 4>>
		<PUT .DST 0 <GET .SRC 0>>
		<PUTB .DST 2 <GETB .SRC 2>>
		<PUTB .DST 3 <GETB .SRC 3>>
		<SET K <+ .K 1>>>
	<PUTB .LEX 1 <- .N 1>>>

;"X DI Y (voci K-1, K, K+1) diventa Y X: si scambiano le voci K-1 e K+1 e
  si toglie il DI."
<ROUTINE SCAMBIA-DI (LEX K)
	<SCAMBIA-VOCI .LEX <- .K 1> <+ .K 1>>
	<TOGLI-VOCE .LEX .K>>

;"Scambia le voci A e B della lexv (parola, lunghezza e posizione)."
<ROUTINE SCAMBIA-VOCI (LEX A B "AUX" X Y W L P)
	<SET X <REST .LEX <+ 2 <* .A 4>>>>
	<SET Y <REST .LEX <+ 2 <* .B 4>>>>
	<SET W <GET .X 0>>
	<SET L <GETB .X 2>>
	<SET P <GETB .X 3>>
	<PUT .X 0 <GET .Y 0>>
	<PUTB .X 2 <GETB .Y 2>>
	<PUTB .X 3 <GETB .Y 3>>
	<PUT .Y 0 .W>
	<PUTB .Y 2 .L>
	<PUTB .Y 3 .P>>

"Modalità di analisi, per i test del parser (test/parser-it.txt): con
 $ANALISI attiva il gioco non esegue i comandi, stampa solo come li ha
 capiti: [azione: oggetti diretti / oggetti indiretti]."

<GLOBAL ANALISI-ATTIVA <>>

<ROUTINE V-ANALISI ()
	<SETG ANALISI-ATTIVA <NOT ,ANALISI-ATTIVA>>
	<COND (,ANALISI-ATTIVA <TELL "[analisi attiva]" CR>)
	      (T <TELL "[analisi spenta]" CR>)>>

;"Chiamata dal ciclo principale dopo il parser: vero = non eseguire."
<ROUTINE ANALISI ()
	<COND (<OR <NOT ,ANALISI-ATTIVA> <VERB? ANALISI>> <RFALSE>)>
	<TELL "[" N ,PRSA ":">
	<COND (<VERB? WALK> <TELL " dir " N ,PRSO>)
	      (T <ANALISI-LISTA ,P-PRSO>)>
	<TELL " /">
	<ANALISI-LISTA ,P-PRSI>
	<TELL "]" CR>
	<SETG P-WON <>>				;"niente turno: il tempo non passa"
	<RTRUE>>

<ROUTINE ANALISI-LISTA (TBL "AUX" (I 1) (N <GET .TBL ,P-MATCHLEN>))
	<REPEAT ()
		<COND (<G? .I .N> <RETURN>)>
		<TELL " " D <GET .TBL .I>>
		<SET I <+ .I 1>>>>

)>
