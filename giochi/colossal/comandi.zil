"COMANDI: dalla frase italiana al comando dell'originale.

 La logica (turno.zil, azioni.zil) conosce solo comandi di due parole: verbo e oggetto, o
 una parola di movimento. Qui si leggono le righe del giocatore e si riducono a quello:
   1. due parole inglesi (take lamp, xyzzy): si usano come nell'originale;
   2. frasi corte (prendi la lanterna, vai all'edificio, prendila): si tolgono articoli
      e, per i movimenti, preposizioni, e si cercano le parole in ITALIANE (cdati.zil,
      da italiano.yaml);
   3. il resto (prendi tutto tranne la gabbia, dai il cibo all'orso, verga con la
      stella) passa dal parser comune degli Zork; TRADUCI ne ricava verbo e oggetto.
 Una riga può contenere più comandi: E, POI, virgola, punto. Le frasi non capite non
 fanno passare il turno. Con $ORIGINALE restano solo i comandi e le risposte
 dell'originale: serve a test/colossal/partite.py."

"Verbi che la libreria non ha"

<SYNTAX NUTRI OBJECT = V-NUTRI>
<SYNTAX NUTRI OBJECT WITH OBJECT = V-NUTRI>
<SYNONYM NUTRI NUTRIRE NUTRO SFAMA SFAMARE>
<SYNTAX ANNAFFIA OBJECT = V-ANNAFFIA>
<SYNTAX ANNAFFIA OBJECT WITH OBJECT = V-ANNAFFIA>
<SYNONYM ANNAFFIA ANNAFFIARE ANNAFFIO INNAFFIA INNAFFIARE BAGNA BAGNARE>
<SYNTAX OLIA OBJECT = V-OLIA>
<SYNTAX OLIA OBJECT WITH OBJECT = V-OLIA>
<SYNONYM OLIA OLIARE>
<SYNTAX CALMA OBJECT = V-CALMA>
<SYNTAX CALMA OBJECT WITH OBJECT = V-CALMA>
<SYNONYM CALMA CALMARE PLACA PLACARE AMMANSISCI AMMANSIRE>
<SYNTAX VOLA ON OBJECT = V-VOLA>
<SYNTAX VOLA WITH OBJECT = V-VOLA>
<SYNONYM VOLA VOLARE VOLO>
<SYNONYM TAKE PORTA PORTARE PIGLIARE CATTURA CATTURARE RUBA RUBARE TIENI TENERE TOGLI TOGLIERE RIMUOVI>
<SYNONYM UNTIE RILASCIA RILASCIARE>
<SYNONYM POUR VERSO ROVESCIA ROVESCIARE>
<SYNONYM FIND DOVE DOV\'>
<BUZZ CADERE>			;"lascia cadere"
<BUZZ HO>			;"cosa ho"
<SYNTAX THROW OBJECT TO OBJECT = V-THROW>
<SYNTAX PULL OBJECT TO OBJECT = V-THROW>		;"tira l'ascia al nano"
<SYNTAX PULL OBJECT AT OBJECT = V-THROW>
<SYNTAX TAKE OBJECT TO OBJECT = V-TAKE>		;"togli la catena all'orso"
<SYNTAX CLOSE OBJECT WITH OBJECT = V-LOCK>
<SYNTAX DROP OBJECT (HELD MANY) FOR OBJECT = V-DROP>	;"posa la lanterna per terra"
<SYNTAX DROP OBJECT (HELD MANY) TO OBJECT = V-DROP>
<SYNTAX PUT OBJECT (HELD MANY) FOR OBJECT = V-DROP>

<ROUTINE V-NUTRI () <RFALSE>>
<ROUTINE V-ANNAFFIA () <RFALSE>>
<ROUTINE V-OLIA () <RFALSE>>
<ROUTINE V-CALMA () <RFALSE>>
<ROUTINE V-VOLA () <RFALSE>>

<PROPDEF ONUM 0>

<GLOBAL SOLO-DUE <>>		;"$ORIGINALE: solo i comandi del 1977"
<GLOBAL ULTIMO 0>		;"ultimo oggetto nominato: prendiLA"
<GLOBAL INIZIO <>>		;"primo comando della riga"

;"Comandi in attesa quando gli oggetti sono più d'uno (prendi tutto)."
<GLOBAL CODA <ITABLE 70 0>>
<GLOBAL CODA-N 0>
<GLOBAL CODA-I 0>
<GLOBAL CODA-VERBO 0>
<GLOBAL DI-CODA <>>		;"il comando non è il primo della coda"

;"La riga di prima, per ANCORA."
<GLOBAL ANCORA-BUF <ITABLE 122 (BYTE) 0>>
<GLOBAL ANCORA-LEX <ITABLE 59 (LEXV) 0 #BYTE 0 #BYTE 0>>

"Pezzi del parser comune cambiati: chi c'è e chi no lo decide la logica del gioco."

;"Gli oggetti che non sono qui si riconoscono lo stesso: il primo che va bene."
<ROUTINE GLOBAL-CHECK (TBL "AUX" (I 0))
	<COND (<OR ,P-GWIMBIT <NOT <OR ,P-NAM ,P-ADJ>>> <RFALSE>)>
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<THIS-IT? <GET ,OGGETTI .I> .TBL>
		       <OBJ-FOUND <GET ,OGGETTI .I> .TBL>
		       <RTRUE>)>>
	<SETG P-SLOCBITS -1>
	<SETG P-TABLE .TBL>
	<DO-SL ,GLOBAL-OBJECTS 1 1>>

<ROUTINE TAKE-CHECK () <RTRUE>>

;"Oggetto mancante: il primo si chiede, il secondo (con cosa?) non serve."
<ROUTINE GWIM (GBIT LBIT PREP)
	<COND (<OR <EQUAL? .GBIT ,RMUNGBIT> <NOT <ZERO? ,P-NCN>>> ,ROOMS)
	      (T <RFALSE>)>>

;"L'albero degli oggetti segue le tabelle del gioco: in mano, qui, o altrove."
<ROUTINE SINCRONIZZA ("AUX" (I 0) OBJ)
	<SETG HERE <GET ,LUOGHI ,QUI>>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG QUOTE-FLAG <>>
	<MOVE ,ADVENTURER ,HERE>
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RTRUE>)>
		<SET OBJ <GET ,OGGETTI .I>>
		<COND (<HA? .I> <MOVE .OBJ ,ADVENTURER>)
		      (<PRESENTE? .I> <MOVE .OBJ ,HERE>)
		      (T <REMOVE .OBJ>)>>>

"Lettura"

;"Il luogo per la riga di stato e per la mappa del sito: al buio non si sa."
<ROUTINE DOVE-SEI ()
	<SETG HERE <COND (<AND <BUIO?> <NOT <FORZATO? ,QUI>>> ,BUIO) (T <GET ,LUOGHI ,QUI>)>>>

<ROUTINE DOMANDA ()			;"prompt e riga del giocatore, in P-INBUF"
	<CRLF>
	<DOVE-SEI>
	<SETG SCORE <PUNTI <>>>
	<SETG MOVES ,TURNI>
	<STATUS-LINE>
	<TELL ">">
	<SETG RIGA-FATTA <>>
	<PUTB ,P-INBUF 1 0>
	<READ ,P-INBUF ,P-LEXV>>

<ROUTINE LEGGI-COMANDO ("AUX" K)
	<SETG DI-CODA <>>
	<COND (,CODA-N
	       <COND (<PROSSIMO-IN-CODA> <SETG DI-CODA T> <RTRUE>)>)>
	<REPEAT ()
		<COND (<AND ,P-CONT <OR ,CHIUSA <NOT ,P-WON>>> <SETG P-CONT <>>)>
		<COND (<NOT ,P-CONT>
		       <DOMANDA>
		       <COND (<COMANDO-ORIGINALE?> <AGAIN>)>
		       <SET K <DIVIDI>>
		       <COND (,SOLO-DUE
			      <COND (<G? .K 2> <DICI ,M-TWO-WORDS>)
				    (.K <RETURN>)>
			      <AGAIN>)
			     (<ZERO? .K> <AGAIN>)
			     (<AND <L? .K 3> <INGLESE? .K>>
			      <SETG P-OFLAG <>>
			      <SETG P-WON T>
			      <COND (<PRONTO> <RETURN>)>
			      <AGAIN>)>
		       <NORMALIZZA ,P-INBUF ,P-LEXV>
		       <SEPARA>
		       <COND (<EQUAL? <GET ,P-LEXV 1> ,W?AGAIN ,W?G>
			      <COND (<OR <G? <GETB ,P-LEXV 1> 1> <ZERO? <GETB ,ANCORA-BUF 1>>>
				     <TELL CR "Non c'è niente da ripetere." CR>
				     <AGAIN>)>
			      <COPIA ,ANCORA-BUF ,P-INBUF 61>
			      <COPIA ,ANCORA-LEX ,P-LEXV 119>
			      <COND (<EQUAL? <GETB ,P-LEXV 1> 255>	;"era in inglese"
				     <DIVIDI>
				     <COND (<PRONTO> <RETURN>)>
				     <AGAIN>)>)
			     (<NOT <EQUAL? <GET ,P-LEXV 1> ,W?OOPS>> <RICORDA>)>
		       <SETG INIZIO T>
		       <SETG P-CONT 1>)>
		<COND (<FRASE> <SETG INIZIO <>> <COND (<PRONTO> <RETURN>)>)>
		<SETG INIZIO <>>>
	<SETG FASE 3>>

<ROUTINE COPIA (DA IN N "AUX" (I 0))	;"N parole"
	<REPEAT ()
		<PUT .IN .I <GET .DA .I>>
		<COND (<NOT <L? <SET I <+ .I 1>> .N>> <RTRUE>)>>>

<ROUTINE RICORDA ()
	<COPIA ,P-INBUF ,ANCORA-BUF 61>
	<COPIA ,P-LEXV ,ANCORA-LEX 119>>

;"$ORIGINALE accende e spegne."
<ROUTINE COMANDO-ORIGINALE? ()
	<COND (<EQUAL? <GET ,P-LEXV 1> ,W?$ORIGINALE> <ORIGINALE-SI-NO> <RTRUE>)>>
<ROUTINE ORIGINALE-SI-NO () <SETG SOLO-DUE <NOT ,SOLO-DUE>>>
<BUZZ $ORIGINALE>

;"Le K parole sono quelle dell'originale, e nessuna è (anche) italiana? L'inglese EXAMINE
  si lascia al parser: qui serve a guardare un oggetto."
<ROUTINE INGLESE? (K)
	<COND (<OR <EQUAL? ,W1 -1> <ZERO? ,W1-TIPO>> <RFALSE>)
	      (<ITALIANA? <GET ,P-LEXV 1>> <RFALSE>)
	      (<EQUAL? .K 1>)
	      (<AND <EQUAL? ,W1-TIPO 3> <EQUAL? ,W1 ,A-SAY>>)
	      (<OR <EQUAL? ,W2 -1> <ITALIANA? <GET ,P-LEXV 3>>> <RFALSE>)>
	;"per ANCORA: 255 parole vuol dire 'da rileggere come in inglese'"
	<RICORDA>
	<PUTB ,ANCORA-LEX 1 255>
	<RTRUE>>

<ROUTINE ITALIANA? (W "AUX" (I 0))
	<COND (<ZERO? .W> <RFALSE>)
	      (<EQUAL? .W ,W?G ,W?X ,W?AGAIN> <RTRUE>)>
	<REPEAT ()
		<COND (<EQUAL? <GET ,ITALIANE <* .I 2>> .W> <RTRUE>)
		      (<NOT <L? <SET I <+ .I 1>> ,N-ITALIANE>> <RFALSE>)>>>

"Dove finisce un comando: E e la virgola prima di un verbo o di una direzione valgono POI."

<ROUTINE SEPARA ("AUX" (K 0) W NW)
	<COND (<AND <EQUAL? <GET ,P-LEXV 1> ,W?DOV\' ,W?DOVE>
		    <EQUAL? <GET ,P-LEXV 3> ,W?E ,W?AND ,W?SONO>>
	       <TOGLI-VOCE ,P-LEXV 1>)		;"dov'è la lanterna"
	      (<AND <EQUAL? <GET ,P-LEXV 1> ,W?COSA> <EQUAL? <GET ,P-LEXV 3> ,W?HO ,W?PORTO>>
	       <PUT ,P-LEXV 1 ,W?INVENTARIO>		;"cosa ho?"
	       <TOGLI-VOCE ,P-LEXV 1>)>
	<REPEAT ()
		<COND (<NOT <L? <+ .K 1> <GETB ,P-LEXV 1>>> <RTRUE>)>
		<SET W <GET ,P-LEXV <+ 1 <* .K 2>>>>
		<SET NW <GET ,P-LEXV <+ 3 <* .K 2>>>>
		<COND (<AND <EQUAL? .W ,W?AND ,W?COMMA>
			    .NW
			    <OR <EQUAL? .NW ,W?THEN>
				<AND <OR <TIPO? .NW ,PS?VERB>
					 <TIPO? .NW ,PS?DIRECTION>
					 <CERCA .NW 1>>
				     <NOT <TIPO? .NW ,PS?OBJECT>>>>>
		       <PUT ,P-LEXV <+ 1 <* .K 2>> ,W?THEN>)
		      (<AND <EQUAL? .W ,W?IT> <ZERO? .NW>>
		       ;"'prendi la xyz': con una parola sconosciuta dopo, LA era un articolo
			 (NORMALIZZA la prende per un pronome, e OPS non funzionerebbe)"
		       <PUT ,P-LEXV <+ 1 <* .K 2>> ,W?IL>)
		      (<AND <EQUAL? .W ,W?CON ,W?COL ,W?WITH>
			    <G? .K 0>
			    <TIPO? <GET ,P-LEXV <- <* .K 2> 1>> ,PS?OBJECT>>
		       <CON-LA-STELLA .K>)>
		<SET K <+ .K 1>>>>

;"'verga con la stella' -> 'stella verga', e anche 'nera verga con la stella': stella e
  segno sono gli aggettivi che distinguono le due verghe. K è la voce di CON."
<ROUTINE CON-LA-STELLA (K "AUX" (J <+ .K 1>))
	<COND (<ARTICOLO? <GET ,P-LEXV <+ 1 <* .J 2>>>> <SET J <+ .J 1>>)>
	<COND (<OR <NOT <L? .J <GETB ,P-LEXV 1>>>
		   <NOT <EQUAL? <GET ,P-LEXV <+ 1 <* .J 2>>> ,W?STELLA ,W?SEGNO>>>
	       <RFALSE>)>
	<COND (<AND <G? .K 1> <TIPO? <GET ,P-LEXV <- <* .K 2> 3>> ,PS?ADJECTIVE>>
	       <SCAMBIA-VOCI ,P-LEXV <- .K 2> .J>
	       <TOGLI-VOCE ,P-LEXV .J>)
	      (T <SCAMBIA-VOCI ,P-LEXV <- .K 1> .J>
	       <SCAMBIA-VOCI ,P-LEXV .K .J>
	       <TOGLI-VOCE ,P-LEXV .J>
	       <SET K <+ .K 1>>)>
	<COND (<L? .K .J> <TOGLI-VOCE ,P-LEXV .K>)>
	<COND (<AND <L? .K <- .J 1>> <L? .K <GETB ,P-LEXV 1>>> <TOGLI-VOCE ,P-LEXV .K>)>
	<RTRUE>>

"Un comando della riga, da P-CONT in poi. Vero se in W1 e W2 (o nella coda) c'è
 qualcosa da eseguire."

<ROUTINE FRASE ("AUX" W)
	<REPEAT ()			;"separatori"
		<COND (<ZERO? <GETB ,P-LEXV 1>>
		       <COND (,INIZIO <TELL CR "Prego?" CR>)>
		       <SETG P-CONT <>>
		       <RFALSE>)>
		<SET W <GET ,P-LEXV ,P-CONT>>
		<COND (<EQUAL? .W ,W?THEN ,W?PERIOD ,W?COMMA ,W?AND> <AVANZA 1>)
		      (T <RETURN>)>>
	<COND (<BREVE> <SETG P-WON T> <SETG P-OFLAG <>> <RTRUE>)>
	<SINCRONIZZA>
	<COND (<SOLO-NOME> <SETG P-WON T> <RTRUE>)>
	<SETG SUPER-BRIEF T>		;"niente righe vuote dal parser"
	<SETG PRSA 0>
	<CRLF>
	<SETG RIGA-FATTA T>
	<COND (<NOT <SETG P-WON <PARSER>>> <SETG P-CONT <>> <RFALSE>)>
	<TRADUCI>>

<ROUTINE AVANZA (N)
	<SETG P-CONT <+ ,P-CONT <* .N 2>>>
	<PUTB ,P-LEXV 1 <- <GETB ,P-LEXV 1> .N>>>

;"Voce con la parola W; PREF è il tipo preferito (0 = quello che c'è). Fra più parole di
  movimento vale quella che qui porta da qualche parte. Lascia TIPO; -1 se non c'è."
<ROUTINE CERCA (W PREF "AUX" (I 0) (ALTRA 0) (MOTO 0) V)
	<SETG TIPO 0>
	<COND (<ZERO? .W> <RFALSE>)>
	<REPEAT ()
		<COND (<EQUAL? <GET ,ITALIANE <* .I 2>> .W>
		       <SET V <GET ,ITALIANE <+ <* .I 2> 1>>>
		       <COND (<NOT <EQUAL? </ .V 256> .PREF>>
			      <COND (<ZERO? .ALTRA> <SET ALTRA .V>)>)
			     (<NOT <EQUAL? .PREF 1>> <RETURN <VOCE .V>>)
			     (<VALE-QUI? <MOD .V 256>> <RETURN <VOCE .V>>)
			     (<ZERO? .MOTO> <SET MOTO .V>)>)>
		<COND (<NOT <L? <SET I <+ .I 1>> ,N-ITALIANE>> <RETURN>)>>
	<COND (.MOTO <VOCE .MOTO>)
	      (<AND .ALTRA <NOT .PREF>> <VOCE .ALTRA>)>>

<ROUTINE VOCE (V)
	<SETG TIPO </ .V 256>>
	<SETG VOCE-N <MOD .V 256>>
	<RTRUE>>
<GLOBAL VOCE-N 0>

;"Il moto M ha una regola nel luogo dove siamo?"
<ROUTINE VALE-QUI? (M "AUX" (T1 <GET ,VIE ,QUI>) N)
	<COND (<ZERO? .T1> <RFALSE>)>
	<SET N <GETB .T1 0>>
	<SET T1 <REST .T1 1>>
	<REPEAT ()
		<COND (<DLESS? N 0> <RFALSE>)
		      (<EQUAL? <GETB .T1 0> .M> <RTRUE>)>
		<SET T1 <REST .T1 6>>>>

;"Riconosce la parola alla voce PTR provando i tipi A, B e C nell'ordine; poi le parole
  dell'originale, che valgono anche mescolate a quelle italiane (prendi lamp)."
<ROUTINE CHE-PAROLA (PTR A B C "AUX" (W <GET ,P-LEXV .PTR>) (Q <REST ,P-LEXV <* .PTR 2>>))
	<COND (<OR <CERCA .W .A> <CERCA .W .B> <CERCA .W .C>> <RETURN ,VOCE-N>)>
	<COND (<EQUAL? .W ,W?IT>
	       <COND (,ULTIMO <SETG TIPO 2> <RETURN ,ULTIMO>)>
	       <SETG TIPO 0>
	       <RETURN -1>)>
	<RICONOSCI <GETB .Q 3> <GETB .Q 2>>>

<ROUTINE ARTICOLO? (W)
	<OR <EQUAL? .W ,W?IL ,W?LO ,W?LA ,W?I>
	    <EQUAL? .W ,W?GLI ,W?LE ,W?L\' ,W?UN>
	    <EQUAL? .W ,W?UNO ,W?UNA ,W?UN\' ,W?CADERE>
	    <EQUAL? .W ,W?THE ,W?A ,W?AN>>>

<ROUTINE METTI-W1 (V PTR "AUX" (Q <REST ,P-LEXV <* .PTR 2>>))
	<SETG W1 .V>
	<SETG W1-TIPO ,TIPO>
	<SETG W1-VOCE <GET .Q 0>>
	<SETG W1-LUNGA <GETB .Q 2>>
	<SETG W1-POS <GETB .Q 3>>>

<ROUTINE METTI-W2 (V PTR "AUX" (Q <REST ,P-LEXV <* .PTR 2>>))
	<SETG W2 .V>
	<SETG W2-TIPO ,TIPO>
	<SETG W2-VOCE <GET .Q 0>>
	<SETG W2-LUNGA <GETB .Q 2>>
	<SETG W2-POS <COND (<EQUAL? <GET .Q 0> ,W?IT> 0) (T <GETB .Q 3>)>>>

;"Frase corta: una o due parole che contano. Falso se la deve leggere il parser."
<ROUTINE BREVE ("AUX" (PTR ,P-CONT) (N <GETB ,P-LEXV 1>) (K 0) (P1 0) (P2 0) W NW MOTO?)
	<SETG W2 0>
	<SETG W2-TIPO 0>
	<SETG W2-LUNGA 0>
	<REPEAT ()
		<COND (<NOT <L? .K .N>> <RETURN>)>
		<SET W <GET ,P-LEXV .PTR>>
		<SET NW <COND (<L? <+ .K 1> .N> <GET ,P-LEXV <+ .PTR 2>>) (T ,W?THEN)>>
		<COND (<EQUAL? .W ,W?THEN ,W?PERIOD> <RETURN>)
		      (<AND .P1 <ARTICOLO? .W> <NOT <EQUAL? .NW ,W?THEN ,W?PERIOD>>>)
		      (<AND .P1
			    .MOTO?
			    <OR <DI? .W> <TIPO? .W ,PS?PREPOSITION>>
			    <NOT <EQUAL? .NW ,W?THEN ,W?PERIOD>>>)
		      (<ZERO? .P1>
		       <SET P1 .PTR>
		       <COND (<ARTICOLO? .W> <SET P1 0>)
			     (T
			      <METTI-W1 <CHE-PAROLA .PTR 3 1 2> .PTR>
			      <SET MOTO? <OR <AND <EQUAL? ,W1-TIPO 3> <EQUAL? ,W1 ,A-GO>>
					     <DI-MOVIMENTO?>>>)>)
		      (<ZERO? .P2> <SET P2 .PTR>)
		      (T <RFALSE>)>
		<SET PTR <+ .PTR 2>>
		<SET K <+ .K 1>>>
	<COND (<ZERO? .P1> <RFALSE>)>
	<COND (<ZERO? .P2>
	       <METTI-W1 <CHE-PAROLA .P1 1 3 2> .P1>
	       <COND (<ZERO? ,W1-TIPO> <RFALSE>)>)
	      (<NOT <DUE-PAROLE .P2>> <RFALSE>)>
	<AVANZA .K>
	<RTRUE>>

<ROUTINE DI-MOVIMENTO? ()
	<AND <EQUAL? ,W1-TIPO 1>
	     <OR <EQUAL? ,W1 ,MOTO-ENTER ,MOTO-BACK ,MOTO-OUTSIDE>
		 <EQUAL? ,W1 ,MOTO-UP ,MOTO-DOWN ,MOTO-CROSS>
		 <EQUAL? ,W1 ,MOTO-CRAWL ,M-SALTA ,M-ARRAMPICA>>>>
<CONSTANT M-SALTA 39>
<CONSTANT M-ARRAMPICA 56>

;"W1 c'è già; la seconda parola è alla voce P2. Falso se la frase non è di quelle corte."
<ROUTINE DUE-PAROLE (P2)
	<COND (<EQUAL? ,W1-TIPO 3>
	       <COND (<EQUAL? ,W1 ,A-GO>
		      <METTI-W2 <CHE-PAROLA .P2 1 0 0> .P2>
		      <EQUAL? ,W2-TIPO 1>)
		     (<EQUAL? ,W1 ,A-SAY>
		      <METTI-W2 <CHE-PAROLA .P2 3 1 2> .P2>
		      <RTRUE>)
		     (T
		      <METTI-W2 <CHE-PAROLA .P2 2 0 0> .P2>
		      <AND <EQUAL? ,W2-TIPO 2>
			   ;"'libera l'orso' non è posarlo: ci pensa TRADUCI"
			   <NOT <AND <EQUAL? ,W1-VOCE ,W?LIBERA ,W?LIBERARE ,W?LIBERO>
				     <EQUAL? ,W2 ,N-BEAR>>>>)>)
	      (<EQUAL? ,W1-TIPO 1>
	       <COND (<EQUAL? ,W1 ,MOTO-LOOK>
		      <METTI-W2 <CHE-PAROLA .P2 2 0 0> .P2>
		      <EQUAL? ,W2-TIPO 2>)
		     (<DI-MOVIMENTO?>
		      <METTI-W2 <CHE-PAROLA .P2 1 2 0> .P2>
		      <COND (<EQUAL? ,W2-TIPO 2>
			     <COND (<EQUAL? ,W2 ,N-WATER ,N-GRATE>)
				   (T <TOGLI-W2>)>
			     <RTRUE>)
			    (<NOT <EQUAL? ,W2-TIPO 1>> <RFALSE>)
			    (<EQUAL? ,W1 ,MOTO-OUTSIDE> <TOGLI-W2>)
			    (<AND <VALE-QUI? ,W1>
				  <OR <EQUAL? ,W1 ,MOTO-UP ,MOTO-DOWN>
				      <NOT <VALE-QUI? ,W2>>>>
			     <TOGLI-W2>)
			    (T <SCALA-PAROLE>)>		;"entra nella valle = valle"
		      <RTRUE>)>)
	      (<EQUAL? ,W1-TIPO 2>
	       ;"'olio porta': dopo un liquido la porta è un oggetto, non il verbo portare"
	       <COND (<EQUAL? ,W1 ,N-WATER ,N-OIL> <METTI-W2 <CHE-PAROLA .P2 2 3 0> .P2>)
		     (T <METTI-W2 <CHE-PAROLA .P2 3 2 0> .P2>)>
	       <EQUAL? ,W2-TIPO 2 3>)>>

<ROUTINE TOGLI-W2 ()
	<SETG W2 0>
	<SETG W2-TIPO 0>
	<SETG W2-LUNGA 0>>

;"Solo un nome con aggettivi (la verga con la stella), anche in risposta a 'Prendi cosa?'."
<ROUTINE SOLO-NOME ("AUX" (PTR ,P-CONT) (N <GETB ,P-LEXV 1>) (K 0) W O (NOMI <>))
	<COND (,P-OFLAG <RFALSE>)>
	<REPEAT ()
		<COND (<NOT <L? .K .N>> <RETURN>)>
		<SET W <GET ,P-LEXV .PTR>>
		<COND (<EQUAL? .W ,W?THEN ,W?PERIOD> <RETURN>)
		      (<ARTICOLO? .W>)
		      (<AND .NOMI <TIPO? .W ,PS?PREPOSITION>>)
		      (<AND <OR <TIPO? .W ,PS?OBJECT> <TIPO? .W ,PS?ADJECTIVE>>
			    <NOT <TIPO? .W ,PS?VERB>>>
		       <SET NOMI T>)
		      (T <RFALSE>)>
		<SET PTR <+ .PTR 2>>
		<SET K <+ .K 1>>>
	<COND (<NOT .NOMI> <RFALSE>)>
	<SETG P-GETFLAGS 0>
	<SETG P-NAM <>>
	<SETG P-ADJ <>>
	<SETG P-SLOCBITS -1>
	<SETG P-LEN 0>
	<COND (<OR <NOT <SNARFEM <REST ,P-LEXV <* ,P-CONT 2>> <REST ,P-LEXV <* .PTR 2>> ,P-PRSO>>
		   <NOT <G? <SET O <NUMERO ,P-PRSO 1>> 0>>>
	       <SETG P-OFLAG <>>
	       <RFALSE>)>
	<TOGLI-W2>
	<SETG TIPO 2>
	<METTI-W1 .O ,P-CONT>
	<SETG W1-POS 0>
	<AVANZA .K>
	<RTRUE>>

"Dal risultato del parser (PRSA, P-PRSO, P-PRSI) al comando"

;"Numero dell'oggetto J della tabella: 0 se non c'è, -1 se nel gioco non è un oggetto."
<ROUTINE NUMERO-OGGETTO (OBJ "AUX" N)
	<COND (<EQUAL? .OBJ ,IT> <COND (,ULTIMO ,ULTIMO) (T -1)>)
	      (<EQUAL? .OBJ ,ROOMS ,GROUND> 0)
	      (<SET N <GETP .OBJ ,P?ONUM>> .N)
	      (T -1)>>
<ROUTINE NUMERO (TBL J)
	<COND (<G? .J <GET .TBL ,P-MATCHLEN>> 0)
	      (T <NUMERO-OGGETTO <GET .TBL .J>>)>>

<ROUTINE MUOVITI (M)			;"comando di movimento"
	<SETG TIPO 1>
	<SETG W1 .M>
	<SETG W1-TIPO 1>
	<TOGLI-W2>
	<RTRUE>>

<ROUTINE FAI (V O)
	<SETG W1 .V>
	<SETG W1-TIPO 3>
	<SETG W1-LUNGA <GETB ,P-VTBL 2>>
	<SETG W1-POS <GETB ,P-VTBL 3>>
	<TOGLI-W2>
	<COND (.O
	       <SETG W2 .O>
	       <SETG W2-TIPO 2>
	       <SETG W2-POS 0>
	       <SETG W2-LUNGA 1>)>
	<RTRUE>>

<ROUTINE NIENTE (S) <TELL .S CR> <SETG P-CONT <>> <RFALSE>>

<ROUTINE TRADUCI ("AUX" (A <GET ,P-ITBL ,P-VERB>) (O <NUMERO ,P-PRSO 1>) (I <NUMERO ,P-PRSI 1>) (V 0))
	<SETG W1-VOCE 0>
	<COND (<AND <VERB? WALK> ,P-WALK-DIR> <RETURN <MUOVITI <DIREZIONE ,PRSO>>>)
	      (<TELEFONO?> <RETURN <NIENTE "Non ti risponde.">>)
	      (<GESTITO?> <RFALSE>)
	      (<VERB? LOOK> <RETURN <MUOVITI ,MOTO-LOOK>>)
	      (<VERB? BACK> <RETURN <MUOVITI ,MOTO-BACK>>)
	      (<VERB? CLIMB-UP SALI SALI-SU> <RETURN <MUOVITI ,MOTO-UP>>)
	      (<VERB? CLIMB-DOWN SCENDI SCENDI-DA> <RETURN <MUOVITI ,MOTO-DOWN>>)
	      (<VERB? CLIMB-FOO CLIMB-ON> <RETURN <MUOVITI ,M-ARRAMPICA>>)
	      (<VERB? LEAP> <RETURN <MUOVITI ,M-SALTA>>)
	      (<VERB? CROSS> <RETURN <MUOVITI ,MOTO-CROSS>>)
	      (<VERB? THROUGH ENTER BOARD> <RETURN <MUOVITI ,MOTO-ENTER>>)
	      (<VERB? EXIT DISEMBARK LEAVE> <RETURN <MUOVITI ,MOTO-OUTSIDE>>)>
	<COND (<OR <AND <EQUAL? .O -1> <NOT <EQUAL? ,P-GETFLAGS ,P-ALL>>> <EQUAL? .I -1>>
	       <RETURN <NIENTE "Qui non vedo niente del genere.">>)
	      (<EQUAL? .A ,ACT?POUR> <SET V ,A-POUR>)
	      (<VERB? ANNAFFIA> <SET V ,A-POUR> <SET O ,N-WATER>)
	      (<VERB? OLIA OIL> <SET V ,A-POUR> <SET O ,N-OIL>)
	      (<VERB? TAKE>
	       <SET V ,A-CARRY>
	       <COND (<AND <EQUAL? .I ,N-BOTTLE> <EQUAL? .O ,N-WATER ,N-OIL>> <SET V ,A-POUR>)>)
	      (<AND <VERB? DROP UNTIE> <EQUAL? .O ,N-BEAR ,N-CHAIN> <NOT <HA? .O>>>
	       <SET V ,A-UNLOCK>			;"libera l'orso"
	       <SET O ,N-CHAIN>)
	      (<VERB? DROP UNTIE> <SET V ,A-DROP>)
	      (<VERB? PUT PUT-ON>
	       <SET V ,A-DROP>
	       <COND (<AND <EQUAL? .O ,N-BIRD> <EQUAL? .I ,N-CAGE>> <SET V ,A-CARRY>)
		     (<NOT <EQUAL? .O ,N-WATER ,N-OIL>>)
		     (<EQUAL? .I ,N-BOTTLE> <SET V ,A-FILL> <SET O ,N-BOTTLE>)
		     (T <SET V ,A-POUR>)>)
	      (<VERB? GIVE SGIVE NUTRI>
	       <COND (<VERB? SGIVE> <SET V .O> <SET O .I> <SET I .V>)>
	       <COND (<VERB? NUTRI> <SET V ,A-FEED>)
		     (<EQUAL? .O ,N-FOOD> <SET V ,A-FEED> <SET O .I>)
		     (<EQUAL? .I ,N-TROLL ,N-TROLL2 ,N-VEND>
		      <SET V <COND (<EQUAL? .I ,N-VEND> ,A-DROP) (T ,A-THROW)>>)
		     (T <RETURN <NIENTE "Non sembra interessato.">>)>)
	      (<AND <VERB? ATTACK MUNG STAB CUT> <EQUAL? .I ,N-AXE> <VIVO? .O>>
	       <SET V ,A-THROW>				;"uccidi il nano con l'ascia"
	       <SET O ,N-AXE>)
	      (<VERB? ATTACK STAB KICK STRIKE CUT> <SET V ,A-ATTACK>)
	      (<VERB? MUNG> <SET V ,A-BREAK>)
	      (<VERB? SWING SHAKE WAVE>
	       <SET V ,A-WAVE>)
	      (<VERB? FILL> <SET V ,A-FILL>)
	      (<VERB? DRINK-FROM>
	       <SET V ,A-DRINK>
	       <COND (<EQUAL? .O ,N-BOTTLE> <SET O <LIQUIDO>>)>)
	      (T <SET V <CERCA-AZIONE ,AZIONI-ZORK ,PRSA>>)>
	<COND (<NOT .V> <RETURN <NIENTE "Non serve.">>)>
	<COND (<AND <G? <GET ,P-PRSO ,P-MATCHLEN> 1> <NOT <VERB? NUTRI SGIVE ANNAFFIA OLIA>>>
	       <IN-CODA .V>)
	      (<AND <EQUAL? ,P-GETFLAGS ,P-ALL> <L? .O 1>> <NIENTE-DA .V>)
	      (<AND <EQUAL? ,P-GETFLAGS ,P-ALL> <VERB? TAKE DROP PUT PUT-ON>> <IN-CODA .V>)
	      (T <FAI .V .O>)>>

<CONSTANT AZIONI-ZORK
	<PLTABLE V?OPEN A-UNLOCK V?UNLOCK A-UNLOCK V?PICK A-UNLOCK V?CLOSE A-LOCK V?LOCK A-LOCK
		 V?LAMP-ON A-LIGHT V?BURN A-LIGHT V?LAMP-OFF A-EXTINGUISH V?THROW A-THROW
		 V?THROW-OFF A-THROW V?OVERBOARD A-THROW V?DRINK A-DRINK V?EAT A-EAT V?RUB A-RUB
		 V?READ A-READ V?READ-PAGE A-READ V?FIND A-FIND V?ALARM A-WAKE V?LISTEN A-LISTEN
		 V?CALMA A-TAME V?VOLA A-FLY V?BLAST A-BLAST V?SWIM A-SWIM V?DIG A-DIG
		 V?WAIT A-NOTHING V?SAVE A-SAVE V?RESTORE A-RESUME V?QUIT A-QUIT V?SCORE A-SCORE
		 V?INVENTORY A-INVENTORY V?BRIEF A-BRIEF V?CURSES A-FBOMB V?FOLLOW A-FIND>>

<ROUTINE VIVO? (O)
	<OR <EQUAL? .O ,N-DWARF ,N-DRAGON ,N-TROLL>
	    <EQUAL? .O ,N-BEAR ,N-OGRE ,N-SNAKE>>>

<ROUTINE TELEFONO? () <VERB? TELL REPLY ANSWER HELLO COMMAND>>

<ROUTINE DIREZIONE (D)
	<COND (<EQUAL? .D ,P?NORTH> ,MOTO-NORTH) (<EQUAL? .D ,P?SOUTH> ,MOTO-SOUTH)
	      (<EQUAL? .D ,P?EAST> ,MOTO-EAST) (<EQUAL? .D ,P?WEST> ,MOTO-WEST)
	      (<EQUAL? .D ,P?NE> ,MOTO-NE) (<EQUAL? .D ,P?NW> ,MOTO-NW)
	      (<EQUAL? .D ,P?SE> ,MOTO-SE) (<EQUAL? .D ,P?SW> ,MOTO-SW)
	      (<EQUAL? .D ,P?UP> ,MOTO-UP) (<EQUAL? .D ,P?DOWN> ,MOTO-DOWN)
	      (<EQUAL? .D ,P?IN> ,MOTO-INSIDE) (T ,MOTO-OUTSIDE)>>

"Più oggetti insieme"

;"Con TUTTO si saltano le cose che non si possono prendere o che non si hanno."
<ROUTINE ADATTO? (V O)
	<COND (<NOT .O> <RFALSE>)
	      (<EQUAL? .O -1> <RFALSE>)
	      (<NOT <EQUAL? ,P-GETFLAGS ,P-ALL>> <RTRUE>)
	      (<EQUAL? .O ,N-WATER ,N-OIL> <RFALSE>)
	      (<EQUAL? .V ,A-CARRY> <AND <STA? .O> <ZERO? <GET ,FISSO .O>>>)
	      (T <HA? .O>)>>

<ROUTINE IN-CODA (V "AUX" (J 0) O)
	<SETG CODA-N 0>
	<SETG CODA-I 0>
	<REPEAT ()
		<COND (<IGRTR? J <GET ,P-PRSO ,P-MATCHLEN>> <RETURN>)>
		<SET O <NUMERO ,P-PRSO .J>>
		<COND (<ADATTO? .V .O>
		       <PUT ,CODA ,CODA-N .O>
		       <SETG CODA-N <+ ,CODA-N 1>>)>>
	<COND (<ZERO? ,CODA-N> <RETURN <NIENTE-DA .V>>)>
	<SETG CODA-VERBO .V>
	<SETG CODA-TUTTO <EQUAL? ,P-GETFLAGS ,P-ALL>>
	<SETG CODA-LUOGO ,QUI>
	<SETG RIGA-FATTA T>
	<PROSSIMO-IN-CODA>>
<GLOBAL CODA-LUOGO 0>
<GLOBAL CODA-TUTTO <>>

<ROUTINE NIENTE-DA (V)
	<NIENTE <COND (<EQUAL? .V ,A-CARRY> "Qui non c'è niente che tu possa prendere.")
		      (T "Non hai niente del genere.")>>>

;"Il prossimo oggetto: 'lanterna di ottone: OK'. Se nel frattempo ci si è spostati, basta."
<ROUTINE PROSSIMO-IN-CODA ("AUX" O)
	<COND (<OR <NOT <L? ,CODA-I ,CODA-N>> <NOT <EQUAL? ,QUI ,CODA-LUOGO>>>
	       <SETG CODA-N 0>
	       <RFALSE>)>
	<SET O <GET ,CODA ,CODA-I>>
	<SETG CODA-I <+ ,CODA-I 1>>
	;"la gabbia può aver portato con sé l'uccellino"
	<COND (<AND ,CODA-TUTTO <EQUAL? ,CODA-VERBO ,A-CARRY> <HA? .O>>
	       <RETURN <PROSSIMO-IN-CODA>>)>
	<COND (<NOT ,ANALISI-ATTIVA>
	       <COND (<NOT ,RIGA-FATTA> <CRLF>)>
	       <TELL D <GET ,OGGETTI .O> ": ">
	       <SETG RIGA-FATTA T>)>
	<FAI ,CODA-VERBO .O>
	<SETG FASE 3>
	<RTRUE>>

"Comandi che non sono della logica: non fanno passare il turno"

<ROUTINE GESTITO? ()
	<COND (<VERB? ANALISI AIUTO VERSION SCRIPT UNSCRIPT OGGETTI> <APPLY <GET ,ACTIONS ,PRSA>> <RTRUE>)
	      (<VERB? VERBOSE> <SETG ABBNUM 1> <TELL "Ok: descrizioni sempre complete." CR> <RTRUE>)
	      (<VERB? RESTART>
	       <SETG RIGA-FATTA T>
	       <COND (<SI-NO "Vuoi davvero ricominciare?"> <RESTART>)>
	       <RTRUE>)
	      (<VERB? EXAMINE LOOK-INSIDE SEARCH LOOK-ON LOOK-UNDER LOOK-BEHIND>
	       <ESAMINA <NUMERO ,P-PRSO 1>>
	       <RTRUE>)>>

;"Descrive un oggetto con i testi che il gioco ha già."
<ROUTINE ESAMINA (O "AUX" S)
	<COND (,ANALISI-ATTIVA <TELL "[esamina " N .O "]" CR> <RTRUE>)
	      (<L? .O 1> <PARLA "Non noti niente di particolare."> <RTRUE>)>
	<SETG ULTIMO .O>
	<COND (<AND <EQUAL? .O ,N-PLANT> <NOT <STA? ,N-PLANT>> <STA? ,N-PLANT2>> <SET O ,N-PLANT2>)
	      (<AND <EQUAL? .O ,N-ROD> <NOT <QUI? ,N-ROD>> <QUI? ,N-ROD2>> <SET O ,N-ROD2>)>
	<COND (<OR <NOT <PRESENTE? .O>> <AND <BUIO?> <NOT <HA? .O>>>>
	       <SETG S-OGG <GET ,OGGETTI .O>>
	       <DICI ,M-NO-SEE>
	       <RTRUE>)>
	<SET S <GET ,STATO .O>>
	<COND (<L? .S 0> <SET S <- -1 .S>>)>
	<COND (<AND <EQUAL? .O ,N-STEPS> <EQUAL? ,QUI <GET ,FISSO ,N-STEPS>>> <SET S ,S-STEPS-UP>)>
	<COND (<AND <NOT <HA? .O>> <PARLA-DI ,DESCRIZIONI .O .S>>)
	      (<AND <NOT <BUIO?>> <PARLA-DI ,SCRITTE .O .S>>)
	      (T <PARLA "Non noti niente di particolare.">)>>

"Ultimo passo prima di eseguire. Falso se non c'è niente da eseguire."

<ROUTINE PRONTO ()
	<COND (<AND <EQUAL? ,W1-TIPO 1> <EQUAL? ,W1 ,MOTO-LOOK> <EQUAL? ,W2-TIPO 2>>
	       <ESAMINA ,W2>
	       <RFALSE>)>
	<COND (<EQUAL? ,W2-TIPO 2> <SETG ULTIMO ,W2>)
	      (<EQUAL? ,W1-TIPO 2> <SETG ULTIMO ,W1>)>
	<COND (,ANALISI-ATTIVA
	       <TELL "[" N ,W1-TIPO " " N ,W1 " / " N ,W2-TIPO " " N ,W2 "]" CR>
	       <REPEAT ()
		       <COND (<OR <ZERO? ,CODA-N> <NOT <PROSSIMO-IN-CODA>>> <RETURN>)>
		       <TELL "[" N ,W2 "]" CR>>
	       <RFALSE>)>
	<RTRUE>>

;"Al posto dell'aiuto degli Zork."
<ROUTINE V-AIUTO ()
	<SETG RIGA-FATTA <>>
	<TELL
"Scrivi cosa vuoi fare, in italiano, e premi Invio: PRENDI LA LANTERNA, APRI LA GRATA, DAI IL CIBO ALL'ORSO. Bastano anche due parole (PRENDI LANTERNA), e vanno bene i comandi in inglese." CR CR
"Per muoverti: NORD, SUD, EST, OVEST (o N, S, E, O), NE, NO, SE, SO, SU, GIÙ, ENTRA, ESCI. Oppure di' dove vuoi andare: CASETTA, VAI NELLA VALLE, SEGUI IL RUSCELLO." CR CR
"Per guardarti intorno: GUARDA (o L), ESAMINA LA GABBIA (o X GABBIA), LEGGI LA RIVISTA, INVENTARIO (o I)." CR CR
"Più cose insieme: PRENDI TUTTO, POSA TUTTO TRANNE LA LANTERNA, APRI LA GRATA E SCENDI." CR CR
"La partita: SALVA, CARICA, RICOMINCIA, FINE, PUNTEGGIO, ANCORA (o G) per ripetere l'ultimo comando." CR>>
