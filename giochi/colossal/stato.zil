"STATO: lo stato del gioco, i numeri casuali e la stampa dei messaggi.

 Le tabelle hanno lo stesso significato dei campi di 'game' nell'originale (advent.h) e
 gli oggetti si indicano con il loro numero (N-LAMP, N-KEYS...). Un oggetto può stare in
 due luoghi (la griglia, il crepaccio): il secondo è in FISSO, che per gli altri vale 0
 (si può prendere) o -1 (no). La fila degli oggetti di ogni luogo è in ATLOC e LINK, dove
 il numero + NOB indica il secondo posto dello stesso oggetto."

<CONSTANT NOB <+ ,N-OGGETTI 1>>
<CONSTANT IN-MANO -1>
<CONSTANT INTR -1>		;"verbo senza oggetto (INTRANSITIVE)"

<GLOBAL DOVE <ITABLE 70 0>>
<GLOBAL FISSO <ITABLE 70 0>>
<GLOBAL STATO <ITABLE 70 0>>	;"-1 tesoro mai visto, sotto -1 riposto per il finale"
<GLOBAL LINK <ITABLE 140 0>>
<GLOBAL ATLOC <ITABLE 185 0>>
<GLOBAL VISITE <ITABLE 185 0>>
<GLOBAL NANO-LOC <ITABLE 7 0>>
<GLOBAL NANO-ERA <ITABLE 7 0>>
<GLOBAL NANO-VISTO <ITABLE 7 0>>
<GLOBAL SUGG-DATO <ITABLE 10 0>>
<GLOBAL SUGG-TURNI <ITABLE 10 0>>
<GLOBAL TK <ITABLE 22 0>>

<GLOBAL QUI 1>			;"loc"
<GLOBAL NUOVO 1>		;"newloc"
<GLOBAL PRIMA 0>		;"oldloc"
<GLOBAL PRIMA2 0>		;"oldlc2"
<GLOBAL ABBNUM 5>
<GLOBAL ESITO 0>		;"bonus: 1 splatter, 2 defeat, 3 victory"
<GLOBAL CHLOC ,Q-MAZEEND12>
<GLOBAL CHLOC2 ,Q-DEADEND13>
<GLOBAL CLOCK1 30>
<GLOBAL CLOCK2 50>
<GLOBAL CLSHNT <>>
<GLOBAL CHIUSA <>>		;"closed"
<GLOBAL CHIUDE <>>		;"closng"
<GLOBAL LMWARN <>>
<GLOBAL NOVIZIO <>>
<GLOBAL PANICO <>>
<GLOBAL ERA-BUIO <>>		;"wzdark"
<GLOBAL SANGUE <>>		;"blooded"
<GLOBAL DETTAGLI 0>
<GLOBAL DFLAG 0>
<GLOBAL DKILL 0>
<GLOBAL DTOTAL 0>
<GLOBAL FOOBAR 0>
<GLOBAL CARICO 0>		;"holdng"
<GLOBAL IGO 0>
<GLOBAL IWEST 0>
<GLOBAL KNFLOC 0>
<GLOBAL LIMITE 330>
<GLOBAL NUMDIE 0>
<GLOBAL OLDOBJ 0>
<GLOBAL TALLY 0>
<GLOBAL GRANDI-PAROLE <>>	;"seenbigwords"
<GLOBAL TRNLUZ 0>
<GLOBAL TURNI 0>

<CONSTANT WARNTIME 30>
<CONSTANT PANICTIME 15>

"Prove sullo stato"

<ROUTINE HA? (O) <EQUAL? <GET ,DOVE .O> ,IN-MANO>>		;"TOTING"
<ROUTINE STA? (O)						;"AT"
	<OR <EQUAL? <GET ,DOVE .O> ,QUI> <EQUAL? <GET ,FISSO .O> ,QUI>>>
<ROUTINE QUI? (O) <OR <STA? .O> <HA? .O>>>			;"HERE"
<ROUTINE COND? (L B) <BTST <GET ,COND .L> .B>>			;"CNDBIT"
<ROUTINE FORZATO? (L) <BTST <GET ,COND .L> ,B-FORZATO>>
<ROUTINE FUORI? (L) <OR <COND? .L ,B-ABOVE> <COND? .L ,B-FOREST>>>
<ROUTINE LIQUIDO ()						;"LIQUID"
	<COND (<EQUAL? <GET ,STATO ,N-BOTTLE> ,S-WATER-BOTTLE> ,N-WATER)
	      (<EQUAL? <GET ,STATO ,N-BOTTLE> ,S-OIL-BOTTLE> ,N-OIL)
	      (T 0)>>
<ROUTINE LIQUIDO-QUI ()						;"LIQLOC(loc)"
	<COND (<NOT <COND? ,QUI ,B-FLUID>> 0)
	      (<COND? ,QUI ,B-OILY> ,N-OIL)
	      (T ,N-WATER)>>
<ROUTINE BUIO? ()						;"IS_DARK_HERE"
	<AND <NOT <COND? ,QUI ,B-LIT>>
	     <OR <EQUAL? <GET ,STATO ,N-LAMP> ,S-LAMP-DARK>
		 <NOT <QUI? ,N-LAMP>>>>>
<ROUTINE GEMMA? (O)
	<OR <EQUAL? .O ,N-EMERALD ,N-RUBY> <EQUAL? .O ,N-AMBER ,N-SAPPH>>>
<ROUTINE MAI-VISTO? (O) <EQUAL? <GET ,STATO .O> -1>>
<ROUTINE RIPOSTO? (O) <L? <GET ,STATO .O> -1>>
;"Lo stato è S, anche se l'oggetto è riposto?"
<ROUTINE STATO? (O S) <EQUAL? <GET ,STATO .O> .S <- -1 .S>>>

"Spostare gli oggetti (misc.c). O + NOB è il secondo posto dell'oggetto O."

<ROUTINE PRENDI (O L "AUX" T1)					;"carry"
	<COND (<L? .O ,NOB>
	       <COND (<HA? .O> <RTRUE>)>
	       <PUT ,DOVE .O ,IN-MANO>
	       <COND (<NOT <EQUAL? .O ,N-BIRD>> <SETG CARICO <+ ,CARICO 1>>)>)>
	<COND (<EQUAL? <GET ,ATLOC .L> .O>
	       <PUT ,ATLOC .L <GET ,LINK .O>>
	       <RTRUE>)>
	<SET T1 <GET ,ATLOC .L>>
	<REPEAT ()
		<COND (<EQUAL? <GET ,LINK .T1> .O> <RETURN>)>
		<SET T1 <GET ,LINK .T1>>>
	<PUT ,LINK .T1 <GET ,LINK .O>>
	<RTRUE>>

<ROUTINE POSA (O L)						;"drop"
	<COND (<NOT <L? .O ,NOB>> <PUT ,FISSO <- .O ,NOB> .L>)
	      (T
	       <COND (<AND <HA? .O> <NOT <EQUAL? .O ,N-BIRD>>>
		      <SETG CARICO <- ,CARICO 1>>)>
	       <PUT ,DOVE .O .L>)>
	<COND (<EQUAL? .L 0 ,IN-MANO> <RTRUE>)>
	<PUT ,LINK .O <GET ,ATLOC .L>>
	<PUT ,ATLOC .L .O>
	<RTRUE>>

<ROUTINE SPOSTA (O L "AUX" DA)					;"move"
	<SET DA <COND (<L? .O ,NOB> <GET ,DOVE .O>) (T <GET ,FISSO <- .O ,NOB>>)>>
	<COND (<NOT <EQUAL? .DA 0 ,IN-MANO>> <PRENDI .O .DA>)>
	<POSA .O .L>>

<ROUTINE VIA (O) <SPOSTA .O 0>>					;"DESTROY"

<ROUTINE RIMESCOLA (O "AUX" (I <GET ,DOVE .O>) (J <GET ,FISSO .O>))	;"juggle"
	<SPOSTA .O .I>
	<SPOSTA <+ .O ,NOB> .J>>

<ROUTINE METTI (O L S)						;"put"
	<SPOSTA .O .L>
	<PUT ,STATO .O <- -1 .S>>>

<ROUTINE CAMBIA (O S)						;"state_change"
	<PUT ,STATO .O .S>
	<PARLA-DI ,CAMBI .O .S>>

;"Il numero di un nano che è in L; 0 se ce ne sono altrove, -1 se non ce ne sono più."
<ROUTINE NANO-IN (L "AUX" (R -1) (I 0))				;"atdwrf"
	<COND (<L? ,DFLAG 2> <RETURN 0>)>
	<REPEAT ()
		<COND (<IGRTR? I <- ,N-NANI 1>> <RETURN .R>)
		      (<EQUAL? <GET ,NANO-LOC .I> .L> <RETURN .I>)
		      (<GET ,NANO-LOC .I> <SET R 0>)>>>

"Numeri casuali: lo stesso generatore dell'originale, x = (1093 x + 221587) mod 2^20.
 Il numero (20 bit) è diviso in due metà da 10 bit, X1 e X0."

<GLOBAL X1 0>
<GLOBAL X0 0>

<ROUTINE CASO (R "AUX" (A1 0) (A0 0) (B1 0) (B0 0) C H L)	;"randrange: 0..R-1"
	;"R * X1 e R * X0, a pezzi per restare in 16 bit"
	<REPEAT ()
		<COND (<NOT <G? .R 0>> <RETURN>)>
		<SET C <COND (<G? .R 30> 30) (T .R)>>
		<SET R <- .R .C>>
		<SET A0 <+ .A0 <* .C ,X1>>>
		<SET A1 <+ .A1 </ .A0 1024>>>
		<SET A0 <MOD .A0 1024>>
		<SET B0 <+ .B0 <* .C ,X0>>>
		<SET B1 <+ .B1 </ .B0 1024>>>
		<SET B0 <MOD .B0 1024>>>
	<SET A1 <+ .A1 </ <+ .A0 .B1> 1024>>>
	;"1093 = 1024 + 69 = 1024 + 3 * 23; 221587 = 216 * 1024 + 403"
	<SET H <+ ,X0 216>>
	<SET L 403>
	<SET C 0>
	<REPEAT ()
		<COND (<IGRTR? C 3> <RETURN>)>
		<SET L <+ .L <* 23 ,X0>>>
		<SET H <+ .H </ .L 1024>>>
		<SET L <MOD .L 1024>>
		<SET H <MOD <+ .H <* 23 ,X1>> 1024>>>
	<SETG X1 <MOD .H 1024>>
	<SETG X0 .L>
	.A1>

<ROUTINE PCT? (N) <L? <CASO 100> .N>>

;"La parola magica dell'uccellino, diversa a ogni partita (5 caratteri)."
<GLOBAL ZZWORD <ITABLE 5 (BYTE) 0>>

<ROUTINE SEMINA ("AUX" (I 0))					;"set_seed, con X1 e X0 già scelti"
	<REPEAT ()
		<PUTB ,ZZWORD .I <+ 65 <CASO 26>>>
		<COND (<IGRTR? I 4> <RETURN>)>>
	<PUTB ,ZZWORD 1 39>>

"Stampa. Nei messaggi %d è un numero, %s una parola, %S la 's' del plurale e
 %{punto/punti} sceglie fra singolare e plurale, secondo l'ultimo numero. All'aperto
 'floor' diventa 'ground'. Il testo si scrive prima in memoria, poi si copia."

<GLOBAL TESTO-BUF <ITABLE 3200 (BYTE) 0>>
<GLOBAL S-DOVE 0>		;"%s: indirizzo e lunghezza"
<GLOBAL S-LUNGO 0>
<GLOBAL S-OGG <>>		;"o un oggetto, di cui si stampa il nome"
<GLOBAL S-MAIUSC <>>		;"la prossima %s comincia con la maiuscola ('Take what?')"

<GLOBAL RIGA-FATTA <>>		;"la riga vuota prima del messaggio c'è già"

<ROUTINE PARLA (S "OPTIONAL" (A 0) (B 0) (C 0) (RIGA T) "AUX" N (I 0) K (UNO <>))
	<COND (<ZERO? .S> <RFALSE>)>
	<DIROUT 3 ,TESTO-BUF>
	<PRINT .S>
	<DIROUT -3>
	<SET N <GET ,TESTO-BUF 0>>
	<COND (<ZERO? .N> <RFALSE>)>
	<COND (<AND .RIGA <NOT ,RIGA-FATTA>> <CRLF>)>
	<SETG RIGA-FATTA <>>
	<REPEAT ()
		<COND (<NOT <L? .I .N>> <RETURN>)>
		<SET K <GETB ,TESTO-BUF <+ .I 2>>>
		<SET I <+ .I 1>>
		<COND (<EQUAL? .K 37>				;"%"
		       <SET K <GETB ,TESTO-BUF <+ .I 2>>>
		       <SET I <+ .I 1>>
		       <COND (<EQUAL? .K 100>			;"d"
			      <PRINTN .A>
			      <SET UNO <EQUAL? .A 1>>
			      <SET A .B>
			      <SET B .C>)
			     (<EQUAL? .K 115> <STAMPA-PAROLA>)	;"s"
			     (<EQUAL? .K 123>			;"{uno/tanti}"
			      <REPEAT ((PARTE T))
				      <SET K <GETB ,TESTO-BUF <+ .I 2>>>
				      <SET I <+ .I 1>>
				      <COND (<EQUAL? .K 125> <RETURN>)
					    (<EQUAL? .K 47> <SET PARTE <>>)
					    (<EQUAL? .PARTE .UNO> <PRINTC .K>)>>)
			     (<AND <EQUAL? .K 83> <NOT .UNO>>	;"S"
			      <PRINTC 115>)>)
		      (<AND <EQUAL? .K 102>			;"floor"
			    <FUORI? ,QUI>
			    <NOT <EQUAL? ,QUI ,Q-BUILDING>>
			    <L? <+ .I 4> .N>
			    <EQUAL? <GETB ,TESTO-BUF <+ .I 2>> 108>
			    <EQUAL? <GETB ,TESTO-BUF <+ .I 3>> 111>
			    <EQUAL? <GETB ,TESTO-BUF <+ .I 4>> 111>
			    <EQUAL? <GETB ,TESTO-BUF <+ .I 5>> 114>
			    <EQUAL? <GETB ,TESTO-BUF <+ .I 6>> 32 46>>
		       <TELL "ground">
		       <SET I <+ .I 4>>)
		      (<EQUAL? .K 13> <CRLF>)
		      (T <PRINTC .K>)>>
	<CRLF>
	<RTRUE>>

<ROUTINE STAMPA-PAROLA ("AUX" (I 0) C)
	<COND (,S-OGG <PRINTD ,S-OGG> <RTRUE>)>
	<REPEAT ()
		<COND (<NOT <L? .I ,S-LUNGO>> <RTRUE>)>
		<SET C <GETB ,S-DOVE .I>>
		<COND (<AND ,S-MAIUSC <G? .C 96> <L? .C 123>> <SET C <- .C 32>>)>
		<SETG S-MAIUSC <>>
		<PRINTC .C>
		<SET I <+ .I 1>>>>

<ROUTINE DICI (M "OPTIONAL" (A 0) (B 0) (C 0))			;"rspeak"
	<PARLA <GET ,MESSAGGI .M> .A .B .C>>

;"Un testo dell'oggetto O (DESCRIZIONI, SUONI, SCRITTE, CAMBI) per lo stato S."
<ROUTINE PARLA-DI (TBL O S "AUX" (T1 <GET .TBL .O>))		;"pspeak"
	<COND (<OR <ZERO? .T1> <L? .S 0> <NOT <L? .S <GET .T1 0>>>> <RFALSE>)>
	<PARLA <GET .T1 <+ .S 1>>>>

"Domande sì o no. All'originale basta l'iniziale; in italiano no, perché 'sud' e 'nord'
 scritti per sbaglio non devono decidere se si torna in vita."

;"La risposta che comincia con C alla posizione I è s, si, sì, y, yes, n o no?"
<ROUTINE RISPOSTA? (C I "AUX" (N <- <GETB ,SN-BUF 1> .I>) (D 0) (F 0))
	<COND (<G? .N 1> <SET D <GETB ,SN-BUF <+ .I 3>>>)>
	<COND (<G? .N 2> <SET F <GETB ,SN-BUF <+ .I 4>>>)>
	<COND (<EQUAL? .D 0 32 46> <RTRUE>)
	      (<EQUAL? .C 121> <EQUAL? .D 101>)			;"yes"
	      (<NOT <EQUAL? .F 0 32 46 44>> <RFALSE>)
	      (<EQUAL? .C 115> <OR <EQUAL? .D 105 39> <G? .D 154>>)
	      (<EQUAL? .C 110> <EQUAL? .D 111>)>>

<GLOBAL SN-BUF <ITABLE 82 (BYTE) 0>>
<GLOBAL SN-LEX <ITABLE 4 (LEXV) 0 #BYTE 0 #BYTE 0>>

<ROUTINE SI-NO (Q "OPTIONAL" (Y 0) (N 0) "AUX" I C)		;"yes_or_no; Q 0 = già chiesto"
	<REPEAT ()
		<PARLA .Q>
		<CRLF>
		<TELL ">">
		<SETG RIGA-FATTA <>>
		<PUTB ,SN-BUF 0 80>
		<PUTB ,SN-BUF 1 0>
		<READ ,SN-BUF ,SN-LEX>
		<SET I 0>
		<REPEAT ()		;"prima lettera"
			<SET C <COND (<L? .I <GETB ,SN-BUF 1>> <GETB ,SN-BUF <+ .I 2>>) (T 0)>>
			<COND (<NOT <EQUAL? .C 32>> <RETURN>)>
			<SET I <+ .I 1>>>
		<COND (<AND <G? .C 64> <L? .C 91>> <SET C <+ .C 32>>)>
		<COND (<EQUAL? .C 36> <ORIGINALE-SI-NO> <AGAIN>)>	;"$originale"
		<COND (<COND (,SOLO-DUE <EQUAL? .C 115>) (T <NOT <RISPOSTA? .C .I>>)> <SET C 0>)>
		<COND (<EQUAL? .C 121 115>
		       <PARLA .Y>
		       <RTRUE>)
		      (<EQUAL? .C 110> <PARLA .N> <RFALSE>)>
		<DICI ,M-PLEASE-ANSWER>>>
