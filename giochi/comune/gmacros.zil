"GMACROS for
			    The Zork Trilogy
	 (c) Copyright 1983 Infocom, Inc.  All Rights Reserved"

<SETG C-ENABLED? 0>
<SETG C-ENABLED 1>
<SETG C-DISABLED 0>

<DEFMAC TELL ("ARGS" A)
	<FORM PROG ()
	      !<MAPF ,LIST
		     <FUNCTION ("AUX" E P O)
			  <COND (<EMPTY? .A> <MAPSTOP>)
				(<SET E <NTH .A 1>>
				 <SET A <REST .A>>)>
			  <COND (<TYPE? .E ATOM>
				 <COND (<OR <=? <SET P <SPNAME .E>>
						"CRLF">
					    <=? .P "CR">>
					<MAPRET '<CRLF>>)
				       (<EMPTY? .A>
					<ERROR INDICATOR-AT-END? .E>)
				       (ELSE
					<SET O <NTH .A 1>>
					<SET A <REST .A>>
					<COND (<OR <=? <SET P <SPNAME .E>>
						       "DESC">
						   <=? .P "D">
						   <=? .P "OBJ">
						   <=? .P "O">>
					       <MAPRET <FORM PRINTD .O>>)
					      (<OR <=? .P "A">
						   <=? .P "AN">>
					       <MAPRET <VERSION? (ZIP <FORM PRINTA .O>)
								 (T <FORM A-NOME .O>)>>)
;"Progetto Lanterna: articoli italiani, solo v5 (italiano.zil)."
					      (<=? .P "THE">
					       <MAPRET <FORM THE-NOME .O>>)
					      (<=? .P "CTHE">
					       <MAPRET <FORM CTHE-NOME .O>>)
					      (<=? .P "CA">
					       <MAPRET <FORM A-NOME .O T>>)
					      (<=? .P "DEL">
					       <MAPRET <FORM PREP-NOME ,PREP-DI .O>>)
					      (<=? .P "AL">
					       <MAPRET <FORM PREP-NOME ,PREP-A .O>>)
					      (<=? .P "DAL">
					       <MAPRET <FORM PREP-NOME ,PREP-DA .O>>)
					      (<=? .P "NEL">
					       <MAPRET <FORM PREP-NOME ,PREP-IN .O>>)
					      (<=? .P "SUL">
					       <MAPRET <FORM PREP-NOME ,PREP-SU .O>>)
					      (<=? .P "FIN">
					       <MAPRET <FORM FIN .O>>)
					      (<=? .P "IS">
					       <MAPRET <FORM PRINT <FORM SP .O "è" "sono">>>)
					      (<OR <=? .P "NUM">
						   <=? .P "N">>
					       <MAPRET <FORM PRINTN .O>>)
					      (<OR <=? .P "CHAR">
						   <=? .P "CHR">
						   <=? .P "C">>
					       <MAPRET <FORM PRINTC .O>>)
					      (ELSE
					       <MAPRET
						 <FORM PRINT
						       <FORM GETP .O .E>>>)>)>)
				(<TYPE? .E STRING ZSTRING>
				 <MAPRET <FORM PRINTI .E>>)
				(<TYPE? .E FORM LVAL GVAL>
				 <MAPRET <FORM PRINT .E>>)
				(ELSE <ERROR UNKNOWN-TYPE .E>)>>>>>

<DEFMAC VERB? ("ARGS" ATMS)
	<MULTIFROB PRSA .ATMS>>

<DEFMAC PRSO? ("ARGS" ATMS)
	<MULTIFROB PRSO .ATMS>>

<DEFMAC PRSI? ("ARGS" ATMS)
	<MULTIFROB PRSI .ATMS>>

<DEFMAC ROOM? ("ARGS" ATMS)
	<MULTIFROB HERE .ATMS>>

<DEFINE MULTIFROB (X ATMS "AUX" (OO (OR)) (O .OO) (L ()) ATM) 
	<REPEAT ()
		<COND (<EMPTY? .ATMS>
		       <RETURN!- <COND (<LENGTH? .OO 1> <ERROR .X>)
				       (<LENGTH? .OO 2> <NTH .OO 2>)
				       (ELSE <CHTYPE .OO FORM>)>>)>
		<REPEAT ()
			<COND (<EMPTY? .ATMS> <RETURN!->)>
			<SET ATM <NTH .ATMS 1>>
			<SET L
			     (<COND (<TYPE? .ATM ATOM>
				     <FORM GVAL
					   <COND (<==? .X PRSA>
						  <PARSE
						    <STRING "V?"
							    <SPNAME .ATM>>>)
						 (ELSE .ATM)>>)
				    (ELSE .ATM)>
			      !.L)>
			<SET ATMS <REST .ATMS>>
			<COND (<==? <LENGTH .L> 3> <RETURN!->)>>
		<SET O <REST <PUTREST .O (<FORM EQUAL? <FORM GVAL .X> !.L>)>>>
		<SET L ()>>>

<DEFMAC BSET ('OBJ "ARGS" BITS)
	<MULTIBITS FSET .OBJ .BITS>>

<DEFMAC BCLEAR ('OBJ "ARGS" BITS)
	<MULTIBITS FCLEAR .OBJ .BITS>>

<DEFMAC BSET? ('OBJ "ARGS" BITS)
	<MULTIBITS FSET? .OBJ .BITS>>

<DEFINE MULTIBITS (X OBJ ATMS "AUX" (O ()) ATM) 
	<REPEAT ()
		<COND (<EMPTY? .ATMS>
		       <RETURN!- <COND (<LENGTH? .O 1> <NTH .O 1>)
				       (<==? .X FSET?> <FORM OR !.O>)
				       (ELSE <FORM PROG () !.O>)>>)>
		<SET ATM <NTH .ATMS 1>>
		<SET ATMS <REST .ATMS>>
		<SET O
		     (<FORM .X
			    .OBJ
			    <COND (<TYPE? .ATM FORM> .ATM)
				  (ELSE <FORM GVAL .ATM>)>>
		      !.O)>>>

<DEFMAC RFATAL ()
	'<PROG () <PUSH 2> <RSTACK>>>

<DEFMAC PROB ('BASE? "OPTIONAL" 'LOSER?)
	<COND (<ASSIGNED? LOSER?> <FORM ZPROB .BASE?>)
	      (ELSE <FORM G? .BASE? '<RANDOM 100>>)>>

<ROUTINE ZPROB
	 (BASE)
	 <COND (,LUCKY <G? .BASE <RANDOM 100>>)
	       (ELSE <G? .BASE <RANDOM 300>>)>>

<ROUTINE RANDOM-ELEMENT (FROB)
	 <GET .FROB <RANDOM <GET .FROB 0>>>>

<ROUTINE PICK-ONE (FROB
		   "AUX" (L <GET .FROB 0>) (CNT <GET .FROB 1>) RND MSG RFROB)
	 <SET L <- .L 1>>
	 <SET FROB <REST .FROB 2>>
	 <SET RFROB <REST .FROB <* .CNT 2>>>
	 <SET RND <RANDOM <- .L .CNT>>>
	 <SET MSG <GET .RFROB .RND>>
	 <PUT .RFROB .RND <GET .RFROB 1>>
	 <PUT .RFROB 1 .MSG>
	 <SET CNT <+ .CNT 1>>
	 <COND (<==? .CNT .L> <SET CNT 0>)>
	 <PUT .FROB 0 .CNT>
	 .MSG>

<DEFMAC ENABLE ('INT) <FORM PUT .INT ,C-ENABLED? 1>>

<DEFMAC DISABLE ('INT) <FORM PUT .INT ,C-ENABLED? 0>>

<DEFMAC FLAMING? ('OBJ)
	<FORM AND <FORM FSET? .OBJ ',FLAMEBIT>
	          <FORM FSET? .OBJ ',ONBIT>>>

<DEFMAC OPENABLE? ('OBJ)
	<FORM OR <FORM FSET? .OBJ ',DOORBIT>
	         <FORM FSET? .OBJ ',CONTBIT>>> 

<DEFMAC ABS ('NUM)
	<FORM COND (<FORM L? .NUM 0> <FORM - 0 .NUM>)
	           (T .NUM)>>
"Progetto Lanterna: compatibilita' fra v3 (ZIP) e v5 (XZIP).
 In v5 i numeri degli oggetti sono word, gli aggettivi nelle proprieta'
 sono puntatori al dizionario e la riga di stato la disegna il gioco.
 In v3 queste macro producono esattamente il codice originale."

;"Progetto Lanterna: parole italiane negli oggetti, solo in v5 (in v3 le
  proprietà hanno al massimo 4 parole). Si usa dentro le clausole:
  (SYNONYM MAILBOX BOX %<ITA CASSETTA BUCA>), oppure per una clausola
  intera: %<ITA (ADJECTIVE PICCOLA)>."
<DEFINE ITA ("ARGS" A) <VERSION? (ZIP #SPLICE ()) (T <CHTYPE .A SPLICE>)>>
;"Testo italiano in v5, originale in v3: (DESC %<TRAD "lanterna" "lamp">).
  Serve finché la v3 resta il riferimento per i test."
<DEFINE TRAD (IT EN) <VERSION? (ZIP .EN) (T .IT)>>

<VERSION?
 (ZIP
  <DEFMAC GET/B ('TBL 'OFF) <FORM GETB .TBL .OFF>>
  <DEFMAC OBJLIST-LAST ('PT) <FORM - <FORM PTSIZE .PT> 1>>
  <DEFMAC OBJLIST-MEMQ ('ITM 'PT)
	  <FORM ZMEMQB .ITM .PT <FORM - <FORM PTSIZE .PT> 1>>>
  <DEFMAC ADJ-VALUE ('WRD) <FORM WT? .WRD ',PS?ADJECTIVE ',P1?ADJECTIVE>>
  <DEFMAC READ-INPUT ('BUF 'LEX) <FORM READ .BUF .LEX>>
  <DEFMAC PARSER-OK? () <FORM SETG P-WON <FORM PARSER>>>
  ;"Bit 3 dei flag dell'header: in v3 indica l'edizione Tandy."
  <DEFMAC TANDY? () <FORM NOT <FORM EQUAL? <FORM BAND <FORM GETB 0 1> 8> 0>>>)
 (T
  <DEFMAC GET/B ('TBL 'OFF) <FORM GET .TBL .OFF>>
  <DEFMAC OBJLIST-LAST ('PT) <FORM - <FORM / <FORM PTSIZE .PT> 2> 1>>
  <DEFMAC OBJLIST-MEMQ ('ITM 'PT)
	  <FORM ZMEMQ .ITM .PT <FORM - <FORM / <FORM PTSIZE .PT> 2> 1>>>
  <DEFMAC ADJ-VALUE ('WRD)
	  <FORM AND <FORM WT? .WRD ',PS?ADJECTIVE> .WRD>>
  <DEFMAC READ-INPUT ('BUF 'LEX)
	  <FORM PROG () <FORM STATUS-LINE> <FORM READ .BUF .LEX>
		<FORM NORMALIZZA .BUF .LEX>>>
  ;"Dopo il parser: con l'analisi attiva (normalizza.zil) non si esegue."
  <DEFMAC PARSER-OK? ()
	  <FORM AND <FORM SETG P-WON <FORM PARSER>> <FORM NOT <FORM ANALISI>>>>
  ;"In v5 lo stesso bit vuol dire 'grassetto disponibile': niente Tandy."
  <DEFMAC TANDY? () <>>
  <ROUTINE STATUS-LINE ("AUX" (W <GETB 0 33>) (C 0))
	<SPLIT 1>
	<SCREEN 1>
	<CURSET 1 1>
	<HLIGHT 1>
	<REPEAT ()
		<COND (<IGRTR? C .W> <RETURN>)>
		<PRINTC 32>>
	<CURSET 1 2>
	<PRINTD ,HERE>
	<CURSET 1 <- .W 21>>
	<PRINTI "Score: ">
	<PRINTN ,SCORE>
	<CURSET 1 <- .W 9>>
	<PRINTI "Moves: ">
	<PRINTN ,MOVES>
	<HLIGHT 0>
	<SCREEN 0>>)>
