"CAVERNA: movimenti e descrizioni.

 Ci si muove anche con i nomi dei posti ('building', 'gully') e ogni luogo ha un elenco
 ordinato di regole: moto, condizione, destinazione. Sono le tabelle VIE di cdati.zil,
 6 byte ciascuna:
   0 moto (1 = mossa forzata)   1 tipo di condizione   2-3 argomenti
   4 tipo di destinazione (0 luogo, 1 caso speciale, 2 messaggio)   5 quale
 MUOVI segue playermove() di main.c, passo per passo."

;"Due regole uguali, moto a parte?"
<ROUTINE STESSA-REGOLA? (A B "AUX" (I 0))
	<REPEAT ()
		<COND (<IGRTR? I 5> <RTRUE>)
		      (<NOT <EQUAL? <GETB .A .I> <GETB .B .I>>> <RFALSE>)>>>

;"La prima regola dopo R che non le è uguale."
<ROUTINE REGOLA-DOPO (R "AUX" (S .R))
	<REPEAT ()
		<SET S <REST .S 6>>
		<COND (<NOT <STESSA-REGOLA? .R .S>> <RETURN .S>)>>>

<ROUTINE CONDIZIONE? (R "AUX" (C <GETB .R 1>) (A <GETB .R 2>))
	<COND (<L? .C 2>
	       <OR <ZERO? .A> <PCT? .A>>)
	      (<EQUAL? .C 2> <HA? .A>)
	      (<EQUAL? .C 3> <QUI? .A>)
	      (T <NOT <EQUAL? <GET ,STATO .A> <GETB .R 3>>>)>>

;"Torna indietro: il moto che porta al luogo di prima, o falso."
<ROUTINE INDIETRO ("AUX" (M ,PRIMA) (T1 <GET ,VIE ,QUI>) (N <GETB .T1 0>) R (PER 0) D)
	<COND (<FORZATO? .M> <SET M ,PRIMA2>)>
	<SETG PRIMA2 ,PRIMA>
	<SETG PRIMA ,QUI>
	<COND (<COND? ,QUI ,B-NOBACK> <DICI ,M-TWIST-TURN> <RFALSE>)
	      (<EQUAL? .M ,QUI> <DICI ,M-FORGOT-PATH> <RFALSE>)>
	<SET R <REST .T1 1>>
	<REPEAT ()
		<COND (<DLESS? N 0>
		       <COND (.PER <RETURN <GETB .PER 0>>)>
		       <DICI ,M-NOT-CONNECTED>
		       <RFALSE>)>
		<SET D <GETB .R 5>>
		<COND (<ZERO? <GETB .R 4>>
		       <COND (<EQUAL? .D .M> <RETURN <GETB .R 0>>)
			     (<AND <FORZATO? .D>
				   <EQUAL? <GETB <GET ,VIE .D> 6> .M>>
			      <SET PER .R>)>)>
		<SET R <REST .R 6>>>>

<ROUTINE NIENTE-VIA (M)
	<DICI <COND (<OR <AND <G? .M 42> <L? .M 51>>		;"i punti cardinali"
			 <EQUAL? .M ,MOTO-UP ,MOTO-DOWN>>
		     ,M-BAD-DIRECTION)
		    (<EQUAL? .M ,MOTO-FORWARD ,MOTO-LEFT ,MOTO-RIGHT> ,M-UNSURE-FACING)
		    (<EQUAL? .M ,MOTO-OUTSIDE ,MOTO-INSIDE> ,M-NO-INOUT-HERE)
		    (<EQUAL? .M ,MOTO-XYZZY ,MOTO-PLUGH> ,M-NOTHING-HAPPENS)
		    (<EQUAL? .M ,MOTO-CRAWL> ,M-WHICH-WAY)
		    (T ,M-CANT-APPLY)>>>

;"Calcola NUOVO per il moto M, e stampa il messaggio se c'è."
<ROUTINE MUOVI (M "AUX" T1 N R D)
	<SETG NUOVO ,QUI>
	<COND (<EQUAL? .M ,MOTO-NUL> <RTRUE>)
	      (<EQUAL? .M ,MOTO-BACK>
	       <COND (<NOT <SET M <INDIETRO>>> <RTRUE>)>)
	      (<EQUAL? .M ,MOTO-LOOK>
	       <COND (<L? ,DETTAGLI 3> <DICI ,M-NO-MORE-DETAIL>)>
	       <SETG DETTAGLI <+ ,DETTAGLI 1>>
	       <SETG ERA-BUIO <>>
	       <PUT ,VISITE ,QUI 0>
	       <RTRUE>)
	      (<EQUAL? .M ,MOTO-CAVE>
	       <DICI <COND (<AND <FUORI? ,QUI> <NOT <EQUAL? ,QUI ,Q-GRATE>>> ,M-FOLLOW-STREAM)
			   (T ,M-NEED-DETAIL)>>
	       <RTRUE>)
	      (T
	       <SETG PRIMA2 ,PRIMA>
	       <SETG PRIMA ,QUI>)>
	<SET T1 <GET ,VIE ,QUI>>
	<SET N <GETB .T1 0>>
	<SET R <REST .T1 1>>
	<REPEAT ()
		<COND (<DLESS? N 0> <NIENTE-VIA .M> <RTRUE>)
		      (<EQUAL? <GETB .R 0> ,MOTO-HERE .M> <RETURN>)>
		<SET R <REST .R 6>>>
	<REPEAT ()
		<COND (<NOT <CONDIZIONE? .R>>
		       <SET R <REGOLA-DOPO .R>>
		       <AGAIN>)>
		<SET D <GETB .R 5>>
		<COND (<ZERO? <GETB .R 4>> <SETG NUOVO .D> <RTRUE>)
		      (<EQUAL? <GETB .R 4> 2> <DICI .D> <RTRUE>)
		      (<EQUAL? .D 1>		;"passaggio stretto: solo lo smeraldo"
		       <COND (<OR <G? ,CARICO 1>
				  <AND <EQUAL? ,CARICO 1> <NOT <HA? ,N-EMERALD>>>>
			      <DICI ,M-MUST-DROP>)
			     (T
			      <SETG NUOVO <COND (<EQUAL? ,QUI ,Q-PLOVER> ,Q-ALCOVE)
						(T ,Q-PLOVER)>>)>
		       <RTRUE>)
		      (<EQUAL? .D 2>		;"PLOVER: lo smeraldo resta qui"
		       <POSA ,N-EMERALD ,QUI>
		       <SET R <REGOLA-DOPO .R>>)
		      (T <PONTE> <RTRUE>)>>>

;"Il ponte del troll: dopo un pagamento si passa una volta; con l'orso crolla."
<ROUTINE PONTE ()
	<COND (<EQUAL? <GET ,STATO ,N-TROLL> ,S-TROLL-PAIDONCE>
	       <PARLA-DI ,DESCRIZIONI ,N-TROLL ,S-TROLL-PAIDONCE>
	       <PUT ,STATO ,N-TROLL ,S-TROLL-UNPAID>
	       <VIA ,N-TROLL2>
	       <SPOSTA <+ ,N-TROLL2 ,NOB> 0>
	       <TROLL-AL-PONTE ,N-TROLL>
	       <RIMESCOLA ,N-CHASM>
	       <SETG NUOVO ,QUI>
	       <RTRUE>)>
	<SETG NUOVO <- <+ <GET ,PLAC ,N-TROLL> <GET ,FIXD ,N-TROLL>> ,QUI>>
	<COND (<EQUAL? <GET ,STATO ,N-TROLL> ,S-TROLL-UNPAID>
	       <PUT ,STATO ,N-TROLL ,S-TROLL-PAIDONCE>)>
	<COND (<NOT <HA? ,N-BEAR>> <RTRUE>)>
	<CAMBIA ,N-CHASM ,S-BRIDGE-WRECKED>
	<PUT ,STATO ,N-TROLL ,S-TROLL-GONE>
	<POSA ,N-BEAR ,NUOVO>
	<PUT ,FISSO ,N-BEAR -1>
	<PUT ,STATO ,N-BEAR ,S-BEAR-DEAD>
	<SETG PRIMA2 ,NUOVO>
	<MORTE>>

;"Il troll (o TROLL2, quello che si è già fatto da parte) sulle due rive."
<ROUTINE TROLL-AL-PONTE (O)
	<SPOSTA .O <GET ,PLAC ,N-TROLL>>
	<SPOSTA <+ .O ,NOB> <GET ,FIXD ,N-TROLL>>>

<ROUTINE DESCRIVI-LUOGO ("AUX" (S <GET ,BREVI ,QUI>))		;"describe_location"
	<COND (<OR <ZERO? .S> <ZERO? <MOD <GET ,VISITE ,QUI> ,ABBNUM>>>
	       <SET S <GET ,LUNGHE ,QUI>>)>
	<COND (<AND <NOT <FORZATO? ,QUI>> <BUIO?>>
	       <SET S <GET ,MESSAGGI ,M-PITCH-DARK>>)>
	<COND (<HA? ,N-BEAR> <DICI ,M-TAME-BEAR>)>
	<PARLA .S>
	<COND (<AND <EQUAL? ,QUI ,Q-Y2> <PCT? 25> <NOT ,CHIUDE>>
	       <DICI ,M-SAYS-PLUGH>)>>

<ROUTINE ELENCA-OGGETTI ("AUX" (I <GET ,ATLOC ,QUI>) O S)	;"listobjects"
	<COND (<BUIO?> <RTRUE>)>
	<PUT ,VISITE ,QUI <+ <GET ,VISITE ,QUI> 1>>
	<REPEAT ()
		<COND (<ZERO? .I> <RTRUE>)>
		<SET O <COND (<L? .I ,NOB> .I) (T <- .I ,NOB>)>>
		<SET I <GET ,LINK .I>>
		<COND (<AND <EQUAL? .O ,N-STEPS> <HA? ,N-NUGGET>> <AGAIN>)>
		<COND (<L? <GET ,STATO .O> 0>
		       <COND (,CHIUSA <AGAIN>)>
		       <PUT ,STATO .O <COND (<EQUAL? .O ,N-RUG> ,S-RUG-DRAGON)
					    (<EQUAL? .O ,N-CHAIN> ,S-CHAINING-BEAR)
					    (T 0)>>
		       <COND (<EQUAL? .O ,N-EGGS> <SETG GRANDI-PAROLE T>)>
		       <SETG TALLY <- ,TALLY 1>>)>
		<SET S <GET ,STATO .O>>
		<COND (<EQUAL? .O ,N-STEPS>
		       <SET S <COND (<EQUAL? ,QUI <GET ,FISSO ,N-STEPS>> ,S-STEPS-UP)
				    (T ,S-STEPS-DOWN)>>)>
		<PARLA-DI ,DESCRIZIONI .O .S>>>
