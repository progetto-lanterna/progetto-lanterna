"TURNO: il ciclo di gioco di main.c: arrivo, nani e pirata, comandi a due parole,
 suggerimenti, lanterna, chiusura della caverna, morte e punteggio."

"Il comando: due parole, ciascuna con numero (0 vuota, -1 sconosciuta), tipo (0 niente,
 1 moto, 2 oggetto, 3 azione, 4 numero), posizione e lunghezza nel testo scritto
 (P-INBUF). Posizione 0: un oggetto trovato dal parser, si stampa il suo nome."

<GLOBAL W1 0> <GLOBAL W1-TIPO 0> <GLOBAL W1-POS 0> <GLOBAL W1-LUNGA 0>
<GLOBAL W2 0> <GLOBAL W2-TIPO 0> <GLOBAL W2-POS 0> <GLOBAL W2-LUNGA 0>
<GLOBAL W1-VOCE 0>		;"le parole nel dizionario, se non è un comando inglese"
<GLOBAL W2-VOCE 0>
<GLOBAL VERBO 0>
<GLOBAL OGGETTO 0>
<GLOBAL PARTE 0>
<GLOBAL FASE 0>			;"0 vuoto, 3 dato, 4 pronto, 5 in corso, 6 eseguito"

<ROUTINE PULISCI ()						;"clear_command"
	<SETG VERBO 0>
	<SETG PARTE 0>
	<SETG OLDOBJ ,OGGETTO>
	<SETG OGGETTO 0>
	<SETG FASE 0>>

<ROUTINE PAROLA-1 ()
	<SETG S-OGG <COND (<AND <ZERO? ,W1-POS> <EQUAL? ,W1-TIPO 2>> <GET ,OGGETTI ,W1>) (T <>)>>
	<SETG S-DOVE <REST ,P-INBUF ,W1-POS>>
	<SETG S-LUNGO ,W1-LUNGA>>
<ROUTINE PAROLA-2 ()
	<SETG S-OGG <COND (<AND <ZERO? ,W2-POS> <EQUAL? ,W2-TIPO 2>> <GET ,OGGETTI ,W2>) (T <>)>>
	<SETG S-DOVE <REST ,P-INBUF ,W2-POS>>
	<SETG S-LUNGO ,W2-LUNGA>>

;"Lettera J della parola in POS, come numero a 6 bit; 0 oltre la fine."
<ROUTINE LETTERA (POS LEN J "AUX" C)
	<COND (<NOT <L? .J .LEN>> <RETURN 0>)>
	<SET C <GETB ,P-INBUF <+ .POS .J>>>
	<COND (<AND <G? .C 96> <L? .C 123>> <SET C <- .C 32>>)>
	<SET C <- .C 32>>
	<COND (<OR <L? .C 1> <G? .C 63>> 63) (T .C)>>

<GLOBAL TIPO 0>

;"Numero della parola (e TIPO). Valgono le prime cinque lettere."
<ROUTINE RICONOSCI (POS LEN "AUX" K1 K2 K3 (P ,PAROLE) (N ,N-PAROLE))
	<SETG TIPO 0>
	<COND (<ZERO? .LEN> <RETURN 0>)>
	<SET K1 <+ <* 64 <LETTERA .POS .LEN 0>> <LETTERA .POS .LEN 1>>>
	<SET K2 <+ <* 64 <LETTERA .POS .LEN 2>> <LETTERA .POS .LEN 3>>>
	<SET K3 <LETTERA .POS .LEN 4>>
	<REPEAT ()
		<COND (<DLESS? N 0> <RETURN>)
		      (<AND <EQUAL? <GET .P 2> .K1> <EQUAL? <GET .P 3> .K2> <EQUAL? <GET .P 4> .K3>>
		       <SETG TIPO <GET .P 0>>
		       <RETURN <GET .P 1>>)>
		<SET P <REST .P 10>>>
	<COND (<G? .N -1> <RETURN <GET .P 1>>)
	      (<ZZ? .POS .LEN> <SETG TIPO 3> ,A-PART)
	      (<NUMERO? .POS .LEN> <SETG TIPO 4> 0)
	      (T -1)>>

<ROUTINE ZZ? (POS LEN "AUX" (I 0))
	<COND (<NOT <EQUAL? .LEN 5>> <RFALSE>)>
	<REPEAT ()
		<COND (<NOT <EQUAL? <LETTERA .POS .LEN .I> <- <GETB ,ZZWORD .I> 32>>> <RFALSE>)
		      (<IGRTR? I 4> <RTRUE>)>>>

<ROUTINE NUMERO? (POS LEN "AUX" (I 0) C)
	<COND (<EQUAL? <GETB ,P-INBUF .POS> 45> <SET I 1>)>	;"meno"
	<COND (<EQUAL? .I .LEN> <RFALSE>)>
	<REPEAT ()
		<SET C <GETB ,P-INBUF <+ .POS .I>>>
		<COND (<OR <L? .C 48> <G? .C 57>> <RFALSE>)>
		<SET I <+ .I 1>>
		<COND (<NOT <L? .I .LEN>> <RTRUE>)>>>

<ROUTINE NUMERO-2 ("AUX" (I 0) (N 0) C (NEG <>))		;"seconda parola come numero"
	<REPEAT ()
		<COND (<NOT <L? .I ,W2-LUNGA>> <RETURN>)>
		<SET C <GETB ,P-INBUF <+ ,W2-POS .I>>>
		<COND (<EQUAL? .C 45> <SET NEG T>)
		      (T <SET N <+ <* .N 10> <- .C 48>>>)>
		<SET I <+ .I 1>>>
	<COND (.NEG <- 0 .N>) (T .N)>>

;"SEED n: fissa i numeri casuali, per le partite di prova. n mod 2^20."
<ROUTINE A-SEME (V "AUX" (I 0) (H 0) (L 0) C (NEG <>))
	<REPEAT ()
		<COND (<NOT <L? .I ,W2-LUNGA>> <RETURN>)>
		<SET C <GETB ,P-INBUF <+ ,W2-POS .I>>>
		<COND (<EQUAL? .C 45> <SET NEG T>)
		      (T
		       <SET L <+ <* .L 10> <- .C 48>>>
		       <SET H <MOD <+ <* .H 10> </ .L 1024>> 1024>>
		       <SET L <MOD .L 1024>>)>
		<SET I <+ .I 1>>>
	<COND (<AND .NEG <OR .H .L>>
	       <SET H <- 1023 .H>>
	       <SET L <- 1024 .L>>
	       <COND (<EQUAL? .L 1024> <SET L 0> <SET H <MOD <+ .H 1> 1024>>)>)>
	<CRLF>
	<PRINT ,SEME-TXT>
	<PAROLA-2>
	<STAMPA-PAROLA>
	<CRLF>
	<SETG X1 .H>
	<SETG X0 .L>
	<SEMINA>
	<SETG TURNI <- ,TURNI 1>>
	,VAI-CIMA>

;"Divide in parole la riga letta, come l'originale: W1 e W2; torna quante sono."
<ROUTINE DIVIDI ("AUX" (I 2) (K 0) N P)
	<SET N <+ <GETB ,P-INBUF 1> 2>>
	<SETG W1-LUNGA 0>
	<SETG W2-LUNGA 0>
	<SETG W1-VOCE 0>
	<SETG W2-VOCE 0>
	<REPEAT ()
		<REPEAT ()				;"spazi"
			<COND (<OR <NOT <L? .I .N>> <NOT <EQUAL? <GETB ,P-INBUF .I> 32 9>>>
			       <RETURN>)>
			<SET I <+ .I 1>>>
		<COND (<NOT <L? .I .N>> <RETURN>)>
		<SET P .I>
		<REPEAT ()				;"lettere"
			<COND (<OR <NOT <L? .I .N>> <EQUAL? <GETB ,P-INBUF .I> 32 9>>
			       <RETURN>)>
			<SET I <+ .I 1>>>
		<SET K <+ .K 1>>
		<COND (<EQUAL? .K 1> <SETG W1-POS .P> <SETG W1-LUNGA <- .I .P>>)
		      (<EQUAL? .K 2> <SETG W2-POS .P> <SETG W2-LUNGA <- .I .P>>)>>
	<SETG W1 <RICONOSCI ,W1-POS ,W1-LUNGA>>
	<SETG W1-TIPO ,TIPO>
	<SETG W2 <RICONOSCI ,W2-POS ,W2-LUNGA>>
	<SETG W2-TIPO ,TIPO>
	.K>

<ROUTINE SCALA-PAROLE ()					;"la seconda parola diventa la prima"
	<SETG W1 ,W2>
	<SETG W1-TIPO ,W2-TIPO>
	<SETG W1-POS ,W2-POS>
	<SETG W1-LUNGA ,W2-LUNGA>
	<SETG W1-VOCE ,W2-VOCE>
	<SETG W2-VOCE 0>
	<SETG W2 0>
	<SETG W2-TIPO 0>
	<SETG W2-LUNGA 0>>

<ROUTINE W1? (A B "OPTIONAL" (C 0) (D 0) "AUX" (P ,W1-POS))	;"la prima parola è ABCD?"
	<AND <EQUAL? ,W1-LUNGA <COND (.D 4) (T 2)>>
	     <EQUAL? <GETB ,P-INBUF .P> .A>
	     <EQUAL? <GETB ,P-INBUF <+ .P 1>> .B>
	     <OR <ZERO? .D>
		 <AND <EQUAL? <GETB ,P-INBUF <+ .P 2>> .C>
		      <EQUAL? <GETB ,P-INBUF <+ .P 3>> .D>>>>>

<ROUTINE PREPARA ("AUX" K)					;"preprocess_command"
	<COND (<AND <EQUAL? ,W1-TIPO 1>
		    <EQUAL? ,W1 ,MOTO-ENTER>
		    <EQUAL? ,W2 ,MOTO-STREAM ,N-WATER>>
	       <DICI <COND (<EQUAL? <LIQUIDO-QUI> ,N-WATER> ,M-FEET-WET) (T ,M-WHERE-QUERY)>>
	       <RFALSE>)>
	<COND (<EQUAL? ,W1-TIPO 2>
	       <COND (<EQUAL? ,W2-TIPO 3>			;"'lamp take' -> 'take lamp'"
		      <SET K ,W1> <SETG W1 ,W2> <SETG W2 .K>
		      <SETG W1-TIPO 3> <SETG W2-TIPO 2>
		      <SET K ,W1-POS> <SETG W1-POS ,W2-POS> <SETG W2-POS .K>
		      <SET K ,W1-LUNGA> <SETG W1-LUNGA ,W2-LUNGA> <SETG W2-LUNGA .K>)>
	       <COND (<EQUAL? ,W1 ,N-GRATE>
		      <SETG W1-TIPO 1>
		      <COND (<EQUAL? ,QUI ,Q-START ,Q-VALLEY ,Q-SLIT> <SETG W1 ,MOTO-DEPRESSION>)>
		      <COND (<OR <EQUAL? ,QUI ,Q-COBBLE ,Q-DEBRIS ,Q-AWKWARD>
				 <EQUAL? ,QUI ,Q-BIRDCHAMBER ,Q-PITTOP>>
			     <SETG W1 ,MOTO-ENTRANCE>)>)>
	       <COND (<AND <EQUAL? ,W1 ,N-WATER ,N-OIL>
			   <EQUAL? ,W2 ,N-PLANT ,N-DOOR>
			   <STA? ,W2>>
		      <SETG W2 ,W1>
		      <SETG W2-TIPO ,W1-TIPO>
		      <SETG W2-POS ,W1-POS>
		      <SETG W2-LUNGA ,W1-LUNGA>
		      <SETG W1 ,A-POUR>
		      <SETG W1-TIPO 3>)>
	       <COND (<AND <EQUAL? ,W1 ,N-CAGE> <EQUAL? ,W2 ,N-BIRD>
			   <QUI? ,N-CAGE> <QUI? ,N-BIRD>>
		      <SETG W1 ,A-CARRY>
		      <SETG W1-TIPO 3>)>)>
	<COND (<ZERO? ,W1-TIPO> <SETG W1-TIPO 1>)>
	<SETG FASE 4>
	<RTRUE>>

"Arrivo in un luogo"

<ROUTINE ARRIVA ("AUX" (I 0))					;"do_move"
	<COND (<AND ,NUOVO <FUORI? ,NUOVO> ,CHIUDE>
	       <SETG NUOVO ,QUI>
	       <PANICO-USCITA>)>
	<COND (<AND <NOT <EQUAL? ,NUOVO ,QUI>>
		    <NOT <FORZATO? ,QUI>>
		    <NOT <COND? ,QUI ,B-NOARRR>>>
	       <REPEAT ()
		       <COND (<IGRTR? I <- ,N-NANI 1>> <RETURN>)
			     (<AND <EQUAL? <GET ,NANO-ERA .I> ,NUOVO> <GET ,NANO-VISTO .I>>
			      <SETG NUOVO ,QUI>
			      <DICI ,M-DWARF-BLOCK>
			      <RETURN>)>>)>
	<SETG QUI ,NUOVO>
	<COND (<NOT <NANI-SI-MUOVONO>> <MORTE>)>
	<COND (<ZERO? ,QUI> <MORTE>)>
	<COND (<AND <NOT <FORZATO? ,QUI>> <BUIO?> ,ERA-BUIO <PCT? 35>>
	       <DICI ,M-PIT-FALL>
	       <SETG PRIMA2 ,QUI>
	       <MORTE>
	       <RFALSE>)>
	<RTRUE>>

"Nani e pirata (il numero N-NANI è il pirata)"

<ROUTINE NANI-SI-MUOVONO ("AUX" (I 0) J K R N D (ATTACCHI 0) (COLPITO 0))	;"dwarfmove"
	<COND (<OR <ZERO? ,QUI> <FORZATO? ,QUI> <COND? ,NUOVO ,B-NOARRR>> <RTRUE>)
	      (<ZERO? ,DFLAG>
	       <COND (<COND? ,QUI ,B-DEEP> <SETG DFLAG 1>)>
	       <RTRUE>)
	      (<EQUAL? ,DFLAG 1>
	       <COND (<NOT <COND? ,QUI ,B-DEEP>> <RTRUE>)
		     (<AND <PCT? 95> <OR <NOT <COND? ,QUI ,B-NOBACK>> <PCT? 85>>> <RTRUE>)>
	       <SETG DFLAG 2>
	       <REPEAT ()
		       <COND (<IGRTR? I 2> <RETURN>)>
		       <SET J <+ 1 <CASO <- ,N-NANI 1>>>>
		       <COND (<PCT? 50> <PUT ,NANO-LOC .J 0>)>>
	       <SET I 0>
	       <REPEAT ()
		       <COND (<IGRTR? I <- ,N-NANI 1>> <RETURN>)>
		       <COND (<EQUAL? <GET ,NANO-LOC .I> ,QUI> <PUT ,NANO-LOC .I ,Q-NUGGET>)>
		       <PUT ,NANO-ERA .I <GET ,NANO-LOC .I>>>
	       <DICI ,M-DWARF-RAN>
	       <POSA ,N-AXE ,QUI>
	       <RTRUE>)>
	<SETG DTOTAL 0>
	<REPEAT ()
		<COND (<IGRTR? I ,N-NANI> <RETURN>)
		      (<ZERO? <GET ,NANO-LOC .I>> <AGAIN>)>
		<SET J 1>
		<SET R <GET ,VIE <GET ,NANO-LOC .I>>>
		<COND (.R
		       <SET N <GETB .R 0>>
		       <SET R <REST .R 1>>
		       <REPEAT ()
			       <COND (<DLESS? N 0> <RETURN>)>
			       <SET D <GETB .R 5>>
			       <SET K <GETB .R 4>>
			       <SETG NUOVO .D>
			       <COND (<AND <ZERO? .K>
					   <COND? .D ,B-DEEP>
					   <NOT <EQUAL? .D <GET ,NANO-ERA .I>>>
					   <OR <EQUAL? .J 1> <NOT <EQUAL? .D <GET ,TK <- .J 1>>>>>
					   <L? .J 20>
					   <NOT <EQUAL? .D <GET ,NANO-LOC .I>>>
					   <NOT <FORZATO? .D>>
					   <OR <NOT <EQUAL? .I ,N-NANI>> <NOT <COND? .D ,B-NOARRR>>>
					   ;"tipo 0, argomento 100: vietata ai nani"
					   <NOT <AND <ZERO? <GETB .R 1>> <EQUAL? <GETB .R 2> 100>>>>
				      <PUT ,TK .J .D>
				      <SET J <+ .J 1>>)>
			       <SET R <REST .R 6>>>)>
		<PUT ,TK .J <GET ,NANO-ERA .I>>
		<COND (<G? .J 1> <SET J <- .J 1>>)>
		<SET J <+ 1 <CASO .J>>>
		<PUT ,NANO-ERA .I <GET ,NANO-LOC .I>>
		<PUT ,NANO-LOC .I <GET ,TK .J>>
		<PUT ,NANO-VISTO .I
		     <COND (<OR <AND <GET ,NANO-VISTO .I> <COND? ,QUI ,B-DEEP>>
				<EQUAL? ,QUI <GET ,NANO-LOC .I> <GET ,NANO-ERA .I>>>
			    1)
			   (T 0)>>
		<COND (<ZERO? <GET ,NANO-VISTO .I>> <AGAIN>)>
		<PUT ,NANO-LOC .I ,QUI>
		<COND (<EQUAL? .I ,N-NANI> <PIRATA> <AGAIN>)>
		<SETG DTOTAL <+ ,DTOTAL 1>>
		<COND (<EQUAL? <GET ,NANO-ERA .I> <GET ,NANO-LOC .I>>
		       <SET ATTACCHI <+ .ATTACCHI 1>>
		       <COND (<NOT <L? ,KNFLOC 0>> <SETG KNFLOC ,QUI>)>
		       <COND (<L? <CASO 1000> <* 95 <- ,DFLAG 2>>>
			      <SET COLPITO <+ .COLPITO 1>>)>)>>
	<COND (<ZERO? ,DTOTAL> <RTRUE>)>
	<DICI <COND (<EQUAL? ,DTOTAL 1> ,M-DWARF-SINGLE) (T ,M-DWARF-PACK)> ,DTOTAL>
	<COND (<ZERO? .ATTACCHI> <RTRUE>)>
	<COND (<EQUAL? ,DFLAG 2> <SETG DFLAG 3>)>
	<COND (<G? .ATTACCHI 1>
	       <DICI ,M-THROWN-KNIVES .ATTACCHI>
	       <DICI <COND (<G? .COLPITO 1> ,M-MULTIPLE-HITS)
			   (.COLPITO ,M-ONE-HIT)
			   (T ,M-NONE-HIT)>
		     .COLPITO>)
	      (T
	       <DICI ,M-KNIFE-THROWN>
	       <DICI <COND (.COLPITO ,M-GETS-YOU) (T ,M-MISSES-YOU)>>)>
	<COND (<ZERO? .COLPITO> <RTRUE>)>
	<SETG PRIMA2 ,QUI>
	<RFALSE>>

;"La piramide non si ruba nelle sue due stanze."
<ROUTINE RUBABILE? (O)
	<AND <GETB ,TESORO .O>
	     <NOT <AND <EQUAL? .O ,N-PYRAMID>
		       <EQUAL? ,QUI <GET ,PLAC ,N-PYRAMID> <GET ,PLAC ,N-EMERALD>>>>>>

<ROUTINE PIRATA ("AUX" (I 0) (VISTI 0) (CASSA <>) (RUBA <>))	;"spotted_by_pirate"
	<COND (<OR <EQUAL? ,QUI ,CHLOC> <NOT <MAI-VISTO? ,N-CHEST>>> <RTRUE>)>
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<RUBABILE? .I>
		       <COND (<QUI? .I> <SET VISTI <+ .VISTI 1>>)>
		       <COND (<HA? .I> <SET CASSA T> <SET RUBA T>)>)>>
	<COND (<AND <EQUAL? ,TALLY 1>
		    <ZERO? .VISTI>
		    <ZERO? <GET ,DOVE ,N-CHEST>>
		    <QUI? ,N-LAMP>
		    <EQUAL? <GET ,STATO ,N-LAMP> ,S-LAMP-BRIGHT>>
	       <DICI ,M-PIRATE-SPOTTED>
	       <SET CASSA T>)>
	<COND (.CASSA
	       <SPOSTA ,N-CHEST ,CHLOC>
	       <SPOSTA ,N-MESSAG ,CHLOC2>
	       <PUT ,NANO-LOC ,N-NANI ,CHLOC>
	       <PUT ,NANO-ERA ,N-NANI ,CHLOC>
	       <PUT ,NANO-VISTO ,N-NANI 0>)
	      (<AND <NOT <EQUAL? <GET ,NANO-ERA ,N-NANI> <GET ,NANO-LOC ,N-NANI>>> <PCT? 20>>
	       <DICI ,M-PIRATE-RUSTLES>)>
	<COND (.RUBA
	       <DICI ,M-PIRATE-POUNCES>
	       <SET I 0>
	       <REPEAT ()
		       <COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
			     (<RUBABILE? .I>
			      <COND (<AND <STA? .I> <ZERO? <GET ,FISSO .I>>> <PRENDI .I ,QUI>)>
			      <COND (<HA? .I> <POSA .I ,CHLOC>)>)>>)>
	<RTRUE>>

<ROUTINE MORTE ("AUX" (N ,NUMDIE) (I ,N-OGGETTI))		;"croak"
	<SETG NUMDIE <+ ,NUMDIE 1>>
	<COND (,CHIUDE <DICI ,M-DEATH-CLOSING> <FINE T>)
	      (<OR <NOT <SI-NO <GET ,MORTI <* .N 2>>
			       <GET ,MORTI <+ <* .N 2> 1>>
			       <GET ,MESSAGGI ,M-OK-MAN>>>
		   <EQUAL? ,NUMDIE ,N-MORTI>>
	       <FINE T>)>
	<PUT ,DOVE ,N-WATER 0>
	<PUT ,DOVE ,N-OIL 0>
	<COND (<HA? ,N-LAMP> <PUT ,STATO ,N-LAMP ,S-LAMP-DARK>)>
	<REPEAT ()
		<COND (<ZERO? .I> <RETURN>)>
		<COND (<HA? .I> <POSA .I <COND (<EQUAL? .I ,N-LAMP> ,Q-START) (T ,PRIMA2)>>)>
		<SET I <- .I 1>>>
	<SETG PRIMA ,Q-BUILDING>
	<SETG QUI ,Q-BUILDING>
	<SETG NUOVO ,Q-BUILDING>>

"Suggerimenti: li offre chi resta troppo a lungo nello stesso guaio."

<ROUTINE LUOGHI-VUOTI? ()
	<AND <ZERO? <GET ,ATLOC ,QUI>> <ZERO? <GET ,ATLOC ,PRIMA>> <ZERO? <GET ,ATLOC ,PRIMA2>>>>

;"Serve il suggerimento H? 1 sì; 0 no, si ricomincia a contare; -1 non ancora."
<ROUTINE SERVE-SUGG? (H "AUX" N)
	<COND (<ZERO? .H> <AND <EQUAL? <GET ,STATO ,N-GRATE> ,S-GRATE-CLOSED> <NOT <QUI? ,N-KEYS>>>)
	      (<EQUAL? .H 1>
	       <COND (<AND <EQUAL? <GET ,DOVE ,N-BIRD> ,QUI> <HA? ,N-ROD> <EQUAL? ,OLDOBJ ,N-BIRD>> 1)
		     (T -1)>)
	      (<EQUAL? .H 2> <AND <QUI? ,N-SNAKE> <NOT <QUI? ,N-BIRD>>>)
	      (<EQUAL? .H 3> <AND <LUOGHI-VUOTI?> <G? ,CARICO 1>>)
	      (<EQUAL? .H 4> <AND <NOT <MAI-VISTO? ,N-EMERALD>> <MAI-VISTO? ,N-PYRAMID>>)
	      (<EQUAL? .H 5> 1)
	      (<EQUAL? .H 6> <ZERO? ,DFLAG>)
	      (<EQUAL? .H 7> <COND (<LUOGHI-VUOTI?> 1) (T -1)>)
	      (<EQUAL? .H 8>
	       <SET N <NANO-IN ,QUI>>
	       <COND (<L? .N 0> 0) (<AND <QUI? ,N-OGRE> <ZERO? .N>> 1) (T -1)>)
	      (T <AND <EQUAL? ,TALLY 1> <L? <GET ,STATO ,N-JADE> 0>>)>>

<ROUTINE OFFRI-SUGGERIMENTI ("AUX" (H -1) (BIT 1) S K P)		;"checkhints"
	<COND (<ZERO? <GET ,COND-SUGG ,QUI>> <RTRUE>)>
	<REPEAT ()
		<COND (<IGRTR? H <- ,N-SUGG 1>> <RTRUE>)>
		<COND (.H <SET BIT <* .BIT 2>>)>
		<COND (<GET ,SUGG-DATO .H> <AGAIN>)>
		<COND (<NOT <BTST <GET ,COND-SUGG ,QUI> .BIT>> <PUT ,SUGG-TURNI .H -1>)>
		<PUT ,SUGG-TURNI .H <+ <GET ,SUGG-TURNI .H> 1>>
		<SET S <REST ,SUGGERIMENTI <* .H 8>>>
		<COND (<L? <GET ,SUGG-TURNI .H> <GET .S 0>> <AGAIN>)>
		<SET K <SERVE-SUGG? .H>>
		<COND (<EQUAL? .K -1> <RTRUE>)>
		<PUT ,SUGG-TURNI .H 0>
		<COND (<ZERO? .K> <RTRUE>)>
		<COND (<NOT <SI-NO <GET .S 2> 0 <GET ,MESSAGGI ,M-OK-MAN>>> <RTRUE>)>
		<SET P <GET .S 1>>
		<DICI ,M-HINT-COST .P .P>
		<COND (<SI-NO <GET ,MESSAGGI ,M-WANT-HINT> <GET .S 3> <GET ,MESSAGGI ,M-OK-MAN>>
		       <PUT ,SUGG-DATO .H 1>
		       <COND (<G? ,LIMITE ,WARNTIME>
			      <SETG LIMITE <+ ,LIMITE <* ,WARNTIME .P>>>)>)>>>

"Tempo che passa: penalità per i turni, chiusura della caverna, lanterna."

<ROUTINE CONTROLLA-CHIUSURA ("AUX" (I 0) S)			;"closecheck: vero se si è chiusa ora"
	<REPEAT ()
		<COND (<NOT <L? .I ,N-SOGLIE>> <RETURN>)>
		<SET S <REST ,SOGLIE <* .I 6>>>
		<COND (<EQUAL? ,TURNI <+ <GET .S 0> 1>>
		       <SETG TRNLUZ <+ ,TRNLUZ <GET .S 1>>>
		       <PARLA <GET .S 2>>)>
		<SET I <+ .I 1>>>
	<COND (<AND <ZERO? ,TALLY> <COND? ,QUI ,B-DEEP> <NOT <EQUAL? ,QUI ,Q-Y2>>>
	       <SETG CLOCK1 <- ,CLOCK1 1>>)>
	<COND (<ZERO? ,CLOCK1> <INIZIA-CHIUSURA> <RETURN ,CHIUSA>)
	      (<L? ,CLOCK1 0> <SETG CLOCK2 <- ,CLOCK2 1>>)>
	<COND (<ZERO? ,CLOCK2> <CHIUDI-CAVERNA> <RTRUE>)>
	<CONTROLLA-LANTERNA>
	<RFALSE>>

<ROUTINE INIZIA-CHIUSURA ("AUX" (I 0))
	<PUT ,STATO ,N-GRATE ,S-GRATE-CLOSED>
	<PUT ,STATO ,N-FISSURE ,S-UNBRIDGED>
	<REPEAT ()
		<COND (<IGRTR? I ,N-NANI> <RETURN>)>
		<PUT ,NANO-VISTO .I 0>
		<PUT ,NANO-LOC .I 0>>
	<VIA ,N-TROLL>
	<SPOSTA <+ ,N-TROLL ,NOB> 0>
	<TROLL-AL-PONTE ,N-TROLL2>
	<RIMESCOLA ,N-CHASM>
	<COND (<NOT <EQUAL? <GET ,STATO ,N-BEAR> ,S-BEAR-DEAD>> <VIA ,N-BEAR>)>
	<PUT ,STATO ,N-CHAIN ,S-CHAIN-HEAP>
	<PUT ,FISSO ,N-CHAIN 0>
	<PUT ,STATO ,N-AXE ,S-AXE-HERE>
	<PUT ,FISSO ,N-AXE 0>
	<DICI ,M-CAVE-CLOSING>
	<SETG CLOCK1 -1>
	<SETG CHIUDE T>>

<ROUTINE CHIUDI-CAVERNA ("AUX" (I 0))
	<METTI ,N-BOTTLE ,Q-NE ,S-EMPTY-BOTTLE>
	<METTI ,N-PLANT ,Q-NE ,S-PLANT-THIRSTY>
	<METTI ,N-OYSTER ,Q-NE 0>
	<METTI ,N-LAMP ,Q-NE ,S-LAMP-DARK>
	<METTI ,N-ROD ,Q-NE 0>
	<METTI ,N-DWARF ,Q-NE 0>
	<SETG QUI ,Q-NE>
	<SETG PRIMA ,Q-NE>
	<SETG NUOVO ,Q-NE>
	<SPOSTA ,N-GRATE ,Q-SW>
	<SPOSTA ,N-SIGN ,Q-SW>
	<PUT ,STATO ,N-SIGN ,S-ENDGAME-SIGN>
	<METTI ,N-SNAKE ,Q-SW ,S-SNAKE-CHASED>
	<METTI ,N-BIRD ,Q-SW ,S-BIRD-CAGED>
	<METTI ,N-CAGE ,Q-SW 0>
	<METTI ,N-ROD2 ,Q-SW 0>
	<METTI ,N-PILLOW ,Q-SW 0>
	<METTI ,N-MIRROR ,Q-NE 0>
	<PUT ,FISSO ,N-MIRROR ,Q-SW>
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<HA? .I> <VIA .I>)>>
	<DICI ,M-CAVE-CLOSED>
	<SETG CHIUSA T>>

<ROUTINE CONTROLLA-LANTERNA ("AUX" (B <GET ,STATO ,N-BATTERY>))	;"lampcheck"
	<COND (<EQUAL? <GET ,STATO ,N-LAMP> ,S-LAMP-BRIGHT> <SETG LIMITE <- ,LIMITE 1>>)>
	<COND (<NOT <G? ,LIMITE ,WARNTIME>>
	       <COND (<AND <QUI? ,N-BATTERY> <EQUAL? .B ,S-FRESH-BATTERIES> <QUI? ,N-LAMP>>
		      <DICI ,M-REPLACE-BATTERIES>
		      <PUT ,STATO ,N-BATTERY ,S-DEAD-BATTERIES>
		      <SETG LIMITE <+ ,LIMITE 2500>>
		      <SETG LMWARN <>>)
		     (<AND <NOT ,LMWARN> <QUI? ,N-LAMP>>
		      <SETG LMWARN T>
		      <DICI <COND (<EQUAL? .B ,S-DEAD-BATTERIES> ,M-MISSING-BATTERIES)
				  (<ZERO? <GET ,DOVE ,N-BATTERY>> ,M-LAMP-DIM)
				  (T ,M-GET-BATTERIES)>>)>)>
	<COND (<ZERO? ,LIMITE>
	       <SETG LIMITE -1>
	       <PUT ,STATO ,N-LAMP ,S-LAMP-DARK>
	       <COND (<QUI? ,N-LAMP> <DICI ,M-LAMP-OUT>)>)>>

"Punteggio"

<GLOBAL MASSIMO 0>

;"FINE? vero se la partita è finita davvero (4 punti in più); SCRIVI per il comando SCORE."
<ROUTINE PUNTI (FINE? "OPTIONAL" (SCRIVI <>) "AUX" (P 0) (M 0) (I 0) K)
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<AND <GETB ,TESORO .I> <GET ,INVENTARI .I>>
		       <SET K <COND (<EQUAL? .I ,N-CHEST> 14) (<G? .I ,N-CHEST> 16) (T 12)>>
		       <COND (<NOT <L? <GET ,STATO .I> 0>> <SET P <+ .P 2>>)>
		       <COND (<AND <EQUAL? <GET ,DOVE .I> ,Q-BUILDING> <ZERO? <GET ,STATO .I>>>
			      <SET P <+ .P <- .K 2>>>)>
		       <SET M <+ .M .K>>)>>
	<SET P <+ .P <* 10 <- ,N-MORTI ,NUMDIE>>>>
	<COND (.FINE? <SET P <+ .P 4>>)>
	<COND (,DFLAG <SET P <+ .P 25>>)>
	<COND (,CHIUDE <SET P <+ .P 25>>)>
	<COND (,CHIUSA
	       <SET P <+ .P <COND (<EQUAL? ,ESITO 1> 25) (<EQUAL? ,ESITO 2> 30)
				  (<EQUAL? ,ESITO 3> 45) (T 10)>>>)>
	<COND (<EQUAL? <GET ,DOVE ,N-MAGAZINE> ,Q-WITTSEND> <SET P <+ .P 1>>)>
	<SET P <+ .P 2>>
	;"10 a vita, 4, 25, 25, 45, 1 e 2"
	<SETG MASSIMO <+ .M <+ 102 <* 10 ,N-MORTI>>>>
	<SET I 0>
	<REPEAT ()
		<COND (<NOT <L? .I ,N-SUGG>> <RETURN>)
		      (<GET ,SUGG-DATO .I>
		       <SET P <- .P <GET ,SUGGERIMENTI <+ <* .I 4> 1>>>>)>
		<SET I <+ .I 1>>>
	<COND (,NOVIZIO <SET P <- .P 5>>)>
	<COND (,CLSHNT <SET P <- .P 10>>)>
	<SET P <- .P ,TRNLUZ>>
	<COND (.SCRIVI <PUNTI-DETTI ,M-GARNERED-POINTS .P>)>
	.P>

<ROUTINE PUNTI-DETTI (M P) <PARLA <GET ,MESSAGGI .M> .P ,MASSIMO ,TURNI>>

<ROUTINE FINE (FINE? "AUX" (P <PUNTI .FINE?>) (I 1) S)		;"terminate"
	<COND (<AND ,TRNLUZ <NOT <L? <+ .P <+ ,TRNLUZ 1>> ,MASSIMO>>> <DICI ,M-TOOK-LONG>)>
	<PUNTI-DETTI ,M-TOTAL-SCORE .P>
	<REPEAT ()
		<COND (<NOT <L? .I ,N-CLASSI>> <DICI ,M-OFF-SCALE> <RETURN>)>
		<SET S <REST ,CLASSI <* .I 4>>>
		<COND (<NOT <L? <GET .S 0> .P>>
		       <PARLA <GET .S 1>>
		       <COND (<L? .I <- ,N-CLASSI 1>>
			      <SET P <- <+ <GET .S 0> 1> .P>>
			      <DICI ,M-NEXT-HIGHER .P .P>)
			     (T <DICI ,M-NO-HIGHER>)>
		       <RETURN>)>
		<SET I <+ .I 1>>>
	<QUIT>>

"Il ciclo dei comandi"

<ROUTINE COMANDO ("AUX" I)					;"do_command"
	<PULISCI>
	<REPEAT ()
		<COND (<EQUAL? ,FASE 6> <RTRUE>)>
		<DOVE-SEI>
		<DESCRIVI-LUOGO>
		<COND (<FORZATO? ,QUI> <MUOVI ,MOTO-HERE> <RTRUE>)>
		<ELENCA-OGGETTI>
		<PULISCI>
		<REPEAT ()
			<COND (<G? ,FASE 3> <RETURN>)>
			<COND (,CHIUSA
			       <COND (<AND <L? <GET ,STATO ,N-OYSTER> 0> <HA? ,N-OYSTER>>
				      <PARLA-DI ,DESCRIZIONI ,N-OYSTER 1>)>
			       <SET I 0>
			       <REPEAT ()
				       <COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
					     (<AND <HA? .I> <L? <GET ,STATO .I> 0>>
					      <PUT ,STATO .I <- -1 <GET ,STATO .I>>>)>>)>
			<SETG ERA-BUIO <BUIO?>>
			<COND (<AND <G? ,KNFLOC 0> <NOT <EQUAL? ,KNFLOC ,QUI>>>
			       <SETG KNFLOC 0>)>
			<REPEAT ()
				<COND (<G? ,FASE 3> <RETURN>)>
				<COND (<ZERO? ,CODA-N> <OFFRI-SUGGERIMENTI>)>
				<LEGGI-COMANDO>
				<COND (<NOT ,DI-CODA>		;"'prendi tutto' è un turno solo"
				       <SETG FOOBAR <COND (<G? ,FOOBAR 0> <- 0 ,FOOBAR>) (T 0)>>
				       <SETG TURNI <+ ,TURNI 1>>)>
				<PREPARA>>
			<COND (<AND <NOT ,DI-CODA> <CONTROLLA-CHIUSURA>> <SETG CODA-N 0> <RTRUE>)>
			<REPEAT ()
				<COND (<NOT <EQUAL? ,FASE 4>> <RETURN>)>
				<ESEGUI>>>>>

<ROUTINE ESEGUI ("AUX" R)
	<SETG FASE 5>
	<COND (<EQUAL? ,W1 -1> <PAROLA-1> <DICI ,M-DONT-KNOW> <PULISCI> <RTRUE>)>
	<COND (<OR <W1? 119 101 115 116> <EQUAL? ,W1-VOCE ,W?OVEST>>	;"west"
	       <SETG IWEST <+ ,IWEST 1>>
	       <COND (<EQUAL? ,IWEST 10> <DICI ,M-W-IS-WEST>)>)>
	<COND (<AND <OR <W1? 103 111> <EQUAL? ,W1-VOCE ,W?VAI>> ,W2>	;"go"
	       <SETG IGO <+ ,IGO 1>>
	       <COND (<EQUAL? ,IGO 10> <DICI ,M-GO-UNNEEDED>)>)>
	<COND (<EQUAL? ,W1-TIPO 1> <MUOVI ,W1> <SETG FASE 6> <RTRUE>)
	      (<EQUAL? ,W1-TIPO 2> <SETG PARTE 0> <SETG OGGETTO ,W1>)
	      (<EQUAL? ,W1-TIPO 3>
	       <SETG PARTE <COND (<EQUAL? ,W2-TIPO 4> 2) (T 1)>>
	       <SETG VERBO ,W1>)
	      (T <PAROLA-1> <DICI ,M-DONT-KNOW> <PULISCI> <RTRUE>)>
	<SET R <AGISCI>>
	<COND (<EQUAL? .R ,VAI-FINE> <SETG FASE 6>)
	      (<EQUAL? .R ,VAI-MOSSA> <MUOVI ,MOTO-NUL> <SETG FASE 6>)
	      (<EQUAL? .R ,PAROLA2> <SCALA-PAROLE> <SETG FASE 4>)
	      (<EQUAL? .R ,CHE-COSA>
	       <PAROLA-1>
	       <SETG S-MAIUSC T>
	       <DICI ,M-DO-WHAT>
	       <SETG OGGETTO 0>
	       <SETG FASE 3>)
	      (<EQUAL? .R ,VAI-SUGG> <SETG FASE 3>)
	      (<EQUAL? .R ,SVEGLI> <DICI ,M-DWARVES-AWAKEN> <FINE T>)
	      (<EQUAL? .R ,FATTO> <PULISCI>)>>

"Inizio"

<ROUTINE PREPARA-MONDO ("AUX" (I ,N-OGGETTI))			;"initialise"
	<REPEAT ()			;"prima quelli in due luoghi: si leggono per ultimi"
		<COND (<ZERO? .I> <RETURN>)>
		<COND (<G? <GET ,FIXD .I> 0>
		       <POSA <+ .I ,NOB> <GET ,FIXD .I>>
		       <POSA .I <GET ,PLAC .I>>)>
		<SET I <- .I 1>>>
	<SET I ,N-OGGETTI>
	<REPEAT ()
		<COND (<ZERO? .I> <RETURN>)>
		<PUT ,FISSO .I <GET ,FIXD .I>>
		<COND (<AND <GET ,PLAC .I> <NOT <G? <GET ,FIXD .I> 0>>>
		       <POSA .I <GET ,PLAC .I>>)>
		<COND (<GETB ,TESORO .I>
		       <SETG TALLY <+ ,TALLY 1>>
		       <COND (<GET ,INVENTARI .I> <PUT ,STATO .I -1>)>)>
		<SET I <- .I 1>>>
	<SET I 0>
	<REPEAT ()
		<COND (<IGRTR? I ,N-NANI> <RETURN>)>
		<PUT ,NANO-LOC .I <GET ,NANI .I>>>
	<SETG X1 <- <RANDOM 1024> 1>>
	<SETG X0 <- <RANDOM 1024> 1>>
	<SEMINA>>

<ROUTINE GIOCO ()
	<PREPARA-MONDO>
	<COND (<SI-NO <GET ,MESSAGGI ,M-WELCOME-YOU> <GET ,MESSAGGI ,M-CAVE-NEARBY> 0>
	       <SETG NOVIZIO T>
	       <SETG LIMITE 1000>)>
	<REPEAT ()
		<COND (<ARRIVA> <COMANDO>)>>>
