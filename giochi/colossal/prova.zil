"PROVA: confronto dei movimenti con l'originale. Non fa parte del gioco: la aggiunge
 test/colossal/confronta.sh, che fa partire PROVA al posto di GIOCO. Prova ogni moto da
 ogni luogo, poi 'indietro', e stampa messaggi e destinazione nello stesso formato di
 test/colossal/originale.c. Qui i messaggi diventano numeri e il caso è un valore fisso."

<GLOBAL CASO-PROVA 0>
<ROUTINE CASO (R) ,CASO-PROVA>
<ROUTINE DICI (M "OPTIONAL" (A 0) (B 0) (C 0)) <TELL "#" N .M " ">>

<ROUTINE PROVA-UNA (L M "AUX" (E <GET ,DOVE ,N-EMERALD>) (H ,CARICO))
	<SETG QUI .L>
	<TELL N .L " " N .M " ">
	<MUOVI .M>
	<TELL N ,NUOVO>
	<COND (<NOT <EQUAL? .E <GET ,DOVE ,N-EMERALD>>>	;"PLOVER lo ha lasciato qui"
	       <TELL " s">
	       <PUT ,DOVE ,N-EMERALD .E>
	       <SETG CARICO .H>
	       <PUT ,ATLOC .L 0>)>
	<CRLF>>

;"I moti che portano sul ponte del troll (OVER ACROSS CROSS, NE da una riva e SW dall'altra)."
<ROUTINE PONTE? (L M)
	<COND (<EQUAL? .L ,Q-SWCHASM> <OR <EQUAL? .M 41 42 47> <EQUAL? .M 68>>)
	      (<EQUAL? .L ,Q-NECHASM> <OR <EQUAL? .M 41 42 49> <EQUAL? .M 68>>)>>

;"L e D sono le due rive del ponte?"
<ROUTINE RIVE? (L D)
	<AND <EQUAL? .L ,Q-SWCHASM ,Q-NECHASM>
	     <EQUAL? .D ,Q-SWCHASM ,Q-NECHASM>
	     <NOT <EQUAL? .L .D>>>>

<ROUTINE PROVA-LUOGO (L "AUX" (M 0))
	<REPEAT ()
		<COND (<IGRTR? M ,N-MOTI> <RETURN>)
		      ;"LOOK non muove, BACK si prova a parte; il ponte lo provano le partite"
		      (<EQUAL? .M ,MOTO-LOOK ,MOTO-BACK>)
		      (<PONTE? .L .M>)
		      (T <PROVA-UNA .L .M>)>>>

<ROUTINE PROVA-TUTTI ("AUX" (L 0))
	<REPEAT ()
		<COND (<IGRTR? L ,N-LUOGHI> <RETURN>)>
		<PROVA-LUOGO .L>>>

;"Il luogo L ha una regola che dipende dall'oggetto O?"
<ROUTINE DIPENDE? (L O "AUX" (T1 <GET ,VIE .L>) (N <GETB .T1 0>))
	<SET T1 <REST .T1 1>>
	<REPEAT ()
		<COND (<DLESS? N 0> <RFALSE>)
		      (<AND <G? <GETB .T1 1> 1> <EQUAL? <GETB .T1 2> .O>> <RTRUE>)>
		<SET T1 <REST .T1 6>>>>

;"Oggetto O: DOVE 0 altrove, 1 in mano, 2 nel luogo L."
<ROUTINE COLLOCA (O D L)
	<COND (<HA? .O> <SETG CARICO <- ,CARICO 1>>)>
	<COND (<EQUAL? .D 1> <SETG CARICO <+ ,CARICO 1>>)>
	<PUT ,DOVE .O <COND (<EQUAL? .D 1> ,IN-MANO) (<EQUAL? .D 2> .L) (T 0)>>>

<ROUTINE PROVA-OVUNQUE ("AUX" (I 0) O L D S N)
	<REPEAT ()		;"si comincia senza niente in giro, stato 0"
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)>
		<PUT ,DOVE .I 0>
		<PUT ,FISSO .I 0>
		<PUT ,STATO .I 0>>
	<TELL "A" CR>
	<SETG CASO-PROVA 0>
	<PROVA-TUTTI>
	<TELL "B" CR>
	<SETG CASO-PROVA 99>
	<PROVA-TUTTI>
	<TELL "C" CR>		;"con la lanterna in mano"
	<COLLOCA 2 1 0>
	<PROVA-TUTTI>
	<COLLOCA 2 0 0>
	<SET I 0>
	<REPEAT ()		;"ogni oggetto che conta, in ogni stato e posizione"
		<COND (<IGRTR? I <GET ,CONDIZIONATI 0>> <RETURN>)>
		<SET O <GET ,CONDIZIONATI .I>>
		<SET L 0>
		<REPEAT ()
			<COND (<IGRTR? L ,N-LUOGHI> <RETURN>)
			      (<DIPENDE? .L .O>
			       <SET N 0>
			       <REPEAT ()	;"N: caso x 12 + posizione x 4 + stato"
				       <SETG CASO-PROVA <COND (<L? .N 12> 0) (T 99)>>
				       <SET D <MOD </ .N 4> 3>>
				       <SET S <MOD .N 4>>
				       <TELL "D " N .O " " N ,CASO-PROVA " " N .D " " N .S CR>
				       <COLLOCA .O .D .L>
				       <PUT ,STATO .O .S>
				       <PROVA-LUOGO .L>
				       <COND (<IGRTR? N 23> <RETURN>)>>
			       <COLLOCA .O 0 0>
			       <PUT ,STATO .O 0>)>>>
	<SETG CASO-PROVA 0>
	<RTRUE>>

;"Seconda parte, dopo un comando a vuoto: l'interprete limita le istruzioni fra un
  comando e l'altro."
<ROUTINE PROVA-INDIETRO ("AUX" L D S)
	<TELL "E" CR>		;"indietro: da L, venendo da D"
	<SET L 0>
	<REPEAT ()
		<COND (<IGRTR? L ,N-LUOGHI> <RETURN>)>
		<SET D 0>
		<REPEAT ()
			<COND (<IGRTR? D ,N-LUOGHI> <RETURN>)
			      (<AND <NOT <FORZATO? .D>> <NOT <RIVE? .L .D>>>
			       <SETG PRIMA .D>
			       <SETG PRIMA2 1>
			       <TELL N .D " ">
			       <PROVA-UNA .L ,MOTO-BACK>)>>>
	<TELL "F" CR>		;"indietro attraverso un luogo di passaggio D, da S"
	<SET D 0>
	<REPEAT ()
		<COND (<IGRTR? D ,N-LUOGHI> <RETURN>)
		      (<AND <FORZATO? .D>
			    <ZERO? <GETB <GET ,VIE .D> 5>>
			    <SET L <GETB <GET ,VIE .D> 6>>>
		       <SET S 0>
		       <REPEAT ()
			       <COND (<IGRTR? S ,N-LUOGHI> <RETURN>)>
			       <SETG PRIMA .D>
			       <SETG PRIMA2 .S>
			       <TELL N .D " " N .S " ">
			       <PROVA-UNA .L ,MOTO-BACK>>)>>
	<TELL "FINE" CR>
	<QUIT>>

<ROUTINE PROVA ()
	<PROVA-OVUNQUE>
	<LEGGI-COMANDO>
	<PROVA-INDIETRO>>
